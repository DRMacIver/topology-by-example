/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitReflect
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.Unpredictable.Trace

/-!
# Values of names at countable ordinals

Let `N` be a countable elementary submodel of the ground model and `e` its intersection with `ω₁`.
If a generic filter `G` contains an `N`-generic condition, then `e` is closed under each function
from `ω₁` to `ω₁` with a name in `N`. If two such filters give the same model and contain the same
conditions of `N`, then they give the same value below `e` to such a name.

We also give a name for a set of ground-model elements listed by a set of conditions, and the
truth lemma for bounded statements about several names.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit ProperIteration

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {θ N q : ZFSet.{u}} {G G' : Set ZFSet.{u}}

/-- A set of pairs of an element and a condition gives a name for a subset of the ground model. -/
theorem exists_set_name (P : ForcingPoset M.carrier) {W Z : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hZ : Z ∈ M.carrier) (hZs : Z ⊆ ZFSet.prod W P.P) :
    ∃ a ∈ M.carrier, IsName P.P a ∧ ∀ G, IsGeneric P G → ∀ e, e ∈ val G a ↔
      ∃ t ∈ G, ZFSet.pair e t ∈ Z := by
  have := M.model
  have hoM : P.one ∈ M.carrier := P.one_mem
  have hPM := P.P_mem
  have hck : Definable2 M.carrier fun y x ↦ y = check P.one x :=
    ((definable2_check (M := M.carrier) hoM).reindex (fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ ↦ Iff.rfl
  have hckm : ∀ x ∈ M.carrier, check P.one x ∈ M.carrier := fun _ ↦ check_mem hoM
  let F (z w : ZFSet.{u}) := ∃ e ∈ W, ∃ t ∈ P.P, z = ZFSet.pair e t ∧
    w = ZFSet.pair (check P.one e) t
  have hF : Definable2 M.carrier F := by
    zfdef
    exact DefTerm.app1 hck hckm (.var _)
  have hdec {z : ZFSet.{u}} (hz : z ∈ Z) : ∃ e ∈ W, ∃ t ∈ P.P, z = ZFSet.pair e t :=
    ZFSet.mem_prod.mp (hZs hz)
  have hw {e t : ZFSet.{u}} (he : e ∈ W) (ht : t ∈ P.P) :
      ZFSet.pair (check P.one e) t ∈ M.carrier :=
    pair_mem (check_mem hoM (trans hW he)) (trans hPM ht)
  obtain ⟨a, ha, hai⟩ := replacement_of_definable hF hZ fun z hz ↦ by
    obtain ⟨e, he, t, ht, rfl⟩ := hdec hz
    refine ⟨_, ⟨hw he ht, e, he, t, ht, rfl, rfl⟩, ?_⟩
    rintro w ⟨-, e', -, t', -, h, rfl⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
    rw [h1, h2]
  have hai' (w) : w ∈ a ↔ ∃ e ∈ W, ∃ t ∈ P.P, ZFSet.pair e t ∈ Z ∧
      w = ZFSet.pair (check P.one e) t := by
    rw [hai]
    constructor
    · rintro ⟨-, z, hz, e, he, t, ht, rfl, rfl⟩
      exact ⟨e, he, t, ht, hz, rfl⟩
    · rintro ⟨e, he, t, ht, hz, rfl⟩
      exact ⟨hw he ht, _, hz, e, he, t, ht, rfl, rfl⟩
  refine ⟨a, ha, isName_iff.mpr fun z hz ↦ ?_, fun G hG e ↦ ?_⟩
  · obtain ⟨e, -, t, ht, -, rfl⟩ := (hai' z).mp hz
    exact ⟨_, _, rfl, ht, isName_check P.one_mem_P e⟩
  · rw [mem_val]
    constructor
    · rintro ⟨n, p, hnp, hp, rfl⟩
      obtain ⟨e, -, t, -, hz, h⟩ := (hai' _).mp hnp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      rw [val_check hG.one_mem]
      exact ⟨_, hp, hz⟩
    · rintro ⟨t, ht, hz⟩
      exact ⟨_, _, (hai' _).mpr ⟨e, (ZFSet.pair_mem_prod.mp (hZs hz)).1, t, hG.subset ht, hz, rfl⟩,
        ht, val_check hG.one_mem e⟩

/-- **The truth lemma for bounded statements about several names.** -/
theorem exists_forcing_condition {T : (ℕ → ZFSet.{u}) → Prop} (hT : PureDelta0 T)
    {names consts : List ZFSet.{u}} (hn : ∀ σ ∈ names, σ ∈ M.carrier ∧ IsName P.P σ)
    (hc : ∀ c ∈ consts, c ∈ M.carrier) (hG : IsGeneric P G)
    (h : T (envOfList (names.map (val G) ++ consts))) :
    ∃ p ∈ G, ∀ H, IsGeneric P H → p ∈ H → T (envOfList (names.map (val H) ++ consts)) := by
  have := M.model
  have h0 := empty_mem M.carrier
  have hT' : PureDelta0 fun ρ ↦ T (fun i ↦ ρ (i + 2)) := hT.reindex (· + 2)
  obtain ⟨E, -, h1, h2⟩ := exists_forcing_relation M P hT'.toPureFormula
    (Z := {∅}) (singleton_mem h0) hn hc
  have hz : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  obtain ⟨p, hp, hpE⟩ := (h2 G hG ∅ hz).mp h
  exact ⟨p, hp, fun H hH hpH ↦ ((h1 p ∅).mp hpE).2.2 H hH hpH⟩

variable (H : Model M.carrier θ N)
  (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hP : P.P ∈ N) (hL : P.le ∈ N)
  (ho : P.one ∈ N)

include H hpow hP hL ho

/-- The height of the submodel is closed under each function with a name in the submodel. -/
theorem closed_of_condition (hG : IsGeneric P G) (hq : q ∈ G) (hg : IsNGenericIn M.carrier P N q)
    {W e f : ZFSet.{u}} (hW : W ∈ N) (he : ∀ a ∈ W, a ∈ N ↔ a ∈ e) (hf : f ∈ N)
    (hfn : IsName P.P f) (hff : ZFSet.IsFunc W W (val G f)) {b c : ZFSet.{u}} (hb : b ∈ e)
    (hbW : b ∈ W) (hbc : ZFSet.pair b c ∈ val G f) : c ∈ e := by
  have := M.model
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  have hcW := (ZFSet.pair_mem_prod.mp (hff.1 hbc)).2
  refine (he c hcW).mp ?_
  have hE := elemSubmodel_generic_extension M P H.mem H.regular H.omega hpow H.elem hP hL hg hG hq
  have hr := isRegularCardinalIn_of_mem_heredCardLtIn M P H.mem H.regular H.omega
    (H.elem.2.2.1 hP) hG
  have hbN : b ∈ genericSubmodel P N G := (mem_genericSubmodel_iff P hG.one_mem).mpr
    ⟨_, H.check_mem ho ((he b hbW).mpr hb), isName_check P.one_mem_P b, val_check hG.one_mem b⟩
  have hfN : val G f ∈ genericSubmodel P N G := (mem_genericSubmodel_iff P hG.one_mem).mpr
    ⟨f, hf, hfn, rfl⟩
  have hfu := isFunction_of_isFunc hff
  have hcN := elemSubmodel_apply_mem
    (M := (M.extend P hG).carrier) (subset_genericExtension P hG.one_mem H.mem) hr hE.2.2 hfN
    hbN hfu (mem_dom.mpr ⟨c, hbc⟩)
  rw [apply_eq_of_mem hfu hbc] at hcN
  obtain ⟨τ, hτ, hτn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hcN
  exact eval_mem_submodel_of_generic M P H.mem H.regular H.omega hpow H.elem hP hL hW hτ hτn hg hG
    hq hcW

/-- Two filters with the same conditions of the submodel agree about its members. -/
theorem mem_val_iff (hG : IsGeneric P G) (hG' : IsGeneric P G')
    (hc : (M.extend P hG').carrier = (M.extend P hG).carrier)
    (ht : ∀ p ∈ N, p ∈ P.P → (p ∈ G ↔ p ∈ G')) (hq : q ∈ G) (hg : IsNGenericIn M.carrier P N q)
    (h1 : aleph1In (M.extend P hG).carrier ∈ θ) {f a : ZFSet.{u}} (hf : f ∈ N)
    (hfn : IsName P.P f) (ha : a ∈ N) : a ∈ val G f ↔ a ∈ val G' f := by
  have := M.model
  obtain ⟨g, Hg, hga⟩ := exists_isoPair H hpow hP hL hG hG' hc ht hq hg h1
  have hca := H.check_mem ho ha
  have hcn := isName_check P.one_mem_P a
  have hm {σ : ZFSet.{u}} (hσ : σ ∈ N) (hn : IsName P.P σ) : val G σ ∈ genericSubmodel P N G :=
    (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨σ, hσ, hn, rfl⟩
  have h := Hg.iso.2 _ (hm hca hcn) _ (hm hf hfn)
  rwa [hga _ hca hcn, hga _ hf hfn, val_check hG.one_mem, val_check hG'.one_mem] at h

end TopologyByExample.Forcing.Unpredictable
