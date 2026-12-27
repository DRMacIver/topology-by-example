/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels

/-!
# The `ℵ₂`-chain condition under CH

Let CH hold, and let every iterand of a countable support iteration of length `ω₂` be proper and
satisfy the isomorphism condition for countable elementary submodels. Then the iteration has the
`ℵ₂`-chain condition.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ChainConditions

/-! ### `ℵ₂`-Chain Condition Under `CH` via `ℵ₂`-p.i.c. (`csIter_hasAleph2CC_of_ch`) -/

/-- The isomorphism condition on the iterands. Let `h : N₁ ≅ N₂` be an `∈`-isomorphism between
countable elementary submodels of `H(θ)^M` which fixes `N₁ ∩ N₂` pointwise and maps `P_γ` and `le_γ`
to themselves. Let `K` be `P_γ`-generic, contain a condition which is both `(N₁, P_γ)`- and
`(N₂, P_γ)`-generic, and satisfy `u ∈ K ↔ h(u) ∈ K` on `N₁ ∩ P_γ`. Then
`val K (apply h τ) = val K τ` for every `P_γ`-name `τ ∈ N₁` whose value lies in `(Q_γ.eval hK).P`.
-/
def CSIterStageIsoFixed (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ) : Prop :=
  ∀ (γ : ZFSet.{u}) (hγκ : γ ∈ κ) (K : Set ZFSet.{u})
    (hK : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)) K)
    (θ N₁ N₂ h : ZFSet.{u}),
    θ ∈ M.carrier → IsRegularCardinalIn M.carrier θ → ZFSet.omega.{u} ∈ θ →
    TransitiveModel.powersetIn M.carrier (csIterP M spec γ) ∈ heredCardLtIn M.carrier θ →
    IsCountableElemSubmodel M.carrier N₁ (heredCardLtIn M.carrier θ) →
    IsCountableElemSubmodel M.carrier N₂ (heredCardLtIn M.carrier θ) →
    IsMemIso N₁ N₂ h →
    (∀ x ∈ N₁, x ∈ N₂ → apply h x = x) →
    csIterP M spec γ ∈ N₁ → csIterLe M spec γ ∈ N₁ →
    apply h (csIterP M spec γ) = csIterP M spec γ →
    apply h (csIterLe M spec γ) = csIterLe M spec γ →
    (∃ r ∈ K,
      IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)) N₁ r ∧
      IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)) N₂ r) →
    (∀ u ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)).P, u ∈ N₁ →
      (u ∈ K ↔ apply h u ∈ K)) →
    ∀ τ ∈ N₁, IsName (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)).P τ →
      val K τ ∈ ((csIterStageQ M spec hγκ).eval hK).P →
      val K (apply h τ) = val K τ

/-- An `∈`-isomorphism `h : N₁ ≅ N₂` between elementary submodels of `H(θ)^M` preserves function
application `apply f x` and domain/restriction on elements of `N₁`. -/
theorem isMemIso_apply_and_restrict {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N₁ N₂ h : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl₁ : IsCountableElemSubmodel M N₁ (heredCardLtIn M θ))
    (hEl₂ : IsCountableElemSubmodel M N₂ (heredCardLtIn M θ))
    (hIso : IsMemIso N₁ N₂ h) :
    (∀ f ∈ N₁, ∀ x ∈ N₁, ∀ y ∈ N₁,
      ZFSet.pair x y ∈ f ↔ ZFSet.pair (apply h x) (apply h y) ∈ apply h f) ∧
    (∀ p ∈ N₁, ∀ γ ∈ N₁,
      restrict p γ ∈ N₁ → restrict (apply h p) (apply h γ) ∈ N₂ →
      apply h (restrict p γ) = restrict (apply h p) (apply h γ)) := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hHTransC : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } :=
    fun _ _ ha hb => hHTrans _ ha hb
  have hAppMem : ∀ x ∈ N₁, apply h x ∈ N₂ := fun x hx => apply_mem_codomain hIso.1.1.1 hx
  have hPair : ∀ f ∈ N₁, ∀ x ∈ N₁, ∀ y ∈ N₁,
      ZFSet.pair x y ∈ f ↔ ZFSet.pair (apply h x) (apply h y) ∈ apply h f := by
    intro f hf x hx y hy
    obtain ⟨φP, _, hφP⟩ := PureDelta0.pair_mem 0 1 2
    let ρ : ℕ → ZFSet.{u} := fun | 0 => x | 1 => y | _ => f
    have hρ₁ : ∀ i, ρ i ∈ N₁ := fun | 0 => hx | 1 => hy | _ + 2 => hf
    have h1 := hEl₁.2.2.2 φP ρ hρ₁
    have h2 := hIso.realize_iff φP ρ hρ₁
    have h3 := hEl₂.2.2.2 φP (fun i => apply h (ρ i)) fun i => hAppMem _ (hρ₁ i)
    have hH1 := hφP { z | z ∈ heredCardLtIn M θ } hHTransC ρ fun i => hEl₁.2.2.1 (hρ₁ i)
    have hH2 := hφP { z | z ∈ heredCardLtIn M θ } hHTransC (fun i => apply h (ρ i))
      fun i => hEl₂.2.2.1 (hAppMem _ (hρ₁ i))
    exact hH1.symm.trans (h1.symm.trans (h2.trans (h3.trans hH2)))
  refine ⟨hPair, fun p hp γ hγ hR₁ hR₂ => ?_⟩
  obtain ⟨φR, _, hφR⟩ := (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
    (PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)))).and
    (PureDelta0.ball 1 ((PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)).imp (PureDelta0.mem 0 1)))
  let ρ : ℕ → ZFSet.{u} := fun | 0 => restrict p γ | 1 => p | _ => γ
  have hρ₁ : ∀ i, ρ i ∈ N₁ := fun | 0 => hR₁ | 1 => hp | _ + 2 => hγ
  have hH1 : Realize { z | z ∈ heredCardLtIn M θ } φR ρ := by
    rw [hφR { z | z ∈ heredCardLtIn M θ } hHTransC ρ fun i => hEl₁.2.2.1 (hρ₁ i)]
    exact ⟨fun z hz => let ⟨hzp, a, ha, b, hE⟩ := mem_restrict.mp hz; ⟨hzp, a, b, hE, ha⟩,
      fun z hzp ⟨a, b, hE, ha⟩ => mem_restrict.mpr ⟨hzp, a, ha, b, hE⟩⟩
  have hH2 : Realize { z | z ∈ heredCardLtIn M θ } φR (fun i => apply h (ρ i)) :=
    (hEl₂.2.2.2 φR _ fun i => hAppMem _ (hρ₁ i)).mp
      ((hIso.realize_iff φR ρ hρ₁).mp ((hEl₁.2.2.2 φR ρ hρ₁).mpr hH1))
  rw [hφR { z | z ∈ heredCardLtIn M θ } hHTransC _ fun i => hEl₂.2.2.1 (hAppMem _ (hρ₁ i))] at hH2
  ext z; rw [mem_restrict]
  exact ⟨fun hz => let ⟨hzp, a, b, hE, ha⟩ := hH2.1 z hz; ⟨hzp, a, ha, b, hE⟩,
    fun ⟨hzp, a, ha, b, hE⟩ => hH2.2 z hzp ⟨a, b, hE, ha⟩⟩

/-- If `x ∈ N ≺ H(θ)` (`x ∈ M`) has countable domain in `M`, then `dom x ⊆ N`. -/
theorem elemSubmodel_dom_subset {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N x : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ))
    (hxN : x ∈ N) (hxM : x ∈ M) (hDomCnt : IsCountableIn M (dom x)) :
    dom x ⊆ N := by
  have hHTransC : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } :=
    fun _ _ ha hb => heredCardLtIn_isTransitive hθM hθReg.1 _ ha hb
  have hDomH : dom x ∈ heredCardLtIn M θ := subset_mem_heredCardLtIn_of_mem hθM hθReg.1
    (dom_mem hxM) (sUnion_mem_heredCardLtIn hθM hθReg hWθ
      (sUnion_mem_heredCardLtIn hθM hθReg hWθ (hEl.2.2.1 hxN))) fun d hd => by
      obtain ⟨v, hdv⟩ := mem_dom.mp hd
      exact ZFSet.mem_sUnion.mpr ⟨{d}, ZFSet.mem_sUnion.mpr ⟨ZFSet.pair d v, hdv,
        ZFSet.mem_pair.mpr (Or.inl rfl)⟩, ZFSet.mem_singleton.mpr rfl⟩
  obtain ⟨φD, _, hφD⟩ := (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
    (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1))
  have hDomN : dom x ∈ N := elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φD) (ρ := fun _ => x)
    (fun _ => hxN) hDomH fun X hXH => by
    rw [hφD { z | z ∈ heredCardLtIn M θ } hHTransC _
      fun k => by cases k <;> [exact hXH; exact hEl.2.2.1 hxN]]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
      fun hEq => hEq ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
  exact fun _ hδ => elemSubmodel_countable_subset hθM hθReg hWθ hEl.2.2 hDomN hDomCnt hδ

/-- If `x, δ ∈ N ≺ H(θ)`, then `restrict x δ ∈ N`. -/
theorem elemSubmodel_restrict_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N x δ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ))
    (hxN : x ∈ N) (hδN : δ ∈ N) (hxM : x ∈ M) (hδM : δ ∈ M) :
    restrict x δ ∈ N := by
  have hHTransC : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } :=
    fun _ _ ha hb => heredCardLtIn_isTransitive hθM hθReg.1 _ ha hb
  have hRH : restrict x δ ∈ heredCardLtIn M θ := subset_mem_heredCardLtIn_of_mem
    hθM hθReg.1 (restrict_mem hxM hδM) (hEl.2.2.1 hxN) fun _ hz => (mem_restrict.mp hz).1
  obtain ⟨φR, _, hφR⟩ := (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
    (PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)))).and
    (PureDelta0.ball 1 ((PureDelta0.bex_pair 0 (PureDelta0.mem 1 5)).imp (PureDelta0.mem 0 1)))
  refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φR) (ρ := fun | 0 => x | _ => δ)
    (fun k => by cases k <;> [exact hxN; exact hδN]) hRH fun X hXH => ?_
  rw [hφR { z | z ∈ heredCardLtIn M θ } hHTransC _ fun k => by
    cases k with
    | zero => exact hXH
    | succ m => cases m <;> [exact hEl.2.2.1 hxN; exact hEl.2.2.1 hδN]]
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => by
      rw [mem_restrict]
      exact ⟨fun hz => let ⟨hzp, a', b', hE, ha'⟩ := h1 z hz; ⟨hzp, a', ha', b', hE⟩,
        fun ⟨hzp, a', ha', b', hE⟩ => h2 z hzp ⟨a', b', hE, ha'⟩⟩,
    fun hEq => hEq ▸ ⟨fun z hz => let ⟨hzp, a', ha', b', hE⟩ := mem_restrict.mp hz
      ⟨hzp, a', b', hE, ha'⟩, fun z hzp ⟨a', b', hE, ha'⟩ =>
        mem_restrict.mpr ⟨hzp, a', ha', b', hE⟩⟩⟩

/-- For `a ∈ N₁ ∩ P_γ` (`γ ∈ N₁ ∩ i`), `apply h a ∈ P_γ` has the same domain as `a` and commutes
with coordinate application and restriction. -/
theorem csIter_pic_dom_and_app {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))
    {θ N₁ N₂ h i j γ a : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPow2H : TransitiveModel.powersetIn M.carrier (csIterP M spec (aleph2In M.carrier)) ∈
      heredCardLtIn M.carrier θ)
    (hEl₁ : IsCountableElemSubmodel M.carrier N₁ (heredCardLtIn M.carrier θ))
    (hEl₂ : IsCountableElemSubmodel M.carrier N₂ (heredCardLtIn M.carrier θ))
    (hIso : IsMemIso N₁ N₂ h) (hFix : ∀ x ∈ N₁, x ∈ N₂ → apply h x = x)
    (hInitEq : ∀ x, (x ∈ N₁ ∧ x ∈ i) ↔ (x ∈ N₂ ∧ x ∈ j))
    (hP2N₁ : csIterP M spec (aleph2In M.carrier) ∈ N₁)
    (hLe2N₁ : csIterLe M spec (aleph2In M.carrier) ∈ N₁)
    (hP2N₂ : csIterP M spec (aleph2In M.carrier) ∈ N₂)
    (hLe2N₂ : csIterLe M spec (aleph2In M.carrier) ∈ N₂)
    (hi2 : i ∈ aleph2In M.carrier) (hj2 : j ∈ aleph2In M.carrier) (hij : i ∈ j)
    (hγN₁ : γ ∈ N₁) (hγi : γ ∈ i) (haN₁ : a ∈ N₁)
    (haP : a ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem _
      (isOrdinal_aleph2In.isTransitive _ hi2 hγi))).P) :
    let hγ2 := isOrdinal_aleph2In.isTransitive _ hi2 hγi
    let Pγ := csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ2)
    apply h a ∈ Pγ.P ∧ dom (apply h a) = dom a ∧
    (∀ δ ∈ dom a, δ ∈ N₁ ∧ δ ∈ γ ∧ apply a δ ∈ N₁ ∧
      apply (apply h a) δ = apply h (apply a δ) ∧
      restrict a δ ∈ N₁ ∧ apply h (restrict a δ) = restrict (apply h a) δ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h2In : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hAppMem : ∀ x ∈ N₁, apply h x ∈ N₂ := fun x hx => apply_mem_codomain hIso.1.1.1 hx
  obtain ⟨hIsoPair, hIsoRestr⟩ := isMemIso_apply_and_restrict hθM hθReg hEl₁ hEl₂ hIso
  have hγ2 := isOrdinal_aleph2In.isTransitive _ hi2 hγi
  have hγIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ2
  have hγN₂ : γ ∈ N₂ := ((hInitEq γ).mp ⟨hγN₁, hγi⟩).1
  obtain ⟨hPγN₁, _, _⟩ := csIter_reflect_stage spec hθM hθReg h2In hPow2H hEl₁ hP2N₁ hLe2N₁
    hγIn (isOrdinal_aleph2In.isTransitive _ hγ2) hγN₁
  obtain ⟨hPγN₂, _, _⟩ := csIter_reflect_stage spec hθM hθReg h2In hPow2H hEl₂ hP2N₂ hLe2N₂
    hγIn (isOrdinal_aleph2In.isTransitive _ hγ2) hγN₂
  have hPγFix : apply h (csIterP M spec γ) = csIterP M spec γ := hFix _ hPγN₁ hPγN₂
  have hhaP : apply h a ∈ (csIterPoset M spec hγIn).P := by
    change apply h a ∈ csIterP M spec γ; rw [← hPγFix]; exact (hIso.2 a haN₁ _ hPγN₁).mp haP
  have haS := (mem_csIterP spec hγIn).mp haP
  have hhaS := (mem_csIterP spec hγIn).mp hhaP
  have hDomEq : dom (apply h a) = dom a := by
    ext δ; constructor
    · intro hδ
      have hδN₂ : δ ∈ N₂ :=
        elemSubmodel_dom_subset hθM hθReg hWθ hEl₂ (hAppMem a haN₁) hhaS.1 hhaS.2.2.2.1 hδ
      have hδγ : δ ∈ γ := hhaS.2.2.1 hδ
      have hδj : δ ∈ j := (isOrdinal_aleph2In.mem hj2).isTransitive _ hij
        ((isOrdinal_aleph2In.mem hi2).isTransitive _ hγi hδγ)
      have hδN₁ : δ ∈ N₁ := ((hInitEq δ).mpr ⟨hδN₂, hδj⟩).1
      have hδFix : apply h δ = δ := hFix δ hδN₁ hδN₂
      have hvN₂ : apply (apply h a) δ ∈ N₂ :=
        elemSubmodel_apply_mem hθM hθReg hEl₂.2.2 (hAppMem a haN₁) hδN₂ hhaS.2.1 hδ
      obtain ⟨v, hvN₁, hvEq⟩ := hIso.1.2.2 _ hvN₂
      have hhv : apply h v = apply (apply h a) δ :=
        apply_eq_of_mem (isFunction_of_isFunc hIso.1.1.1) hvEq
      have hIn : ZFSet.pair δ v ∈ a := (hIsoPair a haN₁ δ hδN₁ v hvN₁).mpr
        (by rw [hδFix, hhv]; exact pair_apply_mem hhaS.2.1 hδ)
      exact mem_dom.mpr ⟨v, hIn⟩
    · intro hδ
      have hδN₁ : δ ∈ N₁ :=
        elemSubmodel_dom_subset hθM hθReg hWθ hEl₁ haN₁ haS.1 haS.2.2.2.1 hδ
      have hδγ : δ ∈ γ := haS.2.2.1 hδ
      have hδN₂ : δ ∈ N₂ :=
        ((hInitEq δ).mp ⟨hδN₁, (isOrdinal_aleph2In.mem hi2).isTransitive _ hγi hδγ⟩).1
      have hvN₁ : apply a δ ∈ N₁ := elemSubmodel_apply_mem hθM hθReg hEl₁.2.2 haN₁ hδN₁ haS.2.1 hδ
      have hIn : ZFSet.pair (apply h δ) (apply h (apply a δ)) ∈ apply h a :=
        (hIsoPair a haN₁ δ hδN₁ _ hvN₁).mp (pair_apply_mem haS.2.1 hδ)
      rw [hFix δ hδN₁ hδN₂] at hIn
      exact mem_dom.mpr ⟨apply h (apply a δ), hIn⟩
  refine ⟨hhaP, hDomEq, fun δ hδ => ?_⟩
  have hδN₁ : δ ∈ N₁ := elemSubmodel_dom_subset hθM hθReg hWθ hEl₁ haN₁ haS.1 haS.2.2.2.1 hδ
  have hδγ : δ ∈ γ := haS.2.2.1 hδ
  have hδi : δ ∈ i := (isOrdinal_aleph2In.mem hi2).isTransitive _ hγi hδγ
  have hδM : δ ∈ M.carrier := hTrans h2M (isOrdinal_aleph2In.isTransitive _ hi2 hδi)
  have hδN₂ : δ ∈ N₂ := ((hInitEq δ).mp ⟨hδN₁, hδi⟩).1
  have hvN₁ : apply a δ ∈ N₁ := elemSubmodel_apply_mem hθM hθReg hEl₁.2.2 haN₁ hδN₁ haS.2.1 hδ
  have hIn : ZFSet.pair δ (apply h (apply a δ)) ∈ apply h a := by
    have := (hIsoPair a haN₁ δ hδN₁ _ hvN₁).mp (pair_apply_mem haS.2.1 hδ)
    rwa [hFix δ hδN₁ hδN₂] at this
  have hAppEq : apply (apply h a) δ = apply h (apply a δ) := apply_eq_of_mem hhaS.2.1 hIn
  have hR₁ : restrict a δ ∈ N₁ := elemSubmodel_restrict_mem hθM hθReg hEl₁ haN₁ hδN₁ haS.1 hδM
  have hR₂ : restrict (apply h a) δ ∈ N₂ :=
    elemSubmodel_restrict_mem hθM hθReg hEl₂ (hAppMem a haN₁) hδN₂ hhaS.1 hδM
  have hREq : apply h (restrict a δ) = restrict (apply h a) δ := by
    have := hIsoRestr a haN₁ δ hδN₁ hR₁ (by rw [hFix δ hδN₁ hδN₂]; exact hR₂)
    rwa [hFix δ hδN₁ hδN₂] at this
  exact ⟨hδN₁, hδγ, hvN₁, hAppEq, hR₁, hREq⟩

/-- Let `h : N₁ ≅ N₂` fix `N₁ ∩ N₂` pointwise, let `N₁ ∩ i = N₂ ∩ j`, and let `r ∈ P_i` be
`(N₁, P_i)`-generic. Then for every `γ ∈ N₁ ∩ i` the condition `r|_γ` is `(N₂, P_γ)`-generic, and
for every `P_γ`-generic `K ∋ r|_γ`: `a ∈ K ↔ apply h a ∈ K` for every `a ∈ N₁ ∩ P_γ`, and
`val K (apply h τ) = val K τ` for every `P_γ`-name `τ ∈ N₁` with `val K τ ∈ (Q_γ.eval hK).P`. -/
theorem csIter_pic_iso_step {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))
    (hIsoFixed : CSIterStageIsoFixed M spec)
    {θ N₁ N₂ h i j r : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPow2H : TransitiveModel.powersetIn M.carrier (csIterP M spec (aleph2In M.carrier)) ∈
      heredCardLtIn M.carrier θ)
    (hEl₁ : IsCountableElemSubmodel M.carrier N₁ (heredCardLtIn M.carrier θ))
    (hEl₂ : IsCountableElemSubmodel M.carrier N₂ (heredCardLtIn M.carrier θ))
    (hIso : IsMemIso N₁ N₂ h) (hFix : ∀ x ∈ N₁, x ∈ N₂ → apply h x = x)
    (hInitEq : ∀ x, (x ∈ N₁ ∧ x ∈ i) ↔ (x ∈ N₂ ∧ x ∈ j))
    (hP2N₁ : csIterP M spec (aleph2In M.carrier) ∈ N₁)
    (hLe2N₁ : csIterLe M spec (aleph2In M.carrier) ∈ N₁)
    (hP2N₂ : csIterP M spec (aleph2In M.carrier) ∈ N₂)
    (hLe2N₂ : csIterLe M spec (aleph2In M.carrier) ∈ N₂)
    (hi2 : i ∈ aleph2In M.carrier) (hj2 : j ∈ aleph2In M.carrier) (hij : i ∈ j) (hiN₁ : i ∈ N₁)
    (hrGen : IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hi2)) N₁ r) :
    ∀ {γ : ZFSet.{u}}, γ ∈ N₁ → (hγi : γ ∈ i) →
      let hγ2 := isOrdinal_aleph2In.isTransitive _ hi2 hγi
      let hγIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ2
      let Pγ := csIterPoset M spec hγIn
      IsNGenericIn M.carrier Pγ N₂ (restrict r γ) ∧
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric Pγ K), restrict r γ ∈ K →
        (∀ a ∈ N₁, a ∈ Pγ.P → (a ∈ K ↔ apply h a ∈ K)) ∧
        (∀ τ ∈ N₁, IsName Pγ.P τ → val K τ ∈ ((csIterStageQ M spec hγ2).eval hK).P →
          val K (apply h τ) = val K τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h2In : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hiIn : i ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hi2
  have hHTransC : IsTransitiveClass { z | z ∈ heredCardLtIn M.carrier θ } :=
    fun _ _ ha hb => heredCardLtIn_isTransitive hθM hθReg.1 _ ha hb
  have hAppMem : ∀ x ∈ N₁, apply h x ∈ N₂ := fun x hx => apply_mem_codomain hIso.1.1.1 hx
  obtain ⟨hPiN₁, _, _⟩ := csIter_reflect_stage spec hθM hθReg h2In hPow2H hEl₁ hP2N₁ hLe2N₁
    hiIn (isOrdinal_aleph2In.isTransitive _ hi2) hiN₁
  intro γ
  induction hrk : γ.rank using WellFoundedLT.induction generalizing γ with
  | ind rk ih =>
    intro hγN₁ hγi
    have hγ2 := isOrdinal_aleph2In.isTransitive _ hi2 hγi
    have hγIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ2
    have hγSubi : γ ⊆ i := (isOrdinal_aleph2In.mem hi2).isTransitive γ hγi
    have hγN₂ : γ ∈ N₂ := ((hInitEq γ).mp ⟨hγN₁, hγi⟩).1
    obtain ⟨hPγN₁, hLeγN₁, hPowγH⟩ := csIter_reflect_stage spec hθM hθReg h2In hPow2H hEl₁ hP2N₁
      hLe2N₁ hγIn (isOrdinal_aleph2In.isTransitive _ hγ2) hγN₁
    obtain ⟨hPγN₂, hLeγN₂, _⟩ := csIter_reflect_stage spec hθM hθReg h2In hPow2H hEl₂ hP2N₂
      hLe2N₂ hγIn (isOrdinal_aleph2In.isTransitive _ hγ2) hγN₂
    have hPγFix : apply h (csIterP M spec γ) = csIterP M spec γ := hFix _ hPγN₁ hPγN₂
    have hLeγFix : apply h (csIterLe M spec γ) = csIterLe M spec γ := hFix _ hLeγN₁ hLeγN₂
    have hrγGen₁ : IsNGenericIn M.carrier (csIterPoset M spec hγIn) N₁ (restrict r γ) :=
      csIter_restrict_isNGeneric spec hθM hθReg hEl₁ hiIn hγIn hγSubi hPiN₁ hγN₁ hrGen.1 hrGen
    have hAgree : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (csIterPoset M spec hγIn) K),
        restrict r γ ∈ K → ∀ a ∈ N₁, a ∈ (csIterPoset M spec hγIn).P →
          (a ∈ K ↔ apply h a ∈ K) := by
      intro K hK hrγK a haN₁ haP
      obtain ⟨hhaP, hDomEq, hCoord⟩ := csIter_pic_dom_and_app spec hθM hθReg hWθ hPow2H hEl₁ hEl₂
        hIso hFix hInitEq hP2N₁ hLe2N₁ hP2N₂ hLe2N₂ hi2 hj2 hij hγN₁ hγi haN₁ haP
      constructor
      · intro haK
        obtain ⟨w, hwK, hwr, hwa⟩ := hK.directed hrγK haK
        have hwLeHa : (csIterPoset M spec hγIn).Le w (apply h a) := by
          refine (csIterPoset_le_iff spec hγIn).mpr ⟨hK.subset hwK, hhaP,
            hDomEq ▸ ((csIterPoset_le_iff spec hγIn).mp hwa).2.2.1, fun δ hδγ hδd => ?_⟩
          have hδda : δ ∈ dom a := hDomEq ▸ hδd
          obtain ⟨hδN₁, _, hvN₁, hAppEq, _, _⟩ := hCoord δ hδda
          have hδi : δ ∈ i := (isOrdinal_aleph2In.mem hi2).isTransitive _ hγi hδγ
          have hδ2 := isOrdinal_aleph2In.isTransitive _ hi2 hδi
          have hδIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hδ2
          let Pδ := csIterPoset M spec hδIn; let Qδ := csIterStageQ M spec hδ2
          have hδSubγ : δ ⊆ γ := (isOrdinal_aleph2In.mem hγ2).isTransitive δ hδγ
          have hwB := (((mem_csIterP spec hγIn).mp (hK.subset hwK)).2.2.2.2 δ hδγ
            (((csIterPoset_le_iff spec hγIn).mp hwa).2.2.1 hδda)).1
          have hhaB := (((mem_csIterP spec hγIn).mp hhaP).2.2.2.2 δ hδγ hδd).1
          have haB := (((mem_csIterP spec hγIn).mp haP).2.2.2.2 δ hδγ hδda).1
          refine (forcesMem_iff_forall_generic M Pδ
            (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2) (hTrans aleph2In_mem hδ2)
              (hTrans aleph2In_mem hγ2) (hK.subset hwK))
            (opairName_mem Pδ.one_mem (hTrans Qδ.B_mem hwB) (hTrans Qδ.B_mem hhaB)) Qδ.Q_le_mem
            (isName_opairName Pδ.one_mem_P (Qδ.B_names _ hwB) (Qδ.B_names _ hhaB))
            Qδ.Q_le_name).mpr fun K' hK' hwδK' => ?_
          rw [val_opairName hK'.one_mem, ← Qδ.eval_le hK', hAppEq]
          have hrδK' : restrict r δ ∈ K' := by
            have hR : restrict (restrict r γ) δ = restrict r δ := restrict_restrict_of_subset hδSubγ
            exact hR ▸ hK'.upward hwδK' (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2)
              (hTrans aleph2In_mem hδ2) (hTrans aleph2In_mem hγ2) hwr.mem_right)
              (csIter_le_restrict spec hδIn hγIn hwr)
          have haδK' : restrict a δ ∈ K' := hK'.upward hwδK'
            (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2) (hTrans aleph2In_mem hδ2)
              (hTrans aleph2In_mem hγ2) haP) (csIter_le_restrict spec hδIn hγIn hwa)
          have haδQP : val K' (apply a δ) ∈ (Qδ.eval hK').P := by
            rw [Qδ.eval_P hK']
            exact (truth_mem hK' (hTrans Qδ.B_mem haB) Qδ.Q_P_mem (Qδ.B_names _ haB)
              Qδ.Q_P_name).mpr ⟨restrict a δ, haδK',
                (((mem_csIterP spec hγIn).mp haP).2.2.2.2 δ hδγ hδda).2⟩
          have hIHδ := (ih δ.rank (hrk ▸ ZFSet.rank_lt_of_mem hδγ) rfl hδN₁ hδi).2 K' hK' hrδK'
          rw [hIHδ.2 (apply a δ) hvN₁ (Qδ.B_names _ haB) haδQP]
          have hLeWa := ((csIterPoset_le_iff spec hγIn).mp hwa).2.2.2 δ hδγ hδda
          change ZFSet.pair _ _ ∈ (Qδ.eval hK').le
          rw [Qδ.eval_le hK', ← val_opairName hK'.one_mem]
          exact (truth_mem hK' (opairName_mem Pδ.one_mem (hTrans Qδ.B_mem hwB)
            (hTrans Qδ.B_mem haB)) Qδ.Q_le_mem (isName_opairName Pδ.one_mem_P (Qδ.B_names _ hwB)
            (Qδ.B_names _ haB)) Qδ.Q_le_name).mpr ⟨restrict w δ, hwδK', hLeWa⟩
        exact hK.upward hwK hhaP hwLeHa
      · intro hhaK
        obtain ⟨w, hwK, hwr, hwha⟩ := hK.directed hrγK hhaK
        have hwLeA : (csIterPoset M spec hγIn).Le w a := by
          refine (csIterPoset_le_iff spec hγIn).mpr ⟨hK.subset hwK, haP,
            hDomEq ▸ ((csIterPoset_le_iff spec hγIn).mp hwha).2.2.1, fun δ hδγ hδda => ?_⟩
          have hδd : δ ∈ dom (apply h a) := hDomEq.symm ▸ hδda
          obtain ⟨hδN₁, _, hvN₁, hAppEq, hR₁, hREq⟩ := hCoord δ hδda
          have hδi : δ ∈ i := (isOrdinal_aleph2In.mem hi2).isTransitive _ hγi hδγ
          have hδ2 := isOrdinal_aleph2In.isTransitive _ hi2 hδi
          have hδIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hδ2
          let Pδ := csIterPoset M spec hδIn; let Qδ := csIterStageQ M spec hδ2
          have hδSubγ : δ ⊆ γ := (isOrdinal_aleph2In.mem hγ2).isTransitive δ hδγ
          have hwB := (((mem_csIterP spec hγIn).mp (hK.subset hwK)).2.2.2.2 δ hδγ
            (((csIterPoset_le_iff spec hγIn).mp hwha).2.2.1 hδd)).1
          have haB := (((mem_csIterP spec hγIn).mp haP).2.2.2.2 δ hδγ hδda).1
          have hhaB := (((mem_csIterP spec hγIn).mp hhaP).2.2.2.2 δ hδγ hδd).1
          refine (forcesMem_iff_forall_generic M Pδ
            (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2) (hTrans aleph2In_mem hδ2)
              (hTrans aleph2In_mem hγ2) (hK.subset hwK))
            (opairName_mem Pδ.one_mem (hTrans Qδ.B_mem hwB) (hTrans Qδ.B_mem haB)) Qδ.Q_le_mem
            (isName_opairName Pδ.one_mem_P (Qδ.B_names _ hwB) (Qδ.B_names _ haB))
            Qδ.Q_le_name).mpr fun K' hK' hwδK' => ?_
          rw [val_opairName hK'.one_mem, ← Qδ.eval_le hK']
          have hrδK' : restrict r δ ∈ K' := by
            have hR : restrict (restrict r γ) δ = restrict r δ := restrict_restrict_of_subset hδSubγ
            exact hR ▸ hK'.upward hwδK' (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2)
              (hTrans aleph2In_mem hδ2) (hTrans aleph2In_mem hγ2) hwr.mem_right)
              (csIter_le_restrict spec hδIn hγIn hwr)
          have hhaδK' : restrict (apply h a) δ ∈ K' := hK'.upward hwδK'
            (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2) (hTrans aleph2In_mem hδ2)
              (hTrans aleph2In_mem hγ2) hhaP) (csIter_le_restrict spec hδIn hγIn hwha)
          have hIHδ := (ih δ.rank (hrk ▸ ZFSet.rank_lt_of_mem hδγ) rfl hδN₁ hδi).2 K' hK' hrδK'
          have haδK' : restrict a δ ∈ K' := (hIHδ.1 (restrict a δ) hR₁
            (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hδ2) (hTrans aleph2In_mem hδ2)
              (hTrans aleph2In_mem hγ2) haP)).mpr (hREq.symm ▸ hhaδK')
          have haδQP : val K' (apply a δ) ∈ (Qδ.eval hK').P := by
            rw [Qδ.eval_P hK']
            exact (truth_mem hK' (hTrans Qδ.B_mem haB) Qδ.Q_P_mem (Qδ.B_names _ haB)
              Qδ.Q_P_name).mpr ⟨restrict a δ, haδK',
                (((mem_csIterP spec hγIn).mp haP).2.2.2.2 δ hδγ hδda).2⟩
          rw [← hIHδ.2 (apply a δ) hvN₁ (Qδ.B_names _ haB) haδQP, ← hAppEq]
          have hLeWha := ((csIterPoset_le_iff spec hγIn).mp hwha).2.2.2 δ hδγ hδd
          change ZFSet.pair _ _ ∈ (Qδ.eval hK').le
          rw [Qδ.eval_le hK', ← val_opairName hK'.one_mem]
          exact (truth_mem hK' (opairName_mem Pδ.one_mem (hTrans Qδ.B_mem hwB)
            (hTrans Qδ.B_mem hhaB)) Qδ.Q_le_mem (isName_opairName Pδ.one_mem_P (Qδ.B_names _ hwB)
            (Qδ.B_names _ hhaB)) Qδ.Q_le_name).mpr ⟨restrict w δ, hwδK', hLeWha⟩
        exact hK.upward hwK haP hwLeA
    -- Step 2: `restrict r γ` is `(N₂, P_γ)`-generic!
    have hrγGen₂ : IsNGenericIn M.carrier (csIterPoset M spec hγIn) N₂ (restrict r γ) := by
      refine ⟨hrγGen₁.1, fun D hDN₂ hDSub hDDense w hwr => ?_⟩
      obtain ⟨D', hD'N₁, hD'Eq⟩ := hIso.1.2.2 D hDN₂
      have hhD' : apply h D' = D := apply_eq_of_mem (isFunction_of_isFunc hIso.1.1.1) hD'Eq
      have hD'Dense : (csIterPoset M spec hγIn).IsDense D' ∧ D' ⊆ (csIterPoset M spec hγIn).P := by
        obtain ⟨φDn, _, hφDn⟩ := (PureDelta0.subset 0 1).and
          (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))
        let ρ : ℕ → ZFSet.{u} := fun | 0 => D' | 1 => csIterP M spec γ | _ => csIterLe M spec γ
        have hρ₁ : ∀ k, ρ k ∈ N₁ := fun | 0 => hD'N₁ | 1 => hPγN₁ | _ + 2 => hLeγN₁
        have hH2 : Realize { z | z ∈ heredCardLtIn M.carrier θ } φDn (fun k => apply h (ρ k)) := by
          rw [hφDn { z | z ∈ heredCardLtIn M.carrier θ } hHTransC _ fun k =>
            hEl₂.2.2.1 (hAppMem _ (hρ₁ k))]
          simp only [ρ, envCons_zero, envCons_succ, hhD', hPγFix, hLeγFix]
          exact ⟨hDSub, fun p hp => let ⟨d, hd, hdp⟩ := hDDense p hp; ⟨d, hd, hdp⟩⟩
        have hH1 : Realize { z | z ∈ heredCardLtIn M.carrier θ } φDn ρ :=
          (hEl₁.2.2.2 φDn ρ hρ₁).mp ((hIso.realize_iff φDn ρ hρ₁).mpr
            ((hEl₂.2.2.2 φDn _ fun k => hAppMem _ (hρ₁ k)).mpr hH2))
        rw [hφDn { z | z ∈ heredCardLtIn M.carrier θ } hHTransC ρ fun k => hEl₁.2.2.1 (hρ₁ k)]
          at hH1
        exact ⟨fun p hp => let ⟨d, hd, hdp⟩ := hH1.2 p hp; ⟨d, hd, hdp⟩, hH1.1⟩
      obtain ⟨a, haD'N₁, v₀, hv₀P, hv₀w, hv₀a⟩ := hrγGen₁.2 D' hD'N₁ hD'Dense.2 hD'Dense.1 w hwr
      obtain ⟨haD', haN₁⟩ := ZFSet.mem_inter.mp haD'N₁
      obtain ⟨K, hK, hv₀K⟩ := exists_generic M (csIterPoset M spec hγIn) hv₀P
      have hwK : w ∈ K := hK.upward hv₀K hwr.mem_left hv₀w
      have hrγK : restrict r γ ∈ K := hK.upward hwK hrγGen₁.1 hwr
      have haK : a ∈ K := hK.upward hv₀K (hD'Dense.2 haD') hv₀a
      have hhaK : apply h a ∈ K := (hAgree K hK hrγK a haN₁ (hD'Dense.2 haD')).mp haK
      have hhaD : apply h a ∈ D := hhD' ▸ (hIso.2 a haN₁ D' hD'N₁).mp haD'
      obtain ⟨v, hvK, hvw, hvha⟩ := hK.directed hwK hhaK
      exact ⟨apply h a, ZFSet.mem_inter.mpr ⟨hhaD, hAppMem a haN₁⟩, v, hK.subset hvK, hvw, hvha⟩
    -- Step 3: `CSIterStageIsoFixed` gives `val K (apply h τ) = val K τ`!
    refine ⟨hrγGen₂, fun K hK hrγK => ⟨hAgree K hK hrγK, fun τ hτN₁ hτName hτQP =>
      hIsoFixed γ hγ2 K hK θ N₁ N₂ h hθM hθReg hWθ hPowγH hEl₁ hEl₂ hIso hFix hPγN₁ hLeγN₁
        hPγFix hLeγFix ⟨restrict r γ, hrγK, hrγGen₁, hrγGen₂⟩
        (fun u huP huN₁ => hAgree K hK hrγK u huN₁ huP) τ hτN₁ hτName hτQP⟩⟩

/-- Let `CH` hold in `M`, and let every iterand of a countable support iteration of length `ω₂` be
forced to be proper (`CSIterAllProper`) and satisfy `CSIterStageIsoFixed`. Then
`csIterPoset M spec (mem_insert _ _)` has the `ℵ₂`-chain condition. -/
theorem csIter_hasAleph2CC_of_ch {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))
    (hCH : CHIn M.carrier) (hAllProp : CSIterAllProper M spec)
    (hIsoFixed : CSIterStageIsoFixed M spec) :
    HasKappaCC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)) (aleph2In M.carrier) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h2In : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P2 := csIterPoset M spec h2In
  intro A hAM hAAnti
  by_contra hNo
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_of_not_exists_lt_card h2M isCardinalIn_aleph2In hAM hNo
  -- Pick regular `θ ∈ M` with `ω ∈ θ` and `{P2.P, P2.le, 𝒫(P2.P), e, ω₂} ⊆ H(θ)^M`.
  let PowP2 := TransitiveModel.powersetIn M.carrier P2.P
  let Sbig : ZFSet.{u} := {P2.P, P2.le, PowP2, e, aleph2In M.carrier}
  have hSbigM : Sbig ∈ M.carrier := TransitiveModel.insert_mem P2.P_mem
    (TransitiveModel.insert_mem P2.le_mem (TransitiveModel.insert_mem
      (TransitiveModel.powersetIn_mem P2.P_mem) (TransitiveModel.upair_mem heM h2M)))
  obtain ⟨θ, hθM, hθReg, h1θ, hSbigH⟩ := exists_regular_uncountable_cardinal_with hSbigM
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive _ h1θ (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hP2H : P2.P ∈ heredCardLtIn M.carrier θ := hHTrans _ hSbigH (ZFSet.mem_insert _ _)
  have hLe2H : P2.le ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hSbigH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hPow2H : PowP2 ∈ heredCardLtIn M.carrier θ :=
    hHTrans _ hSbigH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
  have heH : e ∈ heredCardLtIn M.carrier θ := hHTrans _ hSbigH (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_pair.mpr (Or.inl rfl)))))
  have h2H : aleph2In M.carrier ∈ heredCardLtIn M.carrier θ := hHTrans _ hSbigH
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_pair.mpr (Or.inr rfl)))))
  let S₀ : ZFSet.{u} := {P2.P, P2.le, e, aleph2In M.carrier}
  have hS₀M : S₀ ∈ M.carrier := TransitiveModel.insert_mem P2.P_mem
    (TransitiveModel.insert_mem P2.le_mem (TransitiveModel.upair_mem heM h2M))
  have hS₀H : S₀ ⊆ heredCardLtIn M.carrier θ := fun x hx => by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx1
    · exact hP2H
    · rcases ZFSet.mem_insert_iff.mp hx1 with rfl | hx2
      · exact hLe2H
      · rcases ZFSet.mem_pair.mp hx2 with rfl | rfl
        · exact heH
        · exact h2H
  have hS₀Cnt : IsCountableIn M.carrier S₀ := isCountableIn_insert P2.P_mem
    (TransitiveModel.insert_mem P2.le_mem (TransitiveModel.upair_mem heM h2M))
    (isCountableIn_insert P2.le_mem (TransitiveModel.upair_mem heM h2M)
      (isCountableIn_upair heM h2M))
  obtain ⟨i, hi2, j, hj2, hij, N₁, _, N₂, _, h, _, hEl₁, hEl₂, hS₀N₁, hS₀N₂, hiN₁, hjN₂,
    hIso, hhi, hFix, hInitEq, hN₁Sub⟩ := exists_isomorphic_submodels_of_ch hCH hθM
    hS₀M hS₀H hS₀Cnt ⟨P2.P, ZFSet.mem_insert _ _⟩ (fun _ hx => hHTrans _ h2H hx)
  have hP2N₁ : P2.P ∈ N₁ := hS₀N₁ (ZFSet.mem_insert _ _)
  have hLe2N₁ : P2.le ∈ N₁ := hS₀N₁ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have heN₁ : e ∈ N₁ := hS₀N₁ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_pair.mpr (Or.inl rfl))))
  have hP2N₂ : P2.P ∈ N₂ := hS₀N₂ (ZFSet.mem_insert _ _)
  have hLe2N₂ : P2.le ∈ N₂ := hS₀N₂ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have heN₂ : e ∈ N₂ := hS₀N₂ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_pair.mpr (Or.inl rfl))))
  -- `p₁ := apply e i ∈ N₁`, `p₂ := apply e j ∈ N₂`, `apply h p₁ = p₂`!
  let p₁ := apply e i; let p₂ := apply e j
  have hp₁A : p₁ ∈ A := apply_mem_codomain heInj.1 hi2
  have hp₂A : p₂ ∈ A := apply_mem_codomain heInj.1 hj2
  have hp₁P : p₁ ∈ P2.P := hAAnti.1 hp₁A; have hp₂P : p₂ ∈ P2.P := hAAnti.1 hp₂A
  have hp₁N₁ : p₁ ∈ N₁ := elemSubmodel_apply_mem hθM hθReg hEl₁.2.2 heN₁ hiN₁
    (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hi2)
  have hp₂N₂ : p₂ ∈ N₂ := elemSubmodel_apply_mem hθM hθReg hEl₂.2.2 heN₂ hjN₂
    (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hj2)
  obtain ⟨hIsoPair, _⟩ := isMemIso_apply_and_restrict hθM hθReg hEl₁ hEl₂ hIso
  have hhp₁ : apply h p₁ = p₂ := by
    have hIn : ZFSet.pair j (apply h p₁) ∈ e := by
      have := (hIsoPair e heN₁ i hiN₁ p₁ hp₁N₁).mp
        (pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hi2))
      rwa [hhi, hFix e heN₁ heN₂] at this
    exact (isFunction_of_isFunc heInj.1).2 j (apply h p₁) p₂ hIn
      (pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hj2))
  -- Pick `(N₁, P_i)`-generic `r ≤_i restrict p₁ i` using `csIter_isProper_of_shelahIH`!
  have hiIn : i ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hi2
  let Pi := csIterPoset M spec hiIn
  obtain ⟨hPiN₁, hLeiN₁, hPowiH⟩ := csIter_reflect_stage spec hθM hθReg h2In hPow2H hEl₁ hP2N₁
    hLe2N₁ hiIn (isOrdinal_aleph2In.isTransitive _ hi2) hiN₁
  have hPiProp : IsProperIn M.carrier Pi :=
    csIter_isProper_of_shelahIH spec hiIn (csIter_shelah_extension spec hAllProp hiIn)
  have hp₁iP : restrict p₁ i ∈ Pi.P := csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hi2)
    (hTrans h2M hi2) h2M hp₁P
  have hp₁iN₁ : restrict p₁ i ∈ N₁ := elemSubmodel_restrict_mem hθM hθReg hEl₁ hp₁N₁ hiN₁
    ((mem_csIterP spec h2In).mp hp₁P).1 (hTrans h2M hi2)
  obtain ⟨r, _, hrLe₁, hrGen⟩ := hPiProp θ hθM hθReg h1θ hPowiH N₁ hEl₁ hPiN₁ hLeiN₁ _ hp₁iP hp₁iN₁
  have hPic := fun {γ : ZFSet.{u}} (hγN₁ : γ ∈ N₁) (hγi : γ ∈ i) =>
    csIter_pic_iso_step spec hIsoFixed hθM hθReg hWθ hPow2H hEl₁ hEl₂ hIso hFix hInitEq
      hP2N₁ hLe2N₁ hP2N₂ hLe2N₂ hi2 hj2 hij hiN₁ hrGen hγN₁ hγi
  -- Show `r ≤_i restrict p₂ i`!
  have hp₂iP : restrict p₂ i ∈ Pi.P := csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hi2)
    (hTrans h2M hi2) h2M hp₂P
  have hDom2Sub1 : dom (restrict p₂ i) ⊆ dom (restrict p₁ i) := fun γ hγ => by
    obtain ⟨v, hv⟩ := mem_dom.mp hγ
    obtain ⟨hvp₂, x, hxi, y, hEq⟩ := mem_restrict.mp hv
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hp₂S := (mem_csIterP spec h2In).mp hp₂P
    have hγN₂ : γ ∈ N₂ :=
      elemSubmodel_dom_subset hθM hθReg hWθ hEl₂ hp₂N₂ hp₂S.1 hp₂S.2.2.2.1 (mem_dom.mpr ⟨v, hvp₂⟩)
    have hγN₁ : γ ∈ N₁ :=
      ((hInitEq γ).mpr ⟨hγN₂, (isOrdinal_aleph2In.mem hj2).isTransitive _ hij hxi⟩).1
    have hvN₂ : v ∈ N₂ := by
      have hvEq : v = apply p₂ γ := (apply_eq_of_mem hp₂S.2.1 hvp₂).symm
      rw [hvEq]
      exact elemSubmodel_apply_mem hθM hθReg hEl₂.2.2 hp₂N₂ hγN₂ hp₂S.2.1 (mem_dom.mpr ⟨v, hvp₂⟩)
    obtain ⟨u, huN₁, huEq⟩ := hIso.1.2.2 v hvN₂
    have hhu : apply h u = v := apply_eq_of_mem (isFunction_of_isFunc hIso.1.1.1) huEq
    have hIn : ZFSet.pair γ u ∈ p₁ := (hIsoPair p₁ hp₁N₁ γ hγN₁ u huN₁).mpr
      (by rw [hFix γ hγN₁ hγN₂, hhu, hhp₁]; exact hvp₂)
    exact mem_dom.mpr ⟨u, mem_restrict.mpr ⟨hIn, γ, hxi, u, rfl⟩⟩
  have hrLe₂ : Pi.Le r (restrict p₂ i) := by
    refine (csIterPoset_le_iff spec hiIn).mpr ⟨hrLe₁.mem_left, hp₂iP,
      fun γ hγ => ((csIterPoset_le_iff spec hiIn).mp hrLe₁).2.2.1 (hDom2Sub1 hγ),
      fun γ hγi hγd₂ => ?_⟩
    have hγd₁ : γ ∈ dom (restrict p₁ i) := hDom2Sub1 hγd₂
    have hγ2 := isOrdinal_aleph2In.isTransitive _ hi2 hγi
    have hγIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ2
    have hγSubi : γ ⊆ i := (isOrdinal_aleph2In.mem hi2).isTransitive γ hγi
    let Pγ := csIterPoset M spec hγIn; let Qγ := csIterStageQ M spec hγ2
    have hp₁S := (mem_csIterP spec h2In).mp hp₁P
    have hγN₁ : γ ∈ N₁ := elemSubmodel_dom_subset hθM hθReg hWθ hEl₁ hp₁N₁ hp₁S.1 hp₁S.2.2.2.1 (by
      obtain ⟨u, hu⟩ := mem_dom.mp hγd₁; exact mem_dom.mpr ⟨u, (mem_restrict.mp hu).1⟩)
    have hγN₂ : γ ∈ N₂ := ((hInitEq γ).mp ⟨hγN₁, hγi⟩).1
    have hrB := (((mem_csIterP spec hiIn).mp hrLe₁.mem_left).2.2.2.2 γ hγi
      (((csIterPoset_le_iff spec hiIn).mp hrLe₁).2.2.1 hγd₁)).1
    have hp₁B := (((mem_csIterP spec hiIn).mp hp₁iP).2.2.2.2 γ hγi hγd₁).1
    have hp₂B := (((mem_csIterP spec hiIn).mp hp₂iP).2.2.2.2 γ hγi hγd₂).1
    have hAppEq : apply (restrict p₂ i) γ = apply h (apply (restrict p₁ i) γ) := by
      have hp₁Pair :=
        (mem_restrict.mp (pair_apply_mem ((mem_csIterP spec hiIn).mp hp₁iP).2.1 hγd₁)).1
      have hvN₁ : apply (restrict p₁ i) γ ∈ N₁ := by
        have hEq : apply p₁ γ = apply (restrict p₁ i) γ :=
          apply_eq_of_mem ((mem_csIterP spec h2In).mp hp₁P).2.1 hp₁Pair
        rw [← hEq]
        exact elemSubmodel_apply_mem hθM hθReg hEl₁.2.2 hp₁N₁ hγN₁
          ((mem_csIterP spec h2In).mp hp₁P).2.1 (mem_dom.mpr ⟨_, hp₁Pair⟩)
      have hIn2 : ZFSet.pair γ (apply h (apply (restrict p₁ i) γ)) ∈ p₂ := by
        have := (hIsoPair p₁ hp₁N₁ γ hγN₁ _ hvN₁).mp hp₁Pair
        rwa [hFix γ hγN₁ hγN₂, hhp₁] at this
      exact apply_eq_of_mem ((mem_csIterP spec hiIn).mp hp₂iP).2.1
        (mem_restrict.mpr ⟨hIn2, γ, hγi, _, rfl⟩)
    have hv₁N₁ : apply (restrict p₁ i) γ ∈ N₁ := by
      have hp₁Pair :=
        (mem_restrict.mp (pair_apply_mem ((mem_csIterP spec hiIn).mp hp₁iP).2.1 hγd₁)).1
      have hEq : apply p₁ γ = apply (restrict p₁ i) γ :=
        apply_eq_of_mem ((mem_csIterP spec h2In).mp hp₁P).2.1 hp₁Pair
      rw [← hEq]
      exact elemSubmodel_apply_mem hθM hθReg hEl₁.2.2 hp₁N₁ hγN₁
        ((mem_csIterP spec h2In).mp hp₁P).2.1 (mem_dom.mpr ⟨_, hp₁Pair⟩)
    refine (forcesMem_iff_forall_generic M Pγ
      (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hγ2) (hTrans h2M hγ2) (hTrans h2M hi2)
        hrLe₁.mem_left)
      (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hrB) (hTrans Qγ.B_mem hp₂B)) Qγ.Q_le_mem
      (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hrB) (Qγ.B_names _ hp₂B))
      Qγ.Q_le_name).mpr fun K hK hrγK => ?_
    rw [val_opairName hK.one_mem, ← Qγ.eval_le hK, hAppEq]
    have hp₁γK : restrict (restrict p₁ i) γ ∈ K := hK.upward hrγK
      (csIterP_restrict_mem spec (isOrdinal_aleph2In.mem hγ2) (hTrans h2M hγ2) (hTrans h2M hi2)
        hp₁iP) (csIter_le_restrict spec hγIn hiIn hrLe₁)
    have hp₁QP : val K (apply (restrict p₁ i) γ) ∈ (Qγ.eval hK).P := by
      rw [Qγ.eval_P hK]
      exact (truth_mem hK (hTrans Qγ.B_mem hp₁B) Qγ.Q_P_mem (Qγ.B_names _ hp₁B) Qγ.Q_P_name).mpr
        ⟨restrict (restrict p₁ i) γ, hp₁γK,
          (((mem_csIterP spec hiIn).mp hp₁iP).2.2.2.2 γ hγi hγd₁).2⟩
    rw [(hPic hγN₁ hγi).2 K hK hrγK |>.2 _ hv₁N₁ (Qγ.B_names _ hp₁B) hp₁QP]
    have hLe1 := ((csIterPoset_le_iff spec hiIn).mp hrLe₁).2.2.2 γ hγi hγd₁
    change ZFSet.pair _ _ ∈ (Qγ.eval hK).le
    rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
    exact (truth_mem hK (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hrB) (hTrans Qγ.B_mem hp₁B))
      Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hrB) (Qγ.B_names _ hp₁B))
      Qγ.Q_le_name).mpr ⟨restrict r γ, hrγK, hLe1⟩
  -- `dom p₁` and `dom p₂` are disjoint above `i`!
  have hDisj : ∀ γ ∈ dom p₁, γ ∈ dom p₂ → γ ∈ i := fun γ hγ1 hγ2 => by
    have hp₁S := (mem_csIterP spec h2In).mp hp₁P
    have hp₂S := (mem_csIterP spec h2In).mp hp₂P
    have hγN₁ : γ ∈ N₁ := elemSubmodel_dom_subset hθM hθReg hWθ hEl₁ hp₁N₁ hp₁S.1 hp₁S.2.2.2.1 hγ1
    have hγN₂ : γ ∈ N₂ := elemSubmodel_dom_subset hθM hθReg hWθ hEl₂ hp₂N₂ hp₂S.1 hp₂S.2.2.2.1 hγ2
    have hγj : γ ∈ j := hN₁Sub γ hγN₁ (hp₁S.2.2.1 hγ1)
    exact ((hInitEq γ).mpr ⟨hγN₂, hγj⟩).2
  obtain ⟨u, huP, hu1, hu2⟩ :=
    csIter_disjoint_merge spec hiIn hp₁P hp₂P hrLe₁.mem_left hrLe₁ hrLe₂ hDisj
  have hpNe : p₁ ≠ p₂ := fun hEq => ZFSet.mem_irrefl j
    (by
      have hiEq : i = j := heInj.2 i hi2 j hj2 p₂ hp₂A
        (hEq ▸ pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hi2))
        (pair_apply_mem (isFunction_of_isFunc heInj.1) (dom_eq_of_isFunc heInj.1 ▸ hj2))
      exact hiEq ▸ hij)
  exact hAAnti.2 p₁ hp₁A p₂ hp₂A hpNe ⟨u, huP, hu1, hu2⟩

end ChainConditions

end TopologyByExample.Forcing
