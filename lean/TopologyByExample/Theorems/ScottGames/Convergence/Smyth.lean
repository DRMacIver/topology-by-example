/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Convergence.Games
public import TopologyByExample.Theorems.DomainQuasiSmythMetric
public import TopologyByExample.Theorems.DomainQuasiSmyth
public import TopologyByExample.Theorems.QuasiForward

/-!
# Countable tightness in the Smyth powerdomain

On a locally compact space, use the compact saturated neighbourhoods
of each compact set to read its outer character from tightness. In the
double arrow example, even sequentiality fails to pass to the powerdomain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Convergence

open SmythPowerdomain

section General

variable {X : Type} [TopologicalSpace X]

/-- Tightness is only needed at one point, for one particular family. -/
theorem outer_of_tight [LocallyCompactSpace X] (K : Set X) (hk : IsCompact K)
    (ht : CountablyTightSpace (SmythPowerdomain X)) : (𝓝ˢ K).IsCountablyGenerated := by
  rcases K.eq_empty_or_nonempty with rfl | hn
  · rw [nhdsSet_empty]; infer_instance
  let p : SmythPowerdomain X :=
    ⟨saturation K, hn.mono (subset_saturation _), IsCompact.saturation hk, isSaturated_saturation _⟩
  let A := {L : SmythPowerdomain X | L.val ∈ 𝓝ˢ K}
  have hc : p ∈ closure A := by
    refine mem_closure_iff.mpr fun V ho hp ↦ ?_
    obtain ⟨U, hu, he, hs⟩ := exists_box_subset ho hp
    have hku : K ⊆ U := (subset_saturation _).trans he
    obtain ⟨L, hl, hi, he'⟩ := exists_compact_between hk hu hku
    have hl' : L.Nonempty := hn.mono (hi.trans interior_subset)
    let q : SmythPowerdomain X := ⟨saturation L, hl'.mono (subset_saturation _),
      IsCompact.saturation hl, isSaturated_saturation _⟩
    exact ⟨q, hs (show saturation L ⊆ U from fun _ hy ↦ hy U ⟨hu, he'⟩),
      mem_nhdsSet.mpr ⟨_, interior_subset.trans (subset_saturation _), isOpen_interior, hi⟩⟩
  obtain ⟨D, hd, hD, hg⟩ := ht.out _ _ hc
  have := hD.to_subtype
  suffices (𝓝ˢ K).HasBasis (fun _ : D ↦ True) (fun L ↦ L.val.val) from
    this.isCountablyGenerated
  rw [hasBasis_iff]
  refine fun V ↦ ⟨fun hv ↦ ?_, fun ⟨L, _, he⟩ ↦ mem_of_superset (hd L.property) he⟩
  obtain ⟨U, he, ho, h⟩ := mem_nhdsSet.mp hv
  have hp : p ∈ box U := fun _ hy ↦ hy U ⟨ho, h⟩
  obtain ⟨L, hl, hm⟩ := mem_closure_iff.mp hg _ (isOpen_box ho) hp
  exact ⟨⟨L, hm⟩, trivial, (show L.val ⊆ U from hl).trans he⟩

theorem smyth_of_outer
    (h : ∀ K : Set X, IsCompact K → (𝓝ˢ K).IsCountablyGenerated) :
    FirstCountableTopology (SmythPowerdomain X) := by
  constructor
  intro L
  have := h L.val L.isCompact
  obtain ⟨B, hb⟩ := (𝓝ˢ L.val).exists_antitone_basis
  choose V hv ho he using fun n ↦ mem_nhdsSet.mp (hb.mem n)
  suffices (𝓝 L).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ box (V n)) from
    this.isCountablyGenerated
  rw [hasBasis_iff]
  refine fun G ↦ ⟨fun hg ↦ ?_, fun ⟨n, _, hs⟩ ↦ mem_of_superset
    ((isOpen_box (ho n)).mem_nhds (show L ∈ box (V n) from he n)) hs⟩
  obtain ⟨D, hd, hop, hl⟩ := mem_nhds_iff.mp hg
  obtain ⟨U, hu, hU, hs⟩ := exists_box_subset hop hl
  obtain ⟨n, -, hn⟩ := hb.toHasBasis.mem_iff.mp (mem_nhdsSet.mpr ⟨U, Subset.rfl, hu, hU⟩)
  exact ⟨n, trivial, fun q hq ↦ hd (hs (show q.val ⊆ U from
    (show q.val ⊆ V n from hq).trans ((hv n).trans hn)))⟩

theorem smyth_iff [LocallyCompactSpace X] :
    CountablyTightSpace (SmythPowerdomain X) ↔
      ∀ K : Set X, IsCompact K → (𝓝ˢ K).IsCountablyGenerated := by
  refine ⟨fun ht K hk ↦ outer_of_tight K hk ht, fun h ↦ ?_⟩
  have := smyth_of_outer h
  exact CompactHausdorff.sequential_countablyTight

theorem smyth_first [LocallyCompactSpace X] :
    SequentialSpace (SmythPowerdomain X) ↔ FirstCountableTopology (SmythPowerdomain X) := by
  refine ⟨fun _ ↦ smyth_of_outer (smyth_iff.mp CompactHausdorff.sequential_countablyTight),
    fun _ ↦ inferInstance⟩

theorem first_of_smyth [LocallyCompactSpace X] [CountablyTightSpace (SmythPowerdomain X)] :
    FirstCountableTopology X := by
  constructor
  intro x
  rw [← nhdsSet_singleton]
  exact outer_of_tight _ isCompact_singleton inferInstance

theorem smyth_iff_games [ScottTopologySpace X] [DSpace X] [PrespectralSpace X]
    [LocallyCompactSpace X] :
    CountablyTightSpace (SmythPowerdomain X) ↔ CompactTargets X :=
  smyth_iff.trans (forall_congr' fun _ ↦ forall_congr' fun hk ↦ (around_iff hk).symm)

end General

namespace Split

open ScottSequences.Split

theorem smyth_game : ConvergentlyStronglyChoquetSpace (SmythPowerdomain Pair) :=
  SmythPowerdomain.convergentlyStronglyChoquet game

theorem smyth_not_tight : ¬CountablyTightSpace (SmythPowerdomain Pair) := by
  have := cSpace
  have := dcpo
  have : LocallyCompactSpace Pair := locallyCompactSpace_of_cSpace
  exact fun ht ↦ no_outer (outer_of_tight _ compact_K ht)

theorem smyth_not_sequential : ¬SequentialSpace (SmythPowerdomain Pair) :=
  fun _ ↦ smyth_not_tight CompactHausdorff.sequential_countablyTight

theorem not_quasi : ¬QuasiMetrizableSpace Pair := by
  intro h
  have := QuasiMetrizableSpace.firstCountable (SmythPowerdomain.quasiMetrizable h)
  exact smyth_not_sequential inferInstance

end Split

end TopologyByExample.ScottGame.Convergence
