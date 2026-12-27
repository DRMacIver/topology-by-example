/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Strings
public import TopologyByExample.Forcing.RandomGuess.Ground
public import TopologyByExample.Forcing.StringMeasure.Guesses
import Mathlib.Data.Set.Finite.List
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Internal.Naturals
import TopologyByExample.Forcing.Arithmetic.Choice

/-!
# The meagre ideal in extensions with good submodels

Let `V ⊆ W` be transitive models with the same `ℵ₁`, and let `V` satisfy the continuum hypothesis.
If every element of `W` belongs to a countable elementary submodel which is good for one of the
systems of tests constructed in `V`, then the points of `V` are not meagre in `W`, and the nowhere
dense trees of `V` cover the Cantor space of `W`. So `non(ℳ) = cov(ℳ) = ℵ₁` in `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet Encodable IsGround
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r δ : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-! ### Sequences in the model -/

omit [TransitiveModel W] in
private theorem natSet_mem_of_ar {S : Set ℕ} (h : Ar (reals W) fun n : ℕ ↦ n ∈ S) :
    natSet S ∈ W := mem_of_ar h

/-- An arithmetical sequence gives a double sequence with equal rows. -/
private theorem exists_double {a : ℕ → ℕ} (ha : Ar (reals W) fun p : ℕ × ℕ ↦ a p.1 = p.2)
    {A : ZFSet.{u}} (hA : A ∈ W) (hAω : A ⊆ ZFSet.omega) (haA : ∀ m, zfNat (a m) ∈ A) :
    ∃ g ∈ W, ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) A g ∧
      ∀ i m : ℕ, apply g (ZFSet.pair (zfNat i) (zfNat m)) = zfNat (a m) := by
  have hω := omega_mem (M := W)
  have h𝒲 := arithClosed_reals (V := W)
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := W) (f := Nat.pair) Primrec₂.natPair
  have hG : natSet.{u} {q | a q.unpair.1 = q.unpair.2} ∈ W :=
    natSet_mem_of_ar (ha.comp h𝒲 (f := fun q : ℕ ↦ (q.unpair.1, q.unpair.2)) (by
      arith h𝒲 [Primrec.unpair]))
  generalize hGe : {q : ℕ | a q.unpair.1 = q.unpair.2} = G at hG
  have hGm (m v : ℕ) : Nat.pair m v ∈ G ↔ a m = v := by simp [← hGe]
  let R (p v : ZFSet.{u}) : Prop := ∃ i ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
    p = ZFSet.pair i m ∧ ∃ q ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair m v) q ∈ φ ∧ q ∈ natSet G
  have hR (i m v : ℕ) : R (ZFSet.pair (zfNat i) (zfNat m)) (zfNat v) ↔ a m = v := by
    constructor
    · rintro ⟨i', -, m', -, he, q, hq, h1, h2⟩
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
      rw [hp] at h1
      exact (hGm m v).mp (h1 ▸ zfNat_mem_natSet.mp h2)
    · exact fun h ↦ ⟨_, zfNat_mem_omega i, _, zfNat_mem_omega m, rfl, _, zfNat_mem_omega _,
        (hp m v _).mpr rfl, zfNat_mem_natSet.mpr ((hGm m v).mpr h)⟩
  have hf : ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) A
      (ZFSet.pairSep R (ZFSet.prod ZFSet.omega ZFSet.omega) A) := by
    refine ⟨fun z hz ↦ ?_, fun p hpω ↦ ?_⟩
    · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hpω
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      refine ⟨zfNat (a m), pair_mem_pairSep.mpr ⟨hpω, haA m, (hR i m _).mpr rfl⟩, fun v hv ↦ ?_⟩
      obtain ⟨-, hvA, hv⟩ := pair_mem_pairSep.mp hv
      obtain ⟨v, rfl⟩ := mem_omega_iff.mp (hAω hvA)
      rw [(hR i m v).mp hv]
  refine ⟨_, pairSep_mem (by unfold R; zfdef) (prod_mem hω hω) hA, hf, fun i m ↦ ?_⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hf) (pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩, haA m, (hR i m _).mpr rfl⟩)

/-- An arithmetical sequence of sets in the smaller model gives a sequence in the larger model. -/
private theorem exists_single {τ : ℕ → Set ℕ} (hτ : Ar (reals W) fun p : ℕ × ℕ ↦ p.2 ∈ τ p.1)
    {B : ZFSet.{u}} (hB : B ∈ W) (hBω : ∀ b ∈ B, b ⊆ ZFSet.omega) (hτB : ∀ n, natSet (τ n) ∈ B) :
    ∃ t ∈ W, ZFSet.IsFunc ZFSet.omega B t ∧ ∀ n : ℕ, apply t (zfNat n) = natSet (τ n) := by
  have hω := omega_mem (M := W)
  have h𝒲 := arithClosed_reals (V := W)
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := W) (f := Nat.pair) Primrec₂.natPair
  have hG : natSet.{u} {q | q.unpair.2 ∈ τ q.unpair.1} ∈ W :=
    natSet_mem_of_ar (hτ.comp h𝒲 (f := fun q : ℕ ↦ (q.unpair.1, q.unpair.2)) (by
      arith h𝒲 [Primrec.unpair]))
  generalize hGe : {q : ℕ | q.unpair.2 ∈ τ q.unpair.1} = G at hG
  have hGm (m v : ℕ) : Nat.pair m v ∈ G ↔ v ∈ τ m := by simp [← hGe]
  let R (n w : ZFSet.{u}) : Prop := ∀ v ∈ ZFSet.omega.{u}, (v ∈ w ↔
    ∃ q ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n v) q ∈ φ ∧ q ∈ natSet G)
  have hR (n : ℕ) (S : Set ℕ) : R (zfNat n) (natSet S) ↔ S = τ n := by
    constructor
    · intro h
      ext v
      have := h _ (zfNat_mem_omega v)
      simp only [exists_mem_omega, hp, zfNat_mem_natSet, exists_eq_left, hGm] at this
      exact this
    · rintro rfl v hv
      obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
      simp only [exists_mem_omega, hp, zfNat_mem_natSet, exists_eq_left, hGm]
  have hf : ZFSet.IsFunc ZFSet.omega B (ZFSet.pairSep R ZFSet.omega B) := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨natSet (τ n), pair_mem_pairSep.mpr ⟨hn, hτB n, (hR n _).mpr rfl⟩, fun v hv ↦ ?_⟩
      obtain ⟨-, hvB, hv⟩ := pair_mem_pairSep.mp hv
      obtain ⟨S, rfl⟩ := exists_natSet (hBω v hvB)
      rw [(hR n S).mp hv]
  exact ⟨_, pairSep_mem (by unfold R; zfdef) hω hB, hf, fun n ↦
    apply_eq_of_mem (isFunction_of_isFunc hf)
    (pair_mem_pairSep.mpr ⟨zfNat_mem_omega n, hτB n, (hR n _).mpr rfl⟩)⟩

/-! ### The sets of natural numbers -/

/-- **The sets of natural numbers in `V` guess those in `W`.** -/
theorem guesses (h : IsGround V ι r U) (hVW : V ⊆ W) (hs : Supplied W (systems V U)) :
    Guesses (reals V) (reals W) := by
  have h𝒱 := arithClosed_reals (V := V)
  have h𝒲 := arithClosed_reals (V := W)
  have h0 : ∅ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero
    omega_mem_aleph1In
  have hi := h.isIn ⟨∅, h0, rfl⟩
  refine ⟨h𝒱, h𝒲, fun S hS ↦ hVW hS, fun T hT hw ↦ ?_, fun F hF hFw g hg ↦ ?_⟩
  · -- split the set into finite pieces of small weight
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
    have hRA : Ar (reals W) fun p : ℕ × (ℕ × ℕ × List Str) × (ℕ × ℕ × List Str) ↦
        R p.1 p.2.1 p.2.2 := by
      have hl : Ar (reals W) fun p : ℕ × ℕ ↦ Le (tail T p.1) p.2 :=
        ar_le h𝒲 (F := fun n ↦ tail T n) (by
          simp only [tail, Set.mem_ofPred_eq]
          arith h𝒲 [hT])
      obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals W) Q ∧
          ∀ i v, Le (tail T i) v ↔ Q (i, v) :=
        ⟨_, hl, fun _ _ ↦ Iff.rfl⟩
      have : Ar (reals W) fun p : ℕ × (ℕ × ℕ × List Str) × (ℕ × ℕ × List Str) ↦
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
    have haA : Ar (reals W) fun p : ℕ × ℕ ↦ a p.1 = p.2 := by
      obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × (ℕ × ℕ × List Str) → Prop, Ar (reals W) Q ∧
        ∀ i v, f i = v ↔ Q (i, v) := ⟨_, hfA, fun _ _ ↦ Iff.rfl⟩
      have : Ar (reals W) fun p : ℕ × ℕ ↦ ∃ l : ℕ × ℕ × List Str, Q (p.1, l) ∧
          encode l.2.2 = p.2 := by arith h𝒲 [hQ]
      exact this.of_iff fun p ↦ by simp [← hQ', a]
    have hls (m : ℕ) (s : Str) : s ∈ listSet (a m) ↔ s ∈ (f m).2.2 := by
      constructor
      · rintro ⟨l, hl, hs⟩
        exact encode_injective hl ▸ hs
      · exact fun h ↦ ⟨_, rfl, h⟩
    obtain ⟨g, hg, hgf, hga⟩ := exists_double haA (hVW hi.A) (natSet_subset _)
      fun m ↦ zfNat_mem_natSet.mpr ⟨_, rfl⟩
    obtain ⟨-, -, -, -, N, -, hgN, _, ⟨δ, hδ, rfl⟩, -, hN⟩ := hs g hg
    obtain ⟨k, hk⟩ := hN.avoid g hgN ⟨hgf, fun i m ↦ by
      rw [hga]
      refine mem_testsW.mpr ⟨⟨_, rfl⟩, (weight_mono fun s hs ↦ ?_).trans (hfw m)⟩
      have := ((hfl m).2 s).mp ((hls m s).mp hs)
      exact ⟨this.1, this.2.1⟩⟩
    have hy : {i | ptY (U δ) i = true} ∈ reals V := by
      have h1 := ar_mem (h.real δ hδ).1
      have : Ar (reals V) fun n : ℕ ↦ n ∈ row (U δ) 0 := by
        simp only [row, Set.mem_ofPred_eq]
        arith h𝒱 [h1, Primrec₂.natPair]
      unfold Ar at this
      simpa [ptY, pt] using this
    refine ⟨ptY (U δ), ar_mem hy, (f k).1, fun l hl hlT ↦ ?_⟩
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
    refine hk k le_rfl m hm ?_
    rw [hga]
    exact mem_testsBad.mpr ⟨_, (hls m _).mpr (((hfl m).2 _).mpr ⟨hlT, by simpa using h1,
      by simpa using h2⟩), by simp⟩
  · let τ (n : ℕ) : Set ℕ := {e | ∃ s : Str, encode (([] : Str), s) = e ∧ s ∈ F n (g n)}
    have hτA : Ar (reals W) fun p : ℕ × ℕ ↦ p.2 ∈ τ p.1 := by
      obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar (reals V) Q ∧
        ∀ i v s, s ∈ F i v ↔ Q ((i, v), s) := ⟨_, hF, fun _ _ _ ↦ Iff.rfl⟩
      obtain ⟨P, hP, hP'⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals W) Q ∧ ∀ i v, g i = v ↔ Q (i, v) :=
        ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
      have hQ : Ar (reals W) Q := hVW hQ
      have : Ar (reals W) fun p : ℕ × ℕ ↦ ∃ (s : Str) (v : ℕ), encode (([] : Str), s) = p.2 ∧
        P (p.1, v) ∧ Q ((p.1, v), s) := by arith h𝒲 [hQ, hP]
      exact this.of_iff fun p ↦ by simp [← hP', ← hQ', τ]
    have hτV (n : ℕ) : natSet.{u} (τ n) ∈ powersetIn V ZFSet.omega := by
      refine (mem_powersetIn omega_mem).mpr ⟨natSet_mem_of_ar ?_, natSet_subset _⟩
      have hF := hF.comp h𝒱 (f := fun s : Str ↦ ((n, g n), s)) (Primrec.pair (.const _) .id)
      obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : Str → Prop, Ar (reals V) Q ∧ ∀ s, s ∈ F n (g n) ↔ Q s :=
        ⟨_, hF, fun _ ↦ Iff.rfl⟩
      simp only [τ, hQ', Set.mem_ofPred_eq]
      arith h𝒱 [hQ]
    have hv (n : ℕ) (c : Str) : valueAt (τ n) c = F n (g n) := by
      ext s
      constructor
      · rintro ⟨c', -, s', he, hs⟩
        rwa [← (Prod.mk.inj (encode_injective he)).2]
      · exact fun h ↦ ⟨[], List.nil_prefix, s, rfl, h⟩
    have hv' (n : ℕ) (y : ℕ → Bool) : value (τ n) y = F n (g n) := by
      ext s
      constructor
      · rintro ⟨c', s', he, hs⟩
        rwa [← (Prod.mk.inj (encode_injective he)).2]
      · exact fun h ↦ ⟨0, s, by simp [seg], h⟩
    obtain ⟨t, ht, htf, hta⟩ := exists_single hτA (hVW hi.B)
      (fun b hb ↦ ((mem_powersetIn omega_mem).mp hb).2) hτV
    obtain ⟨-, -, -, -, N, -, htN, _, ⟨δ, hδ, rfl⟩, -, hN⟩ := hs t ht
    have hc := hN.catch_ t htN ⟨htf, fun n ↦ by
      rw [hta]
      exact mem_testsU.mpr ⟨((mem_powersetIn omega_mem).mp (hτV n)).1, fun c ↦ (hv n c).symm ▸
        hFw n _⟩⟩
    refine ⟨setS (U δ), h.ar_setS hδ, h.small hδ, fun k ↦ ?_⟩
    obtain ⟨n, hn, hh⟩ := hc k
    rw [hta] at hh
    exact ⟨n, hn, hv' n (ptY (U δ)) ▸ (mem_testsHit.mp hh).2⟩

/-! ### The invariants -/

/-- The set of finite binary sequences given by a set of strings. -/
theorem exists_treeSet {T : Set Str} (hT : Ar (reals V) fun s ↦ s ∈ T) :
    ∃ e ∈ V, e ⊆ rndBinSeqs ∧ ∀ s : Str, toSet s ∈ e ↔ s ∈ T := by
  obtain ⟨K, hK, hKs⟩ := exists_coding (W := V)
  have hS : natSet.{u} {n | ∃ s : Str, encode s = n ∧ s ∈ T} ∈ V := image_mem hT
  refine ⟨ZFSet.sep (fun t ↦ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair t n ∈ K ∧
    n ∈ natSet {n | ∃ s : Str, encode s = n ∧ s ∈ T}) rndBinSeqs,
    sep_mem_of_definable (by zfdef) rndBinSeqs_mem, ZFSet.sep_subset, fun s ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right (toSet_mem s)]
  simp only [exists_mem_omega, hKs, exists_eq_left', zfNat_mem_natSet]
  constructor
  · rintro ⟨s', he, hs⟩
    exact encode_injective he ▸ hs
  · exact fun h ↦ ⟨s, rfl, h⟩

/-- If each point of `W` belongs to a nowhere dense tree of `V`, then the covering number of `W` is
`ℵ₁`. -/
theorem meagreCoveringEqAleph1In_of_trees (h : IsGround V ι r U) (hVW : V ⊆ W)
    (h1 : aleph1In V = aleph1In W)
    (ht : ∀ z : ℕ → Bool, (Ar (reals W) fun i ↦ z i = true) → ∃ T : Set Str,
      (Ar (reals V) fun s ↦ s ∈ T) ∧ (∀ s, ∃ t, s <+: t ∧ t ∉ T) ∧ ∀ k, seg z k ∈ T) :
    MeagreCoveringEqAleph1In W := by
  have hB := rndBinSeqs_mem (M := V)
  have hP := powersetIn_mem hB
  let ℱ := ZFSet.sep (fun T ↦ ∀ s ∈ rndBinSeqs, ∃ t ∈ rndBinSeqs, s ⊆ t ∧ t ∉ T)
    (powersetIn V rndBinSeqs)
  have hℱ : ℱ ∈ V := sep_mem_of_definable (by zfdef) hP
  have hc : HasInjectionIn V ℱ (aleph1In V) :=
    hasInjectionIn_trans hℱ hP aleph1In_mem (hasInjectionIn_of_subset hℱ ZFSet.sep_subset)
      (hasInjectionIn_trans hP (powersetIn_mem omega_mem) aleph1In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hB omega_mem isCountableIn_rndBinSeqs)
        ⟨ι, h.memι, h.inj⟩)
  obtain ⟨i, hi, hii⟩ := hc
  refine ⟨ℱ, hVW hℱ, ⟨i, hVW hi, h1 ▸ hii⟩, fun T hT ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨h2, h3⟩ := ZFSet.mem_sep.mp hT
    exact ⟨((mem_powersetIn hB).mp h2).2, h3⟩
  · obtain ⟨z, hz, hzx⟩ := exists_real hx
    obtain ⟨T, hT, hTn, hzT⟩ := ht z (ar_mem hz)
    obtain ⟨e, he, heB, heT⟩ := exists_treeSet hT
    refine ⟨e, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hB).mpr ⟨he, heB⟩, fun s hs ↦ ?_⟩,
      fun s hs hsx ↦ ?_⟩
    · obtain ⟨s, rfl⟩ := exists_toSet hs
      obtain ⟨t, hst, ht⟩ := hTn s
      exact ⟨_, toSet_mem t, toSet_subset.mpr hst, fun h ↦ ht ((heT t).mp h)⟩
    · obtain ⟨s, rfl⟩ := exists_toSet hs
      rw [heT, (hzx s).mp hsx]
      exact hzT _

/-- **The covering number.** -/
theorem meagreCoveringEqAleph1In (h : IsGround V ι r U) (hVW : V ⊆ W)
    (hs : Supplied W (systems V U)) (h1 : aleph1In V = aleph1In W) :
    MeagreCoveringEqAleph1In W :=
  meagreCoveringEqAleph1In_of_trees h hVW h1 fun _ ↦ (guesses h hVW hs).exists_tree

/-- A point whose set of ones belongs to the model is given by a member of the Cantor space. -/
theorem exists_point {x : ℕ → Bool} (hx : Ar (reals V) fun i ↦ x i = true) :
    ∃ X ∈ cantorRealsIn V, ∀ s : Str, toSet s ⊆ X ↔ s = seg x s.length := by
  have hω := omega_mem (M := V)
  have h2 : zfNat.{u} 2 ∈ V := trans hω (zfNat_mem_omega 2)
  have h1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have h0 : zfNat.{u} 0 ∈ V := trans hω (zfNat_mem_omega 0)
  have hS : natSet.{u} {i | x i = true} ∈ V := natSet_mem_of_ar hx
  let R (i c : ZFSet.{u}) : Prop := (c = zfNat 1 ∧ i ∈ natSet {i | x i = true}) ∨
    (c = zfNat 0 ∧ ¬ i ∈ natSet {i | x i = true})
  have hR (i : ℕ) (b : Bool) : R (zfNat i) (bit b) ↔ b = x i := by
    have h (n : ℕ) : bit.{u} b = zfNat n ↔ encode b = n := zfNat_injective.eq_iff
    simp only [R, h, zfNat_mem_natSet, Set.mem_ofPred_eq]
    cases b <;> cases x i <;> simp
  have hf : ZFSet.IsFunc ZFSet.omega (zfNat 2) (ZFSet.pairSep R ZFSet.omega (zfNat 2)) := by
    refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      refine ⟨bit (x i), pair_mem_pairSep.mpr ⟨hi, bit_mem _, (hR i _).mpr rfl⟩, fun c hc ↦ ?_⟩
      obtain ⟨-, h, hc⟩ := pair_mem_pairSep.mp hc
      obtain ⟨b, rfl⟩ := exists_bit h
      rw [(hR i b).mp hc]
  have hX := mem_cantorRealsIn.mpr ⟨pairSep_mem (M := V) (by unfold R; zfdef) hω h2, hf⟩
  obtain ⟨y, -, hy⟩ := exists_real hX
  obtain rfl : y = x := by
    funext i
    have h := (hy (seg y (i + 1))).mpr (by simp) (pair_mem_toSet.mpr
      (show (seg y (i + 1))[i]? = some (y i) by simp [seg]))
    exact (hR i _).mp (pair_mem_pairSep.mp h).2.2
  exact ⟨_, hX, hy⟩

/-- **The uniformity number.** -/
theorem meagreUniformityEqAleph1In (h : IsGround V ι r U) (hVW : V ⊆ W)
    (hs : Supplied W (systems V U)) (h1 : aleph1In V = aleph1In W) :
    MeagreUniformityEqAleph1In W := by
  have hg := guesses h hVW hs
  have h𝒲 := arithClosed_reals (V := W)
  have hω := omega_mem (M := V)
  have h2 : zfNat.{u} 2 ∈ V := trans hω (zfNat_mem_omega 2)
  have hP := powersetIn_mem (prod_mem hω h2)
  have hX := cantorRealsIn_mem (M := V)
  have hc : HasInjectionIn V (cantorRealsIn V) (aleph1In V) :=
    hasInjectionIn_trans hX hP aleph1In_mem (hasInjectionIn_of_subset hX fun x hx ↦
      (mem_powersetIn (prod_mem hω h2)).mpr ⟨(mem_cantorRealsIn.mp hx).1,
        (mem_cantorRealsIn.mp hx).2.1⟩)
      (hasInjectionIn_trans hP (powersetIn_mem omega_mem) aleph1In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn (prod_mem hω h2) omega_mem
          (isCountableIn_prod hω h2 (hasInjectionIn_refl hω) (isCountableIn_of_subset h2 hω
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)) isCountableIn_omega)))
        ⟨ι, h.memι, h.inj⟩)
  obtain ⟨i, hi, hii⟩ := hc
  refine ⟨cantorRealsIn V, hVW hX, ⟨i, hVW hi, h1 ▸ hii⟩, fun x hx ↦ ?_, fun ℱ hℱ hcℱ hT ↦ ?_⟩
  · obtain ⟨hx, hxf⟩ := mem_cantorRealsIn.mp hx
    exact mem_cantorRealsIn.mpr ⟨hVW hx, hxf⟩
  · have h0 : Ar (reals V) fun i : ℕ ↦ (fun _ ↦ false : ℕ → Bool) i = true := by
      have h𝒱 := arithClosed_reals (V := V)
      have : Ar (reals V) fun i : ℕ ↦ i < 0 := by arith h𝒱
      exact this.of_iff fun i ↦ by simp
    rcases (isCountableIn_iff_empty_or_surj hℱ).mp hcℱ with rfl | ⟨f, hf, hff, hfs⟩
    · obtain ⟨X, hX, -⟩ := exists_point h0
      exact ⟨X, hX, fun T h ↦ (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨K, hK, hKs⟩ := exists_coding (W := W)
    obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := W) (f := Nat.pair) Primrec₂.natPair
    have hB := rndBinSeqs_mem (M := W)
    let T (j : ℕ) : Set Str := {s | toSet s ∈ apply f (zfNat j)}
    have hfn := isFunction_of_isFunc hff
    have hfj (j : ℕ) : ZFSet.pair (zfNat j) (apply f (zfNat j)) ∈ f := pair_apply_mem hfn (by
      rw [dom_eq_of_isFunc hff]
      exact zfNat_mem_omega j)
    let P (x : ZFSet.{u}) : Prop := ∃ j ∈ ZFSet.omega.{u}, ∃ e ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair j e) x ∈ φ ∧ ∃ t ∈ rndBinSeqs.{u}, ∃ w ∈ ℱ, ZFSet.pair t e ∈ K ∧
        ZFSet.pair j w ∈ f ∧ t ∈ w
    have hPT (j : ℕ) (s : Str) : P (zfNat (Nat.pair j (encode s))) ↔ s ∈ T j := by
      constructor
      · rintro ⟨j', hj, e, he, h1, t, ht, w, -, h2, h3, h4⟩
        obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
        obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
        obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp ((hp _ _ _).mp h1)
        obtain ⟨t, rfl⟩ := exists_toSet ht
        obtain rfl := encode_injective ((hKs _ _).mp h2)
        obtain rfl := hfn.2 _ _ _ h3 (hfj j)
        exact h4
      · exact fun h ↦ ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, (hp _ _ _).mpr rfl, _,
          toSet_mem s, _, (ZFSet.pair_mem_prod.mp (hff.1 (hfj j))).2, (hKs _ _).mpr rfl, hfj j, h⟩
    have hTA : Ar (reals W) fun p : ℕ × Str ↦ p.2 ∈ T p.1 := by
      have h3 := ar_mem (mem_reals (S := {n | P (zfNat n)}) (P := P) (V := W)
        (by unfold P; zfdef) fun n ↦ Iff.rfl)
      have : Ar (reals W) fun p : ℕ × Str ↦ Nat.pair p.1 (encode p.2) ∈ {n | P (zfNat n)} := by
        arith h𝒲 [h3, Primrec₂.natPair]
      exact this.of_iff fun p ↦ hPT p.1 p.2
    obtain ⟨x, hx, hxT⟩ := hg.exists_avoids hTA fun j s ↦ by
      obtain ⟨t, ht, hst, htT⟩ := (hT _ (ZFSet.pair_mem_prod.mp (hff.1 (hfj j))).2).2 _
        (toSet_mem s)
      obtain ⟨t, rfl⟩ := exists_toSet ht
      exact ⟨t, toSet_subset.mp hst, htT⟩
    obtain ⟨X, hX, hXs⟩ := exists_point hx
    refine ⟨X, hX, fun T' hT' hb ↦ ?_⟩
    obtain ⟨j, hj, hjT⟩ := hfs T' hT'
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨k, hk⟩ := hxT j
    refine hk ?_
    have : toSet (seg x k) ∈ apply f (zfNat j) := by
      rw [apply_eq_of_mem hfn hjT]
      exact hb _ (toSet_mem _) ((hXs _).mpr (by simp))
    exact this

end TopologyByExample.Forcing.RandomGuess
