/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basic
public import TopologyByExample.Forcing.Combinatorics.FiniteCover

/-!
# Testing compactness by maximal families

Consider maximal families `J` of internal subsets of `X` in which no finite subfamily
covers `X`. Compactness is equivalent to every such `J` leaving a point with no open
neighbourhood in `J`. To find the point, one can check neighbourhood conditions holding
outside finitely many members of `J`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X τ J : ZFSet.{u}}

/-- A sufficient condition for compactness using maximal families without finite subcovers. -/
theorem compact_of_maximal (hX : X ∈ M) (hτ : τ ∈ M) (hs : ∀ U ∈ τ, U ⊆ X)
    (h : ∀ J, FiniteCover.Maximal M X (powersetIn M X) J →
      ∃ y ∈ X, ∀ U ∈ τ, y ∈ U → U ∉ J) : Compact M X τ := by
  intro 𝒰 h𝒰 hc
  obtain ⟨h𝒰M, h𝒰s⟩ := (mem_powersetIn hτ).mp h𝒰
  have h𝒰p : 𝒰 ⊆ powersetIn M X :=
    fun U hU ↦ (mem_powersetIn hX).mpr ⟨trans h𝒰M hU, hs U (h𝒰s hU)⟩
  by_contra hn
  have havoid : ∀ F ∈ finSubsetsIn M (powersetIn M X), F ⊆ 𝒰 →
      ∃ x ∈ X, ∀ U ∈ F, x ∉ U := by
    intro F hF hFs
    by_contra! h
    exact hn ⟨F, mem_finSubsetsIn_of_finite h𝒰M
      (finite_of_mem_finSubsetsIn (powersetIn_mem hX) hF) hFs, h⟩
  obtain ⟨J, hj, ha⟩ := FiniteCover.exists_maximal hX (powersetIn_mem hX) h𝒰M h𝒰p havoid
  obtain ⟨y, hy, he⟩ := h J hj
  obtain ⟨U, hU, hyU⟩ := hc y hy
  exact he U (h𝒰s hU) hyU (ha hU)

/-- In a compact space the open members of a maximal noncovering family omit a point. -/
theorem compact_iff_maximal (hX : X ∈ M) (hτ : τ ∈ M) (hs : ∀ U ∈ τ, U ⊆ X) :
    Compact M X τ ↔ ∀ J, FiniteCover.Maximal M X (powersetIn M X) J →
      ∃ y ∈ X, ∀ U ∈ τ, y ∈ U → U ∉ J := by
  refine ⟨fun hc J hj ↦ ?_, compact_of_maximal hX hτ hs⟩
  by_contra! h
  have h𝒰 := inter_mem hτ hj.mem
  have hcov : Covers X (τ ∩ J) := by
    intro y hy
    obtain ⟨U, hU, hyU, hUJ⟩ := h y hy
    exact ⟨U, ZFSet.mem_inter.mpr ⟨hU, hUJ⟩, hyU⟩
  obtain ⟨F, hF, he⟩ := hc _ ((mem_powersetIn hτ).mpr
    ⟨h𝒰, fun _ hU ↦ (ZFSet.mem_inter.mp hU).1⟩) hcov
  have hFs : F ⊆ J := fun _ hU ↦ (ZFSet.mem_inter.mp (subset_of_mem_finSubsetsIn h𝒰 hF hU)).2
  obtain ⟨z, hz, hn⟩ := hj.avoids F (mem_finSubsetsIn_of_finite (powersetIn_mem hX)
    (finite_of_mem_finSubsetsIn h𝒰 hF) (fun _ hU ↦ hj.sub (hFs hU))) hFs
  obtain ⟨U, hU, hzU⟩ := he z hz
  exact hn U hU hzU

/-- `P` holds away from finitely many members of `J`. -/
def Outside (M : Set ZFSet.{u}) [TransitiveModel M] (X J : ZFSet.{u}) (P : ZFSet.{u} → Prop) :
    Prop :=
  ∃ F ∈ finSubsetsIn M (powersetIn M X), F ⊆ J ∧ ∀ z ∈ X, (∀ U ∈ F, z ∉ U) → P z

/-- Finitely many conditions holding away from finitely many sets can be used together. -/
theorem outside_finite (hX : X ∈ M) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    {S : Set ZFSet.{u}} (hS : S.Finite) (h : ∀ i ∈ S, Outside M X J (P i)) :
    Outside M X J (fun z ↦ ∀ i ∈ S, P i z) := by
  induction S, hS using Set.Finite.induction_on with
  | empty =>
    exact ⟨∅, empty_mem_finSubsetsIn (powersetIn_mem hX), ZFSet.empty_subset J,
      fun _ _ _ _ h ↦ (Set.notMem_empty _ h).elim⟩
  | @insert i S _ _ ih =>
    obtain ⟨F, hF, hFs, hf⟩ := h i (Set.mem_insert _ _)
    obtain ⟨G, hG, hGs, hg⟩ := ih fun j hj ↦ h j (Set.mem_insert_of_mem _ hj)
    refine ⟨F ∪ G, union_mem_finSubsetsIn (powersetIn_mem hX) hF hG,
      fun _ hU ↦ (ZFSet.mem_union.mp hU).elim (hFs ·) (hGs ·), fun z hz he j hj ↦ ?_⟩
    rcases Set.mem_insert_iff.mp hj with rfl | hj
    · exact hf z hz fun U hU ↦ he U (ZFSet.mem_union.mpr (.inl hU))
    · exact hg z hz (fun U hU ↦ he U (ZFSet.mem_union.mpr (.inr hU))) j hj

/-- A set covering all points satisfying the condition cannot also be in the family. -/
theorem Outside.not_mem {P : ZFSet.{u} → Prop} {U : ZFSet.{u}} (hp : Outside M X J P)
    (hX : X ∈ M) (hj : FiniteCover.Maximal M X (powersetIn M X) J)
    (he : ∀ z ∈ X, P z → z ∈ U) : U ∉ J := by
  intro hUJ
  obtain ⟨G, hG, hGs, hg⟩ := hp
  obtain ⟨z, hz, hn⟩ := hj.avoids _
    (insert_mem_finSubsetsIn (powersetIn_mem hX) (hj.sub hUJ) hG) fun _ h ↦
      (ZFSet.mem_insert_iff.mp h).elim (· ▸ hUJ) (hGs ·)
  exact hn U (ZFSet.mem_insert_iff.mpr (.inl rfl)) (he z hz (hg z hz fun V hV ↦
    hn V (ZFSet.mem_insert_iff.mpr (.inr hV))))

end TopologyByExample.Forcing.Internal
