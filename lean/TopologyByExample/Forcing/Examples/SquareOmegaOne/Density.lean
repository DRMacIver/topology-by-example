/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SquareOmegaOne.Omega1Chain

/-!
# Density of the poset of initial segments

Below any condition there is a condition whose top is at least any given `δ < ω₂^M`. The proof is
by induction on `δ`. At successor stages the one-point extension is used. At a limit stage `δ`
there is, in `M`, a surjection `g : ω₁ → δ`; the chain builder is run with the property
`g ξ ⊆ top y`, and the canonical bound of the chain has top at least `δ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Density

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem ord_mem_zfSucc_of_subset {a b : ZFSet.{u}} (ha : ZFSet.IsOrdinal a)
    (hb : ZFSet.IsOrdinal b) (h : a ⊆ b) : a ∈ zfSucc b := by
  rw [mem_zfSucc]
  rcases ZFSet.IsOrdinal.mem_trichotomous ha hb with h1 | h1 | h1
  · exact Or.inr h1
  · exact Or.inl h1
  · exact (ZFSet.mem_irrefl _ (h h1)).elim

theorem sqPoset_dense_top : ∀ δ : ZFSet.{u}, δ ∈ aleph2In M → ∀ p ∈ sqCondSet M,
    ∃ q ∈ sqCondSet M, p ⊆ q ∧ δ ⊆ sqTop q := by
  intro δ
  induction δ using ZFSet.inductionOn with
  | _ δ ih =>
  intro hδ p hp
  have hδo : ZFSet.IsOrdinal δ := (isOrdinal_aleph2In (M := M)).mem hδ
  have hsub : ∀ y ∈ δ, y ∈ aleph2In M := fun y hy =>
    (isOrdinal_aleph2In (M := M)).isTransitive _ hδ hy
  rcases ordinal_cases hδo with h0 | ⟨γ, hs⟩ | hl
  · exact ⟨p, hp, fun _ h => h, by rw [h0]; exact fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  · have hγ : γ ∈ δ := by rw [hs]; exact mem_zfSucc_self γ
    obtain ⟨q₁, hq₁, hpq₁, hγq₁⟩ := ih γ hγ (hsub γ hγ) p hp
    obtain ⟨hq₁M, hq₁C⟩ := mem_sqCondSet_iff.mp hq₁
    obtain ⟨hC, hM', hsub', htop⟩ := isSqCond_sqExt hq₁C hq₁M
    refine ⟨sqExt q₁, mem_sqCondSet_iff.mpr ⟨hM', hC⟩, hpq₁.trans hsub', ?_⟩
    rw [htop, hs]
    intro z hz
    rcases mem_zfSucc.mp hz with rfl | hz
    · exact ord_mem_zfSucc_of_subset ((isOrdinal_aleph2In (M := M)).mem (hsub _ hγ))
        hq₁C.isOrdinal_top hγq₁
    · exact mem_zfSucc.mpr (Or.inr (hγq₁ hz))
  · have hδM : δ ∈ M := TransitiveModel.trans aleph2In_mem hδ
    have h0δ : (∅ : ZFSet.{u}) ∈ δ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hδo with h | h | h
      · exact h
      · exact (hl.2.1 h.symm).elim
      · exact (ZFSet.notMem_empty _ h).elim
    obtain ⟨g, hgM, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hδM aleph1In_mem h0δ
      (hasInjectionIn_of_mem_cardSuccIn (M := M) aleph1In_mem hδ)
    let Good : ZFSet.{u} → ZFSet.{u} → Prop := fun ξ y =>
      ∀ w ∈ M, ZFSet.pair ξ w ∈ g → ∀ z ∈ M, TopRel M y z → w ⊆ z
    have hGoodDef : Definable2 M Good := by
      have hT := TransitiveModel.trans (M := M)
      have hNe := TransitiveModel.nonempty (M := M)
      exact (DefinablePred.all ((Delta0Pred.pair_mem_const hT hNe hgM 1 0).toDefinable.imp
        (DefinablePred.all ((definablePred_topRel 3 0).imp
          (Delta0Pred.subset hT hNe 1 0).toDefinable)))).of_iff fun _ _ => by
        simp only [Good, envCons_zero, envCons_succ]
    have hGoodEx : ∀ ξ ∈ aleph1In M, ∀ y₀ ∈ sqCondSet M, p ⊆ y₀ →
        ∃ y ∈ sqCondSet M, y₀ ⊆ y ∧ Good ξ y := by
      intro ξ hξ y₀ hy₀ _
      obtain ⟨w, hw, huniq⟩ := hgSurj.1.2 ξ hξ
      have hwδ : w ∈ δ := (ZFSet.pair_mem_prod.mp (hgSurj.1.1 hw)).2
      obtain ⟨y, hy, hy₀y, hwy⟩ := ih w hwδ (hsub w hwδ) y₀ hy₀
      refine ⟨y, hy, hy₀y, fun w' _ hw' z _ hz => ?_⟩
      have hww : w' = w := huniq w' hw'
      rw [hww, (topRel_iff (mem_sqCondSet_iff.mp hy).2).mp hz]
      exact hwy
    obtain ⟨c, t, D, hpc, hcGood⟩ := exists_omega1_chain hp hGoodDef hGoodEx
    obtain ⟨q, hq, hsubq, htop⟩ := D.exists_bound
    have h0ω₁ : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In (zfNat_mem_omega 0)
    refine ⟨q, hq, (hpc ∅ h0ω₁).trans (hsubq ∅ h0ω₁), ?_⟩
    intro γ hγ
    rw [htop]
    obtain ⟨ξ, hξ, hξγ⟩ := hgSurj.2 γ hγ
    have hcξ := (chain_cond D.c_func hξ).2
    have hγt : γ ⊆ apply t ξ := by
      have := hcGood ξ hξ γ (TransitiveModel.trans hδM hγ) hξγ (apply t ξ)
        (TransitiveModel.trans aleph2In_mem (D.t_mem_aleph2 hξ))
        ((topRel_iff hcξ).mpr (D.t_eq ξ hξ))
      exact this
    have := ord_mem_zfSucc_of_subset (hδo.mem hγ) (D.t_ordinal hξ) hγt
    rcases mem_zfSucc.mp this with rfl | h
    · exact D.t_mem_sup hξ
    · exact D.mem_sup.mpr ⟨ξ, hξ, h⟩

end Density

end TopologyByExample.Forcing
