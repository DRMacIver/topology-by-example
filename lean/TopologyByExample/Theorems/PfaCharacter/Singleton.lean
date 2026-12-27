/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Pressing

/-!
# A singleton Gδ under PFA

Compactness puts a point in the closure of every tail. Countable tightness puts that
point in the closure of an initial segment. The neighbourhood at a suitable cut and
the corresponding closed future region make these conclusions incompatible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

open Order SetTheory
local notation "I₁" => OrdinalCombinatorics.OmegaOne

variable [CompactSpace X] [T2Space X] [CountablyTightSpace X]

private theorem incompatible_cuts (a : I₁ → Mark X) {S : Set I₁}
    (hs : IsCofinal S) (h : ∀ i ∈ S, ∀ j ∈ S, (a i).y.index < j →
      (a i).y.x ∈ (a j).y.U ∧ (a j).y.x ∈ (a i).y.future.val) : False := by
  let x (i : I₁) := (a i).y.x
  let T (i : I₁) := closure (x '' (S ∩ Ioi i))
  have hne (i : I₁) : (T i).Nonempty := by
    obtain ⟨j, hj⟩ := exists_gt i
    obtain ⟨k, hk, hjk⟩ := hs j
    exact ⟨x k, subset_closure ⟨k, ⟨hk, hj.trans_le hjk⟩, rfl⟩⟩
  have ht : Antitone T := fun _ _ he ↦
    closure_mono (image_mono (inter_subset_inter_right _ (Ioi_subset_Ioi he)))
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed T
    (fun i j ↦ ⟨max i j, ht (le_max_left _ _), ht (le_max_right _ _)⟩) hne
    (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
  have hm : z ∈ closure (x '' S) := closure_mono (image_mono inter_subset_left)
    (mem_iInter.mp hz (Classical.arbitrary _))
  obtain ⟨C, hc, hcnt, hzC⟩ := CountablyTightSpace.out _ z hm
  have he (w : C) : ∃ i ∈ S, x i = w.val := hc w.property
  choose i hi hx using he
  have : Countable C := hcnt.to_subtype
  obtain ⟨k, hk⟩ := exists_bound_of_countable (countable_range fun w ↦ (a (i w)).y.index)
  obtain ⟨j, hj, hkj⟩ := hs k
  have hU : C ⊆ (a j).y.U := by
    intro w hw
    rw [← show x (i ⟨w, hw⟩) = w from hx _]
    exact (h _ (hi _) j hj ((mem_Iio.mp (hk (mem_range_self _))).trans_le hkj)).1
  have hF : T (a j).y.index ⊆ (a j).y.future.val := by
    apply closure_minimal _ (a j).y.future.property.2.1
    rintro _ ⟨k, ⟨hks, hjk⟩, rfl⟩
    exact (h j hj k hks hjk).2
  exact disjoint_left.mp (a j).y.disjoint_U (closure_mono hU hzC) (hF (mem_iInter.mp hz _))

/-- PFA gives a singleton Gδ in every nonempty compact Hausdorff space of countable tightness. -/
theorem singleton_of_pfa [Nonempty X] (hp : PFA) : ∃ x : X, IsGδ ({x} : Set X) := by
  by_contra h
  have hn : NoSingleton X := fun x hx ↦ h ⟨x, hx⟩
  obtain ⟨p, a, ha, hc⟩ := directed_family hp hn
  obtain ⟨S, hs, hcut⟩ := pressing ha hc
  exact incompatible_cuts a hs hcut

end TopologyByExample.PfaCharacter
