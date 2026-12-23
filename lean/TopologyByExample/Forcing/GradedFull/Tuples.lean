/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.Rows
public import TopologyByExample.Forcing.OstaszewskiFull.Basic
public import TopologyByExample.Forcing.BoundedQSet.Coding
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Graded finite sets

Let `T` be a system of neighbourhoods on `ω₁` and `B` a tower. A graded finite set `(x, i, z, E)`
consists of a number `x`, the final segment of the row `i` of `B` from `z` on, and a finite set `E`
of countable ordinals. We define the relation which says that `x` is at least `m` and that `E`
misses finitely many sets of the system, and the set of hits for a countable submodel: those graded
sets in the submodel whose row almost contains the row at the height of the submodel, with the
number `x` as a bound, and whose finite set lies in a given neighbourhood.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit SubOstaszewski

/-- A graded finite set. -/
def Tup (x i z E : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair x (ZFSet.pair i (ZFSet.pair z E))

theorem tup_inj {x i z E x' i' z' E' : ZFSet.{u}} :
    Tup x i z E = Tup x' i' z' E' ↔ x = x' ∧ i = i' ∧ z = z' ∧ E = E' := by
  simp [Tup, ZFSet.pair_inj]

/-- The final segment from `z` on of the row `i` is contained in that from `z'` on of `i'`. -/
def Below (B i z i' z' : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, z ⊆ k → ZFSet.pair i k ∈ B → z' ⊆ k ∧ ZFSet.pair i' k ∈ B

variable (V : Set ZFSet.{u}) [TransitiveModel V]

/-- The graded finite sets. -/
noncomputable def graded : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega (ZFSet.prod (aleph1In V) (ZFSet.prod ZFSet.omega (finSets V)))

/-- The numbers with a finite set of indices. -/
noncomputable def rows : ZFSet.{u} := ZFSet.prod ZFSet.omega (codes V)

/-- The graded finite sets in a row. -/
noncomputable def rel (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ c ∈ codes V, ∃ x ∈ ZFSet.omega.{u},
    ∃ i ∈ aleph1In V, ∃ z ∈ ZFSet.omega.{u}, ∃ E ∈ finSets V,
      w = ZFSet.pair (ZFSet.pair m c) (Tup x i z E) ∧ m ⊆ x ∧ Miss V T c E)
    (ZFSet.prod (rows V) (graded V))

/-- The hits at the height `δ` of the submodel `N`, for a list `L` of numbers with a point and the
number of a neighbourhood. -/
noncomputable def hitSet (T B N δ L : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ ZFSet.omega.{u},
    ∃ i ∈ aleph1In V, ∃ z ∈ ZFSet.omega.{u}, ∃ E ∈ finSets V,
      w = ZFSet.pair n (Tup x i z E) ∧ Tup x i z E ∈ N ∧ Below B δ (insert x x) i z ∧
      ∃ k ∈ ZFSet.omega.{u}, ∃ a ∈ aleph1In V, ∃ m ∈ ZFSet.omega.{u},
        ZFSet.pair n (ZFSet.pair k (ZFSet.pair a m)) ∈ L ∧ k ⊆ x ∧ Near T a m E)
    (ZFSet.prod ZFSet.omega (graded V))

variable {V} {T B N L x i z E x' i' z' E' m c n δ : ZFSet.{u}}

theorem mem_graded : Tup x i z E ∈ graded V ↔
    x ∈ ZFSet.omega ∧ i ∈ aleph1In V ∧ z ∈ ZFSet.omega ∧ E ∈ finSets V := by
  simp [Tup, graded]

theorem exists_tup {w : ZFSet.{u}} (hw : w ∈ graded V) : ∃ x ∈ ZFSet.omega, ∃ i ∈ aleph1In V,
    ∃ z ∈ ZFSet.omega, ∃ E ∈ finSets V, w = Tup x i z E := by
  obtain ⟨x, hx, _, hw₁, rfl⟩ := ZFSet.mem_prod.mp hw
  obtain ⟨i, hi, _, hw₂, rfl⟩ := ZFSet.mem_prod.mp hw₁
  obtain ⟨z, hz, E, hE, rfl⟩ := ZFSet.mem_prod.mp hw₂
  exact ⟨x, hx, i, hi, z, hz, E, hE, rfl⟩

theorem pair_mem_rel : ZFSet.pair (ZFSet.pair m c) (Tup x i z E) ∈ rel V T ↔
    (m ∈ ZFSet.omega ∧ c ∈ codes V) ∧ Tup x i z E ∈ graded V ∧ m ⊆ x ∧ Miss V T c E := by
  refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
  · rintro ⟨h, m', _, c', _, x', _, i', _, z', _, E', _, he, h1, h2⟩
    obtain ⟨he, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl, rfl, rfl⟩ := tup_inj.mp he'
    obtain ⟨h3, h4⟩ := ZFSet.pair_mem_prod.mp h
    exact ⟨ZFSet.pair_mem_prod.mp h3, h4, h1, h2⟩
  · rintro ⟨⟨hm, hc⟩, h, h1, h2⟩
    obtain ⟨hx, hi, hz, hE⟩ := mem_graded.mp h
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hc⟩, h⟩, m, hm, c, hc, x, hx, i,
      hi, z, hz, E, hE, rfl, h1, h2⟩

theorem pair_mem_hitSet : ZFSet.pair n (Tup x i z E) ∈ hitSet V T B N δ L ↔
    n ∈ ZFSet.omega ∧ Tup x i z E ∈ graded V ∧ Tup x i z E ∈ N ∧ Below B δ (insert x x) i z ∧
      ∃ k ∈ ZFSet.omega.{u}, ∃ a ∈ aleph1In V, ∃ m ∈ ZFSet.omega.{u},
        ZFSet.pair n (ZFSet.pair k (ZFSet.pair a m)) ∈ L ∧ k ⊆ x ∧ Near T a m E := by
  refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
  · rintro ⟨h, n', _, x', _, i', _, z', _, E', _, he, h'⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl, rfl, rfl⟩ := tup_inj.mp he'
    obtain ⟨h3, h4⟩ := ZFSet.pair_mem_prod.mp h
    exact ⟨h3, h4, h'⟩
  · rintro ⟨hn, h, h'⟩
    obtain ⟨hx, hi, hz, hE⟩ := mem_graded.mp h
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hn, h⟩, n, hn, x, hx, i, hi, z, hz, E, hE, rfl, h'⟩

theorem graded_mem : graded V ∈ V :=
  prod_mem omega_mem (prod_mem aleph1In_mem (prod_mem omega_mem finSets_mem))

theorem rows_mem : rows V ∈ V := prod_mem omega_mem codes_mem

theorem rel_mem (hT : T ∈ V) : rel V T ∈ V := by
  have h1 := aleph1In_mem (M := V)
  have h2 := omega_mem (M := V)
  have h3 := codes_mem (N := V)
  have h4 := finSets_mem (N := V)
  have h5 := definable_miss hT
  unfold rel Tup
  exact sep_mem_of_definable (by zfdef [h5]) (prod_mem rows_mem graded_mem)

theorem hitSet_mem (hT : T ∈ V) (hB : B ∈ V) (hN : N ∈ V) (hδ : δ ∈ V) (hL : L ∈ V) :
    hitSet V T B N δ L ∈ V := by
  have h1 := aleph1In_mem (M := V)
  have h2 := omega_mem (M := V)
  have h4 := finSets_mem (N := V)
  have h5 := definable_near hT
  unfold hitSet Tup Below
  exact sep_mem_of_definable (by zfdef [h5]) (prod_mem omega_mem graded_mem)

theorem Below.refl : Below B i z i z := fun _ _ h h' ↦ ⟨h, h'⟩

theorem Below.trans {i'' z'' : ZFSet.{u}} (h : Below B i z i' z') (h' : Below B i' z' i'' z'') :
    Below B i z i'' z'' := fun k hk h1 h2 ↦
  let ⟨h3, h4⟩ := h k hk h1 h2
  h' k hk h3 h4

/-- Hits remain hits if the number, the row and the finite set are improved. -/
theorem hit_slide (h : ZFSet.pair n (Tup x i z E) ∈ hitSet V T B N δ L)
    (hN : Tup x' i' z' E' ∈ N) (hI : Tup x' i' z' E' ∈ graded V) (hx : x ⊆ x') (hE : E' ⊆ E)
    (hb : Below B i z i' z') : ZFSet.pair n (Tup x' i' z' E') ∈ hitSet V T B N δ L := by
  obtain ⟨hn, -, -, h1, k, hk, a, ha, m, hm, h2, h3, h4⟩ := pair_mem_hitSet.mp h
  refine pair_mem_hitSet.mpr ⟨hn, hI, hN, fun l hl hxl hlB ↦ ?_, k, hk, a, ha, m, hm, h2,
    fun _ h ↦ hx (h3 h), fun b hb ↦ h4 b (hE hb)⟩
  refine h1.trans hb l hl (fun y hy ↦ hxl ?_) hlB
  have hxo := (mem_graded.mp (pair_mem_hitSet.mp h).2.1).1
  obtain ⟨x, rfl⟩ := mem_omega_iff.mp hxo
  obtain ⟨x', rfl⟩ := mem_omega_iff.mp (mem_graded.mp hI).1
  exact zfNat_subset_iff.mpr (Nat.succ_le_succ (zfNat_subset_iff.mp hx)) hy

/-- Finitely many graded sets in a row have a common improvement in this row. -/
theorem exists_join (hB : ∀ i ∈ aleph1In V, ∀ j ∈ i, BoundedQSet.Ev fun k ↦
      ZFSet.pair i k ∈ B → ZFSet.pair j k ∈ B)
    {Φ : Set ZFSet.{u}} (hf : Φ.Finite)
    (hΦ : ∀ w ∈ Φ, w ∈ graded V ∧ ZFSet.pair (ZFSet.pair m c) w ∈ rel V T) :
    ∃ i ∈ aleph1In V, ∃ z ∈ ZFSet.omega, ∃ E ∈ finSets V, Miss V T c E ∧
      ∀ x' i' z' E', Tup x' i' z' E' ∈ Φ → m ⊆ x' ∧ E' ⊆ E ∧ Below B i z i' z' := by
  have ho := isOrdinal_aleph1In (M := V)
  induction Φ, hf using Set.Finite.induction_on with
  | empty =>
    exact ⟨∅, omega_subset_alephNatIn 1 ZFSet.omega_zero, ∅, ZFSet.omega_zero, ∅,
      mem_finSets.mpr ⟨ZFSet.empty_subset _, by simp⟩, fun x hx ↦ (ZFSet.notMem_empty x hx).elim,
      fun _ _ _ _ h ↦ h.elim⟩
  | @insert w Φ _ _ ih =>
    obtain ⟨i, hi, z, hz, E, hE, hmi, h⟩ := ih fun w hw ↦ hΦ w (.inr hw)
    obtain ⟨hw, hwe⟩ := hΦ w (.inl rfl)
    obtain ⟨x₁, hx₁, i₁, hi₁, z₁, hz₁, E₁, hE₁, rfl⟩ := exists_tup hw
    obtain ⟨-, -, hmx, hmE⟩ := pair_mem_rel.mp hwe
    obtain ⟨j, hj, hij, hij₁⟩ : ∃ j ∈ aleph1In V, (i = j ∨ i ∈ j) ∧ (i₁ = j ∨ i₁ ∈ j) := by
      rcases (ho.mem hi).mem_trichotomous (ho.mem hi₁) with h | h | h
      exacts [⟨i₁, hi₁, .inr h, .inl rfl⟩, ⟨i₁, hi₁, .inl h, .inl rfl⟩, ⟨i, hi, .inl rfl, .inr h⟩]
    have key {i} (hij : i = j ∨ i ∈ j) :
        ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair j (zfNat k) ∈ B → ZFSet.pair i (zfNat k) ∈ B := by
      rcases hij with rfl | hij
      · exact .of_forall fun _ h ↦ h
      · exact BoundedQSet.ev_iff.mp (hB j hj i hij)
    obtain ⟨y, rfl⟩ := mem_omega_iff.mp hz
    obtain ⟨y₁, rfl⟩ := mem_omega_iff.mp hz₁
    obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp ((key hij).and (key hij₁))
    obtain ⟨hEs, hEf⟩ := mem_finSets.mp hE
    obtain ⟨hEs₁, hEf₁⟩ := mem_finSets.mp hE₁
    have hb : ∀ {i y'}, (∀ k ≥ a, ZFSet.pair j (zfNat k) ∈ B → ZFSet.pair i (zfNat k) ∈ B) →
        y' ≤ max a (max y y₁) → Below B j (zfNat (max a (max y y₁))) i (zfNat y') := by
      intro i y' h hy k hk hzk hkB
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      have := zfNat_subset_iff.mp hzk
      exact ⟨zfNat_subset_iff.mpr (hy.trans this), h k ((le_max_left _ _).trans this) hkB⟩
    refine ⟨j, hj, zfNat (max a (max y y₁)), zfNat_mem_omega _, E ∪ E₁, mem_finSets.mpr
      ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (@hEs x) (@hEs₁ x), ?_⟩, fun x hx ↦
        (ZFSet.mem_union.mp hx).elim (hmi x) (hmE x), fun x' i' z' E' h' ↦ ?_⟩
    · exact (hEf.union hEf₁).subset fun x hx ↦ ZFSet.mem_union.mp hx
    rcases h' with h' | h'
    · obtain ⟨rfl, rfl, rfl, rfl⟩ := tup_inj.mp h'
      exact ⟨hmx, fun x hx ↦ ZFSet.mem_union.mpr (.inr hx),
        hb (y' := y₁) (fun k hk ↦ (ha k hk).2) (by omega)⟩
    · obtain ⟨h1, h2, h3⟩ := h _ _ _ _ h'
      exact ⟨h1, fun x hx ↦ ZFSet.mem_union.mpr (.inl (h2 hx)),
        (hb (y' := y) (fun k hk ↦ (ha k hk).1) (by omega)).trans h3⟩

section Transfer

variable {M : Set ZFSet.{u}} [TransitiveModel M] (h1 : aleph1In V = aleph1In M)

include h1

theorem graded_congr : graded V = graded M := by
  unfold graded
  rw [h1, finSets_congr h1]

theorem rows_congr : rows V = rows M := by
  unfold rows
  rw [codes_congr h1]

theorem rel_congr : rel V T = rel M T := by
  unfold rel
  simp only [rows_congr h1, graded_congr h1, codes_congr h1, finSets_congr h1, miss_congr h1, h1]

theorem hitSet_congr : hitSet V T B N δ L = hitSet M T B N δ L := by
  unfold hitSet
  simp only [graded_congr h1, finSets_congr h1, h1]

end Transfer

end TopologyByExample.Forcing.GradedFull
