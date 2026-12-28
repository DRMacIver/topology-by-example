---
name: Disjoint open sets along a chain of cuts
kind: general
concerns: {properties: [cut-point-space]}
status: lean
lean: TopologyByExample.CutPointSpace.marked_bands
---
## Statement

Every [cut-point space](../properties/cut-point-space.md) has a nonempty
chain $\mathcal C$ of nonempty closed sets with empty intersection and a
pairwise disjoint family $\mathcal M$ of open sets with the following
properties.

* Each member of $\mathcal M$ contains a closed nonisolated point and
  misses some member of $\mathcal C$.
* Each member of $\mathcal C$ contains a member of $\mathcal M$.

## Proof

Use the closed sides $D_p$ from the
[quasi-H-closed obstruction](cut-point-space-implies-not-quasi-h-closed.md).
Some nonempty chain $\mathcal C$ has empty intersection, since otherwise
the closed-point argument there would give every nonempty chain a lower
bound and hence give a minimal side. Every member of $\mathcal C$ has
nonempty interior and contains a strictly smaller member. Moreover, every
strict inclusion $D_q\subsetneq D_p$ gives $D_q\subseteq\operatorname{int}D_p$,
since $p\in D_q$ would imply $D_p\subseteq D_q$.

Call $\operatorname{int}A\setminus B$ a band when $A,B\in\mathcal C$.
Each $A\in\mathcal C$ contains a band with a closed nonisolated point.
Indeed, take $B\subsetneq H\subsetneq A$ in the chain. The proper
nonempty closed set $H$ cannot be open by connectedness.
Any point in $H\setminus\operatorname{int}H$ belongs to the band, is
nonisolated, and so is [closed](cut-point-space-open-or-closed.md).

Choose a maximal pairwise disjoint family $\mathcal M$ of bands
containing such points, using Zorn's lemma. Each band misses its
lower end $B$. Suppose no chosen band lies in some $F\in\mathcal C$.
Take $G\subsetneq F$ in the chain and $z\in F\setminus G$.
Every chosen band $\operatorname{int}A\setminus B$ meeting $G$ also
meets the complement of $F$. Hence $B\subsetneq G$ and $F\subsetneq A$,
so the band contains $z$.

At most one chosen band can therefore meet $G$. If there is one,
its lower end $B$ misses every chosen band. Otherwise $G$ itself
misses every chosen band. In either case we can add a band inside
this member of the chain, contradicting maximality. $\blacksquare$
