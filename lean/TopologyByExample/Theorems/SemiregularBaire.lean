/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Dense isolated points in countable semiregular spaces

Semiregularity allows a nonempty open set with no isolated points to be
shrunk so that its closure misses a prescribed point. Iterating this inside
a compact neighbourhood rules out such open sets in countable T₁ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X] [hX : SemiregularSpace X]

private theorem shrink_avoiding_point {U : Set X} (ho : IsOpen U) (hne : U.Nonempty)
    (hn : ∀ x ∈ U, ¬IsOpen ({x} : Set X)) (y : X) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∧ y ∉ closure V := by
  have hex : ¬U ⊆ {y} := by
    intro hu
    obtain ⟨x, hx⟩ := hne
    have he : x = y := hu hx
    subst x
    exact hn y hx ((Subset.antisymm hu (singleton_subset_iff.mpr hx)) ▸ ho)
  obtain ⟨z, hz, hzy⟩ := not_subset.mp hex
  obtain ⟨R, hr, hy, hs⟩ := (semiregularSpace_iff_isRegularOpen.mp hX).exists_subset_of_mem_open
    (a := y) (show y ∈ ({z}ᶜ : Set X) from Ne.symm hzy) isOpen_compl_singleton
  have hR : IsRegularOpen R := hr
  refine ⟨U \ closure R, ho.sdiff isClosed_closure, ?_, sdiff_subset, fun he ↦ ?_⟩
  · apply not_subset.mp
    intro h
    have hi := interior_maximal h ho hz
    rw [isRegularOpen_iff.mp hR] at hi
    exact hs hi rfl
  obtain ⟨w, hw, _, hw'⟩ := mem_closure_iff.mp he R hR.isOpen hy
  exact hw' (subset_closure hw)

variable [Countable X] [WeaklyLocallyCompactSpace X]

/-- Isolated points are dense in countable weakly locally compact semiregular T₁ spaces. -/
theorem dense_isolated_of_countable_semiregular_weaklyLocallyCompact :
    Dense {x : X | IsOpen ({x} : Set X)} := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  by_contra hn
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds x
  obtain ⟨W, hw, hwo, hxw⟩ := mem_nhds_iff.mp (inter_mem (ho.mem_nhds hx) hm)
  let S := {V : Set X // IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∩ K}
  have step (n : ℕ) (V : S) : ∃ T : S, T.val ⊆ V.val ∧ e n ∉ closure T.val := by
    obtain ⟨T, ht, hne, hs, ha⟩ := shrink_avoiding_point V.property.1 V.property.2.1
      (fun z hz h ↦ hn ⟨z, (V.property.2.2 hz).1, h⟩) (e n)
    exact ⟨⟨T, ht, hne, hs.trans V.property.2.2⟩, hs, ha⟩
  choose f hf using step
  let V : ℕ → S := Nat.rec ⟨W, hwo, ⟨x, hxw⟩, hw⟩ f
  have ha : Antitone (fun n ↦ (V n).val) := antitone_nat_of_succ_le fun n ↦ (hf n (V n)).1
  have hfin (s : Finset ℕ) : (K ∩ ⋂ n ∈ s, closure (V n).val).Nonempty := by
    obtain ⟨y, hy⟩ := (V (s.sup id)).property.2.1
    exact ⟨y, ((V _).property.2.2 hy).2,
      mem_iInter₂.mpr fun n h ↦ subset_closure (ha (Finset.le_sup (f := id) h) hy)⟩
  obtain ⟨y, _, hy⟩ := hk.inter_iInter_nonempty (fun n ↦ closure (V n).val)
    (fun _ ↦ isClosed_closure) hfin
  obtain ⟨n, rfl⟩ := he y
  exact (hf n (V n)).2 (mem_iInter.mp hy (n + 1))

/-- Countable weakly locally compact semiregular T₁ spaces are Baire. -/
theorem baire_of_countable_semiregular_weaklyLocallyCompact : BaireSpace X where
  baire_property U _ hd := by
    apply (dense_isolated_of_countable_semiregular_weaklyLocallyCompact (X := X)).mono
    intro x hx
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨y, rfl, hy⟩ := dense_iff_inter_open.mp (hd n) {x} hx (singleton_nonempty x)
    exact hy

/-- With local connectedness every point is isolated. -/
theorem discrete_of_countable_semiregular_weaklyLocallyCompact_locallyConnected
    [LocallyConnectedSpace X] : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨V, ⟨ho, hx, hc⟩, _⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp univ_mem
  obtain ⟨y, hy, hi⟩ := dense_iff_inter_open.mp
    dense_isolated_of_countable_semiregular_weaklyLocallyCompact V ho hc.nonempty
  have he : x = y := hc.isPreconnected.subset_isClopen
    ⟨isClosed_singleton, hi⟩ ⟨y, hy, rfl⟩ hx
  exact he.symm ▸ (show IsOpen ({y} : Set X) from hi)

end TopologyByExample
