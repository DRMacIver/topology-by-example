/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchPrepared

/-!
# Independent neighbourhoods at ladder stages

The regressive bound prevents edges to later blocks, and the extra tests
exclude edges to earlier blocks in a sufficiently late tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

open Set Filter Topology

variable {F : Rows} {a : OmegaOne} {M : Match F a (F a)}
  {K D : OmegaOne → Set OmegaOne} {B : ℕ → Set OmegaOne}

theorem Prepared.independent (h : Prepared M K B) (i : ℕ) :
    ∃ V ∈ 𝓝[join a B] a, Independent F i V := by
  obtain ⟨n, hn⟩ := eventually_atTop.mp (h.late i)
  let V := {y | y = a ∨ ∃ j ≥ n, y ∈ B j}
  have hm : V ∈ 𝓝[join a B] a :=
    h.toBlocks.eventually_join (P := fun y ↦ y ∈ V) (.inl rfl)
      ((eventually_ge_atTop n).mono fun j hj y hy ↦ .inr ⟨j, hj, hy⟩)
  refine ⟨V, hm, ?_⟩
  rintro y (rfl | ⟨j, hj, hy⟩) hz
  · rcases hz with hz | ⟨k, hk, hz⟩
    · exact hz
    exact by_contra fun he ↦ (lt_irrefl _) ((hn k hk).2.2.2 he _ hz)
  rcases hz with hz | ⟨k, hk, hz⟩
  · exact (((F y).le i).trans_lt (h.toBlocks.below hy)).ne hz |>.elim
  rcases lt_trichotomy k j with hkj | rfl | hjk
  · rcases (hn j hj).2.1 y hy with hgap | ⟨ht, hle⟩
    · exact ((hgap k hkj).not_ge (h.bounded k hz)).elim
    exact (((hn k hk).2.2.1 ht _ hz).not_ge hle).elim
  · exact h.free k i (hn k hk).1 y hy hz
  have hlt := h.gap k hz j hjk
  exact (hlt.not_ge (((F y).le i).trans (h.bounded j hy))).elim

theorem Prepared.valid (h : Prepared M K B) : Valid F K a (join a B) :=
  ⟨mem_insert _ _, h.toBlocks.subset, h.toBlocks.join_compact, h.toBlocks.join_coherent,
    h.upper, h.independent⟩

theorem exists_step (h : Compatible F a (D a) (F a)) (hk : ∀ b < a, Step F D K b (K b)) :
    ∃ U, Step F D K a U := by
  by_cases hp : Possible F a (D a)
  · obtain ⟨M, hm⟩ := h hp
    obtain ⟨B, hb⟩ := M.prepare K fun b h ↦ (hk b h).1
    exact ⟨_, hb.valid, fun _ ↦ ⟨M.ladder, hm, hb.toBlocks.lifts⟩⟩
  exact ⟨_, singleton F K a, fun he ↦ (hp he).elim⟩

theorem patches (hc : ∀ a, Compatible F a (D a) (F a)) :
    ∃ K, ∀ a, Step F D K a (K a) :=
  recursion (fun a ↦ {a}) (Step F D) Step.congr fun _ a ↦ exists_step (hc a)

end TopologyByExample.OrdinalPatches.Construction
