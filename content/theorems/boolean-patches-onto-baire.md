---
name: 'Every nonempty open part of a product of two translated refinements of the Luzin subgroup maps continuously onto Baire space'
kind: general
concerns:
  properties: [projectively-menger, omega-menger]
  operators: [product]
status: lean
lean: TopologyByExample.NodecOrbit.Good.onto_patch
---
## Statement

Let $S$ be a subgroup of [Baire space](../spaces/baire-space/index.md)
$P=\mathbb N^{\mathbb N}$ under coordinatewise bitwise exclusive or with the
four properties listed in the
[Luzin subgroup construction](luzin-boolean-pair-subgroup.md). Let $r,s$ be free
ultrafilters on $\mathbb N$ and take the
[translated refinements](translated-nodec-traces.md) $X_r(S)$ and $X_s(S)$.
Every nonempty open subspace of $X_r(S)\times X_s(S)$ maps continuously onto $P$.

## Proof

Let $W$ be a nonempty open subspace and $C$ the
[pair code](boolean-pair-code.md), so $C(S^2)=P$.
Take a nonempty open rectangle $U\times V\subseteq W$. The set
$U$ contains $S\cap A$ for some nonempty ordinary cylinder $A$.
Indeed $U$ contains a nonempty basic trace and the underlying open
test contains such a cylinder. Similarly $V$ contains $S\cap B$.
Choose $k$ large enough that these cylinders constrain only the
first $k$ coordinates. Since $S$ contains all eventually zero
sequences, we can change those entries of any $x\in S$ to get
a point in $U$ or $V$ at will.

On $W$ take the continuous map $(x,y)\mapsto (C(x,y)(n+k))_{n\in\mathbb N}$.
To hit a given sequence, prepend $k$ arbitrary entries and code the
result by a pair from $S$. Modify their first $k$ entries to land
in the rectangle. The remaining entries of the code do not change. $\blacksquare$

The argument uses only that $S$ is a subgroup containing the eventually zero
sequences and that $C(S^2)=P$.
