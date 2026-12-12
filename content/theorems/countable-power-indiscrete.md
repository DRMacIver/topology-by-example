---
name: When a countable power is a P-space or Noetherian
kind: transfer
operator: countable-power
clauses:
  - [~arg1.indiscrete, result.indiscrete]
  - [~result.p-space, arg1.indiscrete]
  - [~result.noetherian, arg1.indiscrete]
lean_proof: "⟨TopologyByExample.indiscrete_countablePower, TopologyByExample.indiscrete_of_pSpace_countablePower, TopologyByExample.indiscrete_of_noetherian_countablePower⟩"
status: lean
lean: TopologyByExample.indiscrete_countablePower
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
[indiscrete](../properties/indiscrete.md) if and only if $X$ is.
Two other equivalent conditions are that the power is a
[P-space](../properties/p-space.md) and that it is
[Noetherian](../properties/noetherian.md).

## Proof

If $X$ is indiscrete the only nonempty basic open set in its power,
if any, is the whole power. An indiscrete space is both a P-space
and Noetherian.

Otherwise take an open set $U$ containing $a$ and missing $b$. Put
$V_n=\pi_n^{-1}(U)$. The countable intersection $\bigcap_n V_n$ contains
the constant sequence at $a$ but no neighbourhood of it, since one can
replace an unrestricted coordinate by $b$. Thus the power fails to be a
P-space. The finite unions $\bigcup_{n\le k}V_n$ are strictly increasing
with $k$, as witnessed at each step by a sequence equal to $a$ at the
new coordinate and $b$ everywhere else. Hence the power also fails to
be Noetherian. $\blacksquare$
