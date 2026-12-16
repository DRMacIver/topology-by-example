/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Algebra.Order.Group.Pointwise.Interval
public import Mathlib.Algebra.Order.Ring.WithTop
public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.ENat.Basic
public import Mathlib.Data.Nat.Cast.Order.Ring
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.Instances.Irrational
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.Order.Separable
public import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.Polish.Bundle02`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.KnasterKuratowskiFan
section _Consolidated_001

/-!
# The Knaster–Kuratowski fan

Let `C ⊆ [0, 1]` be the middle-thirds Cantor set, `E ⊆ C` the set of endpoints of the deleted
open intervals (the ends `0` and `1` of `[0, 1]` are not among them) and `p = (1 / 2, 1 / 2)`.
Over each `c ∈ C` runs the segment from `(c, 0)` to `p`; its point at height `y` is
`(c (1 - 2y) + y, y)`. The *Knaster–Kuratowski fan* (Cantor's leaky tent) consists of `p`, the
points at rational heights of the segments over `E` and the points at irrational heights of the
segments over `C ∖ E`. The *punctured fan* is the fan without `p`.

Off the line `y = 1 / 2` the map `(x, y) ↦ ((x - y) / (1 - 2y), y)` straightens the segments, so the
punctured fan is homeomorphic to the set `params` of pairs `(c, y)` with `c ∈ C`, `0 ≤ y < 1 / 2`,
and `y` rational exactly when `c ∈ E`. Most of the work is done there.

The heart of the file is the **Knaster–Kuratowski lemma** `KnasterKuratowski.mem_of_isClopen`: a
clopen set of parameters containing `(c, y)` contains every parameter `(c, y')`. Its proof is a
Baire category argument in the Cantor set (`KnasterKuratowski.exists_inter_interior_nonempty`).
It gives the connectedness of the fan (a clopen set containing `p` contains points of every
segment, hence all of them) and shows that the quasi-components of the punctured fan are its
segments, so that the punctured fan, though totally disconnected, is not totally separated.

## Main definitions

* `TopologyByExample.KnasterKuratowski.endpoints`, `TopologyByExample.KnasterKuratowski.params`,
  `TopologyByExample.KnasterKuratowski.puncturedFan`, `TopologyByExample.KnasterKuratowski.fan`.
* `TopologyByExample.KnasterKuratowskiFan`, `TopologyByExample.PuncturedKnasterKuratowskiFan`: the
  two spaces, as subtypes of the plane.

## Main statements

* `TopologyByExample.KnasterKuratowski.mem_of_isClopen`: the Knaster–Kuratowski lemma.
* `TopologyByExample.KnasterKuratowskiFan.preconnectedSpace`: the fan is connected;
  `TopologyByExample.KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex`: removing the apex
  leaves a totally disconnected space.
* `TopologyByExample.PuncturedKnasterKuratowskiFan.exists_isClopen_iff`: the quasi-components of
  the punctured fan are its segments.
* `TopologyByExample.totallyPathDisconnectedSpace_of_isTotallyDisconnected_compl`: a T₁ space that
  becomes totally disconnected when one point is removed is totally path disconnected.
* The values of the two spaces: total (path) disconnectedness, total separation, local
  connectedness, σ-compactness, complete metrizability (via a closed countable subspace without
  isolated points) and second category (via a dense completely metrizable subspace).

## Tags

Knaster–Kuratowski fan, Cantor's leaky tent, Cantor's teepee, dispersion point, quasi-component

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

namespace KnasterKuratowski

/-! ### The Cantor set and the endpoints of its deleted intervals -/

/-- The *endpoints of the deleted intervals* of the middle-thirds Cantor set `C`: the points
`c ∈ C` at which an open interval of `[0, 1] ∖ C` ends, on the right `(c, d)` with `d ≤ 1` or on
the left `(d, c)` with `0 ≤ d`. The ends `0` and `1` of the unit interval are not among them. -/
def endpoints : Set ℝ :=
  {c | c ∈ cantorSet ∧ ((∃ d, c < d ∧ d ≤ 1 ∧ Disjoint (Ioo c d) cantorSet) ∨
    (∃ d, 0 ≤ d ∧ d < c ∧ Disjoint (Ioo d c) cantorSet))}

/-- The endpoints of the deleted intervals lie in the Cantor set. -/
theorem endpoints_subset : endpoints ⊆ cantorSet := fun _ h ↦ h.1

/-- The Cantor set, as a subspace of the line, is totally disconnected. -/
instance : TotallyDisconnectedSpace cantorSet :=
  cantorSetHomeomorphNatToBool.symm.totallyDisconnectedSpace

/-- The Cantor set is compact. -/
instance : CompactSpace cantorSet := isCompact_iff_compactSpace.1 isCompact_cantorSet

/-- The Cantor set contains no interval with more than one point. -/
theorem not_Icc_subset_cantorSet {a b : ℝ} (hab : a < b) : ¬Icc a b ⊆ cantorSet := by
  intro h
  have hpre : IsPreconnected (((↑) : cantorSet → ℝ) ⁻¹' Icc a b) := by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
      inter_eq_right.2 h]
    exact isPreconnected_Icc
  have hsub := isTotallyDisconnected_of_totallyDisconnectedSpace _ _ (subset_refl _) hpre
  have := hsub (x := ⟨a, h (left_mem_Icc.2 hab.le)⟩) (left_mem_Icc.2 hab.le)
    (y := ⟨b, h (right_mem_Icc.2 hab.le)⟩) (right_mem_Icc.2 hab.le)
  exact hab.ne (congrArg Subtype.val this)

/-- Every point of the Cantor set is a limit of other points of it. -/
theorem exists_mem_cantorSet_ne {c : ℝ} (hc : c ∈ cantorSet) {ε : ℝ} (hε : 0 < ε) :
    ∃ c' ∈ cantorSet, c' ≠ c ∧ |c' - c| < ε := by
  let h := cantorSetHomeomorphNatToBool
  set x := h ⟨c, hc⟩
  let s : ℕ → ℕ → Bool := fun n ↦ Function.update x n (!x n)
  have hs : Tendsto s atTop (𝓝 x) := by
    refine tendsto_pi_nhds.2 fun k ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [s, Function.update_of_ne hn.ne]
  have hlim : Tendsto (fun n ↦ (h.symm (s n) : ℝ)) atTop (𝓝 c) := by
    have := ((continuous_subtypeVal.comp h.symm.continuous).tendsto x).comp hs
    simpa [x, Function.comp_def] using this
  obtain ⟨n, hn⟩ := (Metric.tendsto_atTop.1 hlim ε hε)
  refine ⟨h.symm (s n), (h.symm (s n)).property, fun heq ↦ ?_,
    by simpa [Real.dist_eq] using hn n le_rfl⟩
  have : s n = x := by
    rw [← h.apply_symm_apply (s n)]
    exact congrArg h (Subtype.ext heq)
  have := congrFun this n
  simp [s] at this

/-- No point of the Cantor set is isolated in it. -/
theorem not_isOpen_singleton (x : cantorSet) : ¬IsOpen ({x} : Set cantorSet) := by
  intro h
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 h x rfl
  obtain ⟨c', hc', hne, hlt⟩ := exists_mem_cantorSet_ne x.property hε
  have : (⟨c', hc'⟩ : cantorSet) ∈ Metric.ball x ε := by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    exact hlt
  exact hne (congrArg Subtype.val (hball this))

/-- The endpoints of the deleted intervals are dense in the Cantor set. -/
theorem exists_mem_endpoints {c : ℝ} (hc : c ∈ cantorSet) {ε : ℝ} (hε : 0 < ε) :
    ∃ e ∈ endpoints, |e - c| < ε := by
  have hc1 : c ≤ 1 := (cantorSet_subset_unitInterval hc).2
  have hc0 : 0 ≤ c := (cantorSet_subset_unitInterval hc).1
  rcases hc1.lt_or_eq with hc1 | rfl
  · set b := min (c + ε) 1
    have hcb : c < b := lt_min (by linarith) hc1
    obtain ⟨u, hu, huC⟩ := not_subset.1 (not_Icc_subset_cantorSet
      (a := c + (b - c) / 3) (b := c + 2 * (b - c) / 3) (by linarith))
    have hcu : c < u := by linarith [hu.1]
    have hub : u < b := by linarith [hu.2]
    set S := cantorSet ∩ Icc c u
    have hSc : IsClosed S := isClosed_cantorSet.inter isClosed_Icc
    have hSne : S.Nonempty := ⟨c, hc, left_mem_Icc.2 hcu.le⟩
    have hSb : BddAbove S := ⟨u, fun x hx ↦ hx.2.2⟩
    have heS : sSup S ∈ S := hSc.csSup_mem hSne hSb
    have heu : sSup S < u := lt_of_le_of_ne heS.2.2 fun h ↦ huC (h ▸ heS.1)
    refine ⟨sSup S, ⟨heS.1, Or.inl ⟨u, heu, hub.le.trans (min_le_right _ _), ?_⟩⟩, ?_⟩
    · refine disjoint_left.2 fun x hx hxC ↦ ?_
      have : x ≤ sSup S := le_csSup hSb ⟨hxC, heS.2.1.trans hx.1.le, hx.2.le⟩
      exact absurd hx.1 this.not_gt
    · rw [abs_of_nonneg (by linarith [heS.2.1])]
      linarith [min_le_left (c + ε) 1]
  · set b := max (1 - ε) 0
    have hcb : b < 1 := max_lt (by linarith) one_pos
    obtain ⟨u, hu, huC⟩ := not_subset.1 (not_Icc_subset_cantorSet
      (a := b + (1 - b) / 3) (b := b + 2 * (1 - b) / 3) (by linarith))
    have hcu : u < 1 := by linarith [hu.2]
    have hub : b < u := by linarith [hu.1]
    set S := cantorSet ∩ Icc u 1
    have hSc : IsClosed S := isClosed_cantorSet.inter isClosed_Icc
    have hSne : S.Nonempty := ⟨1, hc, right_mem_Icc.2 hcu.le⟩
    have hSb : BddBelow S := ⟨u, fun x hx ↦ hx.2.1⟩
    have heS : sInf S ∈ S := hSc.csInf_mem hSne hSb
    have heu : u < sInf S := lt_of_le_of_ne heS.2.1 fun h ↦ huC (h ▸ heS.1)
    refine ⟨sInf S, ⟨heS.1, Or.inr ⟨u, (le_max_right _ _).trans hub.le, heu, ?_⟩⟩, ?_⟩
    · refine disjoint_left.2 fun x hx hxC ↦ ?_
      have : sInf S ≤ x := csInf_le hSb ⟨hxC, hx.1.le, hx.2.le.trans heS.2.2⟩
      exact absurd hx.2 this.not_gt
    · rw [abs_of_nonpos (by linarith [heS.2.2])]
      linarith [le_max_left (1 - ε) 0]

/-- The points of the Cantor set at which a deleted interval begins form a countable set. -/
theorem countable_setOf_gap_right :
    {c | c ∈ cantorSet ∧ ∃ d, c < d ∧ Disjoint (Ioo c d) cantorSet}.Countable := by
  set R := {c | c ∈ cantorSet ∧ ∃ d, c < d ∧ Disjoint (Ioo c d) cantorSet}
  have key : ∀ c ∈ R, ∃ q : ℚ, c < q ∧ Disjoint (Ioo c q) cantorSet := by
    rintro c ⟨-, d, hcd, hd⟩
    obtain ⟨q, hcq, hqd⟩ := exists_rat_btwn hcd
    exact ⟨q, hcq, hd.mono_left (Ioo_subset_Ioo_right hqd.le)⟩
  choose f hf using key
  refine Set.countable_coe_iff.1 (Function.Injective.countable (f := fun c : R ↦ f c c.property) ?_)
  rintro ⟨c, hc⟩ ⟨c', hc'⟩ h
  simp only at h
  by_contra hne
  rcases lt_or_gt_of_ne (fun h' ↦ hne (Subtype.ext h')) with hlt | hlt
  · exact disjoint_left.1 (hf c hc).2 ⟨hlt, h ▸ (hf c' hc').1⟩ hc'.1
  · exact disjoint_left.1 (hf c' hc').2 ⟨hlt, h ▸ (hf c hc).1⟩ hc.1

/-- The points of the Cantor set at which a deleted interval ends form a countable set. -/
theorem countable_setOf_gap_left :
    {c | c ∈ cantorSet ∧ ∃ d, d < c ∧ Disjoint (Ioo d c) cantorSet}.Countable := by
  set L := {c | c ∈ cantorSet ∧ ∃ d, d < c ∧ Disjoint (Ioo d c) cantorSet}
  have key : ∀ c ∈ L, ∃ q : ℚ, q < c ∧ Disjoint (Ioo (q : ℝ) c) cantorSet := by
    rintro c ⟨-, d, hcd, hd⟩
    obtain ⟨q, hdq, hqc⟩ := exists_rat_btwn hcd
    exact ⟨q, hqc, hd.mono_left (Ioo_subset_Ioo_left hdq.le)⟩
  choose f hf using key
  refine Set.countable_coe_iff.1 (Function.Injective.countable (f := fun c : L ↦ f c c.property) ?_)
  rintro ⟨c, hc⟩ ⟨c', hc'⟩ h
  simp only at h
  by_contra hne
  rcases lt_or_gt_of_ne (fun h' ↦ hne (Subtype.ext h')) with hlt | hlt
  · exact disjoint_left.1 (hf c' hc').2 ⟨h ▸ (hf c hc).1, hlt⟩ hc.1
  · exact disjoint_left.1 (hf c hc).2 ⟨h ▸ (hf c' hc').1, hlt⟩ hc'.1

/-- There are only countably many endpoints of deleted intervals. -/
theorem countable_endpoints : endpoints.Countable := by
  refine (countable_setOf_gap_right.union countable_setOf_gap_left).mono ?_
  rintro c ⟨hc, ⟨d, hcd, -, hd⟩ | ⟨d, -, hdc, hd⟩⟩
  · exact Or.inl ⟨hc, d, hcd, hd⟩
  · exact Or.inr ⟨hc, d, hdc, hd⟩

/-- **Baire category in the Cantor set.** If countably many closed sets cover the points of a
nonempty open set `W` of the Cantor set that are not endpoints of deleted intervals, then one of
them has interior meeting `W`. -/
theorem exists_inter_interior_nonempty {ι : Type*} [Countable ι] {f : ι → Set cantorSet}
    (hf : ∀ i, IsClosed (f i)) {W : Set cantorSet} (hW : IsOpen W) (hWne : W.Nonempty)
    (hcov : ∀ x ∈ W, (x : ℝ) ∉ endpoints → ∃ i, x ∈ f i) :
    ∃ i, (W ∩ interior (f i)).Nonempty := by
  set P : Set cantorSet := (↑) ⁻¹' endpoints
  have : Countable P := (countable_endpoints.preimage Subtype.val_injective).to_subtype
  let g : ι ⊕ P ⊕ Unit → Set cantorSet
    | .inl i => f i
    | .inr (.inl e) => {e.val}
    | .inr (.inr _) => Wᶜ
  have hg : ∀ j, IsClosed (g j)
    | .inl i => hf i
    | .inr (.inl _) => isClosed_singleton
    | .inr (.inr _) => hW.isClosed_compl
  have hcov' : ⋃ j, g j = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
    by_cases hxW : x ∈ W
    · by_cases hx : (x : ℝ) ∈ endpoints
      · exact ⟨.inr (.inl ⟨x, hx⟩), rfl⟩
      · obtain ⟨i, hi⟩ := hcov x hxW hx
        exact ⟨.inl i, hi⟩
    · exact ⟨.inr (.inr ()), hxW⟩
  obtain ⟨x, hxW, hx⟩ := (dense_iUnion_interior_of_closed hg hcov').inter_open_nonempty W hW hWne
  obtain ⟨j, hj⟩ := mem_iUnion.1 hx
  match j, hj with
  | .inl i, hj => exact ⟨i, x, hxW, hj⟩
  | .inr (.inl e), hj =>
    refine absurd ?_ (not_isOpen_singleton e.val)
    have hsub := interior_subset hj
    rw [mem_singleton_iff] at hsub
    subst hsub
    rw [← subset_interior_iff_isOpen, singleton_subset_iff]
    exact hj
  | .inr (.inr _), hj => exact absurd hxW (interior_subset hj)

/-- Every nonempty open set of the Cantor set contains an endpoint of a deleted interval. -/
theorem exists_mem_endpoints_of_isOpen {W : Set cantorSet} (hW : IsOpen W) (hWne : W.Nonempty) :
    ∃ x ∈ W, (x : ℝ) ∈ endpoints := by
  obtain ⟨x, hx⟩ := hWne
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hW x hx
  obtain ⟨e, he, hlt⟩ := exists_mem_endpoints x.property hε
  refine ⟨⟨e, he.1⟩, hball ?_, he⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
  exact hlt

/-- Every nonempty open set of the Cantor set contains a point that is not an endpoint of a
deleted interval. -/
theorem exists_not_mem_endpoints_of_isOpen {W : Set cantorSet} (hW : IsOpen W)
    (hWne : W.Nonempty) : ∃ x ∈ W, (x : ℝ) ∉ endpoints := by
  by_contra! h
  obtain ⟨i, -⟩ := exists_inter_interior_nonempty (ι := Empty) (f := fun _ ↦ ∅)
    (fun _ ↦ isClosed_empty) hW hWne fun x hx hxe ↦ absurd (h x hx) hxe
  exact i.elim

/-- Every point of the Cantor set is a limit of points that are not endpoints of deleted
intervals. -/
theorem exists_not_mem_endpoints {c : ℝ} (hc : c ∈ cantorSet) {ε : ℝ} (hε : 0 < ε) :
    ∃ f ∈ cantorSet, f ∉ endpoints ∧ |f - c| < ε := by
  obtain ⟨x, hx, hxe⟩ := exists_not_mem_endpoints_of_isOpen (Metric.isOpen_ball (ε := ε))
    ⟨⟨c, hc⟩, Metric.mem_ball_self hε⟩
  refine ⟨x, x.property, hxe, ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] at hx
  exact hx

/-- **The endpoints of the deleted intervals.** The Cantor set contains no interval with more
than one point and has no isolated point; the endpoints of its deleted intervals are countably
many, and both they and the other points of the Cantor set come arbitrarily close to every point of
it. -/
theorem cantorSet_endpoints_structure :
    (∀ a b : ℝ, a < b → ¬Icc a b ⊆ cantorSet) ∧
    (∀ c ∈ cantorSet, ∀ ε > 0, ∃ c' ∈ cantorSet, c' ≠ c ∧ |c' - c| < ε) ∧
    endpoints.Countable ∧
    (∀ c ∈ cantorSet, ∀ ε > 0, ∃ e ∈ endpoints, |e - c| < ε) ∧
    (∀ c ∈ cantorSet, ∀ ε > 0, ∃ f ∈ cantorSet, f ∉ endpoints ∧ |f - c| < ε) :=
  ⟨fun _ _ h ↦ not_Icc_subset_cantorSet h, fun _ hc _ hε ↦ exists_mem_cantorSet_ne hc hε,
    countable_endpoints, fun _ hc _ hε ↦ exists_mem_endpoints hc hε,
    fun _ hc _ hε ↦ exists_not_mem_endpoints hc hε⟩

/-! ### The fan -/

/-- The apex `p = (1 / 2, 1 / 2)` of the fan. -/
noncomputable def apex : ℝ × ℝ := (1 / 2, 1 / 2)

/-- The parameters `(c, y)` of the points of the punctured fan: `c` is a point of the Cantor set,
`0 ≤ y < 1 / 2` is a height, and `y` is rational exactly when `c` is an endpoint of a deleted
interval. -/
def params : Set (ℝ × ℝ) :=
  {q | q.1 ∈ cantorSet ∧ q.2 ∈ Ico (0 : ℝ) (1 / 2) ∧
    (q.1 ∈ endpoints ↔ q.2 ∈ range ((↑) : ℚ → ℝ))}

/-- The point at height `y` of the segment from `(c, 0)` to the apex: `(c (1 - 2y) + y, y)`. -/
def legPoint (q : ℝ × ℝ) : ℝ × ℝ := (q.1 * (1 - 2 * q.2) + q.2, q.2)

/-- The inverse of `legPoint` off the line `y = 1 / 2`: the foot `c = (x - y) / (1 - 2y)` of the
segment through `(x, y)` and the apex, and the height `y`. -/
noncomputable def legParam (z : ℝ × ℝ) : ℝ × ℝ := ((z.1 - z.2) / (1 - 2 * z.2), z.2)

/-- The *punctured Knaster–Kuratowski fan*: over each endpoint `c` of a deleted interval, the
points of the segment from `(c, 0)` to the apex at rational heights below `1 / 2`; over each other
point `c` of the Cantor set, those at irrational heights. -/
def puncturedFan : Set (ℝ × ℝ) := legPoint '' params

/-- The *Knaster–Kuratowski fan*: the punctured fan together with the apex. -/
noncomputable def fan : Set (ℝ × ℝ) := insert apex puncturedFan

/-- `legPoint` is continuous. -/
theorem continuous_legPoint : Continuous legPoint := by
  unfold legPoint
  fun_prop

/-- Off the line `y = 1 / 2`, the denominator `1 - 2y` of `legParam` is nonzero. -/
theorem one_sub_two_mul_ne_zero {y : ℝ} (hy : y ≠ 1 / 2) : 1 - 2 * y ≠ 0 := by
  intro h
  exact hy (by linarith)

/-- `legParam` is continuous off the line `y = 1 / 2`. -/
theorem continuousOn_legParam : ContinuousOn legParam {z | z.2 ≠ 1 / 2} := by
  unfold legParam
  refine ContinuousOn.prodMk ?_ continuous_snd.continuousOn
  exact (continuous_fst.sub continuous_snd).continuousOn.div (by fun_prop)
    fun z hz ↦ one_sub_two_mul_ne_zero hz

/-- `legPoint` keeps the height. -/
@[simp]
theorem legPoint_snd (q : ℝ × ℝ) : (legPoint q).2 = q.2 := rfl

/-- `legParam` keeps the height. -/
@[simp]
theorem legParam_snd (z : ℝ × ℝ) : (legParam z).2 = z.2 := rfl

/-- `legParam` inverts `legPoint` off the line `y = 1 / 2`. -/
theorem legParam_legPoint {q : ℝ × ℝ} (h : q.2 ≠ 1 / 2) : legParam (legPoint q) = q := by
  have := one_sub_two_mul_ne_zero h
  ext
  · simp only [legParam, legPoint]
    rw [add_sub_cancel_right, mul_div_assoc, div_self this, mul_one]
  · rfl

/-- `legPoint` inverts `legParam` off the line `y = 1 / 2`. -/
theorem legPoint_legParam {z : ℝ × ℝ} (h : z.2 ≠ 1 / 2) : legPoint (legParam z) = z := by
  have := one_sub_two_mul_ne_zero h
  ext
  · simp only [legParam, legPoint]
    rw [div_mul_cancel₀ _ this, sub_add_cancel]
  · rfl

/-- Parameters have height below `1 / 2`. -/
theorem snd_lt_of_mem_params {q : ℝ × ℝ} (hq : q ∈ params) : q.2 < 1 / 2 := hq.2.1.2

/-- Parameters are off the line `y = 1 / 2`. -/
theorem snd_ne_of_mem_params {q : ℝ × ℝ} (hq : q ∈ params) : q.2 ≠ 1 / 2 :=
  (snd_lt_of_mem_params hq).ne

/-- Distinct parameters give distinct points. -/
theorem legPoint_injOn : InjOn legPoint params := fun q hq q' hq' h ↦
  calc q = legParam (legPoint q) :=
        (legParam_legPoint (q := q) (snd_ne_of_mem_params hq)).symm
    _ = legParam (legPoint q') := by rw [h]
    _ = q' := legParam_legPoint (q := q') (snd_ne_of_mem_params hq')

/-- A point lies on the punctured fan exactly when it is off the line `y = 1 / 2` and its
parameters lie in `params`. -/
theorem mem_puncturedFan_iff {z : ℝ × ℝ} :
    z ∈ puncturedFan ↔ z.2 ≠ 1 / 2 ∧ legParam z ∈ params := by
  constructor
  · rintro ⟨q, hq, rfl⟩
    have h := snd_ne_of_mem_params hq
    refine ⟨h, ?_⟩
    rw [legParam_legPoint h]
    exact hq
  · rintro ⟨h, hz⟩
    exact ⟨_, hz, legPoint_legParam h⟩

/-- The apex is not a point of the punctured fan. -/
theorem apex_not_mem_puncturedFan : apex ∉ puncturedFan := fun h ↦
  (mem_puncturedFan_iff.1 h).1 (by simp [apex])

/-- Above any height `y < 1 / 2` and within `ε` of it there are rational (if `r`) or irrational
(if `¬r`) heights below `1 / 2`. -/
theorem exists_height_gt (r : Prop) {y : ℝ} (hy : y < 1 / 2) {ε : ℝ} (hε : 0 < ε) :
    ∃ y', (y' ∈ range ((↑) : ℚ → ℝ) ↔ r) ∧ y < y' ∧ y' < 1 / 2 ∧ y' - y < ε := by
  classical
  have hlt : y < min (y + ε) (1 / 2) := lt_min (by linarith) hy
  have hy' : ∃ y', (y' ∈ range ((↑) : ℚ → ℝ) ↔ r) ∧ y < y' ∧ y' < min (y + ε) (1 / 2) := by
    by_cases hr : r
    · obtain ⟨q, h1, h2⟩ := exists_rat_btwn hlt
      exact ⟨q, iff_of_true ⟨q, rfl⟩ hr, h1, h2⟩
    · obtain ⟨y', hirr, h1, h2⟩ := exists_irrational_btwn hlt
      exact ⟨y', iff_of_false hirr hr, h1, h2⟩
  obtain ⟨y', hr, h1, h2⟩ := hy'
  exact ⟨y', hr, h1, h2.trans_le (min_le_right _ _), by linarith [min_le_left (y + ε) (1 / 2)]⟩

/-- Near any point `(c, y)` with `c` in the Cantor set and `0 ≤ y ≤ 1 / 2` there are points
`(c', y')` with `c'` an endpoint (if `b`) or not an endpoint (if `¬b`) of a deleted interval and
`y'` rational (if `r`) or irrational (if `¬r`), with `0 < y' < 1 / 2`. -/
theorem exists_near {c y : ℝ} (hc : c ∈ cantorSet) (hy : y ∈ Icc (0 : ℝ) (1 / 2)) (b r : Prop)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ c' y', c' ∈ cantorSet ∧ (c' ∈ endpoints ↔ b) ∧ (y' ∈ range ((↑) : ℚ → ℝ) ↔ r) ∧
      y' ∈ Ioo (0 : ℝ) (1 / 2) ∧ |c' - c| < ε ∧ |y' - y| < ε := by
  classical
  obtain ⟨y', hr, h1, h2, h3⟩ := exists_height_gt r
    (y := max (y - ε / 2) 0) (max_lt (by linarith [hy.2]) (by norm_num)) (half_pos hε)
  have hc' : ∃ c', c' ∈ cantorSet ∧ (c' ∈ endpoints ↔ b) ∧ |c' - c| < ε := by
    by_cases hb : b
    · obtain ⟨e, he, hlt⟩ := exists_mem_endpoints hc hε
      exact ⟨e, he.1, iff_of_true he hb, hlt⟩
    · obtain ⟨f, hf, hfe, hlt⟩ := exists_not_mem_endpoints hc hε
      exact ⟨f, hf, iff_of_false hfe hb, hlt⟩
  obtain ⟨c', hc', hb, hcc⟩ := hc'
  refine ⟨c', y', hc', hb, hr, ⟨(le_max_right _ _).trans_lt h1, h2⟩, hcc, abs_lt.2 ⟨?_, ?_⟩⟩
  · linarith [le_max_left (y - ε / 2) 0]
  · rcases le_total (y - ε / 2) 0 with h | h
    · rw [max_eq_right h] at h3
      linarith [hy.1]
    · rw [max_eq_left h] at h3
      linarith

/-- The parameters are dense in `C × [0, 1 / 2)`. -/
theorem subset_closure_params : cantorSet ×ˢ Ico (0 : ℝ) (1 / 2) ⊆ closure params := by
  rintro ⟨c, y⟩ ⟨hc, hy⟩
  refine Metric.mem_closure_iff.2 fun ε hε ↦ ?_
  obtain ⟨c', y', hc', hb, hr, hy', hcc, hyy⟩ :=
    exists_near hc (Ico_subset_Icc_self hy) True True hε
  refine ⟨(c', y'), ⟨hc', Ioo_subset_Ico_self hy', by simp_all⟩, ?_⟩
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq, abs_sub_comm c, abs_sub_comm y]
  exact max_lt hcc hyy

end KnasterKuratowski

/-- The Knaster–Kuratowski fan, as a subspace of the plane. -/
abbrev KnasterKuratowskiFan : Type := KnasterKuratowski.fan

/-- The punctured Knaster–Kuratowski fan (the fan without its apex), as a subspace of the
plane. -/
abbrev PuncturedKnasterKuratowskiFan : Type := KnasterKuratowski.puncturedFan

namespace KnasterKuratowski

/-- The punctured fan is homeomorphic to its set of parameters: `(x, y) ↦ legParam (x, y)`. -/
noncomputable def paramsHomeomorph : PuncturedKnasterKuratowskiFan ≃ₜ params where
  toFun z := ⟨legParam z, (mem_puncturedFan_iff.1 z.property).2⟩
  invFun q := ⟨legPoint q, mem_image_of_mem _ q.property⟩
  left_inv z := Subtype.ext (legPoint_legParam (mem_puncturedFan_iff.1 z.property).1)
  right_inv q := Subtype.ext (legParam_legPoint (snd_ne_of_mem_params q.property))
  continuous_toFun := (continuousOn_legParam.comp_continuous continuous_subtypeVal
    fun z ↦ (mem_puncturedFan_iff.1 z.property).1).subtype_mk _
  continuous_invFun := (continuous_legPoint.comp continuous_subtypeVal).subtype_mk _

/-! ### The Knaster–Kuratowski lemma -/

/-- **The Knaster–Kuratowski lemma.** A clopen set of parameters that contains a parameter
`(c, y)` contains every parameter `(c, y')` over the same point `c` of the Cantor set.

Write `A'` and `B'` for the clopen set and its complement, and `Z = cl A' ∩ cl B'` (closures in
the plane). No parameter lies in `Z`, but every point of `C × [0, 1 / 2)` lies in `cl A' ∪ cl B'`,
since the parameters are dense there. If `(c, y₁) ∈ A'` and `(c, y₂) ∈ B'`, then for every `c'` of
the Cantor set near `c` the segment from `(c', y₁)` to `(c', y₂)` meets both closures, so it meets
`Z`, at a rational height `r` when `c'` is not an endpoint. By Baire category in the Cantor set
some closed set `{c' : (c', r) ∈ Z}` has interior near `c`, and that interior contains an endpoint
`e`; but then `(e, r)` is a parameter in `Z`. -/
theorem mem_of_isClopen {A : Set params} (hA : IsClopen A) {a b : params}
    (hab : a.val.1 = b.val.1) (ha : a ∈ A) : b ∈ A := by
  by_contra hb
  obtain ⟨U, hU, hUA⟩ := isOpen_induced_iff.1 hA.isOpen
  obtain ⟨V, hV, hVA⟩ := isOpen_induced_iff.1 hA.compl.isOpen
  set A' : Set (ℝ × ℝ) := (↑) '' A
  set B' : Set (ℝ × ℝ) := (↑) '' Aᶜ
  have hUsub : U ∩ params ⊆ A' := fun z ⟨hzU, hz⟩ ↦
    ⟨⟨z, hz⟩, by rw [← hUA]; exact hzU, rfl⟩
  have hVsub : V ∩ params ⊆ B' := fun z ⟨hzV, hz⟩ ↦
    ⟨⟨z, hz⟩, by rw [← hVA]; exact hzV, rfl⟩
  have hUB : ∀ z ∈ U, z ∉ closure B' := fun z hzU hz ↦ by
    obtain ⟨w, hwU, ⟨t, ht, rfl⟩⟩ := mem_closure_iff.1 hz U hU hzU
    exact ht (by rw [← hUA]; exact hwU)
  have hVA' : ∀ z ∈ V, z ∉ closure A' := fun z hzV hz ↦ by
    obtain ⟨w, hwV, ⟨t, ht, rfl⟩⟩ := mem_closure_iff.1 hz V hV hzV
    exact (by rw [← hVA]; exact hwV : t ∈ Aᶜ) ht
  have hS : ∀ z ∈ params, z ∈ closure A' → z ∈ closure B' → False := fun z hz hzA hzB ↦ by
    by_cases h : (⟨z, hz⟩ : params) ∈ A
    · exact hUB z (by rw [← hUA] at h; exact h) hzB
    · have h' : (⟨z, hz⟩ : params) ∈ Aᶜ := h
      rw [← hVA] at h'
      exact hVA' z h' hzA
  have hTU : ∀ z ∈ cantorSet ×ˢ Ico (0 : ℝ) (1 / 2), z ∈ U → z ∈ closure A' := fun z hz hzU ↦
    closure_mono hUsub (hU.inter_closure ⟨hzU, subset_closure_params hz⟩)
  have hTV : ∀ z ∈ cantorSet ×ˢ Ico (0 : ℝ) (1 / 2), z ∈ V → z ∈ closure B' := fun z hz hzV ↦
    closure_mono hVsub (hV.inter_closure ⟨hzV, subset_closure_params hz⟩)
  have hAB : A' ∪ B' = params := by
    rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
  have hT : ∀ z ∈ cantorSet ×ˢ Ico (0 : ℝ) (1 / 2), z ∈ closure A' ∪ closure B' := fun z hz ↦ by
    rw [← closure_union, hAB]
    exact subset_closure_params hz
  have haU : a.val ∈ U := by rw [← hUA] at ha; exact ha
  have hbV : b.val ∈ V := by
    have hb' : b ∈ Aᶜ := hb
    rw [← hVA] at hb'
    exact hb'
  obtain ⟨ε₁, hε₁, h₁⟩ := Metric.isOpen_iff.1 hU _ haU
  obtain ⟨ε₂, hε₂, h₂⟩ := Metric.isOpen_iff.1 hV _ hbV
  set c := a.val.1
  set y₁ := a.val.2
  set y₂ := b.val.2
  have hy₁ : y₁ ∈ Ico (0 : ℝ) (1 / 2) := a.property.2.1
  have hy₂ : y₂ ∈ Ico (0 : ℝ) (1 / 2) := b.property.2.1
  have hseg : uIcc y₁ y₂ ⊆ Ico (0 : ℝ) (1 / 2) := ordConnected_Ico.uIcc_subset hy₁ hy₂
  -- Near `c`, every segment from height `y₁` to height `y₂` meets `Z`.
  have key : ∀ c' ∈ cantorSet, |c' - c| < min ε₁ ε₂ →
      ∃ y ∈ uIcc y₁ y₂, (c', y) ∈ closure A' ∧ (c', y) ∈ closure B' := by
    intro c' hc' hcc
    have hA1 : (c', y₁) ∈ closure A' := by
      refine hTU _ ⟨hc', hy₁⟩ (h₁ ?_)
      rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_self, abs_zero,
        max_eq_left (abs_nonneg _)]
      exact hcc.trans_le (min_le_left _ _)
    have hB2 : (c', y₂) ∈ closure B' := by
      refine hTV _ ⟨hc', hy₂⟩ (h₂ ?_)
      rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_self, abs_zero,
        max_eq_left (abs_nonneg _), ← hab]
      exact hcc.trans_le (min_le_right _ _)
    have hpre : IsPreconnected ((fun y ↦ (c', y)) '' uIcc y₁ y₂) :=
      isPreconnected_uIcc.image _ (by fun_prop)
    obtain ⟨_, ⟨y, hy, rfl⟩, hz⟩ := isPreconnected_closed_iff.1 hpre _ _ isClosed_closure
      isClosed_closure (fun _ ⟨y, hy, hz⟩ ↦ hz ▸ hT _ ⟨hc', hseg hy⟩)
      ⟨_, ⟨y₁, left_mem_uIcc, rfl⟩, hA1⟩ ⟨_, ⟨y₂, right_mem_uIcc, rfl⟩, hB2⟩
    exact ⟨y, hy, hz⟩
  -- Baire category in the Cantor set.
  let Z : ℚ → Set cantorSet := fun r ↦ (fun x : cantorSet ↦ ((x : ℝ), (r : ℝ))) ⁻¹'
    (closure A' ∩ closure B' ∩ (univ ×ˢ uIcc y₁ y₂))
  have hZ : ∀ r, IsClosed (Z r) := fun r ↦
    ((isClosed_closure.inter isClosed_closure).inter (isClosed_univ.prod isClosed_uIcc)).preimage
      (by fun_prop)
  let W : Set cantorSet := (↑) ⁻¹' Metric.ball c (min ε₁ ε₂)
  have hW : IsOpen W := Metric.isOpen_ball.preimage continuous_subtypeVal
  have hcW : (⟨c, a.property.1⟩ : cantorSet) ∈ W := Metric.mem_ball_self (lt_min hε₁ hε₂)
  have hcov : ∀ x ∈ W, (x : ℝ) ∉ endpoints → ∃ r, x ∈ Z r := by
    intro x hx hxe
    have hx' : dist (x : ℝ) c < min ε₁ ε₂ := hx
    obtain ⟨y, hy, hA, hB⟩ := key x x.property (by rwa [Real.dist_eq] at hx')
    have hrat : y ∈ range ((↑) : ℚ → ℝ) := by
      by_contra hy'
      exact hS ((x : ℝ), y) ⟨x.property, hseg hy, iff_of_false hxe hy'⟩ hA hB
    obtain ⟨r, rfl⟩ := hrat
    exact ⟨r, ⟨hA, hB⟩, mem_univ _, hy⟩
  obtain ⟨r, hr⟩ := exists_inter_interior_nonempty hZ hW ⟨_, hcW⟩ hcov
  obtain ⟨x, ⟨-, hxZ⟩, hxe⟩ := exists_mem_endpoints_of_isOpen (hW.inter isOpen_interior) hr
  obtain ⟨⟨hA, hB⟩, -, hy⟩ := interior_subset hxZ
  exact hS _ ⟨x.property, hseg hy, iff_of_true hxe ⟨r, rfl⟩⟩ hA hB

end KnasterKuratowski


namespace KnasterKuratowski

/-! ### Points of the fan -/

/-- An endpoint of a deleted interval, fixed once and for all. -/
noncomputable def someEndpoint : ℝ := (exists_mem_endpoints zero_mem_cantorSet one_pos).choose

/-- `someEndpoint` is an endpoint of a deleted interval. -/
theorem someEndpoint_mem : someEndpoint ∈ endpoints :=
  (exists_mem_endpoints zero_mem_cantorSet one_pos).choose_spec.1

/-- The parameter `(e, 0)` at the foot of the segment over the endpoint `someEndpoint`. -/
noncomputable def baseParam : params :=
  ⟨(someEndpoint, 0), someEndpoint_mem.1, ⟨le_rfl, by norm_num⟩,
    iff_of_true someEndpoint_mem ⟨0, by simp⟩⟩

/-- There are parameters. -/
instance : Nonempty params := ⟨baseParam⟩

/-- The point at height `y` over `c ∈ [0, 1]` is within `1 / 2 - y` of the apex. -/
theorem dist_legPoint_apex_le {c y : ℝ} (hc : c ∈ Icc (0 : ℝ) 1) (hy : y ≤ 1 / 2) :
    dist (legPoint (c, y)) apex ≤ 1 / 2 - y := by
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  simp only [legPoint, apex]
  refine max_le ?_ ?_
  · have h : c * (1 - 2 * y) + y - 1 / 2 = (c - 1 / 2) * (1 - 2 * y) := by ring
    have hc' : |c - 1 / 2| ≤ 1 / 2 := abs_le.2 ⟨by linarith [hc.1], by linarith [hc.2]⟩
    rw [h, abs_mul, abs_of_nonneg (by linarith : (0 : ℝ) ≤ 1 - 2 * y)]
    nlinarith [abs_nonneg (c - 1 / 2)]
  · rw [abs_of_nonpos (by linarith)]
    linarith

/-- Above every parameter `(c, y)` there are parameters `(c, y')` with `y < y'` arbitrarily
close to `y`. -/
theorem exists_mem_params_gt {q : ℝ × ℝ} (hq : q ∈ params) {ε : ℝ} (hε : 0 < ε) :
    ∃ y', (q.1, y') ∈ params ∧ q.2 < y' ∧ y' - q.2 < ε := by
  obtain ⟨y', hr, h1, h2, h3⟩ := exists_height_gt (q.1 ∈ endpoints) (snd_lt_of_mem_params hq) hε
  exact ⟨y', ⟨hq.1, ⟨hq.2.1.1.trans h1.le, h2⟩, hr.symm⟩, h1, h3⟩

/-- No parameter is isolated. -/
theorem not_isOpen_singleton_params (q : params) : ¬IsOpen ({q} : Set params) := by
  intro h
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 h q rfl
  obtain ⟨y', hy', h1, h2⟩ := exists_mem_params_gt q.property hε
  have hmem : (⟨(q.val.1, y'), hy'⟩ : params) ∈ Metric.ball q ε := by
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_self,
      abs_zero, max_eq_right (abs_nonneg _), abs_of_pos (by linarith)]
    exact h2
  have heq := congrArg (fun z : params ↦ z.val.2) (mem_singleton_iff.1 (hball hmem))
  exact h1.ne' heq

/-- The set of parameters is not discrete. -/
theorem not_discreteTopology_params : ¬DiscreteTopology params := fun _ ↦
  not_isOpen_singleton_params baseParam (isOpen_discrete _)

/-- The apex, as a point of the fan. -/
noncomputable def apexPt : KnasterKuratowskiFan := ⟨apex, mem_insert _ _⟩

/-- The point of the fan with given parameters. -/
def toFan (q : params) : KnasterKuratowskiFan :=
  ⟨legPoint q, mem_insert_of_mem _ (mem_image_of_mem _ q.property)⟩

/-- `toFan` is continuous. -/
theorem continuous_toFan : Continuous toFan :=
  (continuous_legPoint.comp continuous_subtypeVal).subtype_mk _

/-- `toFan` is an embedding: the punctured fan is a subspace of the fan. -/
theorem isEmbedding_toFan : IsEmbedding toFan := by
  have h : IsEmbedding (((↑) : PuncturedKnasterKuratowskiFan → ℝ × ℝ) ∘ paramsHomeomorph.symm) :=
    IsEmbedding.subtypeVal.comp paramsHomeomorph.symm.isEmbedding
  exact (IsEmbedding.subtypeVal.of_comp_iff (f := toFan)).1 h

/-- The points of the fan with parameters are those other than the apex. -/
theorem range_toFan : range toFan = {apexPt}ᶜ := by
  ext z
  constructor
  · rintro ⟨q, rfl⟩ h
    have h' : legPoint q.val = apex := congrArg Subtype.val h
    exact apex_not_mem_puncturedFan (h' ▸ mem_image_of_mem _ q.property)
  · intro hz
    rcases z.property with h | ⟨q, hq, h⟩
    · exact absurd (Subtype.ext h) hz
    · exact ⟨⟨q, hq⟩, Subtype.ext h⟩

/-- The fan without its apex is open in the fan. -/
theorem isOpen_range_toFan : IsOpen (range toFan) := by
  rw [range_toFan]
  exact isClosed_singleton.isOpen_compl

/-- Every parameter `(c, y)` has parameters `(c, y')` over the same point whose points are
arbitrarily close to the apex. -/
theorem exists_toFan_near_apex (q : params) {ε : ℝ} (hε : 0 < ε) :
    ∃ q' : params, q'.val.1 = q.val.1 ∧ dist (toFan q') apexPt < ε := by
  have hy₀ : max q.val.2 (1 / 2 - ε / 2) < 1 / 2 :=
    max_lt (snd_lt_of_mem_params q.property) (by linarith)
  obtain ⟨y', hr, h1, h2, -⟩ := exists_height_gt (q.val.1 ∈ endpoints) hy₀ one_pos
  refine ⟨⟨(q.val.1, y'), q.property.1,
    ⟨q.property.2.1.1.trans ((le_max_left _ _).trans h1.le), h2⟩, hr.symm⟩, rfl, ?_⟩
  rw [Subtype.dist_eq]
  calc dist (legPoint (q.val.1, y')) apex ≤ 1 / 2 - y' :=
        dist_legPoint_apex_le (cantorSet_subset_unitInterval q.property.1) h2.le
    _ < ε := by linarith [le_max_right q.val.2 (1 / 2 - ε / 2)]

/-- The fan without its apex is dense in the fan. -/
theorem denseRange_toFan : DenseRange toFan := by
  refine Metric.denseRange_iff.2 fun z ε hε ↦ ?_
  by_cases hz : z = apexPt
  · obtain ⟨q, -, hq⟩ := exists_toFan_near_apex baseParam hε
    exact ⟨q, by rw [hz, dist_comm]; exact hq⟩
  · obtain ⟨q, rfl⟩ : z ∈ range toFan := by rw [range_toFan]; exact hz
    exact ⟨q, by rw [dist_self]; exact hε⟩

/-! ### Connectedness -/

/-- A clopen set of the fan containing the apex is the whole fan. -/
theorem eq_univ_of_isClopen {s : Set KnasterKuratowskiFan} (hs : IsClopen s) (h : apexPt ∈ s) :
    s = univ := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hs.isOpen apexPt h
  have hA : IsClopen (toFan ⁻¹' s) := hs.preimage continuous_toFan
  have hall : ∀ q, toFan q ∈ s := fun q ↦ by
    obtain ⟨q', hq', hd⟩ := exists_toFan_near_apex q hε
    exact mem_of_isClopen hA hq' (hball hd)
  refine eq_univ_of_forall fun z ↦ ?_
  by_cases hz : z = apexPt
  · exact hz ▸ h
  · obtain ⟨q, rfl⟩ : z ∈ range toFan := by rw [range_toFan]; exact hz
    exact hall q

/-! ### Total disconnectedness -/

/-- The set of parameters is totally disconnected. -/
instance : TotallyDisconnectedSpace params := by
  refine ⟨fun t _ ht x hx y hy ↦ ?_⟩
  let f : params → cantorSet := fun q ↦ ⟨q.val.1, q.property.1⟩
  have hf : Continuous f := (continuous_fst.comp continuous_subtypeVal).subtype_mk _
  have hsub := isTotallyDisconnected_of_totallyDisconnectedSpace _ _ subset_rfl
    (ht.image f hf.continuousOn)
  have hc : ∀ z ∈ t, z.val.1 = x.val.1 := fun z hz ↦
    congrArg Subtype.val (hsub (mem_image_of_mem f hz) (mem_image_of_mem f hx))
  have hh : IsPreconnected ((fun z : params ↦ z.val.2) '' t) :=
    ht.image _ (continuous_snd.comp continuous_subtypeVal).continuousOn
  have key : ∀ u ∈ t, ∀ v ∈ t, ¬u.val.2 < v.val.2 := by
    intro u hu v hv hlt
    have hI := hh.Icc_subset (mem_image_of_mem _ hu) (mem_image_of_mem _ hv)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
    obtain ⟨w, hw, hw1, hw2⟩ := exists_irrational_btwn hlt
    obtain ⟨z₁, hz₁, hz₁e⟩ := hI ⟨hq1.le, hq2.le⟩
    obtain ⟨z₂, hz₂, hz₂e⟩ := hI ⟨hw1.le, hw2.le⟩
    have h₁ := z₁.property.2.2
    have h₂ := z₂.property.2.2
    have e₁ : z₁.val.2 = q := hz₁e
    have e₂ : z₂.val.2 = w := hz₂e
    rw [hc z₁ hz₁, e₁] at h₁
    rw [hc z₂ hz₂, e₂] at h₂
    exact hw (h₂.1 (h₁.2 ⟨q, rfl⟩))
  exact Subtype.ext (Prod.ext (hc y hy).symm
    (le_antisymm (not_lt.1 (key y hy x hx)) (not_lt.1 (key x hx y hy))))

/-- Removing the apex leaves a totally disconnected set. -/
theorem isTotallyDisconnected_compl_apexPt :
    IsTotallyDisconnected ({apexPt}ᶜ : Set KnasterKuratowskiFan) := by
  rw [← range_toFan, isEmbedding_toFan.isTotallyDisconnected_range]
  infer_instance

/-- The set of parameters is not totally separated: no clopen set separates `(e, 0)` from
`(e, 1 / 4)`. -/
theorem not_totallySeparatedSpace_params : ¬TotallySeparatedSpace params := by
  intro h
  have he := someEndpoint_mem
  let b : params := ⟨(someEndpoint, 1 / 4), he.1, ⟨by norm_num, by norm_num⟩,
    iff_of_true he ⟨1 / 4, by norm_num⟩⟩
  have hne : baseParam ≠ b := fun hab ↦ by
    have := congrArg (fun z : params ↦ z.val.2) hab
    norm_num [baseParam, b] at this
  obtain ⟨U, hU, ha, hb⟩ := totallySeparatedSpace_iff_exists_isClopen.1 h hne
  exact hb (mem_of_isClopen hU (a := baseParam) rfl ha)

/-! ### Paths -/

/-- A ball of the unit interval is preconnected. -/
theorem isPreconnected_ball_unitInterval (t : unitInterval) (ε : ℝ) :
    IsPreconnected (Metric.ball t ε) := by
  have h : ((↑) : unitInterval → ℝ) '' Metric.ball t ε = Icc 0 1 ∩ Metric.ball (t : ℝ) ε := by
    ext x
    constructor
    · rintro ⟨s, hs, rfl⟩
      exact ⟨s.property, hs⟩
    · rintro ⟨hx, hx'⟩
      exact ⟨⟨x, hx⟩, hx', rfl⟩
  rw [← IsInducing.subtypeVal.isPreconnected_image, h, Real.ball_eq_Ioo]
  exact (ordConnected_Icc.inter ordConnected_Ioo).isPreconnected

end KnasterKuratowski

/-- A T₁ space that becomes totally disconnected when one point is removed is totally path
disconnected: along a path, the set of times at which it is at a point other than the removed
one is open (near such a time the path stays in the totally disconnected part) and closed. -/
theorem totallyPathDisconnectedSpace_of_isTotallyDisconnected_compl {X : Type*}
    [TopologicalSpace X] [T1Space X] (p : X) (h : IsTotallyDisconnected ({p}ᶜ : Set X)) :
    TotallyPathDisconnectedSpace X := by
  have claim : ∀ {x y : X} (γ : Path x y) (t₀ : unitInterval), γ t₀ ≠ p → ∀ t, γ t = γ t₀ := by
    intro x y γ t₀ ht₀
    set S := γ ⁻¹' {γ t₀}
    have hSc : IsClosed S := isClosed_singleton.preimage γ.continuous
    have hSo : IsOpen S := by
      refine Metric.isOpen_iff.2 fun t ht ↦ ?_
      have ht' : γ t = γ t₀ := ht
      have hO : IsOpen (γ ⁻¹' {p}ᶜ) := isClosed_singleton.isOpen_compl.preimage γ.continuous
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO t (by rw [mem_preimage, ht']; exact ht₀)
      refine ⟨ε, hε, fun s hs ↦ ?_⟩
      have hsub := h (γ '' Metric.ball t ε) (image_subset_iff.2 hball)
        ((KnasterKuratowski.isPreconnected_ball_unitInterval t ε).image _
          γ.continuous.continuousOn)
      exact (hsub (mem_image_of_mem _ hs) (mem_image_of_mem _ (Metric.mem_ball_self hε))).trans ht'
    have hS := (isClopen_iff.1 ⟨hSc, hSo⟩).resolve_left (Nonempty.ne_empty ⟨t₀, rfl⟩)
    exact fun t ↦ (hS ▸ mem_univ t : t ∈ S)
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  by_cases hx : x = p
  · by_cases hy : y = p
    · rw [hx, hy]
    · have := claim γ 1 (by simpa using hy) 0
      simpa using this
  · have := claim γ 0 (by simpa using hx) 1
    simpa using this.symm

namespace KnasterKuratowski

/-! ### Baire category -/

/-- The *generic* parameters: `(c, y)` with `c` in the Cantor set but not an endpoint and `y` an
irrational in `(0, 1 / 2)`. -/
def generic : Set (ℝ × ℝ) :=
  {q | q.1 ∈ cantorSet ∧ q.1 ∉ endpoints ∧ Irrational q.2 ∧ q.2 ∈ Ioo (0 : ℝ) (1 / 2)}

/-- The *missing* points `(c, y)` with `c` in the Cantor set but not an endpoint and `y` a
rational in `(0, 1 / 2)`: none of them is a parameter. -/
def missing : Set (ℝ × ℝ) :=
  {q | q.1 ∈ cantorSet ∧ q.1 ∉ endpoints ∧ q.2 ∈ range ((↑) : ℚ → ℝ) ∧
    q.2 ∈ Ioo (0 : ℝ) (1 / 2)}

/-- Generic parameters are parameters. -/
theorem generic_subset_params : generic ⊆ params := by
  rintro q ⟨h1, h2, h3, h4⟩
  exact ⟨h1, Ioo_subset_Ico_self h4, iff_of_false h2 h3⟩

/-- No missing point is a parameter. -/
theorem disjoint_params_missing : Disjoint params missing := by
  refine disjoint_left.2 ?_
  rintro q ⟨-, -, h⟩ ⟨-, h2, h3, -⟩
  exact h2 (h.2 h3)

/-- The generic parameters form a `G_δ` set of the plane. -/
theorem isGδ_generic : IsGδ generic := by
  have h : generic = Prod.fst ⁻¹' (cantorSet ∩ endpointsᶜ) ∩
      Prod.snd ⁻¹' ({y | Irrational y} ∩ Ioo 0 (1 / 2)) := by
    ext q
    simp [generic, and_assoc]
  rw [h]
  exact ((isClosed_cantorSet.isGδ.inter countable_endpoints.isGδ_compl).preimage
    continuous_fst).inter ((IsGδ.setOfPred_irrational.inter isOpen_Ioo.isGδ).preimage
    continuous_snd)

/-- Near every point of `C × [0, 1 / 2]` there are generic parameters and missing points. -/
theorem exists_near_mem {k : ℝ × ℝ} (hk : k ∈ cantorSet ×ˢ Icc (0 : ℝ) (1 / 2)) (b r : Prop)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ g : ℝ × ℝ, g.1 ∈ cantorSet ∧ (g.1 ∈ endpoints ↔ b) ∧ (g.2 ∈ range ((↑) : ℚ → ℝ) ↔ r) ∧
      g.2 ∈ Ioo (0 : ℝ) (1 / 2) ∧ dist g k < ε := by
  obtain ⟨c', y', hc', hb, hr, hy', hcc, hyy⟩ := exists_near hk.1 hk.2 b r hε
  refine ⟨(c', y'), hc', hb, hr, hy', ?_⟩
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  exact max_lt hcc hyy

end KnasterKuratowski

namespace KnasterKuratowski

/-- The set of parameters is a Baire space: the generic parameters form a dense subspace, a
`G_δ` of the plane and so completely metrizable. -/
instance : BaireSpace params := by
  have : PolishSpace generic := isGδ_generic.polishSpace
  refine baireSpace_of_isInducing_of_denseRange
    (IsEmbedding.inclusion generic_subset_params).isInducing ?_
  refine Metric.denseRange_iff.2 fun x ε hε ↦ ?_
  obtain ⟨g, h1, h2, h3, h4, h5⟩ := exists_near_mem
    ⟨x.property.1, Ico_subset_Icc_self x.property.2.1⟩ False False hε
  refine ⟨⟨g, h1, fun h ↦ h2.1 h, fun h ↦ h3.1 h, h4⟩, ?_⟩
  rw [dist_comm]
  exact h5

/-- The fan is a Baire space: the punctured fan is a dense open Baire subspace. -/
theorem _root_.TopologyByExample.KnasterKuratowskiFan.baireSpace :
    BaireSpace KnasterKuratowskiFan := by
  have : BaireSpace (range toFan) := isEmbedding_toFan.toHomeomorph.symm.isOpenEmbedding.baireSpace
  exact baireSpace_of_isOpen_of_dense isOpen_range_toFan denseRange_toFan

/-! ### σ-compactness -/

/-- **No closed `F_σ` set lies between the generic parameters and the complement of the missing
points.** Within the compact set `C × [0, 1 / 2]`, both the generic parameters and the complement
of such an `F_σ` would be dense `G_δ` sets, and they are disjoint. -/
theorem not_exists_isClosed_cover :
    ¬∃ F : ℕ → Set (ℝ × ℝ), (∀ n, IsClosed (F n)) ∧ generic ⊆ ⋃ n, F n ∧
      Disjoint (⋃ n, F n) missing := by
  rintro ⟨F, hF, hG, hH⟩
  set K := cantorSet ×ˢ Icc (0 : ℝ) (1 / 2)
  have : CompactSpace K := isCompact_iff_compactSpace.1 (isCompact_cantorSet.prod isCompact_Icc)
  have : Nonempty K := ⟨⟨(0, 0), zero_mem_cantorSet, by norm_num⟩⟩
  have h₁ : IsGδ (((↑) : K → ℝ × ℝ) ⁻¹' generic) := isGδ_generic.preimage continuous_subtypeVal
  have h₂ : IsGδ (((↑) : K → ℝ × ℝ) ⁻¹' (⋃ n, F n)ᶜ) := by
    refine IsGδ.preimage continuous_subtypeVal ?_
    rw [compl_iUnion]
    exact .iInter_of_isOpen fun n ↦ (hF n).isOpen_compl
  have d₁ : Dense (((↑) : K → ℝ × ℝ) ⁻¹' generic) := by
    refine Metric.dense_iff.2 fun k ε hε ↦ ?_
    obtain ⟨g, h1, h2, h3, h4, h5⟩ := exists_near_mem k.property False False hε
    exact ⟨⟨g, h1, Ioo_subset_Icc_self h4⟩, h5, h1, fun h ↦ h2.1 h, fun h ↦ h3.1 h, h4⟩
  have d₂ : Dense (((↑) : K → ℝ × ℝ) ⁻¹' (⋃ n, F n)ᶜ) := by
    refine Metric.dense_iff.2 fun k ε hε ↦ ?_
    obtain ⟨g, h1, h2, h3, h4, h5⟩ := exists_near_mem k.property False True hε
    exact ⟨⟨g, h1, Ioo_subset_Icc_self h4⟩, h5,
      fun hg ↦ disjoint_left.1 hH hg ⟨h1, fun h ↦ h2.1 h, h3.2 trivial, h4⟩⟩
  obtain ⟨k, hk₁, hk₂⟩ := (d₁.inter_of_Gδ h₁ h₂ d₂).nonempty
  exact hk₂ (hG hk₁)

/-- The set of parameters is not σ-compact. -/
theorem not_sigmaCompactSpace_params : ¬SigmaCompactSpace params := by
  intro _
  refine not_exists_isClosed_cover ⟨fun n ↦ (↑) '' compactCovering params n,
    fun n ↦ ((isCompact_compactCovering params n).image continuous_subtypeVal).isClosed, ?_, ?_⟩
  · intro g hg
    obtain ⟨n, hn⟩ := mem_iUnion.1
      ((iUnion_compactCovering params).symm ▸ mem_univ (⟨g, generic_subset_params hg⟩ : params))
    exact mem_iUnion.2 ⟨n, _, hn, rfl⟩
  · refine disjoint_params_missing.mono_left (iUnion_subset fun n ↦ ?_)
    rintro _ ⟨q, -, rfl⟩
    exact q.property

/-! ### Complete metrizability -/

/-- The set of parameters is not completely metrizable: the parameters over an endpoint `e` form a
closed, countable subspace without isolated points. -/
theorem not_isCompletelyMetrizableSpace_params : ¬IsCompletelyMetrizableSpace params := by
  intro _
  set e := someEndpoint
  let L : Set params := {q | q.val.1 = e}
  have hL : IsClosed L := isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
  have : IsCompletelyMetrizableSpace L := hL.isCompletelyMetrizableSpace
  have hrat : ∀ q : L, ∃ r : ℚ, (r : ℝ) = q.val.val.2 := fun q ↦
    (q.val.property.2.2).1 (q.property ▸ someEndpoint_mem)
  choose f hf using hrat
  have : Countable L := Function.Injective.countable (f := f) fun q q' h ↦ by
    refine Subtype.ext (Subtype.ext (Prod.ext (q.property.trans q'.property.symm) ?_))
    rw [← hf q, ← hf q', h]
  have : Nonempty L := ⟨⟨baseParam, rfl⟩⟩
  obtain ⟨x, hx⟩ :=
    (hasIsolatedPoint_of_countable_of_not_isMeagre_univ not_isMeagre_univ_of_baireSpace :
      HasIsolatedPoint L).exists_isOpen_singleton
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hx x rfl
  obtain ⟨y', hy', h1, h2⟩ := exists_mem_params_gt x.val.property hε
  let z : L := ⟨⟨(x.val.val.1, y'), hy'⟩, x.property⟩
  have hz : z ∈ Metric.ball x ε := by
    rw [Metric.mem_ball, Subtype.dist_eq, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq,
      Real.dist_eq, sub_self, abs_zero, max_eq_right (abs_nonneg _), abs_of_pos (by linarith)]
    exact h2
  have heq := congrArg (fun w : L ↦ w.val.val.2) (mem_singleton_iff.1 (hball hz))
  exact h1.ne' heq

end KnasterKuratowski

open KnasterKuratowski

namespace KnasterKuratowskiFan

/-- The fan is nonempty: it contains the apex. -/
instance : Nonempty KnasterKuratowskiFan := ⟨apexPt⟩

/-- **The Knaster–Kuratowski fan is connected.** -/
theorem preconnectedSpace : PreconnectedSpace KnasterKuratowskiFan := by
  refine preconnectedSpace_iff_clopen.2 fun s hs ↦ ?_
  by_cases h : apexPt ∈ s
  · exact Or.inr (eq_univ_of_isClopen hs h)
  · exact Or.inl (compl_univ_iff.1 (eq_univ_of_isClopen hs.compl h))

/-- The apex is a dispersion point: removing it leaves a totally disconnected space. -/
theorem totallyDisconnectedSpace_compl_apex :
    TotallyDisconnectedSpace ({apexPt}ᶜ : Set KnasterKuratowskiFan) :=
  totallyDisconnectedSpace_subtype_iff.2 isTotallyDisconnected_compl_apexPt

/-- The Knaster–Kuratowski fan is totally path disconnected. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace KnasterKuratowskiFan :=
  totallyPathDisconnectedSpace_of_isTotallyDisconnected_compl apexPt
    isTotallyDisconnected_compl_apexPt

/-- The Knaster–Kuratowski fan is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace KnasterKuratowskiFan := by
  intro _
  have : LocallyConnectedSpace (range toFan) := isOpen_range_toFan.locallyConnectedSpace
  have : LocallyConnectedSpace params :=
    (Homeomorph.locallyConnectedSpace_iff isEmbedding_toFan.toHomeomorph).2 inferInstance
  exact not_locallyConnectedSpace_of_not_discreteTopology not_discreteTopology_params
    inferInstance

/-- The Knaster–Kuratowski fan is not σ-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace KnasterKuratowskiFan := by
  intro _
  refine not_exists_isClosed_cover ⟨fun n ↦ legPoint ⁻¹'
      (((↑) : KnasterKuratowskiFan → ℝ × ℝ) '' compactCovering KnasterKuratowskiFan n),
    fun n ↦ ((isCompact_compactCovering _ n).image continuous_subtypeVal).isClosed.preimage
      continuous_legPoint, ?_, ?_⟩
  · intro g hg
    obtain ⟨n, hn⟩ := mem_iUnion.1 ((iUnion_compactCovering KnasterKuratowskiFan).symm ▸
      mem_univ (toFan ⟨g, generic_subset_params hg⟩))
    exact mem_iUnion.2 ⟨n, _, hn, rfl⟩
  · refine disjoint_left.2 fun h hh hm ↦ ?_
    obtain ⟨n, z, -, hz⟩ := mem_iUnion.1 hh
    have hy : h.2 ≠ 1 / 2 := hm.2.2.2.2.ne
    rcases z.property with h' | h'
    · exact hy (by rw [← legPoint_snd h, ← hz, h']; simp [apex])
    · rw [hz, mem_puncturedFan_iff, legParam_legPoint hy] at h'
      exact disjoint_left.1 disjoint_params_missing h'.2 hm

/-- The Knaster–Kuratowski fan is not completely metrizable. -/
theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace KnasterKuratowskiFan := by
  intro _
  have : IsCompletelyMetrizableSpace (range toFan) := isOpen_range_toFan.isCompletelyMetrizableSpace
  exact not_isCompletelyMetrizableSpace_params
    isEmbedding_toFan.toHomeomorph.isClosedEmbedding.IsCompletelyMetrizableSpace

/-- The Knaster–Kuratowski fan is of second category in itself. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set KnasterKuratowskiFan) :=
  have := KnasterKuratowskiFan.baireSpace
  not_isMeagre_univ_of_baireSpace

end KnasterKuratowskiFan

namespace PuncturedKnasterKuratowskiFan

/-- The punctured fan is nonempty. -/
instance : Nonempty PuncturedKnasterKuratowskiFan := ⟨paramsHomeomorph.symm baseParam⟩

/-- The punctured fan is totally disconnected. -/
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace PuncturedKnasterKuratowskiFan :=
  paramsHomeomorph.symm.totallyDisconnectedSpace

/-- The punctured fan is not totally separated. -/
theorem not_totallySeparatedSpace : ¬TotallySeparatedSpace PuncturedKnasterKuratowskiFan :=
  fun _ ↦ not_totallySeparatedSpace_params
    (totallySeparatedSpace_of_injective paramsHomeomorph.symm.continuous
      paramsHomeomorph.symm.injective)

/-- The punctured fan is not σ-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace PuncturedKnasterKuratowskiFan := fun h ↦
  not_sigmaCompactSpace_params ((Homeomorph.sigmaCompactSpace_iff paramsHomeomorph).1 h)

/-- The punctured fan is not completely metrizable. -/
theorem not_isCompletelyMetrizableSpace :
    ¬IsCompletelyMetrizableSpace PuncturedKnasterKuratowskiFan := fun _ ↦
  not_isCompletelyMetrizableSpace_params
    paramsHomeomorph.symm.isClosedEmbedding.IsCompletelyMetrizableSpace

/-- The punctured fan is a Baire space. -/
theorem baireSpace : BaireSpace PuncturedKnasterKuratowskiFan :=
  paramsHomeomorph.isOpenEmbedding.baireSpace

/-- The punctured fan is of second category in itself. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set PuncturedKnasterKuratowskiFan) :=
  have := baireSpace
  not_isMeagre_univ_of_baireSpace


/-- **The quasi-components of the punctured fan are its legs.** A clopen set of the punctured fan
contains one point and not another exactly when the two points lie on different segments through
the apex, that is, when the feet `(x - y) / (1 - 2y)` of those segments differ. -/
theorem exists_isClopen_iff {x y : PuncturedKnasterKuratowskiFan} :
    (∃ U : Set PuncturedKnasterKuratowskiFan, IsClopen U ∧ x ∈ U ∧ y ∉ U) ↔
      (legParam x).1 ≠ (legParam y).1 := by
  constructor
  · rintro ⟨U, hU, hx, hy⟩ h
    have hU' : IsClopen (paramsHomeomorph.symm ⁻¹' U) :=
      hU.preimage paramsHomeomorph.symm.continuous
    have := mem_of_isClopen hU' (a := paramsHomeomorph x) (b := paramsHomeomorph y) h
      (by simpa using hx)
    exact hy (by simpa using this)
  · intro h
    have : TotallySeparatedSpace cantorSet := totallySeparatedSpace_of_injective
      cantorSetHomeomorphNatToBool.continuous cantorSetHomeomorphNatToBool.injective
    let f : PuncturedKnasterKuratowskiFan → cantorSet := fun z ↦
      ⟨(paramsHomeomorph z).val.1, (paramsHomeomorph z).property.1⟩
    have hf : Continuous f :=
      ((continuous_fst.comp continuous_subtypeVal).comp paramsHomeomorph.continuous).subtype_mk _
    have hne : f x ≠ f y := fun e ↦ h (congrArg Subtype.val e)
    obtain ⟨V, hV, hxV, hyV⟩ := totallySeparatedSpace_iff_exists_isClopen.1 this hne
    exact ⟨f ⁻¹' V, hV.preimage hf, hxV, hyV⟩

end PuncturedKnasterKuratowskiFan

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.PolishInterlace
section _Consolidated_002

/-!
# Interlaced compact and open intervals

At the right endpoint of a closed interval, two sequences of intervals accumulate
from the right. The closed intervals together with the original interval form
a compact set. The open intervals lie in its complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped Pointwise

namespace TopologyByExample.PolishInterlace

/-- The scales of the blocks. -/
def scale (n : ℕ) : ℝ := (1 / 8 : ℝ) ^ n

/-- The convergent sequence of scales together with its limit. -/
def T := insert 0 (range scale)

/-- The compact part, including the original interval. -/
def K := Icc (-1 : ℝ) 0 ∪ T * Icc 1 2

/-- A compact set of blocks for the intervening open intervals. -/
def F := T * Icc (3 : ℝ) 5

/-- The interlaced set of real numbers. -/
def S := K ∪ (interior F ∩ Ioi 0)

/-- The interlaced intervals with the real subspace topology. -/
abbrev Space := ↥S

private theorem scale_pos (n : ℕ) : 0 < scale n := by
  unfold scale
  positivity

private theorem scale_tendsto : Tendsto scale atTop (𝓝 0) :=
  tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)

private theorem compact_T : IsCompact T := scale_tendsto.isCompact_insert_range

/-- The compact part of the construction is compact as a union of compact sets. -/
theorem hc : IsCompact K := isCompact_Icc.union (compact_T.mul isCompact_Icc)

private theorem compact_F : IsCompact F := compact_T.mul isCompact_Icc

/-- The compact part lies in the space. -/
theorem hK : K ⊆ S := subset_union_left

/-- The initial interval is contained in the space. -/
theorem hneg : Icc (-1 : ℝ) 0 ⊆ S := subset_union_left.trans hK

private theorem block_subset (n : ℕ) (a b : ℝ) :
    Icc (scale n * a) (scale n * b) ⊆ T * Icc a b := by
  rw [← image_mul_left_Icc' (scale_pos n)]
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨_, Or.inr (mem_range_self n), _, hx, rfl⟩

private theorem block_bounds {x a b : ℝ} (hx : x ∈ T * Icc a b) (hp : x ≠ 0) :
    ∃ n, x ∈ Icc (scale n * a) (scale n * b) := by
  obtain ⟨t, ht, u, hu, rfl⟩ := hx
  rcases ht with rfl | ⟨n, rfl⟩
  · exact (hp (zero_mul u)).elim
  exact ⟨n, mul_le_mul_of_nonneg_left hu.1 (scale_pos n).le,
    mul_le_mul_of_nonneg_left hu.2 (scale_pos n).le⟩

private theorem separate {x : ℝ} (hx : x ∈ K) (hp : 0 < x) : x ∉ F := by
  intro hf
  obtain ⟨n, hn, hn'⟩ := block_bounds (Or.resolve_left hx fun h ↦ hp.not_ge h.2) hp.ne'
  obtain ⟨m, hm, hm'⟩ := block_bounds hf hp.ne'
  rcases le_or_gt m n with h | h
  · have he : scale n ≤ scale m := pow_le_pow_of_le_one (by norm_num) (by norm_num) h
    linarith [scale_pos m]
  · have he : scale m ≤ scale (n + 1) :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) h
    rw [show scale (n + 1) = scale n * (1 / 8) by exact pow_succ _ _] at he
    linarith [scale_pos n]

/-- Each positive point of the compact part has a relative neighbourhood in it. -/
theorem ho : ∀ x ∈ K, 0 < x → ∃ ε > 0, ∀ y ∈ S, |y - x| < ε → y ∈ K := by
  intro x hx hp
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp
    (compact_F.isClosed.isOpen_compl.mem_nhds (separate hx hp))
  refine ⟨ε, hε, fun y hy hd ↦ Or.resolve_right hy fun h ↦ ?_⟩
  exact he (show y ∈ Metric.ball x ε by rwa [Metric.mem_ball, Real.dist_eq]) (interior_subset h.1)

/-- Positive points of the compact part occur arbitrarily close to zero. -/
theorem hk : ∀ ε > 0, ∃ x ∈ K, x ∈ Ioo 0 ε := by
  intro ε hε
  obtain ⟨n, hn⟩ := (scale_tendsto.eventually (gt_mem_nhds hε)).exists
  exact ⟨scale n, Or.inr ⟨_, Or.inr (mem_range_self n), 1, by simp, mul_one _⟩, scale_pos n, hn⟩

/-- The intervening open intervals also accumulate at zero. -/
theorem hq : ∀ ε > 0, ∃ x ∈ S, x ∈ Ioo 0 ε ∧ x ∉ K := by
  intro ε hε
  obtain ⟨n, hn⟩ := (scale_tendsto.eventually (gt_mem_nhds (show 0 < ε / 4 by positivity))).exists
  have hp := scale_pos n
  have hi : scale n * 4 ∈ interior F :=
    mem_interior_iff_mem_nhds.mpr
      (mem_of_superset (Ioo_mem_nhds (show scale n * 3 < scale n * 4 by linarith)
        (show scale n * 4 < scale n * 5 by linarith))
        (Ioo_subset_Icc_self.trans (block_subset n 3 5)))
  have hpos : 0 < scale n * 4 := by positivity
  refine ⟨_, Or.inr ⟨hi, hpos⟩, ⟨hpos, ?_⟩, fun h ↦ separate h hpos (interior_subset hi)⟩
  change scale n < ε / 4 at hn
  linarith

private theorem open_part : IsOpen (interior F ∩ Ioi 0) := isOpen_interior.inter isOpen_Ioi

private theorem neighbourhood {x : ℝ} (hx : x ∈ S) (hn : x ∉ K) : S ∈ 𝓝 x :=
  mem_of_superset (open_part.mem_nhds (Or.resolve_left hx hn)) subset_union_right

/-- Every point outside the compact part has a left interval in the space. -/
theorem hl {δ : ℝ} : ∀ x ∈ S, x ∈ Ioo 0 δ → x ∉ K → ∃ a, a < x ∧ Icc a x ⊆ S := by
  intro x hx _ hn
  obtain ⟨l, u, ⟨hl, hu⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (neighbourhood hx hn)
  obtain ⟨a, ha, hax⟩ := exists_between hl
  exact ⟨a, hax, fun _ h ↦ hs ⟨ha.trans_le h.1, h.2.trans_lt hu⟩⟩

/-- Every point outside the compact part is approached from the right. -/
theorem hr {δ : ℝ} : ∀ x ∈ S, x ∈ Ioo 0 δ → x ∉ K →
    ∀ ε > 0, ∃ y ∈ S, y ∈ Ioo x (x + ε) := by
  intro x hx _ hn ε hε
  obtain ⟨l, u, ⟨hl, hu⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (neighbourhood hx hn)
  obtain ⟨y, hy, hy'⟩ := exists_between (lt_min hu (lt_add_of_pos_right x hε))
  exact ⟨y, hs ⟨hl.trans hy, hy'.trans_le (min_le_left _ _)⟩, hy, hy'.trans_le (min_le_right _ _)⟩

/-- The left endpoint belongs to the space. -/
theorem nonempty : Nonempty Space := ⟨⟨-1, hneg (by simp)⟩⟩

/-- The inclusion is an embedding. -/
theorem embeddableInRealLine : EmbeddableInRealLine Space :=
  ⟨Subtype.val, IsEmbedding.subtypeVal⟩

/-- A closed set and an open set together form a Gδ subspace of the real line. -/
theorem completelyMetrizable : IsCompletelyMetrizableSpace Space :=
  (hc.isClosed.isGδ.union open_part.isGδ).isCompletelyMetrizableSpace

/-- The open part of the space is σ-compact, as is the whole space. -/
theorem sigmaCompact : SigmaCompactSpace Space := by
  have := open_part.locallyCompactSpace
  obtain ⟨L, hl, he⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr
    (inferInstance : SigmaCompactSpace ↥(interior F ∩ Ioi 0))
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  refine ⟨fun n ↦ K ∪ L n, fun n ↦ hc.union (hl n), ?_⟩
  rw [← union_iUnion, he]
  rfl

/-- The initial interval is nondegenerate and connected. -/
theorem not_totallyDisconnected : ¬ TotallyDisconnectedSpace Space := by
  intro h
  have ht := totallyDisconnectedSpace_subtype_iff.mp h _ hneg isPreconnected_Icc
  exact (show (-1 : ℝ) ≠ 0 by norm_num)
    (ht (show (-1 : ℝ) ∈ Icc (-1) 0 by simp) (show (0 : ℝ) ∈ Icc (-1) 0 by simp))

private theorem interval_through {x : ℝ} (hx : x ∈ S) :
    ∃ a b : ℝ, a < b ∧ x ∈ Icc a b ∧ Icc a b ⊆ S := by
  by_cases he : x = 0
  · exact ⟨-1, 0, by norm_num, by simp [he], hneg⟩
  rcases hx with (h | h) | h
  · exact ⟨-1, 0, by norm_num, h, hneg⟩
  · obtain ⟨n, hn⟩ := block_bounds h he
    exact ⟨_, _, by linarith [scale_pos n], hn,
      (block_subset n 1 2).trans (subset_union_right.trans hK)⟩
  · obtain ⟨l, u, ⟨hl, hu⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (open_part.mem_nhds h)
    obtain ⟨a, ha, hax⟩ := exists_between hl
    exact ⟨a, x, hax, ⟨hax.le, le_rfl⟩,
      fun _ hy ↦ Or.inr (hs ⟨ha.trans_le hy.1, hy.2.trans_lt hu⟩)⟩

/-- Every point belongs to a nondegenerate interval in the subspace. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨a, b, hab, hxab, hs⟩ := interval_through x.property
  let A := (Subtype.val : Space → ℝ) ⁻¹' Icc a b
  have he : Subtype.val '' A = Icc a b := image_preimage_eq_of_subset (by
    rwa [Subtype.range_val])
  have ha : IsPreconnected A :=
    IsInducing.subtypeVal.isPreconnected_image.mp (he.symm ▸ isPreconnected_Icc)
  have hsub := ha.subset_isClopen ⟨isClosed_singleton, hx⟩ ⟨x, hxab, rfl⟩
  have hsing : Icc a b ⊆ {x.val} := by
    rw [← he]
    exact (image_mono hsub).trans image_singleton.subset
  exact hab.ne ((mem_singleton_iff.mp (hsing (left_mem_Icc.mpr hab.le))).trans
    (mem_singleton_iff.mp (hsing (right_mem_Icc.mpr hab.le))).symm)

/-- Points inside the initial interval have a compact neighbourhood. -/
theorem not_nowhereLocallyCompact : ¬ NowhereLocallyCompactSpace Space := by
  intro h
  let A := (Subtype.val : Space → ℝ) ⁻¹' Icc (-1) 0
  have he : Subtype.val '' A = Icc (-1) 0 := image_preimage_eq_of_subset (by
    rw [Subtype.range_val]
    exact hneg)
  have ha : IsCompact A := IsInducing.subtypeVal.isCompact_iff.mpr (he.symm ▸ isCompact_Icc)
  let x : Space := ⟨-1 / 2, hneg (by constructor <;> norm_num)⟩
  have hx : x ∈ interior A :=
    mem_interior_iff_mem_nhds.mpr (continuous_subtypeVal.continuousAt.preimage_mem_nhds
      (Icc_mem_nhds (show (-1 : ℝ) < x.val by norm_num [x]) (show x.val < 0 by norm_num [x])))
  exact (h.out A ha ▸ hx : x ∈ (∅ : Set Space))

end TopologyByExample.PolishInterlace

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.PolishInterlaceOrder
section _Consolidated_003

/-!
# An obstruction to orderability near an accumulation of intervals

Suppose a real subspace contains an interval ending at zero. On the right of zero
a compact part and its complement accumulate, and the compact part is relatively
open there. In a compatible order a first point of the compact part after a point
of the complement would need an immediate predecessor. A left interval and
accumulation from the right at that predecessor make this impossible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.PolishInterlace

variable {S K : Set ℝ} {δ : ℝ} {X : Type*} [TopologicalSpace X] [LinearOrder X]
  [OrderTopology X] {f : S → X}

private theorem between (hf : IsOpenEmbedding f) {a b y : S}
    (hs : Icc a.val b.val ⊆ S) (h : f y ∈ Icc (f a) (f b)) (hab : a.val ≤ b.val) :
    y.val ∈ Icc a.val b.val := by
  let T : Set S := Subtype.val ⁻¹' Icc a.val b.val
  have hc : IsPreconnected T := by
    unfold T
    rw [← IsInducing.subtypeVal.isPreconnected_image,
      image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact hs)]
    exact isPreconnected_Icc
  have ha : a ∈ T := left_mem_Icc.mpr hab
  have hb : b ∈ T := right_mem_Icc.mpr hab
  obtain ⟨z, hz, he⟩ := (hc.image f hf.continuous.continuousOn).Icc_subset
    (mem_image_of_mem f ha) (mem_image_of_mem f hb) h
  rwa [← hf.injective he]

omit [LinearOrder X] [OrderTopology X] in
private theorem open_radius (hf : IsOpenEmbedding f) {U : Set X} (hu : IsOpen U)
    {x : S} (hx : f x ∈ U) :
    ∃ ε > 0, ∀ y : S, |y.val - x.val| < ε → f y ∈ U := by
  obtain ⟨ε, he, hsub⟩ := Metric.mem_nhds_iff.mp ((hu.preimage hf.continuous).mem_nhds hx)
  exact ⟨ε, he, fun y hy ↦ hsub (show y ∈ Metric.ball x ε by
    rwa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq])⟩

private theorem no_jump (hf : IsOpenEmbedding f) {x : S}
    (hl : ∃ a, a < x.val ∧ Icc a x.val ⊆ S)
    (hr : ∀ ε > 0, ∃ y ∈ S, y ∈ Ioo x.val (x.val + ε))
    {p : X} (hp : f x < p) : ∃ z, f x < z ∧ z < p := by
  by_contra h
  have hmax {z : X} (hz : z < p) : z ≤ f x := le_of_not_gt fun h' ↦ h ⟨z, h', hz⟩
  obtain ⟨l, hlx, hs⟩ := hl
  obtain ⟨ε, he, he'⟩ := open_radius hf isOpen_Iio hp
  obtain ⟨a, ha, hax⟩ := exists_between (max_lt hlx (sub_lt_self x.val he))
  let u : S := ⟨a, hs ⟨le_trans (le_max_left _ _) ha.le, hax.le⟩⟩
  have hux : u.val < x.val := hax
  have hu : f u < p := he' u (abs_lt.mpr ⟨by
    have := (max_lt_iff.mp ha).2
    change -ε < a - x.val
    linarith, (sub_neg.mpr hux).trans he⟩)
  have hlt := lt_of_le_of_ne (hmax hu) (fun e ↦ hux.ne (congrArg Subtype.val (hf.injective e)))
  obtain ⟨r, hr', hsub⟩ := open_radius hf isOpen_Ioo
    (show f x ∈ Ioo (f u) p from ⟨hlt, hp⟩)
  obtain ⟨y, hy, hxy, hyr⟩ := hr r hr'
  let v : S := ⟨y, hy⟩
  have hv := hsub v (show |y - x.val| < r by rw [abs_of_pos (sub_pos.mpr hxy)]; linarith)
  have hm := between hf
    (show Icc u.val x.val ⊆ S from (Icc_subset_Icc_left (max_lt_iff.mp ha).1.le).trans hs)
    (show f v ∈ Icc (f u) (f x) from ⟨hv.1.le, hmax hv.2⟩) hux.le
  exact hxy.not_ge hm.2

private theorem first_after {C : Set X} (hc : IsCompact C) {q c : X} (hq : q ∉ C)
    (hc' : c ∈ C) (hqc : q < c) (ho : ∀ p ∈ C, p ∈ Icc q c → C ∈ 𝓝 p) :
    ∃ b ∈ Icc q c, b ∉ C ∧ ∃ p, b < p ∧ ¬∃ z, b < z ∧ z < p := by
  obtain ⟨p, hp⟩ := (hc.inter_right isClosed_Ici).exists_isLeast ⟨c, hc', hqc.le⟩
  have hpc := hp.2 (show c ∈ C ∩ Ici q from ⟨hc', hqc.le⟩)
  have hqp := lt_of_le_of_ne (show q ≤ p from hp.1.2) (fun e ↦ hq (e.symm ▸ hp.1.1))
  have hn : ∀ b ∈ Ico q p, b ∉ C := fun b hb h ↦ hb.2.not_ge (hp.2 ⟨h, hb.1⟩)
  have hn' : ¬IsLUB (Ico q p) p := by
    intro h
    obtain ⟨b, hb, hb'⟩ := mem_closure_iff_nhds.mp (h.mem_closure ⟨q, le_rfl, hqp⟩)
      C (ho p hp.1.1 ⟨hqp.le, hpc⟩)
    exact hn b hb' hb
  have h : ¬∀ b ∈ upperBounds (Ico q p), p ≤ b :=
    fun h ↦ hn' ⟨fun _ hz ↦ hz.2.le, h⟩
  push Not at h
  obtain ⟨b, hb, hbp⟩ := h
  have hqb := hb (show q ∈ Ico q p from ⟨le_rfl, hqp⟩)
  refine ⟨b, ⟨hqb, hbp.le.trans hpc⟩, hn b ⟨hqb, hbp⟩, p, hbp, ?_⟩
  rintro ⟨z, hz, hz'⟩
  exact hz.not_ge (hb ⟨hqb.trans hz.le, hz'⟩)

variable (hδ : 0 < δ) (hneg : Icc (-1) 0 ⊆ S) (hK : K ⊆ S) (hc : IsCompact K)
  (ho : ∀ x ∈ K, 0 < x → ∃ ε > 0, ∀ y ∈ S, |y - x| < ε → y ∈ K)
  (hk : ∀ ε > 0, ∃ x ∈ K, x ∈ Ioo 0 ε)
  (hq : ∀ ε > 0, ∃ x ∈ S, x ∈ Ioo 0 ε ∧ x ∉ K)
  (hl : ∀ x ∈ S, x ∈ Ioo 0 δ → x ∉ K → ∃ a, a < x ∧ Icc a x ⊆ S)
  (hr : ∀ x ∈ S, x ∈ Ioo 0 δ → x ∉ K → ∀ ε > 0, ∃ y ∈ S, y ∈ Ioo x (x + ε))

include hδ hneg hK hc ho hk hq hl hr

private theorem obstruction (hf : IsOpenEmbedding f) {m o : S} (hm : m.val = -1)
    (hz : o.val = 0) (hmo : f m < f o) : False := by
  have hpos {x : S} (hx : 0 < x.val) (h : f m < f x) : f o < f x := by
    refine lt_of_not_ge fun h' ↦ ?_
    have ht := between hf (a := m) (b := o) (y := x) (by rwa [hm, hz])
      ⟨h.le, h'⟩ (by rw [hm, hz]; exact neg_one_lt_zero.le)
    exact hx.not_ge (ht.2.trans_eq hz)
  let U : Set S := Subtype.val ⁻¹' Ioo (-1) δ
  have hu : IsOpen U := isOpen_Ioo.preimage continuous_subtypeVal
  have hu' : o ∈ U := by
    change o.val ∈ Ioo (-1) δ
    rw [hz]
    exact ⟨neg_one_lt_zero, hδ⟩
  obtain ⟨V, hv, hv', hov, hvu⟩ := exists_isOpen_ordConnected_mem_subset
    (hf.isOpenMap U hu) (mem_image_of_mem f hu')
  obtain ⟨ε, he, he'⟩ := open_radius hf (hv.inter isOpen_Ioi)
    (show f o ∈ V ∩ Ioi (f m) from ⟨hov, hmo⟩)
  obtain ⟨c, hck, hc0, hce⟩ := hk ε he
  let w : S := ⟨c, hK hck⟩
  have hw := he' w (by rw [hz, sub_zero, abs_of_pos (show 0 < w.val from hc0)]; exact hce)
  have how : f o < f w := hpos hc0 hw.2
  obtain ⟨r, hr', hr''⟩ := open_radius hf isOpen_Ioo
    (show f o ∈ Ioo (f m) (f w) from ⟨hmo, how⟩)
  obtain ⟨q, hqs, ⟨hq0, hqr⟩, hqk⟩ := hq r hr'
  let u : S := ⟨q, hqs⟩
  have hu' := hr'' u (by rw [hz, sub_zero, abs_of_pos (show 0 < u.val from hq0)]; exact hqr)
  have hou : f o < f u := hpos hq0 hu'.1
  have hloc (p : X) (hp : p ∈ Icc (f u) (f w)) : ∃ z : S, f z = p ∧ z.val ∈ Ioo 0 δ := by
    have hop := hou.trans_le hp.1
    obtain ⟨z, hzU, rfl⟩ := hvu (hv'.out hov hw.1 (show p ∈ Icc (f o) (f w) from
      ⟨hop.le, hp.2⟩))
    refine ⟨z, rfl, ?_, hzU.2⟩
    by_contra! hn
    have hsub : Icc m.val z.val ⊆ S := by
      rw [hm]
      exact (Icc_subset_Icc_right hn).trans hneg
    have hmz : m.val < z.val := by rw [hm]; exact hzU.1
    have hz' := between hf hsub (show f o ∈ Icc (f m) (f z) from ⟨hmo.le, hop.le⟩) hmz.le
    exact hop.ne (congrArg f (Subtype.ext (le_antisymm hz'.2 (hn.trans_eq hz.symm))))
  let C : Set S := Subtype.val ⁻¹' K
  have hcomp : IsCompact C := by
    unfold C
    rw [Subtype.isCompact_iff, image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact hK)]
    exact hc
  have hq' : f u ∉ f '' C := by
    rintro ⟨z, hzC, hzu⟩
    exact hqk (show u ∈ C from hf.injective hzu ▸ hzC)
  have hopen : ∀ p ∈ f '' C, p ∈ Icc (f u) (f w) → f '' C ∈ 𝓝 p := by
    rintro _ ⟨z, hzC, rfl⟩ hp
    obtain ⟨v, hvz, hv0⟩ := hloc _ hp
    obtain ⟨a, ha, ha'⟩ := ho z.val hzC (show 0 < z.val from hf.injective hvz ▸ hv0.1)
    apply hf.isOpenMap.image_mem_nhds
    refine Metric.mem_nhds_iff.mpr ⟨a, ha, fun y hy ↦ ha' y y.property ?_⟩
    rwa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] at hy
  obtain ⟨b, hb, hbc, p, hbp, hn⟩ := first_after (hcomp.image hf.continuous) hq'
    (mem_image_of_mem f (show w ∈ C from hck)) hu'.2 hopen
  obtain ⟨z, rfl, hz'⟩ := hloc b hb
  have hzk : z.val ∉ K := fun h ↦ hbc (mem_image_of_mem f (show z ∈ C from h))
  exact hn (no_jump hf (hl z z.property hz' hzk) (hr z z.property hz' hzk) hbp)

private theorem no_embedding (hf : IsOpenEmbedding f) : False := by
  let m : S := ⟨-1, hneg (left_mem_Icc.mpr neg_one_lt_zero.le)⟩
  let o : S := ⟨0, hneg (right_mem_Icc.mpr neg_one_lt_zero.le)⟩
  have hne : f m ≠ f o := fun h ↦ neg_one_lt_zero.ne (congrArg Subtype.val (hf.injective h))
  rcases lt_or_gt_of_ne hne with h | h
  · exact obstruction hδ hneg hK hc ho hk hq hl hr hf rfl rfl h
  · exact obstruction (X := Xᵒᵈ) (m := m) (o := o) hδ hneg hK hc ho hk hq hl hr hf rfl rfl h

/-- Interlacing a compact subset and its complement near the right end of an interval
under the given one-sided hypotheses obstructs a compatible linear order even after
adjoining an arbitrary disjoint summand. -/
theorem sum_not_linearlyOrderable {Y : Type*} [TopologicalSpace Y] :
    ¬∃ o : LinearOrder (S ⊕ Y), @OrderTopology (S ⊕ Y) _ o.toPreorder := by
  rintro ⟨o, ht⟩
  exact @no_embedding S K δ (S ⊕ Y) _ o ht Sum.inl hδ hneg hK hc ho hk hq hl hr .inl

end TopologyByExample.PolishInterlace

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.PolishInterlaceExamples
section _Consolidated_004

/-!
# Nonorderable sums with the interlaced intervals

Adding Baire space, with or without an isolated point, preserves the
obstruction to a compatible linear order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.PolishInterlace

/-- Adding Baire space gives a nonorderable sum. -/
theorem not_orderable_baire :
    ¬∃ o : LinearOrder (Space ⊕ (ℕ → ℕ)), @OrderTopology (Space ⊕ (ℕ → ℕ)) _ o.toPreorder :=
  sum_not_linearlyOrderable zero_lt_one hneg hK hc ho hk hq hl hr

/-- The sum is still nonorderable after adding an isolated point. -/
theorem not_orderable_point :
    ¬∃ o : LinearOrder ((Space ⊕ (ℕ → ℕ)) ⊕ Unit),
      @OrderTopology ((Space ⊕ (ℕ → ℕ)) ⊕ Unit) _ o.toPreorder := by
  intro h
  exact sum_not_linearlyOrderable zero_lt_one hneg hK hc ho hk hq hl hr
    ((Homeomorph.linearlyOrderable_iff (Homeomorph.sumAssoc Space (ℕ → ℕ) Unit)).mp h)

end TopologyByExample.PolishInterlace

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.PolishLineGap
section _Consolidated_005

/-!
# The line with a sequence of positive points deleted

Delete the reciprocals of the positive integers, keeping their limit. The
result is a dense, completely metrizable and σ-compact subspace of the real
line which fails local compactness at zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PolishLineGap

/-- The deleted points. -/
noncomputable def puncture (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- The line with the reciprocals of the positive integers removed. -/
abbrev Space := ↥((range puncture)ᶜ)

/-- Each deleted point lies to the right of zero. -/
theorem puncture_pos (n : ℕ) : 0 < puncture n := by
  unfold puncture
  positivity

/-- The deleted points converge to zero. -/
theorem tendsto_puncture : Tendsto puncture atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

/-- Zero is retained. -/
theorem zero_mem : (0 : ℝ) ∈ (range puncture)ᶜ := by
  rintro ⟨n, h⟩
  exact (puncture_pos n).ne' h

/-- The space contains zero. -/
theorem nonempty : Nonempty Space := ⟨⟨0, zero_mem⟩⟩

/-- The complement of the convergent sequence together with its limit is open. -/
theorem isOpen_off_zero : IsOpen (insert 0 (range puncture))ᶜ :=
  tendsto_puncture.isCompact_insert_range.isClosed.isOpen_compl

/-- Apart from zero, each surviving point is interior in the real line. -/
theorem mem_interior {x : ℝ} (hx : x ∈ (range puncture)ᶜ) (hne : x ≠ 0) :
    x ∈ interior (range puncture)ᶜ :=
  mem_interior_iff_mem_nhds.mpr (mem_of_superset
    (isOpen_off_zero.mem_nhds (show x ∈ (insert 0 (range puncture))ᶜ from
      fun h ↦ h.elim hne hx)) (compl_subset_compl.mpr (subset_insert _ _)))

/-- The inclusion is an embedding. -/
theorem embeddableInRealLine : EmbeddableInRealLine Space :=
  ⟨Subtype.val, IsEmbedding.subtypeVal⟩

/-- The deleted set is countable, so the remaining subspace is completely metrizable. -/
theorem completelyMetrizable : IsCompletelyMetrizableSpace Space :=
  (countable_range puncture).isGδ_compl.isCompletelyMetrizableSpace

/-- An open subspace of the line together with a single point is σ-compact. -/
theorem sigmaCompact : SigmaCompactSpace Space := by
  have := isOpen_off_zero.locallyCompactSpace
  obtain ⟨K, hk, he⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr
    (inferInstance : SigmaCompactSpace ↥((insert 0 (range puncture))ᶜ))
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  refine ⟨fun n ↦ insert 0 (K n), fun n ↦ (hk n).insert _, ?_⟩
  ext x
  have hx := Set.ext_iff.mp he x
  simp only [mem_iUnion, mem_insert_iff, mem_compl_iff] at hx ⊢
  by_cases h : x = 0
  · subst x
    exact iff_of_true ⟨0, Or.inl rfl⟩ zero_mem
  · simpa [h] using hx

/-- Even after deleting one additional point the remaining set is dense. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨U, ho, he⟩ := isOpen_induced_iff.mp hx
  have hxU : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U from he.symm ▸ mem_singleton x
  obtain ⟨y, hy, hne⟩ := ((countable_range puncture).insert x.val).dense_compl ℝ
    |>.inter_open_nonempty U ho ⟨x.val, hxU⟩
  let z : Space := ⟨y, fun hm ↦ hne (Or.inr hm)⟩
  have hz : z ∈ Subtype.val ⁻¹' U := hy
  rw [he] at hz
  exact hne (Or.inl (congrArg Subtype.val (mem_singleton_iff.mp hz)))

/-- A dense locally compact subspace would be open, but the deleted points
converge to a point of the subspace. -/
theorem not_locallyCompact : ¬ LocallyCompactSpace Space := by
  intro h
  have ho := isOpen_range_of_isDenseInducing
    ((countable_range puncture).dense_compl ℝ).isDenseInducing_val
  rw [Subtype.range_coe] at ho
  obtain ⟨n, hn⟩ := (tendsto_puncture.eventually (ho.mem_nhds zero_mem)).exists
  exact hn (mem_range_self n)

/-- The entire negative ray survives. -/
theorem not_totallyDisconnected : ¬ TotallyDisconnectedSpace Space := by
  intro h
  have hs : Iic (0 : ℝ) ⊆ (range puncture)ᶜ := by
    rintro _ hx ⟨n, rfl⟩
    exact (puncture_pos n).not_ge hx
  have ht := totallyDisconnectedSpace_subtype_iff.mp h _ hs isPreconnected_Iic
  exact (show (-1 : ℝ) ≠ 0 by norm_num)
    (ht (show (-1 : ℝ) ∈ Iic 0 by simp) (show (0 : ℝ) ∈ Iic 0 from le_rfl))

end TopologyByExample.PolishLineGap

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.PolishLineGapCompact
section _Consolidated_006

/-!
# A real line with gaps and a compact summand

Suppose that each point of a dense subset of the line has a nontrivial interval
immediately to its left in the subset. In any compatible linear order no such point
can be adjacent to a compact summand, since the interval would have to absorb nearby
points from the right as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.PolishLineGap

variable {s : Set ℝ}

private theorem larger_point (hd : Dense s) {x : s} {U : Set s} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ y ∈ U, x.val < y.val := by
  obtain ⟨V, hv, hvu⟩ := isOpen_induced_iff.mp hu
  rw [← hvu] at hx ⊢
  obtain ⟨l, r, ⟨hl, hr⟩, hsub⟩ :=
    mem_nhds_iff_exists_Ioo_subset.mp (hv.mem_nhds (show x.val ∈ V from hx))
  obtain ⟨y, hy, hxy, hyr⟩ := hd.exists_between hr
  exact ⟨⟨y, hy⟩, hsub ⟨hl.trans hxy, hyr⟩, hxy⟩

private theorem no_last_before {Y : Type*} [TopologicalSpace Y] [LinearOrder Y]
    [OrderTopology Y] (hd : Dense s) (hl : ∀ x ∈ s, ∃ a, a < x ∧ Icc a x ⊆ s)
    {f : s → Y} (hf : Continuous f) (hi : Function.Injective f)
    {p : Y} (hp : p ∉ range f) {x : s} (hx : f x < p)
    (hmax : f x ∈ upperBounds (range f ∩ Iic p)) : False := by
  obtain ⟨a, ha, hs⟩ := hl x x.property
  let u : s := ⟨a, hs (left_mem_Icc.mpr ha.le)⟩
  let T : Set s := Subtype.val ⁻¹' Icc a x.val
  have hu : u ∈ T := left_mem_Icc.mpr ha.le
  have ht : x ∈ T := right_mem_Icc.mpr ha.le
  have hc : IsPreconnected T := by
    unfold T
    rw [← IsInducing.subtypeVal.isPreconnected_image,
      image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact hs)]
    exact isPreconnected_Icc
  have hc' := hc.image f hf.continuousOn
  have h1 := mem_image_of_mem f hu
  have h2 := mem_image_of_mem f ht
  have hle : f u ≤ p := by
    refine le_of_not_gt fun h ↦ hp ?_
    exact image_subset_range _ _ (hc'.Icc_subset h2 h1 ⟨hx.le, h.le⟩)
  have hlt : f u < f x := lt_of_le_of_ne (hmax ⟨mem_range_self u, hle⟩)
    (fun h ↦ ha.ne (congrArg Subtype.val (hi h)))
  obtain ⟨y, hy, hxy⟩ := larger_point hd (isOpen_Ioo.preimage hf)
    (show x ∈ f ⁻¹' Ioo (f u) p from ⟨hlt, hx⟩)
  obtain ⟨z, hz, hzy⟩ := hc'.Icc_subset h1 h2
    (show f y ∈ Icc (f u) (f x) from ⟨hy.1.le, hmax ⟨mem_range_self y, hy.2.le⟩⟩)
  exact hxy.not_ge ((hi hzy) ▸ (show z.val ≤ x.val from hz.2))

private theorem no_complement_above {Y : Type*} [TopologicalSpace Y] [LinearOrder Y]
    [OrderTopology Y] (hd : Dense s) (hl : ∀ x ∈ s, ∃ a, a < x ∧ Icc a x ⊆ s)
    {f : s → Y} (hf : Continuous f) (hi : Function.Injective f)
    (hc : IsClosed (range f)) (hk : IsCompact (range f)ᶜ)
    {x y : Y} (hx : x ∈ range f) (hy : y ∉ range f) (hxy : x ≤ y) : False := by
  obtain ⟨p, hp⟩ := (hk.inter_right isClosed_Ici).exists_isLeast ⟨y, hy, hxy⟩
  have hn : p ∉ range f := hp.1.1
  have hx' : x ∈ range f ∩ Iic p := ⟨hx, hp.1.2⟩
  have hlub : IsLUB (range f ∩ Iic p) p := by
    refine ⟨fun _ h ↦ h.2, ?_⟩
    intro b hb
    by_contra! h
    have hmem : b ∈ range f := by
      by_contra hnot
      exact h.not_ge (hp.2 ⟨hnot, hb hx'⟩)
    obtain ⟨z, rfl⟩ := hmem
    exact no_last_before hd hl hf hi hn h hb
  exact hn (hlub.mem_of_isClosed ⟨x, hx'⟩ (hc.inter isClosed_Iic)).1

private theorem compact_complement_empty {Y : Type*} [TopologicalSpace Y] [LinearOrder Y]
    [OrderTopology Y] (hd : Dense s) (hl : ∀ x ∈ s, ∃ a, a < x ∧ Icc a x ⊆ s)
    {f : s → Y} (hf : Continuous f) (hi : Function.Injective f)
    (hc : IsClosed (range f)) (hk : IsCompact (range f)ᶜ) {y : Y} (hy : y ∉ range f) :
    False := by
  obtain ⟨x, hx⟩ := hd.nonempty
  have hx' := mem_range_self (f := f) (⟨x, hx⟩ : s)
  rcases le_total (f ⟨x, hx⟩) y with h | h
  · exact no_complement_above hd hl hf hi hc hk hx' hy h
  · exact no_complement_above (Y := Yᵒᵈ) hd hl hf hi hc hk hx' hy h

/-- Adding a nonempty compact summand to a dense subspace of the real line
containing a nontrivial left interval at each point prevents linear orderability. -/
theorem denseSumCompact_not_linearlyOrderable {K : Type*} [TopologicalSpace K]
    [Nonempty K] [CompactSpace K] (hd : Dense s) (hl : ∀ x ∈ s, ∃ a, a < x ∧ Icc a x ⊆ s) :
    ¬∃ o : LinearOrder (s ⊕ K), @OrderTopology (s ⊕ K) _ o.toPreorder := by
  rintro ⟨o, ho⟩
  obtain ⟨k⟩ := ‹Nonempty K›
  refine @compact_complement_empty s (s ⊕ K) _ o ho hd hl Sum.inl continuous_inl
    Sum.inl_injective isClosed_range_inl ?_ (Sum.inr k) ?_
  · rw [compl_range_inl]
    exact isCompact_range continuous_inr
  · rintro ⟨x, h⟩
    exact Sum.inl_ne_inr h

/-- The line with positive reciprocal integers removed ceases to be linearly
orderable on adding any nonempty compact summand. -/
theorem sumCompact_not_linearlyOrderable {K : Type*} [TopologicalSpace K] [Nonempty K]
    [CompactSpace K] :
    ¬∃ o : LinearOrder (Space ⊕ K), @OrderTopology (Space ⊕ K) _ o.toPreorder := by
  refine denseSumCompact_not_linearlyOrderable ((countable_range puncture).dense_compl ℝ) ?_
  intro x hx
  by_cases h : x = 0
  · subst x
    refine ⟨-1, neg_one_lt_zero, ?_⟩
    rintro y hy ⟨n, rfl⟩
    exact (puncture_pos n).not_ge hy.2
  obtain ⟨l, r, ⟨hl, hr⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    (mem_interior_iff_mem_nhds.mp (mem_interior hx h))
  obtain ⟨a, hla, hax⟩ := exists_between hl
  exact ⟨a, hax, fun _ hy ↦ hsub ⟨hla.trans_le hy.1, hy.2.trans_lt hr⟩⟩

end TopologyByExample.PolishLineGap

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.SineCurves
section _Consolidated_007

/-!
# The topologist's sine curves and the Warsaw circle

Let `G = {(x, sin x⁻¹) : 0 < x ≤ 1}` be the graph of `sin x⁻¹` over `(0, 1]`, a subset of the plane
`ℝ × ℝ`. This file studies four subspaces of the plane built from it:

* the *topologist's sine curve* `G ∪ {(0, 0)}`;
* the *closed topologist's sine curve* `G ∪ {0} × [-1, 1]`, the closure of `G`;
* the *extended topologist's sine curve*, the closed curve together with the top segment
  `[0, 1] × {1}`;
* the *Warsaw circle*, the closed curve closed up by an arc: the closed curve together with
  `{0} × [-2, 1]`, `[0, 1] × {-2}` and `{1} × [-2, sin 1]`.

The graph oscillates between the heights `-1` and `1` on every interval `(0, a]`. Two consequences
carry the file. First, along a path in a set whose points to the right of the vertical axis lie on
`G` (and which has no point to the left of it), the set of times at which the path is on the axis is
open as well as closed: near such a time the second coordinate moves by less than `1`, while if the
first coordinate became positive it would sweep an interval `[0, a]` and the second coordinate would
take both values `1` and `-1`. So no path joins a point of the axis to a point of `G`. Second, near
`(0, 0)` such sets are not locally connected: a connected neighbourhood of `(0, 0)` inside the box
`x < 1 / 2`, `|y| < 1 / 2` would project onto an interval `[0, x₀]` of first coordinates, but over
some `x₁ ∈ (0, x₀)` the only point is `(x₁, 1)`, outside the box.

## Main definitions

* `TopologyByExample.SineCurves.graph`, `TopologyByExample.SineCurves.limitSegment`, and the four
  sets `sineCurve`, `closedSineCurve`, `extendedSineCurve`, `warsawCircle`.
* `TopologyByExample.TopologistsSineCurve`, `TopologyByExample.ClosedTopologistsSineCurve`,
  `TopologyByExample.ExtendedTopologistsSineCurve`, `TopologyByExample.WarsawCircle`: the four
  spaces, as subtypes of the plane.

## Main statements

* `TopologyByExample.SineCurves.fst_eq_zero_iff_of_joinedIn`: in a set whose points satisfy
  `0 ≤ x` and, if `0 < x`, `y = sin x⁻¹`, a path cannot join a point of the vertical axis to a point
  off it.
* `TopologyByExample.SineCurves.not_locallyConnectedSpace_of_subset`: a subset of the plane
  containing `(0, 0)` and `G`, and meeting the box `0 < x < 1 / 2`, `|y| < 1 / 2` only in `G`, is
  not locally connected.
* `TopologyByExample.SineCurves.closure_graph`: the closure of `G` is the closed sine curve.
* `TopologyByExample.TopologistsSineCurve.joined_iff`,
  `TopologyByExample.ClosedTopologistsSineCurve.joined_iff`: two points are joined by a path if and
  only if both lie on the vertical axis or both lie off it.
* The values of the four spaces: compactness, complete metrizability, σ-compactness, connectedness,
  path connectedness, local connectedness, weak local compactness and total path disconnectedness.

## Tags

topologist's sine curve, Warsaw circle, connected, path connected, locally connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace Real

namespace TopologyByExample

namespace SineCurves

/-! ### The sets -/

/-- The graph `{(x, sin x⁻¹) : 0 < x ≤ 1}` of `sin x⁻¹` over `(0, 1]`. -/
noncomputable def graph : Set (ℝ × ℝ) := (fun x : ℝ ↦ (x, sin x⁻¹)) '' Ioc 0 1

/-- The limit segment `{0} × [-1, 1]` of the graph. -/
def limitSegment : Set (ℝ × ℝ) := {0} ×ˢ Icc (-1) 1

/-- The top segment `[0, 1] × {1}` of the extended sine curve. -/
def topSegment : Set (ℝ × ℝ) := Icc 0 1 ×ˢ {1}

/-- The arc closing up the Warsaw circle: `{0} × [-2, 1]`, `[0, 1] × {-2}` and
`{1} × [-2, sin 1]`. -/
noncomputable def warsawArc : Set (ℝ × ℝ) :=
  {0} ×ˢ Icc (-2) 1 ∪ Icc 0 1 ×ˢ {-2} ∪ {1} ×ˢ Icc (-2) (sin 1)

/-- The topologist's sine curve `G ∪ {(0, 0)}`. -/
noncomputable def sineCurve : Set (ℝ × ℝ) := insert (0, 0) graph

/-- The closed topologist's sine curve `G ∪ {0} × [-1, 1]`. -/
noncomputable def closedSineCurve : Set (ℝ × ℝ) := graph ∪ limitSegment

/-- The extended topologist's sine curve: the closed sine curve and the top segment
`[0, 1] × {1}`. -/
noncomputable def extendedSineCurve : Set (ℝ × ℝ) := closedSineCurve ∪ topSegment

/-- The Warsaw circle: the closed sine curve closed up by the arc `warsawArc`. -/
noncomputable def warsawCircle : Set (ℝ × ℝ) := closedSineCurve ∪ warsawArc

/-! ### The graph -/

/-- The map `x ↦ (x, sin x⁻¹)` is continuous on the positive reals. -/
theorem continuousOn_graphMap :
    ContinuousOn (fun x : ℝ ↦ (x, sin x⁻¹)) (Ioi 0) :=
  continuousOn_id.prodMk (continuous_sin.comp_continuousOn
    (continuousOn_inv₀.mono fun _ hx ↦ (mem_Ioi.1 hx).ne'))

/-- A point `(x, sin x⁻¹)` with `0 < x ≤ 1` lies on the graph. -/
theorem mk_mem_graph {x : ℝ} (hx : x ∈ Ioc 0 1) : (x, sin x⁻¹) ∈ graph := ⟨x, hx, rfl⟩

/-- A point of the graph has first coordinate in `(0, 1]` and second coordinate `sin x⁻¹`. -/
theorem of_mem_graph {p : ℝ × ℝ} (hp : p ∈ graph) : p.1 ∈ Ioc 0 1 ∧ p.2 = sin p.1⁻¹ := by
  obtain ⟨x, hx, rfl⟩ := hp
  exact ⟨hx, rfl⟩

/-- The graph is path connected: it is a continuous image of `(0, 1]`. -/
theorem isPathConnected_graph : IsPathConnected graph :=
  ((convex_Ioc 0 1).isPathConnected ⟨1, by norm_num⟩).image'
    (continuousOn_graphMap.mono Ioc_subset_Ioi_self)

/-- The function `sin x⁻¹` takes every value in `[-1, 1]` on every interval `(0, a]`. -/
theorem exists_mem_Ioc_sin_inv_eq {y : ℝ} (hy : y ∈ Icc (-1 : ℝ) 1) {a : ℝ} (ha : 0 < a) :
    ∃ x ∈ Ioc 0 a, sin x⁻¹ = y := by
  obtain ⟨n, hn⟩ := exists_nat_gt a⁻¹
  have h1 := neg_pi_div_two_le_arcsin y
  have hpi := two_le_pi
  have hn0 : (0 : ℝ) < n := (inv_pos.2 ha).trans hn
  have hn1 : (1 : ℝ) ≤ n := by
    have : 0 < n := by exact_mod_cast hn0
    exact_mod_cast this
  set z := arcsin y + n * (2 * π) with hz_def
  have hz : a⁻¹ < z := by nlinarith [mul_le_mul_of_nonneg_right hn1 pi_pos.le]
  have hz0 : 0 < z := (inv_pos.2 ha).trans hz
  refine ⟨z⁻¹, ⟨inv_pos.2 hz0, (inv_le_comm₀ hz0 ha).2 hz.le⟩, ?_⟩
  rw [inv_inv, hz_def, sin_add_nat_mul_two_pi, sin_arcsin' hy]

/-! ### Paths cannot leave the vertical axis -/

/-- **The sine curve is not path connected.** Along a path in a set `X` of the plane whose points
have `0 ≤ x`, and whose points with `0 < x` lie on the graph of `sin x⁻¹`, a path starting on the
vertical axis stays on it. -/
theorem fst_eq_zero_of_joinedIn {X : Set (ℝ × ℝ)} (hX0 : ∀ p ∈ X, 0 ≤ p.1)
    (hX : ∀ p ∈ X, 0 < p.1 → p.2 = sin p.1⁻¹) {x y : ℝ × ℝ} (h : JoinedIn X x y)
    (hx : x.1 = 0) : y.1 = 0 := by
  set γ := h.somePath
  set g : ℝ → ℝ × ℝ := fun t ↦ γ.extend t with hg_def
  have hg : Continuous g := γ.continuous_extend
  have hgX : ∀ t, g t ∈ X := fun t ↦ h.somePath_mem _
  have hg1 : Continuous fun t ↦ (g t).1 := continuous_fst.comp hg
  have hclosed : IsClosed {t | (g t).1 = 0} := isClosed_eq hg1 continuous_const
  have hopen : IsOpen {t | (g t).1 = 0} := by
    rw [Metric.isOpen_iff]
    intro t ht
    have ht' : (g t).1 = 0 := ht
    obtain ⟨δ, hδ, hball⟩ := Metric.continuous_iff.1 hg t 1 one_pos
    refine ⟨δ, hδ, fun s hs ↦ ?_⟩
    have hs' : dist s t < δ := hs
    by_contra hne
    have hpos : 0 < (g s).1 := (hX0 _ (hgX s)).lt_of_ne' hne
    have key : ∀ v ∈ Icc (-1 : ℝ) 1, ∃ u, dist u t < δ ∧ (g u).2 = v := by
      intro v hv
      obtain ⟨x', hx', hsin⟩ := exists_mem_Ioc_sin_inv_eq hv hpos
      have hmem : x' ∈ uIcc (g t).1 (g s).1 := by
        rw [ht']
        exact Icc_subset_uIcc ⟨hx'.1.le, hx'.2⟩
      obtain ⟨u, hu, hux⟩ := intermediate_value_uIcc hg1.continuousOn hmem
      refine ⟨u, ?_, ?_⟩
      · rw [dist_comm]
        exact (Real.dist_left_le_of_mem_uIcc hu).trans_lt (by rwa [dist_comm])
      · have hux' : (g u).1 = x' := hux
        rw [hX _ (hgX u) (hux' ▸ hx'.1), hux', hsin]
    obtain ⟨u, hu, hu1⟩ := key 1 ⟨by norm_num, le_rfl⟩
    obtain ⟨v, hv, hv1⟩ := key (-1) ⟨le_rfl, by norm_num⟩
    have h2 : dist (g u) (g v) < 2 := by
      have := dist_triangle_right (g u) (g v) (g t)
      linarith [hball u hu, hball v hv]
    have h3 : dist (g u).2 (g v).2 ≤ dist (g u) (g v) := by
      rw [Prod.dist_eq]
      exact le_max_right _ _
    rw [hu1, hv1, Real.dist_eq] at h3
    norm_num at h3
    linarith
  have h0 : (0 : ℝ) ∈ {t | (g t).1 = 0} := by
    change (γ.extend 0).1 = 0
    rw [Path.extend_zero]
    exact hx
  have huniv := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨0, h0⟩
  have h1 : (g 1).1 = 0 := (huniv.symm ▸ mem_univ (1 : ℝ) :)
  simpa [hg_def, Path.extend_one] using h1

/-- In a set `X` of the plane whose points have `0 ≤ x`, and whose points with `0 < x` lie on the
graph of `sin x⁻¹`, two points joined by a path are both on the vertical axis or both off it. -/
theorem fst_eq_zero_iff_of_joinedIn {X : Set (ℝ × ℝ)} (hX0 : ∀ p ∈ X, 0 ≤ p.1)
    (hX : ∀ p ∈ X, 0 < p.1 → p.2 = sin p.1⁻¹) {x y : ℝ × ℝ} (h : JoinedIn X x y) :
    x.1 = 0 ↔ y.1 = 0 :=
  ⟨fst_eq_zero_of_joinedIn hX0 hX h, fst_eq_zero_of_joinedIn hX0 hX h.symm⟩

/-! ### Not locally connected -/

/-- A subset `X` of the plane containing `(0, 0)` and the graph `G`, whose points in the box
`0 < x < 1 / 2`, `|y| < 1 / 2` all lie on `G`, is not locally connected: `(0, 0)` has no connected
neighbourhood inside the box. -/
theorem not_locallyConnectedSpace_of_subset {X : Set (ℝ × ℝ)} (h0 : ((0 : ℝ), (0 : ℝ)) ∈ X)
    (hgraph : graph ⊆ X)
    (hX : ∀ p ∈ X, 0 < p.1 → p.1 < 1 / 2 → |p.2| < 1 / 2 → p.2 = sin p.1⁻¹) :
    ¬LocallyConnectedSpace X := by
  intro hlc
  set p : X := ⟨(0, 0), h0⟩
  set U : Set X := {q | (q : ℝ × ℝ).1 < 1 / 2 ∧ |(q : ℝ × ℝ).2| < 1 / 2} with hU_def
  have hUo : IsOpen U :=
    (isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
      (isOpen_lt (continuous_abs.comp (continuous_snd.comp continuous_subtypeVal))
        continuous_const)
  have hU : U ∈ 𝓝 p := hUo.mem_nhds (by simp [hU_def, p])
  obtain ⟨V, hV, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.1 hlc p U hU
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hV
  obtain ⟨x₀, hx₀, hsin₀⟩ := exists_mem_Ioc_sin_inv_eq (y := 0) (by norm_num)
    (lt_min (half_pos hε) one_pos)
  have hq : ((x₀, sin x₀⁻¹) : ℝ × ℝ) ∈ X :=
    hgraph (mk_mem_graph ⟨hx₀.1, hx₀.2.trans (min_le_right _ _)⟩)
  have hqV : (⟨_, hq⟩ : X) ∈ V := by
    apply hball
    rw [Metric.mem_ball, Subtype.dist_eq]
    change max (dist x₀ 0) (dist (sin x₀⁻¹) 0) < ε
    rw [hsin₀, dist_self, Real.dist_eq, sub_zero, abs_of_pos hx₀.1, max_eq_left hx₀.1.le]
    exact hx₀.2.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hε))
  have hpre : IsPreconnected ((fun q : X ↦ (q : ℝ × ℝ).1) '' V) :=
    hVc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn
  obtain ⟨x₁, hx₁, hsin₁⟩ := exists_mem_Ioc_sin_inv_eq (y := 1) ⟨by norm_num, le_rfl⟩ hx₀.1
  obtain ⟨r, hrV, hr⟩ := hpre.Icc_subset (mem_image_of_mem _ (mem_of_mem_nhds hV))
    (mem_image_of_mem _ hqV) (show x₁ ∈ Icc 0 x₀ from ⟨hx₁.1.le, hx₁.2⟩)
  obtain ⟨hr1, hr2⟩ := hVU hrV
  have hr' : (r : ℝ × ℝ).1 = x₁ := hr
  have := hX _ r.property (hr' ▸ hx₁.1) hr1 hr2
  rw [this, hr', hsin₁] at hr2
  norm_num at hr2

/-! ### The closed sine curve as a closed set -/

/-- The set of points with `x ≤ 0` or `y = sin x⁻¹` is closed. -/
theorem isClosed_setOf_le_or_eq :
    IsClosed {p : ℝ × ℝ | p.1 ≤ 0 ∨ p.2 = sin p.1⁻¹} := by
  have hc : ContinuousOn (fun p : ℝ × ℝ ↦ p.2 - sin p.1⁻¹) {p | 0 < p.1} := fun p hp ↦
    (continuous_snd.continuousAt.sub (continuous_sin.continuousAt.comp
      (continuousAt_fst.inv₀ (ne_of_gt hp)))).continuousWithinAt
  have ho := hc.isOpen_inter_preimage (isOpen_lt continuous_const continuous_fst)
    (isOpen_compl_singleton (x := (0 : ℝ)))
  rw [← isOpen_compl_iff]
  convert ho using 1
  ext p
  simp [sub_eq_zero, not_or, not_le]

/-- The closed sine curve is the set of points of the rectangle `[0, 1] × [-1, 1]` with `x ≤ 0`
or `y = sin x⁻¹`. -/
theorem closedSineCurve_eq :
    closedSineCurve = Icc 0 1 ×ˢ Icc (-1) 1 ∩ {p | p.1 ≤ 0 ∨ p.2 = sin p.1⁻¹} := by
  ext ⟨x, y⟩
  constructor
  · rintro (⟨t, ht, h⟩ | ⟨hx, hy⟩)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
      exact ⟨⟨⟨ht.1.le, ht.2⟩, neg_one_le_sin _, sin_le_one _⟩, Or.inr rfl⟩
    · obtain rfl : x = 0 := hx
      exact ⟨⟨⟨le_rfl, zero_le_one⟩, hy⟩, Or.inl le_rfl⟩
  · rintro ⟨⟨⟨hx0, hx1⟩, hy⟩, h | h⟩
    · exact Or.inr ⟨le_antisymm h hx0, hy⟩
    · rcases hx0.eq_or_lt with rfl | hx0
      · exact Or.inr ⟨rfl, hy⟩
      · refine Or.inl ⟨x, ⟨hx0, hx1⟩, ?_⟩
        simp only at h
        rw [h]

/-- The closed sine curve is compact. -/
theorem isCompact_closedSineCurve : IsCompact closedSineCurve := by
  rw [closedSineCurve_eq]
  exact (isCompact_Icc.prod isCompact_Icc).inter_right isClosed_setOf_le_or_eq

/-- The closed sine curve is closed. -/
theorem isClosed_closedSineCurve : IsClosed closedSineCurve :=
  isCompact_closedSineCurve.isClosed

/-- The limit segment lies in the closure of the graph. -/
theorem limitSegment_subset_closure_graph : limitSegment ⊆ closure graph := by
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  obtain rfl : x = 0 := hx
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨t, ht, hsin⟩ := exists_mem_Ioc_sin_inv_eq hy (lt_min (half_pos hε) one_pos)
  have hts := ht.2
  simp only [le_min_iff] at hts
  refine ⟨(t, sin t⁻¹), mk_mem_graph ⟨ht.1, hts.2⟩, ?_⟩
  rw [Prod.dist_eq, hsin]
  simp only [Real.dist_eq, zero_sub, abs_neg, sub_self, abs_zero]
  rw [abs_of_pos ht.1, max_eq_left ht.1.le]
  linarith

/-- The closure of the graph `G` is the closed sine curve `G ∪ {0} × [-1, 1]`. -/
theorem closure_graph : closure graph = closedSineCurve :=
  (closure_minimal subset_union_left isClosed_closedSineCurve).antisymm
    (union_subset subset_closure limitSegment_subset_closure_graph)

/-- The origin lies on the limit segment. -/
theorem zero_mem_limitSegment : ((0 : ℝ), (0 : ℝ)) ∈ limitSegment :=
  ⟨rfl, by norm_num, by norm_num⟩

/-- The closure of the topologist's sine curve `G ∪ {(0, 0)}` is the closed sine curve. -/
theorem closure_sineCurve : closure sineCurve = closedSineCurve := by
  refine (closure_minimal (insert_subset (Or.inr zero_mem_limitSegment) subset_union_left)
    isClosed_closedSineCurve).antisymm ?_
  exact closure_graph.symm.subset.trans (closure_mono (subset_insert _ _))

/-- A space containing the graph `G` is not totally path disconnected: the distinct points
`(1, sin 1)` and `(1 / 2, sin 2)` of `G` are joined by a path in `G`. -/
theorem not_totallyPathDisconnectedSpace_of_subset {X : Set (ℝ × ℝ)} (hgraph : graph ⊆ X) :
    ¬TotallyPathDisconnectedSpace X := by
  intro h
  have ha : ((1 : ℝ), sin (1 : ℝ)⁻¹) ∈ graph := mk_mem_graph ⟨one_pos, le_rfl⟩
  have hb : ((1 / 2 : ℝ), sin (1 / 2 : ℝ)⁻¹) ∈ graph := mk_mem_graph ⟨by norm_num, by norm_num⟩
  have hj := ((isPathConnected_graph.joinedIn _ ha _ hb).mono hgraph).joined_subtype
  have := congrArg (fun q : X ↦ (q : ℝ × ℝ).1) (h.eq_of_joined _ _ hj)
  norm_num at this

end SineCurves

open SineCurves

/-- The topologist's sine curve `G ∪ {(0, 0)}`, where `G` is the graph of `sin x⁻¹` over
`(0, 1]`, as a subspace of the plane. -/
abbrev TopologistsSineCurve : Type := SineCurves.sineCurve

/-- The closed topologist's sine curve `G ∪ {0} × [-1, 1]`, as a subspace of the plane. -/
abbrev ClosedTopologistsSineCurve : Type := SineCurves.closedSineCurve

/-- The extended topologist's sine curve, the closed sine curve together with `[0, 1] × {1}`, as a
subspace of the plane. -/
abbrev ExtendedTopologistsSineCurve : Type := SineCurves.extendedSineCurve

/-- The Warsaw circle, the closed sine curve closed up by an arc through `(0, -2)` and `(1, -2)`,
as a subspace of the plane. -/
abbrev WarsawCircle : Type := SineCurves.warsawCircle

namespace TopologistsSineCurve

/-- The origin, as a point of the topologist's sine curve. -/
def origin : TopologistsSineCurve := ⟨(0, 0), mem_insert _ _⟩

/-- The topologist's sine curve is nonempty. -/
instance : Nonempty TopologistsSineCurve := ⟨origin⟩

/-- The points of the topologist's sine curve have `0 ≤ x`. -/
theorem fst_nonneg {p : ℝ × ℝ} (hp : p ∈ sineCurve) : 0 ≤ p.1 := by
  rcases hp with rfl | hp
  · exact le_rfl
  · exact (of_mem_graph hp).1.1.le

/-- The points of the topologist's sine curve with `0 < x` lie on the graph. -/
theorem mem_graph_of_pos {p : ℝ × ℝ} (hp : p ∈ sineCurve) (hx : 0 < p.1) : p ∈ graph := by
  rcases hp with rfl | hp
  · exact absurd hx (lt_irrefl 0)
  · exact hp

/-- The topologist's sine curve is the set of points of the closed sine curve with `x ≠ 0` or
`y = 0`. -/
theorem sineCurve_eq :
    sineCurve = closedSineCurve ∩ ({p | p.1 ≠ 0} ∪ {p | p.2 = 0}) := by
  ext p
  constructor
  · rintro (rfl | hp)
    · exact ⟨Or.inr zero_mem_limitSegment, Or.inr rfl⟩
    · exact ⟨Or.inl hp, Or.inl (of_mem_graph hp).1.1.ne'⟩
  · rintro ⟨hp | ⟨hx, -⟩, h | h⟩
    · exact Or.inr hp
    · exact Or.inr hp
    · exact absurd hx h
    · exact Or.inl (Prod.ext hx h)

/-- The topologist's sine curve is completely metrizable: it is a Gδ subset of the plane. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace TopologistsSineCurve := by
  have h : IsGδ sineCurve := by
    rw [sineCurve_eq]
    exact isClosed_closedSineCurve.isGδ.inter
      ((isOpen_ne_fun continuous_fst continuous_const).isGδ.union
        (isClosed_eq continuous_snd continuous_const).isGδ)
  exact h.isCompletelyMetrizableSpace

/-- The topologist's sine curve is σ-compact: it is the union of the compact sets made of the
origin and the part of the graph over `[1 / (n + 1), 1]`. -/
theorem sigmaCompactSpace : SigmaCompactSpace TopologistsSineCurve := by
  refine isSigmaCompact_iff_sigmaCompactSpace.1
    ⟨fun n : ℕ ↦ insert (0, 0) ((fun x : ℝ ↦ (x, sin x⁻¹)) '' Icc (1 / ((n : ℝ) + 1)) 1),
      fun n ↦ ?_, ?_⟩
  · refine (isCompact_Icc.image_of_continuousOn (continuousOn_graphMap.mono ?_)).insert _
    exact fun x hx ↦ (lt_of_lt_of_le (by positivity) hx.1 : (0 : ℝ) < x)
  · apply Subset.antisymm
    · refine iUnion_subset fun n ↦ insert_subset_insert (image_mono ?_)
      exact fun x hx ↦ ⟨lt_of_lt_of_le (by positivity) hx.1, hx.2⟩
    · rintro p (rfl | ⟨x, hx, rfl⟩)
      · exact mem_iUnion.2 ⟨0, mem_insert _ _⟩
      · obtain ⟨n, hn⟩ := exists_nat_one_div_lt hx.1
        exact mem_iUnion.2 ⟨n, Or.inr ⟨x, ⟨hn.le, hx.2⟩, rfl⟩⟩

/-- The topologist's sine curve is a connected subset of the plane: it lies between the connected
graph and its closure. -/
theorem isConnected_sineCurve : IsConnected sineCurve :=
  ⟨⟨_, mem_insert _ _⟩, isPathConnected_graph.isConnected.isPreconnected.subset_closure
    (subset_insert _ _) (closure_graph ▸ insert_subset (Or.inr zero_mem_limitSegment)
      (subset_closure.trans closure_graph.subset))⟩

/-- The topologist's sine curve is connected. -/
instance instConnectedSpace : ConnectedSpace TopologistsSineCurve :=
  isConnected_iff_connectedSpace.1 isConnected_sineCurve

/-- The topologist's sine curve is preconnected (the study's statement of connectedness). -/
theorem preconnectedSpace : PreconnectedSpace TopologistsSineCurve := inferInstance

/-- Two points of the topologist's sine curve are joined by a path if and only if both lie on the
vertical axis or both lie off it: the path components are the graph and the origin. -/
theorem joined_iff (p q : TopologistsSineCurve) :
    Joined p q ↔ ((p : ℝ × ℝ).1 = 0 ↔ (q : ℝ × ℝ).1 = 0) := by
  obtain ⟨p, hp⟩ := p
  obtain ⟨q, hq⟩ := q
  rw [← joinedIn_iff_joined hp hq]
  refine ⟨fst_eq_zero_iff_of_joinedIn (fun _ ↦ fst_nonneg)
    (fun r hr hr0 ↦ (of_mem_graph (mem_graph_of_pos hr hr0)).2), fun h ↦ ?_⟩
  rcases (fst_nonneg hp).eq_or_lt with hp0 | hp0
  · have hq0 := h.1 hp0.symm
    have hp' : p = (0, 0) := by
      rcases hp with rfl | hp
      · rfl
      · exact absurd hp0.symm (of_mem_graph hp).1.1.ne'
    have hq' : q = (0, 0) := by
      rcases hq with rfl | hq
      · rfl
      · exact absurd hq0 (of_mem_graph hq).1.1.ne'
    subst hp' hq'
    exact JoinedIn.refl hp
  · have hq0 : 0 < q.1 := (fst_nonneg hq).lt_of_ne' fun h' ↦ hp0.ne' (h.2 h')
    exact (isPathConnected_graph.joinedIn _ (mem_graph_of_pos hp hp0) _
      (mem_graph_of_pos hq hq0)).mono (subset_insert _ _)

/-- The point `(1, sin 1)` of the graph, as a point of the topologist's sine curve. -/
noncomputable def one : TopologistsSineCurve :=
  ⟨(1, sin (1 : ℝ)⁻¹), Or.inr (mk_mem_graph ⟨one_pos, le_rfl⟩)⟩

/-- The topologist's sine curve is not path connected: no path joins the origin to `(1, sin 1)`. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace TopologistsSineCurve := fun h ↦ by
  have := (joined_iff origin one).1 (h.joined _ _)
  norm_num [origin, one] at this

/-- The topologist's sine curve is not locally connected (at the origin). -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace TopologistsSineCurve :=
  not_locallyConnectedSpace_of_subset (mem_insert _ _) (subset_insert _ _)
    fun _ hp hx _ _ ↦ (of_mem_graph (mem_graph_of_pos hp hx)).2

/-- The topologist's sine curve is not weakly locally compact: the origin has no compact
neighbourhood. A neighbourhood of the origin contains points `(x, y)` of the graph with a fixed
small `y > 0` and `x` arbitrarily small; a compact neighbourhood is closed in the plane, so it would
contain `(0, y)`, which is not in the space. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace TopologistsSineCurve := by
  intro h
  obtain ⟨K, hK, hKn⟩ := h.exists_compact_mem_nhds origin
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hKn
  set y := min (ε / 2) (1 / 2) with hy_def
  have hy0 : 0 < y := lt_min (half_pos hε) one_half_pos
  have hyε : y < ε := (min_le_left _ _).trans_lt (half_lt_self hε)
  have hy1 : y ∈ Icc (-1 : ℝ) 1 :=
    ⟨by linarith, (min_le_right _ _).trans (by norm_num)⟩
  have hK' : IsClosed ((↑) '' K : Set (ℝ × ℝ)) := (hK.image continuous_subtypeVal).isClosed
  have hmem : ((0 : ℝ), y) ∈ (↑) '' K := by
    refine hK'.closure_subset (Metric.mem_closure_iff.2 fun δ hδ ↦ ?_)
    obtain ⟨t, ht, hsin⟩ :=
      exists_mem_Ioc_sin_inv_eq hy1 (lt_min (half_pos hδ) (lt_min (half_pos hε) one_pos))
    have hts := ht.2
    simp only [le_min_iff] at hts
    refine ⟨(t, sin t⁻¹), ⟨⟨_, Or.inr (mk_mem_graph ⟨ht.1, hts.2.2⟩)⟩, hball ?_, rfl⟩, ?_⟩
    · rw [Metric.mem_ball, Subtype.dist_eq]
      change max (dist t 0) (dist (sin t⁻¹) 0) < ε
      rw [hsin, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero, abs_of_pos ht.1, abs_of_pos hy0]
      exact max_lt (by linarith) hyε
    · rw [Prod.dist_eq, hsin]
      simp only [Real.dist_eq, zero_sub, abs_neg, sub_self, abs_zero]
      rw [abs_of_pos ht.1, max_eq_left ht.1.le]
      linarith
  obtain ⟨⟨q, hq⟩, -, hq'⟩ := hmem
  subst hq'
  rcases hq with h | h
  · exact hy0.ne' (congrArg Prod.snd h)
  · exact (lt_irrefl _) (of_mem_graph h).1.1

/-- The topologist's sine curve is not totally path disconnected: it contains the graph, which is
path connected. -/
theorem not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace TopologistsSineCurve :=
  not_totallyPathDisconnectedSpace_of_subset (subset_insert _ _)

end TopologistsSineCurve

namespace ClosedTopologistsSineCurve

/-- The origin, as a point of the closed sine curve. -/
def origin : ClosedTopologistsSineCurve := ⟨(0, 0), Or.inr zero_mem_limitSegment⟩

/-- The closed sine curve is nonempty. -/
instance : Nonempty ClosedTopologistsSineCurve := ⟨origin⟩

/-- The closed sine curve is compact. -/
instance instCompactSpace : CompactSpace ClosedTopologistsSineCurve :=
  isCompact_iff_compactSpace.1 isCompact_closedSineCurve

/-- The closed sine curve is completely metrizable: it is a closed subset of the plane. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace ClosedTopologistsSineCurve :=
  isClosed_closedSineCurve.isCompletelyMetrizableSpace

/-- The closed sine curve is a connected subset of the plane: it is the closure of the connected
graph. -/
theorem isConnected_closedSineCurve : IsConnected closedSineCurve :=
  closure_graph ▸ isPathConnected_graph.isConnected.closure

/-- The closed sine curve is connected. -/
instance instConnectedSpace : ConnectedSpace ClosedTopologistsSineCurve :=
  isConnected_iff_connectedSpace.1 isConnected_closedSineCurve

/-- The closed sine curve is preconnected (the study's statement of connectedness). -/
theorem preconnectedSpace : PreconnectedSpace ClosedTopologistsSineCurve := inferInstance

/-- The points of the closed sine curve have `0 ≤ x`. -/
theorem fst_nonneg {p : ℝ × ℝ} (hp : p ∈ closedSineCurve) : 0 ≤ p.1 := by
  rcases hp with hp | ⟨hp, -⟩
  · exact (of_mem_graph hp).1.1.le
  · exact (mem_singleton_iff.1 hp).ge

/-- The points of the closed sine curve with `0 < x` lie on the graph. -/
theorem mem_graph_of_pos {p : ℝ × ℝ} (hp : p ∈ closedSineCurve) (hx : 0 < p.1) : p ∈ graph := by
  rcases hp with hp | ⟨hp, -⟩
  · exact hp
  · exact absurd (mem_singleton_iff.1 hp) hx.ne'

/-- Two points of the closed sine curve are joined by a path if and only if both lie on the
vertical axis or both lie off it: the path components are the limit segment and the graph. -/
theorem joined_iff (p q : ClosedTopologistsSineCurve) :
    Joined p q ↔ ((p : ℝ × ℝ).1 = 0 ↔ (q : ℝ × ℝ).1 = 0) := by
  obtain ⟨p, hp⟩ := p
  obtain ⟨q, hq⟩ := q
  rw [← joinedIn_iff_joined hp hq]
  refine ⟨fst_eq_zero_iff_of_joinedIn (fun _ ↦ fst_nonneg)
    (fun r hr hr0 ↦ (of_mem_graph (mem_graph_of_pos hr hr0)).2), fun h ↦ ?_⟩
  rcases (fst_nonneg hp).eq_or_lt with hp0 | hp0
  · have hq0 := h.1 hp0.symm
    have hseg : ∀ r ∈ closedSineCurve, r.1 = 0 → r ∈ limitSegment := by
      intro r hr hr0
      rcases hr with hr | hr
      · exact absurd hr0 (of_mem_graph hr).1.1.ne'
      · exact hr
    exact JoinedIn.mono (joinedIn_of_convex ((convex_singleton _).prod (convex_Icc _ _))
      (subset_refl _) (hseg p hp hp0.symm) (hseg q hq hq0)) subset_union_right
  · have hq0 : 0 < q.1 := (fst_nonneg hq).lt_of_ne' fun h' ↦ hp0.ne' (h.2 h')
    exact (isPathConnected_graph.joinedIn _ (mem_graph_of_pos hp hp0) _
      (mem_graph_of_pos hq hq0)).mono subset_union_left

/-- The point `(1, sin 1)` of the graph, as a point of the closed sine curve. -/
noncomputable def one : ClosedTopologistsSineCurve :=
  ⟨(1, sin (1 : ℝ)⁻¹), Or.inl (mk_mem_graph ⟨one_pos, le_rfl⟩)⟩

/-- The closed sine curve is not path connected: no path joins the origin to `(1, sin 1)`. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace ClosedTopologistsSineCurve := fun h ↦ by
  have := (joined_iff origin one).1 (h.joined _ _)
  norm_num [origin, one] at this

/-- The closed sine curve is not locally connected (at the origin). -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ClosedTopologistsSineCurve :=
  not_locallyConnectedSpace_of_subset (Or.inr zero_mem_limitSegment) subset_union_left
    fun _ hp hx _ _ ↦ (of_mem_graph (mem_graph_of_pos hp hx)).2

/-- The closed sine curve is not totally path disconnected: it contains the graph, which is path
connected. -/
theorem not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace ClosedTopologistsSineCurve :=
  not_totallyPathDisconnectedSpace_of_subset subset_union_left

end ClosedTopologistsSineCurve

namespace ExtendedTopologistsSineCurve

/-- The extended sine curve is a compact subset of the plane. -/
theorem isCompact_extendedSineCurve : IsCompact extendedSineCurve :=
  isCompact_closedSineCurve.union (isCompact_Icc.prod isCompact_singleton)

/-- The extended sine curve is compact. -/
instance instCompactSpace : CompactSpace ExtendedTopologistsSineCurve :=
  isCompact_iff_compactSpace.1 isCompact_extendedSineCurve

/-- The extended sine curve is completely metrizable: it is a closed subset of the plane. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace ExtendedTopologistsSineCurve :=
  isCompact_extendedSineCurve.isClosed.isCompletelyMetrizableSpace

/-- The extended sine curve is a path connected subset of the plane: the limit segment and the top
segment are convex and meet at `(0, 1)`, and the graph meets the top segment at `(2 / π, 1)`. -/
theorem isPathConnected_extendedSineCurve : IsPathConnected extendedSineCurve := by
  have hseg : IsPathConnected (limitSegment ∪ topSegment) :=
    (((convex_singleton _).prod (convex_Icc _ _)).isPathConnected
      ⟨_, zero_mem_limitSegment⟩).union
      (((convex_Icc _ _).prod (convex_singleton _)).isPathConnected ⟨(0, 1), by
        simp [topSegment]⟩)
      ⟨(0, 1), ⟨rfl, by norm_num, le_rfl⟩, ⟨le_rfl, zero_le_one⟩, rfl⟩
  have hpi : 2 / π ∈ Ioc (0 : ℝ) 1 :=
    ⟨by positivity, (div_le_one pi_pos).2 two_le_pi⟩
  have hsin : sin (2 / π)⁻¹ = 1 := by
    rw [inv_div, sin_pi_div_two]
  have h := isPathConnected_graph.union hseg ⟨(2 / π, 1), hsin ▸ mk_mem_graph hpi,
    Or.inr ⟨⟨hpi.1.le, hpi.2⟩, rfl⟩⟩
  rwa [← union_assoc] at h

/-- The extended sine curve is path connected (in Mathlib's sense, which includes nonemptiness). -/
instance instPathConnectedSpace : PathConnectedSpace ExtendedTopologistsSineCurve :=
  isPathConnected_iff_pathConnectedSpace.1 isPathConnected_extendedSineCurve

/-- The extended sine curve is nonempty. -/
instance : Nonempty ExtendedTopologistsSineCurve := inferInstance

/-- Any two points of the extended sine curve are joined by a path. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace ExtendedTopologistsSineCurve :=
  inferInstance

/-- The extended sine curve is not locally connected (at the origin). -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ExtendedTopologistsSineCurve := by
  refine not_locallyConnectedSpace_of_subset (Or.inl (Or.inr zero_mem_limitSegment))
    (subset_union_left.trans subset_union_left) fun p hp hx _ hy ↦ ?_
  rcases hp with (hp | ⟨hp, -⟩) | ⟨-, hp⟩
  · exact (of_mem_graph hp).2
  · exact absurd (mem_singleton_iff.1 hp) hx.ne'
  · rw [mem_singleton_iff.1 hp] at hy
    norm_num at hy

end ExtendedTopologistsSineCurve

namespace WarsawCircle

/-- The Warsaw circle is the graph together with the arc `warsawArc`, which contains the limit
segment. -/
theorem warsawCircle_eq : warsawCircle = graph ∪ warsawArc := by
  have h : limitSegment ⊆ warsawArc := fun p ⟨hp1, hp2⟩ ↦
    Or.inl (Or.inl ⟨hp1, by linarith [hp2.1], hp2.2⟩)
  rw [warsawCircle, closedSineCurve, union_assoc, union_eq_right.2 h]

/-- The Warsaw circle is a compact subset of the plane. -/
theorem isCompact_warsawCircle : IsCompact warsawCircle :=
  isCompact_closedSineCurve.union
    (((isCompact_singleton.prod isCompact_Icc).union (isCompact_Icc.prod isCompact_singleton)).union
      (isCompact_singleton.prod isCompact_Icc))

/-- The Warsaw circle is compact. -/
instance instCompactSpace : CompactSpace WarsawCircle :=
  isCompact_iff_compactSpace.1 isCompact_warsawCircle

/-- The Warsaw circle is completely metrizable: it is a closed subset of the plane. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace WarsawCircle :=
  isCompact_warsawCircle.isClosed.isCompletelyMetrizableSpace

/-- The Warsaw circle is a path connected subset of the plane: the three segments of the arc are
convex and meet at `(0, -2)` and `(1, -2)`, and the graph meets the arc at `(1, sin 1)`. -/
theorem isPathConnected_warsawCircle : IsPathConnected warsawCircle := by
  have hsin : (-2 : ℝ) ≤ sin 1 := by linarith [neg_one_le_sin 1]
  have h1 : IsPathConnected ({0} ×ˢ Icc (-2) 1 : Set (ℝ × ℝ)) :=
    ((convex_singleton _).prod (convex_Icc _ _)).isPathConnected
      ⟨(0, -2), rfl, le_rfl, by norm_num⟩
  have h2 : IsPathConnected (Icc 0 1 ×ˢ {-2} : Set (ℝ × ℝ)) :=
    ((convex_Icc _ _).prod (convex_singleton _)).isPathConnected
      ⟨(0, -2), ⟨le_rfl, zero_le_one⟩, rfl⟩
  have h3 : IsPathConnected ({1} ×ˢ Icc (-2) (sin 1) : Set (ℝ × ℝ)) :=
    ((convex_singleton _).prod (convex_Icc _ _)).isPathConnected ⟨(1, -2), rfl, le_rfl, hsin⟩
  have harc : IsPathConnected warsawArc :=
    (h1.union h2 ⟨(0, -2), ⟨rfl, le_rfl, by norm_num⟩, ⟨le_rfl, zero_le_one⟩, rfl⟩).union h3
      ⟨(1, -2), Or.inr ⟨⟨zero_le_one, le_rfl⟩, rfl⟩, rfl, le_rfl, hsin⟩
  rw [warsawCircle_eq]
  exact isPathConnected_graph.union harc ⟨(1, sin (1 : ℝ)⁻¹), mk_mem_graph ⟨one_pos, le_rfl⟩,
    Or.inr ⟨rfl, by rw [inv_one]; exact hsin, by rw [inv_one]⟩⟩

/-- The Warsaw circle is path connected (in Mathlib's sense, which includes nonemptiness). -/
instance instPathConnectedSpace : PathConnectedSpace WarsawCircle :=
  isPathConnected_iff_pathConnectedSpace.1 isPathConnected_warsawCircle

/-- The Warsaw circle is nonempty. -/
instance : Nonempty WarsawCircle := inferInstance

/-- Any two points of the Warsaw circle are joined by a path. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace WarsawCircle := inferInstance

/-- The Warsaw circle is not locally connected (at the origin). -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace WarsawCircle := by
  refine not_locallyConnectedSpace_of_subset (Or.inl (Or.inr zero_mem_limitSegment))
    (subset_union_left.trans subset_union_left) fun p hp hx hx2 hy ↦ ?_
  rcases hp with (hp | ⟨hp, -⟩) | ((⟨hp, -⟩ | ⟨-, hp⟩) | ⟨hp, -⟩)
  · exact (of_mem_graph hp).2
  · exact absurd (mem_singleton_iff.1 hp) hx.ne'
  · exact absurd (mem_singleton_iff.1 hp) hx.ne'
  · rw [mem_singleton_iff.1 hp] at hy
    norm_num at hy
  · rw [mem_singleton_iff.1 hp] at hx2
    norm_num at hx2

end WarsawCircle

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.TwistedCantorLevels
section _Consolidated_008

/-!
# A countably compact, totally disconnected space that is not a Baire space

The space `TopologyByExample.TwistedCantorLevels`.

The points are pairs `(y, k)` with `y` in the Cantor space `ℕ → Bool` and `k ∈ ω + 1`
(`WithTop ℕ`). For an open set `U ∋ y` and `m : ℕ`,

* a basic neighbourhood of `(y, n)`, `n < ω`, is `U × {n}` together with the points `(y', k)`,
  `y' ∈ U \ {y}`, `m ≤ k < ω`;
* a basic neighbourhood of `(y, ω)` is `U × [m, ω]`.

Each row `{k = r}` is closed with empty interior (the Cantor space has no isolated points), so the
space is a countable union of closed nowhere dense sets and is not a Baire space. The projection
to the Cantor space is continuous and each column is a copy of `ω + 1`, so the space is totally
disconnected. A sequence either visits some row infinitely often, and then clusters at a point
of that row over a cluster point of its first coordinates, or eventually leaves every finite set
of rows, and then clusters at `(y, ω)` for a cluster point `y` of its first coordinates. So the
space is countably compact. (The space is `T₁` but not
Hausdorff: `(y, n)` and `(y, ω)` cannot be separated.)

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- A point of the Cantor space together with a level in `ω + 1`. -/
@[ext]
structure TwistedCantorLevels : Type where
  /-- The Cantor-space coordinate. -/
  y : ℕ → Bool
  /-- The level, in `ω + 1`. -/
  k : WithTop ℕ

namespace TwistedCantorLevels

/-- The basic neighbourhood of `x` determined by an open set `U ∋ x.y` and a level `m`. -/
def basic (x : TwistedCantorLevels) (U : Set (ℕ → Bool)) (m : ℕ) : Set TwistedCantorLevels :=
  {z | z.y ∈ U ∧ (z.k = x.k ∨ ((m : WithTop ℕ) ≤ z.k ∧ (x.k = ⊤ ∨ (z.y ≠ x.y ∧ z.k ≠ ⊤))))}

theorem basic_mono {x : TwistedCantorLevels} {U U' : Set (ℕ → Bool)} {m m' : ℕ} (hU : U ⊆ U')
    (hm : m' ≤ m) :
    basic x U m ⊆ basic x U' m' := by
  rintro z ⟨hz, h | ⟨hmz, h⟩⟩
  · exact ⟨hU hz, Or.inl h⟩
  · exact ⟨hU hz, Or.inr ⟨(WithTop.coe_le_coe.mpr hm).trans hmz, h⟩⟩

/-- Open sets contain a basic neighbourhood of each of their points. -/
instance instTopologicalSpace : TopologicalSpace TwistedCantorLevels where
  IsOpen W := ∀ x ∈ W, ∃ U, IsOpen U ∧ x.y ∈ U ∧ ∃ m : ℕ, basic x U m ⊆ W
  isOpen_univ x _ := ⟨univ, isOpen_univ, mem_univ _, 0, subset_univ _⟩
  isOpen_inter W₁ W₂ h₁ h₂ x hx := by
    obtain ⟨U₁, hU₁, hx₁, m₁, hb₁⟩ := h₁ x hx.1
    obtain ⟨U₂, hU₂, hx₂, m₂, hb₂⟩ := h₂ x hx.2
    exact ⟨U₁ ∩ U₂, hU₁.inter hU₂, ⟨hx₁, hx₂⟩, max m₁ m₂, subset_inter
      ((basic_mono inter_subset_left (le_max_left _ _)).trans hb₁)
      ((basic_mono inter_subset_right (le_max_right _ _)).trans hb₂)⟩
  isOpen_sUnion S hS x := by
    rintro ⟨W, hWS, hxW⟩
    obtain ⟨U, hU, hxU, m, hb⟩ := hS W hWS x hxW
    exact ⟨U, hU, hxU, m, hb.trans (subset_sUnion_of_mem hWS)⟩

theorem exists_basic_subset {x : TwistedCantorLevels} {W : Set TwistedCantorLevels} (hW : W ∈ 𝓝 x) :
    ∃ U, IsOpen U ∧ x.y ∈ U ∧ ∃ m : ℕ, basic x U m ⊆ W := by
  obtain ⟨O, hOW, hO, hxO⟩ := mem_nhds_iff.mp hW
  obtain ⟨U, hU, hxU, m, hb⟩ := hO x hxO
  exact ⟨U, hU, hxU, m, hb.trans hOW⟩

theorem isOpen_basic (x : TwistedCantorLevels) {U : Set (ℕ → Bool)} (hU : IsOpen U) (m : ℕ) :
    IsOpen (basic x U m) := by
  intro z hz
  obtain ⟨hzU, h⟩ := hz
  by_cases hzx : z = x
  · subst hzx
    exact ⟨U, hU, hzU, m, subset_rfl⟩
  by_cases hxt : x.k = ⊤
  · refine ⟨U, hU, hzU, m, ?_⟩
    rintro w ⟨hwU, hw | ⟨hmw, -⟩⟩
    · refine ⟨hwU, Or.inr ⟨?_, Or.inl hxt⟩⟩
      rcases h with h | ⟨hmz, -⟩
      · rw [hw, h, hxt]; exact le_top
      · rw [hw]; exact hmz
    · exact ⟨hwU, Or.inr ⟨hmw, Or.inl hxt⟩⟩
  have hzy : z.y ≠ x.y := by
    rcases h with h | ⟨-, h | ⟨h, -⟩⟩
    · exact fun hy ↦ hzx (TwistedCantorLevels.ext hy h)
    · exact absurd h hxt
    · exact h
  have hzt : z.k ≠ ⊤ := by
    rcases h with h | ⟨-, h | ⟨-, h⟩⟩
    · rw [h]; exact hxt
    · exact absurd h hxt
    · exact h
  refine ⟨U \ {x.y}, hU.sdiff isClosed_singleton, ⟨hzU, hzy⟩, m, ?_⟩
  rintro w ⟨⟨hwU, hwx⟩, hw | ⟨hmw, hw⟩⟩
  · refine ⟨hwU, ?_⟩
    rcases h with h | ⟨hmz, -⟩
    · exact Or.inl (hw.trans h)
    · exact Or.inr ⟨hw ▸ hmz, Or.inr ⟨hwx, hw ▸ hzt⟩⟩
  · rcases hw with hw | ⟨-, hwt⟩
    · exact absurd hw hzt
    · exact ⟨hwU, Or.inr ⟨hmw, Or.inr ⟨hwx, hwt⟩⟩⟩

/-- The row at level `r`. -/
def row (r : WithTop ℕ) : Set TwistedCantorLevels := {z | z.k = r}

theorem isOpen_compl_row (r : WithTop ℕ) : IsOpen (row r)ᶜ := by
  intro x hx
  induction r using WithTop.recTopCoe with
  | top =>
    refine ⟨univ, isOpen_univ, mem_univ _, 0, ?_⟩
    rintro z ⟨-, hz | ⟨-, hz | ⟨-, hzt⟩⟩⟩
    · exact fun h ↦ hx (hz.symm.trans h)
    · exact absurd hz hx
    · exact hzt
  | coe n =>
    refine ⟨univ, isOpen_univ, mem_univ _, n + 1, ?_⟩
    rintro z ⟨-, hz | ⟨hmz, -⟩⟩
    · exact fun h ↦ hx (hz.symm.trans h)
    · intro h
      change z.k = (n : WithTop ℕ) at h
      rw [h] at hmz
      have : n + 1 ≤ n := by exact_mod_cast hmz
      omega

/-- The Cantor space has no isolated points. -/
theorem exists_ne_mem {y : ℕ → Bool} {U : Set (ℕ → Bool)} (hU : IsOpen U) (hy : y ∈ U) :
    ∃ y' ∈ U, y' ≠ y := by
  let f : ℕ → ℕ → Bool := fun j ↦ Function.update y j (!y j)
  have hf : Tendsto f atTop (𝓝 y) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    refine eventually_atTop.mpr ⟨i + 1, fun j hj ↦ ?_⟩
    simp only [f]
    rw [Function.update_of_ne (by omega)]
  obtain ⟨j, hj⟩ := (hf.eventually (hU.mem_nhds hy)).exists
  refine ⟨f j, hj, fun h ↦ ?_⟩
  have := congrFun h j
  simp [f] at this

theorem interior_row (r : WithTop ℕ) : interior (row r) = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  have hxr : x.k = r := interior_subset hx
  obtain ⟨U, hU, hxU, m, hb⟩ := exists_basic_subset (isOpen_interior.mem_nhds hx)
  cases hk : x.k using WithTop.recTopCoe with
  | top =>
    have hz : (⟨x.y, m⟩ : TwistedCantorLevels) ∈ basic x U m := ⟨hxU, Or.inr ⟨le_rfl, Or.inl hk⟩⟩
    have := interior_subset (hb hz)
    change ((m : ℕ) : WithTop ℕ) = r at this
    rw [← hxr, hk] at this
    exact WithTop.coe_ne_top this
  | coe n =>
    obtain ⟨y', hy'U, hy'⟩ := exists_ne_mem hU hxU
    have hz : (⟨y', (max m (n + 1) : ℕ)⟩ : TwistedCantorLevels) ∈ basic x U m :=
      ⟨hy'U, Or.inr ⟨WithTop.coe_le_coe.mpr (le_max_left _ _),
        Or.inr ⟨hy', WithTop.coe_ne_top⟩⟩⟩
    have := interior_subset (hb hz)
    change ((max m (n + 1) : ℕ) : WithTop ℕ) = r at this
    rw [← hxr, hk] at this
    have : max m (n + 1) = n := by simpa using this
    omega

theorem not_baireSpace : ¬ BaireSpace TwistedCantorLevels := by
  intro _
  have hd := dense_iInter_of_isOpen (f := fun r : WithTop ℕ ↦ (row r)ᶜ) isOpen_compl_row
    (fun r ↦ interior_eq_empty_iff_dense_compl.mp (interior_row r))
  have hempty : (⋂ r : WithTop ℕ, (row r)ᶜ) = ∅ :=
    eq_empty_of_forall_notMem fun x hx ↦ mem_iInter.mp hx x.k rfl
  rw [hempty] at hd
  have h := hd.closure_eq
  rw [closure_empty] at h
  exact eq_empty_iff_forall_notMem.mp h.symm ⟨fun _ ↦ false, ⊤⟩ (mem_univ _)

theorem continuous_y : Continuous (fun z : TwistedCantorLevels ↦ z.y) :=
  continuous_def.mpr fun U hU _ hx ↦ ⟨U, hU, hx, 0, fun _ hz ↦ hz.1⟩

instance : TotallyDisconnectedSpace TwistedCantorLevels := by
  refine ⟨fun t _ ht ↦ ?_⟩
  have hy : ∀ a ∈ t, ∀ b ∈ t, a.y = b.y := fun a ha b hb ↦
    (ht.image _ continuous_y.continuousOn).subsingleton (mem_image_of_mem _ ha)
      (mem_image_of_mem _ hb)
  have key : ∀ c ∈ t, ∀ d ∈ t, ∀ n : ℕ, c.k = n → d.k ≠ n → False := by
    intro c hc d hd n hcn hdn
    obtain ⟨z, hzt, hzu, hzv⟩ := ht (basic c univ (n + 1)) (row n)ᶜ
      (isOpen_basic c isOpen_univ _) (isOpen_compl_row n)
      (fun z _ ↦ by
        by_cases hz : z.k = n
        · exact Or.inl ⟨mem_univ _, Or.inl (hz.trans hcn.symm)⟩
        · exact Or.inr hz)
      ⟨c, hc, mem_univ _, Or.inl rfl⟩ ⟨d, hd, hdn⟩
    rcases hzu with ⟨-, hz | ⟨-, hz | ⟨hzy, -⟩⟩⟩
    · exact hzv (hz.trans hcn)
    · rw [hcn] at hz; exact WithTop.coe_ne_top hz
    · exact hzy (hy z hzt c hc)
  intro a ha b hb
  by_contra hab
  have hk : a.k ≠ b.k := fun h ↦ hab (TwistedCantorLevels.ext (hy a ha b hb) h)
  cases hak : a.k using WithTop.recTopCoe with
  | top =>
    cases hbk : b.k using WithTop.recTopCoe with
    | top => exact hk (hak.trans hbk.symm)
    | coe n => exact key b hb a ha n hbk (by rw [hak]; exact WithTop.top_ne_coe)
  | coe n => exact key a ha b hb n hak (fun h ↦ hk (hak.trans h.symm))

instance : CountablyCompactSpace TwistedCantorLevels := by
  refine ⟨isCountablyCompact_iff_seq_clusterPt.mpr fun u _ ↦ ?_⟩
  by_cases h : ∃ r : WithTop ℕ, ∃ᶠ n in atTop, (u n).k = r
  · obtain ⟨r, hr⟩ := h
    have : (atTop ⊓ 𝓟 {n | (u n).k = r}).NeBot := frequently_iff_neBot.mp hr
    obtain ⟨y, -, hy⟩ := isCompact_univ (X := ℕ → Bool)
      (f := map (fun n ↦ (u n).y) (atTop ⊓ 𝓟 {n | (u n).k = r})) (le_principal_iff.mpr univ_mem)
    refine ⟨⟨y, r⟩, mem_univ _, mapClusterPt_iff_frequently.mpr fun W hW ↦ ?_⟩
    obtain ⟨U, hU, hyU, m, hb⟩ := exists_basic_subset hW
    have h1 := frequently_inf_principal.mp
      (frequently_map.mp (hy.frequently (hU.mem_nhds hyU)))
    exact h1.mono fun n hn ↦ hb ⟨hn.2, Or.inl hn.1⟩
  · push Not at h
    obtain ⟨y, -, hy⟩ := isCompact_univ (X := ℕ → Bool)
      (f := map (fun n ↦ (u n).y) atTop) (le_principal_iff.mpr univ_mem)
    refine ⟨⟨y, ⊤⟩, mem_univ _, mapClusterPt_iff_frequently.mpr fun W hW ↦ ?_⟩
    obtain ⟨U, hU, hyU, m, hb⟩ := exists_basic_subset hW
    have h1 := frequently_map.mp (hy.frequently (hU.mem_nhds hyU))
    have h2 : ∀ᶠ n in atTop, ∀ j ∈ Finset.range m, (u n).k ≠ j :=
      (Finset.eventually_all (Finset.range m)).mpr fun j _ ↦ (h j).mono fun _ h ↦ h
    refine (h1.and_eventually h2).mono fun n ⟨hnU, hn⟩ ↦ hb ⟨hnU, Or.inr ⟨?_, Or.inl rfl⟩⟩
    cases hk : (u n).k using WithTop.recTopCoe with
    | top => exact le_top
    | coe c =>
      refine WithTop.coe_le_coe.mpr (not_lt.mp fun hc ↦ hn c (Finset.mem_range.mpr hc) ?_)
      exact hk

end TwistedCantorLevels

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.UltrafilterCantorSum
section _Consolidated_009

/-!
# An extremally disconnected, totally disconnected space with a convergent sequence

Fix a free ultrafilter `𝒰` on `ℕ`. The space is the disjoint union of `ℕ` and the Cantor space
`ℕ → Bool`. A set `U` is open when its trace on the Cantor space is open and, if that trace is
nonempty, its trace on `ℕ` belongs to `𝒰`.

* The points of `ℕ` are isolated, and also closed because `𝒰` is free.
* If the trace of an open set `U` on `ℕ` belongs to `𝒰`, the closure of `U` is `U` together with
  the whole Cantor space, an open set; otherwise `U` misses the Cantor space and is closed. So the
  space is extremally disconnected.
* A connected set containing a point of `ℕ` is that point. Two distinct points of the Cantor space
  are separated, inside any set missing `ℕ`, by the two open sets formed by `ℕ` together with
  complementary coordinate cylinders. So the space is totally disconnected.
* The inclusion of the Cantor space is continuous, so the nonconstant convergent sequence of
  indicator functions of points still converges, to the zero sequence.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UltrafilterCantorSum

/-- The disjoint union of `ℕ` and the Cantor space, to carry the ultrafilter topology. -/
def Space : Type := ℕ ⊕ (ℕ → Bool)

/-- A point of `ℕ`. -/
def left (n : ℕ) : Space := Sum.inl n

/-- A point of the Cantor space. -/
def right (x : ℕ → Bool) : Space := Sum.inr x

/-- The topology: the trace on the Cantor space is open, and if it is nonempty the trace on `ℕ`
lies in `𝒰`. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (right ⁻¹' U) ∧ ((right ⁻¹' U).Nonempty → left ⁻¹' U ∈ hyperfilter ℕ)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ univ_mem⟩
  isOpen_inter U V hU hV := by
    refine ⟨?_, fun h ↦ ?_⟩
    · rw [preimage_inter]
      exact hU.1.inter hV.1
    · rw [preimage_inter] at h ⊢
      exact inter_mem (hU.2 (h.mono inter_subset_left)) (hV.2 (h.mono inter_subset_right))
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨x, U, hUS, hxU⟩
      exact mem_of_superset ((hS U hUS).2 ⟨x, hxU⟩) (preimage_mono (subset_sUnion_of_mem hUS))

/-- The open sets of `Space`. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (right ⁻¹' U) ∧ ((right ⁻¹' U).Nonempty → left ⁻¹' U ∈ hyperfilter ℕ) := by
  rfl

/-- The points of `ℕ` and of the Cantor space are distinct. -/
theorem left_ne_right (n : ℕ) (x : ℕ → Bool) : left n ≠ right x := Sum.inl_ne_inr

/-- The inclusion of `ℕ` is injective. -/
theorem left_injective : Function.Injective left := Sum.inl_injective

/-- The inclusion of the Cantor space is injective. -/
theorem right_injective : Function.Injective right := Sum.inr_injective

/-- Every point is in `ℕ` or in the Cantor space. -/
theorem left_or_right (z : Space) : (∃ n, z = left n) ∨ ∃ x, z = right x := by
  rcases z with n | x
  · exact Or.inl ⟨n, rfl⟩
  · exact Or.inr ⟨x, rfl⟩

/-- The inclusion of the Cantor space is continuous. -/
theorem continuous_right : Continuous right := continuous_def.2 fun _ hU ↦ hU.1

/-- The points of `ℕ` are clopen. -/
theorem isClopen_singleton_left (n : ℕ) : IsClopen ({left n} : Set Space) := by
  refine ⟨⟨isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩⟩, isOpen_iff.2 ⟨?_, fun h ↦ ?_⟩⟩
  · have : right ⁻¹' ({left n}ᶜ : Set Space) = univ :=
      eq_univ_of_forall fun x h ↦ left_ne_right n x h.symm
    rw [this]
    exact isOpen_univ
  · have : left ⁻¹' ({left n}ᶜ : Set Space) = {n}ᶜ := by
      ext m
      simp [left_injective.eq_iff]
    rw [this]
    exact compl_mem_hyperfilter_of_finite (finite_singleton n)
  · have : right ⁻¹' ({left n} : Set Space) = ∅ :=
      eq_empty_of_forall_notMem fun x h ↦ left_ne_right n x h.symm
    rw [this]
    exact isOpen_empty
  · obtain ⟨x, hx⟩ := h
    exact absurd hx.symm (left_ne_right n x)

/-- The space is extremally disconnected. -/
instance : ExtremallyDisconnected Space where
  open_closure U hU := by
    by_cases hA : left ⁻¹' U ∈ hyperfilter ℕ
    · let W : Set Space := U ∪ range right
      have hWopen : IsOpen W := by
        refine isOpen_iff.2 ⟨?_, fun _ ↦ mem_of_superset hA fun n hn ↦ Or.inl hn⟩
        have : right ⁻¹' W = univ := eq_univ_of_forall fun x ↦ Or.inr ⟨x, rfl⟩
        rw [this]
        exact isOpen_univ
      have hWclosed : IsClosed W := by
        refine ⟨isOpen_iff.2 ⟨?_, ?_⟩⟩
        · have : right ⁻¹' Wᶜ = ∅ :=
            eq_empty_of_forall_notMem fun x h ↦ h (Or.inr ⟨x, rfl⟩)
          rw [this]
          exact isOpen_empty
        · rintro ⟨x, hx⟩
          exact absurd (Or.inr ⟨x, rfl⟩) hx
      have hcl : closure U = W := by
        refine (closure_minimal subset_union_left hWclosed).antisymm
          (union_subset subset_closure ?_)
        rintro _ ⟨x, rfl⟩
        refine mem_closure_iff.2 fun o ho hxo ↦ ?_
        obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (f := (hyperfilter ℕ : Filter ℕ))
          (inter_mem ((isOpen_iff.1 ho).2 ⟨x, hxo⟩) hA)
        exact ⟨left n, hn⟩
      rw [hcl]
      exact hWopen
    · have hR : right ⁻¹' U = ∅ :=
        not_nonempty_iff_eq_empty.1 fun h ↦ hA ((isOpen_iff.1 hU).2 h)
      have hUc : IsClosed U := by
        refine ⟨isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩⟩
        · have : right ⁻¹' Uᶜ = univ := by
            rw [preimage_compl, hR, compl_empty]
          rw [this]
          exact isOpen_univ
        · rw [preimage_compl]
          exact (Ultrafilter.compl_mem_iff_notMem).2 hA
      rw [hUc.closure_eq]
      exact hU

/-- The space is totally disconnected. -/
instance : TotallyDisconnectedSpace Space := by
  refine ⟨fun s _ hs p hp q hq ↦ ?_⟩
  by_cases hl : ∃ n, left n ∈ s
  · obtain ⟨n, hn⟩ := hl
    have hsub := hs.subset_isClopen (isClopen_singleton_left n) ⟨left n, hn, rfl⟩
    exact (hsub hp).trans (hsub hq).symm
  · push Not at hl
    by_contra hpq
    rcases left_or_right p with ⟨n, rfl⟩ | ⟨a, rfl⟩
    · exact hl n hp
    rcases left_or_right q with ⟨n, rfl⟩ | ⟨b, rfl⟩
    · exact hl n hq
    obtain ⟨k, hk⟩ : ∃ k, a k ≠ b k := by
      by_contra h
      push Not at h
      exact hpq (congrArg right (funext h))
    let u : Set Space := {z | ∀ c, z = right c → c k = a k}
    let v : Set Space := {z | ∀ c, z = right c → c k ≠ a k}
    have hleft : ∀ (w : Set Space), (∀ n, left n ∈ w) → left ⁻¹' w ∈ hyperfilter ℕ :=
      fun w hw ↦ univ_mem' hw
    have hu : IsOpen u := by
      refine isOpen_iff.2 ⟨?_, fun _ ↦ hleft u fun n c h ↦ absurd h (left_ne_right n c)⟩
      have : right ⁻¹' u = {c | c k = a k} := by
        ext c
        exact ⟨fun h ↦ h c rfl, fun h c' hc' ↦ right_injective hc' ▸ h⟩
      rw [this]
      exact (continuous_apply (A := fun _ : ℕ ↦ Bool) k).isOpen_preimage ({a k} : Set Bool)
        (isOpen_discrete _)
    have hv : IsOpen v := by
      refine isOpen_iff.2 ⟨?_, fun _ ↦ hleft v fun n c h ↦ absurd h (left_ne_right n c)⟩
      have : right ⁻¹' v = {c | c k ≠ a k} := by
        ext c
        exact ⟨fun h ↦ h c rfl, fun h c' hc' ↦ right_injective hc' ▸ h⟩
      rw [this]
      exact (continuous_apply (A := fun _ : ℕ ↦ Bool) k).isOpen_preimage ({a k} : Set Bool)ᶜ
        (isOpen_discrete _)
    have hcover : s ⊆ u ∪ v := by
      intro z _
      by_cases h : ∀ c, z = right c → c k = a k
      · exact Or.inl h
      · push Not at h
        obtain ⟨c, rfl, hc⟩ := h
        exact Or.inr fun c' hc' ↦ right_injective hc' ▸ hc
    obtain ⟨z, hzs, hzu, hzv⟩ := hs u v hu hv hcover
      ⟨right a, hp, fun c hc ↦ right_injective hc ▸ rfl⟩
      ⟨right b, hq, fun c hc ↦ right_injective hc ▸ fun h ↦ hk h.symm⟩
    rcases left_or_right z with ⟨n, rfl⟩ | ⟨c, rfl⟩
    · exact hl n hzs
    · exact hzv c rfl (hzu c rfl)

/-- The indicator function of a point of `ℕ`. -/
def indicator (n : ℕ) : ℕ → Bool := fun k ↦ decide (k = n)

/-- The indicator functions converge to the zero sequence in the Cantor space. -/
theorem tendsto_indicator : Tendsto indicator atTop (𝓝 fun _ ↦ false) := by
  refine tendsto_pi_nhds.2 fun k ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop k] with n hn
  simp [indicator, hn.ne]

/-- The space is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace : ¬ TopologyByExample.SequentiallyDiscreteSpace Space := by
  intro h
  have ht : Tendsto (fun n ↦ right (indicator n)) atTop (𝓝 (right fun _ ↦ false)) :=
    (continuous_right.tendsto _).comp tendsto_indicator
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _ ht).exists
  have := congrFun (right_injective hn) n
  simp [indicator] at this

end TopologyByExample.UltrafilterCantorSum

end

end _Consolidated_009
