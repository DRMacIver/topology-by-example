/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LayeredPairingExistence
public import TopologyByExample.Theorems.LayerOrders
public import TopologyByExample.Spaces.StoneCechRemainder
import TopologyByExample.Theorems.TinyBundle033
import TopologyByExample.Spaces.PairedCantorAbsolute

/-!
# Countably compact strongly connected spaces of pairs

Let `X` be the absolute of the Cantor space, the Stone space of the measure algebra, or the
remainder of `ℕ` in its Stone–Čech compactification. Let `P` be a countable partially ordered set
with a least element. We choose a dense subspace of `X` with `𝔠` or `2 ^ 𝔠` points and a layered
pairing of it, and study the space of orbits.

For each choice the space of orbits is countably compact, strongly connected and locally connected.
Its convergent sequences are eventually constant, and its compact subsets are finite. The space `X`
decides about separability and the countable chain condition, and the ordered set decides about
category and semiregularity.

## Main definitions

* `TopologyByExample.LayeredPairs.pairing`: the layered pairing for `X`, `P` and a choice of the
  cardinality.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Cardinal

namespace TopologyByExample

namespace LayeredPairing

open LayerBases

/-! ### The base spaces -/

/-- The grounds of paired compact spaces satisfy the conditions of the recursion. -/
instance (priority := 50) (K : Type) [TopologicalSpace K] [Ground K] : PairGround K where
  nonempty := Ground.nonempty
  mk_eq := PairedCompact.mk_eq K
  weight := Ground.weight
  not_tight := not_countablyTight
  exists_limits _ _ ha hb _ hF := PairedCompact.exists_limits ha hb hF

/-- An infinite closed set of ultrafilters contains a copy of the space of ultrafilters. -/
private theorem remainder_embedding :
    ∃ f : Ultrafilter ℕ → StoneCechRemainder, IsEmbedding f := by
  have h : (range (pure : ℕ → Ultrafilter ℕ))ᶜ.Infinite :=
    infinite_coe_iff.1 (inferInstanceAs (Infinite StoneCechRemainder))
  obtain ⟨f, hf⟩ := StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed h
    StoneCechRemainder.isOpen_range_pure.isClosed_compl
  exact ⟨f, hf.isEmbedding⟩

/-- The remainder of `ℕ` satisfies the conditions of the recursion. -/
instance : PairGround StoneCechRemainder where
  nonempty := inferInstance
  mk_eq := by
    obtain ⟨f, hf⟩ := remainder_embedding
    have h : #(Ultrafilter ℕ) = 2 ^ 𝔠 := by
      rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
    exact le_antisymm ((mk_subtype_le _).trans h.le) (h.ge.trans (mk_le_of_injective hf.injective))
  weight := by
    refine ⟨⟨_, StoneCechRemainder.isTopologicalBasis_basic, mk_range_le.trans ?_⟩⟩
    rw [mk_set, mk_nat, two_power_aleph0]
  not_tight h := by
    obtain ⟨f, hf⟩ := remainder_embedding
    exact CompactHausdorff.containsBetaNat_not_countablyTight (h := ⟨f, hf⟩) h
  exists_limits a b ha hb F hF := by
    have := CompactHausdorff.extremallyDisconnected_fSpace (X := CantorAbsolute)
    obtain ⟨g, hg⟩ := (CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat
      (X := CantorAbsolute) (not_finite_iff_infinite.2 inferInstance)).out
    let j : StoneCechRemainder → CantorAbsolute := fun u ↦ g u.val
    have hj : IsEmbedding j := hg.comp IsEmbedding.subtypeVal
    have hc : IsClosed (range j) := (isCompact_range hj.continuous).isClosed
    obtain ⟨u, hu, z, w, hz, hw, h1, h2⟩ := PairedCompact.exists_limits
      (hj.injective.comp ha) (hj.injective.comp hb) (F := j '' F) (mk_image_le.trans_lt hF)
    obtain ⟨z, rfl⟩ := hc.mem_of_tendsto hz (.of_forall fun n ↦ mem_range_self (a n))
    obtain ⟨w, rfl⟩ := hc.mem_of_tendsto hw (.of_forall fun n ↦ mem_range_self (b n))
    exact ⟨u, hu, z, w, hj.tendsto_nhds_iff.2 hz, hj.tendsto_nhds_iff.2 hw,
      fun h ↦ h1 (mem_image_of_mem _ h), fun h ↦ h2 (mem_image_of_mem _ h)⟩

end LayeredPairing

open LayerBases LayeredPairing

/-- The empty sequence is the least element. -/
instance : OrderBot BinaryTree where
  bot := ⟨[]⟩
  bot_le _ := List.nil_prefix

section

variable (X P : Type) [TopologicalSpace X] [PairGround X] [PartialOrder P] [OrderBot P]
  [Countable P] (b : Bool)

namespace LayeredPairs

/-- A dense subspace of `X`. -/
def Base : Set X := (exists_dense X P ⊥ b).choose

/-- A layered pairing of the dense subspace. -/
def pairing : LayeredPairing (Base X P b) P := (exists_dense X P ⊥ b).choose_spec.choose

/-- The properties of the dense subspace and its layered pairing. -/
theorem spec : Dense (Base X P b) ∧ #(Base X P b) = fanSize b ∧ (pairing X P b).HasFixedLimit ⊥ :=
  (exists_dense X P ⊥ b).choose_spec.choose_spec

/-- The dense subspace has no isolated points. -/
instance : PerfectSpace (Base X P b) := (pairing X P b).perfectSpace

/-- The dense subspace is not empty. -/
instance : Nonempty (Base X P b) :=
  have := PairGround.nonempty (X := X)
  (spec X P b).1.nonempty.to_subtype

variable {X P} {b}

/-- The small dense subspace has cardinality `𝔠`. -/
theorem mk_small : #(Base X P false) = 𝔠 := (spec X P false).2.1

/-- The large dense subspace has cardinality `2 ^ 𝔠`. -/
theorem mk_large : #(Base X P true) = 2 ^ 𝔠 := (spec X P true).2.1

/-- The dense subspace inherits a countable `π`-base. -/
instance [CountablePiWeight X] : CountablePiWeight (Base X P b) :=
  countablePiWeight_of_dense (spec X P b).1

/-- The dense subspace of a nonseparable space is not separable. -/
theorem not_separableSpace (h : ¬SeparableSpace X) : ¬SeparableSpace (Base X P b) :=
  not_separable_of_dense (spec X P b).1 h

/-- The dense subspace inherits the countable chain condition. -/
theorem ccc [h : CountableChain X] : ∀ S : Set (Set (Base X P b)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  ccc_of_dense (spec X P b).1 h.out

/-- The dense subspaces of the remainder of `ℕ` have uncountable families of disjoint open sets. -/
theorem exists_family : ∃ (ι : Type) (_ : Uncountable ι)
    (U : ι → Set (Base StoneCechRemainder P b)), (∀ i, IsOpen (U i) ∧ (U i).Nonempty) ∧
      Pairwise (Function.onFun Disjoint U) := by
  have hc : Uncountable (ℕ → Bool) := by
    rw [← not_countable_iff, ← mk_le_aleph0_iff, not_le]
    simpa using aleph0_lt_continuum
  refine ⟨ℕ → Bool, hc, fun f ↦ Subtype.val ⁻¹' StoneCechRemainder.basicSet
    (range (StoneCechNaturals.branchCode f)), fun f ↦ ?_, fun f g h ↦
      (StoneCechRemainder.pairwise_disjoint_branch_basic h).preimage _⟩
  have ho := (StoneCechRemainder.isClopen_basicSet (range (StoneCechNaturals.branchCode f))).isOpen
  obtain ⟨x, hx, hxB⟩ := (spec StoneCechRemainder P b).1.inter_open_nonempty _ ho
    (StoneCechRemainder.basic_nonempty_of_infinite
      (infinite_range_of_injective (StoneCechNaturals.branchCode_injective f)))
  exact ⟨ho.preimage continuous_subtypeVal, ⟨x, hxB⟩, hx⟩

end LayeredPairs

end

/-! ### The two orders -/

/-- The number `1` is compatible with all natural numbers. -/
theorem LayeredPairs.nat_compatible : ∃ p : ℕ, ¬p ≤ ⊥ ∧ ∀ r, ∃ s, p ≤ s ∧ r ≤ s :=
  ⟨1, by simp, fun r ↦ ⟨max 1 r, le_max_left _ _, le_max_right _ _⟩⟩

/-- The order with one element is separative. -/
theorem LayeredPairs.unit_separative (p q : Unit) (h : ¬p ≤ q) :
    ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬r ≤ s := (h le_rfl).elim

/-- The base spaces have the properties that the recursion needs. -/
theorem LayeredPairs.pairGround : PairGround CantorAbsolute ∧
    PairGround MeasureAlgebraStoneSpace.Space ∧ PairGround StoneCechRemainder :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-! ### Values for all layered pairings -/

namespace LayeredPairing

variable {X P : Type} [TopologicalSpace X] [T2Space X] [RegularSpace X] [PerfectSpace X]
  [Nonempty X] [PartialOrder P] [OrderBot P] {R : LayeredPairing X P}

omit [RegularSpace X] [PerfectSpace X] [Nonempty X] in
/-- The space of orbits is countably compact. -/
theorem value_countablyCompact : CountablyCompactSpace R.Space :=
  R.countablyCompactSpace fun _ ↦ bot_le

omit [T2Space X] [RegularSpace X] [PerfectSpace X] [Nonempty X] in
/-- The space of orbits is not countably tight if there is a suitable set of fixed points. -/
theorem value_not_tight (h : R.HasFixedLimit ⊥) : ¬CountablyTightSpace R.Space :=
  R.not_countablyTightSpace (fun _ ↦ bot_le) h

/-- The space of orbits is not semiregular if some level is compatible with every level. -/
theorem value_not_semiregular (h : ∃ p : P, ¬p ≤ ⊥ ∧ ∀ r, ∃ s, p ≤ s ∧ r ≤ s) :
    ¬SemiregularSpace R.Space :=
  h.elim fun _ h ↦ R.not_semiregularSpace h.1 h.2

omit [T2Space X] [RegularSpace X] [PerfectSpace X] [Nonempty X] [OrderBot P] in
/-- The space of orbits of an uncountable space has the same cardinality. -/
theorem value_mk (h : ℵ₀ < #X) : #R.Space = #X := R.mk_space h

omit [T2Space X] [RegularSpace X] [PerfectSpace X] [Nonempty X] [OrderBot P] in
/-- The space of orbits has cardinality `𝔠` if `X` does. -/
theorem value_continuum (h : #X = 𝔠) : #R.Space = 𝔠 :=
  (value_mk (h ▸ aleph0_lt_continuum)).trans h

omit [T2Space X] [RegularSpace X] [PerfectSpace X] [Nonempty X] [OrderBot P] in
/-- The space of orbits has cardinality `2 ^ 𝔠` if `X` does. -/
theorem value_power (h : #X = 2 ^ 𝔠) : #R.Space = 2 ^ 𝔠 :=
  (value_mk (h ▸ aleph0_lt_continuum.trans (cantor _))).trans h

omit [T2Space X] [RegularSpace X] [PerfectSpace X] [Nonempty X] in
/-- An uncountable family of disjoint open sets of `X` gives one of the space of orbits. -/
theorem value_not_ccc (h : ∃ (ι : Type) (_ : Uncountable ι) (U : ι → Set X),
    (∀ i, IsOpen (U i) ∧ (U i).Nonempty) ∧ Pairwise (Function.onFun Disjoint U)) :
    ¬∀ S : Set (Set R.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := fun hS ↦ by
  obtain ⟨ι, _, U, hU, hd⟩ := h
  obtain ⟨S, h1, h2, h3⟩ := R.exists_uncountable_family hU hd
  exact h3 (hS S h1 h2)

end LayeredPairing

end TopologyByExample
