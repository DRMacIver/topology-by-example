/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThickFan
public import TopologyByExample.Spaces.SparseTwin003

/-!
# Sequential closedness of the row limits of an ultrafilter fan

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ThickFan

open SingleUltrafilter

/-- For a free ultrafilter the row limits are sequentially closed but omit the apex
which lies in their closure. -/
theorem not_sequential {F : Ultrafilter ℕ} (hf : F.toFilter ≤ cofinite) :
    ¬ SequentialSpace (ThickFan F.toFilter) := by
  intro _
  have : TotallySeparatedSpace (SingleUltrafilter F) := totallySeparatedSpace hf
  have : AnticompactSpace (SingleUltrafilter F) := anticompactSpace
  let S := range (limit (F := F.toFilter))
  have hs : IsSeqClosed S := by
    intro u y hu ht
    choose g hg using hu
    cases y with
    | limit n => exact mem_range_self n
    | dot n m =>
      obtain ⟨k, hk⟩ := (ht.eventually ((clopen_dot n m).isOpen.mem_nhds rfl)).exists
      have he : u k = dot n m := hk
      cases (hg k).trans he
    | apex =>
      have hlim : Tendsto (nat F ∘ g) atTop (𝓝 (point F)) := by
        refine tendsto_nhds.mpr fun U ho hp ↦ ?_
        let V : Set (ThickFan F.toFilter) := {x | match x with
          | apex | dot _ _ => True
          | limit n => nat F n ∈ U}
        have hv : IsOpen V := ⟨fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
          fun _ ↦ ⟨Eventually.of_forall fun _ _ ↦ trivial, SingleUltrafilter.isOpen_iff.mp ho hp⟩⟩
        exact (ht.eventually (hv.mem_nhds (show apex ∈ V from trivial))).mono
          fun k hk ↦ show limit (g k) ∈ V from (hg k).symm ▸ hk
      obtain ⟨k, hk⟩ :=
        (AnticompactSpace.sequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hlim).exists
      exact (nat_ne_point _ hk).elim
  have ha : apex ∈ Sᶜ := by simp [S]
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (hs.isClosed.isOpen_compl.2 ha).2
  exact hn (mem_range_self n)

end TopologyByExample.ThickFan
