---
name: Countably many path components meet the interior under countable dispersion
kind: general
concerns: {properties: [t2, path-connected, has-countable-dispersion-set]}
status: lean
lean: TopologyByExample.countable_pathComponentIn_interior
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md)
[Hausdorff](../properties/t2.md) space with at least two points
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
For every subset $F\subseteq X$, at most countably many path components
of $F$ meet the interior of $F$.

## Proof

Suppose $x$ lies in the interior of $F$. Choose a path $p$ from $x$
to a different point of $X$. If the path component of $x$ in $F$
were a singleton, $p^{-1}(\{x\})$ would be open. Indeed at every
time when $p$ takes the value $x$ a whole interval neighbourhood maps
into $F$, so the image of this interval lies in that path component.
The inverse image is also closed, and contains one endpoint of the
parameter interval while missing the other. This contradicts
connectedness.

Thus each path component meeting the interior is a connected set with
at least two points, so it meets the given countable dispersion set.
Distinct path components are disjoint, proving the bound. $\blacksquare$
