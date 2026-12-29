/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.FiniteUnion

/-!
# Small non-null parts of a code

Fixing r bits of a long string divides the level size by at least 2^r.
One of the finitely many possible prefixes therefore cuts a small non-null
part from any non-null code.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T k t : ZFSet.{u}} {r n : ℕ}

/-- Strings with the indicated restriction. -/
def cylinder (k t : ZFSet.{u}) := ZFSet.sep (fun s ↦ restrict s k = t) rndBinSeqs

theorem cylinder_block (hk : k ∈ ZFSet.omega) (ht : t ∈ V) : cylinder k t ∈ blocks V := by
  have hb : rndBinSeqs ∈ V := rndBinSeqs_mem
  have hm := trans (M := V) omega_mem hk
  refine mem_blocks.mpr ⟨⟨sep_mem_of_definable (by zfdef) hb, ZFSet.sep_subset⟩, k,
    hk, fun s hs hi ↦ ?_⟩
  rw [cylinder, ZFSet.mem_sep, ZFSet.mem_sep,
    restrict_restrict_of_subset (show k ⊆ k from fun _ h ↦ h)]
  exact and_congr (iff_of_true hs (prefix_mem hs hk hi)) Iff.rfl

theorem cylinder_size (hr : r ≤ n) (t : ZFSet.{u}) :
    2 ^ r * (rndLevelSet (cylinder (zfNat r) t) n).card ≤ 2 ^ n := by
  let E := {v : Fin n → Bool // v ∈ rndLevelSet (cylinder (zfNat r) t) n}
  let f : (Fin r → Bool) × E → (Fin n → Bool) :=
    fun p i ↦ if h : i.val < r then p.1 ⟨i.val, h⟩ else p.2.val i
  have he (v : E) : rndOfFinBool (fun i : Fin r ↦ v.val ⟨i.val, i.isLt.trans_le hr⟩) = t := by
    rw [← rndOfFinBool_restrict hr v.val]
    exact (ZFSet.mem_sep.mp (mem_rndLevelSet.mp v.property)).2
  have hi : Function.Injective f := by
    rintro ⟨a, x⟩ ⟨b, y⟩ h
    refine Prod.ext (funext fun i ↦ ?_) (Subtype.ext (funext fun i ↦ ?_))
    · simpa only [f, dite_eq_left i.isLt] using congrFun h ⟨i.val, i.isLt.trans_le hr⟩
    by_cases hlt : i.val < r
    · exact congrFun (rndOfFinBool_injective ((he x).trans (he y).symm)) ⟨i.val, hlt⟩
    simpa only [f, dite_eq_right hlt] using congrFun h i
  simpa [E] using Fintype.card_le_of_injective f hi

theorem tiny_cylinder (r : ℕ) (t : ZFSet.{u}) :
    Tiny (zfNat r) (cylinder (zfNat (r + 1)) t) := by
  refine tiny_iff.mpr ⟨r + 1, fun n hn ↦ ?_⟩
  refine lt_of_le_of_lt (b := dyad (r + 1)) ?_ ?_
  · rw [rndDensity, dyad, inv_pow, ← one_div,
      div_le_div_iff₀ (by positivity) (by positivity), one_mul, mul_comm]
    exact_mod_cast cylinder_size hn t
  rw [dyad_succ]
  exact half_lt_self (dyad_pos _)

theorem Code.shrink (ht : Code V T) (hp : ¬ Null T) (hk : k ∈ ZFSet.omega) :
    ∃ U ∈ codes V, U ⊆ T ∧ ¬ Null U ∧ Tiny k U := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
  by_contra h
  let g := fun v : Fin (i + 1) → Bool ↦ T ∩ cylinder (zfNat (i + 1)) (rndOfFinBool v)
  have hc (v) : Null (g v) := by
    by_contra hn
    have hc := Code.of_block (cylinder_block (zfNat_mem_omega (i + 1))
      (rndOfFinBool_mem_M (M := V) v))
    exact h ⟨_, mem_codes.mpr (ht.inter hc), fun _ hx ↦ (ZFSet.mem_inter.mp hx).1, hn,
      (tiny_cylinder i _).mono (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2)⟩
  let B := ZFSet.sep (fun s ↦ zfNat (i + 1) ⊆ dom s) T
  have bh : Null B := by
    refine Null.cover (g := g) Set.finite_univ (fun v _ ↦ hc v) fun s hs ↦ ?_
    obtain ⟨hs, hle⟩ := ZFSet.mem_sep.mp hs
    have hr := prefix_level (ht.sub hs) (zfNat_mem_omega _) hle
    obtain ⟨v, hv⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega _)).mp hr)
    exact ⟨v, Set.mem_univ _, ZFSet.mem_inter.mpr ⟨hs, ZFSet.mem_sep.mpr ⟨ht.sub hs, hv⟩⟩⟩
  have hl : Null (T \ B) := by
    refine null_of_bounded (i + 1) fun n hn v hx ↦ ?_
    obtain ⟨hm, hh⟩ := ZFSet.mem_sdiff.mp hx
    exact hh (ZFSet.mem_sep.mpr ⟨hm, by
      rw [dom_eq_of_isFunc (rndOfFinBool_isFunc v)]; exact zfNat_subset_iff.mpr hn⟩)
  refine hp ((bh.union hl).mono fun s hs ↦ ZFSet.mem_union.mpr ?_)
  exact or_iff_not_imp_left.mpr fun hn ↦ ZFSet.mem_sdiff.mpr ⟨hs, hn⟩

end TopologyByExample.Forcing.LabelCovers.Build
