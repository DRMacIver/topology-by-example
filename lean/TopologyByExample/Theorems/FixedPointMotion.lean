/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCollar
public import TopologyByExample.Theorems.FixedPointJointChart
public import TopologyByExample.Theorems.FixedPointControl

/-!
# Small self-maps moving a proper compact set

On a compact connected manifold fix a point outside a given compact set.
Cover the set by finitely many chart balls with this point as common
centre. Inside each such ball, replace the displacement by one which
moves the inner half of the ball except possibly at its centre, retaining
the motion on previous compact sets. Each step allows arbitrarily small
maps and keeps them homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [MetricSpace X] [CompactSpace X] {m : ℕ} [NeZero m]

private def SmallMotion (P : Set X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ f : C(X, X), f.Homotopic (ContinuousMap.id X) ∧
    (∀ y, dist (f y) y < ε) ∧ ∀ y ∈ P, f y ≠ y

local notation "V" => Fin m → ℝ

private theorem add_chart {P Q : Set X} (hP : IsCompact P) (hp : SmallMotion P)
    {e : V → X} (he : IsOpenEmbedding e)
    (hz : e 0 ∉ P ∪ Q) (hQ : Q ⊆ e '' closedBall 0 (1 / 2)) :
    SmallMotion (P ∪ Q) := by
  intro ε hε
  obtain ⟨a, ha, ha'⟩ := ambient_control he hε
  obtain ⟨b, hb, hb'⟩ := chart_control he (half_pos ha)
  obtain ⟨f, hf, hs, hm⟩ := hp _ (lt_min hb hε)
  obtain ⟨F, hF⟩ := hb' f fun y ↦ (lt_min_iff.mp (hs y)).1
  let K := closedBall (0 : V) 1 ∩ e ⁻¹' P
  have hk : IsCompact K := (isCompact_closedBall _ _).inter_right
    (hP.isClosed.preimage he.continuous)
  have hmove (x : V) (hx : x ∈ K) : F x ≠ x := by
    intro h
    exact hm (e x) hx.2 ((hF x (mem_closedBall_zero_iff.mp hx.1)).1.trans (congrArg e h))
  obtain ⟨G, hG, hG', hG₀⟩ := move_half_ball hk F hmove ha (fun x hx ↦ (hF x hx).2)
  obtain ⟨g, hg, hg₁, hg₂⟩ := replace_in_ball he f F G (fun x hx ↦ (hF x hx).1) hG
  refine ⟨g, hg.symm.trans hf, ?_, ?_⟩
  · intro y
    by_cases hy : y ∈ e '' ball 0 1
    · obtain ⟨x, hx, rfl⟩ := hy
      have hl := (mem_ball_zero_iff.mp hx).le
      rw [hg₁ x hl]
      exact ha' x _ hl (hG' x hl)
    rw [hg₂ y hy]
    exact (lt_min_iff.mp (hs y)).2
  · intro y hy
    by_cases h : y ∈ e '' ball 0 1
    · obtain ⟨x, hx, rfl⟩ := h
      have hl := (mem_ball_zero_iff.mp hx).le
      have hn : x ≠ 0 := fun h ↦ hz (h ▸ hy)
      rw [hg₁ _ hl]
      apply he.injective.ne
      apply hG₀ x hl hn
      rcases hy with h | h
      · exact Or.inl ⟨ball_subset_closedBall hx, h⟩
      exact Or.inr (mem_closedBall_zero_iff.mp (he.injective.mem_set_image.mp (hQ h)))
    rw [hg₂ y h]
    exact hm y (hy.resolve_right fun h' ↦ h
      (image_mono (closedBall_subset_ball (by norm_num : (1 : ℝ) / 2 < 1)) (hQ h')))

/-- Arbitrarily small maps homotopic to the identity that move every
point of a given proper compact subset. -/
theorem move_compact [ConnectedSpace X]
    (hc : ∀ z : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = z)
    {K : Set X} (hK : IsCompact K) {z : X} (hz : z ∉ K) {ε : ℝ} (hε : 0 < ε) :
    ∃ f : C(X, X), f.Homotopic (ContinuousMap.id X) ∧
      (∀ y, dist (f y) y < ε) ∧ ∀ y ∈ K, f y ≠ y := by
  classical
  choose e he he₀ he' using joint_chart NeZero.one_le hc z
  let U (y : X) := e y '' ball 0 (1 / 2)
  let Q (y : X) := K ∩ e y '' closedBall 0 (1 / 2)
  have hq (y : X) : IsCompact (Q y) := hK.inter_right
    (((isCompact_closedBall _ _).image (he y).continuous).isClosed)
  have hsub (s : Finset X) : (⋃ y ∈ s, Q y) ⊆ K :=
    iUnion₂_subset fun _ _ ↦ inter_subset_left
  have hm (s : Finset X) : SmallMotion (⋃ y ∈ s, Q y) := by
    induction s using Finset.induction_on with
    | empty =>
      simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty]
      intro a ha
      exact ⟨.id X, .refl _, fun x ↦ (dist_self x).trans_lt ha, fun _ h ↦ h.elim⟩
    | @insert y s _ ih =>
      rw [Finset.set_biUnion_insert, union_comm]
      refine add_chart (Finset.isCompact_biUnion _ fun x _ ↦ hq x)
        ih (he y) ?_ inter_subset_right
      rw [he₀ y]
      exact fun h ↦ hz (h.elim (fun h' ↦ hsub s h') (fun h' ↦ h'.1))
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U (fun y ↦ (he y).isOpenMap _ isOpen_ball)
    fun y _ ↦ mem_iUnion.mpr ⟨y, he' y⟩
  obtain ⟨f, hf, h₁, h₂⟩ := hm s ε hε
  refine ⟨f, hf, h₁, fun y hy ↦ h₂ y ?_⟩
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hs hy)
  exact mem_iUnion₂.mpr ⟨x, hx, hy, image_mono ball_subset_closedBall hxy⟩

end TopologyByExample.FixedPointIndex
