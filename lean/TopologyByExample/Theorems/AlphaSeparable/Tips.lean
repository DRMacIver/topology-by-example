/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSeparable.Amalgamation
public import TopologyByExample.Theorems.AlphaFibres.Tips
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Spaces.PsiPartitions

/-!
# Separable closures in the compactified Ψ-space

At a tip in the closure of a countable set, either the tip belongs
to the set or some natural point of the set lies on its trace.
This simple observation relates separable fibres to the requests
that determined the transversals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology OnePoint

namespace TopologyByExample.Alpha.Transversal

open PsiPartitions PsiSpace SelectionPrinciples

private theorem tip_in_closure {I : Type} (A : Data I) {D : Set A.compactum}
    (i : I) (h : A.compactTip i ∈ closure D) (hn : A.compactTip i ∉ D) :
    ∃ p ∈ A.trace i, ↑(A.pt p) ∈ D := by
  let a : range A.trace := ⟨_, mem_range_self i⟩
  have ho := isOpenEmbedding_coe.isOpenMap _ (isOpen_basic a ∅)
  obtain ⟨_, ⟨y, hy, rfl⟩, hd⟩ :=
    mem_closure_iff.mp h _ ho (mem_image_of_mem _ (mem_basic a _))
  cases y with
  | point b =>
    have he := inr_mem_basic_iff.mp hy
    subst b
    exact (hn hd).elim
  | nat p => exact ⟨p, (inl_mem_basic_iff.mp hy).1, hd⟩

private theorem off_closed {I : Type} (A : Data I) {H D : Set A.compactum}
    (hh : IsClosed H) (hd : D ⊆ H) (i : I) (hi : A.compactTip i ∉ H) :
    ({p | ↑(A.pt p) ∈ D} ∩ A.trace i).Finite := by
  have h := A.isOpen_iff.mp (hh.isOpen_compl.preimage continuous_coe) i hi
  exact h.subset fun _ hp ↦ ⟨hp.2, fun hn ↦ hn (hd hp.1)⟩

variable {T : Set Bits} {c : T → ℕ → ℕ}

private theorem bad_tips (D : Set (system c).compactum) (hd : D.Countable) :
    {x : T | ∃ n, (system c).compactTip (.inr (n, x)) ∈ D}.Countable := by
  apply countable_iUnion (fun n : ℕ ↦ hd.preimage
    (show Injective fun x : T ↦ (system c).compactTip (.inr (n, x)) from
      fun _ _ he ↦ (Prod.mk.inj (Sum.inr.inj ((system c).compactTip_injective he))).2)) |>.mono
  exact fun _ h ↦ mem_iUnion.mpr h

/-- For each separable closed set, deleting exactly its tips produces
only countably many exceptional surviving transversals. -/
theorem separable (hc : Simultaneous node c) {H D : Set (system c).compactum}
    (hh : IsClosed H) (hd : D.Countable) (hs : D ⊆ H) (hh' : H ⊆ closure D) :
    (lost ((system c).compactTip ⁻¹' H)ᶜ).Countable := by
  let M := {p | ↑((system c).pt p) ∈ D}
  apply ((bad_tips D hd).union (hc M)).mono
  rintro x ⟨hx, hi⟩
  refine or_iff_not_imp_left.mpr fun hn ↦ ⟨hi.mono ?_, ?_⟩
  · intro n h
    have ht : (system c).compactTip (.inr (n, x)) ∈ H := not_not.mp h
    obtain ⟨_, ⟨⟨m, rfl⟩, -⟩, hm⟩ := tip_in_closure (system c) (.inr (n, x))
      (hh' ht) (fun h ↦ hn ⟨n, h⟩)
    exact ⟨m, hm⟩
  exact finite_hits x M (off_closed (system c) hh hs (.inl x) hx)

/-- The subfamily test at infinity succeeds for every such deletion. -/
theorem after_deletion (hq : QN T) (hc : Simultaneous node c)
    {L : Set (T ⊕ ℕ × T)} (hl : (lost L).Countable) :
    Space .one (OnePoint (PsiSpace ((system c).trace '' L))) := by
  let A := (system c).trace '' L
  apply (Psi.space_iff_selects ((system c).image_almostDisjoint L)
    (Orthogonal.converges_iff A)).mpr
  intro s hs _
  obtain ⟨B, hb, hf, ht⟩ := amalgamate hq hc hl s fun j i hi ↦
    (Orthogonal.converges_iff A _).mp (hs j).2.2 _ (mem_image_of_mem _ hi)
  refine ⟨B, hb, to_countable _, fun h ↦ (hs 0).2.1 (.of_sdiff (hf 0) h),
    (Orthogonal.converges_iff A _).mpr ?_, hf⟩
  rintro _ ⟨i, hi, rfl⟩
  exact ht i hi

end TopologyByExample.Alpha.Transversal
