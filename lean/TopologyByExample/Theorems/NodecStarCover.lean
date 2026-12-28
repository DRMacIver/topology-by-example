/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointBands
public import TopologyByExample.Theorems.NodecOrder
public import TopologyByExample.Theorems.StarCovering

/-!
# Nodec cut-point spaces are not star-compact

Mark a closed nonisolated point in each band. After removing the marks
from the complements of the closed sides, the only member of the cover
containing a given mark is its band.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologyByExample.StarCover

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- A star-compact nodec space cannot be a cut-point space. -/
theorem not_cutPointSpace_of_starCompact (h : NodecSpace X) (hs : StarCompact X) :
    ¬ CutPointSpace X := by
  classical
  intro hcut
  obtain ⟨c, M, hc, ⟨F₀, hf₀⟩, hf, he, hd, hm, hfar⟩ :=
    CutPointSpace.marked_bands (X := X)
  choose p hp hcl hi using fun U : M ↦ (hm _ U.property).2.2
  have unique {U V : M} {x : X} (hx : x ∈ U.val) (hy : x ∈ V.val) : U = V :=
    Subtype.ext (by_contra fun hn ↦ disjoint_left.mp (hd U.property V.property hn) hx hy)
  have disc : IsDiscrete (range p) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨U, rfl⟩
    refine ⟨U.val, (hm _ U.property).1, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨hp U, mem_range_self U⟩)⟩
    rintro _ ⟨hx, V, rfl⟩
    exact congrArg p (unique (hp V) hx)
  have closed := h.closed_discrete disc (forall_mem_range.mpr hcl) (forall_mem_range.mpr hi)
  let U : M ⊕ c → Set X := Sum.elim Subtype.val fun F ↦ F.valᶜ \ range p
  have ho : ∀ i, IsOpen (U i)
    | .inl V => (hm _ V.property).1
    | .inr F => (hf _ F.property).isOpen_compl.sdiff closed
  have cov (x : X) : ∃ i, x ∈ U i := by
    by_cases hx : x ∈ range p
    · obtain ⟨V, rfl⟩ := hx
      exact ⟨.inl V, hp V⟩
    have hn : x ∉ ⋂₀ c := he ▸ notMem_empty _
    rw [mem_sInter] at hn
    push Not at hn
    obtain ⟨F, hF, hxF⟩ := hn
    exact ⟨.inr ⟨F, hF⟩, hxF, hx⟩
  have bounded : ∀ i, ∃ F ∈ c, Disjoint (U i) F
    | .inl V => (hm _ V.property).2.1
    | .inr F => ⟨F.val, F.property, disjoint_compl_left.mono_left sdiff_subset⟩
  obtain ⟨s, hfin, hstar⟩ := FamilyStar.elim hs U ho cov
  obtain ⟨F, hF, hmiss⟩ : ∃ F ∈ c, ∀ i ∈ s, Disjoint (U i) F := by
    have hsf : s.Finite := hfin
    clear hfin hstar
    induction s, hsf using Set.Finite.induction_on with
    | empty => exact ⟨F₀, hf₀, by simp⟩
    | @insert i S _ _ ih =>
      obtain ⟨F, hF, hf⟩ := ih
      obtain ⟨G, hg, hi⟩ := bounded i
      rcases hc.total hF hg with h | h
      · exact ⟨F, hF, forall_mem_insert.mpr ⟨hi.mono_right h, hf⟩⟩
      exact ⟨G, hg, forall_mem_insert.mpr ⟨hi, fun j hj ↦ (hf j hj).mono_right h⟩⟩
  obtain ⟨V, hv, hVF⟩ := hfar F hF
  let v : M := ⟨V, hv⟩
  obtain ⟨i, hi, j, hj, x, hx, hx'⟩ := hstar (p v)
  cases i with
  | inl W =>
    have he : W = v := unique hi (hp v)
    subst W
    exact disjoint_left.mp (hmiss j hj) hx' (hVF hx)
  | inr G => exact hi.2 (mem_range_self v)

end TopologyByExample.NodecSpace
