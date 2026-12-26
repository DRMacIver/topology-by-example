/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.CountableDeletion
public import TopologyByExample.Theorems.CompactOpenBases
public import TopologyByExample.Theorems.CountableClosed
public import TopologyByExample.Theorems.CountableErrors
import all TopologyByExample.Theorems.CoverGames

/-!
# Integer levels over the interval

A neighbourhood at a point contains all higher levels above a neighbourhood of its
coordinate, with countably many coordinates excepted. Each level is discrete, yet
the space maps continuously onto the interval. In the k-Menger game the second
player can handle a growing band of levels using a strategy on the interval with
countable deletions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal unitInterval

namespace TopologyByExample

/-- A point of the integer levels over the interval. -/
structure IntegerLevelInterval where
  /-- The coordinate in the interval. -/
  coord : I
  /-- The level of the point. -/
  level : ℤ

namespace IntegerLevelInterval

instance : TopologicalSpace IntegerLevelInterval where
  IsOpen U := ∀ x ∈ U, ∃ V : Set I, IsOpen V ∧ x.coord ∈ V ∧ ∃ C : Set I, C.Countable ∧
    ∀ y : IntegerLevelInterval, y.coord ∈ V → y.coord ∉ C → x.level < y.level → y ∈ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, ∅, countable_empty, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter U W hU hW := by
    rintro x ⟨hxU, hxW⟩
    obtain ⟨V, hV, hxV, C, hC, hv⟩ := hU x hxU
    obtain ⟨T, hT, hxT, D, hD, ht⟩ := hW x hxW
    exact ⟨V ∩ T, hV.inter hT, ⟨hxV, hxT⟩, C ∪ D, hC.union hD, fun y hy hn hl ↦
      ⟨hv y hy.1 (fun h ↦ hn (.inl h)) hl, ht y hy.2 (fun h ↦ hn (.inr h)) hl⟩⟩
  isOpen_sUnion S hS := by
    rintro x ⟨U, hU, hx⟩
    obtain ⟨V, hV, hxV, C, hC, hv⟩ := hS U hU x hx
    exact ⟨V, hV, hxV, C, hC, fun y hy hn hl ↦ ⟨U, hU, hv y hy hn hl⟩⟩

/-- Delete all coordinates of a countable set. -/
theorem countableClosed (s : Set IntegerLevelInterval) (hs : s.Countable) : IsClosed s :=
  ⟨fun _ _ ↦ ⟨univ, isOpen_univ, trivial, coord '' s, hs.image _, fun _ _ hy _ h ↦
    hy (mem_image_of_mem _ h)⟩⟩

instance : T1Space IntegerLevelInterval :=
  ⟨fun x ↦ countableClosed _ (countable_singleton x)⟩

/-- Every compact set is finite. -/
theorem anticompact : AnticompactSpace IntegerLevelInterval :=
  CountableClosed.anticompact countableClosed

/-- An open set can omit all other points at or below the current level. -/
theorem discreteLevels :
    ∃ c : IntegerLevelInterval → ℕ, ∀ x, ∃ U : Set IntegerLevelInterval,
      IsOpen U ∧ x ∈ U ∧ ∀ y ∈ U, c y = c x → y = x := by
  obtain ⟨e, he⟩ := exists_injective_nat ℤ
  refine ⟨e ∘ level, fun x ↦ ⟨{y | y = x ∨ x.level < y.level}, ?_, Or.inl rfl, ?_⟩⟩
  · intro y hy
    refine ⟨univ, isOpen_univ, trivial, ∅, countable_empty, fun z _ _ hz ↦ Or.inr ?_⟩
    rcases hy with rfl | h
    · exact hz
    · exact h.trans hz
  · exact fun y hy h ↦ hy.resolve_right (he h).symm.not_lt

/-- The levels give a countable cover by discrete subspaces. -/
theorem countableDimensional : CountableDimensionalSpace IntegerLevelInterval :=
  discreteLevels.elim fun c hc ↦ CountableDimensionalSpace.of_discrete_pieces c hc

/-- There are continuum many points. -/
theorem cardinality : #IntegerLevelInterval = 𝔠 := by
  let e : IntegerLevelInterval ≃ I × ℤ :=
    ⟨fun x ↦ (x.coord, x.level), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_prod, lift_id, lift_id, mk_unitInterval, mk_int, continuum_mul_aleph0]

/-- The coordinate projection is a continuous surjection. -/
theorem projection : Continuous coord ∧ Function.Surjective coord :=
  ⟨continuous_def.mpr fun U hU _ hx ↦
    ⟨U, hU, hx, ∅, countable_empty, fun _ hy _ _ ↦ hy⟩, fun x ↦ ⟨⟨x, 0⟩, rfl⟩⟩

instance : Nontrivial IntegerLevelInterval := projection.2.nontrivial

open CoverGames

/-- Rescaling the projection gives the interval obstruction to Rothberger selection. -/
theorem not_rothberger : ¬Wins .point .one .sequence IntegerLevelInterval := by
  refine not_rothberger_of_interval (f := fun x ↦ 5 * (x.coord : ℝ))
    (continuous_const.mul (continuous_subtypeVal.comp projection.1)) ?_
  intro y hy
  obtain ⟨x, hx⟩ := projection.2 ⟨y / 5, by linarith [hy.1], by linarith [hy.2]⟩
  refine ⟨x, ?_⟩
  change 5 * (x.coord : ℝ) = y
  rw [hx]
  change 5 * (y / 5) = y
  ring

private abbrev Base := CountableDeletion I

private theorem errors :
    CountableErrors (CountableDeletion.out (X := I)) CountableDeletion.mk := by
  refine ⟨fun _ ↦ rfl, fun x W hW hx ↦ ?_⟩
  obtain ⟨V, hV, hxV, C, hC, hv⟩ := hW x hx
  refine ⟨V, hV, hxV, C \ {x}, hC.mono sdiff_subset, fun h ↦ h.2 rfl, fun y hy hn _ ↦ ?_⟩
  by_cases he : y = x
  · exact he ▸ hx
  · exact hv y hy fun h ↦ hn ⟨h, he⟩

private def hull (n : ℕ) (F : Set Base) : Set IntegerLevelInterval :=
  {x | CountableDeletion.mk x.coord ∈ F ∧ x.level.natAbs ≤ n}

private theorem finite_hull (n : ℕ) {F : Set Base} (hF : F.Finite) : (hull n F).Finite := by
  let f (p : Base × ℤ) : IntegerLevelInterval := ⟨p.1.out, p.2⟩
  refine ((hF.prod (finite_Icc (-(n : ℤ)) n)).image f).subset ?_
  rintro ⟨x, k⟩ ⟨hx, hk⟩
  change k.natAbs ≤ n at hk
  exact ⟨(CountableDeletion.mk x, k), ⟨hx, show -(n : ℤ) ≤ k ∧ k ≤ n by omega⟩, rfl⟩

/-- Use the next level below the band to obtain neighbourhoods in the refined interval. -/
private theorem expand {n : ℕ} {F : Set Base} {U : Set IntegerLevelInterval} (hU : IsOpen U)
    (hs : hull (n + 1) F ⊆ U) :
    ∃ V : Set Base, IsOpen V ∧ F ⊆ V ∧ hull n V ⊆ U := by
  let A : Set Base := {x | ∀ k : ℤ, k.natAbs ≤ n → (⟨x.out, k⟩ : IntegerLevelInterval) ∈ U}
  refine ⟨interior A, isOpen_interior, fun x hx ↦ ?_, fun y hy ↦
    interior_subset hy.1 y.level hy.2⟩
  have hp : (⟨x.out, -(n : ℤ) - 1⟩ : IntegerLevelInterval) ∈ U :=
    hs ⟨hx, show (-(n : ℤ) - 1).natAbs ≤ n + 1 by omega⟩
  obtain ⟨V, hV, hxV, C, hC, hv⟩ := hU _ hp
  let D : Set Base := CountableDeletion.mk '' C \ {x}
  have hd : IsClosed D :=
    CountableDeletion.isClosedOfCountable ((hC.image _).mono sdiff_subset)
  refine mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset
    (((hV.preimage CountableDeletion.continuousOut).inter hd.isOpen_compl).mem_nhds
      ⟨hxV, fun h ↦ h.2 rfl⟩) ?_)
  rintro y ⟨hy, hn⟩ k hk
  by_cases he : y = x
  · subst y
    exact hs ⟨hx, hk.trans n.le_succ⟩
  · exact hv _ hy (fun h ↦ hn ⟨⟨y.out, h, rfl⟩, he⟩) (show -(n : ℤ) - 1 < k by omega)

/-- At turn `n` play on the band of levels from `-n` to `n`. -/
theorem strategicKMenger : Wins .compact .fin .history IntegerLevelInterval := by
  have : Nonempty Base := ⟨CountableDeletion.mk 0⟩
  refine errors.wins hull (fun _ _ _ h _ hx ↦ ⟨h hx.1, hx.2⟩) (fun K hK ↦ ?_)
    fun U hU n F hF ↦ ?_
  · have hf := anticompact.finite_of_isCompact K hK
    obtain ⟨m, hm⟩ := (hf.image fun x ↦ x.level.natAbs).bddAbove
    exact ⟨m, (CountableDeletion.mk ∘ coord) '' K, hf.image _, fun _ hn x hx ↦
      ⟨mem_image_of_mem _ hx, (hm (mem_image_of_mem _ hx)).trans hn⟩⟩
  · obtain ⟨u, hu, hs⟩ := hU.2.2.2 _ (finite_hull (n + 1) hF).isCompact
    exact ⟨u, hu, expand (hU.2.1 u hu) hs⟩

end IntegerLevelInterval

end TopologyByExample
