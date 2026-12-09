/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Countable approximation at successive stages

A map into a second-countable space has a countable subset of its domain with dense image
in its image. In a compact space, a sequence of increasingly fine, jointly separating maps
to Hausdorff spaces detects closure.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SakaiStages

open Set TopologicalSpace

/-- Select countably many elements of a prescribed set whose images are dense in its image. -/
theorem countable_image_approx {S Z : Type*} [TopologicalSpace Z] [SecondCountableTopology Z]
    (f : S → Z) (A : Set S) :
    ∃ E : Set S, E.Countable ∧ E ⊆ A ∧ f '' A ⊆ closure (f '' E) := by
  classical
  obtain ⟨T, hct, hsub, hT⟩ := exists_countable_dense_subset (f '' A)
  have : Countable T := hct.to_subtype
  choose g hg hfg using fun y : T => hsub y.property
  refine ⟨range g, countable_range _, ?_, hT.trans (closure_mono ?_)⟩
  · rintro _ ⟨y, rfl⟩
    exact hg y
  · exact fun y hy => ⟨g ⟨y, hy⟩, mem_range_self _, hfg _⟩

/-- In a compact space, a descending sequence of fibers of continuous maps to Hausdorff
spaces detects closure when the maps jointly separate points. -/
theorem mem_closure_of_stages {P : Type*} [TopologicalSpace P] [CompactSpace P]
    {Z : ℕ → Type*} [∀ n, TopologicalSpace (Z n)] [∀ n, T2Space (Z n)]
    (q : ∀ n, P → Z n) (hq : ∀ n, Continuous (q n))
    (href : ∀ n x y, q (n + 1) x = q (n + 1) y → q n x = q n y)
    (hsep : ∀ x y, (∀ n, q n x = q n y) → x = y)
    {D : Set P} {t : P} (ht : ∀ n, q n t ∈ closure (q n '' D)) : t ∈ closure D := by
  let F (n : ℕ) := closure D ∩ (q n ⁻¹' {q n t})
  have hclosed (n : ℕ) : IsClosed (F n) :=
    isClosed_closure.inter (isClosed_singleton.preimage (hq n))
  have hne (n : ℕ) : (F n).Nonempty := by
    have him : IsClosed (q n '' closure D) := (isClosed_closure.isCompact.image (hq n)).isClosed
    obtain ⟨y, hy, he⟩ := closure_minimal (image_mono subset_closure) him (ht n)
    exact ⟨y, hy, he⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed F
    (fun n x hx => ⟨hx.1, href n x t hx.2⟩) hne (hclosed 0).isCompact hclosed
  have hy' := mem_iInter.mp hy
  exact hsep y t (fun n => (hy' n).2) ▸ (hy' 0).1

end TopologyByExample.OpenProblems.Solutions.SakaiStages
