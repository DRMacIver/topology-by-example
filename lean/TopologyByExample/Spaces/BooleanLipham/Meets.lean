/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Chart
public import TopologyByExample.Spaces.BooleanLipham.Fresh

/-!
# Wall traces of the earlier translates

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable [IsTopologicalAddGroup X] {d : ℕ → Coordinate → X} {m : Coordinate → ℕ}
  {C : Cut Coordinate X} {i : Coordinate}

theorem meets_old (w : Wall f) (hd : ∀ n, d n ∈ H) (hw : WallDense f d m)
    (hs : ∀ x ∈ H, x ∈ C.left ∨ x ∈ C.right) (hi : ∀ j ∈ C.essential, m i ≤ m j)
    {y : Coordinate → X} (hy : y ∈ H) :
    meets (fun a ↦ f (a + y i)) (west C i) (east C i) := by
  rintro U V hu hv ⟨x, hx, hz⟩ ⟨v, hvv⟩
  let a := fun z ↦ z + y i
  let b := fun v : ↥(rest C i) → X ↦ v + fun j ↦ y j.val
  have ha : Continuous a := continuous_id.add continuous_const
  have hb : Continuous b := continuous_id.add continuous_const
  have he : a (x + y i) ∈ U := by change x + y i + y i ∈ U; rwa [w.cancel]
  have he' : b (b v) ∈ V := by
    have : b (b v) = v := funext fun j ↦ w.cancel (v j) (y j.val)
    rwa [this]
  obtain ⟨n, hn, hn', hnv⟩ := hw i (rest C i) (not_rest C i) (fun j hj ↦ hi j hj.1)
    _ (hu.preimage ha) ⟨x + y i, he, hz⟩ _ (hv.preimage hb) ⟨_, he'⟩
  have hnew := hs _ (H.add_mem (hd n) hy)
  refine ⟨read i (rest C i) (d n + y), hnew.imp (west_mem C i) (east_mem C i),
    ⟨hn, hnv⟩, ?_⟩
  change f (d n i + y i + y i) = 0
  rwa [w.cancel]

end TopologyByExample.BooleanLipham
