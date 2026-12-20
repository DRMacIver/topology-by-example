# Rechecking the consequences of the reusable theory

## Scope

This is a record of the [follow-up](research.md) on 19 December 2026.
The comparison used the content and catalogue at `9a0fbb632` with the
following changes overlaid in an isolated directory. The figures describe
that comparison, so later additions to the catalogue can change them.

| Change | Consequences |
| --- | --- |
| [Frontier parser](https://github.com/DRMacIver/topology-by-example/pull/1153) | Signed literals, including negated conjunctions that name a single property, the chain condition, named-space questions and universal implications. |
| [Compacta and CDH](https://github.com/DRMacIver/topology-by-example/pull/1159) | 4521, 4844, 4944, 4946 and 8948. The first two include credit for previously proved directions. Three equivalences are listed below. |
| [Polish groups](https://github.com/DRMacIver/topology-by-example/pull/1165) | Openness of the endpoint map on based paths gives local path connectedness. This removes 22 Polish profiles and retains all 516 witnesses. The study has 2,459 admissible profiles and 1,943 without witnesses. |
| [Free groups](https://github.com/DRMacIver/topology-by-example/pull/1167) | The finite-power criterion for both groups, with examples over the unit interval and the Sorgenfrey line. |
| [Real pointwise spaces](https://github.com/DRMacIver/topology-by-example/pull/1168) | The countable chain condition on the metacompact group $C_p([0,ω_1])$ rules out paracompactness. This witnesses 10268. |
| [Products](https://github.com/DRMacIver/topology-by-example/pull/1170) | Under CH, two γ-subspaces of Cantor space have a sum without the γ-property. Functions on the sum give the counterexample to 0228. |
| [Boolean pointwise spaces](https://github.com/DRMacIver/topology-by-example/pull/1172) | 1473 holds for every domain. An uncountable discrete domain refutes 1110 as formalised. The [earlier audit](https://github.com/DRMacIver/topology-by-example/issues/46#issuecomment-7571673269) records this example and the uncertainty about the book wording. |

Three further applications complete the comparison.

* A Fréchet–Urysohn group remains Fréchet–Urysohn on taking its product
  with a first-countable space. Applying the construction of 1488 to
  the group of 0473 yields a ZFC counterexample to 1116.
* Restricting functions depending on finitely many coordinates to an
  uncountable γ-subspace of Cantor space gives a countable Boolean
  Fréchet–Urysohn group without a countable local base. This supplies
  the positive consistency direction for both 0872 and 1996 under CH.
* A homogeneous Polish space with a cut point is a real line. Thus every
  connected Polish CDH space is strongly 2-homogeneous. This proves
  4917 and excludes 20 more Polish profiles, leaving 2,439 candidates
  including all 516 recorded witnesses on this baseline.

The base already contains the ten CDH exclusions in
[#1147](https://github.com/DRMacIver/topology-by-example/pull/1147) and
the four resolutions in [#1148](https://github.com/DRMacIver/topology-by-example/pull/1148).

Across these changes and the two earlier pull requests, 19 questions
have ZFC proofs or refutations, five have both consistency directions,
and three were identified with earlier questions by equivalence. A
further eight have a single certified direction and remain open.

## What the search sees

After accounting for 10268 and 4917 the parser found **849**
outstanding profile questions. There were 814 conjunctions requesting a
space, 31 questions about a named space and four universal implications.
The search found no further unclaimed consequence among them. The same
held when testing both free groups and pointwise functions with real
or finite discrete target over every unconditional named space.
The [command and its scope](../../../docs/theory-pipeline.md) describe
how to repeat the comparison.

For the 1,088 unconditional named domains known to be Tychonoff,
the following counts give the number of domains with each outcome.
Homeomorphic spaces can occur more than once. Unknown values are omitted.

| Property | True | False |
| --- | ---: | ---: |
| Lindelöfness of $F(X)$ | 632 | 282 |
| Lindelöfness of $A(X)$ | 632 | 282 |
| Countable tightness of $C_p(X)$ | 632 | 282 |
| Each of Gδ points, Gδ diagonal, submetrizability and separable compression of $C_p(X)$ | 567 | 498 |
| Each of the countable chain condition, real topological vector space structure and local path connectedness of $C_p(X)$ | 1,088 | 0 |
| Local compactness of $C_p(X)$ | 6 | 1,074 |
| Each of finite, countable and weak infinite dimensionality of $C_p(X)$ | 6 | 1,074 |

## What remains

* The free group proofs yield normality and paracompactness when all
  finite powers are Lindelöf. The weaker hypotheses in 1133, 1510 and
  1511 remain to be addressed.
* The equivalences identify 4918 with 2637, 5793 with 1777, and 5794
  with 2655. The latter member of each pair remains open. In particular
  2637 still asks about local connectedness. The cut point theorem
  reduces the search for a counterexample to spaces with no cut point.
* The γ-space construction gives the negative consistency direction
  for 0206, 0228, 0286, 0287 and 2177 and the positive one for 1061, 0872 and 1996.
  Each opposite direction remains unproved here.

The search only checks the supported statement forms, the tested
constructions and the available implication rules. It cannot detect
arbitrary equivalences or supply proofs for literature questions.
Each resolution still needs its own check against the catalogue proposition.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
