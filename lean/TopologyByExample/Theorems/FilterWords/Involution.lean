/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Homogeneous

/-!
# A free involution on words

Partition by the length of the initial run of a fixed letter.
The pieces are open stars with the same allowed labels. Pairing
consecutive pieces gives a homeomorphism without fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- The successive prefixes of a constant branch. -/
def repeated (F : Filter ι) (a : ι) (n : ℕ) : Tree F := List.replicate n a

/-- Each successive prefix adds the same letter. -/
theorem repeated_succ (a : ι) (n : ℕ) :
    repeated F a (n + 1) = ext a (repeated F a n) := List.replicate_succ

/-- The successive cones form a decreasing family. -/
theorem repeated_antitone (a : ι) : Antitone (fun n ↦ cone (repeated F a n)) := by
  refine antitone_nat_of_succ_le fun n ↦ ?_
  rw [repeated_succ]
  exact cone_subset (ext_mem_cone _ _)

/-- A layer consists of the words which leave the chosen branch at
a specified point, including words that stop there. -/
theorem repeat_layer (a : ι) (n : ℕ) :
    star (repeated F a n) {a}ᶜ = cone (repeated F a n) \ cone (repeated F a (n + 1)) := by
  rw [repeated_succ]
  generalize repeated F a n = s
  apply subset_antisymm
  · intro x hx
    refine ⟨star_subset_cone _ _ hx,fun hh ↦ ?_⟩
    rcases hx with rfl | hx
    · exact self_notMem_cone_ext _ _ hh
    obtain ⟨b,hb,hm⟩ := mem_iUnion₂.mp hx
    exact hb (eq_of_mem_cone_ext hm hh)
  rintro x ⟨hx,hn⟩
  by_cases he : x = s
  · exact Or.inl he
  obtain ⟨b,hb⟩ := exists_ext hx he
  exact Or.inr (mem_iUnion₂.mpr ⟨b,fun he ↦ hn (he ▸ hb),hb⟩)

/-- Each word has a unique initial run length. -/
theorem unique_layer (a : ι) (x : Tree F) :
    ∃! n, x ∈ star (repeated F a n) {a}ᶜ := by
  classical
  have hex : ∃ n : ℕ, x ∉ cone (repeated F a (n + 1)) := by
    refine ⟨List.length x,fun hx ↦ ?_⟩
    have hn : (List.replicate (List.length x + 1) a).length ≤ List.length x := length_le hx
    simp at hn
  let n := Nat.find hex
  have hn : x ∉ cone (repeated F a (n + 1)) := Nat.find_spec hex
  have hm : x ∈ cone (repeated F a n) := by
    rcases Nat.eq_zero_or_pos n with he | hp
    · rw [he]
      exact ⟨x,List.append_nil x⟩
    have hh := not_not.mp (Nat.find_min hex (show n - 1 < n by omega))
    rwa [Nat.sub_add_cancel hp] at hh
  have hh' : x ∈ star (repeated F a n) {a}ᶜ := by
    rw [repeat_layer]
    exact ⟨hm,hn⟩
  refine ⟨n,hh',fun m hh ↦ ?_⟩
  change x ∈ star (repeated F a m) {a}ᶜ at hh
  rw [repeat_layer] at hh
  exact le_antisymm (le_of_not_gt fun h ↦ hn (repeated_antitone a h hh.1))
    (le_of_not_gt fun h ↦ hh.2 (repeated_antitone a h hm))

/-- Interchanging consecutive layers pairs all the points of the tree. -/
theorem free_involution (h : OmitsPoints F) (a : ι) :
    ∃ e : Tree F ≃ₜ Tree F, Involutive e ∧ ∀ x, e x ≠ x := by
  let p (n : ℕ) := if n % 2 = 0 then n + 1 else n - 1
  have hp (n) : p (p n) = n := by unfold p; split_ifs <;> omega
  have hn (n) : p n ≠ n := by unfold p; split <;> omega
  let r := repeated F a
  let k (x : Tree F) := (unique_layer a x).choose
  have hk (x) : x ∈ star (r (k x)) {a}ᶜ := (unique_layer a x).choose_spec.1
  let f (x : Tree F) := rebase (r (k x)) (r (p (k x))) x
  have he (n) : EqOn f (rebase (r n) (r (p n))) (star (r n) {a}ᶜ) := by
    intro x hx
    have ht : n = k x := (unique_layer a x).choose_spec.2 n hx
    exact ht.symm ▸ rfl
  have hm (x) : f x ∈ star (r (p (k x))) {a}ᶜ := rebase_star _ _ _ (hk x)
  have hi : Involutive f := by
    intro x
    rw [he _ (hm x),hp]
    exact rebase_cancel (star_subset_cone _ _ (hk x))
  have hc : Continuous f := continuous_def.mpr fun U hu ↦ isOpen_iff.mpr fun x hx ↦
    rebase_open (h a) (he _) hu (hk x) hx
  refine ⟨⟨⟨f,f,hi,hi⟩,hc,hc⟩,hi,fun x hx ↦ hn (k x) ?_⟩
  have hx' := hm x
  rw [show f x = x from hx] at hx'
  exact (unique_layer a x).choose_spec.2 _ hx'

/-- Even homeomorphisms need not have fixed points on these trees. -/
theorem no_fixed_point_property [Nonempty ι] (h : OmitsPoints F) :
    ¬ HomeomorphismFixedPointProperty (Tree F) := by
  intro hf
  obtain ⟨e,-,he⟩ := free_involution h (Classical.arbitrary ι)
  obtain ⟨x,hx⟩ := hf.out e
  exact he x hx

end TopologyByExample.FilterTree
