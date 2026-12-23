/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.LateValues
public import TopologyByExample.Wip.EightModels.Ground.SectionGround
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Localization in the ground model

We show that Borel functions on the finite tuples of points of the ground model are localized: for
a Borel test which gives at each tuple and each parameter a bounded sequence of natural numbers, and
for a function `h` of the ground model which tends to infinity, one slalom of width `h` contains
almost all terms of all these sequences.

For the proof take a countable ordinal `δ` which is closed under the stages after which the test
has few values. The tuples of points of stages before `δ` and the boxes of the stage `δ` are
countable in number, and the slalom is put together from the countably many slaloms given by them.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionForcing PartitionTight Encodable RandomGuess IndependentSplitting
  CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ι r : ZFSet.{u}} {G U : ZFSet.{u} → Set ℕ}

/-- A primitive recursive function of a function of the model belongs to the model. -/
theorem exists_width_comp {f : ℕ → ℕ} (hf : Primrec f) {h : ℕ → ℕ} {γ : ZFSet.{u}}
    (hh : Width V h γ) : ∃ δ, Width V (fun n ↦ f (h n)) δ := by
  obtain ⟨φ, hφ⟩ := exists_width_of_primrec (V := V) (Primrec.nat_iff.mp hf)
  have hφV := hφ.mem
  have hγ := hh.mem
  have hω := omega_mem (M := V)
  refine exists_width (R := fun n m ↦ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ γ ∧
    ZFSet.pair a m ∈ φ) (by zfdef) fun n m ↦ ?_
  simp only [exists_nat, CreatureQSet.Width.pair_iff hh, CreatureQSet.Width.pair_iff hφ,
    exists_eq_left]

private theorem encard_biUnion {α κ : Type*} (t : Finset κ) (f : κ → Set α) {k : ℕ}
    (h : ∀ i ∈ t, (f i).encard ≤ k) : (⋃ i ∈ t, f i).encard ≤ (t.card * k : ℕ) := by
  classical
  induction t using Finset.induction_on with
  | empty => simp
  | insert a t ha ih =>
    rw [Finset.set_biUnion_insert, Finset.card_insert_of_notMem ha, add_mul, one_mul, add_comm]
    refine (Set.encard_union_le _ _).trans ?_
    push_cast
    exact add_le_add (h a (Finset.mem_insert_self _ _))
      (by exact_mod_cast ih fun i hi ↦ h i (Finset.mem_insert_of_mem hi))

private theorem sqrt_bound (n : ℕ) :
    n.sqrt.sqrt * n.sqrt.sqrt * max 1 n.sqrt.sqrt ≤ n := by
  have h₁ := Nat.sqrt_le n
  have h₂ := Nat.sqrt_le n.sqrt
  rcases Nat.eq_zero_or_pos n.sqrt.sqrt with h | h
  · simp [h]
  · rw [max_eq_right h]
    calc _ ≤ n.sqrt.sqrt * n.sqrt.sqrt * (n.sqrt.sqrt * n.sqrt.sqrt) :=
          Nat.mul_le_mul_left _ (Nat.le_mul_of_pos_left _ h)
      _ ≤ n.sqrt * n.sqrt := Nat.mul_le_mul h₂ h₂
      _ ≤ n := h₁

private theorem grows_sqrt {h : ℕ → ℕ} (hg : Grows h) : Grows fun n ↦ (h n).sqrt.sqrt := by
  intro k
  obtain ⟨m, hm⟩ := hg (k * k * (k * k))
  exact ⟨m, fun n hn ↦ Nat.le_sqrt.mpr (Nat.le_sqrt.mpr (hm n hn))⟩

/-- Every tuple is described by its early points and its different late points. -/
theorem exists_early_late (δ : ZFSet.{u}) (y₀ : Pt (points V U)) (l : List (Pt (points V U))) :
    ∃ x c s, pattern y₀ s (x ++ c) = l ∧ (∀ y ∈ c, Before δ y) ∧ x.Nodup ∧
      ∀ y ∈ x, ¬ Before δ y := by
  classical
  obtain ⟨s, hs⟩ := exists_pattern y₀ (l := l) (l' := (l.filter fun z ↦ ¬ Before δ z).dedup ++
    l.filter fun z ↦ Before δ z) fun z hz ↦ by
      by_cases h : Before δ z <;> simp [hz, h]
  exact ⟨_, _, s, hs, fun y hy ↦ by simpa using (List.mem_filter.mp hy).2, List.nodup_dedup _,
    fun y hy ↦ by simpa using (List.mem_filter.mp (List.mem_dedup.mp hy)).2⟩

/-- The values of a test, as a definable relation between codes of tuples and pairs of numbers. The
number in the code of the tuple is the description of the pattern. -/
theorem exists_valueRel {P B : ZFSet.{u}} (hU : IsSpace V P) (hB : B ∈ V)
    {T : List (Pt P) → ℕ → Prop} (hT : ∀ l n, natSet (code l n) ∈ B ↔ T l n) :
    ∃ W : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V W ∧ ∀ l (s j w : ℕ),
      W (natSet (code l s)) (zfNat j) (zfNat w) ↔ T l (Nat.pair s (Nat.pair j w)) := by
  obtain ⟨E, hE, hE'⟩ := exists_definable3 (N := V) (R := fun z z' a ↦
    (∀ b, Nat.pair 0 b ∈ z' ↔ ∃ q : ℕ × ℕ, Nat.pair 0 (Nat.pair q.1 q.2) ∈ z ∧
      b = Nat.pair q.1 (Nat.pair q.2 a)) ∧
    ∀ i k, Nat.pair (i + 1) k ∈ z' ↔ Nat.pair (i + 1) k ∈ z) (by uarith [Primrec₂.natPair])
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  have hTs := hU.tspace.mem
  have hω := omega_mem (M := V)
  have hEi (l : List (Pt P)) (s a : ℕ) (z : Set ℕ) (hz : z ∈ reals V) :
      E (natSet (code l s)) (natSet z) (zfNat a) ↔ z = code l (Nat.pair s a) := by
    rw [hE' _ (hU.code_real _ _) _ hz]
    constructor
    · rintro ⟨h₀, h₁⟩
      refine eq_code (fun b ↦ (h₀ b).trans ⟨?_, fun h ↦ ⟨(l.length, s), by simp, h⟩⟩)
        fun i k ↦ (h₁ i k).trans pair_succ_mem_code
      rintro ⟨q, hq, rfl⟩
      simp only [pair_zero_mem_code, Nat.pair_eq_pair] at hq
      rw [hq.1, hq.2]
    · rintro rfl
      refine ⟨fun b ↦ ⟨fun h ↦ ⟨(l.length, s), by simp, by simpa using h⟩, ?_⟩, fun i k ↦ by simp⟩
      rintro ⟨q, hq, rfl⟩
      simp only [pair_zero_mem_code, Nat.pair_eq_pair] at hq
      simp [hq.1, hq.2]
  refine ⟨fun z j w ↦ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair j w) a ∈ φ ∧
    ∃ z' ∈ tspace P, E z z' a ∧ z' ∈ B, by zfdef [hE], fun l s j w ↦ ?_⟩
  constructor
  · rintro ⟨a, ha, h₁, z', hz', h₂, h₃⟩
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    obtain rfl := (hp _ _ _).mp h₁
    obtain ⟨-, l', n', rfl⟩ := ZFSet.mem_sep.mp hz'
    rw [(hEi l s _ _ (hU.code_real _ _)).mp h₂] at h₃
    exact (hT _ _).mp h₃
  · exact fun h ↦ ⟨_, zfNat_mem_omega _, (hp _ _ _).mpr rfl, _, code_mem_tspace _ _,
      (hEi l s _ _ (hU.code_real _ _)).mpr rfl, (hT _ _).mpr h⟩

namespace IsSystem

variable (H : IsSystem V ι r G U)

include H

/-- **Localization in the ground model.** -/
theorem localizes {b : ℕ → ℕ → ℕ} {h : ℕ → ℕ} {γ : ZFSet.{u}} (hh : Width V h γ) (hg : Grows h) :
    Localizes V V (points V U) b h := by
  intro R hR hb hu
  have hU := H.isSpace_points
  have hω := omega_mem (M := V)
  have ho := aleph1In_mem (M := V)
  have hPω := powersetIn_mem hω
  have hTm := hU.tspace.mem
  obtain ⟨d₀, hd₀, -⟩ := H.exists_enum (succ_mem_aleph1 zero_mem_aleph1) (ZFSet.mem_insert _ _)
  -- the number `s` codes a pattern and a parameter
  obtain ⟨B, hB, hBR⟩ := Tests.comapNat hU (Tests.pattern hU hR hd₀)
    (f := fun q ↦ Nat.pair q.2.unpair.1.unpair.1 (Nat.pair q.2.unpair.1.unpair.2 q.2.unpair.2)) (by
      have h₁ : Primrec fun q : ℕ × ℕ ↦ q.2.unpair := Primrec.unpair.comp .snd
      have h₂ := Primrec.unpair.comp (Primrec.fst.comp h₁)
      exact Primrec₂.natPair.comp (Primrec.fst.comp h₂)
        (Primrec₂.natPair.comp (Primrec.snd.comp h₂) (Primrec.snd.comp h₁)))
  have hBV := (mem_of_mem_borelIn hTm hB).1
  obtain ⟨W, hW, hW'⟩ := exists_valueRel hU hBV hBR
  let Q (c : List (Pt (points V U))) (s : ℕ) (x : List (Pt (points V U))) (j w : ℕ) : Prop :=
    R (pattern (d₀ 0) s.unpair.1 (x ++ c)) (Nat.pair s.unpair.2 (Nat.pair j w))
  have hWQ (c : List (Pt (points V U))) (s : ℕ) : ∀ x (j w : ℕ),
      W (natSet (code (x ++ c) s)) (zfNat j) (zfNat w) ↔ Q c s x j w := fun x j w ↦ by
    rw [hW']
    simp [Q]
  -- the widths
  obtain ⟨ρ, hρ⟩ := exists_width_comp (Primrec.nat_sqrt.comp Primrec.nat_sqrt) hh
  obtain ⟨σ, hσ⟩ := exists_width_comp (Primrec.nat_max.comp (.const 1)
    (Primrec.nat_sqrt.comp Primrec.nat_sqrt)) hh
  set g : ℕ → ℕ := fun n ↦ (h n).sqrt.sqrt with hg'
  set h' : ℕ → ℕ := fun n ↦ max 1 (h n).sqrt.sqrt with hh'
  have hgg : Grows g := grows_sqrt hg
  have hhg : Grows h' := fun k ↦ let ⟨m, hm⟩ := hgg k; ⟨m, fun n hn ↦ le_max_of_le_right (hm n hn)⟩
  have hρV := hρ.mem
  -- the definable relations
  obtain ⟨Z, hZ, hZ'⟩ := H.exists_spotRel
  obtain ⟨I, hI, hI'⟩ := H.exists_withinRel
  obtain ⟨X, hX, hX'⟩ := H.exists_boxRel
  obtain ⟨F, hF, hF'⟩ := H.exists_fewRel hW hσ
  let L (C β : ZFSet.{u}) : Prop := ∀ z ∈ tspace (points V U), Z C β z →
    ∃ a ∈ powersetIn V ZFSet.omega.{u}, X C β a ∧ I a z ∧ F C β a
  have hL : Definable2 V L := by zfdef [hZ, hI, hX, hF]
  have hLi {c : List (Pt (points V U))} {m s : ℕ} {β : ZFSet.{u}} (hβ : β ∈ aleph1In V) :
      L (natSet (code c (Nat.pair m s))) β ↔ FewValues h' β m (Q c s) := by
    constructor
    · intro h x hx
      obtain ⟨a, ha, h₁, h₂, h₃⟩ := h _ (code_mem_tspace _ _) ((hZ' c m s β hβ _).mpr ⟨x, hx, rfl⟩)
      obtain ⟨S, hS, rfl⟩ := exists_real ha
      have hb := (hX' c m s β hβ S hS).mp h₁
      exact ⟨S, hb, (within_append hx.length hb.cond.full).mp ((hI' S hS _ _).mp h₂),
        (hF' c m s _ (hWQ c s) β hβ S hb.cond).mp h₃⟩
    · rintro h _ - hz
      obtain ⟨x, hx, rfl⟩ := (hZ' c m s β hβ _).mp hz
      obtain ⟨S, h₁, h₂, h₃⟩ := h x hx
      have hS := h₁.cond.real
      exact ⟨_, natSet_mem_powerset hS, (hX' c m s β hβ S hS).mpr h₁,
        (hI' S hS _ _).mpr ((within_append hx.length h₁.cond.full).mpr h₂),
        (hF' c m s _ (hWQ c s) β hβ S h₁.cond).mpr h₃⟩
  obtain ⟨δ, hδ, h0, hδT, hδL⟩ := H.exists_closed hL fun c k ↦ by
    obtain ⟨β, hβ, h⟩ := H.exists_fewValues (m := k.unpair.1) hW (hWQ c k.unpair.2)
      (b := b k.unpair.2.unpair.2)
      (fun j v ↦ by
        obtain ⟨β, hβ, h⟩ := H.exists_locConst c k.unpair.1
          (Nat.pair k.unpair.2 (Nat.pair j v)) hB
        refine ⟨β, hβ, ?_⟩
        convert h using 2 with x
        rw [hBR]
        simp [Q])
      (fun x j v ↦ hb _ _ j v) (fun x j v w ↦ hu _ _ j v w) hσ (fun j ↦ le_max_left _ _) hhg
    rw [← Nat.pair_unpair k]
    exact ⟨β, hβ, (hLi hβ).mpr h⟩
  obtain ⟨d, ⟨D, hD, hd⟩, hdδ⟩ := H.exists_enum hδ h0
  obtain ⟨E₁, hE₁, hE₁'⟩ := exists_tupleRel hD hd
  obtain ⟨E₂, hE₂, hE₂'⟩ := exists_boxOfRel (V := V)
  have hδV := trans ho hδ
  have hUδ : natSet.{u} (U δ) ∈ V := H.real hδ
  -- the values on a box of the stage `δ`
  let A (i k j w : ZFSet.{u}) : Prop := ∃ C ∈ tspace (points V U),
    ∃ a ∈ powersetIn V ZFSet.omega.{u}, E₁ C i ∧ E₂ (natSet (U δ)) a k ∧
      (∃ β ∈ δ, X C β a ∧ F C β a) ∧ ∃ z ∈ tspace (points V U), (∀ β ∈ δ, Z C β z) ∧ I a z ∧ W z j w
  let O (j w : ZFSet.{u}) : Prop := ∃ i ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair j n ∈ ρ ∧ i ∈ n ∧ k ∈ n) ∧ A i k j w
  have hO : Definable2 V O := by zfdef [hZ, hI, hX, hF, hW, hE₁, hE₂]
  have hOi (j w : ℕ) : O (zfNat j) (zfNat w) ↔ ∃ i < g j, ∃ k < g j,
      A (zfNat i) (zfNat k) (zfNat j) (zfNat w) := by
    simp only [O, exists_nat, CreatureQSet.Width.pair_iff hρ, exists_eq_left]
    refine exists_congr fun i ↦ ⟨?_, ?_⟩
    · rintro ⟨k, ⟨h₁, h₂⟩, h⟩
      exact ⟨zfNat_mem_iff.mp h₁, k, zfNat_mem_iff.mp h₂, h⟩
    · rintro ⟨h₁, k, h₂, h⟩
      exact ⟨k, ⟨zfNat_mem_iff.mpr h₁, zfNat_mem_iff.mpr h₂⟩, h⟩
  have hAc (i k j : ℕ) : {w : ℕ | A (zfNat i) (zfNat k) (zfNat j) (zfNat w)}.encard ≤ h' j := by
    rcases Set.eq_empty_or_nonempty {w : ℕ | A (zfNat i) (zfNat k) (zfNat j) (zfNat w)} with
      he | ⟨w₀, C, hC, a, ha, h₁, h₂, ⟨β, hβ, h₃, h₄⟩, -⟩
    · simp [he]
    have hβ1 := mem_aleph1_trans hβ hδ
    obtain ⟨-, c, n, rfl⟩ := ZFSet.mem_sep.mp hC
    obtain ⟨a, ka, rfl⟩ := exists_real ha
    obtain ⟨m, s, rfl⟩ : ∃ m s, n = Nat.pair m s := ⟨_, _, (Nat.pair_unpair n).symm⟩
    obtain ⟨q, n', he, hc⟩ := (hE₁' _ (hU.code_real _ _) _).mp h₁
    obtain ⟨p, hp, hpa⟩ := (hE₂' _ (H.real hδ) _ ka _).mp h₂
    have hb := (hX' c m s β hβ1 a ka).mp h₃
    refine (Set.encard_le_encard ?_).trans ((hF' c m s _ (hWQ c s) β hβ1 a hb.cond).mp h₄ j)
    rintro w ⟨C, hC, a', ha', k₁, k₂, -, z, -, k₃, k₄, k₅⟩
    obtain ⟨-, c', n₁, rfl⟩ := ZFSet.mem_sep.mp hC
    obtain ⟨a', ka', rfl⟩ := exists_real ha'
    obtain ⟨q', n₂, he', hc'⟩ := (hE₁' _ (hU.code_real _ _) _).mp k₁
    obtain ⟨p', hp', hpa'⟩ := (hE₂' _ (H.real hδ) _ ka' _).mp k₂
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective (he'.trans he.symm))
    obtain rfl := encode_injective (hp'.trans hp.symm)
    rw [hc', ← hc] at k₃
    rw [hpa', ← hpa] at k₄
    obtain ⟨x, hx, rfl⟩ := (hZ' c m s β hβ1 _).mp (k₃ β hβ)
    exact ⟨x, hx, (within_append hx.length hb.cond.full).mp ((hI' a ka _ _).mp k₄),
      (hWQ c s x j w).mp k₅⟩
  refine ⟨_, slim_pairSep hO fun j ↦ ?_, fun l e ↦ ?_⟩
  · refine (Set.encard_le_encard (t := ⋃ p ∈ Finset.range (g j) ×ˢ Finset.range (g j),
      {w : ℕ | A (zfNat p.1) (zfNat p.2) (zfNat j) (zfNat w)}) fun w hw ↦ ?_).trans
      ((encard_biUnion _ _ fun p _ ↦ hAc p.1 p.2 j).trans ?_)
    · obtain ⟨i, hi, k, hk, h⟩ := (hOi j w).mp hw
      exact Set.mem_iUnion₂.mpr ⟨(i, k), by simp [hi, hk], h⟩
    · rw [Finset.card_product, Finset.card_range]
      exact_mod_cast sqrt_bound (h j)
  · obtain ⟨x, c, s, hl, hc, hxn, hx⟩ := exists_early_late δ (d₀ 0) l
    obtain ⟨s, rfl, rfl⟩ : ∃ s', s = s'.unpair.1 ∧ s'.unpair.2 = e :=
      ⟨Nat.pair s e, by simp, by simp⟩
    obtain ⟨-, -, -, h⟩ := hδL c hc
    obtain ⟨β, hβ, h⟩ := h (Nat.pair x.length s)
    have hβ1 := mem_aleph1_trans hβ hδ
    have hspot {β : ZFSet.{u}} (hβ : β ∈ δ) : Spot x.length β x :=
      ⟨rfl, hxn, fun y hy ↦ after_of_not_before hδ hβ (hx y hy)⟩
    obtain ⟨S, hS, hSx, hf⟩ := (hLi hβ1).mp h x (hspot hβ)
    have hSr := hS.cond.real
    obtain ⟨p, hp⟩ := exists_boxOf (H.isBox_mono hδ hβ hS)
    obtain ⟨q, hq⟩ : ∃ q : List ℕ, q.map d = c := by
      choose f hf using fun y : {y // y ∈ c} ↦ (hdδ y).mpr (hc y y.property)
      refine ⟨c.attach.map f, ?_⟩
      rw [List.map_map]
      exact (List.map_congr_left fun y _ ↦ hf y).trans (List.attach_map_subtype_val c)
    obtain ⟨k, hk⟩ := hgg (max (encode (q, Nat.pair x.length s)) (encode p) + 1)
    refine ⟨k, fun j hj w hw ↦ pair_mem_pairSep.mpr ((hOi j w).mpr ⟨encode (q, Nat.pair x.length s),
      (Nat.lt_succ_of_le (le_max_left _ _)).trans_le (hk j hj), encode p,
      (Nat.lt_succ_of_le (le_max_right _ _)).trans_le (hk j hj),
      natSet (code c (Nat.pair x.length s)), code_mem_tspace _ _, natSet S, natSet_mem_powerset hSr,
      (hE₁' _ (hU.code_real _ _) _).mpr ⟨q, _, rfl, by rw [hq]⟩,
      (hE₂' _ (H.real hδ) _ hSr _).mpr ⟨p, rfl, hp⟩, ⟨β, hβ, (hX' c _ s β hβ1 S hSr).mpr hS,
        (hF' c _ s _ (hWQ c s) β hβ1 S hS.cond).mpr hf⟩, natSet (code (x ++ c) s),
      code_mem_tspace _ _, fun ε hε ↦ (hZ' c _ s ε (mem_aleph1_trans hε hδ) _).mpr
        ⟨x, hspot hε, rfl⟩, (hI' S hSr _ _).mpr ((within_append rfl hS.cond.full).mpr hSx),
      (hWQ c s x j w).mpr ?_⟩)⟩
    simpa only [Q, hl] using hw

end IsSystem

end TopologyByExample.Forcing.EightModels
