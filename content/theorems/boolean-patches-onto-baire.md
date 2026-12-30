---
name: 'Coding Baire space in every nonempty open part of a product'
kind: general
concerns:
  properties: [projectively-menger, omega-menger]
  operators: [product]
status: lean
lean: TopologyByExample.NodecOrbit.Good.onto_patch
---
## Statement

Let $S$ be a subgroup of Baire space under bitwise exclusive or as
in the [Luzin subgroup construction](luzin-boolean-pair-subgroup.md).
For any two [translated refinements](translated-nodec-traces.md)
$X_r(S),X_s(S)$, every nonempty open subspace $W$ of their product
maps continuously onto [Baire space](../spaces/baire-space/index.md) $P$.
This only uses that $S$ contains the eventually zero branches
and $C(S^2)=P$ for the [pair code](boolean-pair-code.md).

## Proof

Take a nonempty open rectangle $U\times V\subseteq W$. The set
$U$ contains $S\cap A$ for some nonempty ordinary cylinder $A$.
Indeed $U$ contains a nonempty basic trace and the underlying open
test contains such a cylinder. Similarly $V$ contains $S\cap B$.
Choose $k$ large enough that these cylinders constrain only the
first $k$ coordinates. Since $S$ contains all eventually zero
branches, we can change those entries of any $x\in S$ to get
a point in $U$ or $V$ at will.

On $W$ take the continuous map $(x,y)\mapsto (C(x,y)(n+k))_{n\in\mathbb N}$.
To hit a given branch, prepend $k$ arbitrary entries and code the
result by a pair from $S$. Modify their first $k$ entries to land
in the rectangle. The remaining entries of the code do not change. $\blacksquare$
