/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Path
import TopologyByExample.Theorems.ArcPathTools

/-!
# Recognising a three-piece embedded path

Injectivity need not imply embedding in a non-Hausdorff target.
Use three closed restrictions on which the projected path is injective.
These restrictions recover all closed subsets of the unit interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Function

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] [T2Space Y]

private theorem projectedClosed {f : I → X} {h : X → Y} (hf : Continuous f) (hh : Continuous h)
    (hi : Injective f) {W : Set X} (hw : IsClosed W) (hinj : InjOn h (range f ∩ W))
    {K : Set I} (hk : IsClosed K) :
    ∃ V : Set X, IsClosed V ∧ f ⁻¹' V = K ∩ f ⁻¹' W := by
  let A := K ∩ f ⁻¹' W
  have hc : IsCompact A := (hk.inter (hw.preimage hf)).isCompact
  refine ⟨W ∩ h ⁻¹' ((h ∘ f) '' A), hw.inter
    ((hc.image (hh.comp hf)).isClosed.preimage hh), ?_⟩
  ext t
  constructor
  · rintro ⟨ht, s, hs, he⟩
    have e := hi (hinj ⟨mem_range_self s, hs.2⟩ ⟨mem_range_self t, ht⟩ he)
    exact e ▸ hs
  exact fun ht ↦ ⟨ht.2, t, ht, rfl⟩

private theorem embedding_of_cover {f : I → X} {h : X → Y} (hf : Continuous f)
    (hh : Continuous h) (hi : Injective f) {U V W : Set X}
    (hu : IsClosed U) (hv : IsClosed V) (hw : IsClosed W) (hc : range f ⊆ U ∪ V ∪ W)
    (iu : InjOn h (range f ∩ U)) (iv : InjOn h (range f ∩ V))
    (iw : InjOn h (range f ∩ W)) : IsEmbedding f := by
  refine ⟨⟨TopologicalSpace.ext (funext fun S ↦ propext ?_)⟩, hi⟩
  change IsOpen S ↔ ∃ T, IsOpen T ∧ f ⁻¹' T = S
  constructor
  · intro hs
    obtain ⟨A, ha, hA⟩ := projectedClosed hf hh hi hu iu hs.isClosed_compl
    obtain ⟨B, hb, hB⟩ := projectedClosed hf hh hi hv iv hs.isClosed_compl
    obtain ⟨C, hd, hC⟩ := projectedClosed hf hh hi hw iw hs.isClosed_compl
    refine ⟨(A ∪ B ∪ C)ᶜ, ((ha.union hb).union hd).isOpen_compl, ?_⟩
    rw [preimage_compl, preimage_union, preimage_union, hA, hB, hC,
      ← inter_union_distrib_left, ← inter_union_distrib_left,
      ← preimage_union, ← preimage_union, preimage_eq_univ_iff.mpr hc, inter_univ, compl_compl]
  rintro ⟨T, ht, rfl⟩
  exact ht.preimage hf

variable {a b c d : X} {p : Path a b} {q : Path b c} {r : Path c d}
  {h : X → Y} {g : X → Z}

omit [TopologicalSpace Y] [T2Space Y] in
private theorem injOn_two (hp : Injective (h ∘ p)) (hq : Injective (h ∘ q))
    (hpq : ∀ s t, h (p s) = h (q t) → s = 1 ∧ t = 0) :
    InjOn h (range p ∪ range q) := by
  rintro _ (⟨s, rfl⟩ | ⟨s, rfl⟩) _ (⟨t, rfl⟩ | ⟨t, rfl⟩) he
  · exact congrArg p (hp he)
  · obtain ⟨rfl, rfl⟩ := hpq s t he
    exact p.target.trans q.source.symm
  · obtain ⟨rfl, rfl⟩ := hpq t s he.symm
    exact q.source.trans p.target.symm
  exact congrArg q (hq he)

/-- A three-piece path is an embedding if one Hausdorff projection
distinguishes each adjacent pair of segments and the outer segments
lie in the preimages of two disjoint closed sets. -/
theorem embedding_three (hh : Continuous h) (hg : Continuous g)
    (hp : Injective (h ∘ p)) (hq : Injective (h ∘ q)) (hr : Injective (h ∘ r))
    (hpq : ∀ s t, h (p s) = h (q t) → s = 1 ∧ t = 0)
    (hqr : ∀ s t, h (q s) = h (r t) → s = 1 ∧ t = 0)
    {U V : Set Z} (hU : IsClosed U) (hV : IsClosed V)
    (hu : ∀ t, g (p t) ∈ U) (hv : ∀ t, g (r t) ∈ V) (hne : Disjoint U V) :
    IsEmbedding ((p.trans q).trans r) := by
  have hipq := injective_path_trans p q (fun _ _ he ↦ hp (congrArg h he))
    (fun _ _ he ↦ hq (congrArg h he)) (fun s t he ↦ hpq s t (congrArg h he))
  have hi : Injective ((p.trans q).trans r) := by
    refine injective_path_trans _ _ hipq (fun _ _ he ↦ hr (congrArg h he)) ?_
    intro s t he
    have hm : r t ∈ range (p.trans q) := ⟨s, he⟩
    rw [Path.trans_range] at hm
    rcases hm with ⟨i, hi⟩ | ⟨i, hi⟩
    · exact (disjoint_left.mp hne (hu i) (hi.symm ▸ hv t)).elim
    obtain ⟨_, rfl⟩ := hqr i t (congrArg h hi)
    exact ⟨hipq (he.trans (r.source.trans (p.trans q).target.symm)), rfl⟩
  let M := h '' range q
  have hc : IsClosed M := ((isCompact_range q.continuous).image hh).isClosed
  refine embedding_of_cover ((p.trans q).trans r).continuous hh hi
    (hU.preimage hg)
    (hV.preimage hg) (hc.preimage hh) ?_ ?_ ?_ ?_
    <;> rw [Path.trans_range, Path.trans_range]
  · rintro _ ((⟨t, rfl⟩ | ⟨t, rfl⟩) | ⟨t, rfl⟩)
    · exact Or.inl (Or.inl (hu t))
    · exact Or.inr (mem_image_of_mem h (mem_range_self t))
    exact Or.inl (Or.inr (hv t))
  · refine (injOn_two hp hq hpq).mono ?_
    rintro x ⟨hx | ⟨t, rfl⟩, hg⟩
    · exact hx
    exact (disjoint_left.mp hne hg (hv t)).elim
  · refine (injOn_two hq hr hqr).mono ?_
    rintro x ⟨(⟨t, rfl⟩ | hx) | hx, hg⟩
    · exact (disjoint_left.mp hne (hu t) hg).elim
    · exact Or.inl hx
    exact Or.inr hx
  refine (injOn_two hp hq hpq).mono ?_
  rintro x ⟨hx | hx, z, hz, he⟩
  · exact hx
  have hzx := injOn_two hq hr hqr (Or.inl hz) (Or.inr hx) he
  exact Or.inr (hzx ▸ hz)

end TopologyByExample.DirectionalInterval
