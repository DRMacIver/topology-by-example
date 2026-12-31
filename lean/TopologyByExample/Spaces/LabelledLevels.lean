/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Networks
import Mathlib.Tactic.TypeStar

/-!
# Networks and point-finite refinements from labelled levels

Give each point a label and a natural number as height. Suppose that
for every threshold each point has a neighbourhood in which all points
of other labels lie above the threshold.

* If points of equal label and height are indistinguishable, the classes
  form a σ-locally finite network.
* If positive heights are isolated and each label has a representative
  to which every point of that label specializes, the space is countably
  metacompact.
* If positive heights are isolated and labels are distinct at height
  zero, the space is T-half.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LabelledLevels

variable {X ι : Type*} [TopologicalSpace X] (label : X → ι) (height : X → ℕ)
  (near : ∀ x k, {y | label y = label x ∨ k < height y} ∈ 𝓝 x)
  (isolated : ∀ x, 0 < height x → IsOpen ({x} : Set X))

include near in
/-- The classes of fixed label and height form a discrete family at each height. -/
theorem network (hs : ∀ x y, label y = label x → height y = height x → y ⤳ x) :
    SigmaLocallyFiniteNetwork X := by
  let cell (k : ℕ) (l : ι) := {x | label x = l ∧ height x = k}
  refine ⟨fun k ↦ range (cell k), ?_, ?_⟩
  · intro x U ho hx
    exact ⟨_, mem_iUnion.mpr ⟨height x, mem_range_self (label x)⟩, ⟨rfl, rfl⟩,
      fun y hy ↦ specializes_iff_forall_open.mp (hs x y hy.1 hy.2) _ ho hx⟩
  intro k x
  refine ⟨_, near x k, (finite_singleton
    (⟨_, mem_range_self (label x)⟩ : range (cell k))).subset ?_⟩
  rintro ⟨_, l, rfl⟩ ⟨y, ⟨hl, hh⟩, hy⟩
  apply Subtype.ext
  exact congrArg (cell k) (hl.symm.trans (hy.resolve_right (not_lt.mpr hh.le)))

include near isolated

/-- Retain all points over a set of labels together with every sufficiently high level. -/
theorem isOpen_selection (L : Set ι) (k : ℕ) :
    IsOpen {x | label x ∈ L ∨ k < height x} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x (h | h)
  · apply Filter.mem_of_superset (near x k)
    rintro y (e | he)
    · exact Or.inl (e.symm ▸ h)
    exact Or.inr he
  exact Filter.mem_of_superset ((isolated x (Nat.zero_le k |>.trans_lt h)).mem_nhds rfl)
    (singleton_subset_iff.mpr (Or.inr h))

/-- Number the cover and choose one member for each label. In a member of number k,
keep the points assigned to it together with the points above height k. -/
theorem countablyMetacompact (anchor : ι → X) (hs : ∀ x, x ⤳ anchor (label x)) :
    CountablyMetacompactSpace X where
  pointFinite_refinement U hc ho hu := by
    have hall (l : ι) : ∃ u : U, anchor l ∈ u.val := by
      obtain ⟨u, h, hm⟩ := mem_sUnion.mp (show anchor l ∈ ⋃₀ U by rw [hu]; exact mem_univ _)
      exact ⟨⟨u, h⟩, hm⟩
    choose f hf using hall
    have := hc.to_subtype
    obtain ⟨n, hn⟩ := Countable.exists_injective_nat U
    let V (u : U) := u.val ∩ {x | f (label x) = u ∨ n u < height x}
    refine ⟨range V, ?_, eq_univ_of_forall fun x ↦ ?_, ?_, ?_⟩
    · rintro _ ⟨u, rfl⟩
      exact (ho _ u.property).inter
        (isOpen_selection label height near isolated {l | f l = u} (n u))
    · let u := f (label x)
      exact mem_sUnion.mpr ⟨V u, mem_range_self _, specializes_iff_forall_open.mp
        (hs x) _ (ho _ u.property) (hf _), Or.inl rfl⟩
    · intro x
      have ht : (insert (f (label x)) (n ⁻¹' Iio (height x))).Finite :=
        ((finite_Iio _).preimage hn.injOn).insert _
      apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
      apply (ht.image V).subset
      rintro _ ⟨⟨_, u, rfl⟩, hx, rfl⟩
      exact ⟨u, hx.2.imp_left Eq.symm, rfl⟩
    · rintro _ ⟨u, rfl⟩
      exact ⟨u.val, u.property, inter_subset_left⟩

/-- Distinct labels at height zero give closed singletons there. -/
theorem tHalf (hi : Set.InjOn label {x | height x = 0}) : THalfSpace X := by
  intro x
  by_cases h : 0 < height x
  · exact Or.inl (isolated x h)
  right
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro y hy
  by_cases h' : 0 < height y
  · exact Filter.mem_of_superset ((isolated y h').mem_nhds rfl) (singleton_subset_iff.mpr hy)
  apply Filter.mem_of_superset (near y 0)
  rintro z hz he
  obtain rfl : z = x := he
  exact hy (hi (Nat.eq_zero_of_not_pos h') (Nat.eq_zero_of_not_pos h) (hz.resolve_right h).symm)

end TopologyByExample.LabelledLevels
