/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrefixLayers.Envelope
public import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta

/-!
# Obtaining simultaneous bounds and binary codes from the small cardinal hypotheses

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

open Cardinal CardinalCharacteristics MrowkaQSetConstruction

theorem dominated_of_small (h : #I < boundingNumber) : Dominated I := by
  intro a
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (F := range a) (mk_range_le.trans_lt h)
  exact ⟨g, fun i ↦ hg _ (mem_range_self i)⟩

theorem dominated_of_ma (hma : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnch : Cardinal.continuum.{0} ≠ ℵ₁) (hi : #I ≤ ℵ₁) : Dominated I := by
  apply dominated_of_small
  rw [boundingNumber_eq_continuum_of_p_eq_c
    (SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred hma)]
  exact hi.trans_lt (lt_of_le_of_ne aleph_one_le_continuum hnch.symm)

open MrowkaQSet

variable {Q : Set (ℕ → Bool)}

/-- A partition of branches in a normal tree space can be read off
eventually on the countable set of nodes. -/
theorem prefix_codes [NormalSpace (MrowkaQSet Q)] (A : Set Q) :
    ∃ P : Set (List Bool), ∀ i : Q, ∀ᶠ n in atTop, branchPrefix i.val n ∈ P ↔ i ∈ A := by
  have hc (B : Set Q) : IsClosed (tip '' B) := by
    refine isOpen_compl_iff.mp (isOpen_iff_forall_tip.mpr fun q hq ↦ ⟨0, ?_⟩)
    rintro _ hx ⟨r, hr, rfl⟩
    exact hq ⟨r, hr, congrArg tip ((mem_basicNbhd_tip_iff q r 0).mp hx)⟩
  have hd : Disjoint (tip '' A) (tip '' Aᶜ) := by
    rw [disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, h⟩
    exact hy (tip.inj h ▸ hx)
  obtain ⟨U, V, hu, hv, ha, hb, hd'⟩ := normal_separation (hc A) (hc Aᶜ) hd
  refine ⟨{s | node s ∈ U}, fun i ↦ ?_⟩
  by_cases hi : i ∈ A
  · obtain ⟨k, hk⟩ := isOpen_iff_forall_tip.mp hu i (ha (mem_image_of_mem _ hi))
    filter_upwards [eventually_ge_atTop k] with n hn
    exact iff_of_true (hk ((mem_basicNbhd_node_iff i k _).mpr ⟨n, hn, rfl⟩)) hi
  obtain ⟨k, hk⟩ := isOpen_iff_forall_tip.mp hv i (hb (mem_image_of_mem _ hi))
  filter_upwards [eventually_ge_atTop k] with n hn
  exact iff_of_false (disjoint_left.mp hd'.symm
    (hk ((mem_basicNbhd_node_iff i k _).mpr ⟨n, hn, rfl⟩))) hi

end

end TopologyByExample.PrefixLayers
