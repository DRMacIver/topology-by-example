/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Realize
public import TopologyByExample.Theorems.AlphaTiming.Sections
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Bounding the infinite intersections

A second model constrains only the set of fibres with infinite
intersection. This admits the usual α₄ thinning even for ideals which
are not tall. The cofinite amalgamation clause will compute its
infinite-intersection timing rules uniformly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal TallIdeal

namespace TopologyByExample.Alpha.Timing.Bound

open TopologyByExample.Alpha.Matrix PowerMatrices CardinalCharacteristics

variable {I : Set (Set ℕ)}

/-- Index membership is exactly infinite intersection with the fibre. -/
theorem label {i : ℕ} {A : Set D} : i ∈ labels Prod.fst A ↔ (row i ∩ A).Infinite := by
  rw [inter_comm]
  rfl

/-- The infinite sections of any allowed set must be indexed by
a member of I. The ideal Fin ⊗ Fin suffices for α₄ thinning. -/
def plan (hi : Law I) : Plan where
  yes := .four
  no := .two
  small A := labels Prod.fst A ∈ I
  mono h := hi.lower (labels_mono _ h)
  union ha hb := hi.lower (labels_union _ _ _) (hi.union ha hb)
  rows i := by
    apply hi.lower _ (hi.finite (finite_singleton i))
    intro j hj
    obtain ⟨x, hx, he⟩ := (label.mp hj).nonempty
    exact (show x.1 = j from hx).symm.trans he
  thin s hs := by
    obtain ⟨A, ha, hinf, hb, hc⟩ := four.thin s hs
    exact ⟨A, ha, hinf, hi.finite (Set.Finite.subset hb fun _ h ↦ label.mp h), hc⟩
  block A ha h := by
    change ∀ i, (row i ∩ A).Infinite at h
    exact hi.proper (hi.lower (fun i _ ↦ label.mpr (h i)) ha)

private theorem feasible (p : Plan) (hp : p.yes = .four) :
    Feasible p (fun _ _ ↦ True) := by
  intro s hs U _ hu
  let t n := s n ∩ U
  have ht : Eligible p.yes t := by
    refine ⟨fun n ↦ ?_, by simp [hp]⟩
    simpa only [t, _root_.sdiff_sdiff_right_self] using (hs n).sdiff (hu n)
  obtain ⟨A, ha, hinf, hb, hc⟩ := p.thin t ht
  rw [hp] at hc
  refine ⟨A, ha.trans (iUnion_subset fun _ ↦ inter_subset_right), hinf, hb, ?_, trivial⟩
  apply hc.mono
  rintro i ⟨x, hx, hx'⟩
  exact ⟨x, hx.1, hx'⟩

/-- For each proper ideal, realize its Fubini bound with cofinite
amalgamation on all allowed unions. -/
theorem exists_matrix (h : pseudoIntersectionNumber = 𝔠) (hi : Law I) :
    ∃ m : Data, m.plan = plan hi ∧ Amalgamates m := by
  obtain ⟨m, hp, hm, -⟩ := realize h (plan hi) rfl _ (feasible _ rfl)
  exact ⟨m, hp, hm⟩

end TopologyByExample.Alpha.Timing.Bound
