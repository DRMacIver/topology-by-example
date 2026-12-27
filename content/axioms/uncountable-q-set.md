---
name: 'There is an uncountable $Q$-set'
abbreviation: 'an uncountable $Q$-set exists'
negation: 'every $Q$-set is countable'
consistency: 'Existence and nonexistence are both consistent relative to ZFC.'
lean: TopologyByExample.GammaTowers.LargeQ
references:
  - source: hernandez-hernandez-hrusak-2005-q-sets
    locator: 'Theorem 3.3, p. 160, and Theorem 1.1, pp. 155 and 158'
    note: 'consistency of an uncountable normal Ψ-space and its equivalence with the existence of an uncountable Q-set'
  - source: godel-1940
    locator: 'the whole monograph'
    note: 'consistency of the negation via the continuum hypothesis'
  - source: hernandez-hernandez-hrusak-2005-q-sets
    locator: 'Theorem 3.1, proof on p. 159'
    note: 'The cardinal obstruction to uncountable normal Ψ-spaces under CH.'
---
## Statement

There is an uncountable set $T$ in Cantor space $2^{\mathbb N}$
such that every subset of $T$ is a $G_\delta$ in $T$.
Call a set with this relative $G_\delta$ property a *$Q$-set*.
Taking complements gives the equivalent requirement that
all its subsets be relative $F_\sigma$ sets.

The hypothesis [follows from $\mathfrak t>\aleph_1$](../theorems/large-tower-uncountable-q.md)
and [implies $2^{\aleph_1}=\mathfrak c$](../theorems/uncountable-q-powers.md),
which [rules out CH](../theorems/continuum-power-aleph-one-implies-not-ch.md).
The [converse to the power implication](../theorems/equal-powers-without-q.md)
can fail.
