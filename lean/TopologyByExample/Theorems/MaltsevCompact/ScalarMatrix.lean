/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Averaging
public import TopologyByExample.Theorems.MaltsevCompact.Central

/-!
# Reducing the central action obstruction to matrix groups

Small cosets stay in the nonvanishing locus of the averaged map. The
normalization on those cosets supplies a sphere-valued map on a matrix
group, with exact equivariance and the same zero-winding condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open Quaternion NormedSpace CompactGroup

variable {G : Type} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
  [T2Space G] [CompactSpace G] {m : ℕ} {u : Circle}

private theorem descends_quotient {c : G} {s : Q}
    {F : NonemptyCompacts G → ℍ} (hf : Continuous F) (hn : ∀ g, F {g} ≠ 0)
    (he : ∀ K, F (translate c K) = s * F K) :
    ∃ N : Subgroup G, UnitaryKernel N ∧ ∃ f : G ⧸ N → Q, Continuous f ∧
      ∀ g, f (QuotientGroup.mk (c * g)) = s * f (QuotientGroup.mk g) := by
  let U : Set (G × NonemptyCompacts G) := {p | F (translate p.1 p.2) ≠ 0}
  have ho : IsOpen U := isOpen_ne.preimage (hf.comp continuous_translate)
  have hsub : (univ : Set G) ×ˢ {({1} : NonemptyCompacts G)} ⊆ U := by
    rintro ⟨g, A⟩ ⟨-, hA⟩
    obtain rfl : A = {1} := hA
    change F (translate g {1}) ≠ 0
    rw [translate_one]
    exact hn g
  obtain ⟨_, V, -, hv, hU, hV, hs⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton ho hsub
  obtain ⟨W, hw, hW⟩ := singleton_neighbourhood (hv.mem_nhds (singleton_subset_iff.mp hV))
  obtain ⟨N, hN, hn⟩ := UnitaryKernel.exists_mem_nhds hw
  let A : NonemptyCompacts G := ⟨⟨N, hN.isClosed.isCompact⟩, ⟨1, N.one_mem⟩⟩
  obtain ⟨a, ha, ea⟩ := continuous_coset N A rfl
  let y := F ∘ a
  have hy (p : G ⧸ N) : y p ≠ 0 := by
    obtain ⟨g, rfl⟩ := (QuotientGroup.isQuotientMap_mk N).surjective p
    rw [show y (QuotientGroup.mk g) = F (translate g A) from congrArg F (ea g)]
    exact hs (show (g, A) ∈ _ ×ˢ V from ⟨hU (mem_univ g), hW A hn⟩)
  have cy : Continuous y := hf.comp ha
  let f : G ⧸ N → Q := fun p ↦ ⟨normalize (y p),
    mem_sphere_zero_iff_norm.mpr (norm_normalize (hy p))⟩
  refine ⟨N, hN, f, ((cy.norm.inv₀ fun p ↦ norm_ne_zero_iff.mpr (hy p)).smul cy).subtype_mk _,
    fun g ↦ ?_⟩
  have e : y (QuotientGroup.mk (c * g)) = s * y (QuotientGroup.mk g) := by
    unfold y
    rw [comp_apply, comp_apply, ea, ea, translate_mul, he]
  apply Subtype.ext
  change normalize (y (QuotientGroup.mk (c * g))) =
    (s : ℍ) * normalize (y (QuotientGroup.mk g))
  rw [e, NormedSpace.normalize, NormedSpace.normalize, norm_mul, norm_Q, one_mul,
    mul_smul_comm]

/-- The central scalar action can be taken on a compact matrix group. -/
theorem ScalarAction.matrix [ConnectedSpace G] (h : ScalarAction G m u)
    (hm : 0 < m) (hu : u ^ m = 1) :
    ∃ (H : Type) (_ : TopologicalSpace H) (_ : Group H), IsTopologicalGroup H ∧
      T2Space H ∧ CompactSpace H ∧ ConnectedSpace H ∧ ScalarAction H m u ∧
      ∃ (ι : Type) (_ : Fintype ι) (_ : DecidableEq ι)
        (ρ : H →* Matrix.unitaryGroup ι ℂ), Continuous ρ ∧ Injective ρ := by
  obtain ⟨c, hc, hcen, hw, F, hf, he⟩ := h
  have hs : scalar u ^ m = 1 := by rw [← map_pow, hu, map_one]
  obtain ⟨A, ha, hn, he'⟩ := average_extension hm hc hs hf he
  obtain ⟨_, ⟨ι, fι, dι, ρ, hρ, rfl⟩, f, hf, e⟩ := descends_quotient ha hn he'
  have : IsClosed (ρ.ker : Set G) := isClosed_eq hρ continuous_const
  let p := QuotientGroup.mk' ρ.ker
  have hp := (QuotientGroup.isQuotientMap_mk ρ.ker).surjective
  refine ⟨G ⧸ ρ.ker, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    hp.connectedSpace QuotientGroup.continuous_mk, ?_, ι, fι, dι,
    QuotientGroup.kerLift ρ, hρ.quotient_lift _, QuotientGroup.kerLift_injective ρ⟩
  refine ⟨p c, by rw [← map_pow, hc, map_one], fun z ↦ ?_,
    hw.map (f := p) QuotientGroup.continuous_mk, f, hf, fun z ↦ ?_⟩
  · obtain ⟨g, rfl⟩ := hp z
    exact congrArg p (hcen g)
  · obtain ⟨g, rfl⟩ := hp z
    exact e g

/-- A compact group retraction of the orbit space would give a compact
matrix group with a central scalar action of the specified weight. -/
theorem matrix_of_retract (hm : 0 < m) (hu : u ^ m = 1)
    {e : Orbit m → G} {r : G → Orbit m} (he : Continuous e) (hr : Continuous r)
    (hre : LeftInverse r e) :
    ∃ (H : Type) (_ : TopologicalSpace H) (_ : Group H), IsTopologicalGroup H ∧
      T2Space H ∧ CompactSpace H ∧ ConnectedSpace H ∧ ScalarAction H m u ∧
      ∃ (ι : Type) (_ : Fintype ι) (_ : DecidableEq ι)
        (ρ : H →* Matrix.unitaryGroup ι ℂ), Continuous ρ ∧ Injective ρ := by
  obtain ⟨W, t, g, tg, tw, cw, c, h⟩ := central_of_retract hm hu he hr hre
  exact h.matrix hm hu

end TopologyByExample.MaltsevCompact
