/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.FreeSequence
public import TopologyByExample.Forcing.Internal.Compacta.IsolatedFamily
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Free sequences are discrete

At each index the separating neighbourhood for the next index has every later
term in its closure. The complement of this closure intersects the complement
of the closure of all earlier terms in an isolating neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}
  {α β : ZFSet.{u}}

namespace FreeSequence

variable (p : FreeSequence S)

theorem mem_initial (hα : α ∈ aleph1In M) (hb : β ∈ α) :
    apply p.graph β ∈ ran (restrict p.graph α) :=
  mem_ran.mpr ⟨β, pair_mem_restrict.mpr
    ⟨pair_apply_mem_of_isFunc p.func (isOrdinal_aleph1In.subset_of_mem hα hb), hb⟩⟩

/-- Separate the term at `α` from all terms with different indices. -/
theorem isolates (hα : α ∈ aleph1In M) :
    ∃ U ∈ S.opens, apply p.graph α ∈ U ∧
      ∀ β ∈ aleph1In M, apply p.graph β ∈ U → β = α := by
  have hs := succ_mem_aleph1 hα
  have hx := apply_mem_codomain p.func hα
  obtain ⟨W, _, he, hw⟩ := p.separates α hα
  obtain ⟨V, _, he', hv⟩ := p.separates _ hs
  obtain ⟨U, hu, hxu, hU⟩ := not_adherent_open (he _ hx (hw α hα subset_rfl))
  have h := Adherent.of_mem (τ := S.opens) (p.mem_initial hs (ZFSet.mem_insert _ _))
  obtain ⟨T, ht, hxt, hT⟩ := not_adherent_open fun hv ↦ he' _ hx hv h
  refine ⟨_, S.topology.inter hu ht, ZFSet.mem_inter.mpr ⟨hxu, hxt⟩, fun β hb hy ↦ ?_⟩
  obtain ⟨hyu, hyt⟩ := ZFSet.mem_inter.mp hy
  rcases (isOrdinal_aleph1In.mem hb).mem_trichotomous (isOrdinal_aleph1In.mem hα) with
    h | h | h
  · exact (hU _ hyu (.of_mem (p.mem_initial hα h))).elim
  · exact h
  · refine (hT _ hyt (hv β hb ?_)).elim
    intro i hi
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact h
    · exact (isOrdinal_aleph1In.mem hb).isTransitive _ h hi

/-- Regard a free sequence as an isolated family of singleton sets. -/
def isolatedFamily : IsolatedFamily S (aleph1In M) where
  index_mem := aleph1In_mem
  rel := fun α x ↦ x = apply p.graph α
  definable := by in_model
  realize := fun _ h ↦ ⟨_, apply_mem_codomain p.func h, rfl⟩
  isolates := by
    rintro α x hα _ rfl
    obtain ⟨U, hu, hx, h⟩ := p.isolates hα
    refine ⟨U, hu, hx, ?_⟩
    rintro β hb y hy rfl
    exact h β hb hy

end FreeSequence

end TopologyByExample.Forcing.Internal
