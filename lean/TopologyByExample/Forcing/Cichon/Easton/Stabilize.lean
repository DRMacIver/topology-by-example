/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Easton.Clique
public import TopologyByExample.Forcing.Preservation.CCC
public import TopologyByExample.Forcing.Preservation.Closed

/-!
# Stabilizing a monotone family of antichains

Label a condition of the closed order by a condition of the ccc order.
Suppose the labels of each condition form an antichain and are inherited
by stronger conditions. A maximal family of comparable conditions with
distinct labels is countable. Below a common lower bound, no additional
label can appear.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Easton

open TransitiveModel ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}
  {p E : ZFSet.{u}}

private def Adjacent (P : ForcingPoset M) (a b : ZFSet.{u}) : Prop :=
  ∃ x q, a = pair x q ∧ ∃ y r, b = pair y r ∧ x ≠ y ∧ (P.Le q r ∨ P.Le r q)

private theorem adjacent_definable (P : ForcingPoset M) : Definable2 M (Adjacent P) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∃ x q, ρ 0 = pair x q ∧ ∃ y r, ρ 1 = pair y r ∧
        x ≠ y ∧ (pair q r ∈ ρ 2 ∨ pair r q ∈ ρ 2)) :=
    PureDelta0.bex_pair 0 (PureDelta0.bex_pair 3
      ((PureDelta0.eq 3 1).not.and
        ((PureDelta0.pair_mem 2 0 6).or (PureDelta0.pair_mem 0 2 6))))
  exact (h.toDefinable2 (M := M) [P.le] (by simp [P.le_mem])).of_iff fun _ _ ↦ Iff.rfl

private theorem adjacent_symm {a b : ZFSet.{u}} (h : Adjacent P a b) : Adjacent P b a := by
  obtain ⟨x, q, rfl, y, r, rfl, hne, hc⟩ := h
  exact ⟨y, r, rfl, x, q, rfl, hne.symm, hc.symm⟩

private theorem adjacent_pair {x q y r : ZFSet.{u}} (h : Adjacent P (pair x q) (pair y r)) :
    x ≠ y ∧ (P.Le q r ∨ P.Le r q) := by
  obtain ⟨x', q', ha, y', r', hb, h⟩ := h
  obtain ⟨rfl, rfl⟩ := pair_inj.mp ha
  obtain ⟨rfl, rfl⟩ := pair_inj.mp hb
  exact h

/-- A maximal partial choice of comparable witnesses for distinct labels. -/
private theorem witnesses (Q : ForcingPoset M) (hE : E ∈ M) (hp : p ∈ P.P) :
    ∃ F ∈ M, IsFunction F ∧
      (∀ x q, pair x q ∈ F → x ∈ Q.P ∧ P.Le q p ∧ pair q x ∈ E) ∧
      (∀ q ∈ ran F, ∀ r ∈ ran F, P.Le q r ∨ P.Le r q) ∧
      ∀ x ∈ Q.P, ∀ t, P.Le t p → pair t x ∈ E →
        (∀ q ∈ ran F, P.Le t q) → x ∈ dom F := by
  let R (x q : ZFSet.{u}) := P.Le q p ∧ pair q x ∈ E
  let S := pairSep R Q.P P.P
  have hR : Definable2 M R := (((P.delta0_le 2 0).spec (trans P.P_mem hp)).and
    (Delta0Pred.pair_mem_const trans nonempty hE 1 0)).toDefinable
  obtain ⟨F, hF, hs, hc, hm⟩ := exists_max_clique_in (pairSep_mem hR Q.P_mem P.P_mem)
    (adjacent_definable P) fun _ _ _ _ ↦ adjacent_symm
  have hf : IsFunction F := by
    constructor
    · intro a ha
      obtain ⟨x, -, q, -, heq, -⟩ := mem_pairSep.mp (hs ha)
      exact ⟨x, q, heq⟩
    · intro x q r hq hr
      by_contra hn
      exact (adjacent_pair (hc _ hq _ hr fun h ↦ hn (pair_inj.mp h).2)).1 rfl
  have hmem (x q : ZFSet.{u}) (h : pair x q ∈ F) : x ∈ Q.P ∧ R x q := by
    obtain ⟨x', hx', q', -, heq, hR'⟩ := mem_pairSep.mp (hs h)
    obtain ⟨rfl, rfl⟩ := pair_inj.mp heq
    exact ⟨hx', hR'⟩
  refine ⟨F, hF, hf, hmem, ?_, ?_⟩
  · intro q hq r hr
    obtain ⟨x, hx⟩ := mem_ran.mp hq
    obtain ⟨y, hy⟩ := mem_ran.mp hr
    by_cases he : pair x q = pair y r
    · obtain ⟨rfl, rfl⟩ := pair_inj.mp he
      exact .inl (.refl (hmem _ _ hx).2.1.mem_left)
    exact (adjacent_pair (hc _ hx _ hy he)).2
  · intro x hx t ht htx hle
    by_contra hn
    have hxt : pair x t ∈ S := mem_pairSep.mpr ⟨x, hx, t, ht.mem_left, rfl, ht, htx⟩
    refine hn (mem_dom.mpr ⟨t, hm _ hxt ?_⟩)
    intro a ha
    obtain ⟨y, r, rfl⟩ := hf.1 a ha
    exact ⟨x, t, rfl, y, r, rfl, fun h ↦ hn (h ▸ mem_dom.mpr ⟨r, ha⟩),
      .inl (hle r (mem_ran.mpr ⟨y, ha⟩))⟩

/-- If labels are monotone and form antichains below `p`, some condition
below `p` carries all the labels any further refinement could have. -/
theorem stabilize (hc : IsSigmaClosed M P) (hq : HasCCC M Q)
    (hE : E ∈ M) (hm : ∀ q r x, P.Le r q → pair q x ∈ E → pair r x ∈ E)
    (hp : p ∈ P.P) (ha : ∀ q ∈ P.P, P.Le q p → ∀ x ∈ Q.P, ∀ y ∈ Q.P,
      x ≠ y → pair q x ∈ E → pair q y ∈ E → Q.Incompat x y) :
    ∃ t ∈ P.P, P.Le t p ∧ ∀ r ∈ P.P, P.Le r t → ∀ x ∈ Q.P, pair r x ∈ E → pair t x ∈ E := by
  obtain ⟨F, hF, hf, hs, ht, hmax⟩ := witnesses Q hE hp
  have hle : ∀ q ∈ ran F, P.Le q p := by
    intro q hq
    obtain ⟨x, hx⟩ := mem_ran.mp hq
    exact (hs x q hx).2.1
  have hd : Q.IsAntichain (dom F) := by
    constructor
    · intro x hx
      obtain ⟨q, hq⟩ := mem_dom.mp hx
      exact (hs x q hq).1
    intro x hx y hy hn
    obtain ⟨q, hq⟩ := mem_dom.mp hx
    obtain ⟨r, hr⟩ := mem_dom.mp hy
    obtain ⟨hx, hqp, hqx⟩ := hs _ _ hq
    obtain ⟨hy, hrp, hry⟩ := hs _ _ hr
    rcases ht q (mem_ran.mpr ⟨x, hq⟩) r (mem_ran.mpr ⟨y, hr⟩) with h | h
    · exact ha q hqp.mem_left hqp x hx y hy hn hqx (hm _ _ _ h hry)
    · exact ha r hrp.mem_left hrp x hx y hy hn (hm _ _ _ h hqx) hry
  have hn : IsCountableIn M (ran F) := by
    refine isCountableIn_of_hasSurjectionIn (ran_mem hF) (dom_mem hF)
      ⟨F, hF, hf.isFunc_dom_ran, ?_⟩ (hq _ (dom_mem hF) hd)
    intro q hq
    obtain ⟨x, hx⟩ := mem_ran.mp hq
    exact ⟨x, mem_dom.mpr ⟨q, hx⟩, hx⟩
  obtain ⟨t, ht, htp, hl⟩ := hc.chain_bound hp (ran_mem hF) hn hle ht
  refine ⟨t, ht, htp, fun r _ hrt x hx hrx ↦ ?_⟩
  obtain ⟨q, hq⟩ := mem_dom.mp (hmax x hx r (hrt.trans htp) hrx
    fun q hq ↦ hrt.trans (hl q hq))
  exact hm _ _ _ (hl q (mem_ran.mpr ⟨x, hq⟩)) (hs x q hq).2.2

end TopologyByExample.Forcing.Easton
