/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.AlphaQuotientGame
public import TopologyByExample.Theorems.AlphaCompactTestsReal
import all TopologyByExample.Theorems.AlphaCompactTestsReal
import all TopologyByExample.Theorems.CoverGames

/-!
# Fan tightness and sequential closure at a point of countable closed pseudocharacter

Shrink the sets offered for finite selection so that the union of the
selections can accumulate only at the required point. Then a single
application of sequentiality reaches that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FanTightness

variable {X : Type*} [TopologicalSpace X] [hf : FanTightness .fin X] [SequentialSpace X]

/-- A decreasing sequence of sets adherent to the point and with no other
common adherent point suffices. They need not be neighbourhoods. -/
theorem reaches [T1Space X] {x : X} {V : ℕ → Set X} (hd : Antitone V)
    (he : (⋂ n, closure (V n)) ⊆ {x}) {A : Set X}
    (hi : ∀ n, x ∈ closure (A ∩ V n)) : x ∈ seqClosure A := by
  by_cases hxA : x ∈ A
  · exact ⟨fun _ ↦ x, fun _ ↦ hxA, tendsto_const_nhds⟩
  obtain ⟨B, hb, hf', hxb⟩ := hf.out x _ hi
  change ∀ n, (B n).Finite at hf'
  let E := ⋃ n, B n
  have hs : E ⊆ A := iUnion_subset fun n ↦ (hb n).trans inter_subset_left
  have honly {y : X} (hy : y ∈ closure E) (hne : y ∉ E) : y = x := by
    refine he (mem_iInter.mpr fun n ↦ ?_)
    let F := ⋃ i < n, B i
    have hc : IsClosed F := ((finite_Iio n).biUnion fun i _ ↦ hf' i).isClosed
    have hsub : E ⊆ F ∪ closure (V n) := by
      refine iUnion_subset fun i z hz ↦ ?_
      rcases lt_or_ge i n with h | h
      · exact Or.inl (mem_iUnion₂.mpr ⟨i, h, hz⟩)
      exact Or.inr (subset_closure (hd h (hb i hz).2))
    refine (closure_minimal hsub (hc.union isClosed_closure) hy).resolve_left fun h ↦ ?_
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp h
    exact hne (mem_iUnion.mpr ⟨i, hi⟩)
  by_contra hn
  have hc : IsSeqClosed E := by
    intro f y hfy ht
    by_contra hy
    have h := honly (mem_closure_of_tendsto ht (Eventually.of_forall hfy)) hy
    exact hn ⟨f, fun n ↦ hs (hfy n), h ▸ ht⟩
  exact hxA (hs (closure_minimal Subset.rfl hc.isClosed hxb))

/-- Sequentiality upgrades to the Fréchet property under the two countability conditions. -/
theorem frechet_of_closedPseudo (h : CountableClosedPseudocharacter X) :
    FrechetUrysohnSpace X := by
  have := h.t2
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨V, hd, hv, he⟩ := h.exists_antitone x
  refine reaches hd he.subset fun n ↦ mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨y, ⟨hy, hy'⟩, hya⟩ := mem_closure_iff_nhds.mp hx _
    (inter_mem hu ((hv n).1.mem_nhds (hv n).2))
  exact ⟨y, hy, hya, hy'⟩

/-- Realcompact punctures supply a different family for each ultrafilter. -/
theorem frechet_of_punctures [T2Space X]
    (hr : ∀ x : X, RealcompactSpace ({x}ᶜ : Set X)) : FrechetUrysohnSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨p, hpa, hp⟩ := mem_closure_iff_ultrafilter.mp hx
  by_cases h : {x} ∈ p
  · obtain ⟨y, rfl, hy⟩ := Filter.nonempty_of_mem
      (inter_mem (show {x} ∈ p.toFilter from h) hpa)
    exact ⟨fun _ ↦ y, fun _ ↦ hy, tendsto_const_nhds⟩
  obtain ⟨U, hm, ho, hu, he⟩ := Alpha.punctured_cover (hr x) hp h
  refine reaches (V := fun n ↦ (U n)ᶜ) (fun _ _ h ↦ compl_subset_compl.mpr (hm h)) ?_ ?_
  · intro y hy
    by_contra hn
    obtain ⟨i, hi⟩ := he y hn
    exact closure_minimal Subset.rfl (ho i).isClosed_compl (mem_iInter.mp hy i) hi
  intro n
  exact mem_closure_iff_ultrafilter.mpr ⟨p, inter_mem hpa (hu n), hp⟩

/-- Hereditary realcompactness suffices without countable pseudocharacter. -/
theorem frechet_realcompact [HereditarilyRealcompactSpace X] : FrechetUrysohnSpace X := by
  have : RealcompactSpace X := realcompact_of_hereditary
  exact frechet_of_punctures fun _ ↦ HereditarilyRealcompactSpace.out _

omit [SequentialSpace X] in
/-- The closed separable test for the Fréchet property with countable fan tightness.
The selection problem may be handled inside the closure of a countable witness. -/
theorem frechet_of_separable
    (h : ∀ C : Set X, IsClosed C → SeparableSpace C → FrechetUrysohnSpace C) :
    FrechetUrysohnSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨D, hd, hc, hx'⟩ := hf.countablyTight.out A x hx
  have := hc.to_subtype
  let C := closure D
  have := h C isClosed_closure
    (((denseRange_inclusion_iff (subset_closure (s := D))).mpr Subset.rfl).separableSpace')
  have hmem : (⟨x, hx'⟩ : C) ∈ closure (Subtype.val ⁻¹' A : Set C) := by
    rw [closure_subtype]
    refine closure_mono ?_ hx'
    exact fun y hy ↦ ⟨⟨y, subset_closure hy⟩, hd hy, rfl⟩
  obtain ⟨u, hu, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hmem
  exact ⟨Subtype.val ∘ u, hu, (continuous_subtypeVal.tendsto _).comp ht⟩

open KolmogorovQuotient

/-- The condition need only hold on the Kolmogorov quotient. -/
theorem frechet_of_quotient (h : CountableClosedPseudocharacter (SeparationQuotient X)) :
    FrechetUrysohnSpace X := by
  have := countableFanTightness_iff.mpr hf
  have := sequentialSpace_iff.mpr (inferInstance : SequentialSpace X)
  exact frechetUrysohnSpace_iff.mp (frechet_of_closedPseudo h)

/-- Hereditarily Lindelöf spaces with the R₁ axiom have enough closed neighbourhoods
on their Hausdorff quotients. -/
theorem frechet_r1 [R1Space X] [HereditarilyLindelofSpace X] : FrechetUrysohnSpace X :=
  frechet_of_quotient CoverGames.quotient_closedPseudo

end TopologyByExample.FanTightness
