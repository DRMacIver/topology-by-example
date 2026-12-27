/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Uniform
public import TopologyByExample.Theorems.PiBases
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Pointwise cutoffs defeat countable local π-bases

For each proposed basic open set choose an active site with code at least
its index. At any given site only finitely many demands must be met.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- Local uniformity yields a countable π-base. -/
theorem pi_weight [SecondCountableTopology A.B] (ha : A.uniform = true) :
    CountablePiWeight (Space A S T) :=
  ⟨basic A S T, ⟨fun _ ↦ basic_open, fun _ ↦ basic_inside ha⟩, countable_range _⟩

omit [TopologicalSpace S] [TopologicalSpace T] in
private theorem site_large {D : Set A.D} (h : D.Infinite) (i : ℕ) :
    ∃ d ∈ D, i ≤ A.code (d, 0) := by
  have hi : Injective (fun d : A.D ↦ A.code (d, 0)) :=
    fun _ _ he ↦ (Prod.mk.inj (A.code.injective he)).1
  obtain ⟨_, ⟨d, hd, rfl⟩, hn⟩ := (h.image hi.injOn).exists_notMem_finset (Finset.range i)
  exact ⟨d, hd, le_of_not_gt fun h' ↦ hn (Finset.mem_range.mpr h')⟩

theorem no_pi_character (ha : A.uniform = false)
    (h : ∃ U : Set A.B, IsOpen U ∧ U.Nonempty ∧ ∀ V : Set A.B, IsOpen V → V.Nonempty →
      V ⊆ U → {d : A.D | d.val ∈ V ∧ d ∈ A.active}.Infinite) :
    ¬CountablePiCharacter (Space A S T) := by
  classical
  intro hc
  obtain ⟨U, hu, ⟨b, hb⟩, hi⟩ := h
  obtain ⟨L, ⟨ho, hp⟩, hl⟩ := hc.out (base b)
  let M := {V ∈ L | V ⊆ foot ⁻¹' U}
  obtain ⟨V, hv, hs⟩ := hp _ (hu.preimage continuous_foot) hb
  obtain ⟨W, hw⟩ := (hl.mono (show M ⊆ L from fun _ h ↦ h.1)).exists_eq_range
    ⟨V, hv, hs⟩
  have hm (i : ℕ) : W i ∈ M := hw.symm ▸ mem_range_self i
  have bad (i : ℕ) : ∃ d : A.D, ∃ j : ℕ, i ≤ A.code (d, 0) ∧ row (d, j) none ∈ W i := by
    obtain ⟨hwi, x, hx⟩ := ho _ (hm i).1
    have hw' := open_iff.mp hwi
    obtain ⟨d, ⟨hd, hd'⟩, hi'⟩ := site_large (hi _ hw'.trace
      ⟨foot x, hw'.site x hx⟩ (fun _ h ↦ (hm i).2 h)) i
    obtain ⟨j, hj⟩ := has_tail hwi d hd' hd
    exact ⟨d, j, hi', hj j le_rfl none⟩
  choose d j hcode hrow using bad
  let f (a : A.D) := (Finset.range (A.code (a, 0) + 1)).sup j + 1
  have hf : Allowed A f := fun ht ↦ by simp [ha] at ht
  obtain ⟨Z, hz, hsub⟩ := hp _ (open_tube hu hf) (base_tube.mpr hb)
  have hz' : Z ∈ M := ⟨hz, fun x hx ↦ (hsub hx).1⟩
  obtain ⟨i, rfl⟩ := (show Z ∈ range W from hw ▸ hz')
  have he := (row_tube.mp (hsub (hrow i))).2.2
  exact Nat.not_succ_le_self _ (he.trans (Finset.le_sup (f := j)
    (Finset.mem_range.mpr (Nat.lt_succ_of_le (hcode i)))))

end Space

end TopologyByExample.CoreCube
