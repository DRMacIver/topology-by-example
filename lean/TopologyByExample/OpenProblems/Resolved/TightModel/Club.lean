/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Hull
import Mathlib.Data.Set.FiniteExhaustion

/-!
# A club of closed subunions suffices

We use the countable-set club formulation of Fleissner's Axiom R. The passage
from a club to paracompactness follows the reflection method of F. D. Tall,
*PFA(S)[S] and locally compact normal spaces*, §2.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

variable {I X : Type} [TopologicalSpace X]

/-- The union of the members of an indexed family with indices in a given set. -/
def part (U : I → Set X) (A : Set I) : Set X := ⋃ i ∈ A, U i

omit [TopologicalSpace X] in
/-- Subunions increase with the index set. -/
theorem part_mono (U : I → Set X) : Monotone (part U) :=
  fun _ _ h ↦ biUnion_subset_biUnion_left h

/-- Open pieces give open subunions. -/
theorem open_part {U : I → Set X} (ho : ∀ i, IsOpen (U i)) (A : Set I) :
    IsOpen (part U A) := isOpen_biUnion fun i _ ↦ ho i

/-- Countable unions of Lindelöf pieces are Lindelöf. -/
theorem lindelof_part {U : I → Set X} (hl : ∀ i, IsLindelof (U i)) {A : Set I}
    (ha : A.Countable) : IsLindelof (part U A) := by
  have := ha.to_subtype
  unfold part
  rw [biUnion_eq_iUnion]
  exact isLindelof_iUnion fun i ↦ hl i

/-- A club of countable subsets of B, including finite subsets among the possible members. -/
structure ClubOn (B : Set I) (C : Set (Set I)) : Prop where
  /-- Membership bounds. -/
  small : ∀ A ∈ C, A ⊆ B ∧ A.Countable
  /-- Every countable subset can be enlarged to a member. -/
  extend : ∀ A ⊆ B, A.Countable → ∃ D ∈ C, A ⊆ D
  /-- Closure under increasing countable unions. -/
  chain : ∀ f : ℕ → Set I, Monotone f → (∀ n, f n ∈ C) → (⋃ n, f n) ∈ C

/-- The dual formulation of Fleissner's Axiom R. If the good countable sets
contain a club on each member of a tight cofinal family, they contain a club globally. -/
def Reflection : Prop :=
  ∀ (J : Type) (G Γ : Set (Set J)),
    (∀ B ∈ Γ, #B ≤ ℵ₁) →
    (∀ A : Set J, #A ≤ ℵ₁ → ∃ B ∈ Γ, A ⊆ B) →
    (∀ f : OrdinalCombinatorics.OmegaOne → Set J, Monotone f → (∀ a, f a ∈ Γ) → (⋃ a, f a) ∈ Γ) →
    (∀ B ∈ Γ, ∃ C ⊆ G, ClubOn B C) →
    ∃ C ⊆ G, ClubOn Set.univ C

private theorem monotone_choice {C : Set (Set I)} (h : ClubOn Set.univ C) :
    ∃ c : Finset I → Set I, Monotone c ∧ ∀ s, c s ∈ C ∧ ↑s ⊆ c s := by
  classical
  let D := {s : Set I // s ∈ C}
  have pick (s : Finset I) (g : ∀ t : Finset I, t ⊂ s → D) :
      ∃ d : D, ↑s ⊆ d.val ∧ ∀ t ht, (g t ht).val ⊆ d.val := by
    have ht : {t : Finset I | t ⊂ s}.Countable :=
      (s.powerset.finite_toSet.countable).mono fun t hts ↦ Finset.mem_powerset.mpr hts.1
    let A := (s : Set I) ∪ ⋃ t, ⋃ ht : t ⊂ s, (g t ht).val
    have ha : A.Countable := s.finite_toSet.countable.union
      (ht.biUnion fun t hts ↦ (h.small _ (g t hts).property).2)
    obtain ⟨d, hd, hsub⟩ := h.extend A (subset_univ _) ha
    exact ⟨⟨d, hd⟩, subset_union_left.trans hsub,
      fun t hts ↦ fun i hi ↦ hsub (Or.inr (mem_iUnion₂.mpr ⟨t, hts, hi⟩))⟩
  choose step hs hg using pick
  let f : Finset I → D := fun s ↦ s.strongInductionOn (p := fun _ ↦ D) step
  have he (s : Finset I) : f s = step s (fun t _ ↦ f t) :=
    Finset.strongInductionOn_eq (p := fun _ ↦ D) s step
  refine ⟨fun s ↦ (f s).val, ?_, fun s ↦ ⟨(f s).property, ?_⟩⟩
  · intro s t hst
    change (f s).val ⊆ (f t).val
    rcases eq_or_lt_of_le hst with rfl | hlt
    · exact Subset.rfl
    rw [he t]
    exact hg t (fun u _ ↦ f u) s hlt
  · change ↑s ⊆ (f s).val
    rw [he s]
    exact hs s _

/-- A club of countable closed subunions of a Lindelöf open cover gives
paracompactness in a regular countably tight space. -/
theorem paracompact_of_club [RegularSpace X] [ht : CountablyTightSpace X]
    (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hl : ∀ i, IsLindelof (U i))
    (hu : ⋃ i, U i = Set.univ) {C : Set (Set I)} (h : ClubOn Set.univ C)
    (hg : ∀ A ∈ C, IsClosed (part U A)) : ParacompactSpace X := by
  classical
  obtain ⟨c, hm, hc⟩ := monotone_choice h
  let d (A : Set I) : Set I := ⋃ s : Finset I, ⋃ _ : ↑s ⊆ A, c s
  have hd : Monotone d := by
    intro A B hab i hi
    obtain ⟨s, hs, hsi⟩ := mem_iUnion₂.mp hi
    exact mem_iUnion₂.mpr ⟨s, hs.trans hab, hsi⟩
  have hsmall (A : Set I) (ha : A.Countable) : d A ∈ C := by
    let E := ha.finiteExhaustion
    let f (n : ℕ) := (E.finite n).toFinset
    have hf : Monotone f := fun _ _ hle ↦ Set.Finite.toFinset_mono (E.mono hle)
    suffices d A = ⋃ n, c (f n) by
      rw [this]
      exact h.chain (c ∘ f) (hm.comp hf) fun n ↦ (hc _).1
    apply Subset.antisymm
    · intro i hi
      obtain ⟨s, hs, hsi⟩ := mem_iUnion₂.mp hi
      have bound : ∃ n, s ⊆ f n := by
        clear hsi
        induction s using Finset.induction_on with
        | empty => exact ⟨0, Finset.empty_subset _⟩
        | @insert a s _ ih =>
          obtain ⟨n, hn⟩ := ih (fun x hx ↦ hs (Finset.mem_insert_of_mem hx))
          have ha' : a ∈ ⋃ n, E n := E.iUnion_eq.symm ▸ hs (Finset.mem_insert_self a s)
          obtain ⟨m, hma⟩ := mem_iUnion.mp ha'
          refine ⟨max m n, Finset.insert_subset ?_ (hn.trans (hf (le_max_right _ _)))⟩
          exact (E.finite _).mem_toFinset.mpr (E.mono (le_max_left _ _) hma)
      obtain ⟨n, hn⟩ := bound
      exact mem_iUnion.mpr ⟨n, hm hn hsi⟩
    · refine iUnion_subset fun n ↦ ?_
      have hs : ↑(f n) ⊆ A := by
        unfold f
        rw [Set.Finite.coe_toFinset]
        exact (subset_iUnion E n).trans E.iUnion_eq.subset
      exact fun i hi ↦ mem_iUnion₂.mpr ⟨f n, hs, hi⟩
  let F := part U ∘ d
  have hmono : Monotone F := (part_mono U).comp hd
  have hf (A : Set I) (x : X) (hx : x ∈ F A) : ∃ s ⊆ A, s.Finite ∧ x ∈ F s := by
    obtain ⟨i, hi, hix⟩ := mem_iUnion₂.mp hx
    obtain ⟨s, hs, hsi⟩ := mem_iUnion₂.mp hi
    exact ⟨↑s, hs, s.finite_toSet, mem_iUnion₂.mpr ⟨i,
      mem_iUnion₂.mpr ⟨s, Subset.rfl, hsi⟩, hix⟩⟩
  have hcl (A : Set I) : IsClopen (F A) := by
    refine ⟨?_, open_part ho _⟩
    rw [← closure_eq_iff_isClosed]
    refine Subset.antisymm (fun x hx ↦ ?_) subset_closure
    obtain ⟨D, hdA, hD, hxD⟩ := ht.out _ x hx
    choose s hs hfin hmem using fun y : D ↦ hf A y.val (hdA y.property)
    have := hD.to_subtype
    have ha := countable_iUnion fun y ↦ (hfin y).countable
    have hsub : D ⊆ F (⋃ y, s y) :=
      fun y hy ↦ hmono (subset_iUnion s ⟨y, hy⟩) (hmem ⟨y, hy⟩)
    exact hmono (iUnion_subset hs) (closure_minimal hsub (hg _ (hsmall _ ha)) hxD)
  refine paracompact_of_finitary F hmono hcl
    (fun A ha ↦ lindelof_part hl (h.small _ (hsmall A ha)).2) hf Set.univ
    IsClosedEmbedding.id ?_
  rintro _ ⟨x, rfl⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ x)
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨{i}, subset_univ _,
    (hc {i}).2 (Finset.mem_singleton_self i)⟩, hi⟩

end TopologyByExample.TightReflection
