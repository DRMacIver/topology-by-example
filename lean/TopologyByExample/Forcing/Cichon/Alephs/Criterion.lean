/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Alephs.Master

/-!
# The exact restriction on finite diagrams of aleph indices

For an inclusion of two vertex models the smaller powerset of ω
injects into the larger. Both vertex forcings preserve every ground
cardinal. Thus the continuum index must be monotone. All the other
indices can vary independently between vertices, subject to the
ordering required inside each vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Reflection

variable {I : Type} [PartialOrder I] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {D : ForcingDiagram M I} {r : I → Indices}

theorem Presents.mono_last (h : Presents D (Indices.values M.carrier ∘ r)) :
    Monotone (Indices.last ∘ r) := by
  obtain ⟨G, hg, -⟩ := exists_generic M D.full D.full.one_mem_P
  have k := h.2 G hg
  intro i j hij
  have hi := (k.exactIn i).continuum
  have hj := (k.exactIn j).continuum
  have hp : IsCardinalIn (D.model hg j).carrier (alephNatIn M.carrier (r i).last) :=
    ccc_preserves_cardinals M (D.obj j) (h.1.vertex j)
      ((D.incl j).preimage_isGeneric hg) (alephNatIn_mem _) (isCardinalIn_alephNatIn _)
  have he := hi.le (k.mono hij) hp hj
  by_contra! hlt
  exact ZFSet.mem_irrefl _ (he (alephNatIn_mem_of_lt hlt))

/-- A fixed master order is enough for precisely the permitted assignments. -/
theorem Master.supports_iff [Finite I] (h : Master P) (r : I → Indices) :
    Supports P (Indices.values M.carrier ∘ r) ↔ Monotone (Indices.last ∘ r) := by
  refine ⟨?_, h.supports I r⟩
  rintro ⟨D, -, hd⟩
  exact hd.mono_last

theorem Presents.for_vertex (h : Presents D (Indices.values M.carrier ∘ r))
    {i : I} {N : CTM.{u}} (hN : D.Reachable i N) :
    ExactIn N.carrier (Indices.values N.carrier (r i)) := by
  have hv := h.value hN
  obtain ⟨H, hh, rfl⟩ := hN
  rw [Indices.values_ccc M _ (h.1.vertex i) hh]
  exact hv

theorem Presents.pattern (h : Presents D (Indices.values M.carrier ∘ r))
    {i : I} {N : CTM.{u}} (hN : D.Reachable i N) :
    PatternIn N.carrier (r i).pattern :=
  ⟨_, h.for_vertex hN, Indices.gaps _ _⟩

/-- In any run the prescribed diagram lies between the ground and the ambient
extension, with an actual ccc forcing step for each comparison. -/
theorem Supports.models {v : I → Fin 10 → ZFSet.{u}} (h : Supports P v)
    {G : Set ZFSet.{u}} (hg : IsGeneric P G) :
    ∃ N : I → CTM.{u}, Configuration M N v ∧
      (∀ i, (N i).carrier ⊆ (M.extend P hg).carrier) ∧
      (∀ i j, i ≤ j → ∃ t : CTM.Step (N i) (N j), HasCCC (N i).carrier t.poset) := by
  obtain ⟨D, rfl, hd⟩ := h
  exact ⟨D.model hg, hd.2 G hg, D.subset_full hg,
    fun _ _ he => ⟨D.step hg he, D.ccc_step hd.1 hg he⟩⟩

end TopologyByExample.Forcing.Cichon
