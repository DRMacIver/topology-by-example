# Replaying the Artinian search

We ask for a space with each of 312 prescribed truth values, one of
which is the Artinian property. A candidate is a complete Boolean
assignment that passes the stated necessary conditions. Existence
requires a witness.

## Reproduction

From a built checkout run

```sh
uv run python notes/artinian/replay.py --proofs --export work/artinian-witnesses.txt
```

The optional argument `--table PATH` compares every finite word with
the Lean export described below. The export of witnesses has one line
per distinct complete assignment. The first field is a hexadecimal
integer whose bit $i$, counting from zero at the right, is the truth
value of the $i$th property in lexicographic order of identifiers. The
second field gives the hypothesis, with `zfc` for no hypothesis. The
third gives the witness. In a construction, a name of the form
`finite-w` means the model for the unsigned decimal word $w$ in the
finite catalogue. A refinement `rule(w,v,c,s)` gives the input word,
output word and the bits for existence of a cut point and for all
point stabilizers being nontrivial.

See [the verification guide](../../docs/verification.md) for the
checks of the input laws and individual spaces. The replay uses the
compiled library for the additional finite refinements when passed
`--proofs`. As with the other searches, the combinatorial calculations
run outside Lean.

## Frozen search

The starting commit is `37b6da041b75f9dd77461b9b5ca03848955ac97c`.
[The formula](baseline.cnf) is the restriction of its unconditional
`extract_theory_cnf` to Artinian spaces. Each line is a disjunction.
A leading `~` negates a literal. There are no auxiliary variables.
To compact the formula we discarded implied clauses, substituted the
forced signs, retained those signs as units, then discarded redundant
clauses again. This does not require trusting the simplifier. Running
the replay with `--at-start` against the original checkout checks both
implications by SAT. Keep the script and its data together and run
them with the package and content of the original checkout for that
test. On the working version the replay checks that every surviving
assignment satisfies every frozen clause.

The frozen count is 146,618,411, including 30,857 finite assignments.
Both the original and surviving counts are checked by a separate
recursive counter using unit propagation and splitting on a frequent
variable. It multiplies by two for each unassigned variable that
disappears from the residual formula. The native counter and the
recursive one agree.

[The original named witnesses](prior.txt) give 19 distinct profiles
after closing their proved signs under the original clauses. Of these,
17 are already complete before the SAT closure. The original finite
table gives 505 uniquely determined extensions, six overlapping the
named witnesses. Thus 518 can be identified already from these two
collections. We retain the entire frozen search in the comparison so
no candidate is lost through a convention about which constructions
were previously known.

## Finite inputs

The proof of the finite lower bound used here is the archived theorem
`TopologyByExample.FinitePoset.Compact.ncard_realisedRows` at
`185ece15fa744afd86085edbaf79ac066016f018`. The optional table in the
current checkout has stale imports after library consolidation.
For reproduction use the indicated revision in a separate directory,
with the same pinned toolchain and Mathlib cache, following the
[finite catalogue instructions](../../docs/finite-t0-catalogue.md).
From its Lean directory the commands are

```sh
lake exe cache get
lake build --wfail TopologyByExample.Wip.FiniteT0Compact
lake env lean --run ../tools/export_finite_t0_catalogue.lean --profiles > /tmp/artinian-table.jsonl
```

The table was rebuilt at that revision. The definitions of
`Property.holds`, `coordinate`, `realisedRows` and `wordRow32`
agree with the definitions in the consolidated finite modules.
The [current dictionary](../../src/topology_by_example/finite_profiles.py)
also checks each coordinate against the corresponding property and
each upper-bound clause against the compiled finite-space theory.
The size-one test means subsingleton and nonempty.

For each of the 2,260 distinct realised words, all its Boolean
completions on the 312 properties are collected. The projection has
exactly 2,260 distinct words and was compared with the exported list.
Only signs common to every completion may be used on an arbitrary
representative of a given word. Even an incomplete profile therefore
gives a legitimate input to a construction.

[The finite refinements](finite.py) propose new words from attached
leaves. Their exact conclusions are checked by the fixed catalogue
verifier against the
[construction theorems](../../lean/TopologyByExample/Slices/FiniteT0/ArtinianFiniteUnitExtensions.lean).
Each check has the realisation of the particular input word as its
hypothesis. That word must occur in the verified finite table. The
same intersection of all completions is then taken with the two new
signs prescribed.

## Constructions and hypotheses

The replay applies unconditional transfer rules to the known signs
of witnesses, allowing intermediate partial profiles. It deduplicates
complete results by all 312 signs. It also tries completing a profile
separately under CH and its negation. If both branches supply witnesses
for the **same** assignment, a proof by cases gives unconditional
existence. Otherwise the replay checks the exclusion on the opposite
side before classifying an assignment as decided by CH. The relative
consistency citations for both sides are in the
[CH record](../../content/axioms/ch.md).

An assignment excluded in some axiom context alone has no such
classification. The intersection of all sets of candidates surviving
individual contexts is a separate count. In particular it does not
assume all the hypotheses simultaneously.

---

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
