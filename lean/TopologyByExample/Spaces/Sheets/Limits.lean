/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Sheets.Base
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.SpecializationContractions

/-!
# Limits over the original space of a family of sheets

Two limits of an ultrafilter have the same projection. If both belong to
open sheets, then they are equal. This controls intersections of compact
saturated subsets. Projection is also a homotopy equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.Sheets

open Space

variable (A : FibreChain.Data)

/-- Projection collapses all sheets to their points of attachment. -/
def equiv : ContinuousMap.HomotopyEquiv (Space A) A.carrier := by
  let f : C(Space A, A.carrier) := ⟨p, continuous_p A⟩
  let g : C(A.carrier, Space A) := ⟨old, (oldEmbedding A).continuous⟩
  exact ⟨f, g, (SpecializationContractions.homotopic_of_specializes
    (f := ContinuousMap.id _) (g := g.comp f) specializes_old).symm,
    ContinuousMap.Homotopic.refl _⟩

/-- The projection is an open surjection, so compact neighbourhoods descend. -/
theorem weaklyLocallyCompact [WeaklyLocallyCompactSpace (Space A)] :
    WeaklyLocallyCompactSpace A.carrier :=
  (show IsOpenQuotientMap (p (A := A)) from
    ⟨fun x ↦ ⟨old x, rfl⟩, continuous_p A, open_p A⟩).weaklyLocallyCompactSpace

/-- An irreducible closed set meeting an open sheet has a dense singleton
there. Otherwise it is contained in the original Hausdorff space. -/
theorem quasiSober : QuasiSober (Space A) := by
  constructor
  intro F hi hc
  by_cases h : ∃ (i : Label A) (x : dom i), copy i x ∈ F
  · obtain ⟨i, x, hx⟩ := h
    refine ⟨copy i x, (isGenericPoint_iff_forall_closed hc hx).mpr ?_⟩
    intro T ht he z hz
    by_contra hn
    obtain ⟨w, hw, ⟨y, rfl⟩, hw'⟩ := hi.2 _ _ (copyEmbedding i).isOpen_range ht.isOpen_compl
      ⟨_, hx, mem_range_self x⟩ ⟨_, hz, hn⟩
    have heq : x = y :=
      (hi.isPreirreducible.preimage (copyEmbedding i)).subsingleton hx hw
    exact hw' (heq ▸ he)
  obtain ⟨x, hx⟩ := hi.nonempty
  refine ⟨x, (isGenericPoint_iff_forall_closed hc hx).mpr ?_⟩
  intro T _ ht y hy
  have hp : p x = p y := (hi.isPreirreducible.image _ (continuous_p A).continuousOn).subsingleton
    (mem_image_of_mem p hx) (mem_image_of_mem p hy)
  cases x with
  | copy i t => exact (h ⟨i, t, hx⟩).elim
  | old x =>
    cases y with
    | copy i t => exact (h ⟨i, t, hy⟩).elim
    | old y => exact (show x = y from hp) ▸ ht

/-- Two limits of a common ultrafilter are comparable by specialisation. -/
private theorem comparable (f : Ultrafilter (Space A)) (a b : Space A)
    (ha : f.toFilter ≤ 𝓝 a) (hb : f.toFilter ≤ 𝓝 b) : a ⤳ b ∨ b ⤳ a := by
  have hp : p a = p b := tendsto_nhds_unique ((continuous_p A).tendsto a |>.mono_left ha)
    ((continuous_p A).tendsto b |>.mono_left hb)
  cases a with
  | old x =>
    right
    change x = p b at hp
    exact hp.symm ▸ specializes_old b
  | copy i x =>
    cases b with
    | old y =>
      left
      change x.val = y at hp
      exact hp ▸ specializes_old (copy i x)
    | copy j y =>
      have h₁ := ha ((copyEmbedding i).isOpen_range.mem_nhds (mem_range_self x))
      have h₂ := hb ((copyEmbedding j).isOpen_range.mem_nhds (mem_range_self y))
      obtain ⟨_, ⟨u, rfl⟩, ⟨v, e⟩⟩ := Filter.nonempty_of_mem (inter_mem h₁ h₂)
      cases e
      obtain rfl : x = y := Subtype.ext hp
      exact Or.inl specializes_rfl

/-- An ultrafilter on an intersection of compact saturated sets has a limit
in each. One of these limits then belongs to both sets. -/
theorem coherent : CoherentSpace (Space A) := by
  constructor
  intro K L hk sk hl sl
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_
  obtain ⟨a, ha, hfa⟩ := hk.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_left))
  obtain ⟨b, hb, hfb⟩ := hl.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_right))
  rcases comparable A f a b hfa hfb with h | h
  · exact ⟨a, ⟨ha, isSaturated_iff_forall_specLE.mp sl b hb a
      (specLE_iff_specializes.mpr h)⟩, hfa⟩
  · exact ⟨b, ⟨isSaturated_iff_forall_specLE.mp sk a ha b
      (specLE_iff_specializes.mpr h), hb⟩, hfb⟩

end TopologyByExample.Sheets
