/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedInterval
public import TopologyByExample.Spaces.SharedContraction
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PiBases
public import Mathlib.Topology.Compactification.StoneCech
import TopologyByExample.Theorems.DenseInjectiveSequence
import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# Density and local π-bases for a shared interval

An interval chosen at each point meets all its neighbourhoods. Its countable
π-base is enough there. Taking the space of ultrafilters on the reals for
the original subspace gives a semiregular space of cardinality greater than
`2 ^ 𝔠`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.SharedInterval

open Space

variable {K : Type} [TopologicalSpace K] {D : Set K}

private theorem meeting (x : Space D) :
    ∃ i : Option D, ∀ U : Set (Space D), IsOpen U → x ∈ U → (strip i ⁻¹' U).Nonempty := by
  cases x with
  | old x =>
    exact ⟨none, fun _ hu hx ↦ ⟨0, specializes_iff_forall_open.mp (common D 0 x) _ hu hx⟩⟩
  | strip i t => exact ⟨i, fun _ _ hx ↦ ⟨t, hx⟩⟩

/-- A countable π-base of one strip refines every neighbourhood of the chosen point. -/
theorem piCharacter (D : Set K) : CountablePiCharacter (Space D) := by
  constructor
  intro x
  obtain ⟨i, hi⟩ := meeting x
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := (CountablePiWeight.of_second (X := unitInterval)).out
  refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.image (strip i))⟩
  · rintro _ ⟨b, hbb, rfl⟩
    exact ⟨(stripEmbedding i).isOpenMap _ (hb b hbb).1, (hb b hbb).2.image _⟩
  · intro U hu hx
    obtain ⟨b, hbb, hs⟩ :=
      hr _ (hu.preimage (stripEmbedding i).continuous) (hi U hu hx)
    exact ⟨_, mem_image_of_mem _ hbb, image_subset_iff.mpr hs⟩

/-- An open singleton would induce an open singleton in a unit interval. -/
theorem noIsolated (D : Set K) : ¬HasIsolatedPoint (Space D) := by
  rintro ⟨x, hx⟩
  obtain ⟨i, hi⟩ := meeting x
  obtain ⟨t, ht⟩ := hi _ hx rfl
  have he : strip i ⁻¹' {x} = ({t} : Set unitInterval) := by
    rw [← show strip i t = x from ht]
    ext u
    exact (stripEmbedding i).injective.eq_iff
  exact not_isOpen_singleton_of_preconnected t (he ▸ hx.preimage (stripEmbedding i).continuous)

/-- All strips together form a dense set of size at most the continuum if the private
indices number at most the continuum. -/
theorem density (h : #D ≤ 𝔠) : Cardinals.density (Space D) ≤ 𝔠 := by
  let f : Option D × unitInterval → Space D := fun z ↦ strip z.1 z.2
  refine (Cardinals.density_le_iff aleph0_le_continuum).mpr
    ⟨range f, ?_, mk_range_le.trans ?_⟩
  · intro x
    obtain ⟨i, hi⟩ := meeting x
    apply mem_closure_iff.mpr
    intro U hu hx
    obtain ⟨t, ht⟩ := hi U hu hx
    exact ⟨f (i, t), ht, mem_range_self _⟩
  · rw [mk_prod, lift_id, lift_id, mk_option, mk_unitInterval]
    have hi : #D + 1 ≤ 𝔠 := (add_le_add h le_rfl).trans_eq (add_one_eq aleph0_le_continuum)
    exact (mul_le_mul' hi le_rfl).trans_eq continuum_mul_self

/-- The shared interval construction on the space of ultrafilters on the reals,
with private intervals at the principal ultrafilters. -/
abbrev Ultra := Space (range (pure : ℝ → Ultrafilter ℝ))

namespace Ultra

/-- The copy carried by the old ultrafilters is still embedded. -/
theorem containsBetaNat : ContainsBetaNat Ultra := by
  obtain ⟨f, hf⟩ := StoneCechUncountable.containsBetaNat.out
  exact ⟨⟨old ∘ f, (oldEmbedding _).isEmbedding.comp hf⟩⟩

/-- The common interval connects all old points in each basic neighbourhood. -/
theorem locallyConnected : LocallyConnectedSpace Ultra := SharedInterval.locallyConnected _

/-- Collapse the private intervals and then contract to the common one. -/
theorem contractible : ContractibleSpace Ultra := SharedInterval.contractible _

/-- The original ultrafilter space is Hausdorff. The additional strips preserve T₀. -/
theorem t0 : T0Space Ultra := SharedInterval.t0 _

/-- Principal ultrafilters form a dense subset of the compact Hausdorff base. -/
theorem semiregular : SemiregularSpace Ultra := SharedInterval.semiregular denseRange_pure

/-- Each point has a countable local π-base inside a single strip. -/
theorem piCharacter : CountablePiCharacter Ultra := SharedInterval.piCharacter _

/-- No singleton is open. -/
theorem noIsolated : ¬HasIsolatedPoint Ultra := SharedInterval.noIsolated _

/-- The continuum many private strips and the common strip have dense union. -/
theorem density : Cardinals.density Ultra ≤ 𝔠 :=
  SharedInterval.density (mk_range_le.trans_eq mk_real)

/-- The old points alone outnumber the subsets of the reals. -/
theorem not_small : ¬(#Ultra ≤ 2 ^ 𝔠) := by
  intro h
  have hu : #(Ultrafilter ℝ) ≤ 2 ^ 𝔠 :=
    (mk_le_of_injective (oldEmbedding (range (pure : ℝ → Ultrafilter ℝ))).injective).trans h
  rw [mk_ultrafilter_of_infinite, mk_real] at hu
  exact (Cardinal.cantor _).not_ge hu

end Ultra

end TopologyByExample.SharedInterval
