/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.Projection
public import TopologyByExample.Forcing.PPoint.LimitGeneric
public import TopologyByExample.Forcing.RandomGuess.Stages
import TopologyByExample.Forcing.RandomGuess.Thread
import all TopologyByExample.Forcing.Iteration.CountableSupport
import all TopologyByExample.Forcing.LaverHitting.Successor

/-!
# Guarded conditions at limits of countable support iterations

Fix a countable elementary submodel `N` which contains the iteration. We extend guarded generic
conditions from a stage in `N` to later stages in `N`. The limit step is a labelled fusion in which
the labels are the conditions in `N`, and the tasks are the pairs of a table in `N` and a column of
the set of hits.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit PPointLimit.Setup
open RandomGuess (Rules AtS atS_stage)

variable {M : CTM.{u}} {I J e H κ k β θ N D r t q w f : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}

/-- The iteration up to the stage `α` belongs to the submodel. -/
structure Stage (S : CSIterSpec M κ) (hα : β ∈ insert κ κ) (θ N : ZFSet.{u}) : Prop where
  carrier : (P S hα).P ∈ N
  order : (P S hα).le ∈ N
  power : powersetIn M.carrier (P S hα).P ∈ heredCardLtIn M.carrier θ

theorem Stage.earlier (h : Stage S hβ θ N) (hm : Model M.carrier θ N) (hk : k ∈ insert κ κ)
    (hkβ : k ⊆ β) (hkN : k ∈ N) : Stage S hk θ N := by
  obtain ⟨h1, h2, h3⟩ := csIter_reflect_stage S hm.mem hm.regular hβ h.power hm.elem
    h.carrier h.order hk hkβ hkN
  exact ⟨h1, h2, h3⟩

/-- Guarded generic conditions at earlier stages extend to the stage `α`. -/
def Extends (S : CSIterSpec M κ) (N I J e H : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ insert κ κ) :
    Prop :=
  ∀ {β q p : ZFSet.{u}} (hβ : β ∈ insert κ κ), β ⊆ α → β ∈ N →
    IsNGenericIn M.carrier (P S hβ) N q → Guard I J e H (P S hβ) N q → p ∈ N → p ∈ (P S hα).P →
    ∃ r, Master (P S hα) N β q p r ∧ Guard I J e H (P S hα) N r

/-- Being guarded, for a poset given by its carrier and its order. -/
def GuardR (I J e H N A L q : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, (∀ R ∈ A, ∀ m ∈ J, ∃ i ∈ I, ZFSet.pair m i ∈ e ∧ ∃ a ∈ A, ZFSet.pair a R ∈ L ∧
    ZFSet.pair a i ∈ D) → ∀ n ∈ ZFSet.omega, ∀ r ∈ A, ZFSet.pair r q ∈ L → ∃ v ∈ A,
      ZFSet.pair v r ∈ L ∧ ∃ a ∈ A, ZFSet.pair v a ∈ L ∧ ∃ i ∈ I, ZFSet.pair a i ∈ D ∧
        ZFSet.pair n i ∈ H

/-- The condition is guarded at the stage with number `i`. -/
def GuardS (S : CSIterSpec M κ) (I J e H N w i q : ZFSet.{u}) : Prop :=
  ∃ k ∈ M.carrier, ∃ A ∈ M.carrier, ∃ L ∈ M.carrier, AtS S w i k A L ∧ GuardR I J e H N A L q

theorem guardS_iff (hw : ZFSet.IsFunc ZFSet.omega β w) {i : ℕ} (hi : stage w i ∈ insert κ κ) :
    GuardS S I J e H N w (zfNat i) q ↔ Guard I J e H (P S hi) N q := by
  constructor
  · rintro ⟨k, -, A, -, L, -, h, h'⟩
    obtain ⟨-, rfl, rfl⟩ := h.eq hw hi
    exact h'
  · exact fun h ↦ ⟨_, csIter_mem_M S hi, _, (P S hi).P_mem, _, (P S hi).le_mem, atS_stage hw hi, h⟩

theorem definable_guardS (h : Ctx M.carrier θ N I J e H) (hw : w ∈ M.carrier) :
    Definable2 M.carrier (GuardS S I J e H N w) := by
  have hG := csIterGraph_mem S
  have h1 := h.model.trans h.index
  have h2 := h.model.trans h.rows
  have h3 := h.model.trans h.rel
  have h4 := h.hits
  have h5 := h.model.elem.1
  unfold GuardS AtS GuardR
  zfdef

/-- The label `x'` fulfils the task with number `i` in the list `f`. -/
def Ref (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (I J e H N f i x' _x : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, ∀ n ∈ ZFSet.omega, ZFSet.pair i (ZFSet.pair D n) ∈ f → Table I J e (P S hβ) D →
    ∃ s ∈ M.carrier, ∃ j ∈ I, x' = ZFSet.pair s ∅ ∧ ZFSet.pair s j ∈ D ∧ ZFSet.pair n j ∈ H

theorem definable_ref (h : Ctx M.carrier θ N I J e H) (hf : f ∈ M.carrier) :
    Definable3 M.carrier (Ref S hβ I J e H N f) := by
  have h1 := h.model.trans h.index
  have h2 := h.model.trans h.rows
  have h3 := h.model.trans h.rel
  have h4 := h.hits
  have h5 := h.model.elem.1
  have h6 := (P S hβ).P_mem
  unfold Ref Table
  zfdef [definable_le (P S hβ)]

/-- The labels are the conditions in the submodel. -/
noncomputable def labels (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (N ∩ (P S hβ).P) {∅}

theorem pair_labels {s y : ZFSet.{u}} :
    ZFSet.pair s y ∈ labels S hβ N ↔ s ∈ N ∧ s ∈ (P S hβ).P ∧ y = ∅ := by
  simp [labels, and_assoc]

private theorem rules (h : Ctx M.carrier θ N I J e H) (hS : Stage S hβ θ N)
    (hw : w ∈ M.carrier)
    (hwf : ZFSet.IsFunc ZFSet.omega (N ∩ β) w) (hinc : ∀ i : ℕ, stage w i ∈ stage w (i + 1))
    (hcof : ∀ γ ∈ N, γ ∈ β → ∃ i : ℕ, γ ∈ stage w i) (hf : f ∈ M.carrier)
    (hfs : IsSurjection ZFSet.omega (ZFSet.prod N ZFSet.omega) f)
    (ih : ∀ l (hl : l ∈ insert κ κ), l ∈ β → l ∈ N → Extends S N I J e H hl) :
    Rules S hβ θ N w (labels S hβ N) (GuardS S I J e H N w) (fun _ _ _ ↦ True)
      (fun _ _ _ ↦ True) (Ref S hβ I J e H N f) := by
  have hm := h.model
  have hN := hm.elem.1
  have info (i : ℕ) : stage w i ∈ N ∧ stage w i ∈ β :=
    ZFSet.mem_inter.mp (apply_mem_codomain hwf (zfNat_mem_omega i))
  have sub (i : ℕ) : stage w i ⊆ β := (csIter_isOrdinal S hβ).isTransitive _ (info i).2
  have grow (i : ℕ) : stage w i ⊆ stage w (i + 1) :=
    ((csIter_isOrdinal S hβ).mem (info (i + 1)).2).isTransitive _ (hinc i)
  have h0 : (∅ : ZFSet.{u}) ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, h.index⟩
  exact
  { model := hm
    mem := hw
    func := hwf
    inc := hinc
    cof := hcof
    labels := prod_mem (inter_mem hN (P S hβ).P_mem) (singleton_mem (empty_mem _))
    labels_sub := fun x hx ↦ by
      obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain rfl := ZFSet.mem_singleton.mp hy
      exact hm.pair (ZFSet.mem_inter.mp hs).1 h0
    label := fun x hx ↦ by
      obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain rfl := ZFSet.mem_singleton.mp hy
      exact ⟨s, (ZFSet.mem_inter.mp hs).2, (ZFSet.mem_inter.mp hs).1, ∅, empty_mem _, rfl⟩
    goodDef := definable_guardS h hw
    supDef := by zfdef
    preDef := by zfdef
    refDef := definable_ref h hf
    preMono := fun _ _ ↦ trivial
    supMono := fun _ _ ↦ trivial
    mixed := fun i hi q hq hd ↦ by
      refine (guardS_iff hwf hi).mpr (.of_dense fun v hv ↦ ?_)
      obtain ⟨v', e, h1, h2, h3⟩ := hd v hv
      exact ⟨v', e, h1, h2, (guardS_iff hwf hi).mp h3⟩
    refine_ := fun i hi q s y a hq hG hs haq has _ ↦ by
      obtain ⟨hsN, hsP, rfl⟩ := pair_labels.mp hs
      have hki := hS.earlier hm hi (sub i) (info i).1
      obtain ⟨D, hD, n, hn, hfi⟩ := ZFSet.mem_prod.mp
        (apply_mem_codomain hfs.1 (zfNat_mem_omega i))
      have hfi' : ZFSet.pair (zfNat i) (ZFSet.pair D n) ∈ f := hfi ▸ pair_apply_mem
        (isFunction_of_isFunc hfs.1) ((dom_eq_of_isFunc hfs.1).symm ▸ zfNat_mem_omega i)
      have huniq {D' n' : ZFSet.{u}} (h : ZFSet.pair (zfNat i) (ZFSet.pair D' n') ∈ f) :
          D' = D ∧ n' = n :=
        ZFSet.pair_inj.mp ((isFunction_of_isFunc hfs.1).2 _ _ _ h hfi')
      by_cases hT : Table I J e (P S hβ) D
      · obtain ⟨a', ha', s', hs', hle, has', j, hj, hjD, hnj⟩ :=
          projected_choice h (sub i) (info i).1 hS.carrier hS.order hki.carrier hki.order hsN hD
            hsP hq ((guardS_iff hwf hi).mp hG) haq has hT hn
        refine ⟨a', s', ∅, ha', pair_labels.mpr ⟨hs', hle.mem_left, rfl⟩, hle, has', trivial,
          fun D' _ n' _ h' _ ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := huniq h'
        exact ⟨s', hm.trans hs', j, hj, rfl, hjD, hnj⟩
      · refine ⟨a, s, ∅, .refl haq.mem_left, hs, .refl hsP, has, trivial,
          fun D' _ n' _ h' hT' ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := huniq h'
        exact (hT hT').elim
    extend := fun i hi hi' q s y a hq hG hs _ ↦ by
      obtain ⟨hsN, hsP, rfl⟩ := pair_labels.mp hs
      obtain ⟨r, hr, hrG⟩ := ih _ hi' (info (i + 1)).2 (info (i + 1)).1 hi (grow i) (info i).1 hq
        ((guardS_iff hwf hi).mp hG) (hm.restrict_mem hsN (info (i + 1)).1) (res_mem hi' hsP)
      exact ⟨r, hr, (guardS_iff hwf hi').mpr hrG, fun _ _ _ _ _ ↦ trivial⟩ }

/-- A table which is entered by the conditions below members of a dense set. -/
theorem exists_dense_table {Q : ForcingPoset M.carrier} (h : Ctx M.carrier θ N I J e H)
    (hP : Q.P ∈ N) (hL : Q.le ∈ N) (hD : D ∈ N) (hDd : Q.IsDense D) :
    ∃ Z ∈ N, Table I J e Q Z ∧ ∀ s i, ZFSet.pair s i ∈ Z → ∃ d ∈ D, Q.Le s d := by
  refine ⟨ZFSet.sep (fun z ↦ ∃ s ∈ Q.P, ∃ i ∈ I, z = ZFSet.pair s i ∧ ∃ d ∈ D, Q.Le s d)
    (ZFSet.prod Q.P I), ?_, fun R hR m hm ↦ ?_, fun s i hs ↦ ?_⟩
  · exact h.model.sep (h.prod hP h.index) (.bex 1 (.bex 3 ((PureDelta0.isPair 1 0 2).and
      (.bex 5 (PureDelta0.pair_mem 2 0 7))))) [Q.P, I, D, Q.le] (by simp [hP, hL, hD, h.index])
      fun _ _ ↦ Iff.rfl
  · obtain ⟨d, hd, hdR⟩ := hDd R hR
    obtain ⟨i, hi, he⟩ := h.full m hm
    exact ⟨i, hi, he, d, hdR.mem_left, hdR, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hdR.mem_left, hi⟩, d, hdR.mem_left, i, hi, rfl, d, hd, .refl hdR.mem_left⟩⟩
  · obtain ⟨-, s', -, i', -, he, h⟩ := ZFSet.mem_sep.mp hs
    exact (ZFSet.pair_inj.mp he).1 ▸ h

/-- The limit step, including the empty iteration. -/
theorem extends_limit (h : Ctx M.carrier θ N I J e H) (hS : Stage S hβ θ N)
    (hlim : ∀ γ ∈ β, insert γ γ ∈ β)
    (ih : ∀ l (hl : l ∈ insert κ κ), l ∈ β → l ∈ N → Extends S N I J e H hl) :
    Extends S N I J e H hβ := by
  intro k q p hk hkb hkN hq hG hpN hp
  have hm := h.model
  have hN := hm.elem.1
  have hb := csIter_isOrdinal S hβ
  rcases (csIter_isOrdinal S hk).mem_trichotomous hb with hlt | rfl | hgt
  · obtain ⟨w, hw, hwf, hz, hi, hc⟩ := csIter_limit_cofinal_seq hm.mem hm.regular hm.omega hm.elem
      (csIter_mem_M S hβ) hb hlim hlt hkN
    obtain ⟨f, hf, hfs⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hN omega_mem) omega_mem
      (ZFSet.pair_mem_prod.mpr ⟨hkN, zfNat_mem_omega 0⟩)
      (isCountableIn_prod hN omega_mem hm.elem.2.1 isCountableIn_omega)
    have hz' : stage w 0 = k := hz
    subst k
    have L := rules h hS hw hwf hi hc hf hfs ih
    have h0 : (∅ : ZFSet.{u}) ∈ N :=
      elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, h.index⟩
    obtain ⟨r, hrP, hres, hbelow, hr⟩ := L.exists_fusion (p := p) (q₀ := q) hq
      ((guardS_iff hwf hk).mpr hG) (pair_labels.mpr ⟨hpN, hp, rfl⟩)
      (pair_labels.mpr ⟨hpN, hp, rfl⟩) (pair_labels.mpr ⟨h0, (P S hβ).one_mem_P, rfl⟩)
      (fun _ _ ↦ trivial) (fun _ _ ↦ trivial)
    have key (G) (hGg : IsGeneric (P S hβ) G) (hrG : r ∈ G) (D) (hD : D ∈ N)
        (hT : Table I J e (P S hβ) D) (n) (hn : n ∈ ZFSet.omega) :
        ∃ s ∈ G, s ∈ N ∧ ∃ j ∈ I, ZFSet.pair s j ∈ D ∧ ZFSet.pair n j ∈ H := by
      obtain ⟨x, h1, h2, h3, -, -⟩ := hr G hGg hrG
      obtain ⟨i, hi, hif⟩ := hfs.2 _ (ZFSet.pair_mem_prod.mpr ⟨hD, hn⟩)
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨s, -, j, hj, hx, h4⟩ := h3 i D hD n hn hif hT
      exact ⟨s, h2 _ _ _ hx, (pair_labels.mp (hx ▸ h1 (i + 1))).1, j, hj, h4⟩
    refine ⟨r, ⟨hres, RandomGuess.isNGeneric_of_generic hm ⟨hS.carrier, hS.order⟩ hrP
      fun G hGg hrG D hD hDd ↦ ?_, fun v _ hvr hvp ↦ hbelow v hvr
        (proj_le hk hvp (res_mem hk hp))⟩, fun D hD hT n hn v hv hvr ↦ ?_⟩
    · obtain ⟨Z, hZ, hZT, hZs⟩ := exists_dense_table h hS.carrier hS.order hD hDd
      obtain ⟨s, hs, hsN, j, -, hj, -⟩ := key G hGg hrG Z hZ hZT _ (zfNat_mem_omega 0)
      exact ⟨s, hsN, hs, hZs s j hj⟩
    · obtain ⟨G, hGg, hvG⟩ := exists_generic M (P S hβ) hv
      obtain ⟨s, hs, -, j, hj, h1, h2⟩ := key G hGg (hGg.upward hvG hrP hvr) D hD hT n hn
      obtain ⟨u, hu, huv, hus⟩ := hGg.directed hvG hs
      exact ⟨u, hGg.subset hu, huv, s, hGg.subset hs, hus, j, hj, h1, h2⟩
  · refine ⟨q, ⟨res_self hq.1, hq, fun v _ _ hv ↦ ?_⟩, hG⟩
    rwa [res_self hp] at hv
  · exact (ZFSet.mem_irrefl β (hkb hgt)).elim

/-- For an iteration of limit length it suffices to prove the successor step. -/
theorem extends_of_succ (S : CSIterSpec M κ) (h : Ctx M.carrier θ N I J e H)
    (hS : Stage S (ZFSet.mem_insert κ κ) θ N) (hκN : κ ∈ N)
    (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hsucc : ∀ γ (hγ : γ ∈ κ), γ ∈ N → Extends S N I J e H (ZFSet.mem_insert_of_mem _ hγ) →
      Extends S N I J e H (ZFSet.mem_insert_of_mem _ (hlim γ hγ))) :
    ∀ {α : ZFSet.{u}} (hα : α ∈ insert κ κ), α ∈ N → Extends S N I J e H hα := by
  intro α
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    intro hα hαN
    have ha := csIter_isOrdinal S hα
    have hακ : α ⊆ κ := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | hακ
      · exact fun _ h ↦ h
      · exact (csIter_isOrdinal S (ZFSet.mem_insert κ κ)).isTransitive _ hακ
    change Extends S N I J e H hα
    rcases Classical.em (∀ γ ∈ α, insert γ γ ∈ α) with hl | hl
    · refine extends_limit h (hS.earlier h.model hα hακ hαN) hl fun δ hδ hd hδN ↦ ?_
      exact ih δ.rank (hrk ▸ ZFSet.rank_lt_of_mem hd) rfl hδ hδN
    push Not at hl
    obtain ⟨γ, hg, hnot⟩ := hl
    have heq : α = insert γ γ := by
      rcases (ZFSet.isOrdinal_succ (ha.mem hg)).mem_trichotomous ha with h | h | h
      · exact (hnot h).elim
      · exact h.symm
      rcases ZFSet.mem_insert_iff.mp h with hEq | hlt
      · exact (ZFSet.mem_irrefl α (hEq ▸ hg)).elim
      exact (ZFSet.mem_irrefl α (ha.isTransitive.mem_trans hlt hg)).elim
    subst α
    have hγ := csIter_subset_kappa S hα hg
    have hγN : γ ∈ N := LaverHitting.predecessor h.model hαN
    change Extends S N I J e H (ZFSet.mem_insert_of_mem _ (hlim γ hγ))
    exact hsucc γ hγ hγN (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hg) rfl
      (ZFSet.mem_insert_of_mem _ hγ) hγN)

end TopologyByExample.Forcing.GradedFull
