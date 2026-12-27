/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteCellularity
public import TopologyByExample.Theorems.CompactBoundedCriteria
import Mathlib.Tactic.TypeStar

/-!
# Compact sets and convergent selections from finite cellularity

On each irreducible component, enumerate a countable family of open
sets that refines every relatively open nonempty set. A sequence
chosen in the successive finite intersections converges to every
point of the component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CountablyManyRegularOpenSets

variable {X : Type*} [TopologicalSpace X] [h : CountablyManyRegularOpenSets X]
  [hp : CountablePiWeight X]

/-- Every irreducible component contains a sequence converging to each of its points. -/
theorem component_sequence (Z : irreducibleComponents X) :
    ∃ f : ℕ → X, (∀ n, f n ∈ Z.val) ∧ ∀ x ∈ Z.val, Tendsto f atTop (𝓝 x) := by
  classical
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := hp.out
  let A := {U ∈ B | (Z.val ∩ U).Nonempty}
  have ha : A.Countable := hc.mono fun _ h ↦ h.1
  have : Countable A := ha.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat A
  have ex (n : ℕ) : ∃ x ∈ Z.val, ∀ U : A, e U ≤ n → x ∈ U.val := by
    have hf : (e ⁻¹' Iic n).Finite := (finite_Iic n).preimage he.injOn
    let F := (hf.image Subtype.val).toFinset
    have hmem {U} (hu : U ∈ F) : U ∈ A := by
      obtain ⟨V, _, rfl⟩ := (hf.image Subtype.val).mem_toFinset.mp hu
      exact V.property
    obtain ⟨z, hz, hm⟩ := isIrreducible_iff_sInter.mp Z.property.1 F
      (fun U hu ↦ (ho _ (hmem hu).1).1) (fun U hu ↦ (hmem hu).2)
    refine ⟨z, hz, fun U hu ↦ mem_sInter.mp hm U.val ?_⟩
    exact (hf.image Subtype.val).mem_toFinset.mpr ⟨U, hu, rfl⟩
  choose f hf hm using ex
  refine ⟨f, hf, fun x hx ↦ tendsto_nhds.mpr fun U hu hxu ↦ ?_⟩
  let W := (⋃₀ (irreducibleComponents X \ {Z.val}))ᶜ
  have hfin := countablyManyRegularOpenSets_iff_components.mp h
  have hw : IsOpen W := by
    unfold W
    rw [isOpen_compl_iff, sUnion_eq_biUnion]
    exact hfin.sdiff.isClosed_biUnion fun V hv ↦ isClosed_of_mem_irreducibleComponents V hv.1
  have heq : closure W = Z.val :=
    closure_sUnion_irreducibleComponents_sdiff_singleton hfin _ Z.property
  have hit := mem_closure_iff.mp (heq.ge hx) U hu hxu
  obtain ⟨V, hv, hs⟩ := hr _ (hu.inter hw) hit
  obtain ⟨v, hvm⟩ := (ho _ hv).2
  have hvA : V ∈ A := ⟨hv, v, heq.le (subset_closure (hs hvm).2), hvm⟩
  exact (eventually_ge_atTop (e ⟨V, hvA⟩)).mono fun n hn ↦ (hs (hm n ⟨V, hvA⟩ hn)).1

/-- The union of finitely many convergent sequences is compact and dense. -/
theorem compactBounded : CompactBoundedSpace X := by
  have : Finite (irreducibleComponents X) :=
    (countablyManyRegularOpenSets_iff_components.mp h).to_subtype
  choose f hf ht using fun Z : irreducibleComponents X ↦ component_sequence Z
  let K (Z : irreducibleComponents X) := insert (f Z 0) (range (f Z))
  have hk (Z : irreducibleComponents X) : IsCompact (K Z) :=
    (ht Z _ (hf Z 0)).isCompact_insert_range
  refine CompactBoundedSpace.of_compact_dense (isCompact_iUnion hk) fun x ↦ ?_
  let Z : irreducibleComponents X :=
    ⟨irreducibleComponent x, irreducibleComponent_mem_irreducibleComponents x⟩
  refine mem_closure_of_tendsto (ht Z x mem_irreducibleComponent) ?_
  exact Eventually.of_forall fun n ↦ mem_iUnion.mpr
    ⟨Z, mem_insert_of_mem _ (mem_range_self n)⟩

/-- On a subsequence meeting one component, select terms far enough along
the sequence which converges to every point of that component. -/
theorem selectivelySequentiallyPseudocompact : SelectivelySequentiallyPseudocompactSpace X := by
  intro U ho hn
  have hf := countablyManyRegularOpenSets_iff_components.mp h
  have hi : ∃ᶠ n in atTop, ∃ Z ∈ irreducibleComponents X, (Z ∩ U n).Nonempty := by
    refine (Eventually.of_forall fun n ↦ ?_).frequently
    obtain ⟨x, hx⟩ := hn n
    exact ⟨_, irreducibleComponent_mem_irreducibleComponents x, x, mem_irreducibleComponent, hx⟩
  obtain ⟨Z, hz, hm⟩ := hf.frequently_exists.mp hi
  obtain ⟨φ, hφ, hh⟩ := extraction_of_frequently_atTop hm
  obtain ⟨f, _, ht⟩ := component_sequence (⟨Z, hz⟩ : irreducibleComponents X)
  have hs (n : ℕ) : ∃ m ≥ n, f m ∈ U (φ n) := by
    obtain ⟨y, hy, hu⟩ := hh n
    exact ((eventually_ge_atTop n).and ((ht y hy).eventually ((ho _).eventually_mem hu))).exists
  choose g hg he using hs
  obtain ⟨u, hu, hcomp⟩ := SelectivelySequentiallyPseudocompactSpace.extend_choice hn hφ
    (v := f ∘ g) he
  obtain ⟨x, hx⟩ := hz.1.1
  refine ⟨u, hu, x, φ, hφ, ?_⟩
  rw [hcomp]
  exact (ht x hx).comp (tendsto_atTop_mono hg tendsto_id)

end TopologyByExample.CountablyManyRegularOpenSets
