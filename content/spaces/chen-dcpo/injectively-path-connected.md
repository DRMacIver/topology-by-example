---
value: false
status: lean
lean: TopologyByExample.ChenDcpo.not_injectivelyPathConnected
---
An injective path cannot visit a point of positive height. Suppose a
path does so. Choose $0<u<t$ such that the height exceeds $t$ on a
nonempty relatively open set of parameters. Take $m>0$ with
$1/m<t-u$, so $2^{\lfloor j/m\rfloor}c_j(t)\le c_j(u)$.

Build a binary tree of nonempty relatively open sets inside that set.
At each node at level $k$ choose a sample parameter. By continuity we
can shrink the node so that, for $j<(k+1)m$, every remaining parameter
has image mask contained at coordinate $j$ in that of the sample.
Choose two children with disjoint closures inside the shrunken node.
Compactness gives a parameter on each infinite branch. Distinct
branches give distinct parameters.

At coordinate $j$, take the union of the sample masks at level
$k=\lfloor j/m\rfloor$. This contains every branch mask at $j$ and
has size less than $2^k c_j(t)\le c_j(u)$. Thus the union mask fits
$u$. The realisation property gives a point of smaller positive
height whose mask contains this union, hence a common lower bound
of the branch images.

Above a positive point selected at stage $\alpha$, every point was
selected at a stage at most $\alpha$. Each stage contributes at most
countably many points. This gives fewer than $\kappa\le 2^{\aleph_0}$
possible images for continuum many parameters, excluding injectivity.
In particular no injective path joins two points of distinct positive
heights. $\blacksquare$
