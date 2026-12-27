/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchExtent
public import TopologyByExample.Theorems.CountableSpread

/-!
# Spread of the family and a continuum-sized closed discrete set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP Cardinals

variable {I A : Type} [Uncountable I] {B : Set (ℕ → I)} {u : A → Space B}

theorem Separated.discrete (h : Separated u) : IsDiscrete (range u) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨a, rfl⟩
  refine ⟨_, (box_clopen (u a) (countable_support (u a))).isOpen,
    Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨mem_box, mem_range_self _⟩)⟩
  rintro _ ⟨hx, b, rfl⟩
  exact congrArg u (h.test a b hx).symm

theorem Separated.le (h : Separated u) : #A ≤ spread (Space B) := by
  have hb : BddAbove {κ : Cardinal | ∃ D : Set (Space B), DiscreteTopology D ∧ #D = κ} :=
    ⟨#(Space B), by rintro _ ⟨E, _, rfl⟩; exact mk_set_le _⟩
  exact (le_csSup hb ⟨_, isDiscrete_iff_discreteTopology.mp h.discrete,
    mk_range_eq _ h.inj⟩).trans (le_max_right _ _)

theorem spread_eq (B : Set (ℕ → I)) : spread (Space B) = max #I #B := by
  refine le_antisymm ?_ (max_le ((node_size I).symm.trans_le
    (atom_separated B).le) branch_separated.le)
  refine max_le ((aleph0_le_mk I).trans (le_max_left _ _)) (csSup_le ⟨0, ∅, inferInstance,
    by simp⟩ ?_)
  rintro _ ⟨D, _, rfl⟩
  exact (mk_set_le _).trans_eq (size B)

theorem not_spread : ¬CountableSpread (Space B) := by
  intro h
  have hc := CountableSpread.out _ (atom_separated B).discrete
  exact aleph0_lt_mk.not_ge ((node_size I).symm.trans_le
    ((mk_range_eq _ (atom_separated B).inj).symm.trans_le hc.le_aleph0))

theorem full_closed (h : B = Set.univ) :
    ∃ D : Set (Space B), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  subst B
  have hi : #Bool ≤ #I := mk_bool.trans_le ((show 2 ≤ ℵ₀ by simp).trans (aleph0_le_mk I))
  obtain ⟨e⟩ := (Cardinal.le_def Bool I).mp hi
  obtain ⟨D, hc, hd, he⟩ := closed_paths Set.univ (countable_range e)
  let f (u : ℕ → Bool) : confined Set.univ (range e) :=
    ⟨e ∘ u, mem_univ _, range_comp_subset_range _ _⟩
  have hf : Function.Injective f := fun _ _ h ↦
    funext fun i ↦ e.injective (congrFun (congrArg Subtype.val h) i)
  have hs := mk_le_of_injective hf
  rw [mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0] at hs
  exact ⟨D, hc, hd, hs.trans_eq he.symm⟩

end TopologyByExample.ThinBranch
