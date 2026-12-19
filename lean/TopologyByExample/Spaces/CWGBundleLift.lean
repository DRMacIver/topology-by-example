/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGBundleBase
public import TopologyByExample.Spaces.CWCircleBase

/-!
# Lifting a sphere's characteristic map

Use the northern section on an inner cube containing the preimage of the north
pole. On the remaining annulus take the southern section multiplied by the
transition at the point of the inner boundary on the same ray. The two formulas
agree along that boundary, giving a continuous lift of the entire closed cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGBundle

open Set Metric Topology Function CWManifolds

/-- Coordinates on a characteristic cube, using the maximum norm. -/
abbrev Box (n : ℕ) := Fin n → ℝ

/-- Glue two continuous formulas on a closed unit cube along a concentric smaller cube. -/
theorem radial_glue {n : ℕ} {X : Type} [TopologicalSpace X] {b : ℝ}
    {a c : Box n → X} (ha : ContinuousOn a {x | ‖x‖ ≤ b})
    (hc : ContinuousOn c {x | b ≤ ‖x‖ ∧ ‖x‖ ≤ 1})
    (he : ∀ x, ‖x‖ = b → a x = c x) :
    ContinuousOn (fun x ↦ if ‖x‖ ≤ b then a x else c x) (closedBall 0 1) := by
  let A : Set (Box n) := {x | ‖x‖ ≤ b}
  let B : Set (Box n) := {x | b ≤ ‖x‖ ∧ ‖x‖ ≤ 1}
  have hA : IsClosed A := isClosed_le continuous_norm continuous_const
  have hB : IsClosed B := (isClosed_le continuous_const continuous_norm).inter
    (isClosed_le continuous_norm continuous_const)
  have hs : closedBall 0 1 ⊆ A ∪ B := by
    intro x hx
    rcases le_total ‖x‖ b with h | h
    · exact .inl h
    · exact .inr ⟨h, by simpa only [mem_closedBall, dist_zero_right] using hx⟩
  refine ContinuousOn.mono ?_ hs
  rw [continuousOn_union_iff_of_isClosed hA hB]
  refine ⟨ha.congr fun x hx ↦ ite_eq_left hx, hc.congr fun x hx ↦ ?_⟩
  split
  · exact he x (le_antisymm ‹_› hx.1)
  · rfl

namespace Data

variable {G E : Type} [Group G] [TopologicalSpace G] [NormedAddCommGroup E]
  [InnerProductSpace ℝ E] [MulAction G (S E)] (d : Data G E)

/-- A lift of a characteristic map of the base sphere. Only the composite
with the orbit projection needs to be constant on the boundary. -/
structure Lift (n : ℕ) where
  /-- A group element above each parameter. -/
  map : Box n → G
  /-- The lift is continuous on the closed cube. -/
  cont : ContinuousOn map (closedBall 0 1)
  /-- On the interior, the projection maps bijectively onto the punctured sphere. -/
  interior : BijOn (d.proj ∘ map) (ball 0 1) d.U
  /-- The boundary maps to the antipode of the pole. -/
  boundary : ∀ x ∈ sphere 0 1, d.proj (map x) = -d.pole

theorem neg_pole_ne : -d.pole ≠ d.pole := by
  intro h
  have he := congrArg (fun x : S E ↦ inner ℝ d.pole.val x.val) h
  change inner ℝ d.pole.val (-d.pole.val) = inner ℝ d.pole.val d.pole.val at he
  rw [inner_neg_right, neg_eq_self, inner_self_eq_zero] at he
  exact d.pole_ne_zero he

theorem proj_surjective : Surjective d.proj := by
  intro x
  by_cases h : x = d.pole
  · exact ⟨1, by rw [proj, one_smul, h]⟩
  · exact ⟨d.south x, d.south_spec _ h⟩

variable [IsTopologicalGroup G]

private theorem collar_lift {n : ℕ} (f : Box n → S E)
    (hf : ContinuousOn f (closedBall 0 1)) (hi : BijOn f (ball 0 1) d.U)
    (hb : ∀ x ∈ sphere 0 1, f x = -d.pole) : Nonempty (d.Lift n) := by
  obtain ⟨u, hu, heu⟩ := hi.surjOn (show d.pole ∈ d.U from d.neg_pole_ne.symm)
  have hu' : ‖u‖ < 1 := by simpa only [mem_ball, dist_zero_right] using hu
  let b := (1 + ‖u‖) / 2
  have h0 : 0 < b := by unfold b; positivity
  have h1 : b < 1 := by unfold b; linarith
  have hul : ‖u‖ < b := by unfold b; linarith
  let A : Set (Box n) := {x | ‖x‖ ≤ b}
  let B : Set (Box n) := {x | b ≤ ‖x‖ ∧ ‖x‖ ≤ 1}
  have ha : A ⊆ ball 0 1 := fun x hx ↦ by
    rw [mem_ball, dist_zero_right]
    exact lt_of_le_of_lt hx h1
  have hc : B ⊆ closedBall 0 1 := fun x hx ↦ by
    rw [mem_closedBall, dist_zero_right]
    exact hx.2
  have hs : MapsTo f B d.V := by
    intro x hx he
    change f x = d.pole at he
    rcases hx.2.lt_or_eq with hk | hk
    · have hxu : x = u := hi.injOn (by simpa only [mem_ball, dist_zero_right] using hk)
        hu (he.trans heu.symm)
      exact not_le.mpr hul (hxu ▸ hx.1)
    · exact d.neg_pole_ne ((hb x (mem_sphere_zero_iff_norm.mpr hk)).symm.trans he)
  let r : Box n → Box n := fun x ↦ (b / ‖x‖) • x
  have hr : ContinuousOn r B :=
    (continuousOn_const.div (continuous_norm.continuousOn (s := B))
      (fun _ hx ↦ (h0.trans_le hx.1).ne')).smul continuous_id.continuousOn
  have hr' (x : Box n) (hx : x ∈ B) : ‖r x‖ = b := by
    have hx' := h0.trans_le hx.1
    unfold r
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (div_pos h0 hx'),
      div_mul_cancel₀ _ hx'.ne']
  have hra : MapsTo r B A := fun x hx ↦ (hr' x hx).le
  have hrb : MapsTo r B B := fun x hx ↦ ⟨(hr' x hx).ge, (hr' x hx).le.trans h1.le⟩
  let l : Box n → G := d.north ∘ f
  let m : Box n → G := d.south ∘ f
  let k : Box n → G := fun x ↦ m x * ((m (r x))⁻¹ * l (r x))
  have hl : ContinuousOn l A :=
    d.continuous_north.comp (hf.mono (ha.trans ball_subset_closedBall))
      (fun _ h ↦ hi.mapsTo (ha h))
  have hm : ContinuousOn m B := d.continuous_south.comp (hf.mono hc) hs
  have hk : ContinuousOn k B := hm.mul ((hm.comp hr hrb).inv.mul (hl.comp hr hra))
  let g : Box n → G := fun x ↦ if ‖x‖ ≤ b then l x else k x
  have hg : ContinuousOn g (closedBall 0 1) := by
    refine radial_glue hl hk fun x hx ↦ ?_
    have he : r x = x := by simp only [r, hx, div_self h0.ne', one_smul]
    simp only [k, he, mul_inv_cancel_left]
  have hp (x : Box n) (hx : x ∈ closedBall 0 1) : d.proj (g x) = f x := by
    by_cases h : ‖x‖ ≤ b
    · rw [show g x = l x from ite_eq_left h]
      exact d.north_spec _ (hi.mapsTo (ha h))
    · have hB : x ∈ B := ⟨(not_le.mp h).le,
        by simpa only [mem_closedBall, dist_zero_right] using hx⟩
      have he : m (r x) • d.pole = l (r x) • d.pole :=
        (d.south_spec _ (hs (hrb hB))).trans (d.north_spec _ (hi.mapsTo (ha (hra hB)))).symm
      rw [show g x = k x from ite_eq_right h, proj]
      unfold k
      rw [mul_smul, mul_smul, ← he, inv_smul_smul]
      exact d.south_spec _ (hs hB)
  exact ⟨⟨g, hg, hi.congr (fun x hx ↦ (hp x (ball_subset_closedBall hx)).symm),
    fun x hx ↦ (hp x (sphere_subset_closedBall hx)).trans (hb x hx)⟩⟩

/-- Every such sphere bundle has a lift of the standard characteristic map
after choosing a homeomorphism carrying its collapsed point to the antipode. -/
theorem lift_exists [ContinuousSMul G (S E)] [FiniteDimensional ℝ E]
    {n : ℕ} (h : Module.finrank ℝ E = n + 1) : Nonempty (d.Lift n) := by
  let e := (sphereHomeo h).symm
  obtain ⟨g, hg⟩ := d.proj_surjective (e (euclSphereSouthPole n))
  obtain ⟨a, ha⟩ := d.proj_surjective (-d.pole)
  let k := e.trans (Homeomorph.smul (a * g⁻¹))
  have hs : k (euclSphereSouthPole n) = -d.pole := by
    change (a * g⁻¹) • e (euclSphereSouthPole n) = _
    rw [← hg, proj, mul_smul, inv_smul_smul]
    exact ha
  refine d.collar_lift (k ∘ euclSphereCellMap n)
    (k.continuous.comp_continuousOn (continuousOn_euclSphereCellMap _)) ?_ ?_
  · have hbij : BijOn (euclSphereCellMap n) (ball 0 1) {euclSphereSouthPole n}ᶜ :=
      (euclSphereCellPartialEquiv n).bijOn
    refine BijOn.comp ?_ hbij
    rw [U, ← hs]
    exact ⟨fun _ hx h ↦ hx (k.injective h), k.injective.injOn, fun y hy ↦
      ⟨k.symm y, fun h ↦ hy (k.symm_apply_eq.mp h), k.apply_symm_apply _⟩⟩
  · intro x hx
    rw [comp_apply, euclSphereCellMap_eq_southPole_of_mem_sphere hx, hs]

end Data

end TopologyByExample.CWGBundle
