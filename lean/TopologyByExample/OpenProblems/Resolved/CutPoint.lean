/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PointAtZero
public import TopologyByExample.OpenProblems.Resolved.SumPieces
public import Mathlib.Topology.MetricSpace.Gluing

/-!
# Joining spaces without cut points at a new point

Let `A i` be finitely many, but at least two, connected metric spaces, which are pairwise not
homeomorphic and which have no cut points. We add one common point at infinity to their sum. The new
point is a cut point of the connected space obtained, and it is the only one. So every
homeomorphism fixes it, and the homeomorphisms are the sums of homeomorphisms of the pieces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CutPoint

open PointAtZero SumPieces

variable {ι : Type} {A : ι → Type} [∀ i, MetricSpace (A i)]

attribute [local instance] Metric.Sigma.metricSpace

/-- The function on the sum of the spaces. -/
private def sumHeight (φ : ∀ i, Height (A i)) : Height (Σ i, A i) where
  toFun x := (φ x.1).toFun x.2
  pos x := (φ x.1).pos x.2
  cont := continuous_sigma fun i ↦ (φ i).cont

private theorem fixes_of_cut {X : Type} [TopologicalSpace X] [T1Space X] {o : X}
    {e : ∀ i, A i → X} (he : ∀ i, IsOpenEmbedding (e i))
    (hcov : ∀ x, x = o ∨ ∃ i y, x = e i y) (hne : ∀ i y, e i y ≠ o)
    (hdis : ∀ i j x y, e i x = e j y → i = j)
    (hcl : ∀ i, o ∈ closure (range (e i))) [∀ i, ConnectedSpace (A i)] [Nontrivial ι]
    (hcut : ∀ i (P Q : Set (A i)) a, IsClosed P → IsClosed Q → P ∪ Q = univ → P ∩ Q ⊆ {a} →
      P ⊆ {a} ∨ Q ⊆ {a}) (f : X ≃ₜ X) : f o = o := by
  obtain ⟨k, l, hkl⟩ := exists_pair_ne ι
  let T (i : ι) : Set X := insert o (range (e i))
  have hT (i : ι) : IsPreconnected (T i) :=
    (isPreconnected_range (he i).continuous).subset_closure (subset_insert _ _)
      (insert_subset (hcl i) subset_closure)
  let T' : Set X := ⋃ i : {i // i ≠ k}, T i
  have hT' : IsPreconnected T' :=
    isPreconnected_iUnion ⟨o, mem_iInter.2 fun _ ↦ .inl rfl⟩ fun i ↦ hT i
  have hTc : IsClosed (T k) := by
    have : (T k)ᶜ = ⋃ i : {i // i ≠ k}, range (e i) := by
      ext x
      constructor
      · intro hx
        obtain ⟨i, y, rfl⟩ := (hcov x).resolve_left fun h ↦ hx (.inl h)
        exact mem_iUnion.2 ⟨⟨i, fun h ↦ hx (.inr (h ▸ mem_range_self y))⟩, mem_range_self y⟩
      · intro hx h
        obtain ⟨i, y, rfl⟩ := mem_iUnion.1 hx
        rcases h with h | ⟨z, hz⟩
        · exact hne _ _ h
        · exact i.property (hdis _ _ _ _ hz).symm
    rw [← isOpen_compl_iff, this]
    exact isOpen_iUnion fun i ↦ (he i).isOpen_range
  have hTc' : IsClosed T' := by
    have : T'ᶜ = range (e k) := by
      ext x
      constructor
      · intro hx
        have hxo : x ≠ o := fun h ↦ hx (mem_iUnion.2 ⟨⟨l, hkl.symm⟩, .inl h⟩)
        obtain ⟨i, y, rfl⟩ := (hcov x).resolve_left hxo
        obtain rfl : i = k := by
          by_contra h
          exact hx (mem_iUnion.2 ⟨⟨i, h⟩, .inr (mem_range_self y)⟩)
        exact mem_range_self y
      · rintro ⟨y, rfl⟩ h
        obtain ⟨i, h | ⟨z, hz⟩⟩ := mem_iUnion.1 h
        · exact hne _ _ h
        · exact i.property (hdis _ _ _ _ hz)
    rw [← isOpen_compl_iff, this]
    exact (he k).isOpen_range
  have hU : T k ∪ T' = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    rcases hcov x with rfl | ⟨i, y, rfl⟩
    · exact .inl (.inl rfl)
    · by_cases h : i = k
      · subst h
        exact .inl (.inr (mem_range_self y))
      · exact .inr (mem_iUnion.2 ⟨⟨i, h⟩, .inr (mem_range_self y)⟩)
  have hI : T k ∩ T' ⊆ {o} := by
    rintro x ⟨h | ⟨y, rfl⟩, h'⟩
    · exact h
    · obtain ⟨i, h | ⟨z, hz⟩⟩ := mem_iUnion.1 h'
      · exact h
      · exact (i.property (hdis _ _ _ _ hz)).elim
  by_contra hfo
  obtain ⟨i, a, ha⟩ := (hcov (f o)).resolve_left hfo
  -- a connected set with at least two points cannot meet the piece in one point
  have key (R : Set X) (hR : IsPreconnected R) (hoR : o ∈ R) (hR' : ∃ x ∈ R, x ≠ o)
      (h : e i ⁻¹' (f '' R) ⊆ {a}) : False := by
    obtain ⟨x, hx, hxo⟩ := hR'
    obtain ⟨_, ⟨z, hz, rfl⟩, ⟨y, hy⟩, hzo⟩ := hR.image f f.continuous.continuousOn
      (range (e i)) {f o}ᶜ (he i).isOpen_range isOpen_compl_singleton
      (fun z _ ↦ by
        by_cases h : z = f o
        · exact .inl (h ▸ ha ▸ mem_range_self a)
        · exact .inr h)
      ⟨f o, mem_image_of_mem f hoR, ha ▸ mem_range_self a⟩
      ⟨f x, mem_image_of_mem f hx, fun h ↦ hxo (f.injective h)⟩
    have h1 : y = a := h (show e i y ∈ f '' R from hy ▸ mem_image_of_mem f hz)
    exact hzo (by rw [mem_singleton_iff, ← hy, h1, ha])
  have hT2 (i : ι) : ∃ x ∈ T i, x ≠ o :=
    ⟨e i (Classical.arbitrary _), .inr (mem_range_self _), hne _ _⟩
  rcases hcut i (e i ⁻¹' (f '' T k)) (e i ⁻¹' (f '' T')) a
    ((f.isClosedMap _ hTc).preimage (he i).continuous)
    ((f.isClosedMap _ hTc').preimage (he i).continuous)
    (by rw [← preimage_union, ← image_union, hU, image_univ, f.range_coe, preimage_univ])
    (fun y hy ↦ by
      rw [← preimage_inter, ← image_inter f.injective] at hy
      obtain ⟨z, hz, hzy⟩ := hy
      rw [hI hz, ha] at hzy
      exact (he i).injective hzy.symm) with h | h
  · exact key _ (hT k) (.inl rfl) (hT2 k) h
  · obtain ⟨x, hx, hxo⟩ := hT2 l
    exact key _ hT' (mem_iUnion.2 ⟨⟨l, hkl.symm⟩, .inl rfl⟩)
      ⟨x, mem_iUnion.2 ⟨⟨l, hkl.symm⟩, hx⟩, hxo⟩ h

/-- Finitely many spaces without cut points can be joined at a new point, which is fixed by all
homeomorphisms. The homeomorphisms are the sums of homeomorphisms of the pieces. -/
theorem exists_join [Finite ι] [Nontrivial ι] [∀ i, ConnectedSpace (A i)]
    (hcut : ∀ i (P Q : Set (A i)) a, IsClosed P → IsClosed Q → P ∪ Q = univ → P ∩ Q ⊆ {a} →
      P ⊆ {a} ∨ Q ⊆ {a})
    (hA : ∀ i j, Nonempty (A i ≃ₜ A j) → i = j) (φ : ∀ i, Height (A i))
    (h0 : ∀ i, ∀ ε > 0, ∃ x, (φ i).toFun x < ε)
    (hφ : ∀ i, ∀ f : A i ≃ₜ A i, ∀ ε > 0, ∃ δ > 0, ∀ x, (φ i).toFun x < δ →
      (φ i).toFun (f x) < ε) :
    ∃ (X : Type) (_ : MetricSpace X) (o : X) (e : ∀ i, A i → X),
      PreconnectedSpace X ∧ ¬IsOpen ({o} : Set X) ∧ (∀ i, Function.Injective (e i)) ∧
      (∀ x, x = o ∨ ∃ i y, x = e i y) ∧ (∀ i y, e i y ≠ o) ∧
      (∀ f : X ≃ₜ X, f o = o ∧ ∃ r : ∀ i, A i ≃ₜ A i, ∀ i x, f (e i x) = e i (r i x)) ∧
      ∀ r : ∀ i, A i ≃ₜ A i, ∃ f : X ≃ₜ X, ∀ i x, f (e i x) = e i (r i x) := by
  let Φ := sumHeight φ
  let e (i : ι) (x : A i) : Ext Φ := .of ⟨i, x⟩
  have he (i : ι) : IsOpenEmbedding (e i) := Ext.isOpenEmbedding_of.comp .sigmaMk
  have hcov (x : Ext Φ) : x = .pt ∨ ∃ i y, x = e i y :=
    (Ext.cases' x).imp_right fun ⟨y, hy⟩ ↦ ⟨y.1, y.2, hy⟩
  have hne (i : ι) (y : A i) : e i y ≠ .pt := Ext.of_ne_pt _
  have hdis (i j : ι) (x : A i) (y : A j) (h : e i x = e j y) : i = j :=
    congrArg Sigma.fst (Ext.of_injective h)
  have hcl (i : ι) : (.pt : Ext Φ) ∈ closure (range (e i)) := by
    have := Ext.pt_mem_closure (φ := Φ) (s := range (Sigma.mk i)) fun ε hε ↦ by
      obtain ⟨x, hx⟩ := h0 i ε hε
      exact ⟨_, mem_range_self x, hx⟩
    rwa [← range_comp] at this
  have hfix := fixes_of_cut he hcov hne hdis hcl hcut
  have hsum (r : ∀ i, A i ≃ₜ A i) :
      ∀ ε > 0, ∃ δ > 0, ∀ x, Φ.toFun x < δ → Φ.toFun (sumMap r x) < ε := fun ε hε ↦ by
    have h1 (i : ι) : ∀ᶠ d in 𝓝[>] (0 : ℝ), ∀ x, (φ i).toFun x < d →
        (φ i).toFun (r i x) < ε := by
      obtain ⟨δ, hδ, h⟩ := hφ i (r i) ε hε
      filter_upwards [Ioo_mem_nhdsGT hδ] with d hd x hx
      exact h x (hx.trans hd.2)
    obtain ⟨d, hd, hd0⟩ := ((eventually_all.2 h1).and self_mem_nhdsWithin).exists
    exact ⟨d, hd0, fun x hx ↦ hd x.1 x.2 hx⟩
  refine ⟨Ext Φ, inferInstance, .pt, e, ⟨?_⟩, fun h ↦ ?_, fun i ↦ (he i).injective, hcov, hne,
    fun f ↦ ⟨hfix f, ?_⟩, fun r ↦ ?_⟩
  · have h1 : (⋃ i, insert .pt (range (e i))) = (univ : Set (Ext Φ)) := by
      refine eq_univ_of_forall fun x ↦ ?_
      rcases hcov x with rfl | ⟨i, y, rfl⟩
      · exact mem_iUnion.2 ⟨Classical.arbitrary ι, .inl rfl⟩
      · exact mem_iUnion.2 ⟨i, .inr (mem_range_self y)⟩
    rw [← h1]
    exact isPreconnected_iUnion ⟨.pt, mem_iInter.2 fun _ ↦ .inl rfl⟩ fun i ↦
      (isPreconnected_range (he i).continuous).subset_closure (subset_insert _ _)
        (insert_subset (hcl i) subset_closure)
  · obtain ⟨i⟩ : Nonempty ι := inferInstance
    obtain ⟨_, hx, y, rfl⟩ := mem_closure_iff.1 (hcl i) _ h rfl
    exact hne i y hx
  · obtain ⟨g, hg⟩ := Ext.exists_restrict (hfix f)
    obtain ⟨r, hr⟩ := exists_restrict hA g
    exact ⟨r, fun i x ↦ (hg _).trans (congrArg _ (hr i x))⟩
  · exact ⟨Ext.mapHomeo (sumMap r) (hsum r) (hsum fun i ↦ (r i).symm), fun i x ↦ rfl⟩

end TopologyByExample.OpenProblems.Resolved.CutPoint
