/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SizeTwoGapResolutions

/-!
# Topologies of upper sets on well-orders

A topology on a well-founded linear order all of whose open sets are upper sets is
Noetherian, and if it distinguishes the order (`x ≤ y` exactly when every open set
containing `x` contains `y`) it is rigid. The Alexandrov topology of upper sets on a
well-order has these properties, is a P-space, and has weight at least the cardinality
of the order.

The file also defines `TopologyByExample.ContinuumWellOrder`, a copy of `ℝ` carrying a
well-order, used as an index set of cardinality `𝔠`.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

section General

variable {I : Type*} [LinearOrder I] [WellFoundedLT I] [TopologicalSpace I]

/-- A topology on a well-founded linear order whose open sets are all upper sets is
Noetherian: a nonempty subspace is covered by any open cover through a single member
containing its least element. -/
theorem noetherianSpace_of_isOpen_isUpperSet
    (upper : ∀ U : Set I, IsOpen U → IsUpperSet U) : NoetherianSpace I := by
  rw [noetherianSpace_iff_isCompact]
  intro S
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.2 fun V hV hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (wellFounded_lt.min_mem S hn))
  classical
  refine ⟨{i}, fun x hx ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  exact upper _ (hV i) (le_of_not_gt (wellFounded_lt.not_lt_min S hx)) hi

/-- A topology on a well-founded linear order for which `x ≤ y` exactly when every open set
containing `x` contains `y` is rigid: a homeomorphism preserves the order and a
order-automorphism of a well-order is the identity. -/
theorem rigidSpace_of_le_iff_forall_isOpen
    (le : ∀ x y : I, x ≤ y ↔ ∀ U : Set I, IsOpen U → x ∈ U → y ∈ U) : RigidSpace I := by
  have mono (f : I ≃ₜ I) {x y} (h : x ≤ y) : f x ≤ f y :=
    (le _ _).mpr fun U ho hx ↦ (le _ _).mp h _ (ho.preimage f.continuous) hx
  have inc (f : I ≃ₜ I) (x : I) : x ≤ f x := by
    induction x using WellFoundedLT.induction with
    | ind x ih =>
      by_contra! h
      have := mono f.symm (ih (f x) h)
      simp only [Homeomorph.symm_apply_apply] at this
      exact h.not_ge this
  refine ⟨fun f ↦ Homeomorph.ext fun x ↦ le_antisymm ?_ (inc f x)⟩
  simpa using inc f.symm (f x)

end General

section Alexandrov

open Topology.IsUpperSet

variable (A : Type*) [LinearOrder A] [WellFoundedLT A]

/-- The linear order on `Topology.WithUpperSet A` transferred from `A`, used in the proofs
below. It is local because `Topology.WithUpperSet A` is only a type synonym for the
topologised order, which Mathlib equips with a preorder rather than a linear order. -/
local instance instLinearOrderWithUpperSet : LinearOrder (Topology.WithUpperSet A) :=
  inferInstanceAs (LinearOrder A)

/-- The Alexandrov topology of upper sets on a well-order is Noetherian. -/
instance noetherianSpace_withUpperSet : NoetherianSpace (Topology.WithUpperSet A) := by
  have : WellFoundedLT (Topology.WithUpperSet A) := inferInstanceAs (WellFoundedLT A)
  exact noetherianSpace_of_isOpen_isUpperSet fun _ ho ↦ isOpen_iff_isUpperSet.mp ho

/-- The Alexandrov topology of upper sets on a well-order is rigid. -/
instance rigidSpace_withUpperSet : RigidSpace (Topology.WithUpperSet A) := by
  have : WellFoundedLT (Topology.WithUpperSet A) := inferInstanceAs (WellFoundedLT A)
  apply rigidSpace_of_le_iff_forall_isOpen
  intro x y
  exact ⟨fun h _ ho ↦ isOpen_iff_isUpperSet.mp ho h, fun h ↦
    h _ (isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)) self_mem_Ici⟩

/-- The Alexandrov topology of upper sets on a well-order is hereditarily Lindelöf. -/
instance hereditarilyLindelofSpace_withUpperSet :
    HereditarilyLindelofSpace (Topology.WithUpperSet A) :=
  SizeTwoGapResolutions.hereditarilyLindelofSpace_of_noetherian

/-- The Alexandrov topology of upper sets on any order is a P-space: a countable intersection
of upper sets is an upper set. -/
instance pSpace_withUpperSet : PSpace (Topology.WithUpperSet A) where
  isOpen_of_isGδ := by
    intro S hs
    obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
    exact isOpen_iff_isUpperSet.mpr (isUpperSet_iInter fun n ↦ isOpen_iff_isUpperSet.mp (ho n))

omit [WellFoundedLT A] in
/-- Every base of the upper-set topology on a linear order contains each principal upper set
`Set.Ici x`, so it has at least as many members as the order has elements. -/
theorem card_le_of_isTopologicalBasis_withUpperSet {B : Set (Set (Topology.WithUpperSet A))}
    (hb : IsTopologicalBasis B) : #A ≤ #B := by
  have mem (x : Topology.WithUpperSet A) : Ici x ∈ B := by
    obtain ⟨U, hU, hx, hu⟩ := hb.exists_subset_of_mem_open (self_mem_Ici (a := x))
      (isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x))
    rwa [show Ici x = U from Subset.antisymm
      (fun _ hy ↦ isOpen_iff_isUpperSet.mp (hb.isOpen hU) hy hx) hu]
  exact mk_le_of_injective (f := fun x : Topology.WithUpperSet A ↦ (⟨Ici x, mem x⟩ : B))
    fun _ _ he ↦ Ici_injective (congrArg Subtype.val he)

omit [WellFoundedLT A] in
/-- If a well-order has cardinality above `𝔠`, the upper-set topology on it has weight above
`𝔠`. -/
theorem not_weightAtMostContinuum_withUpperSet (h : 𝔠 < #A) :
    ¬WeightAtMostContinuum (Topology.WithUpperSet A) := by
  intro hw
  obtain ⟨B, hb, hc⟩ := hw.out
  exact ((h.trans_le (card_le_of_isTopologicalBasis_withUpperSet A hb)).trans_le hc).false

end Alexandrov

/-! ### A well-order of cardinality `𝔠` -/

/-- A copy of `ℝ` carrying a well-order, used as an index set of cardinality `𝔠`. -/
structure ContinuumWellOrder : Type where
  /-- The underlying real number. -/
  val : ℝ

namespace ContinuumWellOrder

open scoped Classical in
noncomputable instance instLinearOrder : LinearOrder ContinuumWellOrder :=
  linearOrderOfSTO WellOrderingRel

/-- The order on `ContinuumWellOrder` is a well-order. -/
instance instWellFoundedLT : WellFoundedLT ContinuumWellOrder :=
  ⟨(IsWellOrder.wf (α := ContinuumWellOrder) (r := WellOrderingRel)).apply⟩

/-- The bijection between `ContinuumWellOrder` and `ℝ`. -/
def equivReal : ContinuumWellOrder ≃ ℝ := ⟨val, mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

/-- The cardinality of `ContinuumWellOrder` is `𝔠`. -/
theorem card_eq : #ContinuumWellOrder = 𝔠 := (mk_congr equivReal).trans mk_real

/-- `ContinuumWellOrder` is uncountable. -/
instance instUncountable : Uncountable ContinuumWellOrder := by
  rw [uncountable_iff_not_countable, ← mk_le_aleph0_iff, card_eq]
  exact aleph0_lt_continuum.not_ge

end ContinuumWellOrder

end TopologyByExample
