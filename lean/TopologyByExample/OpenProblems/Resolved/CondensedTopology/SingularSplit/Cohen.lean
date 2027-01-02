/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Support
public import TopologyByExample.Forcing.Boolean.Embedding.Composition
public import TopologyByExample.Forcing.Cohen.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.Elements

/-!
# A ground sequence of Cohen automorphisms

At one fixed column of the Cohen array flip a single digit. These
automorphisms are jointly coded in the ground model and eventually fix
each condition.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Cohen

open Forcing Forcing.TransitiveModel Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {K a p q b c i : ZFSet.{u}}

open scoped Classical in
/-- Flip a binary digit at address a. -/
def bit (a i b : ZFSet.{u}) : ZFSet.{u} :=
  if i = a then if b = ∅ then zfNat 1 else ∅ else b

theorem bit_mem (a i : ZFSet.{u}) (hb : b ∈ zfNat 2) : bit a i b ∈ zfNat 2 := by
  unfold bit
  split_ifs <;> first | exact hb | exact zfNat_one_mem_two | exact zfNat_zero_mem_two

theorem bit_twice (a i : ZFSet.{u}) (hb : b ∈ zfNat 2) : bit a i (bit a i b) = b := by
  have h10 : zfNat.{u} 1 ≠ ∅ := fun h ↦ ZFSet.notMem_empty _ (h ▸
    (show zfNat.{u} 0 ∈ zfNat 1 from zfNat_mem_iff.2 (by decide)))
  rcases mem_zfNat_two_iff.1 hb with rfl | rfl <;> by_cases he : i = a <;> simp [bit, he, h10]

theorem bit_eq (a i b : ZFSet.{u}) : bit a i b = b ↔ i ≠ a := by
  by_cases he : i = a
  · have h10 : zfNat.{u} 1 ≠ ∅ := fun h ↦ ZFSet.notMem_empty _ (h ▸
      (show zfNat.{u} 0 ∈ zfNat 1 from zfNat_mem_iff.2 (by decide)))
    by_cases hb : b = ∅
    · simp [bit, he, hb, h10]
    simp [bit, he, hb, Ne.symm hb]
  simp [bit, he]

/-- The translated graph. -/
def turn (K a p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i b ↦ ZFSet.pair i (bit a i b) ∈ p)
    (ZFSet.prod K ZFSet.omega) (zfNat 2)

theorem mem_turn :
    ZFSet.pair i b ∈ turn K a p ↔ i ∈ ZFSet.prod K ZFSet.omega ∧ b ∈ zfNat 2 ∧
      ZFSet.pair i (bit a i b) ∈ p := pair_mem_pairSep

private theorem def_turn (hK : K ∈ V) : Definable3 V (fun a p q ↦ q = turn K a p) := by
  have hI := prod_mem hK omega_mem
  have h2 : zfNat 2 ∈ V := zfNat_two_mem
  have h1 : zfNat 1 ∈ V := zfNat_mem _
  have h0 := empty_mem V
  have h : Definable3 V (fun a p q ↦ ∀ z ∈ V, z ∈ q ↔
      ∃ i ∈ ZFSet.prod K ZFSet.omega, ∃ b ∈ zfNat 2, z = ZFSet.pair i b ∧
        ((i ≠ a ∧ ZFSet.pair i b ∈ p) ∨ (i = a ∧ b = ∅ ∧ ZFSet.pair i (zfNat 1) ∈ p) ∨
          (i = a ∧ b ≠ ∅ ∧ ZFSet.pair i ∅ ∈ p))) := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  suffices he : ∀ z, z ∈ turn K (ρ 0) (ρ 1) ↔
      ∃ i ∈ ZFSet.prod K ZFSet.omega, ∃ b ∈ zfNat 2, z = ZFSet.pair i b ∧
        ((i ≠ ρ 0 ∧ ZFSet.pair i b ∈ ρ 1) ∨
          (i = ρ 0 ∧ b = ∅ ∧ ZFSet.pair i (zfNat 1) ∈ ρ 1) ∨
          (i = ρ 0 ∧ b ≠ ∅ ∧ ZFSet.pair i ∅ ∈ ρ 1)) by
    constructor
    · intro h
      ext z
      constructor
      · intro hz
        exact (he z).2 ((h z (trans (hρ 2) hz)).1 hz)
      intro hz
      obtain ⟨i, hi, b, hb, rfl, _⟩ := ZFSet.mem_pairSep.1 hz
      exact (h _ (pair_mem (trans hI hi) (trans h2 hb))).2 ((he _).1 hz)
    intro h z _
    exact h.symm ▸ he z
  intro z
  rw [turn, ZFSet.mem_pairSep]
  refine exists_congr fun i ↦ and_congr_right fun _ ↦ exists_congr fun b ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  by_cases hi : i = ρ 0 <;> by_cases hb : b = ∅ <;> simp [bit, hi, hb]

theorem turn_mono (K a : ZFSet.{u}) (h : p ⊆ q) : turn K a p ⊆ turn K a q := by
  intro z hz
  obtain ⟨i, hi, b, hb, rfl, he⟩ := ZFSet.mem_pairSep.1 hz
  exact mem_turn.2 ⟨hi, hb, h he⟩

theorem turn_twice {hK : K ∈ V} (a : ZFSet.{u}) (hp : p ∈ (cohenPoset V K hK).P) :
    turn K a (turn K a p) = p := by
  ext z
  constructor
  · intro hz
    obtain ⟨i, _, b, hb, rfl, h⟩ := ZFSet.mem_pairSep.1 hz
    have ht := (mem_turn.1 h).2.2
    rwa [bit_twice _ _ hb] at ht
  intro hz
  obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.1 (((mem_cohenPoset_P hK).1 hp).2.1 hz)
  exact mem_turn.2 ⟨hi, hb, mem_turn.2 ⟨hi, bit_mem _ _ hb, by rwa [bit_twice _ _ hb]⟩⟩

theorem turn_mem {hK : K ∈ V} (a : ZFSet.{u}) (hp : p ∈ (cohenPoset V K hK).P) :
    turn K a p ∈ (cohenPoset V K hK).P := by
  obtain ⟨hpV, hsub, hf, hfin⟩ := (mem_cohenPoset_P hK).1 hp
  have hdom : dom (turn K a p) = dom p := by
    ext i
    rw [mem_dom, mem_dom]
    constructor
    · rintro ⟨b, hb⟩
      exact ⟨_, (mem_turn.1 hb).2.2⟩
    rintro ⟨b, hb⟩
    obtain ⟨hi, h2⟩ := ZFSet.pair_mem_prod.1 (hsub hb)
    exact ⟨_, mem_turn.2 ⟨hi, bit_mem a _ h2, by rwa [bit_twice _ _ h2]⟩⟩
  have hfun : IsFunction (turn K a p) := by
    constructor
    · intro z hz
      obtain ⟨i, _, b, _, h, _⟩ := ZFSet.mem_pairSep.1 hz
      exact ⟨i, b, h⟩
    intro i b c hb hc
    obtain ⟨_, hb2, hb'⟩ := mem_turn.1 hb
    obtain ⟨_, hc2, hc'⟩ := mem_turn.1 hc
    have he := congrArg (bit a i) (hf.2 _ _ _ hb' hc')
    rwa [bit_twice _ _ hb2, bit_twice _ _ hc2] at he
  have hfinite : Set.Finite {z | z ∈ turn K a p} := by
    have hdf := hfin.finite
    rw [← hdom] at hdf
    let g (i : ZFSet.{u}) := ZFSet.pair i (apply (turn K a p) i)
    refine (hdf.image g).subset ?_
    intro z hz
    obtain ⟨i, b, rfl⟩ := hfun.1 z hz
    exact ⟨i, mem_dom.2 ⟨b, hz⟩, congrArg (ZFSet.pair i) (apply_eq_of_mem hfun hz)⟩
  refine (mem_finPartialFunsIn_iff (prod_mem hK omega_mem) zfNat_two_mem).2 ⟨?_, hfun⟩
  refine mem_finSubsetsIn_of_finite (prod_mem (prod_mem hK omega_mem) zfNat_two_mem) hfinite ?_
  intro z hz
  obtain ⟨i, hi, b, hb, rfl, _⟩ := ZFSet.mem_pairSep.1 hz
  exact ZFSet.pair_mem_prod.2 ⟨hi, hb⟩

/-- The graph of the address flip. -/
def graph (hK : K ∈ V) (a : ZFSet.{u}) : ZFSet.{u} :=
  let P := (cohenPoset V K hK).P
  ZFSet.pairSep (fun p q ↦ q = turn K a p) P P

theorem graph_mem (hK : K ∈ V) (ha : a ∈ V) : graph hK a ∈ V := by
  have hm := (cohenPoset V K hK).P_mem
  exact pairSep_mem (P := fun p q ↦ q = turn K a p) (by zfdef [def_turn hK]) hm hm

theorem graph_func (hK : K ∈ V) (a : ZFSet.{u}) :
    ZFSet.IsFunc (cohenPoset V K hK).P (cohenPoset V K hK).P (graph hK a) := by
  constructor
  · intro z hz
    obtain ⟨p, hp, q, hq, rfl, _⟩ := ZFSet.mem_pairSep.1 hz
    exact ZFSet.pair_mem_prod.2 ⟨hp, hq⟩
  intro p hp
  exact ⟨_, pair_mem_pairSep.2 ⟨hp, turn_mem a hp, rfl⟩,
    fun _ h ↦ (pair_mem_pairSep.1 h).2.2⟩

theorem graph_apply {hK : K ∈ V} (a : ZFSet.{u}) (hp : p ∈ (cohenPoset V K hK).P) :
    apply (graph hK a) p = turn K a p :=
  (pair_mem_iff_apply_eq (graph_func hK a) hp).1 (pair_mem_pairSep.2 ⟨hp, turn_mem _ hp, rfl⟩)

/-- Away from its finite domain a condition is fixed. -/
theorem turn_fixed {hK : K ∈ V} (hp : p ∈ (cohenPoset V K hK).P) (ha : a ∉ dom p) :
    turn K a p = p := by
  ext z
  constructor
  · intro hz
    obtain ⟨i, _, b, _, rfl, h⟩ := ZFSet.mem_pairSep.1 hz
    have hi : i ≠ a := fun he ↦ ha (he ▸ mem_dom.2 ⟨_, h⟩)
    rwa [(bit_eq _ _ _).2 hi] at h
  intro hz
  obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.1 (((mem_cohenPoset_P hK).1 hp).2.1 hz)
  have hne : i ≠ a := fun he ↦ ha (he ▸ mem_dom.2 ⟨_, hz⟩)
  exact mem_turn.2 ⟨hi, hb, by rwa [(bit_eq _ _ _).2 hne]⟩

/-- A single address flip is an automorphism. -/
def automorphism (hK : K ∈ V) (ha : a ∈ V) : PosetAutomorphism (cohenPoset V K hK) where
  fn := graph hK a
  fn_mem := graph_mem hK ha
  isBij := by
    refine ⟨⟨graph_func hK a, ?_⟩, graph_func hK a, ?_⟩
    · intro p hp q hq r _ hrp hrq
      have he := ((pair_mem_pairSep.1 hrp).2.2).symm.trans (pair_mem_pairSep.1 hrq).2.2
      have he' := congrArg (turn K a) he
      rwa [turn_twice _ hp, turn_twice _ hq] at he'
    intro p hp
    exact ⟨_, turn_mem a hp, pair_mem_pairSep.2 ⟨turn_mem a hp, hp, (turn_twice a hp).symm⟩⟩
  map_one := by
    have ho := (cohenPoset V K hK).one_mem_P
    exact (graph_apply a ho).trans (turn_fixed ho (by change a ∉ dom ∅; simp [dom_empty]))
  le_iff := by
    intro p hp q hq
    rw [graph_apply _ hp, graph_apply _ hq, cohenPoset_le_iff, cohenPoset_le_iff]
    constructor
    · exact fun h ↦ ⟨turn_mem _ hp, turn_mem _ hq, turn_mono _ _ h.2.2⟩
    intro h
    have he := turn_mono K a h.2.2
    rw [turn_twice _ hq, turn_twice _ hp] at he
    exact ⟨hp, hq, he⟩

/-- Simultaneous ground coding of the action on one column. -/
theorem exists_action (hK : K ∈ V) {ξ : ZFSet.{u}} (hξ : ξ ∈ K) :
    ∃ A : Symmetries (cohenPoset V K hK),
      ∀ n, ∀ p ∈ (cohenPoset V K hK).P,
        apply (A.move n).fn p = turn K (ZFSet.pair ξ (zfNat n)) p := by
  have hξV := trans hK hξ
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := (cohenPoset V K hK).P_mem
  let P := (cohenPoset V K hK).P
  let R (n g : ZFSet.{u}) := ∀ z ∈ V, z ∈ g ↔
    ∃ p ∈ P, ∃ q ∈ P, z = ZFSet.pair p q ∧ q = turn K (ZFSet.pair ξ n) p
  have hd : Definable2 V R := by unfold R P; zfdef [def_turn hK]
  have hg : Definable2 V fun n g ↦ g = graph hK (ZFSet.pair ξ n) := by
    refine hd.of_iff fun ρ hρ ↦ ?_
    exact (forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_pairSep.symm).trans
      (eq_iff_forall_mem (hρ 1) (graph_mem hK (pair_mem hξV (hρ 0)))).symm
  obtain ⟨c, hc, _, _, he⟩ := mkFuncIn_mem hω
    (fun _ hn ↦ graph_mem hK (pair_mem hξV (trans hω hn))) hg
  let move (n : ℕ) := automorphism hK (pair_mem hξV (trans hω (zfNat_mem_omega n)))
  have happ (n : ℕ) (p) (hp : p ∈ P) :
      apply (move n).fn p = turn K (ZFSet.pair ξ (zfNat n)) p := graph_apply _ hp
  refine ⟨⟨move, c, hc, fun n ↦ he _ (zfNat_mem_omega n), ?_⟩, happ⟩
  intro p hp
  refine ⟨p, .refl hp, ?_⟩
  have hfinite : Set.Finite {n : ℕ | ZFSet.pair ξ (zfNat n) ∈ dom p} :=
    ((mem_cohenPoset_P hK).1 hp).2.2.2.finite.preimage
      (f := fun n ↦ ZFSet.pair ξ (zfNat n)) fun _ _ _ _ h ↦ zfNat_injective (ZFSet.pair_inj.1 h).2
  have hevent : ∀ᶠ n : ℕ in atTop, ZFSet.pair ξ (zfNat n) ∉ dom p := by
    rw [← Nat.cofinite_eq_atTop]
    simpa using (show ∀ᶠ n in cofinite, n ∉ {n : ℕ | ZFSet.pair ξ (zfNat n) ∈ dom p} from
      hfinite.eventually_cofinite_notMem)
  filter_upwards [hevent] with n hn
  rw [happ n p hp, turn_fixed hp hn]
  exact .refl hp

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Cohen
