---
name: If a single-point indiscrete blow-up has a dispersion point, the space does
kind: transfer
operator: single-point-blowup
clauses:
  - [~result.has-dispersion-point, arg1.has-dispersion-point]
status: lean
lean: TopologyByExample.SinglePointBlowUp.hasDispersionPoint_of
lean_proof: "fun _ ↦ TopologyByExample.SinglePointBlowUp.hasDispersionPoint_of"
---
## Statement

If the [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ [has a dispersion point](../properties/has-dispersion-point.md), then $X$ has a dispersion point.

## Proof

If $w$ is a dispersion point of $\operatorname{BlowUp}_1(X)$, the canonical embedding $X \hookrightarrow \operatorname{BlowUp}_1(X)$ maps $X \setminus \{r(w)\}$ into the totally disconnected complement $\operatorname{BlowUp}_1(X) \setminus \{w\}$, so $r(w)$ is a dispersion point of $X$. $\blacksquare$
