/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentLocalScottBounds

/-!
# The Baire property for coherent core-compact Scott dcpos

In a closed subspace, a sequence of open sets meeting the subspace has a common
point there whenever each open set is way below its predecessor. The argument
inserts intermediate opens by core compactness, arranges a grid of decreasing
columns and takes the supremum of their infima.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoherentScott

variable {X : Type*} [TopologicalSpace X] [CoreCompactSpace X] {A : Set X}

private theorem widen {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (hw : WayBelowOpen V U) :
    ∃ W : Set X, WayBelowOpen W U ∧ ∃ S : ℕ → Set X, S 0 = V ∧
      (∀ k, IsOpen (S k)) ∧ (∀ k, S k ⊆ W) ∧ ∀ k, WayBelowOpen (S k) (S (k + 1)) := by
  obtain ⟨W, ho, hvw, hwu⟩ := CoreCompactSpace.interpolate hu hw
  let T := {B : Set X // IsOpen B ∧ WayBelowOpen B W}
  have step (B : T) : ∃ B' : T, WayBelowOpen B.val B'.val := by
    obtain ⟨B', hB', hbb', hb'w⟩ := CoreCompactSpace.interpolate ho B.property.2
    exact ⟨⟨B', hB', hb'w⟩, hbb'⟩
  choose nextB hnext using step
  let S : ℕ → T := Nat.rec ⟨V, hv, hvw⟩ fun _ ↦ nextB
  exact ⟨W, hwu, fun k ↦ (S k).val, rfl, fun k ↦ (S k).property.1,
    fun k ↦ (S k).property.2.1, fun k ↦ hnext (S k)⟩

variable [ScottTopologySpace X] [DSpace X]

section

variable (hinf : HasDescendingInfs X)
include hinf

/-- A lower set meeting each open in a sequence, each way below its predecessor,
contains an increasing sequence visiting these opens in order. -/
theorem HasDescendingInfs.exists_chain (ha : ∀ x ∈ A, ∀ y, SpecLE y x → y ∈ A)
    (U : ℕ → Set X) (hu : ∀ i, IsOpen (U i))
    (hne : ∀ i, (A ∩ U i).Nonempty) (hw : ∀ i, WayBelowOpen (U (i + 1)) (U i)) :
    ∃ d : ℕ → X, (∀ i, d i ∈ A ∩ U i) ∧ (∀ i, SpecLE (d i) (d (i + 1))) ∧
      ∃ p, IsSpecLUB (range d) p ∧ p ∈ closure (range d) := by
  choose W hwu S hs₀ ho hsub hs using fun i ↦ widen (hu i) (hu (i + 1)) (hw i)
  let V (i k : ℕ) := A ∩ S i k
  have hv (i : ℕ) : (V i 0).Nonempty := by
    unfold V
    rw [hs₀ i]
    exact hne (i + 1)
  have hinc (i k : ℕ) : V i k ⊆ V i (k + 1) := fun _ h ↦ ⟨h.1, (hs i k).1 h.2⟩
  have hvsub (i k : ℕ) : V (i + 1) k ⊆ V i 0 := by
    intro x hx
    exact ⟨hx.1, (hs₀ i).symm ▸ (hwu (i + 1)).1 (hsub _ k hx.2)⟩
  obtain ⟨a, hmem, hgrid⟩ := exists_grid (V := V) specLE_refl
    (fun h h' ↦ h.trans h') hv hinc hvsub
    (fun i k ↦ finiteLowerCovers ha (ho i (k + 1)) (hs i k))
  have col (i : ℕ) : ∃ d ∈ A ∩ U i, (∀ k, SpecLE d (a i k)) ∧
      ∀ x, (∀ k, SpecLE x (a i k)) → SpecLE x d := by
    obtain ⟨x, hx, hl⟩ := exists_lower_bound (hu i) (hwu i) (a i)
      (fun k ↦ hsub i k (hmem i k).2)
    have hxa (k : ℕ) : SpecLE x (a i k) := by
      obtain ⟨j, hj, hxj⟩ := hl k
      induction hj with
      | refl => exact hxj
      | step _ ih => exact ih (hxj.trans (hgrid i _).1)
    obtain ⟨d, hd, hg⟩ := hinf (a i) (fun k ↦ (hgrid i k).1) ⟨x, hxa⟩
    exact ⟨d, ⟨ha _ (hmem i 0).1 d (hd 0),
      specLE_iff_forall_isOpen.mp (hg x hxa) _ (hu i) hx⟩, hd, hg⟩
  choose d hd hl hg using col
  have hstep (i : ℕ) : SpecLE (d i) (d (i + 1)) :=
    hg (i + 1) _ fun k ↦ (hl i (k + 1)).trans (hgrid i k).2
  have hle (i j : ℕ) (hij : i ≤ j) : SpecLE (d i) (d j) := by
    induction hij with
    | refl => exact specLE_refl _
    | step _ ih => exact ih.trans (hstep _)
  have hdir : DirectedOn SpecLE (range d) :=
    directedOn_range.mpr fun i j ↦
      ⟨max i j, hle i _ (le_max_left _ _), hle j _ (le_max_right _ _)⟩
  exact ⟨d, hd, hstep, DSpace.exists_lub_and_mem_closure _ (range_nonempty d) hdir⟩

/-- A closed set meeting each open in a sequence meets the intersection if
each open is way below its predecessor. -/
theorem HasDescendingInfs.nonempty_inter (ha : IsClosed A) (U : ℕ → Set X)
    (hu : ∀ i, IsOpen (U i))
    (hne : ∀ i, (A ∩ U i).Nonempty) (hw : ∀ i, WayBelowOpen (U (i + 1)) (U i)) :
    ∃ p ∈ A, ∀ i, p ∈ U i := by
  obtain ⟨d, hd, _, p, hp, hc⟩ := hinf.exists_chain
    (fun _ hx _ hy ↦ closure_minimal (singleton_subset_iff.mpr hx) ha hy) U hu hne hw
  have hda : range d ⊆ A := range_subset_iff.mpr fun i ↦ (hd i).1
  exact ⟨p, closure_minimal hda ha hc, fun i ↦
    specLE_iff_forall_isOpen.mp (hp.1 _ (mem_range_self i)) _ (hu i) (hd i).2⟩

omit [ScottTopologySpace X] [DSpace X] hinf in
/-- Refine a sequence of relatively dense open sets, starting in a prescribed
open set, so that each term is way below its predecessor. -/
theorem exists_refinement (U : ℕ → Set X) (hu : ∀ i, IsOpen (U i))
    (hd : ∀ i, ∀ V : Set X, IsOpen V → (A ∩ V).Nonempty → (A ∩ (V ∩ U i)).Nonempty)
    (W : Set X) (ho : IsOpen W) (hne : (A ∩ W).Nonempty) :
    ∃ S : ℕ → Set X, S 0 = W ∧ (∀ i, IsOpen (S i)) ∧ (∀ i, (A ∩ S i).Nonempty) ∧
      (∀ i, WayBelowOpen (S (i + 1)) (S i)) ∧ ∀ i, S (i + 1) ⊆ U i := by
  let T := {V : Set X // IsOpen V ∧ (A ∩ V).Nonempty}
  have step (i : ℕ) (V : T) : ∃ B : T, WayBelowOpen B.val V.val ∧ B.val ⊆ U i := by
    obtain ⟨x, hxa, hx⟩ := hd i _ V.property.1 V.property.2
    obtain ⟨B, hb, hxb, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _
      (V.property.1.inter (hu i)) x hx
    exact ⟨⟨B, hb, x, hxa, hxb⟩, hw.mono subset_rfl inter_subset_left,
      hw.1.trans inter_subset_right⟩
  choose nextB hw hs using step
  let S : ℕ → T := Nat.rec ⟨W, ho, hne⟩ nextB
  exact ⟨fun i ↦ (S i).val, rfl, fun i ↦ (S i).property.1, fun i ↦ (S i).property.2,
    fun i ↦ hw i (S i), fun i ↦ hs i (S i)⟩

private theorem meets_dense (ha : IsClosed A) (U : ℕ → Set X) (hu : ∀ i, IsOpen (U i))
    (hd : ∀ i, ∀ V : Set X, IsOpen V → (A ∩ V).Nonempty → (A ∩ (V ∩ U i)).Nonempty)
    (W : Set X) (ho : IsOpen W) (hne : (A ∩ W).Nonempty) :
    ∃ p ∈ A ∩ W, ∀ i, p ∈ U i := by
  obtain ⟨S, hs, hos, hn, hw, hsub⟩ := exists_refinement U hu hd W ho hne
  obtain ⟨p, hp, hv⟩ := hinf.nonempty_inter ha S hos hn hw
  exact ⟨p, ⟨hp, hs ▸ hv 0⟩, fun i ↦ hsub i (hv (i + 1))⟩

/-- An irreducible closed set meets the intersection of any sequence of opens
that it meets individually. -/
theorem HasDescendingInfs.meets_opens (ha : IsClosed A) (hi : IsIrreducible A) (U : ℕ → Set X)
    (hu : ∀ i, IsOpen (U i)) (hne : ∀ i, (A ∩ U i).Nonempty) :
    ∃ p ∈ A, ∀ i, p ∈ U i := by
  obtain ⟨p, hp, h⟩ := meets_dense hinf ha U hu
    (fun i V hv hv' ↦ hi.isPreirreducible V _ hv (hu i) hv' (hne i)) _ (hu 0) (hne 0)
  exact ⟨p, hp.1, h⟩

/-- The Baire property on closed subspaces under the order hypothesis. -/
theorem HasDescendingInfs.baireSpace_of_isClosed (ha : IsClosed A) : BaireSpace A where
  baire_property f ho hd := by
    rw [dense_iff_inter_open]
    intro O hO hne
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hO
    choose U hu he using fun i ↦ isOpen_induced_iff.mp (ho i)
    have hd' (i : ℕ) (V : Set X) (hv : IsOpen V) (hne : (A ∩ V).Nonempty) :
        (A ∩ (V ∩ U i)).Nonempty := by
      obtain ⟨x, hx, hxv⟩ := hne
      obtain ⟨y, hy, hyf⟩ := dense_iff_inter_open.mp (hd i) _
        (hv.preimage continuous_subtypeVal) ⟨⟨x, hx⟩, hxv⟩
      exact ⟨y.val, y.property, hy, show y ∈ Subtype.val ⁻¹' U i from (he i).symm ▸ hyf⟩
    obtain ⟨x, hx⟩ := hne
    obtain ⟨p, ⟨hpa, hpw⟩, hp⟩ := meets_dense hinf ha U hu hd' W hw ⟨x.val, x.property, hx⟩
    refine ⟨⟨p, hpa⟩, hpw, mem_iInter.mpr fun i ↦ ?_⟩
    rw [← he i]
    exact hp i

/-- The Baire property under the order hypothesis. -/
theorem HasDescendingInfs.baireSpace : BaireSpace X where
  baire_property f ho hd := by
    rw [dense_iff_inter_open]
    intro W hw hne
    obtain ⟨p, hp, h⟩ := meets_dense hinf isClosed_univ f ho (fun i V hv hv' ↦ by
      rw [univ_inter] at hv' ⊢
      exact dense_iff_inter_open.mp (hd i) V hv hv') W hw (by simpa using hne)
    exact ⟨p, hp.2, mem_iInter.mpr h⟩

end

variable [CoherentSpace X]

/-- In a coherent core-compact Scott dcpo, a lower set meeting successive opens,
each way below its predecessor, contains an increasing sequence through them. -/
theorem exists_chain (ha : ∀ x ∈ A, ∀ y, SpecLE y x → y ∈ A)
    (U : ℕ → Set X) (hu : ∀ i, IsOpen (U i))
    (hne : ∀ i, (A ∩ U i).Nonempty) (hw : ∀ i, WayBelowOpen (U (i + 1)) (U i)) :
    ∃ d : ℕ → X, (∀ i, d i ∈ A ∩ U i) ∧ (∀ i, SpecLE (d i) (d (i + 1))) ∧
      ∃ p, IsSpecLUB (range d) p ∧ p ∈ closure (range d) :=
  hasDescendingInfs.exists_chain ha U hu hne hw

/-- Every closed subspace of a coherent core-compact Scott dcpo is Baire. -/
theorem baireSpace_of_isClosed (ha : IsClosed A) : BaireSpace A :=
  hasDescendingInfs.baireSpace_of_isClosed ha

/-- Every coherent core-compact Scott dcpo is Baire. -/
theorem baireSpace : BaireSpace X :=
  hasDescendingInfs.baireSpace

end TopologyByExample.CoherentScott
