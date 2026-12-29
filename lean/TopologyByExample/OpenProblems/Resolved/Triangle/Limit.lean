/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable unions of squares

A finite row of the union already occurs at some stage. For an earlier stage it
has a representative there, as required by the projection clause.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Triangle

open ZFSet TransitiveModel

open CoverRows (left right left_pair right_pair left_mem right_mem EqOn line line_mem mem_line
  prm K km pieces pieces_mem pieces_bound mem_pieces)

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
    (poset M).Le (apply f (zfNat j)) (apply f (zfNat i)) := by
  induction j, he using Nat.le_induction with
  | base => exact (poset M).le_refl _ (h.in_pool _)
  | succ n _ ih => exact (h.step n).trans ih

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


theorem Chain.finite (h : Chain M f) (ha : A ∈ M)
    (hc : ∀ x ∈ A, ∃ n : ℕ, x ∈ labels (apply f (zfNat n))) {s : ZFSet.{u}}
    (hs : s ∈ finSubsetsIn M A) :
    ∃ n : ℕ, ∀ k ≥ n, s ∈ finSubsetsIn M (labels (apply f (zfNat k))) := by
  have hf := finite_of_mem_finSubsetsIn ha hs
  have he : ∀ S : Set ZFSet.{u}, S.Finite → (∀ x ∈ S, x ∈ A) →
      ∃ n : ℕ, ∀ x ∈ S, x ∈ labels (apply f (zfNat n)) := by
    intro S he
    induction S, he using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨0, fun _ e ↦ e.elim⟩
    | @insert x S _ _ ih =>
      intro hs'
      obtain ⟨n, hn⟩ := ih fun _ hi ↦ hs' _ (.inr hi)
      obtain ⟨k, hk⟩ := hc _ (hs' _ (.inl rfl))
      refine ⟨max k n, fun i hi ↦ ?_⟩
      rcases hi with rfl | hi
      · exact inc (h.mono (le_max_left k n)) hk
      exact inc (h.mono (le_max_right k n)) (hn _ hi)
  obtain ⟨n, hn⟩ := he _ hf fun _ hi ↦ subset_of_mem_finSubsetsIn ha hs hi
  exact ⟨n, fun k hk ↦ mem_finSubsetsIn_of_finite (lm (h.in_pool k))
    hf fun _ hi ↦ inc (h.mono hk) (hn _ hi)⟩

theorem Chain.limit (h : Chain M f) :
    ∃ q ∈ pool M, (∀ n : ℕ, (poset M).Le q (apply f (zfNat n))) ∧
      ∀ s ∈ finSubsetsIn M (labels q),
        ∃ n : ℕ, s ∈ finSubsetsIn M (labels (apply f (zfNat n))) := by
  have hk := km M
  obtain ⟨A, ha, ha', hA⟩ := h.collect (powersetIn_mem hk) (g := labels)
    (by unfold labels left; zfdef)
    (fun _ hp ↦ (mem_powersetIn hk).mpr ⟨lm hp, sub hp⟩) fun _ ↦ small
  let a (n : ℕ) := apply f (zfNat n)
  have hi (n : ℕ) : labels (a n) ⊆ A := fun _ hx ↦ (hA _).mpr ⟨n, hx⟩
  have hs : A ⊆ K M := by
    intro x hx
    obtain ⟨i, he⟩ := (hA _).mp hx
    exact sub (h.in_pool i) he
  have fin {s} (he : s ∈ finSubsetsIn M A) :=
    h.finite ha (fun _ hv ↦ (hA _).mp hv) he
  let m := ZFSet.pairSep (fun x b ↦ ∃ n ∈ omega, b ∈ row (apply f n) x)
    (finSubsetsIn M A) (bits A)
  have hf := h.mem
  have hm : m ∈ M :=
    pairSep_mem (by unfold row line right; zfdef) (finSubsetsIn_mem ha) (bits_mem ha)
  have old (i : ℕ) (s) (hx : s ∈ finSubsetsIn M (labels (a i))) :
      EqOn (bits (labels (a i))) (line m s) (row (a i) s) := by
    intro b hb
    rw [mem_line, show m = _ from rfl, pair_mem_pairSep]
    refine ⟨?_, fun e ↦ ⟨fin_mono (lm (h.in_pool i)) ha (hi i) hx, bits_mono (hi i) hb,
      _, zfNat_mem_omega i, e⟩⟩
    rintro ⟨_, _, n, hn, he⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
    rcases le_total i j with ij | ji
    · exact ((le_iff.mp (h.mono ij)).2.2.2.1 _ hx _ hb).mp he
    obtain ⟨hxj, hbj⟩ := pair_mem_prod.mp (mat_sub (h.in_pool j) (mem_line.mp he))
    exact ((le_iff.mp (h.mono ji)).2.2.2.1 _ hxj _ hbj).mpr he
  have hg : Good M A m := by
    refine ⟨?_, fun s hx j hj i hi' ↦ ?_⟩
    · intro z hz
      obtain ⟨x, hx, b, hb, rfl, _⟩ := mem_pairSep.mp hz
      exact pair_mem_prod.mpr ⟨hx, hb⟩
    obtain ⟨k, hk'⟩ := fin hx
    obtain ⟨l, hl⟩ := (hA _).mp hj
    obtain ⟨n, hn⟩ := (hA _).mp hi'
    let m' := max (max k l) n
    have kl : k ≤ m' := (le_max_left k l).trans (le_max_left _ _)
    have hj' := inc (h.mono (show l ≤ m' from (le_max_right k l).trans (le_max_left _ _))) hl
    have hi'' := inc (h.mono (show n ≤ m' from le_max_right _ _)) hn
    refine ⟨fun hv ↦ (good (h.in_pool m') (hk' _ kl) hj' hi'').1
      ((old m' _ (hk' _ kl) _ (pair_mem_prod.mpr ⟨hj', hi''⟩)).mp hv), fun t ht e ↦ ?_⟩
    obtain ⟨o, ho⟩ := fin ht
    have hh := h.mono (le_max_left m' o)
    have hu := hk' _ (kl.trans (le_max_left m' o))
    have hv := ho _ (le_max_right m' o)
    have hb : pair j i ∈ bits (labels (a (max m' o))) :=
      pair_mem_prod.mpr ⟨inc hh hj', inc hh hi''⟩
    rw [old _ _ hu _ hb, old _ _ hv _ hb]
    exact (good (h.in_pool _) hu (inc hh hj') (inc hh hi'')).2 _ hv e
  have hq := pack hk ha hs ha' hm hg
  refine ⟨_, hq, fun i ↦ le_iff.mpr ⟨hq, h.in_pool i, ?_⟩, ?_⟩
  · simp only [Extends, lab_pair, row_pair]
    refine ⟨hi i, old i, fun s ht ↦ ?_⟩
    obtain ⟨j, hj⟩ := fin ht
    have he := hj _ (le_max_right i j)
    have e := h.mono (le_max_left i j)
    obtain ⟨t, ht', hv⟩ := (le_iff.mp e).2.2.2.2 _ he
    exact ⟨_, ht', ((old _ _ he).mono (bits_mono (inc e))).trans hv⟩
  rw [lab_pair]
  intro s ht
  obtain ⟨j, hj⟩ := fin ht
  exact ⟨j, hj j le_rfl⟩

theorem closed : IsSigmaClosed M (poset M) := by
  intro f hf hs he
  obtain ⟨q, hq, h, _⟩ := Chain.limit (M := M) ⟨hf, hs, he⟩
  exact ⟨q, hq, h⟩

end TopologyByExample.Forcing.Triangle
