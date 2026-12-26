/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.Cells
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Interval.Set.Defs
public import Mathlib.Data.Set.Finite.Basic
public import TopologyByExample.Forcing.IndependentSplitting.Stationary
public import Mathlib.Order.Filter.Finite

/-!
# Extending conditions of the poset uniformising a ladder system

A condition all of whose functions are defined below a countable ordinal `β` can be extended to a
condition whose functions, for countably many given colourings, are defined at all points below
`β`, with finitely many values prescribed. For the values at the ladders of the points `d ⊆ β`,
these points are enumerated in type `ω`; each `y` receives the value asked for by the first `d`
whose ladder contains it. Every ladder meets each other ladder in a finite set, so almost all
points of every ladder receive the right value.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel Filter

/-- A ladder system: `E` is a set of countable ordinals and `L` gives each `d ∈ E` a sequence of
smaller ordinals without repetitions which converges to `d`. -/
structure System (V : Set ZFSet.{u}) [TransitiveModel V] (E L : ZFSet.{u}) : Prop where
  /-- The set of indices is in the model. -/
  index_mem : E ∈ V
  /-- The set of ladders is in the model. -/
  ladder_mem : L ∈ V
  /-- The indices are countable ordinals. -/
  sub : E ⊆ aleph1In V
  /-- The ladder of `d` consists of smaller ordinals. -/
  total : ∀ d ∈ E, ∀ n : ℕ, ∃ y ∈ d, tri d (zfNat n) y ∈ L
  /-- The ladders are functions. -/
  uniq : ∀ d ∈ E, ∀ n : ℕ, ∀ y y', tri d (zfNat n) y ∈ L → tri d (zfNat n) y' ∈ L → y = y'
  /-- The ladders have no repetitions. -/
  inj : ∀ d ∈ E, ∀ n m : ℕ, ∀ y, tri d (zfNat n) y ∈ L → tri d (zfNat m) y ∈ L → n = m
  /-- The ladder of `d` converges to `d`. -/
  tendsto : ∀ d ∈ E, ∀ β ∈ d, ∀ᶠ n in atTop, ∀ y, tri d (zfNat n) y ∈ L → β ∈ y

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E L p g Φ β d : ZFSet.{u}}

/-- Almost all points of a ladder are outside a given finite set. -/
theorem System.eventually_notMem (S : System V E L) (hd : d ∈ E) {s : Set ZFSet.{u}}
    (hs : s.Finite) : ∀ᶠ n in atTop, ∀ y, tri d (zfNat n) y ∈ L → y ∉ s := by
  have h1 (x : ZFSet.{u}) : ∀ᶠ n in atTop, tri d (zfNat n) x ∉ L := by
    by_cases h : ∃ m, tri d (zfNat m) x ∈ L
    · obtain ⟨m, hm⟩ := h
      filter_upwards [eventually_gt_atTop m] with n hn h
      exact hn.ne' (S.inj d hd n m x h hm)
    · exact Eventually.of_forall fun n hn ↦ h ⟨n, hn⟩
  filter_upwards [(hs.eventually_all (l := atTop)).mpr fun x _ ↦ h1 x] with n hn y hy hys
  exact hn y hys hy

/-- Almost all points of a ladder are outside the ladder of another point. -/
theorem System.eventually_disjoint (S : System V E L) (hd : d ∈ E) {d' : ZFSet.{u}} (hd' : d' ∈ E)
    (hne : d ≠ d') :
    ∀ᶠ n in atTop, ∀ y, tri d (zfNat n) y ∈ L → ∀ m : ℕ, tri d' (zfNat m) y ∉ L := by
  have ho {x : ZFSet.{u}} (hx : x ∈ E) : ZFSet.IsOrdinal x :=
    isOrdinal_aleph1In.mem (S.sub hx)
  have hin {x : ZFSet.{u}} (hx : x ∈ E) {n : ℕ} {y : ZFSet.{u}} (h : tri x (zfNat n) y ∈ L) :
      y ∈ x := by
    obtain ⟨z, hz, h'⟩ := S.total x hx n
    exact S.uniq x hx n y z h h' ▸ hz
  rcases (ho hd).mem_trichotomous (ho hd') with h | h | h
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (S.tendsto d' hd' d h)
    have hf : Set.Finite {y | ∃ m < N, tri d' (zfNat m) y ∈ L} := by
      have : {y | ∃ m < N, tri d' (zfNat m) y ∈ L} =
          ⋃ m ∈ Set.Iio N, {y | tri d' (zfNat m) y ∈ L} := by ext; simp
      rw [this]
      exact (Set.finite_lt_nat N).biUnion fun m _ ↦
        Set.Subsingleton.finite fun y hy y' hy' ↦ S.uniq d' hd' m y y' hy hy'
    filter_upwards [S.eventually_notMem hd hf] with n hn y hy m hm
    refine hn y hy ⟨m, lt_of_not_ge fun hNm ↦ ?_, hm⟩
    exact ZFSet.mem_asymm (hin hd hy) (hN m hNm y hm)
  · exact (hne h).elim
  · filter_upwards [S.tendsto d hd d' h] with n hn y hy m hm
    exact ZFSet.mem_asymm (hn y hy) (hin hd' hm)

/-- The value asked for by the first `d` with `y` in its ladder. -/
def Claim (E L e β f y k : ZFSet.{u}) : Prop :=
  ∃ d ∈ E, d ⊆ β ∧ ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair d i ∈ e ∧ ∃ n ∈ ZFSet.omega.{u},
    tri d n y ∈ L ∧ tri d n k ∈ f ∧ ∀ d' ∈ E, d' ⊆ β → ∀ j ∈ ZFSet.omega.{u},
      ZFSet.pair d' j ∈ e → (∃ m ∈ ZFSet.omega.{u}, tri d' m y ∈ L) → i ⊆ j

/-- The values of the functions of the extended condition. -/
def Val (E L e β p g f y k : ZFSet.{u}) : Prop :=
  cell f y k ∈ p ∨ (¬ Def p f y ∧ (cell f y k ∈ g ∨ (¬ Def g f y ∧
    (Claim E L e β f y k ∨ ((¬ ∃ k' ∈ ZFSet.omega.{u}, Claim E L e β f y k') ∧ k = ∅)))))

private theorem definable_val {e : ZFSet.{u}} (hE : E ∈ V) (hL : L ∈ V) (he : e ∈ V) (hβ : β ∈ V)
    (hp : p ∈ V) (hg : g ∈ V) : Definable1 V fun t ↦ ∃ f ∈ V, ∃ y ∈ V, ∃ k ∈ V,
      t = cell f y k ∧ Val E L e β p g f y k := by
  unfold Val Claim Def cell tri
  zfdef

/-- **Extension of conditions.** -/
theorem exists_extend (S : System V E L) (hpV : p ∈ V) (hp : Good (aleph1In V) E L p)
    (hβ : β ∈ aleph1In V) (hpβ : ∀ f y k, cell f y k ∈ p → y ∈ β)
    (hΦ : Φ ∈ V) (hΦc : IsCountableIn V Φ) (hΦf : ∀ f ∈ Φ, Colour (aleph1In V) f)
    (hpΦ : ∀ f y k, cell f y k ∈ p → f ∈ Φ) (hg : g ∈ V) (hgf : Set.Finite {t | t ∈ g})
    (hgs : ∀ t ∈ g, ∃ f ∈ Φ, ∃ y ∈ β, ∃ k ∈ ZFSet.omega.{u}, t = cell f y k ∧ ¬ Def p f y)
    (hgu : ∀ f y k k', cell f y k ∈ g → cell f y k' ∈ g → k = k') :
    ∃ q ∈ V, Good (aleph1In V) E L q ∧ IsCountableIn V q ∧ p ⊆ q ∧ g ⊆ q ∧
      (∀ f ∈ Φ, ∀ y ∈ β, Def q f y) ∧ (∀ f y k, cell f y k ∈ q → y ∈ β ∧ f ∈ Φ) := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hβV := TransitiveModel.trans h1 hβ
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hsβ : insert β β ∈ aleph1In V := IndependentSplitting.succ_mem_aleph1 hβ
  obtain ⟨e, heV, hei⟩ := isCountableIn_of_mem_aleph1In hsβ
  have hβo := isOrdinal_aleph1In.mem hβ
  have hidx {d : ZFSet.{u}} (hd : d ∈ E) (hdβ : d ⊆ β) : d ∈ insert β β := by
    rcases (isOrdinal_aleph1In.mem (S.sub hd)).mem_trichotomous hβo with h | h | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact ZFSet.mem_insert_iff.mpr (.inl h)
    · exact (ZFSet.mem_irrefl _ (hdβ h)).elim
  have hee {d : ZFSet.{u}} (hd : d ∈ E) (hdβ : d ⊆ β) : ∃ i : ℕ, ZFSet.pair d (zfNat i) ∈ e := by
    obtain ⟨i, hi, -⟩ := hei.1.2 d (hidx hd hdβ)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hei.1.1 hi)).2
    exact ⟨i, hi⟩
  let W := ZFSet.prod Φ (ZFSet.prod β ZFSet.omega)
  have hW : W ∈ V := prod_mem hΦ (prod_mem hβV hω)
  let q := ZFSet.sep (fun t ↦ ∃ f ∈ V, ∃ y ∈ V, ∃ k ∈ V, t = cell f y k ∧ Val E L e β p g f y k) W
  have hqV : q ∈ V :=
    sep_mem_of_definable (definable_val S.index_mem S.ladder_mem heV hβV hpV hg) hW
  have hq {f y k : ZFSet.{u}} : cell f y k ∈ q ↔
      f ∈ Φ ∧ y ∈ β ∧ k ∈ ZFSet.omega ∧ Val E L e β p g f y k := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hf, hy, hk⟩, f', -, y', -, k', -, h, hv⟩
      obtain ⟨rfl, rfl, rfl⟩ := cell_inj.mp h
      exact ⟨hf, hy, hk, hv⟩
    · rintro ⟨hf, hy, hk, hv⟩
      exact ⟨⟨hf, hy, hk⟩, f, TransitiveModel.trans hΦ hf, y, TransitiveModel.trans hβV hy, k,
        TransitiveModel.trans hω hk, rfl, hv⟩
  have hβ1 {y : ZFSet.{u}} (hy : y ∈ β) : y ∈ aleph1In V := isOrdinal_aleph1In.isTransitive _ hβ hy
  have hpk {f y k : ZFSet.{u}} (h : cell f y k ∈ p) : k ∈ ZFSet.omega := by
    obtain ⟨f', c, he, -, y', -, k', hk', rfl⟩ := hp.sub _ h
    obtain ⟨-, -, rfl⟩ := cell_inj.mp he
    exact hk'
  have hpq : p ⊆ q := fun t ht ↦ by
    obtain ⟨f, c, rfl, -, y, -, k, hk, rfl⟩ := hp.sub t ht
    exact hq.mpr ⟨hpΦ _ _ _ ht, hpβ _ _ _ ht, hk, .inl ht⟩
  have hgq : g ⊆ q := fun t ht ↦ by
    obtain ⟨f, hf, y, hy, k, hk, rfl, hn⟩ := hgs t ht
    exact hq.mpr ⟨hf, hy, hk, .inr ⟨hn, .inl ht⟩⟩
  have hclaim {f y k k' : ZFSet.{u}} (hf : f ∈ Φ) (hk : k ∈ ZFSet.omega) (hk' : k' ∈ ZFSet.omega)
      (h : Claim E L e β f y k) (h' : Claim E L e β f y k') : k = k' := by
    obtain ⟨d, hd, hdβ, i, hi, hdi, n, hn, hy, hfk, hmin⟩ := h
    obtain ⟨d', hd', hdβ', i', hi', hdi', n', hn', hy', hfk', hmin'⟩ := h'
    have hii : i = i' := subset_antisymm (hmin d' hd' hdβ' i' hi' hdi' ⟨n', hn', hy'⟩)
      (hmin' d hd hdβ i hi hdi ⟨n, hn, hy⟩)
    subst hii
    obtain rfl := hei.2 d (hidx hd hdβ) d' (hidx hd' hdβ') i hi hdi hdi'
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn'
    obtain rfl := S.inj d hd n n' y hy hy'
    exact (hΦf f hf).uniq d (S.sub hd) _ hn k hk k' hk' hfk hfk'
  have hval {f y k k' : ZFSet.{u}} (hf : f ∈ Φ) (hy : y ∈ β) (hk : k ∈ ZFSet.omega)
      (hk' : k' ∈ ZFSet.omega) (h : Val E L e β p g f y k) (h' : Val E L e β p g f y k') :
      k = k' := by
    rcases h with h | ⟨hn, h⟩ <;> rcases h' with h' | ⟨hn', h'⟩
    · exact hp.uniq f y (hβ1 hy) k hk k' hk' h h'
    · exact (hn' ⟨k, hk, h⟩).elim
    · exact (hn ⟨k', hk', h'⟩).elim
    rcases h with h | ⟨hm, h⟩ <;> rcases h' with h' | ⟨hm', h'⟩
    · exact hgu f y k k' h h'
    · exact (hm' ⟨k, hk, h⟩).elim
    · exact (hm ⟨k', hk', h'⟩).elim
    rcases h with h | ⟨hl, rfl⟩ <;> rcases h' with h' | ⟨hl', rfl⟩
    · exact hclaim hf hk hk' h h'
    · exact (hl' ⟨k, hk, h⟩).elim
    · exact (hl ⟨k', hk', h'⟩).elim
    · rfl
  have hdef {f : ZFSet.{u}} (hf : f ∈ Φ) {y : ZFSet.{u}} (hy : y ∈ β) : Def q f y := by
    by_cases h₁ : Def p f y
    · obtain ⟨k, hk, h⟩ := h₁
      exact ⟨k, hk, hpq h⟩
    by_cases h₂ : Def g f y
    · obtain ⟨k, hk, h⟩ := h₂
      exact ⟨k, hk, hgq h⟩
    by_cases h₃ : ∃ k ∈ ZFSet.omega.{u}, Claim E L e β f y k
    · obtain ⟨k, hk, h⟩ := h₃
      exact ⟨k, hk, hq.mpr ⟨hf, hy, hk, .inr ⟨h₁, .inr ⟨h₂, .inl h⟩⟩⟩⟩
    · exact ⟨∅, ZFSet.omega_zero, hq.mpr ⟨hf, hy, ZFSet.omega_zero,
        .inr ⟨h₁, .inr ⟨h₂, .inr ⟨h₃, rfl⟩⟩⟩⟩⟩
  refine ⟨q, hqV, ⟨fun t ht ↦ ?_, fun f y _ k hk k' hk' h h' ↦ ?_, fun f y k h z hz ↦ ?_,
    fun f d hd ⟨y₀, hy₀, hd₀⟩ ha ↦ ?_⟩, ?_, hpq, hgq, fun f hf y hy ↦ hdef hf hy,
    fun f y k h ↦ ⟨(hq.mp h).2.1, (hq.mp h).1⟩⟩
  · obtain ⟨f, hf, c, hc, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp ht).1
    obtain ⟨y, hy, k, hk, rfl⟩ := ZFSet.mem_prod.mp hc
    exact ⟨f, _, rfl, hΦf f hf, y, hβ1 hy, k, hk, rfl⟩
  · obtain ⟨hf, hy, -, hv⟩ := hq.mp h
    exact hval hf hy hk hk' hv (hq.mp h').2.2.2
  · obtain ⟨hf, hy, -, -⟩ := hq.mp h
    exact hdef hf (hβo.isTransitive _ hy hz)
  · obtain ⟨_, _, h₀⟩ := hd₀
    have hf := (hq.mp h₀).1
    have hdβ : d ⊆ β := fun y hy ↦ by
      obtain ⟨_, _, h⟩ := ha y hy
      exact (hq.mp h).2.1
    by_cases hdp : ∀ y ∈ d, Def p f y
    · obtain ⟨N, hN, h⟩ := hp.guess f d hd ⟨y₀, hy₀, hdp y₀ hy₀⟩ hdp
      exact ⟨N, hN, fun n hn hNn y hy hL k hk hfk ↦ hpq (h n hn hNn y hy hL k hk hfk)⟩
    push Not at hdp
    obtain ⟨z, hz, hzn⟩ := hdp
    obtain ⟨i, hi⟩ := hee hd hdβ
    -- the finitely many earlier points
    have hearly : ∀ᶠ n in atTop, ∀ j < i, ∀ d' ∈ E, d' ⊆ β → ZFSet.pair d' (zfNat j) ∈ e →
        ∀ y, tri d (zfNat n) y ∈ L → ∀ m : ℕ, tri d' (zfNat m) y ∉ L := by
      refine ((Set.finite_lt_nat i).eventually_all (l := atTop)).mpr fun j hj ↦ ?_
      by_cases h : ∃ d' ∈ E, d' ⊆ β ∧ ZFSet.pair d' (zfNat j) ∈ e
      · obtain ⟨d', hd', hdβ', hj'⟩ := h
        have hne : d ≠ d' := by
          rintro rfl
          exact (ne_of_lt (show j < i from hj)) (zfNat_injective
            ((hei.1.2 d (hidx hd hdβ)).unique hj' hi))
        filter_upwards [S.eventually_disjoint hd hd' hne] with n hn d'' hd'' hdβ'' hj''
        obtain rfl := hei.2 d'' (hidx hd'' hdβ'') d' (hidx hd' hdβ') _ (zfNat_mem_omega j) hj'' hj'
        exact hn
      · exact Eventually.of_forall fun n d' hd' hdβ' hj' ↦ (h ⟨d', hd', hdβ', hj'⟩).elim
    have hgfin : Set.Finite {y | Def g f y} := by
      refine (hgf.image fun t ↦ (Classical.epsilon fun y ↦ ∃ k, t = cell f y k)).subset ?_
      rintro y ⟨k, -, h⟩
      refine ⟨_, h, ?_⟩
      obtain ⟨k', h'⟩ := Classical.epsilon_spec
        (p := fun y' ↦ ∃ k', cell f y k = cell f y' k') ⟨y, k, rfl⟩
      exact (cell_inj.mp h').2.1.symm
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((hearly.and (S.eventually_notMem hd hgfin)).and (S.tendsto d hd z hz))
    refine ⟨zfNat N, zfNat_mem_omega N, fun n hn hNn y hy hL k hk hfk ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨⟨h₁, h₂⟩, h₃⟩ := hN n (zfNat_subset_iff.mp hNn)
    refine hq.mpr ⟨hf, hdβ hy, hk, .inr ⟨fun ⟨k', _, h⟩ ↦ hzn (hp.down f y k' h z (h₃ y hL)),
      .inr ⟨h₂ y hL, .inl ⟨d, hd, hdβ, _, zfNat_mem_omega i, hi, _, hn, hL, hfk,
        fun d' hd' hdβ' j hj hj' ⟨m, hm, hmy⟩ ↦ ?_⟩⟩⟩⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact zfNat_subset_iff.mpr (le_of_not_gt fun hlt ↦ h₁ j hlt d' hd' hdβ' hj' y hL m hmy)
  · exact isCountableIn_of_subset hqV hW ZFSet.sep_subset
      (isCountableIn_prod hΦ (prod_mem hβV hω) hΦc
        (isCountableIn_prod hβV hω (isCountableIn_of_mem_aleph1In hβ) isCountableIn_omega))

end TopologyByExample.Forcing.LadderPoset
