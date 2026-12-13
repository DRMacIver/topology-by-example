/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Rows
public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Control
import Mathlib.Topology.TietzeExtension

/-!
# Missing countable projections of a dense zero-dimensional subspace

A connected family starting at one member of the subspace and ending beyond a
clopen separator cannot be entirely represented, even after projecting to
a suitable countable set. For functions on our row set, we vary a single
evaluation by changing the point of the cube at which an extension is evaluated.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

/-- A connected family crossing a clopen separation must miss some projection. -/
theorem missing_projection {J E T : Type} [TopologicalSpace E] [ZeroDimensionalSpace E]
    [TopologicalSpace T] [PreconnectedSpace T]
    {ρ : E → J → ℝ} (hr : IsInducing ρ) (hd : DenseRange ρ)
    (f : E) (p : J) (hf : ρ f p < 1)
    {G : T → J → ℝ} (hg : Continuous G) (a b : T)
    (ha : G a = ρ f) (hb : 1 < G b p) :
    ∃ (D : Set J) (t : T), D.Countable ∧ ∀ y, ¬EqOn (ρ y) (G t) D := by
  classical
  obtain ⟨C, hc, hfc, hc'⟩ :=
    isTopologicalBasis_isClopen.exists_subset_of_mem_open
      (show f ∈ {y | ρ y p < 1} from hf)
      (isOpen_lt ((continuous_apply p).comp hr.continuous) continuous_const)
  have hcl : IsClopen C := hc
  let u := C.indicator (fun _ ↦ (1 : ℝ))
  have hu : Continuous u := hcl.continuous_indicator continuous_const
  obtain ⟨D, hD, h⟩ := exists_controls hr hd hu
  by_contra! hno
  choose v hv using fun t ↦ hno (insert p D) t (hD.insert p)
  have hv' (t) : EqOn (ρ (v t)) (G t) D := (hv t).mono (subset_insert _ _)
  have hcv := h.comp v hg hv'
  let W := v ⁻¹' C
  have hw : IsClopen W := by
    have he : W = (u ∘ v) ⁻¹' {1} := by
      ext t
      simp [W, u, Set.indicator]
    have he' : W = (u ∘ v) ⁻¹' {0}ᶜ := by
      ext t
      simp [W, u, Set.indicator]
    exact ⟨he ▸ isClosed_singleton.preimage hcv,
      he' ▸ isClosed_singleton.isOpen_compl.preimage hcv⟩
  have haw : a ∈ W := by
    have eq : u (v a) = u f := h.eq (ha ▸ hv' a)
    by_contra hna
    simp [u, indicator_of_notMem (show v a ∉ C from hna), hfc] at eq
  have hbw : v b ∈ C := show b ∈ W by rw [hw.eq_univ ⟨a, haw⟩]; trivial
  have hlt : ρ (v b) p < 1 := hc' hbw
  rw [hv b (mem_insert p D)] at hlt
  exact hb.asymm hlt

/-- Evaluating the members of a dense family in Cₚ(X) gives a dense subspace of ℝˣ.
Finite prescriptions extend from finite closed subsets of the ambient cube. -/
theorem dense_evaluations {X : Set Cube} {D : Set (CpSpace X)} (hd : Dense D) :
    DenseRange (fun f : D ↦ (f.val.val : X → ℝ)) := by
  let j := fun f : CpSpace X ↦ (f.val : X → ℝ)
  have hj : DenseRange j := by
    refine denseRange_of_finite j fun F z ↦ ?_
    let e : F → Cube := fun x ↦ x.val.val
    have he : IsClosedEmbedding e :=
      continuous_of_discreteTopology.isClosedEmbedding
        (fun _ _ h ↦ Subtype.ext (Subtype.ext h))
    obtain ⟨g, hg⟩ := ContinuousMap.exists_extension' he
      (⟨fun x ↦ z x.val, continuous_of_discreteTopology⟩ : C(F, ℝ))
    refine ⟨⟨fun x ↦ g x.val, g.continuous.comp continuous_subtypeVal⟩, fun x hx ↦ ?_⟩
    exact congrFun hg ⟨x, hx⟩
  exact hj.comp hd.denseRange_subtypeVal continuous_subtypeVal

/-- Extend a continuous function on the row set, retaining countable support. -/
theorem extend_rows {x : Index → Cube} (h : FullRows x) (f : CpSpace (range x)) :
    ∃ (F : Set Index) (H : Cube → ℝ), F.Countable ∧ Continuous H ∧
      (∀ j, H (x j) = f.val (rangeFactorization x j)) ∧
      ∀ u v, EqOn u v F → H u = H v := by
  have hall : ∀ S : Set Index, S.Countable → ∀ z : Cube,
      ∃ r : range x, EqOn r.val z S := by
    intro S hs z
    obtain ⟨a, ha⟩ := h S hs z
    exact ⟨rangeFactorization x a, ha⟩
  have hd : DenseRange (Subtype.val : range x → Cube) :=
    denseRange_of_finite _ fun F ↦ hall F F.finite_toSet.countable
  obtain ⟨F, H, hF, hc, he, hr⟩ := exists_extension IsInducing.subtypeVal hd hall f.property
  exact ⟨F, H, hF, hc, fun j ↦ he (rangeFactorization x j), hr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
