/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Algebra
public import TopologyByExample.OpenProblems.Resolved.BohrRank.Card

/-!
# A Bohr map locally respects every layer

Apply the torsion and multiples restrictions after translating to any
base point. Finite-index conditions on a subgroup can be enforced by
finite-index conditions on the ambient group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

open BohrRank BohrEmbedding

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {N : ℕ} [NeZero N] {p i : ℕ}
    {f : D → E}

theorem restrict_condition (hD : ∀ x : D, N • x = 0) {L : AddSubgroup D}
    (K : AddSubgroup L) [K.FiniteIndex] :
    ∃ M : AddSubgroup D, M.FiniteIndex ∧ ∀ x ∈ M, ∀ hx : x ∈ L, (⟨x, hx⟩ : L) ∈ K :=
  BohrLocal.pullback hD (identity_test D) rfl K

theorem preserve_killed (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : Matches f) (h0 : f 0 = 0) (p : ℕ) :
    ∃ M : AddSubgroup D, M.FiniteIndex ∧ ∀ x ∈ M, x ∈ killed D p → f x ∈ killed E p := by
  let L := killed D p
  obtain ⟨K, _, hk⟩ := local_torsion (subgroup_bound hD L) hE
    (compose hf L.subtype (AddMonoidHom.id E)) h0 p (fun x ↦ Subtype.ext x.property)
  obtain ⟨M, hm, he⟩ := restrict_condition hD K
  exact ⟨M, hm, fun x hx h ↦ hk _ (he x hx h)⟩

theorem preserve_multiples (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : Matches f) (h0 : f 0 = 0) (q : ℕ) :
    ∃ M : AddSubgroup D, M.FiniteIndex ∧
      ∀ x ∈ M, x ∈ multiplesOf D q → f x ∈ multiplesOf E q := by
  let a := q • AddMonoidHom.id D
  obtain ⟨P, _, hp⟩ := local_multiples hD hE hf h0 q
  have := AddSubgroup.FiniteIndex.map_of_surjective P a.rangeRestrict_surjective
  obtain ⟨M, hm, he⟩ := restrict_condition hD (P.map a.rangeRestrict)
  refine ⟨M, hm, fun x hx h ↦ ?_⟩
  obtain ⟨z, hz, he'⟩ := he x hx h
  have hzx : q • z = x := congrArg Subtype.val he'
  rw [← hzx]
  exact hp z hz

/-- Nearby points whose difference lies in layer i have images whose
difference lies in the corresponding target layer. -/
theorem preserve_layer (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : Matches f) (p i : ℕ) (a : D) :
    ∃ M : AddSubgroup D, M.FiniteIndex ∧
      ∀ x ∈ M, x ∈ layer D p i → f (a + x) - f a ∈ layer E p i := by
  obtain ⟨M, _, hm⟩ := preserve_killed hD hE (centered hf a) (by simp) p
  obtain ⟨L, _, hl⟩ := preserve_multiples hD hE (centered hf a) (by simp) (p ^ i)
  exact ⟨M ⊓ L, inferInstance, fun x hx h ↦ ⟨hm x hx.1 h.1, hl x hx.2 h.2⟩⟩

end TopologyByExample.OpenProblems.Resolved.BohrLayers
