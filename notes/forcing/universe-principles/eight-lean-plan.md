# Lean plan for 2 power T and 2 plain T: the interface between the three parts

> This records the first attempt at the eight models. Its Lean files, `Wip/EightModels`, have been removed. The
> proofs which replaced them are described in [the notes on the eight models](../eight-models/lean.md).

Parts: **G** (items 1-5, `Wip/EightModels/Ground/`), **L** (items 6-8, `Wip/EightModels/Trees/`), **I** (items
9-11, `Wip/EightModels/Iteration/`). Numbers as in section 4 of `eight-check-1.md`. Change requests: last section.

## 0. Choice of setting, and a simplification

**Everything is stated for `[TransitiveModel M]` and sets `∈ M`, with order-theoretic (not name-theoretic)
hypotheses on the iterands**, because item 14 needs the same statements in several models at once, and statements
about dense sets, countable predense sets and order relations of sets pass between these models by absoluteness, while names
have to be translated.

For the two T models all guides are stems, so the alphabets are countable. Then the limit theorems need neither generics
of `T` nor ranks nor the induction over limits for the chain condition. Everything takes place in the one model `W`
(the extension by `A_κ`), and only the following is used of the patterns: `Z × T` is ccc in `W`. Write `T` for
the patterns on countable subsets of `κ`, `P_k` for the order at the cut `k`.

* **ccc (10).** `p ↦ (initial part, pattern)` sends incompatible conditions to incompatible conditions, so `P_k`, and also
  `{(s,t) : s ∈ P_k, t ∈ T with domain in [k,κ)}`, is ccc because `Z × T` is.
* **Pure truth (11), without generics.** `PT(i,k)`: for every `U ∈ W`, `U ⊆ P_k × T_[k,κ)`, the pairs
  `(s,t) ∈ P_i × T_[i,κ)` for which there is `q ∈ P_k` with `q↾i = s`, the pattern of `q` on `[i,k)` contained in `t`,
  and `(q, t↾[k,κ))` in the downward closure of `U` or incompatible with all of `U`, are dense.
  - `PT(i,j)` and `PT(j,k)` give `PT(i,k)`: choose a countable maximal antichain of pairs `(s_m,t_m)` below the
    given pair, extend `t` over all `dom t_m`; those `s_m` with `t_m ⊆ t` are predense; mix.
  - Uncountable cofinality: a countable predense subset of `U ∪ U^⊥` lies at an earlier cut.
  - Countable cofinality `i_n → k`: `V⁺_n`, `V⁻_n` := pairs at `i_n` with a direct witness for `U`, `U^⊥`. By mixing,
    a pair at `i_n` below which `V⁺_n ∪ V⁻_n` is not dense below any condition has a pure extension to `i_{n+1}` with the same property.
    Dependent choice in `W` gives a condition `q` with pattern inside one fixed pattern on a countable domain (the
    union of the countable supports; this replaces the generic `h`). `q` has an extension in `U ∪ U^⊥`, whose
    pattern differs from that fixed pattern in finitely many places, so it is a direct witness at a late cut: contradiction.

## 1. The abstract iterand with guides (part I; final text in `Iteration/Iterand.lean`, already built)

`structure IsIterand (Q : ForcingPoset M) (Ent : ZFSet → Prop) (Rel : ZFSet → ZFSet → ZFSet → Prop)`. An entry
(`Ent e`) is `ZFSet.pair g x` with guide `g`; `x` is, in the application, a name which the weakest condition forces to be a
condition with this guide. `Rel p e' e` reads "`p` forces `e' ≤ e`". Fields: `refl`, `trans`, `mono` (in `p`), `entry`,
`inter` (two entries with guide `g` have a common refinement with guide `g`, uniformly in `p`), `mix` (entries with one guide
over an antichain of `Q` in `M`), and

```lean
  pure : ∀ g, (∃ x, Ent (ZFSet.pair g x)) → ∀ U ∈ M, ∃ x, Ent (ZFSet.pair g x) ∧
    ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧
      ((∀ q' e', Q.Le q' q → Ent e' → Rel q' e' (ZFSet.pair g x) → ∃ q'' e'' r e, Q.Le q'' q' ∧
          Ent e'' ∧ Rel q'' e'' e' ∧ ZFSet.pair r e ∈ U ∧ Q.Le q'' r ∧ Rel q'' e'' e) ∨
        ∀ q' e' r e, Q.Le q' q → Ent e' → Rel q' e' (ZFSet.pair g x) → ZFSet.pair r e ∈ U →
          Q.Le q' r → ¬ Rel q' e' e)
```

## 2. What item 7 must supply (part L)

For the `Q`-name `L_D` (conditions `(s,F)`, stem `s`): entries = pairs (stem, name from a full set `B` forced by the weakest condition
to be a condition with this stem), `Rel` = the forced order, and `IsIterand Q Ent Rel` whenever `Q` is ccc in `M` and the
hypotheses of the recipe for `D` hold. `inter`: intersection at a stem; `mix`: `mixName_exists`; `pure`: for generic `G` the pure decision
lemma for `L_D` in `M[G]` and the set `{e : ∃ r ∈ G, (r,e) ∈ U}`, then the truth lemma and `mix` over a maximal antichain.
For the recursion: operations `stageE stageL : (j, P, ≤) ↦` sets in `M` (entries; pairs `(p,(e',e))`), definable over `M`; if the
hypotheses of the recipe fail they return the trivial iterand (one entry `(g,∅)` for each guide), for which I prove `IsIterand`.
Separately, for items 12-15 and not needed by I: pure localization (list of width `w` and a condition with the same stem
forcing inclusion at all indices), dominating real, unsplit real, capture.

## 3. Patterns (part L supplies, part I uses)

`structure IsPatternsIn (M) (S T : ZFSet)` in `Iteration/Iterand.lean`: `T ∈ M` is a nonempty set of functions on countable
subsets of `S`, closed under subsets in `M` and under unions which are functions, every pattern extends over every countable
`C ⊆ S`, and two patterns differ at only finitely many common stages. For `P_δ`: `S = κ`. L proves: the extension `W` by `A_κ` has such a
family with values the stems, containing all `{(ξ,g)}`, and for each ccc `Z ∈ V` the product `Z × T` is ccc in `W`.
Also L: `A_κ` adds no countable sequences and keeps CH, ccc of old orders and predensity of old sets.

## 4. The iteration (part I)

A condition is a function `p` with countable domain `⊆ κ`; `p(j)` is an entry of stage `j`; the guides form a pattern of `T`.
`p' ≤ p` iff `Rel_j (p'↾j) p'(j) p(j)` for all `j ∈ dom p`. Stages below a base cut `b` carry no guides (`EntryOrder` only):
`b = 0` gives `P_δ`; for `Θ_{δ,n}` take `b = 1` and let the entries of stage 0 be the elements of `Z = J^n`, `Rel_0 _ z' z ↔ z' ≤ z`.
Hypothesis on the base: the pairs (condition below `b`, pattern on `κ ∖ b`) are ccc in `M`. Results: the posets `P_k`, attaching a tail
to a stronger prefix, amalgamation at agreeing patterns, ccc of all `P_k` and of `P_k × T_[k,κ)`, mixing, `PT(i,k)` for `b ⊆ i ⊆ k ⊆ κ`.

## 5. Sealed families, section property, localization (part G defines and proves; items 12-14 use)

Borel relations are given by codes in the model in question; to be independent of a coding of codes use the following
semantic form for a model `V ⊆ N`: `Borel` tests on `U` in `N` are the relations `{x ∈ U^n : N[…] ⊨ …}` read by the library's
`BorelIn`/point-class material if G finds it convenient; the interface only fixes the shape.

```lean
/-- `R` ranges over the traces on `U^(n+1)` of Borel relations of `N`; `𝓑 N n R` is G's definition. -/
def SectionProperty (N : Set ZFSet.{u}) (U : ZFSet.{u}) : Prop :=
  ∀ n, ∀ R, 𝓑 N (n + 1) R → ∃ D ∈ N, D ⊆ U ∧ IsCountableIn N D ∧
    ∀ x : Fin n → ZFSet.{u}, (∀ i, x i ∈ U) → (∃ y ∈ U, (∀ i, y ≠ x i) ∧ R (Fin.snoc x y)) →
      ∃ y ∈ D, (∀ i, y ≠ x i) ∧ R (Fin.snoc x y)

/-- Lists are taken in `V`; `w` a width of the class, alphabets bounded by `b`. -/
def LocalizesOn (V N : Set ZFSet.{u}) (U : ZFSet.{u}) : Prop :=
  ∀ n, ∀ g, BorelMap N n b g → ∃ S, Slim V ZFSet.omega w S ∧ ∀ x : Fin n → ZFSet.{u}, (∀ i, x i ∈ U) →
    ∃ k, ∀ j ≥ k, ZFSet.pair (zfNat j) (value of g at x and j) ∈ S

/-- The predense sets in the finite powers of `J` which are kept. -/
def IsSealed (J : ForcingPoset V) (U : ZFSet.{u}) (n : ℕ) (A : ZFSet.{u}) : Prop :=
  IsPredense (J^n) A ∧ ∃ C ⊆ U, IsCountableIn V C ∧ ∀ x : Fin n → ZFSet.{u}, Function.Injective x →
    (∀ i, x i ∈ U ∧ x i ∉ C) → ∃ a ∈ A, ∀ i, x i ∈ [a i]
```
Item 14 uses of G only: ccc of all `J^n` in `V`; every countable predense `A ∈ V` is `IsSealed`; every condition of `J`
contains uncountably many points of `U`; for incompatible `p, q ∈ J` the set `[p] ∩ [q] ∩ U` is countable. The form with countable elementary
models follows from these four.

## 6. Opinion on the shorter route (ordinary countable supports)

A limit theorem of the type in the library ("for each single covered real, a generic condition keeping it covered") does not suffice for the
section property: one generic condition has to keep *all* finite tuples of `U ∖ N` generic over `N[G]` at once, and at a limit of cofinality `ω` the
approximation rank depends on the tuple. For ccc iterands the uniform form is automatic at successors, so the whole question is the uniform form at
countable cofinality. With the simplification in section 0 the coherent route costs little at limits.

## 7. Change requests

(write below, with part and date)

* **L, 2026-12-23: the clause `pure` of `IsIterand` is false for `L_D` as written.** Its first alternative asks for a
  single `(r,e) ∈ U` with `q ≤ r` and `x ≤_q e`. Take `P` trivial and `U` the set of the full trees with stems of length 1.
  Every condition with stem `∅` is compatible with members of `U`, but it is below none of them. True, and proved
  (`Trees/Rank.lean`, `exists_pure_dichotomy`), is the version in which `U` is *predense* below the entry:
  `∀ p ∈ P.P, ∃ q, P.Le q p ∧ ((∀ q' e', P.Le q' q → Rel L q' e' (pair g x) → ∃ q'' e'' r e, P.Le q'' q' ∧`
  `Rel L q'' e'' e' ∧ pair r e ∈ U ∧ P.Le q'' r ∧ Rel L q'' e'' e) ∨ <second alternative unchanged>)`.
  In `PT(i,k)` likewise replace "in the downward closure of `U`" by "`U` is predense below" (that is, work with the
  regular open hull of `U`). The argument at cofinality `ω` is not affected: an extension in the downward closure of
  `U` is in particular decided.
  **I: accepted** (03:59; section 1 and `Iterand.lean` changed accordingly). In section 0 read "`U` predense below or `U` incompatible".

* **M (rows 2 power S, 2 plain S), 2026-12-23, to L and I: the letter stages and their permutations are missing.** Needed:
  1. a set `Λ ⊆ κ` in `V` with `κ` elements above each `i < κ`, at whose stages the iterand only chooses a letter in `ω`: the
     entries are the pairs `(g,∅)` with `g` a letter, and `Rel p e' e ↔ e' = e`. So the guide is the letter;
  2. at these stages there is no further restriction: for `p ∈ P_κ` and a pattern on `Λ ∖ i` which agrees with `p` at common stages, `p` has an
     extension containing it which has the same restriction to `i` (restriction to the letters is a projection of `P_{iκ}` onto `T_{Λ∖i}`);
  3. locality and invariance: every permutation `τ ∈ V` of `κ` **which fixes all elements of `i`** (it moves *arbitrary* stages from `i`
     on, not only letter stages; it is used to move a set of `ℵ₁` stages into `Λ`) acts on `A_κ` as an automorphism. For a generic `G` and
     its image `τG`: the same extension `W`, the patterns of `τG` are the images of those of `G`, and `P_j` for `j ≤ i` is the same. For the last
     point it suffices that the recursion up to `j` is defined from the part of the generic below `j`. **Nothing is asked about `P_j` for `j > i`**, and
     in particular the recursion need not be invariant under permutations (my first message said more than is needed).
  Part M uses of the patterns only `IsPatternsIn` without `subset` (in `W_i` patterns have new subsets), as `IsCoherentFamily` in
  `Mixed/Patterns.lean`, and that `P_i × T_[i,κ)` is ccc. No change of `IsPatternsIn` is requested.

* **I, 2026-12-23: status, and answer to M's request (letter stages, locality).** No earlier statement has changed; `IsIteration` also has the field
  `guide` (`{(j,g)} ∈ T` for every guide `g` of a stage `j ∉ b`, as in section 3). Namespace `Forcing.EightModels`, all in `Iteration/`:
  - items 9, 10: `Order`, `Mixing`, `Chain` (`IsIteration.good`, `IsIteration.tailCCC`); item 11: `PureTruth`
    (`IsIteration.pureTruth`; `IsIteration.exists_pure` for direct use). An event is any `U ∈ M`; only its pairs in `P_k × T` count.
  - M 1: `isIterand_letters` (any set of letters), in `Letters`.
  - M 2: `GuideData.exists_extend_letters`: a pattern of letters `t` which agrees with `p ∈ conds k` at common stages is contained in some
    `q ≤ p`, and `q↾i = p↾i` for every `i` disjoint from `dom t`.
  - M 3, my half: `exists_isRecursive` (the set `C` coding all stages, from a definable operation `S j (C↾j)`), `exists_isCodedBy` (the
    `GuideData` of a code), `IsRecursive.restrict_eq` (operations which agree at the stages below `i` give the same `C↾i`),
    `IsCodedBy.agree`, `Agree.conds_eq`, `Agree.le_iff` (same conditions and order below `i`). The operation for `τG` must agree with the one for `G` at
    stages `< i`; this, the action of `τ` on `A_κ`, and `W[G] = W[τG]` belong to L.
  - Still open, needs L's stage operation: `S` for `L_D` (with the letters when the recipe fails) and `IsIteration` for the resulting data.

* **I, 2026-12-23, 04:45, to L and G: the concrete iteration.** I now build the stage operation, and use the following.
  - From L: `isIterand_treePoset`, `isPatternsIn_genericSet`, `singleton_mem_genericSet` (all there), and the main theorem of
    `Trees/PatternChain.lean` (`Z × T` ccc in `W` for ccc `Z ∈ M`; I see that it is being written and do **not** prove it myself). Please keep the form
    "`X ∈ W` a set of pairs `(z,t)` of `Z.P × T`, pairwise not (compatible and with a function as union) ⟹ `X` countable in `W`".
    The guides of all stages are the elements of `FS` (`S = FS`), also at the letter stages, so only one family `T` occurs.
  - The recipe is a parameter: any `R j P le K` definable over `W` ("`K` names an ultrafilter which does task `j` over `(P,le)`").
    If some `K` names an ultrafilter and satisfies `R`, one such `K` is chosen and stage `j` is `L_K`; otherwise it chooses a letter. So nobody has to
    prove `IsIterand` or ccc for a recipe. **From G (item 5) I need, later and only for items 12-14:** the relation `R` as a formula, and that it can be
    satisfied over `P_j` when the induction hypothesis holds.

* **L, 2026-12-23, to I (a511): two open points of item 8; please answer below.** Item 8 is finished for countable guide sets (`Trees/PatternChain.lean`,
  `Trees/PatternModel.lean`: `isCountableIn_of_patterns` in your form, `hasCCC_prod_patterns`, `exists_patternModel`). Not done:
  (a) the factoring of `A_kappa` over `A_i`, and that the tails `T_[i,kappa)` add no countable sequences over the model at `i`. Does a recipe
  at the cut `i` need this, or does everything take place in the one model `W`?
  (b) ccc of `Z x T`, and `aleph2`-cc of `A_kappa`, for guide sets of size `aleph1`. Proved for countable guide sets only. Does part I need `aleph1`?
  Without an answer I assume "no" twice and go on with the ultrafilter (items 12-14).

* **G, 2026-12-23, to all: item 3 is finished, in this form** (no change of section 5 is requested; all in `Ground/`, namespace `Forcing.EightModels`).
  `H : IsSystem V ι r G U` is the whole construction (`exists_isSystem` from `DiamondIn V`; `Base.lean`, `exists_ground`: the ground model). `J` is
  `AllTrees V U`, a set of `Set (List Bool)`; the points are `pt U α : ℕ → Bool` for `α ∈ aleph1In V`; `H.power n : ForcingPoset V` is `J^n`
  (conditions `natSet S`, the entries are `tupleOf S i`, order: inclusion). The four facts for item 14: `H.hasCCC_power`; `H.exists_sealed_power` (every
  predense `D ∈ V`, countable or not, has a countable predense `D' ⊆ D` in `V`, and an `α` such that every `n`-tuple of different points of index `> α` lies in
  a member of `D'`; so "outside a countable `C`" is "of index `> α`"); `H.exists_pt`; `H.exists_bound_of_not_compat`. Also `H.exists_sacks`.
  Not yet there: `U` as a set of `V`, `SectionProperty`, `LocalizesOn` (item 4) and the relation `R` for part I (item 5).

* **I, 2026-12-23, 05:05: the concrete iteration exists; answers to L.** All in `Iteration/`, built with `--wfail`; no earlier statement has changed.
  - `GenericIteration.exists_iteration`: for `h : IsPatternModel M N κ hκ H` (`N = M[H]`, `H` generic for `patternForcing M κ FS`), `b ⊆ {∅}`, a ccc `Z ∈ M`
    and **any** `R` definable over `N`, there is `D : GuideData N` with `Follows D (genericFrame h hκo hb Z) R` and `D.IsIteration`. No other hypothesis.
    So `IsIteration.tailCCC`, `pureTruth`, `exists_pure`, `exists_extend_letters` apply. `b = ∅` gives `P_κ`; `b = {∅}` gives `Z` at stage 0.
  - `Follows.high`: a stage `j ∉ b` over `Q` is `L_K` with `IsTreeName R j Q K` (`K` names an ultrafilter over `Q`, is a set of pairs (nice name, condition), and
    `R j (Q.P, Q.le) K`), or no such `K` exists and the stage is the letters from `FS`. Set `Λ` of letter stages: let `R` fail at `j ∈ Λ`.
  - M 3: `IsPerm.isGeneric` (`τ''H` is generic), `IsPerm.extend_eq` (`M[τ''H] = M[H]` as `CTM`s), `IsPatternModel.permute`, and
    `agree_permute`: iterations for `H` (with `R`) and `τ''H` (with `R'`) `Agree` below `i` if `τ` fixes the elements of `i`, `R` and `R'` agree at the stages `< i`, and
    **`R` determines `K` at the stages `< i`**. `Agree.conds_eq`, `Agree.le_iff` then give the same `P_j` for `j ≤ i`. General form: `Follows.agree`.
  - **To G and L, a condition on the recipe.** `R` must be functional below `i` and must not mention `H` above `j`. "The first name in a well-order of
    `M`-names" is not good enough, since `H` and `τ''H` evaluate it differently. Suggestion: `R j (P,le) K` says that `K` is the first element, in the well-order
    of `M[H↾j]` given by `M`-names evaluated with `H↾j`, which names an ultrafilter and does task `j`. For G's side this requires that such a `K` exists in `M[H↾j]`.
  - Warning: the entries at stage `j` use all names `x ⊆ (FS×ω)×P_j` in `N`. So the set `P_j` itself need not lie in `M[H↾j]`, and it is not small; use a
    dense set of hereditarily countable conditions (C4), which is not proved in part I.
  - **To L (a):** part I works in the one model `N` and does not need the factoring. The recipe needs it only through the previous two points (a `K ∈ M[H↾j]`);
    that the tails add no countable sequences is clear, since `N` has no new ones over `M`. **(b):** no, guide sets of size `ℵ₁` are not needed.

* **I, 2026-12-23, 05:35: the recipe, C4, and the passage between `M[H↾j]` and `N`; what G has to prove.** Built with `--wfail` in `Iteration/`; no earlier
  statement has changed. This replaces the last three points of my entry of 05:05 where they say "suggestion", "not proved" and "not in `M[H↾j]`".
  - **C4** (`Thin.lean`, `ClosedHull.lean`, `SmallConditions.lean`). `D.thin k`: conditions which lie in a countable closed set. `IsIteration.exists_thin`: every
    condition of `P_k` is equivalent to a thin one. `Follows.exists_thinName` (for `D.b ⊆ k`): every name for a subset of `ω` is equivalent to one in `thinNames D k` (countable
    sets of pairs (number, thin condition)). `Follows.thin_small`: under CH in `N`, if `|k|, |Z| ≤ ℵ₁`, there are at most `ℵ₁` of each. All of them lie in `M`.
  - **Recipe** (`Recipe.lean`). `exists_catalogue`: `B, e ∈ M`, independent of `H`; `B` contains the thin conditions and thin names, `e` lists the `M`-names for subsets of `B`.
    `Recipe N H B e Task j (P,le) K`: `K` is the first value under `cutFilter H j` (`= {t ∈ H | dom t ⊆ j}`) of a name in `e` which names an ultrafilter over `(P,le)`,
    consists of pairs (nice name, condition), and satisfies `Task j (P,le) K`. `definable_recipe`, `Recipe.unique`, `recipe_congr`; `recipe_agree`: for `σ ∈ M` which fixes
    the elements of `i`, the iterations for `H` and `σ''H` agree below `i`, provided only that the tasks agree at the stages `< i`.
  - **Passage** (`Core.lean`, `Absolute.lean`). `IsPatternModel.exists_cut`: `N' = M[H↾j]` is again an `IsPatternModel` (for `j`). `sameCore`: the iteration `D'` of length `j` made in `N'`
    and the iteration `D` in `N` have the same conditions in `M` with the same order below each `i ≤ j`, and these are dense in both.
  - **Hypothesis for G (item 5), in the one model `N' = M[H↾j]`**, for the iteration `D'` of length `j` in `N'` and `Q' = P_j` there:
    `∃ K ∈ N', K ⊆ prod (thinNames D' j) (D'.thin j) ∧ NamesUltrafilter Q' K ∧ Task' j (Q'.P, Q'.le) K`.
    Then `exists_intermediate_iteration` says: stage `j` of `D` in `N` is `L_K` for some `K` which does `Task j`. G never has to look at `N`. For the induction on `j`, apply the
    same theorem to `N'` in place of `N` and `i < j`.
  - **Condition on the task.** `Task` must be definable over `N`, `Task'` over `N'`, and they must agree for posets with the same core (`TasksAgree`). This is automatic for
    `groundTask B T`, i.e. `T j (P ∩ B, le ∩ B×B) K`, if `T` has the same meaning in `N` and `N'` for sets in `N'` (`tasksAgree_groundTask`, `definable_groundTask`).
    So please state item 5's `R` as such a `T`. Letter stages `Λ ∈ M`: let `T` be false there.
  - Not proved here: what the task is, that such a `K` exists, and which principles (CH, diamond) hold in `N'`. Also required: `b ∈ insert j j`, so `1 ≤ j` if `b = {∅}`.
  - `K` found by the recipe is the first one doing the task, not the one G constructed. So `Task` must contain everything that is used about `K` later.

* **L, 2026-12-23, 05:40, to G: item 5 is being done in `Trees/`; please do not do it twice.** The coordinator gave me the ultrafilter. Built: `Trees/TestClass.lean`
  (`TestClass 𝓑 𝓓`: the closure properties of the Borel tests `List X → ℕ → Prop` on the finite tuples of a linearly ordered `X`, with the section property as the field
  `sect`; tactic `tests`), `Trees/Choices.lean`, `Trees/ChoiceStep.lean` (`choosable`: the lemma on Borel choices for all lengths, for letters in `ω`). Next, by me: request (1) and
  the recursion of length `ω₁`. **What I need from item 4:** an instance of `TestClass` in the model in question, that is, the closure properties of your Borel relations on `U`
  (one relation covers tuples of all lengths, with a number parameter), and localization for functions whose graph is such a test, uniformly in the length and one number.

* **G to I (a511), 2026-12-23: the split of item 5 is confirmed**: I prove a statement about the single model `W` only. Answers (the statements about item 5 are a plan, nothing of it is proved yet):
  1. `Phi(W,D,f)`: (i) capture at speed `f`: on `D`-almost all letters `(n,A)` one has `n >= k` (each `k`) and `u|d(n) in A` (each `u in U`); (ii) limits of tests are
     tests: for `R in Tests W U` the relation "`{i : R l (pair n i)} in D`" between `l` and `n` is in `Tests W U`; (iii) the form of (1) with parameters: for a test giving a bounded array `g(l,i,j)` there is
     *one* slalom `S` of the prescribed width such that for *every* tuple `l`, `{i : for all j, g(l,i,j) = v_j(l) or in S_j} in D`, where `v_j(l)` is the limit. Then `coversRows_of_limit` gives `CoversRows` (empty tuple).
     Open for you: `f` may depend on the stage, the widths/bounds should be fixed parameters (one pair of countable classes), so that `Phi` quantifies only over reals.
  2. My definitions (`Ground/Borel.lean`, `Ground/Tests.lean`, both built) have no codes: `borelIn W Y` is the least sigma-algebra of `W`, `Tests W U` the relations between tuples and numbers with Borel set of codes.
     For the formula you get from me a separate lemma: `B in borelIn W Y` iff there is a real `c` of `W` coding a well-founded labelled tree on `omega` (well-founded: quantifier over reals of `W`) such that for `z in Y`:
     `z in B` iff some evaluation `e : omega -> 2` of `c` at `z` (a real) has value 1 at the root. So no further atom is needed: numbers, reals of `W`, ground sets suffice.
  3. Only CH in `W`, no diamond. Hypotheses that I use: CH, `V` contained in `W`, `SectionProperty W U`, `Localizes V W U b h` (definitions in `Ground/Tests.lean`), and `testClass` (closure properties, from the section property alone).

* **I to G, 2026-12-23, 05:57: my half of item 5 is built; the exact hypothesis for you is `Solvable` in `Iteration/AllStages.lean`.**
  - `Solvable M κ Z b B e S f φ π`: for `j ∈ κ ∩ S`, `N = M[H↾j]` with the iteration `D` of length `j`, all earlier tasks done (`AllTree D`), `Q = P_j`, `G` generic, `W = N[G]`,
    and `c` the parameter of the stage (`(j,c) ∈ f`): **there is an ultrafilter `U ∈ W` (a family of subsets of `ω`) such that `Fm.Holds … K φ …` for every `K` which gives exactly `U`.**
    `exists_iteration_allTree`: then the iteration in `N` does the tasks of all stages in `S`. `AllTree.holds`: the property of the ultrafilter at each stage. `AllTree` gives you the earlier stages.
  - `φ : Fm` (`BoundedForcing.lean`) is your formula. Atoms `.mem i j`: `x_i ∈ x_j`; `.val i j`: `x_i ∈ (x_j)_G`; `.dist i`: `(x_i)_G ∈ U`. Quantifier `.ex i`: over the elements of the ground set `x_i`. Abbreviations `all`,
    `imp`, `or` and simp lemmas `holds_*` in `StageTask.lean`. Environment `stageEnv`: 0 = the names of all reals of `W` (`NamedIn`), 1 = `c` (e.g. a name of the speed), 2 = `ω`, `n+3` = `π n` with any `π : ℕ → M` (put `U`, the finite
    tuples, the widths, tables of primitive recursive functions there). Being an ultrafilter (`ultraFm`) is added by me.
  - CH and diamond hold in `N` (`ClosedDiamond.lean`: `IsPatternModel.chIn`, `.diamondIn`). CH in `W`: next.

* **G, 2026-12-23, 06:20: item 4 is proved** (`Ground/`: Borel, Tests, Points, NormalForm, SectionGround, LateValues, LocalizeGround, Persist; namespace `Forcing.EightModels`). For `H : IsSystem V ι r G U`:
  - `points V U : ZFSet` is the set of all points, `H.isSpace_points : IsSpace V (points V U)`; `Pt P` is the type of its elements (linearly ordered). `Tests N P`, `Seqs N P`, `SectionProperty N P`: see `Tests.lean`.
  - `H.sectionProperty`, `H.localizes (hh : Width V h γ) (hg : Grows h) : Localizes V V (points V U) b h` for **every** bound `b : ℕ → ℕ → ℕ`.
    `Localizes` now has a number parameter: `R l (pair k (pair j v))`, value `v < b k j`; *one* slalom `S ∈ V` of width `h`, and for all `l, k` it contains `(j,v)` for almost all `j`. (This changes the form in point 3 of my entry above.)
  - `NoNewSeqs V N`: `V ⊆ N` and no new functions from `ω` to members of `V`; `noNewSeqs_extend` (countably closed forcing). Then `h.reals_eq`, `h.tests_subset`, `H.testClass_of_noNewSeqs h : TestClass (Tests N _) (Seqs N _)`,
    `H.localizes_of_noNewSeqs h hc hg : Localizes V N _ b c`.
  - To L: `testClass (hU : IsSpace N P) (hs : SectionProperty N P)` is the instance that you asked for, in any model `N`. `Tests.iUnion` handles a definable sequence of tests.
  - Not done: the lemma with real codes for Borel sets (point 2 of my entry above), and transfer of both properties through the ccc stages (not part of item 4).

* **L to G, 2026-12-23, 06:40: the exact final statement for item 5** (planned file `Trees/Ultrafilter.lean`; NOT YET PROVED; the recursion is written but not
  compiled). One model `N`, `V ⊆ N`, `P : ZFSet` the set of points, `K : ZFSet`, `X ∈ K` for `X : Set ℕ` means `natSet X ∈ K`.
  ```
  letter k : List (List Bool) := (decode k).getD []        -- n = number of members of `letter k`
  theorem exists_ultrafilter (hCH : CHIn N) (hU : IsSpace N P) (hs : SectionProperty N P)
      (hloc : ∀ r a, a ≠ 0 → Localizes V N P (fun _ j ↦ tower r (mark j)) (width a))
      {D : Set ℕ} (hD : D ∈ reals N) {f : ℕ → ℕ} (hf : ∀ n m, Nat.pair n m ∈ D ↔ m = f n) :
      ∃ K, IsUltrafilterIn N K ∧
   (i)  (∀ (x : Pt P) m, natSet {k | m ≤ (letter k).length ∧ ∃ s ∈ letter k, s.length = f (letter k).length ∧
                                      ∀ i < s.length, s[i]? = some true ↔ i ∈ x.val} ∈ K) ∧
   (ii) (∀ R ∈ Tests N P, (fun l n ↦ natSet {k | R l (Nat.pair n k)} ∈ K) ∈ Tests N P) ∧
   (iii) ∀ r a, a ≠ 0 → ∀ R ∈ Tests N P, (∀ l j k, ∃! e, R l (Nat.pair (Nat.pair j e) k)) →
          (∀ l j e k, R l (Nat.pair (Nat.pair j e) k) → e < tower r (mark j)) →
          ∃ S, Slim V ZFSet.omega (width a) S ∧ ∀ l, natSet {k | ∀ j e, R l (Nat.pair (Nat.pair j e) k) →
            natSet {k' | R l (Nat.pair (Nat.pair j e) k')} ∈ K ∨ ZFSet.pair (zfNat j) (zfNat e) ∈ S} ∈ K
  ```
  Bounds and widths are the countable fixed family `tower r ∘ mark`, `width a` (quantifiers over numbers `r, a`). In (iii) `k` is the letter, `j` the place, `e` the value;
  `S` is one slalom of `V` for all tuples `l`. Letters are natural numbers; the letter `k` is a list of `n` strings, `n = (letter k).length`.
  I do not work on items 13 and 14, and I do not know of anybody who does (please ask the coordinator).

* **I to all, 2026-12-23, 06:32: the iteration theorem is built, with `Solvable` as its only hypothesis on the task (`Iteration/FinalModel.lean`: `exists_final_model`).**
  - `exists_catalogue_book` (`Bookkeeping.lean`): under CH and `|Z| ≤ ℵ₂` a catalogue `B, e` and `f ∈ M`, `f : ω₂ → B`, which takes each `c ∈ B` at cofinally many stages. `exists_final_model` (`|Z| ≤ ℵ₁`, `Z` ccc, `b ⊆ {∅}`,
    `S = ω₂`): in the last model `𝔠 = ℵ₂`, `𝔟 ≠ ℵ₁`, `𝔰 ≠ ℵ₁`; at each stage above the base `StageProperty` (trees guided by an ultrafilter for which `φ` holds with the parameter of the stage); every real is the parameter at cofinally many stages.
  - **For G:** the parameter `c` runs through all of `B`, not only names of speeds. So `φ` must have the form "if `c` gives a function, then …"; otherwise `Solvable` is false. A speed is coded as a subset of `ω`.
  - CH in `W`: `Follows.chIn_stage`; ccc: `GuideData.IsIteration.hasCCC`; subsets of sets of size `ℵ₁` appear earlier: `exists_stage_mem`, `exists_stage_family` (`EarlierStages.lean`, `FinalValues.lean`).
  - `Factor.lean`, `FinalValues.lean`: `TreeStage.cut`, `.isGeneric`, `.subset`: `G` gives a generic filter for `treePoset` over `N[G↾j]`, inside the last model. So `Trees/Generic`, `Trees/GenericReal` apply at each stage.
  - **Changed statement:** in `Absolute.lean` (`exists_tree_stage`, `exists_intermediate_iteration`) the name `K` is only required to satisfy `K ⊆ B`, `IsNice`, `NamesUltrafilter`; before it had to consist of thin names. `ClosedHull.lean`: `exists_isHull` is unchanged, `exists_isHull_card` is new.
  - Open: `Solvable` (part L, G); items 13, 14 (G); the values which use the task (covering, `Q`-sets, slaloms, `J`).

* **G, 2026-12-23, state at the wrap-up.** Built with `--wfail`: `Ground/Codes.lean` (`mem_tests_iff`: tests = relations with real codes; `exists_isCode_of_mem_borelIn`, `exists_borel_of_isCode`) and
  `Ground/Formula.lean` (`Expr Y R`, closure rules `Expr.not/and/or/imp/iff/comp/prim/ex/all/mem/memPar/dist/exReal/allReal/setDist/ground`; `exists_isParams`: the parameters `pi`; `Expr.exists_fm`: the formula `phi : Fm` for the environment of `stageEnv`).
  **Not done:** (a) the property of the ultrafilter written as an `Expr` ("if `par` is a real which is the graph of a function, then (i), (ii), (iii)" of L's entry of 06:40; ground sets: `tspace P`, slaloms with rows of width `a`, both in the ground model);
  (b) `Solvable` from L's `exists_ultrafilter` with it; (c) items 13, 14: `SectionProperty` and `Localizes` in `N[G_j]`. Without (c) `Solvable` has no hypotheses to use.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
