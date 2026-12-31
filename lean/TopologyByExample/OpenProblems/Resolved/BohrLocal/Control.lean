/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Scale

/-!
# A local restriction on maps between bounded Bohr groups

The finite colouring supplies an additive pattern. The central row
then produces a subgroup of bounded index annihilating every probe
in a tuple chosen to rule out exactly this possibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D E T : Type} [AddCommGroup D] [AddCommGroup E] [AddCommGroup T]
    {r : D → E} {N : ℕ} [NeZero N] [Countable D]

theorem control (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hr : Matches r) (h0 : r 0 = 0) (i : T →+ D) (g : T → E) (q : ℕ)
    (hc : (∀ t, q • i t = 0 ∧ g t = q • r (i t)) ∨
      ((∀ y : E, q • y = 0) ∧ ∀ t, (∃ z, q • z = i t) ∧ g t = r (i t))) :
    ∃ M : AddSubgroup T, M.FiniteIndex ∧ ∀ x ∈ M, g x = 0 := by
  classical
  by_contra! hn
  have hg : Active g := by
    refine ⟨?_, fun b v ↦ ?_, hn⟩
    · rcases hc with h | ⟨-, h⟩ <;> simp [(h 0).2, h0]
    obtain ⟨M, _, hm⟩ := scalar hD hr b (i v)
    refine ⟨M.comap i, inferInstance, fun x hx ↦ ?_⟩
    dsimp only at hm ⊢
    rcases hc with h | ⟨-, h⟩
    · rw [(h _).2, (h v).2, map_add, map_nsmul, map_nsmul, hm _ hx]
    rw [(h _).2, (h v).2, map_add, hm _ hx]
  obtain ⟨m, k, l, ⟨p⟩⟩ := patches hD hr h0
  let n := bound N m
  obtain ⟨a, L, ho, ha⟩ := window hE p.ho p.hn
  obtain ⟨I, _, hline⟩ := line (Alphabet N n) (Slot N m k l)
  obtain ⟨F, hf, hd⟩ := encode hg hE n L ho I
  obtain ⟨S, hs, ⟨w⟩⟩ := p.pattern hD F (fun u ↦ ha _ (hf u)) hline
  let K₀ := K (w.W w.b)
  have : K₀.FiniteIndex := (index_bound hD _).1
  have hle : (K₀.comap i).index ≤ n := by
    rw [AddSubgroup.index_comap]
    exact (Nat.le_of_dvd AddSubgroup.index_pos
      (AddSubgroup.relIndex_dvd_index_of_normal _ _)).trans w.small
  apply hd S hs (K₀.comap i) inferInstance hle
  intro t ht j
  rcases hc with h | ⟨he, h⟩
  · rw [(h t).2]
    exact w.torsion q (Pi.single j 1) ht (h t).1
  rw [(h t).2]
  exact w.multiple q (Pi.single j 1) ht (h t).1 he

theorem torsion (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hr : Matches r) (h0 : r 0 = 0) (q : ℕ) (hi : ∀ x : D, q • x = 0) :
    ∃ M : AddSubgroup D, M.FiniteIndex ∧ ∀ x ∈ M, q • r x = 0 :=
  control hD hE hr h0 (AddMonoidHom.id D) _ q (.inl fun x ↦ ⟨hi x, rfl⟩)

theorem multiples (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hr : Matches r) (h0 : r 0 = 0) (q : ℕ) (he : ∀ y : E, q • y = 0) :
    ∃ M : AddSubgroup D, M.FiniteIndex ∧ ∀ x ∈ M, r (q • x) = 0 :=
  control hD hE hr h0 (q • AddMonoidHom.id D) _ q (.inr ⟨he, fun x ↦ ⟨⟨x, rfl⟩, rfl⟩⟩)

end TopologyByExample.OpenProblems.Resolved.BohrLocal
