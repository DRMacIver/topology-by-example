/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.LinearAlgebra.Finsupp.Defs
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Basic
public import Mathlib.Topology.Separation.Basic
import Mathlib.Order.Filter.AtTopBot.Finite

/-!
# A coarse topology on a Boolean direct sum

Assign each sequence of distinct points a block of coordinates with a
cardinal threshold. A proper closed set is closed in the ordinary product
topology, and along each translate of each listed sequence only finitely
many terms can admit a full-sized family of one-coordinate changes into
the set. Countable ordinary closed sets survive the coarsening.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.Radial

/-- The Boolean direct sum. -/
abbrev V (I : Type) := I →₀ ZMod 2

/-- The blocks are ordered by size. The entire earlier part is small
relative to the current block. -/
structure Layout (I : Type) where
  /-- Indices assigned to the given sequence. -/
  block : (ℕ ↪ V I) → Set I
  /-- A set containing all strictly earlier blocks. -/
  prior : (ℕ ↪ V I) → Set I
  uncountable : ∀ s, ℵ₀ < #(block s)
  small : ∀ s, #(prior s) < #(block s)
  below : ∀ s t, t ≠ s → #(block t) ≤ #(block s) → block t ⊆ prior s

variable {I : Type} {X : Set (V I)}

/-- Unit vector at coordinate i. -/
def axis (i : I) : V I := Finsupp.single i 1

theorem axis_inj : Function.Injective (axis (I := I)) := by
  intro i j h
  by_contra hn
  have he := congrArg (fun x : V I ↦ x i) h
  simp [axis, Finsupp.single_eq_of_ne hn] at he

theorem varying (x : V I) : Function.Injective (fun i ↦ x + axis i) :=
  fun _ _ h ↦ axis_inj (add_left_cancel h)

/-- Agreement on a finite list of coordinates. -/
def matchesOn (s : Finset I) (x y : V I) : Prop := ∀ j ∈ s, x j = y j

/-- Closedness in the ordinary topology inherited from the product. -/
def Ordinary (F : Set X) : Prop :=
  ∀ x ∉ F, ∃ s : Finset I, ∀ y ∈ F, ¬ matchesOn s x.val y.val

theorem ordinary_empty : Ordinary (∅ : Set X) := fun _ _ ↦ ⟨∅, by simp⟩

theorem ordinary_univ : Ordinary (univ : Set X) := fun x h ↦ (h (mem_univ x)).elim

theorem ordinary_singleton (x : X) : Ordinary {x} := by
  intro y hy
  obtain ⟨i, hi⟩ := not_forall.mp (show ¬ ∀ i, y.val i = x.val i from
    fun e ↦ hy (Subtype.ext (Finsupp.ext e)))
  refine ⟨{i}, ?_⟩
  rintro _ rfl he
  exact hi (he i (Finset.mem_singleton_self _))

theorem Ordinary.union {F G : Set X} (h : Ordinary F) (k : Ordinary G) : Ordinary (F ∪ G) := by
  classical
  intro x hx
  obtain ⟨s, hs⟩ := h x fun a ↦ hx (.inl a)
  obtain ⟨t, ht⟩ := k x fun a ↦ hx (.inr a)
  refine ⟨s ∪ t, fun y hy he ↦ ?_⟩
  rcases hy with hy | hy
  · exact hs y hy fun i hi ↦ he i (Finset.mem_union_left _ hi)
  exact ht y hy fun i hi ↦ he i (Finset.mem_union_right _ hi)

namespace Layout

variable (L : Layout I)

/-- Changes of one coordinate at x taking the result into F. -/
def radial (s : ℕ ↪ V I) (x : V I) (F : Set X) : Set I :=
  {i ∈ L.block s | x + axis i ∈ Subtype.val '' F}

/-- Only finitely many full-sized radial intersections on each translated sequence. -/
def smallTraces (F : Set X) : Prop :=
  ∀ (s : ℕ ↪ V I) (h : V I), ∀ᶠ n in atTop, #(L.radial s (s n + h) F) < #(L.block s)

theorem small_countable {F : Set X} (h : F.Countable) : L.smallTraces F := by
  intro s v
  refine Eventually.of_forall fun n ↦ ?_
  have h' := (h.image Subtype.val).preimage (varying (s n + v))
  refine (le_aleph0_iff_set_countable.mpr ?_).trans_lt (L.uncountable s)
  exact h'.mono fun _ hx ↦ hx.2

theorem small_mono {F G : Set X} (h : L.smallTraces F) (hg : G ⊆ F) :
    L.smallTraces G := by
  intro s v
  filter_upwards [h s v] with n hn
  refine (mk_le_mk_of_subset ?_).trans_lt hn
  exact fun _ hi ↦ ⟨hi.1, image_mono hg hi.2⟩

theorem small_union {F G : Set X} (h : L.smallTraces F) (k : L.smallTraces G) :
    L.smallTraces (F ∪ G) := by
  intro s v
  filter_upwards [h s v, k s v] with n hn hm
  have e : L.radial s (s n + v) (F ∪ G) ⊆
      L.radial s (s n + v) F ∪ L.radial s (s n + v) G := by
    rintro i ⟨hi, x, hx, he⟩
    exact hx.imp (fun a ↦ ⟨hi, x, a, he⟩) (fun a ↦ ⟨hi, x, a, he⟩)
  exact ((mk_le_mk_of_subset e).trans (mk_union_le _ _)).trans_lt
    (add_lt_of_lt (L.uncountable s).le hn hm)

/-- The closed sets in the coarse topology. -/
def closed (F : Set X) : Prop := F = univ ∨ Ordinary F ∧ L.smallTraces F

theorem closed_ordinary {F : Set X} (h : L.closed F) : Ordinary F := by
  rcases h with rfl | h
  · exact ordinary_univ
  exact h.1

theorem closed_inter (C : Set (Set X)) (h : ∀ F ∈ C, L.closed F) : L.closed (⋂₀ C) := by
  by_cases e : ⋂₀ C = univ
  · exact .inl e
  have aux (x : X) (hx : x ∉ ⋂₀ C) : ∃ F ∈ C, x ∉ F := by
    simpa only [mem_sInter, not_forall, exists_prop] using hx
  refine .inr ⟨fun x hx ↦ ?_, ?_⟩
  · obtain ⟨F, hf, hx'⟩ := aux x hx
    obtain ⟨s, hs⟩ := L.closed_ordinary (h F hf) x hx'
    exact ⟨s, fun y hy ↦ hs y (mem_sInter.mp hy F hf)⟩
  obtain ⟨x, hx⟩ := not_forall.mp (mt eq_univ_of_forall e)
  obtain ⟨F, hf, hx'⟩ := aux x hx
  exact L.small_mono ((h F hf).resolve_left (fun h ↦ hx' (h ▸ mem_univ x))).2
    (sInter_subset_of_mem hf)

theorem closed_union {F G : Set X} (h : L.closed F) (k : L.closed G) : L.closed (F ∪ G) := by
  rcases h with rfl | h
  · exact .inl (univ_union _)
  rcases k with rfl | k
  · exact .inl (union_univ _)
  exact .inr ⟨h.1.union k.1, L.small_union h.2 k.2⟩

/-- The topology given by the radial restrictions. -/
@[instance_reducible] def topology (X : Set (V I)) : TopologicalSpace X :=
  TopologicalSpace.ofClosed {F | L.closed F}
    (.inr ⟨ordinary_empty, L.small_countable countable_empty⟩)
    (fun C h ↦ L.closed_inter C fun _ hf ↦ h hf)
    (fun _ h _ k ↦ L.closed_union h k)

theorem closed_iff {F : Set X} : @IsClosed X (L.topology X) F ↔ L.closed F := by
  let _ := L.topology X
  rw [← isOpen_compl_iff]
  change L.closed Fᶜᶜ ↔ _
  rw [compl_compl]

theorem open_iff {U : Set X} : @IsOpen X (L.topology X) U ↔ L.closed Uᶜ := Iff.rfl

theorem t1 (X : Set (V I)) : @T1Space X (L.topology X) := by
  let _ := L.topology X
  exact ⟨fun x ↦ L.closed_iff.mpr (.inr ⟨ordinary_singleton x,
    L.small_countable (countable_singleton x)⟩)⟩

end Layout

end TopologyByExample.OpenProblems.Resolved.Radial
