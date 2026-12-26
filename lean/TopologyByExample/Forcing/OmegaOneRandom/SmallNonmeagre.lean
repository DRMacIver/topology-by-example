/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OmegaOneRandom.SmallFamily
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Strings
import TopologyByExample.Forcing.Proper.CountableWitnesses
import TopologyByExample.Forcing.ProperPreservation.Decided
import all TopologyByExample.Forcing.PartitionTight.Strings
import all TopologyByExample.Forcing.RandomGuess.Uniformity
import all TopologyByExample.Forcing.OmegaOneRandom.SmallFamily
import TopologyByExample.Forcing.Internal.Naturals

/-!
# Small families which are not meagre

A set of natural numbers is identified with a point of the Cantor space. A dense code is a set of
natural numbers which codes a sequence of dense sets of finite binary strings. The uniformity number
of the ideal of meagre sets is `ℵ₁` in a transitive model if and only if some small family of points
has for each dense code of the model a member which meets all the dense sets of the sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OmegaOneRandom

open TransitiveModel PartitionForcing PartitionTight CreatureQSet Encodable

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {𝒜 ℬ : Set (Set ℕ)}

open Classical in
/-- The point of the Cantor space given by a set of natural numbers. -/
@[expose] noncomputable def pt (S : Set ℕ) (i : ℕ) : Bool := decide (i ∈ S)

@[simp] theorem pt_eq_true {S : Set ℕ} {i : ℕ} : pt S i = true ↔ i ∈ S := by simp [pt]

/-- The set codes a sequence of dense sets of strings. -/
@[expose] def DenseCode (D : Set ℕ) : Prop :=
  ∀ (k : ℕ) (s : Str), ∃ t : Str, s <+: t ∧ Nat.pair k (encode t) ∈ D

/-- The point given by `S` has for each `k` an initial segment in the set with index `k`. -/
@[expose] def MeetsAll (S D : Set ℕ) : Prop :=
  ∀ k, ∃ l, Nat.pair k (encode (seg (pt S) l)) ∈ D

/-- Initial segments of the point given by a set. -/
theorem seg_pt_iff {S : Set ℕ} {s : Str} :
    seg (pt S) s.length = s ↔ ∀ (i : ℕ) (b : Bool), s[i]? = some b → (i ∈ S ↔ b = true) := by
  constructor
  · intro h i b hb
    rw [← h] at hb
    obtain ⟨hi, hb⟩ := List.getElem?_eq_some_iff.mp hb
    rw [← hb]
    simp [seg]
  · refine fun hs ↦ List.ext_getElem (by simp) fun i h1 h2 ↦ ?_
    have h3 : pt S i = s[i] := Bool.eq_iff_iff.mpr
      (pt_eq_true.trans (hs i _ (List.getElem?_eq_getElem h2)))
    simp [seg, h3]

/-- **Images** of two small families under an arithmetical operation are small. -/
theorem smallIn_image₂ (h𝒜 : SmallIn V 𝒜) (hℬ : SmallIn V ℬ) {φ : Set ℕ → Set ℕ → Set ℕ}
    (hφ : UAr V fun S U (n : ℕ) ↦ n ∈ φ S U) :
    SmallIn V {T | ∃ S ∈ 𝒜, ∃ U ∈ ℬ, φ S U = T} := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := powersetIn_mem hω
  have h1V : aleph1In V ∈ V := aleph1In_mem
  obtain ⟨P, hPd, hPφ⟩ := hφ
  obtain ⟨D, hD, hDi, hDω, hA⟩ := id h𝒜
  obtain ⟨D', hD', hDi', hDω', hA'⟩ := id hℬ
  let R (y z : ZFSet.{u}) : Prop := ∃ x ∈ D, ∃ x' ∈ D', z = ZFSet.pair x x' ∧
    ∀ n ∈ ZFSet.omega.{u}, (n ∈ y ↔ P x x' n)
  have hR : Definable2 V R := by unfold R; zfdef [hPd]
  have hRφ {S U T : Set ℕ} (hS : S ∈ 𝒜) (hU : U ∈ ℬ) :
      (∀ n ∈ ZFSet.omega.{u}, (n ∈ natSet T ↔ P (natSet S) (natSet U) n)) ↔ φ S U = T := by
    have h1 (n : ℕ) : P (natSet S) (natSet U) (zfNat n) ↔ n ∈ φ S U :=
      (hPφ S U (h𝒜.mem hS) (hℬ.mem hU) n).trans (by simp)
    constructor
    · intro hR
      ext n
      rw [← h1, ← hR _ (zfNat_mem_omega n), zfNat_mem_natSet]
    · rintro rfl n hn
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [h1, zfNat_mem_natSet]
  have hin {S U : Set ℕ} (hS : S ∈ 𝒜) (hU : U ∈ ℬ) : φ S U ∈ reals V := by
    have h1 := UAr.ar ⟨P, hPd, hPφ⟩ (h𝒜.mem hS) (hℬ.mem hU)
    unfold Ar at h1
    simpa using h1
  let E := ZFSet.sep (fun y ↦ ∃ z ∈ ZFSet.prod D D', R y z) (powersetIn V ZFSet.omega)
  have hDD := prod_mem hD hD'
  have hE : E ∈ V := sep_mem_of_definable (by zfdef [hR]) hP
  have hEm (T : Set ℕ) : natSet T ∈ E ↔ ∃ S ∈ 𝒜, ∃ U ∈ ℬ, φ S U = T := by
    rw [ZFSet.mem_sep, mem_powersetIn hω]
    constructor
    · rintro ⟨-, -, -, x, hx, x', hx', -, hR⟩
      obtain ⟨S, rfl⟩ := exists_natSet ((mem_powersetIn hω).mp (hDω hx)).2
      obtain ⟨U, rfl⟩ := exists_natSet ((mem_powersetIn hω).mp (hDω' hx')).2
      exact ⟨S, (hA S).mp hx, U, (hA' U).mp hx',
        (hRφ ((hA S).mp hx) ((hA' U).mp hx')).mp hR⟩
    · rintro ⟨S, hS, U, hU, rfl⟩
      have h1 := (hA S).mpr hS
      have h2 := (hA' U).mpr hU
      exact ⟨⟨hin hS hU, natSet_subset _⟩, _, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, _, h1, _, h2, rfl,
        (hRφ hS hU).mpr rfl⟩
  have h11 : HasInjectionIn V (ZFSet.prod (aleph1In V) (aleph1In V)) (aleph1In V) :=
    hasInjectionIn_card_prod_self h1V isCardinalIn_aleph1In omega_subset_aleph1In
  refine ⟨E, hE, hasInjectionIn_trans hE hDD h1V
    (ProperPreservation.hasInjectionIn_of_determined hE hDD hR
      (fun y hy ↦ (ZFSet.mem_sep.mp hy).2) fun y hy y' hy' z hz h1 h2 ↦ ?_)
    (hasInjectionIn_trans hDD (prod_mem h1V h1V) h1V
      (hasInjectionIn_prod_map hD hD' h1V h1V hDi hDi') h11), ZFSet.sep_subset, hEm⟩
  obtain ⟨x, hx, x', hx', rfl, h1⟩ := h1
  obtain ⟨_, -, _, -, he, h2⟩ := h2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hyω := ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp hy).1).2
  have hyω' := ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp hy').1).2
  ext n
  exact ⟨fun h ↦ (h2 n (hyω h)).mpr ((h1 n (hyω h)).mp h),
    fun h ↦ (h1 n (hyω' h)).mpr ((h2 n (hyω' h)).mp h)⟩

/-- The value one in a member of the Cantor space decides the values. -/
private theorem pair_bit_iff {x : ZFSet.{u}} (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x) {S : Set ℕ}
    (hS : ∀ n : ℕ, n ∈ S ↔ ZFSet.pair (zfNat n) (bit true) ∈ x) {n : ℕ} {b : Bool} :
    ZFSet.pair (zfNat n) (bit b) ∈ x ↔ (n ∈ S ↔ b = true) := by
  have hf := isFunction_of_isFunc hx
  rw [hS]
  cases b with
  | true => simp
  | false =>
    have hne : bit.{u} true ≠ bit false := fun h ↦ by simpa using zfNat_injective h
    simp only [Bool.false_eq_true, iff_false]
    constructor
    · exact fun h h' ↦ hne (hf.2 _ _ _ h' h)
    · intro h
      obtain ⟨c, hc, -⟩ := hx.2 _ (zfNat_mem_omega n)
      obtain ⟨b, rfl⟩ := exists_bit (ZFSet.pair_mem_prod.mp (hx.1 hc)).2
      cases b with
      | false => exact hc
      | true => exact (h hc).elim

private theorem toSet_subset_iff {x : ZFSet.{u}} (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x)
    {S : Set ℕ} (hS : ∀ n : ℕ, n ∈ S ↔ ZFSet.pair (zfNat n) (bit true) ∈ x) {s : Str} :
    toSet s ⊆ x ↔ seg (pt S) s.length = s := by
  rw [seg_pt_iff]
  constructor
  · exact fun h i b hb ↦ (pair_bit_iff hx hS).mp (h (pair_mem_toSet.mpr hb))
  · intro h z hz
    obtain ⟨i, hi, c, hc, rfl⟩ := ZFSet.mem_prod.mp ((isFunc_toSet s).1 hz)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hi)
    obtain ⟨b, rfl⟩ := exists_bit hc
    exact (pair_bit_iff hx hS).mpr (h i b (pair_mem_toSet.mp hz))

/-- **From a set which is not meagre** we obtain a small family which meets all dense codes. -/
theorem exists_small_of_meagreUniformity (h : MeagreUniformityEqAleph1In V) :
    ∃ 𝒜, SmallIn V 𝒜 ∧ ∀ D ∈ reals V, DenseCode D → ∃ S ∈ 𝒜, MeetsAll S D := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := powersetIn_mem hω
  have hB := rndBinSeqs_mem (M := V)
  have h1 : bit.{u} true ∈ V := trans hω (zfNat_mem_omega _)
  obtain ⟨X, hX, hXi, hXs, hXn⟩ := h
  let R (y x : ZFSet.{u}) : Prop := ∀ n ∈ ZFSet.omega.{u}, (n ∈ y ↔ ZFSet.pair n (bit true) ∈ x)
  have hR : Definable2 V R := by unfold R; zfdef
  have hRS (S : Set ℕ) (x : ZFSet.{u}) : R (natSet S) x ↔
      ∀ n : ℕ, n ∈ S ↔ ZFSet.pair (zfNat n) (bit true) ∈ x := by
    constructor
    · exact fun h n ↦ zfNat_mem_natSet.symm.trans (h _ (zfNat_mem_omega n))
    · intro h n hn
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact zfNat_mem_natSet.trans (h n)
  let E := ZFSet.sep (fun y ↦ ∃ x ∈ X, R y x) (powersetIn V ZFSet.omega)
  have hE : E ∈ V := sep_mem_of_definable (by zfdef [hR]) hP
  refine ⟨{S | natSet S ∈ E}, ⟨E, hE, hasInjectionIn_trans hE hX aleph1In_mem
    (ProperPreservation.hasInjectionIn_of_determined hE hX hR (fun y hy ↦ (ZFSet.mem_sep.mp hy).2)
      fun y hy y' hy' x hx h1 h2 ↦ ?_) hXi, ZFSet.sep_subset, fun _ ↦ Iff.rfl⟩, fun D hD hDd ↦ ?_⟩
  · have hyω := ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp hy).1).2
    have hyω' := ((mem_powersetIn hω).mp (ZFSet.mem_sep.mp hy').1).2
    ext n
    exact ⟨fun h ↦ (h2 n (hyω h)).mpr ((h1 n (hyω h)).mp h),
      fun h ↦ (h1 n (hyω' h)).mpr ((h2 n (hyω' h)).mp h)⟩
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  obtain ⟨K, hK, hKs⟩ := exists_coding (W := V)
  have hD' : natSet.{u} D ∈ V := hD
  let Q (n s : ZFSet.{u}) : Prop := ∃ j ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
    ZFSet.pair s j ∈ K ∧ ZFSet.pair (ZFSet.pair n j) m ∈ φ ∧ m ∈ natSet D
  have hQ : Definable2 V Q := by unfold Q; zfdef
  have hQs (n : ℕ) (s : Str) : Q (zfNat n) (toSet s) ↔ Nat.pair n (encode s) ∈ D := by
    simp only [Q, exists_mem_omega, hKs, hp, zfNat_mem_natSet]
    exact ⟨by rintro ⟨_, _, rfl, rfl, h⟩; exact h, fun h ↦ ⟨_, _, rfl, rfl, h⟩⟩
  obtain ⟨f, hf, hfn, hfQ⟩ := exists_selector_of_definable hω (powersetIn_mem hB)
    (P := fun n T ↦ ∀ t ∈ rndBinSeqs.{u}, t ∈ T ↔ ¬ Q n t) (by zfdef [hQ]) fun n hn ↦ by
    have hnV := trans hω hn
    exact ⟨ZFSet.sep (fun t ↦ ¬ Q n t) rndBinSeqs, (mem_powersetIn hB).mpr
      ⟨sep_mem_of_definable (by zfdef [hQ]) hB, ZFSet.sep_subset⟩,
      fun t ht ↦ by rw [ZFSet.mem_sep]; exact and_iff_right ht⟩
  have hfun := isFunction_of_isFunc hfn
  obtain ⟨x, hx, hxT⟩ := hXn (ran f) (ran_mem hf)
    (countable_ran_of_isFunction hf hfun ((dom_eq_of_isFunc hfn).symm ▸ isCountableIn_omega))
    fun T hT ↦ by
      obtain ⟨n, hnT⟩ := mem_ran.mp hT
      obtain ⟨hn, hTB⟩ := ZFSet.pair_mem_prod.mp (hfn.1 hnT)
      have hr := hfQ n hn
      rw [apply_eq_of_mem hfun hnT] at hr
      refine ⟨((mem_powersetIn hB).mp hTB).2, fun s hs ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨s, rfl⟩ := exists_toSet hs
      obtain ⟨t, hst, ht⟩ := hDd n s
      exact ⟨_, toSet_mem t, toSet_subset.mpr hst, fun h ↦
        (hr _ (toSet_mem t)).mp h ((hQs n t).mpr ht)⟩
  obtain ⟨hxV, hxf⟩ := mem_cantorRealsIn.mp (hXs hx)
  let S : Set ℕ := {n | ZFSet.pair (zfNat n) (bit true) ∈ x}
  have hSV : S ∈ reals V := mem_reals (P := fun n ↦ ZFSet.pair n (bit true) ∈ x) (by zfdef)
    fun _ ↦ Iff.rfl
  refine ⟨S, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hω).mpr ⟨hSV, natSet_subset S⟩, x, hx,
    (hRS S x).mpr fun _ ↦ Iff.rfl⟩, fun k ↦ ?_⟩
  have hk := zfNat_mem_omega.{u} k
  have h2 := hxT _ (mem_ran.mpr ⟨_, pair_apply_mem hfun ((dom_eq_of_isFunc hfn).symm ▸ hk)⟩)
  unfold InTreeBody at h2
  push Not at h2
  obtain ⟨s, hs, hsx, hsT⟩ := h2
  obtain ⟨s, rfl⟩ := exists_toSet hs
  rw [hfQ _ hk _ hs, not_not, hQs] at hsT
  exact ⟨s.length, by rwa [(toSet_subset_iff hxf fun _ ↦ Iff.rfl).mp hsx]⟩

/-- **The uniformity number.** If each dense code in the model is met by a member of a small family,
the uniformity number is `ℵ₁`. -/
theorem meagreUniformityEqAleph1In_of_small (h𝒜 : SmallIn V 𝒜)
    (h : ∀ D ∈ reals V, DenseCode D → ∃ S ∈ 𝒜, MeetsAll S D) : MeagreUniformityEqAleph1In V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hB := rndBinSeqs_mem (M := V)
  have hC := cantorRealsIn_mem (M := V)
  have h1 : bit.{u} true ∈ V := trans hω (zfNat_mem_omega _)
  obtain ⟨A, hA, hAi, hAω, hAS⟩ := id h𝒜
  let R (x y : ZFSet.{u}) : Prop := ∀ n ∈ ZFSet.omega.{u}, (n ∈ y ↔ ZFSet.pair n (bit true) ∈ x)
  have hR : Definable2 V R := by unfold R; zfdef
  let X := ZFSet.sep (fun x ↦ ∃ y ∈ A, R x y) (cantorRealsIn V)
  have hX : X ∈ V := sep_mem_of_definable (by zfdef [hR]) hC
  refine ⟨X, hX, hasInjectionIn_trans hX hA aleph1In_mem
    (ProperPreservation.hasInjectionIn_of_determined hX hA hR (fun x hx ↦ (ZFSet.mem_sep.mp hx).2)
      fun x hx x' hx' y hy h1 h2 ↦ ?_) hAi, ZFSet.sep_subset, fun ℱ hℱ ⟨g, hg, hgi⟩ hT ↦ ?_⟩
  · have hf := (mem_cantorRealsIn.mp (ZFSet.mem_sep.mp hx).1).2
    have hf' := (mem_cantorRealsIn.mp (ZFSet.mem_sep.mp hx').1).2
    let S : Set ℕ := {n | zfNat.{u} n ∈ y}
    have h3 (n : ℕ) : n ∈ S ↔ ZFSet.pair (zfNat n) (bit true) ∈ x := h1 _ (zfNat_mem_omega n)
    have h4 (n : ℕ) : n ∈ S ↔ ZFSet.pair (zfNat n) (bit true) ∈ x' := h2 _ (zfNat_mem_omega n)
    have key {x x' : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega (zfNat 2) x)
        (hf' : ZFSet.IsFunc ZFSet.omega (zfNat 2) x')
        (h3 : ∀ n : ℕ, n ∈ S ↔ ZFSet.pair (zfNat n) (bit true) ∈ x)
        (h4 : ∀ n : ℕ, n ∈ S ↔ ZFSet.pair (zfNat n) (bit true) ∈ x') : x ⊆ x' := by
      intro z hz
      obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨b, rfl⟩ := exists_bit hb
      exact (pair_bit_iff hf' h4).mpr ((pair_bit_iff hf h3).mp hz)
    exact subset_antisymm (key hf hf' h3 h4) (key hf' hf h4 h3)
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  obtain ⟨K, hK, hKs⟩ := exists_coding (W := V)
  let D : Set ℕ := {m | ∃ (k : ℕ) (s : Str), m = Nat.pair k (encode s) ∧
    ∀ T ∈ ℱ, ZFSet.pair T (zfNat k) ∈ g → toSet s ∉ T}
  have hD : D ∈ reals V := by
    refine mem_reals (P := fun m ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair k j) m ∈ φ ∧ ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair s j ∈ K ∧
        ∀ T ∈ ℱ, ZFSet.pair T k ∈ g → s ∉ T) (by zfdef) fun m ↦ ?_
    simp only [exists_mem_omega, hp]
    constructor
    · rintro ⟨k, j, rfl, _, hs, hsj, h⟩
      obtain ⟨s, rfl⟩ := exists_toSet hs
      exact ⟨k, s, by rw [(hKs s j).mp hsj], h⟩
    · rintro ⟨k, s, rfl, h⟩
      exact ⟨k, _, rfl, _, toSet_mem s, (hKs s _).mpr rfl, h⟩
  obtain ⟨S, hS, hSD⟩ := h D hD fun k s ↦ by
    by_cases hk : ∃ T ∈ ℱ, ZFSet.pair T (zfNat k) ∈ g
    · obtain ⟨T, hTF, hTk⟩ := hk
      obtain ⟨t, ht, hst, htT⟩ := (hT T hTF).2 _ (toSet_mem s)
      obtain ⟨t, rfl⟩ := exists_toSet ht
      refine ⟨t, toSet_subset.mp hst, k, t, rfl, fun T' hT' h' ↦ ?_⟩
      rwa [hgi.2 T' hT' T hTF _ (zfNat_mem_omega k) h' hTk]
    · exact ⟨s, List.prefix_refl s, k, s, rfl, fun T hT h ↦ (hk ⟨T, hT, h⟩).elim⟩
  obtain ⟨x, hx, hxs⟩ := RandomGuess.exists_point (V := V) (x := pt S) (by
    simp only [pt_eq_true]
    have := h𝒜.mem hS
    unfold Ar
    simpa using this)
  have hxf := (mem_cantorRealsIn.mp hx).2
  have hxS (n : ℕ) : n ∈ S ↔ ZFSet.pair (zfNat n) (bit true) ∈ x := by
    have h2 : ZFSet.pair (zfNat n) (bit (pt S n)) ∈ x :=
      (hxs (seg (pt S) (n + 1))).mpr (by simp) (pair_mem_toSet.mpr (by simp [seg]))
    constructor
    · intro hn
      rwa [pt_eq_true.mpr hn] at h2
    · intro hn
      have h3 := (isFunction_of_isFunc hxf).2 _ _ _ hn h2
      exact pt_eq_true.mp (encode_injective (zfNat_injective h3)).symm
  refine ⟨x, ZFSet.mem_sep.mpr ⟨hx, _, (hAS S).mpr hS, fun n hn ↦ ?_⟩, fun T hTF hxT ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact zfNat_mem_natSet.trans (hxS n)
  · obtain ⟨k, hk, -⟩ := hgi.1.2 T hTF
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgi.1.1 hk)).2
    obtain ⟨l, k', s, he, h⟩ := hSD k
    obtain ⟨rfl, he'⟩ := Nat.pair_eq_pair.mp he
    obtain rfl := encode_injective he'
    exact h T hTF hk (hxT _ (toSet_mem _) ((hxs _).mpr (by simp)))

end TopologyByExample.Forcing.OmegaOneRandom
