/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsRange
public import TopologyByExample.Spaces.ThinBranchStability

/-!
# Open tests for a homomorphic image

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Factor

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PSpace G]

open Cardinals

/-- The value is constant on a neighbourhood of every argument. -/
def Local {X Y : Type} [TopologicalSpace X] (f : X → Y) : Prop :=
  ∀ x, {z | f z = f x} ∈ 𝓝 x

theorem test (h : RFactorizableGroup G) {U : Set G} (ho : IsOpen U) (h1 : (1 : G) ∈ U) :
    ∃ F : G → Set G, Local F ∧ ∀ x y, F x = F y → x⁻¹ * y ∈ U := by
  let := IsTopologicalGroup.rightUniformSpace G
  obtain ⟨f, hf, he, hout⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen (1 : G) U ho h1
  obtain ⟨H, _, _, p, g, _, _, _, hp, _, _, heq⟩ :=
    h (fun x ↦ (f x : ℝ)) (continuous_subtypeVal.comp hf)
  let F (x : G) := p ⁻¹' {p x}
  refine ⟨F, fun x ↦ ?_, fun x y hxy ↦ ?_⟩
  · refine mem_of_superset ((PSpace.isOpen_fiber hp (p x)).mem_nhds
      (show x ∈ F x from rfl)) fun z hz ↦ ?_
    exact congrArg (fun y ↦ p ⁻¹' {y}) (show p z = p x from hz)
  have he' : p y = p x := show y ∈ F x from hxy.symm ▸ (show y ∈ F y from rfl)
  have hp' : p (x⁻¹ * y) = p 1 := by rw [map_mul, map_inv, he', inv_mul_cancel, map_one]
  by_contra hn
  have : (f (x⁻¹ * y) : ℝ) = f 1 := by rw [heq, hp', ← heq]
  rw [he, hout (show x⁻¹ * y ∈ Uᶜ from hn)] at this
  exact one_ne_zero (show (1 : ℝ) = 0 from this)

variable {H : Type} [Group H] [TopologicalSpace H] {φ : G →* H}

theorem tests (h : RFactorizableGroup G) (hp : Continuous φ) (hl : Light H ℵ₁) :
    ∃ F : OmegaOne → G → Set G, (∀ i, Local (F i)) ∧
      ∀ x y, (∀ i, F i x = F i y) → φ x = φ y := by
  obtain ⟨Y, _, ψ, ht, hψ, hb, hw⟩ := hl
  obtain ⟨B, hB, hs⟩ := exists_basis_mk_le_weight Y
  have hle : #B ≤ #OmegaOne := by
    change #B ≤ #(Ordinal.omega 1).ToType
    rw [mk_toType, Ordinal.card_omega]
    exact hs.trans hw
  obtain ⟨u⟩ := (Cardinal.le_def _ _).mp hle
  have step (i : OmegaOne) : ∃ F : G → Set G, Local F ∧
      ∀ b : B, u b = i → ψ 1 ∈ b.val → ∀ x y, F x = F y → ψ (φ (x⁻¹ * y)) ∈ b.val := by
    by_cases hi : ∃ b : B, u b = i ∧ ψ 1 ∈ b.val
    · obtain ⟨b, rfl, hm⟩ := hi
      obtain ⟨F, hf, hg⟩ := test h ((hB.isOpen b.property).preimage (hψ.comp hp))
        (show ψ (φ 1) ∈ b.val by rwa [map_one])
      exact ⟨F, hf, fun c he _ ↦ u.injective he ▸ hg⟩
    exact ⟨fun _ ↦ ∅, fun x ↦ by simp, fun b e hb ↦ (hi ⟨b, e, hb⟩).elim⟩
  choose F hF htest using step
  refine ⟨F, hF, fun x y he ↦ ?_⟩
  have one : ψ (φ (x⁻¹ * y)) = ψ 1 := by
    by_contra hn
    obtain ⟨b, h, hm, hs⟩ := hB.exists_subset_of_mem_open
      (show ψ 1 ∈ ({ψ (φ (x⁻¹ * y))} : Set Y)ᶜ from Ne.symm hn)
      isClosed_singleton.isOpen_compl
    exact hs (htest _ ⟨b, h⟩ rfl hm x y (he _)) rfl
  have ha := hb.1 one
  rwa [map_mul, map_inv, inv_mul_eq_one] at ha

end Factor

end TopologyByExample.TaggedRows
