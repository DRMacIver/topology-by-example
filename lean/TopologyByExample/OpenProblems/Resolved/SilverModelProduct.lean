/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Cardinals.Countable
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# The countable support product of Silver forcings

A condition is its set of triples (coordinate, place, bit). Its domain as a relation
is exactly its support. This is the side-by-side forcing of Chodounský and Guzmán,
*There are no P-points in Silver extensions*, Theorem 7.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel
open ZFSet (pair)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ p q i n b c : ZFSet.{u}}

/-- Possible entries in one row. -/
def entries : ZFSet.{u} := ZFSet.prod ZFSet.omega (zfNat 2)

/-- The set of entries is absolute. -/
theorem entries_mem : entries.{u} ∈ M := prod_mem omega_mem (trans omega_mem (zfNat_mem_omega 2))

/-- Position `n` in row `i` is still undecided. -/
def Free (p i n : ZFSet.{u}) : Prop :=
  ∀ b ∈ zfNat 2, pair i (pair n b) ∉ p

/-- A countable support of partial binary functions with infinitely many free places each. -/
structure Cond (M : Set ZFSet.{u}) (κ p : ZFSet.{u}) : Prop where
  /-- The relation belongs to the ground model. -/
  mem : p ∈ M
  /-- The coordinate, place and bit ranges. -/
  sub : p ⊆ ZFSet.prod κ entries
  /-- The support is countable in the ground model. -/
  count : IsCountableIn M (dom p)
  /-- No place gets two distinct bits. -/
  unique : ∀ ⦃i n b c⦄, pair i (pair n b) ∈ p → pair i (pair n c) ∈ p → b = c
  /-- Each row has unboundedly many free places. -/
  free : ∀ i, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ Free p i n

omit [TransitiveModel M] in
/-- A condition's support is a subset of the index set. -/
theorem Cond.support (hp : Cond M κ p) : dom p ⊆ κ := by
  intro x hx
  obtain ⟨y, hy⟩ := mem_dom.mp hx
  exact (ZFSet.pair_mem_prod.mp (hp.sub hy)).1

/-- Characterization relative to a fixed ambient set of triples. -/
def Valid (M : Set ZFSet.{u}) (κ p : ZFSet.{u}) : Prop :=
  IsCountableIn M (dom p) ∧
  (∀ i ∈ κ, ∀ n ∈ ZFSet.omega, ∀ b ∈ zfNat 2, ∀ c ∈ zfNat 2,
    pair i (pair n b) ∈ p → pair i (pair n c) ∈ p → b = c) ∧
  ∀ i ∈ κ, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ Free p i n

/-- The set of conditions in the model. -/
def conditions (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Valid M κ) (powersetIn M (ZFSet.prod κ entries))

/-- The condition test is internal to the model. -/
theorem conditions_mem (hk : κ ∈ M) : conditions M κ ∈ M := by
  have htwo : zfNat.{u} 2 ∈ M := trans omega_mem (zfNat_mem_omega 2)
  have hd : Definable1 M (Valid M κ) := by
    have hc : Definable1 M fun p ↦ IsCountableIn M (dom p) :=
      (DefinablePred.ex ((Delta0Pred.isDom trans nonempty 1 0).toDefinable.and
        definable1_isCountableIn)).of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, hd, h⟩ ↦ by
          simp only [envCons_zero, envCons_succ] at hd h
          change IsCountableIn M (dom (ρ 0))
          exact hd ▸ h, fun h ↦ ⟨dom (ρ 0), dom_mem (hρ 0), rfl, h⟩⟩
    unfold Valid Free
    zfdef [hc]
  exact sep_mem_of_definable hd (powersetIn_mem (prod_mem hk entries_mem))

/-- The empty assignment is a condition. -/
theorem empty_cond : Cond M κ ∅ := by
  refine ⟨empty_mem _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim, ?_,
    fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim, fun i m hm ↦ ?_⟩
  · have h : dom (∅ : ZFSet.{u}) = ∅ := by ext; simp [mem_dom]
    rw [h]
    exact isCountableIn_empty
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨_, zfNat_mem_omega (k + 1), zfNat_mem_iff.mpr (Nat.lt_succ_self k),
      fun _ _ ↦ ZFSet.notMem_empty _⟩

/-- Membership is precisely the stated condition on assignments. -/
theorem mem_conditions (hk : κ ∈ M) : p ∈ conditions M κ ↔ Cond M κ p := by
  rw [conditions, ZFSet.mem_sep, mem_powersetIn (prod_mem hk entries_mem)]
  constructor
  · rintro ⟨⟨hm, hs⟩, hc, hu, hf⟩
    refine ⟨hm, hs, hc, fun i n b c hb hc ↦ ?_, fun i m hm ↦ ?_⟩
    · obtain ⟨hi, h⟩ := ZFSet.pair_mem_prod.mp (hs hb)
      obtain ⟨hn, hb'⟩ := ZFSet.pair_mem_prod.mp h
      exact hu i hi n hn b hb' c
        (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hs hc)).2).2 hb hc
    · by_cases hi : i ∈ κ
      · exact hf i hi m hm
      obtain ⟨n, hn, hmn, -⟩ := (empty_cond (M := M) (κ := κ)).free i m hm
      exact ⟨n, hn, hmn, fun _ _ h ↦ hi (ZFSet.pair_mem_prod.mp (hs h)).1⟩
  · exact fun h ↦ ⟨⟨h.mem, h.sub⟩, h.count, fun _ _ _ _ _ _ _ _ hx hy ↦ h.unique hx hy,
      fun i _ ↦ h.free i⟩

/-- An internal expression for the order. -/
def order (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p q ↦ q ⊆ p) (conditions M κ) (conditions M κ)

/-- Conditions are stronger when more bits are assigned. -/
theorem pair_mem_order : pair p q ∈ order M κ ↔
    p ∈ conditions M κ ∧ q ∈ conditions M κ ∧ q ⊆ p := by
  constructor
  · intro h
    obtain ⟨_, hp, _, hq, e, hs⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨hp, hq, hs⟩
  · exact fun ⟨hp, hq, hs⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hp, _, hq, rfl, hs⟩

/-- The side-by-side Silver forcing on `κ` over `M`. -/
def product (hk : κ ∈ M) : ForcingPoset M where
  P := conditions M κ
  le := order M κ
  one := ∅
  P_mem := conditions_mem hk
  le_mem := pairSep_mem (by zfdef) (conditions_mem hk) (conditions_mem hk)
  one_mem := empty_mem _
  one_mem_P := (mem_conditions hk).mpr empty_cond
  le_subset := by
    intro z hz
    obtain ⟨_, hp, _, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl := fun _ hp ↦ pair_mem_order.mpr ⟨hp, hp, fun _ h ↦ h⟩
  le_trans := fun _ _ _ h k ↦ pair_mem_order.mpr ⟨(pair_mem_order.mp h).1,
    (pair_mem_order.mp k).2.1, fun _ hx ↦ (pair_mem_order.mp h).2.2 ((pair_mem_order.mp k).2.2 hx)⟩
  le_one := fun _ hp ↦ pair_mem_order.mpr ⟨hp, (mem_conditions hk).mpr empty_cond,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- Read the order of the product as reverse inclusion. -/
theorem product_le (hk : κ ∈ M) :
    (product hk).Le p q ↔ Cond M κ p ∧ Cond M κ q ∧ q ⊆ p := by
  rw [ForcingPoset.Le, product, pair_mem_order, mem_conditions hk, mem_conditions hk]

/-- A rowwise union is a condition if each row is taken from one of the arguments. -/
theorem Cond.union (hp : Cond M κ p) (hq : Cond M κ q)
    (h : ∀ i, (∀ d, pair i d ∈ p → pair i d ∈ q) ∨ (∀ d, pair i d ∈ q → pair i d ∈ p)) :
    Cond M κ (p ∪ q) := by
  have row (i) : ∃ r, Cond M κ r ∧ ∀ d, pair i d ∈ p ∪ q → pair i d ∈ r := by
    rcases h i with h | h
    · exact ⟨q, hq, fun d hd ↦ (ZFSet.mem_union.mp hd).elim (h d) id⟩
    · exact ⟨p, hp, fun d hd ↦ (ZFSet.mem_union.mp hd).elim id (h d)⟩
  refine ⟨union_mem hp.mem hq.mem, fun _ h ↦ (ZFSet.mem_union.mp h).elim
    (fun hx ↦ hp.sub hx) (fun hx ↦ hq.sub hx), ?_, fun i _ _ _ hb hc ↦ ?_, fun i m hm ↦ ?_⟩
  · have he : dom (p ∪ q) = dom p ∪ dom q := by
      ext
      simp only [mem_dom, ZFSet.mem_union, exists_or]
    rw [he]
    exact isCountableIn_union (dom_mem hp.mem) (dom_mem hq.mem) hp.count hq.count
  · obtain ⟨r, hr, hl⟩ := row i
    exact hr.unique (hl _ hb) (hl _ hc)
  · obtain ⟨r, hr, hl⟩ := row i
    obtain ⟨n, hn, hmn, hf⟩ := hr.free i m hm
    exact ⟨n, hn, hmn, fun b hb hb' ↦ hf b hb (hl _ hb')⟩

end TopologyByExample.OpenProblems.Resolved.Silver
