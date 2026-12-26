/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Patches

/-!
# Local π-bases and saturation

Two local cardinal invariants control encodings by antichains. One bounds the
size of a family of patches refining all regions, and the other records which
sizes of mutually disjoint regions occur.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X I : Type} [TopologicalSpace X] {U V : Set X} {D : Set (Set X)}

/-- A π-base of nonempty regular opens, tested on nonempty regular opens. -/
def HasPiBase (U : Set X) (D : Set (Set X)) : Prop :=
  (∀ W ∈ D, Region W ∧ W ⊆ U) ∧
  ∀ W, Region W → W ⊆ U → ∃ V ∈ D, V ⊆ W

/-- Local π-weight, using the regular open base. -/
def piSize (U : Set X) := sInf {κ | ∃ D, HasPiBase U D ∧ #D = κ}

theorem HasPiBase.bound (h : HasPiBase U D) : piSize U ≤ #D :=
  csInf_le (OrderBot.bddBelow _) ⟨D, h, rfl⟩

theorem pi_base (U : Set X) : ∃ D, HasPiBase U D ∧ #D = piSize U := by
  let R := {W | Region W ∧ W ⊆ U}
  have hr : HasPiBase U R := ⟨fun _ hw ↦ hw, fun w hw h ↦ ⟨w, ⟨hw, h⟩, subset_rfl⟩⟩
  exact csInf_mem (s := {κ | ∃ D, HasPiBase U D ∧ #D = κ}) ⟨#R, R, hr, rfl⟩

theorem piSize_mono (h : U ⊆ V) : piSize U ≤ piSize V := by
  obtain ⟨D, hd, he⟩ := pi_base V
  let D' := {W ∈ D | W ⊆ U}
  have hd' : HasPiBase U D' := by
    refine ⟨fun w hw ↦ ⟨(hd.1 w hw.1).1, hw.2⟩, fun W hw hs ↦ ?_⟩
    obtain ⟨A, ha, ht⟩ := hd.2 _ hw (hs.trans h)
    exact ⟨A, ⟨ha, ht.trans hs⟩, ht⟩
  exact hd'.bound.trans ((mk_le_mk_of_subset (show D' ⊆ D from fun _ hw ↦ hw.1)).trans_eq he)

theorem Packs.le_piSize (h : Packs U I) : #I ≤ piSize U := by
  obtain ⟨D, hd, he⟩ := pi_base U
  obtain ⟨P, hp, ht⟩ := h
  choose V hv hs using fun i ↦ hd.2 _ (hp i).1 (hp i).2
  refine (mk_le_of_injective (f := fun i ↦ (⟨V i, hv i⟩ : D)) ?_).trans_eq he
  intro i j hij
  by_contra hne
  obtain ⟨x, hx⟩ := (hd.1 _ (hv i)).1.2
  have he : V i = V j := congrArg Subtype.val hij
  exact disjoint_left.mp (ht hne) (hs i hx) (hs j (he ▸ hx))

theorem infinite_piSize [RegularSpace X] [T1Space X] (hu : IsOpen U) (h : U.Infinite) :
    ℵ₀ ≤ piSize U := by
  obtain ⟨P, hp, hd⟩ := infinite_patches (Y := univ) hu (by simpa using h)
  have ht : Packs U ℕ := ⟨P, fun i ↦ ⟨(hp i).1, (hp i).2.1⟩, hd⟩
  exact mk_nat.symm.trans_le ht.le_piSize

/-- The least size not attained by pairwise disjoint nonempty regular opens. -/
def saturation (U : Set X) := sInf {κ : Cardinal.{0} | ¬Packs U κ.ord.ToType}

theorem not_packs_saturation (U : Set X) : ¬Packs U (saturation U).ord.ToType := by
  have h : ¬Packs U (Order.succ #U).ord.ToType := by
    intro hp
    exact (Order.lt_succ #U).not_ge ((mk_ord_toType _).symm.trans_le hp.le_mk)
  exact csInf_mem (s := {κ : Cardinal.{0} | ¬Packs U κ.ord.ToType}) ⟨_, h⟩

theorem packs_iff : Packs U I ↔ #I < saturation U := by
  constructor
  · intro h
    exact lt_of_not_ge fun hl ↦ not_packs_saturation U (h.smaller
      ((mk_ord_toType _).trans_le hl))
  · intro h
    by_contra hn
    have ht : ¬Packs U (#I).ord.ToType := fun hp ↦ hn (hp.smaller (mk_ord_toType _).ge)
    exact h.not_ge (csInf_le (OrderBot.bddBelow _) ht)

theorem saturation_mono (h : U ⊆ V) : saturation U ≤ saturation V := by
  apply csInf_le (OrderBot.bddBelow _)
  exact fun hp ↦ not_packs_saturation V (hp.mono h)

end TopologyByExample.NoetherianBase
