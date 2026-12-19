---
name: Homogeneous Polish spaces with a cut point
kind: characterisation
hypotheses: [completely-metrizable, separable, homogeneous, has-cut-point]
spaces: [real-line]
status: lean
lean: TopologyByExample.HomogeneousCut.real_of_cutPoint
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[Polish](../properties/polish.md) space with a
[cut point](../properties/has-cut-point.md) is homeomorphic to the
[real line](../spaces/real-line/index.md).

## Proof

Let $X$ be such a space and fix a countable dense set $D$. By homogeneity
every point cuts $X$. Since $X$ is connected and nontrivial, it has no
isolated points. It is therefore uncountable by the Baire theorem.

**Two sides.** In a separation of $X\setminus\{p\}$ each side together
with $p$ is closed and connected. Otherwise a nonempty piece of that
side away from $p$ would be clopen in $X$.

If a puncture splits into three nonempty open parts, every puncture
does. For each $p$ pick a point of $D$ in each of its three parts.
The triple determines $p$. Indeed, if $q\ne p$, two of the three parts
miss $q$. Their union with $p$ is connected and contains two members
of the triple, so $q$ cannot separate all three. This would inject
$X$ into $D^3$. Hence every puncture has exactly two open connected sides.

**Closed connected sets within a side.** We claim that any two points
$x,y$ on the same side of $p$ lie in a closed connected subset of $X$
missing $p$. If this fails for some $p$, it fails for every $p$. For each
$p$ take such $x,y$ on a side $A$ and denote the other side by $B$.
Choose $d\in D$ on the side of $x$ away from $p$, and $e\in D$ on the
side of $y$ away from $p$. The first of these sides together with $x$
is closed and connected, misses $p$ and hence lies in $A$. The same
holds for the second side with $y$. So $d,e$ also admit no closed
connected set containing both and missing $p$, for we could adjoin
these two closed connected sides to it.

Pick $f\in D\cap B$. Again the triple $d,e,f$ determines $p$. If it
also served for $q\ne p$, then $q$ would belong to $A$, since
$A\cup\{p\}$ is closed and connected and contains $d,e$. Likewise $p$
would belong to the side of $q$ containing $d,e$. But $B\cup\{p\}$
is connected, misses $q$ and contains $p,f$, a contradiction.

**Moving the endpoints.** Write $L(x,y)$ for the set of points
separating $x,y$. Its complement away from $x,y$ is open. Indeed, a
closed connected set containing $x,y$ and missing a given nonseparator
also misses a neighbourhood of that point.

The countably many sets $\overline{L(a,b)}$ for $a,b\in D$ cover $X$,
since both sides of each cut meet $D$. One has interior by the Baire
theorem. Removing $a,b$ from that interior leaves a nonempty open subset of $L(a,b)$.
By homogeneity each $p$ thus lies in the interior of some $L(a,b)$ with
$a,b$ now in $X$.

If $p$ separates $x,y$, name $a,b$ so that $a,x$ lie on one side and
$b,y$ on the other. Take closed connected sets joining $a$ to $x$ and
$b$ to $y$ and missing $p$. Every point of $L(a,b)$ outside both sets
also separates $x,y$. Hence $L(x,y)$ is open.

For $x\ne y$ choose $b$ on the side of $y$ away from $x$. The side
containing $x$ accumulates at $y$ by connectedness, so it meets the
open neighbourhood $L(x,b)$ of $y$. Any point of this intersection
separates $x$ from $y$, since the other side together with $y$ joins
$y$ to $b$.

Thus for every distinct pair the separators form a nonempty clopen
subset of the complement of the pair. The
[betweenness and order topology argument](polish-cdh-cut-point-characterisation.md)
now applies. It uses only this property, the two connected sides and
the homogeneity and Polish topology of $X$. $\blacksquare$
