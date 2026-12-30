/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SuccessorTails.Compact
public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Intersections and tightness of the successor-tail topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OmegaOneEventualSuccessors

noncomputable section

/-- The tail of the isolated successor points of the order topology. -/
def tail (γ : OmegaOne) := {x : Space | γ < toO x ∧ IsSuccPt (toO x)}

theorem open_tail (γ : OmegaOne) : IsOpen (tail γ) :=
  ⟨isOpen_Ioi.inter isOpenSucc, fun _ ↦ ⟨γ, fun _ he hs ↦ ⟨he, hs⟩⟩⟩

theorem tail_nonempty (γ : OmegaOne) : (tail γ).Nonempty :=
  ⟨ofO (Order.succ γ), Order.lt_succ γ, _, rfl⟩

theorem contains_tail {V : Set Space} (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ γ, tail γ ⊆ V := by
  obtain ⟨γ, hγ⟩ := (isOpenIff.mp hv).2 hne
  exact ⟨γ, fun x hx ↦ hγ (toO x) hx.1 hx.2⟩

theorem hyperconnected : PreirreducibleSpace Space := by
  refine ⟨fun U V hu hv ht hs ↦ ?_⟩
  obtain ⟨α, hα⟩ := contains_tail hu (ht.mono inter_subset_right)
  obtain ⟨β, hβ⟩ := contains_tail hv (hs.mono inter_subset_right)
  obtain ⟨x, hx⟩ := tail_nonempty (max α β)
  exact ⟨x, trivial, hα ⟨(max_lt_iff.mp hx.1).1, hx.2⟩, hβ ⟨(max_lt_iff.mp hx.1).2, hx.2⟩⟩

/-- One countable ordinal bounds all the individual exceptions. -/
theorem almost_p : AlmostPSpace Space := by
  intro A hg hn
  obtain ⟨V, hv, rfl⟩ := hg.eq_iInter_nat
  choose γ hγ using fun n ↦ contains_tail (hv n) (hn.mono (iInter_subset _ n))
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range γ)
  refine (tail_nonempty β).mono (interior_maximal ?_ (open_tail _))
  exact fun x hx ↦ mem_iInter.mpr fun n ↦
    hγ n ⟨(hβ (mem_range_self n)).trans_lt hx.1, hx.2⟩

theorem nowhere : NowhereLocallyCompactSpace Space := by
  refine ⟨fun K hk ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  obtain ⟨α, hα⟩ := bounded hk
  obtain ⟨β, hβ⟩ := contains_tail isOpen_interior (show (interior K).Nonempty from ⟨x, hx⟩)
  obtain ⟨y, hy⟩ := tail_nonempty (max α β)
  obtain ⟨ha, hb⟩ := max_lt_iff.mp hy.1
  exact ha.not_ge (hα _ (interior_subset (hβ ⟨hb, hy.2⟩)))

/-- Zero sees all the successors but no countable set of them. -/
theorem not_tight : ¬CountablyTightSpace Space := by
  intro h
  have he : ofO ⊥ ∈ closure (tail ⊥) := by
    refine mem_closure_iff.mpr fun W hw hx ↦ ?_
    obtain ⟨γ, hγ⟩ := contains_tail hw ⟨_, hx⟩
    obtain ⟨y, hy⟩ := tail_nonempty γ
    exact ⟨y, hγ hy, bot_le.trans_lt hy.1, hy.2⟩
  obtain ⟨D, hd, hc, hx⟩ := CountablyTightSpace.out _ _ he
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hc.image toO)
  have ho : IsOpen (toO ⁻¹' (Iic ⊥ ∪ Ioi α)) := goodUnionIoi (OmegaOne.isOpen_Iic _) _
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hx _ ho (Or.inl (mem_Iic.mpr le_rfl))
  exact hz.elim (hd hz').1.not_ge (not_lt.mpr (hα (mem_image_of_mem _ hz')))

end

end TopologyByExample.OmegaOneEventualSuccessors
