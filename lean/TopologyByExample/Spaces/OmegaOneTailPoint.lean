/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.PSpaces

/-!
# A locally compact P-space that is not locally path connected

The witness is `ω₁` with the topology of upper sets, together with one extra point `∞` whose
neighbourhoods are the sets containing `∞` and an upper set containing a tail `[α, ω₁)`. The
principal upper sets `[α, ω₁)` and the sets `{∞} ∪ [α, ω₁)` are compact open neighbourhoods, and
countable intersections of open sets are open since countably many countable ordinals are
bounded. A path starting at `∞` is constant: the ordinals it meets on a countable dense subset of
the open set where it is not `∞` are bounded by some `β`, so the preimage of the open set
`{∞} ∪ (β, ω₁)` is the preimage of `∞`, which is therefore clopen. As `∞` is not isolated, the
space is not locally path connected.

The declarations are in the namespace `TopologyByExample.OmegaOneTailPoint`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OmegaOneTailPoint

/-- The countable ordinals with an extra point `none`. -/
def TailSpace : Type := Option OmegaOne

namespace TailSpace

/-- Open sets: upper sets of ordinals, containing a tail if they contain `none`. -/
instance : TopologicalSpace TailSpace where
  IsOpen U := (∀ a b : OmegaOne, a ≤ b → some a ∈ U → some b ∈ U) ∧
    (none ∈ U → ∃ a : OmegaOne, ∀ b, a ≤ b → some b ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ mem_univ _, fun _ ↦ ⟨⊥, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun a b hab h ↦ ⟨hU.1 a b hab h.1, hV.1 a b hab h.2⟩, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hU.2 h.1
    obtain ⟨c, hc⟩ := hV.2 h.2
    exact ⟨max a c, fun b hb ↦ ⟨ha b ((le_max_left _ _).trans hb),
      hc b ((le_max_right _ _).trans hb)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun a b hab h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      exact mem_sUnion_of_mem ((hS U hUS).1 a b hab hU) hUS
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      obtain ⟨a, ha⟩ := (hS U hUS).2 hU
      exact ⟨a, fun b hb ↦ mem_sUnion_of_mem (ha b hb) hUS⟩

/-- The defining description of the open sets. -/
theorem isOpenIff {U : Set TailSpace} : IsOpen U ↔
    (∀ a b : OmegaOne, a ≤ b → some a ∈ U → some b ∈ U) ∧
      (none ∈ U → ∃ a : OmegaOne, ∀ b, a ≤ b → some b ∈ U) :=
  Iff.rfl

/-- The tail `[a, ω₁)`, with `none` added when `withNone` holds. -/
def tail (a : OmegaOne) (withNone : Prop) : Set TailSpace :=
  {x | x = none ∧ withNone ∨ ∃ b, a ≤ b ∧ x = some b}

/-- The tails are open. -/
theorem isOpenTail (a : OmegaOne) (p : Prop) : IsOpen (tail a p) := by
  refine ⟨fun c b hcb h ↦ ?_, fun _ ↦ ⟨a, fun b hb ↦ Or.inr ⟨b, hb, rfl⟩⟩⟩
  rcases h with ⟨h, -⟩ | ⟨d, hd, h⟩
  · cases h
  · cases h
    exact Or.inr ⟨b, hd.trans hcb, rfl⟩

/-- A tail is contained in every open set containing its points `none` (if present) and `a`. -/
theorem tailSubset {a : OmegaOne} {p : Prop} {U : Set TailSpace} (hU : IsOpen U)
    (ha : some a ∈ U) (hn : p → none ∈ U) : tail a p ⊆ U := by
  rintro _ (⟨rfl, hp⟩ | ⟨b, hb, rfl⟩)
  · exact hn hp
  · exact hU.1 a b hb ha

/-- The tails are compact. -/
theorem isCompactTail (a : OmegaOne) (p : Prop) : IsCompact (tail a p) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcover ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover (Or.inr ⟨a, le_rfl, rfl⟩ : some a ∈ tail a p))
  by_cases hp : p
  · obtain ⟨j, hj⟩ := mem_iUnion.1 (hcover (Or.inl ⟨rfl, hp⟩ : (none : TailSpace) ∈ tail a p))
    refine ⟨{i, j}, ?_⟩
    rintro _ (⟨rfl, -⟩ | ⟨b, hb, rfl⟩)
    · exact mem_iUnion₂.2 ⟨j, by simp, hj⟩
    · exact mem_iUnion₂.2 ⟨i, by simp, (hU i).1 a b hb hi⟩
  · refine ⟨{i}, ?_⟩
    rintro _ (⟨rfl, hp'⟩ | ⟨b, hb, rfl⟩)
    · exact (hp hp').elim
    · exact mem_iUnion₂.2 ⟨i, by simp, (hU i).1 a b hb hi⟩

/-- The tails form compact open neighbourhood bases. -/
instance : LocallyCompactSpace TailSpace := by
  refine ⟨fun x n hn ↦ ?_⟩
  obtain ⟨U, hUn, hU, hxU⟩ := mem_nhds_iff.1 hn
  cases x with
  | none =>
    obtain ⟨a, ha⟩ := hU.2 hxU
    exact ⟨tail a True, (isOpenTail a True).mem_nhds (Or.inl ⟨rfl, trivial⟩),
      (tailSubset hU (ha a le_rfl) fun _ ↦ hxU).trans hUn, isCompactTail a True⟩
  | some a =>
    exact ⟨tail a False, (isOpenTail a False).mem_nhds (Or.inr ⟨a, le_rfl, rfl⟩),
      (tailSubset hU hxU False.elim).trans hUn, isCompactTail a False⟩

/-- Countably many countable ordinals are bounded, so the space is a P-space. -/
instance : PSpace TailSpace := by
  refine ⟨fun s ⟨T, hTo, hT, hsT⟩ ↦ ?_⟩
  subst hsT
  refine ⟨fun a b hab h t ht ↦ (hTo t ht).1 a b hab (h t ht), fun h ↦ ?_⟩
  choose! g hg using fun t (ht : t ∈ T) ↦ (hTo t ht).2 (h t ht)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hT.image g)
  exact ⟨β, fun b hb t ht ↦ hg t ht b ((hβ (mem_image_of_mem g ht)).trans hb)⟩

/-- A path starting at `none` stays at `none`. -/
theorem pathConst (γ : C(unitInterval, TailSpace)) (h0 : γ 0 = none) : γ 1 = none := by
  set P : Set unitInterval := γ ⁻¹' {none}
  set O : Set unitInterval := γ ⁻¹' ({none}ᶜ : Set TailSpace)
  have hO : IsOpen O := by
    refine (isOpenIff.2 ⟨fun a b _ _ h ↦ ?_, fun h ↦ (h rfl).elim⟩).preimage γ.continuous
    cases h
  have hPO : P = Oᶜ := by simp only [P, O, preimage_compl, compl_compl]
  obtain ⟨D, hD, hDO, hOD⟩ := exists_countable_dense_subset O
  have hC : {c : OmegaOne | ∃ d ∈ D, γ d = some c}.Countable := by
    refine ((hD.image γ).preimage (Option.some_injective _)).mono ?_
    rintro c ⟨d, hd, hdc⟩
    exact ⟨d, hd, hdc⟩
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hC
  obtain ⟨β', hβ'⟩ := exists_gt β
  have hPeq : P = γ ⁻¹' tail β' True := by
    ext t
    refine ⟨fun ht ↦ Or.inl ⟨ht, trivial⟩, ?_⟩
    rintro (⟨ht, -⟩ | ⟨b, hb, hγt⟩)
    · exact ht
    · exfalso
      have htO : t ∈ O := by
        change γ t ∈ ({none}ᶜ : Set TailSpace)
        rw [hγt]
        intro h
        cases h
      obtain ⟨d, hdV, hdD⟩ := mem_closure_iff.1 (hOD htO) _
        ((isOpenTail β' False).preimage γ.continuous) (Or.inr ⟨b, hb, hγt⟩)
      rcases hdV with ⟨-, hF⟩ | ⟨c, hc, hγd⟩
      · exact hF
      · exact (not_le.2 (hβ'.trans_le hc)) (hβ ⟨d, hdD, hγd⟩)
  have hclopen : IsClopen P :=
    ⟨hPO ▸ hO.isClosed_compl, hPeq ▸ (isOpenTail β' True).preimage γ.continuous⟩
  have h1 : (1 : unitInterval) ∈ P := hclopen.eq_univ ⟨0, h0⟩ ▸ mem_univ _
  exact h1

/-- The space is not locally path connected: the path component of `none` is `{none}`. -/
theorem notLocallyPathConnectedSpace : ¬ LocallyPathConnectedSpace TailSpace := by
  intro _
  obtain ⟨a, ha⟩ := (isOpenIff.1 (IsOpen.pathComponent (X := TailSpace) none)).2
    (mem_pathComponent_self (X := TailSpace) none)
  have hj : @Joined TailSpace _ none (some a) := ha a le_rfl
  have := pathConst hj.somePath.toContinuousMap hj.somePath.source
  have h := hj.somePath.target.symm.trans this
  cases h

end TailSpace

end TopologyByExample.OmegaOneTailPoint
