/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.AvoidingFamily
public import TopologyByExample.Forcing.CreatureQSet.Creature
public import TopologyByExample.Forcing.CreatureQSet.Numbers
public import TopologyByExample.Forcing.MeasuredQSet.System
import TopologyByExample.Forcing.CreatureQSet.Family
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MeasuredQSet.Instances
import Mathlib.Computability.Primrec.List
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import TopologyByExample.Forcing.Internal.Naturals

/-!
# The parameters in the ground model

We collect the data in the ground model which define the poset: at each place a family of finite
sets of points, a notion of big sets of labels, and a sequence of functions which avoids small
slaloms. Under CH they exist for the big sets of labels which realise many patterns. We also define
the class of bounds and the class of widths for which the poset localizes functions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The numbers in a set. -/
@[expose] def nums (O : ZFSet.{u}) : Set ℕ := {d | zfNat d ∈ O}

/-- The data in the ground model which define the poset. -/
structure Params (M : Set ZFSet.{u}) [TransitiveModel M] where
  /-- The point `p` belongs to the set with label `d` at the place `j`. -/
  r : ℕ → ℕ → ℕ → Prop
  /-- The number of labels at the place `j`. -/
  N : ℕ → ℕ
  /-- The big sets of labels. -/
  sys : MeasuredQSet.System Num.P N Num.C r
  fixed_all : ∀ j, fixed (Num.P j) (r j) {d | d < N j} = ∅
  fix_pos : ∀ j, 0 < sys.fix j
  pow_le : ∀ j, ((j + 1) * ((∏ i ∈ Finset.range (j + 1), N i) * sys.fix j * (j + 1))) ^ (j + 2) ≤
    Num.s' j
  /-- The number of labels, as an element of the model. -/
  ν : ZFSet.{u}
  width_N : Width M N ν
  /-- The big sets of labels, as an element of the model. -/
  β : ZFSet.{u}
  β_mem : β ∈ M
  mem_β : ∀ (j n : ℕ) (O : ZFSet.{u}), ZFSet.pair (zfNat j) (ZFSet.pair (zfNat n) O) ∈ β ↔
    O ⊆ zfNat (N j) ∧ sys.Big j n (nums O)
  /-- The sequence of functions. -/
  x : ZFSet.{u}
  family : IsFamily M Num.P x
  avoiding : Avoiding M Num.s x
  /-- The labels of the sets which contain the values of the functions. -/
  E : ZFSet.{u}
  E_mem : E ∈ M
  mem_E : ∀ (l : ZFSet.{u}) (j d : ℕ), ZFSet.pair (ZFSet.pair l (zfNat j)) (zfNat d) ∈ E ↔
    ∃ a, ZFSet.pair l (ZFSet.pair (zfNat j) (zfNat a)) ∈ x ∧ d < N j ∧ r j d a

/-- The bounds in the model below towers of a fixed height over the numbers of points. -/
@[expose] def Bound (M : Set ZFSet.{u}) (b : ℕ → ℕ) : Prop :=
  (∃ φ, Width M b φ) ∧ ∃ a, ∀ᶠ j in Filter.atTop, b j ≤ tower a (Num.P j)

/-- The widths for which some power exceeds the numbers of points. -/
@[expose] def Wide (c : ℕ → ℕ) : Prop := ∃ i, ∀ᶠ j in Filter.atTop, Num.P j ≤ c j ^ i

/-- The class of bounds is closed under exponentiation. -/
theorem Bound.pow {b : ℕ → ℕ} (h : Bound M b) : Bound M fun n ↦ 2 ^ b n := by
  obtain ⟨⟨φ, hφ⟩, a, ha⟩ := h
  refine ⟨?_, a + 1, ha.mono fun j hj ↦ Nat.pow_le_pow_right two_pos hj⟩
  obtain ⟨γ, hγ⟩ := exists_width_of_primrec (V := M) (f := fun n ↦ 2 ^ n) (Primrec.nat_iff.mp
    ((Primrec₂.unpaired'.mp Nat.Primrec.pow).comp (.const 2) .id))
  have := hφ.mem
  have := hγ.mem
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  refine exists_width (R := fun n m ↦ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ φ ∧
    ZFSet.pair a m ∈ γ) (by zfdef) fun n m ↦ ?_
  simp only [exists_mem_omega, Width.pair_iff hφ, Width.pair_iff hγ]
  simp

/-- The number of points is a bound. -/
theorem bound_P : Bound M Num.P :=
  ⟨exists_width_of_primrec Num.primrec_P, 0, .of_forall fun _ ↦ le_rfl⟩

omit [TransitiveModel M] in
/-- Products of bounds are smaller than the number of colours. -/
theorem Bound.prod_le {b : ℕ → ℕ} (h : Bound M b) :
    ∀ᶠ j in Filter.atTop, ∏ i ∈ Finset.range j, b i ≤ Num.C j :=
  Num.prod_le_of_tower h.2.choose_spec

/-- The width of the slaloms avoided in larger models is in the class. -/
theorem wide_s' : Wide Num.s' := ⟨4, .of_forall fun j ↦ (Num.s'_pow j).ge⟩

/-- The width of the slaloms avoided in larger models tends to infinity. -/
theorem grows_s' : Grows Num.s' := fun k ↦ ⟨k, fun n hn ↦ by have := Num.lt_s' n; omega⟩

namespace Params

variable (D : Params M)

/-- The number of nodes of length `j + 1`, multiplied by a bound for the number of fixed points
and by `j + 1`. -/
@[expose] def W (j : ℕ) : ℕ := (∏ i ∈ Finset.range (j + 1), D.N i) * D.sys.fix j * (j + 1)

/-- The number of nodes has a power below the width of the slaloms avoided in larger models. -/
theorem pow_W_le (j : ℕ) : ((j + 1) * D.W j) ^ (j + 2) ≤ Num.s' j := D.pow_le j

/-- The number of nodes is small in comparison with the slaloms avoided in larger models. -/
theorem mul_W_le (j : ℕ) : (j + 1) * D.W j ≤ Num.s' j :=
  (Nat.le_self_pow (by omega) _).trans (D.pow_W_le j)

/-- There are labels at every place. -/
theorem N_pos (j : ℕ) : 0 < D.N j := by
  obtain ⟨d, hd⟩ := D.sys.nonempty (D.sys.all (Nat.zero_le j))
  exact (Nat.zero_le d).trans_lt hd

/-- The number of nodes of length `j + 1`. -/
theorem prod_le_W (j : ℕ) : ∏ i ∈ Finset.range (j + 1), D.N i ≤ D.W j := by
  rw [W, mul_assoc]
  exact Nat.le_mul_of_pos_right _ (Nat.mul_pos (D.fix_pos j) j.succ_pos)

/-- The numbers of nodes are smaller than all widths in the class. -/
theorem W_le {c : ℕ → ℕ} (h : Wide c) : ∀ᶠ j in Filter.atTop, (j + 1) * D.W j ≤ c j := by
  obtain ⟨i, hi⟩ := h
  filter_upwards [hi, Filter.eventually_ge_atTop (4 * i + 1)] with j hj hij
  by_contra hc
  have h1 : 1 ≤ (j + 1) * D.W j := by omega
  rcases Nat.eq_zero_or_pos i with rfl | h0
  · have := Num.mul_s_lt j
    have : 1 * 1 ≤ (j + 1) * (Num.s j + 1) := Nat.mul_le_mul (by omega) (by omega)
    rw [pow_zero] at hj
    omega
  · have h2 := Nat.pow_lt_pow_left (not_le.mp hc) h0.ne'
    have h3 : ((j + 1) * D.W j) ^ i ≤ Num.s' j :=
      (Nat.pow_le_pow_right h1 (by omega)).trans (D.pow_W_le j)
    have h4 : Num.s' j ≤ Num.P j := Num.s'_pow j ▸ Nat.le_self_pow (by omega) _
    omega

end Params

/-- The class of widths, closed under roots. -/
def widths (M : Set ZFSet.{u}) [TransitiveModel M] : WidthClass M where
  Wide := Wide
  root := by
    intro e γ hγ hg h1 hw
    obtain ⟨φ, hφ⟩ := exists_width_of_primrec (V := M) (f := fun n ↦ n.sqrt.sqrt)
      (Primrec.nat_iff.mp (Primrec.nat_sqrt.comp .nat_sqrt))
    have := hφ.mem
    have := hγ.mem
    have hω : ZFSet.omega.{u} ∈ M := omega_mem
    obtain ⟨ρ, hρ⟩ := exists_width (V := M) (R := fun n m ↦ ∃ a ∈ ZFSet.omega.{u},
      ZFSet.pair n a ∈ γ ∧ ZFSet.pair a m ∈ φ) (by zfdef) (c := fun n ↦ (e n).sqrt.sqrt)
      fun n m ↦ by
        simp only [exists_mem_omega, Width.pair_iff hφ, Width.pair_iff hγ]
        simp
    have key (n : ℕ) : n.sqrt.sqrt ^ 4 ≤ n := by
      calc _ = (n.sqrt.sqrt * n.sqrt.sqrt) * (n.sqrt.sqrt * n.sqrt.sqrt) := by ring
        _ ≤ n.sqrt * n.sqrt := Nat.mul_le_mul (Nat.sqrt_le _) (Nat.sqrt_le _)
        _ ≤ n := Nat.sqrt_le _
    have hs {k n : ℕ} (h : k ^ 4 ≤ n) : k ≤ n.sqrt.sqrt := by
      rw [Nat.le_sqrt, Nat.le_sqrt]
      exact (by ring : k * k * (k * k) = k ^ 4).trans_le h
    have hg' : Grows fun n ↦ (e n).sqrt.sqrt := fun k ↦ by
      obtain ⟨m, hm⟩ := hg (k ^ 4)
      exact ⟨m, fun n hn ↦ hs (hm n hn)⟩
    refine ⟨_, ρ, hρ, hg', fun n ↦ hs (by simpa using h1 n), ?_, fun n ↦ key _⟩
    obtain ⟨i, hi⟩ := hw
    obtain ⟨m, hm⟩ := hg' 2
    refine ⟨8 * i, ?_⟩
    filter_upwards [hi, Filter.eventually_ge_atTop m] with n hn hmn
    have h2 : 2 ≤ (e n).sqrt.sqrt := hm n hmn
    have h3 : e n ≤ (e n).sqrt.sqrt ^ 8 := by
      by_contra hc
      have := hs (k := (e n).sqrt.sqrt + 1) (n := e n) (by
        refine le_trans ?_ (not_le.mp hc).le
        generalize (e n).sqrt.sqrt = q at h2
        calc (q + 1) ^ 4 ≤ (q * q) ^ 4 := Nat.pow_le_pow_left (by nlinarith) _
          _ = q ^ 8 := by ring)
      omega
    rw [pow_mul]
    exact hn.trans (Nat.pow_le_pow_left h3 _)

section Existence

/-- A set of labels realises all patterns, in the language of set theory. -/
private def RichIn (M : Set ZFSet.{u}) [TransitiveModel M] (A K X R O : ZFSet.{u}) : Prop :=
  ∀ y ∈ powersetIn M ZFSet.omega.{u}, y ⊆ A → (∀ a ∈ y, a ∉ X) → HasInjectionIn M y K →
    ∀ z ∈ powersetIn M ZFSet.omega.{u}, ∃ d ∈ O, ∀ a ∈ y, ZFSet.pair d a ∈ R ↔ a ∈ z

private theorem exists_set (s : Set ℕ) (hs : s.Finite) :
    ∃ y ∈ M, y ⊆ ZFSet.omega ∧ ∀ a : ℕ, zfNat.{u} a ∈ y ↔ a ∈ s := by
  obtain ⟨y, hy, h⟩ := finite_mem (V := M) (hs.image zfNat.{u})
    (Set.image_subset_iff.mpr fun n _ ↦ nat_mem n)
  refine ⟨y, hy, fun z hz ↦ ?_, fun a ↦ (h _).trans zfNat_injective.mem_set_image⟩
  obtain ⟨n, -, rfl⟩ := (h z).mp hz
  exact zfNat_mem_omega n

private theorem size_eq {y : ZFSet.{u}} (hy : y ⊆ ZFSet.omega) : size y = (nums y).encard := by
  rw [← zfNat_injective.encard_image]
  refine congrArg Set.encard (Set.ext fun z ↦ ⟨fun hz ↦ ?_, ?_⟩)
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hy hz)
    exact ⟨n, hz, rfl⟩
  · rintro ⟨n, hn, rfl⟩
    exact hn

private theorem injection_iff {y : ZFSet.{u}} (hy : y ∈ M) (hyω : y ⊆ ZFSet.omega) (K : ℕ) :
    HasInjectionIn M y (zfNat K) ↔ (nums y).encard ≤ K := by
  rw [hasInjectionIn_iff_size hy (nat_mem K) (size_zfNat K ▸ ENat.natCast_ne_top K), size_zfNat,
    size_eq hyω]

private theorem richIn_iff {P K : ℕ} {X R O : ZFSet.{u}} {r : ℕ → ℕ → Prop}
    (hO : O ⊆ ZFSet.omega) {E : Finset ℕ} (hE : ∀ a : ℕ, zfNat a ∈ X ↔ a ∈ E)
    (hR : ∀ d ∈ nums O, ∀ a < P, ZFSet.pair (zfNat d) (zfNat a) ∈ R ↔ r d a) :
    RichIn M (zfNat P) (zfNat K) X R O ↔ RichOff P r K E (nums O) := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  constructor
  · intro h s hs hsE hsc σ
    obtain ⟨y, hy, hyω, hyi⟩ := exists_set (M := M) (s : Set ℕ) s.finite_toSet
    obtain ⟨z, hz, hzω, hzi⟩ := exists_set (M := M) {a | a ∈ s ∧ σ a}
      (s.finite_toSet.subset fun a h ↦ h.1)
    have hn : nums y = s := Set.ext hyi
    obtain ⟨d, hd, hdy⟩ := h y ((mem_powersetIn hω).mpr ⟨hy, hyω⟩) (fun a ha ↦ by
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp (hyω ha)
        exact zfNat_mem_iff.mpr (Finset.mem_range.mp (hs ((hyi a).mp ha)))) (fun a ha hX ↦ by
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp (hyω ha)
        exact Finset.disjoint_left.mp hsE ((hyi a).mp ha) ((hE a).mp hX))
      ((injection_iff hy hyω K).mpr (by
        rw [hn, Set.encard_coe_eq_coe_finsetCard]
        exact_mod_cast hsc))
      z ((mem_powersetIn hω).mpr ⟨hz, hzω⟩)
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (hO hd)
    refine ⟨d, hd, fun a ha ↦ ?_⟩
    rw [← hR d hd a (Finset.mem_range.mp (hs ha)), hdy _ ((hyi a).mpr ha), hzi]
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨ha, h⟩⟩
  · intro h y hy hyP hyX hyK z hz
    obtain ⟨hy, hyω⟩ := (mem_powersetIn hω).mp hy
    have hle := (injection_iff hy hyω K).mp hyK
    have hf : (nums y).Finite := Set.encard_ne_top_iff.mp
      (ne_of_lt (hle.trans_lt (ENat.natCast_lt_top K)))
    obtain ⟨d, hd, hdy⟩ := h hf.toFinset (fun a ha ↦ by
        exact Finset.mem_range.mpr (zfNat_mem_iff.mp (hyP (hf.mem_toFinset.mp ha))))
      (Finset.disjoint_left.mpr fun a ha hE' ↦ hyX _ (hf.mem_toFinset.mp ha) ((hE a).mpr hE'))
      (by rw [hf.encard_eq_coe_toFinset_card] at hle; exact_mod_cast hle) (fun a ↦ zfNat a ∈ z)
    refine ⟨_, hd, fun a ha ↦ ?_⟩
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (hyω ha)
    exact (hR d hd a (zfNat_mem_iff.mp (hyP ha))).trans (hdy a (hf.mem_toFinset.mpr ha))

private theorem nums_zfNat (n : ℕ) : nums (zfNat.{u} n) = {d | d < n} :=
  Set.ext fun _ ↦ zfNat_mem_iff

/-- The families of sets of points can be chosen in the model. -/
private theorem exists_rich : ∃ ρ ∈ M, ∃ r : ℕ → ℕ → ℕ → Prop,
    (∀ j d a : ℕ, ZFSet.pair (zfNat.{u} j) (ZFSet.pair (zfNat d) (zfNat a)) ∈ ρ ↔ r j d a) ∧
    ∀ j, RichOff (Num.P j) (r j) (Num.m j + 1) ∅ {d | d < Num.N j} := by
  obtain ⟨ν, hν⟩ := exists_width_of_primrec (V := M) Num.primrec_N
  obtain ⟨π, hπ⟩ := exists_width_of_primrec (V := M) Num.primrec_P
  obtain ⟨μ, hμ⟩ := exists_width_of_primrec (V := M) Num.primrec_m_succ
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hν' := hν.mem
  have hπ' := hπ.mem
  have hμ' := hμ.mem
  have h0 := empty_mem M
  have hp := prod_mem hω hω
  have hi := definable_hasInjectionIn (V := M)
  have hpw := powersetIn_mem hω
  let Q (j R : ZFSet.{u}) := ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
    ZFSet.pair j n ∈ ν ∧ ZFSet.pair j p ∈ π ∧ ZFSet.pair j m ∈ μ ∧ RichIn M p m ∅ R n
  have hQ : Definable2 M Q := by unfold Q RichIn; zfdef [hi]
  have hQi (j : ℕ) (R : ZFSet.{u}) : Q (zfNat j) R ↔ RichOff (Num.P j)
      (fun d a ↦ ZFSet.pair (zfNat d) (zfNat a) ∈ R) (Num.m j + 1) ∅ {d | d < Num.N j} := by
    simp only [Q, exists_mem_omega, Width.pair_iff hν, Width.pair_iff hπ, Width.pair_iff hμ]
    rw [← nums_zfNat, ← richIn_iff (M := M) (X := ∅) (R := R)
      (fun z hz ↦ isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega _))
      (fun a ↦ iff_of_false (ZFSet.notMem_empty _) (Finset.notMem_empty _))
      fun _ _ _ _ ↦ Iff.rfl]
    grind
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hω (powersetIn_mem hp) hQ fun j hj ↦ by
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨r, hr⟩ := exists_family (Num.k_pos j) (Num.m j)
    have hfin : {z : ZFSet.{u} | ∃ d < Num.N j, ∃ a < Num.P j,
        z = ZFSet.pair (zfNat d) (zfNat a) ∧ r d a}.Finite :=
      (((Set.finite_lt_nat (Num.N j)).prod (Set.finite_lt_nat (Num.P j))).image
        fun q ↦ ZFSet.pair (zfNat.{u} q.1) (zfNat q.2)).subset (by
          rintro _ ⟨d, hd, a, ha, rfl, -⟩
          exact ⟨(d, a), ⟨hd, ha⟩, rfl⟩)
    obtain ⟨R, hR, hRi⟩ := finite_mem (V := M) hfin (by
      rintro _ ⟨d, -, a, -, rfl, -⟩
      exact pair_mem (nat_mem d) (nat_mem a))
    refine ⟨R, (mem_powersetIn hp).mpr ⟨hR, fun z hz ↦ ?_⟩, (hQi j R).mpr fun s hs hsE hsc σ ↦ ?_⟩
    · obtain ⟨d, -, a, -, rfl, -⟩ := (hRi z).mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega d, zfNat_mem_omega a⟩
    · obtain ⟨d, hd, h⟩ := hr s hs hsE hsc σ
      refine ⟨d, hd, fun a ha ↦ (Iff.trans ?_ (h a ha))⟩
      refine (hRi _).trans ?_
      constructor
      · rintro ⟨d', -, a', -, he, h⟩
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
        rwa [zfNat_injective h1, zfNat_injective h2]
      · exact fun h ↦ ⟨d, hd, a, Finset.mem_range.mp (hs ha), rfl, h⟩
  let r (j d a : ℕ) : Prop := ZFSet.pair (zfNat d) (zfNat a) ∈ apply F (zfNat j)
  refine ⟨_, pairSep_mem (P := fun j z ↦
    ∃ R ∈ powersetIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega),
    ZFSet.pair j R ∈ F ∧ z ∈ R) (by have := powersetIn_mem hp; zfdef) hω hp, r, fun j d a ↦ ?_,
    fun j ↦ (hQi j _).mp (hFs _ (zfNat_mem_omega j))⟩
  have hj := zfNat_mem_omega.{u} j
  have hFj := pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hj)
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, _, -, he, R, -, hR, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rwa [(isFunction_of_isFunc hFf).2 _ _ _ hR hFj] at h
  · intro h
    exact ⟨_, hj, _, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega d, zfNat_mem_omega a⟩, rfl, _,
      apply_mem_codomain hFf hj, hFj, h⟩

/-- The relation of being a big set of labels belongs to the model. -/
private theorem exists_big {ρ : ZFSet.{u}} (hρ : ρ ∈ M) {r : ℕ → ℕ → ℕ → Prop}
    (hr : ∀ j d a : ℕ, ZFSet.pair (zfNat.{u} j) (ZFSet.pair (zfNat d) (zfNat a)) ∈ ρ ↔ r j d a) :
    ∃ β ∈ M, ∀ (j n : ℕ) (O : ZFSet.{u}), ZFSet.pair (zfNat j) (ZFSet.pair (zfNat n) O) ∈ β ↔
      O ⊆ zfNat (Num.N j) ∧ Big (Num.P j) (r j) (Num.C j) (Num.m j) n (nums O) := by
  obtain ⟨ν, hν⟩ := exists_width_of_primrec (V := M) Num.primrec_N
  obtain ⟨π, hπ⟩ := exists_width_of_primrec (V := M) Num.primrec_P
  obtain ⟨μ, hμ⟩ := exists_width_of_primrec (V := M) Num.primrec_m_succ
  obtain ⟨κ, hκ, hκi⟩ := exists_graph_of_primrec (V := M) Num.primrec_C_pow
  obtain ⟨φ, hφ, hφi⟩ := exists_graph_of_primrec (V := M) Num.primrec_free
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hν' := hν.mem
  have hπ' := hπ.mem
  have hμ' := hμ.mem
  have hp := prod_mem hω hω
  have hi := definable_hasInjectionIn (V := M)
  have hpw := powersetIn_mem hω
  let F (j O P X : ZFSet.{u}) := ∀ a ∈ ZFSet.omega.{u}, a ∈ X ↔ a ∈ P ∧ ∀ d ∈ O, ∀ d' ∈ O,
    (ZFSet.pair j (ZFSet.pair d a) ∈ ρ ↔ ZFSet.pair j (ZFSet.pair d' a) ∈ ρ)
  let T (j n O : ZFSet.{u}) := ∃ N ∈ ZFSet.omega.{u}, ∃ P ∈ ZFSet.omega.{u}, ∃ c ∈ ZFSet.omega.{u},
    ∃ f ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair j N ∈ ν ∧ ZFSet.pair j P ∈ π ∧
      ZFSet.pair j m ∈ μ ∧ ZFSet.pair (ZFSet.pair j n) c ∈ κ ∧ ZFSet.pair (ZFSet.pair j n) f ∈ φ ∧
      O ⊆ N ∧ c ∈ m ∧ ∃ X ∈ powersetIn M ZFSet.omega.{u}, F j O P X ∧ HasInjectionIn M X f ∧
        ∃ R ∈ M, (∀ z ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega, z ∈ R ↔ ZFSet.pair j z ∈ ρ) ∧
          RichIn M P c X R O
  have hR : DefinablePred M (fun ρ ↦ RichIn M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
    unfold RichIn; zfdef [hi]
  have hT : Definable3 M T := by
    unfold T F
    zfdef [hi]
    exact (hR.reindex (fun | 0 => 5 | 1 => 4 | 2 => 1 | 3 => 0 | _ => 9)).of_iff
      fun _ _ ↦ Iff.rfl
  refine ⟨_, pairSep_mem (P := fun j q ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ O ∈ powersetIn M ZFSet.omega.{u},
    q = ZFSet.pair n O ∧ T j n O) (by zfdef [hT]) hω (prod_mem hω hpw), fun j n O ↦ ?_⟩
  have key (hO : O ∈ M) : T (zfNat j) (zfNat n) O ↔
      O ⊆ zfNat (Num.N j) ∧ Big (Num.P j) (r j) (Num.C j) (Num.m j) n (nums O) := by
    simp only [T, exists_mem_omega, Width.pair_iff hν, Width.pair_iff hπ, Width.pair_iff hμ, hκi,
    hφi]
    have hF {X : ZFSet.{u}} (hOω : O ⊆ ZFSet.omega) (hX : F (zfNat j) O (zfNat (Num.P j)) X)
        (a : ℕ) : zfNat a ∈ X ↔ a ∈ fixed (Num.P j) (r j) (nums O) := by
      rw [hX _ (zfNat_mem_omega a), mem_fixed, zfNat_mem_iff]
      refine and_congr_right fun _ ↦ ⟨fun h d hd d' hd' ↦ ?_, fun h d hd d' hd' ↦ ?_⟩
      · rw [← hr, ← hr]
        exact h _ hd _ hd'
      · obtain ⟨d, rfl⟩ := mem_omega_iff.mp (hOω hd)
        obtain ⟨d', rfl⟩ := mem_omega_iff.mp (hOω hd')
        rw [hr, hr]
        exact h d hd d' hd'
    have hRr {R : ZFSet.{u}} (hR : ∀ z ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega,
        z ∈ R ↔ ZFSet.pair (zfNat j) z ∈ ρ) (d a : ℕ) :
        ZFSet.pair (zfNat d) (zfNat a) ∈ R ↔ r j d a :=
      (hR _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega d, zfNat_mem_omega a⟩)).trans (hr j d a)
    constructor
    · rintro ⟨_, _, _, _, _, rfl, rfl, rfl, rfl, rfl, hON, hc, X, hX, hXF, hXf, R, -, hRi, hRO⟩
      obtain ⟨hX, hXω⟩ := (mem_powersetIn hω).mp hX
      have hOω : O ⊆ ZFSet.omega := fun z hz ↦
        isOrdinal_omega.isTransitive.mem_trans (hON hz) (zfNat_mem_omega _)
      have hfix := hF hOω hXF
      have hn : nums X = fixed (Num.P j) (r j) (nums O) := Set.ext hfix
      have hcard := (injection_iff hX hXω _).mp hXf
      rw [hn, Set.encard_coe_eq_coe_finsetCard] at hcard
      have hcard' : (fixed (Num.P j) (r j) (nums O)).card ≤ 2 * Num.m j - 2 * Num.C j ^ n := by
        exact_mod_cast hcard
      have hc' := zfNat_mem_iff.mp hc
      exact ⟨hON, (richIn_iff hOω hfix fun d _ a _ ↦ hRr hRi d a).mp hRO, by omega⟩
    · rintro ⟨hON, hB⟩
      have hOω : O ⊆ ZFSet.omega := fun z hz ↦
        isOrdinal_omega.isTransitive.mem_trans (hON hz) (zfNat_mem_omega _)
      obtain ⟨X, hX, hXω, hXi⟩ := exists_set (M := M)
        (fixed (Num.P j) (r j) (nums O) : Set ℕ) (Finset.finite_toSet _)
      have hcard := hB.card
      have hn : nums X = fixed (Num.P j) (r j) (nums O) := Set.ext hXi
      refine ⟨_, _, _, _, _, rfl, rfl, rfl, rfl, rfl, hON, zfNat_mem_iff.mpr (by omega), X,
        (mem_powersetIn hω).mpr ⟨hX, hXω⟩, fun a ha ↦ ?_, (injection_iff hX hXω _).mpr ?_,
        part ρ (zfNat j), part_mem hρ (nat_mem j), fun z hz ↦ mem_part.trans (and_iff_right hz), ?_⟩
      · obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
        rw [hXi, Finset.mem_coe, mem_fixed, zfNat_mem_iff]
        refine and_congr_right fun _ ↦ ⟨fun h d hd d' hd' ↦ ?_, fun h d hd d' hd' ↦ ?_⟩
        · obtain ⟨d, rfl⟩ := mem_omega_iff.mp (hOω hd)
          obtain ⟨d', rfl⟩ := mem_omega_iff.mp (hOω hd')
          rw [hr, hr]
          exact h d hd d' hd'
        · rw [← hr, ← hr]
          exact h _ hd _ hd'
      · rw [hn, Set.encard_coe_eq_coe_finsetCard]
        exact_mod_cast (by omega : _ ≤ 2 * Num.m j - 2 * Num.C j ^ n)
      · exact (richIn_iff hOω hXi fun d _ a _ ↦
          hRr (fun z hz ↦ mem_part.trans (and_iff_right hz)) d a).mpr hB.rich
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, _, -, he, _, -, O', hO', he', h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact (key ((mem_powersetIn hω).mp hO').1).mp h
  · intro h
    obtain ⟨O', hO', hO'ω, hi'⟩ := exists_set (M := M) (nums O)
      ((Set.finite_lt_nat (Num.N j)).subset fun d hd ↦ zfNat_mem_iff.mp (h.1 hd))
    have hOω : O ⊆ ZFSet.omega := fun z hz ↦
      isOrdinal_omega.isTransitive.mem_trans (h.1 hz) (zfNat_mem_omega _)
    obtain rfl : O' = O := by
      refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
      · obtain ⟨d, rfl⟩ := mem_omega_iff.mp (hO'ω hz)
        exact (hi' d).mp hz
      · obtain ⟨d, rfl⟩ := mem_omega_iff.mp (hOω hz)
        exact (hi' d).mpr hz
    have hO := (mem_powersetIn hω).mpr ⟨hO', hO'ω⟩
    exact ⟨_, zfNat_mem_omega j, _, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hO⟩, rfl, _,
      zfNat_mem_omega n, _, hO, rfl, (key hO').mpr h⟩

/-- Parameters are given by a notion of big sets of labels in the model and a family of functions
which avoids slaloms. -/
theorem exists_params_of_family {x : ZFSet.{u}} (hx : IsFamily M Num.P x)
    (hxa : Avoiding M Num.s x) {r : ℕ → ℕ → ℕ → Prop} {N : ℕ → ℕ}
    (sys : MeasuredQSet.System Num.P N Num.C r)
    (hfix : ∀ j, fixed (Num.P j) (r j) {d | d < N j} = ∅) (hpos : ∀ j, 0 < sys.fix j)
    (hle : ∀ j, ((j + 1) * ((∏ i ∈ Finset.range (j + 1), N i) * sys.fix j * (j + 1))) ^ (j + 2) ≤
      Num.s' j) {ν ρ β : ZFSet.{u}} (hν : Width M N ν) (hρ : ρ ∈ M)
    (hr : ∀ j d a : ℕ, ZFSet.pair (zfNat j) (ZFSet.pair (zfNat d) (zfNat a)) ∈ ρ ↔ r j d a)
    (hβ : β ∈ M) (hβi : ∀ (j n : ℕ) (O : ZFSet.{u}),
      ZFSet.pair (zfNat j) (ZFSet.pair (zfNat n) O) ∈ β ↔
        O ⊆ zfNat (N j) ∧ sys.Big j n (nums O)) :
    ∃ D : Params M, D.r = r ∧ D.N = N ∧ D.sys ≍ sys ∧ D.x = x := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 := aleph1In_mem (M := M)
  have hxM := hx.mem
  have hνM := hν.mem
  refine ⟨⟨r, N, sys, hfix, hpos, hle, ν, hν, β, hβ, hβi, x, hx, hxa, _, pairSep_mem (P := fun q d ↦
    ∃ l ∈ aleph1In M, ∃ j ∈ ZFSet.omega.{u}, q = ZFSet.pair l j ∧ ∃ a ∈ ZFSet.omega.{u},
      ZFSet.pair l (ZFSet.pair j a) ∈ x ∧ (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair j n ∈ ν ∧ d ∈ n) ∧
        ZFSet.pair j (ZFSet.pair d a) ∈ ρ) (by zfdef) (prod_mem h1 hω) hω, fun l j d ↦ ?_⟩,
    rfl, rfl, HEq.rfl, rfl⟩
  have key : (∃ a ∈ ZFSet.omega.{u}, ZFSet.pair l (ZFSet.pair (zfNat j) a) ∈ x ∧
      (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat j) n ∈ ν ∧ zfNat d ∈ n) ∧
        ZFSet.pair (zfNat j) (ZFSet.pair (zfNat d) a) ∈ ρ) ↔
      ∃ a, ZFSet.pair l (ZFSet.pair (zfNat j) (zfNat a)) ∈ x ∧ d < N j ∧ r j d a := by
    simp only [exists_mem_omega, Width.pair_iff hν, hr, exists_eq_left, zfNat_mem_iff]
  rw [← key, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, _, -, he, _, -, _, -, he', h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact h
  · rintro ⟨a, ha, hax, h⟩
    have hl := (ZFSet.pair_mem_prod.mp (hx.sub hax)).1
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hl, zfNat_mem_omega j⟩, _, zfNat_mem_omega d, rfl, l, hl, _,
      zfNat_mem_omega j, rfl, a, ha, hax, h⟩

/-- Parameters are given by a notion of big sets of labels in the model, under CH. -/
theorem exists_params_of (hCH : CHIn M) {r : ℕ → ℕ → ℕ → Prop} {N : ℕ → ℕ}
    (sys : MeasuredQSet.System Num.P N Num.C r)
    (hfix : ∀ j, fixed (Num.P j) (r j) {d | d < N j} = ∅) (hpos : ∀ j, 0 < sys.fix j)
    (hle : ∀ j, ((j + 1) * ((∏ i ∈ Finset.range (j + 1), N i) * sys.fix j * (j + 1))) ^ (j + 2) ≤
      Num.s' j) {ν ρ β : ZFSet.{u}} (hν : Width M N ν) (hρ : ρ ∈ M)
    (hr : ∀ j d a : ℕ, ZFSet.pair (zfNat j) (ZFSet.pair (zfNat d) (zfNat a)) ∈ ρ ↔ r j d a)
    (hβ : β ∈ M) (hβi : ∀ (j n : ℕ) (O : ZFSet.{u}),
      ZFSet.pair (zfNat j) (ZFSet.pair (zfNat n) O) ∈ β ↔
        O ⊆ zfNat (N j) ∧ sys.Big j n (nums O)) :
    ∃ D : Params M, D.r = r ∧ D.N = N ∧ D.sys ≍ sys := by
  obtain ⟨π, hπ⟩ := exists_width_of_primrec (V := M) Num.primrec_P
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := M) Num.primrec_s
  obtain ⟨x, hx, hxa⟩ := exists_avoiding hCH hσ hπ Num.mul_s_lt
  obtain ⟨D, h1, h2, h3, -⟩ := exists_params_of_family hx hxa sys hfix hpos hle hν hρ hr hβ hβi
  exact ⟨D, h1, h2, h3⟩

/-- **Existence of the parameters.** -/
theorem exists_params (hCH : CHIn M) : Nonempty (Params M) := by
  obtain ⟨ρ, hρ, r, hr, hrich⟩ := exists_rich (M := M)
  obtain ⟨β, hβ, hβi⟩ := exists_big hρ hr
  obtain ⟨ν, hν⟩ := exists_width_of_primrec (V := M) Num.primrec_N
  obtain ⟨D, -⟩ := exists_params_of hCH (MeasuredQSet.plainSystem hrich)
    (fun j ↦ Finset.subset_empty.mp ((hrich j).fixed_subset (by omega)))
    (fun j ↦ Nat.mul_pos two_pos (Num.one_le_m j)) Num.pow_W_le hν hρ hr hβ
    fun j n O ↦ (hβi j n O).trans <| and_congr_right fun h ↦
      (and_iff_right fun _ hd ↦ zfNat_mem_iff.mp (h hd)).symm
  exact ⟨D⟩

end Existence

end TopologyByExample.Forcing.CreatureQSet
