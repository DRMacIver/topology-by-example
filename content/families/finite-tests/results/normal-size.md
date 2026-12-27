---
name: 'A cardinal criterion in the normal case'
order: 13
when: [small-columns]
status: lean
lean: TopologyByExample.FiniteTests.Data.SmallColumns.submetric_iff_size
---
## Statement

If each test has countable range and the space is normal, then the
space is submetrizable if and only if $|Y|\le\mathfrak c$.

## Proof

*Sufficiency.* Encode the tips by distinct binary sequences.
[Normality](cuts.md) gives a separation of the cut specified by
each bit. [Countably many tests](cut-support.md) determine each
bit. The union of these sets of tests distinguishes the tips, so
apply the [diagonal criterion](diagonal-test.md).

*Necessity.* The same criterion gives an injection of the tips into
a countable product of countable sets. This product has cardinality
at most $\mathfrak c$. $\blacksquare$
