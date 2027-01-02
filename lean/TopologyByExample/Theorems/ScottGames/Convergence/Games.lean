/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Convergence.Intervals
public import TopologyByExample.Theorems.ScottGames.Expanded.Choquet
public import TopologyByExample.Theorems.DomainQuasiCompactOpen
import all TopologyByExample.Theorems.PointGames

/-!
# The two games at the diagonal

The first-countable space has convergent strong Choquet play, yet no
neighbourhood strategy wins around its compact diagonal. Adjoining a point
below this set gives a strongly Fréchet space failing both games.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Convergence

open WAnchors WAnchors.Add

section

variable {X : Type} [TopologicalSpace X] {K : Set X}

/-- The player may be forced to draw the nth reply from an arbitrary nth row. -/
theorem strict_at {x : X} (h : Batches.PointWin x) (A : ℕ → Set X)
    (hx : ∀ n, x ∈ closure (A n)) :
    ∃ a : ℕ → X, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 x) := by
  obtain ⟨U, hu, hw⟩ := h
  obtain ⟨s, hs⟩ := WSpace.play (fun n t ↦ U n t ∩ A n) fun n t ↦
    mem_closure_iff_nhds.mp (hx n) _ (hu n t)
  exact ⟨s, fun n ↦ (hs n).2, hw _ fun n ↦ (hs n).1⟩

theorem around_of_outer (h : (𝓝ˢ K).IsCountablyGenerated) : WinsAround K := by
  obtain ⟨B, hb⟩ := (𝓝ˢ K).exists_antitone_basis
  choose V hv ho he using fun n ↦ mem_nhdsSet.mp (hb.mem n)
  refine ⟨fun n _ ↦ V n, fun n _ ↦ ⟨ho n, he n⟩, fun z hz U hu hs ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hb.toHasBasis.mem_iff.mp (mem_nhdsSet.mpr ⟨U, Subset.rfl, hu, hs⟩)
  exact (eventually_ge_atTop n).mono fun m hm ↦ hn (hb.antitone hm (hv _ (hz m)))

theorem around_iff [DSpace X] [ScottTopologySpace X] [PrespectralSpace X] (hk : IsCompact K) :
    WinsAround K ↔ (𝓝ˢ K).IsCountablyGenerated :=
  ⟨outer_of_around hk, around_of_outer⟩

end

namespace Split

open ScottSequences.Split

theorem game : ConvergentlyStronglyChoquetSpace Pair := by
  have := dcpo
  have := scott
  have := first
  have := prespectral
  exact ConvergentlyStronglyChoquetSpace.of_compactOpenBasis

theorem loses : ¬Batches.PointWin root := by
  obtain ⟨A, h, he⟩ := no_transversal
  exact fun hw ↦ he (strict_at hw _ h)

theorem no_around : ¬WinsAround K := by
  intro h
  apply loses
  obtain ⟨u, hu, he⟩ := win_atom (Q := fun _ : Unit ↦ K) (i := ()) h
  exact ⟨u, fun n j ↦ (hu n j).1.mem_nhds (singleton_subset_iff.mp (hu n j).2),
    fun z hz ↦ tendsto_nhds.mpr fun V hv hd ↦ he z hz V hv (singleton_subset_iff.mpr hd)⟩

theorem no_outer : ¬(𝓝ˢ K).IsCountablyGenerated :=
  fun h ↦ no_around (around_of_outer h)

theorem no_win : ¬WSpace Space := fun h ↦ loses (h.out _)

theorem not_first : ¬FirstCountableTopology Space := fun _ ↦ no_win WSpace.of_first

theorem tight : CountablyTightSpace Space := by
  have := first
  exact CompactHausdorff.sequential_countablyTight

theorem strong : StronglyFrechetUrysohn Space := by
  have := dcpo
  have := scott
  have := prespectral
  have := prespectral_cone compact_K
  have := tight
  exact strong_scott

theorem no_game : ¬ConvergentlyStronglyChoquetSpace Space := by
  have := tight
  exact fun h ↦ not_first h.first_of_tight

/-- A compact coherent sober counterexample in ZFC. -/
theorem counterexample :
    DSpace Space ∧ ScottTopologySpace Space ∧ SoberSpace Space ∧
    CompactSpace Space ∧ CoherentSpace Space ∧ LocallyCompactSpace Space ∧
    PrespectralSpace Space ∧ StronglyFrechetUrysohn Space ∧
    ¬StrictlyFrechetUrysohn Space ∧ ¬WSpace Space ∧ ¬FirstCountableTopology Space ∧
    ¬ConvergentlyStronglyChoquetSpace Space := by
  have := dcpo
  have := scott
  have := prespectral
  have := prespectral_cone compact_K
  have := coherent
  have := compact
  refine ⟨inferInstance, inferInstance, SecondScott.soberSpace_of_compactOpenBasis,
    compact_cone, coherent_cone compact_K, ?_, inferInstance, strong, not_strict,
    no_win, not_first, no_game⟩
  exact Add.locallyCompact (fun _ ↦ compact_K)

end Split

end TopologyByExample.ScottGame.Convergence
