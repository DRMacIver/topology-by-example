/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.NoNewReals.Chain
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
public import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Chains of submodels in a generic extension

If a condition is generic for all members of a chain of countable elementary submodels, the
generic extensions of the members form a chain in the generic extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit

section Formula

/-- A witness inside `T` that `t` is a name. -/
private def NameIn (T : Set ZFSet.{u}) (P t : ZFSet.{u}) : Prop :=
  ∃ S ∈ T, IsNameSet P S ∧ t ∈ S

/-- The canonical name of a submodel, described inside `T`. -/
private def Canon (T : Set ZFSet.{u}) (P o N y : ZFSet.{u}) : Prop :=
  (∀ w ∈ y, ∃ t ∈ N, NameIn T P t ∧ w = ZFSet.pair t o) ∧
    ∀ t ∈ N, NameIn T P t → ZFSet.pair t o ∈ y

/-- The name of a set of submodels, described inside `T`. -/
private def CanonSet (T : Set ZFSet.{u}) (P o A Y : ZFSet.{u}) : Prop :=
  (∀ z ∈ Y, ∃ N ∈ A, ∃ y ∈ T, Canon T P o N y ∧ z = ZFSet.pair y o) ∧
    ∀ N ∈ A, ∃ y ∈ T, Canon T P o N y ∧ ZFSet.pair y o ∈ Y

private theorem pure_nameIn (p t : ℕ) :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ NameIn T (ρ p) (ρ t) :=
  .ex ((PureDelta0.ball 0 (.ball 0 (.bex 2 (.bex (p + 4)
    (.isPair 1 0 2))))).toPureFormula.and (PureDelta0.mem (t + 1) 0).toPureFormula)

private theorem pure_canon (p o n y : ℕ) :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ Canon T (ρ p) (ρ o) (ρ n) (ρ y) :=
  (PureFormula.ball y (.bex (n + 1) ((pure_nameIn (p + 2) 0).and
    (PureDelta0.isPair 0 (o + 2) 1).toPureFormula))).and
  (.ball n ((pure_nameIn (p + 1) 0).imp (PureDelta0.pair_mem 0 (o + 1) (y + 1)).toPureFormula))

private theorem pure_canonSet (p o a y : ℕ) :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ CanonSet T (ρ p) (ρ o) (ρ a) (ρ y) :=
  (PureFormula.ball y (.bex (a + 1) (.ex ((pure_canon (p + 3) (o + 3) 1 0).and
    (PureDelta0.isPair 0 (o + 3) 2).toPureFormula)))).and
  (.ball a (.ex ((pure_canon (p + 2) (o + 2) 1 0).and
    (PureDelta0.pair_mem 0 (o + 2) (y + 2)).toPureFormula)))

end Formula

section Name

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K A x : ZFSet.{u}} (P : ForcingPoset V)

private theorem nameIn_iff {T : Set ZFSet.{u}} (hT : ∀ t ∈ T, IsName P.P t →
    ∃ S ∈ T, IsNameSet P.P S ∧ t ∈ S) (hx : x ∈ T) : NameIn T P.P x ↔ IsName P.P x :=
  ⟨fun ⟨_, _, h, hx⟩ ↦ h.isName hx, hT x hx⟩

private theorem canon_iff {T : Set ZFSet.{u}} (hT : ∀ t ∈ T, IsName P.P t →
    ∃ S ∈ T, IsNameSet P.P S ∧ t ∈ S) (hK : ∀ t ∈ K, t ∈ T) :
    Canon T P.P P.one K x ↔ x = genericSubmodelName P K := by
  constructor
  · rintro ⟨h₁, h₂⟩
    ext w
    refine ⟨fun hw ↦ ?_, fun hw ↦ ?_⟩
    · obtain ⟨t, ht, hn, rfl⟩ := h₁ w hw
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_singleton.mpr rfl⟩, t, ht,
        (nameIn_iff P hT (hK t ht)).mp hn, rfl⟩
    · obtain ⟨-, t, ht, hn, rfl⟩ := ZFSet.mem_sep.mp hw
      exact h₂ t ht ((nameIn_iff P hT (hK t ht)).mpr hn)
  · rintro rfl
    refine ⟨fun w hw ↦ ?_, fun t ht hn ↦ ?_⟩
    · obtain ⟨-, t, ht, hn, rfl⟩ := ZFSet.mem_sep.mp hw
      exact ⟨t, ht, (nameIn_iff P hT (hK t ht)).mpr hn, rfl⟩
    · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_singleton.mpr rfl⟩, t, ht,
        (nameIn_iff P hT (hK t ht)).mp hn, rfl⟩

private theorem nameSet_hered (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (hw : ZFSet.omega.{u} ∈ θ) {t : ZFSet.{u}} (ht : t ∈ heredCardLtIn V θ)
    (hn : IsName P.P t) : ∃ S ∈ heredCardLtIn V θ, IsNameSet P.P S ∧ t ∈ S := by
  have hs := singleton_mem_heredCardLtIn hθ hr hw ht
  obtain ⟨hsV, κ, hκ, hi⟩ := (mem_heredCardLtIn hθ hr.1).mp hs
  have htc : tc (tc {t}) = tc {t} := (tc_subset_of_isTransitive (fun _ h ↦ h)
    (isTransitive_tc _)).antisymm (subset_tc _)
  have hc : tc {t} ∈ heredCardLtIn V θ :=
    (mem_heredCardLtIn hθ hr.1).mpr ⟨tc_mem hsV, κ, hκ, htc.symm ▸ hi⟩
  refine ⟨ZFSet.sep (IsName P.P) (tc {t}), subset_mem_heredCardLtIn_of_mem hθ hr.1
    (sep_mem_of_definable (definable1_isName P.P_mem) (tc_mem hsV)) hc ZFSet.sep_subset,
    fun x hx z hz ↦ ?_, ZFSet.mem_sep.mpr ⟨subset_tc _ (ZFSet.mem_singleton.mpr rfl), hn⟩⟩
  obtain ⟨hx, hnx⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨σ, p, rfl, hp, hσ⟩ := isName_iff.mp hnx z hz
  have h₁ := isTransitive_tc _ _ hx hz
  have h₂ := isTransitive_tc _ _ h₁ (ZFSet.mem_pair.mpr (.inl rfl))
  exact ⟨σ, ZFSet.mem_sep.mpr ⟨isTransitive_tc _ _ h₂ (ZFSet.mem_singleton.mpr rfl), hσ⟩,
    p, hp, rfl⟩

/-- A submodel which contains a countable set of submodels contains the name of the set of their
generic extensions. -/
theorem exists_canonSet (h : Model V θ K) (hP : P.P ∈ K) (ho : P.one ∈ K) (hA : A ∈ K)
    (hc : IsCountableIn V A) : ∃ Y ∈ K, ∀ z, z ∈ Y ↔
      ∃ N ∈ A, z = ZFSet.pair (genericSubmodelName P N) P.one := by
  have hH := heredCardLtIn_isTransitive h.mem h.regular.1
  have hTH : IsTransitiveClass {z | z ∈ heredCardLtIn V θ} := fun _ _ hu hv ↦ hH _ hu hv
  have hAV := h.trans hA
  have hTM (t) (_ : t ∈ V) (hn : IsName P.P t) : ∃ S ∈ V, IsNameSet P.P S ∧ t ∈ S := by
    obtain ⟨S, hS, h₁, h₂⟩ := IsName.exists_nameSet_mem P.P_mem ‹_› hn
    exact ⟨S, hS, h₂, h₁⟩
  have hd : Definable2 V fun N z ↦ ∃ y ∈ V, y = genericSubmodelName P N ∧
      z = ZFSet.pair y P.one := by
    obtain ⟨φ, hφ⟩ := PureFormula.ex ((pure_canon 3 4 1 0).and
      (PureDelta0.isPair 0 4 2).toPureFormula)
    have hl (i) : envOfList [P.P, P.one] i ∈ V := by
      rcases i with _ | _ | i
      exacts [P.P_mem, P.one_mem, by simpa [envOfList] using empty_mem V]
    refine ⟨φ.reindex fun | 0 => 0 | 1 => 2 | n + 2 => 2 * n + 1, envOfList [P.P, P.one], hl,
      fun ρ hρ ↦ ?_⟩
    rw [realize_reindex, hφ V TransitiveModel.trans _ fun i ↦ by
      rcases i with _ | _ | i
      · exact hρ 0
      · exact hρ 1
      · change interleave ρ (envOfList [P.P, P.one]) (2 * i + 1) ∈ V
        rw [interleave_odd]
        exact hl i]
    refine exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr ?_ Iff.rfl
    exact (canon_iff P hTM fun t ht ↦ TransitiveModel.trans (hρ 0) ht).symm
  obtain ⟨Y, hY, hYc, hYm⟩ := exists_countable_image hd hAV hc fun N hN ↦
    ⟨_, ⟨pair_mem (genericSubmodelName_mem P (TransitiveModel.trans hAV hN)) P.one_mem, _,
      genericSubmodelName_mem P (TransitiveModel.trans hAV hN), rfl, rfl⟩, by
        rintro _ ⟨-, _, -, rfl, rfl⟩; rfl⟩
  have hYm' (z) : z ∈ Y ↔ ∃ N ∈ A, z = ZFSet.pair (genericSubmodelName P N) P.one := by
    rw [hYm]
    constructor
    · rintro ⟨-, N, hN, _, -, rfl, rfl⟩
      exact ⟨N, hN, rfl⟩
    · rintro ⟨N, hN, rfl⟩
      have := genericSubmodelName_mem P (TransitiveModel.trans hAV hN)
      exact ⟨pair_mem this P.one_mem, N, hN, _, this, rfl, rfl⟩
  have hAH (N) (hN : N ∈ A) : N ∈ heredCardLtIn V θ := hH _ (h.hered hA) hN
  have hgH (N) (hN : N ∈ A) : genericSubmodelName P N ∈ heredCardLtIn V θ :=
    subset_mem_heredCardLtIn_of_mem h.mem h.regular.1
      (genericSubmodelName_mem P (TransitiveModel.trans hAV hN))
      (prod_mem_heredCardLtIn h.mem h.regular h.omega (hAH N hN)
        (singleton_mem_heredCardLtIn h.mem h.regular h.omega (h.hered ho))) ZFSet.sep_subset
  have hYH : Y ∈ heredCardLtIn V θ := by
    refine mem_heredCardLtIn_of_subset h.mem h.regular h.omega hY (fun z hz ↦ ?_)
      ⟨_, h.omega, hYc⟩
    obtain ⟨N, hN, rfl⟩ := (hYm' z).mp hz
    exact pair_mem_heredCardLtIn h.mem h.regular h.omega (hgH N hN) (h.hered ho)
  refine ⟨Y, ?_, hYm'⟩
  obtain ⟨φ, hφ⟩ := pure_canonSet 1 2 3 0
  have hl (i) : envOfList [P.P, P.one, A] i ∈ K := by
    rcases i with _ | _ | _ | i
    exacts [hP, ho, hA, by
      simpa [envOfList] using elemSubmodel_empty_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, hA⟩]
  refine elemSubmodel_mem_of_unique_def h.elem.2.2 (φ := φ) hl hYH fun x hx ↦ ?_
  rw [hφ _ hTH _ fun i ↦ by
    cases i with
    | zero => exact hx
    | succ i => exact h.hered (hl i)]
  have hcan {N y} (hN : N ∈ A) : Canon {z | z ∈ heredCardLtIn V θ} P.P P.one N y ↔
      y = genericSubmodelName P N :=
    canon_iff P (fun t ht hn ↦ nameSet_hered P h.mem h.regular h.omega ht hn)
      fun t ht ↦ hH _ (hAH N hN) ht
  change CanonSet _ P.P P.one A x ↔ x = Y
  constructor
  · rintro ⟨h₁, h₂⟩
    ext z
    rw [hYm']
    refine ⟨fun hz ↦ ?_, ?_⟩
    · obtain ⟨N, hN, y, -, hy, rfl⟩ := h₁ z hz
      exact ⟨N, hN, by rw [(hcan hN).mp hy]⟩
    · rintro ⟨N, hN, rfl⟩
      obtain ⟨y, -, hy, hz⟩ := h₂ N hN
      rwa [(hcan hN).mp hy] at hz
  · rintro rfl
    refine ⟨fun z hz ↦ ?_, fun N hN ↦ ⟨_, hgH N hN, (hcan hN).mpr rfl, (hYm' _).mpr ⟨N, hN, rfl⟩⟩⟩
    obtain ⟨N, hN, rfl⟩ := (hYm' z).mp hz
    exact ⟨N, hN, _, hgH N hN, (hcan hN).mpr rfl, rfl⟩

/-- The name of a member of a countable set of submodels belongs to every submodel containing
the set. -/
theorem genericSubmodelName_mem_model (h : Model V θ K) (hP : P.P ∈ K) (ho : P.one ∈ K)
    (hA : A ∈ K) (hc : IsCountableIn V A) {N : ZFSet.{u}} (hN : N ∈ A) :
    genericSubmodelName P N ∈ K := by
  have hNV := TransitiveModel.trans (h.trans hA) hN
  have hs : IsCountableIn V {N} :=
    isCountableIn_of_subset (singleton_mem hNV) (h.trans hA)
      (fun x hx ↦ by rwa [ZFSet.mem_singleton.mp hx]) hc
  obtain ⟨Y, hY, hm⟩ := exists_canonSet P h hP ho (A := {N})
    (h.finite_mem hP (Set.finite_singleton N |>.subset fun x hx ↦ ZFSet.mem_singleton.mp hx)
      fun z hz ↦ by rw [ZFSet.mem_singleton.mp hz]; exact h.countable_subset hA hc hN) hs
  have he : Y = {ZFSet.pair (genericSubmodelName P N) P.one} := by
    ext z
    rw [hm, ZFSet.mem_singleton]
    exact ⟨fun ⟨_, h, hz⟩ ↦ by rwa [ZFSet.mem_singleton.mp h] at hz,
      fun hz ↦ ⟨N, ZFSet.mem_singleton.mpr rfl, hz⟩⟩
  have := h.sUnion_mem hY
  rw [he, ZFSet.sUnion_singleton] at this
  exact (h.unpair this).1

end Name

section Extend

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {θ T A Y K N : ZFSet.{u}}

theorem val_canonSet (hG : IsGeneric P G) (hY : ∀ z, z ∈ Y ↔
    ∃ N ∈ A, z = ZFSet.pair (genericSubmodelName P N) P.one) (x : ZFSet.{u}) :
    x ∈ val G Y ↔ ∃ N ∈ A, x = genericSubmodel P N G := by
  rw [mem_val]
  constructor
  · rintro ⟨σ, p, hp, -, rfl⟩
    obtain ⟨N, hN, h⟩ := (hY _).mp hp
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h
    exact ⟨N, hN, rfl⟩
  · rintro ⟨N, hN, rfl⟩
    exact ⟨_, _, (hY _).mpr ⟨N, hN, rfl⟩, hG.one_mem, rfl⟩

theorem isName_canonSet (hY : ∀ z, z ∈ Y ↔
    ∃ N ∈ A, z = ZFSet.pair (genericSubmodelName P N) P.one) : IsName P.P Y :=
  isName_iff.mpr fun z hz ↦ by
    obtain ⟨N, -, rfl⟩ := (hY z).mp hz
    exact ⟨_, _, rfl, P.one_mem_P, isName_genericSubmodelName P N⟩

/-- The generic extension of a submodel, by a generic filter containing a condition generic for
the submodel, is a submodel in the generic extension. -/
theorem model_extend (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) (h : Model M.carrier θ N)
    (hP : P.P ∈ N) (hl : P.le ∈ N) (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    {q : ZFSet.{u}} (hq : IsNGenericIn M.carrier P N q) (hqG : q ∈ G) :
    Model (M.extend P hG).carrier θ (genericSubmodel P N G) :=
  ⟨subset_genericExtension P hG.one_mem h.mem,
    isRegularCardinalIn_of_mem_heredCardLtIn M P h.mem h.regular h.omega (h.hered hP) hG,
    h1 ▸ h.large,
    elemSubmodel_generic_extension M P h.mem h.regular h.omega hpow h.elem hP hl hq hG hqG⟩

/-- **Chains in generic extensions.** -/
theorem exists_chain_extend (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) (hT : IsChain M.carrier θ T)
    (hP : ∀ N ∈ T, P.P ∈ N) (hl : ∀ N ∈ T, P.le ∈ N) (ho : ∀ N ∈ T, P.one ∈ N)
    (hpow : ∀ N ∈ T, powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hq : ∀ N ∈ T, ∃ q ∈ G, IsNGenericIn M.carrier P N q) :
    ∃ T', IsChain (M.extend P hG).carrier θ T' ∧
      ∀ x, x ∈ T' ↔ ∃ N ∈ T, x = genericSubmodel P N G := by
  have hcI {N} (hN : N ∈ T) : IsCountableIn M.carrier (T ∩ N) :=
    isCountableIn_of_subset ((hT.model N hN).trans (hT.coherent N hN)) hT.mem
      (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hT.countable
  have hlift {N K} (hN : N ∈ T) (hK : K ∈ T) (hNK : N ∈ K) :
      genericSubmodel P N G ∈ genericSubmodel P K G :=
    (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨_, genericSubmodelName_mem_model P (hT.model K hK)
      (hP K hK) (ho K hK) (hT.coherent K hK) (hcI hK) (ZFSet.mem_inter.mpr ⟨hN, hNK⟩),
      isName_genericSubmodelName P N, rfl⟩
  obtain ⟨θ', K, hK, hKl⟩ := TreePoset.exists_model_list [P.P, P.one, T] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨P.P_mem, P.one_mem, hT.mem⟩)
  have hKP := hKl P.P (by simp)
  have hKo := hKl P.one (by simp)
  have hKT := hKl T (by simp)
  obtain ⟨Y, hY, hYm⟩ := exists_canonSet P hK hKP hKo hKT hT.countable
  have hv := val_canonSet hG hYm
  have hT' : val G Y ∈ (M.extend P hG).carrier := ⟨Y, hK.trans hY, isName_canonSet hYm, rfl⟩
  refine ⟨val G Y, ⟨hT', ?_, ?_, ?_, ?_⟩, hv⟩
  · refine isCountableIn_of_subset hT' (genericSubmodel_mem P hK.elem.1 hG) (fun x hx ↦ ?_)
      (genericSubmodel_isCountableIn P hK.elem.1 hK.elem.2.1 hG)
    obtain ⟨N, hN, rfl⟩ := (hv x).mp hx
    exact (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨_, genericSubmodelName_mem_model P hK hKP
      hKo hKT hT.countable hN, isName_genericSubmodelName P N, rfl⟩
  · intro x hx
    obtain ⟨N, hN, rfl⟩ := (hv x).mp hx
    obtain ⟨q, hqG, hq⟩ := hq N hN
    exact model_extend hG h1 (hT.model N hN) (hP N hN) (hl N hN) (hpow N hN) hq hqG
  · intro x hx y hy
    obtain ⟨N, hN, rfl⟩ := (hv x).mp hx
    obtain ⟨K, hK, rfl⟩ := (hv y).mp hy
    rcases hT.total N hN K hK with h | rfl | h
    exacts [.inl (hlift hN hK h), .inr (.inl rfl), .inr (.inr (hlift hK hN h))]
  · intro x hx
    obtain ⟨N, hN, rfl⟩ := (hv x).mp hx
    obtain ⟨Z, hZ, hZm⟩ := exists_canonSet P (hT.model N hN) (hP N hN) (ho N hN)
      (hT.coherent N hN) (hcI hN)
    refine (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨Z, hZ, isName_canonSet hZm, ?_⟩
    ext x
    rw [val_canonSet hG hZm, ZFSet.mem_inter, hv]
    constructor
    · rintro ⟨K, hK, rfl⟩
      obtain ⟨hK, hKN⟩ := ZFSet.mem_inter.mp hK
      exact ⟨⟨K, hK, rfl⟩, hlift hK hN hKN⟩
    · rintro ⟨⟨K, hK, rfl⟩, hKN⟩
      refine ⟨K, ZFSet.mem_inter.mpr ⟨hK, ?_⟩, rfl⟩
      rcases hT.total K hK N hN with h | rfl | h
      exacts [h, (ZFSet.mem_irrefl _ hKN).elim, (ZFSet.mem_asymm hKN (hlift hN hK h)).elim]

end Extend

end TopologyByExample.Forcing.NoNewReals
