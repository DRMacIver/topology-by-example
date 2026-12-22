---
value: true
status: lean
lean: instance
---
Order the points by [specialisation](results/order.md). Give atoms
rank zero and every other tree the least ordinal strictly above the
ranks of all its children. Rank cannot increase on passing to a member
of the support. For $g_n(p,z)$ the only members of equal rank are
$g_j(p,z)$ with $j\ge n$. Thus mutual support membership forces
equality, and the space is $T_0$.

Take a nonempty [directed](../../glossary/dcpo.md) set $D$ and choose
$x\in D$ of least rank. The members of $D$ above $x$ are cofinal and
have that same rank. If $x$ is an atom it is the greatest element.
Otherwise these members lie on a single chain $g_j(p,z)$. Bounded
indices give a greatest member again.

For unbounded indices, $p$ is an upper bound of $D$. The
[chain limit](results/chain-limit.md) gives $p\in\overline D$, since
agreement at depth $m+1$ puts a point in $B_m(p)$. For every upper
bound $u$ the closed set $\overline{\{u\}}$ contains $D$, hence also
$p$. Thus $p$ is the least upper bound. $\blacksquare$
