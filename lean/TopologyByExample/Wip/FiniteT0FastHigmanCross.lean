/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastCross
public import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionMain
public import TopologyByExample.Wip.FiniteT0FullHigmanAsphericalTop

/-!
# A union of two products inside the square of the Higman model

The six-point circle shared by the first two blocks is open in the opposite
order. Its generator has infinite order, as seen by composing the injections
of the two successive amalgamations. Inside the square take the pairs with
at least one coordinate on this circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Function Set

namespace TopologyByExample.FinitePoset.HigmanAspherical

open AsphericalUnion EdgePath GroupTheory GroupTheory.HigmanGroup CWComplexes

/-- The attaching circle of the first pair of blocks, in the full model. -/
def seam : circle6Code.Space ↪o hopCode.Space := circleXAEmb.trans (xaHop false)

theorem seam_open : IsOpen (range seam) := by
  have hc : IsOpen (range circleXAEmb) := by
    change IsOpen (range xaGlue.g)
    rw [← xaGlue.inter]
    exact (xaGlue.isOpen false).inter (xaGlue.isOpen true)
  refine Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
  rintro _ y hxy ⟨x, rfl⟩
  obtain ⟨z, rfl⟩ := upper_xaHop false _ _ hxy ⟨circleXAEmb x, rfl⟩
  have hx := (xaHop false).le_iff_le.mp (show xaHop false (circleXAEmb x) ≤ xaHop false z from hxy)
  obtain ⟨t, rfl⟩ := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hc hx (mem_range_self _)
  exact ⟨t, rfl⟩

private theorem seam_label :
    ∃ ψ : Multiplicative ℤ →* HigmanModel, Injective ψ ∧
      pullLabel seam hopLabel = mapLabel ψ circle6Label := by
  let i := Monoid.PushoutI.of (φ := higmanφ) false
  refine ⟨i.comp xaGlue.ψ,
    (Monoid.PushoutI.of_injective higmanφ_injective false).comp xaGlue.ψ_injective, ?_⟩
  change pullLabel circleXAEmb (pullLabel (xaHop false) hopLabel) = _
  rw [pullLabel_xaHop]
  change mapLabel i (pullLabel circleXAEmb xaLabel) = _
  rw [pullLabel_circleXA]
  rfl

theorem seam_injective : PiOneInjective (range seam) := by
  obtain ⟨ψ, hi, he⟩ := seam_label
  exact piOneInjective_range isCocycle_hopLabel seam isCocycle_circle6Label
    bijective_circle6 ψ hi he

theorem seam_map_injective (x : circle6Code.Space) :
    Injective (FundamentalGroup.map (embMap seam) x) := by
  obtain ⟨ψ, hi, he⟩ := seam_label
  have h : Injective (loopHom (holonomy (isCocycle_pullLabel seam isCocycle_hopLabel)) x) := by
    rw [holonomy_congr he _ (isCocycle_mapLabel ψ isCocycle_circle6Label),
      loopHom_holonomy_mapLabel ψ isCocycle_circle6Label]
    exact hi.comp (bijective_circle6 x).1
  rw [loopHom_holonomy_pullLabel seam isCocycle_hopLabel] at h
  exact fun _ _ e ↦ h (congrArg (loopHom (holonomy isCocycle_hopLabel) (seam x)) e)

theorem seam_connected : IsPathConnected (range seam) := by
  rw [isPathConnected_iff_pathConnectedSpace]
  let e := homeomorphOfOrderIso seam.orderIso
  exact e.surjective.pathConnectedSpace e.continuous

/-- The pairs with at least one coordinate on the attaching circle. -/
def cross : Set (hopCode.Space × hopCode.Space) :=
  range seam ×ˢ univ ∪ univ ×ˢ range seam

theorem cross_aspherical : AsphericalSpace cross :=
  aspherical_cross seam_open seam_open seam_connected seam_connected
    (asphericalSpace_range seam) (asphericalSpace_range seam) seam_injective seam_injective

assert_standard_axioms cross_aspherical

theorem cross_connected : PathConnectedSpace cross := by
  rw [← isPathConnected_iff_pathConnectedSpace]
  apply (seam_connected.prod isPathConnected_univ).union
    (isPathConnected_univ.prod seam_connected)
  rw [prod_inter_prod, inter_univ, univ_inter]
  exact seam_connected.nonempty.prod seam_connected.nonempty

/-- Hold the second coordinate on the circle. -/
def slice (p : circle6Code.Space) : C(hopCode.Space, cross) :=
  ⟨fun x ↦ ⟨(x, seam p), Or.inr ⟨mem_univ _, mem_range_self p⟩⟩,
    (continuous_id.prodMk continuous_const).subtype_mk _⟩

theorem slice_injective (p : circle6Code.Space) (x : hopCode.Space) :
    Injective (FundamentalGroup.map (slice p) x) := by
  let r : C(cross, hopCode.Space) := ⟨fun z ↦ z.val.1, continuous_subtypeVal.fst⟩
  have left : LeftInverse (FundamentalGroup.map r (slice p x))
      (FundamentalGroup.map (slice p) x) := by
    intro ⟨q⟩
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  exact left.injective

theorem pi1_of_higman {T : Type} [TopologicalSpace T] [Finite T] [T0Space T] [AsphericalSpace T]
    (i : C(hopCode.Space, T))
    (hi : ∀ x, Injective (FundamentalGroup.map i x)) :
    (⟨false, false, false, true⟩ : Pi1Cert.Pi1Values).Agrees T := by
  have ha : ¬ AbelianFundamentalGroupSpace T := by
    intro h
    apply Bool.false_ne_true
    apply hop_pi1Values.abelianFundamentalGroup.mp
    refine ⟨fun x g k ↦ hi x ?_⟩
    rw [map_mul, map_mul, h.out]
  have hf : ¬ FiniteFundamentalGroupSpace T := by
    intro h
    apply Bool.false_ne_true
    apply hop_pi1Values.finiteFundamentalGroup.mp
    refine ⟨fun x ↦ ?_⟩
    have := h.out (i x)
    exact Finite.of_injective _ (hi x)
  exact ⟨iff_of_false (fun _ ↦ ha ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩) Bool.false_ne_true,
    iff_of_false ha Bool.false_ne_true, iff_of_false hf Bool.false_ne_true,
    iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl⟩

theorem cross_pi1Values : (⟨false, false, false, true⟩ : Pi1Cert.Pi1Values).Agrees cross := by
  obtain ⟨p⟩ := (inferInstance : Nonempty circle6Code.Space)
  have := cross_aspherical
  exact pi1_of_higman (slice p) (slice_injective p)

assert_standard_axioms cross_pi1Values

end TopologyByExample.FinitePoset.HigmanAspherical
