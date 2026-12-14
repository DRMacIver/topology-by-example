/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.TotallySeparatedInversion

/-!
# Homeomorphism groups of anticompact spaces

Two general facts about homeomorphism groups.

* `TopologyByExample.HomeoGroups.exists_homeomorph_swap`: if `U` and `W` are disjoint clopen
  sets and `f`, `g` are mutually inverse continuous maps between them, then the map equal to `f`
  on `U`, to `g` on `W` and to the identity elsewhere is a homeomorphism of the whole space.
* `TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_anticompact_accPt_orbit`: in a
  `T₁`, totally separated space in which every compact set is finite, if some point is an
  accumulation point of its own orbit under the homeomorphism group, then the homeomorphism
  group is not a topological group in the compact-open topology. Compact test sets are finite,
  and transporting by homeomorphisms shows that every neighbourhood of every orbit point meets
  the orbit in infinitely many points, so the orbit escapes every compact test set.

Short standard arguments; not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- The map equal to `f` on `U`, to `g` on `W`, and to the identity elsewhere. -/
noncomputable def swapPiecewise (U W : Set X) (f g : X → X) : X → X := by
  classical
  exact fun z ↦ if z ∈ U then f z else if z ∈ W then g z else z

/-- Mutually inverse continuous maps between two disjoint clopen sets extend, by the identity
elsewhere, to a homeomorphism of the whole space that agrees with `f` on `U`. -/
theorem exists_homeomorph_swap {U W : Set X} (hU : IsClopen U) (hW : IsClopen W)
    (hUW : Disjoint U W) {f g : X → X} (hf : ContinuousOn f U) (hg : ContinuousOn g W)
    (hfU : MapsTo f U W) (hgW : MapsTo g W U) (hgf : ∀ z ∈ U, g (f z) = z)
    (hfg : ∀ z ∈ W, f (g z) = z) : ∃ σ : X ≃ₜ X, ∀ z ∈ U, σ z = f z := by
  classical
  let s : X → X := swapPiecewise U W f g
  have hsU : ∀ z ∈ U, s z = f z := fun z hz ↦ by simp [s, swapPiecewise, hz]
  have hsW : ∀ z ∈ W, s z = g z := fun z hz ↦ by
    simp [s, swapPiecewise, hz, disjoint_right.mp hUW hz]
  have hsO : ∀ z, z ∉ U → z ∉ W → s z = z := fun z hzU hzW ↦ by
    simp [s, swapPiecewise, hzU, hzW]
  have hinv : ∀ z, s (s z) = z := by
    intro z
    by_cases hzU : z ∈ U
    · rw [hsU z hzU, hsW _ (hfU hzU), hgf z hzU]
    · by_cases hzW : z ∈ W
      · rw [hsW z hzW, hsU _ (hgW hzW), hfg z hzW]
      · rw [hsO z hzU hzW, hsO z hzU hzW]
  have hcont : Continuous s := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    by_cases hzU : z ∈ U
    · have hn : U ∈ 𝓝 z := hU.isOpen.mem_nhds hzU
      exact ((hf.continuousAt hn).congr
        (mem_of_superset hn fun w hw ↦ (hsU w hw).symm))
    · by_cases hzW : z ∈ W
      · have hn : W ∈ 𝓝 z := hW.isOpen.mem_nhds hzW
        exact ((hg.continuousAt hn).congr
          (mem_of_superset hn fun w hw ↦ (hsW w hw).symm))
      · have hn : (U ∪ W)ᶜ ∈ 𝓝 z :=
          (hU.isClosed.union hW.isClosed).isOpen_compl.mem_nhds (by simp [hzU, hzW])
        refine (continuous_id.continuousAt).congr (mem_of_superset hn fun w hw ↦ ?_)
        simp only [compl_union, mem_inter_iff, mem_compl_iff] at hw
        exact (hsO w hw.1 hw.2).symm
  let σ : X ≃ₜ X :=
    { toFun := s
      invFun := s
      left_inv := hinv
      right_inv := hinv
      continuous_toFun := hcont
      continuous_invFun := hcont }
  exact ⟨σ, hsU⟩

/-- In a `T₁`, totally separated, anticompact space, a point that is an accumulation point of
its own orbit under the homeomorphism group prevents the homeomorphism group from being a
topological group in the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_anticompact_accPt_orbit [T1Space X]
    [TotallySeparatedSpace X] [AnticompactSpace X] (x : X)
    (hacc : ∀ V : Set X, IsOpen V → x ∈ V → ∃ y ∈ V, y ≠ x ∧ ∃ e : X ≃ₜ X, e x = y) :
    ¬ CompactOpenHomeoGroup X := by
  apply not_compactOpenHomeoGroup_of_totallySeparated_escaping_orbit x
  rintro z ⟨e₀, rfl⟩ K V hK hV hz
  have hfin : (K \ {e₀ x}).Finite := (AnticompactSpace.finite_of_isCompact K hK).sdiff
  have hO : IsOpen (e₀ ⁻¹' (V ∩ (K \ {e₀ x})ᶜ)) :=
    (hV.inter hfin.isClosed.isOpen_compl).preimage e₀.continuous
  obtain ⟨y, hy, hyx, e, rfl⟩ := hacc _ hO ⟨hz, fun h ↦ h.2 rfl⟩
  refine ⟨e₀ (e x), hy.1, fun hK' ↦ hy.2 ⟨hK', fun h ↦ hyx (e₀.injective h)⟩,
    e.trans e₀, rfl⟩

end TopologyByExample.HomeoGroups
