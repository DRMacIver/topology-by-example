/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteDiscreteRelative
public import TopologyByExample.Theorems.DenseSaturation
public import TopologyByExample.Theorems.LocalCountabilityMaps

/-!
# Countably many cofinal antichains

In a hereditarily Lindelöf space with no infinite discrete subspace,
countably many antichains of specialisation suffice to generate the
whole space by saturation. These saturations give a compact cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NoInfiniteDiscreteSubspace

variable {X : Type*} [TopologicalSpace X]

private def Separate (A : Set X) := ∀ x ∈ A, ∀ y ∈ A, x ⤳ y → x = y

private def Generated (S : Set X) : Prop :=
  ∃ A : ℕ → Set X, (∀ n, A n ⊆ S ∧ Separate (A n)) ∧
    ∀ x ∈ S, ∃ n, ∃ y ∈ A n, x ⤳ y

private def cell (S : Set X) (x : X) : Set X :=
  {y ∈ S | x ∈ S ∧ x ⤳ y ∧ ∀ z ∈ S, z ⤳ y → ¬ WellOrderingRel z x}

private theorem exists_cell {S : Set X} {y : X} (hy : y ∈ S) :
    ∃ x ∈ S, y ∈ cell S x := by
  obtain ⟨x, ⟨hx, he⟩, hm⟩ := WellOrderingRel.isWellOrder.wf.has_min
    {z ∈ S | z ⤳ y} ⟨y, hy, specializes_rfl⟩
  exact ⟨x, hx, hy, hx, he, fun z hz h ↦ hm z ⟨hz, h⟩⟩

/-- Across cells, a strict specialisation goes to an earlier label. Taking
points with no strict specialisation therefore gives a cofinal antichain. -/
private theorem combine (S : Set X) (A : S → Set X)
    (h : ∀ x, A x ⊆ cell S x ∧ Separate (A x)) :
    ∃ B ⊆ S, Separate B ∧ ∀ x, ∀ u ∈ A x, ∃ v ∈ B, u ⤳ v := by
  let D := ⋃ x, A x
  let B := {u ∈ D | ∀ v ∈ D, u ⤳ v → u = v}
  refine ⟨B, ?_, fun _ hu _ hv hs ↦ hu.2 _ hv.1 hs, ?_⟩
  · intro u hu
    obtain ⟨x, hx⟩ := mem_iUnion.mp hu.1
    exact ((h x).1 hx).1
  intro x u hu
  let L : Set X := {y | ∃ hy : y ∈ S, ∃ v ∈ A ⟨y, hy⟩, u ⤳ v}
  have hn : L.Nonempty := ⟨x, x.property, u, hu, specializes_rfl⟩
  obtain ⟨y, ⟨hy, v, hv, he⟩, hm⟩ := WellOrderingRel.isWellOrder.wf.has_min L hn
  refine ⟨v, ⟨mem_iUnion.mpr ⟨_, hv⟩, ?_⟩, he⟩
  intro w hw hspec
  obtain ⟨⟨z, hz⟩, hwz⟩ := mem_iUnion.mp hw
  rcases trichotomous_of WellOrderingRel z y with hlt | rfl | hgt
  · exact (hm z ⟨hz, w, hwz, he.trans hspec⟩ hlt).elim
  · exact (h ⟨_, hy⟩).2 _ hv _ hwz hspec
  have hyv : y ⤳ v := ((h ⟨y, hy⟩).1 hv).2.2.1
  exact (((h ⟨z, hz⟩).1 hwz).2.2.2 y hy (hyv.trans hspec) hgt).elim

private theorem generated_of_cells {S : Set X}
    (h : ∀ x ∈ S, Generated (cell S x)) : Generated S := by
  choose A ha hc using fun x : S ↦ h x x.property
  choose B hs hb he using fun n ↦ combine S (fun x ↦ A x n) fun x ↦ ha x n
  refine ⟨B, fun n ↦ ⟨hs n, hb n⟩, fun y hy ↦ ?_⟩
  obtain ⟨x, hx, hxy⟩ := exists_cell hy
  obtain ⟨n, u, hu, hyu⟩ := hc ⟨x, hx⟩ y hxy
  obtain ⟨v, hv, huv⟩ := he n _ u hu
  exact ⟨n, v, hv, hyu.trans huv⟩

private theorem generated_union {S : Set X} {U : ℕ → Set X} (y : ℕ → X)
    (hy : ∀ n, y n ∈ S) (hc : ∀ z ∈ S, ∃ n, z ∈ U n)
    (h : ∀ n, Generated {z ∈ S ∩ U n | ¬ z ⤳ y n}) : Generated S := by
  choose A ha he using h
  let B (n : ℕ) : ℕ → Set X
    | 0 => {y n}
    | m + 1 => A n m
  refine ⟨fun n ↦ B n.unpair.1 n.unpair.2, fun n ↦ ?_, fun z hz ↦ ?_⟩
  · change B n.unpair.1 n.unpair.2 ⊆ S ∧ Separate (B n.unpair.1 n.unpair.2)
    generalize n.unpair = p
    rcases p with ⟨i, _ | m⟩
    · exact ⟨singleton_subset_iff.mpr (hy i), fun _ hu _ hv _ ↦
        (mem_singleton_iff.mp hu).trans (mem_singleton_iff.mp hv).symm⟩
    exact ⟨fun _ h ↦ ((ha i m).1 h).1.1, (ha i m).2⟩
  obtain ⟨i, hi⟩ := hc z hz
  by_cases hs : z ⤳ y i
  · refine ⟨Nat.pair i 0, y i, ?_, hs⟩
    simp [B]
  obtain ⟨m, w, hw, hs⟩ := he i z ⟨⟨hz, hi⟩, hs⟩
  exact ⟨Nat.pair i (m + 1), w, by simpa [B] using hw, hs⟩

private theorem split [HereditarilyLindelofSpace X] (S : Set X) (h : ¬ Generated S) :
    ∃ y ∈ S, ∃ U V T : Set X, IsOpen U ∧ IsOpen V ∧ y ∉ U ∧ y ∈ V ∧
      T ⊆ (S ∩ U) \ V ∧ ¬ Generated T := by
  have hs : S.Nonempty := by
    by_contra! he
    apply h
    exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨empty_subset _, fun _ hu ↦ hu.elim⟩, by simp [he]⟩
  have hx (x : S) : ∃ U : Set X, IsOpen U ∧ x.val ∈ U ∧ ∃ y ∈ S, y ∉ U := by
    by_contra! hn
    refine h ⟨fun _ ↦ {x.val}, fun _ ↦ ⟨singleton_subset_iff.mpr x.property,
      fun _ hu _ hv _ ↦ (mem_singleton_iff.mp hu).trans (mem_singleton_iff.mp hv).symm⟩,
      fun y hy ↦ ⟨0, _, mem_singleton _, ?_⟩⟩
    exact specializes_iff_forall_open.mpr fun V hv hV ↦ hn V hv hV y hy
  choose U ho hu y hy hm using hx
  obtain ⟨t, ht, hcov⟩ := (HereditarilyLindelofSpace.isLindelof S).elim_countable_subcover U ho
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hu _⟩)
  obtain ⟨a, ha⟩ := hs
  obtain ⟨b, hb, -⟩ := mem_iUnion₂.mp (hcov ha)
  obtain ⟨f, rfl⟩ := ht.exists_eq_range ⟨b, hb⟩
  let T (x : S) := {z ∈ S ∩ U x | ¬ z ⤳ y x}
  have hn : ∃ x, ¬ Generated (T x) := by
    by_contra! he
    refine h (generated_union (U := U ∘ f) (y ∘ f) (fun _ ↦ hy _) ?_ (fun _ ↦ he _))
    intro z hz
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_iUnion₂.mp (hcov hz)
    exact ⟨i, hi⟩
  obtain ⟨x, hx⟩ := hn
  have hz : ∃ z ∈ T x, ¬ Generated (cell (T x) z) := by
    by_contra! hc
    exact hx (generated_of_cells hc)
  obtain ⟨z, hz, hbad⟩ := hz
  refine ⟨y x, hy x, U x, (closure {z})ᶜ, cell (T x) z, ho x, isClosed_closure.isOpen_compl,
    hm x, fun h ↦ hz.2 (specializes_iff_mem_closure.mpr h), ?_, hbad⟩
  exact fun _ h ↦ ⟨h.1.1, fun hn ↦ hn (specializes_iff_mem_closure.mp h.2.2.1)⟩

variable [NoInfiniteDiscreteSubspace X]

/-- Countably many T₁ subspaces have saturations covering the entire space. -/
theorem countable_saturations [HereditarilyLindelofSpace X] :
    ∃ A : ℕ → Set X, (∀ n, T1Space (A n)) ∧ (⋃ n, saturation (A n)) = univ := by
  obtain ⟨A, ha, hc⟩ := of_not_not
    (noShrinking (X := X) (fun S ↦ ¬ Generated S) split univ)
  refine ⟨A, fun n ↦ t1Space_iff_specializes_imp_eq.mpr ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · intro x y hs
    exact Subtype.ext ((ha n).2 _ x.property _ y.property (hs.map continuous_subtypeVal))
  obtain ⟨n, y, hy, he⟩ := hc x (mem_univ _)
  exact mem_iUnion.mpr ⟨n, mem_saturation_iff.mpr ⟨y, hy, specLE_iff_specializes.mpr he⟩⟩

/-- Each T₁ subspace is Noetherian and its saturation is compact. -/
theorem sigmaCompact_of_hereditarilyLindelof [HereditarilyLindelofSpace X] :
    SigmaCompactSpace X := by
  obtain ⟨A, ha, hc⟩ := countable_saturations (X := X)
  refine ⟨fun n ↦ saturation (A n), fun n ↦ IsCompact.saturation ?_, hc⟩
  have := ha n
  have : NoInfiniteDiscreteSubspace (A n) := of_embedding IsEmbedding.subtypeVal
  have : NoetherianSpace (A n) := noetherian
  exact isCompact_iff_compactSpace.mpr inferInstance

/-- Apply the compact cover theorem in a neighbourhood with a countable network. -/
theorem locallySigmaCompact_of_network [h : LocallyCountableNetwork X] :
    LocallySigmaCompactSpace X := by
  refine h.mono fun S hs ↦ isSigmaCompact_iff_sigmaCompactSpace.mpr ?_
  have : NoInfiniteDiscreteSubspace S := of_embedding IsEmbedding.subtypeVal
  have : HereditarilyLindelofSpace S := CountableNetwork.hereditarilyLindelof
  exact sigmaCompact_of_hereditarilyLindelof

end TopologyByExample.NoInfiniteDiscreteSubspace
