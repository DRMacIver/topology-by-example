# Model counting and resolving gaps

**Count distinct profiles.** A profile is the list of true and false answers for one
space on a specified set of properties. Two spaces giving the same list count once.
For an upper bound, count profiles that extend to a Boolean model of the known
necessary conditions. For a lower bound, count profiles we can distinguish on
actual examples. For a question about a particular combination, look for a proof
or a counterexample first. Often one satisfiability (SAT) check and one witness
lookup suffice.

## Choose the question

| What the user wants | Start here | What to return |
|---|---|---|
| Does $A$ imply $B$? Can these signs coexist? | [One implication or example](#one-implication-or-example) | A theorem chain, a joint witness or the exact evidence still missing |
| How many patterns survive on my properties? How much does $P$ matter? | [Projected counts](#projected-counts) and [a four-row check](#a-four-row-check) | The projection, ambient restrictions, count and effect of each sign |
| What happens under CH, or across several models? | [Conditional evidence](#conditional-evidence) | Separate witnesses and exclusions with their assumptions |
| How many cases of a study are left? Which involve $P$? | [Study rows](#study-rows) | `rows` status breakdown and filtered denominator |
| Which cases should we tackle and how? | [Study gaps](#find-and-resolve-gaps) or [search outside a study](#outside-a-named-study) | Signed targets, overlap, counterexample checks and concrete proof obligations |
| How many combinations can we realise? | [Lower bounds](#lower-bounds) and [counting constructions](#count-outputs-of-a-construction) | Distinguishable examples, construction laws, hypotheses and scope |
| Which cases reduce to others? | [Dependencies between rows](#dependencies-between-rows) | Which example or exclusion would propagate, and in which direction |
| What would a theorem, new value or transfer buy? | [Measure a proposed change](#measure-a-proposed-change) and [use the gain tools](#estimate-before-doing-the-mathematics) | A like-for-like change, labelled hypothetical or verified |
| What are the current global bounds, gap or points? | [Snapshots and credit](#snapshots-and-credit) | Snapshot ID and measured revision, scope, raw counts and relevant effective figures |
| Is the object an inclusion, a full cube or a universe of set theory? | [Other counting problems](#other-counting-problems) | Use the corresponding theory and witness type |
| What checks and evidence should accompany the answer? | [Verify and report](#verify-and-report) | A reproducible result with its proof status and limitations |

Run commands from the repository root with `uv sync` for the ordinary environment.
Keep scratch data under `work/`. For an existing study, start with
`uv run python -m topology_by_example.rows summary`. For a published number, read the
saved snapshot first. A global recount is expensive. [Large runs](#large-runs) gives
the extra setup.

### Fix the scope before computing

* Specify the ordered list $S$ of **visible** property IDs and the ambient assumptions $A$
  on the **same space**. Use [canonical meanings](../content/properties/), including the
  conventions on separation and the empty space. Include the empty space unless the
  question excludes it. For nonempty spaces use `~empty-space-property`. A missing sign
  says nothing. A space with $P$ and a different space with $Q$ do not witness $P\land Q$.
* For a study take the actual `properties` and `ambient` from [its record](../content/slices/).
  For global bounds `all` means `sorted(c.counted_properties)`, `main` its subset with
  `p.main`, and `scored` the reviewed set when different. For literally every property
  use `sorted(c.properties)`. These are different experiments. `counted: false` and
  secondary properties still participate in deductions. Never infer the vocabulary from
  a historic directory name, a CLI label such as `main_68`, or a dated note.
* Specify ZFC, one joint axiom context, or a comparison across contexts.
  [Keep the quantifiers separate](#conditional-evidence). State whether you want all
  candidates, witnessed patterns, a bound on their number or a list of unresolved cases.

When the question gives a short list of properties, project onto **that list**.
“How many patterns of $P,Q$ occur among compact spaces?” puts compactness in
the ambient. “How many global candidates are compact?” keeps the global list
visible and fixes compactness to true. “Which study gaps require compactness?”
filters the study's rows. The same literal has three different jobs.

## One implication or example

To test $A\Rightarrow B$, ask for $A\land\neg B$. For an exclusion ask for the
forbidden conjunction itself. Include the ambient literals. Check $A$ alone as
well. An impossible premise makes the implication vacuous. For equivalence test
both directions. For an assigned space, inspect its derived values first.

```sh
uv run python -m topology_by_example.content space cofinite-naturals
uv run python -m topology_by_example.construct \
  --query 't1,~t2' --query 't2,~t1' --format text
```

The infinite [cofinite space](../content/spaces/cofinite-naturals/index.md) refutes
$T_1\Rightarrow T_2$. In the reverse direction [Hausdorff implies
$T_1$](../content/theorems/t2-implies-t1.md). The solver may find another witness or proof.
Read the recipe and derivations, or the signed clauses and theorem IDs in the default JSON.

* **UNSAT** means the supplied clauses exclude the conjunction. Recover a sufficient
  set of lemmas, check their actual hypotheses and signs, and distinguish an
  external deduction from a Lean proof. A core need not be minimal.
* **SAT** means some assignment passes this test. Even a billion such assignments
  could all be impossible topologically. Seek a space, checking every required literal,
  side condition and transitive construction requirement.
* **`construction_exhausted`** exhausts the recorded abstract search. **`search_incomplete`**
  hit a budget. Neither excludes a space. Use [construction search](../docs/construction-search.md)
  with `--queries`, `--cache` and explicit limits for repeated work. `--assume` here
  takes an **axiom**, whereas `--query` takes **space properties**.

For many conclusions from one premise, find its *backbone*, the literals forced in
all extensions. Start with a model and try the opposite sign of each remaining
literal under the same assumptions. Unit propagation alone may miss consequences.
For a recorded derivation try `uv run tools/theory_pipeline.py prove --from t2 --want t1`
([theory guide](../docs/theory-pipeline.md)). For a named space with missing cells use
`uv run python -m topology_by_example.remaining cofinite-naturals`. Source predictions
and [π-Base enumeration](../docs/agents/tools.md#enumeration-and-frontier-tooling-exploratory)
are research leads.

## Projected counts

SAT asks whether a formula has a satisfying assignment. **#SAT** counts the
satisfying assignments. In projected #SAT we identify all assignments agreeing
on the visible variables.

Write $F$ for the chosen theory in conjunctive normal form (CNF). Each clause is a
disjunction. For example $P\land\neg Q\Rightarrow R$ contributes
$\neg P\lor Q\lor R$. With $x$ the visible coordinates and $y$ everything else, count

$$
U_F(S\mid A)=\left|\{x:\exists y\ (F\land A)(x,y)\}\right|.
$$

One visible assignment contributes **once**, however many completions it has.
Deleting clauses mentioning hidden variables can lose restrictions. Given
$P\Rightarrow Q$ and $Q\Rightarrow R$, hiding $Q$ must retain $P\Rightarrow R$. Counting full
assignments and dividing by a power of two fails when completion counts vary.

### A four-row check

```sh
uv run python -m topology_by_example.rows project --properties t0,t1,t2 --count-only
uv run python -m topology_by_example.rows project --properties t0,t1,t2
uv run python -m topology_by_example.rows project --properties t0,t2 --count-only
uv run python -m topology_by_example.rows project --properties t0,t2 --count-only --assumptions 't1'
uv run python -m topology_by_example.rows project --properties t0,t2 --count-only --assumptions '~t1'
```

| `t0,t1,t2` | Example | After hiding `t1` |
|---|---|---|
| `000` | [Indiscrete pair](../content/spaces/indiscrete-pair/index.md) | `00` |
| `100` | [Sierpiński space](../content/spaces/sierpinski-space/index.md) | `10` |
| `110` | [Cofinite naturals](../content/spaces/cofinite-naturals/index.md) | `10` |
| `111` | [One point](../content/spaces/one-point-space/index.md) | `11` |

The two implications [$T_2\Rightarrow T_1$](../content/theorems/t2-implies-t1.md)
and [$T_1\Rightarrow T_0$](../content/theorems/t1-implies-t0.md) leave four rows.
The examples attain that bound. Hiding `t1` leaves three. Each sign of `t1` permits
two projections, with `10` in both. **Only add disjoint branches.**

For a property $P$ outside $S$, let $u_{+},u_{-}$ count $S$ under each sign and $u$
count $S$ unrestricted, holding the original ambient fixed. Then

* $u_{+}+u_{-} = U_F(S\cup\{P\}\mid A)$,
* $u_{+}+u_{-}-u$ old patterns admit **both** signs,
* $u-u_{-}$ force true and $u-u_{+}$ force false.

This answers how many extra distinctions a coordinate makes in the theory.
To show both signs **occur** for a pattern, find a witness for each extension.
For a frequency among candidates use the count with the requested signs divided
by the count on the same visible set and base assumptions. Name the denominator.
An empty base has no frequency. Counts over profiles give no probability distribution
on spaces.

### Choose the theory

* `rows project` is convenient for small ad hoc questions. With `--count-only` it
  counts the row engine's ZFC projection directly. Use `--assumptions` for signed
  restrictions there. `--where` and `--status` do not constrain that count. Without
  `--count-only` it materialises the patterns and matches indexed evidence. More than
  `--limit` patterns is an error, not a truncated answer.
  Use positive `--ambient compact,t2` disjoint from the listed properties, and
  `--view marginals|pairs|gaps` with filters for analysis. Ad hoc projections skip pending
  analysis and have a different witness pool from installed studies.
* For the **bounds** theory use [`extract_theory_cnf`](../src/topology_by_example/profile_dag.py).
  It includes Lean-status implications, mapped side conditions, clauses induced by
  characterisations and, on canonical inputs, [additional consequences](../src/topology_by_example/profile_clauses.py)
  from checked signed solutions, finite $T_0$ rules, cases on CH and constraints on
  images of total operators. A putative input that has no possible image under the
  transfer laws is excluded. [`rows._compile_theory`](../src/topology_by_example/rows.py)
  encodes conditions separately and has its own implication set. Cross-check the
  clauses before interpreting discrepancies. Use the installed study for its status.
* For a reusable formula, [`sat_projection`](../src/topology_by_example/sat_projection.py)
  eliminates hidden variables by resolution, shortens clauses and checks entailment
  against the original. It writes unconditional DIMACS with a variable map.
  `--split` **adds** coordinates, so leave them out of the input file. It checks
  that the sign counts sum to the expanded total. Resolution can grow expensive.
  Prefer a direct projected count when only the number is needed.

```sh
mkdir -p work/model-counting
printf '%s\n' t0 t2 > work/model-counting/axes.txt
uv run python -m topology_by_example.sat_projection \
  --properties work/model-counting/axes.txt --split t1 --out work/model-counting/axes.cnf
```

### Repeated queries on the bounds theory

Load once per process. This small example also checks that the enumerator and
counter agree. Use `t.count_zfc(S, ambient=A)` alone for a large projection.
Omitting `S` counts **every** property in the theory, including uncounted ones.

```sh
uv run python - <<'PY'
from topology_by_example.content import load_content, axiom_closure, consistency_covered
from topology_by_example.profile_dag import extract_theory_cnf, decode_profile

c = load_content()
assert not c.problems, c.problems[:3]
t = extract_theory_cnf(c)
S, A = ("t0", "t1", "t2"), ()
u, backend = t.count_zfc(S, ambient=A)
print(len(c.properties), len(c.counted_properties), len(S), u, backend)
rows, truncated = t.enumerate_models(S, ambient=A, limit=100)
assert not truncated and len(set(rows)) == u
for bits in sorted(rows):
    print(decode_profile(bits, S))

# One joint hypothesis, including rules activated by its consequences.
H = ("ch",)
assert consistency_covered(c, H)
reach = axiom_closure(c, H)
extra = [cl for guard, group in t.conditional_clauses.items()
         if set(guard) <= reach for cl in group]
print("Under CH", t.count_zfc(S, ambient=A, extra_clauses=extra))
print("Survive each guard", t.count_all_conditional_union(S, ambient=A))
PY
```

Use distinct IDs. `t.var` contains **one-based** CNF indices. In an enumerated mask
bit **zero** is the first property of `S`. Use `decode_profile` to avoid reversing
a printed bit string. For a custom CNF, `profile_dag.exact_model_count(nvars, clauses,
sampling_set)` takes positive indices for the projection. Declare even the variables
absent from all clauses. Each free visible bit doubles the count. A free hidden bit
contributes a factor of one. [`modelcount.count_models`](../src/topology_by_example/modelcount.py)
is the small-instance counter, with a Rust implementation and a Python reference.
Its `project_count` convenience function expects π-Base theorems.

## Conditional evidence

For each row $x$ the existence question asks whether **some space** has all those
signs. Keep four questions separate.

| Quantity | What qualifies |
|---|---|
| $U_{\rm ZFC}$ | $x$ extends to a model of the unconditional clauses in the ambient class |
| $L_{\rm ZFC}$ | Unconditional examples establish at least this many distinct profiles |
| $U_{\rm cons}$ | $x$ survives the exclusions in **every** tested context |
| $L_{\rm cons}$ | At least this many distinct profiles have evidence allowing extra assumptions, including unconditional examples |

The last two are metrics with different quantifiers. A space under CH can realise
a row excluded under failure of CH. It contributes witness evidence and fails the
survival test. **Do not subtract these two counts to find open cases**, or present
them as an interval for the number of profiles realised in one universe.
For that question fix one context on both sides. Even $L_{\rm ZFC}$ can be a
guarantee of *how many* distinct profiles occur without identifying every one.

Despite its name, `count_all_conditional_union` removes the **union of exclusions**.
It counts the intersection of projected survivor sets

$$
\left|\bigcap_H\{x:\exists y_H\ (F\land A\land C_H)(x,y_H)\}\right|.
$$

It uses the groups in `t.conditional_clauses`, keyed by exact axiom tuples.
`allowed_contexts` filters those keys. It does not compute their deductive closure
or try every joint regime. To ask about **one** hypothesis, activate all rules whose
guards follow from it as in the CH example above. For a custom intersection over
several joint regimes, do that for each regime and intersect the resulting projected
**sets** on a small slice. Taking the minimum of the counts gives only an upper bound.

Why separate $y_H$? Suppose the continuum hypothesis (CH) forces $P\Rightarrow Q$
and its negation forces $P\Rightarrow\neg Q$. With only $P$ visible, $P$ true
can survive both tests.
Requiring the same hidden $Q$ in both would lose it. With both properties visible,
neither row with $P$ true survives both. See the [regression test](../tests/test_profile_dag.py).
A valid proof **by cases** instead derives $C\lor D$ from $H\Rightarrow C$ and
$\neg H\Rightarrow D$. The same conclusion on both branches is unconditional.

For each witness or refutation record its exact assumptions. Check joint coverage
with `consistency_covered`, including the requirements of the ingredients, and
inspect the [consistency records](../content/consistency.yaml) and the actual
certificate, especially for large cardinals. Coverage can use cited consistency
results. A conditional theorem alone does not supply such a certificate. Two
individually consistent assumptions need not be jointly consistent. A witness and
an exclusion in one compatible context signal a conflict to investigate. For a
claim of independence check both sides of the **same** existence statement and
the strength of the two model results. Preserve any relative hypotheses.

## Study rows

Use [the row engine](../docs/rows-query-engine.md) for installed studies. It knows
about witnesses, conditional exclusions, independence and dependencies. Do not count
from a manifest, subtract recipe counts or reconstruct the table from space files.

```sh
uv run python -m topology_by_example.rows summary
uv run python -m topology_by_example.rows count compact-hausdorff --status candidates --where 'connected & ~metrizable'
uv run python -m topology_by_example.rows group-by compact-hausdorff connected,separable --status candidates
uv run python -m topology_by_example.rows marginals compact-hausdorff --status zfc_open --where 'connected'
uv run python -m topology_by_example.rows pairs compact-hausdorff --status one_sided --with scattered --top 5
uv run python -m topology_by_example.rows axioms compact-hausdorff
```

The six primary statuses partition the candidates. Read `cond_w` and `cond_r` in
the summary as **only** that kind of evidence. A linked `open_problem` is a separate
tag which can overlap the other columns.

| Status | Next question |
|---|---|
| `zfc_witness` | Which recipe proves all signs unconditionally? |
| `independent` | Which covered contexts witness and exclude it? |
| `cond_witness_only` | Can we remove the assumption or exclude it in another model? |
| `cond_refuted_only` | Can we remove the assumption or build it in another model? |
| `pending` | Which $T_0$ alternatives decide it? |
| `unresolved` | Can we supply any checked resolution? |

For “left” give **both** `unresolved` (the usual query default) and `zfc_open`
(`unresolved` plus the two `one_sided` classes), with `pending` separately. For
“no example anywhere yet” use `unwitnessed`, which also includes `pending` and
`cond_refuted_only` alongside `unresolved`. For “no unconditional example” include
every status except `zfc_witness`, even `independent`. For a proposed theorem test
against `candidates`, since limiting attention to open rows can hide counterexamples.
A constant on a filtered set is a fact about that selection.
Grouping these rows by a few coordinates gives counts of **extensions**.
Projecting onto those coordinates counts each group once. For a smaller
classification, project the witnesses too. A full unresolved row can restrict
to a pattern already witnessed by a different extension.

**Worked example.** At `cb51b679da`, how much remains for connected nonmetrizable
compact Hausdorff spaces? The installed study gives the following counts.

| Selection | Candidates | ZFC witness | Independent | Witness only under assumptions | Exclusion only under assumptions | Pending | Unresolved |
|---|---:|---:|---:|---:|---:|---:|---:|
| Whole study | 598 | 189 | 193 | 56 | 160 | 0 | 0 |
| Connected and nonmetrizable | 181 | 50 | 58 | 19 | 54 | 0 | 0 |

Every selected row has some evidence, yet $19+54=73$ of the 181 remain
`zfc_open`. These are 73 of the study's 216 such rows. For a witness search,
start with the 54 exclusion-only rows. For opposing exclusions, start with
the 19 witness-only rows. A monograph or research note may use extra constructions
or external model results. Name that inventory separately if comparing counts.

```sh
uv run python - <<'PY'
from topology_by_example.rows import open_engine

study = open_engine().study("compact-hausdorff")
for status in ("candidates", "unresolved", "one_sided", "zfc_open", "pending"):
    base = study.rows(status)
    hits = base.where("connected & ~metrizable")
    print(status, len(hits), "of", len(base), hits.counts())
PY
```

Reuse `open_engine()` across many queries. The first call may build the index under
`work/rows-index/`. Use `rows refresh` after changing the engine or if in doubt about
cache freshness. Reopen the engine after edits. The [study replay](../docs/agents/sparse-studies.md)
independently checks projections and recipes.

## Find and resolve gaps

A **minimal unwitnessed combination** in a fixed search has an allowed extension,
no single witness with all its signs, and a witness for every one-sign deletion.
Different deletions can use different spaces. This tests minimality by inclusion.
A short gap can cover many complete rows. A proof excluding it removes all those
candidates. One example answers the partial question and may still leave most
complete rows untouched.

```sh
uv run python -m topology_by_example.rows gaps polish-spaces --status zfc_open --max-size 3 --cover --auto --top 5
uv run python -m topology_by_example.rows implications polish-spaces --status zfc_open --cover --show-aliases --top 5
uv run python -m topology_by_example.rows check compact-hausdorff 'connected & ~metrizable'
uv run python -m topology_by_example.rows list polish-spaces --status zfc_open --diff --nearest --limit 5
uv run python -m topology_by_example.rows near-misses polish-spaces --status zfc_open --max-unknown 1 --timeout-ms 5000
```

1. **Choose the population and the witness pool separately.** `--status` selects
   targets. `gaps` and `implications` default to `--witness-status witnessed`, which
   screens conditional examples too. Use `zfc_witness` for that flag if looking for
   unconditional upgrades. The row engine sees complete study witnesses. Search
   partial profiles as well before calling a conjunction unwitnessed.
2. **Rank distinct effects.** `--cover` reports additional hits after earlier choices.
   `--show-aliases` exposes different descriptions hitting identical rows. These
   descriptions need not be logically equivalent outside this selection. Use
   `--no-dedup` to inspect them individually. `splits` and `pockets` find useful
   subcases. `witness-targets` ranks rows hitting many gaps.
3. **Look for counterexamples first.** Pass the *violation* to `rows check`,
   e.g. `connected & ~metrizable` for “connected implies metrizable”. Inspect actual
   counterexamples, including conditional ones. `check --all` only searches eligible
   studies. A true safety flag means no matching witness in its pool. Recheck the
   ambient and signs with `construct` and look for stronger recorded theorems.
4. **Choose the missing mathematics.** A nearest neighbour has wrong signs to
   change. A near miss has missing facts to check, which may be false.
   Use `rows eval` for a recipe, `transfer-gaps` for missing operator laws and
   `discover` for bounded construction search. Try `--sweep-axioms` for a missing
   conditional side. Keep exploratory runs read-only. Inspect and replay hits
   before using `--apply`, which writes study evidence. Prefer one general
   implication, construction or transfer settling many targets when available.
5. **Recompute the same selection after verification.** Compare rows by their signed
   patterns. Report newly excluded candidates, status transitions and the residual
   cases separately. An exclusion can make a row disappear. A new witness can
   close a small gap and expose larger minimal gaps. Counting the new gap list
   alone does not measure progress on the old one.

### Outside a named study

Choose the narrowest search answering the question. A gap in a restricted
inventory may already have a solution in the library.

| Task | Tool and interpretation |
|---|---|
| Fix a strong condition | `uv run python -m topology_by_example.property_clamp discrete --show 2` enumerates **all** properties, including uncounted ones. Join literals with `+`, e.g. `'compact+t2+almost-discrete'`. `--limit` bounds enumeration and `--at-fixed-size 20` ranks 20 literals by remaining freedom within size classes. |
| Survey units and pairs under assumptions | `uv run tools/ambient_survey.py --ambient t2 --pairs`. Free coordinates admit both signs. Inspect hubs and `--targets` for missing facts on particular spaces. |
| Check every signed pair | [`uv run python -m topology_by_example.pair_coverage --out work/pairs`](pair-completion/README.md) writes `all.csv` and `gaps.csv`. Read the evidence and assumptions in the full file for one-sided cases. Use `--triples-with FILE` to add unconditional triples touching listed properties. |
| Audit a vocabulary | [`implication_audit`](property-expansion/sat/README.md) tests both directions across its boundary and positive pairs of premises within the focus. `--split` also checks the all-positive slice against the full theory. Query the saved index with `--example` and try `sum_profiles` for additional ZFC witnesses. |
| Enumerate small gaps | [`frontier`](../docs/agents/tools.md#enumeration-and-frontier-tooling-exploratory) on a small `--study` or `--properties` list with explicit width and construction limits. The cost grows rapidly with both. |
| Sample a broad frontier | [`frontier_tour`](../docs/frontier-tour.md) freezes an inventory and supplies named witnesses for deletions. `check --independent-exclusions` checks whether each proposed exclusion still has an effect given all the others. [`sampling`](../docs/agents/tools.md#random-row-sampling) uses a separate ledger, excluded clauses and bounded closure. Both are for finding targets. |
| Resume a study | [`study_update.py`](../docs/study-update.md) replays seeds with no extra expansion by default. Use [`study_opportunities.py`](../docs/study-opportunities.md) for missing facts and alternative bundles, and [`study_conditional.py`](../docs/study-conditional.md) for guarded recipes. Alternative completions of one partial space can be mutually exclusive. |

For example, at `cb51b679da` the discrete clamp returned **24** candidates, with
8 realised, 8 independent and 8 `excluded`. Here `excluded` means an exclusion
**under assumptions** with no recorded witness. A star flags an obstruction to
finding an example in the recorded contexts. Inspect `--json` for the guards.
Unconditional impossibilities were already removed. More than the limit is
not a count of zero. Also check for dedicated constructions outside the clamp's
named inventory, e.g. [Artinian](artinian/README.md) and [partition](partitions/README.md)
classifications. Check the vocabulary and revision of such a classification before
applying it to a new property.

## Lower bounds

Start with the evidence you can replay. Each increase needs a reason the new
profiles **exist** and a reason they **differ** on the requested coordinates.

1. **Complete witnesses.** Evaluate named spaces and eligible recipes, enforce
   every ambient sign and deduplicate their complete $S$-vectors. One pattern
   can have many recipes. A witness for a partial question need only settle
   its requested literals. Record the recipe, context and signs it establishes.
2. **Partial profiles.** Keep a collection in which each pair disagrees on a
   coordinate settled on both. On three coordinates `10?` and `?11` differ in
   the middle, so there are at least two profiles. `1?1` could agree with the
   first or the second. It adds no guaranteed third profile. Seed with complete
   patterns before adding partials. The greedy packing can depend on order.
   Its size gives no list of which missing complete patterns to mark witnessed.
3. **Operator closure.** Use verified transfers on actual inputs. A forced
   sign follows from the input facts and the transfer laws in every admissible
   completion. A possible output of a SAT solver need not be forced. Check the
   output ambient, even if an ingredient lay outside it. A search cap limits
   the lower bound. Growth beyond the named inventory is often substantial.
4. **Projections.** Distinct witnessed patterns on $S'\subseteq S$ remain
   distinct on $S$ in the same ambient. This is why a lower bound can grow from
   a construction which never evaluates most properties. Going the other way,
   project and deduplicate again. Combine overlapping lower bounds by taking
   their maximum unless you can prove disjointness or bound the overlap.

For a custom ambient and a quick **named** lower bound, insert this before the
closing `PY` in the [repeated queries example](#repeated-queries-on-the-bounds-theory).

```python
from topology_by_example.profile_dag import precompute_space_rows, count_study_distinct_profiles

pool = precompute_space_rows(c)
named_zfc, _, _, _ = count_study_distinct_profiles(S, A, pool)
print(named_zfc)
```

The example gives four. The function filters for the ambient and uses settled
coordinates. To extend a known lower bound, supply `complete_zfc_bits` and
read the **second** result. Each seed must be a distinct complete ZFC witness
mask in this ambient and coordinate order. Inspect the guards before interpreting
any pooled conditional count.
For an enumerable projection with a broader construction search use
`uv run tools/profile_dag.py region --props t0,t1,t2`, optionally with
`--assume` followed by comma-separated ambient property literals. Check for
truncation. Do not use a global unrestricted construction count as a lower
bound inside a smaller ambient class.

### Count outputs of a construction

In these calculations the formula describes **sufficient** conditions backed
by a realisation theorem. Counting satisfying outputs gives a lower bound.
Counting choices of inputs generally overcounts them.

* **[Profile families](../content/profile-families/).** Run
  `uv run tools/profile_dag.py families --verbose`. Start at an initial profile.
  A generator changes a set of coordinates. A proposed change set is a possible
  union exactly when each changed bit belongs to a generator wholly contained
  in the set. The empty union gives the initial profile. Project each generator
  to the requested coordinates first. The CNF defines “contained” in both
  directions, so redundant generators give no extra models. For changes
  `{a}` and `{a,b}` there are four selections but only three unions. Keep
  conditional generators under a common certified assumption.
* **[Finite disjoint sums](../src/topology_by_example/finite_sums.py).** The
  counter checks AND or OR equivalences on nonempty summands. Mark failure
  for AND and success for OR, so the marked set of a sum is a union.
  For each partial input $i$ let $D_i$ be its definite marks and $M_i$ its
  definite marks plus unknowns. To certify precisely $Y$ on a fixed projection
  take $I=\{i:M_i\subseteq Y\}$. Require $I\ne\varnothing$ and
  $\bigcup_{i\in I}D_i=Y$. This is sufficient by summing those inputs and
  necessary to certify these signs using just the partial rows and union laws.
  An unknown cannot supply a mark and can prevent a guaranteed zero. Even
  $Y=\varnothing$ needs an actual neutral summand.
* **[Adaptive projections](scoring/reuse/adaptive-sums.md).** Different branches
  may use different later coordinates. Opposite certified signs at each genuine
  split separate the two sets of outputs. A leaf can stand for a distinguishable
  witness with other entries unknown. Adding an axis can hurt a fixed-projection
  search by making more entries unknown. Compare several choices, including the
  previous `semilattice_keep`, on the same inputs.

The [production calculation](../src/topology_by_example/profile_dag.py) uses
`exact_sum_semilattice_count`. It replays eligible compound study recipes, uses
[bounded constructions](../src/topology_by_example/sum_witnesses.py) and counts
distinguishable sums. Doubling a nonempty sum allows a fixed-point-free exchange.
Suitable marked sums give the opposite homeomorphism fixed-point sign. Only
add the branches when a visible coordinate separates them. The group and Euler
refinements and [connected images](../src/topology_by_example/connected_images.py)
have their own overlap checks. For a restricted refinement the gain can be
the fine count **minus** the corresponding coarse count. Two independently
chosen adaptive trees do not justify that subtraction. Conditional sums require
jointly valid inputs within each construction. Different contexts can contribute
additively only after checking disjointness on the **target** projection.

## Dependencies between rows

```sh
uv run tools/profile_dag.py slice compact-hausdorff
uv run tools/profile_dag.py obstructions --slice compact-hausdorff --top 3
```

Here the variables are existence propositions $E_r$ for rows without an
unconditional witness in that analysis. Applying a unary construction or
a binary one with a fixed ZFC example can force an output row for **every**
input with row $r$, regardless of hidden signs. This yields $E_r\Rightarrow E_s$.
`--backbone` on `slice` or `region` tries stronger SAT checks. Failure to infer
an edge has no mathematical converse.

* Construct a **source** to witness its successors. Refute a **sink** to exclude
  its predecessors. Rank by the distinct rows reached. Do not reverse an arrow.
* A strongly connected component (SCC) has one existence decision. Condensing the
  components gives a directed acyclic graph (DAG). Meta-#SAT counts assignments
  to its existence variables satisfying all arrows. Two isolated decisions
  allow four assignments, one arrow leaves three, and mutual implication leaves
  two. The effective count is $\log_2$ of this number of assignments. The
  one-way saving $2-\log_2 3$ is in **effective rows**, before the logarithm
  used to score the gap. There is no claim that each assignment has a model of ZFC.
* For a [pending](../docs/rows-query-engine.md#pending-rows) non-$T_0$ row,
  passage to the Kolmogorov quotient and verified blow-ups give equivalence
  with the **disjunction** of its possible $T_0$ alternatives. Construct one
  alternative or exclude them all. No possible quotient gives an exclusion.
  At global scale [`pending_cubes`](../src/topology_by_example/pending.py)
  searches for whole regions with a verified reduction. Counting their union
  can miss reductions. The snapshot conservatively retains witnessed profiles.

Reductions save decisions. Two equivalent rows may both occur. Keep the raw
upper bound when asked about possible **profiles**. The DAG's “Unresolved (ZFC)”
pool, the `rows` status presets and the snapshot's effective count answer
different questions. A truncated DAG can still report an exact raw $U_{\rm ZFC}$
by recounting, but its conditional, witness and dependency analysis is incomplete.
Check `truncated`, `--max-rows` and `meta_backend`. A skipped meta-count does
not establish independence.

## Measure a proposed change

First decide whether the goal is a smaller study frontier, fewer global candidates,
more distinguishable examples or a smaller scoring gap. A theorem settling the
last row of a study can have a tiny effect on the global count.

### An implication or exclusion

1. Fix $F,S,A$ and the contexts. Check entailment and known counterexamples first.
   Write the proposed exclusion as the negation of its signed conjunction.
2. Recount with that clause and all other inputs fixed. If $U$ drops to $U'$,
   report $U-U'$, the fraction $(U-U')/U$, and $\log_2(U/U')$ bits for positive
   counts. Check an unexpected zero for inconsistency, including a wrong sign.
3. Count the **joint** effect of a batch. For marginal contributions, insert the
   clauses in a stated order and subtract successive counts. Individual effects
   overlap. Marginal attribution depends on order. See [a worked screen](scoring/reuse/README.md).

If all literals of the clause are visible, the lost rows are exactly those
violating it. With a hidden literal you lose a pattern only if **all** its
extensions violate the clause. For a diagnostic, deliberately try the false
rule $T_1\Rightarrow T_2$ on the four-row example.

```python
# Reuse t from the projected-count example. Never add this rule to content.
rule = (-t.var["t1"], t.var["t2"])
for axes in (("t0", "t1", "t2"), ("t0", "t2")):
    print(axes, t.count_zfc(axes)[0], t.count_zfc(axes, extra_clauses=[rule])[0])
```

The counts change from 4 to 3 and from 3 to 3 respectively. The extension
`100` survives for `10`. Measuring the region `t1,~t2` alone overstates the
second gain. For a conditional rule change only its guarded theory. Passing
`extra_clauses` to `count_all_conditional_union` applies them in **every** context.

### Large runs

For the production counters follow the [snapshot workflow](../.github/workflows/bounds-snapshot.yml).
Use a separate environment to keep the ordinary Python version intact. The
following Bash function uses the workflow's Python and optional solver versions.

```sh
mkdir -p work/model-counting
run_bounds_counter() {
  UV_PROJECT_ENVIRONMENT="$PWD/work/model-counting/venv313" \
    uv run --locked --no-dev --python 3.13 --with pyganak==2.11.0 python "$@"
}
run_bounds_counter -c 'from topology_by_example import _query; import pyganak'
```

* **Count before listing.** The row engine's `project --count-only` uses a
  [fixed-width Rust counter](../rust/tbe-rows/src/project.rs) with saturating
  arithmetic. For counts that could exceed 128 bits use the bounds API,
  which has both pyganak and an [arbitrary-precision Rust counter](../rust/tbe-kernels/src/modelcount.rs).
  Without pyganak a small count can still be
  exact, but large counts may be impractical and the snapshot can omit the
  finite-sum calculation. The Rust extension accelerates the adaptive sum
  calculation. There is also a C++20 implementation using `g++`. The portable
  fixed-projection fallback can give a weaker lower bound.
* For many visible coordinates the bounds API can split by disjoint assignments
  to **visible** variables and sum the counts in separate processes. For a
  custom large run put it in a script under `work/` with an
  `if __name__ == "__main__":` guard and run that file. Spawned workers need
  an importable main file. Reuse one loaded theory and avoid nested parallel runs.
* If a full count is infeasible, say exactly what was bounded. Dropping
  constraints gives an upper bound. Multiplying projection counts for blocks
  covering the visible coordinates also gives an upper bound because each row
  determines a unique tuple of block values. Equality requires a justification
  that the choices combine freely. A partial enumeration counts only patterns
  found so far and supplies no topological lower bound.

**Worked example.** How many profiles does the theory allow for discrete
spaces on the public vocabulary? Save the following as
`work/model-counting/discrete.py` and run `run_bounds_counter work/model-counting/discrete.py`.

```python
from topology_by_example.content import load_content
from topology_by_example.profile_dag import extract_theory_cnf

def main():
    c = load_content()
    assert not c.problems, c.problems[:3]
    t = extract_theory_cnf(c)
    S = tuple(sorted(c.counted_properties))
    A = ("discrete",)
    print(len(S), t.count_zfc(S, ambient=A))
    print(len(t.all_props), t.count_zfc(ambient=A))

if __name__ == "__main__":
    main()
```

At `cb51b679da` the first count is **9** on 273 counted properties. The second
is **24** on all 394, agreeing with the [clamp](#outside-a-named-study).
To ask about a different class change `A`. For an unrestricted global count use
`A = ()` and keep just the first print. The second can be vastly more expensive.
To compare both raw upper metrics on the public vocabulary also run
`t.count_all_conditional_union(S, ambient=A)` inside `main`.

### Estimate before doing the mathematics

[`tools/bounds_gain.py`](../tools/bounds_gain.py) measures hypothetical changes
on the counted properties. The examples include controls. At `cb51b679da` the
two separation laws and the value for the closed long ray are already known.
Substitute the proposed changes before spending time on a global recount.

```sh
run_bounds_counter tools/bounds_gain.py implication 'compact & t2 -> normal'
run_bounds_counter tools/bounds_gain.py implication --joint 't2 -> t1' 't1 -> t0'
run_bounds_counter tools/bounds_gain.py values closed-long-ray:finitely-generated-homology=true
run_bounds_counter tools/bounds_gain.py sum-rule rothberger:AND polish:AND
```

* `implication` reports an already implied clause, a named ZFC refuter or the
  change in the **average of the two raw upper logarithms**. Check additional
  witnesses and conditional counterexamples yourself. Remove refuted proposals
  before `--joint`, which counts the entire supplied list.
* `values` tries the supplied assignments together. Verify that the cells are
  genuinely unknown and compatible before trying them. `sum-rule` tries each
  proposed AND or OR **equivalence** separately. Both measure the ZFC sum
  calculation only. A transfer in one direction cannot justify an equivalence.
  To measure all downstream consequences rerun the same snapshot procedure
  before and after integrating the checked facts.
* A larger witnessed count from $L$ to $L'$ gains $\log_2(L'/L)$ bits on
  that side. The effective gain may be smaller if another lower bound dominates.
  More evidence can change a heuristic search path and the number it finds.
  Keep the winning projection and compare common inputs.

For triage, add `--with pycmsgen --with numpy` **before** `python` in the
function above. Use `tools/bounds_gain.py rank --samples 1500 --seed 1 --top 20`
for frequently sampled pairs absent from named ZFC witnesses and `free --samples
400 --seed 1` for signs that can flip with all other signs fixed. This last test
differs from allowing hidden properties to change. CMSGen draws on the full
theory can favour projections with many completions. A frequency $f$ gives an
estimated $-\log_2(1-f)$ upper-bit gain only for the distribution sampled and
a successful exclusion. It says nothing about the likelihood of a proof.
Use a held-out sample to evaluate a shortlist, report seed, sample size and
filters, and recount promising changes exactly. The [one per cent experiment](one-percent/README.md)
found witnesses for 255 of 258 promising exclusions, 214 in ZFC and 41 under
additional axioms. See also the
[triple ranking](triple-priorities/README.md) for overlap and sampling bias.

## Snapshots and credit

Read [the history](../data/bounds-history/snapshots.yaml) with its loader,
which gives access to the unrounded effective calculations. The last snapshot
measures its **own commit**. Check whether later or uncommitted changes affect
the inputs before presenting it as the current checkout.

```sh
uv run python - <<'PY'
from topology_by_example.scoring import DEFAULT_SNAPSHOTS_REL, load_bounds_history

s = load_bounds_history(DEFAULT_SNAPSHOTS_REL)[-1]
print(s.id, s.commit, "awaiting review", s.pending)
for name, b in (("all", s.all_props), ("main", s.main), ("scored", s.scoring_bounds)):
    if b is not None:
        print(name, b.n_props, b.backend)
        print("raw U", b.u_zfc, b.u_cons, "pending rows", b.pending_rows)
        print("effective U", b.u_zfc_eff, b.u_cons_eff)
        print("effective L", b.l_zfc_eff, b.l_cons_eff)
        print("gap in bits", b.remaining_bits, "ZFC only", b.remaining_bits_zfc)
PY
```

[`SnapshotMeasurement` and `ScopeBounds`](../src/topology_by_example/scoring.py)
are the reference for what goes into each number.

* `u_zfc` and `u_cons` are the raw counts. `u_*_reduced` incorporate reductions.
  Study effective values can use SCCs or the meta-count. The effective calculations
  apply floors at the corresponding lower bounds and caps as defined in `ScopeBounds`.
  They are measures of progress. Use raw counts for a mathematical upper bound.
* `l_*_named` can include distinguishable partial rows. The larger scopes compare
  eligible named, main-projection, family and finite-sum bounds. The main operator
  closure is capped. Study snapshots use their own witness closure, partial packing
  and DAG settings and omit `in_progress` studies. `tools/profile_dag.py global --closure`
  is a diagnostic with different reductions and closure settings. It does not
  reproduce a snapshot.
* The [site](../src/topology_by_example/site/templates/problems_bounds.html) shows
  the effective ZFC upper and lower figures but blends both sides for the gap.
  With **effective** values, the gap is
  $G=\max(0,\tfrac12\log_2(U_z/L_z)+\tfrac12\log_2(U_c/L_c))$.
  A halving on one upper side alone closes half a bit. The ZFC-only gap uses
  just $\log_2(U_z/L_z)$. A zero effective gap alone is no completeness proof.

For a concrete comparison of two recorded revisions run

```sh
uv run tools/scoring.py diff --base 2026-12-30-1326-a520aa4e7 --head 2026-12-30-1504-74cb5ac69 --json
```

This reports 0.005998 credited bits and 17 points. Rounding to 0.006 first
would give the wrong award. Only improvement below the record low on the
reviewed set earns points, at 3,000 per bit, rounded down once per interval.
A new coordinate or a change in counting method gets a comparison on the
old basis. `pending` property admissions differ from `pending_rows`.
Use `diff` on recorded IDs and the [award rules](../data/row-awards/README.md)
for credit, historical baselines and shared intervals. A snapshot by itself
awards no points.

For a fresh local measurement, use the function in [Large runs](#large-runs).

```sh
run_bounds_counter tools/scoring.py snapshot --id local-check --no-studies > work/model-counting/local.json
```

Omit `--no-studies` for a full run. `--no-closure` drops important lower bounds.
For distributed runs use `snapshot-part --list`, measure each listed part with
`snapshot-part --part NAME --out-dir DIR`, then `snapshot --id ID --parts DIR`
on exactly the same inputs, commit and preceding history. Keep output out of
the parts directory. Omit `--append` for analysis. Never rewrite history or
awards to try a scenario.

## Other counting problems

* **Full cubes.** A set of $k$ properties is a full ZFC projection if each of
  its $2^k$ patterns has an unconditional example. A smaller projected upper
  count rules it out. A full SAT projection passes a necessary test only.
  [`tools/full_cubes.py`](../tools/full_cubes.py) searches and replays constructions,
  [`tools/cube_bound.py`](../tools/cube_bound.py) bounds the dimension using
  forbidden patterns. Distinguish maximality of a given set from the maximum
  possible size. Check the [vocabulary of old checkpoints](full-cubes/frontier.md).
* **Inclusions $Y\subseteq X$.** [`tools/subspaces.py`](../tools/subspaces.py)
  has two property lists and signs on the image of **one map**. Use `--core-only`
  for the small classification, `--sums-only` for the marked construction and
  `--projected-upper` for the compatible products of marginal cells. The
  [bounds note](subspaces/bounds.md) explains the relaxations, disjointness and
  informal inputs. These research bounds are separate from ordinary scoring.
* **Universes.** Run `uv run python -m topology_by_example.universes count --level lean`
  for the rule counts, `coverage` for the exact properties, `matrix --summary` for
  the remaining signs by property and `matrix --full` for complete assignments
  witnessed together. The [universe tools](forcing/universe-properties.md) have
  their own vocabulary and evidence levels. `count` defaults to `paper`.
  A single joint model must give all requested signs. Choosing different forcing
  models for separate signs cannot do this.

## Verify and report

Before trusting a count, check the following.

* Compare a small projection to explicit enumeration. Check the truncation flag.
  Check $0\le U\le 2^{|S|}$, that disjoint visible branches sum to the parent,
  and that adding a clause cannot increase the count with the same projection.
  Retest after changing the vocabulary, clauses, contexts or witness pool.
* A complete verified witness must pass the theory under its own hypotheses.
  A partial witness must have some compatible extension. A contradiction,
  $L_{\rm ZFC}>U_{\rm ZFC}$ on matching inputs, or a lost known witness is a
  reason to stop and check signs, property order, empty-space conventions,
  conditions, hidden variables and stale inputs. Never silently discard it.
* If the raw upper count and a justified unconditional lower bound coincide
  on exactly the same projection and ambient, every surviving pattern occurs.
  For a constructive answer retain the map from patterns to recipes or a
  realisation theorem. For a partial query over an enumerated projection,
  compare the **sets** of surviving and witnessed restrictions. A partial
  pattern may already be witnessed while many of its extensions remain open.
* For a request to **prove or resolve**, supply a compiled Lean proof of the
  requested statement. An external count using checked inputs is still an
  external count. If the count itself is the theorem, the Lean proof must
  cover that claim too. Follow [AGENTS.md](../AGENTS.md), the
  [Lean rules](../docs/agents/lean.md) and [verification guide](../docs/verification.md).
  Check original inputs against compiled declarations with `catalogue`,
  replay changed studies with `study_replay` and follow the applicable checks.
  Never generate temporary Lean verifiers. Check the exact catalogue proposition
  and [solution rules](../data/open-problems/solutions/README.md) before claiming
  a resolution. A search gap alone is no reason to create an open problem.

A useful answer gives the **result and its scope first**, followed by the evidence
and what remains. Include the revision or snapshot, visible IDs or study and order,
ambient, axiom guards, status and witness pool. Provide the command or short
script, backend, limits, seed if sampled, and whether any result was truncated.
For a change give both endpoints, distinct additions or removals and remaining
targets. Name one checkable recipe or exclusion where possible. Say which steps
were checked in Lean and which were computed externally.

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
