/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.OCAInternalNSV
public import TopologyByExample.Forcing.Examples.PFADefs
public import TopologyByExample.Forcing.OpenColouring.NamedPoset
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Internal.CountableRelation
import TopologyByExample.Forcing.Internal.NamePools
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# `PFA` implies the open colouring axiom inside a countable transitive model

Let `M` be a countable transitive model of `PFA`, and let `X ⊆ ω^ω` be a set in `M` that is not
`σ`-`K₁`-homogeneous for an open graph. The `σ`-closed poset `collapsePoset` collapses `𝒫(ω)` to
`ω₁`, so `CH` holds in the extension and `X` has size at most `ℵ₁` there; let `Ė` be a name for an
injection `X → ω₁`. In the extension there is a ccc poset of finite `K₀`-homogeneous subsets of `X`,
and `PFA` in `M` is applied to the two-step iteration. The dense sets ask a condition to decide that
some point of the generic homogeneous set has `Ė`-value at least `γ`. The homogeneous set obtained
in `M` is uncountable, because two compatible conditions cannot force different values of `Ė` at the
same point.

## Main results

* `exists_homogeneous_of_hasFiltersIn`: filters for the two-step iteration give an uncountable
  homogeneous set.
* `pfaIn_implies_ocaIn`: `PFAIn M → OCAIn M` for every countable transitive model `M`.
* `pfaIn_implies_ocaAleph1In`, `pfaIn_implies_not_existsNSVTowerIn`: consequences.

This file was written by Claude (Anthropic's AI model) and Gemini (Google's AI model), and
refactored by Antigravity (Google's AI model), working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- Filters which meet the dense sets of a definable sequence of length `ω₁`. -/
theorem HasFiltersIn.exists_meeting {N : Set ZFSet.{u}} [TransitiveModel N] {R : ForcingPoset N}
    (hF : HasFiltersIn N R) {D : ZFSet.{u} → ZFSet.{u} → Prop} (hD : Definable2 N D)
    (hd : ∀ γ ∈ aleph1In N, ∀ p ∈ R.P, ∃ q, R.Le q p ∧ D γ q) :
    ∃ H ∈ N, H ⊆ R.P ∧ (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, R.Le r p ∧ R.Le r q) ∧
      ∀ γ ∈ aleph1In N, ∃ p ∈ H, D γ p := by
  have h1 := aleph1In_mem (M := N)
  have hR := R.P_mem
  let S (A γ : ZFSet.{u}) : Prop := ∀ p ∈ R.P, p ∈ A ↔ D γ p
  have hS : Definable2 N S := by
    unfold S
    zfdef [hD]
  let 𝒟 := ZFSet.sep (fun A ↦ ∃ γ ∈ aleph1In N, S A γ) (powersetIn N R.P)
  have h𝒟 : 𝒟 ∈ N := sep_mem_of_definable (by zfdef [hS]) (powersetIn_mem hR)
  have hsub {A : ZFSet.{u}} (hA : A ∈ 𝒟) : A ⊆ R.P :=
    ((mem_powersetIn hR).mp (ZFSet.mem_sep.mp hA).1).2
  obtain ⟨F, hFN, hf, hs⟩ := exists_selector_of_definable h𝒟 h1 hS
    fun A hA ↦ (ZFSet.mem_sep.mp hA).2
  have hi : IsInjection 𝒟 (aleph1In N) F := ⟨hf, fun A hA A' hA' γ hγ h h' ↦ by
    have e := apply_eq_of_mem (isFunction_of_isFunc hf) h ▸ hs A hA
    have e' := apply_eq_of_mem (isFunction_of_isFunc hf) h' ▸ hs A' hA'
    exact ZFSet.ext fun p ↦ ⟨fun hp ↦ (e' p (hsub hA hp)).mpr ((e p (hsub hA hp)).mp hp),
      fun hp ↦ (e p (hsub hA' hp)).mpr ((e' p (hsub hA' hp)).mp hp)⟩⟩
  obtain ⟨H, hH, hHR, -, -, hHd, hHm⟩ := hF 𝒟 h𝒟 ⟨F, hFN, hi⟩ fun A hA p hp ↦ by
    obtain ⟨-, γ, hγ, hAγ⟩ := ZFSet.mem_sep.mp hA
    obtain ⟨q, hqp, hq⟩ := hd γ hγ p hp
    exact ⟨q, (hAγ q hqp.mem_left).mpr hq, hqp⟩
  refine ⟨H, hH, hHR, hHd, fun γ hγ ↦ ?_⟩
  have hA : ZFSet.sep (D γ) R.P ∈ N := by
    have hγN := trans h1 hγ
    exact sep_mem_of_definable (by zfdef [hD]) hR
  obtain ⟨p, hp, hpA⟩ := hHm _ (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hR).mpr ⟨hA, ZFSet.sep_subset⟩,
    γ, hγ, fun p hp ↦ ZFSet.mem_sep.trans (and_iff_right hp)⟩)
  exact ⟨p, hp, (ZFSet.mem_sep.mp hpA).2⟩

/-- Filters for the two-step iteration give an uncountable homogeneous set. -/
theorem exists_homogeneous_of_hasFiltersIn (M : CTM.{u}) {X B E : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hE : E ∈ M.carrier) (hEn : IsName (collapsePoset M.carrier).P E)
    (Q : ForcedPosetData M (collapsePoset M.carrier))
    (hQ : ∀ G (hG : IsGeneric (collapsePoset M.carrier) G), IsPointPoset (M.extend _ hG).carrier
      (nsvFinSubsetsIn M.carrier X) B X (aleph1In M.carrier) (val G E) (Q.eval hG))
    (hF : HasFiltersIn M.carrier (twoStepPoset M (collapsePoset M.carrier) Q)) :
    ∃ Y ∈ M.carrier, Y ⊆ X ∧ ¬ IsCountableIn M.carrier Y ∧
      ∀ x ∈ Y, ∀ y ∈ Y, x ≠ y → OCAOpenPair B x y := by
  let P := collapsePoset M.carrier
  let R := twoStepPoset M P Q
  have h1 := aleph1In_mem (M := M.carrier)
  have hX1 := prod_mem hX h1
  have hP := P.P_mem
  have hQB := Q.B_mem
  -- a condition puts the point `x` into the generic set, or decides a value of the function
  let I (z x : ZFSet.{u}) : Prop := ∃ p ∈ P.P, ∃ τ ∈ Q.B, z = ZFSet.pair p τ ∧
    x ∈ X ∧ ForcesMem P p (check P.one x) τ
  let J (z w : ZFSet.{u}) : Prop := ∃ p ∈ P.P, ∃ τ ∈ Q.B, z = ZFSet.pair p τ ∧
    w ∈ ZFSet.prod X (aleph1In M.carrier) ∧ ForcesMem P p (check P.one w) E
  have hI : Definable2 M.carrier I := by
    unfold I
    zfdef [definable3_forcesMem_check M P hX]
  have hJ : Definable2 M.carrier J := by
    unfold J
    zfdef [definable3_forcesMem_check M P hX1]
  -- the values of names in an extension
  have hmem {G} (hG : IsGeneric P G) {p a τ : ZFSet.{u}} (hp : p ∈ G) (ha : a ∈ M.carrier)
      (hτ : τ ∈ M.carrier) (hτn : IsName P.P τ) (h : ForcesMem P p (check P.one a) τ) :
      a ∈ val G τ := by
    have := (truth_mem hG (check_mem P.one_mem ha) hτ (isName_check P.one_mem_P _) hτn).mpr
      ⟨p, hp, h⟩
    rwa [val_check hG.one_mem] at this
  have hforce {G} (hG : IsGeneric P G) {a τ : ZFSet.{u}} (ha : a ∈ M.carrier)
      (hτ : τ ∈ M.carrier) (hτn : IsName P.P τ) (h : a ∈ val G τ) :
      ∃ p ∈ G, ForcesMem P p (check P.one a) τ :=
    (truth_mem hG (check_mem P.one_mem ha) hτ (isName_check P.one_mem_P _) hτn).mp
      (by rwa [val_check hG.one_mem])
  have hle {G} (hG : IsGeneric P G) {r σ p τ : ZFSet.{u}}
      (h : R.Le (ZFSet.pair r σ) (ZFSet.pair p τ)) (hr : r ∈ G) :
      p ∈ G ∧ val G σ ∈ (Q.eval hG).P ∧ val G τ ⊆ val G σ := by
    obtain ⟨h₁, h₂, h₃, h₄⟩ := twoStepPoset_le_iff.mp h
    obtain ⟨-, hσ, hσP⟩ := mem_twoStepP.mp h₁
    obtain ⟨hp, hτ, hτP⟩ := mem_twoStepP.mp h₂
    have hpG := hG.upward hr hp h₃
    have e₁ : val G σ ∈ (Q.eval hG).P := Q.eval_P hG ▸
      (truth_mem hG (trans hQB hσ) Q.Q_P_mem (Q.B_names σ hσ) Q.Q_P_name).mpr ⟨r, hr, hσP⟩
    have e₂ : val G τ ∈ (Q.eval hG).P := Q.eval_P hG ▸
      (truth_mem hG (trans hQB hτ) Q.Q_P_mem (Q.B_names τ hτ) Q.Q_P_name).mpr ⟨p, hpG, hτP⟩
    refine ⟨hpG, e₁, ((hQ G hG).le_iff _ e₁ _ e₂).mp ?_⟩
    change ZFSet.pair (val G σ) (val G τ) ∈ (Q.eval hG).le
    rw [Q.eval_le hG, ← val_opairName hG.one_mem]
    exact (truth_mem hG (opairName_mem P.one_mem (trans hQB hσ) (trans hQB hτ)) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names σ hσ) (Q.B_names τ hτ)) Q.Q_le_name).mpr ⟨r, hr, h₄⟩
  obtain ⟨H, hH, hHR, hHd, hHm⟩ := hF.exists_meeting
    (D := fun γ z ↦ ∃ x ∈ X, I z x ∧ ∃ δ ∈ aleph1In M.carrier, δ ∉ γ ∧ J z (ZFSet.pair x δ))
    (by zfdef [hI, hJ]) fun γ hγ z hz ↦ by
      obtain ⟨-, p, hp, τ, hτ, rfl, hτP⟩ := ZFSet.mem_sep.mp (show z ∈ twoStepP M P Q from hz)
      obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
      have hG' := hQ G hG
      have hτG : val G τ ∈ (Q.eval hG).P := Q.eval_P hG ▸
        (truth_mem hG (trans hQB hτ) Q.Q_P_mem (Q.B_names τ hτ) Q.Q_P_name).mpr ⟨p, hpG, hτP⟩
      obtain ⟨q, hq, hqτ, x, hxq, hx⟩ := hG'.unbounded γ hγ _ hτG
      have hqX := (mem_nsvFinSubsetsIn hX).mp (hG'.subset hq)
      have hxX := hqX.2.1 hxq
      obtain ⟨δ, hδ, -⟩ := hG'.isFunc.2 x hxX
      have hxδ := hG'.isFunc.1 hδ
      obtain ⟨-, hδ1⟩ := ZFSet.pair_mem_prod.mp hxδ
      -- a name for the new condition
      obtain ⟨p₁, hp₁, h₁⟩ := hforce hG hqX.1 Q.Q_P_mem Q.Q_P_name (Q.eval_P hG ▸ hq)
      obtain ⟨σ, hσ, hσq⟩ := Q.B_full p₁ (hG.subset hp₁) _ (check_mem P.one_mem hqX.1)
        (isName_check P.one_mem_P q) h₁
      have hσM := trans hQB hσ
      have hσn := Q.B_names σ hσ
      have hσG : val G σ = q := ((truth_eq hG hσM (check_mem P.one_mem hqX.1) hσn
        (isName_check P.one_mem_P q)).mpr ⟨p₁, hp₁, hσq⟩).trans (val_check hG.one_mem q)
      obtain ⟨p₂, hp₂, h₂⟩ := (truth_mem hG hσM Q.Q_P_mem hσn Q.Q_P_name).mp
        (by rw [hσG, ← Q.eval_P hG]; exact hq)
      obtain ⟨p₃, hp₃, h₃⟩ := (truth_mem hG (opairName_mem P.one_mem hσM (trans hQB hτ))
        Q.Q_le_mem (isName_opairName P.one_mem_P hσn (Q.B_names τ hτ)) Q.Q_le_name).mp
          (by rw [val_opairName hG.one_mem, hσG, ← Q.eval_le hG]; exact hqτ)
      obtain ⟨p₄, hp₄, h₄⟩ := hforce hG (trans hX hxX) hσM hσn (hσG.symm ▸ hxq)
      obtain ⟨p₅, hp₅, h₅⟩ := hforce hG (trans hX1 hxδ) hE hEn hδ
      obtain ⟨a, ha, ha₂, ha₃⟩ := hG.directed hp₂ hp₃
      obtain ⟨b, hb, hb₄, hb₅⟩ := hG.directed hp₄ hp₅
      obtain ⟨c, hc, hca, hcb⟩ := hG.directed ha hb
      obtain ⟨r, hr, hrc, hrp⟩ := hG.directed hc hpG
      have hrP := hG.subset hr
      have hra := hrc.trans hca
      have hrb := hrc.trans hcb
      refine ⟨ZFSet.pair r σ, twoStepPoset_le_iff.mpr ⟨mem_twoStepP.mpr ⟨hrP, hσ,
        h₂.mono (hra.trans ha₂)⟩, hz, hrp, h₃.mono (hra.trans ha₃)⟩, x, hxX,
        ⟨r, hrP, σ, hσ, rfl, hxX, h₄.mono (hrb.trans hb₄)⟩, δ, hδ1, fun h ↦ hx δ h hδ,
        r, hrP, σ, hσ, rfl, hxδ, h₅.mono (hrb.trans hb₅)⟩
  -- two members of the filter hold together in some extension
  have hcommon {z z' : ZFSet.{u}} (hz : z ∈ H) (hz' : z' ∈ H) : ∃ G, ∃ hG : IsGeneric P G,
      ∃ q ∈ (Q.eval hG).P, (∀ x, I z x ∨ I z' x → x ∈ q) ∧ ∀ w, J z w ∨ J z' w → w ∈ val G E := by
    obtain ⟨y, hy, hyz, hyz'⟩ := hHd z hz z' hz'
    obtain ⟨-, r, hr, σ, hσ, rfl, -⟩ := ZFSet.mem_sep.mp (show y ∈ twoStepP M P Q from hHR hy)
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hr
    have hI' {z x : ZFSet.{u}} (h : R.Le (ZFSet.pair r σ) z) : I z x → x ∈ val G σ := by
      rintro ⟨p, -, τ, hτ, rfl, hx, hf⟩
      obtain ⟨hp, -, hs⟩ := hle hG h hrG
      exact hs (hmem hG hp (trans hX hx) (trans hQB hτ) (Q.B_names τ hτ) hf)
    have hJ' {z w : ZFSet.{u}} (h : R.Le (ZFSet.pair r σ) z) : J z w → w ∈ val G E := by
      rintro ⟨p, -, τ, hτ, rfl, hw, hf⟩
      exact hmem hG (hle hG h hrG).1 (trans hX1 hw) hE hEn hf
    obtain ⟨-, p, -, τ, -, rfl, -⟩ := ZFSet.mem_sep.mp (show z ∈ twoStepP M P Q from hHR hz)
    exact ⟨G, hG, _, (hle hG hyz hrG).2.1, fun x h ↦ h.elim (hI' hyz) (hI' hyz'),
      fun w h ↦ h.elim (hJ' hyz) (hJ' hyz')⟩
  let Y := ZFSet.sep (fun x ↦ ∃ z ∈ H, I z x) X
  have hY : Y ∈ M.carrier := sep_mem_of_definable (by zfdef [hI]) hX
  refine ⟨Y, hY, ZFSet.sep_subset, fun hYc ↦ ?_, fun x hx y hy hne ↦ ?_⟩
  · -- the decided values at the points of `Y` form a countable set
    let D := ZFSet.sep (fun δ ↦ ∃ x ∈ Y, ∃ z ∈ H, J z (ZFSet.pair x δ)) (aleph1In M.carrier)
    have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef [hJ]) h1
    have hDc := SouslinPair.countable_of_relation hD hY hYc
      (R := fun δ x ↦ ∃ z ∈ H, J z (ZFSet.pair x δ)) (by zfdef [hJ])
      (fun δ hδ ↦ (ZFSet.mem_sep.mp hδ).2) fun δ _ δ' _ x _ ⟨z, hz, h⟩ ⟨z', hz', h'⟩ ↦ by
        obtain ⟨G, hG, -, -, -, hw⟩ := hcommon hz hz'
        exact (isFunction_of_isFunc (hQ G hG).isFunc).2 x δ δ' (hw _ (.inl h)) (hw _ (.inr h'))
    obtain ⟨γ, hγ, hDγ⟩ := exists_bound_of_isCountableIn_aleph1 hD ZFSet.sep_subset hDc
    obtain ⟨z, hz, x, hxX, hzx, δ, hδ, hδγ, hzδ⟩ := hHm γ hγ
    exact hδγ (hDγ δ (ZFSet.mem_sep.mpr ⟨hδ, x, ZFSet.mem_sep.mpr ⟨hxX, z, hz, hzx⟩, z, hz, hzδ⟩))
  · obtain ⟨-, z, hz, hzx⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨-, z', hz', hzy⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨G, hG, q, hq, h, -⟩ := hcommon hz hz'
    exact (hQ G hG).openPair q hq x (h x (.inl hzx)) y (h y (.inr hzy)) hne

/-- **`PFA` implies the full Open Coloring Axiom** inside any countable transitive model `M`.
If `X ⊆ ω^ω` is not `σ`-`K₁`-homogeneous, the two-step proper iteration of `collapsePoset M`
with the poset of finite `K₀`-homogeneous subsets adds an uncountable `K₀`-homogeneous subset of
`X`; `PFAIn M` gives one inside `M`. -/
theorem pfaIn_implies_ocaIn (M : CTM.{u}) (hPFA : PFAIn M.carrier) :
    OCAIn M.carrier := by
  intro X hXM hXSub B hBM _ hBSymm
  by_cases hSig : OCASigmaK1HomIn M.carrier X B
  · exact Or.inr hSig
  obtain ⟨Q, E, hE, hEn, hQ⟩ := collapsePoset_exists_pointPoset (φ := .eq 0 0) (W := ∅) hXM hXSub
    hBM hBSymm hSig (empty_mem _) fun _ _ _ _ _ _ ↦ rfl
  exact .inl (exists_homogeneous_of_hasFiltersIn M hXM hE hEn Q (fun G hG ↦ (hQ G hG).1) (hPFA _
    (twoStep_isProper M _ Q (isProperIn_of_isSigmaClosed _ collapsePoset_isSigmaClosed)
      fun G hG ↦ (hQ G hG).1.proper)))

/-- `PFA` implies the open colouring axiom for sets of size at most `ℵ₁`, inside any countable
transitive model. -/
theorem pfaIn_implies_ocaAleph1In (M : CTM.{u}) (hPFA : PFAIn M.carrier) :
    OCAAleph1In M.carrier :=
  ocaIn_implies_ocaAleph1In (pfaIn_implies_ocaIn M hPFA)

/-- Under `PFA` there is no NSV tower, inside any countable transitive model. -/
theorem pfaIn_implies_not_existsNSVTowerIn (M : CTM.{u}) (hPFA : PFAIn M.carrier) :
    ¬ ExistsNSVTowerIn M.carrier :=
  haveI : TransitiveModel M.carrier := M.model
  ocaAleph1In_and_maAleph1In_implies_not_existsNSVTowerIn
    (pfaIn_implies_ocaAleph1In M hPFA) (pfaIn_implies_martinAxiomAleph1In hPFA)

end TopologyByExample.Forcing
