/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.OpenProblems.Resolved.CoherentGap
import TopologyByExample.OpenProblems.Resolved.GapGroup
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A normal Fréchet–Urysohn space outside every sequential group

Take two disjoint copies of the index set of a gap and give them one common
limit point. On the left require convergence along the second family, and
on the right along the first family. All other points are isolated.

If this space embeds in a topological group, the identity is in the closure
of the differences of corresponding points, by the gap condition. Yet any
countable family of pairs splits into two parts. In each part one coordinate
converges cofinitely to the common point and the other stays away from it.
No countable family of differences can therefore witness this closure.
This answers the Fréchet and sequential variants of Hrušák and Shibakov's
Question 20(b) in *Convergent sequences in groups and ideals*, p. 41.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.FrechetGap

private inductive Wedge {ι E : Type} (L R : ι → Set E) where
  | tip
  | left (d : E)
  | right (d : E)

open Wedge

section General

variable {ι E : Type} {L R : ι → Set E}

private def Test (F : ι → Set E) (q : E → Wedge L R) (U : Set (Wedge L R)) : Prop :=
  ∀ i, (F i ∩ q ⁻¹' Uᶜ).Finite

private theorem Test.mono {F : ι → Set E} {q : E → Wedge L R} {U V : Set (Wedge L R)}
    (h : Test F q U) (e : U ⊆ V) : Test F q V :=
  fun i ↦ (h i).subset fun _ hd ↦ ⟨hd.1, fun hv ↦ hd.2 (e hv)⟩

private theorem Test.inter {F : ι → Set E} {q : E → Wedge L R} {U V : Set (Wedge L R)}
    (h : Test F q U) (g : Test F q V) : Test F q (U ∩ V) := by
  intro i
  rw [compl_inter, preimage_union, inter_union_distrib_left]
  exact (h i).union (g i)

private instance : TopologicalSpace (Wedge L R) where
  IsOpen U := tip ∈ U → Test R left U ∧ Test L right U
  isOpen_univ := by simp [Test]
  isOpen_inter _ _ hu hv h := ⟨(hu h.1).1.inter (hv h.2).1, (hu h.1).2.inter (hv h.2).2⟩
  isOpen_sUnion _ hh h := by
    obtain ⟨U, hu, ht⟩ := mem_sUnion.mp h
    exact ⟨((hh U hu) ht).1.mono (subset_sUnion_of_mem hu),
      ((hh U hu) ht).2.mono (subset_sUnion_of_mem hu)⟩

private theorem isolated {U : Set (Wedge L R)} (h : tip ∉ U) : IsOpen U :=
  fun ht ↦ (h ht).elim

private instance : T1Space (Wedge L R) where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro _
    simp only [Test, compl_compl]
    have hl : Function.Injective (left : E → Wedge L R) := fun _ _ h ↦ left.inj h
    have hr : Function.Injective (right : E → Wedge L R) := fun _ _ h ↦ right.inj h
    exact ⟨fun _ ↦ ((finite_singleton x).preimage hl.injOn).inter_of_right _,
      fun _ ↦ ((finite_singleton x).preimage hr.injOn).inter_of_right _⟩

private instance : NormalSpace (Wedge L R) where
  normal s t hs ht hd := by
    by_cases h : tip ∈ s
    · exact ⟨tᶜ, t, ht.isOpen_compl, isolated (disjoint_left.mp hd h),
        subset_compl_iff_disjoint_right.mpr hd, Subset.rfl, disjoint_compl_left⟩
    · exact ⟨s, sᶜ, isolated h, hs.isOpen_compl, Subset.rfl,
        subset_compl_iff_disjoint_right.mpr hd.symm, disjoint_compl_right⟩

private theorem Test.seq {F : ι → Set E} {q : E → Wedge L R}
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

private instance : FrechetUrysohnSpace (Wedge L R) where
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

private theorem Test.converges {F : ι → Set E} {q : E → Wedge L R}
    (hq : ∀ U : Set (Wedge L R), IsOpen U → tip ∈ U → Test F q U)
    (i : ι) : Tendsto (fun d : F i ↦ q d.val) cofinite (𝓝 tip) := by
  refine tendsto_nhds.mpr fun U hu ht ↦ ?_
  exact ((hq U hu ht i).preimage
    (Subtype.val_injective (p := fun d ↦ d ∈ F i)).injOn).subset fun d h ↦ ⟨d.property, h⟩

private theorem left_closed (cross : ∀ i j, (L i ∩ R j).Finite) (i : ι) :
    IsClosed ((left : E → Wedge L R) '' L i) := by
  apply isOpen_compl_iff.mp
  intro _
  have he : (left : E → Wedge L R) ⁻¹' (left '' L i) = L i := by ext d; simp
  have hz : (right : E → Wedge L R) ⁻¹' (left '' L i) = ∅ := by ext d; simp
  simp only [Test, compl_compl, he, hz, inter_empty]
  exact ⟨fun j ↦ by rw [inter_comm]; exact cross i j, fun _ ↦ finite_empty⟩

private theorem right_closed (cross : ∀ i j, (L i ∩ R j).Finite) (i : ι) :
    IsClosed ((right : E → Wedge L R) '' R i) := by
  apply isOpen_compl_iff.mp
  intro _
  have he : (right : E → Wedge L R) ⁻¹' (right '' R i) = R i := by ext d; simp
  have hz : (left : E → Wedge L R) ⁻¹' (right '' R i) = ∅ := by ext d; simp
  simp only [Test, compl_compl, he, hz, inter_empty]
  exact ⟨fun _ ↦ finite_empty, fun j ↦ cross j i⟩

private theorem large {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    (e : Wedge L R → G) (he : Continuous e)
    (gap : ∀ S T : Set E, (∀ i, (R i ∩ S).Finite) → (∀ i, (L i ∩ T).Finite) →
      ∃ d, d ∉ S ∧ d ∉ T) :
    (1 : G) ∈ closure (range (fun d ↦ (e (left d))⁻¹ * e (right d))) := by
  let f : Wedge L R × Wedge L R → G := fun p ↦ (e p.1)⁻¹ * e p.2
  have hf : Continuous f := (he.comp continuous_fst).inv.mul (he.comp continuous_snd)
  apply mem_closure_iff.mpr
  intro U hu h
  have hu' : f ⁻¹' U ∈ 𝓝 (tip, tip) :=
    (hu.preimage hf).mem_nhds (by simpa [f])
  rw [nhds_prod_eq] at hu'
  obtain ⟨V, hv, W, hw, hsub⟩ := mem_prod_iff.mp hu'
  obtain ⟨V', hv', hvo, hvt⟩ := mem_nhds_iff.mp hv
  obtain ⟨W', hw', hwo, hwt⟩ := mem_nhds_iff.mp hw
  obtain ⟨d, hd, hd'⟩ := gap _ _ (hvo hvt).1 (hwo hwt).2
  exact ⟨_, hsub (a := (left d, right d)) ⟨hv' (not_not.mp hd), hw' (not_not.mp hd')⟩,
    mem_range_self d⟩

end General

private theorem missed {G : Type} [TopologicalSpace G] {e : Wedge A B → G} (he : IsEmbedding e)
    {q : D → Wedge A B} {S : Set D} (hc : IsClosed (q '' S)) (ht : tip ∉ q '' S) :
    e tip ∉ closure ((fun d ↦ e (q d)) '' S) := by
  have h : tip ∉ closure (q '' S) := by rwa [hc.closure_eq]
  rw [he.closure_eq_preimage_closure_image, image_image] at h
  exact h

private theorem no_embedding {G : Type} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [T2Space G] [CountablyTightSpace G] {e : Wedge A B → G} (he : IsEmbedding e) : False := by
  let x (d : D) := e (left d)
  let y (d : D) := e (right d)
  let f (d : D) := (x d)⁻¹ * y d
  have hn : ∀ d, x d ≠ y d := fun d h ↦ by cases he.injective h
  obtain ⟨C, hC, hc, ht⟩ := CountablyTightSpace.out (range f) 1 (large e he.continuous gap)
  -- Select one pair for each difference in the countable witness.
  have pick (z : C) : ∃ d : D, f d = z.val := hC z.property
  choose d hd using pick
  have : Countable C := hc
  obtain ⟨i, hi⟩ := cover (range d) (countable_range d)
  have hsub : C ⊆ f '' A i ∪ f '' B i := by
    rw [← image_union]
    intro z hz
    exact ⟨d ⟨z, hz⟩, hi (mem_range_self _), hd ⟨z, hz⟩⟩
  have h := closure_mono hsub ht
  rw [closure_union] at h
  rcases h with ha | hb
  · have hr := Test.converges (L := A) (R := B) (q := right) (F := A)
      (fun _ ho h ↦ (ho h).2) i
    exact avoids_one x y (e tip) (A i) hn
      (missed he (left_closed cross i) (by simp)) ((he.continuous.tendsto tip).comp hr) ha
  · have hl := Test.converges (L := A) (R := B) (q := left) (F := B)
      (fun _ ho h ↦ (ho h).1) i
    exact avoids_one' x y (e tip) (B i) hn
      ((he.continuous.tendsto tip).comp hl) (missed he (right_closed cross i) (by simp)) hb

open QagtPartQ3

/-- The obstruction only uses countable tightness of the ambient group. -/
public theorem no_countably_tight_group :
    ∃ (X : Type) (_ : TopologicalSpace X),
      NormalSpace X ∧ T1Space X ∧ FrechetUrysohnSpace X ∧
      ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
        IsTopologicalGroup G ∧ T2Space G ∧ CountablyTightSpace G ∧ IsEmbedding e := by
  refine ⟨Wedge A B, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩
  rintro ⟨G, _, _, e, _, _, _, he⟩
  exact no_embedding he

/-- TBE-OP-11158. The wedge is Fréchet–Urysohn and cannot embed in any sequential group. -/
public theorem op11158 : HrusakShibakovNormalFrechetNotEmbedInSeqGroupZfc := by
  obtain ⟨X, t, hn, ht, hf, h⟩ := no_countably_tight_group
  refine ⟨X, t, hn, ht, hf, ?_⟩
  rintro ⟨G, g, s, e, hg, hh, _, he⟩
  exact h ⟨G, g, s, e, hg, hh, CompactHausdorff.sequential_countablyTight, he⟩

/-- TBE-OP-11159. The same space is sequential. -/
public theorem op11159 : HrusakShibakovNormalSequentialNotEmbedInSeqGroupZfc := by
  obtain ⟨X, _, hn, ht, _, he⟩ := op11158
  exact ⟨X, inferInstance, hn, ht, inferInstance, he⟩

assert_standard_axioms op11158
assert_standard_axioms op11159

end TopologyByExample.OpenProblems.Resolved.FrechetGap
