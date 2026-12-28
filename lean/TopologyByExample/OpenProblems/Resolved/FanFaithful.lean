/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Ambient.Poset
public import TopologyByExample.Forcing.CohenSymmetry.Coding
public import TopologyByExample.OpenProblems.Resolved.FanModel
public import TopologyByExample.OpenProblems.Resolved.FanTightness

/-!
# The reflection principle in the universe

In the universe of all sets the internal reflection principle is the ordinary one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FanReflection

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry
open TopologyByExample.Forcing (isOrdinal_omega zfNat_mem_iff)

variable {L : Type} {l : ZFSet.{0}} (e : Coding L l)

private theorem card_pre {B : ZFSet.{0}} (hB : B ⊆ l) : ZFSet.card B = #(e.pre B) :=
  card_eq_of_mem_iff_image e.inj fun x ↦ ⟨fun hx ↦ by
    obtain ⟨y, rfl⟩ := e.onto x (hB hx)
    exact ⟨y, hx, rfl⟩, fun ⟨_, hy, h⟩ ↦ h ▸ hy⟩

include e in
private theorem card_coding : ZFSet.card l = #L :=
  (card_pre e fun _ h ↦ h).trans (by
    have : e.pre l = Set.univ := Set.eq_univ_of_forall e.mem
    rw [this, mk_univ])

/-- The set `T` codes the system `S`. -/
private def Codes (T : ZFSet.{0}) (S : L → ℕ → L × L) : Prop :=
  ∀ i k x y, ZFSet.pair (ZFSet.pair (e.enc i) (zfNat k)) (ZFSet.pair (e.enc x) (e.enc y)) ∈ T ↔
    S i k = (x, y)

private theorem separated_iff {T : ZFSet.{0}} {S : L → ℕ → L × L} (hT : Codes e T S) {n : ℕ}
    {B : ZFSet.{0}} (hB : B ⊆ l) :
    (∃ Z ∈ (Set.univ : Set ZFSet.{0}), Separates Set.univ l T (zfNat n) B Z) ↔
      Separated S n (e.pre B) := by
  constructor
  · rintro ⟨Z, _, h1, h2⟩
    refine ⟨{p | ZFSet.pair (e.enc p.1) (e.enc p.2) ∈ Z}, fun y ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨F, _, hF, h⟩ := h1 _ (e.mem y)
      exact (e.pre_finite hF).subset fun x hx ↦ h _ (e.mem x) hx
    · obtain ⟨k, hk, x, hx, y, hy, h3, h4⟩ := h2 _ hi
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega n))
      have hm := zfNat_mem_iff.mp hk
      obtain ⟨x, rfl⟩ := e.onto x hx
      obtain ⟨y, rfl⟩ := e.onto y hy
      refine ⟨m, hm, ?_⟩
      rw [(hT i m x y).mp h3]
      exact h4
  · rintro ⟨Z, h1, h2⟩
    let Z' := ZFSet.range fun p : Z ↦ ZFSet.pair (e.enc p.val.1) (e.enc p.val.2)
    have hm (x y : L) : ZFSet.pair (e.enc x) (e.enc y) ∈ Z' ↔ (x, y) ∈ Z := by
      rw [ZFSet.mem_range]
      constructor
      · rintro ⟨⟨⟨a, b⟩, h⟩, he⟩
        obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp he
        cases e.inj h3
        cases e.inj h4
        exact h
      · exact fun h ↦ ⟨⟨_, h⟩, rfl⟩
    refine ⟨Z', Set.mem_univ _, fun y hy ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨y, rfl⟩ := e.onto y hy
      refine ⟨_, Set.mem_univ _, e.image_finite (h1 y), fun x hx h ↦ ?_⟩
      obtain ⟨x, rfl⟩ := e.onto x hx
      exact e.mem_image.mpr ((hm x y).mp h)
    · obtain ⟨i, rfl⟩ := e.onto i (hB hi)
      obtain ⟨k, hk, h⟩ := h2 i hi
      exact ⟨_, zfNat_mem_iff.mpr hk, _, e.mem (S i k).1, _, e.mem (S i k).2,
        (hT i k _ _).mpr rfl, (hm _ _).mpr h⟩

private theorem exists_codes (S : L → ℕ → L × L) :
    ∃ T, ZFSet.IsFunc (ZFSet.prod l ZFSet.omega) (ZFSet.prod l l) T ∧ Codes e T S := by
  let f (p : L × ℕ) := ZFSet.pair (ZFSet.pair (e.enc p.1) (zfNat p.2))
    (ZFSet.pair (e.enc (S p.1 p.2).1) (e.enc (S p.1 p.2).2))
  have key {i k z} : ZFSet.pair (ZFSet.pair (e.enc i) (zfNat k)) z ∈ ZFSet.range f ↔
      z = ZFSet.pair (e.enc (S i k).1) (e.enc (S i k).2) := by
    rw [ZFSet.mem_range]
    constructor
    · rintro ⟨⟨i', k'⟩, h⟩
      obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h1
      cases e.inj h2
      cases zfNat_injective h3
      rfl
    · rintro rfl
      exact ⟨(i, k), rfl⟩
  refine ⟨ZFSet.range f, ⟨fun p hp ↦ ?_, fun d hd ↦ ?_⟩, fun i k x y ↦ ?_⟩
  · obtain ⟨⟨i, k⟩, rfl⟩ := ZFSet.mem_range.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨e.mem _, zfNat_mem_omega _⟩,
      ZFSet.pair_mem_prod.mpr ⟨e.mem _, e.mem _⟩⟩
  · obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp hd
    obtain ⟨i, rfl⟩ := e.onto i hi
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨_, key.mpr rfl, fun _ h ↦ key.mp h⟩
  · rw [key, ZFSet.pair_inj, e.inj.eq_iff, e.inj.eq_iff]
    exact ⟨fun h ↦ Prod.ext h.1.symm h.2.symm, fun h ↦ by simp only [h, and_self]⟩

private theorem exists_decoded {T : ZFSet.{0}}
    (hT : ZFSet.IsFunc (ZFSet.prod l ZFSet.omega) (ZFSet.prod l l) T) : ∃ S, Codes e T S := by
  have h (i : L) (k : ℕ) : ∃ p : L × L, ∀ x y,
      ZFSet.pair (ZFSet.pair (e.enc i) (zfNat k)) (ZFSet.pair (e.enc x) (e.enc y)) ∈ T ↔
        p = (x, y) := by
    obtain ⟨z, hz, hu⟩ := hT.2 _ (ZFSet.pair_mem_prod.mpr ⟨e.mem i, zfNat_mem_omega k⟩)
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hT.1 hz)).2
    obtain ⟨x, rfl⟩ := e.onto x hx
    obtain ⟨y, rfl⟩ := e.onto y hy
    refine ⟨(x, y), fun x' y' ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
    · obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (hu _ h)
      exact Prod.ext (e.inj h1.symm) (e.inj h2.symm)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
      exact hz
  choose S hS using h
  exact ⟨S, hS⟩

include e in
private theorem reflectIn_univ_iff {k : ZFSet.{0}} : ReflectIn Set.univ k l ↔
    ∀ (n : ℕ) (S : L → ℕ → L × L), (∀ B : Set L, #B ≤ ZFSet.card k → Separated S n B) →
      Separated S n Set.univ := by
  have hall : e.pre l = Set.univ := Set.eq_univ_of_forall e.mem
  constructor
  · intro h n S hs
    obtain ⟨T, hTf, hT⟩ := exists_codes e S
    rw [← hall, ← separated_iff e hT fun _ h ↦ h]
    refine h _ (zfNat_mem_omega n) T (Set.mem_univ _) hTf fun B _ hB hi ↦ ?_
    rw [separated_iff e hT hB]
    apply hs
    rwa [← card_pre e hB, ← hasInjectionIn_univ_iff]
  · intro h n hn T _ hTf hs
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨S, hS⟩ := exists_decoded e hTf
    rw [separated_iff e hS fun _ h ↦ h, hall]
    refine h n S fun B hB ↦ ?_
    have h1 := hs (e.image B) (Set.mem_univ _) (e.image_sub B)
      (hasInjectionIn_univ_iff.mpr (by rwa [card_pre e (e.image_sub B), e.pre_image]))
    rwa [separated_iff e hS (e.image_sub B), e.pre_image] at h1

private theorem card_reals : ZFSet.card (powersetIn (Set.univ : Set ZFSet.{0}) ZFSet.omega) = 𝔠 :=
  (card_coding Coding.reals).trans (by rw [mk_set, mk_nat, two_power_aleph0])

/-- The internal principle, read in the universe, is the ordinary one. -/
theorem faithful : HypothesisIn (Set.univ : Set ZFSet.{0}) ↔ SeparationReflects := by
  constructor
  · rintro ⟨k, _, l, _, hω, hl, hk, h⟩
    rw [hasInjectionIn_univ_iff, card_reals] at hl hk
    refine ⟨ZFSet.card k, card_omega.ge.trans (ZFSet.card_mono hω), not_le.mp hk, _, ?_,
      (reflectIn_univ_iff (Coding.small l)).mp h⟩
    rwa [← card_coding (Coding.small l)]
  · rintro ⟨κ, hκ, hlt, L, hL, h⟩
    have hinj : Function.Injective fun x : L ↦ (Ordinal.typein WellOrderingRel x).toZFSet :=
      Ordinal.toZFSet_injective.comp (Ordinal.typein_injective _)
    let e := Coding.ofInjection hinj
    have hk : ZFSet.card κ.ord.toZFSet = κ := by rw [Ordinal.card_toZFSet, card_ord]
    refine ⟨κ.ord.toZFSet, Set.mem_univ _, _, Set.mem_univ _, ?_, ?_, ?_,
      (reflectIn_univ_iff e).mpr (by rwa [hk])⟩
    · intro x hx
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
      rw [zfNat_eq_toZFSet, Ordinal.mem_toZFSet_iff]
      exact ⟨n, lt_ord.mpr ((Ordinal.card_nat n).trans_lt (natCast_lt_aleph0.trans_le hκ)), rfl⟩
    · rwa [hasInjectionIn_univ_iff, card_reals, card_coding e]
    · rwa [hasInjectionIn_univ_iff, card_reals, hk, not_le]

end TopologyByExample.OpenProblems.Resolved.FanReflection
