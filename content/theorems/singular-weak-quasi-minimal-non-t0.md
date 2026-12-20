---
name: Separating weak quasi-minimality from the Toronto property without T₀
kind: general
concerns:
  properties: [finite, t0, toronto, indiscrete]
status: lean
lean: TopologyByExample.TorontoStudy.exists_weak_nonT0_not_toronto_iff
references:
  - {source: matthews-mcmaster-1994, locator: "Problem 1, p. 15", note: "Question about the difference between weak and strong quasi-minimality"}
---
## Statement

On an infinite set $X$ of size $\kappa$ there is a topology failing
both [T₀](../properties/t0.md) and the [Toronto property](../properties/toronto.md)
in which $X$ embeds into every subspace of size $\kappa$ if and only
if $\kappa$ is singular.

## Proof

*Necessity.* At a regular cardinal such a space would have to be
[indiscrete](weak-quasi-minimal-regular-indiscrete.md), and
[indiscrete spaces are Toronto](indiscrete-implies-toronto.md).

*Sufficiency.* Suppose $\operatorname{cf}(\kappa)<\kappa$. Take a
[partition into smaller sets](singular-small-partition.md) indexed by
$\operatorname{cf}(\kappa)$ and let all unions of blocks be open,
with no other open sets. There is more than one block since no
single smaller set can cover $X$. There is a block with at least
two points since there are fewer than $\kappa$ blocks. Thus $X$
is neither indiscrete nor T₀. It is
[weakly quasi-minimal](weak-quasi-minimal-partition.md), but
[an infinite Toronto space failing T₀ is indiscrete](infinite-toronto-not-t0-implies-indiscrete.md). $\blacksquare$
