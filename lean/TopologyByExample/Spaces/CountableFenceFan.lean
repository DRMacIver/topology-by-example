/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FenceFanProperties
public import TopologyByExample.Theorems.Refinements

/-!
# The countable fan of fences

Retain the apex and countably infinitely many arms of the hereditarily paracompact
fan of fences. No star-finite open cover can separate all edges of height zero
from one another. Finitely many members already cover the edges at one height
and finite stars propagate this downwards.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology
open TopologyByExample.Spaces.FenceFan
open TopologyByExample.Spaces.FenceFan.Space

namespace TopologyByExample.Spaces.CountableFenceFan

/-- Keep the apex and the arms labelled by natural singletons. -/
def carrier : Set Space :=
  insert apex (range (fun p : ℕ × ℕ ↦ vertex {(p.1 : ℝ)} p.2) ∪
    range (fun p : ℕ × ℕ ↦ edge {(p.1 : ℝ)} p.2))

/-- The countable fan with its subspace topology. -/
abbrev X := ↥carrier

/-- There are countably many arms, each countable. -/
instance : Countable X :=
  Set.countable_coe_iff.mpr (((countable_range _).union (countable_range _)).insert _)

/-- Countability gives the Lindelöf property. -/
theorem lindelofSpace : LindelofSpace X := inferInstance

/-- Each subspace embeds in the full hereditarily paracompact fan. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace X := by
  refine ⟨fun S ↦ ?_⟩
  have he : IsEmbedding (fun x : S ↦ x.val.val) :=
    IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  exact he.toHomeomorph.paracompactSpace_iff.mpr (HereditarilyParacompactSpace.out _)

/-- The ambient fan is hereditarily paracompact. -/
theorem paracompactSpace : ParacompactSpace X := HereditarilyParacompactSpace.out carrier

private def e (m n : ℕ) : X :=
  ⟨edge {(m : ℝ)} n, Or.inr (Or.inr ⟨(m, n), rfl⟩)⟩

private def v (m n : ℕ) : X :=
  ⟨vertex {(m : ℝ)} n, Or.inr (Or.inl ⟨(m, n), rfl⟩)⟩

private def p : X := ⟨apex, Or.inl rfl⟩

private theorem endpoints {u : Set X} (ho : IsOpen u) {m n : ℕ} (h : e m n ∈ u) :
    v m n ∈ u ∧ v m (n + 1) ∈ u := by
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.mp ho
  have hs := (FenceFan.isOpen_iff.mp hU).1 {(m : ℝ)} n h
  exact ⟨hs (Or.inr (Or.inl rfl)), hs (Or.inr (Or.inr rfl))⟩

private def cover : Set (Set X) :=
  {u | IsOpen u ∧ {m | e m 0 ∈ u}.Finite}

private theorem covers : ⋃₀ cover = univ := by
  refine univ_subset_iff.mp fun x _ ↦ ?_
  by_cases hp : x.val = apex
  · refine mem_sUnion.mpr ⟨Subtype.val ⁻¹' tail 1, ⟨(isOpen_tail 1).preimage
      continuous_subtypeVal, (finite_empty).subset ?_⟩, ?_⟩
    · exact fun _ h ↦ False.elim (Nat.not_succ_le_zero 0 h)
    · change x.val ∈ tail 1
      rw [hp]
      trivial
  · obtain ⟨a, ha⟩ : ∃ a, x.val ∈ arm a := by
      cases h : x.val with
      | apex => exact (hp h).elim
      | vertex a _ | edge a _ => exact ⟨a, rfl⟩
    refine mem_sUnion.mpr ⟨Subtype.val ⁻¹' arm a,
      ⟨(isOpen_arm a).preimage continuous_subtypeVal, Set.Subsingleton.finite ?_⟩, ha⟩
    intro i hi j hj
    change {(i : ℝ)} = a at hi
    change {(j : ℝ)} = a at hj
    exact Nat.cast_injective (R := ℝ) (singleton_injective (hi.trans hj.symm))

/-- No star-finite refinement can keep the sets of height-zero edges finite. -/
theorem not_stronglyParacompactSpace : ¬ StronglyParacompactSpace X := by
  intro h
  obtain ⟨V, hv, hf⟩ := h.refineCover cover (fun _ hu ↦ hu.1) covers
  let W := V 0
  have hw : OpenRefinement cover W := hv 0
  choose w hmem hcontains using fun n m ↦ Refinements.member hw.cover (e m n)
  obtain ⟨t, ht, hp⟩ := Refinements.member hw.cover p
  obtain ⟨U, ho, rfl⟩ := isOpen_induced_iff.mp (hw.isOpen t ht)
  obtain ⟨N, hN⟩ := (FenceFan.isOpen_iff.mp ho).2 hp
  have start : (range (w N)).Finite := by
    apply (hf _ ht).subset
    rintro _ ⟨m, rfl⟩
    exact ⟨hmem N m, e m N, hcontains N m, hN (show N ≤ N from le_rfl)⟩
  have down (n : ℕ) : (range (w n)).Finite → (range (w 0)).Finite := by
    induction n with
    | zero => exact id
    | succ n ih =>
      intro hfin
      apply ih
      have hstar := hfin.biUnion (t := fun t ↦ {u ∈ W | (u ∩ t).Nonempty})
        (by rintro _ ⟨m, rfl⟩; exact hf _ (hmem (n + 1) m))
      apply hstar.subset
      rintro _ ⟨m, rfl⟩
      refine mem_biUnion (mem_range_self m) ⟨hmem n m, v m (n + 1), ?_, ?_⟩
      · exact (endpoints (hw.isOpen _ (hmem n m)) (hcontains n m)).2
      · exact (endpoints (hw.isOpen _ (hmem (n + 1) m)) (hcontains (n + 1) m)).1
  have hend : (⋃ u ∈ range (w 0), {m | e m 0 ∈ u}).Finite := by
    apply (down N start).biUnion
    rintro _ ⟨m, rfl⟩
    obtain ⟨u, hu, hsub⟩ := hw.refines _ (hmem 0 m)
    exact hu.2.subset fun _ hx ↦ hsub hx
  exact infinite_univ (α := ℕ) (hend.subset fun m _ ↦
    mem_biUnion (mem_range_self m) (hcontains 0 m))

end TopologyByExample.Spaces.CountableFenceFan
