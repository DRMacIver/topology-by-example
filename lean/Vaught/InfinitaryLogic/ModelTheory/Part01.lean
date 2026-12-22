/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Lomega1omega.All
public import InfinitaryLogic.Scott.Part02
public import Mathlib.ModelTheory.LanguageMap
public import Mathlib.ModelTheory.Substructures
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# `InfinitaryLogic.ModelTheory.Part01`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: InfinitaryLogic.ModelTheory.AElementary
section _Consolidated_001

/-!
# A-elementarity and the fragment Tarski–Vaught criterion (issue #13 unit 4)

Per the frozen audit (`docs/fragments-audit.md` §4–§5): `AElementary A f` is DIRECT TRUTH
AGREEMENT on the fragment's members, at all semantic tuples, along an embedding — stated as an
iff, since fragments are not assumed closed under formal negation. Basic API: identity,
composition, the two-out-of-three lemma (the form the chain-union development consumes), and
sentence/theory transport. The fragment-relative **Tarski–Vaught criterion**
(`aElementary_of_tarskiVaught`) upgrades witness closure for the fragment-controlled
universals to full A-elementarity — witnesses are ELEMENTS (semantic parameters), so no
syntactic substitution enters the induction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} {M : Type w} {N : Type w'} {P : Type w''}
  [L.Structure M] [L.Structure N] [L.Structure P]

/-- **A-elementarity**: truth agreement on every fragment member, at every tuple, along an
embedding. -/
def AElementary (A : Fragment L) (f : N ↪[L] M) : Prop :=
  ∀ {n : ℕ} (φ : L.BoundedFormulaω Empty n),
    (⟨n, φ⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ A.toSet →
    ∀ a : Fin n → N, (φ.Realize Empty.elim (⇑f ∘ a) ↔ φ.Realize Empty.elim a)

namespace AElementary

theorem refl (A : Fragment L) : AElementary A (Embedding.refl L M) := by
  intro n φ _ a
  exact Iff.of_eq (congrArg _ (funext fun i => rfl))

theorem comp {A : Fragment L} {f : N ↪[L] M} {g : P ↪[L] N}
    (hf : AElementary A f) (hg : AElementary A g) : AElementary A (f.comp g) := by
  intro n φ hφ a
  have h1 := hf φ hφ (⇑g ∘ a)
  have h2 := hg φ hφ a
  exact (Iff.of_eq (congrArg (φ.Realize Empty.elim)
    (funext fun i => rfl))).trans (h1.trans h2)

/-- **Two-out-of-three**: if the composite and the outer embedding are A-elementary, so is the
inner one — the form the chain development consumes. -/
theorem of_comp {A : Fragment L} {f : N ↪[L] M} {g : P ↪[L] N}
    (hf : AElementary A f) (hfg : AElementary A (f.comp g)) : AElementary A g := by
  intro n φ hφ a
  have h1 := hf φ hφ (⇑g ∘ a)
  have h2 := hfg φ hφ a
  refine ⟨fun h => ?_, fun h => ?_⟩
  · exact (h1.symm.trans ((Iff.of_eq (congrArg (φ.Realize Empty.elim)
      (funext fun i => rfl))).symm.trans h2)).mp h
  · exact (h1.symm.trans ((Iff.of_eq (congrArg (φ.Realize Empty.elim)
      (funext fun i => rfl))).symm.trans h2)).mpr h

/-- Sentence transport: for a fragment sentence, truth agrees between the two structures. -/
theorem realize_sentence_iff {A : Fragment L} {f : N ↪[L] M} (h : AElementary A f)
    {φ : L.Sentenceω} (hφ : (⟨0, φ⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ A.toSet) :
    Sentenceω.Realize φ M ↔ Sentenceω.Realize φ N := by
  have := h φ hφ Fin.elim0
  rwa [show (⇑f ∘ Fin.elim0 : Fin 0 → M) = Fin.elim0 from funext fun i => i.elim0] at this

/-- Theory transport: a fragment theory true in the ambient model is true in the A-elementary
substructure, and conversely. -/
theorem theoryModel_iff {A : Fragment L} {f : N ↪[L] M} (h : AElementary A f)
    {T : Set L.Sentenceω}
    (hT : ∀ φ ∈ T, (⟨0, φ⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ A.toSet) :
    Theoryω.Model T M ↔ Theoryω.Model T N := by
  constructor
  · intro hM
    exact fun φ hφ => (h.realize_sentence_iff (hT φ hφ)).mp (hM φ hφ)
  · intro hN
    exact fun φ hφ => (h.realize_sentence_iff (hT φ hφ)).mpr (hN φ hφ)

end AElementary

/-- **The fragment Tarski–Vaught criterion**: if every fragment-controlled universal admits
element witnesses in `N` for its failures in `M`, then the embedding is A-elementary. -/
theorem aElementary_of_tarskiVaught {A : Fragment L} (f : N ↪[L] M)
    (hTV : ∀ {n : ℕ} (φ : L.BoundedFormulaω Empty (n + 1)),
      (⟨n, φ.all⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ A.toSet → ∀ a : Fin n → N,
      (∃ m : M, ¬φ.Realize Empty.elim (Fin.snoc (⇑f ∘ a) m)) →
      ∃ b : N, ¬φ.Realize Empty.elim (Fin.snoc (⇑f ∘ a) (f b))) :
    AElementary A f := by
  intro n φ
  induction φ with
  | falsum => exact fun _ _ => Iff.rfl
  -- atomic cases: the two parameter valuations `Empty → _` agree by subsingleton elimination,
  -- which `convert` supplies
  | equal t u => exact fun _ a => by convert f.realize_equal_comp t u
  | rel R ts => exact fun _ a => by convert f.realize_rel_comp R ts
  | imp φ ψ ihφ ihψ =>
    intro hmem a
    exact imp_congr (ihφ (A.imp_left_mem hmem) a) (ihψ (A.imp_right_mem hmem) a)
  | @all m φ ih =>
    intro hmem a
    have hbody := A.all_mem hmem
    have hsnoc : ∀ b : N, (Fin.snoc (⇑f ∘ a) (f b) : Fin (m + 1) → M) = ⇑f ∘ Fin.snoc a b :=
      fun b => (Fin.comp_snoc ⇑f a b).symm
    constructor
    · intro hM b
      have hMb := hM (f b)
      rw [hsnoc b] at hMb
      -- apply the induction hypothesis rather than rewriting with it: it is stated through the
      -- reducible `BoundedFormulaω.Realize` alias, which `rw` cannot key against a goal in
      -- `BoundedFormulaInf.Realize`
      exact (ih hbody (Fin.snoc a b)).mp hMb
    · intro hN m'
      by_contra hm
      obtain ⟨b, hb⟩ := hTV φ hmem a ⟨m', hm⟩
      refine hb ?_
      rw [hsnoc b]
      exact (ih hbody (Fin.snoc a b)).mpr (hN b)
  | iSup φs ih =>
    intro hmem a
    exact exists_congr fun k => ih k (A.iSup_mem hmem k) a
  | iInf φs ih =>
    intro hmem a
    exact forall_congr' fun k => ih k (A.iInf_mem hmem k) a

end Language

end FirstOrder

end

end _Consolidated_001

-- Source: InfinitaryLogic.ModelTheory.CountingModels
section _Consolidated_002

/-!
# Counting Models

This file states model-counting results for Lω₁ω, connecting Scott rank bounds
to the structure of the isomorphism relation.

## Main Results

- `bounded_scottHeight_iso_eq_BFEquiv`: When all models of a sentence have Scott height
  bounded by α, isomorphism equals BF-equivalence at level α.
- `morley_counting_dichotomy`: Placeholder for the full Morley counting theorem.
  The conditional bounded-height version is in `Descriptive/CountingDichotomy.lean`
  as `counting_coded_models_dichotomy`.

## References

- [Mar16]
- [KK04]

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} [L.IsRelational]
variable [Countable (Σ l, L.Relations l)]

open FirstOrder Structure Cardinal Ordinal

omit [Countable (Σ l, L.Relations l)] in
/-- When a structure has `StabilizesCompletely M α` (with α < ω₁) and BFEquiv α holds,
the structures are isomorphic. Unconditional (no `CountableRefinementHypothesis` needed).

This decouples the isomorphism conclusion from scottRank entirely, taking
`StabilizesCompletely` as a direct hypothesis. -/

theorem stabilization_bound_iso_eq_BFEquiv
    {M N : Type w} [L.Structure M] [L.Structure N] [Countable M] [Countable N]
    {α : Ordinal.{0}} (_hα : α < Ordinal.omega 1)
    (hstab : StabilizesCompletely (L := L) M α)
    (hBF : BFEquiv (L := L) α 0 (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N)) :
    Nonempty (M ≃[L] N) := by
  have hAll : ∀ γ < (Ordinal.omega 1 : Ordinal.{0}),
      BFEquiv (L := L) γ 0 (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N) := by
    intro γ _
    rcases le_or_gt γ α with hγα | hαγ
    · exact BFEquiv.monotone hγα hBF
    · exact BFEquiv_upgrade_at_stabilization hstab hBF γ hαγ.le
  exact BFEquiv_below_omega1_implies_iso hAll

/-- When all countable models of a sentence have Scott height bounded by α (with α < ω₁),
isomorphism between countable models is equivalent to BF-equivalence at level α.
Conditional on `CountableRefinementHypothesis`.

This uses `scottHeight` (which has a clean conditional relationship to
`StabilizesCompletely`) rather than `scottRank`. -/
theorem bounded_scottHeight_iso_eq_BFEquiv_of
    (hcount : CountableRefinementHypothesis.{u, v, w} L)
    {φ : L.Sentenceω} {α : Ordinal.{0}} (hα : α < Ordinal.omega 1)
    (hbound : ∀ (M : Type w) [L.Structure M] [Countable M],
      Sentenceω.Realize φ M → scottHeight (L := L) M ≤ α)
    {M N : Type w} [L.Structure M] [L.Structure N] [Countable M] [Countable N]
    (hM : Sentenceω.Realize φ M) (_hN : Sentenceω.Realize φ N) :
    Nonempty (M ≃[L] N) ↔
    BFEquiv (L := L) α 0 (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N) := by
  constructor
  · intro ⟨e⟩
    rw [← comp_fin_elim0 e]
    exact equiv_implies_BFEquiv e α 0 Fin.elim0
  · intro hBF
    have hstabM := scottHeight_le_implies_stabilizesCompletely_of hcount M (hbound M hM)
    exact stabilization_bound_iso_eq_BFEquiv hα hstabM hBF

/-! ### Unconditional Wrapper (via CRH) -/

/-- When all countable models of a sentence have Scott height bounded by α (with α < ω₁),
isomorphism between countable models is equivalent to BF-equivalence at level α. -/

theorem bounded_scottHeight_iso_eq_BFEquiv
    {φ : L.Sentenceω} {α : Ordinal.{0}} (hα : α < Ordinal.omega 1)
    (hbound : ∀ (M : Type w) [L.Structure M] [Countable M],
      Sentenceω.Realize φ M → scottHeight (L := L) M ≤ α)
    {M N : Type w} [L.Structure M] [L.Structure N] [Countable M] [Countable N]
    (hM : Sentenceω.Realize φ M) (hN : Sentenceω.Realize φ N) :
    Nonempty (M ≃[L] N) ↔
    BFEquiv (L := L) α 0 (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N) :=
  bounded_scottHeight_iso_eq_BFEquiv_of countableRefinementHypothesis hα hbound hM hN

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
/-- Placeholder for the full Morley counting theorem (the number of isomorphism
classes of countable models of an Lω₁ω sentence is either at most ℵ₁ or exactly 2^ℵ₀).

The conditional version is proved as `FirstOrder.Language.morley_counting`
(in `ModelTheory/MorleyCounting.lean`). -/
theorem morley_counting_dichotomy
    (_φ : L.Sentenceω) :
    True := by  -- Schematic: see docstring for the actual mathematical content
  trivial

end Language

end FirstOrder

end

end _Consolidated_002

-- Source: InfinitaryLogic.ModelTheory.HanfSpectrum.CardinalBounds
section _Consolidated_003

/-!
# Cardinal lemmas for the beth ladder

The consumer-shaped cardinal arithmetic of the Hanf beth-ladder upper-bound induction and its
supremum endpoint (`docs/hanf-ladder-audit.md` §3, §5) — no syntax, no models:

* `mk_sigma_le_of_countable` / `mk_iUnion_le_of_countable` — countable families of `≤ κ`-sized
  pieces stay `≤ κ` (for infinite `κ`): the limit-level case;
* `sum_le_of_countable_lift` / `lift_mk_iUnion_le_of_countable` — the same, for a bound that does
  not live in the ambient universe. A bound assembled from both language data and structure data
  is in neither, so the same-universe forms cannot state it;
* `mk_le_two_power_of_injective_set` — an injection into a powerset bounds by `2 ^ ·`:
  the successor-level case (with Mathlib's `Cardinal.beth_succ` for orientation);
* `iSup_beth_add_one_omega1` — the successor-cofinal supremum at `ω₁`:
  `⨆_{α<ω₁} ℶ_{α+1} = ℶ_{ω₁}` — the endpoint that turns the per-stage witnesses into
  `ℶ_{ω₁} ≤ Hanf(L_{ω₁ω})`.

Marker's recursion `ℶ_α = sup_{β<α} 2^{ℶ_β}` agrees with Mathlib's `beth` for `α ≠ 0` (at `0`
the right side is the empty supremum), so Mathlib's `beth_zero`/`beth_succ`/`beth_limit` are
used directly as the formal interface; no second recursive beth is introduced.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder

namespace HanfLadder

open Cardinal

universe u

/-- The countable-sum core: a countable sum of cardinals each `≤ κ` is `≤ κ`, for infinite
`κ`. -/
theorem sum_le_of_countable {ι : Type u} [Countable ι] {f : ι → Cardinal.{u}} {κ : Cardinal.{u}}
    (hκ : Cardinal.aleph0 ≤ κ) (hf : ∀ i, f i ≤ κ) : Cardinal.sum f ≤ κ := by
  calc Cardinal.sum f ≤ Cardinal.sum (fun _ : ι => κ) := Cardinal.sum_le_sum _ _ hf
    _ = Cardinal.mk ι * κ := Cardinal.sum_const' _ _
    _ ≤ Cardinal.aleph0 * κ :=
        mul_le_mul_left Cardinal.mk_le_aleph0 κ
    _ = κ := Cardinal.aleph0_mul_eq hκ

universe v

/-- `sum_le_of_countable` with the bound in a larger universe than the index type.

A bound assembled from both language data and structure data does not live in the structure's
universe, so the same-universe form cannot state it. The index type still has to be countable
in its own universe; only the summands move. -/
theorem sum_le_of_countable_lift {ι : Type u} [Countable ι] {f : ι → Cardinal.{v}}
    {κ : Cardinal.{max u v}} (hκ : Cardinal.aleph0 ≤ κ)
    (hf : ∀ i, Cardinal.lift.{u} (f i) ≤ κ) : Cardinal.sum f ≤ κ := by
  have hι : Cardinal.lift.{max u v} (Cardinal.mk ι) ≤ Cardinal.aleph0 := by
    simp [Cardinal.mk_le_aleph0]
  calc Cardinal.sum f
      = Cardinal.sum (fun i => Cardinal.lift.{u} (f i)) :=
        (Cardinal.lift_id' _).symm.trans (Cardinal.lift_sum f)
    _ ≤ Cardinal.sum (fun _ : ι => κ) := Cardinal.sum_le_sum _ _ hf
    _ = Cardinal.lift.{max u v} (Cardinal.mk ι) * Cardinal.lift.{u} κ := Cardinal.sum_const _ _
    _ = Cardinal.lift.{max u v} (Cardinal.mk ι) * κ := by rw [Cardinal.lift_id' κ]
    _ ≤ Cardinal.aleph0 * κ := mul_le_mul' hι le_rfl
    _ = κ := Cardinal.aleph0_mul_eq hκ

universe w

/-- The lifted form of `mk_iUnion_le_of_countable`, for a bound outside the ambient universe.

The index type gets its own universe: an index fixed independently of the ambient type (a stage
count, say) would otherwise drag that type down to the index's universe. -/
theorem lift_mk_iUnion_le_of_countable {M : Type u} {ι : Type w} [Countable ι] {X : ι → Set M}
    {κ : Cardinal.{max u v w}} (hκ : Cardinal.aleph0 ≤ κ)
    (hX : ∀ i, Cardinal.lift.{max v w} (Cardinal.mk (X i)) ≤ κ) :
    Cardinal.lift.{max v w} (Cardinal.mk (⋃ i, X i)) ≤ κ := by
  have h := Cardinal.lift_le.{v}.mpr (Cardinal.mk_iUnion_le_sum_mk_lift (α := M) (f := X))
  rw [Cardinal.lift_lift, Cardinal.lift_sum] at h
  refine le_trans h (sum_le_of_countable_lift hκ fun i => ?_)
  rw [Cardinal.lift_lift]
  exact hX i

/-- A countable dependent sum of types each of size `≤ κ` has size `≤ κ`, for infinite `κ`. -/
theorem mk_sigma_le_of_countable {ι : Type u} [Countable ι] {X : ι → Type u} {κ : Cardinal.{u}}
    (hκ : Cardinal.aleph0 ≤ κ) (hX : ∀ i, Cardinal.mk (X i) ≤ κ) :
    Cardinal.mk (Σ i, X i) ≤ κ := by
  rw [Cardinal.mk_sigma]
  exact sum_le_of_countable hκ hX

/-- A countable union of sets each of size `≤ κ` has size `≤ κ`, for infinite `κ` — the
limit-level case of the ladder induction. -/
theorem mk_iUnion_le_of_countable {M : Type u} {ι : Type u} [Countable ι] {X : ι → Set M}
    {κ : Cardinal.{u}} (hκ : Cardinal.aleph0 ≤ κ) (hX : ∀ i, Cardinal.mk (X i) ≤ κ) :
    Cardinal.mk (⋃ i, X i) ≤ κ :=
  le_trans (Cardinal.mk_iUnion_le_sum_mk) (sum_le_of_countable hκ hX)

/-- An injection into a powerset bounds by `2 ^ ·` — the successor-level case of the ladder
induction. -/
theorem mk_le_two_power_of_injective_set {X Y : Type u} {f : X → Set Y}
    (hf : Function.Injective f) : Cardinal.mk X ≤ 2 ^ Cardinal.mk Y :=
  (Cardinal.mk_le_of_injective hf).trans_eq (Cardinal.mk_set)

/-- The successor-cofinal supremum at `ω₁`: `⨆_{α<ω₁} ℶ_{α+1} = ℶ_{ω₁}` — the ladder's
endpoint. -/
theorem iSup_beth_add_one_omega1 :
    ⨆ α : Set.Iio (Ordinal.omega 1), Cardinal.beth (α.1 + 1) = Cardinal.beth (Ordinal.omega 1) := by
  have hlim : Order.IsSuccLimit (Ordinal.omega 1) := Cardinal.isSuccLimit_omega 1
  apply le_antisymm
  · refine ciSup_le' fun α => ?_
    exact Cardinal.beth_le_beth.mpr (Order.succ_eq_add_one α.1 ▸ (hlim.succ_lt α.2).le)
  · rw [Cardinal.beth_limit hlim]
    refine ciSup_le' fun β => ?_
    refine le_trans (Cardinal.beth_le_beth.mpr
      (le_of_lt ((Order.lt_succ β.1).trans_eq (Order.succ_eq_add_one β.1)))) ?_
    exact le_ciSup (f := fun α : Set.Iio (Ordinal.omega 1) => Cardinal.beth (α.1 + 1))
      Cardinal.bddAbove_of_small ⟨β.1, β.2⟩

end HanfLadder

end FirstOrder

end

end _Consolidated_003

-- Source: InfinitaryLogic.ModelTheory.FragmentLowenheimSkolem
section _Consolidated_004

/-!
# Genuine downward Löwenheim–Skolem for fragments (issue #13 unit 5)

Per the frozen audit (`docs/fragments-audit.md` §5–§6): from an arbitrary `M` and `X ⊆ M`,
construct an A-elementary substructure containing `X` with the HONEST cardinal bound

  `|N| ≤ max(ℵ₀, |X|, |A|, |Σ n, L.Functions n|)`.

The construction is the semantic witness hull (Marker, Exercise 1.23, presented with choice
functions instead of a language expansion): interleave `Substructure.closure` (all language
functions — this is where `|Σ Functions|` honestly enters) with chosen witnesses for failures
of the fragment-controlled universals (`tvWitnessSet` — `|A|`-many witness suppliers), iterate
ω times, and close once more. The union is closed under both, so the Tarski–Vaught criterion
(`aElementary_of_tarskiVaught`) applies. Witnesses are extracted from existence proofs
(`Exists.choose`), so no `Nonempty M` hypothesis and no dummy elements are needed.

Marker's textbook bound `max(|A|,|X|)` (Theorem 1.22) is the special case
`|Σ Functions| ≤ max ℵ₀ |A|`; the countable corollary, which is what the consumers use, is
`exists_countable_aElementary_substructure`.

The language's two universes and the carrier's are independent. The three cardinals being
compared therefore start in three different universes, so every bound is stated with an explicit
`Cardinal.lift` into `max u v w`. `exists_aElementary_substructure_of_eq_univ` is the
same-universe form, where those lifts are identities.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder

namespace Language

open Cardinal

universe u v w

variable {L : Language.{u, v}} {M : Type w} [L.Structure M] (A : Fragment L)

/-! ## The witness sets and the hull -/

/-- The chosen witnesses over a base set `Y`: for each fragment-controlled universal and each
tuple from `Y` admitting a counterexample in `M`, THE chosen counterexample. -/
def tvWitnessSet (Y : Set M) : Set M :=
  {m | ∃ (n : ℕ) (φ : L.BoundedFormulaω Empty (n + 1)) (a : Fin n → M),
    ((⟨n, φ.all⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ A.toSet ∧ ∀ i, a i ∈ Y) ∧
    ∃ h : ∃ m' : M, ¬φ.Realize Empty.elim (Fin.snoc a m'), m = h.choose}

/-- The Löwenheim–Skolem stages: alternately close under all language functions and add the
fragment witnesses. -/
def lsStage (X : Set M) : ℕ → Set M
  | 0 => X
  | k + 1 => (Substructure.closure L (lsStage X k) : Set M)
      ∪ tvWitnessSet A ((Substructure.closure L (lsStage X k) : Set M))

theorem lsStage_mono (X : Set M) : ∀ k, lsStage A X k ⊆ lsStage A X (k + 1) := fun _ =>
  le_trans (Substructure.subset_closure (L := L)) Set.subset_union_left

theorem lsStage_mono_le (X : Set M) : Monotone (lsStage A X) :=
  monotone_nat_of_le_succ (lsStage_mono A X)

/-- **The witness hull**: the substructure generated by all stages. -/
def lsHull (X : Set M) : L.Substructure M :=
  Substructure.closure L (⋃ k, lsStage A X k)

theorem subset_lsHull (X : Set M) : X ⊆ (lsHull A X : Set M) :=
  le_trans (Set.subset_iUnion (lsStage A X) 0) (Substructure.subset_closure (L := L))

/-- The hull's carrier is the union of the stage closures — directedness makes the last
closure redundant. -/
theorem coe_lsHull (X : Set M) :
    (lsHull A X : Set M) = ⋃ k, (Substructure.closure L (lsStage A X k) : Set M) := by
  apply Set.Subset.antisymm
  · intro x hx
    rw [lsHull] at hx
    have hsub : (⋃ k, lsStage A X k)
        ⊆ ⋃ k, (Substructure.closure L (lsStage A X k) : Set M) :=
      Set.iUnion_mono fun k => Substructure.subset_closure (L := L)
    -- the union of the closures is itself (the carrier of) a substructure, by directedness
    have hdir : Directed (· ≤ ·) fun k => Substructure.closure L (lsStage A X k) := by
      intro i j
      exact ⟨max i j, Substructure.closure_mono (lsStage_mono_le A X (le_max_left i j)),
        Substructure.closure_mono (lsStage_mono_le A X (le_max_right i j))⟩
    have hmem := (Substructure.closure_le
      (S := ⨆ k, Substructure.closure L (lsStage A X k))).mpr
      (le_trans hsub (by
        intro y hy
        obtain ⟨k, hk⟩ := Set.mem_iUnion.mp hy
        exact (Substructure.mem_iSup_of_directed hdir).mpr ⟨k, hk⟩)) hx
    obtain ⟨k, hk⟩ := (Substructure.mem_iSup_of_directed hdir).mp hmem
    exact Set.mem_iUnion.mpr ⟨k, hk⟩
  · refine Set.iUnion_subset fun k => ?_
    exact Substructure.closure_mono (Set.subset_iUnion (lsStage A X) k)

/-- Finitely many hull elements lie in a common stage closure. -/
theorem exists_stage_of_tuple {X : Set M} {n : ℕ} (a : Fin n → lsHull A X) :
    ∃ K, ∀ i, (a i : M) ∈ (Substructure.closure L (lsStage A X K) : Set M) := by
  have hmem : ∀ i, ∃ k, (a i : M) ∈ (Substructure.closure L (lsStage A X k) : Set M) := by
    intro i
    have h := (a i).2
    have h2 : (a i : M) ∈ (lsHull A X : Set M) := h
    rw [coe_lsHull A X] at h2
    exact Set.mem_iUnion.mp h2
  choose ks hks using hmem
  refine ⟨Finset.univ.sup ks, fun i => ?_⟩
  exact Substructure.closure_mono
    (lsStage_mono_le A X (Finset.le_sup (Finset.mem_univ i))) (hks i)

/-- **The hull is A-elementary** — the Tarski–Vaught criterion holds by construction. -/
theorem aElementary_lsHull (X : Set M) :
    AElementary A ((lsHull A X).subtype) := by
  refine aElementary_of_tarskiVaught _ ?_
  intro n φ hφ a hex
  obtain ⟨K, hK⟩ := exists_stage_of_tuple A a
  have hwmem : hex.choose ∈ (lsHull A X : Set M) := by
    have h1 : hex.choose ∈ tvWitnessSet A
        ((Substructure.closure L (lsStage A X K) : Set M)) :=
      ⟨n, φ, _, ⟨hφ, hK⟩, hex, rfl⟩
    have h2 : hex.choose ∈ lsStage A X (K + 1) := Set.mem_union_right _ h1
    exact Substructure.subset_closure (L := L) (Set.mem_iUnion.mpr ⟨K + 1, h2⟩)
  exact ⟨⟨hex.choose, hwmem⟩, hex.choose_spec⟩

/-! ## The cardinal bound -/

/-- The per-arity witness suppliers: fragment-controlled bodies paired with tuples from `Y`. -/
def tvSlice (Y : Set M) (n : ℕ) : Type (max u v w) :=
  {q : L.BoundedFormulaω Empty (n + 1) × (Fin n → M) //
    (⟨n, q.1.all⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ A.toSet ∧ ∀ i, q.2 i ∈ Y}

open Classical in
/-- The choice map from a slice: the chosen counterexample, when one exists. -/
noncomputable def tvSliceWitness (Y : Set M) (n : ℕ) : tvSlice A Y n → Option M := fun q =>
  if h : ∃ m' : M, ¬q.1.1.Realize Empty.elim (Fin.snoc q.1.2 m') then some h.choose else none

theorem tvWitnessSet_subset_iUnion (Y : Set M) :
    tvWitnessSet A Y ⊆ ⋃ n : ℕ, Option.some ⁻¹' Set.range (tvSliceWitness A Y n) := by
  rintro m ⟨n, φ, a, ⟨hφ, ha⟩, hex, rfl⟩
  refine Set.mem_iUnion.mpr ⟨n, ⟨⟨(φ, a), hφ, ha⟩, ?_⟩⟩
  show tvSliceWitness A Y n ⟨(φ, a), hφ, ha⟩ = some hex.choose
  exact dite_eq_left hex

/-! Mathlib's heterogeneous-universe lemmas produce the *complementary* lift level: for a set
in `M` they give `lift.{max u v}`, and for language-side data `lift.{w}`. Both land in
`Cardinal.{max u v w}`, but Lean keeps the level expressions distinct, so every bound below is
stated with the uniform `lift.{max u v w}` and converted once through these. -/

section

universe x y

/-- Absorb a `max` into the lift level: `lift.{max y x} #α` and `lift.{y} #α` are the same map
on `Cardinal.{x}`, but Lean does not identify the level expressions. Both directions of the
mismatch below are this one lemma — set-of-`M` data lifted by `max u v`, and language data
lifted by `w`. -/
private theorem lift_mk_umax {α : Type x} :
    Cardinal.lift.{max y x} (Cardinal.mk α) = Cardinal.lift.{y} (Cardinal.mk α) :=
  congrFun Cardinal.lift_umax _

end

omit [L.Structure M] in
theorem mk_tvSlice_le (Y : Set M) (n : ℕ) :
    Cardinal.mk (tvSlice A Y n)
      ≤ max (max Cardinal.aleph0 (Cardinal.lift.{max u v w} (Cardinal.mk Y)))
          (Cardinal.lift.{max u v w} (Cardinal.mk A.toSet)) := by
  set κ := max (max Cardinal.aleph0 (Cardinal.lift.{max u v w} (Cardinal.mk Y)))
    (Cardinal.lift.{max u v w} (Cardinal.mk A.toSet)) with hκ
  have hκinf : Cardinal.aleph0 ≤ κ := le_trans (le_max_left _ _) (le_max_left _ _)
  -- `mk_prod` produces the complementary lift levels; these are the same maps, since
  -- `max (max u v) w` and `max w (max u v)` are the same universe.
  have hAlift : Cardinal.lift.{max u v w} (Cardinal.mk A.toSet)
      = Cardinal.lift.{w} (Cardinal.mk A.toSet) := lift_mk_umax
  have hYlift : Cardinal.lift.{max u v w} (Cardinal.mk Y)
      = Cardinal.lift.{max u v} (Cardinal.mk Y) := lift_mk_umax
  have hinj : Function.Injective (fun q : tvSlice A Y n =>
      ((⟨q.1.1, q.2.1⟩, fun i => ⟨q.1.2 i, q.2.2 i⟩) :
        {φ : L.BoundedFormulaω Empty (n + 1) //
          (⟨n, φ.all⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ A.toSet} × (Fin n → Y))) := by
    intro q r h
    have h1 : q.1.1 = r.1.1 := congrArg (fun p => (p.1 : L.BoundedFormulaω Empty (n + 1))) h
    have h2 : q.1.2 = r.1.2 := funext fun i =>
      congrArg (fun p => (p.2 i : M)) h
    exact Subtype.ext (Prod.ext h1 h2)
  have hφle : Cardinal.mk {φ : L.BoundedFormulaω Empty (n + 1) //
      (⟨n, φ.all⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ A.toSet} ≤ Cardinal.mk A.toSet := by
    refine Cardinal.mk_le_of_injective (f := fun φ => (⟨⟨n, φ.1.all⟩, φ.2⟩ : A.toSet)) ?_
    intro φ ψ h
    have h1 : (⟨n, φ.1.all⟩ : Σ n, L.BoundedFormulaω Empty n) = ⟨n, ψ.1.all⟩ :=
      congrArg Subtype.val h
    have h2 : φ.1.all = ψ.1.all := eq_of_heq (Sigma.mk.injEq .. ▸ h1).2
    exact Subtype.ext (by injection h2)
  have hYle : Cardinal.mk (Fin n → Y) ≤ max Cardinal.aleph0 (Cardinal.mk Y) := by
    have hpow : Cardinal.mk (Fin n → Y) = Cardinal.mk Y ^ (n : Cardinal) := by
      rw [Cardinal.mk_arrow, Cardinal.mk_fin, Cardinal.lift_natCast, Cardinal.lift_uzero]
    rw [hpow]
    calc Cardinal.mk Y ^ (n : Cardinal)
        ≤ (max Cardinal.aleph0 (Cardinal.mk Y)) ^ (n : Cardinal) :=
          Cardinal.power_le_power_right (le_max_right _ _)
      _ ≤ max Cardinal.aleph0 (Cardinal.mk Y) :=
          Cardinal.pow_le (le_max_left _ _) Cardinal.natCast_lt_aleph0
  calc Cardinal.mk (tvSlice A Y n)
      ≤ Cardinal.mk ({φ : L.BoundedFormulaω Empty (n + 1) //
          (⟨n, φ.all⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ A.toSet} × (Fin n → Y)) :=
        Cardinal.mk_le_of_injective hinj
    _ = Cardinal.lift.{w} (Cardinal.mk {φ : L.BoundedFormulaω Empty (n + 1) //
          (⟨n, φ.all⟩ : Σ n, L.BoundedFormulaω Empty n) ∈ A.toSet})
            * Cardinal.lift.{max u v} (Cardinal.mk (Fin n → Y)) := Cardinal.mk_prod _ _
    _ ≤ κ * κ := by
        refine mul_le_mul' ?_ ?_
        · refine le_trans (Cardinal.lift_le.mpr hφle) ?_
          rw [← hAlift]
          exact le_max_right _ _
        · refine le_trans (Cardinal.lift_le.mpr hYle) ?_
          rw [Cardinal.lift_max, Cardinal.lift_aleph0, ← hYlift]
          exact le_max_left _ _
    _ = κ := Cardinal.mul_eq_self hκinf

theorem mk_tvWitnessSet_le (Y : Set M) :
    Cardinal.lift.{max u v w} (Cardinal.mk (tvWitnessSet A Y))
      ≤ max (max Cardinal.aleph0 (Cardinal.lift.{max u v w} (Cardinal.mk Y)))
          (Cardinal.lift.{max u v w} (Cardinal.mk A.toSet)) := by
  rw [lift_mk_umax.{w, max u v}]
  refine le_trans (Cardinal.lift_le.mpr
    (Cardinal.mk_le_mk_of_subset (tvWitnessSet_subset_iUnion A Y))) ?_
  refine FirstOrder.HanfLadder.lift_mk_iUnion_le_of_countable (ι := ℕ)
    (le_trans (le_max_left _ _) (le_max_left _ _)) fun n => ?_
  refine le_trans (Cardinal.lift_le.mpr
    (Cardinal.mk_preimage_of_injective _ _ (Option.some_injective _))) ?_
  refine le_trans ?_ (mk_tvSlice_le A Y n)
  calc Cardinal.lift.{max u v} (Cardinal.mk (Set.range (tvSliceWitness A Y n)))
      = Cardinal.lift.{max u v w} (Cardinal.mk (Set.range (tvSliceWitness A Y n))) :=
        lift_mk_umax.{w, max u v}.symm
    _ ≤ Cardinal.mk (tvSlice A Y n) :=
        (Cardinal.mk_range_le_lift (f := tvSliceWitness A Y n)).trans_eq (Cardinal.lift_id' _)

/-- The substructure-closure bound is lifted into the common universe `max u v w`. Mathlib's
own statement lives in `Cardinal.{max u w}`, so it needs one further lift, and the
function-symbol summand arrives with the complementary level. -/
theorem lift_mk_closure_le (S : Set M) {κ : Cardinal.{max u v w}} (hκ : Cardinal.aleph0 ≤ κ)
    (hS : Cardinal.lift.{max u v w} (Cardinal.mk S) ≤ κ)
    (hF : Cardinal.lift.{max u v w} (Cardinal.mk (Σ n, L.Functions n)) ≤ κ) :
    Cardinal.lift.{max u v w} (Cardinal.mk (Substructure.closure L S : Set M)) ≤ κ := by
  have h := Cardinal.lift_le.{v}.mpr (Substructure.lift_card_closure_le (L := L) (s := S))
  rw [Cardinal.lift_lift, Cardinal.lift_max, Cardinal.lift_aleph0, Cardinal.lift_add,
    Cardinal.lift_lift, Cardinal.lift_lift] at h
  rw [lift_mk_umax.{w, max u v}]
  refine le_trans h (max_le hκ ?_)
  refine le_trans (add_le_add ?_ ?_) (le_of_eq (Cardinal.add_eq_self hκ))
  · rwa [← lift_mk_umax.{w, max u v}]
  · rwa [← lift_mk_umax.{u, max v w}]

/-- The honest per-stage bound. -/
theorem mk_lsStage_le (X : Set M) (k : ℕ) :
    Cardinal.lift.{max u v w} (Cardinal.mk (lsStage A X k))
      ≤ max (max Cardinal.aleph0 (Cardinal.lift.{max u v w} (Cardinal.mk X)))
          (max (Cardinal.lift.{max u v w} (Cardinal.mk A.toSet))
            (Cardinal.lift.{max u v w} (Cardinal.mk (Σ n, L.Functions n)))) := by
  set κ := max (max Cardinal.aleph0 (Cardinal.lift.{max u v w} (Cardinal.mk X)))
    (max (Cardinal.lift.{max u v w} (Cardinal.mk A.toSet))
      (Cardinal.lift.{max u v w} (Cardinal.mk (Σ n, L.Functions n)))) with hκ
  have hκinf : Cardinal.aleph0 ≤ κ := le_trans (le_max_left _ _) (le_max_left _ _)
  have hF : Cardinal.lift.{max u v w} (Cardinal.mk (Σ n, L.Functions n)) ≤ κ :=
    le_trans (le_max_right _ _) (le_max_right _ _)
  induction k with
  | zero => exact le_trans (le_max_right _ _) (le_max_left _ _)
  | succ k ih =>
    have hclk := lift_mk_closure_le (L := L) (lsStage A X k) hκinf ih hF
    refine le_trans (Cardinal.lift_le.mpr (Cardinal.mk_union_le _ _)) ?_
    have hW : Cardinal.lift.{max u v w} (Cardinal.mk (tvWitnessSet A
        ((Substructure.closure L (lsStage A X k) : Set M)))) ≤ κ := by
      refine le_trans (mk_tvWitnessSet_le A _) (max_le (max_le hκinf hclk) ?_)
      exact le_trans (le_max_left _ _) (le_max_right _ _)
    rw [Cardinal.lift_add]
    calc Cardinal.lift.{max u v w} (Cardinal.mk (Substructure.closure L (lsStage A X k) : Set M))
          + Cardinal.lift.{max u v w}
            (Cardinal.mk (tvWitnessSet A ((Substructure.closure L (lsStage A X k) : Set M))))
        ≤ κ + κ := add_le_add hclk hW
      _ = κ := Cardinal.add_eq_self hκinf

/-- **The honest hull bound**: `|N| ≤ max(ℵ₀, |X|, |A|, |Σ Functions|)`. -/
theorem mk_lsHull_le (X : Set M) :
    Cardinal.lift.{max u v w} (Cardinal.mk (lsHull A X))
      ≤ max (max Cardinal.aleph0 (Cardinal.lift.{max u v w} (Cardinal.mk X)))
          (max (Cardinal.lift.{max u v w} (Cardinal.mk A.toSet))
            (Cardinal.lift.{max u v w} (Cardinal.mk (Σ n, L.Functions n)))) := by
  set κ := max (max Cardinal.aleph0 (Cardinal.lift.{max u v w} (Cardinal.mk X)))
    (max (Cardinal.lift.{max u v w} (Cardinal.mk A.toSet))
      (Cardinal.lift.{max u v w} (Cardinal.mk (Σ n, L.Functions n)))) with hκ
  have hκinf : Cardinal.aleph0 ≤ κ := le_trans (le_max_left _ _) (le_max_left _ _)
  have hF : Cardinal.lift.{max u v w} (Cardinal.mk (Σ n, L.Functions n)) ≤ κ :=
    le_trans (le_max_right _ _) (le_max_right _ _)
  have hunion : Cardinal.lift.{max u v w} (Cardinal.mk (⋃ k, lsStage A X k)) ≤ κ :=
    FirstOrder.HanfLadder.lift_mk_iUnion_le_of_countable (ι := ℕ) hκinf (mk_lsStage_le A X)
  exact lift_mk_closure_le (L := L) _ hκinf hunion hF

/-- **Genuine downward Löwenheim–Skolem for fragments** (issue #13 unit 5): every `X ⊆ M` is
contained in an A-elementary substructure of size at most `max(ℵ₀, |X|, |A|, |Σ Functions|)` —
the honest bound; only function symbols enlarge the hull beyond the fragment's witnesses. -/
theorem exists_aElementary_substructure (A : Fragment L) (X : Set M) :
    ∃ N : L.Substructure M, X ⊆ (N : Set M) ∧ AElementary A N.subtype ∧
      Cardinal.lift.{max u v w} (Cardinal.mk N)
        ≤ max (max Cardinal.aleph0 (Cardinal.lift.{max u v w} (Cardinal.mk X)))
            (max (Cardinal.lift.{max u v w} (Cardinal.mk A.toSet))
              (Cardinal.lift.{max u v w} (Cardinal.mk (Σ n, L.Functions n)))) :=
  ⟨lsHull A X, subset_lsHull A X, aElementary_lsHull A X, mk_lsHull_le A X⟩

/-- The same-universe form, for a language and a structure that already share one universe: the
lifts are then all identities, so this is the statement without the universe bookkeeping. -/
theorem exists_aElementary_substructure_of_eq_univ {L : Language.{u, u}} {M : Type u}
    [L.Structure M] (A : Fragment L) (X : Set M) :
    ∃ N : L.Substructure M, X ⊆ (N : Set M) ∧ AElementary A N.subtype ∧
      Cardinal.mk N ≤ max (max Cardinal.aleph0 (Cardinal.mk X))
        (max (Cardinal.mk A.toSet) (Cardinal.mk (Σ n, L.Functions n))) := by
  obtain ⟨N, hXN, hAe, hcard⟩ := exists_aElementary_substructure A X
  exact ⟨N, hXN, hAe, by simpa using hcard⟩

/-- **The countable corollary** (Marker, Theorem 1.22 second half — what #17 consumes):
countable data yields a countable A-elementary substructure. -/
theorem exists_countable_aElementary_substructure (A : Fragment L) {X : Set M}
    (hX : X.Countable) (hA : A.toSet.Countable)
    [hF : Countable (Σ n, L.Functions n)] :
    ∃ N : L.Substructure M, X ⊆ (N : Set M) ∧ AElementary A N.subtype ∧ Countable N := by
  obtain ⟨N, hXN, hAe, hcard⟩ := exists_aElementary_substructure A X
  refine ⟨N, hXN, hAe, ?_⟩
  rw [← Cardinal.mk_le_aleph0_iff]
  refine Cardinal.lift_le_aleph0.{w, max u v w}.mp
    (le_trans hcard (max_le (max_le le_rfl ?_) (max_le ?_ ?_)))
  · have := hX.to_subtype
    exact Cardinal.lift_le_aleph0.mpr Cardinal.mk_le_aleph0
  · have := hA.to_subtype
    exact Cardinal.lift_le_aleph0.mpr Cardinal.mk_le_aleph0
  · exact Cardinal.lift_le_aleph0.mpr Cardinal.mk_le_aleph0

/-! ## Universe regression

These instantiate the hull construction and its cardinal bound where the language's two universes
and the structure's universe are pairwise distinct, and at the same-universe specialization.
They are compiled, so they fail if the file is ever reconstrained;
the `variable` block alone would not catch that, since a `Language.{u, v}` binder can still be
silently pinned by a downstream lemma. -/

example {L' : Language.{1, 2}} {M' : Type 3} [L'.Structure M'] (A : Fragment L') (X : Set M') :
    ∃ N : L'.Substructure M', X ⊆ (N : Set M') ∧ AElementary A N.subtype ∧
      Cardinal.lift.{3} (Cardinal.mk N)
        ≤ max (max Cardinal.aleph0 (Cardinal.lift.{3} (Cardinal.mk X)))
            (max (Cardinal.lift.{3} (Cardinal.mk A.toSet))
              (Cardinal.lift.{3} (Cardinal.mk (Σ n, L'.Functions n)))) :=
  exists_aElementary_substructure A X

example {L' : Language.{0, 0}} {M' : Type} [L'.Structure M'] (A : Fragment L') (X : Set M') :
    ∃ N : L'.Substructure M', X ⊆ (N : Set M') ∧ AElementary A N.subtype ∧
      Cardinal.mk N ≤ max (max Cardinal.aleph0 (Cardinal.mk X))
        (max (Cardinal.mk A.toSet) (Cardinal.mk (Σ n, L'.Functions n))) :=
  exists_aElementary_substructure_of_eq_univ A X

end Language

end FirstOrder

end

end _Consolidated_004

-- Source: InfinitaryLogic.ModelTheory.PCClass
section _Consolidated_005

/-!
# The abstract PC-class membership predicate (issue #10, Unit 4)

`PCMem g Θ M` — a structure `M` for the base language `L` is in the projective class of an
`L'`-sentence `Θ` along `g : L →ᴸ L'` iff **`M` itself** (same carrier) expands to an
`L'`-structure modelling `Θ`.  This is Marker's `PC_{ω₁ω}` notion (Corollary 4.22): membership
is existence of a *same-carrier* expansion, enforced here by `LHom.IsExpansionOn`.

Deliberately language-generic and free of any nonemptiness assumption; the López–Escobar
specialization (`baseGraphEmb`, code compatibility) lives in `Methods/LopezEscobar/PCMem.lean`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

variable {L : Language.{u, v}} {L' : Language.{u', v'}}

/-- **Projective-class membership**: `M` (as an `L`-structure) expands, on the same carrier, to
an `L'`-structure satisfying `Θ`.  No nonemptiness is built in. -/
def PCMem (g : L →ᴸ L') (Θ : L'.Sentenceω) (M : Type*) [L.Structure M] : Prop :=
  ∃ S' : L'.Structure M, @LHom.IsExpansionOn L L' g M _ S' ∧ @Sentenceω.Realize L' Θ M S'

end FirstOrder.Language

end

end _Consolidated_005
