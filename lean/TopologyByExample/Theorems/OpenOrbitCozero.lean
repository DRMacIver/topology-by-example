/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CompactnessVariants
public import Mathlib.Topology.Compactness.Lindelof
import TopologyByExample.Theorems.PseudocompactBaire
import TopologyByExample.Theorems.TinyBundle063
import Mathlib.Tactic.TypeStar

/-!
# Open orbits and cozero complements

In a pseudocompact space, if each of countably many cozero sets meets every
nonempty cozero set, so does their intersection. When the space is Lindelöf
and has open orbits, apply this to translates of one cozero set to prove it
is dense. The countable chain condition then gives cozero complements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CozeroOrbits

open ZeroSets

variable {X : Type*} [TopologicalSpace X]

private theorem point_in_cozero [CompletelyRegularSpace X] {O : Set X} {x : X}
    (ho : IsOpen O) (hx : x ∈ O) : ∃ V : Set X, IsCozero V ∧ x ∈ V ∧ V ⊆ O := by
  obtain ⟨f, hf, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular x Oᶜ
    ho.isClosed_compl (not_not.mpr hx)
  let g (y : X) := (f y : ℝ) - 1
  refine ⟨{y | g y ≠ 0}, ⟨g, (continuous_subtypeVal.comp hf).sub continuous_const, ?_⟩,
    ?_, fun y hy ↦ ?_⟩
  · ext y
    simp
  · simp [g, h₀]
  · by_contra hn
    have h : f y = 1 := h₁ hn
    exact hy (by simp [g, h])

private theorem cozero_map {U : Set X} (hu : IsCozero U) :
    ∃ f : C(X, ℝ), ∀ x, x ∈ U ↔ f x ≠ 0 := by
  obtain ⟨f, hf, he⟩ := hu
  refine ⟨⟨f, hf⟩, fun x ↦ ?_⟩
  change x ∈ U ↔ x ∉ f ⁻¹' {0}
  rw [he]
  exact not_not.symm

/-- Countable intersections of cozero sets meeting every nonempty cozero set
still meet every nonempty cozero set in a pseudocompact space. -/
theorem meets_iInter [PseudocompactSpace X] {ι : Type*} [Countable ι]
    (U : ι → Set X) (hu : ∀ i, IsCozero (U i))
    (hd : ∀ i V, IsCozero V → V.Nonempty → (V ∩ U i).Nonempty)
    {V : Set X} (hv : IsCozero V) (hne : V.Nonempty) :
    (V ∩ ⋂ i, U i).Nonempty := by
  choose u hu' using fun i ↦ cozero_map (hu i)
  obtain ⟨v, hv'⟩ := cozero_map hv
  let f (x : X) (g : C(X, ℝ)) := g x
  have hf : Continuous f := continuous_pi fun g ↦ g.continuous
  let q := Set.rangeFactorization f
  have hq : Continuous q := hf.rangeFactorization
  have : PseudocompactSpace (range f) :=
    PseudocompactSpace.of_surjective hq rangeFactorization_surjective
  have : BaireSpace (range f) := PseudocompactSpace.baireSpace_of_completelyRegularSpace
  let W (g : C(X, ℝ)) := {z : range f | z.val g ≠ 0}
  have ho (g) : IsOpen (W g) :=
    isOpen_ne_fun ((continuous_apply g).comp continuous_subtypeVal) continuous_const
  have hw (i) : Dense (W (u i)) := by
    refine dense_iff_inter_open.mpr fun O hO ⟨z, hz⟩ ↦ ?_
    obtain ⟨T, ht, hzt, hto⟩ := point_in_cozero hO hz
    obtain ⟨x, rfl⟩ := rangeFactorization_surjective (f := f) z
    obtain ⟨y, hy, hyu⟩ := hd i _ (ht.preimage hq) ⟨x, hzt⟩
    exact ⟨q y, hto hy, (hu' i y).mp hyu⟩
  obtain ⟨x, hx⟩ := hne
  obtain ⟨z, hz, hzi⟩ := (dense_iInter_of_isOpen (fun i ↦ ho (u i)) hw).inter_open_nonempty
    (W v) (ho v) ⟨q x, (hv' x).mp hx⟩
  obtain ⟨y, rfl⟩ := rangeFactorization_surjective (f := f) z
  exact ⟨y, (hv' y).mpr hz, mem_iInter.mpr fun i ↦ (hu' i y).mpr (mem_iInter.mp hzi i)⟩

/-- Countably many translates cover the clopen orbit saturation of any
nonempty open set. This turns the cozero intersection property into density. -/
theorem dense [PseudocompactSpace X] [LindelofSpace X] [OpenOrbitsSpace X]
    {U : Set X} (hu : IsCozero U)
    (hd : ∀ V : Set X, IsCozero V → V.Nonempty → (V ∩ U).Nonempty) :
    Dense U := by
  classical
  refine dense_iff_inter_open.mpr fun O ho ⟨x, hx⟩ ↦ ?_
  let S := ⋃ e : X ≃ₜ X, e ⁻¹' O
  have hs : IsClopen S := by
    refine CdhOrbits.isClopen_of_invariant fun e y ↦ ?_
    constructor
    · intro hy
      obtain ⟨d, h⟩ := mem_iUnion.mp hy
      exact mem_iUnion.mpr ⟨e.symm.trans d, by simpa using h⟩
    · intro hy
      obtain ⟨d, h⟩ := mem_iUnion.mp hy
      exact mem_iUnion.mpr ⟨e.trans d, h⟩
  have hc : IsCozero S := by
    refine ⟨S.indicator (fun _ ↦ 1), hs.continuous_indicator continuous_const, ?_⟩
    ext y
    by_cases hy : y ∈ S <;> simp [hy]
  obtain ⟨s, hsc, hcov⟩ := hs.isClosed.isLindelof.elim_countable_subcover
    (fun e : X ≃ₜ X ↦ e ⁻¹' O) (fun e ↦ ho.preimage e.continuous) (show S ⊆ S from Subset.rfl)
  have := hsc.to_subtype
  have hm (e : s) (V : Set X) (hv : IsCozero V) (hne : V.Nonempty) :
      (V ∩ e.val ⁻¹' U).Nonempty := by
    obtain ⟨y, hy⟩ := hne
    obtain ⟨z, hz, hzu⟩ := hd _ (hv.preimage e.val.symm.continuous)
      ⟨e.val y, by simpa⟩
    exact ⟨e.val.symm z, hz, by simpa⟩
  obtain ⟨z, hzs, hzu⟩ := meets_iInter (fun e : s ↦ e.val ⁻¹' U)
    (fun e ↦ hu.preimage e.val.continuous) hm hc
    ⟨x, mem_iUnion.mpr ⟨Homeomorph.refl X, hx⟩⟩
  obtain ⟨e, he, h⟩ := mem_iUnion₂.mp (hcov hzs)
  exact ⟨e z, h, mem_iInter.mp hzu ⟨e, he⟩⟩

/-- In a Lindelöf pseudocompact space with open orbits and the countable chain
condition, maximal disjoint families supply cozero complements. -/
theorem complemented [OpenOrbitsSpace X] [PseudocompactSpace X] [LindelofSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CozeroComplementedSpace X := by
  classical
  constructor
  intro U hu
  let good : Set (Set X) := {V | IsCozero V ∧ V.Nonempty ∧ Disjoint U V}
  obtain ⟨S, ⟨hs, hd⟩, hm⟩ :=
    zorn_subset {S : Set (Set X) | S ⊆ good ∧ S.PairwiseDisjoint id} fun c hc ht ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
      intro A ha B hb hne
      obtain ⟨s, hsc, has⟩ := mem_sUnion.mp ha
      obtain ⟨t, htc, hbt⟩ := mem_sUnion.mp hb
      rcases ht.total hsc htc with h | h
      · exact (hc htc).2 (h has) hbt hne
      · exact (hc hsc).2 has (h hbt) hne
  have hcount := hccc S (fun _ h ↦ ⟨(hs h).1.isOpen, (hs h).2.1⟩) hd
  have hc := isCozero_sUnion hcount (fun _ h ↦ (hs h).1)
  refine ⟨⋃₀ S, hc, disjoint_sUnion_right.mpr (fun _ h ↦ (hs h).2.2), dense ?_ ?_⟩
  · unfold IsCozero
    rw [compl_union]
    exact IsZeroSet.inter hu hc
  intro V hv hne
  by_contra hn
  have hdisj := disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp hn)
  have hadd : insert V S ⊆ good ∧ (insert V S).PairwiseDisjoint id := by
    refine ⟨insert_subset ⟨hv, hne, hdisj.symm.mono_left subset_union_left⟩ hs, ?_⟩
    rw [pairwiseDisjoint_insert]
    exact ⟨hd, fun W hW _ ↦ hdisj.mono_right
      ((subset_sUnion_of_mem hW).trans subset_union_right)⟩
  have hvS : V ∈ S := hm hadd (subset_insert V S) (mem_insert V S)
  obtain ⟨x, hx⟩ := hne
  exact hn ⟨x, hx, Or.inr (mem_sUnion.mpr ⟨V, hvS, hx⟩)⟩

end TopologyByExample.CozeroOrbits
