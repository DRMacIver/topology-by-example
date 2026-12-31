/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Total
public import TopologyByExample.Forcing.Proper.Definition

/-!
# Prescriptions for a submodel below the limiting height

At any earlier height we can reserve all the required values of the limiting
ladder for a finite list of colourings. Earlier prescriptions retain priority.
Only the part of a finite assignment in a model is relevant to its conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P E L F p q t θ N δ b : ZFSet.{u}}

/-- Inclusion of the part of the assignment in the model suffices. -/
theorem Assignment.respects_of_cut (ht : Assignment V t) (hN : Model V θ N) (hP : P ∈ N)
    (hq : q ⊆ N) (htq : t ∩ N ⊆ q) : Respects q t := by
  obtain ⟨Φ, -, -, -, β, -, hs⟩ := ht.bounded
  rintro f y k h ⟨k', -, hk'⟩
  have hk := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hs h)).2).2
  obtain ⟨hf, hyk⟩ := hN.unpair (hq hk')
  have hy := (hN.unpair hyk).1
  exact htq (ZFSet.mem_inter.mpr ⟨h, hN.pair hf
    (hN.pair hy (hN.countable_subset (hN.omega_mem hP) isCountableIn_omega hk))⟩)

/-- Finite prescriptions suffice to keep the ladder of `δ` for a step bounded by `b`. -/
theorem System.commit (S : System V E L) (hb : b ∈ δ) (ht : Assignment V t)
    (hp : Respects p t) (hF : F ∈ V) (hf : Set.Finite {f | f ∈ F})
    (hc : ∀ f ∈ F, Colour (aleph1In V) f) :
    ∃ s, Assignment V s ∧ Respects p s ∧ ∀ q, Low b q → Respects q s →
      Respects q t ∧ (δ ∈ E → Keeps δ L F (p ∪ t) q) := by
  by_cases hE : δ ∈ E
  swap
  · exact ⟨t, ht, hp, fun _ _ ht ↦ ⟨ht, fun h ↦ (hE h).elim⟩⟩
  obtain ⟨-, s, hs, -, h⟩ := S.ladder_assignment hE hb hF hf hc (p ∪ t)
  have hnew {f y k : ZFSet.{u}} (hz : cell f y k ∈ s) : ¬ Def p f y ∧ ¬ Def t f y := by
    have hno := (h.mp hz).2.2.2.1
    exact ⟨fun ⟨k, hk, h⟩ ↦ hno ⟨k, hk, ZFSet.mem_union.mpr (.inl h)⟩,
      fun ⟨k, hk, h⟩ ↦ hno ⟨k, hk, ZFSet.mem_union.mpr (.inr h)⟩⟩
  refine ⟨_, ht.union hs (fun _ _ _ hz ↦ (hnew hz).2), fun f y k hz hd ↦
    (ZFSet.mem_union.mp hz).elim (fun h ↦ hp f y k h hd) (fun h ↦ ((hnew h).1 hd).elim),
    fun q hq hqs ↦ ⟨fun f y k hz ↦ hqs f y k (ZFSet.mem_union.mpr (.inl hz)), ?_⟩⟩
  rintro _ f hf n hn y _ k hk hy hc hp hd
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨k', hk'ω, hk'⟩ := hd
  exact hqs f y k (ZFSet.mem_union.mpr (.inr (h.mpr
    ⟨hf, ZFSet.mem_sep.mpr ⟨hq _ _ hk' _ _ rfl, n, hy⟩, hk, hp, n, hy, hc⟩))) ⟨k', hk'ω, hk'⟩

/-- Total genericity passes to stronger conditions. -/
theorem TotalOver.mono (h : TotalOver P N p) (hpq : p ⊆ q) : TotalOver P N q := by
  intro D hD hs hd
  obtain ⟨r, hr, hrN, hrp⟩ := h D hD hs hd
  exact ⟨r, hr, hrN, fun _ h ↦ hpq (hrp h)⟩

/-- Total genericity is expressible by a bounded formula. -/
theorem pureDelta0_totalOver (P N p : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ TotalOver (ρ P) (ρ N) (ρ p)) :=
  .ball N ((PureDelta0.ball 0 (PureDelta0.mem 0 (P + 2))).imp
    ((PureDelta0.ball (P + 1) (.bex 1 (PureDelta0.subset 1 0))).imp
      (.bex 0 ((PureDelta0.mem 0 (N + 2)).and (PureDelta0.subset 0 (p + 2))))))

/-- Total genericity implies ordinary genericity. -/
theorem TotalOver.generic {x : ZFSet.{u}} (h : TotalOver (conds V x) N p) (hp : p ∈ conds V x) :
    IsNGenericIn V (ladderPoset V x) N p := by
  refine ⟨hp, fun D hD hs hd r hr ↦ ?_⟩
  obtain ⟨a, ha, haN, hap⟩ := h.meets hD hs hd
  exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, haN⟩, r, hr.mem_left,
    (ladderPoset V x).le_refl _ hr.mem_left, hr.trans (le_iff.mpr ⟨hp, hs ha, hap⟩)⟩

end TopologyByExample.Forcing.LadderPoset
