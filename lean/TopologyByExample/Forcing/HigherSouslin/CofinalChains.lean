/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.LeftSeparated.Amalgamation
public import TopologyByExample.Forcing.LeftSeparated.Blocks
public import TopologyByExample.Forcing.LeftSeparated.Cellularity
public import TopologyByExample.Forcing.LeftSeparated.ChainCondition
public import TopologyByExample.Forcing.LeftSeparated.Closed
public import TopologyByExample.Forcing.LeftSeparated.CodeDefinable
public import TopologyByExample.Forcing.LeftSeparated.Codes
public import TopologyByExample.Forcing.LeftSeparated.FreshPoints
public import TopologyByExample.Forcing.LeftSeparated.GenericBase
public import TopologyByExample.Forcing.LeftSeparated.Isomorphism
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.LeftSeparated.Lindelof
public import TopologyByExample.Forcing.LeftSeparated.Model
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.LeftSeparated.Principles
public import TopologyByExample.Forcing.LeftSeparated.Reflection
public import TopologyByExample.Forcing.LeftSeparated.Sentences
public import TopologyByExample.Forcing.Preservation.GCHAleph2CC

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

/-- Under GCH, for every uncountable regular `κ`, a descending sequence of length below ω₂ with
strictly increasing tree heights has a common extension. -/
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
