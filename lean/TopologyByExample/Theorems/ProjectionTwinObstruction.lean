/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionTwinWedge
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# The two cones obstruct semilocal contractibility

To collapse all sufficiently late spheres of either base, their common
point must visit the corresponding apex. At the first visit to either
apex, the opposite projection is already constant near the common point.
This would collapse that side's late spheres without reaching its apex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval
namespace TopologyByExample.IndependentProjection.Twin

open CWComplexes CWManifolds LocalHomotopy
variable {U : Set W}

private theorem late (hu : U ∈ 𝓝 hub) (a : C(Cone, W)) (ha : a root = hub)
    (V : Set U) (hv : V ∈ 𝓝 (⟨hub, mem_of_mem_nhds hu⟩ : U)) :
    ∃ n, ∃ j : C(S n, U), (∀ z, (j z).val = a (ray (arm n z) 1)) ∧ ∀ z, j z ∈ V := by
  obtain ⟨O, ho, hsub⟩ := (mem_nhds_subtype U _ V).mp hv
  let i : C(E, W) := ⟨fun e ↦ a (ray e 1),
    a.continuous.comp (continuous_ray.comp (continuous_id.prodMk continuous_const))⟩
  have h : i ⁻¹' (U ∩ O) ∈ 𝓝 o := by
    apply i.continuous.continuousAt.preimage_mem_nhds
    rw [show i o = hub from ha]
    exact inter_mem hu ho
  obtain ⟨n, hn⟩ := (eventual_arm h).exists
  let j : C(S n, U) := ⟨fun z ↦ ⟨i (arm n z), (hn z).1⟩,
    (i.continuous.comp (continuous_arm n)).subtype_mk _⟩
  exact ⟨n, j, fun _ ↦ rfl, fun z ↦ hsub (show j z ∈ Subtype.val ⁻¹' O from (hn z).2)⟩

private theorem must_visit (hu : U ∈ 𝓝 hub) (a : C(Cone, W)) (ha : a root = hub)
    (F : C(I × U, Cone)) (h0 : ∀ (x : Cone) (y : U), y.val = a x → F (0, y) = x)
    (c : Cone) (h1 : ∀ᶠ y in 𝓝 (⟨hub, mem_of_mem_nhds hu⟩ : U), F (1, y) = c) :
    ∃ t, radius (F (t, ⟨hub, mem_of_mem_nhds hu⟩)) = 0 := by
  by_contra! hn
  let V := {y : U | ∀ t, radius (F (t, y)) ≠ 0}
  have ho : IsOpen V := by
    have he : V = (Prod.snd '' ((radius ∘ F) ⁻¹' {0}))ᶜ := by
      ext y
      simp [V]
    rw [he]
    exact (isClosedMap_snd_of_compactSpace _
      (isClosed_singleton.preimage (radius.continuous.comp F.continuous))).isOpen_compl
  obtain ⟨n, j, hj, hj'⟩ := late hu a ha (V ∩ {y | F (1, y) = c})
    (inter_mem (ho.mem_nhds hn) h1)
  let G (p : I × S n) := F (p.1, j p.2)
  have hg : Continuous G := F.continuous.comp
    (continuous_fst.prodMk (j.continuous.comp continuous_snd))
  have hg' (p : I × S n) : radius (G p) ≠ 0 := (hj' p.2).1 p.1
  have hh : (ContinuousMap.id (S n)).Nullhomotopic := by
    refine ⟨(dir c).val n, ⟨{
      toFun := fun p ↦ (dir (G p)).val n
      continuous_toFun := (continuous_coord n).comp (continuous_dir hg hg')
      map_zero_left := fun z ↦ ?_
      map_one_left := fun z ↦ ?_ }⟩⟩
    · change (dir (F (0, j z))).val n = z
      rw [h0 _ _ (hj z), dir_ray _ one_ne_zero, arm_self]
    · change (dir (F (1, j z))).val n = (dir c).val n
      rw [show F (1, j z) = c from (hj' z).2]
  have : ContractibleSpace (S n) := (contractible_iff_id_nullhomotopic _).mpr hh
  have htop : Subsingleton (SingularHomology ℤ (S n) (n + 2)) :=
    CWComplexes.contractible_singularHomology_subsingleton ℤ (by omega)
  have : Subsingleton ℤ :=
    (singularHomologyEuclSphereTopEquiv ℤ (n + 2) (by omega)).symm.toEquiv.subsingleton
  exact zero_ne_one (Subsingleton.elim (0 : ℤ) 1)

private theorem earlier (hu : U ∈ 𝓝 hub) (H : C(I × U, W)) (h0 : ∀ y : U, H (0, y) = y.val)
    (a : C(Cone, W)) (ha : a root = hub) (p q : C(W, Cone)) (hp : ∀ c, p (a c) = c)
    (hs : ∀ w, q w ≠ root → p w = root)
    (t : I) (ht : radius (q (H (t, ⟨hub, mem_of_mem_nhds hu⟩))) = 0) :
    ∃ s < t, radius (p (H (s, ⟨hub, mem_of_mem_nhds hu⟩))) = 0 := by
  let x : U := ⟨hub, mem_of_mem_nhds hu⟩
  let F : C(I × U, Cone) := ⟨fun u ↦ p (H (t * u.1, u.2)), p.continuous.comp
    (H.continuous.comp ((continuous_const.mul continuous_fst).prodMk continuous_snd))⟩
  have hf (c : Cone) (y : U) (he : y.val = a c) : F (0, y) = c := by
    change p (H (t * 0, y)) = c
    rw [mul_zero, h0, he, hp]
  have hq : q (H (t, x)) ≠ root := by
    intro he
    change radius (q (H (t, x))) = 0 at ht
    rw [he, radius_root] at ht
    exact one_ne_zero ht
  have hend : ∀ᶠ y in 𝓝 x, F (1, y) = root := by
    have hc : Continuous (fun y ↦ q (H (t, y))) :=
      q.continuous.comp (H.continuous.comp (continuous_const.prodMk continuous_id))
    filter_upwards [(isOpen_ne_fun hc continuous_const).mem_nhds hq] with y hy
    change p (H (t * 1, y)) = root
    rw [mul_one]
    exact hs _ hy
  obtain ⟨u, he⟩ := must_visit hu a ha F hf root hend
  change radius (p (H (t * u, x))) = 0 at he
  refine ⟨t * u, lt_of_le_of_ne ?_ ?_, he⟩
  · exact mul_le_of_le_one_right t.prop.1 u.prop.2
  · intro h
    rw [h, hs _ hq, radius_root] at he
    exact one_ne_zero he

/-- No neighbourhood of the meeting point contracts inside the wedge. -/
theorem not_semi : ¬ SemiContractible W := by
  intro hw
  obtain ⟨U, hu, z, ⟨F⟩⟩ := hw hub
  let H : C(I × U, W) := F.toContinuousMap
  have h0 (y : U) : H (0, y) = y.val := F.map_zero_left y
  let x : U := ⟨hub, mem_of_mem_nhds hu⟩
  let A := {t : I | radius (left (H (t, x))) = 0 ∨ radius (right (H (t, x))) = 0}
  have ha : IsClosed A := by
    have hc : Continuous (fun t ↦ H (t, x)) :=
      H.continuous.comp (continuous_id.prodMk continuous_const)
    exact (isClosed_eq (radius.continuous.comp (left.continuous.comp hc)) continuous_const).union
      (isClosed_eq (radius.continuous.comp (right.continuous.comp hc)) continuous_const)
  have hne : A.Nonempty := by
    have h (c : Cone) (y : U) (he : y.val = fstAxis c) : left (H (0, y)) = c := by
      rw [h0, he]
      rfl
    obtain ⟨t, ht⟩ := must_visit hu fstAxis rfl (left.comp H) h (left z)
      (Eventually.of_forall fun y ↦ congrArg left (F.map_one_left y))
    exact ⟨t, Or.inl ht⟩
  obtain ⟨t, ht, hmin⟩ := ha.isCompact.exists_isLeast hne
  rcases ht with ht | ht
  · obtain ⟨s, hs, he⟩ := earlier hu H h0 sndAxis rfl right left (fun _ ↦ rfl)
      (fun w h ↦ w.prop.resolve_left h) t ht
    exact hs.not_ge (hmin (show s ∈ A from Or.inr he))
  · obtain ⟨s, hs, he⟩ := earlier hu H h0 fstAxis rfl left right (fun _ ↦ rfl)
      (fun w h ↦ w.prop.resolve_right h) t ht
    exact hs.not_ge (hmin (show s ∈ A from Or.inl he))

/-- Finite dimension would make the identity itself nullhomotopic. -/
theorem not_finite : ¬ FiniteDimensionalSpace W := by
  intro h
  have : ContractibleSpace W :=
    (contractible_iff_id_nullhomotopic _).mpr (null (ContinuousMap.id W))
  exact not_semi (semi_of_weak weak_of_contractible)

end TopologyByExample.IndependentProjection.Twin
