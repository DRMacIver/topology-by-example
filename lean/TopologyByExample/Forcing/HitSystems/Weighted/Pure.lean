/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Responses
public import TopologyByExample.Forcing.HitSystems.Weighted.Cluster

/-!
# Pure extensions from weighted hits

A mass witnesses a stem when a pure extension can be found for each
neighbourhood which carries enough of its weight. The tolerance depends
on the length of the stem. Half the final tolerance always suffices.
Hence if witnesses can be found outside every compact test, all
sufficiently late neighbourhoods admit pure extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit Mathias

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T m : ZFSet.{u}}

/-- Witnesses at a fixed stem length suffice for all sufficiently late points. -/
theorem IsWeightedIn.late_of_witness (hf : IsWeightedIn V T) (hT : T ∈ V)
    (k : ℕ) (hm : m ∈ ZFSet.omega.{u}) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 V R)
    (hw : ∀ c ∈ codes V, ∃ F ∈ masses V, Miss V T c (support F) ∧
      ∀ x ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, Strong V k T m x n F → R x n) :
    ∃ β ∈ aleph1In V, ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u}, R a n := by
  let j := 2 * (k + 1) - 1
  let Y := ZFSet.sep (fun F ↦ ∀ x ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u},
    WNear V j T x n F → R x n) (masses V)
  have hW := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hn := definable_wNear hT j
  have hY : Y ∈ V := sep_mem_of_definable (by zfdef [hn, hR]) masses_mem
  obtain ⟨β, hβ, hl⟩ := hf j Y hY ZFSet.sep_subset fun c hc ↦ by
    obtain ⟨F, hF, hmF, h⟩ := hw c hc
    exact ⟨F, ZFSet.mem_sep.mpr ⟨hF, fun x hx n hn hw ↦ h x hx n hn (hw.strong hF hm)⟩, hmF⟩
  refine ⟨β, hβ, fun x hx hβx n hn ↦ ?_⟩
  obtain ⟨F, hF, h⟩ := hl x hx hβx n hn
  exact (ZFSet.mem_sep.mp hF).2 x hx n hn h

end TopologyByExample.Forcing.SubOstaszewski.Weighted
