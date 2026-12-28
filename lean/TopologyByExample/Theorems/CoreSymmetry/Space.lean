/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Attaching finite labelled chains to a group

Use one chain of k + 2 points for every group element x and every k.
The first point of this chain lies above x and the remaining points
lie above both x and x wₖ. Open sets are down-sets with open trace on
every level. The labels wₖ can repeat, and may include the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoreSymmetry

/-- A base level and a countable collection of finite chains of levels. -/
abbrev Level := Option (Σ k : ℕ, Fin (k + 2))

/-- A group with chains linking each element to the specified right translates. -/
inductive Space {G : Type*} (w : ℕ → G) where
  /-- A point in the copy of the original group. -/
  | base (x : G)
  /-- The i-th point of the chain based at x with label k. -/
  | arm (x : G) (k : ℕ) (i : Fin (k + 2))

namespace Space

variable {G : Type*} {w : ℕ → G}

/-- Parametrization of one level of the construction. -/
def chart (w : ℕ → G) : Level → G → Space w
  | none, x => base x
  | some ⟨k, i⟩, x => arm x k i

/-- Coordinate in the copy of the group parametrizing a level. -/
def coord : Space w → G
  | base x | arm x _ _ => x

theorem coord_chart (w : ℕ → G) (i : Level) (x : G) : coord (chart w i x) = x := by
  rcases i with _ | ⟨k, j⟩ <;> rfl

theorem chart_covers (p : Space w) : ∃ i x, p = chart w i x := by
  cases p with
  | base x => exact ⟨none, x, rfl⟩
  | arm x k i => exact ⟨some ⟨k, i⟩, x, rfl⟩

instance [Nonempty G] : Nonempty (Space w) := Nonempty.map base inferInstance

variable [Group G]

/-- The intended specialization order. -/
def Below : Space w → Space w → Prop
  | base x, base y => x = y
  | base x, arm y k i => x = y ∨ 0 < i.val ∧ x = y * w k
  | arm .., base _ => False
  | arm x k i, arm y l j => x = y ∧ k = l ∧ i.val ≤ j.val

theorem below_self (p : Space w) : Below p p := by cases p <;> simp [Below]

theorem Below.trans {p q r : Space w} (h : Below p q) (h' : Below q r) : Below p r := by
  cases p <;> cases q <;> cases r <;> simp only [Below] at * <;> grind

theorem Below.antisymm {p q : Space w} (h : Below p q) (h' : Below q p) : p = q := by
  cases p <;> cases q <;> simp only [Below] at *
  · rw [h]
  obtain ⟨rfl, rfl, hi⟩ := h
  rw [Fin.ext (le_antisymm hi h'.2.2)]

theorem below_chart (i : Level) {x y : G} :
    Below (chart w i x) (chart w i y) ↔ x = y := by
  rcases i with _ | ⟨k, j⟩ <;> simp [chart, Below]

variable [TopologicalSpace G]

instance : TopologicalSpace (Space w) where
  IsOpen U := (∀ i, IsOpen (chart w i ⁻¹' U)) ∧
    ∀ ⦃x y⦄, Below x y → y ∈ U → x ∈ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h k :=
    ⟨fun i ↦ (h.1 i).inter (k.1 i), fun _ _ e hx ↦ ⟨h.2 e hx.1, k.2 e hx.2⟩⟩
  isOpen_sUnion S h := by
    refine ⟨fun i ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (h V hv).1 i
    · rintro _ _ e ⟨V, hv, hx⟩
      exact ⟨V, hv, (h V hv).2 e hx⟩

theorem continuous_chart (w : ℕ → G) (i : Level) : Continuous (chart w i) :=
  continuous_def.mpr fun _ h ↦ h.1 i

theorem open_preimage {U : Set (Space w)} (h : IsOpen U) (i : Level) :
    IsOpen (chart w i ⁻¹' U) := h.1 i

theorem lower {U : Set (Space w)} (h : IsOpen U) {p q : Space w} (hp : Below p q)
    (hq : q ∈ U) : p ∈ U := h.2 hp hq

variable [ContinuousMul G] [T2Space G]

theorem upper_closed (p : Space w) : IsClosed {q | Below p q} := by
  apply isOpen_compl_iff.mp
  refine ⟨fun i ↦ ?_, fun _ _ h hn hp ↦ hn (hp.trans h)⟩
  rw [preimage_compl, isOpen_compl_iff]
  cases p with
  | base x =>
    rcases i with _ | ⟨k, j⟩
    · exact isClosed_eq continuous_const continuous_id
    change IsClosed {y | x = y ∨ 0 < j.val ∧ x = y * w k}
    by_cases hj : 0 < j.val
    · simp only [hj, true_and, ofPred_or]
      exact (isClosed_eq continuous_const continuous_id).union
        (isClosed_eq continuous_const (continuous_id.mul continuous_const))
    · simp only [hj, false_and, or_false]
      exact isClosed_eq continuous_const continuous_id
  | arm x k j =>
    rcases i with _ | ⟨l, i⟩
    · exact isClosed_empty
    change IsClosed {y | x = y ∧ k = l ∧ j.val ≤ i.val}
    by_cases h : k = l ∧ j.val ≤ i.val
    · simp only [h, and_true]
      exact isClosed_eq continuous_const continuous_id
    · simp [h]

theorem spec {p q : Space w} : p ⤳ q ↔ Below p q :=
  ⟨fun h ↦ h.mem_closed (upper_closed _) (below_self p),
    fun h ↦ specializes_iff_forall_open.mpr fun _ ho ↦ lower ho h⟩

instance : T0Space (Space w) := (t0Space_iff_inseparable _).mpr fun _ _ h ↦
  (spec.mp h.specializes).antisymm (spec.mp h.symm.specializes)

end Space

end TopologyByExample.CoreSymmetry
