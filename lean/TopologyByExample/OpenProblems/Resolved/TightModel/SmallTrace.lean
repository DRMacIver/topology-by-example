/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Order

/-!
# Coverage of positive traces at the limit

The finite loss along a branch absorbs an earlier bound into a later
one. The same proof allows a fixed finite set of extra ordinals, in
particular the height to be inserted at a stationary master.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open CoherentTree SouslinPair PPointLimit PartitionTight

namespace BranchLadder

variable (B : BranchLadder V)
  {s t d r i j p q a b x y z w u v e f α β γ δ : ZFSet.{u}}

/-- When a bound is replaced by a later one, only finitely many points
need to be excepted. -/
theorem loss (hs : s ∈ B.T) (ht : t ∈ B.T) (hst : s ⊆ t) :
    ∃ f ∈ b3FinSubsetsIn V (aleph1In V), ∀ i ∈ aleph1In V,
      ZFSet.pair s i ∈ B.A → i ∈ f ∨ ZFSet.pair t i ∈ B.A := by
  have hf := B.inc s hs t ht hst
  obtain ⟨f, hv, -, he⟩ := CohenSymmetry.realise_finite (M := V) hf fun _ h ↦
    trans aleph1In_mem h.1
  have hm : f ∈ b3FinSubsetsIn V (aleph1In V) := (mem_finSubsetsIn_iff aleph1In_mem).mpr
    ⟨fun i hi ↦ ((he i).mp hi).1, hf.subset fun i hi ↦ (he i).mp hi⟩
  exact ⟨_, hm, fun i hi h ↦ or_iff_not_imp_right.mpr fun hn ↦ (he _).mpr ⟨hi, h, hn⟩⟩

/-- The empty positive trace is small. -/
theorem vacuous (h : ∀ x ∈ q, x ∉ B.X) : B.Small q :=
  fun t ht ↦ ⟨t, ht, fun _ h ↦ h, ∅, empty_fin aleph1In_mem,
    fun _ _ _ _ hx hq ↦ (h _ hq hx).elim⟩

/-- Every condition satisfies the smallness clause, even if it has no
positive entries. -/
theorem small (hp : p ∈ B.poset.P) : B.Small p := by
  by_cases h : ∃ x ∈ p, x ∈ B.X
  · obtain ⟨x, hx, hy⟩ := h
    exact (B.table.positive hy).mp ((B.table.forcing.mem_conds.mp hp).2.2.2 x hx)
  exact B.vacuous fun x hx hy ↦ h ⟨x, hx, hy⟩

/-- Finitely many extra ordinals preserve smallness. -/
theorem add_finite (hp : B.Small p) (he : e ∈ b3FinSubsetsIn V (aleph1In V))
    (h : ∀ s i, ZFSet.pair s i ∈ q → i ∈ e) : B.Small (p ∪ q) := by
  intro s hs
  obtain ⟨d, hd, hsd, f, hf, hc⟩ := hp s hs
  refine ⟨d, hd, hsd, _, fin_union aleph1In_mem hf he, ?_⟩
  intro t ht i hi hx hq htd
  rcases ZFSet.mem_union.mp hq with h' | h'
  · exact (hc t ht i hi hx h' htd).imp_left fun h ↦ ZFSet.mem_union.mpr (.inl h)
  exact .inl (ZFSet.mem_union.mpr (.inr (h t i h')))

/-- The positives read through u are covered by one earlier condition
and the bound at u. -/
def Limited (u q : ZFSet.{u}) : Prop :=
  ∃ p ∈ B.poset.P, ∀ s ∈ B.T, ∀ i ∈ aleph1In V, ZFSet.pair s i ∈ B.X →
    ZFSet.pair s i ∈ q → Match s u → ZFSet.pair s i ∈ p ∨ ZFSet.pair u i ∈ B.A

/-- A finite loss suffices at a later reading node d. -/
theorem limited_cover (hu : u ∈ B.T) (ht : t ∈ B.T) (hut : u ⊆ t) (h : B.Limited u q) :
    ∃ d ∈ B.T, t ⊆ d ∧ ∃ e ∈ b3FinSubsetsIn V (aleph1In V), B.Covered q d e := by
  obtain ⟨p, hp, h⟩ := h
  obtain ⟨d, hd, htd, e, he, hc⟩ := B.small hp t ht
  have hud : u ⊆ d := fun _ h ↦ htd (hut h)
  obtain ⟨f, hf, hl⟩ := B.loss hu hd hud
  refine ⟨_, hd, htd, _, fin_union aleph1In_mem he hf, ?_⟩
  intro s hs i hi hx hq hsd
  rcases h s hs i hi hx hq (B.shorten hs hu hd hud hsd) with h' | h'
  · exact (hc s hs i hi hx h' hsd).imp_left fun h ↦ ZFSet.mem_union.mpr (.inl h)
  exact (hl i hi h').imp_left fun h ↦ ZFSet.mem_union.mpr (.inr h)

/-- One test per branch at height γ, using only its initial segment of height δ. -/
def BranchTest (δ t q : ZFSet.{u}) : Prop :=
  ∃ u ∈ level B.T δ, u ⊆ t ∧ B.Limited u q

/-- The branch tests are internal. -/
theorem branch_def (hδ : δ ∈ aleph1In V) : Definable2 V (B.BranchTest δ) := by
  have hL := level_mem B.tree hδ
  have ht := B.tree
  have ha := B.graph
  have hx := B.points
  have hp := B.poset.P_mem
  have ho : aleph1In V ∈ V := aleph1In_mem
  unfold BranchTest Limited Match
  zfdef

/-- Testing at all nodes of a single level implies dense coverage. -/
theorem small_of_level (hγ : γ ∈ aleph1In V)
    (h : ∀ t ∈ level B.T γ, ∃ b, q ⊆ b ∧ B.BranchTest δ t b) : B.Small q := by
  intro s hs
  obtain ⟨t, ht, y, hy, hsy, hty⟩ := B.table.compare_level B.souslin hγ hs
  obtain ⟨b, hqb, u, hu, hut, p, hp, hl⟩ := h t ht
  have hl' : B.Limited u q :=
    ⟨p, hp, fun s hs i hi hx hq ↦ hl s hs i hi hx (hqb hq)⟩
  obtain ⟨d, hd, hyd, h⟩ := B.limited_cover (ZFSet.mem_sep.mp hu).1 hy
    (fun _ h ↦ hty (hut h)) hl'
  exact ⟨_, hd, fun _ h ↦ hyd (hsy h), h⟩

end BranchLadder

end TopologyByExample.Forcing.TreePromises
