---
name: 'A well-ordered family separated by continuous maps'
kind: general
concerns:
  properties: [countable, homogeneous, countable-pi-weight, extremally-disconnected, nodec]
status: lean
lean: TopologyByExample.ShiftOrbit.Action.sequence
---
## Statement

Fix a [free mixing orbit](shift-orbit-topology.md) of a countably
infinite group. Let $\mathfrak c=2^{\aleph_0}$. Its clopen lifts
can be chosen in a sequence $(X_\alpha)_{\alpha<2^{\mathfrak c}}$
such that every continuous map into $X_\alpha$ from any subspace
of a finite product of strictly earlier spaces is locally constant.
The earlier factors may be repeated.

One can also exclude in advance any set of fewer than
$2^{\mathfrak c}$ free ultrafilters from the choices.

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
