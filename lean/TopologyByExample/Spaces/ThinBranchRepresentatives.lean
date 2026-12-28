/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchConvergence
public import TopologyByExample.Spaces.ThinBranchTightness
public import TopologyByExample.Spaces.ThinBranchSelection

/-!
# Controlling the finite traces of incompatible tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I J : Type} {κ : Cardinal.{0}}

/-- Two different indices have contradictory requirements on a common node. -/
def Conflict (x : J → Set (Node I)) (L : J → Set I) : Prop :=
  ∀ i j, Agree (x i) (x j) (over (L i ∩ L j)) → i = j

theorem pick_small (x : J → Set (Node I)) (S : Set I) :
    ∃ E : Set J, (S.Countable → E.Countable) ∧
      ∀ i, (x i ∩ over S).Finite → ∃ j ∈ E, Agree (x i) (x j) (over S) := by
  let T := {s : Set (Node I) | s.Finite ∧ ∃ i, x i ∩ over S = s}
  choose g hg using fun s : T ↦ s.property.2
  refine ⟨range g, fun hs ↦ ?_, fun i hi ↦ ?_⟩
  · have ht : T.Countable := by
      apply (countable_ofPred_finite_subset (over_countable hs)).mono
      rintro _ ⟨hf, i, rfl⟩
      exact ⟨hf, inter_subset_right⟩
    have := ht.to_subtype
    exact countable_range _
  let s : T := ⟨_, hi, i, rfl⟩
  refine ⟨g s, mem_range_self _, fun t ht ↦ ?_⟩
  have he := Set.ext_iff.mp (hg s) t
  exact ⟨fun h ↦ (he.mpr ⟨h, ht⟩).1, fun h ↦ (he.mp ⟨h, ht⟩).1⟩

theorem Conflict.representatives {x : J → Set (Node I)} {L : J → Set I}
    (hd : Conflict x L) (hc : ∀ i, (L i).Countable) :
    ∃ f : Set I → Set I, (∀ S : Set I, S.Countable → (f S).Countable) ∧
      #{i | (x i ∩ over (⋃ a : OmegaOne, stage f a)).Finite} ≤ ℵ₁ := by
  choose E he hp using pick_small x
  let f (S : Set I) := ⋃ i ∈ E S, L i
  have hf (S : Set I) (h : S.Countable) : (f S).Countable :=
    (he _ h).biUnion fun i _ ↦ hc i
  let M := ⋃ a : OmegaOne, stage f a
  have hu : #(⋃ a : OmegaOne, E (before f a)) ≤ ℵ₁ := (mk_iUnion_le _).trans
    (mul_le_of_le aleph0_lt_aleph_one.le omega_card.le (ciSup_le' fun a ↦
      (he _ (earlier f hf a)).le_aleph0.trans aleph0_lt_aleph_one.le))
  refine ⟨f, hf, (mk_le_mk_of_subset ?_).trans hu⟩
  intro i hi
  have : Countable ↥(L i ∩ M) := ((hc i).mono inter_subset_left).to_subtype
  obtain ⟨a, ha⟩ := stage_capture (show L i ∩ M ⊆ M from inter_subset_right) bound_countable
  have hm : before f a ⊆ M := iUnion_subset fun s ↦ subset_iUnion _ s.val
  obtain ⟨j, hj, h⟩ := hp (before f a) i (hi.subset
    (inter_subset_inter_right _ (over_mono hm)))
  have hl : L j ⊆ M := by
    apply Subset.trans _ (subset_iUnion (stage f) a)
    rw [stage_eq]
    exact fun _ hv ↦ Or.inr (mem_biUnion hj hv)
  have heq := hd i j (h.mono (over_mono ((inter_subset_inter_right _ hl).trans ha)))
  exact mem_iUnion.mpr ⟨a, heq.symm ▸ hj⟩

end TopologyByExample.ThinBranch
