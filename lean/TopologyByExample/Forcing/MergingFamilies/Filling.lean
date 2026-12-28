/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MergingFamilies.Iterand
public import TopologyByExample.Forcing.MergingFamilies.Real
public import TopologyByExample.Forcing.MergingFamilies.Reflect
public import TopologyByExample.Forcing.MergingFamilies.Tower
public import TopologyByExample.Forcing.PartitionForcing.Guess
import TopologyByExample.Forcing.ProperIteration.CH
import TopologyByExample.Forcing.ProperIteration.Stages

/-!
# Filling pointed families by iteration

A closed stage guesses the entire list of closed sets, and the trace
of the points makes this a pointed family there. The continuum
hypothesis at that stage supplies a point family respecting all the
listed sets. The tree order therefore adds the required real.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller

/-- The real added at a successful guess is almost contained in every
neighbourhood of every listed closed set. -/
theorem Selected.fills {N : CTM.{u}} {T o v H : ZFSet.{u}}
    (hs : Selected N.carrier o v H) (hCH : CHIn N.carrier)
    (h : IsPointed N.carrier T (listed o v)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (poset hs.1.merging) G) :
    ∃ B : Set ℕ, Real (N.extend _ hG).carrier B ∧ B.Infinite ∧
      ∀ a : Set (ℕ × ℕ), st a ∈ listed o v → ∀ n, ∃ m, ∀ k ∈ B, m ≤ k → (n, k) ∈ a := by
  obtain ⟨J, hJ, hres⟩ := h.exists_hasPoints hCH
  have hr : Respects o v H := hs.2 ⟨J, hJ.mem, hJ,
    fun α hα ↦ hres _ (mem_listed.mpr ⟨α, hα, rfl⟩)⟩
  refine ⟨realSet H G, realSet_mem hG,
    Set.infinite_of_forall_exists_gt fun m ↦ realSet_infinite hG (m + 1), ?_⟩
  intro a ha n
  have hA : Real N.carrier a := trans h.sets_mem ha
  have hn : Real N.carrier {k | (n, k) ∈ a} :=
    STerm.real (.setOf (Term.mem (.prodMk (.const n) (.ofDef (.var 0))) (.const hA)))
  obtain ⟨α, hα, he⟩ := mem_listed.mp ha
  have eq : a = traceOf v α := by rw [← rd_st.{u} a, he, rd_st]
  apply realSet_almost hG hn
  rw [eq]
  exact hr α hα n

open MillerReflect ProperIteration StageReflect TrivialAutomorphisms OCAZFC PartitionForcing
open SymmetricSystems (hered_prod aleph1_mem_hered)

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- A merging iterand at the limit stages in a set supporting the stationary book
suffices to fill every pointed family with `ω₁` listed closed sets. -/
theorem IsMerger.pointedFilledIn {I : Iterand M} {b U : ZFSet.{u}} (hI : IsMerger I b)
    (hb : GuessesAtClosedStages M.carrier b U) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hs : (full S).P ⊆ PartitionForcing.Small M.carrier)
    (hS : ∀ α ∈ aleph2In M.carrier, IsLimitOrdinal α → α ∈ U →
      SameStage S (I.spec aleph2In_mem isOrdinal_aleph2In) α)
    (hG : IsGeneric (full S) G) (hn : ¬ CHIn (finalModel hG).carrier) :
    PointedFilledIn (finalModel hG).carrier := by
  intro v hv T h
  have h1 : aleph1In (finalModel hG).carrier = aleph1In M.carrier :=
    iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  rw [h1] at h ⊢
  obtain ⟨_, hp, hpt⟩ := exists_pointed_test hG hAll hCH hn h
  obtain ⟨α, hα, hcb, hc, hfree, hread⟩ := hb.guess (hAll.aleph2CC hCH) hs hG
    (hered_prod aleph1_mem_hered omega_small) hv hp
  have hαM := trans (M := M.carrier) aleph2In_mem hα
  have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα) hαM hcb
  have hK := generic_upTo hG hα
  obtain ⟨w, hw, he, H, hH, hQ⟩ := hI.step hαM _ rfl hK
  have eq : listed (aleph1In M.carrier) v = listed (aleph1In M.carrier) w :=
    listed_congr fun z hz ↦ (hread z hz).trans (he z hz).symm
  obtain ⟨T', ht⟩ := hpt α hα hcb hc
    (eq.symm ▸ listed_mem (ground_stage hG hα aleph1In_mem) hw)
  rw [eq] at ht ⊢
  obtain ⟨F, hF, hsub⟩ := ProperIteration.exists_step hG hα
  have heval := I.eval_of_sameStage aleph2In_mem isOrdinal_aleph2In (hS α hα hl hfree) hα hK
  revert hF
  rw [heval.trans hQ]
  intro hF hsub
  obtain ⟨B, hB, hi, h⟩ := hH.fills (ProperIteration.csIter_ch S hCH hAll hα hK) ht hF
  exact ⟨B, hsub hB, hi, h⟩

end TopologyByExample.Forcing.MergeTree
