/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Evgenii Pavlov,
  Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Algebra.Group.Pointwise.Set.Finite
import Mathlib.Algebra.Group.Units.Equiv
import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Set.Countable
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.Order.OrderIsoNat
public import Mathlib.Order.Preorder.Finite
import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Free
public import Mathlib.Tactic.Linarith
public import Mathlib.Topology.Algebra.Constructions
public import Mathlib.Topology.Algebra.ContinuousMonoidHom
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Algebra.InfiniteSum.Real
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Order.MonotoneConvergence
public import Mathlib.Topology.Order.WithTop
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Piecewise
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.PerfectlyNormal
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval

/-!
# `TopologyByExample.Theorems.SparseTwin007`

Sparse DAG bundle of 18 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ButterflyNonextension
section _Consolidated_001

/-!
# Butterfly wings obstruct extension from a dense subspace

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample

/-- A dense continuous map omitting a butterfly point admits an interval-valued
continuous function which cannot extend across that point. -/
theorem exists_nonextension_of_butterfly {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (e : Y → X)
    (he : Continuous e) (hd : DenseRange e) (p : X) (hp : ∀ y, e y ≠ p)
    (U V : Set X) (hU : IsOpen U) (hV : IsOpen V) (hUV : Disjoint U V)
    (hc : U ∪ V = {p}ᶜ) (hpU : p ∈ closure U) (hpV : p ∈ closure V) :
    ∃ f : C(Y, unitInterval), ∀ g : C(X, unitInterval), ∃ y, g (e y) ≠ f y := by
  classical
  let W : Set Y := e ⁻¹' U
  have hWc : Wᶜ = e ⁻¹' V := by
    ext y
    change (e y ∉ U) ↔ e y ∈ V
    constructor
    · intro hy
      have hmem : e y ∈ U ∪ V := by
        rw [hc]
        exact hp y
      exact hmem.resolve_left hy
    · intro hy hu
      exact disjoint_left.mp hUV hu hy
  have hW : IsClopen W :=
    ⟨isOpen_compl_iff.mp (hWc ▸ hV.preimage he), hU.preimage he⟩
  let f : C(Y, unitInterval) := ⟨fun y ↦ if e y ∈ U then 0 else 1,
    continuous_const.if (fun y hy ↦ by
      have hn : frontier W = ∅ := hW.frontier_eq
      exact (hn ▸ hy).elim) continuous_const⟩
  refine ⟨f, ?_⟩
  intro g
  by_contra hn
  push Not at hn
  have hzero : U ∩ range e ⊆ {x | g x = 0} := by
    rintro x ⟨hx, y, rfl⟩
    change g (e y) = 0
    rw [hn y]
    simp [f, hx]
  have hone : V ∩ range e ⊆ {x | g x = 1} := by
    rintro x ⟨hx, y, rfl⟩
    change g (e y) = 1
    rw [hn y]
    have hxu : e y ∉ U := fun hu ↦ disjoint_left.mp hUV hu hx
    simp [f, hxu]
  have hpu : p ∈ closure (U ∩ range e) :=
    closure_minimal (hd.open_subset_closure_inter hU) isClosed_closure hpU
  have hpv : p ∈ closure (V ∩ range e) :=
    closure_minimal (hd.open_subset_closure_inter hV) isClosed_closure hpV
  have hg0 : g p = 0 :=
    closure_minimal hzero (isClosed_eq g.continuous continuous_const) hpu
  have hg1 : g p = 1 :=
    closure_minimal hone (isClosed_eq g.continuous continuous_const) hpv
  exact zero_ne_one (hg0.symm.trans hg1)

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CauchySequenceCompletion
section _Consolidated_002

/-!
# Completion as equivalence classes of Cauchy sequences

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Filter Topology UniformSpace Set
namespace TopologyByExample.CauchySequenceCompletion
variable (X : Type*) [MetricSpace X]

/-- The Cauchy sequences of the original metric space. -/
def Sequences := {u : ℕ → X // CauchySeq u}

variable {X}

/-- The image of a Cauchy sequence in the completion is Cauchy. -/
theorem cauchy_coe (u : Sequences X) :
    CauchySeq (fun n ↦ (u.val n : Completion X)) := by
  simpa only [CauchySeq, Filter.map_map, Function.comp_def] using
    u.property.map (Completion.uniformContinuous_coe X)

/-- The limit in the completion associated to a Cauchy sequence. -/
def sequenceLimit (u : Sequences X) : Completion X :=
  (cauchySeq_tendsto_of_complete (cauchy_coe u)).choose

/-- The canonical images converge to the associated limit. -/
theorem tendsto_sequenceLimit (u : Sequences X) :
    Tendsto (fun n ↦ (u.val n : Completion X)) atTop (𝓝 (sequenceLimit u)) :=
  (cauchySeq_tendsto_of_complete (cauchy_coe u)).choose_spec

/-- Coordinate distances converge to the distance between the associated limits. -/
theorem tendsto_distance (u v : Sequences X) :
    Tendsto (fun n ↦ dist (u.val n) (v.val n)) atTop
      (𝓝 (dist (sequenceLimit u) (sequenceLimit v))) := by
  simpa only [Completion.dist_eq] using (tendsto_sequenceLimit u).dist (tendsto_sequenceLimit v)

/-- The source equivalence relation is exactly equality of associated limits. -/
theorem equivalent_iff (u v : Sequences X) :
    Tendsto (fun n ↦ dist (u.val n) (v.val n)) atTop (𝓝 0) ↔
      sequenceLimit u = sequenceLimit v := by
  constructor
  · intro h
    exact dist_eq_zero.mp (tendsto_nhds_unique (tendsto_distance u v) h)
  · intro h
    simpa only [h, dist_self] using tendsto_distance u v

/-- Cauchy sequences are equivalent when their coordinate distances tend to zero. -/
def sequenceSetoid (X : Type*) [MetricSpace X] : Setoid (Sequences X) where
  r u v := Tendsto (fun n ↦ dist (u.val n) (v.val n)) atTop (𝓝 0)
  iseqv := ⟨fun u ↦ (equivalent_iff u u).mpr rfl,
    fun h ↦ (equivalent_iff _ _).mpr ((equivalent_iff _ _).mp h).symm,
    fun h k ↦ (equivalent_iff _ _).mpr
      (((equivalent_iff _ _).mp h).trans ((equivalent_iff _ _).mp k))⟩

/-- The quotient carrier used by the Cauchy completion construction. -/
def Space (X : Type*) [MetricSpace X] := Quotient (sequenceSetoid X)

/-- The quotient map to the uniform-space completion. -/
def toCompletion : Space X → Completion X :=
  Quotient.lift sequenceLimit (fun _ _ h ↦ (equivalent_iff _ _).mp h)

/-- This quotient map is injective. -/
theorem toCompletion_injective : Function.Injective (toCompletion (X := X)) := by
  intro a b
  induction a using Quotient.inductionOn with | h u =>
    induction b using Quotient.inductionOn with | h v =>
      intro h
      exact Quotient.sound ((equivalent_iff u v).mpr h)

/-- Every point of the completion is represented by a Cauchy sequence. -/
theorem toCompletion_surjective : Function.Surjective (toCompletion (X := X)) := by
  intro z
  obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp (Completion.denseRange_coe z)
  choose u hu using hv
  have ht' : Tendsto (fun n ↦ (u n : Completion X)) atTop (𝓝 z) := by
    simpa only [hu] using ht
  have hc : CauchySeq u := by
    apply (Completion.isUniformInducing_coe X).cauchy_map_iff.mp
    simpa only [Filter.map_map, Function.comp_def] using ht'.cauchy_map
  refine ⟨Quotient.mk _ ⟨u, hc⟩, ?_⟩
  exact tendsto_nhds_unique (tendsto_sequenceLimit ⟨u, hc⟩) ht'

/-- The metric on the sequence quotient, obtained from its injective limit map. -/
instance : MetricSpace (Space X) :=
  MetricSpace.induced toCompletion toCompletion_injective inferInstance

/-- The limit map preserves distances. -/
theorem isometry_toCompletion : Isometry (toCompletion (X := X)) :=
  isometry_iff_dist_eq.mpr (fun _ _ ↦ rfl)

/-- The source sequence quotient is isometrically equivalent to the completion. -/
def completionEquiv : Space X ≃ᵢ Completion X where
  toEquiv := Equiv.ofBijective toCompletion ⟨toCompletion_injective, toCompletion_surjective⟩
  isometry_toFun := isometry_toCompletion

/-- The sequence quotient is complete. -/
instance : CompleteSpace (Space X) := completionEquiv.completeSpace

/-- The quotient metric is exactly the limit of the distances between representatives. -/
theorem distance_limit (u v : Sequences X) :
    Tendsto (fun n ↦ dist (u.val n) (v.val n)) atTop
      (𝓝 (@dist (Space X) inferInstance
        (Quotient.mk (sequenceSetoid X) u) (Quotient.mk (sequenceSetoid X) v))) :=
  tendsto_distance u v

/-- Embed a point by its constant sequence. -/
def embed (x : X) : Space X :=
  Quotient.mk (sequenceSetoid X) ⟨fun _ ↦ x, tendsto_const_nhds.cauchy_map⟩

/-- The constant sequence corresponds to the canonical completion embedding. -/
theorem toCompletion_embed (x : X) : toCompletion (embed x) = (x : Completion X) :=
  tendsto_nhds_unique (tendsto_sequenceLimit _) tendsto_const_nhds

/-- The constant-sequence embedding preserves distances. -/
theorem isometry_embed : Isometry (embed (X := X)) := by
  apply isometry_iff_dist_eq.mpr
  intro x y
  rw [← isometry_toCompletion.dist_eq, toCompletion_embed, toCompletion_embed,
    Completion.dist_eq]

/-- The image of the original space is dense in its sequence quotient. -/
theorem denseRange_embed : DenseRange (embed (X := X)) := by
  have hd := (completionEquiv (X := X)).symm.surjective.denseRange.comp Completion.denseRange_coe
    completionEquiv.symm.continuous
  convert hd using 1
  funext x
  apply completionEquiv.injective
  simp only [Function.comp_apply, IsometryEquiv.apply_symm_apply]
  exact toCompletion_embed x

/-- Completeness and the dense isometric embedding for the sequence construction. -/
theorem completion_spec : CompleteSpace (Space X) ∧ Isometry (embed (X := X)) ∧
    DenseRange (embed (X := X)) :=
  ⟨inferInstance, isometry_embed, denseRange_embed⟩

end TopologyByExample.CauchySequenceCompletion

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactAbelian.SeparableQuotientDense
section _Consolidated_003

/-!
# Separable products indexed by subsets of the Cantor set

`separableSpace_pi_of_injective`: if `A` admits an injection into `ℕ → Bool` (so it has at most
continuum many points) and `H` is a nonempty separable space, then the product `A → H` is
separable. This is the special case of the Hewitt–Marczewski–Pondiczery theorem that we need,
with the usual proof: fix a dense sequence `d` in `H`; for every length `N` and every map
`g : (Fin N → Bool) → ℕ`, consider the point `a ↦ d (g (first N digits of a))`. These countably
many points are dense, because finitely many distinct points of `ℕ → Bool` are already
distinguished by their first `N` digits for some `N`.

`exists_countable_dense_subgroup`: a separable topological group has a countable dense subgroup,
namely the subgroup generated by a countable dense subset.

`dense_comap_of_surjective`: the preimage of a dense subgroup under a continuous surjective
homomorphism from a compact group onto a Hausdorff group is dense (the image of its closure is
compact, hence closed, and contains the dense subgroup, and the closure contains the kernel).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set TopologicalSpace

/-- Finitely many distinct binary sequences are distinguished by an initial segment of
uniform length. -/
theorem exists_prefix_length (S : Finset (ℕ → Bool)) :
    ∃ N : ℕ, ∀ s ∈ S, ∀ t ∈ S, (∀ i < N, s i = t i) → s = t := by
  classical
  let k : (ℕ → Bool) × (ℕ → Bool) → ℕ := fun q =>
    if h : q.1 ≠ q.2 then (Function.ne_iff.mp h).choose + 1 else 0
  refine ⟨(S ×ˢ S).sup k, fun s hs t ht hst => ?_⟩
  by_contra hne
  have hk : k (s, t) ≤ (S ×ˢ S).sup k := Finset.le_sup (Finset.mem_product.mpr ⟨hs, ht⟩)
  have hspec := (Function.ne_iff.mp hne).choose_spec
  have hk' : k (s, t) = (Function.ne_iff.mp hne).choose + 1 := by
    simp only [k, ne_eq, hne, not_false_eq_true, dite_true]
  exact hspec (hst _ (by omega))

/-- A product of a nonempty separable space over an index set which injects into `ℕ → Bool` is
separable. -/
theorem separableSpace_pi_of_injective {A H : Type*} [TopologicalSpace H] [SeparableSpace H]
    [Nonempty H] (e : A → ℕ → Bool) (he : Function.Injective e) : SeparableSpace (A → H) := by
  classical
  obtain ⟨d, hd⟩ := exists_dense_seq H
  let P : (Σ N : ℕ, ((Fin N → Bool) → ℕ)) → A → H := fun q a =>
    d (q.2 fun i => e a i)
  refine ⟨⟨range P, countable_range P, ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro U hU ⟨x₀, hx₀⟩
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.mp hU x₀ hx₀
  obtain ⟨N, hN⟩ := exists_prefix_length (I.image e)
  have hpre : ∀ a ∈ I, ∀ b ∈ I, (fun i : Fin N => e a i) = (fun i : Fin N => e b i) → a = b := by
    intro a ha b hb hab
    refine he (hN _ (Finset.mem_image_of_mem e ha) _ (Finset.mem_image_of_mem e hb) ?_)
    intro i hi
    exact congrFun hab ⟨i, hi⟩
  have hm : ∀ a ∈ I, ∃ m : ℕ, d m ∈ u a := fun a ha =>
    hd.exists_mem_open (hu a ha).1 ⟨x₀ a, (hu a ha).2⟩
  choose! m hm using hm
  let g : (Fin N → Bool) → ℕ := fun σ =>
    if h : ∃ a ∈ I, (fun i : Fin N => e a i) = σ then m h.choose else 0
  refine ⟨P ⟨N, g⟩, hIU ?_, ⟨N, g⟩, rfl⟩
  intro a ha
  have hex : ∃ b ∈ I, (fun i : Fin N => e b i) = (fun i : Fin N => e a i) := ⟨a, ha, rfl⟩
  have hb := hex.choose_spec
  have hba : hex.choose = a := hpre _ hb.1 _ ha hb.2
  change d (g fun i => e a i) ∈ u a
  simp only [g, hex, dite_true, hba]
  exact hm a ha

/-- A separable topological group has a countable dense subgroup. -/
theorem exists_countable_dense_subgroup {K : Type*} [Group K] [TopologicalSpace K]
    [SeparableSpace K] : ∃ D : Subgroup K, (D : Set K).Countable ∧ Dense (D : Set K) := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense K
  have : Countable S := hSc.to_subtype
  refine ⟨Subgroup.closure S, ?_, hSd.mono Subgroup.subset_closure⟩
  have h := FreeGroup.range_lift_eq_closure (f := (Subtype.val : S → K))
  rw [Subtype.range_coe] at h
  rw [← h, MonoidHom.coe_range]
  exact countable_range _

/-- The preimage of a dense subgroup under a continuous surjective homomorphism from a compact
group to a Hausdorff group is dense. -/
theorem dense_comap_of_surjective {G K : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] [Group K] [TopologicalSpace K] [T2Space K]
    (f : ContinuousMonoidHom G K) (hf : Function.Surjective f) (D : Subgroup K)
    (hD : Dense (D : Set K)) : Dense ((D.comap (f : G →* K) : Subgroup G) : Set G) := by
  set D' : Subgroup G := D.comap (f : G →* K)
  let H := D'.topologicalClosure
  have himg : IsClosed (f '' (H : Set G)) :=
    (D'.isClosed_topologicalClosure.isCompact.image f.continuous).isClosed
  have hDsub : (D : Set K) ⊆ f '' (H : Set G) := by
    intro d hd
    obtain ⟨g, rfl⟩ := hf d
    exact ⟨g, D'.le_topologicalClosure (Subgroup.mem_comap.2 hd), rfl⟩
  have huniv : f '' (H : Set G) = univ :=
    eq_univ_of_univ_subset (hD.closure_eq ▸ closure_minimal hDsub himg)
  intro g
  rw [← D'.topologicalClosure_coe]
  obtain ⟨h, hh, hfh⟩ : f g ∈ f '' (H : Set G) := huniv ▸ mem_univ _
  have hk : h⁻¹ * g ∈ D' := by
    refine Subgroup.mem_comap.2 ?_
    simp only [MonoidHom.coe_ofClass, map_mul, map_inv, hfh, inv_mul_cancel]
    exact D.one_mem
  have := H.mul_mem hh (D'.le_topologicalClosure hk)
  rwa [mul_inv_cancel_left] at this

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactLimits
section _Consolidated_004

/-!
# Connected intersections of nested compact sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CompactLimits

variable {X : Type*} [TopologicalSpace X] [NormalSpace X]

/-- A decreasing intersection of closed compact preconnected sets is preconnected. -/
theorem isPreconnected_iInter (K : ℕ → Set X) (hmono : Antitone K)
    (hcompact : ∀ n, IsCompact (K n)) (hclosed : ∀ n, IsClosed (K n))
    (hconnected : ∀ n, IsPreconnected (K n)) : IsPreconnected (⋂ n, K n) := by
  apply (isPreconnected_iff_subset_of_fully_disjoint_closed
    (isClosed_iInter hclosed)).mpr
  intro A B hA hB hcover hdisjoint
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA hB hdisjoint
  have hKU : (⋂ n, K n) ⊆ U ∪ V := hcover.trans (union_subset_union hAU hBV)
  obtain ⟨n, hn⟩ := exists_subset_nhds_of_isCompact' hmono.directed_ge hcompact
    hclosed ((hU.union hV).mem_nhdsSet.mpr hKU)
  have hsides : K n ⊆ U ∨ K n ⊆ V :=
    isPreconnected_iff_subset_of_disjoint.mp (hconnected n) U V hU hV hn
      (by rw [hUV.inter_eq, inter_empty])
  rcases hsides with hside | hside
  · left
    intro x hx
    rcases hcover hx with hxA | hxB
    · exact hxA
    · exact (hUV.notMem_of_mem_left (hside (mem_iInter.mp hx n)) (hBV hxB)).elim
  · right
    intro x hx
    rcases hcover hx with hxA | hxB
    · exact (hUV.notMem_of_mem_left (hAU hxA) (hside (mem_iInter.mp hx n))).elim
    · exact hxB

/-- A decreasing sequence of nonempty closed compact connected sets has connected intersection. -/
theorem isConnected_iInter (K : ℕ → Set X) (hmono : Antitone K)
    (hcompact : ∀ n, IsCompact (K n)) (hclosed : ∀ n, IsClosed (K n))
    (hconnected : ∀ n, IsConnected (K n)) : IsConnected (⋂ n, K n) :=
  ⟨IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K
    hmono.directed_ge (fun n ↦ (hconnected n).nonempty) hcompact hclosed,
   isPreconnected_iInter K hmono hcompact hclosed (fun n ↦ (hconnected n).isPreconnected)⟩

end TopologyByExample.CompactLimits

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.MetricBanachEmbedding
section _Consolidated_005

/-!
# A Banach-space embedding of an arbitrary metric space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology
namespace TopologyByExample.MetricBanachEmbedding
variable {X : Type*} [MetricSpace X]

/-- The distance from a point, normalized by subtracting the distance from a fixed base point. -/
def embed (o x : X) : BoundedContinuousFunction X ℝ :=
  BoundedContinuousFunction.ofNormedAddCommGroup
    (fun z ↦ dist x z - dist o z)
    ((continuous_const.dist continuous_id).sub (continuous_const.dist continuous_id))
    (dist x o) (fun z ↦ by simpa only [Real.norm_eq_abs] using abs_dist_sub_le x o z)

/-- Evaluating the embedding gives the normalized distance function. -/
@[simp] theorem embed_apply (o x z : X) : embed o x z = dist x z - dist o z := rfl

/-- The normalized distance embedding preserves distances exactly. -/
theorem isometry_embed (o : X) : Isometry (embed o) := by
  apply Isometry.of_dist_eq
  intro x y
  apply le_antisymm
  · apply (BoundedContinuousFunction.dist_le dist_nonneg).mpr
    intro z
    simpa only [Real.dist_eq, embed_apply, sub_sub_sub_cancel_right] using abs_dist_sub_le x y z
  · have h := BoundedContinuousFunction.dist_coe_le_dist (f := embed o x) (g := embed o y) y
    simpa [Real.dist_eq] using h

/-- A complete metric space has closed image under the embedding. -/
theorem isClosedEmbedding_embed [CompleteSpace X] (o : X) :
    IsClosedEmbedding (embed o) := (isometry_embed o).isClosedEmbedding

end TopologyByExample.MetricBanachEmbedding

end
end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.LocallyConnectedPaths
section _Consolidated_006

/-!
# Small connected chains in locally connected metric spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology TopologicalSpace Metric
namespace TopologyByExample.LocallyConnectedPaths
variable {X : Type*} [MetricSpace X] [LocallyConnectedSpace X]

/-- Two points belonging to one small open connected set. -/
def SmallLink (ε : ℝ) (x y : X) : Prop :=
  ∃ V : Set X, IsOpen V ∧ IsConnected V ∧ x ∈ V ∧ y ∈ V ∧
    ∀ u ∈ V, ∀ v ∈ V, dist u v < ε

/-- Local connectedness supplies connected neighbourhoods of small diameter. -/
theorem exists_small_neighbourhood (x : X) {ε : ℝ} (hε : 0 < ε) :
    ∃ V : Set X, IsOpen V ∧ IsConnected V ∧ x ∈ V ∧
      ∀ u ∈ V, ∀ v ∈ V, dist u v < ε := by
  obtain ⟨V, ⟨hVo, hxV, hVc⟩, hV⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp
      (ball_mem_nhds x (half_pos hε))
  refine ⟨V, hVo, hVc, hxV, fun u hu v hv ↦ ?_⟩
  have hu' : dist u x < ε / 2 := hV hu
  have hv' : dist v x < ε / 2 := hV hv
  calc
    dist u v ≤ dist u x + dist x v := dist_triangle _ _ _
    _ < ε := by rw [dist_comm x v]; linarith

/-- Connectedness turns small connected neighbourhoods into finite chains. -/
theorem smallLink_chain [PreconnectedSpace X] {ε : ℝ} (hε : 0 < ε) (x y : X) :
    Relation.ReflTransGen (SmallLink ε) x y := by
  let A : Set X := {z | Relation.ReflTransGen (SmallLink ε) x z}
  have hAo : IsOpen A := isOpen_iff_mem_nhds.mpr fun z hz ↦ by
    obtain ⟨V, hVo, hVc, hzV, hV⟩ := exists_small_neighbourhood z hε
    exact Filter.mem_of_superset (hVo.mem_nhds hzV) fun w hw ↦
      hz.tail ⟨V, hVo, hVc, hzV, hw, hV⟩
  have hAc : IsOpen Aᶜ := isOpen_iff_mem_nhds.mpr fun z hz ↦ by
    obtain ⟨V, hVo, hVc, hzV, hV⟩ := exists_small_neighbourhood z hε
    refine Filter.mem_of_superset (hVo.mem_nhds hzV) fun w hw hwA ↦ ?_
    exact hz (hwA.tail ⟨V, hVo, hVc, hw, hzV, hV⟩)
  have he : A = univ := IsClopen.eq_univ ⟨by simpa using hAc.isClosed_compl, hAo⟩
    ⟨x, Relation.ReflTransGen.refl⟩
  change y ∈ A
  rw [he]
  exact mem_univ y

/-- A small link whose witnessing neighbourhood lies in a prescribed set. -/
def SmallLinkWithin (ε : ℝ) (U : Set X) (x y : X) : Prop :=
  ∃ V : Set X, V ⊆ U ∧ IsOpen V ∧ IsConnected V ∧ x ∈ V ∧ y ∈ V ∧
    ∀ u ∈ V, ∀ v ∈ V, dist u v < ε

/-- Chains can be refined inside any connected open neighbourhood. -/
theorem smallLink_chain_within {U : Set X} (hU : IsOpen U) (hUc : IsPreconnected U)
    {ε : ℝ} (hε : 0 < ε) {x y : X} (hx : x ∈ U) (hy : y ∈ U) :
    Relation.ReflTransGen (SmallLinkWithin ε U) x y := by
  let : LocallyConnectedSpace U := hU.isOpenEmbedding_subtypeVal.locallyConnectedSpace
  let : PreconnectedSpace U := isPreconnected_iff_preconnectedSpace.mp hUc
  have h := smallLink_chain hε (⟨x, hx⟩ : U) ⟨y, hy⟩
  refine Relation.ReflTransGen.lift (fun z : U ↦ (z : X)) (fun a b hab ↦ ?_) _ _ h
  obtain ⟨V, hVo, hVc, ha, hb, hV⟩ := hab
  refine ⟨Subtype.val '' V, ?_, hU.isOpenMap_subtypeVal V hVo,
    hVc.image _ continuous_subtypeVal.continuousOn, mem_image_of_mem _ ha,
    mem_image_of_mem _ hb, ?_⟩
  · rintro z ⟨w, _, rfl⟩
    exact w.property
  · rintro u ⟨a, ha, rfl⟩ v ⟨b, hb, rfl⟩
    exact hV a ha b hb

/-- A reflexive transitive relation witness gives a finite sequence of links. -/
theorem finite_chain {α : Type*} {r : α → α → Prop} {a b : α}
    (h : Relation.ReflTransGen r a b) :
    ∃ n : ℕ, ∃ f : ℕ → α, f 0 = a ∧ f n = b ∧ ∀ i < n, r (f i) (f (i + 1)) := by
  classical
  induction h with
  | refl => exact ⟨0, fun _ ↦ a, rfl, rfl, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩
  | @tail b c hab hbc ih =>
    obtain ⟨n, f, hf0, hfn, hf⟩ := ih
    refine ⟨n + 1, Function.update f (n + 1) c, ?_, by simp, fun i hi ↦ ?_⟩
    · simpa using hf0
    · by_cases hin : i = n
      · subst i
        simpa [Function.update_of_ne (show n ≠ n + 1 by omega), hfn] using hbc
      · have hil : i < n := by omega
        simpa [Function.update_of_ne (show i ≠ n + 1 by omega),
          Function.update_of_ne (show i + 1 ≠ n + 1 by omega)] using hf i hil

/-- A connected open set admits finite refinements by small connected open sets. -/
theorem finite_small_chain_within {U : Set X} (hU : IsOpen U) (hUc : IsPreconnected U)
    {ε : ℝ} (hε : 0 < ε) {x y : X} (hx : x ∈ U) (hy : y ∈ U) :
    ∃ n : ℕ, ∃ f : ℕ → X, f 0 = x ∧ f n = y ∧
      ∀ i < n, SmallLinkWithin ε U (f i) (f (i + 1)) :=
  finite_chain (smallLink_chain_within hU hUc hε hx hy)

end TopologyByExample.LocallyConnectedPaths

end
end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.ConnectedPolygon
section _Consolidated_007

/-!
# Polygonal paths labelled by connected neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.LocallyConnectedPaths

/-- A finite concatenation tree, with an open connected set attached to every segment. -/
inductive Polygon (X : Type*) [TopologicalSpace X] : X → X → Type _
  /-- One segment whose endpoints belong to the specified connected open set. -/
  | segment {x y : X} (U : Set X) (ho : IsOpen U) (hc : IsConnected U)
      (hx : x ∈ U) (hy : y ∈ U) : Polygon X x y
  /-- Concatenate two trees at their common endpoint. -/
  | join {x y z : X} (left : Polygon X x y) (right : Polygon X y z) : Polygon X x z

namespace Polygon
variable {X : Type*} [TopologicalSpace X]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Realize the tree as a polygonal path in a real normed space. -/
def path (e : X → E) {x y : X} : Polygon X x y → Path (e x) (e y)
  | .segment _ _ _ _ _ => Path.segment _ _
  | .join p q => (path e p).trans (path e q)

/-- Every labelled neighbourhood lies inside the specified set. -/
def Within (S : Set X) {x y : X} : Polygon X x y → Prop
  | .segment U _ _ _ _ => U ⊆ S
  | .join p q => Within S p ∧ Within S q

/-- Every labelled neighbourhood has its pairwise distances bounded by the given number. -/
def Small (d : X → X → ℝ) (δ : ℝ) {x y : X} : Polygon X x y → Prop
  | .segment U _ _ _ _ => ∀ a ∈ U, ∀ b ∈ U, d a b ≤ δ
  | .join p q => Small d δ p ∧ Small d δ q

/-- Containment of all labelled sets is monotone in the ambient set. -/
theorem Within.mono {S T : Set X} (hST : S ⊆ T) {x y : X} {p : Polygon X x y}
    (hp : Within S p) : Within T p := by
  induction p with
  | segment U ho hc hx hy => exact hp.trans hST
  | join p q ihp ihq => exact ⟨ihp hp.1, ihq hp.2⟩

/-- Convex sets containing the labelled neighbourhoods contain the whole path. -/
theorem path_mem {S : Set X} {T : Set E} (hT : Convex ℝ T) {e : X → E}
    (he : ∀ x ∈ S, e x ∈ T) {x y : X} (p : Polygon X x y) (hp : Within S p)
    (t : unitInterval) : path e p t ∈ T := by
  induction p generalizing t with
  | segment U ho hc hx hy =>
    have hseg := hT.segment_subset (he _ (hp hx)) (he _ (hp hy))
    apply hseg
    exact (Path.range_segment _ _).le ⟨t, rfl⟩
  | join p q ihp ihq =>
    change ((path e p).trans (path e q)) t ∈ T
    rw [Path.trans_apply]
    split_ifs
    · exact ihp hp.1 _
    · exact ihq hp.2 _

omit [NormedSpace ℝ E] in
/-- Concatenating uniformly close pairs of paths preserves the same pointwise bound. -/
theorem dist_trans_le {x y z : E} (p p' : Path x y) (q q' : Path y z) {δ : ℝ}
    (hp : ∀ t, dist (p t) (p' t) ≤ δ) (hq : ∀ t, dist (q t) (q' t) ≤ δ)
    (t : unitInterval) : dist ((p.trans q) t) ((p'.trans q') t) ≤ δ := by
  simp only [Path.trans_apply]
  split_ifs
  · exact hp _
  · exact hq _

end Polygon
end TopologyByExample.LocallyConnectedPaths

end
end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.ConnectedPolygonRefinement
section _Consolidated_008

/-!
# Refining connected polygonal paths

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology TopologicalSpace Metric
namespace TopologyByExample.LocallyConnectedPaths
variable {X : Type*} [MetricSpace X] [LocallyConnectedSpace X]

/-- A point has a small connected open neighbourhood inside any given open set. -/
theorem smallLinkWithin_self {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U)
    {ε : ℝ} (hε : 0 < ε) : SmallLinkWithin ε U x x := by
  obtain ⟨V, ⟨hVo, hxV, hVc⟩, hV⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp
      (Filter.inter_mem (hU.mem_nhds hx) (ball_mem_nhds x (half_pos hε)))
  refine ⟨V, fun z hz ↦ (hV hz).1, hVo, hVc, hxV, hxV, fun a ha b hb ↦ ?_⟩
  have ha' : dist a x < ε / 2 := (hV ha).2
  have hb' : dist b x < ε / 2 := (hV hb).2
  calc
    dist a b ≤ dist a x + dist x b := dist_triangle _ _ _
    _ < ε := by rw [dist_comm x b]; linarith

omit [LocallyConnectedSpace X] in
/-- A finite small-link chain gives a polygon with equally small labelled sets. -/
theorem exists_polygon_of_chain {ε : ℝ} {U : Set X} {x y : X}
    (hself : SmallLinkWithin ε U x x)
    (h : Relation.ReflTransGen (SmallLinkWithin ε U) x y) :
    ∃ p : Polygon X x y, p.Small dist ε ∧ p.Within U := by
  induction h with
  | refl =>
    obtain ⟨V, hVU, hVo, hVc, hx, _, hV⟩ := hself
    exact ⟨.segment V hVo hVc hx hx, fun a ha b hb ↦ (hV a ha b hb).le, hVU⟩
  | @tail b c hab hbc ih =>
    obtain ⟨p, hp, hpin⟩ := ih
    obtain ⟨V, hVU, hVo, hVc, hb, hc, hV⟩ := hbc
    exact ⟨.join p (.segment V hVo hVc hb hc),
      ⟨hp, fun a ha b hb ↦ (hV a ha b hb).le⟩, hpin, hVU⟩

/-- Any two points in a connected open set admit arbitrarily small polygonal refinements. -/
theorem exists_small_polygon {U : Set X} (hU : IsOpen U) (hUc : IsPreconnected U)
    {ε : ℝ} (hε : 0 < ε) {x y : X} (hx : x ∈ U) (hy : y ∈ U) :
    ∃ p : Polygon X x y, p.Small dist ε ∧ p.Within U :=
  exists_polygon_of_chain (smallLinkWithin_self hU hx hε)
    (smallLink_chain_within hU hUc hε hx hy)

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

omit [LocallyConnectedSpace X] in
/-- Every point on a small polygon is close to a vertex in the original metric space. -/
theorem polygon_near_vertex {e : X → E} (he : Isometry e) {δ : ℝ}
    {x y : X} (p : Polygon X x y) (hp : p.Small dist δ)
    {S : Set X} (hS : p.Within S) (t : unitInterval) :
    ∃ z ∈ S, dist (Polygon.path e p t) (e z) ≤ δ := by
  induction p generalizing t with
  | @segment x y U ho hc hx hy =>
    refine ⟨x, hS hx, ?_⟩
    have hball (z : X) (hz : z ∈ U) : e z ∈ closedBall (e x) δ := by
      change dist (e z) (e x) ≤ δ
      rw [he.dist_eq]
      exact hp z hz x hx
    exact Polygon.path_mem (convex_closedBall (e x) δ) hball
      (.segment U ho hc hx hy) (Subset.refl U) t
  | join p q ihp ihq =>
    change ∃ z ∈ S, dist (((Polygon.path e p).trans (Polygon.path e q)) t) (e z) ≤ δ
    rw [Path.trans_apply]
    split_ifs
    · exact ihp hp.1 hS.1 _
    · exact ihq hp.2 hS.2 _

/-- Refining each leaf preserves its ambient set and changes the path by a controlled amount. -/
theorem exists_polygon_refinement {e : X → E} (he : Isometry e)
    {ε δ : ℝ} (hε : 0 < ε) {x y : X} (p : Polygon X x y) (hp : p.Small dist δ) :
    ∃ q : Polygon X x y, q.Small dist ε ∧
      (∀ S, p.Within S → q.Within S) ∧
      ∀ t, dist (Polygon.path e q t) (Polygon.path e p t) ≤ 2 * δ := by
  induction p with
  | @segment x y U ho hc hx hy =>
    obtain ⟨q, hq, hqin⟩ := exists_small_polygon ho hc.isPreconnected hε hx hy
    have hball (z : X) (hz : z ∈ U) : e z ∈ closedBall (e x) δ := by
      change dist (e z) (e x) ≤ δ
      rw [he.dist_eq]
      exact hp z hz x hx
    refine ⟨q, hq, fun S hS ↦ hqin.mono hS, fun t ↦ ?_⟩
    have hnew := Polygon.path_mem (convex_closedBall (e x) δ) hball q hqin t
    have hold := Polygon.path_mem (convex_closedBall (e x) δ) hball
      (.segment U ho hc hx hy) (Subset.refl U) t
    have htri := dist_triangle (Polygon.path e q t) (e x)
      (Polygon.path e (.segment U ho hc hx hy) t)
    rw [dist_comm (e x)] at htri
    change dist _ _ ≤ δ at hnew hold
    linarith
  | join p q ihp ihq =>
    obtain ⟨p', hp', hpin, hpd⟩ := ihp hp.1
    obtain ⟨q', hq', hqin, hqd⟩ := ihq hp.2
    refine ⟨.join p' q', ⟨hp', hq'⟩, fun S hS ↦ ⟨hpin S hS.1, hqin S hS.2⟩, ?_⟩
    exact Polygon.dist_trans_le _ _ _ _ hpd hqd

end TopologyByExample.LocallyConnectedPaths

end
end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.ConnectedPolygonLimit
section _Consolidated_009

/-!
# Limits of connected polygon refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology TopologicalSpace Metric Filter
namespace TopologyByExample.LocallyConnectedPaths
variable {X : Type*} [MetricSpace X] [LocallyConnectedSpace X]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Successively refined polygons converge to a path in the closure of the embedded open set. -/
theorem exists_path_in_closure {e : X → E} (he : Isometry e)
    {U : Set X} (hU : IsOpen U) (hUc : IsPreconnected U) {x y : X}
    (hx : x ∈ U) (hy : y ∈ U) :
    ∃ p : Path (e x) (e y), range p ⊆ closure (e '' U) := by
  classical
  let A (n : ℕ) := {p : Polygon X x y // p.Small dist ((1 / 2 : ℝ) ^ n) ∧ p.Within U}
  obtain ⟨p₀, hp₀, hp₀U⟩ := exists_small_polygon hU hUc (show (0 : ℝ) < 1 by norm_num) hx hy
  have step (n : ℕ) (p : A n) : ∃ q : A (n + 1),
      ∀ t, dist (Polygon.path e q.val t) (Polygon.path e p.val t) ≤ 2 * (1 / 2 : ℝ) ^ n := by
    obtain ⟨q, hq, hqin, hdist⟩ := exists_polygon_refinement he
      (show 0 < (1 / 2 : ℝ) ^ (n + 1) by positivity) p.val p.property.1
    exact ⟨⟨q, hq, hqin U p.property.2⟩, hdist⟩
  choose next hnext using step
  let p : (n : ℕ) → A n := Nat.rec ⟨p₀, by simpa using hp₀, hp₀U⟩ next
  let f : ℕ → C(unitInterval, E) := fun n ↦ (Polygon.path e (p n).val).toContinuousMap
  have hcauchy : CauchySeq f := by
    apply cauchySeq_of_le_geometric (1 / 2 : ℝ) 2 (by norm_num)
    intro n
    apply (ContinuousMap.dist_le (by positivity)).mpr
    intro t
    rw [dist_comm]
    exact hnext n (p n) t
  obtain ⟨g, hg⟩ := cauchySeq_tendsto_of_complete hcauchy
  have heval (t : unitInterval) : Tendsto (fun n ↦ f n t) atTop (𝓝 (g t)) :=
    ((continuous_eval_const t).tendsto g).comp hg
  have h0 : g 0 = e x := by
    have h : e x = g 0 := by simpa [f] using heval 0
    exact h.symm
  have h1 : g 1 = e y := by
    have h : e y = g 1 := by simpa [f] using heval 1
    exact h.symm
  refine ⟨{ toContinuousMap := g, source' := h0, target' := h1 }, ?_⟩
  rintro _ ⟨t, rfl⟩
  change g t ∈ closure (e '' U)
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  have hpow : ∀ᶠ n : ℕ in atTop, (1 / 2 : ℝ) ^ n < ε / 2 :=
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num : (1 / 2 : ℝ) < 1)).eventually (gt_mem_nhds (half_pos hε))
  have hclose : ∀ᶠ n : ℕ in atTop, dist (f n t) (g t) < ε / 2 :=
    (tendsto_iff_dist_tendsto_zero.mp (heval t)).eventually (gt_mem_nhds (half_pos hε))
  obtain ⟨n, hn, hn'⟩ := (hpow.and hclose).exists
  obtain ⟨z, hz, hzd⟩ := polygon_near_vertex he (p n).val (p n).property.1 (p n).property.2 t
  refine ⟨e z, ⟨z, hz, rfl⟩, ?_⟩
  have hb : dist (g t) (e z) < ε := by
    have ht := dist_triangle (g t) (f n t) (e z)
    have hzd' : dist (f n t) (e z) ≤ (1 / 2 : ℝ) ^ n := hzd
    have hn'' : dist (g t) (f n t) < ε / 2 := by simpa only [dist_comm] using hn'
    linarith
  simpa [dist_comm] using hb

end TopologyByExample.LocallyConnectedPaths

end
end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.CompleteLocallyConnected
section _Consolidated_010

/-!
# Local path connectedness of complete locally connected metric spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology TopologicalSpace Metric Filter
namespace TopologyByExample.LocallyConnectedPaths
variable {X : Type*} [MetricSpace X] [LocallyConnectedSpace X] [CompleteSpace X]

/-- Two points of a connected open set can be joined inside its closure. -/
theorem exists_path_in_closure_complete {U : Set X} (hU : IsOpen U)
    (hUc : IsPreconnected U) {x y : X} (hx : x ∈ U) (hy : y ∈ U) :
    ∃ p : Path x y, range p ⊆ closure U := by
  classical
  let e := MetricBanachEmbedding.embed x
  have he := MetricBanachEmbedding.isometry_embed x
  have hec := MetricBanachEmbedding.isClosedEmbedding_embed x
  obtain ⟨p, hp⟩ := exists_path_in_closure he hU hUc hx hy
  have hsub : closure (e '' U) ⊆ range e := closure_minimal
    (by rintro z ⟨w, _, rfl⟩; exact mem_range_self _) hec.isClosed_range
  have hpre (t : unitInterval) : ∃ z, e z = p t := hsub (hp (mem_range_self t))
  choose r hr using hpre
  have hrc : Continuous r := he.isEmbedding.isInducing.continuous_iff.mpr (by
    change Continuous (fun t ↦ e (r t))
    exact p.continuous.congr fun t ↦ (hr t).symm)
  have h0 : r 0 = x := he.injective ((hr 0).trans p.source)
  have h1 : r 1 = y := he.injective ((hr 1).trans p.target)
  refine ⟨{ toFun := r, continuous_toFun := hrc, source' := h0, target' := h1 }, ?_⟩
  rintro _ ⟨t, rfl⟩
  rw [he.isEmbedding.closure_eq_preimage_closure_image]
  change e (r t) ∈ closure (e '' U)
  rw [hr]
  exact hp (mem_range_self t)

/-- A complete locally connected metric space is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace X := by
  constructor
  intro x
  rw [hasBasis_self]
  intro O hO
  obtain ⟨K, hKnhds, hKclosed, hKO⟩ := exists_mem_nhds_isClosed_subset hO
  obtain ⟨V, ⟨hVo, hxV, hVc⟩, hVK⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp hKnhds
  have hcl : closure V ⊆ O := (closure_minimal hVK hKclosed).trans hKO
  have hVpath : V ⊆ pathComponentIn O x := by
    intro y hy
    obtain ⟨p, hp⟩ := exists_path_in_closure_complete hVo hVc.isPreconnected hxV hy
    exact ⟨p, fun t ↦ hcl (hp (mem_range_self t))⟩
  exact ⟨pathComponentIn O x, Filter.mem_of_superset (hVo.mem_nhds hxV) hVpath,
    isPathConnected_pathComponentIn (mem_of_mem_nhds hO), pathComponentIn_subset⟩

end TopologyByExample.LocallyConnectedPaths

namespace TopologyByExample

/-- Every completely metrizable locally connected space is locally path connected. -/
theorem locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
    {Y : Type*} [TopologicalSpace Y] [IsCompletelyMetrizableSpace Y]
    [LocallyConnectedSpace Y] : LocallyPathConnectedSpace Y := by
  let := upgradeIsCompletelyMetrizable Y
  exact LocallyConnectedPaths.locallyPathConnectedSpace

end TopologyByExample

end
end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.DenseTranslates
section _Consolidated_011

/-!
# Disjoint open sets with dense unions of finitely many translates

Call an open set large if finitely many right translates have dense union.
In an infinite Hausdorff group with continuous right translations, a large open
set U contains two disjoint large open sets. Indeed, choose a finite set K of
nonidentity elements such that a dense set of points returns to U under some
right translation from K. Take a maximal open subset A of U disjoint from all
its K-translates. Maximality makes A large, and the union of those translates
intersected with U gives the second large open set.

As a consequence, a meagre Hausdorff group with continuous right translations is the
product `A · C` of a nowhere dense set `A` and a countable set `C`. Finitely many
translations send pieces of a dense open set `W n` into `V n`. To pack a meagre cover
into the disjoint open sets `V n`, include the complement of `W (n + 1)` in the `n`-th
piece too; a point that is missed must already lie outside `W 0`. Reversing the
multiplication gives the form `C · A` when left translations are continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Function
open scoped Pointwise

namespace TopologyByExample.DenseTranslates

variable {G : Type*} [Group G] [TopologicalSpace G]

private def Large (U : Set G) : Prop :=
  IsOpen U ∧ ∃ F : Set G, F.Finite ∧
    ∀ O : Set G, IsOpen O → O.Nonempty → ∃ x ∈ O, ∃ f ∈ F, x * f ∈ U

private def Avoids (K A : Set G) : Prop :=
  ∀ x ∈ A, ∀ k ∈ K, x * k ∉ A

private theorem maximal_open (K U : Set G) :
    ∃ A, Maximal (fun A ↦ IsOpen A ∧ A ⊆ U ∧ Avoids K A) A := by
  apply zorn_le₀ {A | IsOpen A ∧ A ⊆ U ∧ Avoids K A}
  intro c hc hchain
  refine ⟨⋃₀ c, ⟨isOpen_sUnion fun V hv ↦ (hc hv).1,
    sUnion_subset fun V hv ↦ (hc hv).2.1, ?_⟩, fun V hv ↦ subset_sUnion_of_mem hv⟩
  intro x hx k hk hy
  obtain ⟨P, hp, hxp⟩ := mem_sUnion.mp hx
  obtain ⟨Q, hq, hyq⟩ := mem_sUnion.mp hy
  rcases hchain.total hp hq with hpq | hqp
  · exact (hc hq).2.2 _ (hpq hxp) _ hk hyq
  · exact (hc hp).2.2 _ hxp _ hk (hqp hyq)

variable [T2Space G] (h : ∀ g : G, Continuous (fun x : G ↦ x * g))

include h in
private theorem small_open {K : Set G} (hK : K.Finite) (h1 : 1 ∉ K) (x : G) :
    ∃ V : Set G, IsOpen V ∧ x ∈ V ∧ Avoids K V := by
  have := hK.to_subtype
  have hne (k : K) : x ≠ x * k.val := fun he ↦
    h1 ((mul_left_cancel ((mul_one x).trans he)).symm ▸ k.property)
  choose P Q hp hq hxp hxq hd using fun k ↦ t2_separation (hne k)
  refine ⟨⋂ k : K, P k ∩ (fun y ↦ y * k.val) ⁻¹' Q k,
    isOpen_iInter_of_finite fun k ↦ (hp k).inter ((hq k).preimage (h _)),
    mem_iInter.mpr fun k ↦ ⟨hxp k, hxq k⟩, ?_⟩
  intro y hy k hk hz
  exact disjoint_left.mp (hd ⟨k, hk⟩)
    (mem_iInter.mp hz ⟨k, hk⟩).1 (mem_iInter.mp hy ⟨k, hk⟩).2

include h in
private theorem maximal_large {K U A : Set G} (hK : K.Finite) (h1 : 1 ∉ K)
    (hu : Large U) (ha : Maximal (fun A ↦ IsOpen A ∧ A ⊆ U ∧ Avoids K A) A) :
    Large A := by
  obtain ⟨hU, F, hF, hd⟩ := hu
  let L := insert 1 (K ∪ (fun k ↦ k⁻¹) '' K)
  have hl : L.Finite := (hK.union (hK.image _)).insert _
  refine ⟨ha.1.1, F * L, hF.mul hl, ?_⟩
  intro O ho hne
  obtain ⟨x, hx, f, hf, hxf⟩ := hd O ho hne
  obtain ⟨V, hv, hxv, hav⟩ := small_open h hK h1 (x * f)
  let W := (V ∩ U) ∩ (fun y ↦ y * f⁻¹) ⁻¹' O
  have hw : IsOpen W := (hv.inter hU).inter (ho.preimage (h _))
  have hxw : x * f ∈ W := ⟨⟨hxv, hxf⟩, by simpa using hx⟩
  by_contra hno
  have avoid (y : G) (hy : y ∈ W) (k : G) (hk : k ∈ L) : y * k ∉ A := by
    intro hay
    exact hno ⟨y * f⁻¹, hy.2, f * k, mem_mul.mpr ⟨f, hf, k, hk, rfl⟩,
      by simpa [← mul_assoc] using hay⟩
  have hnew : Avoids K (A ∪ W) := by
    intro y hy k hk hz
    rcases hy with hy | hy <;> rcases hz with hz | hz
    · exact ha.1.2.2 _ hy _ hk hz
    · exact avoid _ hz k⁻¹ (Or.inr (Or.inr ⟨k, hk, rfl⟩)) (by simpa using hy)
    · exact avoid _ hy k (Or.inr (Or.inl hk)) hz
    · exact hav _ hy.1.1 _ hk hz.1.1
  have hsub : A ∪ W ⊆ A := ha.2
    ⟨ha.1.1.union hw, union_subset ha.1.2.1 (fun _ hy ↦ hy.1.2), hnew⟩ subset_union_left
  exact avoid _ hxw 1 (mem_insert _ _) (by simpa using hsub (Or.inr hxw))

include h in
private theorem split [Infinite G] {U : Set G} (hu : Large U) :
    ∃ A B : Set G, Large A ∧ Large B ∧ A ⊆ U ∧ B ⊆ U ∧ Disjoint A B := by
  obtain ⟨F, hF, hd⟩ := hu.2
  obtain ⟨s, hs⟩ := (hF.image (fun f ↦ f⁻¹)).exists_notMem
  let K := (fun f ↦ s * f) '' F
  have hK : K.Finite := hF.image _
  have h1 : 1 ∉ K := by
    rintro ⟨f, hf, he⟩
    exact hs ⟨f, hf, (eq_inv_of_mul_eq_one_left he).symm⟩
  obtain ⟨A, ha⟩ := maximal_open K U
  have hA := maximal_large h hK h1 hu ha
  let B := U ∩ ⋃ k ∈ K, (fun x ↦ x * k⁻¹) ⁻¹' A
  refine ⟨A, B, hA, ?_, ha.1.2.1, inter_subset_left, ?_⟩
  · obtain ⟨E, hE, hdA⟩ := hA.2
    refine ⟨hu.1.inter (isOpen_biUnion fun k _ ↦ hA.1.preimage (h _)), E * K, hE.mul hK, ?_⟩
    intro O ho hne
    obtain ⟨x, hx, e, he, hxe⟩ := hdA O ho hne
    let W := (fun y ↦ y * (e * s)⁻¹) ⁻¹' (O ∩ (fun z ↦ z * e) ⁻¹' A)
    have hw : IsOpen W := (ho.inter (hA.1.preimage (h _))).preimage (h _)
    have hxw : x * (e * s) ∈ W := by
      change x * (e * s) * (e * s)⁻¹ ∈ O ∩ (fun z ↦ z * e) ⁻¹' A
      rw [mul_inv_cancel_right]
      exact ⟨hx, hxe⟩
    obtain ⟨y, hy, f, hf, hyf⟩ := hd W hw ⟨_, hxw⟩
    have hk : s * f ∈ K := ⟨f, hf, rfl⟩
    refine ⟨y * (e * s)⁻¹, hy.1, e * (s * f), mem_mul.mpr ⟨e, he, _, hk, rfl⟩, ?_⟩
    refine ⟨by simpa [← mul_assoc] using hyf,
      mem_iUnion₂.mpr ⟨s * f, hk, ?_⟩⟩
    change y * (e * s)⁻¹ * (e * (s * f)) * (s * f)⁻¹ ∈ A
    rw [← mul_assoc, mul_inv_cancel_right]
    exact hy.2
  · apply disjoint_left.mpr
    intro x hx hxb
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hxb.2
    exact ha.1.2.2 _ hxk k hk (by simpa using hx)

/-- In an infinite Hausdorff group with continuous right translations there are
pairwise disjoint open sets, each with a dense union of finitely many translates. -/
public theorem exists_disjoint_large (G : Type*) [Group G] [TopologicalSpace G] [T2Space G]
    [Infinite G] (h : ∀ g : G, Continuous (fun x : G ↦ x * g)) :
    ∃ (V : ℕ → Set G) (F : ℕ → Set G), (∀ n, IsOpen (V n)) ∧ Pairwise (Disjoint on V) ∧
      (∀ n, (F n).Finite ∧ Dense (⋃ f ∈ F n, {x : G | x * f ∈ V n})) := by
  have start : Large (univ : Set G) := by
    refine ⟨isOpen_univ, {1}, finite_singleton _, ?_⟩
    rintro O _ ⟨x, hx⟩
    exact ⟨x, hx, 1, mem_singleton _, mem_univ _⟩
  let S := {U : Set G // Large U}
  have step (U : S) : ∃ A B : S, A.val ⊆ U.val ∧ B.val ⊆ U.val ∧ Disjoint A.val B.val := by
    obtain ⟨A, B, ha, hb, hau, hbu, hd⟩ := split h U.property
    exact ⟨⟨A, ha⟩, ⟨B, hb⟩, hau, hbu, hd⟩
  choose a b ha hb hd using step
  let u : ℕ → S := Nat.rec ⟨univ, start⟩ fun _ s ↦ b s
  have hu : Antitone (fun i ↦ (u i).val) := antitone_nat_of_succ_le fun i ↦ hb _
  let V (i : ℕ) := (a (u i)).val
  have hV (i : ℕ) : Large (V i) := (a (u i)).property
  have sep {i j : ℕ} (hij : i < j) : Disjoint (V i) (V j) :=
    (hd (u i)).mono_right ((ha (u j)).trans (hu (Nat.succ_le_of_lt hij)))
  choose F hF hf using fun i ↦ (hV i).2
  refine ⟨V, F, fun i ↦ (hV i).1, fun i j hij ↦ ?_, fun i ↦ ⟨hF i, ?_⟩⟩
  · exact (lt_or_gt_of_ne hij).elim sep fun hji ↦ (sep hji).symm
  · rw [dense_iff_inter_open]
    intro O ho hne
    obtain ⟨x, hx, f, hf, hxf⟩ := hf i O ho hne
    exact ⟨x, hx, mem_iUnion₂.mpr ⟨f, hf, hxf⟩⟩

end TopologyByExample.DenseTranslates

namespace TopologyByExample.DenseTranslates

open Topology MulOpposite

/-- Nowhere dense pieces in pairwise disjoint open sets have nowhere dense union. -/
public theorem isNowhereDense_iUnion_inter {X : Type*} [TopologicalSpace X] (V B : ℕ → Set X)
    (ho : ∀ n, IsOpen (V n)) (hd : Pairwise (Disjoint on V))
    (hn : ∀ n, IsNowhereDense (B n)) :
    IsNowhereDense (⋃ n, V n ∩ B n) := by
  let A := ⋃ n, V n ∩ B n
  rw [isNowhereDense_iff_forall_notMem_nhds]
  intro x hx hcl
  obtain ⟨n, hv, hb⟩ := mem_iUnion.mp hx
  have hsub : A ⊆ (V n)ᶜ ∪ B n := by
    intro y hy
    obtain ⟨m, hm, hbm⟩ := mem_iUnion.mp hy
    by_cases h : m = n
    · exact .inr (h ▸ hbm)
    exact .inl fun h' ↦ disjoint_left.mp (hd h) hm h'
  have hdense := closure_mono hsub
  rw [closure_union, (ho n).isClosed_compl.closure_eq] at hdense
  apply isNowhereDense_iff_forall_notMem_nhds.mp (hn n) x hb
  filter_upwards [hcl, (ho n).mem_nhds hv] with y hy hyv
  exact (hdense hy).resolve_left fun h ↦ h hyv

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- A meagre Hausdorff group with continuous right translations is the product `A · C` of a
nowhere dense set `A` and a countable set `C`. -/
public theorem exists_isNowhereDense_countable_mul_eq [T2Space G]
    (h : ∀ g : G, Continuous (fun x : G ↦ x * g)) (hm : IsMeagre (univ : Set G)) :
    ∃ A C : Set G, IsNowhereDense A ∧ C.Countable ∧ ∀ x : G, ∃ a ∈ A, ∃ c ∈ C, x = a * c := by
  obtain ⟨S, hs, hc, hcov⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  obtain ⟨s, hs', h1⟩ := mem_sUnion.mp (hcov (mem_univ (1 : G)))
  obtain ⟨A, rfl⟩ := hc.exists_eq_range ⟨s, hs'⟩
  have hi : Infinite G := by
    by_contra! hf
    have he := (isOpen_discrete s).interior_eq
    rw [← he] at h1
    exact disjoint_left.mp (isNowhereDense_iff_disjoint.mp (hs s hs'))
      (interior_subset h1) (interior_mono subset_closure h1)
  obtain ⟨V, F, ho, hd, hf⟩ := exists_disjoint_large G h
  let W (n : ℕ) := ⋃ f ∈ F n, {x : G | x * f ∈ V n}
  have hw (n : ℕ) : IsNowhereDense (W n)ᶜ := by
    refine (isClosed_compl_and_isNowhereDense_compl.mpr ⟨?_, (hf n).2⟩).2
    exact isOpen_biUnion fun f _ ↦ (ho n).preimage (h f)
  let D (n : ℕ) := A n ∪ (W (n + 1))ᶜ
  let r (c : G) : G ≃ₜ G := ⟨Equiv.mulRight c, h c, h c⁻¹⟩
  let B (n : ℕ) := ⋃ f : F n, (r f.val) '' D n
  have hb (n : ℕ) : IsNowhereDense (B n) := by
    have : Finite (F n) := (hf n).1
    apply IsNowhereDense.iUnion
    intro f
    exact (r f.val).isInducing.isNowhereDense_image
      ((hs _ (mem_range_self n)).union (hw (n + 1)))
  let P := (W 0)ᶜ ∪ ⋃ n, V n ∩ B n
  let C : Set G := insert 1 ((fun f : G ↦ f⁻¹) '' (⋃ n, F n))
  refine ⟨P, C, (hw 0).union (isNowhereDense_iUnion_inter V B ho hd hb), ?_, ?_⟩
  · exact ((countable_iUnion fun n ↦ (hf n).1.countable).image _).insert _
  intro x
  by_contra hx'
  have hall (n : ℕ) (hx : x ∈ W n) : x ∉ D n := by
    intro hxd
    obtain ⟨f, hfn, hxf⟩ := mem_iUnion₂.mp hx
    apply hx'
    refine ⟨x * f, .inr (mem_iUnion.mpr ⟨n, hxf, ?_⟩), f⁻¹,
      .inr (mem_image_of_mem _ (mem_iUnion.mpr ⟨n, hfn⟩)), by simp⟩
    exact mem_iUnion.mpr ⟨⟨f, hfn⟩, x, hxd, rfl⟩
  have hx (n : ℕ) : x ∈ W n := by
    induction n with
    | zero =>
      by_contra hx
      exact hx' ⟨x, .inl hx, 1, mem_insert _ _, (mul_one _).symm⟩
    | succ n ih =>
      by_contra hx
      exact hall n ih (.inr hx)
  obtain ⟨_, ⟨n, rfl⟩, hxn⟩ := mem_sUnion.mp (hcov (mem_univ x))
  exact hall n (hx n) (.inl hxn)

/-- If right translations are continuous and `G = A · C` with `A` nowhere dense and `C`
countable, then `G` is meagre. -/
public theorem isMeagre_univ_of_mul_eq (h : ∀ g : G, Continuous (fun x : G ↦ x * g))
    {A C : Set G} (hA : IsNowhereDense A) (hC : C.Countable)
    (cover : ∀ x : G, ∃ a ∈ A, ∃ c ∈ C, x = a * c) : IsMeagre (univ : Set G) := by
  let r (c : G) : G ≃ₜ G := ⟨Equiv.mulRight c, h c, h c⁻¹⟩
  apply (isMeagre_biUnion hC (f := fun c ↦ r c '' A)
    (fun c _ ↦ ((r c).isInducing.isNowhereDense_image hA).isMeagre)).mono
  intro g _
  obtain ⟨a, ha, c, hc, rfl⟩ := cover g
  exact mem_iUnion₂.mpr ⟨c, hc, a, ha, rfl⟩

/-- A meagre Hausdorff group with continuous left translations is the product `C · A` of a
countable set `C` and a nowhere dense set `A`. -/
public theorem exists_countable_isNowhereDense_mul_eq [T2Space G]
    (h : ∀ g : G, Continuous (fun x : G ↦ g * x)) (hm : IsMeagre (univ : Set G)) :
    ∃ A C : Set G, IsNowhereDense A ∧ C.Countable ∧ ∀ x : G, ∃ c ∈ C, ∃ a ∈ A, x = c * a := by
  have hop (g : Gᵐᵒᵖ) : Continuous (fun x : Gᵐᵒᵖ ↦ x * g) :=
    continuous_op.comp ((h g.unop).comp continuous_unop)
  have hm' : IsMeagre (univ : Set Gᵐᵒᵖ) := by
    simpa only [image_univ, opHomeomorph.surjective.range_eq] using
      opHomeomorph.isInducing.isMeagre_image hm
  obtain ⟨B, D, hB, hD, hcover⟩ := exists_isNowhereDense_countable_mul_eq hop hm'
  refine ⟨unop '' B, unop '' D, opHomeomorph.symm.isInducing.isNowhereDense_image hB,
    hD.image _, fun g ↦ ?_⟩
  obtain ⟨b, hb, d, hd, he⟩ := hcover (op g)
  exact ⟨unop d, mem_image_of_mem _ hd, unop b, mem_image_of_mem _ hb, congrArg unop he⟩

end TopologyByExample.DenseTranslates

end _Consolidated_011

-- Source: TopologyByExample.Theorems.FiniteFibreDisconnected
section _Consolidated_012

/-!
# Total disconnectedness from finite fibres

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Topology
namespace TopologyByExample

/-- A continuous map with finite fibres into a totally disconnected space makes its
T₁ domain totally disconnected. -/
theorem totallyDisconnectedSpace_of_finite_fibres
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T1Space X]
    [TotallyDisconnectedSpace Y] {f : X → Y} (hf : Continuous f)
    (hfin : ∀ y, (f ⁻¹' {y}).Finite) : TotallyDisconnectedSpace X := by
  rw [totallyDisconnectedSpace_iff]
  intro S _ hS
  rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact Set.subsingleton_empty
  have him := (hS.image f hf.continuousOn).subsingleton
  have hsub : S ⊆ f ⁻¹' {f x} := by
    intro z hz
    exact him ⟨z, hz, rfl⟩ ⟨x, hx, rfl⟩
  exact hS.isDiscrete_iff_subsingleton.mp ((hfin (f x)).subset hsub).isDiscrete

end TopologyByExample

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.InfiniteProductNoIsolatedPoints
section _Consolidated_013

/-!
# Infinite products have no isolated points

* `TopologyByExample.perfectSpace_pi_of_infinite`: a product of infinitely many spaces with at
  least two points each has no isolated points.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- A product of infinitely many topological spaces, each with at least two points, has no
isolated points: a basic open set restricts only finitely many coordinates, and a point can be
changed at any other coordinate. -/
theorem perfectSpace_pi_of_infinite {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    [Infinite ι] [∀ i, Nontrivial (A i)] : PerfectSpace (∀ i, A i) := by
  classical
  refine perfectSpace_iff_forall_not_isolated.2 fun x ↦ ?_
  rw [← mem_closure_iff_nhdsWithin_neBot]
  refine mem_closure_iff.2 fun o ho hxo ↦ ?_
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 ho x hxo
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset I
  obtain ⟨y, hy⟩ := exists_ne (x i)
  refine ⟨Function.update x i y, hsub fun a ha ↦ ?_, fun h ↦ hy ?_⟩
  · have hai : a ≠ i := fun h ↦ hi (h ▸ ha)
    rw [Function.update_of_ne hai]
    exact (hu a ha).2
  · have h' := congrFun (mem_singleton_iff.1 h) i
    simpa using h'

end TopologyByExample

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.LocalCharacter
section _Consolidated_014

/-!
# Local bases and character

Character is the raw minimum size of a local base: it is one at an isolated
point, without inflation to an infinite cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.CardinalFunctions

universe u
variable {X : Type u} [TopologicalSpace X] {x : X} {B : Set (Set X)}

/-- A local base consists of neighbourhoods and refines every neighbourhood. -/
structure IsLocalBase (x : X) (B : Set (Set X)) : Prop where
  /-- Each member is a neighbourhood of the given point. -/
  mem_nhds : ∀ U ∈ B, U ∈ 𝓝 x
  /-- Every neighbourhood contains a member of the family. -/
  cofinal : ∀ U ∈ 𝓝 x, ∃ V ∈ B, V ⊆ U

/-- A local base is nonempty, including at an isolated point. -/
theorem IsLocalBase.nonempty (hB : IsLocalBase x B) : B.Nonempty := by
  obtain ⟨V, hV, _⟩ := hB.cofinal univ univ_mem
  exact ⟨V, hV⟩

/-- The local-base definition agrees with the filter-basis interface. -/
theorem isLocalBase_iff_hasBasis :
    IsLocalBase x B ↔ (𝓝 x).HasBasis (· ∈ B) id := by
  constructor
  · intro h
    exact ⟨fun U => ⟨h.cofinal U, fun ⟨V, hV, hVU⟩ => mem_of_superset (h.mem_nhds V hV) hVU⟩⟩
  · intro h
    exact ⟨fun U hU => h.mem_of_mem hU, fun U hU => h.mem_iff.mp hU⟩

/-- All neighbourhoods form a local base. -/
theorem isLocalBase_nhds (x : X) : IsLocalBase x {U | U ∈ 𝓝 x} :=
  ⟨fun _ h => h, fun U hU => ⟨U, hU, Subset.rfl⟩⟩

/-- The least cardinality of a local base at a point. -/
noncomputable def localCharacter (x : X) : Cardinal.{u} :=
  sInf {κ | ∃ B : Set (Set X), IsLocalBase x B ∧ #B = κ}

/-- A local base attains the minimum defining local character. -/
theorem exists_localBase_cardinal_eq (x : X) :
    ∃ B : Set (Set X), IsLocalBase x B ∧ #B = localCharacter x := by
  have hne : {κ : Cardinal.{u} | ∃ B : Set (Set X), IsLocalBase x B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isLocalBase_nhds x, rfl⟩
  exact csInf_mem hne

/-- Any local base bounds the local character. -/
theorem IsLocalBase.localCharacter_le (hB : IsLocalBase x B) : localCharacter x ≤ #B :=
  csInf_le' ⟨B, hB, rfl⟩

/-- A character bound is equivalent to the existence of a base of that size or smaller. -/
theorem localCharacter_le_iff {κ : Cardinal.{u}} :
    localCharacter x ≤ κ ↔ ∃ B : Set (Set X), IsLocalBase x B ∧ #B ≤ κ := by
  constructor
  · intro h
    obtain ⟨B, hB, hcard⟩ := exists_localBase_cardinal_eq x
    exact ⟨B, hB, hcard.trans_le h⟩
  · rintro ⟨B, hB, hcard⟩
    exact hB.localCharacter_le.trans hcard

/-- Local character is positive at every point. -/
theorem one_le_localCharacter (x : X) : 1 ≤ localCharacter x := by
  obtain ⟨B, hB, hcard⟩ := exists_localBase_cardinal_eq x
  rw [← hcard]
  have : Nonempty B := hB.nonempty.to_subtype
  exact Cardinal.one_le_iff_ne_zero.mpr (mk_ne_zero_iff.mpr ‹Nonempty B›)

/-- Replacing each base member by an open neighbourhood does not increase its size. -/
theorem IsLocalBase.exists_open (hB : IsLocalBase x B) :
    ∃ C : Set (Set X), IsLocalBase x C ∧ (∀ U ∈ C, IsOpen U) ∧ #C ≤ #B := by
  classical
  have hex : ∀ U : B, ∃ V : Set X, V ⊆ U.val ∧ IsOpen V ∧ x ∈ V :=
    fun U => mem_nhds_iff.mp (hB.mem_nhds U U.property)
  choose V hsub hopen hmem using hex
  refine ⟨range V, ⟨?_, ?_⟩, ?_, ?_⟩
  · rintro U ⟨i, rfl⟩
    exact (hopen i).mem_nhds (hmem i)
  · intro U hU
    obtain ⟨W, hW, hWU⟩ := hB.cofinal U hU
    exact ⟨V ⟨W, hW⟩, mem_range_self _, (hsub _).trans hWU⟩
  · rintro U ⟨i, rfl⟩
    exact hopen i
  · exact mk_range_le

/-- Character can equivalently be computed using open local bases. -/
theorem exists_open_localBase_cardinal_eq (x : X) :
    ∃ B : Set (Set X), IsLocalBase x B ∧ (∀ U ∈ B, IsOpen U) ∧
      #B = localCharacter x := by
  obtain ⟨B, hB, hcard⟩ := exists_localBase_cardinal_eq x
  obtain ⟨C, hC, hCo, hCB⟩ := hB.exists_open
  exact ⟨C, hC, hCo, le_antisymm (hCB.trans_eq hcard) hC.localCharacter_le⟩

/-- An isolated point has character exactly one. -/
theorem localCharacter_eq_one_of_isOpen_singleton (hx : IsOpen ({x} : Set X)) :
    localCharacter x = 1 := by
  apply le_antisymm _ (one_le_localCharacter x)
  have hB : IsLocalBase x {({x} : Set X)} := by
    refine ⟨?_, ?_⟩
    · rintro U (rfl : U = {x})
      exact hx.mem_nhds (mem_singleton x)
    · intro U hU
      exact ⟨{x}, rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hU)⟩
  simpa using hB.localCharacter_le

/-- First countability bounds raw local character by aleph-zero. -/
theorem localCharacter_le_aleph0 [FirstCountableTopology X] (x : X) :
    localCharacter x ≤ ℵ₀ := by
  obtain ⟨V, hV⟩ := (𝓝 x).exists_antitone_basis
  have hB : IsLocalBase x (range V) := by
    refine ⟨?_, ?_⟩
    · rintro U ⟨n, rfl⟩
      exact hV.toHasBasis.mem_of_mem trivial
    · intro U hU
      obtain ⟨n, -, hn⟩ := hV.toHasBasis.mem_iff.mp hU
      exact ⟨V n, mem_range_self _, hn⟩
  have : Countable (range V) := (countable_range V).to_subtype
  exact hB.localCharacter_le.trans mk_le_aleph0

/-- The character of a space is the supremum of its local characters. -/
noncomputable def character (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ x : X, localCharacter x

/-- Every local character is bounded by the character of the whole space. -/
theorem localCharacter_le_character (x : X) : localCharacter x ≤ character X := by
  apply le_ciSup
  exact ⟨Cardinal.sum (fun x : X => localCharacter x), by
    rintro _ ⟨y, rfl⟩
    exact le_sum _ y⟩

/-- A uniform bound on local character bounds the character of the space. -/
theorem character_le_iff {κ : Cardinal.{u}} :
    character X ≤ κ ↔ ∀ x : X, localCharacter x ≤ κ := by
  exact ⟨fun h x => (localCharacter_le_character x).trans h, fun h => ciSup_le' h⟩

/-- A nonempty space has positive character. -/
theorem one_le_character [Nonempty X] : 1 ≤ character X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact (one_le_localCharacter x).trans (localCharacter_le_character x)

/-- First countability bounds the character of a space by aleph-zero. -/
theorem character_le_aleph0 [FirstCountableTopology X] : character X ≤ ℵ₀ :=
  character_le_iff.mpr localCharacter_le_aleph0

end TopologyByExample.CardinalFunctions

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.Prop1BaseDefs
section _Consolidated_015

/-!
# Abstract data for the base construction in Proposition 1 of Chiba–Przymusiński–Rudin

This file sets up the second half of the proof of Proposition 1 of K. Chiba,
T. C. Przymusiński and M. E. Rudin, *Normality of product spaces and Morita's conjectures*,
Topology Appl. 22 (1986), 19–32. In the paper, a separating open set in the product of `Y` with
a Bing-type space yields, for every finite partial function `σ`, an open set `V σ ⊆ Y`, and for
every point `x` of an open set `U` a chosen `σ` with `x ∈ V σ ⊆ U` that is minimal for `x`. The
paper then states two facts about these sets (a closure fact for indices of bounded size, and,
under the hypothesis that closures commute with increasing `ω₁`-unions, countability of the
minimal indices of each point), and from them builds a σ-locally finite base of `Y`.

Here we record exactly what the base construction uses as the structure `CprBaseData Y S`, where
`S` is any preordered type of indices in which each index has finitely many predecessors. We then
prove the ingredients used by the construction: the enumeration of the minimal indices of each
point, the sets `O(j)` (`CprBaseData.lower`) and `W_ij(y)` (`CprBaseData.nbhd`) with the key
property (K) of the paper's proof (`CprBaseData.mem_V_of_mem_nbhd`), the refinement lemma that
turns paracompactness and "open sets are `F_σ`" into countably many locally finite refinements
(`Refiner`, `Refiner.nonempty`), and a criterion for local finiteness of a family of families
(`locallyFinite_of_fibres`). The construction itself is in `Prop1Base`.

## Main definitions

* `TopologyByExample.Morita.IsMinSig`: `σ` is a minimal index of `x`.
* `TopologyByExample.Morita.CprBaseData`: the abstract data.
* `TopologyByExample.Morita.CprBaseData.enum`: an enumeration of the minimal indices of a point.
* `TopologyByExample.Morita.CprBaseData.lower`, `CprBaseData.nbhd`: the sets `O(j)`, `W_ij(y)`.
* `TopologyByExample.Morita.Refiner`: a choice of locally finite refinements of every family.

## References

The arguments follow the proof of Proposition 1 in the paper cited above (pp. 25–28), with the
details the paper leaves out supplied by us; nothing here is claimed to be new. The refinement
lemma and the local-finiteness criterion are standard.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Morita

variable {Y : Type*} [TopologicalSpace Y] {S : Type*} [Preorder S]

/-- `σ` is a *minimal index* of `x` for the family `V`: `x ∈ V σ`, and `x ∉ V τ` for every
`τ < σ`. -/
def IsMinSig (V : S → Set Y) (x : Y) (σ : S) : Prop :=
  x ∈ V σ ∧ ∀ τ < σ, x ∉ V τ

/-- The data used by the base construction in the proof of Proposition 1 of Chiba–Przymusiński–
Rudin. The indices `S` (finite partial functions in the paper) are preordered by extension, and
each index has finitely many predecessors. Each index `σ` has an open set `V σ` and a size `size σ`
(the size of the domain, in the paper). For every point `x` of an open set `U` there is a chosen
index `sig x U` that is minimal for `x` with `V (sig x U) ⊆ U` (the paper's Fact (3)). If every
pair `(x, U)` of a family `Q` has `x ∈ U` open, `size (sig x U) ≤ n` and `y ∉ U`, then `y` is not
in the closure of the union of the `V (sig x U)` (the paper's Fact (4)). Finally, every point has
countably many minimal indices (the paper's Claim). -/
structure CprBaseData (Y : Type*) [TopologicalSpace Y] (S : Type*) [Preorder S] where
  /-- The size of an index. -/
  size : S → ℕ
  /-- The open set of an index. -/
  V : S → Set Y
  /-- Each `V σ` is open. -/
  isOpen_V : ∀ σ, IsOpen (V σ)
  /-- Each index has finitely many predecessors. -/
  finite_le : ∀ σ : S, {τ : S | τ ≤ σ}.Finite
  /-- The chosen index of a point of an open set. -/
  sig : Y → Set Y → S
  /-- Fact (3)(a): the chosen index is minimal for the point. -/
  isMinSig_sig : ∀ x U, IsOpen U → x ∈ U → IsMinSig V x (sig x U)
  /-- Fact (3)(b): the open set of the chosen index lies in the given open set. -/
  V_sig_subset : ∀ x U, IsOpen U → x ∈ U → V (sig x U) ⊆ U
  /-- Fact (4): indices of bounded size of open sets missing `y` stay away from `y`. -/
  not_mem_closure : ∀ (n : ℕ) (y : Y) (Q : Set (Y × Set Y)),
    (∀ q ∈ Q, q.1 ∈ q.2 ∧ IsOpen q.2 ∧ size (sig q.1 q.2) ≤ n ∧ y ∉ q.2) →
    y ∉ closure (⋃ q ∈ Q, V (sig q.1 q.2))
  /-- The Claim: each point has countably many minimal indices. -/
  countable : ∀ y, {σ | IsMinSig V y σ}.Countable

namespace CprBaseData

variable (D : CprBaseData Y S)

/-- A point of `V σ` has a minimal index below `σ`. -/
theorem exists_isMinSig_le {y : Y} {σ : S} (h : y ∈ D.V σ) :
    ∃ τ ≤ σ, IsMinSig D.V y τ := by
  have hfin : {τ | τ ≤ σ ∧ y ∈ D.V τ}.Finite :=
    (D.finite_le σ).subset fun τ hτ ↦ hτ.1
  obtain ⟨τ, ⟨hτσ, hyτ⟩, hmin⟩ := hfin.exists_minimal ⟨σ, le_rfl, h⟩
  refine ⟨τ, hτσ, hyτ, fun τ' hτ' hyτ' ↦ ?_⟩
  exact hτ'.not_ge (hmin ⟨hτ'.le.trans hτσ, hyτ'⟩ hτ'.le)

/-- The minimal indices of a point form a nonempty countable set, hence a range of a sequence. -/
theorem exists_enum (y : Y) : ∃ f : ℕ → S, {σ | IsMinSig D.V y σ} = range f :=
  (D.countable y).exists_eq_range ⟨_, D.isMinSig_sig y univ isOpen_univ (mem_univ y)⟩

/-- An enumeration `i ↦ σ_{iy}` of the minimal indices of `y` (repetitions allowed). -/
noncomputable def enum (y : Y) : ℕ → S :=
  (D.exists_enum y).choose

/-- Each enumerated index is minimal. -/
theorem isMinSig_enum (y : Y) (i : ℕ) : IsMinSig D.V y (D.enum y i) := by
  have := (D.exists_enum y).choose_spec
  exact (this.symm ▸ mem_range_self i : D.enum y i ∈ {σ | IsMinSig D.V y σ})

/-- Each minimal index is enumerated. -/
theorem exists_enum_eq {y : Y} {σ : S} (h : IsMinSig D.V y σ) : ∃ i, D.enum y i = σ := by
  have := (D.exists_enum y).choose_spec
  exact (this ▸ h : σ ∈ range (D.enum y))

/-- A point lies in the open set of each of its enumerated indices. -/
theorem mem_V_enum (y : Y) (i : ℕ) : y ∈ D.V (D.enum y i) :=
  (D.isMinSig_enum y i).1

/-- The set `O(j)`: the union of the `V (sig x U)` over the open sets `U ⊆ O`, the points
`x ∈ U` and indices of size at most `j`. -/
def lower (O : Set Y) (j : ℕ) : Set Y :=
  ⋃ x, ⋃ (U : Set Y), ⋃ (_ : x ∈ U ∧ IsOpen U ∧ U ⊆ O ∧ D.size (D.sig x U) ≤ j), D.V (D.sig x U)

/-- A point `p` of `V σ` lies in `(V σ)(j)` for `j` the size of `sig p (V σ)`. -/
theorem mem_lower_self {p : Y} {σ : S} (hp : p ∈ D.V σ) :
    p ∈ D.lower (D.V σ) (D.size (D.sig p (D.V σ))) :=
  mem_iUnion.2 ⟨p, mem_iUnion.2 ⟨D.V σ, mem_iUnion.2 ⟨⟨hp, D.isOpen_V σ, subset_rfl, le_rfl⟩,
    (D.isMinSig_sig p _ (D.isOpen_V σ) hp).1⟩⟩⟩

/-- The set `W_ij(y)`: `V σ_{iy}` minus the closure of the union of the sets `(V σ_{ix})(j)` over
the points `x` with `y ∉ V σ_{ix}`. -/
noncomputable def nbhd (i j : ℕ) (y : Y) : Set Y :=
  D.V (D.enum y i) \ closure (⋃ x, ⋃ (_ : y ∉ D.V (D.enum x i)), D.lower (D.V (D.enum x i)) j)

/-- `W_ij(y)` is open. -/
theorem isOpen_nbhd (i j : ℕ) (y : Y) : IsOpen (D.nbhd i j y) :=
  (D.isOpen_V _).sdiff isClosed_closure

/-- `W_ij(y)` contains `y`: this is where Fact (4) is used. -/
theorem mem_nbhd_self (i j : ℕ) (y : Y) : y ∈ D.nbhd i j y := by
  refine ⟨D.mem_V_enum y i, fun hy ↦ ?_⟩
  set Q : Set (Y × Set Y) := {q | q.1 ∈ q.2 ∧ IsOpen q.2 ∧ D.size (D.sig q.1 q.2) ≤ j ∧
    ∃ x, q.2 ⊆ D.V (D.enum x i) ∧ y ∉ D.V (D.enum x i)}
  refine D.not_mem_closure j y Q (fun q hq ↦ ?_) (closure_mono ?_ hy)
  · obtain ⟨h1, h2, h3, x, hx, hyx⟩ := hq
    exact ⟨h1, h2, h3, fun hyq ↦ hyx (hx hyq)⟩
  · simp only [lower, iUnion_subset_iff]
    intro x hyx x' U ⟨hx'U, hU, hUO, hsize⟩ z hz
    exact mem_iUnion₂.2 ⟨(x', U), ⟨hx'U, hU, hsize, x, hUO, hyx⟩, hz⟩

/-- **Property (K).** If `p ∈ (V σ_{ip})(j)` and `p ∈ W_ij(y)`, then `y ∈ V σ_{ip}`. -/
theorem mem_V_of_mem_nbhd {i j : ℕ} {p y : Y} (hp : p ∈ D.lower (D.V (D.enum p i)) j)
    (hpy : p ∈ D.nbhd i j y) : y ∈ D.V (D.enum p i) := by
  by_contra hy
  exact hpy.2 (subset_closure (mem_iUnion₂.2 ⟨p, hy, hp⟩))

end CprBaseData

/-- A choice, for every family `G` of subsets of `Y` indexed by `Y`, of countably many locally
finite families of open sets refining the interiors of the `G x` member by member and covering
their union. -/
structure Refiner (Y : Type*) [TopologicalSpace Y] where
  /-- The `j`-th refinement of the family `G`, indexed like `G`. -/
  R : (Y → Set Y) → ℕ → Y → Set Y
  /-- The refinements consist of open sets. -/
  isOpen : ∀ G j x, IsOpen (R G j x)
  /-- Each refinement is locally finite. -/
  locallyFinite : ∀ G j, LocallyFinite (R G j)
  /-- Each member lies in the interior of the corresponding member of `G`. -/
  subset : ∀ G j x, R G j x ⊆ interior (G x)
  /-- Together the refinements cover the union of the interiors. -/
  iUnion_eq : ∀ G, ⋃ j, ⋃ x, R G j x = ⋃ x, interior (G x)

/-- **Lemma R.** In a paracompact space in which every open set is a countable union of closed
sets, every family of open sets has countably many locally finite open refinements, indexed like
the family, that together cover its union. -/
theorem exists_locallyFinite_refinements [ParacompactSpace Y]
    (hFσ : ∀ U : Set Y, IsOpen U → ∃ C : ℕ → Set Y, (∀ n, IsClosed (C n)) ∧ ⋃ n, C n = U)
    {ι : Type*} (G : ι → Set Y) (hG : ∀ x, IsOpen (G x)) :
    ∃ R : ℕ → ι → Set Y, (∀ j x, IsOpen (R j x)) ∧ (∀ j, LocallyFinite (R j)) ∧
      (∀ j x, R j x ⊆ G x) ∧ ⋃ j, ⋃ x, R j x = ⋃ x, G x := by
  obtain ⟨C, hC, hCU⟩ := hFσ _ (isOpen_iUnion hG)
  have key : ∀ j, ∃ v : Option ι → Set Y, (∀ a, IsOpen (v a)) ∧ ⋃ a, v a = univ ∧
      LocallyFinite v ∧ ∀ a, v a ⊆ Option.elim a (C j)ᶜ G := fun j ↦ by
    refine precise_refinement _ (fun a ↦ ?_) (eq_univ_of_forall fun z ↦ ?_)
    · cases a with
      | none => exact (hC j).isOpen_compl
      | some x => exact hG x
    · by_cases hz : z ∈ C j
      · obtain ⟨x, hx⟩ := mem_iUnion.1 (hCU ▸ mem_iUnion.2 ⟨j, hz⟩ : z ∈ ⋃ x, G x)
        exact mem_iUnion.2 ⟨some x, hx⟩
      · exact mem_iUnion.2 ⟨none, hz⟩
  choose v hvo hvc hvlf hvsub using key
  refine ⟨fun j x ↦ v j (some x), fun j x ↦ hvo j _,
    fun j ↦ (hvlf j).comp_injective (Option.some_injective ι), fun j x ↦ hvsub j (some x), ?_⟩
  refine (iUnion_subset fun j ↦ iUnion_subset fun x ↦
    (hvsub j (some x)).trans (subset_iUnion G x)).antisymm fun z hz ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hCU.symm ▸ hz : z ∈ ⋃ n, C n)
  obtain ⟨a, ha⟩ := mem_iUnion.1 ((hvc j).symm ▸ mem_univ z : z ∈ ⋃ a, v j a)
  cases a with
  | none => exact absurd hj (hvsub j none ha)
  | some x => exact mem_iUnion₂.2 ⟨j, x, ha⟩

/-- Under paracompactness and "open sets are `F_σ`", a `Refiner` exists. -/
theorem Refiner.nonempty [ParacompactSpace Y]
    (hFσ : ∀ U : Set Y, IsOpen U → ∃ C : ℕ → Set Y, (∀ n, IsClosed (C n)) ∧ ⋃ n, C n = U) :
    Nonempty (Refiner Y) := by
  choose R hRo hRlf hRsub hRU using fun G : Y → Set Y ↦
    exists_locallyFinite_refinements hFσ (fun x ↦ interior (G x)) fun _ ↦ isOpen_interior
  exact ⟨⟨R, hRo, hRlf, hRsub, hRU⟩⟩

/-- A family `F` is locally finite if each member lies in a member `f (φ k)` of a locally finite
family `f`, and for each `a` the nonempty members `F k` with `φ k = a` form a locally finite
family. -/
theorem locallyFinite_of_fibres {ι κ : Type*} {f : ι → Set Y} {F : κ → Set Y}
    (hf : LocallyFinite f) (φ : κ → ι) (hφ : ∀ k, F k ⊆ f (φ k))
    (hfib : ∀ a, LocallyFinite fun k : {k // φ k = a ∧ (F k).Nonempty} ↦ F k) :
    LocallyFinite F := by
  intro p
  obtain ⟨t, ht, htf⟩ := hf p
  choose u hu hfin using fun a ↦ hfib a p
  refine ⟨t ∩ ⋂ a ∈ htf.toFinset, u a,
    inter_mem ht ((Finset.iInter_mem_sets _).2 fun a _ ↦ hu a), ?_⟩
  refine (htf.biUnion fun a _ ↦ (hfin a).image fun k ↦ k.val).subset ?_
  rintro k ⟨z, hzF, hzt, hzu⟩
  have ha : φ k ∈ {a | (f a ∩ t).Nonempty} := ⟨z, hφ k hzF, hzt⟩
  exact mem_iUnion₂.2 ⟨φ k, ha, ⟨k, rfl, z, hzF⟩,
    ⟨z, hzF, mem_iInter₂.1 hzu _ (htf.mem_toFinset.2 ha)⟩, rfl⟩

end TopologyByExample.Morita

end
end _Consolidated_015

-- Source: TopologyByExample.Theorems.Morita.PerfectlyNormalProd
section _Consolidated_016

/-!
# The product of a perfectly normal space and a metrizable space is perfectly normal

We prove Morita's classical theorem that the product `X × M` of a perfectly normal space `X` and
a metrizable space `M` is perfectly normal. The argument is written up here from our own
reconstruction of the standard proof; nothing in it is claimed to be new.

By the characterisation of perfect normality through zero sets, it suffices to show that every
closed set `F ⊆ X × M` is the zero set of a continuous function. Fix a metric on `M`. For each
`n`, paracompactness of `M` gives a locally finite open refinement `(B n c)` of the cover by balls
of radius `1 / (n + 1)`; together these families form a base of `M`. For each `B = B n c`, the set
`O` of points of `X` having an open neighbourhood `U` with `U ×ˢ B` disjoint from `F` is open, so
perfect normality of `X` and of `M` gives nonnegative continuous functions `φ` on `X` and `ψ` on `M`
positive exactly on `O` and on `B` respectively. For fixed `n`, the sum over `c` of
`φ x * ψ m` is locally finite, hence continuous, and positive exactly on the union of the boxes
`O ×ˢ B`. A weighted series over `n` of these sums (each capped at `1`) is then a continuous
function vanishing exactly on `F`, because a point outside `F` has a box neighbourhood `U ×ˢ B`
missing `F`, with `B` from the base.

As a consequence, every perfectly normal space `Y` has normal product with every metrizable
space, so the hypothesis of Morita's conjecture M(b) (catalogue problem TBE-OP-0042) applied to a
perfectly normal `T₁` space `Y` yields normality of `X × Y`. This file is used in the proof of
that conjecture in `TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`.

## Main results

* `TopologyByExample.Morita.perfectlyNormalSpace_prod_of_metrizable`
* `TopologyByExample.Morita.normalSpace_prod_of_perfectlyNormal_of_metrizable`
* `TopologyByExample.Morita.normalSpace_prod_perfectlyNormal_of_moritaB_hyp`

## References

The theorem is classically attributed to K. Morita (1963–64). No source was consulted for this
file: the proof is our own reconstruction of the standard argument.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Morita

open Set Function Topology TopologicalSpace Metric

/-- A countable family of nonnegative continuous functions has a common zero set: there is a
continuous `Φ` with values in `[0, 1]` vanishing exactly where every member vanishes. -/
theorem exists_continuous_zero_iff_forall {Y : Type*} [TopologicalSpace Y] (f : ℕ → C(Y, ℝ))
    (hf : ∀ n y, 0 ≤ f n y) :
    ∃ Φ : C(Y, ℝ), (∀ y, Φ y ∈ Icc (0 : ℝ) 1) ∧ ∀ y, Φ y = 0 ↔ ∀ n, f n y = 0 := by
  have hsb (y : Y) (n : ℕ) : ‖min 1 (f n y) * (1 / 2 / 2 ^ n)‖ ≤ 1 / 2 / 2 ^ n := by
    have h0 : 0 ≤ min 1 (f n y) := le_min zero_le_one (hf n y)
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    exact mul_le_of_le_one_left (by positivity) (min_le_left _ _)
  have hsx (y : Y) : Summable fun n => min 1 (f n y) * (1 / 2 / 2 ^ n) :=
    (summable_geometric_two' 1).of_norm_bounded fun n => hsb y n
  have hnn (y : Y) (n : ℕ) : 0 ≤ min 1 (f n y) * (1 / 2 / 2 ^ n) :=
    mul_nonneg (le_min zero_le_one (hf n y)) (by positivity)
  let Φ : C(Y, ℝ) :=
    { toFun y := ∑' n, min 1 (f n y) * (1 / 2 / 2 ^ n)
      continuous_toFun :=
        continuous_tsum (fun n => by fun_prop) (summable_geometric_two' 1) fun n y => hsb y n }
  refine ⟨Φ, fun y => ⟨tsum_nonneg (hnn y), ?_⟩, fun y => ⟨fun h n => ?_, fun h => ?_⟩⟩
  · calc
      _ = ∑' n, min 1 (f n y) * (1 / 2 / 2 ^ n) := rfl
      _ ≤ ∑' n, (1 / 2 / 2 ^ n : ℝ) :=
        (hsx y).tsum_le_tsum (fun n => mul_le_of_le_one_left (by positivity) (min_le_left _ _))
          (summable_geometric_two' 1)
      _ = _ := tsum_geometric_two' 1
  · by_contra hne
    have hpos : 0 < min 1 (f n y) * (1 / 2 / 2 ^ n) :=
      mul_pos (lt_min one_pos ((hf n y).lt_of_ne' hne)) (by positivity)
    have : min 1 (f n y) * (1 / 2 / 2 ^ n) ≤ Φ y := (hsx y).le_tsum n fun j _ => hnn y j
    linarith
  · change ∑' n, min 1 (f n y) * (1 / 2 / 2 ^ n) = 0
    simp [h]

/-- **Morita's theorem.** The product of a perfectly normal space and a metrizable space is
perfectly normal. -/
theorem perfectlyNormalSpace_prod_of_metrizable (X M : Type*) [TopologicalSpace X]
    [TopologicalSpace M] [PerfectlyNormalSpace X] [MetrizableSpace M] :
    PerfectlyNormalSpace (X × M) := by
  let := metrizableSpaceMetric M
  rw [perfectlyNormalSpace_iff_forall_isClosed_preimage_zero]
  intro F hF
  -- locally finite open refinements of the covers by balls of radius `1 / (n + 1)`
  have hB : ∀ n : ℕ, ∃ v : M → Set M, (∀ a, IsOpen (v a)) ∧ ⋃ i, v i = univ ∧
      LocallyFinite v ∧ ∀ a, v a ⊆ ball a (1 / (n + 1)) := fun n =>
    precise_refinement _ (fun _ => isOpen_ball)
      (iUnion_eq_univ_iff.2 fun m => ⟨m, mem_ball_self (by positivity)⟩)
  choose B hBo hBc hBl hBs using hB
  -- `O n c`: the points with an open neighbourhood `U` such that `U ×ˢ B n c` misses `F`
  let O : ℕ → M → Set X := fun n c => {x | ∃ U, IsOpen U ∧ x ∈ U ∧ U ×ˢ B n c ⊆ Fᶜ}
  have hOo (n : ℕ) (c : M) : IsOpen (O n c) := by
    rw [isOpen_iff_forall_mem_open]
    rintro x ⟨U, hU, hxU, hUF⟩
    exact ⟨U, fun y hy => ⟨U, hU, hy, hUF⟩, hU, hxU⟩
  -- `p ∉ F` iff `p` lies in some box `O n c ×ˢ B n c`
  have hkey (p : X × M) : p ∉ F ↔ ∃ n c, p.1 ∈ O n c ∧ p.2 ∈ B n c := by
    constructor
    · intro hp
      obtain ⟨U, V, hU, hV, hxU, hmV, hUV⟩ := isOpen_prod_iff.1 hF.isOpen_compl p.1 p.2 hp
      obtain ⟨ε, hε, hεV⟩ := Metric.isOpen_iff.1 hV p.2 hmV
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
      obtain ⟨c, hc⟩ := mem_iUnion.1 ((hBc n).symm ▸ mem_univ p.2 : p.2 ∈ ⋃ c, B n c)
      refine ⟨n, c, ⟨U, hU, hxU, fun q hq => hUV ⟨hq.1, hεV ?_⟩⟩, hc⟩
      have h1 : dist q.2 c < 1 / (n + 1) := hBs n c hq.2
      have h2 : dist p.2 c < 1 / (n + 1) := hBs n c hc
      rw [mem_ball]
      calc dist q.2 p.2 ≤ dist q.2 c + dist p.2 c := dist_triangle_right _ _ _
        _ < ε := by linarith
    · rintro ⟨n, c, ⟨U, -, hxU, hUF⟩, hm⟩
      exact hUF ⟨hxU, hm⟩
  have hX := (perfectlyNormalSpace_iff_forall_isClosed_preimage_zero (X := X)).1 inferInstance
  have hM := (perfectlyNormalSpace_iff_forall_isClosed_preimage_zero (X := M)).1 inferInstance
  choose φ hφ0 hφr using fun n c => hX _ (hOo n c).isClosed_compl
  choose ψ hψ0 hψr using fun n c => hM _ (hBo n c).isClosed_compl
  have hφpos (n : ℕ) (c : M) (x : X) : 0 < φ n c x ↔ x ∈ O n c := by
    have h : x ∉ O n c ↔ φ n c x = 0 := by
      rw [← mem_compl_iff, hφ0 n c]; rfl
    rw [(hφr n c x).1.lt_iff_ne', ne_eq, ← h, not_not]
  have hψpos (n : ℕ) (c : M) (m : M) : 0 < ψ n c m ↔ m ∈ B n c := by
    have h : m ∉ B n c ↔ ψ n c m = 0 := by
      rw [← mem_compl_iff, hψ0 n c]; rfl
    rw [(hψr n c m).1.lt_iff_ne', ne_eq, ← h, not_not]
  -- the terms `t n c (x, m) = φ n c x * ψ n c m`
  let t : ℕ → M → X × M → ℝ := fun n c p => φ n c p.1 * ψ n c p.2
  have ht0 (n : ℕ) (c : M) (p : X × M) : 0 ≤ t n c p :=
    mul_nonneg (hφr n c p.1).1 (hψr n c p.2).1
  have htpos (n : ℕ) (c : M) (p : X × M) : 0 < t n c p ↔ p.1 ∈ O n c ∧ p.2 ∈ B n c := by
    rw [← hφpos, ← hψpos]
    refine ⟨fun h => ?_, fun h => mul_pos h.1 h.2⟩
    have h1 := (hφr n c p.1).1
    have h2 := (hψr n c p.2).1
    exact ⟨lt_of_le_of_ne h1 fun e => by simp [t, ← e] at h,
      lt_of_le_of_ne h2 fun e => by simp [t, ← e] at h⟩
  have htlf (n : ℕ) : LocallyFinite fun c => support (t n c) := by
    refine ((hBl n).preimage_continuous continuous_snd).subset fun c p hp => ?_
    by_contra hm
    exact hp (by simp only [t]; rw [((hψ0 n c).subset hm : ψ n c p.2 = 0), mul_zero])
  let g : ℕ → C(X × M, ℝ) := fun n =>
    { toFun p := ∑ᶠ c, t n c p
      continuous_toFun := continuous_finsum (fun c => by fun_prop) (htlf n) }
  have hg0 (n : ℕ) (p : X × M) : 0 ≤ g n p := finsum_nonneg fun c => ht0 n c p
  obtain ⟨Φ, hΦr, hΦ0⟩ := exists_continuous_zero_iff_forall g hg0
  refine ⟨Φ, ?_, hΦr⟩
  ext p
  rw [mem_preimage, mem_singleton_iff, hΦ0, ← not_iff_not, hkey]
  constructor
  · rintro ⟨n, c, hc⟩ h
    have hfin : (support fun c => t n c p).Finite := (htlf n).point_finite p
    have : t n c p ≤ g n p := single_le_finsum c hfin fun j => ht0 n j p
    linarith [h n, (htpos n c p).2 hc]
  · intro h
    by_contra hne
    apply h
    intro n
    change ∑ᶠ c, t n c p = 0
    have : ∀ c, t n c p = 0 := fun c =>
      le_antisymm (not_lt.1 fun hlt => hne ⟨n, c, (htpos n c p).1 hlt⟩) (ht0 n c p)
    simp [this]

/-- Every perfectly normal space is a test space for Morita's conjecture M(b): its product with
every metrizable space is normal. -/
theorem normalSpace_prod_of_perfectlyNormal_of_metrizable (Y M : Type*) [TopologicalSpace Y]
    [TopologicalSpace M] [PerfectlyNormalSpace Y] [MetrizableSpace M] : NormalSpace (Y × M) :=
  (perfectlyNormalSpace_prod_of_metrizable Y M).toNormalSpace

/-- The hypothesis of Morita's conjecture M(b) gives normality of `X × Y` for every perfectly
normal `T₁` space `Y`. -/
theorem normalSpace_prod_perfectlyNormal_of_moritaB_hyp {X : Type} [TopologicalSpace X]
    (hX : ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      (∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M)) →
      NormalSpace (X × Y))
    (Y : Type) [TopologicalSpace Y] [PerfectlyNormalSpace Y] [T1Space Y] :
    NormalSpace (X × Y) :=
  hX Y inferInstance inferInstance fun M _ _ =>
    normalSpace_prod_of_perfectlyNormal_of_metrizable Y M

end TopologyByExample.Morita

end
end _Consolidated_016

-- Source: TopologyByExample.Theorems.OrderSeqCompact
section _Consolidated_017

/-!
# Countably compact linearly ordered spaces are sequentially compact

Every sequence in a linear order has a monotone subsequence (the infinitary Erdős–Szekeres
theorem, `exists_increasing_or_nonincreasing_subseq`). In the order topology a monotone sequence
converges to each of its cluster points, so in a countably compact linearly ordered space every
sequence has a convergent subsequence. No separation axiom is assumed.

## Main statements

* `Monotone.tendsto_of_mapClusterPt`, `Antitone.tendsto_of_mapClusterPt`: in the order topology
  a monotone sequence converges to any cluster point of it.
* `TopologyByExample.seqCompactSpace_of_exists_linearOrder`: a countably compact space whose
  topology is the order topology of some linear order is sequentially compact.

## Tags

linearly ordered topological space, countably compact, sequentially compact, monotone subsequence

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

section Order

variable {α : Type*} [TopologicalSpace α] [LinearOrder α] [OrderTopology α] {v : ℕ → α} {x : α}

/-- In the order topology a monotone sequence converges to any cluster point of it: the cluster
point bounds the sequence above, and every point below it is eventually passed. -/
theorem Monotone.tendsto_of_mapClusterPt (hv : Monotone v) (hx : MapClusterPt x atTop v) :
    Tendsto v atTop (𝓝 x) := by
  have hle : ∀ n, v n ≤ x := fun n ↦ by
    by_contra! h
    obtain ⟨m, hm, hnm⟩ :=
      ((hx.frequently (Iio_mem_nhds h)).and_eventually (eventually_ge_atTop n)).exists
    exact (hv hnm).not_gt hm
  refine tendsto_order.2 ⟨fun a ha ↦ ?_, fun b hb ↦ .of_forall fun n ↦ (hle n).trans_lt hb⟩
  obtain ⟨m, hm⟩ := (hx.frequently (Ioi_mem_nhds ha)).exists
  exact eventually_atTop.2 ⟨m, fun k hk ↦ hm.trans_le (hv hk)⟩

/-- In the order topology an antitone sequence converges to any cluster point of it: the cluster
point bounds the sequence below, and every point above it is eventually passed. -/
theorem Antitone.tendsto_of_mapClusterPt (hv : Antitone v) (hx : MapClusterPt x atTop v) :
    Tendsto v atTop (𝓝 x) := by
  have hle : ∀ n, x ≤ v n := fun n ↦ by
    by_contra! h
    obtain ⟨m, hm, hnm⟩ :=
      ((hx.frequently (Ioi_mem_nhds h)).and_eventually (eventually_ge_atTop n)).exists
    exact (hv hnm).not_gt hm
  refine tendsto_order.2 ⟨fun a ha ↦ .of_forall fun n ↦ ha.trans_le (hle n), fun b hb ↦ ?_⟩
  obtain ⟨m, hm⟩ := (hx.frequently (Iio_mem_nhds hb)).exists
  exact eventually_atTop.2 ⟨m, fun k hk ↦ (hv hk).trans_lt hm⟩

end Order

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countably compact linearly orderable space is sequentially compact: a sequence has a
monotone subsequence, which has a cluster point by countable compactness, and converges to it. -/
theorem seqCompactSpace_of_exists_linearOrder [CountablyCompactSpace X]
    (h : ∃ o : LinearOrder X, letI := o; OrderTopology X) : SeqCompactSpace X := by
  obtain ⟨o, ho⟩ := h
  have : OrderTopology X := ho
  have hcc : IsCountablyCompact (univ : Set X) := isCountablyCompact_univ_iff.2 ‹_›
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq (· ≤ ·) u
  · have hmono : Monotone (u ∘ g) :=
      monotone_nat_of_le_succ fun n ↦ hg n (n + 1) n.lt_succ_self
    obtain ⟨x, -, hx⟩ := hcc.seq_clusterPt (u ∘ g) (.of_forall fun _ ↦ mem_univ _)
    exact ⟨x, mem_univ _, g, g.strictMono, hmono.tendsto_of_mapClusterPt hx⟩
  · have hanti : Antitone (u ∘ g) :=
      antitone_nat_of_succ_le fun n ↦ (not_le.1 (hg n (n + 1) n.lt_succ_self)).le
    obtain ⟨x, -, hx⟩ := hcc.seq_clusterPt (u ∘ g) (.of_forall fun _ ↦ mem_univ _)
    exact ⟨x, mem_univ _, g, g.strictMono, hanti.tendsto_of_mapClusterPt hx⟩

end TopologyByExample

end
end _Consolidated_017

-- Source: TopologyByExample.Theorems.PlankNotNormal
section _Consolidated_018

/-!
# Products that are not normal: the plank argument

The classical proof that `ω₁ × (ω₁ + 1)` is not normal separates nothing: the diagonal
`{(x, x)}` and the top edge `ω₁ × {ω₁}` are disjoint closed sets, and any open set `V` around the
top edge contains, above each `x`, a vertical segment `{x} × (b x, ω₁]`. Choosing `x₀ < x₁ < ⋯`
with `x (n + 1)` above `b (x n)`, the points `(x n, x (n + 1))` lie in `V` and converge to the
diagonal point `(z, z)`, where `z` is the supremum; so every open set around the diagonal meets
`V`.

The argument uses only the following: a continuous map `e : X → Y` into a Hausdorff space `Y`
(whose graph plays the diagonal) missing a point `y` of `Y` (whose horizontal line plays the top
edge), such that for every choice of neighbourhoods `N x` of `y`, one for each `x`, some convergent
sequence `u` in `X` has `e (u (n + 1)) ∈ N (u n)` for all `n`. We state it in that form, and
deduce it for a well order `W` without a greatest element in which every countable set is bounded
above, with `Y = WithTop W` (that is, `W + 1`) and `e` the inclusion. The case `W = ω₁` is the
space `ω₁ × (ω₁ + 1)`.

## Main statements

* `TopologyByExample.not_normalSpace_prod_of_forall_exists_tendsto`: the general argument.
* `TopologyByExample.not_normalSpace_prod_withTop`: for a well order `W` with no greatest element
  in which countable sets are bounded above, `W × WithTop W` is not normal.

The case of `ω₁` itself, `TopologyByExample.OmegaOne.not_normalSpace_prod_withTop`, is in
`TopologyByExample.Spaces.OmegaOne`.

## Tags

normal space, product, plank, first uncountable ordinal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- **The plank argument.** Let `e : X → Y` be continuous, with `Y` Hausdorff, and let `y` be a
point of `Y` not in the range of `e`. Suppose that for every family `N x` of neighbourhoods of `y`
there is a convergent sequence `u` in `X` with `e (u (n + 1)) ∈ N (u n)` for every `n`. Then
`X × Y` is not normal: the graph of `e` and `X × {y}` are disjoint closed sets without disjoint
neighbourhoods. -/
theorem not_normalSpace_prod_of_forall_exists_tendsto {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space Y] {e : X → Y} (he : Continuous e) {y : Y}
    (hy : ∀ x, e x ≠ y)
    (h : ∀ N : X → Set Y, (∀ x, N x ∈ 𝓝 y) →
      ∃ (u : ℕ → X) (z : X), Tendsto u atTop (𝓝 z) ∧ ∀ n, e (u (n + 1)) ∈ N (u n)) :
    ¬NormalSpace (X × Y) := by
  intro _
  have hA : IsClosed {p : X × Y | e p.1 = p.2} := isClosed_eq (he.comp continuous_fst)
    continuous_snd
  have hB : IsClosed {p : X × Y | p.2 = y} := isClosed_eq continuous_snd continuous_const
  have hAB : Disjoint {p : X × Y | e p.1 = p.2} {p : X × Y | p.2 = y} :=
    disjoint_left.2 fun p hpA hpB ↦ hy p.1 (hpA.trans hpB)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA hB hAB
  obtain ⟨u, z, hu, huN⟩ := h (fun x ↦ (fun y' ↦ (x, y')) ⁻¹' V) fun x ↦
    (hV.preimage (continuous_const.prodMk continuous_id)).mem_nhds (hBV rfl)
  have ht : Tendsto (fun n ↦ (u n, e (u (n + 1)))) atTop (𝓝 (z, e z)) :=
    hu.prodMk_nhds ((he.tendsto z).comp (hu.comp (tendsto_add_atTop_nat 1)))
  obtain ⟨n, hn⟩ := (ht.eventually (hU.mem_nhds (hAU (show e z = e z from rfl)))).exists
  exact disjoint_left.1 hUV hn (huN n)

/-- In a nonempty linear order `W` with the order topology, every neighbourhood of `⊤` in
`WithTop W` contains all `j : W` above some `b : W`. -/
theorem exists_forall_lt_coe_mem_of_mem_nhds_top {W : Type*} [LinearOrder W]
    [TopologicalSpace W] [OrderTopology W] [Nonempty W] {N : Set (WithTop W)}
    (hN : N ∈ 𝓝 (⊤ : WithTop W)) : ∃ b : W, ∀ j : W, b < j → (j : WithTop W) ∈ N := by
  obtain ⟨a, ha, haN⟩ := nhds_top_basis.mem_iff.1 hN
  induction a with
  | top => exact absurd ha (lt_irrefl _)
  | coe b => exact ⟨b, fun j hj ↦ haN (WithTop.coe_lt_coe.2 hj)⟩

/-- **The plank `W × (W + 1)` is not normal.** Let `W` be a well order with the order topology,
without a greatest element, in which every countable set is bounded above (such as `ω₁`). Then
`W × WithTop W` is not normal: the diagonal and the top edge `W × {⊤}` cannot be separated. -/
theorem not_normalSpace_prod_withTop {W : Type*} [LinearOrder W] [TopologicalSpace W]
    [OrderTopology W] [WellFoundedLT W] [NoMaxOrder W] [Nonempty W]
    (hW : ∀ s : Set W, s.Countable → BddAbove s) : ¬NormalSpace (W × WithTop W) := by
  refine not_normalSpace_prod_of_forall_exists_tendsto WithTop.continuous_coe
    (y := ⊤) (fun _ ↦ WithTop.coe_ne_top) fun N hN ↦ ?_
  choose b hb using fun x ↦ exists_forall_lt_coe_mem_of_mem_nhds_top (hN x)
  choose f hf using fun x : W ↦ exists_gt (max x (b x))
  obtain ⟨x₀⟩ := (inferInstance : Nonempty W)
  let u : ℕ → W := fun n ↦ Nat.rec x₀ (fun _ d ↦ f d) n
  have hsucc (n : ℕ) : u (n + 1) = f (u n) := rfl
  have hu : StrictMono u := strictMono_nat_of_lt_succ fun n ↦
    (le_max_left _ _).trans_lt (hsucc n ▸ hf (u n))
  have hne : (upperBounds (range u)).Nonempty := hW _ (countable_range u)
  have hz : IsLUB (range u) (wellFounded_lt.min _ hne) :=
    ⟨wellFounded_lt.min_mem _ hne, fun _ hc ↦ not_lt.1 fun h ↦ wellFounded_lt.not_lt_min _ hc h⟩
  refine ⟨u, _, tendsto_atTop_isLUB hu.monotone hz, fun n ↦ ?_⟩
  rw [hsucc]
  exact hb (u n) _ ((le_max_right _ _).trans_lt (hf (u n)))

end TopologyByExample

end
end _Consolidated_018
