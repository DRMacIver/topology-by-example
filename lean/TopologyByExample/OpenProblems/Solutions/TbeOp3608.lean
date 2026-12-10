/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3608.Restriction
import Mathlib.Tactic

/-!
# TBE-OP-3608: a fourfold covering of continua with no `4`-crisp restriction

We disprove `HoustonAndNadlerContinua.HeathKFoldCoveringMapHasKCrispRestriction`. Heath (*Exactly
`k`-to-1 maps*, Question 12) recalls that every crisp map is a two-fold covering and every two-fold
covering map has a crisp restriction to a subcontinuum, and asks what the relationship is between
`k`-crisp maps and `k`-fold covering maps. The formal statement is the `k`-analogue of the second
fact for `k ≥ 3`; we refute it for `k = 4`.

The map `(a, b) ↦ (a², b²)` of the torus is a fourfold covering; restrict it over the figure eight
`Y = {a = 1} ∪ {b = 1}`. Its total space is a grid of four circles. If a subcontinuum `K` of `Y`
has connected preimage, the coordinate projections of that preimage are connected and invariant
under the antipodal map, hence onto, so `K = Y`. Over the horizontal circle of `Y` the preimage
consists of two circles each mapped two-to-one, so the restriction over `Y` is not `4`-crisp.

The answer is elementary for the question in this form. No published source recording this
answer was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Function Topology
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3608

private theorem crisp_inj_on_lift {X Y M : Type*} [TopologicalSpace X] [T2Space X]
    [TopologicalSpace Y] [TopologicalSpace M] [PreconnectedSpace M] {k : ℕ} {f : X → Y}
    (hc : IsKCrispMap k f) {B : Set Y} (hB : IsCompact B) (hconn : IsConnected B)
    (hproper : B ≠ univ) (s : M → X) (hs : Continuous s) (hsub : ∀ x, f (s x) ∈ B)
    (u v : M) (heq : f (s u) = f (s v)) : s u = s v := by
  obtain ⟨K, hd, hcov, hK⟩ := hc.2.2 B hB hconn hconn.1 hproper
  have hfull (x : M) : ∃ i, s x ∈ K i := mem_iUnion.mp (hcov ▸ hsub x)
  obtain ⟨i, hi⟩ := hfull u
  let J := {j : Fin k // j ≠ i}
  let L := ⋃ j : J, s ⁻¹' K j.val
  have hL : IsClosed L := isClosed_iUnion_of_finite fun j ↦ (hK j.val).1.isClosed.preimage hs
  have hdis : Disjoint (s ⁻¹' K i) L := by
    apply disjoint_left.mpr
    rintro x hx hxL
    obtain ⟨j, hj⟩ := mem_iUnion.mp hxL
    exact (hd j.property.symm).notMem_of_mem_left hx hj
  have hcover : (univ : Set M) ⊆ s ⁻¹' K i ∪ L := by
    intro x _
    obtain ⟨j, hj⟩ := hfull x
    by_cases he : j = i
    · exact Or.inl (he ▸ hj)
    · exact Or.inr (mem_iUnion.mpr ⟨⟨j, he⟩, hj⟩)
  have hside := (isPreconnected_iff_subset_of_fully_disjoint_closed isClosed_univ).mp
    (isPreconnected_univ (α := M)) _ _ ((hK i).1.isClosed.preimage hs) hL hcover hdis
  have hv : s v ∈ K i := (hside.resolve_right
    (fun h ↦ hdis.notMem_of_mem_left hi (h (mem_univ u)))) (mem_univ v)
  obtain ⟨e, he⟩ := (hK i).2.2
  exact congrArg Subtype.val (e.injective (Subtype.ext ((he ⟨s u, hi⟩).trans
    (heq.trans (he ⟨s v, hv⟩).symm))))

/-- The connected fourfold torus grid gives a counterexample to Heath's proposed
four-crisp restriction of a covering between metric continua. -/
theorem disproved : ¬ HeathKFoldCoveringMapHasKCrispRestriction := by
  intro h
  obtain ⟨K, hK, _, _, hpre, hcrisp⟩ :=
    h 4 (by decide) ↥grid ↥cross cover metric_grid metric_cross cover_four
  obtain rfl := base_eq_univ hK.isClosed hpre
  let f := (univ : Set ↥cross).restrictPreimage cover
  let s (t : Circle) : ↥(cover ⁻¹' (univ : Set ↥cross)) :=
    ⟨⟨(t, 1), Or.inr (one_pow 2)⟩, mem_univ _⟩
  let row (t : Circle) : ↥(univ : Set ↥cross) := ⟨⟨(t, 1), Or.inr rfl⟩, mem_univ _⟩
  have hs : Continuous s :=
    ((continuous_id.prodMk continuous_const).subtype_mk _).subtype_mk _
  have hrow : Continuous row :=
    ((continuous_id.prodMk continuous_const).subtype_mk _).subtype_mk _
  have hproper : range row ≠ univ := by
    intro he
    let b : ↥(univ : Set ↥cross) := ⟨⟨(1, -1), Or.inl rfl⟩, mem_univ _⟩
    obtain ⟨t, ht⟩ := he.ge (mem_univ b)
    exact (Circle.neg_ne_self 1).symm (congrArg (fun z : ↥(univ : Set ↥cross) ↦ z.val.val.2) ht)
  have hsub (t : Circle) : f (s t) ∈ range row := by
    refine ⟨t ^ 2, Subtype.ext (Subtype.ext (Prod.ext rfl ?_))⟩
    exact (one_pow 2).symm
  have he : f (s (-1)) = f (s 1) := by
    apply Subtype.ext
    apply Subtype.ext
    exact Prod.ext (by change (-1 : Circle) ^ 2 = 1 ^ 2; simp [pow_two]) rfl
  have ht := crisp_inj_on_lift (f := f) hcrisp (isCompact_range hrow) (isConnected_range hrow)
    hproper s hs hsub (-1) 1 he
  exact Circle.neg_ne_self 1 (congrArg (fun z : ↥(cover ⁻¹' (univ : Set ↥cross)) ↦ z.val.val.1) ht)

end TopologyByExample.OpenProblems.Solutions.TbeOp3608
