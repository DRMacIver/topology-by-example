---
name: An open extension has countable π-weight iff the space does
kind: transfer
operator: open-extension
rule: iff-all
property: countable-pi-weight
status: lean
lean: TopologyByExample.SatX3.countablePiWeight_openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{+}$ has [countable
π-weight](../properties/countable-pi-weight.md) if and only if $X$ does.

## Proof

Write $p$ for the added point. The open sets of $X^+$ are the open sets of $X$ and the whole space; the
only open set containing $p$ is the whole space.

*If $X$ has a countable π-base $\mathcal{B}$,* then $\mathcal{B}$, taken inside $X^+$, together with the
whole space is a countable family of nonempty open sets. A nonempty open set of $X^+$ either is the whole
space, or is a nonempty open subset of $X$ and so contains a member of $\mathcal{B}$.

*If $X^+$ has a countable π-base $\mathcal{B}$,* let $\mathcal{B}'$ consist of those members of $\mathcal{B}$
not containing $p$, which are nonempty open subsets of $X$. A nonempty open set $U \subseteq X$ is open in
$X^+$ and does not contain $p$, so it contains a member of $\mathcal{B}$ not containing $p$, a member of
$\mathcal{B}'$. $\blacksquare$
