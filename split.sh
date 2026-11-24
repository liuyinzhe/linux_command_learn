# 按行数尽量均分，且保证单行完整
split -n l/2 file.txt part_

# 按行数尽量均分，且保证单行完整

-n	--number=CHUNKS	指定按"块数"或"份数"来拆分，而非按固定大小（-b）或固定行数（-l）。后面的 l/2 是它的具体模式。
l	lines / records	代表按行（记录）为单位进行拆分，并且保证每一行数据的完整性，不会把一行内容切到两个文件里。
/2	/N	表示要生成的总份数 N 为 2，即拆成两个文件。
file.txt	[FILE]	待拆分的输入文件。如果省略或用 -，则从标准输入（stdin）读取。
part_	[PREFIX]	生成文件的前缀。默认前缀是 x，这里指定为 part_，生成的文件会以它开头。

输出文件与分配机制
生成的文件：默认会在前缀后追加 2 位字母后缀，因此会生成 part_aa 和 part_ab 两个文件。

“平均”的含义：l/N 模式会尽可能均匀地分配行数，但前提是不破坏行的完整性。所以当总行数无法被 N 整除时，前面文件的行数会比后面文件多 1 行（或几行），无法做到严格相等。
示例：1001 行的文件执行 split -n l/2，part_aa 会得到 501 行，part_ab 会得到 500 行。


# 每 1000 行一个文件，默认前缀 x
split -l 1000 file.txt
# 生成 xaa, xab, xac ...

# 指定前缀
split -l 1000 file.txt part_
# 生成 part_aa, part_ab, part_ac ...

# 控制输出文件名
# 数字后缀（两位）：part_00, part_01 ...
split -l 1000 -d file.txt part_

# 数字后缀 + 加扩展名
split -l 1000 -d --additional-suffix=.csv file.txt chunk_
# 生成 chunk_00.csv, chunk_01.csv ...

# 后缀长度改 3 位（份数多时用，默认 2 位字母只够 676 个）
split -l 1000 -d -a 3 file.txt part_
# 生成 part_000, part_001 ...
# 份数超过后缀容量会覆盖文件。字母后缀默认 aa–zz（676 个），超过就从头覆盖，务必用 -a 加长或 -d 数字后缀。

# 大日志按行切分并行处理
split -l 50000 -d -a 4 --additional-suffix=.log big.log chunk_
# chunk_0000.log ... 每个 5 万行

# 按行数切但仍保证行完整（大字段场景）
# -C N 是“每份最大字节数，但不拆断行”，和 -l 不同，但常用在长行文本：

split -C 10M file.txt    # 每份约 10MB，整行不切断

# 边界问题
# 文件不足 N 行：只生成 1 个文件（全部内容），不报错
split -l 1000 small.txt part_    # small.txt 只有 300 行 → part_aa 含全部

# 空文件：默认生成一个空文件；加 -e 不生成
split -l 1000 empty.txt part_          # 生成空的 part_aa
split -e -l 1000 empty.txt part_       # 不生成任何文件

# 最后一份不足 N 行：照常生成，行数 < N
# 例如 2500 行、-l 1000 → 1000 / 1000 / 500
