/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.TowerLift
public import TopologyByExample.Forcing.Internal.Reals.Tr
import TopologyByExample.Forcing.Internal.Reals.MapTest
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PPoint.CH
import TopologyByExample.Forcing.UltrafilterTower.PPointTower
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An ultrafilter tower gives a nontrivial automorphism in the model

If a function induced the lift along the tower, preimages under it and any given
involution would agree eventually on the support of that involution. Testing on
initial segments shows the function is finite-to-one. Testing on arbitrary sets
of the model then gives agreement with each involution on its support, contrary
to the choice of the involutions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Tr

open Filter TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
variable {A T F g X : ZFSet.{u}}

private theorem preimages
    (hf : ZFSet.IsFunc (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega) F)
    (hgf : ZFSet.IsFunc ZFSet.omega ZFSet.omega g)
    (hmap : GivenByMap ZFSet.omega (powersetIn M ZFSet.omega) F g)
    (hX : X ∈ powersetIn M ZFSet.omega) :
    ∀ᶠ i in atOmega, apply g i ∈ X ↔ i ∈ apply F X := by
  have hm := hmap X hX _ (apply_mem_codomain hf hX) ((pair_mem_iff_apply_eq hf hX).mpr rfl)
  filter_upwards [eventually_mem_omega, eventually_atOmega.mpr hm] with i hi h
  refine Iff.trans ⟨fun h ↦ ⟨_, h, (pair_mem_iff_apply_eq hgf hi).mpr rfl⟩, ?_⟩ h.symm
  rintro ⟨j, hj, hij⟩
  rwa [(pair_mem_iff_apply_eq hgf hi).mp hij]

private theorem Coherent.tendsto_map (h : Coherent M A T)
    (hf : ZFSet.IsFunc (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega) F)
    (hF : ∀ X ∈ powersetIn M ZFSet.omega, Follows (aleph1In M) T X (apply F X))
    (hgf : ZFSet.IsFunc ZFSet.omega ZFSet.omega g)
    (hmap : GivenByMap ZFSet.omega (powersetIn M ZFSet.omega) F g) :
    Tendsto (apply g) atOmega atOmega := by
  refine tendsto_atOmega hgf fun k hk ↦ ?_
  have hb := ZFSet.omega_succ hk
  have hK : insert k k ∈ powersetIn M ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨trans omega_mem hb, isOrdinal_omega.isTransitive _ hb⟩
  obtain ⟨ξ, hξ, ht⟩ := hF _ hK
  filter_upwards [eventually_mem_omega, preimages hf hgf hmap hK, ht ξ hξ (fun _ h ↦ h),
    (h.tendsto hξ).eventually (eventually_above hb)] with i hi h1 h2 h3
  have hn : apply g i ∉ insert k k := fun h ↦ ZFSet.mem_asymm h3 ((h1.trans h2).mp h)
  exact (((isOrdinal_omega.mem (apply_mem_codomain hgf hi)).mem_or_subset
    (isOrdinal_omega.mem hb)).resolve_left hn) (ZFSet.mem_insert _ _)

/-- The lift along the coherent tower is not given by a map in the model. -/
theorem Coherent.not_givenByMap (h : Coherent M A T) (hAM : A ∈ M)
    (hA : IsDecreasingRows ZFSet.omega (aleph1In M) A) (hd : Decides M A)
    (hf : ZFSet.IsFunc (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega) F)
    (hF : ∀ X ∈ powersetIn M ZFSet.omega, Follows (aleph1In M) T X (apply F X))
    (hg : g ∈ M) (hgf : ZFSet.IsFunc ZFSet.omega ZFSet.omega g) :
    ¬ GivenByMap ZFSet.omega (powersetIn M ZFSet.omega) F g := by
  intro hmap
  have ht := h.tendsto_map hf hF hgf hmap
  refine h.no_map hAM hA hd hg fun η hη ↦ ?_
  have hηM := trans aleph1In_mem hη
  refine eventually_eq_of_preimages (P := fun i ↦ ZFSet.pair η i ∉ A)
    (by zfdef) (mem_omegaFunsIn.mpr ⟨hg, hgf⟩) (h.stage hη) ht (h.tendsto hη) fun X hX ↦ ?_
  obtain ⟨ζ, hζ, hstage⟩ := hF X hX
  obtain ⟨ξ, hξ, hηξ, hζξ⟩ : ∃ ξ ∈ aleph1In M, η ⊆ ξ ∧ ζ ⊆ ξ := by
    rcases (isOrdinal_aleph1In.mem hη).mem_or_subset (isOrdinal_aleph1In.mem hζ) with h | h
    · exact ⟨ζ, hζ, (isOrdinal_aleph1In.mem hζ).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨η, hη, fun _ h ↦ h, h⟩
  filter_upwards [preimages hf hgf hmap hX, hstage ξ hξ hζξ, h.agrees_of_subset hη hξ hηξ]
    with i h1 h2 h3 hn
  rw [← h3 hn]
  exact h1.trans h2

/-- An ultrafilter with a decreasing base of length ω₁ gives a nontrivial automorphism
inside the same transitive model. -/
theorem not_of_ultrafilterTowerIn (ht : UltrafilterTowerIn M) : ¬ Tr M := by
  obtain ⟨A, hAM, hA, hd⟩ := ht
  obtain ⟨T, h⟩ := exists_coherent hAM hA
  obtain ⟨F, hFM, hf, hF⟩ := h.exists_lift hd
  exact not_iff.mpr ⟨F, hFM, hf, h.liftsOrderAut hf hF,
    fun _ hg hgf ↦ h.not_givenByMap hAM hA hd hf hF hg hgf⟩

/-- CH gives a nontrivial automorphism in the model. -/
theorem not_of_chIn (hc : CHIn M) : ¬ Tr M := by
  obtain ⟨U, hu⟩ := exists_pPoint_of_ch hc
  exact not_of_ultrafilterTowerIn (hu.ultrafilterTowerIn hc (fun _ h ↦ h) rfl hu.generates)

assert_standard_axioms not_of_ultrafilterTowerIn
assert_standard_axioms not_of_chIn

end TopologyByExample.Forcing.Internal.Tr
