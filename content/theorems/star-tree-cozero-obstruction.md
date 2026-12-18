---
name: An obstruction to cozero complementation in a tree of stars
kind: general
concerns:
  properties: [cozero-complemented]
status: lean
lean: TopologyByExample.RigidStarTree.not_cozero
---
## Statement

Form the [tree of stars](rigid-star-tree.md) from a space $B$ and a
centre $o$. Suppose $f:B\to[0,1]$ is continuous and vanishes on an
open set $R$ containing $o$ and at least two other points. Suppose
every continuous $g:B\to\mathbb R$ that vanishes wherever $f$ is
nonzero also vanishes throughout $R$. Then the tree is not
[cozero complemented](../properties/cozero-complemented.md).

## Proof

Use the [star projections](rigid-star-tree.md) $D_j$ and let
$J=\{j:D_j(1)\in R\}$. Define
$$
F(z)=\sup\big(\{0\}\cup\{f(D_j(z)):j\in J\}\big).
$$
On the star at $k$, all terms except possibly the one with $j=k$
are constant. Thus the restriction is constant or the maximum of
a constant and $f$. This proves continuity. Similarly
$$
U=\{z:D_j(z)\in R\text{ for every }j\in J\}
$$
is open, since its trace on each star is empty, the whole star or
the copy of $R$. It contains $1$ and $F$ vanishes on it.

Every point $z$ lies on some star indexed by $J$. Indeed, choose
distinct $b,c\in R\setminus\{o\}$. Then $z$ belongs to both stars
at $j=za_b^{-1}$ and $k=za_c^{-1}$. The
[alternative for two coordinates](rigid-star-tree.md) gives
$D_j(1)=D_j(k)=D_j(z)=b$ or $D_k(1)=D_k(j)=D_k(z)=c$.
Hence at least one of $j,k$ belongs to $J$.

Now let a continuous real function vanish wherever $F$ is nonzero.
On each star indexed by $J$ it must vanish on the copy of $R$ by
the hypothesis on $f$. Thus it vanishes everywhere on $U$. The two
cozero sets miss this nonempty open set and cannot have dense union.
$\blacksquare$
