/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartLoops.Paths

/-!
# Gluing values across the two sides

Suppose chartwise values agree at the anchors and their equality
propagates along paths in individual overlaps. The earlier charts need
not contain a whole side individually. Subdivision over all earlier
charts is enough.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

namespace Cover

variable {X ι Y : Type} [TopologicalSpace X] [LinearOrder ι] [WellFoundedLT ι]
    (C : Cover X ι) (f : WithBot ι → X → Y)

/-- Agreement at the anchors determines agreement on all overlaps if
equality propagates along paths lying in two charts. -/
theorem glue (ha : ∀ i : ι, ∀ b, f i (C.anchor i b) = f ⊥ (C.anchor i b))
    (hp : ∀ i j, ∀ {x y} (p : Path x y), (∀ t, p t ∈ C.U i) →
      (∀ t, p t ∈ C.U j) → f i x = f j x → f i y = f j y) :
    ∃ a : X → Y, ∀ i z, z ∈ C.U i → f i z = a z := by
  have h (i : WithBot ι) :
      ∀ j, j < i → ∀ z, z ∈ C.U i → z ∈ C.U j → f i z = f j z := by
    induction i using (wellFounded_lt (α := WithBot ι)).induction with
    | h i ih =>
      have prev (j l : WithBot ι) (hj : j < i) (hl : l < i) (z : X)
          (hz : z ∈ C.U j) (hw : z ∈ C.U l) : f j z = f l z := by
        rcases lt_trichotomy l j with h | rfl | h
        · exact ih j hj l h z hz hw
        · rfl
        exact (ih l hl j h z hw hz).symm
      clear ih
      induction i using WithBot.recBotCoe with
      | bot => exact fun _ hj ↦ (not_lt_bot hj).elim
      | coe i =>
        let P (z : X) := ∀ j : WithBot ι, j < i → z ∈ C.U j → f i z = f j z
        have side (b : Bool) {z : X} (hz : z ∈ C.side i b) : P z := by
          refine C.propagate i b P ?_ ?_ hz
          · exact fun j hj hm ↦ (ha i b).trans
              (prev ⊥ j (WithBot.bot_lt_coe i) hj _ (C.anchor_root i b) hm)
          intro j hj x y p hs hu h l hl hm
          have hm' : JoinedIn (C.U j) x y := ⟨p, hu⟩
          have hxy := hp i j p (fun t ↦ (C.of_side (hs t)).1) hu (h j hj hm'.source_mem)
          exact hxy.trans (prev j l hj hl y hm'.target_mem hm)
        intro j hj z hi h
        rcases C.split hj h hi with hz | hz
        · exact side false hz j hj h
        exact side true hz j hj h
  choose j hj using C.covers
  refine ⟨fun z ↦ f (j z) z, fun i z hz ↦ ?_⟩
  rcases lt_trichotomy (j z) i with hi | rfl | hi
  · exact h i _ hi z hz (hj z)
  · rfl
  exact (h _ i hi z (hj z) hz).symm

end Cover

end TopologyByExample.ChartLoops
