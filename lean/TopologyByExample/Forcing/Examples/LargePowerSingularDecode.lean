/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularEncode

/-!
# Compatibility implies alignment

The equality of the five relations on the common support gives agreement
of both forcing conditions, freshness of changed vertices, the same
repetitions among the slots and agreement of all prescribed slot bits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFSet (pair prod)

variable {M : Set ZFSet.{u}} [TransitiveModel M]
variable {A n U W x y p q p' q' d e : ZFSet.{u}}

private def Same (A U W x y p q p' q' : ZFSet.{u}) : Prop :=
  ∀ k : ℕ, ∀ i ∈ U, i ∈ W → ∀ j ∈ U, j ∈ W →
    (fact A x p q (zfNat k) i j ↔ fact A y p' q' (zfNat k) i j)

private theorem same_of_compat {K : ZFSet.{u}} (hk : K ∈ M)
    (hd : Records A U x p q d) (he : Records A W y p' q' e)
    (h : (addOmega1Poset M K hk).Compat d e) : Same A U W x y p q p' q' := by
  obtain ⟨r, hr, hrd, hre⟩ := h
  intro k i hi hi' j hj hj'
  obtain ⟨b, _, hb, hbf⟩ := hd.2.2.2 _ (zfNat_mem_omega k) i hi j hj
  obtain ⟨c, _, hc, hcf⟩ := he.2.2.2 _ (zfNat_mem_omega k) i hi' j hj'
  have hbc := ((mem_addOmega1Poset_P hk).mp hr).2.2.1.2 _ _ _
    (((addOmega1Poset_le_iff hk).mp hrd).2.2 hb) (((addOmega1Poset_le_iff hk).mp hre).2.2 hc)
  exact hbf.symm.trans (hbc.symm ▸ hcf)

private theorem agreed {s t Z : ZFSet.{u}}
    (hs : s ⊆ prod Z (zfNat 2)) (ht : t ⊆ prod Z (zfNat 2))
    (hfs : IsFunction s) (hft : IsFunction t)
    (hsu : dom s ⊆ prod U U) (htw : dom t ⊆ prod W W)
    (h : ∀ i ∈ U, i ∈ W → ∀ j ∈ U, j ∈ W →
      (pair (pair i j) (zfNat 1) ∈ s ↔ pair (pair i j) (zfNat 1) ∈ t)) : Agree s t := by
  intro z b c hb hc
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hsu (mem_dom.mpr ⟨b, hb⟩))
  obtain ⟨hi', hj'⟩ := ZFSet.pair_mem_prod.mp (htw (mem_dom.mpr ⟨c, hc⟩))
  refine bit_eq (ZFSet.pair_mem_prod.mp (hs hb)).2 (ZFSet.pair_mem_prod.mp (ht hc)).2 ?_
  constructor
  · rintro rfl
    exact hft.2 _ _ _ hc ((h _ hi hi' _ hj hj').mp hb)
  · rintro rfl
    exact hfs.2 _ _ _ hb ((h _ hi hi' _ hj hj').mpr hc)

private theorem tuple_mem (h : ZFSet.IsFunc n A x) {i} (hi : i ∈ n) :
    pair i (apply x i) ∈ x :=
  pair_apply_mem (isFunction_of_isFunc h) ((dom_eq_of_isFunc h).symm ▸ hi)

private theorem vertex_mem (h : Records A U x p q d) {a} (ha : a ∈ vertices x p) :
    a ∈ U := by
  rcases ZFSet.mem_union.mp ha with h1 | h1
  · exact (ZFSet.pair_mem_prod.mp (h.1 (mem_ran.mp h1).choose_spec)).2
  · exact (ZFSet.pair_mem_prod.mp (h.2.1 (mem_dom.mp h1).choose_spec)).1

private theorem pattern_iff (hx : ZFSet.IsFunc n A x) {i j} (hi : i ∈ n) (hj : j ∈ n) :
    fact A x p q (zfNat 3) i j ↔ apply x i = apply x j := by
  simp only [fact, zfNat_injective.eq_iff, OfNat.ofNat_ne_zero, false_and,
    OfNat.ofNat_ne_one, Nat.succ_ne_self, true_and, Nat.reduceEqDiff, or_false, false_or]
  constructor
  · rintro ⟨a, _, hi', hj'⟩
    exact (apply_eq_of_mem (isFunction_of_isFunc hx) hi').trans
      (apply_eq_of_mem (isFunction_of_isFunc hx) hj').symm
  · intro he
    exact ⟨_, apply_mem_codomain hx hi, tuple_mem hx hi, he.symm ▸ tuple_mem hx hj⟩

private theorem slot_iff (hx : ZFSet.IsFunc n A x) (hp : IsFunction p)
    {i j b} (hi : i ∈ n) (hb : pair (pair (apply x i) j) b ∈ p) :
    fact A x p q (zfNat 4) i j ↔ b = zfNat 1 := by
  simp only [fact, zfNat_injective.eq_iff, OfNat.ofNat_ne_zero, false_and,
    OfNat.ofNat_ne_one, Nat.succ_ne_self, true_and, Nat.reduceEqDiff, false_or]
  constructor
  · rintro ⟨a, _, ha, h⟩
    exact hp.2 _ _ _ hb ((apply_eq_of_mem (isFunction_of_isFunc hx) ha).symm ▸ h)
  · rintro rfl
    exact ⟨_, apply_mem_codomain hx hi, tuple_mem hx hi, hb⟩

theorem aligned_of_compat {K B : ZFSet.{u}} (ha : A ∈ M) (hk : K ∈ M) (hb : B ∈ M)
    (hx : ZFSet.IsFunc n A x) (hy : ZFSet.IsFunc n A y)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hp' : p' ∈ (addOmega1Poset M A ha).P)
    (hq : q ∈ (cohenPoset M K hk).P) (hq' : q' ∈ (cohenPoset M K hk).P)
    (hd : Records A U x p q d) (he : Records A W y p' q' e)
    (h : (addOmega1Poset M B hb).Compat d e) :
    Aligned n x y p p' ∧ Agree q q' := by
  have hs := same_of_compat hb hd he h
  obtain ⟨_, hps, hpf, _⟩ := (mem_addOmega1Poset_P ha).mp hp
  obtain ⟨_, hps', hpf', _⟩ := (mem_addOmega1Poset_P ha).mp hp'
  obtain ⟨_, hqs, hqf, _⟩ := (mem_cohenPoset_P hk).mp hq
  obtain ⟨_, hqs', hqf', _⟩ := (mem_cohenPoset_P hk).mp hq'
  have hxu (i) (hi : i ∈ n) := ZFSet.pair_mem_prod.mp (hd.1 (tuple_mem hx hi))
  have hyw (i) (hi : i ∈ n) := ZFSet.pair_mem_prod.mp (he.1 (tuple_mem hy hi))
  have hg (i) (hi : i ∈ n) (a) (hu : a ∈ U) (hw : a ∈ W) :
      pair i a ∈ x ↔ pair i a ∈ y := by
    simpa [fact, zfNat_injective.eq_iff] using hs 2 i (hxu _ hi).1 (hyw _ hi).1 _ hu hw
  refine ⟨⟨agreed hps hps' hpf hpf' hd.2.1 he.2.1 ?_, ?_, ?_, ?_, ?_⟩,
    agreed hqs hqs' hqf hqf' hd.2.2.1 he.2.2.1 ?_⟩
  · simpa [fact, zfNat_injective.eq_iff] using hs 0
  · intro i hi hne hmem
    exact hne (apply_eq_of_mem (isFunction_of_isFunc hy)
      ((hg i hi _ (hxu _ hi).2 (vertex_mem he hmem)).mp (tuple_mem hx hi))).symm
  · intro i hi hne hmem
    exact hne (apply_eq_of_mem (isFunction_of_isFunc hx)
      ((hg i hi _ (vertex_mem hd hmem) (hyw _ hi).2).mpr (tuple_mem hy hi)))
  · intro i hi j hj
    have ht := hs 3 i (hxu _ hi).1 (hyw _ hi).1 j (hxu _ hj).1 (hyw _ hj).1
    rwa [pattern_iff hx hi hj, pattern_iff hy hi hj] at ht
  · intro i hi j b c h1 h2
    have hj := (ZFSet.pair_mem_prod.mp (hd.2.1 (mem_dom.mpr ⟨b, h1⟩))).2
    have hj' := (ZFSet.pair_mem_prod.mp (he.2.1 (mem_dom.mpr ⟨c, h2⟩))).2
    have ht := hs 4 i (hxu _ hi).1 (hyw _ hi).1 j hj hj'
    rw [slot_iff hx hpf hi h1, slot_iff hy hpf' hi h2] at ht
    exact bit_eq (ZFSet.pair_mem_prod.mp (hps h1)).2 (ZFSet.pair_mem_prod.mp (hps' h2)).2 ht
  · simpa [fact, zfNat_injective.eq_iff] using hs 1

end TopologyByExample.Forcing.Singular
