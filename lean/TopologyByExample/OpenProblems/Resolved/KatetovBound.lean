/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Cardinals.SpacesAdvanced
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Katětov extension refutes the bound in TBE-OP-0543

For a discrete set, each open cover of the Katětov extension induces an open cover
of the compact ultrafilter space by taking the principal trace of each member
and then its clopen hull. A finite subcover of the latter therefore covers all
principal points in the original space, which suffices for H-closedness.

For countably many principal points the pseudocharacter is countable, although
the extension has size `2 ^ 𝔠`. See A. Bella and J. R. Porter, *Local cardinal
functions of H-closed spaces*, Comment. Math. Univ. Carolin. 37 (1996), p. 371,
https://dml.cz/dmlcz/118837. The application to this problem was pointed out in
issue #46.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

public section

open Set Cardinal TopologicalSpace
open TopologyByExample.Cardinals TopologyByExample.Cardinals.KatetovDiscrete

namespace TopologyByExample.OpenProblems.Resolved.KatetovBound

universe u

/-- Forgetting the added open sets gives a continuous injection into a compact
Hausdorff space, hence the extension is Urysohn. -/
theorem urysohn (κ : Cardinal.{u}) : T25Space (KatetovDiscrete κ) := by
  apply T25Space.of_injective_continuous toUltrafilter_injective
  apply continuous_generateFrom_iff.mpr
  rintro _ ⟨A, rfl⟩
  exact isOpen_basic A

/-- A finite subfamily can be chosen to cover the dense principal points. -/
theorem hClosed (κ : Cardinal.{u}) : IsHClosedSpace (KatetovDiscrete κ) := by
  classical
  refine ⟨inferInstance, ?_⟩
  intro 𝒰 ho hc
  let V (U : 𝒰) := {p : Ultrafilter κ.out | ofPure ⁻¹' U.val ∈ p}
  have hV : (univ : Set (Ultrafilter κ.out)) ⊆ ⋃ U, V U := by
    intro p _
    obtain ⟨U, hU, hp⟩ := mem_sUnion.mp (show KatetovDiscrete.mk p ∈ ⋃₀ 𝒰 by
      rw [hc]
      trivial)
    refine mem_iUnion.mpr ⟨⟨U, hU⟩, ?_⟩
    rcases isOpen_iff.mp (ho U hU) _ hp with ⟨x, hx⟩ | h
    · have he : p = pure x := congrArg toUltrafilter hx
      rw [hx] at hp
      change ofPure ⁻¹' U ∈ p
      rwa [he, Ultrafilter.mem_pure]
    · exact h
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover V
    (fun _ ↦ ultrafilter_isOpen_basic _) hV
  refine ⟨F.image Subtype.val, ?_, (dense_ofPure κ).mono ?_⟩
  · intro U hU
    obtain ⟨A, _, rfl⟩ := Finset.mem_image.mp hU
    exact A.property
  · rintro _ ⟨x, rfl⟩
    obtain ⟨U, hU, hx⟩ := mem_iUnion₂.mp (hF (mem_univ (pure x)))
    exact mem_iUnion₂.mpr ⟨U.val, Finset.mem_image_of_mem _ hU,
      Ultrafilter.mem_pure.mp hx⟩

/-- At most one nonprincipal point is needed in a neighbourhood of any point.
The remaining unwanted points can be removed individually. -/
theorem pseudocharacter_le (κ : Cardinal.{u}) (hκ : κ ≤ ℵ₀) :
    topPseudocharacter (KatetovDiscrete κ) ≤ ℵ₀ := by
  unfold topPseudocharacter
  refine ciSup_le' fun p ↦ ?_
  let D : Set (KatetovDiscrete κ) := range ofPure
  have hD : D.Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable]
    exact mk_range_le.trans ((mk_out κ).le.trans hκ)
  have ho : IsOpen (insert p D) := by
    apply isOpen_iff.mpr
    intro q _
    right
    exact Filter.mem_of_superset Filter.univ_mem fun x _ ↦ Or.inr ⟨x, rfl⟩
  have hg : IsGδ ({p} : Set (KatetovDiscrete κ)) := by
    rw [show ({p} : Set (KatetovDiscrete κ)) = insert p D ∩ (D \ {p})ᶜ by grind]
    exact ho.isGδ.inter (hD.mono sdiff_subset).isGδ_compl
  obtain ⟨T, hTo, hTc, hT⟩ := hg
  exact (csInf_le' (show #T ∈ {μ : Cardinal | ∃ 𝒰 : Set (Set (KatetovDiscrete κ)),
    (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {p} ∧ #𝒰 = μ} from
    ⟨T, hTo, hT.symm, rfl⟩)).trans hTc.le_aleph0

/-- The Katětov extension of the countably infinite discrete space has size `2 ^ 𝔠`. -/
theorem disproved :
    ¬ PorterWoodsMonkSetTheory.UrysohnHClosedCountablePseudocharacterCardLeContinuum := by
  intro h
  have hle := h (KatetovDiscrete ℵ₀) (urysohn _) (hClosed _) (pseudocharacter_le _ le_rfl)
  have : Infinite (KatetovDiscrete (ℵ₀ : Cardinal.{0})) := KatetovDiscrete.infinite le_rfl
  rw [← card_eq_mk, KatetovDiscrete.card_eq le_rfl, two_power_aleph0] at hle
  exact (cantor 𝔠).not_ge hle

assert_standard_axioms disproved

end TopologyByExample.OpenProblems.Resolved.KatetovBound
