---
value: true
status: lean
lean: TopologyByExample.PinchedStrip.cozero
---
Any continuous real function on $X$ agrees at $t^+$ and $e(t)$, since
$e(t)\in\overline{\{t^+\}}$. A [cozero set](../../glossary/zero-and-cozero-sets.md)
in $X$ thus has the form $p^{-1}(U)$ for a cozero set $U$ in $K$.
Put $D=q^{-1}(U)$.

Take a countable base of nonempty open sets $J$ for $(0,1]$. For each
$J$ put
$$
A_J=\{x\in L:(x,t)\in D\text{ for some }t\in J\}.
$$
It suffices to test $t$ in a countable dense subset of $J$, since $D$
is open. Thus $A_J$ is a countable union of cozero sets, hence cozero.
Choose a [cozero complement](../closed-long-ray/cozero-complemented.md)
$B_J$ in $L$. The dense set $A_J\cup B_J$ contains $\infty$.
Otherwise its complement would be a countable intersection of open
neighbourhoods of $\infty$ and hence contain a final interval by
[boundedness of countable sets](../long-ray/results/countable-sets-bounded.md).

The set $H=\bigcup_J B_J\times J$ is cozero since the $J$ are cozero
in $I$ and cozero sets are closed under finite intersections and
countable unions. It is disjoint from $D$. Each $x\in A_J\cup B_J$
has some $t\in J$ with $(x,t)\in D\cup H$. It follows that $D\cup H$
meets every nonempty open rectangle, since every nonempty open set
of heights contains some $J$. Taking $x=\infty$ also gives density
on the long edge.

A continuous function defining $H$ vanishes on the entire bottom edge
and therefore descends through $q$. It defines a cozero set $W$ in $K$
with $q^{-1}(W)=H$. Thus $p^{-1}(W)$ is disjoint from $p^{-1}(U)$
and their union is dense on both $K$ and $I^+$. $\blacksquare$
