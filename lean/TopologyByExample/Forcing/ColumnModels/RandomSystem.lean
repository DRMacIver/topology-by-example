/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.RandomLarge
public import TopologyByExample.Forcing.ColumnModels.RandomReadingsInternal
import all TopologyByExample.Forcing.ColumnModels.RandomLarge
import all TopologyByExample.Forcing.ColumnModels.RandomValues
import all TopologyByExample.Forcing.SplittingCompacta.RandomPart
import all TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinFree.Model

/-!
# Random readings in a random extension

Let `μ` be an infinite cardinal of the countable transitive model `M` with `μ ^ ω = μ`, and let `κ`
be an ordinal whose elements have size at most `μ`. For almost every sequence `x` of coin tosses
the extension of `M` by the random reals `x` with coordinates in `κ` contains a system of random
readings with supports in `κ` and at most `μ` types at each point. A reading consists of three
pairs of an injection from `ω` to `κ` and a level code in `M`, and it reads the sets coded by
these.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomColumns

open TransitiveModel MeasureTheory

/-! ### The value of a code in a model -/

/-- The string `t` consists of the bits of `g` along `e`. -/
private def Fol (K : Set ZFSet.{u}) (g e t : ZFSet.{u}) : Prop :=
  ∀ i ∈ dom t, ∀ b ∈ zfNat.{u} 2, ZFSet.pair i b ∈ t →
    ∃ ξ ∈ K, ZFSet.pair i ξ ∈ e ∧ ZFSet.pair ξ b ∈ g

/-- The number `n` belongs to the set with the code `c`. -/
private def Val (K : Set ZFSet.{u}) (g e c n : ZFSet.{u}) : Prop :=
  ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair n t ∈ c ∧ Fol K g e t

section Value

variable {K : Set ZFSet.{u}} [TransitiveModel K] {x : ZFSet.{u} → Bool} {κ W e c : ZFSet.{u}}

private theorem fol_iff (he : IsInjection ZFSet.omega κ e) (heK : e ∈ K) (hW : ran e ⊆ W)
    {t : ZFSet.{u}} (ht : t ∈ rndBinSeqs) :
    Fol K (graph x W) e t ↔ ∃ l, t = word (along x e) l := by
  constructor
  · intro h
    obtain ⟨y, l, rfl⟩ := exists_word ht
    refine ⟨l, word_eq_iff.mpr fun i hi ↦ ?_⟩
    obtain ⟨ξ, -, hξ, hg⟩ := h (zfNat i) (by rw [dom_word]; exact zfNat_mem_iff.mpr hi) _
      (bit_mem (y i)) (pair_mem_word.mpr ⟨i, hi, rfl, rfl⟩)
    rw [along, apply_eq_of_mem (isFunction_of_isFunc he.1) hξ]
    exact bit_injective (pair_mem_graph.mp hg).2
  · rintro ⟨l, rfl⟩ i - b - hib
    obtain ⟨i, -, rfl, rfl⟩ := pair_mem_word.mp hib
    have hr : apply e (zfNat i) ∈ ran e := mem_ran.mpr ⟨_, pair_along he i⟩
    exact ⟨_, trans (ran_mem heK) hr, pair_along he i, pair_mem_graph.mpr ⟨hW hr, rfl⟩⟩

private theorem val_iff (he : IsInjection ZFSet.omega κ e) (heK : e ∈ K) (hW : ran e ⊆ W) {n : ℕ} :
    Val K (graph x W) e c (zfNat n) ↔ n ∈ value c (along x e) := by
  constructor
  · rintro ⟨t, ht, hc, h⟩
    obtain ⟨l, rfl⟩ := (fol_iff he heK hW ht).mp h
    exact ⟨l, hc⟩
  · rintro ⟨l, hl⟩
    exact ⟨_, word_mem _ _, hl, (fol_iff he heK hW (word_mem _ _)).mpr ⟨l, rfl⟩⟩

private theorem exists_val_mem (he : IsInjection ZFSet.omega κ e) (heK : e ∈ K) (hcK : c ∈ K)
    (hW : ran e ⊆ W) (hg : graph x W ∈ K) :
    ∃ R ∈ K, ∀ n : ℕ, zfNat n ∈ R ↔ n ∈ value c (along x e) := by
  have hB : rndBinSeqs.{u} ∈ K := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ K := zfNat_two_mem
  refine ⟨ZFSet.sep (Val K (graph x W) e c) ZFSet.omega,
    sep_mem_of_definable (by unfold Val Fol; zfdef) omega_mem, fun n ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right (zfNat_mem_omega n), val_iff he heK hW]

end Value

/-! ### Counting types -/

section Count

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ μ : ZFSet.{u}}

/-- The injections from `ω` to `κ`. -/
private noncomputable def injs (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ∀ ξ ∈ κ, ZFSet.pair i ξ ∈ e →
    ZFSet.pair j ξ ∈ e → i = j) (funsIn M ZFSet.omega κ)

private theorem injs_mem (hκ : κ ∈ M) : injs M κ ∈ M :=
  sep_mem_of_definable (by zfdef) (funsIn_mem omega_mem hκ)

private theorem mem_injs (hκ : κ ∈ M) {e : ZFSet.{u}} :
    e ∈ injs M κ ↔ e ∈ M ∧ IsInjection ZFSet.omega κ e := by
  rw [injs, ZFSet.mem_sep, mem_funsIn omega_mem hκ, and_assoc]
  rfl

/-- The level codes of `M`. -/
private noncomputable def codes (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun c ↦ ∀ n ∈ ZFSet.omega.{u}, ∃ d ∈ ZFSet.omega.{u}, ∀ t ∈ rndBinSeqs.{u},
    ZFSet.pair n t ∈ c → dom t = d) (powersetIn M (ZFSet.prod ZFSet.omega rndBinSeqs))

private theorem codes_mem : codes M ∈ M := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem (prod_mem omega_mem hB))

private theorem mem_codes {c : ZFSet.{u}} : c ∈ codes M ↔ c ∈ M ∧ IsLevelCode c := by
  rw [codes, ZFSet.mem_sep, mem_powersetIn (prod_mem omega_mem rndBinSeqs_mem), and_assoc]
  rfl

private theorem codes_card_le (hμ : μ ∈ M)
    (hP : HasInjectionIn M (powersetIn M ZFSet.omega) μ) : HasInjectionIn M (codes M) μ := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hprod : ZFSet.prod ZFSet.omega rndBinSeqs.{u} ∈ M := prod_mem omega_mem hB
  have h1 : HasInjectionIn M (ZFSet.prod ZFSet.omega rndBinSeqs.{u}) ZFSet.omega :=
    hasInjectionIn_trans hprod (prod_mem omega_mem omega_mem) omega_mem
      (hasInjectionIn_prod_map omega_mem hB omega_mem omega_mem (hasInjectionIn_refl omega_mem)
        isCountableIn_rndBinSeqs)
      (hasInjectionIn_infinite_ord_prod_omega omega_mem isOrdinal_omega fun _ h ↦ h)
  have hsub : codes M ⊆ powersetIn M (ZFSet.prod ZFSet.omega rndBinSeqs) := ZFSet.sep_subset
  exact hasInjectionIn_trans codes_mem (powersetIn_mem hprod) hμ
    (hasInjectionIn_of_subset codes_mem hsub)
    (hasInjectionIn_trans (powersetIn_mem hprod) (powersetIn_mem omega_mem) hμ
      (hasInjectionIn_powersetIn_of_hasInjectionIn hprod omega_mem h1) hP)

/-- There are at most `μ` parts of injections with values in a small set. -/
private theorem parts_card_le (hκ : κ ∈ M) (hμ : μ ∈ M)
    (hF : HasInjectionIn M (funsIn M ZFSet.omega μ) μ) {A X : ZFSet.{u}} (hA : A ∈ M)
    (hAκ : A ⊆ κ) (hω : ZFSet.omega ⊆ A) (hAμ : HasInjectionIn M A μ) (hX : X ∈ M)
    (hXA : ∀ p ∈ X, ∃ e ∈ injs M κ, p = low e A) : HasInjectionIn M X μ := by
  have hκκ : κ ∉ A := fun h ↦ ZFSet.mem_irrefl _ (hAκ h)
  have hI : insert κ A ∈ M := insert_mem hκ hA
  have hFA := funsIn_mem omega_mem hI
  obtain ⟨F, hFM, hFf, hFs⟩ := exists_selector_of_definable (M := M) hX hFA
    (P := fun p q ↦ ∀ i ∈ ZFSet.omega.{u}, ∀ ξ ∈ A, ZFSet.pair i ξ ∈ p ↔ ZFSet.pair i ξ ∈ q)
    (by zfdef) fun p hp ↦ by
      obtain ⟨e, he, rfl⟩ := hXA p hp
      obtain ⟨heM, hei⟩ := (mem_injs hκ).mp he
      let q := ZFSet.pairSep (fun i ξ ↦ ZFSet.pair i ξ ∈ e ∧ ξ ∈ A ∨ ξ = κ ∧ ∀ η ∈ A,
        ¬ ZFSet.pair i η ∈ e) ZFSet.omega (insert κ A)
      have hqM : q ∈ M := pairSep_mem (by zfdef) omega_mem hI
      have hq {i ξ : ZFSet.{u}} : ZFSet.pair i ξ ∈ q ↔ i ∈ ZFSet.omega ∧ ξ ∈ insert κ A ∧
          (ZFSet.pair i ξ ∈ e ∧ ξ ∈ A ∨ ξ = κ ∧ ∀ η ∈ A, ¬ ZFSet.pair i η ∈ e) := by
        rw [ZFSet.mem_pairSep]
        constructor
        · rintro ⟨i', hi, ξ', hξ, h, h'⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
          exact ⟨hi, hξ, h'⟩
        · exact fun ⟨hi, hξ, h⟩ ↦ ⟨i, hi, ξ, hξ, rfl, h⟩
      refine ⟨q, (mem_funsIn omega_mem hI).mpr ⟨hqM, fun z hz ↦ ?_, fun i hi ↦ ?_⟩,
        fun i hi ξ hξ ↦ ?_⟩
      · obtain ⟨i, hi, ξ, hξ, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hi, hξ⟩
      · have hef := (isFunction_of_isFunc hei.1).2
        by_cases h : ∃ ξ ∈ A, ZFSet.pair i ξ ∈ e
        · obtain ⟨ξ, hξ, hiξ⟩ := h
          refine ⟨ξ, hq.mpr ⟨hi, ZFSet.mem_insert_of_mem _ hξ, .inl ⟨hiξ, hξ⟩⟩, fun η hη ↦ ?_⟩
          rcases (hq.mp hη).2.2 with h | h
          · exact hef _ _ _ h.1 hiξ
          · exact (h.2 ξ hξ hiξ).elim
        · refine ⟨κ, hq.mpr ⟨hi, ZFSet.mem_insert _ _, .inr ⟨rfl, fun η hη hiη ↦
            h ⟨η, hη, hiη⟩⟩⟩, fun η hη ↦ ?_⟩
          rcases (hq.mp hη).2.2 with h' | h'
          · exact (h ⟨η, h'.2, h'.1⟩).elim
          · exact h'.1
      · rw [pair_mem_low hei, hq]
        constructor
        · exact fun h ↦ ⟨hi, ZFSet.mem_insert_of_mem _ hξ, .inl h⟩
        · rintro ⟨-, -, h | h⟩
          · exact h
          · exact (hκκ (h.1 ▸ hξ)).elim
  have h1 : HasInjectionIn M X (funsIn M ZFSet.omega (insert κ A)) := by
    refine ⟨F, hFM, hFf, fun p hp p' hp' q _ h h' ↦ ?_⟩
    have hs := hFs p hp
    have hs' := hFs p' hp'
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) h] at hs
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) h'] at hs'
    obtain ⟨e, -, rfl⟩ := hXA p hp
    obtain ⟨e', -, rfl⟩ := hXA p' hp'
    refine ZFSet.ext fun z ↦ ?_
    constructor <;> intro hz
    · obtain ⟨i, hi, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_inter.mp hz).2
      exact (hs' i hi ξ hξ).mpr ((hs i hi ξ hξ).mp hz)
    · obtain ⟨i, hi, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_inter.mp hz).2
      exact (hs i hi ξ hξ).mpr ((hs' i hi ξ hξ).mp hz)
  exact hasInjectionIn_trans hX hFA hμ h1 (hasInjectionIn_trans hFA (funsIn_mem omega_mem hμ) hμ
    (hasInjectionIn_funsIn_of_codomain omega_mem hI hμ
      (hasInjectionIn_trans hI hA hμ (hasInjectionIn_insert_card hA hω hκ) hAμ)) hF)

end Count

/-! ### Generic sequences -/

/-- The properties of almost every sequence of coin tosses which are used. -/
private structure Good (M : CTM.{u}) (κ : ZFSet.{u}) (x : ZFSet.{u} → Bool) : Prop where
  generic (W) (hW : W ∈ M.carrier) (hω : ZFSet.omega ⊆ W) :
    IsGeneric (randomPoset M.carrier W hW hω) (pointFilter M hW hω x)
  meets (e) (_ : e ∈ M.carrier) (c) (_ : c ∈ M.carrier) (f) (_ : f ∈ M.carrier) (a)
    (_ : a ∈ M.carrier) (W) (_ : W ∈ M.carrier) (he : IsInjection ZFSet.omega κ e)
    (hc : IsLevelCode c) (ha : IsLevelCode a)
    (hd : ∀ i j, apply f (zfNat i) = apply e (zfNat j) → apply e (zfNat j) ∈ W) (ε : Bool) :
    {m | ∃ n ∈ value a (along x f), n ∈ signed ε (Large x (low e W) c (along x e) m)}.Infinite →
      ∃ n ∈ value a (along x f), n ∈ signed ε (value c (along x e))

private theorem ae_good (M : CTM.{u}) (κ : ZFSet.{u}) : ∀ᵐ x ∂coinMeasure, Good M κ x := by
  have h1 : ∀ᵐ x ∂coinMeasure, ∀ W ∈ M.carrier, ∀ (hW : W ∈ M.carrier) (hω : ZFSet.omega ⊆ W),
      IsGeneric (randomPoset M.carrier W hW hω) (pointFilter M hW hω x) := by
    refine (ae_ball_iff M.countable).mpr fun W hW ↦ ?_
    by_cases hω : ZFSet.omega ⊆ W
    · filter_upwards [ae_isGeneric M hW hω] with x hx _ _ using hx
    · exact .of_forall fun _ _ h ↦ (hω h).elim
  have h2 : ∀ᵐ x ∂coinMeasure, ∀ e ∈ M.carrier, ∀ c ∈ M.carrier, ∀ f ∈ M.carrier,
      ∀ a ∈ M.carrier, ∀ W ∈ M.carrier, IsInjection ZFSet.omega κ e → IsLevelCode c →
      IsLevelCode a → (∀ i j, apply f (zfNat i) = apply e (zfNat j) → apply e (zfNat j) ∈ W) →
      ∀ ε : Bool, {m | ∃ n ∈ value a (along x f),
        n ∈ signed ε (Large x (low e W) c (along x e) m)}.Infinite →
        ∃ n ∈ value a (along x f), n ∈ signed ε (value c (along x e)) := by
    refine (ae_ball_iff M.countable).mpr fun e _ ↦ (ae_ball_iff M.countable).mpr fun c _ ↦
      (ae_ball_iff M.countable).mpr fun f _ ↦ (ae_ball_iff M.countable).mpr fun a _ ↦
      (ae_ball_iff M.countable).mpr fun W _ ↦ ?_
    by_cases h : IsInjection ZFSet.omega κ e ∧ IsLevelCode c ∧ IsLevelCode a ∧
      ∀ i j, apply f (zfNat i) = apply e (zfNat j) → apply e (zfNat j) ∈ W
    · obtain ⟨he, hc, ha, hd⟩ := h
      filter_upwards [ae_all_iff.mpr fun ε ↦ ae_meets he hc ha hd ε] with x hx _ _ _ _ using hx
    · exact .of_forall fun _ he hc ha hd ↦ (h ⟨he, hc, ha, hd⟩).elim
  filter_upwards [h1, h2] with x h1 h2
  exact ⟨fun W hW ↦ h1 W hW hW, h2⟩

/-! ### The system -/

private theorem pair_mem_pairSep {P : ZFSet.{u} → ZFSet.{u} → Prop} {a b x y : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep P x y ↔ a ∈ x ∧ b ∈ y ∧ P a b := by
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a', ha, b', hb, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨ha, hb, h'⟩
  · exact fun ⟨ha, hb, h⟩ ↦ ⟨a, ha, b, hb, rfl, h⟩

section System

variable {M : CTM.{u}} {N : Set ZFSet.{u}} [TransitiveModel N] {κ μ : ZFSet.{u}}
  {x : ZFSet.{u} → Bool} {ν V U O C₀ C₁ C₂ Y L T : ZFSet.{u}}

/-- The injections from `ω` to `κ`. -/
local notation "E" => injs M.carrier κ

/-- The level codes. -/
local notation "Cc" => codes M.carrier

/-- The parts of functions from `ω` to `κ`. -/
local notation "Pw" => powersetIn M.carrier (ZFSet.prod ZFSet.omega κ)

variable (M κ) in
/-- The pairs of an injection and a level code. -/
private noncomputable def pairs : ZFSet.{u} := ZFSet.prod E Cc

local notation "D" => pairs M κ

local notation "DD" => ZFSet.prod D D

variable (M κ) in
/-- The readings. -/
private noncomputable def readings : ZFSet.{u} := ZFSet.prod D DD

local notation "S" => readings M κ

variable (M κ) in
/-- The types. -/
private noncomputable def types : ZFSet.{u} := ZFSet.prod Pw Cc

local notation "Θ" => types M κ

private theorem mem_D (hκ : κ ∈ M.carrier) {d : ZFSet.{u}} :
    d ∈ D ↔ ∃ e c, d = ZFSet.pair e c ∧ (e ∈ M.carrier ∧
    IsInjection ZFSet.omega κ e) ∧ c ∈ M.carrier ∧ IsLevelCode c := by
  constructor
  · intro h
    obtain ⟨e, he, c, hc, rfl⟩ := ZFSet.mem_prod.mp h
    exact ⟨e, c, rfl, (mem_injs hκ).mp he, mem_codes.mp hc⟩
  · rintro ⟨e, c, rfl, he, hc⟩
    exact ZFSet.pair_mem_prod.mpr ⟨(mem_injs hκ).mpr he, mem_codes.mpr hc⟩

private theorem mem_S {s : ZFSet.{u}} : s ∈ S ↔ ∃ d₀ ∈ D, ∃ d₁ ∈ D, ∃ d₂ ∈ D,
    s = ZFSet.pair d₀ (ZFSet.pair d₁ d₂) := by
  constructor
  · intro h
    obtain ⟨d₀, h₀, q, hq, rfl⟩ := ZFSet.mem_prod.mp h
    obtain ⟨d₁, h₁, d₂, h₂, rfl⟩ := ZFSet.mem_prod.mp hq
    exact ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl⟩
  · rintro ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨h₀, ZFSet.pair_mem_prod.mpr ⟨h₁, h₂⟩⟩

private theorem ran_subset {e : ZFSet.{u}} (he : IsInjection ZFSet.omega κ e) : ran e ⊆ κ :=
  fun ξ hξ ↦ by
  obtain ⟨i, hi⟩ := mem_ran.mp hξ
  exact (ZFSet.pair_mem_prod.mp (he.1.1 hi)).2

private theorem triple_inj {d₀ d₁ d₂ a b c : ZFSet.{u}}
    (h : ZFSet.pair d₀ (ZFSet.pair d₁ d₂) = ZFSet.pair a (ZFSet.pair b c)) :
    d₀ = a ∧ d₁ = b ∧ d₂ = c := by
  obtain ⟨h, h'⟩ := ZFSet.pair_inj.mp h
  exact ⟨h, ZFSet.pair_inj.mp h'⟩

private theorem cut_mem (hκ : κ ∈ M.carrier) (γ) (hγ : γ ∈ κ) : γ ∪ ZFSet.omega ∈ M.carrier :=
  union_mem (trans hκ hγ) omega_mem

private theorem cut_subset (hκo : ZFSet.IsOrdinal κ) (hω : ZFSet.omega ⊆ κ) (γ) (hγ : γ ∈ κ) :
    γ ∪ ZFSet.omega ⊆ κ := fun _ hξ ↦
  (ZFSet.mem_union.mp hξ).elim (fun h ↦ hκo.isTransitive _ hγ h) fun h ↦ hω h

private theorem omega_subset_cut (γ : ZFSet.{u}) : ZFSet.omega ⊆ γ ∪ ZFSet.omega := fun _ hξ ↦
  ZFSet.mem_union.mpr (.inr hξ)

private theorem low_mem (hκ : κ ∈ M.carrier) (e) (he : e ∈ M.carrier) (γ) (hγ : γ ∈ κ) :
    low e (γ ∪ ZFSet.omega) ∈ M.carrier := inter_mem he (prod_mem omega_mem (cut_mem hκ γ hγ))

private theorem low_mem_parts (hκ : κ ∈ M.carrier) (e) (he : e ∈ M.carrier)
    (hei : IsInjection ZFSet.omega κ e) (γ) (hγ : γ ∈ κ) :
    low e (γ ∪ ZFSet.omega) ∈ Pw :=
  (mem_powersetIn (prod_mem omega_mem hκ)).mpr ⟨low_mem hκ e he γ hγ,
    fun _ hp ↦ hei.1.1 (ZFSet.mem_inter.mp hp).1⟩

variable (M N κ x ν V U O C₀ C₁ C₂ Y L T) in
/-- The relations of the system: `V` gives the values and `U` the coordinates of a pair, `O` the
supports, `C₀`, `C₁`, `C₂` the sets read, `Y` the types, `L` the large sets and `T` the traces. The
strings are numbered by `ν`. -/
private structure Sys : Prop where
  subset : M.carrier ⊆ N
  graph_mem : graph x κ ∈ N
  num_mem : ν ∈ M.carrier
  num : IsInjection rndBinSeqs ZFSet.omega ν
  val : ∀ e c, ZFSet.pair e c ∈ D → ∀ n : ℕ,
    ZFSet.pair (ZFSet.pair e c) (zfNat n) ∈ V ↔ n ∈ value c (along x e)
  coord : ∀ e c, ZFSet.pair e c ∈ D → ∀ ξ, ZFSet.pair (ZFSet.pair e c) ξ ∈ U ↔ ξ ∈ ran e
  supp : ∀ d₀ ∈ D, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ∀ ξ ∈ κ,
    ZFSet.pair (ZFSet.pair d₀ (ZFSet.pair d₁ d₂)) ξ ∈ O ↔ ξ ∉ ZFSet.omega ∧
      (ZFSet.pair d₀ ξ ∈ U ∨ ZFSet.pair d₁ ξ ∈ U ∨ ZFSet.pair d₂ ξ ∈ U)
  col : ∀ d₀ ∈ D, ∀ d₁ ∈ D, ∀ d₂ ∈ D, ∀ n ∈ ZFSet.omega,
    (ZFSet.pair (ZFSet.pair d₀ (ZFSet.pair d₁ d₂)) n ∈ C₀ ↔ ZFSet.pair d₀ n ∈ V) ∧
    (ZFSet.pair (ZFSet.pair d₀ (ZFSet.pair d₁ d₂)) n ∈ C₁ ↔ ZFSet.pair d₁ n ∈ V) ∧
    (ZFSet.pair (ZFSet.pair d₀ (ZFSet.pair d₁ d₂)) n ∈ C₂ ↔ ZFSet.pair d₂ n ∈ V)
  type : ∀ γ ∈ κ, ∀ e c r, ZFSet.pair e c ∈ D → r ∈ DD → ∀ t ∈ Θ,
    ZFSet.pair γ (ZFSet.pair (ZFSet.pair (ZFSet.pair e c) r) t) ∈ Y ↔
      t = ZFSet.pair (low e (γ ∪ ZFSet.omega)) c
  large : ∀ t ∈ Θ, ∀ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, ZFSet.pair t (ZFSet.pair k n) ∈ L ↔
    ∃ v ∈ rndBinSeqs.{u}, ZFSet.pair v k ∈ ν ∧ Half N (graph x κ) t v n
  trace : ∀ e c r, ZFSet.pair e c ∈ D → r ∈ DD → ∀ k ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair (ZFSet.pair e c) r) k ∈ T ↔
      ∃ l, ZFSet.pair (word (along x e) l) k ∈ ν

private theorem exists_sys (hκ : κ ∈ M.carrier) (hs : M.carrier ⊆ N) (hg : graph x κ ∈ N) :
    S ∈ N ∧ Θ ∈ N ∧ ∃ ν, ∃ V ∈ N, ∃ U ∈ N, ∃ O ∈ N, ∃ C₀ ∈ N, ∃ C₁ ∈ N, ∃ C₂ ∈ N, ∃ Y ∈ N,
      ∃ L ∈ N, ∃ T ∈ N, Sys M N κ x ν V U O C₀ C₁ C₂ Y L T := by
  have hκN : κ ∈ N := hs hκ
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ N := zfNat_two_mem
  have hEM : E ∈ M.carrier := injs_mem hκ
  have hCM : Cc ∈ M.carrier := codes_mem
  have hE : E ∈ N := hs hEM
  have hCc : Cc ∈ N := hs hCM
  have hPwM : Pw ∈ M.carrier := powersetIn_mem (prod_mem omega_mem hκ)
  have hD : D ∈ N := prod_mem hE hCc
  have hDD : DD ∈ N := prod_mem hD hD
  have hS : S ∈ N := prod_mem hD hDD
  have hPw : Pw ∈ N := hs hPwM
  have hΘ : Θ ∈ N := prod_mem hPw hCc
  have hSΘ : ZFSet.prod S Θ ∈ N := prod_mem hS hΘ
  have hωω : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ N := prod_mem omega_mem omega_mem
  obtain ⟨ν, hνM, hν⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  have hνN : ν ∈ N := hs hνM
  obtain ⟨V, hVN, hV⟩ : ∃ V ∈ N, ∀ e c, ZFSet.pair e c ∈ D → ∀ n : ℕ,
      ZFSet.pair (ZFSet.pair e c) (zfNat n) ∈ V ↔ n ∈ value c (along x e) := by
    refine ⟨ZFSet.pairSep (fun d n ↦ ∃ e ∈ E, ∃ c ∈ Cc, d = ZFSet.pair e c ∧
      Val N (graph x κ) e c n) D ZFSet.omega, pairSep_mem (by unfold Val Fol; zfdef) hD omega_mem,
      fun e c hd n ↦ ?_⟩
    obtain ⟨he, hc⟩ := ZFSet.pair_mem_prod.mp hd
    obtain ⟨heM, hei⟩ := (mem_injs hκ).mp he
    rw [pair_mem_pairSep, and_iff_right hd, and_iff_right (zfNat_mem_omega n),
      ← val_iff hei (hs heM) (ran_subset hei)]
    constructor
    · rintro ⟨e', -, c', -, h, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact h'
    · exact fun h ↦ ⟨e, he, c, hc, rfl, h⟩
  obtain ⟨U, hUN, hU⟩ : ∃ U ∈ N, ∀ e c, ZFSet.pair e c ∈ D → ∀ ξ,
      ZFSet.pair (ZFSet.pair e c) ξ ∈ U ↔ ξ ∈ ran e := by
    refine ⟨ZFSet.pairSep (fun d ξ ↦ ∃ e ∈ E, ∃ c ∈ Cc, d = ZFSet.pair e c ∧
      ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i ξ ∈ e) D κ, pairSep_mem (by zfdef) hD hκN,
      fun e c hd ξ ↦ ?_⟩
    obtain ⟨he, hc⟩ := ZFSet.pair_mem_prod.mp hd
    obtain ⟨heM, hei⟩ := (mem_injs hκ).mp he
    rw [pair_mem_pairSep, and_iff_right hd, mem_ran]
    constructor
    · rintro ⟨-, e', -, c', -, h, i, -, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨i, h'⟩
    · rintro ⟨i, hi⟩
      obtain ⟨hiω, hξ⟩ := ZFSet.pair_mem_prod.mp (hei.1.1 hi)
      exact ⟨hξ, e, he, c, hc, rfl, i, hiω, hi⟩
  let O := ZFSet.pairSep (fun s ξ ↦ ξ ∉ ZFSet.omega.{u} ∧ ∃ d₀ ∈ D, ∃ d₁ ∈ D, ∃ d₂ ∈ D,
    s = ZFSet.pair d₀ (ZFSet.pair d₁ d₂) ∧
      (ZFSet.pair d₀ ξ ∈ U ∨ ZFSet.pair d₁ ξ ∈ U ∨ ZFSet.pair d₂ ξ ∈ U)) S κ
  have hON : O ∈ N := pairSep_mem (by zfdef) hS hκN
  have hO (d₀) (h₀ : d₀ ∈ D) (d₁) (h₁ : d₁ ∈ D) (d₂) (h₂ : d₂ ∈ D) (ξ) (hξ : ξ ∈ κ) :
      ZFSet.pair (ZFSet.pair d₀ (ZFSet.pair d₁ d₂)) ξ ∈ O ↔ ξ ∉ ZFSet.omega ∧
        (ZFSet.pair d₀ ξ ∈ U ∨ ZFSet.pair d₁ ξ ∈ U ∨ ZFSet.pair d₂ ξ ∈ U) := by
    rw [pair_mem_pairSep, and_iff_right (mem_S.mpr ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl⟩),
      and_iff_right hξ]
    refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl, h⟩⟩
    rintro ⟨a, -, b, -, c, -, h, h'⟩
    obtain ⟨rfl, rfl, rfl⟩ := triple_inj h
    exact h'
  let C₀ := ZFSet.pairSep (fun s n ↦ ∃ d₀ ∈ D, ∃ d₁ ∈ D, ∃ d₂ ∈ D,
    s = ZFSet.pair d₀ (ZFSet.pair d₁ d₂) ∧ ZFSet.pair d₀ n ∈ V) S ZFSet.omega
  let C₁ := ZFSet.pairSep (fun s n ↦ ∃ d₀ ∈ D, ∃ d₁ ∈ D, ∃ d₂ ∈ D,
    s = ZFSet.pair d₀ (ZFSet.pair d₁ d₂) ∧ ZFSet.pair d₁ n ∈ V) S ZFSet.omega
  let C₂ := ZFSet.pairSep (fun s n ↦ ∃ d₀ ∈ D, ∃ d₁ ∈ D, ∃ d₂ ∈ D,
    s = ZFSet.pair d₀ (ZFSet.pair d₁ d₂) ∧ ZFSet.pair d₂ n ∈ V) S ZFSet.omega
  have hC₀N : C₀ ∈ N := pairSep_mem (by zfdef) hS omega_mem
  have hC₁N : C₁ ∈ N := pairSep_mem (by zfdef) hS omega_mem
  have hC₂N : C₂ ∈ N := pairSep_mem (by zfdef) hS omega_mem
  have hC (d₀) (h₀ : d₀ ∈ D) (d₁) (h₁ : d₁ ∈ D) (d₂) (h₂ : d₂ ∈ D) (n) (hn : n ∈ ZFSet.omega) :
      (ZFSet.pair (ZFSet.pair d₀ (ZFSet.pair d₁ d₂)) n ∈ C₀ ↔ ZFSet.pair d₀ n ∈ V) ∧
      (ZFSet.pair (ZFSet.pair d₀ (ZFSet.pair d₁ d₂)) n ∈ C₁ ↔ ZFSet.pair d₁ n ∈ V) ∧
      (ZFSet.pair (ZFSet.pair d₀ (ZFSet.pair d₁ d₂)) n ∈ C₂ ↔ ZFSet.pair d₂ n ∈ V) := by
    simp only [C₀, C₁, C₂, pair_mem_pairSep, mem_S.mpr ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl⟩, hn, true_and]
    refine ⟨⟨?_, fun h ↦ ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl, h⟩⟩,
      ⟨?_, fun h ↦ ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl, h⟩⟩,
      ⟨?_, fun h ↦ ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl, h⟩⟩⟩ <;>
    · rintro ⟨a, -, b, -, c, -, h, h'⟩
      obtain ⟨rfl, rfl, rfl⟩ := triple_inj h
      exact h'
  let Y := ZFSet.pairSep (fun γ q ↦ ∃ e ∈ E, ∃ c ∈ Cc, ∃ r ∈ DD, ∃ p ∈ Pw,
    q = ZFSet.pair (ZFSet.pair (ZFSet.pair e c) r) (ZFSet.pair p c) ∧
      ∀ i ∈ ZFSet.omega.{u}, ∀ ξ ∈ κ, (ZFSet.pair i ξ ∈ p ↔
        ZFSet.pair i ξ ∈ e ∧ (ξ ∈ γ ∨ ξ ∈ ZFSet.omega.{u}))) κ (ZFSet.prod S Θ)
  have hYN : Y ∈ N := pairSep_mem (by zfdef) hκN hSΘ
  have hY (γ) (hγ : γ ∈ κ) (e c r) (hd : ZFSet.pair e c ∈ D) (hr : r ∈ DD) (t) (ht : t ∈ Θ) :
      ZFSet.pair γ (ZFSet.pair (ZFSet.pair (ZFSet.pair e c) r) t) ∈ Y ↔
        t = ZFSet.pair (low e (γ ∪ ZFSet.omega)) c := by
    obtain ⟨he, hc⟩ := ZFSet.pair_mem_prod.mp hd
    obtain ⟨heM, hei⟩ := (mem_injs hκ).mp he
    rw [pair_mem_pairSep, and_iff_right hγ, and_iff_right (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hr⟩, ht⟩ : _ ∈ ZFSet.prod S Θ)]
    constructor
    · rintro ⟨e', -, c', -, r', -, p, hp, h, h'⟩
      obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
      obtain ⟨h₃, -⟩ := ZFSet.pair_inj.mp h₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₃
      rw [h₂]
      congr 1
      refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
      · obtain ⟨i, hi, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp
          (((mem_powersetIn (prod_mem omega_mem hκ)).mp hp).2 hz)
        have := (h' i hi ξ hξ).mp hz
        exact (pair_mem_low hei).mpr ⟨this.1, ZFSet.mem_union.mpr this.2⟩
      · obtain ⟨i, hi, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hei.1.1 (ZFSet.mem_inter.mp hz).1)
        have := (pair_mem_low hei).mp hz
        exact (h' i hi ξ hξ).mpr ⟨this.1, ZFSet.mem_union.mp this.2⟩
    · rintro rfl
      refine ⟨e, he, c, hc, r, hr, _, low_mem_parts hκ e heM hei γ hγ, rfl, fun i _ ξ _ ↦ ?_⟩
      rw [pair_mem_low hei, ZFSet.mem_union]
  let L := ZFSet.pairSep (fun t q ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
    q = ZFSet.pair k n ∧ ∃ v ∈ rndBinSeqs.{u}, ZFSet.pair v k ∈ ν ∧ Half N (graph x κ) t v n) Θ
      (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hLN : L ∈ N := pairSep_mem (by zfdef [definable3_half hg]) hΘ hωω
  have hL (t) (ht : t ∈ Θ) (k) (hk : k ∈ ZFSet.omega) (n) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair t (ZFSet.pair k n) ∈ L ↔
        ∃ v ∈ rndBinSeqs.{u}, ZFSet.pair v k ∈ ν ∧ Half N (graph x κ) t v n := by
    rw [pair_mem_pairSep, and_iff_right ht, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hk, hn⟩)]
    constructor
    · rintro ⟨k', -, n', -, h, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact h'
    · exact fun h ↦ ⟨k, hk, n, hn, rfl, h⟩
  let T := ZFSet.pairSep (fun s k ↦ ∃ e ∈ E, ∃ c ∈ Cc, ∃ r ∈ DD,
    s = ZFSet.pair (ZFSet.pair e c) r ∧ ∃ v ∈ rndBinSeqs.{u}, ZFSet.pair v k ∈ ν ∧
      Fol N (graph x κ) e v) S ZFSet.omega
  have hTN : T ∈ N := pairSep_mem (by unfold Fol; zfdef) hS omega_mem
  have hT (e c r) (hd : ZFSet.pair e c ∈ D) (hr : r ∈ DD) (k) (hk : k ∈ ZFSet.omega) :
      ZFSet.pair (ZFSet.pair (ZFSet.pair e c) r) k ∈ T ↔
        ∃ l, ZFSet.pair (word (along x e) l) k ∈ ν := by
    obtain ⟨he, hc⟩ := ZFSet.pair_mem_prod.mp hd
    obtain ⟨heM, hei⟩ := (mem_injs hκ).mp he
    rw [pair_mem_pairSep, and_iff_right (show _ ∈ S from ZFSet.pair_mem_prod.mpr ⟨hd, hr⟩),
      and_iff_right hk]
    constructor
    · rintro ⟨e', -, c', -, r', -, h, v, hv, hvk, hf⟩
      obtain ⟨h₁, -⟩ := ZFSet.pair_inj.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
      obtain ⟨l, rfl⟩ := (fol_iff hei (hs heM) (ran_subset hei) hv).mp hf
      exact ⟨l, hvk⟩
    · rintro ⟨l, hl⟩
      exact ⟨e, he, c, hc, r, hr, rfl, _, word_mem _ _, hl,
        (fol_iff hei (hs heM) (ran_subset hei) (word_mem _ _)).mpr ⟨l, rfl⟩⟩
  exact ⟨hS, hΘ, ν, V, hVN, U, hUN, O, hON, C₀, hC₀N, C₁, hC₁N, C₂, hC₂N, Y, hYN, L, hLN, T, hTN,
    hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩

omit [TransitiveModel N] in
/-- Sets of naturals in the intermediate model are read with coordinates in `W`. -/
private theorem Sys.exists_pair (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) (hgood : Good M κ x) (W) (hW : W ∈ M.carrier)
    (hωW : ZFSet.omega ⊆ W) (hWκ : W ⊆ κ) (R)
    (hR : R ∈ (M.extend _ (hgood.generic W hW hωW)).carrier) : ∃ d ∈ D,
      (∀ ξ, ZFSet.pair d ξ ∈ U → ξ ∈ W) ∧ ∀ n ∈ ZFSet.omega, ZFSet.pair d n ∈ V ↔ n ∈ R := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  obtain ⟨e, he, hei, c, hc, hcl, h⟩ := exists_value M hW hωW (hgood.generic W hW hωW) hR
  have hei' : IsInjection ZFSet.omega κ e :=
    ⟨⟨fun p hp ↦ by
      obtain ⟨i, hi, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hei.1.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hWκ hξ⟩, hei.1.2⟩, fun i hi j hj ξ _ h h' ↦
        hei.2 i hi j hj ξ (ZFSet.pair_mem_prod.mp (hei.1.1 h)).2 h h'⟩
  have hd := (mem_D hκ).mpr ⟨e, c, rfl, ⟨he, hei'⟩, hc, hcl⟩
  refine ⟨_, hd, fun ξ hξ ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_ran.mp ((hU e c hd ξ).mp hξ)
    exact (ZFSet.pair_mem_prod.mp (hei.1.1 hi)).2
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [hV e c hd, h]

omit [TransitiveModel N] in
/-- Sets of naturals in the intermediate model are read with supports in `W`. -/
private theorem Sys.exists_read (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) (hgood : Good M κ x) (W) (hW : W ∈ M.carrier)
    (hωW : ZFSet.omega ⊆ W) (hWκ : W ⊆ κ) (R)
    (hR : R ∈ (M.extend _ (hgood.generic W hW hωW)).carrier) : ∃ t ∈ S,
      (∀ ξ ∈ κ, ZFSet.pair t ξ ∈ O → ξ ∉ ZFSet.omega ∧ ξ ∈ W) ∧
        ∀ n ∈ ZFSet.omega, ZFSet.pair t n ∈ C₀ ↔ n ∈ R := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  obtain ⟨d, hd, hdU, hdV⟩ := hsys.exists_pair hκ hgood W hW hωW hWκ R hR
  refine ⟨_, mem_S.mpr ⟨d, hd, d, hd, d, hd, rfl⟩, fun ξ hξ h ↦ ?_, fun n hn ↦ ?_⟩
  · rw [hO d hd d hd d hd ξ hξ] at h
    exact ⟨h.1, hdU ξ (by tauto)⟩
  · rw [(hC d hd d hd d hd n hn).1, hdV n hn]

private theorem model_mem (hgood : Good M κ x) (W) (hW : W ∈ M.carrier)
    (hωW : ZFSet.omega ⊆ W) :
      M.carrier ⊆ (M.extend _ (hgood.generic W hW hωW)).carrier ∧
        graph x W ∈ (M.extend _ (hgood.generic W hW hωW)).carrier :=
    ⟨subset_genericExtension _ (hgood.generic W hW hωW).one_mem,
      graph_mem M hW hωW (hgood.generic W hW hωW)⟩

omit [TransitiveModel N] in
/-- Types exist. -/
private theorem Sys.exists_type (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) :
    ∀ γ ∈ κ, ∀ s ∈ S, ∃ t ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  intro γ hγ s hsS
  obtain ⟨d, hd, r, hr, rfl⟩ := ZFSet.mem_prod.mp hsS
  obtain ⟨e, c, rfl, ⟨heM, hei⟩, hc⟩ := (mem_D hκ).mp hd
  have ht : ZFSet.pair (low e (γ ∪ ZFSet.omega)) c ∈ Θ :=
    ZFSet.pair_mem_prod.mpr ⟨low_mem_parts hκ e heM hei γ hγ, mem_codes.mpr hc⟩
  exact ⟨_, ht, (hY γ hγ e c r hd hr _ ht).mpr rfl⟩

omit [TransitiveModel N] in
/-- Types are unique. -/
private theorem Sys.type_unique (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) :
    ∀ γ ∈ κ, ∀ s ∈ S, ∀ t ∈ Θ, ∀ t' ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y →
      ZFSet.pair γ (ZFSet.pair s t') ∈ Y → t = t' := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  intro γ hγ s hsS t ht t' ht' h h'
  obtain ⟨d, hd, r, hr, rfl⟩ := ZFSet.mem_prod.mp hsS
  obtain ⟨e, c, rfl, -⟩ := (mem_D hκ).mp hd
  rw [(hY γ hγ e c r hd hr _ ht).mp h, (hY γ hγ e c r hd hr _ ht').mp h']

omit [TransitiveModel N] in
/-- There are few types at a point. -/
private theorem Sys.small (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hκo : ZFSet.IsOrdinal κ) (hμ : μ ∈ M.carrier)
    (hμc : IsCardinalIn M.carrier μ) (hωμ : ZFSet.omega ⊆ μ)
    (hκμ : ∀ γ ∈ κ, HasInjectionIn M.carrier γ μ)
    (hP : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) μ)
    (hF : HasInjectionIn M.carrier (funsIn M.carrier ZFSet.omega μ) μ) :
    ∀ γ ∈ κ, ∃ f ∈ N, (∀ s ∈ S, ∀ t ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y →
        ∃ m ∈ μ, ZFSet.pair t m ∈ f) ∧
      ∀ t ∈ Θ, ∀ t' ∈ Θ, ∀ m ∈ μ, ZFSet.pair t m ∈ f → ZFSet.pair t' m ∈ f → t = t' := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  intro γ hγ
  let X := ZFSet.sep (fun p ↦ ∃ e ∈ E, ∀ i ∈ ZFSet.omega.{u}, ∀ ξ ∈ κ, (ZFSet.pair i ξ ∈ p ↔
    ZFSet.pair i ξ ∈ e ∧ (ξ ∈ γ ∨ ξ ∈ ZFSet.omega.{u}))) Pw
  have hγM : γ ∈ M.carrier := trans hκ hγ
  have hPwM : Pw ∈ M.carrier := powersetIn_mem (prod_mem omega_mem hκ)
  have hCM : Cc ∈ M.carrier := codes_mem
  have hEM : E ∈ M.carrier := injs_mem hκ
  have hXM : X ∈ M.carrier := sep_mem_of_definable (by zfdef) hPwM
  have hcut : HasInjectionIn M.carrier (γ ∪ ZFSet.omega) μ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκo.mem hγ) isOrdinal_omega with h | h | h
    · refine hasInjectionIn_of_subset (cut_mem hκ γ hγ) fun ξ hξ ↦ hωμ ?_
      exact (ZFSet.mem_union.mp hξ).elim (fun h' ↦ isOrdinal_omega.isTransitive _ h h') id
    · refine hasInjectionIn_of_subset (cut_mem hκ γ hγ) fun ξ hξ ↦ hωμ ?_
      exact (ZFSet.mem_union.mp hξ).elim (fun h' ↦ h ▸ h') id
    · have : γ ∪ ZFSet.omega = γ := ZFSet.ext fun ξ ↦ ⟨fun hξ ↦ (ZFSet.mem_union.mp hξ).elim id
        fun h' ↦ (hκo.mem hγ).isTransitive _ h h', fun h ↦ ZFSet.mem_union.mpr (.inl h)⟩
      rw [this]
      exact hκμ γ hγ
  have hXμ := parts_card_le hκ hμ hF (cut_mem hκ γ hγ) (cut_subset hκo hω γ hγ)
    (omega_subset_cut γ) hcut hXM
    fun p hp ↦ by
      obtain ⟨hp, e, he, h⟩ := ZFSet.mem_sep.mp hp
      have hei := ((mem_injs hκ).mp he).2
      refine ⟨e, he, ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩⟩
      · obtain ⟨i, hi, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp
          (((mem_powersetIn (prod_mem omega_mem hκ)).mp hp).2 hz)
        have := (h i hi ξ hξ).mp hz
        exact (pair_mem_low hei).mpr ⟨this.1, ZFSet.mem_union.mpr this.2⟩
      · obtain ⟨i, hi, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hei.1.1 (ZFSet.mem_inter.mp hz).1)
        have := (pair_mem_low hei).mp hz
        exact (h i hi ξ hξ).mpr ⟨this.1, ZFSet.mem_union.mp this.2⟩
  obtain ⟨f, hfM, hf⟩ := hasInjectionIn_prod_of_bounds hμ hμc hωμ hXM hCM hXμ
    (codes_card_le hμ hP)
  refine ⟨f, hs hfM, fun s hsS t ht h ↦ ?_, fun t _ t' _ m hm h h' ↦ ?_⟩
  · obtain ⟨d, hd, r, hr, rfl⟩ := ZFSet.mem_prod.mp hsS
    obtain ⟨e, c, rfl, ⟨heM, hei⟩, hc⟩ := (mem_D hκ).mp hd
    obtain rfl := (hY γ hγ e c r hd hr _ ht).mp h
    have ht' : ZFSet.pair (low e (γ ∪ ZFSet.omega)) c ∈ ZFSet.prod X Cc :=
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨low_mem_parts hκ e heM hei γ hγ, e,
        (mem_injs hκ).mpr ⟨heM, hei⟩, fun i _ ξ _ ↦ by rw [pair_mem_low hei, ZFSet.mem_union]⟩,
        mem_codes.mpr hc⟩
    obtain ⟨m, hm, -⟩ := hf.1.2 _ ht'
    exact ⟨m, (ZFSet.pair_mem_prod.mp (hf.1.1 hm)).2, hm⟩
  · exact hf.2 _ (ZFSet.pair_mem_prod.mp (hf.1.1 h)).1 _
      (ZFSet.pair_mem_prod.mp (hf.1.1 h')).1 m hm h h'

omit [TransitiveModel N] in
/-- Supports are countable. -/
private theorem Sys.countable_supp (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) :
    ∀ s ∈ S, ∃ f ∈ N, (∀ ξ ∈ κ, ZFSet.pair s ξ ∈ O → ∃ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ f) ∧
      ∀ ξ ∈ κ, ∀ η ∈ κ, ∀ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ f → ZFSet.pair η n ∈ f → ξ = η := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  intro s hsS
  obtain ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl⟩ := mem_S.mp hsS
  have hcount {d} (hd : d ∈ D) : ∃ A ∈ M.carrier, IsCountableIn M.carrier A ∧
      ∀ ξ, ZFSet.pair d ξ ∈ U → ξ ∈ A := by
    obtain ⟨e, c, rfl, ⟨heM, hei⟩, -⟩ := (mem_D hκ).mp hd
    exact ⟨ran e, ran_mem heM, Forcing.SplittingCompacta.countable_ran hκ
      ((mem_funsIn omega_mem hκ).mpr ⟨heM, hei.1⟩), fun ξ h ↦ (hU e c hd ξ).mp h⟩
  obtain ⟨A₀, hA₀, hc₀, hU₀⟩ := hcount h₀
  obtain ⟨A₁, hA₁, hc₁, hU₁⟩ := hcount h₁
  obtain ⟨A₂, hA₂, hc₂, hU₂⟩ := hcount h₂
  have hA₁₂ := union_mem hA₁ hA₂
  obtain ⟨f, hfM, hf⟩ := Forcing.isCountableIn_union hA₀ hA₁₂ hc₀
    (Forcing.isCountableIn_union hA₁ hA₂ hc₁ hc₂)
  refine ⟨f, hs hfM, fun ξ hξ h ↦ ?_, fun ξ _ η _ n hn h h' ↦ ?_⟩
  · rw [hO d₀ h₀ d₁ h₁ d₂ h₂ ξ hξ] at h
    have hξA : ξ ∈ A₀ ∪ (A₁ ∪ A₂) := by
      rw [ZFSet.mem_union, ZFSet.mem_union]
      exact h.2.imp (hU₀ ξ) (.imp (hU₁ ξ) (hU₂ ξ))
    obtain ⟨n, hn, -⟩ := hf.1.2 ξ hξA
    exact ⟨n, (ZFSet.pair_mem_prod.mp (hf.1.1 hn)).2, hn⟩
  · exact hf.2 _ (ZFSet.pair_mem_prod.mp (hf.1.1 h)).1 _
      (ZFSet.pair_mem_prod.mp (hf.1.1 h')).1 n hn h h'

omit [TransitiveModel N] in
/-- The type depends on the support below a point. -/
private theorem Sys.local_type (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) :
    ∀ β ∈ κ, ∀ γ ∈ κ, γ ⊆ β → ∀ s ∈ S, (∀ ξ ∈ κ, ZFSet.pair s ξ ∈ O → ξ ∈ β → ξ ∈ γ) →
      ∀ t ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y → ZFSet.pair β (ZFSet.pair s t) ∈ Y := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  intro β hβ γ hγ hγβ s hsS hsupp t ht h
  obtain ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl⟩ := mem_S.mp hsS
  obtain ⟨e, c, rfl, ⟨heM, hei⟩, hc⟩ := (mem_D hκ).mp h₀
  have hr : ZFSet.pair d₁ d₂ ∈ DD := ZFSet.pair_mem_prod.mpr ⟨h₁, h₂⟩
  rw [hY γ hγ e c _ h₀ hr t ht] at h
  rw [hY β hβ e c _ h₀ hr t ht, h]
  congr 1
  refine ZFSet.ext fun z ↦ ?_
  by_cases hz : z ∈ e
  · obtain ⟨i, hi, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hei.1.1 hz)
    rw [pair_mem_low hei, pair_mem_low hei, ZFSet.mem_union, ZFSet.mem_union]
    refine and_congr_right fun _ ↦ ⟨fun h ↦ h.imp (fun h ↦ hγβ h) id, fun h ↦ ?_⟩
    by_cases hξω : ξ ∈ ZFSet.omega
    · exact .inr hξω
    · refine .inl (hsupp ξ hξ ((hO _ h₀ d₁ h₁ d₂ h₂ ξ hξ).mpr ⟨hξω, .inl ?_⟩)
        (h.resolve_right hξω))
      exact (hU e c h₀ ξ).mpr (mem_ran.mpr ⟨i, hz⟩)
  · exact iff_of_false (fun h ↦ hz (ZFSet.mem_inter.mp h).1) fun h ↦ hz (ZFSet.mem_inter.mp h).1

omit [TransitiveModel N] in
/-- Traces are infinite. -/
private theorem Sys.infinite_trace (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) :
    ∀ s ∈ S, ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ⊆ k ∧ ZFSet.pair s k ∈ T := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  intro s hsS m hm
  obtain ⟨d, hd, r, hr, rfl⟩ := ZFSet.mem_prod.mp hsS
  obtain ⟨e, c, rfl, -⟩ := (mem_D hκ).mp hd
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hidx (l : ℕ) : ∃ k : ℕ, ZFSet.pair (word (along x e) l) (zfNat k) ∈ ν := by
    obtain ⟨k, hk, -⟩ := hν.1.2 _ (word_mem (along x e) l)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hν.1.1 hk)).2
    exact ⟨k, hk⟩
  choose idx hidx using hidx
  have hinj : Function.Injective idx := fun l l' h ↦ by
    have := hν.2 _ (word_mem (along x e) l) _ (word_mem (along x e) l') _
      (zfNat_mem_omega (idx l)) (hidx l) (h ▸ hidx l')
    have := congrArg dom this
    rw [dom_word, dom_word] at this
    exact zfNat_injective this
  obtain ⟨_, ⟨l, rfl⟩, hl⟩ := (Set.infinite_range_of_injective hinj).exists_gt m
  exact ⟨_, zfNat_mem_omega (idx l), zfNat_subset_iff.mpr hl.le,
    (hT e c r hd hr _ (zfNat_mem_omega _)).mpr ⟨l, hidx l⟩⟩

omit [TransitiveModel N] in
/-- The second set is read as a first set. -/
private theorem Sys.proj_one (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
     :
    ∀ s ∈ S, ∃ t ∈ S, (∀ ξ ∈ κ, ZFSet.pair t ξ ∈ O → ZFSet.pair s ξ ∈ O) ∧
      ∀ n ∈ ZFSet.omega, (ZFSet.pair t n ∈ C₀ ↔ ZFSet.pair s n ∈ C₁) := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  intro s hsS
  obtain ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl⟩ := mem_S.mp hsS
  refine ⟨_, mem_S.mpr ⟨d₁, h₁, d₁, h₁, d₁, h₁, rfl⟩, fun ξ hξ h ↦ ?_, fun n hn ↦ ?_⟩
  · rw [hO _ h₁ _ h₁ _ h₁ ξ hξ] at h
    rw [hO _ h₀ _ h₁ _ h₂ ξ hξ]
    tauto
  · rw [(hC _ h₁ _ h₁ _ h₁ n hn).1, (hC _ h₀ _ h₁ _ h₂ n hn).2.1]

omit [TransitiveModel N] in
/-- The third set is read as a first set. -/
private theorem Sys.proj_two (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
     :
    ∀ s ∈ S, ∃ t ∈ S, (∀ ξ ∈ κ, ZFSet.pair t ξ ∈ O → ZFSet.pair s ξ ∈ O) ∧
      ∀ n ∈ ZFSet.omega, (ZFSet.pair t n ∈ C₀ ↔ ZFSet.pair s n ∈ C₂) := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  intro s hsS
  obtain ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl⟩ := mem_S.mp hsS
  refine ⟨_, mem_S.mpr ⟨d₂, h₂, d₂, h₂, d₂, h₂, rfl⟩, fun ξ hξ h ↦ ?_, fun n hn ↦ ?_⟩
  · rw [hO _ h₂ _ h₂ _ h₂ ξ hξ] at h
    rw [hO _ h₀ _ h₁ _ h₂ ξ hξ]
    tauto
  · rw [(hC _ h₂ _ h₂ _ h₂ n hn).1, (hC _ h₀ _ h₁ _ h₂ n hn).2.2]

omit [TransitiveModel N] in
/-- Intersections are read. -/
private theorem Sys.inter (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hgood : Good M κ x) :
    ∀ s ∈ S, ∀ s' ∈ S, ∃ t ∈ S, (∀ ξ ∈ κ, ZFSet.pair t ξ ∈ O →
        ZFSet.pair s ξ ∈ O ∨ ZFSet.pair s' ξ ∈ O) ∧
      ∀ n ∈ ZFSet.omega, (ZFSet.pair t n ∈ C₀ ↔ ZFSet.pair s n ∈ C₀ ∧ ZFSet.pair s' n ∈ C₀) := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  intro s hsS s' hsS'
  obtain ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl⟩ := mem_S.mp hsS
  obtain ⟨d₀', h₀', d₁', h₁', d₂', h₂', rfl⟩ := mem_S.mp hsS'
  obtain ⟨e, c, rfl, ⟨heM, hei⟩, hcM, hcl⟩ := (mem_D hκ).mp h₀
  obtain ⟨e', c', rfl, ⟨heM', hei'⟩, hcM', hcl'⟩ := (mem_D hκ).mp h₀'
  let W := ZFSet.omega ∪ (ran e ∪ ran e')
  have hW : W ∈ M.carrier := union_mem omega_mem (union_mem (ran_mem heM) (ran_mem heM'))
  have hωW : ZFSet.omega ⊆ W := fun ξ h ↦ ZFSet.mem_union.mpr (.inl h)
  have h1W : ran e ⊆ W := fun ξ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h)))
  have h2W : ran e' ⊆ W := fun ξ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h)))
  have hWκ : W ⊆ κ := fun ξ h ↦ by
    rcases ZFSet.mem_union.mp h with h | h
    · exact hω h
    · exact (ZFSet.mem_union.mp h).elim (fun h ↦ ran_subset hei h) fun h ↦ ran_subset hei' h
  obtain ⟨hMW, hgW⟩ := model_mem hgood W hW hωW
  obtain ⟨R, hR, hR'⟩ := exists_val_mem hei (hMW heM) (hMW hcM) h1W hgW
  obtain ⟨Q, hQ, hQ'⟩ := exists_val_mem hei' (hMW heM') (hMW hcM') h2W hgW
  obtain ⟨t, ht, htO, htC⟩ := hsys.exists_read hκ hgood W hW hωW hWκ _ (inter_mem hR hQ)
  refine ⟨t, ht, fun ξ hξ h ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨hξω, hξW⟩ := htO ξ hξ h
    rw [hO _ h₀ _ h₁ _ h₂ ξ hξ, hO _ h₀' _ h₁' _ h₂' ξ hξ, hU e c h₀, hU e' c' h₀']
    have := ZFSet.mem_union.mp ((ZFSet.mem_union.mp hξW).resolve_left hξω)
    tauto
  · rw [htC n hn, (hC _ h₀ _ h₁ _ h₂ n hn).1, (hC _ h₀' _ h₁' _ h₂' n hn).1, ZFSet.mem_inter]
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [hR', hQ', hV e c h₀, hV e' c' h₀']

omit [TransitiveModel N] in
/-- Complements are read. -/
private theorem Sys.compl (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hgood : Good M κ x) :
    ∀ s ∈ S, ∃ t ∈ S, (∀ ξ ∈ κ, ZFSet.pair t ξ ∈ O → ZFSet.pair s ξ ∈ O) ∧
      ∀ n ∈ ZFSet.omega, (ZFSet.pair t n ∈ C₀ ↔ ¬ ZFSet.pair s n ∈ C₀) := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  intro s hsS
  obtain ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl⟩ := mem_S.mp hsS
  obtain ⟨e, c, rfl, ⟨heM, hei⟩, hcM, hcl⟩ := (mem_D hκ).mp h₀
  let W := ZFSet.omega ∪ ran e
  have hW : W ∈ M.carrier := union_mem omega_mem (ran_mem heM)
  have hωW : ZFSet.omega ⊆ W := fun ξ h ↦ ZFSet.mem_union.mpr (.inl h)
  have hWκ : W ⊆ κ := fun ξ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hω h) fun h ↦ ran_subset hei h
  obtain ⟨hMW, hgW⟩ := model_mem hgood W hW hωW
  obtain ⟨R, hR, hR'⟩ := exists_val_mem hei (hMW heM) (hMW hcM)
    (fun ξ h ↦ ZFSet.mem_union.mpr (.inr h)) hgW
  obtain ⟨t, ht, htO, htC⟩ := hsys.exists_read hκ hgood W hW hωW hWκ
    (ZFSet.sep (fun n ↦ ¬ n ∈ R) ZFSet.omega)
    (sep_mem_of_definable (by zfdef) omega_mem)
  refine ⟨t, ht, fun ξ hξ h ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨hξω, hξW⟩ := htO ξ hξ h
    rw [hO _ h₀ _ h₁ _ h₂ ξ hξ, hU e c h₀]
    exact ⟨hξω, .inl ((ZFSet.mem_union.mp hξW).resolve_left hξω)⟩
  · rw [htC n hn, (hC _ h₀ _ h₁ _ h₂ n hn).1, ZFSet.mem_sep, and_iff_right hn]
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [hR', hV e c h₀]

/-- The large sets are read below the point. -/
private theorem Sys.exists_large (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hκo : ZFSet.IsOrdinal κ) (hgood : Good M κ x) :
    ∀ γ ∈ κ, ∀ s ∈ S, ∀ t ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y → ∀ k ∈ ZFSet.omega, ∃ r ∈ S,
      (∀ ξ ∈ κ, ZFSet.pair r ξ ∈ O → ξ ∈ γ) ∧
        ∀ n ∈ ZFSet.omega, (ZFSet.pair r n ∈ C₀ ↔ ZFSet.pair t (ZFSet.pair k n) ∈ L) := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  intro γ hγ s hsS t ht h k hk
  obtain ⟨d, hd, r, hr, rfl⟩ := ZFSet.mem_prod.mp hsS
  obtain ⟨e, c, rfl, ⟨heM, hei⟩, hcM, hcl⟩ := (mem_D hκ).mp hd
  obtain rfl := (hY γ hγ e c r hd hr t ht).mp h
  obtain ⟨hMW, hgW⟩ := model_mem hgood _ (cut_mem hκ γ hγ) (omega_subset_cut γ)
  let K := (M.extend _ (hgood.generic _ (cut_mem hκ γ hγ) (omega_subset_cut γ))).carrier
  have hBK : rndBinSeqs.{u} ∈ K := rndBinSeqs_mem
  have hνK : ν ∈ K := hMW hνM
  have hkK : k ∈ K := trans omega_mem hk
  have hpK : low e (γ ∪ ZFSet.omega) ∈ K := hMW (low_mem hκ e heM γ hγ)
  have hcK : c ∈ K := hMW hcM
  have htK : ZFSet.pair (low e (γ ∪ ZFSet.omega)) c ∈ K := pair_mem hpK hcK
  obtain ⟨r', hr', hO', hC'⟩ := hsys.exists_read hκ hgood _ (cut_mem hκ γ hγ)
    (omega_subset_cut γ) (cut_subset hκo hω γ hγ)
    (ZFSet.sep (fun n ↦ ∃ v ∈ rndBinSeqs.{u}, ZFSet.pair v k ∈ ν ∧
      Half K (graph x (γ ∪ ZFSet.omega)) (ZFSet.pair (low e (γ ∪ ZFSet.omega)) c) v n)
        ZFSet.omega) (sep_mem_of_definable (by zfdef [definable3_half hgW]) omega_mem)
  refine ⟨r', hr', fun ξ hξ h ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨hξω, hξW⟩ := hO' ξ hξ h
    exact (ZFSet.mem_union.mp hξW).resolve_right hξω
  · rw [hC' n hn, ZFSet.mem_sep, and_iff_right hn, hL _ ht k hk n hn]
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine exists_congr fun v ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦ ?_
    obtain ⟨y, m, rfl⟩ := exists_word hv
    rw [half_iff hpK hcK hgW (isFunction_low hei) fun i ξ h ↦ ((pair_mem_low hei).mp h).2,
      half_iff (hs (low_mem hκ e heM γ hγ)) (hs hcM) hg (isFunction_low hei) fun i ξ h ↦
        cut_subset hκo hω γ hγ ((pair_mem_low hei).mp h).2]

/-- Randomness above a point. -/
private theorem Sys.meets_aux (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hκo : ZFSet.IsOrdinal κ) (hgood : Good M κ x)
    (γ) (hγ : γ ∈ κ) (e c) (hd : ZFSet.pair e c ∈ D) (f a) (hd' : ZFSet.pair f a ∈ D)
    (hsupp : ∀ ξ ∈ κ, ξ ∉ ZFSet.omega → ξ ∈ ran f → ξ ∈ ran e → ξ ∈ γ) (ε : Bool)
    (h : ∀ m : ℕ, ∃ k : ℕ, m ≤ k ∧ (∃ l, ZFSet.pair (word (along x e) l) (zfNat k) ∈ ν) ∧
      ∃ n ∈ value a (along x f), n ∈ signed ε {n | ZFSet.pair
        (ZFSet.pair (low e (γ ∪ ZFSet.omega)) c) (ZFSet.pair (zfNat k) (zfNat n)) ∈ L}) :
    ∃ n ∈ value a (along x f), n ∈ signed ε (value c (along x e)) := by
  obtain ⟨_, _, he, ⟨heM, hei⟩, hcM, hcl⟩ := (mem_D hκ).mp hd
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨_, _, he, ⟨hfM, hfi⟩, haM, hal⟩ := (mem_D hκ).mp hd'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  refine hgood.meets e heM c hcM f hfM a haM _ (cut_mem hκ γ hγ) hei hcl hal (fun i j hij ↦ ?_) ε ?_
  · by_cases hω' : apply e (zfNat j) ∈ ZFSet.omega
    · exact omega_subset_cut γ hω'
    · have hj : apply e (zfNat j) ∈ ran e := mem_ran.mpr ⟨_, pair_along hei j⟩
      exact ZFSet.mem_union.mpr (.inl (hsupp _ (ran_subset hei hj) hω'
        (hij ▸ mem_ran.mpr ⟨_, pair_along hfi i⟩) hj))
  have hidx (l : ℕ) : ∃ k : ℕ, ZFSet.pair (word (along x e) l) (zfNat k) ∈ ν := by
    obtain ⟨k, hk, -⟩ := hν.1.2 _ (word_mem (along x e) l)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hν.1.1 hk)).2
    exact ⟨k, hk⟩
  choose idx hidx using hidx
  intro hfin
  obtain ⟨b, hb⟩ := (hfin.image idx).bddAbove
  obtain ⟨k, hbk, ⟨l, hl⟩, n, hn, hnL⟩ := h (b + 1)
  have hkl : idx l = k := zfNat_injective ((isFunction_of_isFunc hν.1).2 _ _ _ (hidx l) hl)
  have hLl : {n | ZFSet.pair (ZFSet.pair (low e (γ ∪ ZFSet.omega)) c)
      (ZFSet.pair (zfNat k) (zfNat n)) ∈ L} =
        Large x (low e (γ ∪ ZFSet.omega)) c (along x e) l := by
    ext n
    have hhalf := half_iff (K := N) (x := x) (W := κ) (hs (low_mem hκ e heM γ hγ)) (hs hcM) hg
      (isFunction_low hei) (fun i ξ h ↦ cut_subset hκo hω γ hγ ((pair_mem_low hei).mp h).2)
      (y := along x e) (m := l) (n := n)
    rw [Set.mem_ofPred, hL _ (ZFSet.pair_mem_prod.mpr ⟨low_mem_parts hκ e heM hei γ hγ,
      mem_codes.mpr ⟨hcM, hcl⟩⟩) _ (zfNat_mem_omega k) _ (zfNat_mem_omega n), ← hhalf]
    constructor
    · rintro ⟨v, hv, hvk, hv'⟩
      obtain rfl := hν.2 _ hv _ (word_mem _ _) _ (zfNat_mem_omega k) hvk hl
      exact hv'
    · exact fun h ↦ ⟨_, word_mem _ _, hl, h⟩
  rw [hLl] at hnL
  have := hb (Set.mem_image_of_mem idx (⟨n, hn, hnL⟩ : l ∈ {m | ∃ n ∈ value a (along x f),
    n ∈ signed ε (Large x (low e (γ ∪ ZFSet.omega)) c (along x e) m)}))
  omega

/-- Randomness above a point, for the sets which are read. -/
private theorem Sys.meets (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hκo : ZFSet.IsOrdinal κ) (hgood : Good M κ x) :
    ∀ γ ∈ κ, ∀ s ∈ S, ∀ h ∈ S, ∀ t ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y →
      (∀ ξ ∈ κ, ZFSet.pair h ξ ∈ O → ZFSet.pair s ξ ∈ O → ξ ∈ γ) →
      (∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ⊆ k ∧ ZFSet.pair s k ∈ T ∧
        ∃ n ∈ ZFSet.omega, ZFSet.pair h n ∈ C₀ ∧ ZFSet.pair t (ZFSet.pair k n) ∈ L) →
      ∃ n ∈ ZFSet.omega, ZFSet.pair h n ∈ C₀ ∧ ZFSet.pair s n ∈ C₀ := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  intro γ hγ s hsS h hhS t ht hYt hsupp hinf
  obtain ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl⟩ := mem_S.mp hsS
  obtain ⟨d₀', h₀', d₁', h₁', d₂', h₂', rfl⟩ := mem_S.mp hhS
  obtain ⟨e, c, rfl, -⟩ := (mem_D hκ).mp h₀
  obtain ⟨f, a, rfl, -⟩ := (mem_D hκ).mp h₀'
  have hr : ZFSet.pair d₁ d₂ ∈ DD := ZFSet.pair_mem_prod.mpr ⟨h₁, h₂⟩
  obtain rfl := (hY γ hγ e c _ h₀ hr t ht).mp hYt
  have hsupp' (ξ) (hξ : ξ ∈ κ) (hξω : ξ ∉ ZFSet.omega) (hf : ξ ∈ ran f) (he : ξ ∈ ran e) :
      ξ ∈ γ := hsupp ξ hξ
    ((hO _ h₀' _ h₁' _ h₂' ξ hξ).mpr ⟨hξω, .inl ((hU f a h₀' ξ).mpr hf)⟩)
    ((hO _ h₀ _ h₁ _ h₂ ξ hξ).mpr ⟨hξω, .inl ((hU e c h₀ ξ).mpr he)⟩)
  obtain ⟨n, hn, hn'⟩ := hsys.meets_aux hκ hω hκo hgood γ hγ e c h₀ f a h₀' hsupp' true fun m ↦ by
    obtain ⟨k, hk, hmk, hkT, n, hn, hnC, hnL⟩ := hinf _ (zfNat_mem_omega m)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    rw [(hC _ h₀' _ h₁' _ h₂' n hn).1] at hnC
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨k, zfNat_subset_iff.mp hmk, (hT e c _ h₀ hr _ hk).mp hkT, n, (hV f a h₀' n).mp hnC,
      hnL⟩
  refine ⟨_, zfNat_mem_omega n, ?_, ?_⟩
  · rw [(hC _ h₀' _ h₁' _ h₂' _ (zfNat_mem_omega n)).1, hV f a h₀']
    exact hn
  · rw [(hC _ h₀ _ h₁ _ h₂ _ (zfNat_mem_omega n)).1, hV e c h₀]
    exact hn'

/-- Randomness above a point, for the complements which are read. -/
private theorem Sys.meets_compl (hsys : Sys M N κ x ν V U O C₀ C₁ C₂ Y L T)
    (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hκo : ZFSet.IsOrdinal κ) (hgood : Good M κ x) :
    ∀ γ ∈ κ, ∀ s ∈ S, ∀ h ∈ S, ∀ t ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y →
      (∀ ξ ∈ κ, ZFSet.pair h ξ ∈ O → ZFSet.pair s ξ ∈ O → ξ ∈ γ) →
      (∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ⊆ k ∧ ZFSet.pair s k ∈ T ∧
        ∃ n ∈ ZFSet.omega, ZFSet.pair h n ∈ C₀ ∧ ¬ ZFSet.pair t (ZFSet.pair k n) ∈ L) →
      ∃ n ∈ ZFSet.omega, ZFSet.pair h n ∈ C₀ ∧ ¬ ZFSet.pair s n ∈ C₀ := by
  obtain ⟨hs, hg, hνM, hν, hV, hU, hO, hC, hY, hL, hT⟩ := id hsys
  intro γ hγ s hsS h hhS t ht hYt hsupp hinf
  obtain ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl⟩ := mem_S.mp hsS
  obtain ⟨d₀', h₀', d₁', h₁', d₂', h₂', rfl⟩ := mem_S.mp hhS
  obtain ⟨e, c, rfl, -⟩ := (mem_D hκ).mp h₀
  obtain ⟨f, a, rfl, -⟩ := (mem_D hκ).mp h₀'
  have hr : ZFSet.pair d₁ d₂ ∈ DD := ZFSet.pair_mem_prod.mpr ⟨h₁, h₂⟩
  obtain rfl := (hY γ hγ e c _ h₀ hr t ht).mp hYt
  have hsupp' (ξ) (hξ : ξ ∈ κ) (hξω : ξ ∉ ZFSet.omega) (hf : ξ ∈ ran f) (he : ξ ∈ ran e) :
      ξ ∈ γ := hsupp ξ hξ
    ((hO _ h₀' _ h₁' _ h₂' ξ hξ).mpr ⟨hξω, .inl ((hU f a h₀' ξ).mpr hf)⟩)
    ((hO _ h₀ _ h₁ _ h₂ ξ hξ).mpr ⟨hξω, .inl ((hU e c h₀ ξ).mpr he)⟩)
  obtain ⟨n, hn, hn'⟩ := hsys.meets_aux hκ hω hκo hgood γ hγ e c h₀ f a h₀' hsupp' false fun m ↦ by
    obtain ⟨k, hk, hmk, hkT, n, hn, hnC, hnL⟩ := hinf _ (zfNat_mem_omega m)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    rw [(hC _ h₀' _ h₁' _ h₂' n hn).1] at hnC
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨k, zfNat_subset_iff.mp hmk, (hT e c _ h₀ hr _ hk).mp hkT, n, (hV f a h₀' n).mp hnC,
      hnL⟩
  refine ⟨_, zfNat_mem_omega n, ?_, ?_⟩
  · rw [(hC _ h₀' _ h₁' _ h₂' _ (zfNat_mem_omega n)).1, hV f a h₀']
    exact hn
  · rw [(hC _ h₀ _ h₁ _ h₂ _ (zfNat_mem_omega n)).1, hV e c h₀]
    exact hn'

end System

/-- **Random readings in a random extension.** Here `μ` is an infinite cardinal of `M` with
`μ ^ ω = μ`, and the elements of the ordinal `κ` have size at most `μ`. -/
theorem ae_randomReadingsAt (M : CTM.{u}) {κ μ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hω : ZFSet.omega ⊆ κ) (hκo : ZFSet.IsOrdinal κ) (hμ : μ ∈ M.carrier)
    (hμc : IsCardinalIn M.carrier μ) (hωμ : ZFSet.omega ⊆ μ)
    (hκμ : ∀ γ ∈ κ, HasInjectionIn M.carrier γ μ)
    (hP : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) μ)
    (hF : HasInjectionIn M.carrier (funsIn M.carrier ZFSet.omega μ) μ) :
    ∀ᵐ x ∂coinMeasure, ∃ hx : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x),
      RandomReadingsAt (M.extend _ hx).carrier μ κ := by
  filter_upwards [ae_good M κ] with x hgood
  refine ⟨hgood.generic κ hκ hω, ?_⟩
  obtain ⟨hMN, hg⟩ := model_mem hgood κ hκ hω
  obtain ⟨hS, hΘ, ν, V, -, U, -, O, hO, C₀, hC₀, C₁, hC₁, C₂, hC₂, Y, hY, L, hL, T, hT, h⟩ :=
    exists_sys hκ hMN hg
  refine ⟨_, hS, _, hΘ, O, hO, C₀, hC₀, C₁, hC₁, C₂, hC₂, Y, hY, L, hL, T, hT, h.exists_type hκ,
    h.type_unique hκ, h.small hκ hω hκo hμ hμc hωμ hκμ hP hF, ?_, h.countable_supp hκ,
    h.local_type hκ, h.infinite_trace hκ, h.proj_one, h.proj_two, h.inter hκ hω hgood,
    h.compl hκ hω hgood, h.exists_large hκ hω hκo hgood, h.meets hκ hω hκo hgood,
    h.meets_compl hκ hω hκo hgood⟩
  intro a ha b hb c hc
  have hR {a} (ha : a ∈ powersetIn (M.extend _ (hgood.generic κ hκ hω)).carrier ZFSet.omega) :=
    h.exists_pair hκ hgood κ hκ hω (fun _ h ↦ h) a
    ((mem_powersetIn omega_mem).mp ha).1
  obtain ⟨d₀, h₀, -, h₀'⟩ := hR ha
  obtain ⟨d₁, h₁, -, h₁'⟩ := hR hb
  obtain ⟨d₂, h₂, -, h₂'⟩ := hR hc
  refine ⟨_, mem_S.mpr ⟨d₀, h₀, d₁, h₁, d₂, h₂, rfl⟩, fun n hn ↦ ?_⟩
  obtain ⟨k, k', k''⟩ := h.col d₀ h₀ d₁ h₁ d₂ h₂ n hn
  exact ⟨k.trans (h₀' n hn), k'.trans (h₁' n hn), k''.trans (h₂' n hn)⟩

end TopologyByExample.Forcing.RandomColumns
