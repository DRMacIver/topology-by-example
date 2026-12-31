---
name: Polar spaces of two-sided gaps
parameters: 'a gap $(A_\alpha,B_\alpha)_{\alpha<\omega_1}$ on $\mathbb N$'
conditions:
  - id: partitions
    statement: 'the initial layers are empty and the positive pairs partition the shifted tower complements'
    lean: '(G.Partitions)'
  - id: cofinal-if-small
    statement: 'if $\mathfrak t=\aleph_1$, each side is cofinal modulo finite sets in the polar of the other'
    lean: '(TopologyByExample.towerNumber = Cardinal.aleph 1 → TopologyByExample.Alpha.PolarGap.Cofinal G)'
lean:
  binders: '(G : TopologyByExample.TwoSidedGap.Data)'
  space: TopologyByExample.Alpha.PolarGap.Carrier G
  module: TopologyByExample.Spaces.AlphaTwoPolar
forms:
  subject: a polar space of a two-sided gap
---
## Definition

Take a [two-sided gap](../two-sided-gaps/index.md) on $\mathbb N$.
Its two families $\mathcal A=(A_\alpha)_{\alpha<\omega_1}$ and
$\mathcal B=(B_\alpha)_{\alpha<\omega_1}$ are strictly increasing
modulo finite sets, with $A_\alpha\cap B_\alpha=\varnothing$.
No $L\subseteq\mathbb N$ almost contains every $A_\alpha$ and meets
every $B_\alpha$ only finitely. Write $D\subseteq^* E$ for almost
containment, meaning that $D\setminus E$ is finite.

The *polar* $\mathcal F^\perp$ of a family of sets consists of all
subsets of $\mathbb N$ meeting each member of $\mathcal F$ only finitely.
Put
$$
I=\mathcal A^\perp,\qquad J=I^\perp.
$$
The *polar space* of the gap has underlying set
$X=\mathbb N\cup\{p,q\}$ with the natural numbers isolated.
Use the following basic neighbourhoods at the two extra points.
$$
\{p\}\cup(\mathbb N\setminus D)\quad(D\in J),\qquad
\{q\}\cup(\mathbb N\setminus E)\quad(E\in I).
$$
These form neighbourhood bases since both polars are closed under
finite unions.

Use the [shifted tower complements](../two-sided-gaps/index.md)
$H_\alpha=\mathbb N\setminus T_{\alpha+1}$ from a fixed tower of
least length. The partition condition means $A_0=B_0=\varnothing$
and $A_\alpha\cup B_\alpha=H_\alpha$ for $\alpha>0$.
The cofinality condition means that every member of $\mathcal A^\perp$
is almost contained in a $B_\alpha$ and every member of
$\mathcal B^\perp$ is almost contained in an $A_\alpha$.

## Description

The two [polars](results/polars.md) give distinct families of converging
sets at $p$ and $q$. The resulting space is
[countable](values/countable.md), [compact](values/compact.md) and
[Fréchet–Urysohn](values/frechet-urysohn.md).
It is [KC](results/kc.md) and [semiregular](values/semiregular.md)
but [fails Hausdorff separation](values/not-t2.md).
It is also [submaximal](values/submaximal.md), hence
[hereditarily paracompact](../../theorems/compact-submaximal-imply-hereditarily-paracompact.md).

A [partition](../two-sided-gaps/results/cleared.md) gives
[$\alpha_2$](values/alpha-2.md) in ZFC. The
[cofinality condition](results/cofinal.md) gives
[$\alpha_1$](values/alpha-1.md) and can be realised under the
[continuum hypothesis](../../axioms/ch.md).
If the [tower number](../../axioms/tower-number-aleph-one.md)
exceeds $\aleph_1$, [every gap suffices for $\alpha_1$](results/large.md).
Together these cases give an
[example with $\alpha_1$](../../spaces/polar-gap-one/index.md)
whenever [$\mathfrak t=\mathfrak c$](../../axioms/tower-number-continuum.md).
