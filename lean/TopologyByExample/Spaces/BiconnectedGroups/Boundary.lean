/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Crossing
public import TopologyByExample.Spaces.BiconnectedGroups.Minimal
public import TopologyByExample.Spaces.BiconnectedGroups.Parabola
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Perfect

/-!
# A complete metric parameter space on the boundary of a cut

Sweep a family of segments across the cut, varying the transverse parameter and all
other essential coordinates. Take a closed set of boundary points minimal among those
meeting every segment. The parameter projection of each nonempty open part of this
set has nonempty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

/-- The projection onto the other essential coordinates and a transverse parameter. -/
@[expose] def transverse (C : Cut Coordinate (ℝ × ℝ)) (i : Coordinate) (s : ℝ)
    (x : Coordinate → ℝ × ℝ) : ℝ × (↥(C.essential \ {i}) → ℝ × ℝ) :=
  ((x i).1 - s * (x i).2, fun j ↦ x j.val)

/-- Parameterize a sufficiently large part of the boundary of a cut. -/
theorem boundary_chart (C : Cut Coordinate (ℝ × ℝ)) (i : Coordinate) (hi : i ∈ C.essential)
    (hc : C.essential.Countable) :
    ∃ (M : Type) (_ : TopologicalSpace M) (_ : IsCompletelyMetrizableSpace M)
      (_ : Nonempty M) (s : ℝ) (p : M → Coordinate → ℝ × ℝ),
      Continuous p ∧ (∀ x, p x ∉ C.left ∧ p x ∉ C.right) ∧
        ∀ U : Set M, IsOpen U → U.Nonempty →
          (interior ((transverse C i s ∘ p) '' U)).Nonempty := by
  classical
  obtain ⟨s, a, b, V, ho, hv, hcross⟩ := crossing C i hi
  let J := C.essential \ {i}
  have hJ : Countable J := (hc.mono sdiff_subset).to_subtype
  have hV : IsCompletelyMetrizableSpace V := ho.isGδ.isCompletelyMetrizableSpace
  have : CompactSpace ↥(uIcc a b) := isCompact_iff_compactSpace.mp isCompact_uIcc
  have : IsCompletelyMetrizableSpace ↥(uIcc a b) := isClosed_uIcc.isCompletelyMetrizableSpace
  let Z := ↥(uIcc a b) × V
  let g (z : Z) (j : Coordinate) : ℝ × ℝ :=
    if j = i then (z.2.val.1 + s * z.1.val, z.1.val)
    else if hj : j ∈ J then z.2.val.2 ⟨j,hj⟩ else 0
  have hg : Continuous g := by
    apply continuous_pi
    intro j
    by_cases hj : j = i
    · simp only [g, hj, ↓reduceIte]
      unfold Z
      fun_prop
    by_cases h : j ∈ J
    · simp only [g, hj, h, ↓reduceIte]
      exact (continuous_apply (⟨j,h⟩ : J)).comp
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))
    · simp [g, hj, h, continuous_const]
  have gj (z : Z) (j : J) : g z j.val = z.2.val.2 j := by
    have hn : j.val ≠ i := j.prop.2
    simp [g, hn, j.prop]
  let F := g ⁻¹' (C.left ∪ C.right)ᶜ
  have hf : IsClosed F := (C.left_open.union C.right_open).isClosed_compl.preimage hg
  have hs : ∀ v : V, ∃ t, (t,v) ∈ F := by
    intro v
    obtain ⟨t, ht, ht'⟩ := hcross v v.prop
    let z : Z := (⟨t, ht⟩, v)
    have hh := ht' (g z) (by simp [g, z]) (gj z)
    exact ⟨z.1, fun hz ↦ hz.elim hh.1 hh.2⟩
  obtain ⟨M, hcl, hMF, hsur, hproj⟩ := minimal_closed_projection F hf hs
  obtain ⟨v, hv'⟩ := hv
  obtain ⟨t, ht⟩ := hsur ⟨v,hv'⟩
  refine ⟨M, inferInstance, hcl.isCompletelyMetrizableSpace, ⟨⟨_,ht⟩⟩,
    s, g ∘ Subtype.val, hg.comp continuous_subtypeVal, ?_, ?_⟩
  · intro z
    have hz := hMF z.prop
    exact ⟨fun h ↦ hz (.inl h), fun h ↦ hz (.inr h)⟩
  · intro U hU hn
    have hmap : transverse C i s ∘ g ∘ (Subtype.val : M → Z) =
        Subtype.val ∘ (fun z : M ↦ z.val.2) := by
      funext z
      apply Prod.ext
      · simp [transverse, g]
      · funext j
        exact gj z.val j
    rw [hmap, image_comp]
    exact ((hproj U hU hn).image _).mono (ho.isOpenMap_subtypeVal.image_interior_subset _)

private theorem nontrivial_open {α : Type} [TopologicalSpace α] [PerfectSpace α]
    {U : Set α} (hU : (interior U).Nonempty) : U.Nontrivial := by
  obtain ⟨x,hx⟩ := hU
  obtain ⟨y, hy, hne⟩ := preperfect_iff_nhds.mp (PerfectSpace.univ_preperfect (α := α))
    x trivial _ (mem_interior_iff_mem_nhds.mp hx)
  exact ⟨y, hy.1, x, interior_subset hx, hne⟩

variable {M : Type} [TopologicalSpace M] {C : Cut Coordinate (ℝ × ℝ)}
    {i : Coordinate} {s : ℝ} {p : M → Coordinate → ℝ × ℝ}

/-- The transverse parameter varies on every nonempty open subset. -/
theorem range_open_off (hb : ∀ U : Set M, IsOpen U → U.Nonempty →
    (interior ((transverse C i s ∘ p) '' U)).Nonempty)
    (j : C.essential) (hn : j.val ≠ i) (U : Set M) (ho : IsOpen U) (hu : U.Nonempty) :
    (interior ((fun z ↦ p z j.val) '' U)).Nonempty := by
  let k : ↥(C.essential \ {i}) := ⟨j.val,j.prop,hn⟩
  have hmap : IsOpenMap (fun z : ℝ × (↥(C.essential \ {i}) → ℝ × ℝ) ↦ z.2 k) :=
    (isOpenMap_eval k).comp isOpenMap_snd
  have h := ((hb U ho hu).image _).mono (hmap.image_interior_subset _)
  rw [← image_comp] at h
  exact h

/-- Every essential coordinate takes at least two values on each nonempty open part. -/
theorem range_nontrivial (hb : ∀ U : Set M, IsOpen U → U.Nonempty →
    (interior ((transverse C i s ∘ p) '' U)).Nonempty)
    (j : C.essential) (U : Set M) (ho : IsOpen U) (hu : U.Nonempty) :
    ((fun z ↦ p z j.val) '' U).Nontrivial := by
  by_cases h : j.val = i
  · have h' := ((hb U ho hu).image _).mono (isOpenMap_fst.image_interior_subset _)
    obtain ⟨_, ⟨_, ⟨x,hx,rfl⟩,rfl⟩, _, ⟨_, ⟨y,hy,rfl⟩,rfl⟩, hne⟩ := nontrivial_open h'
    refine ⟨_, ⟨x,hx,rfl⟩, _, ⟨y,hy,rfl⟩, fun he ↦ hne ?_⟩
    change p x j.val = p y j.val at he
    rw [h] at he
    simp only [comp_apply, transverse, he]
  · exact nontrivial_open (range_open_off hb j h U ho hu)

/-- The variation of an essential coordinate rules out isolated points. -/
theorem perfect_chart (hi : i ∈ C.essential) (hb : ∀ U : Set M, IsOpen U → U.Nonempty →
    (interior ((transverse C i s ∘ p) '' U)).Nonempty) : PerfectSpace M := by
  refine ⟨preperfect_iff_nhds.mpr ?_⟩
  intro x _ V hv
  obtain ⟨U,hUV,ho,hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨_, ⟨y,hy,rfl⟩,hne⟩ :=
    (range_nontrivial hb ⟨i,hi⟩ U ho ⟨x,hx⟩).exists_ne (p x i)
  exact ⟨y, ⟨hUV hy,trivial⟩, fun he ↦ hne (by rw [he])⟩

end TopologyByExample.BiconnectedGroups
