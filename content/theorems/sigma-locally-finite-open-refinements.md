---
name: 'Regular spaces with σ-locally finite open refinements'
kind: general
concerns: {properties: [regular, paracompact]}
status: lean
lean: TopologyByExample.paracompactSpace_of_sigma_locallyFinite
---
## Statement

A [regular](../properties/regular.md) space is
[paracompact](../properties/paracompact.md) if every open cover
has an open refinement covering the space which is a countable union
of locally finite families.

## Proof

*Locally finite closed refinements.* Given an open cover, first
refine it by all open sets whose closures lie in members of the
cover. These sets cover by regularity. Apply the hypothesis, writing
the resulting open refinement in locally finite families
$\mathcal V_n$. Put $W_n=\bigcup\mathcal V_n$. Replace each
$V\in\mathcal V_n$ by the closed set
$$
    \overline V\setminus\bigcup_{k<n}W_k.
$$
This refines the original cover and still covers, since every
point lies in a first $W_n$. This same $W_n$ misses all later
families. In the first $n+1$ families local finiteness persists
on taking closures because any open set meeting a closure also
meets the original set.

*Open refinements.* Take such a locally finite closed refinement
$\mathcal F$. Every point has an open neighbourhood meeting only
finitely many members of $\mathcal F$. Refine the cover by these
neighbourhoods to another locally finite closed cover $\mathcal K$.
For each $F\in\mathcal F$ take an original cover member $U_F$
containing it and put
$$
   G_F=U_F\setminus\bigcup\{K\in\mathcal K:K\cap F=\varnothing\}.
$$
This is an open set containing $F$, since unions of locally finite
families of closed sets are closed. Each $K$ meets only finitely
many $F$, hence only finitely many $G_F$. A neighbourhood meeting
only finitely many $K$ thus meets only finitely many $G_F$,
as required. $\blacksquare$
