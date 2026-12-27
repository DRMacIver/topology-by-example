/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Dimension from a directed family of projections

In a compact space, a directed separating family of continuous
maps eventually distinguishes the complements of a finite cover.
Shrink the corresponding cover downstairs to pull back an upper
bound on covering dimension.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

variable {X ι : Type*} [TopologicalSpace X] [CompactSpace X] [Nonempty ι] [SemilatticeSup ι]
  {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)] [∀ i, T2Space (Y i)]
  (p : ∀ i, C(X, Y i))

/-- The equivalence relations of a family of projections decrease. -/
def Refines : Prop :=
  ∀ ⦃i j⦄, i ≤ j → ∀ ⦃x y⦄, p j x = p j y → p i x = p i y

/-- The family of projections separates the points. -/
def Separates : Prop :=
  ∀ ⦃x y⦄, (∀ i, p i x = p i y) → x = y

theorem finite_projection (hr : Refines p) (hs : Separates p)
    {α : Type*} [Nonempty α] (F : α → Set X) (hc : ∀ j, IsClosed (F j))
    (he : ∀ x, ∃ j, x ∉ F j) : ∃ i, ∀ y : Y i, ∃ j, y ∉ p i '' F j := by
  by_contra! h
  have : ∀ j, CompactSpace (F j) := fun j ↦ isCompact_iff_compactSpace.mp (hc j).isCompact
  let q := fun i j (x : ∀ j, F j) ↦ p i (x j).val
  have hq (i j) : Continuous (q i j) := (p i).continuous.comp
    (continuous_subtypeVal.comp (continuous_apply j))
  let K := fun i ↦ {x | ∀ j k, q i j x = q i k x}
  have hk (i) : IsClosed (K i) := by
    simp only [K, ofPred_forall]
    exact isClosed_iInter fun j ↦ isClosed_iInter fun k ↦ isClosed_eq (hq i j) (hq i k)
  have hm : Antitone K := fun _ _ e _ hx j k ↦ hr e (hx j k)
  have hn (i) : (K i).Nonempty := by
    obtain ⟨y, hy⟩ := h i
    choose x hx ex using hy
    exact ⟨fun j ↦ ⟨x j, hx j⟩, fun j k ↦ (ex j).trans (ex k).symm⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K
    hm.directed_ge hn (fun i ↦ (hk i).isCompact) hk
  obtain ⟨j⟩ := ‹Nonempty α›
  obtain ⟨k, h'⟩ := he (x j).val
  exact h' ((hs fun i ↦ mem_iInter.mp hx i k j) ▸ (x k).property)

theorem directed_dimension (hr : Refines p) (hs : Separates p)
    {d : ℕ} (hd : ∀ i, CoveringDimLe (Y i) d) : CoveringDimLe X d := by
  intro n U ho hu
  rcases isEmpty_or_nonempty X with h | h
  · exact ⟨U, ho, fun _ ↦ Subset.rfl, hu, fun x ↦ isEmptyElim x⟩
  have he (x) : ∃ i, x ∉ (U i)ᶜ := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hu]; trivial)
    exact ⟨i, fun h ↦ h hi⟩
  have : Nonempty (Fin n) := ⟨(he (Classical.arbitrary _)).choose⟩
  obtain ⟨i, hi⟩ := finite_projection p hr hs (fun j ↦ (U j)ᶜ)
    (fun j ↦ (ho j).isClosed_compl) he
  let V := fun j ↦ (p i '' (U j)ᶜ)ᶜ
  have hv (j) : IsOpen (V j) :=
    ((ho j).isClosed_compl.isCompact.image (p i).continuous).isClosed.isOpen_compl
  obtain ⟨W, hw, hwv, he', hn⟩ := hd i n V hv
    (eq_univ_of_forall fun y ↦ mem_iUnion.mpr (hi y))
  refine ⟨fun j ↦ p i ⁻¹' W j, fun j ↦ (hw j).preimage (p i).continuous,
    fun j x hx ↦ by_contra fun h ↦ hwv j hx ⟨x, h, rfl⟩, ?_, fun x ↦ hn _⟩
  rw [← preimage_iUnion, he', preimage_univ]

end TopologyByExample.RigidHI
