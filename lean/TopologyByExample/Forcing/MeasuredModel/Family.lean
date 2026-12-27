/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Cover
public import TopologyByExample.Forcing.RandomGuess.Submodel
public import TopologyByExample.Forcing.Laver.AgreementSlalom
import TopologyByExample.Forcing.CreatureQSet.Numbers
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Arithmetic.Submodel

/-!
# Nested families of functions as sets of points

Consider functions `z` on the natural numbers with `z i ≤ i`. We assign to each of them a point of
the Cantor space, whose initial segment of length `(i + 1) ^ 2` determines the first values of
`z`, including the value at `i`.

Let `X` be a nested family of such functions, let `L` be a Laver real over a model containing `X`,
and let `N` be a countable elementary submodel in the extension with `X` and `L` as elements.
Then the points assigned to all members of `X` outside `N` avoid the narrow slaloms in `N` for the
lengths `(L m + 1) ^ 2`. Conversely, if a point assigned to a member `z` of `X` avoids the narrow
slaloms of a submodel, then each function `g` in the submodel satisfies `z (L m) ≠ g m` for almost
all `m`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PartitionForcing PartitionTight PPointLimit RandomGuess PointKept Encodable
open Filter CreatureQSet MeasuredQSet

open scoped Classical in
/-- The point assigned to a function: the characteristic function of its graph. -/
@[expose] noncomputable def pointOf (z : ZFSet.{u}) (n : ℕ) : Bool :=
  decide (ZFSet.pair (zfNat n.unpair.1) (zfNat n.unpair.2) ∈ z)

/-- The lengths of the initial segments. -/
@[expose] def len (L : ℕ → ℕ) (m : ℕ) : ℕ := (L m + 1) ^ 2

/-- The functions in `X` are bounded by the identity, and the values of a function in `X` at a
place determine all earlier values. -/
structure IsNested (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop where
  sub : X ⊆ omegaFunsIn V
  bound : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i
  nested : ∀ x ∈ X, ∀ y ∈ X, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ⊆ j →
    apply x j = apply y j → apply x i = apply y i

/-- Codes of pairs of small numbers. -/
theorem pair_lt {i j k : ℕ} (hi : i ≤ k) (hj : j ≤ k) : Nat.pair i j < (k + 1) ^ 2 :=
  (Nat.pair_lt_max_add_one_sq i j).trans_le (Nat.pow_le_pow_left (by omega) 2)

private theorem unpair_le {i k : ℕ} (h : i < (k + 1) ^ 2) : i.unpair.1 ≤ k := by
  have h1 := Nat.max_sq_add_min_le_pair i.unpair.1 i.unpair.2
  rw [Nat.pair_unpair] at h1
  by_contra hc
  have h2 : (k + 1) ^ 2 ≤ max i.unpair.1 i.unpair.2 ^ 2 := Nat.pow_le_pow_left (by omega) 2
  omega

/-- The property of being a test is arithmetical in the lengths. -/
theorem ar_isTest_of {𝒩 : Set (Set ℕ)} (hA : ArithClosed 𝒩) {l : ℕ → ℕ}
    (hl : Ar 𝒩 fun p : ℕ × ℕ ↦ l p.1 = p.2) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ IsTest l p.1 p.2.1 p.2.2 := by
  have hpow : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow
  have hk : Primrec Num.k := Num.primrec_k'
  obtain ⟨F, hF, hFl⟩ : ∃ F : ℕ × ℕ → Prop, Ar 𝒩 F ∧ ∀ m v, l m = v ↔ F (m, v) :=
    ⟨_, hl, fun _ _ ↦ Iff.rfl⟩
  have h1 : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ ∃ t : List Str, encode t = p.2.2 ∧
      (∀ i j : ℕ, i < j → j < t.length → t[i]? ≠ t[j]?) ∧
      (∀ s : Str, s ∈ t → F (p.2.1, s.length)) ∧
      ∃ L : ℕ, t.length ≤ 2 ^ L ∧ L ^ (p.1 + 1) ≤ Num.k p.2.1 ^ p.1 := by
    arith hA [hF, hpow, hk]
  refine h1.of_iff fun p ↦ exists_congr fun t ↦ and_congr_right fun _ ↦ and_congr ?_
    (and_congr (forall₂_congr fun _ _ ↦ (hFl _ _).symm.trans eq_comm) Iff.rfl)
  exact List.nodup_iff_getElem?_ne_getElem?.symm

section Values

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X z r : ZFSet.{u}} {L : ℕ → ℕ}

/-- The values of a function as natural numbers. -/
theorem exists_value (hz : z ∈ omegaFunsIn V) : ∃ f : ℕ → ℕ, ∀ i j : ℕ,
    ZFSet.pair (zfNat i) (zfNat j) ∈ z ↔ f i = j := by
  obtain ⟨-, hf⟩ := mem_omegaFunsIn.mp hz
  have hfn := isFunction_of_isFunc hf
  have h (i : ℕ) : ∃ j : ℕ, ZFSet.pair (zfNat i) (zfNat j) ∈ z := by
    obtain ⟨j, hj, -⟩ := hf.2 _ (zfNat_mem_omega i)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hf.1 hj)).2
    exact ⟨j, hj⟩
  choose f hf using h
  exact ⟨f, fun i j ↦ ⟨fun h ↦ zfNat_injective (hfn.2 _ _ _ (hf i) h), fun h ↦ h ▸ hf i⟩⟩

/-- The value at a number. -/
theorem apply_value {f : ℕ → ℕ} (hz : z ∈ omegaFunsIn V)
    (hf : ∀ i j : ℕ, ZFSet.pair (zfNat i) (zfNat j) ∈ z ↔ f i = j) (i : ℕ) :
    apply z (zfNat i) = zfNat (f i) :=
  apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hz).2) ((hf i _).mpr rfl)

variable {W : Set ZFSet.{u}} [TransitiveModel W] {θ N g : ZFSet.{u}}

/-- The values of a function in the submodel are arithmetical. -/
theorem ar_value (hm : ArithModel W θ N) (hr : r ∈ N) {f : ℕ → ℕ}
    (hf : ∀ i j : ℕ, ZFSet.pair (zfNat i) (zfNat j) ∈ r ↔ f i = j) :
    Ar (reals N) fun p : ℕ × ℕ ↦ f p.1 = p.2 := by
  have h𝒩 := hm.arithClosed
  have hne := hm.nonempty
  have h1 := ar_of_bdef hm (R := fun i j _ _ _ ↦ ZFSet.pair i j ∈ r) (by bdef hne)
  exact (h1.comp h𝒩 (f := fun p : ℕ × ℕ ↦ (p.1, p.2, 0, 0, 0)) (by arith h𝒩)).of_iff
    fun p ↦ hf _ _

/-- The lengths are arithmetical in the values. -/
theorem ar_len {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩)
    (h : Ar 𝒩 fun p : ℕ × ℕ ↦ L p.1 = p.2) : Ar 𝒩 fun p : ℕ × ℕ ↦ len L p.1 = p.2 := by
  obtain ⟨F, hF, hFL⟩ : ∃ F : ℕ × ℕ → Prop, Ar 𝒩 F ∧ ∀ m v, L m = v ↔ F (m, v) :=
    ⟨_, h, fun _ _ ↦ Iff.rfl⟩
  have hs : Primrec fun v : ℕ ↦ (v + 1) ^ 2 :=
    (Primrec.nat_mul.comp Primrec.succ Primrec.succ).of_eq fun v ↦ by rw [sq]
  have : Ar 𝒩 fun p : ℕ × ℕ ↦ ∃ v : ℕ, F (p.1, v) ∧ (v + 1) ^ 2 = p.2 := by arith h𝒩 [hF, hs]
  refine this.of_iff fun p ↦ ?_
  simp only [← hFL, exists_eq_left', len]

/-- **Points which avoid narrow slaloms escape predictors.** -/
theorem eventually_ne_of_covers (hX : IsNested V X) (hm : ArithModel W θ N) (hXN : X ∈ N)
    (hrN : r ∈ N) (hr : ∀ i j : ℕ, ZFSet.pair (zfNat i) (zfNat j) ∈ r ↔ L i = j) (hgN : g ∈ N)
    (hgf : g ∈ omegaFunsIn W) (hz : z ∈ X) (h : Covers (reals N) (len L) (pointOf z)) :
    ∀ᶠ m in atTop, ∀ v : ℕ, ZFSet.pair (zfNat (L m)) (zfNat v) ∈ z →
      ZFSet.pair (zfNat m) (zfNat v) ∉ g := by
  classical
  have h𝒩 := hm.arithClosed
  have hne := hm.nonempty
  have hω := hm.omega
  have hLA := ar_value hm hrN hr
  have hlA := ar_len h𝒩 hLA
  -- the initial segment predicted by `g`
  let B (m i j : ℕ) : Prop := ∃ y ∈ X, ZFSet.pair (zfNat.{u} i) (zfNat j) ∈ y ∧
    ∃ v ∈ ZFSet.omega, ZFSet.pair (zfNat m) v ∈ g ∧ ∃ k ∈ ZFSet.omega,
      ZFSet.pair (zfNat m) k ∈ r ∧ ZFSet.pair k v ∈ y
  have hB : Ar (reals N) fun p : ℕ × ℕ × ℕ ↦ B p.1 p.2.1 p.2.2 := by
    have h1 := ar_of_bdef hm (R := fun m i j _ _ ↦ ∃ y ∈ X, ZFSet.pair i j ∈ y ∧
      ∃ v ∈ ZFSet.omega, ZFSet.pair m v ∈ g ∧ ∃ k ∈ ZFSet.omega,
        ZFSet.pair m k ∈ r ∧ ZFSet.pair k v ∈ y) (by bdef hne)
    exact h1.comp h𝒩 (f := fun p : ℕ × ℕ × ℕ ↦ (p.1, p.2.1, p.2.2, 0, 0)) (by arith h𝒩)
  let S (m : ℕ) : Set Str := {s | s.length = len L m ∧ ∀ (i : ℕ) (b : Bool), s[i]? = some b →
    (b = true ↔ B m i.unpair.1 i.unpair.2)}
  have hS : Ar (reals N) fun p : ℕ × Str ↦ p.2 ∈ S p.1 := by
    obtain ⟨F, hF, hFl⟩ : ∃ F : ℕ × ℕ → Prop, Ar (reals N) F ∧ ∀ m v, len L m = v ↔ F (m, v) :=
      ⟨_, hlA, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨F', hF', hFB⟩ : ∃ F : ℕ × ℕ × ℕ → Prop, Ar (reals N) F ∧
      ∀ m i j, B m i j ↔ F (m, i, j) := ⟨_, hB, fun _ _ _ ↦ Iff.rfl⟩
    have : Ar (reals N) fun p : ℕ × Str ↦ F (p.1, p.2.length) ∧ ∀ (i : ℕ) (b : Bool),
        p.2[i]? = some b → ((b = true → F' (p.1, i.unpair.1, i.unpair.2)) ∧
          (F' (p.1, i.unpair.1, i.unpair.2) → b = true)) := by
      arith h𝒩 [hF, hF', Primrec.unpair]
    refine this.of_iff fun p ↦ and_congr ((hFl _ _).symm.trans eq_comm) ?_
    refine forall₂_congr fun i b ↦ imp_congr_right fun _ ↦ ?_
    rw [← hFB]
    exact iff_def.symm
  have hSs (m : ℕ) : (S m).Subsingleton := fun s hs t ht ↦ List.ext_getElem? fun i ↦ by
    rcases Nat.lt_or_ge i (len L m) with hi | hi
    · have h1 : i < s.length := hs.1 ▸ hi
      have h2 : i < t.length := ht.1 ▸ hi
      have h3 := hs.2 i s[i] (List.getElem?_eq_getElem h1)
      have h4 := ht.2 i t[i] (List.getElem?_eq_getElem h2)
      rw [List.getElem?_eq_getElem h1, List.getElem?_eq_getElem h2, Bool.eq_iff_iff.mpr
        (h3.trans h4.symm)]
    · rw [List.getElem?_eq_none (by rw [hs.1]; exact hi),
        List.getElem?_eq_none (by rw [ht.1]; exact hi)]
  have hav := h.avoid h𝒩 (ar_isTest_of h𝒩 hlA) hS (f := fun _ ↦ 1)
    ((narrow_two_pow 0).mono (.of_forall fun m ↦ by simp)) (fun m s hs ↦ hs.1)
    (.of_forall fun m ↦ by exact_mod_cast Set.encard_le_one_iff_subsingleton.mpr (hSs m))
  filter_upwards [hav] with m hm v hv hg
  refine hm ⟨by simp, fun i b hb ↦ ?_⟩
  have hi : i < len L m := by
    by_contra hc
    rw [List.getElem?_eq_none (by simpa using hc)] at hb
    cases hb
  have hbe : b = pointOf z i := by
    rw [seg, List.getElem?_map, List.getElem?_range hi] at hb
    simpa using hb.symm
  rw [hbe, pointOf, decide_eq_true_iff]
  have hLm := (hr m (L m)).mpr rfl
  refine ⟨fun h ↦ ⟨z, hz, h, _, zfNat_mem_omega v, hg, _, zfNat_mem_omega _, hLm, hv⟩, ?_⟩
  rintro ⟨y, hy, hij, v', -, hg', k, hk, hk', hvy⟩
  obtain rfl := (isFunction_of_isFunc (mem_omegaFunsIn.mp hgf).2).2 _ _ _ hg hg'
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain rfl := (hr _ _).mp hk'
  have hzf := isFunction_of_isFunc (mem_omegaFunsIn.mp (hX.sub hz)).2
  have hyf := isFunction_of_isFunc (mem_omegaFunsIn.mp (hX.sub hy)).2
  have h1 := hX.nested z hz y hy _ (zfNat_mem_omega i.unpair.1) _ (zfNat_mem_omega (L m))
    (zfNat_subset_iff.mpr (unpair_le hi))
    ((apply_eq_of_mem hzf hv).trans (apply_eq_of_mem hyf hvy).symm)
  rw [apply_eq_of_mem hyf hij] at h1
  rw [← h1]
  exact pair_apply_mem hzf (by
    rw [dom_eq_of_isFunc (mem_omegaFunsIn.mp (hX.sub hz)).2]
    exact zfNat_mem_omega _)

end Values

end TopologyByExample.Forcing.MeasuredModel
