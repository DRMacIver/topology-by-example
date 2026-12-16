/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Normed.Module.RCLike.Real
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Interval.Finset.Basic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.DenseEmbedding
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle02
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Spaces.Polish.Bundle05`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BernsteinPlane
section _Consolidated_001

/-!
# The exact plane construction of Bernstein's connected set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Cardinal Topology TopologicalSpace
namespace TopologyByExample.BernsteinPlane

/-- Nondegenerate closed connected subsets of the Euclidean plane. -/
abbrev ClosedConnected :=
  {C : Set (ℝ × ℝ) // IsClosed C ∧ IsPreconnected C ∧ C.Nontrivial}

/-- Every member of the enumerated family has cardinality continuum. -/
theorem cardinal_member (C : ClosedConnected) : #C.val = continuum := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨x, hx, y, hy, hxy⟩ := C.property.2.2
  let : PreconnectedSpace C.val := Subtype.preconnectedSpace C.property.2.1
  let f : C.val → ℝ := fun z ↦ dist z.val x
  have hf : Continuous f := continuous_subtypeVal.dist continuous_const
  have hd : 0 < dist y x := dist_pos.mpr hxy.symm
  have hx' : 0 ∈ range f := ⟨⟨x, hx⟩, dist_self x⟩
  have hy' : dist y x ∈ range f := ⟨⟨y, hy⟩, rfl⟩
  have hi := (isPreconnected_range hf).Icc_subset hx' hy'
  have hc : continuum ≤ #(range f) :=
    (mk_Icc_real hd).symm ▸ mk_le_mk_of_subset hi
  exact hc.trans mk_range_le

/-- Countable basis coding bounds the number of closed connected plane subsets. -/
theorem cardinal_family_le : #ClosedConnected ≤ continuum := by
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis (ℝ × ℝ)
  let : Countable B := hBc.to_subtype
  let code : ClosedConnected → Set B := fun C ↦ {b | (b : Set (ℝ × ℝ)) ⊆ C.valᶜ}
  have hi : Function.Injective code := by
    intro C D he
    apply Subtype.ext
    apply compl_injective
    apply hB.eq_of_forall_subset_iff C.property.1.isOpen_compl D.property.1.isOpen_compl
    intro U hU
    exact Set.ext_iff.mp he ⟨U, hU⟩
  calc
    #ClosedConnected ≤ #(Set B) := mk_le_of_injective hi
    _ = 2 ^ #B := mk_set
    _ ≤ 2 ^ aleph0 := power_le_power_left two_ne_zero mk_le_aleph0
    _ = continuum := two_power_aleph0

/-- A vertical line is a member of the enumerated family. -/
def vertical (r : ℝ) : ClosedConnected :=
  ⟨{p | p.1 = r}, isClosed_eq continuous_fst continuous_const, by
    have he : {p : ℝ × ℝ | p.1 = r} = range (fun t : ℝ ↦ (r, t)) := by
      ext p
      simp only [mem_ofPred_eq, mem_range]
      aesop
    rw [he]
    exact isPreconnected_range (continuous_const.prodMk continuous_id),
    ⟨(r, 0), rfl, (r, 1), rfl, by simp⟩⟩

/-- Distinct real numbers determine distinct vertical lines. -/
theorem vertical_injective : Function.Injective vertical := by
  intro r s he
  have h : (r, (0 : ℝ)) ∈ (vertical s).val := by rw [← he]; rfl
  exact h

/-- The closed connected nondegenerate plane subsets form a continuum-sized family. -/
theorem cardinal_family : #ClosedConnected = continuum := by
  apply le_antisymm cardinal_family_le
  simpa only [mk_real] using mk_le_of_injective vertical_injective

/-- A bijective continuum-length enumeration, with no repetitions. -/
def enumeration : BernsteinRecursion.Index ≃ ClosedConnected :=
  (Cardinal.eq.mp (BernsteinRecursion.cardinal_index.trans cardinal_family.symm)).some

/-- The source recursion with both fresh points chosen inside the meagre reservoir. -/
def pairs : BernsteinRecursion.Index → (ℝ × ℝ) × (ℝ × ℝ) :=
  BernsteinRecursion.pairs
    (fun a ↦ (enumeration a).val ∩ BernsteinMeagreReservoir.planeReservoir)
    (fun a ↦ BernsteinMeagreReservoir.cardinal_inter_continuum (enumeration a))

/-- The selected pairs satisfy the unrestricted source recursion's fresh-point conditions. -/
theorem pairs_source_spec (a : BernsteinRecursion.Index) :
    (pairs a).1 ∈ (enumeration a).val ∧ (pairs a).2 ∈ (enumeration a).val ∧
      (pairs a).1 ≠ (pairs a).2 ∧ ∀ b < a,
        (pairs a).1 ≠ (pairs b).1 ∧ (pairs a).1 ≠ (pairs b).2 ∧
        (pairs a).2 ≠ (pairs b).1 ∧ (pairs a).2 ≠ (pairs b).2 := by
  have h := BernsteinRecursion.pairs_spec _
    (fun a ↦ BernsteinMeagreReservoir.cardinal_inter_continuum (enumeration a)) a
  exact ⟨h.1.1, h.2.1.1, h.2.2⟩

/-- The first-coordinate range of the paired recursion. -/
def carrier : Set (ℝ × ℝ) := range (fun a ↦ (pairs a).1)

/-- Every nondegenerate closed connected plane set meets the chosen subset. -/
theorem meets (C : ClosedConnected) : (C.val ∩ carrier).Nonempty := by
  obtain ⟨a, rfl⟩ := enumeration.surjective C
  exact ⟨(pairs a).1, (BernsteinRecursion.pairs_spec
    (fun a ↦ (enumeration a).val ∩ BernsteinMeagreReservoir.planeReservoir)
    (fun a ↦ BernsteinMeagreReservoir.cardinal_inter_continuum (enumeration a)) a).1.1,
    mem_range_self a⟩

/-- Every nondegenerate closed connected plane set also meets the complement. -/
theorem meets_compl (C : ClosedConnected) : (C.val ∩ carrierᶜ).Nonempty := by
  obtain ⟨a, rfl⟩ := enumeration.surjective C
  refine ⟨(pairs a).2, (BernsteinRecursion.pairs_spec
    (fun a ↦ (enumeration a).val ∩ BernsteinMeagreReservoir.planeReservoir)
    (fun a ↦ BernsteinMeagreReservoir.cardinal_inter_continuum (enumeration a)) a).2.1.1, ?_⟩
  intro hx
  exact (BernsteinRecursion.disjoint_ranges _ _).le_bot ⟨hx, mem_range_self a⟩

/-- Meeting every nondegenerate closed connected plane set implies density. -/
theorem dense_of_meets {S : Set (ℝ × ℝ)}
    (hS : ∀ C : ClosedConnected, (C.val ∩ S).Nonempty) : Dense S := by
  refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
  obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hU x hx
  have hh : 0 < r / 2 := half_pos hr
  obtain ⟨y, hy⟩ := (NormedSpace.sphere_nonempty
    (x := x) (r := r / 2)).mpr hh.le
  have hxy : x ≠ y := by
    intro he
    subst y
    have hz : (0 : ℝ) = r / 2 := by simpa using hy
    linarith
  have hn : (Metric.closedBall x (r / 2)).Nontrivial :=
    ⟨x, Metric.mem_closedBall_self hh.le, y, Metric.sphere_subset_closedBall hy, hxy⟩
  obtain ⟨z, hz, hzs⟩ := hS ⟨Metric.closedBall x (r / 2),
    Metric.isClosed_closedBall, Metric.isPreconnected_closedBall, hn⟩
  exact ⟨z, hsub ((Metric.closedBall_subset_ball (half_lt_self hr)) hz), hzs⟩

/-- The chosen subset is dense in the plane. -/
theorem dense_carrier : Dense carrier := dense_of_meets meets

/-- The complement of the chosen subset is dense in the plane. -/
theorem dense_compl_carrier : Dense carrierᶜ := dense_of_meets meets_compl

/-- Compact subsets have empty interior in the chosen subspace. -/
theorem interior_compact_eq_empty {K : Set carrier} (hK : IsCompact K) :
    interior K = ∅ := by
  apply dense_carrier.isDenseInducing_val.interior_compact_eq_empty _ hK
  simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using dense_compl_carrier

/-- No point of the chosen subspace has a compact neighbourhood. -/
theorem not_compact_mem_nhds (x : carrier) {K : Set carrier} (hK : IsCompact K) :
    K ∉ nhds x := by
  intro hx
  have hi := mem_interior_iff_mem_nhds.mpr hx
  rw [interior_compact_eq_empty hK] at hi
  exact hi

/-- The chosen subspace is not weakly locally compact. -/
theorem not_weakly_locally_compact : ¬ WeaklyLocallyCompactSpace carrier := by
  intro h
  let := h
  obtain ⟨x, _, hx⟩ := meets (vertical 0)
  obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds (⟨x, hx⟩ : carrier)
  exact not_compact_mem_nhds _ hK hKx

/-- The chosen subset has cardinality continuum. -/
theorem cardinal_carrier : #carrier = continuum :=
  (mk_range_eq _ (BernsteinRecursion.first_injective _ _)).trans
    BernsteinRecursion.cardinal_index

/-- A closed connected subset contained in the chosen set has at most one point. -/
theorem subsingleton_of_isClosed_of_isPreconnected {K : Set (ℝ × ℝ)}
    (hK : IsClosed K) (hc : IsPreconnected K) (hs : K ⊆ carrier) :
    K.Subsingleton := by
  by_contra hn
  have hnt : K.Nontrivial := Set.not_subsingleton_iff.mp hn
  obtain ⟨x, hx, hxc⟩ := meets_compl ⟨K, hK, hc, hnt⟩
  exact hxc (hs hx)

/-- Every compact connected subset of the chosen set has at most one point. -/
theorem subsingleton_of_isCompact_of_isPreconnected {K : Set (ℝ × ℝ)}
    (hK : IsCompact K) (hc : IsPreconnected K) (hs : K ⊆ carrier) :
    K.Subsingleton :=
  subsingleton_of_isClosed_of_isPreconnected hK.isClosed hc hs

/-- Every path in the chosen subset is constant. -/
theorem totally_path_disconnected : TotallyPathDisconnectedSpace carrier := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  let f : unitInterval → ℝ × ℝ := fun t ↦ (p t).val
  have hf : Continuous f := continuous_subtypeVal.comp p.continuous
  have hs : range f ⊆ carrier := by
    rintro z ⟨t, rfl⟩
    exact (p t).property
  have h := subsingleton_of_isCompact_of_isPreconnected
    (isCompact_range hf) (isPreconnected_range hf) hs
  apply Subtype.ext
  simpa [f] using h (mem_range_self (f := f) 0) (mem_range_self (f := f) 1)

/-- A disconnection of a dense subset yields a disjoint closed separator. -/
theorem exists_closed_separator {X : Type*} [TopologicalSpace X] {S : Set X}
    (hS : Dense S) (hn : ¬ IsPreconnected S) :
    ∃ F : Set X, IsClosed F ∧ Disjoint F S ∧ ¬ IsPreconnected Fᶜ := by
  classical
  simp only [IsPreconnected, not_forall] at hn
  obtain ⟨U, V, hn⟩ := hn
  push Not at hn
  obtain ⟨hU, hV, hcover, hSU, hSV, hempty⟩ := hn
  have hd : Disjoint U V := by
    apply Set.disjoint_left.mpr
    intro x hxU hxV
    obtain ⟨z, hz, hzS⟩ := hS.inter_open_nonempty (U ∩ V) (hU.inter hV)
      ⟨x, hxU, hxV⟩
    exact Set.notMem_empty z (hempty ▸ ⟨hzS, hz⟩)
  refine ⟨(U ∪ V)ᶜ, (hU.union hV).isClosed_compl, ?_, ?_⟩
  · exact Set.disjoint_left.mpr fun x hxF hxS ↦ hxF (hcover hxS)
  · rw [compl_compl]
    intro hc
    obtain ⟨x, hxS, hxU⟩ := hSU
    obtain ⟨y, hyS, hyV⟩ := hSV
    obtain ⟨z, _, hzU, hzV⟩ := hc U V hU hV Subset.rfl
      ⟨x, Or.inl hxU, hxU⟩ ⟨y, Or.inr hyV, hyV⟩
    exact Set.disjoint_left.mp hd hzU hzV

/-- Closed sets disjoint from the chosen set are totally disconnected. -/
theorem isTotallyDisconnected_of_closed_disjoint {F : Set (ℝ × ℝ)}
    (hF : IsClosed F) (hd : Disjoint F carrier) : IsTotallyDisconnected F := by
  intro K hKF hK
  by_contra hn
  have hnt : (closure K).Nontrivial :=
    (Set.not_subsingleton_iff.mp hn).mono subset_closure
  obtain ⟨x, hx, hxc⟩ := meets ⟨closure K, isClosed_closure, hK.closure, hnt⟩
  exact Set.disjoint_left.mp hd ((closure_minimal hKF hF) hx) hxc

/-- A failure of connectedness would give a closed totally disconnected plane separator. -/
theorem closed_totally_disconnected_separator_of_not_preconnected
    (hn : ¬ IsPreconnected carrier) :
    ∃ F : Set (ℝ × ℝ), IsClosed F ∧ IsTotallyDisconnected F ∧
      ¬ IsPreconnected Fᶜ := by
  obtain ⟨F, hF, hd, hc⟩ := exists_closed_separator dense_carrier hn
  exact ⟨F, hF, isTotallyDisconnected_of_closed_disjoint hF hd, hc⟩

/-- A plane subset meeting every nondegenerate closed connected set is preconnected. -/
theorem isPreconnected_of_meets {S : Set (ℝ × ℝ)}
    (hS : ∀ C : ClosedConnected, (C.val ∩ S).Nonempty) : IsPreconnected S := by
  intro U V hU hV hcover hSU hSV
  by_contra hempty
  have hd : Disjoint U V := by
    apply Set.disjoint_left.mpr
    intro x hxU hxV
    obtain ⟨z, hz, hzS⟩ := (dense_of_meets hS).inter_open_nonempty (U ∩ V)
      (hU.inter hV) ⟨x, hxU, hxV⟩
    exact hempty ⟨z, hzS, hz⟩
  obtain ⟨a, _, ha⟩ := hSU
  obtain ⟨b, _, hb⟩ := hSV
  obtain ⟨K, hK, hc, hnt, hsub⟩ := PlaneRectangle.exists_compact_connected_outside
    hU hV ⟨a, ha⟩ ⟨b, hb⟩ hd
  obtain ⟨x, hxK, hxS⟩ := hS ⟨K, hK.isClosed, hc, hnt⟩
  exact hsub hxK (hcover hxS)

/-- The exact paired-choice Bernstein subset of the plane is preconnected. -/
theorem isPreconnected_carrier : IsPreconnected carrier := isPreconnected_of_meets meets

/-- The complement of the chosen carrier is preconnected. -/
theorem isPreconnected_compl_carrier : IsPreconnected carrierᶜ :=
  isPreconnected_of_meets meets_compl

/-- The exact paired-choice Bernstein subset of the plane is connected. -/
theorem isConnected_carrier : IsConnected carrier := by
  obtain ⟨x, _, hx⟩ := meets (vertical 0)
  exact ⟨⟨x, hx⟩, isPreconnected_carrier⟩

/-- Intersections of the chosen set with open convex plane sets are preconnected. -/
theorem isPreconnected_inter_open_convex {O : Set (ℝ × ℝ)}
    (hO : IsOpen O) (hcO : Convex ℝ O) : IsPreconnected (carrier ∩ O) := by
  intro U V hU hV hcover hSU hSV
  by_contra hempty
  have hd : Disjoint (U ∩ O) (V ∩ O) := by
    apply Set.disjoint_left.mpr
    intro x hxU hxV
    obtain ⟨z, hz, hzS⟩ := dense_carrier.inter_open_nonempty ((U ∩ V) ∩ O)
      ((hU.inter hV).inter hO) ⟨x, ⟨hxU.1, hxV.1⟩, hxU.2⟩
    exact hempty ⟨z, ⟨hzS, hz.2⟩, hz.1⟩
  obtain ⟨a, haS, haU⟩ := hSU
  obtain ⟨b, hbS, hbV⟩ := hSV
  obtain ⟨K, hK, hc, hnt, hsub, hKO⟩ := PlaneRectangle.exists_compact_connected_outside_within
    (hU.inter hO) (hV.inter hO) ⟨a, haU, haS.2⟩ ⟨b, hbV, hbS.2⟩ hd
    hO hcO inter_subset_right inter_subset_right
  obtain ⟨x, hxK, hxS⟩ := meets ⟨K, hK.isClosed, hc, hnt⟩
  have hxO := hKO hxK
  rcases hcover ⟨hxS, hxO⟩ with hxU | hxV
  · exact hsub hxK (Or.inl ⟨hxU, hxO⟩)
  · exact hsub hxK (Or.inr ⟨hxV, hxO⟩)

/-- Every metric ball in the chosen subspace is preconnected. -/
theorem isPreconnected_ball (x : carrier) (r : ℝ) :
    IsPreconnected (Metric.ball x r) := by
  apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
  have he : ((↑) : carrier → ℝ × ℝ) '' Metric.ball x r =
      carrier ∩ Metric.ball x.val r := by
    ext z
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.property, hy⟩
    · rintro ⟨hz, hball⟩
      exact ⟨⟨z, hz⟩, hball, rfl⟩
  rw [he]
  exact isPreconnected_inter_open_convex Metric.isOpen_ball (convex_ball _ _)

/-- The chosen Bernstein subspace is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace carrier := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hU
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp hU
  exact ⟨Metric.ball x r, Metric.ball_mem_nhds x hr, isPreconnected_ball x r, hsub⟩

end TopologyByExample.BernsteinPlane

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.EllentuckBaire
section _Consolidated_002

/-!
# Fusion in the Ellentuck topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.Ellentuck

/-- A nonempty basic neighborhood, with its stem and reservoir. -/
structure FusionState where
  /-- The finite set that every point of the neighborhood must contain. -/
  stem : Finset ℕ
  /-- The infinite upper bound for points in the neighborhood. -/
  reservoir : Ellentuck
  /-- The stem is contained in the reservoir. -/
  subset : (stem : Set ℕ) ⊆ val reservoir

/-- A dense open set admits a refinement with an enlarged stem. -/
theorem exists_fusion_step (q : FusionState) (n : ℕ) {U : Set Ellentuck}
    (ho : IsOpen U) (hd : Dense U) :
    ∃ r : FusionState, q.stem ⊆ r.stem ∧ val r.reservoir ⊆ val q.reservoir ∧
      basic r.stem (val r.reservoir) ⊆ U ∧ ∃ k ∈ r.stem, n < k := by
  classical
  obtain ⟨C, hCU, hC⟩ := hd.exists_mem_open (isOpen_basic q.stem (val q.reservoir))
    ⟨q.reservoir, q.subset, subset_rfl⟩
  obtain ⟨t, ht, htU⟩ := ho C hCU
  obtain ⟨k, hk, hnk⟩ := (infinite_val C).exists_gt n
  refine ⟨⟨insert k (q.stem ∪ t), C, ?_⟩, ?_, hC.2, ?_, k, by simp, hnk⟩
  · intro j hj
    simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_union] at hj
    rcases hj with rfl | hj | hj
    · exact hk
    · exact hC.1 hj
    · exact ht hj
  · intro j hj
    simp [hj]
  · intro B hB
    exact htU ⟨fun j hj ↦ hB.1 (by simp [hj]), hB.2⟩

/-- Every countable intersection of dense open sets meets every basic neighborhood. -/
theorem fusion_meets (q₀ : FusionState) (U : ℕ → Set Ellentuck)
    (ho : ∀ n, IsOpen (U n)) (hd : ∀ n, Dense (U n)) :
    ∃ B ∈ basic q₀.stem (val q₀.reservoir), ∀ n, B ∈ U n := by
  classical
  choose step hstep using fun n q ↦ exists_fusion_step q n (ho n) (hd n)
  let q : ℕ → FusionState := fun n ↦ Nat.rec q₀ (fun n r ↦ step n r) n
  have hq (n : ℕ) : q (n + 1) = step n (q n) := rfl
  have hs (n : ℕ) : (q n).stem ⊆ (q (n + 1)).stem := by
    rw [hq]; exact (hstep n (q n)).1
  have hr (n : ℕ) : val (q (n + 1)).reservoir ⊆ val (q n).reservoir := by
    rw [hq]; exact (hstep n (q n)).2.1
  have hsm : Monotone (fun n ↦ (q n).stem) := monotone_nat_of_le_succ hs
  have hrm : Antitone (fun n ↦ val (q n).reservoir) := antitone_nat_of_succ_le hr
  let A : Set ℕ := ⋃ n, ((q n).stem : Set ℕ)
  have hAi : A.Infinite := by
    apply Set.infinite_of_forall_exists_gt
    intro n
    obtain ⟨k, hk, hnk⟩ := (hstep n (q n)).2.2.2
    exact ⟨k, mem_iUnion.mpr ⟨n + 1, by simpa only [hq, Finset.mem_coe] using hk⟩, hnk⟩
  let B : Ellentuck := ⟨A, hAi⟩
  have hBs (n : ℕ) : ((q n).stem : Set ℕ) ⊆ val B := fun k hk ↦
    mem_iUnion.mpr ⟨n, hk⟩
  have hBr (n : ℕ) : val B ⊆ val (q n).reservoir := by
    intro k hk
    obtain ⟨m, hm⟩ := mem_iUnion.mp hk
    rcases le_total m n with hmn | hnm
    · exact (q n).subset (hsm hmn hm)
    · exact hrm hnm ((q m).subset hm)
  refine ⟨B, ⟨hBs 0, hBr 0⟩, fun n ↦ ?_⟩
  apply (hstep n (q n)).2.2.1
  rw [← hq]
  exact ⟨hBs (n + 1), hBr (n + 1)⟩

/-- The Ellentuck topology is a Baire space. -/
instance instBaireSpace : BaireSpace Ellentuck where
  baire_property U ho hd := by
    apply dense_iff_inter_open.mpr
    intro V hVo ⟨C, hCV⟩
    obtain ⟨s, hs, hsV⟩ := hVo C hCV
    obtain ⟨B, hB, hBU⟩ := fusion_meets ⟨s, C, hs⟩ U ho hd
    exact ⟨B, hsV hB, mem_iInter.mpr hBU⟩

end TopologyByExample.Ellentuck

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.ReverseNatExtensionBernstein
section _Consolidated_003

/-!
# The reverse-natural extension of Bernstein's connected set

Applying `ReverseNatExtension` to `BernsteinPlane.carrier` yields a ZFC example of a T₀, non-T₁,
completely normal, ultraconnected (hence strongly connected and path connected), locally connected
space that is not arc connected, not locally path connected, not biconnected, not scattered, and
not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The reverse-natural extension of Bernstein's connected set. -/
abbrev ReverseNatExtensionBernstein : Type := ReverseNatExtension BernsteinPlane.carrier

namespace ReverseNatExtensionBernstein

/-- `ReverseNatExtensionBernstein` is nonempty. -/
theorem nonempty : Nonempty ReverseNatExtensionBernstein := inferInstance

/-- `ReverseNatExtensionBernstein` is nontrivial. -/
theorem nontrivial : Nontrivial ReverseNatExtensionBernstein := inferInstance

/-- `ReverseNatExtensionBernstein` is T₀. -/
theorem t0Space : T0Space ReverseNatExtensionBernstein := inferInstance

/-- `ReverseNatExtensionBernstein` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace ReverseNatExtensionBernstein := inferInstance

/-- `ReverseNatExtensionBernstein` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace ReverseNatExtensionBernstein := inferInstance

/-- `ReverseNatExtensionBernstein` is not arc connected. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace
    ReverseNatExtensionBernstein := by
  let _ : TotallyPathDisconnectedSpace BernsteinPlane.carrier :=
    BernsteinPlane.totally_path_disconnected
  exact ReverseNatExtension.not_injectivelyPathConnectedSpace

/-- `ReverseNatExtensionBernstein` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace ReverseNatExtensionBernstein := by
  let _ : LocallyConnectedSpace BernsteinPlane.carrier := BernsteinPlane.locallyConnectedSpace
  exact ReverseNatExtension.locallyConnectedSpace_iff.2 inferInstance

/-- `ReverseNatExtensionBernstein` is not locally path connected. -/
theorem not_locallyPathConnectedSpace :
    ¬LocallyPathConnectedSpace ReverseNatExtensionBernstein := by
  intro h
  let _ : LocallyPathConnectedSpace BernsteinPlane.carrier :=
    ReverseNatExtension.locallyPathConnectedSpace_iff.1 h
  let _ : TotallyPathDisconnectedSpace BernsteinPlane.carrier :=
    BernsteinPlane.totally_path_disconnected
  let _ : DiscreteTopology BernsteinPlane.carrier :=
    TotallyPathDisconnectedSpace.discreteTopology
  let _ : PreconnectedSpace BernsteinPlane.carrier :=
    Subtype.preconnectedSpace BernsteinPlane.isPreconnected_carrier
  have hsub : Subsingleton BernsteinPlane.carrier :=
    subsingleton_of_discreteTopology_of_preconnectedSpace
  obtain ⟨x, hx0, hx⟩ := BernsteinPlane.meets (BernsteinPlane.vertical 0)
  obtain ⟨y, hy1, hy⟩ := BernsteinPlane.meets (BernsteinPlane.vertical 1)
  have heq : (⟨x, hx⟩ : BernsteinPlane.carrier) = ⟨y, hy⟩ := hsub.elim _ _
  have hfst : x.1 = y.1 := congrArg (fun p : BernsteinPlane.carrier ↦ p.val.1) heq
  change x.1 = 0 at hx0
  change y.1 = 1 at hy1
  linarith

/-- `ReverseNatExtensionBernstein` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace ReverseNatExtensionBernstein :=
  ReverseNatExtension.not_biconnectedSpace

/-- `ReverseNatExtensionBernstein` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace ReverseNatExtensionBernstein := by
  intro h
  let _ : ScatteredSpace BernsteinPlane.carrier := ReverseNatExtension.scatteredSpace_iff.1 h
  let _ : TotallyDisconnectedSpace BernsteinPlane.carrier := inferInstance
  let _ : PreconnectedSpace BernsteinPlane.carrier :=
    Subtype.preconnectedSpace BernsteinPlane.isPreconnected_carrier
  have hsub : Subsingleton BernsteinPlane.carrier :=
    subsingleton_of_preconnected_totallyDisconnected
  obtain ⟨x, hx0, hx⟩ := BernsteinPlane.meets (BernsteinPlane.vertical 0)
  obtain ⟨y, hy1, hy⟩ := BernsteinPlane.meets (BernsteinPlane.vertical 1)
  have heq : (⟨x, hx⟩ : BernsteinPlane.carrier) = ⟨y, hy⟩ := hsub.elim _ _
  have hfst : x.1 = y.1 := congrArg (fun p : BernsteinPlane.carrier ↦ p.val.1) heq
  change x.1 = 0 at hx0
  change y.1 = 1 at hy1
  linarith

/-- `ReverseNatExtensionBernstein` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace ReverseNatExtensionBernstein :=
  ReverseNatExtension.not_countablyMetacompactSpace

end ReverseNatExtensionBernstein

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.SigmaProductCantorCube
section _Consolidated_004

/-!
# The σ-product of a Cantor cube

For a type `ι`, the σ-product `σ(2^ι)` is the subspace of the Cantor cube `ι → Bool` consisting
of the points with only finitely many coordinates equal to `true`. This file proves:

* `SigmaProductCantorCube.dense`: the σ-product is dense in the Cantor cube;
* `SigmaProductCantorCube.ccc`: hence it has the countable chain condition, since the Cantor cube
  does;
* `SigmaProductCantorCube.instFrechetUrysohnSpace`: it is a Fréchet–Urysohn space. If `x` lies
  in the closure of `A`, choose recursively points `aₙ ∈ A` agreeing with `x` on the support of
  `x` and on the supports of `a₀, …, aₙ₋₁`; every coordinate is then eventually equal to the
  corresponding coordinate of `x`, so `aₙ → x`;
* `SigmaProductCantorCube.cardinal_le` and
  `SigmaProductCantorCube.cardinal_le_of_isTopologicalBasis`: both its cardinality and the
  cardinality of any of its bases are at least `#ι`.

For `ι = Set ℝ` it is therefore a Hausdorff, ccc, Fréchet–Urysohn space whose cardinality and
weight both exceed the continuum.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

open Set Filter Topology Cardinal TopologicalSpace

universe u

/-- The σ-product of the Cantor cube `ι → Bool`: the points with finitely many `true`
coordinates. -/
def SigmaProduct (ι : Type u) : Set (ι → Bool) := {x | {i | x i = true}.Finite}

variable {ι : Type u}

/-- The σ-product is dense in the Cantor cube. -/
theorem dense : Dense (SigmaProduct ι) := by
  classical
  intro y
  let g : Finset ι → ι → Bool := fun F i ↦ if i ∈ F then y i else false
  have hg : ∀ F, g F ∈ SigmaProduct ι := fun F ↦ F.finite_toSet.subset fun i hi ↦ by
    by_contra h
    have h' : i ∉ F := h
    simp [g, h'] at hi
  have ht : Tendsto g atTop (𝓝 y) := by
    rw [tendsto_pi_nhds]
    intro i
    refine tendsto_nhds_of_eventually_eq ?_
    filter_upwards [eventually_ge_atTop {i}] with F hF
    simp [g, Finset.singleton_subset_iff.1 hF]
  exact mem_closure_of_tendsto ht (Eventually.of_forall hg)

/-- The Cantor cube is dyadic. -/
instance instDyadicSpace : DyadicSpace (ι → Bool) :=
  ⟨⟨inferInstance, inferInstance, Or.inr ⟨ι, id, continuous_id, Function.surjective_id⟩⟩⟩

/-- The σ-product of a Cantor cube has the countable chain condition. -/
theorem ccc : ∀ S : Set (Set (SigmaProduct ι)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S hS hd
  have hU : ∀ s ∈ S, ∃ U : Set (ι → Bool), IsOpen U ∧ Subtype.val ⁻¹' U = s :=
    fun s hs ↦ isOpen_induced_iff.1 (hS s hs).1
  choose! U hUo hUs using hU
  have hinj : InjOn U S := fun s hs t ht h ↦ by rw [← hUs s hs, ← hUs t ht, h]
  refine (mapsTo_image U S).countable_of_injOn hinj (CompactHausdorff.dyadic_ccc _ ?_ ?_)
  · rintro _ ⟨s, hs, rfl⟩
    refine ⟨hUo s hs, ?_⟩
    obtain ⟨x, hx⟩ := (hS s hs).2
    rw [← hUs s hs] at hx
    exact ⟨x.val, hx⟩
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
    have hst : s ≠ t := fun h ↦ hne (h ▸ rfl)
    have hdst := hd hs ht hst
    refine Set.disjoint_left.2 fun z hzs hzt ↦ ?_
    obtain ⟨w, ⟨hws, hwt⟩, hwS⟩ :=
      dense.inter_open_nonempty _ ((hUo s hs).inter (hUo t ht)) ⟨z, hzs, hzt⟩
    have h1 : (⟨w, hwS⟩ : SigmaProduct ι) ∈ s := by rw [← hUs s hs]; exact hws
    have h2 : (⟨w, hwS⟩ : SigmaProduct ι) ∈ t := by rw [← hUs t ht]; exact hwt
    exact Set.disjoint_left.1 hdst h1 h2

/-- The support of a point of the σ-product, as a finite set. -/
noncomputable def supp (x : SigmaProduct ι) : Finset ι := x.property.toFinset

/-- Membership in the support. -/
theorem mem_supp {x : SigmaProduct ι} {i : ι} : i ∈ supp x ↔ x.val i = true :=
  Set.Finite.mem_toFinset _

/-- A point in the closure of `A` can be matched by a point of `A` on any finite set of
coordinates. -/
theorem exists_agree {A : Set (SigmaProduct ι)} {x : SigmaProduct ι} (hx : x ∈ closure A)
    (F : Finset ι) : ∃ a ∈ A, ∀ i ∈ F, a.val i = x.val i := by
  have heq : {z : SigmaProduct ι | ∀ i ∈ F, z.val i = x.val i} =
      ⋂ i ∈ F, (fun z : SigmaProduct ι ↦ z.val i) ⁻¹' {x.val i} := by
    ext z
    simp
  have ho : IsOpen {z : SigmaProduct ι | ∀ i ∈ F, z.val i = x.val i} := by
    rw [heq]
    exact isOpen_biInter_finset fun i _ ↦
      (isOpen_discrete _).preimage ((continuous_apply i).comp continuous_subtypeVal)
  obtain ⟨a, ha, haA⟩ := mem_closure_iff.1 hx _ ho fun _ _ ↦ rfl
  exact ⟨a, haA, ha⟩

/-- The σ-product of a Cantor cube is a Fréchet–Urysohn space. -/
instance instFrechetUrysohnSpace : FrechetUrysohnSpace (SigmaProduct ι) := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  choose a haA hax using exists_agree hx
  let g : ℕ → Finset ι := fun n ↦
    Nat.rec (motive := fun _ ↦ Finset ι) (supp x) (fun _ F ↦ F ∪ supp (a F)) n
  have hg0 : g 0 = supp x := rfl
  have hgs : ∀ n, g (n + 1) = g n ∪ supp (a (g n)) := fun _ ↦ rfl
  have hmono : Monotone g :=
    monotone_nat_of_le_succ fun n ↦ by rw [hgs]; exact Finset.subset_union_left
  refine ⟨fun n ↦ a (g n), fun n ↦ haA _, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro i
  refine tendsto_nhds_of_eventually_eq ?_
  by_cases hi : ∃ m, i ∈ g m
  · obtain ⟨m, hm⟩ := hi
    filter_upwards [eventually_ge_atTop m] with n hn
    exact hax _ i (hmono hn hm)
  · push Not at hi
    refine Eventually.of_forall fun n ↦ ?_
    have hx0 : x.val i = false := by
      have h0 := hi 0
      rw [hg0, mem_supp] at h0
      simpa using h0
    have hn : (a (g n)).val i = false := by
      have h1 := hi (n + 1)
      rw [hgs, Finset.mem_union, not_or, mem_supp] at h1
      simpa using h1.2
    rw [hn, hx0]

/-- The point of the σ-product whose only `true` coordinate is `i`. -/
def single [DecidableEq ι] (i : ι) : SigmaProduct ι :=
  ⟨fun j ↦ decide (j = i), (finite_singleton i).subset fun j hj ↦ by simpa using hj⟩

/-- The coordinates of `single i`. -/
theorem single_apply [DecidableEq ι] (i j : ι) : (single i).val j = decide (j = i) := rfl

/-- Distinct indices give distinct points. -/
theorem single_injective [DecidableEq ι] : Function.Injective (single : ι → SigmaProduct ι) := by
  intro i j h
  have : (single j).val i = true := by rw [← h, single_apply]; simp
  simpa [single_apply] using this

/-- The σ-product of `ι → Bool` has at least `#ι` points. -/
theorem cardinal_le : #ι ≤ #(SigmaProduct ι) := by
  classical
  exact mk_le_of_injective single_injective

/-- Every basis of the σ-product of `ι → Bool` has at least `#ι` members. -/
theorem cardinal_le_of_isTopologicalBasis {B : Set (Set (SigmaProduct ι))}
    (hB : IsTopologicalBasis B) : #ι ≤ #B := by
  classical
  have hW : ∀ i : ι, IsOpen {z : SigmaProduct ι | z.val i = true} := fun i ↦
    show IsOpen ((fun z : SigmaProduct ι ↦ z.val i) ⁻¹' {true}) from
      (isOpen_discrete {true}).preimage ((continuous_apply i).comp continuous_subtypeVal)
  have hex : ∀ i : ι, ∃ v ∈ B, single i ∈ v ∧ v ⊆ {z : SigmaProduct ι | z.val i = true} :=
    fun i ↦ hB.exists_subset_of_mem_open (by simp [single_apply]) (hW i)
  choose b hbB hib hbW using hex
  refine mk_le_of_injective (f := fun i ↦ (⟨b i, hbB i⟩ : B)) fun i j h ↦ ?_
  have hbij : b i = b j := congrArg Subtype.val h
  have : single j ∈ b i := hbij ▸ hib j
  have h3 : (single j).val i = true := hbW i this
  rw [single_apply] at h3
  exact of_decide_eq_true h3

/-- The σ-product of `Set ℝ → Bool` has more than continuum many points. -/
theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum (SigmaProduct (Set ℝ)) :=
  fun h ↦ by
    have h1 : #(Set ℝ) ≤ 𝔠 := cardinal_le.trans h
    rw [mk_set, mk_real] at h1
    exact (cantor 𝔠).not_ge h1

/-- The σ-product of `Set ℝ → Bool` has weight greater than the continuum. -/
theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum (SigmaProduct (Set ℝ)) := by
  rintro ⟨B, hB, hcard⟩
  have h1 : #(Set ℝ) ≤ 𝔠 := (cardinal_le_of_isTopologicalBasis hB).trans hcard
  rw [mk_set, mk_real] at h1
  exact (cantor 𝔠).not_ge h1

end TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

end

end _Consolidated_004
