/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.History
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaCountableTests

/-!
# The countable consequences of a full strategy

For each countable support, countably many sequential neighbourhoods
suffice to refine every neighbourhood on that support. In particular a
winning strategy gives α₁. On countable spaces it reduces to a Markov
strategy, even when ordinary and sequential closure differ.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Choice

open Games

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- If each respecting play converges, one of the allowed sets
refines any given neighbourhood on D, with history drawn from D. -/
theorem refines_support {V : List X → Set X}
    (hw : ∀ u : ℕ → X, (∀ n, u n ∈ V (past u n)) → Tendsto u atTop (𝓝 x))
    (D : Set X) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ l : List D, D ∩ V (l.map Subtype.val) ⊆ U := by
  by_contra! hn
  have hex (l : List D) : ∃ y : D, y.val ∈ V (l.map Subtype.val) ∧ y.val ∉ U := by
    obtain ⟨z, ⟨hz, hm⟩, he⟩ := not_subset.mp (hn l)
    exact ⟨⟨z, hz⟩, hm, he⟩
  choose d hm hd using hex
  obtain ⟨a, ha⟩ := follow d
  let u := Subtype.val ∘ a
  have hp (i) : past u i = (past a i).map Subtype.val := by
    induction i with
    | zero => rfl
    | succ i ih => rw [past, past, List.map_cons, ih]; rfl
  have hw' (i) : u i ∈ V (past u i) := by
    rw [hp, show u i = (d (past a i)).val from congr_arg Subtype.val (ha i)]
    exact hm _
  obtain ⟨i, hi⟩ := ((hw u hw').eventually hu).exists
  exact hd (past a i) (ha i ▸ (show (a i).val ∈ U from hi))

/-- Restrict the response histories to points of D. -/
theorem History.refines (h : History x) (hd : D.Countable) :
    ∃ V : ℕ → Set X, (∀ n, Meets x (V n)) ∧
      ∀ U ∈ 𝓝 x, ∃ n, D ∩ V n ⊆ U := by
  obtain ⟨W, hw, he⟩ := forces_iff.mp h
  have := hd.to_subtype
  obtain ⟨e, hs⟩ := exists_surjective_nat (List D)
  let V (l : List D) := W (l.map Subtype.val)
  refine ⟨V ∘ e, fun _ ↦ hw _, fun U hu ↦ ?_⟩
  obtain ⟨l, hl⟩ := refines_support he D hu
  obtain ⟨n, rfl⟩ := hs l
  exact ⟨n, hl⟩

/-- A winning strategy implies countable control on every countable
support, even if the point lies outside it. -/
theorem History.tested (h : History x) (hd : D.Countable) : CountablyTested x D := by
  obtain ⟨V, hv, he⟩ := h.refines hd
  refine ⟨fun n ↦ (V n)ᶜ, fun A ha ↦ ⟨fun hs n ↦ (hv n).cofinite hs, fun hs U hu ↦ ?_⟩⟩
  obtain ⟨i, hi⟩ := he U hu
  exact (hs i).subset fun _ hz ↦ ⟨hz.1, fun h ↦ hz.2 (hi ⟨ha hz.1, h⟩)⟩

/-- In particular the strongest α-property is necessary. -/
theorem History.one (h : History x) : Selects .one x :=
  one_of_countablyTested fun _ ↦ h.tested

/-- On countable spaces the responder gains no strength from remembering
previous offers. -/
theorem history_iff_markov [Countable X] : History x ↔ Markov x :=
  ⟨fun h ↦ markov_countable.mpr (h.tested (to_countable _)), Markov.history⟩

/-- Either payoff with full memory detects countable control here. -/
theorem history_countable [Countable X] : History x ↔ CountablyTested x univ :=
  history_iff_markov.trans markov_countable

end TopologyByExample.Alpha.Choice
