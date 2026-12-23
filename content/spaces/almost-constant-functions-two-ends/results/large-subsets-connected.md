---
name: Connected subsets that contain an end
status: lean
lean: TopologyByExample.HiddenCone.isPreconnected_of_ample
order: 2
---
## Statement

Let $A\subseteq X$ be a set that contains an end. Suppose that for every countable set $J\subseteq I$, every function $g:J\to C$, every $s\in(0,1)$ and every $p\in P$ the set $A$ contains an inner point that agrees with $g$ on $J$ and has the height $s$ and the label $p$. Then $A$ is connected in the layered topology.

## Proof

Every nonempty open subset of $A$ in the topology of $X$ contains an inner point, since the neighbourhoods of an end contain all points with heights close to that of the end. By the assumption it then contains points with every label. So the restriction of $\ell$ to $A$ has dense layers. By the theorem on [connected layered topologies](../../../theorems/layered-topology-connected.md) it is enough to show that $A$ is connected in the topology of $X$. For the layered topology that is given by the restriction of $\ell$ to $A$ is the subspace topology of $A$ in the space.

Let $c$ be an end in $A$, let $\epsilon$ be its height, and let $D\subseteq A$ be an open and closed subset of $A$ with $c\in D$. We show that $D=A$. There is some $\delta>0$ such that $D$ contains all $f\in A$ with $|h(f)-\epsilon|<\delta$.

Let $K=C\times(0,1)$, and let $J=I\cup\{*\}$ with an additional element $*$. Let $Y$ be the set of all pairs $(f,k)$ of an inner point $f\in A$ and a function $k:J\to K$ such that $k(i)$ has the first member $f(i)$ for all $i\in I$ and $k(*)$ has the second member $h(f)$. We give $Y$ the initial topology for the map $F:Y\to K^J$ with $F(f,k)=k$. By the assumption on $A$, for every countable subset of $J$ and every $k\in K^J$ there is an element of $Y$ whose image agrees with $k$ on this subset. In particular, $F(Y)$ is dense. The map $(f,k)\mapsto f$ from $Y$ to $A$ is continuous. So the preimage of $D$ is open and closed, and by the theorem on [open and closed sets in dense subspaces of powers](../../../theorems/dense-subspace-power-clopen-sets.md) it is equal to $F^{-1}(W)$ for some open and closed set $W\subseteq K^J$.

Let $V$ be the open set of all $k\in K^J$ for which the second member of $k(*)$ has a distance less than $\delta$ from $\epsilon$. If $(f,k)\in Y$ with $k\in V$, then $f\in D$ and so $k\in W$. As $F(Y)$ is dense, the open set $V\setminus W$ is empty. So $V\subseteq W$.

Let $f\in A$ be an inner point, and let $(f,k)\in Y$. If we replace the second member of $k(*)$ by all elements of $(0,1)$, we get a connected subset of $K^J$ that contains $k$ and meets $V\subseteq W$. So it is contained in $W$, and $f\in D$. Hence $D$ contains all inner points of $A$. These are dense in $A$, and $D$ is closed, so $D=A$.

If $D$ is any open and closed subset of $A$, then $D$ or its complement contains $c$, and this set is equal to $A$. So $A$ is connected. $\blacksquare$
