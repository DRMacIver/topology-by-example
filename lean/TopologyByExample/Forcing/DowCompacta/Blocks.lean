/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Internal
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cardinals.CountableCovers
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Recursion

/-!
# Finite deletions and basic blocks

A block is a neighbourhood of a chosen centre with finitely many earlier
rows removed. Any finite list of tests is constant on some such block.
There are only countably many choices when the set of centres is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FSFrame

/-- A permissible finite list of rows to delete at `x`. -/
def Trim (H x F : ZFSet.{u}) : Prop := F ⊆ x ∧ ∀ z ∈ F, ZFSet.pair x z ∈ H

/-- Codes for the blocks with centres in `D`, allowing the finite sets in `f`. -/
def blocks (f H D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun b ↦ ∃ x ∈ D, ∃ F ∈ f, b = ZFSet.pair x F ∧ Trim H x F)
    (ZFSet.prod D f)

/-- Membership in the block coded by `b`. -/
def Inside (H b t : ZFSet.{u}) : Prop :=
  ZFSet.pair (pairFst b) t ∈ H ∧ ¬ Hit H (pairSnd b) t

/-- The points covered by some block on the list `s`. -/
def Covered (H s t : ZFSet.{u}) : Prop := ∃ b ∈ s, Inside H b t

variable {f d H D x F t b : ZFSet.{u}}

theorem mem_blocks :
    b ∈ blocks f H D ↔ ∃ x ∈ D, ∃ F ∈ f, b = ZFSet.pair x F ∧ Trim H x F := by
  refine ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨?_, h⟩⟩
  obtain ⟨x, hx, F, hF, rfl, -⟩ := h
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hF⟩

theorem inside_pair :
    Inside H (ZFSet.pair x F) t ↔ ZFSet.pair x t ∈ H ∧ ¬ Hit H F t := by
  rw [Inside, pairFst_pair, pairSnd_pair]

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem blocks_mem (hf : f ∈ V) (hH : H ∈ V) (hD : D ∈ V) : blocks f H D ∈ V :=
  sep_mem_of_definable (by unfold Trim; zfdef) (prod_mem hD hf)

theorem Rows.blocks_countable (hR : Rows V d H) (hd : d ∈ V) (o : ZFSet.IsOrdinal d)
    (hH : H ∈ V) (hD : D ∈ V) (hs : D ⊆ d) (hc : IsCountableIn V D) :
    IsCountableIn V (blocks (finSubsetsIn V d) H D) := by
  have hf := finSubsetsIn_mem hd
  have hp := prod_mem hD hf
  refine isCountableIn_biUnion hD hp hc (R := fun x b ↦
    ∃ F ∈ finSubsetsIn V d, b = ZFSet.pair x F ∧ Trim H x F) (by unfold Trim; zfdef)
    fun x hx ↦ ?_
  obtain ⟨K, hK, hk, hcov⟩ := hR.small (hs hx)
  have hxV := trans hD hx
  refine isCountableIn_of_subset (sep_mem_of_definable (by unfold Trim; zfdef) hp)
    (prod_mem (singleton_mem hxV) (finSubsetsIn_mem hK)) ?_
    (isCountableIn_prod (singleton_mem hxV) (finSubsetsIn_mem hK)
      (isCountableIn_singleton hxV) (isCountableIn_finSubsetsIn hK hk))
  intro b hb
  obtain ⟨-, F, hF, rfl, hFx, hU⟩ := ZFSet.mem_sep.mp hb
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,
    mem_finSubsetsIn_of_finite hK (finite_of_mem_finSubsetsIn hd hF)
      fun z hz ↦ hcov z (o.isTransitive _ (hs hx) (hFx hz)) (hU z hz)⟩

omit [TransitiveModel V] in
theorem Rows.centre (hR : Rows V d H) (o : ZFSet.IsOrdinal d)
    (hx : x ∈ d) (hF : Trim H x F) : Inside H (ZFSet.pair x F) x := by
  refine inside_pair.mpr ⟨hR.self hx, ?_⟩
  rintro ⟨y, hy, hyx⟩
  have hy' := hF.1 hy
  rcases hR.lower (o.isTransitive _ hx hy') hx hyx with rfl | h
  · exact ZFSet.mem_irrefl _ hy'
  exact ZFSet.mem_asymm hy' h

theorem Rows.common (hR : Rows V d H) (hd : d ∈ V) (o : ZFSet.IsOrdinal d)
    (hx : x ∈ d) {P : Set ZFSet.{u}} (hP : P.Finite) (hs : ∀ y ∈ P, y ∈ d) :
    ∃ F ∈ finSubsetsIn V d, Trim H x F ∧ ∀ y ∈ P, Agreement d H x y F := by
  induction P, hP using Set.Finite.induction_on with
  | empty =>
    exact ⟨∅, empty_mem_finSubsetsIn hd, ⟨ZFSet.empty_subset _, fun _ h ↦
      (ZFSet.notMem_empty _ h).elim⟩, fun _ h ↦ h.elim⟩
  | @insert y P _ _ ih =>
    obtain ⟨F, hF, ht, hf⟩ := ih fun z hz ↦ hs z (Set.mem_insert_of_mem _ hz)
    obtain ⟨G, hG, hg, hGx, hU, ha⟩ := hR.agree hx (hs _ (Set.mem_insert _ _))
    have hG' := (mem_finSubsetsIn hd).mpr ⟨hG, fun _ h ↦ o.isTransitive _ hx (hGx h), hg⟩
    refine ⟨F ∪ G, union_mem_finSubsetsIn hd hF hG', ⟨?_, ?_⟩, ?_⟩
    · exact fun _ h ↦ (ZFSet.mem_union.mp h).elim (ht.1 ·) (hGx ·)
    · exact fun z h ↦ (ZFSet.mem_union.mp h).elim (ht.2 z) (hU z)
    · intro z hz t htd hxt hn
      rcases Set.mem_insert_iff.mp hz with rfl | hz
      · apply ha t htd hxt
        rintro ⟨a, ha', hat⟩
        exact hn ⟨a, ZFSet.mem_union.mpr (.inr ha'), hat⟩
      apply hf z hz t htd hxt
      rintro ⟨a, ha', hat⟩
      exact hn ⟨a, ZFSet.mem_union.mpr (.inl ha'), hat⟩

end TopologyByExample.Forcing.DowCompacta
