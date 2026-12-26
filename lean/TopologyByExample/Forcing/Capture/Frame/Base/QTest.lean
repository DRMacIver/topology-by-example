/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.QClosure
import Mathlib.Order.Filter.Finite

/-!
# Testing positivity for families of sets of letters

Apply countable reduction to the request that all labels in a piece be
in the given set. This gives measurability of positivity, which allows
the general filter construction to make simultaneous decisions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel


open Trace CreatureQSet CreatureQSet.Params PartitionForcing
open Filter (atTop)

namespace Coding

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S X B Y a δ z q i j l d e O : ZFSet.{u}} {D : Params M}
  {R T U : ZFSet.{u} → Prop}

variable {w H p α ξ : ZFSet.{u}}
variable {G : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Encode a ternary test as a single member of the algebra. -/
theorem store_test (h : Domain S) {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (ht : Ternary S B P) :
    ∃ H ∈ B, ∀ z ∈ S, ∀ q ∈ S, ∀ w ∈ S, row H z (ZFSet.pair q w) ↔ P z q w := by
  refine ⟨_, ht.test, fun z hz q hq w hw ↦ ?_⟩
  simp only [row, ZFSet.mem_sep, unpack_pair, and_iff_right (h.pair hz (h.pair hq hw))]

/-- A level and a label encode this letter. -/
def Paired (j d l : ZFSet.{u}) : Prop :=
  j ∈ ZFSet.omega ∧ d ∈ ZFSet.omega ∧ l ∈ ZFSet.omega ∧ l = pairNat j d

/-- The natural pairing operation is readable as a relation. -/
theorem paired_test (h : Algebra S B) (hs : Stored V S B) : Ternary S B Paired := by
  have hω := omega_mem (M := V)
  have hh : ZFSet.prod ZFSet.omega ZFSet.omega ⊆ S := by
    intro w hw
    obtain ⟨j, hj, d, hd, rfl⟩ := ZFSet.mem_prod.mp hw
    exact h.pair (h.nat hj) (h.nat hd)
  let P (w l : ZFSet.{u}) := ∃ j ∈ ZFSet.omega, ∃ d ∈ ZFSet.omega,
    w = ZFSet.pair j d ∧ l = pairNat j d
  have hp : Definable2 V P := by unfold P; zfdef [definable3_pairNat]
  have ht := count_test h hs (prod_mem hω hω) hω hasInjectionIn_omega_prod_omega
    isCountableIn_omega hh h.nat hp
  refine Read.of_iff h.toDomain (ht.app (.pair (.var 0) (.var 1)) (.var 2)) fun ρ _ ↦ ?_
  simp only [P, Paired, ZFSet.pair_mem_prod, ZFSet.pair_inj]
  constructor
  · rintro ⟨⟨hj, hd⟩, hl, j, -, d, -, ⟨rfl, rfl⟩, he⟩
    exact ⟨hj, hd, hl, he⟩
  · rintro ⟨hj, hd, hl, he⟩
    exact ⟨⟨hj, hd⟩, hl, _, hj, _, hd, ⟨rfl, rfl⟩, he⟩

/-- The extra test asks only that all letters be included. -/
def Included (G : ZFSet.{u} → ZFSet.{u} → Prop) (z _q w : ZFSet.{u}) : Prop :=
  ∀ d ∈ (unpack w).2, ∃ l ∈ ZFSet.omega, Paired (unpack w).1 d l ∧ G z l

/-- Decoding the extra test. -/
theorem included_iff (ho : O ⊆ ZFSet.omega) (j : ℕ) :
    Included G z q (ZFSet.pair (zfNat j) O) ↔ ∀ d ∈ nums O, G z (letter j d) := by
  simp only [Included, unpack_pair]
  constructor
  · intro h d hd
    obtain ⟨l, -, ⟨-, -, -, rfl⟩, hh⟩ := h _ hd
    exact hh
  · intro h d hd
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ho hd)
    exact ⟨_, letter_mem j d, ⟨zfNat_mem_omega _, zfNat_mem_omega _, letter_mem _ _, rfl⟩,
      h d hd⟩

/-- The prescription can be met for every cutoff. -/
def Enough (V : Set ZFSet.{u}) [TransitiveModel V] (D : Params M)
    (Y H a z : ZFSet.{u}) : Prop :=
  ∀ q ∈ ZFSet.omega, ∃ w ∈ pool V, Accept V D Y a q w ∧ row H z (ZFSet.pair q w)

/-- For a countable ordinal of prescriptions this is a test. -/
theorem enough_test (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (D : Params M) (hy : Y ∈ V) (hH : H ∈ B) (hδ : δ ∈ aleph1In V) :
    Unary S B (fun z ↦ ∀ a, Small δ a → Enough V D Y H a z) := by
  have h := F.alg
  have hω := F.naturals
  have hw := hs.countable h pool_mem pool_countable (pool_sub V h.toDomain)
  have hw' := pool_mem (V := V)
  have hv := trans hs.tests hH
  have hd := trans aleph1In_mem hδ
  have hd' : Definable2 V (fun a z ↦ ¬ Enough V D Y H a z) := by
    unfold Enough row
    zfdef [accept_def hmv D hy]
  have ht := hs.union (b3FinSubsetsIn_mem hd) (fin_countable hd
    (isCountableIn_of_mem_aleph1In hδ)) hd' (by
      intro a ha
      have ha' := trans (b3FinSubsetsIn_mem hd) ha
      apply Unary.test
      unfold Enough
      trace_def h [accept_test hmv h hs D hy ha', binary_row h hH])
  refine Read.of_iff h.toDomain (Read.not h (ht.unary h)) fun ρ _ ↦ ?_
  simp only [not_exists, not_and, not_not, fin_iff hd]

/-- Largeness is a measurable positivity notion. -/
theorem positive (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hv : D.Valid V) (hy : Y ∈ V) :
    Positive S B (Large D Y) where
  letters := F.naturals
  witness _ := Large.witness
  mono _ _ := Large.mono
  cover _ _ _ := Large.cover
  test G hg := by
    have h := F.alg
    have hω := F.naturals
    have ht : Ternary S B (Included G) := by
      unfold Included
      trace_def h [paired_test h hs, hg]
    obtain ⟨H, hH, hh⟩ := store_test h.toDomain ht
    obtain ⟨e, he, hi⟩ := pool_countable (V := V)
    obtain ⟨δ, hc⟩ := exists_closed hmv F hs hl hv hy he hi hH
    refine Read.of_iff h.toDomain (enough_test hmv F hs D hy hH
      (hv.aleph1.symm ▸ hc.count)) fun ρ hρ ↦ ?_
    let z := ρ 0
    have hz : z ∈ S := hρ 0
    have hh' (n j : ℕ) {O : ZFSet.{u}} (ho : O ∈ b3FinSubsetsIn V ZFSet.omega) :
        row H z (ZFSet.pair (zfNat n) (ZFSet.pair (zfNat j) O)) ↔
          ∀ d ∈ nums O, G z (letter j d) :=
      (hh z hz _ (h.nat (zfNat_mem_omega n)) _
        (h.pair (h.nat (zfNat_mem_omega j)) (fin_sub V h.toDomain ho))).trans
          (included_iff ((fin_iff omega_mem).mp ho).2 j)
    constructor
    · intro ht
      refine hc.large hz fun a ha ↦ .of_forall fun n ↦ ?_
      obtain ⟨w, -, hw, hr⟩ := ht a ha _ (zfNat_mem_omega n)
      obtain ⟨w, hw⟩ := choose hi hw hr
      obtain ⟨j, hj, O, ho, rfl⟩ := ZFSet.mem_prod.mp hw.1.2.1
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨j, O, hw, (hh' n j ho).mp hw.2.1⟩
    · intro ht a ha q hq
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hq
      obtain ⟨j, hj, A, hb, ha'⟩ := ht a ⟨ha.1, fun _ hx ↦
        isOrdinal_aleph1In.isTransitive _ hc.count (ha.2 hx)⟩ n n
      obtain ⟨O, ho, hs, rfl⟩ := encode V hb
      have hw : ZFSet.pair (zfNat j) O ∈ pool V :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, ho⟩
      exact ⟨_, hw, ⟨hq, hw, _, zfNat_mem_omega j, O, ho, rfl,
        piece_iff.mpr ⟨hj, hs, hb, fun d hd ↦ (ha' d hd).2⟩⟩,
        (hh' n j ho).mpr fun d hd ↦ (ha' d hd).1⟩

/-- A starting family which requires the level of the letter to tend to infinity. -/
def Later (z l : ZFSet.{u}) : Prop :=
  ∃ j ∈ ZFSet.omega, ∃ d ∈ ZFSet.omega, Paired j d l ∧ (z ∈ ZFSet.omega → z ∈ j)

/-- Requiring the level to increase also forces the letters to escape any finite set. -/
theorem escapes (h : Domain S) : Escapes S Later := by
  intro z hz
  refine ⟨z, h.nat hz, ?_⟩
  rintro l _ ⟨j, hj, d, hd, ⟨-, -, -, rfl⟩, hn⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
  have hsub : zfNat.{u} j ⊆ pairNat (zfNat j) (zfNat d) := by
    rw [pairNat_zfNat, zfNat_subset_iff]
    exact Nat.le_add_left _ _
  exact hsub (hn hz)

/-- Every finite set of lower bounds on the level is compatible with positivity. -/
theorem later_scheme (F : Frame V S X B) (hs : Stored V S B) (D : Params M) (Y : ZFSet.{u}) :
    Scheme S B (Large D Y) Later where
  test := by
    have h := F.alg
    have hω := F.naturals
    unfold Later
    trace_def h [paired_test h hs]
  joint t ht := by
    have h (z : ZFSet.{u}) : ∀ᶠ j in atTop, z ∈ ZFSet.omega → z ∈ zfNat j := by
      by_cases hz : z ∈ ZFSet.omega
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hz
        exact (Filter.eventually_gt_atTop n).mono fun _ hn _ ↦ zfNat_mem_iff.mpr hn
      exact .of_forall fun _ hz' ↦ (hz hz').elim
    obtain ⟨b, hb⟩ := ht.1.exists_finset_coe
    have hh := (Filter.eventually_all_finset b (l := atTop)
      (p := fun z j ↦ z ∈ ZFSet.omega → z ∈ zfNat j)).mpr fun z _ ↦ h z
    refine large_tail D Y (hh.mono fun j hj d z hz ↦ ?_)
    exact ⟨_, zfNat_mem_omega j, _, zfNat_mem_omega d,
      ⟨zfNat_mem_omega _, zfNat_mem_omega _, letter_mem _ _, rfl⟩,
      hj z (by rw [← Finset.mem_coe, hb]; exact hz)⟩

end Coding

end TopologyByExample.Forcing.Capture
