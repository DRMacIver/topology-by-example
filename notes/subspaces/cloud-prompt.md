# Continue the Topology by Example subspace experiment

Please work in DRMacIver/topology-by-example under my direction (David R. MacIver). Start from branch `codex/subspace-experiment`, based on `bc1c08a364f3d55beca7e2b637ebbd1035ff1ab9`. If your checkout lacks the experiment, fetch that branch and work from it or bring its changes onto your working branch. If I attached an expanded copy of this prompt, it also contains the source files for offline recovery. Preserve newer work. Read `AGENTS.md`, `notes/ROADMAP.md` and the applicable repository guides. This is an unfinished checkpoint. Continue implementing and investigating, beyond a plan.

## My request

I'd like to try an experiment with building a new theory on top of this, with a similar lower and upper bounds calculation associated with it. For now we're not going to worry about how to integrate it into the site, I just want to see how well it works.

The theory is that of topological subspaces. That is, we've got some topological space X, and a subset Y of X with the subspace topology.

We then have the following sets of properties:

1. We inherit all of our existing topological properties, twice, one for whether they hold in X, one for whether they hold in Y (where we know a property is hereditary we need not repeat it).
2. Properties for what sort of subset of X Y is. Closed and open are the obvious ones. Not sure what else - e.g. "has compact closure" is probably a good one. Other suggestions?

To start with I'd like to try out building out the low-hanging fruit of the theory of this. Can you, say, build out the basic version of this, and try to find whether there are any hard to resolve pairs? (We don't have 100% of pairs resolved in the main theory, so don't worry about the inherited versions of those pairs).

Feel free to ask questions / discuss first.

Two further instructions from me during the first session:

- BTW something to bear in mind is that the query engine can likely resolve many of these pairs
- (Many of the properties you've described are not currently expressible in the query engine, but it would make sense to extend it so that they are)

## What's here

The first session chose to keep both bits even for hereditary P, adding X.P → Y.P. This preserves the meaningful case where only Y has P. Allow Y empty, Y = X, and X empty. Seven proposed relation bits are open, closed, dense, nowhere dense, locally closed (open in its closure), compact closure in X, and proper (Y ≠ X). No separation assumptions. These choices are provisional.

- `tools/subspaces.py` duplicates the unconditional canonical SAT theory with distinct private condition variables. It adds handwritten cross-space clauses, named inclusions, and generic constructions. It checks seed consistency and propagates partial facts. Its greedy lower bound keeps inclusions with conflicting known signs on at least one counted bit for every two kept rows. The small upper bound enumerates SAT models projected to 25 bits by blocking their projections. The full upper bound multiplies counts on disjoint 16-variable blocks using pair exclusions. It deliberately forgets higher-arity and cross-block constraints.
- `lean/TopologyByExample/Wip/SubspaceExperiment.lean` contains eight checked elementary lemmas. `notes/subspaces/README.md` gives the initial informal arguments. `tests/test_subspaces.py` contains three initial unit tests.
- The query engine itself is unchanged. Query runs and alternative counting experiments were scratch work. There are no changes to canonical content, scoring, awards or site files. Keep this experiment separate.
- **Treat all numerical results as exploratory.** Most new transfer rules and the inclusion templates still need proof or linkage to checked evidence. SAT consistency alone never proves an inclusion exists. The small exact count is exact for a Boolean relaxation only. Do not promote these figures as Lean-verified results. Audit the rules, sign conventions and witness provenance, and distinguish checked evidence, informal arguments, literature and pending items in the output. No regeneration of Lean verifiers.

## Reproduce the baseline

Use the pinned toolchain and repo setup. Never build Mathlib from source or update the pin. Use the repository cache instructions. From the root run

```sh
uv sync
mkdir -p work
uv run pytest -n 0 tests/test_subspaces.py
uv run python tools/subspaces.py --report work/subspaces.tsv
# Optional, also count the normally uncounted properties
uv run python tools/subspaces.py --all --report work/subspaces-all.tsv
(cd lean && lake build --wfail TopologyByExample.Wip.SubspaceExperiment)
```

The default run used 313 properties on each side internally, counting 273 per side plus seven relation bits. It used 3,539 unconditional named profiles and 13,906 inclusion rows before deduplication. Core lower and upper were **260 to 2,517**. Full lower was **9,702**, full upper about **2^269.31**. Only the default scope was run. Results can change with library content, ordering and solver propagation. Check the current program rather than hardcoding numbers.

| Signed pairs | Example | Excluded | Gap with equality SAT-compatible | Other gap |
|---|---:|---:|---:|---:|
| X property × Y property | 293194 | 4379 | 343 | 200 |
| X property × relation | 7612 | 32 | 0 | 0 |
| Y property × relation | 7639 | 5 | 0 | 0 |
| Relation × relation | 78 | 6 | 0 | 0 |

Each unordered pair has four sign choices. Same-side pairs are left out of the report. A `diagonal-gap` says only that adding Y = X still gives SAT. It might be solved by an ordinary space, or by a proper inclusion. A `gap` here requires a proper inclusion in the current theory. Neither category implies an open problem. Compare to the main theory's actual signed answers and isolate equivalent inherited questions, e.g. when heredity forces the same signs on one side.

## First priority for the next session

**Use and extend the existing query engine.** Reuse its compiled relations and proof-producing search. The first scratch run on all 543 missed XY assignments produced 275 unconditional yes responses, 94 unknown and 174 timeouts at a short 220 ms limit. Of the 275 yeses, 271 concerned diagonal-compatible gaps and four concerned the other 200. The displayed recipes agreed on both sides for 266 yeses. This is a preliminary search, not validated or integrated evidence. Reproduce it with the following script saved under work, redirecting stdout to a JSONL file. Allow longer retries and retain proof metadata. Timeouts depend on the machine.

```python
import csv
import json
from topology_by_example.query import QueryEngine

engine = QueryEngine.from_content()
with open("work/subspaces.tsv") as stream:
    for row in csv.DictReader(stream, delimiter="\t"):
        if row["group"] != "XY" or not row["status"].endswith("gap"):
            continue
        a = row["first"].replace("X.", "")
        b = row["second"].replace("Y.", "")
        query = f"exists(x,y,{a}(x) & {b}(y) & embeds(y,x))"
        try:
            result = engine.run(query, timeout_ms=220, sweep_axioms=False, max_witnesses=1)
        except Exception as exc:
            result = {"error": str(exc)}
        print(json.dumps([row["status"], query, result]), flush=True)
```

Inspect `src/topology_by_example/{query,query_kb,query_relations,pair_coverage}.py` and `rust/tbe-query-core/src/`. The compiled KB at this checkpoint has 44 embedding transfers, 14 operator embeddings, 8 universal embedding schemes and 3 concrete embeddings. Import applicable rules with guards, roles, signs, assumptions and provenance. Avoid duplicating rules by hand. For an embedding the source is Y and target is X. For example, queries found the closed extension of modified-fort containing modified-fort, and the uniform cone on modified-fort containing its base. Use verified recipes to add examples, rerun bounds and show the marginal improvement. Keep conditional evidence separate. Never merge information about different maps or combine incompatible assumptions.

The engine understands `embeds(closed open, y, x)`, `contains(dense, x, y)` and related infix syntax. Extend it to express the extra image qualifiers, including compact closure. Design a way to express failed properties of the **same** image. The negation of “there exists an open embedding” is much stronger than “there exists an embedding whose image is not open”. Separate atoms with the same source and target can refer to different maps. A singleton in the Sierpiński space has an open dense placement and a different closed nowhere dense placement. Test this explicitly.

Relevant Rust paths include `ast.rs` (EmbedQuals, entailment and labels), `parser.rs`, `relation.rs` (single-map graph and composition), `maps.rs` (MapShape, Field, Facts, Lean replay), `env.rs` (including negated reflexivity), `prover.rs` (identity, empty, structural, concrete, universal and derived embeddings), `kb.rs`, `proof.rs` and `search.rs`. Preserve backward compatibility with older serialized KBs. Do not let the identity automatically satisfy proper, nowhere dense or compact closure. An empty image need not be proper. Closed or open implies locally closed. Compact ambient implies compact closure, even without Hausdorffness. Compact closure need not survive an arbitrary further embedding. Check emitted proof statements actually include every requested qualifier. Follow repository verification rules and keep main theory independent of Wip and OpenProblems.

## Mathematical opportunities

- The two apparent gaps among relation bits fell to a countable dense subset of the Cantor set in ℝ. It is nowhere dense in ℝ and fails to be open in its closure. The current code uses a copy of the rationals.
- Check the schematic constructions carefully. The indiscrete double is a slice of Y × an indiscrete pair. For dense image with noncompact closure take the slice through the special point in Y × an infinite particular-point space, with Y nonempty. Generic cubes use evaluation embeddings. Replace anonymous examples with canonical spaces where possible, especially `free-ultrafilter-in-cantor-space` in `cantor-set` and `single-ultrafilter` in `stone-cech-naturals`.
- Try deleting the column limits from `arens-space` while retaining the apex, giving `arens-fort-space`. Try deleting the corner of `fort-plank`, an Eberlein compactum. Inspect `lean/TopologyByExample/Spaces/FortPlank.lean` for the existing non-realcompactness argument. The two remaining edges are disjoint closed sets, one countable, that cannot have disjoint open neighbourhoods. For each point of the countable edge a neighbourhood misses only finitely many entries in its row. Pick a column outside the union of those exceptions. This should close many normality-related gaps.
- A promising difficult cluster concerns Stonean, Corson compact, Eberlein compact or proximal X and covering properties or Dowker Y. Another concerns biconnected X or X with a dispersion point and homotopy of Y. Check definitions and literature before calling anything hard. A Stonean compactum containing a Dowker subspace already has a literature answer. See Dow and van Mill, [An extremally disconnected Dowker space](https://staff.fnwi.uva.nl/j.vanmill/papers/papers1982/ED.pdf), using the embedding theorem for P-spaces and Rudin's Dowker example. Recheck exact hypotheses. This was not added as verified evidence.
- For tighter full upper bounds, try the repository's projected model counters or count larger blocks of the complete binary incompatibility graph using component decomposition and memoization. A scratch run with greedy blocks of 160 gave about 213.33 bits, pending validation. The whole graph was slow. For a pivot sign, delete its variable and variables it forces, then count the induced residual graph. Justify this only with all binary consequences present and impossible singles handled. Compare with exhaustive small counts. Keep an exact small projection for comparison. Improve lower bounds via additional explicit recipes. Check reproducibility and give auditable evidence for particularly interesting answers.

## Finish

The initial targeted Lean build passed with warnings treated as errors and the three unit tests passed. The full Lean build and pytest were interrupted during the handoff. There is no completed full build, lint or suite result to rely on. Run appropriate Python, Rust, query and Lean checks on the finished work and follow repository instructions for commits and PRs. Do not merge. No site integration is requested. Please report what was implemented, the assumptions behind the bounds, the before/after counts with query evidence, and a short mathematical discussion of the most interesting genuinely mixed remaining pairs, distinguishing search failures from researched questions.

This handoff was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
