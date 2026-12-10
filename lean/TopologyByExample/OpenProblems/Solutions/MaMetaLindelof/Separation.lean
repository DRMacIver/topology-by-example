/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.MaMetaLindelof.Induction
public import TopologyByExample.OpenProblems.Solutions.MaMetaLindelof.MAColoring
public import TopologyByExample.OpenProblems.Solutions.MaMetaLindelof.PointCountableColoring

/-!
# The separation property `SepProp`

Gruenhage and Koszmider proved that under `MA(ℵ₁)` every normal, locally compact, metalindelöf
Hausdorff space is paracompact. This file supplies the separation property `SepProp κ` for every
regular uncountable `κ` (from `MA(ℵ₁)` at `κ = ℵ₁`, and in ZFC above `ℵ₁`) and feeds it to the
cardinal induction.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Ordinal Order TopologyByExample.OpenProblems TopologyByExample.SetTheory

namespace TopologyByExample.MaMetaLindelof

universe u

/-- A colouring of a stationary set with a stationary colour class whose members are good gives the
conclusion of `SepProp`. -/
theorem sepProp_conclusion_of_coloring {κ : Cardinal.{u}} {X : Type*} {T : Set κ.ord.ToType}
    (B Y : κ.ord.ToType → Set X) {C : Type*} (c : T → C)
    (hfib : ∃ n, IsStationary (Subtype.val '' (c ⁻¹' {n})))
    (hgood : ∀ t : T, (Y t \ ⋃ s ∈ {s : T | s ≠ t ∧ c s = c t}, B s).Infinite) :
    ∃ A ⊆ T, IsStationary A ∧ ∀ α ∈ A, (Y α \ ⋃ β ∈ {β | β ∈ A ∧ β ≠ α}, B β).Infinite := by
  obtain ⟨n, hn⟩ := hfib
  refine ⟨Subtype.val '' (c ⁻¹' {n}), ?_, hn, ?_⟩
  · rintro _ ⟨t, _, rfl⟩
    exact t.property
  rintro _ ⟨t, htn, rfl⟩
  refine (hgood t).mono (sdiff_subset_sdiff_right ?_)
  intro x hx
  obtain ⟨_, ⟨⟨s, hsn, rfl⟩, hne⟩, hxs⟩ := mem_iUnion₂.1 hx
  simp only [mem_preimage, mem_singleton_iff] at hsn htn
  exact mem_iUnion₂.2 ⟨s, ⟨fun h ↦ hne (h ▸ rfl), hsn.trans htn.symm⟩, hxs⟩

/-- A stationary set split into fewer colour classes than `cof` has a stationary class. -/
theorem exists_isStationary_fiber {α : Type u} [LinearOrder α] [WellFoundedLT α]
    (hα : Order.cof α ≠ ℵ₀) {T : Set α} (hT : IsStationary T) {C : Type u} (c : T → C)
    (hC : #C < Order.cof α) : ∃ n, IsStationary (Subtype.val '' (c ⁻¹' {n})) := by
  have hU : T = ⋃ n, Subtype.val '' (c ⁻¹' {n}) := by
    ext x
    simp only [mem_iUnion, mem_image, mem_preimage, mem_singleton_iff]
    exact ⟨fun hx ↦ ⟨_, ⟨x, hx⟩, rfl, rfl⟩, fun ⟨_, t, _, ht⟩ ↦ ht ▸ t.property⟩
  rw [hU] at hT
  exact (isStationary_iUnion_iff hα (by simpa using hC)).1 hT

/-- In ZFC, `SepProp κ` holds for every regular `κ > ℵ₁`. -/
theorem sepProp_of_aleph1_lt {κ : Cardinal.{u}} (hκ : ℵ₁ < κ) (hreg : κ.IsRegular)
    (X : Type u) [TopologicalSpace X] : SepProp κ X := by
  intro T hT B Y _ hBpc hYc hY
  have hcof : Order.cof κ.ord.ToType = κ := by rw [Ordinal.cof_toType, hreg.cof_ord]
  obtain ⟨C, c, hC, hdisj⟩ := exists_aleph1_coloring_of_pointCountable
    (fun t : T ↦ B t.val) (fun t : T ↦ Y t.val)
    (fun x ↦ ((hBpc x).preimage Subtype.val_injective).mono fun t ht ↦
      (show t.val ∈ {α | α ∈ T ∧ x ∈ B α} from ⟨t.property, ht⟩)) (fun t ↦ hYc t.val t.property)
  refine sepProp_conclusion_of_coloring B Y c
    (exists_isStationary_fiber (by rw [hcof]; exact (aleph0_lt_aleph_one.trans hκ).ne') hT c
      (by rw [hcof]; exact hC.trans_lt hκ)) fun t ↦ ?_
  have hYi : (Y t).Infinite := by
    simpa using hY t.val t.property ∅ (by simp)
  convert hYi using 1
  refine sdiff_eq_left.2 (disjoint_iUnion₂_right.2 fun s hs ↦ ?_)
  exact (hdisj s t hs.1 hs.2).symm

/-- Under `MA(ℵ₁)`, `SepProp ℵ₁` holds for every Hausdorff space. -/
theorem sepProp_aleph1_of_martinsAxiom (hMA : MartinsAxiomKappa (ℵ₁ : Cardinal.{0}))
    (X : Type) [TopologicalSpace X] [T2Space X] : SepProp (ℵ₁ : Cardinal.{0}) X := by
  classical
  intro T hT B Y hBc hBpc hYc hY
  have hcof : Order.cof (ℵ₁ : Cardinal.{0}).ord.ToType = ℵ₁ := by
    rw [Ordinal.cof_toType, isRegular_aleph_one.cof_ord]
  have hTc : #T ≤ ℵ₁ := (Cardinal.mk_set_le T).trans (Cardinal.mk_ord_toType _).le
  obtain ⟨c, hc⟩ := exists_nat_coloring_of_martinsAxiom hMA hTc
    (fun t : T ↦ B t.val) (fun t : T ↦ Y t.val) (fun t : T ↦ hBc t.val t.property)
    (fun x ↦ ((hBpc x).preimage Subtype.val_injective).mono fun (t : T) ht ↦
      (show t.val ∈ {α | α ∈ T ∧ x ∈ B α} from ⟨t.property, ht⟩))
    (fun t : T ↦ hYc t.val t.property)
    (fun (t : T) F htF ↦ by
      have h := hY t.val t.property (F.map (Function.Embedding.subtype _)) (by
        intro β hβ
        obtain ⟨s, hs, rfl⟩ := Finset.mem_map.1 hβ
        exact ⟨s.property, fun h ↦ htF (Subtype.ext h ▸ hs)⟩)
      convert h using 2
      ext x
      simp)
  have hcne : Order.cof (ℵ₁ : Cardinal.{0}).ord.ToType ≠ ℵ₀ := by
    rw [hcof]; exact aleph0_lt_aleph_one.ne'
  refine sepProp_conclusion_of_coloring B Y c ?_ hc
  have hU : T = ⋃ n, Subtype.val '' (c ⁻¹' {n}) := by
    ext x
    simp only [mem_iUnion, mem_image, mem_preimage, mem_singleton_iff]
    exact ⟨fun hx ↦ ⟨_, ⟨x, hx⟩, rfl, rfl⟩, fun ⟨_, t, _, ht⟩ ↦ ht ▸ t.property⟩
  rw [hU] at hT
  exact (isStationary_iUnion_iff_of_countable hcne).1 hT

/-- Under `MA(ℵ₁)`, `SepProp κ` holds for every regular uncountable `κ`. -/
theorem sepProp_of_martinsAxiom (hMA : MartinsAxiomKappa (ℵ₁ : Cardinal.{0}))
    (X : Type) [TopologicalSpace X] [T2Space X] (κ : Cardinal.{0}) (hκ : ℵ₀ < κ)
    (hreg : κ.IsRegular) : SepProp κ X := by
  rcases (show ℵ₁ ≤ κ from succ_aleph0 ▸ Order.succ_le_of_lt hκ).eq_or_lt with h | h
  · subst h
    exact sepProp_aleph1_of_martinsAxiom hMA X
  · exact sepProp_of_aleph1_lt h hreg X

end TopologyByExample.MaMetaLindelof
