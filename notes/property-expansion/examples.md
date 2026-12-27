# Consequences for the earlier properties

All hypotheses and conclusions in the table are among the 273 counted
properties. Each proof uses an additional property along the way. For
example, a normal space of finite Cantor–Bendixson rank is ultranormal.
The rank gives weak σ-discreteness, which suffices together with normality.

Read each line as an implication from the first column to the last.
The middle link gives the first step of the proof. The last link
applies the second step, using any remaining hypotheses.

| Hypotheses | Intermediate property | Conclusion |
| --- | --- | --- |
| Finite Cantor–Bendixson rank, normal | [Weakly σ-discrete](../../content/theorems/finite-cantor-bendixson-rank-implies-weakly-sigma-discrete.md) | [Ultranormal](../../content/theorems/normal-weakly-sigma-discrete-imply-ultranormal.md) |
| Admits a topological group structure, Fréchet–Urysohn | [Strongly Fréchet–Urysohn](../../content/theorems/frechet-urysohn-group-implies-strongly-frechet-urysohn.md) | [$\alpha_{4}$](../../content/theorems/strongly-frechet-urysohn-implies-alpha-4.md) |
| Admits a topological group structure, Fréchet–Urysohn | [Strongly Fréchet–Urysohn](../../content/theorems/frechet-urysohn-group-implies-strongly-frechet-urysohn.md) | [Countable fan tightness](../../content/theorems/strongly-frechet-urysohn-implies-countable-fan-tightness.md) |
| Collectionwise Hausdorff, generic point | [Strongly star-compact](../../content/theorems/has-generic-point-implies-strongly-star-compact.md) | [Limit point compact](../../content/theorems/collectionwise-hausdorff-strongly-star-compact-implies-limit-point-compact.md) |
| Anticompact, ω-bounded | [Totally countably compact](../../content/theorems/omega-bounded-implies-totally-countably-compact.md) | [Finite](../../content/theorems/totally-countably-compact-anticompact-imply-finite.md) |
| Scattered, σ-compact | [Functionally countable](../../content/theorems/sigma-compact-scattered-implies-functionally-countable.md) | [Strongly zero-dimensional](../../content/theorems/functionally-countable-implies-strongly-zero-dimensional.md) |
| Completely metrizable, locally countable, $T_D$ | [Completely Baire](../../content/theorems/completely-metrizable-implies-completely-baire.md) | [Scattered](../../content/theorems/completely-baire-td-locally-countable-scattered.md) |
| Density at most $\mathfrak{c}$, developable, meta-Lindelöf | [Has a point-countable base](../../content/theorems/developable-meta-lindelof-imply-point-countable-base.md) | [Weight at most $\mathfrak{c}$](../../content/theorems/point-countable-base-density-at-most-c-imply-weight-at-most-c.md) |
| Extremally disconnected, pseudocompact, σ-locally finite base | [Feebly compact](../../content/theorems/extremally-disconnected-pseudocompact-implies-feebly-compact.md) | [Second countable](../../content/theorems/feebly-compact-sigma-locally-finite-base-imply-second-countable.md) |
| Normal, P-space, weakly Lindelöf | [Functionally countable](../../content/theorems/p-space-weakly-lindelof-implies-functionally-countable.md) | [Countable extent](../../content/theorems/functionally-countable-normal-implies-countable-extent.md) |
| Countably compact, Fréchet–Urysohn, regular | [Strongly Fréchet–Urysohn](../../content/theorems/regular-countably-compact-frechet-urysohn-implies-strongly-frechet-urysohn.md) | [$\alpha_{4}$](../../content/theorems/strongly-frechet-urysohn-implies-alpha-4.md) |
| Countably compact, Fréchet–Urysohn, regular | [Strongly Fréchet–Urysohn](../../content/theorems/regular-countably-compact-frechet-urysohn-implies-strongly-frechet-urysohn.md) | [Countable fan tightness](../../content/theorems/strongly-frechet-urysohn-implies-countable-fan-tightness.md) |
| Functionally Hausdorff, pseudocompact, Rothberger | [Projectively Rothberger](../../content/theorems/rothberger-implies-projectively-rothberger.md) | [Scattered](../../content/theorems/projectively-rothberger-functionally-hausdorff-pseudocompact-imply-scattered.md) |
| Countably compact, locally countable, regular, $T_D$ | [Completely Baire](../../content/theorems/countably-compact-regular-implies-completely-baire.md) | [Scattered](../../content/theorems/completely-baire-td-locally-countable-scattered.md) |
| Locally countable, regular, $T_D$, weakly locally compact | [Completely Baire](../../content/theorems/weakly-locally-compact-regular-implies-completely-baire.md) | [Scattered](../../content/theorems/completely-baire-td-locally-countable-scattered.md) |
| Baire, compact-open topological homeomorphism group, nondiscrete, locally countable, metrizable, $T_D$ | [Dense set of isolated points](../../content/theorems/td-locally-countable-baire-imply-dense-isolated-points.md) | [Compact](../../content/theorems/dense-isolated-points-compact-open-group-metrizable-imply-compact-or-discrete.md) |

## Checking the difference

For each implication take the hypotheses and negate the conclusion.
All sixteen resulting patterns extend to assignments satisfying the
earlier ZFC clauses at `f5e71b497`. None extends to an assignment
satisfying the clauses at `f5b1a893e`. These are statements about the
[propositional theory](../../src/topology_by_example/profile_dag.py).
An assignment satisfying the earlier clauses need not be realisable.

At each revision, `extract_theory_cnf(load_content())` gives the
theory. Test each pattern by adding the literals for its hypotheses
and the opposite literal for its conclusion to `zfc_clauses`, leaving
all other properties free. There are 30,727 clauses in the earlier
theory and 37,483 in the enlarged one.

## Queries

Use one line at a time in Find & query.

```text
forall(x, finite-cantor-bendixson-rank(x) & normal(x) -> ultranormal(x))
forall(x, admits-topological-group-structure(x) & frechet-urysohn(x) -> alpha-4(x))
forall(x, admits-topological-group-structure(x) & frechet-urysohn(x) -> countable-fan-tightness(x))
forall(x, collectionwise-hausdorff(x) & has-generic-point(x) -> limit-point-compact(x))
forall(x, anticompact(x) & omega-bounded(x) -> finite(x))
forall(x, scattered(x) & sigma-compact(x) -> strongly-zero-dimensional(x))
forall(x, completely-metrizable(x) & locally-countable(x) & t-d(x) -> scattered(x))
forall(x, density-at-most-c(x) & developable(x) & meta-lindelof(x) -> weight-at-most-c(x))
forall(x, extremally-disconnected(x) & pseudocompact(x) & sigma-locally-finite-base(x) -> second-countable(x))
forall(x, normal(x) & p-space(x) & weakly-lindelof(x) -> countable-extent(x))
forall(x, countably-compact(x) & frechet-urysohn(x) & regular(x) -> alpha-4(x))
forall(x, countably-compact(x) & frechet-urysohn(x) & regular(x) -> countable-fan-tightness(x))
forall(x, functionally-hausdorff(x) & pseudocompact(x) & rothberger(x) -> scattered(x))
forall(x, countably-compact(x) & locally-countable(x) & regular(x) & t-d(x) -> scattered(x))
forall(x, locally-countable(x) & regular(x) & t-d(x) & weakly-locally-compact(x) -> scattered(x))
forall(x, baire(x) & compact-open-homeo-group(x) & ~discrete(x) & locally-countable(x) & metrizable(x) & t-d(x) -> compact(x))
```

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
