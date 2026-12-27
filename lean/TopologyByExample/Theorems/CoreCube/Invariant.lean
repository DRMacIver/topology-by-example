/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Sites

/-!
# Separating the two attached spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

open CoreBase

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]


/-- Geometric requirements on the attachment points for recovering the base. -/
structure Marking (A : Design) (S T : Type) [TopologicalSpace S] [TopologicalSpace T] :
    Prop extends ChainData A S T where
  /-- The first site does not specialize to the second. -/
  not_pq : ¬(A.p.val ⤳ A.q.val)
  /-- The second site does not specialize to the first. -/
  not_qp : ¬(A.q.val ⤳ A.p.val)
  /-- Points above the first site also carry rows. -/
  above_p : ∀ x, A.p.val ⤳ x → x ∈ A.D
  /-- Points above the second site also carry rows. -/
  above_q : ∀ x, A.q.val ⤳ x → x ∈ A.D
  /-- The marks determine every homeomorphism of the base. -/
  rigid : ∀ f : A.B ≃ₜ A.B, (∀ x ∈ A.D, f x = x) → f = Homeomorph.refl _

variable [T0Space A.B] (M : Marking A S T) (e : Space A S T ≃ₜ Space A S T)

include M

theorem maps_left (s : S) : e (left s) ∈ range left := by
  have hp : e (base A.p.val) ⤳ e (left s) :=
    (foot_specializes (left s)).map e.continuous
  rw [site_fixed M.toChainData e] at hp
  cases he : e (left s) with
  | left y => exact mem_range_self y
  | row r i => cases (row_preimage M.toChainData e _ _ _).mp he
  | right t =>
    rw [he] at hp
    exact (M.not_pq (base_specializes.mp hp)).elim
  | base b =>
    rw [he] at hp
    have hb := M.above_p b (base_specializes.mp hp)
    cases (site_preimage M.toChainData e _ ⟨b, hb⟩).mp he

theorem maps_right (t : T) : e (right t) ∈ range right := by
  have hq : e (base A.q.val) ⤳ e (right t) :=
    (foot_specializes (right t)).map e.continuous
  rw [site_fixed M.toChainData e] at hq
  cases he : e (right t) with
  | right y => exact mem_range_self y
  | row r i => cases (row_preimage M.toChainData e _ _ _).mp he
  | left s =>
    rw [he] at hq
    exact (M.not_qp (base_specializes.mp hq)).elim
  | base b =>
    rw [he] at hq
    have hb := M.above_q b (base_specializes.mp hq)
    cases (site_preimage M.toChainData e _ ⟨b, hb⟩).mp he

theorem maps_base (b : A.B) : e (base b) ∈ range base := by
  cases he : e (base b) with
  | base y => exact mem_range_self y
  | row r i => cases (row_preimage M.toChainData e _ _ _).mp he
  | left s =>
    obtain ⟨_, h⟩ := maps_left M e.symm s
    rw [← he, e.symm_apply_apply] at h
    cases h
  | right t =>
    obtain ⟨_, h⟩ := maps_right M e.symm t
    rw [← he, e.symm_apply_apply] at h
    cases h

end Space

end TopologyByExample.CoreCube
