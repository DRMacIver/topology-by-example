/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Transfer
public import TopologyByExample.Forcing.UniformisingRows.ProductMartin
import TopologyByExample.Forcing.Sacks.Luzin
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Layer029
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# Testing a countable colouring for centredness

A proposed order on the width must admit a colouring by natural numbers with centred fibres.
Once a colouring belongs to an intermediate extension it witnesses the same test there. To
transfer the test to a copy of a σ-centred order, colour each point by the index of a centred
piece containing its image under the projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel

/-- The order is a preorder with largest element zero and admits a colouring into centred pieces.
The parameter `w` is interpreted as the set of natural numbers. -/
def Centred (N : Set ZFSet.{u}) (w W R : ZFSet.{u}) : Prop :=
  (∀ x ∈ W, ZFSet.pair x x ∈ R) ∧
  (∀ x ∈ W, ∀ e ∈ W, e = ∅ → ZFSet.pair x e ∈ R) ∧
  (∀ x ∈ W, ∀ y ∈ W, ∀ z ∈ W, ZFSet.pair x y ∈ R → ZFSet.pair y z ∈ R →
    ZFSet.pair x z ∈ R) ∧
  ∃ f ∈ N, ZFSet.IsFunc W w f ∧
    ∀ F ∈ N, F ⊆ W → ∀ g ∈ N, ∀ k ∈ w, IsInjection F k g →
      ∀ n ∈ w, (∀ x ∈ F, ZFSet.pair x n ∈ f) →
        ∃ z ∈ W, ∀ x ∈ F, ZFSet.pair z x ∈ R

/-- The colouring, a finite set and a witness of its finiteness are the three
unbounded quantifiers in the test. -/
theorem centred_formula :
    PureFormula.{u} (fun N ρ ↦ Centred N (ρ 3) (ρ 2) (ρ 1)) := by
  have hr := PureDelta0.ball.{u} 2 (PureDelta0.pair_mem 0 0 2)
  have ht := PureDelta0.ball.{u} 2 (PureDelta0.ball 3 ((PureDelta0.isEmpty 0).imp
    (PureDelta0.pair_mem 1 0 3)))
  have hl := PureDelta0.ball.{u} 2 (PureDelta0.ball 3 (PureDelta0.ball 4
    ((PureDelta0.pair_mem 2 1 4).imp ((PureDelta0.pair_mem 1 0 4).imp
      (PureDelta0.pair_mem 2 0 4)))))
  -- In the body indexed by n, the environment is n, k, g, F, f, _, R, W, w.
  have hc := PureDelta0.ball.{u} 6 ((PureDelta0.isInjection 2 0 1).imp
    (PureDelta0.ball 7 ((PureDelta0.ball 3 (PureDelta0.pair_mem 0 1 5)).imp
      (PureDelta0.bex 7 (PureDelta0.ball 4 (PureDelta0.pair_mem 1 0 8))))))
  have hf := (PureDelta0.isFunc.{u} 3 4 0).toPureFormula.and
    ((PureDelta0.subset 0 4).toPureFormula.imp hc.toPureFormula.all).all
  exact hr.toPureFormula.and (ht.toPureFormula.and (hl.toPureFormula.and hf.ex))

variable {N : Set ZFSet.{u}} [TransitiveModel N] {W : ZFSet.{u}}

theorem Centred.sigma {Q : ForcingPoset N}
    (h : Centred N ZFSet.omega Q.P Q.le) : IsSigmaCentredIn N Q := by
  obtain ⟨f, hf, hff, hfc⟩ := h.2.2.2
  refine nsvIsSigmaCentredIn.isSigmaCentredIn ⟨f, hf, hff, fun n hn F hF ↦ ?_⟩
  obtain ⟨hFN, hs, hi⟩ := (mem_nsvFinSubsetsIn Q.P_mem).mp hF
  obtain ⟨k, hk, g, hg, hgi⟩ := (isFiniteIn_iff_exists_hasInjectionIn_omega hFN).mp hi
  exact hfc F hFN hs g hg k hk hgi n hn

/-- Colour a pullback by choosing a centred piece containing the image. -/
theorem pulls_centred (hW : W ∈ N) :
    Pulls N W (Centred N ZFSet.omega W) (IsSigmaCentredIn N) := by
  intro Q hQ R π hπ hπf hπ0 hπs hr
  have ha := pulls_accept Q (isSigmaCentredIn_implies_hasCCC Q hQ) R π hπ hπf hπ0 hπs hr
  refine ⟨ha.1, ha.2.1, ha.2.2.1, ?_⟩
  have hpf := isFunction_of_isFunc hπf
  have hpp {x} (hx : x ∈ W) : ZFSet.pair x (apply π x) ∈ π :=
    pair_apply_mem hpf ((dom_eq_of_isFunc hπf).symm ▸ hx)
  obtain ⟨S, hS, ⟨i, hi, hif, hii⟩, hc, ht⟩ := hQ
  let D (x n : ZFSet.{u}) := ∃ C ∈ S, ZFSet.pair C n ∈ i ∧ ∃ p ∈ C, ZFSet.pair x p ∈ π
  have hd : Definable2 N D := by zfdef
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hW omega_mem hd fun x hx ↦ by
    obtain ⟨C, hC, hp⟩ := ht _ (apply_mem_codomain hπf hx)
    obtain ⟨n, hn, -⟩ := hif.2 C hC
    exact ⟨n, (ZFSet.pair_mem_prod.mp (hif.1 hn)).2, C, hC, hn, _, hp, hpp hx⟩
  refine ⟨f, hf, hff, fun F hF hFW g hg k hk hgi n hn hfn ↦ ?_⟩
  have piece {x} (hx : x ∈ F) : ∃ C ∈ S, ZFSet.pair C n ∈ i ∧ apply π x ∈ C := by
    obtain ⟨C, hC, hi, p, hp, hxp⟩ := hfs x (hFW hx)
    exact ⟨C, hC, apply_eq_of_mem (isFunction_of_isFunc hff) (hfn x hx) ▸ hi,
      (apply_eq_of_mem hpf hxp).symm ▸ hp⟩
  rcases ZFSet.eq_empty_or_nonempty F with h | ⟨x, hx⟩
  · obtain ⟨z, hz, -⟩ := hπs _ Q.one_mem_P
    exact ⟨z, hz, fun y hy ↦ (ZFSet.notMem_empty _ (h ▸ hy)).elim⟩
  obtain ⟨C, hC, hCn, -⟩ := piece hx
  let B := ZFSet.sep (fun p ↦ ∃ y ∈ F, ZFSet.pair y p ∈ π) Q.P
  have hB : B ∈ N := sep_mem_of_definable (by zfdef) Q.P_mem
  have hBC : B ⊆ C := by
    intro p hp
    obtain ⟨-, y, hy, hyp⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨C', hC', hC'n, hp'⟩ := piece hy
    rw [hii C hC C' hC' n hn hCn hC'n, ← apply_eq_of_mem hpf hyp]
    exact hp'
  have hBF : HasInjectionIn N B F :=
    hasInjectionIn_of_uniqueCode hB hF (R := fun p x ↦ ZFSet.pair x p ∈ π)
      (by zfdef) (fun _ hp ↦ (ZFSet.mem_sep.mp hp).2)
      fun _ _ _ _ _ _ h1 h2 ↦ hpf.2 _ _ _ h1 h2
  have hb := (isFiniteIn_iff_exists_hasInjectionIn_omega hB).mpr ⟨k, hk,
    hasInjectionIn_trans hB hF (trans omega_mem hk) hBF ⟨g, hg, hgi⟩⟩
  obtain ⟨p, hp, hle⟩ := (hc C hC).2 B hB hBC hb
  obtain ⟨z, hz, rfl⟩ := hπs p hp
  exact ⟨z, hz, fun y hy ↦ (hr z hz y (hFW hy)).mpr (hle _ (ZFSet.mem_sep.mpr
    ⟨apply_mem_codomain hπf (hFW hy), y, hy, hpp (hFW hy)⟩))⟩

end TopologyByExample.Forcing.Tall
