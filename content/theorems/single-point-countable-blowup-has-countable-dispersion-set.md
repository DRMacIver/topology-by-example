---
name: "Countable single-point indiscrete blow-up has a countable dispersion set iff the space does"
kind: transfer
operator: single-point-countable-blowup
rule: iff-all
property: has-countable-dispersion-set
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.hasCountableDispersionSet_iff
---
## Statement

The [countable single-point indiscrete blow-up](../operators/single-point-countable-blowup.md) $\operatorname{BlowUp}_1^{\aleph_0}(X)$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md) if and only if $X$ does.

## Proof

If $D$ is a countable dispersion set of $X$, adjoining the countable blown-up fibre yields a countable set whose complement embeds into $X \setminus D$ and is therefore totally disconnected. Conversely, pulling back a countable dispersion set along the embedding $X \hookrightarrow \operatorname{BlowUp}_1^{\aleph_0}(X)$ gives a countable dispersion set of $X$. $\blacksquare$
