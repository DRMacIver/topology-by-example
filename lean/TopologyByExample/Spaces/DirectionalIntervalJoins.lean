/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalEmbedding
import TopologyByExample.Theorems.ArcPathTools

/-!
# Concatenating projected simple paths

For the two-coordinate case we use five pieces, with possible overlap
in the real projection confined to the first and last pieces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Function

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {a b c d e f : X} {p : Path a b} {q : Path b c} {r : Path c d}
  {s : Path d e} {w : Path e f} {h : X → Y} {g : X → Z}

/-- Two projected paths meet only at their common endpoint. -/
def Meet (h : X → Y) (p : Path a b) (q : Path b c) : Prop :=
  ∀ u v, h (p u) = h (q v) → u = 1 ∧ v = 0

/-- A single common endpoint permits concatenation without losing injectivity. -/
theorem Meet.injective (hpq : Meet h p q) (hh : Continuous h)
    (hp : Injective (h ∘ p)) (hq : Injective (h ∘ q)) : Injective (h ∘ p.trans q) := by
  rw [← Path.map_coe _ hh, Path.map_trans]
  exact injective_path_trans _ _ hp hq hpq

omit [TopologicalSpace Y] in
/-- Extend the first path by another piece which misses the second. -/
theorem Meet.prepend (hqr : Meet h q r) (hi : Injective (h ∘ p.trans q))
    (hpr : ∀ u v, h (p u) ≠ h (r v)) : Meet h (p.trans q) r := by
  intro u v he
  have hm : p.trans q u ∈ range p ∪ range q := by
    rw [← Path.trans_range]
    exact mem_range_self u
  rcases hm with ⟨i, hi'⟩ | ⟨i, hi'⟩
  · exact (hpr i v ((congrArg h hi').trans he)).elim
  obtain ⟨-, rfl⟩ := hqr i v ((congrArg h hi').trans he)
  exact ⟨hi (he.trans (congrArg h (r.source.trans (p.trans q).target.symm))), rfl⟩

omit [TopologicalSpace Y] in
/-- Extend the second path by another piece which misses the first. -/
theorem Meet.append (hpq : Meet h p q) (hi : Injective (h ∘ q.trans r))
    (hpr : ∀ u v, h (p u) ≠ h (r v)) : Meet h p (q.trans r) := by
  intro u v he
  have hm : q.trans r v ∈ range q ∪ range r := by
    rw [← Path.trans_range]
    exact mem_range_self v
  rcases hm with ⟨i, hi'⟩ | ⟨i, hi'⟩
  · obtain ⟨rfl, -⟩ := hpq u i (he.trans (congrArg h hi'.symm))
    exact ⟨rfl, hi (he.symm.trans (congrArg h (p.target.trans (q.trans r).source.symm)))⟩
  exact (hpr u i (he.trans (congrArg h hi'.symm))).elim

/-- An embedded five-piece path. The first and last parts need only be
separated by disjoint closed sets in a second projection. -/
theorem embedding_five [T2Space Y] (hh : Continuous h) (hg : Continuous g)
    (hp : Injective (h ∘ p)) (hq : Injective (h ∘ q)) (hr : Injective (h ∘ r))
    (hs : Injective (h ∘ s)) (hw : Injective (h ∘ w))
    (hpq : Meet h p q) (hqr : Meet h q r) (hrs : Meet h r s) (hsw : Meet h s w)
    (hpr : ∀ u v, h (p u) ≠ h (r v)) (hps : ∀ u v, h (p u) ≠ h (s v))
    (hqs : ∀ u v, h (q u) ≠ h (s v)) (hqw : ∀ u v, h (q u) ≠ h (w v))
    (hrw : ∀ u v, h (r u) ≠ h (w v))
    {U V : Set Z} (hU : IsClosed U) (hV : IsClosed V)
    (hu : ∀ t, g (p t) ∈ U) (hv : ∀ t, g (w t) ∈ V) (hne : Disjoint U V) :
    IsEmbedding ((p.trans ((q.trans r).trans s)).trans w) := by
  have hi := hqr.injective hh hq hr
  have hj := (hrs.prepend hi hqs).injective hh hi hs
  refine embedding_three hh hg hp hj hw ((hpq.append hi hpr).append hj hps)
    (hsw.prepend hj ?_) hU hV hu hv hne
  intro u v he
  have hm : q.trans r u ∈ range q ∪ range r := by
    rw [← Path.trans_range]
    exact mem_range_self u
  rcases hm with ⟨i, hi'⟩ | ⟨i, hi'⟩
  · exact hqw i v ((congrArg h hi').trans he)
  exact hrw i v ((congrArg h hi').trans he)

end TopologyByExample.DirectionalInterval
