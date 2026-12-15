/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerSingularConditions
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Combining tuples of branch conditions

Among enough tuples of conditions, find a large family
with the same description. Demands at different branch slots retain the
compatibility they already have within each tuple, because the description
fixes the first splitting coordinates between those slots. For demands in
the same slot use the simultaneous high splits of the branch family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.Layers.Branches

variable {κ μ : Cardinal.{0}} {f : Family κ μ}
  {J : Type} {p : Pattern f J} {x y : J → Condition f}
  {z w : Fin p.1 → f.B}

/-- The first split between different slots stays at the same coordinate
when replacing the second tuple by another with the same description. -/
private theorem high_cross (hx : Describes p z x) (hy : Describes p w y)
    {i k : Fin p.1} (hne : i ≠ k) {n : ℕ}
    (h : High f.color n (z i).val (z k).val) :
    High f.color n (z i).val (w k).val := by
  intro a ha hd
  have he (j : f.I) (hj : j ≤ p.2.1) : (z k).val j = (w k).val j :=
    (hx.2.1 k ⟨j, hj⟩).symm.trans (hy.2.1 k ⟨j, hj⟩)
  have hle : a ≤ p.2.1 := by
    by_contra! hgt
    apply hne
    apply hx.1
    apply Subtype.ext
    funext j
    rw [hx.2.1 i j, hy.2.1 k j]
    exact ha _ (j.property.trans_lt hgt)
  apply h a
  · exact fun j hj ↦ (ha j hj).trans (he j (hj.le.trans hle)).symm
  · rwa [he a hle]

private theorem compatible_decode (hx : Describes p z x) (hy : Describes p w y)
    {N : ℕ} (hN : ∀ j, ∀ a ∈ p.2.2.2 j, a.2 ≤ N)
    (hh : ∀ i, High f.color N (z i).val (w i).val)
    (j : J) (a : Slot f p.1) (ha : a ∈ p.2.2.2 j)
    (b : Slot f p.1) (hb : b ∈ p.2.2.2 j) :
    Compatible (decode z a) (decode w b) := by
  classical
  have own {u : J → Condition f} {v : Fin p.1 → f.B} (hu : Describes p v u) :
      Compatible (decode v a) (decode v b) := by
    apply (u j).good
    · rw [hu.2.2 j]
      exact Finset.mem_image_of_mem _ ha
    · rw [hu.2.2 j]
      exact Finset.mem_image_of_mem _ hb
  rcases a with ⟨i | s, m⟩
  · rcases b with ⟨k | t, n⟩
    · apply compatible_branch.mpr
      by_cases he : i = k
      · subst k
        exact fun l h₁ h₂ ↦ (max_le (hN j _ ha) (hN j _ hb)).trans (hh i l h₁ h₂)
      exact high_cross hx hy he (compatible_branch.mp (own hx))
    · exact own hx
  · exact own hy

/-- A fixed description and high same-slot splits suffice for a common extension. -/
private theorem merge_described (hx : Describes p z x) (hy : Describes p w y)
    {N : ℕ} (hN : ∀ j, ∀ a ∈ p.2.2.2 j, a.2 ≤ N)
    (hh : ∀ i, High f.color N (z i).val (w i).val) :
    ∀ j, ∃ u, x j ≤ u ∧ y j ≤ u := by
  classical
  intro j
  apply common_extension
  rw [hx.2.2 j, hy.2.2 j]
  intro d hd e he
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hd
  obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp he
  exact compatible_decode hx hy hN hh j a ha b hb

private theorem many_same_pattern [Finite J] {E : Set (J → Condition f)} (hE : κ < #E) :
    ∃ p : Pattern f J, κ < #{x ∈ E | ∃ z, Describes p z x} := by
  let family (p : Pattern f J) := {x ∈ E | ∃ z, Describes p z x}
  have hcov : E ⊆ ⋃ p, family p :=
    fun x hx ↦ by
      obtain ⟨p, z, hz⟩ := exists_pattern x
      exact mem_iUnion.mpr ⟨p, hx, z, hz⟩
  by_contra! h
  exact hE.not_ge ((mk_le_mk_of_subset hcov).trans ((mk_iUnion_le _).trans
    ((mul_le_mul' (mk_pattern_le _ _) (ciSup_le' h)).trans_eq (mul_eq_self f.infinite))))

/-- Every finite power of the partial order has cellularity at most κ. -/
theorem merge (f : Family κ μ) {J : Type} [Finite J] (E : Set (J → Condition f)) (hE : κ < #E) :
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, ∃ u, x j ≤ u ∧ y j ≤ u := by
  obtain ⟨p, hp⟩ := many_same_pattern hE
  let M : Set (Slot f p.1) := ⋃ j, (p.2.2.2 j : Set (Slot f p.1))
  have hm : M.Finite := finite_iUnion fun j ↦ (p.2.2.2 j).finite_toSet
  obtain ⟨N, hn⟩ := (hm.image Prod.snd).bddAbove
  have hN : ∀ j, ∀ a ∈ p.2.2.2 j, a.2 ≤ N :=
    fun j a ha ↦ hn ⟨a, mem_iUnion.mpr ⟨j, ha⟩, rfl⟩
  let D := {x ∈ E | ∃ z, Describes p z x}
  choose g hg using fun x : D ↦ x.property.2
  have hgi : Injective g := by
    intro a b he
    have hb := hg b
    rw [← he] at hb
    exact Subtype.ext ((hg a).unique hb)
  have hr : κ < #(range g) := hp.trans_eq (mk_range_eq _ hgi).symm
  obtain ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, hne, h⟩ := f.rich _ hr N
  exact ⟨x.val, x.property.1, y.val, y.property.1,
    fun he ↦ hne (congrArg g (Subtype.ext he)), merge_described (hg x) (hg y) hN h⟩

/-- The ordered system of neighbourhood tests associated with a branch family. -/
def scheme (f : Family κ μ) : Scheme κ μ where
  countable_le := f.infinite
  le := f.le
  A := f.B
  S := f.anchors
  P := Condition f
  bot := emptyCondition f
  least := emptyCondition_le
  test := test
  mono := test_mono
  separate := test_separate
  capture := test_capture
  merge := merge f
  mk_A := f.mk_B
  mk_S := f.mk_anchors
  mk_P := mk_condition_le _

assert_standard_axioms scheme

end TopologyByExample.Cardinals.Layers.Branches
