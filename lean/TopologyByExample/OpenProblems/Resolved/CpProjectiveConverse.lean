/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpProjectiveProjection
import TopologyByExample.OpenProblems.Resolved.CpProjectiveComplete
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems

/-!
# Countable coordinates for open images

Use Deklan Webster's support lemma for open sets in products to control
the preimages of a countable basis of the target. Every continuous map
into a second-countable Hausdorff space factors through projection onto
the resulting countable set of coordinates. If all countable projections
are full, the intermediate space is Polish and the induced map remains
open whenever the original map is open.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpProjective

open TkachukCpOpenProblems

variable {I X M : Type} [TopologicalSpace X] {e : X → I → ℝ}

omit [TopologicalSpace X] in
private theorem dense (h : Full e) : DenseRange e := by
  refine dense_iff_inter_open.mpr fun U hu ⟨z, hz⟩ ↦ ?_
  obtain ⟨S, u, hU, hS⟩ := isOpen_pi_iff.mp hu z hz
  obtain ⟨x, hx⟩ := h _ S.countable_toSet (fun i ↦ z i.val)
  refine ⟨e x, hS (fun i hi ↦ ?_), x, rfl⟩
  rw [show e x i = z i from congrFun hx ⟨i, hi⟩]
  exact (hU i hi).2

private theorem support [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
    (he : IsInducing e) (hd : DenseRange e) {f : X → M} (hf : Continuous f) :
    ∃ A : Set I, A.Countable ∧ ∀ x y, project e A x = project e A y → f x = f y := by
  classical
  let B := ↥(countableBasis M)
  have : Countable B := (countable_countableBasis M).to_subtype
  choose U hu hU using fun V : B ↦ he.isOpen_iff.mp
    ((isOpen_of_mem_countableBasis V.property).preimage hf)
  choose D hc hD using fun V ↦ Solutions.TbeOp0838.support_open (hu V)
  refine ⟨⋃ V, D V, countable_iUnion hc, fun x y hxy ↦ ?_⟩
  by_contra hn
  obtain ⟨P, Q, hp, hq, hxp, hyq, hdis⟩ := t2_separation hn
  obtain ⟨V, hv, hxv, hvp⟩ := (isBasis_countableBasis M).exists_subset_of_mem_open hxp hp
  let v : B := ⟨V, hv⟩
  have hx : e x ∈ U v := by rw [← mem_preimage, hU v]; exact hxv
  have hy : e y ∈ closure (U v) :=
    hD v _ hx _ fun i hi ↦ (congrFun hxy ⟨i, mem_iUnion.mpr ⟨v, hi⟩⟩).symm
  have hy' : y ∈ closure (e ⁻¹' U v) := by
    rw [he.closure_eq_preimage_closure_image]
    exact closure_minimal (hd.subset_closure_image_preimage_of_isOpen (hu v)) isClosed_closure hy
  rw [hU v] at hy'
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy' _ (hq.preimage hf) hyq
  exact disjoint_left.mp hdis (hvp hz') hz

/-- A subspace of a real power projecting onto every countable subproduct is
projectively complete. -/
public theorem projective (he : IsInducing e) (h : Full e) : IsProjectivelyComplete X := by
  intro M _ f _ _ hc ho hs
  obtain ⟨A, ha, hA⟩ := support he (dense h) hc
  have := ha.to_subtype
  choose s hs' using h A ha
  let g := f ∘ s
  have eq : g ∘ project e A = f := funext fun x ↦ hA _ x (hs' _)
  have cp := continuous_project he.continuous A
  have cg : Continuous g := by
    apply ((isOpenMap_project he h ha).isQuotientMap cp (h A ha)).continuous_iff.mpr
    rwa [eq]
  have og : IsOpenMap g := by
    intro U hu
    rw [← image_preimage_eq U (h A ha), ← image_comp, eq]
    exact ho _ (hu.preimage cp)
  have sg : Surjective g := by
    intro y
    obtain ⟨x, rfl⟩ := hs y
    exact ⟨project e A x, congrFun eq x⟩
  exact complete_image cg og sg

end TopologyByExample.OpenProblems.Resolved.CpProjective
