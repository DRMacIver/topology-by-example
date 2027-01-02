/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Collapse
public import TopologyByExample.Theorems.AlphaRigidity.Copies
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Open maps onto a convergent sequence

Partition the isolated points of a compactified Ψ-space into finite
blocks. A trace meeting cofinitely many blocks gives a section through
its tip. A set orthogonal to every trace and meeting cofinitely many
blocks gives a section through infinity. The presence of sections
through every point of the limit fibre makes the projection open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha

/-- Sections through every point of a single exceptional fibre suffice
for openness if all other image points are isolated. -/
theorem openMap_of_sections {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} {y : Y} (ho : ∀ z ≠ y, IsOpen ({z} : Set Y))
    (hs : ∀ x, f x = y → ∃ s : Y → X, Continuous s ∧ RightInverse s f ∧ s y = x) :
    IsOpenMap f := by
  intro U hu
  refine isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
  by_cases h : z = y
  · subst z
    obtain ⟨x, hx, he⟩ := hz
    obtain ⟨s, hc, hr, hx'⟩ := hs x he
    exact ⟨s ⁻¹' U, fun w hw ↦ ⟨s w, hw, hr w⟩, hu.preimage hc, by simpa [hx']⟩
  exact ⟨{z}, singleton_subset_iff.mpr hz, ho _ h, rfl⟩

namespace Copies

open PsiPartitions Orthogonal

variable {I : Type} (p : Copies) (A : Data I)

/-- Collapse the derivative, and send each ground point to its block index. -/
def toSequence := OnePoint.map p.base ∘ A.collapse

/-- Every ordinary fibre consists precisely of the points of that block. -/
theorem blocks_equiv (n : ℕ) :
    Nonempty (↥(p.base ⁻¹' {n}) ≃ ↥(p.toSequence A ⁻¹' {↑n})) := by
  let g : ↥(p.base ⁻¹' {n}) → ↥(p.toSequence A ⁻¹' {↑n}) := fun z ↦
    ⟨↑(A.pt z.val), congrArg OnePoint.some (show p.base z.val = n from z.property)⟩
  refine ⟨Equiv.ofBijective g ⟨?_, ?_⟩⟩
  · intro z w h
    exact Subtype.ext (Psi.injective (range A.trace) (congrArg Subtype.val h))
  rintro ⟨z, hz⟩
  rcases A.cases_compactum z with rfl | ⟨i, rfl⟩ | ⟨m, rfl⟩
  · exact (coe_ne_infty _ (show ∞ = (↑n : OnePoint ℕ) from hz).symm).elim
  · exact (coe_ne_infty _ (show ∞ = (↑n : OnePoint ℕ) from hz).symm).elim
  exact ⟨⟨m, coe_injective hz⟩, rfl⟩

/-- The block projection is continuous. -/
theorem continuous_toSequence : Continuous (p.toSequence A) := by
  apply Continuous.comp _ A.collapse_continuous
  refine continuous_def.mpr fun U hu ↦ OnePoint.isOpen_def.mpr ⟨fun h ↦ ?_, isOpen_discrete _⟩
  have hfin := ((OnePoint.isOpen_def.mp hu).1 h).finite_of_discrete
  exact (Fibres.finite_preimage p.finite hfin).isCompact

private theorem section_of_converges {z : A.compactum} {D : Set ℕ}
    (hz : p.toSequence A z = ∞)
    (hd : ∀ᶠ n in atTop, ∃ m ∈ D, p.base m = n)
    (hc : Converges z (Psi.ground (range A.trace) '' D)) :
    ∃ s : OnePoint ℕ → A.compactum, Continuous s ∧ RightInverse s (p.toSequence A) ∧
      s ∞ = z := by
  have choose_rep (n : ℕ) : ∃ m, p.base m = n ∧ (n ∈ p.base '' D → m ∈ D) := by
    by_cases hn : n ∈ p.base '' D
    · obtain ⟨m, hm, he⟩ := hn
      exact ⟨m, he, fun _ ↦ hm⟩
    obtain ⟨m, hm⟩ := p.surj n
    exact ⟨m, hm, fun h ↦ (hn h).elim⟩
  choose a ha ha' using choose_rep
  let g := Psi.ground (range A.trace) ∘ a
  have hi : Injective g := (Psi.injective _).comp (LeftInverse.injective (g := p.base) ha)
  let s (y : OnePoint ℕ) := y.elim z g
  have hr : RightInverse s (p.toSequence A) := by
    intro y
    cases y using OnePoint.rec with
    | infty => exact hz
    | coe n => exact congrArg OnePoint.some (ha n)
  refine ⟨s, continuous_def.mpr fun U hu ↦ OnePoint.isOpen_def.mpr ⟨fun h ↦ ?_,
    isOpen_discrete _⟩, hr, rfl⟩
  rw [← Nat.cofinite_eq_atTop] at hd
  have hfin := (hc U (hu.mem_nhds h)).preimage hi.injOn
  apply Set.Finite.isCompact
  have hbad : (p.base '' D)ᶜ.Finite := hd
  apply (hbad.union hfin).subset
  intro n hn
  by_cases he : n ∈ p.base '' D
  · exact .inr ⟨mem_image_of_mem _ (ha' n he), hn⟩
  exact .inl he

variable [Infinite I]

/-- The limit fibre consists of the derivative. -/
theorem toSequence_infty :
    p.toSequence A ⁻¹' {∞} = cbDerivedSet (univ : Set A.compactum) := by
  rw [← A.collapse_infty]
  ext z
  rcases A.cases_compactum z with rfl | ⟨i, rfl⟩ | ⟨n, rfl⟩
  · exact Iff.rfl
  · exact Iff.rfl
  exact iff_of_false (coe_ne_infty (p.base n)) (coe_ne_infty n)

/-- A cofinite set of blocks meeting each trace, and likewise an
orthogonal set, provide sections through the whole limit fibre. -/
theorem sections (ht : ∀ i, ∀ᶠ n in atTop, ∃ m ∈ A.trace i, p.base m = n)
    {D : Set ℕ} (ho : Avoids (range A.trace) D)
    (hd : ∀ᶠ n in atTop, ∃ m ∈ D, p.base m = n) (z : A.compactum)
    (hz : p.toSequence A z = ∞) :
    ∃ s : OnePoint ℕ → A.compactum, Continuous s ∧ RightInverse s (p.toSequence A) ∧
      s ∞ = z := by
  have hm : z ∈ p.toSequence A ⁻¹' {∞} := hz
  rw [p.toSequence_infty, A.first_derivative] at hm
  rcases hm with rfl | ⟨i, rfl⟩
  · apply p.section_of_converges A hz hd
    apply (Psi.converges A.almostDisjoint _).mpr
    rwa [preimage_image_eq _ (Psi.injective _)]
  apply p.section_of_converges A hz (ht i)
  intro U hu
  obtain ⟨V, hv, hv', hi⟩ := mem_nhds_iff.mp hu
  have hfin := A.isOpen_iff.mp (hv'.preimage continuous_coe) i hi
  apply (hfin.image (Psi.ground (range A.trace))).subset
  rintro _ ⟨⟨m, hm, rfl⟩, hn⟩
  exact ⟨m, ⟨hm, fun h ↦ hn (hv h)⟩, rfl⟩

end Copies

end TopologyByExample.Alpha
