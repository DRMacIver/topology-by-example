---
name: Paths in the space of pairs of points of the plane
status: lean
lean: TopologyByExample.PairedEuclideanPlane.joinedIn_ball
order: 3
---
## Statement

Let $B\subseteq Z$ be an open disc, let $z,w\in B$, and let $\sigma(w)=w$. In the [space of pairs](../index.md) there is a path from $\{z,\sigma(z)\}$ to $\{w\}$ all of whose points lie in $B^*\cup\{\{z,\sigma(z)\}\}$.

## Proof

*Claim 1: if $S\subseteq Z$ is countable, any two points of $B\setminus S$ are joined by a path in $B\setminus S$.* Let $p\ne q$ be points of $B\setminus S$. For each point $c$ of the perpendicular bisector of $p$ and $q$ that lies in $B$, the segments from $p$ to $c$ and from $c$ to $q$ form a path in $B$, since $B$ is convex. Two such paths for different $c$ meet only in $p$ and $q$. There are uncountably many points $c$, so one of the paths does not meet $S$.

*Claim 2: let $T$ consist of $z$ and of all fixed points of $\sigma$. The map $T\to X$, $y\mapsto\{y,\sigma(y)\}$ is continuous.* Let $y\in T$ and $\{y,\sigma(y)\}\in U^*$ with $U$ open. If $y'\in U$ is a fixed point of $\sigma$, then $\{y'\}\in U^*$. So the neighbourhood $U\cap T$ of $y$ is mapped into $U^*$ if $y=z$, and the neighbourhood $(U\cap T)\setminus\{z\}$ is mapped into $U^*$ if $y\ne z$.

*Conclusion.* Let $S$ be the set of all points other than $z$ that are moved by $\sigma$. It is countable, and it contains neither $z$ nor $w$. By Claim 1 there is a path from $z$ to $w$ in $B\setminus S\subseteq T$. By Claim 2 its image is a path in $X$ from $\{z,\sigma(z)\}$ to $\{w\}$. A point of the image other than $\{z,\sigma(z)\}$ is of the form $\{y\}$ with $y\in B$, so it lies in $B^*$. $\blacksquare$
