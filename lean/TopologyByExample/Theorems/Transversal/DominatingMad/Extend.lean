/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.DominatingMad.Thin

/-!
# Adjoining a generator while retaining the missed cells

Each pair of a protected array and a finite subfamily of the old
generators gives a constraint. The thinning lemma for points preserves
all these constraints together.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.DominatingMad

open CardinalCharacteristics
open Cardinal hiding univ

variable {X I : Type}

/-- Adding one generator preserves all previous obstructions that concern
arrays with each cell contained in an old generator. -/
def Preserves (F : Set (Set X)) (t : I → ℕ → Set X) (Z : Set X) : Prop :=
  ∀ i, (∀ n, ∃ B ∈ F, t i n ⊆ B) → ∀ C : Set (Set X), C.Finite → C ⊆ F →
    (missed (t i) C).Infinite → (missed (t i) (insert Z C)).Infinite

/-- A stage adding no points automatically preserves the obstructions. -/
theorem preserves_empty (F : Set (Set X)) (t : I → ℕ → Set X) :
    Preserves F t ∅ := by
  intro i _ C _ _ h
  simpa only [missed, sUnion_insert, empty_union] using h

/-- Extend the almost disjoint family inside a given infinite set without
losing any of the earlier obstructions. -/
theorem extend (hi : #I < dominatingNumber) {F : Set (Set X)}
    (hf : #F < dominatingNumber) (t : I → ℕ → Set X)
    (hd : ∀ i, Pairwise (Disjoint on t i))
    {Y : Set X} (hy : Y.Infinite) (ha : ∀ B ∈ F, (Y ∩ B).Finite) :
    ∃ Z ⊆ Y, Z.Infinite ∧ Preserves F t Z := by
  let K := {p : I × Parts F //
    (∀ n, ∃ B ∈ F, t p.1 n ⊆ B) ∧ (missed (t p.1) (p.2.val : Set (Set X))).Infinite}
  have hk : #K < dominatingNumber := by
    have h : #K ≤ #(I × Parts F) := mk_le_of_injective Subtype.val_injective
    refine h.trans_lt ?_
    simp only [mk_prod, lift_id]
    exact mul_lt_of_lt (aleph0_lt_boundingNumber.trans_le
      boundingNumber_le_dominatingNumber).le hi (parts_lt hf)
  let rows (k : K) := t k.val.1
  let J (k : K) := missed (rows k) (k.val.2.val : Set (Set X))
  have hfin (k : K) (n : ℕ) : (rows k n ∩ Y).Finite := by
    obtain ⟨B, hb, hs⟩ := k.property.1 n
    rw [inter_comm]
    exact (ha B hb).subset (inter_subset_inter Subset.rfl hs)
  obtain ⟨Z, hs, hz, hkeep⟩ := retain hk rows (fun k ↦ hd k.val.1) J
    (fun k ↦ k.property.2) hy hfin
  refine ⟨Z, hs, hz, fun i hc C hC hsub h ↦ ?_⟩
  let c : Parts F := ⟨hC.toFinset, by rw [hC.coe_toFinset]; exact hsub⟩
  let k : K := ⟨(i, c), hc, by
    change (missed (t i) (hC.toFinset : Set (Set X))).Infinite
    rwa [hC.coe_toFinset]⟩
  have hh : J k = missed (t i) C := congrArg (missed (t i)) hC.coe_toFinset
  have hm := hkeep k
  rw [hh] at hm
  refine hm.mono fun n hn ↦ ?_
  change Disjoint (t i n) (⋃₀ insert Z C)
  rw [sUnion_insert, disjoint_union_right]
  exact ⟨hn.2, hn.1⟩

end TopologyByExample.Alpha.Transversal.DominatingMad
