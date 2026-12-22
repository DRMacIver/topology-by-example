---
name: The splitting number is at most the uniformity of the meagre ideal
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.splittingNumber_le_meagreUniformityNumber
concerns:
  properties: [second-category]
---
## Statement

The [splitting number](../axioms/splitting-number-aleph-one.md) satisfies
$$
\mathfrak s\le\operatorname{non}(\mathcal M),
$$
where the right-hand side is the [least size of a nonmeagre set in Baire space](../axioms/meagre-uniformity-aleph-one.md).

## Proof

Take a nonmeagre family $F\subseteq\mathbb N^{\mathbb N}$ of size $\operatorname{non}(\mathcal M)$. For $f\in F$ put $A_f=\{n:f(n)=0\}$. Fix an infinite $B\subseteq\mathbb N$. For each $k\in\mathbb N$ and $i\in\{0,1\}$ the functions taking value $i$ somewhere on $B$ beyond $k$ form a dense open set. Indeed a basic open set restricts only finitely many coordinates.

The intersection of these countably many dense open sets meets $F$, since its complement is meagre. For any $f$ in the intersection with $F$, both $B\cap A_f$ and $B\setminus A_f$ are infinite. Thus the infinite $A_f$ form a splitting family. $\blacksquare$
