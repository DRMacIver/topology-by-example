---
name: Regular opens and path components in a nodec space
kind: general
concerns:
  properties: [nodec, path-connected]
status: lean
lean: TopologyByExample.NodecSpace.joinedIn_of_regular
---
## Statement

Let $x,y$ be points of a [nodec](../properties/nodec.md) space $X$
that belong to exactly the same regular open sets. If a path in $X$
joins them, then every open set $U$ containing both points contains
a path joining them.

## Proof

Suppose $x\ne y$. If $\{x\}$ is not closed, it cannot be nowhere
dense. Thus $\operatorname{int}\overline{\{x\}}$ is nonempty and
contains $x$, since every open set meeting $\overline{\{x\}}$
contains $x$. This regular open set contains $y$ too. A path can
therefore stay at $x$ until the last instant and end at $y$.

Now suppose $\{x\}$ is closed. The map $f$ sending $x$ to $y$ and
fixing every other point is continuous. Indeed, for an open set $V$
missing $y$ its inverse image is $V\setminus\{x\}$. If $y\in V$,
then $R=\operatorname{int}\overline V$ contains both points, and
$f^{-1}(V)=V\cup\{x\}$. This is open because
$R\setminus(V\cup\{x\})$ is nowhere dense and hence closed.

Some point $z\ne x$ is joined to $x$ in $U$. Otherwise, on a
path from $x$ to $y$ in $X$, the inverse image of $\{x\}$ would be
both closed and open. It would be a union of path components of
the open inverse image of $U$, each open in the interval. This is
impossible since it contains just one of the two endpoints.

Follow a path in $U$ from $x$ to $z$, then follow its image under
$f$ in reverse. This joins $x$ to $y$ in $U$. $\blacksquare$
