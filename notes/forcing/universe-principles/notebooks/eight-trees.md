# Notebook: items 6-8 of the eight models (part L, `Wip/EightModels/Trees`)

> This records the first attempt at the eight models. Its Lean files, `Wip/EightModels`, have been removed. The
> proofs which replaced them are described in [the notes on the eight models](../../eight-models/lean.md).

State 2026-12-23.

* Items 6 and 7 done for `L_D` in one transitive model: Poset, Centred, Rank, Localization, Generic, GenericReal, Letters.
* Ranks: no ordinals are needed. `IsClosure` = union of an ω₁-sequence in the model, with an induction principle for
  arbitrary (external) predicates. This gives `predense_of_larger` directly.
* Localization: no increasing letters needed. Prune so that the child answers agree with the parent answer at all
  places `j` with `c j ≤` the number of the parent in a fixed enumeration. Width `(c+1)*w`, inclusion at every place.
* Hypothesis (1) enters as `CoversRows` (rows of an array in one slalom); `coversRows_of_limit` derives it from the
  form with a limit, at the cost of 1 in the width.
* Open for part L: `IsIterand` for the name of `L_D` (section 2 of `eight-lean-plan.md`), patterns and the preparation
  (section 3; item 8). `ClosedChain` in `Wip/` may already have "closed forcing keeps ccc".

## Stage 2: names and item 8 (2026-12-23), done
* `Names.lean`, `Iterand.lean`: names = sets of (point, condition), no general names. `Entry`, `EntryLe` are formulas uniform in
  (P, le, K); `isIterand_treePoset (hK : NamesUltrafilter P K)`, no ccc needed (mixing works along any antichain of M). M countable.
* `Preparation.lean`: A_kappa simplified: conditions = single countable partial functions kappa -> S, order = extension up to finitely
  many changes. Closed (first value along the sequence), aleph2-cc by coding into Add(omega1,kappa) (S countable, CH).
* `Patterns.lean`: the generic filter itself is the family T; `IsPatternsIn`.
* `PatternChain.lean`: Z x T ccc in W. Proof by a second generic: g generic for T over W is generic over M for the closed poset of
  countable functions, so Z is ccc in M[g], W is inside M[g]; close a countable set in M[g]. No forcing relation, no omega1-recursion.
* `PatternModel.lean`: `exists_patternModel` packages everything.
* Not done: the factoring of A_kappa over A_i, tails T_[i,kappa) adding no countable sequences; alphabets of size aleph1.
* Next: items 12-14 for the ultrafilter (hypothesis (1) = CoversRows, capture requests).

Written by Claude (Anthropic's AI model) under the direction of David R. MacIver.
