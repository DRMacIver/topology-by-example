/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Task

/-!
# Bookkeeping and preservation at each instruction

The three smaller bounding problems are assigned to tags enumerating small
families of earlier names. The last task takes all earlier names at once,
so its side conditions can be closed under Boolean ultralimits. The size of
each tag space absorbs even families of size up to the row height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The exact choice of family was added by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation.Construction

open Thinning

variable {p : Targets.{u} 4} (h : Heights p)
variable {B C : Type u} [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]
variable {κ : Cardinal.{u}}

/-- The common tag space for all windows. -/
abbrev Tag := (2 ^ h.top : Cardinal.{u}).ord.ToType

theorem uncountable (i : Fin 4) : ℵ₀ < h.hi i :=
  (p.c_uncountable.trans (h.above i)).trans (h.lt i)

theorem uncountable_top : ℵ₀ < h.top := (uncountable h 0).trans (h.below 0)

theorem hi_mono : Monotone h.hi := by
  intro i j hij
  rcases hij.eq_or_lt with rfl | hlt
  · exact le_rfl
  · exact ((h.gap i j hlt).trans (h.lt j)).le

theorem mk_tag : #(Tag h) = 2 ^ h.top := mk_ord_toType _

theorem tag_large : h.top ≤ #(Tag h) := (cantor _).le.trans (mk_tag h).ge

theorem tag_infinite : ℵ₀ ≤ #(Tag h) := (uncountable_top h).le.trans (tag_large h)

/-- A small family for unfilled bookkeeping slots. -/
def emptyFamily (B : Type u) [CompleteBooleanAlgebra B] (i : Fin 4) :
    {s : Set (RealName B) // #s < h.hi i} :=
  ⟨∅, Set.finite_empty.lt_aleph0.trans (uncountable h i)⟩

/-- At index 3 take every available name. At the other indices enumerate
the families of size below the corresponding threshold. -/
def family (B : Type u) [CompleteBooleanAlgebra B] (i : Fin 4) (k : Tag h) :
    Set (RealName B) :=
  if i = 3 then Set.univ else (enumerator (Tag h) (emptyFamily h B i) k).val

theorem small_family (B : Type u) [CompleteBooleanAlgebra B] (i : Fin 4) (k : Tag h)
    (hi : i ≠ 3) : #(family h B i k) < h.hi i := by
  rw [family, ite_eq_right hi]
  exact (enumerator (Tag h) (emptyFamily h B i) k).property

/-- The first three tasks take exactly the requested family, the last takes all names. -/
theorem family_choice (hB : #(RealName B) ≤ #(Tag h)) (i : Fin 4)
    (s : Set (RealName B)) (hs : #s < h.hi i) :
    ∃ k, family h B i k = if i = 3 then Set.univ else s := by
  have hsize : #{s : Set (RealName B) // #s < h.hi i} ≤ #(Tag h) := by
    rw [mk_tag h] at hB ⊢
    exact mk_families_le (uncountable_top h).le hB (h.below i).le
  obtain ⟨k, hk⟩ := enumerator_surjective (emptyFamily h B i) hsize ⟨s, hs⟩
  refine ⟨k, ?_⟩
  rw [family, hk]

theorem family_covers (hB : #(RealName B) ≤ #(Tag h)) (i : Fin 4)
    (s : Set (RealName B)) (hs : #s < h.hi i) : ∃ k, s ⊆ family h B i k := by
  obtain ⟨k, hk⟩ := family_choice h hB i s hs
  refine ⟨k, ?_⟩
  rw [hk]
  split
  · exact Set.subset_univ _
  · exact Set.Subset.rfl

/-- All tasks in one cell share the same preceding algebra. A missing task
index means to add a Cohen real. -/
def instruction (B : Type u) [CompleteBooleanAlgebra B] (job : Option (Fin 4))
    (k : Tag h) : Step (Letter (Tag h)) B :=
  match job with
  | none => Letter.coin (Tag h) B
  | some i => task (Tag h) i (family h B i k)

theorem instruction_linked (B : Type u) [CompleteBooleanAlgebra B] (job : Option (Fin 4))
    (k : Tag h) : (instruction h B job k).Linked := by
  cases job with
  | none => exact Letter.coin_linked _ _
  | some i => exact task_linked _ _ _

variable (hB : #(RealName B) ≤ #(Tag h))

include hB

theorem instruction_preserves (j : Fin 4) (hj : j ≤ 1) (hκ : h.hi j ≤ κ)
    (job : Option (Fin 4)) (k : Tag h) :
    (instruction h B job k).Preserves κ (decide (j = 1)) := by
  have hu := (uncountable h j).trans_le hκ
  cases job with
  | none => exact Or.inl (Letter.coin_few _ _ hu)
  | some i =>
    rw [instruction]
    by_cases hij : i ≤ j
    · have hs := small_family h B i k (by omega)
      exact Or.inl (task_few (tag_infinite h) hB i _ hu
        (hs.trans_le ((hi_mono h hij).trans hκ)))
    by_cases hi : i = 1
    · subst i
      have he : j = 0 := by omega
      subst j
      exact Or.inr (Or.inr ⟨rfl, task_average (tag_infinite h) hB _⟩)
    exact Or.inr (Or.inl (task_centered (tag_infinite h) hB i (by omega) _))

theorem instruction_converges (hκ : h.hi 2 ≤ κ) (job : Option (Fin 4)) (k : Tag h) :
    (instruction h B job k).Converges κ := by
  have hu := (uncountable h 2).trans_le hκ
  cases job with
  | none => exact Or.inl (Letter.coin_few _ _ hu)
  | some i =>
    rw [instruction]
    by_cases hi : i = 3
    · subst i
      rw [family, ite_eq_left rfl]
      exact Or.inr (task_limits (tag_infinite h) hB)
    exact Or.inl (task_few (tag_infinite h) hB i _ hu ((small_family h B i k hi).trans_le
      ((hi_mono h (show i ≤ 2 by omega)).trans hκ)))

theorem instruction_bounds (e : CompleteLatticeHom B C) (i : Fin 4)
    (s : Set (RealName B)) (hs : #s < h.hi i) :
    ∃ k, ∀ f, (instruction h B (some i) k).Generic e f →
      ∃ y, ∀ x ∈ s, bound i (mapReal e x) y := by
  obtain ⟨k, hk⟩ := family_covers h hB i s hs
  refine ⟨k, fun f hf => ?_⟩
  obtain ⟨y, hy⟩ := task_bounds (tag_infinite h) hB i (family h B i k) e f hf
  exact ⟨y, fun x hx => hy x (hk hx)⟩

end TopologyByExample.Forcing.Preparation.Construction
