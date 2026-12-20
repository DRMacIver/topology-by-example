/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.Theorems.TinyBundle033
import TopologyByExample.Theorems.TinyBundle047
import TopologyByExample.Theorems.Connectedness

/-!
# Novák numbers of the square of the remainder

Every nonempty Gδ in the square contains a product of nonempty Gδ sets
and therefore has interior. Countably many nowhere dense sets cannot have
dense union. The upper bound on the remainder comes from singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RemainderNovakCover

open Solutions.TbeOp2653 ClopenPatterns

private abbrev R := BetaNatRemainder

private instance : CompactSpace R := remainderHomeomorph.symm.compactSpace
private instance : Nonempty R := ⟨remainderHomeomorph.symm (Classical.arbitrary _)⟩
private theorem perfectOfOpen {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [PerfectSpace Y] {f : X → Y} (hf : IsOpenMap f) : PerfectSpace X := by
  rw [perfectSpace_iff_forall_not_isolated]
  intro x
  constructor
  rw [ne_eq, ← isOpen_singleton_iff_punctured_nhds]
  intro h
  exact not_isOpen_singleton (f x) (by simpa using hf _ h)

private instance : PerfectSpace R := perfectOfOpen remainderHomeomorph.isOpenMap
private instance : PerfectSpace (R × R) := perfectOfOpen isOpenMap_fst

private theorem square : NonemptyGdeltaInterior (R × R) := by
  have hr : NonemptyGdeltaInterior R :=
    NonemptyGdeltaInterior.of_homeomorph remainderHomeomorph
      StoneCechRemainder.nonemptyGdeltaInterior
  rintro A ha ⟨⟨x, y⟩, hm⟩
  obtain ⟨W, hw, rfl⟩ := ha.eq_iInter_nat
  choose U V hu hv hx hy hs using fun n =>
    isOpen_prod_iff.mp (hw n) x y (mem_iInter.mp hm n)
  obtain ⟨a, ha⟩ := hr _ (IsGδ.iInter_of_isOpen hu) ⟨x, mem_iInter.mpr hx⟩
  obtain ⟨b, hb⟩ := hr _ (IsGδ.iInter_of_isOpen hv) ⟨y, mem_iInter.mpr hy⟩
  refine ⟨(a, b), interior_maximal ?_ (isOpen_interior.prod isOpen_interior) ⟨ha, hb⟩⟩
  intro z hz
  exact mem_iInter.mpr fun n => hs n
    ⟨mem_iInter.mp (interior_subset hz.1) n, mem_iInter.mp (interior_subset hz.2) n⟩

private theorem denseOutside {X : Type} [TopologicalSpace X] {S : Set X}
    (h : IsNowhereDense S) : Dense (closure S)ᶜ := by
  rw [dense_iff_closure_eq, closure_compl, show interior (closure S) = ∅ from h, compl_empty]

private theorem weakLower {S : Set (Set (R × R))} (hn : ∀ s ∈ S, IsNowhereDense s)
    (hd : Dense (⋃₀ S)) : ℵ₁ ≤ #S := by
  by_contra! h
  have : Countable S := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp h)
  let U := fun s : S => (closure s.val)ᶜ
  have ho (s : S) : IsOpen (U s) := isClosed_closure.isOpen_compl
  have hg := dense_iInter_of_isOpen ho fun s => denseOutside (hn _ s.property)
  obtain ⟨x, hx, s, hs, hm⟩ := hd.inter_open_nonempty _ isOpen_interior
    (square _ (IsGδ.iInter_of_isOpen ho) hg.nonempty)
  exact (mem_iInter.mp (interior_subset hx) ⟨s, hs⟩) (subset_closure hm)

private theorem singletons (D : Set R) :
    ∃ F : Set (Set R), (∀ A ∈ F, IsNowhereDense A) ∧ ⋃₀ F = D ∧ #F = #D := by
  refine ⟨singleton '' D, ?_, by ext; simp, mk_image_eq_of_injOn _ _ singleton_injective.injOn⟩
  rintro _ ⟨x, _, rfl⟩
  rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_singleton]

private theorem smallDense : ∃ D : Set R, Dense D ∧ #D ≤ 𝔠 := by
  classical
  obtain ⟨B, hb, hc⟩ := StoneCechRemainder.weightAtMost_continuum
  let p (U : B) := Classical.epsilon fun x => x ∈ U.val
  have hd : Dense (range p) := by
    rw [dense_iff_inter_open]
    rintro V hv ⟨x, hx⟩
    obtain ⟨U, hu, hm, hs⟩ := hb.exists_subset_of_mem_open hx hv
    exact ⟨p ⟨U, hu⟩, hs (Classical.epsilon_spec (show U.Nonempty from ⟨x, hm⟩)),
      mem_range_self _⟩
  exact ⟨_, remainderHomeomorph.symm.surjective.denseRange.dense_image
    remainderHomeomorph.symm.continuous hd, mk_image_le.trans (mk_range_le.trans hc)⟩

/-- TBE-OP-3673 fails under CH since the weak Novák numbers cannot drop. -/
theorem weak (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ Opit1SetTheoretic.HartVanMillWeakNovakNumberPowersStrictDrop := by
  obtain ⟨D, hd, hc⟩ := smallDense
  obtain ⟨F, hf, he, hm⟩ := singletons D
  apply not_lt_of_ge
  refine le_trans (csInf_le' ⟨F, hf, he.symm ▸ hd, hm⟩) ?_
  refine (hc.trans_eq h).trans (le_csInf ?_ ?_)
  · refine ⟨_, range (fun x : R × R => ({x} : Set (R × R))), ?_, ?_, rfl⟩
    · rintro _ ⟨x, rfl⟩
      rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_singleton]
    · apply dense_univ.mono
      intro x _
      exact mem_sUnion.mpr ⟨{x}, mem_range_self x, rfl⟩
  · rintro _ ⟨S, hn, hd', rfl⟩
    exact weakLower hn hd'

end TopologyByExample.OpenProblems.Resolved.RemainderNovakCover
