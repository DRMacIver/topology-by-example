/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Operations on the finite subsets of a set of a model

The set `finSubsetsIn M A` of the finite subsets of `A` in a transitive model `M` consists of all
finite subsets of `A`. It contains the empty set and the singletons, and it is closed under unions,
subsets and the addition of a point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
The finite image lemma was adapted from Gemini's proof in `FSRandom.TreeSpec` by
Codex (OpenAI's AI model) working under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A F G x : ZFSet.{u}}

/-- A finite set of members of `A` is a member of `finSubsetsIn M A`. -/
theorem mem_finSubsetsIn_of_finite (hA : A ∈ M) (hF : {x | x ∈ F}.Finite) (h : F ⊆ A) :
    F ∈ finSubsetsIn M A := by
  obtain ⟨B, hB, hf, he⟩ := exists_isFiniteIn_of_finite hF fun x hx ↦ trans hA (h hx)
  obtain rfl : B = F := ZFSet.ext he
  exact (mem_finSubsetsIn hA).mpr ⟨hB, h, hf⟩

/-- An image of a finite set of indices, all of whose values lie in `X`, is an
element of `finSubsetsIn M X`. The indexing function need not belong to the model. -/
theorem finset_image_mem_finSubsetsIn {ι : Type*}
    {X A : ZFSet.{u}} (hXM : X ∈ M) (S : Finset ι) (g : ι → ZFSet.{u})
    (hgX : ∀ i ∈ S, g i ∈ X) (hEq : ∀ z, z ∈ A ↔ ∃ i ∈ S, g i = z) :
    A ∈ finSubsetsIn M X := by
  refine mem_finSubsetsIn_of_finite hXM ((S.finite_toSet.image g).subset ?_) ?_
  · exact fun z hz ↦ (hEq z).mp hz
  · intro z hz
    obtain ⟨i, hi, rfl⟩ := (hEq z).mp hz
    exact hgX i hi

/-- The members of `finSubsetsIn M A` are the finite subsets of `A`. -/
theorem mem_finSubsetsIn_iff (hA : A ∈ M) :
    F ∈ finSubsetsIn M A ↔ F ⊆ A ∧ {x | x ∈ F}.Finite :=
  ⟨fun h ↦ ((mem_finSubsetsIn hA).mp h).2.imp_right IsFiniteIn.finite,
    fun h ↦ mem_finSubsetsIn_of_finite hA h.2 h.1⟩

/-- The members of `finSubsetsIn M A` are subsets of `A`. -/
theorem subset_of_mem_finSubsetsIn (hA : A ∈ M) (hF : F ∈ finSubsetsIn M A) : F ⊆ A :=
  ((mem_finSubsetsIn hA).mp hF).2.1

/-- The members of `finSubsetsIn M A` belong to the model. -/
theorem mem_of_mem_finSubsetsIn (hA : A ∈ M) (hF : F ∈ finSubsetsIn M A) : F ∈ M :=
  ((mem_finSubsetsIn hA).mp hF).1

/-- The members of `finSubsetsIn M A` are finite. -/
theorem finite_of_mem_finSubsetsIn (hA : A ∈ M) (hF : F ∈ finSubsetsIn M A) :
    {x | x ∈ F}.Finite :=
  ((mem_finSubsetsIn hA).mp hF).2.2.finite

/-- A subset of a finite subset is a finite subset. -/
theorem mem_finSubsetsIn_of_subset (hA : A ∈ M) (hF : F ∈ finSubsetsIn M A) (h : G ⊆ F) :
    G ∈ finSubsetsIn M A :=
  mem_finSubsetsIn_of_finite hA ((finite_of_mem_finSubsetsIn hA hF).subset fun _ hx ↦ h hx)
    fun _ hx ↦ subset_of_mem_finSubsetsIn hA hF (h hx)

/-- The empty set is a finite subset. -/
theorem empty_mem_finSubsetsIn (hA : A ∈ M) : ∅ ∈ finSubsetsIn M A :=
  (mem_finSubsetsIn hA).mpr ⟨empty_mem M, ZFSet.empty_subset A, isFiniteIn_empty⟩

/-- The union of two finite subsets is a finite subset. -/
theorem union_mem_finSubsetsIn (hA : A ∈ M) (hF : F ∈ finSubsetsIn M A)
    (hG : G ∈ finSubsetsIn M A) : F ∪ G ∈ finSubsetsIn M A :=
  mem_finSubsetsIn_of_finite hA
    (((finite_of_mem_finSubsetsIn hA hF).union (finite_of_mem_finSubsetsIn hA hG)).subset
      fun _ hx ↦ ZFSet.mem_union.mp hx)
    fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (subset_of_mem_finSubsetsIn hA hF ·)
      (subset_of_mem_finSubsetsIn hA hG ·)

/-- A finite subset with one more point is a finite subset. -/
theorem insert_mem_finSubsetsIn (hA : A ∈ M) (hx : x ∈ A) (hF : F ∈ finSubsetsIn M A) :
    insert x F ∈ finSubsetsIn M A :=
  mem_finSubsetsIn_of_finite hA
    (((finite_of_mem_finSubsetsIn hA hF).insert x).subset fun _ h ↦ ZFSet.mem_insert_iff.mp h)
    fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (· ▸ hx) (subset_of_mem_finSubsetsIn hA hF ·)

/-- The set of one point of `A` is a finite subset. -/
theorem singleton_mem_finSubsetsIn (hA : A ∈ M) (hx : x ∈ A) : {x} ∈ finSubsetsIn M A :=
  mem_finSubsetsIn_of_finite hA
    ((Set.finite_singleton x).subset fun _ h ↦ ZFSet.mem_singleton.mp h)
    fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hx

/-- A set of finitely many members of `A` is represented in `finSubsetsIn M A`. -/
theorem exists_mem_finSubsetsIn {S : Set ZFSet.{u}} (hA : A ∈ M) (hS : S.Finite)
    (h : ∀ x ∈ S, x ∈ A) : ∃ F ∈ finSubsetsIn M A, ∀ x, x ∈ F ↔ x ∈ S := by
  obtain ⟨F, -, -, hF⟩ := exists_isFiniteIn_of_finite hS fun x hx ↦ trans hA (h x hx)
  refine ⟨F, mem_finSubsetsIn_of_finite hA ?_ fun x hx ↦ h x ((hF x).mp hx), hF⟩
  exact hS.subset fun x hx ↦ (hF x).mp hx

/-- A set of the model with only finitely many members is countable in the model. -/
theorem isCountableIn_of_finite (hA : A ∈ M) (h : {x | x ∈ A}.Finite) : IsCountableIn M A :=
  isCountableIn_of_isFiniteIn hA (isFiniteIn_of_finite hA h)

end TopologyByExample.Forcing
