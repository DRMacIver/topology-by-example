/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Principles.Miller
public import TopologyByExample.Forcing.SplittingCompacta.Internal
public import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.FilterMiller.Calculus
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.SplittingCompacta.Extension

/-!
# Miller grouping fails with splitting reals with supports

Suppose that a transitive model has at least `𝔠` splitting reals with countable supports. Fix `ω₁`
of the indices. For `ξ < ω₁` let `D ξ` be the family of the infinite sets which almost contain no
infinite set with a support whose fixed indices all lie before `ξ`. Every infinite set has a
countable support, so it is almost contained in a member of `D ξ` only for small `ξ`.

Each `D ξ` satisfies the interval condition. Let `x` be a splitting real whose index lies after `ξ`
and outside the support of the given function. Choose the interval with number `k` if the finite
set with code `k` is an initial segment of `x`. An infinite set almost covered by the chosen
intervals would meet infinitely many of them. The union of their finite sets would have a support
without the index of `x` and be almost contained in `x`, so `x` would not split it. Hence Miller
grouping fails in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel FilterMiller

/-! ### Intervals coding a real -/

/-- The finite set with code `k` is an initial segment of `x`. -/
private def Init (x : Set ℕ) (k : ℕ) : Prop := ∃ m, ∀ n, n ∈ fs k ↔ n < m ∧ n ∈ x

private theorem exists_init {x : Set ℕ} (hx : ∀ N, ∃ n ∈ x, N ≤ n) (K : ℕ) :
    ∃ k, K ≤ k ∧ Init x k := by
  classical
  obtain ⟨n, hn, hKn⟩ := hx K
  have h (i : ℕ) : i ∈ fs (code {j ∈ Finset.range (n + 1) | j ∈ x}) ↔ i < n + 1 ∧ i ∈ x := by simp
  refine ⟨_, ?_, n + 1, h⟩
  exact (hKn.trans n.lt_two_pow_self.le).trans
    (Nat.ge_two_pow_of_testBit (mem_fs.mp ((h n).mpr ⟨by omega, hn⟩)))

section Blocks

variable {τ φ : ℕ → ℕ}

private theorem block_unique (hτ : ∀ m k, m < k → τ m < τ k ∧ φ (τ m) < τ k) {d k k' : ℕ}
    (h : τ k ≤ d ∧ d ≤ φ (τ k)) (h' : τ k' ≤ d ∧ d ≤ φ (τ k')) : k = k' := by
  rcases lt_trichotomy k k' with hk | hk | hk
  · have := (hτ k k' hk).2
    omega
  · exact hk
  · have := (hτ k' k hk).2
    omega

variable {x Z : Set ℕ} {M₀ : ℕ}

private theorem eventually_mem (hτ : ∀ m k, m < k → τ m < τ k ∧ φ (τ m) < τ k)
    (hZ : ∀ d ∈ Z, M₀ ≤ d → ∃ k, (τ k ≤ d ∧ d ≤ φ (τ k)) ∧ Init x k) {n d k : ℕ} (hn : M₀ ≤ n)
    (hd : d ∈ Z) (hk : τ k ≤ d ∧ d ≤ φ (τ k)) (hnk : n ∈ fs k) : n ∈ x := by
  by_cases hdM : M₀ ≤ d
  · obtain ⟨k', hk', m, hm⟩ := hZ d hd hdM
    obtain rfl := block_unique hτ hk hk'
    exact ((hm n).mp hnk).2
  · have h1 : k ≤ τ k := StrictMono.le_apply (f := τ) fun a b h ↦ (hτ a b h).1
    have h2 := Nat.ge_two_pow_of_testBit (mem_fs.mp hnk)
    have h3 := n.lt_two_pow_self
    omega

private theorem exists_large (hx : ∀ N, ∃ n ∈ x, N ≤ n) (hZi : ∀ N, ∃ d ∈ Z, N ≤ d)
    (hZ : ∀ d ∈ Z, M₀ ≤ d → ∃ k, (τ k ≤ d ∧ d ≤ φ (τ k)) ∧ Init x k) (N : ℕ) :
    ∃ n, N ≤ n ∧ ∃ d ∈ Z, ∃ k, (τ k ≤ d ∧ d ≤ φ (τ k)) ∧ n ∈ fs k := by
  obtain ⟨n, hn, hNn⟩ := hx N
  obtain ⟨d, hd, hdl⟩ := hZi (max M₀ ((Finset.range (2 ^ (n + 1))).sup (fun k ↦ φ (τ k)) + 1))
  obtain ⟨k, hk, m, hm⟩ := hZ d hd (by omega)
  have hkl : 2 ^ (n + 1) ≤ k := by
    by_contra! h
    have := Finset.le_sup (f := fun k ↦ φ (τ k)) (Finset.mem_range.mpr h)
    omega
  obtain ⟨b, hb, hnb⟩ : ∃ b ∈ fs k, n + 1 ≤ b := by
    by_contra! h
    exact absurd (lt_two_pow h) (by omega)
  have := ((hm b).mp hb).1
  exact ⟨n, hNn, d, hd, k, hk, (hm n).mpr ⟨by omega, hn⟩⟩

end Blocks

/-! ### Sets of numbers in the model -/

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Membership in the finite set with a given code, for elements of `ω`. -/
private def Bit (k n : ZFSet.{u}) : Prop := nt n ∈ fs (nt k)

private theorem bit_zfNat {k n : ℕ} : Bit (zfNat.{u} k) (zfNat n) ↔ n ∈ fs k := by
  simp [Bit]

private theorem definable_bit : Definable2 V Bit :=
  (Term.finMem (N := V) (a := fun ρ ↦ de ℕ (ρ 1)) (f := fun ρ ↦ fs (de ℕ (ρ 0)))
    (.ofDef (.var 1)) (.fs (.ofDef (.var 0)))).of_iff fun _ _ ↦ Iff.rfl

/-- Each function on `ω` has values given by a function on the natural numbers. -/
private theorem exists_nat_fun {f : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) :
    ∃ φ : ℕ → ℕ, ∀ n, apply f (zfNat n) = zfNat (φ n) := by
  choose φ hφ using fun n : ℕ ↦ mem_omega_iff.mp (apply_mem_codomain hf (zfNat_mem_omega n))
  exact ⟨φ, hφ⟩

/-- There are disjoint intervals given by a function in the model. -/
private theorem exists_blocks {f : ZFSet.{u}} (hf : f ∈ V)
    (hff : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) {φ : ℕ → ℕ}
    (hφ : ∀ n, apply f (zfNat n) = zfNat (φ n)) :
    ∃ t ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega t ∧ ∃ τ : ℕ → ℕ,
      (∀ n, apply t (zfNat n) = zfNat (τ n)) ∧ ∀ m k, m < k → τ m < τ k ∧ φ (τ m) < τ k := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨t, ht, hst⟩ := exists_ord_seq_of_step
    (Step := fun n r y ↦ ∀ m ∈ n, ∀ a ∈ ZFSet.omega, ZFSet.pair m a ∈ r →
      a ∈ y ∧ ∀ c ∈ ZFSet.omega, ZFSet.pair a c ∈ f → c ∈ y)
    hω isOrdinal_omega hω (zfNat_mem_omega 0) (by zfdef) fun n hn r _ hrf _ ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have h (m : ℕ) : ∃ a : ℕ, m < n → apply r (zfNat m) = zfNat a := by
        by_cases hm : m < n
        · obtain ⟨a, ha⟩ := mem_omega_iff.mp (apply_mem_codomain hrf (zfNat_mem_iff.mpr hm))
          exact ⟨a, fun _ ↦ ha⟩
        · exact ⟨0, fun h ↦ (hm h).elim⟩
      choose ρ hρ using h
      refine ⟨zfNat ((Finset.range n).sup (fun m ↦ ρ m + φ (ρ m)) + 1), zfNat_mem_omega _,
        fun m hm a _ hma ↦ ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hm)
      have hmn := zfNat_mem_iff.mp hm
      obtain rfl := (apply_eq_of_mem (isFunction_of_isFunc hrf) hma).symm.trans (hρ m hmn)
      have hle := Finset.le_sup (f := fun m ↦ ρ m + φ (ρ m)) (Finset.mem_range.mpr hmn)
      refine ⟨zfNat_mem_iff.mpr (by omega), fun c _ hac ↦ ?_⟩
      obtain rfl := (apply_eq_of_mem (isFunction_of_isFunc hff) hac).symm.trans (hφ _)
      exact zfNat_mem_iff.mpr (by omega)
  obtain ⟨htV, htf⟩ := (mem_funsIn hω hω).mp ht
  obtain ⟨τ, hτ⟩ := exists_nat_fun htf
  refine ⟨t, htV, htf, τ, hτ, fun m k hmk ↦ ?_⟩
  have hp : ZFSet.pair (zfNat m) (zfNat (τ m)) ∈ restrict t (zfNat k) := pair_mem_restrict.mpr
    ⟨hτ m ▸ pair_apply_mem_of_isFunc htf (zfNat_mem_omega m), zfNat_mem_iff.mpr hmk⟩
  obtain ⟨h₁, h₂⟩ := hst _ (zfNat_mem_omega k) _ (zfNat_mem_iff.mpr hmk) _ (zfNat_mem_omega _) hp
  have h₃ := h₂ _ (zfNat_mem_omega (φ (τ m)))
    (hφ (τ m) ▸ pair_apply_mem_of_isFunc hff (zfNat_mem_omega _))
  rw [hτ k] at h₁ h₃
  exact ⟨zfNat_mem_iff.mp h₁, zfNat_mem_iff.mp h₃⟩

/-! ### The families -/

/-- The set `E` is the diagonal of `Z`. -/
private def IsDiag (E Z : ZFSet.{u}) : Prop :=
  (∀ z ∈ E, ∃ k ∈ Z, z = ZFSet.pair k k) ∧ ∀ k ∈ Z, ZFSet.pair k k ∈ E

/-- An infinite set which almost contains no infinite set whose diagonal has a support with all
indices before `ξ`. -/
private def Avoids (V : Set ZFSet.{u}) (N e o ξ a : ZFSet.{u}) : Prop :=
  ∀ Z ∈ V, IsInfiniteSubOmega Z → AlmostSubset Z a → ∀ A ∈ V, ∀ E ∈ V, ZFSet.pair A E ∈ N →
    IsDiag E Z → ∃ i ∈ A, ∃ η ∈ o, η ∉ ξ ∧ ZFSet.pair η i ∈ e

private theorem pair_mem_diag {E Z k b : ZFSet.{u}} (h : IsDiag E Z) :
    ZFSet.pair k b ∈ E ↔ k = b ∧ k ∈ Z := by
  constructor
  · intro hz
    obtain ⟨j, hj, he⟩ := h.1 _ hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨rfl, hj⟩
  · rintro ⟨rfl, hk⟩
    exact h.2 _ hk

private theorem isCountableIn_subset_prod {E : ZFSet.{u}} (hE : E ∈ V)
    (h : E ⊆ ZFSet.prod ZFSet.omega ZFSet.omega) : IsCountableIn V E :=
  hasInjectionIn_trans hE (prod_mem omega_mem omega_mem) omega_mem
    (hasInjectionIn_of_subset hE h)
    (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega)

/-- The diagonal of a subset of `ω` in the model is a countable relation on `ω₁`. -/
private theorem exists_diag {Z : ZFSet.{u}} (hZ : Z ∈ V) (hZω : Z ⊆ ZFSet.omega) :
    ∃ E ∈ V, IsRel (aleph1In V) E ∧ IsCountableIn V E ∧ IsDiag E Z := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ V := prod_mem hω hω
  let E := ZFSet.sep (fun z ↦ ∃ k ∈ Z, z = ZFSet.pair k k) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hE : E ∈ V := sep_mem_of_definable (by zfdef) hP
  refine ⟨E, hE, fun z hz ↦ ?_, isCountableIn_subset_prod hE ZFSet.sep_subset,
    fun z hz ↦ (ZFSet.mem_sep.mp hz).2, fun k hk ↦
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hZω hk, hZω hk⟩, k, hk, rfl⟩⟩
  obtain ⟨k, hk, h⟩ := (ZFSet.mem_sep.mp hz).2
  exact ⟨k, omega_subset_aleph1In (hZω hk), k, omega_subset_aleph1In (hZω hk), h⟩

/-- For a diagonal compared with the empty relation, the values of first differences are the values
at the members of the set. -/
private theorem diffAt_diag {L E Z n : ZFSet.{u}} (hZω : Z ⊆ ZFSet.omega) (h : IsDiag E Z) :
    DiffAt ∅ L E ∅ ZFSet.omega ZFSet.omega n ↔ ∃ d ∈ Z, ZFSet.pair d n ∈ L := by
  constructor
  · rintro ⟨d, hd, hdn, k, hk, h₁, -⟩
    have hkd : ZFSet.pair k d ∈ E := by
      by_contra hne
      exact ZFSet.notMem_empty _ (h₁.mpr hne)
    obtain ⟨rfl, hk⟩ := (pair_mem_diag h).mp hkd
    exact ⟨k, hk, hdn⟩
  · rintro ⟨d, hd, hdn⟩
    refine ⟨d, hZω hd, hdn, d, hZω hd,
      iff_of_false (ZFSet.notMem_empty _) (not_not_intro (h.2 d hd)), fun b hb ↦
      iff_of_false (ZFSet.notMem_empty _) fun hdb ↦ ?_⟩
    exact ZFSet.mem_irrefl _ (((pair_mem_diag h).mp hdb).1 ▸ hb)

/-- The members of a countable set have bounded numbers under an injection. -/
private theorem exists_index_bound {κ e A : ZFSet.{u}} (he : e ∈ V)
    (hei : IsInjection (aleph1In V) κ e) (hA : A ∈ V) (hAc : IsCountableIn V A) :
    ∃ γ ∈ aleph1In V, ∀ i ∈ A, ∀ η ∈ aleph1In V, ZFSet.pair η i ∈ e → η ∈ γ := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  obtain ⟨γ, hγ, h⟩ := exists_bound (V := V) (C := A)
    (R := fun i η ↦ ∀ η' ∈ aleph1In V, ZFSet.pair η' i ∈ e → η' = η) (by zfdef) hA hAc
    fun i _ ↦ by
      by_cases h : ∃ η ∈ aleph1In V, ZFSet.pair η i ∈ e
      · obtain ⟨η, hη, hi⟩ := h
        exact ⟨η, hη, fun η' hη' hi' ↦
          hei.2 _ hη' _ hη _ (ZFSet.pair_mem_prod.mp (hei.1.1 hi)).2 hi' hi⟩
      · exact ⟨∅, omega_subset_aleph1In (zfNat_mem_omega 0), fun η hη hi ↦ (h ⟨η, hη, hi⟩).elim⟩
  refine ⟨γ, hγ, fun i hi η hη hηi ↦ ?_⟩
  obtain ⟨η', hη', h'⟩ := h i hi
  exact h' η hη hηi ▸ hη'

/-- **Splitting reals with supports refute Miller grouping.** -/
theorem SupportedSplittingIn.not_millerGroupingIn (h : SupportedSplittingIn V) :
    ¬ MillerGroupingIn V := by
  obtain ⟨κ, hκ, r, hr, N, hN, hcκ, hsupp, hsplit, -⟩ := h
  intro hMG
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hR : powersetIn V ZFSet.omega ∈ V := powersetIn_mem hω
  have hoo := isOrdinal_aleph1In (M := V)
  have hω1 : ZFSet.omega.{u} ∈ aleph1In V := omega_mem_aleph1In
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In V := omega_subset_aleph1In (zfNat_mem_omega 0)
  have h0V : (∅ : ZFSet.{u}) ∈ V := trans ho h0
  have hωi : IsInfiniteSubOmega ZFSet.omega.{u} :=
    ⟨fun _ h ↦ h, fun N hN ↦ ⟨insert N N, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩⟩
  obtain ⟨e, he, hei⟩ := hasInjectionIn_trans ho hR hκ
    (hasInjectionIn_cardSuccIn_powersetIn hω) hcκ
  have hbit := definable_bit (V := V)
  have hinf := definable1_infiniteSubOmega (M := V)
  have halm := definable2_almostSubset (M := V)
  -- The family with number `ξ`.
  obtain ⟨D, hD, hDf, hDm⟩ := exists_selector_of_definable (M := V)
    (P := fun ξ d ↦ ∀ a ∈ powersetIn V ZFSet.omega, a ∈ d ↔ Avoids V N e (aleph1In V) ξ a) ho
    (powersetIn_mem hR) (by unfold Avoids IsDiag; zfdef [hinf, halm]) fun ξ hξ ↦ by
      have hξV := trans ho hξ
      have hd : ZFSet.sep (Avoids V N e (aleph1In V) ξ) (powersetIn V ZFSet.omega) ∈ V :=
        sep_mem_of_definable (by unfold Avoids IsDiag; zfdef [hinf, halm]) hR
      exact ⟨_, (mem_powersetIn hR).mpr ⟨hd, ZFSet.sep_subset⟩, fun a ha ↦
        ZFSet.mem_sep.trans (and_iff_right ha)⟩
  -- The empty set and the diagonal of `ω` have countable supports.
  obtain ⟨A₀, hA₀, -, hA₀c, hA₀N⟩ := hsupp ∅ h0V (fun z hz ↦ (ZFSet.notMem_empty z hz).elim)
    (isCountableIn_of_mem_aleph1In h0)
  obtain ⟨Eω, hEω, hEωr, hEωc, hEωd⟩ := exists_diag hω (fun _ h ↦ h)
  obtain ⟨A₁, hA₁, -, hA₁c, hA₁N⟩ := hsupp Eω hEω hEωr hEωc
  refine absurd (hMG (ran D) (ran_mem hD) (hasInjectionIn_ran_of_func ho hD hDf) fun d hd ↦ ?_) ?_
  swap
  · -- An infinite set is almost contained in a member of each family.
    rintro ⟨b, hb, hbi, hbD⟩
    obtain ⟨E, hE, hEr, hEc, hEd⟩ := exists_diag hb hbi.1
    obtain ⟨A, hA, -, hAc, hAN⟩ := hsupp E hE hEr hEc
    obtain ⟨γ, hγ, hAγ⟩ := exists_index_bound he hei hA hAc
    obtain ⟨a, ha, hba⟩ := hbD _ (mem_ran.mpr ⟨γ, pair_apply_mem_of_isFunc hDf hγ⟩)
    have haR := ((mem_powersetIn hR).mp (apply_mem_codomain hDf hγ)).2 ha
    obtain ⟨i, hi, η, hη, hηγ, hηi⟩ := (hDm γ hγ a haR).mp ha b hb hbi hba A hA E hE hAN hEd
    exact hηγ (hAγ i hi η hη hηi)
  obtain ⟨ξ, hξd⟩ := mem_ran.mp hd
  have hξ := (ZFSet.pair_mem_prod.mp (hDf.1 hξd)).1
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hDf) hξd
  refine ⟨((mem_powersetIn hR).mp (apply_mem_codomain hDf hξ)).2, fun f hf ↦ ?_⟩
  obtain ⟨hf, hff⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨φ, hφ⟩ := exists_nat_fun hff
  obtain ⟨t, ht, htf, τ, hτ, hτφ⟩ := exists_blocks hf hff hφ
  have hP : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ V := prod_mem hω hω
  -- The relation of a number to the finite set of the interval containing it.
  let L := ZFSet.sep (fun z ↦ ∃ d ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, z = ZFSet.pair d n ∧
    ∃ k ∈ ZFSet.omega, (∃ s ∈ ZFSet.omega, ZFSet.pair k s ∈ t ∧ s ⊆ d ∧
      ∃ c ∈ ZFSet.omega, ZFSet.pair s c ∈ f ∧ d ⊆ c) ∧ Bit k n) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hL : L ∈ V := sep_mem_of_definable (by zfdef [hbit]) hP
  have hblock (d k : ℕ) : (∃ s ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat k) s ∈ t ∧ s ⊆ zfNat d ∧
      ∃ c ∈ ZFSet.omega, ZFSet.pair s c ∈ f ∧ zfNat d ⊆ c) ↔ τ k ≤ d ∧ d ≤ φ (τ k) := by
    constructor
    · rintro ⟨s, -, hs, hsd, c, -, hc, hdc⟩
      obtain rfl := (apply_eq_of_mem (isFunction_of_isFunc htf) hs).symm.trans (hτ k)
      obtain rfl := (apply_eq_of_mem (isFunction_of_isFunc hff) hc).symm.trans (hφ _)
      exact ⟨zfNat_subset_iff.mp hsd, zfNat_subset_iff.mp hdc⟩
    · rintro ⟨h₁, h₂⟩
      exact ⟨_, zfNat_mem_omega _, hτ k ▸ pair_apply_mem_of_isFunc htf (zfNat_mem_omega k),
        zfNat_subset_iff.mpr h₁, _, zfNat_mem_omega _,
        hφ (τ k) ▸ pair_apply_mem_of_isFunc hff (zfNat_mem_omega _), zfNat_subset_iff.mpr h₂⟩
  have hLm (d n : ℕ) : ZFSet.pair (zfNat d) (zfNat n) ∈ L ↔
      ∃ k, (τ k ≤ d ∧ d ≤ φ (τ k)) ∧ n ∈ fs k := by
    rw [ZFSet.mem_sep, and_iff_right
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩)]
    constructor
    · rintro ⟨d', -, n', -, he, k, hk, h₁, h₂⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨k, (hblock d k).mp h₁, bit_zfNat.mp h₂⟩
    · rintro ⟨k, h₁, h₂⟩
      exact ⟨_, zfNat_mem_omega d, _, zfNat_mem_omega n, rfl, _, zfNat_mem_omega k,
        (hblock d k).mpr h₁, bit_zfNat.mpr h₂⟩
  obtain ⟨B, hB, -, hBc, hBN⟩ := hsupp L hL (fun z hz ↦ by
      obtain ⟨-, d, hd, n, hn, he, -⟩ := ZFSet.mem_sep.mp hz
      exact ⟨d, omega_subset_aleph1In hd, n, omega_subset_aleph1In hn, he⟩)
    (isCountableIn_subset_prod hL ZFSet.sep_subset)
  -- Choose a real outside the supports, with a late index.
  obtain ⟨γ, hγ, hγb⟩ := exists_index_bound he hei (union_mem (union_mem hA₀ hA₁) hB)
    (isCountableIn_union (union_mem hA₀ hA₁) hB (isCountableIn_union hA₀ hA₁ hA₀c hA₁c) hBc)
  obtain ⟨η, hη, hξη, hγη⟩ := exists_mem_aleph1In_above hξ hγ
  have hηo := hoo.mem hη
  let i := apply e η
  have hηi : ZFSet.pair η i ∈ e := pair_apply_mem_of_isFunc hei.1 hη
  have hiκ : i ∈ κ := apply_mem_codomain hei.1 hη
  have hiW : i ∉ A₀ ∪ A₁ ∪ B := fun hi ↦ ZFSet.mem_asymm (hγb i hi η hη hηi) hγη
  have hi₀ : i ∉ A₀ := fun h ↦ hiW (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h))))
  have hi₁ : i ∉ A₁ := fun h ↦ hiW (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h))))
  have hiB : i ∉ B := fun h ↦ hiW (ZFSet.mem_union.mpr (.inr h))
  let x : Set ℕ := {n | ZFSet.pair i (zfNat n) ∈ r}
  have hx (K : ℕ) : ∃ n ∈ x, K ≤ n := by
    obtain ⟨⟨n, hn, hKn, -, h⟩, -⟩ := hsplit A₀ hA₀ A₁ hA₁ A₁ hA₁ ∅ h0V Eω hEω Eω hEω hA₀N hA₁N
      hA₁N i hiκ hi₀ hi₁ hi₁ ∅ h0 _ hω1 _ hω1 (fun m hm ↦ ⟨_, ZFSet.omega_succ hm,
        ZFSet.mem_insert _ _, (diffAt_diag (fun _ h ↦ h) hEωd).mpr
          ⟨_, ZFSet.omega_succ hm, hEωd.2 _ (ZFSet.omega_succ hm)⟩⟩) _ (zfNat_mem_omega K)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, h, (zfNat_mem_iff.mp hKn).le⟩
  let a := ZFSet.sep (fun d ↦ ∃ k ∈ ZFSet.omega, (∃ s ∈ ZFSet.omega, ZFSet.pair k s ∈ t ∧ s ⊆ d ∧
    ∃ c ∈ ZFSet.omega, ZFSet.pair s c ∈ f ∧ d ⊆ c) ∧ ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      (Bit k n ↔ n ∈ m ∧ ZFSet.pair i n ∈ r)) ZFSet.omega
  have hiV := trans hκ hiκ
  have ha : a ∈ V := sep_mem_of_definable (by zfdef [hbit]) hω
  have ham (d : ℕ) : zfNat d ∈ a ↔ ∃ k, (τ k ≤ d ∧ d ≤ φ (τ k)) ∧ Init x k := by
    rw [ZFSet.mem_sep, and_iff_right (zfNat_mem_omega d)]
    constructor
    · rintro ⟨k, hk, h₁, m, hm, h₂⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      refine ⟨k, (hblock d k).mp h₁, m, fun n ↦ ?_⟩
      rw [← bit_zfNat.{u}, h₂ _ (zfNat_mem_omega n), zfNat_mem_iff]
      rfl
    · rintro ⟨k, h₁, m, h₂⟩
      refine ⟨_, zfNat_mem_omega k, (hblock d k).mpr h₁, _, zfNat_mem_omega m, fun n hn ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [bit_zfNat, h₂, zfNat_mem_iff]
      rfl
  refine ⟨a, (hDm ξ hξ a ((mem_powersetIn hω).mpr ⟨ha, ZFSet.sep_subset⟩)).mpr ?_, fun K hK ↦ ?_⟩
  · -- The union of the finite sets of the intervals meeting `Z` is almost contained in the real.
    intro Z hZ hZi hZa A hA E hE hAN hEd
    by_contra! hno
    have hiA : i ∉ A := fun h ↦ hno i h η hη (fun hηξ ↦ ZFSet.mem_asymm hηξ hξη) hηi
    obtain ⟨M₀, hM₀, hZa⟩ := hZa
    obtain ⟨M₀, rfl⟩ := mem_omega_iff.mp hM₀
    let Z' : Set ℕ := {d | zfNat.{u} d ∈ Z}
    have hZ' : ∀ d ∈ Z', M₀ + 1 ≤ d → ∃ k, (τ k ≤ d ∧ d ≤ φ (τ k)) ∧ Init x k := fun d hd hMd ↦
      (ham d).mp (hZa _ hd (zfNat_mem_iff.mpr hMd))
    have hZi' (K : ℕ) : ∃ d ∈ Z', K ≤ d := by
      obtain ⟨d, hd, hKd⟩ := hZi.2 _ (zfNat_mem_omega K)
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp (hZi.1 hd)
      exact ⟨d, hd, (zfNat_mem_iff.mp hKd).le⟩
    obtain ⟨-, n, hn, hMn, h₁, h₂⟩ := hsplit A₀ hA₀ B hB A hA ∅ h0V L hL E hE hA₀N hBN hAN i hiκ
      hi₀ hiB hiA ∅ h0 _ hω1 _ hω1 (fun m hm ↦ by
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
        obtain ⟨n, hmn, d, hd, h⟩ := exists_large hx hZi' hZ' (m + 1)
        exact ⟨_, zfNat_mem_omega n, zfNat_mem_iff.mpr hmn, (diffAt_diag hZi.1 hEd).mpr
          ⟨_, hd, (hLm d n).mpr h⟩⟩) _ (zfNat_mem_omega M₀)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨d, hd, hdn⟩ := (diffAt_diag hZi.1 hEd).mp h₁
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (hZi.1 hd)
    obtain ⟨k, hk, hnk⟩ := (hLm d n).mp hdn
    exact h₂ (eventually_mem hτφ hZ' (zfNat_mem_iff.mp hMn) hd hk hnk)
  · obtain ⟨K, rfl⟩ := mem_omega_iff.mp hK
    obtain ⟨k, hKk, hk⟩ := exists_init hx K
    have hle : k ≤ τ k := StrictMono.le_apply (f := τ) fun a b h ↦ (hτφ a b h).1
    refine ⟨_, zfNat_mem_omega (τ k), zfNat_subset_iff.mpr (hKk.trans hle), fun d hd h₁ h₂ ↦ ?_⟩
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    rw [hφ] at h₂
    exact (ham d).mpr ⟨k, ⟨zfNat_subset_iff.mp h₁, zfNat_subset_iff.mp h₂⟩, hk⟩

end TopologyByExample.Forcing.SplittingCompacta
