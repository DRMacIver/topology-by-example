/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.Topology.MetricSpace.HausdorffDimension
import Mathlib.Topology.TietzeExtension
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph

/-!
# Euclidean embeddings of topological manifolds

We separate pairs of compact chart pieces by a Baire category argument.
The smooth approximations take place in the model space alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.LocalModels

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

private abbrev Rn (n : ℕ) := Fin n → ℝ

private def Patch (n : ℕ) (A : Set X) : Prop :=
  IsCompact A ∧ ∃ i : A → Rn n, Continuous i ∧ Function.Injective i

private theorem smoothOnPatch {A : Set X} (h : Patch n A) (f : C(X, Rn (n + n + 1)))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (i : A → Rn n) (g : Rn n → Rn (n + n + 1)), Continuous i ∧ Differentiable ℝ g ∧
      ∀ x : A, dist (g (i x)) (f x) < ε := by
  obtain ⟨hc, i, hi, hinj⟩ := h
  let := isCompact_iff_compactSpace.mp hc
  obtain ⟨F, hF⟩ := (f.restrict A).exists_extension' (hi.isClosedEmbedding hinj)
  obtain ⟨g, hg, hgf, -⟩ :=
    F.continuous.exists_contDiff_approx 1 continuous_const (fun _ ↦ hε)
  refine ⟨i, g, hi, hg.differentiable (by simp), fun x ↦ ?_⟩
  have hx : F (i x) = f x := congrFun hF x
  exact hx ▸ hgf (i x)

private def separates (m : ℕ) (A B : Set X) : Set C(X, Rn m) :=
  {f | Disjoint (f '' A) (f '' B)}

private theorem open_separates (m : ℕ) {A B : Set X} (hA : IsCompact A) (hB : IsCompact B) :
    IsOpen (separates m A B) := by
  refine isOpen_iff_mem_nhds.mpr fun f hf ↦ ?_
  obtain ⟨U, V, ho, ho', hU, hV, hd⟩ :=
    SeparatedNhds.of_isCompact_isCompact (hA.image f.continuous) (hB.image f.continuous) hf
  filter_upwards [(ContinuousMap.isOpen_setOfPred_mapsTo hA ho).mem_nhds
    (show MapsTo f A U from mapsTo_iff_image_subset.mpr hU),
    (ContinuousMap.isOpen_setOfPred_mapsTo hB ho').mem_nhds
      (show MapsTo f B V from mapsTo_iff_image_subset.mpr hV)] with g hg hg'
  exact hd.mono (mapsTo_iff_image_subset.mp hg) (mapsTo_iff_image_subset.mp hg')

private theorem dense_separates [CompactSpace X] [T2Space X] {A B : Set X}
    (hA : Patch n A) (hB : Patch n B) (hd : Disjoint A B) :
    Dense (separates (n + n + 1) A B) := by
  refine Metric.dense_iff.mpr fun f ε hε ↦ ?_
  obtain ⟨i, g, hi, hg, hgf⟩ := smoothOnPatch hA f (half_pos hε)
  obtain ⟨j, h, hj, hh, hhf⟩ := smoothOnPatch hB f (half_pos hε)
  have hdif : Differentiable ℝ (fun p : Rn n × Rn n ↦ h p.2 - g p.1) :=
    (hh.comp differentiable_snd).sub (hg.comp differentiable_fst)
  have hdim : Module.finrank ℝ (Rn n × Rn n) < Module.finrank ℝ (Rn (n + n + 1)) := by
    simp [Rn, Module.finrank_prod]
  obtain ⟨v, hv, hv'⟩ := Metric.dense_iff.mp
    (hdif.dense_compl_range_of_finrank_lt_finrank hdim) 0 _ (half_pos hε)
  let := isCompact_iff_compactSpace.mp hA.1
  let := isCompact_iff_compactSpace.mp hB.1
  let e : A ⊕ B → X := Sum.elim Subtype.val Subtype.val
  have he : IsClosedEmbedding e := by
    refine Continuous.isClosedEmbedding (continuous_sum_dom.mpr
      ⟨continuous_subtypeVal, continuous_subtypeVal⟩) (Sum.elim_injective.mpr
        ⟨Subtype.val_injective, Subtype.val_injective, fun a b hab ↦ ?_⟩)
    exact disjoint_left.mp hd a.property (hab.symm ▸ b.property)
  let δ : C(A ⊕ B, Rn (n + n + 1)) :=
    ⟨Sum.elim (fun x ↦ g (i x) + v - f x) (fun y ↦ h (j y) - f y), continuous_sum_dom.mpr
      ⟨((hg.continuous.comp hi).add continuous_const).sub (f.continuous.comp continuous_subtypeVal),
       (hh.continuous.comp hj).sub (f.continuous.comp continuous_subtypeVal)⟩⟩
  have hδ : ∀ z, δ z ∈ ball 0 ε := by
    rintro (x | y)
    · change dist (g (i x) + v - f x) 0 < ε
      rw [dist_zero_right, ← dist_eq_norm]
      have hv'' : dist v 0 < ε / 2 := hv
      apply lt_of_le_of_lt (dist_triangle _ (g (i x)) _)
      simpa using (add_lt_add hv'' (hgf x)).trans_le (add_halves ε).le
    · change dist (h (j y) - f y) 0 < ε
      rw [dist_zero_right, ← dist_eq_norm]
      exact (hhf y).trans (half_lt_self hε)
  let : TietzeExtension (ball (0 : Rn (n + n + 1)) ε) := by
    have e' := (OpenPartialHomeomorph.univBall (0 : Rn (n + n + 1)) ε).toHomeomorphSourceTarget
    rw [OpenPartialHomeomorph.univBall_source, OpenPartialHomeomorph.univBall_target _ hε] at e'
    exact .of_homeo (e'.symm.trans (Homeomorph.Set.univ _))
  obtain ⟨d, hd', heq⟩ := δ.exists_extension_forall_mem he hδ
  refine ⟨f + d, ?_, ?_⟩
  · apply (ContinuousMap.dist_lt_iff hε).mpr
    intro x
    simpa [dist_comm] using (show dist (d x) 0 < ε from hd' x)
  · apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, hyx⟩
    have hdx : d x = g (i ⟨x, hx⟩) + v - f x :=
      DFunLike.congr_fun heq (Sum.inl (⟨x, hx⟩ : A))
    have hdy : d y = h (j ⟨y, hy⟩) - f y :=
      DFunLike.congr_fun heq (Sum.inr (⟨y, hy⟩ : B))
    simp only [ContinuousMap.add_apply, hdx, hdy, add_sub_cancel] at hyx
    apply hv'
    refine ⟨(i ⟨x, hx⟩, j ⟨y, hy⟩), ?_⟩
    exact sub_eq_iff_eq_add'.mpr hyx

private theorem compact_embedding [CompactSpace X] [T2Space X] {S : Set (Set X)}
    (hc : S.Countable) (hp : ∀ A ∈ S, Patch n A)
    (hb : ∀ x : X, ∀ U, x ∈ U → IsOpen U → ∃ A ∈ S, x ∈ A ∧ A ⊆ U) :
    EuclideanEmbeddable X := by
  let := hc.to_subtype
  let I := {p : S × S // Disjoint p.1.val p.2.val}
  let D : I → Set C(X, Rn (n + n + 1)) :=
    fun p ↦ separates _ p.val.1.val p.val.2.val
  have hD : Dense (⋂ p, D p) :=
    dense_iInter_of_isOpen (fun p ↦ open_separates _ (hp _ p.val.1.property).1
      (hp _ p.val.2.property).1) (fun p ↦ dense_separates (hp _ p.val.1.property)
      (hp _ p.val.2.property) p.property)
  obtain ⟨f, hf⟩ := hD.nonempty
  refine ⟨Fin (n + n + 1), inferInstance, f, (f.continuous.isClosedEmbedding ?_).isEmbedding⟩
  intro x y hxy
  by_contra h
  obtain ⟨U, V, ho, ho', hx, hy, hd⟩ := t2_separation h
  obtain ⟨A, hA, ha, hau⟩ := hb x U hx ho
  obtain ⟨B, hB, hb', hbv⟩ := hb y V hy ho'
  have hdis : Disjoint (f '' A) (f '' B) :=
    mem_iInter.mp hf ⟨(⟨A, hA⟩, ⟨B, hB⟩), hd.mono hau hbv⟩
  exact disjoint_left.mp hdis ⟨x, ha, rfl⟩ ⟨y, hb', hxy.symm⟩

/-- Every second-countable Hausdorff topological manifold embeds in Euclidean space. -/
theorem Manifold.euclideanEmbeddable (h : Manifold false X) : EuclideanEmbeddable X := by
  have : T2Space X := h.2.1
  have : SecondCountableTopology X := h.2.2
  have : LocallyCompactSpace X := h.withBoundary.1.variable.locally_compact
  obtain ⟨n, hn⟩ := h.1.out
  let c : X → OnePoint X := (↑)
  have hc : IsEmbedding c := OnePoint.isOpenEmbedding_coe.isEmbedding
  let F : Set (Set (OnePoint X)) :=
    insert {OnePoint.infty} ((fun V ↦ c '' closure V) '' countableBasis X)
  have hF : F.Countable := ((countable_countableBasis X).image _).insert _
  refine EuclideanEmbeddable.of_embedding hc
    (compact_embedding (S := {A ∈ F | Patch n A}) (hF.mono (sep_subset _ _))
      (fun A hA ↦ hA.2) ?_)
  intro z U hz ho
  cases z with
  | infty =>
    refine ⟨{OnePoint.infty}, ⟨mem_insert _ _, isCompact_singleton,
      fun _ ↦ 0, continuous_const, ?_⟩, rfl, singleton_subset_iff.mpr hz⟩
    exact fun _ _ _ ↦ Subsingleton.elim _ _
  | coe x =>
    obtain ⟨e, he⟩ := (show At x (Rn n) from hn x)
    obtain ⟨K, hK, hx, hk⟩ := exists_compact_subset
      (e.open_source.inter (ho.preimage hc.continuous)) (show x ∈ _ from ⟨he, hz⟩)
    obtain ⟨V, hV, hxv, hv⟩ :=
      (isBasis_countableBasis X).exists_subset_of_mem_open hx isOpen_interior
    have hVK := closure_minimal (hv.trans interior_subset) hK.isClosed
    have hs := hVK.trans (hk.trans inter_subset_left)
    refine ⟨c '' closure V, ⟨mem_insert_of_mem _ ⟨V, hV, rfl⟩,
      (hK.of_isClosed_subset isClosed_closure hVK).image hc.continuous, ?_⟩,
      ⟨x, subset_closure hxv, rfl⟩, image_subset_iff.mpr (hVK.trans (hk.trans inter_subset_right))⟩
    let i := (hc.homeomorphImage (closure V)).symm
    refine ⟨fun z ↦ e (i z), (continuousOn_iff_continuous_domRestrict.mp
      (e.continuousOn.mono hs)).comp i.continuous, ?_⟩
    intro a b hab
    exact i.injective (Subtype.ext (e.injOn (hs (i a).property) (hs (i b).property) hab))

end TopologyByExample.LocalModels
