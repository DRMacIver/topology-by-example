---
name: Moving an arc with ordered returns in dimension three
kind: general
concerns: {properties: [locally-n-euclidean, fixed-point-property, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.OrderedArc.extend
---
## Statement

Let $X$ be a metric space, $O$ an open subset and $f:X\to X$
continuous. Write $I=[0,1]$, $a(s)=(s,0,0)$ and take a jointly
continuous family of open embeddings $F_t:\mathbb R^3\to X$,
$t\in I$. Write $\beta_t(s)=F_t(a(s))$ for $s\in I$.

Call $(t,s)$ *stationary* if $F_u(y)=F_t(y)$ for all $(u,y)$
in some neighbourhood of $(t,a(s))$ in $I\times\mathbb R^3$.
Call the other pairs *active* and put
$$
 G=\{(t,\beta_t(s)):(t,s)\text{ is active}\}.
$$
Suppose the two ends are stationary at every time, $G\subseteq
I\times O$, and
$$
 (t,x),(u,y)\in G,\qquad f(x)=y\quad\Longrightarrow\quad t<u.
$$

There is an isotopy $J_v$ of $X$ from the identity, supported
in a compact subset of $O$, with
$$
 J_1(\beta_0(s))=\beta_1(s)\quad(s\in I),\qquad
 \operatorname{Fix}(J_v\circ f)=\operatorname{Fix}(f)\quad(v\in I).
$$
Every fixed point of $f$ has a neighbourhood fixed pointwise
by all the $J_v$.

## Proof

*Local changes.* Fix $t$ and an open set $S$ containing every
$x$ with $(t,x)\in G$. At time $t$ the two ends and the parameters
with $\beta_t(s)\notin S$ are stationary. By compactness there is
an open neighbourhood $W$ of their axis points on which $F_u=F_t$
for all $u$ sufficiently near $t$. The remaining axis points
$a(s)\notin W$ form a compact set mapped into $S$ by $F_t$,
hence also by all nearby $F_u$.

For any sufficiently short interval $[b,c]$ in this neighbourhood
of $t$, we can therefore carry $\beta_b$ to $\beta_c$ by an
isotopy supported in a compact subset of $S$. Indeed, the
[panel factorisation argument](three-dimensional-arc-panels.md)
applies directly to the family of charts on $[b,c]$. Use
$\{s:a(s)\in W\}$ for the stationary parameters in choosing
the subintervals of the arc. For each comparison of two charts
the rescaling makes the end slabs lie in $W$, where the charts
coincide. The comparison and the two panel moves use only these
charts, so no ambient motion is needed in advance. Each panel
move is realised by a [vertical isotopy](manifold-single-crossing.md)
in $S$ fixing the complementary subarcs.

*Ordering the supports.* The stationary condition is open, so
$G$ is compact. In $(I\times X)^2$ the relation
$$
 f(x)=y,\qquad u\le t
$$
on pairs $((t,x),(u,y))$ is closed and misses $G\times G$.
By compactness there is an open neighbourhood $V$ of $G$ in
$I\times O$ with $V\times V$ still missing this relation.
At each $t$ take an open rectangle $U\times S\subseteq V$
containing the compact slice $G\cap(\{t\}\times X)$, with
$t\in U$. Shrink $U$ so the local construction works for all
closed intervals contained in $U$.

Subdivide $I$ into finitely many intervals subordinate to these
time neighbourhoods. For each interval choose the local isotopy
and label it by the left endpoint $b$ of the interval. Its support
lies in $\{x:(b,x)\in V\}$. Compose these isotopies in order,
using the same parameter $v$ in every factor. At $v=1$ the
successive changes give the desired final arc.

If $J_v$ takes $z$ to $x\ne z$, let $b$ and $c$ label the first
and last factors that move the point in this composition.
Then $(b,z),(c,x)\in V$, since a homeomorphism fixing the
complement of a set also preserves the set. As $b\le c$, the
choice of $V$ rules out $f(x)=z$. Thus no new fixed point occurs.
No fixed point of $f$ lies in the projection of $V$ to $X$, by
taking the same pair twice. The finite union of the compact
supports therefore misses the whole fixed set. $\blacksquare$
