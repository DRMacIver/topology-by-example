---
name: 'Closures of open sets meet in the coarse topology of a rich colouring'
kind: general
concerns:
  properties: [connected]
status: lean
lean: TopologyByExample.ContactRigid.coarse_contact
---
## Statement

Let a group $G$ act on $X$ and let $c=(t,m):X\to\{0,1,2\}^2$ be a
colouring. The *coarse topology* of $c$ has a subbase consisting of the sets
$$
\{x\in X:t(gx)=i\}\qquad(g\in G,\ i\in\{0,1\}).
$$
Thus a set $U$ is open if and only if for each $x\in U$ there is a finite
$J\subseteq G$ with $B(x,J)\subseteq U$, where
$$
B(x,J)=\{y:t(gy)=t(gx)\text{ for all }g\in J\text{ with }t(gx)\ne2\}.
$$

If $c$ is [rich](rich-colourings.md) on $D\subseteq X$, then the closures
of any two nonempty open sets in the coarse topology have infinitely many
common points in $D$.

## Proof

*Claim: if $t(gy)=2$ for all $g\in J$, then
$y\in\overline{B(x,J)}$ for every $x\in X$.* Let $J'\subseteq G$ be
finite. Since $c$ is rich, there is $z$ with $t(gz)=t(gx)$ for $g\in J$
and $t(gz)=t(gy)$ for $g\in J'\setminus J$. Then $z\in B(x,J)$. Also
$z\in B(y,J')$, since the elements of $J\cap J'$ impose no condition
there.

Given nonempty open sets $U$ and $V$, take $B(x,J)\subseteq U$ and
$B(y,J')\subseteq V$. Since $c$ is rich on $D$, outside any finite set
there is $z\in D$ with $t(gz)=2$ for all $g\in J\cup J'$. By the claim
$z\in\overline U\cap\overline V$. $\blacksquare$

Translating the subbase by an element of $G$ permutes it, so $G$ acts by
homeomorphisms of the coarse topology. If $c$ is
[separating](rich-colourings.md), the coarse topology is Hausdorff. Indeed,
if $t(gx)=0$ and $t(gy)=1$, then $\{t(g\,\cdot)=0\}$ and
$\{t(g\,\cdot)=1\}$ are disjoint open neighbourhoods of $x$ and $y$.
