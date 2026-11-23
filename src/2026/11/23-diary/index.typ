#import "/page.typ": *
#import "meta.typ": desc, title
#show: conf.with(title: title, desc: desc)

今天发现 iptables 的更新不是原子的, 比如先更新 filter 表, 再更新 nat 表. 这对
k8s 的 service 转发非常灾难. nftables 相比就很好了, 有 genid, 并且利用内核
Read-Copy-Update 来原子更新.
