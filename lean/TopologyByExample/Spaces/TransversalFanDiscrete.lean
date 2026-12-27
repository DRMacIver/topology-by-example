/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanPseudo
public import TopologyByExample.Theorems.Collectionwise
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# The closed discrete set of tips

Binary supports give at least continuum many tips. In a full fan the
tips admit no pairwise disjoint open expansion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set Cardinal Space Function

variable {K : Type} [Nontrivial K] (M : Data K)

theorem large_discrete : ∃ D : Set M.Space, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨a, b, h⟩ := exists_pair_ne K
  refine ⟨M.tips, M.isClosed_tips, M.isDiscrete_tips, ?_⟩
  let f (x : ℕ → K) : M.tips := ⟨tip x, M.tip_mem_tips x⟩
  have ht : Injective f := fun _ _ he ↦ Space.tip.inj (congrArg Subtype.val he)
  exact mk_set_nat.ge.trans (mk_le_of_injective (ht.comp (binary_injective h)))

variable {M}

theorem Full.not_cwh (h : M.Full) : ¬ CollectionwiseHausdorffSpace M.Space := by
  intro hc
  obtain ⟨V, ho, hp, hd⟩ := hc.expand _ M.isClosed_tips M.isDiscrete_tips
  let p (x : ℕ → K) : M.tips := ⟨tip x, M.tip_mem_tips x⟩
  choose f hf using fun x ↦ basic_of_open (ho (p x)) (hp (p x))
  obtain ⟨_, _, hg⟩ := h.diagonal
  obtain ⟨x, hx, y, hy, _, hu, hv⟩ := hg f
  have hne : p x ≠ p y := fun he ↦ hy (Space.tip.inj (congrArg Subtype.val he) ▸ hx)
  exact disjoint_left.mp (hd hne) (hf x hu) (hf y hv)

end TopologyByExample.TransversalFans.Data
