---
name: Strict Fréchet selection below the continuum when $\mathfrak p=\mathfrak c$
kind: implication
hypotheses: [cardinality-less-than-c, countably-compact, t2, countable-tightness]
conclusion: strictly-frechet-urysohn
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.StrictlyFrechetUrysohn.of_small_of_p_eq_c
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Every [countably compact](../properties/countably-compact.md)
[Hausdorff](../properties/t2.md) space of
[countable tightness](../properties/countable-tightness.md) and
[cardinality less than the continuum](../properties/cardinality-less-than-c.md)
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Every second-countable topology on the same set is
[$\omega$-Lindelöf](second-countable-implies-omega-lindelof.md).
Since the cardinality is less than $\mathfrak p$, each of these
topologies [has the γ property](pseudo-intersection-number-continuum-small-omega-lindelof-implies-gamma-space.md).
The [selection criterion](strict-frechet-second-countable-topologies.md)
applies to the original topology. $\blacksquare$
