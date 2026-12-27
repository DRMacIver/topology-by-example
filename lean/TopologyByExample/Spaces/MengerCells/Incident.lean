/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerCells.Primal

/-!
# Face connectivity of the cubes at a grid vertex

Adjacent integer bases have comparable sets of ternary one-digits. Changing only toward
the smaller set of one-digits keeps every incident cube legal. This gives paths by changing
one coordinate at a time through the retained cubes at a given vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

open MengerCurve

/-- An integer corner of a unit grid cube. -/
def Corner (u v : Grid) : Prop := ∀ i, v i = u i ∨ v i = u i + 1

/-- A retained cube at a given grid vertex. -/
def Incident (n : ℕ) (u v : Grid) : Prop := Valid n u ∧ Corner u v

/-- The third vector chooses each of its coordinates from the first two. -/
def Mixed (u v w : Grid) : Prop := ∀ i, w i = u i ∨ w i = v i

/-- Agreement in all coordinates except possibly `i`. -/
def Along (i : Fin 3) (u v : Grid) : Prop := ∀ j, j ≠ i → u j = v j

variable {u v w : Grid} {n : ℕ}

/-- To pass between two opposite vertices of a coordinate box it suffices to be
able to move along each axis in the box. -/
theorem mixed_propagation (P : Grid → Prop) (h : P u)
    (move : ∀ a b, Mixed u v a → Mixed u v b → ∀ i, Along i a b → P a → P b) :
    P v := by
  classical
  let z (s : Finset (Fin 3)) : Grid := fun i ↦ if i ∈ s then v i else u i
  have hm (s) : Mixed u v (z s) := by
    intro i
    by_cases hi : i ∈ s <;> simp [z, hi]
  have hp (s) : P (z s) := by
    induction s using Finset.induction_on with
    | empty =>
      have he : z ∅ = u := by funext i; simp [z]
      exact he.symm ▸ h
    | @insert i s _ ih =>
      refine move _ _ (hm _) (hm _) i ?_ ih
      intro j hj
      simp [z, hj]
  have he : z Finset.univ = v := by funext i; simp [z]
  exact he ▸ hp Finset.univ

private def Safer (a b : ℕ) : Prop := ∀ k, gap k a → gap k b

private theorem safer_adjacent (m : ℕ) : Safer m (m + 1) ∨ Safer (m + 1) m := by
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    by_cases h : m % 3 = 2
    · have he : (m + 1) / 3 = m / 3 + 1 := by omega
      rcases ih (m / 3) (by omega) with h' | h'
      · left
        rintro (_ | k)
        · rw [gap, gap]
          omega
        rw [gap, gap, he]
        exact h' k
      · right
        rintro (_ | k)
        · rw [gap, gap]
          omega
        rw [gap, gap, he]
        exact h' k
    have he : (m + 1) / 3 = m / 3 := by omega
    by_cases h' : m % 3 = 1
    · right
      rintro (_ | k)
      · rw [gap, gap]
        omega
      rw [gap, gap, he]
      exact id
    left
    rintro (_ | k)
    · rw [gap, gap]
      omega
    rw [gap, gap, he]
    exact id

private theorem safe_base (hu : Corner u w) (hv : Corner v w) (i : Fin 3) :
    ∃ a, (a = u i ∨ a = v i) ∧ Safer a (u i) ∧ Safer a (v i) := by
  have hs (x : ℕ) : Safer x x := fun _ ↦ id
  have h : Safer (u i) (v i) ∨ Safer (v i) (u i) := by
    have hc : u i = v i ∨ u i = v i + 1 ∨ v i = u i + 1 := by
      have := hu i
      have := hv i
      omega
    rcases hc with h | h | h
    · rw [h]
      exact Or.inl (hs _)
    · rw [h]
      exact (safer_adjacent _).symm
    · rw [h]
      exact safer_adjacent _
  exact h.elim (fun h ↦ ⟨_, Or.inl rfl, hs _, h⟩) fun h ↦ ⟨_, Or.inr rfl, h, hs _⟩

private theorem safe_mixed {a z : Grid} (hu : Incident n u w) (ha : Incident n a w)
    (hsa : ∀ i, Safer (a i) (u i)) (hm : Mixed u a z) : Incident n z w := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro i
    rcases hm i with h | h
    · rw [h]; exact hu.1.bounds _
    · rw [h]; exact ha.1.bounds _
  · intro k hk i j hij h
    have hs (l) : gap k (z l) → gap k (u l) := by
      rcases hm l with e | e
      · rw [e]; exact id
      · rw [e]; exact hsa _ _
    exact hu.1.legal k hk i j hij (h.imp (hs i) (hs j))
  · intro i
    rcases hm i with h | h
    · rw [h]; exact hu.2 _
    · rw [h]; exact ha.2 _

/-- The retained cubes incident at a lattice vertex are connected through shared faces. -/
theorem incident_propagation (w : Grid) (P : Grid → Prop)
    (move : ∀ a b, Incident n a w → Incident n b w → ∀ i, Along i a b → P a → P b)
    (hu : Incident n u w) (hv : Incident n v w) (hp : P u) : P v := by
  choose a hm hs ht using safe_base hu.2 hv.2
  have ha : Incident n a w := by
    refine ⟨⟨?_, fun k hk i j hij h ↦ hu.1.legal k hk i j hij (h.imp (hs i k) (hs j k))⟩, ?_⟩
    · intro i
      rcases hm i with h | h
      · rw [h]; exact hu.1.bounds _
      · rw [h]; exact hv.1.bounds _
    · intro i
      rcases hm i with h | h
      · rw [h]; exact hu.2 _
      · rw [h]; exact hv.2 _
  have hpa : P a := mixed_propagation P hp fun x y hx hy ↦
    move x y (safe_mixed hu ha hs hx) (safe_mixed hu ha hs hy)
  refine mixed_propagation P hpa ?_
  intro x y hx hy
  exact move x y (safe_mixed hv ha ht fun i ↦ (hx i).symm)
    (safe_mixed hv ha ht fun i ↦ (hy i).symm)

end TopologyByExample.MengerCells
