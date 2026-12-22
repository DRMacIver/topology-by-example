/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitMaster
public import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.RandomGuess.Coordinate
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.TreePoset.Model
import all TopologyByExample.Forcing.LaverHitting.Successor

/-!
# Sets of hereditarily small size in extensions of elementary submodels

Let `N` be a countable elementary submodel in the ground model, and let `l` be a cardinal of a
generic extension `M[G]`. If `N` contains a set `H(χ)` of the ground model, for a regular cardinal
`χ > l` such that the poset belongs to `H(χ)`, then the set `H(l)` in the sense of `M[G]` belongs to
`N[G]`. For an iteration one parameter in the ground model suffices for all stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SuppliedRates

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {θ N χ l : ZFSet.{u}}

/-- The set of names in `a` which belong to a set of names in `a`. -/
private noncomputable def names (P a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun σ ↦ ∃ X ∈ a, σ ∈ X ∧ ∀ x ∈ X, ∀ z ∈ x, ∃ τ ∈ X, ∃ p ∈ P, z = ZFSet.pair τ p) a

/-- All elements of the set are names. -/
private theorem isName_of_mem {a σ : ZFSet.{u}} (h : σ ∈ names P.P a) : IsName P.P σ := by
  obtain ⟨-, X, -, hσ, hX⟩ := ZFSet.mem_sep.mp h
  exact IsNameSet.isName hX hσ

/-- All names in a set `H(χ)` occur. -/
private theorem mem_names (hχ : χ ∈ M.carrier) (hr : IsRegularCardinalIn M.carrier χ)
    (hω : ZFSet.omega ∈ χ) {σ : ZFSet.{u}} (hσ : σ ∈ heredCardLtIn M.carrier χ)
    (hn : IsName P.P σ) : σ ∈ names P.P (heredCardLtIn M.carrier χ) := by
  have hσM := ((mem_heredCardLtIn hχ hr.1).mp hσ).1
  have hD : insert σ (tc σ) ∈ heredCardLtIn M.carrier χ :=
    insert_mem_heredCardLtIn hχ hr hω hσ (tc_mem_heredCardLtIn hχ hr.1 hσ)
  have hdef : Definable1 M.carrier (IsName P.P) := definable1_isName P.P_mem
  refine ZFSet.mem_sep.mpr ⟨hσ, ZFSet.sep (IsName P.P) (insert σ (tc σ)),
    subset_mem_heredCardLtIn_of_mem hχ hr.1 (sep_mem_of_definable hdef
      (insert_mem hσM (tc_mem hσM))) hD ZFSet.sep_subset,
    ZFSet.mem_sep.mpr ⟨ZFSet.mem_insert _ _, hn⟩, fun x hx z hz ↦ ?_⟩
  obtain ⟨hx, hxn⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨τ, p, rfl, hp, hτ⟩ := isName_iff.mp hxn z hz
  refine ⟨τ, ZFSet.mem_sep.mpr ⟨ZFSet.mem_insert_of_mem _ ?_, hτ⟩, p, hp, rfl⟩
  have h1 : τ ∈ tc x := isTransitive_tc x _ (isTransitive_tc x _ (subset_tc x hz)
    (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  · exact h1
  · exact tc_subset_of_isTransitive (isTransitive_tc σ x hx) (isTransitive_tc σ) h1

/-- The set `f` is an injection from `t` to `k`, by a bounded formula. -/
private def Inj (t k f : ZFSet.{u}) : Prop :=
  (∀ z ∈ f, ∃ x ∈ t, ∃ y ∈ k, z = ZFSet.pair x y) ∧
    (∀ x ∈ t, ∃ y ∈ k, ZFSet.pair x y ∈ f ∧ ∀ w ∈ k, ZFSet.pair x w ∈ f → w = y) ∧
    ∀ x ∈ t, ∀ x' ∈ t, ∀ y ∈ k, ZFSet.pair x y ∈ f → ZFSet.pair x' y ∈ f → x = x'

private theorem inj_iff {t k f : ZFSet.{u}} : Inj t k f ↔ IsInjection t k f := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    have hs : f ⊆ ZFSet.prod t k := fun z hz ↦ by
      obtain ⟨x, hx, y, hy, rfl⟩ := h1 z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    refine ⟨⟨hs, fun x hx ↦ ?_⟩, h3⟩
    obtain ⟨y, -, hy, hu⟩ := h2 x hx
    exact ⟨y, hy, fun w hw ↦ hu w (ZFSet.pair_mem_prod.mp (hs hw)).2 hw⟩
  · rintro ⟨⟨h1, h2⟩, h3⟩
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_, h3⟩
    · obtain ⟨x, hx, y, hy, h⟩ := ZFSet.mem_prod.mp (h1 hz)
      exact ⟨x, hx, y, hy, h⟩
    · obtain ⟨y, hy, hu⟩ := h2 x hx
      exact ⟨y, (ZFSet.pair_mem_prod.mp (h1 hy)).2, hy, fun w _ hw ↦ hu w hw⟩

/-- **The set `H(l)` of a generic extension belongs to the extension of a submodel** which contains
`l` and the set `H(χ)` of the ground model, for a larger regular cardinal `χ`. -/
theorem heredCardLtIn_mem_extend (hG : IsGeneric P G) (hm : Model M.carrier θ N)
    (hm' : Model (M.extend P hG).carrier θ (genericSubmodel P N G)) (hP : P.P ∈ N)
    (ho : P.one ∈ N) (hχ : χ ∈ M.carrier) (hr : IsRegularCardinalIn M.carrier χ)
    (hω : ZFSet.omega ∈ χ) (hPχ : P.P ∈ heredCardLtIn M.carrier χ)
    (hH : heredCardLtIn M.carrier χ ∈ N) (hlχ : l ∈ χ) (hlN : l ∈ N)
    (hl : IsCardinalIn (M.extend P hG).carrier l) :
    heredCardLtIn (M.extend P hG).carrier l ∈ genericSubmodel P N G := by
  let W := (M.extend P hG).carrier
  have : TransitiveModel W := (M.extend P hG).model
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  have hχW : χ ∈ W := subset_genericExtension P hG.one_mem hχ
  have hrW : IsRegularCardinalIn W χ :=
    isRegularCardinalIn_of_mem_heredCardLtIn M P hχ hr hω hPχ hG
  have hlW : l ∈ W := trans hχW hlχ
  -- the set `H(χ)` of the extension
  let ν := ZFSet.prod (names P.P (heredCardLtIn M.carrier χ)) {P.one}
  have hνN : ν ∈ N := by
    refine prod_in hm (sep_mem_model hm hH (by bdef hne)) ?_
    exact hm.finite_mem ho (Set.finite_singleton _ |>.subset fun x hx ↦ ZFSet.mem_singleton.mp hx)
      fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ ho
  have hνn : IsName P.P ν := isName_iff.mpr fun z hz ↦ by
    obtain ⟨σ, hσ, o, ho, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain rfl := ZFSet.mem_singleton.mp ho
    exact ⟨σ, _, rfl, P.one_mem_P, isName_of_mem hσ⟩
  have hBe : val G ν = heredCardLtIn W χ := by
    ext x
    rw [mem_val]
    constructor
    · rintro ⟨σ, p, h, -, rfl⟩
      have hσ := (ZFSet.pair_mem_prod.mp h).1
      exact val_mem_heredCardLtIn M P hχ hr hω hPχ hG (ZFSet.mem_sep.mp hσ).1 (isName_of_mem hσ)
    · intro hx
      obtain ⟨σ, hσ, hn, rfl⟩ := exists_name_mem_heredCardLtIn M P hχ hr hω hPχ hG hx
      exact ⟨σ, P.one, ZFSet.pair_mem_prod.mpr ⟨mem_names hχ hr hω hσ hn,
        ZFSet.mem_singleton.mpr rfl⟩, hG.one_mem, rfl⟩
  have hB : heredCardLtIn W χ ∈ genericSubmodel P N G :=
    hBe ▸ (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨ν, hνN, hνn, rfl⟩
  have hlN' : l ∈ genericSubmodel P N G := sub_extend hm ho hG.one_mem hG hlN
  have hne' : ∃ a, a ∈ genericSubmodel P N G := ⟨_, hlN'⟩
  have hBt : (heredCardLtIn W χ).IsTransitive := heredCardLtIn_isTransitive hχW hrW.1
  have hlH : l ∈ heredCardLtIn W χ := ordinal_mem_heredCardLtIn hχW hrW.1 hlχ
  have hlo : l ⊆ χ := fun k hk ↦ hrW.1.1.isTransitive.mem_trans hk hlχ
  have he : heredCardLtIn W l = ZFSet.sep (fun x ↦ ∃ t ∈ heredCardLtIn W χ,
      (∀ y ∈ x, y ∈ t) ∧ (∀ y ∈ t, ∀ w ∈ y, w ∈ t) ∧ ∃ k ∈ l, ∃ f ∈ heredCardLtIn W χ, Inj t k f)
        (heredCardLtIn W χ) := by
    ext x
    rw [ZFSet.mem_sep, mem_heredCardLtIn hlW hl]
    constructor
    · rintro ⟨hx, k, hk, f, hf, hi⟩
      have hxH : x ∈ heredCardLtIn W χ :=
        (mem_heredCardLtIn hχW hrW.1).mpr ⟨hx, k, hlo hk, f, hf, hi⟩
      have htH := tc_mem_heredCardLtIn hχW hrW.1 hxH
      refine ⟨hxH, tc x, htH, fun y hy ↦ subset_tc x hy, fun y hy w hw ↦ isTransitive_tc x y hy hw,
        k, hk, f, subset_mem_heredCardLtIn_of_mem hχW hrW.1 hf ?_ hi.1.1, inj_iff.mpr hi⟩
      exact prod_mem_heredCardLtIn hχW hrW hω htH (hBt.mem_trans hk hlH)
    · rintro ⟨hxH, t, ht, hxt, htt, k, hk, f, hf, hi⟩
      have hW {y : ZFSet.{u}} (hy : y ∈ heredCardLtIn W χ) : y ∈ W :=
        ((mem_heredCardLtIn hχW hrW.1).mp hy).1
      refine ⟨hW hxH, k, hk, hasInjectionIn_trans (tc_mem (hW hxH)) (hW ht) (trans hlW hk)
        (hasInjectionIn_of_subset (tc_mem (hW hxH)) ?_) ⟨f, hW hf, inj_iff.mp hi⟩⟩
      exact tc_subset_of_isTransitive (fun y hy ↦ hxt y hy) fun y hy w hw ↦ htt y hy w hw
  change heredCardLtIn W l ∈ _
  rw [he]
  exact sep_mem_model hm' hB (by unfold Inj; bdef hne')

/-- **One parameter for all stages of an iteration.** An elementary submodel in the ground model
which contains the parameter and the poset of a stage has an extension which contains the pair of
`z₀` and of the set `H(l)` in the sense of the stage. -/
theorem exists_param_hered {κ z₀ : ZFSet.{u}} (S : CSIterSpec M κ) (hz₀ : z₀ ∈ M.carrier)
    (hl : l ∈ M.carrier) : ∃ z ∈ M.carrier, ∀ {β θ N : ZFSet.{u}} {G : Set ZFSet.{u}}
      (hβ : β ∈ insert κ κ) (hG : IsGeneric (csIterPoset M S hβ) G), Model M.carrier θ N → z ∈ N →
        Has N (csIterPoset M S hβ) →
          Model (M.extend _ hG).carrier θ (genericSubmodel (csIterPoset M S hβ) N G) →
            IsCardinalIn (M.extend _ hG).carrier l →
              ZFSet.pair z₀ (heredCardLtIn (M.extend _ hG).carrier l) ∈
                genericSubmodel (csIterPoset M S hβ) N G := by
  have hκ := ZFSet.mem_insert κ κ
  obtain ⟨χ, hχ, hr, h1, hx⟩ := exists_regular_uncountable_cardinal_with (M := M.carrier)
    (insert_mem hl (singleton_mem (csIterPoset M S hκ).P_mem))
  have hHt := heredCardLtIn_isTransitive hχ hr.1
  have hω : ZFSet.omega ∈ χ := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hlχ : l ∈ heredCardLtIn M.carrier χ := hHt.mem_trans (ZFSet.mem_insert _ _) hx
  have hPχ : (csIterPoset M S hκ).P ∈ heredCardLtIn M.carrier χ :=
    hHt.mem_trans (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)) hx
  refine ⟨ZFSet.pair z₀ (ZFSet.pair l (heredCardLtIn M.carrier χ)),
    pair_mem hz₀ (pair_mem hl (heredCardLtIn_mem hχ)), fun {β θ N G} hβ hG hm hz hN hm' hlc ↦ ?_⟩
  have hpar {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ N) :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  obtain ⟨hz₀N, h⟩ := hpar hz
  obtain ⟨hlN, hHN⟩ := hpar h
  have ho : (csIterPoset M S hβ).one ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hlN⟩
  have hsub : (csIterPoset M S hβ).P ⊆ (csIterPoset M S hκ).P :=
    csIterP_mono S (csIter_mem_M S hβ) (csIter_mem_M S hκ) (csIter_subset_kappa S hβ)
  -- the cardinal `l` is less than `χ`
  have hlχ' : l ∈ χ := by
    have hno : χ ∉ heredCardLtIn M.carrier χ := fun h ↦ by
      obtain ⟨-, k, hk, hi⟩ := (mem_heredCardLtIn hχ hr.1).mp h
      exact hr.1.2 k hk (hasInjectionIn_trans hχ (tc_mem hχ) (trans hχ hk)
        (hasInjectionIn_of_subset hχ (subset_tc χ)) hi)
    rcases hlc.1.mem_trichotomous hr.1.1 with h | rfl | h
    · exact h
    · exact (hno hlχ).elim
    · exact (hno (hHt.mem_trans h hlχ)).elim
  exact elemSubmodel_pair_mem hm'.mem hm'.regular hm'.omega hm'.elem.2.2
    (sub_extend hm ho hG.one_mem hG hz₀N)
    (heredCardLtIn_mem_extend hG hm hm' hN.carrier ho hχ hr hω
      (subset_mem_heredCardLtIn_of_mem hχ hr.1 (csIterPoset M S hβ).P_mem hPχ hsub) hHN hlχ' hlN
      hlc)

end TopologyByExample.Forcing.SuppliedRates
