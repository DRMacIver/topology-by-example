---
name: An orbit escaping compact sets obstructs continuity of composition
kind: general
status: lean
lean: TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_escaping_orbit
concerns:
  properties: [t2, zero-dimensional, compact-open-homeo-group]
---
## Statement

Let $X$ be a [zero-dimensional](../properties/zero-dimensional.md) Hausdorff space,
$x \in X$ and $O = \{h(x) : h \in \mathrm{Homeo}(X)\}$ its orbit.
If every open set meeting $O$ contains points of $O$ outside any prescribed
compact set, then $X$ has no
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

*Moving points within the orbit.* Suppose $a,b \in O$ lie in an open set $D$.
A homeomorphism taking $a$ to $b$ can be chosen to fix every point outside $D$.
Indeed, if $a=b$ take the identity. Otherwise take a homeomorphism $t$ carrying
$a$ to $b$, and disjoint open neighbourhoods $P,Q$ of $a,b$ inside $D$.
Choose a clopen neighbourhood $A$ of $a$ inside $P \cap t^{-1}(Q)$.
Use $t$ on $A$, its inverse on $t(A)$ and the identity elsewhere.
These three clopen pieces give a continuous involution with the desired action.

*Failure of continuity.* Applying the hypothesis to $\{x\}$ gives a second
point of $O$. Choose disjoint open sets $U,W$ containing $x$ and that point
respectively. If composition were continuous at the identity pair, there would
be a basic identity neighbourhood
$$
N = \bigcap_{i=1}^n S(K_i,U_i)
$$
such that $g(f(x)) \in U$ for all $f,g \in N$. Indeed, take a basic neighbourhood
inside the intersection of the two neighbourhoods supplied by continuity for
the target $S(\{x\},U)$.

Put $K = \bigcup_i K_i$. Each $K_i$ is closed and lies in $U_i$.
Choose an open neighbourhood $V$ of $x$ contained in every $U_i$ for which
$x \in K_i$ and disjoint from every $K_i$ missing $x$. Any homeomorphism fixing
$X \setminus V$ pointwise maps $V$ onto itself, so it belongs to $N$.

Since $K$ is compact, choose $y \in O \cap V$ and $w \in O \cap W$ outside $K$.
By the first part, some $f$ fixing $X \setminus V$ pointwise carries $x$ to $y$.
Applying the same argument in $X \setminus K$ gives a homeomorphism $g$ fixing
$K$ pointwise and carrying $y$ to $w$. Both lie in $N$, yet $g(f(x))=w \notin U$.
$\blacksquare$
