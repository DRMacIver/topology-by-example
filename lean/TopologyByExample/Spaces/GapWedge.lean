/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Prelude

/-!
# A wedge with one possible nonisolated point

Take two disjoint copies of the index set of a gap and give them one common
limit point. On the left require convergence along the second family, and
on the right along the first family. All other points are isolated.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Adapted by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.FrechetGap

/-- Two copies of the ground set and the common limit for the two families. -/
inductive Wedge {ι E : Type} (L R : ι → Set E) where
  | tip
  | left (d : E)
  | right (d : E)

open Wedge

section General

variable {ι E : Type} {L R : ι → Set E}

/-- The set contains all but finitely many labels along each member of the family. -/
def Test (F : ι → Set E) (q : E → Wedge L R) (U : Set (Wedge L R)) : Prop :=
  ∀ i, (F i ∩ q ⁻¹' Uᶜ).Finite

/-- Enlarging a set preserves the test. -/
theorem Test.mono {F : ι → Set E} {q : E → Wedge L R} {U V : Set (Wedge L R)}
    (h : Test F q U) (e : U ⊆ V) : Test F q V :=
  fun i ↦ (h i).subset fun _ hd ↦ ⟨hd.1, fun hv ↦ hd.2 (e hv)⟩

/-- Both tests persist on the intersection. -/
theorem Test.inter {F : ι → Set E} {q : E → Wedge L R} {U V : Set (Wedge L R)}
    (h : Test F q U) (g : Test F q V) : Test F q (U ∩ V) := by
  intro i
  rw [compl_inter, preimage_union, inter_union_distrib_left]
  exact (h i).union (g i)

instance : TopologicalSpace (Wedge L R) where
  IsOpen U := tip ∈ U → Test R left U ∧ Test L right U
  isOpen_univ := by simp [Test]
  isOpen_inter _ _ hu hv h := ⟨(hu h.1).1.inter (hv h.2).1, (hu h.1).2.inter (hv h.2).2⟩
  isOpen_sUnion _ hh h := by
    obtain ⟨U, hu, ht⟩ := mem_sUnion.mp h
    exact ⟨((hh U hu) ht).1.mono (subset_sUnion_of_mem hu),
      ((hh U hu) ht).2.mono (subset_sUnion_of_mem hu)⟩

/-- All points away from the tip are isolated. -/
theorem isolated {U : Set (Wedge L R)} (h : tip ∉ U) : IsOpen U :=
  fun ht ↦ (h ht).elim

instance : T1Space (Wedge L R) where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro _
    simp only [Test, compl_compl]
    have hl : Function.Injective (left : E → Wedge L R) := fun _ _ h ↦ left.inj h
    have hr : Function.Injective (right : E → Wedge L R) := fun _ _ h ↦ right.inj h
    exact ⟨fun _ ↦ ((finite_singleton x).preimage hl.injOn).inter_of_right _,
      fun _ ↦ ((finite_singleton x).preimage hr.injOn).inter_of_right _⟩

instance : NormalSpace (Wedge L R) where
  normal s t hs ht hd := by
    by_cases h : tip ∈ s
    · exact ⟨tᶜ, t, ht.isOpen_compl, isolated (disjoint_left.mp hd h),
        subset_compl_iff_disjoint_right.mpr hd, Subset.rfl, disjoint_compl_left⟩
    · exact ⟨s, sᶜ, isolated h, hs.isOpen_compl, Subset.rfl,
        subset_compl_iff_disjoint_right.mpr hd.symm, disjoint_compl_right⟩

/-- Failure of a test on the complement gives a sequence tending to the tip. -/
theorem Test.seq {F : ι → Set E} {q : E → Wedge L R}
    (hq : ∀ U : Set (Wedge L R), IsOpen U → tip ∈ U → Test F q U)
    {S : Set (Wedge L R)} (hbad : ¬ Test F q Sᶜ) :
    tip ∈ seqClosure S := by
  simp only [Test, compl_compl, not_forall] at hbad
  obtain ⟨i, hi⟩ := hbad
  let e := Set.Infinite.natEmbedding _ hi
  let d : ℕ → E := fun n ↦ (e n).val
  refine ⟨q ∘ d, fun n ↦ (e n).property.2, tendsto_nhds.mpr fun U hu ht ↦ ?_⟩
  have hd : Function.Injective d := Subtype.val_injective.comp e.injective
  rw [← Nat.cofinite_eq_atTop]
  exact ((hq U hu ht i).preimage hd.injOn).subset fun n hn ↦ ⟨(e n).property.1, hn⟩

instance : FrechetUrysohnSpace (Wedge L R) where
  closure_subset_seqClosure S x hx := by
    by_cases h : x ∈ S
    · exact ⟨fun _ ↦ x, fun _ ↦ h, tendsto_const_nhds⟩
    have hn : ¬ IsOpen Sᶜ := fun ho ↦ by
      rw [(isOpen_compl_iff.mp ho).closure_eq] at hx
      exact h hx
    have ht : tip ∈ Sᶜ := by_contra fun h' ↦ hn (isolated h')
    have he : x = tip := by
      by_contra h'
      obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx {x} (isolated (by simpa using Ne.symm h')) rfl
      exact h ((mem_singleton_iff.mp hy) ▸ hy')
    subst x
    by_cases hl : Test R left Sᶜ
    · exact Test.seq (q := right) (F := L) (fun _ ho h' ↦ (ho h').2)
        (fun hr ↦ hn fun _ ↦ ⟨hl, hr⟩)
    · exact Test.seq (q := left) (F := R) (fun _ ho h' ↦ (ho h').1) hl

/-- A cofinite test on neighbourhoods gives convergence on each member. -/
theorem Test.converges {F : ι → Set E} {q : E → Wedge L R}
    (hq : ∀ U : Set (Wedge L R), IsOpen U → tip ∈ U → Test F q U)
    (i : ι) : Tendsto (fun d : F i ↦ q d.val) cofinite (𝓝 tip) := by
  refine tendsto_nhds.mpr fun U hu ht ↦ ?_
  exact ((hq U hu ht i).preimage
    (Subtype.val_injective (p := fun d ↦ d ∈ F i)).injOn).subset fun d h ↦ ⟨d.property, h⟩

/-- Intersections with opposite tests are finite, so each left L-set is closed. -/
theorem left_closed (cross : ∀ i j, (L i ∩ R j).Finite) (i : ι) :
    IsClosed ((left : E → Wedge L R) '' L i) := by
  apply isOpen_compl_iff.mp
  intro _
  have he : (left : E → Wedge L R) ⁻¹' (left '' L i) = L i := by ext d; simp
  have hz : (right : E → Wedge L R) ⁻¹' (left '' L i) = ∅ := by ext d; simp
  simp only [Test, compl_compl, he, hz, inter_empty]
  exact ⟨fun j ↦ by rw [inter_comm]; exact cross i j, fun _ ↦ finite_empty⟩

/-- Each right R-set is closed by the opposite test. -/
theorem right_closed (cross : ∀ i j, (L i ∩ R j).Finite) (i : ι) :
    IsClosed ((right : E → Wedge L R) '' R i) := by
  apply isOpen_compl_iff.mp
  intro _
  have he : (right : E → Wedge L R) ⁻¹' (right '' R i) = R i := by ext d; simp
  have hz : (left : E → Wedge L R) ⁻¹' (right '' R i) = ∅ := by ext d; simp
  simp only [Test, compl_compl, he, hz, inter_empty]
  exact ⟨fun _ ↦ finite_empty, fun j ↦ cross j i⟩

end General

end TopologyByExample.FrechetGap
