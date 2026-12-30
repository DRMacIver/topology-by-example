/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Action

/-!
# Realizing finitely many shifted blocks simultaneously

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open RigidTraces

variable {G I J : Type} [Group G] {L : J → I → G}

/-- Each coordinate eventually avoids every fixed label. Distinct
coordinates eventually avoid every fixed relative displacement. -/
structure Escapes (L : J → I → G) : Prop where
  /-- Finite fibres in each coordinate. -/
  single : ∀ i g h, ∀ᶠ j in cofinite, g * L j i ≠ h
  /-- Finite fibres for pairwise relative displacements. -/
  pair : ∀ i k, i ≠ k → ∀ g h, ∀ᶠ j in cofinite, g * L j i ≠ h * L j k

/-- A finite list of scalar coordinates suffices to stay in a product
neighbourhood of a tuple of branches. -/
theorem finite_block {W : Set (I → Branch)} (ho : IsOpen W) {y : I → Branch} (hy : y ∈ W) :
    ∃ S : Finset (I × ℕ), ∀ z : I → Branch, (∀ p : S, z p.val.1 p.val.2 = y p.val.1 p.val.2) →
      z ∈ W := by
  classical
  obtain ⟨T, V, hv, hs⟩ := isOpen_pi_iff.mp ho y hy
  have block (i : I) : ∃ n, i ∈ T → cyl (y i) n ⊆ V i := by
    by_cases h : i ∈ T
    · obtain ⟨n, hn⟩ := cyl_basis ((hv i h).1.mem_nhds (hv i h).2)
      exact ⟨n, fun _ ↦ hn⟩
    exact ⟨0, fun hi ↦ (h hi).elim⟩
  choose n hn using block
  let S := T ×ˢ Finset.range (T.sup n)
  refine ⟨S, fun z hz ↦ hs fun i hi ↦ hn i hi (PiNat.mem_cylinder_iff.mpr fun k hk ↦ ?_)⟩
  have hm : (i, k) ∈ S := Finset.mem_product.mpr
    ⟨hi, Finset.mem_range.mpr (hk.trans_le (Finset.le_sup hi))⟩
  exact hz ⟨_, hm⟩

variable (e : G ≃ ℕ)

/-- The coordinate sampled by one entry of a shifted block. -/
def sample (L : J → I → G) (j : J) (p : I × ℕ) := e (e.symm p.2 * L j p.1)

theorem Escapes.separate (h : Escapes L) {p q : I × ℕ} (hn : p ≠ q) :
    ∀ᶠ j in cofinite, sample e L j p ≠ sample e L j q := by
  by_cases he : p.1 = q.1
  · refine Eventually.of_forall fun j hj ↦ hn (Prod.ext he ?_)
    have hx := e.injective hj
    rw [he] at hx
    exact e.symm.injective (mul_right_cancel hx)
  exact (h.pair _ _ he (e.symm p.2) (e.symm q.2)).mono fun _ hx ↦ e.injective.ne hx

/-- Avoid collisions both within the translated block and with an
initial segment that has already been prescribed. -/
theorem Escapes.clear (h : Escapes L) (S : Finset (I × ℕ)) (m : ℕ) :
    ∀ᶠ j in cofinite, Injective (fun p : S ↦ sample e L j p) ∧
      ∀ p : S, m ≤ sample e L j p := by
  have hi : ∀ᶠ j in cofinite, ∀ p q : S, sample e L j p = sample e L j q → p = q := by
    refine eventually_all.mpr fun p ↦ eventually_all.mpr fun q ↦ ?_
    by_cases hp : p = q
    · exact Eventually.of_forall fun _ _ ↦ hp
    exact (h.separate e (Subtype.val_injective.ne hp)).mono fun _ hx he ↦ (hx he).elim
  refine hi.and (eventually_all.mpr fun p ↦ ?_)
  have hh : ∀ᶠ j in cofinite, ∀ k : Fin m, sample e L j p ≠ k.val := by
    refine eventually_all.mpr fun k ↦ ?_
    exact (h.single p.val.1 (e.symm p.val.2) (e.symm k.val)).mono fun _ hx he ↦
      hx (e.injective (he.trans (e.apply_symm_apply _).symm))
  exact hh.mono fun _ hx ↦ le_of_not_gt fun he ↦ hx ⟨_, he⟩ rfl

/-- A simultaneous version of the shift mixing calculation. -/
theorem Escapes.mixing (h : Escapes L) {U : Set Branch} {W : Set (I → Branch)}
    (ho : IsOpen U) (hn : U.Nonempty) (hw : IsOpen W) (hm : W.Nonempty) :
    ∀ᶠ j in cofinite, ∃ z ∈ U, (fun i ↦ shift e (L j i) z) ∈ W := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, hy⟩ := hm
  obtain ⟨m, hu⟩ := cyl_basis (ho.mem_nhds hx)
  obtain ⟨S, hs⟩ := finite_block hw hy
  refine (h.clear e S m).mono fun j ⟨hi, hc⟩ ↦ ?_
  let f (p : S) := sample e L j p
  let v (p : S) := y p.val.1 p.val.2
  refine ⟨extend f v x, hu (PiNat.mem_cylinder_iff.mpr fun k hk ↦ ?_),
    hs _ fun p ↦ hi.extend_apply v x p⟩
  apply extend_apply'
  rintro ⟨p, rfl⟩
  exact hk.not_ge (hc p)

end TopologyByExample.ShiftOrbit
