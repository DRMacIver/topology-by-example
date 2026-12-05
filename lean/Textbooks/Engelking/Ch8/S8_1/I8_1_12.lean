import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_9
import Engelking.Ch8.S8_1.I8_1_11
open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u}

/-- The set of pairs whose pseudometric value satisfies a predicate `P` containing `0` is an entourage
of the diagonal, since `ρ` is reflexive and symmetric. -/
private lemma isDiagEntourage_setOf_pseudometric {ρ : X → X → ℝ} (hρ : IsPseudometric ρ)
    (P : ℝ → Prop) (hP0 : P 0) :
    IsDiagEntourage {p : X × X | P (ρ p.1 p.2)} := by
  obtain ⟨hdiag, -, hsymm, -⟩ := hρ
  refine ⟨fun p hp => ?_, ?_⟩
  · have hpq : p.1 = p.2 := hp
    show P (ρ p.1 p.2)
    rw [hpq, hdiag]
    exact hP0
  · ext p
    show P (ρ p.2 p.1) ↔ P (ρ p.1 p.2)
    rw [hsymm]

/-- A set of the form `{p | P (ρ p.1 p.2)}` belongs to `𝒰` as soon as `P` holds on all values
below some positive `t` and `𝒰` has an entourage inside the `t`-strip. -/
private lemma setOf_mem_of_isUniformPseudometric {U : Set (Set (X × X))} (hU : IsUniformity U)
    {ρ : X → X → ℝ} (hρ : IsUniformPseudometric U ρ) (P : ℝ → Prop) (hP0 : P 0)
    (t : ℝ) (ht : 0 < t) (hPt : ∀ s : ℝ, s < t → P s) :
    {p : X × X | P (ρ p.1 p.2)} ∈ U := by
  obtain ⟨V', hV', hsub⟩ := hρ.2 t ht
  exact hU.up V' hV' _ (isDiagEntourage_setOf_pseudometric hρ.1 P hP0)
    (fun p hp => hPt _ (hsub p.1 p.2 hp))

end Helpers

/-- Engelking 8.1.12. For a uniformity `𝒰` on a set `X`, the members of `𝒰` that are open in the
topology `𝒰` induces on `X × X` form a base for `𝒰`. -/
theorem isBaseForUniformity_open_members {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    IsBaseForUniformity U {V | V ∈ U ∧ IsOpen[uniformProductTopology U hU] V} := by
  let _ : TopologicalSpace (X × X) := uniformProductTopology U hU
  refine ⟨fun W hW => hW.1, fun V hV => ?_⟩
  obtain ⟨ρ, hρ, hsub⟩ := exists_isUniformPseudometric_setOf_lt_one_subset_of_mem U hU V hV
  have hcont := isUniformPseudometric_continuous_uniformProductTopology U hU ρ hρ
  have hopen : IsOpen[uniformProductTopology U hU] {p : X × X | ρ p.1 p.2 < 1} :=
    isOpen_lt hcont continuous_const
  have hmem : {p : X × X | ρ p.1 p.2 < 1} ∈ U :=
    setOf_mem_of_isUniformPseudometric hU hρ (fun s => s < 1) (by norm_num) 1 one_pos
      (fun s hs => hs)
  exact ⟨{p : X × X | ρ p.1 p.2 < 1}, ⟨hmem, hopen⟩, hsub⟩

/-- Engelking 8.1.12. For a uniformity `𝒰` on a set `X`, the members of `𝒰` that are closed in the
topology `𝒰` induces on `X × X` form a base for `𝒰`. -/
theorem isBaseForUniformity_closed_members {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    IsBaseForUniformity U {V | V ∈ U ∧ IsClosed[uniformProductTopology U hU] V} := by
  let _ : TopologicalSpace (X × X) := uniformProductTopology U hU
  refine ⟨fun W hW => hW.1, fun V hV => ?_⟩
  obtain ⟨ρ, hρ, hsub⟩ := exists_isUniformPseudometric_setOf_lt_one_subset_of_mem U hU V hV
  have hcont := isUniformPseudometric_continuous_uniformProductTopology U hU ρ hρ
  have hclosed : IsClosed[uniformProductTopology U hU] {p : X × X | ρ p.1 p.2 ≤ 1 / 2} :=
    isClosed_le hcont continuous_const
  have hmem : {p : X × X | ρ p.1 p.2 ≤ 1 / 2} ∈ U :=
    setOf_mem_of_isUniformPseudometric hU hρ (fun s => s ≤ 1 / 2) (by norm_num) (1 / 2) (by norm_num)
      (fun s hs => le_of_lt hs)
  refine ⟨{p : X × X | ρ p.1 p.2 ≤ 1 / 2}, ⟨hmem, hclosed⟩, fun p hp => hsub ?_⟩
  have hp' : ρ p.1 p.2 ≤ 1 / 2 := hp
  show ρ p.1 p.2 < 1
  linarith

end Engelking
