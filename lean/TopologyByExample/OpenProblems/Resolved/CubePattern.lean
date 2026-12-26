/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeTests
import TopologyByExample.OpenProblems.Resolved.CubeSparse

/-!
# A common pattern for finite coordinate tests

Inside a large block we find a countable copy on which all increasing
tuples have the same output functions when the other coordinates are set
to zero. On this copy we can freely vary every unused coordinate. On the
rest of the cube it suffices to keep a countable set of coordinates zero.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Function Set

namespace TopologyByExample.OpenProblems.Resolved.Cube

/-- Boolean predicates on a tuple. -/
abbrev Table (A : Type) := (A → Bool) → Bool

/-- A tuple's prescribed values, with all unused coordinates set to zero. -/
def paint {A κ : Type} (u : A → κ) (t : A → unitInterval) : κ → unitInterval :=
  Function.extend u t (fun _ ↦ 0)

theorem paint_apply {A κ : Type} {u : A → κ} (hu : Injective u) (t : A → unitInterval)
    (i : A) : paint u t (u i) = t i := hu.extend_apply _ _ _

theorem paint_zero {A κ : Type} {u : A → κ} (t : A → unitInterval)
    {i : κ} (hi : i ∉ range u) : paint u t i = 0 := Function.extend_apply' _ _ _ hi

/-- Realizing a prescribed bit vector on the cube. -/
def corner (b : Bool) : unitInterval := if b then 1 else 0

variable {A κ : Type} [Fintype A]

/-- A homogeneous family of increasing tuples, with one error tolerance
for all truth tables, including the constant ones. -/
structure Pattern (A J : Type) [Fintype A] [LinearOrder A] [LinearOrder J] (T : Ext κ) where
  /-- Indices of the selected coordinates. -/
  s : J → κ
  /-- Coordinates are distinct. -/
  inj : Injective s
  /-- Coordinates of the ambient cube relevant for these tests. -/
  W : Set κ
  /-- Only countably many coordinates must be controlled in total. -/
  small : W.Countable
  /-- The selected coordinates themselves are included. -/
  covers : range s ⊆ W
  /-- A common tolerance. -/
  δ : ℝ
  /-- The tolerance is positive. -/
  pos : 0 < δ
  /-- Common value function on tuples. -/
  φ : Table A → (A → unitInterval) → ℝ
  /-- The common function implements the truth table at corners. -/
  corner_value : ∀ (F : Table A) (b : A → Bool), φ F (corner ∘ b) = if F b then 1 else 0
  /-- The common function approximates the extension on increasing tuples. -/
  close : ∀ (a : A → J), StrictMono a → ∀ (F : Table A) (t : A → unitInterval)
    (y : κ → unitInterval), (∀ i ∈ W, i ∉ range s → y i = 0) →
    (∀ j, dist (y (s (a j))) (t j) < δ) →
    |(T.e (test (s ∘ a) F)).val y - φ F t| < 1 / 8

private theorem vertex_value (T : Ext κ) {u : A → κ} (hu : Injective u)
    (F : Table A) (b : A → Bool) :
    (T.e (test u F)).val (paint u (corner ∘ b)) = if F b then 1 else 0 := by
  have h : paint u (corner ∘ b) ∈ Face κ := by
    intro i
    by_cases hi : i ∈ range u
    · obtain ⟨j, rfl⟩ := hi
      rw [paint_apply hu, comp_apply]
      cases b j <;> simp [corner]
    · rw [paint_zero _ hi]
      exact .inl rfl
  let x : Face κ := ⟨_, h⟩
  have he : bit x ∘ u = b := by
    funext i
    change decide (((paint u (corner ∘ b)) (u i)).val = 1) = b i
    rw [paint_apply hu, comp_apply]
    cases b i <;> simp [corner]
  have hv := T.agree (test u F) x
  simpa only [test, he] using hv

/-- A sufficiently large coordinate block supplies the common pattern,
regardless of which ambient cube contains it. -/
theorem find_pattern (A J : Type) [Fintype A] [LinearOrder A] [LinearOrder J]
    [WellFoundedLT J] [Countable J] [Nonempty J] (a₀ : A → J) (ha₀ : StrictMono a₀) :
    ∃ K : Type, ∀ {κ : Type} (p : K ↪ κ) (T : Ext κ),
      ∃ H : Pattern A J T, range H.s ⊆ range p := by
  classical
  let C := Table A → (ℝ × ((A → unitInterval) → ℝ))
  obtain ⟨K, hK⟩ := sparse A J C
  refine ⟨K, ?_⟩
  intro κ p T
  choose D ε hε hd using fun (u : A → K) (F : Table A) ↦ T.control (test (p ∘ u) F)
  let c (u : A → K) (F : Table A) : ℝ × ((A → unitInterval) → ℝ) :=
    (ε u F, fun t ↦ (T.e (test (p ∘ u) F)).val (paint (p ∘ u) t))
  let B (u : A → K) := Finset.univ.biUnion (D u)
  let R (u : A → K) := (B u).preimage p p.injective.injOn
  obtain ⟨s, hi, hc, hr⟩ := hK c R
  let W := range (p ∘ s) ∪ ⋃ a : A → J, ((B (s ∘ a)) : Set κ)
  have hw : W.Countable := (countable_range _).union
    (countable_iUnion fun a ↦ (B (s ∘ a)).finite_toSet.countable)
  let u₀ := s ∘ a₀
  obtain ⟨F₀, -, hmin⟩ := Finset.exists_min_image Finset.univ (ε u₀) Finset.univ_nonempty
  refine ⟨{
    s := p ∘ s
    inj := p.injective.comp hi
    W := W
    small := hw
    covers := subset_union_left
    δ := ε u₀ F₀
    pos := hε _ _
    φ := fun F ↦ (c u₀ F).2
    corner_value := vertex_value T (p.injective.comp (hi.comp ha₀.injective))
    close := ?_
  }, ?_⟩
  · intro a ha F t y hy hδ
    have he : c u₀ F = c (s ∘ a) F := congrFun (hc a₀ a ha₀ ha) F
    have he' : ε u₀ F = ε (s ∘ a) F := congrArg Prod.fst he
    rw [he]
    apply hd (s ∘ a) F y (paint (p ∘ (s ∘ a)) t)
    intro i hD
    have hb : i ∈ B (s ∘ a) := Finset.mem_biUnion.mpr ⟨F, Finset.mem_univ _, hD⟩
    by_cases hx : i ∈ range (p ∘ (s ∘ a))
    · obtain ⟨j, rfl⟩ := hx
      rw [paint_apply (p.injective.comp (hi.comp ha.injective))]
      exact (hδ j).trans_le ((hmin _ (Finset.mem_univ F)).trans_eq he')
    · have hs : i ∉ range (p ∘ s) := by
        rintro ⟨j, rfl⟩
        exact hr a j (fun ⟨k, hk⟩ ↦ hx ⟨k, congrArg (p ∘ s) hk⟩) (Finset.mem_preimage.mpr hb)
      rw [paint_zero t hx, hy i (.inr (mem_iUnion.mpr ⟨a, hb⟩)) hs, dist_self]
      exact hε _ _
  · rintro _ ⟨i, rfl⟩
    exact ⟨s i, rfl⟩

end TopologyByExample.OpenProblems.Resolved.Cube
