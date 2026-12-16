/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Homotopy.Contractible

/-!
# A contractible space that is neither arc connected nor pseudocompact

The space is the real line with one extra isolated point `p` that lies in every neighbourhood of
`0`. We realise it as the subspace of `ℝ × Prop` (with the Sierpiński topology on `Prop`) of the
pairs `(x, s)` with `s → x = 0`: the point `p` is `(0, True)`.

* Shrinking the real coordinate to `0` and switching the Sierpiński coordinate off at time `1`
  contracts the space, so it is simply connected.
* The projection to the real line is an unbounded continuous function.
* A path ending at the isolated point `p` stays at `p` on a neighbourhood of its endpoint, so no
  injective path joins `(1, False)` to `p`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.RealLineIsolatedPointAtZero

/-- The real line with an extra isolated point in every neighbourhood of `0`, as a subspace of
`ℝ × Prop`. -/
abbrev Space : Type := {q : ℝ × Prop // q.2 → q.1 = 0}

/-- The extra isolated point. -/
def extraPoint : Space := ⟨(0, True), fun _ ↦ rfl⟩

/-- A point of the real line, viewed in `Space`. -/
def realPoint (x : ℝ) : Space := ⟨(x, False), fun h ↦ h.elim⟩

/-- The contraction of `Space` to `realPoint 0`. -/
def contraction : ContinuousMap.Homotopy (ContinuousMap.id Space)
    (ContinuousMap.const Space (realPoint 0)) where
  toFun p := ⟨((1 - (p.1 : ℝ)) * p.2.val.1, p.2.val.2 ∧ (p.1 : ℝ) < 1), fun h ↦ by
    simp [p.2.property h.1]⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _
    · fun_prop
    · have h : IsOpen ({x : I × Space | x.2.val.2} ∩ {x | (x.1 : ℝ) < 1}) :=
        (continuous_Prop.1 (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))).inter
          (isOpen_lt (continuous_subtypeVal.comp continuous_fst) continuous_const)
      exact continuous_Prop.2 h
  map_zero_left q := by
    apply Subtype.ext
    simp
  map_one_left q := by
    apply Subtype.ext
    simp [realPoint]

/-- `Space` is contractible. -/
theorem contractibleSpace : ContractibleSpace Space :=
  (contractible_iff_id_nullhomotopic Space).2 ⟨realPoint 0, ⟨contraction⟩⟩

/-- The extra point is isolated. -/
theorem isOpen_singleton_extraPoint : IsOpen ({extraPoint} : Set Space) := by
  have h : ({extraPoint} : Set Space) = Subtype.val ⁻¹' (univ ×ˢ {True}) := by
    ext q
    constructor
    · rintro rfl
      simp [extraPoint]
    · intro hq
      have h2 : q.val.2 := by simpa using hq
      exact Subtype.ext (Prod.ext (q.property h2) (by simpa [extraPoint] using h2))
  rw [h]
  exact (isOpen_univ.prod isOpen_singleton_true).preimage continuous_subtypeVal

/-- `Space` is not injectively path connected. -/
theorem not_injectivelyPathConnectedSpace : ¬ InjectivelyPathConnectedSpace Space := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_injective_path (realPoint 1) extraPoint (by
    intro h
    have := congrArg (fun q : Space ↦ q.val.1) h
    simp [realPoint, extraPoint] at this)
  have hpre : (p : I → Space) ⁻¹' {extraPoint} = {1} := by
    ext t
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · intro ht
      exact hp (ht.trans p.target.symm)
    · rintro rfl
      exact p.target
  have hclopen : IsClopen ({1} : Set I) :=
    ⟨isClosed_singleton, hpre ▸ isOpen_singleton_extraPoint.preimage p.continuous⟩
  rcases isClopen_iff.1 hclopen with h1 | h1
  · exact (singleton_nonempty (1 : I)).ne_empty h1
  · have h0 : (0 : I) ∈ ({1} : Set I) := h1 ▸ mem_univ _
    exact zero_ne_one (mem_singleton_iff.1 h0)

/-- `Space` is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace Space := by
  intro h
  let f : C(Space, ℝ) := ⟨fun q ↦ q.val.1, continuous_fst.comp continuous_subtypeVal⟩
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range f).1
  have := hb ⟨realPoint (b + 1), rfl⟩
  simp [f, realPoint] at this
  linarith

end TopologyByExample.RealLineIsolatedPointAtZero
