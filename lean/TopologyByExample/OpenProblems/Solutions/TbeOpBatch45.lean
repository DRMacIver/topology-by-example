/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07

/-!
# Solution to `TBE-OP-10166` via `BoundedOmegaOneUltrafilters`

Resolves `TBE-OP-10166` in ZFC using `BoundedOmegaOneUltrafilters`, the open subspace of
`Ultrafilter ω₁` consisting of ultrafilters containing a bounded initial segment of `ω₁`:
extremally disconnected, locally relatively compact, countably compact, and non-compact
(hence not paracompact).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOpBatch45

noncomputable section

/-! ### Shared ordinal index helpers (`ω₁` and `ω₂`) -/

section OrdinalHelpers

/-- Cardinal `ℵ₁ = succ ℵ₀` in `Type 0`. -/
private abbrev κ₁ : Cardinal.{0} := Order.succ Cardinal.aleph0

/-- Cardinal `ℵ₂ = succ ℵ₁` in `Type 0`. -/
private abbrev κ₂ : Cardinal.{0} := Order.succ κ₁

/-- Initial ordinal `ω₁` as a well-ordered type. -/
private abbrev OmegaOneIdx : Type := κ₁.ord.ToType

/-- Initial ordinal `ω₂` as a well-ordered type. -/
private abbrev OmegaTwoIdx : Type := κ₂.ord.ToType

private lemma aleph0_lt_κ₁ : Cardinal.aleph0 < κ₁ := Order.lt_succ Cardinal.aleph0

private lemma κ₁_lt_κ₂ : κ₁ < κ₂ := Order.lt_succ κ₁

private lemma aleph0_le_κ₁ : Cardinal.aleph0 ≤ κ₁ := aleph0_lt_κ₁.le

private lemma aleph0_le_κ₂ : Cardinal.aleph0 ≤ κ₂ := aleph0_le_κ₁.trans κ₁_lt_κ₂.le

private lemma mk_omegaOneIdx : #OmegaOneIdx = κ₁ := by
  simp [OmegaOneIdx]

private lemma mk_omegaTwoIdx : #OmegaTwoIdx = κ₂ := by
  simp [OmegaTwoIdx]

private lemma omegaOneIdx_nonempty : Nonempty OmegaOneIdx := by
  rw [Ordinal.nonempty_toType_iff]
  intro h
  have hc := congrArg Ordinal.card h
  simp only [Cardinal.card_ord, Ordinal.card_zero] at hc
  exact (lt_of_lt_of_le Cardinal.aleph0_pos aleph0_le_κ₁).ne' hc

private lemma omegaTwoIdx_nonempty : Nonempty OmegaTwoIdx := by
  rw [Ordinal.nonempty_toType_iff]
  intro h
  have hc := congrArg Ordinal.card h
  simp only [Cardinal.card_ord, Ordinal.card_zero] at hc
  exact (lt_of_lt_of_le Cardinal.aleph0_pos aleph0_le_κ₂).ne' hc

private lemma mk_Iic_omegaOneIdx_le (α : OmegaOneIdx) :
    #(Set.Iic α) ≤ Cardinal.aleph0 := by
  have hlt : Ordinal.typein (· < · : OmegaOneIdx → OmegaOneIdx → Prop) α < κ₁.ord := by
    simpa [OmegaOneIdx] using Ordinal.typein_lt_self α
  have hcard : #(Set.Iio α) < κ₁ := by
    have h := Cardinal.lt_ord.mp hlt
    change (Ordinal.type (Subrel (· < · : OmegaOneIdx → OmegaOneIdx → Prop) (· < α))).card < κ₁
      at h
    rwa [Ordinal.card_type] at h
  have hle0 : #(Set.Iio α) ≤ Cardinal.aleph0 := Order.le_of_lt_succ hcard
  have heq : Set.Iic α = insert α (Set.Iio α) := by
    ext x; simp [le_iff_eq_or_lt]
  rw [heq]
  calc #(insert α (Set.Iio α) : Set OmegaOneIdx)
      ≤ #(Set.Iio α) + 1 := Cardinal.mk_insert_le
    _ ≤ Cardinal.aleph0 + 1 := add_le_add hle0 le_rfl
    _ = Cardinal.aleph0 := Cardinal.add_one_eq le_rfl

private lemma mk_Iic_omegaTwoIdx_le (β : OmegaTwoIdx) :
    #(Set.Iic β) ≤ κ₁ := by
  have hlt : Ordinal.typein (· < · : OmegaTwoIdx → OmegaTwoIdx → Prop) β < κ₂.ord := by
    simpa [OmegaTwoIdx] using Ordinal.typein_lt_self β
  have hcard : #(Set.Iio β) < κ₂ := by
    have h := Cardinal.lt_ord.mp hlt
    change (Ordinal.type (Subrel (· < · : OmegaTwoIdx → OmegaTwoIdx → Prop) (· < β))).card < κ₂
      at h
    rwa [Ordinal.card_type] at h
  have hle1 : #(Set.Iio β) ≤ κ₁ := Order.le_of_lt_succ hcard
  have heq : Set.Iic β = insert β (Set.Iio β) := by
    ext x; simp [le_iff_eq_or_lt]
  rw [heq]
  calc #(insert β (Set.Iio β) : Set OmegaTwoIdx)
      ≤ #(Set.Iio β) + 1 := Cardinal.mk_insert_le
    _ ≤ κ₁ + 1 := add_le_add hle1 le_rfl
    _ = κ₁ := Cardinal.add_one_eq aleph0_le_κ₁

private lemma omegaOneIdx_exists_strict_upper_of_countable (f : ℕ → OmegaOneIdx) :
    ∃ α : OmegaOneIdx, ∀ n : ℕ, f n < α := by
  by_contra h
  push Not at h
  have huniv : (⋃ n : ℕ, Set.Iic (f n)) = Set.univ := by
    ext α
    simp only [mem_iUnion, mem_Iic, mem_univ, iff_true]
    exact h α
  have hle : #OmegaOneIdx ≤ #(⋃ n : ℕ, Set.Iic (f n)) := by
    rw [huniv, Cardinal.mk_univ]
  have hsum : #(⋃ n : ℕ, Set.Iic (f n)) ≤ Cardinal.aleph0 := by
    calc #(⋃ n : ℕ, Set.Iic (f n))
        ≤ Cardinal.sum fun n : ℕ => #(Set.Iic (f n)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum fun _ : ℕ => Cardinal.aleph0 :=
          Cardinal.sum_le_sum _ _ fun n => mk_Iic_omegaOneIdx_le (f n)
      _ = #ℕ * Cardinal.aleph0 := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = Cardinal.aleph0 := by
          rw [Cardinal.mk_nat, Cardinal.mul_eq_self le_rfl]
  have h10 : κ₁ ≤ Cardinal.aleph0 := mk_omegaOneIdx ▸ hle.trans hsum
  exact not_lt_of_ge h10 aleph0_lt_κ₁

private lemma omegaTwoIdx_exists_strict_upper_of_omegaOne (f : OmegaOneIdx → OmegaTwoIdx) :
    ∃ β : OmegaTwoIdx, ∀ α : OmegaOneIdx, f α < β := by
  by_contra h
  push Not at h
  have huniv : (⋃ α : OmegaOneIdx, Set.Iic (f α)) = Set.univ := by
    ext β
    simp only [mem_iUnion, mem_Iic, mem_univ, iff_true]
    exact h β
  have hle : #OmegaTwoIdx ≤ #(⋃ α : OmegaOneIdx, Set.Iic (f α)) := by
    rw [huniv, Cardinal.mk_univ]
  have hsum : #(⋃ α : OmegaOneIdx, Set.Iic (f α)) ≤ κ₁ := by
    calc #(⋃ α : OmegaOneIdx, Set.Iic (f α))
        ≤ Cardinal.sum fun α : OmegaOneIdx => #(Set.Iic (f α)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum fun _ : OmegaOneIdx => κ₁ :=
          Cardinal.sum_le_sum _ _ fun α => mk_Iic_omegaTwoIdx_le (f α)
      _ = #OmegaOneIdx * κ₁ := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = κ₁ := by rw [mk_omegaOneIdx, Cardinal.mul_eq_self aleph0_le_κ₁]
  have h21 : κ₂ ≤ κ₁ := mk_omegaTwoIdx ▸ hle.trans hsum
  exact not_lt_of_ge h21 κ₁_lt_κ₂

private lemma omegaTwoIdx_exists_strict_upper_of_countable (f : ℕ → OmegaTwoIdx) :
    ∃ β : OmegaTwoIdx, ∀ n : ℕ, f n < β := by
  by_contra h
  push Not at h
  have huniv : (⋃ n : ℕ, Set.Iic (f n)) = Set.univ := by
    ext β
    simp only [mem_iUnion, mem_Iic, mem_univ, iff_true]
    exact h β
  have hle : #OmegaTwoIdx ≤ #(⋃ n : ℕ, Set.Iic (f n)) := by
    rw [huniv, Cardinal.mk_univ]
  have hsum : #(⋃ n : ℕ, Set.Iic (f n)) ≤ κ₁ := by
    calc #(⋃ n : ℕ, Set.Iic (f n))
        ≤ Cardinal.sum fun n : ℕ => #(Set.Iic (f n)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum fun _ : ℕ => κ₁ :=
          Cardinal.sum_le_sum _ _ fun n => mk_Iic_omegaTwoIdx_le (f n)
      _ = #ℕ * κ₁ := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = κ₁ := by
          rw [Cardinal.mk_nat,
            Cardinal.mul_eq_right aleph0_le_κ₁ aleph0_le_κ₁ Cardinal.aleph0_ne_zero]
  have h21 : κ₂ ≤ κ₁ := mk_omegaTwoIdx ▸ hle.trans hsum
  exact not_lt_of_ge h21 κ₁_lt_κ₂

private lemma omegaOneIdx_noMaxOrder : NoMaxOrder OmegaOneIdx := by
  refine ⟨fun α => ?_⟩
  rcases omegaOneIdx_exists_strict_upper_of_countable (fun _ => α) with ⟨γ, hγ⟩
  exact ⟨γ, hγ 0⟩

private lemma omegaTwoIdx_noMaxOrder : NoMaxOrder OmegaTwoIdx := by
  refine ⟨fun β => ?_⟩
  rcases omegaTwoIdx_exists_strict_upper_of_countable (fun _ => β) with ⟨γ, hγ⟩
  exact ⟨γ, hγ 0⟩

end OrdinalHelpers

/-! ### Part 1: `BoundedOmegaOneUltrafilters` (solves `TBE-OP-10166`, `10525`) -/

section BoundedOmegaOneUltrafiltersSection

/-- The open subset of `Ultrafilter ω₁` consisting of ultrafilters containing a bounded
initial segment `{β | β ≤ α}` of `ω₁`. -/
private def boundedSet : Set (Ultrafilter OmegaOneIdx) :=
  { u | ∃ α : OmegaOneIdx, Set.Iic α ∈ u }

/-- The open subspace of `Ultrafilter ω₁` consisting of ultrafilters that contain a bounded
initial segment `{β | β ≤ α}` of `ω₁`. -/
private abbrev BoundedOmegaOneUltrafilters : Type := boundedSet

private lemma isOpen_boundedSet : IsOpen boundedSet := by
  have heq : boundedSet =
      ⋃ α : OmegaOneIdx, { u : Ultrafilter OmegaOneIdx | Set.Iic α ∈ u } := by
    ext u; simp [boundedSet]
  rw [heq]
  exact isOpen_iUnion fun α => ultrafilter_isOpen_basic (Set.Iic α)

private lemma extremallyDisconnected_ultrafilter (α : Type*) :
    ExtremallyDisconnected (Ultrafilter α) := by
  refine ⟨fun U hU => ?_⟩
  let A : Set α := { a | (pure a : Ultrafilter α) ∈ U }
  have hcl : closure U = { u : Ultrafilter α | A ∈ u } := by
    ext u
    constructor
    · intro hu
      by_contra hnot
      have hAc : Aᶜ ∈ u := Ultrafilter.compl_mem_iff_notMem.mpr hnot
      have hWopen : IsOpen { v : Ultrafilter α | Aᶜ ∈ v } := ultrafilter_isOpen_basic Aᶜ
      rcases mem_closure_iff.mp hu _ hWopen hAc with ⟨v, hvW, hvU⟩
      have hne : ({ w : Ultrafilter α | Aᶜ ∈ w } ∩ U).Nonempty := ⟨v, hvW, hvU⟩
      have hopen : IsOpen ({ w : Ultrafilter α | Aᶜ ∈ w } ∩ U) := hWopen.inter hU
      rcases denseRange_pure.inter_open_nonempty _ hopen hne with ⟨_, ⟨haW, haU⟩, ⟨a, rfl⟩⟩
      exact haW haU
    · intro huA
      rw [mem_closure_iff]
      intro V hVopen huV
      have hopen : IsOpen (V ∩ { v : Ultrafilter α | A ∈ v }) :=
        hVopen.inter (ultrafilter_isOpen_basic A)
      have hne : (V ∩ { v : Ultrafilter α | A ∈ v }).Nonempty := ⟨u, huV, huA⟩
      rcases denseRange_pure.inter_open_nonempty _ hopen hne with ⟨_, ⟨haV, haA⟩, ⟨a, rfl⟩⟩
      exact ⟨pure a, haV, haA⟩
  rw [hcl]
  exact ultrafilter_isOpen_basic A

private lemma extremallyDisconnected_boundedOmegaOneUltrafilters :
    ExtremallyDisconnected BoundedOmegaOneUltrafilters := by
  have hED := extremallyDisconnected_ultrafilter OmegaOneIdx
  refine ⟨fun U hU => ?_⟩
  have hval_open : IsOpen (Subtype.val '' U : Set (Ultrafilter OmegaOneIdx)) :=
    isOpen_boundedSet.isOpenMap_subtypeVal U hU
  have hcl_open : IsOpen (closure (Subtype.val '' U : Set (Ultrafilter OmegaOneIdx))) :=
    hED.open_closure _ hval_open
  have hcl_eq : closure U =
      Subtype.val ⁻¹' closure (Subtype.val '' U : Set (Ultrafilter OmegaOneIdx)) :=
    Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image U
  rw [hcl_eq]
  exact hcl_open.preimage continuous_subtypeVal

private lemma isCompact_slice (α : OmegaOneIdx) :
    IsCompact ({ u : BoundedOmegaOneUltrafilters | Set.Iic α ∈ u.val }) := by
  have himg : Subtype.val '' { u : BoundedOmegaOneUltrafilters | Set.Iic α ∈ u.val } =
      { v : Ultrafilter OmegaOneIdx | Set.Iic α ∈ v } := by
    ext v
    simp only [mem_image, Subtype.exists]
    exact ⟨fun ⟨_, _, hα, rfl⟩ => hα, fun hα => ⟨v, ⟨α, hα⟩, hα, rfl⟩⟩
  rw [Topology.IsInducing.subtypeVal.isCompact_iff, himg]
  exact (ultrafilter_isClosed_basic (Set.Iic α)).isCompact

private lemma locallyRelativelyCompactSpace_boundedOmegaOneUltrafilters :
    LocallyRelativelyCompactSpace BoundedOmegaOneUltrafilters := by
  refine ⟨fun u => ?_⟩
  rcases u.property with ⟨α, hα⟩
  let V : Set BoundedOmegaOneUltrafilters := { v | Set.Iic α ∈ v.val }
  have hVopen : IsOpen V := (ultrafilter_isOpen_basic (Set.Iic α)).preimage continuous_subtypeVal
  have hVclosed : IsClosed V :=
    (ultrafilter_isClosed_basic (Set.Iic α)).preimage continuous_subtypeVal
  refine ⟨V, hVopen, hα, ?_⟩
  rw [hVclosed.closure_eq]
  exact isCompact_slice α

private lemma countablyCompactSpace_boundedOmegaOneUltrafilters :
    CountablyCompactSpace BoundedOmegaOneUltrafilters := by
  refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUopen hUcov => ?_⟩
  by_contra hnofin
  have hex : ∀ n : ℕ, ∃ x : BoundedOmegaOneUltrafilters, x ∉ ⋃ k ∈ Finset.range (n + 1), U k := by
    intro n
    by_contra hall
    push Not at hall
    apply hnofin
    exact ⟨Finset.range (n + 1), (Finset.range (n + 1)).finite_toSet, fun x _ => hall x⟩
  let x : ℕ → BoundedOmegaOneUltrafilters := fun n => Classical.choose (hex n)
  have hx : ∀ n : ℕ, x n ∉ ⋃ k ∈ Finset.range (n + 1), U k := fun n => Classical.choose_spec (hex n)
  let α : ℕ → OmegaOneIdx := fun n => Classical.choose (x n).property
  have hα : ∀ n : ℕ, Set.Iic (α n) ∈ (x n).val := fun n => Classical.choose_spec (x n).property
  rcases omegaOneIdx_exists_strict_upper_of_countable α with ⟨γ, hγ⟩
  have hKcomp : IsCompact { v : BoundedOmegaOneUltrafilters | Set.Iic γ ∈ v.val } :=
    isCompact_slice γ
  rcases hKcomp.elim_finite_subcover U hUopen (fun v _ => hUcov (mem_univ v)) with ⟨F, hFcov⟩
  let N : ℕ := F.sup id
  have hxN_in_K : x N ∈ { v : BoundedOmegaOneUltrafilters | Set.Iic γ ∈ v.val } :=
    Filter.mem_of_superset (hα N) (Set.Iic_subset_Iic.mpr (hγ N).le)
  rcases mem_iUnion₂.mp (hFcov hxN_in_K) with ⟨k, hkF, hxNk⟩
  have hk_le : k ≤ N := Finset.le_sup (f := id) hkF
  exact hx N (mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hk_le), hxNk⟩)

private lemma not_compactSpace_boundedOmegaOneUltrafilters :
    ¬ CompactSpace BoundedOmegaOneUltrafilters := by
  intro hcomp
  let U : OmegaOneIdx → Set BoundedOmegaOneUltrafilters := fun α => { v | Set.Iic α ∈ v.val }
  have hUopen : ∀ α, IsOpen (U α) := fun α =>
    (ultrafilter_isOpen_basic (Set.Iic α)).preimage continuous_subtypeVal
  have hUcov : (univ : Set BoundedOmegaOneUltrafilters) ⊆ ⋃ α, U α := by
    intro v _
    rcases v.property with ⟨α, hα⟩
    exact mem_iUnion.mpr ⟨α, hα⟩
  rcases isCompact_univ.elim_finite_subcover U hUopen hUcov with ⟨F, hFcov⟩
  have : NoMaxOrder OmegaOneIdx := omegaOneIdx_noMaxOrder
  have : Nonempty OmegaOneIdx := omegaOneIdx_nonempty
  obtain ⟨γ, hγ⟩ : ∃ γ : OmegaOneIdx, ∀ α ∈ F, α < γ := by
    by_cases hF : F.Nonempty
    · obtain ⟨γ, hγ⟩ := exists_gt (F.max' hF)
      exact ⟨γ, fun α hα => lt_of_le_of_lt (F.le_max' α hα) hγ⟩
    · rw [Finset.not_nonempty_iff_eq_empty] at hF
      subst hF
      exact ⟨Classical.arbitrary OmegaOneIdx, fun _ h => absurd h (Finset.notMem_empty _)⟩
  let p : BoundedOmegaOneUltrafilters :=
    ⟨pure γ, ⟨γ, Ultrafilter.mem_pure.mpr (Set.mem_Iic.mpr le_rfl)⟩⟩
  rcases mem_iUnion₂.mp (hFcov (mem_univ p)) with ⟨α, hαF, hpα⟩
  have hle : γ ≤ α := hpα
  exact not_lt_of_ge hle (hγ α hαF)

private lemma not_metacompactSpace_boundedOmegaOneUltrafilters :
    ¬ MetacompactSpace BoundedOmegaOneUltrafilters := by
  intro hmeta
  have := countablyCompactSpace_boundedOmegaOneUltrafilters
  exact not_compactSpace_boundedOmegaOneUltrafilters
    compactSpace_of_metacompactSpace_of_countablyCompactSpace

private lemma not_paracompactSpace_boundedOmegaOneUltrafilters :
    ¬ ParacompactSpace BoundedOmegaOneUltrafilters := by
  intro hpara
  have := countablyCompactSpace_boundedOmegaOneUltrafilters
  exact not_compactSpace_boundedOmegaOneUltrafilters
    compactSpace_of_paracompactSpace_of_countablyCompactSpace

end BoundedOmegaOneUltrafiltersSection


/-- Solution to `TBE-OP-10166`: extremally disconnected, locally relatively compact,
not paracompact. -/
theorem tbe_op_10166 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10166 :=
  ⟨BoundedOmegaOneUltrafilters, inferInstance,
    extremallyDisconnected_boundedOmegaOneUltrafilters,
    locallyRelativelyCompactSpace_boundedOmegaOneUltrafilters,
    not_paracompactSpace_boundedOmegaOneUltrafilters⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOpBatch45
