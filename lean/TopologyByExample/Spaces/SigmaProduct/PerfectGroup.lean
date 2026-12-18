/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SparseTwin017
public import TopologyByExample.Theorems.CompactnessVariants
import Mathlib.Tactic.TypeStar

/-!
# Dense pseudocompact subgroups of the Σ-product of a finite perfect group

Let `F` be a finite discrete group and `sigmaProduct ι F` the countably supported elements of
`ι → F`. A dense pseudocompact subgroup realizes every countable coordinate pattern of the
group (`exists_match`): its projection onto countably many coordinates is pseudocompact in a
second countable metrizable space, hence compact and closed.

Given two elements, first match the first element on the support of the second, then match the
second on the support of the first match. The resulting commutator is exactly the original one
(`commutator_mem`). When `F` is perfect, the subgroup therefore contains every diagonal copy of
`F` on a countable set of coordinates, and finiteness of `F` gives the whole group
(`eq_univ_of_dense_pseudocompact`): the Σ-product of a finite discrete perfect group has no
proper dense pseudocompact subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter TopologicalSpace
open scoped commutatorElement

namespace TopologyByExample.SigmaProduct

variable {ι F : Type*} [Group F] [TopologicalSpace F] [Finite F] [DiscreteTopology F]

/-- Projecting a dense pseudocompact subspace onto countably many coordinates yields
the entire projection. Its image is pseudocompact in a second countable metrizable
space, hence compact and closed. -/
theorem exists_match {D : Set (sigmaProduct ι F)} (hd : Dense D) (hp : PseudocompactSpace D)
    {s : Set ι} (hs : s.Countable) (g : sigmaProduct ι F) :
    ∃ x ∈ D, ∀ i ∈ s, x.val i = g.val i := by
  have : Countable s := hs
  let p : sigmaProduct ι F → (s → F) := fun x i ↦ x.val i.val
  have pc : Continuous p := continuous_pi fun i ↦
    (continuous_apply i.val).comp continuous_subtypeVal
  let q : D → (s → F) := p ∘ Subtype.val
  have qc : Continuous q := pc.comp continuous_subtypeVal
  have : PseudocompactSpace (range q) :=
    PseudocompactSpace.of_surjective qc.rangeFactorization rangeFactorization_surjective
  have : CountablyCompactSpace (range q) :=
    countablyCompactSpace_of_limitPointCompact
      limitPointCompact_of_normalSpace_of_pseudocompactSpace
  have hc : IsCompact (range q) := isCompact_iff_compactSpace.mpr LindelofSpace.compactSpace
  have hg : p g ∈ range q :=
    hd.denseRange_subtypeVal.induction_on (p := fun x ↦ p x ∈ range q) g
      (hc.isClosed.preimage pc) (fun x ↦ mem_range_self x)
  obtain ⟨x, hx⟩ := hg
  exact ⟨x.val, x.property, fun i hi ↦ congrFun hx ⟨i, hi⟩⟩

/-- Matching twice suffices to recover any commutator exactly. The coordinates for
the second match depend on the element obtained in the first match. -/
theorem commutator_mem {H : Subgroup (sigmaProduct ι F)} (hd : Dense (H : Set (sigmaProduct ι F)))
    (hp : PseudocompactSpace H) (a b : sigmaProduct ι F) : ⁅a, b⁆ ∈ H := by
  obtain ⟨x, hx, hxa⟩ := exists_match hd hp (s := mulSupport b.val) b.property a
  obtain ⟨y, hy, hyb⟩ := exists_match hd hp (s := mulSupport x.val) x.property b
  have he : ⁅x, y⁆ = ⁅a, b⁆ := by
    apply Subtype.ext
    funext i
    change ⁅x.val i, y.val i⁆ = ⁅a.val i, b.val i⁆
    calc
      _ = ⁅x.val i, b.val i⁆ := by
        by_cases h : x.val i = 1
        · simp [h]
        · rw [hyb i h]
      _ = _ := by
        by_cases h : b.val i = 1
        · simp [h]
        · rw [hxa i h]
  rw [← he, commutatorElement_def]
  exact H.mul_mem (H.mul_mem (H.mul_mem hx hy) (H.inv_mem hx)) (H.inv_mem hy)

omit [TopologicalSpace F] [Finite F] [DiscreteTopology F] in
/-- For perfect factors, a subgroup containing all commutators contains each copy
of the factor supported diagonally on a countable set. -/
theorem diagonalOn_mem (hF : commutator F = ⊤) {H : Subgroup (sigmaProduct ι F)}
    (hc : ∀ a b : sigmaProduct ι F, ⁅a, b⁆ ∈ H) {s : Set ι} (hs : s.Countable) (t : F) :
    diagonalOn hs t ∈ H := by
  have hle : commutator F ≤ H.comap (diagonalOn hs) := by
    rw [commutator_eq_closure, Subgroup.closure_le]
    intro c h
    obtain ⟨a, b, rfl⟩ := mem_commutatorSet_iff.mp h
    rw [SetLike.mem_coe, Subgroup.mem_comap, map_commutatorElement]
    exact hc _ _
  rw [hF] at hle
  exact hle (Subgroup.mem_top t)

omit [TopologicalSpace F] [Finite F] [DiscreteTopology F] in
/-- A function with only finitely many values is a product of finitely many diagonal
elements. At each step remove the coordinates having one specified nonidentity value. -/
theorem mem_of_diagonalOn {H : Subgroup (sigmaProduct ι F)}
    (hd : ∀ {s : Set ι} (hs : s.Countable) (t : F), diagonalOn hs t ∈ H)
    {T : Set F} (hT : T.Finite) (g : sigmaProduct ι F)
    (hg : ∀ i, g.val i ≠ 1 → g.val i ∈ T) : g ∈ H := by
  induction T, hT using Set.Finite.induction_on generalizing g with
  | empty =>
    have he : g = 1 := Subtype.ext (funext fun i ↦ not_not.mp (fun h ↦ hg i h))
    exact he.symm ▸ H.one_mem
  | @insert a T _ _ ih =>
    let s := {i | g.val i = a} ∩ mulSupport g.val
    have hs : s.Countable := (show (mulSupport g.val).Countable from g.property).mono
      inter_subset_right
    let d := diagonalOn hs a
    have hm : d⁻¹ * g ∈ H := by
      apply ih
      intro i hi
      change (s.mulIndicator (fun _ ↦ a) i)⁻¹ * g.val i ≠ 1 at hi
      change (s.mulIndicator (fun _ ↦ a) i)⁻¹ * g.val i ∈ T
      by_cases h : i ∈ s
      · have he : g.val i = a := h.1
        simp [mulIndicator_of_mem h, he] at hi
      · simp only [mulIndicator_of_notMem h, inv_one, one_mul] at hi ⊢
        exact (mem_insert_iff.mp (hg i hi)).resolve_left (fun he ↦ h ⟨he, hi⟩)
    simpa only [d, mul_inv_cancel_left] using H.mul_mem (hd hs a) hm

/-- The countable-support subgroup of any power of a finite discrete perfect group
has no proper dense pseudocompact subgroup. -/
theorem eq_univ_of_dense_pseudocompact (hF : commutator F = ⊤) {H : Subgroup (sigmaProduct ι F)}
    (hd : Dense (H : Set (sigmaProduct ι F))) (hp : PseudocompactSpace H) :
    (H : Set (sigmaProduct ι F)) = univ := by
  refine eq_univ_of_forall fun g ↦ ?_
  exact mem_of_diagonalOn (diagonalOn_mem hF (commutator_mem hd hp)) (finite_univ) g
    (fun _ _ ↦ mem_univ _)

end TopologyByExample.SigmaProduct
