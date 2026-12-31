/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Support
public import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Forcing.CohenSymmetry.Delta
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# The ℵ₂ chain condition

Use a Δ-system of the countable sets of occupied strips. With CH there
are at most ℵ₁ restrictions to the root, and two conditions with the same
restriction have legal union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

namespace Edges

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}} {B R : ZFSet.{u}}

private theorem root_size (hc : CHIn V) (hr : R ∈ V) (hn : IsCountableIn V R) :
    SmallIn V (cntSubsetsIn V (entries V R)) :=
  size_countable_subsets 0 hc (entries_mem hr)
    (size_product 1 (prod_mem hr aleph1In_mem) omega_mem
      (size_product 1 hr aleph1In_mem (smallIn_of_isCountableIn hr hn)
        (hasInjectionIn_refl aleph1In_mem))
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))

theorem Valid.aleph2cc (h : D.Valid V) (hB : B ∈ V) (hc : CHIn V) :
    HasAleph2CC V (h.order hB aleph2In_mem) := by
  intro A hA ha
  by_contra hbig
  have h2 := aleph2In_mem (M := V)
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hA aleph1In_mem hbig
  have mem (i) (hi : i ∈ aleph2In V) : apply f i ∈ A := apply_mem_codomain hfi.1 hi
  have leg (i) (hi : i ∈ aleph2In V) :=
    (h.mem_order hB h2).mp (ha.1 (mem i hi))
  obtain ⟨g, hg, hgf, hs⟩ := exists_selector_of_definable h2 (cntSubsetsIn_mem h2)
    (P := fun i x ↦ x = strips (apply f i)) (by unfold strips; zfdef) fun i hi ↦ by
      have hp := leg i hi
      exact ⟨_, (mem_cntSubsetsIn h2).mpr
        ⟨strips_mem hp.mem, hp.sub_strips, hp.count_strips⟩, rfl⟩
  obtain ⟨R, hr', J, hj, hj', hlarge, -, hd⟩ := CohenSymmetry.countable_delta_system hc hg hgf
  obtain ⟨hr, -, hrc⟩ := (mem_cntSubsetsIn h2).mp hr'
  have hz := cntSubsetsIn_mem (entries_mem hr)
  obtain ⟨u, hu, huf, ht⟩ := exists_selector_of_definable hj hz
    (P := fun i x ↦ x = part V (apply f i) R) (by unfold part; zfdef) fun i hi ↦
      ⟨_, (leg i (hj' hi)).trace hr, rfl⟩
  refine hlarge (hasInjectionIn_trans hj hz aleph1In_mem ⟨u, hu,
    isInjection_of_apply_inj huf ?_⟩ (root_size hc hr hrc))
  intro i hi j hj he
  by_contra hij
  have hi' := hj' hi
  have hj'' := hj' hj
  have hp := leg i hi'
  have hq := leg j hj''
  rw [ht i hi, ht j hj] at he
  have hd' := hd i hi j hj hij
  rw [hs i hi', hs j hj''] at hd'
  have hc' := hp.agree hq (show strips (apply f i) ∩ strips (apply f j) ⊆ R from
    fun _ hx ↦ hd' ▸ hx) he
  have hr' := hp.union hq hc'
  exact ha.2 _ (mem i hi') _ (mem j hj'') (fun h ↦ hij (hfi.apply_inj hi' hj'' h))
    ⟨_, (h.mem_order hB h2).mpr hr', (h.le hB h2).mpr ⟨hr', hp, left_union _ _⟩,
      (h.le hB h2).mpr ⟨hr', hq, right_union _ _⟩⟩

end Edges

end TopologyByExample.Forcing.VariableLadders
