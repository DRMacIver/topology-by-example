/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0336.Circle
public import TopologyByExample.OpenProblems.Solutions.TbeOp0336.Baire

/-!
# Two small sheets over neighborhoods in a single coordinate

Local separation gives two disjoint balls about a fiber. On preimages
of a sufficiently fine coordinate cover the resulting two labels are
characterized, up to exchange, by a fixed distance threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua TbeOp0502

variable {X : Type} [MetricSpace X]

/-- Two points have the same label precisely when their distance is small. -/
def Labels (ρ : ℝ) (D : Set X) (g : X → Bool) : Prop :=
  ∀ x ∈ D, ∀ y ∈ D, g x = g y ↔ dist x y < ρ / 2

/-- A change of labeling is either the identity or a swap. -/
theorem Labels.change {ρ : ℝ} {D : Set X} {g k : X → Bool}
    (hg : Labels ρ D g) (hk : Labels ρ D k) :
    ∃ b : Bool, ∀ x ∈ D, g x = (k x ^^ b) := by
  rcases D.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨false, by simp⟩
  refine ⟨k x ^^ g x, ?_⟩
  intro y hy
  have eq := (hg x hx y hy).trans (hk x hx y hy).symm
  revert eq
  cases g x <;> cases g y <;> cases k x <;> cases k y <;> decide

theorem Labels.restrict {ρ : ℝ} {D E : Set X} {g : X → Bool}
    (hg : Labels ρ D g) (hs : E ⊆ D) : Labels ρ E g :=
  fun x hx y hy => hg x (hs hx) y (hs hy)

private theorem two_balls {a b : X} {ρ : ℝ} (hd : ρ ≤ dist a b) :
    ∃ g : X → Bool, ContinuousOn g (ball a (ρ / 5) ∪ ball b (ρ / 5)) ∧
      Labels ρ (ball a (ρ / 5) ∪ ball b (ρ / 5)) g := by
  classical
  let A := ball a (ρ / 5)
  let B := ball b (ρ / 5)
  let g (x : X) := if x ∈ A then true else false
  have left (x) (hx : x ∈ A) : g x = true := ite_eq_left hx
  have right (x) (hx : x ∈ B) : g x = false := by
    apply ite_eq_right
    intro hx'
    linarith [mem_ball.mp hx, mem_ball.mp hx', dist_triangle_left a b x,
      (dist_nonneg : 0 ≤ dist x a)]
  have same (z x y : X) (hx : dist x z < ρ / 5) (hy : dist y z < ρ / 5) :
      dist x y < ρ / 2 := by
    linarith [dist_triangle_right x y z, (dist_nonneg : 0 ≤ dist x z)]
  have far (x y : X) (hx : x ∈ A) (hy : y ∈ B) : ρ / 2 ≤ dist x y := by
    linarith [mem_ball.mp hx, mem_ball.mp hy, dist_triangle_left a b x,
      dist_triangle_right x b y, dist_comm b y, (dist_nonneg : 0 ≤ dist x a)]
  refine ⟨g, continuousOn_of_locally_continuousOn ?_, ?_⟩
  · rintro x (hx | hx)
    · exact ⟨A, isOpen_ball, hx, (continuousOn_const (c := true)).congr
        fun y hy => left y hy.2⟩
    · exact ⟨B, isOpen_ball, hx, (continuousOn_const (c := false)).congr
        fun y hy => right y hy.2⟩
  · rintro x (hx | hx) y (hy | hy)
    · simp only [left x hx, left y hy, same a x y (mem_ball.mp hx) (mem_ball.mp hy)]
    · simp [left x hx, right y hy, (far x y hx hy).not_gt]
    · rw [dist_comm]
      simp [right x hx, left y hy, (far y x hy hx).not_gt]
    · simp only [right x hx, right y hy, same b x y (mem_ball.mp hx) (mem_ball.mp hy)]

variable [CompactSpace X] {v : Scalar} {f : X → Sol v} {K : Set (Sol v)}

/-- A single coordinate suffices to locate all the sheet charts. -/
theorem charts (hf : Continuous f) (h : IsExactlyKToOne 2 f) (hk : Reduced f K)
    {ρ : ℝ} (hr : 0 < ρ) (hg : ∀ z ∈ K, Gap f ρ z) :
    ∃ n : ℕ, ∀ z : Circ, ∃ (U : Set Circ) (g : X → Bool), IsOpen U ∧ z ∈ U ∧
      ContinuousOn g ((f ⁻¹' K) ∩ (coord v n ∘ f) ⁻¹' U) ∧
      Labels ρ ((f ⁻¹' K) ∩ (coord v n ∘ f) ⁻¹' U) g := by
  have aux (y : Sol v) : ∃ (V : Set (Sol v)) (g : X → Bool), IsOpen V ∧ y ∈ V ∧
      ContinuousOn g (f ⁻¹' (K ∩ V)) ∧ Labels ρ (f ⁻¹' (K ∩ V)) g := by
    by_cases hy : y ∈ K
    · obtain ⟨a, b, hne, ha, hb, hab⟩ := pair h y
      obtain ⟨g, hc, hl⟩ := two_balls (hg y hy a b ha hb hne)
      let O := ball a (ρ / 5) ∪ ball b (ρ / 5)
      let V := (f '' Oᶜ)ᶜ
      have ho : IsOpen O := isOpen_ball.union isOpen_ball
      have hv : y ∈ V := by
        rintro ⟨x, hx, hxy⟩
        rcases hab x hxy with rfl | rfl
        · exact hx (.inl (mem_ball_self (by positivity)))
        · exact hx (.inr (mem_ball_self (by positivity)))
      have hs : f ⁻¹' (K ∩ V) ⊆ O :=
        fun x hx => Classical.byContradiction fun hno => hx.2 ⟨x, hno, rfl⟩
      exact ⟨V, g, (hf.isClosedMap _ ho.isClosed_compl).isOpen_compl, hv,
        hc.mono hs, hl.restrict hs⟩
    · refine ⟨Kᶜ, fun _ => false, hk.closed.isOpen_compl, hy, continuousOn_const, ?_⟩
      exact fun _ hx => (hx.2 hx.1).elim
  choose V g ho hy hc hl using aux
  obtain ⟨n, U, hu, hcov, hs⟩ := projection_cover v V ho
    (eq_univ_of_forall fun y => mem_iUnion.mpr ⟨y, hy y⟩)
  refine ⟨n, ?_⟩
  intro z
  obtain ⟨y, hz⟩ := mem_iUnion.mp (show z ∈ ⋃ i, U i from hcov ▸ mem_univ _)
  have sub : (f ⁻¹' K) ∩ (coord v n ∘ f) ⁻¹' U y ⊆ f ⁻¹' (K ∩ V y) :=
    fun _ hx => ⟨hx.1, hs y hx.2⟩
  exact ⟨U y, g y, hu y, hz, (hc y).mono sub, (hl y).restrict sub⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0336
