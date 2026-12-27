/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteTests

/-!
# A closed embedding into a larger discrete power

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

variable {X D : Type} [TopologicalSpace X] [LindelofSpace X] {f : X → D → ℕ}

/-- A point outside the given image determines an inconsistent test. -/
theorem obstruction [Nonempty X] (hf : Continuous f) (z : D → ℕ) (h : z ∉ range f) :
    ∃ t : Test f, ∀ i, (t.val i).2 = z (t.val i).1 := by
  let U (d : D) := {x | f x d ≠ z d}
  have ho (d) : IsOpen (U d) :=
    (isOpen_discrete {n : ℕ | n ≠ z d}).preimage ((continuous_apply d).comp hf)
  have hc : (univ : Set X) ⊆ ⋃ d, U d := by
    intro x _
    by_contra hn
    exact h ⟨x, funext fun d ↦ Classical.byContradiction fun hd ↦ hn (mem_iUnion.mpr ⟨d, hd⟩)⟩
  obtain ⟨C, hs, hu⟩ := isLindelof_univ.elim_countable_subcover U ho hc
  obtain ⟨d, hd, _⟩ := mem_iUnion₂.mp (hu (mem_univ (Classical.arbitrary X)))
  obtain ⟨g, hg⟩ := hs.exists_eq_range ⟨d, hd⟩
  have ht (x : X) : ∃ i, f x (g i) ≠ z (g i) := by
    obtain ⟨e, he, h'⟩ := mem_iUnion₂.mp (hu (mem_univ x))
    obtain ⟨i, rfl⟩ := (hg ▸ he : e ∈ range g)
    exact ⟨i, h'⟩
  exact ⟨⟨fun i ↦ (g i, z (g i)), ht⟩, fun i ↦ rfl⟩

/-- The coordinate for each test prevents new limit points. -/
theorem closed (hf : IsEmbedding f) : IsClosedEmbedding (expand f) := by
  refine ⟨embedding f hf, isClosed_of_closure_subset fun y hy ↦ ?_⟩
  have close (i : Positions f) (O : Set (D → ℕ)) (ho : IsOpen O) (h : old f y ∈ O) :
      ∃ x, f x ∈ O ∧ expand f x i = y i := by
    have hm : IsOpen {v : Positions f → ℕ | v i = y i} :=
      (isOpen_discrete ({y i} : Set ℕ)).preimage
        (show Continuous (fun v : Positions f → ℕ ↦ v i) from continuous_apply _)
    obtain ⟨_, ⟨hx, he⟩, x, rfl⟩ :=
      mem_closure_iff.mp hy _ ((ho.preimage (continuous_old f)).inter hm) ⟨h, rfl⟩
    exact ⟨x, hx, he⟩
  have : Nonempty X := by
    obtain ⟨_, _, x, _⟩ := mem_closure_iff.mp hy _ isOpen_univ (mem_univ y)
    exact ⟨x⟩
  by_cases h : old f y ∈ range f
  · obtain ⟨x, hx⟩ := h
    refine ⟨x, funext fun i ↦ ?_⟩
    have hu := (isOpen_discrete ({expand f x i} : Set ℕ)).preimage
      ((continuous_apply i).comp (continuous_expand f hf.continuous))
    obtain ⟨O, ho, he⟩ := hf.isInducing.isOpen_iff.mp hu
    have hm : f x ∈ O := show x ∈ f ⁻¹' O by rw [he]; exact rfl
    obtain ⟨z, hz, hy'⟩ := close i O ho (hx ▸ hm)
    have hz' : z ∈ f ⁻¹' O := hz
    rw [he] at hz'
    have he' : expand f z i = expand f x i := hz'
    exact he'.symm.trans hy'
  obtain ⟨t, ht⟩ := obstruction hf.continuous (old f y) h
  let m := y (.inr t)
  have hm : IsOpen {v : D → ℕ | v (t.val m).1 = (t.val m).2} :=
    (isOpen_discrete ({(t.val m).2} : Set ℕ)).preimage
      (show Continuous (fun v : D → ℕ ↦ v (t.val m).1) from continuous_apply _)
  obtain ⟨x, hx, he⟩ := close (.inr t) _ hm (ht m).symm
  apply (differs f t x ?_).elim
  change first f t x = m at he
  rw [he]
  exact hx

end TopologyByExample.WideDiscrete
