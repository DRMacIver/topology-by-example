/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TipExtension.Normal
public import TopologyByExample.Theorems.TipExtension.Selection
public import TopologyByExample.Theorems.PrefixLayers.Codes

/-!
# A single ultrafilter sampled along many binary branches

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting and extending an argument supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TipExtension

noncomputable section

open MrowkaQSetConstruction UltrafilterSelection

variable {Q : Set (ℕ → Bool)} {F : Ultrafilter ℕ}

/-- Record a finite binary prefix by a natural number. -/
def trace (q : ℕ → Bool) (n : ℕ) : ℕ :=
  Encodable.encode (branchPrefix q n)

theorem trace_injective (q : ℕ → Bool) : Function.Injective (trace q) := by
  intro n m h
  have he : branchPrefix q n = branchPrefix q m := Encodable.encode_injective h
  simpa only [branchPrefix_length] using congrArg List.length he

/-- One filter at each branch, obtained by mapping the same filter on lengths. -/
def branches (Q : Set (ℕ → Bool)) (F : Ultrafilter ℕ) (q : Q) : Ultrafilter ℕ :=
  F.map (trace q.val)

theorem branches_free (hf : (F : Filter ℕ) ≤ cofinite) (i : Q) :
    (branches Q F i : Filter ℕ) ≤ cofinite :=
  free_map hf (trace_injective _)

theorem branches_select (hs : Selects F) (i : Q) : Selects (branches Q F i) :=
  selects_map hs _

/-- Eventual colourings in the ordinary tree give exact ultrafilter codes. -/
theorem branches_code [NormalSpace (MrowkaQSet Q)] (hf : (F : Filter ℕ) ≤ cofinite) :
    Codes (branches Q F) := by
  intro B
  obtain ⟨P, hp⟩ := PrefixLayers.prefix_codes B
  refine ⟨Encodable.encode '' P, fun i ↦ ?_⟩
  have he : {n | branchPrefix i.val n ∈ P ↔ i ∈ B} ∈ F :=
    hf (by rw [Nat.cofinite_eq_atTop]; exact hp i)
  change trace i.val ⁻¹' (Encodable.encode '' P) ∈ F ↔ _
  constructor
  · intro h
    obtain ⟨n, hn, hn'⟩ := Filter.nonempty_of_mem (inter_mem he h)
    obtain ⟨s, hs, hh⟩ := hn'
    have heq : s = branchPrefix i.val n := Encodable.encode_injective hh
    exact hn.mp (heq ▸ hs)
  · intro hi
    exact mem_of_superset he fun n hn ↦ ⟨_, hn.mpr hi, rfl⟩

/-- Normality of the ordinary tree upgrades to complete normality in this extension.
The two local properties use only the selection rule. -/
theorem branching [NormalSpace (MrowkaQSet Q)] (hf : (F : Filter ℕ) ≤ cofinite)
    (hs : Selects F) :
    CompletelyNormalSpace (Space (branches Q F)) ∧ ExtremallyDisconnected (Space (branches Q F)) ∧
    FanTightness .one (Space (branches Q F)) :=
  ⟨completely_normal (branches_code hf), selection (branches_select hs)⟩

end

end TopologyByExample.TipExtension
