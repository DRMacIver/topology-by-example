# Literature result index

This is a research index of **unformalised source claims**, not a collection of
proved results. It helps locate a proof or construction when investigating a
combination of topological properties. Check the cited passage, its definitions
and its hypotheses before using an entry. Nothing here supplies premises to the
canonical deduction engine or changes a published result.

The vocabulary is the full pinned π-Base property catalogue, including properties
outside the current studies. Property IDs and names come from the attributed
[π-Base snapshot](../../data/sources/pi-base/NOTICE.md). Unmapped assumptions and
terminology remain explicit rather than being silently discarded.

Each entry records its source, article or section, precise locator, paraphrased
claim, signed property IDs, set-theoretic assumptions, additional hypotheses,
definition caveats, and whether the book proves, states or cites the result.
Existence claims, universal implications, forbidden combinations and historical
open questions are distinct. An old question is never asserted to remain open.
Independent checking of an index entry confirms the transcription/mapping only;
it does not constitute a formal proof.

The coverage ledger records what was scanned and where notation, missing text
or unclear conventions still need attention. A completed screening pass is not
a claim that every relevant theorem has been captured.

Local reference filenames, text extracts and page images stay under ignored
directories. Tracked entries use bibliographic source IDs and stable locators.
All summaries are in our own words.

The first screening pass is complete (2 December 2026): **2,828 entries**,
with signed mappings involving **184 distinct properties** from the 251-property
vocabulary. The remaining terminology is also searchable in the prose.

| Source | Units screened | Entries |
| --- | ---: | ---: |
| Encyclopedia of General Topology | 120 articles | 1,063 |
| Engelking, General Topology | 49 sections/table units | 582 |
| Handbook of Set-Theoretic Topology | 24 chapters | 831 |
| Willard, General Topology | 44 sections | 352 |

There are 614 existence profiles, 643 implications, 205 equivalences, 32 forbidden
combinations, 1,279 construction/transfer leads, 54 historical questions and one
qualified independence entry. Of these, 328 record additional set-theoretic
assumptions. The first source/mapping review covered 123 entries. A later
[study-directed hunt](REVIEW.md#follow-up-study-directed-theorem-hunt) screened
465 qualified theorem records and source-checked 247 of them, finding concrete
construction packages with sixteen prospective study patterns. These remain
unformalised; the review ledgers distinguish screening from source checking.
The coverage ledger does not claim exhaustive extraction.

## Look up a combination

From the repository root:

```sh
uv run tools/literature_index.py find \
  --query 'scattered,completely regular,~zero dimensional'
uv run tools/literature_index.py find --query 'normal,~countably paracompact'
uv run tools/literature_index.py find --text 'product' --source engelking
uv run tools/literature_index.py find --query 'P000003,~P000022' --format json
uv run tools/literature_index.py stats
uv run tools/literature_index.py coverage
uv run tools/literature_index.py check --complete
```

Names, aliases and IDs come from all **251 properties** in the pinned π-Base
snapshot, commit `3e5220e8b1f35e3e48556b3ed31d2871dbfcec48` (imported
2026-11-29). Prefix a negative property with `~` or `!`. Ambiguous names require
an exact ID. `--text` searches source wording in our paraphrases and metadata;
it is especially useful for constructions involving more than one space.
Use `--limit N` to see more leads.

A `witness-lead` records every requested literal, possibly after explicitly
labelled retrieval deductions from the pinned π-Base snapshot. `--direct`
disables those deductions. Each added literal retains the upstream theorem IDs
in JSON output; the stored book claim is never changed. An `obstruction-lead`
is a recorded forbidden conjunction or a single implication whose premises
are present and whose conclusion contradicts the query. Neither label asserts
that a result has been verified, and qualifications may still need checking.
Other matches are related claims or consequences, not answers to the full query.
The lookup does not chain textbook entries into proofs.
Entries flagged for unresolved source or OCR problems are always labelled
`uncertain-reference`, even when their literals match an apparent answer.
An implication with unmapped additional hypotheses is labelled `qualified-…`;
a wholly unmapped antecedent is never treated as an unconditional theorem.

Before a mathematical work parcel, search for the target combination and useful
operator names. Inspect the cited passage, including article-wide conventions,
and check the primary reference when the textbook only cites a result. Record
the index ID, exact locator, hypotheses and intended specialisation in the brief.
Then prove or import the result through the existing formalisation policy.
An empty search result supplies no evidence of impossibility or present-day
openness. Results historically labelled open may since have been resolved.

## Coverage and record conventions

The [coverage plan](coverage-plan.json) defines this first pass: all 120
Encyclopedia articles, 24 Handbook chapters, 44 Willard sections, and 49
Engelking sections/table units. References and indexes are navigation aids,
not separately claimed reading units. Other books and individual papers are
outside this first pass. Bibliographic editions and authors are recorded in the
[source catalogue](../../data/sources/index.yaml).

Each JSON file in `entries/` is one reader's parcel, with an explicit coverage
ledger. `read` and `screened` distinguish the depth of the pass; neither means
exhaustive extraction. Entries are not deduplicated across books: two sources
for the same result are useful corroborating leads and keep their conventions.
These files are curated research data; they are not imported source layers or
generated canonical property values.

The arrays `properties`, `requires` and `ensures` contain conjunctions of
signed IDs on one space. Existence uses `properties` as a witness profile;
nonexistence uses it as a forbidden conjunction. Implications use
`requires → ensures`; equivalences allow both directions. Extra mathematical
conditions and set-theoretic assumptions always qualify the statement.
Constructions involving several spaces keep their logic in prose and leave
these arrays empty. Partial mappings retain information that the binary
property vocabulary cannot express.

`evidence` records the reader's source access, including unresolved OCR;
`review` records the separate transcription/mapping check. Most entries remain
`unreviewed` after a sample review. `checked` does not mean Lean-proved.
Unresolved source disagreements are retained with `needs-review` and an
explanation, rather than repaired using a different source. See the
[review record](REVIEW.md) for the actual checks and their limits.

Fourteen readers and three separate review agents used gpt-6.2-sol with low
reasoning, as selected by the owner, with at most three workers active at once.
They share one vocabulary and cached text, work on disjoint portions of the
books, and run no Lean builds or project-wide tests. Integration uses schema,
coverage and property checks, source-disagreement triage, a smaller independent
source review and focused lookup tests. A citation index does not require
rebuilding unchanged formal mathematics.

The first study integration of these leads is recorded in
[automation batch 4](../study-automation/batch-4.md). Plausible spaces are also
registered in [the candidate database](../../staging/candidates.json), with
partial source claims and expected completions kept separate from verified facts.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
