/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import TopologyByExample.Theorems.CompactTests.DiagonalDoubled
import Mathlib.Topology.Order.SuccPred

/-!
# Diagonal probes at doubled ordinal endpoints

Adjoin a top point to a well-order without a last point and double it. The least
diagonal probe weight of the result is the cofinality of the well-order.
Indeed a point of the top fibre of the projected probe is approached by a small
set outside the fibre, so the image of that set is cofinal. Conversely, closing
a cofinal set does not increase its infinite cardinality in a well-order and
gives the desired compact subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.CondensedTopology.Weight

open Cardinals Cardinals.Standard

universe u

/-- In a well-ordered space, each point of the closure is determined by the next
point of the set strictly above it, with one extra value if there is none. -/
theorem mk_closure_le_of_wellFoundedLT {Y : Type u} [LinearOrder Y] [WellFoundedLT Y]
    [TopologicalSpace Y] [OrderTopology Y] (S : Set Y) : #(closure S) ≤ #S + 1 := by
  classical
  let := SuccOrder.ofLinearWellFoundedLT Y
  let B (x : closure S) := {s : S | x.val < s.val}
  let f (x : closure S) : WithTop S :=
    if h : (B x).Nonempty then ↑(wellFounded_lt.min (B x) h) else ⊤
  have hf : StrictMono f := by
    intro x y hxy
    obtain ⟨z, ⟨hx, hy⟩, hz⟩ := mem_closure_iff.mp y.property (Ioc x.val y.val)
      SuccOrder.isOpen_Ioc ⟨hxy, le_rfl⟩
    have hb : (⟨z, hz⟩ : S) ∈ B x := hx
    have hx' : (B x).Nonempty := ⟨_, hb⟩
    dsimp only [f]
    rw [dite_eq_left hx']
    split
    · rename_i h
      refine WithTop.coe_lt_coe.mpr ((WellFoundedLT.min_le hb).trans_lt ?_)
      exact hy.trans_lt (show y.val < (wellFounded_lt.min (B y) h).val from
        wellFounded_lt.min_mem (B y) h)
    · exact WithTop.coe_lt_top _
  rw [← mk_option]
  exact mk_le_of_injective hf.injective

variable {X : Type u} [LinearOrder X] [TopologicalSpace X] [OrderTopology X]

/-- A diagonal probe at the doubled endpoint gives a cofinal set of size at most
the weight of its domain. No well-ordering hypothesis is needed for this bound. -/
theorem cof_le_of_hasDiagonalProbeAtMost {κ : Cardinal.{u}}
    (h : HasDiagonalProbeAtMost (WithOrigins (WithTop X) ⊤ Bool) κ) : Order.cof X ≤ κ := by
  obtain ⟨K, _, _, _, hw, f, hn⟩ := (hasDiagonalProbeAtMost_doubled_iff _).mp h
  have hne : ¬ closure ((f ⁻¹' {⊤})ᶜ) ⊆ (f ⁻¹' {⊤})ᶜ :=
    fun hs ↦ hn (isClosed_compl_iff.mp (isClosed_of_closure_subset hs))
  obtain ⟨x, hx, hxt⟩ := not_subset.mp hne
  have he : f x = ⊤ := not_not.mp hxt
  obtain ⟨B, hb, hs, hc⟩ := (tightness_le_iff (aleph0_le_tightness K)).mp le_rfl _ _ hx
  choose g hg using fun y : B ↦ WithTop.ne_top_iff_exists.mp
    (show f y.val ≠ ⊤ from hb y.property)
  refine (Order.cof_le (s := range g) ?_).trans (mk_range_le.trans
    (hs.trans ((tightness_le_character K).trans ((character_le_weight K).trans hw))))
  intro a
  obtain ⟨y, hy, hyB⟩ := mem_closure_iff.mp hc (f ⁻¹' Ioi (a : WithTop X))
    (isOpen_Ioi.preimage f.continuous) (show (a : WithTop X) < f x by
      rw [he]
      exact WithTop.coe_lt_top _)
  refine ⟨_, mem_range_self (⟨y, hyB⟩ : B), WithTop.coe_le_coe.mp ?_⟩
  rw [hg]
  exact (show (a : WithTop X) < f y from hy).le

/-- The closure of a smallest cofinal set gives a probe of weight at most the
cofinality. -/
theorem hasDiagonalProbeAtMost_cof (X : Type u) [LinearOrder X] [TopologicalSpace X]
    [OrderTopology X] [Nonempty X] [NoMaxOrder X] [WellFoundedLT X] :
    HasDiagonalProbeAtMost (WithOrigins (WithTop X) ⊤ Bool) (Order.cof X) := by
  let := WellFoundedLT.toOrderBot X
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot X
  obtain ⟨S, hs, he⟩ := Order.exists_cof_eq (α := X)
  let T := ((↑) : X → WithTop X) '' S
  have hU (U : Set (WithTop X)) (ho : IsOpen U) (hu : ⊤ ∈ U) :
      ∃ x : X, x ∈ S ∧ (x : WithTop X) ∈ U := by
    obtain ⟨b, hb, hbU⟩ := nhds_top_basis.mem_iff.mp (ho.mem_nhds hu)
    obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.mp hb.ne
    obtain ⟨c, hc⟩ := exists_gt a
    obtain ⟨x, hx, hcx⟩ := hs c
    exact ⟨x, hx, hbU (WithTop.coe_lt_coe.mpr (hc.trans_le hcx))⟩
  have hc : IsCompact (closure T) := isClosed_closure.isCompact
  refine (hasDiagonalProbeAtMost_doubled_iff_compact _).mpr ⟨closure T, hc, ?_, ?_⟩
  · have := isCompact_iff_compactSpace.mp hc
    have hω : ℵ₀ ≤ Order.cof X := Order.aleph0_le_cof
    refine (weight_le_networkWeight_of_compact _).trans ((networkWeight_le_card _).trans
      ((card_le_iff hω).mpr ((mk_closure_le_of_wellFoundedLT _).trans ?_)))
    exact (add_le_add_left (mk_image_le.trans_eq he) _).trans_eq (add_one_eq hω)
  · rintro ⟨U, ho, heU⟩
    have ht : (⊤ : WithTop X) ∈ closure T := by
      refine mem_closure_iff.mpr fun V hv hv' ↦ ?_
      obtain ⟨x, hx, hxV⟩ := hU V hv hv'
      exact ⟨_, hxV, mem_image_of_mem _ hx⟩
    obtain ⟨x, hx, hxU⟩ := hU U ho (show (⟨⊤, ht⟩ : closure T) ∈ Subtype.val ⁻¹' U by
      rw [heU]
      rfl)
    have hm : (⟨↑x, subset_closure (mem_image_of_mem _ hx)⟩ : closure T) ∈ Subtype.val ⁻¹' U :=
      hxU
    rw [heU] at hm
    exact WithTop.coe_ne_top hm

/-- In a well-order without a last point, the diagonal threshold after doubling
the new endpoint is the order cofinality. This includes singular initial ordinals. -/
theorem leastDiagonalWeight_doubledTop (X : Type u) [LinearOrder X] [TopologicalSpace X]
    [OrderTopology X] [Nonempty X] [NoMaxOrder X] [WellFoundedLT X] :
    leastDiagonalWeight ⟨_, hasDiagonalProbeAtMost_cof X⟩ = Order.cof X :=
  le_antisymm ((hasDiagonalProbeAtMost_iff _).mp (hasDiagonalProbeAtMost_cof X))
    (cof_le_of_hasDiagonalProbeAtMost (isLeast_leastDiagonalWeight _).1)

/-- The closure of a countably infinite subset of an infinite compact well-order
gives a countable-weight probe. -/
theorem hasProbeAtMost_aleph0_of_wellFoundedLT [WellFoundedLT X] [CompactSpace X]
    [Infinite X] : HasProbeAtMost X ℵ₀ := by
  let f := Infinite.natEmbedding X
  have hc : IsCompact (closure (range f)) := isClosed_closure.isCompact
  have := isCompact_iff_compactSpace.mp hc
  refine hasProbeAtMost_iff_exists_compact.mpr ⟨_, hc,
    (infinite_range_of_injective f.injective).mono subset_closure, ?_⟩
  refine (weight_le_networkWeight_of_compact _).trans ((networkWeight_le_card _).trans
    ((card_le_iff le_rfl).mpr ((mk_closure_le_of_wellFoundedLT _).trans ?_)))
  have h := le_aleph0_iff_set_countable.mpr (countable_range f)
  exact (add_le_add_left h _).trans_eq (add_one_eq le_rfl)

/-- Every infinite regular cardinal occurs as the least diagonal probe weight of
a compact T₁ space with countable least infinite-image weight. -/
theorem exists_leastDiagonalWeight_of_isRegular {κ : Cardinal.{u}} (hκ : κ.IsRegular) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : CompactSpace Y) (_ : T1Space Y)
      (h : HasDiagonalProbe Y), leastWeight h.hasProbe = ℵ₀ ∧ leastDiagonalWeight h = κ := by
  let I := κ.ord.ToType
  have hi : Infinite I := aleph0_le_mk_iff.mp
    (hκ.aleph0_le.trans_eq (mk_ord_toType κ).symm)
  have : Infinite (WithTop I) := Infinite.of_injective _ WithTop.coe_injective
  have : NoMaxOrder I := Cardinal.noMaxOrder hκ.aleph0_le
  let := WellFoundedLT.toOrderBot I
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot I
  let := Preorder.topology I
  have : OrderTopology I := ⟨rfl⟩
  refine ⟨WithOrigins (WithTop I) ⊤ Bool, inferInstance, WithOrigins.compactSpace, inferInstance,
    ⟨_, hasDiagonalProbeAtMost_cof I⟩, ?_, ?_⟩
  · rw [leastWeight_eq_aleph0_iff, ← hasProbeAtMost_aleph0_iff]
    obtain ⟨K, t, hc, ht, hw, f, hf⟩ :=
      hasProbeAtMost_aleph0_of_wellFoundedLT (X := WithTop I)
    refine ⟨K, t, hc, ht, hw, (Charts.sheet ⊤ false).comp f, ?_⟩
    change (range ((WithOrigins.chart false : WithTop I → WithOrigins _ ⊤ Bool) ∘ f)).Infinite
    rw [range_comp]
    exact hf.image (WithOrigins.chart_injective false).injOn
  · rw [leastDiagonalWeight_doubledTop, Ordinal.cof_toType, hκ.cof_ord]

end TopologyByExample.CondensedTopology.Weight
