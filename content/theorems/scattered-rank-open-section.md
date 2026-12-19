---
name: Simultaneous open traces along a section of the real label
kind: general
concerns:
  properties: [scattered, zero-dimensional, perfectly-normal]
  spaces: [scattered-rank-single-quotient, scattered-rank-double-quotient]
status: lean
lean: TopologyByExample.Scatter.exists_section_open
---
## Statement

Write $h:X\to\mathbb R$ for the real label in the
[scattered rank construction](../spaces/scattered-rank-single-quotient/index.md)
before either quotient is taken. Given any countable family $\mathcal U$
of open subsets of $X$, there is a set-theoretic section $b:\mathbb R\to X$ of $h$
such that $b^{-1}(U)$ is open for each $U\in\mathcal U$.

## Proof

Use the approximations of the
[reflection argument](../spaces/scattered-rank-single-quotient/results/inseparable-fibres.md).
For each $U\in\mathcal U$ choose a stage at which $U$ is open, and the
tag there with input $U$ and a blank in place of a centre. Such a stage
exists because each open set is a union of at most continuum many basic
neighbourhoods. These involve only finitely many stages each and the
stage order has cofinality greater than the continuum. The chosen tags
also have a common strict stage bound.

Below this bound start with empty approximations and put all the chosen
tags in the root. This is possible by deciding their inputs one at a time
and taking a common strengthening, since the list is countable. Record
the open trace $P_i$ of each input at its own stage.

Now [realise the recorded traces](scattered-rank-recorded-traces.md)
by one section $b$ of $h$. For every chosen tag $i$ we have
$b^{-1}(A_i)=P_i$, which is open. $\blacksquare$
