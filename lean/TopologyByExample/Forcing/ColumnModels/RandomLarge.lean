/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.RandomDensity
public import TopologyByExample.Forcing.ColumnModels.RandomReadings
public import TopologyByExample.Forcing.ColumnModels.RandomValues
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.Universe.Partition
import all TopologyByExample.Forcing.ColumnModels.RandomValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Large sets of random reals

Let `c` be a level code and let `y` be the values of the coin tosses `x` along an injection `e`. The
part `p` of `e` with values in a set `W` fixes some of the bits of `y`. For a natural number `m`,
fix also the first `m` bits. The set `Large x p c y m` consists of the numbers `n` which belong to
the set coded by `c` for at least half of the values of the remaining bits. It belongs to each model
which contains `p`, `c` and the values of `x` on `W`. By Lévy's density theorem, if a set of
naturals which is determined by coordinates outside the free part of `e` meets `Large x p c y m` for
infinitely many `m`, then it meets the set coded by `c` at `y`, for almost every `x`. The same
holds for the complements.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomColumns

open TransitiveModel MeasureTheory

/-- The bits of `w`, overwritten by those of `x` along the partial function `p` and by the first `m`
bits of `y`. -/
noncomputable def over (x : ZFSet.{u} → Bool) (p : ZFSet.{u}) (y : ℕ → Bool) (m : ℕ)
    (w : ℕ → Bool) (i : ℕ) : Bool :=
  open Classical in
  if ∃ ξ, ZFSet.pair (zfNat i) ξ ∈ p then x (apply p (zfNat i)) else if i < m then y i else w i

/-- An infinite sequence which extends a finite one. -/
def extend {l : ℕ} (w : Fin l → Bool) (i : ℕ) : Bool := if h : i < l then w ⟨i, h⟩ else false

/-- The numbers which belong to the set coded by `c` for at least half of the values of the bits
which are not fixed by `p` and `m`. -/
noncomputable def Large (x : ZFSet.{u} → Bool) (p c : ZFSet.{u}) (y : ℕ → Bool) (m : ℕ) : Set ℕ :=
  open Classical in {n | ∃ l, 2 ^ l ≤ 2 * (Finset.univ.filter fun w : Fin l → Bool ↦
    ZFSet.pair (zfNat n) (word (over x p y m (extend w)) l) ∈ c).card}

private theorem word_extend {l : ℕ} (w : Fin l → Bool) :
    word.{u} (extend w) l = rndOfFinBool w := by
  rw [word]
  congr 1
  funext i
  simp [extend]

section Internal

/-- After overwriting, the string `u` gives a string which `c` accepts at `n`. -/
def Accepts (K : Set ZFSet.{u}) (g p c v n u : ZFSet.{u}) : Prop :=
  ∃ t ∈ rndBinSeqs.{u}, dom t = dom u ∧ ZFSet.pair n t ∈ c ∧
    ∀ i ∈ dom u, ∀ b ∈ zfNat.{u} 2, ZFSet.pair i b ∈ t ↔
      (∃ ξ ∈ K, ZFSet.pair i ξ ∈ p ∧ ZFSet.pair ξ b ∈ g) ∨
      (¬ ∃ ξ ∈ K, ZFSet.pair i ξ ∈ p) ∧ (i ∈ dom v ∧ ZFSet.pair i b ∈ v ∨
        i ∉ dom v ∧ ZFSet.pair i b ∈ u)

/-- The internal form of `Large`, where `t` is the pair of `p` and `c`. -/
def Half (K : Set ZFSet.{u}) (g t v n : ZFSet.{u}) : Prop :=
  ∃ p ∈ K, ∃ c ∈ K, t = ZFSet.pair p c ∧ ∃ l ∈ ZFSet.omega.{u}, ∃ X ∈ K, ∃ Y ∈ K,
    (∀ u ∈ X, u ∈ rndBinSeqs.{u} ∧ dom u = l) ∧ (∀ u ∈ rndBinSeqs.{u}, dom u = l → u ∈ X) ∧
    (∀ z ∈ Y, ∃ i ∈ zfNat.{u} 2, ∃ u ∈ rndBinSeqs.{u}, z = ZFSet.pair i u ∧ dom u = l ∧
      Accepts K g p c v n u) ∧
    (∀ i ∈ zfNat.{u} 2, ∀ u ∈ rndBinSeqs.{u}, dom u = l → Accepts K g p c v n u →
      ZFSet.pair i u ∈ Y) ∧
    ∃ f ∈ K, ZFSet.IsFunc X Y f ∧ ∀ a ∈ X, ∀ b ∈ X, ∀ z ∈ Y, ZFSet.pair a z ∈ f →
      ZFSet.pair b z ∈ f → a = b

variable {K : Set ZFSet.{u}} [TransitiveModel K]

theorem definable3_half {g : ZFSet.{u}} (hg : g ∈ K) : Definable3 K (Half K g) := by
  have hB : rndBinSeqs.{u} ∈ K := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ K := zfNat_two_mem
  unfold Half Accepts
  zfdef

variable {x : ZFSet.{u} → Bool} {W p c : ZFSet.{u}}

theorem accepts_iff (hpK : p ∈ K) (hp : IsFunction p)
    (hW : ∀ i ξ, ZFSet.pair i ξ ∈ p → ξ ∈ W) {y w : ℕ → Bool} {m l n : ℕ} :
    Accepts K (graph x W) p c (word y m) (zfNat n) (word w l) ↔
      ZFSet.pair (zfNat n) (word (over x p y m w) l) ∈ c := by
  have hK {i ξ : ZFSet.{u}} (h : ZFSet.pair i ξ ∈ p) : ξ ∈ K :=
    trans (ran_mem hpK) (mem_ran.mpr ⟨_, h⟩)
  have hap {i ξ : ZFSet.{u}} (h : ZFSet.pair i ξ ∈ p) : apply p i = ξ :=
    apply_eq_of_mem hp h
  have hkey (i : ℕ) (hi : i < l) (b : ZFSet.{u}) (hb : b ∈ zfNat.{u} 2) :
      ((∃ ξ ∈ K, ZFSet.pair (zfNat i) ξ ∈ p ∧ ZFSet.pair ξ b ∈ graph x W) ∨
      (¬ ∃ ξ ∈ K, ZFSet.pair (zfNat i) ξ ∈ p) ∧
        (zfNat i ∈ dom (word y m) ∧ ZFSet.pair (zfNat i) b ∈ word y m ∨
          zfNat i ∉ dom (word y m) ∧ ZFSet.pair (zfNat i) b ∈ word w l)) ↔
      b = bit (over x p y m w i) := by
    have hw (z : ℕ → Bool) (k : ℕ) (hk : i < k) :
        ZFSet.pair (zfNat i) b ∈ word z k ↔ b = bit (z i) := by
      rw [pair_mem_word]
      exact ⟨fun ⟨j, _, he, h⟩ ↦ zfNat_injective he ▸ h, fun h ↦ ⟨i, hk, rfl, h⟩⟩
    by_cases h : ∃ ξ, ZFSet.pair (zfNat i) ξ ∈ p
    · obtain ⟨ξ, hξ⟩ := h
      rw [over, ite_eq_left ⟨ξ, hξ⟩, hap hξ]
      constructor
      · rintro (⟨ξ', -, h, h'⟩ | ⟨h, -⟩)
        · obtain rfl := hp.2 _ _ _ h hξ
          exact (pair_mem_graph.mp h').2
        · exact (h ⟨ξ, hK hξ, hξ⟩).elim
      · exact fun h ↦ .inl ⟨ξ, hK hξ, hξ, pair_mem_graph.mpr ⟨hW _ _ hξ, h⟩⟩
    · rw [over, ite_eq_right h, dom_word, zfNat_mem_iff]
      have h1 : ¬ ∃ ξ ∈ K, ZFSet.pair (zfNat i) ξ ∈ p := fun ⟨ξ, _, h'⟩ ↦ h ⟨ξ, h'⟩
      have h2 : ¬ ∃ ξ ∈ K, ZFSet.pair (zfNat i) ξ ∈ p ∧ ZFSet.pair ξ b ∈ graph x W :=
        fun ⟨ξ, _, h', _⟩ ↦ h ⟨ξ, h'⟩
      by_cases him : i < m
      · simp [h1, h2, him, hw y m him]
      · simp [h1, h2, him, hw w l hi]
  constructor
  · rintro ⟨t, ht, hd, htc, h⟩
    obtain ⟨z, k, rfl⟩ := exists_word ht
    rw [dom_word, dom_word] at hd
    obtain rfl := zfNat_injective hd
    suffices he : word.{u} z k = word (over x p y m w) k from he ▸ htc
    refine word_eq_iff.mpr fun i hi ↦ ?_
    have := (h (zfNat i) (by rw [dom_word]; exact zfNat_mem_iff.mpr hi) _ (bit_mem (z i))).mp
      (pair_mem_word.mpr ⟨i, hi, rfl, rfl⟩)
    exact bit_injective ((hkey i hi _ (bit_mem _)).mp this)
  · refine fun h ↦ ⟨_, word_mem _ _, by rw [dom_word, dom_word], h, fun i hi b hb ↦ ?_⟩
    rw [dom_word] at hi
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega l) hi)
    have hi := zfNat_mem_iff.mp hi
    rw [hkey i hi b hb, pair_mem_word]
    exact ⟨fun ⟨j, _, he, h⟩ ↦ zfNat_injective he ▸ h, fun h ↦ ⟨i, hi, rfl, h⟩⟩

/-- The set `Large` can be computed in each model which contains its data. -/
theorem half_iff (hpK : p ∈ K) (hcK : c ∈ K) (hg : graph x W ∈ K)
    (hp : IsFunction p)
    (hW : ∀ i ξ, ZFSet.pair i ξ ∈ p → ξ ∈ W) {y : ℕ → Bool} {m n : ℕ} :
    Half K (graph x W) (ZFSet.pair p c) (word y m) (zfNat n) ↔ n ∈ Large x p c y m := by
  classical
  have hB : rndBinSeqs.{u} ∈ K := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ K := zfNat_two_mem
  have hv : word.{u} y m ∈ K := trans hB (word_mem y m)
  have hn : zfNat.{u} n ∈ K := trans omega_mem (zfNat_mem_omega n)
  let A := ZFSet.sep (Accepts K (graph x W) p c (word y m) (zfNat n)) rndBinSeqs.{u}
  have hA : A ∈ K := sep_mem_of_definable (by unfold Accepts; zfdef) hB
  have hcard (l : ℕ) : (Finset.univ.filter fun w : Fin l → Bool ↦
      ZFSet.pair (zfNat n) (word (over x p y m (extend w)) l) ∈ c) = rndLevelSet A l := by
    ext w
    rw [mem_rndLevelSet, Finset.mem_filter, and_iff_right (Finset.mem_univ _), ZFSet.mem_sep,
      ← word_extend, and_iff_right (word_mem _ _), accepts_iff hpK hp hW]
  have hL (l : ℕ) := rnd_level_inj_iff (M := K) hA 1 l
  have hl (l : ℕ) {u : ZFSet.{u}} : u ∈ rndLevel (zfNat l) ↔ u ∈ rndBinSeqs ∧ dom u = zfNat l :=
    ZFSet.mem_sep
  have hAl {i u : ZFSet.{u}} {l : ℕ} : ZFSet.pair i u ∈ ZFSet.prod (zfNat 2)
      (A ∩ rndLevel (zfNat l)) ↔ i ∈ zfNat 2 ∧ (u ∈ rndBinSeqs ∧ Accepts K (graph x W) p c
        (word y m) (zfNat n) u) ∧ dom u = zfNat l := by
    rw [ZFSet.pair_mem_prod, ZFSet.mem_inter, ZFSet.mem_sep, hl]
    tauto
  have hiff : n ∈ Large x p c y m ↔ ∃ l : ℕ, HasInjectionIn K (rndLevel (zfNat l))
      (ZFSet.prod (zfNat 2) (A ∩ rndLevel (zfNat l))) := by
    refine exists_congr fun l ↦ ?_
    rw [hL l, ← hcard l]
  rw [hiff]
  constructor
  · rintro ⟨p', -, c', -, he, l, hlω, X, -, Y, -, hX, hX', hY, hY', f, hf, hff, hfi⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hlω
    obtain rfl : X = rndLevel (zfNat l) := ZFSet.ext fun u ↦
      ⟨fun h ↦ (hl l).mpr (hX u h), fun h ↦ hX' u ((hl l).mp h).1 ((hl l).mp h).2⟩
    obtain rfl : Y = ZFSet.prod (zfNat 2) (A ∩ rndLevel (zfNat l)) := ZFSet.ext fun z ↦ by
      constructor
      · intro h
        obtain ⟨i, hi, u, hu, rfl, hd, ha⟩ := hY z h
        exact hAl.mpr ⟨hi, ⟨hu, ha⟩, hd⟩
      · intro h
        obtain ⟨i, hi, u, hu, rfl⟩ := ZFSet.mem_prod.mp h
        obtain ⟨-, ⟨hu, ha⟩, hd⟩ := hAl.mp h
        exact hY' i hi u hu hd ha
    exact ⟨l, f, hf, hff, hfi⟩
  · rintro ⟨l, f, hf, hff, hfi⟩
    have hlK : rndLevel.{u} (zfNat l) ∈ K := rndLevel_mem (zfNat_mem_omega l)
    refine ⟨p, hpK, c, hcK, rfl, zfNat l, zfNat_mem_omega l, _, hlK, _,
      prod_mem h2 (inter_mem hA hlK), fun u hu ↦ (hl l).mp hu, fun u hu hd ↦ (hl l).mpr ⟨hu, hd⟩,
      fun z hz ↦ ?_, fun i hi u hu hd ha ↦ hAl.mpr ⟨hi, ⟨hu, ha⟩, hd⟩, f, hf, hff, hfi⟩
    obtain ⟨i, hi, u, -, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨-, ⟨hu, ha⟩, hd⟩ := hAl.mp hz
    exact ⟨i, hi, u, hu, rfl, hd, ha⟩

end Internal

section Density

variable {κ e c : ZFSet.{u}}

/-- The part of `e` with values in `W`. -/
noncomputable def low (e W : ZFSet.{u}) : ZFSet.{u} := e ∩ ZFSet.prod ZFSet.omega W

theorem pair_mem_low {e W i ξ : ZFSet.{u}} (he : IsInjection ZFSet.omega κ e) :
    ZFSet.pair i ξ ∈ low e W ↔ ZFSet.pair i ξ ∈ e ∧ ξ ∈ W := by
  rw [low, ZFSet.mem_inter, ZFSet.pair_mem_prod]
  exact ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, (ZFSet.pair_mem_prod.mp (he.1.1 h.1)).1, h.2⟩⟩

theorem isFunction_low {e W : ZFSet.{u}} (he : IsInjection ZFSet.omega κ e) :
    IsFunction (low e W) :=
  have h := isFunction_of_isFunc he.1
  ⟨fun p hp ↦ h.1 p (ZFSet.mem_inter.mp hp).1, fun a b b' hb hb' ↦
    h.2 a b b' (ZFSet.mem_inter.mp hb).1 (ZFSet.mem_inter.mp hb').1⟩

theorem mem_value_iff (hc : IsLevelCode c) (n : ℕ) : ∃ d,
    (∀ y : ℕ → Bool, n ∈ value c y ↔ ZFSet.pair (zfNat n) (word y d) ∈ c) ∧
      ∀ (y : ℕ → Bool) (l), ZFSet.pair (zfNat n) (word y l) ∈ c → l = d := by
  obtain ⟨d, hd, h⟩ := hc.2 _ (zfNat_mem_omega n)
  obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
  have h' (y : ℕ → Bool) (l) (hl : ZFSet.pair (zfNat n) (word y l) ∈ c) : l = d :=
    zfNat_injective (dom_word y l ▸ h _ (word_mem _ _) hl)
  exact ⟨d, fun y ↦ ⟨fun ⟨l, hl⟩ ↦ h' y l hl ▸ hl, fun hl ↦ ⟨d, hl⟩⟩, h'⟩

private theorem place_injective' (he : IsInjection ZFSet.omega κ e) :
    Function.Injective fun i ↦ apply e (zfNat.{u} i) := place_injective he

private theorem measurableSet_code (e c : ZFSet.{u}) (n d : ℕ) :
    MeasurableSet {x | ZFSet.pair (zfNat n) (word (along x e) d) ∈ c} := by
  classical
  let S : Finset (Fin d → Bool) := Finset.univ.filter fun w ↦
    ZFSet.pair (zfNat n) (rndOfFinBool w) ∈ c
  have : {x | ZFSet.pair (zfNat n) (word (along x e) d) ∈ c} =
      (fun (x : ZFSet.{u} → Bool) (i : Fin d) ↦ x (apply e (zfNat i))) ⁻¹' S := by
    ext x
    simp [S, word, along]
  rw [this]
  exact measurable_word _ S.measurableSet

theorem measurableSet_value (hc : IsLevelCode c) (n : ℕ) :
    MeasurableSet {x | n ∈ value c (along x e)} := by
  obtain ⟨d, hd, -⟩ := mem_value_iff hc n
  simp only [hd]
  exact measurableSet_code e c n d

/-- The coordinates which are fixed by `W` and `m`. -/
private def fixed (e W : ZFSet.{u}) (m : ℕ) : Set ZFSet.{u} :=
  {z | ∀ i, m ≤ i → apply e (zfNat i) ∉ W → z ≠ apply e (zfNat i)}

private theorem mem_fixed_iff (he : IsInjection ZFSet.omega κ e) {W : ZFSet.{u}} {m i : ℕ} :
    apply e (zfNat i) ∈ fixed e W m ↔ apply e (zfNat i) ∈ W ∨ i < m := by
  constructor
  · intro h
    by_contra hn
    push Not at hn
    exact h i hn.2 hn.1 rfl
  · rintro (h | h) j hj hjW hij
    · exact hjW (hij ▸ h)
    · exact absurd (place_injective' he hij) (by omega)

private theorem along_merge (he : IsInjection ZFSet.omega κ e) {W : ZFSet.{u}} {m : ℕ}
    (x z : ZFSet.{u} → Bool) : along (RandomDensity.merge (fixed e W m) x z) e =
      over x (low e W) (along x e) m (along z e) := by
  funext i
  have hi := pair_along he i
  rw [along, over]
  by_cases h : apply e (zfNat i) ∈ W
  · have hl := (pair_mem_low (W := W) he).mpr ⟨hi, h⟩
    have ha : apply (low e W) (zfNat i) = apply e (zfNat i) :=
      apply_eq_of_mem (isFunction_low he) hl
    rw [RandomDensity.merge_of_mem ((mem_fixed_iff he).mpr (.inl h)), ite_eq_left ⟨_, hl⟩, ha]
  · rw [ite_eq_right]
    · by_cases him : i < m
      · rw [RandomDensity.merge_of_mem ((mem_fixed_iff he).mpr (.inr him)), ite_eq_left him, along]
      · rw [RandomDensity.merge_of_notMem fun h' ↦ ((mem_fixed_iff he).mp h').elim h him,
          ite_eq_right him, along]
    · rintro ⟨ξ, hξ⟩
      obtain ⟨hξe, hξW⟩ := (pair_mem_low he).mp hξ
      exact h (apply_eq_of_mem (isFunction_of_isFunc he.1) hξe ▸ hξW)

/-- Membership in `Large` in terms of the measure. -/
private theorem mem_large_iff (he : IsInjection ZFSet.omega κ e) (hc : IsLevelCode c)
    (W : ZFSet.{u}) (m n : ℕ) (x : ZFSet.{u} → Bool) :
    n ∈ Large x (low e W) c (along x e) m ↔ 1 / 2 ≤ coinMeasure.real
      {z | n ∈ value c (along (RandomDensity.merge (fixed e W m) x z) e)} := by
  classical
  obtain ⟨d, hd, hd'⟩ := mem_value_iff hc n
  let S (l : ℕ) : Finset (Fin l → Bool) := Finset.univ.filter fun w ↦
    ZFSet.pair (zfNat n) (word (over x (low e W) (along x e) m (extend w)) l) ∈ c
  have hS : {z | n ∈ value c (along (RandomDensity.merge (fixed e W m) x z) e)} =
      {z | (fun i : Fin d ↦ z (apply e (zfNat i))) ∈ S d} := by
    ext z
    change n ∈ value c _ ↔ _ ∈ S d
    rw [hd, along_merge he, Finset.mem_filter, and_iff_right (Finset.mem_univ _)]
    refine iff_of_eq (congrArg (ZFSet.pair (zfNat n) · ∈ c) (word_eq_iff.mpr fun i hi ↦ ?_))
    simp only [over, extend, hi, dite_eq_left, along]
  rw [hS, coinMeasure_level (a := fun i : Fin d ↦ apply e (zfNat i))
    (fun i j h ↦ Fin.ext (place_injective' he h))]
  have hpos : (0 : ℝ) < 2 ^ d := by positivity
  rw [div_le_div_iff₀ two_pos hpos, one_mul]
  constructor
  · rintro ⟨l, hl⟩
    have hne : (S l).Nonempty := by
      by_contra hE
      rw [Finset.not_nonempty_iff_eq_empty] at hE
      have hl : 2 ^ l ≤ 2 * (S l).card := hl
      rw [hE, Finset.card_empty] at hl
      exact absurd hl (by simp)
    obtain ⟨w, hw⟩ := hne
    obtain rfl := hd' _ _ (Finset.mem_filter.mp hw).2
    have hl : 2 ^ l ≤ 2 * (S l).card := hl
    rw [mul_comm]
    exact_mod_cast hl
  · intro h
    refine ⟨d, ?_⟩
    change 2 ^ d ≤ 2 * (S d).card
    rw [mul_comm]
    exact_mod_cast h

/-- **Random reals above a set.** The set `value a (along x f)` depends only on coordinates which
`W` contains or which do not occur in `e`. If it meets `Large` or its complement for infinitely many
initial segments, then it meets the set coded by `c` or its complement. -/
theorem ae_meets {f a W : ZFSet.{u}} (he : IsInjection ZFSet.omega κ e) (hc : IsLevelCode c)
    (ha : IsLevelCode a)
    (hd : ∀ i j, apply f (zfNat i) = apply e (zfNat j) → apply e (zfNat j) ∈ W) (ε : Bool) :
    ∀ᵐ x ∂coinMeasure, {m | ∃ n ∈ value a (along x f),
      n ∈ signed ε (Large x (low e W) c (along x e) m)}.Infinite →
        ∃ n ∈ value a (along x f), n ∈ signed ε (value c (along x e)) := by
  have hQ (n : ℕ) : MeasurableSet {x | n ∈ signed ε (value c (along x e))} := by
    cases ε
    · exact (measurableSet_value hc n).compl
    · exact measurableSet_value hc n
  have h := RandomDensity.ae_exists_mem (ν := fun _ : ZFSet.{u} ↦ fairCoin) (G := fixed e W)
    (fun m k hmk z hz i hi ↦ hz i (hmk.trans hi)) (fun z ↦ ?_)
    (H := fun x ↦ value a (along x f)) (measurableSet_value ha) (fun x y hxy ↦ ?_) hQ
  · filter_upwards [h] with x hx hinf
    refine hx (hinf.mono ?_)
    rintro m ⟨n, hn, hnL⟩
    refine ⟨n, hn, ?_⟩
    cases ε
    · have hnL : ¬ n ∈ Large x (low e W) c (along x e) m := hnL
      rw [mem_large_iff he hc, not_le] at hnL
      have hm : MeasurableSet
          {z | n ∈ value c (along (RandomDensity.merge (fixed e W m) x z) e)} :=
        measurableSet_preimage ((RandomDensity.measurable_merge _).comp measurable_prodMk_left)
          (measurableSet_value hc n)
      have := measureReal_compl (μ := coinMeasure) hm
      rw [probReal_univ] at this
      change 1 / 2 ≤ coinMeasure.real
        {z | n ∈ value c (along (RandomDensity.merge (fixed e W m) x z) e)}ᶜ
      linarith
    · exact (mem_large_iff he hc W m n x).mp hnL
  · by_cases h : ∃ i, z = apply e (zfNat i)
    · obtain ⟨i, rfl⟩ := h
      exact ⟨i + 1, (mem_fixed_iff he).mpr (.inr i.lt_succ_self)⟩
    · exact ⟨0, fun i _ _ hi ↦ h ⟨i, hi⟩⟩
  · have : along x f = along y f := funext fun i ↦ hxy _ fun j _ hj hij ↦ hj (hd i j hij)
    change value a (along x f) = value a (along y f)
    rw [this]

end Density

end TopologyByExample.Forcing.RandomColumns
