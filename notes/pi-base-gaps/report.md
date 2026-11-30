# What do we have that π-Base lacks?

Snapshot analysed: `git archive HEAD` of this repository (published = the 126 rows of `content/`; staged = the 57 batch-3 rows of `staging/`, with `staging/theory/` loaded on top, as `remaining` does). The pinned π-Base snapshot is commit `3e5220e8b1f35e3e48556b3ed31d2871dbfcec48` of pi-base/data, dated 2026-11-28 (imported 2026-11-29): 251 properties, 227 spaces, 948 theorems, 2146 asserted traits. **π-Base may have changed since**; nothing here has been checked against the live site. Values of ours are those derived by `content.space_row` with status `lean`; π-Base values are asserted or deduced by its engine (`pibase.PiBase.deduce`). Scripts: `analyse.py`, `analyse2.py`, `sanity.py`, `mkreport.py` in this directory; machine-readable output `results.json`.

## Summary

- **A. Values π-Base lacks:** 53 cells (published 13 on 5 rows; staged 40 on 15 rows) where we have a Lean-status true/false and π-Base has no value, asserted or deduced. 37 of them are main properties, 16 secondary. Greedy **traits to add**: 34 traits (published 6, staged 28) over 20 π-Base spaces would let π-Base's own theorems deduce all 53.
- **B. Disagreements** (both have a value, they differ): 1 cell, a staged one (integer broom, completely normal), not yet pinned in `differences.yaml`. No published row disagrees with π-Base.
- **C. Implications π-Base lacks:** of 209 implication theorems of ours, 161 already cite a π-Base theorem and 17 mention a property with no π-Base id; the remaining 31 were tested. 24 already follow from π-Base's theorems (uncited by us); **7 do not** (one, `baire-nonempty-implies-second-category`, only fails at the empty space, a side-condition artefact). No non-empty π-Base space is a counterexample by π-Base's own values, so none is flagged as a definitional mismatch.
- **D. Rows with no π-Base cross-id:** 18 (all published, none staged). This shows only that we recorded no counterpart.
- **E. Properties with no π-Base cross-id:** 3 (all secondary; no main property lacks one).

## A. Values we have that π-Base lacks

*How computed.* For each row with at least one π-Base space in the snapshot, and each π-Base space of the row, and each of our properties (main or secondary) with a π-Base cross-id: our derived value (any `lean` status) is compared with `PiBase.deduce(space).values`; a cell counts when ours is true/false and π-Base has no entry (a property whose cross-id is negated, `~P…`, is compared negated). Rows with several π-Base spaces are counted per π-Base space (none of the 53 cells falls on a multi-space row). Traits to add: per π-Base space, a greedy choice among its missing values (assert the one that lets the engine deduce most of the other missing values, repeat), then pruned to an irredundant set; each result was re-checked to deduce every missing value with no contradiction.

### By property

| our property | π-Base property | main? | published | staged | total |
|---|---|---|---|---|---|
| baire | P000064 Baire | no | 1 | 9 | 10 |
| second-category | P000056 Meager (our property is the negation of this π-Base one) | yes | 1 | 8 | 9 |
| countably-paracompact | P000032 Countably paracompact | yes | 2 | 1 | 3 |
| sequentially-compact | P000020 Sequentially compact | yes | 2 | 1 | 3 |
| pseudocompact | P000022 Pseudocompact | yes | 0 | 3 | 3 |
| semiregular | P000010 Semiregular | yes | 0 | 3 | 3 |
| locally-connected | P000041 Locally connected | yes | 1 | 1 | 2 |
| weakly-locally-compact | P000023 Weakly locally compact | yes | 1 | 1 | 2 |
| countable-chain-condition | P000029 Countable chain condition | yes | 0 | 2 | 2 |
| sigma-compact | P000017 $\sigma$-compact | yes | 0 | 2 | 2 |
| has-isolated-point | P000139 Has an isolated point | no | 0 | 2 | 2 |
| countably-compact | P000019 Countably compact | yes | 1 | 0 | 1 |
| locally-path-connected | P000042 Locally path connected | yes | 1 | 0 | 1 |
| totally-path-disconnected | P000046 Totally path disconnected | yes | 1 | 0 | 1 |
| locally-compact | P000130 Locally compact | no | 1 | 0 | 1 |
| locally-relatively-compact | P000024 Locally relatively compact | yes | 1 | 0 | 1 |
| first-countable | P000028 First countable | yes | 0 | 1 | 1 |
| frechet-urysohn | P000080 Fréchet Urysohn | no | 0 | 1 | 1 |
| second-countable | P000027 Second countable | yes | 0 | 1 | 1 |
| sequential | P000079 Sequential | no | 0 | 1 | 1 |
| scattered | P000051 Scattered | yes | 0 | 1 | 1 |
| completely-metrizable | P000055 Completely metrizable | yes | 0 | 1 | 1 |
| hereditarily-lindelof | P000131 Hereditarily Lindelöf | no | 0 | 1 | 1 |

The single biggest block is `baire` (10 cells, secondary property) and `second-category` (9; π-Base's property is Meager, so the value listed is its negation).

### By space

Format: π-Base space (our row): π-Base property = the value π-Base would have (our value in brackets where the property is negated).

#### Published rows

- S000076 Sorgenfrey plane (`sorgenfrey-plane`): P000023 Weakly locally compact = false; P000024 Locally relatively compact = false; P000056 Meager = false (ours: second-category = true); P000064 Baire = true [secondary]; P000130 Locally compact = false [secondary]
- S000077 Product of Michael line and irrational numbers (`michael-line-times-irrationals`): P000032 Countably paracompact = false
- S000078 Tychonoff plank (`tychonoff-plank`): P000020 Sequentially compact = true
- S000217 Left ray topology on $\omega_1$ (`left-ray-omega-one`): P000019 Countably compact = true; P000020 Sequentially compact = true; P000032 Countably paracompact = true
- S000227 Product $\mathbb{R}\times\omega$ (`real-line-times-naturals`): P000041 Locally connected = true; P000042 Locally path connected = true; P000046 Totally path disconnected = false

#### Staged, not yet published

- S000040 Altered long ray (`altered-long-ray`): P000010 Semiregular = false; P000064 Baire = true [secondary]
- S000055 Countable complement extension topology on the real numbers (`countable-complement-extension`): P000022 Pseudocompact = false; P000029 Countable chain condition = true; P000041 Locally connected = false; P000056 Meager = false (ours: second-category = true); P000064 Baire = true [secondary]
- S000059 Indiscrete irrational extension of $\mathbb R$ (`indiscrete-irrational-extension`): P000056 Meager = false (ours: second-category = true); P000064 Baire = true [secondary]
- S000070 Half-disc topology (`half-disc`): P000056 Meager = false (ours: second-category = true); P000064 Baire = true [secondary]
- S000081 Alexandroff plank (`alexandroff-plank`): P000022 Pseudocompact = true; P000032 Countably paracompact = false; P000064 Baire = true [secondary]
- S000087 Deleted Dieudonné plank (`deleted-dieudonne-plank`): P000029 Countable chain condition = false
- S000094 Strong parallel line topology (`strong-parallel-line`): P000022 Pseudocompact = true; P000056 Meager = false (ours: second-category = true); P000064 Baire = true [secondary]; P000131 Hereditarily Lindelöf = true [secondary]; P000139 Has an isolated point = false [secondary]
- S000118 Integer broom (`integer-broom`): P000010 Semiregular = false; P000027 Second countable = true; P000028 First countable = true; P000079 Sequential = true [secondary]; P000080 Fréchet Urysohn = true [secondary]
- S000125 Knaster-Kuratowski fan (`knaster-kuratowski-fan`): P000056 Meager = false (ours: second-category = true); P000064 Baire = true [secondary]
- S000126 Punctured Knaster-Kuratowski fan (`punctured-knaster-kuratowski-fan`): P000017 $\sigma$-compact = false; P000055 Completely metrizable = false; P000056 Meager = false (ours: second-category = true); P000064 Baire = true [secondary]
- S000175 Radial plane (`radial-plane`): P000056 Meager = false (ours: second-category = true); P000064 Baire = true [secondary]
- S000191 Dieudonné plank (`dieudonne-plank`): P000017 $\sigma$-compact = false
- S000195 Join of cofinite and left-ray topologies on $\omega_1$ (`cofinite-left-ray-omega-one`): P000010 Semiregular = false; P000023 Weakly locally compact = true
- S000196 Long circle (`long-circle`): P000020 Sequentially compact = true
- S000216 Katětov's non-normal subspace of $\beta\mathbb{N}$ (`katetov-subspace`): P000051 Scattered = true; P000056 Meager = false (ours: second-category = true); P000139 Has an isolated point = true [secondary]

### Traits to add (greedy)

Each line: π-Base space; number of missing values; traits to assert in π-Base (the others then follow from π-Base's theorems).

- [published] S000076 Sorgenfrey plane (`sorgenfrey-plane`): 5 missing; add Weakly locally compact (P000023) = false, Baire (P000064) = true
- [published] S000077 Product of Michael line and irrational numbers (`michael-line-times-irrationals`): 1 missing; add Countably paracompact (P000032) = false
- [published] S000078 Tychonoff plank (`tychonoff-plank`): 1 missing; add Sequentially compact (P000020) = true
- [published] S000217 Left ray topology on $\omega_1$ (`left-ray-omega-one`): 3 missing; add Countably compact (P000019) = true
- [published] S000227 Product $\mathbb{R}\times\omega$ (`real-line-times-naturals`): 3 missing; add Locally path connected (P000042) = true
- [staged] S000040 Altered long ray (`altered-long-ray`): 2 missing; add Semiregular (P000010) = false, Baire (P000064) = true
- [staged] S000055 Countable complement extension topology on the real numbers (`countable-complement-extension`): 5 missing; add Baire (P000064) = true, Pseudocompact (P000022) = false, Countable chain condition (P000029) = true, Locally connected (P000041) = false
- [staged] S000059 Indiscrete irrational extension of $\mathbb R$ (`indiscrete-irrational-extension`): 2 missing; add Baire (P000064) = true
- [staged] S000070 Half-disc topology (`half-disc`): 2 missing; add Baire (P000064) = true
- [staged] S000081 Alexandroff plank (`alexandroff-plank`): 3 missing; add Pseudocompact (P000022) = true, Countably paracompact (P000032) = false, Baire (P000064) = true
- [staged] S000087 Deleted Dieudonné plank (`deleted-dieudonne-plank`): 1 missing; add Countable chain condition (P000029) = false
- [staged] S000094 Strong parallel line topology (`strong-parallel-line`): 5 missing; add Baire (P000064) = true, Pseudocompact (P000022) = true, Hereditarily Lindelöf (P000131) = true, Has an isolated point (P000139) = false
- [staged] S000118 Integer broom (`integer-broom`): 5 missing; add Second countable (P000027) = true, Semiregular (P000010) = false
- [staged] S000125 Knaster-Kuratowski fan (`knaster-kuratowski-fan`): 2 missing; add Baire (P000064) = true
- [staged] S000126 Punctured Knaster-Kuratowski fan (`punctured-knaster-kuratowski-fan`): 4 missing; add Baire (P000064) = true, $\sigma$-compact (P000017) = false, Completely metrizable (P000055) = false
- [staged] S000175 Radial plane (`radial-plane`): 2 missing; add Baire (P000064) = true
- [staged] S000191 Dieudonné plank (`dieudonne-plank`): 1 missing; add $\sigma$-compact (P000017) = false
- [staged] S000195 Join of cofinite and left-ray topologies on $\omega_1$ (`cofinite-left-ray-omega-one`): 2 missing; add Semiregular (P000010) = false, Weakly locally compact (P000023) = true
- [staged] S000196 Long circle (`long-circle`): 1 missing; add Sequentially compact (P000020) = true
- [staged] S000216 Katětov's non-normal subspace of $\beta\mathbb{N}$ (`katetov-subspace`): 3 missing; add Scattered (P000051) = true

Totals: 53 missing cells; 34 traits to add on 20 π-Base spaces (6 published rows' spaces, 28 staged).

### Hand check of three cells

Checked against `data/sources/pi-base/traits.yaml` read directly with PyYAML (independent of the loader) and the deduction engine (`sanity.py`): (1) S000076 Sorgenfrey plane, P000064 Baire: no trait row, 15 asserted traits, 239 values deduced, none for P000064; (2) S000118 Integer broom, P000028 First countable: no trait row, 9 asserted, 223 deduced, none for P000028; (3) S000217 Left ray topology on ω₁, P000019 Countably compact: no trait row, 6 asserted, 240 deduced, none for P000019. In all three the deduction is consistent.

Also, for context only (not a gap in π-Base): on rows with a π-Base space, π-Base has a value for a property of ours in 473 further cells where our derived row has none; all are secondary properties we have not recorded for the row (379 published, 94 staged), plus 0 main cells. They are in `results.json` under `X`.

## B. Values where π-Base disagrees with us

*How computed.* Same comparison as A, cells where π-Base has a value (asserted or deduced) that differs from ours.

- [staged] S000118 Integer broom (`integer-broom`), P000014 Completely normal: π-Base says true (asserted), we say false (`completely-normal`). **Not pinned** in `data/crosswalks/content--sources/differences.yaml` (that file pins only published rows); needs a note or a correction before the row is published.

No published row has a π-Base disagreement, so `differences.yaml` has no π-Base cell entries to quote; its 11 cell entries concern the book, and its other entries concern slices and citations.

## C. Implications of ours π-Base lacks

*How computed.* Our theorems of kind `implication` with no `cross_ids.pi-base`. Each is translated through the properties' π-Base cross-ids (negated ids flipped) to the forbidden conjunction (hypotheses and negated conclusion). `PiBase.refute` (propagation) says whether π-Base's theorems rule it out; for completeness I also ran a SAT check (pysat, π-Base's 948 theorems as clauses over 251 variables) with the conjunction as assumptions: for all 31 tests the two agree. For those not refuted, every π-Base space whose values (asserted or deduced) satisfy the whole forbidden conjunction is listed (this would be a definitional mismatch or an error).

### Not following from π-Base's theorems

- `baire-nonempty-implies-second-category`: baire => second-category. In π-Base terms the forbidden combination is Meager (P000056) & Baire (P000064). Side condition: nonempty (the theorem holds only for nonempty spaces). Counterexamples by π-Base's values: S000163 The Empty Space (the empty space, excluded by the side condition).
- `connected-zero-dimensional-implies-indiscrete`: connected & zero-dimensional => indiscrete. In π-Base terms the forbidden combination is not Indiscrete (P000129) & Zero dimensional (P000050) & Connected (P000036). No π-Base space is a counterexample.
- `countably-compact-perfectly-normal-implies-first-countable`: countably-compact & perfectly-normal => first-countable. In π-Base terms the forbidden combination is Countably compact (P000019) & Perfectly normal (P000015) & not First countable (P000028). No π-Base space is a counterexample.
- `countably-compact-regular-implies-baire`: countably-compact & regular => baire. In π-Base terms the forbidden combination is Countably compact (P000019) & Regular (P000011) & not Baire (P000064). No π-Base space is a counterexample.
- `hyperconnected-isolated-point-implies-locally-path-connected`: hyperconnected & has-isolated-point => locally-path-connected. In π-Base terms the forbidden combination is Has an isolated point (P000139) & not Locally path connected (P000042) & Hyperconnected (P000039). No π-Base space is a counterexample.
- `locally-connected-zero-dimensional-implies-locally-path-connected`: locally-connected & zero-dimensional => locally-path-connected. In π-Base terms the forbidden combination is not Locally path connected (P000042) & Zero dimensional (P000050) & Locally connected (P000041). No π-Base space is a counterexample.
- `strongly-connected-completely-regular-implies-indiscrete`: strongly-connected & completely-regular => indiscrete. In π-Base terms the forbidden combination is Strongly connected (P000060) & not Indiscrete (P000129) & Completely regular (P000012). No π-Base space is a counterexample.

Caution: π-Base's definitions may bundle separation axioms or nonemptiness differently from ours, and the cross-ids map by concept, so each of these needs checking against π-Base's definition before being called a missing theorem.

### Already follow from π-Base's theorems (uncited by us)

24 implications: `countable-completely-regular-implies-zero-dimensional`, `countable-implies-lindelof`, `countable-implies-separable`, `countable-implies-sigma-compact`, `discrete-compact-implies-finite`, `discrete-countable-extent-implies-countable`, `discrete-implies-metrizable`, `discrete-implies-weakly-locally-compact`, `finite-implies-compact`, `finite-implies-second-countable`, `hereditarily-lindelof-implies-countable-chain-condition`, `indiscrete-connected`, `indiscrete-implies-path-connected`, `indiscrete-implies-zero-dimensional`, `indiscrete-perfectly-normal`, `linearly-orderable-implies-completely-normal`, `linearly-orderable-implies-t2`, `open-sets-meet-locally-connected`, `regular-weakly-locally-compact-implies-completely-regular`, `second-countable-implies-hereditarily-lindelof`, `t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional`, `totally-separated-implies-urysohn`, `weakly-locally-compact-perfectly-normal-implies-first-countable`, `zero-dimensional-implies-completely-regular`.

### Not tested (a property of the theorem has no π-Base id)

17 implications: `baire-not-second-category-implies-subsingleton` (no id: subsingleton), `compact-linearly-orderable-implies-complete-linearly-orderable` (no id: complete-linearly-orderable), `complete-linearly-orderable-implies-compact` (no id: complete-linearly-orderable), `complete-linearly-orderable-implies-linearly-orderable` (no id: complete-linearly-orderable), `connected-totally-disconnected-implies-subsingleton` (no id: subsingleton), `discrete-connected-implies-subsingleton` (no id: subsingleton), `discrete-indiscrete-implies-subsingleton` (no id: subsingleton), `hyperconnected-t2-implies-subsingleton` (no id: subsingleton), `indiscrete-t0-implies-subsingleton` (no id: subsingleton), `omega-bounded-implies-countably-compact` (no id: omega-bounded), `scattered-no-isolated-point-implies-subsingleton` (no id: subsingleton), `separable-omega-bounded-implies-compact` (no id: omega-bounded), `strongly-connected-functionally-hausdorff-implies-subsingleton` (no id: subsingleton), `subsingleton-implies-discrete` (no id: subsingleton), `subsingleton-implies-finite` (no id: subsingleton), `subsingleton-implies-indiscrete` (no id: subsingleton), `totally-path-disconnected-path-connected-implies-subsingleton` (no id: subsingleton).

All 209 implications are published theorems; none comes from the staged theory without a π-Base citation.

## D. Rows with no π-Base cross-id

*How computed.* Rows (published or staged, family members included) whose `cross_ids.pi-base` is empty or names no space in the snapshot. This shows only that **we recorded no counterpart**; π-Base may well contain these spaces under a different description, and we have not searched it beyond what the notes record.

- `comb-space`: Comb space
- `cone-lexicographic-square`: Cone over the lexicographic square
- `franklin-rajagopalan-initial`: Initial part of the Franklin–Rajagopalan space
- `franklin-rajagopalan-initial-plus-naturals`: Sum of the initial part of the Franklin–Rajagopalan space and the countably infinite discrete space (construction: `sum(franklin-rajagopalan-initial, discrete-naturals)`)
- `franklin-rajagopalan-plank`: Product of the Franklin–Rajagopalan space with its one-point compactification
- `franklin-rajagopalan-plus-compactification`: Sum of the Franklin–Rajagopalan space and the one-point compactification of the rational sequence topology (construction: `sum(franklin-rajagopalan-space, rational-sequence-compactification)`)
- `franklin-rajagopalan-point`: Franklin–Rajagopalan space with a point at infinity
- `franklin-rajagopalan-power`: Countable power of the Franklin–Rajagopalan space (construction: `countable-power(franklin-rajagopalan-space)`)
- `franklin-rajagopalan-power-plus-compactification`: Sum of the countable power of the Franklin–Rajagopalan space and the one-point compactification of the rational sequence topology (construction: `sum(franklin-rajagopalan-power, rational-sequence-compactification)`)
- `franklin-rajagopalan-space`: Franklin–Rajagopalan space
- `mysior-space`: Mysior's space
- `non-urysohn-space`: A countable Hausdorff space that is not Urysohn
- `omega-one-closed-extension`: Closed extension of the first uncountable ordinal (construction: `closed-extension(omega-one)`)
- `omega-one-power`: Countable power of the first uncountable ordinal (construction: `countable-power(omega-one)`)
- `omega-one-power-closed-extension`: Closed extension of the countable power of the first uncountable ordinal (construction: `closed-extension(omega-one-power)`)
- `rational-sequence-compactification`: One-point compactification of the rational sequence topology (construction: `one-point-compactification(rational-sequence-topology)`)
- `two-limit-sequence`: Convergent sequence with two limits
- `vaughan-space`: Vaughan's space

Explicit statements in the repository that a row has no π-Base counterpart: the notes for the comb space (`notes/connectedness-study/parcels/comb.md`) say π-Base has "no entry found by a search for 'comb'" (a search of the title only; I did not repeat it beyond scanning π-Base names and aliases for the keywords of these rows, which found no space named for the comb, Vaughan, Franklin–Rajagopalan or the cone over the lexicographic square). The grid-completion plan (`notes/grid-completion/spaces.csv`) notes that π-Base's S000215 "Mysior plane" is "not our Mysior's space (different paper)". Nothing else was found. π-Base does have names suggesting relatives of some rows (the rational sequence topology S000057, the left ray topology S000217, ordinal spaces), but a relative is not the same space; I did not compare them.

## E. Properties with no π-Base cross-id

*How computed.* Properties of `content/` (main and secondary, staged theory included) whose `cross_ids.pi-base` is absent.

Main: none.

Secondary: `complete-linearly-orderable` (Completely linearly orderable); `omega-bounded` (ω-bounded); `subsingleton` (At most one point). I did not search π-Base for equivalents.

## Limits

- Deduction in π-Base and `refute` are propagation-based like upstream's engine; the SAT cross-check in C agrees on all 31 implications.
- The snapshot is of 2026-11-28; upstream may have added traits or theorems since.
- Bundling differences (e.g. what π-Base's Baire, regular or countably paracompact assume) are handled only by the properties' cross-ids as recorded by the crosswalk; a mismatch there would show up as a B or C item.
- Only the staged rows' status at the time of the archive is reflected; another agent is moving files into `content/`.
