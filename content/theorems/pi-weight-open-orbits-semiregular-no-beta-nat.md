---
name: Semiregularity, countable π-weight and open orbits exclude βℕ
kind: implication
hypotheses: [countable-pi-weight, open-orbits, semiregular]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.RegularOpenOrbitCodes.not_containsBetaNat_open
---
## Statement

A [semiregular](../properties/semiregular.md) space with
[countable π-weight](../properties/countable-pi-weight.md) and [open orbits](../properties/open-orbits.md)
contains no [copy of βℕ](../properties/contains-beta-nat.md).

## Proof

Any two distinct points of such a copy are distinguished by an ambient open
set since the copy is Hausdorff. Semiregularity refines that set at the first
point to a regular open separator. Thus the [regular open count](regular-open-orbit-codes.md)
would bound the size of the copy by $\mathfrak c$, whereas its size is $2^{\mathfrak c}$. $\blacksquare$
