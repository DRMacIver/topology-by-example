# Lipham spaces under V = L: first pass (December 2026)

The aim, set by the owner on 2026-12-18, is the groundwork for a complete theory of **Lipham spaces**
under V = L. A Lipham space is a nondegenerate T1 biconnected space without a dispersion point (the
ambient of the `lipham-spaces` slice). "Under V = L" means using only those consequences of V = L
that are formalised in the library: ◇, ◇ for stationary systems, GCH, Vidnyánszky's coanalytic
induction, and what follows from them (CH and so on). ZFC proofs are preferred. Everything listed
under Results is proved in Lean. The monograph was not a goal of this pass.

This note records what the pass established, what it left open, the methods and tools that
worked, and the lessons. The informal mathematics behind the open questions is in the notebooks
under [`obstructions/`](obstructions/).

## Scope

The SAT theory has 199 *free* properties over the ambient: properties outside the ambient where
neither value is refuted. Five were excluded by the owner:

* `below-measurable`, which only matters when it brings in large cardinals (working in V = L
  with no large cardinals is acceptable if ever needed);
* `p-space`, `locally-orderable` and `countable-endomorphisms`, after a first attempt at each
  (notes in [`obstructions/excluded-properties.md`](obstructions/excluded-properties.md));
* `uniquely-homogeneous` was attempted; the ZFC question became TBE-OP-11259 (below), since
  answered positively in ZFC.

## Results

### Single properties

At the start, 24 unit literals (a property with a value) were neither witnessed nor refuted. The
pass settled 20 of them (commit `4ecc64c53`). The four that remain open are the excluded ones and
`uniquely-homogeneous` = true. The survey runs over 427 witnesses: content spaces, plus the
ultrafilter attachment of each content space, all evaluated under the closure of the V = L
axioms above.

New ZFC theorems:

* a biconnected Toronto space is finite;
* a connected P-space is σ-connected;
* α_k and countable dimensionality descend from uniform ultrafilter attachments;
* punctured-fan caps are not cozero complemented;
* the free ultrafilter topology has no compact-open homeomorphism group;
* the ultrafilter cube extension is prespectral;
* Miller's biconnected set has dimension at most one;
* general lemmas on strong rigidity, and the σ-connectedness key lemma for the bucket-handle
  carrier.

New spaces under CH:

* the **rigid Baire Miller set**, now strongly rigid: every continuous self-map is constant or the
  identity, so it has no H-space structure;
* a **σ-connected Miller set**.

The asymmetric Baire Miller set pages were rewritten in full (commit `9e6909a0f`): a
self-contained definition and complete proofs in place of sketches.

### Profiles

Four Lipham witnesses were each ranked by how many open pairs their unknown cells would close.
They are the sequential bridge tree, partial binary rows, the ultrafilter cube extension and the
uniform fan attachment. Forty-one further values were settled in ZFC (commit `6eac5277d`); 27
stored values that had become derivable were removed. Among the new values:

* none of the four is uniquely homogeneous;
* the cube extension is σ-connected and pseudocompact;
* partial binary rows is Hausdorff and semiregular.

### Open problems

Run over the open-problem catalogue, the query tools found the following.

* `tools/check_awards.py --orphans` and `tools/solution_witness_search.py` found nothing new.
* The rigid Baire Miller set witnesses two open generated row questions under CH:
  * TBE-OP-8354: biconnected, rigid, not pseudocompact;
  * TBE-OP-8403: biconnected, rigid, not strongly connected.

  Both now hold half awards, proved in `OpenProblems/Resolved/RigidBaireMillerRows.lean`. A ZFC
  witness, or a model with no such space, would close them. The ZFC search had missed these
  rows because it does not use conditional spaces; `tools/conditional_row_witnesses.py` is the reusable check.
* Three new problems record the hardest obstructions, each at a small bounty:
  * TBE-OP-11259: is there a uniquely homogeneous Lipham space?
  * TBE-OP-11260: is there a biconnected Hausdorff Boolean topological group?
  * TBE-OP-11261: is there a countably compact Hausdorff Lipham space?

  The first now has a positive answer in ZFC. Before that, the first two were answered positively under cov(ℳ) = 𝔠, in particular under CH; see
  `notes/deferred-proofs/boolean-lipham.md`. Their ZFC questions remain open.

  Lemma KL from the countably compact notebook was already in the catalogue as the negation of
  TBE-OP-5173, which now points to TBE-OP-11261.

## Pairs

Over the 199 free properties, the pair survey counts pairs of literals (excluding pairs on one
property). Each is witnessed, refuted (SAT-inconsistent with the ambient), or open.

| | witnessed | refuted | open |
| --- | ---: | ---: | ---: |
| before profile completion | 60,350 | 4,652 | 13,802 |
| after | 61,029 | 4,652 | 13,123 |

Before the profile work, 308 of the open pairs were between main properties. The profile
completion closed only 679 pairs, far fewer than the per-witness ranking promised. Each witness's
ranking counts the open pairs that one of its unknown cells *would* close if it came out the right
way. Most cells came out the other way, or closed pairs that another cell also closed.

The open pairs cluster around two groups of hubs:

* **compactness-type properties**: locally compact, compact-open basis, core compact, ω-bounded,
  compact, countably compact;
* **countability**: second countable, countable, cardinality below 𝔠.

About 600 of the open pairs cluster on these hubs. Three examples:

* compact ∧ T2 is refuted in ZFC (a weakly locally compact Hausdorff biconnected space is
  degenerate);
* countably compact ∧ T2 is TBE-OP-11261;
* countable ∧ T2 is open. A countable Lipham space is not functionally Hausdorff (a real function
  separating two points would map it onto a countable connected subset of the line with two
  points), but whether it can be Hausdorff was not studied.

## The hard questions

### Uniquely homogeneous

See [`obstructions/uniquely-homogeneous.md`](obstructions/uniquely-homogeneous.md). Two
observations narrow the search:

* A uniquely homogeneous topological group has exponent 2, since inversion fixes the identity.
* Lemma U (ZFC, informal): in a connected functionally Hausdorff abelian group, a homeomorphism
  that moves every point into a set of size below 𝔠 (or by a displacement in that set) is a
  translation.

So unique homogeneity costs nothing beyond van Mill's diagonalisation against homeomorphisms,
provided that the recursion building a biconnected **Boolean** group keeps its admissible sets
monotone (with the bookkeeping conditions of the notebook). Neither known framework gives such
a recursion:

* Webster's plane-power recursion uses stage-indexed sign requests;
* Miller's composant method under CH needs a translation-invariant composant structure, which no
  compact Boolean group has. Pulled back along a non-homomorphic map, it leaves a separator lemma
  unproved.

### Countably compact Hausdorff

See [`obstructions/countably-compact.md`](obstructions/countably-compact.md). The variants
reduce to two chains:

* the separation chain: T2 ⇐ Urysohn, which is implied both by functional Hausdorffness and by
  regularity (with T1), each of which is implied by normality (with T1);
* a few non-Hausdorff T1 pairs.

For a regular example, some point would have a closed, countably compact, regular, totally
disconnected neighbourhood that is not zero-dimensional at that point (informal). So lemma KL
("every countably compact regular totally disconnected space is zero-dimensional") would refute
the regular and normal cases, and its Urysohn form (KL for Urysohn spaces) the Urysohn and
functionally Hausdorff cases as well. The plain T2 case escapes this reduction.

Two routes are ruled out:

* subspaces of metrizable spaces, since a countably compact subspace of a first-countable
  Hausdorff space is closed and would then be compact;
* for the same reason, subspaces of locally compact first-countable spaces, which would be
  locally compact.

Two papers could matter: Corson's ◇ widely connected space and Lipham's large widely connected
spaces. Neither could be read, because the hosts were blocked.

## Methods that worked

* **Survey, then attack the open literals.** A slice ambient with operator witnesses (here
  `ultrafilter-attachment`) and the formalised V = L closure gives the exact list of open
  literals. `tools/ambient_survey.py` is the reusable version.
* **Strengthen the space, not the theorem.** The rigid Baire Miller set became *strongly* rigid,
  which settled several homeomorphism-group and endomorphism cells at once.
* **Informal proof, independent check, then Lean.** Each result had a written proof, a referee
  pass by a fresh agent given only the material, and then a Lean formalisation. The referee
  passes caught real gaps: sketchy definitions in the pages, a missing nonemptiness argument in the
  σ index, and a local-curve separation step.
* **Check stored values for redundancy after each profile batch.** `tools/redundant_values.py
  --changed-since <base> --greedy` replaces an ad hoc script that once gave wrong answers through
  a stale row cache.

## Lessons

* A per-witness "closes N pairs" ranking is an upper bound, and here a poor predictor: 41 settled
  cells closed 679 pairs. Rank by the expected value of a cell, or by hub structure, next time.
* Shell heredocs expand `$...$` mathematics. Write prose with a file-writing tool, never through
  `cat <<EOF`.
* `space_row` caches per content object. Clear `c._rows` after mutating values.
* `tools/row_transfers.py` crashed on multi-award solution files; this is fixed and tested.

## Next steps

1. Countable Hausdorff Lipham spaces: the cheapest unstudied hub.
2. Lemma KL (TBE-OP-5173): settling it decides the regular half of TBE-OP-11261.
3. Read Corson's ◇ paper once arxiv.org is reachable.
4. Restrict the pair survey to an owner-chosen set of interesting properties.

This note was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver.
