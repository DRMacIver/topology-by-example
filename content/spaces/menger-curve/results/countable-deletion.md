---
name: Connectedness after countable deletions
status: lean
lean: TopologyByExample.MengerCurve.countable_deletion
---
## Statement

If $A$ is a countable subset of the Menger curve, then $M\setminus A$
is connected.

## Proof

For each coordinate $i$ let $C_i$ be the middle-thirds Cantor set with
the $i$th coordinates of all points of $A$ deleted. These sets are
nonempty since the Cantor set is uncountable.

*A connected subset.* The product $C_1\times C_2\times C_3$ lies in
$M\setminus A$ by the [segment construction](segments.md).
Any two of its points can be joined in $M\setminus A$ by changing one
coordinate at a time. The two fixed coordinates ensure that the entire
segment belongs to $M$ and avoids $A$. Thus one component $K$ of
$M\setminus A$ contains the product. The same argument shows that $K$
contains every point of the cube with at least two coordinates in
their respective $C_i$.

*Density.* For every countable $A$ and every $x\in M$ we show by
induction on $n$ that $K$ contains a point within distance $3^{-n}$
of $x$ in the [maximum metric](../metrizable.md). For $n=0$ any point of
the product suffices.

Write $x=f_d(y)$ with $y\in M$ by [self-similarity](self-similar.md).
Apply the inductive assertion to $y$ with the countable set
$A'=M\cap f_d^{-1}(A)$ deleted. To see that the corresponding
component maps into $K$, choose a point $q$ in the Cantor product
for $A'$ whose $i$th coordinate also avoids all $3a_i-d_i$ with
$a\in A$. These extra exclusions are countable. At least two entries of
$d$ are $0$ or $2$. In each of those coordinates $f_d(q)$ lies in
the corresponding $C_i$, so $f_d(q)\in K$. The image of the component
is connected, avoids $A$ and meets $K$, hence lies in $K$. The point
given by induction maps to a point within distance $3^{-(n+1)}$ of $x$.

Thus $K$ is dense in $M\setminus A$. The closure of a connected set
in this subspace is connected, proving the assertion. $\blacksquare$
