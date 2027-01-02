/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismPieces.PointAtZero
public import TopologyByExample.Theorems.HomeomorphismPieces.SumPieces
public import Mathlib.Topology.MetricSpace.Gluing

/-!
# Joining spaces without cut points at a new point

Let `A i` be finitely many, but at least two, connected metric spaces, which are pairwise not
homeomorphic and which have no cut points. We add one common point at infinity to their sum. The new
point is a cut point of the connected space obtained, and it is the only one. So every
homeomorphism fixes it, and the homeomorphisms are the sums of homeomorphisms of the pieces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CutPoint

open PointAtZero SumPieces

variable {ι : Type} {A : ι → Type} [∀ i, MetricSpace (A i)]

attribute [local instance] Metric.Sigma.metricSpace

/-- The function on the sum of the spaces. -/
@[expose] def sumHeight (φ : ∀ i, Height (A i)) : Height (Σ i, A i) where
  toFun x := (φ x.1).toFun x.2
  pos x := (φ x.1).pos x.2
  cont := continuous_sigma fun i ↦ (φ i).cont

/-- The sum of the spaces with one additional point at which all the given functions tend to
zero. -/
@[expose] def Join (φ : ∀ i, Height (A i)) : Type := Ext (sumHeight φ)

noncomputable instance (φ : ∀ i, Height (A i)) : MetricSpace (Join φ) :=
  inferInstanceAs (MetricSpace (Ext (sumHeight φ)))

/-- The inclusion of a piece. -/
@[expose] noncomputable def Join.incl (φ : ∀ i, Height (A i)) (i : ι) (x : A i) : Join φ :=
  Ext.of (φ := sumHeight φ) ⟨i, x⟩

/-- The common point. -/
@[expose] noncomputable def Join.pt (φ : ∀ i, Height (A i)) : Join φ := Ext.pt (φ := sumHeight φ)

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

variable {φ : ∀ i, Height (A i)}

theorem Join.isOpenEmbedding_incl (i : ι) : IsOpenEmbedding (Join.incl φ i) :=
  Ext.isOpenEmbedding_of.comp .sigmaMk

theorem Join.cases' (x : Join φ) : x = pt φ ∨ ∃ i y, x = incl φ i y :=
  (Ext.cases' x).imp_right fun ⟨y, hy⟩ ↦ ⟨y.1, y.2, hy⟩

theorem Join.incl_ne_pt (i : ι) (x : A i) : incl φ i x ≠ pt φ := Ext.of_ne_pt _

theorem Join.pt_mem_closure (h0 : ∀ i, ∀ ε > 0, ∃ x, (φ i).toFun x < ε) (i : ι) :
    pt φ ∈ closure (range (incl φ i)) := by
  have := Ext.pt_mem_closure (φ := sumHeight φ) (s := range (Sigma.mk i)) fun ε hε ↦ by
    obtain ⟨x, hx⟩ := h0 i ε hε
    exact ⟨_, mem_range_self x, hx⟩
  rwa [← range_comp] at this

/-- The common point is fixed by all homeomorphisms if there are at least two pieces and the pieces
have no cut points. -/
theorem Join.fixes_pt [Nontrivial ι] [∀ i, ConnectedSpace (A i)]
    (hcut : ∀ i (P Q : Set (A i)) a, IsClosed P → IsClosed Q → P ∪ Q = univ → P ∩ Q ⊆ {a} →
      P ⊆ {a} ∨ Q ⊆ {a})
    (h0 : ∀ i, ∀ ε > 0, ∃ x, (φ i).toFun x < ε) (f : Join φ ≃ₜ Join φ) : f (pt φ) = pt φ :=
  fixes_of_cut Join.isOpenEmbedding_incl Join.cases' Join.incl_ne_pt
    (fun _ _ _ _ h ↦ congrArg Sigma.fst (Ext.of_injective h)) (Join.pt_mem_closure h0) hcut f

/-- The join of connected spaces is connected. -/
theorem Join.preconnectedSpace [Nonempty ι] [∀ i, ConnectedSpace (A i)]
    (h0 : ∀ i, ∀ ε > 0, ∃ x, (φ i).toFun x < ε) : PreconnectedSpace (Join φ) := by
  refine ⟨?_⟩
  have h1 : (⋃ i, insert (pt φ) (range (incl φ i))) = (univ : Set (Join φ)) := by
    refine eq_univ_of_forall fun x ↦ ?_
    rcases cases' x with rfl | ⟨i, y, rfl⟩
    · exact mem_iUnion.2 ⟨Classical.arbitrary ι, .inl rfl⟩
    · exact mem_iUnion.2 ⟨i, .inr (mem_range_self y)⟩
  rw [← h1]
  exact isPreconnected_iUnion ⟨pt φ, mem_iInter.2 fun _ ↦ .inl rfl⟩ fun i ↦
    (isPreconnected_range (isOpenEmbedding_incl i).continuous).subset_closure (subset_insert _ _)
      (insert_subset (pt_mem_closure h0 i) subset_closure)

/-- If the homeomorphisms of finitely many pieces respect the given functions, then their sums
respect the function on the sum. -/
theorem sumHeight_sumMap [Finite ι]
    (hφ : ∀ i, ∀ f : A i ≃ₜ A i, ∀ ε > 0, ∃ δ > 0, ∀ x, (φ i).toFun x < δ →
      (φ i).toFun (f x) < ε) (r : ∀ i, A i ≃ₜ A i) :
    ∀ ε > 0, ∃ δ > 0, ∀ x, (sumHeight φ).toFun x < δ →
      (sumHeight φ).toFun (sumMap r x) < ε := by
  intro ε hε
  have h1 (i : ι) : ∀ᶠ d in 𝓝[>] (0 : ℝ), ∀ x, (φ i).toFun x < d →
      (φ i).toFun (r i x) < ε := by
    obtain ⟨δ, hδ, h⟩ := hφ i (r i) ε hε
    filter_upwards [Ioo_mem_nhdsGT hδ] with d hd x hx
    exact h x (hx.trans hd.2)
  obtain ⟨d, hd, hd0⟩ := ((eventually_all.2 h1).and self_mem_nhdsWithin).exists
  exact ⟨d, hd0, fun x hx ↦ hd x.1 x.2 hx⟩

end TopologyByExample.CutPoint
