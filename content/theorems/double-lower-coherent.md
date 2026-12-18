---
name: Coherence of a double lower Vietoris extension
kind: transfer
operator: double-lower
clauses:
  - [~arg1.coherent, result.coherent]
status: lean
lean: TopologyByExample.DoubleLower.coherent
lean_proof: 'fun h ↦ @TopologyByExample.DoubleLower.coherent X _ h'
---
## Statement

The [double lower Vietoris extension](../operators/double-lower.md)
of a coherent space is coherent.

## Proof

Each sheet is coherent. An ultrafilter with two limits has a limit
lying in every neighbourhood of both, by
[union in the hyperspace](finite-lower-directed-limits.md) and
[passage to private extensions](private-extension-directed-limits.md).
An ultrafilter containing the intersection of two compact saturated
sets has a limit in each. The common generalisation therefore belongs
to both sets, proving compactness of the intersection.

Let $K$ be a compact saturated set in the extension. Its trace on the
base is compact since the base is closed. To see that its trace on one
sheet is compact, delete the other open sheet. The remaining closed
subspace retracts continuously onto the chosen sheet by sending each
base point $x$ to $f(x)$. Saturation ensures that the image of the
part of $K$ in this subspace is exactly its trace on the sheet.

All three traces are saturated, since every open set of the extension
restricts to an open set on each copy. Thus the intersection of two
compact saturated sets has compact trace on each copy by coherence.
It is compact as the union of these three traces. $\blacksquare$
