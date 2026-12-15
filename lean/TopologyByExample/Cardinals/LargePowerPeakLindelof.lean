/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerPeakAvoid
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lindelöf images of finite products with a scale isolated

Isolate each member of an eventually strictly increasing well-ordered
family of words in the compact product alphabet. All finite powers of
the refinement are Lindelöf. We prove this in a form applying directly
to images continuous for the refined topology.

Induct on the number of coordinates still free in a compact set.
Remove all relatively ordinary open regions with countable subcovers.
If a free coordinate is fixed at a scale point on an open subset of
the remainder, apply induction on that fiber. Its complement in a small
closed neighbourhood is a countable union of compact sets missing the
remainder, hence also countably covered. Otherwise simultaneous avoidance
gives a point needing no new isolations, and one open set covers a
relative neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {X ι : Type}

private def Covered (U : ι → Set X) (C : Set X) : Prop :=
  ∃ t : Set ι, t.Countable ∧ C ⊆ ⋃ i ∈ t, U i

private theorem Covered.mono {U : ι → Set X} {C D : Set X}
    (h : Covered U C) (hd : D ⊆ C) : Covered U D := by
  obtain ⟨t, ht, hc⟩ := h
  exact ⟨t, ht, hd.trans hc⟩

private theorem Covered.union {U : ι → Set X} {C D : Set X}
    (h : Covered U C) (h' : Covered U D) : Covered U (C ∪ D) := by
  obtain ⟨s, hs, hc⟩ := h
  obtain ⟨t, ht, hd⟩ := h'
  exact ⟨s ∪ t, hs.union ht, union_subset
    (hc.trans (biUnion_subset_biUnion_left subset_union_left))
    (hd.trans (biUnion_subset_biUnion_left subset_union_right))⟩

private theorem Covered.biUnion {U : ι → Set X} {A : Type} {V : A → Set X} {B : Set A}
    (hb : B.Countable) (h : ∀ a ∈ B, Covered U (V a)) :
    Covered U (⋃ a ∈ B, V a) := by
  choose! t ht hc using h
  refine ⟨⋃ a ∈ B, t a, hb.biUnion ht, ?_⟩
  intro x hx
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp hx
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc a ha hxa)
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨a, ha, hi⟩, hxi⟩

variable [TopologicalSpace X]

private def remainder (U : ι → Set X) (C : Set X) :=
  C \ (⋃ V ∈ {V : Set X | IsOpen V ∧ Covered U (C ∩ V)}, V)

private theorem compact_remainder {U : ι → Set X} {C : Set X} (hc : IsCompact C) :
    IsCompact (remainder U C) :=
  hc.inter_right (isOpen_biUnion (s := {V : Set X | IsOpen V ∧ Covered U (C ∩ V)})
    (f := id) (fun _ hv => hv.1)).isClosed_compl

private theorem covered_of_disjoint_remainder {U : ι → Set X} {C D : Set X}
    (hd : IsCompact D) (hsub : D ⊆ C) (hdisj : ∀ x ∈ D, x ∉ remainder U C) :
    Covered U D := by
  let B := {V : Set X | IsOpen V ∧ Covered U (C ∩ V)}
  have h : D ⊆ ⋃ V ∈ B, V := by
    intro x hx
    by_contra hnot
    exact hdisj x hx ⟨hsub hx, hnot⟩
  obtain ⟨b, hb, hfin, hDb⟩ := hd.elim_finite_subcover_image (b := B)
    (c := id) (fun _ hv => hv.1) h
  refine (Covered.biUnion (V := fun V => C ∩ V) hfin.countable
    (fun _ hv => (hb hv).2)).mono ?_
  intro x hx
  obtain ⟨V, hV, hxV⟩ := mem_iUnion₂.mp (hDb hx)
  exact mem_iUnion₂.mpr ⟨V, hV, hsub hx, hxV⟩

private theorem not_covered_at_remainder {U : ι → Set X} {C V : Set X}
    {x : X} (hx : x ∈ remainder U C) (hv : IsOpen V) (hxv : x ∈ V) :
    ¬ Covered U (C ∩ V) :=
  fun h => hx.2 (mem_iUnion₂.mpr ⟨V, ⟨hv, h⟩, hxv⟩)

variable {I L J : Type} [TopologicalSpace I] [DiscreteTopology I]

private theorem empty_interior_fiber {U : ι → Set (J → Word I)}
    {C : Set (J → Word I)} (hc : IsCompact C) (j : J) (a : ℕ → I)
    (hgood : Covered U (C ∩ {x | x j = plain a})) :
    interior {x : remainder U C | x.val j = plain a} = ∅ := by
  by_contra hn
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp hn
  obtain ⟨V, hv, hve⟩ := isOpen_induced_iff.mp
    (show IsOpen (interior {x : remainder U C | x.val j = plain a}) from isOpen_interior)
  have hxv : x.val ∈ V := show x ∈ Subtype.val ⁻¹' V by rw [hve]; exact hx
  obtain ⟨W, ⟨hxw, hw⟩, hwv⟩ := (hasBasis_opens_closure x.val).mem_iff.mp (hv.mem_nhds hxv)
  let D (n : ℕ) := C ∩ closure W ∩ {y : J → Word I | y j n ≠ a n}
  have hd (n : ℕ) : Covered U (D n) := by
    have heval : Continuous (fun y : J → Word I => y j n) :=
      (continuous_apply n).comp (continuous_apply j)
    have hclosed : IsClosed {y : J → Word I | y j n ≠ a n} :=
      ((isOpen_letter (a n)).preimage heval).isClosed_compl
    refine covered_of_disjoint_remainder ((hc.inter_right isClosed_closure).inter_right hclosed)
      (fun _ hy => hy.1.1) (fun y hy hyr => ?_)
    have hy' : (⟨y, hyr⟩ : remainder U C) ∈ Subtype.val ⁻¹' V := hwv hy.1.2
    rw [hve] at hy'
    exact hy.2 (congrFun (show y j = plain a from interior_subset hy') n)
  apply not_covered_at_remainder x.property hw hxw
  refine (hgood.union (Covered.biUnion (V := D) countable_univ (fun n _ => hd n))).mono ?_
  intro y hy
  by_cases he : y j = plain a
  · exact Or.inl ⟨hy.1, he⟩
  obtain ⟨n, hn⟩ := Function.ne_iff.mp he
  exact Or.inr (mem_iUnion₂.mpr ⟨n, mem_univ _, ⟨hy.1, subset_closure hy.2⟩, hn⟩)

variable [LinearOrder I] [LinearOrder L] [WellFoundedLT L] [Finite J]

private theorem covered_compact {b : L → ℕ → I} (hb : Increasing b)
    (U : ι → Set (J → Word I))
    (hU : ∀ x, ∃ i V, IsOpen V ∧ x ∈ V ∧
      ∀ y ∈ V, (∀ j α, x j = plain (b α) → y j = plain (b α)) → y ∈ U i)
    (A : Finset J) (C : Set (J → Word I)) (hc : IsCompact C)
    (hfixed : ∀ j ∉ A, ∀ x ∈ C, ∀ y ∈ C, x j = y j) : Covered U C := by
  classical
  induction A using Finset.strongInductionOn generalizing C with
  | _ A ih =>
    by_contra hbad
    have hr : (remainder U C).Nonempty := by
      by_contra hn
      exact hbad (covered_of_disjoint_remainder hc Subset.rfl (fun x _ hx => hn ⟨x, hx⟩))
    have : Nonempty (remainder U C) := hr.to_subtype
    have : CompactSpace (remainder U C) := isCompact_iff_compactSpace.mp (compact_remainder hc)
    have hempty (j : J) (hj : j ∈ A) (α : L) :
        interior {x : remainder U C | x.val j = plain (b α)} = ∅ := by
      apply empty_interior_fiber hc
      refine ih (A.erase j) (Finset.erase_ssubset hj) _
        (hc.inter_right (isClosed_eq (continuous_apply j) continuous_const)) ?_
      intro k hk x hx y hy
      by_cases hkj : k = j
      · subst k
        exact (show x j = plain (b α) from hx.2).trans (Eq.symm hy.2)
      exact hfixed k (fun h => hk (Finset.mem_erase.mpr ⟨hkj, h⟩)) x hx.1 y hy.1
    obtain ⟨x, hx⟩ := exists_avoiding (T := remainder U C) hb continuous_subtypeVal
      Subtype.val_injective (A : Set J) hempty
    obtain ⟨i, V, hv, hxv, hlocal⟩ := hU x.val
    apply not_covered_at_remainder x.property hv hxv
    refine ⟨{i}, countable_singleton _, fun y hy => mem_iUnion₂.mpr
      ⟨i, rfl, hlocal y hy.2 (fun j α h => ?_)⟩⟩
    by_cases hj : j ∈ A
    · exact (hx j hj α h).elim
    exact (hfixed j hj y hy.1 x.val x.property.1).trans h

/-- An image of the finite power is Lindelöf if its neighbourhoods
pull back to sets open after isolating the words in the family b. -/
theorem lindelof_image {b : L → ℕ → I}
    (hb : Increasing b) (g : (J → Word I) → X)
    (hg : ∀ x, ∀ U : Set X, IsOpen U → g x ∈ U →
      ∃ V : Set (J → Word I), IsOpen V ∧ x ∈ V ∧
        ∀ y ∈ V, (∀ i α, x i = plain (b α) → y i = plain (b α)) → g y ∈ U) :
    IsLindelof (range g) := by
  classical
  let := Fintype.ofFinite J
  rw [isLindelof_iff_countable_subcover]
  intro K U hopen hcover
  have hU : ∀ x, ∃ i V, IsOpen V ∧ x ∈ V ∧
      ∀ y ∈ V, (∀ j α, x j = plain (b α) → y j = plain (b α)) → y ∈ g ⁻¹' U i := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (mem_range_self x))
    exact ⟨i, hg x (U i) (hopen i) hi⟩
  obtain ⟨t, ht, hsub⟩ := covered_compact hb (fun i => g ⁻¹' U i) hU
    Finset.univ univ isCompact_univ (fun j hj => (hj (Finset.mem_univ _)).elim)
  refine ⟨t, ht, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hsub (mem_univ x))
  exact mem_iUnion₂.mpr ⟨i, hi, hx⟩

assert_standard_axioms lindelof_image

end ScaleCone

end TopologyByExample.Cardinals
