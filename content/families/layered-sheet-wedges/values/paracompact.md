---
property: paracompact
value: true
status: lean
lean: instance
---
Choose a cover member $U$ containing $p$ and a
[closed neighbourhood](regular.md) $K$ of $p$ contained in $U$.
The complement of $p$ is a disjoint sum of metrizable spaces and
hence paracompact. Take a locally finite open refinement there,
remove $K$ from every member, and add $U$. The resulting open cover
is locally finite at $p$ since only $U$ meets the interior of $K$,
and remains locally finite elsewhere. $\blacksquare$
