/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Basic
public import Mathlib.Topology.UniformSpace.UniformEmbedding

/-!
# Isometries preserving a dense subspace

Restriction and extension identify isometries of the dense subspace with the
ambient isometries preserving it in both directions. We need this at the level
of abstract groups, with no topology on the isometry group assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Urysohn

variable {U : Type} [MetricSpace U] {D : Set U}

/-- Both directions of a global isometry preserve the subspace. -/
def Stable (D : Set U) (g : U ≃ᵢ U) : Prop :=
  ∀ x ∈ D, g x ∈ D ∧ g⁻¹ x ∈ D

/-- Restriction of an ambient isometry preserving the subspace. -/
def Stable.restrict {g : U ≃ᵢ U} (h : Stable D g) : D ≃ᵢ D where
  toFun x := ⟨g x, (h x x.property).1⟩
  invFun x := ⟨g⁻¹ x, (h x x.property).2⟩
  left_inv x := Subtype.ext (g.inv_apply_self x)
  right_inv x := Subtype.ext (g.apply_inv_self x)
  isometry_toFun := Isometry.of_dist_eq fun x y ↦ g.dist_eq x y

/-- An isometry of a dense subspace extends to the complete ambient space,
and extension is a group homomorphism inverse to restriction on the stabilizer. -/
theorem extension_hom [CompleteSpace U] (hd : Dense D) :
    ∃ e : (D ≃ᵢ D) →* (U ≃ᵢ U), (∀ g (x : D), e g x = (g x : D)) ∧
      ∀ g (hg : Stable D g), e hg.restrict = g := by
  let F := fun g : D ≃ᵢ D ↦ hd.extend (fun x ↦ (g x : U))
  have hi (g : D ≃ᵢ D) : Isometry (fun x ↦ (g x : U)) :=
    Isometry.of_dist_eq fun x y ↦ g.dist_eq x y
  have hF (g : D ≃ᵢ D) (x : D) : F g x = (g x : U) :=
    hd.extend_of_ind (hi g).uniformContinuous _
  have hc (g : D ≃ᵢ D) : Continuous (F g) :=
    (hd.uniformContinuous_extend (hi g).uniformContinuous).continuous
  have hId : F 1 = id :=
    hd.denseRange_subtypeVal.equalizer (hc _) continuous_id (funext (hF 1))
  have hmul (g k : D ≃ᵢ D) : F (g * k) = F g ∘ F k := by
    apply hd.denseRange_subtypeVal.equalizer (hc _) ((hc _).comp (hc _))
    funext x
    change F (g * k) (x : U) = F g (F k x)
    rw [hF, hF, hF, IsometryEquiv.mul_apply]
  have hIso (g : D ≃ᵢ D) : Isometry (F g) := by
    refine Isometry.of_dist_eq fun x y ↦ ?_
    refine hd.denseRange_subtypeVal.induction_on₂
      (p := fun x y ↦ dist (F g x) (F g y) = dist x y)
      (isClosed_eq (((hc g).comp continuous_fst).dist ((hc g).comp continuous_snd))
        (continuous_fst.dist continuous_snd)) ?_ x y
    intro a b
    rw [hF, hF]
    exact g.dist_eq _ _
  have hr (g : D ≃ᵢ D) (x : U) : F g (F g⁻¹ x) = x := by
    change (F g ∘ F g⁻¹) x = x
    rw [← hmul, mul_inv_cancel, hId]
    rfl
  let lift := fun g : D ≃ᵢ D ↦ IsometryEquiv.mk' (F g) (F g⁻¹) (hr g) (hIso g)
  let e : (D ≃ᵢ D) →* (U ≃ᵢ U) := {
    toFun := lift
    map_one' := IsometryEquiv.ext (congrFun hId)
    map_mul' := fun g k ↦ IsometryEquiv.ext (congrFun (hmul g k)) }
  refine ⟨e, hF, fun g hg ↦ ?_⟩
  apply DFunLike.ext'
  exact hd.denseRange_subtypeVal.equalizer (hc hg.restrict) g.continuous
    (funext (hF hg.restrict))

end TopologyByExample.Urysohn
