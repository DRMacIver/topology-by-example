/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Connectedness

/-!
# A P-space with the fixed-point property that is not path connected

The space consists of one point `leaf d` for each real number `d`, and two further points `top`
and `bot`. A set `U` is open when it contains all but countably many leaves as soon as it contains
`top`, and contains every leaf as soon as it contains `bot`. Countable unions of countable sets
are countable, so this is a P-space.

Every leaf is isolated, and every leaf lies in every neighbourhood of `bot`; a continuous
self-map therefore sends every leaf to a point in every neighbourhood of the image of `bot`. If
that image is a leaf, the leaf is fixed; if it is `top`, all leaves go to `top`, and `top` is
fixed since its complement is open while all its neighbourhoods contain leaves. A path meets only
countably many leaves, since its preimages of leaves are disjoint open subsets of the unit
interval, so the preimage of `top` is clopen and no path joins `top` to `bot`.

The space and its properties are in the namespace `TopologyByExample.CocountableLeafSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CocountableLeafSpace

/-- The points of the witness: a leaf for each real number, and two further points. -/
inductive Pt : Type
  /-- The isolated point attached to a real number. -/
  | leaf (d : ℝ) : Pt
  /-- The point whose neighbourhoods contain all but countably many leaves. -/
  | top : Pt
  /-- The point whose smallest neighbourhood consists of itself and all leaves. -/
  | bot : Pt

/-- The set of real numbers whose leaves lie outside `U`. -/
def missing (U : Set Pt) : Set ℝ := {d | Pt.leaf d ∉ U}

/-- The openness condition of the witness topology. -/
def IsOpenPt (U : Set Pt) : Prop :=
  (Pt.top ∈ U → (missing U).Countable) ∧ (Pt.bot ∈ U → ∀ d, Pt.leaf d ∈ U)

/-- The topology of the witness. -/
instance : TopologicalSpace Pt where
  IsOpen := IsOpenPt
  isOpen_univ := ⟨fun _ ↦ by simp [missing], fun _ _ ↦ mem_univ _⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun h ↦ ?_, fun h d ↦ ⟨hU.2 h.1 d, hV.2 h.2 d⟩⟩
    refine ((hU.1 h.1).union (hV.1 h.2)).mono fun d hd ↦ ?_
    by_contra hn
    simp only [missing, mem_union, mem_ofPred_eq, not_or, not_not] at hn hd
    exact hd ⟨hn.1, hn.2⟩
  isOpen_sUnion S hS := by
    refine ⟨fun h ↦ ?_, fun h d ↦ ?_⟩
    · obtain ⟨s, hs, hts⟩ := mem_sUnion.1 h
      exact Countable.mono (s₂ := missing s) (fun d hd hds ↦ hd (mem_sUnion_of_mem hds hs))
        ((hS s hs).1 hts)
    · obtain ⟨s, hs, hbs⟩ := mem_sUnion.1 h
      exact mem_sUnion_of_mem ((hS s hs).2 hbs d) hs

/-- Openness in the witness unfolds to its defining condition. -/
theorem isOpen_iff (U : Set Pt) : IsOpen U ↔ IsOpenPt U := Iff.rfl

/-- Leaves are isolated. -/
theorem isOpen_leaf (d : ℝ) : IsOpen ({Pt.leaf d} : Set Pt) :=
  ⟨fun h ↦ by simp at h, fun h ↦ by simp at h⟩

/-- The point `top` is closed. -/
theorem isClosed_top : IsClosed ({Pt.top} : Set Pt) := by
  refine ⟨⟨fun h ↦ by simp at h, fun _ d ↦ by simp⟩⟩

/-- The witness is a P-space. -/
instance : PSpace Pt where
  isOpen_of_isGδ s hs := by
    obtain ⟨T, hTo, hTc, rfl⟩ := hs
    refine ⟨fun h ↦ ?_, fun h d ↦ mem_sInter.2 fun t ht ↦ (hTo t ht).2 (mem_sInter.1 h t ht) d⟩
    refine (hTc.biUnion fun t ht ↦ (hTo t ht).1 (mem_sInter.1 h t ht)).mono fun d hd ↦ ?_
    simp only [missing, mem_sInter, not_forall, mem_ofPred_eq] at hd
    obtain ⟨t, ht, hdt⟩ := hd
    exact mem_biUnion ht hdt

/-- Every neighbourhood of `bot` contains every leaf, so continuous maps send leaves into every
open set containing the image of `bot`. -/
theorem mem_of_continuous {f : Pt → Pt} (hf : Continuous f) {U : Set Pt} (hU : IsOpen U)
    (hb : f Pt.bot ∈ U) (d : ℝ) : f (Pt.leaf d) ∈ U :=
  (hU.preimage hf).2 hb d

/-- The witness has the fixed-point property. -/
instance : FixedPointProperty Pt where
  out f hf := by
    rcases hb : f Pt.bot with e | _ | _
    · refine ⟨Pt.leaf e, ?_⟩
      have := mem_of_continuous hf (isOpen_leaf e) (by simp [hb]) e
      simpa using this
    · refine ⟨Pt.top, ?_⟩
      by_contra hne
      -- every leaf goes to `top`
      have hall : ∀ d, f (Pt.leaf d) = Pt.top := by
        intro d
        rcases hfd : f (Pt.leaf d) with e | _ | _
        · have hU : IsOpen ({y | y ≠ Pt.leaf e ∧ y ≠ Pt.bot} : Set Pt) := by
            refine ⟨fun _ ↦ ?_, fun h ↦ absurd rfl h.2⟩
            refine (countable_singleton e).mono fun d' hd' ↦ ?_
            simp only [missing, ne_eq, mem_ofPred_eq, reduceCtorEq, not_false_eq_true,
              and_true, not_not, Pt.leaf.injEq] at hd'
            exact hd'
          have := mem_of_continuous hf hU (by simp [hb]) d
          simp [hfd] at this
        · rfl
        · have hU : IsOpen ({Pt.bot}ᶜ : Set Pt) := ⟨fun _ ↦ by simp [missing], fun h ↦ by simp at h⟩
          have := mem_of_continuous hf hU (by simp [hb]) d
          simp [hfd] at this
      have hW : IsOpen (f ⁻¹' {Pt.top}ᶜ) := isClosed_top.isOpen_compl.preimage hf
      have hc := hW.1 hne
      refine Cardinal.not_countable_real ?_
      refine hc.mono fun d _ ↦ ?_
      simp [missing, hall d]
    · exact ⟨Pt.bot, hb⟩

/-- A path meets only countably many leaves. -/
theorem countable_leaves_of_path {x y : Pt} (γ : Path x y) :
    {d : ℝ | ∃ t, γ t = Pt.leaf d}.Countable := by
  refine Set.PairwiseDisjoint.countable_of_isOpen (s := fun d ↦ γ ⁻¹' {Pt.leaf d}) ?_
    (fun d _ ↦ (isOpen_leaf d).preimage γ.continuous) (fun d hd ↦ hd)
  intro d _ e _ hde
  refine Set.disjoint_left.2 fun t ht ht' ↦ hde ?_
  simp only [mem_preimage, mem_singleton_iff] at ht ht'
  exact Pt.leaf.inj (ht.symm.trans ht')

/-- No path joins `top` to `bot`. -/
theorem not_joined : ¬ Joined Pt.top Pt.bot := by
  rintro ⟨γ⟩
  set S := {d : ℝ | ∃ t, γ t = Pt.leaf d}
  have hS := countable_leaves_of_path γ
  let U : Set Pt := {y | y = Pt.top ∨ ∃ d ∉ S, y = Pt.leaf d}
  have hU : IsOpen U := by
    refine ⟨fun _ ↦ hS.mono fun d hd ↦ ?_, fun h ↦ ?_⟩
    · by_contra hdS
      exact hd (Or.inr ⟨d, hdS, rfl⟩)
    · simp [U] at h
  have hpre : γ ⁻¹' U = γ ⁻¹' {Pt.top} := by
    ext t
    simp only [mem_preimage, mem_singleton_iff, U, mem_ofPred_eq]
    refine ⟨?_, Or.inl⟩
    rintro (h | ⟨d, hd, h⟩)
    · exact h
    · exact absurd ⟨t, h⟩ hd
  have hcl : IsClopen (γ ⁻¹' {Pt.top}) :=
    ⟨isClosed_top.preimage γ.continuous, hpre ▸ hU.preimage γ.continuous⟩
  rcases isClopen_iff.1 hcl with h | h
  · have : (0 : unitInterval) ∈ γ ⁻¹' {Pt.top} := by simp
    simp [h] at this
  · have : (1 : unitInterval) ∈ γ ⁻¹' {Pt.top} := h ▸ mem_univ _
    simp at this

end TopologyByExample.CocountableLeafSpace
