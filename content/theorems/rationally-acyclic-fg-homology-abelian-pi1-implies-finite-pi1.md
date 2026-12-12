---
name: Finiteness of the abelian fundamental group of a rationally acyclic space
kind: implication
hypotheses:
- rationally-acyclic
- finitely-generated-homology
- abelian-fundamental-group
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.rationallyAcyclic_fgHomology_abelian_finiteFundamentalGroup
---
## Statement

A [rationally acyclic](../properties/rationally-acyclic.md) space with
[finitely generated homology](../properties/finitely-generated-homology.md)
and [abelian fundamental group](../properties/abelian-fundamental-group.md)
has [finite fundamental group](../properties/finite-fundamental-group.md).

## Proof

Each integral cycle of positive degree bounds a rational chain. Clearing the
denominators shows that a positive multiple of the cycle bounds an integral
chain. Thus every positive-degree integral homology group is a finitely
generated torsion abelian group and hence finite. The space is path connected,
so its first integral homology group is the abelianisation of its fundamental
group. The latter is already abelian. $\blacksquare$
