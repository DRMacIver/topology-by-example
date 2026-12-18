/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThickFan
public import Mathlib.Data.Nat.Pairing

/-!
# A thick fan with the sequential fan topology on the row limits and apex

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ThickFan

/-- The traces contain a tail of each spine. -/
def spines : Filter ℕ where
  sets := {A | ∀ i, ∀ᶠ j in atTop, Nat.pair i j ∈ A}
  univ_sets := fun _ ↦ Eventually.of_forall fun _ ↦ trivial
  sets_of_superset := fun h hs i ↦ (h i).mono fun _ hj ↦ hs hj
  inter_sets := fun h k i ↦ (h i).and (k i)

private theorem grow (i : ℕ) : Tendsto (Nat.pair i) atTop atTop :=
  tendsto_atTop_mono (fun j ↦ Nat.right_le_pair i j) tendsto_id

/-- A cofinite subset contains a tail of each spine. -/
theorem spines_le_cofinite : spines ≤ cofinite := by
  rw [Nat.cofinite_eq_atTop]
  intro A h i
  exact (grow i) h

/-- A regular open apex neighbourhood would contain almost all row limits. -/
theorem spines_not_semiregular : ¬ SemiregularSpace (ThickFan spines) := by
  intro _
  have h : {n | 0 < n.unpair.2} ∈ spines := fun i ↦
    (eventually_gt_atTop 0).mono fun j hj ↦ by simpa using hj
  obtain ⟨N, hn⟩ := eventually_atTop.mp
    (show ∀ᶠ n : ℕ in atTop, 0 < n.unpair.2 from atTop_le_of_semiregular (F := spines) h)
  simpa using hn (Nat.pair N 0) (Nat.left_le_pair _ _)

/-- Diagonal omission of one limit on each spine defeats any countable local basis. -/
theorem spines_not_firstCountable : ¬ FirstCountableTopology (ThickFan spines) := by
  intro _
  obtain ⟨U, hu⟩ := (𝓝 (apex : ThickFan spines)).exists_antitone_basis
  have pick (i : ℕ) : ∃ j, limit (Nat.pair i j) ∈ U i := by
    obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp (hu.mem i)
    obtain ⟨j, hj⟩ := ((ho.2 hx).2 i).exists
    exact ⟨j, hs hj⟩
  choose k hk using pick
  let V : Set (ThickFan spines) := {x | match x with
    | apex | dot _ _ => True
    | limit n => k n.unpair.1 < n.unpair.2}
  have hv : IsOpen V := by
    refine ⟨fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
      fun _ ↦ ⟨Eventually.of_forall fun _ _ ↦ trivial, fun i ↦ ?_⟩⟩
    exact (eventually_gt_atTop (k i)).mono fun j hj ↦ by simpa [V] using hj
  obtain ⟨i, hi⟩ := hu.mem_iff.mp (hv.mem_nhds (show apex ∈ V from trivial))
  have := hi (hk i)
  simp [V] at this

/-- At the apex one can approach along isolated points on arbitrarily late rows
or along the limits on a single spine. -/
theorem spines_frechet : FrechetUrysohnSpace (ThickFan spines) := by
  constructor
  intro S x hx
  by_cases hs : x ∈ S
  · exact subset_seqClosure hs
  cases x with
  | dot n m =>
    obtain ⟨_, rfl, ha⟩ := mem_closure_iff.mp hx _ (clopen_dot n m).isOpen rfl
    exact (hs ha).elim
  | limit n =>
    have pick (k : ℕ) : ∃ m ≥ k, dot n m ∈ S := by
      let V : Set (ThickFan spines) := insert (limit n) (dot n '' Ici k)
      have hv : IsOpen V := by
        refine ⟨fun i hi ↦ ?_, by simp [V]⟩
        obtain rfl : i = n := by simpa [V] using hi
        exact (eventually_ge_atTop k).mono fun m hm ↦ .inr ⟨m, hm, rfl⟩
      obtain ⟨_, (rfl | ⟨m, hm, rfl⟩), ha⟩ := mem_closure_iff.mp hx V hv (.inl rfl)
      · exact (hs ha).elim
      exact ⟨m, hm, ha⟩
    choose m hm ha using pick
    exact ⟨dot n ∘ m, ha, (tendsto_dot n).comp (tendsto_atTop_mono hm tendsto_id)⟩
  | apex =>
    by_cases hd : ∀ k : ℕ, ∃ n ≥ k, ∃ m, dot n m ∈ S
    · choose n hn m hm using hd
      refine ⟨fun k ↦ dot (n k) (m k), hm, tendsto_nhds.mpr fun U ho hu ↦ ?_⟩
      obtain ⟨N, hN⟩ := eventually_atTop.mp (ho.2 hu).1
      exact (eventually_ge_atTop N).mono fun k hk ↦ hN _ (hk.trans (hn k)) _
    push Not at hd
    obtain ⟨N, hN⟩ := hd
    have pick : ∃ i, ∀ k : ℕ, ∃ j ≥ k, limit (Nat.pair i j) ∈ S := by
      by_contra! h
      choose k hk using h
      let V : Set (ThickFan spines) := {x | match x with
        | apex => True
        | dot n _ => N ≤ n
        | limit n => N ≤ n ∧ limit n ∉ S}
      have hv : IsOpen V := by
        refine ⟨fun n hn ↦ Eventually.of_forall fun _ ↦ hn.1,
          fun _ ↦ ⟨(eventually_ge_atTop N).mono fun n hn _ ↦ hn, fun i ↦ ?_⟩⟩
        exact ((eventually_ge_atTop N).and (eventually_ge_atTop (k i))).mono fun j hj ↦
          ⟨hj.1.trans (Nat.right_le_pair _ _), hk i j hj.2⟩
      obtain ⟨(_ | n | ⟨n,m⟩), hy, ha⟩ := mem_closure_iff.mp hx V hv trivial
      · exact hs ha
      · exact hy.2 ha
      exact hN n hy m ha
    obtain ⟨i, hi⟩ := pick
    choose j hj ha using hi
    refine ⟨fun k ↦ limit (Nat.pair i (j k)), ha, tendsto_nhds.mpr fun U ho hu ↦ ?_⟩
    exact (tendsto_atTop_mono hj tendsto_id).eventually ((ho.2 hu).2 i)

end TopologyByExample.ThickFan
