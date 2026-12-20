/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGDegreeSphere
import Mathlib.Tactic.Module

/-!
# Degree of the equatorial transition map

Compare each group section with a reflection taking the relevant pole to the
base point. Each comparison extends over a punctured sphere and hence contracts
to its value at a pole. On the equator the two reflections together act as
reflection in the hyperplane perpendicular to the argument. By the five-sphere
calculation the resulting map on fifth homology is twice a linear equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGDegree

open CWGBundle Metric
open scoped RealInnerProductSpace unitInterval

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

private theorem mirror_twice (u : E) (v : S E) : mirror u (mirror u v) = v :=
  Subtype.ext (Submodule.reflection_reflection _ v.val)

private theorem mirror_preserves (u : E) (x y : S E) :
    ⟪(mirror u x).val, (mirror u y).val⟫ = ⟪x.val, y.val⟫ :=
  (ℝ ∙ u)ᗮ.reflection.inner_map_map x.val y.val

private theorem mirror_takes (x y : S E) : mirror (x.val - y.val) x = y :=
  Subtype.ext (Submodule.reflection_sub ((unit_norm x).trans (unit_norm y).symm))

private theorem mirror_pair (p x w : S E)
    (hx : ⟪p.val, x.val⟫ = 0) (hw : ⟪p.val, w.val⟫ = 0) :
    (mirror (p.val - x.val) (mirror (x.val - (-p).val) w)).val =
      w.val - (2 * ⟪x.val, w.val⟫) • x.val := by
  have h₁ : ‖p.val - x.val‖ ^ 2 = 2 := by
    rw [norm_sub_sq_real, unit_norm, unit_norm, hx]
    norm_num
  have h₂ : ‖x.val + p.val‖ ^ 2 = 2 := by
    rw [add_comm, norm_add_sq_real, unit_norm, unit_norm, hx]
    norm_num
  have h₃ : ⟪p.val - x.val, x.val + p.val⟫ = 0 := by
    rw [inner_sub_left, inner_add_right, inner_add_right, unit_inner, unit_inner, hx,
      real_inner_comm p.val, hx]
    ring
  rw [mirror_val, mirror_val, coe_neg_sphere, sub_neg_eq_add, h₁, h₂,
    inner_sub_right, real_inner_smul_right, h₃, inner_sub_left, inner_add_left, hw]
  module

variable {G : Type} [Group G] [TopologicalSpace G] [MulAction G (S E)]
  (d : Data G E)
  (hi : ∀ (g : G) (x y : S E), ⟪(g • x).val, (g • y).val⟫ = ⟪x.val, y.val⟫)

private def lift (x : S E) (h : ⟪d.pole.val, x.val⟫ = 0) : d.Equator :=
  ⟨⟨x.val, Submodule.mem_orthogonal_singleton_iff_inner_right.mpr h⟩,
    mem_sphere_zero_iff_norm.mpr (unit_norm x)⟩

private theorem equator_inj : Function.Injective d.equator :=
  fun _ _ h ↦ Subtype.ext (Subtype.ext (congrArg (fun z : S E ↦ z.val) h))

private theorem via_equator {T : Type} [TopologicalSpace T] {f : T → d.Equator}
    (hc : Continuous fun t ↦ d.equator (f t)) : Continuous f :=
  by
    have h := continuous_subtypeVal.comp hc
    exact continuous_induced_rng.mpr (continuous_induced_rng.mpr h)

private theorem pair_equator (x w : d.Equator) :
    mirror (d.pole.val - (d.equator x).val)
      (mirror ((d.equator x).val - (-d.pole).val) (d.equator w)) =
      d.equator (turn w x) := by
  apply Subtype.ext
  rw [mirror_pair _ _ _ (d.equator_inner x) (d.equator_inner w)]
  exact (congrArg Subtype.val (turn_val w x)).symm

include hi in
private theorem act (x : S E) (g : G) (hg : g • d.pole = x) (v : d.Equator) :
    ⟪x.val, (g • d.equator v).val⟫ = 0 := by
  rw [← hg, hi, d.equator_inner]

private def northChange (v : d.Equator) (y : d.U) : d.Equator :=
  lift d (mirror (y.val.val - (-d.pole).val) (d.north y.val • d.equator v)) (by
    have h := mirror_preserves (y.val.val - (-d.pole).val) y.val
      (d.north y.val • d.equator v)
    rw [mirror_takes, coe_neg_sphere, inner_neg_left,
      act d hi _ _ (d.north_spec _ y.property) v, neg_eq_zero] at h
    exact h)

private def southChange (y : d.V) (v : d.Equator) : d.Equator :=
  lift d ((d.south y.val)⁻¹ • mirror (d.pole.val - y.val.val) (d.equator v)) (by
    have h := mirror_preserves (d.pole.val - y.val.val) d.pole (d.equator v)
    rw [mirror_takes, d.equator_inner] at h
    rw [← hi (d.south y.val), smul_inv_smul, d.south_spec _ y.property, h])

private def southBack (y : d.V) (v : d.Equator) : d.Equator :=
  lift d (mirror (d.pole.val - y.val.val) (d.south y.val • d.equator v)) (by
    rw [← mirror_preserves (d.pole.val - y.val.val), mirror_takes, mirror_twice]
    exact act d hi _ _ (d.south_spec _ y.property) v)

variable [IsTopologicalGroup G] [ContinuousSMul G (S E)]

omit [IsTopologicalGroup G] in
private theorem north_continuous (v : d.Equator) : Continuous (northChange d hi v) := by
  apply via_equator d
  have hn : Continuous (fun y : d.U ↦ d.north y.val) :=
    continuousOn_iff_continuous_domRestrict.mp d.continuous_north
  exact continuous_mirror ((continuous_subtypeVal.comp continuous_subtypeVal).sub continuous_const)
    (hn.smul continuous_const) (fun y ↦ sub_ne_zero.mpr (fun h ↦ y.property (Subtype.ext h)))

private theorem south_continuous {T : Type} [TopologicalSpace T]
    {f : T → d.V} {g : T → d.Equator} (hf : Continuous f) (hg : Continuous g) :
    Continuous fun t ↦ southChange d hi (f t) (g t) := by
  apply via_equator d
  have hs : Continuous (fun t ↦ d.south (f t).val) :=
    d.continuous_south.comp_continuous (continuous_subtypeVal.comp hf) (fun t ↦ (f t).property)
  exact hs.inv.smul (continuous_mirror
    (continuous_const.sub (continuous_subtypeVal.comp (continuous_subtypeVal.comp hf)))
    (d.continuous_equator.comp hg)
    (fun t ↦ sub_ne_zero.mpr (fun h ↦ (f t).property (Subtype.ext h.symm))))

private def southHomeo (y : d.V) : d.Equator ≃ₜ d.Equator where
  toFun := southChange d hi y
  invFun := southBack d hi y
  left_inv v := by
    apply equator_inj d
    change mirror _ (d.south y.val • ((d.south y.val)⁻¹ • mirror _ (d.equator v))) = _
    rw [smul_inv_smul, mirror_twice]
  right_inv v := by
    apply equator_inj d
    change (d.south y.val)⁻¹ • mirror _ (mirror _ (d.south y.val • d.equator v)) = _
    rw [mirror_twice, inv_smul_smul]
  continuous_toFun := south_continuous d hi continuous_const continuous_id
  continuous_invFun := by
    apply via_equator d
    exact continuous_mirror continuous_const (continuous_const.smul d.continuous_equator)
      (fun _ ↦ sub_ne_zero.mpr (fun h ↦ y.property (Subtype.ext h.symm)))

omit [ContinuousSMul G (S E)] in
private theorem factor (v : d.Equator) (x : d.Equator) :
    d.equator (southChange d hi ⟨d.equator x, d.equator_ne x⟩
      (turn (northChange d hi v ⟨d.equator x, d.equator_ne_neg x⟩) x)) =
    (d.transition x).val • d.equator v := by
  change (d.south (d.equator x))⁻¹ • mirror (d.pole.val - (d.equator x).val)
    (d.equator (turn (northChange d hi v ⟨d.equator x, d.equator_ne_neg x⟩) x)) = _
  rw [← pair_equator, mirror_twice, d.transition_val, mul_smul]
  change (d.south (d.equator x))⁻¹ • mirror ((d.equator x).val - (-d.pole).val)
    (mirror ((d.equator x).val - (-d.pole).val) (d.north (d.equator x) • d.equator v)) = _
  rw [mirror_twice]

include hi in
private theorem reduce (v : d.Equator) (f : C(d.H, d.Equator))
    (hf : ∀ g : d.H, d.equator (f g) = g.val • d.equator v) :
    ∃ (w : d.Equator) (e : d.Equator ≃ₜ d.Equator),
      (e.toContinuousMap.comp (turn w)).Homotopic (f.comp d.transition) := by
  let n := punctured (-d.pole) d.pole (unit_ne_neg d.pole)
  let s := punctured d.pole (-d.pole) (unit_ne_neg d.pole).symm
  let a (x : d.Equator) : d.U := ⟨d.equator x, d.equator_ne_neg x⟩
  let b (x : d.Equator) : d.V := ⟨d.equator x, d.equator_ne x⟩
  let N (z : I × d.Equator) := n.map (z.1, a z.2)
  let M (z : I × d.Equator) := s.map (z.1, b z.2)
  have cn : Continuous N := n.map.continuous.comp (continuous_fst.prodMk
    ((d.continuous_equator.comp continuous_snd).subtype_mk _))
  have cm : Continuous M := s.map.continuous.comp (continuous_fst.prodMk
    ((d.continuous_equator.comp continuous_snd).subtype_mk _))
  refine ⟨northChange d hi v ⟨d.pole, unit_ne_neg _⟩, southHomeo d hi
    ⟨-d.pole, (unit_ne_neg _).symm⟩, ⟨{
    toFun z := southChange d hi (M z) (turn (northChange d hi v (N z)) z.2)
    continuous_toFun := south_continuous d hi cm
      (continuous_mirror (continuous_subtypeVal.comp continuous_snd)
        ((north_continuous d hi v).comp cn) (fun z ↦ unit_ne z.2))
    map_zero_left := ?_
    map_one_left := ?_ }⟩⟩
  · intro x
    dsimp only [M, N]
    rw [n.start, s.start]
    rfl
  · intro x
    dsimp only [M, N]
    rw [n.finish, s.finish]
    exact equator_inj d ((factor d hi v x).trans (hf _).symm)

include hi in
/-- For a linear action on the six-sphere, evaluate the transition map of the two
hemispherical sections on any equatorial unit vector. The resulting map acts on
integral fifth homology by twice an isomorphism. -/
theorem transition_degree [FiniteDimensional ℝ E] (h : Module.finrank ℝ E = 7)
    (v : d.Equator) (f : C(d.H, d.Equator))
    (hf : ∀ g : d.H, d.equator (f g) = g.val • d.equator v) :
    ∃ e : SingularHomology ℤ d.Equator 5 ≃ₗ[ℤ] SingularHomology ℤ d.Equator 5,
      ∀ x, singularHomologyMap ℤ (f.comp d.transition) 5 x = (2 : ℤ) • e x := by
  obtain ⟨w, e, he⟩ := reduce d hi v f hf
  refine ⟨homotopyEquivSingularHomologyEquiv ℤ e.toHomotopyEquiv 5, fun x ↦ ?_⟩
  rw [← singularHomologyMap_congr_homotopic ℤ he, ← push_comp,
    turn_degree w (d.perp_finrank (n := 6) h), map_zsmul]
  rfl

end TopologyByExample.CWGDegree
