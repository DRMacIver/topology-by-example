---
name: Continuous maps depend only on colour on each sufficiently high cone
kind: general
concerns: {properties: [second-countable, t0, projectively-sigma-compact]}
status: lean
lean: TopologyByExample.ProjectiveTree.Presentation.factor
---
## Statement

Under the hypotheses and notation of the [Souslin tree covering
theorem](souslin-colours-hereditarily-lindelof.md), take a continuous
map $f:X\to Z$ into a [second-countable](../properties/second-countable.md)
[$T_0$](../properties/t0.md) space. There exists a countable ordinal
$\alpha$ such that for every node $s$ of height at least $\alpha$
there is a continuous $F_s:Y\to Z$ satisfying
$$
f(p(x))=F_s(q(p(x)))\qquad(x\ge s).
$$

## Proof

First fix an open subset $U$ of $X$. Apply the minimal-node argument
of the covering theorem to the one-member family $\{U\}$. Above the
resulting bound, any $x\ge s$ with $p(x)\in U$ has a basic colour
neighbourhood $B_n$ that suffices for membership in $U$ throughout
$\uparrow s$, since the witnessing minimal node lies below $s$.
The union of these colour neighbourhoods is an open set $V_s$ with
$$
p(x)\in U\iff q(p(x))\in V_s\qquad(x\ge s).
$$

Do this for the inverse images of a countable basis of $Z$ and
take a common bound. On any cone above the bound, two nodes of
the same colour have the same image under $f\circ p$, since
$Z$ is $T_0$. Every colour occurs there, defining $F_s$ on the
whole of $Y$. Its basic inverse images are open by the first
paragraph. $\blacksquare$
