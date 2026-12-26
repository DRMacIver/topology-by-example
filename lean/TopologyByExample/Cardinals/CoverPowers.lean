/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoverDegreeMaps
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Cardinals.Operators

/-!
# The ω-Lindelöf degree and finite powers

Each finite power of a compact subset has a neighbourhood base of powers of
open neighbourhoods. Thinning a cover of these neighbourhoods bounds the
Lindelöf degree of the power. Using just finite compacta gives precisely
the supremum of the Lindelöf degrees of the finite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal hiding univ
open Set Topology

namespace TopologyByExample.Cardinals

open CoverGames

universe u

variable {X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}} {k : Kind}

private def box (n : ℕ) (s : Set X) : Set (Fin n → X) :=
  univ.pi fun _ ↦ s

private theorem compact_box (n : ℕ) {s : Set X} (hs : IsCompact s) :
    IsCompact (box n s) := isCompact_univ_pi fun _ ↦ hs

private theorem power_tube (n : ℕ) {s : Set X} (hs : IsCompact s)
    {W : Set (Fin n → X)} (ho : IsOpen W) (h : box n s ⊆ W) :
    ∃ V : Set X, IsOpen V ∧ s ⊆ V ∧ box n V ⊆ W := by
  induction n with
  | zero => exact ⟨univ, isOpen_univ, subset_univ _, fun _ _ ↦ h fun i ↦ Fin.elim0 i⟩
  | succ n ih =>
    let f : X × (Fin n → X) → (Fin (n + 1) → X) := fun p ↦ Fin.cons p.1 p.2
    have hf : Continuous f := by unfold f; fun_prop
    have hprod : s ×ˢ box n s ⊆ f ⁻¹' W := by
      intro p hp
      apply h
      intro i _
      cases i using Fin.cases with
      | zero => simpa [f] using hp.1
      | succ i => simpa [f] using hp.2 i (mem_univ _)
    obtain ⟨U, V, hu, hv, hsu, hsv, hsuv⟩ :=
      generalized_tube_lemma hs (compact_box n hs) (ho.preimage hf) hprod
    obtain ⟨T, ht, hst, htv⟩ := ih hv hsv
    refine ⟨U ∩ T, hu.inter ht, subset_inter hsu hst, fun x hx ↦ ?_⟩
    have hxt : Fin.tail x ∈ box n T := fun i _ ↦ (hx i.succ (mem_univ _)).2
    have hw : f (x 0, Fin.tail x) ∈ W := hsuv ⟨(hx 0 (mem_univ _)).1, htv hxt⟩
    simpa only [f, Fin.cons_self_tail] using hw

private theorem target_compact (hk : k ≠ .point) {s : Set X} (hs : k.target s) :
    IsCompact s := by
  cases k with
  | point => exact (hk rfl).elim
  | omega => exact (show s.Finite from hs).isCompact
  | compact => exact hs

private theorem finite_target (hk : k ≠ .point) {s : Set X} (hs : s.Finite) :
    k.target s := by
  cases k with
  | point => exact (hk rfl).elim
  | omega => exact hs
  | compact => exact hs.isCompact

/-- Both degrees bound the Lindelöf degree of each finite power. -/
theorem lindelofDegree_fin_le_coverDegree (X : Type u) [TopologicalSpace X]
    (hk : k ≠ .point) (n : ℕ) : lindelofDegree (Fin n → X) ≤ coverDegree k X := by
  have hκ := aleph0_le_coverDegree k X
  refine (lindelofDegree_le_iff hκ).mpr fun U ho hu ↦ ?_
  let A := {V : Set X | IsOpen V ∧ ∃ F ⊆ U, F.Finite ∧ box n V ⊆ ⋃₀ F}
  have hA : Covers k A := by
    intro s hs
    have hc := target_compact hk hs
    obtain ⟨F, hf, hfin, hcov⟩ := (compact_box n hc).elim_finite_subcover_image (c := id) ho
      (show box n s ⊆ ⋃ u ∈ U, u by rw [← sUnion_eq_biUnion, hu]; exact subset_univ _)
    simp only [id_eq, ← sUnion_eq_biUnion] at hcov
    obtain ⟨V, hv, hV, he⟩ := power_tube n hc (isOpen_sUnion fun _ hm ↦ ho _ (hf hm)) hcov
    exact ⟨V, ⟨hv, F, hf, hfin, he⟩, hV⟩
  obtain ⟨B, hb, hm, hB⟩ := (coverDegree_le_iff hκ).mp le_rfl A (fun _ h ↦ h.1) hA
  choose F hf hfin hcov using fun V : B ↦ (hb V.property).2
  refine ⟨⋃ V, F V, iUnion_subset hf, mk_iUnion_finite_le hκ hm hfin,
    eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := hB (range x) (finite_target hk (finite_range x))
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hcov ⟨V, hv⟩ (show x ∈ box n V from
    fun i _ ↦ hs (mem_range_self i)))
  exact mem_sUnion.mpr ⟨u, mem_iUnion.mpr ⟨_, hu⟩, hx⟩

private theorem powers_suffice (hκ : ℵ₀ ≤ κ)
    (h : ∀ n : ℕ, lindelofDegree (Fin n → X) ≤ κ) :
    omegaLindelofDegree X ≤ κ := by
  classical
  refine (coverDegree_le_iff hκ).mpr fun U ho hu ↦ ?_
  have aux (n : ℕ) : ∃ V ⊆ U, #V ≤ κ ∧ ⋃₀ (box n '' V) = univ := by
    have hcov : ⋃₀ (box n '' U) = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨u, hm, hs⟩ := hu (range x) (finite_range x)
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hm, fun i _ ↦ hs (mem_range_self i)⟩
    have hop : ∀ v ∈ box n '' U, IsOpen v := by
      rintro _ ⟨u, hm, rfl⟩
      exact isOpen_set_pi finite_univ fun _ _ ↦ ho u hm
    obtain ⟨W, hw, hm, he⟩ := (lindelofDegree_le_iff hκ).mp (h n) _ hop hcov
    obtain ⟨V, hv, hv', rfl⟩ := lift_subfamily hw
    exact ⟨V, hv, hv'.trans hm, he⟩
  choose V hv hm he using aux
  refine ⟨⋃ n, V n, iUnion_subset hv, mk_iUnion_nat_le_of_bounds hκ hm, fun s hs ↦ ?_⟩
  change s.Finite at hs
  let := hs.fintype
  let e := Fintype.equivFin s
  let x : Fin (Fintype.card s) → X := fun i ↦ (e.symm i).val
  obtain ⟨_, ⟨u, hu, rfl⟩, hx⟩ := mem_sUnion.mp
    (show x ∈ ⋃₀ (box (Fintype.card s) '' V (Fintype.card s)) by rw [he]; trivial)
  refine ⟨u, mem_iUnion.mpr ⟨_, hu⟩, fun a ha ↦ ?_⟩
  simpa [x] using hx (e ⟨a, ha⟩) (mem_univ _)

/-- The ω-Lindelöf degree is the supremum of the Lindelöf degrees of the finite powers. -/
theorem omegaLindelofDegree_eq_iSup (X : Type u) [TopologicalSpace X] :
    omegaLindelofDegree X = ⨆ n : ℕ, lindelofDegree (Fin n → X) := by
  have h (n : ℕ) : lindelofDegree (Fin n → X) ≤ omegaLindelofDegree X :=
    lindelofDegree_fin_le_coverDegree X (k := .omega) (by intro h; cases h) n
  have hb : BddAbove (range (fun n : ℕ ↦ lindelofDegree (Fin n → X))) :=
    ⟨_, forall_mem_range.mpr h⟩
  exact le_antisymm (powers_suffice ((aleph0_le_lindelofDegree _).trans
    (le_ciSup hb 0)) (le_ciSup hb)) (ciSup_le' h)

/-- Singletons already give the ordinary Lindelöf bound. -/
theorem lindelofDegree_le_omegaLindelofDegree (X : Type u) [TopologicalSpace X] :
    lindelofDegree X ≤ omegaLindelofDegree X := by
  have h := lindelofDegree_fin_le_coverDegree X (k := .omega) (by intro h; cases h) 1
  exact (lindelofDegree_le_of_continuous_surjective
    (continuous_apply (0 : Fin 1)) (fun x ↦ ⟨fun _ ↦ x, rfl⟩)).trans h

/-- A bound on k-subcovers is also a bound on ω-subcovers. -/
theorem omegaLindelofDegree_le_kLindelofDegree (X : Type u) [TopologicalSpace X] :
    omegaLindelofDegree X ≤ kLindelofDegree X :=
  powers_suffice (aleph0_le_kLindelofDegree _)
    (lindelofDegree_fin_le_coverDegree X (k := .compact) (by intro h; cases h))

private theorem projections {n : ℕ} (hk : k ≠ .point) {s : Set (Fin n → X)}
    (hs : k.target s) : ∃ t : Set X, k.target t ∧ s ⊆ box n t := by
  let t := ⋃ i, (fun x : Fin n → X ↦ x i) '' s
  refine ⟨t, ?_, fun x hx i _ ↦ mem_iUnion.mpr ⟨i, mem_image_of_mem _ hx⟩⟩
  cases k with
  | point => exact (hk rfl).elim
  | omega => exact finite_iUnion fun _ ↦ (show s.Finite from hs).image _
  | compact =>
    exact isCompact_iUnion fun i ↦ (show IsCompact s from hs).image (continuous_apply i)

/-- Finite powers do not increase the covering degrees for finite and compact sets. -/
theorem coverDegree_fin_le (X : Type u) [TopologicalSpace X] (hk : k ≠ .point) (n : ℕ) :
    coverDegree k (Fin n → X) ≤ coverDegree k X := by
  have hκ := aleph0_le_coverDegree k X
  refine (coverDegree_le_iff hκ).mpr fun U ho hu ↦ ?_
  let A := {V : Set X | IsOpen V ∧ ∃ u ∈ U, box n V ⊆ u}
  have hA : Covers k A := by
    intro s hs
    have hc := target_compact hk hs
    have ht : k.target (box n s) := by
      cases k with
      | point => exact (hk rfl).elim
      | omega => exact Set.Finite.pi fun _ : Fin n ↦ (show s.Finite from hs)
      | compact => exact compact_box n hc
    obtain ⟨u, hm, he⟩ := hu _ ht
    obtain ⟨V, hv, hV, ha⟩ := power_tube n hc (ho _ hm) he
    exact ⟨V, ⟨hv, u, hm, ha⟩, hV⟩
  obtain ⟨B, hb, hm, hB⟩ := (coverDegree_le_iff hκ).mp le_rfl A (fun _ h ↦ h.1) hA
  choose f hf he using fun V : B ↦ (hb V.property).2
  refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans hm, fun s hs ↦ ?_⟩
  obtain ⟨t, ht, hst⟩ := projections hk hs
  obtain ⟨V, hv, hV⟩ := hB _ ht
  exact ⟨_, mem_range_self (f := f) ⟨V, hv⟩,
    fun _ hx ↦ he ⟨V, hv⟩ fun i hi ↦ hV (hst hx i hi)⟩

/-- For positive exponents the original space is a retract of the power. -/
theorem coverDegree_fin (X : Type u) [TopologicalSpace X] (hk : k ≠ .point) (n : ℕ) :
    coverDegree k (Fin (n + 1) → X) = coverDegree k X :=
  le_antisymm (coverDegree_fin_le X hk _)
    (coverDegree_le_of_section (continuous_apply (0 : Fin (n + 1)))
      (g := fun x _ ↦ x) (continuous_pi fun _ ↦ continuous_id) fun _ ↦ rfl)

/-- The ω-Lindelöf degree is invariant under positive finite powers. -/
theorem omegaLindelofDegree_fin (X : Type u) [TopologicalSpace X] (n : ℕ) :
    omegaLindelofDegree (Fin (n + 1) → X) = omegaLindelofDegree X :=
  coverDegree_fin X (k := .omega) (by intro h; cases h) n

/-- The k-Lindelöf degree is invariant under positive finite powers. -/
theorem kLindelofDegree_fin (X : Type u) [TopologicalSpace X] (n : ℕ) :
    kLindelofDegree (Fin (n + 1) → X) = kLindelofDegree X :=
  coverDegree_fin X (k := .compact) (by intro h; cases h) n

end TopologyByExample.Cardinals
