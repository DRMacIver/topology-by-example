/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyExamples
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.EmbeddingHeredity
public import TopologyByExample.Theorems.LeafBundle012
public import TopologyByExample.Theorems.SparseTwin007
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Networks of rigid squares with the weak topology

A network with the weak topology is the image of a disjoint sum of rigid squares under a closed
continuous map, because each vertex meets every square in at most two points. Closed images inherit
perfect normality and the Fréchet–Urysohn property. Paracompactness is proved by hand: separate
neighbourhoods of the vertices are combined with finite covers of what remains of each edge.

## Main results

For a plan `P` whose network carries the weak topology:

* `TopologyByExample.Cayley.Plan.glue_closed_surjection`: the gluing map is a closed continuous
  surjection.
* `TopologyByExample.Cayley.Plan.perfectlyNormal`, `TopologyByExample.Cayley.Plan.frechetUrysohn`,
  `TopologyByExample.Cayley.Plan.locallyPathConnected`,
  `TopologyByExample.Cayley.Plan.paracompact`.

For either topology:

* `TopologyByExample.Cayley.Plan.sigmaCompact`: countably many edges give a σ-compact network.
* `TopologyByExample.Cayley.Plan.not_ccc`: uncountably many edges violate the countable chain
  condition.
* `TopologyByExample.Cayley.Plan.not_hasCountableDispersionSet`,
  `TopologyByExample.Cayley.Plan.not_isMeagre`, `TopologyByExample.Cayley.Plan.cardinality`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Topology TopologicalSpace Filter unitInterval
open Cardinal hiding univ

namespace TopologyByExample

/-- A closed continuous surjection preserves perfect normality. -/
theorem perfectlyNormalSpace_of_isClosedMap {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} [PerfectlyNormalSpace X] (hc : Continuous f)
    (hf : IsClosedMap f) (hs : Surjective f) : PerfectlyNormalSpace Y := by
  have push {U : Set X} (hU : IsOpen U) : IsOpen (f '' Uᶜ)ᶜ :=
    (hf _ hU.isClosed_compl).isOpen_compl
  have sub {A : Set Y} {U : Set X} (h : f ⁻¹' A ⊆ U) : A ⊆ (f '' Uᶜ)ᶜ := by
    rintro _ hy ⟨x, hx, rfl⟩
    exact hx (h hy)
  refine { normal := fun A B hA hB hd ↦ ?_, closed_gdelta := fun C hC ↦ ?_ }
  · obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
      normal_separation (hA.preimage hc) (hB.preimage hc) (hd.preimage f)
    refine ⟨_, _, push hU, push hV, sub hAU, sub hBV, disjoint_left.mpr fun y hy hz ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hs y
    have hx : x ∈ U := by_contra fun h ↦ hy ⟨x, h, rfl⟩
    exact hz ⟨x, fun h ↦ disjoint_left.mp hUV hx h, rfl⟩
  · obtain ⟨U, hU, he⟩ := (hC.preimage hc).isGδ.eq_iInter_nat
    have hi : C = ⋂ n, (f '' (U n)ᶜ)ᶜ := by
      refine Subset.antisymm (subset_iInter fun n ↦ sub (he ▸ iInter_subset U n)) fun y hy ↦ ?_
      obtain ⟨x, rfl⟩ := hs y
      have hx : x ∈ f ⁻¹' C := he ▸ mem_iInter.mpr fun n ↦
        by_contra fun h ↦ mem_iInter.mp hy n ⟨x, h, rfl⟩
      exact hx
    exact hi ▸ .iInter_of_isOpen fun n ↦ push (hU n)

namespace Cayley

open PuncturedRigidSquareSum (puncture puncture_injective)

namespace Plan

variable {V E : Type} (P : Plan V E)

local instance : T2Space RigidSquare := RigidSquare.t2Space
local instance : CompactSpace RigidSquare := RigidSquare.compactSpace
local instance : SecondCountableTopology RigidSquare := RigidSquare.secondCountableTopology
local instance : LocallyConnectedSpace RigidSquare := RigidSquare.locallyConnectedSpace
local instance : IsCompletelyMetrizableSpace RigidSquare :=
  RigidSquare.isCompletelyMetrizableSpace

/-- The map from the disjoint sum of the edges to the network. -/
def glue (z : Σ _ : E, RigidSquare) : P.Space := P.put z.1 z.2

/-- The gluing map is continuous. -/
theorem continuous_glue : Continuous P.glue := continuous_sigma_iff.mpr P.continuous_put

/-- The edges cover the network. -/
theorem surjective_glue : Surjective P.glue := fun z ↦
  let ⟨e, x, h⟩ := P.edge_cases z
  ⟨⟨e, x⟩, h⟩

/-- Two different edges meet only in vertices. -/
theorem eq_puncture_of_put_eq {e f : E} (hn : e ≠ f) {x y : RigidSquare}
    (h : P.put e x = P.put f y) : x = puncture (P.mark e) ∨ x = puncture 0 := by
  by_contra! hx
  exact (P.signal_ne e x).mpr hx (h ▸ P.signal_other e f hn y)

/-- For the weak topology the gluing map is closed. -/
theorem isClosedMap_glue (hw : P.weak = true) : IsClosedMap P.glue := by
  intro A hA
  rw [← isOpen_compl_iff, P.weak_open hw]
  intro e
  rw [preimage_compl, isOpen_compl_iff]
  have he : P.put e ⁻¹' (P.glue '' A) = Sigma.mk e ⁻¹' A ∪
      (P.put e ⁻¹' (P.glue '' A) ∩ {puncture (P.mark e), puncture 0}) := by
    refine Subset.antisymm ?_ (union_subset (fun x hx ↦ ⟨⟨e, x⟩, hx, rfl⟩) inter_subset_left)
    rintro x ⟨⟨f, y⟩, hy, h⟩
    by_cases hn : e = f
    · subst f
      exact Or.inl (P.put_injective e h ▸ hy)
    · exact Or.inr ⟨⟨⟨f, y⟩, hy, h⟩, P.eq_puncture_of_put_eq hn h.symm⟩
  rw [he]
  exact (hA.preimage continuous_sigmaMk).union ((toFinite _).subset inter_subset_right).isClosed

/-- For the weak topology the gluing map is a closed continuous surjection. -/
theorem glue_closed_surjection (hw : P.weak = true) :
    Continuous P.glue ∧ Surjective P.glue ∧ IsClosedMap P.glue :=
  ⟨P.continuous_glue, P.surjective_glue, P.isClosedMap_glue hw⟩

/-- Networks with the weak topology are perfectly normal. -/
theorem perfectlyNormal (hw : P.weak = true) : PerfectlyNormalSpace P.Space :=
  perfectlyNormalSpace_of_isClosedMap P.continuous_glue (P.isClosedMap_glue hw) P.surjective_glue

/-- Networks with the weak topology are Fréchet–Urysohn. -/
theorem frechetUrysohn (hw : P.weak = true) : FrechetUrysohnSpace P.Space :=
  TailCleanup2MainClosures.frechetUrysohnSpace_of_isClosedMap_surjective P.continuous_glue
    (P.isClosedMap_glue hw) P.surjective_glue

/-- Networks with the weak topology are locally path connected. -/
theorem locallyPathConnected (hw : P.weak = true) : LocallyPathConnectedSpace P.Space := by
  have : LocallyPathConnectedSpace RigidSquare :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  exact ((P.isClosedMap_glue hw).isQuotientMap P.continuous_glue
    P.surjective_glue).locallyPathConnectedSpace

/-- The coordinate of a vertex, with value one there and zero off the edges at that vertex. -/
def near (v : V) (z : P.Space) : I := UniformFun.toFun z.val.1 v

/-- Vertex coordinates are continuous. -/
theorem continuous_near (v : V) : Continuous (P.near v) :=
  (UniformFun.lipschitzWith_eval _).continuous.comp (continuous_fst.comp P.continuous_val)

/-- A vertex has coordinate one at itself. -/
theorem near_vertex (v : V) : P.near v (P.vertex v) = 1 := by
  simp [near, vertex, point, spike]

open Classical in
/-- Vertex coordinates of the points of an edge. -/
theorem near_put (v : V) (e : E) (x : RigidSquare) : P.near v (P.put e x) =
    if v = P.src e then σ (weight (P.mark e) x) else if v = P.dst e then weight (P.mark e) x
      else 0 := by
  simp [near, put, edge, vector]

/-- The open star of radius one half at a vertex. -/
def halfStar (v : V) : Set P.Space := {z | (1 / 2 : ℝ) < (P.near v z).val}

/-- The star of radius one half is open. -/
theorem isOpen_halfStar (v : V) : IsOpen (P.halfStar v) :=
  isOpen_lt continuous_const (continuous_subtypeVal.comp (P.continuous_near v))

/-- Each vertex lies in its star. -/
theorem vertex_mem_halfStar (v : V) : P.vertex v ∈ P.halfStar v := by
  change (1 / 2 : ℝ) < (P.near v (P.vertex v)).val
  rw [P.near_vertex]
  norm_num

/-- An edge meets the stars of its own ends only. -/
theorem end_of_mem_halfStar {v : V} {e : E} {x : RigidSquare} (h : P.put e x ∈ P.halfStar v) :
    v = P.src e ∨ v = P.dst e := by
  classical
  by_contra! hn
  change (1 / 2 : ℝ) < (P.near v (P.put e x)).val at h
  rw [P.near_put, ite_eq_right hn.1, ite_eq_right hn.2] at h
  norm_num at h

/-- Stars of radius one half at different vertices are disjoint. -/
theorem halfStar_unique {v w : V} {z : P.Space} (hv : z ∈ P.halfStar v)
    (hw : z ∈ P.halfStar w) : v = w := by
  classical
  obtain ⟨e, x, rfl⟩ := P.edge_cases z
  have hs : (1 / 2 : ℝ) < (P.near (P.src e) (P.put e x)).val →
      (1 / 2 : ℝ) < (P.near (P.dst e) (P.put e x)).val → False := by
    rw [P.near_put, P.near_put, ite_eq_left rfl, ite_eq_right (P.distinct e).symm,
      ite_eq_left rfl, unitInterval.coe_symm_eq]
    intro h h'
    linarith
  rcases P.end_of_mem_halfStar hv with rfl | rfl <;> rcases P.end_of_mem_halfStar hw with rfl | rfl
  · rfl
  · exact (hs hv hw).elim
  · exact (hs hw hv).elim
  · rfl

/-- Networks with the weak topology are paracompact. -/
theorem paracompact (hw : P.weak = true) : ParacompactSpace P.Space := by
  have := P.perfectlyNormal hw
  refine ⟨fun α U hU hcov ↦ ?_⟩
  have pick (z : P.Space) : ∃ a, z ∈ U a := mem_iUnion.mp (hcov ▸ mem_univ z)
  have shrink (v : V) (W : Set P.Space) (hW : IsOpen W) (hv : P.vertex v ∈ W) :
      ∃ A, IsOpen A ∧ P.vertex v ∈ A ∧ closure A ⊆ W := by
    obtain ⟨A, hA, hs, hc⟩ := normal_exists_closure_subset isClosed_singleton hW
      (singleton_subset_iff.mpr hv)
    exact ⟨A, hA, singleton_subset_iff.mp hs, hc⟩
  choose i hi using fun v ↦ pick (P.vertex v)
  choose A hA hvA hAW using fun v ↦ shrink v (U (i v) ∩ P.halfStar v)
    ((hU _).inter (P.isOpen_halfStar v)) ⟨hi v, P.vertex_mem_halfStar v⟩
  choose D hD hvD hDA using fun v ↦ shrink v (A v) (hA v) (hvA v)
  let O (e : E) (a : α) : Set P.Space :=
    (U a ∩ P.strip e) ∩ (closure (D (P.src e)) ∪ closure (D (P.dst e)))ᶜ
  have hO (e : E) (a : α) : IsOpen (O e a) := ((hU a).inter (P.open_strip e)).inter
    (isClosed_closure.union isClosed_closure).isOpen_compl
  have hcomp (e : E) : IsCompact (range (P.put e) ∩ (⋃ v, A v)ᶜ) :=
    (isCompact_range (P.continuous_put e)).inter_right (isOpen_iUnion hA).isClosed_compl
  have hsub (e : E) : range (P.put e) ∩ (⋃ v, A v)ᶜ ⊆ ⋃ a, O e a := by
    rintro _ ⟨⟨x, rfl⟩, hz⟩
    have hz' (v : V) : P.put e x ∉ A v := fun h ↦ hz (mem_iUnion.mpr ⟨v, h⟩)
    obtain ⟨a, ha⟩ := pick (P.put e x)
    have hs : P.put e x ∈ P.strip e := (P.signal_ne e x).mpr
      ⟨fun h ↦ hz' (P.src e) (by rw [h, P.put_src]; exact hvA _),
        fun h ↦ hz' (P.dst e) (by rw [h, P.put_dst]; exact hvA _)⟩
    exact mem_iUnion.mpr ⟨a, ⟨ha, hs⟩, fun h ↦ h.elim (fun h ↦ hz' _ (hDA _ h))
      (fun h ↦ hz' _ (hDA _ h))⟩
  choose t ht using fun e ↦ (hcomp e).elim_finite_subcover (O e) (hO e) (hsub e)
  let R : V ⊕ (Σ e, t e) → Set P.Space :=
    Sum.elim (fun v ↦ U (i v) ∩ P.halfStar v) (fun p ↦ O p.1 p.2.val)
  refine ⟨V ⊕ (Σ e, t e), R, ?_, eq_univ_of_forall fun z ↦ ?_, fun z ↦ ?_, ?_⟩
  · rintro (v | ⟨e, a⟩)
    · exact (hU _).inter (P.isOpen_halfStar v)
    · exact hO e a
  · by_cases hz : z ∈ ⋃ v, A v
    · obtain ⟨v, hv⟩ := mem_iUnion.mp hz
      exact mem_iUnion.mpr ⟨Sum.inl v, hAW v (subset_closure hv)⟩
    · obtain ⟨e, x, rfl⟩ := P.edge_cases z
      obtain ⟨a, ha, hm⟩ := mem_iUnion₂.mp (ht e ⟨mem_range_self x, hz⟩)
      exact mem_iUnion.mpr ⟨Sum.inr ⟨e, a, ha⟩, hm⟩
  · by_cases hz : z ∈ range P.vertex
    · obtain ⟨v, rfl⟩ := hz
      refine ⟨D v, (hD v).mem_nhds (hvD v), (finite_singleton (Sum.inl v)).subset ?_⟩
      have hDs : D v ⊆ P.halfStar v := fun y hy ↦
        (hAW v (subset_closure (hDA v (subset_closure hy)))).2
      rintro (w | ⟨e, a⟩) ⟨y, hy, hyD⟩
      · exact congrArg Sum.inl (P.halfStar_unique hy.2 (hDs hyD))
      · have hy' : y ∈ O e a.val := hy
        obtain ⟨x, -, rfl⟩ := P.strip_eq e ▸ hy'.1.2
        rcases P.end_of_mem_halfStar (hDs hyD) with h | h
        · exact (hy'.2 (Or.inl (h ▸ subset_closure hyD))).elim
        · exact (hy'.2 (Or.inr (h ▸ subset_closure hyD))).elim
    · obtain ⟨e, he⟩ := P.cover hz
      refine ⟨P.strip e, (P.open_strip e).mem_nhds he,
        (((toFinite {P.src e, P.dst e}).image Sum.inl).union
          ((toFinite (univ : Set (t e))).image fun a ↦ Sum.inr ⟨e, a⟩)).subset ?_⟩
      rintro (w | ⟨f, a⟩) ⟨y, hy, hye⟩
      · obtain ⟨x, -, rfl⟩ := P.strip_eq e ▸ hye
        exact Or.inl ⟨w, P.end_of_mem_halfStar hy.2, rfl⟩
      · have hy' : y ∈ O f a.val := hy
        obtain rfl := P.strip_unique e f hye hy'.1.2
        exact Or.inr ⟨a, mem_univ _, rfl⟩
  · rintro (v | ⟨e, a⟩)
    · exact ⟨i v, inter_subset_left⟩
    · exact ⟨a.val, fun _ h ↦ h.1.1⟩

/-- A network with countably many edges is σ-compact. -/
theorem sigmaCompact [Countable E] : SigmaCompactSpace P.Space := by
  rw [← isSigmaCompact_univ_iff, ← P.surjective_glue.range_eq]
  exact isSigmaCompact_range P.continuous_glue

/-- A network with uncountably many edges does not satisfy the countable chain condition. -/
theorem not_ccc [Uncountable E] : ¬∀ S : Set (Set P.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hi : Injective P.strip := fun e f he ↦ by
    obtain ⟨z, hz⟩ := (P.connected_strip e).nonempty
    exact P.strip_unique e f hz (he ▸ hz)
  have hc := h (range P.strip)
    (by rintro _ ⟨e, rfl⟩; exact ⟨P.open_strip e, (P.connected_strip e).nonempty⟩) (by
      rintro _ ⟨e, rfl⟩ _ ⟨f, rfl⟩ hn
      exact disjoint_left.mpr fun z he hf ↦ hn (congrArg _ (P.strip_unique e f he hf)))
  exact not_countable (α := E) (countable_univ_iff.mp
    (countable_of_injective_of_countable_image hi.injOn (image_univ ▸ hc)))

/-- No countable set has totally disconnected complement in a network with an edge. -/
theorem not_hasCountableDispersionSet [Nonempty E] : ¬HasCountableDispersionSet P.Space :=
  let e := Classical.arbitrary E
  fun _ ↦ RigidSquare.not_hasCountableDispersionSet
    (hasCountableDispersionSet_of_injective (P.put_injective e) (P.continuous_put e))

/-- A network with an edge is not meagre in itself. -/
theorem not_isMeagre [Nonempty E] : ¬IsMeagre (univ : Set P.Space) := by
  let e := Classical.arbitrary E
  intro h
  let g (x : inside (P.mark e)) : P.Space := P.put e x.val
  have ho : IsOpen (inside (P.mark e)) :=
    isOpen_compl_singleton.inter isOpen_compl_singleton
  have hr : range g = P.strip e := by
    rw [P.strip_eq, image_eq_range]
  have hg : IsOpenEmbedding g :=
    ⟨(P.embeds e).isEmbedding.comp IsEmbedding.subtypeVal, hr ▸ P.open_strip e⟩
  have : LocallyCompactSpace (inside (P.mark e)) := ho.locallyCompactSpace
  have : Nonempty (inside (P.mark e)) := (connected_inside (P.mark e)).nonempty.to_subtype
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty
    (h.preimage_of_isOpenMap hg.continuous hg.isOpenMap)

/-- A network with at least one and at most continuum many edges has the cardinality of the
continuum. -/
theorem cardinality [Nonempty E] (hE : #E ≤ 𝔠) : #P.Space = 𝔠 := by
  let e := Classical.arbitrary E
  refine le_antisymm ((mk_le_of_surjective P.surjective_glue).trans ?_) ?_
  · have hK : #RigidSquare ≤ 𝔠 := CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
    rw [mk_sigma, sum_const, lift_id, lift_id]
    exact (mul_le_mul' hE hK).trans continuum_mul_self.le
  · rw [← mk_Icc_real zero_lt_one]
    exact mk_le_of_injective ((P.put_injective e).comp puncture_injective)

end Plan

variable (G : Type) (n : ℕ) (J : Type) [Group G] [Fits G] [Fits J] [Nontrivial G] [Infinite J]

/-- Weak Cayley networks are perfectly normal. -/
theorem weak_perfectlyNormal : PerfectlyNormalSpace (Space G n J true) :=
  (graph G n J true).perfectlyNormal rfl

/-- Weak Cayley networks are Fréchet–Urysohn. -/
theorem weak_frechetUrysohn : FrechetUrysohnSpace (Space G n J true) :=
  (graph G n J true).frechetUrysohn rfl

/-- Weak Cayley networks are locally path connected. -/
theorem weak_locallyPathConnected : LocallyPathConnectedSpace (Space G n J true) :=
  (graph G n J true).locallyPathConnected rfl

/-- Weak Cayley networks are paracompact. -/
theorem weak_paracompact : ParacompactSpace (Space G n J true) :=
  (graph G n J true).paracompact rfl

/-- Weak Cayley networks are not first countable. -/
theorem weak_not_firstCountable : ¬FirstCountableTopology (Space G n J true) :=
  (graph G n J true).not_firstCountable rfl (Sum.inl 1)

variable (weak : Bool)

/-- Cayley networks of countable groups with countably many parallel edges are σ-compact. -/
theorem sigmaCompact [Countable G] [Countable J] : SigmaCompactSpace (Space G n J weak) :=
  (graph G n J weak).sigmaCompact

/-- Cayley networks with uncountably many parallel edges fail the countable chain condition. -/
theorem not_ccc [Uncountable J] : ¬∀ S : Set (Set (Space G n J weak)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have : Uncountable (Arrows G n J) := by
    let v := (Classical.arbitrary (Labels G n J)).1
    have hf : Injective (fun j : J ↦ ((1, v, j) : Arrows G n J)) :=
      fun _ _ he ↦ congrArg (fun e ↦ e.2.2) he
    exact hf.uncountable
  exact (graph G n J weak).not_ccc

/-- No Cayley network has a countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet (Space G n J weak) :=
  (graph G n J weak).not_hasCountableDispersionSet

/-- Cayley networks are not meagre in themselves. -/
theorem not_isMeagre : ¬IsMeagre (univ : Set (Space G n J weak)) :=
  (graph G n J weak).not_isMeagre

/-- Cayley networks have the cardinality of the continuum. -/
theorem cardinality : #(Space G n J weak) = 𝔠 := by
  refine (graph G n J weak).cardinality ?_
  have hl : #(Labels G n J) ≤ 𝔠 := by
    have h := mk_le_of_injective (paint G n J).injective
    rwa [mk_Ioc_real zero_lt_one] at h
  rw [Arrows, mk_prod, lift_id, lift_id]
  exact (mul_le_mul' Fits.bound hl).trans continuum_mul_self.le

end Cayley

end TopologyByExample
