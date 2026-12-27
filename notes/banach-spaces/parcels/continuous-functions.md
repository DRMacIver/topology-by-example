# Continuous functions on almost disjoint compacta

The two catalogue statements TBE-OP-3417 and TBE-OP-3418 ask for
bounded linear isomorphisms. A homeomorphism of the Banach spaces
alone would lose the distinction they test.

For a countable family the compactification is countable, compact,
metrizable and of finite Cantor–Bendixson rank. In `BanachCK.FiniteRank`
restriction to the derived set is split by a bounded extension.
The functions in its kernel form a c₀ space indexed by the isolated
points. Induction gives a linear isomorphism with c₀ of the whole
discrete set. This applies under CH to every family of size below
the continuum. In `BanachCK.Martin` and `BanachCK.PsiMartin` almost
disjoint tails and a transfer of rows give the positive statements
under Martin's axiom.

In the other direction a small set of Cantor reals with the Luzin
property on pairs gives an almost disjoint family of branches.
The operator estimates in `BanachCK.PowerObstruction` distinguish
positive finite powers. `BanachCK.PsiPowerTypes` compares them
simultaneously for embeddings by bounded linear maps, dense range,
linear equivalence, bi-Lipschitz equivalence and linear isometries
of the duals. The Cohen model supplies the required set. Both
consistency directions have forcing certificates in the solution
records. The library guide gives the [other function space comparisons](../library.md).

This brief was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
