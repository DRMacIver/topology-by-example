---
name: An ordered-column presentation
status: lean
lean: TopologyByExample.MinimalHausdorff.homeomorph
order: 4
references:
  - {source: steen-seebach-2e, locator: "Example 100, p. 119"}
---
## Statement

Let $A = \{1,2,3,\ldots,\omega,\ldots,-3,-2,-1\}$ carry the order topology
for the displayed order, and let $\mathbb{Z}_{>0}$ be discrete. Form
$Y = (A \times \mathbb{Z}_{>0}) \cup \{\alpha,\beta\}$ by adding two points.
The product is an open subspace. Neighbourhood bases at the added points are
$$P_N = \{\alpha\} \cup \{(i,j): i>0,\ j\ge N\},\qquad
Q_N = \{\beta\} \cup \{(-i,j): i>0,\ j\ge N\},$$
where $N\ge1$ and $i,j$ are integers.

There is a homeomorphism $h:Y\to X$ given, for positive integers $i,j$, by
$$h(\alpha)=a,\quad h(\beta)=b,\quad h(\omega,j)=c_{j-1},\quad
h(i,j)=x_{j-1,i-1},\quad h(-i,j)=y_{j-1,i-1}.$$

## Proof

Each integer point of $A$ is isolated. A neighbourhood base at $\omega$ consists of
$$D_M=\{\omega\}\cup\{i,-i:i\ge M\},\qquad M\ge1.$$
Indeed, an interval about $\omega$ contains all sufficiently large positive integers
and all negative integers of sufficiently large absolute value. Taking the larger
of the two bounds gives a set $D_M$ inside that interval. Conversely, $D_1=A$ and,
for $M>1$, $D_M$ is the interval between $M-1$ and $-(M-1)$ in the displayed order.

The map $h$ is bijective. It sends $P_N$ to $A_{N-1}$, $Q_N$ to $B_{N-1}$,
and $D_M\times\{j\}$ to $C_{j-1,M-1}$. It sends the remaining singleton
basic neighbourhoods to the singletons of $x_{n,m}$ and $y_{n,m}$. Thus $h$
and its inverse send basic open sets to basic open sets, so $h$ is a
homeomorphism. $\blacksquare$
