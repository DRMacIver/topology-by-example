/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Precaliber.Toolkit
public import TopologyByExample.Forcing.RandomSouslin.Points
public import TopologyByExample.Forcing.RandomSouslin.Random
public import TopologyByExample.Forcing.RandomBorel.CoinReading
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.Layer018
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.RandomSouslin.QSet
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure

/-!
# Names for sequences of numbers in the random extension

A sequence of numbers in an extension by random reals is given by a set of pairs of conditions and
places in a table. In the ground model there is a countable set of coins such that the conditions
supported by these coins decide the sequence. So almost everywhere the truth of an entry is a
measurable property of these coins, and it does not change under permutations of other coins.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTable

open TransitiveModel MeasureTheory Filter FilterMiller CccPrecaliber CoinReading

variable {M : CTM.{u}} {κ : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}
  {E e z p : ZFSet.{u}}

/-- The coordinate with the number `i` in the enumeration `e`. -/
noncomputable def coin (e : ZFSet.{u}) (i : ℕ) : ZFSet.{u} := place e i

private theorem coin_eq : coin.{u} = place := rfl

theorem coin_injective (hi : IsInjection ZFSet.omega κ e) : Function.Injective (coin e) :=
  place_injective hi

theorem pair_coin (hi : IsInjection ZFSet.omega κ e) (i : ℕ) :
    ZFSet.pair (en i) (coin e i) ∈ e := pair_place hi i

/-- The coordinate `y` belongs to the support of the condition `p`. -/
def Uses (M : Set ZFSet.{u}) (y p : ZFSet.{u}) : Prop := Supp M y p

theorem definable2_uses : Definable2 M.carrier (Uses M.carrier) := definable2_supp

/-- At the point `x` the table `E` contains the entry `z`. -/
def Reads (P E z : ZFSet.{u}) (x : ZFSet.{u} → Bool) : Prop :=
  ∃ p ∈ P, x ∈ randomSet p ∧ ZFSet.pair p z ∈ E

/-- The entries given by a condition are given by all stronger conditions. -/
def IsTable (P : ForcingPoset M.carrier) (E : ZFSet.{u}) : Prop :=
  ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E

/-- The support of the condition `p` is contained in the range of `e`. -/
def Within (M : Set ZFSet.{u}) (e p : ZFSet.{u}) : Prop :=
  ∀ y ∈ M, Uses M y p → ∃ i ∈ ZFSet.omega, ZFSet.pair i y ∈ e

theorem definable2_within : Definable2 M.carrier (Within M.carrier) := by
  unfold Within
  zfdef [definable2_uses]

/-- Each condition is supported by a countable set of coins. -/
theorem exists_within (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)
    (hp : p ∈ (randomPoset M.carrier κ hκ hω).P) :
    ∃ e ∈ funsIn M.carrier ZFSet.omega κ, Within M.carrier e p := by
  obtain ⟨e, he, T, -, rfl, -⟩ := (mem_randomPoset_P hκ hω).mp hp
  refine ⟨e, he, ?_⟩
  rintro y - ⟨e', -, T', -, h, n, hn, hy⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact ⟨n, hn, hy⟩

/-- The conditions which decide the entry `z` and are supported by the range of `e` are
predense. -/
def Supported (P : ForcingPoset M.carrier) (E e z : ZFSet.{u}) : Prop :=
  ∀ q ∈ P.P, ∃ p ∈ P.P, Dec P.P P.le E z p ∧ Within M.carrier e p ∧
    ∃ r ∈ P.P, ZFSet.pair r q ∈ P.le ∧ ZFSet.pair r p ∈ P.le

private theorem definable3_dec {P : ForcingPoset M.carrier} (hE : E ∈ M.carrier) :
    Definable2 M.carrier (Dec P.P P.le E) := by
  have hP := P.P_mem
  have hl := P.le_mem
  unfold Dec
  zfdef

theorem definable2_supported {P : ForcingPoset M.carrier} (hE : E ∈ M.carrier) :
    Definable2 M.carrier (Supported P E) := by
  have hP := P.P_mem
  have hl := P.le_mem
  unfold Supported
  zfdef [definable3_dec hE, definable2_within]

private theorem exists_dec {P : ForcingPoset M.carrier} (E z : ZFSet.{u}) {q : ZFSet.{u}}
    (hq : q ∈ P.P) : ∃ p ∈ P.P, P.Le p q ∧ Dec P.P P.le E z p := by
  by_cases h : ∃ r ∈ P.P, ZFSet.pair r q ∈ P.le ∧ ZFSet.pair r z ∈ E
  · obtain ⟨r, hr, hrq, h⟩ := h
    exact ⟨r, hr, hrq, .inl h⟩
  · push Not at h
    exact ⟨q, hq, .refl hq, .inr h⟩

/-- A sequence of sequences is decided by the conditions supported by a countable set of coins. -/
theorem exists_supported (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hE : E ∈ M.carrier)
    {c : ZFSet.{u}} (hc : c ∈ M.carrier) :
    ∃ e ∈ funsIn M.carrier ZFSet.omega κ, IsInjection ZFSet.omega κ e ∧ ZFSet.omega ⊆ ran e ∧
      ∀ z ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
        Supported (randomPoset M.carrier κ hκ hω) E e (ZFSet.pair c z) := by
  set P := randomPoset M.carrier κ hκ hω with hPdef
  have hP := P.P_mem
  have hl := P.le_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hww := prod_mem hw hw
  have hD := definable3_dec (P := P) hE
  let R (z A : ZFSet.{u}) : Prop := (∀ p ∈ A, Dec P.P P.le E (ZFSet.pair c z) p) ∧
    ∀ q ∈ P.P, ∃ p ∈ A, ∃ r ∈ P.P, ZFSet.pair r q ∈ P.le ∧ ZFSet.pair r p ∈ P.le
  obtain ⟨F, hF, hFf, hFs⟩ := Singular.select_rel hww (antichainsIn_mem P) (R := R)
      (by unfold R; zfdef [hD]) fun z hz ↦ by
    have hzM := trans hww hz
    obtain ⟨A, hA, hAD, hmax⟩ := exists_max_antichain_in_subset P
      (S := ZFSet.sep (Dec P.P P.le E (ZFSet.pair c z)) P.P)
      (sep_mem_of_definable (by zfdef [hD]) hP) ZFSet.sep_subset
    refine ⟨A, hA, fun p hp ↦ (ZFSet.mem_sep.mp (hAD hp)).2, fun q hq ↦ ?_⟩
    obtain ⟨p, hp, hpq, hd⟩ := exists_dec E (ZFSet.pair c z) hq
    obtain ⟨a, ha, r, hr, h1, h2⟩ := hmax p (ZFSet.mem_sep.mpr ⟨hp, hd⟩)
    exact ⟨a, ha, r, hr, h1.trans hpq, h2⟩
  have hone := P.one_mem_P
  change ZFSet.pair (idFunc ZFSet.omega.{u}) rndBinSeqs.{u} ∈ P.P at hone
  obtain ⟨e, he, hi, h0, -, hsub, -, hran, -⟩ := rnd_merge_F_supports hκ hω hone
    ((mem_funsIn hww (antichainsIn_mem P)).mpr ⟨hF, hFf⟩)
  refine ⟨e, he, hi, fun n hn ↦ h0 (mem_ran.mpr ⟨n, pair_mem_idFunc.mpr ⟨hn, rfl⟩⟩),
    fun z hz q hq ↦ ?_⟩
  obtain ⟨A, hzA, -⟩ := hFf.2 z hz
  obtain ⟨h1, h2⟩ := hFs z A hzA
  obtain ⟨p, hp, r, hr, hrq, hrp⟩ := h2 q hq
  have hpU : p ∈ ZFSet.sUnion (ran F) := ZFSet.mem_sUnion.mpr ⟨A, mem_ran.mpr ⟨z, hzA⟩, hp⟩
  refine ⟨p, hsub hpU, h1 p hp, fun y _ hy ↦ ?_, r, hr, hrq, hrp⟩
  obtain ⟨e', T, he', hr'⟩ := hran p hpU
  obtain ⟨e'', -, T', -, h, n, hn, hny⟩ := hy
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he'.symm.trans h)
  obtain ⟨i, hi'⟩ := mem_ran.mp (hr' (mem_ran.mpr ⟨n, hny⟩))
  exact ⟨i, (ZFSet.pair_mem_prod.mp (hi.1.1 hi')).1, hi'⟩

/-! ### Points -/

/-- The conditions containing a point form a generic filter for almost every point. -/
theorem ae_generic (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) : ∀ᵐ x ∂coinMeasure.{u},
    IsGeneric (randomPoset M.carrier κ hκ hω)
      {p | p ∈ (randomPoset M.carrier κ hκ hω).P ∧ x ∈ randomSet p} :=
  (randomMeasureRep hκ hω).ae_isGeneric

/-- Almost everywhere an entry is given by a condition with the given support. -/
theorem ae_reads_iff (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hE : E ∈ M.carrier)
    (hEt : IsTable (randomPoset M.carrier κ hκ hω) E) (he : e ∈ M.carrier) (hz : z ∈ M.carrier)
    (h : Supported (randomPoset M.carrier κ hκ hω) E e z) :
    ∀ᵐ x ∂coinMeasure.{u}, Reads (randomPoset M.carrier κ hκ hω).P E z x ↔
      ∃ p ∈ (randomPoset M.carrier κ hκ hω).P, x ∈ randomSet p ∧ ZFSet.pair p z ∈ E ∧
        Within M.carrier e p := by
  set P := randomPoset M.carrier κ hκ hω
  have hD : Definable1 M.carrier (fun p ↦ Dec P.P P.le E z p ∧ Within M.carrier e p) := by
    zfdef [definable3_dec (P := P) hE, definable2_within]
  have h1 := (randomMeasureRep hκ hω).ae_exists_mem (sep_mem_of_definable hD P.P_mem)
    ZFSet.sep_subset fun q hq ↦ by
      obtain ⟨p, hp, hd, hs, hr⟩ := h q hq
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, hd, hs⟩, hr⟩
  filter_upwards [h1, ae_generic hκ hω] with x h1 h2
  obtain ⟨p, hp, hpx⟩ := h1
  obtain ⟨hpP, hd, hs⟩ := ZFSet.mem_sep.mp hp
  refine ⟨fun ⟨q, hq, hqx, hqz⟩ ↦ ?_, fun ⟨q, hq, hqx, hqz, _⟩ ↦ ⟨q, hq, hqx, hqz⟩⟩
  rcases hd with hd | hd
  · exact ⟨p, hpP, hpx.2, hd, hs⟩
  · obtain ⟨r, hr, hrp, hrq⟩ := h2.directed (p := p) (q := q) hpx ⟨hq, hqx⟩
    exact (hd r hr.1 hrp (hEt q r z hrq hqz)).elim

/-- The sequences all of whose initial segments lie in `T`. -/
private def through (T : ZFSet.{u}) : Set (ℕ → Bool) :=
  {y | ∀ n, rndOfFinBool.{u} (fun i : Fin n ↦ y i) ∈ T}

private theorem measurableSet_through (T : ZFSet.{u}) : MeasurableSet (through T) := by
  have : through T = ⋂ n, (fun (y : ℕ → Bool) (i : Fin n) ↦ y i) ⁻¹' (rndLevelSet T n) := by
    ext y
    simp [through, mem_rndLevelSet]
  rw [this]
  exact .iInter fun n ↦ (Measurable.of_eval fun i ↦ measurable_pi_apply _)
    (rndLevelSet T n).measurableSet

/-- An entry is almost everywhere a measurable property of the coins in the support. -/
theorem exists_measurable (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hE : E ∈ M.carrier)
    (hEt : IsTable (randomPoset M.carrier κ hκ hω) E) (he : e ∈ M.carrier)
    (hi : IsInjection ZFSet.omega κ e) (hz : z ∈ M.carrier)
    (h : Supported (randomPoset M.carrier κ hκ hω) E e z) :
    ∃ B : Set (ℕ → Bool), MeasurableSet B ∧ ∀ᵐ x ∂coinMeasure.{u},
      Reads (randomPoset M.carrier κ hκ hω).P E z x ↔ (fun i ↦ x (coin e i)) ∈ B := by
  rw [coin_eq]
  set P := randomPoset M.carrier κ hκ hω
  let D : Set ZFSet.{u} := {p | p ∈ P.P ∧ ZFSet.pair p z ∈ E ∧ Within M.carrier e p}
  have hDc : D.Countable := M.countable.mono fun p hp ↦ trans P.P_mem hp.1
  have key (p : ZFSet.{u}) (hp : p ∈ D) : ∃ T : ZFSet.{u}, ∀ x : ZFSet.{u} → Bool,
      x ∈ randomSet p ↔ (fun i ↦ x (place e i)) ∈ through T := by
    obtain ⟨hpP, -, hs⟩ := hp
    obtain ⟨e', he', T, hT, rfl, hi', -⟩ := (mem_randomPoset_P hκ hω).mp hpP
    refine ⟨rndPullbackTree e' e T, fun x ↦ ?_⟩
    rw [randomSet_pair, ← branches_pullback hi' hi (fun y hy ↦ ?_)
      ((mem_powersetIn rndBinSeqs_mem).mp hT).2]
    · rfl
    obtain ⟨n, hn⟩ := mem_ran.mp hy
    have hyκ := ZFSet.pair_mem_prod.mp (hi'.1.1 hn)
    obtain ⟨i, -, hi⟩ := hs y (trans hκ hyκ.2) ⟨e', ((mem_funsIn omega_mem hκ).mp he').1, T,
      ((mem_powersetIn rndBinSeqs_mem).mp hT).1, rfl, n, hyκ.1, hn⟩
    exact mem_ran.mpr ⟨i, hi⟩
  choose! T hT using key
  refine ⟨⋃ p ∈ D, through (T p), .biUnion hDc fun p _ ↦ measurableSet_through _, ?_⟩
  filter_upwards [ae_reads_iff hκ hω hE hEt he hz h] with x hx
  rw [hx]
  constructor
  · rintro ⟨p, hp, hxp, hpz, hs⟩
    exact Set.mem_iUnion₂.mpr ⟨p, ⟨hp, hpz, hs⟩, (hT p ⟨hp, hpz, hs⟩ x).mp hxp⟩
  · intro h
    obtain ⟨p, hp, h⟩ := Set.mem_iUnion₂.mp h
    exact ⟨p, hp.1, (hT p hp x).mpr h, hp.2⟩

/-- A permutation which moves no coin of the support preserves membership in a condition. -/
theorem perm_mem_randomSet (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)
    (hp : p ∈ (randomPoset M.carrier κ hκ hω).P) {π : Equiv.Perm ZFSet.{u}}
    (h : ∀ y ∈ M.carrier, Uses M.carrier y p → π y = y) (x : ZFSet.{u} → Bool) :
    (fun z ↦ x (π z)) ∈ randomSet p ↔ x ∈ randomSet p := by
  obtain ⟨e, he, T, hT, rfl, hi, -⟩ := (mem_randomPoset_P hκ hω).mp hp
  have hne (i : ℕ) : π (place e i) = place e i :=
    h _ (trans hκ (ZFSet.pair_mem_prod.mp (hi.1.1 (pair_place hi i))).2)
      ⟨e, ((mem_funsIn omega_mem hκ).mp he).1, T, ((mem_powersetIn rndBinSeqs_mem).mp hT).1, rfl,
        _, zfNat_mem_omega i, pair_place hi i⟩
  rw [randomSet_pair]
  simp only [branches, Set.mem_ofPred, hne]

/-! ### Conditions for finitely many coins -/

/-- The condition `q` says that the coins at `e(i)`, `i < m`, show the word with the code `s`. -/
def Shows (P : ForcingPoset M.carrier) (e : ZFSet.{u}) (m s : ℕ) (q : ZFSet.{u}) : Prop :=
  (∀ i, i ∈ fs s → i < m) ∧ ∃ T ∈ M.carrier, P.Le q (ZFSet.pair e T) ∧
    ∀ t ∈ T, ∀ i, i < m → en i ∈ dom t → (ZFSet.pair (en i) (zfNat 1) ∈ t ↔ i ∈ fs s)

theorem Shows.mono {P : ForcingPoset M.carrier} {m s : ℕ} {q r : ZFSet.{u}} (h : Shows P e m s q)
    (hr : P.Le r q) : Shows P e m s r := by
  obtain ⟨h1, T, hT, hq, h⟩ := h
  exact ⟨h1, T, hT, hr.trans hq, h⟩

private theorem en_nat (i : ℕ) : en.{u} i = zfNat i := rfl

/-- The points of a condition show the word. -/
theorem Shows.word_eq {m s : ℕ} {q : ZFSet.{u}}
    (h : Shows (randomPoset M.carrier κ hκ hω) e m s q) {x : ZFSet.{u} → Bool}
    (hx : x ∈ randomSet q) : word m (fun i ↦ x (coin e i)) = fs s := by
  rw [coin_eq]
  obtain ⟨h1, T, hT, hq, h⟩ := h
  have hxT := randomSet_mono hκ hω hq hx
  rw [randomSet_pair] at hxT
  ext i
  rw [mem_word]
  refine ⟨fun ⟨hi, hxi⟩ ↦ ?_, fun hi ↦ ⟨h1 i hi, ?_⟩⟩
  · refine (h _ (hxT m) i hi ?_).mp ((pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨i, hi⟩, rfl, ?_⟩)
    · rw [dom_eq_of_isFunc (rndOfFinBool_isFunc _)]
      exact zfNat_mem_iff.mpr hi
    · exact (ite_eq_left hxi).symm
  · have hi' := h1 i hi
    have := (h _ (hxT m) i hi' (by
      rw [dom_eq_of_isFunc (rndOfFinBool_isFunc _)]
      exact zfNat_mem_iff.mpr hi')).mpr hi
    obtain ⟨j, hj, hb⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp this
    rw [← zfNat_injective hj] at hb
    by_contra h0
    exact zfNat_one_ne_empty (hb.trans (ite_eq_right h0))

/-- There is a condition for each word which contains all points showing it. -/
theorem exists_shows (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)
    (he : e ∈ funsIn M.carrier ZFSet.omega κ) (hi : IsInjection ZFSet.omega κ e)
    (hωe : ZFSet.omega ⊆ ran e) (m : ℕ) (x : ZFSet.{u} → Bool) :
    ∃ q ∈ (randomPoset M.carrier κ hκ hω).P, x ∈ randomSet q ∧
      Shows (randomPoset M.carrier κ hκ hω) e m (code (word m fun i ↦ x (coin e i))) q := by
  rw [coin_eq]
  set w := word m fun i ↦ x (place e i) with hw
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have h1M : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  let T := ZFSet.sep (fun t ↦ ∀ i, i < m → en i ∈ dom t →
    (ZFSet.pair (en i) (zfNat 1) ∈ t ↔ i ∈ fs (code w))) rndBinSeqs
  have hT : T ∈ M.carrier := sep_mem_of_definable (by tvdef [DefTerm.en, DefTerm.dom]) hB
  have hTt : rndIsTree T := by
    refine ⟨ZFSet.sep_subset, fun s hs l hl hd ↦ ?_⟩
    obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
    refine ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.1.2 s hs l hl hd, fun i him hk ↦ ?_⟩
    obtain ⟨b, hb⟩ := mem_dom.mp hk
    obtain ⟨hbs, j, hj, y, hjy⟩ := mem_restrict.mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hjy
    rw [← h i him (mem_dom.mpr ⟨_, hbs⟩)]
    exact ⟨fun h ↦ (mem_restrict.mp h).1, fun h ↦ mem_restrict.mpr ⟨h, _, hj, _, rfl⟩⟩
  have hTp : rndIsPrunedTree T := by
    refine ⟨hTt, ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.2.1, fun i _ h ↦ ?_⟩, fun s hs ↦ ?_⟩
    · obtain ⟨b, hb⟩ := mem_dom.mp h
      exact (ZFSet.notMem_empty _ hb).elim
    · obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      let b : ℕ := if n ∈ w then 1 else 0
      have hb : zfNat.{u} b ∈ zfNat.{u} 2 :=
        zfNat_mem_iff.mpr (by dsimp only [b]; split_ifs <;> omega)
      rw [dom_eq_of_isFunc hf] at h ⊢
      have hf' := insert_bin_isFunc (isOrdinal_omega.mem hn) hf hb
      refine ⟨_, hb, ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨_, ZFSet.omega_succ hn, hf'⟩,
        fun i him hk ↦ ?_⟩⟩
      rw [dom_eq_of_isFunc hf'] at hk
      rw [ZFSet.mem_insert_iff, fs_code]
      rcases ZFSet.mem_insert_iff.mp hk with hk | hk
      · obtain rfl : i = n := zfNat_injective hk
        have hno : ZFSet.pair (zfNat i) (zfNat 1) ∉ s := fun h ↦
          ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hf.1 h)).1
        rw [en_nat, or_iff_left hno, ZFSet.pair_inj, and_iff_right rfl, zfNat_injective.eq_iff]
        dsimp only [b]
        split_ifs with h <;> simp [h]
      · rw [or_iff_right, h i him hk, fs_code]
        rintro h'
        exact ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp h').1 ▸ hk)
  have hall {y : ZFSet.{u} → Bool} (hy : ∀ i < m, y (place e i) = x (place e i)) :
      y ∈ branches (place e) T := fun n ↦ by
    refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, rndOfFinBool_isFunc _⟩,
      fun i him hin ↦ ?_⟩
    rw [dom_eq_of_isFunc (rndOfFinBool_isFunc _)] at hin
    have hin := zfNat_mem_iff.mp hin
    rw [fs_code, hw, mem_word, and_iff_right him, ← hy i him, en_nat, pair_mem_rndOfFinBool_iff]
    constructor
    · rintro ⟨j, hj, hb⟩
      rw [← zfNat_injective hj] at hb
      by_contra h0
      exact zfNat_one_ne_empty (hb.trans (ite_eq_right h0))
    · exact fun h ↦ ⟨⟨i, hin⟩, rfl, (ite_eq_left h).symm⟩
  have hpos : 0 < rndMeas T := by
    rw [← coinMeasure_branches (place_injective hi) hTt]
    have h1 := coinMeasure_word (a := fun i : Fin m ↦ place e i)
      (fun i j h ↦ Fin.ext (place_injective hi h)) fun i : Fin m ↦ x (place e i)
    refine lt_of_lt_of_le ?_ (measureReal_mono (μ := coinMeasure.{u})
      (s₁ := {y | (fun i : Fin m ↦ y (place e i)) = fun i : Fin m ↦ x (place e i)})
      (fun y hy ↦ hall fun i hi ↦ congrFun hy ⟨i, hi⟩) (measure_ne_top _ _))
    rw [measureReal_def, h1]
    simp
  have hq : ZFSet.pair e T ∈ (randomPoset M.carrier κ hκ hω).P :=
    (mem_randomPoset_P hκ hω).mpr ⟨e, he, T, (mem_powersetIn hB).mpr ⟨hT, ZFSet.sep_subset⟩,
      rfl, hi, hωe, hTp, hpos⟩
  refine ⟨_, hq, ?_, fun i hi ↦ ?_, T, hT, .refl hq, fun t ht ↦ (ZFSet.mem_sep.mp ht).2⟩
  · rw [randomSet_pair]
    exact hall fun _ _ ↦ rfl
  · rw [fs_code, hw, mem_word] at hi
    exact hi.1

end TopologyByExample.Forcing.RandomTable
