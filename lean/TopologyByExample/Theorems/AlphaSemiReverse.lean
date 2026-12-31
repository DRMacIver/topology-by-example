/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.RadialMore

/-!
# Symmetric balls from weak bases on σ-closed-discrete spaces

Use the closed discrete layers to eliminate incoming incidences
at each point after a finite stage, then symmetrize the sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Develop

variable {X : Type*} [TopologicalSpace X]

/-- Weak first countability gives symmetrizability when countably
many closed discrete layers cover the space. -/
theorem symm_of_closed_layers [RadialMore.Weak X] [SigmaClosedDiscreteSpace X] :
    Symmetrizable X := by
  obtain ⟨D, hd, hc⟩ := SigmaClosedDiscreteSpace.out (X := X)
  obtain ⟨B, hr, hm, ho⟩ := RadialMore.Weak.out (X := X)
  let F (x : X) (n : ℕ) := ⋃ i ∈ Iic n, D i \ {x}
  have hf (x n) : IsClosed (F x n) :=
    (finite_Iic n).isClosed_biUnion fun i _ ↦
      isClosed_of_subset_discrete_closed sdiff_subset (hc i).2 (hc i).1
  have hmiss (x n) : x ∉ F x n := by
    rintro h
    obtain ⟨_, _, -, hne⟩ := mem_iUnion₂.mp h
    exact hne rfl
  let P (x : X) (n : ℕ) := B x n \ F x n
  have hp (x : X) : Antitone (P x) :=
    fun _ _ h ↦ sdiff_subset_sdiff (hm x h) (iUnion₂_mono' fun i hi ↦
      ⟨i, show i ∈ Iic _ from le_trans hi h, Subset.rfl⟩)
  have stage (x : X) : ∃ j, ∀ n ≥ j, ∀ y, x ∈ P y n → y = x := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hd.symm ▸ mem_univ x : x ∈ ⋃ n, D n)
    exact ⟨j, fun _ hn _ h ↦ by_contra fun e ↦
      h.2 (mem_iUnion₂.mpr ⟨j, hn, hj, fun hxy ↦ e (Eq.symm hxy)⟩)⟩
  let C (n : ℕ) (x : X) := {y | y ∈ P x n ∨ x ∈ P y n}
  have early (U : Set X) (hu : IsOpen U) (x : X) (hx : x ∈ U) : ∃ n, C n x ⊆ U := by
    obtain ⟨i, hi⟩ := (ho U).mp hu x hx
    obtain ⟨j, hj⟩ := stage x
    refine ⟨max i j, fun y hy ↦ ?_⟩
    rcases hy with h | h
    · exact hi (hm x (le_max_left _ _) h.1)
    exact (hj _ (le_max_right _ _) y h).symm ▸ hx
  refine ⟨C, fun n x ↦ Or.inl ⟨hr x n, hmiss x n⟩, fun _ _ _ h ↦ Or.symm h,
    fun x _ _ h _ hy ↦ Or.imp (fun he ↦ hp x h he) (fun he ↦ hp _ h he) hy,
    ?_, fun U ↦ ⟨early U, ?_⟩⟩
  · have : T1Space X := SigmaClosedDiscreteSpace.t1
    intro x y he
    by_contra hne
    obtain ⟨n, hn⟩ := early _ isClosed_singleton.isOpen_compl x hne
    exact hn (he n) rfl
  intro h
  apply (ho U).mpr
  intro x hx
  obtain ⟨n, hn⟩ := h x hx
  obtain ⟨k, hk⟩ := (ho _).mp (hf x n).isOpen_compl x (hmiss x n)
  exact ⟨max n k, fun y hy ↦ hn (Or.inl
    ⟨hm x (le_max_left _ _) hy, hk (hm x (le_max_right _ _) hy)⟩)⟩

end TopologyByExample.Develop
