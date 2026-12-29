/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Point
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable limits

Collect the support and promises along a descending sequence and take the
union of the matrices. Every old promise remains valid since each row and
promise are already present together at a finite stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {p q f U A : ZFSet.{u}}

/-- A descending sequence of conditions. -/
structure Chain (M : Set ZFSet.{u}) [TransitiveModel M] (f : ZFSet.{u}) : Prop where
  mem : f ∈ M
  seq : IsFunc omega (pool M) f
  step : ∀ n : ℕ, (poset M).Le (apply f (zfNat (n + 1))) (apply f (zfNat n))

theorem Chain.in_pool (h : Chain M f) (n : ℕ) : apply f (zfNat n) ∈ pool M :=
  apply_mem_codomain h.seq (zfNat_mem_omega n)

theorem Chain.mono (h : Chain M f) {i j : ℕ} (he : i ≤ j) :
    Extends (apply f (zfNat j)) (apply f (zfNat i)) := by
  induction j, he using Nat.le_induction with
  | base => exact Extends.refl _
  | succ n _ ih => exact (le_iff.mp (h.step n)).2.2.trans ih

theorem Chain.collect (h : Chain M f) (hu : U ∈ M) {g : ZFSet.{u} → ZFSet.{u}}
    (hd : Definable2 M fun x y ↦ y = g x)
    (hm : ∀ p ∈ pool M, g p ∈ U) (hc : ∀ p ∈ pool M, IsCountableIn M (g p)) :
    ∃ A ∈ M, IsCountableIn M A ∧ ∀ x, x ∈ A ↔ ∃ i : ℕ, x ∈ g (apply f (zfNat i)) := by
  have hf := h.mem
  obtain ⟨w, hw, hwf, hv⟩ := exists_selector_of_definable omega_mem hu
    (P := fun n y ↦ y = g (apply f n)) (by zfdef [hd]) fun _ hn ↦
      ⟨_, hm _ (apply_mem_codomain h.seq hn), rfl⟩
  have hr (r) : r ∈ ran w ↔ ∃ i : ℕ, r = g (apply f (zfNat i)) := by
    rw [mem_ran_iff (isFunction_of_isFunc hwf), dom_eq_of_isFunc hwf]
    constructor
    · rintro ⟨n, hn, rfl⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨i, hv _ (zfNat_mem_omega i)⟩
    rintro ⟨i, rfl⟩
    exact ⟨_, zfNat_mem_omega i, (hv _ (zfNat_mem_omega i)).symm⟩
  refine ⟨_, sUnion_mem (ran_mem hw), isCountableIn_sUnion_of_isCountableIn (ran_mem hw)
    (hasInjectionIn_ran_of_func omega_mem hw hwf) ?_, fun x ↦ ?_⟩
  · intro r hh
    obtain ⟨i, rfl⟩ := (hr r).mp hh
    exact hc _ (h.in_pool i)
  simp only [mem_sUnion, hr]
  constructor
  · rintro ⟨r, ⟨i, rfl⟩, hh⟩
    exact ⟨i, hh⟩
  exact fun ⟨i, hi⟩ ↦ ⟨_, ⟨i, rfl⟩, hi⟩

theorem promises_sub (hp : p ∈ pool M) :
    promises p ∈ powersetIn M (powersetIn M (tests M (K M))) := by
  have hm := promises_mem (obj hp)
  exact (mem_powersetIn (powersetIn_mem (tests_mem (km M)))).mpr
    ⟨hm, fun _ hc ↦ (mem_powersetIn (tests_mem (km M))).mpr
      ⟨trans hm hc, (supported hp hc).trans (tests_mono (labels_mem (obj hp)) (km M) (sub hp))⟩⟩

theorem Chain.limit (h : Chain M f) :
    ∃ q ∈ pool M, (∀ n : ℕ, Extends q (apply f (zfNat n))) ∧
      ∀ x ∈ labels q, ∃ n : ℕ, x ∈ labels (apply f (zfNat n)) := by
  have hk := km M
  obtain ⟨A, ha, ha', hA⟩ := h.collect (powersetIn_mem hk) (g := labels)
    (by unfold labels left; zfdef)
    (fun _ hp ↦ (mem_powersetIn hk).mpr ⟨labels_mem (obj hp), sub hp⟩) fun _ ↦ small
  obtain ⟨D, hd, hd', hD⟩ := h.collect (powersetIn_mem (powersetIn_mem (tests_mem hk)))
    (g := promises) (by unfold promises right; zfdef) (fun _ ↦ promises_sub) fun _ ↦ count
  let a (n : ℕ) := apply f (zfNat n)
  have hi (n : ℕ) : labels (a n) ⊆ A := fun _ hx ↦ (hA _).mpr ⟨n, hx⟩
  have hs : A ⊆ K M := by
    intro x hx
    obtain ⟨i, he⟩ := (hA _).mp hx
    exact sub (h.in_pool i) he
  let m := ZFSet.pairSep (fun x b ↦ ∃ n ∈ omega, b ∈ row (apply f n) x) A (bits A)
  have hf := h.mem
  have hm : m ∈ M :=
    pairSep_mem (by unfold row line mat left right; zfdef) ha (bits_mem ha)
  have old (i : ℕ) (x) (hx : x ∈ labels (a i)) :
      EqOn (bits (labels (a i))) (line m x) (row (a i) x) := by
    intro b hb
    rw [mem_line, show m = _ from rfl, pair_mem_pairSep]
    refine ⟨?_, fun e ↦ ⟨hi i hx, bits_mono (hi i) hb, _, zfNat_mem_omega i, e⟩⟩
    rintro ⟨_, _, n, hn, he⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
    rcases le_total i j with ij | ji
    · exact ((h.mono ij).2.2.1 _ hx _ hb).mp he
    obtain ⟨hxj, hbj⟩ := pair_mem_prod.mp (mat_sub (h.in_pool j) (mem_line.mp he))
    exact ((h.mono ji).2.2.1 _ hxj _ hbj).mpr he
  have hq : pack A m D ∈ pool M := by
    refine pack_mem ha hm hd ⟨hi 0 (zero_mem (h.in_pool 0)), hs, ha', hd', ?_, ?_, ?_⟩
    · intro z hz
      obtain ⟨x, hx, b, hb, rfl, _⟩ := mem_pairSep.mp hz
      exact pair_mem_prod.mpr ⟨hx, hb⟩
    · intro x hx j hj
      obtain ⟨k, hk⟩ := (hA _).mp hx
      obtain ⟨l, hl⟩ := (hA _).mp hj
      have hx' := (h.mono (le_max_left k l)).1 hk
      have hj' := (h.mono (le_max_right k l)).1 hl
      rw [← diag (h.in_pool (max k l)) hx' hj']
      exact exists_congr fun _ ↦ and_congr_right
        fun hn ↦ old (max k l) _ hx' _ (pair_mem_bits.mpr ⟨hj', hn⟩)
    intro C hc
    obtain ⟨k, hk⟩ := (hD _).mp hc
    exact ⟨(supported (h.in_pool k) hk).trans
      (tests_mono (labels_mem (obj (h.in_pool k))) ha (hi k)), fun x hx ↦ by
      obtain ⟨l, hl⟩ := (hA _).mp hx
      have hc' := (h.mono (le_max_left k l)).2.1 hk
      have hx' := (h.mono (le_max_right k l)).1 hl
      have hp := h.in_pool (max k l)
      exact (sound hp hc' hx').lift (ord M) (labels_mem (obj hp)) ha (sub hp) hs
        (supported hp hc') ((ord M).mem (hs hx)) (.inl hx') subset_rfl (old (max k l) _ hx')⟩
  refine ⟨_, hq, fun i ↦ ?_, by rw [labels_pack]; exact fun _ hx ↦ (hA _).mp hx⟩
  simp only [Extends, labels_pack, promises_pack, row_pack]
  refine ⟨hi i, fun _ hc ↦ (hD _).mpr ⟨i, hc⟩, old i, fun x hx y hy d hd he b hb ↦ ?_⟩
  have key (x y) (hx : x ∈ labels (a i)) (hy : y ∈ labels (a i))
      (he : EqOn (bits d) (row (a i) x) (row (a i) y)) (hv : b ∈ line m x) : b ∈ line m y := by
    obtain ⟨_, hb', n, hn, hxn⟩ := pair_mem_pairSep.mp (mem_line.mp hv)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
    have ik := h.mono (le_max_left i j)
    have jk := h.mono (le_max_right i j)
    obtain ⟨hxj, hbj⟩ := pair_mem_prod.mp (mat_sub (h.in_pool j) (mem_line.mp hxn))
    have hk := (jk.2.2.1 _ hxj _ hbj).mpr hxn
    exact mem_line.mpr (pair_mem_pairSep.mpr ⟨hi i hy, hb', _, zfNat_mem_omega (max i j),
      (ik.2.2.2 _ hx _ hy _ hd he _ hb).mp hk⟩)
  exact ⟨key _ _ hx hy he, key _ _ hy hx he.symm⟩

theorem closed : IsSigmaClosed M (poset M) := by
  intro f hf hs he
  obtain ⟨q, hq, h, _⟩ := Chain.limit (M := M) ⟨hf, hs, he⟩
  exact ⟨q, hq, fun n ↦ le_iff.mpr ⟨hq, apply_mem_codomain hs (zfNat_mem_omega n), h n⟩⟩

end TopologyByExample.Forcing.CoverRows
