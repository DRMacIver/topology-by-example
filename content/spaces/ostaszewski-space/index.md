---
name: Ostaszewski’s space
aliases: [Ostaszewski’s perfectly normal space]
construction: base
requires: [diamond]
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.Ostaszewski.nontrivial required_pos_diamond}
lean:
  type: TopologyByExample.Ostaszewski.OstaszewskiSpace required_pos_diamond
  module: TopologyByExample.Spaces.OstaszewskiUltranormal
forms:
  subject: Ostaszewski’s space
references:
- {source: encyclopedia-general-topology, locator: "pp. 166, 175", note: "For the space and the role of diamond."}
---
## Definition

Assume [diamond](../../axioms/diamond.md). Write $O$ as a disjoint
union of countably infinite levels $L_\alpha$ for $\alpha<\omega_1$,
and put $B_\alpha=\bigcup_{\xi<\alpha}L_\xi$. Choose guesses
$D_\alpha\subseteq B_\alpha$ so that for every $A\subseteq O$ the
equality $D_\alpha=A\cap B_\alpha$ holds for stationarily many
$\alpha$. Such guesses are obtained by numbering $O$ with the countable
ordinals and restricting to the club where the numbering carries
$B_\alpha$ onto $\alpha$.

Start with $L_0$ discrete. At stage $\alpha>0$, enumerate the points
of $B_\alpha$. Let $K_m$ be the union of the first basic neighbourhoods
of the first $m$ points. These compact open sets exhaust $B_\alpha$.
List the pairs $(x,\gamma)$ with $x\in L_\alpha$ and $\gamma\le\alpha$,
each infinitely often.

Run through the list with a strictly increasing integer $m$. For the
pair $(x,\gamma)$, take the closure $F$ of $D_\gamma$ in $B_\alpha$.
If $F$ is compact, pass on. Otherwise choose a point of $F\setminus K_m$
and a basic compact open neighbourhood of it disjoint from $K_m$.
Assign this neighbourhood to $x$ and increase $m$ enough to include
it in the next $K_m$. Write $U(x,j)$ for the set assigned at the
$j$th step, taking $U(x,j)=\varnothing$ when the step assigns
nothing to $x$. Give $x$ the basic neighbourhoods
$N(x,k)=\{x\}\cup\bigcup_{j\geq k} U(x,j)\qquad(k\in\mathbb N).$
Keep the neighbourhood bases of all earlier points.

## Description

Every uncountable subset of $O$ has a [countable part whose closure
contains a tail](results/tail.md). This accounts for both [hereditary
separability](hereditarily-separable.md) and the restriction on closed
sets that leads to [perfect normality](perfectly-normal.md).

The space is [first countable](first-countable.md) and [sequentially
compact](sequentially-compact.md), yet the open initial segments form
a cover with [no countable subcover](lindelof.md). Its
[one-point compactification](../ostaszewski-compactification/index.md)
is still sequentially compact but fails to be sequential.
