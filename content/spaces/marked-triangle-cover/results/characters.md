---
name: Lifting abelian characters through surjections
order: 4
status: lean
lean: TopologyByExample.TriangleGroups.Marked.lift_gamma
---
## Statement

For any surjection $q:B\to A$ of abelian groups, every homomorphism
$\Pi\to A$ lifts to a homomorphism $\Pi\to B$.

## Proof

*Characters on the sheet stabiliser.* Choose words $d_i$ carrying
the marked sheet $1$ to sheet $i$, with $d_1=1$ and $d_0=w^{-1}$
for the [word $w$](labels.md). We can require
$d_{st(i)}=ab\,d_i$ for $i\ne1$. Indeed the four
[nontrivial cycles of $st$](marking.md) have length $55$ and
$(ab)^{55}=1$.

Write $A$ additively. For $f:H\to A$ put
$$
L_g(i)=f(d_{gi}^{-1}g d_i)\qquad(g\in D).
$$
Then $L_{gh}(i)=L_g(hi)+L_h(i)$. The sum over $i$ is a
homomorphism from $D$ and therefore vanishes, since $D$ is
[perfect](../../../theorems/triangle-fibre-product-perfect.md).
For $g=ab$ every summand except possibly that at $1$ vanishes
by the choice of representatives, so $L_{ab}=0$.

Set $z_i=L_a(i)$. Then $L_b(i)=-z_{t(i)}$ and
$$
z_{s(i)}=-z_i,\qquad z_0=0,\qquad
\sum_{i\text{ in row }j} z_i=0 \quad(0\le j<13).
$$
The first equation follows from $a^2=1$. The pairs cancel in the
total sum, giving the second, and $b^{17}=1$ gives the row sums.
In particular $f(u)=0$ for $u=waw^{-1}$, since $f(u)=L_a(0)$.
Applying this to the abelianisation shows $u\in[H,H]$.

Conversely any array satisfying the displayed equations gives such
labels. On the product of the sheets with $A$, let $a$ send
$(i,x)$ to $(s(i),x+z_i)$ and $b$ send it to $(t(i),x-z_{t(i)})$.
The equations give the first two power relations, and $ab$ adds
nothing in the second coordinate. Restricting to $H$ on sheet $1$
gives a homomorphism.

Lift the array to $B$, choosing one lift per pair and its negative
for the partner, with zero at $0$. For each row after the first,
subtract its sum at the initial entry and add the sum at its
partner in the first row. These corrections lie in $\ker q$.
The sum on the first row now vanishes too, since the total is zero.
The resulting character lifts $f$, as the labels of both generators
reduce to the original labels and $L_h(1)=f(h)$ for $h\in H$.

*Passing to the fibre product.* Put $K=\ker(\lambda|_H)$.
In $E=H/[H,K]$ the map onto $G=A_{17}$ has central kernel.
Since $G$ is perfect, $[E,E]$ maps onto $G$ and every element
of $E$ differs from one in $[E,E]$ by a central element.
Thus $[E,E]$ is perfect. The image of $u$ is in $[E,E]$
and lifts $(0\,3)(7\,11)$ as an involution. By the
[central extension test](../../../theorems/triangle-central-extension.md)
the kernel in $[E,E]$ is trivial, or equivalently
$$
K\cap[H,H]=[H,K].
$$

Both projections of $\Pi$ are onto by [surjectivity on the labels](labels.md).
For $x\in\Pi$ projecting to $1$ in $H$, choose $y\in[\Pi,\Pi]$
with the same second coordinate, possible since $D'$ is perfect.
Then $xy^{-1}\in[H,K]\times\{1\}$ by the displayed equality.
Each commutator in $[H,K]$ lifts to one in $\Pi$ by taking the
$K$ element with trivial second coordinate. So $x\in[\Pi,\Pi]$.
Every abelian character therefore factors through $H$, where
we have already constructed the desired lift. $\blacksquare$
