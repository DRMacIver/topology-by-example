/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.CompleteLatticeIntervals
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Order.Lattice
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.GatedMarkers
public import TopologyByExample.Spaces.GatedStage
public import TopologyByExample.Theorems.ArcLikeStages
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.LeafBundle033
public import TopologyByExample.Theorems.SparseTwin017
public import TopologyByExample.Theorems.TinyBundle006
public import TopologyByExample.Theorems.TinyBundle012
public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Theorems.TinyBundle047

/-!
# Large-index gated interval constraints and successor stages

Generalises the gated interval-constraint machinery of `GatedData`–`GatedSuccessor` from
real-indexed coordinates `ℝ` to coordinates indexed by `BigIdx := Set ℝ` (cardinality `2^𝔠`).

To avoid coding sequences in an uncountable auxiliary cube, we index auxiliary coordinates by
`Aux := (ℕ → BigIdx) × ℕ` (cardinality `2^𝔠`) and test coordinates by `J := (ℕ → BigIdx) × ℝ`
(cardinality `2^𝔠`). For each fixed countable projection `r : ℕ → BigIdx`, the tests `(r, c)` share
the countable auxiliary slice `{r} × ℕ ≅ ℕ`, where `Gated.makeGates` applies independently.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.GatedBig

/-- Large coordinate index set of cardinality `2^𝔠`. -/
abbrev BigIdx : Type := Set ℝ

/-- A single large block `[0, 1]^(2^𝔠)`. -/
abbrev BigBlock : Type := BigIdx → I

/-- Auxiliary index set `P × ℕ` for large-index gated tests. -/
abbrev BigAux : Type := (ℕ → BigIdx) × ℕ

/-- Test index set `P × ℝ` for large-index gated tests. -/
abbrev BigJ : Type := (ℕ → BigIdx) × ℝ

private abbrev Cube : Type := ℕ → I

/-! ### 1. Gates and Tests with arbitrary auxiliary index `Aux` -/

/-- A family of gates reading auxiliary coordinates indexed by `Aux`. -/
structure GatesAux (Aux J : Type) where
  /-- Multiplier for each constraint. -/
  g : J → ℕ → C((Aux → I), I)
  /-- Move to an open region suppressing a tail while protecting finitely many coordinates. -/
  escape : ∀ (F : Finset J) (K : Finset Aux),
    ∃ (move : C((Aux → I), Aux → I)) (O : Set (Aux → I)) (N : ℕ),
      IsOpen O ∧ (∀ s, move s ∈ O) ∧ (∀ s, ∀ i ∈ K, move s i = s i) ∧
      (∀ s ∈ O, ∀ j ∈ F, ∀ n ≥ N, g j n s = 0) ∧
      (∀ s t, (∀ i, t i ∈ uIcc (s i) (move s i)) →
        ∀ j ∈ F, ∀ n, g j n t ≤ g j n s)

/-- Continuous lower and upper restrictions on each new coordinate. -/
structure TestsAux (X Aux J : Type) [TopologicalSpace X] where
  /-- Gate multipliers. -/
  G : GatesAux Aux J
  /-- Lower bound before multiplication by a gate. -/
  lo : J → ℕ → C(X, I)
  /-- Lower bound on the complementary coordinate before multiplication. -/
  hi : J → ℕ → C(X, I)
  /-- Bounds at distinct terms must also be compatible. -/
  compat : ∀ j n m x, (lo j n x : ℝ) + (hi j m x : ℝ) ≤ 1

namespace TestsAux

variable {X Aux J : Type} [TopologicalSpace X] (T : TestsAux X Aux J)

local notation "B" => X × (Aux → I)

/-- All simultaneous constraints on one coordinate. -/
def allowed (x : X) (s : Aux → I) (j : J) (z : I) : Prop :=
  ∀ n, (T.lo j n x : ℝ) * (T.G.g j n s : ℝ) ≤ z ∧
    (T.hi j n x : ℝ) * (T.G.g j n s : ℝ) ≤ 1 - (z : ℝ)

/-- The space obtained by enforcing all tests. -/
abbrev space : Type := ↥{p : B × (J → I) | ∀ j, T.allowed p.1.1 p.1.2 j (p.2 j)}

/-- Complete lower bound for coordinate `j`. -/
def lower (b : B) (j : J) : I := ⨆ n, T.lo j n b.1 * T.G.g j n b.2

/-- Complete upper bound for coordinate `j`. -/
def upper (b : B) (j : J) : I := ⨅ n, σ (T.hi j n b.1 * T.G.g j n b.2)

theorem lower_le (b : B) (j : J) : T.lower b j ≤ T.upper b j := by
  apply iSup_le
  intro n
  apply le_iInf
  intro m
  refine unitInterval.mul_le_left.trans ((show T.lo j n b.1 ≤ σ (T.hi j m b.1) from ?_).trans
    (unitInterval.strictAnti_symm.antitone unitInterval.mul_le_left))
  exact le_sub_iff_add_le.mpr (T.compat j n m b.1)

theorem allowed_iff (b : B) (j : J) (z : I) :
    T.allowed b.1 b.2 j z ↔ z ∈ Icc (T.lower b j) (T.upper b j) := by
  simp only [mem_Icc, lower, upper, iSup_le_iff, le_iInf_iff, ← forall_and]
  apply forall_congr'
  intro n
  rw [unitInterval.le_symm_comm (i := z)]
  rfl

/-- Clamp a free parameter to its allowed interval. -/
def clamp (b : B) (j : J) (t : I) : I := max (T.lower b j) (min (T.upper b j) t)

theorem allowed_clamp (b : B) (j : J) (t : I) : T.allowed b.1 b.2 j (T.clamp b j t) :=
  (T.allowed_iff b j _).mpr ⟨le_max_left _ _, max_le (T.lower_le _ _) (min_le_left _ _)⟩

/-- Projection retaining all auxiliary coordinates. -/
def proj : C(T.space, B) := ⟨fun p ↦ p.val.1, continuous_subtypeVal.fst⟩

theorem onto : Function.Surjective T.proj :=
  fun b ↦ ⟨⟨(b, fun j ↦ T.clamp b j 0), fun j ↦ T.allowed_clamp b j 0⟩, rfl⟩

instance instCompactSpace [CompactSpace X] : CompactSpace T.space := by
  apply isCompact_iff_compactSpace.mp
  apply IsClosed.isCompact
  simp only [allowed, ofPred_forall, ofPred_and]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun n ↦
    (isClosed_le (by fun_prop) (by fun_prop)).inter (isClosed_le (by fun_prop) (by fun_prop))

/-- A closed box restricting the added coordinates. -/
def box (l h : J → I) : Set T.space := {p | ∀ j, p.val.2 j ∈ Icc (l j) (h j)}

private theorem box_closed (l h : J → I) : IsClosed (T.box l h) := by
  simp only [box, ofPred_forall]
  exact isClosed_iInter fun j ↦ isClosed_Icc.preimage
    ((continuous_apply j).comp continuous_subtypeVal.snd)

/-- Feasibility of a box over a base point. -/
def feasible (l h : J → I) (b : B) : Prop :=
  ∀ j, ∃ z ∈ Icc (l j) (h j), T.allowed b.1 b.2 j z

private theorem box_fibers (l h : J → I) :
    HasConnectedFibers (fun p : T.box l h ↦ T.proj p.val) := by
  intro b
  let W (j : J) := Icc (max (l j) (T.lower b j)) (min (h j) (T.upper b j))
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val '' (Subtype.val '' ((fun p : T.box l h ↦ T.proj p.val) ⁻¹' {b})) =
      {b} ×ˢ pi univ W := by
    ext p
    constructor
    · rintro ⟨q, ⟨⟨⟨⟨x, z⟩, hz⟩, hq⟩, hx, rfl⟩, rfl⟩
      change x = b at hx
      subst x
      refine ⟨rfl, fun j _ ↦ ?_⟩
      have ha := (T.allowed_iff b j _).mp (hz j)
      exact ⟨max_le (hq j).1 ha.1, le_min (hq j).2 ha.2⟩
    · obtain ⟨x, z⟩ := p
      rintro ⟨(rfl : x = b), hz⟩
      have aux (j : J) := hz j trivial
      simp only [W, mem_Icc, max_le_iff, le_min_iff] at aux
      have ha : ∀ j, T.allowed x.1 x.2 j (z j) := fun j ↦
        (T.allowed_iff x j _).mpr ⟨(aux j).1.2, (aux j).2.2⟩
      exact ⟨⟨(x, z), ha⟩, ⟨⟨⟨(x, z), ha⟩, fun j ↦ ⟨(aux j).1.1, (aux j).2.1⟩⟩, rfl, rfl⟩, rfl⟩
  rw [he]
  exact isPreconnected_singleton.prod (isPreconnected_univ_pi fun j ↦ isPreconnected_Icc)

theorem connected_box [CompactSpace X] [T2Space X] (l h : J → I)
    {S : Set B} (hc : IsPreconnected S) (hf : ∀ b ∈ S, T.feasible l h b) :
    IsPreconnected (T.box l h ∩ T.proj ⁻¹' S) := by
  let f : T.box l h → B := fun p ↦ T.proj p.val
  have hcf : Continuous f := T.proj.continuous.comp continuous_subtypeVal
  have : CompactSpace (T.box l h) := isCompact_iff_compactSpace.mp (T.box_closed l h).isCompact
  have hs : S ⊆ range f := by
    intro b hb
    choose z hz ha using hf b hb
    exact ⟨⟨⟨(b, z), ha⟩, hz⟩, rfl⟩
  have hp := isPreconnected_preimage_of_connectedFibers hcf.isClosedMap
    (T.box_fibers l h) hc hs
  have he : Subtype.val '' (f ⁻¹' S) = T.box l h ∩ T.proj ⁻¹' S := by
    ext q
    exact ⟨by rintro ⟨p, hp, rfl⟩; exact ⟨p.property, hp⟩, fun hq ↦ ⟨⟨q, hq.1⟩, hq.2, rfl⟩⟩
  rw [← he]
  exact hp.image _ continuous_subtypeVal.continuousOn

theorem connected_preimage [CompactSpace X] [T2Space X] {S : Set B} (hc : IsPreconnected S) :
    IsPreconnected (T.proj ⁻¹' S) := by
  have he : T.box (fun _ ↦ 0) (fun _ ↦ 1) = univ :=
    eq_univ_of_forall fun p j ↦ (p.val.2 j).property
  have h := T.connected_box (fun _ ↦ 0) (fun _ ↦ 1) hc (fun b _ j ↦
    ⟨T.clamp b j 0, (T.clamp b j 0).property, T.allowed_clamp b j 0⟩)
  rwa [he, univ_inter] at h

instance instConnectedSpace [CompactSpace X] [T2Space X] [ConnectedSpace X] :
    ConnectedSpace T.space := by
  obtain ⟨x⟩ := (inferInstance : Nonempty B)
  obtain ⟨p, -⟩ := T.onto x
  have : PreconnectedSpace T.space := ⟨by simpa using T.connected_preimage isPreconnected_univ⟩
  exact { toNonempty := ⟨p⟩ }

/-- Projection forgetting all newly added coordinates. -/
def prev : C(T.space, X) := ⟨fun p ↦ p.val.1.1, T.proj.continuous.fst⟩

theorem prev_onto : Function.Surjective T.prev := by
  intro x
  obtain ⟨p, hp⟩ := T.onto (x, fun _ ↦ 0)
  exact ⟨p, congrArg Prod.fst hp⟩

theorem prev_mono [CompactSpace X] [T2Space X] : HasConnectedFibers T.prev := by
  intro x
  have he : T.prev ⁻¹' {x} = T.proj ⁻¹' ({x} ×ˢ univ) := by
    ext p
    exact ⟨fun hp ↦ ⟨hp, trivial⟩, fun hp ↦ hp.1⟩
  rw [he]
  exact T.connected_preimage (isPreconnected_singleton.prod isPreconnected_univ)

/-- Initial lower bound from the first `N` terms. -/
def low (N : ℕ) (b : B) (j : J) : I :=
  (Finset.range N).sup fun n ↦ T.lo j n b.1 * T.G.g j n b.2

/-- Initial upper bound from the first `N` terms. -/
def high (N : ℕ) (b : B) (j : J) : I :=
  (Finset.range N).inf fun n ↦ σ (T.hi j n b.1 * T.G.g j n b.2)

/-- Clamp to the interval defined by the first `N` constraints. -/
def trim (N : ℕ) (b : B) (j : J) (z : I) : I := max (T.low N b j) (min (T.high N b j) z)

theorem cont_trim (N : ℕ) (j : J) :
    Continuous (fun p : B × I ↦ T.trim N p.1 j p.2) := by
  have hl : Continuous (fun b : B ↦ T.low N b j) :=
    Continuous.finset_sup_apply (f := fun n (b : B) ↦ T.lo j n b.1 * T.G.g j n b.2)
      (fun _ _ ↦ by fun_prop)
  have hh : Continuous (fun b : B ↦ T.high N b j) :=
    Continuous.finset_inf_apply (f := fun n (b : B) ↦ σ (T.hi j n b.1 * T.G.g j n b.2))
      (fun _ _ ↦ unitInterval.continuous_symm.comp (by fun_prop))
  exact (hl.comp continuous_fst).max ((hh.comp continuous_fst).min continuous_snd)

private theorem inside (N : ℕ) (b : B) (j : J) :
    T.low N b j ≤ T.lower b j ∧ T.upper b j ≤ T.high N b j :=
  ⟨Finset.sup_le fun n _ ↦ le_iSup (fun i ↦ T.lo j i b.1 * T.G.g j i b.2) n,
    Finset.le_inf fun n _ ↦ iInf_le (fun i ↦ σ (T.hi j i b.1 * T.G.g j i b.2)) n⟩

theorem trim_eq (N : ℕ) (b : B) (j : J) (z : I) (h : T.allowed b.1 b.2 j z) :
    T.trim N b j z = z := by
  obtain ⟨hl, hh⟩ := (T.allowed_iff b j z).mp h
  obtain ⟨hl', hh'⟩ := T.inside N b j
  rw [trim, min_eq_right (hh.trans hh'), max_eq_right (hl'.trans hl)]

theorem clamp_eq_trim (N : ℕ) (b : B) (j : J) (z : I) (h : ∀ n ≥ N, T.G.g j n b.2 = 0) :
    T.clamp b j z = T.trim N b j z := by
  obtain ⟨hl, hh⟩ := T.inside N b j
  have hl' : T.lower b j ≤ T.low N b j := by
    refine iSup_le fun n ↦ ?_
    by_cases hn : n < N
    · exact Finset.le_sup (f := fun i ↦ T.lo j i b.1 * T.G.g j i b.2) (Finset.mem_range.mpr hn)
    · rw [h n (le_of_not_gt hn), mul_zero]
      exact bot_le
  have hh' : T.high N b j ≤ T.upper b j := by
    refine le_iInf fun n ↦ ?_
    by_cases hn : n < N
    · exact Finset.inf_le (f := fun i ↦ σ (T.hi j i b.1 * T.G.g j i b.2))
        (Finset.mem_range.mpr hn)
    · rw [h n (le_of_not_gt hn), mul_zero, unitInterval.symm_zero]
      exact le_top
  rw [clamp, le_antisymm hl' hl, le_antisymm hh hh', trim]

theorem weaken {x : X} {s t : Aux → I} {j : J} {z : I}
    (h : T.allowed x s j z) (ht : ∀ n, T.G.g j n t ≤ T.G.g j n s) : T.allowed x t j z :=
  fun n ↦ ⟨(mul_le_mul_of_nonneg_left (Subtype.coe_le_coe.mpr (ht n))
    (T.lo j n x).property.1).trans (h n).1,
    (mul_le_mul_of_nonneg_left (Subtype.coe_le_coe.mpr (ht n))
      (T.hi j n x).property.1).trans (h n).2⟩

/-- A neighbourhood described by an open cylinder and a closed box. -/
structure Window (p : T.space) (U : Set T.space) where
  /-- Restricted test coordinates. -/
  F : Finset J
  /-- Protected auxiliary coordinates. -/
  K : Finset Aux
  /-- Lower endpoints. -/
  l : J → I
  /-- Upper endpoints. -/
  h : J → I
  /-- Every interval contains a neighbourhood of the corresponding coordinate. -/
  nh : ∀ j, Icc (l j) (h j) ∈ 𝓝 (p.val.2 j)
  /-- Coordinates outside the finite list are unrestricted. -/
  free : ∀ j, j ∉ F → ∀ z, z ∈ Icc (l j) (h j)
  /-- Cylinder in the base and auxiliary coordinates. -/
  V : Set B
  /-- The cylinder is open. -/
  op : IsOpen V
  /-- The cylinder contains the projected point. -/
  mem : T.proj p ∈ V
  /-- Varying unprotected coordinates preserves membership in the cylinder. -/
  stay : ∀ b ∈ V, ∀ t : Aux → I, (∀ i ∈ K, t i = b.2 i) → (b.1, t) ∈ V
  /-- The cylinder and the box together refine the prescribed neighbourhood. -/
  sub : ∀ q ∈ T.box l h, T.proj q ∈ V → q ∈ U

theorem window (p : T.space) {U : Set T.space} (hu : U ∈ 𝓝 p) :
    Nonempty (Window T p U) := by
  classical
  rw [nhds_subtype, mem_comap] at hu
  obtain ⟨S, hs, hsu⟩ := hu
  obtain ⟨B', hb, W, hw, hbw⟩ := mem_nhds_prod_iff.mp hs
  obtain ⟨D, hd, E, he, hde⟩ := mem_nhds_prod_iff.mp hb
  rw [nhds_pi, Filter.mem_pi'] at he hw
  obtain ⟨K, R, hr, hrE⟩ := he
  obtain ⟨F, L, hL, hLW⟩ := hw
  have ints (j : J) : ∃ l h : I, Icc l h ∈ 𝓝 (p.val.2 j) ∧
      (j ∉ F → ∀ z, z ∈ Icc l h) ∧ (j ∈ F → Icc l h ⊆ L j) := by
    by_cases hj : j ∈ F
    · obtain ⟨l, h, _, hn, hsub⟩ := exists_Icc_mem_subset_of_mem_nhds (hL j)
      exact ⟨l, h, hn, fun hj' ↦ (hj' hj).elim, fun _ ↦ hsub⟩
    · exact ⟨⊥, ⊤, by simp, fun _ _ ↦ ⟨bot_le, le_top⟩, fun h ↦ (hj h).elim⟩
  choose l h hl using ints
  let V := interior D ×ˢ Set.pi (K : Set Aux) (fun i ↦ interior (R i))
  refine ⟨⟨F, K, l, h, fun j ↦ (hl j).1, fun j ↦ (hl j).2.1, V, ?_, ?_, ?_, ?_⟩⟩
  · exact isOpen_interior.prod (isOpen_set_pi K.finite_toSet fun _ _ ↦ isOpen_interior)
  · exact ⟨mem_interior_iff_mem_nhds.mpr hd,
      fun i _ ↦ mem_interior_iff_mem_nhds.mpr (hr i)⟩
  · intro b hb t ht
    refine ⟨hb.1, fun i hi ↦ ?_⟩
    change t i ∈ interior (R i)
    rw [ht i hi]
    exact hb.2 i hi
  · intro q hq hv
    apply hsu
    apply hbw
    exact ⟨hde ⟨interior_subset hv.1, hrE fun i hi ↦ interior_subset (hv.2 i hi)⟩,
      hLW fun j hj ↦ (hl j).2.2 hj (hq j)⟩

theorem Window.box_mem {T : TestsAux X Aux J} {p : T.space} {U : Set T.space}
    (W : T.Window p U) : T.box W.l W.h ∈ 𝓝 p := by
  have ev : ∀ᶠ q : T.space in 𝓝 p, ∀ j ∈ W.F, q.val.2 j ∈ Icc (W.l j) (W.h j) :=
    (eventually_all_finset W.F).mpr fun j _ ↦
      ((continuous_apply j).comp continuous_subtypeVal.snd).continuousAt.preimage_mem_nhds (W.nh j)
  filter_upwards [ev] with q hq
  intro j
  by_cases hj : j ∈ W.F
  · exact hq j hj
  · exact W.free j hj _

/-- Use an independent free parameter for each new interval. -/
def raw (q : B × (J → I)) : T.space :=
  ⟨(q.1, fun j ↦ T.clamp q.1 j (q.2 j)), fun j ↦ T.allowed_clamp q.1 j (q.2 j)⟩

private def baseMove (m : C((Aux → I), Aux → I)) : C(B, B) :=
  ⟨fun b ↦ (b.1, m b.2), continuous_fst.prodMk (m.continuous.comp continuous_snd)⟩

private theorem control {p : T.space} {U : Set T.space} (W : T.Window p U) :
    ∃ m : C((Aux → I), Aux → I),
      (∀ s, ∀ i ∈ W.K, m s i = s i) ∧
      (∀ s t, (∀ i, t i ∈ uIcc (s i) (m s i)) →
        ∀ j ∈ W.F, ∀ n, T.G.g j n t ≤ T.G.g j n s) ∧
      ∀ᶠ q in 𝓝 (baseMove m (T.proj p), p.val.2), q.1 ∈ W.V ∧ T.raw q ∈ T.box W.l W.h := by
  obtain ⟨m, O, N, ho, hm, hk, hn, hw⟩ := T.G.escape W.F W.K
  refine ⟨m, hk, hw, ?_⟩
  let b := baseMove m (T.proj p)
  let y := (b, p.val.2)
  have hv : b ∈ W.V := W.stay _ W.mem _ (hk _)
  have hq : ∀ᶠ q in 𝓝 y, ∀ j ∈ W.F, T.trim N q.1 j (q.2 j) ∈ Icc (W.l j) (W.h j) := by
    apply (eventually_all_finset W.F).mpr
    intro j hj
    have he : T.trim N b j (p.val.2 j) = p.val.2 j := T.trim_eq _ _ _ _
      (T.weaken (p.property j) (hw _ _ (fun _ ↦ right_mem_uIcc) j hj))
    have hc : Continuous (fun q : B × (J → I) ↦ T.trim N q.1 j (q.2 j)) :=
      (T.cont_trim N j).comp (continuous_fst.prodMk ((continuous_apply j).comp continuous_snd))
    exact (hc.tendsto y).eventually (show Icc (W.l j) (W.h j) ∈ 𝓝 (T.trim N b j (p.val.2 j))
      by rw [he]; exact W.nh j)
  have hO : ∀ᶠ q in 𝓝 y, q.1.2 ∈ O :=
    continuous_fst.snd.continuousAt.preimage_mem_nhds (ho.mem_nhds (hm _))
  have hV : ∀ᶠ q in 𝓝 y, q.1 ∈ W.V :=
    continuous_fst.continuousAt.preimage_mem_nhds (W.op.mem_nhds hv)
  filter_upwards [hq, hO, hV] with q hq' hO' hV'
  refine ⟨hV', fun j ↦ ?_⟩
  by_cases hj : j ∈ W.F
  · change T.clamp q.1 j (q.2 j) ∈ _
    rw [T.clamp_eq_trim N _ _ _ (hn _ hO' _ hj)]
    exact hq' j hj
  · exact W.free j hj _

theorem raw_dense (U : Set T.space) (ho : IsOpen U) (hu : U.Nonempty) :
    (interior (T.raw ⁻¹' U)).Nonempty := by
  obtain ⟨p, hp⟩ := hu
  obtain ⟨W⟩ := T.window p (ho.mem_nhds hp)
  obtain ⟨m, -, -, hm⟩ := T.control W
  exact ⟨_, mem_interior_iff_mem_nhds.mpr (hm.mono fun q h ↦ W.sub _ h.2 h.1)⟩

instance instLocallyConnectedSpace [CompactSpace X] [T2Space X] [LocallyConnectedSpace X] :
    LocallyConnectedSpace T.space := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro p U hu
  obtain ⟨W⟩ := T.window p hu
  obtain ⟨m, hk, hw, hm⟩ := T.control W
  let f : C(B, B) := baseMove m
  let E := {b ∈ W.V | T.feasible W.l W.h b}
  have hE : ∀ᶠ b in 𝓝 (T.proj p), f b ∈ E := by
    have ht := (f.continuous.prodMk (continuous_const (y := p.val.2))).tendsto (T.proj p)
    refine (ht.eventually hm).mono fun b hb ↦ ⟨hb.1, fun j ↦ ?_⟩
    exact ⟨_, hb.2 j, T.allowed_clamp (f b) j (p.val.2 j)⟩
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  obtain ⟨D, hd, hc, hs⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace B) (T.proj p) _ hE
  let C := connectedComponentIn E (f (T.proj p))
  have hC : C ⊆ E := connectedComponentIn_subset _ _
  refine ⟨T.box W.l W.h ∩ T.proj ⁻¹' C, inter_mem W.box_mem ?_,
    T.connected_box _ _ isPreconnected_connectedComponentIn (fun b hb ↦ (hC hb).2),
    fun q hq ↦ W.sub q hq.1 (hC hq.2).1⟩
  have hd' : T.proj ⁻¹' D ∈ 𝓝 p := T.proj.continuous.continuousAt.preimage_mem_nhds hd
  have hv : T.proj ⁻¹' W.V ∈ 𝓝 p := T.proj.continuous.continuousAt.preimage_mem_nhds
    (W.op.mem_nhds W.mem)
  filter_upwards [hd', hv, W.box_mem] with q hq hV hbox
  let b := T.proj q
  let L := {b.1} ×ˢ pi univ (fun i ↦ uIcc (b.2 i) (m b.2 i))
  have hl : IsPreconnected L :=
    isPreconnected_singleton.prod (isPreconnected_univ_pi fun _ ↦ isPreconnected_uIcc)
  have hf : f b ∈ L := ⟨rfl, fun _ _ ↦ right_mem_uIcc⟩
  have hL : L ⊆ E := by
    rintro ⟨x, t⟩ ⟨(rfl : x = b.1), ht⟩
    refine ⟨W.stay b hV t (fun i hi ↦ ?_), fun j ↦ ?_⟩
    · have he : t i ∈ uIcc (b.2 i) (m b.2 i) := ht i trivial
      simpa only [hk _ i hi, Std.le_refl, uIcc_of_le, Icc_self, mem_singleton_iff] using he
    · by_cases hj : j ∈ W.F
      · exact ⟨_, hbox j, T.weaken (q.property j) (hw b.2 t (fun i ↦ ht i trivial) j hj)⟩
      · exact ⟨_, W.free j hj _, T.allowed_clamp (b.1, t) j 0⟩
  have hconn := (hc.image f f.continuous.continuousOn).union' ⟨_, mem_image_of_mem f hq, hf⟩ hl
  exact hconn.subset_connectedComponentIn
    (Or.inl (mem_image_of_mem f (mem_of_mem_nhds hd)))
    (union_subset (image_subset_iff.mpr hs) hL)
    (Or.inr ⟨rfl, fun _ _ ↦ left_mem_uIcc⟩)

end TestsAux

/-! ### 2. Independent product of countable gates across `P` -/

/-- Lift a single `Gated.Gates ℝ` uniformly across every independent slice `{p} × ℕ`. -/
def productGates {P : Type} (G : Gated.Gates ℝ) : GatesAux (P × ℕ) (P × ℝ) where
  g j n := ⟨fun s ↦ G.g j.2 n (fun k ↦ s (j.1, k)),
    (G.g j.2 n).continuous.comp (continuous_pi fun k ↦ continuous_apply (j.1, k))⟩
  escape F K := by
    classical
    let FP : Finset P := F.image Prod.fst
    let sliceF (p : P) : Finset ℝ := (F.filter fun j ↦ j.1 = p).image Prod.snd
    let sliceK (p : P) : Finset ℕ := (K.filter fun a ↦ a.1 = p).image Prod.snd
    choose mv O N hOo hmv hK hN hdec using fun p : P ↦ G.escape (sliceF p) (sliceK p)
    let move : C((P × ℕ → I), P × ℕ → I) :=
      ⟨fun s a ↦ if a.1 ∈ FP then mv a.1 (fun k ↦ s (a.1, k)) a.2 else s a, by
        apply continuous_pi
        rintro ⟨p, k⟩
        by_cases hp : p ∈ FP
        · simp only [hp, ite_true]
          exact (continuous_apply k).comp ((mv p).continuous.comp
            (continuous_pi fun m ↦ continuous_apply (p, m)))
        · simp only [hp, ite_false]
          exact continuous_apply (p, k)⟩
    let Otot : Set (P × ℕ → I) := ⋂ p ∈ FP, {s | (fun k ↦ s (p, k)) ∈ O p}
    let Ntot : ℕ := FP.sup N
    refine ⟨move, Otot, Ntot, ?_, ?_, ?_, ?_, ?_⟩
    · refine isOpen_biInter_finset fun p _ ↦ ?_
      exact (hOo p).preimage (continuous_pi fun k ↦ continuous_apply (p, k))
    · intro s
      refine mem_iInter₂.2 fun p hp ↦ ?_
      change (fun k ↦ move s (p, k)) ∈ O p
      have heq : (fun k ↦ move s (p, k)) = mv p (fun k ↦ s (p, k)) := by
        funext k; simp only [ContinuousMap.coe_mk, hp, ↓reduceIte, move]
      rw [heq]
      exact hmv p _
    · rintro s ⟨p, k⟩ haK
      by_cases hp : p ∈ FP
      · simp only [move, ContinuousMap.coe_mk, hp, ite_true]
        have hk : k ∈ sliceK p := Finset.mem_image.2 ⟨(p, k), Finset.mem_filter.2 ⟨haK, rfl⟩, rfl⟩
        exact hK p _ k hk
      · simp only [ContinuousMap.coe_mk, hp, ↓reduceIte, move]
    · intro s hs j hj n hn
      have hp : j.1 ∈ FP := Finset.mem_image_of_mem Prod.fst hj
      have hj2 : j.2 ∈ sliceF j.1 :=
        Finset.mem_image.2 ⟨j, Finset.mem_filter.2 ⟨hj, rfl⟩, rfl⟩
      have hs' : (fun k ↦ s (j.1, k)) ∈ O j.1 := mem_iInter₂.1 hs j.1 hp
      have hn' : n ≥ N j.1 := (Finset.le_sup (f := N) hp).trans hn
      exact hN j.1 _ hs' j.2 hj2 n hn'
    · intro s t hst j hj n
      have hp : j.1 ∈ FP := Finset.mem_image_of_mem Prod.fst hj
      have hj2 : j.2 ∈ sliceF j.1 :=
        Finset.mem_image.2 ⟨j, Finset.mem_filter.2 ⟨hj, rfl⟩, rfl⟩
      refine hdec j.1 (fun k ↦ s (j.1, k)) (fun k ↦ t (j.1, k)) (fun k ↦ ?_) j.2 hj2 n
      have hk := hst (j.1, k)
      simpa [move, hp] using hk

/-! ### 3. Large-index test family (`makeTestsBig`) -/

private def Compatible (b : ℕ → C(Cube, I)) : Prop :=
  ∀ n m : ℕ, n ≠ m → ∀ z : Cube, (b n z : ℝ) + (b m z : ℝ) ≤ 1

private theorem bumps (u : ℕ → Cube) (z : Cube) (ht : Tendsto u atTop (𝓝 z))
    (hne : ∀ n, u n ≠ z) :
    ∃ (k : ℕ → ℕ) (b : ℕ → C(Cube, I)), StrictMono k ∧ Compatible b ∧
      ∀ n, b n (u (k n)) = 1 := by
  let := metrizableSpaceMetric Cube
  let d (n : ℕ) := dist (u n) z
  have hp (n) : 0 < d n := dist_pos.mpr (hne n)
  have hd : Tendsto d atTop (𝓝 0) := by
    simpa only [dist_self] using ht.dist (tendsto_const_nhds (x := z))
  choose next hlt hsmall using fun i ↦
    ((eventually_gt_atTop i).and (hd.eventually (gt_mem_nhds (div_pos (hp i)
      (show (0 : ℝ) < 4 by norm_num))))).exists
  let k : ℕ → ℕ := Nat.rec 0 (fun _ ↦ next)
  have hm : StrictMono k := strictMono_nat_of_lt_succ fun n ↦ hlt (k n)
  have ha : Antitone (d ∘ k) := antitone_nat_of_succ_le fun i ↦ by
    change d (next (k i)) ≤ d (k i)
    linarith [hsmall (k i), hp (k i)]
  let A (n : ℕ) := (fun y ↦ dist y z) ⁻¹' Ioo (d (k n) / 2) (2 * d (k n))
  have ho (n) : IsOpen (A n) := isOpen_Ioo.preimage (continuous_id.dist continuous_const)
  have hu (n) : u (k n) ∈ A n := by
    change d (k n) / 2 < d (k n) ∧ d (k n) < 2 * d (k n)
    constructor <;> linarith [hp (k n)]
  have dis (n m : ℕ) (h : n < m) (x : Cube) (hx : x ∈ A n) (hy : x ∈ A m) : False := by
    have he : d (k m) ≤ d (next (k n)) := ha (Nat.succ_le_of_lt h)
    have h1 : d (k n) / 2 < dist x z := hx.1
    have h2 : dist x z < 2 * d (k m) := hy.2
    linarith [hsmall (k n)]
  choose f hf hg hi using fun n ↦ exists_continuous_zero_one_of_isClosed
    (ho n).isClosed_compl (isClosed_singleton (x := u (k n)))
    (Set.disjoint_singleton_right.mpr (not_not.mpr (hu n)))
  let b (n) : C(Cube, I) := ⟨fun x ↦ ⟨f n x, hi n x⟩, (f n).continuous.subtype_mk _⟩
  refine ⟨k, b, hm, ?_, fun n ↦ Subtype.ext (hg n (mem_singleton _))⟩
  intro n m h x
  change f n x + f m x ≤ 1
  by_cases hx : x ∈ A n
  · have hy : x ∉ A m := by
      intro hy
      rcases h.lt_or_gt with h | h
      · exact dis n m h x hx hy
      · exact dis m n h x hy hx
    rw [show f m x = 0 from hf m hy, add_zero]
    exact (hi n x).2
  · rw [show f n x = 0 from hf n hx, zero_add]
    exact (hi m x).2

/-- A real-coded pair `(b, s)` of compatible bumps and a convergent auxiliary sequence in `Cube`. -/
private abbrev PairCode : Type :=
  {c : (ℕ → C(Cube, I)) × (ℕ → Cube) // Compatible c.1 ∧ ∃ y, Tendsto c.2 atTop (𝓝 y)}

private theorem pairCodes : ∃ e : ℝ → PairCode, Function.Surjective e := by
  let : Nonempty PairCode := ⟨⟨(fun _ ↦ 0, fun _ ↦ 0), (by intro n m _ z; simp), 0,
    tendsto_const_nhds⟩⟩
  have hc : #Cube = 𝔠 := by
    unfold Cube
    rw [← power_def, mk_unitInterval, mk_nat, continuum_power_aleph0]
  let a (g : C(Cube, I)) (n : ℕ) := g (denseSeq Cube n)
  have ha : Function.Injective a := by
    intro g f h
    apply DFunLike.coe_injective
    exact (denseRange_denseSeq Cube).equalizer g.continuous f.continuous h
  let enc (c : PairCode) : (ℕ → Cube) × (ℕ → Cube) := (a ∘ c.val.1, c.val.2)
  have he : Function.Injective enc := by
    rintro ⟨⟨b, s⟩, _⟩ ⟨⟨g, u⟩, _⟩ h
    simp only [enc, Prod.mk.injEq] at h
    obtain ⟨h, rfl⟩ := h
    have e : b = g := funext fun n ↦ ha (congrFun h n)
    subst b
    rfl
  have hs : #PairCode ≤ #ℝ := (mk_le_of_injective he).trans_eq (by
    have ht : #(ℕ → Cube) = 𝔠 := by rw [← power_def, hc, mk_nat, continuum_power_aleph0]
    simp only [mk_prod, lift_id, ht, mk_real, continuum_mul_self])
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp hs
  obtain ⟨g, hg⟩ := f.injective.hasLeftInverse
  exact ⟨g, hg.surjective⟩

/-- Separating coordinates indexed by `BigIdx = Set ℝ`. -/
def SmallBig (X : Type) [TopologicalSpace X] : Prop :=
  ∃ f : BigIdx → C(X, I), ∀ x y, (∀ i, f i x = f i y) → x = y

private def projectBig {X : Type} [TopologicalSpace X]
    (f : BigIdx → C(X, I)) (r : ℕ → BigIdx) : C(X, Cube) :=
  ⟨fun x n ↦ f (r n) x, continuous_pi fun n ↦ (f (r n)).continuous⟩

private def testBig {X : Type} [TopologicalSpace X]
    (f : BigIdx → C(X, I)) (e : ℝ → PairCode) (j : BigJ) (n : ℕ) : C(X, I) :=
  ((e j.2).val.1 n).comp (projectBig f j.1)

private def constraintsBig {X : Type} [TopologicalSpace X]
    (f : BigIdx → C(X, I)) (e : ℝ → PairCode) (G : Gated.Gates ℝ) :
    TestsAux X BigAux BigJ where
  G := productGates G
  lo j n := if n % 2 = 0 then testBig f e j n else 0
  hi j n := if n % 2 = 0 then 0 else testBig f e j n
  compat j n m x := by
    split
    next hn =>
      split
      · simpa only [ContinuousMap.zero_apply, Icc.coe_zero,
          add_zero] using (testBig f e j n x).property.2
      next hm =>
        exact (e j.2).property.1 n m (by omega) (projectBig f j.1 x)
    split
    · simp only [ContinuousMap.zero_apply, Icc.coe_zero, add_zero, zero_le_one]
    · simpa only [ContinuousMap.zero_apply, Icc.coe_zero,
        zero_add] using (testBig f e j m x).property.2

/-- Large-index test family killing convergent sequences and extending binary colourings. -/
theorem makeTestsBig {X : Type} [TopologicalSpace X] (h : SmallBig X) :
    ∃ T : TestsAux X BigAux BigJ,
      (∀ v : ℕ → T.space, ∀ y : T.space, Tendsto v atTop (𝓝 y) →
        ∀ᶠ n in atTop, (v n).val.1.1 = y.val.1.1) ∧
      ∀ v : ℕ → T.space, Function.Injective (fun n ↦ (v n).val.1.1) →
        ∃ k : ℕ → ℕ, Function.Injective k ∧ ∀ S : Set ℕ, ∃ g : C(T.space, I),
          ∀ n, (n ∈ S → g (v (k n)) = 1) ∧ (n ∉ S → g (v (k n)) = 0) := by
  classical
  obtain ⟨f, hf⟩ := h
  obtain ⟨e, he⟩ := pairCodes
  obtain ⟨G, hg⟩ := Gated.makeGates (Function.Embedding.refl ℝ)
    (fun c ↦ (e c).val.2) (fun c ↦ (e c).property.2)
  let T := constraintsBig f e G
  refine ⟨T, ?_, ?_⟩
  · -- Part 1: every convergent sequence in `T.space` is eventually constant in `X`.
    intro v y ht
    by_contra hn
    have ht' := (continuous_subtypeVal.tendsto y).comp ht
    have hfreq : ∃ᶠ n in atTop, (v n).val.1.1 ≠ y.val.1.1 := not_eventually.mp hn
    obtain ⟨a, ha, hne⟩ := subseq_forall_of_frequently (x := id)
      (p := fun n ↦ (v n).val.1.1 ≠ y.val.1.1) tendsto_id hfreq
    choose r hr using fun i ↦ not_forall.mp (mt (hf (v (a i)).val.1.1 y.val.1.1) (hne i))
    let π := projectBig f r
    have hπt : Tendsto (fun i ↦ π (v (a i)).val.1.1) atTop (𝓝 (π y.val.1.1)) :=
      (π.continuous.tendsto y.val.1.1).comp (ht'.fst_nhds.fst_nhds.comp ha)
    obtain ⟨k, b, hk, hb, hb'⟩ := bumps _ _ hπt fun n h0 ↦ hr n (congrFun h0 n)
    let u (n : ℕ) : ℕ := a (k n)
    have hu : Tendsto u atTop atTop := ha.comp hk.tendsto_atTop
    let sr (n : ℕ) : Cube := fun m ↦ (v n).val.1.2 (r, m)
    let zr : Cube := fun m ↦ y.val.1.2 (r, m)
    have hsr : Tendsto (sr ∘ u) atTop (𝓝 zr) := by
      have hcont : Continuous (fun s : BigAux → I ↦ (fun m : ℕ ↦ s (r, m))) :=
        continuous_pi fun m ↦ continuous_apply (r, m)
      exact (hcont.tendsto y.val.1.2).comp (ht'.fst_nhds.snd_nhds.comp hu)
    let pc : PairCode := ⟨(b, sr ∘ u), hb, zr, hsr⟩
    obtain ⟨c, hc⟩ := he pc
    let j : BigJ := (r, c)
    let seq (n : ℕ) : ℝ := ((v (u n)).val.2 j : ℝ)
    have lim : Tendsto seq atTop (𝓝 (y.val.2 j : ℝ)) :=
      (continuous_subtypeVal.tendsto _).comp
        (((continuous_apply j).tendsto _).comp (ht'.snd_nhds.comp hu))
    have eqn (n : ℕ) : seq n = if n % 2 = 0 then 1 else 0 := by
      have htest : testBig f e j n (v (u n)).val.1.1 = 1 := by
        change ((e c).val.1 n) (projectBig f r (v (u n)).val.1.1) = 1
        rw [hc]
        exact hb' n
      have hm : (productGates G).g j n (v (u n)).val.1.2 = 1 := by
        change G.g c n (sr (u n)) = 1
        have h1 := hg c n
        rw [hc] at h1
        exact h1
      have bounds : 0 ≤ seq n ∧ seq n ≤ 1 := ((v (u n)).val.2 j).property
      split
      next hn0 =>
        have h1 := ((v (u n)).property j n).1
        refine le_antisymm bounds.2 ?_
        simpa [T, constraintsBig, hn0, htest, hm, seq] using h1
      next hn0 =>
        have h1 := ((v (u n)).property j n).2
        refine le_antisymm ?_ bounds.1
        simpa [T, constraintsBig, hn0, htest, hm, seq] using h1
    have heven : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ by change n ≤ 2 * n; omega) tendsto_id
    have hodd : Tendsto (fun n : ℕ ↦ 2 * n + 1) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ by change n ≤ 2 * n + 1; omega) tendsto_id
    have h1 : (y.val.2 j : ℝ) = 1 := tendsto_nhds_unique_of_eventuallyEq
      (lim.comp heven) tendsto_const_nhds (Eventually.of_forall fun n ↦ by simp [eqn])
    have h0 : (y.val.2 j : ℝ) = 0 := tendsto_nhds_unique_of_eventuallyEq
      (lim.comp hodd) tendsto_const_nhds (Eventually.of_forall fun n ↦ by
        rw [Function.comp_apply, eqn, ite_eq_right (by omega)])
    exact one_ne_zero (h1.symm.trans h0)
  · -- Part 2: binary colourings on a subsequence whenever projected terms are distinct.
    intro v hv
    have hp (i j : ℕ) : ∃ t : BigIdx, f t (v i).val.1.1 = f t (v j).val.1.1 → i = j := by
      by_contra! h0
      exact (h0 ∅).2 (hv (hf _ _ fun t ↦ (h0 t).1))
    choose a ha using hp
    let r (n : ℕ) : BigIdx := a (Nat.unpair n).1 (Nat.unpair n).2
    let u (n : ℕ) : Cube := projectBig f r (v n).val.1.1
    have hi : Function.Injective u := by
      intro i j h0
      apply ha i j
      simpa only [u, projectBig, ContinuousMap.coe_mk, r, Nat.unpair_pair] using
        congrFun h0 (Nat.pair i j)
    let sr (n : ℕ) : Cube := fun m ↦ (v n).val.1.2 (r, m)
    obtain ⟨⟨z, y⟩, sub, hsub, hconv⟩ := CompactSpace.tendsto_subseq (fun n ↦ (u n, sr n))
    have ht : Tendsto (u ∘ sub) atTop (𝓝 z) := hconv.fst_nhds
    have hs : Tendsto (sr ∘ sub) atTop (𝓝 y) := hconv.snd_nhds
    have hev : ∀ᶠ n in atTop, (u ∘ sub) n ≠ z := by
      rw [← Nat.cofinite_eq_atTop]
      exact mem_cofinite.mpr (((finite_singleton z).preimage
        (hi.comp hsub.injective).injOn).subset fun _ h0 ↦ not_not.mp h0)
    obtain ⟨N, hN⟩ := eventually_atTop.1 hev
    let l (n : ℕ) := n + N
    obtain ⟨k0, b, hk0, hb, hw⟩ := bumps _ _ (ht.comp (tendsto_add_atTop_nat N))
      (fun n ↦ hN (n + N) (Nat.le_add_left _ _))
    let k : ℕ → ℕ := sub ∘ l ∘ k0
    have hl_inj : Function.Injective l := fun _ _ e0 ↦ Nat.add_right_cancel e0
    have hk_inj : Function.Injective k :=
      hsub.injective.comp (hl_inj.comp hk0.injective)
    have hsk : Tendsto (sr ∘ k) atTop (𝓝 y) :=
      hs.comp ((tendsto_add_atTop_nat N).comp hk0.tendsto_atTop)
    refine ⟨k, hk_inj, fun S ↦ ?_⟩
    let m (n : ℕ) := if n ∈ S then 2 * n else 2 * n + 1
    have hm (n : ℕ) : m n / 2 = n := by unfold m; split <;> omega
    let d (i : ℕ) : C(Cube, I) := if m (i / 2) = i then b (i / 2) else 0
    have hd : Compatible d := by
      intro i₁ i₂ hne z0
      unfold d
      split
      next hi₁ =>
        split
        next hi₂ =>
          exact hb _ _ (fun e0 ↦ hne (hi₁.symm.trans ((congrArg m e0).trans hi₂))) z0
        · simpa only [ContinuousMap.zero_apply, Icc.coe_zero,
            add_zero] using (b (i₁ / 2) z0).property.2
      split
      · simpa only [ContinuousMap.zero_apply, Icc.coe_zero,
          zero_add] using (b (i₂ / 2) z0).property.2
      · simp only [ContinuousMap.zero_apply, Icc.coe_zero, add_zero, zero_le_one]
    have hdiv : Tendsto (fun n : ℕ ↦ n / 2) atTop atTop :=
      tendsto_atTop.2 fun n ↦ (eventually_ge_atTop (2 * n)).mono fun l0 hl0 ↦ by omega
    let pc : PairCode := ⟨(d, fun i ↦ sr (k (i / 2))), hd, y, hsk.comp hdiv⟩
    obtain ⟨c, hc⟩ := he pc
    let j : BigJ := (r, c)
    let g : C(T.space, I) := ⟨fun z0 ↦ z0.val.2 j,
      (continuous_apply j).comp continuous_subtypeVal.snd⟩
    refine ⟨g, fun n ↦ ?_⟩
    have htest : testBig f e j (m n) (v (k n)).val.1.1 = 1 := by
      change ((e c).val.1 (m n)) (projectBig f r (v (k n)).val.1.1) = 1
      rw [hc]
      change d (m n) (u (k n)) = 1
      simpa only [d, hm, ite_true, k, l, Function.comp_apply] using hw n
    have hm' : (productGates G).g j (m n) (v (k n)).val.1.2 = 1 := by
      change G.g c (m n) (sr (k n)) = 1
      have h1 := hg c (m n)
      rw [hc] at h1
      simpa only [pc, hm] using h1
    constructor
    · intro hnS
      have hl0 : m n % 2 = 0 := by simp only [hnS, ↓reduceIte, Nat.mul_mod_right, m]
      have h1 := ((v (k n)).property j (m n)).1
      apply Subtype.ext
      refine le_antisymm (g (v (k n))).property.2 ?_
      change (1 : ℝ) ≤ ((v (k n)).val.2 j : ℝ)
      simpa [T, constraintsBig, hl0, htest, hm'] using h1
    · intro hnS
      have hl0 : m n % 2 ≠ 0 := by unfold m; rw [ite_eq_right hnS]; omega
      have h1 := ((v (k n)).property j (m n)).2
      apply Subtype.ext
      refine le_antisymm ?_ (g (v (k n))).property.1
      change ((v (k n)).val.2 j : ℝ) ≤ 0
      simpa [T, constraintsBig, hl0, htest, hm'] using h1

/-! ### 4. Large-index stages and successor construction -/

/-- A compact connected locally connected space separated by `BigIdx`-many `[0, 1]` coordinates. -/
structure BigStage where
  /-- Underlying topological space. -/
  carrier : Type
  [top : TopologicalSpace carrier]
  [comp : CompactSpace carrier]
  [t2 : T2Space carrier]
  [conn : ConnectedSpace carrier]
  [loc : LocallyConnectedSpace carrier]
  /-- Separating coordinate family indexed by `BigIdx`. -/
  sep : BigIdx → C(carrier, I)
  /-- The coordinates separate points. -/
  inj : Function.Injective (fun x ↦ fun i ↦ sep i x)

attribute [instance] BigStage.top BigStage.comp BigStage.t2 BigStage.conn BigStage.loc

instance : CoeSort BigStage Type := ⟨BigStage.carrier⟩

/-- A monotone transition killing convergent sequences and colouring injective sequences. -/
structure BigStep (X Y : BigStage) where
  /-- Bonding projection `Y → X`. -/
  f : C(Y, X)
  /-- Surjectivity of the projection. -/
  onto : Function.Surjective f
  /-- Connected fibres. -/
  mono : HasConnectedFibers f
  /-- Convergent sequences become eventually constant under projection. -/
  kill : ∀ (v : ℕ → Y) (p : Y), Tendsto v atTop (𝓝 p) → ∀ᶠ n in atTop, f (v n) = f p
  /-- Sequences with distinct projections admit a binary-colourable subsequence. -/
  colour : ∀ v : ℕ → Y, Function.Injective (fun n ↦ f (v n)) →
    ∃ k : ℕ → ℕ, Function.Injective k ∧ ∀ S : Set ℕ, ∃ g : C(Y, I),
      ∀ n, (n ∈ S → g (v (k n)) = 1) ∧ (n ∉ S → g (v (k n)) = 0)

/-- Parametrisation of a `BigStep` by one additional `BigBlock = BigIdx → I`. -/
structure BigParam {X Y : BigStage} (b : BigStep X Y) where
  /-- Lifting map `X × BigBlock → Y`. -/
  lift : X × BigBlock → Y
  /-- Section property over `X`. -/
  proj : ∀ p, b.f (lift p) = p.1
  /-- Open sets have preimages with nonempty interior. -/
  dense : ∀ U : Set Y, IsOpen U → U.Nonempty → (interior (lift ⁻¹' U)).Nonempty

/-- `#BigIdx = 2 ^ 𝔠`. -/
theorem mk_bigIdx : #BigIdx = 2 ^ 𝔠 := by
  rw [mk_set, mk_real]

private theorem two_to_c_ge_aleph0 : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
  aleph0_le_continuum.trans (cantor 𝔠).le

private theorem bigIdx_power_aleph0 : #(ℕ → BigIdx) = 2 ^ 𝔠 := by
  rw [← power_def, mk_bigIdx, mk_nat, ← power_mul, continuum_mul_aleph0]

private theorem big_block_size : #(BigAux ⊕ BigJ) ≤ #BigIdx := by
  have haux : #BigAux = 2 ^ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, bigIdx_power_aleph0, mk_nat]
    exact le_antisymm (mul_le_of_le two_to_c_ge_aleph0 le_rfl two_to_c_ge_aleph0)
      (le_mul_of_one_le_right' one_le_aleph0)
  have hJ : #BigJ = 2 ^ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, bigIdx_power_aleph0, mk_real]
    exact le_antisymm (mul_le_of_le two_to_c_ge_aleph0 le_rfl (cantor 𝔠).le)
      (le_mul_of_one_le_right' (one_le_aleph0.trans aleph0_le_continuum))
  rw [mk_sum, lift_id, lift_id, haux, hJ, mk_bigIdx]
  exact add_le_of_le two_to_c_ge_aleph0 le_rfl le_rfl

/-- Every `BigStage` admits a monotone `BigStep` with a `BigBlock`-parametrisation. -/
theorem nextBigStage (X : BigStage) :
    ∃ (Y : BigStage) (b : BigStep X Y), Nonempty (BigParam b) := by
  have hs : SmallBig X := ⟨X.sep, fun _ _ he ↦ X.inj (funext he)⟩
  obtain ⟨T, ht, hcol⟩ := makeTestsBig hs
  have hsep_card : #(BigIdx ⊕ (BigAux ⊕ BigJ)) ≤ #BigIdx := by
    rw [mk_sum, lift_id, lift_id]
    have h1 : #BigIdx + #(BigAux ⊕ BigJ) ≤ #BigIdx + #BigIdx := add_le_add le_rfl big_block_size
    rw [mk_bigIdx] at h1 ⊢
    exact h1.trans (add_le_of_le two_to_c_ge_aleph0 le_rfl le_rfl)
  obtain ⟨eSep⟩ := (Cardinal.le_def _ _).mp hsep_card
  let fSep : (BigIdx ⊕ (BigAux ⊕ BigJ)) → C(T.space, I)
    | .inl i => (X.sep i).comp T.prev
    | .inr (.inl a) => ⟨fun x ↦ x.val.1.2 a, (continuous_apply a).comp
        (continuous_snd.comp continuous_subtypeVal.fst)⟩
    | .inr (.inr j) => ⟨fun x ↦ x.val.2 j, (continuous_apply j).comp continuous_subtypeVal.snd⟩
  have hsep_inj : Function.Injective (fun p : T.space ↦ fun i : BigIdx ↦
      fSep (Function.invFun eSep i) p) := by
    intro x y he
    have eq (k) : fSep k x = fSep k y := by
      simpa only [Function.leftInverse_invFun eSep.injective k] using congrFun he (eSep k)
    exact Subtype.ext (Prod.ext (Prod.ext (X.inj (funext fun i ↦ eq (.inl i)))
      (funext fun a ↦ eq (.inr (.inl a)))) (funext fun j ↦ eq (.inr (.inr j))))
  let Y : BigStage :=
    { carrier := T.space
      sep := fun i ↦ fSep (Function.invFun eSep i)
      inj := hsep_inj }
  let b : BigStep X Y := ⟨T.prev, T.prev_onto, T.prev_mono, ht, hcol⟩
  obtain ⟨ePar⟩ := (Cardinal.le_def _ _).mp big_block_size
  let fPar (p : X × BigBlock) : (X × (BigAux → I)) × (BigJ → I) :=
    ((p.1, fun a ↦ p.2 (ePar (.inl a))), fun j ↦ p.2 (ePar (.inr j)))
  have hcPar : Continuous fPar :=
    (continuous_fst.prodMk (continuous_pi fun a ↦
      (continuous_apply (ePar (.inl a))).comp continuous_snd)).prodMk
      (continuous_pi fun j ↦ (continuous_apply (ePar (.inr j))).comp continuous_snd)
  have hsPar : Function.Surjective fPar := by
    rintro ⟨⟨x, s⟩, z⟩
    let g := Sum.elim s z
    refine ⟨(x, g ∘ Function.invFun ePar), ?_⟩
    simp only [Function.comp_apply, Function.leftInverse_invFun ePar.injective _, Sum.elim_inl,
        Sum.elim_inr, fPar, g]
  refine ⟨Y, b, ⟨⟨T.raw ∘ fPar, fun _ ↦ rfl, fun U ho hu ↦ ?_⟩⟩⟩
  obtain ⟨q, hq⟩ := T.raw_dense U ho hu
  obtain ⟨p, rfl⟩ := hsPar q
  exact ⟨p, mem_interior_iff_mem_nhds.mpr
    (hcPar.continuousAt.preimage_mem_nhds (mem_interior_iff_mem_nhds.mp hq))⟩

end TopologyByExample.GatedBig
