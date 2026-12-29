---
name: Separating compact families of parallel lines in two three-dimensional charts
kind: general
concerns: {properties: [compact, totally-disconnected, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.ArcAvoidance.separable_families
---
## Statement

Let $X$ be a metric space and let $e,g\colon\mathbb R^3\to X$ be
open embeddings. Let $K,L\subseteq\mathbb R$ be compact sets with
empty interior. Suppose $A,B\subseteq X$ are compact and
$$
 A\subseteq e(K\times\{0\}\times\mathbb R),\qquad
 B\subseteq g(L\times\{0\}\times\mathbb R).
$$
Given homeomorphisms $u,v$ of $X$, an open set $O$ containing
$u(A)\cap v(B)$ and $\varepsilon>0$, there is an isotopy $H_t$
from the identity with
$$
 H_1(u(A))\cap v(B)=\varnothing,\qquad
 d(H_t(x),x)<\varepsilon,\qquad
 H_t(x)=x\ \text{for }x\notin O.
$$
Both evaluations $H_t(x)$ and $H_t^{-1}(x)$ are continuous in
$(t,x)\in[0,1]\times X$.

## Proof

Absorb $u,v$ into the charts. We first show how to replace one
family by finitely many lines. Suppose that every compact subset
of a finite union of lines in a chart can be moved off $B$ as in
the statement.

*Compressing the parameters.* Given $\delta>0$, there is a
continuous nondecreasing $f$ with $s\le f(s)\le s+\delta$ and
$f(K)$ finite. Indeed, for each $x\in K$ choose $a\notin K$
between $x-\delta$ and $x$. Put $b=a+\delta$ and take
$$
 f_x(s)=\max\{s,\min\{b,s+M(s-a)\}\}.
$$
Since there is a gap about $a$ in $K$, we can choose $M>0$
so large that $f_x$ takes all of $K\cap(a,b)$ to $b$. It
fixes the complement of $(a,b)$. Take the maximum of the
identity and the functions for finitely many intervals covering
$K$. On $K$ this maximum always takes one of the finitely many
values $b$.

*Localising the compression.* Put $C=e^{-1}(A)$. Choose a compact
set $Q\subset e^{-1}(O)$ whose interior contains $C\cap e^{-1}(B)$.
The image of $C\setminus\operatorname{int}Q$ has positive distance
from $B$ if both sets are nonempty. We may assume there is an
intersection to remove. Take a displacement budget below
$\varepsilon$ and below this distance when applicable.

Use the maximum norm in the chart. Take $\delta$ so small that
the closed $\delta$-neighbourhood of $Q$ lies in $e^{-1}(O)$ and
any motion of at most $\delta$ there moves points in $X$ by less
than half the budget. This is possible by uniform continuity on
a fixed compact neighbourhood. At $p=(s,y,z)$ replace $s$ by
$$
 w(p)=\min\{f(s),s+\max\{0,\delta-d(p,Q)\}\}.
$$
For fixed $y,z$ this is nondecreasing in $s$, since distance to
$Q$ is $1$-Lipschitz. Interpolate by sending $s$ to
$(1-t)s+tw(p)$ and leaving $y,z$ unchanged. For $0\le t<1$ the
first coordinate is strictly increasing and onto each horizontal
line. On every closed time interval ending before one, the map
on the product with time is a continuous bijection equal to the
identity off a compact set, hence a homeomorphism. These isotopies
extend by the identity outside the chart.

*Stopping before the limit.* At $t=1$ the formula still gives
a continuous map sending $C\cap Q$ into finitely many lines
with first coordinate in $f(K)$ and second coordinate zero.
Its compact image in $X$ lies in $O$. Choose an isotopy moving
that image off $B$, fixed outside $O$ and using less than half
the budget. The inverse image of $X\setminus B$ under its final
map contains the compressed image. By compactness it already
contains the image at some $t<1$. Run the compression up to that
time and then apply the chosen isotopy. The remaining points of
$A$ cannot reach $B$ by the displacement bound.

This proves the reduction. The conclusion is symmetric by taking
the inverse isotopy, which has the same uniform displacement bound.
Apply the reduction to the other family as well and use
[separation of finitely many chart lines](three-dimensional-chart-lines.md).
$\blacksquare$
