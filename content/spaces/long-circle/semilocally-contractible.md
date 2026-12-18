---
value: false
status: lean
lean: TopologyByExample.LongCircle.not_semiContractible
---
The [continuous bijection](weakly-contractible.md) $q:L\to M^*$
is not nullhomotopic. Otherwise, composing a nullhomotopy with the
sequentially continuous inverse $q^{-1}$ would contract the
[long ray](../long-ray/contractible.md). The composition is continuous
because $[0,1]\times L$ is [first countable](../long-ray/first-countable.md).

Every [neighbourhood](index.md) $U$ of $\infty$ contains $q([a,\infty))$
for some $a\in M$. Choose a [path](../long-ray/path-connected.md)
$p$ from $0$ to $a$ in $L$. The homotopy
$$
(t,x)\longmapsto q(\max\{p(t),x\})
$$
deforms $q$ to a map with image in $U$. If the inclusion $U\hookrightarrow M^*$
were nullhomotopic, so would be $q$. $\blacksquare$

Consequently the long circle is
[not weakly locally contractible](../../theorems/weakly-locally-contractible-implies-semilocally-contractible.md)
and hence [not contractible](../../theorems/contractible-implies-weakly-locally-contractible.md).
