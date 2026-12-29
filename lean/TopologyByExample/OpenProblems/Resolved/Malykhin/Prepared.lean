/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Schedule
public import TopologyByExample.OpenProblems.Resolved.Malykhin.TraceGuess
public import TopologyByExample.OpenProblems.Resolved.Malykhin.TraceReflect
public import TopologyByExample.OpenProblems.Resolved.Malykhin.TraceLists

/-!
# A stage at which the ideal and the requirements agree

A diamond guess at a suitable closed stage lists precisely the ideal of
that stage. Reflection provides the witnesses for splitting sets and
covering relations. Enumerate them so that each old requirement is met
by every sufficiently late row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

open Book IndependentSplitting

/-- The rows of a table are sets from a specified family. -/
def Rows (L O D : ZFSet.{u}) : Prop :=
  ∀ η ∈ O, ∃ d ∈ D, ∀ k ∈ ZFSet.omega, k ∈ d ↔ ZFSet.pair η k ∈ L

/-- Every positive set meets all late rows in a positive set. -/
def Splitting (V : Set ZFSet.{u}) (I O L : ZFSet.{u}) : Prop :=
  ∀ X ∈ V, Positive I (· ∈ X) → ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η →
    Positive I fun k ↦ k ∈ X ∧ ZFSet.pair η k ∈ L

/-- Over each large relation all tails of each sufficiently late row
give positive sets of first coordinates. -/
def Covering (V : Set ZFSet.{u}) (I O L f : ZFSet.{u}) : Prop :=
  ∀ R ∈ V, (Large f fun a b ↦ ZFSet.pair a b ∈ R) →
    ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → ∀ m ∈ ZFSet.omega,
      Positive I fun a ↦ ∃ b ∈ ZFSet.omega, m ∈ b ∧ ZFSet.pair η b ∈ L ∧
        ZFSet.pair a b ∈ R

/-- The requirements and order available in the chosen earlier extension. -/
def Ready (V : Set ZFSet.{u}) [TransitiveModel V] (O R D C f : ZFSet.{u}) : Prop :=
  f ∈ V ∧ ∃ I ∈ V, IdealIn V I ∧ (∃ e ∈ V, Avoid.IsCopy (assignments V I) R O e) ∧
    (∃ L ∈ V, Rows L O D ∧ Splitting V I O L) ∧
    ∃ T ∈ V, Rows T O C ∧ Covering V I O T f

/-- One finite support iteration assigns an appropriate filter-Laver
stage to every putative obstruction in the final extension. -/
theorem exists_prepared (M : CTM.{u}) (hGCH : GCHIn M.carrier) (hD : DiamondStatIn M.carrier) :
    ∃ (B : Book M) (raw : ZFSet.{u}), Follows B raw ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
        ∀ I ∈ St hG B.index_top, ∀ D ∈ St hG B.index_top, ∀ C ∈ St hG B.index_top,
          ∀ f ∈ St hG B.index_top, ObstructionIn (St hG B.index_top) I D C f →
            ∃ α, ∃ hα : α ∈ aleph2In M.carrier,
              Ready (St hG (B.index_lt hα)) (aleph1In M.carrier) (B.rel hα (B.res G α)) D C f := by
  obtain ⟨raw, hr, hrf, guess⟩ := exists_guesses M hGCH hD
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨B, hb⟩ := exists_follows hCH hr hrf
  refine ⟨B, raw, hb, fun G hG I hI D hd C hc f hf h ↦ ?_⟩
  obtain ⟨P, hP, hcl⟩ := reflect hGCH hG hI hd hc hf h
  obtain ⟨α, hα, hcb, hp, hid⟩ := guess B G hG I hI h.1.1 (h.1.2.2.1 _ ZFSet.omega_zero) P hP
  obtain ⟨hfa, J, hj, D₀, hD₀, C₀, hC₀, ht, hds, hcs, hji, htest, hsplit, hcov⟩ :=
    hcl α hα hcb hp
  have hk := res_gen hG (B.index_lt hα)
  have hfit := hb α hα _ hk
  refine ⟨α, hα, hfa, J, hj, hji, hfit.actual hj ⟨hji, htest, ?_⟩, ?_, ?_⟩
  · intro X hX
    obtain ⟨hx, hs⟩ := (mem_powersetIn omega_mem).mp hX
    exact (ht X hx hs).symm.trans (hid X hx hs)
  · obtain ⟨h1, hch⟩ := FSBook.stage_ch M B.mem B.func hCH hα hk
    obtain ⟨L, hL, hrow, hs⟩ := split_list hch hj hD₀ hsplit
    rw [h1] at hrow hs
    refine ⟨L, hL, fun η hη ↦ ?_, hs⟩
    obtain ⟨d, hd', hd''⟩ := hrow η hη
    exact ⟨d, hds hd', hd''⟩
  · obtain ⟨h1, hch⟩ := FSBook.stage_ch M B.mem B.func hCH hα hk
    obtain ⟨L, hL, hrow, hs⟩ := cover_list hch hj hC₀ hfa hcov
    rw [h1] at hrow hs
    refine ⟨L, hL, fun η hη ↦ ?_, hs⟩
    obtain ⟨c, hc', hc''⟩ := hrow η hη
    exact ⟨c, hcs hc', hc''⟩

end TopologyByExample.Forcing.Malykhin
