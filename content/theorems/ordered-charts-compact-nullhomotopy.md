---
name: Contracting compact Hausdorff sources in spaces with an ordered basis
kind: general
concerns:
  properties: [compact, t2, connected, linearly-orderable, trivial-first-homology, weakly-contractible]
status: lean
lean: TopologyByExample.OrderedContraction.compact_null
---
## Statement

Suppose $X$ is a nonempty [connected](../properties/connected.md)
[$T_1$](../properties/t1.md) space with
[trivial first integral homology](../properties/trivial-first-homology.md).
Suppose $X$ has a basis of open path-connected
[linearly orderable](../properties/linearly-orderable.md) sets, called
charts. Every continuous map from a
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space $Z$ to $X$ is homotopic to a constant.

## Proof

First let $K$ be a compact subset of a chart $V$ and fix $c\in V$.
In a compatible order on $V$, let $m,M$ be the least and greatest
points of $K\cup\{c\}$. Choose paths $p,q$ in $V$ from $m,M$
respectively to $c$. The formula
$$
H(t,x)=\max\{\min\{p(t),c\},\,\min\{x,\max\{q(t),c\}\}\}
$$
defines a continuous homotopy on $K$ from the inclusion to the constant
$c$. At every time $H(t,x)$ lies between $x$ and $c$, so the homotopy
preserves every convex subset containing $c$.

Fix $Z$ as in the statement. Consider open path-connected sets $U$
for which every map $Z\to X$ with image in $U$ is nullhomotopic in $X$.
Each chart has this property by the compactness of the image.

If $U$ has the property and $V$ is a chart meeting $U$, then $U\cup V$
also has the property. Given $f:Z\to X$ with image in $U\cup V$, choose
a compact neighbourhood $L$ of $Z\setminus f^{-1}(U)$ inside
$f^{-1}(V)$. By normality choose $\tau:Z\to[0,1]$ equal to one on
$Z\setminus f^{-1}(U)$ and zero outside the interior of $L$.
Apply the formula above to $K=f(L)$ and $c\in U\cap V$. Replace $f(z)$
at time $t$ by $H(t\tau(z),f(z))$ on $L$, leaving $f$ unchanged off
the interior of $L$. These maps agree on the boundary, giving a
continuous homotopy. The [convexity of $U\cap V$](ordered-charts-convex-intersections.md)
keeps all points originally mapped into $U$ there. Every other point
ends at $c$. The resulting map therefore contracts in $X$.

For each such $U$, the union of all open path-connected supersets with
the property is open and closed. Indeed, a chart meeting one of these
supersets can be adjoined to it by the previous paragraph. Hence the
union is $X$. We can therefore enlarge $U$ while retaining the property
to include any given point, and then any chart containing that point.
By induction every finite family of charts lies in a single such set.
Compactness of $f(Z)$ now gives the result. $\blacksquare$
