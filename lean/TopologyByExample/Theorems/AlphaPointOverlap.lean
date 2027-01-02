/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBoundedOverlap
public import TopologyByExample.Theorems.AlphaSupports
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Point-finite arrays already detect α₁

Allowing overlap can turn cofinite capture of infinitely many rows into
cofinite capture of all rows. The effect persists even with a prescribed
last possible occurrence for each point, provided only finitely many
points have to disappear by any one stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Alpha

variable {X : Type*}

/-- The multiplicity limit is attached to the point itself. -/
def PointBound (w : X → ℕ) (s : ℕ → Set X) : Prop :=
  ∀ z, ∀ I : Finset ℕ, (∀ i ∈ I, z ∈ s i) → I.card ≤ w z

variable [TopologicalSpace X] {x : X} {D : Set X} {w : X → ℕ}
  {P : (ℕ → Set X) → Prop}

/-- The strongest selection property allows every pattern of overlaps. -/
theorem Selects.halfFor (h : Selects .one x) : HalfFor x P := by
  intro s hs _
  obtain ⟨A, -, -, -, ha, hc⟩ := h s hs (by simp only [reduceCtorEq, false_implies])
  exact ⟨A, ha, infinite_univ.mono fun i _ ↦ hc i⟩

/-- In the weaker conclusion one may prescribe a finite set of points
to be omitted from each row. -/
theorem one_iff_omit_finite (F : ℕ → Set X) (hf : ∀ n, (D ∩ F n).Finite) :
    SelectsOn .one x D ↔ ∀ s, Rows x s → (∀ i, s i ⊆ D) →
      (∀ i, Disjoint (s i) (F i)) →
      ∃ A, Converges x A ∧ {i | (s i \ A).Finite}.Infinite := by
  constructor
  · intro h s hs hd _
    obtain ⟨A, -, -, -, ha, hc⟩ := h s hs hd (by simp only [reduceCtorEq, false_implies])
    exact ⟨A, ha, infinite_univ.mono fun i _ ↦ hc i⟩
  intro h s hs hd _
  let t (n : ℕ) := (⋃ i ≤ n, s i) \ (D ∩ F n)
  have ht (n) : s 0 \ (D ∩ F n) ⊆ t n := fun z hz ↦
    ⟨mem_iUnion₂.mpr ⟨0, Nat.zero_le n, hz.1⟩, hz.2⟩
  have sub (n) : t n ⊆ ⋃ i, s i :=
    sdiff_subset.trans (iUnion₂_subset fun i _ ↦ subset_iUnion s i)
  have sub' (n) : t n ⊆ D := (sub n).trans (iUnion_subset hd)
  have hr : Rows x t := fun n ↦ ⟨(countable_iUnion fun i ↦ (hs i).1).mono (sub n),
    ((hs 0).2.1.sdiff (hf n)).mono (ht n), (hs.finite_union (finite_Iic n)).subset sdiff_subset⟩
  obtain ⟨A, ha, hi⟩ := h t hr sub' fun n ↦ disjoint_left.mpr
    fun _ hz hm ↦ hz.2 ⟨sub' n hz, hm⟩
  let B := (⋃ i, s i) ∩ A
  have hb (i) : (s i \ B).Finite := by
    obtain ⟨n, hn, he⟩ := hi.exists_gt i
    refine ((hf n).union hn).subset fun z hz ↦ or_iff_not_imp_left.mpr fun hm ↦ ?_
    exact ⟨⟨mem_iUnion₂.mpr ⟨i, he.le, hz.1⟩, hm⟩,
      fun h ↦ hz.2 ⟨mem_iUnion.mpr ⟨i, hz.1⟩, h⟩⟩
  refine ⟨B, inter_subset_left, (countable_iUnion fun i ↦ (hs i).1).mono inter_subset_left,
    ?_, ha.subset inter_subset_right, hb⟩
  refine ((hs 0).2.1.sdiff (hb 0)).mono ?_
  exact fun _ hz ↦ by_contra fun hn ↦ hz.2 ⟨hz.1, hn⟩

/-- Deadlines on an enumerated support may diverge arbitrarily slowly.
Each point has already disappeared by its prescribed deadline. -/
theorem one_iff_deadlines {f : ℕ → X} {g : ℕ → ℕ} (hg : Tendsto g atTop atTop) :
    SelectsOn .one x (range f) ↔ ∀ s, Rows x s → (∀ i, s i ⊆ range f) →
      (∀ n j, f j ∈ s n → n < g j) →
      ∃ A, Converges x A ∧ {i | (s i \ A).Finite}.Infinite := by
  let F (n) := f '' {j | g j ≤ n}
  have hf (n) : (range f ∩ F n).Finite := by
    obtain ⟨k, hk⟩ := eventually_atTop.mp (hg.eventually (eventually_gt_atTop n))
    refine ((finite_Iio k).image f).subset ?_
    rintro _ ⟨-, j, hj, rfl⟩
    exact ⟨j, lt_of_not_ge fun h ↦ (hk j h).not_ge hj, rfl⟩
  rw [one_iff_omit_finite F hf]
  constructor
  · intro h s hs hd he
    refine h s hs hd fun n ↦ disjoint_left.mpr ?_
    rintro _ hz ⟨j, hj, rfl⟩
    exact (he n j hz).not_ge hj
  exact fun h s hs hd he ↦ h s hs hd fun n j hz ↦
    lt_of_not_ge fun hj ↦ disjoint_left.mp (he n) hz ⟨j, hj, rfl⟩

/-- Even a bound on the multiplicity of each point, with all sublevel
sets finite, leaves the full strength of α₁. -/
theorem halfFor_pointBound_iff (hw : ∀ n, {z | w z ≤ n}.Finite) :
    HalfFor x (PointBound w) ↔ Selects .one x := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.halfFor⟩
  have ho : SelectsOn .one x univ := by
    refine (one_iff_omit_finite (fun n ↦ {z | w z ≤ n})
      (fun n ↦ (hw n).subset inter_subset_right)).mpr fun s hs _ he ↦ h s hs ?_
    intro z I hi
    have hsub : I ⊆ Finset.range (w z) := fun i hm ↦ Finset.mem_range.mpr
      (lt_of_not_ge fun hn ↦ disjoint_left.mp (he i) (hi i hm) hn)
    exact (Finset.card_le_card hsub).trans (Finset.card_range _).le
  exact fun s hs ↦ ho s hs fun _ ↦ subset_univ _

/-- Allowing all point-finite arrays characterizes α₁ on arbitrary spaces. -/
theorem halfFor_pointFinite_iff : HalfFor x PointFinite ↔ Selects .one x := by
  refine ⟨fun h s hs ↦ ?_, fun h ↦ h.halfFor⟩
  obtain ⟨f, hf⟩ := (countable_iUnion fun n ↦ (hs n).1).exists_eq_range
    ((hs 0).2.1.nonempty.mono (subset_iUnion s 0))
  have ho : SelectsOn .one x (range f) := by
    refine (one_iff_deadlines tendsto_id).mpr fun t ht hd he ↦ h t ht ?_
    intro z
    by_cases hz : z ∈ range f
    · obtain ⟨i, rfl⟩ := hz
      exact (finite_Iio i).subset fun n hn ↦ he n i hn
    exact finite_empty.subset fun n hn ↦ (hz (hd n hn)).elim
  exact ho s hs fun n ↦ hf ▸ subset_iUnion s n

end TopologyByExample.Alpha
