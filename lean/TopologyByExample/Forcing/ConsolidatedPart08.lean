/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.AxiomConsistency
public import TopologyByExample.Forcing.ConsolidatedPart03
public import TopologyByExample.Forcing.ConsolidatedPart04
public import TopologyByExample.Forcing.ConsolidatedPart06
public import TopologyByExample.Forcing.ConsolidatedPart07
public import TopologyByExample.Forcing.Examples.BucketDGCH
public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
public import TopologyByExample.Forcing.Examples.HigherSouslinGCH
public import TopologyByExample.Forcing.Examples.MartinAxiom
public import TopologyByExample.Forcing.Examples.OCAModel
import TopologyByExample.Forcing.LargeCardinals.Supercompact

/-!
# `TopologyByExample.Forcing.ConsolidatedPart08`

Consolidated from 19 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Forcing.Examples.JointCofinal
section _Consolidated_001

/-!
# Cofinal reindexing of chains in the higher Souslin forcing

Within a transitive model, embed an ordinal below ω₂ into ω₁ as a set.
The points minimizing this injection over their own final segments form
a cofinal set of order type at most ω₁. The shorter sequence lets us
apply the two lower-bound lemmas for increasing tree heights.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The points minimizing an injection over their own final segments form
a cofinal set on which the injection is strictly increasing. -/
private theorem exists_cofinal_minima {δ κ j : ZFSet.{u}}
    (hδM : δ ∈ M) (hδ : δ.IsOrdinal) (hκM : κ ∈ M) (hκ : κ.IsOrdinal)
    (hjM : j ∈ M) (hj : IsInjection δ κ j) :
    ∃ R ∈ M, R ⊆ δ ∧ (∀ x ∈ R, ∀ y ∈ R, x ∈ y → apply j x ∈ apply j y) ∧
      ∀ z ∈ δ, ∃ x ∈ R, z = x ∨ z ∈ x := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let P := fun x : ZFSet.{u} => ∀ y ∈ δ, x ∈ y → ∀ a ∈ κ, ZFSet.pair x a ∈ j →
    ∀ b ∈ κ, ZFSet.pair y b ∈ j → a ∈ b
  let R := ZFSet.sep P δ
  have hRM : R ∈ M := by
    have hD := Delta0Pred.ball_const hT hδM ((Delta0Pred.mem hNe 1 0).imp
      (Delta0Pred.ball_const hT hκM ((Delta0Pred.pair_mem_const hT hNe hjM 2 0).imp
        (Delta0Pred.ball_const hT hκM ((Delta0Pred.pair_mem_const hT hNe hjM 2 0).imp
          (Delta0Pred.mem hNe 1 0))))))
    have hDef : Definable1 M P := hD.toDefinable
    exact TransitiveModel.sep_mem_of_definable hDef hδM
  have hsub : R ⊆ δ := ZFSet.sep_subset
  have hjp (x) (hx : x ∈ δ) : ZFSet.pair x (apply j x) ∈ j :=
    pair_apply_mem (isFunction_of_isFunc hj.1) ((dom_eq_of_isFunc hj.1).symm ▸ hx)
  refine ⟨R, hRM, hsub, ?_, ?_⟩
  · intro x hx y hy hxy
    exact (ZFSet.mem_sep.mp hx).2 y (hsub hy) hxy _
      (apply_mem_codomain hj.1 (hsub hx)) (hjp x (hsub hx)) _
      (apply_mem_codomain hj.1 (hsub hy)) (hjp y (hsub hy))
  intro z hz
  let S : Set Ordinal.{u} := {α | ∃ x ∈ δ, (z = x ∨ z ∈ x) ∧ α = (apply j x).rank}
  have hS : S.Nonempty := ⟨_, z, hz, Or.inl rfl, rfl⟩
  obtain ⟨x, hx, hzx, hmin⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hS
  refine ⟨x, ZFSet.mem_sep.mpr ⟨hx, ?_⟩, hzx⟩
  intro y hy hxy a ha hxa b hb hyb
  rcases ZFSet.IsOrdinal.mem_trichotomous (hκ.mem ha) (hκ.mem hb) with hab | rfl | hba
  · exact hab
  · exact (ZFSet.mem_irrefl _ (hj.2 x hx y hy a ha hxa hyb ▸ hxy)).elim
  · have hzy : z ∈ y := hzx.elim (fun h => h ▸ hxy)
      (fun h => (hδ.mem hy).isTransitive.mem_trans h hxy)
    have hja := apply_eq_of_mem (isFunction_of_isFunc hj.1) hxa
    have hjb := apply_eq_of_mem (isFunction_of_isFunc hj.1) hyb
    have hlt : (apply j y).rank < WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hS := by
      rw [hmin, hja, hjb]
      exact ZFSet.rank_lt_of_mem hba
    exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      (show (apply j y).rank ∈ S from ⟨y, hy, Or.inr hzy, rfl⟩) hlt).elim

/-- A cofinal increasing sequence in an ordinal embeddable in `κ`,
indexed by an ordinal at most `κ`. The sequence itself belongs to the model. -/
private theorem exists_short_cofinal {δ κ : ZFSet.{u}} (hδM : δ ∈ M) (hδ : δ.IsOrdinal)
    (hκM : κ ∈ M) (hκ : κ.IsOrdinal) (hinj : HasInjectionIn M δ κ) :
    ∃ θ ∈ M, θ.IsOrdinal ∧ θ ⊆ κ ∧ ∃ g ∈ M, ZFSet.IsFunc θ δ g ∧
      (∀ a ∈ θ, ∀ b ∈ θ, a ∈ b → apply g a ∈ apply g b) ∧
      ∀ z ∈ δ, ∃ a ∈ θ, z = apply g a ∨ z ∈ apply g a := by
  obtain ⟨j, hjM, hj⟩ := hinj
  obtain ⟨R, hRM, hsub, hmono, hcof⟩ := exists_cofinal_minima hδM hδ hκM hκ hjM hj
  have hR (x) (hx : x ∈ R) : ZFSet.IsOrdinal x := hδ.mem (hsub hx)
  obtain ⟨hθM, f, hfM, hf, hfeq⟩ := ordCollapse_graph_mem hRM hR
  let θ := ordType R
  have hbound (x) (hx : x ∈ R) : ordCollapse R x ⊆ apply j x := by
    induction x using ZFSet.inductionOn with
    | h x ih =>
      intro z hz
      obtain ⟨y, hyx, hy, rfl⟩ := mem_ordCollapse.mp hz
      have hyj := hmono y hy x hx hyx
      have hxj := hκ.mem (apply_mem_codomain hj.1 (hsub hx))
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_ordCollapse hR (hR y hy))
          (hxj.mem hyj) with hlt | heq | hgt
      · exact hxj.isTransitive.mem_trans hlt hyj
      · exact heq.symm ▸ hyj
      · exact (ZFSet.mem_irrefl _ (ih y hyx hy hgt)).elim
  have hθ : θ ⊆ κ := by
    intro z hz
    obtain ⟨x, hx, rfl⟩ := mem_ordType.mp hz
    have hjx := apply_mem_codomain hj.1 (hsub hx)
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_ordCollapse hR (hR x hx))
        (hκ.mem hjx) with hlt | heq | hgt
    · exact hκ.isTransitive.mem_trans hlt hjx
    · exact heq.symm ▸ hjx
    · exact (ZFSet.mem_irrefl _ (hbound x hx hgt)).elim
  let g := invFunc R θ f
  have hg : ZFSet.IsFunc θ δ g := by
    refine ⟨fun pr hpr => ?_, fun a ha => ?_⟩
    · obtain ⟨a, ha, x, hx, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hsub hx⟩
    obtain ⟨x, hx, hxa⟩ := hf.2.2 a ha
    refine ⟨x, pair_mem_invFunc.mpr ⟨hx, ha, hxa⟩, fun y hy => ?_⟩
    obtain ⟨hyR, _, hya⟩ := pair_mem_invFunc.mp hy
    exact hf.1.2 y hyR x hx a ha hya hxa
  have happ (x) (hx : x ∈ R) : apply g (ordCollapse R x) = x :=
    apply_eq_of_mem (isFunction_of_isFunc hg)
      (pair_mem_invFunc.mpr ⟨hx, mem_ordType.mpr ⟨x, hx, rfl⟩, hfeq x hx ▸
        pair_apply_mem (isFunction_of_isFunc hf.1.1) ((dom_eq_of_isFunc hf.1.1).symm ▸ hx)⟩)
  refine ⟨θ, hθM, isOrdinal_ordType hR, hθ, g, invFunc_mem hRM hθM hfM, hg, ?_, ?_⟩
  · intro a ha b hb hab
    obtain ⟨x, hx, rfl⟩ := mem_ordType.mp ha
    obtain ⟨y, hy, rfl⟩ := mem_ordType.mp hb
    rw [happ x hx, happ y hy]
    exact (ordCollapse_mem_iff_of_ordinals hR hx hy).mp hab
  · intro z hz
    obtain ⟨x, hx, hzx⟩ := hcof z hz
    exact ⟨_, mem_ordType.mpr ⟨x, hx, rfl⟩, (happ x hx).symm ▸ hzx⟩

/-- A descending sequence of length below ω₂ with strictly increasing
tree heights has a common extension at every uncountable regular `κ`. -/
theorem exists_lt_aleph2_lower_bound (hGCH : GCHIn M) {κ δ c : ZFSet.{u}}
    (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    (hδ : δ ∈ aleph2In M)
    (hc : IsDecreasingChain hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) δ c)
    (hStrict : ∀ ξ ∈ δ, ∀ η ∈ δ, ξ ∈ η → ∀ αξ tξ αη tη,
      apply c ξ = ZFSet.pair αξ tξ → apply c η = ZFSet.pair αη tη → αξ ∈ αη) :
    let poset := higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
    ∃ q ∈ poset.P, ∀ ξ ∈ δ, poset.Le q (apply c ξ) := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let P := higherSouslinPoset M hκM hκReg.1 hWκ
  have hδM : δ ∈ M := TransitiveModel.trans aleph2In_mem hδ
  have h1κ : aleph1In M ⊆ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M))
        hκReg.1.1 with hlt | heq | hgt
    · exact hκReg.1.1.isTransitive _ hlt
    · exact fun _ h => heq ▸ h
    · exact (hκReg.1.2 _ hWκLt (isCountableIn_of_mem_aleph1In hgt)).elim
  have hinj : HasInjectionIn M δ κ :=
    hasInjectionIn_trans hδM aleph1In_mem hκM
      (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hδ)
      (hasInjectionIn_of_subset aleph1In_mem h1κ)
  obtain ⟨θ, hθM, hθOrd, hθκ, g, hgM, hg, hmono, hcof⟩ :=
    exists_short_cofinal hδM (isOrdinal_aleph2In.mem hδ) hκM hκReg.1.1 hinj
  let d := compFunc θ δ P.P g c
  have hd : ZFSet.IsFunc θ P.P d := isFunc_compFunc hg hc.2.1
  have happ (a) (ha : a ∈ θ) : apply d a = apply c (apply g a) := by
    have hag := apply_mem_codomain hg ha
    exact apply_eq_of_mem (isFunction_of_isFunc hd) (pair_mem_compFunc.mpr
      ⟨ha, apply_mem_codomain hc.2.1 hag, _, hag,
        pair_apply_mem (isFunction_of_isFunc hg) ((dom_eq_of_isFunc hg).symm ▸ ha),
        pair_apply_mem (isFunction_of_isFunc hc.2.1) ((dom_eq_of_isFunc hc.2.1).symm ▸ hag)⟩)
  have hdDec : IsDecreasingChain hκM hκReg.1 hWκ θ d := by
    refine ⟨compFunc_mem hθM hδM P.P_mem hgM hc.1, hd, fun a ha b hb hab => ?_⟩
    rw [happ a ha, happ b hb]
    exact hc.2.2 _ (apply_mem_codomain hg ha) _ (apply_mem_codomain hg hb) (hmono a ha b hb hab)
  have hbound : ∃ q ∈ P.P, ∀ a ∈ θ, P.Le q (apply d a) := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hθOrd hκReg.1.1 with hlt | heq | hgt
    · exact exists_lt_kappa_lower_bound hGCH hκM hκReg hWκLt hlt hdDec
    · subst θ
      refine exists_kappa_lower_bound hκM hκReg hWκ hdDec ?_
      intro a ha α t β u hα hβ
      have hs := zfSucc_mem_of_isCard hκM hκReg.1 hWκ ha
      rw [happ _ ha] at hα
      rw [happ _ hs] at hβ
      exact hStrict _ (apply_mem_codomain hg ha) _ (apply_mem_codomain hg hs)
        (hmono _ ha _ hs (mem_zfSucc_self a)) α t β u hα hβ
    · exact (ZFSet.mem_irrefl _ (hθκ hgt)).elim
  obtain ⟨q, hq, hle⟩ := hbound
  refine ⟨q, hq, fun ξ hξ => ?_⟩
  obtain ⟨a, ha, haξ⟩ := hcof ξ hξ
  have hqa := hle a ha
  rw [happ a ha] at hqa
  rcases haξ with rfl | hlt
  · exact hqa
  · exact P.le_trans hqa (hc.2.2 ξ hξ _ (apply_mem_codomain hg ha) hlt)

assert_standard_axioms exists_lt_aleph2_lower_bound

end TopologyByExample.Forcing

end

end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.JointChain
section _Consolidated_002

/-!
# A chain meeting ω₂ many dense requirements

Take a bound for all preceding conditions, raise its height by one,
then meet the next requirement. Strictly increasing heights ensure the
lower-bound lemma applies at every stage. No condition bounding the
entire chain is needed.

The recursion adapts the one for `exists_strict_kappa_chain` in
`HigherSouslinGCH`, written by Gemini (Google's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Inside the model, meet a definable sequence of dense requirements
below `r` by a descending sequence of length ω₂. -/
theorem exists_aleph2_chain {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ r : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ)
    (hr : r ∈ (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).P)
    {Good : ZFSet.{u} → ZFSet.{u} → Prop} (hGoodDef : Definable2 M Good)
    (hGoodEx : let P := higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
      ∀ ξ ∈ aleph2In M, ∀ p ∈ P.P, P.Le p r → ∃ q ∈ P.P, P.Le q p ∧ Good ξ q) :
    let P := higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
    ∃ c, IsDecreasingChain hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) (aleph2In M) c ∧
      ∀ ξ ∈ aleph2In M, P.Le (apply c ξ) r ∧ Good ξ (apply c ξ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let P := higherSouslinPoset M hκM hκReg.1 hWκ
  let κp := cardSuccIn M κ
  let trees := TransitiveModel.powersetIn M (binSeqsLtIn M κp)
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hTrees : trees ∈ M := TransitiveModel.powersetIn_mem hBinM
  have hrM : r ∈ M := hT P.P_mem hr
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ c q =>
    P.Le q r ∧
    (∀ η ∈ ξ, ∀ p ∈ P.P, ZFSet.pair η p ∈ c → P.Le q p) ∧
    (∀ η ∈ ξ, ∀ p ∈ P.P, ZFSet.pair η p ∈ c →
      ∃ α ∈ κp, ∃ t ∈ trees, ∃ β ∈ κp, ∃ u ∈ trees,
        p = ZFSet.pair α t ∧ q = ZFSet.pair β u ∧ α ∈ β) ∧
    Good ξ q
  have hStepDef : Definable3 M Step := by
    have hP1 : DefinablePred M (fun ρ => P.Le (ρ 2) r) :=
      (((Delta0Pred.pair_mem_const hT hNe P.le_mem 1 0).spec hrM).reindex
        (fun | 0 => 2 | n => n)).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    have hP2 : DefinablePred M (fun ρ =>
        ∀ η ∈ ρ 0, ∀ p ∈ P.P, ZFSet.pair η p ∈ ρ 1 → P.Le (ρ 2) p) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.ball_const hT P.P_mem
        ((Delta0Pred.pair_mem hT hNe 1 0 3).imp
          (Delta0Pred.pair_mem_const hT hNe P.le_mem 4 0)))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ForcingPoset.Le]
    have hP3 : DefinablePred M (fun ρ =>
        ∀ η ∈ ρ 0, ∀ p ∈ P.P, ZFSet.pair η p ∈ ρ 1 →
          ∃ α ∈ κp, ∃ t ∈ trees, ∃ β ∈ κp, ∃ u ∈ trees,
            p = ZFSet.pair α t ∧ ρ 2 = ZFSet.pair β u ∧ α ∈ β) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.ball_const hT P.P_mem
        ((Delta0Pred.pair_mem hT hNe 1 0 3).imp
          (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT hTrees
            (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT hTrees
              ((Delta0Pred.isPair hT hNe 3 2 4).and
                ((Delta0Pred.isPair hT hNe 1 0 8).and
                  (Delta0Pred.mem hNe 3 1)))))))))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP4 : DefinablePred M (fun ρ => Good (ρ 0) (ρ 2)) :=
      (hGoodDef.reindex (fun | 1 => 2 | n => n)).of_iff fun _ _ => Iff.rfl
    exact (hP1.and (hP2.and (hP3.and hP4))).of_iff fun _ _ => Iff.rfl
  have hStepEx : ∀ ξ ∈ aleph2In M, ∀ c ∈ M, ZFSet.IsFunc ξ P.P c →
      (∀ η ∈ ξ, Step η (restrict c η) (apply c η)) → ∃ q ∈ P.P, Step ξ c q := by
    intro ξ hξ c hcM hcFunc hcPrev
    have hprev (a) (ha : a ∈ ξ) (b) (hab : a ∈ b) :
        ZFSet.pair a (apply c a) ∈ restrict c b :=
      pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
        ((dom_eq_of_isFunc hcFunc).symm ▸ ha), hab⟩
    have hcDec : IsDecreasingChain hκM hκReg.1 hWκ ξ c :=
      ⟨hcM, hcFunc, fun a ha b hb hab => (hcPrev b hb).2.1 a hab _
        (apply_mem_codomain hcFunc ha) (hprev a ha b hab)⟩
    have hStrict : ∀ a ∈ ξ, ∀ b ∈ ξ, a ∈ b → ∀ α t β u,
        apply c a = ZFSet.pair α t → apply c b = ZFSet.pair β u → α ∈ β := by
      intro a ha b hb hab α t β u hat hbu
      obtain ⟨_, _, _, _, _, _, _, _, h1, h2, hlt⟩ := (hcPrev b hb).2.2.1 a hab _
        (apply_mem_codomain hcFunc ha) (hprev a ha b hab)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hat.symm.trans h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hbu.symm.trans h2)
      exact hlt
    have hbound : ∃ p ∈ P.P, P.Le p r ∧ ∀ a ∈ ξ, P.Le p (apply c a) := by
      by_cases hne : ∃ a, a ∈ ξ
      · obtain ⟨a, ha⟩ := hne
        obtain ⟨p, hp, hle⟩ := exists_lt_aleph2_lower_bound hGCH hκM hκReg hWκLt hξ hcDec hStrict
        exact ⟨p, hp, P.le_trans (hle a ha) (hcPrev a ha).1, hle⟩
      · exact ⟨r, hr, P.le_refl _ hr, fun a ha => (hne ⟨a, ha⟩).elim⟩
    obtain ⟨p, hp, hpr, hle⟩ := hbound
    obtain ⟨α, t, rfl, hC⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hp
    obtain ⟨t', _, hC', hstep⟩ := exists_step_ext hκM hκReg.1 hWκ hC
    have hnew : ZFSet.pair (zfSucc α) t' ∈ P.P :=
      (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mpr ⟨_, _, rfl, hC'⟩
    obtain ⟨q, hq, hqle, hGood⟩ := hGoodEx ξ hξ _ hnew (P.le_trans hstep hpr)
    refine ⟨q, hq, P.le_trans hqle (P.le_trans hstep hpr), ?_, ?_, hGood⟩
    · intro a ha p _ hap
      rw [← apply_eq_of_mem (isFunction_of_isFunc hcFunc) hap]
      exact P.le_trans hqle (P.le_trans hstep (hle a ha))
    · intro a ha p hp hap
      obtain ⟨γ, v, rfl, hCp⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hp
      obtain ⟨β, u, rfl, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hq
      have hle' := hle a ha
      rw [apply_eq_of_mem (isFunction_of_isFunc hcFunc) hap, le_higherSouslinPoset_iff] at hle'
      rw [le_higherSouslinPoset_iff] at hqle
      have hγα : γ ⊆ α := hle'.2.2.1
      have hγ : γ ∈ zfSucc α := by
        rcases ZFSet.IsOrdinal.mem_trichotomous
            ((isOrdinal_cardSuccIn hκM).mem hCp.1) ((isOrdinal_cardSuccIn hκM).mem hC.1)
            with hlt | heq | hgt
        · exact mem_zfSucc.mpr (Or.inr hlt)
        · exact mem_zfSucc.mpr (Or.inl heq)
        · exact (ZFSet.mem_irrefl _ (hγα hgt)).elim
      exact ⟨γ, hCp.1, v, (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCp.2.1, hCp.2.2.1⟩,
        β, hCq.1, u, (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCq.2.1, hCq.2.2.1⟩,
        rfl, rfl, hqle.2.2.1 hγ⟩
  obtain ⟨c, hcIn, hcStep⟩ := exists_ord_seq_of_step aleph2In_mem isOrdinal_aleph2In
    P.P_mem hr hStepDef hStepEx
  obtain ⟨hcM, hcFunc⟩ := (TransitiveModel.mem_funsIn aleph2In_mem P.P_mem).mp hcIn
  refine ⟨c, ⟨hcM, hcFunc, fun a ha b hb hab => ?_⟩,
    fun ξ hξ => ⟨(hcStep ξ hξ).1, (hcStep ξ hξ).2.2.2⟩⟩
  exact (hcStep b hb).2.1 a hab _ (apply_mem_codomain hcFunc ha)
    (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
      ((dom_eq_of_isFunc hcFunc).symm ▸ ha), hab⟩)

assert_standard_axioms exists_aleph2_chain

end TopologyByExample.Forcing

end

end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.JointDecision
section _Consolidated_003

/-!
# Approximating an ω₂-sequence along the higher Souslin forcing

For a name for a function on ω₂, a ground-model function can agree with
the name on every bounded prefix, allowing a different generic filter
for each prefix. We do not require a bound for the whole sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- A name forced to be a function on ω₂ has a ground-model approximation
on each bounded prefix, with the generic filter allowed to vary. -/
theorem exists_ground_func_approx (M : CTM.{u}) (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκReg : IsRegularCardinalIn M.carrier κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ) {A τ p₀ : ZFSet.{u}}
    (hAM : A ∈ M.carrier) (hτM : τ ∈ M.carrier)
    (hτName : IsName (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P τ)
    (hp₀P : p₀ ∈ (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P)
    (hf : ∀ {G : Set ZFSet.{u}}, IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) G → p₀ ∈ G →
      ZFSet.IsFunc (aleph2In M.carrier) A (val G τ)) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) A g ∧
      ∀ δ ∈ aleph2In M.carrier, ∃ G : Set ZFSet.{u},
        IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1
          (hκReg.1.1.isTransitive _ hWκLt)) G ∧ p₀ ∈ G ∧
          ∀ ξ ∈ δ, apply (val G τ) ξ = apply g ξ := by
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  let Ω := aleph2In M.carrier
  have hΩ : Ω ∈ M.carrier := aleph2In_mem
  let Decides (q ξ y : ZFSet.{u}) := ForcesMem P q (check P.one (ZFSet.pair ξ y)) τ
  have hDec : Definable3 M.carrier Decides := definable3_forcesCheckPairMem P hτM
  let Good (ξ q : ZFSet.{u}) := ∃ y ∈ A, Decides q ξ y
  have hGood : Definable2 M.carrier Good :=
    (DefinablePred.bex_const hT hAM
      (hDec.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, Good]
  have hdense : ∀ ξ ∈ Ω, ∀ p ∈ P.P, P.Le p p₀ → ∃ q ∈ P.P, P.Le q p ∧ Good ξ q := by
    intro ξ hξ p hp hle
    obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
    have hval := hf hG (hG.upward hpG hp₀P hle)
    obtain ⟨y, hξy, _⟩ := hval.2 ξ hξ
    have hy := (ZFSet.pair_mem_prod.mp (hval.1 hξy)).2
    have hpair := TransitiveModel.pair_mem (hT hΩ hξ) (hT hAM hy)
    have hev : val G (check P.one (ZFSet.pair ξ y)) ∈ val G τ := by
      rw [val_check hG.one_mem]
      exact hξy
    obtain ⟨r, hrG, hr⟩ := (truth_mem hG (check_mem P.one_mem hpair) hτM
      (isName_check P.one_mem_P _) hτName).mp hev
    obtain ⟨q, hq, hqr, hqp⟩ := hG.compat hrG hpG
    exact ⟨q, hq, hqp, y, hy, hr.mono hqr⟩
  obtain ⟨c, hc, hcGood⟩ := exists_aleph2_chain hGCH hκM hκReg hWκLt hp₀P hGood hdense
  -- Read the values decided along the chain as a graph in the ground model.
  let g := ZFSet.sep (fun z =>
    ∃ ξ ∈ Ω, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
      ∃ q ∈ P.P, ZFSet.pair ξ q ∈ c ∧ Decides q ξ y) (ZFSet.prod Ω A)
  have hgM : g ∈ M.carrier := by
    have hD : Definable1 M.carrier (fun z =>
        ∃ ξ ∈ Ω, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
          ∃ q ∈ P.P, ZFSet.pair ξ q ∈ c ∧ Decides q ξ y) :=
      (DefinablePred.bex_const hT hΩ (DefinablePred.bex_const hT hAM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hT P.P_mem
            ((Delta0Pred.pair_mem_const hT hNe hc.1 2 0).toDefinable.and
              (hDec.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hΩ hAM)
  have hmem {ξ y} (h : ZFSet.pair ξ y ∈ g) {G : Set ZFSet.{u}}
      (hG : IsGeneric P G) (hξG : apply c ξ ∈ G) : ZFSet.pair ξ y ∈ val G τ := by
    obtain ⟨_, x, hx, z, hz, he, q, _, hxq, hdec⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hqG := apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hxq ▸ hξG
    have hpair := TransitiveModel.pair_mem (hT hΩ hx) (hT hAM hz)
    rw [← val_check hG.one_mem (x := ZFSet.pair ξ y)]
    exact (truth_mem hG (check_mem P.one_mem hpair) hτM
      (isName_check P.one_mem_P _) hτName).mpr ⟨q, hqG, hdec⟩
  have hg : ZFSet.IsFunc Ω A g := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    obtain ⟨hle, y, hy, hdec⟩ := hcGood ξ hξ
    have hq := apply_mem_codomain hc.2.1 hξ
    have hξy : ZFSet.pair ξ y ∈ g := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩,
      ξ, hξ, y, hy, rfl, _, hq, pair_apply_mem (isFunction_of_isFunc hc.2.1)
        ((dom_eq_of_isFunc hc.2.1).symm ▸ hξ), hdec⟩
    obtain ⟨G, hG, hqG⟩ := exists_generic M P hq
    have hfun := isFunction_of_isFunc (hf hG (hG.upward hqG hp₀P hle))
    exact ⟨y, hξy, fun y' hy' => hfun.2 ξ y' y (hmem hy' hG hqG) (hmem hξy hG hqG)⟩
  refine ⟨g, hgM, hg, fun δ hδ => ?_⟩
  obtain ⟨G, hG, hδG⟩ := exists_generic M P (apply_mem_codomain hc.2.1 hδ)
  have hp₀G := hG.upward hδG hp₀P (hcGood δ hδ).1
  refine ⟨G, hG, hp₀G, fun ξ hξ => ?_⟩
  have hξΩ := isOrdinal_aleph2In.isTransitive.mem_trans hξ hδ
  have hξG := hG.upward hδG (apply_mem_codomain hc.2.1 hξΩ) (hc.2.2 _ hξΩ _ hδ hξ)
  exact apply_eq_of_mem (isFunction_of_isFunc (hf hG hp₀G))
    (hmem (pair_apply_mem (isFunction_of_isFunc hg) ((dom_eq_of_isFunc hg).symm ▸ hξΩ)) hG hξG)

assert_standard_axioms exists_ground_func_approx

end TopologyByExample.Forcing

end

end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.JointIteration
section _Consolidated_004

/-!
# Adding higher Souslin trees while preserving a model property

Over any countable transitive model of GCH we add trees of heights ℵ₄, ℵ₃
and ℵ₂, in that order. Any property preserved by each of the three
forcings survives the iteration. The size of each later forcing ensures
that the earlier trees remain Souslin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- A model property preserved by the forcing that adds a higher Souslin tree. -/
def PreservedByHigherSouslin (Q : CTM.{u} → Prop) : Prop :=
  ∀ (M : CTM.{u}), GCHIn M.carrier → ∀ {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
      (hκReg : IsRegularCardinalIn M.carrier κ) (hω : ZFSet.omega ∈ κ) {G : Set ZFSet.{u}},
    let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hω)
    ∀ hG : IsGeneric P G, Q M → Q (M.extend P hG)

/-- Force a tree of height ℵ_(n+2), retaining all previous trees of greater
height and the invariant property. -/
theorem PreservedByHigherSouslin.add_tree {Q : CTM.{u} → Prop}
    (hQ : PreservedByHigherSouslin Q) (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (hM : Q M) (n : ℕ) :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ Q N ∧
      ExistsHigherBinarySouslinTreeIn N.carrier (alephNatIn N.carrier (n + 1)) ∧
      ∀ m : ℕ, n + 1 < m →
        ExistsHigherBinarySouslinTreeIn M.carrier (alephNatIn M.carrier m) →
        ExistsHigherBinarySouslinTreeIn N.carrier (alephNatIn N.carrier m) := by
  have : TransitiveModel M.carrier := M.model
  let κ := alephNatIn M.carrier (n + 1)
  have hκM : κ ∈ M.carrier := alephNatIn_mem _
  obtain ⟨hκReg, hω⟩ := isRegularCardinalIn_cardSuccIn (M := M.carrier)
    (alephNatIn_mem n) (isCardinalIn_alephNatIn n) (omega_subset_alephNatIn n)
  let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hω)
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have : TransitiveModel N.carrier := N.model
  have hEq : ∀ m, alephNatIn N.carrier m = alephNatIn M.carrier m :=
    higherSouslinPoset_preserves_alephNatIn M hGCH hκM hκReg hω hG
  refine ⟨N, higherSouslinPoset_preserves_gchIn M hGCH hκM hκReg hω hG,
    hQ M hGCH hκM hκReg hω hG hM, ?_, ?_⟩
  · rw [hEq (n + 1)]
    exact ⟨_, genericHigherTree_mem M hκM hκReg.1 (hκReg.1.1.isTransitive _ hω) hG,
      higherSouslinPoset_generic_isSouslin M hGCH hκM hκReg hω hG⟩
  rintro m hm ⟨T, hTM, hT⟩
  have hSize : HasInjectionIn M.carrier P.P (alephNatIn M.carrier (n + 2)) :=
    hasInjectionIn_higherSouslinPoset hGCH hκM hκReg.1 (hκReg.1.1.isTransitive _ hω)
  have hle : alephNatIn M.carrier (n + 2) ⊆ alephNatIn M.carrier m := by
    rcases lt_or_eq_of_le (show n + 2 ≤ m from hm) with h | rfl
    · exact (isOrdinal_alephNatIn m).isTransitive _ (alephNatIn_mem_of_lt h)
    · exact fun _ ha ↦ ha
  have hSmall := hasInjectionIn_trans P.P_mem (alephNatIn_mem (n + 2)) (alephNatIn_mem m)
    hSize (hasInjectionIn_of_subset (alephNatIn_mem (n + 2)) hle)
  have hSub : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  rw [hEq m]
  exact ⟨T, hSub hTM, small_poset_preserves_higherSouslinTree M P (alephNatIn_mem m)
    (isCardinalIn_alephNatIn m) (omega_subset_alephNatIn m) hSmall hG
    (higherSouslinPoset_preserves_cardSuccIn M hGCH hκM hκReg hω hG
      (alephNatIn_mem m) (isOrdinal_alephNatIn m)) hTM hT⟩

/-- Three successive extensions, each preserving GCH, the previous trees and `Q`. -/
theorem PreservedByHigherSouslin.add_trees123 {Q : CTM.{u} → Prop}
    (hQ : PreservedByHigherSouslin Q) (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (hM : Q M) :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ ExistsHigherSouslinTrees123In N.carrier ∧ Q N := by
  obtain ⟨M₁, hg₁, h₁, ht₃, _⟩ := hQ.add_tree M hGCH hM 2
  obtain ⟨M₂, hg₂, h₂, ht₂, keep₂⟩ := hQ.add_tree M₁ hg₁ h₁ 1
  obtain ⟨M₃, hg₃, h₃, ht₁, keep₁⟩ := hQ.add_tree M₂ hg₂ h₂ 0
  exact ⟨M₃, hg₃, ⟨ht₁, keep₁ 2 (by decide) ht₂,
    keep₁ 3 (by decide) (keep₂ 3 (by decide) ht₃)⟩, h₃⟩

assert_standard_axioms PreservedByHigherSouslin.add_tree
assert_standard_axioms PreservedByHigherSouslin.add_trees123

end TopologyByExample.Forcing

end

end _Consolidated_004

-- Source: TopologyByExample.Forcing.Examples.JointPreservation
section _Consolidated_005

/-!
# Preservation of the two first-countable witnesses under higher Souslin forcing

A long disjoint family or a basic cover without a small subcover gives a function
on ω₂. A condition forcing the obstruction allows us to reflect it to the ground
model, since every pair of indices and every small subcover is bounded in ω₂.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Tests

variable {N : Set ZFSet.{u}} [TransitiveModel N] {ρ : ℕ → ZFSet.{u}} {i j : ℕ} {φ : ZFFormula}

private def bindApply (i j : ℕ) (φ : ZFFormula) : ZFFormula :=
  .ex (.and (isApplyF (i + 1) (j + 1) 0) φ)

private theorem realize_bindApply (hi : ρ i ∈ N) (hj : ρ j ∈ N) :
    Realize N (bindApply i j φ) ρ ↔
      Realize N φ (envCons (apply (ρ i) (ρ j)) ρ) := by
  rw [bindApply, realize_ex]
  constructor
  · rintro ⟨w, hw, h⟩
    rw [realize_and, realize_isApplyF (by simpa using hi) hw] at h
    simp only [envCons_zero, envCons_succ] at h
    exact h.1 ▸ h.2
  · intro h
    refine ⟨_, apply_mem hi hj, ?_⟩
    rw [realize_and, realize_isApplyF (by simpa using hi) (apply_mem hi hj)]
    exact ⟨rfl, h⟩

private def bindPair (i j : ℕ) (φ : ZFFormula) : ZFFormula :=
  .ex (.and (isPair (i + 1) (j + 1) 0) φ)

private theorem realize_bindPair (hi : ρ i ∈ N) (hj : ρ j ∈ N) :
    Realize N (bindPair i j φ) ρ ↔
      Realize N φ (envCons (ZFSet.pair (ρ i) (ρ j)) ρ) := by
  have hT := TransitiveModel.trans (M := N)
  rw [bindPair, realize_ex]
  constructor
  · rintro ⟨w, hw, h⟩
    rw [realize_and, realize_isPair hT hw] at h
    simp only [envCons_zero, envCons_succ] at h
    exact h.1 ▸ h.2
  · intro h
    refine ⟨_, TransitiveModel.pair_mem hi hj, ?_⟩
    rw [realize_and, realize_isPair hT (TransitiveModel.pair_mem hi hj)]
    exact ⟨rfl, h⟩

/-- A sequence of distinct indices of pairwise disjoint basic opens. -/
private def LongFamily (X B f : ZFSet.{u}) : Prop :=
  ∀ i ∈ X, ∀ j ∈ X, i ≠ j → apply f i ≠ apply f j ∧
    apply B (apply f i) ∩ apply B (apply f j) = ∅

private def longFamilyF : ZFFormula :=
  ball 0 (ball 1 (.imp (.not (.eq 1 0))
    (bindApply 4 1 (bindApply 5 1 (.and (.not (.eq 1 0))
      (bindApply 5 1 (bindApply 6 1 (ball 1 (.not (.mem 0 1))))))))))

private theorem realize_longFamilyF (hX : ρ 0 ∈ N) (hB : ρ 1 ∈ N) (hf : ρ 2 ∈ N) :
    Realize N longFamilyF ρ ↔ LongFamily (ρ 0) (ρ 1) (ρ 2) := by
  have hT := TransitiveModel.trans (M := N)
  rw [longFamilyF, LongFamily, realize_ball_of_transitive hT hX]
  refine forall_congr' fun a ↦ imp_congr_right fun ha ↦ ?_
  rw [realize_ball_of_transitive hT (by simpa using hX)]
  refine forall_congr' fun b ↦ imp_congr_right fun hb ↦ ?_
  have haN := hT hX ha
  have hbN := hT hX hb
  have hfa := apply_mem hf haN
  have hfb := apply_mem hf hbN
  rw [realize_imp, realize_not, realize_eq,
    realize_bindApply (by simpa using hf) (by simpa using haN),
    realize_bindApply (by simpa using hf) (by simpa using hbN),
    realize_and, realize_not, realize_eq,
    realize_bindApply (by simpa using hB) (by simpa using hfa),
    realize_bindApply (by simpa using hB) (by simpa using hfb),
    realize_ball_of_transitive hT (by simpa using apply_mem hB hfa)]
  simp only [envCons_zero, envCons_succ, realize_not, realize_mem]
  refine imp_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  constructor
  · intro h
    ext z
    simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    exact h z
  · intro h z hz hz'
    exact ZFSet.notMem_empty z (h ▸ ZFSet.mem_inter.mpr ⟨hz, hz'⟩)

/-- No bounded initial segment of the chosen basic opens covers the space. -/
private def NoPrefixCover (X B f : ZFSet.{u}) : Prop :=
  ∀ δ ∈ X, ¬ ∀ β ∈ X, ∃ i ∈ δ, β ∈ apply B (ZFSet.pair i (apply f i))

private def noPrefixCoverF : ZFFormula :=
  ball 0 (.not (ball 1 (bex 1 (bindApply 5 0 (bindPair 1 0 (bindApply 6 0 (.mem 4 0)))))))

private theorem realize_noPrefixCoverF (hX : ρ 0 ∈ N) (hB : ρ 1 ∈ N) (hf : ρ 2 ∈ N) :
    Realize N noPrefixCoverF ρ ↔ NoPrefixCover (ρ 0) (ρ 1) (ρ 2) := by
  have hT := TransitiveModel.trans (M := N)
  rw [noPrefixCoverF, NoPrefixCover, realize_ball_of_transitive hT hX]
  refine forall_congr' fun δ ↦ imp_congr_right fun hδ ↦ ?_
  rw [realize_not, realize_ball_of_transitive hT (by simpa using hX)]
  refine not_congr (forall_congr' fun β ↦ imp_congr_right fun _ ↦ ?_)
  rw [realize_bex_of_transitive hT (by simpa using hT hX hδ)]
  refine exists_congr fun a ↦ and_congr_right fun ha ↦ ?_
  have haN := hT (hT hX hδ) ha
  have hfa := apply_mem hf haN
  rw [realize_bindApply (by simpa using hf) (by simpa using haN),
    realize_bindPair (by simpa using haN) (by simpa using hfa),
    realize_bindApply (by simpa using hB) (by simpa using TransitiveModel.pair_mem haN hfa),
    realize_mem]
  rfl

end Tests

section Cellularity

variable {N : Set ZFSet.{u}} [TransitiveModel N] {B : ZFSet.{u}}

/-- Enumerate ω₂ members of a family too large to inject into ω₁. -/
private theorem exists_longFamily {A : ZFSet.{u}} (hAN : A ∈ N)
    (hA : A ⊆ ZFSet.prod (aleph2In N) ZFSet.omega)
    (hd : ∀ p ∈ A, ∀ q ∈ A, p ≠ q → apply B p ∩ apply B q = ∅)
    (hLarge : ¬ HasInjectionIn N A (aleph1In N)) :
    ∃ f ∈ N, ZFSet.IsFunc (aleph2In N) (ZFSet.prod (aleph2In N) ZFSet.omega) f ∧
      LongFamily (aleph2In N) B f := by
  have hInj : HasInjectionIn N (aleph2In N) A := by
    by_contra hNo
    obtain ⟨γ, hγ, hAγ⟩ := exists_mem_hasInjectionIn_of_not_hasInjectionIn (M := N)
      aleph2In_mem isOrdinal_aleph2In hAN hNo
    exact hLarge (hasInjectionIn_trans hAN (TransitiveModel.trans aleph2In_mem hγ)
      aleph1In_mem hAγ (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hγ))
  obtain ⟨f, hfN, hf, hi⟩ := hInj
  refine ⟨f, hfN, ⟨?_, hf.2⟩, ?_⟩
  · intro p hp
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hA hb⟩
  · intro i hi' j hj hne
    have hg (x) (hx : x ∈ aleph2In N) : ZFSet.pair x (apply f x) ∈ f :=
      pair_apply_mem (isFunction_of_isFunc hf) (dom_eq_of_isFunc hf ▸ hx)
    have hfi := apply_mem_codomain hf hi'
    have hfj := apply_mem_codomain hf hj
    have hne' : apply f i ≠ apply f j := fun he ↦
      hne (hi i hi' j hj _ hfj (he ▸ hg i hi') (hg j hj))
    exact ⟨hne', hd _ hfi _ hfj hne'⟩

/-- The range of a long family contradicts the cellularity bound in its model. -/
private theorem not_longFamily {g : ZFSet.{u}} (hc : HasBasicCellularityAleph1In N B)
    (hgN : g ∈ N) (hg : ZFSet.IsFunc (aleph2In N) (ZFSet.prod (aleph2In N) ZFSet.omega) g)
    (hfam : LongFamily (aleph2In N) B g) : False := by
  have hg' := isFunction_of_isFunc hg
  have hInj : IsInjection (aleph2In N) (ran g) g := by
    refine ⟨dom_eq_of_isFunc hg ▸ hg'.isFunc_dom_ran, ?_⟩
    intro i hi j hj y _ hy hy'
    by_contra hne
    exact (hfam i hi j hj hne).1 ((apply_eq_of_mem hg' hy).trans (apply_eq_of_mem hg' hy').symm)
  apply not_hasInjectionIn_aleph2In_aleph1In (M := N)
  apply hasInjectionIn_trans aleph2In_mem (ran_mem hgN) aleph1In_mem ⟨g, hgN, hInj⟩
  apply hc _ (ran_mem hgN)
  · intro p hp
    obtain ⟨i, hi⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hg.1 hi)).2
  · intro p hp q hq hne
    obtain ⟨i, hi⟩ := mem_ran.mp hp
    obtain ⟨j, hj⟩ := mem_ran.mp hq
    have hne' : i ≠ j := fun h ↦ hne (hg'.2 j p q (h ▸ hi) hj)
    rw [← apply_eq_of_mem hg' hi, ← apply_eq_of_mem hg' hj]
    exact (hfam i (ZFSet.pair_mem_prod.mp (hg.1 hi)).1 j
      (ZFSet.pair_mem_prod.mp (hg.1 hj)).1 hne').2

/-- A bounded prefix contains any given pair of distinct indices. -/
private theorem longFamily_of_prefixes {g : ZFSet.{u}}
    (h : ∀ δ ∈ aleph2In N, ∃ t, LongFamily (aleph2In N) B t ∧
      ∀ ξ ∈ δ, apply t ξ = apply g ξ) :
    LongFamily (aleph2In N) B g := by
  intro i hi j hj hne
  have hδ : ∃ δ ∈ aleph2In N, i ∈ δ ∧ j ∈ δ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hi)
      (isOrdinal_aleph2In.mem hj) with hij | he | hji
    · exact ⟨_, isLimitOrdinal_aleph2In.2.2 _ hj, ZFSet.mem_insert_iff.mpr (Or.inr hij),
        ZFSet.mem_insert_iff.mpr (Or.inl rfl)⟩
    · exact (hne he).elim
    · exact ⟨_, isLimitOrdinal_aleph2In.2.2 _ hi, ZFSet.mem_insert_iff.mpr (Or.inl rfl),
        ZFSet.mem_insert_iff.mpr (Or.inr hji)⟩
  obtain ⟨δ, hδ, hiδ, hjδ⟩ := hδ
  obtain ⟨t, ht, hEq⟩ := h δ hδ
  rw [← hEq _ hiδ, ← hEq _ hjδ]
  exact ht i hi j hj hne

end Cellularity

section Preservation

variable (M : CTM.{u}) (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
  (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
  {G : Set ZFSet.{u}}
  (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1
    (hκReg.1.1.isTransitive _ hWκLt)) G)

include hGCH hG

/-- Fix a condition forcing both functionality and a test on the sequence. For each
bounded prefix of a single ground sequence there is a sequence passing the test
and agreeing with the ground sequence on that prefix. -/
private theorem reflect_test {Test : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {φ : ZFFormula}
    (hφ : ∀ {N : Set ZFSet.{u}} [TransitiveModel N] {ρ : ℕ → ZFSet.{u}},
      ρ 0 ∈ N → ρ 1 ∈ N → ρ 2 ∈ N →
        (Realize N φ ρ ↔ Test (ρ 0) (ρ 1) (ρ 2)))
    {B A f : ZFSet.{u}} (hBM : B ∈ M.carrier) (hAM : A ∈ M.carrier)
    (hfMG : f ∈ (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier)
    (hf : ZFSet.IsFunc (aleph2In M.carrier) A f) (hTest : Test (aleph2In M.carrier) B f) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) A g ∧
      ∀ δ ∈ aleph2In M.carrier, ∃ t, Test (aleph2In M.carrier) B t ∧
        ∀ ξ ∈ δ, apply t ξ = apply g ξ := by
  let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  have : TransitiveModel M.carrier := M.model
  have hXM : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  obtain ⟨τ, hτM, hτName, rfl⟩ := hfMG
  let ψ := ZFFormula.and (isFunc 0 3 2) φ
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => check P.one (aleph2In M.carrier)
    | 1 => check P.one B
    | 2 => τ
    | _ => check P.one A
  have hσM : ∀ i, σ i ∈ M.carrier := by
    rintro (_ | _ | _ | _)
    · exact check_mem P.one_mem hXM
    · exact check_mem P.one_mem hBM
    · exact hτM
    · exact check_mem P.one_mem hAM
  have hσName : ∀ i, IsName P.P (σ i) := by
    rintro (_ | _ | _ | _) <;> first | exact isName_check P.one_mem_P _ | exact hτName
  have hEval {H : Set ZFSet.{u}} (hH : IsGeneric P H) :
      Realize (M.extend P hH).carrier ψ (val H ∘ σ) ↔
        ZFSet.IsFunc (aleph2In M.carrier) A (val H τ) ∧
          Test (aleph2In M.carrier) B (val H τ) := by
    let N := (M.extend P hH).carrier
    have : TransitiveModel N := (M.extend P hH).model
    have hρ (i : ℕ) : (val H ∘ σ) i ∈ N := ⟨σ i, hσM i, hσName i, rfl⟩
    dsimp only [ψ]
    rw [realize_and, realize_isFunc (TransitiveModel.trans (M := N)) (hρ 0) (hρ 3) (hρ 2),
      hφ (hρ 0) (hρ 1) (hρ 2)]
    simp only [Function.comp_apply, σ, val_check hH.one_mem]
  obtain ⟨p, hpG, hp⟩ := (truth_lemma hG ψ hσM hσName).mp ((hEval hG).mpr ⟨hf, hTest⟩)
  have hSpec {H : Set ZFSet.{u}} (hH : IsGeneric P H) (hpH : p ∈ H) :
      ZFSet.IsFunc (aleph2In M.carrier) A (val H τ) ∧
        Test (aleph2In M.carrier) B (val H τ) :=
    (hEval hH).mp ((truth_lemma hH ψ hσM hσName).mpr ⟨p, hpH, hp⟩)
  obtain ⟨g, hgM, hg, hApprox⟩ := exists_ground_func_approx M hGCH hκM hκReg hWκLt
    hAM hτM hτName (hG.subset hpG) (fun hH hpH ↦ (hSpec hH hpH).1)
  refine ⟨g, hgM, hg, fun δ hδ ↦ ?_⟩
  obtain ⟨H, hH, hpH, hEq⟩ := hApprox δ hδ
  exact ⟨val H τ, (hSpec hH hpH).2, hEq⟩

/-- Any disjoint family that is too large in the extension gives one in the ground model. -/
private theorem preserves_cellularity {B : ZFSet.{u}} (hBM : B ∈ M.carrier)
    (hc : HasBasicCellularityAleph1In M.carrier B) :
    HasBasicCellularityAleph1In (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier B := by
  let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  let N := (M.extend P hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel N := (M.extend P hG).model
  have h₂ : aleph2In N = aleph2In M.carrier :=
    higherSouslinPoset_preserves_alephNatIn M hGCH hκM hκReg hWκLt hG 2
  intro A hAN hA hd
  by_contra hLarge
  obtain ⟨f, hfN, hf, hFam⟩ := exists_longFamily (N := N) hAN hA hd hLarge
  rw [h₂] at hf hFam
  have hAM : ZFSet.prod (aleph2In M.carrier) ZFSet.omega ∈ M.carrier :=
    TransitiveModel.prod_mem aleph2In_mem TransitiveModel.omega_mem
  obtain ⟨g, hgM, hg, hApprox⟩ := reflect_test M hGCH hκM hκReg hWκLt hG
    (φ := longFamilyF) (Test := LongFamily) realize_longFamilyF hBM hAM hfN hf hFam
  exact not_longFamily hc hgM hg (longFamily_of_prefixes hApprox)

/-- A ground-model subcover has bounded support in ω₂, so it already covers
for a single prefix of the approximating sequence. -/
private theorem preserves_lindelof {B : ZFSet.{u}} (hBM : B ∈ M.carrier)
    (hL : HasBasicLindelofAleph1In M.carrier B) :
    HasBasicLindelofAleph1In (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier B := by
  let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  let N := (M.extend P hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel N := (M.extend P hG).model
  have h₂ : aleph2In N = aleph2In M.carrier :=
    higherSouslinPoset_preserves_alephNatIn M hGCH hκM hκReg hWκLt hG 2
  intro f hf
  obtain ⟨hfN, hfFunc⟩ := (TransitiveModel.mem_funsIn (M := N)
    aleph2In_mem TransitiveModel.omega_mem).mp hf
  by_contra hLarge
  have hNo : NoPrefixCover (aleph2In N) B f := by
    intro δ hδ hcov
    exact hLarge ⟨δ, TransitiveModel.trans (M := N) aleph2In_mem hδ,
      isOrdinal_aleph2In.isTransitive _ hδ,
      hasInjectionIn_of_mem_cardSuccIn (M := N) aleph1In_mem hδ, hcov⟩
  rw [h₂] at hfFunc hNo
  obtain ⟨g, hgM, hg, hApprox⟩ := reflect_test M hGCH hκM hκReg hWκLt hG
    (φ := noPrefixCoverF) (Test := NoPrefixCover) realize_noPrefixCoverF
    hBM TransitiveModel.omega_mem hfN hfFunc hNo
  obtain ⟨S, hSM, hS, hSmall, hCov⟩ := hL g
    ((TransitiveModel.mem_funsIn aleph2In_mem TransitiveModel.omega_mem).mpr ⟨hgM, hg⟩)
  obtain ⟨δ, hδ, hSδ⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hSM hS hSmall
  obtain ⟨t, ht, hEq⟩ := hApprox δ hδ
  apply ht δ hδ
  intro β hβ
  obtain ⟨i, hi, hβi⟩ := hCov β hβ
  exact ⟨i, hSδ hi, by rw [hEq i (hSδ hi)]; exact hβi⟩

/-- Both first-countable witnesses survive the forcing that adds the higher Souslin tree.
We use the original bases on the unchanged ordinal ω₂. -/
theorem higherSouslinPoset_preserves_bucketD
    (hD₁ : ExistsBucketD1WitnessIn M.carrier) (hD₂ : ExistsBucketD2WitnessIn M.carrier) :
    ExistsBucketD1WitnessIn (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier ∧
    ExistsBucketD2WitnessIn (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier := by
  let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  let N := (M.extend P hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel N := (M.extend P hG).model
  have hSub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have h₂ : aleph2In N = aleph2In M.carrier :=
    higherSouslinPoset_preserves_alephNatIn M hGCH hκM hκReg hWκLt hG 2
  have hBase {B : ZFSet.{u}} (hb : IsFirstCountableOmegaTwoBaseIn M.carrier B) :
      IsFirstCountableOmegaTwoBaseIn N B := by
    rw [IsFirstCountableOmegaTwoBaseIn, h₂]
    refine ⟨⟨?_, hb.1.2⟩, hb.2⟩
    intro p hp
    obtain ⟨a, ha, U, hU, rfl⟩ := ZFSet.mem_prod.mp (hb.1.1 hp)
    obtain ⟨hUM, hUsub⟩ := (TransitiveModel.mem_powersetIn aleph2In_mem).mp hU
    exact ZFSet.pair_mem_prod.mpr ⟨ha,
      (TransitiveModel.mem_powersetIn (hSub aleph2In_mem)).mpr ⟨hSub hUM, hUsub⟩⟩
  have hDisc {B : ZFSet.{u}} (hd : HasClosedDiscreteAleph2In M.carrier B) :
      HasClosedDiscreteAleph2In N B := by
    rw [HasClosedDiscreteAleph2In, h₂]
    obtain ⟨E, hEM, hE, ⟨f, hfM, hf⟩, h⟩ := hd
    exact ⟨E, hSub hEM, hE, ⟨f, hSub hfM, hf⟩, h⟩
  obtain ⟨B₁, hB₁M, hb₁, hc₁, hL⟩ := hD₁
  obtain ⟨B₂, hB₂M, hb₂, hc₂, hd⟩ := hD₂
  exact ⟨⟨B₁, hSub hB₁M, hBase hb₁,
      preserves_cellularity M hGCH hκM hκReg hWκLt hG hB₁M hc₁,
      preserves_lindelof M hGCH hκM hκReg hWκLt hG hB₁M hL⟩,
    ⟨B₂, hSub hB₂M, hBase hb₂,
      preserves_cellularity M hGCH hκM hκReg hWκLt hG hB₂M hc₂, hDisc hd⟩⟩

end Preservation

assert_standard_axioms higherSouslinPoset_preserves_bucketD

end TopologyByExample.Forcing

end

end _Consolidated_005

-- Source: TopologyByExample.Forcing.Examples.OCAFull
section _Consolidated_006

/-!
# The full Open Coloring Axiom inside a transitive model

`OCAIn M` is Todorčević's Open Coloring Axiom evaluated in a transitive model `M`: it is
`OCAAleph1In M` with the restriction `|X| ≤ ℵ₁` removed. For every `X ⊆ ω^ω` in `M` and every
symmetric basis `B ⊆ ω^{<ω} × ω^{<ω}` in `M`, either `X` has an uncountable `K₀`-homogeneous
subset in `M`, or `X` is `σ`-`K₁`-homogeneous in `M`.

## Main results

* `OCAIn`: the axiom; `ocaIn_implies_ocaAleph1In`: it implies the `ℵ₁` form.
* `ocaSentence`, `isSentence_ocaSentence`: the closed first-order sentence.
* `satisfies_ocaSentence`: `Satisfies M ocaSentence ↔ OCAIn M` for every transitive model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section OCAFullDefs

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- **Todorčević's Open Coloring Axiom inside `M`**: for every `X ⊆ ω^ω` in `M` and every
symmetric basis `B ⊆ (ω^{<ω}) × (ω^{<ω})` in `M`, either `X` has an uncountable
`K₀`-homogeneous subset `H ∈ M` or `X` is `σ`-`K₁`-homogeneous in `M`. -/
def OCAIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ X ∈ M, X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u} →
    ∀ B ∈ M, B ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}) →
      OCABasisSymm B →
      (∃ H ∈ M, H ⊆ X ∧ ¬ IsCountableIn M H ∧
        ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair B x y) ∨
      OCASigmaK1HomIn M X B

/-- The full axiom implies its `ℵ₁` restriction. -/
theorem ocaIn_implies_ocaAleph1In (h : OCAIn M) : OCAAleph1In M :=
  fun X hXM hXSub _ B hBM hBSub hBSymm => h X hXM hXSub B hBM hBSub hBSymm

/-- Closed first-order ZF sentence asserting `OCAIn`. -/
def ocaSentence : ZFFormula :=
  -- outer binders: `2=w, 1=bw, 0=fs` after the three `∃`;
  -- inside `∀ X`: `3=w, 2=bw, 1=fs, 0=X`;
  -- inside `∀ B`: `4=w, 3=bw, 2=fs, 1=X, 0=B`.
  .ex (.and (isOmega 0)
    (.ex (.and (isOmegaFunsF 1 0)
      (.ex (.and (ocaIsFinSeqsOmegaF 2 0)
        (.all ((subset 0 2).imp
          (.all ((ZFFormula.and (ball 0 (bex 3 (bex 4 (isPair 1 0 2))))
                  (ball 2 (ball 3 ((pairMemF 1 0 2).imp (pairMemF 0 1 2))))).imp
            (.or (.ex (.and (subset 0 2)
              (.and (.not (hasInjectionF 0 5))
                (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
                  (ocaOpenPairF 5 3 1 0)))))))
              (ocaSigmaK1HomF 4 2 1 0)))))))))))

theorem isSentence_ocaSentence : ocaSentence.IsSentence := rfl

/-! The `Realize` lemmas for `ocaIsFinSeqsOmegaF`, `ocaOpenPairF` and `ocaSigmaK1HomF` are
private to `OCAModel`; they are restated here. -/

private theorem realize_ocaIsFinSeqsOmegaF {w fs : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega.{u}) (hfs : ρ fs ∈ M) :
    Realize M (ocaIsFinSeqsOmegaF w fs) ρ ↔ ρ fs = finSeqs ZFSet.omega.{u} := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFSM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  rw [ocaIsFinSeqsOmegaF, realize_all]
  constructor
  · intro hall; ext s; rw [mem_finSeqs]; constructor
    · intro hs
      have hsM := hT hfs hs
      have h := hall s hsM
      rw [realize_iff, realize_mem, realize_bex_of_transitive hT (by simpa [hw] using hW)] at h
      obtain ⟨n, hnW, hF⟩ := h.mp hs
      have hnM := hT (by simpa [hw] using hW) hnW
      rw [realize_isFunc hT hnM (by simpa [hw] using hW) hsM] at hF
      exact ⟨n, by simpa [hw] using hnW, by simpa [hw] using hF⟩
    · rintro ⟨n, hnW, hF⟩
      have hsM := hT hFSM (mem_finSeqs.mpr ⟨n, hnW, hF⟩)
      have hnM := hT hW hnW
      have h := hall s hsM
      rw [realize_iff, realize_mem, realize_bex_of_transitive hT (by simpa [hw] using hW)] at h
      refine h.mpr ⟨n, by simpa [hw] using hnW, ?_⟩
      rw [realize_isFunc hT hnM (by simpa [hw] using hW) hsM]
      simpa [hw] using hF
  · intro heq s hsM
    rw [realize_iff, realize_mem, realize_bex_of_transitive hT (by simpa [hw] using hW)]
    simp only [envCons_zero, envCons_succ, heq, hw, mem_finSeqs]
    exact exists_congr fun n => and_congr_right fun hnW => by
      have hnM := hT hW hnW
      rw [realize_isFunc hT hnM (by simpa [hw] using hW) hsM]
      simp only [envCons_zero, envCons_succ, hw]


private theorem realize_ocaOpenPairF {fs B x y : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfs : ρ fs = finSeqs ZFSet.omega.{u}) (hBM : ρ B ∈ M) :
    Realize M (ocaOpenPairF fs B x y) ρ ↔ OCAOpenPair (ρ B) (ρ x) (ρ y) := by
  have hT := TransitiveModel.trans (M := M)
  have hFSM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hfsM : ρ fs ∈ M := hfs ▸ hFSM
  rw [ocaOpenPairF, realize_bex_of_transitive hT hfsM]
  simp only [OCAOpenPair, hfs]
  refine exists_congr fun s => and_congr_right fun hs => ?_
  have hsM := hT hFSM hs
  rw [realize_bex_of_transitive hT (by simpa [hfs] using hFSM)]
  simp only [envCons_succ, hfs]
  refine exists_congr fun t => and_congr_right fun ht => ?_
  have htM := hT hFSM ht
  rw [realize_and, realize_pairMemF (by simpa using hBM), realize_and,
    realize_subset hT (by simpa using hsM), realize_subset hT (by simpa using htM)]
  simp only [envCons_zero, envCons_succ]


private theorem realize_ocaSigmaK1HomF {w fs X B : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega.{u}) (hfs : ρ fs = finSeqs ZFSet.omega.{u})
    (hXM : ρ X ∈ M) (hBM : ρ B ∈ M) :
    Realize M (ocaSigmaK1HomF w fs X B) ρ ↔ OCASigmaK1HomIn M (ρ X) (ρ B) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  rw [ocaSigmaK1HomF, realize_ex]
  unfold OCASigmaK1HomIn
  refine exists_congr fun C => and_congr_right fun hCM => ?_
  rw [realize_and, realize_and, realize_and]
  have hPart1 : Realize M (ball 0 (bex (w + 2) (.ex (.and (isPair 1 0 2) (subset 0 (X + 4))))))
        (envCons C ρ) ↔
      C ⊆ ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M (ρ X)) := by
    rw [realize_ball_of_transitive hT hCM]; constructor
    · intro h pr hpr
      have hprM := hT hCM hpr
      have h1 := h pr hpr
      rw [realize_bex_of_transitive hT (by simpa [hw] using hW)] at h1
      obtain ⟨n, hnW, h2⟩ := h1
      rw [realize_ex] at h2
      obtain ⟨A, hAM, h3⟩ := h2
      rw [realize_and, realize_isPair hT (by simpa using hprM),
        realize_subset hT (by simpa using hAM)] at h3
      simp only [envCons_zero, envCons_succ, hw] at h3 hnW
      rw [h3.1]
      exact ZFSet.pair_mem_prod.mpr ⟨hnW, (TransitiveModel.mem_powersetIn hXM).mpr ⟨hAM, h3.2⟩⟩
    · intro hSub pr hpr
      have hprM := hT hCM hpr
      obtain ⟨n, hnW, A, hAP, rfl⟩ := ZFSet.mem_prod.mp (hSub hpr)
      obtain ⟨hAM, hASub⟩ := (TransitiveModel.mem_powersetIn hXM).mp hAP
      rw [realize_bex_of_transitive hT (by simpa [hw] using hW)]
      refine ⟨n, by simpa [hw] using hnW, ?_⟩
      rw [realize_ex]
      refine ⟨A, hAM, ?_⟩
      rw [realize_and, realize_isPair hT (by simpa using hprM),
        realize_subset hT (by simpa using hAM)]
      exact ⟨rfl, hASub⟩
  have hPart2 : Realize M (ball (w + 1) (.ex (.and (pairMemF 1 0 2)
        (all ((pairMemF 2 0 3).imp (.eq 0 1)))))) (envCons C ρ) ↔
      ∀ n ∈ ZFSet.omega.{u}, ∃! A, ZFSet.pair n A ∈ C := by
    rw [realize_ball_of_transitive hT (by simpa [hw] using hW)]
    simp only [envCons_succ, hw]
    refine forall_congr' fun n => imp_congr_right fun hnW => ?_
    rw [realize_ex]; constructor
    · rintro ⟨A, hAM, h1⟩
      rw [realize_and, realize_pairMemF (by simpa using hCM), realize_all] at h1
      simp only [envCons_zero, envCons_succ] at h1
      refine ⟨A, h1.1, fun A' hA' => ?_⟩
      have hA'M : A' ∈ M := oca_snd_mem_of_pair_mem (hT hCM hA')
      have h2 := h1.2 A' hA'M
      rw [realize_imp, realize_pairMemF (by simpa using hCM), realize_eq] at h2
      exact h2 hA'
    · rintro ⟨A, hnA, hUniq⟩
      have hAM : A ∈ M := oca_snd_mem_of_pair_mem (hT hCM hnA)
      refine ⟨A, hAM, ?_⟩
      rw [realize_and, realize_pairMemF (by simpa using hCM), realize_all]
      refine ⟨hnA, fun A' hA'M => ?_⟩
      rw [realize_imp, realize_pairMemF (by simpa using hCM), realize_eq]
      exact fun hA' => hUniq A' hA'
  rw [hPart1, hPart2]
  constructor
  · rintro ⟨hSub, hUniq, hCov, hHom⟩
    have hCFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M (ρ X)) C :=
      ⟨hSub, hUniq⟩
    refine ⟨hCFunc, fun x hxX => ?_, fun n hnW x hx y hy hxy => ?_⟩
    · rw [realize_ball_of_transitive hT (by simpa using hXM)] at hCov
      have h1 := hCov x hxX
      rw [realize_bex_of_transitive hT (by simpa [hw] using hW)] at h1
      obtain ⟨n, hnW, h2⟩ := h1
      rw [realize_ex] at h2
      obtain ⟨A, hAM, h3⟩ := h2
      rw [realize_and, realize_pairMemF (by simpa using hCM), realize_mem] at h3
      simp only [envCons_zero, envCons_succ, hw] at h3 hnW
      exact ⟨n, hnW, (apply_eq_of_mem (isFunction_of_isFunc hCFunc) h3.1).symm ▸ h3.2⟩
    · rw [realize_ball_of_transitive hT (by simpa [hw] using hW)] at hHom
      have h1 := hHom n (by simpa [hw] using hnW)
      rw [realize_all] at h1
      have hPair := pair_apply_mem (isFunction_of_isFunc hCFunc)
        ((dom_eq_of_isFunc hCFunc).symm ▸ hnW)
      have hAM : apply C n ∈ M := oca_snd_mem_of_pair_mem (hT hCM hPair)
      have h2 := h1 (apply C n) hAM
      rw [realize_imp, realize_pairMemF (by simpa using hCM)] at h2
      have h3 := h2 hPair
      rw [realize_ball_of_transitive hT hAM] at h3
      have h4 := h3 x hx
      rw [realize_ball_of_transitive hT (by simpa using hAM)] at h4
      have h5 := h4 y hy
      rw [realize_imp, realize_not, realize_eq, realize_not,
        realize_ocaOpenPairF (by simpa using hfs) (by simpa using hBM)] at h5
      exact h5 hxy
  · rintro ⟨⟨hSub, hUniq⟩, hCov, hHom⟩
    have hCFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M (ρ X)) C :=
      ⟨hSub, hUniq⟩
    refine ⟨hSub, hUniq, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT (by simpa using hXM)]
      intro x hxX
      obtain ⟨n, hnW, hxCn⟩ := hCov x hxX
      have hPair := pair_apply_mem (isFunction_of_isFunc hCFunc)
        ((dom_eq_of_isFunc hCFunc).symm ▸ hnW)
      have hAM : apply C n ∈ M := oca_snd_mem_of_pair_mem (hT hCM hPair)
      rw [realize_bex_of_transitive hT (by simpa [hw] using hW)]
      refine ⟨n, by simpa [hw] using hnW, ?_⟩
      rw [realize_ex]
      refine ⟨apply C n, hAM, ?_⟩
      rw [realize_and, realize_pairMemF (by simpa using hCM), realize_mem]
      exact ⟨hPair, hxCn⟩
    · rw [realize_ball_of_transitive hT (by simpa [hw] using hW)]
      intro n hnW
      rw [realize_all]
      intro A hAM
      rw [realize_imp, realize_pairMemF (by simpa using hCM)]
      intro hnA
      have hAEq : apply C n = A := apply_eq_of_mem (isFunction_of_isFunc hCFunc) hnA
      rw [realize_ball_of_transitive hT hAM]
      intro x hxA
      rw [realize_ball_of_transitive hT (by simpa using hAM)]
      intro y hyA
      rw [realize_imp, realize_not, realize_eq, realize_not,
        realize_ocaOpenPairF (by simpa using hfs) (by simpa using hBM)]
      intro hxy
      exact hHom n (by simpa [hw] using hnW) x (hAEq.symm ▸ hxA) y (hAEq.symm ▸ hyA) hxy



theorem satisfies_ocaSentence {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M ocaSentence ↔ OCAIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hBW : omegaFunsIn M ∈ M := omegaFunsIn_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  unfold Satisfies ocaSentence OCAIn
  have hBodyIff : Realize M
      (.all ((subset 0 2).imp
        (.all ((ZFFormula.and (ball 0 (bex 3 (bex 4 (isPair 1 0 2))))
                (ball 2 (ball 3 ((pairMemF 1 0 2).imp (pairMemF 0 1 2))))).imp
          (.or (.ex (.and (subset 0 2)
            (.and (.not (hasInjectionF 0 5))
              (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
                (ocaOpenPairF 5 3 1 0)))))))
            (ocaSigmaK1HomF 4 2 1 0))))))
      (envCons (finSeqs ZFSet.omega.{u}) (envCons (omegaFunsIn M)
        (envCons ZFSet.omega.{u} (fun _ => ∅)))) ↔
      ∀ X ∈ M, X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u} →
        ∀ B ∈ M, B ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}) →
          OCABasisSymm B →
          (∃ H ∈ M, H ⊆ X ∧ ¬ IsCountableIn M H ∧
            ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair B x y) ∨
          OCASigmaK1HomIn M X B := by
    rw [realize_all]
    refine forall_congr' fun X => imp_congr_right fun hXM => ?_
    rw [realize_imp, realize_subset hT hXM]
    simp only [envCons_zero, envCons_succ, oca_funsIn_omega_eq_omegaFunsIn]
    refine imp_congr_right fun _ => ?_
    rw [realize_all]
    refine forall_congr' fun B => imp_congr_right fun hBM => ?_
    rw [realize_imp, realize_and]
    have hBSubIff : Realize M (ball 0 (bex 3 (bex 4 (isPair 1 0 2))))
          (envCons B (envCons X (envCons (finSeqs ZFSet.omega.{u})
            (envCons (omegaFunsIn M) (envCons ZFSet.omega.{u} (fun _ => ∅)))))) ↔
        B ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}) := by
      rw [realize_ball_of_transitive hT hBM]; constructor
      · intro h p hp
        have hpM := hT hBM hp
        have h1 := h p hp
        rw [realize_bex_of_transitive hT (by simpa using hFS)] at h1
        obtain ⟨s, hs, h2⟩ := h1
        rw [realize_bex_of_transitive hT (by simpa using hFS)] at h2
        obtain ⟨t, ht, h3⟩ := h2
        rw [realize_isPair hT (by simpa using hpM)] at h3
        simp only [envCons_zero, envCons_succ] at h3
        exact h3 ▸ ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩
      · intro hSub p hp
        have hpM := hT hBM hp
        obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hSub hp)
        rw [realize_bex_of_transitive hT (by simpa using hFS)]
        refine ⟨s, hs, ?_⟩
        rw [realize_bex_of_transitive hT (by simpa using hFS)]
        refine ⟨t, ht, ?_⟩
        rw [realize_isPair hT (by simpa using hpM)]; rfl
    have hBSymmIff : B ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}) →
        (Realize M (ball 2 (ball 3 ((pairMemF 1 0 2).imp (pairMemF 0 1 2))))
          (envCons B (envCons X (envCons (finSeqs ZFSet.omega.{u})
            (envCons (omegaFunsIn M) (envCons ZFSet.omega.{u} (fun _ => ∅)))))) ↔
          OCABasisSymm B) := by
      intro hBSub
      rw [realize_ball_of_transitive hT (by simpa using hFS)]
      constructor
      · intro h s t hst
        obtain ⟨hs, ht⟩ := ZFSet.pair_mem_prod.mp (hBSub hst)
        have h1 := h s hs
        rw [realize_ball_of_transitive hT (by simpa using hFS)] at h1
        have h2 := h1 t ht
        rw [realize_imp, realize_pairMemF (by simpa using hBM),
          realize_pairMemF (by simpa using hBM)] at h2
        exact h2 hst
      · intro hSymm s hs
        rw [realize_ball_of_transitive hT (by simpa using hFS)]
        intro t ht
        rw [realize_imp, realize_pairMemF (by simpa using hBM),
          realize_pairMemF (by simpa using hBM)]
        exact hSymm s t
    rw [hBSubIff, and_imp]
    refine imp_congr_right fun hBSub => ?_
    rw [hBSymmIff hBSub]
    refine imp_congr_right fun _ => ?_
    rw [realize_or, realize_ocaSigmaK1HomF (w := 4) (fs := 2) (X := 1) (B := 0) rfl rfl hXM hBM]
    refine or_congr_left ?_
    rw [realize_ex]
    refine exists_congr fun H => and_congr_right fun hHM => ?_
    rw [realize_and, realize_subset hT hHM,
      realize_and, realize_not, realize_hasInjectionF hT hHM (by simpa using hW)]
    refine and_congr_right fun _ => and_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT hHM]
    refine forall_congr' fun x => imp_congr_right fun hxH => ?_
    rw [realize_ball_of_transitive hT (by simpa using hHM)]
    refine forall_congr' fun y => imp_congr_right fun hyH => ?_
    rw [realize_imp, realize_not, realize_eq,
      realize_ocaOpenPairF (fs := 5) (B := 3) (x := 1) (y := 0) rfl (by simpa using hBM)]
    rfl
  constructor
  · rintro ⟨w, hwM, hΩ, bw, hbwM, hBW', fs, hfsM, hFS', hBody⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isOmegaFunsF (w := 1) (W := 0) rfl hbwM] at hBW'
    simp only [envCons_zero] at hBW'; subst hBW'
    rw [realize_ocaIsFinSeqsOmegaF (w := 2) (fs := 0) rfl hfsM] at hFS'
    simp only [envCons_zero] at hFS'; subst hFS'
    exact hBodyIff.mp hBody
  · intro hOCA
    refine ⟨ZFSet.omega.{u}, hW, ?_, omegaFunsIn M, hBW, ?_,
      finSeqs ZFSet.omega.{u}, hFS, ?_, hBodyIff.mpr hOCA⟩
    · rw [realize_isOmega_iff hT hW]; rfl
    · rw [realize_isOmegaFunsF (w := 1) (W := 0) rfl hBW]; rfl
    · rw [realize_ocaIsFinSeqsOmegaF (w := 2) (fs := 0) rfl hFS]; rfl

end OCAFullDefs

end TopologyByExample.Forcing

end

end _Consolidated_006

-- Source: TopologyByExample.Forcing.Examples.SmallPrecaliber.Sentence
section _Consolidated_007

/-!
# The small precaliber principle as a first-order sentence

The *small precaliber principle* in a transitive model `M` (`SmallPrecaliberIn M`) says: for
every ccc forcing poset of `M` of size at most `ℵ₁` in which compatible conditions have a
weakest common extension, and every set `A ∈ M` of conditions such that every condition is
compatible with a member of `A` outside any prescribed subset of `A` countable in `M`, some
filter in `M` contains a subset of `A` that is uncountable in `M`.

It follows from Martin's axiom at `ℵ₁` and fails when there is a Souslin tree, and its failure
in the universe is equivalent to the existence of a non-metrizable Corson compact space with the
countable chain condition; these facts are proved in the files that build on this one. This
file defines the principle and the sentence `smallPrecaliberSentence` of the language of set
theory expressing it, and proves that a transitive model satisfies the sentence iff the
principle holds in it (`satisfies_smallPrecaliberSentence_iff`).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- The small precaliber principle in `M`: in every ccc forcing poset of size at most `ℵ₁` with
weakest common extensions of compatible conditions, every set `A` of conditions that meets the
compatibility class of every condition outside every countable subset of `A` has an uncountable
subset contained in a filter. -/
def SmallPrecaliberIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), HasCCC M poset → HasInjectionIn M poset.P (aleph1In M) →
    (∀ p ∈ poset.P, ∀ q ∈ poset.P, poset.Compat p q →
      ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q ∧
        ∀ s ∈ poset.P, poset.Le s p → poset.Le s q → poset.Le s r) →
    ∀ A ∈ M, A ⊆ poset.P →
      (∀ p ∈ poset.P, ∀ Z ∈ M, Z ⊆ A → IsCountableIn M Z →
        ∃ a ∈ A, a ∉ Z ∧ poset.Compat a p) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        ∃ Z ∈ M, Z ⊆ A ∧ Z ⊆ H ∧ ¬ IsCountableIn M Z

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `v_p` and `v_q` are compatible in `(v_P, v_le)`. -/
def ZFFormula.posetCompatF (P le p q : ℕ) : ZFFormula :=
  bex P (.and (pairMemF 0 (p + 1) (le + 1)) (pairMemF 0 (q + 1) (le + 1)))

theorem realize_posetCompatF {P le p q : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (posetCompatF P le p q) ρ ↔
      ∃ r ∈ ρ P, ZFSet.pair r (ρ p) ∈ ρ le ∧ ZFSet.pair r (ρ q) ∈ ρ le := by
  have hT := TransitiveModel.trans (M := M)
  rw [posetCompatF, realize_bex_of_transitive hT hPM]
  refine exists_congr fun r => and_congr_right fun _ => ?_
  rw [realize_and, realize_pairMemF (by simpa using hleM),
    realize_pairMemF (by simpa using hleM)]; simp

/-- Compatible conditions of `(v_P, v_le)` have a weakest common extension. -/
def ZFFormula.hasWeakestExtensionsF (P le : ℕ) : ZFFormula :=
  ball P (ball (P + 1) ((posetCompatF (P + 2) (le + 2) 1 0).imp
    (bex (P + 2) (.and (pairMemF 0 2 (le + 3)) (.and (pairMemF 0 1 (le + 3))
      (ball (P + 3) ((ZFFormula.and (pairMemF 0 3 (le + 4)) (pairMemF 0 2 (le + 4))).imp
        (pairMemF 0 1 (le + 4)))))))))

theorem realize_hasWeakestExtensionsF {P le : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (hasWeakestExtensionsF P le) ρ ↔
      ∀ p ∈ ρ P, ∀ q ∈ ρ P, (∃ r ∈ ρ P, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le) →
        ∃ r ∈ ρ P, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le ∧
          ∀ s ∈ ρ P, ZFSet.pair s p ∈ ρ le → ZFSet.pair s q ∈ ρ le →
            ZFSet.pair s r ∈ ρ le := by
  have hT := TransitiveModel.trans (M := M)
  rw [hasWeakestExtensionsF, realize_ball_of_transitive hT hPM]
  refine forall_congr' fun p => imp_congr_right fun _ => ?_
  rw [realize_ball_of_transitive hT (by simpa using hPM)]
  refine forall_congr' fun q => imp_congr_right fun _ => ?_
  rw [realize_imp, realize_posetCompatF (by simpa using hPM) (by simpa using hleM),
    realize_bex_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ]
  refine imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ => ?_
  rw [realize_and, realize_and, realize_pairMemF (by simpa using hleM),
    realize_pairMemF (by simpa using hleM), realize_ball_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ]
  refine and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun s => imp_congr_right fun _ => ?_
  rw [realize_imp, realize_and, realize_pairMemF (by simpa using hleM),
    realize_pairMemF (by simpa using hleM), realize_pairMemF (by simpa using hleM)]
  simp only [envCons_zero, envCons_succ, and_imp]

/-- Every condition of `(v_P, v_le)` is compatible with a member of `v_A` outside any given
countable subset of `v_A` (assuming `ρ w = ω`). -/
def ZFFormula.meetsCocountablyF (w P le A : ℕ) : ZFFormula :=
  ball P (all ((ZFFormula.and (subset 0 (A + 2)) (hasInjectionF 0 (w + 2))).imp
    (bex (A + 2) (.and (.not (.mem 0 1)) (posetCompatF (P + 3) (le + 3) 0 2)))))

theorem realize_meetsCocountablyF {w P le A : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hAM : ρ A ∈ M) :
    Realize M (meetsCocountablyF w P le A) ρ ↔
      ∀ p ∈ ρ P, ∀ Z ∈ M, Z ⊆ ρ A → IsCountableIn M Z →
        ∃ a ∈ ρ A, a ∉ Z ∧ ∃ r ∈ ρ P, ZFSet.pair r a ∈ ρ le ∧ ZFSet.pair r p ∈ ρ le := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [meetsCocountablyF, realize_ball_of_transitive hT hPM]
  refine forall_congr' fun p => imp_congr_right fun _ => ?_
  rw [realize_all]
  refine forall_congr' fun Z => imp_congr_right fun hZM => ?_
  rw [realize_imp, realize_and, realize_subset hT hZM,
    realize_hasInjectionF hT hZM (by simpa using hwM),
    realize_bex_of_transitive hT (by simpa using hAM)]
  simp only [envCons_zero, envCons_succ, hw, IsCountableIn, and_imp]
  refine imp_congr_right fun _ => imp_congr_right fun _ =>
    exists_congr fun a => and_congr_right fun _ => ?_
  rw [realize_and, realize_not, realize_mem,
    realize_posetCompatF (by simpa using hPM) (by simpa using hleM)]
  simp only [envCons_zero, envCons_succ]

/-- Closed first-order sentence for the small precaliber principle (`SmallPrecaliberIn`). -/
def smallPrecaliberSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (all (all (all
        ((ZFFormula.and (isForcingPosetF 2 1 0) (.and (isCCCF 4 2 1)
            (.and (hasInjectionF 2 3) (hasWeakestExtensionsF 2 1)))).imp
          (all ((ZFFormula.and (subset 0 3) (meetsCocountablyF 5 3 2 0)).imp
            (.ex (.and (isFilterF 4 3 2 0)
              (.ex (.and (subset 0 2) (.and (subset 0 1)
                (.not (hasInjectionF 0 7))))))))))))))))

theorem isSentence_smallPrecaliberSentence : smallPrecaliberSentence.IsSentence := rfl

theorem satisfies_smallPrecaliberSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M smallPrecaliberSentence ↔ SmallPrecaliberIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hW1 : aleph1In M ∈ M := aleph1In_mem
  unfold Satisfies smallPrecaliberSentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨w1, hw1M, hw1, h2⟩ := h1
    rw [realize_isCardSuccF_omega (by simp) hw1M] at hw1; subst hw1
    intro poset hCCC hPInj hMeet A hAM hAP hAbund
    rw [realize_all] at h2; have h3 := h2 poset.P poset.P_mem
    rw [realize_all] at h3; have h4 := h3 poset.le poset.le_mem
    rw [realize_all] at h4; have h5 := h4 poset.one poset.one_mem
    rw [realize_imp, realize_and, realize_and, realize_and,
      realize_isForcingPosetF (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_isCCCF (by simp) (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_hasInjectionF hT (by simpa using poset.P_mem) (by simpa using hW1),
      realize_hasWeakestExtensionsF (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_all] at h5
    have hPos : poset.one ∈ poset.P ∧ poset.le ⊆ ZFSet.prod poset.P poset.P ∧
        (∀ p ∈ poset.P, ZFSet.pair p p ∈ poset.le) ∧
        (∀ p q r, ZFSet.pair p q ∈ poset.le → ZFSet.pair q r ∈ poset.le →
          ZFSet.pair p r ∈ poset.le) ∧
        (∀ p ∈ poset.P, ZFSet.pair p poset.one ∈ poset.le) :=
      ⟨poset.one_mem_P, poset.le_subset, poset.le_refl,
        fun _ _ _ h1 h2 => poset.le_trans h1 h2, poset.le_one⟩
    have h6 := h5 ⟨hPos, hCCC, hPInj, hMeet⟩ A hAM
    rw [realize_imp, realize_and, realize_subset hT hAM,
      realize_meetsCocountablyF (by simp) (by simpa using poset.P_mem)
        (by simpa using poset.le_mem) hAM, realize_ex] at h6
    obtain ⟨H, hHM, hHBody⟩ := h6 ⟨hAP, hAbund⟩
    rw [realize_and, realize_isFilterF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
      hHM, realize_ex] at hHBody
    obtain ⟨hF, Z, hZM, hZ⟩ := hHBody
    rw [realize_and, realize_and, realize_subset hT hZM, realize_subset hT hZM, realize_not,
      realize_hasInjectionF hT hZM (by simpa using hW)] at hZ
    exact ⟨H, hHM, hF.1, hF.2.1, hF.2.2.1, hF.2.2.2, Z, hZM, hZ.1, hZ.2.1, hZ.2.2⟩
  · intro hSPC
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨aleph1In M, hW1, (realize_isCardSuccF_omega (by simp) hW1).mpr rfl, ?_⟩
    rw [realize_all]; intro P hPM
    rw [realize_all]; intro le hleM
    rw [realize_all]; intro one honeM
    rw [realize_imp, realize_and, realize_and, realize_and,
      realize_isForcingPosetF (by simpa using hPM) (by simpa using hleM),
      realize_isCCCF (by simp) (by simpa using hPM) (by simpa using hleM),
      realize_hasInjectionF hT (by simpa using hPM) (by simpa using hW1),
      realize_hasWeakestExtensionsF (by simpa using hPM) (by simpa using hleM), realize_all]
    rintro ⟨⟨hOneP, hLeSub, hRefl, hTr, hOne⟩, hCCC, hPInj, hMeet⟩ A hAM
    let poset : ForcingPoset M :=
      { P := P, le := le, one := one, P_mem := hPM, le_mem := hleM, one_mem := honeM,
        one_mem_P := hOneP, le_subset := hLeSub, le_refl := hRefl, le_trans := @hTr,
        le_one := hOne }
    rw [realize_imp, realize_and, realize_subset hT hAM,
      realize_meetsCocountablyF (by simp) (by simpa using hPM) (by simpa using hleM) hAM,
      realize_ex]
    rintro ⟨hAP, hAbund⟩
    obtain ⟨H, hHM, hHSub, hHOne, hHUp, hHDir, Z, hZM, hZA, hZH, hZc⟩ :=
      hSPC poset hCCC hPInj hMeet A hAM hAP hAbund
    refine ⟨H, hHM, ?_⟩
    rw [realize_and, realize_isFilterF (by simpa using hPM) (by simpa using hleM) hHM,
      realize_ex]
    refine ⟨⟨hHSub, hHOne, hHUp, hHDir⟩, Z, hZM, ?_⟩
    rw [realize_and, realize_and, realize_subset hT hZM, realize_subset hT hZM, realize_not,
      realize_hasInjectionF hT hZM (by simpa using hW)]
    exact ⟨hZA, hZH, hZc⟩

end TopologyByExample.Forcing

end

end _Consolidated_007

-- Source: TopologyByExample.Forcing.Examples.SmallPrecaliber.Martin
section _Consolidated_008

/-!
# Martin's axiom at `ℵ₁` implies the small precaliber principle

In a transitive model `M` of Martin's axiom at `ℵ₁` the small precaliber principle
`SmallPrecaliberIn M` holds (`smallPrecaliberIn_of_martinAxiomAleph1In`).

Let `f` be an injection of the conditions into `ω₁` and let `A` be a set of conditions such
that every condition is compatible with a member of `A` outside any countable subset of `A`.
For `ξ < ω₁` the conditions below a member `a` of `A` with `f a ∉ ξ` form a dense set, because
the members of `A` with `f a ∈ ξ` form a countable set. A filter meeting these `ℵ₁` dense sets
contains members of `A` with arbitrarily large value of `f`, so its intersection with `A` is
uncountable.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Martin's axiom at `ℵ₁` in `M` implies the small precaliber principle in `M`. -/
theorem smallPrecaliberIn_of_martinAxiomAleph1In (hMA : MartinAxiomAleph1In M) :
    SmallPrecaliberIn M := by
  intro poset hCCC hPInj _ A hAM hAP hAb
  obtain ⟨f, hfM, hf⟩ := hPInj
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hPM : poset.P ∈ M := poset.P_mem
  have hleM : poset.le ∈ M := poset.le_mem
  -- the conditions below a member of `A` whose image under `f` is not in `ξ`
  let Dξ (ξ : ZFSet.{u}) := ZFSet.sep (fun q => ∃ a ∈ A,
    (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) poset.P
  let 𝒟 := ZFSet.sep (fun D => ∃ ξ ∈ aleph1In M,
      (∀ q ∈ D, ∃ a ∈ A, (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) ∧
      (∀ q ∈ poset.P, (∃ a ∈ A, (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) →
        q ∈ D)) (TransitiveModel.powersetIn M poset.P)
  have h𝒟M : 𝒟 ∈ M := by
    have hφ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 4, (∀ y ∈ ρ 1, ZFSet.pair a y ∉ ρ 5) ∧ ZFSet.pair (ρ 0) a ∈ ρ 6) :=
      PureDelta0.bex 4 ((PureDelta0.ball 2 (PureDelta0.pair_mem 1 0 7).not).and
        (PureDelta0.pair_mem 1 0 7))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ ξ ∈ ρ 1,
        (∀ q ∈ ρ 0, ∃ a ∈ ρ 2, (∀ y ∈ ξ, ZFSet.pair a y ∉ ρ 3) ∧ ZFSet.pair q a ∈ ρ 4) ∧
        (∀ q ∈ ρ 5, (∃ a ∈ ρ 2, (∀ y ∈ ξ, ZFSet.pair a y ∉ ρ 3) ∧ ZFSet.pair q a ∈ ρ 4) →
          q ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 hφ).and
        (PureDelta0.ball 6 (hφ.imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, A, f, poset.le, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hω1M
      · exact hAM
      · exact hfM
      · exact hleM
      · exact hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem hPM)
  have hDξMem : ∀ ξ ∈ aleph1In M, Dξ ξ ∈ 𝒟 := by
    intro ξ hξ
    have hM : Dξ ξ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a ∈ ρ 2, (∀ y ∈ ρ 1, ZFSet.pair a y ∉ ρ 3) ∧ ZFSet.pair (ρ 0) a ∈ ρ 4) :=
        PureDelta0.bex 2 ((PureDelta0.ball 2 (PureDelta0.pair_mem 1 0 5).not).and
          (PureDelta0.pair_mem 1 0 5))
      have hD1 := hRaw.toDefinable1 (M := M) [ξ, A, f, poset.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact TransitiveModel.trans hω1M hξ
        · exact hAM
        · exact hfM
        · exact hleM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hPM
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hPM).mpr ⟨hM, ZFSet.sep_subset⟩,
      ξ, hξ, fun q hq => (ZFSet.mem_sep.mp hq).2, fun q hq h => ZFSet.mem_sep.mpr ⟨hq, h⟩⟩
  have h𝒟Surj : HasSurjectionIn M (aleph1In M) 𝒟 := by
    let g := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M, ∃ D ∈ 𝒟, pr = ZFSet.pair ξ D ∧
        (∀ q ∈ D, ∃ a ∈ A, (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) ∧
        (∀ q ∈ poset.P, (∃ a ∈ A, (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) →
          q ∈ D)) (ZFSet.prod (aleph1In M) 𝒟)
    have hgM : g ∈ M := by
      have hφ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a ∈ ρ 6, (∀ y ∈ ρ 2, ZFSet.pair a y ∉ ρ 7) ∧ ZFSet.pair (ρ 0) a ∈ ρ 8) :=
        PureDelta0.bex 6 ((PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 9).not).and
          (PureDelta0.pair_mem 1 0 9))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair ξ D ∧
            (∀ q ∈ D, ∃ a ∈ ρ 3, (∀ y ∈ ξ, ZFSet.pair a y ∉ ρ 4) ∧ ZFSet.pair q a ∈ ρ 5) ∧
            (∀ q ∈ ρ 6, (∃ a ∈ ρ 3, (∀ y ∈ ξ, ZFSet.pair a y ∉ ρ 4) ∧ ZFSet.pair q a ∈ ρ 5) →
              q ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 hφ).and (PureDelta0.ball 8 (hφ.imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, 𝒟, A, f, poset.le, poset.P]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact hω1M
          · exact h𝒟M
          · exact hAM
          · exact hfM
          · exact hleM
          · exact hPM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M h𝒟M)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩, fun D hD => ?_⟩
    · refine ⟨Dξ ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hDξMem ξ hξ⟩,
        ξ, hξ, Dξ ξ, hDξMem ξ hξ, rfl, fun q hq => (ZFSet.mem_sep.mp hq).2,
        fun q hq h => ZFSet.mem_sep.mpr ⟨hq, h⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn hPM).mp (ZFSet.mem_sep.mp hD'In).1).2
      exact ZFSet.ext fun q => ⟨fun hq => ZFSet.mem_sep.mpr ⟨hSub hq, h1 q hq⟩,
        fun hq => h2 q (ZFSet.mem_sep.mp hq).1 (ZFSet.mem_sep.mp hq).2⟩
    · obtain ⟨_, ξ, hξ, h1, h2⟩ := ZFSet.mem_sep.mp hD
      exact ⟨ξ, hξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hD⟩, ξ, hξ, D, hD, rfl, h1, h2⟩⟩
  have hDense : ∀ D ∈ 𝒟, poset.IsDense D := by
    intro D hD p hp
    obtain ⟨_, ξ, hξ, _, h2⟩ := ZFSet.mem_sep.mp hD
    have hξM : ξ ∈ M := TransitiveModel.trans hω1M hξ
    -- the members of `A` sent into `ξ` form a countable set
    let Z := ZFSet.sep (fun a => ∃ y ∈ ξ, ZFSet.pair a y ∈ f) A
    have hZM : Z ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ y ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
      have hD1 := hRaw.toDefinable1 (M := M) [ξ, f] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hξM
        · exact hfM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hAM
    have hZc : IsCountableIn M Z :=
      isCountableIn_of_hasInjectionIn hZM hξM
        (hasInjectionIn_of_isInjection_restrict hfM hf hZM
          (fun a ha => hAP (ZFSet.mem_sep.mp ha).1) hξM (isOrdinal_aleph1In.isTransitive ξ hξ)
          fun a ha => (ZFSet.mem_sep.mp ha).2)
        (isCountableIn_of_mem_aleph1In hξ)
    obtain ⟨a, haA, haZ, r, hr, hra, hrp⟩ := hAb p hp Z hZM ZFSet.sep_subset hZc
    exact ⟨r, h2 r hr ⟨a, haA, fun y hy hpair => haZ (ZFSet.mem_sep.mpr ⟨haA, y, hy, hpair⟩),
      hra⟩, hrp⟩
  obtain ⟨H, hHM, hHsub, hHone, hHup, hHdir, hHmeet⟩ := hMA poset hCCC ⟨f, hfM, hf⟩ 𝒟 h𝒟M
    (hasInjectionIn_of_hasSurjectionIn h𝒟M hω1M h𝒟Surj) hDense
  have hZM : A ∩ H ∈ M := TransitiveModel.inter_mem hAM hHM
  refine ⟨H, hHM, hHsub, hHone, hHup, hHdir, A ∩ H, hZM, fun a ha => (ZFSet.mem_inter.mp ha).1,
    fun a ha => (ZFSet.mem_inter.mp ha).2, fun hZc => ?_⟩
  -- a countable subset of `A` is sent by `f` into a bounded subset of `ω₁`
  obtain ⟨W, hWM, hWsub, hWc, hW⟩ := exists_isCountableIn_image hfM hf.1 hω1M hZM
    (fun a ha => hAP (ZFSet.mem_inter.mp ha).1) hZc
  obtain ⟨ξ, hξ, hbound⟩ := exists_bound_of_isCountableIn_aleph1 hWM hWsub hWc
  obtain ⟨q, hqH, hqD⟩ := hHmeet (Dξ ξ) (hDξMem ξ hξ)
  obtain ⟨-, a, haA, hfar, hqa⟩ := ZFSet.mem_sep.mp hqD
  have haH : a ∈ H := hHup q hqH a (hAP haA) hqa
  obtain ⟨y, hay, -⟩ := hf.1.2 a (hAP haA)
  exact hfar y (hbound y (hW a (ZFSet.mem_inter.mpr ⟨haA, haH⟩) y hay)) hay

end TopologyByExample.Forcing

end

end _Consolidated_008

-- Source: TopologyByExample.Forcing.Examples.SmallPrecaliber.Souslin
section _Consolidated_009

/-!
# A Souslin tree refutes the small precaliber principle

If a transitive model `M` has a normal binary Souslin tree `T`, then the small precaliber
principle fails in `M` (`not_smallPrecaliberIn_of_existsBinarySouslinTreeIn`).

The poset is the tree under reverse inclusion and the set `A` is the whole tree. Two compatible
nodes are comparable, so the longer one is their weakest common extension. A set of nodes that
is countable in `M` has its lengths bounded below `ω₁`, so by normality every node has an
extension outside it. Finally a filter is a chain, and a chain that is uncountable in `M` has
nodes of unbounded length, so its union would be a cofinal branch of `T`.

The last step, building the branch from the filter, follows the proof of
`martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn` in
`TopologyByExample.Forcing.Examples.MartinAxiom` (written by Gemini, Google's AI model, working
under the direction of David R. MacIver).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A normal binary Souslin tree in `M` refutes the small precaliber principle in `M`. -/
theorem not_smallPrecaliberIn_of_existsBinarySouslinTreeIn (h : ExistsBinarySouslinTreeIn M) :
    ¬ SmallPrecaliberIn M := by
  intro hSPC
  obtain ⟨T, hTM, hT⟩ := h
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hEmptyT, hTInj⟩ := souslinTree_empty_and_inj hTM hT
  let poset := souslinTreePoset M hTM hEmptyT
  have hLeIff : ∀ s t, poset.Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := fun s t => by
    rw [ForcingPoset.Le]; simp only [poset, souslinTreePoset]
    exact ⟨fun h => let ⟨_, s1, hs1, t1, ht1, hEq, hsub⟩ := ZFSet.mem_sep.mp h
        let ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq; h1 ▸ h2 ▸ ⟨hs1, ht1, hsub⟩,
      fun ⟨hs, ht, hsub⟩ => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩,
        s, hs, t, ht, rfl, hsub⟩⟩
  have hCCC : HasCCC M poset := fun A hAM ⟨hASub, hAAnti⟩ =>
    hT.2.2.2.2.2 A hAM hASub fun s hs t ht hne hst =>
      hAAnti s hs t ht hne ⟨t, hASub ht, (hLeIff t s).mpr ⟨hASub ht, hASub hs, hst⟩,
        poset.le_refl t (hASub ht)⟩
  -- two nodes below a common node are comparable
  have hcomp : ∀ s ∈ T, ∀ t ∈ T, ∀ r ∈ T, s ⊆ r → t ⊆ r → s ⊆ t ∨ t ⊆ s := by
    intro s hs t ht r hr hsr htr
    obtain ⟨α, hα, hsF⟩ := hT.1 s hs
    obtain ⟨β, hβ, htF⟩ := hT.1 t ht
    obtain ⟨δ, -, hrF⟩ := hT.1 r hr
    have hrFn := isFunction_of_isFunc hrF
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα)
        (isOrdinal_aleph1In.mem hβ) with hlt | rfl | hgt
    · exact Or.inl (subset_of_subset_of_subset_isFunction hsF htF hrFn hsr htr
        ((isOrdinal_aleph1In.mem hβ).isTransitive _ hlt))
    · exact Or.inl (subset_of_subset_of_subset_isFunction hsF htF hrFn hsr htr fun _ h => h)
    · exact Or.inr (subset_of_subset_of_subset_isFunction htF hsF hrFn htr hsr
        ((isOrdinal_aleph1In.mem hα).isTransitive _ hgt))
  have hMeet : ∀ p ∈ poset.P, ∀ q ∈ poset.P, poset.Compat p q →
      ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q ∧
        ∀ s ∈ poset.P, poset.Le s p → poset.Le s q → poset.Le s r := by
    rintro p hp q hq ⟨r, hr, hrp, hrq⟩
    rcases hcomp p hp q hq r hr ((hLeIff r p).mp hrp).2.2 ((hLeIff r q).mp hrq).2.2 with
      hpq | hqp
    · exact ⟨q, hq, (hLeIff q p).mpr ⟨hq, hp, hpq⟩, poset.le_refl q hq, fun s _ _ hsq => hsq⟩
    · exact ⟨p, hp, poset.le_refl p hp, (hLeIff p q).mpr ⟨hp, hq, hqp⟩, fun s _ hsp _ => hsp⟩
  -- every node has an extension outside a given countable set of nodes
  have hAb : ∀ p ∈ poset.P, ∀ Z ∈ M, Z ⊆ T → IsCountableIn M Z →
      ∃ a ∈ T, a ∉ Z ∧ poset.Compat a p := by
    intro p hp Z hZM hZT hZc
    obtain ⟨W, hWM, hWsub, hWiff, g, hgM, hgF, hgiff⟩ := exists_domFunction hT.1 hZM hZT
    have hWc : IsCountableIn M W :=
      isCountableIn_of_hasSurjectionIn hWM hZM ⟨g, hgM, hgF, fun α hα => by
        obtain ⟨t, ht, hd⟩ := (hWiff α).mp hα
        exact ⟨t, ht, (hgiff t α).mpr ⟨ht, hd⟩⟩⟩ hZc
    obtain ⟨β, hβ, hbound⟩ := exists_bound_of_isCountableIn_aleph1 hWM hWsub hWc
    obtain ⟨α, hα, hpF⟩ := hT.1 p hp
    have hdomp : dom p ⊆ α ∪ β := by
      rw [dom_eq_of_isFunc hpF]
      exact fun z hz => ZFSet.mem_union.mpr (Or.inl hz)
    obtain ⟨s, hsT, hsdom, hps⟩ := hT.2.2.2.2.1 p hp (α ∪ β) (union_mem_aleph1In hα hβ) hdomp
    refine ⟨s, hsT, fun hsZ => ?_, s, hsT, poset.le_refl s hsT, (hLeIff s p).mpr ⟨hsT, hp, hps⟩⟩
    have hmem : α ∪ β ∈ β := hbound _ ((hWiff _).mpr ⟨s, hsZ, hsdom⟩)
    exact ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inr hmem))
  obtain ⟨H, hHM, hHsub, -, -, hHdir, Z, hZM, hZT, hZH, hZnc⟩ :=
    hSPC poset hCCC hTInj hMeet T hTM (fun _ h => h) hAb
  -- the filter has nodes of every countable length
  have hcof : ∀ β ∈ aleph1In M, ∃ s ∈ H, β ∈ dom s := by
    intro β hβ
    by_contra hno
    push Not at hno
    apply hZnc
    obtain ⟨W, hWM, hWsub, hWiff, g, hgM, hgF, hgiff⟩ := exists_domFunction hT.1 hZM hZT
    have hβ' : insert β β ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 β hβ
    have hWβ : W ⊆ insert β β := by
      intro α hα
      obtain ⟨t, ht, hd⟩ := (hWiff α).mp hα
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (hWsub hα))
          (isOrdinal_aleph1In.mem hβ) with hlt | heq | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · rw [heq]; exact ZFSet.mem_insert _ _
      · exact (hno t (hZH ht) (hd ▸ hgt)).elim
    have hWc : IsCountableIn M W :=
      isCountableIn_of_subset hWM (TransitiveModel.trans hω1M hβ') hWβ
        (isCountableIn_of_mem_aleph1In hβ')
    refine isCountableIn_of_hasInjectionIn hZM hWM
      ⟨g, hgM, hgF, fun t₁ ht₁ t₂ ht₂ α _ h₁ h₂ => ?_⟩ hWc
    have hd : dom t₁ = dom t₂ := ((hgiff t₁ α).mp h₁).2.trans ((hgiff t₂ α).mp h₂).2.symm
    obtain ⟨u, huH, hu₁, hu₂⟩ := hHdir t₁ (hZH ht₁) t₂ (hZH ht₂)
    obtain ⟨_, _, hF₁⟩ := hT.1 t₁ (hZT ht₁)
    obtain ⟨_, _, hF₂⟩ := hT.1 t₂ (hZT ht₂)
    rcases hcomp t₁ (hZT ht₁) t₂ (hZT ht₂) u (hHsub huH) ((hLeIff u t₁).mp hu₁).2.2
        ((hLeIff u t₂).mp hu₂).2.2 with h12 | h21
    · exact eq_of_subset_of_dom_eq hF₁ hF₂ h12 hd
    · exact (eq_of_subset_of_dom_eq hF₂ hF₁ h21 hd.symm).symm
  -- the union of the filter is a cofinal branch
  let B := ZFSet.sUnion H
  have hBM : B ∈ M := TransitiveModel.sUnion_mem hHM
  have hBFunc : ZFSet.IsFunc (aleph1In M) (zfNat.{u} 2) B := by
    refine ⟨fun pr hpr => ?_, fun α hα1 => ?_⟩
    · obtain ⟨s, hsH, hprs⟩ := ZFSet.mem_sUnion.mp hpr
      obtain ⟨γ, hγ1, hsF⟩ := hT.1 s (hHsub hsH)
      obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hγ1 hξ, hb⟩
    · obtain ⟨s, hsH, hαs⟩ := hcof α hα1
      obtain ⟨_, _, hsF⟩ := hT.1 s (hHsub hsH)
      have hαb := pair_apply_mem (isFunction_of_isFunc hsF) hαs
      refine ⟨apply s α, ZFSet.mem_sUnion.mpr ⟨s, hsH, hαb⟩, fun b' hb' => ?_⟩
      obtain ⟨s', hs'H, hαb'⟩ := ZFSet.mem_sUnion.mp hb'
      obtain ⟨u, huH, hus, hus'⟩ := hHdir s hsH s' hs'H
      obtain ⟨_, _, huF⟩ := hT.1 u (hHsub huH)
      exact (isFunction_of_isFunc huF).2 α b' _ (((hLeIff u s').mp hus').2.2 hαb')
        (((hLeIff u s).mp hus).2.2 hαb)
  have hRestrT : ∀ α ∈ aleph1In M, restrict B α ∈ T := by
    intro α hα1
    obtain ⟨s, hsH, hαs⟩ := hcof α hα1
    have hSeg := hT.2.2.1 s (hHsub hsH) α hαs
    have hEq : restrict B α =
        ZFSet.sep (fun p => ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) s := by
      ext z; constructor
      · intro hz
        obtain ⟨hzB, γ, hγα, b, rfl⟩ := mem_restrict.mp hz
        obtain ⟨δ, hδ1, hsF'⟩ := hT.1 s (hHsub hsH)
        have hγs' : γ ∈ dom s := (dom_eq_of_isFunc hsF').symm ▸
          (isOrdinal_aleph1In.mem hδ1).isTransitive _ ((dom_eq_of_isFunc hsF') ▸ hαs) hγα
        have hPair := pair_apply_mem (isFunction_of_isFunc hsF') hγs'
        have hbEq : b = apply s γ := (isFunction_of_isFunc hBFunc).2 γ b _ hzB
          (ZFSet.mem_sUnion.mpr ⟨s, hsH, hPair⟩)
        exact ZFSet.mem_sep.mpr ⟨hbEq.symm ▸ hPair, γ, hγα, b,
          (ZFSet.pair_mem_prod.mp (hBFunc.1 hzB)).2, rfl⟩
      · intro hz
        obtain ⟨hzs, γ, hγα, b, _, rfl⟩ := ZFSet.mem_sep.mp hz
        exact mem_restrict.mpr ⟨ZFSet.mem_sUnion.mpr ⟨s, hsH, hzs⟩, γ, hγα, b, rfl⟩
    exact hEq.symm ▸ hSeg
  exact souslinTree_no_cofinal_branch hTM hT hBM hBFunc hRestrT

end TopologyByExample.Forcing

end

end _Consolidated_009

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Sentence
section _Consolidated_010

/-!
# A closure-free square principle on `ω₂` inside a transitive model: predicate and sentence

`SquareOmegaOneIn M` says that, inside the transitive model `M`, there is a sequence
`C : ω₂ → 𝒫(ω₂)` such that for every `β ∈ ω₂`

* `C β ⊆ β`;
* `C β` is cofinal in `β`, in the sense that every `ξ ∈ β` lies below some element of `C β`;
* every proper initial segment `C β ∩ c` with `c ∈ C β` is countable;
* `C μ = C β ∩ μ` for every accumulation point `μ ∈ β` of `C β`.

This is a closure-free variant of Jensen's `□_{ω₁}`: the sets `C β` are not required to be closed,
nor to be defined only at limit ordinals. The file defines the single-ordinal clause
`SqClause M C β`, the principle `SquareOmegaOneIn M`, a closed first-order sentence
`squareOmegaOneSentence`, and proves that the sentence holds in a transitive model exactly when
the principle holds in it. The clause formula `sqClauseF` is also used to prove that the
conditions of the forcing in `Forcing/Examples/SquareOmegaOne/Poset.lean` are definable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Predicate

/-- `μ` is an accumulation point of `x`: every `ν ∈ μ` lies below an element of `x` below `μ`.
The empty set is vacuously an accumulation point of every `x`. -/
def IsAccIn (x μ : ZFSet.{u}) : Prop :=
  ∀ ν ∈ μ, ∃ c ∈ x, ν ∈ c ∧ c ∈ μ

/-- The clause of the closure-free square principle at the ordinal `β`, for the function `C`:
`C β ⊆ β`, `C β` is cofinal in `β`, the proper initial segments of `C β` are countable in `M`,
and `C μ = C β ∩ μ` at every accumulation point `μ ∈ β` of `C β`. -/
def SqClause (M : Set ZFSet.{u}) (C β : ZFSet.{u}) : Prop :=
  apply C β ⊆ β ∧
  (∀ ξ ∈ β, ∃ c ∈ apply C β, ξ ⊆ c) ∧
  (∀ c ∈ apply C β, IsCountableIn M (apply C β ∩ c)) ∧
  (∀ μ ∈ β, IsAccIn (apply C β) μ → apply C μ = apply C β ∩ μ)

/-- The clause at `β` depends only on the values of `C` at `β` and below. -/
theorem sqClause_congr {M : Set ZFSet.{u}} {C D β : ZFSet.{u}}
    (h : ∀ μ ∈ zfSucc β, apply C μ = apply D μ) : SqClause M C β ↔ SqClause M D β := by
  have hβ : apply C β = apply D β := h β (mem_zfSucc_self β)
  have hμ : ∀ μ ∈ β, apply C μ = apply D μ := fun μ hμ => h μ (mem_zfSucc.mpr (Or.inr hμ))
  unfold SqClause
  rw [hβ]
  refine and_congr Iff.rfl (and_congr Iff.rfl (and_congr Iff.rfl ?_))
  refine forall_congr' fun μ => imp_congr_right fun hμβ => imp_congr_right fun _ => ?_
  rw [hμ μ hμβ]

/-- The closure-free square principle on `ω₂^M`, inside `M`. -/
def SquareOmegaOneIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ C ∈ M, ZFSet.IsFunc (aleph2In M) (TransitiveModel.powersetIn M (aleph2In M)) C ∧
    ∀ β ∈ aleph2In M, SqClause M C β

end Predicate

section Formula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The formula `sqClauseF w c b`: with `v_w = ω`, `SqClause M v_c v_b`. -/
def ZFFormula.sqClauseF (w c b : ℕ) : ZFFormula :=
  .ex <|
    .and (isApplyF (c + 1) (b + 1) 0) <|
    .and (subset 0 (b + 1)) <|
    .and (ball (b + 1) (bex 1 (subset 1 0))) <|
    .and (ball 0 (.ex (.and
      (all ((ZFFormula.mem 0 1).iff ((ZFFormula.mem 0 3).and (ZFFormula.mem 0 2))))
      (hasInjectionF 0 (w + 3))))) <|
    ball (b + 1)
      ((ball 0 (bex 2 ((ZFFormula.mem 1 0).and (ZFFormula.mem 0 2)))).imp
        (.ex (.and (isApplyF (c + 3) 1 0)
          (all ((ZFFormula.mem 0 1).iff ((ZFFormula.mem 0 3).and (ZFFormula.mem 0 2)))))))

/-- Inside a transitive class, `y = a ∩ b` can be tested by quantifying over the class. -/
theorem eq_inter_iff_forall {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {y a b : ZFSet.{u}} (hy : y ∈ M) (ha : a ∈ M) :
    (∀ z ∈ M, z ∈ y ↔ z ∈ a ∧ z ∈ b) ↔ y = a ∩ b := by
  constructor
  · intro h
    ext z
    rw [ZFSet.mem_inter]
    by_cases hz : z ∈ M
    · exact h z hz
    · exact ⟨fun hzy => (hz (hM hy hzy)).elim, fun hzab => (hz (hM ha hzab.1)).elim⟩
  · rintro rfl z _
    rw [ZFSet.mem_inter]

theorem realize_sqClauseF {w c b : ℕ} {ρ : ℕ → ZFSet.{u}} (hw : ρ w = ZFSet.omega)
    (hc : ρ c ∈ M) (hb : ρ b ∈ M) :
    Realize M (sqClauseF w c b) ρ ↔ SqClause M (ρ c) (ρ b) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hwM : ρ w ∈ M := hw ▸ hW
  have hxM : apply (ρ c) (ρ b) ∈ M := apply_mem hc hb
  rw [sqClauseF, realize_ex]
  constructor
  · rintro ⟨x, hxM', hApp, hSub, hCof, hCnt, hAcc⟩
    have hx : x = apply (ρ c) (ρ b) := by
      have := (realize_isApplyF (f := c + 1) (x := b + 1) (w := 0) (ρ := envCons x ρ)
        (by simpa using hc) (by simpa using hxM')).mp hApp
      simpa using this
    subst hx
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact (realize_subset hT (i := 0) (j := b + 1) (ρ := envCons (apply (ρ c) (ρ b)) ρ)
        hxM').mp hSub
    · intro ξ hξ
      have h1 := (realize_ball_of_transitive hT (k := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hb)).mp hCof ξ hξ
      rw [realize_bex_of_transitive hT (k := 1) (by simpa using hxM')] at h1
      obtain ⟨c', hc', h2⟩ := h1
      refine ⟨c', by simpa using hc', ?_⟩
      have := (realize_subset hT (i := 1) (j := 0)
        (ρ := envCons c' (envCons ξ (envCons (apply (ρ c) (ρ b)) ρ)))
        (by simpa using hT hb hξ)).mp h2
      simpa using this
    · intro c' hc'
      have h1 := (realize_ball_of_transitive hT (k := 0)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hxM')).mp hCnt c' hc'
      rw [realize_ex] at h1
      obtain ⟨y, hyM, h2, h3⟩ := h1
      have hc'M : c' ∈ M := hT hxM hc'
      have hy : y = apply (ρ c) (ρ b) ∩ c' := by
        rw [realize_all] at h2
        refine (eq_inter_iff_forall hT hyM hxM).mp fun z hz => ?_
        have := h2 z hz
        rw [realize_iff] at this
        simpa using this
      subst hy
      have := (realize_hasInjectionF hT (a := 0) (b := w + 3)
        (ρ := envCons (apply (ρ c) (ρ b) ∩ c')
          (envCons c' (envCons (apply (ρ c) (ρ b)) ρ))) hyM (by simpa using hwM)).mp h3
      unfold IsCountableIn
      simpa [hw] using this
    · intro μ hμ hμacc
      have h1 := (realize_ball_of_transitive hT (k := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hb)).mp hAcc μ hμ
      rw [realize_imp] at h1
      have hμM : μ ∈ M := hT hb hμ
      have hacc : Realize M (ball 0 (bex 2 ((ZFFormula.mem 1 0).and (ZFFormula.mem 0 2))))
          (envCons μ (envCons (apply (ρ c) (ρ b)) ρ)) := by
        rw [realize_ball_of_transitive hT (k := 0) (by simpa using hμM)]
        intro ν hν
        rw [realize_bex_of_transitive hT (k := 2) (by simpa using hxM')]
        obtain ⟨c', hc', hνc', hc'μ⟩ := hμacc ν hν
        exact ⟨c', by simpa using hc', by simpa using ⟨hνc', hc'μ⟩⟩
      obtain ⟨y, hyM, h2, h3⟩ := (realize_ex _ _ _).mp (h1 hacc)
      have hy : y = apply (ρ c) μ := by
        have := (realize_isApplyF (f := c + 3) (x := 1) (w := 0)
          (ρ := envCons y (envCons μ (envCons (apply (ρ c) (ρ b)) ρ)))
          (by simpa using hc) (by simpa using hyM)).mp h2
        simpa using this
      subst hy
      rw [realize_all] at h3
      refine (eq_inter_iff_forall hT hyM hxM).mp fun z hz => ?_
      have := h3 z hz
      rw [realize_iff] at this
      simpa using this
  · rintro ⟨hSub, hCof, hCnt, hAcc⟩
    refine ⟨apply (ρ c) (ρ b), hxM, ?_, ?_, ?_, ?_, ?_⟩
    · have := (realize_isApplyF (f := c + 1) (x := b + 1) (w := 0)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hc) (by simpa using hxM)).mpr
        (by simp)
      exact this
    · exact (realize_subset hT (i := 0) (j := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) hxM).mpr hSub
    · rw [realize_ball_of_transitive hT (k := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hb)]
      intro ξ hξ
      rw [realize_bex_of_transitive hT (k := 1) (by simpa using hxM)]
      obtain ⟨c', hc', h⟩ := hCof ξ hξ
      refine ⟨c', by simpa using hc', ?_⟩
      exact (realize_subset hT (i := 1) (j := 0)
        (ρ := envCons c' (envCons ξ (envCons (apply (ρ c) (ρ b)) ρ)))
        (by simpa using hT hb hξ)).mpr (by simpa using h)
    · rw [realize_ball_of_transitive hT (k := 0)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hxM)]
      intro c' hc'
      have hc'M : c' ∈ M := hT hxM hc'
      have hyM : apply (ρ c) (ρ b) ∩ c' ∈ M := TransitiveModel.inter_mem hxM hc'M
      rw [realize_ex]
      refine ⟨_, hyM, ?_, ?_⟩
      · rw [realize_all]
        intro z hz
        rw [realize_iff]
        simp
      · refine (realize_hasInjectionF hT (a := 0) (b := w + 3)
          (ρ := envCons (apply (ρ c) (ρ b) ∩ c')
            (envCons c' (envCons (apply (ρ c) (ρ b)) ρ))) hyM (by simpa using hwM)).mpr ?_
        have := hCnt c' hc'
        unfold IsCountableIn at this
        simpa [hw] using this
    · rw [realize_ball_of_transitive hT (k := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hb)]
      intro μ hμ
      have hμM : μ ∈ M := hT hb hμ
      rw [realize_imp]
      intro hμacc
      have hacc : IsAccIn (apply (ρ c) (ρ b)) μ := by
        rw [realize_ball_of_transitive hT (k := 0) (by simpa using hμM)] at hμacc
        intro ν hν
        have := hμacc ν hν
        rw [realize_bex_of_transitive hT (k := 2) (by simpa using hxM)] at this
        obtain ⟨c', hc', h⟩ := this
        exact ⟨c', by simpa using hc', by simpa using h⟩
      have hyM : apply (ρ c) μ ∈ M := apply_mem hc hμM
      rw [realize_ex]
      refine ⟨apply (ρ c) μ, hyM, ?_, ?_⟩
      · exact (realize_isApplyF (f := c + 3) (x := 1) (w := 0)
          (ρ := envCons (apply (ρ c) μ) (envCons μ (envCons (apply (ρ c) (ρ b)) ρ)))
          (by simpa using hc) (by simpa using hyM)).mpr (by simp)
      · rw [realize_all]
        intro z hz
        rw [realize_iff]
        have := (eq_inter_iff_forall hT hyM hxM).mpr (hAcc μ hμ hacc) z hz
        simpa using this

/-- Closed sentence for `SquareOmegaOneIn`: there are `ω`, `ω₁`, `ω₂`, `𝒫(ω₂)` and a function
`C : ω₂ → 𝒫(ω₂)` satisfying the clause at every `β ∈ ω₂`. -/
def squareOmegaOneSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isCardSuccF 1 0)
        (.ex (.and (isPowersetF 1 0)
          (.ex (.and (isFunc 2 1 0) (ball 2 (sqClauseF 5 1 0)))))))))))

theorem isSentence_squareOmegaOneSentence : squareOmegaOneSentence.IsSentence := rfl

theorem satisfies_squareOmegaOneSentence_iff :
    Satisfies M squareOmegaOneSentence ↔ SquareOmegaOneIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP2 := TransitiveModel.powersetIn_mem (aleph2In_mem (M := M))
  unfold Satisfies squareOmegaOneSentence SquareOmegaOneIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, w2, hw2M, hW2, P, hPM, hP, C, hCM, hF, hAll⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isCardSuccF_aleph1 rfl hw2M] at hW2
    simp only [envCons_zero] at hW2; subst hW2
    rw [realize_isPowersetF (by simpa using hw2M) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isFunc hT (by simpa using hw2M) (by simpa using hP2) hCM] at hF
    refine ⟨C, hCM, hF, fun β hβ => ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using hw2M)] at hAll
    have h := hAll β hβ
    exact (realize_sqClauseF (w := 5) (c := 1) (b := 0) rfl (by simpa using hCM)
      (by simpa using hT aleph2In_mem hβ)).mp h
  · rintro ⟨C, hCM, hF, hAll⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, aleph1In M, aleph1In_mem,
      (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl, aleph2In M, aleph2In_mem,
      (realize_isCardSuccF_aleph1 rfl aleph2In_mem).mpr rfl,
      TransitiveModel.powersetIn M (aleph2In M), hP2,
      (realize_isPowersetF (by simpa using aleph2In_mem) hP2).mpr rfl, C, hCM,
      (realize_isFunc hT (by simpa using aleph2In_mem) (by simpa using hP2) hCM).mpr hF, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using aleph2In_mem)]
    intro β hβ
    exact (realize_sqClauseF (w := 5) (c := 1) (b := 0) rfl (by simpa using hCM)
      (by simpa using hT aleph2In_mem hβ)).mpr (hAll β hβ)

end Formula

end TopologyByExample.Forcing

end

end _Consolidated_010

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Poset
section _Consolidated_011

/-!
# The forcing poset of initial segments of a closure-free square sequence on `ω₂`

Inside a countable transitive model `M`, the conditions are the functions `p` whose domain is a
successor ordinal `δ + 1 < ω₂^M` and such that every `β ∈ dom p` satisfies the clause of the
closure-free square principle (`SqClause M p β`). A condition `q` extends `p` when `p ⊆ q`. The
poset is `sqPoset M`.

The file proves that the conditions form a set in `M` (definability follows from the formula
`sqClauseF` of `Sentence.lean`), that this is a forcing poset, and the basic lemmas about
conditions: the top `δ` of a condition, agreement of extensions, comparability of conditions with
a common extension, and the one-point extension `p⁺`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Cond

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem omega_subset_aleph2In : ZFSet.omega.{u} ⊆ aleph2In M := fun _ hx =>
  (isOrdinal_aleph2In (M := M)).isTransitive _ aleph1In_mem_aleph2In (omega_subset_aleph1In hx)

theorem zfSucc_mem_aleph2In {δ : ZFSet.{u}} (hδ : δ ∈ aleph2In M) : zfSucc δ ∈ aleph2In M :=
  isLimitOrdinal_aleph2In.2.2 δ hδ

theorem zero_mem_aleph2In : (∅ : ZFSet.{u}) ∈ aleph2In M :=
  omega_subset_aleph2In (zfNat_mem_omega 0)

/-- The conditions of the poset of initial segments: functions on a successor ordinal `δ + 1`
below `ω₂^M` satisfying the clause of the square principle at every point of their domain. -/
def IsSqCond (M : Set ZFSet.{u}) [TransitiveModel M] (p : ZFSet.{u}) : Prop :=
  IsFunction p ∧ (∃ δ ∈ aleph2In M, dom p = zfSucc δ) ∧ ∀ β ∈ dom p, SqClause M p β

/-- The top of a function with ordinal domain: `⋃ dom p`, which is `δ` when `dom p = δ + 1`. -/
def sqTop (p : ZFSet.{u}) : ZFSet.{u} := ZFSet.sUnion (dom p)

theorem sqTop_eq {p δ : ZFSet.{u}} (hδ : ZFSet.IsOrdinal δ) (h : dom p = zfSucc δ) :
    sqTop p = δ := by
  unfold sqTop
  rw [h]
  ext z
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hzy⟩
    rcases mem_zfSucc.mp hy with rfl | hyδ
    · exact hzy
    · exact hδ.isTransitive _ hyδ hzy
  · intro hz
    exact ⟨δ, mem_zfSucc_self δ, hz⟩

theorem definablePred_sqClause (i j : ℕ) :
    DefinablePred M (fun ρ => SqClause M (ρ i) (ρ j)) := by
  have hW := TransitiveModel.omega_mem (M := M)
  refine ⟨sqClauseF 1 (2 * i) (2 * j), fun _ => ZFSet.omega, fun _ => hW, fun ρ hρ => ?_⟩
  have h1 : interleave ρ (fun _ => ZFSet.omega) 1 = ZFSet.omega := by
    simpa using interleave_odd ρ (fun _ => ZFSet.omega) 0
  rw [realize_sqClauseF h1 (interleave_mem hρ (fun _ => hW) _) (interleave_mem hρ (fun _ => hW) _)]
  simp only [interleave_even]

theorem mem_of_mem_dom {p β : ZFSet.{u}} (hp : p ∈ M) (hβ : β ∈ dom p) : β ∈ M :=
  TransitiveModel.trans (dom_mem hp) hβ

theorem definable1_isSqCond : Definable1 M (IsSqCond M) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW2 : aleph2In M ∈ M := aleph2In_mem
  have h1 : DefinablePred M (fun ρ => IsFunction (ρ 0)) :=
    (Delta0Pred.isFunction hT hNe 0).toDefinable
  have h2 : DefinablePred M (fun ρ => ∃ δ ∈ aleph2In M, dom (ρ 0) = zfSucc δ) :=
    (Delta0Pred.bex_const hT hW2 (Delta0Pred.bex_const hT hW2
      ((Delta0Pred.isSucc hT hNe 1 0).and (Delta0Pred.isDom hT hNe 2 0)))).toDefinable.of_iff
      fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨δ, hδ, s, _, hs, hsd⟩
          exact ⟨δ, hδ, hsd.symm.trans hs⟩
        · rintro ⟨δ, hδ, hd⟩
          exact ⟨δ, hδ, zfSucc δ, zfSucc_mem_aleph2In hδ, rfl, hd.symm⟩
  have h3 : DefinablePred M (fun ρ => ∀ β ∈ dom (ρ 0), SqClause M (ρ 0) β) := by
    refine (DefinablePred.all (((Delta0Pred.mem_dom hT hNe 0 1).toDefinable).imp
      (definablePred_sqClause 1 0))).of_iff fun ρ hρ => ?_
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun h β hβ => h β (mem_of_mem_dom (hρ 0) hβ) hβ, fun h β _ hβ => h β hβ⟩
  exact (h1.and (h2.and h3)).of_iff fun _ _ => Iff.rfl

theorem IsSqCond.subset_prod {p : ZFSet.{u}} (hpM : p ∈ M) (h : IsSqCond M p) :
    p ⊆ ZFSet.prod (aleph2In M) (TransitiveModel.powersetIn M (aleph2In M)) := by
  obtain ⟨hF, ⟨δ, hδ, hd⟩, hcl⟩ := h
  intro z hz
  obtain ⟨a, b, rfl⟩ := hF.1 z hz
  have haD : a ∈ dom p := mem_dom.mpr ⟨b, hz⟩
  have haW : a ∈ aleph2In M := by
    have haD' := haD
    rw [hd] at haD'
    rcases mem_zfSucc.mp haD' with rfl | ha
    · exact hδ
    · exact (isOrdinal_aleph2In (M := M)).isTransitive _ hδ ha
  have hb : apply p a = b := apply_eq_of_mem hF hz
  refine ZFSet.pair_mem_prod.mpr ⟨haW, ?_⟩
  rw [TransitiveModel.mem_powersetIn aleph2In_mem]
  refine ⟨hb ▸ apply_mem hpM (TransitiveModel.trans aleph2In_mem haW), ?_⟩
  have h1 := (hcl a haD).1
  rw [hb] at h1
  exact h1.trans ((isOrdinal_aleph2In (M := M)).isTransitive _ haW)

/-- The ambient set of the conditions. -/
def sqAmbient (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  TransitiveModel.powersetIn M
    (ZFSet.prod (aleph2In M) (TransitiveModel.powersetIn M (aleph2In M)))

theorem sqAmbient_mem : sqAmbient M ∈ M :=
  TransitiveModel.powersetIn_mem
    (TransitiveModel.prod_mem aleph2In_mem (TransitiveModel.powersetIn_mem aleph2In_mem))

/-- The set of conditions. -/
def sqCondSet (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (IsSqCond M) (sqAmbient M)

theorem mem_sqCondSet_iff {p : ZFSet.{u}} : p ∈ sqCondSet M ↔ p ∈ M ∧ IsSqCond M p := by
  unfold sqCondSet
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨hamb, h⟩
    exact ⟨((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph2In_mem
      (TransitiveModel.powersetIn_mem aleph2In_mem))).mp hamb).1, h⟩
  · rintro ⟨hpM, h⟩
    exact ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph2In_mem
      (TransitiveModel.powersetIn_mem aleph2In_mem))).mpr ⟨hpM, h.subset_prod hpM⟩, h⟩

theorem sqCondSet_mem : sqCondSet M ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isSqCond sqAmbient_mem

/-- The weakest condition: the function `{(∅, ∅)}` on `1`. -/
def sqOne : ZFSet.{u} := {ZFSet.pair ∅ ∅}

theorem sqOne_mem : (sqOne : ZFSet.{u}) ∈ M :=
  TransitiveModel.singleton_mem
    (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M))

theorem isFunction_sqOne : IsFunction (sqOne : ZFSet.{u}) := by
  refine ⟨fun z hz => ⟨∅, ∅, ZFSet.mem_singleton.mp hz⟩, fun a b₁ b₂ h₁ h₂ => ?_⟩
  have e1 := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h₁)
  have e2 := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h₂)
  rw [e1.2, e2.2]

theorem dom_sqOne : dom (sqOne : ZFSet.{u}) = zfSucc ∅ := by
  ext a
  rw [mem_dom, mem_zfSucc]
  constructor
  · rintro ⟨b, hb⟩
    exact Or.inl (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hb)).1
  · rintro (rfl | h)
    · exact ⟨∅, ZFSet.mem_singleton.mpr rfl⟩
    · exact (ZFSet.notMem_empty _ h).elim

theorem apply_sqOne_empty : apply (sqOne : ZFSet.{u}) ∅ = ∅ :=
  apply_eq_of_mem isFunction_sqOne (ZFSet.mem_singleton.mpr rfl)

omit [TransitiveModel M] in
theorem sqClause_empty {C : ZFSet.{u}} (h : apply C ∅ = ∅) : SqClause M C ∅ := by
  unfold SqClause
  rw [h]
  exact ⟨fun _ hx => hx, fun _ hξ => (ZFSet.notMem_empty _ hξ).elim,
    fun _ hc => (ZFSet.notMem_empty _ hc).elim, fun _ hμ => (ZFSet.notMem_empty _ hμ).elim⟩

theorem isSqCond_sqOne : IsSqCond M (sqOne : ZFSet.{u}) := by
  refine ⟨isFunction_sqOne, ⟨∅, zero_mem_aleph2In, dom_sqOne⟩, fun β hβ => ?_⟩
  rw [dom_sqOne, mem_zfSucc] at hβ
  rcases hβ with rfl | h
  · exact sqClause_empty apply_sqOne_empty
  · exact (ZFSet.notMem_empty _ h).elim

/-- For a condition, `apply p ∅ = ∅`. -/
theorem IsSqCond.apply_empty {p : ZFSet.{u}} (h : IsSqCond M p) : apply p ∅ = ∅ := by
  by_cases h0 : (∅ : ZFSet.{u}) ∈ dom p
  · exact (ZFSet.eq_empty _).mpr fun y hy => ZFSet.notMem_empty y ((h.2.2 ∅ h0).1 hy)
  · exact apply_eq_empty_of_notMem_dom h0

theorem IsSqCond.empty_mem_dom {p : ZFSet.{u}} (h : IsSqCond M p) : (∅ : ZFSet.{u}) ∈ dom p := by
  obtain ⟨_, ⟨δ, hδ, hd⟩, _⟩ := h
  rw [hd, mem_zfSucc]
  rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty
    ((isOrdinal_aleph2In (M := M)).mem hδ) with h1 | h1 | h1
  · exact Or.inr h1
  · exact Or.inl h1
  · exact (ZFSet.notMem_empty _ h1).elim

theorem IsSqCond.pair_empty_mem {p : ZFSet.{u}} (h : IsSqCond M p) :
    ZFSet.pair ∅ ∅ ∈ p := by
  have := pair_apply_mem h.1 h.empty_mem_dom
  rwa [h.apply_empty] at this

/-- The forcing poset of initial segments of a closure-free square sequence on `ω₂^M`: the
conditions are the `IsSqCond` functions, ordered by reverse inclusion. -/
def sqPoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := sqCondSet M
  le := ZFSet.sep (fun pr => ∃ q ∈ sqCondSet M, ∃ p ∈ sqCondSet M,
      pr = ZFSet.pair q p ∧ p ⊆ q) (ZFSet.prod (sqCondSet M) (sqCondSet M))
  one := sqOne
  P_mem := sqCondSet_mem
  le_mem := by
    have hT := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hD : Definable1 M (fun pr => ∃ q ∈ sqCondSet M, ∃ p ∈ sqCondSet M,
        pr = ZFSet.pair q p ∧ p ⊆ q) :=
      (DefinablePred.bex_const hT sqCondSet_mem (DefinablePred.bex_const hT sqCondSet_mem
        (((Delta0Pred.isPair hT hNe 1 0 2).and (Delta0Pred.subset hT hNe 0 1)).toDefinable))
        ).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD
      (TransitiveModel.prod_mem sqCondSet_mem sqCondSet_mem)
  one_mem := sqOne_mem
  one_mem_P := mem_sqCondSet_iff.mpr ⟨sqOne_mem, isSqCond_sqOne⟩
  le_subset := fun pr hpr => by
    obtain ⟨_, q, hq, p, hp, rfl, _⟩ := ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩
  le_refl := fun p hp => ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := by
    intro p q r hpq hqr
    obtain ⟨h1, p', hp', q', hq', e1, s1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨h2, q'', hq'', r', hr', e2, s2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp h1).1, (ZFSet.pair_mem_prod.mp h2).2⟩,
      _, hp', _, hr', rfl, fun _ h => s1 (s2 h)⟩
  le_one := by
    intro p hp
    have hpC := mem_sqCondSet_iff.mp hp
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hp, mem_sqCondSet_iff.mpr ⟨sqOne_mem, isSqCond_sqOne⟩⟩, p, hp, sqOne,
      mem_sqCondSet_iff.mpr ⟨sqOne_mem, isSqCond_sqOne⟩, rfl, fun z hz => ?_⟩
    rw [ZFSet.mem_singleton.mp hz]
    exact hpC.2.pair_empty_mem

theorem le_sqPoset_iff {p q : ZFSet.{u}} :
    (sqPoset M).Le q p ↔ q ∈ sqCondSet M ∧ p ∈ sqCondSet M ∧ p ⊆ q := by
  unfold ForcingPoset.Le
  dsimp only [sqPoset]
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, q', hq, p', hp, e, s⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨hq, hp, s⟩
  · rintro ⟨hq, hp, s⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩, q, hq, p, hp, rfl, s⟩

end Cond

end TopologyByExample.Forcing

end

end _Consolidated_011

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Closure
section _Consolidated_012

/-!
# Basic lemmas on the conditions, and the canonical bound of a descending chain

For the poset `sqPoset M` of initial segments of a closure-free square sequence on `ω₂^M`, this
file proves the basic lemmas about conditions (agreement of extensions, comparability, the
one-point extension) and the *canonical bound* lemma: a descending sequence of conditions indexed
by a nonzero limit ordinal `ζ ∈ ω₂^M` has a lower bound, provided that the tops have no largest
element, that at every nonzero limit `η ∈ ζ` the condition at `η` records the set of earlier tops
as its value at their supremum, and that the sets of earlier tops are countable in `M`. The bound
puts the set of all tops as the value at the supremum of the tops.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Basic

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem ord_subset_or_subset {a b : ZFSet.{u}} (ha : ZFSet.IsOrdinal a) (hb : ZFSet.IsOrdinal b) :
    a ⊆ b ∨ b ⊆ a := by
  rcases ZFSet.IsOrdinal.mem_trichotomous ha hb with h | rfl | h
  · exact Or.inl (hb.subset_of_mem h)
  · exact Or.inl fun _ h => h
  · exact Or.inr (ha.subset_of_mem h)

theorem IsSqCond.exists_top {p : ZFSet.{u}} (h : IsSqCond M p) :
    ∃ δ ∈ aleph2In M, ZFSet.IsOrdinal δ ∧ dom p = zfSucc δ ∧ sqTop p = δ := by
  obtain ⟨_, ⟨δ, hδ, hd⟩, _⟩ := h
  have ho : ZFSet.IsOrdinal δ := (isOrdinal_aleph2In (M := M)).mem hδ
  exact ⟨δ, hδ, ho, hd, sqTop_eq ho hd⟩

theorem IsSqCond.isOrdinal_top {p : ZFSet.{u}} (h : IsSqCond M p) : ZFSet.IsOrdinal (sqTop p) := by
  obtain ⟨δ, _, ho, _, he⟩ := h.exists_top
  rw [he]; exact ho

theorem IsSqCond.top_mem {p : ZFSet.{u}} (h : IsSqCond M p) : sqTop p ∈ aleph2In M := by
  obtain ⟨δ, hδ, _, _, he⟩ := h.exists_top
  rw [he]; exact hδ

theorem IsSqCond.dom_eq {p : ZFSet.{u}} (h : IsSqCond M p) : dom p = zfSucc (sqTop p) := by
  obtain ⟨δ, _, _, hd, he⟩ := h.exists_top
  rw [he]; exact hd

theorem IsSqCond.mem_dom_iff {p a : ZFSet.{u}} (h : IsSqCond M p) :
    a ∈ dom p ↔ a = sqTop p ∨ a ∈ sqTop p := by
  rw [h.dom_eq, mem_zfSucc]

theorem IsSqCond.zfSucc_subset_dom {p β : ZFSet.{u}} (h : IsSqCond M p) (hβ : β ∈ dom p) :
    zfSucc β ⊆ dom p := by
  intro z hz
  rw [h.dom_eq] at hβ ⊢
  rw [mem_zfSucc] at hz hβ ⊢
  have ho := (isOrdinal_zfSucc h.isOrdinal_top)
  rcases hz with rfl | hz
  · exact hβ
  · rcases hβ with rfl | hβ
    · exact Or.inr hz
    · exact Or.inr (h.isOrdinal_top.isTransitive _ hβ hz)

theorem IsSqCond.ordinal_of_mem_dom {p β : ZFSet.{u}} (h : IsSqCond M p) (hβ : β ∈ dom p) :
    ZFSet.IsOrdinal β := by
  have ho := isOrdinal_zfSucc h.isOrdinal_top
  rw [h.dom_eq] at hβ
  exact ho.mem hβ

/-- Values of an extension agree on the domain of the smaller function. -/
theorem apply_eq_of_subset {p q a : ZFSet.{u}} (hp : IsFunction p) (hq : IsFunction q)
    (hpq : p ⊆ q) (ha : a ∈ dom p) : apply q a = apply p a :=
  apply_eq_of_mem hq (hpq (pair_apply_mem hp ha))

theorem dom_subset_of_subset {p q : ZFSet.{u}} (hpq : p ⊆ q) : dom p ⊆ dom q := fun a ha => by
  obtain ⟨b, hb⟩ := mem_dom.mp ha
  exact mem_dom.mpr ⟨b, hpq hb⟩

theorem IsSqCond.top_subset_of_subset {p q : ZFSet.{u}} (hp : IsSqCond M p) (hq : IsSqCond M q)
    (hpq : p ⊆ q) : sqTop p ⊆ sqTop q := by
  have h1 : sqTop p ∈ dom q := dom_subset_of_subset hpq (hp.mem_dom_iff.mpr (Or.inl rfl))
  rcases hq.mem_dom_iff.mp h1 with h | h
  · rw [h]
  · exact hq.isOrdinal_top.subset_of_mem h

/-- The clause at `β` only depends on the values on `zfSucc β`. -/
theorem IsSqCond.sqClause_of_subset {p q β : ZFSet.{u}} (hp : IsSqCond M p) (hq : IsFunction q)
    (hpq : p ⊆ q) (hβ : β ∈ dom p) : SqClause M q β := by
  refine (sqClause_congr (fun μ hμ => ?_)).mpr (hp.2.2 β hβ)
  exact apply_eq_of_subset hp.1 hq hpq (hp.zfSucc_subset_dom hβ hμ)

/-- Two conditions with a common extension are comparable. -/
theorem IsSqCond.subset_or_subset {p q r : ZFSet.{u}} (hp : IsSqCond M p) (hq : IsSqCond M q)
    (hpr : p ⊆ r) (hqr : q ⊆ r) (hr : IsFunction r) : p ⊆ q ∨ q ⊆ p := by
  have hsub : ∀ {p q : ZFSet.{u}}, IsSqCond M p → IsSqCond M q → p ⊆ r → q ⊆ r →
      dom p ⊆ dom q → p ⊆ q := by
    intro p q hp hq hpr hqr hd z hz
    obtain ⟨a, b, rfl⟩ := hp.1.1 z hz
    have ha : a ∈ dom p := mem_dom.mpr ⟨b, hz⟩
    have h1 : apply r a = b := apply_eq_of_mem hr (hpr hz)
    have h3 := pair_apply_mem hq.1 (hd ha)
    have : apply q a = b := by
      have := apply_eq_of_subset hq.1 hr hqr (hd ha)
      rw [← this, h1]
    rwa [this] at h3
  rcases ord_subset_or_subset (isOrdinal_zfSucc hp.isOrdinal_top)
    (isOrdinal_zfSucc hq.isOrdinal_top) with h | h
  · exact Or.inl (hsub hp hq hpr hqr (by rw [hp.dom_eq, hq.dom_eq]; exact h))
  · exact Or.inr (hsub hq hp hqr hpr (by rw [hp.dom_eq, hq.dom_eq]; exact h))

theorem zfSucc_notMem_self (x : ZFSet.{u}) : zfSucc x ∉ x := fun h =>
  ZFSet.mem_asymm (mem_zfSucc_self x) h

theorem zfSucc_ne_self (x : ZFSet.{u}) : zfSucc x ≠ x := fun h =>
  ZFSet.mem_irrefl x (by have := mem_zfSucc_self x; rwa [h] at this)

/-- Adding one point `(a, b)` with a new key to a function. -/
theorem isFunction_insert_pair {p a b : ZFSet.{u}} (hp : IsFunction p) (ha : a ∉ dom p) :
    IsFunction (insert (ZFSet.pair a b) p) := by
  refine ⟨fun z hz => ?_, fun x b₁ b₂ h₁ h₂ => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ⟨a, b, rfl⟩
    · exact hp.1 z hz
  · rcases ZFSet.mem_insert_iff.mp h₁ with e1 | h₁ <;>
      rcases ZFSet.mem_insert_iff.mp h₂ with e2 | h₂
    · rw [(ZFSet.pair_inj.mp e1).2, (ZFSet.pair_inj.mp e2).2]
    · exact (ha ((ZFSet.pair_inj.mp e1).1 ▸ mem_dom.mpr ⟨b₂, h₂⟩)).elim
    · exact (ha ((ZFSet.pair_inj.mp e2).1 ▸ mem_dom.mpr ⟨b₁, h₁⟩)).elim
    · exact hp.2 x b₁ b₂ h₁ h₂

theorem dom_insert_pair {p a b : ZFSet.{u}} :
    dom (insert (ZFSet.pair a b) p) = insert a (dom p) := by
  ext x
  rw [mem_dom, ZFSet.mem_insert_iff, mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    rcases ZFSet.mem_insert_iff.mp hy with e | h
    · exact Or.inl (ZFSet.pair_inj.mp e).1
    · exact Or.inr ⟨y, h⟩
  · rintro (rfl | ⟨y, hy⟩)
    · exact ⟨b, ZFSet.mem_insert _ _⟩
    · exact ⟨y, ZFSet.mem_insert_of_mem _ hy⟩

theorem apply_insert_pair_self {p a b : ZFSet.{u}} (hp : IsFunction p) (ha : a ∉ dom p) :
    apply (insert (ZFSet.pair a b) p) a = b :=
  apply_eq_of_mem (isFunction_insert_pair hp ha) (ZFSet.mem_insert _ _)

/-- The one-point extension of a condition: the new value at `top p + 1` is `{top p}`. -/
def sqExt (p : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (zfSucc (sqTop p)) {sqTop p}) p

theorem isSqCond_sqExt {p : ZFSet.{u}} (h : IsSqCond M p) (hpM : p ∈ M) :
    IsSqCond M (sqExt p) ∧ sqExt p ∈ M ∧ p ⊆ sqExt p ∧ sqTop (sqExt p) = zfSucc (sqTop p) := by
  obtain ⟨δ, hδ, hδo, hd, hδe⟩ := h.exists_top
  have hnot : zfSucc δ ∉ dom p := by
    rw [hd, mem_zfSucc]
    rintro (e | e)
    · exact zfSucc_ne_self δ e
    · exact zfSucc_notMem_self δ e
  have hδM : δ ∈ M := TransitiveModel.trans aleph2In_mem hδ
  have hsM : zfSucc δ ∈ M := TransitiveModel.insert_mem hδM hδM
  have hsδ : zfSucc δ ∈ aleph2In M := zfSucc_mem_aleph2In hδ
  have hM : sqExt p ∈ M := by
    unfold sqExt
    rw [hδe]
    exact TransitiveModel.insert_mem
      (TransitiveModel.pair_mem hsM (TransitiveModel.singleton_mem hδM)) hpM
  have hF : IsFunction (sqExt p) := by
    unfold sqExt; rw [hδe]; exact isFunction_insert_pair h.1 hnot
  have hdom : dom (sqExt p) = zfSucc (zfSucc δ) := by
    unfold sqExt; rw [hδe, dom_insert_pair, hd]; rfl
  have hsub : p ⊆ sqExt p := by
    intro z hz; unfold sqExt; exact ZFSet.mem_insert_of_mem _ hz
  have hap : apply (sqExt p) (zfSucc δ) = {δ} := by
    unfold sqExt; rw [hδe]; exact apply_insert_pair_self h.1 hnot
  have hcond : IsSqCond M (sqExt p) := by
    refine ⟨hF, ⟨zfSucc δ, hsδ, hdom⟩, fun β hβ => ?_⟩
    rw [hdom, mem_zfSucc] at hβ
    rcases hβ with rfl | hβ
    · rw [SqClause, hap]
      refine ⟨fun x hx => ?_, fun ξ hξ => ⟨δ, ZFSet.mem_singleton.mpr rfl, ?_⟩, fun c hc => ?_,
        fun μ hμ hacc => ?_⟩
      · rw [ZFSet.mem_singleton.mp hx]; exact mem_zfSucc_self δ
      · rcases mem_zfSucc.mp hξ with rfl | hξ
        · exact fun _ h => h
        · exact hδo.subset_of_mem hξ
      · rw [ZFSet.mem_singleton.mp hc]
        have : ({δ} : ZFSet.{u}) ∩ δ = ∅ := by
          ext z
          simp only [ZFSet.mem_inter, ZFSet.mem_singleton, ZFSet.notMem_empty, iff_false,
            not_and]
          rintro rfl
          exact ZFSet.mem_irrefl _
        rw [this]; exact isCountableIn_empty
      · have hμ0 : μ = ∅ := by
          rw [ZFSet.eq_empty]
          intro ν hν
          obtain ⟨c, hc, hνc, hcμ⟩ := hacc ν hν
          rw [ZFSet.mem_singleton.mp hc] at hcμ
          rcases mem_zfSucc.mp hμ with e | hμδ
          · rw [e] at hcμ; exact (ZFSet.mem_irrefl _ hcμ).elim
          · exact (ZFSet.mem_asymm hμδ hcμ).elim
        have h0 := apply_eq_of_subset h.1 hF hsub h.empty_mem_dom
        rw [hμ0, h0, h.apply_empty]
        ext z
        simp
    · exact h.sqClause_of_subset hF hsub (by rw [hd]; exact hβ)
  exact ⟨hcond, hM, hsub, by rw [hδe]; exact sqTop_eq (isOrdinal_zfSucc hδo) hdom⟩

end Basic

end TopologyByExample.Forcing

end

end _Consolidated_012

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Bound
section _Consolidated_013

/-!
# The canonical bound of a descending chain of conditions

A descending sequence `c : ζ → P` of conditions of `sqPoset M` indexed by a nonzero limit ordinal
`ζ ∈ ω₂^M`, with tops `t η`, has a lower bound provided that

* (H1) the tops have no largest element,
* (H2) at every nonzero limit `η ∈ ζ` the condition `c η` has value `{t η' | η' ∈ η}` at the
  supremum of those tops, and
* (H3) every set `{t η' | η' ∈ η}` is countable in `M`.

The bound is the union of the chain together with the new value `{t η | η ∈ ζ}` at the supremum of
all the tops.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Bound

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of the values of `t` below `η`. -/
def tImg (t η : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y => ∃ x ∈ η, ZFSet.pair x y ∈ t) (ran t)

theorem mem_tImg {t η y : ZFSet.{u}} : y ∈ tImg t η ↔ ∃ x ∈ η, ZFSet.pair x y ∈ t := by
  unfold tImg
  rw [ZFSet.mem_sep]
  exact ⟨fun h => h.2, fun ⟨x, hx, h⟩ => ⟨mem_ran.mpr ⟨x, h⟩, x, hx, h⟩⟩

theorem tImg_mem {t η : ZFSet.{u}} (htM : t ∈ M) (hηM : η ∈ M) : tImg t η ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ZFSet.pair x (ρ 0) ∈ ρ 2) :=
    PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
  have hD1 := hRaw.toDefinable1 (M := M) [η, t] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    · exact hηM
    · exact htM)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) (ran_mem htM)

/-- A nonzero ordinal that is not a limit is a successor. -/
theorem exists_succ_of_not_limit {η : ZFSet.{u}} (ho : ZFSet.IsOrdinal η) (h0 : η ≠ ∅)
    (hl : ¬ IsLimitOrdinal η) : ∃ η₀, η = zfSucc η₀ := by
  have : ∃ β ∈ η, zfSucc β ∉ η := by
    by_contra hcon
    push Not at hcon
    exact hl ⟨ho, h0, hcon⟩
  obtain ⟨β, hβ, hsβ⟩ := this
  refine ⟨β, ?_⟩
  have hβo : ZFSet.IsOrdinal β := ho.mem hβ
  have hsub : zfSucc β ⊆ η := fun z hz =>
    (mem_zfSucc.mp hz).elim (fun e => e ▸ hβ) fun hz => ho.isTransitive _ hβ hz
  rcases ZFSet.IsOrdinal.mem_trichotomous ho (isOrdinal_zfSucc hβo) with h1 | h1 | h1
  · rcases mem_zfSucc.mp h1 with e | e
    · rw [e] at hβ; exact (ZFSet.mem_irrefl _ hβ).elim
    · exact (ZFSet.mem_asymm e hβ).elim
  · exact h1
  · exact (hsβ h1).elim

theorem ordinal_cases {η : ZFSet.{u}} (ho : ZFSet.IsOrdinal η) :
    η = ∅ ∨ (∃ η₀, η = zfSucc η₀) ∨ IsLimitOrdinal η := by
  by_cases h0 : η = ∅
  · exact Or.inl h0
  by_cases hl : IsLimitOrdinal η
  · exact Or.inr (Or.inr hl)
  exact Or.inr (Or.inl (exists_succ_of_not_limit ho h0 hl))

/-- The data of a descending chain of conditions with the hypotheses (H1)-(H3) of the canonical
bound. -/
structure BoundData (M : Set ZFSet.{u}) [TransitiveModel M] (ζ c t : ZFSet.{u}) : Prop where
  zeta_mem : ζ ∈ aleph2In M
  zeta_limit : IsLimitOrdinal ζ
  c_mem : c ∈ M
  t_mem : t ∈ M
  c_func : ZFSet.IsFunc ζ (sqCondSet M) c
  t_func : ZFSet.IsFunc ζ (aleph2In M) t
  t_eq : ∀ η ∈ ζ, apply t η = sqTop (apply c η)
  desc : ∀ η ∈ ζ, ∀ η' ∈ ζ, η ⊆ η' → apply c η ⊆ apply c η'
  h1 : ∀ η ∈ ζ, ∃ η' ∈ ζ, apply t η ∈ apply t η'
  h2 : ∀ η ∈ ζ, IsLimitOrdinal η →
    ZFSet.sUnion (tImg t η) ∈ dom (apply c η) ∧
      apply (apply c η) (ZFSet.sUnion (tImg t η)) = tImg t η
  h3 : ∀ η ∈ ζ, IsCountableIn M (tImg t η)

namespace BoundData

variable {ζ c t : ZFSet.{u}} (D : BoundData M ζ c t)

include D

theorem ordinal_of_mem {η : ZFSet.{u}} (hη : η ∈ ζ) : ZFSet.IsOrdinal η :=
  D.zeta_limit.1.mem hη

theorem cond {η : ZFSet.{u}} (hη : η ∈ ζ) : IsSqCond M (apply c η) :=
  (mem_sqCondSet_iff.mp (apply_mem_codomain D.c_func hη)).2

theorem t_mem_aleph2 {η : ZFSet.{u}} (hη : η ∈ ζ) : apply t η ∈ aleph2In M :=
  apply_mem_codomain D.t_func hη

theorem t_ordinal {η : ZFSet.{u}} (hη : η ∈ ζ) : ZFSet.IsOrdinal (apply t η) :=
  (isOrdinal_aleph2In (M := M)).mem (D.t_mem_aleph2 hη)

theorem dom_c {η : ZFSet.{u}} (hη : η ∈ ζ) : dom (apply c η) = zfSucc (apply t η) := by
  rw [(D.cond hη).dom_eq, D.t_eq η hη]

theorem t_mono {η η' : ZFSet.{u}} (hη : η ∈ ζ) (hη' : η' ∈ ζ) (h : η ⊆ η') :
    apply t η ⊆ apply t η' := by
  rw [D.t_eq η hη, D.t_eq η' hη']
  exact (D.cond hη).top_subset_of_subset (D.cond hη') (D.desc η hη η' hη' h)

/-- `y ∈ ran t` iff `y` is a value of `t`. -/
theorem mem_ran_t {y : ZFSet.{u}} : y ∈ ran t ↔ ∃ η ∈ ζ, y = apply t η := by
  constructor
  · intro hy
    obtain ⟨η, hη⟩ := mem_ran.mp hy
    have hηζ : η ∈ ζ := by
      have := (ZFSet.pair_mem_prod.mp (D.t_func.1 hη)).1
      exact this
    exact ⟨η, hηζ, (apply_eq_of_mem (isFunction_of_isFunc D.t_func) hη).symm⟩
  · rintro ⟨η, hη, rfl⟩
    exact mem_ran.mpr ⟨η, pair_apply_mem (isFunction_of_isFunc D.t_func)
      (by rw [dom_eq_of_isFunc D.t_func]; exact hη)⟩

theorem mem_tImg_iff {η y : ZFSet.{u}} (hη : η ∈ ζ) :
    y ∈ tImg t η ↔ ∃ η' ∈ η, y = apply t η' := by
  rw [mem_tImg]
  constructor
  · rintro ⟨x, hx, h⟩
    exact ⟨x, hx, (apply_eq_of_mem (isFunction_of_isFunc D.t_func) h).symm⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x, hx, pair_apply_mem (isFunction_of_isFunc D.t_func)
      (by rw [dom_eq_of_isFunc D.t_func]; exact D.zeta_limit.1.isTransitive _ hη hx)⟩

theorem mem_ran_c {y : ZFSet.{u}} : y ∈ ran c ↔ ∃ η ∈ ζ, y = apply c η := by
  constructor
  · intro hy
    obtain ⟨η, hη⟩ := mem_ran.mp hy
    exact ⟨η, (ZFSet.pair_mem_prod.mp (D.c_func.1 hη)).1,
      (apply_eq_of_mem (isFunction_of_isFunc D.c_func) hη).symm⟩
  · rintro ⟨η, hη, rfl⟩
    exact mem_ran.mpr ⟨η, pair_apply_mem (isFunction_of_isFunc D.c_func)
      (by rw [dom_eq_of_isFunc D.c_func]; exact hη)⟩

theorem mem_sup {x : ZFSet.{u}} : x ∈ ZFSet.sUnion (ran t) ↔ ∃ η ∈ ζ, x ∈ apply t η := by
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hx⟩
    obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hy
    exact ⟨η, hη, hx⟩
  · rintro ⟨η, hη, hx⟩
    exact ⟨_, D.mem_ran_t.mpr ⟨η, hη, rfl⟩, hx⟩

theorem mem_union {z : ZFSet.{u}} : z ∈ ZFSet.sUnion (ran c) ↔ ∃ η ∈ ζ, z ∈ apply c η := by
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hx⟩
    obtain ⟨η, hη, rfl⟩ := D.mem_ran_c.mp hy
    exact ⟨η, hη, hx⟩
  · rintro ⟨η, hη, hx⟩
    exact ⟨_, D.mem_ran_c.mpr ⟨η, hη, rfl⟩, hx⟩

theorem sup_ordinal : ZFSet.IsOrdinal (ZFSet.sUnion (ran t)) :=
  isOrdinal_sUnion fun y hy => by
    obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hy
    exact D.t_ordinal hη

theorem sup_mem_aleph2 : ZFSet.sUnion (ran t) ∈ aleph2In M := by
  have hreg := (isRegularCardinalIn_cardSuccIn (M := M) aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In).1
  obtain ⟨β, hβ, hall⟩ := hreg.2.2 ζ D.zeta_mem t D.t_mem D.t_func
  have hβo : ZFSet.IsOrdinal β := (isOrdinal_aleph2In (M := M)).mem hβ
  have hsub : ZFSet.sUnion (ran t) ⊆ β := by
    intro x hx
    obtain ⟨η, hη, hxη⟩ := D.mem_sup.mp hx
    exact hβo.isTransitive _ (hall η hη) hxη
  have : ZFSet.sUnion (ran t) ∈ zfSucc β := by
    rw [mem_zfSucc]
    rcases ZFSet.IsOrdinal.mem_trichotomous D.sup_ordinal hβo with h | h | h
    · exact Or.inr h
    · exact Or.inl h
    · exact (ZFSet.mem_irrefl _ (hsub h)).elim
  exact (isOrdinal_aleph2In (M := M)).isTransitive _ (zfSucc_mem_aleph2In hβ) this

theorem subset_or_supset {η η' : ZFSet.{u}} (hη : η ∈ ζ) (hη' : η' ∈ ζ) :
    apply c η ⊆ apply c η' ∨ apply c η' ⊆ apply c η := by
  rcases ord_subset_or_subset (D.ordinal_of_mem hη) (D.ordinal_of_mem hη') with h | h
  · exact Or.inl (D.desc η hη η' hη' h)
  · exact Or.inr (D.desc η' hη' η hη h)

theorem top_subset_sup {η : ZFSet.{u}} (hη : η ∈ ζ) : apply t η ⊆ ZFSet.sUnion (ran t) :=
  fun _ hx => D.mem_sup.mpr ⟨η, hη, hx⟩

theorem t_mem_sup {η : ZFSet.{u}} (hη : η ∈ ζ) : apply t η ∈ ZFSet.sUnion (ran t) := by
  obtain ⟨η', hη', h⟩ := D.h1 η hη
  exact D.mem_sup.mpr ⟨η', hη', h⟩

theorem union_isFunction : IsFunction (ZFSet.sUnion (ran c)) := by
  refine ⟨fun z hz => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
  · obtain ⟨η, hη, hz⟩ := D.mem_union.mp hz
    exact (D.cond hη).1.1 z hz
  · obtain ⟨η₁, hη₁, h₁⟩ := D.mem_union.mp h₁
    obtain ⟨η₂, hη₂, h₂⟩ := D.mem_union.mp h₂
    rcases D.subset_or_supset hη₁ hη₂ with h | h
    · exact (D.cond hη₂).1.2 a b₁ b₂ (h h₁) h₂
    · exact (D.cond hη₁).1.2 a b₁ b₂ h₁ (h h₂)

theorem mem_dom_union {a : ZFSet.{u}} :
    a ∈ dom (ZFSet.sUnion (ran c)) ↔ a ∈ ZFSet.sUnion (ran t) := by
  rw [mem_dom]
  constructor
  · rintro ⟨b, hb⟩
    obtain ⟨η, hη, hb⟩ := D.mem_union.mp hb
    have ha : a ∈ dom (apply c η) := mem_dom.mpr ⟨b, hb⟩
    rcases (D.cond hη).mem_dom_iff.mp ha with e | e
    · rw [e, ← D.t_eq η hη]; exact D.t_mem_sup hη
    · rw [← D.t_eq η hη] at e
      exact D.mem_sup.mpr ⟨η, hη, e⟩
  · intro ha
    obtain ⟨η, hη, ha⟩ := D.mem_sup.mp ha
    have hdom : a ∈ dom (apply c η) := by
      rw [D.dom_c hη]; exact mem_zfSucc.mpr (Or.inr ha)
    exact ⟨apply (apply c η) a, D.mem_union.mpr ⟨η, hη, pair_apply_mem (D.cond hη).1 hdom⟩⟩

/-- The candidate lower bound. -/
def boundCond (c t : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (ZFSet.sUnion (ran t)) (ran t)) (ZFSet.sUnion (ran c))

theorem dom_union_eq : dom (ZFSet.sUnion (ran c)) = ZFSet.sUnion (ran t) :=
  ZFSet.ext fun _ => D.mem_dom_union

theorem sup_notMem_dom : ZFSet.sUnion (ran t) ∉ dom (ZFSet.sUnion (ran c)) := by
  rw [D.dom_union_eq]; exact ZFSet.mem_irrefl _

theorem bound_isFunction : IsFunction (boundCond c t) :=
  isFunction_insert_pair D.union_isFunction D.sup_notMem_dom

theorem dom_bound : dom (boundCond c t) = zfSucc (ZFSet.sUnion (ran t)) := by
  unfold boundCond
  rw [dom_insert_pair, D.dom_union_eq]; rfl

theorem apply_bound_sup : apply (boundCond c t) (ZFSet.sUnion (ran t)) = ran t :=
  apply_insert_pair_self D.union_isFunction D.sup_notMem_dom

theorem cond_subset_bound {η : ZFSet.{u}} (hη : η ∈ ζ) : apply c η ⊆ boundCond c t := fun _ hz =>
  ZFSet.mem_insert_of_mem _ (D.mem_union.mpr ⟨η, hη, hz⟩)

theorem bound_mem : boundCond c t ∈ M := by
  unfold boundCond
  exact TransitiveModel.insert_mem
    (TransitiveModel.pair_mem (TransitiveModel.sUnion_mem (ran_mem D.t_mem)) (ran_mem D.t_mem))
    (TransitiveModel.sUnion_mem (ran_mem D.c_mem))

theorem bound_top : sqTop (boundCond c t) = ZFSet.sUnion (ran t) :=
  sqTop_eq D.sup_ordinal D.dom_bound

/-- The clauses of the bound at the points below the supremum of the tops. -/
theorem bound_clause_lt {β : ZFSet.{u}} (hβ : β ∈ ZFSet.sUnion (ran t)) :
    SqClause M (boundCond c t) β := by
  obtain ⟨η, hη, hβη⟩ := D.mem_sup.mp hβ
  have hdom : β ∈ dom (apply c η) := by
    rw [D.dom_c hη]; exact mem_zfSucc.mpr (Or.inr hβη)
  exact (D.cond hη).sqClause_of_subset D.bound_isFunction (D.cond_subset_bound hη) hdom

theorem zeta_mem_M : ζ ∈ M := TransitiveModel.trans aleph2In_mem D.zeta_mem

theorem t_mem_M {η : ZFSet.{u}} (hη : η ∈ ζ) : apply t η ∈ M :=
  apply_mem D.t_mem (TransitiveModel.trans D.zeta_mem_M hη)

theorem clause_a : ran t ⊆ ZFSet.sUnion (ran t) := fun y hy => by
  obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hy
  exact D.t_mem_sup hη

theorem clause_b : ∀ ξ ∈ ZFSet.sUnion (ran t), ∃ c' ∈ ran t, ξ ⊆ c' := fun ξ hξ => by
  obtain ⟨η, hη, hξη⟩ := D.mem_sup.mp hξ
  exact ⟨apply t η, D.mem_ran_t.mpr ⟨η, hη, rfl⟩, (D.t_ordinal hη).subset_of_mem hξη⟩

/-- Earlier tops: a top below `t η` is the top of an earlier index. -/
theorem index_mem_of_mem {η η' : ZFSet.{u}} (hη : η ∈ ζ) (hη' : η' ∈ ζ)
    (h : apply t η' ∈ apply t η) : η' ∈ η := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (D.ordinal_of_mem hη') (D.ordinal_of_mem hη) with
    h1 | h1 | h1
  · exact h1
  · subst h1; exact (ZFSet.mem_irrefl _ h).elim
  · have := D.t_mono hη hη' ((D.ordinal_of_mem hη').subset_of_mem h1)
    exact (ZFSet.mem_irrefl _ (this h)).elim

theorem clause_c : ∀ y ∈ ran t, IsCountableIn M (ran t ∩ y) := fun y hy => by
  obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hy
  have hηM : η ∈ M := TransitiveModel.trans D.zeta_mem_M hη
  refine isCountableIn_of_subset (TransitiveModel.inter_mem (ran_mem D.t_mem) (D.t_mem_M hη))
    (tImg_mem D.t_mem hηM) (fun z hz => ?_) (D.h3 η hη)
  obtain ⟨hz1, hz2⟩ := ZFSet.mem_inter.mp hz
  obtain ⟨η', hη', rfl⟩ := D.mem_ran_t.mp hz1
  exact (D.mem_tImg_iff hη).mpr ⟨η', D.index_mem_of_mem hη hη' hz2, rfl⟩

theorem clause_d {μ : ZFSet.{u}} (hμ : μ ∈ ZFSet.sUnion (ran t)) (hacc : IsAccIn (ran t) μ) :
    apply (boundCond c t) μ = ran t ∩ μ := by
  obtain ⟨η₀, hη₀, hμη₀⟩ := D.mem_sup.mp hμ
  have hμo : ZFSet.IsOrdinal μ := (D.t_ordinal hη₀).mem hμη₀
  obtain ⟨ηs, ⟨hηsζ, hsub⟩, hmin⟩ := ZFSet.mem_wf.has_min
    {η | η ∈ ζ ∧ μ ⊆ apply t η} ⟨η₀, hη₀, (D.t_ordinal hη₀).subset_of_mem hμη₀⟩
  have hηso : ZFSet.IsOrdinal ηs := D.ordinal_of_mem hηsζ
  have hinter : ran t ∩ μ = tImg t ηs := by
    ext y
    rw [ZFSet.mem_inter, D.mem_tImg_iff hηsζ, D.mem_ran_t]
    constructor
    · rintro ⟨⟨η, hη, rfl⟩, hy⟩
      refine ⟨η, ?_, rfl⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous (D.ordinal_of_mem hη) hηso with h | rfl | h
      · exact h
      · exact (ZFSet.mem_irrefl _ (hsub hy)).elim
      · exact (ZFSet.mem_irrefl _ (D.t_mono hηsζ hη ((D.ordinal_of_mem hη).subset_of_mem h)
          (hsub hy))).elim
    · rintro ⟨η', hη', rfl⟩
      have hη'ζ : η' ∈ ζ := D.zeta_limit.1.isTransitive _ hηsζ hη'
      refine ⟨⟨η', hη'ζ, rfl⟩, ?_⟩
      have hns : ¬ μ ⊆ apply t η' := fun hs => hmin η' ⟨hη'ζ, hs⟩ hη'
      rcases ZFSet.IsOrdinal.mem_trichotomous (D.t_ordinal hη'ζ) hμo with h | h | h
      · exact h
      · exact (hns (h ▸ fun _ h => h)).elim
      · exact (hns ((D.t_ordinal hη'ζ).subset_of_mem h)).elim
  rcases ordinal_cases hηso with h0 | ⟨η₀', h1⟩ | hl
  · have hT : ran t ∩ μ = ∅ := by
      rw [hinter, h0]
      ext z
      rw [mem_tImg]
      simp
    have hμ0 : μ = ∅ := by
      rw [ZFSet.eq_empty]
      intro ν hν
      obtain ⟨c', hc', _, hcμ⟩ := hacc ν hν
      have : c' ∈ ran t ∩ μ := ZFSet.mem_inter.mpr ⟨hc', hcμ⟩
      rw [hT] at this
      exact ZFSet.notMem_empty _ this
    rw [hT, hμ0]
    rw [apply_eq_of_subset (D.cond hηsζ).1 D.bound_isFunction (D.cond_subset_bound hηsζ)
      (D.cond hηsζ).empty_mem_dom, (D.cond hηsζ).apply_empty]
  · exfalso
    have hmem0 : η₀' ∈ ηs := by rw [h1]; exact mem_zfSucc_self _
    have hη₀'ζ : η₀' ∈ ζ := D.zeta_limit.1.isTransitive _ hηsζ hmem0
    have hmemT : apply t η₀' ∈ ran t ∩ μ := by
      rw [hinter, D.mem_tImg_iff hηsζ]
      exact ⟨η₀', hmem0, rfl⟩
    obtain ⟨c', hc', hνc, hcμ⟩ := hacc _ (ZFSet.mem_inter.mp hmemT).2
    have hc'T : c' ∈ tImg t ηs := by
      rw [← hinter]; exact ZFSet.mem_inter.mpr ⟨hc', hcμ⟩
    obtain ⟨η, hη, rfl⟩ := (D.mem_tImg_iff hηsζ).mp hc'T
    have hη' : η ∈ zfSucc η₀' := h1 ▸ hη
    have hηζ : η ∈ ζ := D.zeta_limit.1.isTransitive _ hηsζ hη
    have hsubη : η ⊆ η₀' := by
      rcases mem_zfSucc.mp hη' with rfl | h
      · exact fun _ h => h
      · exact (D.ordinal_of_mem hη₀'ζ).subset_of_mem h
    exact ZFSet.mem_irrefl _ (D.t_mono hηζ hη₀'ζ hsubη hνc)
  · have hμeq : μ = ZFSet.sUnion (tImg t ηs) := by
      ext ν
      rw [ZFSet.mem_sUnion]
      constructor
      · intro hν
        obtain ⟨c', hc', hνc, hcμ⟩ := hacc ν hν
        refine ⟨c', ?_, hνc⟩
        rw [← hinter]; exact ZFSet.mem_inter.mpr ⟨hc', hcμ⟩
      · rintro ⟨c', hc', hνc⟩
        have : c' ∈ ran t ∩ μ := by rw [hinter]; exact hc'
        exact hμo.isTransitive _ (ZFSet.mem_inter.mp this).2 hνc
    obtain ⟨hmd, hma⟩ := D.h2 ηs hηsζ hl
    rw [← hμeq] at hmd hma
    rw [apply_eq_of_subset (D.cond hηsζ).1 D.bound_isFunction (D.cond_subset_bound hηsζ) hmd,
      hma, hinter]

theorem bound_isSqCond : IsSqCond M (boundCond c t) := by
  refine ⟨D.bound_isFunction, ⟨_, D.sup_mem_aleph2, D.dom_bound⟩, fun β hβ => ?_⟩
  rw [D.dom_bound, mem_zfSucc] at hβ
  rcases hβ with rfl | hβ
  · rw [SqClause, D.apply_bound_sup]
    exact ⟨D.clause_a, D.clause_b, D.clause_c, fun μ hμ hacc => D.clause_d hμ hacc⟩
  · exact D.bound_clause_lt hβ

/-- **Canonical bound.** The conditions of a chain satisfying (H1)-(H3) have a common extension,
whose top is the supremum of the tops. -/
theorem exists_bound :
    ∃ q ∈ sqCondSet M, (∀ η ∈ ζ, apply c η ⊆ q) ∧ sqTop q = ZFSet.sUnion (ran t) :=
  ⟨boundCond c t, mem_sqCondSet_iff.mpr ⟨D.bound_mem, D.bound_isSqCond⟩,
    fun _ hη => D.cond_subset_bound hη, D.bound_top⟩

end BoundData

end Bound

end TopologyByExample.Forcing

end

end _Consolidated_013

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Chain
section _Consolidated_014

/-!
# Countable closure of the poset of initial segments, and the `ω₁`-chain builder

* the function of tops of a chain `c : ζ → P` lies in `M`;
* `sqPoset M` is `σ`-closed;
* the chain builder `exists_omega1_chain` (to be added).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Chain

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `y` is the top of the function `v` with successor-ordinal domain, expressed by `∈`-bounded
quantifiers over `M`. -/
def TopRel (M : Set ZFSet.{u}) (v y : ZFSet.{u}) : Prop :=
  y ∈ dom v ∧ ∀ z ∈ M, z ∈ dom v → z ∈ y ∨ z = y

theorem topRel_iff {v y : ZFSet.{u}} (hv : IsSqCond M v) : TopRel M v y ↔ y = sqTop v := by
  constructor
  · rintro ⟨hy, hall⟩
    have hsM : sqTop v ∈ M := TransitiveModel.trans aleph2In_mem hv.top_mem
    rcases hv.mem_dom_iff.mp hy with h | h
    · exact h
    · rcases hall (sqTop v) hsM (hv.mem_dom_iff.mpr (Or.inl rfl)) with h' | h'
      · exact (ZFSet.mem_asymm h h').elim
      · exact h'.symm
  · rintro rfl
    refine ⟨hv.mem_dom_iff.mpr (Or.inl rfl), fun z _ hz => ?_⟩
    rcases hv.mem_dom_iff.mp hz with h | h
    · exact Or.inr h
    · exact Or.inl h

theorem definablePred_topRel (i j : ℕ) :
    DefinablePred M (fun ρ => TopRel M (ρ i) (ρ j)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => TopRel M (ρ 0) (ρ 1)) :=
    ((Delta0Pred.mem_dom hT hNe 1 0).toDefinable.and
      (DefinablePred.all (((Delta0Pred.mem_dom hT hNe 0 1).toDefinable).imp
        (((Delta0Pred.mem hNe 0 2).or (Delta0Pred.eq hNe 0 2)).toDefinable))
        )).of_iff fun _ _ => by
      simp only [TopRel, envCons_zero, envCons_succ]
  exact (h0.reindex (fun | 0 => i | 1 => j | n => n)).of_iff fun _ _ => Iff.rfl

/-- The function of tops of a chain of conditions lies in `M`. -/
theorem exists_top_function {ζ c : ZFSet.{u}} (hζ : ζ ∈ aleph2In M) (hcM : c ∈ M)
    (hc : ZFSet.IsFunc ζ (sqCondSet M) c) :
    ∃ t ∈ M, ZFSet.IsFunc ζ (aleph2In M) t ∧ ∀ η ∈ ζ, apply t η = sqTop (apply c η) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hζM : ζ ∈ M := hT aleph2In_mem hζ
  have hΦ : Definable1 M (fun w => ∃ x ∈ ζ, ∃ y ∈ aleph2In M, ∃ v ∈ ran c,
      w = ZFSet.pair x y ∧ ZFSet.pair x v ∈ c ∧ TopRel M v y) :=
    (DefinablePred.bex_const hT hζM (DefinablePred.bex_const hT aleph2In_mem
      (DefinablePred.bex_const hT (ran_mem hcM)
        ((Delta0Pred.isPair hT hNe 2 1 3).toDefinable.and
          ((Delta0Pred.pair_mem_const hT hNe hcM 2 0).toDefinable.and
            (definablePred_topRel 0 1)))))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  let t := ZFSet.sep (fun w => ∃ x ∈ ζ, ∃ y ∈ aleph2In M, ∃ v ∈ ran c,
      w = ZFSet.pair x y ∧ ZFSet.pair x v ∈ c ∧ TopRel M v y)
    (ZFSet.prod ζ (aleph2In M))
  have htM : t ∈ M := TransitiveModel.sep_mem_of_definable hΦ
    (TransitiveModel.prod_mem hζM aleph2In_mem)
  have hcF := isFunction_of_isFunc hc
  have hcond : ∀ η ∈ ζ, IsSqCond M (apply c η) := fun η hη =>
    (mem_sqCondSet_iff.mp (apply_mem_codomain hc hη)).2
  have hmem : ∀ η ∈ ζ, ZFSet.pair η (sqTop (apply c η)) ∈ t := by
    intro η hη
    have hcη := hcond η hη
    have hpc : ZFSet.pair η (apply c η) ∈ c := pair_apply_mem hcF
      (by rw [dom_eq_of_isFunc hc]; exact hη)
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hcη.top_mem⟩, η, hη,
      sqTop (apply c η), hcη.top_mem, apply c η, mem_ran.mpr ⟨η, hpc⟩, rfl, hpc,
      (topRel_iff hcη).mpr rfl⟩
  have hpair : ∀ η y, ZFSet.pair η y ∈ t → η ∈ ζ ∧ y = sqTop (apply c η) := by
    intro η y h
    obtain ⟨_, x, hx, y', hy', v, hv, hw, hxv, hrel⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hw
    have hvv : v = apply c η := (apply_eq_of_mem hcF hxv).symm
    subst hvv
    exact ⟨hx, (topRel_iff (hcond _ hx)).mp hrel⟩
  refine ⟨t, htM, ⟨fun z hz => (ZFSet.mem_sep.mp hz).1, fun η hη => ?_⟩, fun η hη => ?_⟩
  · refine ⟨sqTop (apply c η), hmem η hη, fun y hy => ?_⟩
    exact (hpair η y hy).2
  · exact apply_eq_of_mem (isFunction_of_isFunc ⟨fun z hz => (ZFSet.mem_sep.mp hz).1,
      fun η hη => ⟨sqTop (apply c η), hmem η hη, fun y hy => (hpair η y hy).2⟩⟩) (hmem η hη)

/-- The set of values of a function on a countable subset of its domain is countable. -/
theorem isCountableIn_tImg {ζ B t η : ZFSet.{u}} (htM : t ∈ M) (ht : ZFSet.IsFunc ζ B t)
    (hBM : B ∈ M) (hηM : η ∈ M) (hηζ : η ⊆ ζ) (hc : IsCountableIn M η) :
    IsCountableIn M (tImg t η) := by
  obtain ⟨W, hWM, _, hWc, hW⟩ := exists_isCountableIn_image htM ht hBM hηM hηζ hc
  refine isCountableIn_of_subset (tImg_mem htM hηM) hWM (fun y hy => ?_) hWc
  obtain ⟨x, hx, h⟩ := mem_tImg.mp hy
  exact hW x hx y h

theorem le_sqPoset_iff' {p q : ZFSet.{u}} :
    (sqPoset M).Le q p ↔ q ∈ M ∧ IsSqCond M q ∧ p ∈ M ∧ IsSqCond M p ∧ p ⊆ q := by
  rw [le_sqPoset_iff, mem_sqCondSet_iff, mem_sqCondSet_iff]
  tauto

/-- Two conditions with the same top, one extending the other, are equal. -/
theorem IsSqCond.eq_of_subset_of_top_eq {p q : ZFSet.{u}} (hp : IsSqCond M p) (hq : IsSqCond M q)
    (hpq : p ⊆ q) (ht : sqTop p = sqTop q) : p = q := by
  refine ZFSet.ext fun z => ⟨fun hz => hpq hz, fun hz => ?_⟩
  obtain ⟨a, b, rfl⟩ := hq.1.1 z hz
  have ha : a ∈ dom p := by
    rw [hp.dom_eq, ht, ← hq.dom_eq]
    exact mem_dom.mpr ⟨b, hz⟩
  have h1 := hpq (pair_apply_mem hp.1 ha)
  have h2 : apply p a = b := hq.1.2 a (apply p a) b h1 hz
  exact h2 ▸ pair_apply_mem hp.1 ha

/-- The poset of initial segments is `σ`-closed. -/
theorem sqPoset_isSigmaClosed : IsSigmaClosed M (sqPoset M) := by
  intro s hsM hs hstep
  have hcond : ∀ n : ℕ, IsSqCond M (apply s (zfNat n)) := fun n =>
    (mem_sqCondSet_iff.mp (apply_mem_codomain hs (zfNat_mem_omega n))).2
  have hsub1 : ∀ n : ℕ, apply s (zfNat n) ⊆ apply s (zfNat (n + 1)) := fun n =>
    (le_sqPoset_iff'.mp (hstep n)).2.2.2.2
  have hnat : ∀ n m : ℕ, n ≤ m → apply s (zfNat n) ⊆ apply s (zfNat m) := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact fun _ h => h
    | succ m _ ih => exact fun z hz => hsub1 m (ih hz)
  by_cases hlargest : ∃ n : ℕ, ∀ m : ℕ, sqTop (apply s (zfNat m)) ⊆ sqTop (apply s (zfNat n))
  · obtain ⟨n, hn⟩ := hlargest
    refine ⟨apply s (zfNat n), mem_sqCondSet_iff.mpr
      ⟨apply_mem hsM (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)),
        hcond n⟩, fun m => ?_⟩
    rw [le_sqPoset_iff']
    refine ⟨apply_mem hsM (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)),
      hcond n, apply_mem hsM (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega m)),
      hcond m, ?_⟩
    rcases le_total m n with h | h
    · exact hnat m n h
    · have heq : apply s (zfNat n) = apply s (zfNat m) :=
        (hcond n).eq_of_subset_of_top_eq (hcond m) (hnat n m h)
          (ZFSet.ext fun _ => ⟨fun hx =>
            (hcond n).top_subset_of_subset (hcond m) (hnat n m h) hx, fun hx => hn m hx⟩)
      rw [heq]
  · push Not at hlargest
    have hωM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hωζ : ZFSet.omega.{u} ∈ aleph2In M :=
      (isOrdinal_aleph2In (M := M)).isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In
    obtain ⟨t, htM, ht, hte⟩ := exists_top_function hωζ hsM hs
    have hdesc : ∀ η ∈ ZFSet.omega.{u}, ∀ η' ∈ ZFSet.omega.{u}, η ⊆ η' →
        apply s η ⊆ apply s η' := by
      intro η hη η' hη' h
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hη
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hη'
      exact hnat n m (zfNat_subset_iff.mp h)
    have D : BoundData M ZFSet.omega s t :=
      { zeta_mem := hωζ
        zeta_limit := isLimitOrdinal_omega
        c_mem := hsM
        t_mem := htM
        c_func := hs
        t_func := ht
        t_eq := hte
        desc := hdesc
        h1 := by
          intro η hη
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hη
          obtain ⟨m, hm⟩ := hlargest n
          refine ⟨zfNat m, zfNat_mem_omega m, ?_⟩
          rw [hte _ hη, hte _ (zfNat_mem_omega m)]
          rcases ZFSet.IsOrdinal.mem_trichotomous (hcond n).isOrdinal_top
            (hcond m).isOrdinal_top with h | h | h
          · exact h
          · exact (hm (fun _ hx => h ▸ hx)).elim
          · exact (hm ((hcond n).isOrdinal_top.subset_of_mem h)).elim
        h2 := by
          intro η hη hl
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hη
          exfalso
          cases n with
          | zero => exact hl.2.1 rfl
          | succ k =>
            have := hl.2.2 (zfNat k) (by
              change zfNat k ∈ insert (zfNat k) (zfNat k)
              exact ZFSet.mem_insert _ _)
            exact ZFSet.mem_irrefl _ this
        h3 := by
          intro η hη
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hη
          have hηM : zfNat n ∈ M := TransitiveModel.trans hωM hη
          refine isCountableIn_tImg htM ht aleph2In_mem hηM
            (isOrdinal_omega.subset_of_mem hη |>.trans fun _ h => h) ?_
          exact isCountableIn_of_subset hηM hωM (isOrdinal_omega.subset_of_mem hη)
            isCountableIn_omega }
    obtain ⟨q, hq, hsubq, _⟩ := D.exists_bound
    refine ⟨q, hq, fun n => ?_⟩
    rw [le_sqPoset_iff]
    exact ⟨hq, mem_sqCondSet_iff.mpr ⟨apply_mem hsM (TransitiveModel.trans hωM
      (zfNat_mem_omega n)), hcond n⟩, hsubq _ (zfNat_mem_omega n)⟩

end Chain

end TopologyByExample.Forcing

end

end _Consolidated_014

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.ChainStep
section _Consolidated_015

/-!
# The step predicate of the `ω₁`-chain builder

The `ω₁`-chain builder recurses over `ω₁` inside `M`. This file defines the step predicate
`ChainStep` of the recursion and proves that it is definable over `M`. Its clauses say that the new
condition extends the base condition and all earlier ones, has a strictly larger top than all of
them, records the set of earlier tops as its value at their supremum when the stage is a nonzero
limit, and satisfies a prescribed definable property `Good`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section ChainStep

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `T` is the set of tops of the values of the function `r` on `ξ`. -/
def TopSet (M : Set ZFSet.{u}) (ξ r T : ZFSet.{u}) : Prop :=
  ∀ x ∈ M, x ∈ T ↔ ∃ η ∈ ξ, ∃ v ∈ M, ZFSet.pair η v ∈ r ∧ TopRel M v x

/-- `S` is the union of `T`. -/
def UnionOf (M : Set ZFSet.{u}) (S T : ZFSet.{u}) : Prop :=
  ∀ z ∈ M, z ∈ S ↔ ∃ x ∈ T, z ∈ x

/-- The limit clause: the value of `y` at the supremum of the earlier tops is the set of tops. -/
def LimClause (M : Set ZFSet.{u}) (ξ r y : ZFSet.{u}) : Prop :=
  ∀ T ∈ M, TopSet M ξ r T → ∀ S ∈ M, UnionOf M S T → ZFSet.pair S T ∈ y

/-- The step predicate of the chain builder, relative to a base condition `p` and a property
`Good`. -/
def ChainStep (M : Set ZFSet.{u}) [TransitiveModel M] (p : ZFSet.{u})
    (Good : ZFSet.{u} → ZFSet.{u} → Prop) (ξ r y : ZFSet.{u}) : Prop :=
  IsSqCond M y ∧ p ⊆ y ∧
  (∀ η ∈ ξ, ∀ v ∈ M, ZFSet.pair η v ∈ r → v ⊆ y ∧
    ∀ x ∈ M, TopRel M v x → ∀ z ∈ M, TopRel M y z → x ∈ z) ∧
  (IsLimitOrdinal ξ → LimClause M ξ r y) ∧ Good ξ y

theorem definablePred_topSet (i j k : ℕ) :
    DefinablePred M (fun ρ => TopSet M (ρ i) (ρ j) (ρ k)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => TopSet M (ρ 0) (ρ 1) (ρ 2)) :=
    (DefinablePred.all ((Delta0Pred.mem hNe 0 3).toDefinable.iff
      (DefinablePred.bex hT 1 (DefinablePred.ex
        ((Delta0Pred.pair_mem hT hNe 1 0 4).toDefinable.and
          (definablePred_topRel 0 2)))))).of_iff fun _ _ => by
    simp only [TopSet, envCons_zero, envCons_succ]
  exact (h0.reindex (fun | 0 => i | 1 => j | 2 => k | n => n)).of_iff fun _ _ => Iff.rfl

theorem definablePred_unionOf (i j : ℕ) :
    DefinablePred M (fun ρ => UnionOf M (ρ i) (ρ j)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => UnionOf M (ρ 0) (ρ 1)) :=
    (DefinablePred.all ((Delta0Pred.mem hNe 0 1).toDefinable.iff
      (Delta0Pred.bex hT 2 (Delta0Pred.mem hNe 1 0)).toDefinable)).of_iff fun _ _ => by
    simp only [UnionOf, envCons_zero, envCons_succ]
  exact (h0.reindex (fun | 0 => i | 1 => j | n => n)).of_iff fun _ _ => Iff.rfl

theorem definablePred_limClause (i j k : ℕ) :
    DefinablePred M (fun ρ => LimClause M (ρ i) (ρ j) (ρ k)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => LimClause M (ρ 0) (ρ 1) (ρ 2)) :=
    (DefinablePred.all ((definablePred_topSet 1 2 0).imp
      (DefinablePred.all ((definablePred_unionOf 0 1).imp
        (Delta0Pred.pair_mem hT hNe 0 1 4).toDefinable)))).of_iff fun _ _ => by
    simp only [LimClause, envCons_zero, envCons_succ]
  exact (h0.reindex (fun | 0 => i | 1 => j | 2 => k | n => n)).of_iff fun _ _ => Iff.rfl

theorem definablePred_isLimitOrdinal (i : ℕ) :
    DefinablePred M (fun ρ => IsLimitOrdinal (ρ i)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0 : DefinablePred M (fun ρ => IsLimitOrdinal (ρ 0)) :=
    ((Delta0Pred.isOrdinal hT hNe 0).and ((Delta0Pred.isEmpty hT hNe 0).not.and
      (Delta0Pred.ball hT 0
        (Delta0Pred.bex hT 1 (Delta0Pred.isSucc hT hNe 1 0))))).toDefinable.of_iff
      fun _ _ => by
    simp only [IsLimitOrdinal, envCons_zero, envCons_succ]
    refine and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun β => forall_congr'
      fun _ => ⟨fun ⟨γ, hγ, e⟩ => e ▸ hγ, fun h => ⟨_, h, rfl⟩⟩
  exact (h0.reindex (fun | 0 => i | n => n)).of_iff fun _ _ => Iff.rfl

theorem definable3_chainStep {p : ZFSet.{u}} (hpM : p ∈ M)
    {Good : ZFSet.{u} → ZFSet.{u} → Prop} (hGood : Definable2 M Good) :
    Definable3 M (ChainStep M p Good) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hA : DefinablePred M (fun ρ => IsSqCond M (ρ 2)) :=
    (definable1_isSqCond (M := M)).reindex (fun | 0 => 2 | n => n)
  have hB : DefinablePred M (fun ρ => p ⊆ ρ 2) :=
    ((Delta0Pred.subset hT hNe 0 3).spec hpM).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  have hC : DefinablePred M (fun ρ => ∀ η ∈ ρ 0, ∀ v ∈ M, ZFSet.pair η v ∈ ρ 1 →
      v ⊆ ρ 2 ∧ ∀ x ∈ M, TopRel M v x → ∀ z ∈ M, TopRel M (ρ 2) z → x ∈ z) :=
    (DefinablePred.ball hT 0 (DefinablePred.all
      ((Delta0Pred.pair_mem hT hNe 1 0 3).toDefinable.imp
        ((Delta0Pred.subset hT hNe 0 4).toDefinable.and
          (DefinablePred.all ((definablePred_topRel 1 0).imp
            (DefinablePred.all ((definablePred_topRel 6 0).imp
              (Delta0Pred.mem hNe 1 0).toDefinable)))))))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  have hD : DefinablePred M (fun ρ => IsLimitOrdinal (ρ 0) → LimClause M (ρ 0) (ρ 1) (ρ 2)) :=
    (definablePred_isLimitOrdinal 0).imp (definablePred_limClause 0 1 2)
  have hE : DefinablePred M (fun ρ => Good (ρ 0) (ρ 2)) :=
    hGood.reindex (fun | 0 => 0 | 1 => 2 | n => n)
  exact (hA.and (hB.and (hC.and (hD.and hE)))).of_iff fun _ _ => Iff.rfl

section Consequences

variable {p ζ c : ZFSet.{u}} {Good : ZFSet.{u} → ZFSet.{u} → Prop}

theorem chain_cond (hc : ZFSet.IsFunc ζ (sqCondSet M) c) {η : ZFSet.{u}} (hη : η ∈ ζ) :
    apply c η ∈ M ∧ IsSqCond M (apply c η) :=
  mem_sqCondSet_iff.mp (apply_mem_codomain hc hη)

/-- Consequences of the steps of a chain `c : ζ → P` for the earlier values. -/
theorem ChainStep.earlier (hc : ZFSet.IsFunc ζ (sqCondSet M) c)
    (hsteps : ∀ η ∈ ζ, ChainStep M p Good η (restrict c η) (apply c η))
    {η η' : ZFSet.{u}} (hη : η ∈ ζ) (hη' : η' ∈ ζ) (h : η ∈ η') :
    apply c η ⊆ apply c η' ∧ sqTop (apply c η) ∈ sqTop (apply c η') := by
  have hpair : ZFSet.pair η (apply c η) ∈ restrict c η' :=
    pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hc)
      (by rw [dom_eq_of_isFunc hc]; exact hη), h⟩
  obtain ⟨hsub, hall⟩ := (hsteps η' hη').2.2.1 η h _ (chain_cond hc hη).1 hpair
  refine ⟨hsub, ?_⟩
  have hcη := (chain_cond hc hη).2
  have hcη' := (chain_cond hc hη').2
  exact hall _ (TransitiveModel.trans aleph2In_mem hcη.top_mem) ((topRel_iff hcη).mpr rfl) _
    (TransitiveModel.trans aleph2In_mem hcη'.top_mem) ((topRel_iff hcη').mpr rfl)

/-- The chain data at a limit stage. -/
theorem exists_boundData (hζ : ζ ∈ aleph2In M) (hlim : IsLimitOrdinal ζ)
    (hζω : ζ ⊆ aleph1In M) (hcM : c ∈ M) (hc : ZFSet.IsFunc ζ (sqCondSet M) c)
    (hsteps : ∀ η ∈ ζ, ChainStep M p Good η (restrict c η) (apply c η)) :
    ∃ t, BoundData M ζ c t := by
  obtain ⟨t, htM, ht, hte⟩ := exists_top_function hζ hcM hc
  have hcF := isFunction_of_isFunc hc
  have hζM : ζ ∈ M := TransitiveModel.trans aleph2In_mem hζ
  refine ⟨t, ?_⟩
  refine ⟨hζ, hlim, hcM, htM, hc, ht, hte, ?_, ?_, ?_, ?_⟩
  · intro η hη η' hη' hsub
    rcases ZFSet.IsOrdinal.mem_trichotomous (hlim.1.mem hη) (hlim.1.mem hη') with h | rfl | h
    · exact (ChainStep.earlier hc hsteps hη hη' h).1
    · exact fun _ h => h
    · exact (ZFSet.mem_irrefl _ (hsub h)).elim
  · intro η hη
    have hs : zfSucc η ∈ ζ := hlim.2.2 η hη
    refine ⟨zfSucc η, hs, ?_⟩
    rw [hte _ hη, hte _ hs]
    exact (ChainStep.earlier hc hsteps hη hs (mem_zfSucc_self η)).2
  · intro η hη hηl
    have hηM : η ∈ M := TransitiveModel.trans hζM hη
    have hTM : tImg t η ∈ M := tImg_mem htM hηM
    have hηζ : η ⊆ ζ := hlim.1.subset_of_mem hη
    have htop : TopSet M η (restrict c η) (tImg t η) := by
      intro x _
      rw [mem_tImg]
      constructor
      · rintro ⟨η', hη', hx⟩
        have hη'ζ : η' ∈ ζ := hηζ hη'
        have hx' : x = sqTop (apply c η') := by
          rw [← hte _ hη'ζ]; exact (apply_eq_of_mem (isFunction_of_isFunc ht) hx).symm
        refine ⟨η', hη', apply c η', (chain_cond hc hη'ζ).1, ?_, ?_⟩
        · exact pair_mem_restrict.mpr ⟨pair_apply_mem hcF
            (by rw [dom_eq_of_isFunc hc]; exact hη'ζ), hη'⟩
        · exact (topRel_iff (chain_cond hc hη'ζ).2).mpr hx'
      · rintro ⟨η', hη', v, hvM, hv, hrel⟩
        obtain ⟨hv1, hv2⟩ := pair_mem_restrict.mp hv
        have hη'ζ : η' ∈ ζ := hηζ hη'
        have hveq : v = apply c η' := (apply_eq_of_mem hcF hv1).symm
        subst hveq
        refine ⟨η', hη', ?_⟩
        rw [(topRel_iff (chain_cond hc hη'ζ).2).mp hrel, ← hte _ hη'ζ]
        exact pair_apply_mem (isFunction_of_isFunc ht)
          (by rw [dom_eq_of_isFunc ht]; exact hη'ζ)
    have hS := (hsteps η hη).2.2.2.1 hηl (tImg t η) hTM htop
      (ZFSet.sUnion (tImg t η)) (TransitiveModel.sUnion_mem hTM)
      (fun z _ => ZFSet.mem_sUnion)
    exact ⟨mem_dom.mpr ⟨_, hS⟩, apply_eq_of_mem (chain_cond hc hη).2.1 hS⟩
  · intro η hη
    have hηM : η ∈ M := TransitiveModel.trans hζM hη
    exact isCountableIn_tImg htM ht aleph2In_mem hηM (hlim.1.subset_of_mem hη)
      (isCountableIn_of_mem_aleph1In (hζω hη))

end Consequences

end ChainStep

end TopologyByExample.Forcing

end

end _Consolidated_015

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Omega1Chain
section _Consolidated_016

/-!
# The `ω₁`-chain builder

Below any condition `p` of `sqPoset M`, and for any definable property `Good ξ y` of a stage `ξ`
and a condition `y` that every condition above `p` can be extended to satisfy, there is a
descending `ω₁`-chain `c` in `M` of conditions below `p` with `Good ξ (c ξ)` for every `ξ`, with
strictly increasing tops and with the set of earlier tops recorded at each nonzero limit stage. The
chain is in the form `BoundData`, so the canonical bound applies to all of it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Omega1Chain

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The step of the chain builder from a base condition `b` that dominates all earlier values. -/
theorem chainStep_of_base {p ξ r b y : ZFSet.{u}} {Good : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : ZFSet.IsFunc ξ (sqCondSet M) r) (hb : IsSqCond M b) (hbM : b ∈ M) (hpb : p ⊆ b)
    (hearlier : ∀ η ∈ ξ, apply r η ⊆ b ∧ sqTop (apply r η) ∈ zfSucc (sqTop b))
    (hlimc : IsLimitOrdinal ξ → LimClause M ξ r b)
    (hy : IsSqCond M y) (hyb : sqExt b ⊆ y) (hgood : Good ξ y) :
    ChainStep M p Good ξ r y := by
  obtain ⟨_, hextM, hbext, hexttop⟩ := isSqCond_sqExt hb hbM
  refine ⟨hy, hpb.trans (hbext.trans hyb), fun η hη v _ hv => ?_, fun hl T hT htop S hS hU => ?_,
    hgood⟩
  · have hvv : v = apply r η := (apply_eq_of_mem (isFunction_of_isFunc hr) hv).symm
    subst hvv
    have hcond := (chain_cond hr hη).2
    refine ⟨(hearlier η hη).1.trans (hbext.trans hyb), fun x _ hx z _ hz => ?_⟩
    rw [(topRel_iff hcond).mp hx, (topRel_iff hy).mp hz]
    have h1 := (hearlier η hη).2
    rw [← hexttop] at h1
    exact (isSqCond_sqExt hb hbM).1.top_subset_of_subset hy hyb h1
  · exact hyb (hbext (hlimc hl T hT htop S hS hU))

theorem omega1_subset_aleph2 : aleph1In M ⊆ aleph2In M :=
  (isOrdinal_aleph2In (M := M)).isTransitive _ aleph1In_mem_aleph2In

/-- **The `ω₁`-chain builder.** -/
theorem exists_omega1_chain {p : ZFSet.{u}} (hp : p ∈ sqCondSet M)
    {Good : ZFSet.{u} → ZFSet.{u} → Prop} (hGoodDef : Definable2 M Good)
    (hGoodEx : ∀ ξ ∈ aleph1In M, ∀ y₀ ∈ sqCondSet M, p ⊆ y₀ →
      ∃ y ∈ sqCondSet M, y₀ ⊆ y ∧ Good ξ y) :
    ∃ c t : ZFSet.{u}, BoundData M (aleph1In M) c t ∧ (∀ ξ ∈ aleph1In M, p ⊆ apply c ξ) ∧
      ∀ ξ ∈ aleph1In M, Good ξ (apply c ξ) := by
  have hpM : p ∈ M := (mem_sqCondSet_iff.mp hp).1
  have hpC : IsSqCond M p := (mem_sqCondSet_iff.mp hp).2
  have hStepDef := definable3_chainStep hpM hGoodDef
  have hω₁M : aleph1In M ∈ M := aleph1In_mem
  have hStepEx : ∀ ξ ∈ aleph1In M, ∀ r ∈ M, ZFSet.IsFunc ξ (sqCondSet M) r →
      (∀ β ∈ ξ, ChainStep M p Good β (restrict r β) (apply r β)) →
      ∃ y ∈ sqCondSet M, ChainStep M p Good ξ r y := by
    intro ξ hξ r hrM hr hprev
    have hξo : ZFSet.IsOrdinal ξ := (isOrdinal_aleph1In (M := M)).mem hξ
    have hξω₂ : ξ ∈ aleph2In M := omega1_subset_aleph2 hξ
    -- the base conditions lie above `p`
    have hpr : ∀ η ∈ ξ, p ⊆ apply r η := fun η hη => (hprev η hη).2.1
    -- extend a base condition `b` by a good condition
    have key : ∀ b, IsSqCond M b → b ∈ M → p ⊆ b →
        (∀ η ∈ ξ, apply r η ⊆ b ∧ sqTop (apply r η) ∈ zfSucc (sqTop b)) →
        (IsLimitOrdinal ξ → LimClause M ξ r b) →
        ∃ y ∈ sqCondSet M, ChainStep M p Good ξ r y := by
      intro b hb hbM hpb hear hlimc
      obtain ⟨hbe, hbeM, hbsub, _⟩ := isSqCond_sqExt hb hbM
      obtain ⟨y, hy, hby, hgood⟩ := hGoodEx ξ hξ (sqExt b) (mem_sqCondSet_iff.mpr ⟨hbeM, hbe⟩)
        (hpb.trans hbsub)
      exact ⟨y, hy, chainStep_of_base hr hb hbM hpb hear hlimc (mem_sqCondSet_iff.mp hy).2 hby
        hgood⟩
    rcases ordinal_cases hξo with h0 | ⟨η₀, hs⟩ | hl
    · refine key p hpC hpM (fun _ h => h) (fun η hη => ?_) (fun hl => ?_)
      · rw [h0] at hη; exact (ZFSet.notMem_empty _ hη).elim
      · exact (hl.2.1 h0).elim
    · have hη₀ : η₀ ∈ ξ := by rw [hs]; exact mem_zfSucc_self _
      obtain ⟨hbM, hbC⟩ := chain_cond hr hη₀
      refine key (apply r η₀) hbC hbM (hpr η₀ hη₀) (fun η hη => ?_) (fun hl => ?_)
      · rw [hs, mem_zfSucc] at hη
        rcases hη with rfl | hη
        · exact ⟨fun _ h => h, mem_zfSucc_self _⟩
        · have hηξ : η ∈ ξ := by rw [hs]; exact mem_zfSucc.mpr (Or.inr hη)
          obtain ⟨h1, h2⟩ := ChainStep.earlier hr hprev hηξ hη₀ hη
          exact ⟨h1, mem_zfSucc.mpr (Or.inr h2)⟩
      · have h := hl.2.2 η₀ hη₀
        rw [hs] at h
        exact (ZFSet.mem_irrefl (zfSucc η₀) h).elim
    · obtain ⟨t, D⟩ := exists_boundData hξω₂ hl ((isOrdinal_aleph1In (M := M)).isTransitive _ hξ)
        hrM hr hprev
      have h0ξ : (∅ : ZFSet.{u}) ∈ ξ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hξo with h | h | h
        · exact h
        · exact (hl.2.1 h.symm).elim
        · exact (ZFSet.notMem_empty _ h).elim
      have hsM : ZFSet.sUnion (ran t) ∈ M := TransitiveModel.sUnion_mem (ran_mem D.t_mem)
      refine key (BoundData.boundCond r t) D.bound_isSqCond D.bound_mem
        ((hpr ∅ h0ξ).trans (D.cond_subset_bound h0ξ)) (fun η hη => ?_)
        (fun _ T hT htop S hS hU => ?_)
      · refine ⟨D.cond_subset_bound hη, ?_⟩
        rw [D.bound_top, ← D.t_eq η hη]
        exact mem_zfSucc.mpr (Or.inr (D.t_mem_sup hη))
      · have hFr := isFunction_of_isFunc hr
        have hTeq : T = ran t := by
          ext x
          constructor
          · intro hx
            obtain ⟨η, hη, v, _, hv, hrel⟩ := (htop x (TransitiveModel.trans hT hx)).mp hx
            have hvv : v = apply r η := (apply_eq_of_mem hFr hv).symm
            subst hvv
            exact D.mem_ran_t.mpr ⟨η, hη, by
              rw [D.t_eq η hη]; exact (topRel_iff (chain_cond hr hη).2).mp hrel⟩
          · intro hx
            obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hx
            refine (htop _ (TransitiveModel.trans (ran_mem D.t_mem) hx)).mpr
              ⟨η, hη, apply r η, (chain_cond hr hη).1, pair_apply_mem hFr
                (by rw [dom_eq_of_isFunc hr]; exact hη), ?_⟩
            exact (topRel_iff (chain_cond hr hη).2).mpr (D.t_eq η hη)
        have hSeq : S = ZFSet.sUnion (ran t) := by
          ext z
          constructor
          · intro hz
            have := (hU z (TransitiveModel.trans hS hz)).mp hz
            rw [hTeq] at this
            exact ZFSet.mem_sUnion.mpr this
          · intro hz
            refine (hU z (TransitiveModel.trans hsM hz)).mpr ?_
            rw [hTeq]
            exact ZFSet.mem_sUnion.mp hz
        rw [hTeq, hSeq]
        exact ZFSet.mem_insert _ _
  obtain ⟨c, hcIn, hcStep⟩ := exists_ord_seq_of_step hω₁M (isOrdinal_aleph1In (M := M))
    sqCondSet_mem hp hStepDef hStepEx
  obtain ⟨hcM, hcF⟩ := (TransitiveModel.mem_funsIn hω₁M sqCondSet_mem).mp hcIn
  obtain ⟨t, D⟩ := exists_boundData aleph1In_mem_aleph2In isLimitOrdinal_aleph1In (fun _ h => h)
    hcM hcF hcStep
  exact ⟨c, t, D, fun ξ hξ => (hcStep ξ hξ).2.1, fun ξ hξ => (hcStep ξ hξ).2.2.2.2⟩

end Omega1Chain

end TopologyByExample.Forcing

end

end _Consolidated_016

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Density
section _Consolidated_017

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

end

end _Consolidated_017

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Preservation
section _Consolidated_018

/-!
# Preservation of `ω₁` and `ω₂` by the poset of initial segments

The poset `sqPoset M` adds no new functions from `ω₁^M` to a set of `M` (the chain builder decides
all the values of a name along an `ω₁`-chain, and the canonical bound of the chain decides the
function). Consequently it preserves `ω₁` and `ω₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Preservation

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem sqPoset_le_of_subset {q p : ZFSet.{u}} (hq : q ∈ sqCondSet M) (hp : p ∈ sqCondSet M)
    (h : p ⊆ q) : (sqPoset M).Le q p :=
  le_sqPoset_iff.mpr ⟨hq, hp, h⟩

theorem subset_of_sqPoset_le {q p : ZFSet.{u}} (h : (sqPoset M).Le q p) : p ⊆ q :=
  (le_sqPoset_iff.mp h).2.2

end Preservation

/-- **No new functions `ω₁ → A`.** The poset `sqPoset M` adds no new functions from `ω₁^M` to a
set `A ∈ M`. -/
theorem sqPoset_no_new_funs (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sqPoset M.carrier) G) {A f : ZFSet.{u}} (hAM : A ∈ M.carrier)
    (hfMG : f ∈ (M.extend (sqPoset M.carrier) hG).carrier)
    (hfFunc : ZFSet.IsFunc (aleph1In M.carrier) A f) : f ∈ M.carrier := by
  let poset := sqPoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hκM : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hfMG' : f ∈ MG := hfMG
  obtain ⟨τ, hτM, hτName, hvalτ⟩ := hfMG
  -- Find `p₀ ∈ G` forcing `IsFunc ω₁ A τ`.
  have hP0 : ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      ZFSet.IsFunc (aleph1In M.carrier) A (val G' τ) := by
    let φ : ZFFormula := isFunc 0 1 2
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => check poset.one (aleph1In M.carrier)
      | 1 => check poset.one A
      | 2 => τ
      | _ => ∅
    have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact check_mem poset.one_mem hκM | exact check_mem poset.one_mem hAM
              | exact hτM | exact TransitiveModel.empty_mem M.carrier
    have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact isName_check poset.one_mem_P _ | exact hτName | exact isName_empty poset.P
    have hEval : Realize MG φ (val G ∘ σ) := by
      have h0 : (val G ∘ σ) 0 = aleph1In M.carrier := by
        simp only [Function.comp_apply, σ]; exact val_check hG.one_mem _
      have h1 : (val G ∘ σ) 1 = A := by
        simp only [Function.comp_apply, σ]; exact val_check hG.one_mem A
      have h2 : (val G ∘ σ) 2 = f := by simp only [Function.comp_apply, σ, hvalτ]
      rw [realize_isFunc (TransitiveModel.trans (M := MG))
        (h0 ▸ hSub hκM) (h1 ▸ hSub hAM) (h2 ▸ hfMG'), h0, h1, h2]
      exact hfFunc
    obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
    refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
    have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
      (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
    have : TransitiveModel (M.extend poset hG').carrier := (M.extend poset hG').model
    have hSub' : M.carrier ⊆ (M.extend poset hG').carrier :=
      subset_genericExtension poset hG'.one_mem
    have hτG' : val G' τ ∈ (M.extend poset hG').carrier := ⟨τ, hτM, hτName, rfl⟩
    have h0' : (val G' ∘ σ) 0 = aleph1In M.carrier := by
      simp only [Function.comp_apply, σ]; exact val_check hG'.one_mem _
    have h1' : (val G' ∘ σ) 1 = A := by
      simp only [Function.comp_apply, σ]; exact val_check hG'.one_mem A
    have h2' : (val G' ∘ σ) 2 = val G' τ := rfl
    rw [realize_isFunc (TransitiveModel.trans (M := (M.extend poset hG').carrier))
      (h0' ▸ hSub' hκM) (h1' ▸ hSub' hAM) (h2' ▸ hτG'), h0', h1', h2'] at hEval'
    exact hEval'
  obtain ⟨p₀, hp₀G, hp₀Func⟩ := hP0
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hT poset.P_mem hp₀P
  have hFPM := definable3_forcesCheckPairMem poset hτM
  -- Conditions `q` either incompatible with `p₀` or deciding all values of `τ`.
  let D := ZFSet.sep (fun q =>
      (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
      (poset.Le q p₀ ∧ ∀ ξ ∈ aleph1In M.carrier, ∃ y ∈ A,
        ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ))
    poset.P
  have hDM : D ∈ M.carrier := by
    have hLeP0 : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) p₀) :=
      (((Delta0Pred.pair_mem_const hT hNe poset.le_mem 1 0).spec hp₀M).reindex
        (fun | 0 => 0 | n => n)).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    have hD1 : Definable1 M.carrier (fun q =>
        (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
        (poset.Le q p₀ ∧ ∀ ξ ∈ aleph1In M.carrier, ∃ y ∈ A,
          ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ)) :=
      ((DefinablePred.ball_const hT poset.P_mem
        ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable.imp
          (hLeP0.reindex (fun | 0 => 0 | n => n)).not)).or
        (hLeP0.and
          (DefinablePred.ball_const hT hκM
            (DefinablePred.bex_const hT hAM
              (hFPM.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    exact TransitiveModel.sep_mem_of_definable hD1 poset.P_mem
  have hDDense : poset.IsDense D := by
    intro s hsP
    by_cases hCompat : ∃ r ∈ poset.P, poset.Le r s ∧ poset.Le r p₀
    · obtain ⟨r, hrP, hrs, hrp₀⟩ := hCompat
      let Good : ZFSet.{u} → ZFSet.{u} → Prop := fun ξ q =>
        ∃ y ∈ A, ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ
      have hGoodDef : Definable2 M.carrier Good :=
        (DefinablePred.bex_const hT hAM
          (hFPM.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ, Good]
      have hGoodEx : ∀ ξ ∈ aleph1In M.carrier, ∀ y₀ ∈ sqCondSet M.carrier, r ⊆ y₀ →
          ∃ y ∈ sqCondSet M.carrier, y₀ ⊆ y ∧ Good ξ y := by
        intro ξ hξ y₀ hy₀P hry₀
        have hpr : poset.Le y₀ r := sqPoset_le_of_subset hy₀P hrP hry₀
        obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hy₀P
        have hp₀G' : p₀ ∈ G' := hG'.upward hpG' hp₀P (poset.le_trans hpr hrp₀)
        obtain ⟨y, hξy, _⟩ := (hp₀Func hG' hp₀G').2 ξ hξ
        have hyA : y ∈ A := (ZFSet.pair_mem_prod.mp ((hp₀Func hG' hp₀G').1 hξy)).2
        have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hyA)
        have hValMem : val G' (check poset.one (ZFSet.pair ξ y)) ∈ val G' τ := by
          rw [val_check hG'.one_mem]; exact hξy
        obtain ⟨q₁, hq₁G', hq₁F⟩ := (truth_mem hG' (check_mem poset.one_mem hprM) hτM
          (isName_check poset.one_mem_P _) hτName).mp hValMem
        obtain ⟨q, hqP, hqq₁, hqp⟩ := hG'.compat hq₁G' hpG'
        exact ⟨q, hqP, subset_of_sqPoset_le hqp, y, hyA, hq₁F.mono hqq₁⟩
      obtain ⟨c, t, hD, hpc, hcGood⟩ := exists_omega1_chain hrP hGoodDef hGoodEx
      obtain ⟨q, hqP, hqsub, _⟩ := hD.exists_bound
      have h0κ : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier :=
        omega_subset_aleph1In (zfNat_mem_omega 0)
      have hqr : poset.Le q r :=
        sqPoset_le_of_subset hqP hrP ((hpc ∅ h0κ).trans (hqsub ∅ h0κ))
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr ⟨poset.le_trans hqr hrp₀, fun ξ hξ => ?_⟩⟩,
        poset.le_trans hqr hrs⟩
      obtain ⟨y, hyA, hF⟩ := hcGood ξ hξ
      exact ⟨y, hyA, hF.mono (sqPoset_le_of_subset hqP (apply_mem_codomain hD.c_func hξ)
        (hqsub ξ hξ))⟩
    · push Not at hCompat
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inl hCompat⟩, poset.le_refl s hsP⟩
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨hqP, hqCase⟩ := ZFSet.mem_sep.mp hqD
  have hqDec : ∀ ξ ∈ aleph1In M.carrier, ∃ y ∈ A,
      ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ := by
    rcases hqCase with hIncomp | ⟨_, hDec⟩
    · obtain ⟨r, hrP, hrq, hrp₀⟩ := hG.compat hqG hp₀G
      exact (hIncomp r hrP hrq hrp₀).elim
    · exact hDec
  have hqM : q ∈ M.carrier := hT poset.P_mem hqP
  let g := ZFSet.sep (fun z =>
      ∃ ξ ∈ aleph1In M.carrier, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
        ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ)
    (ZFSet.prod (aleph1In M.carrier) A)
  have hgM : g ∈ M.carrier := by
    have hD1 : Definable1 M.carrier (fun z =>
        ∃ ξ ∈ aleph1In M.carrier, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
          ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ) :=
      (DefinablePred.bex_const hT hκM (DefinablePred.bex_const hT hAM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          ((hFPM.spec hqM).reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hκM hAM)
  have hfg : f = g := by
    ext z; constructor
    · intro hz
      obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      obtain ⟨y', hy'A, hFy'⟩ := hqDec ξ hξ
      have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hy'A)
      have hInF : ZFSet.pair ξ y' ∈ f := by
        rw [← hvalτ, ← val_check hG.one_mem (x := ZFSet.pair ξ y')]
        exact (truth_mem hG (check_mem poset.one_mem hprM) hτM
          (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFy'⟩
      have hyEq : y = y' := (isFunction_of_isFunc hfFunc).2 ξ y y' hz hInF
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩, ξ, hξ, y, hy, rfl, hyEq ▸ hFy'⟩
    · intro hz
      obtain ⟨_, ξ, hξ, y, hy, rfl, hFy⟩ := ZFSet.mem_sep.mp hz
      have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hy)
      rw [← hvalτ, ← val_check hG.one_mem (x := ZFSet.pair ξ y)]
      exact (truth_mem hG (check_mem poset.one_mem hprM) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFy⟩
  exact hfg ▸ hgM

/-- The poset of initial segments preserves `ω₁`. -/
theorem sqPoset_aleph1In_eq (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sqPoset M.carrier) G) :
    aleph1In (M.extend (sqPoset M.carrier) hG).carrier = aleph1In M.carrier :=
  sigmaClosed_aleph1In_eq M (sqPoset M.carrier) sqPoset_isSigmaClosed hG

/-- The poset of initial segments preserves `ω₂`. -/
theorem sqPoset_aleph2In_eq (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sqPoset M.carrier) G) :
    aleph2In (M.extend (sqPoset M.carrier) hG).carrier = aleph2In M.carrier := by
  let poset := sqPoset M.carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have h1eq := sqPoset_aleph1In_eq M hG
  have hSub := subset_genericExtension poset hG.one_mem
  have h2Ord := isOrdinal_aleph2In (M := (M.extend poset hG).carrier)
  rcases ZFSet.IsOrdinal.mem_trichotomous h2Ord (isOrdinal_aleph2In (M := M.carrier)) with
    hlt | heq | hgt
  · exfalso
    obtain ⟨f, hfM, hfinj⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hlt
    have hno := not_hasInjectionIn_aleph2In_aleph1In (M := (M.extend poset hG).carrier)
    rw [h1eq] at hno
    exact hno ⟨f, hSub hfM, hfinj⟩
  · exact heq
  · exfalso
    have hinj := hasInjectionIn_of_mem_cardSuccIn (M := (M.extend poset hG).carrier)
      (aleph1In_mem (M := (M.extend poset hG).carrier)) hgt
    rw [h1eq] at hinj
    have h0 : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier := zero_mem_aleph2In
    obtain ⟨k, hkMG, hkSurj⟩ := hasSurjectionIn_of_hasInjectionIn
      (M := (M.extend poset hG).carrier) (hSub aleph2In_mem) (hSub aleph1In_mem) h0 hinj
    have hkM : k ∈ M.carrier :=
      sqPoset_no_new_funs M hG aleph2In_mem hkMG hkSurj.1
    exact not_hasInjectionIn_aleph2In_aleph1In (M := M.carrier)
      (hasInjectionIn_of_hasSurjectionIn aleph2In_mem aleph1In_mem ⟨k, hkM, hkSurj⟩)

end TopologyByExample.Forcing

end

end _Consolidated_018

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Generic
section _Consolidated_019

/-!
# The generic closure-free square sequence

The union of a generic filter on `sqPoset M` is a closure-free square sequence on `ω₂^M`, and
`ω₂^M` is still `ω₂` in the extension. Hence the generic extension of a countable transitive model
satisfies `SquareOmegaOneIn`, and there is a countable transitive model of it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Generic

theorem sqClause_mono {M M' : Set ZFSet.{u}} (hS : M ⊆ M') {C β : ZFSet.{u}}
    (h : SqClause M C β) : SqClause M' C β := by
  refine ⟨h.1, h.2.1, fun c hc => ?_, h.2.2.2⟩
  obtain ⟨f, hfM, hf⟩ := h.2.2.1 c hc
  exact ⟨f, hS hfM, hf⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of conditions whose top is at least `β` is in `M`. -/
theorem sqDense_set_mem {β : ZFSet.{u}} (hβ : β ∈ M) :
    ZFSet.sep (fun q => ∀ z ∈ M, TopRel M q z → β ⊆ z) (sqCondSet M) ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hD : Definable1 M (fun q => ∀ z ∈ M, TopRel M q z → β ⊆ z) :=
    (DefinablePred.all ((definablePred_topRel 1 0).imp
      ((Delta0Pred.subset hT hNe 0 1).spec hβ).toDefinable)).of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hD sqCondSet_mem

/-- The generic extension satisfies the closure-free square principle. -/
theorem squareOmegaOneIn_extend (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sqPoset M.carrier) G) :
    SquareOmegaOneIn (M.extend (sqPoset M.carrier) hG).carrier := by
  let poset := sqPoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have h2eq := sqPoset_aleph2In_eq M hG
  have hGc : ∀ p ∈ G, IsSqCond M.carrier p := fun p hp =>
    (mem_sqCondSet_iff.mp (hG.subset hp)).2
  let C := ZFSet.sUnion (genericSet poset G)
  have hCMG : C ∈ MG := TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset
    hG.toIsFilter)
  have hmemC : ∀ z, z ∈ C ↔ ∃ p ∈ G, z ∈ p := fun z => by
    rw [ZFSet.mem_sUnion]
    exact ⟨fun ⟨p, hp, hz⟩ => ⟨p, (mem_genericSet hG.subset).mp hp, hz⟩,
      fun ⟨p, hp, hz⟩ => ⟨p, (mem_genericSet hG.subset).mpr hp, hz⟩⟩
  have hsubC : ∀ p ∈ G, p ⊆ C := fun p hp z hz => (hmemC z).mpr ⟨p, hp, hz⟩
  -- `C` is a function
  have hCfun : IsFunction C := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
    · obtain ⟨p, hp, hz⟩ := (hmemC z).mp hz
      exact (hGc p hp).1.1 z hz
    · obtain ⟨p, hp, h₁⟩ := (hmemC _).mp h₁
      obtain ⟨q, hq, h₂⟩ := (hmemC _).mp h₂
      obtain ⟨r, hrP, hrp, hrq⟩ := hG.toIsFilter.compat hp hq
      have hr : IsSqCond M.carrier r := (mem_sqCondSet_iff.mp hrP).2
      rcases (hGc p hp).subset_or_subset (hGc q hq)
        (subset_of_sqPoset_le hrp) (subset_of_sqPoset_le hrq) hr.1 with h | h
      · exact (hGc q hq).1.2 a b₁ b₂ (h h₁) h₂
      · exact (hGc p hp).1.2 a b₁ b₂ h₁ (h h₂)
  -- every `β ∈ ω₂` lies in the domain of some condition of `G`
  have hexq : ∀ β ∈ aleph2In M.carrier, ∃ q ∈ G, β ∈ dom q := by
    intro β hβ
    have hβM : β ∈ M.carrier := TransitiveModel.trans aleph2In_mem hβ
    have hDM := sqDense_set_mem hβM
    have hdense : poset.IsDense (ZFSet.sep (fun q => ∀ z ∈ M.carrier, TopRel M.carrier q z →
        β ⊆ z) (sqCondSet M.carrier)) := by
      intro s hs
      obtain ⟨q, hq, hsq, hβq⟩ := sqPoset_dense_top β hβ s hs
      have hqc := mem_sqCondSet_iff.mp hq
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hq, fun z _ hz => ?_⟩, sqPoset_le_of_subset hq hs hsq⟩
      rw [(topRel_iff hqc.2).mp hz]
      exact hβq
    obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _ hDM hdense
    obtain ⟨hqP, hqt⟩ := ZFSet.mem_sep.mp hqD
    have hqc := mem_sqCondSet_iff.mp hqP
    refine ⟨q, hqG, ?_⟩
    rw [hqc.2.dom_eq]
    exact ord_mem_zfSucc_of_subset ((isOrdinal_aleph2In (M := M.carrier)).mem hβ)
      hqc.2.isOrdinal_top (hqt _ (TransitiveModel.trans aleph2In_mem hqc.2.top_mem)
        ((topRel_iff hqc.2).mpr rfl))
  have hdomC : ∀ β ∈ aleph2In M.carrier, β ∈ dom C := by
    intro β hβ
    obtain ⟨q, hqG, hβq⟩ := hexq β hβ
    obtain ⟨b, hb⟩ := mem_dom.mp hβq
    exact mem_dom.mpr ⟨b, hsubC q hqG hb⟩
  have hCsub : ∀ z ∈ C, ∃ a b, z = ZFSet.pair a b ∧ a ∈ aleph2In M.carrier ∧
      b ∈ TransitiveModel.powersetIn M.carrier (aleph2In M.carrier) := by
    intro z hz
    obtain ⟨p, hp, hzp⟩ := (hmemC z).mp hz
    have hpP := hG.subset hp
    have := (mem_sqCondSet_iff.mp hpP).2.subset_prod (mem_sqCondSet_iff.mp hpP).1 hzp
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp this
    exact ⟨a, b, rfl, ha, hb⟩
  have hCfunc : ZFSet.IsFunc (aleph2In MG) (TransitiveModel.powersetIn MG (aleph2In MG)) C := by
    rw [h2eq]
    refine ⟨fun z hz => ?_, fun a ha => ?_⟩
    · obtain ⟨a, b, rfl, ha, hb⟩ := hCsub z hz
      refine ZFSet.pair_mem_prod.mpr ⟨ha, ?_⟩
      obtain ⟨hbM, hbsub⟩ := (TransitiveModel.mem_powersetIn aleph2In_mem).mp hb
      exact (TransitiveModel.mem_powersetIn (hSub aleph2In_mem)).mpr ⟨hSub hbM, hbsub⟩
    · obtain ⟨b, hb⟩ := mem_dom.mp (hdomC a ha)
      exact ⟨b, hb, fun b' hb' => hCfun.2 a b' b hb' hb⟩
  -- the clauses
  refine ⟨C, hCMG, hCfunc, fun β hβ => ?_⟩
  rw [h2eq] at hβ
  obtain ⟨q, hqG, hβq⟩ := hexq β hβ
  have hqc := hGc q hqG
  have hqC : q ⊆ C := hsubC q hqG
  refine (sqClause_congr (fun μ hμ => ?_)).mp (sqClause_mono hSub (hqc.2.2 β hβq))
  exact (apply_eq_of_subset hqc.1 hCfun hqC (hqc.zfSucc_subset_dom hβq hμ)).symm

/-- There is a countable transitive model of the closure-free square principle. -/
theorem exists_ctm_squareOmegaOne : ∃ M : CTM.{0}, SquareOmegaOneIn M.carrier := by
  obtain ⟨M⟩ := exists_ctm.{0}
  have : TransitiveModel M.carrier := M.model
  obtain ⟨G, hG, _⟩ := exists_generic M (sqPoset M.carrier) (sqPoset M.carrier).one_mem_P
  exact ⟨M.extend (sqPoset M.carrier) hG, squareOmegaOneIn_extend M hG⟩

end Generic

end TopologyByExample.Forcing

end

end _Consolidated_019
