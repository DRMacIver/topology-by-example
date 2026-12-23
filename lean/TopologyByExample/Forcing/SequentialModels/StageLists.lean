/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Hereditary
public import TopologyByExample.Forcing.SequentialModels.GuessedSets
import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# Lists of conditions which are computed stage by stage

To use guesses in the definition of an iteration, the iterand of the stage `α` must be able to read
the guess `g(α)`. This needs a list of the conditions whose part below `α` can be computed from the
conditions of the first `α` stages. We fix in advance a list of the elements, in order type `ω₂`,
for each set in a large family. If the family contains the forcings of all stages, then these
lists are combined to one list of the conditions of the whole iteration with this property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflect

open TransitiveModel MillerReflect ProperIteration

section Lists

variable {K : Set ZFSet.{u}} [TransitiveModel K]

/-- The set `E` lists the elements of `D` in order type `ω₂`, possibly with repetitions. -/
@[expose] def IsList (K : Set ZFSet.{u}) [TransitiveModel K] (D E : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (aleph2In K) D E ∧ ∀ p ∈ D, ∃ w ∈ aleph2In K, ZFSet.pair w p ∈ E

/-- The function `W` assigns to each member of `H` which is not empty and has size at most `ℵ₂` a
list of its elements. -/
@[expose] def IsListing (K : Set ZFSet.{u}) [TransitiveModel K] (H W : ZFSet.{u}) : Prop :=
  IsFunction W ∧ ∀ D ∈ H, D ≠ ∅ → HasInjectionIn K D (aleph2In K) →
    ∃ E, ZFSet.pair D E ∈ W ∧ IsList K D E

/-- Each set of the model has such a function. -/
theorem exists_isListing {H : ZFSet.{u}} (hH : H ∈ K) : ∃ W ∈ K, IsListing K H W := by
  have hκ : aleph2In K ∈ K := aleph2In_mem
  have hU := prod_mem hκ (sUnion_mem hH)
  let I := ZFSet.sep (fun D ↦ D ≠ ∅ ∧ HasInjectionIn K D (aleph2In K)) H
  have h0 := empty_mem K
  have hI : I ∈ K := sep_mem_of_definable
    (by zfdef [PartitionForcing.definable_hasInjectionIn (V := K)]) hH
  obtain ⟨W, hW, hWf, hWE⟩ := exists_selector_of_definable (P := IsList K) hI (powersetIn_mem hU)
    (by unfold IsList; zfdef) fun D hD ↦ by
    obtain ⟨hDH, hD0, hDi⟩ := ZFSet.mem_sep.mp hD
    obtain ⟨d, hd⟩ := (ZFSet.eq_empty_or_nonempty D).resolve_left hD0
    obtain ⟨E, hE, hEf, hEs⟩ := hasSurjectionIn_of_hasInjectionIn (trans hH hDH) hκ hd hDi
    refine ⟨E, (mem_powersetIn hU).mpr ⟨hE, fun z hz ↦ ?_⟩, hEf, hEs⟩
    obtain ⟨w, hw, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hEf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hw, ZFSet.mem_sUnion.mpr ⟨D, hDH, hp⟩⟩
  refine ⟨W, hW, isFunction_of_isFunc hWf, fun D hD h h' ↦ ?_⟩
  have hDI : D ∈ I := ZFSet.mem_sep.mpr ⟨hD, h, h'⟩
  exact ⟨_, pair_apply_mem (isFunction_of_isFunc hWf) ((dom_eq_of_isFunc hWf).symm ▸ hDI),
    hWE D hDI⟩

/-- The condition `p` is the entry with the index `n = e(β, e(w, v))`, where `β ≤ n`, if it has the
index `w` in the list of all conditions in `P` with support in `β`. -/
@[expose] def IsEntry (K : Set ZFSet.{u}) [TransitiveModel K] (W e P n p : ZFSet.{u}) : Prop :=
  ∃ β ∈ aleph2In K, β ⊆ n ∧ ∃ w ∈ aleph2In K, ∃ v ∈ aleph2In K, ∃ m ∈ aleph2In K,
    ZFSet.pair (ZFSet.pair w v) m ∈ e ∧ ZFSet.pair (ZFSet.pair β m) n ∈ e ∧
      ∃ D ∈ dom W, ∃ E ∈ ran W, ZFSet.pair D E ∈ W ∧
        ((∀ q ∈ D, q ∈ P ∧ dom q ⊆ β) ∧ ∀ q ∈ P, dom q ⊆ β → q ∈ D) ∧ ZFSet.pair w p ∈ E

/-- The list with the entries described before. The remaining places are filled with `one`. -/
@[expose] def InList (K : Set ZFSet.{u}) [TransitiveModel K] (W e one P n p : ZFSet.{u}) : Prop :=
  IsEntry K W e P n p ∨ p = one ∧ ∀ q ∈ P, ¬ IsEntry K W e P n q

/-- Being an entry is definable from the set of conditions. -/
theorem definable_isEntry {W e : ZFSet.{u}} (hW : W ∈ K) (he : e ∈ K) :
    Definable3 K (IsEntry K W e) := by
  have hκ : aleph2In K ∈ K := aleph2In_mem
  have h1 := dom_mem hW
  have h2 := ran_mem hW
  unfold IsEntry
  zfdef

/-- Being in the list is definable from the set of conditions. -/
theorem definable_inList {W e one : ZFSet.{u}} (hW : W ∈ K) (he : e ∈ K) (h1 : one ∈ K) :
    Definable3 K (InList K W e one) := by
  have h := definable_isEntry hW he
  unfold InList
  zfdef [h]

end Lists

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}

/-- **The list of all conditions.** Below each stage `α` it can be computed from the conditions of
the first `α` stages. -/
theorem exists_list_of_stages {H W e : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hWH : IsListing M.carrier H W) (he : e ∈ M.carrier) (hee : IsPairing M.carrier e)
    (hH : ∀ β ∈ aleph2In M.carrier, csIterP M S β ∈ H)
    (hsize : ∀ β ∈ aleph2In M.carrier,
      HasInjectionIn M.carrier (csIterP M S β) (aleph2In M.carrier)) :
    ∃ c ∈ M.carrier, IsList M.carrier (full S).P c ∧
      ∀ α ∈ aleph2In M.carrier, ∀ n ∈ α, ∀ p,
        ZFSet.pair n p ∈ c ↔ InList M.carrier W e (full S).one (csIterP M S α) n p := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have hκo : ZFSet.IsOrdinal κ := isOrdinal_aleph2In
  have hPM := (full S).P_mem
  have h1M := (full S).one_mem
  obtain ⟨hef, hei⟩ := hee
  have hpair {a b : ZFSet.{u}} (ha : a ∈ κ) (hb : b ∈ κ) :
      ∃ n ∈ κ, ZFSet.pair (ZFSet.pair a b) n ∈ e :=
    have h := ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    ⟨_, apply_mem_codomain hef h, pair_apply_mem (isFunction_of_isFunc hef)
      ((dom_eq_of_isFunc hef).symm ▸ h)⟩
  have hinj {a b a' b' n : ZFSet.{u}} (ha : a ∈ κ) (hb : b ∈ κ) (ha' : a' ∈ κ) (hb' : b' ∈ κ)
      (hn : n ∈ κ) (h : ZFSet.pair (ZFSet.pair a b) n ∈ e)
      (h' : ZFSet.pair (ZFSet.pair a' b') n ∈ e) : a = a' ∧ b = b' :=
    ZFSet.pair_inj.mp (hei _ (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨ha', hb'⟩) n hn h h')
  -- The part of a stage with support in `β` is the stage `β`.
  have hpart {α β D : ZFSet.{u}} (hα : α ∈ insert κ κ) (hβ : β ∈ κ) (hβα : β ⊆ α)
      (h : (∀ q ∈ D, q ∈ csIterP M S α ∧ dom q ⊆ β) ∧ ∀ q ∈ csIterP M S α, dom q ⊆ β → q ∈ D) :
      D = csIterP M S β := by
    have hα' {q : ZFSet.{u}} (hq : dom q ⊆ β) : q ∈ csIterP M S α ↔ q ∈ csIterP M S β := by
      have hβP : q ∈ csIterP M S β ↔ q ∈ (full S).P ∧ dom q ⊆ β := poset_iff (S := S) hβ
      rw [hβP, and_iff_left hq]
      rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
      · exact Iff.rfl
      · exact (poset_iff (S := S) hα).trans (and_iff_left (hq.trans hβα))
    ext q
    refine ⟨fun hq ↦ (hα' (h.1 q hq).2).mp (h.1 q hq).1, fun hq ↦ ?_⟩
    have hd := ((poset_iff (S := S) hβ).mp hq).2
    exact h.2 q ((hα' hd).mpr hq) hd
  -- The meaning of the entries.
  let L (n p : ZFSet.{u}) := ∃ β ∈ κ, β ⊆ n ∧ ∃ w ∈ κ, ∃ v ∈ κ, ∃ m ∈ κ,
    ZFSet.pair (ZFSet.pair w v) m ∈ e ∧ ZFSet.pair (ZFSet.pair β m) n ∈ e ∧
      ∃ E, ZFSet.pair (csIterP M S β) E ∈ W ∧ ZFSet.pair w p ∈ E
  have hentry {α n p : ZFSet.{u}} (hα : α ∈ insert κ κ) (hn : n ∈ α) :
      IsEntry M.carrier W e (csIterP M S α) n p ↔ L n p := by
    have hαo : ZFSet.IsOrdinal α := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
      exacts [hκo, hκo.mem hα]
    constructor
    · rintro ⟨β, hβ, hβn, w, hw, v, hv, m, hm, h1, h2, D, -, E, -, hDE, hD, hp⟩
      exact ⟨β, hβ, hβn, w, hw, v, hv, m, hm, h1, h2, E,
        hpart hα hβ (hβn.trans (hαo.isTransitive _ hn)) hD ▸ hDE, hp⟩
    · rintro ⟨β, hβ, hβn, w, hw, v, hv, m, hm, h1, h2, E, hDE, hp⟩
      have hβα := hβn.trans (hαo.isTransitive _ hn)
      refine ⟨β, hβ, hβn, w, hw, v, hv, m, hm, h1, h2, _, mem_dom.mpr ⟨E, hDE⟩, E,
        mem_ran.mpr ⟨_, hDE⟩, hDE, ⟨fun q hq ↦ ?_, fun q hq hd ↦ ?_⟩, hp⟩
      · obtain ⟨hq, hd⟩ := (poset_iff (S := S) hβ).mp hq
        refine ⟨?_, hd⟩
        rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
        exacts [hq, (poset_iff (S := S) hα).mpr ⟨hq, hd.trans hβα⟩]
      · refine (poset_iff (S := S) hβ).mpr ⟨?_, hd⟩
        rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
        exacts [hq, ((poset_iff (S := S) hα).mp hq).1]
  have hlist (β) (hβ : β ∈ κ) : ∃ E, ZFSet.pair (csIterP M S β) E ∈ W ∧
      IsList M.carrier (csIterP M S β) E :=
    hWH.2 _ (hH β hβ) (fun h ↦ by
      have h1 : (full S).one ∈ csIterP M S β := (poset (S := S) hβ).one_mem_P
      exact ZFSet.notMem_empty _ (h ▸ h1)) (hsize β hβ)
  have hLP {n p : ZFSet.{u}} (h : L n p) : ∃ β ∈ κ, β ⊆ n ∧ p ∈ csIterP M S β := by
    obtain ⟨β, hβ, hβn, w, hw, v, hv, m, hm, h1, h2, E, hDE, hp⟩ := h
    obtain ⟨E', hE', hE'l⟩ := hlist β hβ
    obtain rfl := hWH.1.2 _ _ _ hDE hE'
    exact ⟨β, hβ, hβn, (ZFSet.pair_mem_prod.mp (hE'l.1.1 hp)).2⟩
  have hLu {n p p' : ZFSet.{u}} (hn : n ∈ κ) (h : L n p) (h' : L n p') : p = p' := by
    obtain ⟨β, hβ, hβn, w, hw, v, hv, m, hm, h1, h2, E, hDE, hp⟩ := h
    obtain ⟨β', hβ', -, w', hw', v', hv', m', hm', h1', h2', E', hDE', hp'⟩ := h'
    obtain ⟨rfl, rfl⟩ := hinj hβ hm hβ' hm' hn h2 h2'
    obtain ⟨rfl, rfl⟩ := hinj hw hv hw' hv' hm h1 h1'
    obtain rfl := hWH.1.2 _ _ _ hDE hDE'
    obtain ⟨E₁, hE₁, hE₁l⟩ := hlist β hβ
    obtain rfl := hWH.1.2 _ _ _ hDE hE₁
    exact (hE₁l.1.2 w hw).unique hp hp'
  -- The list.
  let c := ZFSet.pairSep (fun n p ↦ InList M.carrier W e (full S).one (full S).P n p) κ (full S).P
  have hd := definable_inList hW he h1M
  have hc : c ∈ M.carrier := pairSep_mem (by zfdef [hd]) hκ hPM
  have hκκ : κ ∈ insert κ κ := ZFSet.mem_insert _ _
  have hcL {n p : ZFSet.{u}} (hn : n ∈ κ) : ZFSet.pair n p ∈ c ↔
      L n p ∨ p = (full S).one ∧ ∀ q, ¬ L n q := by
    have hP {q : ZFSet.{u}} (h : L n q) : q ∈ (full S).P :=
      let ⟨β, hβ, _, hq⟩ := hLP h; ((poset_iff (S := S) hβ).mp hq).1
    have hI : InList M.carrier W e (full S).one (full S).P n p ↔
        L n p ∨ p = (full S).one ∧ ∀ q, ¬ L n q := by
      refine or_congr (hentry hκκ hn) (and_congr_right fun _ ↦ ⟨fun h q hq ↦
        h q (hP hq) ((hentry hκκ hn).mpr hq), fun h q _ hq ↦ h q ((hentry hκκ hn).mp hq)⟩)
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨n', -, p', -, h, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact hI.mp h'
    · refine fun h ↦ ⟨n, hn, p, ?_, rfl, hI.mpr h⟩
      rcases h with h | ⟨rfl, -⟩
      exacts [hP h, (full S).one_mem_P]
  refine ⟨c, hc, ⟨⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩, fun p hp ↦ ?_⟩, fun α hα n hn p ↦ ?_⟩
  · obtain ⟨n, hn, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hp⟩
  · by_cases h : ∃ p, L n p
    · obtain ⟨p, h⟩ := h
      refine ⟨p, (hcL hn).mpr (.inl h), fun p' hp' ↦ ?_⟩
      rcases (hcL hn).mp hp' with h' | ⟨-, h'⟩
      exacts [hLu hn h' h, (h' p h).elim]
    · refine ⟨_, (hcL hn).mpr (.inr ⟨rfl, fun q hq ↦ h ⟨q, hq⟩⟩), fun p' hp' ↦ ?_⟩
      rcases (hcL hn).mp hp' with h' | ⟨h', -⟩
      exacts [(h ⟨p', h'⟩).elim, h']
  · -- The support of a condition is bounded, and one index is large.
    have hr := PartitionForcing.aleph2_regular (V := M.carrier)
    have hp' := (mem_csIterP S (ZFSet.mem_insert _ _)).mp hp
    obtain ⟨β, hβ, hpβ⟩ := countablyBounded_of_regular hκ hr PartitionForcing.omega_mem_aleph2 _
      (dom_mem hp'.1) hp'.2.2.1 hp'.2.2.2.1
    obtain ⟨E, hE, hEl⟩ := hlist β hβ
    obtain ⟨w, hw, hwp⟩ := hEl.2 p ((poset_iff (S := S) hβ).mpr ⟨hp, hpβ⟩)
    obtain ⟨v, hv, m, hm, n, hn, h1, h2, hβn⟩ : ∃ v ∈ κ, ∃ m ∈ κ, ∃ n ∈ κ,
        ZFSet.pair (ZFSet.pair w v) m ∈ e ∧ ZFSet.pair (ZFSet.pair β m) n ∈ e ∧ β ⊆ n := by
      by_contra hcon
      push Not at hcon
      -- Otherwise there is an injection of `ω₂` into `β`.
      have hβM := trans hκ hβ
      have hwM := trans hκ hw
      refine not_hasInjectionIn_cardSuccIn aleph1In_mem (hasInjectionIn_trans hκ hβM aleph1In_mem
        ⟨ZFSet.pairSep (fun v n ↦ ∃ m ∈ κ, ZFSet.pair (ZFSet.pair w v) m ∈ e ∧
          ZFSet.pair (ZFSet.pair β m) n ∈ e) κ β, pairSep_mem (by zfdef) hκ hβM,
          ⟨fun z hz ↦ ?_, fun v hv ↦ ?_⟩, fun v hv v' hv' n hn h h' ↦ ?_⟩
        (hasInjectionIn_of_mem_aleph2 hβ))
      · obtain ⟨v, hv, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hv, hn⟩
      · obtain ⟨m, hm, h1⟩ := hpair hw hv
        obtain ⟨n, hn, h2⟩ := hpair hβ hm
        have hnβ : n ∈ β := by
          rcases (hκo.mem hn).mem_trichotomous (hκo.mem hβ) with h | h | h
          · exact h
          · exact (hcon v hv m hm n hn h1 h2 (h ▸ fun _ h ↦ h)).elim
          · exact (hcon v hv m hm n hn h1 h2 ((hκo.mem hn).isTransitive _ h)).elim
        refine ⟨n, ZFSet.mem_pairSep.mpr ⟨v, hv, n, hnβ, rfl, m, hm, h1, h2⟩, fun n' hn' ↦ ?_⟩
        obtain ⟨_, -, _, -, he, m', hm', h1', h2'⟩ := ZFSet.mem_pairSep.mp hn'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain rfl := (isFunction_of_isFunc hef).2 _ _ _ h1 h1'
        exact (isFunction_of_isFunc hef).2 _ _ _ h2' h2
      · obtain ⟨_, -, _, -, he, m, hm, h1, h2⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨_, -, _, -, he, m', hm', h1', h2'⟩ := ZFSet.mem_pairSep.mp h'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨-, rfl⟩ := hinj hβ hm hβ hm' (hκo.isTransitive _ hβ hn) h2 h2'
        exact (hinj hw hv hw hv' hm h1 h1').2
    exact ⟨n, hn, (hcL hn).mpr (.inl ⟨β, hβ, hβn, w, hw, v, hv, m, hm, h1, h2, E, hE, hwp⟩)⟩
  · have hακ : α ∈ insert κ κ := ZFSet.mem_insert_of_mem _ hα
    refine (hcL (hκo.isTransitive _ hα hn)).trans (or_congr (hentry hακ hn).symm
      (and_congr_right fun _ ↦ ⟨fun h q _ hq ↦ h q ((hentry hακ hn).mp hq), fun h q hq ↦
        h q ?_ ((hentry hακ hn).mpr hq)⟩))
    obtain ⟨β, hβ, hβn, hq'⟩ := hLP hq
    obtain ⟨hqP, hd⟩ := (poset_iff (S := S) hβ).mp hq'
    exact (poset_iff (S := S) hα).mpr
      ⟨hqP, hd.trans (hβn.trans ((hκo.mem hα).isTransitive _ hn))⟩

/-- **Lists for iterations with small conditions.** Over a model of GCH, fix lists of the elements
of all sets of small sets. They give a list of the conditions of every iteration of length `ω₂`
whose conditions are small. Below each stage `α` this list can be computed from the conditions of
the first `α` stages. -/
theorem exists_list_of_small (hGCH : GCHIn M.carrier) {W e : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hWH : IsListing M.carrier
      (powersetIn M.carrier (PartitionForcing.Small M.carrier)) W)
    (he : e ∈ M.carrier) (hee : IsPairing M.carrier e)
    (hPs : (full S).P ⊆ PartitionForcing.Small M.carrier) :
    ∃ c ∈ M.carrier, IsList M.carrier (full S).P c ∧
      ∀ α ∈ aleph2In M.carrier, ∀ n ∈ α, ∀ p,
        ZFSet.pair n p ∈ c ↔ InList M.carrier W e (full S).one (csIterP M S α) n p := by
  have hS : PartitionForcing.Small M.carrier ∈ M.carrier := PartitionForcing.small_mem
  have hβs {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
      csIterP M S β ∈ M.carrier ∧ csIterP M S β ⊆ PartitionForcing.Small M.carrier :=
    ⟨(poset (S := S) hβ).P_mem, fun _ hp ↦ hPs ((poset_iff (S := S) hβ).mp hp).1⟩
  refine exists_list_of_stages hW hWH he hee (fun β hβ ↦ (mem_powersetIn hS).mpr (hβs hβ))
    fun β hβ ↦ hasInjectionIn_trans (hβs hβ).1 hS aleph2In_mem
      (hasInjectionIn_of_subset (hβs hβ).1 (hβs hβ).2) (PartitionForcing.small_card hGCH)

end TopologyByExample.Forcing.StageReflect
