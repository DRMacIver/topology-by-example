/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Words.Pointwise

/-!
# Combining a projected word with an eventual bound

Merging a list with a word can miss finitely many rows. Correct the
list to cover the word everywhere, retaining the original list
eventually. If that list came from an earlier model, its restriction
to a suitable final interval still belongs to that model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces PartitionForcing
open Filter (atTop)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (graph)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {Y H F L S : ZFSet.{u}} {r c : ℕ → ℕ}

/-- A budget for the ground model is a budget in every larger model. -/
theorem Capture.Trace.Budget.lift (hr : Budget V r) (hv : V ⊆ W) : Budget W r := by
  obtain ⟨γ, hγ⟩ := hr.code
  exact ⟨⟨γ, hv hγ.mem, hγ.func, hγ.val⟩, hr.grows, hr.one, hr.wide⟩

omit [TransitiveModel V] in
/-- The graph of a function is a list of width one. -/
theorem PartitionForcing.Slim.of_func (hm : F ∈ V) (hf : ZFSet.IsFunc ZFSet.omega Y F)
    (h : ∀ n, 1 ≤ c n) : Slim V Y c F := by
  refine ⟨hm, hf.1, fun n ↦ ?_⟩
  have hs : slice F n ⊆ {apply F (zfNat n)} := fun _ hy ↦
    (apply_eq_of_mem (isFunction_of_isFunc hf) hy).symm
  refine (Set.encard_le_encard hs).trans ?_
  rw [Set.encard_singleton]
  exact_mod_cast h n

namespace CaptureWords

/-- Cover the word exactly and the list eventually. -/
theorem fill (hy : Y ∈ V) (hl : Slim V Y r L)
    (hm : F ∈ V) (hf : ZFSet.IsFunc ZFSet.omega Y F)
    (hr : Budget V r) (hc : Budget V c) (hw : ∀ n, r n ^ 4 ≤ c n) :
    ∃ S, Slim V Y c S ∧ F ⊆ S ∧ ∀ᶠ n in atTop, slice L n ⊆ slice S n := by
  obtain ⟨D, hd, hD⟩ := merge_pair hy hl (Slim.of_func hm hf hr.one) hr hw
  obtain ⟨k, hk⟩ := Filter.eventually_atTop.mp hD
  obtain ⟨S, hs, hfs, hd'⟩ := patch_from hy hc.one hf hd k fun n hn ↦
    hk _ hn (ZFSet.mem_union.mpr (.inr (graph hf (zfNat_mem_omega n))))
  exact ⟨_, hs, hfs, Filter.eventually_atTop.mpr ⟨k, fun n hn _ h ↦
    hd' _ hn (hk _ hn (ZFSet.mem_union.mpr (.inl h)))⟩⟩

/-- A ground list which is eventually contained in a possibly new list
can be trimmed in the ground model to be contained in it everywhere. -/
theorem trim (ha : Alphabet M.carrier Y H) (hl : Slim M.carrier Y c L)
    (h : ∀ᶠ n in atTop, slice L n ⊆ slice S n) :
    ∃ D ∈ M.carrier, D ⊆ S ∧ ((L ∩ H) \ D).toSet.Finite := by
  obtain ⟨k, hk⟩ := Filter.eventually_atTop.mp h
  have hm := trans (omega_mem (M := M.carrier)) (zfNat_mem_omega k)
  refine ⟨_, sdiff_mem hl.mem (prod_mem hm ha.values), fun a h ↦ ?_,
    missed_finite ha (Filter.eventually_atTop.mpr ⟨k, fun n hn y _ hy ↦ ?_⟩)⟩
  · obtain ⟨hl', he⟩ := ZFSet.mem_sdiff.mp h
    obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hl.sub hl')
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    exact hk n (le_of_not_gt fun h ↦ he
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr h, hy⟩)) hl'
  exact ZFSet.mem_sdiff.mpr ⟨hy, fun h ↦
    (not_lt_of_ge hn) (zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp h).1)⟩

end CaptureWords

end TopologyByExample.Forcing
