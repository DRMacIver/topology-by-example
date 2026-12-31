/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDichotomy.Supports

/-!
# Points and sets chosen from a support

Each support provides a point, a member of the hereditary family and
a countable ordinal. Four codes suffice to record the support, along
with all these labels, in any larger support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.AlphaDichotomy

open SetTheory

universe u

namespace Setup.Support

variable {X : Type u} {D : Setup X}

open Code

variable (M : D.Support)

/-- The points named by a support. -/
def pts : Set X := pt ⁻¹' M.val

/-- The tests named by a support. -/
def tests : Set (Set X) := test ⁻¹' M.val

theorem tests_count : M.tests.Countable :=
  M.count.preimage (show Function.Injective (@test X) from fun _ _ ↦ test.inj)

theorem nonempty : M.val.Nonempty :=
  ⟨_, M.closed _ (empty_subset _) finite_empty (mem_insert _ _)⟩

theorem model_mem {e : ℕ → Code X} (h : model e ∈ M.val) : range e ⊆ M.val :=
  fun _ he ↦ M.closed {model e} (singleton_subset_iff.mpr h) (finite_singleton _)
    (mem_insert_of_mem _ (Or.inl (Or.inl (Or.inl (Or.inl (mem_iUnion₂.mpr ⟨e, rfl, he⟩))))))

theorem singleton_mem {x : X} (h : x ∈ M.pts) : {x} ∈ M.tests :=
  M.closed {pt x} (singleton_subset_iff.mpr h) (finite_singleton _)
    (mem_insert_of_mem _ (Or.inl (Or.inl (Or.inl (Or.inr ⟨x, rfl, rfl⟩)))))

theorem sample_mem {A : Set X} (h : A ∈ M.tests) :
    D.sample A ∈ M.tests ∧ D.sample A ⊆ M.pts := by
  have hs : insert (test (D.sample A)) (pt '' D.sample A) ⊆ M.val := by
    intro c hc
    exact M.closed {test A} (singleton_subset_iff.mpr h) (finite_singleton _)
      (mem_insert_of_mem _ (Or.inl (Or.inl (Or.inr (mem_iUnion₂.mpr ⟨A, rfl, hc⟩)))))
  exact ⟨hs (mem_insert _ _), fun _ hx ↦ hs (mem_insert_of_mem _ (mem_image_of_mem pt hx))⟩

theorem inter_mem {A B : Set X} (ha : A ∈ M.tests) (hb : B ∈ M.tests) :
    A ∩ B ∈ M.tests :=
  M.closed {test A, test B} (insert_subset ha (singleton_subset_iff.mpr hb))
    ((finite_singleton _).insert _)
    (mem_insert_of_mem _ (Or.inl (Or.inr (mem_iUnion₂.mpr ⟨A, mem_insert _ _,
      mem_iUnion₂.mpr ⟨B, mem_insert_of_mem _ rfl, rfl⟩⟩))))

theorem choices_mem {P : Set X → Prop} (hp : rule P ∈ M.val) {w : Set X}
    (hw : w ⊆ M.pts) (hf : w.Finite) (n : ℕ) : D.choices P n w ∈ M.tests := by
  let s := insert (rule P) (pt '' w)
  have hs : s ⊆ M.val := insert_subset hp (image_subset_iff.mpr hw)
  have hs' : w ⊆ pt ⁻¹' s := fun _ h ↦ mem_insert_of_mem _ (mem_image_of_mem pt h)
  exact M.closed _ hs ((hf.image _).insert _)
    (mem_insert_of_mem _ (Or.inr (mem_iUnion₂.mpr ⟨P, mem_insert _ _,
      mem_iUnion₂.mpr ⟨w, ⟨hf, hs'⟩, n, rfl⟩⟩)))

/-- A point outside every named small set. -/
def point : X := (D.away M.tests M.tests_count).choose

theorem avoid {A : Set X} (ha : A ∈ M.tests) (hs : Small D.I A) : M.point ∉ A :=
  (D.away M.tests M.tests_count).choose_spec A ha hs

/-- A member of the hereditary family meeting every named infinite member infinitely. -/
def side : Set X := (D.hit M.tests M.tests_count).choose

theorem side_mem : M.side ∈ D.I := (D.hit M.tests M.tests_count).choose_spec.1

theorem large_inter {A : Set X} (ha : A ∈ M.tests) (hi : A ∈ D.I) (he : A.Infinite) :
    (A ∩ M.side).Infinite := (D.hit M.tests M.tests_count).choose_spec.2 A ha hi he

/-- An enumeration of the support. -/
def enum : ℕ → Code X := (M.count.exists_eq_range M.nonempty).choose

theorem range_enum : range M.enum = M.val :=
  (M.count.exists_eq_range M.nonempty).choose_spec.symm

theorem enum_inj : Function.Injective (enum (D := D)) := by
  intro M N h
  have : M.val = N.val := M.range_enum.symm.trans ((congrArg range h).trans N.range_enum)
  cases M
  cases N
  congr

theorem ordinal_bound : ∃ b, rank ⁻¹' M.val ⊆ Iio b := by
  have h := M.count.preimage (show Function.Injective (@rank X) from fun _ _ ↦ rank.inj)
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable h
  obtain ⟨β, hβ⟩ := exists_gt α
  exact ⟨β, fun _ h ↦ (hα h).trans_lt hβ⟩

/-- An ordinal above all ordinals named in the support. -/
def ht : OmegaOne := M.ordinal_bound.choose

theorem lt_ht {α : OmegaOne} (h : rank α ∈ M.val) : α < M.ht :=
  M.ordinal_bound.choose_spec h

/-- The codes naming the support and its labels. -/
def atoms : Set (Code X) := {model M.enum, rank M.ht, pt M.point, test M.side}

theorem finite_atoms : M.atoms.Finite := (((finite_singleton _).insert _).insert _).insert _

theorem lt_of_atoms {N : D.Support} (h : M.atoms ⊆ N.val) : M.ht < N.ht :=
  N.lt_ht (h (mem_insert_of_mem _ (mem_insert _ _)))

theorem subset_of_atoms {N : D.Support} (h : M.atoms ⊆ N.val) : M.val ⊆ N.val := by
  rw [← M.range_enum]
  exact N.model_mem (h (mem_insert _ _))

theorem point_of_atoms {N : D.Support} (h : M.atoms ⊆ N.val) : M.point ∈ N.pts :=
  h (mem_insert_of_mem _ (mem_insert_of_mem _ (mem_insert _ _)))

theorem side_of_atoms {N : D.Support} (h : M.atoms ⊆ N.val) : M.side ∈ N.tests :=
  h (mem_insert_of_mem _ (mem_insert_of_mem _ (mem_insert_of_mem _ rfl)))

theorem ne_point {N : D.Support} (h : M.atoms ⊆ N.val) : M.point ≠ N.point := by
  intro he
  exact N.avoid (N.singleton_mem (M.point_of_atoms h))
    (fun _ _ ↦ (finite_singleton _).subset inter_subset_left) he.symm

theorem count_supports {s : Set (Code X)} (hs : s.Countable) :
    {N : D.Support | N.atoms ⊆ s}.Countable :=
  (hs.preimage (show Function.Injective (fun N : D.Support ↦ model N.enum)
    from fun _ _ h ↦ enum_inj (model.inj h))).mono fun _ hn ↦ hn (mem_insert _ _)

end Setup.Support

end TopologyByExample.AlphaDichotomy
