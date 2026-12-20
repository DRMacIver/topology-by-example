---
name: Finite powers preserve strategies for finite and compact targets
kind: general
status: lean
lean: TopologyByExample.CoverGames.WinsWith.finite_power
concerns:
  properties: [omega-menger, omega-rothberger, strategically-k-menger, strategically-k-rothberger]
---
## Statement

In each inning the first player presents a family of proper open sets
such that every target lies in one member. The targets are either
[all finite subsets](../properties/omega-rothberger.md) or
[all compact subsets](../properties/strategically-k-rothberger.md).
The second player chooses one member per inning, or finitely many in
the finite-choice version, aiming to have each target contained in
one selected member.

A winning strategy for the second player on $X$ gives one on every
finite power $X^d$ with the same choice rule and the same
[prescribed schedule](menger-eventual-forgetting.md) of visible covers.

## Proof

If $K$ is compact and $W$ is an open neighbourhood of $K^d$, there
is an open neighbourhood $U$ of $K$ with $U^d\subseteq W$.
For $d\ge2$, apply the tube lemma to $K^{d-1}\times K$ inside $W$.
In the resulting open rectangle, use induction to find a power of a
neighbourhood inside the first factor, then intersect that neighbourhood
with the second factor. The cases $d=0,1$ are immediate.

To a cover $\mathcal W$ of the power associate all open sets $U$ of
$X$ with $U^d\subseteq W$ for some $W\in\mathcal W$. The family
excludes $X$. For any target $K$ in $X$ some $W$ contains the target
$K^d$, so the preceding argument puts $K$ inside a member of the
associated family. Play the given strategy on these families and
lift each selection $U$ to a witnessing $W$ fixed in advance. This
uses just the prescribed covers. The union of the coordinate
projections of any target in the power is a target in $X$. When
a selected $U$ contains this union, the corresponding $W$ contains
the original target.
$\blacksquare$
