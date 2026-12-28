---
name: Disjoint closed sets in compact-bounded cut-point spaces
kind: general
concerns: {properties: [compact-bounded, cut-point-space]}
status: lean
lean: TopologyByExample.CutPointSpace.disjoint_array
---
## Statement

Every [compact-bounded](../properties/compact-bounded.md)
[cut-point space](../properties/cut-point-space.md) $X$ has a sequence
of pairwise disjoint closed sets each containing a sequence of pairwise
disjoint nonempty open sets of $X$.

## Proof

Use the [chain of closed sides](cut-point-space-disjoint-bands.md)
$\mathcal C$ with empty intersection. Each member has nonempty
interior, and a strictly smaller member lies in its interior.

Every sequence of members has a strict lower bound in $\mathcal C$.
Indeed some compact set meets all their interiors. It is covered by
finitely many complements of members of $\mathcal C$, so it misses
one member altogether. This member lies strictly inside every
member of the sequence.

Starting at any $A\in\mathcal C$, take a strictly decreasing sequence
$A=F_0\supsetneq F_1\supsetneq\cdots$ in $\mathcal C$.
The pairwise disjoint open sets
$$
\operatorname{int}F_{2i}\setminus F_{2i+2},\qquad i\in\mathbb N,
$$
are nonempty since each contains $F_{2i+1}\setminus F_{2i+2}$.
Choose a strict lower bound $G$ of the sequence in $\mathcal C$
and a strictly smaller member $H$.

The open sets all lie in the closed set $A\setminus\operatorname{int}G$.
It misses $H$, so we can repeat the construction starting with $H$.
This gives the required sequence of disjoint closed sets. $\blacksquare$
