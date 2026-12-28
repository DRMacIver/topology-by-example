/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DavisBasis
import Mathlib.SetTheory.Cardinal.Pigeonhole

/-!
# Accumulation of cylinders along distinct rows

A single member of a proposed π-base inside each row yields a countable
sequence of distinct members in one layer. The corresponding extra point
prevents local finiteness of that layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Cardinal

namespace TopologyByExample.Davis

/-- Each prescribed row contains a branch. -/
def constant (d : Letter) : Branch := fun _ ↦ d

/-- The nth box continues the chosen word through the width of t. -/
theorem box_inside (t : Tip) (n : ℕ) : box t n ⊆ cyl (t.val.2 n) t.val.1 := by
  have h : leaf (word t n) ∈ cyl (t.val.2 n) t.val.1 :=
    leaf_mem_cyl.mpr fun _ hi ↦ ite_eq_left hi
  exact (cyl_anti (word t n) (by omega : t.val.1 ≤ t.val.1 + 1 + n)).trans (cyl_eq h).le

/-- A layer of cylinders with common width and different first letters
fails to be locally finite at the corresponding extra point. -/
theorem obstruction {B : Set (Set Point)} (hB : LocallyFinite (fun V : B ↦ V.val))
    (t : Tip) (V : ℕ → B) (hi : Injective V)
    (h : ∀ n, cyl (t.val.2 n) t.val.1 ⊆ (V n).val) : False := by
  obtain ⟨U, hU, hf⟩ := hB (tip t)
  obtain ⟨W, hw, ho, ht⟩ := mem_nhds_iff.mp hU
  obtain ⟨k, hk⟩ := isOpen_iff.mp ho _ ht
  have hs : Set.Ici k ⊆ V ⁻¹' {b : B | (b.val ∩ U).Nonempty} := by
    intro n hn
    have hx : leaf (word t n) ∈ box t n := cyl_self _ _
    exact ⟨_, h n (box_inside _ _ hx), hw (hk (box_subset_tail t hn hx))⟩
  exact (Set.Ici_infinite k) ((hf.preimage hi.injOn).subset hs)


/-- A label from a countable set takes the same value on infinitely many rows. -/
theorem repeat_labels {ι : Type} [Countable ι] [Infinite ι] (d : Letter → ι) :
    ∃ i, ∃ f : ℕ ↪ Letter, ∀ n, d (f n) = i := by
  have hc : #ι < #Letter := by
    rw [cardinal_letter]
    exact (mk_le_aleph0 (α := ι)).trans_lt aleph0_lt_continuum
  obtain ⟨i, hi⟩ := exists_infinite_fiber' d hc
  let e := Infinite.natEmbedding ↥(d ⁻¹' {i})
  exact ⟨i, e.trans (Embedding.subtype _), fun n ↦ (e n).property⟩

/-- Every π-base has a layer that fails local finiteness in any countable
decomposition. -/
theorem not_sigma_pi : ¬SigmaLocallyFinitePiBase Point := by
  rintro ⟨B, hb, hl⟩
  have h (d : Letter) : ∃ (n k : ℕ) (x : Branch) (U : Set Point), U ∈ B n ∧
      cyl x k ⊆ U ∧ U ⊆ cyl (constant d) 0 := by
    obtain ⟨U, hU, hs⟩ := hb.2 _ (open_cyl (constant d) 0) ⟨_, cyl_self _ _⟩
    obtain ⟨ho, hn⟩ := hb.1 _ hU
    obtain ⟨x, k, hx⟩ := exists_cyl ho hn
    obtain ⟨n, hUn⟩ := mem_iUnion.mp hU
    exact ⟨n, k, x, U, hUn, hx, hs⟩
  choose n k x U hU hx hs using h
  have hfirst (d : Letter) : x d 0 = d :=
    leaf_mem_cyl.mp (hs d (hx d (cyl_self _ _))) 0 le_rfl
  have hi : Injective U := by
    intro d e he
    have hz := hx d (cyl_self _ _)
    rw [he] at hz
    exact (hfirst d).symm.trans (leaf_mem_cyl.mp (hs e hz) 0 le_rfl)
  obtain ⟨⟨a, b⟩, f, hf⟩ := repeat_labels fun d ↦ (n d, k d)
  have ha (j) : n (f j) = a := congrArg Prod.fst (hf j)
  have hbk (j) : k (f j) = b := congrArg Prod.snd (hf j)
  let t : Tip := ⟨(b, fun j ↦ x (f j)), fun i j he ↦ f.injective
    ((hfirst _).symm.trans (he.trans (hfirst _)))⟩
  let V (j : ℕ) : B a := ⟨U (f j), ha j ▸ hU (f j)⟩
  refine obstruction (hl a) t V (fun _ _ he ↦ f.injective (hi (congrArg Subtype.val he))) ?_
  intro j
  change cyl (x (f j)) b ⊆ U (f j)
  rw [← hbk j]
  exact hx _

end TopologyByExample.Davis
