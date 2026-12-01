---
name: Crooked plane-chain refinements
status: lean
lean: TopologyByExample.PseudoArcConstruction.ChartChain.exists_next
---
## Statement

Let $C$ be the image under a Lipschitz plane homeomorphism $h$ of the straight
rectangular chain with centres $i/N$, $0\le i\le N$, where $N\ge1$. Suppose
$h$ fixes $(0,0)$ and $(1,0)$. For every $\rho>0$, there is a chain $D$ of
the same form, retaining the same endpoints, that closure-refines $C$ and
has the following *metric crookedness* property: whenever $i\le j$, there
are $i\le k\le l\le j$ such that
$$d(x,y)<\rho\quad(x\in D_k,\ y\in D_j),\qquad
  d(x,y)<\rho\quad(x\in D_l,\ y\in D_i).$$
In particular, any two points of one link of $D$ are at distance less
than $\rho$.

## Proof

*Finite traversals.* For each integer $n\ge0$, construct a finite integer
walk $w_0,\ldots,w_L$ from $0$ to $n$, staying in $[0,n]$, with steps of
size at most one. For $n\le2$, take the straight walk. To construct a walk
of height $n+3$, concatenate a walk of height $n+2$, the reflection
$(n+2)-v$ of a walk $v$ of height $n+1$, and a copy of the first walk shifted
up by one. The three pieces run from $0$ to $n+2$, back to $1$, then to
$n+3$.

Induction gives the return property: every upward passage of more than two
levels has an intervening visit at least as high as one below its final
level, followed by a visit at most one above its initial level. For passages
within one piece, use the induction hypothesis. For passages from the first
to the third piece, the two junctions give the upward return, while the
middle piece's return gives the downward case. For passages across just one
junction, use the return in the first or second piece that contains both
required levels. Reflection exchanges upward and downward passages.
Unit steps ensure that every intermediate integer level is visited. Thus
for any two ordered vertices there are reversed visits within two levels
of the endpoint heights; when the endpoint heights differ by at most two,
the endpoints themselves suffice.

*Drawing the traversal.* A unit-step walk is $1$-Lipschitz on its integer
parameter set. Extend it to a $1$-Lipschitz real function and clamp its
values to $[0,n]$. Normalizing gives a continuous function $p:\mathbb R\to[0,1]$
with $p(i/L)=w_i/n$, $p(0)=0$, and $p(1)=1$. For $\varepsilon>0$, the map
$$H(t,s)=(p(t)+s,\ \varepsilon(t-p(t)-s))$$
is a plane homeomorphism, with inverse
$$H^{-1}(x,y)=(x+y/\varepsilon,\ x-p(x+y/\varepsilon)).$$
It fixes both endpoints and is Lipschitz.

Draw the straight $L+1$-link chain of spacing $1/L$ and height $\eta>0$
using $H$. The closure of its $i$th link lies in the rectangle
$$|x-w_i/n|\le 1/n+\eta,\qquad |y|\le\varepsilon(2+\eta).$$
Indeed, within the straight closed link, $|Lt-i|\le3/4$ and $|s|\le\eta$;
the Lipschitz bound controls the horizontal error, and
$-1\le t\le2$, $0\le p(t)\le1$ control the vertical coordinate.
Two links whose integer levels differ by at most two are consequently at
pairwise distances at most
$$\max\{4/n+2\eta,\ 2\varepsilon(2+\eta)\}$$
in the maximum metric. The finite walk's return property gives metric
crookedness with any strictly larger bound.

*Fitting the coarser chain.* Each normalized height $w_i/n$ is within
$1/(2N)$ of a coarse centre. Thus the closed fine link fits into the
corresponding coarse link whenever
$$1/n+\eta<1/(4N),\qquad \varepsilon(2+\eta)<H_0,$$
where $H_0$ is the coarse vertical radius. Choose $1/n$ and $\eta$ small
first, then choose $\varepsilon$ small. These inequalities and any requested
crookedness bound can be satisfied together. Finally apply $h$; if $K>0$
is a Lipschitz constant for $h$, use bound $\rho/K$ before applying it.
Closure refinement is preserved by homeomorphisms. $\blacksquare$
