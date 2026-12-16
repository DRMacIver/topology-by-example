/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Order.Sum.Lattice
public import Mathlib.SetTheory.Ordinal.Topology
import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.Order.MonotoneContinuity
import Mathlib.Topology.Order.WithTop
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle04
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Compactness.Bundle02
import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Spaces.OrderAndOrdinal.Bundle05`

Consolidated from 21 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.AlteredLongRay
section _Consolidated_001

/-!
# The altered long ray

The *altered long ray* is the long ray `L = ω₁ × [0, 1)` with one more point `∞`. The long ray is
an open subspace with its own topology, and the neighbourhoods of `∞` are the sets containing some

  `U α = {∞} ∪ {(β, t) : β ≥ α, t > 0}`,  `α < ω₁`.

So `∞` is approached along the long end of `L`, but only through the open intervals
`{β} × (0, 1)`, never through the points `(β, 0)`.

## Choice of type

`TopologyByExample.AlteredLongRay` is `Option LongRay`, with `none` the point `∞`, and the topology
in which a set `s` is open when its trace on the long ray is open and, if `∞ ∈ s`, `s` contains some
`U α`.

## Main statements

* `TopologyByExample.AlteredLongRay.functionallyHausdorffSpace`: the identity onto the closed long
  ray `L ∪ {∞}` is a continuous bijection, and the closed long ray is functionally Hausdorff.
* `TopologyByExample.AlteredLongRay.seqCompactSpace`, `.preconnectedSpace`,
  `.not_isMeagre_univ` (through `.baireSpace`).
* `TopologyByExample.AlteredLongRay.not_pathPreconnectedSpace`: the long ray is open and
  sequentially closed, since a sequence of the long ray is bounded and cannot approach `∞`.
* `TopologyByExample.AlteredLongRay.not_countableChainCondition`,
  `.not_locallyConnectedSpace`, `.not_totallyPathDisconnectedSpace`.
* `TopologyByExample.AlteredLongRay.not_semiregularSpace`: the interior of the closure of `U γ`
  contains `(γ + 1, 0)`, so no regular open set lies between `∞` and `U 0`.
* `TopologyByExample.AlteredLongRay.not_regular_at_infty`: the closed set of the points `(β, 0)`
  and the point `∞` have no disjoint neighbourhoods.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 47.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Prod.Lex

namespace TopologyByExample

namespace LongRay

/-- The points `(β, t)` of the long ray with `β ≥ α` and `t > 0`. -/
def upper (α : OmegaOne) : Set LongRay := {p | α ≤ (ofLex p).1 ∧ icoZero < (ofLex p).2}

/-- The sets `TopologyByExample.LongRay.upper` decrease. -/
theorem upper_anti {α β : OmegaOne} (h : α ≤ β) : upper β ⊆ upper α :=
  fun _ hp ↦ ⟨h.trans hp.1, hp.2⟩

/-- `0 < 1/2` in `[0, 1)`. -/
theorem icoZero_lt_icoHalf : icoZero < icoHalf := show (0 : ℝ) < 1 / 2 by norm_num

/-- The point `(α, 1/2)` lies in `TopologyByExample.LongRay.upper α`. -/
theorem toLex_half_mem_upper (α : OmegaOne) : toLex (α, icoHalf) ∈ upper α :=
  ⟨le_rfl, icoZero_lt_icoHalf⟩

/-- The set `TopologyByExample.LongRay.upper α` is open: each of its points `(β, t)` lies in the
open interval from `(β, 0)` to `(β + 1, 0)`, which lies in it. -/
theorem isOpen_upper (α : OmegaOne) : IsOpen (upper α) := by
  refine isOpen_iff_forall_mem_open.2 fun p hp ↦ ?_
  obtain ⟨⟨β, t⟩, rfl⟩ := toLex.surjective p
  obtain ⟨hαβ, ht⟩ := hp
  refine ⟨Ioo (toLex (β, icoZero)) (toLex (Order.succ β, icoZero)), fun q hq ↦ ?_, isOpen_Ioo,
    toLex_lt_toLex.2 (Or.inr ⟨rfl, ht⟩), toLex_lt_toLex.2 (Or.inl (Order.lt_succ β))⟩
  obtain ⟨⟨γ, s⟩, rfl⟩ := toLex.surjective q
  obtain ⟨h₁, h₂⟩ := hq
  rcases toLex_lt_toLex.1 h₁ with h₁ | ⟨h₁, h₁'⟩
  · rcases toLex_lt_toLex.1 h₂ with h₂ | ⟨-, h₂⟩
    · exact absurd (Order.lt_succ_iff.1 h₂) (not_le.2 h₁)
    · exact absurd h₂ (not_lt.2 (icoZero_le s))
  · exact ⟨hαβ.trans h₁.le, h₁'⟩

/-- The point `(γ + 1, 0)` is the least upper bound of the points `(γ, t)`, `t > 0`, so it lies in
the closure of `TopologyByExample.LongRay.upper γ`. -/
theorem toLex_succ_mem_closure_upper (γ : OmegaOne) :
    toLex (Order.succ γ, icoZero) ∈ closure (upper γ) := by
  set s : Set LongRay := upper γ ∩ Iio (toLex (Order.succ γ, icoZero))
  have hs : s.Nonempty := ⟨_, toLex_half_mem_upper γ, toLex_lt_toLex.2 (Or.inl (Order.lt_succ γ))⟩
  have hlub : IsLUB s (toLex (Order.succ γ, icoZero)) := by
    refine ⟨fun p hp ↦ hp.2.le, fun v hv ↦ ?_⟩
    by_contra! hvlt
    obtain ⟨⟨δ, r⟩, rfl⟩ := toLex.surjective v
    have hδ : δ ≤ γ := by
      rcases toLex_lt_toLex.1 hvlt with h | ⟨-, h⟩
      · exact Order.lt_succ_iff.1 h
      · exact absurd h (not_lt.2 (icoZero_le r))
    let r' : Ico (0 : ℝ) 1 := ⟨((r : ℝ) + 1) / 2, by linarith [r.property.1],
      by linarith [r.property.2]⟩
    have hrr' : r < r' := show (r : ℝ) < ((r : ℝ) + 1) / 2 by linarith [r.property.2]
    have hmem : toLex (γ, r') ∈ s :=
      ⟨⟨le_rfl, (icoZero_le r).trans_lt hrr'⟩, toLex_lt_toLex.2 (Or.inl (Order.lt_succ γ))⟩
    rcases toLex_le_toLex.1 (hv hmem) with h | ⟨h, h'⟩
    · exact absurd hδ (not_le.2 h)
    · exact absurd h' (not_le.2 hrr')
  exact closure_mono inter_subset_left (hlub.mem_closure hs)

end LongRay

open LongRay

/-- The altered long ray: the long ray with a point `∞` (`none`) added, whose neighbourhoods
contain the sets `{∞} ∪ {(β, t) : β ≥ α, t > 0}`. -/
def AlteredLongRay : Type := Option LongRay

namespace AlteredLongRay

/-- The point at infinity. -/
def infty : AlteredLongRay := none

/-- The inclusion of the long ray. -/
def ofLongRay : LongRay → AlteredLongRay := some

/-- The inclusion of the long ray is injective. -/
theorem ofLongRay_injective : Injective ofLongRay := Option.some_injective _

/-- No point of the long ray is the point at infinity. -/
theorem ofLongRay_ne_infty (x : LongRay) : ofLongRay x ≠ infty := Option.some_ne_none x

/-- Every point is the point at infinity or a point of the long ray. -/
theorem eq_infty_or_exists (z : AlteredLongRay) : z = infty ∨ ∃ x, z = ofLongRay x := by
  cases z with
  | none => exact Or.inl rfl
  | some x => exact Or.inr ⟨x, rfl⟩

/-- The basic neighbourhood `{∞} ∪ {(β, t) : β ≥ α, t > 0}` of the point at infinity. -/
def U (α : OmegaOne) : Set AlteredLongRay := insert infty (ofLongRay '' upper α)

/-- The basic neighbourhoods decrease. -/
theorem U_anti {α β : OmegaOne} (h : α ≤ β) : U β ⊆ U α :=
  insert_subset_insert (image_mono (upper_anti h))

/-- A point of the long ray lies in `U α` if and only if it lies in `upper α`. -/
theorem ofLongRay_mem_U {α : OmegaOne} {x : LongRay} : ofLongRay x ∈ U α ↔ x ∈ upper α := by
  refine ⟨fun h ↦ ?_, fun h ↦ mem_insert_of_mem _ (mem_image_of_mem _ h)⟩
  rcases mem_insert_iff.1 h with h | ⟨y, hy, hyx⟩
  · exact absurd h (ofLongRay_ne_infty x)
  · exact ofLongRay_injective hyx ▸ hy

/-- The topology of the altered long ray. -/
instance instTopologicalSpace : TopologicalSpace AlteredLongRay where
  IsOpen s := IsOpen (ofLongRay ⁻¹' s) ∧ (infty ∈ s → ∃ α, U α ⊆ s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨⊥, subset_univ _⟩⟩
  isOpen_inter s t hs ht := ⟨hs.1.inter ht.1, fun h ↦ by
    obtain ⟨α, hα⟩ := hs.2 h.1
    obtain ⟨β, hβ⟩ := ht.2 h.2
    exact ⟨max α β, subset_inter ((U_anti (le_max_left _ _)).trans hα)
      ((U_anti (le_max_right _ _)).trans hβ)⟩⟩
  isOpen_sUnion S hS := ⟨by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun s hs ↦ (hS s hs).1, fun ⟨s, hs, h⟩ ↦ by
    obtain ⟨α, hα⟩ := (hS s hs).2 h
    exact ⟨α, hα.trans (subset_sUnion_of_mem hs)⟩⟩

/-- The open sets of the altered long ray. -/
theorem isOpen_iff {s : Set AlteredLongRay} :
    IsOpen s ↔ IsOpen (ofLongRay ⁻¹' s) ∧ (infty ∈ s → ∃ α, U α ⊆ s) :=
  Iff.rfl

/-- The basic neighbourhoods of the point at infinity are open. -/
theorem isOpen_U (α : OmegaOne) : IsOpen (U α) := by
  refine isOpen_iff.2 ⟨?_, fun _ ↦ ⟨α, subset_rfl⟩⟩
  convert isOpen_upper α using 1
  ext x
  exact ofLongRay_mem_U

/-- The long ray is an open subspace of the altered long ray, with its own topology. -/
theorem isOpenEmbedding_ofLongRay : IsOpenEmbedding ofLongRay := by
  refine .of_continuous_injective_isOpenMap (continuous_def.2 fun s hs ↦ hs.1)
    ofLongRay_injective fun V hV ↦ isOpen_iff.2 ⟨?_, fun ⟨x, _, hx⟩ ↦
      absurd hx (ofLongRay_ne_infty x)⟩
  rwa [preimage_image_eq _ ofLongRay_injective]

/-- The inclusion of the long ray is continuous. -/
theorem continuous_ofLongRay : Continuous ofLongRay := isOpenEmbedding_ofLongRay.continuous

/-- The sets `U α` form a neighbourhood base at the point at infinity. -/
theorem hasBasis_nhds_infty : (𝓝 infty).HasBasis (fun _ : OmegaOne ↦ True) U :=
  ⟨fun s ↦ ⟨fun hs ↦ by
    obtain ⟨t, hts, ht, hit⟩ := mem_nhds_iff.1 hs
    obtain ⟨α, hα⟩ := (isOpen_iff.1 ht).2 hit
    exact ⟨α, trivial, hα.trans hts⟩,
    fun ⟨α, _, hα⟩ ↦ mem_of_superset ((isOpen_U α).mem_nhds (mem_insert _ _)) hα⟩⟩

/-- The long ray is dense in the altered long ray: each `U α` contains `(α, 1/2)`. -/
theorem denseRange_ofLongRay : DenseRange ofLongRay := by
  intro z
  rcases eq_infty_or_exists z with rfl | ⟨x, rfl⟩
  · exact (mem_closure_iff_nhds_basis hasBasis_nhds_infty).2 fun α _ ↦
      ⟨_, mem_range_self (toLex (α, icoHalf)), ofLongRay_mem_U.2 (toLex_half_mem_upper α)⟩
  · exact subset_closure (mem_range_self x)

/-! ### Values -/

/-- The identity from the altered long ray to the closed long ray `L ∪ {∞}`. -/
def toClosedLongRay (z : AlteredLongRay) : OnePoint LongRay :=
  Option.elim z OnePoint.infty fun x ↦ (x : OnePoint LongRay)

/-- The identity onto the closed long ray is injective. -/
theorem toClosedLongRay_injective : Injective toClosedLongRay := by
  intro z w h
  rcases eq_infty_or_exists z with rfl | ⟨x, rfl⟩ <;>
    rcases eq_infty_or_exists w with rfl | ⟨y, rfl⟩
  · rfl
  · exact absurd h.symm (OnePoint.coe_ne_infty y)
  · exact absurd h (OnePoint.coe_ne_infty x)
  · exact congrArg ofLongRay (OnePoint.coe_injective h)

/-- The identity onto the closed long ray is continuous: on the long ray it is the inclusion, and a
neighbourhood `{∞} ∪ (L ∖ K)` of `∞` in the closed long ray, `K` compact and so bounded by some
`b`, contains the image of `U (b.1 + 1)`. -/
theorem continuous_toClosedLongRay : Continuous toClosedLongRay := by
  refine continuous_iff_continuousAt.2 fun z ↦ ?_
  rcases eq_infty_or_exists z with rfl | ⟨x, rfl⟩
  · refine (hasBasis_nhds_infty.tendsto_iff OnePoint.hasBasis_nhds_infty).2
      fun K ⟨_, hKk⟩ ↦ ?_
    obtain ⟨b, hb⟩ := hKk.bddAbove
    refine ⟨Order.succ (ofLex b).1, trivial, fun w hw ↦ ?_⟩
    rcases eq_infty_or_exists w with rfl | ⟨p, rfl⟩
    · exact Or.inr rfl
    · have hp := ofLongRay_mem_U.1 hw
      refine Or.inl ⟨p, fun hpK ↦ ?_, rfl⟩
      obtain ⟨⟨β, t⟩, rfl⟩ := toLex.surjective b
      obtain ⟨⟨γ, s⟩, rfl⟩ := toLex.surjective p
      have h := hb hpK
      have hp1 : Order.succ β ≤ γ := hp.1
      rcases toLex_le_toLex.1 h with h | ⟨h, -⟩
      · exact absurd hp1 (not_le.2 (h.trans (Order.lt_succ β)))
      · subst h
        exact absurd hp1 (not_le.2 (Order.lt_succ _))
  · exact isOpenEmbedding_ofLongRay.continuousAt_iff.1 OnePoint.continuous_coe.continuousAt

/-- **The altered long ray is functionally Hausdorff**: the identity onto the closed long ray is a
continuous injection, and the closed long ray, compact and Hausdorff, is functionally
Hausdorff. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace AlteredLongRay := by
  refine functionallyHausdorffSpace_iff_real.2 fun x y hxy ↦ ?_
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.1
    (inferInstance : FunctionallyHausdorffSpace (OnePoint LongRay)) _ _
    (toClosedLongRay_injective.ne hxy)
  exact ⟨f.comp ⟨_, continuous_toClosedLongRay⟩, hf⟩

/-- **The altered long ray is sequentially compact**: a sequence takes the value `∞` infinitely
often, or has a tail in the sequentially compact long ray. -/
theorem seqCompactSpace : SeqCompactSpace AlteredLongRay := by
  refine ⟨fun x _ ↦ ?_⟩
  by_cases h : ∃ᶠ n in atTop, x n = infty
  · obtain ⟨φ, hφ, hφx⟩ := extraction_of_frequently_atTop h
    refine ⟨infty, mem_univ _, φ, hφ, ?_⟩
    have : x ∘ φ = fun _ ↦ infty := funext hφx
    rw [this]
    exact tendsto_const_nhds
  · rw [not_frequently] at h
    let y : ℕ → LongRay := fun n ↦ Option.getD (x n) ⊥
    have hy : ∀ᶠ n in atTop, ofLongRay (y n) = x n := h.mono fun n hn ↦ by
      rcases eq_infty_or_exists (x n) with hx | ⟨p, hx⟩
      · exact absurd hx hn
      · simp only [y, hx]
        rfl
    obtain ⟨a, ψ, hψ, ha⟩ := SeqCompactSpace.tendsto_subseq y
    refine ⟨ofLongRay a, mem_univ _, ψ, hψ, ?_⟩
    exact ((continuous_ofLongRay.tendsto a).comp ha).congr' (hψ.tendsto_atTop.eventually hy)

/-- **The altered long ray is connected**: the long ray is connected and dense. -/
theorem preconnectedSpace : PreconnectedSpace AlteredLongRay :=
  ⟨by simpa [denseRange_ofLongRay.closure_range] using
    (isPreconnected_range continuous_ofLongRay).closure⟩

/-- The long ray is sequentially closed in the altered long ray: the first coordinates of a
sequence of the long ray are bounded by some `c < ω₁`, so the neighbourhood `U (c + 1)` of `∞`
contains none of its terms. -/
theorem isSeqClosed_range : IsSeqClosed (range ofLongRay) := by
  intro x w hx hw
  choose y hy using hx
  rcases eq_infty_or_exists w with rfl | ⟨p, rfl⟩
  · obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable
      (countable_range fun n ↦ (ofLex (y n)).1)
    obtain ⟨n, hn⟩ := (hw.eventually
      (hasBasis_nhds_infty.mem_of_mem (i := Order.succ c) trivial)).exists
    rw [← hy n] at hn
    exact absurd (hc (mem_range_self n))
      (not_le.2 ((Order.lt_succ c).trans_le (ofLongRay_mem_U.1 hn).1))
  · exact mem_range_self p

/-- **The altered long ray is not path connected**: the long ray is open and sequentially closed,
so no path leaves it for `∞`. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace AlteredLongRay := fun h ↦ by
  obtain ⟨x, hx⟩ := Joined.mem_of_isOpen_of_isSeqClosed isOpenEmbedding_ofLongRay.isOpen_range
    isSeqClosed_range (h.joined (ofLongRay ⊥) infty) ⟨⊥, rfl⟩
  exact ofLongRay_ne_infty x hx

/-- **The altered long ray is not totally path disconnected**: two distinct points of the long
ray are joined by a path. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace AlteredLongRay :=
  fun h ↦ by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne LongRay
  exact hxy (ofLongRay_injective (h.eq_of_joined _ _
    ((PathPreconnectedSpace.joined x y).map continuous_ofLongRay)))

/-- **The altered long ray does not satisfy the countable chain condition**, since its open
subspace, the long ray, does not. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set AlteredLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := fun h ↦ LongRay.not_countableChainCondition fun S hS hdisj ↦ by
  have himage : (image ofLongRay '' S).Countable := by
    refine h _ (fun t ⟨s, hs, hst⟩ ↦ hst ▸ ⟨isOpenEmbedding_ofLongRay.isOpenMap s (hS s hs).1,
      (hS s hs).2.image _⟩) ?_
    rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
    have hst : s ≠ t := fun h ↦ hne (h ▸ rfl)
    exact (disjoint_image_iff ofLongRay_injective).2 (hdisj hs ht hst)
  exact (himage.preimage (image_injective.2 ofLongRay_injective)).mono
    fun s hs ↦ show image ofLongRay s ∈ image ofLongRay '' S from mem_image_of_mem _ hs

/-- **The altered long ray is not locally connected.** A connected neighbourhood `V` of `∞` inside
`U 0` contains some `U γ`. It is covered by the disjoint open sets `U (γ + 1)` and the points of
`U 0` with first coordinate at most `γ`, and meets both, at `∞` and at `(γ, 1/2)`. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace AlteredLongRay := fun h ↦ by
  obtain ⟨V, hV, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.1 h infty (U ⊥)
    ((isOpen_U ⊥).mem_nhds (mem_insert _ _))
  obtain ⟨γ, -, hγ⟩ := hasBasis_nhds_infty.mem_iff.1 hV
  set O₂ : Set AlteredLongRay :=
    ofLongRay '' (upper ⊥ ∩ Iio (toLex (Order.succ γ, icoZero)))
  have hO₂ : IsOpen O₂ :=
    isOpenEmbedding_ofLongRay.isOpenMap _ ((isOpen_upper ⊥).inter isOpen_Iio)
  have hcover : V ⊆ U (Order.succ γ) ∪ O₂ := by
    intro v hv
    rcases eq_infty_or_exists v with rfl | ⟨p, rfl⟩
    · exact Or.inl (mem_insert _ _)
    · have hp := ofLongRay_mem_U.1 (hVU hv)
      by_cases hpγ : Order.succ γ ≤ (ofLex p).1
      · exact Or.inl (ofLongRay_mem_U.2 ⟨hpγ, hp.2⟩)
      · refine Or.inr ⟨p, ⟨hp, ?_⟩, rfl⟩
        obtain ⟨⟨β, t⟩, rfl⟩ := toLex.surjective p
        exact toLex_lt_toLex.2 (Or.inl (not_le.1 hpγ))
  obtain ⟨z, hzV, hz₁, hz₂⟩ := hVc (U (Order.succ γ)) O₂ (isOpen_U _) hO₂ hcover
    ⟨infty, mem_of_mem_nhds hV, mem_insert _ _⟩
    ⟨ofLongRay (toLex (γ, icoHalf)), hγ (ofLongRay_mem_U.2 (toLex_half_mem_upper γ)),
      _, ⟨upper_anti bot_le (toLex_half_mem_upper γ), toLex_lt_toLex.2 (Or.inl (Order.lt_succ γ))⟩,
      rfl⟩
  obtain ⟨p, ⟨-, hp⟩, rfl⟩ := hz₂
  have h₁ := (ofLongRay_mem_U.1 hz₁).1
  obtain ⟨⟨β, t⟩, rfl⟩ := toLex.surjective p
  rcases toLex_lt_toLex.1 (show toLex (β, t) < toLex (Order.succ γ, icoZero) from hp) with
    h | ⟨-, h⟩
  · exact absurd h₁ (not_le.2 h)
  · exact absurd h (not_lt.2 (icoZero_le t))

/-- **The altered long ray is a Baire space**: the long ray, locally compact and Hausdorff, is a
dense open Baire subspace. -/
theorem baireSpace : BaireSpace AlteredLongRay := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  have hd : Dense (⋂ n, ofLongRay ⁻¹' f n) :=
    dense_iInter_of_isOpen (fun n ↦ (hfo n).preimage continuous_ofLongRay)
      fun n ↦ (hfd n).preimage isOpenEmbedding_ofLongRay.isOpenMap
  refine (denseRange_ofLongRay.dense_image continuous_ofLongRay hd).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  exact mem_iInter.2 fun n ↦ mem_iInter.1 hx n

/-- The altered long ray is nonempty. -/
instance : Nonempty AlteredLongRay := ⟨infty⟩

/-- **The altered long ray is of the second category in itself**: it is a nonempty Baire
space. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set AlteredLongRay) :=
  haveI := baireSpace
  not_isMeagre_univ_of_baireSpace

/-- In the altered long ray, the points of the open interval from `(γ, 1/2)` to `(γ + 1, 1/2)` lie
in the closure of `U γ`: those with positive second coordinate lie in `U γ`, and the remaining
point `(γ + 1, 0)` is a limit of the points `(γ, t)`. -/
theorem image_Ioo_subset_closure_U (γ : OmegaOne) :
    ofLongRay '' Ioo (toLex (γ, icoHalf)) (toLex (Order.succ γ, icoHalf)) ⊆ closure (U γ) := by
  rintro _ ⟨p, ⟨h₁, h₂⟩, rfl⟩
  refine closure_mono (subset_insert _ _)
    (image_closure_subset_closure_image continuous_ofLongRay (mem_image_of_mem _ ?_))
  obtain ⟨⟨δ, s⟩, rfl⟩ := toLex.surjective p
  by_cases hs : icoZero < s
  · rcases toLex_lt_toLex.1 h₁ with h | ⟨h, -⟩
    · exact subset_closure ⟨h.le, hs⟩
    · exact subset_closure ⟨h.le, hs⟩
  · have hs0 : s = icoZero := le_antisymm (not_lt.1 hs) (icoZero_le s)
    subst hs0
    have hγδ : γ < δ := by
      rcases toLex_lt_toLex.1 h₁ with h | ⟨-, h⟩
      · exact h
      · exact absurd h (not_lt.2 (icoZero_le _))
    have hδ : δ = Order.succ γ := by
      rcases toLex_lt_toLex.1 h₂ with h | ⟨h, -⟩
      · exact absurd (Order.lt_succ_iff.1 h) (not_le.2 hγδ)
      · exact h
    subst hδ
    exact toLex_succ_mem_closure_upper γ

/-- **The altered long ray is not semiregular.** A regular open set `W` with `∞ ∈ W ⊆ U 0`
contains some `U γ`, hence the interior of the closure of `U γ`, which contains the open set of the
points between `(γ, 1/2)` and `(γ + 1, 1/2)`, among them `(γ + 1, 0) ∉ U 0`. -/
theorem not_semiregularSpace : ¬SemiregularSpace AlteredLongRay := fun ⟨hB⟩ ↦ by
  obtain ⟨W, hWB, hiW, hWU⟩ := hB.exists_subset_of_mem_open (mem_insert infty _) (isOpen_U ⊥)
  obtain ⟨γ, hγ⟩ := (isOpen_iff.1 (hB.isOpen hWB)).2 hiW
  have hO : IsOpen (ofLongRay '' Ioo (toLex (γ, icoHalf)) (toLex (Order.succ γ, icoHalf))) :=
    isOpenEmbedding_ofLongRay.isOpenMap _ isOpen_Ioo
  have hmem : ofLongRay (toLex (Order.succ γ, icoZero)) ∈ W := by
    rw [← (hWB : interior (closure W) = W)]
    refine interior_maximal ((image_Ioo_subset_closure_U γ).trans (closure_mono hγ)) hO
      ⟨_, ⟨toLex_lt_toLex.2 (Or.inl (Order.lt_succ γ)),
        (show toLex (Order.succ γ, icoZero) < toLex (Order.succ γ, icoHalf) from
          toLex_lt_toLex.2 (Or.inr ⟨rfl, icoZero_lt_icoHalf⟩))⟩, rfl⟩
  exact lt_irrefl _ (ofLongRay_mem_U.1 (hWU hmem)).2

/-- **The altered long ray is not regular at `∞`**: the set of the points `(β, 0)` is closed and
does not contain `∞`, but every open set containing it meets every open set containing `∞`. -/
theorem not_regular_at_infty :
    IsClosed (ofLongRay '' {p | (ofLex p).2 = icoZero}) ∧
      infty ∉ ofLongRay '' {p | (ofLex p).2 = icoZero} ∧
      ∀ V W : Set AlteredLongRay, IsOpen V → IsOpen W →
        ofLongRay '' {p | (ofLex p).2 = icoZero} ⊆ V → infty ∈ W → (V ∩ W).Nonempty := by
  refine ⟨?_, fun ⟨x, _, hx⟩ ↦ ofLongRay_ne_infty x hx, fun V W hV hW hAV hiW ↦ ?_⟩
  · rw [← isOpen_compl_iff]
    convert isOpen_U ⊥ using 1
    ext z
    rcases eq_infty_or_exists z with rfl | ⟨p, rfl⟩
    · simp only [mem_compl_iff, mem_image, not_exists, not_and]
      exact ⟨fun _ ↦ mem_insert _ _, fun _ x _ hx ↦ ofLongRay_ne_infty x hx⟩
    · rw [ofLongRay_mem_U, mem_compl_iff, (ofLongRay_injective.mem_set_image)]
      simp only [LongRay.upper, mem_ofPred_eq, bot_le, true_and]
      exact ⟨fun h ↦ lt_of_le_of_ne (icoZero_le _) (Ne.symm h), fun h h' ↦ h.ne' h'⟩
  · obtain ⟨γ, hγ⟩ := (isOpen_iff.1 hW).2 hiW
    have hγV : toLex (γ, icoZero) ∈ ofLongRay ⁻¹' V := hAV ⟨_, rfl, rfl⟩
    obtain ⟨u, hu, hIco⟩ := exists_Ico_subset_of_mem_nhds
      ((isOpen_iff.1 hV).1.mem_nhds hγV) (exists_gt _)
    obtain ⟨q, hq₁, hq₂⟩ := exists_between (lt_min hu (show toLex (γ, icoZero) < toLex (γ, icoHalf)
      from toLex_lt_toLex.2 (Or.inr ⟨rfl, icoZero_lt_icoHalf⟩)))
    refine ⟨ofLongRay q, hIco ⟨hq₁.le, hq₂.trans_le (min_le_left _ _)⟩, hγ ?_⟩
    refine ofLongRay_mem_U.2 ?_
    have hq₃ := hq₂.trans_le (min_le_right _ _)
    obtain ⟨⟨δ, s⟩, rfl⟩ := toLex.surjective q
    have hδ : δ = γ := ProdLex.fst_eq_of_mem_Ioo ⟨hq₁, hq₃⟩
    subst hδ
    rcases toLex_lt_toLex.1 hq₁ with h | ⟨-, h⟩
    · exact absurd h (lt_irrefl _)
    · exact ⟨le_rfl, h⟩

end AlteredLongRay

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ClubFan
section _Consolidated_002

/-!
# The club fan

For a type `ι`, the *club fan* `ClubFan ι` consists of the countable ordinals, all isolated,
together with one further point `apex i` for each `i : ι`; a set is a neighbourhood of `apex i`
when it contains `apex i` and the isolated points of some closed unbounded set of ordinals.

Since countably many clubs intersect in a club, the club fan is a T₁ P-space. Its apexes are not
isolated, so for nonempty `ι` it is not discrete, and therefore not first countable, not
sequential, not weakly locally compact and not core-compact. Its isolated points are clopen, so it
is not locally connected at an apex. It is not radial: given a well-ordered family of isolated
points converging to an apex, the club of closure points of a suitable function contains no tail
of the family. Finally `ClubFan ℕ` is not countably metacompact, because the open neighbourhoods
of the countably many apexes all share an isolated point.

With countable `ι` the space has `ℵ₁` points.

These are standard arguments about the club filter; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Cardinal

namespace TopologyByExample

universe u

/-- The club fan over `ι`: the countable ordinals, isolated, and one apex for each `i : ι` whose
neighbourhoods are generated by the closed unbounded sets of ordinals. -/
def ClubFan (ι : Type u) : Type u := OrdinalCombinatorics.OmegaOne ⊕ ι

namespace ClubFan

local notation "Ω" => OrdinalCombinatorics.OmegaOne

open OrdinalCombinatorics (omegaOne_cof_ne_aleph0 exists_bound_of_countable)

variable {ι : Type u}

/-- The isolated point of the club fan attached to a countable ordinal. -/
def ord (a : Ω) : ClubFan ι := Sum.inl a

/-- The apex of the club fan with index `i`. -/
def apex (i : ι) : ClubFan ι := Sum.inr i

theorem ord_injective : Function.Injective (ord : Ω → ClubFan ι) := Sum.inl_injective

theorem apex_injective : Function.Injective (apex : ι → ClubFan ι) := Sum.inr_injective

theorem ord_ne_apex (a : Ω) (i : ι) : (ord a : ClubFan ι) ≠ apex i := Sum.inl_ne_inr

theorem ord_or_apex (x : ClubFan ι) : (∃ a, x = ord a) ∨ ∃ i, x = apex i := by
  rcases x with a | i
  · exact Or.inl ⟨a, rfl⟩
  · exact Or.inr ⟨i, rfl⟩

instance : TopologicalSpace (ClubFan ι) where
  IsOpen U := ∀ i, apex i ∈ U → ∃ C : Set Ω, IsClub C ∧ C ⊆ ord ⁻¹' U
  isOpen_univ _ _ := ⟨univ, IsClub.univ, subset_univ _⟩
  isOpen_inter U V hU hV i hi := by
    obtain ⟨C, hC, hCU⟩ := hU i hi.1
    obtain ⟨D, hD, hDV⟩ := hV i hi.2
    exact ⟨C ∩ D, hC.inter omegaOne_cof_ne_aleph0 hD, fun a ha ↦ ⟨hCU ha.1, hDV ha.2⟩⟩
  isOpen_sUnion S hS i hi := by
    obtain ⟨U, hU, hiU⟩ := hi
    obtain ⟨C, hC, hCU⟩ := hS U hU i hiU
    exact ⟨C, hC, fun a ha ↦ ⟨U, hU, hCU ha⟩⟩

theorem isOpen_iff {U : Set (ClubFan ι)} :
    IsOpen U ↔ ∀ i, apex i ∈ U → ∃ C : Set Ω, IsClub C ∧ C ⊆ ord ⁻¹' U :=
  Iff.rfl

/-- A set containing no apex is open. -/
theorem isOpen_of_apex_notMem {U : Set (ClubFan ι)} (h : ∀ i, apex i ∉ U) : IsOpen U :=
  isOpen_iff.2 fun i hi ↦ absurd hi (h i)

theorem isOpen_singleton_ord (a : Ω) : IsOpen ({ord a} : Set (ClubFan ι)) :=
  isOpen_of_apex_notMem fun i hi ↦ ord_ne_apex a i (mem_singleton_iff.1 hi).symm

/-- An apex together with the isolated points of a club is an open set. -/
theorem isOpen_insert_apex (i : ι) {C : Set Ω} (hC : IsClub C) :
    IsOpen (insert (apex i) (ord '' C) : Set (ClubFan ι)) :=
  isOpen_iff.2 fun _ _ ↦ ⟨C, hC, fun a ha ↦ Or.inr ⟨a, ha, rfl⟩⟩

theorem mem_nhds_apex_iff {i : ι} {s : Set (ClubFan ι)} :
    s ∈ 𝓝 (apex i) ↔ apex i ∈ s ∧ ∃ C : Set Ω, IsClub C ∧ C ⊆ ord ⁻¹' s := by
  constructor
  · intro hs
    obtain ⟨U, hUs, hU, hiU⟩ := mem_nhds_iff.1 hs
    obtain ⟨C, hC, hCU⟩ := isOpen_iff.1 hU i hiU
    exact ⟨hUs hiU, C, hC, fun a ha ↦ hUs (hCU ha)⟩
  · rintro ⟨hi, C, hC, hCs⟩
    refine mem_of_superset ((isOpen_insert_apex i hC).mem_nhds (mem_insert _ _)) ?_
    rintro x (rfl | ⟨a, ha, rfl⟩)
    · exact hi
    · exact hCs ha

/-! ### Separation and the P-space property -/

instance : T1Space (ClubFan ι) where
  t1 x := by
    refine isOpen_compl_iff.1 (isOpen_iff.2 fun i _ ↦ ?_)
    obtain ⟨a, rfl⟩ | ⟨j, rfl⟩ := ord_or_apex x
    · exact ⟨Ioi a, isClub_Ioi a, fun b hb h ↦ (ne_of_gt hb) (ord_injective h)⟩
    · exact ⟨univ, IsClub.univ, fun b _ h ↦ ord_ne_apex b j h⟩

instance : PSpace (ClubFan ι) where
  isOpen_of_isGδ s hs := by
    obtain ⟨T, hTo, hTc, rfl⟩ := hs
    refine isOpen_iff.2 fun i hi ↦ ?_
    have hex : ∀ t : T, ∃ C : Set Ω, IsClub C ∧ C ⊆ ord ⁻¹' (t : Set (ClubFan ι)) :=
      fun t ↦ isOpen_iff.1 (hTo t t.property) i (hi t t.property)
    choose C hC hCt using hex
    have := hTc.to_subtype
    exact ⟨⋂ t, C t, IsClub.iInter_of_countable omegaOne_cof_ne_aleph0 hC,
      fun a ha t ht ↦ hCt ⟨t, ht⟩ (mem_iInter.1 ha ⟨t, ht⟩)⟩

instance : SequentiallyDiscreteSpace (ClubFan ι) := PSpace.sequentiallyDiscreteSpace

instance : AnticompactSpace (ClubFan ι) := anticompactSpace_of_pSpace_of_t1Space

instance : KCSpace (ClubFan ι) := kcSpace_of_anticompactSpace_of_t1Space

instance : UniqueSequentialLimitsSpace (ClubFan ι) := uniqueSequentialLimitsSpace_of_kcSpace

/-! ### Failure of local properties at an apex -/

theorem not_isOpen_singleton_apex (i : ι) : ¬ IsOpen ({apex i} : Set (ClubFan ι)) := fun h ↦ by
  obtain ⟨C, hC, hCs⟩ := isOpen_iff.1 h i rfl
  obtain ⟨a, ha⟩ := hC.nonempty
  exact ord_ne_apex a i (hCs ha)

theorem not_discreteTopology [Nonempty ι] : ¬ DiscreteTopology (ClubFan ι) := fun _ ↦
  not_isOpen_singleton_apex (Classical.arbitrary ι) (isOpen_discrete _)

theorem not_firstCountableTopology [Nonempty ι] : ¬ FirstCountableTopology (ClubFan ι) :=
  fun _ ↦ not_discreteTopology (ι := ι) PSpace.discreteTopology

theorem not_secondCountableTopology [Nonempty ι] : ¬ SecondCountableTopology (ClubFan ι) :=
  fun _ ↦ not_firstCountableTopology (ι := ι) inferInstance

theorem not_sequentialSpace [Nonempty ι] : ¬ SequentialSpace (ClubFan ι) :=
  fun _ ↦ not_discreteTopology (ι := ι)
    discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace

theorem not_frechetUrysohnSpace [Nonempty ι] : ¬ FrechetUrysohnSpace (ClubFan ι) :=
  fun _ ↦ not_sequentialSpace (ι := ι) inferInstance

theorem not_weaklyLocallyCompactSpace [Nonempty ι] : ¬ WeaklyLocallyCompactSpace (ClubFan ι) :=
  fun _ ↦ not_discreteTopology (ι := ι) PSpace.discreteTopology_of_weaklyLocallyCompactSpace

theorem not_locallyCompactSpace [Nonempty ι] : ¬ LocallyCompactSpace (ClubFan ι) :=
  fun _ ↦ not_weaklyLocallyCompactSpace (ι := ι) inferInstance

theorem not_coreCompactSpace [Nonempty ι] : ¬ CoreCompactSpace (ClubFan ι) :=
  fun _ ↦ not_discreteTopology (ι := ι) PSpace.discreteTopology_of_coreCompactSpace

theorem not_locallyConnectedSpace [Nonempty ι] : ¬ LocallyConnectedSpace (ClubFan ι) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty ι›
  obtain ⟨s, ⟨hso, his, hsc⟩, -⟩ := (h.open_connected_basis (apex i)).mem_iff.1 univ_mem
  obtain ⟨C, hC, hCs⟩ := isOpen_iff.1 hso i his
  obtain ⟨a, ha⟩ := hC.nonempty
  have hclopen : IsClopen ({ord a} : Set (ClubFan ι)) :=
    ⟨isClosed_singleton, isOpen_singleton_ord a⟩
  have hsub := hsc.isPreconnected.subset_isClopen hclopen ⟨ord a, hCs ha, rfl⟩
  exact ord_ne_apex a i (mem_singleton_iff.1 (hsub his)).symm

theorem not_locallyPathConnectedSpace [Nonempty ι] :
    ¬ LocallyPathConnectedSpace (ClubFan ι) :=
  fun _ ↦ not_locallyConnectedSpace (ι := ι) inferInstance

/-- The club fan is not radial: no well-ordered family of isolated points converges to an
apex. -/
theorem not_radialSpace [Nonempty ι] : ¬ RadialSpace (ClubFan ι) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty ι›
  have hcl : apex i ∈ closure (range (ord : Ω → ClubFan ι)) := by
    refine mem_closure_iff_nhds.2 fun t ht ↦ ?_
    obtain ⟨-, C, hC, hCt⟩ := mem_nhds_apex_iff.1 ht
    obtain ⟨a, ha⟩ := hC.nonempty
    exact ⟨ord a, hCt ha, mem_range_self a⟩
  obtain ⟨S, _, _, _, hSA, hS⟩ := h.out _ _ hcl
  choose key hkey using fun s : S ↦ hSA s.property
  have htail : ∀ {C : Set Ω}, IsClub C → ∃ s : S, ∀ t ≥ s, key t ∈ C := by
    intro C hC
    obtain ⟨s, hs⟩ := eventually_atTop.1
      (hS.eventually ((isOpen_insert_apex i hC).mem_nhds (mem_insert _ _)))
    refine ⟨s, fun t ht ↦ ?_⟩
    rcases hs t ht with h | ⟨b, hb, h⟩
    · exact absurd ((hkey t).trans h) (ord_ne_apex _ _)
    · exact ord_injective (h.trans (hkey t).symm) ▸ hb
  choose σ hσ using fun β : Ω ↦ htail (isClub_Ioi β)
  have hC : IsClub {γ : Ω | ∀ β < γ, key (σ β) < γ} :=
    IsClub.diag omegaOne_cof_ne_aleph0 fun b ↦ isClub_Ioi (key (σ b))
  obtain ⟨s₀, hs₀⟩ := htail hC
  rcases le_total (σ (key s₀)) s₀ with hle | hle
  · exact lt_irrefl _ (mem_Ioi.1 (hσ (key s₀) s₀ hle))
  · exact lt_irrefl _
      (hs₀ (σ (key s₀)) hle (key s₀) (mem_Ioi.1 (hσ (key s₀) (σ (key s₀)) le_rfl)))

/-! ### Countable metacompactness -/

/-- The club fan with countably many apexes is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace (ClubFan ℕ) := by
  intro h
  let U : ℕ → Set (ClubFan ℕ) := fun n ↦ insert (apex n) (range ord)
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    isOpen_iff.2 fun _ _ ↦ ⟨univ, IsClub.univ, fun a _ ↦ Or.inr (mem_range_self a)⟩
  have hU : ∀ m k, apex m ∈ U k → m = k := by
    rintro m k (h | ⟨a, h⟩)
    · exact apex_injective h
    · exact absurd h (ord_ne_apex a m)
  obtain ⟨V, hVo, hVc, hVf, hVU⟩ := h.pointFinite_refinement (range U) (countable_range U)
    (by rintro _ ⟨n, rfl⟩; exact hUo n)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨a, rfl⟩ | ⟨n, rfl⟩ := ord_or_apex x
      · exact ⟨U 0, mem_range_self 0, Or.inr (mem_range_self a)⟩
      · exact ⟨U n, mem_range_self n, Or.inl rfl⟩)
  have hv : ∀ n : ℕ, ∃ v ∈ V, apex n ∈ v := fun n ↦ by
    have hmem : apex n ∈ ⋃₀ V := hVc ▸ mem_univ _
    exact hmem
  choose v hvV hnv using hv
  have hinj : Function.Injective v := by
    intro m n hmn
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hVU (v m) (hvV m)
    exact (hU m k (hk (hnv m))).trans (hU n k (hk (hmn ▸ hnv n))).symm
  have hex : ∀ n, ∃ C : Set Ω, IsClub C ∧ C ⊆ ord ⁻¹' v n :=
    fun n ↦ isOpen_iff.1 (hVo _ (hvV n)) n (hnv n)
  choose C hC hCv using hex
  obtain ⟨a, ha⟩ := (IsClub.iInter_of_countable omegaOne_cof_ne_aleph0 hC).nonempty
  have hinf : {w : V | ord a ∈ (w : Set (ClubFan ℕ))}.Infinite :=
    Set.infinite_of_injective_forall_mem (f := fun n ↦ (⟨v n, hvV n⟩ : V))
      (fun m n hmn ↦ hinj (congrArg Subtype.val hmn)) fun n ↦ hCv n (mem_iInter.1 ha n)
  exact hinf (hVf (ord a))

/-! ### Cardinality -/

/-- A club fan with countably many apexes has `ℵ₁` points. -/
theorem mk_eq_aleph_one {ι : Type} [Countable ι] : #(ClubFan ι) = ℵ₁ := by
  have hΩ : #Ω = ℵ₁ := by simp
  change #(Ω ⊕ ι) = _
  rw [mk_sum, lift_id, lift_id, hΩ]
  exact add_eq_left (aleph0_le_aleph 1) (mk_le_aleph0.trans (aleph0_le_aleph 1))

/-- If the continuum hypothesis fails, a club fan with countably many apexes has fewer than
continuum many points. -/
theorem mk_lt_continuum {ι : Type} [Countable ι] (h : continuum.{0} ≠ ℵ₁) :
    #(ClubFan ι) < 𝔠 :=
  mk_eq_aleph_one (ι := ι) ▸ lt_of_le_of_ne aleph_one_le_continuum h.symm

end ClubFan

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.ConeLexicographicSquare
section _Consolidated_003

/-!
# The cone over the lexicographic square

The *cone over the lexicographic square* `L` is obtained from `L × [0, 1]` by collapsing the top
`L × {1}` to a single point, the apex. Since `L` is compact, it is the one-point compactification
of `L × [0, 1)`, and this is how we define it.

It is a compact Hausdorff space that is path connected and locally connected but not locally path
connected:

* every point `(x, t)` is joined to the apex along its ray `{x} × [t, 1)`;
* `L × [0, 1)` is locally connected, as a product of locally connected spaces, and the sets of
  points above a given height, `L × (r, 1)` together with the apex, form a neighbourhood base at
  the apex of path connected sets;
* if the cone were locally path connected, so would be its open subspace `L × [0, 1)`, and hence
  `L`, the image of that subspace under the open projection; but `L` is connected and not path
  connected.

It is first countable, but neither separable (it contains `L × [0, 1)` as an open subspace) nor
completely normal. For the last we use a theorem of Katětov
(`TopologyByExample.not_completelyNormalSpace_prod`): if `X × Y` is completely normal and
`Y` contains a nontrivial convergent sequence, then every closed subset of `X` is a `G_δ`. Applied
to `L × [0, 1)` it would make `L` perfectly normal, which it is not.

Paths in the cone that avoid the apex keep a constant first coordinate in `L`: they project to
paths in `L`, which stay in one vertical fibre.

## Main definitions

* `TopologyByExample.ConeLexicographicSquare`: the cone over the lexicographic square, as
  `OnePoint (LexicographicSquare × Set.Iio (1 : unitInterval))`.
* `TopologyByExample.ConeLexicographicSquare.height`: the height of a point, `1` at the apex.
* `TopologyByExample.ConeLexicographicSquare.rayPath`: the path from a point to the apex along its
  ray.

## Main statements

* `TopologyByExample.ConeLexicographicSquare.joined`: any two points of the cone are joined by a
  path.
* `TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace`: the cone is locally
  connected.
* `TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace`: the cone is not
  locally path connected.
* `TopologyByExample.ConeLexicographicSquare.instT2Space`,
  `TopologyByExample.ConeLexicographicSquare.instCompactSpace`,
  `TopologyByExample.ConeLexicographicSquare.instFirstCountableTopology`: the cone is Hausdorff,
  compact and first countable.
* `TopologyByExample.ConeLexicographicSquare.not_separableSpace`,
  `TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace`: it is neither separable
  nor completely normal.
* `TopologyByExample.ConeLexicographicSquare.hasBasis_nhds_infty_isPathConnected`: the apex has a
  neighbourhood base of path connected sets.
* `TopologyByExample.ConeLexicographicSquare.not_totallyDisconnectedSpace` (and not totally
  separated, not zero-dimensional), `not_secondCountableTopology`, `not_metrizableSpace`,
  `not_perfectlyNormalSpace`.
* `TopologyByExample.ConeLexicographicSquare.fst_eq_of_joinedIn`: a path avoiding the apex keeps a
  constant first coordinate in the lexicographic square.

The general facts used, `TopologyByExample.locallyConnectedSpace_onePoint` (the one-point
compactification of a locally connected space is locally connected if the point at infinity has a
base of preconnected neighbourhoods) and `TopologyByExample.nhds_eq_comap_of_preimage_singleton`
(for a continuous map from a compact space to a Hausdorff space, the neighbourhoods of a point that
is the only preimage of `y` are the preimages of the neighbourhoods of `y`), are in
`TopologyByExample.Operators.OnePoint` and `TopologyByExample.Theorems.Compactness`.

## References

* M. Katětov, *Complete normality of Cartesian products*, Fund. Math. 35 (1948), 271–274.

## Tags

cone, lexicographic order, one-point compactification, locally connected, path connected,
locally path connected, completely normal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

/-! ### The cone -/

/-- The cone over the lexicographic square: the one-point compactification of
`LexicographicSquare × [0, 1)`, where `[0, 1)` is the subtype `Set.Iio 1` of `unitInterval`. The
point at infinity is the apex of the cone. -/
abbrev ConeLexicographicSquare : Type :=
  OnePoint (LexicographicSquare × Iio (1 : unitInterval))

namespace ConeLexicographicSquare

/-- The half-open unit interval `[0, 1)` is locally compact, as an open subset of `[0, 1]`. -/
instance instLocallyCompactSpaceIio : LocallyCompactSpace (Iio (1 : unitInterval)) :=
  isOpen_Iio.locallyCompactSpace

/-- The half-open unit interval `[0, 1)` is locally path connected, as an open subset of the
convex set `[0, 1]`. -/
instance instLocallyPathConnectedSpaceIio : LocallyPathConnectedSpace (Iio (1 : unitInterval)) :=
  have : LocallyPathConnectedSpace unitInterval := UnitInterval.locallyPathConnectedSpace
  isOpen_Iio.locallyPathConnectedSpace

/-- The half-open unit interval `[0, 1)` is nonempty. -/
instance instNonemptyIio : Nonempty (Iio (1 : unitInterval)) :=
  ⟨⟨0, show (0 : ℝ) < 1 from zero_lt_one⟩⟩

/-- The one-point compactification of `[0, 1)` is `[0, 1]`, the point at infinity being `1`. -/
noncomputable def homeomorphUnitInterval : OnePoint (Iio (1 : unitInterval)) ≃ₜ unitInterval :=
  equivOfIsEmbeddingOfRangeEq 1 Subtype.val IsEmbedding.subtypeVal <| by
    ext t
    simp [lt_iff_le_and_ne, unitInterval.le_one']

@[simp]
theorem homeomorphUnitInterval_coe (t : Iio (1 : unitInterval)) :
    homeomorphUnitInterval t = (t : unitInterval) :=
  rfl

@[simp]
theorem homeomorphUnitInterval_infty : homeomorphUnitInterval ∞ = 1 :=
  rfl

theorem homeomorphUnitInterval_symm_coe (t : Iio (1 : unitInterval)) :
    homeomorphUnitInterval.symm (t : unitInterval) = t :=
  homeomorphUnitInterval.symm_apply_eq.2 rfl

theorem homeomorphUnitInterval_symm_one : homeomorphUnitInterval.symm 1 = ∞ :=
  homeomorphUnitInterval.symm_apply_eq.2 rfl

/-- The cone is compact. -/
instance instCompactSpace : CompactSpace ConeLexicographicSquare := inferInstance

/-- The cone is Hausdorff, as the one-point compactification of a locally compact Hausdorff
space. -/
instance instT2Space : T2Space ConeLexicographicSquare := inferInstance

/-! #### Height -/

/-- The height of a point of the cone: the second coordinate of a point of
`LexicographicSquare × [0, 1)`, and `1` at the apex. -/
noncomputable def height : ConeLexicographicSquare → unitInterval :=
  homeomorphUnitInterval ∘ OnePoint.map Prod.snd

@[simp]
theorem height_coe (p : LexicographicSquare × Iio (1 : unitInterval)) :
    height p = (p.2 : unitInterval) :=
  rfl

@[simp]
theorem height_infty : height ∞ = 1 :=
  rfl

/-- The height is continuous. -/
theorem continuous_height : Continuous height := by
  refine homeomorphUnitInterval.continuous.comp (continuous_map continuous_snd ?_)
  rw [coclosedCompact_eq_cocompact, coclosedCompact_eq_cocompact]
  refine hasBasis_cocompact.tendsto_right_iff.2 fun K hK ↦ mem_cocompact.2
    ⟨univ ×ˢ K, isCompact_univ.prod hK, fun _ hp hpK ↦ hp ⟨mem_univ _, hpK⟩⟩

/-- Only the apex has height `1`. -/
theorem height_preimage_one : height ⁻¹' {1} = {∞} := by
  ext z
  induction z using OnePoint.rec with
  | infty => simp
  | coe p => simpa using p.2.prop.ne

/-- The neighbourhoods of the apex are the preimages under the height of the neighbourhoods
of `1`. -/
theorem nhds_infty_eq : 𝓝 (∞ : ConeLexicographicSquare) = comap height (𝓝 1) :=
  nhds_eq_comap_of_preimage_singleton continuous_height height_preimage_one

/-- The sets of points of height greater than `r`, for `r < 1`, form a neighbourhood base at the
apex. -/
theorem hasBasis_nhds_infty :
    (𝓝 (∞ : ConeLexicographicSquare)).HasBasis (fun r : unitInterval ↦ r < 1)
      fun r ↦ height ⁻¹' Ioi r := by
  rw [nhds_infty_eq]
  exact (nhds_top_basis (α := unitInterval)).comap height

/-- The cone is first countable. -/
instance instFirstCountableTopology : FirstCountableTopology ConeLexicographicSquare where
  nhds_generated_countable z := by
    induction z using OnePoint.rec with
    | infty =>
      rw [nhds_infty_eq]
      infer_instance
    | coe p =>
      rw [nhds_coe_eq]
      infer_instance

/-! #### Rays and paths -/

/-- The ray of the cone over a point `x` of the lexicographic square: the map from `[0, 1]`
(as the one-point compactification of `[0, 1)`) sending `t` to `(x, t)` and `1` to the apex. -/
noncomputable def ray (x : LexicographicSquare) :
    OnePoint (Iio (1 : unitInterval)) → ConeLexicographicSquare :=
  OnePoint.map (Prod.mk x)

/-- Each ray is continuous. -/
theorem continuous_ray (x : LexicographicSquare) : Continuous (ray x) := by
  refine continuous_map (continuous_const.prodMk continuous_id) ?_
  rw [coclosedCompact_eq_cocompact, coclosedCompact_eq_cocompact]
  have hrange : range (Prod.mk x : Iio (1 : unitInterval) → _) = Prod.fst ⁻¹' {x} := by
    ext p
    exact ⟨by rintro ⟨t, rfl⟩; rfl, fun h ↦ ⟨p.2, Prod.ext h.symm rfl⟩⟩
  exact IsClosedEmbedding.tendsto_cocompact
    ⟨isEmbedding_prodMkRight x, hrange ▸ isClosed_singleton.preimage continuous_fst⟩

@[simp]
theorem height_ray (x : LexicographicSquare) (u : OnePoint (Iio (1 : unitInterval))) :
    height (ray x u) = homeomorphUnitInterval u := by
  induction u using OnePoint.rec <;> rfl

/-- The path from a point `(x, t)` of the cone to the apex along its ray: at time `s` it is at
height `max t s` over `x`. -/
noncomputable def rayPath (p : LexicographicSquare × Iio (1 : unitInterval)) :
    Path (p : ConeLexicographicSquare) ∞ where
  toFun s := ray p.1 (homeomorphUnitInterval.symm (max (p.2 : unitInterval) s))
  continuous_toFun := (continuous_ray p.1).comp
    (homeomorphUnitInterval.symm.continuous.comp (continuous_const.max continuous_id))
  source' := by
    simp only [max_eq_left unitInterval.nonneg', homeomorphUnitInterval_symm_coe]
    rfl
  target' := by
    simp only [max_eq_right unitInterval.le_one', homeomorphUnitInterval_symm_one]
    rfl

@[simp]
theorem height_rayPath (p : LexicographicSquare × Iio (1 : unitInterval)) (s : unitInterval) :
    height (rayPath p s) = max (p.2 : unitInterval) s := by
  simp [rayPath]

/-- Every point of the cone is joined to the apex by a path. -/
theorem joined_infty (z : ConeLexicographicSquare) : Joined z ∞ := by
  induction z using OnePoint.rec with
  | infty => exact Joined.refl _
  | coe p => exact ⟨rayPath p⟩

/-- The cone is path connected: any two of its points are joined by a path. -/
theorem joined (z w : ConeLexicographicSquare) : Joined z w :=
  (joined_infty z).trans (joined_infty w).symm

/-- The cone is path connected. -/
instance instPathConnectedSpace : PathConnectedSpace ConeLexicographicSquare where
  nonempty := ⟨∞⟩
  joined := joined

/-- The cone is connected. -/
instance instConnectedSpace : ConnectedSpace ConeLexicographicSquare := inferInstance

/-- The set of points of height greater than `r` is path connected: each of its points is joined
to the apex along its ray, without losing height. -/
theorem isPathConnected_height_preimage_Ioi {r : unitInterval} (hr : r < 1) :
    IsPathConnected (height ⁻¹' Ioi r) := by
  refine ⟨∞, by simpa using hr, fun {z} hz ↦ ?_⟩
  induction z using OnePoint.rec with
  | infty => exact JoinedIn.refl (by simpa using hr)
  | coe p =>
    exact JoinedIn.symm ⟨rayPath p, fun s ↦ by
      simp only [mem_preimage, height_rayPath, mem_Ioi]
      exact lt_of_lt_of_le hz (le_max_left _ _)⟩

/-- The apex has a neighbourhood base of path connected sets: the sets of points of height greater
than `r`, for `r < 1`. -/
theorem hasBasis_nhds_infty_isPathConnected :
    (𝓝 (∞ : ConeLexicographicSquare)).HasBasis
      (fun s ↦ s ∈ 𝓝 (∞ : ConeLexicographicSquare) ∧ IsPathConnected s) id :=
  hasBasis_nhds_infty.to_hasBasis
    (fun _ hr ↦ ⟨_, ⟨hasBasis_nhds_infty.mem_of_mem hr, isPathConnected_height_preimage_Ioi hr⟩,
      subset_rfl⟩)
    fun _ hs ↦ hasBasis_nhds_infty.mem_iff.1 hs.1

/-- The cone is locally connected. -/
instance instLocallyConnectedSpace : LocallyConnectedSpace ConeLexicographicSquare :=
  locallyConnectedSpace_onePoint hasBasis_nhds_infty fun _ hr ↦
    (isPathConnected_height_preimage_Ioi hr).isConnected.isPreconnected

/-- The cone is not locally path connected. Otherwise its open subspace
`LexicographicSquare × [0, 1)` would be, and so would its image `LexicographicSquare` under the
open projection; but the lexicographic square is not. -/
theorem not_locallyPathConnectedSpace : ¬LocallyPathConnectedSpace ConeLexicographicSquare :=
  fun _ ↦
    have := locallyPathConnectedSpace_of_onePoint
      (X := LexicographicSquare × Iio (1 : unitInterval))
    LexicographicSquare.not_locallyPathConnectedSpace
      ((isOpenMap_fst (X := LexicographicSquare) (Y := Iio (1 : unitInterval))).isQuotientMap
        continuous_fst Prod.fst_surjective).locallyPathConnectedSpace

/-- The cone is path preconnected (any two points are joined by a path). -/
instance instPathPreconnectedSpace : PathPreconnectedSpace ConeLexicographicSquare :=
  inferInstance

/-! #### Disconnectedness properties -/

/-- The cone has two distinct points, the apex and any point of its base. -/
theorem infty_ne_coe (p : LexicographicSquare × Iio (1 : unitInterval)) :
    (∞ : ConeLexicographicSquare) ≠ p :=
  OnePoint.infty_ne_coe p

/-- The cone is not totally disconnected: it is connected and has more than one point. -/
theorem not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace ConeLexicographicSquare :=
  fun _ ↦ infty_ne_coe (toLex (0, 0), Classical.arbitrary _)
    (subsingleton_of_preconnected_totallyDisconnected.elim _ _)

/-- The cone is not totally separated, since it is not totally disconnected. -/
theorem not_totallySeparatedSpace : ¬TotallySeparatedSpace ConeLexicographicSquare :=
  fun _ ↦ not_totallyDisconnectedSpace inferInstance

/-- The cone is not zero-dimensional: being T₀, it would be totally separated. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace ConeLexicographicSquare :=
  fun _ ↦ not_totallySeparatedSpace inferInstance

/-! #### Paths avoiding the apex -/

/-- A path in the cone that avoids the apex keeps a constant first coordinate: its endpoints lie
over the same vertical fibre of the lexicographic square. -/
theorem fst_eq_of_joinedIn {p q : LexicographicSquare × Iio (1 : unitInterval)}
    (h : JoinedIn (range ((↑) : LexicographicSquare × Iio (1 : unitInterval) →
      ConeLexicographicSquare)) p q) :
    (ofLex p.1).1 = (ofLex q.1).1 := by
  have hp : JoinedIn univ p q := by
    rw [← isOpenEmbedding_coe.isInducing.joinedIn_image (mem_univ p) (mem_univ q), image_univ]
    exact h
  exact LexicographicSquare.fst_eq_of_joined (hp.joined.map continuous_fst)

/-! #### Countability and separation -/

/-- The cone is not separable: its open subspace `LexicographicSquare × [0, 1)` would be, and so
would the lexicographic square, its image under the projection. -/
theorem not_separableSpace : ¬SeparableSpace ConeLexicographicSquare := fun h ↦
  have := separableSpace_onePoint_iff.1 h
  LexicographicSquare.not_separableSpace
    ((Prod.fst_surjective (α := LexicographicSquare) (β := Iio (1 : unitInterval))).denseRange
      |>.separableSpace continuous_fst)

/-- The cone is not second countable, since it is not separable. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology ConeLexicographicSquare :=
  fun _ ↦ not_separableSpace inferInstance

/-- The cone is not metrizable: a compact metrizable space is second countable. -/
theorem not_metrizableSpace : ¬MetrizableSpace ConeLexicographicSquare :=
  fun _ ↦ not_secondCountableTopology inferInstance

/-- The cone is not completely normal. Otherwise its open subspace `LexicographicSquare × [0, 1)`
would be, and by Katětov's theorem, applied with the sequence `2⁻ⁿ⁻¹ → 0` in `[0, 1)`, every
closed subset of the lexicographic square would be a `G_δ`; but the lexicographic square is not
perfectly normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace ConeLexicographicSquare := fun _ ↦ by
  have := completelyNormalSpace_of_onePoint (X := LexicographicSquare × Iio (1 : unitInterval))
  have hle (n : ℕ) : (1 / 2 : ℝ) ^ (n + 1) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have hlt (n : ℕ) : (1 / 2 : ℝ) ^ (n + 1) < 1 :=
    pow_lt_one₀ (by norm_num) (by norm_num) n.succ_ne_zero
  let y : ℕ → Iio (1 : unitInterval) := fun n ↦
    ⟨⟨(1 / 2 : ℝ) ^ (n + 1), by positivity, hle n⟩, show _ < (1 : ℝ) from hlt n⟩
  let y₀ : Iio (1 : unitInterval) := ⟨0, show (0 : ℝ) < 1 from zero_lt_one⟩
  have hy : Tendsto y atTop (𝓝 y₀) := by
    refine tendsto_subtype_rng.2 (tendsto_subtype_rng.2 ?_)
    exact (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp
      (tendsto_add_atTop_nat 1)
  have hne (n : ℕ) : y n ≠ y₀ := fun h ↦ by
    have : (1 / 2 : ℝ) ^ (n + 1) = 0 := congrArg (fun t : Iio (1 : unitInterval) ↦ (t : ℝ)) h
    exact (pow_pos (by norm_num : (0 : ℝ) < 1 / 2) _).ne' this
  exact not_completelyNormalSpace_prod LexicographicSquare.not_perfectlyNormalSpace hy hne this

/-- The cone is not perfectly normal, since it is not completely normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace ConeLexicographicSquare := fun _ ↦
  not_completelyNormalSpace inferInstance

end ConeLexicographicSquare

end TopologyByExample

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Function
open scoped NNReal

/-! ### The cone over the lexicographic square -/

namespace ConeLexicographicSquare

/-- The cone over the lexicographic square does not satisfy the countable chain condition: it
contains the product of the square with `[0, 1)` as an open subspace, and the square does not. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set ConeLexicographicSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe <|
    not_countableChainCondition_of_surjective continuous_fst Prod.fst_surjective
      LexicographicSquare.not_countableChainCondition

end ConeLexicographicSquare

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.FranklinRajagopalanPlank
section _Consolidated_004

/-!
# The product of the Franklin–Rajagopalan space with its one-point compactification

Let `FR` be the Franklin–Rajagopalan space and `FR⁺ = OnePoint FR` its one-point
compactification. The product `FR × FR⁺` is a separable, sequentially compact (so countably
compact), weakly locally compact, completely regular Hausdorff space that is **not normal**, in
ZFC.

*Non-normality.* This is the plank argument
(`TopologyByExample.not_normalSpace_prod_of_forall_exists_tendsto`) with `e : FR → FR⁺` the
inclusion and `y = ∞`: the graph of the inclusion (the diagonal) and `FR × {∞}` cannot be
separated. A neighbourhood of `∞` contains the complement of a compact set
of `FR`, and a compact set of `FR` has its indices bounded (the indices form a closed copy of
the well order `𝔱`, and a compact set of a well order is bounded). So given neighbourhoods `N x`
of `∞`, a strictly increasing sequence of indices `c n` can be chosen with `c (n + 1)` in
`N (c n)`; it converges to its supremum.

*The other values.* Both factors are separable, Hausdorff, completely regular, Urysohn, weakly
locally compact and sequentially compact. For `FR⁺` this needs that the one-point
compactification of a sequentially compact space is sequentially compact
(`TopologyByExample.seqCompactSpace_onePoint`: a sequence either is infinitely often `∞` or has a
subsequence in `X`). A product of two sequentially compact spaces is sequentially compact
(`TopologyByExample.instSeqCompactSpaceProd`). The product is not compact, since `FR` is not;
being countably compact, it is then not Lindelöf, so not σ-compact nor second countable. It is not
first countable, in ZFC (whatever `𝔱` is): if `∞` had a countable neighbourhood basis in `FR⁺`,
then `FR` would be σ-compact
(`TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty`), hence Lindelöf,
hence compact. Not being normal, it is neither completely nor perfectly normal, nor metrizable.

## Main statements

* `TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint`: `FR × FR⁺` is not
  normal.
* `TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_onePoint`: `FR⁺` is not first
  countable.
* The general facts used, `TopologyByExample.seqCompactSpace_onePoint`,
  `TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty`
  (`TopologyByExample.Operators.OnePoint`) and `TopologyByExample.instSeqCompactSpaceProd`
  (`TopologyByExample.Theorems.SeqCompactProduct`), and the facts about `FR` itself,
  `TopologyByExample.FranklinRajagopalan.exists_forall_le_of_isCompact` (a compact set of `FR` has
  its indices bounded) and `TopologyByExample.FranklinRajagopalan.not_sigmaCompactSpace`
  (`TopologyByExample.Spaces.FranklinRajagopalan`), are in other files.
* The values of `FR × FR⁺` on the other properties, in the namespace
  `TopologyByExample.FranklinRajagopalan` (`not_compactSpace_prod_onePoint`,
  `not_lindelofSpace_prod_onePoint`, `not_firstCountableTopology_prod_onePoint`, ...).

## Tags

Franklin–Rajagopalan space, one-point compactification, product, normal space, plank

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

namespace FranklinRajagopalan

/-! ### The one-point compactification -/

/-- **The one-point compactification of the Franklin–Rajagopalan space is not first countable**,
whatever the tower number: a countable neighbourhood basis at `∞` would make the space
σ-compact. -/
theorem not_firstCountableTopology_onePoint :
    ¬FirstCountableTopology (OnePoint FranklinRajagopalan) := fun _ ↦
  not_sigmaCompactSpace sigmaCompactSpace_of_isCountablyGenerated_nhds_infty

/-- The one-point compactification of the Franklin–Rajagopalan space is compact. -/
example : CompactSpace (OnePoint FranklinRajagopalan) := inferInstance

/-- The one-point compactification of the Franklin–Rajagopalan space is Hausdorff. -/
example : T2Space (OnePoint FranklinRajagopalan) := inferInstance

/-- The one-point compactification of the Franklin–Rajagopalan space is separable. -/
example : SeparableSpace (OnePoint FranklinRajagopalan) := inferInstance

/-- The one-point compactification of the Franklin–Rajagopalan space is sequentially compact. -/
example : SeqCompactSpace (OnePoint FranklinRajagopalan) := inferInstance

/-! ### Non-normality of the product -/

/-- **`FR × FR⁺` is not normal.** The diagonal `{(x, x)}` and `FR × {∞}` are disjoint closed
sets without disjoint neighbourhoods: given neighbourhoods `N x` of `∞`, choose a strictly
increasing sequence of indices `c n` with `c (n + 1) ∈ N (c n)` (each `N x` contains all indices
above a bound, since a compact set has bounded indices); it converges to an index. -/
theorem not_normalSpace_prod_onePoint :
    ¬NormalSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := by
  refine not_normalSpace_prod_of_forall_exists_tendsto continuous_coe (y := ∞)
    (fun x ↦ OnePoint.coe_ne_infty x) fun N hN ↦ ?_
  have hb (x : FranklinRajagopalan) : ∃ α, ∀ j, α < j → ((index j : FranklinRajagopalan) :
      OnePoint FranklinRajagopalan) ∈ N x := by
    obtain ⟨K, ⟨-, hK⟩, hKN⟩ := hasBasis_nhds_infty.mem_iff.1 (hN x)
    obtain ⟨α, hα⟩ := exists_forall_le_of_isCompact hK
    exact ⟨α, fun j hj ↦ hKN (Or.inl ⟨index j, fun h ↦ (hα j h).not_gt hj, rfl⟩)⟩
  choose b hb using hb
  choose f hf using fun i : Index ↦ exists_gt (max i (b (index i)))
  obtain ⟨i₀⟩ := (inferInstance : Nonempty Index)
  let c : ℕ → Index := fun n ↦ Nat.rec i₀ (fun _ d ↦ f d) n
  have hsucc (n : ℕ) : c (n + 1) = f (c n) := rfl
  have hc : StrictMono c := strictMono_nat_of_lt_succ fun n ↦
    (le_max_left _ _).trans_lt (hsucc n ▸ hf (c n))
  obtain ⟨s, -, hs⟩ := exists_tendsto_of_strictMono hc
  refine ⟨fun n ↦ index (c n), index s, hs, fun n ↦ ?_⟩
  simp only [hsucc]
  exact hb _ _ ((le_max_right _ _).trans_lt (hf (c n)))

/-! ### The other values of the product -/

/-- `FR × FR⁺` is Hausdorff. -/
theorem t2Space_prod_onePoint : T2Space (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is Urysohn. -/
theorem t25Space_prod_onePoint :
    T25Space (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is completely regular. -/
theorem completelyRegularSpace_prod_onePoint :
    CompletelyRegularSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is separable. -/
theorem separableSpace_prod_onePoint :
    SeparableSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is sequentially compact. -/
theorem seqCompactSpace_prod_onePoint :
    SeqCompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is countably compact. -/
theorem countablyCompactSpace_prod_onePoint :
    CountablyCompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is weakly locally compact. -/
theorem weaklyLocallyCompactSpace_prod_onePoint :
    WeaklyLocallyCompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is not compact, since its continuous image `FR` is not. -/
theorem not_compactSpace_prod_onePoint :
    ¬CompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun h ↦
  not_compactSpace (compactSpace_prod_iff.1 h).1

/-- `FR × FR⁺` is not Lindelöf: it is countably compact and not compact. -/
theorem not_lindelofSpace_prod_onePoint :
    ¬LindelofSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_compactSpace_prod_onePoint LindelofSpace.compactSpace

/-- `FR × FR⁺` is not σ-compact. -/
theorem not_sigmaCompactSpace_prod_onePoint :
    ¬SigmaCompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_lindelofSpace_prod_onePoint inferInstance

/-- `FR × FR⁺` is not first countable, since its factor `FR⁺` is not. -/
theorem not_firstCountableTopology_prod_onePoint :
    ¬FirstCountableTopology (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_firstCountableTopology_onePoint (isEmbedding_prodMkRight (nat 0)).firstCountableTopology

/-- `FR × FR⁺` is not second countable. -/
theorem not_secondCountableTopology_prod_onePoint :
    ¬SecondCountableTopology (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_firstCountableTopology_prod_onePoint inferInstance

/-- `FR × FR⁺` is not metrizable. -/
theorem not_metrizableSpace_prod_onePoint :
    ¬MetrizableSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_normalSpace_prod_onePoint inferInstance

/-- `FR × FR⁺` is not completely normal. -/
theorem not_completelyNormalSpace_prod_onePoint :
    ¬CompletelyNormalSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_normalSpace_prod_onePoint inferInstance

/-- `FR × FR⁺` is not perfectly normal. -/
theorem not_perfectlyNormalSpace_prod_onePoint :
    ¬PerfectlyNormalSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun h ↦
  not_normalSpace_prod_onePoint h.toNormalSpace

end FranklinRajagopalan

end TopologyByExample

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Order
open scoped TopologyByExample

namespace FranklinRajagopalan

/-- **The product of the Franklin–Rajagopalan space with its one-point compactification is
scattered**, as a product of two scattered spaces. -/
theorem scatteredSpace_prod_onePoint :
    ScatteredSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

end FranklinRajagopalan

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.IntegerBroom
section _Consolidated_005

/-!
# The integer broom

Let `T` be the set of the numbers `0` and `1 / n`, `n ≥ 1`, a convergent sequence with its limit.
The *integer broom* is the set of points of the plane with polar coordinates `(n, θ)`, `n` a
nonnegative integer and `θ ∈ T`, all the points with `n = 0` being the origin. Its open sets are the
whole space and the unions of the sets `U × V` of points `(n, θ)` with `n ≥ 1`, where `U` is open in
the right order topology of the positive integers (a set `{n : n ≥ k}` or the empty set) and `V`
is open in `T`. So the only neighbourhood of the origin is the whole space.

In other words, the integer broom is the open extension (`TopologyByExample.OpenExtension`) of the
product of the right order topology on the positive integers with `T`. In this file the positive
integers are indexed from `0` (the index `m` stands for the radius `m + 1`), so the space is
`OpenExtension (WithUpper ℕ × T)`, with `T` the subspace `CombSpace.teeth` of `ℝ`.

The product `Y = WithUpper ℕ × T` is not completely normal: the point `(1, 0)` and the set of
points `(0, 1 / (k + 1))` are separated, but a neighbourhood of `(1, 0)` contains points
`(1, 1 / (k + 1))`, which lie in every open set containing `(0, 1 / (k + 1))`. It is not
semiregular: every regular open set containing `(1, 0)` contains `(0, 0)`, since the closure of a
nonempty open set `W × V` contains `WithUpper ℕ × V`. It is not locally connected at `(0, 0)`, since
a connected set has a single second coordinate, and it is meagre, each point being nowhere dense.
The open extension inherits these failures.

## Main definitions

* `TopologyByExample.IntegerBroom`: the integer broom.

## Main statements

* `TopologyByExample.IntegerBroom.t0Space`, `TopologyByExample.IntegerBroom.firstCountableTopology`,
  `TopologyByExample.IntegerBroom.countable`,
  `TopologyByExample.IntegerBroom.not_completelyNormalSpace`,
  `TopologyByExample.IntegerBroom.not_semiregularSpace`,
  `TopologyByExample.IntegerBroom.not_locallyConnectedSpace`,
  `TopologyByExample.IntegerBroom.not_not_isMeagre_univ`; compactness and ultraconnectedness are
  instances of every open extension.

## Tags

integer broom, open extension, right order topology, completely normal, semiregular

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- The part of the integer broom without the origin: the right order topology on the positive
integers (indexed from `0`) times the convergent sequence `{0} ∪ {1 / (k + 1)}`. -/
abbrev IntegerBroom.Spokes : Type := WithUpper ℕ × CombSpace.teeth

/-- The integer broom: the open extension of `IntegerBroom.Spokes`, the new point being the
origin. -/
abbrev IntegerBroom : Type := OpenExtension IntegerBroom.Spokes

namespace IntegerBroom

/-- The limit `0` of the angles. -/
noncomputable def zero : CombSpace.teeth := ⟨0, CombSpace.zero_mem_teeth⟩

/-- The angle `1 / (k + 1)`. -/
noncomputable def angle (k : ℕ) : CombSpace.teeth :=
  ⟨1 / ((k : ℝ) + 1), CombSpace.one_div_succ_mem_teeth k⟩

theorem tendsto_angle : Tendsto angle atTop (𝓝 zero) :=
  tendsto_subtype_rng.2 tendsto_one_div_add_atTop_nhds_zero_nat

theorem angle_ne_zero (k : ℕ) : angle k ≠ zero := fun h ↦ by
  have := congrArg Subtype.val h
  simp only [angle, zero] at this
  exact (by positivity : (1 : ℝ) / ((k : ℝ) + 1) ≠ 0) this

/-- In the right order topology, a point `a ≥ b` lies in every neighbourhood of `b`. -/
theorem specializes_of_le {a b : WithUpper ℕ} (h : b ≤ a) (v : CombSpace.teeth) :
    ((a, v) : Spokes) ⤳ (b, v) :=
  (Topology.IsUpper.specializes_iff.2 h).prod specializes_rfl

/-- The spokes are nonempty. -/
instance : Nonempty Spokes := ⟨(WithUpper.toUpper 0, zero)⟩

/-- The spokes are countable. -/
instance : Countable Spokes :=
  have : Countable CombSpace.teeth := CombSpace.countable_teeth.to_subtype
  have : Countable (WithUpper ℕ) := RightOrderTopologies.countable
  inferInstance

/-- The spokes are first countable. -/
instance : FirstCountableTopology Spokes :=
  have := RightOrderTopologies.firstCountableTopology (X := ℕ)
    RightOrderTopologies.countableCofinalBelow_of_countable
  inferInstance

/-- The spokes are not completely normal: the point `(1, 0)` and the set of the points
`(0, 1 / (k + 1))` are separated but have no disjoint neighbourhoods. -/
theorem not_completelyNormalSpace_spokes : ¬CompletelyNormalSpace Spokes := by
  intro h
  set a : WithUpper ℕ := WithUpper.toUpper 1
  set b : WithUpper ℕ := WithUpper.toUpper 0
  have hba : b ≤ a := by simp [a, b]
  have hab : ¬a ≤ b := by simp [a, b]
  set s : Set Spokes := {(a, zero)}
  set t : Set Spokes := range fun k ↦ (b, angle k)
  have h1 : Disjoint (closure s) t := by
    have hcl : closure s ⊆ univ ×ˢ {zero} :=
      closure_minimal (by simp [s]) (isClosed_univ.prod isClosed_singleton)
    refine Set.disjoint_left.2 fun p hp hpt ↦ ?_
    obtain ⟨k, rfl⟩ := hpt
    exact angle_ne_zero k (hcl hp).2
  have h2 : Disjoint s (closure t) := by
    have hcl : closure t ⊆ Iic b ×ˢ univ :=
      closure_minimal (by rintro _ ⟨k, rfl⟩; exact ⟨mem_Iic.2 le_rfl, mem_univ _⟩)
        (isClosed_Iic.prod isClosed_univ)
    refine Set.disjoint_left.2 fun p hp hpt ↦ ?_
    rw [mem_singleton_iff.1 hp] at hpt
    exact hab (hcl hpt).1
  obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ := (separatedNhds_iff_disjoint.2 (h.completely_normal h1 h2))
  have hUn : U ∈ 𝓝 ((a, zero) : Spokes) := hU.mem_nhds (hsU rfl)
  have hq : Tendsto (fun k ↦ ((a, angle k) : Spokes)) atTop (𝓝 (a, zero)) :=
    tendsto_const_nhds.prodMk_nhds tendsto_angle
  obtain ⟨k, hk⟩ := (hq.eventually hUn).exists
  exact Set.disjoint_left.1 hUV hk ((specializes_of_le hba (angle k)).mem_open hV
    (htV ⟨k, rfl⟩))

/-- The spokes are not semiregular: every regular open set containing `(1, 0)` contains `(0, 0)`,
so the open set of points with first coordinate at least `1` contains no regular open
neighbourhood of `(1, 0)`. -/
theorem not_semiregularSpace_spokes : ¬SemiregularSpace Spokes := by
  intro h
  set a : WithUpper ℕ := WithUpper.toUpper 1
  set b : WithUpper ℕ := WithUpper.toUpper 0
  have hab : ¬a ≤ b := by simp [a, b]
  have hO : IsOpen (Ioi b ×ˢ (univ : Set CombSpace.teeth)) := isOpen_Ioi.prod isOpen_univ
  obtain ⟨R, hR, haR, hRO⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show ((a, zero) : Spokes) ∈ Ioi b ×ˢ univ from ⟨lt_of_not_ge hab, mem_univ _⟩) hO
  obtain ⟨W, V, hWo, haW, hVo, hzV, hWV⟩ :=
    mem_nhds_prod_iff'.1 (h.isTopologicalBasis.isOpen hR |>.mem_nhds haR)
  -- every point lies in the closure of `W`
  have hWd : closure W = univ := by
    refine eq_univ_of_forall fun c ↦ mem_closure_iff_nhds.2 fun N hN ↦ ?_
    refine ⟨max a c, Topology.IsUpper.mem_of_mem_nhds_of_le hN (le_max_right _ _),
      Topology.IsUpper.mem_of_mem_nhds_of_le (hWo.mem_nhds haW) (le_max_left _ _)⟩
  have hsub : (univ : Set (WithUpper ℕ)) ×ˢ V ⊆ R := by
    have h1 : (univ : Set (WithUpper ℕ)) ×ˢ V ⊆ closure R := by
      calc (univ : Set (WithUpper ℕ)) ×ˢ V ⊆ closure W ×ˢ closure V :=
            prod_mono hWd.ge subset_closure
        _ = closure (W ×ˢ V) := closure_prod_eq.symm
        _ ⊆ closure R := closure_mono hWV
    have h2 := interior_maximal h1 (isOpen_univ.prod hVo)
    rwa [show interior (closure R) = R from hR] at h2
  exact (lt_irrefl b) (hRO (hsub (show ((b, zero) : Spokes) ∈ univ ×ˢ V from ⟨mem_univ b, hzV⟩))).1

/-- The spokes are not locally connected at `(0, 0)`: a connected set has a single second
coordinate, the angles forming a countable subset of `ℝ`, but every neighbourhood of `(0, 0)`
contains the points `(0, 1 / (k + 1))` for large `k`. -/
theorem not_locallyConnectedSpace_spokes : ¬LocallyConnectedSpace Spokes := by
  intro h
  set b : WithUpper ℕ := WithUpper.toUpper 0
  obtain ⟨V, hV, hVc, -⟩ :=
    locallyConnectedSpace_iff_connected_subsets.1 h ((b, zero) : Spokes) univ univ_mem
  have hq : Tendsto (fun k ↦ ((b, angle k) : Spokes)) atTop (𝓝 (b, zero)) :=
    tendsto_const_nhds.prodMk_nhds tendsto_angle
  obtain ⟨k, hk⟩ := (hq.eventually hV).exists
  have hcont : Continuous fun p : Spokes ↦ ((p.2 : CombSpace.teeth) : ℝ) :=
    continuous_subtypeVal.comp continuous_snd
  have := CombSpace.countable_teeth.isTotallyDisconnected _
    (by rintro _ ⟨p, -, rfl⟩; exact p.2.property)
    (hVc.image _ hcont.continuousOn) (mem_image_of_mem _ hk)
    (mem_image_of_mem _ (mem_of_mem_nhds hV))
  exact angle_ne_zero k (Subtype.ext this)

/-- Each point of the spokes is nowhere dense: its closure lies in the set of points with smaller
first coordinate, which contains no nonempty open set. -/
theorem isNowhereDense_singleton_spokes (p : Spokes) : IsNowhereDense ({p} : Set Spokes) := by
  rw [IsNowhereDense, eq_empty_iff_forall_notMem]
  intro x hx
  have hcl : closure ({p} : Set Spokes) ⊆ Iic p.1 ×ˢ univ :=
    closure_minimal (by simp) (isClosed_Iic.prod isClosed_univ)
  set c : WithUpper ℕ := WithUpper.toUpper (WithUpper.ofUpper p.1 + 1)
  have hc : x.1 ≤ max x.1 c := le_max_left _ _
  have hmem : ((max x.1 c, x.2) : Spokes) ∈ interior (closure {p}) :=
    (specializes_of_le hc x.2).mem_open isOpen_interior hx
  have := (hcl (interior_subset hmem)).1
  have hcp : c ≤ p.1 := (le_max_right _ _).trans this
  have hcp' : WithUpper.ofUpper p.1 + 1 ≤ WithUpper.ofUpper p.1 := hcp
  omega

/-- The spokes are meagre in themselves: a countable union of nowhere dense points. -/
theorem isMeagre_univ_spokes : IsMeagre (univ : Set Spokes) := by
  rw [← iUnion_of_singleton]
  exact isMeagre_iUnion fun p ↦ (isNowhereDense_singleton_spokes p).isMeagre

/-! ### The integer broom -/

/-- The integer broom is nonempty. -/
instance : Nonempty IntegerBroom := ⟨OpenExtension.point⟩

/-- The integer broom is T₀. -/
theorem t0Space : T0Space IntegerBroom := inferInstance

/-- The integer broom is compact: the only neighbourhood of the origin is the whole space. -/
theorem compactSpace : CompactSpace IntegerBroom := inferInstance

/-- The integer broom is ultraconnected: the origin lies in the closure of every point. -/
theorem ultraconnectedSpace : UltraconnectedSpace IntegerBroom := inferInstance

/-- The integer broom is countable. -/
theorem countable : Countable IntegerBroom := inferInstance

/-- The integer broom is first countable. -/
theorem firstCountableTopology : FirstCountableTopology IntegerBroom := inferInstance

/-- The integer broom is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace IntegerBroom := fun h ↦
  not_completelyNormalSpace_spokes (OpenExtension.completelyNormalSpace_iff.1 h)

/-- The integer broom is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace IntegerBroom := fun _ ↦
  not_semiregularSpace_spokes OpenExtension.semiregularSpace_of_semiregularSpace

/-- The integer broom is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace IntegerBroom := fun h ↦
  not_locallyConnectedSpace_spokes (OpenExtension.locallyConnectedSpace_iff.1 h)

/-- The integer broom is not of second category in itself: it is meagre. -/
theorem not_not_isMeagre_univ : ¬¬IsMeagre (univ : Set IntegerBroom) := fun h ↦
  OpenExtension.not_isMeagre_univ_iff.1 h isMeagre_univ_spokes

end IntegerBroom

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.LeftRayOmegaPlusOne
section _Consolidated_006

/-!
# The left-ray topology on the successor of omega

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology

namespace TopologyByExample.LeftRayOmegaPlusOne

/-- The left-ray topology on omega plus one is infinite. -/
theorem not_finite : ¬ Finite (WithUpper (WithTop ℕ)ᵒᵈ) :=
  not_finite_iff_infinite.mpr (.of_injective _ (WithUpper.toUpper.injective.comp
    (OrderDual.toDual.injective.comp WithTop.coe_injective)))

end TopologyByExample.LeftRayOmegaPlusOne

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.LongCircle
section _Consolidated_007

/-!
# The long circle

The *long circle* is the one-point compactification `OnePoint OpenLongRay` of the open long ray
`M = L ∖ {0}` (`L` the long ray): the point at infinity closes up both ends of `M`, the short end
near the missing point `0` and the long end. Equivalently it is the closed long ray `L ∪ {∞}` with
its two end points `0` and `∞` identified
(`TopologyByExample.LongCircle.exists_isQuotientMap_closedLongRay`).

## Neighbourhoods of the point at infinity

A compact subset of `M` lies in some interval `[a, b]`, so the sets
`{∞} ∪ {x : x < a} ∪ {x : x > b}` form a neighbourhood base at `∞`
(`TopologyByExample.LongCircle.hasBasis_nhds_infty`). Each of them is connected: the two rays are
connected and both have `∞` in their closure. So the long circle is locally connected.

A sequence in a ray `[p, →)` of `M` is bounded above, so it lies in a compact interval `[p, c]`,
and cannot converge to `∞` (`TopologyByExample.LongCircle.exists_eq_coe_of_tendsto`). Hence the
ray is sequentially closed but not closed (the long circle is not sequential), and no path leads
from the long end to `∞` without passing through `p` (the long circle is not locally path
connected).

The map from the long ray sending `0` to `∞` and fixing every other point is continuous and onto,
so the long circle is path connected.

## Main statements

* `TopologyByExample.LongCircle.pathPreconnectedSpace`,
  `TopologyByExample.LongCircle.locallyConnectedSpace`,
  `TopologyByExample.LongCircle.not_locallyPathConnectedSpace`,
  `TopologyByExample.LongCircle.not_sequentialSpace`: the values.
* `TopologyByExample.LongCircle.exists_isQuotientMap_closedLongRay`: the long circle is the
  quotient of the closed long ray identifying its two end points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint

namespace TopologyByExample

namespace LongCircle

/-! ### Order facts about the open long ray -/

/-- The open long ray has no least element: below every point lies some `(0, (1/2)^(n+1))`. -/
instance : NoMinOrder OpenLongRay :=
  ⟨fun p ↦ let ⟨n, h⟩ := OpenLongRay.exists_r_lt p; ⟨OpenLongRay.r n, h⟩⟩

/-- The open long ray has no greatest element. -/
instance : NoMaxOrder OpenLongRay :=
  ⟨fun p ↦ let ⟨q, h⟩ := exists_gt (p : LongRay)
    ⟨⟨q, (mem_Ioi.1 p.property).trans h⟩, Subtype.mk_lt_mk.2 h⟩⟩

/-! ### Neighbourhoods of the point at infinity -/

/-- The neighbourhood `{∞} ∪ {x : x < a} ∪ {x : x > b}` of the point at infinity. -/
noncomputable def nbhd (a b : OpenLongRay) : Set (OnePoint OpenLongRay) := (↑) '' (Icc a b)ᶜ ∪ {∞}

/-- The sets `{∞} ∪ {x : x < a} ∪ {x : x > b}` form a neighbourhood base at the point at infinity:
every compact subset of the open long ray lies in some interval `[a, b]`. -/
theorem hasBasis_nhds_infty :
    (𝓝 (∞ : OnePoint OpenLongRay)).HasBasis (fun _ : OpenLongRay × OpenLongRay ↦ True)
      fun ab ↦ nbhd ab.1 ab.2 := by
  refine OnePoint.hasBasis_nhds_infty.to_hasBasis (fun K ⟨_, hKk⟩ ↦ ?_)
    fun ab _ ↦ ⟨Icc ab.1 ab.2, ⟨isClosed_Icc, isCompact_Icc⟩, subset_rfl⟩
  obtain ⟨a, ha⟩ := hKk.bddBelow
  obtain ⟨b, hb⟩ := hKk.bddAbove
  exact ⟨(a, b), trivial, union_subset_union_left _
    (image_mono (compl_subset_compl.2 fun x hx ↦ ⟨ha hx, hb hx⟩))⟩

/-- The point at infinity lies in the closure of every set of the open long ray that lies in no
interval `[a, b]`. -/
theorem infty_mem_closure {S : Set OpenLongRay} (h : ∀ a b : OpenLongRay, ∃ x ∈ S, x ∉ Icc a b) :
    (∞ : OnePoint OpenLongRay) ∈ closure ((↑) '' S) :=
  (mem_closure_iff_nhds_basis hasBasis_nhds_infty).2 fun ab _ ↦
    let ⟨x, hxS, hx⟩ := h ab.1 ab.2
    ⟨x, mem_image_of_mem _ hxS, Or.inl (mem_image_of_mem _ hx)⟩

/-- The point at infinity lies in the closure of every ray `{x : x < a}`. -/
theorem infty_mem_closure_Iio (a : OpenLongRay) :
    (∞ : OnePoint OpenLongRay) ∈ closure ((↑) '' Iio a) :=
  infty_mem_closure fun a' _ ↦
    let ⟨x, hx⟩ := exists_lt (min a a')
    ⟨x, hx.trans_le (min_le_left _ _), fun h ↦ (hx.trans_le (min_le_right _ _)).not_ge h.1⟩

/-- The point at infinity lies in the closure of every ray `{x : x > b}`. -/
theorem infty_mem_closure_Ioi (b : OpenLongRay) :
    (∞ : OnePoint OpenLongRay) ∈ closure ((↑) '' Ioi b) :=
  infty_mem_closure fun _ b' ↦
    let ⟨x, hx⟩ := exists_gt (max b b')
    ⟨x, (le_max_left _ _).trans_lt hx, fun h ↦ ((le_max_right _ _).trans_lt hx).not_ge h.2⟩

/-- The point at infinity lies in the closure of every ray `{x : x ≥ b}`. -/
theorem infty_mem_closure_Ici (b : OpenLongRay) :
    (∞ : OnePoint OpenLongRay) ∈ closure ((↑) '' Ici b) :=
  closure_mono (image_mono Ioi_subset_Ici_self) (infty_mem_closure_Ioi b)

/-- The basic neighbourhoods of the point at infinity are connected: they are the union of the
two rays `{∞} ∪ {x : x < a}` and `{∞} ∪ {x : x > b}`, each connected since the ray is connected
and has `∞` in its closure. -/
theorem isPreconnected_nbhd (a b : OpenLongRay) : IsPreconnected (nbhd a b) := by
  have h₁ : IsPreconnected ((↑) '' Iio a ∪ {∞} : Set (OnePoint OpenLongRay)) :=
    (isPreconnected_Iio.image _ continuous_coe.continuousOn).subset_closure subset_union_left
      (union_subset subset_closure (singleton_subset_iff.2 (infty_mem_closure_Iio a)))
  have h₂ : IsPreconnected ((↑) '' Ioi b ∪ {∞} : Set (OnePoint OpenLongRay)) :=
    (isPreconnected_Ioi.image _ continuous_coe.continuousOn).subset_closure subset_union_left
      (union_subset subset_closure (singleton_subset_iff.2 (infty_mem_closure_Ioi b)))
  have h := h₁.union ∞ (subset_union_right rfl) (subset_union_right rfl) h₂
  convert h using 1
  ext z
  induction z using OnePoint.rec with
  | infty => simp [nbhd]
  | coe x =>
    simp only [nbhd, mem_union, mem_image, mem_compl_iff, mem_Icc, not_and_or, not_le,
      coe_injective.eq_iff, exists_eq_right, mem_singleton_iff, coe_ne_infty, or_false, mem_Iio,
      mem_Ioi]

/-! ### Sequences in a ray -/

/-- A sequence in a ray `[p, →)` of the open long ray that converges in the long circle converges
to a point of the ray: its terms are bounded above by some `c`, so they lie in the compact, hence
closed, interval `[p, c]`. -/
theorem exists_eq_coe_of_tendsto (y : ℕ → OpenLongRay) {p : OpenLongRay} (hp : ∀ n, p ≤ y n)
    {w : OnePoint OpenLongRay} (hw : Tendsto (fun n ↦ (y n : OnePoint OpenLongRay)) atTop (𝓝 w)) :
    ∃ z, p ≤ z ∧ w = z := by
  obtain ⟨c, hc⟩ := OpenLongRay.bddAbove_of_countable (countable_range y)
  have hK : IsClosed (((↑) : OpenLongRay → OnePoint OpenLongRay) '' Icc p c) :=
    (isCompact_Icc.image continuous_coe).isClosed
  obtain ⟨z, hz, rfl⟩ := hK.mem_of_tendsto hw
    (Eventually.of_forall fun n ↦ ⟨y n, ⟨hp n, hc (mem_range_self n)⟩, rfl⟩)
  exact ⟨z, hz.1, rfl⟩

/-- In the long circle a ray `[p, →)` of the open long ray is sequentially closed. -/
theorem isSeqClosed_image_Ici (p : OpenLongRay) :
    IsSeqClosed (((↑) : OpenLongRay → OnePoint OpenLongRay) '' Ici p) := by
  intro x w hx hw
  choose y hy hyx using hx
  have hyx' : (fun n ↦ (y n : OnePoint OpenLongRay)) = x := funext hyx
  obtain ⟨z, hz, rfl⟩ := exists_eq_coe_of_tendsto y hy (hyx' ▸ hw)
  exact ⟨z, hz, rfl⟩

/-- **The long circle is not sequential**: a ray `[p, →)` is sequentially closed but not closed,
since the point at infinity lies in its closure. -/
theorem not_sequentialSpace : ¬SequentialSpace (OnePoint OpenLongRay) := fun _ ↦ by
  have h := infty_mem_closure_Ici (default : OpenLongRay)
  rw [(isSeqClosed_image_Ici _).isClosed.closure_eq] at h
  obtain ⟨_, _, h⟩ := h
  exact coe_ne_infty _ h

/-- **The long circle is not locally path connected.** Let `p` be a point of the open long ray. If
the long circle were locally path connected, the neighbourhood `{p}ᶜ` of `∞` would contain a path
connected neighbourhood of `∞`, which contains a point `q > p`; so a path in `{p}ᶜ` would join
`q` to `∞`. But in `{p}ᶜ` the ray `(p, →)` is open and sequentially closed, so it traps paths. -/
theorem not_locallyPathConnectedSpace : ¬LocallyPathConnectedSpace (OnePoint OpenLongRay) :=
  fun h ↦ by
  set p : OpenLongRay := default
  set N : Set (OnePoint OpenLongRay) := {(p : OnePoint OpenLongRay)}ᶜ
  have hN : N ∈ 𝓝 ∞ := isOpen_compl_singleton.mem_nhds (coe_ne_infty p).symm
  obtain ⟨V, ⟨hV, hVpc⟩, hVN⟩ := (h.path_connected_basis ∞).mem_iff.1 hN
  obtain ⟨ab, -, hab⟩ := hasBasis_nhds_infty.mem_iff.1 hV
  obtain ⟨q, hq⟩ := exists_gt (max ab.2 p)
  have hqV : (q : OnePoint OpenLongRay) ∈ V :=
    hab (Or.inl ⟨q, fun h ↦ ((le_max_left _ _).trans_lt hq).not_ge h.2, rfl⟩)
  have hJ : JoinedIn N (q : OnePoint OpenLongRay) ∞ :=
    (hVpc.joinedIn _ hqV _ (mem_of_mem_nhds hV)).mono hVN
  set A : Set N := {z | (z : OnePoint OpenLongRay) ∈ ((↑) : OpenLongRay → _) '' Ioi p}
  have hAo : IsOpen A := (isOpen_image_coe.2 isOpen_Ioi).preimage continuous_subtypeVal
  have hAs : IsSeqClosed A := by
    intro x w hx hw
    choose y hy hyx using hx
    have hw' : Tendsto (fun n ↦ (y n : OnePoint OpenLongRay)) atTop (𝓝 (w : OnePoint _)) := by
      have := (continuous_subtypeVal.tendsto w).comp hw
      convert this using 1
      exact funext fun n ↦ hyx n
    obtain ⟨z, hz, hzw⟩ := exists_eq_coe_of_tendsto y (fun n ↦ (hy n).le) hw'
    refine ⟨z, lt_of_le_of_ne hz ?_, hzw.symm⟩
    rintro rfl
    exact w.property hzw
  obtain ⟨_, _, h⟩ := Joined.mem_of_isOpen_of_isSeqClosed hAo hAs hJ.joined_subtype
    ⟨q, (le_max_right _ _).trans_lt hq, rfl⟩
  exact coe_ne_infty _ h

/-! ### The map from the long ray -/

/-- The map from the long ray onto the long circle that sends the least point `0` to the point at
infinity and fixes every other point. -/
noncomputable def ofLongRay (x : LongRay) : OnePoint OpenLongRay :=
  if h : ⊥ < x then ((⟨x, h⟩ : OpenLongRay) : OnePoint OpenLongRay) else ∞

/-- The least point of the long ray goes to the point at infinity. -/
theorem ofLongRay_bot : ofLongRay ⊥ = ∞ := dite_eq_right (lt_irrefl _)

/-- A point of the open long ray is fixed. -/
theorem ofLongRay_coe (p : OpenLongRay) : ofLongRay p = p := dite_eq_left p.property

/-- The map from the long ray is continuous: on the open long ray it is the inclusion, and as `x`
approaches `0` it approaches the point at infinity, since `{x : x < a}` lies in each basic
neighbourhood of `∞`. -/
theorem continuous_ofLongRay : Continuous ofLongRay := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  rcases eq_bot_or_bot_lt x with rfl | hx
  · rw [ContinuousAt, ofLongRay_bot]
    refine hasBasis_nhds_infty.tendsto_right_iff.2 fun ab _ ↦ ?_
    filter_upwards [Iio_mem_nhds ab.1.property] with y hy
    by_cases hy0 : ⊥ < y
    · rw [show ofLongRay y = ((⟨y, hy0⟩ : OpenLongRay) : OnePoint OpenLongRay) from
        dite_eq_left hy0]
      exact Or.inl ⟨⟨y, hy0⟩, fun h ↦ (not_le.2 hy) h.1, rfl⟩
    · rw [show ofLongRay y = ∞ from dite_eq_right hy0]
      exact Or.inr rfl
  · have hon : ContinuousOn ofLongRay (Ioi ⊥) := by
      rw [continuousOn_iff_continuous_domRestrict]
      convert continuous_coe (X := OpenLongRay) using 1
      ext p : 1
      exact ofLongRay_coe p
    exact hon.continuousAt (isOpen_Ioi.mem_nhds hx)

/-- The map from the long ray is onto. -/
theorem surjective_ofLongRay : Function.Surjective ofLongRay := by
  intro z
  induction z using OnePoint.rec with
  | infty => exact ⟨⊥, ofLongRay_bot⟩
  | coe p => exact ⟨p, ofLongRay_coe p⟩

/-- The map from the long ray takes the value `∞` only at `0`. -/
theorem ofLongRay_eq_infty_iff (x : LongRay) : ofLongRay x = ∞ ↔ x = ⊥ := by
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ ofLongRay_bot⟩
  by_contra hx
  rw [ofLongRay, dite_eq_left (bot_lt_iff_ne_bot.2 hx)] at h
  exact coe_ne_infty _ h

/-- The map from the long ray is injective away from `0`. -/
theorem ofLongRay_eq_coe_iff (x : LongRay) (p : OpenLongRay) : ofLongRay x = p ↔ x = p := by
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ ofLongRay_coe p⟩
  by_cases hx : ⊥ < x
  · rw [ofLongRay, dite_eq_left hx] at h
    exact congrArg Subtype.val (coe_injective h)
  · rw [ofLongRay, dite_eq_right hx] at h
    exact absurd h.symm (coe_ne_infty p)

/-! ### The values -/

/-- **The long circle is path connected**: it is the continuous image of the path connected long
ray. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace (OnePoint OpenLongRay) := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := surjective_ofLongRay x
  obtain ⟨y, rfl⟩ := surjective_ofLongRay y
  exact (PathPreconnectedSpace.joined x y).map continuous_ofLongRay

/-- **The long circle is locally connected**: the open long ray is, and the point at infinity has
a neighbourhood base of connected sets. -/
theorem locallyConnectedSpace : LocallyConnectedSpace (OnePoint OpenLongRay) :=
  have := locallyConnectedSpace_of_orderTopology (α := OpenLongRay)
  locallyConnectedSpace_onePoint hasBasis_nhds_infty fun ab _ ↦ isPreconnected_nbhd ab.1 ab.2

/-! ### The quotient of the closed long ray -/

/-- The map from the closed long ray `L ∪ {∞}` onto the long circle that identifies its end points
`0` and `∞`. -/
noncomputable def ofClosedLongRay (z : OnePoint LongRay) : OnePoint OpenLongRay :=
  z.elim ∞ ofLongRay

/-- The map from the closed long ray is continuous: on the long ray it is `ofLongRay`, and it
sends the points above `b` to the basic neighbourhood `{∞} ∪ … ∪ {x : x > b}` of `∞`. -/
theorem continuous_ofClosedLongRay : Continuous ofClosedLongRay := by
  refine (OnePoint.continuous_iff _).2 ⟨?_, continuous_ofLongRay⟩
  refine (hasBasis_coclosedCompact.tendsto_iff hasBasis_nhds_infty).2 fun ab _ ↦
    ⟨Iic ab.2.val, ⟨isClosed_Iic, Icc_bot (a := ab.2.val) ▸ isCompact_Icc⟩, fun y hy ↦ ?_⟩
  have hy' : ab.2.val < y := not_le.1 hy
  have hy0 : ⊥ < y := ab.2.property.trans hy'
  change ofLongRay y ∈ nbhd ab.1 ab.2
  rw [ofLongRay, dite_eq_left hy0]
  exact Or.inl ⟨⟨y, hy0⟩, fun h ↦ (not_le.2 hy') h.2, rfl⟩

/-- **The long circle is the closed long ray with its two end points identified**: there is a
quotient map from the closed long ray `L ∪ {∞}` onto the long circle that identifies the least
point `0` with the greatest point `∞` and no other two points. -/
theorem exists_isQuotientMap_closedLongRay : ∃ q : OnePoint LongRay → OnePoint OpenLongRay,
    IsQuotientMap q ∧ ∀ x y, q x = q y ↔ x = y ∨
      (x ∈ ({((⊥ : LongRay) : OnePoint LongRay), ∞} : Set (OnePoint LongRay)) ∧
        y ∈ ({((⊥ : LongRay) : OnePoint LongRay), ∞} : Set (OnePoint LongRay))) := by
  have hsurj : Function.Surjective ofClosedLongRay := fun z ↦
    let ⟨x, hx⟩ := surjective_ofLongRay z
    ⟨x, hx⟩
  have hinf (z : OnePoint LongRay) : ofClosedLongRay z = ∞ ↔
      z ∈ ({((⊥ : LongRay) : OnePoint LongRay), ∞} : Set (OnePoint LongRay)) := by
    induction z using OnePoint.rec with
    | infty => simp [ofClosedLongRay]
    | coe x =>
      change ofLongRay x = ∞ ↔ _
      rw [ofLongRay_eq_infty_iff]
      simp [coe_injective.eq_iff]
  refine ⟨ofClosedLongRay, continuous_ofClosedLongRay.isClosedMap.isQuotientMap
    continuous_ofClosedLongRay hsurj, fun x y ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · by_cases hx : ofClosedLongRay x = ∞
    · exact Or.inr ⟨(hinf x).1 hx, (hinf y).1 (h ▸ hx)⟩
    · left
      induction x using OnePoint.rec with
      | infty => exact absurd rfl hx
      | coe x =>
        induction y using OnePoint.rec with
        | infty => exact absurd (h.trans rfl) hx
        | coe y =>
          change ofLongRay x = ofLongRay y at h
          have hx0 : ⊥ < x := bot_lt_iff_ne_bot.2 fun h' ↦ hx (by
            change ofLongRay x = ∞
            rw [h', ofLongRay_bot])
          rw [show ofLongRay x = ((⟨x, hx0⟩ : OpenLongRay) : OnePoint OpenLongRay) from
            dite_eq_left hx0, eq_comm, ofLongRay_eq_coe_iff] at h
          rw [h]
  · rintro (rfl | ⟨hx, hy⟩)
    · rfl
    · rw [(hinf x).2 hx, (hinf y).2 hy]

end LongCircle

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.LongLexicographicOrder
section _Consolidated_008

/-!
# A long lexicographic sum of pathless continua

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open Prod.Lex

namespace TopologyByExample

/-- The lexicographic Hilbert cube with its greatest point removed. -/
def LongLexicographicBlock : Type := Iio (⊤ : LexicographicHilbertCube)

namespace LongLexicographicBlock

instance : Coe LongLexicographicBlock LexicographicHilbertCube := ⟨Subtype.val⟩

noncomputable instance : LinearOrder LongLexicographicBlock :=
  inferInstanceAs (LinearOrder (Iio (⊤ : LexicographicHilbertCube)))

/-- The least point of a block. -/
noncomputable instance : OrderBot LongLexicographicBlock where
  bot := ⟨(⊥ : LexicographicHilbertCube),
    show (⊥ : LexicographicHilbertCube) < ⊤ from bot_lt_top⟩
  bot_le _ := show (⊥ : LexicographicHilbertCube) ≤ _ from bot_le

instance : DenselyOrdered LongLexicographicBlock :=
  inferInstanceAs (DenselyOrdered (Iio (⊤ : LexicographicHilbertCube)))

instance : NoMaxOrder LongLexicographicBlock :=
  inferInstanceAs (NoMaxOrder (Iio (⊤ : LexicographicHilbertCube)))

end LongLexicographicBlock

/-- The long lexicographic sum, including its first point. -/
def LongLexicographicRay := OmegaOne ×ₗ LongLexicographicBlock

namespace LongLexicographicRay

noncomputable instance : LinearOrder LongLexicographicRay :=
  inferInstanceAs (LinearOrder (OmegaOne ×ₗ LongLexicographicBlock))

/-- The topology of the long sum is its order topology. -/
noncomputable instance instTopologicalSpace : TopologicalSpace LongLexicographicRay :=
  Preorder.topology _

instance : OrderTopology LongLexicographicRay := ⟨rfl⟩

/-- The minimum of the half-open block. -/
noncomputable def blockMin : LongLexicographicBlock := ⊥

/-- The minimum of a block is below every point of that block. -/
theorem blockMin_le (t : LongLexicographicBlock) : blockMin ≤ t := bot_le

noncomputable instance : OrderBot LongLexicographicRay where
  bot := toLex (⊥, blockMin)
  bot_le _ := toLex_le_toLex'.2 ⟨bot_le, fun _ => blockMin_le _⟩

instance : NoMaxOrder LongLexicographicRay :=
  inferInstanceAs (NoMaxOrder (OmegaOne ×ₗ LongLexicographicBlock))

instance : DenselyOrdered LongLexicographicRay :=
  inferInstanceAs (DenselyOrdered (OmegaOne ×ₗ LongLexicographicBlock))

/-- Every nonempty bounded subset has a least upper bound. -/
theorem exists_isLUB (s : Set LongLexicographicRay) (hs : s.Nonempty) (hb : BddAbove s) :
    ∃ x, IsLUB s x := by
  set A : Set OmegaOne := (fun p : LongLexicographicRay ↦ (ofLex p).1) '' s
  have hAne : A.Nonempty := hs.image _
  have hAb : BddAbove A := by
    obtain ⟨u, hu⟩ := hb
    exact ⟨(ofLex u).1, by rintro _ ⟨p, hp, rfl⟩; exact monotone_fst _ _ (hu hp)⟩
  set a := sSup A
  have hle (p) (hp : p ∈ s) : (ofLex p).1 ≤ a := le_csSup hAb ⟨p, hp, rfl⟩
  have hge (v : LongLexicographicRay) (hv : v ∈ upperBounds s) : a ≤ (ofLex v).1 :=
    csSup_le hAne (by rintro _ ⟨p, hp, rfl⟩; exact monotone_fst _ _ (hv hp))
  by_cases haA : a ∈ A
  · set T : Set LexicographicHilbertCube :=
      {r | ∃ p ∈ s, (ofLex p).1 = a ∧ ((ofLex p).2 : LexicographicHilbertCube) = r}
    obtain ⟨p₀, hp₀, hp₀a⟩ := haA
    have hTne : T.Nonempty := ⟨_, p₀, hp₀, hp₀a, rfl⟩
    have hTb : BddAbove T := ⟨⊤, by rintro _ ⟨p, -, -, rfl⟩; exact (ofLex p).2.property.le⟩
    have hτ1 : sSup T ≤ ⊤ :=
      csSup_le hTne (by rintro _ ⟨p, -, -, rfl⟩; exact (ofLex p).2.property.le)
    -- an upper bound with first coordinate `a` has second coordinate at least `sup T`
    have hτv (w : LongLexicographicBlock) (hv : toLex (a, w) ∈ upperBounds s) : sSup T ≤ w := by
      refine csSup_le hTne ?_
      rintro _ ⟨p, hp, hpa, rfl⟩
      obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
      rcases toLex_le_toLex.1 (hv hp) with h | ⟨-, h⟩
      · exact absurd hpa h.ne
      · exact h
    rcases hτ1.lt_or_eq with hτ1 | hτ1
    · refine ⟨toLex (a, ⟨sSup T, hτ1⟩), fun p hp ↦ ?_, fun v hv ↦ ?_⟩
      · obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
        rcases (hle _ hp).lt_or_eq with h | h
        · exact toLex_le_toLex.2 (Or.inl h)
        · exact toLex_le_toLex.2 (Or.inr ⟨h, le_csSup hTb ⟨_, hp, h, rfl⟩⟩)
      · obtain ⟨⟨y, w⟩, rfl⟩ := toLex.surjective v
        rcases (hge _ hv).lt_or_eq with h | h
        · exact toLex_le_toLex.2 (Or.inl h)
        · change a = y at h
          subst h
          exact toLex_le_toLex.2 (Or.inr ⟨rfl, hτv w hv⟩)
    · refine ⟨toLex (Order.succ a, blockMin), fun p hp ↦ ?_, fun v hv ↦ ?_⟩
      · obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
        exact toLex_le_toLex.2 (Or.inl ((hle _ hp).trans_lt (Order.lt_succ a)))
      · obtain ⟨⟨y, w⟩, rfl⟩ := toLex.surjective v
        rcases (hge _ hv).lt_or_eq with h | h
        · exact toLex_le_toLex'.2 ⟨Order.succ_le_of_lt h, fun _ ↦ blockMin_le w⟩
        · change a = y at h
          subst h
          exact absurd (hτv w hv) (not_le.2 (by rw [hτ1]; exact w.property))
  · refine ⟨toLex (a, blockMin), fun p hp ↦ ?_, fun v hv ↦ ?_⟩
    · obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
      refine toLex_le_toLex.2 (Or.inl ((hle _ hp).lt_of_ne ?_))
      rintro rfl
      exact haA ⟨_, hp, rfl⟩
    · obtain ⟨⟨y, w⟩, rfl⟩ := toLex.surjective v
      exact toLex_le_toLex'.2 ⟨hge _ hv, fun _ ↦ blockMin_le w⟩

/-- The long ray is a conditionally complete linear order with a least element. -/
noncomputable instance instConditionallyCompleteLinearOrderBot :
    ConditionallyCompleteLinearOrderBot LongLexicographicRay :=
  conditionallyCompleteLinearOrderBotOfExistsIsLUB LongLexicographicRay exists_isLUB


/-- Every countable subset of the long sum is bounded above. -/
theorem bddAbove_of_countable {s : Set LongLexicographicRay} (hs : s.Countable) : BddAbove s := by
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable
    (hs.image fun p : LongLexicographicRay => (ofLex p).1)
  refine ⟨toLex (Order.succ c, blockMin), fun p hp => ?_⟩
  exact toLex_le_toLex.2 (Or.inl ((hc ⟨_, hp, rfl⟩).trans_lt (Order.lt_succ c)))

/-- The closure of each countable subset of the long sum is compact. -/
theorem omegaBounded : ∀ s : Set LongLexicographicRay, s.Countable → IsCompact (closure s) :=
  omegaBounded_of_countable_bddAbove fun _ => bddAbove_of_countable

instance : ConnectedSpace LongLexicographicRay where
  toNonempty := inferInstance

instance : LocallyConnectedSpace LongLexicographicRay := locallyConnectedSpace_of_orderTopology

/-- The long sum is weakly locally compact: its closed intervals are compact. -/
instance instWeaklyLocallyCompactSpace : WeaklyLocallyCompactSpace LongLexicographicRay :=
  weaklyLocallyCompactSpace_of_compactIccSpace

/-- The long sum is countably compact, since the closure of each countable set is compact. -/
instance instCountablyCompactSpace : CountablyCompactSpace LongLexicographicRay :=
  countablyCompactSpace_of_omegaBounded omegaBounded

/-- The long sum is sequentially compact, being countably compact and linearly ordered. -/
instance instSeqCompactSpace : SeqCompactSpace LongLexicographicRay :=
  seqCompactSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩

end LongLexicographicRay

/-- The long sum with a final endpoint adjoined. -/
def LongLexicographicClosedRay := WithTop LongLexicographicRay

namespace LongLexicographicClosedRay

noncomputable instance : CompleteLinearOrder LongLexicographicClosedRay :=
  inferInstanceAs (CompleteLinearOrder (WithTop LongLexicographicRay))

noncomputable instance : TopologicalSpace LongLexicographicClosedRay := Preorder.topology _

instance : OrderTopology LongLexicographicClosedRay := ⟨rfl⟩

instance : DenselyOrdered LongLexicographicClosedRay :=
  inferInstanceAs (DenselyOrdered (WithTop LongLexicographicRay))

instance : CompactSpace LongLexicographicClosedRay := inferInstance

instance : ConnectedSpace LongLexicographicClosedRay where
  toNonempty := inferInstance

instance : LocallyConnectedSpace LongLexicographicClosedRay :=
  locallyConnectedSpace_of_orderTopology

/-- The extended sum is sequentially compact, being compact and linearly ordered. -/
instance instSeqCompactSpace : SeqCompactSpace LongLexicographicClosedRay :=
  seqCompactSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩

/-- The final point `⊤` of the extended sum has no countable neighbourhood base. Otherwise some
sequence would tend to `⊤` from below, so it would eventually lie in the long sum. The countably
many terms in the long sum have an upper bound `b` there, yet the sequence would eventually enter
the neighbourhood `(b, ⊤]` of `⊤`. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology LongLexicographicClosedRay := by
  intro _
  have : (𝓝[<] (⊤ : LongLexicographicClosedRay)).NeBot :=
    nhdsLT_neBot_of_exists_lt ⟨((⊥ : LongLexicographicRay) : WithTop _), WithTop.coe_lt_top _⟩
  obtain ⟨x, hx⟩ := exists_seq_tendsto (𝓝[<] (⊤ : LongLexicographicClosedRay))
  obtain ⟨b, hb⟩ := LongLexicographicRay.bddAbove_of_countable
    ((countable_range x).preimage (WithTop.coe_injective (α := LongLexicographicRay)))
  have hb' : Ioi ((b : WithTop LongLexicographicRay) : LongLexicographicClosedRay) ∈
      𝓝[<] (⊤ : LongLexicographicClosedRay) :=
    mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds (WithTop.coe_lt_top b))
  obtain ⟨n, h₁, h₂⟩ :=
    ((hx.eventually_mem hb').and (hx.eventually_mem self_mem_nhdsWithin)).exists
  obtain ⟨p, hp⟩ := WithTop.ne_top_iff_exists.1 (ne_of_lt (mem_Iio.1 h₂))
  have hpb : p ≤ b := hb (show (p : WithTop LongLexicographicRay) ∈ range x from ⟨n, hp.symm⟩)
  have hbp : (b : WithTop LongLexicographicRay) < p := hp ▸ h₁
  exact (WithTop.coe_lt_coe.1 hbp).not_ge hpb

end LongLexicographicClosedRay
end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.LongLexicographicPaths
section _Consolidated_009

/-!
# Constant paths in the long lexicographic sum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Function
open Prod.Lex

namespace TopologyByExample
namespace LongLexicographicRay

/-- Collapse all earlier blocks to the minimum and all later blocks to the maximum. -/
noncomputable def blockClamp (α : OmegaOne) (p : LongLexicographicRay) : LexicographicHilbertCube :=
  if (ofLex p).1 < α then ⊥ else
    if (ofLex p).1 = α then (ofLex p).2.val else ⊤

/-- The block collapse preserves the order. -/
theorem monotone_blockClamp (α : OmegaOne) : Monotone (blockClamp α) := by
  intro p q hpq
  have hfst := monotone_fst _ _ hpq
  by_cases hp : (ofLex p).1 < α
  · simp only [blockClamp, hp, ↓reduceIte]
    exact bot_le
  by_cases hq : (ofLex q).1 < α
  · exact (hp (hfst.trans_lt hq)).elim
  by_cases hp' : (ofLex p).1 = α
  · by_cases hq' : (ofLex q).1 = α
    · simp only [blockClamp, hp', hq', lt_self_iff_false, ↓reduceIte]
      rcases toLex_le_toLex.1 hpq with h | ⟨_, h⟩
      · change (ofLex p).1 < (ofLex q).1 at h
        rw [hp', hq'] at h
        exact (lt_irrefl _ h).elim
      · exact h
    · simp only [blockClamp, hq, hp', hq', lt_self_iff_false, ↓reduceIte]
      exact le_top
  · have hq' : (ofLex q).1 ≠ α := fun h =>
      hp' (le_antisymm (hfst.trans_eq h) (le_of_not_gt hp))
    simp only [blockClamp, hp, hq, hp', hq', ↓reduceIte]
    exact le_rfl

/-- Every point of the compact cube is attained by a block collapse. -/
theorem surjective_blockClamp (α : OmegaOne) : Surjective (blockClamp α) := by
  intro x
  by_cases hx : x = ⊤
  · subst x
    exact ⟨toLex (Order.succ α, blockMin), by
      simp [blockClamp, not_lt_of_ge (Order.lt_succ α).le, (Order.lt_succ α).ne']⟩
  · exact ⟨toLex (α, ⟨x, lt_top_iff_ne_top.mpr hx⟩), by simp [blockClamp]⟩

/-- The block collapse is continuous because it is a monotone surjection onto a dense order. -/
theorem continuous_blockClamp (α : OmegaOne) : Continuous (blockClamp α) :=
  (monotone_blockClamp α).continuous_of_surjective (surjective_blockClamp α)

/-- The block containing the smaller point distinguishes any ordered pair of points. -/
theorem blockClamp_lt_of_lt {p q : LongLexicographicRay} (hpq : p < q) :
    blockClamp (ofLex p).1 p < blockClamp (ofLex p).1 q := by
  obtain ⟨⟨α, a⟩, rfl⟩ := toLex.surjective p
  obtain ⟨⟨β, b⟩, rfl⟩ := toLex.surjective q
  rcases toLex_lt_toLex.1 hpq with h | ⟨rfl, h⟩
  · simpa [blockClamp, not_lt_of_ge h.le, h.ne'] using a.property
  · simpa [blockClamp] using
      (show (a : LexicographicHilbertCube) < b from h)

/-- Every path in the long sum is constant. -/
instance : TotallyPathDisconnectedSpace LongLexicographicRay := by
  constructor
  intro p q hpq
  rcases lt_trichotomy p q with h | rfl | h
  · exact ((blockClamp_lt_of_lt h).ne (TotallyPathDisconnectedSpace.eq_of_joined _ _
      (hpq.map (continuous_blockClamp _)))).elim
  · rfl
  · exact ((blockClamp_lt_of_lt h).ne (TotallyPathDisconnectedSpace.eq_of_joined _ _
      (hpq.symm.map (continuous_blockClamp _)))).elim

end LongLexicographicRay
namespace LongLexicographicClosedRay

/-- Extend a block collapse by sending the final endpoint to the cube's maximum. -/
noncomputable def blockClamp (α : OmegaOne) :
    LongLexicographicClosedRay → LexicographicHilbertCube :=
  WithTop.recTopCoe ⊤ (LongLexicographicRay.blockClamp α)

/-- The extended block collapse preserves the order. -/
theorem monotone_blockClamp (α : OmegaOne) : Monotone (blockClamp α) := by
  intro p q hpq
  induction p using WithTop.recTopCoe with
  | top =>
    have hq : q = ⊤ := top_le_iff.mp hpq
    subst q
    exact le_rfl
  | coe p =>
    induction q using WithTop.recTopCoe with
    | top => exact le_top
    | coe q => exact LongLexicographicRay.monotone_blockClamp α (WithTop.coe_le_coe.mp hpq)

/-- The extended collapse still attains every point of the cube. -/
theorem surjective_blockClamp (α : OmegaOne) : Surjective (blockClamp α) := by
  intro x
  obtain ⟨p, hp⟩ := LongLexicographicRay.surjective_blockClamp α x
  exact ⟨(p : WithTop LongLexicographicRay), hp⟩

/-- The extended block collapse is continuous. -/
theorem continuous_blockClamp (α : OmegaOne) : Continuous (blockClamp α) :=
  (monotone_blockClamp α).continuous_of_surjective (surjective_blockClamp α)

/-- Every path in the long sum with its final endpoint is constant. -/
instance : TotallyPathDisconnectedSpace LongLexicographicClosedRay := by
  constructor
  suffices h : ∀ p q : LongLexicographicClosedRay, p < q → ¬ Joined p q by
    intro p q hpq
    rcases lt_trichotomy p q with hp | rfl | hq
    · exact (h p q hp hpq).elim
    · rfl
    · exact (h q p hq hpq.symm).elim
  intro p q hpq hj
  induction p using WithTop.recTopCoe with
  | top => exact (not_lt_of_ge le_top hpq).elim
  | coe p =>
    have he := TotallyPathDisconnectedSpace.eq_of_joined _ _
      (hj.map (continuous_blockClamp (ofLex p).1))
    induction q using WithTop.recTopCoe with
    | top =>
      have hne : blockClamp (ofLex p).1 (p : WithTop LongLexicographicRay) <
          blockClamp (ofLex p).1 ⊤ := by
        simp only [blockClamp, WithTop.recTopCoe_coe,
          LongLexicographicRay.blockClamp, lt_self_iff_false, ↓reduceIte]
        exact (ofLex p).2.property
      exact hne.ne he
    | coe q => exact (LongLexicographicRay.blockClamp_lt_of_lt
        (WithTop.coe_lt_coe.mp hpq)).ne he

end LongLexicographicClosedRay
end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.LongLexicographicOrdinals
section _Consolidated_010

/-!
# Closed ordinal copies in the long lexicographic sum

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Function
open Prod.Lex

namespace TopologyByExample
namespace LongLexicographicRay

/-- The map `α ↦ (α, 0)` from `ω₁` to the long ray. -/
noncomputable def ofOmegaOne (α : OmegaOne) : LongLexicographicRay := toLex (α, blockMin)

/-- The map `α ↦ (α, 0)` is strictly monotone. -/
theorem strictMono_ofOmegaOne : StrictMono ofOmegaOne := fun _ _ h ↦ toLex_lt_toLex.2 (Or.inl h)

/-- A point lies below the minimum of the block `α` exactly when its block precedes `α`. -/
theorem lt_ofOmegaOne_iff {p : LongLexicographicRay} {α : OmegaOne} :
    p < ofOmegaOne α ↔ (ofLex p).1 < α := by
  obtain ⟨⟨β, t⟩, rfl⟩ := toLex.surjective p
  change (toLex (β, t) : OmegaOne ×ₗ LongLexicographicBlock) < toLex (α, blockMin) ↔ β < α
  rw [toLex_lt_toLex]
  exact ⟨fun h ↦ h.resolve_right fun h' ↦ (blockMin_le t).not_gt h'.2, Or.inl⟩

/-- A point strictly between the minima of the blocks `α` and `α + 1` lies in the block `α`. -/
theorem fst_eq_of_mem_Ioo {α : OmegaOne} {p : LongLexicographicRay}
    (hp : p ∈ Ioo (ofOmegaOne α) (ofOmegaOne (Order.succ α))) : (ofLex p).1 = α :=
  le_antisymm (Order.le_of_lt_succ (lt_ofOmegaOne_iff.1 hp.2)) (monotone_fst _ _ hp.1.le)

/-- The long sum fails the countable chain condition: the open intervals between consecutive
block minima are uncountably many pairwise disjoint nonempty open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set LongLexicographicRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_of_pairwise_disjoint
    (U := fun α : OmegaOne ↦ Ioo (ofOmegaOne α) (ofOmegaOne (Order.succ α)))
    (fun _ ↦ isOpen_Ioo) (fun α ↦ nonempty_Ioo.2 (strictMono_ofOmegaOne (Order.lt_succ α)))
    fun _ _ hαβ ↦ Set.disjoint_left.2 fun _ h₁ h₂ ↦
      hαβ ((fst_eq_of_mem_Ioo h₁).symm.trans (fst_eq_of_mem_Ioo h₂))

/-- The map `α ↦ (α, 0)` is continuous: the preimage of the ray above `(β, t)` is the ray above
`β`, and the preimage of the ray below `(β, t)` is `[0, β)` if `t = 0` and `[0, β]` otherwise. -/
theorem continuous_ofOmegaOne : Continuous ofOmegaOne := by
  rw [OrderTopology.topology_eq_generate_intervals (α := LongLexicographicRay),
    continuous_generateFrom_iff]
  rintro s ⟨p, rfl | rfl⟩ <;> obtain ⟨⟨β, t⟩, rfl⟩ := toLex.surjective p
  · convert isOpen_Ioi (a := β) using 1
    ext α
    exact lt_ofOmegaOne_iff
  · by_cases ht : blockMin < t
    · convert OmegaOne.isOpen_Iic β using 1
      ext α
      change (toLex (α, blockMin) : OmegaOne ×ₗ LongLexicographicBlock) < toLex (β, t) ↔ α ≤ β
      rw [toLex_lt_toLex]
      refine ⟨fun h ↦ h.elim le_of_lt fun h' ↦ h'.1.le, fun h ↦ ?_⟩
      rcases h.lt_or_eq with h | h
      exacts [Or.inl h, Or.inr ⟨h, ht⟩]
    · convert isOpen_Iio (a := β) using 1
      ext α
      change (toLex (α, blockMin) : OmegaOne ×ₗ LongLexicographicBlock) < toLex (β, t) ↔ α < β
      rw [toLex_lt_toLex]
      exact ⟨fun h ↦ h.resolve_right fun h' ↦ ht h'.2, Or.inl⟩

/-- The map `α ↦ (α, 0)` is an embedding of `ω₁` in the long ray. -/
theorem isInducing_ofOmegaOne : IsInducing ofOmegaOne :=
  isInducing_of_strictMono_of_continuous strictMono_ofOmegaOne continuous_ofOmegaOne


/-- The block minima form a closed subset of the long sum. -/
theorem isClosed_range_ofOmegaOne : IsClosed (range ofOmegaOne) := by
  rw [← isOpen_compl_iff]
  have he : (range ofOmegaOne)ᶜ =
      ⋃ α : OmegaOne, Ioo (ofOmegaOne α) (ofOmegaOne (Order.succ α)) := by
    ext p
    obtain ⟨⟨β, t⟩, rfl⟩ := toLex.surjective p
    constructor
    · intro hp
      have ht : blockMin < t := lt_of_le_of_ne (blockMin_le t) (by
        intro h
        exact hp ⟨β, by simp only [ofOmegaOne, h]; rfl⟩)
      exact mem_iUnion.mpr ⟨β, toLex_lt_toLex.mpr (Or.inr ⟨rfl, ht⟩),
        toLex_lt_toLex.mpr (Or.inl (Order.lt_succ β))⟩
    · rintro hp ⟨γ, hγ⟩
      obtain ⟨α, hl, hr⟩ := mem_iUnion.mp hp
      rw [← hγ] at hl hr
      have hl' : α < γ := by
        rcases toLex_lt_toLex.mp hl with h | ⟨_, h⟩
        · exact h
        · exact (lt_irrefl _ h).elim
      have hr' : γ < Order.succ α := by
        rcases toLex_lt_toLex.mp hr with h | ⟨_, h⟩
        · exact h
        · exact (lt_irrefl _ h).elim
      exact (Order.succ_le_of_lt hl').not_gt hr'
  rw [he]
  exact isOpen_iUnion fun _ => isOpen_Ioo

/-- The ordinal block minima give a closed embedding. -/
theorem isClosedEmbedding_ofOmegaOne : IsClosedEmbedding ofOmegaOne :=
  ⟨⟨isInducing_ofOmegaOne, strictMono_ofOmegaOne.injective⟩, isClosed_range_ofOmegaOne⟩

end LongLexicographicRay
namespace LongLexicographicClosedRay

/-- Map countable ordinals to block minima and the last ordinal to the final endpoint. -/
noncomputable def ofOrdinal : WithTop OmegaOne → LongLexicographicClosedRay :=
  WithTop.map LongLexicographicRay.ofOmegaOne

/-- The ordinal inclusion is strictly monotone. -/
theorem strictMono_ofOrdinal : StrictMono ofOrdinal := by
  intro a b hab
  induction a using WithTop.recTopCoe with
  | top => exact (not_lt_of_ge le_top hab).elim
  | coe a =>
    induction b using WithTop.recTopCoe with
    | top => exact WithTop.coe_lt_top _
    | coe b =>
      exact WithTop.coe_lt_coe.mpr
        (LongLexicographicRay.strictMono_ofOmegaOne (WithTop.coe_lt_coe.mp hab))

/-- The ordinal inclusion is continuous at every point, including the final endpoint. -/
theorem continuous_ofOrdinal : Continuous ofOrdinal := by
  change Continuous (WithTop.map LongLexicographicRay.ofOmegaOne)
  apply OrderTopology.continuous_iff.mpr
  intro p
  induction p using WithTop.recTopCoe with
  | top =>
    constructor
    · have he : WithTop.map LongLexicographicRay.ofOmegaOne ⁻¹'
          Ioi (⊤ : WithTop LongLexicographicRay) = ∅ := by
        ext a
        simp only [mem_preimage, mem_Ioi, mem_empty_iff_false, iff_false]
        exact not_lt_of_ge le_top
      rw [he]
      exact isOpen_empty
    · convert isOpen_Iio (a := (⊤ : WithTop OmegaOne)) using 1
      ext a
      change WithTop.map LongLexicographicRay.ofOmegaOne a <
        (⊤ : WithTop LongLexicographicRay) ↔ a < ⊤
      induction a using WithTop.recTopCoe <;> simp
  | coe p =>
    let β := (ofLex p).1
    let t := (ofLex p).2
    constructor
    · convert isOpen_Ioi (a := (β : WithTop OmegaOne)) using 1
      ext a
      induction a using WithTop.recTopCoe with
      | top =>
        change (p : WithTop LongLexicographicRay) < ⊤ ↔
          (β : WithTop OmegaOne) < ⊤
        simp
      | coe a =>
        change (p : WithTop LongLexicographicRay) <
          ↑(LongLexicographicRay.ofOmegaOne a) ↔ (β : WithTop OmegaOne) < ↑a
        rw [WithTop.coe_lt_coe, WithTop.coe_lt_coe]
        change (toLex (β, t) : OmegaOne ×ₗ LongLexicographicBlock) <
          toLex (a, LongLexicographicRay.blockMin) ↔ β < a
        rw [toLex_lt_toLex]
        exact ⟨fun h => h.resolve_right fun h' =>
          (LongLexicographicRay.blockMin_le t).not_gt h'.2, Or.inl⟩
    · by_cases ht : LongLexicographicRay.blockMin < t
      · convert isOpen_Iio (a := ((Order.succ β : OmegaOne) : WithTop OmegaOne)) using 1
        ext a
        induction a using WithTop.recTopCoe with
        | top =>
          change (⊤ : WithTop LongLexicographicRay) < (p : WithTop LongLexicographicRay) ↔
            (⊤ : WithTop OmegaOne) < ↑(Order.succ β)
          simp
        | coe a =>
          change (↑(LongLexicographicRay.ofOmegaOne a) : WithTop LongLexicographicRay) <
            (p : WithTop LongLexicographicRay) ↔ (a : WithTop OmegaOne) < ↑(Order.succ β)
          rw [WithTop.coe_lt_coe, WithTop.coe_lt_coe]
          change (toLex (a, LongLexicographicRay.blockMin) : OmegaOne ×ₗ LongLexicographicBlock) <
            toLex (β, t) ↔ a < Order.succ β
          rw [toLex_lt_toLex]
          constructor
          · rintro (h | ⟨rfl, _⟩)
            · exact h.trans (Order.lt_succ β)
            · exact Order.lt_succ _
          · intro h
            rcases (Order.le_of_lt_succ h).lt_or_eq with h | h
            · exact Or.inl h
            · exact Or.inr ⟨h, ht⟩
      · convert isOpen_Iio (a := (β : WithTop OmegaOne)) using 1
        ext a
        induction a using WithTop.recTopCoe with
        | top =>
          change (⊤ : WithTop LongLexicographicRay) < (p : WithTop LongLexicographicRay) ↔
            (⊤ : WithTop OmegaOne) < ↑β
          simp
        | coe a =>
          change (↑(LongLexicographicRay.ofOmegaOne a) : WithTop LongLexicographicRay) <
            (p : WithTop LongLexicographicRay) ↔ (a : WithTop OmegaOne) < ↑β
          rw [WithTop.coe_lt_coe, WithTop.coe_lt_coe]
          change (toLex (a, LongLexicographicRay.blockMin) : OmegaOne ×ₗ LongLexicographicBlock) <
            toLex (β, t) ↔ a < β
          rw [toLex_lt_toLex]
          exact ⟨fun h => h.resolve_right fun h' => ht h'.2, Or.inl⟩

/-- The compact ordinal interval embeds as a closed subset. -/
theorem isClosedEmbedding_ofOrdinal : IsClosedEmbedding ofOrdinal :=
  continuous_ofOrdinal.isClosedEmbedding strictMono_ofOrdinal.injective

end LongLexicographicClosedRay
end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.LongOrderBounds
section _Consolidated_011

/-!
# Countable closures in the long line and the long ray

Every countable subset lies in a compact closed interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- The long line is ω-bounded. -/
theorem LongLine.omegaBounded (s : Set LongLine) (hs : s.Countable) :
    IsCompact (closure s) := by
  obtain ⟨⟨b, hb⟩, ⟨a, ha⟩⟩ := LongLine.bddAbove_bddBelow_of_countable hs
  exact (isCompact_Icc (a := a) (b := b)).of_isClosed_subset isClosed_closure
    (closure_minimal (fun _ hx ↦ ⟨ha hx, hb hx⟩) isClosed_Icc)

/-- The long ray is ω-bounded. -/
theorem LongRay.omegaBounded : ∀ s : Set LongRay, s.Countable → IsCompact (closure s) :=
  omegaBounded_of_countable_bddAbove fun _ hs ↦ LongRay.bddAbove_of_countable hs

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.LongSpaceCardinalities
section _Consolidated_012

/-!
# Cardinalities of long spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal Set
namespace TopologyByExample.LongSpaceCardinalities

/-- The long ray has cardinality continuum. -/
theorem longRay : CardinalityContinuum LongRay := by
  unfold CardinalityContinuum
  apply le_antisymm
  · change #(OmegaOne × Ico (0 : ℝ) 1) ≤ 𝔠
    rw [mk_prod, lift_uzero, lift_uzero, mk_Ico_real zero_lt_one]
    have h : #OmegaOne ≤ 𝔠 := by
      change #(Ordinal.ToType (Ordinal.omega 1)) ≤ 𝔠
      rw [mk_toType, Ordinal.card_omega]
      exact aleph_one_le_continuum
    exact (mul_le_mul' h le_rfl).trans_eq continuum_mul_self
  · have h := mk_le_of_injective (f := fun t : Ico (0 : ℝ) 1 =>
      (toLex (⊥, t) : LongRay)) (by
        intro a b hab
        exact congrArg (fun p : LongRay => (ofLex p).2) hab)
    simpa only [mk_Ico_real zero_lt_one] using h

/-- Removing the first point of the long ray leaves continuum many points. -/
theorem openLongRay : CardinalityContinuum OpenLongRay := by
  unfold CardinalityContinuum
  apply le_antisymm
  · exact (mk_le_of_injective (Subtype.val_injective :
      Function.Injective (Subtype.val : OpenLongRay → LongRay))).trans_eq longRay
  · let f : Ioo (0 : ℝ) 1 → OpenLongRay := fun t =>
      ⟨toLex (⊥, ⟨t.val, t.property.1.le, t.property.2⟩),
        Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, t.property.1⟩)⟩
    have hf : Function.Injective f := by
      intro a b hab
      apply Subtype.ext
      exact congrArg (fun p : OpenLongRay => ((ofLex p.val).2 : ℝ)) hab
    have h := mk_le_of_injective hf
    simpa only [mk_Ioo_real zero_lt_one] using h

/-- The two-sided long line has cardinality continuum. -/
theorem longLine : CardinalityContinuum LongLine := by
  change #(OpenLongRay ⊕ LongRay) = 𝔠
  rw [mk_sum, lift_uzero, lift_uzero, openLongRay, longRay, continuum_add_self]

/-- The closed long ray has cardinality continuum. -/
theorem closedLongRay : CardinalityContinuum (OnePoint LongRay) := by
  change #(Option LongRay) = 𝔠
  rw [mk_option, longRay, add_one_eq aleph0_le_continuum]

/-- The long circle has cardinality continuum. -/
theorem longCircle : CardinalityContinuum (OnePoint OpenLongRay) := by
  change #(Option OpenLongRay) = 𝔠
  rw [mk_option, openLongRay, add_one_eq aleph0_le_continuum]

/-- Altering the topology at the added point does not change the continuum cardinality. -/
theorem alteredLongRay : CardinalityContinuum AlteredLongRay := by
  change #(Option LongRay) = 𝔠
  rw [mk_option, longRay, add_one_eq aleph0_le_continuum]

end TopologyByExample.LongSpaceCardinalities

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.OmegaOnePlusOne
section _Consolidated_013

/-!
# The closed ordinal space `[0, ω₁]`

The space `[0, ω₁]` of ordinals up to and including the first uncountable ordinal `ω₁`, with the
order topology. We take it to be the one-point compactification `OnePoint OmegaOne` of the space
`ω₁` of countable ordinals: by `TopologyByExample.onePointHomeomorphWithTop` it is homeomorphic to
`WithTop OmegaOne`, the order `ω₁` with a greatest element added, with its order topology.

Most of its properties come from the one-point compactification. What is particular to it:

* it is linearly orderable (`TopologyByExample.OmegaOnePlusOne.linearlyOrderable`), being
  homeomorphic to `WithTop OmegaOne`;
* it is not sequential (`TopologyByExample.OmegaOnePlusOne.not_sequentialSpace`): the set `ω₁` of
  countable ordinals is sequentially closed, since a sequence of countable ordinals is bounded by
  a countable ordinal `b` and so stays in the compact, hence closed, set `[0, b]`, but it is not
  closed, since its closure contains `ω₁`. Hence it is not first countable;
* every continuous function from `ω₁` to a metric space (for instance, every continuous real
  function) is eventually constant (`TopologyByExample.OmegaOnePlusOne.exists_forall_ge_apply_eq`);
  hence every continuous map from `ω₁` to a compact Hausdorff space extends continuously to
  `[0, ω₁]` (`TopologyByExample.OmegaOnePlusOne.exists_continuous_extension`), and `[0, ω₁]` is the
  Stone–Čech compactification of `ω₁`
  (`TopologyByExample.OmegaOnePlusOne.exists_homeomorph_stoneCech`).

## Main statements

* `TopologyByExample.OmegaOnePlusOne.homeomorphWithTop`: `OnePoint OmegaOne ≃ₜ WithTop OmegaOne`.
* `TopologyByExample.OmegaOnePlusOne.homeomorphIic`,
  `TopologyByExample.OmegaOnePlusOne.exists_homeomorph_Iic`: `[0, ω₁]` is
  homeomorphic to the set `Set.Iic ω₁` of ordinals, with the order topology.
* `TopologyByExample.OmegaOnePlusOne.linearlyOrderable`.
* `TopologyByExample.OmegaOnePlusOne.isSeqClosed_range_coe`,
  `TopologyByExample.OmegaOnePlusOne.not_sequentialSpace`,
  `TopologyByExample.OmegaOnePlusOne.not_firstCountableTopology`.
* `TopologyByExample.OmegaOnePlusOne.exists_forall_ge_dist_lt`,
  `TopologyByExample.OmegaOnePlusOne.exists_forall_ge_apply_eq`,
  `TopologyByExample.OmegaOnePlusOne.exists_tendsto_atTop`,
  `TopologyByExample.OmegaOnePlusOne.exists_continuous_extension`,
  `TopologyByExample.OmegaOnePlusOne.exists_homeomorph_stoneCech`.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 43.

## Tags

closed ordinal space, first uncountable ordinal, one-point compactification, sequential space,
Stone–Čech compactification

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint
open scoped Ordinal

namespace TopologyByExample

namespace OmegaOnePlusOne

/-- `[0, ω₁]`, the one-point compactification of `ω₁`, is `ω₁` with a greatest element added,
with the order topology. -/
noncomputable def homeomorphWithTop : OnePoint OmegaOne ≃ₜ WithTop OmegaOne :=
  onePointHomeomorphWithTop OmegaOne

/-- The map from `ω₁` with a top element added to the ordinals `≤ ω₁`: each countable ordinal to
itself, and the top element to `ω₁`. -/
noncomputable def withTopToIic (x : WithTop OmegaOne) : Set.Iic (ω₁ : Ordinal.{0}) :=
  x.recTopCoe ⟨ω₁, mem_Iic.2 le_rfl⟩ fun y ↦ ⟨OmegaOne.toOrd y, (OmegaOne.toOrd_lt_omega_one y).le⟩

/-- The map `withTopToIic` is strictly monotone. -/
theorem withTopToIic_strictMono : StrictMono withTopToIic := by
  intro a b hab
  induction b using WithTop.recTopCoe with
  | top =>
    induction a using WithTop.recTopCoe with
    | top => exact absurd hab (lt_irrefl _)
    | coe a =>
      change OmegaOne.toOrd a < ω₁
      exact OmegaOne.toOrd_lt_omega_one a
  | coe b =>
    induction a using WithTop.recTopCoe with
    | top => exact absurd hab (not_lt.2 le_top)
    | coe a =>
      change OmegaOne.toOrd a < OmegaOne.toOrd b
      exact OmegaOne.toOrd_lt_toOrd.2 (WithTop.coe_lt_coe.1 hab)

/-- The map `withTopToIic` is surjective: every ordinal `≤ ω₁` is countable or `ω₁`. -/
theorem withTopToIic_surjective : Function.Surjective withTopToIic := by
  rintro ⟨o, ho⟩
  rcases (mem_Iic.1 ho).lt_or_eq with ho | rfl
  · exact ⟨(OmegaOne.mk ⟨o, ho⟩ : OmegaOne), Subtype.ext (OmegaOne.toOrd_mk ⟨o, ho⟩)⟩
  · exact ⟨⊤, rfl⟩

/-- `ω₁` with a greatest element added is order isomorphic to the set of ordinals `≤ ω₁`. -/
noncomputable def withTopOrderIsoIic : WithTop OmegaOne ≃o Set.Iic (ω₁ : Ordinal.{0}) :=
  StrictMono.orderIsoOfSurjective withTopToIic withTopToIic_strictMono withTopToIic_surjective

/-- **`[0, ω₁]` is the ordinal space `ω₁ + 1`.** The one-point compactification of `ω₁` is
homeomorphic to the set of ordinals `≤ ω₁`, with the order topology (equivalently, the subspace
topology from the ordinals). -/
noncomputable def homeomorphIic : OnePoint OmegaOne ≃ₜ Set.Iic (ω₁ : Ordinal.{0}) :=
  homeomorphWithTop.trans withTopOrderIsoIic.toHomeomorph

/-- The one-point compactification of `ω₁` is homeomorphic to the space of ordinals `≤ ω₁`, by
the map that fixes every countable ordinal and sends the point at infinity to `ω₁`. -/
theorem exists_homeomorph_Iic : ∃ e : OnePoint OmegaOne ≃ₜ Set.Iic (ω₁ : Ordinal.{0}),
    (∀ x : OmegaOne, (e x : Ordinal.{0}) = OmegaOne.toOrd x) ∧ (e ∞ : Ordinal.{0}) = ω₁ :=
  ⟨homeomorphIic, fun x ↦ by simp [homeomorphIic, homeomorphWithTop, withTopOrderIsoIic,
    withTopToIic], by simp [homeomorphIic, homeomorphWithTop, withTopOrderIsoIic]⟩

/-- `[0, ω₁]` is linearly orderable: it carries the order topology of a linear order. -/
theorem linearlyOrderable :
    ∃ o : LinearOrder (OnePoint OmegaOne), letI := o; OrderTopology (OnePoint OmegaOne) :=
  (Homeomorph.linearlyOrderable_iff homeomorphWithTop).2 ⟨inferInstance, inferInstance⟩

/-- In `[0, ω₁]`, the set `ω₁` of countable ordinals is sequentially closed: a sequence of
countable ordinals is bounded by some countable ordinal `b`, so it lies in the compact set
`[0, b]`, which is closed, and so does its limit. -/
theorem isSeqClosed_range_coe : IsSeqClosed (range ((↑) : OmegaOne → OnePoint OmegaOne)) := by
  intro x p hx hp
  choose y hy using hx
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range y)
  have hK : IsClosed (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic b) :=
    ((OmegaOne.isCompact_Iic b).image continuous_coe).isClosed
  exact image_subset_range _ _ <|
    hK.mem_of_tendsto hp (Eventually.of_forall fun n ↦ ⟨y n, hb (mem_range_self n), hy n⟩)

/-- `[0, ω₁]` is not sequential: the set `ω₁` of countable ordinals is sequentially closed but not
closed, since it is dense and misses the point `ω₁`. -/
theorem not_sequentialSpace : ¬SequentialSpace (OnePoint OmegaOne) := fun _ ↦ by
  have h : (∞ : OnePoint OmegaOne) ∈ range ((↑) : OmegaOne → OnePoint OmegaOne) := by
    rw [← isSeqClosed_range_coe.isClosed.closure_eq, OnePoint.denseRange_coe.closure_range]
    trivial
  obtain ⟨x, hx⟩ := h
  exact OnePoint.coe_ne_infty x hx

/-- `[0, ω₁]` is not first countable, since first countable spaces are sequential. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (OnePoint OmegaOne) := fun _ ↦
  not_sequentialSpace inferInstance

/-! ### Continuous functions on `ω₁` and the Stone–Čech compactification -/

/-- In `ω₁`, the tail `[a, ω₁)` belongs to the filter of complements of closed compact sets: its
complement lies in the compact set `[0, a]`. -/
theorem Ici_mem_coclosedCompact (a : OmegaOne) : Ici a ∈ coclosedCompact OmegaOne := by
  rw [mem_coclosedCompact_iff]
  refine (OmegaOne.isCompact_Iic a).of_isClosed_subset isClosed_closure ?_
  rw [compl_Ici]
  exact closure_minimal Iio_subset_Iic_self isClosed_Iic

/-- In `ω₁`, the filter of complements of closed compact sets is finer than `atTop`, so a map
that converges along `atTop` converges along it. -/
theorem coclosedCompact_le_atTop : coclosedCompact OmegaOne ≤ atTop :=
  (atTop_basis.ge_iff).2 fun a _ ↦ Ici_mem_coclosedCompact a

/-- **A continuous function on `ω₁` into a metric space is Cauchy at the top.** For every
`ε > 0` there is `a` such that `f` varies by less than `ε` on `[a, ω₁)`. -/
theorem exists_forall_ge_dist_lt {Y : Type*} [PseudoMetricSpace Y] {f : OmegaOne → Y}
    (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ a, ∀ b ≥ a, ∀ c ≥ a, dist (f b) (f c) < ε := by
  by_contra! h
  choose b hb c hc hbc using h
  let t : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun _ x ↦ Order.succ (max (b x) (c x))) n
  have ht (n : ℕ) : t (n + 1) = Order.succ (max (b (t n)) (c (t n))) := rfl
  have hbt (n : ℕ) : b (t n) < t (n + 1) := ht n ▸ (le_max_left _ _).trans_lt (Order.lt_succ _)
  have hct (n : ℕ) : c (t n) < t (n + 1) := ht n ▸ (le_max_right _ _).trans_lt (Order.lt_succ _)
  have hmono : Monotone t := monotone_nat_of_le_succ fun n ↦ (hb (t n)).trans (hbt n).le
  have hbdd : BddAbove (range t) := OmegaOne.bddAbove_of_countable (countable_range t)
  have hlim : Tendsto t atTop (𝓝 (⨆ n, t n)) := tendsto_atTop_isLUB hmono (isLUB_ciSup hbdd)
  have hlim' : Tendsto (fun n ↦ t (n + 1)) atTop (𝓝 (⨆ n, t n)) :=
    hlim.comp (tendsto_add_atTop_nat 1)
  have hb' : Tendsto (fun n ↦ b (t n)) atTop (𝓝 (⨆ n, t n)) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le hlim hlim' (fun n ↦ hb (t n)) fun n ↦ (hbt n).le
  have hc' : Tendsto (fun n ↦ c (t n)) atTop (𝓝 (⨆ n, t n)) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le hlim hlim' (fun n ↦ hc (t n)) fun n ↦ (hct n).le
  have hd : Tendsto (fun n ↦ dist (f (b (t n))) (f (c (t n)))) atTop (𝓝 0) := by
    simpa using ((hf.tendsto _).comp hb').dist ((hf.tendsto _).comp hc')
  obtain ⟨n, hn⟩ := (hd.eventually (gt_mem_nhds hε)).exists
  exact (hbc (t n)).not_gt hn

/-- **Every continuous real function on `ω₁` is eventually constant**, and more generally every
continuous function into a metric space: there is `a` with `f b = f a` for all `b ≥ a`. -/
theorem exists_forall_ge_apply_eq {Y : Type*} [MetricSpace Y] {f : OmegaOne → Y}
    (hf : Continuous f) : ∃ a, ∀ b ≥ a, f b = f a := by
  choose a ha using fun n : ℕ ↦ exists_forall_ge_dist_lt hf (Nat.one_div_pos_of_nat (n := n))
  have hbdd : BddAbove (range a) := OmegaOne.bddAbove_of_countable (countable_range a)
  refine ⟨⨆ n, a n, fun b hb ↦ dist_le_zero.1 (le_of_forall_gt fun ε hε ↦ ?_)⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have han : a n ≤ ⨆ n, a n := le_ciSup hbdd n
  exact (ha n b (han.trans hb) _ han).trans hn

/-- In `ω₁`, a continuous map `f` into a compact Hausdorff space converges along `atTop`: its
cluster point `y` is a limit, since otherwise a continuous function to `[0, 1]` that is `0` at `y`
and `1` off a neighbourhood of `y` would, composed with `f`, not be eventually constant. -/
theorem exists_tendsto_atTop {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {f : OmegaOne → Y} (hf : Continuous f) : ∃ y, Tendsto f atTop (𝓝 y) := by
  obtain ⟨y, -, hy⟩ := isCompact_univ.exists_clusterPt (f := map f atTop) (by simp)
  refine ⟨y, fun U hU ↦ ?_⟩
  by_contra hfU
  obtain ⟨V, hVU, hVo, hyV⟩ := mem_nhds_iff.1 hU
  obtain ⟨g, hg, hgy, hgV⟩ :=
    CompletelyRegularSpace.completely_regular y Vᶜ hVo.isClosed_compl (by simpa using hyV)
  obtain ⟨a, ha⟩ := exists_forall_ge_apply_eq (hg.comp hf)
  -- `f` is frequently outside `V`, where `g = 1`
  have h1 : ∃ b ≥ a, f b ∉ V := by
    have : ∃ᶠ b in atTop, f b ∉ V :=
      not_eventually.1 fun h ↦ hfU (mem_map.2 (h.mono fun b hb ↦ hVU hb))
    obtain ⟨b, hbV, hb⟩ := (this.and_eventually (eventually_ge_atTop a)).exists
    exact ⟨b, hb, hbV⟩
  -- `f` is frequently near `y`, where `g < 1 / 2`
  have hW : g ⁻¹' Iio ⟨1 / 2, by norm_num, by norm_num⟩ ∈ 𝓝 y :=
    (isOpen_Iio.preimage hg).mem_nhds (by simp [hgy, ← Subtype.coe_lt_coe])
  have h2 : ∃ b ≥ a, g (f b) < ⟨1 / 2, by norm_num, by norm_num⟩ := by
    have := (frequently_map.1 (hy.frequently hW)).and_eventually (eventually_ge_atTop a)
    obtain ⟨b, hb, hab⟩ := this.exists
    exact ⟨b, hab, hb⟩
  obtain ⟨b, hb, hbV⟩ := h1
  obtain ⟨c, hc, hcg⟩ := h2
  have hgb : g (f b) = 1 := hgV hbV
  have : g (f b) = g (f c) := (ha b hb).trans (ha c hc).symm
  rw [hgb] at this
  rw [← this] at hcg
  exact absurd hcg (by simp [← Subtype.coe_lt_coe]; norm_num)

/-- **The extension property.** Every continuous map from `ω₁` to a compact Hausdorff space extends
to a continuous map on `[0, ω₁]`. -/
theorem exists_continuous_extension {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    [T2Space Y] {f : OmegaOne → Y} (hf : Continuous f) :
    ∃ g : OnePoint OmegaOne → Y, Continuous g ∧ ∀ x : OmegaOne, g x = f x := by
  obtain ⟨y, hy⟩ := exists_tendsto_atTop hf
  exact ⟨fun p ↦ p.elim y f, (OnePoint.continuous_iff _).2
    ⟨hy.mono_left coclosedCompact_le_atTop, hf⟩, fun _ ↦ rfl⟩

/-- **`[0, ω₁]` is the Stone–Čech compactification of `ω₁`**: it is homeomorphic to `β ω₁` by a
homeomorphism that is the identity on `ω₁`. -/
theorem exists_homeomorph_stoneCech : ∃ e : OnePoint OmegaOne ≃ₜ StoneCech OmegaOne,
    ∀ x : OmegaOne, e x = stoneCechUnit x := by
  obtain ⟨Φ, hΦ, hΦx⟩ := exists_continuous_extension (continuous_stoneCechUnit (α := OmegaOne))
  let Ψ : StoneCech OmegaOne → OnePoint OmegaOne := stoneCechExtend continuous_coe
  have hΨ : Continuous Ψ := continuous_stoneCechExtend _
  have hΨΦ : Ψ ∘ Φ = id := by
    refine (hΨ.comp hΦ).ext_on OnePoint.denseRange_coe continuous_id ?_
    rintro _ ⟨x, rfl⟩
    simp [Ψ, hΦx]
  have hΦΨ : Φ ∘ Ψ = id :=
    stoneCech_hom_ext (hΦ.comp hΨ) continuous_id (funext fun x ↦ by simp [Ψ, hΦx])
  exact ⟨⟨⟨Φ, Ψ, congrFun hΨΦ, congrFun hΦΨ⟩, hΦ, hΨ⟩, hΦx⟩

end OmegaOnePlusOne

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.DeletedOrdinalSquare
section _Consolidated_014

/-!
# The deleted ordinal square

The square of the closed ordinal interval `[0, ω₁]`, with its top corner
removed, is locally compact and ω-bounded. The bounded-strip argument keeps
the closure of every countable subset away from the missing corner.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample

/-- The square of the closed first uncountable ordinal with the top corner removed. -/
abbrev DeletedOrdinalSquare :=
  ↥({((⊤, ⊤) : WithTop OmegaOne × WithTop OmegaOne)}ᶜ :
    Set (WithTop OmegaOne × WithTop OmegaOne))

namespace DeletedOrdinalSquare

/-- The compact square containing the deleted ordinal square. -/
abbrev Compactification := WithTop OmegaOne × WithTop OmegaOne

/-- The closed first uncountable ordinal is compact. -/
instance : CompactSpace (WithTop OmegaOne) :=
  OmegaOnePlusOne.homeomorphWithTop.compactSpace

/-- A point with a finite first coordinate. -/
def left (a : OmegaOne) (b : WithTop OmegaOne) : DeletedOrdinalSquare :=
  ⟨(a, b), by simp⟩

/-- A point with a finite second coordinate. -/
def right (a : WithTop OmegaOne) (b : OmegaOne) : DeletedOrdinalSquare :=
  ⟨(a, b), by simp⟩

/-- A point on the diagonal below the deleted corner. -/
def diagonal (a : OmegaOne) : DeletedOrdinalSquare := left a a

/-- The inclusion of the strip with finite first coordinate is continuous. -/
theorem continuous_left : Continuous fun p : OmegaOne × WithTop OmegaOne ↦ left p.1 p.2 :=
  ((WithTop.continuous_coe.comp continuous_fst).prodMk continuous_snd).subtype_mk _

/-- The inclusion of the strip with finite second coordinate is continuous. -/
theorem continuous_right : Continuous fun p : WithTop OmegaOne × OmegaOne ↦ right p.1 p.2 :=
  (continuous_fst.prodMk (WithTop.continuous_coe.comp continuous_snd)).subtype_mk _

/-- The diagonal map is continuous. -/
theorem continuous_diagonal : Continuous diagonal :=
  continuous_left.comp (continuous_id.prodMk WithTop.continuous_coe)

/-- The deleted square is inhabited. -/
instance : Nonempty DeletedOrdinalSquare := ⟨diagonal ⊥⟩

/-- The deleted square has distinct points. -/
instance : Nontrivial DeletedOrdinalSquare :=
  ⟨⟨left ⊥ ⊤, right ⊤ ⊥, fun h ↦ WithTop.coe_ne_top
    (congrArg (fun p : DeletedOrdinalSquare ↦ p.val.1) h)⟩⟩

/-- The deleted square is an open subspace of the compact square. -/
theorem isOpen_underlying : IsOpen ({((⊤, ⊤) : Compactification)}ᶜ) :=
  isClosed_singleton.isOpen_compl

/-- The deleted square is locally compact. -/
instance : LocallyCompactSpace DeletedOrdinalSquare := isOpen_underlying.locallyCompactSpace

/-- The union of the two closed strips bounded by a countable ordinal. -/
def strip (a : OmegaOne) : Set Compactification :=
  {p | p.1 ≤ (a : WithTop OmegaOne) ∨ p.2 ≤ (a : WithTop OmegaOne)}

/-- A bounded strip is closed. -/
theorem isClosed_strip (a : OmegaOne) : IsClosed (strip a) :=
  (isClosed_le continuous_fst continuous_const).union
    (isClosed_le continuous_snd continuous_const)

/-- A bounded strip is compact. -/
theorem isCompact_strip (a : OmegaOne) : IsCompact (strip a) := (isClosed_strip a).isCompact

/-- The bounded strips avoid the deleted corner. -/
theorem strip_subset_range (a : OmegaOne) :
    strip a ⊆ range (Subtype.val : DeletedOrdinalSquare → Compactification) := by
  intro p hp
  refine ⟨⟨p, ?_⟩, rfl⟩
  intro he
  subst p
  simp [strip] at hp

/-- Every countable subset is contained in one bounded strip. -/
theorem exists_strip_of_countable {s : Set DeletedOrdinalSquare} (hs : s.Countable) :
    ∃ a : OmegaOne, s ⊆ Subtype.val ⁻¹' strip a := by
  have h₁ : (((↑) : OmegaOne → WithTop OmegaOne) ⁻¹' ((fun p ↦ p.val.1) '' s)).Countable :=
    (hs.image _).preimage WithTop.coe_injective
  have h₂ : (((↑) : OmegaOne → WithTop OmegaOne) ⁻¹' ((fun p ↦ p.val.2) '' s)).Countable :=
    (hs.image _).preimage WithTop.coe_injective
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (h₁.union h₂)
  refine ⟨a, fun p hp ↦ ?_⟩
  rcases p with ⟨⟨x, y⟩, hxy⟩
  induction x using WithTop.recTopCoe with
  | coe x =>
    exact Or.inl (WithTop.coe_le_coe.mpr (ha (Or.inl ⟨_, hp, rfl⟩)))
  | top =>
    induction y using WithTop.recTopCoe with
    | top => exact False.elim (hxy rfl)
    | coe y =>
      exact Or.inr (WithTop.coe_le_coe.mpr (ha (Or.inr ⟨_, hp, rfl⟩)))

/-- Every countable subset has compact closure. -/
theorem omegaBounded (s : Set DeletedOrdinalSquare) (hs : s.Countable) : IsCompact (closure s) := by
  obtain ⟨a, ha⟩ := exists_strip_of_countable hs
  have hK := IsInducing.subtypeVal.isCompact_preimage' (isCompact_strip a) (strip_subset_range a)
  exact hK.of_isClosed_subset isClosed_closure
    (closure_minimal ha ((isClosed_strip a).preimage continuous_subtypeVal))

/-- The deleted ordinal square is countably compact. -/
instance : CountablyCompactSpace DeletedOrdinalSquare :=
  countablyCompactSpace_of_omegaBounded omegaBounded

/-- The deleted ordinal square is pseudocompact. -/
theorem pseudocompactSpace : PseudocompactSpace DeletedOrdinalSquare := inferInstance

/-- The missing corner belongs to the closure of the deleted square. -/
theorem corner_mem_closure :
    (⊤, ⊤) ∈ closure (range (Subtype.val : DeletedOrdinalSquare → Compactification)) := by
  apply mem_closure_of_tendsto
    (WithTop.tendsto_coe_atTop.prodMk_nhds WithTop.tendsto_coe_atTop)
  exact Eventually.of_forall fun a : OmegaOne ↦ ⟨diagonal a, rfl⟩

/-- The deleted ordinal square is not compact. -/
theorem not_compactSpace : ¬CompactSpace DeletedOrdinalSquare := by
  intro h
  have hclosed : IsClosed (range (Subtype.val : DeletedOrdinalSquare → Compactification)) :=
    (isCompact_range continuous_subtypeVal).isClosed
  obtain ⟨p, hp⟩ := hclosed.closure_eq ▸ corner_mem_closure
  exact p.property hp

end DeletedOrdinalSquare
end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.DeletedOrdinalFunctions
section _Consolidated_015

/-!
# Continuous functions near the deleted ordinal corner

Every continuous metric-valued map on the deleted ordinal square is constant
on some deleted neighbourhood of its missing corner. Interlacing countable
ordinal sequences first bounds oscillation on interior tails; continuity then
determines the two boundary edges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.DeletedOrdinalSquare

/-- The interior square of countable ordinals, as a map into the deleted square. -/
def interior (p : OmegaOne × OmegaOne) : DeletedOrdinalSquare := left p.1 p.2

/-- The inclusion of the interior square is continuous. -/
theorem continuous_interior : Continuous interior :=
  continuous_left.comp (continuous_fst.prodMk (WithTop.continuous_coe.comp continuous_snd))

/-- The oscillation of a continuous metric-valued map is small on a sufficiently late
interior quadrant. -/
theorem exists_forall_ge_dist_lt {Y : Type*} [PseudoMetricSpace Y]
    {f : DeletedOrdinalSquare → Y} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ a : OmegaOne, ∀ p : OmegaOne × OmegaOne, a ≤ p.1 → a ≤ p.2 →
      ∀ q : OmegaOne × OmegaOne, a ≤ q.1 → a ≤ q.2 →
        dist (f (interior p)) (f (interior q)) < ε := by
  by_contra! h
  choose p hp₁ hp₂ q hq₁ hq₂ hpq using h
  let next (a : OmegaOne) := Order.succ (max (p a).1 (max (p a).2 (max (q a).1 (q a).2)))
  let t : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun _ a ↦ next a) n
  have h₁ (n : ℕ) : (p (t n)).1 < t (n + 1) :=
    (le_max_left _ _).trans_lt (Order.lt_succ _)
  have h₂ (n : ℕ) : (p (t n)).2 < t (n + 1) :=
    ((le_max_left _ _).trans (le_max_right _ _)).trans_lt (Order.lt_succ _)
  have h₃ (n : ℕ) : (q (t n)).1 < t (n + 1) :=
    (((le_max_left _ _).trans (le_max_right _ _)).trans (le_max_right _ _)).trans_lt
      (Order.lt_succ _)
  have h₄ (n : ℕ) : (q (t n)).2 < t (n + 1) :=
    (((le_max_right _ _).trans (le_max_right _ _)).trans (le_max_right _ _)).trans_lt
      (Order.lt_succ _)
  have hmono : Monotone t := monotone_nat_of_le_succ fun n ↦ (hp₁ (t n)).trans (h₁ n).le
  have hbdd : BddAbove (range t) := OmegaOne.bddAbove_of_countable (countable_range t)
  have ht : Tendsto t atTop (𝓝 (⨆ n, t n)) := tendsto_atTop_isLUB hmono (isLUB_ciSup hbdd)
  have ht' := ht.comp (tendsto_add_atTop_nat 1)
  have hp₁' := tendsto_of_tendsto_of_tendsto_of_le_of_le ht ht'
    (fun n ↦ hp₁ (t n)) (fun n ↦ (h₁ n).le)
  have hp₂' := tendsto_of_tendsto_of_tendsto_of_le_of_le ht ht'
    (fun n ↦ hp₂ (t n)) (fun n ↦ (h₂ n).le)
  have hq₁' := tendsto_of_tendsto_of_tendsto_of_le_of_le ht ht'
    (fun n ↦ hq₁ (t n)) (fun n ↦ (h₃ n).le)
  have hq₂' := tendsto_of_tendsto_of_tendsto_of_le_of_le ht ht'
    (fun n ↦ hq₂ (t n)) (fun n ↦ (h₄ n).le)
  have hfp := ((hf.comp continuous_interior).tendsto _).comp (hp₁'.prodMk_nhds hp₂')
  have hfq := ((hf.comp continuous_interior).tendsto _).comp (hq₁'.prodMk_nhds hq₂')
  have hd : Tendsto (fun n ↦ dist (f (interior (p (t n)))) (f (interior (q (t n)))))
      atTop (𝓝 0) := by simpa using hfp.dist hfq
  obtain ⟨n, hn⟩ := (hd.eventually (gt_mem_nhds hε)).exists
  exact (hpq (t n)).not_gt hn

/-- A continuous metric-valued map is constant on a sufficiently late interior quadrant. -/
theorem exists_forall_interior_eq {Y : Type*} [MetricSpace Y]
    {f : DeletedOrdinalSquare → Y} (hf : Continuous f) :
    ∃ a : OmegaOne, ∀ p : OmegaOne × OmegaOne, a ≤ p.1 → a ≤ p.2 →
      f (interior p) = f (diagonal a) := by
  choose a ha using fun n : ℕ ↦ exists_forall_ge_dist_lt hf (Nat.one_div_pos_of_nat (n := n))
  have hbdd : BddAbove (range a) := OmegaOne.bddAbove_of_countable (countable_range a)
  refine ⟨⨆ n, a n, fun p hp₁ hp₂ ↦ dist_le_zero.mp (le_of_forall_gt fun ε hε ↦ ?_)⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have han : a n ≤ ⨆ n, a n := le_ciSup hbdd n
  exact (ha n p (han.trans hp₁) (han.trans hp₂) (_, _) han han).trans hn

/-- A continuous metric-valued map is constant on a deleted neighbourhood of the corner. -/
theorem exists_forall_tail_eq {Y : Type*} [MetricSpace Y]
    {f : DeletedOrdinalSquare → Y} (hf : Continuous f) :
    ∃ a : OmegaOne, ∀ p : DeletedOrdinalSquare,
      (a : WithTop OmegaOne) ≤ p.val.1 → (a : WithTop OmegaOne) ≤ p.val.2 →
        f p = f (diagonal a) := by
  obtain ⟨a, ha⟩ := exists_forall_interior_eq hf
  have hleft (b : OmegaOne) (hb : a ≤ b) : f (left b ⊤) = f (diagonal a) := by
    have ht : Tendsto (fun c : OmegaOne ↦ f (left b c)) atTop (𝓝 (f (left b ⊤))) :=
      ((hf.comp (continuous_left.comp (continuous_const.prodMk continuous_id))).tendsto
        (⊤ : WithTop OmegaOne)).comp WithTop.tendsto_coe_atTop
    have he : ∀ᶠ c : OmegaOne in atTop, f (left b c) = f (diagonal a) :=
      (eventually_ge_atTop a).mono fun c hc ↦ ha (b, c) hb hc
    exact tendsto_nhds_unique ht (tendsto_const_nhds.congr' (he.mono fun _ h ↦ h.symm))
  have hright (b : OmegaOne) (hb : a ≤ b) : f (right ⊤ b) = f (diagonal a) := by
    have ht : Tendsto (fun c : OmegaOne ↦ f (right c b)) atTop (𝓝 (f (right ⊤ b))) :=
      ((hf.comp (continuous_right.comp (continuous_id.prodMk continuous_const))).tendsto
        (⊤ : WithTop OmegaOne)).comp WithTop.tendsto_coe_atTop
    have he : ∀ᶠ c : OmegaOne in atTop, f (right c b) = f (diagonal a) :=
      (eventually_ge_atTop a).mono fun c hc ↦ ha (c, b) hc hb
    exact tendsto_nhds_unique ht (tendsto_const_nhds.congr' (he.mono fun _ h ↦ h.symm))
  refine ⟨a, fun ⟨⟨x, y⟩, hxy⟩ hx hy ↦ ?_⟩
  induction x using WithTop.recTopCoe with
  | top =>
    induction y using WithTop.recTopCoe with
    | top => exact False.elim (hxy rfl)
    | coe y => exact hright y (WithTop.coe_le_coe.mp hy)
  | coe x =>
    induction y using WithTop.recTopCoe with
    | top => exact hleft x (WithTop.coe_le_coe.mp hx)
    | coe y => exact ha (x, y) (WithTop.coe_le_coe.mp hx) (WithTop.coe_le_coe.mp hy)

/-- The deleted ordinal square is not normal: the diagonal and a boundary edge cannot
be separated by a real-valued continuous function. -/
theorem not_normalSpace : ¬NormalSpace DeletedOrdinalSquare := by
  intro h
  have hD : IsClosed {p : DeletedOrdinalSquare | p.val.1 = p.val.2} :=
    isClosed_eq (continuous_fst.comp continuous_subtypeVal)
      (continuous_snd.comp continuous_subtypeVal)
  have hE : IsClosed {p : DeletedOrdinalSquare | p.val.2 = ⊤} :=
    isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const
  have hDE : Disjoint {p : DeletedOrdinalSquare | p.val.1 = p.val.2}
      {p : DeletedOrdinalSquare | p.val.2 = ⊤} := by
    apply disjoint_left.mpr
    intro p hp hq
    exact p.property (Prod.ext (hp.trans hq) hq)
  obtain ⟨f, hfD, hfE, -⟩ := exists_continuous_zero_one_of_isClosed hD hE hDE
  obtain ⟨a, ha⟩ := exists_forall_tail_eq f.continuous
  have heq := ha (left a ⊤) le_rfl le_top
  have hz : f (diagonal a) = 0 := hfD rfl
  have ho : f (left a ⊤) = 1 := hfE rfl
  exact zero_ne_one (hz.symm.trans (heq.symm.trans ho))

end TopologyByExample.DeletedOrdinalSquare

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.OmegaOnePlusOnePlusReverseOmega
section _Consolidated_016

/-!
# The ordered space `ω₁ + 1 + ω*`

The space `TopologyByExample.OmegaOnePlusOnePlusReverseOmega` is the linear order `ω₁ + 1 + ω*`
with its order topology: the ordinals up to and including `ω₁`, followed by a copy of the natural
numbers in reverse order, `⋯ < 2 < 1 < 0`. We model it as the lexicographic sum
`WithTop OmegaOne ⊕ₗ ℕᵒᵈ`; the point `ofTop ⊤` is `ω₁`, and `ofNat n` is the copy of `n`.

## Main statements

* `exists_isLUB`, `exists_completeLinearOrder_orderTopology`: the order is complete, so the space
  is the order topology of a complete linear order;
* `scatteredSpace`: the space is scattered;
* `not_countableChainCondition`: the successor ordinals below `ω₁` are uncountably many disjoint
  open singletons;
* `isSeqClosed_countableOrdinals`, `not_sequentialSpace`: the countable ordinals form a
  sequentially closed set that is not closed;
* `tendsto_ofNat_and_not_isCountablyGenerated`: the point `ω₁` is the limit of the sequence
  `0, 1, 2, …` of the reversed copy of `ω`, but has no countable neighbourhood base.

## Tags

ordinal, order topology, lexicographic sum, sequential space, first countable

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The linear order `ω₁ + 1 + ω*`, as the lexicographic sum of `ω₁ + 1` (`WithTop OmegaOne`) and
the natural numbers in reverse order, with its order topology. -/
def OmegaOnePlusOnePlusReverseOmega : Type := WithTop OmegaOne ⊕ₗ ℕᵒᵈ

namespace OmegaOnePlusOnePlusReverseOmega

local notation "W" => OmegaOnePlusOnePlusReverseOmega

/-- The lexicographic order. -/
noncomputable instance : LinearOrder W :=
  inferInstanceAs (LinearOrder (WithTop OmegaOne ⊕ₗ ℕᵒᵈ))

/-- The order topology. -/
noncomputable instance : TopologicalSpace W :=
  Preorder.topology W

instance : OrderTopology W :=
  ⟨rfl⟩

/-- The point of `ω₁ + 1` given by an ordinal at most `ω₁`. -/
def ofTop (a : WithTop OmegaOne) : W :=
  toLex (Sum.inl a)

/-- The copy of the natural number `n` in the final segment `ω*`. -/
def ofNat (n : ℕ) : W :=
  toLex (Sum.inr (OrderDual.toDual n))

instance : Nonempty W :=
  ⟨ofNat 0⟩

theorem eq_ofTop_or_eq_ofNat (x : W) : (∃ a, x = ofTop a) ∨ ∃ n, x = ofNat n := by
  obtain ⟨a | n, rfl⟩ := toLex.surjective (x : WithTop OmegaOne ⊕ₗ ℕᵒᵈ)
  · exact .inl ⟨a, rfl⟩
  · exact .inr ⟨OrderDual.ofDual n, rfl⟩

@[simp]
theorem ofTop_le_ofTop {a b : WithTop OmegaOne} : ofTop a ≤ ofTop b ↔ a ≤ b :=
  Sum.Lex.inl_le_inl_iff

@[simp]
theorem ofTop_lt_ofTop {a b : WithTop OmegaOne} : ofTop a < ofTop b ↔ a < b :=
  Sum.Lex.inl_lt_inl_iff

@[simp]
theorem ofNat_le_ofNat {m n : ℕ} : ofNat m ≤ ofNat n ↔ n ≤ m :=
  Sum.Lex.inr_le_inr_iff

@[simp]
theorem ofNat_lt_ofNat {m n : ℕ} : ofNat m < ofNat n ↔ n < m :=
  Sum.Lex.inr_lt_inr_iff

theorem ofTop_lt_ofNat (a : WithTop OmegaOne) (n : ℕ) : ofTop a < ofNat n :=
  Sum.Lex.inl_lt_inr _ _

@[simp]
theorem not_ofNat_le_ofTop {a : WithTop OmegaOne} {n : ℕ} : ¬ofNat n ≤ ofTop a :=
  Sum.Lex.not_inr_le_inl

@[simp]
theorem not_ofNat_lt_ofTop {a : WithTop OmegaOne} {n : ℕ} : ¬ofNat n < ofTop a :=
  Sum.Lex.not_inr_lt_inl

@[simp]
theorem ofTop_inj {a b : WithTop OmegaOne} : ofTop a = ofTop b ↔ a = b :=
  ⟨fun h ↦ le_antisymm (ofTop_le_ofTop.1 h.le) (ofTop_le_ofTop.1 h.ge), fun h ↦ h ▸ rfl⟩

@[simp]
theorem ofNat_inj {m n : ℕ} : ofNat m = ofNat n ↔ m = n :=
  ⟨fun h ↦ le_antisymm (ofNat_le_ofNat.1 h.ge) (ofNat_le_ofNat.1 h.le), fun h ↦ h ▸ rfl⟩

@[simp]
theorem ofTop_ne_ofNat {a : WithTop OmegaOne} {n : ℕ} : ofTop a ≠ ofNat n :=
  (ofTop_lt_ofNat a n).ne

/-! ### Completeness -/

/-- Every set has a least upper bound: the greatest point of `ω*` it contains, if it meets `ω*`,
and otherwise the supremum of its points in `ω₁ + 1`. -/
theorem exists_isLUB (s : Set W) : ∃ x, IsLUB s x := by
  classical
  by_cases hB : ∃ n, ofNat n ∈ s
  · refine ⟨ofNat (Nat.find hB), fun x hx ↦ ?_, fun v hv ↦ hv (Nat.find_spec hB)⟩
    rcases eq_ofTop_or_eq_ofNat x with ⟨a, rfl⟩ | ⟨k, rfl⟩
    · exact (ofTop_lt_ofNat a _).le
    · exact ofNat_le_ofNat.2 (Nat.find_min' hB hx)
  · simp only [not_exists] at hB
    refine ⟨ofTop (sSup {a | ofTop a ∈ s}), fun x hx ↦ ?_, fun v hv ↦ ?_⟩
    · rcases eq_ofTop_or_eq_ofNat x with ⟨a, rfl⟩ | ⟨k, rfl⟩
      · exact ofTop_le_ofTop.2 (le_sSup hx)
      · exact absurd hx (hB k)
    · rcases eq_ofTop_or_eq_ofNat v with ⟨c, rfl⟩ | ⟨k, rfl⟩
      · exact ofTop_le_ofTop.2 (sSup_le fun a ha ↦ ofTop_le_ofTop.1 (hv ha))
      · exact (ofTop_lt_ofNat _ k).le

/-- The space is the order topology of a complete linear order. -/
theorem exists_completeLinearOrder_orderTopology :
    ∃ o : CompleteLinearOrder W, letI := o; OrderTopology W := by
  choose u hu using exists_isLUB
  have hl (s : Set W) : IsGLB s (u (lowerBounds s)) := isLUB_lowerBounds.1 (hu _)
  let : CompleteLattice W :=
    { (inferInstance : Lattice W) with
      sSup := u
      sInf := fun s ↦ u (lowerBounds s)
      isLUB_sSup := hu
      isGLB_sInf := hl
      top := u univ
      le_top := fun x ↦ (hu univ).1 (mem_univ x)
      bot := u (lowerBounds univ)
      bot_le := fun x ↦ (hl univ).1 (mem_univ x) }
  exact ⟨{ (inferInstance : LinearOrder W), this, LinearOrder.toBiheytingAlgebra W with },
    inferInstance⟩

/-! ### Isolated points and open initial segments -/

/-- Every point of the final segment `ω*` is isolated. -/
theorem isOpen_singleton_ofNat (n : ℕ) : IsOpen ({ofNat n} : Set W) := by
  cases n with
  | zero =>
    convert isOpen_Ioi (a := ofNat 1) using 1
    ext x
    rcases eq_ofTop_or_eq_ofNat x with ⟨a, rfl⟩ | ⟨k, rfl⟩
    · simp
    · simp only [mem_singleton_iff, ofNat_inj, mem_Ioi, ofNat_lt_ofNat]
      omega
  | succ n =>
    convert isOpen_Ioo (a := ofNat (n + 2)) (b := ofNat n) using 1
    ext x
    rcases eq_ofTop_or_eq_ofNat x with ⟨a, rfl⟩ | ⟨k, rfl⟩
    · simp
    · simp only [mem_singleton_iff, ofNat_inj, mem_Ioo, ofNat_lt_ofNat]
      omega

/-- For a countable ordinal `α`, the closed initial segment `[0, α]` is open: it is `[0, α + 1)`. -/
theorem isOpen_Iic_ofTop_coe (α : OmegaOne) : IsOpen (Iic (ofTop (α : WithTop OmegaOne))) := by
  convert isOpen_Iio (a := ofTop ((Order.succ α : OmegaOne) : WithTop OmegaOne)) using 1
  ext x
  rcases eq_ofTop_or_eq_ofNat x with ⟨a, rfl⟩ | ⟨k, rfl⟩
  · simp only [mem_Iic, mem_Iio, ofTop_le_ofTop, ofTop_lt_ofTop]
    cases a using WithTop.recTopCoe with
    | top => simp
    | coe γ => simp [Order.lt_succ_iff]
  · simp

/-! ### The values -/

/-- The space is scattered: a set meeting `ω*` has an isolated point there, and otherwise its
least element is isolated in it. -/
theorem scatteredSpace : ScatteredSpace W := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  by_cases hB : ∃ n, ofNat n ∈ s
  · obtain ⟨n, hn⟩ := hB
    exact ⟨ofNat n, hn, {ofNat n}, (isOpen_singleton_ofNat n).mem_nhds rfl, inter_subset_left⟩
  simp only [not_exists] at hB
  have hA : {a | ofTop a ∈ s}.Nonempty := by
    obtain ⟨x, hx⟩ := hs
    rcases eq_ofTop_or_eq_ofNat x with ⟨a, rfl⟩ | ⟨k, rfl⟩
    · exact ⟨a, hx⟩
    · exact absurd hx (hB k)
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min _ hA
  have hs' : ∀ x ∈ s, ∃ c, x = ofTop c ∧ a ≤ c := fun x hx ↦ by
    rcases eq_ofTop_or_eq_ofNat x with ⟨c, rfl⟩ | ⟨k, rfl⟩
    · exact ⟨c, rfl, not_lt.1 (hmin c hx)⟩
    · exact absurd hx (hB k)
  cases a using WithTop.recTopCoe with
  | top =>
    refine ⟨_, ha, univ, univ_mem, fun x hx ↦ ?_⟩
    obtain ⟨c, rfl, hc⟩ := hs' x hx.2
    exact ofTop_inj.2 (top_le_iff.1 hc)
  | coe α =>
    refine ⟨_, ha, Iic (ofTop α), (isOpen_Iic_ofTop_coe α).mem_nhds (mem_Iic.2 le_rfl),
      fun x hx ↦ ?_⟩
    obtain ⟨c, rfl, hc⟩ := hs' x hx.2
    exact le_antisymm hx.1 (ofTop_le_ofTop.2 hc)

/-- The space does not satisfy the countable chain condition: the sets `(α, α + 1]`, for the
uncountably many countable ordinals `α`, are disjoint, open and nonempty. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set W), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  set U : OmegaOne → Set W := fun α ↦
    Iic (ofTop ((Order.succ α : OmegaOne) : WithTop OmegaOne)) ∩ Ioi (ofTop α) with hU
  have hdisj {α β : OmegaOne} (h : α < β) : Disjoint (U α) (U β) := by
    refine disjoint_left.2 fun x hx hy ↦ ?_
    have h1 : ofTop ((Order.succ α : OmegaOne) : WithTop OmegaOne) ≤ ofTop β :=
      ofTop_le_ofTop.2 (WithTop.coe_le_coe.2 (Order.succ_le_of_lt h))
    exact (hy.2.trans_le (hx.1.trans h1)).false
  refine not_countableChainCondition_of_pairwise_disjoint (ι := OmegaOne) (U := U)
    (fun α ↦ (isOpen_Iic_ofTop_coe _).inter isOpen_Ioi)
    (fun α ↦ ⟨_, mem_Iic.2 le_rfl, ofTop_lt_ofTop.2 (WithTop.coe_lt_coe.2 (Order.lt_succ α))⟩)
    fun α β hne ↦ ?_
  rcases lt_or_gt_of_ne hne with h | h
  · exact hdisj h
  · exact (hdisj h).symm

/-- The countable ordinals, as a subset of `ω₁ + 1 + ω*`. -/
def countableOrdinals : Set W :=
  range fun α : OmegaOne ↦ ofTop α

/-- `ω₁` is the least upper bound of the countable ordinals. -/
theorem isLUB_countableOrdinals : IsLUB countableOrdinals (ofTop ⊤) := by
  refine ⟨?_, fun v hv ↦ ?_⟩
  · rintro _ ⟨α, rfl⟩
    exact ofTop_le_ofTop.2 le_top
  · rcases eq_ofTop_or_eq_ofNat v with ⟨c, rfl⟩ | ⟨k, rfl⟩
    · refine ofTop_le_ofTop.2 ?_
      cases c using WithTop.recTopCoe with
      | top => exact le_rfl
      | coe γ =>
        exact absurd (WithTop.coe_le_coe.1 (ofTop_le_ofTop.1 (hv ⟨Order.succ γ, rfl⟩)))
          (Order.lt_succ γ).not_ge
    · exact (ofTop_lt_ofNat _ k).le

/-- `ω₁` lies in the closure of the countable ordinals. -/
theorem top_mem_closure : ofTop ⊤ ∈ closure countableOrdinals :=
  isLUB_countableOrdinals.mem_closure ⟨_, ⊥, rfl⟩

/-- `ω₁` is not a countable ordinal. -/
theorem top_notMem : ofTop ⊤ ∉ countableOrdinals := by
  rintro ⟨α, h⟩
  exact WithTop.coe_ne_top (ofTop_inj.1 h)

/-- The countable ordinals form a sequentially closed set: a sequence of countable ordinals is
bounded by a countable ordinal `b`, so its limit lies in the closed set `[0, b]`. -/
theorem isSeqClosed_countableOrdinals : IsSeqClosed countableOrdinals := by
  intro x p hx hp
  choose f hf using hx
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  have hle : p ≤ ofTop b := isClosed_Iic.mem_of_tendsto hp (Eventually.of_forall fun n ↦ by
    rw [← hf n]
    exact ofTop_le_ofTop.2 (WithTop.coe_le_coe.2 (hb (mem_range_self n))))
  rcases eq_ofTop_or_eq_ofNat p with ⟨c, rfl⟩ | ⟨k, rfl⟩
  · cases c using WithTop.recTopCoe with
    | top => exact absurd (ofTop_le_ofTop.1 hle) (by simp)
    | coe γ => exact ⟨γ, rfl⟩
  · exact absurd hle not_ofNat_le_ofTop

/-- The space is not sequential: the countable ordinals form a sequentially closed set that is
not closed. -/
theorem not_sequentialSpace : ¬SequentialSpace W := fun _ ↦
  top_notMem (isSeqClosed_countableOrdinals.isClosed.closure_eq ▸ top_mem_closure)

/-- The copies `ofNat n` of the natural numbers converge to `ω₁`. -/
theorem tendsto_ofNat : Tendsto ofNat atTop (𝓝 (ofTop ⊤)) := by
  refine tendsto_order.2 ⟨fun a ha ↦ Eventually.of_forall fun n ↦ ?_, fun b hb ↦ ?_⟩
  · rcases eq_ofTop_or_eq_ofNat a with ⟨c, rfl⟩ | ⟨k, rfl⟩
    · exact ofTop_lt_ofNat c n
    · exact absurd ha not_ofNat_lt_ofTop
  · rcases eq_ofTop_or_eq_ofNat b with ⟨c, rfl⟩ | ⟨k, rfl⟩
    · exact absurd hb (not_lt.2 (ofTop_le_ofTop.2 le_top))
    · exact (eventually_gt_atTop k).mono fun n hn ↦ ofNat_lt_ofNat.2 hn

/-- `ω₁` has no countable neighbourhood base: otherwise, choosing a countable ordinal in each
member of a decreasing countable base would give a sequence of countable ordinals converging to
`ω₁`, against `isSeqClosed_countableOrdinals`. -/
theorem not_isCountablyGenerated_nhds_top : ¬(𝓝 (ofTop ⊤ : W)).IsCountablyGenerated := fun h ↦ by
  obtain ⟨U, hU⟩ := (𝓝 (ofTop ⊤ : W)).exists_antitone_basis
  have hex (n : ℕ) : ∃ y ∈ countableOrdinals, y ∈ U n := by
    obtain ⟨y, hyU, hyA⟩ := mem_closure_iff_nhds.1 top_mem_closure (U n) (hU.mem n)
    exact ⟨y, hyA, hyU⟩
  choose y hyA hyU using hex
  exact top_notMem (isSeqClosed_countableOrdinals hyA (hU.tendsto hyU))

/-- The point `ω₁` is the limit of the sequence `0, 1, 2, …` of the final segment `ω*`, but it has
no countable neighbourhood base. -/
theorem tendsto_ofNat_and_not_isCountablyGenerated :
    Tendsto ofNat atTop (𝓝 (ofTop ⊤)) ∧ ¬(𝓝 (ofTop ⊤ : W)).IsCountablyGenerated :=
  ⟨tendsto_ofNat, not_isCountablyGenerated_nhds_top⟩

end OmegaOnePlusOnePlusReverseOmega

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Spaces.OmegaOnePower
section _Consolidated_017

/-!
# The countable power `ω₁^ℕ` of the first uncountable ordinal

The space `ω₁^ℕ` is the type `ℕ → OmegaOne` of sequences of countable ordinals, with the product
topology. Nothing about it is proved directly: every value follows from the values of `ω₁`
(`TopologyByExample.Spaces.OmegaOne`) by theorems about countable powers. It is first countable
and Hausdorff (by instance search), ω-bounded, hence countably compact and sequentially
compact, but neither compact nor weakly locally compact, and so not Lindelöf. It differs from
`ω₁` only in weak local compactness.

## Main statements

* `TopologyByExample.OmegaOnePower.omegaBounded`
* `TopologyByExample.OmegaOnePower.instCountablyCompactSpace` (and `SeqCompactSpace`,
  `FirstCountableTopology`, `T2Space` by instance search)
* `TopologyByExample.OmegaOnePower.not_compactSpace`
* `TopologyByExample.OmegaOnePower.not_weaklyLocallyCompactSpace`
* `TopologyByExample.OmegaOnePower.not_lindelofSpace`
* `TopologyByExample.OmegaOnePower.not_separableSpace`

## Normality

`ω₁^ℕ` is normal, but not completely normal.

Normality is proved directly, without the theory of normality of products of ordinals. The space
`ω₁^ℕ` maps coordinatewise into `(ω₁ + 1)^ℕ` (`ℕ → WithTop OmegaOne`), which is compact Hausdorff
and so normal. Two disjoint closed subsets `A` and `B` of `ω₁^ℕ` have disjoint closures there: if
`p` lies in both closures, one picks points alternately from `A` and `B` converging, coordinate by
coordinate, to a single point `q` of `ω₁^ℕ` (it agrees with `p` where `p` is a countable ordinal,
and is the supremum of a countable increasing sequence of countable ordinals where `p` is `⊤`), so
`q ∈ A ∩ B`. The only property of `ω₁` used is that countable sets of countable ordinals are
bounded. The general lemma `Continuous.normalSpace_of_disjoint_closure_image` then separates the
two closures in `(ω₁ + 1)^ℕ` and pulls the separating open sets back.

Complete normality fails by Katětov's argument in a copy of `ω₁ × (ω + 1)` sitting in the first
two coordinates. It rests on the fact that a closed subset of `ω₁` consisting of isolated points
is bounded (`TopologyByExample.OmegaOne.bddAbove_of_isClosed`).

* `TopologyByExample.OmegaOnePower.exists_mem_inter_of_mem_closure`: closed subsets of `ω₁^ℕ`
  whose closures in `(ω₁ + 1)^ℕ` meet must meet.
* `TopologyByExample.OmegaOnePower.instNormalSpace`: `ω₁^ℕ` is normal.
* `TopologyByExample.OmegaOnePower.not_completelyNormalSpace`: `ω₁^ℕ` is not completely normal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OmegaOnePower

/-- `ω₁^ℕ` is ω-bounded, as a countable power of an ω-bounded space. -/
theorem omegaBounded : ∀ s : Set (ℕ → OmegaOne), s.Countable → IsCompact (closure s) :=
  omegaBounded_pi_nat OmegaOne.omegaBounded

/-- `ω₁^ℕ` is countably compact, being ω-bounded. -/
instance instCountablyCompactSpace : CountablyCompactSpace (ℕ → OmegaOne) :=
  countablyCompactSpace_of_omegaBounded omegaBounded

example : SeqCompactSpace (ℕ → OmegaOne) := inferInstance

example : FirstCountableTopology (ℕ → OmegaOne) := inferInstance

example : T2Space (ℕ → OmegaOne) := inferInstance

/-- `ω₁^ℕ` is not compact, since `ω₁` is not. -/
theorem not_compactSpace : ¬CompactSpace (ℕ → OmegaOne) :=
  compactSpace_pi_nat_iff.not.2 OmegaOne.not_compactSpace

/-- `ω₁^ℕ` is not weakly locally compact, since `ω₁` is not compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace (ℕ → OmegaOne) :=
  weaklyLocallyCompactSpace_pi_nat_iff.not.2 OmegaOne.not_compactSpace

/-- `ω₁^ℕ` is not Lindelöf: a countably compact Lindelöf space is compact. -/
theorem not_lindelofSpace : ¬LindelofSpace (ℕ → OmegaOne) := fun _ ↦
  not_compactSpace LindelofSpace.compactSpace

/-- `ω₁^ℕ` is not separable: a separable ω-bounded space is compact. -/
theorem not_separableSpace : ¬TopologicalSpace.SeparableSpace (ℕ → OmegaOne) := fun _ ↦
  not_compactSpace (compactSpace_of_separableSpace_of_omegaBounded omegaBounded)

/-! ### Normality -/

open Filter Set Topology

/-- If a point `p` of `(ω₁ + 1)^ℕ` lies in the closures of the images of two closed subsets `A`
and `B` of `ω₁^ℕ`, then `A` and `B` meet.

We choose points `x 0, x 1, …` alternately in `A` and `B`, and countable ordinals
`δ 0 < δ 1 < ⋯`, so that `x n` is close to `p` in the coordinates `i < n` where `p i` is a
countable ordinal, and lies strictly between `δ n` and `δ (n + 1)` in the coordinates `i < n`
where `p i = ⊤`. Both subsequences then converge to the point that agrees with `p` where `p` is
countable and equals the supremum of the `δ n` elsewhere. -/
theorem exists_mem_inter_of_mem_closure {A B : Set (ℕ → OmegaOne)} (hA : IsClosed A)
    (hB : IsClosed B) {p : ℕ → WithTop OmegaOne}
    (hpA : p ∈ closure ((fun x i ↦ (x i : WithTop OmegaOne)) '' A))
    (hpB : p ∈ closure ((fun x i ↦ (x i : WithTop OmegaOne)) '' B)) : (A ∩ B).Nonempty := by
  classical
  choose V hV using fun c : OmegaOne ↦ (𝓝 c).exists_antitone_basis
  -- The neighbourhood of `p` used at stage `n`, above `δ`.
  let N : ℕ → OmegaOne → Set (ℕ → WithTop OmegaOne) := fun n δ ↦
    (Iio n).pi fun i ↦
      if h : p i = ⊤ then Ioi (δ : WithTop OmegaOne) else (↑) '' V ((p i).untop h) n
  have hN : ∀ n δ, N n δ ∈ 𝓝 p := fun n δ ↦ set_pi_mem_nhds (finite_Iio n) fun i _ ↦ by
    split_ifs with h
    · rw [h]
      exact Ioi_mem_nhds (WithTop.coe_lt_top δ)
    · have := image_mem_map (m := ((↑) : OmegaOne → WithTop OmegaOne))
        ((hV ((p i).untop h)).mem n)
      rwa [← WithTop.nhds_coe, WithTop.coe_untop] at this
  have hpt : ∀ n δ, ∃ x ∈ (if Even n then A else B),
      (fun i ↦ (x i : WithTop OmegaOne)) ∈ N n δ := by
    intro n δ
    split_ifs
    · obtain ⟨_, hN', x, hx, rfl⟩ := mem_closure_iff_nhds.1 hpA _ (hN n δ)
      exact ⟨x, hx, hN'⟩
    · obtain ⟨_, hN', x, hx, rfl⟩ := mem_closure_iff_nhds.1 hpB _ (hN n δ)
      exact ⟨x, hx, hN'⟩
  choose pt hptC hptN using hpt
  choose bnd hbnd₁ hbnd₂ using OmegaOne.exists_gt_and_forall_gt
  let δ : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun n d ↦ bnd d (pt n d)) n
  have hδ_succ : ∀ n, δ (n + 1) = bnd (δ n) (pt n (δ n)) := fun n ↦ rfl
  let x : ℕ → ℕ → OmegaOne := fun n ↦ pt n (δ n)
  have hδ : StrictMono δ := strictMono_nat_of_lt_succ fun n ↦ hδ_succ n ▸ hbnd₁ _ _
  have hlim : Tendsto δ atTop (𝓝 (⨆ n, δ n)) :=
    tendsto_atTop_ciSup hδ.monotone (OmegaOne.bddAbove_of_countable (countable_range δ))
  let q : ℕ → OmegaOne := fun i ↦ if h : p i = ⊤ then ⨆ n, δ n else (p i).untop h
  have hx : Tendsto x atTop (𝓝 q) := by
    rw [tendsto_pi_nhds]
    intro i
    by_cases h : p i = ⊤
    · have hq : q i = ⨆ n, δ n := dite_eq_left h
      rw [hq]
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlim
        (hlim.comp (tendsto_add_atTop_nat 1)) ?_ (.of_forall fun n ↦ (hbnd₂ _ _ i).le)
      filter_upwards [eventually_gt_atTop i] with n hn
      have := hptN n (δ n) i hn
      dsimp only at this
      rw [dite_eq_left h] at this
      exact (WithTop.coe_lt_coe.1 this).le
    · have hq : q i = (p i).untop h := dite_eq_right h
      rw [hq, (hV _).tendsto_right_iff]
      intro k _
      filter_upwards [eventually_gt_atTop i, eventually_ge_atTop k] with n hn hkn
      have := hptN n (δ n) i hn
      dsimp only at this
      rw [dite_eq_right h] at this
      obtain ⟨y, hy, hyx⟩ := this
      obtain rfl := WithTop.coe_injective hyx
      exact (hV _).antitone hkn hy
  refine ⟨q, hA.mem_of_tendsto (b := atTop) (hx.comp (f := fun k ↦ 2 * k) ?_)
    (.of_forall fun k ↦ ?_), hB.mem_of_tendsto (b := atTop) (hx.comp (f := fun k ↦ 2 * k + 1) ?_)
    (.of_forall fun k ↦ ?_)⟩
  · exact StrictMono.tendsto_atTop fun a b h ↦ by omega
  · simpa [even_two_mul] using hptC (2 * k) (δ (2 * k))
  · exact StrictMono.tendsto_atTop fun a b h ↦ by omega
  · simpa [Nat.not_even_two_mul_add_one] using hptC (2 * k + 1) (δ (2 * k + 1))

/-- The countable power `ω₁^ℕ` of the first uncountable ordinal is normal. It sits in the
compact Hausdorff, hence normal, space `(ω₁ + 1)^ℕ`, and disjoint closed subsets of `ω₁^ℕ` have
disjoint closures there (`exists_mem_inter_of_mem_closure`). -/
instance instNormalSpace : NormalSpace (ℕ → OmegaOne) :=
  Continuous.normalSpace_of_disjoint_closure_image (f := fun x i ↦ (x i : WithTop OmegaOne))
    (continuous_pi fun i ↦ WithTop.continuous_coe.comp (continuous_apply i))
    fun _ _ hs ht hst ↦ Set.disjoint_left.2 fun _ hps hpt ↦
      (exists_mem_inter_of_mem_closure hs ht hps hpt).ne_empty hst.inter_eq

/-- The countable power `ω₁^ℕ` is not completely normal.

Its first two coordinates contain a copy of `ω₁ × (w + 1)`, where `w` is a limit of a sequence
`u n < w` (for instance `w = ω`). The set `s` of points whose first coordinate is isolated and
whose second is `w`, and the set `t` of points whose first coordinate is not isolated and whose
second is not `w`, are separated. If open sets `U ⊇ s` and `V ⊇ t` were disjoint, then for each
`n` the closure of the set `W n` of `β` with `(β, u m) ∈ U` for all `m ≥ n` would consist of
isolated points, so would be bounded; but every isolated `β` lies in some `W n`, and a successor
above all these bounds does not. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace (ℕ → OmegaOne) := by
  intro hcn
  obtain ⟨u, w, -, hu, huw⟩ := OmegaOne.exists_tendsto_of_not_bddAbove isClosed_univ
    (not_bddAbove_univ (α := OmegaOne))
  let P : OmegaOne → OmegaOne → ℕ → OmegaOne := fun β γ i ↦ if i = 1 then γ else β
  have hP₀ : ∀ β γ, P β γ 0 = β := fun _ _ ↦ ite_eq_right zero_ne_one
  have hP₁ : ∀ β γ, P β γ 1 = γ := fun _ _ ↦ ite_eq_left rfl
  have hPc₁ : ∀ γ, Continuous fun β ↦ P β γ := fun γ ↦ continuous_pi fun i ↦ by
    by_cases h : i = 1
    · simp only [P, h, ite_true]
      exact continuous_const
    · simp only [P, h, ite_false]
      exact continuous_id
  have hPc₂ : ∀ β, Continuous (P β) := fun β ↦ continuous_pi fun i ↦ by
    by_cases h : i = 1
    · simp only [P, h, ite_true]
      exact continuous_id
    · simp only [P, h, ite_false]
      exact continuous_const
  let s := {x : ℕ → OmegaOne | IsOpen {x 0} ∧ x 1 = w}
  let t := {x : ℕ → OmegaOne | ¬IsOpen {x 0} ∧ x 1 ≠ w}
  have hst : Disjoint (closure s) t := by
    have : closure s ⊆ {x | x 1 = w} :=
      closure_minimal (fun x hx ↦ hx.2) (isClosed_eq (continuous_apply 1) continuous_const)
    exact disjoint_left.2 fun x hx hxt ↦ hxt.2 (this hx)
  have hts : Disjoint s (closure t) := by
    refine disjoint_left.2 fun x hx hxt ↦ ?_
    have ho : IsOpen ((fun y : ℕ → OmegaOne ↦ y 0) ⁻¹' {x 0}) :=
      hx.1.preimage (continuous_apply 0)
    obtain ⟨y, hy, hyt⟩ := mem_closure_iff_nhds.1 hxt _ (ho.mem_nhds rfl)
    exact hyt.1 (by rw [show y 0 = x 0 from hy]; exact hx.1)
  obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (hcn.completely_normal hst hts)
  let W : ℕ → Set OmegaOne := fun n ↦ {β | ∀ m ≥ n, P β (u m) ∈ U}
  have hW : ∀ β : OmegaOne, IsOpen {β} → ∃ n, β ∈ W n := fun β hβ ↦
    eventually_atTop.1 <| ((hPc₂ β).tendsto w).comp hu |>.eventually <|
      hU.mem_nhds (hsU ⟨by rwa [hP₀], hP₁ β w⟩)
  have hWiso : ∀ n, ∀ x ∈ closure (W n), IsOpen {x} := by
    intro n x hx
    by_contra hxo
    have hxV : P x (u n) ∈ V := htV ⟨by rwa [hP₀], by rw [hP₁]; exact (huw n).ne⟩
    obtain ⟨β, hβV, hβW⟩ := mem_closure_iff_nhds.1 hx _
      ((hV.preimage (hPc₁ (u n))).mem_nhds hxV)
    exact disjoint_left.1 hUV (hβW n le_rfl) hβV
  choose b hb using fun n ↦ OmegaOne.bddAbove_of_isClosed isClosed_closure (hWiso n)
  obtain ⟨b', hb'⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  obtain ⟨n, hn⟩ := hW _ (isOpen_singleton_succ b')
  exact (Order.lt_succ b').not_ge
    (((hb n) (subset_closure hn)).trans (hb' (mem_range_self n)))

end TopologyByExample.OmegaOnePower

end

end _Consolidated_017

-- Source: TopologyByExample.Spaces.OmegaOneTimesSuccessor
section _Consolidated_018

/-!
# The product `ω₁ × [0, ω₁]`

The product of the space `ω₁` of countable ordinals with the closed ordinal space `[0, ω₁]`,
taken here as `OmegaOne × OnePoint OmegaOne`. Since `[0, ω₁]` is homeomorphic to `ω₁` with a
greatest element added (`TopologyByExample.OmegaOnePlusOne.homeomorphWithTop`), this is the
space `ω₁ × (ω₁ + 1)` of `TopologyByExample.OmegaOne.not_normalSpace_prod_withTop`, and so it is
not normal, although `ω₁` is normal and `[0, ω₁]` is compact Hausdorff.

## Main statements

* `TopologyByExample.OmegaOneTimesSuccessor.homeomorphWithTop`:
  `OmegaOne × OnePoint OmegaOne ≃ₜ OmegaOne × WithTop OmegaOne`.
* `TopologyByExample.OmegaOneTimesSuccessor.not_normalSpace`: `ω₁ × [0, ω₁]` is not normal.

## Tags

first uncountable ordinal, normal space, product, plank

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace OmegaOneTimesSuccessor

/-- `ω₁ × [0, ω₁]` is `ω₁ × (ω₁ + 1)`: the product of the identity of `ω₁` with the homeomorphism
from the one-point compactification of `ω₁` to `ω₁` with a greatest element added. -/
noncomputable def homeomorphWithTop : OmegaOne × OnePoint OmegaOne ≃ₜ OmegaOne × WithTop OmegaOne :=
  (Homeomorph.refl OmegaOne).prodCongr OmegaOnePlusOne.homeomorphWithTop

/-- **`ω₁ × [0, ω₁]` is not normal**: the diagonal and the top edge `ω₁ × {ω₁}` are disjoint
closed sets that cannot be separated. -/
theorem not_normalSpace : ¬NormalSpace (OmegaOne × OnePoint OmegaOne) := fun h ↦
  OmegaOne.not_normalSpace_prod_withTop
    ((TopologyByExample.Homeomorph.normalSpace_iff homeomorphWithTop).1 h)

end OmegaOneTimesSuccessor

end TopologyByExample

end

end _Consolidated_018

-- Source: TopologyByExample.Spaces.OpcSequentialFan
section _Consolidated_019

/-!
# One-point compactification of the sequential fan

In this file we study `OnePoint SequentialFan`, the one-point compactification of the sequential
fan. A compact subset of the sequential fan meets only finitely many spines, so the neighbourhoods
of the point at infinity are the sets containing all but finitely many whole spines (minus a
compact set), while the vertex keeps its neighbourhoods: all but finitely many points of every
spine. The space is semiregular.

The one-point compactification of the metric fan is the same space: the map exchanging the point
at infinity with the vertex, and matching the spines, is a homeomorphism
(`TopologyByExample.OpcSequentialFan.homeomorphOnePointMetricFan`). In the one-point
compactification of the metric fan the point at infinity has the neighbourhoods of the vertex of
the sequential fan, and conversely.

## Main results

* `TopologyByExample.OpcSequentialFan.semiregularSpace`: the regular open sets form a base.
* `TopologyByExample.OpcSequentialFan.isOpen_iff`,
  `TopologyByExample.OpcSequentialFan.isOpen_onePoint_metricFan_iff`: the open sets of the two
  one-point compactifications.
* `TopologyByExample.OpcSequentialFan.nonempty_homeomorph_onePoint_metricFan`: the one-point
  compactifications of the sequential fan and of the metric fan are homeomorphic.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

namespace OpcSequentialFan

open SequentialFan

/-- An open set `R` lying in a closed set `C` whose interior lies in `R` is regular open. -/
theorem interior_closure_eq_of_subset {α : Type*} [TopologicalSpace α] {R C : Set α}
    (hR : IsOpen R) (hC : IsClosed C) (hRC : R ⊆ C) (hint : interior C ⊆ R) :
    interior (closure R) = R :=
  ((interior_mono (closure_minimal hRC hC)).trans hint).antisymm
    (hR.subset_interior_iff.2 subset_closure)

/-- The complement of the image of an open set of the sequential fan is closed in the one-point
compactification. -/
theorem isClosed_compl_image_coe {T : Set SequentialFan} (hT : IsOpen T) :
    IsClosed ((↑) '' T : Set (OnePoint SequentialFan))ᶜ :=
  (isOpen_image_coe.2 hT).isClosed_compl

/-- A set of points of the sequential fan not containing the vertex is open. -/
theorem isOpen_of_vertex_notMem {T : Set SequentialFan} (hT : vertex ∉ T) : IsOpen T :=
  isOpen_iff.2 fun h ↦ absurd h hT

/-- If an open set of the one-point compactification contains the point at infinity, it contains
every point of the spines from some index on. -/
theorem exists_spines_subset {O : Set (OnePoint SequentialFan)} (hO : IsOpen O)
    (hinf : ∞ ∈ O) :
    ∃ N, ∀ m n, N ≤ m → ((pt m n : SequentialFan) : OnePoint SequentialFan) ∈ O := by
  obtain ⟨N, hN⟩ := exists_spine_bound_of_isCompact ((isOpen_def.1 hO).1 hinf)
  refine ⟨N, fun m n hm ↦ ?_⟩
  by_contra h
  exact (pt_mem_initialSpines.1 (hN h)).not_ge hm

/-- The one-point compactification of the sequential fan is semiregular. -/
theorem semiregularSpace : SemiregularSpace (OnePoint SequentialFan) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) ?_⟩
  intro a u ha hu
  induction a using OnePoint.rec with
  | infty =>
    -- The points outside the vertex and the first `N + 1` spines.
    obtain ⟨N, hN⟩ := exists_spine_bound_of_isCompact ((isOpen_def.1 hu).1 ha)
    set I := initialSpines (N + 1)
    have hKI : ((↑) ⁻¹' u : Set SequentialFan)ᶜ ⊆ I := fun x hx m n h ↦
      Nat.lt_succ_of_lt (hN hx m n h)
    refine ⟨((↑) '' I)ᶜ, ?_, infty_notMem_image_coe, fun z hz ↦ ?_⟩
    · refine interior_closure_eq_of_subset (C := ((↑) '' (I \ {vertex}))ᶜ) ?_
        (isClosed_compl_image_coe (isOpen_of_vertex_notMem (T := I \ {vertex}) fun h ↦ h.2 rfl))
        (compl_subset_compl.2 (image_mono sdiff_subset)) fun z hz ↦ ?_
      · refine isOpen_def.2 ⟨fun _ ↦ ?_, isOpen_of_vertex_notMem ?_⟩
        · rw [← preimage_compl, compl_compl, preimage_image_eq _ coe_injective]
          exact isCompact_initialSpines _
        · exact fun h ↦ h ⟨vertex, vertex_mem_initialSpines _, rfl⟩
      · obtain ⟨O, hOC, hO, hzO⟩ := mem_interior.1 hz
        rintro ⟨x, hxI, rfl⟩
        by_cases hx : x = vertex
        · subst hx
          have := isOpen_iff.1 (isOpen_def.1 hO).2 hzO 0
          obtain ⟨n, hn⟩ := this.infinite_compl.nonempty
          exact hOC (not_not.1 hn) ⟨pt 0 n, ⟨by simp [I], pt_ne_vertex 0 n⟩, rfl⟩
        · exact hOC hzO ⟨x, ⟨hxI, hx⟩, rfl⟩
    · induction z using OnePoint.rec with
      | infty => exact ha
      | coe x =>
        by_contra h
        exact hz ⟨x, hKI h, rfl⟩
  | coe x =>
    rcases eq_vertex_or_exists_pt x with rfl | ⟨m, n, rfl⟩
    · -- Remove the first point of every spine from the trace of `u`.
      set S : Set SequentialFan := {y | (y : OnePoint SequentialFan) ∈ u ∧ ∀ m, y ≠ pt m 0}
      have hS : IsOpen S := by
        refine isOpen_of_vertex_mem fun m ↦ ?_
        refine (((isOpen_iff.1 (isOpen_def.1 hu).2 ha) m).union
          (finite_singleton 0)).subset fun k hk ↦ ?_
        by_cases h0 : k = 0
        · exact Or.inr h0
        · refine Or.inl fun hku ↦ hk ⟨hku, fun m' h ↦ ?_⟩
          exact h0 (pt_inj.1 h).2
      refine ⟨(↑) '' S, ?_, ⟨vertex, ⟨ha, fun m h ↦ pt_ne_vertex m 0 h.symm⟩, rfl⟩, ?_⟩
      · refine interior_closure_eq_of_subset (C := ((↑) '' Sᶜ)ᶜ) (isOpen_image_coe.2 hS)
          (isClosed_compl_image_coe (isOpen_of_vertex_notMem (T := Sᶜ) fun h ↦ h ⟨ha, ?_⟩)) ?_ ?_
        · exact fun m h ↦ pt_ne_vertex m 0 h.symm
        · rintro _ ⟨y, hy, rfl⟩ ⟨y', hy', hyy'⟩
          exact hy' (coe_injective hyy' ▸ hy)
        · intro z hz
          obtain ⟨O, hOC, hO, hzO⟩ := mem_interior.1 hz
          induction z using OnePoint.rec with
          | infty =>
            obtain ⟨N, hN⟩ := exists_spines_subset hO hzO
            exact absurd (hOC (hN N 0 le_rfl)) fun h ↦ h ⟨pt N 0, fun h' ↦ h'.2 N rfl, rfl⟩
          | coe y =>
            by_contra hy
            exact hOC hzO ⟨y, fun h ↦ hy ⟨y, h, rfl⟩, rfl⟩
      · rintro _ ⟨y, hy, rfl⟩
        exact hy.1
    · refine ⟨{((pt m n : SequentialFan) : OnePoint SequentialFan)}, ?_, rfl,
        singleton_subset_iff.2 ha⟩
      have : IsClopen {((pt m n : SequentialFan) : OnePoint SequentialFan)} := by
        refine ⟨isClosed_singleton, ?_⟩
        rw [← image_singleton]
        exact isOpen_image_coe.2 (isOpen_singleton_pt m n)
      exact isRegularOpen_iff.1 (IsClopen.isRegularOpen this)

/-! ### The one-point compactification of the metric fan -/

/-- The open sets of the one-point compactification of the sequential fan: a set is open if and
only if it contains every point of the spines from some index on when it contains the point at
infinity, and all but finitely many points of every spine when it contains the vertex. -/
theorem isOpen_iff {W : Set (OnePoint SequentialFan)} :
    IsOpen W ↔
      (∞ ∈ W → ∃ N, ∀ m n, N ≤ m → ((pt m n : SequentialFan) : OnePoint SequentialFan) ∈ W) ∧
        (((vertex : SequentialFan) : OnePoint SequentialFan) ∈ W →
          ∀ m, {n | ((pt m n : SequentialFan) : OnePoint SequentialFan) ∉ W}.Finite) := by
  refine ⟨fun hW ↦ ⟨exists_spines_subset hW, fun hv ↦
    SequentialFan.isOpen_iff.1 (isOpen_def.1 hW).2 hv⟩, fun ⟨h1, h2⟩ ↦ ?_⟩
  refine isOpen_def.2 ⟨fun hinf ↦ ?_, SequentialFan.isOpen_iff.2 h2⟩
  obtain ⟨N, hN⟩ := h1 hinf
  have hCI : ((↑) ⁻¹' W : Set SequentialFan)ᶜ ⊆ initialSpines N := by
    intro x hx m n hxm
    subst hxm
    by_contra h
    exact hx (hN m n (not_lt.1 h))
  by_cases hv : vertex ∈ ((↑) ⁻¹' W : Set SequentialFan)ᶜ
  · exact (isCompact_initialSpines N).of_isClosed_subset (isClosed_of_vertex_mem hv) hCI
  · refine Finite.isCompact (((Finset.range N).finite_toSet.biUnion fun m _ ↦
      (h2 (not_not.1 hv) m).image (pt m)).subset fun x hx ↦ ?_)
    obtain ⟨m, n, rfl⟩ := exists_pt_of_ne fun h ↦ hv (h ▸ hx)
    exact mem_iUnion₂.2 ⟨m, Finset.mem_range.2 (pt_mem_initialSpines.1 (hCI hx)), n, hx, rfl⟩

/-- The open sets of the one-point compactification of the metric fan: a set is open if and only
if it contains all but finitely many points of every spine when it contains the point at infinity,
and every point of the spines from some index on when it contains the vertex. -/
theorem isOpen_onePoint_metricFan_iff {W : Set (OnePoint MetricFan)} :
    IsOpen W ↔
      (∞ ∈ W → ∀ m, {n | ((MetricFan.pt m n : MetricFan) : OnePoint MetricFan) ∉ W}.Finite) ∧
        (((MetricFan.vertex : MetricFan) : OnePoint MetricFan) ∈ W →
          ∃ N, ∀ m n, N ≤ m → ((MetricFan.pt m n : MetricFan) : OnePoint MetricFan) ∈ W) := by
  refine ⟨fun hW ↦ ⟨fun hinf m ↦ MetricFan.finite_spine_of_isCompact ((isOpen_def.1 hW).1 hinf) m,
    fun hv ↦ MetricFan.isOpen_iff.1 (isOpen_def.1 hW).2 hv⟩, fun ⟨h1, h2⟩ ↦ ?_⟩
  have ho : IsOpen ((↑) ⁻¹' W : Set MetricFan) := MetricFan.isOpen_iff.2 h2
  exact isOpen_def.2 ⟨fun hinf ↦ MetricFan.isCompact_of_isClosed ho.isClosed_compl (h1 hinf), ho⟩

/-- The points of the metric fan, indexed by `Option (ℕ × ℕ)`: `none` is the vertex and
`some (m, n)` the `n`-th point of the `m`-th spine. -/
noncomputable def metricFanEquiv : Option (ℕ × ℕ) ≃ MetricFan :=
  Equiv.ofBijective
    (fun o : Option (ℕ × ℕ) ↦ Option.elim o MetricFan.vertex fun p ↦ MetricFan.pt p.1 p.2) <| by
    refine ⟨?_, fun x ↦ ?_⟩
    · rintro (_ | ⟨a, b⟩) (_ | ⟨c, d⟩) h
      · rfl
      · exact absurd h.symm (MetricFan.pt_ne_vertex c d)
      · exact absurd h (MetricFan.pt_ne_vertex a b)
      · obtain ⟨rfl, rfl⟩ := MetricFan.pt_inj.1 h
        rfl
    · rcases MetricFan.eq_vertex_or_exists_pt x with rfl | ⟨m, n, rfl⟩
      · exact ⟨none, rfl⟩
      · exact ⟨Option.some (m, n), rfl⟩

/-- Equality of points of the one-point compactification of the sequential fan is decidable. -/
instance : DecidableEq (OnePoint SequentialFan) :=
  inferInstanceAs (DecidableEq (Option SequentialFan))

/-- The bijection between the one-point compactifications of the metric fan and of the sequential
fan that exchanges the point at infinity with the vertex and matches the points of the spines. -/
noncomputable def onePointEquiv : OnePoint MetricFan ≃ OnePoint SequentialFan :=
  (Equiv.optionCongr (metricFanEquiv.symm.trans (Equiv.refl SequentialFan))).trans
    (Equiv.swap ∞ ((vertex : SequentialFan) : OnePoint SequentialFan))

/-- The point at infinity of the metric fan's compactification goes to the vertex. -/
theorem onePointEquiv_infty :
    onePointEquiv ∞ = ((vertex : SequentialFan) : OnePoint SequentialFan) := by
  change Equiv.swap (∞ : OnePoint SequentialFan) _ ∞ = _
  exact Equiv.swap_apply_left _ _

/-- The vertex of the metric fan goes to the point at infinity. -/
theorem onePointEquiv_vertex :
    onePointEquiv ((MetricFan.vertex : MetricFan) : OnePoint MetricFan) = ∞ := by
  have h : onePointEquiv ((MetricFan.vertex : MetricFan) : OnePoint MetricFan) =
      Equiv.swap (∞ : OnePoint SequentialFan) ((vertex : SequentialFan) : OnePoint SequentialFan)
        (OnePoint.some (metricFanEquiv.symm MetricFan.vertex : SequentialFan)) := rfl
  rw [h, show (metricFanEquiv.symm MetricFan.vertex : SequentialFan) = vertex from
    metricFanEquiv.symm_apply_eq.2 rfl]
  exact Equiv.swap_apply_right _ _

/-- The points of the spines correspond. -/
theorem onePointEquiv_pt (m n : ℕ) :
    onePointEquiv ((MetricFan.pt m n : MetricFan) : OnePoint MetricFan) =
      ((pt m n : SequentialFan) : OnePoint SequentialFan) := by
  have h : onePointEquiv ((MetricFan.pt m n : MetricFan) : OnePoint MetricFan) =
      Equiv.swap (∞ : OnePoint SequentialFan) ((vertex : SequentialFan) : OnePoint SequentialFan)
        (OnePoint.some (metricFanEquiv.symm (MetricFan.pt m n) : SequentialFan)) := rfl
  rw [h, show (metricFanEquiv.symm (MetricFan.pt m n) : SequentialFan) = pt m n from
    metricFanEquiv.symm_apply_eq.2 rfl]
  exact Equiv.swap_apply_of_ne_of_ne (coe_ne_infty _) (coe_injective.ne (pt_ne_vertex m n))

/-- The one-point compactifications of the metric fan and of the sequential fan are homeomorphic,
by the map exchanging the point at infinity with the vertex. -/
noncomputable def homeomorphOnePointMetricFan : OnePoint MetricFan ≃ₜ OnePoint SequentialFan :=
  onePointEquiv.toHomeomorph fun W ↦ by
    have hpre (x : OnePoint MetricFan) : x ∈ onePointEquiv ⁻¹' W ↔ onePointEquiv x ∈ W := Iff.rfl
    rw [isOpen_onePoint_metricFan_iff, isOpen_iff]
    simp only [hpre, onePointEquiv_infty, onePointEquiv_vertex, onePointEquiv_pt]
    exact and_comm

/-- The one-point compactification of the metric fan is homeomorphic to that of the sequential
fan. -/
theorem nonempty_homeomorph_onePoint_metricFan :
    Nonempty (OnePoint MetricFan ≃ₜ OnePoint SequentialFan) :=
  ⟨homeomorphOnePointMetricFan⟩

end OpcSequentialFan

end TopologyByExample

end

end _Consolidated_019

-- Source: TopologyByExample.Spaces.OpenLongRaySigmaBasis
section _Consolidated_020

/-!
# The open long ray has no sigma-locally finite base

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenLongRay

/-- No closed tail of the open long ray has a sigma-locally finite base. -/
theorem not_sigmaLocallyFiniteBase_Ici (a : OpenLongRay) : ¬ SigmaLocallyFiniteBase (Ici a) := by
  intro h
  let : CountablyCompactSpace (Ici a) :=
    isCountablyCompact_iff_countablyCompactSpace.1 (isCountablyCompact_Ici _)
  let : SecondCountableTopology (Ici a) :=
    secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace
  exact not_compactSpace_of_noMaxOrder (X := Ici a) LindelofSpace.compactSpace

end TopologyByExample.OpenLongRay

end

end _Consolidated_020

-- Source: TopologyByExample.Spaces.ReverseNatExtensionOmegaOne
section _Consolidated_021

/-!
# The reverse-natural extension of the first uncountable ordinal

Applying `ReverseNatExtension` to `OmegaOne` yields a ZFC example of a T₀, non-T₁, completely
normal, ultraconnected (hence strongly connected and path connected), scattered space that is not
arc connected, not locally connected, not biconnected, and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The reverse-natural extension of the first uncountable ordinal `ω₁`. -/
abbrev ReverseNatExtensionOmegaOne : Type := ReverseNatExtension OmegaOne

namespace ReverseNatExtensionOmegaOne

/-- `ReverseNatExtensionOmegaOne` is nonempty. -/
theorem nonempty : Nonempty ReverseNatExtensionOmegaOne := inferInstance

/-- `ReverseNatExtensionOmegaOne` is nontrivial. -/
theorem nontrivial : Nontrivial ReverseNatExtensionOmegaOne := inferInstance

/-- `ReverseNatExtensionOmegaOne` is T₀. -/
theorem t0Space : T0Space ReverseNatExtensionOmegaOne := inferInstance

/-- `ReverseNatExtensionOmegaOne` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace ReverseNatExtensionOmegaOne := inferInstance

/-- `ReverseNatExtensionOmegaOne` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace ReverseNatExtensionOmegaOne := inferInstance

/-- `ReverseNatExtensionOmegaOne` is scattered. -/
theorem scatteredSpace : ScatteredSpace ReverseNatExtensionOmegaOne := by
  let _ : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  exact inferInstance

/-- `ReverseNatExtensionOmegaOne` is not arc connected. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace
    ReverseNatExtensionOmegaOne :=
  ReverseNatExtension.not_injectivelyPathConnectedSpace

/-- `ReverseNatExtensionOmegaOne` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ReverseNatExtensionOmegaOne := by
  intro h
  let _ : LocallyConnectedSpace OmegaOne := ReverseNatExtension.locallyConnectedSpace_iff.1 h
  let _ : DiscreteTopology OmegaOne := discreteTopology_of_locallyConnectedSpace
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_isClosed isClosed_univ (fun x _ ↦ isOpen_discrete {x})
  obtain ⟨y, hy⟩ := exists_gt b
  exact (hy.trans_le (hb (Set.mem_univ y))).false

/-- `ReverseNatExtensionOmegaOne` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace ReverseNatExtensionOmegaOne :=
  ReverseNatExtension.not_biconnectedSpace

/-- `ReverseNatExtensionOmegaOne` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace ReverseNatExtensionOmegaOne :=
  ReverseNatExtension.not_countablyMetacompactSpace

end ReverseNatExtensionOmegaOne

end TopologyByExample

end

end _Consolidated_021
