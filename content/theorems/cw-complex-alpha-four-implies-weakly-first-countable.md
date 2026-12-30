---
name: 'CW-complexes with property $\alpha_4$ are weakly first countable'
kind: implication
hypotheses: [cw-complex, alpha-4]
conclusion: weakly-first-countable
status: lean
lean: TopologyByExample.CWComplexes.weak_of_alphaFour
lean_proof: '@TopologyByExample.CWComplexes.weak_of_alphaFour X t h1 h2'
---
## Statement

A [CW-complex](../properties/cw-complex.md) with
[property $\alpha_4$](../properties/alpha-4.md) is
[weakly first countable](../properties/weakly-first-countable.md).

## Proof

The open cells form a compact-finite family. Otherwise a compact
set would contain a choice of one point from each of infinitely
many distinct open cells. Every subset of that choice meets each
closed cell in finitely many points by closure-finiteness, hence is
closed by the weak topology. This gives an infinite closed discrete
subspace of a compact space.

Each closed cell is the sequential closure of its open cell.
Indeed, approach any point of the closed ball from inside and
apply the characteristic map. Thus the
[sequential closure theorem](alpha-four-compact-finite-sequential-closures.md)
makes the closed cells point-finite. The
[closed-cell criterion](cw-symmetrizable-closed-cells.md) gives
symmetrizability, which implies
[weak first countability](symmetrizable-implies-weakly-first-countable.md).
$\blacksquare$
