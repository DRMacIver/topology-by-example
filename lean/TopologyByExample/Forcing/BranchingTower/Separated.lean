/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Fusion
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Order.Filter.Finite

/-!
# Separated rows

The rows of `A` are separated by the countably many sets given by `P` if each row is almost
contained in some member of `P` which is disjoint from a given finite set of other rows. This holds
if the rows are subsets of different branches of a tree and `P` lists its cones.

Let `P` belong to a countable elementary submodel `N`, and let `Y` be a set of indices. For
countably many rows we find a sequence of sets in `N` which eventually have the values of the
characteristic function of `Y` on each of the rows, except at finitely many places not depending on
the member of the sequence. Neither the rows nor `Y` have to belong to `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel PartitionForcing PPointLimit BoundedQSet

/-- Each row of `A` is almost contained in a row of `P` which is disjoint from given finitely many
other rows of `A`. -/
def Separated (I A P : ZFSet.{u}) : Prop :=
  ∀ l ∈ I, ∀ L : Set ZFSet.{u}, L.Finite → (∀ i ∈ L, i ∈ I ∧ i ≠ l) →
    ∃ n ∈ ZFSet.omega.{u}, (Ev fun k ↦ ZFSet.pair l k ∈ A → ZFSet.pair n k ∈ P) ∧
      ∀ i ∈ L, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ A → ZFSet.pair n k ∉ P

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y P θ N ν : ZFSet.{u}}

/-- The section of `P` at `n`. -/
def sec (P n : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun k ↦ ZFSet.pair n k ∈ P) ZFSet.omega

/-- An elementary submodel is closed under the Boolean operations used here. -/
private theorem step_mem (hm : Model V θ N) {a b : ZFSet.{u}} (ha : a ∈ N) (hb : b ∈ N) :
    ZFSet.sep (fun k ↦ k ∈ a ∨ k ∈ b) ZFSet.omega ∈ N ∧
      ZFSet.sep (fun k ↦ k ∈ a ∧ k ∉ b) ZFSet.omega ∈ N := by
  have hωN := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, ha⟩
  have hl : ∀ x ∈ [a, b], x ∈ N := by simp [ha, hb]
  exact ⟨elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hωN
      ((PureDelta0.mem 0 1).or (PureDelta0.mem 0 2)) _ hl fun _ _ ↦ Iff.rfl,
    elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hωN
      ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 2).not) _ hl fun _ _ ↦ Iff.rfl⟩

/-- The members of a section. -/
theorem mem_sec {n k : ZFSet.{u}} : k ∈ sec P n ↔ k ∈ ZFSet.omega ∧ ZFSet.pair n k ∈ P :=
  ZFSet.mem_sep

/-- The guess for the indices with number less than `a`: the number `k` belongs to it if, for the
last index `l` in the enumeration `h` such that the set chosen for `l` by `s` contains `k`, we have
`l ∈ Y`. -/
def guess (P Y j h s a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun k ↦ ∃ l ∈ j, l ∈ Y ∧ ∃ c ∈ a, ZFSet.pair l c ∈ h ∧
    (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair l n ∈ s ∧ ZFSet.pair n k ∈ P) ∧
      ∀ l' ∈ j, ∀ c' ∈ a, ZFSet.pair l' c' ∈ h → c ∈ c' →
        ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair l' n ∈ s → ZFSet.pair n k ∉ P) ZFSet.omega

/-- The guesses belong to the submodel. -/
private theorem guess_mem (hm : Model V θ N) (hPN : P ∈ N) {j h s : ZFSet.{u}}
    (hh : ZFSet.IsFunc j ZFSet.omega h)
    (hinj : ∀ i ∈ j, ∀ i' ∈ j, ∀ c, ZFSet.pair i c ∈ h → ZFSet.pair i' c ∈ h → i = i')
    (hs : ZFSet.IsFunc j ZFSet.omega s) (a : ℕ) : guess P Y j h s (zfNat a) ∈ N := by
  have hωN := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
  have hnN {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : n ∈ N := elemSubmodel_omega_subset hm.mem
    hm.regular hm.omega hm.elem.2.2 ⟨P, hPN⟩ hn
  have hun {l c c'} (h₁ : ZFSet.pair l c ∈ h) (h₂ : ZFSet.pair l c' ∈ h) : c = c' :=
    (isFunction_of_isFunc hh).2 _ _ _ h₁ h₂
  have hus {l c c'} (h₁ : ZFSet.pair l c ∈ s) (h₂ : ZFSet.pair l c' ∈ s) : c = c' :=
    (isFunction_of_isFunc hs).2 _ _ _ h₁ h₂
  induction a with
  | zero =>
    have h0 : guess P Y j h s (zfNat 0) = ∅ := by
      refine (ZFSet.eq_empty _).mpr fun k hk ↦ ?_
      obtain ⟨-, l, -, -, c, hc, -⟩ := ZFSet.mem_sep.mp hk
      exact ZFSet.notMem_empty c hc
    exact h0 ▸ hnN ZFSet.omega_zero
  | succ a ih =>
    have hc {c : ZFSet.{u}} : c ∈ zfNat.{u} (a + 1) ↔ c = zfNat a ∨ c ∈ zfNat.{u} a :=
      ZFSet.mem_insert_iff
    have hlt {c : ZFSet.{u}} (h : c ∈ zfNat.{u} a) : zfNat a ∉ c := by
      obtain ⟨c, hc, rfl⟩ := mem_zfNat_nat_iff.mp h
      exact fun h ↦ absurd (zfNat_mem_iff.mp h) (by omega)
    by_cases hex : ∃ l ∈ j, ZFSet.pair l (zfNat a) ∈ h
    · obtain ⟨l, hl, hla⟩ := hex
      obtain ⟨n, hn, hln⟩ : ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair l n ∈ s :=
        ⟨_, apply_mem_codomain hs hl, pair_apply_mem (isFunction_of_isFunc hs)
          ((dom_eq_of_isFunc hs).symm ▸ hl)⟩
      have hsec : sec P n ∈ N := hm.section_mem hωN hPN (hnN hn)
      have hd := (step_mem hm ih hsec).2
      have hold {k} (hk : k ∈ ZFSet.omega) (hkn : ZFSet.pair n k ∉ P) :
          k ∈ guess P Y j h s (zfNat (a + 1)) ↔ k ∈ guess P Y j h s (zfNat a) := by
        constructor
        · intro h'
          obtain ⟨-, i, hi, hiY, c, hca, hic, ⟨n', hn', hin, hkP⟩, hlast⟩ := ZFSet.mem_sep.mp h'
          rcases hc.mp hca with rfl | hca
          · obtain rfl := hinj i hi l hl _ hic hla
            exact (hkn (hus hln hin ▸ hkP)).elim
          · exact ZFSet.mem_sep.mpr ⟨hk, i, hi, hiY, c, hca, hic, ⟨n', hn', hin, hkP⟩,
              fun l' hl' c' hc' ↦ hlast l' hl' c' (hc.mpr (.inr hc'))⟩
        · intro h'
          obtain ⟨-, i, hi, hiY, c, hca, hic, hin, hlast⟩ := ZFSet.mem_sep.mp h'
          refine ZFSet.mem_sep.mpr ⟨hk, i, hi, hiY, c, hc.mpr (.inr hca), hic, hin,
            fun l' hl' c' hc' h₁ h₂ n' hn' h₃ ↦ ?_⟩
          rcases hc.mp hc' with rfl | hc'
          · obtain rfl := hinj l' hl' l hl _ h₁ hla
            exact hus hln h₃ ▸ hkn
          · exact hlast l' hl' c' hc' h₁ h₂ n' hn' h₃
      have hnew {k} (hk : k ∈ ZFSet.omega) (hkn : ZFSet.pair n k ∈ P) :
          k ∈ guess P Y j h s (zfNat (a + 1)) ↔ l ∈ Y := by
        constructor
        · intro h'
          obtain ⟨-, i, hi, hiY, c, hca, hic, -, hlast⟩ := ZFSet.mem_sep.mp h'
          rcases hc.mp hca with rfl | hca
          · exact hinj i hi l hl _ hic hla ▸ hiY
          · exact (hlast l hl _ (hc.mpr (.inl rfl)) hla hca n hn hln hkn).elim
        · refine fun hY ↦ ZFSet.mem_sep.mpr ⟨hk, l, hl, hY, _, hc.mpr (.inl rfl), hla,
            ⟨n, hn, hln, hkn⟩, fun l' _ c' hc' _ h₂ ↦ ?_⟩
          rcases hc.mp hc' with rfl | hc'
          · exact (ZFSet.mem_irrefl _ h₂).elim
          · exact (hlt hc' h₂).elim
      by_cases hY : l ∈ Y
      · convert (step_mem hm hd hsec).1 using 1
        ext k
        constructor
        · intro h'
          have hk := (ZFSet.mem_sep.mp h').1
          by_cases hkn : ZFSet.pair n k ∈ P
          · exact ZFSet.mem_sep.mpr ⟨hk, .inr (mem_sec.mpr ⟨hk, hkn⟩)⟩
          · exact ZFSet.mem_sep.mpr ⟨hk, .inl (ZFSet.mem_sep.mpr ⟨hk, (hold hk hkn).mp h',
              fun h ↦ hkn (mem_sec.mp h).2⟩)⟩
        · intro h'
          obtain ⟨hk, h' | h'⟩ := ZFSet.mem_sep.mp h'
          · obtain ⟨-, h₁, h₂⟩ := ZFSet.mem_sep.mp h'
            exact (hold hk fun h ↦ h₂ (mem_sec.mpr ⟨hk, h⟩)).mpr h₁
          · exact (hnew hk (mem_sec.mp h').2).mpr hY
      · convert hd using 1
        ext k
        constructor
        · intro h'
          have hk := (ZFSet.mem_sep.mp h').1
          have hkn : ZFSet.pair n k ∉ P := fun h ↦ hY ((hnew hk h).mp h')
          exact ZFSet.mem_sep.mpr ⟨hk, (hold hk hkn).mp h', fun h ↦ hkn (mem_sec.mp h).2⟩
        · intro h'
          obtain ⟨hk, h₁, h₂⟩ := ZFSet.mem_sep.mp h'
          exact (hold hk fun h ↦ h₂ (mem_sec.mpr ⟨hk, h⟩)).mpr h₁
    · convert ih using 1
      ext k
      constructor
      · intro h'
        obtain ⟨hk, i, hi, hiY, c, hca, hic, hin, hlast⟩ := ZFSet.mem_sep.mp h'
        rcases hc.mp hca with rfl | hca
        · exact (hex ⟨i, hi, hic⟩).elim
        · exact ZFSet.mem_sep.mpr ⟨hk, i, hi, hiY, c, hca, hic, hin,
            fun l' hl' c' hc' ↦ hlast l' hl' c' (hc.mpr (.inr hc'))⟩
      · intro h'
        obtain ⟨hk, i, hi, hiY, c, hca, hic, hin, hlast⟩ := ZFSet.mem_sep.mp h'
        refine ZFSet.mem_sep.mpr ⟨hk, i, hi, hiY, c, hc.mpr (.inr hca), hic, hin,
          fun l' hl' c' hc' h₁ ↦ ?_⟩
        rcases hc.mp hc' with rfl | hc'
        · exact (hex ⟨l', hl', h₁⟩).elim
        · exact hlast l' hl' c' hc' h₁

/-- **Guesses in the submodel.** For a countable set of rows there is a sequence of sets of the
submodel, whose members have the values given by `Y` on each row, from some place in the sequence
and some place on the row on. The numbers of the sets in a given enumeration grow slowly. -/
theorem exists_guesses (S : Setting V B A e Y) (hP : P ∈ V)
    (hsep : Separated (aleph1In V) A P) (hm : Model V θ N) (hPN : P ∈ N)
    (hνV : ν ∈ V) (hν : IsSurjection ZFSet.omega N ν) {j : ZFSet.{u}} (hj : j ∈ aleph1In V) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega (powersetIn V ZFSet.omega.{u}) f ∧
      (∃ m : ℕ, ∀ i : ℕ, ∃ c ≤ max m i, ZFSet.pair (zfNat c) (apply f (zfNat i)) ∈ ν) ∧
      ∀ l ∈ j, ∃ n : ℕ, ∀ i k, n ≤ i → n ≤ k → ZFSet.pair l (zfNat k) ∈ A →
        (zfNat k ∈ apply f (zfNat i) ↔ l ∈ Y) := by
  have hω := omega_mem (M := V)
  have hPω := powersetIn_mem hω
  have hA := S.memA
  have hY := S.memY
  have h1 := aleph1In_mem (M := V)
  have hjV := trans h1 hj
  have hj1 {l} (hl : l ∈ j) : l ∈ aleph1In V := isOrdinal_aleph1In.isTransitive _ hj hl
  obtain ⟨h, hh, hf, hinj⟩ := isCountableIn_of_mem_aleph1In hj
  have hval {l} (hl : l ∈ j) : ∃ n : ℕ, ZFSet.pair l (zfNat n) ∈ h := by
    obtain ⟨n, hn⟩ := mem_omega_iff.mp (apply_mem_codomain hf hl)
    exact ⟨n, hn ▸ pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hl)⟩
  have huniq {l a b} (h₁ : ZFSet.pair l a ∈ h) (h₂ : ZFSet.pair l b ∈ h) : a = b :=
    (isFunction_of_isFunc hf).2 _ _ _ h₁ h₂
  have hinj' : ∀ i ∈ j, ∀ i' ∈ j, ∀ c, ZFSet.pair i c ∈ h → ZFSet.pair i' c ∈ h → i = i' :=
    fun i hi i' hi' c h₁ h₂ ↦ hinj i hi i' hi' c (ZFSet.pair_mem_prod.mp (hf.1 h₁)).2 h₁ h₂
  -- The set separating a row from the rows with smaller numbers.
  obtain ⟨s, hs, hsf, hsep⟩ := exists_selector_of_definable (M := V) (I := j) (B := ZFSet.omega)
    (P := fun l n ↦ (Ev fun k ↦ ZFSet.pair l k ∈ A → ZFSet.pair n k ∈ P) ∧
      ∀ i ∈ j, ∀ c ∈ ZFSet.omega.{u}, ∀ d ∈ c, ZFSet.pair l c ∈ h → ZFSet.pair i d ∈ h →
        ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ A → ZFSet.pair n k ∉ P)
    hjV hω (by unfold Ev; zfdef) fun l hl ↦ by
      obtain ⟨c, hc⟩ := hval hl
      let L : Set ZFSet.{u} := ⋃ d ∈ Finset.range c, {i | i ∈ j ∧ ZFSet.pair i (zfNat d) ∈ h}
      have hL : L.Finite := by
        refine Set.Finite.biUnion (Finset.finite_toSet _) fun d _ ↦ Set.Subsingleton.finite ?_
        exact fun i hi i' hi' ↦ hinj' i hi.1 i' hi'.1 _ hi.2 hi'.2
      obtain ⟨n, hn, h₁, h₂⟩ := hsep l (hj1 hl) L hL fun i hi ↦ by
        obtain ⟨d, hd, hi, hid⟩ := Set.mem_iUnion₂.mp hi
        refine ⟨hj1 hi, ?_⟩
        rintro rfl
        have := zfNat_injective (huniq hc hid)
        exact absurd (Finset.mem_range.mp hd) (by omega)
      refine ⟨n, hn, h₁, fun i hi c' _ d hd hc' hid ↦ h₂ i ?_⟩
      obtain rfl := huniq hc hc'
      obtain ⟨d, hd, rfl⟩ := mem_zfNat_nat_iff.mp hd
      exact Set.mem_iUnion₂.mpr ⟨d, Finset.mem_range.mpr (zfNat_mem_iff.mp hd), hi, hid⟩
  have hsv {l} (hl : l ∈ j) : ZFSet.pair l (apply s l) ∈ s :=
    pair_apply_mem (isFunction_of_isFunc hsf) ((dom_eq_of_isFunc hsf).symm ▸ hl)
  have hus {l c c'} (h₁ : ZFSet.pair l c ∈ s) (h₂ : ZFSet.pair l c' ∈ s) : c = c' :=
    (isFunction_of_isFunc hsf).2 _ _ _ h₁ h₂
  have hgN := guess_mem (Y := Y) hm hPN hf hinj' hsf
  have hgω (a : ℕ) : guess P Y j h s (zfNat a) ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨hm.trans (hgN a), ZFSet.sep_subset⟩
  -- The guesses are right.
  have hright {l} (hl : l ∈ j) {b : ℕ} (hb : ZFSet.pair l (zfNat b) ∈ h) :
      ∃ n : ℕ, ∀ a k, b < a → n ≤ k → ZFSet.pair l (zfNat k) ∈ A →
        (zfNat k ∈ guess P Y j h s (zfNat a) ↔ l ∈ Y) := by
    obtain ⟨n, hn⟩ := Filter.eventually_atTop.mp (ev_iff.mp (hsep l hl).1)
    refine ⟨n, fun a k hba hnk hkA ↦ ?_⟩
    have hkP := hn k hnk hkA
    have hkω := zfNat_mem_omega.{u} k
    have hsω {i} (hi : i ∈ j) : apply s i ∈ ZFSet.omega := apply_mem_codomain hsf hi
    have hother {i d : ZFSet.{u}} (hi : i ∈ j) (hd : ZFSet.pair i d ∈ h) (hbd : zfNat b ∈ d) :
        ZFSet.pair (apply s i) (zfNat k) ∉ P :=
      (hsep i hi).2 l hl d (ZFSet.pair_mem_prod.mp (hf.1 hd)).2 _ hbd hd hb _ hkω hkA
    constructor
    · intro h'
      obtain ⟨-, i, hi, hiY, c, hca, hic, ⟨n', -, hin, hiP⟩, hlast⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨c, hca, rfl⟩ := mem_zfNat_nat_iff.mp hca
      obtain rfl := hus (hsv hi) hin
      rcases lt_trichotomy c b with hcb | rfl | hcb
      · exact (hlast l hl _ (zfNat_mem_iff.mpr hba) hb (zfNat_mem_iff.mpr hcb) _ (hsω hl)
          (hsv hl) hkP).elim
      · exact hinj' i hi l hl _ hic hb ▸ hiY
      · exact (hother hi hic (zfNat_mem_iff.mpr hcb) hiP).elim
    · refine fun hY ↦ ZFSet.mem_sep.mpr ⟨hkω, l, hl, hY, _, zfNat_mem_iff.mpr hba, hb,
        ⟨_, hsω hl, hsv hl, hkP⟩, fun i hi d _ hd hbd n' _ hin ↦ ?_⟩
      exact hus (hsv hi) hin ▸ hother hi hd hbd
  -- The guesses are used as soon as their numbers are small.
  have hnum (a : ℕ) : ∃ c : ℕ, ZFSet.pair (zfNat c) (guess P Y j h s (zfNat a)) ∈ ν := by
    obtain ⟨c, hc, h⟩ := hν.2 _ (hgN a)
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    exact ⟨c, h⟩
  obtain ⟨m, hm0⟩ := hnum 0
  have hmV : zfNat.{u} m ∈ V := trans hω (zfNat_mem_omega m)
  let G := ZFSet.pairSep (fun a t ↦ ∀ k ∈ ZFSet.omega.{u}, k ∈ t ↔ ∃ l ∈ j, l ∈ Y ∧ ∃ c ∈ a,
    ZFSet.pair l c ∈ h ∧ (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair l n ∈ s ∧ ZFSet.pair n k ∈ P) ∧
      ∀ l' ∈ j, ∀ c' ∈ a, ZFSet.pair l' c' ∈ h → c ∈ c' →
        ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair l' n ∈ s → ZFSet.pair n k ∉ P)
    ZFSet.omega (powersetIn V ZFSet.omega.{u})
  have hG : G ∈ V := pairSep_mem (by zfdef) hω hPω
  have hGi {a : ℕ} {t : ZFSet.{u}} :
      ZFSet.pair (zfNat a) t ∈ G ↔ t = guess P Y j h s (zfNat a) := by
    constructor
    · intro h
      obtain ⟨_, _, t, ht, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ZFSet.ext fun k ↦ ⟨fun hk ↦ ?_, fun hk ↦ ?_⟩
      · have hkω := ((mem_powersetIn hω).mp ht).2 hk
        exact ZFSet.mem_sep.mpr ⟨hkω, (h k hkω).mp hk⟩
      · exact (h k (ZFSet.mem_sep.mp hk).1).mpr (ZFSet.mem_sep.mp hk).2
    · rintro rfl
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega a, _, hgω a, rfl, fun k hk ↦
        ZFSet.mem_sep.trans (and_iff_right hk)⟩
  let Small i t := ∃ c ∈ ZFSet.omega.{u}, (c ⊆ i ∨ c ⊆ zfNat m) ∧ ZFSet.pair c t ∈ ν
  have hSmall {i : ℕ} {t} : Small (zfNat i) t ↔ ∃ c ≤ max m i, ZFSet.pair (zfNat c) t ∈ ν := by
    constructor
    · rintro ⟨c, hc, hle, h⟩
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      simp only [zfNat_subset_iff] at hle
      exact ⟨c, by omega, h⟩
    · rintro ⟨c, hc, h⟩
      refine ⟨_, zfNat_mem_omega c, ?_, h⟩
      simp only [zfNat_subset_iff]
      omega
  obtain ⟨f, hfV, hff, hsel⟩ := exists_selector_of_definable (M := V) (I := ZFSet.omega)
    (B := powersetIn V ZFSet.omega) (P := fun i t ↦ Small i t ∧ ∃ a ∈ ZFSet.omega.{u}, a ⊆ i ∧
      ZFSet.pair a t ∈ G ∧ ∀ a' ∈ ZFSet.omega.{u}, a' ⊆ i → a ∈ a' →
        ∀ t' ∈ powersetIn V ZFSet.omega.{u}, ZFSet.pair a' t' ∈ G → ¬Small i t')
    hω hPω (by unfold Small; zfdef) fun i hi ↦ by
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      classical
      let Q a := Small (zfNat i) (guess P Y j h s (zfNat a))
      have h0 : Q 0 := hSmall.mpr ⟨m, le_max_left _ _, hm0⟩
      refine ⟨_, hgω (Nat.findGreatest Q i), Nat.findGreatest_spec (P := Q) (Nat.zero_le i) h0,
        _, zfNat_mem_omega _, zfNat_subset_iff.mpr (Nat.findGreatest_le i), hGi.mpr rfl,
        fun a' ha' hai hlt t' _ ht' hsm ↦ ?_⟩
      obtain ⟨a', rfl⟩ := mem_omega_iff.mp ha'
      rw [hGi.mp ht'] at hsm
      exact absurd (Nat.le_findGreatest (P := Q) (zfNat_subset_iff.mp hai) hsm)
        (not_le.mpr (zfNat_mem_iff.mp hlt))
  refine ⟨f, hfV, hff, ⟨m, fun i ↦ hSmall.mp (hsel _ (zfNat_mem_omega i)).1⟩, fun l hl ↦ ?_⟩
  obtain ⟨b, hb⟩ := hval hl
  obtain ⟨n, hn⟩ := hright hl hb
  obtain ⟨c, hc⟩ := hnum (b + 1)
  refine ⟨max n (max (b + 1) c), fun i k hi hk hkA ↦ ?_⟩
  obtain ⟨-, a, ha, hai, hat, hmax⟩ := hsel _ (zfNat_mem_omega i)
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
  rw [hGi.mp hat]
  refine hn a k ?_ (by omega) hkA
  by_contra hab
  exact hmax _ (zfNat_mem_omega (b + 1)) (zfNat_subset_iff.mpr (by omega))
    (zfNat_mem_iff.mpr (by omega)) _ (hgω _) (hGi.mpr rfl) (hSmall.mpr ⟨c, by omega, hc⟩)

end TopologyByExample.Forcing.BranchingTower
