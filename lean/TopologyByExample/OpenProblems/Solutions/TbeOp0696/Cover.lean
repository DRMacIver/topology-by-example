/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0696.Paths
public import TopologyByExample.OpenProblems.Solutions.TbeOp0696.Union
public import TopologyByExample.OpenProblems.Solutions.TbeOp0508.Cube

/-!
# Fixed points on the hyperspaces of a finite arc hull

Use a finite cover by small metric balls. Small paths suffice to fill every
one-dimensional face with prescribed control. The union construction fills all
higher-dimensional faces without further increasing the error.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0696

open TbeOp0508 TbeOp0718

variable {X ι : Type} [MetricSpace X] {P : Prop}

private theorem edge {s : Finset ι} (hs : s.card = 2) :
    ∃ (i : ι) (a b : ι → I), a ∈ rim s ∧ b ∈ rim s ∧ a i = 0 ∧ b i = 1 ∧
      ∀ x ∈ rim s, x = a ∨ x = b := by
  classical
  obtain ⟨i, j, hij, rfl⟩ := Finset.card_eq_two.mp hs
  let v (k l : ι) : I := if k = l then 1 else 0
  have hi : i ∈ ({i, j} : Finset ι) := by simp
  have hj : j ∈ ({i, j} : Finset ι) := by simp
  have ho (k) (hk : k ∈ ({i, j} : Finset ι)) (l) (hl : l ∉ ({i, j} : Finset ι)) :
      v k l = 0 := ite_eq_right (fun h : k = l ↦ hl (h ▸ hk))
  refine ⟨i, v j, v i, ⟨⟨ho _ hj, j, hj, ite_eq_left rfl⟩, i, hi, ite_eq_right hij.symm⟩,
    ⟨⟨ho _ hi, i, hi, ite_eq_left rfl⟩, j, hj, ite_eq_right hij⟩, ite_eq_right hij.symm,
    ite_eq_left rfl, ?_⟩
  rintro x ⟨⟨hx, k, hk, hk1⟩, l, hl, hl0⟩
  have hkl : k ≠ l := fun h ↦ zero_ne_one (hl0.symm.trans (h ▸ hk1))
  have he : x = v k := by
    funext m
    by_cases h : k = m
    · exact (h ▸ hk1).trans (ite_eq_left h).symm
    rw [show v k m = 0 from ite_eq_right h]
    by_cases hm : m ∈ ({i, j} : Finset ι)
    · have hml : m = l := by
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk hl hm
        grind
      exact hml.symm ▸ hl0
    exact hx m hm
  rcases (Finset.mem_insert.mp hk).imp_right Finset.mem_singleton.mp with h | h
  · exact Or.inr (h ▸ he)
  · exact Or.inl (h ▸ he)

private theorem controlled (U : ι → Set (Family X P)) {δ η ε : ℝ}
    (hη : η ≤ ε / 2) (hδ : 2 * η < δ)
    (hpath : ∀ A B : Family X P, ∃ p : Path A B, dist A B < δ → ∀ t, dist (p t) A ≤ ε / 2) :
    Fill U (fun k ↦ if k ≤ 1 then η else ε) := by
  intro s hs f hf hd
  simp only [ite_eq_right (show ¬s.card ≤ 1 by omega)]
  by_cases h2 : s.card = 2
  · obtain ⟨i, a, b, ha, hb, ha0, hb1, hall⟩ := edge h2
    obtain ⟨p, hp⟩ := hpath (f a) (f b)
    refine ⟨fun x ↦ p (x i), (p.continuous.comp (continuous_apply i)).continuousOn, ?_, ?_⟩
    · intro x hx
      rcases hall x hx with rfl | rfl
      · exact (congrArg p ha0).trans p.source
      · exact (congrArg p hb1).trans p.target
    · intro x _ z hz
      simp only [h2, Nat.reduceSub, le_refl, ite_true] at hd
      have hza := hd a ha z hz
      have hzb := hd b hb z hz
      have hab : dist (f a) (f b) < δ :=
        (dist_triangle_right _ _ z).trans_lt (by linarith)
      exact (dist_triangle _ (f a) _).trans
        ((add_le_add (hp hab _) (hza.trans hη)).trans_eq (add_halves ε))
  · obtain ⟨g, hg, he, hbound⟩ := fill (s := s) (by omega) hf
    simp only [ite_eq_right (show ¬s.card - 1 ≤ 1 by omega)] at hd
    exact ⟨g, hg, he, fun x hx z hz ↦ hbound x hx z _ fun y hy ↦ hd y hy z hz⟩

/-- The hyperspaces of every approximating tree have the fixed-point property. -/
theorem tree (hX : IsDendroid X) (T : TreeMap X) : HasFixedPointProperty (Family T.carrier P) := by
  have : CompactSpace T.carrier := T.tree.1.1
  have : Nonempty T.carrier := ⟨⟨_, T.mem T.root⟩⟩
  have : CompactSpace (Family T.carrier P) := Family.compact
  have : Nonempty (Family T.carrier P) := Family.inhabited
  apply fixedPoint_of_faces
  intro ε hε
  obtain ⟨δ, hδ, hp⟩ := small_paths (P := P) hX T (half_pos hε)
  let η := min (ε / 2) (δ / 3)
  have hpη : 0 < η := lt_min (half_pos hε) (by positivity)
  have hη : η ≤ ε / 2 := min_le_left _ _
  have hd : 2 * η < δ := by linarith [show η ≤ δ / 3 from min_le_right _ _]
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun y : Family T.carrier P ↦ ball y η) (fun _ ↦ isOpen_ball)
    (fun y _ ↦ mem_iUnion.mpr ⟨y, mem_ball_self hpη⟩)
  refine ⟨↥s, inferInstance, fun i ↦ ball i.val η, fun k ↦ if k ≤ 1 then η else ε,
    fun _ ↦ isOpen_ball, ?_, ?_, ?_, controlled _ hη hd hp⟩
  · intro y
    obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp (hs (mem_univ y))
    exact ⟨⟨i, hi⟩, hy⟩
  · intro k
    dsimp only
    split
    · exact hη.trans (half_lt_self hε).le
    · exact le_rfl
  · intro i
    refine ⟨i.val, fun z hz ↦ ?_⟩
    rw [dist_comm]
    exact (mem_ball.mp hz).le

end TopologyByExample.OpenProblems.Solutions.TbeOp0696
