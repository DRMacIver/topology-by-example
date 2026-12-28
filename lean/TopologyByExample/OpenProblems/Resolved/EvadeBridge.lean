/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.OpenProblems.Resolved.EvadeSyntax
import TopologyByExample.Forcing.CohenEscape.Bridge

/-!
# No relation on `ℵ₁` points represents all families of `ℵ₁` functions

The evasion principle, read in the universe, says that for every relation on a set of `ℵ₁` points
there are `ℵ₁` functions on the natural numbers whose subgraphs are not induced by the relation. The
principle holds in a Cohen extension, so it is consistent with ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.Forcing.CohenEvade

open LabelledLadders TransitiveModel Set Order CohenEscape
open scoped Cardinal

/-- For every relation on at most `ℵ₁` points there is a set of at most `ℵ₁` functions on the
natural numbers whose subgraphs cannot be represented by the relation. -/
@[expose] def NoRepresentation : Prop :=
  ∀ (T : Type) (ρ : T → T → Prop), #T ≤ ℵ₁ → ∃ (A : Type) (g : A → ℕ → ℕ), #A ≤ ℵ₁ ∧
    ∀ (e : ℕ × ℕ → T) (f : A → T), ¬ ∀ n m a, ρ (e (n, m)) (f a) ↔ m < g a n

private theorem mk_I : #I = ℵ₁ := by
  change #((Ordinal.omega (((0 : ℕ) : Ordinal.{0}) + 1)).ToType) = ℵ₁
  rw [Cardinal.mk_toType, Nat.cast_zero, zero_add, Ordinal.card_omega]

variable {T : Type}

private structure Rule (ρ : T → T → Prop) where
  i : I
  x : T
  n : ℕ
  m : ℕ
  y : T
  no : ¬ ρ y x

private def rules (ρ : T → T → Prop) (c : ((ℕ × ℕ) × T) ↪ I) (d : (I × T) ↪ I) :
    ZFSet.{0} :=
  ZFSet.range fun r : Rule ρ ↦ ZFSet.pair (level (d (r.i, r.x)))
    (ZFSet.pair (zfNat r.n) (ZFSet.pair (zfNat r.m) {level (c ((r.n, r.m), r.y))}))

private def trace (c : ((ℕ × ℕ) × T) ↪ I) (e : ℕ × ℕ → T) : ZFSet.{0} :=
  ZFSet.range fun q ↦ level (c (q, e q))

private theorem offers_of {ρ : T → T → Prop} {c : ((ℕ × ℕ) × T) ↪ I} {d : (I × T) ↪ I}
    {e : ℕ × ℕ → T} {i : I} {x : T} {n m : ℕ} (h : ¬ ρ (e (n, m)) x)
    (hb : ∀ q, c (q, e q) < d (i, x)) :
    Offers (rules ρ c d) (trace c e) (level (d (i, x))) (zfNat n) (zfNat m) := by
  refine ⟨{level (c ((n, m), e (n, m)))}, ?_, ?_, ?_, ?_⟩
  · refine (finite_singleton (level (c ((n, m), e (n, m))))).subset fun z hz ↦ ?_
    exact ZFSet.mem_singleton.mp hz
  · intro z hz
    rw [ZFSet.mem_singleton.mp hz]
    exact level_lt.mpr (hb _)
  · intro z hz
    rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.mem_range.mpr ⟨(n, m), rfl⟩
  · exact ZFSet.mem_range.mpr ⟨⟨i, x, n, m, _, h⟩, rfl⟩

private theorem of_offers {ρ : T → T → Prop} {c : ((ℕ × ℕ) × T) ↪ I} {d : (I × T) ↪ I}
    {e : ℕ × ℕ → T} {i : I} {x : T} {n m : ℕ}
    (h : Offers (rules ρ c d) (trace c e) (level (d (i, x))) (zfNat n) (zfNat m)) :
    ¬ ρ (e (n, m)) x := by
  obtain ⟨s, _, _, hs, hr⟩ := h
  obtain ⟨⟨i', x', n', m', y, no⟩, he⟩ := ZFSet.mem_range.mp hr
  obtain ⟨h1, h2, h3, h4⟩ := (show level (d (i', x')) = level (d (i, x)) ∧ zfNat.{0} n' = zfNat n ∧
      zfNat.{0} m' = zfNat m ∧ {level (c ((n', m'), y))} = s from by
    simpa only [ZFSet.pair_inj] using he)
  obtain rfl := zfNat_injective h2
  obtain rfl := zfNat_injective h3
  obtain ⟨-, rfl⟩ := Prod.mk.inj (d.injective (level_inj h1))
  subst h4
  obtain ⟨q, hq⟩ := ZFSet.mem_range.mp (hs (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (c.injective (level_inj hq))
  exact no

private theorem exists_ge (d : (I × T) ↪ I) (x : T) (δ : I) : ∃ i, δ ≤ d (i, x) := by
  by_contra! h
  have h1 : #I ≤ #(Iio δ) := Cardinal.mk_le_of_injective
    (f := fun i ↦ (⟨d (i, x), h i⟩ : Iio δ)) fun i j hij ↦
      (Prod.mk.inj (d.injective (congrArg Subtype.val hij))).1
  have h2 : #(Iio δ) ≤ ℵ₀ := (to_countable (Iio δ)).le_aleph0
  rw [mk_I] at h1
  exact (h1.trans h2).not_gt Cardinal.aleph0_lt_aleph_one

private theorem exists_bound (u : ℕ × ℕ → I) : ∃ δ, ∀ q, u q < δ := by
  by_contra! h
  have h1 : (univ : Set I) ⊆ ⋃ q, Iic (u q) := fun δ _ ↦ by
    obtain ⟨q, hq⟩ := h δ
    exact mem_iUnion.2 ⟨q, hq⟩
  have h2 : (univ : Set I).Countable := (countable_iUnion fun q ↦ by
    obtain ⟨b, hb⟩ := exists_gt (u q)
    exact (to_countable (Iio b)).mono (Iic_subset_Iio.mpr hb)).mono h1
  have h3 : #I ≤ ℵ₀ := by
    rw [← Cardinal.mk_univ]
    exact h2.le_aleph0
  rw [mk_I] at h3
  exact h3.not_gt Cardinal.aleph0_lt_aleph_one

/-- The evasion principle in the universe. -/
theorem noRepresentation (h : EvadeIn (Set.univ : Set ZFSet.{0})) : NoRepresentation := by
  intro T ρ hT
  have hω : ℵ₀ ≤ ℵ₁ := Cardinal.aleph0_lt_aleph_one.le
  obtain ⟨c⟩ : Nonempty (((ℕ × ℕ) × T) ↪ I) := by
    change #((ℕ × ℕ) × T) ≤ #I
    rw [mk_I]
    simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_nat, Cardinal.aleph0_mul_aleph0]
    exact (mul_le_mul' hω hT).trans (Cardinal.mul_eq_self hω).le
  obtain ⟨d⟩ : Nonempty ((I × T) ↪ I) := by
    change #(I × T) ≤ #I
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_I]
    exact (mul_le_mul' le_rfl hT).trans (Cardinal.mul_eq_self hω).le
  obtain ⟨g, hg, he⟩ := h (rules ρ c d) (mem_univ _)
  have hgf := ((mem_funsIn (M := Set.univ) aleph1In_mem omegaFunsIn_mem).mp hg).2
  choose v hv using fun (a : I) (n : ℕ) ↦ mem_omega_iff.mp
    (apply_mem_codomain (mem_omegaFunsIn.mp (apply_mem_codomain hgf (level_mem a))).2
      (zfNat_mem_omega n))
  refine ⟨I, v, mk_I.le, fun e f hef ↦ ?_⟩
  obtain ⟨δ, hδ⟩ := exists_bound fun q ↦ c (q, e q)
  obtain ⟨a, ha, hesc⟩ := he (trace c e) (mem_univ _) (level δ) (level_mem δ) fun z hz ↦ by
    obtain ⟨q, rfl⟩ := ZFSet.mem_range.mp hz
    exact level_lt.mpr (hδ q)
  obtain ⟨a, rfl⟩ := exists_level ha
  obtain ⟨i, hi⟩ := exists_ge d (f a) δ
  obtain ⟨n, hn, -, k, hk, hoff, hlt⟩ := hesc (level (d (i, f a))) (level_mem _) (fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, zfNat_mem_omega (v a n), offers_of
      (fun h' ↦ lt_irrefl _ ((hef n (v a n) a).1 h')) fun q ↦ (hδ q).trans_le hi⟩) _
    (zfNat_mem_omega 0)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
  rw [hv, zfNat_mem_iff] at hlt
  exact of_offers hoff ((hef n m a).2 hlt)

/-- The evasion principle, as a proposition about the universe. -/
@[expose] def Hypothesis : Prop := EvadeIn (Set.univ : Set ZFSet.{0})

/-- The evasion principle is consistent with ZFC: it holds after adding `ℵ₂` Cohen reals. -/
@[expose] def consistent : ConsistentWithZFC Hypothesis where
  sentence := exists_sentence.choose
  isSentence := exists_sentence.choose_spec.1
  faithful := exists_sentence.choose_spec.2 Set.univ
  model := by
    obtain ⟨M, h⟩ := exists_model.{0}
    exact ⟨M, (exists_sentence.choose_spec.2 M.carrier).mpr h⟩

end TopologyByExample.Forcing.CohenEvade
