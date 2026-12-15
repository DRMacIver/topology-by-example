/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.OCAFull

/-!
# Reducing the Open Coloring Axiom to subsets of Baire space

Todorčević's Open Coloring Axiom for separable metric spaces (`SetTheory.OCA`) follows from the
axiom for subsets of Baire space (`SetTheory.OCABaire`). A separable metric space `X` is second
countable; fix an enumeration `e : ℕ → Set X` of a countable base `b` and send `x` to the
characteristic sequence `Φ x n = [x ∈ e n]`. The map `Φ` is injective, and for an open symmetric
`K₀ ⊆ X × X` the set
`O = ⋃ {(f, g) | f n = 1 ∧ g m = 1 : e n ×ˢ e m ⊆ K₀}`
is open in Baire space squared and satisfies `(Φ x, Φ y) ∈ O ↔ (x, y) ∈ K₀`. Symmetrising `O`
gives an open symmetric colouring of `Φ[X]` whose homogeneous sets pull back to those of `X`.

## Main results

* `SetTheory.oca_of_ocaBaire`: `OCABaire → OCA`.
* `SetTheory.ocaBaire_iff_oca`: the two statements are equivalent.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SetTheory

/-- **Reduction of separable metric spaces to Baire space**: `OCABaire` implies `OCA`. -/
theorem oca_of_ocaBaire (h : OCABaire) : OCA := by
  intro X _ _ K₀ hK₀open hK₀symm
  rcases isEmpty_or_nonempty X with hX | hX
  · right
    exact ⟨fun _ => ∅, by ext x; exact hX.elim x, fun _ x => by simp⟩
  obtain ⟨b, hbc, -, hbase⟩ := TopologicalSpace.exists_countable_basis X
  have hbne : b.Nonempty := by
    obtain ⟨x⟩ := hX
    obtain ⟨U, hU, hxU, -⟩ := hbase.exists_subset_of_mem_open (Set.mem_univ x) isOpen_univ
    exact ⟨U, hU⟩
  obtain ⟨e, he⟩ := hbc.exists_eq_range hbne
  have hbase' : TopologicalSpace.IsTopologicalBasis (Set.range e) := he ▸ hbase
  classical
  let Φ : X → ℕ → ℕ := fun x n => if x ∈ e n then 1 else 0
  have hΦ1 : ∀ x n, Φ x n = 1 ↔ x ∈ e n := fun x n => by
    by_cases hx : x ∈ e n <;> simp [Φ, hx]
  have hΦinj : Function.Injective Φ := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, hU, hxU, hUy⟩ : ∃ U ∈ Set.range e, x ∈ U ∧ U ⊆ ({y}ᶜ : Set X) :=
      hbase'.exists_subset_of_mem_open (show x ∈ ({y}ᶜ : Set X) from hne)
        isOpen_compl_singleton
    obtain ⟨n, rfl⟩ := hU
    have h1 : y ∈ e n := by
      rw [← hΦ1, ← hxy, hΦ1]; exact hxU
    exact hUy h1 rfl
  let O : Set ((ℕ → ℕ) × (ℕ → ℕ)) :=
    ⋃ (n : ℕ) (m : ℕ) (_ : e n ×ˢ e m ⊆ K₀), {p | p.1 n = 1} ∩ {p | p.2 m = 1}
  have hOopen : IsOpen O := by
    refine isOpen_iUnion fun n => isOpen_iUnion fun m => isOpen_iUnion fun _ => ?_
    refine IsOpen.inter ?_ ?_
    · exact show IsOpen ((fun p : (ℕ → ℕ) × (ℕ → ℕ) => p.1 n) ⁻¹' {1}) from
        (isOpen_discrete ({1} : Set ℕ)).preimage ((continuous_apply n).comp continuous_fst)
    · exact show IsOpen ((fun p : (ℕ → ℕ) × (ℕ → ℕ) => p.2 m) ⁻¹' {1}) from
        (isOpen_discrete ({1} : Set ℕ)).preimage ((continuous_apply m).comp continuous_snd)
  have hO : ∀ x y, (Φ x, Φ y) ∈ O ↔ (x, y) ∈ K₀ := by
    intro x y
    constructor
    · intro hxy
      simp only [O, Set.mem_iUnion, Set.mem_inter_iff, Set.mem_ofPred_eq] at hxy
      obtain ⟨n, m, hsub, hx, hy⟩ := hxy
      exact hsub ⟨(hΦ1 x n).mp hx, (hΦ1 y m).mp hy⟩
    · intro hxy
      obtain ⟨s, ⟨u, hu, v, hv, rfl⟩, hxyS, hsK⟩ :=
        (hbase'.prod hbase').exists_subset_of_mem_open hxy hK₀open
      obtain ⟨n, rfl⟩ := hu
      obtain ⟨m, rfl⟩ := hv
      simp only [O, Set.mem_iUnion, Set.mem_inter_iff, Set.mem_ofPred_eq]
      exact ⟨n, m, hsK, (hΦ1 x n).mpr hxyS.1, (hΦ1 y m).mpr hxyS.2⟩
  let K₀' : Set ((ℕ → ℕ) × (ℕ → ℕ)) := O ∩ Prod.swap ⁻¹' O
  have hK₀'open : IsOpen K₀' := hOopen.inter (hOopen.preimage continuous_swap)
  have hK₀'symm : ∀ f g, (f, g) ∈ K₀' → (g, f) ∈ K₀' := fun f g hfg => ⟨hfg.2, hfg.1⟩
  have hK : ∀ x y, (Φ x, Φ y) ∈ K₀' ↔ (x, y) ∈ K₀ := by
    intro x y
    refine ⟨fun hxy => (hO x y).mp hxy.1, fun hxy => ⟨(hO x y).mpr hxy, ?_⟩⟩
    exact (hO y x).mpr (hK₀symm x y hxy)
  rcases h (Set.range Φ) K₀' hK₀'open hK₀'symm with ⟨H, hHsub, hHunc, hHhom⟩ | ⟨C, hCcov, hChom⟩
  · left
    refine ⟨Φ ⁻¹' H, fun hcnt => hHunc ?_, ?_⟩
    · refine (hcnt.image Φ).mono fun f hf => ?_
      obtain ⟨x, rfl⟩ := hHsub hf
      exact ⟨x, hf, rfl⟩
    · intro x hx y hy hne
      exact (hK x y).mp (hHhom _ hx _ hy fun h => hne (hΦinj h))
  · right
    refine ⟨fun n => Φ ⁻¹' C n, ?_, fun n x hx y hy hne hxy => ?_⟩
    · ext x
      simp only [Set.mem_iUnion, Set.mem_preimage, Set.mem_univ, iff_true]
      exact Set.mem_iUnion.mp (hCcov ⟨x, rfl⟩)
    · exact hChom n _ hx _ hy (fun h => hne (hΦinj h)) ((hK x y).mpr hxy)

/-- The Open Coloring Axiom for separable metric spaces is equivalent to its restriction to
subsets of Baire space. -/
theorem ocaBaire_iff_oca : OCABaire ↔ OCA :=
  ⟨oca_of_ocaBaire, ocaBaire_of_oca⟩

end TopologyByExample.SetTheory
