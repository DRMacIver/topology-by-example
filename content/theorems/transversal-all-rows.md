---
name: 'Cofinite capture on every row can be tested on disjoint rows'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1]
status: lean
lean: TopologyByExample.Alpha.Transversal.allRowsAt_iff_disjoint
---
## Statement

Fix $x\in X$. Write $A\to x$ if each neighbourhood of $x$ contains
all but finitely many points of $A$. Consider a sequence of countably
infinite sets $S_n\to x$, called *rows*. They may overlap or repeat.
A *thinning*
chooses an infinite $T_n\subseteq S_n$ for each $n\in\mathbb N$.

**Cofinite capture on every row** holds at $x$ if the following
implication holds for every such sequence.

* Suppose that for every thinning there is a set $B\to x$ meeting
  every $T_n$. The set $B$ may depend on the thinning.
* Then there is a single set $A\to x$ such that $S_n\setminus A$
  is finite for every $n$.

A space has cofinite capture on every row if this holds at each point.

Cofinite capture on every row holds at $x$ if and only if the
implication holds for pairwise disjoint rows.

## Proof

*From disjoint rows to arbitrary rows.* Assume the implication for
disjoint rows. Take arbitrary rows $S_n\to x$ satisfying the thinning
hypothesis. It remains true on every infinite set of indices. Indeed,
extend a thinning on those indices by taking $T_n=S_n$ on all the
omitted indices. A converging set meeting every row of the extension
meets all the prescribed rows.

The [lemma allowing finite rows](transversal-all-rows-traces.md)
now gives the required $A$. It assigns each point to the first row
in which it occurs. In this way the rows become disjoint, though
some may become finite.

*From arbitrary rows to disjoint rows.* Restrict the implication to
pairwise disjoint rows. $\blacksquare$

## Relation to the full transversal dichotomy

Cofinite capture on every row gives the
[unrestricted full dichotomy](transversal-overlap.md), which asks
only that the set of indices $n$ with $S_n\setminus A$ finite be
infinite. In particular it gives the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md).
For disjoint rows, choosing a point of each $B\cap T_n$ gives a full
transversal converging to $x$, and any such transversal serves as $B$.

Under [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md)
the unrestricted full dichotomy can hold
[without cofinite capture on every row](transversal-all-rows-separation.md)
even in a countable Hausdorff space whose countable power is
strongly Fréchet–Urysohn.

Property [$\alpha_1$](../properties/alpha-1.md) gives the conclusion
for every sequence of rows, independently of the thinning hypothesis.
Two other ways to obtain cofinite capture on every row use
[countable $cs^*$-networks on countable subsets](transversal-all-rows-network.md) or
[analytic families of sets](transversal-all-rows-analytic.md).
Having the conclusion for every row makes it possible to
[choose the same tails in many topologies](transversal-all-rows-joint.md),
which gives an exact [product criterion](transversal-all-rows-product.md).
