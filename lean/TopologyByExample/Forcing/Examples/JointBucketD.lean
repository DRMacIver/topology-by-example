/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Examples.BucketDGCH
public import TopologyByExample.Forcing.Examples.HigherSouslinGCH
import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.LargeCardinals.Supercompact

/-!
# Joint Preservation of Bucket D Witnesses under Higher Souslin Forcing

Extracted from `Forcing.Layer023`–`Layer026` so unrelated forcing layers do not wait on
`HigherSouslinGCH` or `BucketDGCH`.

This file was refactored by Antigravity (Google's AI model) working under the
direction of David R. MacIver.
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

-- Source: TopologyByExample.Forcing.Examples.JointIteration
section _Consolidated_002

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
end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.JointChain
section _Consolidated_003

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
end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.JointDecision
section _Consolidated_004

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
