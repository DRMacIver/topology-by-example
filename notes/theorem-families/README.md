# Searching for families of exclusions

[Next 24 families](families.csv) · [Original 1,000 triples](../triple-priorities/investigation.md)

Two implications remove **2.25284%** of the ZFC profiles left after the
first investigation. Almost all the gain comes from a four-property
question. No triple in the original thousand implies its four signs
under the first joint theory. Searching only for the next unresolved
triple would have missed it.

## What changed the bound

* [Well-filtered sequential T₁ spaces are k₃](../../content/theorems/sequential-well-filtered-t1-implies-k3-space.md).
  Start with a convergent sequence leaving a nonclosed set. Some cofinite
  part of its infinite range fails compactness by well-filteredness.
  Countability then gives an infinite discrete subset. Together with
  the limit this is a compact Hausdorff witness to nonclosedness.
* [Čech-complete k-Menger spaces have compact neighbourhoods](../../content/theorems/cech-complete-k-menger-implies-weakly-locally-compact.md).
  Apply the compact bound lemma to an outer base at a compact set.
  This resolves a special case of rank 873. It was found by following
  the proof, despite no sample hit for this exclusion in the final
  comparison.

The table gives **exact numbers of profiles removed**, by counting the
conjunction excluded by each theorem in the indicated 305-property CNF.
The regions are disjoint by SAT. The percentages use exact denominators
where available. Estimated percentages use the final 167,232 draws from
the original ZFC sampler, filtered to the indicated theory.

| Theory before these two results | Compact Hausdorff test | Čech completeness | Union removed | Fraction |
|---|---:|---:|---:|---:|
| Completed batch, d0357f1ee | 85,281,243,981,542,020 | 6,301,181,528,608 | 85,287,545,163,070,628 | 2.25284% |
| Batch with conditional clauses | 16,065,738,328,866,000 | 1,897,655,799,164 | 16,067,635,984,665,164 | 1.19117% |
| Batch plus #1160 | 76,782,100,679,596,676 | 5,733,899,082,240 | 76,787,834,578,678,916 | ≈2.11% |
| First joint scenario, 69 clauses | 73,153,298,319,556,196 | 5,724,666,766,176 | 73,159,022,986,322,372 | ≈2.10% |
| Updated joint scenario, 104 clauses | 65,329,093,108,685,588 | 3,382,336,636,210 | 65,332,475,445,321,798 | ≈2.28% |

On the [batch baseline](../triple-priorities/investigation.md#effect-against-main)
the exact ZFC count falls from 3,785,772,864,470,745,867 to
3,700,485,319,307,675,239. Requiring profiles to survive the conditional
clauses as well lowers the corresponding count from 1,348,900,386,023,146,598
to 1,332,832,750,038,481,434. No witness is credited with lowering either bound.

## What changed the research priorities

The first three proposed directions all yielded counterexamples or
candidate counterexamples. The four-property result in the compact
tests group accounted for over 99.99% of the measured ZFC gain. The
compact neighbourhood result accounted for the rest. We did not
track comparable research times separately for the 24 groups.

* The [cross fan](family-compact.md) is compactly coherent, even with
  KC square. It is [strategically k-Rothberger](../../content/spaces/cross-fan/strategically-k-rothberger.md)
  and [not hemicompact](../../content/spaces/cross-fan/hemicompact.md).
  The large projected gain from compact coherence plus k-Menger implying
  hemicompactness is therefore unavailable. The same space is
  [strongly paracompact](../../content/spaces/cross-fan/strongly-paracompact.md)
  and fails full T₄, resolving rank 687 (TBE-OP-11427). The binary
  branch pair, Golomb fan and thick sequential fan fail the selection
  hypothesis by the arguments in the note.
* [Descending circles with cofinite fibres](../../content/spaces/cofinite-descending-circles/index.md)
  give a T₁ witness for both local homotopy questions, ranks 376
  and 401 (TBE-OP-11338 and TBE-OP-11344). These two resolutions and
  the cross fan resolution have Lean proofs.
* The [fan with cofinite rows](family-covers.md) gives an **informal**
  witness for ranks 61 and 79. Finite choices can exploit compactness
  of a product of finite parameter spaces. Single choices can be made
  to miss a column by a summable bound. Splitting the apex gives the
  symmetrizable examples for 206 and 570. The construction fails
  countable paracompactness, leaving 873 open. A separate example
  over Baire space addresses 192, 524 and 783.
* The [shrinking chain of pinched discs](family-paths.md) also addresses
  883. [Higher-dimensional variants and other counterexamples](other-witnesses.md)
  screen further candidates including the apparent gains from replacing
  local by weak local hypotheses. These remain informal.

### Next arguments to try

The largest individual remaining question in the leading family is
whether compact coherence and k-Menger imply **σ-compactness**.
It accounts for 5,981 of the remaining 53,232 sampled profiles (11.24%).
Both fans above are countable unions of compact rows and the exceptional
compact set. They cannot decide this weaker question. The
[strategic proof](../../content/theorems/k1-strategic-k-menger-sigma-compact.md)
uses moves chosen from a branching history. Look for a way to replace
those moves by a single sequence of covers, or build a space where the
distinction matters. The example over Baire space warns that the ordinary
Menger game is insufficient.

For compact tests, the nearby question whether a semiregular pseudoradial
k₁-space is k₂ covers 5.13%. In the direction just proved, replacing
sequential by k₂ leaves another 1.60%. The extraction of a discrete
subset used countability twice. An uncountable compact test domain
does not supply a countable range converging to the required limit.

For single choices, rank 873 alone accounts for 2.52%. Concentrate on
that question before trying the full game conclusions in the CSV.
The [strategic implication](../../content/theorems/countably-paracompact-strategic-k-menger-strategic-k-rothberger.md)
already handles the case where the finite choices can respond to
history. Test a counterexample against the matching obstruction in the
fan note before investing in a strategy.

## Joint theory and frontier check

The fork point is the completed investigation, including its own earlier
checkpoints. [The first overlay](preview.csv) records the unrestricted
implications in #1160, #1161, #1162, #1165, #1166, #1169 and #1171.
The 31 rows from #1160 include the overlap with the batch. Repeated
clauses have no extra effect. #1160 subsequently landed in 555552869.
[The update](update.csv) adds 35 rows from #1175, #1176, #1179, #1181
and #1183. These are frozen comparison inputs. No conditional hypotheses,
bounty payments or operator transfer rules were imported from pending
branches into the ZFC count.

The frontier crossjoin from #1153 on a scratch copy with the first
overlay found ten leads. #1159 already addresses 4521, 4844, 4944, 4946
and 8948. The dispersion bound from #1161 excludes 8772, 8884, 9628
and 11295 (rank 165). The Suslin line supplies the conditional witness
for 11335 (rank 353) recorded in the original ledger. The later SAT
overlay also excludes ranks 471 and 952 using strategic Rothberger
compression. None of these is credited to this follow-up.

## How to read the ranking

[The pools](pools.txt) specify allowed conclusions and hypotheses in
24 topics. The screen enumerates conjunctions of two to four hypotheses
and a negated conclusion. A tilde reverses a sign. Every proper subset
must occur in at least one screened profile, but the entire conjunction
must occur in no such profile, must have a sample hit and must remain
SAT-feasible. This favours minimal gaps. It can miss useful special
cases of unsolved questions.

For the first screen close 13,099 earlier space and recipe profiles,
203 additional possible profiles and the earlier witness triples under
the first joint theory. For example each of the 608 informal witnesses
contributes only signs forced by its three literals. The extra 163,486
conditional profiles are searched individually with their recorded
signs. None of these sources creates a theorem. Of 1,691 candidate
occurrences (1,673 distinct signed sets), 513 use three literals,
959 use four and 219 use five. The [new example profiles](candidates.txt)
flag 303 occurrences. This includes direct matches and consequences.
All are set aside for ranking, including informal ones.

Refilter the samples against the updated theory and the two proved
exclusions. Within each topic greedily choose up to three remaining
queries by uncovered sample count, breaking ties by the least support
for a proper subset. Then order whole groups by the further profiles
they remove beyond all preceding groups. Both choices use the first
32,768 original draws. The CSV measures each group's union and
additional contribution on the remaining draws. There were 72,795
survivors of the batch, 68,735 after #1160, 66,070 in the first joint
scenario and 54,475 in the update. The new proofs remove 1,243 of
the latter. The 69 selected targets comprise 31 triples, 31 four-sign
questions and seven five-sign questions. An empty row means the search yielded no further sampled
target in that pool. The earlier experiment also used these draws,
so the estimates are descriptive. The fractions would be attainable
only if every selected implication were proved. They are not estimates
of the probability that a conjecture is true.

## Reproduction

Use the [original preparation](../triple-priorities/README.md#reproduction)
at 5fac2c6ac to populate the ignored directory work/triples. Keep those
inputs and run the following from this checkout with d0357f1ee available
in Git. The first step reads its content using git archive. The middle
steps store scratch files under work/families. The report rewrites
families.csv. The optional final step replays the exact model counts.

~~~sh
uv run python notes/theorem-families/screen.py prepare
uv run python notes/theorem-families/screen.py evidence
uv run python notes/theorem-families/screen.py mine
uv run python notes/theorem-families/screen.py report
uv run --python 3.12 --with pyganak==2.10.1 python notes/theorem-families/screen.py exact
~~~

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
