---
name: 'The clopen lifts of an orbit contain a sequence of length $2^{\mathfrak c}$ in which maps from earlier members to later ones are locally constant'
kind: general
concerns:
  properties: [countable, homogeneous, countable-pi-weight, extremally-disconnected, nodec]
status: lean
lean: TopologyByExample.ShiftOrbit.Action.ordered_family
---
## Statement

Fix a mixing action of a countably infinite group on Baire space, a
point with a free dense orbit, and the
[lifted orbits](shift-orbit-topology.md) $X_r$ for free ultrafilters $r$
on $\mathbb N$. For a space $Y$ let $\mathcal R(Y)$ be the set of free
ultrafilters that are
[images of restricted neighbourhood filters](shift-orbit-map-obstruction.md)
of $Y$. Let $\mathfrak c=2^{\aleph_0}$, and let $D$ be a set of
fewer than $2^{\mathfrak c}$ free ultrafilters.

There are free ultrafilters $r_\alpha\notin D$ for
$\alpha<2^{\mathfrak c}$ such that, with $X_\alpha=X_{r_\alpha}$,
$$
r_\alpha\notin\mathcal R(X_{\alpha_1}\times\dots\times X_{\alpha_n})
\qquad\text{for all finite lists }\alpha_1,\dots,\alpha_n<\alpha.
$$
Call such a sequence *separated*. Repetitions in the lists are allowed.
In this sequence every continuous map into $X_\alpha$ from a subspace of
$X_{\alpha_1}\times\dots\times X_{\alpha_n}$ with all $\alpha_i<\alpha$
is locally constant.

## Proof

There are $2^{\mathfrak c}$ ultrafilters on $\mathbb N$ by the
ultrafilter cardinality theorem. Only countably many are principal.

For any countable space $Y$ there are at most $\mathfrak c$ free
ultrafilters in the
[family of restricted filter images](shift-orbit-map-obstruction.md)
$\mathcal R(Y)$. There are countably many choices of the point,
at most $\mathfrak c$ choices of the restricting set and at most
$\mathfrak c$ functions $Y\to\mathbb N$.

At stage $\alpha$ there are at most
$\max(\aleph_0,|\alpha|)$ finite lists of earlier indices. Their
products are countable. Exclude the corresponding families
$\mathcal R(Y)$ and the prescribed exceptional set. The former
exclude at most $\max(\mathfrak c,|\alpha|)$ ultrafilters and the
total remains strictly below $2^{\mathfrak c}$. No regularity
assumption on this cardinal is needed.

Choose any remaining free ultrafilter and take its clopen lift.
The [map obstruction](shift-orbit-map-obstruction.md) gives the
required local constancy at this stage. Transfinite recursion
completes the construction. $\blacksquare$
