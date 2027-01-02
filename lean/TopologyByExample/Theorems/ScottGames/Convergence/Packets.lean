/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Convergence.Equivalences
public import TopologyByExample.Theorems.ScottGames.WAnchors.Profiles
public import TopologyByExample.Theorems.ScottGames.SeqPacket.Game
public import TopologyByExample.Theorems.ScottGames.SeqPacket.Bisequential

/-!
# Four nonsober rows without an additional hypothesis

Use the full packets of the ZFC construction, adjoining a least point
or an isolated greatest point as in WAnchors.Profiles. The point game
still fails in each extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Convergence.PacketRows

open WAnchors WAnchors.Profiles PacketScott SeqPacket BranchHedgehog

variable {B : Type} [TopologicalSpace B]
theorem noncompact : ¬CompactSpace Space := by
  intro hc
  let U (s : ℚ) := {x : Space | s < x.ht}
  have hU : univ ⊆ ⋃ s, U s := by
    intro x _
    obtain ⟨s, hs⟩ := exists_lt x.ht
    exact mem_iUnion.mpr ⟨s, hs⟩
  have hd : Directed (· ⊆ ·) U :=
    fun i j ↦ ⟨min i j, fun _ h ↦ (min_le_left i j).trans_lt h,
      fun _ h ↦ (min_le_right i j).trans_lt h⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_directed_cover U (fun t ↦ open_height t) hU hd
  exact lt_irrefl s (hs (mem_univ (peak grid s)))

/-- The hypotheses needed for the four non-sober rows and the W bit. -/
def Row (B : Type) [TopologicalSpace B] (compact baire : Prop) :=
  DSpace B ∧ ScottTopologySpace B ∧ LocallyCompactSpace B ∧ FrechetUrysohnSpace B ∧
    ¬WSpace B ∧ ¬SoberSpace B ∧ (CompactSpace B ↔ compact) ∧ (BaireSpace B ↔ baire)

theorem capped {c b : Prop} (h : Row B c b) : Row (Cap B) c True := by
  obtain ⟨hs, ht, hl, hf, hw, hn, hc, _⟩ := h
  have : T0Space B := DSpace.t0
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance,
    fun _ ↦ hw (WSpace.of_inducing most_embedding.isInducing), most_nonsober hn,
    most_compact.trans hc, iff_true_intro most_baire⟩

theorem packets : Row Space False False :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, Game.not_w, not_sober grid,
    iff_false_intro noncompact, iff_false_intro (not_baire grid)⟩

theorem rooted : Row (WithLeast Space) True False :=
  ⟨inferInstance, inferInstance, Add.lc_open fun _ ↦ isOpen_univ, inferInstance,
    fun _ ↦ Game.not_w (WSpace.of_inducing least_embedding.isInducing),
    least_nonsober (not_sober grid), iff_true_intro least_compact,
    iff_false_intro (least_nonbaire (not_baire grid))⟩

theorem four :
    Row Space False False ∧ Row (Cap Space) False True ∧
      Row (WithLeast Space) True False ∧ Row (Cap (WithLeast Space)) True True :=
  ⟨packets, capped packets, rooted, capped rooted⟩

theorem Row.biseq {c b : Prop} (h : Row B c b) : Bisequential B := by
  obtain ⟨_, _, _, _, _⟩ := h
  have := coreCompactSpace_of_locallyCompactSpace (X := B)
  have : CountablyTightSpace B := CompactHausdorff.sequential_countablyTight
  exact Convergence.bisequential

end TopologyByExample.ScottGame.Convergence.PacketRows
