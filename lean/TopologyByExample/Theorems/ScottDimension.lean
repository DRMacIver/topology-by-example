/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Order.Zorn

/-!
# Countable tightness in countable-dimensional Scott d-spaces

A specialization chain meets each zero-dimensional piece at most once.
Inside the closure of a directed set, the points witnessed by countably
many elements therefore have a maximal member. This member dominates
the whole directed set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every specialization chain in a countable-dimensional T₀ space is countable. -/
theorem countable_of_spec_chain [T0Space X] [CountableDimensionalSpace X] {C : Set X}
    (hc : IsChain SpecLE C) : C.Countable := by
  obtain ⟨A, ha, hz⟩ := CountableDimensionalSpace.out (X := X)
  have sub (n) : (C ∩ A n).Subsingleton := by
    have := hz n
    have eq {a b : X} (ha : a ∈ A n) (hb : b ∈ A n) (h : SpecLE a b) : a = b := by
      have hs : (⟨b, hb⟩ : A n) ⤳ (⟨a, ha⟩ : A n) :=
        IsEmbedding.subtypeVal.isInducing.specializes_iff.mp (specLE_iff_specializes.mp h)
      exact congrArg Subtype.val hs.eq.symm
    rintro a ⟨ha, ha'⟩ b ⟨hb, hb'⟩
    by_contra ne
    exact (hc ha hb ne).elim (fun h ↦ ne (eq ha' hb' h)) (fun h ↦ ne (eq hb' ha' h).symm)
  rw [← inter_univ C, ← ha, inter_iUnion]
  exact countable_iUnion fun n ↦ (sub n).countable

namespace ScottDimension

private def part (A : Set X) := {x | ∃ B ⊆ A, B.Countable ∧ x ∈ closure B}

private theorem sub_part (A : Set X) : A ⊆ part A :=
  fun x h ↦ ⟨{x}, singleton_subset_iff.mpr h, countable_singleton _, subset_closure rfl⟩

private theorem combine {A B : Set X} (h : B ⊆ part A) (hc : B.Countable) :
    ∃ W ⊆ A, W.Countable ∧ B ⊆ closure W := by
  choose! f hf hg hh using fun b hb ↦ show ∃ W ⊆ A, W.Countable ∧ b ∈ closure W from h hb
  refine ⟨⋃ b ∈ B, f b, iUnion₂_subset hf, hc.biUnion hg, fun b hb ↦ ?_⟩
  exact closure_mono (subset_biUnion_of_mem hb) (hh b hb)

variable [DSpace X]

private theorem upper {D B : Set X} (hn : D.Nonempty) (hd : DirectedOn SpecLE D)
    (hs : B ⊆ part D) (hc : B.Countable) : ∃ u ∈ part D, ∀ b ∈ B, SpecLE b u := by
  obtain ⟨W, hw, hcount, hsub⟩ := combine hs hc
  obtain ⟨d, hd'⟩ := hn
  obtain ⟨e, he⟩ := (hcount.insert d).exists_eq_range (insert_nonempty d W)
  have mem (i) : e i ∈ D :=
    insert_subset hd' hw (he.symm ▸ mem_range_self i)
  have step (n : ℕ) (a : D) : ∃ b : D, SpecLE a.val b.val ∧ SpecLE (e n) b.val := by
    obtain ⟨b, hb, hab, heb⟩ := hd a.val a.property (e n) (mem n)
    exact ⟨⟨b, hb⟩, hab, heb⟩
  choose advance hn he' using step
  let u : ℕ → D := Nat.rec ⟨d, hd'⟩ advance
  let v (i : ℕ) := (u i).val
  have hm (i j : ℕ) (h : i ≤ j) : SpecLE (v i) (v j) := by
    induction j, h using Nat.le_induction with
    | base => exact specLE_refl _
    | succ j _ ih => exact ih.trans (hn j (u j))
  have dir : DirectedOn SpecLE (range v) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨_, mem_range_self (max i j), hm _ _ (le_max_left _ _), hm _ _ (le_max_right _ _)⟩
  obtain ⟨p, hp, hcl⟩ := DSpace.exists_lub_and_mem_closure _ (range_nonempty v) dir
  refine ⟨p, ⟨range v, range_subset_iff.mpr fun i ↦ (u i).property, countable_range _, hcl⟩, ?_⟩
  have hW : W ⊆ closure {p} := by
    intro w hw
    obtain ⟨n, rfl⟩ : w ∈ range e := he ▸ (mem_insert_of_mem d hw)
    exact (he' n (u n)).trans (hp.1 _ (mem_range_self (n + 1)))
  exact fun _ h ↦ closure_minimal hW isClosed_closure (hsub h)

variable [CountableDimensionalSpace X]

private theorem directed {D : Set X} (hn : D.Nonempty) (hd : DirectedOn SpecLE D)
    {s : X} (hs : IsSpecLUB D s) : s ∈ part D := by
  have := DSpace.t0 (X := X)
  let : PartialOrder X :=
    { le := SpecLE
      le_refl := specLE_refl
      le_trans := fun _ _ _ ↦ SpecLE.trans
      le_antisymm := fun _ _ ↦ SpecLE.antisymm }
  obtain ⟨m, hm, hmax⟩ := zorn_le₀ (part D) fun C hC hc ↦
    upper hn hd hC (countable_of_spec_chain hc)
  have hsm : SpecLE s m := by
    refine hs.2 _ fun d h ↦ ?_
    obtain ⟨u, hu, hub⟩ := upper hn hd (B := {m, d})
      (insert_subset hm (singleton_subset_iff.mpr (sub_part D h))) (by simp)
    exact (hub d (by simp)).trans (hmax hu (hub m (by simp)))
  obtain ⟨B, hB, hc, hcl⟩ := hm
  exact ⟨B, hB, hc, closure_minimal (singleton_subset_iff.mpr hcl) isClosed_closure hsm⟩

/-- In a countable-dimensional d-space with its Scott topology, every
closure point is witnessed by a countable subset. -/
theorem countablyTight [ScottTopologySpace X] : CountablyTightSpace X where
  out A := by
    suffices h : IsClosed (part A) from fun _ hx ↦ closure_minimal (sub_part A) h hx
    apply isOpen_compl_iff.mp
    rw [ScottTopologySpace.isOpen_iff_isScottOpenSpec]
    refine ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩
    · rintro a ha b hab ⟨B, hB, hc, hb⟩
      exact ha ⟨B, hB, hc, closure_minimal (singleton_subset_iff.mpr hb) isClosed_closure hab⟩
    · intro D hn hd s hs h
      by_contra hne
      obtain ⟨B, hB, hc, hcl⟩ := directed hn hd hs
      obtain ⟨W, hw, hwc, hm⟩ := combine (A := A)
        (fun b hb ↦ by_contra fun hh ↦ hne ⟨b, hB hb, hh⟩) hc
      exact h ⟨W, hw, hwc, closure_minimal hm isClosed_closure hcl⟩

end ScottDimension

end TopologyByExample
