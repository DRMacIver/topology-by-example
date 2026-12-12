/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.FlatLimit
public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.FlatShorter

/-!
# A flat inner automorphism of a connected group

If the centralizer is not open, choose shortest representatives in cosets
approaching the identity. Long powers in a fixed compact neighborhood have a
limiting endpoint. Flatness produces roots of the endpoint in the centralizer,
and each sufficiently close representative is shortened by one of these roots.
Thus the centralizer is open. Connectedness finishes the proof.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]

namespace Flat.Control

variable {L : EscapeLength G} (D : Control L)

private def shortest (L : EscapeLength G) (z : G) : Set G :=
  {x | x ≠ 1 ∧ ∀ a : G, Commute z a → L x ≤ L (x * a)}

include D in
private theorem shortest_freq {z : G} (hz : {x | Commute z x} ∉ 𝓝 (1 : G)) :
    NeBot (𝓝[shortest L z] (1 : G)) := by
  rw [nhdsWithin_neBot]
  intro W hw
  obtain ⟨ε, hε, hW⟩ := L.small W hw
  have hn : {x | L x < min ε D.r} ∈ 𝓝 (1 : G) :=
    (isOpen_lt L.continuous continuous_const).mem_nhds
      (show L 1 < min ε D.r by rw [L.one]; exact lt_min hε D.rpos)
  obtain ⟨x, hx, he⟩ : ∃ x, L x < min ε D.r ∧ ¬ Commute z x := by
    by_contra! he
    exact hz (mem_of_superset hn fun x hx ↦ he x hx)
  let A := {y : G | Commute z (x⁻¹ * y)}
  have hA : IsClosed A := isClosed_eq
    (continuous_const.mul (continuous_const.mul continuous_id))
    ((continuous_const.mul continuous_id).mul continuous_const)
  have hx' : x ∈ {y | L y ≤ D.r} ∩ A := by
    exact ⟨(lt_min_iff.mp hx).2.le, by simp [A]⟩
  obtain ⟨y, ⟨hy, hc⟩, hmin⟩ := (D.compact.inter_right hA).exists_isMinOn
    ⟨x, hx'⟩ L.continuous.continuousOn
  refine ⟨y, hW y ((hmin hx').trans_lt (lt_min_iff.mp hx).1), ?_, ?_⟩
  · intro e
    subst y
    have hi : Commute z x⁻¹ := by simpa [A] using hc
    exact he (by simpa using hi.inv_right)
  · intro a ha
    by_cases ht : L (y * a) ≤ D.r
    · have hi : Commute z (x⁻¹ * y) := hc
      exact hmin ⟨ht, show Commute z (x⁻¹ * (y * a)) from
        by rw [← mul_assoc]; exact hi.mul_right ha⟩
    exact le_trans hy (le_of_not_ge ht)

include D in
private theorem commute_nhds (z : G) (hz : FlatAt L z) :
    {x | Commute z x} ∈ 𝓝 (1 : G) := by
  by_contra he
  have := D.shortest_freq he
  let U := Ultrafilter.of (𝓝[shortest L z] (1 : G))
  have hu : (U : Filter G) ≤ 𝓝 1 := (Ultrafilter.of_le _).trans nhdsWithin_le_nhds
  have hf : shortest L z ∈ (U : Filter G) := Ultrafilter.of_le _ self_mem_nhdsWithin
  obtain ⟨m, δ, hd, hr, hm, hs⟩ := D.scale
  let N (x : G) := ⌊δ / L x⌋₊
  have hN (x : G) : N x * L x ≤ δ := by
    by_cases hx : x = 1
    · simpa [hx, L.one] using hd.le
    exact (le_div_iff₀ (L.pos x hx)).mp (Nat.floor_le (div_nonneg hd.le (L.nonneg x)))
  obtain ⟨b, hb, hroot⟩ := D.limit_roots hu hz hr hN
  have hsmall : ∀ᶠ x in (U : Filter G), L x < δ / 2 :=
    hu ((isOpen_lt L.continuous continuous_const).mem_nhds
      (show L 1 < δ / 2 by rw [L.one]; exact half_pos hd))
  have hbound : ∀ᶠ x in (U : Filter G), L (x ^ N x * b⁻¹) < δ * δ := by
    have hlim := L.continuous.continuousAt.tendsto.comp (hb.mul_const b⁻¹)
    exact hlim.eventually (gt_mem_nhds (by simpa [L.one] using mul_pos hd hd))
  obtain ⟨x, ⟨hne, hmin⟩, hx, hclose⟩ :=
    ((eventually_mem_set.mpr hf).and (hsmall.and hbound)).exists
  have hx' := L.pos x hne
  have hn : 0 < N x := Nat.floor_pos.mpr ((le_div_iff₀ hx').mpr (by linarith))
  have hl : δ / 2 ≤ N x * L x := by
    have ht : δ < ((N x : ℝ) + 1) * L x :=
      (div_lt_iff₀ hx').mp (Nat.lt_floor_add_one _)
    linarith
  obtain ⟨a, ha, ha', heq⟩ := hroot (N x) hn
  exact (hmin a⁻¹ ha.inv_right).not_gt (D.shorter hr hm hs hn hl (hN x)
    (by rwa [L.inv]) (by rw [inv_pow, heq]; exact hclose.le))

end Flat.Control

/-- A flat inner automorphism is trivial in a connected locally compact group
equipped with an escape length and a quadratic commutator estimate. -/
theorem central_of_flat [LocallyCompactSpace G] [ConnectedSpace G]
    (L : EscapeLength G) (h : CommBound L) (z : G) (hz : FlatAt L z) :
    ∀ x, z * x = x * z := by
  obtain ⟨D⟩ := Flat.control L h
  let H := Subgroup.centralizer ({z} : Set G)
  have hn : (H : Set G) ∈ 𝓝 (1 : G) := mem_of_superset (D.commute_nhds z hz)
    fun x hx ↦ Subgroup.mem_centralizer_iff.mpr fun y hy ↦ by
      rw [Set.mem_singleton_iff.mp hy]
      exact hx
  have ho := H.isOpen_of_mem_nhds hn
  have he := (isClopen_iff.mp ⟨H.isClosed_of_isOpen ho, ho⟩).resolve_left
    (Set.Nonempty.ne_empty ⟨1, H.one_mem⟩)
  intro x
  have hx : x ∈ H := Set.eq_univ_iff_forall.mp he x
  exact Subgroup.mem_centralizer_iff.mp hx z rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
