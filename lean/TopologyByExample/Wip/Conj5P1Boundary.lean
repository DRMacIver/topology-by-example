/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.Conj5Proof

/-!
# Closed clopen transversals from boundaries

In a connected space, the boundary of an open set with proper closure meets every
nonempty relatively clopen subset of that closure. If the closure is totally
disconnected and the open set is nonempty, its boundary must be infinite.
For a Polish ambient space and a countable boundary, this produces exactly the
closed countably infinite clopen transversal considered in Question Q of the
Conjecture 5 research note.

These are conditional extraction theorems. No existence theorem for a
rim-discrete connected Polish space is assumed or asserted here.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a preconnected space, the boundary of an open set with proper closure
meets every nonempty clopen subset of its closure. -/
theorem frontier_inter_nonempty_of_isClopen_closure [PreconnectedSpace X]
    {U : Set X} (hU : IsOpen U) (hproper : closure U ≠ Set.univ)
    {W : Set (closure U)} (hW : IsClopen W) (hne : W.Nonempty) :
    (W ∩ (Subtype.val ⁻¹' frontier U)).Nonempty := by
  by_contra hmiss
  have havoid : ∀ w ∈ W, w.val ∉ frontier U := by
    intro w hw hwf
    exact hmiss ⟨w, hw, hwf⟩
  let V : Set X := Subtype.val '' W
  have hVc : IsClosed V :=
    (isClosed_closure.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed).mp hW.isClosed
  obtain ⟨G, hGo, hGW⟩ := isOpen_induced_iff.mp hW.isOpen
  have hVG : V = G ∩ U := by
    ext x
    constructor
    · rintro ⟨w, hw, rfl⟩
      refine ⟨?_, ?_⟩
      · have : w ∈ Subtype.val ⁻¹' G := hGW.symm ▸ hw
        exact this
      · have : w.val ∈ closure U \ frontier U := ⟨w.property, havoid w hw⟩
        simpa only [closure_sdiff_frontier, hU.interior_eq] using this
    · rintro ⟨hxG, hxU⟩
      refine ⟨⟨x, subset_closure hxU⟩, ?_, rfl⟩
      rw [← hGW]
      exact hxG
  have hVo : IsOpen V := hVG ▸ hGo.inter hU
  have hVuniv : V = Set.univ := IsClopen.eq_univ ⟨hVc, hVo⟩ (hne.image Subtype.val)
  apply hproper
  apply Set.eq_univ_of_univ_subset
  rw [← hVuniv]
  exact Subtype.coe_image_subset _ _

/-- A nonempty open set with proper totally disconnected closure in a preconnected
space has infinite boundary. -/
theorem infinite_frontier_of_totallyDisconnected_closure [PreconnectedSpace X]
    {U : Set X} (hU : IsOpen U) (hne : U.Nonempty)
    (hproper : closure U ≠ Set.univ) (htd : IsTotallyDisconnected (closure U)) :
    (frontier U).Infinite := by
  intro hfin
  let F : Set (closure U) := Subtype.val ⁻¹' frontier U
  have hFfin : F.Finite := hfin.preimage Subtype.val_injective.injOn
  have hFproper : Fᶜ.Nonempty := by
    obtain ⟨x, hx⟩ := hne
    refine ⟨⟨x, subset_closure hx⟩, ?_⟩
    change x ∉ frontier U
    rw [hU.frontier_eq]
    exact fun hf ↦ hf.2 hx
  obtain ⟨C, hCc, hCn⟩ := exists_nontrivial_preconnected_of_finite_hits_clopen
    hFfin hFproper (fun _ hW hWne ↦
      frontier_inter_nonempty_of_isClopen_closure hU hproper hW hWne)
  let : TotallyDisconnectedSpace (closure U) :=
    totallyDisconnectedSpace_subtype_iff.mpr htd
  exact hCn hCc.subsingleton

/-- A nonempty open set with countable boundary and proper totally disconnected closure
in a preconnected Polish space yields a totally disconnected Polish space with a closed,
countably infinite proper subset meeting every nonempty clopen subset. -/
theorem exists_polish_totallyDisconnected_countable_clopen_transversal
    [PolishSpace X] [PreconnectedSpace X]
    {U : Set X} (hU : IsOpen U) (hne : U.Nonempty)
    (hproper : closure U ≠ Set.univ) (htd : IsTotallyDisconnected (closure U))
    (hcount : (frontier U).Countable) :
    ∃ Z : Set X, IsClosed Z ∧ PolishSpace Z ∧ IsTotallyDisconnected Z ∧
      ∃ F : Set Z, IsClosed F ∧ F.Countable ∧ F.Infinite ∧ Fᶜ.Nonempty ∧
        ∀ W : Set Z, IsClopen W → W.Nonempty → (W ∩ F).Nonempty := by
  let F : Set (closure U) := Subtype.val ⁻¹' frontier U
  have hFimage : Subtype.val '' F = frontier U :=
    image_preimage_eq_of_subset fun x hx ↦ ⟨⟨x, frontier_subset_closure hx⟩, rfl⟩
  have hFinf : F.Infinite := by
    intro hfin
    exact infinite_frontier_of_totallyDisconnected_closure hU hne hproper htd
      (hFimage ▸ hfin.image Subtype.val)
  have hFproper : Fᶜ.Nonempty := by
    obtain ⟨x, hx⟩ := hne
    refine ⟨⟨x, subset_closure hx⟩, ?_⟩
    change x ∉ frontier U
    rw [hU.frontier_eq]
    exact fun hf ↦ hf.2 hx
  exact ⟨closure U, isClosed_closure, isClosed_closure.polishSpace, htd, F,
    isClosed_frontier.preimage continuous_subtypeVal,
    hcount.preimage Subtype.val_injective, hFinf, hFproper,
    fun _ hW hWne ↦ frontier_inter_nonempty_of_isClopen_closure hU hproper hW hWne⟩

/-- A widely connected space with a nonempty open set having proper closure and
countable boundary is the union of two closed totally disconnected sets with
countably infinite intersection. -/
theorem exists_closed_totallyDisconnected_union_of_widelyConnected_countable_frontier
    [PreconnectedSpace X]
    (hwide : ∀ C : Set X, IsPreconnected C → ¬C.Subsingleton → Dense C)
    {U : Set X} (hU : IsOpen U) (hne : U.Nonempty)
    (hproper : closure U ≠ Set.univ) (hcount : (frontier U).Countable) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ∪ B = Set.univ ∧
      IsTotallyDisconnected A ∧ IsTotallyDisconnected B ∧
      (A ∩ B).Countable ∧ (A ∩ B).Infinite := by
  have hclosedtd : ∀ C : Set X, IsClosed C → C ≠ Set.univ → IsTotallyDisconnected C := by
    intro C hCc hCp D hDC hDc x hx y hy
    by_contra hxy
    have hdense : Dense D := hwide D hDc (fun hs ↦ hxy (hs hx hy))
    apply hCp
    exact Set.eq_univ_iff_forall.mpr fun z ↦ closure_minimal hDC hCc (hdense z)
  have hAtd : IsTotallyDisconnected (closure U) := hclosedtd _ isClosed_closure hproper
  have hBproper : Uᶜ ≠ Set.univ := by
    intro heq
    obtain ⟨x, hx⟩ := hne
    have : x ∈ Uᶜ := heq.symm ▸ mem_univ x
    exact this hx
  have hBtd : IsTotallyDisconnected Uᶜ := hclosedtd _ hU.isClosed_compl hBproper
  have hcov : closure U ∪ Uᶜ = Set.univ := by
    apply Set.eq_univ_iff_forall.mpr
    intro x
    by_cases hx : x ∈ U
    · exact Or.inl (subset_closure hx)
    · exact Or.inr hx
  have hinter : closure U ∩ Uᶜ = frontier U := by
    rw [hU.frontier_eq]
    rfl
  exact ⟨closure U, Uᶜ, isClosed_closure, hU.isClosed_compl, hcov, hAtd, hBtd,
    hinter ▸ hcount,
    hinter ▸ infinite_frontier_of_totallyDisconnected_closure hU hne hproper hAtd⟩

end TopologyByExample
