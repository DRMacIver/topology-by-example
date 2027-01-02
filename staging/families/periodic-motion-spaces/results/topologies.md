---
name: The four topologies
order: 8
status: lean
lean: TopologyByExample.PeriodicMotion.Space.exists_topology
---
## Statement

Let $c=(c_1,c_2)$, $p$ and $S$ be as [fixed in the definition](../index.md), and let
$S'=S$ or $S'=\varnothing$ according to whether the space is to have a compact test set. There is a
topology on $X$ with the following properties.

1. The space is $T_1$, connected and not compact. It is Hausdorff or hyperconnected, as chosen.
2. The homeomorphisms of the space are exactly the motions.
3. The set $\{p\}\cup S'$ is compact and $\{x:c_2(x)\ne 2\}$ is open. If
   $S'=\varnothing$, then every compact set is finite.
4. The closures of any two nonempty open sets meet.
5. If $g\ne 1$ is a motion, then the subspace $\{x:gx\ne x\}$ is not
   [Urysohn](../../../properties/urysohn.md).
6. The space is not [strongly locally homogeneous](../../../properties/strongly-locally-homogeneous.md).
7. Every set that is open and dense in the coarse topology is open and dense.

## Proof

Let $\sigma$ be the topology that the [refinement theorem](refinement.md) gives for
$c$, $p$ and $S'$. Its hypotheses hold by the choice of $c$, $p$ and $S$. A space that is infinite,
connected and $T_1$ has no finite nonempty open set, since such a set would be closed.
In particular nonempty $\sigma$-open sets are infinite.

*A filter.* Let $B=\{x:c_1(x)=1,\ c_2(x)\ne 2\}$. This set is $\sigma$-open. Let
$\mathcal D$ consist of the sets that contain
$D\cap\bigcap_{g\in F}g^{-1}(B)$ for some $\sigma$-open dense set $D$ and some finite set $F$ of motions. The
intersection of the $g^{-1}(B)$ is $\sigma$-open, and it is not empty, since richness gives a point
$x$ with $c(gx)=(1,0)$ for all $g\in F$. So it meets $D$, and $\mathcal D$ is a
filter. It is invariant under motions.

*Each point is separated from a member of $\mathcal D$.* Given $x\in X$, there are disjoint $\sigma$-open sets
$V,W$ with $x\in V$ and $W\in\mathcal D$. To see this take a point $z$ with $c(z)=(0,0)$ and a motion
$g$ with $gx=z$. Put $V=\{y:c_1(gy)=0\}$ and $W=g^{-1}(B)$.

*The Hausdorff case.* Use $\sigma$ itself. Of the properties 1–4 and 7 only noncompactness
is not part of the refinement theorem. In a compact Hausdorff space two distinct points have neighbourhoods with
disjoint closures, while any two nonempty $\sigma$-open sets have intersecting closures.

*The hyperconnected case.* Let $\tau$ consist of $\varnothing$ and the $\sigma$-open sets in
$\mathcal D$. This is a topology coarser than or equal to $\sigma$. We check the properties.

* Two nonempty $\tau$-open sets are in $\mathcal D$, so they meet. Thus $\tau$ is hyperconnected, and it
  is connected and has property 4.
* The complement of a point is $\sigma$-open, and it is $\sigma$-dense, since points are not
  $\sigma$-open. So it is in $\mathcal D$, and $\tau$ is $T_1$.
* A set that is coarsely open and dense is $\sigma$-open and $\sigma$-dense, and hence in $\mathcal D$. It is
  $\tau$-open and $\tau$-dense, which is property 7.
* The set $\{p\}\cup S'$ is $\sigma$-compact, hence compact in the coarser topology $\tau$. The $\sigma$-open set
  $\{c_2\ne 2\}$ contains $B$, so it is $\tau$-open.

*Homeomorphisms for $\tau$.* Motions are continuous since $\mathcal D$ is invariant.
Let $e$ be a homeomorphism for $\tau$. We show that it is $\sigma$-continuous. Let
$U$ be $\sigma$-open and $e(x)\in U$, and take $V$ and $W$ for $x$ as above. The set
$W$ is $\tau$-open, so $e(W)$ is $\tau$-open, and it is a $\sigma$-open member of $\mathcal D$. Hence
$U\cup e(W)$ is $\tau$-open, and so is its preimage
$e^{-1}(U)\cup W$. Since $V\cap W=\varnothing$, the set
$V\cap(e^{-1}(U)\cup W)=V\cap e^{-1}(U)$ is a $\sigma$-open neighbourhood of $x$ contained
in $e^{-1}(U)$. The same applies to $e^{-1}$. So $e$ is a homeomorphism for
$\sigma$ and therefore a motion.

*Compact sets for $\tau$.* We first show that if $C$ is $\tau$-compact and $W\in\mathcal D$ is
$\sigma$-open, then $C\setminus W$ is $\sigma$-compact. If $\sigma$-open sets $U_i$ cover $C\setminus W$, then the
sets $U_i\cup W$ are $\tau$-open and cover $C$. Finitely many of them cover $C$, and the corresponding $U_i$
cover $C\setminus W$.

*The topology $\tau$ is not compact.* Otherwise take $V$ and $W$ for some point as above. Then $X\setminus W$
is $\sigma$-compact. Let $z\in W$. In the Hausdorff topology $\sigma$ there are disjoint open sets
$Q\supseteq X\setminus W$ and $Q'\ni z$. The $\sigma$-closure of $V$ is contained in
$X\setminus W\subseteq Q$, and so it does not meet the $\sigma$-closure of $Q'$. This
contradicts the refinement theorem.

*If $S'=\varnothing$, then $\tau$-compact sets are finite.* Let $C$ be $\tau$-compact. Each point
$x$ has $V$ and $W$ as above, and $C\cap V\subseteq C\setminus W$, which is $\sigma$-compact and hence
finite. So every point has a $\sigma$-open neighbourhood with only finitely many points of $C$. It follows
that $C$ is $\sigma$-closed. A nonempty $\sigma$-open subset of $C$ would meet such a neighbourhood of one of its
points in a finite nonempty $\sigma$-open set, which is impossible. So the complement of $C$ is $\sigma$-dense.
Hence $X\setminus C$ is a $\sigma$-open member of $\mathcal D$, and
$C=C\setminus(X\setminus C)$ is $\sigma$-compact. Hence $C$ is finite.

*Property 5, in both cases.* Let $g\ne 1$ and $Y=\{x:gx\ne x\}$. By the refinement theorem $Y$ is not
empty, and if $x\in Y$ then $gx\in Y$, so $Y$ has at least two points. It is $\sigma$-open.
Two nonempty $\sigma$-open subsets of $Y$ have $\sigma$-closures with a common point in
$Y$. So no two points of $Y$ have neighbourhoods in the subspace topology of $\sigma$ with disjoint closures in
$Y$. The same is then true for the coarser topology $\tau$.

*Property 6, in both cases.* Take $V$ and $W$ for some point as above. The set $W$ is open in
both topologies. Suppose that the space is strongly locally homogeneous and let $x\in W$. There is an open
set $U$ with $x\in U\subseteq W$ such that any point of $U$ can be moved to any other by a homeomorphism that
fixes all points outside $U$. The set $U$ is infinite, so there are $y\in U\setminus\{x\}$ and such a homeomorphism
taking $x$ to $y$. It is a motion $g\ne 1$, and it fixes every point of $V$. The
set of fixed points of $g$ is $\sigma$-closed, so $g$ fixes the $\sigma$-closure of $V$. But by the
refinement theorem, applied to $V$ and $V$, this closure contains points moved by $g$. $\blacksquare$
