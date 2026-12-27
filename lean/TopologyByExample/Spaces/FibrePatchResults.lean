/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchMarkers
public import TopologyByExample.Spaces.FibrePatchEscape
public import TopologyByExample.Spaces.FibrePatchClassificationTests
public import TopologyByExample.Spaces.FibrePatchCounterexample

/-!
# Local coordinates and the two scheduled carriers

The patch equations, coordinate bases and the two choices of carrier
are collected here for labelled Cantor patches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Topology TopologicalSpace

variable {Y : Type} [TopologicalSpace Y]

/-- Both coordinates are continuous, and every patch embeds as a compactum in the code space. -/
theorem System.coordinates [T2Space Y] (M : System Y) :
    T2Space M.Space ∧ Continuous M.code ∧ Continuous M.label ∧
    ∀ a : Point Y, (𝓝 (M.point a)).HasBasis (fun _ ↦ True) (M.cut a) ∧
      IsClosedEmbedding (fun x : M.sheet a ↦ M.code x.val) ∧ IsCompact (M.sheet a) ∧
      IsClopen (M.sheet a) ∧ ∀ n, IsClopen (M.cut a n) :=
  ⟨inferInstance, M.continuous_code, M.continuous_label, fun a ↦
    ⟨M.basis a, M.sheet_embedding a, M.sheet_compact a, M.sheet_clopen a,
      fun n ↦ ⟨(M.cut_compact a n).isClosed, M.open_cut a n⟩⟩⟩

/-- Assemble a system by restricting earlier patches to small clopen blocks. -/
theorem Forest.construct [FirstCountableTopology Y] (T : Forest Y) :
    ∃ M : System Y,
      (∀ x : Point Y, T.branch x = none → M.patch x = {x}) ∧
      ∀ (x : Point Y) (q : Branch Y), T.branch x = some q →
        M.patch x = insert x
          (⋃ n, M.patch (q.child n) ∩ Prod.fst ⁻¹' q.block x n (M.patch (q.child n))) :=
  ⟨T.system, fun _ h ↦ T.singleton h, fun _ _ h ↦ T.decompose h⟩

/-- The two carriers share the same ambient system and the same discrete markers. -/
theorem realisations (Y : Type) [TopologicalSpace Y] [FirstCountableTopology Y] [Countable Y]
    [Nontrivial Y] :
    (sampled Y).system.Rich ∧ (sampled Y).Sampled ∧ (sampled Y).LargeSample ∧
      (whole Y).system.Rich ∧ (whole Y).ManyIsolated ∧ (whole Y).LargeSample :=
  ⟨scheduled_rich Y, sampled_sample Y, sampled_large Y,
    scheduled_rich Y, whole_many Y, whole_large Y⟩

end TopologyByExample.FibrePatches
