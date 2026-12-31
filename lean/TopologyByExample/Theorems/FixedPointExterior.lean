/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFaceChart
import TopologyByExample.Theorems.FixedPointJointChart
import TopologyByExample.Theorems.BrownMonotoneEngulfing
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Moving a proper compact subset by a homeomorphism isotopic to the identity

Choose a point outside the compact set. Use finitely many charts centred there
to cover the set by the images of their half balls. At each step remove the
fixed points on the new boundary by a small isotopy. Conjugate the resulting
isotopy by a homeomorphism compressing all remaining interior fixed points
into a neighbourhood of the centre disjoint from the compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [MetricSpace X] {m : ℕ}
local notation "V" => Fin m → ℝ

open BrownMonotone in
/-- If a self-map moves the boundary of a coordinate ball, a homeomorphism
supported in the ball can carry its interior fixed points into any prescribed
open neighbourhood of the centre. -/
theorem compress_chart_fixed_set {e : V → X} (he : IsOpenEmbedding e)
    {r : ℝ} (hr : 0 < r) (hr' : r ≤ 1)
    {U : Set X} (hU : IsOpen U) (hz : e 0 ∈ U)
    {g : X → X} (hg : Continuous g) (hb : ∀ x ∈ sphere 0 r, g (e x) ≠ e x) :
    ∃ ψ : X ≃ₜ X, (∀ y, y ∉ e '' ball 0 r → ψ y = y) ∧
      ∀ y ∈ e '' closedBall 0 r, g y = y → ψ y ∈ U := by
  let L := closedBall (0 : V) r ∩ {x | g (e x) = e x}
  have hL : IsClosed L := isClosed_closedBall.inter
    (isClosed_eq (hg.comp he.continuous) he.continuous)
  have hs : L ⊆ ball 0 r := fun x hx ↦
    lt_of_le_of_ne (mem_closedBall.mp hx.1) (fun heq ↦ hb x (mem_sphere.mpr heq) hx.2)
  obtain ⟨b, ⟨hb₀, hbr⟩, hLb⟩ := exists_pos_lt_subset_ball hr hL hs
  obtain ⟨a, ha, haU⟩ := Metric.isOpen_iff.mp (hU.preimage he.continuous) 0 hz
  obtain ⟨c, hc, hca⟩ := exists_between (lt_min hr ha)
  obtain ⟨hcr, hca'⟩ := lt_min_iff.mp hca
  let σ := radialBend (E := V) 0 b c r le_rfl hb₀ hbr hc hcr
  have hσ (x : V) (hx : r ≤ ‖x‖) : σ x = x :=
    radialBend_eq_of_le_norm 0 b c r le_rfl hb₀ hbr hc hcr hx
  obtain ⟨ψ, hψ, hψ'⟩ := extend_chart_homeomorph he σ
    (fun x hx ↦ hσ x (hr'.trans (not_lt.mp (fun h ↦ hx (mem_ball_zero_iff.mpr h)))))
  refine ⟨ψ, fun y hy ↦ ?_, ?_⟩
  · by_cases h : y ∈ e '' ball 0 1
    · obtain ⟨x, -, rfl⟩ := h
      have hxr : r ≤ ‖x‖ := not_lt.mp fun h ↦ hy ⟨x, mem_ball_zero_iff.mpr h, rfl⟩
      rw [hψ, hσ x hxr]
    · exact hψ' y h
  · rintro _ ⟨x, hx, rfl⟩ hfix
    have hxb : ‖x‖ ≤ b := (mem_ball_zero_iff.mp (hLb ⟨hx, hfix⟩)).le
    have hxc : ‖σ x‖ ≤ c :=
      (norm_radialBend_le_iff 0 b c r le_rfl hb₀ hbr hc hcr x).mpr hxb
    rw [hψ]
    exact haU (mem_ball_zero_iff.mpr (hxc.trans_lt hca'))

variable [NeZero m]

/-- Add a compact subset of a chart to the region moved at the end of an isotopy,
provided the centre is outside both the old and new regions. -/
theorem extend_motion_chart {P Q : Set X} (hP : IsCompact P) (hQ : IsCompact Q)
    (F : Isotopy X) (hF : ∀ x ∈ P, F.map 1 x ≠ x)
    {e : V → X} (he : IsOpenEmbedding e)
    (hz : e 0 ∉ P ∪ Q) (hs : Q ⊆ e '' closedBall 0 (1 / 2)) :
    ∃ H : Isotopy X, ∀ x ∈ P ∪ Q, H.map 1 x ≠ x := by
  have hr : (0 : ℝ) < 1 / 2 := half_pos one_pos
  have hr' : (1 : ℝ) / 2 < 1 := half_lt_self one_pos
  have ha := avoid_onFaces_chart he (isCompact_sphere 0 (1 / 2)) (onFaces_sphere _ _)
    (sphere_subset_ball hr')
  obtain ⟨G, hG⟩ := ha.extend_motion hP F hF
  obtain ⟨ψ, hψ, hc⟩ := compress_chart_fixed_set he hr hr'.le
    (hP.union hQ).isClosed.isOpen_compl hz (G.map 1).continuous
    (fun x hx ↦ hG (e x) (Or.inr (mem_image_of_mem _ hx)))
  refine ⟨G.conjugate ψ, fun y hy heq ↦ ?_⟩
  obtain ⟨x, rfl⟩ := ψ.surjective y
  change ψ (G.map 1 (ψ.symm (ψ x))) = ψ x at heq
  rw [ψ.symm_apply_apply] at heq
  have hfix := ψ.injective heq
  by_cases hx : x ∈ e '' closedBall 0 (1 / 2)
  · exact hc x hx hfix hy
  · rw [hψ x (fun h ↦ hx (image_mono ball_subset_closedBall h))] at hy
    exact hG x (Or.inl (hy.resolve_right (fun h ↦ hx (hs h)))) hfix

variable [ConnectedSpace X]

/-- An isotopy of a connected metrised manifold can end without fixed points
on any prescribed proper compact subset. -/
theorem move_compact_isotopy
    (hc : ∀ z : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = z)
    {K : Set X} (hK : IsCompact K) {z : X} (hz : z ∉ K) :
    ∃ H : Isotopy X, ∀ x ∈ K, H.map 1 x ≠ x := by
  classical
  choose e he he₀ he' using joint_chart NeZero.one_le hc z
  let U (y : X) := e y '' ball 0 (1 / 2)
  let Q (y : X) := K ∩ e y '' closedBall 0 (1 / 2)
  have hq (y : X) : IsCompact (Q y) := hK.inter_right
    (((isCompact_closedBall _ _).image (he y).continuous).isClosed)
  have hsub (s : Finset X) : (⋃ y ∈ s, Q y) ⊆ K :=
    iUnion₂_subset fun _ _ ↦ inter_subset_left
  have hm (s : Finset X) : ∃ H : Isotopy X, ∀ x ∈ ⋃ y ∈ s, Q y, H.map 1 x ≠ x := by
    induction s using Finset.induction_on with
    | empty =>
      simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty]
      exact ⟨.refl X, fun _ h ↦ h.elim⟩
    | @insert y s _ ih =>
      rw [Finset.set_biUnion_insert, union_comm]
      obtain ⟨F, hF⟩ := ih
      refine extend_motion_chart (Finset.isCompact_biUnion _ fun x _ ↦ hq x)
        (hq y) F hF (he y) ?_ inter_subset_right
      rw [he₀ y]
      exact fun h ↦ hz (h.elim (fun h' ↦ hsub s h') (fun h' ↦ h'.1))
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U (fun y ↦ (he y).isOpenMap _ isOpen_ball)
    (fun y _ ↦ mem_iUnion.mpr ⟨y, he' y⟩)
  obtain ⟨H, hH⟩ := hm s
  refine ⟨H, fun x hx ↦ hH x ?_⟩
  obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp (hs hx)
  exact mem_iUnion₂.mpr ⟨y, hy, hx, image_mono ball_subset_closedBall hyx⟩

/-- A homeomorphism homotopic to the identity and moving a given compact set. -/
theorem move_compact_homeomorph
    (hc : ∀ z : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = z)
    {K : Set X} (hK : IsCompact K) {z : X} (hz : z ∉ K) :
    ∃ f : X ≃ₜ X, (⟨f, f.continuous⟩ : C(X, X)).Homotopic (.id X) ∧
      ∀ x ∈ K, f x ≠ x := by
  obtain ⟨H, hH⟩ := move_compact_isotopy hc hK hz
  exact ⟨H.map 1, H.homotopic, hH⟩

assert_standard_axioms move_compact_isotopy
assert_standard_axioms move_compact_homeomorph

end TopologyByExample.FixedPointIndex
