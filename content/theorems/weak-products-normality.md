---
name: 'Normality of a weak product tested with binary coordinates'
kind: general
concerns: {properties: [normal, t1]}
status: lean
lean: TopologyByExample.WeakProduct.normal_iff
references:
  - source: qagt-v35n1-p1-tkachuk
    locator: 'p. 9, definition before Theorem 4.8'
    note: 'The convention for the σ-product. The normality test is a separate argument.'
---
## Statement

For a tuple $b\in\prod_{i\in I}X_i$ write
$$
  \sigma_b=\{x\in\textstyle\prod_i X_i:S(x)=\{i:x_i\ne b_i\}
       \text{ is finite}\}
$$
with the subspace topology. This is the **weak product** or
**$\sigma$-product** with centre $b$. Write $B(J)$ for the weak
product of copies of the discrete two-point space indexed by $J$,
centred at zero. Identify its elements with finite subsets of $J$.

Suppose $I$ is infinite, each $X_i$ is [T₁](../properties/t1.md)
with at least two points, and $0<|L|\le |I|$. For each $i$ suppose
there is a family $(P_{i\ell})_{\ell\in L}$ of open subsets of $X_i$
such that

- each point of $X_i$ belongs to only finitely many $P_{i\ell}$,
- $b_i\notin\overline{P_{i\ell}}$ for all $\ell$, and
- the complement of each neighbourhood of $b_i$ is covered by
  finitely many $P_{i\ell}$.

Then $\sigma_b$ is [normal](../properties/normal.md) if and only
if the space
$$
  Z_Q=\prod_{i\in Q}X_i\times B(\{0,1\}\times I\times L)
$$
is normal for every finite $Q\subseteq I$.

## Proof

*Normal test spaces give a normal weak product.* Write $x_Q$ for
the projection onto $Q$. With $c=0,1$ put
$$
  M_c(x,Q)=\{(c,i,\ell):i\notin Q,\ x_i\in P_{i\ell}\}.
$$
This is finite since only $i\in S(x)$ contribute and the families
are point-finite.

Let $A_0,A_1$ be disjoint closed subsets of $\sigma_b$. In $Z_Q$
take the closures of
$$
  \{(x_Q,M_c(x,Q)):x\in A_c\},\qquad c=0,1.
$$
The two closures are disjoint. Indeed a common point would have
empty second coordinate, since each individual bit can be tested
by an open set. If $(v,\varnothing)$ belongs to the closure for
$c$, extend $v$ by $b$ outside $Q$. Every basic neighbourhood of
this extension meets $A_c$. Require $x_Q$ close to $v$, and for
each of the finitely many tests at $b_i$ off $Q$ forbid the bits
of a finite family covering the complement of the required
neighbourhood. These conditions give a neighbourhood of
$(v,\varnothing)$ in $Z_Q$. Thus the extension belongs to $A_c$,
which is impossible for both values of $c$.

Choose disjoint open sets $U_c(Q)$ containing the respective
closures. For $x\in A_c$ find a neighbourhood $W_x$ with the
following properties for $z\in W_x$.

1. Every membership $x_i\in P_{i\ell}$ also holds for $z_i$.
2. For any $y\in\sigma_b$ whose memberships are likewise retained
   by $z$, put $Q=S(x)\cap S(y)$. Then
   $$
   (z_Q,M_c(x,Q)\cup M_{1-c}(y,Q))\in U_c(Q).
   $$

The first requirement uses finitely many open conditions. For the
second, take each of the finitely many $Q\subseteq S(x)$ and a
basic neighbourhood of $(x_Q,M_c(x,Q))$ inside $U_c(Q)$. Impose its
tests on $z_Q$. Any added bits come from indices outside $S(x)$,
where $x_i=b_i$. For the finitely many such bits tested, require
$z_i$ outside the corresponding $\overline{P_{i\ell}}$. This is a
neighbourhood condition at $x$ and prevents those bits from being
added.

If $z\in W_x\cap W_y$ for $x\in A_0$ and $y\in A_1$, the second
requirement puts the same point in $U_0(Q)$ and $U_1(Q)$. Hence the
unions of the interiors of the $W_x$ on the two sides separate
$A_0$ and $A_1$.

*A normal weak product gives normal test spaces.* More generally,
each $Z_Q$ embeds as a closed subspace of the weak product about
any centre $a$. The index set of the bits has cardinality $|I|$,
as does $I\setminus Q$. Match them bijectively. At each axis
$i\notin Q$ use the closed discrete pair consisting of $a_i$ and
one other value, reading $a_i$ as zero. Leave the axes in $Q$
unrestricted. The coordinate bijections in both directions are
continuous, and the restrictions to closed pairs define a closed
subspace. Normality passes to closed subspaces. $\blacksquare$
