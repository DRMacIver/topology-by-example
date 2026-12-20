/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerPlane
public import TopologyByExample.Spaces.CWPowerClasses
public import TopologyByExample.Spaces.CWPowerShuffleBase
import Mathlib.Topology.UrysohnsLemma

/-!
# Detecting a cocycle by a based cycle on the projective line

The vertices of a finite singular chain lie in a single punctured sphere.
Contract them to the basepoint by a homotopy stationary near the puncture.
The resulting chain represents the original homology class.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWPower

open ComplexPlane Convexity Set
open scoped unitInterval

/-- Run a contraction at variable speed so it extends by the identity to the ambient space. -/
private theorem contract_inside {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    {s U : Set X} (hs : IsCompact s) (hu : IsOpen U) (hsu : s ⊆ U)
    [ContractibleSpace U] {o : X} (ho : o ∈ U) :
    ∃ f : C(X, X), (ContinuousMap.id X).Homotopic f ∧ ∀ x ∈ s, f x = o := by
  classical
  obtain ⟨y, hy⟩ := id_nullhomotopic U
  obtain ⟨H⟩ := hy.trans (ContinuousMap.homotopic_const_iff.mpr
    (PathConnectedSpace.joined y (⟨o, ho⟩ : U)))
  obtain ⟨K, _, hk, hsk, hku⟩ := exists_compact_closed_between hs hu hsu
  obtain ⟨b, hb, hb', hI⟩ := exists_continuous_zero_one_of_isCompact' hs
    isOpen_interior.isClosed_compl (disjoint_compl_right_iff_subset.mpr hsk)
  let ρ : C(X, I) := ⟨fun x ↦ ⟨b x, hI x⟩, b.continuous.subtype_mk _⟩
  let G (z : I × X) : X :=
    if h : z.2 ∈ U then (H (z.1 * ρ z.2, ⟨z.2, h⟩)).val else z.2
  have hc : Continuous G := by
    have hcov : Prod.snd ⁻¹' K ∪ Prod.snd ⁻¹' (interior K)ᶜ = (univ : Set (I × X)) := by
      rw [← preimage_union, show K ∪ (interior K)ᶜ = univ from
        eq_univ_of_forall fun _ ↦ or_iff_not_imp_right.mpr fun h ↦ interior_subset (not_not.mp h)]
      rfl
    rw [← continuousOn_univ, ← hcov]
    refine ContinuousOn.union_of_isClosed ?_ ?_ (hk.preimage continuous_snd)
      (isOpen_interior.isClosed_compl.preimage continuous_snd)
    · apply continuousOn_iff_continuous_domRestrict.mpr
      let φ (z : (Prod.snd ⁻¹' K : Set (I × X))) : I × U :=
        (z.val.1 * ρ z.val.2, ⟨z.val.2, hku z.property⟩)
      have hφ : Continuous φ := by unfold φ; fun_prop
      refine (continuous_subtypeVal.comp (H.continuous.comp hφ)).congr fun z ↦ ?_
      change (H (φ z)).val = G z.val
      rw [show G z.val = _ from dite_eq_left (hku z.property)]
    · refine continuous_snd.continuousOn.congr fun z hz ↦ ?_
      have hρ : ρ z.2 = 0 := Subtype.ext (hb hz)
      unfold G
      split
      · rw [hρ, mul_zero, H.apply_zero]
        rfl
      rfl
  let f : C(X, X) := ⟨fun x ↦ G (1, x), hc.comp (continuous_const.prodMk continuous_id)⟩
  refine ⟨f, ⟨⟨⟨G, hc⟩, fun x ↦ ?_, fun _ ↦ rfl⟩⟩, fun x hx ↦ ?_⟩
  · change G (0, x) = x
    unfold G
    split
    · rw [zero_mul, H.apply_zero]
      rfl
    rfl
  · have hρ : ρ x = 1 := Subtype.ext (hb' hx)
    change G (1, x) = o
    simp [G, hsu hx, hρ]

private theorem contract_vertices (s : Set Line) (hs : s.Finite) (o : Line) :
    ∃ f : C(Line, Line), (ContinuousMap.id Line).Homotopic f ∧ ∀ x ∈ s, f x = o := by
  obtain ⟨e⟩ := line_sphere
  have := e.isEmbedding.t2Space
  have := line_compact
  have : Infinite Line := Infinite.of_injective _
    ((OnePoint.equivProjectivization ℂ).injective.comp OnePoint.coe_injective)
  obtain ⟨p, hp⟩ := (hs.insert o).exists_notMem
  let U : Set Line := {p}ᶜ
  let V : Set (EuclSphere 2) := {e p}ᶜ
  let g : U ≃ₜ V := e.subtype (fun x ↦ not_congr e.injective.eq_iff.symm)
  have hn : ‖(e p).val‖ = 1 := mem_sphere_zero_iff_norm.mp (e p).property
  have : ContractibleSpace U :=
    (g.trans ((stereographic hn).toHomeomorphSourceTarget.trans
      (Homeomorph.Set.univ _))).contractibleSpace
  exact contract_inside hs.isCompact isOpen_compl_singleton
    (fun x hx h ↦ hp (Or.inr ((show x = p from h) ▸ hx)))
    (fun h ↦ hp (Or.inl (show o = p from h).symm))

open OpenProblems.Solutions.HSpaceObstruction

private theorem eval_fixed {X : Type} [TopologicalSpace X] {n : ℕ}
    (a : Co X (n + 1)) (ha : δ a = 0) (z : Chains X (n + 1)) (hz : concreteBoundary F X n z = 0)
    {f : C(X, X)} (hf : (ContinuousMap.id X).Homotopic f) :
    a (concreteMapChain F f (n + 1) z) = a z := by
  have h : δ (pull f a) = 0 := by simp [ha]
  have he : cls (pull f a) h = cls a ha := by
    rw [cls_pull _ _ ha, ← singularHomologyMap_congr_homotopic F hf, singularHomologyMap_id]
    rfl
  have hd : bd (inc (n + 1) z) = 0 := by simp [hz]
  have hv := cls_eval (pull f a) h (inc (n + 1) z) hd (by simp)
  rw [he, cls_eval a ha _ hd (by simp)] at hv
  simpa [pull] using hv.symm

/-- A non-exact degree-two cocycle on the projective line is detected by a cycle
whose vertices all map to any prescribed basepoint. -/
public theorem based_cycle {o : Line} (a : Co Line 2) (ha : δ a = 0) (ne : ¬Exact a) :
    ∃ z : Chains Line 2, concreteBoundary F Line 1 z = 0 ∧ a z = 1 ∧
      ∀ s ∈ z.support, Based o s := by
  classical
  obtain ⟨z, hz, hv⟩ := (not_exact_iff a).mp ne
  let v (p : ↥z.support × Fin 3) : Line := p.1.val (StdSimplex.single p.2)
  obtain ⟨f, hf, he⟩ := contract_vertices (range v) (finite_range v) o
  refine ⟨concreteMapChain F f 2 z, ?_, (eval_fixed a ha z hz hf).trans hv, ?_⟩
  · rw [← LinearMap.comp_apply, concreteBoundary_comp_mapChain, LinearMap.comp_apply, hz, map_zero]
  · intro t ht
    obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp
      (Finsupp.mapDomain_support (f := fun s ↦ f.comp s) (s := z) ht)
    exact fun i ↦ he _ ⟨(⟨s, hs⟩, i), rfl⟩

end TopologyByExample.CWPower
