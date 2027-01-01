/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Partial

/-!
# The union rule for repeated collapses

No separation between different terms of the sequence is necessary.
Collapsing one portion followed by another tests the union in the
original space, including at the half level.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {f : X → Y} {g : X → Z} {y : Y} {b : Z} {x : X} {z : ℕ → X} {k : Kind}

/-- Proper surjections with the same exceptional fibre have the
same answers at the corresponding points. -/
theorem Fibres.same [T2Space X] (hf : IsProperMap f) (hs : Surjective f)
    (hi : InjOn f (f ⁻¹' {y})ᶜ) (hg : IsProperMap g) (ht : Surjective g)
    (hj : InjOn g (g ⁻¹' {b})ᶜ) (he : f ⁻¹' {y} = g ⁻¹' {b}) : Selects k y ↔ Selects k b := by
  have hc := hf.isCompact_preimage (isCompact_singleton (x := y))
  have hd := hg.isCompact_preimage (isCompact_singleton (x := b))
  constructor
  · apply compare hf.continuous hf.isClosedMap hs hi hc hg.continuous hg.isClosedMap ht hd
    · exact fun _ h ↦ (h.2 (he.symm.subset h.1)).elim
    exact countable_empty.mono fun _ h ↦ (h.2 (he.subset h.1)).elim
  apply compare hg.continuous hg.isClosedMap ht hj hd hf.continuous hf.isClosedMap hs hc
  · exact fun _ h ↦ (h.2 (he.subset h.1)).elim
  exact countable_empty.mono fun _ h ↦ (h.2 (he.symm.subset h.1)).elim

namespace Along

omit [TopologicalSpace X] in
theorem away {K : Set X} (hx : x ∈ K) :
    InjOn (Collapse.mk K) (Collapse.mk K ⁻¹' {Collapse.mk K x})ᶜ := by
  rw [collapse_fibre hx]
  exact fun _ ha _ _ he ↦ (Collapse.mk_eq_mk_iff.mp he).resolve_right fun e ↦ ha e.1

omit [TopologicalSpace X] in
theorem preimage (x : X) (z : ℕ → X) (L M : Set ℕ) :
    let p := Collapse.mk (fibre x z L)
    p ⁻¹' fibre (p x) (p ∘ z) M = fibre x z (L ∪ M) := by
  intro p
  ext a
  have hs : fibre x z L ⊆ fibre x z (L ∪ M) :=
    insert_subset_insert (image_mono subset_union_left)
  constructor
  · rintro (ha | ⟨i, hi, ha⟩)
    · exact hs (Collapse.mem_of_mk_eq_mk_of_mem ha (mem_insert _ _))
    rcases Collapse.mk_eq_mk_iff.mp (Eq.symm ha) with he | he
    · exact .inr ⟨i, .inr hi, he.symm⟩
    exact hs he.1
  rintro (rfl | ⟨i, hi | hi, rfl⟩)
  · exact .inl rfl
  · exact .inl (Collapse.mk_eq_mk_of_mem (.inr ⟨i, hi, rfl⟩) (mem_insert _ _))
  exact .inr ⟨i, hi, rfl⟩

/-- The operation of taking the next success family is union
with the set already collapsed. -/
theorem union [T2Space X] (h : Tendsto z atTop (𝓝 x)) (L M : Set ℕ) :
    let p := Collapse.mk (fibre x z L)
    M ∈ success (p x) (p ∘ z) k ↔ L ∪ M ∈ success x z k := by
  intro p
  have hp := first h L
  have := hp.hausdorff
  have ht : Tendsto (p ∘ z) atTop (𝓝 (p x)) := (hp.proper.continuous.tendsto x).comp h
  let q := Collapse.mk (fibre (p x) (p ∘ z) M)
  have hq := first ht M
  have hr := first h (L ∪ M)
  refine Fibres.same (hq.proper.comp hp.proper) (hq.onto.comp hp.onto) ?_
    hr.proper hr.onto (away (mem_insert _ _)) ?_
  · intro a ha b hb he
    exact away (mem_insert x (z '' L)) (fun e ↦ ha (congrArg q e)) (fun e ↦ hb (congrArg q e))
      (away (mem_insert (p x) ((p ∘ z) '' M)) ha hb he)
  rw [preimage_comp, collapse_fibre (K := fibre (p x) (p ∘ z) M) (mem_insert (p x) _),
    collapse_fibre (K := fibre x z (L ∪ M)) (mem_insert x _)]
  exact preimage x z L M

end Along

end TopologyByExample.Alpha
