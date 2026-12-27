/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.System
import Mathlib.Data.Set.Finite.List
import Mathlib.Tactic.NormNum
import TopologyByExample.Forcing.StringMeasure.Guesses
import TopologyByExample.Forcing.TestSystems.Tables
import TopologyByExample.Forcing.Internal.Naturals
import TopologyByExample.Forcing.Arithmetic.Choice
import TopologyByExample.Forcing.Arithmetic.Submodel

/-!
# Good submodels in terms of their sets of natural numbers

A countable elementary submodel `N` is good for the system of tests given by a point `y` and a set
`S` of strings if and only if the following holds. The point `y` passes every set of strings of
finite weight which is arithmetical in sets of natural numbers in `N`, and each sequence of small
relations in the ground model which is arithmetical in this sense is caught by `S` infinitely often.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {θ N d g t : ZFSet.{u}}
  {y : ℕ → Bool} {S : Set Str}

/-! ### Sequences -/

private theorem mem_graph {p b : ZFSet.{u}} : (∃ v ∈ g, ∃ c ∈ v, ∃ p' ∈ c, v = ZFSet.pair p' b ∧
    p' = p) ↔ ZFSet.pair p b ∈ g := by
  constructor
  · rintro ⟨_, hv, c, -, _, -, rfl, rfl⟩
    exact hv
  · exact fun h ↦ ⟨_, h, {p}, by simp [ZFSet.pair], p, by simp, rfl, rfl⟩

/-- **Double sequences in the submodel are arithmetical.** -/
theorem exists_ar_double (hm : ArithModel W θ N) (hg : g ∈ N) (hD : (tests V y S d).Double g) :
    ∃ a : ℕ → ℕ → ℕ, (∀ i m : ℕ, apply g (ZFSet.pair (zfNat i) (zfNat m)) = zfNat (a i m) ∧
      (∃ l : List Str, encode l = a i m) ∧ weight (listSet (a i m)) ≤ 2⁻¹ ^ m) ∧
        Ar (reals N) fun p : (ℕ × ℕ) × ℕ ↦ a p.1.1 p.1.2 = p.2 := by
  obtain ⟨a, ha, har⟩ := exists_double_values hm hg hD.func
  exact ⟨a, fun i m ↦ ⟨(ha i m).1, mem_testsW.mp ((ha i m).1 ▸ hD.small i m)⟩, har⟩

/-- **Arithmetical double sequences belong to the submodel.** -/
theorem exists_double_mem (hm : ArithModel W θ N) {A : ZFSet.{u}} (hA : A ∈ N)
    (hAω : A ⊆ ZFSet.omega) {a : ℕ → ℕ → ℕ}
    (ha : Ar (reals N) fun p : (ℕ × ℕ) × ℕ ↦ a p.1.1 p.1.2 = p.2) (haA : ∀ i m, zfNat (a i m) ∈ A) :
    ∃ g ∈ N, ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) A g ∧
      ∀ i m : ℕ, apply g (ZFSet.pair (zfNat i) (zfNat m)) = zfNat (a i m) := by
  have hω := hm.omega
  have hne := hm.nonempty
  have hC := hm.arithClosed
  have h0 := hm.nat 0
  obtain ⟨R, hR, hRa⟩ := exists_bdef hm (ha.comp hC
    (f := fun p : ℕ × ℕ × ℕ × ℕ × ℕ ↦ ((p.1, p.2.1), p.2.2.1)) (by arith hC))
  let F (z : ZFSet.{u}) : Prop := ∃ c ∈ z, ∃ p ∈ c, ∃ v ∈ c, z = ZFSet.pair p v ∧
    ∃ i ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, p = ZFSet.pair i m ∧ R i m v v v
  have hF (i m b : ℕ) : F (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) (zfNat b)) ↔ a i m = b := by
    constructor
    · rintro ⟨_, -, _, -, _, -, h1, i', hi, m', hm', h2, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact (hRa i m b b b).mp h
    · exact fun h ↦ ⟨{ZFSet.pair (zfNat i) (zfNat m), zfNat b}, by simp [ZFSet.pair], _,
        ZFSet.mem_pair.mpr (.inl rfl), _, ZFSet.mem_pair.mpr (.inr rfl), rfl, _,
        zfNat_mem_omega i, _, zfNat_mem_omega m, rfl, (hRa i m b b b).mpr h⟩
  have hFN : ZFSet.sep F (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) A) ∈ N := by
    refine sep_mem_model hm.model (prod_in hm.model (prod_in hm.model hω hω) hA) ?_
    have e1 : BDef N fun ρ ↦ R (ρ 1) (ρ 0) (ρ 2) (ρ 2) (ρ 2) :=
      bdef_reindex hR fun | 0 => 1 | 1 => 0 | _ => 2
    unfold F
    bdef hne [e1]
  have hf : ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) A
      (ZFSet.sep F (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) A)) := by
    refine ⟨ZFSet.sep_subset, fun p hp ↦ ?_⟩
    obtain ⟨i, hi, m, hm', rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
    refine ⟨zfNat (a i m), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, haA i m⟩,
      (hF i m _).mpr rfl⟩, fun v hv ↦ ?_⟩
    obtain ⟨hv, h⟩ := ZFSet.mem_sep.mp hv
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp (hAω (ZFSet.pair_mem_prod.mp hv).2)
    rw [(hF i m v).mp h]
  exact ⟨_, hFN, hf, fun i m ↦ apply_eq_of_mem (isFunction_of_isFunc hf) (ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩,
      haA i m⟩, (hF i m _).mpr rfl⟩)⟩

/-- **Single sequences in the submodel are arithmetical.** -/
theorem exists_ar_single (hm : ArithModel W θ N) (ht : t ∈ N) (hS : (tests V y S d).Single t) :
    ∃ τ : ℕ → Set ℕ, (∀ n : ℕ, apply t (zfNat n) = natSet (τ n) ∧ τ n ∈ reals V ∧
      ∀ c, weight (valueAt (τ n) c) ≤ 2⁻¹ ^ n) ∧ Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ τ p.1 := by
  have hval (n : ℕ) : ∃ T : Set ℕ, apply t (zfNat n) = natSet T ∧ T ∈ reals V ∧
      ∀ c, weight (valueAt T c) ≤ 2⁻¹ ^ n := by
    have ha := apply_mem_codomain hS.func (zfNat_mem_omega n)
    obtain ⟨T, hT⟩ := exists_natSet ((mem_powersetIn omega_mem).mp ha).2
    have := hS.small n
    rw [← hT] at this
    exact ⟨T, hT.symm, mem_testsU.mp this⟩
  choose τ hτ using hval
  refine ⟨τ, hτ, ?_⟩
  have htn := isFunction_of_isFunc hS.func
  have htm (n b : ℕ) : (∃ v ∈ t, ∃ c ∈ v, ∃ w ∈ c, v = ZFSet.pair (zfNat n) w ∧
      zfNat b ∈ w) ↔ b ∈ τ n := by
    have hp := pair_apply_mem htn (a := zfNat n) (by
      rw [dom_eq_of_isFunc hS.func]
      exact zfNat_mem_omega n)
    rw [(hτ n).1] at hp
    constructor
    · rintro ⟨v, hv, c, -, w, -, rfl, hb⟩
      exact zfNat_mem_natSet.mp (htn.2 _ _ _ hp hv ▸ hb)
    · exact fun h ↦ ⟨_, hp, {zfNat n, natSet (τ n)}, by simp [ZFSet.pair], _, by simp, rfl,
        zfNat_mem_natSet.mpr h⟩
  have hne := hm.nonempty
  have hA := hm.arithClosed
  have h1 := ar_of_bdef hm (R := fun n b _ _ _ ↦ ∃ v ∈ t, ∃ c ∈ v, ∃ w ∈ c, v = ZFSet.pair n w ∧
    b ∈ w) (by bdef hne)
  simp only [htm] at h1
  exact h1.comp hA (f := fun p : ℕ × ℕ ↦ (p.1, p.2, 0, 0, 0)) (by arith hA)

/-- **Arithmetical sequences of sets belong to the submodel.** -/
theorem exists_single_mem (hm : ArithModel W θ N) {B : ZFSet.{u}} (hB : B ∈ N)
    (hBω : ∀ b ∈ B, b ⊆ ZFSet.omega) {τ : ℕ → Set ℕ} (hτ : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ τ p.1)
    (hτB : ∀ n, natSet (τ n) ∈ B) :
    ∃ t ∈ N, ZFSet.IsFunc ZFSet.omega B t ∧ ∀ n : ℕ, apply t (zfNat n) = natSet (τ n) := by
  have hω := hm.omega
  have hne := hm.nonempty
  have hC := hm.arithClosed
  obtain ⟨R, hR, hRa⟩ := exists_bdef hm (hτ.comp hC
    (f := fun p : ℕ × ℕ × ℕ × ℕ × ℕ ↦ (p.1, p.2.1)) (by arith hC))
  let F (z : ZFSet.{u}) : Prop := ∃ c ∈ z, ∃ n ∈ c, ∃ w ∈ c, z = ZFSet.pair n w ∧
    ∀ v ∈ ZFSet.omega.{u}, (v ∈ w → R n v v v v) ∧ (R n v v v v → v ∈ w)
  have hF (n : ℕ) (X : Set ℕ) : F (ZFSet.pair (zfNat n) (natSet X)) ↔ X = τ n := by
    have key : (∀ v ∈ ZFSet.omega.{u}, (v ∈ natSet X → R (zfNat n) v v v v) ∧
        (R (zfNat n) v v v v → v ∈ natSet X)) ↔ X = τ n := by
      constructor
      · intro h
        ext v
        have := h _ (zfNat_mem_omega v)
        rwa [← iff_def, zfNat_mem_natSet, hRa] at this
      · rintro rfl v hv
        obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
        rw [← iff_def, zfNat_mem_natSet, hRa]
    rw [← key]
    constructor
    · rintro ⟨_, -, _, -, _, -, h1, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact h
    · exact fun h ↦ ⟨{zfNat n, natSet X}, by simp [ZFSet.pair], _,
        ZFSet.mem_pair.mpr (.inl rfl), _, ZFSet.mem_pair.mpr (.inr rfl), rfl, h⟩
  have hFN : ZFSet.sep F (ZFSet.prod ZFSet.omega B) ∈ N := by
    refine sep_mem_model hm.model (prod_in hm.model hω hB) ?_
    have e1 : BDef N fun ρ ↦ R (ρ 2) (ρ 0) (ρ 0) (ρ 0) (ρ 0) :=
      bdef_reindex hR fun | 0 => 2 | _ => 0
    unfold F
    bdef hne [e1]
  have hf : ZFSet.IsFunc ZFSet.omega B (ZFSet.sep F (ZFSet.prod ZFSet.omega B)) := by
    refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨natSet (τ n), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hτB n⟩,
      (hF n _).mpr rfl⟩, fun v hv ↦ ?_⟩
    obtain ⟨hv, h⟩ := ZFSet.mem_sep.mp hv
    obtain ⟨X, rfl⟩ := exists_natSet (hBω v (ZFSet.pair_mem_prod.mp hv).2)
    rw [(hF n X).mp h]
  exact ⟨_, hFN, hf, fun n ↦ apply_eq_of_mem (isFunction_of_isFunc hf) (ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hτB n⟩, (hF n _).mpr rfl⟩)⟩

/-! ### Good submodels -/

/-- A set of finite weight is the union of a finite set and of finite sets of small weight. -/
theorem exists_pieces {𝒲 : Set (Set ℕ)} (h𝒲 : ArithClosed 𝒲) {T : Set Str}
    (hT : Ar 𝒲 fun s ↦ s ∈ T) (hw : weight T ≠ ∞) : ∃ a : ℕ → ℕ,
      (Ar 𝒲 fun p : ℕ × ℕ ↦ a p.1 = p.2) ∧ (∀ m, ∃ l : List Str, encode l = a m) ∧
        (∀ m, weight (listSet (a m)) ≤ 2⁻¹ ^ m) ∧ ∀ x : ℕ → Bool,
          (∃ k : ℕ, ∀ m ≥ k, ¬ ∃ s ∈ listSet (a m), s = seg x s.length) → Passes x T := by
  let R (j : ℕ) (b b' : ℕ × ℕ × List Str) : Prop := b'.1 = b.2.1 ∧ b'.1 < b'.2.1 ∧
    Le (tail T b'.2.1) (j + 2) ∧
      ∀ s : Str, s ∈ b'.2.2 ↔ s ∈ T ∧ b'.1 ≤ s.length ∧ s.length < b'.2.1
  have hex (a : ℕ) (j : ℕ) : ∃ (b : ℕ) (L : List Str), a < b ∧ Le (tail T b) j ∧
      ∀ s : Str, s ∈ L ↔ s ∈ T ∧ a ≤ s.length ∧ s.length < b := by
    classical
    obtain ⟨N, hN⟩ := exists_tail_le hw j
    refine ⟨N + a + 1, ((List.finite_length_lt Bool (N + a + 1)).toFinset.toList.filter
      fun s ↦ s ∈ T ∧ a ≤ s.length), by omega, le_iff.mpr ((weight_mono ?_).trans hN),
        fun s ↦ ?_⟩
    · rintro s ⟨h1, h2⟩
      exact ⟨h1, by omega⟩
    · simp
      tauto
  have hRA : Ar (𝒲) fun p : ℕ × (ℕ × ℕ × List Str) × (ℕ × ℕ × List Str) ↦
      R p.1 p.2.1 p.2.2 := by
    have hl : Ar (𝒲) fun p : ℕ × ℕ ↦ Le (tail T p.1) p.2 :=
      ar_le h𝒲 (F := fun n ↦ tail T n) (by
        simp only [tail, Set.mem_ofPred_eq]
        arith h𝒲 [hT])
    obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (𝒲) Q ∧
        ∀ i v, Le (tail T i) v ↔ Q (i, v) :=
      ⟨_, hl, fun _ _ ↦ Iff.rfl⟩
    have : Ar (𝒲) fun p : ℕ × (ℕ × ℕ × List Str) × (ℕ × ℕ × List Str) ↦
        p.2.2.1 = p.2.1.2.1 ∧ p.2.2.1 < p.2.2.2.1 ∧ Q (p.2.2.2.1, p.1 + 2) ∧
          ∀ s : Str, (s ∈ p.2.2.2.2 → s ∈ T ∧ p.2.2.1 ≤ s.length ∧ s.length < p.2.2.2.1) ∧
            (s ∈ T ∧ p.2.2.1 ≤ s.length ∧ s.length < p.2.2.2.1 → s ∈ p.2.2.2.2) := by
      arith h𝒲 [hQ, hT]
    refine this.of_iff fun p ↦ ?_
    simp only [R, hQ', iff_def]
  obtain ⟨a₀, L₀, -, ha₀, -⟩ := hex 0 0
  obtain ⟨b₀, L₁, hb₀, hbw, hL₁⟩ := hex a₀ 1
  obtain ⟨f, hf0, hf, hfA⟩ := exists_rec h𝒲 hRA (fun j b ↦ by
    obtain ⟨c, L, h1, h2, h3⟩ := hex b.2.1 (j + 2)
    exact ⟨(b.2.1, c, L), rfl, h1, h2, h3⟩) (a₀, b₀, L₁)
  have hfl (m : ℕ) : (f m).1 < (f m).2.1 ∧
      ∀ s : Str, s ∈ (f m).2.2 ↔ s ∈ T ∧ (f m).1 ≤ s.length ∧ s.length < (f m).2.1 := by
    cases m with
    | zero => exact hf0 ▸ ⟨hb₀, hL₁⟩
    | succ m => exact ⟨(hf m).2.1, (hf m).2.2.2⟩
  have hfw (m : ℕ) : weight (tail T (f m).1) ≤ 2⁻¹ ^ m := by
    rw [← le_iff]
    cases m with
    | zero => exact hf0 ▸ ha₀
    | succ m =>
      rw [(hf m).1]
      cases m with
      | zero => exact hf0 ▸ hbw
      | succ m => exact (hf m).2.2.1
  let a (m : ℕ) : ℕ := encode (f m).2.2
  have haA : Ar (𝒲) fun p : ℕ × ℕ ↦ a p.1 = p.2 := by
    obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × (ℕ × ℕ × List Str) → Prop, Ar (𝒲) Q ∧
      ∀ i v, f i = v ↔ Q (i, v) := ⟨_, hfA, fun _ _ ↦ Iff.rfl⟩
    have : Ar (𝒲) fun p : ℕ × ℕ ↦ ∃ l : ℕ × ℕ × List Str, Q (p.1, l) ∧
        encode l.2.2 = p.2 := by arith h𝒲 [hQ]
    exact this.of_iff fun p ↦ by simp [← hQ', a]
  have hls (m : ℕ) (s : Str) : s ∈ listSet (a m) ↔ s ∈ (f m).2.2 := by
    constructor
    · rintro ⟨l, hl, hs⟩
      exact encode_injective hl ▸ hs
    · exact fun h ↦ ⟨_, rfl, h⟩
  refine ⟨a, haA, fun m ↦ ⟨_, rfl⟩, fun m ↦ (weight_mono fun s hs ↦ ?_).trans (hfw m), ?_⟩
  · have := ((hfl m).2 s).mp ((hls m s).mp hs)
    exact ⟨this.1, this.2.1⟩
  · rintro x ⟨k, hk⟩
    refine ⟨(f k).1, fun l hl hlT ↦ ?_⟩
    obtain ⟨m, hm, h1, h2⟩ : ∃ m, k ≤ m ∧ (f m).1 ≤ l ∧ l < (f m).2.1 := by
      clear hlT
      induction l, hl using Nat.le_induction with
      | base => exact ⟨k, le_rfl, le_rfl, (hfl k).1⟩
      | succ l hl ih =>
        obtain ⟨m, hm, h1, h2⟩ := ih
        by_cases h3 : l + 1 < (f m).2.1
        · exact ⟨m, hm, by omega, h3⟩
        · have h4 := (hf m).1
          have h5 := (hfl (m + 1)).1
          exact ⟨m + 1, by omega, by omega, by omega⟩
    exact hk m hm ⟨_, (hls m _).mpr (((hfl m).2 _).mpr ⟨hlT, by simpa using h1,
      by simpa using h2⟩), by simp⟩

/-- **The point of a system passes the light sets of a good submodel.** -/
theorem passes_of_good (hm : ArithModel W θ N) (hT : (tests V y S d).Mem N)
    (hG : (tests V y S d).Good N) {E : Set Str} (hE : Ar (reals N) fun s ↦ s ∈ E)
    (hw : weight E ≠ ∞) : Passes y E := by
  have hA := hm.arithClosed
  obtain ⟨a, ha, hal, haw, hap⟩ := exists_pieces hA hE hw
  obtain ⟨g, hg, hgf, hga⟩ := exists_double_mem hm hT.A (natSet_subset _) (a := fun _ m ↦ a m)
    (ha.comp hA (f := fun p : (ℕ × ℕ) × ℕ ↦ (p.1.2, p.2)) (by arith hA))
    fun _ m ↦ zfNat_mem_natSet.mpr (hal m)
  obtain ⟨k, hk⟩ := hG.avoid g hg ⟨hgf, fun i m ↦ by
    rw [hga]
    exact mem_testsW.mpr ⟨hal m, haw m⟩⟩
  refine hap y ⟨k, fun m hm' hb ↦ hk k le_rfl m hm' ?_⟩
  rw [hga]
  exact mem_testsBad.mpr hb

/-- **The set of strings of a system catches the sequences of a good submodel.** -/
theorem catch_of_good (hm : ArithModel W θ N) (hT : (tests V y S d).Mem N)
    (hG : (tests V y S d).Good N) {τ : ℕ → Set ℕ} (hτ : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ τ p.1)
    (hτV : ∀ n, τ n ∈ reals V) (hw : ∀ n c, weight (valueAt (τ n) c) ≤ 2⁻¹ ^ n) (k : ℕ) :
    ∃ n ≥ k, value (τ n) y ⊆ S := by
  obtain ⟨t, ht, htf, hta⟩ := exists_single_mem hm hT.B
    (fun b hb ↦ ((mem_powersetIn omega_mem).mp hb).2) hτ fun n ↦
      (mem_powersetIn omega_mem).mpr ⟨hτV n, natSet_subset _⟩
  obtain ⟨n, hn, h⟩ := hG.catch_ t ht ⟨htf, fun n ↦ by
    rw [hta]
    exact mem_testsU.mpr ⟨hτV n, hw n⟩⟩ k
  rw [hta] at h
  exact ⟨n, hn, (mem_testsHit.mp h).2⟩

/-- **A criterion for good submodels in terms of their sets of natural numbers.** -/
theorem good_of (hm : ArithModel W θ N)
    (h1 : ∀ E : Set Str, (Ar (reals N) fun s ↦ s ∈ E) → weight E ≠ ∞ → Passes y E)
    (h2 : ∀ τ : ℕ → Set ℕ, (Ar (reals N) fun p : ℕ × ℕ ↦ p.2 ∈ τ p.1) → (∀ n, τ n ∈ reals V) →
      (∀ n c, weight (valueAt (τ n) c) ≤ 2⁻¹ ^ n) → ∀ k : ℕ, ∃ n ≥ k, value (τ n) y ⊆ S)
    (h3 : ∀ x ∈ aleph1In V, x ∈ N ↔ x ∈ d) : (tests V y S d).Good N := by
  refine .of_double (fun g hg hD ↦ ?_) (fun t ht hS k ↦ ?_) h3
  · obtain ⟨a, ha, haA⟩ := exists_ar_double hm hg hD
    have hA := hm.arithClosed
    obtain ⟨k, hk⟩ := h1 {s | ∃ i m : ℕ, i ≤ m ∧ s ∈ listSet (a i m)} (by
      obtain ⟨Q, hQ, h⟩ : ∃ Q : (ℕ × ℕ) × ℕ → Prop, Ar (reals N) Q ∧
        ∀ i m b, a i m = b ↔ Q ((i, m), b) := ⟨_, haA, fun _ _ _ ↦ Iff.rfl⟩
      have : Ar (reals N) fun s : Str ↦ ∃ i m b : ℕ, i ≤ m ∧ Q ((i, m), b) ∧
        ∃ l : List Str, encode l = b ∧ s ∈ l := by arith hA [hQ]
      refine this.of_iff fun s ↦ ?_
      simp only [← h, listSet, Set.mem_ofPred_eq]
      constructor
      · rintro ⟨i, m, _, him, rfl, h⟩
        exact ⟨i, m, him, h⟩
      · exact fun ⟨i, m, him, h⟩ ↦ ⟨i, m, _, him, rfl, h⟩)
      (weight_diagonal_ne_top fun i m ↦ (ha i m).2.2)
    refine ⟨k, fun i hi m hm hb ↦ ?_⟩
    rw [(ha i m).1] at hb
    obtain ⟨s, hs, hsy⟩ := mem_testsBad.mp hb
    exact hk s.length (hi.trans (hm.trans (le_length hs (ha i m).2.2))) (hsy ▸ ⟨i, m, hm, hs⟩)
  · obtain ⟨τ, hτ, hτA⟩ := exists_ar_single hm ht hS
    obtain ⟨n, hn, h⟩ := h2 τ hτA (fun n ↦ (hτ n).2.1) (fun n ↦ (hτ n).2.2) k
    exact ⟨n, hn, (hτ n).1 ▸ mem_testsHit.mpr ⟨(hτ n).2.1, h⟩⟩

end TopologyByExample.Forcing.RandomGuess
