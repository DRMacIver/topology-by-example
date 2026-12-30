/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrefixLayers.Codes
public import TopologyByExample.Theorems.PrefixLayers.Regions
public import TopologyByExample.Theorems.PrefixLayers.Covers
public import TopologyByExample.Theorems.Separation

/-!
# Binary diagrams with point-countable regions from ordered compacta

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

open Cardinal WeakPPoints MrowkaQSetConstruction

/-- Label the sequence by all branches in a set of size ℵ₁. -/
def label : Stage ≃ ↥cantorQ :=
  Classical.choice (Cardinal.eq.mp ((mk_index ℵ₁).trans cantorQ_card.symm))

/-- The branch labels do not depend on the ordered space or on the
axioms subsequently used to separate closed sets. -/
def labelled (V : Stage → Set K) (hv : ∀ i, IsClopen (V i)) (hm : ∀ i, (V i).Nonempty) :
    Diagram Stage K where
  region := V
  clopen := hv
  meets := hm
  key i := branchPrefix (label i).val
  length _ := branchPrefix_length _
  split i j h := by
    obtain ⟨k, hk⟩ := Function.ne_iff.mp
      (show (label i).val ≠ (label j).val from fun he ↦ h (label.injective (Subtype.ext he)))
    exact ⟨k + 1, fun n hn he ↦ hk ((branchPrefix_eq_iff _ _ _ _).mp he |>.2 k hn)⟩

theorem labelled_coding (V : Stage → Set K) (hv : ∀ i, IsClopen (V i))
    (hm : ∀ i, (V i).Nonempty) (hn : NormalSpace (MrowkaQSet cantorQ)) :
    (labelled V hv hm).Coding := by
  intro A
  obtain ⟨P, hp⟩ := prefix_codes (label '' A)
  refine ⟨P, fun i ↦ (hp (label i)).mono fun n h ↦ ?_⟩
  exact h.trans (label.injective.mem_set_image)

theorem line_diagram [ZeroDimensionalSpace K] [CompactSpace K] [PerfectlyNormalSpace K]
    (hl : ∃ o : LinearOrder K, @OrderTopology K _ o.toPreorder)
    (h : ¬SeparableSpace K) :
    ∃ d : Diagram Stage K, d.PointCountable ∧
      (NormalSpace (MrowkaQSet cantorQ) → d.Coding) := by
  obtain ⟨o, ho⟩ := hl
  have : HereditarilyLindelofSpace K :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  obtain ⟨V, hv, hm, hp⟩ := regions h
  exact ⟨labelled V hv hm, hp, fun hn ↦ labelled_coding V hv hm hn⟩

end

end TopologyByExample.PrefixLayers
