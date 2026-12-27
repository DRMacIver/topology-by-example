---
name: 'Regular open windows'
order: 3
when: [dense]
status: lean
lean: TopologyByExample.InitialRows.regular_window
---
## Statement

If $D$ is dense in $2^L$, every window $W(F,u)$ is
[regular open](../../../glossary/regular-open-set.md).

## Proof

Put $W=W(F,u)$, take $p\notin W$ and let $V$ be any window
containing $p$. At some $i\in F$ the prefix $p$ is undefined or
its bit differs from $u(i)$. Thus the tests for $V$ are compatible
with requiring the opposite bit to $u(i)$ at $i$.

The resulting [nonempty window](windows.md) lies in $V$ and is
disjoint from $W$, hence also from $\overline W$. Therefore
$p\notin\operatorname{int}\overline W$. Since $W$ is open this gives
$\operatorname{int}\overline W=W$. $\blacksquare$
