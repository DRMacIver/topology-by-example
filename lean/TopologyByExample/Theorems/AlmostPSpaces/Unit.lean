/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.PiBases

/-!
# The unit of a multiplication on an almost P-space

A two-sided unit cannot be an accumulation point of a Lindelöf
subspace missing it. In the totally path disconnected case the
same constraint holds for the homotopy unit of an H-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.AlmostPSpace

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- A strict two-sided unit in a Hausdorff almost P-space belongs
to a Lindelöf subspace whenever it belongs to its closure. -/
theorem unit_mem (h : AlmostPSpace X) {e : X} {m : X × X → X} (hc : Continuous m)
    (hl : ∀ x, m (e, x) = x) (hr : ∀ x, m (x, e) = x)
    {A : Set X} (ha : IsLindelof A) (he : e ∈ closure A) : e ∈ A := by
  by_contra hn
  have aux (a : A) : ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ a.val ∈ U ∧ e ∈ V ∧
      ∀ x ∈ U, ∀ y ∈ V, m (x,y) ∉ V := by
    obtain ⟨L,R,ho,ho',hx,hy,hd⟩ := t2_separation
      (show a.val ≠ e from fun h' ↦ hn (h' ▸ a.property))
    obtain ⟨U,V,hu,hv,hu',hv',hs⟩ := isOpen_prod_iff.mp (ho.preimage hc) a.val e
      (show m (a.val,e) ∈ L from (hr _).symm ▸ hx)
    exact ⟨U,V ∩ R,hu,hv.inter ho',hu',⟨hv',hy⟩,fun x h₁ y h₂ h₃ ↦
      disjoint_left.mp hd (hs (show (x,y) ∈ U ×ˢ V from ⟨h₁,h₂.1⟩)) h₃.2⟩
  choose U V hu hv hx hy hs using aux
  obtain ⟨C,hc',hcov⟩ := ha.elim_countable_subcover U hu fun x h' ↦
    mem_iUnion.mpr ⟨⟨x,h'⟩,hx _⟩
  let W := ⋂ a ∈ C, V a
  have hg : IsGδ W := IsGδ.biInter_of_isOpen hc' fun a _ ↦ hv a
  obtain ⟨y,hy'⟩ := h W hg ⟨e,mem_iInter₂.mpr fun a _ ↦ hy a⟩
  have ho : IsOpen {x | m (x,y) ∈ interior W} :=
    isOpen_interior.preimage (hc.comp (continuous_id.prodMk continuous_const))
  obtain ⟨x,hm,hx'⟩ := mem_closure_iff.mp he _ ho
    (show m (e,y) ∈ interior W from (hl _).symm ▸ hy')
  obtain ⟨a,ha',h'⟩ := mem_iUnion₂.mp (hcov hx')
  exact hs a x h' y (mem_iInter₂.mp (interior_subset hy') a ha')
    (mem_iInter₂.mp (interior_subset hm) a ha')

variable [TotallyPathDisconnectedSpace X] [AdmitsHSpaceStructure X]

/-- A totally path disconnected Hausdorff almost P-space with an
H-space structure has a point omitted by the closure of every
Lindelöf subspace not containing it. -/
theorem exists_unit (h : AlmostPSpace X) :
    ∃ e : X, ∀ A : Set X, IsLindelof A → e ∈ closure A → e ∈ A := by
  obtain ⟨m⟩ := AdmitsHSpaceStructure.out (X := X)
  refine ⟨m.e,fun _ ↦ h.unit_mem m.hmul.continuous ?_ ?_⟩
  · exact fun x ↦ TotallyPathDisconnectedSpace.eq_of_joined _ _
      ⟨m.eHmul.toHomotopy.evalAt x⟩
  exact fun x ↦ TotallyPathDisconnectedSpace.eq_of_joined _ _
    ⟨m.hmulE.toHomotopy.evalAt x⟩

/-- With countable tightness the unit is isolated. -/
theorem isolated_of_tight_unit [CountablyTightSpace X] (h : AlmostPSpace X) :
    HasIsolatedPoint X := by
  obtain ⟨e,he⟩ := h.exists_unit
  refine ⟨e,isClosed_compl_iff.mp (isClosed_of_closure_subset fun x hx ↦ ?_)⟩
  rintro rfl
  obtain ⟨C,hc,hn,hm⟩ := CountablyTightSpace.out _ _ hx
  exact hc (he C hn.isLindelof hm) rfl

/-- Countable π-character suffices as well. -/
theorem isolated_of_pi_unit [CountablePiCharacter X] (h : AlmostPSpace X) :
    HasIsolatedPoint X := by
  obtain ⟨e,he⟩ := h.exists_unit
  refine ⟨e,?_⟩
  by_contra hn
  obtain ⟨B,⟨ho,hb⟩,hc⟩ := CountablePiCharacter.out e
  have aux (b : B) : ∃ x ∈ b.val, x ≠ e := by
    obtain ⟨hu,y,hy⟩ := ho b b.property
    by_contra! hm
    exact hn ((subset_antisymm (fun x hx ↦ hm x hx)
      (singleton_subset_iff.mpr (hm y hy ▸ hy)) : b.val = {e}) ▸ hu)
  choose g hg hg' using aux
  have := hc.to_subtype
  have he' : e ∈ closure (range g) := by
    refine mem_closure_iff.mpr fun U hu he' ↦ ?_
    obtain ⟨b,hb',hs⟩ := hb U hu he'
    exact ⟨_,hs (hg ⟨b,hb'⟩),mem_range_self _⟩
  obtain ⟨b,hb'⟩ := he _ (countable_range g).isLindelof he'
  exact hg' b hb'

end TopologyByExample.AlmostPSpace
