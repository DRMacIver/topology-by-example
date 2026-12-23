/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Borel sets of reals in a transitive model

Let `Y` be a set of subsets of `ω` in a transitive model `N`. The Borel subsets of `Y` in `N` are
the members of the least σ-algebra of the model on `Y` which contains the sets of all elements
of `Y` with a given natural number as a member. They form a set of the model, and there is a
principle of induction for the properties which are definable over the model. We also consider
sequences of Borel sets in the model. A relation between elements of `Y` and natural numbers which
is defined by an arithmetical formula from such sequences is again a sequence of this kind.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionTight Encodable CreatureQSet PartitionForcing

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Y A B S f : ZFSet.{u}}

/-- The family `S` of subsets of `Y` contains the basic sets, and it is closed under complements and
under countable unions in the model. -/
def IsSigma (N : Set ZFSet.{u}) (Y S : ZFSet.{u}) : Prop :=
  (∀ k ∈ ZFSet.omega.{u}, ∃ B ∈ S, ∀ z ∈ Y, z ∈ B ↔ k ∈ z) ∧
  (∀ A ∈ S, ∃ B ∈ S, ∀ z ∈ Y, z ∈ B ↔ z ∉ A) ∧
  ∀ f ∈ N, ZFSet.IsFunc ZFSet.omega S f → ∃ B ∈ S, ∀ z ∈ Y,
    z ∈ B ↔ ∃ n ∈ ZFSet.omega.{u}, ∃ A ∈ S, ZFSet.pair n A ∈ f ∧ z ∈ A

/-- The family of the Borel subsets of `Y` in the model `N`. -/
noncomputable def borelIn (N : Set ZFSet.{u}) [TransitiveModel N] (Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A ↦ ∀ S ∈ N, S ⊆ powersetIn N Y → IsSigma N Y S → A ∈ S) (powersetIn N Y)

theorem borelIn_mem (hY : Y ∈ N) : borelIn N Y ∈ N := by
  have hP := powersetIn_mem hY
  exact sep_mem_of_definable (by unfold IsSigma; zfdef) hP

theorem borelIn_subset : borelIn N Y ⊆ powersetIn N Y := ZFSet.sep_subset

theorem mem_of_mem_borelIn (hY : Y ∈ N) (hA : A ∈ borelIn N Y) : A ∈ N ∧ A ⊆ Y :=
  (mem_powersetIn hY).mp (borelIn_subset hA)

private theorem eq_of_iff (hA : A ⊆ Y) (hB : B ⊆ Y) (h : ∀ z ∈ Y, z ∈ A ↔ z ∈ B) : A = B :=
  ZFSet.ext fun z ↦ ⟨fun hz ↦ (h z (hA hz)).mp hz, fun hz ↦ (h z (hB hz)).mpr hz⟩

private theorem mem_borelIn_of (hY : Y ∈ N) (hB : B ∈ N) (hBY : B ⊆ Y)
    (h : ∀ S ∈ N, S ⊆ powersetIn N Y → IsSigma N Y S → ∃ C ∈ S, ∀ z ∈ Y, z ∈ C ↔ z ∈ B) :
    B ∈ borelIn N Y := by
  refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hY).mpr ⟨hB, hBY⟩, fun S hS hSY hs ↦ ?_⟩
  obtain ⟨C, hC, he⟩ := h S hS hSY hs
  exact eq_of_iff ((mem_powersetIn hY).mp (hSY hC)).2 hBY he ▸ hC

/-- The basic sets are Borel sets. -/
theorem basic_mem_borelIn (hY : Y ∈ N) (k : ℕ) :
    ZFSet.sep (fun z ↦ zfNat k ∈ z) Y ∈ borelIn N Y := by
  have hk : zfNat.{u} k ∈ N := nat_mem k
  refine mem_borelIn_of hY (sep_mem_of_definable (by zfdef) hY) ZFSet.sep_subset
    fun S _ _ hs ↦ ?_
  obtain ⟨C, hC, h⟩ := hs.1 _ (zfNat_mem_omega k)
  exact ⟨C, hC, fun z hz ↦ (h z hz).trans (by simp [hz])⟩

/-- Complements of Borel sets are Borel sets. -/
theorem compl_mem_borelIn (hY : Y ∈ N) (hA : A ∈ borelIn N Y) :
    ZFSet.sep (fun z ↦ z ∉ A) Y ∈ borelIn N Y := by
  have hA' := (mem_of_mem_borelIn hY hA).1
  refine mem_borelIn_of hY (sep_mem_of_definable (by zfdef) hY) ZFSet.sep_subset
    fun S hS hSY hs ↦ ?_
  obtain ⟨C, hC, h⟩ := hs.2.1 A ((ZFSet.mem_sep.mp hA).2 S hS hSY hs)
  exact ⟨C, hC, fun z hz ↦ (h z hz).trans (by simp [hz])⟩

/-- Countable unions of Borel sets are Borel sets. -/
theorem union_mem_borelIn (hY : Y ∈ N) (hf : f ∈ N)
    (hff : ZFSet.IsFunc ZFSet.omega (borelIn N Y) f) :
    ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ A ∈ borelIn N Y, ZFSet.pair n A ∈ f ∧ z ∈ A) Y ∈
      borelIn N Y := by
  have hb := borelIn_mem hY
  refine mem_borelIn_of hY (sep_mem_of_definable (by zfdef) hY) ZFSet.sep_subset
    fun S hS hSY hs ↦ ?_
  have hsub : borelIn N Y ⊆ S := fun A hA ↦ (ZFSet.mem_sep.mp hA).2 S hS hSY hs
  obtain ⟨C, hC, h⟩ := hs.2.2 f hf ⟨fun p hp ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hsub hb⟩, hff.2⟩
  refine ⟨C, hC, fun z hz ↦ (h z hz).trans ?_⟩
  rw [ZFSet.mem_sep, and_iff_right hz]
  exact ⟨fun ⟨n, hn, A, _, h, hz⟩ ↦ ⟨n, hn, A, (ZFSet.pair_mem_prod.mp (hff.1 h)).2, h, hz⟩,
    fun ⟨n, hn, A, hA, h, hz⟩ ↦ ⟨n, hn, A, hsub hA, h, hz⟩⟩

/-- **Induction on Borel sets** for properties which are definable over the model. -/
theorem borel_induction (hY : Y ∈ N) {P : ZFSet.{u} → Prop} (hP : Definable1 N P)
    (h₀ : ∀ k : ℕ, P (ZFSet.sep (fun z ↦ zfNat k ∈ z) Y))
    (h₁ : ∀ A ∈ borelIn N Y, P A → P (ZFSet.sep (fun z ↦ z ∉ A) Y))
    (h₂ : ∀ f ∈ N, ZFSet.IsFunc ZFSet.omega (borelIn N Y) f →
      (∀ n A, ZFSet.pair n A ∈ f → P A) → P (ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u},
        ∃ A ∈ borelIn N Y, ZFSet.pair n A ∈ f ∧ z ∈ A) Y))
    (hA : A ∈ borelIn N Y) : P A := by
  have hb := borelIn_mem hY
  let S := ZFSet.sep P (borelIn N Y)
  have hS : S ∈ N := sep_mem_of_definable hP hb
  have hSb : S ⊆ borelIn N Y := ZFSet.sep_subset
  refine (ZFSet.mem_sep.mp ((ZFSet.mem_sep.mp hA).2 S hS (hSb.trans borelIn_subset) ⟨?_, ?_, ?_⟩)).2
  · intro k hk
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨_, ZFSet.mem_sep.mpr ⟨basic_mem_borelIn hY k, h₀ k⟩, fun z hz ↦ by simp [hz]⟩
  · intro A hA
    obtain ⟨hA, hPA⟩ := ZFSet.mem_sep.mp hA
    exact ⟨_, ZFSet.mem_sep.mpr ⟨compl_mem_borelIn hY hA, h₁ A hA hPA⟩, fun z hz ↦ by simp [hz]⟩
  · intro f hf hff
    have hff' : ZFSet.IsFunc ZFSet.omega (borelIn N Y) f := ⟨fun p hp ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hSb hb⟩, hff.2⟩
    refine ⟨_, ZFSet.mem_sep.mpr ⟨union_mem_borelIn hY hf hff', h₂ f hf hff' fun n A h ↦
      (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hff.1 h)).2).2⟩, fun z hz ↦ ?_⟩
    rw [ZFSet.mem_sep, and_iff_right hz]
    exact ⟨fun ⟨n, hn, A, _, h, hz⟩ ↦ ⟨n, hn, A, (ZFSet.pair_mem_prod.mp (hff.1 h)).2, h, hz⟩,
      fun ⟨n, hn, A, _, h, hz⟩ ↦ ⟨n, hn, A, (ZFSet.pair_mem_prod.mp (hff'.1 h)).2, h, hz⟩⟩

/-! ### Sequences of Borel sets -/

/-- The relation `R`, restricted to the set `Y`, is a sequence of Borel sets in the model. -/
def BoN (N : Set ZFSet.{u}) [TransitiveModel N] (Y : ZFSet.{u}) (R : Set ℕ → ℕ → Prop) : Prop :=
  ∃ f ∈ N, ZFSet.IsFunc ZFSet.omega (borelIn N Y) f ∧ ∀ (n : ℕ) (z : Set ℕ), natSet z ∈ Y →
    ((∃ A, ZFSet.pair (zfNat n) A ∈ f ∧ natSet z ∈ A) ↔ R z n)

/-- A sequence of sets in the model all of whose members are Borel sets. -/
theorem boN_of_definable (hY : Y ∈ N) (hYs : Y ⊆ powersetIn N ZFSet.omega)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 N P) {R : Set ℕ → ℕ → Prop}
    (hPR : ∀ n z, natSet z ∈ Y → (P (zfNat n) (natSet z) ↔ R z n))
    (h : ∀ n, ∃ B ∈ borelIn N Y, ∀ z, natSet z ∈ Y → (natSet z ∈ B ↔ R z n)) : BoN N Y R := by
  have hb := borelIn_mem hY
  have hω := omega_mem (M := N)
  have hex (n : ℕ) : ZFSet.sep (fun z ↦ P (zfNat n) z) Y ∈ borelIn N Y := by
    obtain ⟨B, hB, h⟩ := h n
    convert hB using 1
    refine eq_of_iff ZFSet.sep_subset (mem_of_mem_borelIn hY hB).2 fun z hz ↦ ?_
    obtain ⟨z, rfl⟩ := exists_natSet ((mem_powersetIn omega_mem).mp (hYs hz)).2
    rw [ZFSet.mem_sep, and_iff_right hz, hPR n z hz, h z hz]
  have hiff {n A : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hA : A ∈ borelIn N Y) :
      (∀ z ∈ Y, z ∈ A ↔ P n z) ↔ A = ZFSet.sep (fun z ↦ P n z) Y := by
    refine ⟨fun h ↦ eq_of_iff (mem_of_mem_borelIn hY hA).2 ZFSet.sep_subset fun z hz ↦
      (h z hz).trans (by simp [hz]), fun h z hz ↦ by rw [h, ZFSet.mem_sep, and_iff_right hz]⟩
  refine ⟨ZFSet.pairSep (fun n A ↦ ∀ z ∈ Y, z ∈ A ↔ P n z) ZFSet.omega (borelIn N Y),
    pairSep_mem (by zfdef [hP]) hω hb, ⟨fun p hp ↦ ?_, fun n hn ↦ ?_⟩, fun n z hz ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨_, ZFSet.mem_pairSep.mpr ⟨_, hn, _, hex n, rfl, (hiff hn (hex n)).mpr rfl⟩,
      fun A hA ↦ ?_⟩
    obtain ⟨_, -, A', hA', he, h⟩ := ZFSet.mem_pairSep.mp hA
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (hiff hn hA').mp h
  · constructor
    · rintro ⟨A, hA, hzA⟩
      obtain ⟨_, -, A', hA', he, h⟩ := ZFSet.mem_pairSep.mp hA
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (hPR n z hz).mp ((h _ hz).mp hzA)
    · exact fun h ↦ ⟨_, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, hex n, rfl,
        (hiff (zfNat_mem_omega n) (hex n)).mpr rfl⟩, ZFSet.mem_sep.mpr ⟨hz, (hPR n z hz).mpr h⟩⟩

namespace BoN

variable {R Q : Set ℕ → ℕ → Prop}

omit [TransitiveModel N] in
private theorem fst_mem {n A f S : ZFSet.{u}} (h : ZFSet.IsFunc ZFSet.omega S f)
    (hp : ZFSet.pair n A ∈ f) : A ∈ S := (ZFSet.pair_mem_prod.mp (h.1 hp)).2

/-- The definition of the sequence, and its members. -/
theorem out (h : BoN N Y R) : (∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 N P ∧
    ∀ n z, natSet z ∈ Y → (P (zfNat n) (natSet z) ↔ R z n)) ∧
      ∀ n, ∃ B ∈ borelIn N Y, ∀ z, natSet z ∈ Y → (natSet z ∈ B ↔ R z n) := by
  obtain ⟨f, hf, hff, h⟩ := h
  refine ⟨⟨fun n z ↦ ∃ A ∈ N, ZFSet.pair n A ∈ f ∧ z ∈ A, by zfdef, fun n z hz ↦ ?_⟩, fun n ↦ ?_⟩
  · rw [← h n z hz]
    exact ⟨fun ⟨A, _, h⟩ ↦ ⟨A, h⟩, fun ⟨A, h⟩ ↦ ⟨A,
      trans (sUnion_mem (sUnion_mem hf)) (snd_mem_sUnion_sUnion h.1), h⟩⟩
  · obtain ⟨A, hA, hu⟩ := hff.2 _ (zfNat_mem_omega n)
    refine ⟨A, fst_mem hff hA, fun z hz ↦ (h n z hz).symm.trans ?_ |>.symm⟩
    exact ⟨fun ⟨A', h, hz⟩ ↦ hu A' h ▸ hz, fun hz ↦ ⟨A, hA, hz⟩⟩

theorem compl (hY : Y ∈ N) (hYs : Y ⊆ powersetIn N ZFSet.omega) (h : BoN N Y R) :
    BoN N Y fun z n ↦ ¬ R z n := by
  obtain ⟨⟨P, hP, h₁⟩, h₂⟩ := h.out
  refine boN_of_definable hY hYs (P := fun n z ↦ ¬ P n z) (by zfdef [hP])
    (fun n z hz ↦ not_congr (h₁ n z hz)) fun n ↦ ?_
  obtain ⟨B, hB, h⟩ := h₂ n
  exact ⟨_, compl_mem_borelIn hY hB, fun z hz ↦ by simp [hz, h z hz]⟩

theorem proj (hY : Y ∈ N) (hYs : Y ⊆ powersetIn N ZFSet.omega) (h : BoN N Y R) :
    BoN N Y fun z n ↦ ∃ m, R z (Nat.pair n m) := by
  obtain ⟨⟨P, hP, h₁⟩, h₂⟩ := h.out
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := N) (f := Nat.pair) Primrec₂.natPair
  have hω := omega_mem (M := N)
  have hiff (n z) (hz : natSet z ∈ Y) : (∃ y ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair (zfNat n) y) k ∈ φ ∧ P k (natSet z)) ↔ ∃ m, R z (Nat.pair n m) := by
    simp only [exists_nat, hp, exists_eq_left, h₁ _ z hz]
  refine boN_of_definable hY hYs (P := fun n z ↦ ∃ y ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair n y) k ∈ φ ∧ P k z) (by zfdef [hP]) hiff fun n ↦ ?_
  have hn : zfNat.{u} n ∈ N := nat_mem n
  obtain ⟨f, hf, hff, h⟩ := boN_of_definable hY hYs (P := fun y z ↦ ∃ k ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair (zfNat n) y) k ∈ φ ∧ P k z) (by zfdef [hP])
    (R := fun z m ↦ R z (Nat.pair n m)) (fun m z hz ↦ by
      simp only [exists_nat, hp, exists_eq_left, h₁ _ z hz]) fun m ↦ h₂ _
  refine ⟨_, union_mem_borelIn hY hf hff, fun z hz ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right hz, exists_nat]
  refine exists_congr fun m ↦ (h m z hz).symm.trans ?_ |>.symm
  exact ⟨fun ⟨A, hA, hz⟩ ↦ ⟨A, fst_mem hff hA, hA, hz⟩, fun ⟨A, _, h⟩ ↦ ⟨A, h⟩⟩

theorem comap (hY : Y ∈ N) (hYs : Y ⊆ powersetIn N ZFSet.omega) (h : BoN N Y R) {g : ℕ → ℕ}
    (hg : Nat.Primrec g) : BoN N Y fun z n ↦ R z (g n) := by
  obtain ⟨⟨P, hP, h₁⟩, h₂⟩ := h.out
  obtain ⟨φ, hφ⟩ := exists_width_of_primrec (V := N) (Nat.Primrec.succ.comp hg)
  have hφV := hφ.mem
  have hω := omega_mem (M := N)
  refine boN_of_definable hY hYs (P := fun n z ↦ ∃ k ∈ ZFSet.omega.{u},
    ZFSet.pair n (insert k k) ∈ φ ∧ P k z) (by zfdef [hP]) (fun n z hz ↦ ?_) fun n ↦ h₂ _
  have hs (k : ℕ) : ZFSet.pair (zfNat.{u} n) (insert (zfNat k) (zfNat k)) ∈ φ ↔ k + 1 = g n + 1 :=
    CreatureQSet.Width.pair_iff hφ (m := k + 1)
  simp only [exists_nat, hs, Nat.add_right_cancel_iff, exists_eq_left, h₁ _ z hz]

/-- Membership of numbers. -/
theorem memSelf (hY : Y ∈ N) (hYs : Y ⊆ powersetIn N ZFSet.omega) : BoN N Y fun z n ↦ n ∈ z :=
  boN_of_definable hY hYs (P := fun n z ↦ n ∈ z) (by zfdef) (fun n z _ ↦ zfNat_mem_natSet)
    fun n ↦ ⟨_, basic_mem_borelIn hY n, fun z hz ↦ by simp [hz]⟩

/-- A relation which does not depend on the first argument. -/
theorem param (hY : Y ∈ N) (hYs : Y ⊆ powersetIn N ZFSet.omega) {D : Set ℕ} (hD : D ∈ reals N) :
    BoN N Y fun _ n ↦ n ∈ D := by
  have hD' : natSet.{u} D ∈ N := hD
  refine boN_of_definable hY hYs (P := fun n _ ↦ n ∈ natSet D) (by zfdef)
    (fun n z _ ↦ zfNat_mem_natSet) fun n ↦ ?_
  -- the empty set and the whole set are Borel sets
  obtain ⟨B, hB, h⟩ : ∃ B ∈ borelIn N Y, ∀ z, natSet z ∈ Y → natSet z ∉ B := by
    have h₀ := memSelf hY hYs
    have h₁ := h₀.compl hY hYs
    obtain ⟨⟨P, hP, h⟩, -⟩ := h₀.out
    obtain ⟨⟨P', hP', h'⟩, -⟩ := h₁.out
    have hz (n : ℕ) : zfNat.{u} n ∈ N := nat_mem n
    obtain ⟨C₀, hC₀, k₀⟩ := h₀.out.2 0
    obtain ⟨C₁, hC₁, k₁⟩ := h₁.out.2 0
    obtain ⟨f, hf, hff, k⟩ := boN_of_definable hY hYs (P := fun n z ↦ (n = zfNat 0 ∧ zfNat 0 ∈ z) ∨
      (n ≠ zfNat 0 ∧ zfNat 0 ∉ z)) (by have := hz 0; zfdef)
      (R := fun z n ↦ (n = 0 ∧ 0 ∈ z) ∨ (n ≠ 0 ∧ 0 ∉ z))
      (fun n z _ ↦ by simp only [ne_eq, zfNat_injective.eq_iff, zfNat_mem_natSet]) fun n ↦ by
        by_cases hn : n = 0
        · exact ⟨C₀, hC₀, fun z hz ↦ (k₀ z hz).trans (by simp [hn])⟩
        · exact ⟨C₁, hC₁, fun z hz ↦ (k₁ z hz).trans (by simp [hn])⟩
    refine ⟨_, compl_mem_borelIn hY (union_mem_borelIn hY hf hff), fun z hz h ↦ ?_⟩
    refine (ZFSet.mem_sep.mp h).2 (ZFSet.mem_sep.mpr ⟨hz, ?_⟩)
    obtain ⟨n, hn⟩ : ∃ n : ℕ, (n = 0 ∧ 0 ∈ z) ∨ (n ≠ 0 ∧ 0 ∉ z) := by
      by_cases h : 0 ∈ z
      · exact ⟨0, .inl ⟨rfl, h⟩⟩
      · exact ⟨1, .inr ⟨one_ne_zero, h⟩⟩
    obtain ⟨A, hA, hzA⟩ := (k n z hz).mpr hn
    exact ⟨_, zfNat_mem_omega n, A, fst_mem hff hA, hA, hzA⟩
  by_cases hn : n ∈ D
  · exact ⟨_, compl_mem_borelIn hY hB, fun z hz ↦ by simp [hz, hn, h z hz]⟩
  · exact ⟨B, hB, fun z hz ↦ by simp [hn, h z hz]⟩

theorem inter (hY : Y ∈ N) (hYs : Y ⊆ powersetIn N ZFSet.omega) (h : BoN N Y R)
    (h' : BoN N Y Q) : BoN N Y fun z n ↦ R z n ∧ Q z n := by
  -- the complement is a union of two sets
  obtain ⟨⟨P, hP, h₁⟩, h₂⟩ := (h.compl hY hYs).out
  obtain ⟨⟨P', hP', h₁'⟩, h₂'⟩ := (h'.compl hY hYs).out
  have h0 : zfNat.{u} 0 ∈ N := nat_mem 0
  obtain ⟨π, hπ⟩ := exists_width_of_primrec (V := N) Nat.Primrec.left
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := N) Nat.Primrec.right
  have hπV := hπ.mem
  have hσV := hσ.mem
  have hω := omega_mem (M := N)
  have key : BoN N Y fun z k ↦ (k.unpair.2 = 0 ∧ ¬ R z k.unpair.1) ∨
      (k.unpair.2 ≠ 0 ∧ ¬ Q z k.unpair.1) := by
    refine boN_of_definable hY hYs (P := fun k z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
      ZFSet.pair k n ∈ π ∧ ZFSet.pair k m ∈ σ ∧ ((m = zfNat 0 ∧ P n z) ∨ (m ≠ zfNat 0 ∧ P' n z)))
      (by zfdef [hP, hP']) (fun k z hz ↦ ?_) fun k ↦ ?_
    · simp only [exists_nat, CreatureQSet.Width.pair_iff hπ, CreatureQSet.Width.pair_iff hσ,
        exists_and_left, exists_eq_left, ne_eq, zfNat_injective.eq_iff, h₁ _ z hz, h₁' _ z hz]
    · by_cases hk : k.unpair.2 = 0
      · obtain ⟨B, hB, h⟩ := h₂ k.unpair.1
        exact ⟨B, hB, fun z hz ↦ (h z hz).trans (by simp [hk])⟩
      · obtain ⟨B, hB, h⟩ := h₂' k.unpair.1
        exact ⟨B, hB, fun z hz ↦ (h z hz).trans (by simp [hk])⟩
  convert (key.proj hY hYs).compl hY hYs using 3 with z n
  simp only [Nat.unpair_pair, not_exists, not_or, not_and, not_not]
  exact ⟨fun h m ↦ ⟨fun _ ↦ h.1, fun _ ↦ h.2⟩, fun h ↦ ⟨(h 0).1 rfl, (h 1).2 one_ne_zero⟩⟩

end BoN

variable {α β : Type*} [Primcodable α] [Primcodable β]

/-- The relation between elements of `Y` and elements of a countable type is a sequence of Borel
sets in the model. -/
def Bo (N : Set ZFSet.{u}) [TransitiveModel N] (Y : ZFSet.{u}) (R : Set ℕ → α → Prop) : Prop :=
  BoN N Y fun z n ↦ ∃ a, decode n = some a ∧ R z a

/-- The set `Y` is a set of subsets of `ω` in the model. -/
structure IsSpace (N : Set ZFSet.{u}) [TransitiveModel N] (Y : ZFSet.{u}) : Prop where
  mem : Y ∈ N
  sub : Y ⊆ powersetIn N ZFSet.omega

namespace Bo

variable {R Q : Set ℕ → α → Prop} (hY : IsSpace N Y)

theorem of_iff (h : Bo N Y R) (e : ∀ z a, R z a ↔ Q z a) : Bo N Y Q := by
  have : R = Q := funext fun z ↦ funext fun a ↦ propext (e z a)
  exact this ▸ h

theorem nat_iff {R : Set ℕ → ℕ → Prop} : Bo N Y R ↔ BoN N Y R := by simp [Bo]

include hY

theorem comp {P : Set ℕ → β → Prop} (h : Bo N Y P) {f : α → β} (hf : Primrec f) :
    Bo N Y fun z a ↦ P z (f a) := by
  have hF : Primrec fun n : ℕ ↦ ((decode n : Option α).map fun a ↦ encode (f a) + 1).getD 0 :=
    Primrec.option_getD.comp (Primrec.option_map .decode
      (Primrec.succ.comp (Primrec.encode.comp (hf.comp .snd)))) (.const 0)
  have h₁ := (BoN.param hY.mem hY.sub (D := {n | ¬ n = 0}) (arithClosed_reals.compl
    arithClosed_reals.zero)).comap hY.mem hY.sub (Primrec.nat_iff.mp hF)
  have h₂ := (BoN.comap hY.mem hY.sub h Nat.Primrec.pred).comap hY.mem hY.sub
    (Primrec.nat_iff.mp hF)
  unfold Bo
  convert h₁.inter hY.mem hY.sub h₂ using 3 with z n
  cases hn : (decode n : Option α) <;> simp

/-- Arithmetical relations which do not depend on the first argument. -/
theorem ar {R : α → Prop} (h : Ar (reals N) R) : Bo N Y fun _ ↦ R :=
  BoN.param hY.mem hY.sub h

theorem mem {f : α → ℕ} (hf : Primrec f) : Bo N Y fun z a ↦ f a ∈ z :=
  comp hY (P := fun z n ↦ n ∈ z) (nat_iff.mpr (BoN.memSelf hY.mem hY.sub)) hf

theorem prim {R : α → Prop} (h : PrimrecPred R) : Bo N Y fun _ ↦ R :=
  ar hY (Ar.prim arithClosed_reals h)

theorem not (h : Bo N Y R) : Bo N Y fun z a ↦ ¬ R z a := by
  have h₁ : Bo N Y fun _ (_ : α) ↦ True := prim hY (PrimrecPred.of_eq
    (p := fun _ : α ↦ (0 : ℕ) = 0) (Primrec.eq.comp (.const 0) (.const 0)) (by simp))
  unfold Bo
  convert BoN.inter hY.mem hY.sub h₁ (BoN.compl hY.mem hY.sub h) using 3 with z n
  cases hn : (decode n : Option α) <;> simp

theorem and (h : Bo N Y R) (h' : Bo N Y Q) : Bo N Y fun z a ↦ R z a ∧ Q z a := by
  unfold Bo
  convert BoN.inter hY.mem hY.sub h h' using 3 with z n
  cases hn : (decode n : Option α) <;> simp

theorem or (h : Bo N Y R) (h' : Bo N Y Q) : Bo N Y fun z a ↦ R z a ∨ Q z a :=
  (not hY (and hY (not hY h) (not hY h'))).of_iff fun _ _ ↦ by tauto

theorem imp (h : Bo N Y R) (h' : Bo N Y Q) : Bo N Y fun z a ↦ R z a → Q z a :=
  (not hY (and hY h (not hY h'))).of_iff fun _ _ ↦ by tauto

theorem iff (h : Bo N Y R) (h' : Bo N Y Q) : Bo N Y fun z a ↦ (R z a ↔ Q z a) :=
  (and hY (imp hY h h') (imp hY h' h)).of_iff fun _ _ ↦ by tauto

theorem ex {P : Set ℕ → α → β → Prop} (h : Bo N Y fun z (p : α × β) ↦ P z p.1 p.2) :
    Bo N Y fun z a ↦ ∃ b, P z a b := by
  unfold Bo
  convert BoN.proj hY.mem hY.sub h using 3 with z n
  simp only [decode_prod_val, Nat.unpair_pair, Option.bind_eq_some_iff, Option.map_eq_some_iff]
  constructor
  · rintro ⟨a, ha, b, hb⟩
    exact ⟨encode b, (a, b), ⟨a, ha, b, encodek b, rfl⟩, hb⟩
  · rintro ⟨m, _, ⟨a, ha, b, -, rfl⟩, hb⟩
    exact ⟨a, ha, b, hb⟩

theorem all {P : Set ℕ → α → β → Prop} (h : Bo N Y fun z (p : α × β) ↦ P z p.1 p.2) :
    Bo N Y fun z a ↦ ∀ b, P z a b :=
  (not hY (ex hY (P := fun z a b ↦ ¬ P z a b) (not hY h))).of_iff fun _ _ ↦ by simp

theorem eq {f g : α → β} (hf : Primrec f) (hg : Primrec g) : Bo N Y fun _ a ↦ f a = g a := by
  classical exact prim hY (Primrec.eq.comp hf hg)

theorem lt {f g : α → ℕ} (hf : Primrec f) (hg : Primrec g) : Bo N Y fun _ a ↦ f a < g a :=
  prim hY (Primrec.nat_lt.comp hf hg)

theorem le {f g : α → ℕ} (hf : Primrec f) (hg : Primrec g) : Bo N Y fun _ a ↦ f a ≤ g a :=
  prim hY (Primrec.nat_le.comp hf hg)

/-- The members of the sequence are Borel sets. -/
theorem exists_borel (h : Bo N Y R) (a : α) : ∃ B ∈ borelIn N Y, ∀ z, natSet z ∈ Y →
    (natSet z ∈ B ↔ R z a) := by
  have hB := (BoN.out (comp hY (P := R) (f := fun _ : ℕ ↦ a) h (.const a))).2 0
  simpa using hB

omit hY in
/-- A Borel set as a relation. -/
theorem of_mem (hY : IsSpace N Y) (hB : B ∈ borelIn N Y) : Bo N Y fun z (_ : α) ↦ natSet z ∈ B := by
  have hBN := (mem_of_mem_borelIn hY.mem hB).1
  refine comp hY (P := fun z (_ : ℕ) ↦ natSet z ∈ B) (f := fun _ ↦ 0) (nat_iff.mpr ?_) (.const 0)
  exact boN_of_definable hY.mem hY.sub (P := fun _ z ↦ z ∈ B) (by zfdef) (fun _ _ _ ↦ Iff.rfl)
    fun _ ↦ ⟨B, hB, fun _ _ ↦ Iff.rfl⟩

omit hY in
/-- A sequence of sets which is definable over the model is a sequence of Borel sets if its members
are Borel sets. -/
theorem of_definable (hY : IsSpace N Y) {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 N P)
    {R : Set ℕ → ℕ → Prop} (hPR : ∀ n z, natSet z ∈ Y → (P (zfNat n) (natSet z) ↔ R z n))
    (h : ∀ n, ∃ B ∈ borelIn N Y, ∀ z, natSet z ∈ Y → (natSet z ∈ B ↔ R z n)) : Bo N Y R :=
  nat_iff.mpr (boN_of_definable hY.mem hY.sub hP hPR h)

end Bo

/-- Prove that a relation is a sequence of Borel sets, or that a function is primitive recursive,
from the shape of the expression. The arguments are a proof that the set is a space, and known facts
of these kinds. -/
syntax "borel " ident ("[" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| borel $h:ident) => `(tactic| borel $h:ident [])
| `(tactic| borel $h:ident [$hs,*]) => do
  let alts ← hs.getElems.mapM fun t ↦ `(tactic| first
    | with_reducible exact $t
    | with_reducible refine Primrec.comp $t ?_
    | with_reducible refine Primrec₂.comp $t ?_ ?_
    | with_reducible refine Bo.comp $h $t ?_)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| repeat' ((try beta_reduce); first
    | with_reducible exact primrec_self
    | with_reducible exact Primrec.id
    | with_reducible exact Primrec.fst
    | with_reducible exact Primrec.snd
    | with_reducible exact Primrec.const _
    | ($user:tactic)
    | with_reducible refine Primrec.fst.comp ?_
    | with_reducible refine Primrec.snd.comp ?_
    | with_reducible refine Primrec.pair ?_ ?_
    | with_reducible refine Primrec.option_some.comp ?_
    | with_reducible refine Primrec.encode.comp ?_
    | with_reducible refine Primrec.decode.comp ?_
    | with_reducible refine Primrec.list_getElem?.comp ?_ ?_
    | with_reducible refine Primrec.list_append.comp ?_ ?_
    | with_reducible refine Primrec.list_length.comp ?_
    | with_reducible refine Primrec.succ.comp ?_
    | with_reducible refine Primrec.nat_add.comp ?_ ?_
    | with_reducible refine Primrec.nat_sub.comp ?_ ?_
    | with_reducible refine Bo.and $h ?_ ?_
    | with_reducible refine Bo.or $h ?_ ?_
    | with_reducible refine Bo.not $h ?_
    | with_reducible refine Bo.eq $h ?_ ?_
    | with_reducible refine Bo.le $h ?_ ?_
    | with_reducible refine Bo.lt $h ?_ ?_
    | with_reducible refine Bo.ex $h ?_
    | with_reducible refine Bo.all $h ?_
    | with_reducible refine Bo.mem $h ?_
    | with_reducible refine Bo.iff $h ?_ ?_
    | with_reducible refine Bo.imp $h ?_ ?_))

/-- **Preimages.** Let `F` be a map between two spaces of the model such that the relation `k ∈ F z`
is a sequence of Borel sets. Then the preimages of Borel sets are Borel sets. -/
theorem preimage_mem_borelIn {Y' : ZFSet.{u}} (hY : IsSpace N Y) (hY' : IsSpace N Y')
    {F : Set ℕ → Set ℕ} (hF : Bo N Y fun z k ↦ k ∈ F z)
    (hFY : ∀ z, natSet z ∈ Y → natSet.{u} (F z) ∈ Y') {A : ZFSet.{u}} (hA : A ∈ borelIn N Y') :
    ∃ B ∈ borelIn N Y, ∀ z, natSet z ∈ Y → (natSet z ∈ B ↔ natSet (F z) ∈ A) := by
  have hYm := hY.mem
  have hYm' := hY'.mem
  have hb := borelIn_mem hYm
  have hb' := borelIn_mem hYm'
  have hω := omega_mem (M := N)
  obtain ⟨⟨P, hP, hPF⟩, hF'⟩ := (Bo.nat_iff.mp hF).out
  -- the graph of the map
  let Γ (z w : ZFSet.{u}) : Prop := ∀ k ∈ ZFSet.omega.{u}, k ∈ w ↔ P k z
  have hΓ : Definable2 N Γ := by zfdef [hP]
  have hΓi (z w : Set ℕ) (hz : natSet z ∈ Y) : Γ (natSet z) (natSet w) ↔ w = F z := by
    refine ⟨fun h ↦ Set.ext fun k ↦ ?_, ?_⟩
    · rw [← zfNat_mem_natSet.{u}, h _ (zfNat_mem_omega k), hPF k z hz]
    · rintro rfl k hk
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      rw [zfNat_mem_natSet, hPF k z hz]
  have hreal {x Z : ZFSet.{u}} (hZ : IsSpace N Z) (hx : x ∈ Z) : ∃ w, natSet w = x :=
    exists_natSet ((mem_powersetIn hω).mp (hZ.sub hx)).2
  -- the statement of the induction
  let Φ (A : ZFSet.{u}) : Prop := ∃ B ∈ borelIn N Y, ∀ z ∈ Y, ∀ w ∈ Y', Γ z w → (z ∈ B ↔ w ∈ A)
  have hΦ : Definable1 N Φ := by zfdef [hΓ]
  suffices h : Φ A by
    obtain ⟨B, hB, h⟩ := h
    exact ⟨B, hB, fun z hz ↦ h _ hz _ (hFY z hz) ((hΓi z _ hz).mpr rfl)⟩
  refine borel_induction hYm' hΦ (fun k ↦ ?_) (fun A _ ⟨B, hB, h⟩ ↦ ?_) (fun f hf hff ih ↦ ?_) hA
  · obtain ⟨B, hB, h⟩ := hF' k
    refine ⟨B, hB, fun z hz w hw hzw ↦ ?_⟩
    obtain ⟨z, rfl⟩ := hreal hY hz
    obtain ⟨w, rfl⟩ := hreal hY' hw
    rw [h z hz, ZFSet.mem_sep, and_iff_right hw, zfNat_mem_natSet, (hΓi z w hz).mp hzw]
  · refine ⟨_, compl_mem_borelIn hYm hB, fun z hz w hw hzw ↦ ?_⟩
    simp [hz, hw, h z hz w hw hzw]
  · have hseq : BoN N Y fun z n ↦ ∃ A, ZFSet.pair (zfNat n) A ∈ f ∧ natSet (F z) ∈ A := by
      refine boN_of_definable hYm hY.sub (P := fun n z ↦ ∃ A ∈ borelIn N Y', ZFSet.pair n A ∈ f ∧
        ∃ w ∈ Y', Γ z w ∧ w ∈ A) (by zfdef [hΓ]) (fun n z hz ↦ ?_) fun n ↦ ?_
      · constructor
        · rintro ⟨A, -, hA, w, hw, hzw, h⟩
          obtain ⟨w, rfl⟩ := hreal hY' hw
          exact ⟨A, hA, (hΓi z w hz).mp hzw ▸ h⟩
        · exact fun ⟨A, hA, h⟩ ↦ ⟨A, (ZFSet.pair_mem_prod.mp (hff.1 hA)).2, hA, _, hFY z hz,
            (hΓi z _ hz).mpr rfl, h⟩
      · obtain ⟨A, hA, hu⟩ := hff.2 _ (zfNat_mem_omega n)
        obtain ⟨B, hB, h⟩ := ih _ A hA
        refine ⟨B, hB, fun z hz ↦ (h _ hz _ (hFY z hz) ((hΓi z _ hz).mpr rfl)).trans ?_⟩
        exact ⟨fun h ↦ ⟨A, hA, h⟩, fun ⟨A', hA', h⟩ ↦ hu A' hA' ▸ h⟩
    obtain ⟨g, hg, hgf, h⟩ := hseq
    refine ⟨_, union_mem_borelIn hYm hg hgf, fun z hz w hw hzw ↦ ?_⟩
    obtain ⟨z, rfl⟩ := hreal hY hz
    obtain ⟨w, rfl⟩ := hreal hY' hw
    obtain rfl := (hΓi z w hz).mp hzw
    rw [ZFSet.mem_sep, ZFSet.mem_sep, and_iff_right hz, and_iff_right hw, exists_nat, exists_nat]
    refine exists_congr fun n ↦ ?_
    constructor
    · rintro ⟨B, -, hB⟩
      obtain ⟨A, hA⟩ := (h n z hz).mp ⟨B, hB⟩
      exact ⟨A, (ZFSet.pair_mem_prod.mp (hff.1 hA.1)).2, hA⟩
    · rintro ⟨A, -, hA⟩
      obtain ⟨B, hB⟩ := (h n z hz).mpr ⟨A, hA⟩
      exact ⟨B, (ZFSet.pair_mem_prod.mp (hgf.1 hB.1)).2, hB⟩

end TopologyByExample.Forcing.EightModels
