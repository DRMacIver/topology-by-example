/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupStage
public import TopologyByExample.Theorems.TinyBundle047
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Scheduling all requirements under 𝔭 = 𝔠

There are only continuum many pairs of a set and an array. When 𝔭 = 𝔠
we use the initial ordinal of 𝔟 = 𝔠. At each stage fewer than 𝔭
many earlier commitments need be preserved. Every finite obstruction to
the invariant at a limit would already occur at an earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.RamseyGroup

open Cardinal CardinalCharacteristics

namespace Stage

private theorem small_union {ι X : Type} (h : pseudoIntersectionNumber = boundingNumber)
    (hi : #ι < boundingNumber) {f : ι → Set X} (hf : ∀ i, Small (f i)) :
    Small (⋃ i, f i) := by
  have hcof := hi.trans_le isRegular_boundingNumber.le_cof_ord
  unfold Small at *
  rw [h]
  exact (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_lt_boundingNumber.le hi
    (iSup_lt_of_lt_cof_ord hcof fun i ↦ (hf i).trans_eq h))

private theorem upper {ι : Type} [LinearOrder ι]
    (hp : pseudoIntersectionNumber = boundingNumber) (hι : #ι < boundingNumber)
    (d : ι → Stage) (hd : Monotone d) : ∃ s : Stage, ∀ i, d i ≤ s := by
  by_cases hn : Nonempty ι
  swap
  · exact ⟨seed, fun i ↦ (hn ⟨i⟩).elim⟩
  obtain ⟨z⟩ := hn
  let A := ⋃ i, (d i).sets
  let B := ⋃ i, (d i).chars
  have cover (H : Set (Set V)) (hh : H.Finite) (h : H ⊆ A) :
      ∃ i, H ⊆ (d i).sets := by
    induction H, hh using Set.Finite.induction_on with
    | empty => exact ⟨z, empty_subset _⟩
    | @insert s H _ _ ih =>
      obtain ⟨i, hi⟩ := ih ((subset_insert _ _).trans h)
      obtain ⟨j, hj⟩ := mem_iUnion.mp (h (mem_insert _ _))
      exact ⟨max i j, insert_subset ((hd (le_max_right _ _)).1 hj)
        (hi.trans (hd (le_max_left _ _)).1)⟩
  have hg : Good A := by
    apply Good.of_basic
    intro H h hh E he
    obtain ⟨i, hi⟩ := cover _ hh h
    exact (d i).good _ (Controlled.basic hi hh he)
  have hr (c) (hc : c ∈ B) (P) (hp : P ∈ A) : Null c P := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp hc
    obtain ⟨j, hj⟩ := mem_iUnion.mp hp
    exact (d (max i j)).respect _ ((hd (le_max_left _ _)).2 hi)
      _ ((hd (le_max_right _ _)).1 hj)
  exact ⟨⟨A, B, small_union hp hι fun i ↦ (d i).small_sets,
    small_union hp hι fun i ↦ (d i).small_chars,
    fun n ↦ mem_iUnion.mpr ⟨z, (d z).rows n⟩,
    fun t ↦ mem_iUnion.mpr ⟨z, (d z).coords t⟩, hg, hr⟩, fun i ↦
      ⟨subset_iUnion (fun i ↦ (d i).sets) i, subset_iUnion (fun i ↦ (d i).chars) i⟩⟩

private abbrev I := BoundingIndex

private abbrev Task := Set V × (ℕ → ℕ → V)

private theorem schedule (h : pseudoIntersectionNumber = 𝔠) : ∃ g : I → Task, Surjective g := by
  have hs : #(Set V) ≤ 𝔠 := by
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  have hx : #(ℕ → ℕ → V) ≤ 𝔠 := by
    simp only [mk_arrow, lift_id, mk_nat]
    exact (power_le_power_right ((power_le_power_right mk_le_aleph0).trans_eq
      aleph0_power_aleph0)).trans_eq continuum_power_aleph0
  have he : #Task ≤ #I := by
    change #(Set V × (ℕ → ℕ → V)) ≤ #BoundingIndex
    rw [mk_prod, lift_id, lift_id, cardinal_boundingIndex, boundingNumber_eq_continuum_of_p_eq_c h]
    exact (mul_le_mul' hs hx).trans_eq continuum_mul_self
  obtain ⟨e⟩ := he
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

private def Respond (s : Stage) (q : Task) : Prop :=
  s.Tested q.1 ∧ s.Sequence q.1 ∧ s.Array q.2

private theorem next (hp : pseudoIntersectionNumber = boundingNumber)
    (q : Task) (a : I) (d : Iio a → Stage) :
    ∃ s, Monotone d → (∀ i, d i ≤ s) ∧ Respond s q := by
  by_cases h : Monotone d
  · obtain ⟨t, ht⟩ := upper hp (cardinal_initial_boundingIndex a) d h
    obtain ⟨s, hs, hr⟩ := t.advance q.1 q.2
    exact ⟨s, fun _ ↦ ⟨fun i ↦ (ht i).trans hs, hr⟩⟩
  exact ⟨seed, fun he ↦ (h he).elim⟩

private def stages (hp : pseudoIntersectionNumber = boundingNumber) (g : I → Task) : I → Stage :=
  wellFounded_lt.fix fun a p ↦
    (next hp (g a) a (fun i ↦ p i.val i.property)).choose

private theorem valid (hp : pseudoIntersectionNumber = boundingNumber)
    (g : I → Task) (a : I) :
    (∀ i < a, stages hp g i ≤ stages hp g a) ∧ Respond (stages hp g a) (g a) := by
  induction a using (wellFounded_lt (α := I)).induction with
  | h a ih =>
    let d (i : Iio a) := stages hp g i.val
    have hd : Monotone d := by
      intro i j hij
      rcases hij.eq_or_lt with rfl | hlt
      · exact le_rfl
      exact (ih j.val j.property).1 i.val hlt
    have he : stages hp g a = (next hp (g a) a d).choose := by
      rw [stages, WellFounded.fix_eq]
      rfl
    rw [he]
    obtain ⟨h₁, h₂⟩ := (next hp (g a) a d).choose_spec hd
    exact ⟨fun i hi ↦ h₁ ⟨i, hi⟩, h₂⟩

end Stage

/-- A family of characters achieving the required convergence and
nonconvergence conditions. -/
structure Complete (B : Set C) : Prop where
  coords : ∀ t, coord t ∈ B
  rows : ∀ n, ∀ c ∈ B, Null c (row n)
  misses : ∀ T, (∀ c ∈ B, Null c T) → ∃ n, Disjoint T (row n)
  sequence : ∀ T, Adherent B T → ∃ v : ℕ → V, (∀ i, v i ∈ T) ∧
    ∀ c ∈ B, ∀ᶠ i in atTop, c (v i) = 0
  triangle : ∀ x : ℕ → ℕ → V, (∀ c ∈ B, ∀ i, ∀ᶠ j in atTop, c (x i j) = 0) →
    ∃ M : Set ℕ, M.Infinite ∧ ∀ c ∈ B, ByColumn x M c

open Stage in
/-- Under 𝔭 = 𝔠, all the requirements can be met at once. -/
theorem complete (h : pseudoIntersectionNumber = 𝔠) : ∃ B, Complete B := by
  obtain ⟨g, hg⟩ := schedule h
  have hp := h.trans (boundingNumber_eq_continuum_of_p_eq_c h).symm
  let d := stages hp g
  have hm : Monotone d := by
    intro i j hij
    rcases hij.eq_or_lt with rfl | hlt
    · exact le_rfl
    exact (valid hp g j).1 i hlt
  let B := ⋃ i, (d i).chars
  have sub (i) : (d i).chars ⊆ B := subset_iUnion (fun i ↦ (d i).chars) i
  have hr (i) (P) (hp : P ∈ (d i).sets) (c) (hc : c ∈ B) : Null c P := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp hc
    exact (d (max i j)).respect _ ((hm (le_max_right _ _)).2 hj) _
      ((hm (le_max_left _ _)).1 hp)
  have task (T x) : ∃ i, (d i).Tested T ∧ (d i).Sequence T ∧ (d i).Array x := by
    obtain ⟨i, hi⟩ := hg (T, x)
    have ht := (valid hp g i).2
    rw [hi] at ht
    exact ⟨i, ht⟩
  obtain ⟨z, -⟩ := hg (∅, fun _ _ ↦ 0)
  refine ⟨B, fun t ↦ sub z ((d z).coords t), fun n ↦ hr z _ ((d z).rows n), ?_, ?_, ?_⟩
  · intro T ht
    obtain ⟨i, hi, -⟩ := task T (fun _ _ ↦ 0)
    exact hi fun c hc ↦ ht c (sub i hc)
  · intro T ht
    obtain ⟨i, -, hi, -⟩ := task T (fun _ _ ↦ 0)
    obtain ⟨v, hv, he, hn⟩ := hi fun s hs ↦ ht s (hs.trans (sub i))
    exact ⟨v, hv, fun c hc ↦ upgrade_range hn (hr i _ he c hc)⟩
  intro x hx
  obtain ⟨i, -, -, hi⟩ := task ∅ x
  obtain ⟨M, hm, he, hn⟩ := hi fun c hc ↦ hx c (sub i hc)
  exact ⟨M, hm, fun c hc ↦ upgrade_column hn (hr i _ he c hc)⟩

end TopologyByExample.Alpha.RamseyGroup
