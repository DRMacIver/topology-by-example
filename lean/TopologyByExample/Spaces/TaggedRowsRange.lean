/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NarrowPFactor
public import TopologyByExample.Spaces.RankedPHeights
public import TopologyByExample.Theorems.PSpaces

/-!
# Countable ranges in real-factorizable P-groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP
open scoped symmDiff

namespace Factor

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PSpace G]

theorem real (h : RFactorizableGroup G) {f : G → ℝ} (hf : Continuous f) :
    (range f).Countable := by
  obtain ⟨H, _, _, p, g, _, _, _, hp, _, _, he⟩ := h f hf
  obtain ⟨S, hs, hc⟩ := NarrowP.narrow_of_factor h _ (PSpace.isOpen_fiber hp (p 1))
    (show 1 ∈ p ⁻¹' {p 1} from rfl)
  apply (hs.image f).mono
  rintro _ ⟨x, rfl⟩
  obtain ⟨c, hcs, h'⟩ := hc x
  change p (c⁻¹ * x) = p 1 at h'
  rw [map_mul, map_inv, map_one, inv_mul_eq_one] at h'
  exact ⟨c, hcs, by rw [he c, he x, h']⟩

theorem countable {Y : Type} (h : RFactorizableGroup G) {f : G → Y}
    (hf : ∀ x, {z | f z = f x} ∈ 𝓝 x) : (range f).Countable := by
  by_contra hn
  have hc : #OmegaOne ≤ #(range f) := by
    rw [show #OmegaOne = ℵ₁ by
      change #(Ordinal.omega 1).ToType = _
      rw [mk_toType, Ordinal.card_omega], aleph_one_le_iff, ← not_le,
      le_aleph0_iff_set_countable]
    exact hn
  obtain ⟨u⟩ := (Cardinal.le_def _ _).mp hc
  obtain ⟨v⟩ := (Cardinal.le_def OmegaOne ℝ).mp (omegaOne_le.trans_eq mk_real.symm)
  let k : OmegaOne → Y := Subtype.val ∘ u
  have hi : Function.Injective k := Subtype.val_injective.comp u.injective
  let j := Function.invFun k
  have hj : Function.LeftInverse j k := Function.leftInverse_invFun hi
  let g (x : G) := v (j (f x))
  have hg : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro x
    apply ContinuousAt.congr (continuousAt_const (y := g x))
    exact Filter.Eventually.mono (hf x) fun z hz ↦ congrArg (fun y ↦ v (j y)) hz.symm
  apply not_countable_univ (α := OmegaOne)
  apply ((real h hg).preimage v.injective).mono
  intro i _
  obtain ⟨x, hx⟩ := (u i).property
  exact ⟨x, show v (j (f x)) = v i by rw [hx]; exact congrArg _ (hj _)⟩

end Factor

end TopologyByExample.TaggedRows
