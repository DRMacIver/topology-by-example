---
name: The density of the ultranormal ccc enlargement equals its cardinality
kind: general
concerns: {properties: [density-at-most-c, countable-chain-condition, countable-sets-closed]}
status: lean
lean: TopologyByExample.Independence.CccEnvelope.density
---
## Statement

In the [ultranormal ccc enlargement](ultranormal-ccc-enlargement.md)
of a space $Y$ of size $\kappa$, the density is $\kappa$.

## Proof

Any subset of fewer than $\kappa$ points, together with the original
closed copy of $Y$, is closed by the small exceptional set argument in
the construction. It misses some added rows, so the given subset is
not dense. The entire space has size $\kappa$. $\blacksquare$
