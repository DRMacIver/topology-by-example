import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_6.I3_6_11
open Set Topology
namespace Engelking

universe u

/-! Strategy. `βN` is the Čech–Stone compactification of a countable discrete space. Item 3.6.11
gives the cardinality `2^(2^ℵ₀)` and the weight `2^ℵ₀` for `βD(ℵ₀)`, and `2^ℵ₀ = 𝔠`. The only
remaining step is to move from `ℕ` to `D(ℵ₀)`: the two spaces are homeomorphic (both are discrete
and countably infinite), and a homeomorphism `X ≃ₜ Y` induces a homeomorphism of the
Stone–Čech compactifications, by extending the units in both directions. -/

/-- The discrete space `D(ℵ₀)` is Tychonoff. -/
private theorem isTychonoff_discreteSpace_aleph0 :
    IsTychonoff (DiscreteSpace (Cardinal.aleph0.{0})) := by
  refine ⟨inferInstance, fun x F _ hx => ?_⟩
  classical
  refine ⟨fun y => if y = x then 0 else 1, continuous_of_discreteTopology, by simp, fun y hy => ?_⟩
  have hyx : y ≠ x := fun h => hx (h ▸ hy)
  simp [hyx]

/-- A homeomorphism `ℕ ≃ₜ D(ℵ₀)`, since both spaces are discrete of cardinality `ℵ₀`. -/
private noncomputable def natHomeoDiscreteAleph0 : ℕ ≃ₜ DiscreteSpace (Cardinal.aleph0.{0}) :=
  { toEquiv := Classical.choice (Cardinal.eq.1 (by rw [Cardinal.mk_nat, mk_discreteSpace]))
    continuous_toFun := continuous_of_discreteTopology
    continuous_invFun := continuous_of_discreteTopology }

/-- A homeomorphism of spaces induces a homeomorphism of their Stone–Čech compactifications. -/
private noncomputable def stoneCechHomeoOfHomeo {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (h : X ≃ₜ Y) : StoneCech X ≃ₜ StoneCech Y :=
  let F : StoneCech X → StoneCech Y :=
    stoneCechExtend (continuous_stoneCechUnit.comp h.continuous)
  let G : StoneCech Y → StoneCech X :=
    stoneCechExtend (continuous_stoneCechUnit.comp h.symm.continuous)
  have hFc : Continuous F := continuous_stoneCechExtend _
  have hGc : Continuous G := continuous_stoneCechExtend _
  have hFu : ∀ x, F (stoneCechUnit x) = stoneCechUnit (h x) :=
    fun x => stoneCechExtend_stoneCechUnit _ x
  have hGu : ∀ y, G (stoneCechUnit y) = stoneCechUnit (h.symm y) :=
    fun y => stoneCechExtend_stoneCechUnit _ y
  have hGF : G ∘ F = id :=
    stoneCech_hom_ext (hGc.comp hFc) continuous_id (by funext x; simp [hFu, hGu])
  have hFG : F ∘ G = id :=
    stoneCech_hom_ext (hFc.comp hGc) continuous_id (by funext y; simp [hFu, hGu])
  { toEquiv := ⟨F, G, fun p => congrFun hGF p, fun p => congrFun hFG p⟩
    continuous_toFun := hFc
    continuous_invFun := hGc }

/-- Engelking 3.6.12. The Čech–Stone compactification `βN` of the discrete space of natural numbers
has cardinality `2 ^ 𝔠`, where `𝔠` is the continuum. -/
theorem betaN_mk_eq_two_pow_continuum (hN : IsTychonoff ℕ) :
    Cardinal.mk (betaCompactification ℕ hN).Y = (2 : Cardinal) ^ Cardinal.continuum := by
  have hD := isTychonoff_discreteSpace_aleph0
  have h1 := mk_betaCompactification_discreteSpace.{0} Cardinal.aleph0.{0} le_rfl hD
  have key : Cardinal.mk (betaCompactification ℕ hN).Y =
      Cardinal.mk (betaCompactification (DiscreteSpace (Cardinal.aleph0.{0})) hD).Y :=
    Cardinal.mk_congr (stoneCechHomeoOfHomeo natHomeoDiscreteAleph0).toEquiv
  rw [key, h1, Cardinal.two_power_aleph0]

/-- Engelking 3.6.12. The Čech–Stone compactification `βN` of the discrete space of natural numbers
has weight `𝔠`, where `𝔠` is the continuum. -/
theorem betaN_weight_eq_continuum (hN : IsTychonoff ℕ) :
    weight (betaCompactification ℕ hN).Y = Cardinal.continuum := by
  have hD := isTychonoff_discreteSpace_aleph0
  have h1 := weight_betaCompactification_discreteSpace.{0} Cardinal.aleph0.{0} le_rfl hD
  have hH := stoneCechHomeoOfHomeo natHomeoDiscreteAleph0
  show weight (StoneCech ℕ) = Cardinal.continuum
  have hle : weight (StoneCech ℕ) ≤
      weight (StoneCech (DiscreteSpace (Cardinal.aleph0.{0}))) :=
    weight_le_weight_of_isCompactSpace_of_continuous_image
      (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩)
      ⟨hH.symm, hH.symm.continuous, hH.symm.surjective⟩
  have hge : weight (StoneCech (DiscreteSpace (Cardinal.aleph0.{0}))) ≤
      weight (StoneCech ℕ) :=
    weight_le_weight_of_isCompactSpace_of_continuous_image
      (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩)
      ⟨hH, hH.continuous, hH.surjective⟩
  have h1' : weight (StoneCech (DiscreteSpace (Cardinal.aleph0.{0}))) = 2 ^ Cardinal.aleph0.{0} := h1
  rw [le_antisymm hle hge, h1', Cardinal.two_power_aleph0]

end Engelking
