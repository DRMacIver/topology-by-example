/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsCompact
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.StandardCompact

/-!
# Large discrete sets and the weight of each band

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

open Cardinal Cardinals

namespace Point

variable {D : Type} {k n : ℕ}

/-- The top level is discrete and open. -/
theorem top_open (x : Point D k n) (hx : x.val.card = n) :
    IsOpen ({x} : Set (Point D k n)) := by
  have he := isolate (mem_univ x) (fun y _ ↦ y.upper.trans_eq hx.symm)
  rw [univ_inter] at he
  exact he ▸ (clopen x.val).isOpen

variable [Infinite D]

/-- Fix all but one member of a set at the top level. Varying the
remaining coordinate gives as many isolated points as coordinates. -/
theorem isolated (h : k ≤ n) (hp : 0 < n) :
    ∃ f : D ↪ Point D k n, ∀ i, IsOpen ({f i} : Set (Point D k n)) := by
  classical
  obtain ⟨s, _, hs⟩ := (infinite_univ (α := D)).exists_subset_card_eq (n - 1)
  obtain ⟨e⟩ := Cardinal.eq.mp (mk_compl_finset_of_infinite s).symm
  have he (i : D) : (insert (e i).val s).card = n := by
    rw [Finset.card_insert_of_notMem (show (e i).val ∉ s from (e i).property),
      hs, Nat.sub_add_cancel hp]
  let f (i : D) : Point D k n := ⟨insert (e i).val s, h.trans_eq (he i).symm, (he i).le⟩
  have hi : Injective f := by
    intro i j hij
    have ht : insert (e i).val s = insert (e j).val s := congrArg val hij
    have hv : (e i).val ∈ insert (e j).val s := ht ▸ Finset.mem_insert_self _ _
    exact e.injective (Subtype.ext ((Finset.mem_insert.mp hv).resolve_right (e i).property))
  exact ⟨⟨f, hi⟩, fun i ↦ top_open (f i) (he i)⟩

/-- Size, density and weight all equal the number of coordinates. -/
theorem sizes (h : k ≤ n) (hp : 0 < n) :
    #(Point D k n) = #D ∧ density (Point D k n) = #D ∧ weight (Point D k n) = #D := by
  obtain ⟨f, hf⟩ := isolated (D := D) h hp
  have hm := aleph0_le_mk D
  have hw : weight (Point D k n) ≤ #D :=
    (Standard.weight_le_of_embedding embedding).trans (Standard.weight_power_le le_rfl
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le hm))
  have hd : #D ≤ density (Point D k n) := by
    obtain ⟨S, hs, he⟩ := exists_dense_mk_le_density (Point D k n)
    have hmem (i : D) : f i ∈ S := by
      obtain ⟨_, rfl, ht⟩ := hs.inter_open_nonempty _ (hf i) (singleton_nonempty _)
      exact ht
    exact (mk_le_of_injective (show Injective (fun i ↦ (⟨f i, hmem i⟩ : S))
      from fun i j hij ↦ f.injective (congrArg Subtype.val hij))).trans he
  have hl : #(Point D k n) ≤ #(Finset D) :=
    mk_le_of_injective (show Injective val from fun _ _ he ↦ Point.ext he)
  exact ⟨le_antisymm (hl.trans_eq (mk_finset_of_infinite D)) (mk_le_of_injective f.injective),
    le_antisymm ((density_le_weight _).trans hw) hd,
    le_antisymm hw (hd.trans (density_le_weight _))⟩

end Point

end TopologyByExample.FiniteLevels
