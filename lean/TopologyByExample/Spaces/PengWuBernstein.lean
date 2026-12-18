/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.CompleteLattice.Basic
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Order.IntermediateValue
public import TopologyByExample.Spaces.PengWuVec
public import TopologyByExample.Theorems.CrookedPlaneRefinement
public import TopologyByExample.Theorems.EllentuckCountableMetacompactness
public import TopologyByExample.Theorems.LeafBundle006
public import TopologyByExample.Theorems.LindelofCharacterBound
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.MillerStageCurves
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.SparseTwin023

/-!
# A Bernstein subspace of the meagre Peng–Wu vector space

A Bernstein subset `carrier` of `PengWuVec.Meagre` meeting every closed subset of cardinality
continuum uncountably many times and missing every such set at least once.

As a subspace of `PengWuVec.Meagre`, it inherits hereditary Lindelöfness and the
Fréchet–Urysohn property. Avoiding continuum-sized closed sets kills all nonconstant paths
and forces every compact subset to be totally disconnected (ruling out σ-compactness),
while meeting every continuum-sized closed set uncountably often makes every basic open box
remain connected after deleting any countable set, yielding connectedness, local
connectedness, and the failure of countable dispersion sets.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open scoped TopologyByExample Uniformity

namespace TopologyByExample.PengWuBernstein

private abbrev Ω := OmegaOne
private abbrev Coord := Ω ⊕ ℕ ⊕ ℕ

private def embed (x : PengWuVec.Meagre) : Coord → ℝ
  | .inl α => x.1.val α
  | .inr (.inl n) => x.2.1 n
  | .inr (.inr n) => x.2.2.val n

private theorem isInducing_embed : IsInducing embed := by
  let raw : PengWuVec.Meagre → (Ω → ℝ) × (ℕ → ℝ) × (ℕ → ℝ) := fun x ↦ (x.1.val, x.2.1, x.2.2.val)
  let proj : (Coord → ℝ) → (Ω → ℝ) × (ℕ → ℝ) × (ℕ → ℝ) := fun f ↦
    (fun α ↦ f (Sum.inl α), fun n ↦ f (Sum.inr (Sum.inl n)), fun n ↦ f (Sum.inr (Sum.inr n)))
  have hraw : IsInducing raw :=
    IsInducing.subtypeVal.prodMap (IsInducing.id.prodMap IsInducing.subtypeVal)
  have hproj : Continuous proj :=
    (continuous_pi fun α ↦ continuous_apply (Sum.inl α)).prodMk
      ((continuous_pi fun n ↦ continuous_apply (Sum.inr (Sum.inl n))).prodMk
        (continuous_pi fun n ↦ continuous_apply (Sum.inr (Sum.inr n))))
  have hemb : Continuous embed := continuous_pi fun c ↦ by
    rcases c with α | n | n
    · exact (continuous_apply α).comp (continuous_subtypeVal.comp continuous_fst)
    · exact (continuous_apply n).comp (continuous_fst.comp continuous_snd)
    · exact (continuous_apply n).comp
        (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))
  exact IsInducing.of_comp hemb hproj hraw

private theorem embed_injective : Function.Injective embed := by
  intro x y h
  refine Prod.ext (Subtype.ext (funext fun α ↦ congrFun h (.inl α)))
    (Prod.ext (funext fun n ↦ congrFun h (.inr (.inl n)))
      (Subtype.ext (funext fun n ↦ congrFun h (.inr (.inr n)))))

private abbrev BoxCode := List (Coord × ℚ × ℚ)

private def box (l : BoxCode) : Set PengWuVec.Meagre :=
  ⋂ p ∈ l, {x : PengWuVec.Meagre | (p.2.1 : ℝ) < embed x p.1 ∧ embed x p.1 < (p.2.2 : ℝ)}

private theorem isOpen_box (l : BoxCode) : IsOpen (box l) := by
  have heq : box l = ⋂ p ∈ l.toFinset,
      {x : PengWuVec.Meagre | (p.2.1 : ℝ) < embed x p.1 ∧ embed x p.1 < (p.2.2 : ℝ)} := by
    ext x
    simp only [box, mem_iInter, mem_ofPred_eq, Prod.forall, Sum.forall, List.mem_toFinset]
  rw [heq]
  refine isOpen_biInter_finset fun p _ ↦ ?_
  have hc : Continuous (fun x : PengWuVec.Meagre ↦ embed x p.1) :=
    (continuous_apply p.1).comp isInducing_embed.continuous
  exact (isOpen_lt continuous_const hc).inter (isOpen_lt hc continuous_const)

private theorem exists_box_subset {U : Set PengWuVec.Meagre} (hU : IsOpen U)
    {x : PengWuVec.Meagre} (hx : x ∈ U) :
    ∃ l : BoxCode, x ∈ box l ∧ box l ⊆ U := by
  obtain ⟨W, hWo, rfl⟩ := isInducing_embed.isOpen_iff.mp hU
  obtain ⟨F, V, hV, hFV⟩ := isOpen_pi_iff.mp hWo (embed x) hx
  have hq : ∀ c ∈ F, ∃ q₁ q₂ : ℚ, (q₁ : ℝ) < embed x c ∧ embed x c < (q₂ : ℝ) ∧
      Ioo (q₁ : ℝ) (q₂ : ℝ) ⊆ V c := by
    intro c hc
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hV c hc).1 (embed x c) (hV c hc).2
    obtain ⟨q₁, hq₁l, hq₁r⟩ := exists_rat_btwn (sub_lt_self (embed x c) hε)
    obtain ⟨q₂, hq₂l, hq₂r⟩ := exists_rat_btwn (lt_add_of_pos_right (embed x c) hε)
    refine ⟨q₁, q₂, hq₁r, hq₂l, fun y hy ↦ hball ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [hy.1, hy.2]
  choose q₁ q₂ hq₁ hq₂ hsub using hq
  let l : BoxCode := F.attach.toList.map fun ⟨c, hc⟩ ↦ (c, q₁ c hc, q₂ c hc)
  refine ⟨l, ?_, ?_⟩
  · simp only [box, mem_iInter, mem_ofPred_eq]
    intro p hp
    obtain ⟨⟨c, hc⟩, _, rfl⟩ := List.mem_map.mp hp
    exact ⟨hq₁ c hc, hq₂ c hc⟩
  · intro y hy
    apply hFV
    intro c hc
    simp only [box, mem_iInter, mem_ofPred_eq] at hy
    have hmem : (c, q₁ c hc, q₂ c hc) ∈ l :=
      List.mem_map.mpr ⟨⟨c, hc⟩, Finset.mem_toList.mpr (Finset.mem_attach _ _), rfl⟩
    exact hsub c hc (hy _ hmem)

private theorem mk_boxCode_le : #BoxCode ≤ 𝔠 := by
  have hω : #Ω = aleph 1 := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hCoord : #Coord ≤ 𝔠 := by
    simp only [mk_sum, lift_id, hω, mk_nat]
    calc aleph 1 + (ℵ₀ + ℵ₀) ≤ 𝔠 + (𝔠 + 𝔠) :=
          add_le_add aleph_one_le_continuum (add_le_add aleph0_le_continuum aleph0_le_continuum)
      _ = 𝔠 := by rw [add_eq_self aleph0_le_continuum, add_eq_self aleph0_le_continuum]
  have hItem : #(Coord × ℚ × ℚ) ≤ 𝔠 := by
    simp only [mk_prod, lift_id, mk_denumerable (α := ℚ)]
    calc #Coord * (ℵ₀ * ℵ₀) ≤ 𝔠 * (𝔠 * 𝔠) :=
          mul_le_mul' hCoord (mul_le_mul' aleph0_le_continuum aleph0_le_continuum)
      _ = 𝔠 := by rw [mul_eq_self aleph0_le_continuum, mul_eq_self aleph0_le_continuum]
  exact (mk_list_le_max _).trans (max_le aleph0_le_continuum hItem)

private theorem mk_isClosed_le : #{F : Set PengWuVec.Meagre // IsClosed F} ≤ 𝔠 := by
  have hOpen : #{U : Set PengWuVec.Meagre // IsOpen U} ≤ 𝔠 := by
    let decode : (ℕ → Option BoxCode) → Set PengWuVec.Meagre := fun f ↦
      ⋃ n, match f n with | none => ∅ | some l => box l
    have hsurj : ∀ U : {U : Set PengWuVec.Meagre // IsOpen U},
        ∃ f : ℕ → Option BoxCode, decode f = U.val := by
      rintro ⟨U, hU⟩
      let S : Set BoxCode := {l | box l ⊆ U}
      have hcov : U ⊆ ⋃ l ∈ S, box l := by
        intro x hx
        obtain ⟨l, hxl, hsub⟩ := exists_box_subset hU hx
        exact mem_biUnion hsub hxl
      have hL : IsLindelof U := PengWuVec.meagre_hereditary.isLindelof U
      obtain ⟨T, hTS, hTcnt, hTcov⟩ := hL.elim_countable_subcover_image
        (fun l _ ↦ isOpen_box l) hcov
      by_cases hTne : T.Nonempty
      · obtain ⟨g, hg⟩ := hTcnt.exists_eq_range hTne
        refine ⟨fun n ↦ some (g n), subset_antisymm ?_ ?_⟩
        · intro x hx
          obtain ⟨n, hn⟩ := mem_iUnion.mp hx
          exact hTS (hg ▸ mem_range_self n) hn
        · intro x hx
          obtain ⟨l, hlT, hxl⟩ := mem_iUnion₂.mp (hTcov hx)
          obtain ⟨n, rfl⟩ := hg ▸ hlT
          exact mem_iUnion.mpr ⟨n, hxl⟩
      · rw [not_nonempty_iff_eq_empty] at hTne
        have hUempty : U = ∅ := eq_empty_of_subset_empty (hTcov.trans (by simp [hTne]))
        exact ⟨fun _ ↦ none, by simp [decode, hUempty]⟩
    have hcard : #{U : Set PengWuVec.Meagre // IsOpen U} ≤ #(ℕ → Option BoxCode) := by
      classical
      refine mk_le_of_surjective (f := fun f : ℕ → Option BoxCode ↦
        if h : IsOpen (decode f) then ⟨decode f, h⟩ else ⟨∅, isOpen_empty⟩) ?_
      intro U
      obtain ⟨f, hf⟩ := hsurj U
      refine ⟨f, ?_⟩
      have ho : IsOpen (decode f) := hf ▸ U.property
      simp only [dite_eq_left ho]
      exact Subtype.ext hf
    refine hcard.trans ?_
    rw [mk_pi, Cardinal.prod_const, lift_id, mk_nat, mk_option, lift_id]
    have hopt : #BoxCode + 1 ≤ 𝔠 :=
      (add_le_add mk_boxCode_le one_le_aleph0).trans continuum_add_aleph0.le
    calc (#BoxCode + 1) ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := power_le_power_right hopt
      _ = 𝔠 := by rw [← two_power_aleph0, ← power_mul, mul_eq_self le_rfl]
  have hbij : Function.Injective (fun F : {F : Set PengWuVec.Meagre // IsClosed F} ↦
      (⟨F.valᶜ, F.property.isOpen_compl⟩ : {U : Set PengWuVec.Meagre // IsOpen U})) := by
    intro F G h
    exact Subtype.ext (compl_injective (congrArg Subtype.val h))
  exact (mk_le_of_injective hbij).trans hOpen

/-- Closed subsets of `PengWuVec.Meagre` of cardinality continuum. -/
abbrev BigClosed := {F : Set PengWuVec.Meagre // IsClosed F ∧ #F = 𝔠}

/-- There are continuum many pairs of a continuum-sized closed set and a countable ordinal. -/
theorem mk_bigClosed_prod_omega_eq : #(BigClosed × OmegaOne) = 𝔠 := by
  apply le_antisymm
  · have h1 : #BigClosed ≤ #{F : Set PengWuVec.Meagre // IsClosed F} :=
      mk_le_of_injective (f := fun F : BigClosed ↦ (⟨F.val, F.property.1⟩ :
          {F : Set PengWuVec.Meagre // IsClosed F}))
        fun _ _ h ↦ Subtype.ext
          (congrArg (fun x : {F : Set PengWuVec.Meagre // IsClosed F} ↦ x.val) h)
    have hω : #Ω = aleph 1 := by
      change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [mk_prod, lift_id, lift_id, hω]
    calc #BigClosed * aleph 1 ≤ 𝔠 * 𝔠 :=
          mul_le_mul' (h1.trans mk_isClosed_le) aleph_one_le_continuum
      _ = 𝔠 := continuum_mul_self
  · let slice (r : ℝ) : Set PengWuVec.Meagre :=
      range fun t : unitInterval ↦
        ((0 : PengWuVec.Space), fun n ↦ if n = 0 then r else (t : ℝ), (0 : PengWuVec.FinSupp))
    have hslice_closed (r : ℝ) : IsClosed (slice r) := by
      refine (isCompact_range ?_).isClosed
      exact continuous_const.prodMk ((continuous_pi fun n ↦ by
        by_cases hn : n = 0
        · simpa only [hn, ↓reduceIte] using continuous_const
        · simpa [hn] using continuous_subtypeVal).prodMk continuous_const)
    have hslice_card (r : ℝ) : #(slice r) = 𝔠 := by
      apply le_antisymm ((mk_set_le (slice r)).trans PengWuVec.meagre_card_eq.le)
      have hI : #unitInterval = 𝔠 := by rw [unitInterval, Cardinal.mk_Icc_real zero_lt_one]
      rw [← hI]
      refine mk_le_of_injective (f := fun t : unitInterval ↦
        (⟨(0, fun n ↦ if n = 0 then r else (t : ℝ), 0), mem_range_self t⟩ : slice r)) ?_
      intro s t heq
      have h1 := congrFun (congrArg (fun z : PengWuVec.Meagre ↦ z.2.1) (congrArg Subtype.val heq)) 1
      simpa only using Subtype.ext h1
    let emb : ℝ → BigClosed × Ω := fun r ↦ (⟨slice r, hslice_closed r, hslice_card r⟩, ⊥)
    have hinj : Function.Injective emb := by
      intro r₁ r₂ heq
      have hset : slice r₁ = slice r₂ := congrArg (fun p : BigClosed × Ω ↦ p.1.val) heq
      have hmem : ((0 : PengWuVec.Space), fun n ↦ if n = 0 then r₁ else (0 : ℝ),
          (0 : PengWuVec.FinSupp)) ∈ slice r₂ :=
        hset ▸ ⟨0, rfl⟩
      obtain ⟨t, ht⟩ := hmem
      simpa only [
          ↓reduceIte] using (congrFun (congrArg (fun z : PengWuVec.Meagre ↦ z.2.1) ht) 0).symm
    simpa only [mk_real] using mk_le_of_injective hinj

/-- Bijection between `BernsteinRecursion.Index` and `BigClosed × OmegaOne`. -/
def enum : BernsteinRecursion.Index ≃ BigClosed × OmegaOne :=
  (Cardinal.eq.mp (BernsteinRecursion.cardinal_index.trans mk_bigClosed_prod_omega_eq.symm)).some

/-- The family of continuum-sized closed targets indexed by `BernsteinRecursion.Index`. -/
def targets (a : BernsteinRecursion.Index) : Set PengWuVec.Meagre := (enum a).1.val

/-- Every target has cardinality continuum. -/
theorem targets_card (a : BernsteinRecursion.Index) : #(targets a) = 𝔠 :=
  (enum a).1.property.2

/-- The Bernstein carrier inside `PengWuVec.Meagre`. -/
def carrier : Set PengWuVec.Meagre :=
  range (fun a ↦ (BernsteinRecursion.pairs targets targets_card a).1)

/-- The Bernstein subspace of `PengWuVec.Meagre`. -/
abbrev Space := ↥carrier

private theorem meets_uncountably {F : Set PengWuVec.Meagre} (hFc : IsClosed F) (hFcard : #F = 𝔠) :
    ¬(F ∩ carrier).Countable := by
  intro hcnt
  let B : BigClosed := ⟨F, hFc, hFcard⟩
  let idx : Ω → BernsteinRecursion.Index := fun α ↦ enum.symm (B, α)
  let emb : Ω → ↥(F ∩ carrier) := fun α ↦
    ⟨(BernsteinRecursion.pairs targets targets_card (idx α)).1,
      by
        have hmem := (BernsteinRecursion.pairs_spec targets targets_card (idx α)).1
        simpa only [targets, idx, Equiv.apply_symm_apply] using hmem,
      mem_range_self (idx α)⟩
  have hinj : Function.Injective emb := by
    intro α β heq
    have hp := BernsteinRecursion.first_injective targets targets_card (congrArg Subtype.val heq)
    have he := congrArg (fun a ↦ (enum a).2) hp
    simpa only [idx, Equiv.apply_symm_apply] using he
  have hle : #Ω ≤ #(↥(F ∩ carrier)) := mk_le_of_injective hinj
  have hω : #Ω = aleph 1 := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hle0 : #(↥(F ∩ carrier)) ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hcnt
  exact aleph0_lt_aleph_one.not_ge (hω ▸ hle.trans hle0)

private theorem meets_compl {F : Set PengWuVec.Meagre} (hFc : IsClosed F) (hFcard : #F = 𝔠) :
    (F ∩ carrierᶜ).Nonempty := by
  let a := enum.symm (⟨F, hFc, hFcard⟩, ⊥)
  refine ⟨(BernsteinRecursion.pairs targets targets_card a).2, ?_, ?_⟩
  · have hmem := (BernsteinRecursion.pairs_spec targets targets_card a).2.1
    simpa only [targets, a, Equiv.apply_symm_apply] using hmem
  · exact disjoint_left.mp (BernsteinRecursion.disjoint_ranges targets targets_card).symm
      (mem_range_self a)

private theorem card_closed_interval_sub {U : Set PengWuVec.Meagre} (hU : IsOpen U)
    (hUne : U.Nonempty) :
    ∃ F : Set PengWuVec.Meagre, F ⊆ U ∧ IsClosed F ∧ #F = 𝔠 := by
  obtain ⟨x, hx⟩ := hUne
  obtain ⟨l, hxl, hsub⟩ := exists_box_subset hU hx
  let N : ℕ := (l.map fun p ↦ match p.1 with | .inr (.inl n) => n + 1 | _ => 0).foldr max 0
  have hN : ∀ p ∈ l, p.1 ≠ .inr (.inl N) := by
    intro p hp heq
    have hle : (match p.1 with | .inr (.inl n) => n + 1 | _ => 0) ≤ N := by
      clear heq hxl hsub
      induction l with
      | nil => cases hp
      | cons a t ih =>
        rcases List.mem_cons.mp hp with rfl | hpt
        · exact le_max_left _ _
        · exact (ih hpt).trans (le_max_right _ _)
    simp only [heq, add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero] at hle
  let γ : unitInterval → PengWuVec.Meagre := fun t ↦
    (x.1, fun n ↦ if n = N then (t : ℝ) else x.2.1 n, x.2.2)
  have hγc : Continuous γ :=
    continuous_const.prodMk ((continuous_pi fun n ↦ by
      by_cases hn : n = N
      · simpa only [hn, ↓reduceIte] using continuous_subtypeVal
      · simpa [hn] using continuous_const).prodMk continuous_const)
  have hγsub : range γ ⊆ U := by
    rintro _ ⟨t, rfl⟩
    apply hsub
    simp only [box, mem_iInter, mem_ofPred_eq] at hxl ⊢
    intro p hp
    have hval : embed (γ t) p.1 = embed x p.1 := by
      cases hc : p.1 with
      | inl α => rfl
      | inr r =>
        cases r with
        | inl n =>
          have hn : n ≠ N := fun h ↦ hN p hp (hc.trans (by rw [h]))
          simp only [embed, hn, ↓reduceIte, γ]
        | inr n => rfl
    rw [hval]
    exact hxl p hp
  have hγinj : Function.Injective γ := by
    intro s t heq
    have h1 := congrFun (congrArg (fun z : PengWuVec.Meagre ↦ z.2.1) heq) N
    simp only [γ, ↓reduceIte] at h1
    exact Subtype.ext h1
  refine ⟨range γ, hγsub, (isCompact_range hγc).isClosed, ?_⟩
  have h1 : #unitInterval ≤ #(range γ) :=
    mk_le_of_injective (f := fun t : unitInterval ↦ (⟨γ t, mem_range_self t⟩ : range γ))
      fun _ _ h ↦ hγinj (congrArg Subtype.val h)
  have h2 : #(range γ) ≤ 𝔠 := (mk_set_le _).trans PengWuVec.meagre_card_eq.le
  have hI : #unitInterval = 𝔠 := by
    rw [unitInterval, Cardinal.mk_Icc_real zero_lt_one]
  exact le_antisymm h2 (hI ▸ h1)

private theorem dense_carrier : Dense carrier := by
  rw [dense_iff_inter_open]
  intro U hU hUne
  obtain ⟨F, hFU, hFc, hFcard⟩ := card_closed_interval_sub hU hUne
  have hunc := meets_uncountably hFc hFcard
  obtain ⟨x, hxF, hxC⟩ : (F ∩ carrier).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hunc (h ▸ countable_empty)
  exact ⟨x, hFU hxF, hxC⟩

instance : Nonempty Space := by
  obtain ⟨x, _, hxC⟩ := dense_iff_inter_open.mp dense_carrier univ isOpen_univ ⟨0, trivial⟩
  exact ⟨⟨x, hxC⟩⟩

/-- `Space` is hereditarily Lindelöf. -/
theorem hereditary : HereditarilyLindelofSpace Space := by
  have : HereditarilyLindelofSpace PengWuVec.Meagre := PengWuVec.meagre_hereditary
  exact ⟨fun s _ ↦ IsInducing.subtypeVal.isLindelof_iff.mpr
    (PengWuVec.meagre_hereditary.isLindelof (Subtype.val '' s))⟩

/-- `Space` is Fréchet–Urysohn. -/
theorem frechet : FrechetUrysohnSpace Space := by
  have : FrechetUrysohnSpace PengWuVec.Meagre := PengWuVec.meagre_frechet
  exact IsInducing.subtypeVal.frechetUrysohnSpace

/-- `Space` is not separable. -/
theorem not_separable : ¬SeparableSpace Space := by
  intro h
  obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
  choose bound hbound using fun x : Space ↦ PengWuVec.bounded_support x.val.1
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (hDc.image bound)
  let V : Set PengWuVec.Meagre := {y : PengWuVec.Meagre | y.1.val γ ≠ 0}
  have hVo : IsOpen V :=
    isOpen_ne.preimage ((continuous_apply γ).comp (continuous_subtypeVal.comp continuous_fst))
  have hVne : V.Nonempty := ⟨(PengWuVec.gen (Order.succ γ), 0, 0),
    PengWu.generator_ne (Order.lt_succ γ)⟩
  obtain ⟨x, hxV, hxC⟩ := dense_iff_inter_open.mp dense_carrier V hVo hVne
  have hmem : (⟨x, hxC⟩ : Space) ∈ closure D := hDd ⟨x, hxC⟩
  have hVo' : IsOpen (Subtype.val ⁻¹' V : Set Space) := hVo.preimage continuous_subtypeVal
  obtain ⟨y, hyV, hyD⟩ := mem_closure_iff.mp hmem _ hVo' hxV
  exact hyV (hbound y γ (hγ (mem_image_of_mem bound hyD)))

/-- `Space` is not first countable. -/
theorem not_firstCountable : ¬FirstCountableTopology Space := by
  intro hfc
  obtain ⟨x⟩ := (inferInstance : Nonempty Space)
  obtain ⟨u, _, hu⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  have hW : ∀ n, ∃ W : Set PengWuVec.Meagre, IsOpen W ∧ x.val ∈ W ∧ Subtype.val ⁻¹' W ⊆ u n := by
    intro n
    obtain ⟨U, hUu, hUo, hxU⟩ := mem_nhds_iff.mp (hu.mem_of_mem trivial)
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
    exact ⟨W, hWo, hxU, hUu⟩
  choose W hWo hxW hWu using hW
  have hbasis_x : (𝓝 x.val).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ closure (W n)) := by
    refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨n, _, hsub⟩ ↦ ?_⟩⟩
    · obtain ⟨K, ⟨hKn, hKc⟩, hKt⟩ := (closed_nhds_basis x.val).mem_iff.mp ht
      obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.mp hKn
      have hU' : Subtype.val ⁻¹' U ∈ 𝓝 x := (hUo.preimage continuous_subtypeVal).mem_nhds hxU
      obtain ⟨n, hn⟩ := hu.mem_iff.mp hU'
      refine ⟨n, trivial, ?_⟩
      have hsub : W n ∩ carrier ⊆ U := by
        rintro z ⟨hzW, hzC⟩
        exact hn (hWu n (show (⟨z, hzC⟩ : Space) ∈ Subtype.val ⁻¹' W n from hzW))
      have hclW : W n ⊆ closure (W n ∩ carrier) := by
        intro z hzW
        rw [mem_closure_iff]
        intro O hOo hzO
        obtain ⟨w, ⟨hwO, hwW⟩, hwC⟩ := dense_iff_inter_open.mp dense_carrier (O ∩ W n)
          (hOo.inter (hWo n)) ⟨z, hzO, hzW⟩
        exact ⟨w, hwO, hwW, hwC⟩
      exact (closure_minimal (hclW.trans (closure_mono hsub)) isClosed_closure).trans
        ((closure_minimal hUK hKc).trans hKt)
    · exact Filter.mem_of_superset ((hWo n).mem_nhds (hxW n)) (subset_closure.trans hsub)
  have hcg_x : (𝓝 x.val).IsCountablyGenerated := hbasis_x.isCountablyGenerated
  have hfc_amb : FirstCountableTopology PengWuVec.Meagre := by
    constructor
    intro y
    let h := Homeomorph.addRight (y - x.val)
    have hmap : Filter.map h (𝓝 x.val) = 𝓝 y := by
      have : h x.val = y := by simp only [Homeomorph.coe_addRight, add_sub_cancel, h]
      rw [← this, h.map_nhds_eq]
    rw [← hmap]
    infer_instance
  let : UniformSpace PengWuVec.Meagre := IsTopologicalAddGroup.rightUniformSpace PengWuVec.Meagre
  have : (𝓤 PengWuVec.Meagre).IsCountablyGenerated := by
    have heq : 𝓤 PengWuVec.Meagre = comap (fun p : PengWuVec.Meagre × PengWuVec.Meagre ↦ p.2 - p.1)
        (𝓝 0) := rfl
    rw [heq]
    infer_instance
  let : PseudoMetricSpace PengWuVec.Meagre := UniformSpace.pseudoMetricSpace PengWuVec.Meagre
  have hL : IsLindelof (univ : Set PengWuVec.Meagre) :=
    PengWuVec.meagre_hereditary.isLindelof univ
  have hsep : SeparableSpace PengWuVec.Meagre := by
    have hcov : ∀ n : ℕ, ∃ S : Set PengWuVec.Meagre, S.Countable ∧
        (univ : Set PengWuVec.Meagre) ⊆ ⋃ a ∈ S, Metric.ball a (1 / ((n : ℝ) + 1)) := by
      intro n
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      obtain ⟨S, _, hSc, hScov⟩ := hL.elim_countable_subcover_image
        (fun a (_ : a ∈ (univ : Set PengWuVec.Meagre)) ↦ Metric.isOpen_ball)
        (fun y _ ↦ mem_biUnion (mem_univ y) (Metric.mem_ball_self hpos))
      exact ⟨S, hSc, hScov⟩
    choose S hSc hScov using hcov
    refine ⟨⟨⋃ n, S n, countable_iUnion hSc, fun y ↦ ?_⟩⟩
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨a, haS, hya⟩ := mem_iUnion₂.mp (hScov n (mem_univ y))
    exact ⟨a, mem_iUnion.mpr ⟨n, haS⟩, (Metric.mem_ball.mp hya).trans hn⟩
  exact PengWuVec.meagre_not_separable hsep

/-- `Space` is meagre in itself. -/
theorem isMeagre : IsMeagre (univ : Set Space) := by
  let C (N : ℕ) : Set Space := {x | ∀ n ≥ N, x.val.2.2.val n = 0}
  have hcov : (univ : Set Space) = ⋃ N, C N := by
    ext x
    simp only [mem_univ, mem_iUnion, C, mem_ofPred_eq, true_iff]
    exact x.val.2.2.property
  rw [hcov]
  refine isMeagre_iUnion fun N ↦ ?_
  have hcl : IsClosed (C N) := by
    have heq : C N = ⋂ (n : ℕ) (_ : n ≥ N), {x : Space | x.val.2.2.val n = 0} := by
      ext x; simp only [ge_iff_le, mem_ofPred_eq, mem_iInter, C]
    rw [heq]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply n).comp (continuous_subtypeVal.comp
        (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)))) continuous_const
  apply IsNowhereDense.isMeagre
  rw [IsNowhereDense, hcl.closure_eq, eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨U, hUC, hUo, hxU⟩ := mem_interior.mp hx
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
  obtain ⟨l, hxl, hsub⟩ := exists_box_subset hWo hxU
  let m : ℕ := max N ((l.map fun p ↦ match p.1 with | .inr (.inr n) => n + 1 | _ => 0).foldr max 0)
  have hm : ∀ p ∈ l, p.1 ≠ .inr (.inr m) := by
    intro p hp heq
    have hle : (match p.1 with | .inr (.inr n) => n + 1 | _ => 0) ≤ m := by
      refine le_trans ?_ (le_max_right N _)
      clear heq hxl hsub
      induction l with
      | nil => cases hp
      | cons a t ih =>
        rcases List.mem_cons.mp hp with rfl | hpt
        · exact le_max_left _ _
        · exact (ih hpt).trans (le_max_right _ _)
    simp only [heq, add_le_iff_nonpos_right, nonpos_iff_eq_zero, one_ne_zero] at hle
  let g : ℕ → ℝ := fun n ↦ if n = m then 1 else x.val.2.2.val n
  have hgmem : g ∈ PengWuVec.finSupp := by
    obtain ⟨K, hK⟩ := x.val.2.2.property
    refine ⟨max K (m + 1), fun n hn ↦ ?_⟩
    have hnm : n ≠ m := Nat.ne_of_gt (lt_of_lt_of_le (Nat.lt_succ_self m)
      ((le_max_right K (m + 1)).trans hn))
    simp only [g, ite_eq_right hnm]
    exact hK n ((le_max_left K (m + 1)).trans hn)
  let V : Set PengWuVec.Meagre := box l ∩ {z : PengWuVec.Meagre | z.2.2.val m ≠ 0}
  have hVo : IsOpen V := (isOpen_box l).inter
    (isOpen_ne.preimage ((continuous_apply m).comp
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))))
  have hVne : V.Nonempty := by
    refine ⟨(x.val.1, x.val.2.1, ⟨g, hgmem⟩), ?_, by simp [g]⟩
    simp only [box, mem_iInter, mem_ofPred_eq] at hxl ⊢
    intro p hp
    have hval : embed (x.val.1, x.val.2.1, ⟨g, hgmem⟩) p.1 = embed x.val p.1 := by
      cases hc : p.1 with
      | inl α => rfl
      | inr r =>
        cases r with
        | inl n => rfl
        | inr n =>
          have hn : n ≠ m := fun h ↦ hm p hp (hc.trans (by rw [h]))
          simp only [embed, hn, ↓reduceIte, g]
    rw [hval]
    exact hxl p hp
  obtain ⟨z, ⟨hzbox, hzm⟩, hzC⟩ := dense_iff_inter_open.mp dense_carrier V hVo hVne
  exact hzm (hUC (show (⟨z, hzC⟩ : Space) ∈ Subtype.val ⁻¹' W from hsub hzbox) m (le_max_left N _))

private theorem card_eq_continuum_of_isPreconnected {s : Set PengWuVec.Meagre}
    (hs : IsPreconnected s) {a b : PengWuVec.Meagre} (ha : a ∈ s) (hb : b ∈ s)
    (hab : a ≠ b) : #s = 𝔠 := by
  have hex : ∃ c : Coord, embed a c ≠ embed b c := by
    by_contra h
    push Not at h
    exact hab (embed_injective (funext h))
  obtain ⟨c, hc⟩ := hex
  let f : PengWuVec.Meagre → ℝ := fun x ↦ embed x c
  have hf : Continuous f := (continuous_apply c).comp isInducing_embed.continuous
  have himg : IsPreconnected (f '' s) := hs.image f hf.continuousOn
  have h1 : 𝔠 ≤ #(f '' s) := by
    rcases lt_or_gt_of_ne hc with hlt | hgt
    · have hsub : Icc (f a) (f b) ⊆ f '' s :=
        himg.Icc_subset (mem_image_of_mem f ha) (mem_image_of_mem f hb)
      rw [← Cardinal.mk_Icc_real hlt]
      exact Cardinal.mk_le_mk_of_subset hsub
    · have hsub : Icc (f b) (f a) ⊆ f '' s :=
        himg.Icc_subset (mem_image_of_mem f hb) (mem_image_of_mem f ha)
      rw [← Cardinal.mk_Icc_real hgt]
      exact Cardinal.mk_le_mk_of_subset hsub
  have h2 : #(f '' s) ≤ #s := Cardinal.mk_image_le
  have h3 : #s ≤ 𝔠 := (mk_set_le s).trans PengWuVec.meagre_card_eq.le
  exact le_antisymm h3 (h1.trans h2)

/-- `Space` is totally path disconnected. -/
theorem totallyPathDisconnected : TotallyPathDisconnectedSpace Space := by
  constructor
  intro a b hjoined
  obtain ⟨γ⟩ := hjoined
  by_contra hab
  let K : Set PengWuVec.Meagre := Subtype.val '' range γ
  have hKc : IsClosed K :=
    ((isCompact_range γ.continuous).image continuous_subtypeVal).isClosed
  have hKconn : IsPreconnected K := by
    have h1 : IsPreconnected (range γ) := by
      simpa only [image_univ] using isPreconnected_univ.image γ γ.continuous.continuousOn
    exact h1.image Subtype.val continuous_subtypeVal.continuousOn
  have hKcard : #K = 𝔠 := card_eq_continuum_of_isPreconnected hKconn
    ⟨γ 0, mem_range_self 0, by simp⟩ ⟨γ 1, mem_range_self 1, by simp⟩
    (fun h ↦ hab (Subtype.ext h))
  obtain ⟨x, ⟨y, _, rfl⟩, hxnc⟩ := meets_compl hKc hKcard
  exact hxnc y.property

private theorem isPreconnected_box_inter_sdiff (l : BoxCode) {D : Set PengWuVec.Meagre}
    (hDc : D.Countable) : IsPreconnected (box l ∩ (carrier \ D)) := by
  intro O₁ O₂ hO₁ hO₂ hcov hne₁ hne₂
  by_contra hdisj
  rw [not_nonempty_iff_eq_empty] at hdisj
  have hopen_disj : box l ∩ O₁ ∩ O₂ = ∅ := by
    by_contra hne
    obtain ⟨F, hFsub, hFc, hFcard⟩ := card_closed_interval_sub
      (((isOpen_box l).inter hO₁).inter hO₂) (ne_empty_iff_nonempty.mp hne)
    have hunc := meets_uncountably hFc hFcard
    have hsubD : F ∩ carrier ⊆ D := by
      intro z ⟨hzF, hzC⟩
      by_contra hzD
      have hmem : z ∈ (box l ∩ (carrier \ D)) ∩ (O₁ ∩ O₂) :=
        ⟨⟨(hFsub hzF).1.1, hzC, hzD⟩, (hFsub hzF).1.2, (hFsub hzF).2⟩
      rw [hdisj] at hmem
      exact hmem
    exact hunc (hDc.mono hsubD)
  obtain ⟨p, ⟨hpbox, hpC, hpD⟩, hpO₁⟩ := hne₁
  obtain ⟨q, ⟨hqbox, hqC, hqD⟩, hqO₂⟩ := hne₂
  have hpq : p ≠ q := by
    intro heq
    subst heq
    have hmem : p ∈ box l ∩ O₁ ∩ O₂ := ⟨⟨hpbox, hpO₁⟩, hqO₂⟩
    rw [hopen_disj] at hmem
    exact hmem
  have hex : ∃ c : Coord, embed p c ≠ embed q c := by
    by_contra h; push Not at h; exact hpq (embed_injective (funext h))
  obtain ⟨c₀, hc₀⟩ := hex
  let N₀ : ℕ := (l.map fun e ↦ match e.1 with | .inr (.inl n) => n + 1 | _ => 0).foldr max 0
  let m : ℕ := if c₀ = Sum.inr (Sum.inl N₀) then N₀ + 1 else N₀
  have hm_ne_c₀ : (Sum.inr (Sum.inl m) : Coord) ≠ c₀ := by
    intro h
    by_cases h0 : c₀ = Sum.inr (Sum.inl N₀)
    · dsimp only [m] at h
      rw [ite_eq_left h0, h0] at h
      injection h with h'
      injection h' with h''
      omega
    · dsimp only [m] at h
      rw [ite_eq_right h0] at h
      exact h0 h.symm
  have hm_free : ∀ e ∈ l, e.1 ≠ Sum.inr (Sum.inl m) := by
    have hfold : ∀ (xs : BoxCode) (e : Coord × ℚ × ℚ), e ∈ xs →
        (match e.1 with | .inr (.inl n) => n + 1 | _ => 0) ≤
          (xs.map fun e ↦ match e.1 with | .inr (.inl n) => n + 1 | _ => 0).foldr max 0 := by
      intro xs e he
      induction xs with
      | nil => cases he
      | cons a t ih =>
        rcases List.mem_cons.mp he with rfl | hpt
        · exact le_max_left _ _
        · exact (ih hpt).trans (le_max_right _ _)
    intro e he heq
    have hle : (match e.1 with | .inr (.inl n) => n + 1 | _ => 0) ≤ N₀ := hfold l e he
    have hNle : N₀ ≤ m := by dsimp only [m]; split_ifs <;> omega
    have hlt : m + 1 ≤ N₀ := by simpa only [Order.add_one_le_iff, heq] using hle
    omega
  let φ : unitInterval × unitInterval → PengWuVec.Meagre := fun st ↦
    let s : ℝ := st.1
    let t : ℝ := st.2
    ((1 - s) • p.1 + s • q.1,
     fun n ↦ (1 - s) * p.2.1 n + s * q.2.1 n + if n = m then t * s * (1 - s) else 0,
     (1 - s) • p.2.2 + s • q.2.2)
  have hφc : Continuous φ := by
    refine Continuous.prodMk ?_ (Continuous.prodMk ?_ ?_)
    · have hc1 : Continuous (fun st : unitInterval × unitInterval ↦ (1 - (st.1 : ℝ)) • p.1) :=
        (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).smul continuous_const
      have hc2 : Continuous (fun st : unitInterval × unitInterval ↦ (st.1 : ℝ) • q.1) :=
        (continuous_subtypeVal.comp continuous_fst).smul continuous_const
      exact hc1.add hc2
    · refine continuous_pi fun n ↦ ?_
      by_cases hn : n = m
      · simp only [hn, ↓reduceIte]
        fun_prop
      · simp only [hn, ↓reduceIte, add_zero]
        fun_prop
    · have hc1 : Continuous (fun st : unitInterval × unitInterval ↦ (1 - (st.1 : ℝ)) • p.2.2) :=
        (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).smul continuous_const
      have hc2 : Continuous (fun st : unitInterval × unitInterval ↦ (st.1 : ℝ) • q.2.2) :=
        (continuous_subtypeVal.comp continuous_fst).smul continuous_const
      exact hc1.add hc2
  have hφbox : ∀ st, φ st ∈ box l := by
    intro ⟨⟨s, hs0, hs1⟩, t⟩
    simp only [box, mem_iInter, mem_ofPred_eq] at hpbox hqbox ⊢
    intro e he
    have hval : embed (φ (⟨s, hs0, hs1⟩, t)) e.1 =
        (1 - s) * embed p e.1 + s * embed q e.1 := by
      cases hc : e.1 with
      | inl α =>
        simp only [embed, Submodule.coe_add, SetLike.val_smul, Pi.add_apply, Pi.smul_apply,
            smul_eq_mul, φ]
      | inr r =>
        cases r with
        | inl n =>
          have hn : n ≠ m := fun h ↦ hm_free e he (hc.trans (by rw [h]))
          simp only [embed, hn, ↓reduceIte, add_zero, φ]
        | inr n =>
          simp only [embed, Submodule.coe_add, SetLike.val_smul, Pi.add_apply, Pi.smul_apply,
              smul_eq_mul, φ]
    rw [hval]
    have hp' := hpbox e he
    have hq' := hqbox e he
    constructor
    · by_cases hs : s = 0
      · subst hs; linarith [hp'.1]
      · nlinarith [hp'.1, hq'.1, lt_of_le_of_ne hs0 (Ne.symm hs)]
    · by_cases hs : s = 0
      · subst hs; linarith [hp'.2]
      · nlinarith [hp'.2, hq'.2, lt_of_le_of_ne hs0 (Ne.symm hs)]
  let F : Set PengWuVec.Meagre := range φ \ (O₁ ∪ O₂)
  have hFc : IsClosed F := (isCompact_range hφc).isClosed.sdiff (hO₁.union hO₂)
  have hhit : ∀ t : unitInterval, ∃ s : unitInterval,
      0 < (s : ℝ) ∧ (s : ℝ) < 1 ∧ φ (s, t) ∈ F := by
    intro t
    let ψ : unitInterval → PengWuVec.Meagre := fun s ↦ φ (s, t)
    have hψc : Continuous ψ := hφc.comp (continuous_id.prodMk continuous_const)
    have hψ0 : ψ 0 = p := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · simp only [Icc.coe_zero, sub_zero, one_smul, zero_smul, add_zero, φ, ψ]
      · funext n; simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero, mul_zero,
          mul_one, ite_self, φ, ψ]
      · simp only [Icc.coe_zero, sub_zero, one_smul, zero_smul, add_zero, φ, ψ]
    have hψ1 : ψ 1 = q := by
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · simp only [Icc.coe_one, sub_self, zero_smul, one_smul, zero_add, φ, ψ]
      · funext n; simp only [Icc.coe_one, sub_self, zero_mul, one_mul, zero_add, mul_one, mul_zero,
          ite_self, add_zero, φ, ψ]
      · simp only [Icc.coe_one, sub_self, zero_smul, one_smul, zero_add, φ, ψ]
    by_contra hno
    push Not at hno
    have hsub : range ψ ⊆ O₁ ∪ O₂ := by
      rintro _ ⟨s, rfl⟩
      by_cases hs0 : (s : ℝ) = 0
      · have hs : s = 0 := Subtype.ext hs0
        exact Or.inl (by rw [hs, hψ0]; exact hpO₁)
      by_cases hs1 : (s : ℝ) = 1
      · have hs : s = 1 := Subtype.ext hs1
        exact Or.inr (by rw [hs, hψ1]; exact hqO₂)
      have hlt0 : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
      have hlt1 : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 hs1
      have hnotF := hno s hlt0 hlt1
      by_contra hnotU
      exact hnotF ⟨⟨(s, t), rfl⟩, hnotU⟩
    have hconn : IsPreconnected (range ψ) := by
      simpa only [image_univ] using isPreconnected_univ.image ψ hψc.continuousOn
    obtain ⟨z, ⟨⟨s, rfl⟩, hz₁, hz₂⟩⟩ := hconn O₁ O₂ hO₁ hO₂ hsub
      ⟨p, ⟨0, hψ0⟩, hpO₁⟩ ⟨q, ⟨1, hψ1⟩, hqO₂⟩
    have hmem : ψ s ∈ box l ∩ O₁ ∩ O₂ := ⟨⟨hφbox (s, t), hz₁⟩, hz₂⟩
    rw [hopen_disj] at hmem
    exact hmem
  choose s_of hs0 hs1 hsF using hhit
  have hinj : Function.Injective (fun t : unitInterval ↦ (⟨φ (s_of t, t), hsF t⟩ : F)) := by
    intro t₁ t₂ heq
    have hval := congrArg Subtype.val heq
    have hc₀_eq : embed (φ (s_of t₁, t₁)) c₀ = embed (φ (s_of t₂, t₂)) c₀ :=
      congrFun (congrArg embed hval) c₀
    have hlin : ∀ t : unitInterval,
        embed (φ (s_of t, t)) c₀ = (1 - (s_of t : ℝ)) * embed p c₀ + (s_of t : ℝ) * embed q c₀ := by
      intro t
      cases hc : c₀ with
      | inl α =>
        simp only [embed, Submodule.coe_add, SetLike.val_smul, Pi.add_apply, Pi.smul_apply,
            smul_eq_mul, φ]
      | inr r =>
        cases r with
        | inl n =>
          have hn : n ≠ m := fun h ↦ hm_ne_c₀ (by rw [hc, h])
          simp only [embed, hn, ↓reduceIte, add_zero, φ]
        | inr n =>
          simp only [embed, Submodule.coe_add, SetLike.val_smul, Pi.add_apply, Pi.smul_apply,
              smul_eq_mul, φ]
    rw [hlin t₁, hlin t₂] at hc₀_eq
    have hs_eq : (s_of t₁ : ℝ) = (s_of t₂ : ℝ) := by
      have hdiff : ((s_of t₁ : ℝ) - (s_of t₂ : ℝ)) * (embed q c₀ - embed p c₀) = 0 := by linarith
      rcases mul_eq_zero.mp hdiff with h1 | h2
      · linarith
      · exact (hc₀ (by linarith)).elim
    have hm_eq := congrFun (congrArg (fun z : PengWuVec.Meagre ↦ z.2.1) hval) m
    simp only [φ, ↓reduceIte, hs_eq] at hm_eq
    have hpos : 0 < (s_of t₂ : ℝ) * (1 - (s_of t₂ : ℝ)) :=
      mul_pos (hs0 t₂) (sub_pos.mpr (hs1 t₂))
    have ht_eq : (t₁ : ℝ) = (t₂ : ℝ) := by
      have : ((t₁ : ℝ) - (t₂ : ℝ)) * ((s_of t₂ : ℝ) * (1 - (s_of t₂ : ℝ))) = 0 := by linarith
      rcases mul_eq_zero.mp this with h1 | h2
      · linarith
      · exact (hpos.ne' h2).elim
    exact Subtype.ext ht_eq
  have hFcard : #F = 𝔠 := by
    apply le_antisymm ((mk_set_le F).trans PengWuVec.meagre_card_eq.le)
    have hI : #unitInterval = 𝔠 := by rw [unitInterval, Cardinal.mk_Icc_real zero_lt_one]
    exact hI ▸ mk_le_of_injective hinj
  have hunc := meets_uncountably hFc hFcard
  have hsubD : F ∩ carrier ⊆ D := by
    intro z ⟨hzF, hzC⟩
    by_contra hzD
    obtain ⟨⟨st, rfl⟩, hnotU⟩ := hzF
    exact hnotU (hcov ⟨hφbox st, hzC, hzD⟩)
  exact hunc (hDc.mono hsubD)

/-- `Space` is connected. -/
theorem connected : ConnectedSpace Space := by
  refine connectedSpace_iff_univ.mpr ⟨univ_nonempty, ?_⟩
  have hpre := isPreconnected_box_inter_sdiff [] countable_empty
  have heq : box [] ∩ (carrier \ ∅) = carrier := by simp only [box, List.not_mem_nil,
      iInter_of_empty, iInter_univ, sdiff_empty, subset_univ, inf_of_le_right]
  rw [heq] at hpre
  exact IsInducing.subtypeVal.isPreconnected_image.mp (by simpa [Subtype.range_coe] using hpre)

/-- `Space` is locally connected. -/
theorem locallyConnected : LocallyConnectedSpace Space := by
  constructor
  intro x
  refine ⟨fun U ↦ ⟨fun hU ↦ ?_,
    fun ⟨V, ⟨hVo, hxV, _⟩, hVU⟩ ↦ Filter.mem_of_superset (hVo.mem_nhds hxV) hVU⟩⟩
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hVo
  obtain ⟨l, hxl, hsub⟩ := exists_box_subset hWo hxV
  refine ⟨Subtype.val ⁻¹' box l,
    ⟨(isOpen_box l).preimage continuous_subtypeVal, hxl, ⟨x, hxl⟩, ?_⟩,
    (preimage_mono hsub).trans hVU⟩
  have hpre := isPreconnected_box_inter_sdiff l countable_empty
  have heq : Subtype.val '' (Subtype.val ⁻¹' box l : Set Space) = box l ∩ (carrier \ ∅) := by
    ext z; simp only [Subtype.image_preimage_coe, mem_inter_iff, sdiff_empty, and_comm]
  exact IsInducing.subtypeVal.isPreconnected_image.mp (heq ▸ hpre)

/-- `Space` has cardinality continuum. -/
theorem card_eq : #Space = 𝔠 := by
  apply le_antisymm ((mk_set_le carrier).trans PengWuVec.meagre_card_eq.le)
  rw [← BernsteinRecursion.cardinal_index]
  exact mk_le_of_injective (f := fun a ↦
    (⟨(BernsteinRecursion.pairs targets targets_card a).1,
      show (BernsteinRecursion.pairs targets targets_card a).1 ∈ carrier from ⟨a, rfl⟩⟩ : Space))
    fun _ _ h ↦ BernsteinRecursion.first_injective targets targets_card (congrArg Subtype.val h)

/-- `Space` is not σ-compact. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace Space := by
  intro hsc
  have : ConnectedSpace Space := connected
  obtain ⟨K, hKc, hKcov⟩ := hsc.exists_compact_covering
  have htd : ∀ n, IsTotallyDisconnected (K n) := by
    intro n s hs hsc' a ha b hb
    by_contra hab
    have hcl : closure (Subtype.val '' s) ⊆ Subtype.val '' K n :=
      closure_minimal (image_mono hs) ((hKc n).image continuous_subtypeVal).isClosed
    have hKcl : IsClosed (closure (Subtype.val '' s)) := isClosed_closure
    have hconn : IsPreconnected (closure (Subtype.val '' s)) :=
      (hsc'.image _ continuous_subtypeVal.continuousOn).closure
    have hcard : #(closure (Subtype.val '' s)) = 𝔠 :=
      card_eq_continuum_of_isPreconnected hconn (subset_closure ⟨a, ha, rfl⟩)
        (subset_closure ⟨b, hb, rfl⟩) (fun h ↦ hab (Subtype.ext h))
    obtain ⟨z, hzcl, hznc⟩ := meets_compl hKcl hcard
    obtain ⟨w, _, rfl⟩ := hcl hzcl
    exact hznc w.property
  have hsub := CompactAvoidance.subsingleton_of_preconnected_compact_cover K hKc htd hKcov
  have hcard1 : #Space ≤ 1 := Cardinal.le_one_iff_subsingleton.mpr hsub
  have hlt : (1 : Cardinal) < 𝔠 := lt_of_lt_of_le (by norm_num) aleph0_le_continuum
  exact hlt.not_ge (card_eq ▸ hcard1)

/-- `Space` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space := by
  intro hd
  obtain ⟨D, hDc, hDt⟩ := hd.exists_set
  let S : Set Space := Dᶜ
  have hpre := isPreconnected_box_inter_sdiff [] (hDc.image Subtype.val)
  have heq : Subtype.val '' S = box [] ∩ (carrier \ (Subtype.val '' D)) := by
    ext z
    simp only [S, box, List.not_mem_nil, iInter_of_empty, iInter_univ, univ_inter, mem_image,
      mem_compl_iff, Set.mem_sdiff]
    constructor
    · rintro ⟨w, hwD, rfl⟩
      exact ⟨w.property, fun ⟨u, huD, huw⟩ ↦ hwD (Subtype.ext huw ▸ huD)⟩
    · rintro ⟨hzC, hzD⟩
      exact ⟨⟨z, hzC⟩, fun h ↦ hzD ⟨⟨z, hzC⟩, h, rfl⟩, rfl⟩
  have hSconn : IsPreconnected S := IsInducing.subtypeVal.isPreconnected_image.mp (heq ▸ hpre)
  have hSsub : S.Subsingleton := fun a ha b hb ↦ hDt S Subset.rfl hSconn ha hb
  have hle : #Space ≤ ℵ₀ := by
    have huniv : (univ : Set Space) = D ∪ S := (union_compl_self D).symm
    have hcnt : (univ : Set Space).Countable :=
      huniv ▸ hDc.union hSsub.countable
    simpa only [le_aleph0_iff_subtype_countable, ofPred_mem_eq,
        mk_univ] using Cardinal.le_aleph0_iff_set_countable.mpr hcnt
  exact aleph0_lt_continuum.not_ge (card_eq ▸ hle)

end TopologyByExample.PengWuBernstein
