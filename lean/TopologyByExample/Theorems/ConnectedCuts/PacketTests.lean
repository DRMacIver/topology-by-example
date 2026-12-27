/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Packets
public import TopologyByExample.Theorems.ConnectedCuts.SubspaceBaire

/-!
# Infinite affine subspace tests separate finite supports

Translating an infinite subspace indicator gives either the same
indicator or the sum of two infinite subspace indicators. Suitable
translates isolate any one point of a finite sample.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

theorem shifted_sum {L : Flat} {x : V} (hx : x ∉ L) :
    shift x (fullCode L) = fullCode (enlarge L x) + fullCode L := by
  classical
  funext y
  have hm : y ∈ enlarge L x ↔ y ∈ L ∨ y + x ∈ L := Iff.rfl
  by_cases hy : y ∈ L
  · have hn : y + x ∉ L := fun h ↦ hx ((L.add_mem_iff_right hy).mp h)
    simp [shift, fullCode, Conj5PolishCutSubgroup.indicator, hn, hm, hy, ZModModule.add_self]
  · simp [shift, fullCode, Conj5PolishCutSubgroup.indicator, hm, hy]

theorem fullCode_mem {L : Flat} (hL : (L : Set V).Infinite) : fullCode L ∈ fullSubgroup V :=
  Submodule.subset_span
    (mem_range_self (f := fun T : InfiniteSubspace V ↦ fullCode T.val) ⟨L, hL⟩)

theorem affine_test {L : Flat} (hL : (L : Set V).Infinite) (a : V) :
    shift a (fullCode L) ∈ fullSubgroup V := by
  by_cases ha : a ∈ L
  · have he : shift a (fullCode L) = fullCode L := by
      classical
      funext x
      simp only [shift, fullCode, Conj5PolishCutSubgroup.indicator, L.add_mem_iff_left ha]
    rw [he]
    exact fullCode_mem hL
  rw [shifted_sum ha]
  exact (fullSubgroup V).add_mem (fullCode_mem (hL.mono (fun _ h ↦ .inl h))) (fullCode_mem hL)

theorem shift_mem {g : Full} (hg : g ∈ fullSubgroup V) (a : V) :
    shift a g ∈ fullSubgroup V := by
  induction hg using Submodule.span_induction with
  | mem g h =>
    obtain ⟨L, rfl⟩ := h
    exact affine_test L.property a
  | zero => exact (fullSubgroup V).zero_mem
  | add _ _ _ _ h₁ h₂ => exact (fullSubgroup V).add_mem h₁ h₂
  | smul c _ _ h => exact (fullSubgroup V).smul_mem c h

theorem infinite_full : ((⊤ : Flat) : Set V).Infinite :=
  (infinite_range_of_injective (Subtype.val_injective (p := fun x : V ↦ x ≠ 0))).mono
    fun _ _ ↦ Submodule.mem_top

open Classical in
theorem isolate (A : Finset V) (a : V) :
    ∃ g ∈ fullSubgroup V, ∀ x ∈ A, g x = if x = a then 1 else 0 := by
  let D := (· + a) '' ((A : Set V) \ {a})
  have hd : D.Finite := A.finite_toSet.sdiff.image _
  have hn : 0 ∉ D := by
    rintro ⟨x, ⟨_, hx⟩, he⟩
    change x + a = 0 at he
    exact hx (add_right_cancel (he.trans (ZModModule.add_self a).symm))
  obtain ⟨L, _, hL, hi⟩ := infinite_avoiding infinite_full hd hn
  refine ⟨_, affine_test hi a, fun x hx ↦ ?_⟩
  by_cases he : x = a
  · simp [shifted_code, he, ZModModule.add_self]
  have hx' : x + a ∉ L := fun h ↦ disjoint_left.mp hL h ⟨x, ⟨hx, he⟩, rfl⟩
  simp [shifted_code, hx', he]

theorem pairing_ext {f : Packet} (h : ∀ g ∈ fullSubgroup V, pairing g f = 0) : f = 0 := by
  classical
  ext x
  obtain ⟨g, hg, hx⟩ := isolate f.support x
  have he := h g hg
  rw [pairing_apply, Finset.sum_eq_single x] at he
  · by_cases hm : x ∈ f.support
    · simpa [hx x hm] using he
    · exact Finsupp.notMem_support_iff.mp hm
  · exact fun y hy hn ↦ by simp [hx y hy, hn]
  · exact fun hn ↦ by rw [Finsupp.notMem_support_iff.mp hn, zero_mul]

theorem packet_eq_of_pairings {f g : Packet}
    (h : ∀ u ∈ fullSubgroup V, pairing u f = pairing u g) : f = g := by
  apply sub_eq_zero.mp
  exact pairing_ext fun u hu ↦ by rw [map_sub, h u hu, sub_self]

/-- Every prescribed finite pattern occurs on a member of the full test subspace. -/
theorem finite_pattern (A : Finset V) (p : Full) :
    ∃ g ∈ fullSubgroup V, ∀ x ∈ A, g x = p x := by
  classical
  choose h hm he using isolate A
  refine ⟨∑ a ∈ A, p a • h a, (fullSubgroup V).sum_mem
    (fun a _ ↦ (fullSubgroup V).smul_mem _ (hm a)), fun x hx ↦ ?_⟩
  rw [Finset.sum_apply, Finset.sum_eq_single_of_mem x hx]
  · simp [he _ _ hx]
  · exact fun a _ ha ↦ by simp [he _ _ hx, Ne.symm ha]

end TopologyByExample.ConnectedCuts.Boolean
