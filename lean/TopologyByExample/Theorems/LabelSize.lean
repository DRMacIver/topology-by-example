/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountablePermutations
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.LabelCover

/-!
# Size and weight of the space of labelled sequences

A pair of real sequences records a countably supported permutation of the real line.
For any group of size at most continuum, sequences of labels and finite lists of
coordinate conditions give the cardinal and weight bounds for the orbit space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample

namespace CountablePermutations

/-- Enumerate a set containing the support and record the images of the enumerated points. -/
theorem size : #G ≤ 𝔠 := by
  have covers (g : G) : ∃ s : ℕ → ℝ, {x | g.val x ≠ x} ⊆ range s := by
    have hc : {x | g.val x ≠ x}.Countable := g.property
    obtain ⟨s, hs⟩ := (hc.insert 0).exists_eq_range (insert_nonempty _ _)
    exact ⟨s, hs ▸ subset_insert _ _⟩
  choose s hs using covers
  let code (g : G) := (s g, g.val ∘ s g)
  have inj : Function.Injective code := by
    intro g h he
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj he
    refine Subtype.ext (Equiv.ext fun x ↦ ?_)
    by_cases hx : x ∈ range (s g)
    · obtain ⟨n, rfl⟩ := hx
      exact (congrFun h₂ n).trans (congrArg h.val (congrFun h₁ n).symm)
    · have hg : g.val x = x := by_contra fun hn ↦ hx (hs g hn)
      rw [h₁] at hx
      exact hg.trans (by_contra fun hn ↦ hx (hs h (Ne.symm hn)))
  apply (mk_le_of_injective inj).trans
  simp only [mk_prod, mk_arrow, lift_id, mk_real, mk_nat, continuum_power_aleph0,
    continuum_mul_self, le_refl]

end CountablePermutations

namespace LabelCover

variable {G X Y : Type}

/-- Countably many labels suffice to encode a lift. -/
theorem size_of_labels {p : X → Y} (hp : Function.Surjective p)
    {v : X → ℕ → Option G} (hval : Function.Injective v) (hg : #G ≤ 𝔠) : #Y ≤ 𝔠 := by
  refine (mk_le_of_surjective hp).trans
    ((mk_le_of_injective hval).trans ?_)
  rw [mk_arrow, lift_id, lift_id, mk_nat, mk_option]
  have h : #G + 1 ≤ 𝔠 := (add_le_add_left hg 1).trans_eq (add_one_eq aleph0_le_continuum)
  exact (power_le_power_right h).trans_eq continuum_power_aleph0

/-- Images of finite intersections of coordinate slices form a basis of size at most continuum. -/
theorem weight_of_labels [Nonempty G] [t : TopologicalSpace X] [TopologicalSpace Y] {p : X → Y}
    (hp : IsOpenQuotientMap p) (s : ℕ → G → Set X)
    (ht : t = generateFrom {U | ∃ n a, U = s n a}) (hg : #G ≤ 𝔠) :
    WeightAtMostContinuum Y := by
  let S : Set (Set X) := {U | ∃ n a, U = s n a}
  have hB := isTopologicalBasis_of_subbasis (s := S) ht
  refine ⟨_, hp.isTopologicalBasis hB,
    mk_image_le.trans (mk_image_le.trans ?_)⟩
  let basic (i : ℕ × G) := s i.1 i.2
  let family (s : Finset (ℕ × G)) := basic '' (s : Set (ℕ × G))
  have sub : {f : Set (Set X) | f.Finite ∧ f ⊆ S} ⊆ range family := by
    rintro f ⟨hf, hsub⟩
    have hi : f ⊆ basic '' univ := by
      intro U hU
      obtain ⟨n, a, rfl⟩ := hsub hU
      exact ⟨(n, a), mem_univ _, rfl⟩
    obtain ⟨s, _, hs, he⟩ := (exists_subset_image_finite_and
      (f := basic) (s := univ) (p := fun u ↦ u = f)).mp ⟨f, hi, hf, rfl⟩
    exact ⟨hs.toFinset, by simpa only [family, hs.coe_toFinset] using he⟩
  refine (mk_le_mk_of_subset sub).trans (mk_range_le.trans ?_)
  rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_nat]
  exact (mul_le_mul_right hg ℵ₀).trans_eq aleph0_mul_continuum

variable [Group G]

/-- The orbit space is a quotient of a subset of the countable power of the label alphabet. -/
theorem size (hg : #G ≤ 𝔠) : #(Space G) ≤ 𝔠 :=
  size_of_labels quotient_covering.surjective (v := Total.val) (fun _ _ h ↦ Total.ext h) hg

/-- Finite coordinate conditions give the weight bound for the orbit space. -/
theorem weight (hg : #G ≤ 𝔠) : WeightAtMostContinuum (Space G) :=
  weight_of_labels quotient_covering.isOpenQuotientMap slice rfl hg

end LabelCover

end TopologyByExample
