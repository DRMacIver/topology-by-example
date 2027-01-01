/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Thin
public import TopologyByExample.Theorems.PolishBiconnectedVL.CoanalyticInduction

/-!
# A coanalytic induction that records earlier choices

One may reserve part of the arbitrary real in the cofinality assumption for
a list of the earlier codes. This gives countably many continuous maps such
that for any two codes one is the image of the other by one of these maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open PolishBiconnectedVL

namespace History

/-- Indices of the continuous maps reading earlier reals, with an extra identity map. -/
abbrev Track := Option (ℕ × ℕ × ℕ)

/-- Read a real along one track. -/
def read : Track → Cantor → Cantor
  | none => id
  | some (k, m, i) => fun a j ↦ a (k * (2 * Nat.pair i j + 1) + m)

/-- Reading a track is continuous. -/
theorem continuous_read (i : Track) : Continuous (read i) := by
  rcases i with _ | ⟨k, m, i⟩
  · exact continuous_id
  · exact continuous_pi fun _ ↦ continuous_apply _

/-- Pairwise comparability by the countable list of maps. -/
def Comparable (S : Set Cantor) : Prop :=
  ∀ a ∈ S, ∀ b ∈ S, (∃ i, read i a = b) ∨ ∃ i, read i b = a

/-- Every analytic part of a comparable family is countable. -/
theorem Comparable.thin {S T : Set Cantor} (h : Comparable S) (ht : T ⊆ S)
    (ha : AnalyticSet T) : T.Countable := by
  let R := ⋃ i : Track, {p : Cantor × Cantor | read i p.1 = p.2}
  have hr : @MeasurableSet (Cantor × Cantor) (borel _) R := by
    borelize (Cantor × Cantor)
    exact MeasurableSet.iUnion fun i ↦
      (isClosed_eq ((continuous_read i).comp continuous_fst) continuous_snd).measurableSet
  apply countable_of_analytic_clique ha hr
  · exact fun a ↦ (countable_range (fun i ↦ read i a)).mono fun _ he ↦ mem_iUnion.mp he
  · exact fun a ha' b hb' ↦ (h a (ht ha') b (ht hb')).imp mem_iUnion.mpr mem_iUnion.mpr

/-- The histories used by the induction principle. -/
abbrev Log := ℕ → Bool × Cantor

variable {P : Type}

/-- A sequence realizing an induction relation and recording its previous choices. -/
structure Run (R : Set (Log × P × Cantor)) where
  /-- Linearly ordered index type. -/
  Index : Type
  /-- The order of the run. -/
  order : LinearOrder Index
  /-- Tasks assigned to the stages. -/
  task : Index → P
  /-- Chosen reals. -/
  code : Index → Cantor
  /-- Coanalyticity of the range. -/
  coanalytic : AnalyticSet (range code)ᶜ
  /-- All tasks are addressed. -/
  onto : Function.Surjective task
  /-- Each stage respects the relation for a history listing earlier choices. -/
  stage : ∀ t, ∃ A : Log, (∀ s, s < t → ∃ i, A i = (true, code s)) ∧
    (A, task t, code t) ∈ R
  /-- The codes admit comparison by the fixed collection of tracks. -/
  comparable : Comparable (range code)

private def record (R : Set (Log × P × Cantor)) :=
  R ∩ ⋂ n : ℕ, ⋃ i : Track, {p : Log × P × Cantor | read i p.2.2 = (p.1 n).2}

private theorem measurable_record [TopologicalSpace P] [MeasurableSpace P] [BorelSpace P]
    [PolishSpace P] {R : Set (Log × P × Cantor)} (hr : MeasurableSet R) :
    MeasurableSet (record R) := by
  refine hr.inter (MeasurableSet.iInter fun n ↦ MeasurableSet.iUnion fun i ↦ ?_)
  exact (isClosed_eq ((continuous_read i).comp continuous_snd.snd)
    (((continuous_apply n).comp continuous_fst).snd)).measurableSet

/-- The cofinality condition used in Vidnyánszky's theorem. -/
def Cofinal (R : Set (Log × P × Cantor)) : Prop :=
  ∀ (A : Log) (p : P) (r : Cantor), ∃ a : Cantor, (A, p, a) ∈ R ∧
    ∃ k m : ℕ, 0 < k ∧ ∀ n, a (k * n + m) = r n

private theorem cofinal_record {R : Set (Log × P × Cantor)} (h : Cofinal R) :
    Cofinal (record R) := by
  intro A p r
  let w := fun j : ℕ ↦ if j % 2 = 0 then r (j / 2) else
    (A (Nat.unpair (j / 2)).1).2 (Nat.unpair (j / 2)).2
  obtain ⟨a, ha, k, m, hk, he⟩ := h A p w
  refine ⟨a, ⟨ha, mem_iInter.mpr fun i ↦ mem_iUnion.mpr
    ⟨some (k, m, i), ?_⟩⟩, k * 2, m, by omega, fun n ↦ ?_⟩
  · change read (some (k, m, i)) a = (A i).2
    funext j
    simp only [read, he]
    have h₁ : (2 * Nat.pair i j + 1) % 2 ≠ 0 := by omega
    have h₂ : (2 * Nat.pair i j + 1) / 2 = Nat.pair i j := by omega
    simp only [w, h₁, ↓reduceIte, h₂, Nat.unpair_pair]
  · rw [mul_assoc, he]
    simp [w]

/-- A Borel induction relation with the usual cofinality allows a coanalytic
family recording all previous choices. -/
theorem exists_run [TopologicalSpace P] [MeasurableSpace P] [BorelSpace P] [PolishSpace P]
    (hv : VidnyanszkyCoanalyticInduction) (hP : ¬Countable P)
    {R : Set (Log × P × Cantor)} (hr : MeasurableSet R) (he : Cofinal R) :
    Nonempty (Run R) := by
  obtain ⟨S, I, ho, p, a, hS, hp, rfl, hs⟩ :=
    hv P hP (record R) (measurable_record hr).compl.analyticSet (cofinal_record he)
  let _ : LinearOrder I := ho
  refine ⟨⟨I, ho, p, a, hS, hp, ?_, ?_⟩⟩
  · intro t
    obtain ⟨A, hA, -, h⟩ := hs t
    exact ⟨A, hA, h.1⟩
  · have cmp (s t : I) (h : s < t) : ∃ i, read i (a t) = a s := by
      obtain ⟨A, hA, -, h'⟩ := hs t
      obtain ⟨j, hj⟩ := hA s h
      obtain ⟨i, hi⟩ := mem_iUnion.mp (mem_iInter.mp h'.2 j)
      exact ⟨i, (show read i (a t) = (A j).2 from hi).trans (by rw [hj])⟩
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩
    rcases lt_trichotomy s t with h | rfl | h
    · exact Or.inr (cmp s t h)
    · exact Or.inl ⟨none, rfl⟩
    · exact Or.inl (cmp t s h)

end History
end TopologyByExample.LiphamComplexity
