/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Identifying pairs of points

Let `L` be a space with a family of disjoint pairs of points. We identify the two points of each
pair. A basic open set consists of the points all of whose representatives belong to an open set
of `L`. This topology is finer than the quotient topology, and the two can differ if there are
infinitely many pairs.

If `L` is metrizable and the pairs are dense enough, then the resulting space is Hausdorff,
semiregular and strongly connected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A family of disjoint pairs of different points of `L`. -/
structure PointPairs (I L : Type*) where
  /-- The first point of a pair. -/
  fst : I → L
  /-- The second point of a pair. -/
  snd : I → L
  /-- All these points are different. -/
  injective : Function.Injective (Sum.elim fst snd)

namespace PointPairs

variable {I L : Type*} (P : PointPairs I L)

/-- The set of all points that belong to a pair. -/
def pts : Set L := range P.fst ∪ range P.snd

/-- Different pairs have different first points. -/
theorem fst_injective : Function.Injective P.fst := fun i j h ↦
  Sum.inl_injective (P.injective (by simpa using h))

/-- Different pairs have different second points. -/
theorem snd_injective : Function.Injective P.snd := fun i j h ↦
  Sum.inr_injective (P.injective (by simpa using h))

/-- A first point is never a second point. -/
theorem fst_ne_snd (i j : I) : P.fst i ≠ P.snd j := fun h ↦
  Sum.inl_ne_inr (P.injective (a₁ := .inl i) (a₂ := .inr j) (by simpa using h))

/-- Countably many pairs have countably many points. -/
theorem countable_pts [Countable I] : P.pts.Countable :=
  (countable_range _).union (countable_range _)

/-- The space in which the two points of every pair are identified. The point given by a pair is
represented by the first point of the pair. -/
def Glued : Type _ := {z : L // z ∉ range P.snd}

namespace Glued

variable {P}

/-- The set of all points all of whose representatives belong to `W`. -/
def lift (P : PointPairs I L) (W : Set L) : Set P.Glued :=
  {z | z.val ∈ W ∧ ∀ i, P.fst i = z.val → P.snd i ∈ W}

/-- The sets `lift P W` are compatible with intersections. -/
theorem lift_inter (V W : Set L) : lift P (V ∩ W) = lift P V ∩ lift P W := by
  ext z
  exact ⟨fun h ↦ ⟨⟨h.1.1, fun i hi ↦ (h.2 i hi).1⟩, ⟨h.1.2, fun i hi ↦ (h.2 i hi).2⟩⟩,
    fun h ↦ ⟨⟨h.1.1, h.2.1⟩, fun i hi ↦ ⟨h.1.2 i hi, h.2.2 i hi⟩⟩⟩

/-- A larger set `W` gives a larger set `lift P W`. -/
theorem lift_mono {V W : Set L} (h : V ⊆ W) : lift P V ⊆ lift P W :=
  fun _ hz ↦ ⟨h hz.1, fun i hi ↦ h (hz.2 i hi)⟩

variable [TopologicalSpace L]

/-- The basic open sets are the sets `lift P W` for the open sets `W` of `L`. -/
instance : TopologicalSpace P.Glued where
  IsOpen U := ∀ z ∈ U, ∃ W, IsOpen W ∧ z ∈ lift P W ∧ lift P W ⊆ U
  isOpen_univ := fun z _ ↦ ⟨univ, isOpen_univ, ⟨mem_univ _, fun _ _ ↦ mem_univ _⟩, subset_univ _⟩
  isOpen_inter U V hU hV z hz := by
    obtain ⟨A, hA, hzA, hAU⟩ := hU z hz.1
    obtain ⟨B, hB, hzB, hBV⟩ := hV z hz.2
    refine ⟨A ∩ B, hA.inter hB, ?_, ?_⟩ <;> rw [lift_inter]
    · exact ⟨hzA, hzB⟩
    · exact inter_subset_inter hAU hBV
  isOpen_sUnion s hs z hz := by
    obtain ⟨U, hU, hzU⟩ := hz
    obtain ⟨W, hW, hzW, h⟩ := hs U hU z hzU
    exact ⟨W, hW, hzW, h.trans (subset_sUnion_of_mem hU)⟩

/-- The basic open sets are open. -/
theorem isOpen_lift {W : Set L} (hW : IsOpen W) : IsOpen (lift P W) :=
  fun _ hz ↦ ⟨W, hW, hz, Subset.rfl⟩

/-- Every neighbourhood contains a basic neighbourhood. -/
theorem mem_nhds_iff {z : P.Glued} {A : Set P.Glued} :
    A ∈ 𝓝 z ↔ ∃ W, IsOpen W ∧ z ∈ lift P W ∧ lift P W ⊆ A := by
  rw [_root_.mem_nhds_iff]
  constructor
  · rintro ⟨U, hUA, hU, hz⟩
    obtain ⟨W, hW, hzW, h⟩ := hU z hz
    exact ⟨W, hW, hzW, h.trans hUA⟩
  · rintro ⟨W, hW, hz, h⟩
    exact ⟨_, h, isOpen_lift hW, hz⟩

/-- The point represented by a point that belongs to no pair. -/
def mk (z : L) (hz : z ∉ P.pts) : P.Glued := ⟨z, fun h ↦ hz (.inr h)⟩

omit [TopologicalSpace L] in
/-- A point without a partner belongs to `lift P W` if and only if it belongs to `W`. -/
theorem mk_mem_lift {z : L} (hz : z ∉ P.pts) {W : Set L} : mk z hz ∈ lift P W ↔ z ∈ W :=
  ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun i hi ↦ (hz (.inl ⟨i, hi⟩)).elim⟩⟩

/-- The point given by a pair. -/
def pair (i : I) : P.Glued := ⟨P.fst i, fun ⟨j, hj⟩ ↦ P.fst_ne_snd i j hj.symm⟩

omit [TopologicalSpace L] in
/-- The point given by a pair belongs to `lift P W` if and only if both points of the pair belong to
`W`. -/
theorem pair_mem_lift {i : I} {W : Set L} : pair i ∈ lift P W ↔ P.fst i ∈ W ∧ P.snd i ∈ W :=
  ⟨fun h ↦ ⟨h.1, h.2 i rfl⟩, fun h ↦ ⟨h.1, fun j hj ↦ by
    rw [P.fst_injective hj]
    exact h.2⟩⟩

omit [TopologicalSpace L] in
/-- Every point is represented by a point without a partner or by a pair. -/
theorem eq_mk_or_eq_pair (z : P.Glued) :
    (∃ a, ∃ h : a ∉ P.pts, z = mk a h) ∨ ∃ i, z = pair i := by
  by_cases h : z.val ∈ range P.fst
  · obtain ⟨i, hi⟩ := h
    exact .inr ⟨i, Subtype.ext hi.symm⟩
  · exact .inl ⟨z.val, fun h' ↦ h'.elim h z.property, rfl⟩

omit [TopologicalSpace L] in
/-- The space has at least as many points as belong to no pair. -/
theorem mk_injective : Function.Injective fun z : {z : L // z ∉ P.pts} ↦ mk z.val z.property :=
  fun _ _ h ↦ Subtype.ext (congrArg (fun w : P.Glued ↦ w.val) h)

/-- The points that belong to no pair have the same topology as in `L`. -/
theorem isEmbedding_mk : IsEmbedding fun z : {z : L // z ∉ P.pts} ↦ mk z.val z.property := by
  refine ⟨⟨?_⟩, mk_injective⟩
  refine le_antisymm ?_ ?_
  · rw [← continuous_iff_le_induced, continuous_iff_continuousAt]
    intro z A hA
    obtain ⟨W, hW, hz, h⟩ := mem_nhds_iff.1 hA
    change ∀ᶠ w : {z : L // z ∉ P.pts} in 𝓝 z, mk w.val w.property ∈ A
    filter_upwards [(hW.preimage continuous_subtypeVal).mem_nhds hz.1] with w hw
    exact h ((mk_mem_lift w.property).2 hw)
  · rintro U ⟨W, hW, rfl⟩
    refine ⟨lift P W, isOpen_lift hW, ?_⟩
    ext z
    exact mk_mem_lift z.property

/-- The space is Hausdorff if `L` is. -/
instance [T2Space L] : T2Space P.Glued := by
  classical
  refine ⟨fun z w hzw ↦ ?_⟩
  have fin (z : P.Glued) : ({z.val} ∪ P.snd '' {i | P.fst i = z.val} : Set L).Finite := by
    refine (finite_singleton _).union (Set.Subsingleton.finite ?_ |>.image _)
    exact fun i hi j hj ↦ P.fst_injective (Eq.trans hi (Eq.symm hj))
  have hd : Disjoint ({z.val} ∪ P.snd '' {i | P.fst i = z.val} : Set L)
      ({w.val} ∪ P.snd '' {i | P.fst i = w.val}) := by
    rw [Set.disjoint_left]
    rintro a (rfl | ⟨i, hi, rfl⟩) (h | ⟨j, hj, hij⟩)
    · exact hzw (Subtype.ext h)
    · exact z.property ⟨j, hij⟩
    · exact w.property ⟨i, h⟩
    · exact hzw (Subtype.ext (by
        rw [← (show P.fst i = z.val from hi), ← (show P.fst j = w.val from hj),
          P.snd_injective hij]))
  obtain ⟨U, V, hU, hV, hzU, hwV, hUV⟩ := SeparatedNhds.of_finite (fin z) (fin w) hd
  refine ⟨lift P U, lift P V, isOpen_lift hU, isOpen_lift hV,
    ⟨hzU (.inl rfl), fun i hi ↦ hzU (.inr ⟨i, hi, rfl⟩)⟩,
    ⟨hwV (.inl rfl), fun i hi ↦ hwV (.inr ⟨i, hi, rfl⟩)⟩, ?_⟩
  exact Set.disjoint_left.2 fun a ha hb ↦ Set.disjoint_left.1 hUV ha.1 hb.1

/-- The space is second countable if `L` is. -/
instance [SecondCountableTopology L] : SecondCountableTopology P.Glued := by
  have hB := isBasis_countableBasis L
  let 𝒰 : Set (Set P.Glued) :=
    (fun p : Set L × Set L ↦ lift P (p.1 ∪ p.2)) '' (countableBasis L ×ˢ countableBasis L)
  have h𝒰 : IsTopologicalBasis 𝒰 := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨⟨A, B⟩, ⟨hA, hB'⟩, rfl⟩
      exact isOpen_lift ((hB.isOpen hA).union (hB.isOpen hB'))
    · intro z U hz hU
      obtain ⟨W, hW, hzW, hWU⟩ := hU z hz
      rcases eq_mk_or_eq_pair z with ⟨a, h, rfl⟩ | ⟨i, rfl⟩
      · obtain ⟨A, hA, hzA, hAW⟩ := hB.exists_subset_of_mem_open hzW.1 hW
        refine ⟨_, ⟨(A, A), ⟨hA, hA⟩, rfl⟩, (mk_mem_lift h).2 (.inl hzA), ?_⟩
        exact (lift_mono (union_subset hAW hAW)).trans hWU
      · rw [pair_mem_lift] at hzW
        obtain ⟨A, hA, hzA, hAW⟩ := hB.exists_subset_of_mem_open hzW.1 hW
        obtain ⟨B, hB', hzB, hBW⟩ := hB.exists_subset_of_mem_open hzW.2 hW
        refine ⟨_, ⟨(A, B), ⟨hA, hB'⟩, rfl⟩, pair_mem_lift.2 ⟨.inl hzA, .inr hzB⟩, ?_⟩
        exact (lift_mono (union_subset hAW hBW)).trans hWU
  exact h𝒰.secondCountableTopology
    (((countable_countableBasis L).prod (countable_countableBasis L)).image _)

variable (hd : Dense P.ptsᶜ)
include hd

/-- If `lift P U` is contained in the closure of `lift P V`, then `U` is contained in the closure
of `V`. -/
theorem subset_closure_of_lift {U V : Set L} (hU : IsOpen U)
    (h : lift P U ⊆ closure (lift P V)) : U ⊆ closure V := by
  by_contra hn
  rw [not_subset] at hn
  obtain ⟨a, haU, haV⟩ := hn
  obtain ⟨b, hb, hbP⟩ := hd.inter_open_nonempty (U \ closure V) (hU.sdiff isClosed_closure)
    ⟨a, haU, haV⟩
  obtain ⟨c, hc, hcV⟩ := mem_closure_iff.1 (h ((mk_mem_lift hbP).2 hb.1)) _
    (isOpen_lift isClosed_closure.isOpen_compl) ((mk_mem_lift hbP).2 hb.2)
  exact hc.1 (subset_closure hcV.1)

/-- The space is semiregular if `L` is a regular space in which the points without a partner are
dense. -/
theorem semiregularSpace [RegularSpace L] : SemiregularSpace P.Glued := by
  have key : ∀ z : P.Glued, ∀ W, IsOpen W → z ∈ lift P W → ∃ V, IsOpen V ∧
      interior (closure V) = V ∧ z ∈ lift P V ∧ V ⊆ W := by
    intro z W hW hz
    have reg : ∀ a ∈ W, ∃ V, IsOpen V ∧ a ∈ V ∧ closure V ⊆ W := fun a ha ↦ by
      obtain ⟨V, ⟨haV, hV⟩, h⟩ :=
        ((nhds_basis_opens a).nhds_closure).mem_iff.1 (hW.mem_nhds ha)
      exact ⟨V, hV, haV, h⟩
    obtain ⟨A, hA, hzA, hAW⟩ := reg _ hz.1
    have hB : ∃ B, IsOpen B ∧ (∀ i, P.fst i = z.val → P.snd i ∈ B) ∧ closure B ⊆ W := by
      by_cases h : ∃ i, P.fst i = z.val
      · obtain ⟨i, hi⟩ := h
        obtain ⟨B, hB, hiB, hBW⟩ := reg _ (hz.2 i hi)
        exact ⟨B, hB, fun j hj ↦ by rwa [P.fst_injective (hj.trans hi.symm)], hBW⟩
      · exact ⟨∅, isOpen_empty, fun i hi ↦ (h ⟨i, hi⟩).elim, by simp⟩
    obtain ⟨B, hB, hzB, hBW⟩ := hB
    have hAB : A ∪ B ⊆ interior (closure (A ∪ B)) := (hA.union hB).subset_interior_closure
    refine ⟨interior (closure (A ∪ B)), isOpen_interior, interior_closure_idem,
      ⟨hAB (.inl hzA), fun i hi ↦ hAB (.inr (hzB i hi))⟩, ?_⟩
    rw [closure_union]
    exact interior_subset.trans (union_subset hAW hBW)
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU ▸ isOpen_interior) ?_⟩
  intro z U hz hU
  obtain ⟨W, hW, hzW, hWU⟩ := hU z hz
  obtain ⟨V, hV, hVr, hzV, hVW⟩ := key z W hW hzW
  refine ⟨lift P V, ?_, hzV, (lift_mono hVW).trans hWU⟩
  refine Subset.antisymm ?_ (isOpen_lift hV).subset_interior_closure
  intro w hw
  obtain ⟨O, hO, hwO, hOV⟩ := mem_nhds_iff.1 (isOpen_interior.mem_nhds hw)
  have h1 : O ⊆ V := by
    rw [← hVr]
    exact interior_maximal (subset_closure_of_lift hd hO (hOV.trans interior_subset)) hO
  exact lift_mono h1 hwO

/-- The point given by a pair is in the closure of `lift P U` if `U` is an open set that contains
one of the two points. -/
theorem pair_mem_closure {i : I} {U : Set L} (hU : IsOpen U) (h : P.fst i ∈ U ∨ P.snd i ∈ U) :
    pair i ∈ closure (lift P U) := by
  refine mem_closure_iff_nhds.2 fun A hA ↦ ?_
  obtain ⟨W, hW, hi, hWA⟩ := mem_nhds_iff.1 hA
  rw [pair_mem_lift] at hi
  have : (W ∩ U).Nonempty := h.elim (fun h ↦ ⟨_, hi.1, h⟩) fun h ↦ ⟨_, hi.2, h⟩
  obtain ⟨b, hb, hbP⟩ := hd.inter_open_nonempty _ (hW.inter hU) this
  exact ⟨mk b hbP, hWA ((mk_mem_lift hbP).2 hb.1), (mk_mem_lift hbP).2 hb.2⟩

omit hd in
/-- Suppose that `K` is an increasing sequence of preconnected sets with dense union. Suppose that
any two points of `K n` that are close enough are limits of the first points and of the second
points of the same pairs. Then the space is strongly connected. -/
theorem stronglyConnectedSpace {K : ℕ → Set L} (hK : ∀ n, IsPreconnected (K n))
    (hm : Monotone K) (hKP : ∀ n, K n ⊆ P.ptsᶜ) (hD : Dense (⋃ n, K n))
    (hl : ∀ n, ∀ s ∈ K n, ∃ N ∈ 𝓝 s, ∀ t ∈ K n ∩ N, ∀ U V : Set L, IsOpen U → IsOpen V →
      s ∈ U → t ∈ V → ∃ i, P.fst i ∈ U ∧ P.snd i ∈ V) :
    StronglyConnectedSpace P.Glued := by
  have hd : Dense P.ptsᶜ := hD.mono (iUnion_subset hKP)
  refine ⟨fun f ↦ ?_⟩
  -- the function is constant on `K n`
  have hcon : ∀ n, ∀ s, ∀ hs : s ∈ K n, ∀ t, ∀ ht : t ∈ K n,
      f (mk s (hKP n hs)) = f (mk t (hKP n ht)) := by
    intro n s hs t ht
    have : PreconnectedSpace (K n) := isPreconnected_iff_preconnectedSpace.1 (hK n)
    have hloc : IsLocallyConstant fun z : K n ↦ f (mk z.val (hKP n z.property)) := by
      refine (IsLocallyConstant.iff_eventually_eq _).2 fun s ↦ ?_
      obtain ⟨N, hN, h⟩ := hl n s.val s.property
      filter_upwards [continuous_subtypeVal.continuousAt.preimage_mem_nhds hN] with t ht
      by_contra hne
      obtain ⟨A, htA, hA, B, hsB, hB, hAB⟩ := exists_open_nhds_disjoint_closure hne
      obtain ⟨V, hV, htV, hVA⟩ :=
        mem_nhds_iff.1 (f.continuous.continuousAt.preimage_mem_nhds (hA.mem_nhds htA))
      obtain ⟨U, hU, hsU, hUB⟩ :=
        mem_nhds_iff.1 (f.continuous.continuousAt.preimage_mem_nhds (hB.mem_nhds hsB))
      obtain ⟨i, hi, hi'⟩ := h t.val ⟨t.property, ht⟩ U V hU hV hsU.1 htV.1
      have h1 := map_mem_closure f.continuous (pair_mem_closure hd hU (.inl hi)) hUB
      have h2 := map_mem_closure f.continuous (pair_mem_closure hd hV (.inr hi')) hVA
      exact Set.disjoint_left.1 hAB h2 h1
    exact hloc.apply_eq_of_preconnectedSpace ⟨s, hs⟩ ⟨t, ht⟩
  let M : Set P.Glued := {z | ∃ n, ∃ s, ∃ hs : s ∈ K n, z = mk s (hKP n hs)}
  have hM : Dense M := by
    refine dense_iff_inter_open.2 fun U hU ⟨z, hz⟩ ↦ ?_
    obtain ⟨W, hW, hzW, hWU⟩ := hU z hz
    obtain ⟨s, hsW, hs⟩ := hD.inter_open_nonempty W hW ⟨_, hzW.1⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 hs
    exact ⟨mk s (hKP n hn), hWU ((mk_mem_lift _).2 hsW), n, s, hn, rfl⟩
  intro x y
  obtain ⟨_, n, s, hs, rfl⟩ := hM.nonempty_iff.2 ⟨x⟩
  have : (f : P.Glued → ℝ) = fun _ ↦ f (mk s (hKP n hs)) := by
    refine Continuous.ext_on hM f.continuous continuous_const ?_
    rintro _ ⟨m, t, ht, rfl⟩
    exact hcon (max m n) t (hm (le_max_left m n) ht) s (hm (le_max_right m n) hs)
  exact (congrFun this x).trans (congrFun this y).symm

/-- The space is of second category if `L` is and if the set of points with a partner is
meagre in `L`. -/
theorem not_isMeagre_univ (hL : ¬IsMeagre (univ : Set L)) (hP : IsMeagre P.pts) :
    ¬IsMeagre (univ : Set P.Glued) := by
  intro h
  obtain ⟨S, hS, hc, hcov⟩ := isMeagre_iff_countable_union_isNowhereDense.1 h
  refine hL ?_
  have h1 (N : Set P.Glued) (hN : IsNowhereDense N) :
      IsNowhereDense {a : L | ∃ h : a ∉ P.pts, mk a h ∈ N} := by
    refine eq_empty_iff_forall_notMem.2 fun a ha ↦ ?_
    obtain ⟨b, hb, hbP⟩ := hd.inter_open_nonempty _ isOpen_interior ⟨a, ha⟩
    have : lift P (interior (closure {a : L | ∃ h : a ∉ P.pts, mk a h ∈ N})) ⊆ closure N := by
      intro z hz
      refine mem_closure_iff_nhds.2 fun A hA ↦ ?_
      obtain ⟨W, hW, hzW, hWA⟩ := mem_nhds_iff.1 hA
      obtain ⟨c, hcW, hcP, hcN⟩ := mem_closure_iff.1 (interior_subset hz.1) W hW hzW.1
      exact ⟨mk c hcP, hWA ((mk_mem_lift hcP).2 hcW), hcN⟩
    have h2 := interior_maximal this (isOpen_lift isOpen_interior) ((mk_mem_lift hbP).2 hb)
    rw [hN] at h2
    exact h2
  have h2 : IsMeagre (⋃ N ∈ S, {a : L | ∃ h : a ∉ P.pts, mk a h ∈ N}) :=
    isMeagre_biUnion hc fun N hN ↦ (h1 N (hS N hN)).isMeagre
  refine (hP.union h2).mono fun a _ ↦ ?_
  by_cases ha : a ∈ P.pts
  · exact .inl ha
  · obtain ⟨N, hN, haN⟩ := hcov (mem_univ (mk a ha))
    exact .inr (mem_biUnion hN ⟨ha, haN⟩)

omit hd

/-- The set of all points of `W` with a partner outside `W`. -/
def cut (P : PointPairs I L) (W : Set L) : Set L :=
  {a | ∃ i, a = P.fst i ∧ P.snd i ∉ W ∨ a = P.snd i ∧ P.fst i ∉ W}

/-- Every closed set is a countable intersection of open sets if `L` is second countable and
every open set `W` has this property: the points outside `W` and the points with a partner outside
`W` together form a countable intersection of open sets. -/
theorem isGδ_of_isClosed [SecondCountableTopology L]
    (h : ∀ W : Set L, IsOpen W → IsGδ (Wᶜ ∪ cut P W)) {A : Set P.Glued} (hA : IsClosed A) :
    IsGδ A := by
  have key (W : Set L) (hW : IsOpen W) : IsGδ (lift P W)ᶜ := by
    obtain ⟨S, hS, hc, hSW⟩ := h W hW
    have : (lift P W)ᶜ = ⋂ O ∈ S, lift P O := by
      ext z
      simp only [mem_iInter]
      constructor
      · intro hz O hO
        have hO' : Wᶜ ∪ cut P W ⊆ O := hSW ▸ sInter_subset_of_mem hO
        refine ⟨hO' ?_, fun i hi ↦ hO' ?_⟩
        · by_contra hn
          rw [mem_union, not_or, mem_compl_iff, not_not] at hn
          exact hz ⟨hn.1, fun i hi ↦ by_contra fun h' ↦ hn.2 ⟨i, .inl ⟨hi.symm, h'⟩⟩⟩
        · by_contra hn
          rw [mem_union, not_or, mem_compl_iff, not_not] at hn
          refine hz ⟨?_, fun j hj ↦ ?_⟩
          · rw [← hi]
            exact by_contra fun h' ↦ hn.2 ⟨i, .inr ⟨rfl, h'⟩⟩
          · rw [P.fst_injective (hj.trans hi.symm)]
            exact hn.1
      · intro hz hzW
        have : z.val ∈ ⋂₀ S := mem_sInter.2 fun O hO ↦ (hz O hO).1
        rw [← hSW] at this
        rcases this with h' | ⟨i, ⟨hi, h'⟩ | ⟨hi, h'⟩⟩
        · exact h' hzW.1
        · exact h' (hzW.2 i hi.symm)
        · exact z.property ⟨i, hi.symm⟩
    rw [this]
    exact IsGδ.biInter hc fun O hO ↦ (isOpen_lift (hS O hO)).isGδ
  obtain ⟨T, hTc, hTs, hT⟩ := isOpen_sUnion_countable
    {V : Set P.Glued | V ⊆ Aᶜ ∧ ∃ W, IsOpen W ∧ V = lift P W}
    fun V ⟨_, W, hW, h⟩ ↦ h ▸ isOpen_lift hW
  have hA' : A = ⋂ V ∈ T, Vᶜ := by
    rw [← compl_iUnion₂, ← sUnion_eq_biUnion, hT, eq_compl_iff_isCompl, isCompl_comm,
      ← eq_compl_iff_isCompl]
    refine Subset.antisymm (sUnion_subset fun V hV ↦ hV.1) fun z hz ↦ ?_
    obtain ⟨W, hW, hzW, hWA⟩ := hA.isOpen_compl z hz
    exact ⟨_, ⟨hWA, W, hW, rfl⟩, hzW⟩
  rw [hA']
  refine IsGδ.biInter hTc fun V hV ↦ ?_
  obtain ⟨-, W, hW, rfl⟩ := hTs hV
  exact key W hW

/-- The space is `σ`-compact if the points without a partner are covered by countably many compact
sets of such points, and there are only countably many pairs. -/
theorem sigmaCompactSpace [Countable I] {K : ℕ → Set L} (hK : ∀ n, IsCompact (K n))
    (hKP : ⋃ n, K n = P.ptsᶜ) : SigmaCompactSpace P.Glued := by
  refine isSigmaCompact_univ_iff.1 ?_
  have h1 (n : ℕ) : IsCompact ((fun z : {z : L // z ∉ P.pts} ↦ mk z.val z.property) ''
      (Subtype.val ⁻¹' K n)) := by
    refine IsCompact.image ?_ isEmbedding_mk.continuous
    refine IsEmbedding.subtypeVal.isCompact_iff.2 ?_
    have : Subtype.val '' (Subtype.val ⁻¹' K n : Set {z : L // z ∉ P.pts}) = K n := by
      refine image_preimage_eq_of_subset fun a ha ↦ ⟨⟨a, ?_⟩, rfl⟩
      exact hKP.subset (mem_iUnion.2 ⟨n, ha⟩)
    rw [this]
    exact hK n
  have h2 : (univ : Set P.Glued) = (⋃ n, (fun z : {z : L // z ∉ P.pts} ↦ mk z.val z.property) ''
      (Subtype.val ⁻¹' K n)) ∪ ⋃ i : I, {pair i} := by
    refine Eq.symm (eq_univ_of_forall fun z ↦ ?_)
    rcases eq_mk_or_eq_pair z with ⟨a, h, rfl⟩ | ⟨i, rfl⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 (hKP.symm.subset h)
      exact .inl (mem_iUnion.2 ⟨n, ⟨a, h⟩, hn, rfl⟩)
    · exact .inr (mem_iUnion.2 ⟨i, rfl⟩)
  rw [h2]
  rw [union_eq_iUnion]
  refine isSigmaCompact_iUnion _ fun b ↦ ?_
  cases b
  · exact isSigmaCompact_iUnion_of_isCompact _ fun _ ↦ isCompact_singleton
  · exact isSigmaCompact_iUnion_of_isCompact _ h1

/-- A countable dispersion set of `L` and the points given by the pairs together form a countable
dispersion set. -/
theorem hasCountableDispersionSet [Countable I] [HasCountableDispersionSet L] :
    HasCountableDispersionSet P.Glued := by
  obtain ⟨D, hD, hDt⟩ := HasCountableDispersionSet.exists_set (X := L)
  refine ⟨⟨(fun z ↦ z.val) ⁻¹' D ∪ range pair, ?_, ?_⟩⟩
  · exact (hD.preimage_of_injOn (Subtype.val_injective.injOn)).union (countable_range _)
  · intro S hS hSc
    let g : {z : L // z ∉ P.pts} → P.Glued := fun z ↦ mk z.val z.property
    have hg : IsEmbedding g := isEmbedding_mk
    have hSg : g '' (g ⁻¹' S) = S := by
      refine image_preimage_eq_of_subset fun z hz ↦ ?_
      rcases eq_mk_or_eq_pair z with ⟨a, h, rfl⟩ | ⟨i, rfl⟩
      · exact ⟨⟨a, h⟩, rfl⟩
      · exact (hS hz (.inr ⟨i, rfl⟩)).elim
    have h1 : IsPreconnected (g ⁻¹' S) := by
      rw [← hg.isInducing.isPreconnected_image, hSg]
      exact hSc
    have h2 := hDt (Subtype.val '' (g ⁻¹' S)) (by
      rintro _ ⟨z, hz, rfl⟩ h
      exact hS hz (.inl h)) (h1.image _ continuous_subtypeVal.continuousOn)
    rw [← hSg]
    exact (subsingleton_of_image Subtype.val_injective _ h2).image _

section Paths

/-- Every point of `W` is joined to `c` by a path in `W` such that no point of the path except its
starting point belongs to a pair. -/
def Star (P : PointPairs I L) (W : Set L) (c : L) : Prop :=
  ∀ a ∈ W, ∃ γ : Path a c, ∀ t, γ t ∈ W ∧ (t ≠ 0 → γ t ∉ P.pts)

/-- A path as above gives a path in the new space. -/
theorem joinedIn {W W' : Set L} (hWW : W ⊆ W') {c : L} (hc : c ∉ P.pts) (hW : Star P W c) {a : L}
    (ha : a ∈ W) {p : P.Glued} (hp : p ∈ lift P W')
    (hrep : ∀ V, p ∈ lift P V → a ∈ V) (hrep' : ∀ h : a ∉ P.pts, p = mk a h) :
    JoinedIn (lift P W') p (mk c hc) := by
  classical
  obtain ⟨γ, hγ⟩ := hW a ha
  let δ : unitInterval → P.Glued := fun t ↦ if h : γ t ∈ P.pts then p else mk (γ t) h
  have h0 : ∀ t, γ t ∈ P.pts → t = 0 := fun t ht ↦ by_contra fun h ↦ (hγ t).2 h ht
  have hδ : Continuous δ := by
    refine continuous_iff_continuousAt.2 fun t A hA ↦ ?_
    obtain ⟨V, hV, htV, hVA⟩ := mem_nhds_iff.1 hA
    have h1 : γ t ∈ V := by
      by_cases h : γ t ∈ P.pts
      · rw [show δ t = p from dite_eq_left h] at htV
        rw [h0 t h, γ.source]
        exact hrep V htV
      · rw [show δ t = mk (γ t) h from dite_eq_right h] at htV
        exact htV.1
    have h2 : ∀ᶠ s in 𝓝 t, γ s ∈ P.pts → δ s = δ t := by
      by_cases ht : t = 0
      · refine Filter.Eventually.of_forall fun s hs ↦ ?_
        rw [h0 s hs, ht]
      · filter_upwards [isOpen_ne.mem_nhds ht] with s hs hs'
        exact (hs (h0 s hs')).elim
    change ∀ᶠ s in 𝓝 t, δ s ∈ A
    filter_upwards [h2, γ.continuous.continuousAt.preimage_mem_nhds (hV.mem_nhds h1)] with s hs hsV
    refine hVA ?_
    by_cases h : γ s ∈ P.pts
    · rw [hs h]
      exact htV
    · rw [show δ s = mk (γ s) h from dite_eq_right h]
      exact (mk_mem_lift h).2 hsV
  refine ⟨⟨⟨δ, hδ⟩, ?_, ?_⟩, fun t ↦ ?_⟩
  · change δ 0 = p
    by_cases h : γ 0 ∈ P.pts
    · exact dite_eq_left h
    · rw [show δ 0 = mk (γ 0) h from dite_eq_right h]
      have h' : a ∉ P.pts := by simpa using h
      rw [hrep' h']
      exact Subtype.ext γ.source
  · change δ 1 = mk c hc
    have h : γ 1 ∉ P.pts := by simpa using hc
    rw [show δ 1 = mk (γ 1) h from dite_eq_right h]
    exact Subtype.ext γ.target
  · change δ t ∈ lift P W'
    by_cases h : γ t ∈ P.pts
    · rw [show δ t = p from dite_eq_left h]
      exact hp
    · rw [show δ t = mk (γ t) h from dite_eq_right h]
      exact (mk_mem_lift h).2 (hWW (hγ t).1)

/-- Points represented by a point of `W` are joined to the centre of `W`. -/
theorem joinedIn_val {W W' : Set L} (hWW : W ⊆ W') {c : L} (hc : c ∉ P.pts) (hW : Star P W c)
    {p : P.Glued} (ha : p.val ∈ W) (hp : p ∈ lift P W') : JoinedIn (lift P W') p (mk c hc) :=
  joinedIn hWW hc hW ha hp (fun _ h ↦ h.1) fun _ ↦ rfl

/-- The space is path connected if there are paths as above from all points of `L`. -/
theorem pathConnectedSpace {c : L} (hc : c ∉ P.pts) (h : Star P univ c) :
    PathConnectedSpace P.Glued := by
  have : IsPathConnected (univ : Set P.Glued) := by
    refine ⟨mk c hc, mem_univ _, fun p _ ↦ ?_⟩
    have hu : p ∈ lift P univ := ⟨mem_univ _, fun _ _ ↦ mem_univ _⟩
    exact ((joinedIn_val Subset.rfl hc h (mem_univ _) hu).mono (subset_univ _)).symm
  exact pathConnectedSpace_iff_univ.2 this

/-- The space is locally path connected if the points of `L` have arbitrarily small open
neighbourhoods with paths as above. -/
theorem locallyPathConnectedSpace (h : ∀ a : L, ∀ U ∈ 𝓝 a, ∃ W, IsOpen W ∧ a ∈ W ∧ W ⊆ U ∧
    ∃ c, c ∉ P.pts ∧ Star P W c) : LocallyPathConnectedSpace P.Glued := by
  refine ⟨fun p ↦ ⟨fun N ↦ ⟨fun hN ↦ ?_, fun ⟨S, hS, hSN⟩ ↦
    Filter.mem_of_superset hS.1 hSN⟩⟩⟩
  obtain ⟨U, hU, hpU, hUN⟩ := mem_nhds_iff.1 hN
  rcases eq_mk_or_eq_pair p with ⟨a, ha, rfl⟩ | ⟨i, rfl⟩
  · obtain ⟨W, hW, haW, hWU, c, hc, hs⟩ := h a U (hU.mem_nhds hpU.1)
    refine ⟨lift P W, ⟨(isOpen_lift hW).mem_nhds ((mk_mem_lift ha).2 haW), mk c hc, ?_,
      fun q hq ↦ (joinedIn_val Subset.rfl hc hs hq.1 hq).symm⟩, (lift_mono hWU).trans hUN⟩
    exact (joinedIn_val Subset.rfl hc hs haW ((mk_mem_lift ha).2 haW)).target_mem
  · rw [pair_mem_lift] at hpU
    obtain ⟨V, hV, haV, hVU, c, hc, hs⟩ := h _ U (hU.mem_nhds hpU.1)
    obtain ⟨W, hW, haW, hWU, e, he, hs'⟩ := h _ U (hU.mem_nhds hpU.2)
    have hi : pair i ∈ lift P (V ∪ W) := pair_mem_lift.2 ⟨.inl haV, .inr haW⟩
    have h1 : JoinedIn (lift P (V ∪ W)) (pair i) (mk c hc) :=
      joinedIn_val subset_union_left hc hs haV hi
    have h2 : JoinedIn (lift P (V ∪ W)) (pair i) (mk e he) :=
      joinedIn subset_union_right he hs' haW hi (fun _ h ↦ (pair_mem_lift.1 h).2)
        fun h ↦ (h (.inr ⟨i, rfl⟩)).elim
    refine ⟨lift P (V ∪ W), ⟨(isOpen_lift (hV.union hW)).mem_nhds hi, pair i, hi, fun q hq ↦ ?_⟩,
      (lift_mono (union_subset hVU hWU)).trans hUN⟩
    rcases hq.1 with hqV | hqW
    · exact h1.trans (joinedIn_val subset_union_left hc hs hqV hq).symm
    · exact h2.trans (joinedIn_val subset_union_right he hs' hqW hq).symm

end Paths

end Glued

end PointPairs

end TopologyByExample
