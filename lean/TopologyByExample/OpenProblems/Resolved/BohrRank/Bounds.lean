/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRank.Reflection

/-!
# Local torsion and divisibility in arbitrary cardinality

Apply the countable restrictions to subgroups and to quotients by
the multiples in the target. No countability assumption remains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRank

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)
open BohrLocal

variable {D E T U : Type} [AddCommGroup D] [AddCommGroup E]
    [AddCommGroup T] [AddCommGroup U] {f : D → E} {N : ℕ} [NeZero N]

theorem compose (hf : Matches f) (a : T →+ D) (b : E →+ U) :
    Matches (fun x ↦ b (f (a x))) := by
  intro c t
  obtain ⟨n, y, hy⟩ := hf (c.comp b) (a t)
  refine ⟨n, fun i ↦ (y i).comp a, fun x hx ↦ ?_⟩
  dsimp only
  rw [map_add]
  exact hy _ (mem_K.mpr fun i ↦ mem_K.mp hx i)

omit [NeZero N] in
theorem subgroup_bound (hD : ∀ x : D, N • x = 0) (L : AddSubgroup D) (x : L) :
    N • x = 0 :=
  Subtype.ext (hD x)

theorem local_torsion (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : Matches f) (h0 : f 0 = 0) (q : ℕ) (hi : ∀ x : D, q • x = 0) :
    ∃ M : AddSubgroup D, M.FiniteIndex ∧ ∀ x ∈ M, q • f x = 0 := by
  refine reflection hD (fun x ↦ q • f x = 0) (fun L _ ↦ ?_)
  exact torsion (subgroup_bound hD L) hE (compose hf L.subtype (AddMonoidHom.id E))
    h0 q (fun x ↦ Subtype.ext (hi _))

theorem local_zero (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : Matches f) (h0 : f 0 = 0) (q : ℕ) (he : ∀ y : E, q • y = 0) :
    ∃ M : AddSubgroup D, M.FiniteIndex ∧ ∀ x ∈ M, f (q • x) = 0 := by
  refine reflection hD (fun x ↦ f (q • x) = 0) (fun L _ ↦ ?_)
  exact multiples (subgroup_bound hD L) hE (compose hf L.subtype (AddMonoidHom.id E))
    h0 q he

/-- The image of multiplication by q. -/
abbrev multiplesOf (D : Type) [AddCommGroup D] (q : ℕ) :=
  (q • AddMonoidHom.id D).range

theorem local_multiples (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : Matches f) (h0 : f 0 = 0) (q : ℕ) :
    ∃ M : AddSubgroup D, M.FiniteIndex ∧ ∀ x ∈ M, f (q • x) ∈ multiplesOf E q := by
  let L := multiplesOf E q
  let π := QuotientAddGroup.mk' L
  have hπ : Surjective π := QuotientAddGroup.mk'_surjective _
  have hN (v : E ⧸ L) : N • v = 0 := by
    obtain ⟨x, rfl⟩ := hπ v
    rw [← map_nsmul, hE, map_zero]
  have hq (v : E ⧸ L) : q • v = 0 := by
    obtain ⟨x, rfl⟩ := hπ v
    rw [← map_nsmul]
    exact (QuotientAddGroup.eq_zero_iff _).mpr ⟨x, rfl⟩
  obtain ⟨M, hm, hM⟩ := local_zero hD hN (compose hf (AddMonoidHom.id D) π)
    (by simp [h0]) q hq
  exact ⟨M, hm, fun x hx ↦ (QuotientAddGroup.eq_zero_iff _).mp (hM x hx)⟩

end TopologyByExample.OpenProblems.Resolved.BohrRank
