/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.LocalFormula
public import TopologyByExample.Forcing.Laver.LocalNarrow

/-!
# Simultaneous narrowing and protection at a successor stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverIterLocal

variable {M : CTM.{u}} {ξ : ZFSet.{u}} {hξ : ξ ∈ aleph2In M.carrier}
  {G : Set ZFSet.{u}} {p q r A C : ZFSet.{u}}

/-- Replacing a prefix preserves the remaining active entries. -/
theorem concat_apply {δ : ZFSet.{u}} (hp : IsFunction p)
    (hf : IsFunction (csIterConcat r δ p)) (hd : ξ ∈ dom p) (hx : ξ ∉ δ) :
    apply (csIterConcat r δ p) ξ = apply p ξ :=
  apply_eq_of_mem hf (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
    ⟨pair_apply_mem hp hd, ξ, _, rfl, hx⟩)))

/-- Shrink the initial segment so that every compatible antichain index is in C,
while retaining the protected nodes at the last stage. -/
theorem pullback (hG : IsGeneric (prev M hξ) G)
    (hp : p ∈ (succPoset M hξ).P) (hdp : ξ ∈ dom p) (hgp : restrict p ξ ∈ G)
    (hA : A ∈ M.carrier) (hd : ∀ a ∈ A, ξ ∈ dom a)
    (hpred : IsPredenseBelow (succPoset M hξ) A p)
    (hC : C ∈ M.carrier) {n : ℕ} {S : ZFSet.{u}}
    (hS : LaverLeAt (M.extend _ hG).carrier (zfNat n) S (val G (apply p ξ)))
    (hc : ∀ a ∈ A, restrict a ξ ∈ G →
      ((stage M hξ).eval hG).Compat S (val G (apply a ξ)) → a ∈ C) :
    ∃ r, (succPoset M hξ).Le r p ∧ LaverIterKeep M hξ (zfNat n) r p ∧
      IsPredenseBelow (succPoset M hξ) C r := by
  let L := laverIterSpec M
  have hs : ((stage M hξ).eval hG).Le S (val G (apply p ξ)) := by
    rw [stage_eq hG]
    exact laverPoset_le_iff.mpr ⟨hS.1, hS.2.1, hS.2.2.1⟩
  obtain ⟨q, hq, hg, rfl⟩ := lift_tree hG hp hdp hgp hs
  have hdq := ((csIterPoset_le_iff L (succ_mem M hξ)).mp hq).2.2.1 hdp
  have hn : zfNat n ∈ M.carrier :=
    M.model.trans TransitiveModel.omega_mem (zfNat_mem_omega n)
  obtain ⟨t, ht, hkeep⟩ := (keep_formula _ hn (last_mem hp hdp)).2 _
    (last_mem hq.mem_left hdq) G hG hS
  obtain ⟨s, hsG, hsq, hst⟩ := hG.directed hg ht
  let B := ZFSet.sep (fun a ↦ a ∉ C) A
  have hB : B ∈ M.carrier :=
    TransitiveModel.sep_mem_of_definable (P := fun a ↦ a ∉ C)
      (Delta0Pred.mem_const hC 0).not.toDefinable hA
  have hm : ∀ a ∈ projected M hξ q B, a ∉ G := by
    intro v hv hvG
    obtain ⟨-, w, -, rfl, hwq, a, ha, hwa⟩ := ZFSet.mem_sep.mp hv
    obtain ⟨haA, haC⟩ := ZFSet.mem_sep.mp ha
    have hle := csIter_le_restrict L (ZFSet.mem_insert_of_mem _ hξ) (succ_mem M hξ) hwa
    exact haC (hc a haA (hG.upward hvG hle.mem_right hle)
      (eval_compat hG hdq (hd a haA) hwq hwa hvG))
  obtain ⟨v, hv, hvs, hav⟩ := avoid hG hsG (projected_mem hq.mem_left hB) hm
  obtain ⟨hr, hres, hrq, -⟩ := csIterConcat_props L (ZFSet.mem_insert_of_mem _ hξ)
    (succ_mem M hξ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) (hG.subset hv) hq.mem_left
    (hvs.trans hsq)
  have he := concat_apply ((mem_csIterP L (succ_mem M hξ)).mp hq.mem_left).2.1
    ((mem_csIterP L (succ_mem M hξ)).mp hr).2.1 hdq (ZFSet.mem_irrefl ξ)
  refine ⟨_, hrq.trans hq, fun H hH hh ↦ ?_, fun d hd' ↦ ?_⟩
  · rw [he]
    rw [hres] at hh
    exact hkeep H hH (hH.upward hh (hG.subset ht) (hvs.trans hst))
  obtain ⟨a, ha, w, hw, hwd, hwa⟩ := hpred _ ((hd'.trans hrq).trans hq)
  have hac : a ∈ C := by
    by_contra h
    have hle := csIter_le_restrict L (ZFSet.mem_insert_of_mem _ hξ)
      (succ_mem M hξ) (hwd.trans hd')
    rw [hres] at hle
    exact hav _ (ZFSet.mem_sep.mpr ⟨hle.mem_left, w, hw, rfl,
      (hwd.trans hd').trans hrq, a, ZFSet.mem_sep.mpr ⟨ha, h⟩, hwa⟩)
      (ForcingPoset.Compat.of_le hle).symm
  exact ⟨a, hac, w, hw, hwd, hwa⟩

/-- Narrow a coloured antichain at a successor stage to a countable predense
subfamily covered by a bounded list of colours. -/
theorem narrow_successor (hp : p ∈ (succPoset M hξ).P) (hdp : ξ ∈ dom p)
    (hA : A ∈ M.carrier) (ha : (succPoset M hξ).IsAntichain A)
    (hd : ∀ a ∈ A, ξ ∈ dom a) (hpred : IsPredenseBelow (succPoset M hξ) A p)
    (n : ℕ) {ι : Type} [Finite ι] (D : ι → ZFSet.{u}) (hD : ∀ i, D i ∈ M.carrier)
    (hs : ∀ i, D i ⊆ A) (hcov : ∀ a ∈ A, ∃ i, a ∈ D i) :
    ∃ r, (succPoset M hξ).Le r p ∧ LaverIterKeep M hξ (zfNat n) r p ∧
      ∃ C ∈ M.carrier, IsCountableIn M.carrier C ∧ C ⊆ A ∧
        IsPredenseBelow (succPoset M hξ) C r ∧
          ∃ f : Fin (laverWidth n) → ι, C ⊆ colours (D ∘ f) := by
  have hr := (csIter_le_restrict (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hξ)
    (succ_mem M hξ) (.refl hp)).mem_left
  obtain ⟨G, hG, hgp⟩ := exists_generic M (prev M hξ) hr
  obtain ⟨S, hS, C, hC, hc, hca, f, hcf, hf⟩ :=
    narrow_fibre hG hp hdp hgp hA ha hd hpred n D hD hs hcov
  obtain ⟨r, hr, hrk, hrc⟩ := pullback hG hp hdp hgp hA hd hpred hC hS hf
  exact ⟨r, hr, hrk, C, hC, hc, hca, hrc, f, hcf⟩

end TopologyByExample.Forcing.LaverIterLocal
