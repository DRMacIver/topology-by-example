/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.IsolatedFamily
public import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Jones's lemma inside a transitive model

In a completely normal space, an isolated family in the closure of a set D
yields an injection from the power set of the indices into the power set of D.
Each partition is recovered from the trace on D of one separating open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}
  {I : ZFSet.{u}} (p : IsolatedFamily S I)

/-- Code each subset of indices by the trace of a separating neighbourhood. -/
theorem IsolatedFamily.jones (hn : CompletelyNormal M S.carrier S.opens) (D : S.Part)
    (ha : ∀ i ∈ I, ∀ x ∈ S.carrier, p.rel i x → Adherent S.opens D.val x) :
    HasInjectionIn M (powersetIn M I) (powersetIn M D.val) := by
  let P (H c : ZFSet.{u}) := ∀ i ∈ I, i ∈ H ↔ ∃ x ∈ S.carrier,
    p.rel i x ∧ Adherent S.opens c x
  have hi := p.index_mem
  have hx := S.carrier_mem
  have ht := S.opens_mem
  refine hasInjectionIn_of_selector (P := P) (powersetIn_mem hi)
    (powersetIn_mem D.mem) (by unfold P Adherent; zfdef [p.definable]) ?_ ?_
  · intro H hH
    obtain ⟨U, hu, V, hv, hU, hV, hd⟩ := p.separates_over hn hH
    have hm := inter_mem D.mem (trans S.opens_mem hu)
    refine ⟨_, (mem_powersetIn D.mem).mpr ⟨hm, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩,
      fun i hi ↦ ⟨fun h ↦ ?_, ?_⟩⟩
    · obtain ⟨x, hx, he⟩ := p.realize i hi
      have hxu := hU (p.mem_over.mpr ⟨hx, i, h, he⟩)
      refine ⟨x, hx, he, fun W hw hxw ↦ ?_⟩
      obtain ⟨y, hy, h⟩ := ha i hi x hx he _ (S.topology.inter hu hw)
        (ZFSet.mem_inter.mpr ⟨hxu, hxw⟩)
      obtain ⟨hyu, hyw⟩ := ZFSet.mem_inter.mp h
      exact ⟨y, ZFSet.mem_inter.mpr ⟨hy, hyu⟩, hyw⟩
    · rintro ⟨x, hx, he, h⟩
      by_contra hne
      have hxv := hV (p.mem_over.mpr ⟨hx, i, ZFSet.mem_sdiff.mpr ⟨hi, hne⟩, he⟩)
      obtain ⟨y, hy, hyv⟩ := h V hv hxv
      exact hd _ (ZFSet.mem_inter.mp hy).2 hyv
  · intro H hH J hJ c _ h h'
    have hs := ((mem_powersetIn hi).mp hH).2
    have hs' := ((mem_powersetIn hi).mp hJ).2
    exact ZFSet.ext fun i ↦
      ⟨fun he ↦ (h' i (hs he)).mpr ((h i (hs he)).mp he),
       fun he ↦ (h i (hs' he)).mpr ((h' i (hs' he)).mp he)⟩

/-- A countable set suffices to code every subset of the indices by a real. -/
theorem IsolatedFamily.small_power (hn : CompletelyNormal M S.carrier S.opens)
    (D : S.Part) (hc : D.Countable)
    (ha : ∀ i ∈ I, ∀ x ∈ S.carrier, p.rel i x → Adherent S.opens D.val x) :
    Small M (powersetIn M I) :=
  hasInjectionIn_trans (powersetIn_mem p.index_mem) (powersetIn_mem D.mem)
    (powersetIn_mem omega_mem) (p.jones hn D ha)
    (hasInjectionIn_powersetIn_of_hasInjectionIn D.mem omega_mem hc)

end TopologyByExample.Forcing.Internal
