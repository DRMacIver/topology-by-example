---
name: 'Opposite clopen refinements have a non-Lindelöf product'
kind: general
concerns:
  properties: [productively-lindelof, lindelof, countable-extent, extremally-disconnected]
  operators: [product]
status: lean
lean: TopologyByExample.BooleanLuzin.product_not_lindelof
---
## Statement

Let $S$ be an uncountable subset of the real line. Give it two
topologies by [taking clopen traces of open sets](clopen-traces-open-sets.md).
In $X_+$ choose the ultrafilter over $s$ to contain $(s,\infty)$.
In $X_-$ choose it to contain $(-\infty,s)$. Then $X_+\times X_-$
contains an uncountable closed discrete subspace and is not Lindelöf.

## Proof

Either prescription is possible. Any neighbourhood of $s$ meets
the prescribed ray in a set with nonempty interior. This set meets
every residual subset of the line by the Baire theorem, so these
requirements extend to an ultrafilter. The clopen basis and
continuity of the coordinate map follow from the trace argument
even if $S$ is not dense in the line.

In the product the set $D=\{(s,s):s\in S\}$ is closed by
continuity of the two real coordinates. For each $s\in S$,
$$
(s,\infty)^*\times(-\infty,s)^*
$$
contains $(s,s)$ and lies in $[s,\infty)\times(-\infty,s]$,
so meets $D$ only at $(s,s)$. Thus $D$ is discrete.
A closed discrete subspace of a Lindelöf space must be countable. $\blacksquare$
