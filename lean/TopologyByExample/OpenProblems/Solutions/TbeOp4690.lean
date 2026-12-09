/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Theorems.ArcPathTools
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.LocallyFinite

/-!
# Universal maps on finite graphs

The intermediate value theorem characterizes universal maps from a connected
space to the interval. The real coordinate of a circle, rescaled to the
interval, supplies an example in which the domain contains a simple closed curve.
For the target assertion of the same problem, we prove that an embedded circle
in any finite graph is a retract. On each edge the inverse circle coordinate
omits a point of the circle, even after we prescribe a common value at the
vertices outside the circle. In a chart it extends by the Tietze extension
theorem, and the extensions agree at the vertices.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Function
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4690

open PearlTopologyProceedings1

/-- The finite closed arc cover used in Pearl's graph question. -/
abbrev FiniteGraph (Z : Type) [TopologicalSpace Z] : Prop :=
  IsMetricContinuum Z ∧ ∃ (m : ℕ) (A : Fin m → Set Z),
    (∀ i, Nonempty (↥(A i) ≃ₜ unitInterval)) ∧ (⋃ i, A i) = univ ∧
    ∀ i j, i ≠ j → (A i ∩ A j).Finite

/-- A continuous map from a connected space to the unit interval is universal
exactly when it is surjective. -/
theorem universal_iff_surjective {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    {f : X → unitInterval} (hf : Continuous f) : IsUniversalMap f ↔ Surjective f := by
  constructor
  · exact fun h y ↦ h.2 (fun _ ↦ y) continuous_const
  · intro hs
    obtain ⟨a, ha⟩ := hs 0
    obtain ⟨b, hb⟩ := hs 1
    exact ⟨hf, fun g hg ↦ intermediate_value_univ₂ hf hg (by rw [ha]; exact bot_le)
      (by rw [hb]; exact le_top)⟩

private theorem circle_finiteGraph : FiniteGraph Circle := by
  have hn := (Circle.neg_ne_self (1 : Circle)).symm
  let : Nontrivial Circle := ⟨⟨_, _, hn⟩⟩
  let A : Fin 2 → Set Circle := ![range (Circle.path 1 (-1)), range (Circle.path (-1) 1)]
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    2, A, ?_, ?_, ?_⟩
  · intro i
    fin_cases i
    · exact ⟨((Circle.path 1 (-1)).continuous.isClosedEmbedding
        (Circle.path_injective_of_ne hn)).isEmbedding.toHomeomorph.symm⟩
    · exact ⟨((Circle.path (-1) 1).continuous.isClosedEmbedding
        (Circle.path_injective_of_ne hn.symm)).isEmbedding.toHomeomorph.symm⟩
  · apply eq_univ_of_forall
    intro z
    have hz : z ∈ range (Circle.path 1 (-1)) ∪ range (Circle.path (-1) 1) := by
      rw [Circle.range_path_union_range_path hn]; trivial
    exact hz.elim (fun h ↦ mem_iUnion.2 ⟨0, h⟩) (fun h ↦ mem_iUnion.2 ⟨1, h⟩)
  · intro i j hij
    fin_cases i <;> fin_cases j <;> try exact (hij rfl).elim
    · change (range (Circle.path 1 (-1)) ∩ range (Circle.path (-1) 1)).Finite
      rw [Circle.range_path_inter_range_path hn]
      exact Set.toFinite _
    · change (range (Circle.path (-1) 1) ∩ range (Circle.path 1 (-1))).Finite
      rw [Circle.range_path_inter_range_path hn.symm]
      exact Set.toFinite _

private theorem interval_finiteGraph : FiniteGraph unitInterval := by
  exact ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    1, fun _ ↦ univ, fun _ ↦ ⟨Homeomorph.Set.univ _⟩,
    eq_univ_of_forall (fun _ ↦ mem_iUnion.2 ⟨0, trivial⟩), fun i j h ↦
      (h (Subsingleton.elim i j)).elim⟩

/-- The circle admits a universal map onto the interval. -/
theorem proved : PearlG32UniversalMapFromNonTreeGraphToGraph := by
  let f (z : Circle) : unitInterval := ⟨((z : ℂ).re + 1) / 2, by
    have h : |(z : ℂ).re| ≤ 1 := by simpa using Complex.abs_re_le_norm (z : ℂ)
    obtain ⟨hl, hu⟩ := abs_le.mp h
    constructor <;> linarith⟩
  have hf : Continuous f := by fun_prop
  have ha : f (-1) = 0 := Subtype.ext (by norm_num [f])
  have hb : f 1 = 1 := Subtype.ext (by norm_num [f])
  refine ⟨Circle, unitInterval, inferInstance, inferInstance, f, circle_finiteGraph,
    interval_finiteGraph, ⟨id, .id⟩, (universal_iff_surjective hf).2 ?_⟩
  intro y
  exact intermediate_value_univ (-1) 1 hf (by rw [ha, hb]; exact ⟨bot_le, le_top⟩)

/-- A continuous function on a closed subset of a normal space extends to the
circle if its image omits one circle point. -/
private theorem extend_omitting {X : Type} [TopologicalSpace X] [NormalSpace X]
    {K : Set X} (hK : IsClosed K) (f : X → Circle) (hf : ContinuousOn f K)
    (q : Circle) (hq : ∀ x ∈ K, f x ≠ q) :
    ∃ g : C(X, Circle), EqOn g f K := by
  obtain ⟨e, he⟩ := circle_chart_at_infinity q
  let chart (t : ℝ) := e (t : OnePoint ℝ)
  have hem : IsEmbedding chart := e.isEmbedding.comp OnePoint.isOpenEmbedding_coe.isEmbedding
  have hmem (x : K) : f x ∈ range chart := by
    have hne : e.symm (f x) ≠ ∞ := fun h ↦ hq x x.property (by rw [← he, ← h]; simp)
    obtain ⟨t, ht⟩ := OnePoint.ne_infty_iff_exists.mp hne
    exact ⟨t, by simp [chart, ht]⟩
  let lift : C(K, ℝ) :=
    ⟨fun x ↦ hem.toHomeomorph.symm ⟨f x, hmem x⟩,
      hem.toHomeomorph.symm.continuous.comp (continuousOn_iff_continuous_domRestrict.1 hf
        |>.subtype_mk _)⟩
  obtain ⟨b, hb⟩ := lift.exists_restrict_eq hK
  refine ⟨⟨chart ∘ b, hem.continuous.comp b.continuous⟩, fun x hx ↦ ?_⟩
  have hbx := DFunLike.congr_fun hb (⟨x, hx⟩ : K)
  change chart (b x) = f x
  change b x = lift ⟨x, hx⟩ at hbx
  rw [hbx]
  exact congrArg Subtype.val (hem.toHomeomorph.apply_symm_apply ⟨f x, hmem ⟨x, hx⟩⟩)

/-- Every embedded circle in a finite graph is a retract. -/
theorem circle_retraction {G : Type} [TopologicalSpace G] (hG : FiniteGraph G)
    (c : Circle → G) (hc : IsEmbedding c) :
    ∃ r : C(G, Circle), LeftInverse r c := by
  classical
  obtain ⟨hcon, m, A, hA, hcover, hmeet⟩ := hG
  have : T2Space G := hcon.1.2.2.2
  have : TopologicalSpace.MetrizableSpace G := hcon.2
  let e (i) := (hA i).some
  have hclosed (i) : IsClosed (A i) :=
    (isCompact_iff_compactSpace.2 (e i).symm.compactSpace).isClosed
  have homit (i) : ∃ z, c z ∉ A i := by
    by_contra! h
    let k (z : Circle) : A i := ⟨c z, h z⟩
    have hk : Continuous k := hc.continuous.subtype_mk _
    have hki : Injective k := fun _ _ he ↦ hc.injective (congrArg Subtype.val he)
    exact Circle.not_injective_of_continuous (fun z ↦ (e i (k z) : ℝ))
      (continuous_subtypeVal.comp ((e i).continuous.comp hk))
      (Subtype.val_injective.comp ((e i).injective.comp hki))
  choose q hq using homit
  let : Infinite Circle := Circle.infinite
  obtain ⟨p, hp⟩ := (finite_range q).exists_notMem
  let V := ⋃ i, ⋃ j, if i = j then ∅ else A i ∩ A j
  have hV : V.Finite := finite_iUnion fun i ↦ finite_iUnion fun j ↦ by
    split_ifs with h
    · exact finite_empty
    · exact hmeet i j h
  let S := range c
  have hS : IsClosed S := (isCompact_range hc.continuous).isClosed
  let f (x : G) := if h : x ∈ S then hc.toHomeomorph.symm ⟨x, h⟩ else p
  have hfc (z) : f (c z) = z := by
    have h : c z ∈ S := mem_range_self z
    simp only [f, dite_eq_left h]
    exact hc.toHomeomorph_symm_apply z
  have hfS : ContinuousOn f S := by
    apply continuousOn_iff_continuous_domRestrict.2
    apply hc.toHomeomorph.symm.continuous.congr
    intro x
    change _ = f x
    simp only [f, dite_eq_left (show (x : G) ∈ S from x.property)]
  let K := S ∪ (V \ S)
  have hK : IsClosed K := hS.union (hV.sdiff).isClosed
  have hfK : ContinuousOn f K :=
    hfS.union_of_isClosed (continuousOn_const.congr fun x hx ↦ dite_eq_right hx.2)
      hS hV.sdiff.isClosed
  have hedge (i) : ∃ b : C(G, Circle), EqOn b f (A i ∩ K) := by
    refine extend_omitting ((hclosed i).inter hK) f (hfK.mono inter_subset_right) (q i) ?_
    rintro x ⟨hx, _⟩ heq
    by_cases hxs : x ∈ S
    · obtain ⟨z, rfl⟩ := hxs
      rw [hfc z] at heq
      exact hq i (heq ▸ hx)
    · have hpx : p = q i := (dite_eq_right hxs : f x = p).symm.trans heq
      exact hp ⟨i, hpx.symm⟩
  choose b hb using hedge
  let F (i) (x : A i) := b i x
  have agree : ∀ i j (x : G) (hi : x ∈ A i) (hj : x ∈ A j),
      F i ⟨x, hi⟩ = F j ⟨x, hj⟩ := by
    intro i j x hi hj
    by_cases hij : i = j
    · subst j; rfl
    have hxV : x ∈ V := mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨j, by simpa [hij] using And.intro hi hj⟩⟩
    have hxK : x ∈ K := (em (x ∈ S)).imp_right fun hn ↦ ⟨hxV, hn⟩
    exact (hb i ⟨hi, hxK⟩).trans (hb j ⟨hj, hxK⟩).symm
  let r := liftCover A F agree hcover
  have hr (i) : EqOn r (b i) (A i) := fun _ hx ↦ liftCover_of_mem hx
  refine ⟨⟨r, (locallyFinite_of_finite A).continuous hcover hclosed
    (fun i ↦ (b i).continuous.continuousOn.congr (hr i))⟩, fun z ↦ ?_⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.1 hcover (c z)
  exact (hr i hi).trans ((hb i ⟨hi, Or.inl (mem_range_self z)⟩).trans (hfc z))

/-- The target of a universal map, if a finite graph, contains no simple closed
curve. This is the second assertion in the printed problem G32. -/
theorem universal_graph_target_has_no_circle {X G : Type} [TopologicalSpace X]
    [TopologicalSpace G] (hG : FiniteGraph G) {f : X → G} (hf : IsUniversalMap f)
    (c : Circle → G) : ¬ IsEmbedding c := by
  intro hc
  obtain ⟨r, hr⟩ := circle_retraction hG c hc
  obtain ⟨x, hx⟩ := hf.2 (fun x ↦ c (-r (f x)))
    (hc.continuous.comp ((r.continuous.comp hf.1).neg))
  exact Circle.neg_ne_self (r (f x)) ((hr _).symm.trans (congrArg r hx.symm))

end TopologyByExample.OpenProblems.Solutions.TbeOp4690
