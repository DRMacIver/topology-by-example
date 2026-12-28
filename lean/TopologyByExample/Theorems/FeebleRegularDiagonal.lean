/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularGDeltaSequences
public import TopologyByExample.Theorems.CompactTraceMcArthur
public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.GridProperties

/-!
# Feeble compactness and regular diagonal tests

In a semiregular feebly compact space, countably many closed tests
isolating a point give a local base. If the tests isolate the diagonal,
the moving sections argument also gives regularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem shrink [SemiregularSpace X] (hf : FeeblyCompactSpace X) {x : X}
    (W : ℕ → Set X) (ha : Antitone W) (ho : ∀ n, IsOpen (W n))
    (he : ∀ y, (∀ n, y ∈ closure (W n)) → y = x)
    {S : Set X} (hs : S ∈ 𝓝 x) : ∃ n, W n ⊆ S := by
  obtain ⟨U, hu, hxu, hus⟩ := SemiregularSpace.isTopologicalBasis.mem_nhds_iff.mp hs
  have huo := SemiregularSpace.isTopologicalBasis.isOpen hu
  let V (n : ℕ) := W n \ closure U
  by_contra hn
  have hv (n) : (V n).Nonempty := by
    by_contra h
    have hw : W n ⊆ closure U := fun y hy ↦ by_contra fun hh ↦ h ⟨y, hy, hh⟩
    exact hn ⟨n, (interior_maximal hw (ho n)).trans
      ((show interior (closure U) = U from hu).subset.trans hus)⟩
  obtain ⟨y, hy⟩ := hf V (fun n ↦ (ho n).sdiff isClosed_closure) hv
  have hyx : y = x := by
    apply he
    intro n
    refine mem_closure_iff_nhds.mpr fun A hA ↦ ?_
    obtain ⟨m, hm, z, hz, hz'⟩ := frequently_atTop.mp (hy A hA) n
    exact ⟨z, hz, ha hm hz'.1⟩
  subst y
  obtain ⟨_, _, hz, _, hz'⟩ := (hy U (huo.mem_nhds hxu)).exists
  exact hz' (subset_closure hz)

/-- In a semiregular feebly compact space a countable family of closed
neighbourhoods isolating a point gives a countable local base. -/
theorem CountableClosedPseudocharacter.firstCountable [SemiregularSpace X]
    (hf : FeeblyCompactSpace X) (h : CountableClosedPseudocharacter X) :
    FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨W, ha, ho, he⟩ := h.exists_antitone x
  have hh (y) (hy : ∀ n, y ∈ closure (W n)) : y = x := he.subset (mem_iInter.mpr hy)
  refine HasBasis.isCountablyGenerated (p := fun _ ↦ True) (s := W) ⟨fun S ↦ ⟨?_, ?_⟩⟩
  · intro hs
    obtain ⟨n, hn⟩ := shrink hf W ha (fun i ↦ (ho i).1) hh hs
    exact ⟨n, trivial, hn⟩
  rintro ⟨n, _, hn⟩
  exact mem_of_superset ((ho n).1.mem_nhds (ho n).2) hn

namespace RegularGDeltaDiagonal

open RegularDiagonals

/-- Enumerate a regular diagonal as a sequence of open tests. -/
theorem exists_tests (h : RegularGDeltaDiagonal X) : Nonempty (Tests X) := by
  obtain ⟨U, hu, he⟩ := IsRegularGDelta.sequence h
  exact ⟨⟨U, fun n ↦ (hu n).1, fun n ↦ (hu n).2, he⟩⟩

private theorem regular [SemiregularSpace X] (hf : FeeblyCompactSpace X) (D : Tests X) :
    RegularSpace X := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x S hs ↦ ?_
  obtain ⟨U, hu, hxu, hus⟩ := SemiregularSpace.isTopologicalBasis.mem_nhds_iff.mp hs
  have huo := SemiregularSpace.isTopologicalBasis.isOpen hu
  have hanti : Antitone (fun n ↦ D.vertical n x) := fun _ _ h _ hp ↦ D.initial_anti h hp
  have hex (y) (hy : ∀ n, y ∈ closure (D.vertical n x)) : y = x := by
    have hh : (x, y) ∈ ⋂ n, closure (D.test n) := by
      refine mem_iInter.mpr fun n ↦ ?_
      have hsub : D.vertical n x ⊆ (fun z ↦ (x, z)) ⁻¹' D.test n :=
        fun z hz ↦ mem_iInter₂.mp hz n (mem_Iic.mpr le_rfl)
      exact closure_minimal (hsub.trans (preimage_mono subset_closure))
        (isClosed_closure.preimage (continuous_const.prodMk continuous_id)) (hy n)
    exact (mem_diagonal_iff.mp (D.exact.subset hh)).symm
  by_contra hn
  have bad (n) : ∃ y ∈ D.vertical n x, (D.vertical n y \ closure U).Nonempty := by
    obtain ⟨z, hz, hzu⟩ := Set.not_subset.mp (show ¬ closure (D.vertical n x) ⊆ U from
      fun ht ↦ hn ⟨_, mem_of_superset (D.mem_vertical n x) subset_closure,
        isClosed_closure, ht.trans hus⟩)
    obtain ⟨A, B, ha, hb, hza, hzb, hab⟩ := isOpen_prod_iff.mp (D.open_initial n) z z
      (D.contains_initial n rfl)
    obtain ⟨y, hya, hy⟩ := mem_closure_iff.mp hz A ha hza
    obtain ⟨w, hwb, hw⟩ := Set.not_subset.mp (show ¬ B ⊆ closure U from fun h ↦ hzu
      ((show interior (closure U) = U from hu).subset (interior_maximal h hb hzb)))
    exact ⟨y, hy, w, hab ⟨hya, hwb⟩, hw⟩
  choose y hy hne using bad
  have hlim : Tendsto y atTop (𝓝 x) := by
    refine tendsto_def.mpr fun A ha ↦ ?_
    obtain ⟨n, hn⟩ := shrink hf _ hanti (fun m ↦ D.open_vertical m x) hex ha
    exact eventually_atTop.mpr ⟨n, fun m hm ↦ hn (hanti hm (hy m))⟩
  obtain ⟨_, _, hw, _, hwu⟩ := (D.cluster hf hlim _
    (fun n ↦ (D.open_vertical n _).sdiff isClosed_closure) hne
    (fun _ _ h ↦ h.1) U (huo.mem_nhds hxu)).exists
  exact hwu (subset_closure hw)

/-- McArthur's theorem applies to semiregular feebly compact spaces. -/
theorem compact_of_semiregular [SemiregularSpace X] (hf : FeeblyCompactSpace X)
    (h : RegularGDeltaDiagonal X) : CompactSpace X := by
  obtain ⟨D⟩ := h.exists_tests
  have := regular hf D
  exact (D.compact_metrizable hf).1

end RegularGDeltaDiagonal

end TopologyByExample
