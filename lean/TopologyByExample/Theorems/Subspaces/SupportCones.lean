/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
import Mathlib.Data.Finset.Interval

/-!
# Disjoint refinements from finite initial segments

Order the coordinates of a Boolean cube so that each has only finitely
many earlier coordinates that can occur with it. The points whose support
begins with a given finite set form a clopen cone. These cones form a
neighbourhood base at every point of infinite support. At a finite
support one can choose a smaller clopen neighbourhood inside its cone.
Subtracting the choices for shorter initial segments makes the resulting
refinement disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Subspaces

variable {Y Γ R : Type*} [TopologicalSpace Y] [LinearOrder R] {e : Y → Γ → Bool} {r : Γ → R}

namespace SupportCones

private def earlier (e : Y → Γ → Bool) (r : Γ → R) (i : Γ) :=
  {j | (∃ y, e y i = true ∧ e y j = true) ∧ r j < r i}

private def cone (e : Y → Γ → Bool) (r : Γ → R) (s : Finset Γ) :=
  {x | (∀ i ∈ s, e x i = true) ∧ ∀ i ∈ s, ∀ j, e x j = true → r j < r i → j ∈ s}

omit [TopologicalSpace Y] in
private theorem comparable (hr : Function.Injective r) {x : Y} {s t : Finset Γ}
    (hs : x ∈ cone e r s) (ht : x ∈ cone e r t) : s ⊆ t ∨ t ⊆ s := by
  by_contra! h
  obtain ⟨i, hi, hi'⟩ := Finset.not_subset.mp h.1
  obtain ⟨j, hj, hj'⟩ := Finset.not_subset.mp h.2
  rcases lt_trichotomy (r i) (r j) with h | h | h
  · exact hi' (ht.2 j hj i (hs.1 i hi) h)
  · exact hi' (hr h ▸ hj)
  · exact hj' (hs.2 i hi j (ht.1 j hj) h)

private theorem cone_clopen (he : Continuous e) (hf : ∀ i, (earlier e r i).Finite)
    (s : Finset Γ) : IsClopen (cone e r s) := by
  let A (i) := {x | e x i = true}
  have ha (i) : IsClopen (A i) :=
    (isClopen_discrete {true}).preimage ((continuous_apply i).comp he)
  have eq : cone e r s =
      ⋂ i ∈ s, A i ∩ ⋂ j ∈ earlier e r i \ (s : Set Γ), (A j)ᶜ := by
    ext x
    constructor
    · exact fun hx ↦ mem_iInter₂.mpr fun i hi ↦ ⟨hx.1 i hi,
        mem_iInter₂.mpr fun j hj h ↦ hj.2 (hx.2 i hi j h hj.1.2)⟩
    · intro hx
      refine ⟨fun i hi ↦ (mem_iInter₂.mp hx i hi).1, fun i hi j hj h ↦ ?_⟩
      by_contra hn
      obtain ⟨h₁, h₂⟩ := mem_iInter₂.mp hx i hi
      exact mem_iInter₂.mp h₂ j ⟨⟨⟨x, h₁, hj⟩, h⟩, hn⟩ hj
  rw [eq]
  exact isClopen_biInter_finset fun i _ ↦ (ha i).inter
    ((hf i).sdiff.isClopen_biInter fun j _ ↦ (ha j).compl)

private theorem box (he : IsInducing e) {U : Set Y} (ho : IsOpen U) {x} (hx : x ∈ U) :
    ∃ F : Finset Γ, {y | ∀ i ∈ F, e y i = e x i} ⊆ U := by
  obtain ⟨W, hw, rfl⟩ := he.isOpen_iff.mp ho
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hw (e x) hx
  refine ⟨F, fun y hy ↦ hs fun i hi ↦ ?_⟩
  rw [hy i hi]
  exact (hv i hi).2

private theorem infinite_cone (he : IsInducing e) (hr : Function.Injective r)
    (hf : ∀ i, (earlier e r i).Finite) {U : Set Y} (ho : IsOpen U) {x} (hx : x ∈ U)
    (hi : {i | e x i = true}.Infinite) :
    ∃ s, x ∈ cone e r s ∧ cone e r s ⊆ U := by
  obtain ⟨F, hF⟩ := box he ho hx
  obtain ⟨i, hxi, hn⟩ := hi.exists_notMem_finite
    (F.finite_toSet.union (F.finite_toSet.biUnion fun j _ ↦ hf j))
  let S := {j | e x j = true ∧ r j ≤ r i}
  have hs : S.Finite := by
    refine ((hf i).insert i).subset fun j hj ↦ ?_
    rcases hj.2.eq_or_lt with h | h
    · exact .inl (hr h)
    · exact .inr ⟨⟨x, hxi, hj.1⟩, h⟩
  let s := hs.toFinset
  have mem (j) : j ∈ s ↔ e x j = true ∧ r j ≤ r i := hs.mem_toFinset
  have hx' : x ∈ cone e r s := by
    refine ⟨fun j hj ↦ ((mem j).mp hj).1, fun j hj k hk h ↦ ?_⟩
    exact (mem k).mpr ⟨hk, h.le.trans ((mem j).mp hj).2⟩
  have sub (z) (hz : z ∈ cone e r s) (j) (hj : j ∈ F) (hzj : e z j = true) : j ∈ s := by
    have hsi := (mem i).mpr ⟨hxi, le_rfl⟩
    rcases lt_trichotomy (r j) (r i) with h | h | h
    · exact hz.2 i hsi j hzj h
    · exact hr h ▸ hsi
    · exact (hn (.inr (mem_iUnion₂.mpr
        ⟨j, hj, ⟨z, hzj, hz.1 i hsi⟩, h⟩))).elim
  refine ⟨s, hx', fun y hy ↦ hF fun j hj ↦ Bool.eq_iff_iff.mpr ?_⟩
  exact ⟨fun h ↦ hx'.1 j (sub y hy j hj h), fun h ↦ hy.1 j (sub x hx' j hj h)⟩

private theorem pieces (he : IsInducing e) (hr : Function.Injective r)
    (hf : ∀ i, (earlier e r i).Finite) {U : Set (Set Y)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) (hu : U.Nonempty) :
    ∃ Q : Finset Γ → Set Y, (∀ s, IsClopen (Q s)) ∧ (∀ s, Q s ⊆ cone e r s) ∧
      (∀ s, ∃ u ∈ U, Q s ⊆ u) ∧ ∀ x, ∃ s, x ∈ Q s := by
  classical
  let centre (s : Finset Γ) (x : Y) := ∀ i, e x i = true ↔ i ∈ s
  have ex (s) : ∃ V, IsClopen V ∧ V ⊆ cone e r s ∧ (∃ u ∈ U, V ⊆ u) ∧
      ((∃ u ∈ U, cone e r s ⊆ u) → cone e r s ⊆ V) ∧ (∀ x, centre s x → x ∈ V) := by
    have hs := cone_clopen he.continuous hf s
    have hx (x) (h : centre s x) : x ∈ cone e r s :=
      ⟨fun i hi ↦ (h i).mpr hi, fun _ _ j hj _ ↦ (h j).mp hj⟩
    by_cases h : ∃ u ∈ U, cone e r s ⊆ u
    · exact ⟨_, hs, Subset.rfl, h, fun _ ↦ Subset.rfl, hx⟩
    by_cases hp : ∃ x, centre s x
    · obtain ⟨x, hx'⟩ := hp
      obtain ⟨u, hu', hxu⟩ := Refinements.member hc x
      obtain ⟨F, hF⟩ := box he (ho u hu') hxu
      let V := ⋂ i ∈ F, {y | e y i = e x i}
      have hv : IsClopen V := isClopen_biInter_finset fun i _ ↦
        (isClopen_discrete {e x i}).preimage ((continuous_apply i).comp he.continuous)
      refine ⟨cone e r s ∩ V, hs.inter hv, inter_subset_left,
        ⟨u, hu', fun _ hy ↦ hF (mem_iInter₂.mp hy.2)⟩, fun h' ↦ (h h').elim, fun y hy ↦ ?_⟩
      exact ⟨hx y hy, mem_iInter₂.mpr fun i _ ↦ Bool.eq_iff_iff.mpr ((hy i).trans (hx' i).symm)⟩
    · obtain ⟨u, hu'⟩ := hu
      exact ⟨∅, isClopen_empty, empty_subset _, ⟨u, hu', empty_subset _⟩,
        fun h' ↦ (h h').elim, fun y hy ↦ (hp ⟨y, hy⟩).elim⟩
  choose Q hq hs hsub hfull hcentre using ex
  refine ⟨Q, hq, hs, hsub, fun x ↦ ?_⟩
  by_cases h : {i | e x i = true}.Finite
  · exact ⟨_, hcentre h.toFinset x fun _ ↦ h.mem_toFinset.symm⟩
  obtain ⟨u, hu', hxu⟩ := Refinements.member hc x
  obtain ⟨s, hx, hsu⟩ := infinite_cone he hr hf (ho u hu') hxu h
  exact ⟨s, hfull s ⟨u, hu', hsu⟩ hx⟩

end SupportCones

open SupportCones

/-- When each coordinate of a Boolean cube can occur with only finitely
many earlier ones, every open cover of the given subspace has a disjoint
open refinement. The order can be any linear order. -/
theorem ultraparacompact_of_finite_predecessors (he : IsInducing e) (hr : Function.Injective r)
    (hf : ∀ i, {j | (∃ y, e y i = true ∧ e y j = true) ∧ r j < r i}.Finite) :
    UltraparacompactSpace Y := by
  classical
  constructor
  intro U ho hc
  rcases U.eq_empty_or_nonempty with h | h
  · subst U
    exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨ho, hc, by simp⟩, fun _ _ h ↦ h.1.elim⟩
  obtain ⟨Q, hq, hs, hsub, hcov⟩ := pieces he hr hf ho hc h
  let V (s : Finset Γ) := Q s \ ⋃ t ∈ Iio s, Q t
  have hV (s) : IsOpen (V s) := (hq s).isOpen.sdiff
    ((finite_Iio s).isClosed_biUnion fun t _ ↦ (hq t).isClosed)
  have cover (x) : ∃ n, ∃ s : Finset Γ, s.card = n ∧ x ∈ Q s := by
    obtain ⟨s, hx⟩ := hcov x
    exact ⟨s.card, s, rfl, hx⟩
  refine ⟨fun _ ↦ range V, fun _ ↦ ⟨forall_mem_range.mpr hV, ?_, ?_⟩, fun x ↦ ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, hn, hx⟩ := Nat.find_spec (cover x)
    refine mem_sUnion.mpr ⟨_, mem_range_self s, hx, fun h' ↦ ?_⟩
    obtain ⟨t, ht, hy⟩ := mem_iUnion₂.mp h'
    exact Nat.find_min (cover x) ((Finset.card_lt_card ht).trans_eq hn) ⟨t, rfl, hy⟩
  · refine forall_mem_range.mpr fun s ↦ ?_
    obtain ⟨u, hu, hsu⟩ := hsub s
    exact ⟨u, hu, sdiff_subset.trans hsu⟩
  · rintro _ ⟨⟨s, rfl⟩, hx, hxs⟩ _ ⟨⟨t, rfl⟩, hy, hyt⟩
    apply congrArg V
    by_contra ne
    rcases comparable hr (hs s hx) (hs t hy) with hst | hts
    · exact hyt (mem_iUnion₂.mpr ⟨s, lt_of_le_of_ne hst ne, hx⟩)
    · exact hxs (mem_iUnion₂.mpr ⟨t, lt_of_le_of_ne hts (Ne.symm ne), hy⟩)

end TopologyByExample.Subspaces
