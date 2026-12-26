/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SemiBoolean
public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Algebra.Group.Quotient
import Mathlib.Topology.Algebra.Group.Neighborhood

/-!
# Minimal semidirect products and their products

Let a discrete group `H` act on a set `X`. If every Hausdorff group topology on `H` with open
stabilizers is discrete, then the locally compact group `Semi X H` is minimal. The product of such
groups `Semi (X i) (H i)` is not minimal if the product of the groups `H i` has a Hausdorff group
topology that is strictly coarser than the product topology and for which the stabilizers of all
points are open.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.SemiBoolean

section Minimal

variable {X H : Type} [Group H] [MulAction H X]

theorem continuous_symm [TopologicalSpace H] [DiscreteTopology H]
    (hd : ∀ t : TopologicalSpace H, @IsTopologicalGroup H t _ → @T2Space H t →
      (∀ x : X, {h : H | h • x = x} ∈ @nhds H t 1) → @DiscreteTopology H t)
    {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    (φ : Semi X H ≃* G) (hφ : Continuous φ) : Continuous φ.symm := by
  classical
  have hS : IsTopologicalGroup (Semi X H) := isTopologicalGroup fun x ↦ by
    rw [nhds_discrete]
    exact one_smul H x
  let p : G →* H := proj.comp φ.symm.toMonoidHom
  let i : (X → ZMod 2) → G := fun a ↦ φ ⟨a, 1⟩
  have hi : IsClosedEmbedding i := by
    refine (hφ.comp (homeo.symm.continuous.comp (Continuous.prodMk_left 1))).isClosedEmbedding ?_
    intro a b hab
    exact congrArg Semi.a (φ.injective hab)
  have hi0 : i 0 = 1 := map_one φ
  have hker (g : G) (hg : p g = 1) : ∃ a, i a = g := by
    refine ⟨(φ.symm g).a, ?_⟩
    have h1 : (⟨(φ.symm g).a, 1⟩ : Semi X H) = φ.symm g := Semi.ext rfl hg.symm
    change φ _ = g
    rw [h1, MulEquiv.apply_symm_apply]
  have hpi (a : X → ZMod 2) : p (i a) = 1 := by
    change (φ.symm (φ _)).h = 1
    rw [MulEquiv.symm_apply_apply]
  have hcl : IsClosed (p.ker : Set G) := by
    convert hi.isClosed_range
    ext g
    refine ⟨fun h ↦ hker g h, ?_⟩
    rintro ⟨a, rfl⟩
    exact hpi a
  have hps : Surjective p := fun h ↦ ⟨φ ⟨0, h⟩, by
    change (φ.symm (φ _)).h = h
    rw [MulEquiv.symm_apply_apply]⟩
  let e : G ⧸ p.ker ≃* H := QuotientGroup.quotientKerEquivOfSurjective p hps
  have he (g : G) : e.symm (p g) = (g : G ⧸ p.ker) := by
    rw [MulEquiv.symm_apply_eq]
    rfl
  have hstab (x : X) : {g : G | p g • x = x} ∈ 𝓝 (1 : G) := by
    have hV : IsOpen {a : X → ZMod 2 | a x = 0} :=
      (isOpen_discrete ({0} : Set (ZMod 2))).preimage
        (continuous_apply x : Continuous fun a : X → ZMod 2 ↦ a x)
    obtain ⟨O, hO, hOV⟩ := hi.isInducing.isOpen_iff.1 hV
    let d : Semi X H := ⟨Pi.single x 1, 1⟩
    have h1 : Continuous fun g : G ↦ g * φ d * g⁻¹ * (φ d)⁻¹ := by fun_prop
    have h2 : (1 : G) ∈ O := by
      have h3 : (0 : X → ZMod 2) ∈ i ⁻¹' O := hOV ▸ (rfl : (0 : X → ZMod 2) x = 0)
      rwa [mem_preimage, hi0] at h3
    have h3 : (fun g : G ↦ g * φ d * g⁻¹ * (φ d)⁻¹) ⁻¹' O ∈ 𝓝 1 :=
      h1.continuousAt.preimage_mem_nhds (hO.mem_nhds (by simpa using h2))
    filter_upwards [h3] with g hg
    obtain ⟨q, rfl⟩ := φ.surjective g
    rw [mem_preimage, ← map_inv, ← map_inv, ← map_mul, ← map_mul, ← map_mul, commutator_eq] at hg
    have h4 : (Pi.single x 1 : X → ZMod 2) (q.h⁻¹ • x) - (Pi.single x 1 : X → ZMod 2) x = 0 := by
      have h5 : (fun y ↦ (Pi.single x 1 : X → ZMod 2) (q.h⁻¹ • y) - (Pi.single x 1 : X → ZMod 2) y)
          ∈ i ⁻¹' O := hg
      rw [hOV] at h5
      exact h5
    have h6 : q.h⁻¹ • x = x := by
      by_contra h7
      rw [Pi.single_eq_of_ne h7, Pi.single_eq_same] at h4
      exact absurd h4 (by decide)
    have h8 : p (φ q) = q.h := by
      change (φ.symm (φ _)).h = _
      rw [MulEquiv.symm_apply_apply]
    change p (φ q) • x = x
    rw [h8]
    exact (inv_smul_eq_iff.1 h6).symm
  have hkn : (p.ker : Set G) ∈ 𝓝 (1 : G) := by
    let tH : TopologicalSpace H := TopologicalSpace.induced e.symm inferInstance
    have h1 : @IsTopologicalGroup H tH _ := isTopologicalGroup_induced e.symm
    have h2 : @T2Space H tH := by
      have : IsClosed (p.ker : Set G) := hcl
      exact @T2Space.of_injective_continuous H _ tH _ _ _ e.symm.injective continuous_induced_dom
    have h3 : @nhds H tH 1 = comap e.symm (𝓝 1) := by
      rw [nhds_induced, map_one]
    have h4 := hd tH h1 h2 fun x ↦ by
      rw [h3]
      have h5 := QuotientGroup.isOpenMap_coe (N := p.ker) |>.image_mem_nhds (hstab x)
      refine ⟨_, h5, ?_⟩
      rintro h ⟨g, hg, hgh⟩
      have h6 : p g = h := e.symm.injective ((he g).trans hgh)
      exact h6 ▸ hg
    have h5 : ({1} : Set H) ∈ @nhds H tH 1 := by
      rw [@nhds_discrete H tH h4]
      exact mem_singleton _
    rw [h3] at h5
    obtain ⟨W, hW, hW'⟩ := h5
    have h6 : (QuotientGroup.mk : G → G ⧸ p.ker) ⁻¹' W ∈ 𝓝 (1 : G) :=
      QuotientGroup.continuous_mk.continuousAt.preimage_mem_nhds hW
    refine mem_of_superset h6 fun g hg ↦ ?_
    exact hW' (show e.symm (p g) ∈ W from (he g).symm ▸ hg)
  refine continuous_of_continuousAt_one φ.symm ?_
  intro W hW
  rw [map_one] at hW
  have h1 : (fun a : X → ZMod 2 ↦ (⟨a, 1⟩ : Semi X H)) ⁻¹' W ∈ 𝓝 0 :=
    (homeo.symm.continuous.comp (Continuous.prodMk_left (1 : H))).continuousAt.preimage_mem_nhds hW
  rw [hi.isInducing.nhds_eq_comap, hi0] at h1
  obtain ⟨O, hO, hO'⟩ := h1
  change φ.symm ⁻¹' W ∈ 𝓝 1
  filter_upwards [hO, hkn] with g hg hg'
  obtain ⟨a, rfl⟩ := hker g hg'
  have h2 : (⟨a, 1⟩ : Semi X H) ∈ W := hO' hg
  change φ.symm (φ _) ∈ W
  rwa [MulEquiv.symm_apply_apply]

theorem isMinimalGroup [TopologicalSpace H] [DiscreteTopology H]
    (hd : ∀ t : TopologicalSpace H, @IsTopologicalGroup H t _ → @T2Space H t →
      (∀ x : X, {h : H | h • x = x} ∈ @nhds H t 1) → @DiscreteTopology H t) :
    IsMinimalGroup (Semi X H) := by
  refine ⟨isTopologicalGroup fun x ↦ ?_, inferInstance, fun t' hle h1 h2 ↦ le_antisymm ?_ hle⟩
  · rw [nhds_discrete]
    exact one_smul H x
  · exact continuous_id_iff_le.1 (@continuous_symm X H _ _ _ _ hd (Semi X H) _ t' h1 h2
      (MulEquiv.refl _) (continuous_id_iff_le.2 hle))

end Minimal

section Product

variable {I : Type} {X H : I → Type}

/-- The disjoint union of the sets on which the factors act. -/
def Tot (X : I → Type) : Type := Σ i, X i

variable [∀ i, Group (H i)] [∀ i, MulAction (H i) (X i)]

instance : MulAction (∀ i, H i) (Tot X) where
  smul h y := ⟨y.1, h y.1 • y.2⟩
  one_smul y := congrArg (Sigma.mk y.1) (one_smul (H y.1) y.2)
  mul_smul g h y := congrArg (Sigma.mk y.1) (mul_smul (g y.1) (h y.1) y.2)

/-- The product of the semidirect products acts on the disjoint union. -/
def total : (∀ i, Semi (X i) (H i)) →* Semi (Tot X) (∀ i, H i) where
  toFun p := ⟨fun y ↦ (p y.1).a y.2, fun i ↦ (p i).h⟩
  map_one' := rfl
  map_mul' _ _ := rfl

theorem total_injective : Injective (total : (∀ i, Semi (X i) (H i)) → Semi (Tot X) _) :=
  fun _ _ h ↦ funext fun i ↦ Semi.ext
    (funext fun x ↦ congrFun (congrArg Semi.a h) (⟨i, x⟩ : Tot X)) (congrFun (congrArg Semi.h h) i)

theorem not_isMinimalGroup [∀ i, TopologicalSpace (H i)] (t : TopologicalSpace (∀ i, H i))
    (ht : @IsTopologicalGroup _ t _) (ht2 : @T2Space _ t) (hle : Pi.topologicalSpace ≤ t)
    (hs : ∀ i, ∀ x : X i, {h : ∀ i, H i | h i • x = x} ∈ @nhds _ t 1)
    {i₀ : I} (hU : IsOpen ({1} : Set (H i₀))) (hi₀ : {h : ∀ i, H i | h i₀ = 1} ∉ @nhds _ t 1) :
    ¬ IsMinimalGroup (∀ i, Semi (X i) (H i)) := by
  rintro ⟨-, -, hmin⟩
  let T : TopologicalSpace (Semi (Tot X) (∀ i, H i)) := @instTopologicalSpaceSemi _ _ t
  have h1 : @IsTopologicalGroup _ T _ := @isTopologicalGroup _ _ t _ ht _ fun y ↦ by
    refine mem_of_superset (hs y.1 y.2) fun h hh ↦ ?_
    exact congrArg (Sigma.mk y.1) hh
  have h2 : @T2Space _ T := @instT2SpaceSemi _ _ t ht2
  have h3 : @IsTopologicalGroup _ (TopologicalSpace.induced total T) _ :=
    isTopologicalGroup_induced total
  have h4 : @T2Space _ (TopologicalSpace.induced total T) :=
    @T2Space.of_injective_continuous _ _ (TopologicalSpace.induced total T)
      T h2 _ total_injective continuous_induced_dom
  have h5 : Pi.topologicalSpace ≤ TopologicalSpace.induced total T := by
    refine continuous_iff_le_induced.1 (@continuous_mk _ _ t _ _ _ (fun y ↦ ?_) ?_)
    · exact (continuous_apply y.2).comp (continuous_a.comp (continuous_apply y.1))
    · refine continuous_le_rng hle ?_
      exact continuous_pi fun i ↦ continuous_h.comp (continuous_apply i)
  have h6 := hmin _ h5 h3 h4
  have h7 : {p : ∀ i, Semi (X i) (H i) | (p i₀).h = 1} ∈ 𝓝 1 :=
    (hU.preimage (continuous_h.comp (continuous_apply i₀))).mem_nhds rfl
  rw [← h6, nhds_induced, map_one] at h7
  obtain ⟨W, hW, hW'⟩ := h7
  have h8 : Continuous[t, T] fun h : ∀ i, H i ↦ (⟨0, h⟩ : Semi (Tot X) _) :=
    @continuous_mk _ _ t _ t _ (fun y ↦ continuous_const) continuous_id
  refine hi₀ (mem_of_superset (h8.continuousAt.preimage_mem_nhds hW) fun h hh ↦ ?_)
  exact hW' (show total (fun i ↦ ⟨0, h i⟩) ∈ W from hh)

end Product

end TopologyByExample.OpenProblems.Resolved.SemiBoolean
