/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaSelection
public import TopologyByExample.Theorems.TinyBundle005

/-!
# Selections from ω-covers and the corresponding properties of finite powers

Uniform products transfer finite ω-selections to every finite power. In the opposite
direction split the sequence into infinitely many blocks, one for each power.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SelectionPrinciples

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- Finite ω-to-ω selection implies Menger selection on every space. -/
theorem SFinite.menger_of_omega (h : SFinite (omegaCovers X) (omegaCovers X)) : Menger X := by
  classical
  apply menger_of_uFinite_open_open
  intro U hu hn
  let V (n) := {W : Set X | ∃ F : Finset (Set X), (F : Set (Set X)) ⊆ U n ∧
    ⋃₀ (F : Set (Set X)) = W}
  have hv (n) : V n ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ ?_
    · rintro _ ⟨F, hf, rfl⟩
      exact isOpen_sUnion_selection (hu n) hf
    · rintro ⟨F, hf, hF⟩
      exact hn n F hf hF
    · intro A
      choose f hf hc using (hu n).covers
      refine ⟨_, ⟨A.image f, ?_, rfl⟩, fun x hx ↦ ?_⟩
      · intro W hW
        obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hW
        exact hf x
      · exact ⟨f x, Finset.mem_image_of_mem _ hx, hc x⟩
  obtain ⟨D, hd, hc⟩ := h V hv
  choose F hf he using fun n (W : D n) ↦ hd n W.property
  let A (n) := (D n).attach.biUnion (F n)
  have ha (n) : (A n : Set (Set X)) ⊆ U n := by
    intro W hW
    obtain ⟨v, _, hv'⟩ := Finset.mem_biUnion.mp hW
    exact hf n v hv'
  refine ⟨A, ha, ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩⟩
  · intro x
    obtain ⟨W, hw, hx⟩ := hc.1.covers x
    obtain ⟨n, hn'⟩ := mem_iUnion.mp hw
    let w : D n := ⟨W, hn'⟩
    have hx' : x ∈ ⋃₀ (F n w : Set (Set X)) := by rw [he]; exact hx
    obtain ⟨Y, hy, hxY⟩ := hx'
    exact ⟨_, mem_range_self n,
      Y, Finset.mem_biUnion.mpr ⟨w, Finset.mem_attach _ w, hy⟩, hxY⟩
  · rintro ⟨n, h'⟩
    exact hn n (A n) (ha n) h'
  · rintro _ ⟨n, rfl⟩
    exact isOpen_sUnion_selection (hu n) (ha n)

/-- Finite ω-to-ω selection is preserved by finite powers. -/
theorem SFinite.omega_finite_power [Finite ι]
    (h : SFinite (omegaCovers X) (omegaCovers X)) :
    SFinite (omegaCovers (ι → X)) (omegaCovers (ι → X)) := by
  classical
  let : Fintype ι := Fintype.ofFinite _
  intro U hu
  obtain ⟨D, hd, hc⟩ := h (fun n ↦ FinitePowerSelection.uniformFamily (U n))
    fun n ↦ FinitePowerSelection.uniformFamily_isOmega (hu n)
  choose W hw he using fun n (V : D n) ↦ (hd n V.property).2
  let A (n) := (D n).attach.image (W n)
  have ha (n) : (A n : Set (Set (ι → X))) ⊆ U n := by
    intro V hV
    obtain ⟨v, _, rfl⟩ := Finset.mem_image.mp hV
    exact hw n v
  refine ⟨A, ha, mem_omegaCovers_of_forall_finset_subset ?_ ?_ ?_⟩
  · intro V hV
    obtain ⟨n, hn⟩ := mem_iUnion.mp hV
    exact (hu n).1.isOpen V (ha n hn)
  · intro h'
    obtain ⟨n, hn⟩ := mem_iUnion.mp h'
    exact (hu n).1.not_univ (ha n hn)
  · intro F
    obtain ⟨V, hv, hsub⟩ := hc.2.finite_subset (F.biUnion fun f ↦ Finset.univ.image f)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    let v : D n := ⟨V, hn⟩
    refine ⟨W n v, mem_iUnion.mpr ⟨n, Finset.mem_image_of_mem _ (Finset.mem_attach _ v)⟩,
      fun f hf ↦ he n v fun i _ ↦ ?_⟩
    exact hsub (Finset.mem_biUnion.mpr ⟨f, hf, Finset.mem_image_of_mem _ (Finset.mem_univ i)⟩)

/-- Finite ω-to-ω selection makes every finite power Menger. -/
theorem SFinite.menger_finite_power [Finite ι]
    (h : SFinite (omegaCovers X) (omegaCovers X)) : Menger (ι → X) :=
  h.omega_finite_power.menger_of_omega

private def power (k : ℕ) (u : Set X) := univ.pi (fun _ : Fin (k + 1) ↦ u)

private theorem power_cover (k : ℕ) {U : Set (Set X)} (hu : U ∈ omegaCovers X) :
    power k '' U ∈ openCovers (Fin (k + 1) → X) := by
  classical
  refine ⟨⟨hu.1.nonempty.image _, ?_, ?_⟩, ?_⟩
  · intro x
    obtain ⟨u, hu', hx⟩ := hu.2.finite_subset (Finset.univ.image x)
    exact ⟨power k u, mem_image_of_mem _ hu', fun i _ ↦
      hx (Finset.mem_image_of_mem _ (Finset.mem_univ i))⟩
  · rintro ⟨u, hu', he⟩
    have he' : u = univ := eq_univ_of_forall fun x ↦
      (show (fun _ ↦ x) ∈ power k u from he ▸ mem_univ _) 0 (mem_univ _)
    exact hu.1.not_univ (he' ▸ hu')
  · rintro _ ⟨u, hu', rfl⟩
    exact isOpen_set_pi finite_univ fun _ _ ↦ hu.1.isOpen _ hu'

private theorem finite_selections_for_tuples (k : ℕ) (h : Menger (Fin (k + 1) → X))
    {U : ℕ → Set (Set X)} (hu : ∀ n, U n ∈ omegaCovers X) :
    ∃ F : ℕ → Finset (Set X), (∀ n, (F n : Set (Set X)) ⊆ U n) ∧
      ∀ x : Fin (k + 1) → X, ∃ n, ∃ u ∈ F n, ∀ i, x i ∈ u := by
  classical
  obtain ⟨D, hd, hc⟩ := h _ (fun n ↦ power_cover k (hu n))
  choose f hf he using fun n (W : D n) ↦ hd n W.property
  refine ⟨fun n ↦ (D n).attach.image (f n), ?_, fun x ↦ ?_⟩
  · intro n u hu'
    obtain ⟨v, _, rfl⟩ := Finset.mem_image.mp hu'
    exact hf n v
  · obtain ⟨W, hw, hx⟩ := hc.covers x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw
    let w : D n := ⟨W, hn⟩
    have hx' : x ∈ power k (f n w) := by rw [he]; exact hx
    exact ⟨n, _, Finset.mem_image_of_mem _ (Finset.mem_attach _ w), fun i ↦ hx' i (mem_univ _)⟩

/-- The finite ω-cover principle is equivalent to the Menger property of all finite powers. -/
theorem sFinite_omega_omega_iff_finite_powers :
    SFinite (omegaCovers X) (omegaCovers X) ↔ ∀ k : ℕ, Menger (Fin k → X) := by
  classical
  refine ⟨fun h _ ↦ h.menger_finite_power, fun h U hu ↦ ?_⟩
  choose F hf hc using fun k ↦ finite_selections_for_tuples k (h _) (fun n ↦ hu (Nat.pair k n))
  let A (m : ℕ) := F (Nat.unpair m).1 (Nat.unpair m).2
  have ha (m) : (A m : Set (Set X)) ⊆ U m := by
    simpa only [Nat.pair_unpair] using hf (Nat.unpair m).1 (Nat.unpair m).2
  refine ⟨A, ha, mem_omegaCovers_of_forall_finset_subset ?_ ?_ ?_⟩
  · intro V hV
    obtain ⟨n, hn⟩ := mem_iUnion.mp hV
    exact (hu n).1.isOpen V (ha n hn)
  · intro h'
    obtain ⟨n, hn⟩ := mem_iUnion.mp h'
    exact (hu n).1.not_univ (ha n hn)
  · intro D
    obtain ⟨x⟩ := (hu 0).1.toIsCover.nonempty_type
    let e := Fintype.equivFin D
    let p : Fin (Fintype.card D + 1) → X := Fin.cons x (fun i ↦ (e.symm i).val)
    obtain ⟨n, v, hv, hp⟩ := hc _ p
    refine ⟨v, mem_iUnion.mpr ⟨Nat.pair (Fintype.card D) n, ?_⟩, fun y hy ↦ ?_⟩
    · simpa only [A, Nat.unpair_pair, Finset.mem_coe] using hv
    · simpa only [p, Fin.cons_succ, Equiv.symm_apply_apply] using hp (e ⟨y, hy⟩).succ

private theorem single_for_tuples (k : ℕ) (h : Rothberger (Fin (k + 1) → X))
    {U : ℕ → Set (Set X)} (hu : ∀ n, U n ∈ omegaCovers X) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧
      ∀ x : Fin (k + 1) → X, ∃ n, ∀ i, x i ∈ f n := by
  obtain ⟨D, hd, hc⟩ := h _ (fun n ↦ power_cover k (hu n))
  choose f hf he using hd
  refine ⟨f, hf, fun x ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hx⟩ := hc.covers x
  have hx' : x ∈ power k (f n) := by rw [he]; exact hx
  exact ⟨n, fun i ↦ hx' i (mem_univ _)⟩

/-- Single ω-to-ω selection is equivalent to the Rothberger property in all finite powers. -/
theorem sOne_omega_omega_iff_finite_powers :
    SOne (omegaCovers X) (omegaCovers X) ↔ ∀ k : ℕ, Rothberger (Fin k → X) := by
  classical
  refine ⟨fun h _ ↦ rothberger_finite_power_of_sOne_omega_omega h, fun h U hu ↦ ?_⟩
  choose f hf hc using fun k ↦ single_for_tuples k (h _) (fun n ↦ hu (Nat.pair k n))
  let V (m : ℕ) := f m.unpair.1 m.unpair.2
  have hv (m) : V m ∈ U m := by
    simpa only [Nat.pair_unpair] using hf m.unpair.1 m.unpair.2
  refine ⟨V, hv, mem_omegaCovers_of_forall_finset_subset ?_ ?_ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (hu n).1.isOpen _ (hv n)
  · rintro ⟨n, hn⟩
    exact (hu n).1.not_univ (hn ▸ hv n)
  · intro D
    obtain ⟨x⟩ := (hu 0).1.toIsCover.nonempty_type
    let e := Fintype.equivFin D
    let p : Fin (Fintype.card D + 1) → X := Fin.cons x (fun i ↦ (e.symm i).val)
    obtain ⟨n, hp⟩ := hc _ p
    refine ⟨_, mem_range_self (Nat.pair (Fintype.card D) n), fun y hy ↦ ?_⟩
    simpa only [V, Nat.unpair_pair, p, Fin.cons_succ, Equiv.symm_apply_apply]
      using hp (e ⟨y, hy⟩).succ

end TopologyByExample.SelectionPrinciples
