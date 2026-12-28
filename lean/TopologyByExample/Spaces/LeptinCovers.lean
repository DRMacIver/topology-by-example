/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinRequests
public import TopologyByExample.Theorems.SigmaStabilityPresentation

/-!
# Lindelöf products with finite-support P-groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open SigmaStability

variable (I J M X : Type) [Countable J] [TopologicalSpace M] [TopologicalSpace X]

/-- A network with no openness requirement suffices in the first factor. -/
theorem lindelof_network [CountableNetwork M] : LindelofSpace (M × Power I J) := by
  obtain ⟨N, hn, hN⟩ := CountableNetwork.out (X := M)
  apply isLindelof_univ_iff.mp
  apply isLindelof_of_countable_subcover
  intro ι U ho hc
  rcases isEmpty_or_nonempty ι with he | he
  · exact ⟨univ, countable_univ, by simpa using hc⟩
  obtain ⟨S, E, _, hE, ht⟩ := handle hn U
  refine ⟨E, hE, ?_⟩
  rintro ⟨m, x⟩ _
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ (m, mask S x)))
  obtain ⟨V, W, hv, hm, hw, hx, hs⟩ := mem_nhds_prod_iff'.mp ((ho i).mem_nhds hi)
  obtain ⟨B, hb, hmb, hbs⟩ := hN m V hv hm
  obtain ⟨R, A, ha, hr⟩ := small (hw.mem_nhds hx)
  let d : N × Finset J := (⟨B, hb⟩, R)
  obtain ⟨k, hk, hk'⟩ := ht d x m hmb ⟨i, (R : Set J) ×ˢ A, R.countable_toSet.prod ha,
    (region_window d (mask S x) A).trans ((Set.prod_mono hbs hr).trans hs)⟩
  exact mem_iUnion₂.mpr ⟨k, hk, hk'⟩

/-- For every proper presentation, the product is still Lindelöf. -/
theorem lindelof (h : Presented X) : LindelofSpace (X × Power I J) := by
  obtain ⟨F, M, _, _, p, g, _, hp, hg, hs⟩ := h
  have : LindelofSpace (M × Power I J) := lindelof_network I J M
  have : LindelofSpace (F × Power I J) := lindelof_of_proper (hp.prodMap isProperMap_id)
  exact LindelofSpace.of_continuous_surjective (hg.prodMap continuous_id)
    (hs.prodMap Function.surjective_id)

/-- Compact spaces have a proper presentation over a point. -/
theorem compact [CompactSpace X] : Presented X := by
  have : CountableKNetwork Unit := CountableKNetwork.of_secondCountable
  exact ⟨X, Unit, inferInstance, inferInstance, fun _ ↦ (), id, CountableKNetwork.network,
    isProperMap_const (), continuous_id, Function.surjective_id⟩

theorem power_lindelof : LindelofSpace (Power I J) := by
  have : LindelofSpace (Unit × Power I J) := lindelof I J Unit (compact Unit)
  exact LindelofSpace.of_continuous_surjective continuous_snd (fun x ↦ ⟨((), x), rfl⟩)

end TopologyByExample.Leptin
