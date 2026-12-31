/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrefixLayers.Envelope
public import TopologyByExample.Theorems.PrefixLayers.Perfect

/-!
# Clopen separation by coding the tips and bounding the layers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

namespace Diagram

open Space

variable (d : Diagram I K)

variable [ZeroDimensionalSpace K] [CompactSpace K] [PerfectlyNormalSpace K]

theorem ultranormal (hb : Dominated I) (hc : d.Coding) : UltranormalSpace d.Space := by
  classical
  refine ⟨fun F G hf hg hd ↦ ?_⟩
  obtain ⟨P, hp⟩ := hc {i | tip i ∈ F}
  obtain ⟨V, hv, ht⟩ := d.envelope hb hg hf hd.symm
  obtain ⟨W, hw, hu⟩ := d.envelope hb hf hg hd
  let S (s : List Bool) := if s ∈ P then V s else (W s)ᶜ
  have hs (s) : IsClopen (S s) ∧ d.fibre s ⁻¹' F ⊆ S s ∧ S s ⊆ (d.fibre s ⁻¹' G)ᶜ := by
    by_cases h : s ∈ P
    · rw [show S s = V s from ite_eq_left h]
      exact hv s
    rw [show S s = (W s)ᶜ from ite_eq_right h]
    exact ⟨(hw s).1.compl, fun x hx h' ↦ (hw s).2.2 h' hx, compl_subset_compl.mpr (hw s).2.1⟩
  let U : Set d.Space := {z | match z with
    | tip i => tip i ∈ F
    | layer s x => x ∈ S s}
  have ho : IsOpen U := by
    refine d.open_iff.mpr ⟨fun s ↦ (hs s).1.isOpen, fun i hi ↦ ?_⟩
    filter_upwards [hp i, ht i (disjoint_left.mp hd hi)] with n hn h x hx
    change x ∈ S (d.key i n)
    rw [show S (d.key i n) = V (d.key i n) from ite_eq_left (hn.mpr hi)]
    exact h hx
  have hco : IsOpen Uᶜ := by
    refine d.open_iff.mpr ⟨fun s ↦ (hs s).1.isClosed.isOpen_compl, fun i hi ↦ ?_⟩
    filter_upwards [hp i, hu i hi] with n hn h x hx
    change x ∉ S (d.key i n)
    rw [show S (d.key i n) = (W (d.key i n))ᶜ from ite_eq_right (mt hn.mp hi)]
    exact fun hx' ↦ hx' (h hx)
  refine ⟨U, ⟨isOpen_compl_iff.mp hco, ho⟩, ?_, ?_⟩
  · rintro (i | ⟨s, x⟩) h
    · exact h
    exact (hs s).2.1 h
  rintro (i | ⟨s, x⟩) h
  · exact disjoint_left.mp hd.symm h
  exact fun hx ↦ (hs s).2.2 hx h

end Diagram

end

end TopologyByExample.PrefixLayers
