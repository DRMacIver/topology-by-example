/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Simultaneous interpretations

Let `E` interpret a table `D` of names below a condition `p`. For all numbers `i` simultaneously we
choose, densely often, conditions which meet a given requirement of index `i`, which agree with `E`
up to `i` below `p`, and new interpretations below these conditions. All choices are made in a given
countable elementary submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
  {θ N I C W W₁ D D' E F H X k p r s v x y a i : ZFSet.{u}}

/-! ### Tables given by relations -/

/-- The set of triples `(v, (x, a))` which satisfy the relation. -/
noncomputable def tabSet (P I C : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :
    ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ v ∈ P, ∃ x ∈ I, ∃ a ∈ C, ∃ y ∈ ZFSet.prod I C, y = ZFSet.pair x a ∧
    z = ZFSet.pair v y ∧ R v x a) (ZFSet.prod P (ZFSet.prod I C))

/-- Elements of the set of triples. -/
theorem mem_tabSet {P : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} :
    ZFSet.pair v (ZFSet.pair x a) ∈ tabSet P I C R ↔ v ∈ P ∧ x ∈ I ∧ a ∈ C ∧ R v x a := by
  constructor
  · intro h
    obtain ⟨-, v', hv, x', hx, a', ha, y, -, rfl, he, hR⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨hv, hx, ha, hR⟩
  · rintro ⟨hv, hx, ha, hR⟩
    have hy := ZFSet.pair_mem_prod.mpr ⟨hx, ha⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hv, hy⟩, v, hv, x, hx, a, ha, _, hy, rfl, rfl,
      hR⟩

/-- A relation with the properties of a table gives a table. -/
theorem table_tabSet {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h₁ : ∀ v w x a, Q.Le w v → R v x a → R w x a)
    (h₂ : ∀ v x a b, R v x a → R v x b → a = b) (h₃ : ∀ v x a, R v x a → ZFSet.pair x a ∈ W)
    (h₄ : ∀ v ∈ Q.P, ∀ x ∈ I, ∃ w, Q.Le w v ∧ ∃ a ∈ C, R w x a) :
    Table Q I C W (tabSet Q.P I C R) where
  sub := ZFSet.sep_subset
  down {v w z} hle h := by
    obtain ⟨-, v', -, x, -, a, -, y, -, rfl, he, -⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨-, hx, ha, hR⟩ := mem_tabSet.mp h
    exact mem_tabSet.mpr ⟨hle.mem_left, hx, ha, h₁ _ _ _ _ hle hR⟩
  unique h h' := h₂ _ _ _ _ (mem_tabSet.mp h).2.2.2 (mem_tabSet.mp h').2.2.2
  small h := h₃ _ _ _ (mem_tabSet.mp h).2.2.2
  dense v hv x hx := by
    obtain ⟨w, hw, a, ha, h⟩ := h₄ v hv x hx
    exact ⟨w, a, hw, mem_tabSet.mpr ⟨hw.mem_left, hx, ha, h⟩⟩

/-- The section of a table at the first index `i`. -/
noncomputable def sec (P C H i : ZFSet.{u}) : ZFSet.{u} :=
  tabSet P grid C fun v x a ↦ ZFSet.pair v (ZFSet.pair (ZFSet.pair i x) a) ∈ H

/-- The pairs of a pair `(i, x)` and `a` for which `(x, a)` belongs to `W`. -/
noncomputable def lift₂ (C W : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ i ∈ ZFSet.omega, ∃ x ∈ grid, ∃ a ∈ C, ∃ y ∈ ZFSet.prod ZFSet.omega grid,
    y = ZFSet.pair i x ∧ z = ZFSet.pair y a ∧ ZFSet.pair x a ∈ W)
    (ZFSet.prod (ZFSet.prod ZFSet.omega grid) C)

/-- Elements of this set. -/
theorem mem_lift₂ : ZFSet.pair (ZFSet.pair i x) a ∈ lift₂ C W ↔
    i ∈ ZFSet.omega ∧ x ∈ grid ∧ a ∈ C ∧ ZFSet.pair x a ∈ W := by
  constructor
  · intro h
    obtain ⟨-, i', hi, x', hx, a', ha, y, -, rfl, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨hi, hx, ha, h⟩
  · rintro ⟨hi, hx, ha, h⟩
    have hy := ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, ha⟩, i, hi, x, hx, a, ha, _, hy, rfl, rfl,
      h⟩

/-- Sections of tables are tables. -/
theorem table_sec (h : Table P (ZFSet.prod ZFSet.omega grid) C (lift₂ C W) H)
    (hi : i ∈ ZFSet.omega) : Table P grid C W (sec P.P C H i) :=
  table_tabSet (fun _ _ _ _ hle h' ↦ h.down hle h') (fun _ _ _ _ h1 h2 ↦ h.unique h1 h2)
    (fun _ _ _ h' ↦ (mem_lift₂.mp (h.small h')).2.2.2) fun v hv x hx ↦ by
      obtain ⟨w, a, h1, h2⟩ := h.dense v hv _ (ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩)
      exact ⟨w, h1, a, (h.mem h2).2.2, h2⟩

/-- Membership in a section. -/
theorem mem_sec (h : Table P (ZFSet.prod ZFSet.omega grid) C (lift₂ C W) H) :
    ZFSet.pair v (ZFSet.pair x a) ∈ sec P.P C H i ↔
      ZFSet.pair v (ZFSet.pair (ZFSet.pair i x) a) ∈ H := by
  refine ⟨fun h' ↦ (mem_tabSet.mp h').2.2.2, fun h' ↦ ?_⟩
  obtain ⟨h1, h2, h3⟩ := h.mem h'
  exact mem_tabSet.mpr ⟨h1, (ZFSet.pair_mem_prod.mp h2).2, h3, h'⟩

/-! ### Choosing conditions and interpretations -/

/-- The condition `r` meets the requirement of index `i`, decides the values of `D'` up to `i`, and
below `s` it extends `p` and agrees with the given interpretation. -/
def Choice (C : ZFSet.{u}) (P Q : ForcingPoset V) (k E D D' p s v i r : ZFSet.{u}) : Prop :=
  P.Le v (restrict r k) ∧ Decides C D' r i ∧
    ((P.Le v s ∧ Q.Le r p ∧ Agree C E D v r i) ∨ ∀ w ∈ P.P, P.Le w v → ¬ P.Le w s)

/-- Choices exist densely often. -/
theorem exists_choices (hk : k ∈ V) (h : Proj P Q k) (hC : C ∈ V) (hD : Table Q grid C W₁ D)
    (hDV : D ∈ V) (hD' : Table Q grid C W D') (hDV' : D' ∈ V) (hE : Table P grid C W₁ E)
    (hEV : E ∈ V) (hs : s ∈ P.P) (hp : p ∈ Q.P) (hr : Reads C P Q k E D s p) (hX : X ∈ V)
    (hXd : ∀ i r r', ZFSet.pair i r ∈ X → Q.Le r' r → ZFSet.pair i r' ∈ X)
    (hXs : ∀ i ∈ ZFSet.omega, ∀ r ∈ Q.P, ∃ r', Q.Le r' r ∧ ZFSet.pair i r' ∈ X) :
    ∃ F ∈ V, Table P ZFSet.omega Q.P X F ∧
      ∀ v i r, ZFSet.pair v (ZFSet.pair i r) ∈ F → Choice C P Q k E D D' p s v i r := by
  have hP := P.P_mem
  have hQ := Q.P_mem
  have hL := definable_le P
  have hLQ := definable_le Q
  have hsV := trans hP hs
  have hpV := trans hQ hp
  obtain ⟨F, hF, h1, h2⟩ := exists_table (P := P) (W := X) omega_mem hQ
    (R := fun v i r ↦ ZFSet.pair i r ∈ X ∧ Choice C P Q k E D D' p s v i r)
    (by unfold Choice Decides Agree; zfdef [hL, hLQ]) (fun _ _ _ h ↦ h.1) fun t ht i hi ↦ by
      -- Strengthen a condition so that it meets the requirement and decides the values.
      have key (r : ZFSet.{u}) (hr : r ∈ Q.P) : ∃ r', Q.Le r' r ∧ ZFSet.pair i r' ∈ X ∧
          Decides C D' r' i := by
        obtain ⟨r₁, h3, h4⟩ := hXs i hi r hr
        obtain ⟨r₂, h5, h6⟩ := hD'.exists_decides hi h3.mem_left
        exact ⟨r₂, h5.trans h3, hXd _ _ _ h4 h5, h6⟩
      by_cases hc : ∃ w, P.Le w t ∧ P.Le w s
      · obtain ⟨w, hwt, hws⟩ := hc
        obtain ⟨r, hrQ, hrp, hrw, ha⟩ := hr i hi w hwt.mem_left hws
        obtain ⟨r', h3, h4, h5⟩ := key r hrQ
        have h6 := h.mono h3
        exact ⟨_, h6.trans (hrw.trans hwt), r', h3.mem_left, h4, .refl h6.mem_left, h5,
          .inl ⟨h6.trans (hrw.trans hws), h3.trans hrp, ha.mono hE hD h6 h3⟩⟩
      · obtain ⟨r, h3, h4⟩ := h.glue Q.one_mem_P (h.top ht)
        obtain ⟨r', h5, h6, h7⟩ := key r h3.mem_left
        have h8 := h.mono h5
        rw [h4] at h8
        exact ⟨_, h8, r', h5.mem_left, h6, .refl h8.mem_left, h7,
          .inr fun w _ h9 h10 ↦ hc ⟨w, h9.trans h8, h10⟩⟩
  refine ⟨F, hF, h1, fun v i r h' ↦ ?_⟩
  obtain ⟨u, h3, -, h4, h5, h6⟩ := h2 v i r h'
  refine ⟨h3.trans h4, h5, h6.imp (fun ⟨h7, h8, h9⟩ ↦ ⟨h3.trans h7, h8, fun e he m hm ↦ ?_⟩)
    fun h7 w hw h8 ↦ h7 w hw (h8.trans h3)⟩
  obtain ⟨a, ha, h10, h11⟩ := h9 e he m hm
  exact ⟨a, ha, hE.down h3 h10, h11⟩

/-- Interpretations below all choices exist simultaneously. -/
theorem exists_sections (hk : k ∈ V) (h : Proj P Q k) (hC : C ∈ V) (hW : W ∈ V)
    (hD : Table Q grid C W D) (hDV : D ∈ V) (hF : Table P ZFSet.omega Q.P X F) (hFV : F ∈ V)
    (hle : ∀ v i r, ZFSet.pair v (ZFSet.pair i r) ∈ F → P.Le v (restrict r k)) :
    ∃ H ∈ V, Table P (ZFSet.prod ZFSet.omega grid) C (lift₂ C W) H ∧
      ∀ v i r, ZFSet.pair v (ZFSet.pair i r) ∈ F → Reads C P Q k (sec P.P C H i) D v r := by
  have hP := P.P_mem
  have hQ := Q.P_mem
  have hL := P.le_mem
  have hLQ := Q.le_mem
  have hω : ZFSet.omega ∈ V := omega_mem
  have hg : grid ∈ V := prod_mem hω hω
  have hres : resSet P Q k ∈ V := pairSep_mem (by zfdef) hQ hP
  let J := ZFSet.prod P.P (ZFSet.prod grid C)
  have hJ : J ∈ V := prod_mem hP (prod_mem hg hC)
  have hB : powersetIn V J ∈ V := powersetIn_mem hJ
  let Φ (i X : ZFSet.{u}) : Prop := TableB P.P P.le J grid C W X ∧ ∀ v ∈ P.P, ∀ r ∈ Q.P,
    ZFSet.pair v (ZFSet.pair i r) ∈ F →
      ReadsB ZFSet.omega grid C P.P P.le Q.P Q.le (resSet P Q k) X D v r
  have hΦ : Definable2 V Φ := by
    unfold Φ TableB ReadsB
    zfdef
  obtain ⟨f, hf, hff, hfΦ⟩ := exists_selector_of_definable hω hB hΦ fun i hi ↦ by
    have hiV := trans hω hi
    let F' := ZFSet.pairSep (fun v r ↦ ZFSet.pair v (ZFSet.pair i r) ∈ F) P.P Q.P
    have hF' : F' ∈ V := pairSep_mem (by zfdef) hP hQ
    have hm {v r} : ZFSet.pair v r ∈ F' ↔ ZFSet.pair v (ZFSet.pair i r) ∈ F := by
      constructor
      · intro h'
        obtain ⟨_, _, _, _, he, h'⟩ := ZFSet.mem_pairSep.mp h'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact h'
      · exact fun h' ↦ ZFSet.mem_pairSep.mpr ⟨v, (hF.mem h').1, r, (hF.mem h').2.2, rfl, h'⟩
    have hS : Start P Q k F' := by
      refine ⟨fun z hz ↦ ?_, fun h1 h2 ↦ hm.mpr (hF.down h1 (hm.mp h2)),
        fun h1 h2 ↦ hF.unique (hm.mp h1) (hm.mp h2), fun s hs ↦ ?_, fun h1 ↦ hle _ _ _ (hm.mp h1)⟩
      · obtain ⟨v, hv, r, hr, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hv, hr⟩
      · obtain ⟨v, r, h1, h2⟩ := hF.dense s hs i hi
        exact ⟨v, r, h1, hm.mpr h2⟩
    obtain ⟨X, hX, h1, h2⟩ := exists_reads hk h hC hD hDV hS hF'
    exact ⟨X, (mem_powersetIn hJ).mpr ⟨hX, h1.sub⟩, tableB_iff.mpr h1, fun v _ r _ h3 ↦
      (readsB_iff h).mpr (h2 v r (hm.mpr h3))⟩
  have hfn := isFunction_of_isFunc hff
  have hT (i) (hi : i ∈ ZFSet.omega) : Table P grid C W (apply f i) := tableB_iff.mp (hfΦ i hi).1
  let R (v y a : ZFSet.{u}) : Prop := ∃ i ∈ ZFSet.omega, ∃ x ∈ grid, y = ZFSet.pair i x ∧
    ∃ X ∈ powersetIn V J, ZFSet.pair i X ∈ f ∧ ZFSet.pair v (ZFSet.pair x a) ∈ X
  have hR {v i x a} : R v (ZFSet.pair i x) a ↔ i ∈ ZFSet.omega ∧ x ∈ grid ∧
      ZFSet.pair v (ZFSet.pair x a) ∈ apply f i := by
    constructor
    · rintro ⟨i', hi, x', hx, he, X, -, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hi, hx, (apply_eq_of_mem hfn h1).symm ▸ h2⟩
    · rintro ⟨hi, hx, h1⟩
      exact ⟨i, hi, x, hx, rfl, _, apply_mem_codomain hff hi,
        pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hi), h1⟩
  let H := tabSet P.P (ZFSet.prod ZFSet.omega grid) C R
  have hI : ZFSet.prod ZFSet.omega grid ∈ V := prod_mem hω hg
  have hIC := prod_mem hI hC
  have hH : H ∈ V := sep_mem_of_definable (by unfold R; zfdef) (prod_mem hP hIC)
  have hHT : Table P (ZFSet.prod ZFSet.omega grid) C (lift₂ C W) H := by
    refine table_tabSet ?_ ?_ ?_ ?_
    · rintro v w _ a hle ⟨i, hi, x, hx, rfl, h1⟩
      have h1 := (hR.mp ⟨i, hi, x, hx, rfl, h1⟩).2.2
      exact hR.mpr ⟨hi, hx, (hT i hi).down hle h1⟩
    · rintro v _ a b ⟨i, hi, x, hx, rfl, h1⟩ h2
      have h1 := (hR.mp ⟨i, hi, x, hx, rfl, h1⟩).2.2
      exact (hT i hi).unique h1 (hR.mp h2).2.2
    · rintro v _ a ⟨i, hi, x, hx, rfl, h1⟩
      have h1 := (hR.mp ⟨i, hi, x, hx, rfl, h1⟩).2.2
      exact mem_lift₂.mpr ⟨hi, hx, ((hT i hi).mem h1).2.2, (hT i hi).small h1⟩
    · intro v hv y hy
      obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨w, a, h1, h2⟩ := (hT i hi).dense v hv x hx
      exact ⟨w, h1, a, ((hT i hi).mem h2).2.2, hR.mpr ⟨hi, hx, h2⟩⟩
  refine ⟨H, hH, hHT, fun v i r h' ↦ ?_⟩
  obtain ⟨hv, hi, hr⟩ := hF.mem h'
  have he : sec P.P C H i = apply f i := by
    ext z
    constructor
    · intro hz
      unfold sec tabSet at hz
      obtain ⟨u, -, x, -, a, -, y, -, rfl, rfl, h1⟩ := (ZFSet.mem_sep.mp hz).2
      exact (hR.mp (mem_tabSet.mp h1).2.2.2).2.2
    · intro hz
      obtain ⟨u, hu, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((hT i hi).sub hz)
      obtain ⟨x, hx, a, ha, rfl⟩ := ZFSet.mem_prod.mp hy
      exact mem_tabSet.mpr ⟨hu, hx, ha, mem_tabSet.mpr ⟨hu, ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩, ha,
        hR.mpr ⟨hi, hx, hz⟩⟩⟩
  rw [he]
  exact (readsB_iff h).mp ((hfΦ i hi).2 v hv r hr h')

/-- **Simultaneous interpretations in a submodel.** -/
theorem exists_plans (hm : Model V θ N) (hPN : Has N P) (hQN : Has N Q) (hk : k ∈ N)
    (h : Proj P Q k) (hC : C ∈ N) (hW : W ∈ N) (hD : Table Q grid C W₁ D) (hDN : D ∈ N)
    (hD' : Table Q grid C W D') (hDN' : D' ∈ N) (hE : Table P grid C W₁ E) (hEN : E ∈ N)
    (hs : s ∈ P.P) (hsN : s ∈ N) (hp : p ∈ Q.P) (hpN : p ∈ N) (hr : Reads C P Q k E D s p)
    (hX : X ∈ N) (hXd : ∀ i r r', ZFSet.pair i r ∈ X → Q.Le r' r → ZFSet.pair i r' ∈ X)
    (hXs : ∀ i ∈ ZFSet.omega, ∀ r ∈ Q.P, ∃ r', Q.Le r' r ∧ ZFSet.pair i r' ∈ X) :
    ∃ F ∈ N, ∃ H ∈ N, Table P ZFSet.omega Q.P X F ∧
      Table P (ZFSet.prod ZFSet.omega grid) C (lift₂ C W) H ∧
      ∀ v i r, ZFSet.pair v (ZFSet.pair i r) ∈ F → Choice C P Q k E D D' p s v i r ∧
        Reads C P Q k (sec P.P C H i) D' v r := by
  have hne : ∃ a, a ∈ N := ⟨_, hk⟩
  have hω := omega_in hm hPN
  have hg := grid_in hm hPN
  have hres := resSet_in hm hPN hQN hk
  obtain ⟨hPc, hPo⟩ := hPN
  obtain ⟨hQc, hQo⟩ := hQN
  have hJ := prod_in hm hPc (prod_in hm hω hQc)
  obtain ⟨F₀, hF₀, h1, h2⟩ := exists_choices (hm.trans hk) h (hm.trans hC) hD (hm.trans hDN) hD'
    (hm.trans hDN') hE (hm.trans hEN) hs hp hr (hm.trans hX) hXd hXs
  -- The relation between conditions, by a bounded formula.
  let K (v i r : ZFSet.{u}) : Prop :=
    (∃ t ∈ P.P, ZFSet.pair r t ∈ resSet P Q k ∧ ZFSet.pair v t ∈ P.le) ∧
    (∀ e ∈ i, ∀ m ∈ i, ∃ a ∈ C, ∃ x ∈ grid, x = ZFSet.pair e m ∧
      ZFSet.pair r (ZFSet.pair x a) ∈ D') ∧
    ((ZFSet.pair v s ∈ P.le ∧ ZFSet.pair r p ∈ Q.le ∧ ∀ e ∈ i, ∀ m ∈ i, ∃ a ∈ C, ∃ x ∈ grid,
      x = ZFSet.pair e m ∧ ZFSet.pair v (ZFSet.pair x a) ∈ E ∧ ZFSet.pair r (ZFSet.pair x a) ∈ D) ∨
      ∀ w ∈ P.P, ZFSet.pair w v ∈ P.le → ¬ ZFSet.pair w s ∈ P.le)
  have hK {v i r} (hi : i ∈ ZFSet.omega) (hrQ : r ∈ Q.P) :
      K v i r ↔ Choice C P Q k E D D' p s v i r := by
    have hx {e m} (he : e ∈ i) (hm : m ∈ i) : ZFSet.pair e m ∈ grid :=
      ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hi he,
        isOrdinal_omega.isTransitive _ hi hm⟩
    refine and_congr ⟨?_, ?_⟩ (and_congr ?_ (or_congr (and_congr_right fun _ ↦
      and_congr_right fun _ ↦ ?_) Iff.rfl))
    · rintro ⟨t, -, h3, h4⟩
      exact ((mem_resSet h).mp h3).2 ▸ h4
    · exact fun h3 ↦ ⟨_, h.res hrQ, (mem_resSet h).mpr ⟨hrQ, rfl⟩, h3⟩
    · refine forall₂_congr fun e he ↦ forall₂_congr fun m hm ↦ exists_congr fun a ↦
        and_congr_right fun _ ↦ ⟨?_, fun h3 ↦ ⟨_, hx he hm, rfl, h3⟩⟩
      rintro ⟨x, -, rfl, h3⟩
      exact h3
    · refine forall₂_congr fun e he ↦ forall₂_congr fun m hm ↦ exists_congr fun a ↦
        and_congr_right fun _ ↦ ⟨?_, fun h3 ↦ ⟨_, hx he hm, rfl, h3⟩⟩
      rintro ⟨x, -, rfl, h3⟩
      exact h3
  obtain ⟨F, hF, h3, h4⟩ := exists_mem_model hm hJ (R := fun F ↦
    TableB P.P P.le (ZFSet.prod P.P (ZFSet.prod ZFSet.omega Q.P)) ZFSet.omega Q.P X F ∧
    ∀ v ∈ P.P, ∀ i ∈ ZFSet.omega, ∀ r ∈ Q.P, ZFSet.pair v (ZFSet.pair i r) ∈ F → K v i r)
    (by unfold K TableB; bdef hne) hF₀ h1.sub ⟨tableB_iff.mpr h1, fun v _ i hi r hr h' ↦
      (hK hi hr).mpr (h2 v i r h')⟩
  have h3 := tableB_iff.mp h3
  have h5 (v i r) (h' : ZFSet.pair v (ZFSet.pair i r) ∈ F) : Choice C P Q k E D D' p s v i r := by
    obtain ⟨hv, hi, hr⟩ := h3.mem h'
    exact (hK hi hr).mp (h4 v hv i hi r hr h')
  obtain ⟨H₀, hH₀, h6, h7⟩ := exists_sections (hm.trans hk) h (hm.trans hC) (hm.trans hW) hD'
    (hm.trans hDN') h3 (hm.trans hF) fun v i r h' ↦ (h5 v i r h').1
  have hI := prod_in hm hω hg
  have hIC := prod_in hm hI hC
  have hJ' := prod_in hm hPc hIC
  have hl : lift₂ C W ∈ N := sep_mem_model hm hIC (by bdef hne)
  let L (H v i r : ZFSet.{u}) : Prop := ∀ j ∈ ZFSet.omega, ∀ s' ∈ P.P, ZFSet.pair s' v ∈ P.le →
    ∃ r' ∈ Q.P, ZFSet.pair r' r ∈ Q.le ∧ ∃ t ∈ P.P, ZFSet.pair r' t ∈ resSet P Q k ∧
      ZFSet.pair t s' ∈ P.le ∧ ∀ e ∈ j, ∀ m ∈ j, ∃ a ∈ C, ∃ x ∈ grid, x = ZFSet.pair e m ∧
        (∃ y ∈ ZFSet.prod ZFSet.omega grid, y = ZFSet.pair i x ∧
          ZFSet.pair t (ZFSet.pair y a) ∈ H) ∧ ZFSet.pair r' (ZFSet.pair x a) ∈ D'
  have hLr {H v i r} (hH : Table P (ZFSet.prod ZFSet.omega grid) C (lift₂ C W) H) :
      L H v i r ↔ Reads C P Q k (sec P.P C H i) D' v r := by
    rw [← readsB_iff h]
    refine forall₂_congr fun j _ ↦ forall₂_congr fun s' _ ↦ imp_congr_right fun _ ↦
      exists_congr fun r' ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun t ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          forall₂_congr fun e _ ↦ forall₂_congr fun m _ ↦ exists_congr fun a ↦
            and_congr_right fun _ ↦ exists_congr fun x ↦ and_congr_right fun _ ↦
              and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
    rw [mem_sec hH]
    constructor
    · rintro ⟨y, -, rfl, h'⟩
      exact h'
    · exact fun h' ↦ ⟨_, (hH.mem h').2.1, rfl, h'⟩
  obtain ⟨H, hH, h8, h9⟩ := exists_mem_model hm hJ' (R := fun H ↦
    TableB P.P P.le (ZFSet.prod P.P (ZFSet.prod (ZFSet.prod ZFSet.omega grid) C))
      (ZFSet.prod ZFSet.omega grid) C (lift₂ C W) H ∧
    ∀ v ∈ P.P, ∀ i ∈ ZFSet.omega, ∀ r ∈ Q.P, ZFSet.pair v (ZFSet.pair i r) ∈ F → L H v i r)
    (by unfold L TableB; bdef hne) hH₀ h6.sub ⟨tableB_iff.mpr h6, fun v _ i _ r _ h' ↦
      (hLr h6).mpr (h7 v i r h')⟩
  have h8 := tableB_iff.mp h8
  refine ⟨F, hF, H, hH, h3, h8, fun v i r h' ↦ ⟨h5 v i r h', ?_⟩⟩
  obtain ⟨hv, hi, hr⟩ := h3.mem h'
  exact (hLr h8).mp (h9 v hv i hi r hr h')

end TopologyByExample.Forcing.RandomGuess
