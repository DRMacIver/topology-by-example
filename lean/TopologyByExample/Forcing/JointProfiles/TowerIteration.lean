/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.FixedSuccessor
public import TopologyByExample.Forcing.JointProfiles.TowerRows
import all TopologyByExample.Forcing.LaverHitting.Successor
import all TopologyByExample.Forcing.Iteration.CountableSupport
import all TopologyByExample.Forcing.SouslinFree.Countable.Family
import all TopologyByExample.Forcing.SouslinFree.Countable.Preserved
import all TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Iterations keep towers

A countable support iteration of proper posets keeps a tower free of infinite pseudointersections,
if each iterand does so. The tower may appear at an intermediate stage.

Let `N` be a countable elementary submodel, let `d` be its trace on `ω₁`, and let `y` be the set of
the tower at the place `d`. The complement of `y` meets all infinite sets in the generic extension
of `N` at the stage where the tower appears. The preservation theorem for one set of natural numbers
keeps this property up to the last stage, where a pseudointersection of the tower in the extension
of `N` would be almost contained in `y`.

The argument for successor stages and for the induction follows the files on the preservation of one
set in `ProperPreservation`, which adapt the proof for the hitting sets of the Laver model written
by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace RowHitting.At

open IndexedRows
open ProperPreservation (RowPreservingAt)

section Coordinate

open Successor TransitiveModel PPointLimit

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
  {θ N q T H E c : ZFSet.{u}}

/-- Above a generic prefix hitting N, choose the next coordinate to
retain genericity and hit the quotient tables. -/
private theorem coordinate_name (h : Model M.carrier θ N)
    (hp : powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (ha : twoStepP M P Q ∈ N) (hb : twoStepLe M P Q ∈ N)
    (hpN : P.P ∈ N) (hlN : P.le ∈ N) (hoN : P.one ∈ N) (hcN : c ∈ N) (hcn : IsName P.P c)
    (hq : IsNGenericIn M.carrier P N q)
    (hh : H ∈ M.carrier) (hhn : IsName P.P H) (ho : P.one = ∅)
    (hE : E ∈ N) (hfull : Full ZFSet.omega P E)
    (hsub : ∀ c m i, ZFSet.pair c (ZFSet.pair m i) ∈ E → c ∈ P.P)
    (hit : HitAt ZFSet.omega M P N E H q)
    (ht : T ∈ N) (htn : IsName P.P T) (hproper : IsProperIn M.carrier P)
    (heval : ∀ G (hg : IsGeneric P G) e, Evaluates G E e →
      RowPreservingAt (M.extend P hg).carrier (Q.eval hg) e (val G c) (val G H)) :
    ∃ ε, (∀ K, IsGeneric P K → ∀ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
      ZFSet.pair m i ∈ val K ε ↔ ∃ c ∈ K, ZFSet.pair c (ZFSet.pair m i) ∈ E) ∧
      ∃ S, ZFSet.pair q S ∈ twoStepP M P Q ∧
      IsNGenericIn M.carrier (twoStepPoset M P Q) N (ZFSet.pair q S) ∧
      ∀ G (hg : IsGeneric P G), q ∈ G →
        Good ZFSet.omega (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G H)
          (val G ε) := by
  have hω := elemSubmodel_omega_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, hE⟩
  obtain ⟨ε, hεN, hεn, hv⟩ := row_name h hpN ho hω hE hsub
  have hε (G) (hg : IsGeneric P G) := (hv G hg).2
  obtain ⟨A, haM, han, hinj, -, haN, hmem, hav⟩ :=
    twoStep_canonical_QP_name M P Q h.mem h.regular h.omega h.elem ha
  obtain ⟨L, -, -, hln, hl, hlv⟩ :=
    twoStep_canonical_Qle_name M P Q h.mem h.regular h.omega h.elem hb hoN P.one_mem_P
      P.le_one hmem hav
  have hpH := h.elem.2.2.1 hpN
  have hpow := twoStep_powerset_P_mem_heredCardLtIn M P Q h.mem h.regular h.omega hpH hp
  have hs (G) (hg : IsGeneric P G) (hqg : q ∈ G) :
      ∃ y, Good ZFSet.omega (Q.eval hg) (genericSubmodel P N G) y (val G T) (val G H)
        (val G ε) := by
    let V := (M.extend P hg).carrier
    have : TransitiveModel V := (M.extend P hg).model
    have he := elemSubmodel_generic_extension M P h.mem h.regular h.omega hpow h.elem
      hpN hlN hq hg hqg
    have hθ : θ ∈ V := subset_genericExtension P hg.one_mem h.mem
    have hr := isRegularCardinalIn_of_mem_heredCardLtIn M P h.mem h.regular h.omega hpH hg
    have hc : (Q.eval hg).P ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨A, haN, han, hav G hg⟩
    have hd : (Q.eval hg).le ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨L, hl, hln, hlv G hg⟩
    have h1 : aleph1In V ∈ θ := by
      rw [proper_preserves_aleph1 M P hproper hg]
      exact h.large
    have hpowQ := twoStep_powerset_Q_mem_heredCardLtIn M P Q h.mem h.regular h.omega hp haM han
      hinj hmem hg hr (he.2.2.1 hc) (hav G hg)
    have hhm : val G H ∈ V := ⟨_, hh, hhn, rfl⟩
    have heG : val G ε ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, hεN, hεn, rfl⟩
    have hcG : val G c ∈ genericSubmodel P N G :=
      (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, hcN, hcn, rfl⟩
    have hrows : MeetsSet (val G ε) ZFSet.omega := by
      refine ⟨fun _ hx ↦ hx, fun m hm ↦ ?_⟩
      obtain ⟨i, hi, hc'⟩ := hfull.meets omega_mem (h.trans hE) hg hm
      exact ⟨i, hi, (hε G hg m hm i hi).mpr hc'⟩
    have hhg (W) (hW : W ∈ genericSubmodel P N G) (hm : MeetsSet (val G ε) W) :
        ∃ i ∈ W, i ∈ val G H := by
      refine hit G hg hqg W hW ⟨hm.1, fun m hm' ↦ ?_⟩
      obtain ⟨i, hi, he'⟩ := hm.2 m hm'
      exact ⟨i, hi, (hε G hg m hm' i (hm.1 hi)).mp he'⟩
    have main {t : ZFSet.{u}} (htG : t ∈ genericSubmodel P N G) (htQ : t ∈ (Q.eval hg).P) :=
      heval G hg _ (hv G hg) hθ hr h1 hpowQ he hc hd heG hcG hrows hhg htG htQ
    by_cases hv : val G T ∈ (Q.eval hg).P
    · have htG : val G T ∈ genericSubmodel P N G :=
        (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, ht, htn, rfl⟩
      obtain ⟨y, hy, hygen, hyhit⟩ := main htG hv
      exact ⟨y, hygen, fun _ ↦ hy, hyhit⟩
    have htr := heredCardLtIn_isTransitive hθ hr.1
    obtain ⟨t, htN, htQ⟩ := elemSubmodel_witness he.2.2 (φ := .mem 0 1)
      (ρ := fun _ ↦ (Q.eval hg).P) (fun _ ↦ hc)
      ⟨(Q.eval hg).one, htr _ (he.2.2.1 hc) (Q.eval hg).one_mem_P, (Q.eval hg).one_mem_P⟩
    obtain ⟨y, -, hygen, hyhit⟩ := main htN htQ
    exact ⟨y, hygen, fun e ↦ (hv e).elim, hyhit⟩
  obtain ⟨S, hS, hf, hg⟩ := mix M P Q omega_mem h.elem.1 (h.trans ht) htn hh hhn (h.trans hεN) hεn
    hq.1 hs
  have hpair : ZFSet.pair q S ∈ twoStepP M P Q := mem_twoStepP.mpr ⟨hq.1, hS, hf⟩
  exact ⟨ε, hε, S, hpair, twoStep_isNGeneric_of_forced M P Q h.mem h.regular h.omega hp h.elem
    hpN hlN hpair hq (fun G hG hqG ↦ (hg G hG hqG).1), hg⟩

end Coordinate

section Successor

open TransitiveModel PPointLimit Successor
open LaverHitting (name_later predecessor prescribed)
open LaverHitting.Successor (stage steps)

/-- A master condition extends through a successor stage whose iterand is
row preserving, with conditional comparison for the continuation. -/
private theorem extension_succ_name {M : CTM.{u}} {κ γ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hproper : CSIterAllProper M spec) (hγ : γ ∈ κ)
    (hγ1 : insert γ γ ∈ κ)
    {E c τ : ZFSet.{u}}
    (hc : IsName (stage spec hγ).P τ → IsName (stage spec hγ).P c)
    (hrow : ∀ K (hK : IsGeneric (stage spec hγ) K) e, Evaluates K E e →
      RowPreservingAt (M.extend _ hK).carrier ((csIterStageQ M spec hγ).eval hK) e (val K c)
        (val K τ))
    (ih : ExtendsAt M spec E c τ (ZFSet.mem_insert_of_mem _ hγ)) :
    ExtendsAt M spec E c τ (ZFSet.mem_insert_of_mem _ hγ1) := by
  intro θ N β q p hθ hr hw hpow hel hA hL hcN hβ hsub hbn hE hq hqg hh hn hhit hpn hp
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have hs := ZFSet.mem_insert_of_mem κ hγ1
  have h : Model M.carrier θ N := ⟨hθ, hr, hw, hel⟩
  by_cases he : β = insert γ γ
  · subst β
    exact ⟨q, ⟨res_self hq, hqg, fun _ _ _ hle ↦ by rwa [res_self hp] at hle⟩, hhit⟩
  have hbg : β ⊆ γ := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp (hsub hx) with rfl | hxg
    · apply False.elim
      apply he
      ext z
      refine ⟨fun hz ↦ hsub hz, fun hz ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact hx
      exact (csIter_isOrdinal spec hβ).isTransitive _ hx hz'
    exact hxg
  have hgn := predecessor h (csIter_reflect_ord spec hθ hr h.omega hel hs hA)
  have hgs : γ ⊆ insert γ γ := fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx
  obtain ⟨ha, hl, hw'⟩ := csIter_reflect_stage spec hθ hr hs hpow hel hA hL hi hgs hgn
  obtain ⟨hb, hb', hw''⟩ := csIter_reflect_twoStep spec hθ hr h.omega hs hpow hel hA hL
    (ZFSet.mem_insert γ γ) hgn
  obtain ⟨r, hm, hhit'⟩ := ih hθ hr hw hw' hel ha hl hcN hβ hbg hbn hE hq hqg hh hn hhit
    (h.restrict_mem hpn hgn) (res_mem hi hp)
  obtain ⟨T, ht, htn, hte⟩ := prescribed spec hγ hs h hgn hpn hp
  have ho : (stage spec hγ).one ∈ N :=
    elemSubmodel_empty_mem hθ hr h.omega hel.2.2 ⟨_, ha⟩
  have hn' : IsName (stage spec hγ).P τ := name_later hbg hn
  have hE' := hE.later hi hbg
  obtain ⟨ε, hε, S, hpair, hgen, hgood⟩ := coordinate_name (csIterStageQ M spec hγ) h hw'' hb
    hb' ha hl ho hcN (hc hn') hm.2.1 hh hn' rfl hE'.mem hE'.full hE'.sub hhit' ht htn
    (csIter_isProper_of_shelahIH spec hi (csIter_shelah_extension spec hproper hi)) hrow
  exact ⟨_, master spec hγ hs h hgn hb hβ hbg hp hm hte hpair hgen hgood,
    hit spec hγ hs h hpow hgn hA hL hb hh hn' hE' hε hpair hgood⟩

/-- Master conditions extend up to a stage if they do so at all successor stages below it. -/
private theorem extension_below {M : CTM.{u}} {κ E c τ δ : ZFSet.{u}} (S : CSIterSpec M κ)
    (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hsucc : ∀ γ (hγ : γ ∈ κ), γ ∈ δ →
      ExtendsAt M S E c τ (ZFSet.mem_insert_of_mem _ hγ) →
      ExtendsAt M S E c τ (ZFSet.mem_insert_of_mem _ (hlim γ hγ))) :
    ∀ {α : ZFSet.{u}} (hα : α ∈ insert κ κ), α ⊆ δ → ExtendsAt M S E c τ hα := by
  intro α
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    intro hα hαδ
    have ha := csIter_isOrdinal S hα
    change ExtendsAt M S E c τ hα
    rcases Classical.em (∀ γ ∈ α, insert γ γ ∈ α) with h | h
    · refine extension_limit (S := S) (hβ := hα) h (fun ζ hδ hd ↦ ?_)
      exact ih ζ.rank (hrk ▸ ZFSet.rank_lt_of_mem hd) rfl hδ
        fun _ h ↦ hαδ (ha.isTransitive.mem_trans h hd)
    push Not at h
    obtain ⟨γ, hg, hnot⟩ := h
    have heq : α = insert γ γ := by
      rcases (ZFSet.isOrdinal_succ (ha.mem hg)).mem_trichotomous ha with h | h | h
      · exact (hnot h).elim
      · exact h.symm
      rcases ZFSet.mem_insert_iff.mp h with hEq | hlt
      · exact (ZFSet.mem_irrefl α (hEq ▸ hg)).elim
      exact (ZFSet.mem_irrefl α (ha.isTransitive.mem_trans hlt hg)).elim
    subst α
    have hγ := csIter_subset_kappa S hα hg
    change ExtendsAt M S E c τ (ZFSet.mem_insert_of_mem _ (hlim γ hγ))
    exact hsucc γ hγ (hαδ hg)
      (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hg) rfl
      (ZFSet.mem_insert_of_mem _ hγ) 
      fun _ h ↦ hαδ (ZFSet.mem_insert_of_mem _ h))

end Successor

end RowHitting.At

open TransitiveModel RowHitting ProperPreservation PPointLimit PartitionForcing
open LaverHitting (exists_parameters name_later)
open LaverHitting.Successor (stage)

section Formulas

variable {U : Set ZFSet.{u}} {T w ω : ZFSet.{u}}

/-- Towers which are free in `U`, as a formula over `U`. -/
private def FreeTower (U : Set ZFSet.{u}) (ω w T : ZFSet.{u}) : Prop :=
  ((∀ ξ ∈ U, ∀ x ∈ U, ZFSet.pair ξ x ∈ T → ξ ∈ w ∧ x ⊆ ω ∧ ∀ n ∈ ω, ∃ k ∈ x, n ∈ k) ∧
    (∀ ξ ∈ w, ∃ x ∈ U, ZFSet.pair ξ x ∈ T) ∧
    ∀ ξ ∈ U, ∀ η ∈ U, ∀ x ∈ U, ∀ y ∈ U, ZFSet.pair ξ x ∈ T → ZFSet.pair η y ∈ T →
      (ξ ∈ η ∨ ¬ ξ ∈ η ∧ ξ ⊆ η ∧ η ⊆ ξ) → ∃ n ∈ ω, ∀ k ∈ y, n ∈ k → k ∈ x) ∧
  ∀ A ∈ U, (A ⊆ ω ∧ ∀ n ∈ ω, ∃ k ∈ A, n ∈ k) → ∃ ξ ∈ U, ∃ x ∈ U, ZFSet.pair ξ x ∈ T ∧
    ¬ ∃ n ∈ ω, ∀ k ∈ A, n ∈ k → k ∈ x

private theorem pure_freeTower : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦
    FreeTower U (ρ 3) (ρ 4) (ρ 0) := by
  unfold FreeTower
  open CanjarIteration in pure_terms

private theorem mem_of_pair (hU : ∀ x ∈ U, ∀ y ∈ x, y ∈ U) (hT : T ∈ U) {ξ x : ZFSet.{u}}
    (h : ZFSet.pair ξ x ∈ T) : ξ ∈ U ∧ x ∈ U := by
  have h2 := hU _ (hU _ hT _ h) _ (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨hU _ h2 _ (ZFSet.mem_pair.mpr (.inl rfl)), hU _ h2 _ (ZFSet.mem_pair.mpr (.inr rfl))⟩

private theorem freeTower_iff (hU : ∀ x ∈ U, ∀ y ∈ x, y ∈ U) (hT : T ∈ U) :
    FreeTower U ZFSet.omega w T ↔ IsTowerOn w T ∧ FreeIn U T := by
  have hp {ξ x : ZFSet.{u}} (h : ZFSet.pair ξ x ∈ T) := mem_of_pair hU hT h
  refine ⟨fun ⟨⟨h1, h2, h3⟩, h4⟩ ↦ ⟨⟨fun ξ x h ↦ h1 ξ (hp h).1 x (hp h).2 h, fun ξ hξ ↦ ?_,
    fun ξ η x y h h' hξ ↦ h3 ξ (hp h).1 η (hp h').1 x (hp h).2 y (hp h').2 h h' ?_⟩,
    fun A hA hi ↦ ?_⟩, fun ⟨⟨h1, h2, h3⟩, h4⟩ ↦ ⟨⟨fun ξ _ x _ h ↦ h1 ξ x h, fun ξ hξ ↦ ?_,
      fun ξ _ η _ x _ y _ h h' hξ ↦ h3 ξ η x y h h' ?_⟩, fun A hA hi ↦ ?_⟩⟩
  · obtain ⟨x, -, h⟩ := h2 ξ hξ
    exact ⟨x, h⟩
  · rcases hξ with h | rfl
    · exact .inl h
    · exact .inr ⟨ZFSet.mem_irrefl _, fun _ h ↦ h, fun _ h ↦ h⟩
  · obtain ⟨ξ, -, x, -, h⟩ := h4 A hA hi
    exact ⟨ξ, x, h⟩
  · obtain ⟨x, h⟩ := h2 ξ hξ
    exact ⟨x, (hp h).2, h⟩
  · exact hξ.imp id fun h ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ h.2.1 hz, fun hz ↦ h.2.2 hz⟩
  · obtain ⟨ξ, x, h, h'⟩ := h4 A hA hi
    exact ⟨ξ, (hp h).1, x, (hp h).2, h, h'⟩

/-- The set `A` is an infinite pseudointersection of `T`, as a formula. -/
private def Below (U : Set ZFSet.{u}) (ω T A : ZFSet.{u}) : Prop :=
  (A ⊆ ω ∧ ∀ n ∈ ω, ∃ k ∈ A, n ∈ k) ∧ ∀ ξ ∈ U, ∀ x ∈ U, ZFSet.pair ξ x ∈ T →
    ∃ n ∈ ω, ∀ k ∈ A, n ∈ k → k ∈ x

private theorem pure_below : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦
    Below U (ρ 3) (ρ 0) (ρ 1) := by
  unfold Below
  open CanjarIteration in pure_terms

/-- The set `H` is the complement of a set at the place `d` of the tower, as a formula. -/
private def Complement (U : Set ZFSet.{u}) (ω d T H : ZFSet.{u}) : Prop :=
  ∃ y ∈ U, ZFSet.pair d y ∈ T ∧ H ⊆ ω ∧ ∀ i ∈ ω, ((i ∈ H → ¬ i ∈ y) ∧ (¬ i ∈ y → i ∈ H))

private theorem pure_complement : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦
    Complement U (ρ 3) (ρ 4) (ρ 0) (ρ 1) := by
  unfold Complement
  open CanjarIteration in pure_terms

private theorem Complement.exists_eq {d H : ZFSet.{u}} (h : Complement U ZFSet.omega d T H) :
    ∃ y, ZFSet.pair d y ∈ T ∧ H = ZFSet.omega \ y := by
  obtain ⟨y, -, hy, hH, h⟩ := h
  exact ⟨y, hy, ZFSet.ext fun i ↦ ⟨fun hi ↦ ZFSet.mem_sdiff.mpr ⟨hH hi, (h i (hH hi)).1 hi⟩,
    fun hi ↦ (h i (ZFSet.mem_sdiff.mp hi).1).2 (ZFSet.mem_sdiff.mp hi).2⟩⟩

end Formulas

variable {M : CTM.{u}} {κ a α : ZFSet.{u}} {S : CSIterSpec M κ}

/-- A condition can be strengthened to have the last stage in its support. -/
private theorem exists_mem_dom (ha : a ∈ κ) (hb : insert a a ∈ insert κ κ) {q : ZFSet.{u}}
    (hq : q ∈ (P S hb).P) : ∃ r, (P S hb).Le r q ∧ a ∈ dom r := by
  by_cases h : a ∈ dom q
  · exact ⟨q, .refl hq, h⟩
  have hi := ZFSet.mem_insert_of_mem κ ha
  let Q := csIterStageQ M S ha
  have hr := res_mem hi hq
  have hqr : restrict q a = q := by
    have h' := (mem_csIterP S hb).mp hq
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ ?_⟩
    obtain ⟨c, v, rfl⟩ := h'.2.1.1 z hz
    refine mem_restrict.mpr ⟨hz, c, ?_, v, rfl⟩
    have hc := mem_dom.mpr ⟨v, hz⟩
    rcases ZFSet.mem_insert_iff.mp (h'.2.2.1 hc) with rfl | hca
    · exact (h hc).elim
    · exact hca
  have ht : ZFSet.pair q Q.qOne ∈ twoStepP M (P S hi) Q := by
    rw [hqr] at hr
    refine mem_twoStepP.mpr ⟨hr, Q.Q_one_mem_B, (forcesMem_iff_forall_generic M _ hr Q.Q_one_mem
      Q.Q_P_mem Q.Q_one_name Q.Q_P_name).mpr fun K hK _ ↦ ?_⟩
    rw [← Q.eval_one hK, ← Q.eval_P hK]
    exact (Q.eval hK).one_mem_P
  obtain ⟨hp, hpr, -⟩ := csIter_succ_insert S ha hb ht
  have hle := csIter_le_restrict_self S hi hb (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hp
  rw [hpr] at hle
  exact ⟨_, hle, mem_dom.mpr ⟨_, ZFSet.mem_insert _ _⟩⟩

/-- The part of the name `ν` below the condition `p`. -/
private noncomputable def nameBelow {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
    (p ν : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun s r ↦ ZFSet.pair r p ∈ P.le ∧
    ∃ t ∈ P.P, ZFSet.pair s t ∈ ν ∧ ZFSet.pair r t ∈ P.le) (dom ν) P.P

section NameBelow

variable {P : ForcingPoset M.carrier} {p ν s r : ZFSet.{u}}

private theorem pair_mem_nameBelow : ZFSet.pair s r ∈ nameBelow P p ν ↔
    P.Le r p ∧ ∃ t, ZFSet.pair s t ∈ ν ∧ P.Le r t := by
  refine Filling.pair_mem_pairSep.trans ⟨fun ⟨_, _, h, t, _, h', h''⟩ ↦ ⟨h, t, h', h''⟩,
    fun ⟨h, t, h', h''⟩ ↦ ⟨mem_dom.mpr ⟨t, h'⟩, h.mem_left, h, t, h''.mem_right, h', h''⟩⟩

private theorem nameBelow_mem (hp : p ∈ M.carrier) (hν : ν ∈ M.carrier) :
    nameBelow P p ν ∈ M.carrier := by
  have hP := P.P_mem
  have hl := P.le_mem
  exact pairSep_mem (by zfdef) (dom_mem hν) hP

private theorem isName_nameBelow (hn : IsName P.P ν) : IsName P.P (nameBelow P p ν) := by
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨s, hs, r, hr, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  obtain ⟨t, ht⟩ := mem_dom.mp hs
  obtain ⟨s', t', he, -, hs'⟩ := isName_iff.mp hn _ ht
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨s, r, rfl, hr, hs'⟩

private theorem val_nameBelow {K : Set ZFSet.{u}} (hK : IsGeneric P K)
    (hp : p ∈ K) : val K (nameBelow P p ν) = val K ν := by
  ext x
  rw [mem_val, mem_val]
  constructor
  · rintro ⟨s, r, hsr, hr, rfl⟩
    obtain ⟨-, t, hst, hrt⟩ := pair_mem_nameBelow.mp hsr
    exact ⟨s, t, hst, hK.upward hr hrt.mem_right hrt, rfl⟩
  · rintro ⟨s, t, hst, ht, rfl⟩
    obtain ⟨r, hr, hrp, hrt⟩ := hK.directed hp ht
    exact ⟨s, r, pair_mem_nameBelow.mpr ⟨hrp, t, hst, hrt⟩, hr, rfl⟩

end NameBelow

/-- **Iterations keep towers.** Suppose that all iterands of a countable support iteration are
proper and add no infinite pseudointersection to a tower which is free. Then a tower which is free
at a successor stage is free at all later stages. -/
theorem freeIn_iterate (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hstep : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      ∀ T ∈ (M.extend _ hK).carrier, IsTowerOn (aleph1In (M.extend _ hK).carrier) T →
        FreeIn (M.extend _ hK).carrier T →
        ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
          FreeIn ((M.extend _ hK).extend _ hH).carrier T)
    (ha : a ∈ κ) (hb : insert a a ∈ insert κ κ) :
    ∀ {α : ZFSet.{u}} (hα : α ∈ insert κ κ) (hbα : insert a a ⊆ α) {G : Set ZFSet.{u}}
      (hG : IsGeneric (csIterPoset M S hα) G) {T : ZFSet.{u}},
      T ∈ (M.extend _ (csIter_generic_restrict S hb hα hbα hG)).carrier →
      IsTowerOn (aleph1In M.carrier) T →
      FreeIn (M.extend _ (csIter_generic_restrict S hb hα hbα hG)).carrier T →
      FreeIn (M.extend _ hG).carrier T := by
  intro α
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
  intro hα hbα G hG T hT htow hfree
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  let P := csIterPoset M S hb
  let Q := csIterPoset M S hα
  let e := tailRows.{u}
  have hE : constTable e ∈ M.carrier := prod_mem (singleton_mem (empty_mem _)) tailRows_mem
  have hpre := csIter_generic_restrict S hb hα hbα hG
  have hprop {γ : ZFSet.{u}} (hγ : γ ∈ insert κ κ) :=
    csIter_isProper_of_shelahIH S hγ (csIter_shelah_extension S hproper hγ)
  obtain ⟨σ, hσ, hnσ, rfl⟩ := hT
  -- A condition forces that `σ` is a free tower at the first stage.
  obtain ⟨p₀, hp₀, hgood⟩ := localize (R := fun U ω w T _ _ ↦ FreeTower U ω w T) hpre
    aleph1In_mem hσ hnσ hσ hnσ hσ hnσ pure_freeTower
    ((freeTower_iff (fun _ hu _ hv ↦ (M.extend _ hpre).model.trans hu hv)
      ⟨σ, hσ, hnσ, rfl⟩).mpr ⟨htow, hfree⟩)
  have hgood {K} (hK : IsGeneric P K) (hp : p₀ ∈ K) :=
    (freeTower_iff (fun _ hu _ hv ↦ (M.extend _ hK).model.trans hu hv)
      ⟨σ, hσ, hnσ, rfl⟩).mp (hgood K hK hp)
  rw [IndexedRows.prefix_val hnσ]
  rintro _ ⟨δ, hδ, hnδ, rfl⟩ hinf
  by_contra! hno
  have hnσ' : IsName Q.P σ := name_later (S := S) (hk := hb) (hl := hα) hbα hnσ
  obtain ⟨p₁, hp₁, hbad⟩ := localize (e := ∅) (R := fun U ω _ T A _ ↦ Below U ω T A) hG
    (empty_mem _) hσ hnσ' hδ hnδ hσ hnσ' pure_below ⟨hinf, fun ξ _ x _ h ↦ hno ξ x h⟩
  obtain ⟨p, hpG, hp0, hp1⟩ := hG.directed hp₀.2 hp₁
  have hres : P.Le (restrict p (insert a a)) p₀ := by
    have h' := (mem_csIterP S hb).mp hp₀.1
    have h := csIter_le_restrict S hb hα hp0
    rwa [CSIter.restrict_self h'.2.1 h'.2.2.1] at h
  -- Choose a submodel and a generic condition for the first stage.
  obtain ⟨θ, N, h⟩ := exists_parameters M P Q (csIter_mem_M S hb) (hG.subset hpG)
    (pair_mem (pair_mem hδ hσ) hE)
  have hw := h.regular.1.1.isTransitive.mem_trans omega_mem_aleph1In h.large
  have hm : Model M.carrier θ N := ⟨h.mem, h.regular, h.large, h.elem⟩
  obtain ⟨hdN, hEN⟩ := elemSubmodel_pair_proj_mem h.mem h.regular h.elem.2.2 h.name
  obtain ⟨hδN, hσN⟩ := elemSubmodel_pair_proj_mem h.mem h.regular h.elem.2.2 hdN
  have h1N := elemSubmodel_aleph1In_mem h.mem h.regular h.large h.elem.2.2 ⟨_, hσN⟩
  have hoN : P.one ∈ N := elemSubmodel_empty_mem h.mem h.regular hw h.elem.2.2 ⟨_, hσN⟩
  obtain ⟨q₀, hq₀, hq₀p, hgen₀⟩ := hprop hb θ h.mem h.regular h.large h.prefixPower N h.elem
    h.prefixSet h.prefixOrder _ hres.mem_left h.restriction
  obtain ⟨q₁, hq₁, haq₁⟩ := exists_mem_dom ha hb hq₀
  obtain ⟨L, hL, hqL⟩ := exists_generic M P hq₁.mem_left
  have hq₁p := (hq₁.trans hq₀p)
  let d := N ∩ aleph1In M.carrier
  have hd : d ∈ aleph1In M.carrier :=
    (elemSubmodel_inter_aleph1In_isOrdinal h.mem h.regular h.large h.elem).2
  -- Name the complement of the set at the place `d`.
  obtain ⟨y, hy⟩ := (hgood hL (hL.upward hqL hp₀.1 (hq₁p.trans hres))).1.total d hd
  have hσL : val L σ ∈ (M.extend P hL).carrier := ⟨σ, hσ, hnσ, rfl⟩
  have hyL := (mem_of_pair (fun _ hu _ hv ↦ (M.extend P hL).model.trans hu hv) hσL hy).2
  obtain ⟨ν, hν, hnν, hvν⟩ := (sdiff_mem omega_mem hyL :
    ZFSet.omega \ y ∈ (M.extend P hL).carrier)
  obtain ⟨p₂, hp₂L, hcomp⟩ := localize (R := fun U ω d T H _ ↦ Complement U ω d T H) hL
    (trans aleph1In_mem hd) hσ hnσ hν hnν hσ hnσ pure_complement
    ⟨y, hyL, hy, fun i hi ↦ by rw [hvν] at hi; exact (ZFSet.mem_sdiff.mp hi).1, fun i hi ↦ by
      rw [hvν, ZFSet.mem_sdiff]; exact ⟨fun h ↦ h.2, fun h ↦ ⟨hi, h⟩⟩⟩
  obtain ⟨q, hqL', hqq₁, hqp₂⟩ := hL.directed hqL hp₂L
  have hqp := hqq₁.trans hq₁p
  have hgen : IsNGenericIn M.carrier P N q :=
    ⟨hL.subset hqL', fun D hD hs hd r hr ↦ hgen₀.2 D hD hs hd r (hr.trans (hqq₁.trans hq₁))⟩
  have haq : a ∈ dom q := ((csIterPoset_le_iff S hb).mp hqq₁).2.2.1 haq₁
  let τ := nameBelow P q ν
  have hqM := trans P.P_mem (hL.subset hqL')
  have hτ : τ ∈ M.carrier := nameBelow_mem hqM hν
  have hnτ : IsName P.P τ := isName_nameBelow hnν
  have hvτ {K} (hK : IsGeneric P K) (hqK : q ∈ K) :
      ∃ y, ZFSet.pair d y ∈ val K σ ∧ val K τ = ZFSet.omega \ y := by
    obtain ⟨y, hy, he⟩ := (hcomp K hK (hK.upward hqK hqp₂.mem_right hqp₂)).exists_eq
    exact ⟨y, hy, (val_nameBelow hK hqK).trans he⟩
  have hgoodq {K} (hK : IsGeneric P K) (hqK : q ∈ K) :=
    hgood hK (hK.upward hqK hp₀.1 (hqp.trans hres))
  -- The complement meets all infinite sets of the generic submodel.
  have hit : IndexedRows.HitAt ZFSet.omega M P N (constTable e) τ q := by
    intro K hK hqK W hW hWm
    have hWi := meetsSet_tailRows.mp ((meetsRows_constTable hK.one_mem).mp hWm)
    obtain ⟨y, hy, he⟩ := hvτ hK hqK
    have hel := elemSubmodel_generic_extension M P h.mem h.regular hw h.prefixPower h.elem
      h.prefixSet h.prefixOrder hgen hK hqK
    have hreg := isRegularCardinalIn_of_mem_heredCardLtIn M P h.mem h.regular hw
      (h.elem.2.2.1 h.prefixSet) hK
    have hm' : Model (M.extend P hK).carrier θ (genericSubmodel P N K) :=
      ⟨subset_genericExtension P hK.one_mem h.mem, hreg,
        (proper_preserves_aleph1 M P (hprop hb) hK).symm ▸ h.large, hel⟩
    obtain ⟨htow, hfr⟩ := hgoodq hK hqK
    obtain ⟨i, hi, hiy⟩ := htow.exists_outside hfr hm'
      ((mem_genericSubmodel_iff P hK.one_mem).mpr ⟨σ, hσN, hnσ, rfl⟩) (fun ξ hξ hξ1 ↦ by
        obtain ⟨ρ, hρ, hnρ, rfl⟩ := (mem_genericSubmodel_iff P hK.one_mem).mp hξ
        exact ZFSet.mem_inter.mpr ⟨genericSubmodel_val_mem_ground M P h.mem h.regular hw
          h.prefixPower h.elem h.prefixSet h.prefixOrder hoN h1N hρ hnρ hgen hK hqK hξ1, hξ1⟩)
      hy hW hWi
    exact ⟨i, hi, he ▸ ZFSet.mem_sdiff.mpr ⟨hWi.1 hi, hiy⟩⟩
  -- The name `τ` can be read only at stages after `a`.
  have hτr {s r : ZFSet.{u}} (hsr : ZFSet.pair s r ∈ τ) {γ : ZFSet.{u}} (hγ : γ ∈ insert κ κ)
      (hr : r ∈ (csIterPoset M S hγ).P) : insert a a ⊆ γ := by
    have har := ((csIterPoset_le_iff S hb).mp (pair_mem_nameBelow.mp hsr).1).2.2.1 haq
    have haγ := ((mem_csIterP S hγ).mp hr).2.2.1 har
    intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact haγ
    · exact (csIter_isOrdinal S hγ).isTransitive.mem_trans hx haγ
  have hinfω : IsInfiniteSubOmega ZFSet.omega.{u} :=
    ⟨fun _ h ↦ h, fun n hn ↦ ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩⟩
  have hωN := elemSubmodel_omega_mem h.mem h.regular hw h.elem.2.2 ⟨_, hσN⟩
  have hτne : ∃ s r, ZFSet.pair s r ∈ τ := by
    have hWm : IndexedRows.MeetsRows ZFSet.omega L (constTable e) ZFSet.omega :=
      (meetsRows_constTable hL.one_mem).mpr (meetsSet_tailRows.mpr hinfω)
    obtain ⟨i, -, hi⟩ := hit L hL hqL' ZFSet.omega ((mem_genericSubmodel_iff P hL.one_mem).mpr
      ⟨_, hm.check_mem hoN hωN, isName_check P.one_mem_P _, val_check hL.one_mem _⟩) hWm
    obtain ⟨s, r, hsr, -⟩ := mem_val.mp hi
    exact ⟨s, r, hsr⟩
  have hrows := rows_constTable S hb nonemptyRows_tailRows hωN hEN
  have hext : At.ExtendsAt M S (constTable e) σ τ hα := by
    refine At.extension_below S hlim (δ := α) (fun γ hγ hγα ↦
      At.extension_succ_name S hproper hγ (hlim γ hγ) (fun hn ↦ ?_)
        fun K hK e' hev ↦ ?_) hα fun _ h ↦ h
    · obtain ⟨s, r, hsr⟩ := hτne
      obtain ⟨s', r', he, hr, -⟩ := isName_iff.mp hn _ hsr
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hi := ZFSet.mem_insert_of_mem κ hγ
      exact name_later (S := S) (hk := hb) (hl := hi) (hτr hsr hi hr) hnσ
    rw [evaluates_constTable nonemptyRows_tailRows hK.one_mem hev]
    have hi := ZFSet.mem_insert_of_mem κ hγ
    rcases Classical.em (insert a a ⊆ γ ∧ q ∈ K) with hqK | hqK
    · obtain ⟨hbγ, hqK⟩ := hqK
      have hKb := csIter_generic_restrict S hb hi hbγ hK
      have hqKb : q ∈ {p | p ∈ (csIterPoset M S hb).P ∧ p ∈ K} := ⟨hL.subset hqL', hqK⟩
      obtain ⟨htow, hfr⟩ := hgoodq hKb hqKb
      obtain ⟨y, hy, he⟩ := hvτ hKb hqKb
      have hfr' := ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγα) rfl hi hbγ hK
        ⟨σ, hσ, hnσ, rfl⟩ htow hfr
      rw [IndexedRows.prefix_val hnσ] at htow hfr' hy
      rw [IndexedRows.prefix_val hnτ] at he
      rw [he]
      have h1 := proper_preserves_aleph1 M _ (hprop hi) hK
      rw [← h1] at htow
      have hσK : val K σ ∈ (M.extend _ hK).carrier :=
        ⟨σ, hσ, name_later (S := S) (hk := hb) (hl := hi) hbγ hnσ, rfl⟩
      intro θ' N' t
      exact htow.rowPreservingAt (hproper γ hγ K hK) (hstep γ hγ K hK _ hσK htow hfr') hy
    · -- Otherwise the name `τ` is empty.
      have hempty (i) : i ∉ val K τ := fun hi' ↦ by
        obtain ⟨s, r, hsr, hr, -⟩ := mem_val.mp hi'
        have hbγ := hτr hsr hi (hK.subset hr)
        have hrq := lift_le (S := S) hi hbγ (pair_mem_nameBelow.mp hsr).1
        exact hqK ⟨hbγ, hK.upward hr hrq.mem_right hrq⟩
      intro θ' N' t hθ hr h1 _ hel hP _ _ _ hωm hit' _ _
      have hωN := elemSubmodel_omega_mem hθ hr
        (hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1) hel.2.2 ⟨_, hP⟩
      obtain ⟨i, -, hi'⟩ := hit' _ hωN hωm
      exact (hempty i hi').elim
  obtain ⟨r, ⟨hrq, hng, hr⟩, hkeep⟩ := hext h.mem h.regular h.large h.power h.elem
    h.fullSet h.fullOrder hσN hb hbα h.index hrows hgen.1 hgen hτ hnτ hit h.cond (hG.subset hpG)
  have hrr := csIter_le_restrict_self S hb hα hbα hng.1
  rw [hrq] at hrr
  have hrp := hr r hng.1 (.refl hng.1) (hrr.trans (lift_le hα hbα hqp))
  obtain ⟨K, hK, hrK⟩ := exists_generic M Q hng.1
  have hKb := csIter_generic_restrict S hb hα hbα hK
  have hqKb : q ∈ {p | p ∈ (csIterPoset M S hb).P ∧ p ∈ K} :=
    ⟨hgen.1, hK.upward hrK hrr.mem_right hrr⟩
  obtain ⟨y, hy, he⟩ := hvτ hKb hqKb
  rw [IndexedRows.prefix_val hnσ] at hy
  rw [IndexedRows.prefix_val hnτ] at he
  have hσK : val K σ ∈ (M.extend Q hK).carrier := ⟨σ, hσ, hnσ', rfl⟩
  obtain ⟨hAi, hA⟩ := hbad K hK (hK.upward hrK (hG.subset hp₁) (hrp.trans hp1))
  have hyK := mem_of_pair (fun _ hu _ hv ↦ (M.extend Q hK).model.trans hu hv) hσK hy
  obtain ⟨n, hn, hAy⟩ := hA d hyK.1 y hyK.2 hy
  -- A final segment of the pseudointersection belongs to the generic submodel.
  have hel := elemSubmodel_generic_extension M Q h.mem h.regular hw h.power h.elem
    h.fullSet h.fullOrder hng hK hrK
  have hreg := isRegularCardinalIn_of_mem_heredCardLtIn M Q h.mem h.regular hw
    (h.elem.2.2.1 h.fullSet) hK
  have hθK := subset_genericExtension Q hK.one_mem h.mem
  have hAN : val K δ ∈ genericSubmodel Q N K :=
    (mem_genericSubmodel_iff Q hK.one_mem).mpr ⟨δ, hδN, hnδ, rfl⟩
  have hnN := elemSubmodel_omega_subset (M := (M.extend Q hK).carrier) hθK hreg hw hel.2.2
    ⟨_, hAN⟩ hn
  have hWN : ZFSet.sep (fun k ↦ n ∈ k) (val K δ) ∈ genericSubmodel Q N K :=
    elemSubmodel_sep_mem_of_pureDelta0 (M := (M.extend Q hK).carrier) hθK hreg hw hel hAN
      (PureDelta0.mem 1 0) [n]
      (by simpa using hnN) fun _ _ ↦ Iff.rfl
  obtain ⟨i, hi, hiy⟩ := hkeep K hK hrK _ hWN ((meetsRows_constTable hK.one_mem).mpr
    (meetsSet_tailRows.mpr (IsInfiniteSubOmega.segment hAi hn)))
  obtain ⟨hi, hni⟩ := ZFSet.mem_sep.mp hi
  rw [he] at hiy
  exact (ZFSet.mem_sdiff.mp hiy).2 (hAy i hi hni)

end TopologyByExample.Forcing
