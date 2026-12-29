/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Control

/-!
# Retraction obstruction for a Boolean factor

A map out of an infinite Boolean group must send a finite-index
subgroup into the two-torsion. If the latter consists of doubles,
a map back to a Boolean group must vanish on a finite-index subgroup
of it. These two conclusions rule out a continuous section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {N : ℕ} [NeZero N]

theorem pullback (hD : ∀ x : D, N • x = 0) {f : D → E} (hf : Matches f) (h0 : f 0 = 0)
    {H : AddSubgroup E} (L : AddSubgroup H) [L.FiniteIndex] :
    ∃ M : AddSubgroup D, M.FiniteIndex ∧ ∀ x ∈ M, ∀ hx : f x ∈ H, (⟨f x, hx⟩ : H) ∈ L := by
  obtain ⟨n, y, rfl⟩ := define_kernel L
  have he (i) : ∃ b : Dual E, ∀ x : H, b x.val = y i x :=
    extend H.subtype (y i) (by rw [H.ker_subtype]; exact bot_le)
  choose b hb using he
  choose P hp h using fun i ↦ scalar hD hf (b i) 0
  refine ⟨⨅ i, P i, AddSubgroup.finiteIndex_iInf hp, fun x hx hfx ↦ mem_K.mpr fun i ↦ ?_⟩
  rw [← hb]
  simpa only [zero_add, h0, map_zero] using h i x (AddSubgroup.mem_iInf.mp hx i)

theorem no_section [Countable D] [Countable E] [Infinite E]
    (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (q : ℕ) (ht : ∀ x : E, q • x = 0)
    (hm : ∀ x : D, q • x = 0 → ∃ y, q • y = x)
    {r : D → E} {s : E → D} (hr : Matches r) (hs : Matches s)
    (he : ∀ x, r (s x) = x) : False := by
  let f (x) := r (s 0 + x)
  let g (x) := s x - s 0
  have hf : Matches f := by
    intro b v
    obtain ⟨n, y, hy⟩ := hr b (s 0 + v)
    exact ⟨n, y, fun x hx ↦ by simpa only [f, add_assoc] using hy x hx⟩
  have hg : Matches g := by
    intro b v
    obtain ⟨n, y, hy⟩ := hs b v
    exact ⟨n, y, fun x hx ↦ by simp only [g, map_sub, hy x hx]⟩
  have hf0 : f 0 = 0 := by simp [f, he]
  have hg0 : g 0 = 0 := sub_self _
  let H := (q • AddMonoidHom.id D).range
  obtain ⟨P, _, hp⟩ := torsion hE hD hg hg0 q ht
  obtain ⟨L, _, hl⟩ := control hD hE hf hf0 H.subtype (fun x ↦ f x.val) q
    (.inr ⟨ht, fun x ↦ ⟨x.property, rfl⟩⟩)
  obtain ⟨M, _, hb⟩ := pullback hE hg hg0 L
  have hz : P ⊓ M = ⊥ := by
    apply eq_bot_iff.mpr
    intro x hx
    have hmem : g x ∈ H := hm _ (hp _ hx.1)
    have e : f (g x) = 0 := hl _ (hb x hx.2 hmem)
    simpa [f, g, add_comm, he] using e
  have h : (⊥ : AddSubgroup E).FiniteIndex := hz ▸ inferInstanceAs (P ⊓ M).FiniteIndex
  have := AddSubgroup.finiteIndex_bot_iff.mp h
  exact _root_.not_finite E

end TopologyByExample.OpenProblems.Resolved.BohrLocal
