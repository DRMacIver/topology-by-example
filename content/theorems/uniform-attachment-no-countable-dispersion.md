---
name: Uniform ultrafilter attachments have no countable dispersion set
kind: transfer
operator: ultrafilter-attachment
clauses: [[~result.has-countable-dispersion-set]]
status: lean
lean: TopologyByExample.UniformAttachment.no_countable_dispersion
---
## Statement

No [uniform ultrafilter attachment](../operators/ultrafilter-attachment.md)
$\mathcal U(X)$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

After any countable deletion the remainder of the core is uncountable
and belongs to the ultrafilter. Any two open sets meeting this remainder
have large core traces. The intersection of both traces with the
remainder is large and hence nonempty. Thus the remainder is a
connected subspace with more than one point. $\blacksquare$
