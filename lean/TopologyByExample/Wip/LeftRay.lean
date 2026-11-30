/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Separation

/-!
# The left ray topology on `ω₁`

The *left ray topology* on the first uncountable ordinal `ω₁` has as open sets the initial
segments `[0, a)` for `a ≤ ω₁`: the empty set (`a = 0`), the whole space (`a = ω₁`) and the
segments `Set.Iio a` for countable ordinals `a`. These are exactly the lower sets of `ω₁`, so the
topology is Mathlib's lower set topology `Topology.lowerSet`, and we build the space on Mathlib's
type synonym `WithLowerSet OmegaOne`.

## Choice of type

`WithLowerSet α` carries only the preorder of `α`. We wrap `WithLowerSet OmegaOne` in a `def`,
`TopologyByExample.LeftRay`, and register on it the linear order, least element and
well-foundedness of `OmegaOne` together with the topology of `WithLowerSet OmegaOne`; the
`Topology.IsLowerSet` instance then holds by definition, and every general result about lower set
topologies applies. `TopologyByExample.LeftRay.homeomorphWithLowerSet` is the identity
homeomorphism with Mathlib's type.

## General results

For a preorder `α` with the lower set topology (`Topology.IsLowerSet α`):

* `Topology.IsLowerSet.tendsto_nhds_iff`: `f` tends to `a` iff eventually `f ≤ a`;
* `Topology.IsLowerSet.lindelofSpace_iff`, `Topology.IsLowerSet.compactSpace_iff`: the space is
  Lindelöf (compact) iff it has a countable (finite) cofinal subset;
* `Topology.IsLowerSet.seqCompactSpace_of_bddAbove`: if every sequence is bounded above, the space
  is sequentially compact;
* `Topology.IsLowerSet.not_t1Space_of_lt`: if `a < b` for some `a` and `b`, it is not T₁;
* `Topology.IsLowerSet.inter_nonempty_of_isClosed`, `Topology.IsLowerSet.normalSpace`: in an
  upward directed preorder any two nonempty closed sets meet, so the space is normal;
* `Topology.IsLowerSet.irreducibleSpace`: a nonempty downward directed preorder is irreducible
  (every two nonempty open sets meet);
* `Topology.IsLowerSet.dense_of_isOpen`, `Topology.IsLowerSet.separableSpace`: with a least
  element, every nonempty open set is dense, and the space is separable;
* `Topology.IsLowerSet.t0Space`: for a partial order the space is T₀;
* `Topology.IsLowerSet.completelyNormalSpace`: for a linear order the space is completely normal
  (of two nonempty sets, one meets the closure of the other).

(Mathlib supplies first countability and local compactness, through `AlexandrovDiscrete`, the
closure of a point `closure {a} = Set.Ici a` and the specialization order `a ⤳ b ↔ a ≤ b`.)

## The values of the left ray on `ω₁`

Asserted (each from the general results and two facts about `ω₁`: countable sets are bounded
above, and there is no largest element):

* `TopologyByExample.LeftRay.instT0Space`, `TopologyByExample.LeftRay.not_t1Space`;
* `TopologyByExample.LeftRay.instCompletelyNormalSpace`;
* `TopologyByExample.LeftRay.instFirstCountableTopology`,
  `TopologyByExample.LeftRay.instSeparableSpace`, `TopologyByExample.LeftRay.not_lindelofSpace`;
* `TopologyByExample.LeftRay.instSeqCompactSpace`,
  `TopologyByExample.LeftRay.instWeaklyLocallyCompactSpace`.

Consequences recorded for convenience (the general theorems derive them):
`TopologyByExample.LeftRay.instNormalSpace`, `instCountablyCompactSpace`, `not_compactSpace`,
`not_t2Space`, `not_regularSpace`, `not_perfectlyNormalSpace`.

Further facts: `TopologyByExample.LeftRay.isOpen_iff` (the open sets are the whole space and the
segments `Set.Iio a`), `closure_singleton`, `specializes_iff`, `instIrreducibleSpace`,
`dense_of_isOpen`, `bddAbove_of_countable`, `tendsto_nhds_iff`.

## References

The space is π-Base's S000217, "Left ray topology on ω₁" (CC BY 4.0).

## Tags

left ray topology, lower set topology, Alexandrov topology, first uncountable ordinal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace Topology.IsLowerSet

variable {α : Type*} [TopologicalSpace α]

section Preorder

variable [Preorder α] [Topology.IsLowerSet α]

/-- In the lower set topology, `f` tends to `a` if and only if eventually `f ≤ a`: the smallest
neighbourhood of `a` is `Set.Iic a`. -/
theorem tendsto_nhds_iff {β : Type*} {l : Filter β} {f : β → α} {a : α} :
    Tendsto f l (𝓝 a) ↔ ∀ᶠ b in l, f b ≤ a := by
  rw [nhds_eq_principal_Iic, tendsto_principal]
  rfl

/-- In the lower set topology the space is Lindelöf if and only if it has a countable cofinal
subset. -/
theorem lindelofSpace_iff :
    LindelofSpace α ↔ ∃ s : Set α, s.Countable ∧ ∀ b, ∃ a ∈ s, b ≤ a := by
  constructor
  · intro h
    obtain ⟨s, hs, hcov⟩ := h.isLindelof_univ.elim_countable_subcover (fun a : α ↦ Iic a)
      (fun _ ↦ isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic _))
      (fun b _ ↦ mem_iUnion.2 ⟨b, le_rfl⟩)
    refine ⟨s, hs, fun b ↦ ?_⟩
    obtain ⟨a, ha, hba⟩ := mem_iUnion₂.1 (hcov (mem_univ b))
    exact ⟨a, ha, hba⟩
  · rintro ⟨s, hs, hcof⟩
    refine ⟨isLindelof_of_countable_subcover fun U hUo hU ↦ ?_⟩
    choose i hi using fun a : α ↦ mem_iUnion.1 (hU (mem_univ a))
    refine ⟨i '' s, hs.image i, fun b _ ↦ ?_⟩
    obtain ⟨a, ha, hba⟩ := hcof b
    exact mem_iUnion₂.2 ⟨i a, mem_image_of_mem i ha, isOpen_iff_isLowerSet.1 (hUo _) hba (hi a)⟩

/-- In the lower set topology the space is compact if and only if it has a finite cofinal
subset. -/
theorem compactSpace_iff :
    CompactSpace α ↔ ∃ s : Set α, s.Finite ∧ ∀ b, ∃ a ∈ s, b ≤ a := by
  constructor
  · intro h
    obtain ⟨s, hcov⟩ := h.isCompact_univ.elim_finite_subcover (fun a : α ↦ Iic a)
      (fun _ ↦ isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic _))
      (fun b _ ↦ mem_iUnion.2 ⟨b, le_rfl⟩)
    refine ⟨s, s.finite_toSet, fun b ↦ ?_⟩
    obtain ⟨a, ha, hba⟩ := mem_iUnion₂.1 (hcov (mem_univ b))
    exact ⟨a, ha, hba⟩
  · rintro ⟨s, hs, hcof⟩
    refine ⟨isCompact_of_finite_subcover fun U hUo hU ↦ ?_⟩
    choose i hi using fun a : α ↦ mem_iUnion.1 (hU (mem_univ a))
    refine ⟨(hs.image i).toFinset, fun b _ ↦ ?_⟩
    obtain ⟨a, ha, hba⟩ := hcof b
    exact mem_iUnion₂.2 ⟨i a, (hs.image i).mem_toFinset.2 (mem_image_of_mem i ha),
      isOpen_iff_isLowerSet.1 (hUo _) hba (hi a)⟩

/-- In the lower set topology, if every sequence is bounded above then the space is sequentially
compact: a sequence converges to every upper bound of its terms. -/
theorem seqCompactSpace_of_bddAbove (h : ∀ x : ℕ → α, BddAbove (range x)) :
    SeqCompactSpace α :=
  ⟨fun x _ ↦
    let ⟨a, ha⟩ := h x
    ⟨a, mem_univ a, id, strictMono_id,
      tendsto_nhds_iff.2 (Eventually.of_forall fun n ↦ ha (mem_range_self n))⟩⟩

/-- In the lower set topology a point specializes to every larger point, so if `a < b` for some
`a` and `b` the space is not T₁. -/
theorem not_t1Space_of_lt {a b : α} (h : a < b) : ¬T1Space α := fun _ ↦
  h.ne (specializes_iff_le.2 h.le).eq

/-- In the lower set topology on an upward directed preorder, any two nonempty closed sets meet:
closed sets are upper sets. -/
theorem inter_nonempty_of_isClosed [IsDirected α (· ≤ ·)] {s t : Set α} (hs : IsClosed s)
    (ht : IsClosed t) (hs' : s.Nonempty) (ht' : t.Nonempty) : (s ∩ t).Nonempty := by
  obtain ⟨a, ha⟩ := hs'
  obtain ⟨b, hb⟩ := ht'
  obtain ⟨c, hac, hbc⟩ := directed_of (· ≤ ·) a b
  exact ⟨c, isClosed_iff_isUpper.1 hs hac ha, isClosed_iff_isUpper.1 ht hbc hb⟩

/-- The lower set topology on an upward directed preorder is normal: of two disjoint closed sets,
one is empty. -/
instance (priority := 100) normalSpace [IsDirected α (· ≤ ·)] : NormalSpace α where
  normal s t hs ht hst := by
    rcases s.eq_empty_or_nonempty with rfl | hs'
    · exact SeparatedNhds.empty_left t
    rcases t.eq_empty_or_nonempty with rfl | ht'
    · exact SeparatedNhds.empty_right s
    exact absurd hst (not_disjoint_iff_nonempty_inter.2 (inter_nonempty_of_isClosed hs ht hs' ht'))

/-- The lower set topology on a nonempty downward directed preorder is irreducible: any two
nonempty open sets meet, since open sets are lower sets. -/
instance (priority := 100) irreducibleSpace [IsDirected α (· ≥ ·)] [Nonempty α] :
    IrreducibleSpace α where
  isPreirreducible_univ u v hu hv := by
    rintro ⟨a, -, ha⟩ ⟨b, -, hb⟩
    obtain ⟨c, hac, hbc⟩ := directed_of (· ≥ ·) a b
    exact ⟨c, mem_univ c, isOpen_iff_isLowerSet.1 hu hac ha, isOpen_iff_isLowerSet.1 hv hbc hb⟩
  toNonempty := ‹_›

/-- In the lower set topology on a preorder with a least element, every nonempty open set is
dense: it contains `⊥`, whose closure is the whole space. -/
theorem dense_of_isOpen [OrderBot α] {s : Set α} (hs : IsOpen s) (hne : s.Nonempty) : Dense s :=
  fun b ↦ by
    obtain ⟨a, ha⟩ := hne
    rw [closure_eq_upperClosure]
    exact mem_upperClosure.2 ⟨⊥, isOpen_iff_isLowerSet.1 hs bot_le ha, bot_le⟩

/-- The lower set topology on a preorder with a least element is separable: `{⊥}` is dense. -/
instance (priority := 100) separableSpace [OrderBot α] : SeparableSpace α :=
  ⟨⟨{⊥}, countable_singleton _, fun b ↦ by rw [closure_singleton]; exact bot_le⟩⟩

end Preorder

/-- The lower set topology on a partial order is T₀: the specialization order is the order. -/
instance (priority := 100) t0Space [PartialOrder α] [Topology.IsLowerSet α] : T0Space α :=
  ⟨fun _ _ h ↦ le_antisymm (specializes_iff_le.1 h.specializes)
    (specializes_iff_le.1 h.specializes')⟩

/-- The lower set topology on a linear order is completely normal: of two nonempty sets, one
meets the closure of the other, so two separated sets cannot both be nonempty. -/
instance (priority := 100) completelyNormalSpace [LinearOrder α] [Topology.IsLowerSet α] :
    CompletelyNormalSpace α where
  completely_normal s t hst hst' := by
    rcases s.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · simp
    rcases t.eq_empty_or_nonempty with rfl | ⟨b, hb⟩
    · simp
    rw [closure_eq_upperClosure] at hst hst'
    rcases le_total a b with hab | hba
    · exact absurd hst (not_disjoint_iff.2 ⟨b, mem_upperClosure.2 ⟨a, ha, hab⟩, hb⟩)
    · exact absurd hst' (not_disjoint_iff.2 ⟨a, ha, mem_upperClosure.2 ⟨b, hb, hba⟩⟩)

end Topology.IsLowerSet

namespace TopologyByExample

/-- The left ray topology on `ω₁`: the countable ordinals, whose open sets are the initial
segments `[0, a)` for `a ≤ ω₁`, that is, the lower sets. It is Mathlib's `WithLowerSet OmegaOne`,
with the linear order of `OmegaOne` registered on it. -/
def LeftRay : Type := WithLowerSet OmegaOne

namespace LeftRay

noncomputable instance : LinearOrder LeftRay := inferInstanceAs (LinearOrder OmegaOne)

noncomputable instance : OrderBot LeftRay := inferInstanceAs (OrderBot OmegaOne)

instance : WellFoundedLT LeftRay := inferInstanceAs (WellFoundedLT OmegaOne)

instance : NoMaxOrder LeftRay := inferInstanceAs (NoMaxOrder OmegaOne)

instance : TopologicalSpace LeftRay := inferInstanceAs (TopologicalSpace (WithLowerSet OmegaOne))

instance : Topology.IsLowerSet LeftRay := ⟨rfl⟩

/-- The left ray on `ω₁` has the order of `ω₁`. -/
noncomputable def orderIsoOmegaOne : LeftRay ≃o OmegaOne := OrderIso.refl _

/-- The left ray on `ω₁` is Mathlib's lower set topology on `OmegaOne`, `WithLowerSet OmegaOne`. -/
def homeomorphWithLowerSet : LeftRay ≃ₜ WithLowerSet OmegaOne := Homeomorph.refl _

/-- The open sets of the left ray on `ω₁` are the whole space and the initial segments
`[0, a)` for countable ordinals `a` (the empty set being `[0, 0)`). -/
theorem isOpen_iff {s : Set LeftRay} : IsOpen s ↔ s = univ ∨ ∃ a, s = Iio a := by
  rw [Topology.IsLowerSet.isOpen_iff_isLowerSet]
  constructor
  · intro hs
    by_cases hu : s = univ
    · exact Or.inl hu
    obtain ⟨b, hb⟩ := (ne_univ_iff_exists_notMem s).1 hu
    obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min sᶜ ⟨b, hb⟩
    refine Or.inr ⟨a, ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩⟩
    · exact lt_of_not_ge fun hax ↦ ha (hs hax hx)
    · by_contra hxs
      exact hmin x hxs hx
  · rintro (rfl | ⟨a, rfl⟩)
    · exact isLowerSet_univ
    · exact _root_.IsLowerSet.Iio a

/-- The closure of a point `a` of the left ray on `ω₁` is the final segment `[a, ω₁)`. -/
theorem closure_singleton (a : LeftRay) : closure {a} = Ici a :=
  Topology.IsLowerSet.closure_singleton

/-- The specialization order of the left ray on `ω₁` is its order: `a ⤳ b` iff `a ≤ b`. -/
theorem specializes_iff {a b : LeftRay} : a ⤳ b ↔ a ≤ b :=
  Topology.IsLowerSet.specializes_iff_le

/-- In the left ray on `ω₁`, every countable set is bounded above. -/
theorem bddAbove_of_countable {s : Set LeftRay} (hs : s.Countable) : BddAbove s :=
  OmegaOne.bddAbove_of_countable (s := s) hs

/-- In the left ray on `ω₁`, `f` tends to `a` iff eventually `f ≤ a`. -/
theorem tendsto_nhds_iff {β : Type*} {l : Filter β} {f : β → LeftRay} {a : LeftRay} :
    Tendsto f l (𝓝 a) ↔ ∀ᶠ b in l, f b ≤ a :=
  Topology.IsLowerSet.tendsto_nhds_iff

/-- Every nonempty open set of the left ray on `ω₁` is dense. -/
theorem dense_of_isOpen {s : Set LeftRay} (hs : IsOpen s) (hne : s.Nonempty) : Dense s :=
  Topology.IsLowerSet.dense_of_isOpen hs hne

/-- The left ray on `ω₁` is irreducible: any two nonempty open sets meet. -/
instance instIrreducibleSpace : IrreducibleSpace LeftRay := inferInstance

/-! ### Separation axioms -/

/-- The left ray on `ω₁` is T₀. -/
instance instT0Space : T0Space LeftRay := inferInstance

/-- The left ray on `ω₁` is not T₁: `0` lies in the closure of no other point, but every larger
point lies in the closure of `0`. -/
theorem not_t1Space : ¬T1Space LeftRay :=
  let ⟨_, hb⟩ := exists_gt (⊥ : LeftRay)
  Topology.IsLowerSet.not_t1Space_of_lt hb

/-- The left ray on `ω₁` is completely normal: of two nonempty sets, one meets the closure of the
other. -/
instance instCompletelyNormalSpace : CompletelyNormalSpace LeftRay := inferInstance

/-! ### Countability and compactness -/

/-- The left ray on `ω₁` is first countable: `[0, a]` is the smallest neighbourhood of `a`. -/
instance instFirstCountableTopology : FirstCountableTopology LeftRay := inferInstance

/-- The left ray on `ω₁` is separable: `{0}` is dense. -/
instance instSeparableSpace : SeparableSpace LeftRay := inferInstance

/-- The left ray on `ω₁` is not Lindelöf: a countable set of countable ordinals is bounded, so the
cover by the segments `[0, a]` has no countable subcover. -/
theorem not_lindelofSpace : ¬LindelofSpace LeftRay := by
  rw [Topology.IsLowerSet.lindelofSpace_iff]
  rintro ⟨s, hs, hcof⟩
  obtain ⟨b, hb⟩ := bddAbove_of_countable hs
  obtain ⟨c, hc⟩ := exists_gt b
  obtain ⟨a, ha, hca⟩ := hcof c
  exact (hc.trans_le hca).not_ge (hb ha)

/-- The left ray on `ω₁` is sequentially compact: every sequence converges to any upper bound of
its terms, and it has one since countable sets are bounded. -/
instance instSeqCompactSpace : SeqCompactSpace LeftRay :=
  Topology.IsLowerSet.seqCompactSpace_of_bddAbove fun x ↦ bddAbove_of_countable (countable_range x)

/-- The left ray on `ω₁` is weakly locally compact: `[0, a]` is a compact neighbourhood of `a`. -/
instance instWeaklyLocallyCompactSpace : WeaklyLocallyCompactSpace LeftRay := inferInstance

/-! ### Consequences

The content derives these values from the ones above by general theorems; they are recorded here
for convenience. -/

/-- The left ray on `ω₁` is normal. -/
instance instNormalSpace : NormalSpace LeftRay := inferInstance

/-- The left ray on `ω₁` is countably compact. -/
instance instCountablyCompactSpace : CountablyCompactSpace LeftRay := inferInstance

/-- The left ray on `ω₁` is not compact. -/
theorem not_compactSpace : ¬CompactSpace LeftRay := fun _ ↦ not_lindelofSpace inferInstance

/-- The left ray on `ω₁` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space LeftRay := fun _ ↦ not_t1Space inferInstance

/-- The left ray on `ω₁` is not regular: a regular T₀ space is T₁. -/
theorem not_regularSpace : ¬RegularSpace LeftRay := fun _ ↦
  not_t1Space (t1Space_of_t0Space_of_regularSpace)

/-- The left ray on `ω₁` is not perfectly normal: a perfectly normal T₀ space is T₁. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace LeftRay := fun _ ↦
  not_t1Space (t1Space_of_t0Space_of_perfectlyNormalSpace)

end LeftRay

end TopologyByExample
