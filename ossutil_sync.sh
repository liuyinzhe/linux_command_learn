/data/software/ossutil-v1.7.15-linux-amd64/ossutil64  sync \
  -u --checkpoint-dir ./checkpoint \
  -c .ossutilconfig \
  -f \
  oss://xxxxxxxxxxx/data/test \
  /data/rawdata/  >log 2>err


# .ossutilconfig

[default]
#accessKeyId=xxxxxxxxx
#accessKeySecret=xxxxxxxxx
#region=cn-beijing
#endpoint=oss-cn-beijing.aliyuncs.com

ossutil sync \
-u --checkpoint-dir ./checkpoint \
 -i xxxx \
 -k yyyy \
 -e  oss-cn-beijing.aliyuncs.com \
 oss://annoroad-cloud-product/project/Rawdata \
  ./raw

# 阿里服务器
# https://zhuanlan.zhihu.com/p/400437106
# OSS地域和访问域名
# https://help.aliyun.com/zh/oss/user-guide/regions-and-endpoints


