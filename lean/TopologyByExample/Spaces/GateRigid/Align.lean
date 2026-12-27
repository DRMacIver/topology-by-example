/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Rim
public import TopologyByExample.Spaces.GateRigid.Interpolate

/-!
# Joining nearby points of the thickened parameter space

In a basic neighbourhood, first adjust each additional coordinate
at fixed parameter. On uncontrolled coordinates use the same rim
point, and on the others use the values at the centre. The adjusted
points can then be joined by interpolating the parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateRigid

open Gate

/-- A parameter neighbourhood and restrictions on selected extra coordinates. -/
def block (V : Set Parameters) (J : Set Index) (D : Index → Set Cell) : Set B :=
  {b | projection b ∈ V ∧ ∀ j ∈ J, coordinate j b ∈ D j}

theorem block_of_mem {U : Set B} {b : B} (hu : U ∈ 𝓝 b) :
    ∃ (V : Set Parameters) (J : Set Index) (D : Index → Set Cell),
      V ∈ 𝓝 (projection b) ∧ J.Finite ∧ (∀ j, D j ∈ 𝓝 (coordinate j b)) ∧ block V J D ⊆ U := by
  rw [isEmbedding_val.isInducing.nhds_eq_comap, mem_comap] at hu
  obtain ⟨W, hw, h⟩ := hu
  obtain ⟨V, hv, T, ht, hs⟩ := mem_nhds_prod_iff.mp hw
  rw [nhds_pi, Filter.mem_pi] at ht
  obtain ⟨J, hJ, D, hd, hD⟩ := ht
  exact ⟨V, J, D, hv, hJ, hd, fun _ hx ↦ h (hs ⟨hx.1, hD hx.2⟩)⟩

variable {V : Set Parameters} {J : Set Index} {D : Index → Set Cell} {b b' : B}

private theorem align (c : Index → Cell) (hb : projection b ∈ V)
    (hj : ∀ j ∈ J, JoinedIn (D j ∩ fibre j (projection b)) (coordinate j b) (c j)) :
    ∃ d : B, JoinedIn (block V J D) b d ∧ projection d = projection b ∧
      ∀ j, (j ∈ J → coordinate j d = c j) ∧ (j ∉ J → coordinate j d = rim 1) := by
  classical
  let a : Index → Cell := fun j ↦ if j ∈ J then c j else rim 1
  let S : Index → Set Cell := fun j ↦ {m | m ∈ fibre j (projection b) ∧ (j ∈ J → m ∈ D j)}
  have hp (j : Index) : JoinedIn (S j) (coordinate j b) (a j) := by
    by_cases h : j ∈ J
    · rw [show a j = c j from ite_eq_left h]
      exact (hj j h).mono fun _ hm ↦ ⟨hm.2, fun _ ↦ hm.1⟩
    rw [show a j = rim 1 from ite_eq_right h]
    exact ((isPathConnected_fibre j (projection b)).joinedIn _ (b.property j) _
      (allowed_rim _ _ _)).mono fun _ hm ↦ ⟨hm, fun hj' ↦ (h hj').elim⟩
  let d : B := ⟨(projection b, a), fun j ↦ (hp j).target_mem.1⟩
  let p : I → B := fun t ↦ ⟨(projection b, fun j ↦ (hp j).somePath t),
    fun j ↦ ((hp j).somePath_mem t).1⟩
  have hc : Continuous p :=
    (continuous_const.prodMk (continuous_pi fun j ↦ (hp j).somePath.continuous)).subtype_mk _
  have h₀ : p 0 = b := Subtype.ext (Prod.ext rfl (funext fun j ↦ (hp j).somePath.source))
  have h₁ : p 1 = d := Subtype.ext (Prod.ext rfl (funext fun j ↦ (hp j).somePath.target))
  exact ⟨d, ⟨⟨⟨p, hc⟩, h₀, h₁⟩, fun t ↦ ⟨hb, fun j h ↦ ((hp j).somePath_mem t).2 h⟩⟩,
    rfl, fun _ ↦ ⟨fun h ↦ ite_eq_left h, fun h ↦ ite_eq_right h⟩⟩

private theorem joined_base (hb : b ∈ block V J D)
    (he : ∀ j, coordinate j b = coordinate j b')
    (hv : ∀ t, interpolate (projection b) (projection b') t ∈ V) :
    JoinedIn (block V J D) b b' := by
  let p : I → B := fun t ↦
    ⟨(interpolate (projection b) (projection b') t, b.val.2), fun j ↦
      allowed_interpolate (b.property j) (show Allowed j (projection b') (coordinate j b) by
        rw [he j]
        exact b'.property j) t⟩
  have hc : Continuous p := (((continuous_interpolate (projection b)).comp
    (continuous_const.prodMk continuous_id)).prodMk continuous_const).subtype_mk _
  have h₀ : p 0 = b := Subtype.ext (Prod.ext (interpolate_zero _ _) rfl)
  have h₁ : p 1 = b' := Subtype.ext (Prod.ext (interpolate_one _ _) (funext he))
  exact ⟨⟨⟨p, hc⟩, h₀, h₁⟩, fun t ↦ ⟨hv t, hb.2⟩⟩

/-- A path in a block is obtained by aligning the extra coordinates,
moving the parameter and undoing the alignment. -/
theorem joined_block (hb : b ∈ block V J D)
    (hv : ∀ t, interpolate (projection b) (projection b') t ∈ V)
    (hj : ∀ j ∈ J, JoinedIn (D j ∩ fibre j (projection b')) (coordinate j b') (coordinate j b)) :
    JoinedIn (block V J D) b b' := by
  obtain ⟨d, h, h₁, h₂⟩ := align (fun j ↦ coordinate j b) hb.1
    (fun j hj ↦ .refl ⟨hb.2 j hj, b.property j⟩)
  obtain ⟨d', h', h₁', h₂'⟩ := align (fun j ↦ coordinate j b)
    (show projection b' ∈ V by simpa using hv 1) hj
  refine h.trans ((joined_base h.target_mem ?_ ?_).trans h'.symm)
  · intro j
    by_cases hj' : j ∈ J
    · exact ((h₂ j).1 hj').trans ((h₂' j).1 hj').symm
    exact ((h₂ j).2 hj').trans ((h₂' j).2 hj').symm
  · rw [h₁, h₁']
    exact hv

end TopologyByExample.GateRigid
