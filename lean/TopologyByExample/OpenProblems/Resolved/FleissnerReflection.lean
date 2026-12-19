/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Hausdorff and regular forms of Fleissner's reflection problem

Fix a closed discrete set D in a first-countable Hausdorff space. If all
countable subsets of D have pairwise disjoint open expansions, every
point of D has a neighbourhood whose closure misses the rest of D.
Otherwise a countable local basis would supply countably many witnesses
to the failure of separation.

Isolating every point outside D now gives a regular first-countable
topology. The small closed discrete sets remain separable by disjoint
neighbourhoods, and a separation of D in the refined topology yields
one in the original topology. Thus TBE-OP-0098 and TBE-OP-0124 are equivalent.

This file was written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.FleissnerReflection

open Set Filter Topology TopologicalSpace Cardinal
open SetTheoreticFlagship CardinalInvariantsAndPartitions

variable {X : Type} [TopologicalSpace X] {D : Set X}

private def Expands (E : Set X) : Prop :=
  ∃ U : E → Set X, (∀ x : E, IsOpen (U x) ∧ (x : X) ∈ U x) ∧
    Pairwise (fun x y ↦ Disjoint (U x) (U y))

private def SmallExpansions (X : Type) [TopologicalSpace X] : Prop :=
  ∀ E : Set X, IsClosed E → IsDiscrete E → #E ≤ ℵ₁ → Expands E

private theorem expand_subset (h : SmallExpansions X) (hc : IsClosed D) (hd : IsDiscrete D)
    {E : Set X} (hE : E ⊆ D) (he : #E ≤ ℵ₁) : Expands E :=
  h E (isClosed_of_subset_discrete_closed hE hd hc) (hd.mono hE) he

/-- First countability reduces failure to avoid the other points of D to countably
many of them. -/
private theorem avoid [FirstCountableTopology X] (h : SmallExpansions X)
    (hc : IsClosed D) (hd : IsDiscrete D) {x : X} (hx : x ∈ D) :
    ∃ U ∈ 𝓝 x, ∀ y ∈ D, y ≠ x → Uᶜ ∈ 𝓝 y := by
  obtain ⟨V, ho, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  by_contra! hn
  choose y hy hne hbad using fun n ↦ hn (V n) ((ho n).2.mem_nhds (ho n).1)
  let E := insert x (range y)
  have hE : E ⊆ D := insert_subset hx (range_subset_iff.mpr hy)
  have he : #E ≤ ℵ₁ :=
    (le_aleph0_iff_set_countable.mpr ((countable_range y).insert x)).trans aleph0_lt_aleph_one.le
  obtain ⟨U, hu, hdj⟩ := expand_subset h hc hd hE he
  let p : E := ⟨x, mem_insert _ _⟩
  obtain ⟨n, hsub⟩ := hb.mem_iff.mp ((hu p).1.mem_nhds (hu p).2)
  let q : E := ⟨y n, mem_insert_of_mem _ (mem_range_self n)⟩
  have hdq := hdj (show q ≠ p from fun e ↦ hne n (congrArg Subtype.val e))
  exact hbad n (mem_of_superset ((hu q).1.mem_nhds (hu q).2)
    (fun _ hw hv ↦ disjoint_left.mp hdq hw (hsub hv)))

/-- Only the points of D retain their original neighbourhood filters. -/
@[instance_reducible] private def isolate (D : Set X) : TopologicalSpace X where
  IsOpen U := ∀ x ∈ D, x ∈ U → U ∈ 𝓝 x
  isOpen_univ _ _ _ := univ_mem
  isOpen_inter _ _ ha hb x hx hxab := inter_mem (ha x hx hxab.1) (hb x hx hxab.2)
  isOpen_sUnion _ h x hx := by
    rintro ⟨U, hu, hxu⟩
    exact mem_of_superset (h U hu x hx hxu) (subset_sUnion_of_mem hu)

private theorem still_open {U : Set X} (h : IsOpen U) : IsOpen[isolate D] U :=
  fun _ _ hx ↦ h.mem_nhds hx

private theorem still_closed {U : Set X} (h : IsClosed U) : IsClosed[isolate D] U :=
  @IsClosed.mk X (isolate D) _ (still_open h.isOpen_compl)

private theorem isolated {x : X} (hx : x ∉ D) : IsOpen[isolate D] ({x} : Set X) := by
  rintro _ hy rfl
  exact (hx hy).elim

private theorem unchanged {x : X} (hx : x ∈ D) :
    @nhds X (isolate D) x = 𝓝 x := by
  apply Filter.ext
  intro A
  constructor
  · intro h
    obtain ⟨U, hu, ho, hU⟩ := (@mem_nhds_iff X (isolate D) _ _).mp h
    exact mem_of_superset (ho x hx hU) hu
  · intro h
    obtain ⟨U, hu, ho, hU⟩ := mem_nhds_iff.mp h
    exact (@mem_nhds_iff X (isolate D) _ _).mpr ⟨U, hu, still_open ho, hU⟩

private theorem first_countable [FirstCountableTopology X] (D : Set X) :
    @FirstCountableTopology X (isolate D) := by
  refine @FirstCountableTopology.mk X (isolate D) ?_
  intro x
  by_cases hx : x ∈ D
  · rw [unchanged hx]
    infer_instance
  · have he : @nhds X (isolate D) x = pure x := by
      have hi := isolated hx
      let := isolate D
      apply Filter.ext
      intro A
      exact ⟨fun h ↦ mem_pure.mpr (mem_of_mem_nhds h), fun h ↦
        mem_of_superset (hi.mem_nhds rfl) (singleton_subset_iff.mpr (mem_pure.mp h))⟩
    rw [he]
    infer_instance

private theorem regular [T1Space X] [FirstCountableTopology X] (h : SmallExpansions X)
    (hc : IsClosed D) (hd : IsDiscrete D) : @RegularSpace X (isolate D) := by
  apply @RegularSpace.of_exists_mem_nhds_isClosed_subset X (isolate D)
  intro x A ha
  by_cases hx : x ∈ D
  · rw [unchanged hx] at ha ⊢
    obtain ⟨U, hu, havoid⟩ := avoid h hc hd hx
    refine ⟨U ∩ A, inter_mem hu ha, @IsClosed.mk X (isolate D) _ ?_, inter_subset_right⟩
    intro y hy hy'
    have hne : y ≠ x := by
      rintro rfl
      exact hy' ⟨mem_of_mem_nhds hu, mem_of_mem_nhds ha⟩
    exact mem_of_superset (havoid y hy hne) (compl_subset_compl.mpr inter_subset_left)
  · exact ⟨{x}, @IsOpen.mem_nhds X (isolate D) _ _ (isolated hx) rfl,
      still_closed isClosed_singleton, singleton_subset_iff.mpr
        (@mem_of_mem_nhds X (isolate D) _ _ ha)⟩

private theorem small_refined (h : SmallExpansions X) (hc : IsClosed D) (hd : IsDiscrete D) :
    @SmallExpansions X (isolate D) := by
  classical
  intro E he hed hk
  obtain ⟨U, ho, hdj⟩ := expand_subset h hc hd (inter_subset_right (s := E))
    ((mk_le_mk_of_subset inter_subset_left).trans hk)
  have hU := fun x ↦ still_open (D := D) (ho x).1
  have hi := fun x ↦ @isolated X _ D x
  let := isolate D
  have hA : IsClosed (E \ D) := isClosed_of_subset_discrete_closed sdiff_subset hed he
  let V (x : E) : Set X :=
    if hx : x.val ∈ D then U ⟨x.val, x.property, hx⟩ ∩ (E \ D)ᶜ else {x.val}
  refine ⟨V, fun x ↦ ?_, ?_⟩
  · unfold V
    split
    · rename_i hx
      exact ⟨(hU _).inter hA.isOpen_compl,
        (ho _).2, fun hx' ↦ hx'.2 hx⟩
    · rename_i hx
      exact ⟨hi _ hx, rfl⟩
  · intro x y hxy
    unfold V
    split <;> split
    · exact (hdj (fun e ↦ hxy (Subtype.ext (congrArg (fun z : ↥(E ∩ D) ↦ z.val) e)))).mono
        inter_subset_left inter_subset_left
    · rename_i _ hy
      exact disjoint_singleton_right.mpr fun hw ↦ hw.2 ⟨y.property, hy⟩
    · rename_i hx _
      exact disjoint_singleton_left.mpr fun hw ↦ hw.2 ⟨x.property, hx⟩
    · exact disjoint_singleton.mpr (fun heq ↦ hxy (Subtype.ext heq))

private theorem transfer [T2Space X] [FirstCountableTopology X]
    (hr : FleissnerFirstCountableCollectionwiseHausdorffReflection)
    (h : SmallExpansions X) (hc : IsClosed D) (hd : IsDiscrete D) : Expands D := by
  have ht : @T1Space X (isolate D) :=
    @T1Space.mk X (isolate D) (fun _ ↦ still_closed isClosed_singleton)
  have hd' : @IsDiscrete X (isolate D) D := by
    apply (@isDiscrete_iff_forall_mem_exists_isOpen X (isolate D) D).mpr
    intro x hx
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
    exact ⟨U, still_open hu, he⟩
  obtain ⟨U, ho, hdj⟩ := @hr X (isolate D) (regular h hc hd) ht
    (first_countable D) (small_refined h hc hd) D (still_closed hc) hd'
  refine ⟨fun x ↦ interior (U x), fun x ↦ ⟨isOpen_interior, ?_⟩, ?_⟩
  · exact mem_interior_iff_mem_nhds.mpr ((ho x).1 x x.property (ho x).2)
  · exact fun _ _ hxy ↦ (hdj hxy).mono interior_subset interior_subset

/-- The regular T₁ formulation and the Hausdorff formulation of first-countable
collectionwise Hausdorff reflection are equivalent. -/
public theorem op0124_iff_op0098 :
    FleissnerFirstCountableCollectionwiseHausdorffReflection ↔ FleissnerAlephOneCwhReflection := by
  constructor
  · intro hr Y _ _ _ h D hc hd
    exact transfer hr h hc hd
  · intro hh Y _ _ _ hf h
    exact hh Y inferInstance hf h

assert_standard_axioms op0124_iff_op0098

end TopologyByExample.OpenProblems.Resolved.FleissnerReflection
