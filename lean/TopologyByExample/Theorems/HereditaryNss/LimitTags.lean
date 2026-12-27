/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Box
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Paired limits in the kernel

For a fixed central element intersect the closed conditions for longer and
longer lists of powers. The resulting point is in the kernel, and so is
its translate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Common limits of the two families differing by one fixed factor. -/
theorem paired_limits [T2Space G] {K : Subgroup G} {V : Set G} (hv : IsCompact V)
    (hp : ∀ g : G, (∀ n : ℕ, g ^ n ∈ V) → g ∈ K)
    {D E : Subgroup G} {k : G} (hk : k ∈ K)
    (h : ∀ n : ℕ, ∃ x, (∀ m ≤ n + 1, x ^ m ∈ V) ∧ x ∈ D ∧ x * k ∈ E) :
    ∃ y ∈ (K : Set G) ∩ D.topologicalClosure, y * k ∈ (K : Set G) ∩ E.topologicalClosure := by
  let T (n : ℕ) := V ∩ (D.topologicalClosure : Set G) ∩
    ((fun y ↦ y * k) ⁻¹' (E.topologicalClosure : Set G)) ∩
    ⋂ m ≤ n, {y : G | y ^ m ∈ V}
  have ht (n : ℕ) : IsClosed (T n) := by
    refine ((hv.isClosed.inter D.isClosed_topologicalClosure).inter
      (E.isClosed_topologicalClosure.preimage (continuous_mul_const _))).inter ?_
    exact isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦
      hv.isClosed.preimage (continuous_id.pow m)
  have hd : Antitone T := by
    intro n m hn x hx
    exact ⟨hx.1, mem_iInter₂.mpr fun j hj ↦ mem_iInter₂.mp hx.2 j (hj.trans hn)⟩
  have hne (n : ℕ) : (T n).Nonempty := by
    obtain ⟨x, hx, hd, he⟩ := h n
    exact ⟨x, ⟨⟨by simpa using hx 1 (Nat.succ_le_succ (Nat.zero_le n)),
      D.le_topologicalClosure hd⟩, E.le_topologicalClosure he⟩,
      mem_iInter₂.mpr fun m hm ↦ hx m (hm.trans (Nat.le_succ _))⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    T hd.directed_ge hne (fun n ↦ hv.of_isClosed_subset (ht n) fun _ h ↦ h.1.1.1) ht
  have h₀ := (mem_iInter.mp hx 0).1
  have hkx := hp x fun n ↦ mem_iInter₂.mp (mem_iInter.mp hx n).2 n le_rfl
  exact ⟨x, ⟨hkx, h₀.1.2⟩, K.mul_mem hkx hk, h₀.2⟩

omit [TopologicalSpace G] [IsTopologicalGroup G] in
/-- Finitely many possible limits permit only finitely many quotients. -/
theorem finite_tags {P Q : Set G} (hp : P.Finite) (hq : Q.Finite)
    {t : ℕ → G} (ht : ∀ i, ∃ y ∈ P, y * t i ∈ Q) : (range t).Finite := by
  refine ((hp.prod hq).image fun p ↦ p.1⁻¹ * p.2).subset ?_
  rintro _ ⟨i, rfl⟩
  obtain ⟨y, hy, hk⟩ := ht i
  exact ⟨(y, y * t i), ⟨hy, hk⟩, inv_mul_cancel_left _ _⟩

end TopologyByExample.HereditaryNss
