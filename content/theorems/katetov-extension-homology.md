---
name: Singular homology in the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~arg1.t1, ~result.trivial-first-homology, arg1.trivial-first-homology]
  - [~arg1.t1, ~result.torsion-free-homology, arg1.torsion-free-homology]
  - [~arg1.t1, ~result.finitely-generated-homology, arg1.finitely-generated-homology]
status: lean
lean: TopologyByExample.KatetovExtension.reflect_trivialFirst
lean_proof: >-
  ⟨fun ht h ↦ @TopologyByExample.KatetovExtension.reflect_trivialFirst _ _ ht h,
  fun ht h ↦ @TopologyByExample.KatetovExtension.reflect_torsionFreeHomology _ _ ht h,
  fun ht h ↦ @TopologyByExample.KatetovExtension.reflect_fgHomology _ _ ht h⟩
---
## Statement

For a [$T_1$ space](../properties/t1.md) $X$ each of the following
properties passes from its [Katětov extension](../operators/katetov-extension.md)
to $X$.

* [Trivial first homology](../properties/trivial-first-homology.md)
* [Torsion-free homology](../properties/torsion-free-homology.md)
* [Finitely generated total homology](../properties/finitely-generated-homology.md)

## Proof

Write $D$ for the remainder. By the
[convergent sequence argument](katetov-extension-homotopy.md)
the continuous bijection $X\sqcup D\to\kappa(X)$ gives a bijection
of singular simplices in each dimension, since their domains are
metrizable. These bijections commute with restriction to faces.
Thus the singular chain complexes are isomorphic. The integral
homology of $X$ is a direct summand of that of $X\sqcup D$ in
each degree, proving all three assertions. $\blacksquare$
