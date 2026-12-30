/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Lists
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Finite roots for the decisions above a node

At a node of width bound b, first remove all numbers below b from the
possible lists. The remainders are Schreier blocks. Choose a root for
these blocks and put the initial b numbers back into the root. This
gives a finite set of size at most twice the width, outside of which
the entries of arbitrarily late lists can be made arbitrarily large.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel PartitionForcing Hechler

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D S s Z w t r a b : ZFSet.{u}}

theorem size_union_le (a b : ZFSet.{u}) : size (a ∪ b) ≤ size a + size b := by
  have he : {x | x ∈ a ∪ b} = {x | x ∈ a} ∪ {x | x ∈ b} := by
    ext x
    exact ZFSet.mem_union
  exact (he.symm ▸ Set.encard_union_le {x | x ∈ a} {x | x ∈ b} :
    Set.encard {x | x ∈ a ∪ b} ≤ _)

theorem blocks_above (h : Blocks D) (ha : a ⊆ ZFSet.omega) (hb : b ∈ ZFSet.omega)
    (hw : size a ≤ size b) (he : ∀ i ∈ a, b ⊆ i) : a ∈ D := by
  refine (h a).mpr ⟨ha, Set.encard_lt_top_iff.mp
    (hw.trans_lt (finite_of_mem_omega hb).encard_lt_top),
    fun i hi ↦ hw.trans (size_mono (he i hi))⟩

/-- A finite set outside of which arbitrarily late decisions escape. -/
def Root (M : Set ZFSet.{u}) [TransitiveModel M] (Z w S t r : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧ ∃ a ∈ powersetIn M ZFSet.omega,
    Label M Z w S t k a ∧ r ⊆ a ∪ apply w (dom t) ∧ ∀ i ∈ a, i ∉ r → m ∈ i

theorem Root.bound (hr : Root M Z w S t r) :
    size r ≤ size (apply w (dom t)) + size (apply w (dom t)) := by
  obtain ⟨_, -, -, a, -, ⟨-, _, -, -, hi, -⟩, hs, -⟩ := hr _ ZFSet.omega_zero
  exact (size_mono hs).trans ((size_union_le _ _).trans
    (add_le_add_left (size_le_of_injection hi) _))

theorem root_at (h : Blocks D) (hS : IsLaverTree M S) (hs : IsLaverStem S s)
    (hw : w ∈ omegaFunsIn M) (hl : ReadsLists M Z w S s)
    (ht : t ∈ S) (hst : s ⊆ t) : ∃ r ∈ powersetIn M ZFSet.omega, Root M Z w S t r := by
  let b := apply w (dom t)
  have hb : b ∈ ZFSet.omega := apply_mem_codomain (mem_omegaFunsIn.mp hw).2
    (finSeqs_dom_mem_omega (hS.2.1 ht))
  let P (k p : ZFSet.{u}) := ∃ a ∈ powersetIn M ZFSet.omega, Label M Z w S t k a ∧ p = a \ b
  have hp : Often fun k ↦ ∃ p ∈ D, P k p := by
    intro m hm
    obtain ⟨k, hk, hmk, hkt⟩ := hs.2.2 _ ht hst m hm
    obtain ⟨a, ha, hl⟩ := hl t ht hst k hk hkt
    refine ⟨k, hk, hmk, a \ b, ?_, a, ha, hl, rfl⟩
    obtain ⟨_, -, -, hi, -⟩ := hl.2
    have haw := ((mem_powersetIn omega_mem).mp ha).2
    have hsub : a \ b ⊆ a := fun _ hi ↦ (ZFSet.mem_sdiff.mp hi).1
    refine blocks_above h (fun _ hi ↦ haw (hsub hi)) hb
      ((size_mono hsub).trans (size_le_of_injection hi)) ?_
    exact fun _ hi ↦ omega_subset_of_not_mem (haw (hsub hi)) hb (ZFSet.mem_sdiff.mp hi).2
  obtain ⟨p, hp, hroot⟩ := h.root hp
  obtain ⟨hpw, hpf, -⟩ := (h p).mp hp
  have hwM : ZFSet.omega.{u} ∈ M := omega_mem
  have hpM := mem_of_mem_finSubsetsIn hwM (mem_finSubsetsIn_of_finite hwM hpf hpw)
  refine ⟨p ∪ b, (mem_powersetIn hwM).mpr ⟨union_mem hpM (trans hwM hb), ?_⟩, ?_⟩
  · intro i hi
    exact (ZFSet.mem_union.mp hi).elim (fun h ↦ hpw h)
      (fun h ↦ isOrdinal_omega.isTransitive.mem_trans h hb)
  intro m hm
  obtain ⟨k, hk, he, _, _, ⟨a, ha, hla, rfl⟩, hpa, hlate⟩ := hroot m hm
  refine ⟨k, hk, he, a, ha, hla, fun i hi ↦ ?_, fun i hi hn ↦ ?_⟩
  · exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hi).imp
      (fun h ↦ (ZFSet.mem_sdiff.mp (hpa h)).1) id)
  exact hlate i (ZFSet.mem_sdiff.mpr ⟨hi, fun h ↦ hn (ZFSet.mem_union.mpr (.inr h))⟩)
    fun h ↦ hn (ZFSet.mem_union.mpr (.inl h))

/-- Choose all roots in the ground model at once. -/
theorem roots (h : Blocks D) (hS : IsLaverTree M S) (hs : IsLaverStem S s)
    (hw : w ∈ omegaFunsIn M) (hZ : Z ∈ M) (hl : ReadsLists M Z w S s) :
    ∃ R ∈ M, ZFSet.IsFunc S (powersetIn M ZFSet.omega) R ∧
      ∀ t ∈ S, s ⊆ t → Root M Z w S t (apply R t) := by
  have hsM := trans hS.1 hs.1
  have hwM := (mem_omegaFunsIn.mp hw).1
  have hp : powersetIn M ZFSet.omega ∈ M := powersetIn_mem omega_mem
  have hd : Definable2 M (fun t r ↦ s ⊆ t → Root M Z w S t r) := by
    unfold Root
    zfdef
    exact (def_label hZ hwM hS.1).reindex (fun | 0 => 3 | 1 => 1 | _ => 0)
  refine exists_selector_of_definable hS.1 hp hd fun t ht ↦ ?_
  by_cases he : s ⊆ t
  · obtain ⟨r, hr, hr'⟩ := root_at h hS hs hw hl ht he
    exact ⟨r, hr, fun _ ↦ hr'⟩
  exact ⟨∅, (mem_powersetIn omega_mem).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩,
    fun hx ↦ (he hx).elim⟩

end TopologyByExample.Forcing.LaverBlocks
