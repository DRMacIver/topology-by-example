/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularBridgeRows
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Prefix listings and the colors of first splits

The internal listing strictly below a level also bounds the number of
prefixes through any earlier level. Conversely the actual prefixes through a
level already provide all the required codes below it. For colors one can
use any finite bound on the internally admitted thresholds. Going back,
admit precisely the thresholds at most the chosen color.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Function TopologyByExample.Cardinals
open TopologyByExample.Cardinals.SingularTests (I Branch)

namespace TopologyByExample.Forcing.Singular.Bridge

variable {B : Set Branch} {R C : ZFSet.{0}}

/-- The actual prefixes through a fixed level. -/
abbrev Prefix (B : Set Branch) (i : I) :=
  Set.range (fun b : B ↦ fun j : Set.Iic i ↦ b.val j.val)

theorem Rows.prefixes (r : Rows B R) (h : SmallLevels Set.univ A H R) (i : I) :
    #(Prefix B i) ≤ aleph 1 := by
  obtain ⟨t, ht⟩ := level_above i
  obtain ⟨P, _, hp, hs⟩ := h _ (level t).property
  have hcard : P.card ≤ aleph 1 :=
    (hasInjectionIn_univ_iff.mp hp).trans_eq card_aleph1In_univ
  have code (p : Prefix B i) : ∃ s : P, ∀ j : Set.Iic i,
      (level j.val).val ∈ s.val ↔ p.val j = true := by
    obtain ⟨b, hb⟩ := p.property
    obtain ⟨s, hsP, he⟩ := hs _ (r.index b).property
    refine ⟨⟨s, hsP⟩, fun j ↦ ?_⟩
    have hj : j.val < t := j.property.trans_lt ht
    rw [← hb]
    exact (he _ (level_mem.mpr hj)).trans (r.bit b j.val)
  choose g hg using code
  have hi : Injective g := by
    intro p q he
    refine Subtype.ext (funext fun j ↦ Bool.eq_iff_iff.mpr ?_)
    rw [← hg p j, ← hg q j, he]
  exact (mk_le_card hi).trans hcard

theorem Rows.smallLevels (r : Rows B R) (h : ∀ i, #(Prefix B i) ≤ aleph 1) :
    SmallLevels Set.univ A H R := by
  intro t ht
  obtain ⟨i, rfl⟩ := exists_level ht
  let g (p : Prefix B i) := ZFSet.range
    (fun j : {j : Set.Iic i // p.val j = true} ↦ (level j.val.val).val)
  refine ⟨ZFSet.range g, Set.mem_univ _, hasInjectionIn_univ_iff.mpr
    (((card_range_le g).trans (h i)).trans_eq card_aleph1In_univ.symm), fun a ha ↦ ?_⟩
  obtain ⟨b, hb⟩ := r.index.surjective ⟨a, ha⟩
  let p : Prefix B i := ⟨_, Set.mem_range_self b⟩
  refine ⟨g p, ZFSet.mem_range.mpr ⟨p, rfl⟩, fun j hj ↦ ?_⟩
  obtain ⟨k, rfl⟩ := exists_level (isOrdinal_aleph1In.isTransitive.mem_trans hj
    (level i).property)
  have he : (r.index b).val = a := congrArg Subtype.val hb
  dsimp only [g]
  rw [← he, r.bit, ZFSet.mem_range]
  constructor
  · rintro ⟨l, hl⟩
    rw [← level_injective hl]
    exact l.property
  · exact fun hk ↦ ⟨⟨⟨k, (level_mem.mp hj).le⟩, hk⟩, rfl⟩

theorem of_boundedColors (h : BoundedColors H C) :
    ∃ c : I → ℕ, ∀ i n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ c i := by
  have hb (i : I) : ∃ m : ℕ, ∀ n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ m := by
    obtain ⟨m, hm, hs⟩ := h _ (level i).property
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨k, fun n hn ↦ (zfNat_mem_iff.mp (hs _ (zfNat_mem_omega n) hn)).le⟩
  exact Classical.skolem.mp hb

theorem to_boundedColors (c : I → ℕ) :
    ∃ C : ZFSet.{0}, BoundedColors H C ∧
      ∀ i n, n ≤ c i → ZFSet.pair (level i).val (zfNat n) ∈ C := by
  let D := {p : I × ℕ // p.2 ≤ c p.1}
  let g (p : D) := ZFSet.pair (level p.val.1).val (zfNat p.val.2)
  refine ⟨ZFSet.range g, ?_, fun i n h ↦ ZFSet.mem_range.mpr ⟨⟨(i, n), h⟩, rfl⟩⟩
  intro t ht
  obtain ⟨i, rfl⟩ := exists_level ht
  refine ⟨zfNat (c i + 1), zfNat_mem_omega _, fun n _ hn ↦ ?_⟩
  obtain ⟨p, hp⟩ := ZFSet.mem_range.mp hn
  obtain ⟨hi, he⟩ := ZFSet.pair_inj.mp hp
  rw [← he, ← level_injective hi]
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le p.property)

theorem Rows.of_high (r : Rows B R) {c : I → ℕ}
    (hc : ∀ i n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ c i)
    {n : ℕ} {x y : B} (h : High H R C (zfNat n) (r.index x).val (r.index y).val) :
    SingularTests.High c n x.val y.val := by
  intro i he hd
  refine hc i n (h _ (level i).property (fun j hj ↦ ?_) (fun h ↦ hd ((r.same_bit x y i).mp h)))
  obtain ⟨k, rfl⟩ := exists_level (isOrdinal_aleph1In.isTransitive.mem_trans hj
    (level i).property)
  exact (r.same_bit x y k).mpr (he k (level_mem.mp hj))

theorem Rows.to_high (r : Rows B R) {c : I → ℕ}
    (hc : ∀ i n, n ≤ c i → ZFSet.pair (level i).val (zfNat n) ∈ C)
    {n : ℕ} {x y : B} (h : SingularTests.High c n x.val y.val) :
    High H R C (zfNat n) (r.index x).val (r.index y).val := by
  intro t ht he hd
  obtain ⟨i, rfl⟩ := exists_level ht
  exact hc i n (h i (fun j hj ↦ (r.same_bit x y j).mp (he _ (level_mem.mpr hj)))
    (fun h ↦ hd ((r.same_bit x y i).mpr h)))

assert_standard_axioms Rows.prefixes
assert_standard_axioms Rows.smallLevels

end TopologyByExample.Forcing.Singular.Bridge
