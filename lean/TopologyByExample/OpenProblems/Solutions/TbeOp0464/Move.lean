/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0464.Comm
public import TopologyByExample.OpenProblems.Solutions.TbeOp0464.Locality
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Geometry.Manifold.Instances.Sphere
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Moving a modification of the identity around the sphere

We alter the identity near a center so its image omits that center. The resulting maps
are null-homotopic and vary continuously with the center and radius. For a fixed
representation the value on an admissible modification is locally constant, by the
supported commutator calculation. The admissible radii at a center form an interval,
and removing the finitely many exceptional centers leaves a connected space. Thus
the value is independent of both parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Set Metric Filter Opit2Ch38To55
open scoped Quaternion Topology

/-- Before normalization, push each nearby point away from the center `u`.
The parameter `t` is the reciprocal radius. -/
private def pushAway (u : ThreeSphere) (t : ℝ) (x : ThreeSphere) : ℍ :=
  (x : ℍ) - (2 * max 0 (1 - dist x u * t)) • (u : ℍ)

/-- Any point on the closed positive ray through `u` would have come from `u` itself,
which is sent to `-u`. -/
private lemma pushAway_avoids_ray (u : ThreeSphere) (t : ℝ) (x : ThreeSphere)
    {a : ℝ} (ha : 0 ≤ a) : pushAway u t x ≠ a • (u : ℍ) := by
  intro he
  let c := 2 * max 0 (1 - dist x u * t)
  have hc : 0 ≤ c := by unfold c; positivity
  have hx : (x : ℍ) = (a + c) • (u : ℍ) := by
    rw [add_smul]
    exact sub_eq_iff_eq_add.mp he
  have hr := congrArg norm hx
  rw [norm_smul, norm_eq_of_mem_sphere, norm_eq_of_mem_sphere, mul_one,
    Real.norm_of_nonneg (add_nonneg ha hc)] at hr
  rw [← hr, one_smul] at hx
  have hu : x = u := Subtype.ext hx
  simp [c, hu] at hr
  linarith

private lemma pushAway_ne_zero (u : ThreeSphere) (t : ℝ) (x : ThreeSphere) :
    pushAway u t x ≠ 0 := by
  simpa using pushAway_avoids_ray u t x (le_refl (0 : ℝ))

/-- Normalize the displaced point back to the unit sphere. -/
private def deform (u : ThreeSphere) (t : ℝ) (x : ThreeSphere) : ThreeSphere :=
  ⟨NormedSpace.normalize (pushAway u t x), mem_sphere_zero_iff_norm.mpr
    (NormedSpace.norm_normalize (pushAway_ne_zero u t x))⟩

private lemma continuous_deform :
    Continuous (fun z : (ThreeSphere × ℝ) × ThreeSphere ↦ deform z.1.1 z.1.2 z.2) := by
  have hc : Continuous (fun z : (ThreeSphere × ℝ) × ThreeSphere ↦
      pushAway z.1.1 z.1.2 z.2) := by unfold pushAway; fun_prop
  exact ((hc.norm.inv₀ fun z ↦ norm_ne_zero_iff.mpr
    (pushAway_ne_zero z.1.1 z.1.2 z.2)).smul hc).subtype_mk _

private lemma deform_avoids_center (u : ThreeSphere) (t : ℝ) (x : ThreeSphere) :
    deform u t x ≠ u := by
  intro he
  apply pushAway_avoids_ray u t x (norm_nonneg (pushAway u t x))
  have hn : NormedSpace.normalize (pushAway u t x) = (u : ℍ) := congrArg Subtype.val he
  simpa only [hn] using (NormedSpace.norm_smul_normalize (pushAway u t x)).symm

/-- A map missing one point is homotopic first to its antipode and then to the unit. -/
private lemma null_of_omits (f : C(ThreeSphere, ThreeSphere)) (u : ThreeSphere)
    (hf : ∀ x, f x ≠ u) : f.Homotopic 1 := by
  have := CWManifolds.threeSphere_pathConnectedSpace
  let p := PathConnectedSpace.somePath (-u) (1 : ThreeSphere)
  refine (homotopic_of_ne_neg f (ContinuousMap.const _ (-u)) (fun x ↦ ?_)).trans ?_
  · simpa using hf x
  · exact ⟨{
      toFun := fun z ↦ p z.1
      continuous_toFun := p.continuous.comp continuous_fst
      map_zero_left := fun _ ↦ p.source
      map_one_left := fun _ ↦ p.target
    }⟩

/-- The family indexed by center and radius. We use only positive radii. -/
private def moving (p : ThreeSphere × ℝ) : G :=
  let f : C(ThreeSphere, ThreeSphere) :=
    ⟨deform p.1 p.2⁻¹, continuous_deform.comp (f := fun x ↦ ((p.1, p.2⁻¹), x))
      (continuous_const.prodMk continuous_id)⟩
  G.mk f (null_of_omits f p.1 (deform_avoids_center p.1 p.2⁻¹))

/-- A null-homotopic modification of the identity within radius `r` of `u`. -/
def bump (u : ThreeSphere) (r : ℝ) (_hr : 0 < r) (_hr' : r < 1) : G := moving (u, r)

/-- Off the chosen closed ball the modification leaves each point fixed. -/
theorem bump_eq (u : ThreeSphere) (r : ℝ) (hr : 0 < r) (hr' : r < 1) (x : ThreeSphere)
    (hx : x ∉ closedBall u r) : (bump u r hr hr').toMap x = x := by
  have hg : r < dist x u := lt_of_not_ge (mt mem_closedBall.mpr hx)
  have h : 1 - dist x u * r⁻¹ ≤ 0 := by
    rw [← div_eq_mul_inv, sub_nonpos, le_div_iff₀ hr, one_mul]
    exact hg.le
  apply Subtype.ext
  change NormedSpace.normalize (pushAway u r⁻¹ x) = (x : ℍ)
  rw [pushAway, max_eq_left h, mul_zero, zero_smul, sub_zero]
  exact NormedSpace.normalize_eq_self_of_norm_eq_one (norm_eq_of_mem_sphere x)

private lemma moving_continuousAt (p : ThreeSphere × ℝ) (hp : 0 < p.2) (x : ThreeSphere) :
    ContinuousAt (fun z : (ThreeSphere × ℝ) × ThreeSphere ↦ (moving z.1).toMap z.2) (p, x) := by
  let f : (ThreeSphere × ℝ) × ThreeSphere → (ThreeSphere × ℝ) × ThreeSphere :=
    fun z ↦ ((z.1.1, z.1.2⁻¹), z.2)
  have hf : ContinuousAt f (p, x) := by
    unfold f
    exact (continuousAt_fst.fst.prodMk (continuousAt_fst.snd.inv₀ hp.ne')).prodMk continuousAt_snd
  exact continuous_deform.continuousAt.comp (f := f) hf

/-- Compactness keeps the quotient of two nearby modifications uniformly near the identity. -/
private lemma quotient_near_one (p : ThreeSphere × ℝ) (hp : 0 < p.2)
    {W : Set ThreeSphere} (hW : W ∈ 𝓝 (1 : ThreeSphere)) :
    ∀ᶠ q in 𝓝 p, ∀ x, ((moving p)⁻¹ * moving q).toMap x ∈ W := by
  have hc := isCompact_univ (X := ThreeSphere)
  suffices ∀ᶠ q in 𝓝 p, ∀ x ∈ (univ : Set ThreeSphere),
      ((moving p)⁻¹ * moving q).toMap x ∈ W by simpa using this
  apply hc.eventually_forall_of_forall_eventually
  intro x _
  have hf : ContinuousAt (fun z : (ThreeSphere × ℝ) × ThreeSphere ↦
      ((moving p)⁻¹ * moving z.1).toMap z.2) (p, x) :=
    ((moving p).toMap.continuous.comp continuous_snd).continuousAt.inv.mul
      (moving_continuousAt p hp x)
  apply hf.preimage_mem_nhds
  simpa using hW

/-- The closed ball remains inside the chosen open neighborhood for nearby parameters. -/
private lemma nearby_balls (p : ThreeSphere × ℝ) {U : Set ThreeSphere} (hU : IsOpen U)
    (hb : closedBall p.1 p.2 ⊆ U) :
    ∀ᶠ q in 𝓝 p, closedBall q.1 q.2 ⊆ U := by
  have he : ∀ᶠ q : ThreeSphere × ℝ in 𝓝 p, ∀ x ∈ Uᶜ, q.2 < dist x q.1 := by
    apply hU.isClosed_compl.isCompact.eventually_forall_of_forall_eventually
    intro x hx
    have hc : Continuous (fun z : (ThreeSphere × ℝ) × ThreeSphere ↦ dist z.2 z.1.1) := by
      fun_prop
    exact continuousAt_fst.snd.eventually_lt hc.continuousAt
      (lt_of_not_ge (fun h ↦ hx (hb (mem_closedBall.mpr h))))
  filter_upwards [he] with q hq x hx
  by_contra hn
  exact (hq x hn).not_ge (mem_closedBall.mp hx)

variable {n : ℕ}

/-- A small change of the parameters gives a quotient killed by the representation.
Continuity is used only for the sphere-valued functions. -/
private lemma nearby_value (π : FinUnitaryRep G n) (p : ThreeSphere × ℝ)
    (hp : Admissible π p.1 p.2) :
    ∀ᶠ q in 𝓝 p, Admissible π q.1 q.2 ∧ π.val (moving q) = π.val (moving p) := by
  obtain ⟨U, hU, hpU, hg⟩ := hp.2.2
  obtain ⟨W, hW, hk⟩ := kills_small π
  have hi : ∀ᶠ q in 𝓝 p, q.2 ∈ Ioo (0 : ℝ) 1 :=
    continuousAt_snd.preimage_mem_nhds (Ioo_mem_nhds hp.1 hp.2.1)
  filter_upwards [hi, nearby_balls p hU hpU, quotient_near_one p hp.1 hW] with q hq hqU hquot
  refine ⟨⟨hq.1, hq.2, U, hU, hqU, hg⟩, ?_⟩
  have hs : closure {x | ((moving p)⁻¹ * moving q).toMap x ≠ 1} ⊆ U := by
    refine (closure_minimal ?_ (isClosed_closedBall.union isClosed_closedBall)).trans
      (union_subset hpU hqU)
    intro x hx
    by_contra hn
    have hxp : (moving p).toMap x = x := bump_eq p.1 p.2 hp.1 hp.2.1 x (fun h ↦ hn (.inl h))
    have hxq : (moving q).toMap x = x := bump_eq q.1 q.2 hq.1 hq.2 x (fun h ↦ hn (.inr h))
    exact hx (by simp [hxp, hxq])
  have he := hk U hU hg _ hs hquot
  have hm : π.val (moving p * ((moving p)⁻¹ * moving q)) = π.val (moving p * 1) := by
    apply Subtype.ext
    rw [π.property.2, he, π.property.2]
  simpa using hm

/-- The admissible radii form an interval because shrinking a ball preserves admissibility. -/
private lemma same_center (π : FinUnitaryRep G n) (u : ThreeSphere)
    {r s : ℝ} (hr : Admissible π u r) (hs : Admissible π u s) :
    π.val (moving (u, r)) = π.val (moving (u, s)) := by
  let R := {t : ℝ | Admissible π u t}
  have hi : R.OrdConnected := by
    constructor
    intro a ha b hb t ht
    obtain ⟨U, hU, hsub, hg⟩ := hb.2.2
    exact ⟨ha.1.trans_le ht.1, ht.2.trans_lt hb.2.1, U, hU,
      (closedBall_subset_closedBall ht.2).trans hsub, hg⟩
  have : PreconnectedSpace R := isPreconnected_iff_preconnectedSpace.mp hi.isPreconnected
  have hc : IsLocallyConstant (fun t : R ↦ π.val (moving (u, t.val))) := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro t
    have hf : Continuous (fun z : R ↦ (u, z.val)) :=
      continuous_const.prodMk continuous_subtypeVal
    exact (hf.continuousAt.tendsto.eventually (nearby_value π (u, t.val) t.property)).mono
      (fun _ h ↦ h.2)
  exact hc.apply_eq_of_preconnectedSpace ⟨r, hr⟩ ⟨s, hs⟩

/-- Stereographic projection from a deleted point leaves only finitely many points
to avoid in Euclidean three-space. -/
private lemma sphere_complement_preconnected {s : Set ThreeSphere} (hs : s.Finite) :
    IsPreconnected sᶜ := by
  rcases s.eq_empty_or_nonempty with h | ⟨u, hu⟩
  · have := CWManifolds.threeSphere_pathConnectedSpace
    rw [h, compl_empty]
    exact isPreconnected_univ
  have : Fact (Module.finrank ℝ ℍ = 3 + 1) :=
    ⟨Quaternion.linearIsometryEquivTuple.toLinearEquiv.finrank_eq.trans
      finrank_euclideanSpace_fin⟩
  let e := stereographic' 3 u
  have ht : e.target = univ := stereographic'_target u
  have hx : e.source = {u}ᶜ := stereographic'_source u
  have hi : InjOn e.symm (e.symm ⁻¹' s) := e.symm.injOn.mono (by
    change _ ⊆ e.target
    rw [ht]
    exact subset_univ _)
  have hr : 1 < Module.rank ℝ (EuclideanSpace ℝ (Fin 3)) := by
    rw [← Module.finrank_eq_rank, finrank_euclideanSpace_fin]
    norm_num
  have hc := (hs.preimage hi).countable.isConnected_compl_of_one_lt_rank hr
  have he : e.symm '' (e.symm ⁻¹' s)ᶜ = sᶜ := by
    ext x
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact hz
    · intro h
      have hm : x ∈ e.source := by
        rw [hx]
        exact fun hxu ↦ h ((show x = u from hxu) ▸ hu)
      refine ⟨e x, ?_, e.left_inv hm⟩
      change e.symm (e x) ∉ s
      rwa [e.left_inv hm]
  rw [← he]
  exact (hc.image e.symm (e.continuousOn_symm.mono
    (by rw [ht]; exact subset_univ _))).isPreconnected

private lemma center_iff (π : FinUnitaryRep G n) (u : ThreeSphere) :
    u ∈ (exceptional π)ᶜ ↔ ∃ r, Admissible π u r := by
  change (¬ ¬ ∃ U, IsOpen U ∧ u ∈ U ∧ Good π U) ↔ _
  rw [not_not]
  constructor
  · rintro ⟨U, hU, hu, hg⟩
    obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hU u hu
    obtain ⟨r, hr, hr'⟩ := exists_between (lt_min hε zero_lt_one)
    obtain ⟨hrε, hr₁⟩ := lt_min_iff.mp hr'
    exact ⟨r, hr, hr₁, U, hU, (closedBall_subset_ball hrε).trans hsub, hg⟩
  · rintro ⟨r, hr, _, U, hU, hsub, hg⟩
    exact ⟨U, hU, hsub (mem_closedBall_self hr.le), hg⟩

/-- All admissible modifications have the same image. At each nonexceptional center,
choose any admissible radius. Its value is locally constant because the same radius works
at all nearby centers and changing the radius there preserves the value. -/
theorem move {n : ℕ} (π : FinUnitaryRep G n) {u v : ThreeSphere} {r s : ℝ}
    (hu : Admissible π u r) (hv : Admissible π v s) :
    π.val (bump u r hu.1 hu.2.1) = π.val (bump v s hv.1 hv.2.1) := by
  let X := (exceptional π)ᶜ
  have : PreconnectedSpace X := isPreconnected_iff_preconnectedSpace.mp
    (sphere_complement_preconnected (finite_exceptional π))
  let a : X := ⟨u, (center_iff π u).mpr ⟨r, hu⟩⟩
  let b : X := ⟨v, (center_iff π v).mpr ⟨s, hv⟩⟩
  choose radius hr using fun x : X ↦ (center_iff π x.val).mp x.property
  have hc : IsLocallyConstant (fun x : X ↦ π.val (moving (x.val, radius x))) := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro x
    have hf : Continuous (fun y : X ↦ (y.val, radius x)) :=
      continuous_subtypeVal.prodMk continuous_const
    filter_upwards [hf.continuousAt.tendsto.eventually
      (nearby_value π (x.val, radius x) (hr x))] with y hy
    exact (same_center π y.val (hr y) hy.1).trans hy.2
  exact (same_center π u hu (hr a)).trans
    ((hc.apply_eq_of_preconnectedSpace a b).trans (same_center π v (hr b) hv))

end TopologyByExample.OpenProblems.Solutions.TbeOp0464
