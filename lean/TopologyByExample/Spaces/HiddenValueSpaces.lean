/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HiddenTree
public import TopologyByExample.Spaces.HiddenSwap
public import TopologyByExample.Spaces.HiddenCone
public import TopologyByExample.Spaces.SingleInfinity
public import TopologyByExample.Spaces.LayeredPairSpaces

/-!
# Spaces with hidden root values

The constructions with hidden root values and with a single infinite term depend on an enumeration
of a countable ordered set `P` with a least element. We fix an enumeration that starts with the
least element and collect the properties of the resulting spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.HiddenValues

/-! ### Enumerations -/

section Enumeration

variable (P : Type) [PartialOrder P] [OrderBot P] [Countable P]

/-- Every countable ordered set with a least element has such an enumeration. -/
theorem exists_enum : ∃ e : ℕ → P, Function.Surjective e ∧ e 0 = ⊥ := by
  obtain ⟨e, he⟩ := exists_surjective_nat P
  refine ⟨fun n ↦ n.casesOn ⊥ e, fun p ↦ ?_, rfl⟩
  obtain ⟨n, rfl⟩ := he p
  exact ⟨n + 1, rfl⟩

/-- An enumeration that starts with the least element. -/
def enum : ℕ → P := (exists_enum P).choose

/-- All elements are enumerated. -/
theorem enum_surjective : Function.Surjective (enum P) := (exists_enum P).choose_spec.1

/-- The first element is the least one. -/
theorem enum_zero : enum P 0 = ⊥ := (exists_enum P).choose_spec.2

end Enumeration

/-- The space of families of pairs of points of the Cantor set. -/
abbrev Tree (I P : Type) [PartialOrder P] [OrderBot P] [Countable P] : Type :=
  HiddenTree.Space I (enum P) ⊥

/-- The space of orbits of families of pairs of points of the Cantor set. -/
abbrev Swap (I P : Type) [Uncountable I] [PartialOrder P] [OrderBot P] [Countable P] : Type :=
  HiddenSwap.Orbits I (enum_surjective P) ⊥

/-- The space of almost constant functions with two ends. -/
abbrev Cone (I P : Type) [PartialOrder P] [OrderBot P] [Countable P] : Type :=
  HiddenCone.Space I (enum P) ⊥

/-- The space of sequences with at most one infinite term. -/
abbrev Single (P : Type) [PartialOrder P] [OrderBot P] [Countable P] : Type :=
  SingleInfinity.Rajagopalan (enum P) ⊥

variable {I P : Type} [Uncountable I] [PartialOrder P] [OrderBot P] [Countable P]

omit [Countable P] in
/-- The least element is below every element. -/
theorem bot_least (p : P) : ⊥ ≤ p := bot_le

/-! ### Families of pairs -/

namespace Tree

/-- The space has a point. -/
instance : Nonempty (Tree I P) := by
  let x : HiddenTree.Sums I := Rule.Point.ofFill (ρ := HiddenTree.rule I) countable_empty
    HiddenTree.zero fun _ ↦ (HiddenTree.zero, HiddenTree.zero)
  exact ⟨⟨x⟩⟩

omit [Uncountable I] in
/-- The layers are dense. -/
theorem denseLayers : DenseLayers (Rule.View.layer (Rule.label (enum P) ⊥) :
    HiddenTree.Sums I → P) := HiddenTree.denseLayers (enum_surjective P)

/-- Continuous real functions separate the points. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace (Tree I P) :=
  Layered.functionallyHausdorff

omit [Uncountable I] in
/-- The space is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace (Tree I P) := HiddenTree.seqCompactSpace bot_least

/-- The space has more than one point. -/
instance : Nontrivial (Tree I P) := by
  refine not_subsingleton_iff_nontrivial.1 fun _ ↦
    HiddenTree.not_hasCountableDispersionSet (I := I) (o := (⊥ : P)) (enum_surjective P) ?_
  infer_instance

/-- The space is connected. -/
instance : ConnectedSpace (Tree I P) :=
  { HiddenTree.preconnectedSpace (I := I) (enum_surjective P) bot_least with
    toNonempty := inferInstance }

/-- The space is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace (Tree I P) :=
  HiddenTree.locallyConnectedSpace (enum_surjective P)

/-- Paths are constant. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace (Tree I P) :=
  HiddenTree.totallyPathDisconnectedSpace_layered

/-- No countable set has a totally disconnected complement. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet (Tree I P) :=
  HiddenTree.not_hasCountableDispersionSet (enum_surjective P)

/-- The space is not separable. -/
theorem not_separableSpace : ¬SeparableSpace (Tree I P) := HiddenTree.not_separableSpace

/-- The space is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace (Tree I P) :=
  HiddenTree.not_countablyTightSpace

omit [Uncountable I] in
/-- The countable chain condition. -/
theorem ccc : ∀ S : Set (Set (Tree I P)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := HiddenTree.ccc (enum_surjective P)

omit [Uncountable I] in
/-- The space is meagre in itself if the order has no maximal element. -/
theorem isMeagre_univ [NoMaxOrder P] : IsMeagre (univ : Set (Tree I P)) :=
  have := denseLayers (I := I) (P := P)
  DenseLayers.isMeagre_univ

/-- The space is semiregular if the order is separative. -/
theorem semiregularSpace (h : ∀ p q : P, ¬p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬r ≤ s) :
    SemiregularSpace (Tree I P) := HiddenTree.semiregularSpace (enum_surjective P) h

omit [Uncountable I] in
/-- The space is not semiregular if some element other than the least one is compatible with every
element. -/
theorem not_semiregularSpace (h : ∃ p : P, ¬p ≤ ⊥ ∧ ∀ r, ∃ s, p ≤ s ∧ r ≤ s) :
    ¬SemiregularSpace (Tree I P) := by
  have := denseLayers (I := I) (P := P)
  have : Nonempty (HiddenTree.Sums I) := (inferInstance : Nonempty (Tree I P)).map Layered.base
  obtain ⟨p, hp, h⟩ := h
  exact DenseLayers.not_semiregularSpace hp fun r _ ↦ h r

/-- The space has continuum many points. -/
theorem mk_continuum (h : #I = 𝔠) : #(Tree I P) = 𝔠 :=
  (HiddenTree.mk_space h.ge (by rw [h, continuum_power_aleph0])).trans h

omit [Uncountable I] in
/-- The cardinal `2 ^ 𝔠` is equal to its countable power. -/
theorem power_aleph0 (h : #I = 2 ^ 𝔠) : #I ^ ℵ₀ = #I := by
  rw [h, ← power_mul, continuum_mul_aleph0]

/-- The space has `2 ^ 𝔠` points if there are that many indices. -/
theorem mk_power (h : #I = 2 ^ 𝔠) : #(Tree I P) = 2 ^ 𝔠 :=
  (HiddenTree.mk_space (h ▸ (cantor 𝔠).le) (power_aleph0 h)).trans h

end Tree

/-! ### Orbits -/

namespace Swap

/-- The space has a point. -/
instance : Nonempty (Swap I P) := by
  let x : HiddenSwap.Seconds I := Rule.Point.ofFill (ρ := HiddenSwap.rule I) countable_empty
    (HiddenTree.zero, HiddenTree.zero) fun _ ↦ (HiddenTree.zero, HiddenTree.zero)
  exact ⟨Paired.mk _ ⟨x⟩⟩

/-- The space is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace (Swap I P) := HiddenSwap.seqCompactSpace bot_least

/-- Paths are constant. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace (Swap I P) :=
  HiddenSwap.totallyPathDisconnectedSpace

/-- No countable set has a totally disconnected complement. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet (Swap I P) :=
  HiddenSwap.not_hasCountableDispersionSet

/-- The space has more than one point. -/
instance : Nontrivial (Swap I P) := by
  refine not_subsingleton_iff_nontrivial.1 fun _ ↦
    not_hasCountableDispersionSet (I := I) (P := P) ?_
  infer_instance

/-- The space is not Urysohn. -/
theorem not_t25Space : ¬T25Space (Swap I P) := Paired.not_t25Space

/-- The space is not separable. -/
theorem not_separableSpace : ¬SeparableSpace (Swap I P) := HiddenSwap.not_separableSpace

/-- The space is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace (Swap I P) :=
  HiddenSwap.not_countablyTightSpace bot_least

/-- The countable chain condition. -/
theorem ccc : ∀ S : Set (Set (Swap I P)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := HiddenSwap.ccc

/-- The space is meagre in itself if the order has no maximal element. -/
theorem isMeagre_univ [NoMaxOrder P] : IsMeagre (univ : Set (Swap I P)) := HiddenSwap.isMeagre_univ

/-- The space is semiregular if the order is separative. -/
theorem semiregularSpace (h : ∀ p q : P, ¬p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬r ≤ s) :
    SemiregularSpace (Swap I P) := HiddenSwap.semiregularSpace h

/-- The space has continuum many points. -/
theorem mk_continuum (h : #I = 𝔠) : #(Swap I P) = 𝔠 :=
  (HiddenSwap.mk_orbits h.ge (by rw [h, continuum_power_aleph0])).trans h

/-- The space has `2 ^ 𝔠` points if there are that many indices. -/
theorem mk_power (h : #I = 2 ^ 𝔠) : #(Swap I P) = 2 ^ 𝔠 :=
  (HiddenSwap.mk_orbits (h ▸ (cantor 𝔠).le) (Tree.power_aleph0 h)).trans h

end Swap

/-! ### Two ends -/

namespace Cone

omit [Uncountable I] in
/-- The space has more than one point. -/
instance : Nontrivial (Cone I P) := by
  refine ⟨⟨⟨HiddenCone.tip false, .inr ⟨false, rfl⟩⟩⟩, ⟨⟨HiddenCone.tip true, .inr ⟨true, rfl⟩⟩⟩,
    fun h ↦ ?_⟩
  have h' : (HiddenCone.tip false : HiddenCone.Points I) = HiddenCone.tip true :=
    congrArg (fun x : Cone I P ↦ x.base.val) h
  exact absurd (HiddenCone.tip_injective h') (by simp)

/-- Continuous real functions separate the points. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace (Cone I P) :=
  Layered.functionallyHausdorff

/-- The space is connected. -/
instance : ConnectedSpace (Cone I P) :=
  { HiddenCone.preconnectedSpace (I := I) (enum_surjective P) bot_least with
    toNonempty := inferInstance }

omit [Uncountable I] in
/-- The space is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace (Cone I P) := HiddenCone.seqCompactSpace bot_least

/-- The two ends form a dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet (Cone I P) :=
  HiddenCone.hasCountableDispersionSet

/-- Paths are constant. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace (Cone I P) :=
  HiddenCone.totallyPathDisconnectedSpace

/-- The space is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace (Cone I P) :=
  HiddenCone.not_countablyTightSpace

/-- The space has continuum many points. -/
theorem mk_continuum (h : #I = 𝔠) : #(Cone I P) = 𝔠 := HiddenCone.mk_space h.le

/-- The space does not have a dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint (Cone I P) :=
  HiddenCone.not_hasDispersionPoint (enum_surjective P) bot_least

/-- The space is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace (Cone I P) :=
  HiddenCone.not_biconnectedSpace (enum_surjective P) bot_least

/-- The space is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace (Cone I P) :=
  HiddenCone.not_locallyConnectedSpace (enum_surjective P) bot_least

/-- The space is not separable. -/
theorem not_separableSpace : ¬SeparableSpace (Cone I P) :=
  HiddenCone.not_separableSpace (enum_surjective P)

/-- The countable chain condition. -/
theorem ccc : ∀ S : Set (Set (Cone I P)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := HiddenCone.ccc (enum_surjective P)

/-- The space is meagre in itself if the order has no maximal element. -/
theorem isMeagre_univ [NoMaxOrder P] : IsMeagre (univ : Set (Cone I P)) :=
  have := (HiddenCone.ample_full (I := I) (o := (⊥ : P)) (enum_surjective P)).denseLayers
  DenseLayers.isMeagre_univ

/-- The space is semiregular if the order is separative. -/
theorem semiregularSpace (h : ∀ p q : P, ¬p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬r ≤ s) :
    SemiregularSpace (Cone I P) := HiddenCone.semiregularSpace (enum_surjective P) h

end Cone

/-! ### Sequences -/

namespace Single

/-- The space has a point. -/
instance : Nonempty (Single P) := by
  let x : SingleInfinity.Base FranklinRajagopalan :=
    ⟨fun _ ↦ ((.nat 0 : FranklinRajagopalan) : OnePoint _),
      fun _ _ h ↦ (OnePoint.coe_ne_infty _ h).elim⟩
  exact ⟨⟨x⟩⟩

/-- The space has more than one point. -/
instance : Nontrivial (Single P) :=
  not_subsingleton_iff_nontrivial.1 fun _ ↦ SingleInfinity.not_countablyTightSpace (enum_zero P)
    ⟨fun A _ hx ↦ ⟨A, subset_rfl, A.toFinite.countable, hx⟩⟩

/-- The layers are dense. -/
theorem denseLayers : DenseLayers (SingleInfinity.label (Y := FranklinRajagopalan) (enum P) ⊥) :=
  SingleInfinity.denseLayers (enum_surjective P)

/-- The space is totally separated. -/
theorem totallySeparatedSpace : TotallySeparatedSpace (Single P) := Layered.totallySeparated

/-- The space is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace (Single P) := SingleInfinity.seqCompactSpace bot_least

/-- The space is separable. -/
theorem separableSpace : SeparableSpace (Single P) :=
  SingleInfinity.separableSpace (enum_surjective P)

/-- The space is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace (Single P) :=
  SingleInfinity.not_countablyTightSpace (enum_zero P)

/-- The space is meagre in itself if the order has no maximal element. -/
theorem isMeagre_univ [NoMaxOrder P] : IsMeagre (univ : Set (Single P)) :=
  have := denseLayers (P := P)
  DenseLayers.isMeagre_univ

/-- The space is semiregular if the order is separative. -/
theorem semiregularSpace (h : ∀ p q : P, ¬p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬r ≤ s) :
    SemiregularSpace (Single P) := SingleInfinity.semiregularSpace (enum_surjective P) h

/-- The space is not semiregular if some element other than the least one is compatible with every
element. -/
theorem not_semiregularSpace (h : ∃ p : P, ¬p ≤ ⊥ ∧ ∀ r, ∃ s, p ≤ s ∧ r ≤ s) :
    ¬SemiregularSpace (Single P) := by
  have := denseLayers (P := P)
  have : Nonempty (SingleInfinity.Base FranklinRajagopalan) :=
    (inferInstance : Nonempty (Single P)).map Layered.base
  obtain ⟨p, hp, h⟩ := h
  exact DenseLayers.not_semiregularSpace hp fun r _ ↦ h r

/-- The space has continuum many points. -/
theorem mk_continuum : #(Single P) = 𝔠 := SingleInfinity.mk_space

end Single

/-- The Cantor set has cardinality `𝔠`. -/
theorem mk_cantor : #HiddenTree.Cantor = 𝔠 := by simp

/-- The set of subsets of the Cantor set has cardinality `2 ^ 𝔠`. -/
theorem mk_set_cantor : #(Set HiddenTree.Cantor) = 2 ^ 𝔠 := by simp

/-- The set is uncountable. -/
instance : Uncountable HiddenTree.Cantor := by
  rw [← not_countable_iff, ← mk_le_aleph0_iff, not_le, mk_cantor]
  exact aleph0_lt_continuum

/-- The set is uncountable. -/
instance : Uncountable (Set HiddenTree.Cantor) := by
  rw [← not_countable_iff, ← mk_le_aleph0_iff, not_le, mk_set_cantor]
  exact aleph0_lt_continuum.trans (cantor _)

end TopologyByExample.HiddenValues
