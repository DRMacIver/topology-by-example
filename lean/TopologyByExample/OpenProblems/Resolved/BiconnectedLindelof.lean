/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.SecondCountableDispersion
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Hereditarily Lindelöf biconnected spaces are small

Let `X` be hereditarily Lindelöf and suppose that all connected subsets of `X` have at most one
point. Follow a point `x` through a transfinite sequence of subsets, where each set is one half of
a separation of the preceding one. The sequence reaches `{x}` before the first uncountable
ordinal, since otherwise the removed halves give a subspace that is not Lindelöf. So a point is
determined by a sequence of zeros and ones of length `ω₁`, and `X` has at most `2 ^ 𝔠` points.
A biconnected space with more than `2 ^ 𝔠` points is the union of two disjoint sets with more than
`2 ^ 𝔠` points, and these contain disjoint connected sets with more than one point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedLindelof

open FrontierMined

variable {X : Type} [TopologicalSpace X]

/-- A pair of open sets that separates a set, if there is one. -/
private def Sep (S : Set X) (p : Set X × Set X) : Prop :=
  IsOpen p.1 ∧ IsOpen p.2 ∧ S ⊆ p.1 ∪ p.2 ∧ (S ∩ p.1).Nonempty ∧ (S ∩ p.2).Nonempty ∧
    S ∩ (p.1 ∩ p.2) = ∅

open Classical in
private def sep (S : Set X) : Set X × Set X := if h : ∃ p, Sep S p then h.choose else (∅, ∅)

private theorem sep_spec {S : Set X} (h : ¬ IsPreconnected S) : Sep S (sep S) := by
  have h1 : ∃ p, Sep S p := by
    simp only [IsPreconnected] at h
    push Not at h
    obtain ⟨u, v, hu, hv, h1, h2, h3, h4⟩ := h
    exact ⟨(u, v), hu, hv, h1, h2, h3, h4⟩
  rw [sep, dite_eq_left h1]
  exact h1.choose_spec

open Classical in
/-- The other half of the separation of `S`, seen from `x`. -/
private def far (S : Set X) (x : X) : Set X := if x ∈ (sep S).1 then (sep S).2 else (sep S).1

private def follow (x : X) : OmegaOne → Set X :=
  WellFoundedLT.fix fun _ ih ↦ {y | ∀ β h, y ∈ ih β h ∧ y ∉ far (ih β h) x}

private theorem mem_follow {x y : X} {α : OmegaOne} :
    y ∈ follow x α ↔ ∀ β < α, y ∈ follow x β ∧ y ∉ far (follow x β) x := by
  rw [follow, WellFoundedLT.fix_eq]
  rfl

private theorem self_mem_follow (h : ∀ S : Set X, IsPreconnected S → S.Subsingleton) (x : X)
    (α : OmegaOne) : x ∈ follow x α := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    refine mem_follow.mpr fun β hβ ↦ ⟨ih β hβ, fun hx ↦ ?_⟩
    by_cases h1 : IsPreconnected (follow x β)
    · rw [far] at hx
      by_cases h2 : ∃ p, Sep (follow x β) p
      · obtain ⟨p, -, -, -, ⟨a, ha, ha'⟩, ⟨b, hb, hb'⟩, h3⟩ := h2
        obtain rfl := h _ h1 ha hb
        exact (h3.subset ⟨ha, ha', hb'⟩ : a ∈ (∅ : Set X))
      · simp [sep, h2] at hx
    · obtain ⟨-, -, -, -, -, h3⟩ := sep_spec h1
      rw [far] at hx
      split at hx
      · exact (h3.subset ⟨ih β hβ, ‹_›, hx⟩ : x ∈ (∅ : Set X))
      · exact absurd hx ‹_›

private theorem exists_subsingleton [HereditarilyLindelofSpace X]
    (h : ∀ S : Set X, IsPreconnected S → S.Subsingleton) (x : X) :
    ∃ α, (follow x α).Subsingleton := by
  by_contra! hn
  have h1 (α : OmegaOne) : Sep (follow x α) (sep (follow x α)) :=
    sep_spec fun h' ↦ (hn α).not_subsingleton (h _ h')
  have h2 (α : OmegaOne) : ∃ y, y ∈ follow x α ∧ y ∈ far (follow x α) x := by
    obtain ⟨-, -, -, ⟨a, ha⟩, ⟨b, hb⟩, -⟩ := h1 α
    rw [far]
    split
    · exact ⟨b, hb⟩
    · exact ⟨a, ha⟩
  have h3 (α : OmegaOne) : IsOpen (far (follow x α) x) := by
    obtain ⟨ho, ho', -⟩ := h1 α
    rw [far]
    split
    · exact ho'
    · exact ho
  choose y hy hy' using h2
  obtain ⟨A, hA, hc⟩ := (HereditarilyLindelofSpace.isLindelof (range y)).elim_countable_subcover
    _ h3 (range_subset_iff.mpr fun α ↦ mem_iUnion.mpr ⟨α, hy' α⟩)
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hA
  obtain ⟨δ, hδ⟩ := exists_gt γ
  obtain ⟨α, hα, h4⟩ := mem_iUnion₂.mp (hc (mem_range_self δ))
  exact (mem_follow.mp (hy δ) α ((hγ hα).trans_lt hδ)).2 h4

private theorem mk_le [HereditarilyLindelofSpace X]
    (h : ∀ S : Set X, IsPreconnected S → S.Subsingleton) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  classical
  let g (x : X) (α : OmegaOne) : Prop := x ∈ (sep (follow x α)).1
  have hg : Function.Injective g := by
    intro x y hxy
    have h1 (α : OmegaOne) : follow x α = follow y α := by
      induction α using WellFoundedLT.induction with
      | ind α ih =>
        ext z
        rw [mem_follow, mem_follow]
        refine forall₂_congr fun β hβ ↦ ?_
        have h2 : far (follow x β) x = far (follow y β) y := by
          have h3 : (x ∈ (sep (follow x β)).1) = (y ∈ (sep (follow y β)).1) := congrFun hxy β
          rw [far, far, ← ih β hβ]
          rw [← ih β hβ] at h3
          simp only [h3]
        rw [h2, ih β hβ]
    obtain ⟨α, hα⟩ := exists_subsingleton h x
    exact hα (self_mem_follow h x α) (h1 α ▸ self_mem_follow h y α)
  refine (Cardinal.mk_le_of_injective hg).trans ?_
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_Prop]
  refine Cardinal.power_le_power_left two_ne_zero ?_
  change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType ≤ _
  rw [Cardinal.mk_toType, Ordinal.card_omega]
  exact Cardinal.aleph_one_le_continuum

private theorem exists_connected [HereditarilyLindelofSpace X] {S : Set X}
    (hS : 2 ^ Cardinal.continuum < Cardinal.mk S) :
    ∃ C ⊆ S, IsPreconnected C ∧ C.Nontrivial := by
  by_contra! hn
  refine hS.not_ge (mk_le fun C hC ↦ ?_)
  have h1 := hn (Subtype.val '' C) (Subtype.coe_image_subset _ _)
    (hC.image _ continuous_subtypeVal.continuousOn)
  exact fun a ha b hb ↦ Subtype.ext (h1 (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

/-- A biconnected hereditarily Lindelöf space has at most `2 ^ 𝔠` points. -/
public theorem op9835 : ¬ Curated100Frontier9835 := by
  rintro ⟨X, _, h1, h2, h3⟩
  rw [not_le] at h3
  have hinf : Infinite X := Cardinal.infinite_iff.mpr
    ((Cardinal.aleph0_le_continuum.trans (Cardinal.cantor _).le).trans h3.le)
  obtain ⟨S, T, hu, hd, hST⟩ :=
    Set.Infinite.exists_union_disjoint_cardinal_eq_of_infinite (Set.infinite_univ (α := X))
  have h4 : 2 ^ Cardinal.continuum < Cardinal.mk S := by
    by_contra! h5
    refine h3.not_ge ?_
    rw [← Cardinal.mk_univ, ← hu]
    exact (Cardinal.mk_union_le S T).trans (Cardinal.add_le_of_le
      (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor _).le) h5 (hST ▸ h5))
  obtain ⟨C, hC, hCc, hCn⟩ := exists_connected h4
  obtain ⟨C', hC', hCc', hCn'⟩ := exists_connected (hST ▸ h4)
  rcases BiconnectedSpace.subsingleton_or_subsingleton hCc hCc' (hd.mono hC hC') with h | h
  · exact hCn.not_subsingleton h
  · exact hCn'.not_subsingleton h

end TopologyByExample.OpenProblems.Resolved.BiconnectedLindelof
