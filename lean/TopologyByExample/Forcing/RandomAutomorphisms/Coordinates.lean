/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Homogeneity
public import TopologyByExample.Forcing.FilterMiller.Calculus
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure

/-!
# Sequences of coordinates in the ground model

Let `κ` be a cardinal of the transitive model `M`. A sequence of coordinates is an injection of the
natural numbers into `κ` which belongs to `M`. This file has the constructions with such sequences:
subsequences, the sequence with the values of two disjoint sequences, a sequence which avoids a set
of `M` of size less than `κ`, the permutation of `κ` which exchanges two disjoint sequences, and an
injection of `κ` into itself whose range is the complement of a sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller

/-- The sequence `a` is an injection of `ω` into `κ` which belongs to `M`. -/
@[expose] def Coord (M : Set ZFSet.{u}) (κ : ZFSet.{u}) (a : ℕ → ZFSet.{u}) : Prop :=
  ∃ e ∈ M, IsInjection ZFSet.omega κ e ∧ ∀ i, a i = apply e (zfNat i)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ μ S : ZFSet.{u}} {a b : ℕ → ZFSet.{u}}

omit [TransitiveModel M] in
theorem Coord.injective (h : Coord M κ a) : a.Injective := by
  obtain ⟨e, -, he, ha⟩ := h
  exact fun i j hij ↦ place_injective he (by rwa [ha, ha] at hij)

omit [TransitiveModel M] in
theorem Coord.mem (h : Coord M κ a) (i : ℕ) : a i ∈ κ := by
  obtain ⟨e, -, he, ha⟩ := h
  exact ha i ▸ apply_mem_codomain he.1 (zfNat_mem_omega i)

omit [TransitiveModel M] in
theorem Coord.countable [Countable M] : {a | Coord M κ a}.Countable := by
  refine (Set.countable_range fun e : M ↦ fun i ↦ apply e.val (zfNat i)).mono ?_
  rintro a ⟨e, he, -, ha⟩
  exact ⟨⟨e, he⟩, (funext ha).symm⟩

private theorem pair_mem_iff' {e : ZFSet.{u}} (he : IsInjection ZFSet.omega κ e) {i : ℕ}
    {ξ : ZFSet.{u}} : ZFSet.pair (zfNat i) ξ ∈ e ↔ ξ = apply e (zfNat i) :=
  ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc he.1) h).symm, fun h ↦ h ▸ pair_place he i⟩

/-- A definable injective sequence belongs to the model. -/
private theorem Coord.of_definable (hκ : κ ∈ M) (hm : ∀ i, a i ∈ κ) (hi : a.Injective)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 M P)
    (h : ∀ i ξ, P (zfNat i) ξ ↔ ξ = a i) : Coord M κ a := by
  obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable (M := M) omega_mem hκ hP
    fun i hi ↦ by
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact ⟨_, hm i, (h i _).mpr rfl⟩
  have ha (i : ℕ) : apply e (zfNat i) = a i := (h i _).mp (hes _ (zfNat_mem_omega i))
  refine ⟨e, he, ⟨hef, fun x hx y hy z _ h1 h2 ↦ ?_⟩, fun i ↦ (ha i).symm⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hx
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hy
  have hf := isFunction_of_isFunc hef
  have := (apply_eq_of_mem hf h1).trans (apply_eq_of_mem hf h2).symm
  rw [ha, ha] at this
  rw [hi this]

/-- A definable function on the natural numbers belongs to the model. -/
private theorem exists_graph (t : ℕ → ℕ)
    (ht : Term M (fun ρ : ℕ → ZFSet.{u} ↦ t (de ℕ (ρ 0)))) :
    ∃ D ∈ M, ∀ m n : ℕ, ZFSet.pair (zfNat m) (zfNat n) ∈ D ↔ n = t m := by
  obtain ⟨D, hD, hDf, hDs⟩ := exists_selector_of_definable (M := M) omega_mem omega_mem
    (P := fun x y ↦ de ℕ y = t (de ℕ x))
    (by
      have h1 : Term M (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 1)) := .ofDef (.var 1)
      exact h1.eq ht) fun x hx ↦ ⟨zfNat (t (de ℕ x)), zfNat_mem_omega _, by
        exact de_en.{u} (α := ℕ) _⟩
  have hde (n : ℕ) : de ℕ (zfNat.{u} n) = n := de_en.{u} (α := ℕ) n
  refine ⟨D, hD, fun m n ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · have := hDs _ (zfNat_mem_omega m)
    rwa [apply_eq_of_mem (isFunction_of_isFunc hDf) h, hde, hde] at this
  · have h1 := hDs _ (zfNat_mem_omega m)
    have h2 := pair_apply_mem (isFunction_of_isFunc hDf)
      ((dom_eq_of_isFunc hDf).symm ▸ zfNat_mem_omega m)
    obtain ⟨k, hk⟩ := mem_omega_iff.mp (apply_mem_codomain hDf (zfNat_mem_omega m))
    rw [hk, hde, hde] at h1
    rwa [hk, h1, ← h] at h2

/-- A subsequence given by a definable function. -/
theorem Coord.comp (hκ : κ ∈ M) (h : Coord M κ a) {t : ℕ → ℕ} (hi : t.Injective)
    (ht : Term M (fun ρ : ℕ → ZFSet.{u} ↦ t (de ℕ (ρ 0)))) : Coord M κ (a ∘ t) := by
  have hinj := h.injective
  have hm := h.mem
  obtain ⟨e, he, hei, ha⟩ := h
  obtain ⟨D, hD, hDt⟩ := exists_graph t ht
  refine .of_definable hκ (fun i ↦ hm _) (hinj.comp hi)
    (P := fun x ξ ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair x n ∈ D ∧ ZFSet.pair n ξ ∈ e)
    (by zfdef) fun i ξ ↦ ⟨?_, ?_⟩
  · rintro ⟨n, hn, h1, h2⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain rfl := (hDt _ _).mp h1
    rw [Function.comp_apply, ha, (pair_mem_iff' hei).mp h2]
  · rintro rfl
    exact ⟨_, zfNat_mem_omega (t i), (hDt _ _).mpr rfl, (pair_mem_iff' hei).mpr (ha _)⟩

/-- The end of a sequence. -/
theorem Coord.tail (hκ : κ ∈ M) (h : Coord M κ a) (k : ℕ) : Coord M κ fun i ↦ a (k + i) :=
  h.comp hκ (t := fun i ↦ k + i) (add_right_injective k) (by rdef)

/-- The sequence `a 0, b 0, a 1, b 1, …`. -/
@[expose] def interleave (a b : ℕ → ZFSet.{u}) (i : ℕ) : ZFSet.{u} :=
  if i % 2 = 0 then a (i / 2) else b (i / 2)

theorem interleave_even (i : ℕ) : interleave a b (2 * i) = a i := by simp [interleave]

theorem interleave_odd (i : ℕ) : interleave a b (2 * i + 1) = b i := by
  simp [interleave, Nat.add_mod, Nat.mul_add_div]

theorem range_interleave : Set.range (interleave a b) = Set.range a ∪ Set.range b := by
  ext ξ
  constructor
  · rintro ⟨i, rfl⟩
    obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' i
    · exact .inl ⟨k, (interleave_even k).symm⟩
    · exact .inr ⟨k, (interleave_odd k).symm⟩
  · rintro (⟨k, rfl⟩ | ⟨k, rfl⟩)
    · exact ⟨_, interleave_even k⟩
    · exact ⟨_, interleave_odd k⟩

theorem Coord.interleave (hκ : κ ∈ M) (ha : Coord M κ a) (hb : Coord M κ b)
    (hab : ∀ i j, a i ≠ b j) : Coord M κ (interleave a b) := by
  have hai := ha.injective
  have hbi := hb.injective
  have ham := ha.mem
  have hbm := hb.mem
  obtain ⟨e, he, hei, hea⟩ := ha
  obtain ⟨f, hf, hfi, hfb⟩ := hb
  obtain ⟨D, hD, hDt⟩ := exists_graph (M := M) (fun i ↦ 2 * i) (by rdef)
  obtain ⟨E, hE, hEt⟩ := exists_graph (M := M) (fun i ↦ 2 * i + 1) (by rdef)
  refine .of_definable hκ (fun i ↦ ?_) (fun i j h ↦ ?_)
    (P := fun x ξ ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}), (ZFSet.pair n x ∈ D ∧ ZFSet.pair n ξ ∈ e) ∨
      (ZFSet.pair n x ∈ E ∧ ZFSet.pair n ξ ∈ f)) (by zfdef) fun i ξ ↦ ⟨?_, ?_⟩
  · obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' i
    · exact interleave_even (a := a) (b := b) k ▸ ham k
    · exact interleave_odd (a := a) (b := b) k ▸ hbm k
  · obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' i <;> obtain ⟨l, rfl | rfl⟩ := Nat.even_or_odd' j <;>
    simp only [interleave_even, interleave_odd] at h
    · rw [hai h]
    · exact (hab _ _ h).elim
    · exact (hab _ _ h.symm).elim
    · rw [hbi h]
  · rintro ⟨n, hn, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ <;> obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    · rw [(hDt _ _).mp h1, interleave_even, hea, (pair_mem_iff' hei).mp h2]
    · rw [(hEt _ _).mp h1, interleave_odd, hfb, (pair_mem_iff' hfi).mp h2]
  · rintro rfl
    obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' i
    · exact ⟨_, zfNat_mem_omega k, .inl ⟨(hDt _ _).mpr rfl, (pair_mem_iff' hei).mpr
        ((interleave_even k).trans (hea k))⟩⟩
    · exact ⟨_, zfNat_mem_omega k, .inr ⟨(hEt _ _).mpr rfl, (pair_mem_iff' hfi).mpr
        ((interleave_odd k).trans (hfb k))⟩⟩

/-! ### Changes of the coordinates -/

/-- Replace the values of one sequence by those of another one. -/
private theorem exists_patch (hκ : κ ∈ M) (ha : Coord M κ a) (hb : Coord M κ b)
    (hr : Set.range b ⊆ Set.range a) :
    ∃ j ∈ M, IsInjection κ κ j ∧ (∀ i, apply j (a i) = b i) ∧
      ∀ ξ ∈ κ, ξ ∉ Set.range a → apply j ξ = ξ := by
  have hai := ha.injective
  have hbi := hb.injective
  have ham := ha.mem
  have hbm := hb.mem
  obtain ⟨e, he, hei, hea⟩ := ha
  obtain ⟨f, hf, hfi, hfb⟩ := hb
  let P (ξ η : ZFSet.{u}) : Prop := (∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair n ξ ∈ e ∧
    ZFSet.pair n η ∈ f) ∨ ξ = η ∧ ¬ ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair n ξ ∈ e
  have h1 (i : ℕ) (η : ZFSet.{u}) : P (a i) η ↔ η = b i := by
    constructor
    · rintro (⟨n, hn, h1, h2⟩ | ⟨-, h⟩)
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        have : a i = a n := ((pair_mem_iff' hei).mp h1).trans (hea n).symm
        rw [hai this, hfb, (pair_mem_iff' hfi).mp h2]
      · exact (h ⟨_, zfNat_mem_omega i, (pair_mem_iff' hei).mpr (hea i)⟩).elim
    · rintro rfl
      exact .inl ⟨_, zfNat_mem_omega i, (pair_mem_iff' hei).mpr (hea i),
        (pair_mem_iff' hfi).mpr (hfb i)⟩
  have h2 (ξ η : ZFSet.{u}) (hξ : ξ ∉ Set.range a) : P ξ η ↔ ξ = η := by
    have h : ¬ ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair n ξ ∈ e := by
      rintro ⟨n, hn, h⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact hξ ⟨n, (hea n).trans ((pair_mem_iff' hei).mp h).symm⟩
    refine ⟨?_, fun h' ↦ .inr ⟨h', h⟩⟩
    rintro (⟨n, hn, h', -⟩ | ⟨h', -⟩)
    · exact (h ⟨n, hn, h'⟩).elim
    · exact h'
  obtain ⟨j, hj, hjf, hjs⟩ := exists_selector_of_definable (M := M) hκ hκ (P := P)
    (by unfold P; zfdef) fun ξ hξ ↦ by
      by_cases h : ξ ∈ Set.range a
      · obtain ⟨i, rfl⟩ := h
        exact ⟨_, hbm i, (h1 i _).mpr rfl⟩
      · exact ⟨ξ, hξ, (h2 ξ ξ h).mpr rfl⟩
  have h3 (i : ℕ) : apply j (a i) = b i := (h1 i _).mp (hjs _ (ham i))
  have h4 (ξ) (hξ : ξ ∈ κ) (h : ξ ∉ Set.range a) : apply j ξ = ξ :=
    ((h2 _ _ h).mp (hjs ξ hξ)).symm
  refine ⟨j, hj, ⟨hjf, fun ξ hξ η hη z _ hz hz' ↦ ?_⟩, h3, h4⟩
  have hjj := isFunction_of_isFunc hjf
  have h5 := (apply_eq_of_mem hjj hz).trans (apply_eq_of_mem hjj hz').symm
  by_cases h : ξ ∈ Set.range a <;> by_cases h' : η ∈ Set.range a
  · obtain ⟨i, rfl⟩ := h
    obtain ⟨k, rfl⟩ := h'
    rw [h3, h3] at h5
    rw [hbi h5]
  · obtain ⟨i, rfl⟩ := h
    rw [h3, h4 η hη h'] at h5
    exact (h' (hr ⟨i, h5⟩)).elim
  · obtain ⟨i, rfl⟩ := h'
    rw [h3, h4 ξ hξ h] at h5
    exact (h (hr ⟨i, h5.symm⟩)).elim
  · rwa [h4 ξ hξ h, h4 η hη h'] at h5

/-- An injection of `κ` into itself whose range is the complement of the sequence `a`. -/
theorem exists_omit (hκ : κ ∈ M) (ha : Coord M κ a) (hb : Coord M κ b) (hab : ∀ i j, a i ≠ b j) :
    ∃ j ∈ M, IsInjection κ κ j ∧ ∀ ξ ∈ κ, (∃ η ∈ κ, apply j η = ξ) ↔ ξ ∉ Set.range a := by
  have hd := ha.interleave hκ hb hab
  have hrb : Set.range b ⊆ Set.range (RandomAutomorphisms.interleave a b) := by
    rw [range_interleave]
    exact Set.subset_union_right
  obtain ⟨j, hj, hji, h1, h2⟩ := exists_patch hκ hd hb hrb
  refine ⟨j, hj, hji, fun ξ hξ ↦ ⟨?_, fun h ↦ ?_⟩⟩
  · rintro ⟨η, hη, rfl⟩ ⟨k, hk⟩
    by_cases h : η ∈ Set.range (RandomAutomorphisms.interleave a b)
    · obtain ⟨i, rfl⟩ := h
      rw [h1] at hk
      exact hab _ _ hk
    · rw [h2 η hη h] at hk
      exact h (range_interleave ▸ .inl ⟨k, hk⟩)
  · by_cases h' : ξ ∈ Set.range b
    · obtain ⟨i, rfl⟩ := h'
      exact ⟨_, hd.mem i, h1 i⟩
    · refine ⟨ξ, hξ, h2 ξ hξ ?_⟩
      rw [range_interleave]
      exact fun h'' ↦ h''.elim h h'

/-- A permutation of `κ` which exchanges two disjoint sequences. -/
theorem exists_swap (hκ : κ ∈ M) (ha : Coord M κ a) (hb : Coord M κ b) (hab : ∀ i j, a i ≠ b j) :
    ∃ j ∈ M, IsBijection κ κ j ∧ (∀ i, apply j (a i) = b i) ∧ (∀ i, apply j (b i) = a i) ∧
      ∀ ξ ∈ κ, ξ ∉ Set.range a → ξ ∉ Set.range b → apply j ξ = ξ := by
  have hd := ha.interleave hκ hb hab
  have hd' := hb.interleave hκ ha fun i j h ↦ hab j i h.symm
  obtain ⟨j, hj, hji, h1, h2⟩ := exists_patch hκ hd hd' (by
    rw [range_interleave, range_interleave, Set.union_comm])
  have h3 (i : ℕ) : apply j (a i) = b i := by
    simpa only [interleave_even] using h1 (2 * i)
  have h4 (i : ℕ) : apply j (b i) = a i := by
    simpa only [interleave_odd] using h1 (2 * i + 1)
  have h5 (ξ) (hξ : ξ ∈ κ) (h : ξ ∉ Set.range a) (h' : ξ ∉ Set.range b) : apply j ξ = ξ := by
    refine h2 ξ hξ ?_
    rw [range_interleave]
    exact fun h'' ↦ h''.elim h h'
  refine ⟨j, hj, ⟨hji, hji.1, fun ξ hξ ↦ ?_⟩, h3, h4, h5⟩
  have key {η : ZFSet.{u}} (hη : η ∈ κ) (h : apply j η = ξ) :
      ∃ η ∈ κ, ZFSet.pair η ξ ∈ j := ⟨η, hη, h ▸ pair_apply_mem (isFunction_of_isFunc hji.1)
    ((dom_eq_of_isFunc hji.1).symm ▸ hη)⟩
  by_cases h : ξ ∈ Set.range a
  · obtain ⟨i, rfl⟩ := h
    exact key (hb.mem i) (h4 i)
  · by_cases h' : ξ ∈ Set.range b
    · obtain ⟨i, rfl⟩ := h'
      exact key (ha.mem i) (h3 i)
    · exact key hξ (h5 ξ hξ h h')

/-! ### Avoiding small sets -/

/-- The set `S` belongs to `M` and has size at most `μ` there. -/
@[expose] def Small (M : Set ZFSet.{u}) (μ S : ZFSet.{u}) : Prop := S ∈ M ∧ HasInjectionIn M S μ

section Small

variable (hμM : μ ∈ M) (hμc : IsCardinalIn M μ) (hωμ : ZFSet.omega ⊆ μ)
include hμM hμc hωμ

theorem Small.union {T : ZFSet.{u}} (hS : Small M μ S) (hT : Small M μ T) :
    Small M μ (S ∪ T) :=
  ⟨union_mem hS.1 hT.1, hasInjectionIn_union_of_card hμM hμc hωμ hS.1 hT.1 hS.2 hT.2⟩

omit hμc in
theorem small_of_countable (hS : S ∈ M) (h : IsCountableIn M S) : Small M μ S :=
  ⟨hS, hasInjectionIn_trans hS omega_mem hμM h (hasInjectionIn_of_subset omega_mem hωμ)⟩

omit hμc in
/-- The values of a sequence of coordinates form a small set. -/
theorem Coord.small (ha : Coord M κ a) :
    ∃ R, Small M μ R ∧ ∀ ξ, ξ ∈ R ↔ ξ ∈ Set.range a := by
  obtain ⟨e, he, hei, hea⟩ := ha
  have hr (ξ : ZFSet.{u}) : ξ ∈ ran e ↔ ξ ∈ Set.range a := by
    rw [mem_ran]
    constructor
    · rintro ⟨x, hx⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hei.1.1 hx)).1
      exact ⟨n, (hea n).trans ((pair_mem_iff' hei).mp hx).symm⟩
    · rintro ⟨n, rfl⟩
      exact ⟨_, (pair_mem_iff' hei).mpr (hea n)⟩
  refine ⟨ran e, small_of_countable hμM hωμ (ran_mem he) ?_, hr⟩
  refine isCountableIn_of_hasSurjectionIn (ran_mem he) omega_mem ⟨e, he, ⟨fun z hz ↦ ?_,
    hei.1.2⟩, fun y hy ↦ ?_⟩ isCountableIn_omega
  · obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hei.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
  · obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hei.1.1 hx)).1, hx⟩

/-- **Fresh coordinates.** Some sequence of coordinates avoids a given small set. -/
theorem exists_coord_notMem (hκ : κ ∈ M) (hκc : IsCardinalIn M κ) (hμ : μ ∈ κ)
    (hS : Small M μ S) : ∃ a, Coord M κ a ∧ ∀ i, a i ∉ S := by
  have hB : κ \ S ∈ M := sdiff_mem hκ hS.1
  have hbig : ¬ IsCountableIn M (κ \ S) := fun hc ↦ by
    have h1 := hS.union hμM hμc hωμ (small_of_countable hμM hωμ hB hc)
    refine hκc.2 μ hμ (hasInjectionIn_trans hκ h1.1 hμM (hasInjectionIn_of_subset hκ ?_) h1.2)
    intro ξ hξ
    by_cases h : ξ ∈ S
    · exact ZFSet.mem_union.mpr (.inl h)
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sdiff.mpr ⟨hξ, h⟩))
  obtain ⟨e, he, hei⟩ := hasInjectionIn_trans omega_mem aleph1In_mem hB
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    (hasInjectionIn_aleph1_of_not_isCountableIn hB hbig)
  refine ⟨fun i ↦ apply e (zfNat i), ⟨e, he, ⟨⟨fun z hz ↦ ?_, hei.1.2⟩, ?_⟩, fun _ ↦ rfl⟩,
    fun i ↦ (ZFSet.mem_sdiff.mp (apply_mem_codomain hei.1 (zfNat_mem_omega i))).2⟩
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hei.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.mem_sdiff.mp hy).1⟩
  · exact fun x hx y hy z _ h h' ↦
      hei.2 x hx y hy z (ZFSet.pair_mem_prod.mp (hei.1.1 h)).2 h h'

end Small

end TopologyByExample.RandomAutomorphisms
