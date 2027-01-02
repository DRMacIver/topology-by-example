---
name: 'Uniquely homogeneous extension of the Cantor cube of weight $\mathfrak c$'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CantorCubeContinuum.HomogeneousStar
  module: TopologyByExample.Spaces.TransversalCubeExtensions
forms:
  subject: 'the uniquely homogeneous extension of the Cantor cube of weight $\mathfrak c$'
---
## Definition

Let $C=\{0,1\}^{\mathbb R}$ be the
[Cantor cube of weight $\mathfrak c$](../cantor-cube-continuum/index.md)
and put $Y=C\times\mathbb R$. Give $K=\{o\}\sqcup(Y\times\mathbb N)$
the [uncountable block topology](../../theorems/uncountable-hyperconnected-block.md)
with $A=Y\times\mathbb N$ and extra point $o$. The set $A$ is
uncountable since $Y$ contains a copy of $\mathbb R$.

The [rigid cylinder block](../../theorems/rigid-cylinder-block.md)
has underlying set $B=K\sqcup Y$. A set $V\subseteq B$ is open
when its traces on $K$ and $Y$ are open and for each $y\in V\cap Y$
we have $(y,n)\in V$ for all sufficiently large $n$.
These conditions are preserved by unions and finite intersections.

Form the [tree of stars](../../theorems/rigid-star-tree.md) on $B$.
Its points form the free group $G$ on generators $a_b$ for
$b\in B\setminus\{o\}$. Each element of $G$ is a finite word in the
generators and their inverses with no adjacent inverse pair.
Multiplication concatenates words and cancels adjacent inverse pairs.
The star at $g\in G$ is given
by the map $s_g:B\to G$ with
$$
 s_g(o)=g,\qquad s_g(b)=ga_b\quad(b\ne o).
$$
A set $U$ is open in $G$ exactly when $s_g^{-1}(U)$ is open in $B$
for every $g$. These sets form a topology since inverse images
preserve unions and intersections. This is the
[extension](../../theorems/uniquely-homogeneous-extension.md) $G=E(C)$.

## Description

The space is [uniquely homogeneous](uniquely-homogeneous.md) and
[$T_1$](t1.md). It [fails to be Hausdorff](t2.md).
In the star at the identity, $s_1[C\times\{0\}]$ is the copy
of $C$ at real height zero. It contains
[a copy of $\beta\mathbb N$](contains-beta-nat.md).
The space [fails the full transversal dichotomy](full-transversal-dichotomy.md)
and [fails the partial transversal dichotomy](partial-transversal-dichotomy.md).
Both failures [persist in every neighbourhood](results/neighbourhoods.md).
