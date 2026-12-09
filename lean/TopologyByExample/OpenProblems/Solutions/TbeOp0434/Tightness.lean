/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Tightness via `κ`-closed sets

For an infinite cardinal `κ`, a set `A` in a topological space is `κ`-closed if it contains the
closure of each of its subsets of cardinality at most `κ`. The tightness of a space is at most
`κ` exactly when every `κ`-closed set is closed. We prove this characterization and two
permanence results: tightness does not increase under closed continuous maps whose fibres
behave well (in particular from a compact space onto its image with finite fibres), and finite
powers of a compact space have the same tightness bound.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0434

universe u v

variable {Z : Type u} [TopologicalSpace Z] {W : Type v} [TopologicalSpace W]

/-- A set is `κ`-closed if it contains the closure of each of its subsets of cardinality at
most `κ`. -/
def IsKClosed (κ : Cardinal.{u}) (A : Set Z) : Prop :=
  ∀ B ⊆ A, #B ≤ κ → closure B ⊆ A

/-- Every `κ`-closed subset of `Z` is closed. -/
def KClosedClosed (κ : Cardinal.{u}) (Z : Type u) [TopologicalSpace Z] : Prop :=
  ∀ A : Set Z, IsKClosed κ A → IsClosed A

/-- `topTightness Z ≤ κ` unfolds to the defining closure property at `κ`. -/
theorem topTightness_le_iff {κ : Cardinal.{u}} :
    topTightness Z ≤ κ ↔ ∀ (A : Set Z) (x : Z), x ∈ closure A →
      ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B := by
  set S := {κ : Cardinal.{u} | ∀ (A : Set Z) (x : Z), x ∈ closure A →
    ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B}
  have hS : S.Nonempty := ⟨#Z, fun A x hx => ⟨A, subset_rfl, mk_set_le A, hx⟩⟩
  constructor
  · intro hle A x hx
    obtain ⟨B, hBA, hB, hxB⟩ := csInf_mem hS A x hx
    exact ⟨B, hBA, hB.trans hle, hxB⟩
  · intro h
    exact csInf_le' h

/-- If the tightness is at most `κ`, then every `κ`-closed set is closed. -/
theorem kClosedClosed_of_topTightness_le {κ : Cardinal.{u}} (h : topTightness Z ≤ κ) :
    KClosedClosed κ Z := by
  intro A hA
  refine closure_subset_iff_isClosed.1 fun x hx => ?_
  obtain ⟨B, hBA, hB, hxB⟩ := topTightness_le_iff.1 h A x hx
  exact hA B hBA hB hxB

/-- For infinite `κ`, if every `κ`-closed set is closed then the tightness is at most `κ`. -/
theorem topTightness_le_of_kClosedClosed {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (h : KClosedClosed κ Z) : topTightness Z ≤ κ := by
  refine topTightness_le_iff.2 fun A x hx => ?_
  -- the union of the closures of the small subsets of `A`
  set A' : Set Z := ⋃ B ∈ {B : Set Z | B ⊆ A ∧ #B ≤ κ}, closure B with hA'
  have hAA' : A ⊆ A' := fun a ha =>
    mem_biUnion (x := {a}) ⟨singleton_subset_iff.2 ha, by simpa using one_le_aleph0.trans hκ⟩
      (subset_closure rfl)
  have hK : IsKClosed κ A' := by
    intro C hCA' hC
    have hc : ∀ c : C, ∃ B : Set Z, (B ⊆ A ∧ #B ≤ κ) ∧ (c : Z) ∈ closure B := fun c => by
      simpa [hA'] using hCA' c.property
    choose B hB hcB using hc
    have hU : #(⋃ c, B c) ≤ κ := by
      refine (mk_iUnion_le B).trans ?_
      calc #C * ⨆ c, #(B c) ≤ κ * κ := by
            gcongr
            exact ciSup_le' fun c => (hB c).2
        _ = κ := mul_eq_self hκ
    have hCU : C ⊆ closure (⋃ c, B c) := fun c hc =>
      closure_mono (subset_iUnion B ⟨c, hc⟩) (hcB ⟨c, hc⟩)
    have hUA : (⋃ c, B c) ⊆ A := iUnion_subset fun c => (hB c).1
    intro z hz
    have hz' : z ∈ closure (⋃ c, B c) := by
      simpa [closure_closure] using closure_mono hCU hz
    exact mem_biUnion (x := ⋃ c, B c) ⟨hUA, hU⟩ hz'
  have hx' : x ∈ A' := (h A' hK).closure_subset (closure_mono hAA' hx)
  obtain ⟨B, ⟨hBA, hB⟩, hxB⟩ := by simpa [hA'] using hx'
  exact ⟨B, hBA, hB, hxB⟩

/-- `κ`-closedness is preserved by preimages under continuous maps. -/
theorem IsKClosed.preimage {κ : Cardinal.{u}} {Z' : Type u} [TopologicalSpace Z'] {f : Z' → Z}
    (hf : Continuous f) {A : Set Z} (hA : IsKClosed κ A) : IsKClosed κ (f ⁻¹' A) := by
  intro B hB hBκ
  refine (closure_subset_preimage_closure_image hf).trans (preimage_mono ?_)
  exact hA _ (image_subset_iff.2 hB) (mk_image_le.trans hBκ)

/-- The intersection of a `κ`-closed set with a closed set is `κ`-closed. -/
theorem IsKClosed.inter_isClosed {κ : Cardinal.{u}} {A D : Set Z} (hA : IsKClosed κ A)
    (hD : IsClosed D) : IsKClosed κ (A ∩ D) := fun B hB hBκ =>
  subset_inter (hA B (hB.trans inter_subset_left) hBκ)
    (closure_minimal (hB.trans inter_subset_right) hD)

/-- **Closed maps do not raise tightness**, in the form needed here: if `p : Z → W` is a
continuous closed map from a regular space, every `κ`-closed subset of `W` is closed, and every
`κ`-closed subset of `Z` meets each fibre of `p` in a closed set, then every `κ`-closed subset of
`Z` is closed. -/
theorem kClosedClosed_of_isClosedMap {κ : Cardinal.{u}} {W : Type u} [TopologicalSpace W]
    [RegularSpace Z] {p : Z → W} (hp : Continuous p) (hpc : IsClosedMap p)
    (hW : KClosedClosed κ W) (hfib : ∀ A : Set Z, IsKClosed κ A → ∀ w, IsClosed (A ∩ p ⁻¹' {w})) :
    KClosedClosed κ Z := by
  intro A hA
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun z hz => ?_)
  have hFz : (A ∩ p ⁻¹' {p z})ᶜ ∈ 𝓝 z :=
    (hfib A hA (p z)).isOpen_compl.mem_nhds fun h => hz h.1
  obtain ⟨D, hDz, hDc, hDsub⟩ := exists_mem_nhds_isClosed_subset hFz
  have hE : IsClosed (p '' (A ∩ D)) := by
    refine hW _ fun B hB hBκ => ?_
    have hlift : ∀ b : B, ∃ a ∈ A ∩ D, p a = b := fun b => hB b.property
    choose a ha hpa using hlift
    have hrange : #(range a) ≤ κ := mk_range_le.trans (by simpa using hBκ)
    have hcl : closure (range a) ⊆ A ∩ D :=
      (hA.inter_isClosed hDc) _ (range_subset_iff.2 ha) hrange
    have hBsub : B ⊆ p '' closure (range a) := fun b hb =>
      ⟨a ⟨b, hb⟩, subset_closure (mem_range_self _), hpa ⟨b, hb⟩⟩
    exact (closure_minimal hBsub (hpc _ isClosed_closure)).trans (image_mono hcl)
  have hpz : p z ∉ p '' (A ∩ D) := by
    rintro ⟨a, ⟨haA, haD⟩, hpa⟩
    exact hDsub haD ⟨haA, hpa⟩
  have hnhds : D ∩ p ⁻¹' (p '' (A ∩ D))ᶜ ∈ 𝓝 z :=
    inter_mem hDz (hp.continuousAt.preimage_mem_nhds (hE.isOpen_compl.mem_nhds hpz))
  refine mem_of_superset hnhds fun a ha haA => ha.2 ⟨a, ⟨haA, ha.1⟩, rfl⟩

/-- The image of a compact space under a continuous map into a Hausdorff space meets each
`κ`-closed set in a closed set, provided the compact space has the `κ`-closed property. -/
theorem isClosed_image_preimage_of_kClosedClosed {κ : Cardinal.{u}} {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [T2Space Z] {ι : X → Z} (hι : Continuous ι)
    (hX : KClosedClosed κ X) {A : Set Z} (hA : IsKClosed κ A) : IsClosed (ι '' (ι ⁻¹' A)) :=
  ((hX _ (hA.preimage hι)).isCompact.image hι).isClosed

/-- Finite powers of a compact Hausdorff space with the `κ`-closed property have it too. -/
theorem kClosedClosed_pi_fin {κ : Cardinal.{u}} {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hX : KClosedClosed κ X) :
    ∀ n : ℕ, KClosedClosed κ (Fin n → X)
  | 0 => fun A _ => (Set.subsingleton_of_subsingleton).isClosed
  | n + 1 => by
    refine kClosedClosed_of_isClosedMap (p := Fin.tail) (continuous_pi fun i => continuous_apply _)
      ((continuous_pi fun i => continuous_apply _).isClosedMap) (kClosedClosed_pi_fin hX n)
      fun A hA w => ?_
    have hc : Continuous fun x : X => (Fin.cons x w : Fin (n + 1) → X) :=
      continuous_pi fun i => by
        refine Fin.cases ?_ (fun j => ?_) i
        · simp only [Fin.cons_zero]
          exact continuous_id
        · simpa using continuous_const
    convert isClosed_image_preimage_of_kClosedClosed hc hX hA using 1
    ext v
    constructor
    · rintro ⟨hvA, hvw⟩
      refine ⟨v 0, ?_, ?_⟩
      · simp only [mem_preimage]
        convert hvA
        rw [← hvw]
        exact Fin.cons_self_tail v
      · rw [← show Fin.tail v = w from hvw]
        exact Fin.cons_self_tail v
    · rintro ⟨x, hx, rfl⟩
      exact ⟨hx, by simp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0434
