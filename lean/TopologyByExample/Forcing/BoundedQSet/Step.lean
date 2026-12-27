/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Extend
public import TopologyByExample.Forcing.Submodels.CountableModel
import Mathlib.Order.Filter.Finite
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Souslin.Levels

/-!
# Extending coding conditions inside a countable submodel

Let `N` be a countable elementary submodel and `δ = N ∩ ω₁`. The row `B δ` of the tower has gaps
longer than the values of any function in `N`. Consequently a condition of `N` can be extended
inside `N` so as to decide a set of `N` without defining it at the points of `B δ` beyond a certain
number `m`, and with prescribed new values at the points of `B δ` below `m`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing PPointLimit

/-- The condition `r` has at `k` the value of the characteristic function of `w`. -/
def Follows (e r w k : ZFSet.{u}) : Prop :=
  (k ∈ w → Has e r k (zfNat 1)) ∧ (k ∉ w → Has e r k ∅)

/-- The condition `r` decides `D`, leaves `F` free, and has new values given by `w` below `m`. -/
def Reaches (C e p F D m w r : ZFSet.{u}) : Prop :=
  r ⊆ p ∧ (∀ k ∈ F, Free e r k) ∧ Decided C e D F r ∧
    ∀ k ∈ m, k ∉ F → Free e p k → Follows e r w k

/-- The condition `r` moreover is defined almost everywhere on the row `l` of `A`, and nowhere on
the row `i` of `B` beyond `z`. -/
def Body (C A B e p F D l i m z w r : ZFSet.{u}) : Prop :=
  Reaches C e p F D m w r ∧ (Ev fun k ↦ ZFSet.pair l k ∈ A → ¬Free e r k) ∧
    ∀ k ∈ ZFSet.omega.{u}, z ⊆ k → ZFSet.pair i k ∈ B → Free e r k

/-- The bound `z` serves for all sets of values below `m`. -/
def Bound (V : Set ZFSet.{u}) [TransitiveModel V] (C A B e p F D l i m z : ZFSet.{u}) : Prop :=
  ∀ w ∈ powersetIn V ZFSet.omega.{u}, w ⊆ m → ∃ r ∈ C, Body C A B e p F D l i m z w r

/-- The operations for finding conditions inside a submodel. -/
structure StepClosed (V : Set ZFSet.{u}) [TransitiveModel V] (N C A B e : ZFSet.{u}) : Prop where
  first : ClosedSections N (aleph1In V) [C, powersetIn V ZFSet.omega, powersetIn V C, aleph1In V]
    fun ν ↦ ∀ m ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u},
      Bound V C A B e (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) m z
  second : ClosedSections N (aleph1In V)
    [aleph1In V, C, powersetIn V ZFSet.omega, powersetIn V C, aleph1In V] fun ν ↦
      Ev fun x ↦ ZFSet.pair (ν 0) x ∈ B → ∃ z ∈ ZFSet.omega.{u},
        Bound V C A B e (ν 2) (ν 3) (ν 4) (ν 5) (ν 1) (insert x x) z ∧
          ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair (ν 0) y ∈ B → x ∈ y → z ⊆ y
  third : ClosedSections N C
    [powersetIn V ZFSet.omega, ZFSet.omega, ZFSet.omega, aleph1In V, C, powersetIn V ZFSet.omega,
      powersetIn V C, aleph1In V] fun ν ↦
      Body C A B e (ν 5) (ν 6) (ν 7) (ν 8) (ν 4) (ν 3) (ν 2) (ν 1) (ν 0)

/-- A single parameter makes all operations available. -/
theorem exists_stepCode {V : Set ZFSet.{u}} [TransitiveModel V] {C A B e : ZFSet.{u}} (hC : C ∈ V)
    (hA : A ∈ V) (hB : B ∈ V) (he : e ∈ V) :
    ∃ c ∈ V, ∀ θ N, Model V θ N → c ∈ N → StepClosed V N C A B e := by
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hn1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hPω := powersetIn_mem hω
  have hPC := powersetIn_mem hC
  have hh := definable_has he
  have hf := definable_free he
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := V) (domains := [C, powersetIn V ZFSet.omega,
      powersetIn V C, aleph1In V]) h1 (by simp [hC, hPω, hPC, h1])
    (R := fun ν ↦ ∀ m ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u},
      Bound V C A B e (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) m z)
    (by unfold Bound Body Reaches Decided Follows Ev; zfdef [hh, hf])
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := V) (domains := [aleph1In V, C,
      powersetIn V ZFSet.omega, powersetIn V C, aleph1In V]) h1 (by simp [hC, hPω, hPC, h1])
    (R := fun ν ↦ Ev fun x ↦ ZFSet.pair (ν 0) x ∈ B → ∃ z ∈ ZFSet.omega.{u},
        Bound V C A B e (ν 2) (ν 3) (ν 4) (ν 5) (ν 1) (insert x x) z ∧
          ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair (ν 0) y ∈ B → x ∈ y → z ⊆ y)
    (by unfold Bound Body Reaches Decided Follows Ev; zfdef [hh, hf])
  obtain ⟨T₃, h₃, hT₃⟩ := code_sections (V := V) (domains := [powersetIn V ZFSet.omega,
      ZFSet.omega, ZFSet.omega, aleph1In V, C, powersetIn V ZFSet.omega, powersetIn V C,
      aleph1In V]) hC (by simp [hC, hPω, hPC, h1, hω])
    (R := fun ν ↦ Body C A B e (ν 5) (ν 6) (ν 7) (ν 8) (ν 4) (ν 3) (ν 2) (ν 1) (ν 0))
    (by unfold Body Reaches Decided Follows Ev; zfdef [hh, hf])
  refine ⟨_, pair_mem h₁ (pair_mem h₂ h₃), fun θ N hm hN ↦ ?_⟩
  obtain ⟨n₁, hN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  obtain ⟨n₂, n₃⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  exact ⟨hT₁ θ N hm n₁, hT₂ θ N hm n₂, hT₃ θ N hm n₃⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y p F D l θ N : ZFSet.{u}}

/-- A finite set in the model is countable there. -/
theorem countable_of_size {X : ZFSet.{u}} (hX : X ∈ V) {n : ℕ} (h : size X ≤ n) :
    IsCountableIn V X := by
  have hn : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
  refine hasInjectionIn_trans hX hn omega_mem ((hasInjectionIn_iff_size hX hn ?_).mpr ?_)
    (hasInjectionIn_of_subset hn ((isOrdinal_omega).isTransitive _ (zfNat_mem_omega n)))
  · rw [size_zfNat]; exact ENat.natCast_ne_top n
  · rwa [size_zfNat]

/-- There are finitely many subsets of a natural number. -/
theorem size_subsets (m : ℕ) : size (powersetIn V (zfNat.{u} m)) ≤ (2 ^ m : ℕ) := by
  rw [size_powersetIn]; norm_cast

/-- A set of natural numbers below a number is a subset of that number in the model. -/
theorem mem_subsets {w : ZFSet.{u}} {m : ℕ} (hw : w ∈ V) (h : w ⊆ zfNat m) :
    w ∈ powersetIn V (zfNat.{u} m) :=
  (mem_powersetIn (trans omega_mem (zfNat_mem_omega m))).mpr ⟨hw, h⟩

/-- Properties holding from some number on, for each subset of a natural number, hold for all of
them from some number on. -/
theorem uniform_nat {m : ℕ} {R : ZFSet.{u} → ℕ → Prop}
    (h : ∀ w ∈ powersetIn V (zfNat.{u} m), ∀ᶠ n in Filter.atTop, R w n) :
    ∀ᶠ n in Filter.atTop, ∀ w ∈ powersetIn V (zfNat.{u} m), R w n := by
  have hf : {w | w ∈ powersetIn V (zfNat.{u} m)}.Finite := Set.encard_ne_top_iff.mp
    (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (size_subsets (V := V) m))
  exact (Filter.eventually_all_finite hf).mpr h

namespace Setting

variable (S : Setting V B A e Y)

include S

/-- One index bounds the conditions reached with all finite sets of values. -/
private theorem exists_index (hp : p ∈ Cnd V B A e Y) (hF : F ∈ V) (hD : D ∈ V)
    (hl : l ∈ aleph1In V) {m₀ : ℕ} (hFm : F ⊆ zfNat m₀)
    (h : ∀ m : ℕ, ∀ w ∈ powersetIn V ZFSet.omega.{u}, w ⊆ zfNat m →
      ∃ r ∈ Cnd V B A e Y, Reaches (Cnd V B A e Y) e p F D (zfNat m) w r) :
    ∃ i ∈ aleph1In V, ∀ m : ℕ, ∃ z : ℕ,
      Bound V (Cnd V B A e Y) A B e p F D l i (zfNat m) (zfNat z) := by
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hn1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hC := S.memC
  have hpV := trans hC hp
  have hlV := trans h1 hl
  have hB := S.memB
  have hA := S.memA
  have hh := definable_has S.meme
  have hf := definable_free S.meme
  have ho := isOrdinal_aleph1In (M := V)
  let R m w i := ∃ r ∈ Cnd V B A e Y, Reaches (Cnd V B A e Y) e p F D m w r ∧
    (Ev fun k ↦ ZFSet.pair l k ∈ A → ¬Free e r k) ∧ Ev fun k ↦ ZFSet.pair i k ∈ B → Free e r k
  have hR : Definable3 V R := by unfold R Reaches Decided Follows Ev; zfdef [hh, hf]
  have hmono {m w i j} (hij : i ∈ j) (hj : j ∈ aleph1In V) (h : R m w i) : R m w j := by
    obtain ⟨r, hr, h₁, h₂, h₃⟩ := h
    exact ⟨r, hr, h₁, h₂, ev_iff.mpr (S.coding.index_mono hj (.inr hij) (ev_iff.mp h₃))⟩
  have hstep (m : ℕ) : ∃ i ∈ aleph1In V, ∀ w ∈ powersetIn V (zfNat.{u} m), R (zfNat m) w i := by
    have hmV : zfNat.{u} m ∈ V := trans hω (zfNat_mem_omega m)
    have hPm := powersetIn_mem hmV
    obtain ⟨α, hα, hb⟩ := exists_countable_bound (N := V) hPm
      (countable_of_size hPm (size_subsets m)) (R := R (zfNat m)) (by zfdef [hR]) fun w hw ↦ by
        obtain ⟨hwV, hwm⟩ := (mem_powersetIn hmV).mp hw
        obtain ⟨r, hr, hrp, hrF, hrD, hrw⟩ := h m w ((mem_powersetIn hω).mpr ⟨hwV, fun k hk ↦
          isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) (hwm hk)⟩) hwm
        obtain ⟨q, hq, hqr, hqF, hql⟩ := S.coding.exists_decide hr hF hl hFm
        obtain ⟨i, hi, hiq⟩ := (S.mem_iff.mp hq).2.2.2.2.1
        exact ⟨i, hi, q, hq, ⟨fun _ h ↦ hrp (hqr h), fun k hk ↦ hqF k
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) (hFm hk)) (fun _ ↦ hk) (hrF k hk),
          fun t ht htq ↦ hrD t ht fun _ h ↦ hqr (htq h), fun k hk hkF hkp ↦
            ⟨fun h ↦ ((hrw k hk hkF hkp).1 h).mono hqr, fun h ↦ ((hrw k hk hkF hkp).2 h).mono hqr⟩⟩,
          ev_iff.mpr hql, hiq⟩
    exact ⟨α, hα, fun w hw ↦ by
      obtain ⟨i, hi, h⟩ := hb w hw
      exact hmono hi hα h⟩
  obtain ⟨α, hα, hb⟩ := exists_countable_bound (N := V) hω isCountableIn_omega
    (R := fun m i ↦ ∀ w ∈ powersetIn V ZFSet.omega.{u}, w ⊆ m → R m w i)
    (by have := powersetIn_mem hω; zfdef [hR]) fun m hm ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨i, hi, h⟩ := hstep m
      exact ⟨i, hi, fun w hw hwm ↦ h w (mem_subsets ((mem_powersetIn hω).mp hw).1 hwm)⟩
  refine ⟨α, hα, fun m ↦ ?_⟩
  obtain ⟨i, hi, hm⟩ := hb _ (zfNat_mem_omega m)
  have hmV : zfNat.{u} m ∈ V := trans hω (zfNat_mem_omega m)
  obtain ⟨z, hz⟩ := (uniform_nat (V := V) (m := m) (R := fun w z ↦ ∃ r ∈ Cnd V B A e Y,
    Body (Cnd V B A e Y) A B e p F D l α (zfNat m) (zfNat z) w r) fun w hw ↦ by
      obtain ⟨hwV, hwm⟩ := (mem_powersetIn hmV).mp hw
      obtain ⟨r, hr, h₁, h₂, h₃⟩ := hmono hi hα (hm w ((mem_powersetIn hω).mpr ⟨hwV, fun k hk ↦
        isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) (hwm hk)⟩) hwm)
      obtain ⟨n, hn⟩ := Filter.eventually_atTop.mp (ev_iff.mp h₃)
      filter_upwards [Filter.eventually_ge_atTop n] with z hz
      refine ⟨r, hr, h₁, h₂, fun k hk hzk hkB ↦ ?_⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact hn k (hz.trans (zfNat_subset_iff.mp hzk)) hkB).exists
  exact ⟨z, fun w hw hwm ↦ hz w (mem_subsets ((mem_powersetIn hω).mp hw).1 hwm)⟩

/-- **The extension step.** If below all finite modifications of a condition `p` of the submodel `N`
the set `D` can be decided, then beyond some number `m` this can be done in `N` without values on
the row of the tower at the height of `N`, whatever values are prescribed on that row below `m`. -/
theorem exists_step (hm : Model V θ N) (hcl : StepClosed V N (Cnd V B A e Y) A B e)
    (hp : p ∈ Cnd V B A e Y) (hpN : p ∈ N) (hD : D ⊆ Cnd V B A e Y) (hDN : D ∈ N)
    (hl : l ∈ aleph1In V) (hlN : l ∈ N) {m₀ : ℕ} (hF : F ∈ V) (hFm : F ⊆ zfNat m₀)
    (h : ∀ m : ℕ, ∀ w ∈ powersetIn V ZFSet.omega.{u}, w ⊆ zfNat m →
      ∃ r ∈ Cnd V B A e Y, Reaches (Cnd V B A e Y) e p F D (zfNat m) w r) :
    ∃ m : ℕ, ∀ t ∈ V, ∃ r ∈ N, r ∈ Cnd V B A e Y ∧ r ⊆ p ∧ (∀ k ∈ F, Free e r k) ∧
      Decided (Cnd V B A e Y) e D F r ∧
      (∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → ¬Free e r (zfNat k)) ∧
      ∀ k : ℕ, ZFSet.pair (Model.height V N) (zfNat k) ∈ B → ¬Free e r (zfNat k) →
        k < m ∧ (Free e p (zfNat k) → Follows e r t (zfNat k)) := by
  have hω := omega_mem (M := V)
  have hn1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hC := S.memC
  have hωN : ∀ n : ℕ, zfNat.{u} n ∈ N := fun n ↦ elemSubmodel_omega_subset hm.mem hm.regular
    hm.omega hm.elem.2.2 ⟨p, hpN⟩ (zfNat_mem_omega n)
  have hfin {w : ZFSet.{u}} {n : ℕ} (hw : w ⊆ zfNat n) : w ∈ N := by
    refine hm.finite_mem hpN (Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top ?_ (size_mono hw)))
      fun z hz ↦ ?_
    · rw [size_zfNat]; exact ENat.natCast_ne_top n
    · obtain ⟨k, -, rfl⟩ := mem_zfNat_nat_iff.mp (hw hz)
      exact hωN k
  have hsub {w : ZFSet.{u}} {n : ℕ} (hwV : w ∈ V) (hw : w ⊆ zfNat n) :
      w ∈ powersetIn V ZFSet.omega := (mem_powersetIn hω).mpr ⟨hwV, fun k hk ↦
        isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) (hw hk)⟩
  have hDV := hm.trans hDN
  have hFP := hsub hF hFm
  have hFN := hfin hFm
  have hDP : D ∈ powersetIn V (Cnd V B A e Y) := (mem_powersetIn hC).mpr ⟨hDV, hD⟩
  have hδ := hm.height_mem
  -- the index of all conditions
  obtain ⟨i, hiN, hi⟩ := hm.pick (hcl.first [p, F, D, l] (.cons ⟨hpN, hp⟩ (.cons ⟨hFN, hFP⟩
    (.cons ⟨hDN, hDP⟩ (.cons ⟨hlN, hl⟩ .nil))))) (by
      obtain ⟨i, hi, h⟩ := S.exists_index hp hF hDV hl hFm h
      refine ⟨i, ZFSet.mem_sep.mpr ⟨hi, fun m hm ↦ ?_⟩⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨z, hz⟩ := h m
      exact ⟨_, zfNat_mem_omega z, hz⟩)
  obtain ⟨hi1, hi⟩ := ZFSet.mem_sep.mp hi
  replace hi : ∀ m ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u},
    Bound V (Cnd V B A e Y) A B e p F D l i m z := hi
  -- a row with gaps longer than the bounds
  obtain ⟨j, hjN, hj⟩ := hm.pick (hcl.second [i, p, F, D, l] (.cons ⟨hiN, hi1⟩ (.cons ⟨hpN, hp⟩
    (.cons ⟨hFN, hFP⟩ (.cons ⟨hDN, hDP⟩ (.cons ⟨hlN, hl⟩ .nil)))))) (by
      have hiV := hm.trans hiN
      have hpV := hm.trans hpN
      have hlV := hm.trans hlN
      have hA := S.memA
      have hB := S.memB
      have hPω := powersetIn_mem hω
      have hh := definable_has S.meme
      have hf := definable_free S.meme
      obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (P := fun x z ↦
        Bound V (Cnd V B A e Y) A B e p F D l i (insert x x) z) hω hω
        (by unfold Bound Body Reaches Decided Follows Ev; zfdef [hh, hf])
        fun x hx ↦ hi _ (ZFSet.omega_succ hx)
      obtain ⟨j, hj, hjg⟩ := S.tower.2.2.2.2 g hg hgf
      refine ⟨j, ZFSet.mem_sep.mpr ⟨hj, ?_⟩⟩
      obtain ⟨m, hm, hjg⟩ := hjg
      refine ⟨m, hm, fun x hx hmx hxB ↦ ⟨_, apply_mem_codomain hgf hx, hgs x hx,
        fun y hy hyB hxy ↦ ?_⟩⟩
      exact (isOrdinal_omega.mem hy).isTransitive _ (hjg x hx hmx hxB y hy hyB hxy _
        (apply_mem_codomain hgf hx) (pair_apply_mem (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ hx))))
  obtain ⟨hj1, hj⟩ := ZFSet.mem_sep.mp hj
  replace hj : Ev fun x ↦ ZFSet.pair j x ∈ B → ∃ z ∈ ZFSet.omega.{u},
        Bound V (Cnd V B A e Y) A B e p F D l i (insert x x) z ∧
          ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair j y ∈ B → x ∈ y → z ⊆ y := hj
  -- a point of the row at the height of the submodel
  have hrow {i} (hiN : i ∈ N) (hi : i ∈ aleph1In V) :=
    ev_iff.mp (S.tower.1 _ hδ i (ZFSet.mem_inter.mpr ⟨hiN, hi⟩))
  obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp ((hrow hiN hi1).and ((hrow hjN hj1).and
    ((ev_iff.mp (S.tower.2.1 _ hδ)).and (ev_iff.mp hj))))
  obtain ⟨x, hx, hax, hxA⟩ := S.tower.2.2.2.1 _ hδ _ (zfNat_mem_omega a)
  obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
  have hax := zfNat_subset_iff.mp hax
  obtain ⟨-, hxj, hxB, hz⟩ := ha x hax
  obtain ⟨z, hzω, hz, hgap⟩ := hz (hxj (hxB hxA))
  replace hz : Bound V (Cnd V B A e Y) A B e p F D l i (zfNat (x + 1)) z := hz
  refine ⟨x + 1, fun t ht ↦ ?_⟩
  have htV : t ∩ zfNat (x + 1) ∈ V :=
    TransitiveModel.inter_mem ht (trans hω (zfNat_mem_omega _))
  have hts : t ∩ zfNat (x + 1) ⊆ zfNat (x + 1) := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨r, hrN, hr⟩ := hm.pick (hcl.third
    [t ∩ zfNat (x + 1), z, zfNat (x + 1), i, p, F, D, l]
    (.cons ⟨hfin hts, hsub htV hts⟩ (.cons ⟨elemSubmodel_omega_subset hm.mem hm.regular
    hm.omega hm.elem.2.2 ⟨p, hpN⟩ hzω, hzω⟩ (.cons ⟨hωN _, zfNat_mem_omega _⟩ (.cons ⟨hiN, hi1⟩
    (.cons ⟨hpN, hp⟩ (.cons ⟨hFN, hFP⟩ (.cons ⟨hDN, hDP⟩ (.cons ⟨hlN, hl⟩ .nil))))))))) (by
      obtain ⟨r, hr, h⟩ := hz _ (hsub htV hts) hts
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, h⟩⟩)
  obtain ⟨hr, ⟨hrp, hrF, hrD, hrt⟩, hrl, hrz⟩ := ZFSet.mem_sep.mp hr
  replace hrz : ∀ k ∈ ZFSet.omega.{u}, z ⊆ k → ZFSet.pair i k ∈ B → Free e r k := hrz
  replace hrt : ∀ k ∈ zfNat (x + 1), k ∉ F → Free e p k →
    Follows e r (t ∩ zfNat (x + 1)) k := hrt
  refine ⟨r, hrN, hr, hrp, hrF, hrD, ev_iff.mp hrl, fun k hkB hkr ↦ ?_⟩
  have hkx : k < x + 1 := by
    by_contra hlt
    have hxk : x < k := by omega
    obtain ⟨h₁, h₂, -, -⟩ := ha k (by omega)
    exact hkr (hrz _ (zfNat_mem_omega k) (hgap _ (zfNat_mem_omega k) (h₂ hkB)
      (zfNat_mem_iff.mpr hxk)) (h₁ hkB))
  refine ⟨hkx, fun hkp ↦ ?_⟩
  have hk := zfNat_mem_iff.{u}.mpr hkx
  obtain ⟨h₁, h₀⟩ := hrt _ hk (fun hkF ↦ hkr (hrF _ hkF)) hkp
  exact ⟨fun h ↦ h₁ (ZFSet.mem_inter.mpr ⟨h, hk⟩),
    fun h ↦ h₀ fun h' ↦ h (ZFSet.mem_inter.mp h').1⟩

end Setting

end TopologyByExample.Forcing.BoundedQSet
