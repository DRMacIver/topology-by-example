/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Tall

/-!
# Unbounded positive coordinates

In the simultaneous ideal forcing of Eisworth, Nyikos and Shelah every
tall coordinate can be extended above an arbitrary countable ordinal.
We check smallness and the survival of old promises separately.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Ladder

variable (T : Ladder V) {i j x y a b t u v α β γ δ e f p q z r : ZFSet.{u}}

/-- Every coordinate, including an empty one, is almost covered by some ladder term. -/
theorem coordinate (hp : p ∈ T.poset.P) (hi : i ∈ T.I) :
    ∃ α ∈ aleph1In V, T.Covered p i α := by
  by_cases hn : ∃ x ∈ aleph1In V, ZFSet.pair i x ∈ p
  · obtain ⟨x, hx, h⟩ := hn
    exact T.covered hp hi hx h
  exact ⟨_, omega_mem_aleph1In, _, empty_mem_finSubsetsIn aleph1In_mem,
    fun x hx h ↦ (hn ⟨x, hx, h⟩).elim⟩

/-- A singleton addition preserves every coordinate's local smallness. -/
theorem small_insert (hp : p ∈ T.poset.P) (hx : x ∈ aleph1In V) (ht : t ∈ T.points) :
    T.Small t (insert (ZFSet.pair i x) p) := by
  obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp ht
  obtain ⟨α, ha, e, he, hc⟩ := T.coordinate hp hj
  have hfx : ({x} : ZFSet.{u}) ∈ b3FinSubsetsIn V (aleph1In V) := by
    refine (mem_finSubsetsIn_iff aleph1In_mem).mpr ⟨?_, ?_⟩
    · intro z hz
      rwa [ZFSet.mem_singleton.mp hz]
    simp
  refine ⟨j, hj, y, hy, rfl, α, ha, _, fin_union aleph1In_mem he hfx, fun z hz h ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp h with h | h
  · exact .inl (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp h).2)))
  exact (hc z hz h).imp_left fun h ↦ ZFSet.mem_union.mpr (.inl h)

/-- A promise that does not bar the new point remains live. -/
theorem live_insert (hn : ∀ β ∈ aleph1In V, ¬ T.Bar p i f a x β) :
    T.scheme.Live f a (insert (ZFSet.pair i x) p) := by
  intro β hb
  have h := hn β hb
  unfold Bar at h
  push Not at h
  obtain ⟨γ, hg, hbg, z, hz, hzf, hav, hnz⟩ := h
  refine ⟨γ, hg, hbg, z, hz, hzf, fun y hy hyz ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hy with rfl | h
  · exact (hnz hyz).elim
  exact hav y h hyz

/-- A positive point can be added above any specified bound in a tall coordinate. -/
theorem new_point (hi : i ∈ T.I) (hT : T.Tall i) (hp : p ∈ T.poset.P)
    (ha : α ∈ aleph1In V) :
    ∃ x ∈ aleph1In V, α ∈ x ∧ T.poset.Le (insert (ZFSet.pair i x) p) p := by
  obtain ⟨x, hx, hax, hbar⟩ := T.all_bars_bounded hi hT hp ha
  have hpt : ZFSet.pair i x ∈ T.points := ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
  have hv := trans T.points_mem hpt
  obtain ⟨hm, hs, hc, ht⟩ := T.scheme.system.mem_conds.mp hp
  refine ⟨x, hx, hax, T.scheme.system.le_iff.mpr ⟨T.scheme.system.mem_conds.mpr
    ⟨insert_mem hv hm, ?_, isCountableIn_insert hv hm hc, ?_⟩, hp,
      fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩⟩
  · intro y hy
    rcases ZFSet.mem_insert_iff.mp hy with rfl | h
    · exact ZFSet.mem_union.mpr (.inl hpt)
    exact hs h
  intro t h
  rcases ZFSet.mem_insert_iff.mp h with rfl | h
  · exact Or.inl ⟨hpt, T.small_insert hp hx hpt⟩
  rcases show T.scheme.Test t p from ht _ h with ⟨ht', -⟩ | ⟨u, hu, f, hf, a, ha, rfl, hl, -⟩
  · exact Or.inl ⟨ht', T.small_insert hp hx ht'⟩
  exact T.scheme.promise_iff.mpr ⟨hu, hf, ha, hl, T.live_insert (hbar _ _ _ h)⟩

end Ladder

end TopologyByExample.Forcing.ENS
