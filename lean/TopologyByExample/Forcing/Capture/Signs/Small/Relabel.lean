/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Initial
public import TopologyByExample.Forcing.Capture.Signs.Small.Tagged

/-!
# Measurability of the label assignment

For each input array there is a single measurable function giving the
canonical label of its germ at all parameter values. Its computation only
uses comparison data for that array and its predecessors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices Partition

variable {A E P U r w c f g h x y z t v k a d η : ZFSet.{u}}

/-- Testing whether the array supplies a new label. -/
def Candidate (S A E r w c k f g x z : ZFSet.{u}) : Prop :=
  ∃ y ∈ S, y ∈ apply c g ∧ same E f g x y ∧ ¬ Earlier S A E r (apply r g) f x ∧
    z = variableAt k r w g y

namespace Catalogue

variable (C : Catalogue V S X B A E P r w c)

include C

/-- One earlier array gives a measurable test. -/
theorem candidate (F : Frame V S X B) (hs : Stored V S B)
    (hk : k ∈ S) (hf : f ∈ A) (hg : g ∈ A) :
    Binary S B (Candidate S A E r w c k f g) := by
  have a := F.alg
  have hn := (C.picks hg).mem
  have hi := F.vertex (C.vertex hg)
  unfold Candidate variableAt
  trace_def a [C.meas a hf hg, C.earlier hs a hf (C.rank hg)]

/-- Choosing among these arrays is measurable. -/
theorem fresh (F : Frame V S X B) (hs : Stored V S B)
    (hk : k ∈ S) (hf : f ∈ A) : Binary S B (Fresh S A E r w c k f) := by
  have ha := C.arrays
  have he := C.comparisons
  have hr := C.ranks
  have hw := C.vertices
  have hc := C.choices
  have hS := hs.domain
  have hkv := trans hS hk
  have hfv := trans ha hf
  have hd : Definable3 V (Candidate S A E r w c k f) := by
    unfold Candidate Earlier same row variableAt
    zfdef [def_app, app_mem]
  have hη := C.rank hf
  have hηv := trans aleph1In_mem hη
  have hsub : insert (apply r f) (apply r f) ⊆ aleph1In V := by
    intro y hy
    rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
    · exact hη
    exact isOrdinal_aleph1In.isTransitive _ hη hy
  have hp := initial_binary hs F.alg ha hr C.index (insert_mem hηv hηv) hsub
    (isCountableIn_insert hηv hηv (isCountableIn_of_mem_aleph1In hη)) hd
    (fun _ hg ↦ C.candidate F hs hk hf hg)
  refine Read.of_iff F.alg.toDomain hp fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨g, hg, -, y, hy, h, he, hn, eq⟩
    exact ⟨g, hg, y, hy, ⟨hg, h, he, hn⟩, eq⟩
  · rintro ⟨g, hg, y, hy, h, eq⟩
    exact ⟨g, hg, C.below h hf (hρ 0), y, hy, h.2.1, h.2.2.1, h.2.2.2, eq⟩

/-- The full label graph, including constant germs. -/
theorem graph_test (F : Frame V S X B) (hs : Stored V S B) (hk : k ∈ S) (hf : f ∈ A) :
    Binary S B (Tagged S A E P r w c k f) := by
  have a := F.alg
  unfold Tagged
  trace_def a [C.scalar a hf, C.fresh F hs hk hf]

end Catalogue

end Germ

end TopologyByExample.Forcing.CaptureSmall
