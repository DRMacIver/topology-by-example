---
name: Function separation in ultrafilter bridge trees
kind: transfer
operator: biconnected-bridge-tree
clauses:
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~arg1.t1, ~arg1.completely-regular, result.completely-regular]
  - [~arg1.t1, ~arg1.regular, result.regular]
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.functionallyHausdorffSpace
lean_proof: "⟨fun _ ↦ TopologyByExample.BiconnectedBridgeTree.functionallyHausdorffSpace, fun _ _ ↦ TopologyByExample.BiconnectedBridgeTree.completelyRegularSpace, fun _ _ ↦ TopologyByExample.BiconnectedBridgeTree.regularSpace⟩"
---
## Statement

If $X$ is [functionally Hausdorff](../properties/functionally-hausdorff.md), so is the [ultrafilter
bridge tree](../operators/biconnected-bridge-tree.md) $T(X)$. If $X$ is [T₁](../properties/t1.md)
and [completely regular](../properties/completely-regular.md), so is $T(X)$. If $X$ is T₁ and
[regular](../properties/regular.md), so is $T(X)$.

## Proof

The bridge $H$ is [normal](../properties/normal.md) and T₁, and its marked points $e,r_0,r_1,\ldots$
form a closed discrete set $M$, as shown [where the bridge is defined](../spaces/bridge-tree-point/index.md). Write $j_w\colon H\to T(X)$ for the map attaching a bridge at $w$.

*Interpolation.* Let $K$ and $L$ be disjoint closed subsets of $T(X)$, and let $s\colon X\to[0,1]$
be any function, continuous or not, that is $0$ on $K\cap X$ and $1$ on $L\cap X$. We construct
$f\colon T(X)\to[0,1]$ extending $s$ that is $0$ on $K$ and $1$ on $L$ and for which every $f\circ
j_w$ is continuous. Put $f(a_n)=1$ if $a_n\in L$ and $f(a_n)=0$ otherwise. Suppose that $f$ has been
defined at a point $w$. Then the values of $f\circ j_w$ on $M$ are prescribed. Together with the
value $0$ on $j_w^{-1}(K)$ and $1$ on $j_w^{-1}(L)$ they define a function on the closed set $M\cup
j_w^{-1}(K)\cup j_w^{-1}(L)$. It is well defined, and it is continuous because it is continuous on
each of these three closed sets. By Tietze's theorem it extends to a continuous function
$H\to[0,1]$, which defines $f$ at the new points of this bridge. Proceeding through the finite
stages defines $f$ everywhere.

If $s$ is continuous, then so is $f$, since a set is open in $T(X)$ when its trace on $X$ and its
inverse images under all $j_w$ are open. Moreover, if $X$ is T₁, then every point $w$ of $T(X)$ is
closed, because the trace of $\{w\}$ on $X$ is closed and its inverse images under the maps $j_v$
are contained in $M$ or have at most one point.

*Functional separation.* A functionally Hausdorff space is T₁. Given distinct points $u$ and $v$ of
$T(X)$, choose a continuous $s\colon X\to[0,1]$ with $s(u)=0$ if $u\in X$ and $s(v)=1$ if $v\in X$.
Interpolation with $K=\{u\}$ and $L=\{v\}$ separates them.

*Complete regularity.* Let $L$ be closed and $u\notin L$. If $u\in X$ choose a continuous $s\colon
X\to[0,1]$ with $s(u)=0$ and $s=1$ on $L\cap X$. If $u\notin X$ take $s=1$. Interpolate with
$K=\{u\}$.

*Regularity.* Let $V$ be an open set containing $u$. If $u\in X$, choose an open $U$ and a closed
$F$ in $X$ with $u\in U\subseteq F\subseteq V$. If $u\notin X$, put $U=F=\varnothing$. Let $s$ be
$0$ on $U$, $1/2$ on $F\setminus U$ and $1$ off $F$, and interpolate with $K=\{u\}$ and
$L=T(X)\setminus V$. The set $\{f<1/4\}$ is open and $\{f\le 3/4\}$ is closed, since their traces on
$X$ are $U$ and $F$ and each $f\circ j_w$ is continuous. Hence $\{f\le 3/4\}$ is a closed
neighbourhood of $u$ contained in $V$. $\blacksquare$
