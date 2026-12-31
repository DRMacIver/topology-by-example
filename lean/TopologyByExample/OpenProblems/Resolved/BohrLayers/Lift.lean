/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Graph

/-!
# Extending a partial graph by a coset of order p

A maximal-height representative has a lift in the target with at
least that height. All new pairs with coefficient prime to p respect
heights by maximality. The other pairs were already in the graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {p b k : ℕ}
    {R : AddSubgroup (D × E)} {x : D} {y : E}

theorem Valid.lift (h : Valid p b R) (hb : 0 < b) (hx : p ^ b • x = 0)
    (hc : Choice (dom R) p k x) :
    ∃ y, (p • x, p • y) ∈ R ∧ p ^ b • y = 0 ∧ y ∈ multiplesOf E (p ^ k) := by
  obtain ⟨z, hz⟩ := mem_dom.mp hc.times
  have hi : p • x ∈ multiplesOf D (p ^ (k + 1)) := by
    obtain ⟨u, hu⟩ := hc.high
    refine ⟨u, ?_⟩
    change p ^ (k + 1) • u = p • x
    rw [pow_succ', mul_smul, show p ^ k • u = x from hu]
  obtain ⟨v, hv⟩ := (h _ _ hz).height _ hi
  change p ^ (k + 1) • v = z at hv
  rw [pow_succ', mul_smul] at hv
  refine ⟨p ^ k • v, hv ▸ hz, ?_, ⟨v, rfl⟩⟩
  have he : p ^ (b - 1) • (p • x) = 0 := by
    rw [← mul_smul, ← pow_succ, Nat.sub_add_cancel hb, hx]
  have h' := R.nsmul_mem hz (p ^ (b - 1))
  change (p ^ (b - 1) • (p • x), p ^ (b - 1) • z) ∈ R at h'
  have ht := (h _ _ h').zero he
  rwa [← hv, ← mul_smul, ← pow_succ, Nat.sub_add_cancel hb] at ht

theorem Valid.adjoin (h : Valid p b R) (hp : p.Prime) (hx : p ^ b • x = 0)
    (hc : Choice (dom R) p k x) (hy : (p • x, p • y) ∈ R) (hz : p ^ b • y = 0)
    (hk : y ∈ multiplesOf E (p ^ k)) :
    Valid p b (R ⊔ AddSubgroup.zmultiples (x, y)) := by
  intro u v huv
  obtain ⟨⟨a, d⟩, had, z, hz', he⟩ := AddSubgroup.mem_sup.mp huv
  obtain ⟨n, rfl⟩ := AddSubgroup.mem_zmultiples_iff.mp hz'
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj
    (show (a + n • x, d + n • y) = (u, v) from he)
  by_cases hn : (p : ℤ) ∣ n
  · apply h
    obtain ⟨m, rfl⟩ := hn
    have he : ((p : ℤ) * m) • (x, y) ∈ R := by
      rw [mul_comm, mul_smul, natCast_zsmul]
      exact R.zsmul_mem hy m
    exact R.add_mem had he
  obtain ⟨hne, hle⟩ := hc.coefficient hp (mem_dom.mpr ⟨d, had⟩) hn
  refine ⟨?_, ?_, fun e ↦ (hne e).elim, fun i hi ↦ ?_⟩
  · rw [smul_add, (h _ _ had).source, smul_comm, hx, smul_zero, add_zero]
  · rw [smul_add, (h _ _ had).target, smul_comm, hz, smul_zero, add_zero]
  have hdiv := pow_dvd_pow p (hle i hi)
  have hx' := (multiplesOf D _).zsmul_mem (multiple_mono hdiv hc.high) n
  have hd := (h _ _ had).height i (((multiplesOf D _).add_mem_cancel_right hx').mp hi)
  exact (multiplesOf E _).add_mem hd ((multiplesOf E _).zsmul_mem (multiple_mono hdiv hk) n)

end TopologyByExample.OpenProblems.Resolved.BohrLayers
