/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.KorovinOrbits

/-!
# Feebly compact quasi-regular spaces are Baire

A space is quasi-regular if every nonempty open set contains the closure of a nonempty open set.
Given dense open sets `D n` and a nonempty open set `U`, choose nonempty open sets `V n`, decreasing
and with `closure (V (n + 1)) ⊆ V n ∩ D n`, starting in `U`. In a feebly compact space some point
has only neighbourhoods that meet infinitely many `V n`. It lies in the closure of every `V n`,
hence in `U` and in every `D n`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.FeeblyCompactBaire

variable {X : Type*} [TopologicalSpace X]

/-- A space is *quasi-regular* if every nonempty open set contains the closure of a nonempty open
set. -/
def QuasiRegular (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : Set X, IsOpen U → U.Nonempty → ∃ V, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ U

/-- Regular spaces are quasi-regular. -/
theorem quasiRegular_of_regularSpace [RegularSpace X] : QuasiRegular X := by
  rintro U hU ⟨x, hx⟩
  obtain ⟨C, hC, hCc, hCU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
  exact ⟨interior C, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hC⟩,
    (closure_minimal interior_subset hCc).trans hCU⟩

/-- A feebly compact quasi-regular space is a Baire space. -/
theorem baireSpace (h : KorovinOrbits.FeeblyCompact X) (hq : QuasiRegular X) : BaireSpace X := by
  refine ⟨fun D hDo hDd ↦ dense_iff_inter_open.mpr fun U hU hUn ↦ ?_⟩
  have hs (n : ℕ) (A : {A : Set X // IsOpen A ∧ A.Nonempty}) :
      ∃ B : {B : Set X // IsOpen B ∧ B.Nonempty}, closure B.val ⊆ A.val ∩ D n := by
    obtain ⟨V, hV, hVn, hVA⟩ := hq _ (A.property.1.inter (hDo n))
      ((hDd n).inter_open_nonempty _ A.property.1 A.property.2)
    exact ⟨⟨V, hV, hVn⟩, hVA⟩
  choose g hg using hs
  let V' : ℕ → {A : Set X // IsOpen A ∧ A.Nonempty} := fun n ↦ Nat.rec ⟨U, hU, hUn⟩ g n
  let V : ℕ → Set X := fun n ↦ (V' n).val
  have hV (n : ℕ) : closure (V (n + 1)) ⊆ V n ∩ D n := hg n (V' n)
  have hanti : Antitone V := antitone_nat_of_succ_le fun n ↦
    subset_closure.trans ((hV n).trans inter_subset_left)
  obtain ⟨x, hx⟩ := h V (fun n ↦ (V' n).property.1) fun n ↦ (V' n).property.2
  have hcl (n : ℕ) : x ∈ closure (V n) := by
    refine mem_closure_iff_nhds.mpr fun W hW ↦ ?_
    obtain ⟨k, hk, y, hyW, hyV⟩ := frequently_atTop.mp (hx W hW) n
    exact ⟨y, hyW, hanti hk hyV⟩
  exact ⟨x, (hV 0 (hcl 1)).1, mem_iInter.mpr fun n ↦ (hV n (hcl (n + 1))).2⟩

end TopologyByExample.OpenProblems.Solutions.FeeblyCompactBaire
