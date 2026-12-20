/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPairPatterns
public import TopologyByExample.Theorems.CpGamma

/-!
# Uniform separation of two families of binary sequences

In a γ-sum of two subspaces of Cantor space, arbitrarily late pairwise
differences have a uniform bound eventually for each pair. This form
of the obstruction only uses indexed selections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.GammaPair

open SelectionPrinciples

variable {X Y : Set Bits}

private def thicken (F : Set X) (n m : ℕ) : Set X :=
  ⋃ x ∈ F, ⋂ i ∈ Ico n m, {z : X | z.val i = x.val i}

private theorem subset_thicken (F : Set X) (n m : ℕ) : F ⊆ thicken F n m :=
  fun _ hx ↦ mem_biUnion hx (mem_iInter₂.mpr fun _ _ ↦ rfl)

private theorem isOpen_thicken (F : Set X) (n m : ℕ) : IsOpen (thicken F n m) := by
  refine isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ (finite_Ico _ _).isOpen_biInter ?_
  intro i _
  have hc : Continuous fun y : X ↦ y.val i := (continuous_apply i).comp continuous_subtypeVal
  exact (isOpen_discrete ({x.val i} : Set Bool)).preimage hc

private theorem separate_finsets
    (h : ∀ x : X, ∀ y : Y, ∀ n, ∃ i ≥ n, x.val i ≠ y.val i)
    (n : ℕ) {A : Set X} {B : Set Y} (hA : A.Finite) (hB : B.Finite) :
    ∃ m, ∀ x ∈ A, ∀ y ∈ B, ∃ i ∈ Ico n m, x.val i ≠ y.val i := by
  refine Eventually.exists (f := atTop) ?_
  apply (eventually_all_finite hA).mpr
  intro x _
  apply (eventually_all_finite hB).mpr
  intro y _
  obtain ⟨i, hi, hxy⟩ := h x y n
  exact (eventually_gt_atTop i).mono fun _ hm ↦ ⟨i, ⟨hi, hm⟩, hxy⟩

private theorem separate_open (h : ∀ x : X, ∀ y : Y, ∀ n, ∃ i ≥ n, x.val i ≠ y.val i)
    (n : ℕ) (F : Finset (X ⊕ Y)) :
    ∃ (U : Set (X ⊕ Y)) (m : ℕ), IsOpen U ∧ (F : Set (X ⊕ Y)) ⊆ U ∧
      ∀ x : X, Sum.inl x ∈ U → ∀ y : Y, Sum.inr y ∈ U → ∃ i ∈ Ico n m, x.val i ≠ y.val i := by
  let A := Sum.inl ⁻¹' (F : Set (X ⊕ Y))
  let B := Sum.inr ⁻¹' (F : Set (X ⊕ Y))
  have hA : A.Finite := F.finite_toSet.preimage Sum.inl_injective.injOn
  have hB : B.Finite := F.finite_toSet.preimage Sum.inr_injective.injOn
  obtain ⟨m, hm⟩ := separate_finsets h n hA hB
  let U : Set (X ⊕ Y) := {z | Sum.elim (· ∈ thicken A n m) (· ∈ thicken B n m) z}
  refine ⟨U, m, isOpen_sum_iff.mpr ⟨isOpen_thicken A n m, isOpen_thicken B n m⟩, ?_, ?_⟩
  · rintro (x | y) hz
    · exact subset_thicken A n m hz
    exact subset_thicken B n m hz
  intro x hx y hy
  obtain ⟨a, ha, hax⟩ := mem_iUnion₂.mp (show x ∈ thicken A n m from hx)
  obtain ⟨b, hb, hby⟩ := mem_iUnion₂.mp (show y ∈ thicken B n m from hy)
  obtain ⟨i, hi, hab⟩ := hm a ha b hb
  exact ⟨i, hi, by rw [show x.val i = a.val i from mem_iInter₂.mp hax i hi,
    show y.val i = b.val i from mem_iInter₂.mp hby i hi]; exact hab⟩

/-- If the sum is γ and opposite points always differ arbitrarily late,
one sequence of bounds eventually witnesses this for every pair. -/
theorem uniform_separation (h : ∀ x : X, ∀ y : Y, ∀ n, ∃ i ≥ n, x.val i ≠ y.val i)
    (hg : GerlitsNagy (X ⊕ Y)) :
    ∃ f : ℕ → ℕ, ∀ x : X, ∀ y : Y,
      ∀ᶠ n in atTop, ∃ i ∈ Ico n (f n), x.val i ≠ y.val i := by
  have hw := omegaGamma_of_selectionS1 hg
  choose U m ho hs hd using separate_open h
  choose F hF using fun n ↦ hw.eventually_mem (U n) (ho n) (fun s ↦ ⟨s, hs n s⟩)
  obtain ⟨g, hg'⟩ := isEventualSelectionSet_univ_of_omegaGamma hw
    (fun n k ↦ U n (F n k)) (fun n k ↦ ho n (F n k)) fun z _ n ↦ hF n z
  refine ⟨fun n ↦ m n (F n (g n)), fun x y ↦ ?_⟩
  filter_upwards [hg' (Sum.inl x) (mem_univ _), hg' (Sum.inr y) (mem_univ _)] with n hx hy
  exact hd n (F n (g n)) x hx y hy

end TopologyByExample.GammaPair
