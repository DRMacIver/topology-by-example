/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Normalize
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Removable
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A pair of radial fixed points on a straight axis

Use the complement of the other marks as the open region for
the cancellation. The entire isotopy preserves this region, even
if it moves the intervening segment out of the original chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

variable {X : Type} [MetricSpace X] {J : Isotopy X} {e : D 1 → X} {S : Set (D 1)}

/-- Axis and transverse plane coordinates. -/
abbrev Space := ℝ × ℝ × ℝ

/-- The source and sink cancellation required after normalization. -/
def RadialRemoval (X : Type) [MetricSpace X] : Prop :=
  ∀ {e : Space → X} {O : Set X} {J : Isotopy X}, IsOpenEmbedding e →
    IsOpen O → (∀ s ∈ Icc (0 : ℝ) 1, e (s, 0) ∈ O) → J ∈ Isotopy.supportedIn O →
    (∀ t, J.map t (e (0, 0)) = e (0, 0)) → (∀ t, J.map t (e (1, 0)) = e (1, 0)) →
    (∀ x ∈ O, J.map 1 x = x → x = e (0, 0) ∨ x = e (1, 0)) →
    (∀ᶠ z in 𝓝 (0 : Space), J.map 1 (e z) = e ((2 : ℝ) • z)) →
    (∀ᶠ z in 𝓝 ((1, 0) : Space), J.map 1 (e z) = e ((1, 0) + (1 / 2 : ℝ) • (z - (1, 0)))) →
    Removable (J.map 1) O (e (0, 0)) (e (1, 0))

/-- Put the third coordinate in a one-dimensional function space. -/
def pack : Space ≃L[ℝ] D 1 :=
  ((LinearEquiv.prodAssoc ℝ ℝ ℝ ℝ).symm.trans
    ((LinearEquiv.refl ℝ (ℝ × ℝ)).prodCongr
      (LinearEquiv.funUnique (Fin 1) ℝ ℝ).symm)).toContinuousLinearEquiv

theorem pack_axis (s : ℝ) : pack (s, 0) = ((s, 0), 0) := rfl

/-- Scalar germs are unchanged by the regrouping. -/
theorem packed {x : Space} {r : ℝ}
    (h : Germ (J.map 1) e (pack x) (r • LinearMap.id)) :
    ∀ᶠ z in 𝓝 x, J.map 1 ((e ∘ pack) z) = (e ∘ pack) (x + r • (z - x)) := by
  filter_upwards [(pack.continuous.tendsto x).eventually h] with z hz
  rw [comp_apply, comp_apply, map_add, map_smul, map_sub]
  exact hz

/-- A radial pair can be removed in the complement of all other marks. -/
theorem RadialRemoval.axis (hr : RadialRemoval X) (ha : FiniteAffine (J.map 1) e S)
    (h : Relative J e S) (hx : 0 ∈ S) (hy : ((1, 0), 0) ∈ S)
    (hf : ∀ s ∈ Icc (0 : ℝ) 1, ((s, 0), 0) ∉ S \ {0, ((1, 0), 0)})
    (hi : Germ (J.map 1) e 0 ((2 : ℝ) • LinearMap.id))
    (hj : Germ (J.map 1) e ((1, 0), 0) ((1 / 2 : ℝ) • LinearMap.id)) :
    Removable (J.map 1) (e '' (S \ {0, ((1, 0), 0)}))ᶜ (e 0) (e ((1, 0), 0)) := by
  let R := S \ {0, (((1, 0), 0) : D 1)}
  have ho : IsOpen (e '' R)ᶜ := (ha.finite.sdiff.image e).isClosed.isOpen_compl
  have hs : J ∈ Isotopy.supportedIn (e '' R)ᶜ := by
    intro t x hx'
    obtain ⟨z, hz, rfl⟩ := not_not.mp hx'
    exact h t z hz.1
  refine hr (e := e ∘ pack) (ha.chart.comp pack.toHomeomorph.isOpenEmbedding) ho
    (fun s hs' hm ↦ hf s hs' (ha.chart.injective.mem_set_image.mp hm)) hs
    (fun t ↦ h t _ hx) (fun t ↦ h t _ hy) ?_ ?_ (packed (x := (1, 0)) hj)
  · intro x hxo hfix
    obtain ⟨z, hz, rfl⟩ := (ha.fixed x).mp hfix
    have hm : z ∈ ({0, ((1, 0), 0)} : Set (D 1)) :=
      by_contra fun hn ↦ hxo (mem_image_of_mem e (show z ∈ R from ⟨hz, hn⟩))
    rcases hm with h₀ | h₁
    · exact Or.inl (congrArg e h₀)
    exact Or.inr (congrArg e h₁)
  simpa only [sub_zero, zero_add] using packed (x := 0) hi

end TopologyByExample.FixedPointIndex.Cancellation.Three
