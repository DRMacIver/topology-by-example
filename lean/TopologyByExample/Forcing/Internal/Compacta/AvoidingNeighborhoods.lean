/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.CountableNeighborhoods
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice

/-!
# Neighbourhoods avoiding countable subsets

Outside an ω-closed set in a compact Hausdorff space, choose for each countable
subset a neighbourhood of the point whose closure misses the closure of that
subset. One choice function in the model works for all stages of a recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}
  {A : S.Part} {x : ZFSet.{u}}

/-- A uniform choice of neighbourhoods avoiding closures of countable subsets. -/
structure AvoidingNeighborhoods (A : S.Part) (x : ZFSet.{u}) where
  /-- A neighbourhood assignment avoiding the given countable subsets. -/
  graph : ZFSet.{u}
  mem : graph ∈ M
  avoids : ∀ B ∈ powersetIn M A.val, IsCountableIn M B →
    apply graph B ∈ S.opens ∧ x ∈ apply graph B ∧
      ∀ y ∈ S.carrier, Adherent S.opens (apply graph B) y → ¬ Adherent S.opens B y

theorem Space.Part.OmegaClosed.avoidingNeighborhoods (ha : A.OmegaClosed)
    (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens)
    (hx : x ∈ S.carrier) (hn : x ∉ A.val) : Nonempty (AvoidingNeighborhoods A x) := by
  let P (B W : ZFSet.{u}) := IsCountableIn M B → x ∈ W ∧
    ∀ y ∈ S.carrier, Adherent S.opens W y → ¬ Adherent S.opens B y
  have he : ∀ B ∈ powersetIn M A.val, ∃ W ∈ S.opens, P B W := by
    intro B hb
    by_cases hcnt : IsCountableIn M B
    · obtain ⟨U, hu, hxu, he⟩ := not_adherent_open fun h ↦ hn (ha B hb hcnt x hx h)
      obtain ⟨V, hv, hxv, hv'⟩ := hc.shrink S.opens_mem S.topology hh hu hxu
      exact ⟨V, hv, fun _ ↦ ⟨hxv, fun y hy h ↦ he y (hv' y hy h)⟩⟩
    · exact ⟨_, S.topology.univ_open, fun h ↦ (hcnt h).elim⟩
  obtain ⟨g, hg, hf, he'⟩ := exists_selector_of_definable
    (powersetIn_mem A.mem) S.opens_mem (P := P) (by unfold P; in_model) he
  exact ⟨⟨g, hg, fun B hb h ↦ ⟨apply_mem_codomain hf hb, he' B hb h⟩⟩⟩

/-- Apply the choice function to a countable initial segment of any partial run. -/
theorem AvoidingNeighborhoods.at_stage (e : AvoidingNeighborhoods A x)
    {I α r : ZFSet.{u}} (ha : α ∈ aleph1In M) (hs : α ⊆ I)
    (hr : r ∈ M) (hf : ZFSet.IsFunc I A.val r) :
    let B := ran (restrict r α)
    apply e.graph B ∈ S.opens ∧ x ∈ apply e.graph B ∧
      ∀ y ∈ S.carrier, Adherent S.opens (apply e.graph B) y → ¬ Adherent S.opens B y := by
  have hm := trans aleph1In_mem ha
  have h := restrict_mem hr hm
  have hg := isFunc_restrict_of_subset hf hs
  exact e.avoids _ ((mem_powersetIn A.mem).mpr ⟨ran_mem h, ran_subset_of_isFunc hg⟩)
    (isCountableIn_ran hm (isCountableIn_of_mem_aleph1In ha) h hg)

end TopologyByExample.Forcing.Internal
