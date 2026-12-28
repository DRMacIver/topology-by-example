/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapThree
import Mathlib.Tactic

/-!
# Failure of the interval formula for transfinite binary covering dimension

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open Opit2Ch57To70
open scoped Ordinal

variable {Y : Type} [TopologicalSpace Y]

/-- The binary cover complementary to a disjoint pair. -/
def cover (A : Bool → Set Y) : Fin 2 → Set Y := ![(A true)ᶜ,(A false)ᶜ]

omit [TopologicalSpace Y] in
/-- The ordered pair can be recovered from the cover. -/
theorem cover_inj : Function.Injective (cover (Y := Y)) := by
  intro A B h
  funext i
  cases i
  · exact compl_injective (congrFun h 1)
  · exact compl_injective (congrFun h 0)

private theorem union_sides {A : Bool → Set Y} {W : Set (Set Y)}
    (ho : ∀ V ∈ W, IsOpen V ∧ ∃ U ∈ range (cover A), V ⊆ U)
    (hd : W.PairwiseDisjoint id) :
    ∃ P Q : Set Y, Sides A P Q ∧ ⋃₀ W ⊆ P ∪ Q := by
  let S := {V | V ∈ W ∧ V ⊆ (A true)ᶜ}
  have hs : ∀ V ∈ W \ S, V ⊆ (A false)ᶜ := by
    rintro V ⟨hv,hn⟩
    obtain ⟨U,⟨i,rfl⟩,hi⟩ := (ho V hv).2
    fin_cases i
    · exact (hn ⟨hv,hi⟩).elim
    · exact hi
  refine ⟨⋃₀ S,⋃₀ (W \ S),⟨isOpen_sUnion fun V hv ↦ (ho V hv.1).1,
    isOpen_sUnion fun V hv ↦ (ho V hv.1).1,?_,?_,?_⟩,?_⟩
  · apply disjoint_left.mpr
    rintro x ⟨V,hv,hx⟩ ⟨U,hu,hy⟩
    exact disjoint_left.mp (hd hv.1 hu.1 (fun h ↦ hu.2 (h ▸ hv))) hx hy
  · exact disjoint_left.mpr fun _ ⟨_,hv,hx⟩ ↦ hv.2 hx
  · exact disjoint_left.mpr fun _ ⟨V,hv,hx⟩ ↦ hs V hv hx
  · rintro x ⟨V,hv,hx⟩
    by_cases h : V ∈ S
    · exact .inl ⟨V,h,hx⟩
    · exact .inr ⟨V,⟨hv,h⟩,hx⟩

/-- The binary cover rank of a space with three such pairs exceeds ω + 2. -/
theorem Challenge.dim (h : Challenge Y) : ¬ TransfiniteDimMLe 2 (ω + 1 + 1) Y := by
  apply h.high cover cover_inj
  intro n A hg hh
  refine ⟨finite_range _,range_nonempty _,?_,?_⟩
  · rintro _ ⟨i,rfl⟩
    constructor
    · intro j
      fin_cases j
      · exact (hg i).2.1.isOpen_compl
      · exact (hg i).1.isOpen_compl
    · apply iUnion_eq_univ_iff.mpr
      intro y
      by_cases hy : y ∈ A i true
      · exact ⟨1,disjoint_right.mp (hg i).2.2 hy⟩
      · exact ⟨0,hy⟩
  · rintro ⟨W,hw,he⟩
    let d := rangeFactorization (cover ∘ A)
    choose U V hs ht using fun i ↦ union_sides (A := A i) (hw (d i)).1 (hw (d i)).2
    refine hh ⟨U,V,hs,fun y ↦ ?_⟩
    obtain ⟨r,hr⟩ := iUnion_eq_univ_iff.mp he y
    obtain ⟨i,rfl⟩ := rangeFactorization_surjective (f := cover ∘ A) r
    exact ⟨i,ht i hr⟩

/-- A least ordinal realizing a given property below a known upper bound. -/
theorem least_rank {R : Ordinal.{0} → Prop} {γ : Ordinal.{0}} (h : R γ) :
    ∃ α, α ≤ γ ∧ R α ∧ ∀ β < α, ¬ R β := by
  obtain ⟨α,ha,hm⟩ := wellFounded_lt.has_min {β | R β} ⟨γ,h⟩
  exact ⟨α,le_of_not_gt (hm γ h),ha,fun β hβ hb ↦ hm β hb hβ⟩

/-- The interval product formula fails for binary covers. -/
theorem op3351 : ¬ FedorchukTransfiniteDimMProductInterval := by
  intro h
  obtain ⟨X,t,hn,hc,hm,hs,ht⟩ := compactum
  let _ := metrizableSpaceMetric X
  obtain ⟨α,ha,hd,hmin⟩ := least_rank (R := fun β ↦ TransfiniteDimMLe 2 β X) (Gap.dim_two hs)
  obtain ⟨r,hr,hp⟩ := (h 2 le_rfl X α hn hc hm hd hmin).1
  exact ht.dim ⟨r,hr.trans (add_le_add_left ha 1),hp⟩

end TopologyByExample.OpenProblems.Resolved.GapProduct
