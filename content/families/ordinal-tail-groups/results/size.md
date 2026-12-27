---
name: 'Cardinality, density, network weight and spread'
order: 15
status: lean
lean: TopologyByExample.OrdinalTail.dimensions
---
## Statement

The cardinality, density, network weight and spread of $G$ all
equal $|I|$.

## Proof

Finite sums of $|I|$ elements give at most $|I|$ points. For
each nonmaximal $i\in I$, the singleton
$\{i\}=t_i+t_{i^+}$ belongs to $G$. These points form a discrete
subspace of size $|I|$, by testing $i$. Thus the cardinality
and spread are both $|I|$.

A dense subset must realise an [adjacent change](changes.md)
at every nonmaximal $i$, since this is a nonempty open condition.
Each point has only finitely many such changes, so the density
is at least $|I|$. Network weight lies between density and
cardinality. $\blacksquare$
