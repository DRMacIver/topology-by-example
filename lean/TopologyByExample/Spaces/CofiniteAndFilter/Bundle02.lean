/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.InductiveDimension.Functions
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.CofiniteAndFilter.Bundle02`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CocountableBlockSpace
section _Consolidated_001

/-!
# A σ-compact P-space that is not weakly locally compact

The space `TopologyByExample.CocountableBlockSpace`.

The points are a special point `p`, roots `rₙ` (`n : ℕ`) and points `xₙ,ₜ` (`n : ℕ`, `t : ℝ`). A
set `U` is open when it contains the whole block `{xₙ,ₜ : t ∈ ℝ}` of every root `rₙ ∈ U`, and,
if `p ∈ U`, misses only countably many points `xₙ,ₜ`.

* Countable intersections of open sets are open, so this is a P-space.
* Every open set containing `rₙ` contains `{rₙ} ∪ {xₙ,ₜ}`, so that set is compact; together with
  `{p}` these countably many compact sets cover the space.
* `p` has no compact neighbourhood. If `p ∈ O ⊆ K` with `O` open, pick `xₘ,ₜₘ ∈ O` for every `m`
  (`O` misses only countably many points). The open sets
  `W_N = X \ {rₘ, xₘ,ₜₘ : m ≥ N}` increase and cover `X`, but no `W_N` contains `K`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The points of the space: a special point, the roots, and the block points. -/
inductive CocountableBlockSpace : Type
  /-- The special point, whose neighbourhoods are cocountable on block points. -/
  | p : CocountableBlockSpace
  /-- The root of the `n`th block. -/
  | root (n : ℕ) : CocountableBlockSpace
  /-- The `t`th point of the `n`th block. -/
  | pt (n : ℕ) (t : ℝ) : CocountableBlockSpace

namespace CocountableBlockSpace

/-- The block-point indices omitted by a set. -/
def missing (U : Set CocountableBlockSpace) : Set (ℕ × ℝ) := {x | pt x.1 x.2 ∉ U}

/-- Open sets contain the blocks of their roots, and are cocountable on block points if they
contain `p`. -/
instance instTopologicalSpace : TopologicalSpace CocountableBlockSpace where
  IsOpen U := (∀ n, root n ∈ U → ∀ t, pt n t ∈ U) ∧ (p ∈ U → (missing U).Countable)
  isOpen_univ := ⟨fun _ _ _ ↦ mem_univ _, fun _ ↦ by simp [missing]⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n h t ↦ ⟨hU.1 n h.1 t, hV.1 n h.2 t⟩, fun h ↦ ?_⟩
    refine ((hU.2 h.1).union (hV.2 h.2)).mono fun x hx ↦ ?_
    by_contra hc
    simp only [missing, mem_union, mem_ofPred_eq, not_or, not_not] at hc
    exact hx ⟨hc.1, hc.2⟩
  isOpen_sUnion S hS := by
    refine ⟨fun n h t ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨U, hUS, hU⟩ := h
      exact ⟨U, hUS, (hS U hUS).1 n hU t⟩
    · obtain ⟨U, hUS, hU⟩ := h
      refine ((hS U hUS).2 hU).mono fun x hx ↦ ?_
      intro hxU
      exact hx ⟨U, hUS, hxU⟩

theorem isOpen_iff {U : Set CocountableBlockSpace} :
    IsOpen U ↔ (∀ n, root n ∈ U → ∀ t, pt n t ∈ U) ∧ (p ∈ U → (missing U).Countable) :=
  Iff.rfl

theorem pSpace : TopologyByExample.PSpace CocountableBlockSpace := by
  refine ⟨fun s ⟨T, hTo, hTc, hsT⟩ ↦ ?_⟩
  subst hsT
  refine ⟨fun n h t U hU ↦ (hTo U hU).1 n (h U hU) t, fun h ↦ ?_⟩
  refine (hTc.biUnion fun U hU ↦ (hTo U hU).2 (h U hU)).mono fun x hx ↦ ?_
  simp only [missing, mem_sInter, mem_ofPred_eq, not_forall] at hx
  obtain ⟨U, hU, hxU⟩ := hx
  exact mem_biUnion hU hxU

/-- A set containing a point `a` and contained in every open set containing `a` is compact. -/
theorem isCompact_of_subset_open {K : Set CocountableBlockSpace} {a : CocountableBlockSpace}
    (ha : a ∈ K)
    (h : ∀ U, IsOpen U → a ∈ U → K ⊆ U) : IsCompact K :=
  isCompact_of_finite_subcover fun U hU hcov ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ha)
    exact ⟨{i}, by simpa using h _ (hU i) hi⟩

/-- The `n`th block with its root. -/
def block (n : ℕ) : Set CocountableBlockSpace := insert (root n) (range (pt n))

theorem isCompact_block (n : ℕ) : IsCompact (block n) := by
  refine isCompact_of_subset_open (mem_insert _ _) fun U hU hn ↦ ?_
  rintro _ (rfl | ⟨t, rfl⟩)
  · exact hn
  · exact hU.1 n hn t

instance : SigmaCompactSpace CocountableBlockSpace := by
  refine ⟨⟨fun k ↦ Nat.casesOn k {p} block, fun k ↦ ?_, eq_univ_of_forall fun x ↦ ?_⟩⟩
  · cases k with
    | zero => exact isCompact_singleton
    | succ n => exact isCompact_block n
  · rcases x with _ | n | ⟨n, t⟩
    · exact mem_iUnion.mpr ⟨0, rfl⟩
    · exact mem_iUnion.mpr ⟨n + 1, mem_insert _ _⟩
    · exact mem_iUnion.mpr ⟨n + 1, mem_insert_of_mem _ ⟨t, rfl⟩⟩

theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace CocountableBlockSpace := by
  intro h
  obtain ⟨K, hK, hKp⟩ := h.exists_compact_mem_nhds p
  obtain ⟨O, hOK, hO, hpO⟩ := mem_nhds_iff.mp hKp
  have hC := hO.2 hpO
  have hr : ∀ m : ℕ, ∃ t : ℝ, pt m t ∈ O := by
    intro m
    by_contra hcon
    push Not at hcon
    exact Cardinal.not_countable_real
      ((hC.preimage (Prod.mk_right_injective m)).mono fun t _ ↦ hcon t)
  choose r hr using hr
  let W : ℕ → Set CocountableBlockSpace := fun N ↦ {x | ∀ m ≥ N, x ≠ root m ∧ x ≠ pt m (r m)}
  have hWo : ∀ N, IsOpen (W N) := by
    intro N
    refine ⟨fun n hn t m hm ↦ ⟨by simp, ?_⟩, fun _ ↦ ?_⟩
    · have : n ≠ m := fun h ↦ (hn m hm).1 (by rw [h])
      simp [this]
    · refine (countable_range fun m ↦ (m, r m)).mono fun x hx ↦ ?_
      simp only [missing, W, mem_ofPred_eq, not_forall, not_and_or, not_not] at hx
      obtain ⟨m, -, hm | hm⟩ := hx
      · exact absurd hm (by simp)
      · simp only [pt.injEq] at hm
        exact ⟨m, Prod.ext hm.1.symm hm.2.symm⟩
  have hcov : K ⊆ ⋃ N, W N := by
    intro x _
    refine mem_iUnion.mpr ?_
    rcases x with _ | n | ⟨n, t⟩
    · exact ⟨0, fun m _ ↦ ⟨by simp, by simp⟩⟩
    · exact ⟨n + 1, fun m hm ↦ ⟨by simp; omega, by simp⟩⟩
    · exact ⟨n + 1, fun m hm ↦ ⟨by simp, by simp; omega⟩⟩
  have hdir : Directed (· ⊆ ·) W := Monotone.directed_le fun a b hab x hx m hm ↦ hx m (hab.trans hm)
  obtain ⟨N, hN⟩ := hK.elim_directed_cover W hWo hcov hdir
  exact (hN (hOK (hr N)) N le_rfl).2 rfl

end CocountableBlockSpace

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CocountableLeafSpace
section _Consolidated_002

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

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CofiniteChains
section _Consolidated_003

/-!
# Locally finite `ℤ`-chains of cofinite spaces

Given an infinite type `α`, `TopologyByExample.CofiniteChain α` is the `ℤ`-indexed chain of
cofinite copies of `α` glued end-to-end: points are either gluing vertices `glue n` (`n : ℤ`) or
link interior points `link n a` (`n : ℤ`, `a : α`). A subset `U` is open iff whenever `link n a ∈ U`
the set of `b : α` with `link n b ∉ U` is finite, and whenever `glue n ∈ U` both links `n - 1` and
`n` omit only finitely many interior points from `U`.

For every infinite `α`, `CofiniteChain α` is T₁, not Hausdorff, not compact, paracompact (every
open cover has a locally finite open refinement supported on individual links and glue-point stars),
connected, strongly connected, locally connected, and not biconnected.

* `TopologyByExample.CofiniteNatChain := CofiniteChain ℕ` is countable, hence totally path
  disconnected by Sierpiński's theorem.
* `TopologyByExample.CofiniteRealChain := CofiniteChain ℝ` is arc connected and locally arc
  connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

/-- The `ℤ`-chain of cofinite spaces over `α`: link `n` consists of `glue n`, `glue (n + 1)`, and
`link n a` for `a : α`. -/
inductive CofiniteChain (α : Type*) : Type _ where
  /-- The gluing point between link `n - 1` and link `n`. -/
  | glue (n : ℤ)
  /-- An interior point of link `n`. -/
  | link (n : ℤ) (a : α)

namespace CofiniteChain

section General

variable {α : Type*}

/-- Topology on `CofiniteChain α`: open sets omit only finitely many interior points of any link
they meet. -/
instance instTopologicalSpace : TopologicalSpace (CofiniteChain α) where
  IsOpen U :=
    (∀ n : ℤ, glue n ∈ U →
      {a : α | link (n - 1) a ∉ U}.Finite ∧ {a : α | link n a ∉ U}.Finite) ∧
    (∀ n : ℤ, ∀ a : α, link n a ∈ U → {b : α | link n b ∉ U}.Finite)
  isOpen_univ := ⟨fun _ _ ↦ ⟨by simp, by simp⟩, fun _ _ _ ↦ by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun n hn ↦ ⟨?_, ?_⟩, fun n a ha ↦ ?_⟩
    · have hsub : {a : α | link (n - 1) a ∉ U₁ ∩ U₂} ⊆
          {a : α | link (n - 1) a ∉ U₁} ∪ {a : α | link (n - 1) a ∉ U₂} := fun a ha ↦
        or_iff_not_imp_left.mpr fun h1 h2 ↦ ha ⟨not_not.mp h1, h2⟩
      exact ((h₁.1 n hn.1).1.union (h₂.1 n hn.2).1).subset hsub
    · have hsub : {a : α | link n a ∉ U₁ ∩ U₂} ⊆
          {a : α | link n a ∉ U₁} ∪ {a : α | link n a ∉ U₂} := fun a ha ↦
        or_iff_not_imp_left.mpr fun h1 h2 ↦ ha ⟨not_not.mp h1, h2⟩
      exact ((h₁.1 n hn.1).2.union (h₂.1 n hn.2).2).subset hsub
    · have hsub : {b : α | link n b ∉ U₁ ∩ U₂} ⊆
          {b : α | link n b ∉ U₁} ∪ {b : α | link n b ∉ U₂} := fun b hb ↦
        or_iff_not_imp_left.mpr fun h1 h2 ↦ hb ⟨not_not.mp h1, h2⟩
      exact ((h₁.2 n a ha.1).union (h₂.2 n a ha.2)).subset hsub
  isOpen_sUnion S hS := by
    refine ⟨fun n ⟨U, hUS, hnU⟩ ↦ ⟨?_, ?_⟩, fun n a ⟨U, hUS, haU⟩ ↦ ?_⟩
    · exact ((hS U hUS).1 n hnU).1.subset fun b hb hbU ↦ hb ⟨U, hUS, hbU⟩
    · exact ((hS U hUS).1 n hnU).2.subset fun b hb hbU ↦ hb ⟨U, hUS, hbU⟩
    · exact ((hS U hUS).2 n a haU).subset fun b hb hbU ↦ hb ⟨U, hUS, hbU⟩

/-- Open sets in `CofiniteChain α`. -/
theorem isOpen_iff {U : Set (CofiniteChain α)} :
    IsOpen U ↔
      (∀ n : ℤ, glue n ∈ U →
        {a : α | link (n - 1) a ∉ U}.Finite ∧ {a : α | link n a ∉ U}.Finite) ∧
      (∀ n : ℤ, ∀ a : α, link n a ∈ U → {b : α | link n b ∉ U}.Finite) :=
  Iff.rfl

instance : Nonempty (CofiniteChain α) := ⟨glue 0⟩

instance : Nontrivial (CofiniteChain α) :=
  ⟨⟨glue 0, glue 1, fun h ↦ by cases h⟩⟩

/-- Every `CofiniteChain α` is T₁. -/
instance t1Space : T1Space (CofiniteChain α) := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | glue m =>
    refine ⟨fun n _ ↦ ⟨?_, ?_⟩, fun n a _ ↦ ?_⟩
    · simp only [mem_compl_iff, mem_singleton_iff, not_not, reduceCtorEq, ofPred_false,
        finite_empty]
    · simp only [mem_compl_iff, mem_singleton_iff, not_not, reduceCtorEq, ofPred_false,
        finite_empty]
    · simp only [mem_compl_iff, mem_singleton_iff, not_not, reduceCtorEq, ofPred_false,
        finite_empty]
  | link m c =>
    have hfin (k : ℤ) : {a : α | link k a ∉ ({link m c}ᶜ : Set (CofiniteChain α))}.Finite := by
      refine (finite_singleton c).subset ?_
      intro a ha
      simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not, link.injEq] at ha
      exact ha.2
    exact ⟨fun n _ ↦ ⟨hfin (n - 1), hfin n⟩, fun n _ _ ↦ hfin n⟩

/-- The open star of `glue n`: `glue n` together with all interior points of links `n - 1` and
`n`. -/
def glueStar (n : ℤ) : Set (CofiniteChain α) :=
  {x | x = glue n ∨ ∃ a : α, x = link (n - 1) a ∨ x = link n a}

/-- The open star `glueStar n` is open. -/
theorem isOpen_glueStar (n : ℤ) : IsOpen (glueStar (α := α) n) := by
  refine ⟨fun m hm ↦ ?_, fun m a hm ↦ ?_⟩
  · have hmn : m = n := by
      rcases hm with h | ⟨_, h | h⟩
      · exact glue.inj h
      · cases h
      · cases h
    subst hmn
    exact ⟨finite_empty.subset fun b hb ↦ (hb (Or.inr ⟨b, Or.inl rfl⟩)).elim,
      finite_empty.subset fun b hb ↦ (hb (Or.inr ⟨b, Or.inr rfl⟩)).elim⟩
  · rcases hm with h | ⟨_, h | h⟩
    · cases h
    · have hmn : m = n - 1 := (link.inj h).1
      subst hmn
      exact finite_empty.subset fun b hb ↦ (hb (Or.inr ⟨b, Or.inl rfl⟩)).elim
    · have hmn : m = n := (link.inj h).1
      subst hmn
      exact finite_empty.subset fun b hb ↦ (hb (Or.inr ⟨b, Or.inr rfl⟩)).elim

/-- The open interior of link `n`: `{link n a | a : α}`. -/
def linkInterior (n : ℤ) : Set (CofiniteChain α) :=
  {x | ∃ a : α, x = link n a}

/-- The link interior `linkInterior n` is open. -/
theorem isOpen_linkInterior (n : ℤ) : IsOpen (linkInterior (α := α) n) := by
  refine ⟨fun m hm ↦ ?_, fun m a hm ↦ ?_⟩
  · rcases hm with ⟨_, h⟩; cases h
  · rcases hm with ⟨_, h⟩
    have hmn : m = n := (link.inj h).1
    subst hmn
    exact finite_empty.subset fun b hb ↦ (hb ⟨b, rfl⟩).elim

/-- `CofiniteChain α` is not compact: `{glueStar n | n : ℤ}` has no finite subcover. -/
theorem not_compactSpace : ¬CompactSpace (CofiniteChain α) := by
  intro hc
  have hcov : (univ : Set (CofiniteChain α)) ⊆ ⋃ n : ℤ, glueStar (α := α) n := fun x _ ↦ by
    cases x with
    | glue n => exact mem_iUnion.mpr ⟨n, Or.inl rfl⟩
    | link n a => exact mem_iUnion.mpr ⟨n, Or.inr ⟨a, Or.inr rfl⟩⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (glueStar (α := α)) isOpen_glueStar hcov
  let M : ℕ := s.sup Int.natAbs
  let m : ℤ := (M : ℤ) + 1
  have hm_not : m ∉ s := fun hms ↦ by
    have hle : Int.natAbs m ≤ M := Finset.le_sup (f := Int.natAbs) hms
    have habs : (Int.natAbs m : ℤ) = m := Int.natAbs_of_nonneg (by omega)
    omega
  obtain ⟨n, hns, hmn⟩ := mem_iUnion₂.mp (hs (mem_univ (glue m)))
  rcases hmn with h | ⟨_, h | h⟩
  · exact hm_not (glue.inj h ▸ hns)
  · cases h
  · cases h

/-- `CofiniteChain α` is paracompact. -/
instance paracompactSpace : ParacompactSpace (CofiniteChain α) := by
  classical
  refine paracompactSpace_iff_sets.mpr fun 𝒰 h𝒰o h𝒰cov ↦ ?_
  have hpick_glue : ∀ n : ℤ, ∃ U ∈ 𝒰, glue n ∈ U :=
    fun n ↦ mem_sUnion.mp (h𝒰cov ▸ mem_univ (glue n))
  choose U_glue hU_glue_mem hU_glue_in using hpick_glue
  let W : ℤ → Set (CofiniteChain α) := fun n ↦ U_glue n ∩ glueStar n
  have hWo (n : ℤ) : IsOpen (W n) := (h𝒰o _ (hU_glue_mem n)).inter (isOpen_glueStar n)
  let miss (n : ℤ) : Set α := {a : α | link n a ∉ W n}
  have hmiss_fin (n : ℤ) : (miss n).Finite := by
    refine ((h𝒰o _ (hU_glue_mem n)).1 n (hU_glue_in n)).2.subset ?_
    intro a ha haU
    exact ha ⟨haU, Or.inr ⟨a, Or.inr rfl⟩⟩
  have hpick_link : ∀ n : ℤ, ∀ a : α, ∃ U ∈ 𝒰, link n a ∈ U :=
    fun n a ↦ mem_sUnion.mp (h𝒰cov ▸ mem_univ (link n a))
  choose U_in hU_in_mem hU_in_pt using hpick_link
  let V : ℤ → α → Set (CofiniteChain α) := fun n a ↦ U_in n a ∩ linkInterior n
  have hVo (n : ℤ) (a : α) : IsOpen (V n a) :=
    (h𝒰o _ (hU_in_mem n a)).inter (isOpen_linkInterior n)
  let 𝒱₁ : Set (Set (CofiniteChain α)) := range W
  let 𝒱₂ : Set (Set (CofiniteChain α)) :=
    {S | ∃ n : ℤ, ∃ a ∈ miss n, S = V n a}
  refine ⟨𝒱₁ ∪ 𝒱₂, ?_, ?_, ?_, ?_⟩
  · rintro S (⟨n, rfl⟩ | ⟨n, a, -, rfl⟩)
    · exact hWo n
    · exact hVo n a
  · apply eq_univ_of_forall
    intro x
    cases x with
    | glue n =>
      exact mem_sUnion.mpr ⟨W n, Or.inl ⟨n, rfl⟩, hU_glue_in n, Or.inl rfl⟩
    | link n a =>
      by_cases ha : link n a ∈ W n
      · exact mem_sUnion.mpr ⟨W n, Or.inl ⟨n, rfl⟩, ha⟩
      · exact mem_sUnion.mpr ⟨V n a, Or.inr ⟨n, a, ha, rfl⟩, hU_in_pt n a, a, rfl⟩
  · intro x
    cases x with
    | glue m =>
      refine ⟨glueStar m, (isOpen_glueStar m).mem_nhds (Or.inl rfl), ?_⟩
      have hsub1 : {S : ↥(𝒱₁ ∪ 𝒱₂) | S.val ∈ 𝒱₁ ∧ (S.val ∩ glueStar m).Nonempty}.Finite := by
        have hsub : Subtype.val '' {S : ↥(𝒱₁ ∪ 𝒱₂) | S.val ∈ 𝒱₁ ∧ (S.val ∩ glueStar m).Nonempty} ⊆
            W '' ({m - 1, m, m + 1} : Set ℤ) := by
          rintro _ ⟨⟨S, -⟩, ⟨⟨n, rfl⟩, y, ⟨-, hyW⟩, hyG⟩, rfl⟩
          refine ⟨n, ?_, rfl⟩
          cases y with
          | glue k =>
            have hkn : k = n := by
              rcases hyW with h | ⟨_, h | h⟩
              · exact glue.inj h
              · cases h
              · cases h
            have hkm : k = m := by
              rcases hyG with h | ⟨_, h | h⟩
              · exact glue.inj h
              · cases h
              · cases h
            subst hkn; subst hkm; exact Or.inr (Or.inl rfl)
          | link k c =>
            have hkn : k = n - 1 ∨ k = n := by
              rcases hyW with h | ⟨_, h | h⟩
              · cases h
              · exact Or.inl (link.inj h).1
              · exact Or.inr (link.inj h).1
            have hkm : k = m - 1 ∨ k = m := by
              rcases hyG with h | ⟨_, h | h⟩
              · cases h
              · exact Or.inl (link.inj h).1
              · exact Or.inr (link.inj h).1
            rcases hkn with rfl | rfl <;> rcases hkm with h | h
            · exact Or.inr (Or.inl (show n = m by omega))
            · exact Or.inr (Or.inr (show n = m + 1 by omega))
            · exact Or.inl h
            · exact Or.inr (Or.inl h)
        exact Finite.of_finite_image (((finite_singleton _).union
          ((finite_singleton _).union (finite_singleton _))).image W |>.subset hsub)
          Subtype.val_injective.injOn
      have hsub2 : {S : ↥(𝒱₁ ∪ 𝒱₂) | S.val ∈ 𝒱₂ ∧ (S.val ∩ glueStar m).Nonempty}.Finite := by
        have hsub : Subtype.val '' {S : ↥(𝒱₁ ∪ 𝒱₂) | S.val ∈ 𝒱₂ ∧ (S.val ∩ glueStar m).Nonempty} ⊆
            (V (m - 1) '' miss (m - 1)) ∪ (V m '' miss m) := by
          rintro _ ⟨⟨S, -⟩, ⟨⟨n, a, ham, rfl⟩, y, ⟨-, hyV⟩, hyG⟩, rfl⟩
          obtain ⟨c, rfl⟩ := hyV
          rcases hyG with h | ⟨_, h | h⟩
          · cases h
          · have hnm : n = m - 1 := (link.inj h).1
            subst hnm
            exact Or.inl ⟨a, ham, rfl⟩
          · have hnm : n = m := (link.inj h).1
            subst hnm
            exact Or.inr ⟨a, ham, rfl⟩
        exact Finite.of_finite_image
          ((((hmiss_fin (m - 1)).image (V (m - 1))).union
            ((hmiss_fin m).image (V m))).subset hsub)
          Subtype.val_injective.injOn
      refine (hsub1.union hsub2).subset ?_
      rintro ⟨S, hS⟩ hne
      rcases hS with h1 | h2
      · exact Or.inl ⟨h1, hne⟩
      · exact Or.inr ⟨h2, hne⟩
    | link m a₀ =>
      refine ⟨linkInterior m, (isOpen_linkInterior m).mem_nhds ⟨a₀, rfl⟩, ?_⟩
      have hsub1 : {S : ↥(𝒱₁ ∪ 𝒱₂) | S.val ∈ 𝒱₁ ∧ (S.val ∩ linkInterior m).Nonempty}.Finite := by
        have hsub :
            Subtype.val '' {S : ↥(𝒱₁ ∪ 𝒱₂) | S.val ∈ 𝒱₁ ∧ (S.val ∩ linkInterior m).Nonempty} ⊆
            W '' ({m, m + 1} : Set ℤ) := by
          rintro _ ⟨⟨S, -⟩, ⟨⟨n, rfl⟩, y, ⟨-, hyW⟩, c, rfl⟩, rfl⟩
          refine ⟨n, ?_, rfl⟩
          rcases hyW with h | ⟨_, h | h⟩
          · cases h
          · have hm : m = n - 1 := (link.inj h).1
            exact Or.inr (show n = m + 1 by omega)
          · have hm : m = n := (link.inj h).1
            exact Or.inl hm.symm
        exact Finite.of_finite_image
          ((((finite_singleton _).union (finite_singleton _)).image W).subset hsub)
          Subtype.val_injective.injOn
      have hsub2 : {S : ↥(𝒱₁ ∪ 𝒱₂) | S.val ∈ 𝒱₂ ∧ (S.val ∩ linkInterior m).Nonempty}.Finite := by
        have hsub :
            Subtype.val '' {S : ↥(𝒱₁ ∪ 𝒱₂) | S.val ∈ 𝒱₂ ∧ (S.val ∩ linkInterior m).Nonempty} ⊆
            V m '' miss m := by
          rintro _ ⟨⟨S, -⟩, ⟨⟨n, a, ham, rfl⟩, y, ⟨-, b, rfl⟩, c, hc⟩, rfl⟩
          have hnm : n = m := (link.inj hc).1
          subst hnm
          exact ⟨a, ham, rfl⟩
        exact Finite.of_finite_image (((hmiss_fin m).image (V m)).subset hsub)
          Subtype.val_injective.injOn
      refine (hsub1.union hsub2).subset ?_
      rintro ⟨S, hS⟩ hne
      rcases hS with h1 | h2
      · exact Or.inl ⟨h1, hne⟩
      · exact Or.inr ⟨h2, hne⟩
  · rintro S (⟨n, rfl⟩ | ⟨n, a, -, rfl⟩)
    · exact ⟨U_glue n, hU_glue_mem n, inter_subset_left⟩
    · exact ⟨U_in n a, hU_in_mem n a, inter_subset_left⟩

section InfiniteAlpha

variable [Infinite α]

/-- Two nonempty open sets meeting the same link `n` intersect inside `linkInterior n`. -/
theorem inter_linkInterior_nonempty {n : ℤ} {U V : Set (CofiniteChain α)}
    (hU : {a : α | link n a ∉ U}.Finite) (hV : {a : α | link n a ∉ V}.Finite) :
    ∃ a : α, link n a ∈ U ∧ link n a ∈ V := by
  obtain ⟨a, ha⟩ := (hU.union hV).exists_notMem
  refine ⟨a, ?_, ?_⟩
  · by_contra h; exact ha (Or.inl h)
  · by_contra h; exact ha (Or.inr h)

/-- `CofiniteChain α` is not Hausdorff when `α` is infinite. -/
theorem not_t2Space : ¬T2Space (CofiniteChain α) := by
  intro h
  obtain ⟨a, b, hab⟩ := (inferInstance : Nontrivial α).exists_pair_ne
  obtain ⟨U, V, hUo, hVo, haU, hbV, hdisj⟩ :=
    t2_separation (show link (0 : ℤ) a ≠ link 0 b from fun he ↦ hab (link.inj he).2)
  obtain ⟨c, hcU, hcV⟩ := inter_linkInterior_nonempty (hUo.2 0 a haU) (hVo.2 0 b hbV)
  exact Set.disjoint_left.mp hdisj hcU hcV

/-- Any continuous map from `CofiniteChain α` to a Hausdorff space is constant on each link. -/
private theorem eq_on_link {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    {f : CofiniteChain α → Y} (hf : Continuous f) (n : ℤ) :
    (∀ a : α, f (link n a) = f (glue n)) ∧ f (glue (n + 1)) = f (glue n) := by
  have hsep : ∀ x y : CofiniteChain α,
      (∀ U : Set (CofiniteChain α), IsOpen U → x ∈ U → {a : α | link n a ∉ U}.Finite) →
      (∀ V : Set (CofiniteChain α), IsOpen V → y ∈ V → {a : α | link n a ∉ V}.Finite) →
      f x = f y := by
    intro x y hx hy
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hfx, hfy, hdisj⟩ := t2_separation hne
    obtain ⟨c, hcU, hcV⟩ :=
      inter_linkInterior_nonempty (hx _ (hUo.preimage hf) hfx) (hy _ (hVo.preimage hf) hfy)
    exact Set.disjoint_left.mp hdisj hcU hcV
  refine ⟨fun a ↦ hsep (link n a) (glue n) (fun U hU h ↦ hU.2 n a h) (fun V hV h ↦ (hV.1 n h).2),
    hsep (glue (n + 1)) (glue n)
      (fun U hU h ↦ by simpa using (hU.1 (n + 1) h).1)
      (fun V hV h ↦ (hV.1 n h).2)⟩

/-- `CofiniteChain α` is strongly connected when `α` is infinite. -/
instance stronglyConnectedSpace : StronglyConnectedSpace (CofiniteChain α) := by
  refine ⟨fun f x y ↦ ?_⟩
  have hglue : ∀ n : ℤ, f (glue n) = f (glue 0) := by
    intro n
    induction n using Int.induction_on with
    | zero => rfl
    | succ k ih => exact (eq_on_link f.continuous (k : ℤ)).2.trans ih
    | pred k ih =>
      have hstep := (eq_on_link f.continuous (-↑k - 1)).2
      rw [show (-↑k - 1 : ℤ) + 1 = -↑k by ring] at hstep
      exact hstep.symm.trans ih
  have hall : ∀ z : CofiniteChain α, f z = f (glue 0) := by
    intro z
    cases z with
    | glue n => exact hglue n
    | link n a => exact ((eq_on_link f.continuous n).1 a).trans (hglue n)
  exact (hall x).trans (hall y).symm

/-- `CofiniteChain α` is connected when `α` is infinite. -/
instance connectedSpace : ConnectedSpace (CofiniteChain α) := by
  have hpc : PreconnectedSpace (CofiniteChain α) := by
    refine preconnectedSpace_iff_clopen.mpr fun U hcl ↦ ?_
    classical
    let f : CofiniteChain α → Bool := fun x ↦ decide (x ∈ U)
    have hf : Continuous f := by
      rw [continuous_discrete_rng]
      intro b
      cases b
      · convert hcl.isClosed.isOpen_compl
        ext x; simp [f]
      · convert hcl.isOpen
        ext x; simp [f]
    have hglue : ∀ n : ℤ, f (glue n) = f (glue 0) := by
      intro n
      induction n using Int.induction_on with
      | zero => rfl
      | succ k ih => exact (eq_on_link hf (k : ℤ)).2.trans ih
      | pred k ih =>
        have hstep := (eq_on_link hf (-↑k - 1)).2
        rw [show (-↑k - 1 : ℤ) + 1 = -↑k by ring] at hstep
        exact hstep.symm.trans ih
    have hall : ∀ z : CofiniteChain α, f z = f (glue 0) := fun z ↦ by
      cases z with
      | glue n => exact hglue n
      | link n a => exact ((eq_on_link hf n).1 a).trans (hglue n)
    by_cases h0 : glue 0 ∈ U
    · right
      apply eq_univ_of_forall
      intro z
      have hz := hall z
      simp only [f, h0, decide_true, decide_eq_true_eq] at hz
      exact hz
    · left
      apply eq_empty_iff_forall_notMem.mpr
      intro z hz
      have hfz := hall z
      simp only [f, hz, h0, decide_true, decide_false] at hfz
      cases hfz
  exact ⟨inferInstance⟩

/-- Basic open neighbourhoods inside `linkInterior n` are preconnected. -/
private theorem isPreconnected_linkSub (n : ℤ) (F : Set α) (hF : F.Finite) :
    IsPreconnected ({x : CofiniteChain α | ∃ a : α, a ∉ F ∧ x = link n a}) := by
  intro U V hUo hVo _ ⟨_, ⟨a, haF, rfl⟩, haU⟩ ⟨_, ⟨b, hbF, rfl⟩, hbV⟩
  have hfin : (F ∪ {c : α | link n c ∉ U} ∪ {c : α | link n c ∉ V}).Finite :=
    (hF.union (hUo.2 n a haU)).union (hVo.2 n b hbV)
  obtain ⟨c, hc⟩ := hfin.exists_notMem
  refine ⟨link n c, ⟨c, fun h ↦ hc (Or.inl (Or.inl h)), rfl⟩, ?_, ?_⟩
  · by_contra h; exact hc (Or.inl (Or.inr h))
  · by_contra h; exact hc (Or.inr h)

/-- Basic open neighbourhoods around `glue n` are preconnected. -/
private theorem isPreconnected_glueSub (n : ℤ) (F₁ F₂ : Set α) (hF₁ : F₁.Finite) (hF₂ : F₂.Finite) :
    IsPreconnected ({x : CofiniteChain α |
      x = glue n ∨ (∃ a : α, a ∉ F₁ ∧ x = link (n - 1) a) ∨
        (∃ a : α, a ∉ F₂ ∧ x = link n a)}) := by
  let S₁ : Set (CofiniteChain α) :=
    {x | x = glue n ∨ ∃ a : α, a ∉ F₁ ∧ x = link (n - 1) a}
  let S₂ : Set (CofiniteChain α) :=
    {x | x = glue n ∨ ∃ a : α, a ∉ F₂ ∧ x = link n a}
  have hpc₁ : IsPreconnected S₁ := by
    let A₁ : Set (CofiniteChain α) := {x | ∃ a : α, a ∉ F₁ ∧ x = link (n - 1) a}
    have hA₁ : IsPreconnected A₁ := isPreconnected_linkSub (n - 1) F₁ hF₁
    have hcl : glue n ∈ closure A₁ := by
      rw [mem_closure_iff]
      intro U hUo hnU
      obtain ⟨c, hc⟩ := (hF₁.union (hUo.1 n hnU).1).exists_notMem
      exact ⟨link (n - 1) c, by by_contra h; exact hc (Or.inr h),
        c, fun h ↦ hc (Or.inl h), rfl⟩
    exact hA₁.subset_closure (fun x hx ↦ Or.inr hx) (by
      rintro x (rfl | hx)
      · exact hcl
      · exact subset_closure hx)
  have hpc₂ : IsPreconnected S₂ := by
    let A₂ : Set (CofiniteChain α) := {x | ∃ a : α, a ∉ F₂ ∧ x = link n a}
    have hA₂ : IsPreconnected A₂ := isPreconnected_linkSub n F₂ hF₂
    have hcl : glue n ∈ closure A₂ := by
      rw [mem_closure_iff]
      intro U hUo hnU
      obtain ⟨c, hc⟩ := (hF₂.union (hUo.1 n hnU).2).exists_notMem
      exact ⟨link n c, by by_contra h; exact hc (Or.inr h),
        c, fun h ↦ hc (Or.inl h), rfl⟩
    exact hA₂.subset_closure (fun x hx ↦ Or.inr hx) (by
      rintro x (rfl | hx)
      · exact hcl
      · exact subset_closure hx)
  have heq : {x : CofiniteChain α |
      x = glue n ∨ (∃ a : α, a ∉ F₁ ∧ x = link (n - 1) a) ∨
        (∃ a : α, a ∉ F₂ ∧ x = link n a)} = S₁ ∪ S₂ := by
    ext x
    constructor
    · rintro (h | h | h)
      · exact Or.inl (Or.inl h)
      · exact Or.inl (Or.inr h)
      · exact Or.inr (Or.inr h)
    · rintro ((h | h) | (h | h))
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inl h
      · exact Or.inr (Or.inr h)
  rw [heq]
  exact hpc₁.union (glue n) (Or.inl rfl) (Or.inl rfl) hpc₂

/-- `CofiniteChain α` is locally connected when `α` is infinite. -/
instance locallyConnectedSpace : LocallyConnectedSpace (CofiniteChain α) := by
  refine ⟨fun x ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_,
    fun ⟨V, ⟨hVo, hxV, _⟩, hVU⟩ ↦ Filter.mem_of_superset (hVo.mem_nhds hxV) hVU⟩⟩⟩
  obtain ⟨O, hOU, hOo, hxO⟩ := mem_nhds_iff.mp hU
  cases x with
  | glue n =>
    let F₁ : Set α := {a | link (n - 1) a ∉ O}
    let F₂ : Set α := {a | link n a ∉ O}
    have hF₁ : F₁.Finite := (hOo.1 n hxO).1
    have hF₂ : F₂.Finite := (hOo.1 n hxO).2
    let V : Set (CofiniteChain α) :=
      {y | y = glue n ∨ (∃ a : α, a ∉ F₁ ∧ y = link (n - 1) a) ∨
        (∃ a : α, a ∉ F₂ ∧ y = link n a)}
    have hVo : IsOpen V := by
      refine ⟨fun m hm ↦ ?_, fun m a hm ↦ ?_⟩
      · rcases hm with h | ⟨_, -, h⟩ | ⟨_, -, h⟩
        · have hmn : m = n := glue.inj h
          subst hmn
          refine ⟨hF₁.subset ?_, hF₂.subset ?_⟩
          · intro b hb; by_contra hnb; exact hb (Or.inr (Or.inl ⟨b, hnb, rfl⟩))
          · intro b hb; by_contra hnb; exact hb (Or.inr (Or.inr ⟨b, hnb, rfl⟩))
        · cases h
        · cases h
      · rcases hm with h | ⟨_, -, h⟩ | ⟨_, -, h⟩
        · cases h
        · have hmn : m = n - 1 := (link.inj h).1
          subst hmn
          exact hF₁.subset fun b hb ↦ by by_contra hnb; exact hb (Or.inr (Or.inl ⟨b, hnb, rfl⟩))
        · have hmn : m = n := (link.inj h).1
          subst hmn
          exact hF₂.subset fun b hb ↦ by by_contra hnb; exact hb (Or.inr (Or.inr ⟨b, hnb, rfl⟩))
    have hVO : V ⊆ O := by
      rintro y (rfl | ⟨a, ha, rfl⟩ | ⟨a, ha, rfl⟩)
      · exact hxO
      · exact not_not.mp ha
      · exact not_not.mp ha
    exact ⟨V, ⟨hVo, Or.inl rfl, ⟨⟨glue n, Or.inl rfl⟩, isPreconnected_glueSub n F₁ F₂ hF₁ hF₂⟩⟩,
      hVO.trans hOU⟩
  | link n a₀ =>
    let F : Set α := {a | link n a ∉ O}
    have hF : F.Finite := hOo.2 n a₀ hxO
    let V : Set (CofiniteChain α) := {y | ∃ a : α, a ∉ F ∧ y = link n a}
    have hVo : IsOpen V := by
      refine ⟨fun m hm ↦ ?_, fun m a hm ↦ ?_⟩
      · rcases hm with ⟨_, -, h⟩; cases h
      · rcases hm with ⟨_, -, h⟩
        have hmn : m = n := (link.inj h).1
        subst hmn
        exact hF.subset fun b hb ↦ by by_contra hnb; exact hb ⟨b, hnb, rfl⟩
    have hVO : V ⊆ O := by
      rintro y ⟨a, ha, rfl⟩
      exact not_not.mp ha
    exact ⟨V, ⟨hVo, ⟨a₀, not_not.mpr hxO, rfl⟩,
      ⟨⟨link n a₀, a₀, not_not.mpr hxO, rfl⟩, isPreconnected_linkSub n F hF⟩⟩, hVO.trans hOU⟩

/-- `CofiniteChain α` is not biconnected when `α` is infinite: splitting at `glue 0` gives two
disjoint nondegenerate connected subsets. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace (CofiniteChain α) := by
  let S : Set (CofiniteChain α) :=
    {x | match x with | glue n => n ≤ 0 | link n _ => n < 0}
  let T : Set (CofiniteChain α) := Sᶜ
  have hlink_pc (n : ℤ) :
      IsPreconnected ({x : CofiniteChain α |
        x = glue n ∨ x = glue (n + 1) ∨ ∃ a : α, x = link n a}) := by
    let A : Set (CofiniteChain α) := {x | ∃ a : α, a ∉ (∅ : Set α) ∧ x = link n a}
    have hA : IsPreconnected A := isPreconnected_linkSub n ∅ finite_empty
    refine hA.subset_closure (fun x ⟨a, _, hx⟩ ↦ Or.inr (Or.inr ⟨a, hx⟩)) ?_
    rintro x (rfl | rfl | ⟨a, rfl⟩)
    · rw [mem_closure_iff]
      intro U hUo hnU
      obtain ⟨c, hc⟩ := (hUo.1 n hnU).2.exists_notMem
      exact ⟨link n c, not_not.mp hc, c, notMem_empty c, rfl⟩
    · rw [mem_closure_iff]
      intro U hUo hnU
      obtain ⟨c, hc⟩ := (by simpa using (hUo.1 (n + 1) hnU).1 :
        {a : α | link n a ∉ U}.Finite).exists_notMem
      exact ⟨link n c, not_not.mp hc, c, notMem_empty c, rfl⟩
    · exact subset_closure ⟨a, notMem_empty a, rfl⟩
  have hS_pc : IsPreconnected S := by
    let L (k : ℕ) : Set (CofiniteChain α) :=
      {x | x = glue (-(k : ℤ) - 1) ∨ x = glue (-(k : ℤ)) ∨ ∃ a : α, x = link (-(k : ℤ) - 1) a}
    have hS_eq : S = ⋃ k : ℕ, L k := by
      ext x
      simp only [S, L, mem_ofPred_eq, mem_iUnion]
      cases x with
      | glue n =>
        constructor
        · intro hn
          exact ⟨Int.natAbs n, Or.inr (Or.inl (by congr 1; omega))⟩
        · rintro ⟨k, h | h | ⟨_, h⟩⟩
          · have := glue.inj h; omega
          · have := glue.inj h; omega
          · cases h
      | link n a =>
        constructor
        · intro hn
          refine ⟨Int.natAbs (n + 1), Or.inr (Or.inr ⟨a, ?_⟩)⟩
          congr 1; omega
        · rintro ⟨k, h | h | ⟨_, h⟩⟩
          · cases h
          · cases h
          · have := (link.inj h).1; omega
    have hL_pc (k : ℕ) : IsPreconnected (L k) := by
      have h := hlink_pc (-(k : ℤ) - 1)
      have h1 : (-(k : ℤ) - 1) + 1 = -(k : ℤ) := by ring
      simpa only [L, h1] using h
    let P (m : ℕ) : Set (CofiniteChain α) := ⋃ k ≤ m, L k
    have hP_pc (m : ℕ) : IsPreconnected (P m) := by
      induction m with
      | zero =>
        have : P 0 = L 0 := by ext x; simp [P]
        rw [this]; exact hL_pc 0
      | succ m ih =>
        have hstep : P (m + 1) = P m ∪ L (m + 1) := by
          ext x
          simp only [P, mem_iUnion, mem_union]
          constructor
          · rintro ⟨k, hk, hxk⟩
            rcases Nat.le_succ_iff.mp hk with hle | rfl
            · exact Or.inl ⟨k, hle, hxk⟩
            · exact Or.inr hxk
          · rintro (⟨k, hk, hxk⟩ | hx)
            · exact ⟨k, Nat.le_succ_of_le hk, hxk⟩
            · exact ⟨m + 1, le_rfl, hx⟩
        rw [hstep]
        refine ih.union (glue (-(m : ℤ) - 1)) ?_ ?_ (hL_pc (m + 1))
        · exact mem_iUnion₂.mpr ⟨m, le_rfl, Or.inl rfl⟩
        · exact Or.inr (Or.inl (by congr 1; push_cast; ring))
    have hS_iUnion : S = ⋃ m : ℕ, P m := by
      rw [hS_eq]
      ext x
      simp only [P, mem_iUnion]
      exact ⟨fun ⟨k, hk⟩ ↦ ⟨k, k, le_rfl, hk⟩, fun ⟨_, k, _, hk⟩ ↦ ⟨k, hk⟩⟩
    rw [hS_iUnion, ← sUnion_range]
    exact isPreconnected_sUnion (glue 0) (range P)
      (by rintro _ ⟨i, rfl⟩; exact mem_iUnion₂.mpr ⟨0, Nat.zero_le i, Or.inr (Or.inl (by simp))⟩)
      (by rintro _ ⟨i, rfl⟩; exact hP_pc i)
  have hT_pc : IsPreconnected T := by
    let R (k : ℕ) : Set (CofiniteChain α) :=
      {x | x = glue ((k : ℤ) + 1) ∨ x = glue ((k : ℤ) + 2) ∨ ∃ a : α, x = link ((k : ℤ) + 1) a}
    have hR_pc (k : ℕ) : IsPreconnected (R k) := by
      have h := hlink_pc ((k : ℤ) + 1)
      have h1 : ((k : ℤ) + 1) + 1 = (k : ℤ) + 2 := by ring
      simpa only [R, h1] using h
    let A0 : Set (CofiniteChain α) := {x | ∃ a : α, a ∉ (∅ : Set α) ∧ x = link 0 a}
    have hA0 : IsPreconnected A0 := isPreconnected_linkSub 0 ∅ finite_empty
    have hA0_glue1 : IsPreconnected (A0 ∪ {glue 1}) := by
      refine hA0.subset_closure subset_union_left ?_
      rintro x (hx | rfl)
      · exact subset_closure hx
      · rw [mem_closure_iff]
        intro U hUo h1U
        obtain ⟨c, hc⟩ := (by simpa using (hUo.1 1 h1U).1 :
          {a : α | link 0 a ∉ U}.Finite).exists_notMem
        exact ⟨link 0 c, not_not.mp hc, c, notMem_empty c, rfl⟩
    let Q (m : ℕ) : Set (CofiniteChain α) := (A0 ∪ {glue 1}) ∪ ⋃ k ≤ m, R k
    have hQ_pc (m : ℕ) : IsPreconnected (Q m) := by
      induction m with
      | zero =>
        have hstep : Q 0 = (A0 ∪ {glue 1}) ∪ R 0 := by ext x; simp [Q]
        rw [hstep]
        exact hA0_glue1.union (glue 1) (Or.inr rfl) (Or.inl (by simp)) (hR_pc 0)
      | succ m ih =>
        have hstep : Q (m + 1) = Q m ∪ R (m + 1) := by
          ext x
          simp only [Q, mem_union, mem_iUnion]
          constructor
          · rintro (hx | ⟨k, hk, hxk⟩)
            · exact Or.inl (Or.inl hx)
            · rcases Nat.le_succ_iff.mp hk with hle | rfl
              · exact Or.inl (Or.inr ⟨k, hle, hxk⟩)
              · exact Or.inr hxk
          · rintro ((hx | ⟨k, hk, hxk⟩) | hx)
            · exact Or.inl hx
            · exact Or.inr ⟨k, Nat.le_succ_of_le hk, hxk⟩
            · exact Or.inr ⟨m + 1, le_rfl, hx⟩
        rw [hstep]
        refine ih.union (glue ((m : ℤ) + 2)) ?_ ?_ (hR_pc (m + 1))
        · exact Or.inr (mem_iUnion₂.mpr ⟨m, le_rfl, Or.inr (Or.inl rfl)⟩)
        · exact Or.inl (congrArg glue (by push_cast; ring))
    have hT_iUnion : T = ⋃ m : ℕ, Q m := by
      ext x
      simp only [T, S, mem_compl_iff, mem_ofPred_eq, mem_iUnion, Q, mem_union, A0, R]
      cases x with
      | glue n =>
        constructor
        · intro hn
          have hn1 : 1 ≤ n := by omega
          refine ⟨Int.natAbs (n - 1),
            Or.inr ⟨Int.natAbs (n - 1), le_rfl, Or.inl (by congr 1; omega)⟩⟩
        · rintro ⟨_, (⟨_, -, h⟩ | h) | ⟨k, _, h | h | ⟨_, h⟩⟩⟩
          · cases h
          · have := glue.inj h; omega
          · have := glue.inj h; omega
          · have := glue.inj h; omega
          · cases h
      | link n a =>
        constructor
        · intro hn
          by_cases h0 : n = 0
          · subst h0
            exact ⟨0, Or.inl (Or.inl ⟨a, notMem_empty a, rfl⟩)⟩
          · have hn1 : 1 ≤ n := by omega
            refine ⟨Int.natAbs (n - 1),
              Or.inr ⟨Int.natAbs (n - 1), le_rfl, Or.inr (Or.inr ⟨a, by congr 1; omega⟩)⟩⟩
        · rintro ⟨_, (⟨_, -, h⟩ | h) | ⟨k, _, h | h | ⟨_, h⟩⟩⟩
          · have := (link.inj h).1; omega
          · cases h
          · cases h
          · cases h
          · have := (link.inj h).1; omega
    rw [hT_iUnion, ← sUnion_range]
    exact isPreconnected_sUnion (glue 1) (range Q)
      (by rintro _ ⟨i, rfl⟩; exact Or.inl (Or.inr rfl))
      (by rintro _ ⟨i, rfl⟩; exact hQ_pc i)
  have hS_nt : ¬S.Subsingleton := fun hs ↦ by
    have h0 : glue 0 ∈ S := show (0 : ℤ) ≤ 0 from le_rfl
    have h1 : glue (-1) ∈ S := show (-1 : ℤ) ≤ 0 from by decide
    have := hs h0 h1
    cases this
  have hT_nt : ¬T.Subsingleton := fun hs ↦ by
    have h1 : glue 1 ∈ T := show ¬((1 : ℤ) ≤ 0) from by decide
    have h2 : glue 2 ∈ T := show ¬((2 : ℤ) ≤ 0) from by decide
    have := hs h1 h2
    cases this
  exact not_biconnectedSpace_of_partition hS_pc hT_pc disjoint_compl_right (union_compl_self S)
    hS_nt hT_nt

end InfiniteAlpha

end General

end CofiniteChain

/-! ### The `ℤ`-chain of cofinite natural numbers -/

/-- The locally finite `ℤ`-chain of cofinite copies of `ℕ`. -/
abbrev CofiniteNatChain : Type :=
  CofiniteChain ℕ

namespace CofiniteNatChain

/-- `CofiniteNatChain` is countable. -/
instance countable : Countable CofiniteNatChain := by
  let e : CofiniteNatChain ≃ ℤ ⊕ (ℤ × ℕ) :=
    { toFun := fun
        | .glue n => .inl n
        | .link n a => .inr (n, a)
      invFun := fun
        | .inl n => .glue n
        | .inr (n, a) => .link n a
      left_inv := fun
        | .glue _ => rfl
        | .link _ _ => rfl
      right_inv := fun
        | .inl _ => rfl
        | .inr (_, _) => rfl }
  exact e.countable_iff.mpr inferInstance

/-- `CofiniteNatChain` is T₁. -/
theorem t1Space : T1Space CofiniteNatChain := inferInstance

/-- `CofiniteNatChain` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space CofiniteNatChain := CofiniteChain.not_t2Space

/-- `CofiniteNatChain` is not compact. -/
theorem not_compactSpace : ¬CompactSpace CofiniteNatChain := CofiniteChain.not_compactSpace

/-- `CofiniteNatChain` is paracompact. -/
theorem paracompactSpace : ParacompactSpace CofiniteNatChain := inferInstance

/-- `CofiniteNatChain` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace CofiniteNatChain := inferInstance

/-- `CofiniteNatChain` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace CofiniteNatChain := inferInstance

/-- `CofiniteNatChain` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace CofiniteNatChain :=
  CofiniteChain.not_biconnectedSpace

/-- `CofiniteNatChain` is totally path disconnected, being countable and T₁. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace CofiniteNatChain :=
  ⟨fun x _ h ↦ (mem_singleton_iff.mp (pathComponent_eq_singleton_of_countable x ▸ h)).symm⟩

end CofiniteNatChain

/-! ### The `ℤ`-chain of cofinite reals -/

/-- The locally finite `ℤ`-chain of cofinite copies of `ℝ`. -/
abbrev CofiniteRealChain : Type :=
  CofiniteChain ℝ

namespace CofiniteRealChain

open CofiniteChain

/-- Upper bound for a finite subset of `ℝ`. -/
private theorem exists_gt_of_finite (F : Set ℝ) (hF : F.Finite) : ∃ M : ℝ, ∀ r ∈ F, r < M := by
  obtain ⟨M, hM⟩ := hF.bddAbove
  exact ⟨M + 1, fun r hr ↦ lt_of_le_of_lt (hM hr) (lt_add_one M)⟩

/-- An injective continuous path inside link `n` of `CofiniteRealChain`, connecting any two
distinct points `x, y` of link `n` through `{link n (M + t) | 0 < t < 1}`. -/
private def linkArc (n : ℤ) (x y : CofiniteRealChain)
    (hx : x = glue n ∨ x = glue (n + 1) ∨ ∃ r : ℝ, x = link n r)
    (hy : y = glue n ∨ y = glue (n + 1) ∨ ∃ r : ℝ, y = link n r)
    (hxy : x ≠ y) (M : ℝ)
    (hxM : ∀ r : ℝ, x = link n r → r ≤ M)
    (hyM : ∀ r : ℝ, y = link n r → r ≤ M) :
    {p : Path x y // Function.Injective p ∧
      ∀ t : unitInterval, t ≠ 0 → t ≠ 1 → p t = link n (M + (t : ℝ))} := by
  let f : unitInterval → CofiniteRealChain := fun t ↦
    if t = 0 then x else if t = 1 then y else link n (M + (t : ℝ))
  have hf_inj : Function.Injective f := by
    intro s t hst
    have hgt : ∀ u : unitInterval, u ≠ 0 → u ≠ 1 → M < M + (u : ℝ) := fun u hu0 _ ↦ by
      have hpos : (0 : ℝ) < (u : ℝ) :=
        lt_of_le_of_ne u.property.1 (fun h ↦ hu0 (Subtype.ext h.symm))
      linarith
    have hne_x : ∀ u : unitInterval, u ≠ 0 → u ≠ 1 → link n (M + (u : ℝ)) ≠ x :=
      fun u hu0 hu1 h ↦ by linarith [hxM _ h.symm, hgt u hu0 hu1]
    have hne_y : ∀ u : unitInterval, u ≠ 0 → u ≠ 1 → link n (M + (u : ℝ)) ≠ y :=
      fun u hu0 hu1 h ↦ by linarith [hyM _ h.symm, hgt u hu0 hu1]
    dsimp only [f] at hst
    by_cases hs0 : s = 0
    · subst hs0; simp only [↓reduceIte] at hst
      by_cases ht0 : t = 0
      · exact ht0.symm
      · simp only [ht0, ↓reduceIte] at hst
        by_cases ht1 : t = 1
        · simp only [ht1, ↓reduceIte] at hst; exact (hxy hst).elim
        · simp only [ht1, ↓reduceIte] at hst; exact (hne_x t ht0 ht1 hst.symm).elim
    · simp only [hs0, ↓reduceIte] at hst
      by_cases hs1 : s = 1
      · subst hs1; simp only [↓reduceIte] at hst
        by_cases ht0 : t = 0
        · simp only [ht0, ↓reduceIte] at hst; exact (hxy hst.symm).elim
        · simp only [ht0, ↓reduceIte] at hst
          by_cases ht1 : t = 1
          · exact ht1.symm
          · simp only [ht1, ↓reduceIte] at hst; exact (hne_y t ht0 ht1 hst.symm).elim
      · simp only [hs1, ↓reduceIte] at hst
        by_cases ht0 : t = 0
        · simp only [ht0, ↓reduceIte] at hst; exact (hne_x s hs0 hs1 hst).elim
        · simp only [ht0, ↓reduceIte] at hst
          by_cases ht1 : t = 1
          · simp only [ht1, ↓reduceIte] at hst; exact (hne_y s hs0 hs1 hst).elim
          · simp only [ht1, ↓reduceIte] at hst
            have hval := (link.inj hst).2
            exact Subtype.ext (by linarith)
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hUo
    have hfin_of : ∀ t : unitInterval, f t ∈ U → {r : ℝ | link n r ∉ U}.Finite := by
      intro t htU
      dsimp only [f] at htU
      split_ifs at htU with ht0 ht1
      · rcases hx with rfl | rfl | ⟨r, rfl⟩
        · exact (hUo.1 n htU).2
        · simpa using (hUo.1 (n + 1) htU).1
        · exact hUo.2 n r htU
      · rcases hy with rfl | rfl | ⟨r, rfl⟩
        · exact (hUo.1 n htU).2
        · simpa using (hUo.1 (n + 1) htU).1
        · exact hUo.2 n r htU
      · exact hUo.2 n _ htU
    by_cases hne : (f ⁻¹' U).Nonempty
    · obtain ⟨t₀, ht₀⟩ := hne
      have hbad_fin : {r : ℝ | link n r ∉ U}.Finite := hfin_of t₀ ht₀
      have hcompl_fin : (f ⁻¹' U)ᶜ.Finite := by
        let badT : Set unitInterval :=
          {0, 1} ∪ (fun t : unitInterval ↦ M + (t : ℝ)) ⁻¹' {r : ℝ | link n r ∉ U}
        have hbadT_fin : badT.Finite := by
          refine ((finite_singleton _).union (finite_singleton _)).union ?_
          exact hbad_fin.preimage (fun a _ b _ h ↦ Subtype.ext (by linarith))
        refine hbadT_fin.subset ?_
        intro t ht
        by_cases ht0 : t = 0
        · exact Or.inl (Or.inl ht0)
        · by_cases ht1 : t = 1
          · exact Or.inl (Or.inr ht1)
          · right
            change link n (M + (t : ℝ)) ∉ U
            have hft : f t = link n (M + (t : ℝ)) := by simp [f, ht0, ht1]
            exact hft ▸ ht
      exact isClosed_compl_iff.mp hcompl_fin.isClosed
    · rw [not_nonempty_iff_eq_empty.mp hne]
      exact isOpen_empty
  refine ⟨⟨⟨f, hf_cont⟩, by simp [f], by simp [f]⟩, hf_inj, fun t ht0 ht1 ↦ ?_⟩
  change f t = _
  simp [f, ht0, ht1]

/-- An injective arc from `glue n` to `glue (n + k)` staying inside links `[n, n + k - 1]`. -/
private theorem exists_arc_glue_add (n : ℤ) (k : ℕ) (hk : 0 < k) :
    ∃ p : Path (glue (α := ℝ) n) (glue (n + k)),
      Function.Injective p ∧
      ∀ t : unitInterval,
        (∃ m : ℤ, n ≤ m ∧ m ≤ n + k ∧ p t = glue m) ∨
        (∃ m : ℤ, ∃ r : ℝ, n ≤ m ∧ m < n + k ∧ p t = link m r) := by
  induction k with
  | zero => exact (Nat.lt_irrefl 0 hk).elim
  | succ k ih =>
    by_cases hk0 : k = 0
    · subst hk0
      obtain ⟨p, hp_inj, hp_mid⟩ := linkArc n (glue n) (glue (n + 1))
        (Or.inl rfl) (Or.inr (Or.inl rfl)) (fun h ↦ by have := glue.inj h; omega) 0
        (fun _ h ↦ by cases h) (fun _ h ↦ by cases h)
      refine ⟨p.cast rfl (by simp), hp_inj, fun t ↦ ?_⟩
      by_cases ht0 : t = 0
      · left; exact ⟨n, le_rfl, by omega, by simp [ht0]⟩
      · by_cases ht1 : t = 1
        · left; exact ⟨n + 1, by omega, by simp, by simp [ht1]⟩
        · right; exact ⟨n, 0 + (t : ℝ), le_rfl, by simp, hp_mid t ht0 ht1⟩
    · obtain ⟨p, hp_inj, hp_rng⟩ := ih (Nat.pos_of_ne_zero hk0)
      obtain ⟨q, hq_inj, hq_mid⟩ := linkArc (n + k) (glue (n + k)) (glue (n + k + 1))
        (Or.inl rfl) (Or.inr (Or.inl rfl)) (fun h ↦ by have := glue.inj h; omega) 0
        (fun _ h ↦ by cases h) (fun _ h ↦ by cases h)
      have hmeet : ∀ s t, p s = q t → s = 1 ∧ t = 0 := by
        intro s t hst
        have ht0 : t = 0 := by
          by_contra ht0
          by_cases ht1 : t = 1
          · rw [ht1, q.target] at hst
            rcases hp_rng s with ⟨m, _, hle, hm⟩ | ⟨m, _, _, _, hm⟩
            · rw [hm] at hst; have := glue.inj hst; omega
            · rw [hm] at hst; cases hst
          · rw [hq_mid t ht0 ht1] at hst
            rcases hp_rng s with ⟨m, _, _, hm⟩ | ⟨m, _, _, hlt, hm⟩
            · rw [hm] at hst; cases hst
            · rw [hm] at hst; have := (link.inj hst).1; omega
        subst ht0
        rw [q.source] at hst
        exact ⟨hp_inj (hst.trans p.target.symm), rfl⟩
      have hcast_eq : n + ((k + 1 : ℕ) : ℤ) = n + (k : ℤ) + 1 := by push_cast; ring
      refine ⟨(p.trans q).cast rfl (congrArg glue hcast_eq),
        injective_path_trans p q hp_inj hq_inj hmeet, fun t ↦ ?_⟩
      rw [Path.cast_coe, Path.trans_apply]
      split_ifs with ht
      · rcases hp_rng _ with ⟨m, h1, h2, hm⟩ | ⟨m, r, h1, h2, hm⟩
        · left; exact ⟨m, h1, by omega, hm⟩
        · right; exact ⟨m, r, h1, by omega, hm⟩
      · set u : unitInterval := ⟨2 * (t : ℝ) - 1, _⟩
        by_cases hu0 : u = 0
        · left; exact ⟨n + k, by omega, by omega, by rw [hu0, q.source]⟩
        · by_cases hu1 : u = 1
          · left; exact ⟨n + k + 1, by omega, by omega, by rw [hu1, q.target]⟩
          · right; exact ⟨n + k, 0 + (u : ℝ), by omega, by omega, hq_mid u hu0 hu1⟩

/-- Link index of a point in `CofiniteRealChain`. -/
private def linkIdx : CofiniteRealChain → ℤ
  | .glue n => n
  | .link n _ => n

/-- Real coordinate of a point in `CofiniteRealChain` (`0` at glue points). -/
private def realCoord : CofiniteRealChain → ℝ
  | .glue _ => 0
  | .link _ r => r

/-- `CofiniteRealChain` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace CofiniteRealChain := by
  refine ⟨fun x y hxy ↦ ?_⟩
  wlog hle : linkIdx x ≤ linkIdx y generalizing x y
  · obtain ⟨p, hp⟩ := this y x hxy.symm (le_of_not_ge hle)
    exact ⟨p.symm, fun s t h ↦ by
      have := hp h
      exact unitInterval.symm_symm s ▸ unitInterval.symm_symm t ▸ congrArg unitInterval.symm this⟩
  by_cases heq : linkIdx x = linkIdx y
  · set n := linkIdx x
    have hx : x = glue n ∨ x = glue (n + 1) ∨ ∃ r : ℝ, x = link n r := by
      cases x with
      | glue m => exact Or.inl rfl
      | link m r => exact Or.inr (Or.inr ⟨r, rfl⟩)
    have hy : y = glue n ∨ y = glue (n + 1) ∨ ∃ r : ℝ, y = link n r := by
      cases y with
      | glue m => exact Or.inl (congrArg glue heq.symm)
      | link m r => exact Or.inr (Or.inr ⟨r, by congr 1; exact heq.symm⟩)
    let M : ℝ := max (realCoord x) (realCoord y)
    obtain ⟨p, hp, -⟩ := linkArc n x y hx hy hxy M
      (fun r hr ↦ by
        have hrc : realCoord x = r := by rw [hr]; rfl
        exact hrc ▸ le_max_left _ _)
      (fun r hr ↦ by
        have hrc : realCoord y = r := by rw [hr]; rfl
        exact hrc ▸ le_max_right _ _)
    exact ⟨p, hp⟩
  · have hlt : linkIdx x < linkIdx y := lt_of_le_of_ne hle heq
    set nx := linkIdx x with hnx_def
    set ny := linkIdx y with hny_def
    have hx_link : x = glue nx ∨ x = glue (nx + 1) ∨ ∃ r : ℝ, x = link nx r := by
      cases x with
      | glue m => exact Or.inl rfl
      | link m r => exact Or.inr (Or.inr ⟨r, rfl⟩)
    have hx_ne : x ≠ glue (nx + 1) := by
      cases x with
      | glue m => intro h; have := glue.inj h; change m = m + 1 at this; omega
      | link m r => intro h; cases h
    obtain ⟨px, hpx_inj, hpx_mid⟩ := linkArc nx x (glue (nx + 1)) hx_link (Or.inr (Or.inl rfl))
      hx_ne (realCoord x) (fun r hr ↦ by rw [hr]; exact le_rfl)
      (fun _ h ↦ by cases h)
    by_cases hy_eq : y = glue (nx + 1)
    · subst hy_eq
      exact ⟨px, hpx_inj⟩
    have h_ne_x_of_ge : ∀ z : CofiniteRealChain, nx + 1 ≤ linkIdx z → z ≠ x := by
      intro z hz hzx
      subst hzx
      exact absurd hz (by omega)
    have h_right : ∃ q : Path (glue (nx + 1)) y, Function.Injective q ∧
        ∀ t : unitInterval, t ≠ 0 →
          (∀ r : ℝ, q t ≠ link nx r) ∧ q t ≠ x ∧ q t ≠ glue (nx + 1) := by
      by_cases h1 : nx + 1 = ny
      · cases y with
        | glue m =>
          have hmy : ny = m := rfl
          exact (hy_eq (congrArg glue (hmy.symm.trans h1.symm))).elim
        | link m ry =>
          have hmy : ny = m := rfl
          have hmn : m = nx + 1 := hmy.symm.trans h1.symm
          subst hmn
          obtain ⟨qy, hqy_inj, hqy_mid⟩ := linkArc (nx + 1) (glue (nx + 1)) (link (nx + 1) ry)
            (Or.inl rfl) (Or.inr (Or.inr ⟨ry, rfl⟩)) (fun h ↦ by cases h) ry
            (fun _ h ↦ by cases h) (fun r hr ↦ (link.inj hr).2.symm.le)
          refine ⟨qy, hqy_inj, fun t ht0 ↦ ?_⟩
          refine ⟨?_, ?_, fun h ↦ ht0 (hqy_inj (h.trans qy.source.symm))⟩
          · by_cases ht1 : t = 1
            · rw [ht1, qy.target]; intro r h; have := (link.inj h).1; omega
            · rw [hqy_mid t ht0 ht1]; intro r h; have := (link.inj h).1; omega
          · by_cases ht1 : t = 1
            · rw [ht1, qy.target]; exact h_ne_x_of_ge _ (by simp [linkIdx])
            · rw [hqy_mid t ht0 ht1]; exact h_ne_x_of_ge _ (by simp [linkIdx])
      · have hk : 0 < Int.natAbs (ny - (nx + 1)) := by omega
        obtain ⟨q₁, hq₁_inj, hq₁_rng⟩ :=
          exists_arc_glue_add (nx + 1) (Int.natAbs (ny - (nx + 1))) hk
        have hadd : ny = nx + 1 + (Int.natAbs (ny - (nx + 1)) : ℤ) := by omega
        let q₁' : Path (glue (nx + 1)) (glue ny) := q₁.cast rfl (congrArg glue hadd)
        cases y with
        | glue m =>
          have hmy : m = ny := rfl
          refine ⟨q₁'.cast rfl (congrArg glue hmy), hq₁_inj, fun t ht0 ↦ ?_⟩
          refine ⟨?_, ?_, fun h ↦ ht0 (hq₁_inj (h.trans q₁'.source.symm))⟩
          · intro r
            rw [Path.cast_coe, Path.cast_coe]
            rcases hq₁_rng t with ⟨k, _, _, hk_eq⟩ | ⟨k, r', h1', _, hk_eq⟩
            · rw [hk_eq]; intro h; cases h
            · rw [hk_eq]; intro h; have := (link.inj h).1; omega
          · rw [Path.cast_coe, Path.cast_coe]
            rcases hq₁_rng t with ⟨k, h1', _, hk_eq⟩ | ⟨k, r', h1', _, hk_eq⟩
            · rw [hk_eq]; exact h_ne_x_of_ge _ h1'
            · rw [hk_eq]; exact h_ne_x_of_ge _ h1'
        | link m ry =>
          have hmy : m = ny := rfl
          let q₁'' : Path (glue (nx + 1)) (glue m) := q₁'.cast rfl (congrArg glue hmy)
          obtain ⟨q₂, hq₂_inj, hq₂_mid⟩ := linkArc m (glue m) (link m ry)
            (Or.inl rfl) (Or.inr (Or.inr ⟨ry, rfl⟩)) (fun h ↦ by cases h) ry
            (fun _ h ↦ by cases h) (fun r hr ↦ (link.inj hr).2.symm.le)
          have hmeet12 : ∀ s t, q₁'' s = q₂ t → s = 1 ∧ t = 0 := by
            intro s t hst
            have ht0 : t = 0 := by
              by_contra ht0
              by_cases ht1 : t = 1
              · rw [ht1, q₂.target] at hst
                rcases hq₁_rng s with ⟨k, _, _, hk_eq⟩ | ⟨k, _, _, h2', hk_eq⟩
                · change q₁ s = _ at hst; rw [hk_eq] at hst; cases hst
                · change q₁ s = _ at hst; rw [hk_eq] at hst
                  have := (link.inj hst).1; omega
              · rw [hq₂_mid t ht0 ht1] at hst
                rcases hq₁_rng s with ⟨k, _, _, hk_eq⟩ | ⟨k, _, _, h2', hk_eq⟩
                · change q₁ s = _ at hst; rw [hk_eq] at hst; cases hst
                · change q₁ s = _ at hst; rw [hk_eq] at hst
                  have := (link.inj hst).1; omega
            subst ht0
            rw [q₂.source] at hst
            exact ⟨hq₁_inj (hst.trans q₁''.target.symm), rfl⟩
          have htrans_inj := injective_path_trans q₁'' q₂ hq₁_inj hq₂_inj hmeet12
          refine ⟨q₁''.trans q₂, htrans_inj, fun t ht0 ↦ ?_⟩
          refine ⟨?_, ?_, fun h ↦ ht0 (htrans_inj (h.trans (q₁''.trans q₂).source.symm))⟩
          · intro r
            rw [Path.trans_apply]
            split_ifs with ht
            · rw [Path.cast_coe, Path.cast_coe]
              rcases hq₁_rng _ with ⟨k, _, _, hk_eq⟩ | ⟨k, r', h1', _, hk_eq⟩
              · rw [hk_eq]; intro h; cases h
              · rw [hk_eq]; intro h; have := (link.inj h).1; omega
            · set u : unitInterval := ⟨2 * (t : ℝ) - 1, _⟩
              by_cases hu0 : u = 0
              · rw [hu0, q₂.source]; intro h; cases h
              · by_cases hu1 : u = 1
                · rw [hu1, q₂.target]; intro h; have := (link.inj h).1; omega
                · rw [hq₂_mid u hu0 hu1]; intro h; have := (link.inj h).1; omega
          · rw [Path.trans_apply]
            split_ifs with ht
            · rw [Path.cast_coe, Path.cast_coe]
              rcases hq₁_rng _ with ⟨k, h1', _, hk_eq⟩ | ⟨k, r', h1', _, hk_eq⟩
              · rw [hk_eq]; exact h_ne_x_of_ge _ h1'
              · rw [hk_eq]; exact h_ne_x_of_ge _ h1'
            · set u : unitInterval := ⟨2 * (t : ℝ) - 1, _⟩
              by_cases hu0 : u = 0
              · rw [hu0, q₂.source]; exact h_ne_x_of_ge _ (by dsimp [linkIdx]; omega)
              · by_cases hu1 : u = 1
                · rw [hu1, q₂.target]; exact h_ne_x_of_ge _ (by dsimp [linkIdx]; omega)
                · rw [hq₂_mid u hu0 hu1]; exact h_ne_x_of_ge _ (by dsimp [linkIdx]; omega)
    obtain ⟨q, hq_inj, hq_avoid⟩ := h_right
    refine ⟨px.trans q, injective_path_trans px q hpx_inj hq_inj fun s t hst ↦ ?_⟩
    have ht0 : t = 0 := by
      by_contra ht0
      obtain ⟨h1, h2, h3⟩ := hq_avoid t ht0
      by_cases hs0 : s = 0
      · rw [hs0, px.source] at hst; exact h2 hst.symm
      · by_cases hs1 : s = 1
        · rw [hs1, px.target] at hst; exact h3 hst.symm
        · rw [hpx_mid s hs0 hs1] at hst; exact h1 _ hst.symm
    subst ht0
    rw [q.source] at hst
    exact ⟨hpx_inj (hst.trans px.target.symm), rfl⟩

/-- Every open neighbourhood of `glue n` in `CofiniteRealChain` contains an open arc-connected
neighbourhood. -/
private theorem exists_open_injectivelyPathConnected_glue (n : ℤ) (U : Set CofiniteRealChain)
    (hUo : IsOpen U) (hxU : glue n ∈ U) :
    ∃ V : Set CofiniteRealChain, IsOpen V ∧ glue n ∈ V ∧ V ⊆ U ∧ InjectivelyPathConnectedSpace V
        := by
  let F₁ : Set ℝ := {r | link (n - 1) r ∉ U}
  let F₂ : Set ℝ := {r | link n r ∉ U}
  have hF₁ : F₁.Finite := (hUo.1 n hxU).1
  have hF₂ : F₂.Finite := (hUo.1 n hxU).2
  let V : Set CofiniteRealChain :=
    {y | y = glue n ∨ (∃ r : ℝ, r ∉ F₁ ∧ y = link (n - 1) r) ∨
      (∃ r : ℝ, r ∉ F₂ ∧ y = link n r)}
  have hVo : IsOpen V := by
    refine ⟨fun m hm ↦ ?_, fun m a hm ↦ ?_⟩
    · rcases hm with h | ⟨_, -, h⟩ | ⟨_, -, h⟩
      · have hmn : m = n := glue.inj h
        subst hmn
        exact ⟨hF₁.subset fun b hb ↦ by by_contra hnb; exact hb (Or.inr (Or.inl ⟨b, hnb, rfl⟩)),
          hF₂.subset fun b hb ↦ by by_contra hnb; exact hb (Or.inr (Or.inr ⟨b, hnb, rfl⟩))⟩
      · cases h
      · cases h
    · rcases hm with h | ⟨_, -, h⟩ | ⟨_, -, h⟩
      · cases h
      · have hmn : m = n - 1 := (link.inj h).1
        subst hmn
        exact hF₁.subset fun b hb ↦ by by_contra hnb; exact hb (Or.inr (Or.inl ⟨b, hnb, rfl⟩))
      · have hmn : m = n := (link.inj h).1
        subst hmn
        exact hF₂.subset fun b hb ↦ by by_contra hnb; exact hb (Or.inr (Or.inr ⟨b, hnb, rfl⟩))
  have hVU : V ⊆ U := by
    rintro y (rfl | ⟨_, hr, rfl⟩ | ⟨_, hr, rfl⟩)
    · exact hxU
    · exact not_not.mp hr
    · exact not_not.mp hr
  obtain ⟨M₁, hM₁⟩ := exists_gt_of_finite F₁ hF₁
  obtain ⟨M₂, hM₂⟩ := exists_gt_of_finite F₂ hF₂
  let gV : V := ⟨glue n, Or.inl rfl⟩
  have hside1 : ∀ a b : V, a ≠ b →
      (a.val = glue n ∨ ∃ r, r ∉ F₁ ∧ a.val = link (n - 1) r) →
      (b.val = glue n ∨ ∃ r, r ∉ F₁ ∧ b.val = link (n - 1) r) →
      ∃ p : Path a b, Function.Injective p ∧
        ∀ t : unitInterval, t ≠ 0 → t ≠ 1 → ∃ r, (p t).val = link (n - 1) r := by
    intro a b hab ha hb
    let M : ℝ := max M₁ (max (realCoord a.val) (realCoord b.val))
    have ha' : a.val = glue (n - 1) ∨ a.val = glue ((n - 1) + 1) ∨
        ∃ r, a.val = link (n - 1) r := by
      rcases ha with h | ⟨r, -, h⟩
      · exact Or.inr (Or.inl (by simpa using h))
      · exact Or.inr (Or.inr ⟨r, h⟩)
    have hb' : b.val = glue (n - 1) ∨ b.val = glue ((n - 1) + 1) ∨
        ∃ r, b.val = link (n - 1) r := by
      rcases hb with h | ⟨r, -, h⟩
      · exact Or.inr (Or.inl (by simpa using h))
      · exact Or.inr (Or.inr ⟨r, h⟩)
    obtain ⟨p, hp_inj, hp_mid⟩ := linkArc (n - 1) a.val b.val ha' hb'
      (fun h ↦ hab (Subtype.ext h)) M
      (fun r hr ↦ by
        have hrc : realCoord a.val = r := by rw [hr]; rfl
        exact hrc ▸ (le_max_left _ _).trans (le_max_right _ _))
      (fun r hr ↦ by
        have hrc : realCoord b.val = r := by rw [hr]; rfl
        exact hrc ▸ (le_max_right _ _).trans (le_max_right _ _))
    have hp_mem : ∀ t : unitInterval, p t ∈ V := by
      intro t
      by_cases ht0 : t = 0
      · rw [ht0, p.source]; exact a.property
      · by_cases ht1 : t = 1
        · rw [ht1, p.target]; exact b.property
        · rw [hp_mid t ht0 ht1]
          refine Or.inr (Or.inl ⟨M + (t : ℝ), fun hmem ↦ ?_, rfl⟩)
          have htpos : (0 : ℝ) < (t : ℝ) :=
            lt_of_le_of_ne t.property.1 (fun h ↦ ht0 (Subtype.ext h.symm))
          linarith [hM₁ _ hmem, le_max_left M₁ (max (realCoord a.val) (realCoord b.val))]
    let pV : Path a b :=
      { toFun := fun t ↦ ⟨p t, hp_mem t⟩
        continuous_toFun := p.continuous.subtype_mk hp_mem
        source' := Subtype.ext p.source
        target' := Subtype.ext p.target }
    exact ⟨pV, fun s t h ↦ hp_inj (congrArg Subtype.val h), fun t ht0 ht1 ↦
      ⟨M + (t : ℝ), hp_mid t ht0 ht1⟩⟩
  have hside2 : ∀ a b : V, a ≠ b →
      (a.val = glue n ∨ ∃ r, r ∉ F₂ ∧ a.val = link n r) →
      (b.val = glue n ∨ ∃ r, r ∉ F₂ ∧ b.val = link n r) →
      ∃ p : Path a b, Function.Injective p ∧
        ∀ t : unitInterval, t ≠ 0 → t ≠ 1 → ∃ r, (p t).val = link n r := by
    intro a b hab ha hb
    let M : ℝ := max M₂ (max (realCoord a.val) (realCoord b.val))
    have ha' : a.val = glue n ∨ a.val = glue (n + 1) ∨ ∃ r, a.val = link n r := by
      rcases ha with h | ⟨r, -, h⟩
      · exact Or.inl h
      · exact Or.inr (Or.inr ⟨r, h⟩)
    have hb' : b.val = glue n ∨ b.val = glue (n + 1) ∨ ∃ r, b.val = link n r := by
      rcases hb with h | ⟨r, -, h⟩
      · exact Or.inl h
      · exact Or.inr (Or.inr ⟨r, h⟩)
    obtain ⟨p, hp_inj, hp_mid⟩ := linkArc n a.val b.val ha' hb'
      (fun h ↦ hab (Subtype.ext h)) M
      (fun r hr ↦ by
        have hrc : realCoord a.val = r := by rw [hr]; rfl
        exact hrc ▸ (le_max_left _ _).trans (le_max_right _ _))
      (fun r hr ↦ by
        have hrc : realCoord b.val = r := by rw [hr]; rfl
        exact hrc ▸ (le_max_right _ _).trans (le_max_right _ _))
    have hp_mem : ∀ t : unitInterval, p t ∈ V := by
      intro t
      by_cases ht0 : t = 0
      · rw [ht0, p.source]; exact a.property
      · by_cases ht1 : t = 1
        · rw [ht1, p.target]; exact b.property
        · rw [hp_mid t ht0 ht1]
          refine Or.inr (Or.inr ⟨M + (t : ℝ), fun hmem ↦ ?_, rfl⟩)
          have htpos : (0 : ℝ) < (t : ℝ) :=
            lt_of_le_of_ne t.property.1 (fun h ↦ ht0 (Subtype.ext h.symm))
          linarith [hM₂ _ hmem, le_max_left M₂ (max (realCoord a.val) (realCoord b.val))]
    let pV : Path a b :=
      { toFun := fun t ↦ ⟨p t, hp_mem t⟩
        continuous_toFun := p.continuous.subtype_mk hp_mem
        source' := Subtype.ext p.source
        target' := Subtype.ext p.target }
    exact ⟨pV, fun s t h ↦ hp_inj (congrArg Subtype.val h), fun t ht0 ht1 ↦
      ⟨M + (t : ℝ), hp_mid t ht0 ht1⟩⟩
  have hcross : ∀ a b : V,
      (∃ r, r ∉ F₁ ∧ a.val = link (n - 1) r) → (∃ r, r ∉ F₂ ∧ b.val = link n r) →
      ∃ p : Path a b, Function.Injective p := by
    intro a b ha1 hb2
    have hag : a ≠ gV := fun h ↦ by
      obtain ⟨_, -, h1⟩ := ha1
      have := congrArg Subtype.val h
      rw [h1] at this; cases this
    have hgb : gV ≠ b := fun h ↦ by
      obtain ⟨_, -, h2⟩ := hb2
      have := congrArg Subtype.val h
      rw [h2] at this; cases this
    obtain ⟨p, hp_inj, hp_mid⟩ := hside1 a gV hag (Or.inr ha1) (Or.inl rfl)
    obtain ⟨q, hq_inj, hq_mid⟩ := hside2 gV b hgb (Or.inl rfl) (Or.inr hb2)
    refine ⟨p.trans q, injective_path_trans p q hp_inj hq_inj fun s t hst ↦ ?_⟩
    have hval := congrArg Subtype.val hst
    have hside_a : ∀ s', s' ≠ 1 → ∃ r, (p s').val = link (n - 1) r := fun s' hs1 ↦ by
      by_cases hs0 : s' = 0
      · rw [hs0, p.source]; obtain ⟨r, -, hr⟩ := ha1; exact ⟨r, hr⟩
      · exact hp_mid s' hs0 hs1
    have hside_b : ∀ t', t' ≠ 0 → ∃ r, (q t').val = link n r := fun t' ht0 ↦ by
      by_cases ht1 : t' = 1
      · rw [ht1, q.target]; obtain ⟨r, -, hr⟩ := hb2; exact ⟨r, hr⟩
      · exact hq_mid t' ht0 ht1
    have hs1 : s = 1 := by
      by_contra hs1
      obtain ⟨r₁, hr₁⟩ := hside_a s hs1
      by_cases ht0 : t = 0
      · rw [ht0, q.source] at hval; rw [hr₁] at hval; cases hval
      · obtain ⟨r₂, hr₂⟩ := hside_b t ht0
        rw [hr₁, hr₂] at hval; have := (link.inj hval).1; omega
    subst hs1
    rw [p.target] at hst
    exact ⟨rfl, hq_inj (hst.symm.trans q.source.symm)⟩
  refine ⟨V, hVo, Or.inl rfl, hVU, ⟨fun a b hab ↦ ?_⟩⟩
  rcases a.property with ha0 | ha1 | ha2
  · rcases b.property with hb0 | hb1 | hb2
    · exact (hab (Subtype.ext (ha0.trans hb0.symm))).elim
    · obtain ⟨p, hp, -⟩ := hside1 a b hab (Or.inl ha0) (Or.inr hb1); exact ⟨p, hp⟩
    · obtain ⟨p, hp, -⟩ := hside2 a b hab (Or.inl ha0) (Or.inr hb2); exact ⟨p, hp⟩
  · rcases b.property with hb0 | hb1 | hb2
    · obtain ⟨p, hp, -⟩ := hside1 a b hab (Or.inr ha1) (Or.inl hb0); exact ⟨p, hp⟩
    · obtain ⟨p, hp, -⟩ := hside1 a b hab (Or.inr ha1) (Or.inr hb1); exact ⟨p, hp⟩
    · exact hcross a b ha1 hb2
  · rcases b.property with hb0 | hb1 | hb2
    · obtain ⟨p, hp, -⟩ := hside2 a b hab (Or.inr ha2) (Or.inl hb0); exact ⟨p, hp⟩
    · obtain ⟨p, hp⟩ := hcross b a hb1 ha2
      exact ⟨p.symm, fun s t h ↦
        unitInterval.symm_symm s ▸ unitInterval.symm_symm t ▸ congrArg unitInterval.symm (hp h)⟩
    · obtain ⟨p, hp, -⟩ := hside2 a b hab (Or.inr ha2) (Or.inr hb2); exact ⟨p, hp⟩

/-- `CofiniteRealChain` is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    CofiniteRealChain := by
  refine ⟨fun x U hUo hxU ↦ ?_⟩
  cases x with
  | glue n => exact exists_open_injectivelyPathConnected_glue n U hUo hxU
  | link n r₀ =>
    let F : Set ℝ := {r | link n r ∉ U}
    have hF : F.Finite := hUo.2 n r₀ hxU
    let V : Set CofiniteRealChain := {y | ∃ r : ℝ, r ∉ F ∧ y = link n r}
    have hVo : IsOpen V := by
      refine ⟨?_, ?_⟩
      · rintro _ ⟨_, -, h⟩; cases h
      · rintro m a ⟨_, -, h⟩
        have hmn : m = n := (link.inj h).1
        subst hmn
        exact hF.subset fun b hb ↦ by by_contra hnb; exact hb ⟨b, hnb, rfl⟩
    have hxV : link n r₀ ∈ V := ⟨r₀, not_not.mpr hxU, rfl⟩
    have hVU : V ⊆ U := fun _ ⟨_, hr, hy⟩ ↦ hy ▸ not_not.mp hr
    refine ⟨V, hVo, hxV, hVU, ⟨fun a b hab ↦ ?_⟩⟩
    obtain ⟨ra, hra, haeq⟩ := a.property
    obtain ⟨rb, hrb, hbeq⟩ := b.property
    obtain ⟨MF, hMF⟩ := exists_gt_of_finite F hF
    let M : ℝ := max MF (max ra rb)
    obtain ⟨p, hp_inj, hp_mid⟩ := linkArc n a.val b.val
      (Or.inr (Or.inr ⟨ra, haeq⟩)) (Or.inr (Or.inr ⟨rb, hbeq⟩))
      (fun h ↦ hab (Subtype.ext h)) M
      (fun r hr ↦ by
        rw [haeq] at hr
        have hrr : r = ra := (link.inj hr).2.symm
        exact hrr ▸ (le_max_left ra rb).trans (le_max_right MF _))
      (fun r hr ↦ by
        rw [hbeq] at hr
        have hrr : r = rb := (link.inj hr).2.symm
        exact hrr ▸ (le_max_right ra rb).trans (le_max_right MF _))
    have hp_mem : ∀ t : unitInterval, p t ∈ V := by
      intro t
      by_cases ht0 : t = 0
      · rw [ht0, p.source]; exact a.property
      · by_cases ht1 : t = 1
        · rw [ht1, p.target]; exact b.property
        · rw [hp_mid t ht0 ht1]
          refine ⟨M + (t : ℝ), fun hmem ↦ ?_, rfl⟩
          have htpos : (0 : ℝ) < (t : ℝ) :=
            lt_of_le_of_ne t.property.1 (fun h ↦ ht0 (Subtype.ext h.symm))
          linarith [hMF _ hmem, le_max_left MF (max ra rb)]
    let pV : Path a b :=
      { toFun := fun t ↦ ⟨p t, hp_mem t⟩
        continuous_toFun := p.continuous.subtype_mk hp_mem
        source' := Subtype.ext p.source
        target' := Subtype.ext p.target }
    exact ⟨pV, fun s t h ↦ hp_inj (congrArg Subtype.val h)⟩

/-- `CofiniteRealChain` is T₁. -/
theorem t1Space : T1Space CofiniteRealChain := inferInstance

/-- `CofiniteRealChain` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space CofiniteRealChain := CofiniteChain.not_t2Space

/-- `CofiniteRealChain` is not compact. -/
theorem not_compactSpace : ¬CompactSpace CofiniteRealChain := CofiniteChain.not_compactSpace

/-- `CofiniteRealChain` is paracompact. -/
theorem paracompactSpace : ParacompactSpace CofiniteRealChain := inferInstance

/-- `CofiniteRealChain` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace CofiniteRealChain := inferInstance

/-- `CofiniteRealChain` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace CofiniteRealChain :=
  CofiniteChain.not_biconnectedSpace

end CofiniteRealChain

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CofiniteNat
section _Consolidated_004

/-!
# The cofinite topology on the natural numbers

Mathlib's `CofiniteTopology ℕ` is the set of natural numbers with the *cofinite topology*: a set
is open if it is empty or its complement is finite. Its closed sets are the finite sets and the
whole space, so its points are closed and it is T₁. Any two nonempty open sets meet, since each
omits only finitely many points of an infinite set; so it is not Hausdorff, and it is irreducible
and connected. Every subset is compact (Mathlib: the space is Noetherian). It is countable, and the
neighbourhoods of a point are generated by the countably many cofinite sets containing it, so it is
first and second countable.

## Main statements

* `TopologyByExample.CofiniteNat.countable`: the space is countable (by the instance
  `WithTopology.instCountable`).
* `TopologyByExample.CofiniteNat.not_t2Space`: the space is not Hausdorff.
* `TopologyByExample.CofiniteNat.secondCountableTopology`: the space is second countable.
* `TopologyByExample.CofiniteNat.nonempty_inter`: two nonempty open sets meet.
* `TopologyByExample.CofiniteNat.dense_of_infinite`: every infinite subset is dense.
* `TopologyByExample.CofiniteNat.isCompact`: every subset is compact.
* `TopologyByExample.CofiniteNat.tendsto_of_injective`: an injective sequence converges to every
  point.
* `TopologyByExample.CofiniteNat.eq_of_continuous`: every continuous map to a Hausdorff space is
  constant.
* `TopologyByExample.CofiniteNat.locallyConnectedSpace`: the space is locally connected (any two
  nonempty open sets meet, so every open set is connected).
* `TopologyByExample.CofiniteNat.not_forall_joined`,
  `TopologyByExample.CofiniteNat.not_pathConnectedSpace`,
  `TopologyByExample.CofiniteNat.pathComponent_eq_singleton`: the space is not path connected;
  indeed its path components are points, by Sierpiński's theorem (a countable T₁ space has only
  constant paths).

## Tags

cofinite topology, finite complement topology, counterexample, T₁, not Hausdorff, irreducible

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteNat

/-- The cofinite topology on `ℕ` is countable. -/
theorem countable : Countable (CofiniteTopology ℕ) := inferInstance

/-- In the cofinite topology on `ℕ`, two nonempty open sets meet. -/
theorem nonempty_inter {U V : Set (CofiniteTopology ℕ)} (hU : IsOpen U) (hV : IsOpen V)
    (hU' : U.Nonempty) (hV' : V.Nonempty) : (U ∩ V).Nonempty :=
  TopologyByExample.CofiniteTopology.nonempty_inter hU hV hU' hV'

/-- The cofinite topology on `ℕ` is not Hausdorff: two nonempty open sets always meet. -/
theorem not_t2Space : ¬T2Space (CofiniteTopology ℕ) :=
  TopologyByExample.CofiniteTopology.not_t2Space

/-- The neighbourhood filter of a point in the cofinite topology on `ℕ` is countably
generated. -/
instance firstCountableTopology : FirstCountableTopology (CofiniteTopology ℕ) :=
  TopologyByExample.CofiniteTopology.firstCountableTopology

/-- The cofinite topology on `ℕ` is second countable: it is countable and first countable. -/
theorem secondCountableTopology : SecondCountableTopology (CofiniteTopology ℕ) := inferInstance

/-- The cofinite topology on `ℕ` is compact. -/
theorem compactSpace : CompactSpace (CofiniteTopology ℕ) := inferInstance

/-- In the cofinite topology on `ℕ`, every subset is compact. -/
theorem isCompact (s : Set (CofiniteTopology ℕ)) : IsCompact s :=
  NoetherianSpace.isCompact s

/-- The cofinite topology on `ℕ` is connected. -/
theorem connectedSpace : ConnectedSpace (CofiniteTopology ℕ) := inferInstance

/-- In the cofinite topology on `ℕ`, every infinite subset is dense. -/
theorem dense_of_infinite {s : Set (CofiniteTopology ℕ)} (hs : s.Infinite) : Dense s :=
  TopologyByExample.CofiniteTopology.dense_of_infinite hs

/-- In the cofinite topology on `ℕ`, an injective sequence converges to every point. -/
theorem tendsto_of_injective {u : ℕ → CofiniteTopology ℕ} (hu : Function.Injective u)
    (x : CofiniteTopology ℕ) : Tendsto u atTop (𝓝 x) :=
  TopologyByExample.CofiniteTopology.tendsto_of_injective hu x

/-- Every continuous map from the cofinite topology on `ℕ` to a Hausdorff space is constant. -/
theorem eq_of_continuous {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    {f : CofiniteTopology ℕ → Y} (hf : Continuous f) (x y : CofiniteTopology ℕ) : f x = f y :=
  TopologyByExample.CofiniteTopology.eq_of_continuous hf x y

/-! ### Connectedness and paths -/

/-- The cofinite topology on `ℕ` is locally connected: any two nonempty open sets meet, so every
open set is connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  locallyConnectedSpace_of_preirreducibleSpace

/-- The cofinite topology on `ℕ` is not path connected: not every two points are joined by a
path. -/
theorem not_forall_joined : ¬∀ x y : CofiniteTopology ℕ, Joined x y :=
  TopologyByExample.CofiniteTopology.not_forall_joined

/-- The cofinite topology on `ℕ` is not a path-connected space. -/
theorem not_pathConnectedSpace : ¬PathConnectedSpace (CofiniteTopology ℕ) := fun h ↦
  not_forall_joined h.joined

/-- In the cofinite topology on `ℕ`, the path component of a point is that point alone. -/
theorem pathComponent_eq_singleton (x : CofiniteTopology ℕ) : pathComponent x = {x} :=
  pathComponent_eq_singleton_of_countable x

end TopologyByExample.CofiniteNat

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CompactUltrafilterSpaces
section _Consolidated_005

/-!
# Compact T₁ dispersion-free biconnected spaces from a free ultrafilter

This file builds two ZFC compact, T₁, non-Hausdorff, strongly connected, dispersion-free
biconnected spaces using `Filter.hyperfilter ℕ`:

1. `TopologyByExample.CompactUltrafilterTopology`: `Option ℕ`, where a nonempty open set meets
   `ℕ` in a member of `hyperfilter ℕ` and omits only finitely many elements of `ℕ` if it contains
   `none`. It is compact, T₁, non-Hausdorff, hyperconnected (hence locally connected and strongly
   connected), countable (hence totally path disconnected), biconnected, and dispersion-free.
2. `TopologyByExample.CompactUltrafilterDoubledCantor`: `(ℕ ∪ {∞}) ⊔ C ⊔ C` where `C = ℕ → Bool`
   is the Cantor set. Both `range base` (open) and `range dup` carry the Cantor topology, while
   basic neighbourhoods of `dup c` combine `dup '' W`, `base '' (W \ {c})`, and a member of
   `hyperfilter ℕ`. It is compact, T₁, non-Hausdorff, strongly connected, biconnected,
   dispersion-free, and not locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### 1. `CompactUltrafilterTopology` -/

/-- `Option ℕ` equipped with the compact free-ultrafilter topology: a nonempty set is open iff its
trace on `ℕ` lies in `hyperfilter ℕ` and (if `none` belongs to it) is cofinite in `ℕ`. -/
structure CompactUltrafilterTopology : Type where
  /-- The underlying point of `Option ℕ`. -/
  toOption : Option ℕ

namespace CompactUltrafilterTopology

/-- The compactifying point `∞`. -/
def infty : CompactUltrafilterTopology := ⟨none⟩

/-- A natural number point. -/
def nat (n : ℕ) : CompactUltrafilterTopology := ⟨some n⟩

theorem nat_injective : Function.Injective nat := fun _ _ h ↦
  Option.some_injective _ (congrArg toOption h)

theorem nat_ne_infty (n : ℕ) : nat n ≠ infty := fun h ↦
  Option.some_ne_none n (congrArg toOption h)

/-- Topology on `CompactUltrafilterTopology`. -/
instance instTopologicalSpace : TopologicalSpace CompactUltrafilterTopology where
  IsOpen U :=
    U = ∅ ∨ ({n : ℕ | nat n ∈ U} ∈ (hyperfilter ℕ : Filter ℕ) ∧
      (infty ∈ U → {n : ℕ | nat n ∉ U}.Finite))
  isOpen_univ := Or.inr ⟨Filter.univ_mem, fun _ ↦ by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    by_cases hemp : U₁ ∩ U₂ = ∅
    · exact Or.inl hemp
    · rcases h₁ with rfl | ⟨hu₁, hf₁⟩
      · simp at hemp
      · rcases h₂ with rfl | ⟨hu₂, hf₂⟩
        · simp at hemp
        · refine Or.inr ⟨Filter.inter_mem hu₁ hu₂, fun hinf ↦ ?_⟩
          have hsub : {n : ℕ | nat n ∉ U₁ ∩ U₂} ⊆
              {n : ℕ | nat n ∉ U₁} ∪ {n : ℕ | nat n ∉ U₂} := fun n hn ↦
            or_iff_not_imp_left.mpr fun h1 h2 ↦ hn ⟨not_not.mp h1, h2⟩
          exact ((hf₁ hinf.1).union (hf₂ hinf.2)).subset hsub
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | ⟨huU, _⟩
      · exact hxU.elim
      · refine Or.inr ⟨Filter.mem_of_superset huU fun n hn ↦ ⟨U, hUS, hn⟩, fun hinf ↦ ?_⟩
        obtain ⟨V, hVS, hinfV⟩ := hinf
        rcases hS V hVS with rfl | ⟨_, hfV⟩
        · exact hinfV.elim
        · exact (hfV hinfV).subset fun n hn hnV ↦ hn ⟨V, hVS, hnV⟩

theorem isOpen_iff {U : Set CompactUltrafilterTopology} :
    IsOpen U ↔
      U = ∅ ∨ ({n : ℕ | nat n ∈ U} ∈ (hyperfilter ℕ : Filter ℕ) ∧
        (infty ∈ U → {n : ℕ | nat n ∉ U}.Finite)) :=
  Iff.rfl

instance : Nonempty CompactUltrafilterTopology := ⟨infty⟩

instance : Nontrivial CompactUltrafilterTopology := ⟨⟨nat 0, infty, nat_ne_infty 0⟩⟩

instance : Countable CompactUltrafilterTopology :=
  Function.Injective.countable (f := toOption) fun ⟨a⟩ ⟨b⟩ h ↦ by cases h; rfl

/-- `CompactUltrafilterTopology` is T₁. -/
instance t1Space : T1Space CompactUltrafilterTopology := by
  refine ⟨fun ⟨x⟩ ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | none =>
    refine Or.inr ⟨Filter.mem_of_superset Filter.univ_mem fun n _ h ↦ nat_ne_infty n h,
      fun h ↦ (h rfl).elim⟩
  | some m =>
    have hcof : ({n : ℕ | nat n ∉ ({nat m}ᶜ : Set CompactUltrafilterTopology)}).Finite := by
      refine (finite_singleton m).subset fun n hn ↦ ?_
      simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hn
      exact nat_injective hn
    have hmem : {n : ℕ | nat n ∈ ({nat m}ᶜ : Set CompactUltrafilterTopology)} ∈
        (hyperfilter ℕ : Filter ℕ) :=
      hyperfilter_le_cofinite (mem_cofinite.mpr hcof)
    exact Or.inr ⟨hmem, fun _ ↦ hcof⟩

/-- `CompactUltrafilterTopology` is compact. -/
instance compactSpace : CompactSpace CompactUltrafilterTopology := by
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro ι U hUo hUcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (mem_univ infty))
  rcases hUo i₀ with hemp | ⟨_, hfin⟩
  · exact (hemp ▸ hi₀).elim
  · have hfin_pts : (nat '' {n : ℕ | nat n ∉ U i₀}).Finite := (hfin hi₀).image nat
    obtain ⟨s, hs⟩ := hfin_pts.isCompact.elim_finite_subcover U hUo fun x _ ↦ hUcov (mem_univ x)
    classical
    refine ⟨insert i₀ s, fun ⟨x⟩ _ ↦ ?_⟩
    cases x with
    | none => exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    | some n =>
      by_cases hn : nat n ∈ U i₀
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hn⟩
      · obtain ⟨i, his, hni⟩ := mem_iUnion₂.mp (hs ⟨n, hn, rfl⟩)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem his, hni⟩

/-- `CompactUltrafilterTopology` is hyperconnected. -/
instance preirreducibleSpace : PreirreducibleSpace CompactUltrafilterTopology := by
  refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
  rw [univ_inter] at hUne hVne ⊢
  rcases hUo with rfl | ⟨huU, _⟩
  · exact (hUne.ne_empty rfl).elim
  · rcases hVo with rfl | ⟨huV, _⟩
    · exact (hVne.ne_empty rfl).elim
    · obtain ⟨n, hnU, hnV⟩ := Filter.nonempty_of_mem (Filter.inter_mem huU huV)
      exact ⟨nat n, hnU, hnV⟩

/-- `CompactUltrafilterTopology` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space CompactUltrafilterTopology := by
  intro _
  obtain ⟨U, V, hUo, hVo, h0, h1, hdisj⟩ := t2_separation (nat_ne_infty 0)
  obtain ⟨x, hxU, hxV⟩ :=
    PreirreducibleSpace.isPreirreducible_univ U V hUo hVo ⟨nat 0, mem_univ _, h0⟩
      ⟨infty, mem_univ _, h1⟩ |>.imp fun x hx ↦ hx.2
  exact Set.disjoint_left.mp hdisj hxU hxV

/-- `CompactUltrafilterTopology` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace CompactUltrafilterTopology :=
  locallyConnectedSpace_of_preirreducibleSpace

/-- `CompactUltrafilterTopology` is totally path disconnected, being countable and T₁. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace CompactUltrafilterTopology :=
  ⟨fun x _ h ↦ (mem_singleton_iff.mp (pathComponent_eq_singleton_of_countable x ▸ h)).symm⟩

/-- Every nondegenerate connected subset of `CompactUltrafilterTopology` meets `ℕ` in a member of
`hyperfilter ℕ`. -/
private theorem nat_trace_mem_hyperfilter {S : Set CompactUltrafilterTopology}
    (hS : IsPreconnected S) (hnt : ¬S.Subsingleton) :
    {n : ℕ | nat n ∈ S} ∈ (hyperfilter ℕ : Filter ℕ) := by
  by_contra hnot
  have hcompl : {n : ℕ | nat n ∉ S} ∈ (hyperfilter ℕ : Filter ℕ) :=
    (hyperfilter ℕ).mem_or_compl_mem {n : ℕ | nat n ∈ S} |>.resolve_left hnot
  have hno_nat : ∀ k : ℕ, nat k ∉ S := by
    intro k hkS
    let U : Set CompactUltrafilterTopology := nat '' ({n : ℕ | nat n ∉ S} ∪ {k})
    have hUo : IsOpen U := by
      refine Or.inr ⟨Filter.mem_of_superset hcompl fun n hn ↦ ⟨n, Or.inl hn, rfl⟩,
        fun ⟨n, _, hn⟩ ↦ (nat_ne_infty n hn).elim⟩
    have hUS : U ∩ S = {nat k} := by
      ext x
      simp only [U, mem_inter_iff, mem_image, mem_union, mem_ofPred_eq, mem_singleton_iff]
      constructor
      · rintro ⟨⟨n, hn | rfl, rfl⟩, hxS⟩
        · exact (hn hxS).elim
        · rfl
      · rintro rfl
        exact ⟨⟨k, Or.inr rfl, rfl⟩, hkS⟩
    have hclopen : IsOpen ((Subtype.val : S → CompactUltrafilterTopology) ⁻¹' {nat k}) ∧
        IsClosed ((Subtype.val : S → CompactUltrafilterTopology) ⁻¹' {nat k}) := by
      refine ⟨?_, isClosed_singleton.preimage continuous_subtypeVal⟩
      have heq : (Subtype.val : S → CompactUltrafilterTopology) ⁻¹' {nat k} =
          (Subtype.val : S → CompactUltrafilterTopology) ⁻¹' U := by
        ext ⟨y, hy⟩
        simp only [mem_preimage, mem_singleton_iff]
        constructor
        · intro h; rw [h]; exact ⟨k, Or.inr rfl, rfl⟩
        · intro h; exact mem_singleton_iff.mp (hUS ▸ ⟨h, hy⟩)
      rw [heq]
      exact hUo.preimage continuous_subtypeVal
    have hpcS : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
    rcases isClopen_iff.mp ⟨hclopen.2, hclopen.1⟩ with hemp | huniv
    · have : (⟨nat k, hkS⟩ : S) ∈ (∅ : Set S) := hemp ▸ rfl
      exact this
    · apply hnt
      intro a ha b hb
      have ha' : a = nat k := by
        have : (⟨a, ha⟩ : S) ∈ Subtype.val ⁻¹' ({nat k} : Set CompactUltrafilterTopology) := by
          rw [huniv]; trivial
        exact this
      have hb' : b = nat k := by
        have : (⟨b, hb⟩ : S) ∈ Subtype.val ⁻¹' ({nat k} : Set CompactUltrafilterTopology) := by
          rw [huniv]; trivial
        exact this
      exact ha'.trans hb'.symm
  apply hnt
  intro a ha b hb
  cases a with | mk oa =>
  cases b with | mk ob =>
  cases oa with
  | some m => exact (hno_nat m ha).elim
  | none =>
    cases ob with
    | some m => exact (hno_nat m hb).elim
    | none => rfl

/-- `CompactUltrafilterTopology` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace CompactUltrafilterTopology := by
  have : PreconnectedSpace CompactUltrafilterTopology := inferInstance
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra h
  push Not at h
  have hSm := nat_trace_mem_hyperfilter hS (not_subsingleton_iff.mpr h.1)
  have hTm := nat_trace_mem_hyperfilter hT (not_subsingleton_iff.mpr h.2)
  obtain ⟨n, hnS, hnT⟩ := Filter.nonempty_of_mem (Filter.inter_mem hSm hTm)
  exact Set.disjoint_left.mp hdisj hnS hnT

/-- `CompactUltrafilterTopology` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint CompactUltrafilterTopology := by
  intro ⟨p, hp⟩
  let A : Set CompactUltrafilterTopology := {x | x ≠ p ∧ x ≠ infty}
  have hAsub : A ⊆ {p}ᶜ := fun _ hx ↦ hx.1
  have hApc : IsPreconnected A := by
    intro U V hUo hVo _ ⟨x, hxA, hxU⟩ ⟨y, hyA, hyV⟩
    rcases hUo with rfl | ⟨huU, _⟩
    · exact hxU.elim
    · rcases hVo with rfl | ⟨huV, _⟩
      · exact hyV.elim
      · have hne_p : {n : ℕ | nat n ≠ p} ∈ (hyperfilter ℕ : Filter ℕ) := by
          cases p with | mk op =>
          cases op with
          | none =>
            exact Filter.mem_of_superset Filter.univ_mem fun n _ ↦ nat_ne_infty n
          | some m =>
            have hcof : ({n : ℕ | nat n ≠ ⟨some m⟩}ᶜ : Set ℕ).Finite := by
              refine (finite_singleton m).subset fun n hn ↦ ?_
              simp only [mem_compl_iff, mem_ofPred_eq, not_not] at hn
              exact nat_injective hn
            exact hyperfilter_le_cofinite (mem_cofinite.mpr hcof)
        obtain ⟨n, ⟨hnU, hnV⟩, hnp⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem huU huV) hne_p)
        exact ⟨nat n, ⟨hnp, nat_ne_infty n⟩, hnU, hnV⟩
  have hAnt : ¬A.Subsingleton := by
    intro hs
    have hinf : ({n : ℕ | nat n ≠ p}).Infinite := by
      cases p with | mk op =>
      cases op with
      | none => exact infinite_univ.mono fun n _ ↦ nat_ne_infty n
      | some m =>
        have : {n : ℕ | nat n ≠ ⟨some m⟩} = ({m}ᶜ : Set ℕ) := by
          ext n; simp [nat]
        rw [this]
        exact (finite_singleton m).infinite_compl
    obtain ⟨n₁, hn₁⟩ := hinf.nonempty
    obtain ⟨n₂, hn₂, hne⟩ := (hinf.sdiff (finite_singleton n₁)).nonempty
    exact hne (nat_injective (hs ⟨hn₂, nat_ne_infty n₂⟩ ⟨hn₁, nat_ne_infty n₁⟩))
  exact hAnt (hp A hAsub hApc)

end CompactUltrafilterTopology

/-! ### 2. `CompactUltrafilterDoubledCantor` -/

/-- `(ℕ ∪ {∞}) ⊔ C ⊔ C` (`C = ℕ → Bool`), giving a ZFC compact, T₁, non-Hausdorff, strongly
connected, dispersion-free biconnected, non-locally-connected space. -/
inductive CompactUltrafilterDoubledCantor : Type where
  /-- The compactifying point for the ultrafilter piece `ℕ`. -/
  | infty
  /-- A point of the free-ultrafilter copy of `ℕ`. -/
  | nat (n : ℕ)
  /-- A point of the open Cantor set copy `C_base`. -/
  | base (c : ℕ → Bool)
  /-- A point of the duplicate Cantor set copy `C_dup`. -/
  | dup (c : ℕ → Bool)

namespace CompactUltrafilterDoubledCantor

/-- Topology on `CompactUltrafilterDoubledCantor`. -/
instance instTopologicalSpace : TopologicalSpace CompactUltrafilterDoubledCantor where
  IsOpen U :=
    ((∃ n : ℕ, nat n ∈ U) → {n : ℕ | nat n ∈ U} ∈ (hyperfilter ℕ : Filter ℕ)) ∧
    (infty ∈ U → {n : ℕ | nat n ∉ U}.Finite) ∧
    IsOpen (base ⁻¹' U) ∧
    (∀ c : ℕ → Bool, dup c ∈ U →
      ∃ W : Set (ℕ → Bool), IsOpen W ∧ c ∈ W ∧
        (∀ c' ∈ W, dup c' ∈ U) ∧
        (∀ c' ∈ W, c' ≠ c → base c' ∈ U) ∧
        {n : ℕ | nat n ∈ U} ∈ (hyperfilter ℕ : Filter ℕ))
  isOpen_univ :=
    ⟨fun _ ↦ Filter.univ_mem, fun _ ↦ by simp, isOpen_univ,
     fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _,
       fun _ _ _ ↦ mem_univ _, Filter.univ_mem⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun ⟨n, hn⟩ ↦ Filter.inter_mem (h₁.1 ⟨n, hn.1⟩) (h₂.1 ⟨n, hn.2⟩),
      fun hinf ↦ ?_, h₁.2.2.1.inter h₂.2.2.1, fun c hc ↦ ?_⟩
    · have hsub : {n : ℕ | nat n ∉ U₁ ∩ U₂} ⊆
          {n : ℕ | nat n ∉ U₁} ∪ {n : ℕ | nat n ∉ U₂} := fun n hn ↦
        or_iff_not_imp_left.mpr fun h1 h2 ↦ hn ⟨not_not.mp h1, h2⟩
      exact ((h₁.2.1 hinf.1).union (h₂.2.1 hinf.2)).subset hsub
    · obtain ⟨W₁, hW₁o, hcW₁, hd₁, hb₁, hu₁⟩ := h₁.2.2.2 c hc.1
      obtain ⟨W₂, hW₂o, hcW₂, hd₂, hb₂, hu₂⟩ := h₂.2.2.2 c hc.2
      exact ⟨W₁ ∩ W₂, hW₁o.inter hW₂o, ⟨hcW₁, hcW₂⟩,
        fun c' hc' ↦ ⟨hd₁ c' hc'.1, hd₂ c' hc'.2⟩,
        fun c' hc' hne ↦ ⟨hb₁ c' hc'.1 hne, hb₂ c' hc'.2 hne⟩,
        Filter.inter_mem hu₁ hu₂⟩
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨n, U, hUS, hnU⟩ ↦
        Filter.mem_of_superset ((hS U hUS).1 ⟨n, hnU⟩) fun k hk ↦ ⟨U, hUS, hk⟩,
      fun ⟨U, hUS, hinfU⟩ ↦ ((hS U hUS).2.1 hinfU).subset fun k hk hkU ↦ hk ⟨U, hUS, hkU⟩,
      by rw [preimage_sUnion]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).2.2.1,
      fun c ⟨U, hUS, hcU⟩ ↦ ?_⟩
    obtain ⟨W, hWo, hcW, hd, hb, hu⟩ := (hS U hUS).2.2.2 c hcU
    exact ⟨W, hWo, hcW, fun c' hc' ↦ ⟨U, hUS, hd c' hc'⟩,
      fun c' hc' hne ↦ ⟨U, hUS, hb c' hc' hne⟩,
      Filter.mem_of_superset hu fun k hk ↦ ⟨U, hUS, hk⟩⟩

theorem isOpen_iff {U : Set CompactUltrafilterDoubledCantor} :
    IsOpen U ↔
      ((∃ n : ℕ, nat n ∈ U) → {n : ℕ | nat n ∈ U} ∈ (hyperfilter ℕ : Filter ℕ)) ∧
      (infty ∈ U → {n : ℕ | nat n ∉ U}.Finite) ∧
      IsOpen (base ⁻¹' U) ∧
      (∀ c : ℕ → Bool, dup c ∈ U →
        ∃ W : Set (ℕ → Bool), IsOpen W ∧ c ∈ W ∧
          (∀ c' ∈ W, dup c' ∈ U) ∧
          (∀ c' ∈ W, c' ≠ c → base c' ∈ U) ∧
          {n : ℕ | nat n ∈ U} ∈ (hyperfilter ℕ : Filter ℕ)) :=
  Iff.rfl

instance : Nonempty CompactUltrafilterDoubledCantor := ⟨infty⟩

instance : Nontrivial CompactUltrafilterDoubledCantor := ⟨⟨infty, nat 0, fun h ↦ by cases h⟩⟩

/-- `base : (ℕ → Bool) → CompactUltrafilterDoubledCantor` is continuous. -/
theorem continuous_base : Continuous base :=
  continuous_def.mpr fun _ hU ↦ hU.2.2.1

/-- `dup : (ℕ → Bool) → CompactUltrafilterDoubledCantor` is continuous. -/
theorem continuous_dup : Continuous dup := by
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  intro c hc
  obtain ⟨W, hWo, hcW, hd, -, -⟩ := hU.2.2.2 c hc
  exact ⟨W, hd, hWo, hcW⟩

/-- `CompactUltrafilterDoubledCantor` is T₁. -/
instance t1Space : T1Space CompactUltrafilterDoubledCantor := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | infty =>
    have hnat_mem : {n : ℕ | nat n ∈ ({infty}ᶜ : Set CompactUltrafilterDoubledCantor)} ∈
        (hyperfilter ℕ : Filter ℕ) :=
      Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    have hbase : base ⁻¹' ({infty}ᶜ : Set CompactUltrafilterDoubledCantor) = univ := by
      ext c; simp
    refine ⟨fun _ ↦ hnat_mem, fun h ↦ (h rfl).elim, hbase ▸ isOpen_univ,
      fun c _ ↦ ⟨univ, isOpen_univ, mem_univ c, (fun _ _ h ↦ by cases h),
        (fun _ _ _ h ↦ by cases h), hnat_mem⟩⟩
  | nat m =>
    have hcof : ({n : ℕ | nat n ∉ ({nat m}ᶜ : Set CompactUltrafilterDoubledCantor)}).Finite := by
      refine (finite_singleton m).subset fun n hn ↦ ?_
      simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not, nat.injEq] at hn
      exact hn
    have hmem : {n : ℕ | nat n ∈ ({nat m}ᶜ : Set CompactUltrafilterDoubledCantor)} ∈
        (hyperfilter ℕ : Filter ℕ) :=
      hyperfilter_le_cofinite (mem_cofinite.mpr hcof)
    have hbase : base ⁻¹' ({nat m}ᶜ : Set CompactUltrafilterDoubledCantor) = univ := by
      ext c; simp
    refine ⟨fun _ ↦ hmem, fun _ ↦ hcof, hbase ▸ isOpen_univ,
      fun c _ ↦ ⟨univ, isOpen_univ, mem_univ c, (fun _ _ h ↦ by cases h),
        (fun _ _ _ h ↦ by cases h), hmem⟩⟩
  | base c₀ =>
    have hnat_mem : {n : ℕ | nat n ∈ ({base c₀}ᶜ : Set CompactUltrafilterDoubledCantor)} ∈
        (hyperfilter ℕ : Filter ℕ) :=
      Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    refine ⟨fun _ ↦ hnat_mem, fun _ ↦ by simp,
      by
        have heq : base ⁻¹' ({base c₀}ᶜ : Set CompactUltrafilterDoubledCantor) = {c₀}ᶜ := by
          ext c; simp
        rw [heq]; exact isClosed_singleton.isOpen_compl,
      fun c _ ↦ ?_⟩
    by_cases hcc : c = c₀
    · subst hcc
      exact ⟨univ, isOpen_univ, mem_univ c, (fun _ _ h ↦ by cases h),
        (fun c' _ hne h ↦ hne (base.inj h)), hnat_mem⟩
    · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc, (fun _ _ h ↦ by cases h),
        (fun c' hc' _ h ↦ hc' (base.inj h)), hnat_mem⟩
  | dup c₀ =>
    have hnat_mem : {n : ℕ | nat n ∈ ({dup c₀}ᶜ : Set CompactUltrafilterDoubledCantor)} ∈
        (hyperfilter ℕ : Filter ℕ) :=
      Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    have hbase : base ⁻¹' ({dup c₀}ᶜ : Set CompactUltrafilterDoubledCantor) = univ := by
      ext c; simp
    refine ⟨fun _ ↦ hnat_mem, fun _ ↦ by simp, hbase ▸ isOpen_univ, fun c hc ↦ ?_⟩
    have hcc : c ≠ c₀ := fun h ↦ hc (congrArg dup h)
    exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc, fun c' hc' h ↦ hc' (dup.inj h),
      (fun _ _ _ h ↦ by cases h), hnat_mem⟩

/-- `CompactUltrafilterDoubledCantor` is compact. -/
instance compactSpace : CompactSpace CompactUltrafilterDoubledCantor := by
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro ι U hUo hUcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (mem_univ infty))
  have hfin_nat : (nat '' {n : ℕ | nat n ∉ U i₀}).Finite := (hUo i₀).2.1 hi₀ |>.image nat
  obtain ⟨s₁, hs₁⟩ := hfin_nat.isCompact.elim_finite_subcover U hUo fun x _ ↦ hUcov (mem_univ x)
  have hcomp_base : IsCompact (range base) := by
    rw [← image_univ]; exact isCompact_univ.image continuous_base
  obtain ⟨s₂, hs₂⟩ := hcomp_base.elim_finite_subcover U hUo fun x _ ↦ hUcov (mem_univ x)
  have hcomp_dup : IsCompact (range dup) := by
    rw [← image_univ]; exact isCompact_univ.image continuous_dup
  obtain ⟨s₃, hs₃⟩ := hcomp_dup.elim_finite_subcover U hUo fun x _ ↦ hUcov (mem_univ x)
  classical
  refine ⟨insert i₀ (s₁ ∪ s₂ ∪ s₃), fun x _ ↦ ?_⟩
  cases x with
  | infty => exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  | nat n =>
    by_cases hn : nat n ∈ U i₀
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hn⟩
    · obtain ⟨i, hi, hni⟩ := mem_iUnion₂.mp (hs₁ ⟨n, hn, rfl⟩)
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem
        (Finset.mem_union_left _ (Finset.mem_union_left _ hi)), hni⟩
  | base c =>
    obtain ⟨i, hi, hci⟩ := mem_iUnion₂.mp (hs₂ ⟨c, rfl⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem
      (Finset.mem_union_left _ (Finset.mem_union_right _ hi)), hci⟩
  | dup c =>
    obtain ⟨i, hi, hci⟩ := mem_iUnion₂.mp (hs₃ ⟨c, rfl⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem (Finset.mem_union_right _ hi), hci⟩

/-- `CompactUltrafilterDoubledCantor` is not Hausdorff: `nat 0` and `nat 1` cannot be separated. -/
theorem not_t2Space : ¬T2Space CompactUltrafilterDoubledCantor := by
  intro _
  obtain ⟨U, V, hUo, hVo, h0, h1, hdisj⟩ := t2_separation (show nat 0 ≠ nat 1 by simp)
  obtain ⟨n, hnU, hnV⟩ := Filter.nonempty_of_mem (Filter.inter_mem (hUo.1 ⟨0, h0⟩) (hVo.1 ⟨1, h1⟩))
  exact Set.disjoint_left.mp hdisj hnU hnV

/-- `ℕ → Bool` has no isolated points. -/
private theorem cantor_exists_ne_of_isOpen {W : Set (ℕ → Bool)} (hWo : IsOpen W)
    {c : ℕ → Bool} (hcW : c ∈ W) : ∃ c' ∈ W, c' ≠ c := by
  obtain ⟨I, U, hUo, hsub⟩ := isOpen_pi_iff.mp hWo c hcW
  let N : ℕ := I.sup id + 1
  have hN : N ∉ I := fun h ↦ by
    have : N ≤ I.sup id := Finset.le_sup (f := id) h
    omega
  let c' : ℕ → Bool := Function.update c N (!c N)
  refine ⟨c', hsub ?_, fun h ↦ ?_⟩
  · intro i hi
    have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
    simpa [c', hiN] using (hUo i hi).2
  · have := congrFun h N
    simp [c'] at this

/-- `CompactUltrafilterDoubledCantor` is strongly connected. -/
instance stronglyConnectedSpace : StronglyConnectedSpace CompactUltrafilterDoubledCantor := by
  refine ⟨fun f x y ↦ ?_⟩
  have hnat : ∀ n : ℕ, f (nat n) = f (nat 0) := by
    intro n
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hfn, hf0, hdisj⟩ := t2_separation hne
    obtain ⟨k, hk1, hk2⟩ :=
      Filter.nonempty_of_mem (Filter.inter_mem ((hUo.preimage f.continuous).1 ⟨n, hfn⟩)
        ((hVo.preimage f.continuous).1 ⟨0, hf0⟩))
    exact Set.disjoint_left.mp hdisj hk1 hk2
  have hinfty : f infty = f (nat 0) := by
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hfi, hf0, hdisj⟩ := t2_separation hne
    have hfin : ({n : ℕ | f (nat n) ∈ U}ᶜ : Set ℕ).Finite := (hUo.preimage f.continuous).2.1 hfi
    have hu := (hVo.preimage f.continuous).1 ⟨0, hf0⟩
    have hcof : {n : ℕ | f (nat n) ∈ U} ∈ (hyperfilter ℕ : Filter ℕ) :=
      hyperfilter_le_cofinite (mem_cofinite.mpr hfin)
    obtain ⟨k, hk1, hk2⟩ := Filter.nonempty_of_mem (Filter.inter_mem hcof hu)
    exact Set.disjoint_left.mp hdisj hk1 hk2
  have hdup : ∀ c : ℕ → Bool, f (dup c) = f (nat 0) := by
    intro c
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hfc, hf0, hdisj⟩ := t2_separation hne
    obtain ⟨-, -, -, -, -, huU⟩ := (hUo.preimage f.continuous).2.2.2 c hfc
    have huV := (hVo.preimage f.continuous).1 ⟨0, hf0⟩
    obtain ⟨k, hk1, hk2⟩ := Filter.nonempty_of_mem (Filter.inter_mem huU huV)
    exact Set.disjoint_left.mp hdisj hk1 hk2
  have hbase : ∀ c : ℕ → Bool, f (base c) = f (nat 0) := by
    intro c
    rw [← hdup c]
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hfb, hfd, hdisj⟩ := t2_separation hne
    have hWb : IsOpen (base ⁻¹' (f ⁻¹' U)) := (hUo.preimage f.continuous).2.2.1
    obtain ⟨Wd, hWdo, hcWd, -, hbd, -⟩ := (hVo.preimage f.continuous).2.2.2 c hfd
    obtain ⟨c', ⟨hc'b, hc'd⟩, hne'⟩ := cantor_exists_ne_of_isOpen (hWb.inter hWdo) ⟨hfb, hcWd⟩
    exact Set.disjoint_left.mp hdisj hc'b (hbd c' hc'd hne')
  have hall : ∀ z : CompactUltrafilterDoubledCantor, f z = f (nat 0) := fun z ↦ by
    cases z with
    | infty => exact hinfty
    | nat n => exact hnat n
    | base c => exact hbase c
    | dup c => exact hdup c
  exact (hall x).trans (hall y).symm

/-- Coordinate slices of `ℕ → Bool` are open. -/
private theorem isOpen_coord_eq (k : ℕ) (b : Bool) : IsOpen {c : ℕ → Bool | c k = b} :=
  (isOpen_discrete ({b} : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) k)

/-- Complements of coordinate slices of `ℕ → Bool` are open. -/
private theorem isOpen_coord_ne (k : ℕ) (b : Bool) : IsOpen {c : ℕ → Bool | c k ≠ b} :=
  (isOpen_discrete ({b}ᶜ : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) k)

/-- Lifting an open Cantor subset along both `base` and `dup` together with a hyperfilter subset
of `ℕ` produces an open set of `CompactUltrafilterDoubledCantor`. -/
private theorem isOpen_cantor_union_nat {W : Set (ℕ → Bool)} (hWo : IsOpen W)
    {A : Set ℕ} (hA : A ∈ (hyperfilter ℕ : Filter ℕ)) :
    IsOpen (base '' W ∪ dup '' W ∪ nat '' A) := by
  refine ⟨fun _ ↦ Filter.mem_of_superset hA fun n hn ↦ Or.inr ⟨n, hn, rfl⟩,
    (fun h ↦ by rcases h with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩ <;> cases h),
    ?_, fun c hc ↦ ?_⟩
  · have heq : base ⁻¹' (base '' W ∪ dup '' W ∪ nat '' A) = W := by
      ext c
      simp only [mem_preimage, mem_union, mem_image]
      constructor
      · rintro ((⟨c', hc', h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩)
        · exact base.inj h ▸ hc'
        · cases h
        · cases h
      · intro hc; exact Or.inl (Or.inl ⟨c, hc, rfl⟩)
    rw [heq]; exact hWo
  · have hcW : c ∈ W := by
      rcases hc with (⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, _, h⟩
      · cases h
      · exact dup.inj h ▸ hc'
      · cases h
    exact ⟨W, hWo, hcW, fun c' hc' ↦ Or.inl (Or.inr ⟨c', hc', rfl⟩),
      fun c' hc' _ ↦ Or.inl (Or.inl ⟨c', hc', rfl⟩),
      Filter.mem_of_superset hA fun n hn ↦ Or.inr ⟨n, hn, rfl⟩⟩

/-- `CompactUltrafilterDoubledCantor` is not locally connected: `range base` is an open totally
disconnected subspace with no isolated points. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CompactUltrafilterDoubledCantor := by
  intro hLC
  have hopen_base : IsOpen (range base) := by
    have hbase : base ⁻¹' (range base) = univ := by ext c; simp
    exact ⟨(fun ⟨_, _, h⟩ ↦ by cases h), (fun ⟨_, h⟩ ↦ by cases h), hbase ▸ isOpen_univ,
      (fun _ ⟨_, h⟩ ↦ by cases h)⟩
  let c₀ : ℕ → Bool := fun _ ↦ false
  obtain ⟨V, ⟨hVo, hc₀V, hVconn⟩, hVsub⟩ :=
    (hLC.open_connected_basis (base c₀)).mem_iff.mp (hopen_base.mem_nhds ⟨c₀, rfl⟩)
  have hVpre_open : IsOpen (base ⁻¹' V) := hVo.2.2.1
  obtain ⟨c₁, hc₁V, hc₁ne⟩ := cantor_exists_ne_of_isOpen hVpre_open hc₀V
  -- `ℕ → Bool` is totally disconnected, so `base ⁻¹' V` cannot be preconnected
  obtain ⟨k, hk⟩ : ∃ k : ℕ, c₁ k ≠ c₀ k := by
    by_contra h; push Not at h; exact hc₁ne (funext h)
  let G : Set CompactUltrafilterDoubledCantor := base '' {c : ℕ → Bool | c k = c₀ k}
  let H : Set CompactUltrafilterDoubledCantor := base '' {c : ℕ → Bool | c k ≠ c₀ k}
  have hGo : IsOpen G := by
    refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h), (fun ⟨_, _, h⟩ ↦ by cases h), ?_,
      (fun _ ⟨_, _, h⟩ ↦ by cases h)⟩
    have heq : base ⁻¹' G = {c : ℕ → Bool | c k = c₀ k} := by
      ext c; simp [G]
    rw [heq]
    exact isOpen_coord_eq k (c₀ k)
  have hHo : IsOpen H := by
    refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h), (fun ⟨_, _, h⟩ ↦ by cases h), ?_,
      (fun _ ⟨_, _, h⟩ ↦ by cases h)⟩
    have heq : base ⁻¹' H = {c : ℕ → Bool | c k ≠ c₀ k} := by
      ext c; simp [H]
    rw [heq]
    exact isOpen_coord_ne k (c₀ k)
  have hcov : V ⊆ G ∪ H := by
    intro x hxV
    obtain ⟨c, rfl⟩ := hVsub hxV
    by_cases h : c k = c₀ k
    · exact Or.inl ⟨c, h, rfl⟩
    · exact Or.inr ⟨c, h, rfl⟩
  obtain ⟨x, -, hxG, hxH⟩ := hVconn.isPreconnected G H hGo hHo hcov
    ⟨base c₀, hc₀V, c₀, rfl, rfl⟩ ⟨base c₁, hc₁V, c₁, hk, rfl⟩
  obtain ⟨c, hc1, rfl⟩ := hxG
  obtain ⟨c', hc2, heq⟩ := hxH
  exact hc2 (base.inj heq ▸ hc1)

/-- Every nondegenerate connected subset of `CompactUltrafilterDoubledCantor` meets `ℕ` in a
member of `hyperfilter ℕ`. -/
private theorem nat_trace_mem_hyperfilter {S : Set CompactUltrafilterDoubledCantor}
    (hS : IsPreconnected S) (hnt : ¬S.Subsingleton) :
    {n : ℕ | nat n ∈ S} ∈ (hyperfilter ℕ : Filter ℕ) := by
  by_contra hnot
  have hA : {n : ℕ | nat n ∉ S} ∈ (hyperfilter ℕ : Filter ℕ) :=
    (hyperfilter ℕ).mem_or_compl_mem {n : ℕ | nat n ∈ S} |>.resolve_left hnot
  have hpcS : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  have hno_iso : ∀ x ∈ S, ∀ U : Set CompactUltrafilterDoubledCantor,
      IsOpen U → U ∩ S = {x} → False := by
    intro x hxS U hUo hUS
    have hclopen : IsClopen ((Subtype.val : S → CompactUltrafilterDoubledCantor) ⁻¹' {x}) := by
      refine ⟨isClosed_singleton.preimage continuous_subtypeVal, ?_⟩
      have heq : (Subtype.val : S → CompactUltrafilterDoubledCantor) ⁻¹' {x} =
          (Subtype.val : S → CompactUltrafilterDoubledCantor) ⁻¹' U := by
        ext ⟨y, hy⟩
        simp only [mem_preimage, mem_singleton_iff]
        exact ⟨fun h ↦ h ▸ (hUS ▸ mem_singleton x).1, fun h ↦ mem_singleton_iff.mp (hUS ▸ ⟨h, hy⟩)⟩
      rw [heq]
      exact hUo.preimage continuous_subtypeVal
    rcases isClopen_iff.mp hclopen with hemp | huniv
    · have : (⟨x, hxS⟩ : S) ∈ (∅ : Set S) := by rw [← hemp]; rfl
      exact this
    · apply hnt
      intro a ha b hb
      have ha' : a = x := by
        have : (⟨a, ha⟩ : S) ∈ Subtype.val ⁻¹' ({x} : Set CompactUltrafilterDoubledCantor) := by
          rw [huniv]; trivial
        exact this
      have hb' : b = x := by
        have : (⟨b, hb⟩ : S) ∈ Subtype.val ⁻¹' ({x} : Set CompactUltrafilterDoubledCantor) := by
          rw [huniv]; trivial
        exact this
      exact ha'.trans hb'.symm
  -- Step 1: S ∩ range nat = ∅
  have hno_nat : ∀ k : ℕ, nat k ∉ S := by
    intro k hkS
    let U : Set CompactUltrafilterDoubledCantor := nat '' ({n : ℕ | nat n ∉ S} ∪ {k})
    have hUo : IsOpen U := by
      refine ⟨fun _ ↦ Filter.mem_of_superset hA fun n hn ↦ ⟨n, Or.inl hn, rfl⟩,
        (fun ⟨_, _, h⟩ ↦ by cases h), by
          have : base ⁻¹' U = ∅ := by ext c; simp [U]
          rw [this]; exact isOpen_empty,
        (fun _ ⟨_, _, h⟩ ↦ by cases h)⟩
    refine hno_iso (nat k) hkS U hUo ?_
    ext x
    simp only [U, mem_inter_iff, mem_image, mem_union, mem_ofPred_eq, mem_singleton_iff]
    constructor
    · rintro ⟨⟨n, hn | rfl, rfl⟩, hxS⟩
      · exact (hn hxS).elim
      · rfl
    · rintro rfl; exact ⟨⟨k, Or.inr rfl, rfl⟩, hkS⟩
  -- Step 2: infty ∉ S
  have hno_infty : infty ∉ S := by
    intro hinfS
    let U : Set CompactUltrafilterDoubledCantor := insert infty (range nat)
    have hUo : IsOpen U := by
      refine ⟨fun _ ↦ Filter.mem_of_superset Filter.univ_mem fun n _ ↦ Or.inr ⟨n, rfl⟩,
        fun _ ↦ finite_empty.subset fun n hn ↦ (hn (Or.inr ⟨n, rfl⟩)).elim,
        by
          have : base ⁻¹' U = ∅ := by ext c; simp [U]
          rw [this]; exact isOpen_empty,
        (fun _ h ↦ by rcases h with h | ⟨_, h⟩ <;> cases h)⟩
    refine hno_iso infty hinfS U hUo ?_
    ext x
    simp only [U, mem_inter_iff, mem_insert_iff, mem_range, mem_singleton_iff]
    constructor
    · rintro ⟨rfl | ⟨n, rfl⟩, hxS⟩
      · rfl
      · exact (hno_nat n hxS).elim
    · rintro rfl; exact ⟨Or.inl rfl, hinfS⟩
  -- Step 3: S ⊆ range base ∪ range dup; clopen slices of ℕ → Bool force constant coordinate
  have hS_cantor : ∀ x ∈ S, ∃ c : ℕ → Bool, x = base c ∨ x = dup c := by
    intro x hxS
    cases x with
    | infty => exact (hno_infty hxS).elim
    | nat n => exact (hno_nat n hxS).elim
    | base c => exact ⟨c, Or.inl rfl⟩
    | dup c => exact ⟨c, Or.inr rfl⟩
  let coord : CompactUltrafilterDoubledCantor → (ℕ → Bool) := fun
    | .base c => c
    | .dup c => c
    | _ => fun _ ↦ false
  have hcoord_const : ∀ x ∈ S, ∀ y ∈ S, coord x = coord y := by
    intro x hxS y hyS
    funext k
    by_contra hne
    let U₁ : Set CompactUltrafilterDoubledCantor :=
      base '' {c : ℕ → Bool | c k = coord x k} ∪
        dup '' {c : ℕ → Bool | c k = coord x k} ∪
        nat '' {n : ℕ | nat n ∉ S}
    let U₂ : Set CompactUltrafilterDoubledCantor :=
      base '' {c : ℕ → Bool | c k ≠ coord x k} ∪
        dup '' {c : ℕ → Bool | c k ≠ coord x k} ∪
        nat '' {n : ℕ | nat n ∉ S}
    have hU₁o : IsOpen U₁ := isOpen_cantor_union_nat (isOpen_coord_eq k (coord x k)) hA
    have hU₂o : IsOpen U₂ := isOpen_cantor_union_nat (isOpen_coord_ne k (coord x k)) hA
    have hcov : S ⊆ U₁ ∪ U₂ := fun z hzS ↦ by
      obtain ⟨c, rfl | rfl⟩ := hS_cantor z hzS
      · by_cases h : c k = coord x k
        · exact Or.inl (Or.inl (Or.inl ⟨c, h, rfl⟩))
        · exact Or.inr (Or.inl (Or.inl ⟨c, h, rfl⟩))
      · by_cases h : c k = coord x k
        · exact Or.inl (Or.inl (Or.inr ⟨c, h, rfl⟩))
        · exact Or.inr (Or.inl (Or.inr ⟨c, h, rfl⟩))
    have hxU₁ : x ∈ U₁ := by
      obtain ⟨c, rfl | rfl⟩ := hS_cantor x hxS
      · exact Or.inl (Or.inl ⟨c, rfl, rfl⟩)
      · exact Or.inl (Or.inr ⟨c, rfl, rfl⟩)
    have hyU₂ : y ∈ U₂ := by
      obtain ⟨c, rfl | rfl⟩ := hS_cantor y hyS
      · exact Or.inl (Or.inl ⟨c, Ne.symm hne, rfl⟩)
      · exact Or.inl (Or.inr ⟨c, Ne.symm hne, rfl⟩)
    obtain ⟨z, hzS, hz₁, hz₂⟩ := hS U₁ U₂ hU₁o hU₂o hcov ⟨x, hxS, hxU₁⟩ ⟨y, hyS, hyU₂⟩
    obtain ⟨c, rfl | rfl⟩ := hS_cantor z hzS
    · have h1 : c k = coord x k := by
        rcases hz₁ with (⟨c', hc', h⟩ | ⟨_, -, h⟩) | ⟨_, -, h⟩
        · exact base.inj h ▸ hc'
        · cases h
        · cases h
      have h2 : c k ≠ coord x k := by
        rcases hz₂ with (⟨c', hc', h⟩ | ⟨_, -, h⟩) | ⟨_, -, h⟩
        · exact base.inj h ▸ hc'
        · cases h
        · cases h
      exact h2 h1
    · have h1 : c k = coord x k := by
        rcases hz₁ with (⟨_, -, h⟩ | ⟨c', hc', h⟩) | ⟨_, -, h⟩
        · cases h
        · exact dup.inj h ▸ hc'
        · cases h
      have h2 : c k ≠ coord x k := by
        rcases hz₂ with (⟨_, -, h⟩ | ⟨c', hc', h⟩) | ⟨_, -, h⟩
        · cases h
        · exact dup.inj h ▸ hc'
        · cases h
      exact h2 h1
  -- Step 4: S ⊆ {base c, dup c}, which is discrete (contradicts ¬S.Subsingleton)
  have hS_ne : S.Nonempty := by
    by_contra hemp
    exact hnt (not_nonempty_iff_eq_empty.mp hemp ▸ subsingleton_empty)
  obtain ⟨x₀, hx₀S⟩ := hS_ne
  obtain ⟨c₀, hbase_or_dup⟩ := hS_cantor x₀ hx₀S
  have hc₀_eq : coord x₀ = c₀ := by rcases hbase_or_dup with rfl | rfl <;> rfl
  have hS_pair : S ⊆ {base c₀, dup c₀} := fun z hzS ↦ by
    obtain ⟨c, rfl | rfl⟩ := hS_cantor z hzS
    · have hcc : c = c₀ := (hcoord_const (base c) hzS x₀ hx₀S).trans hc₀_eq
      exact Or.inl (congrArg base hcc)
    · have hcc : c = c₀ := (hcoord_const (dup c) hzS x₀ hx₀S).trans hc₀_eq
      exact Or.inr (congrArg dup hcc)
  have hopen_base : IsOpen (range base) := by
    have hbase : base ⁻¹' (range base) = univ := by ext c; simp
    exact ⟨(fun ⟨_, _, h⟩ ↦ by cases h), (fun ⟨_, h⟩ ↦ by cases h), hbase ▸ isOpen_univ,
      (fun _ ⟨_, h⟩ ↦ by cases h)⟩
  by_cases hbS : base c₀ ∈ S
  · refine hno_iso (base c₀) hbS (range base) hopen_base ?_
    ext z
    simp only [mem_inter_iff, mem_range, mem_singleton_iff]
    constructor
    · rintro ⟨⟨c, rfl⟩, hzS⟩
      rcases hS_pair hzS with h | h
      · exact h
      · cases h
    · rintro rfl; exact ⟨⟨c₀, rfl⟩, hbS⟩
  · apply hnt
    intro a ha b hb
    have ha' : a = dup c₀ := (hS_pair ha).resolve_left fun h ↦ hbS (h ▸ ha)
    have hb' : b = dup c₀ := (hS_pair hb).resolve_left fun h ↦ hbS (h ▸ hb)
    exact ha'.trans hb'.symm

/-- `CompactUltrafilterDoubledCantor` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace CompactUltrafilterDoubledCantor := by
  have : PreconnectedSpace CompactUltrafilterDoubledCantor := by
    refine preconnectedSpace_iff_clopen.mpr fun U hcl ↦ ?_
    classical
    let f : C(CompactUltrafilterDoubledCantor, ℝ) :=
      ⟨fun x ↦ if x ∈ U then (1 : ℝ) else 0, by
        rw [continuous_def]
        intro V _
        have hEq : (fun x ↦ if x ∈ U then (1 : ℝ) else 0) ⁻¹' V =
            (if (1 : ℝ) ∈ V then U else ∅) ∪ (if (0 : ℝ) ∈ V then Uᶜ else ∅) := by
          ext x
          by_cases hx : x ∈ U <;> simp [hx]
        rw [hEq]
        apply IsOpen.union
        · split_ifs
          · exact hcl.isOpen
          · exact isOpen_empty
        · split_ifs
          · exact hcl.isClosed.isOpen_compl
          · exact isOpen_empty⟩
    by_cases h0 : infty ∈ U
    · right
      apply eq_univ_of_forall
      intro x
      have heq := StronglyConnectedSpace.apply_eq_apply f x infty
      by_contra hx
      simp [f, hx, h0] at heq
    · left
      apply eq_empty_iff_forall_notMem.mpr
      intro x hx
      have heq := StronglyConnectedSpace.apply_eq_apply f x infty
      simp [f, hx, h0] at heq
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra h
  push Not at h
  have hSm := nat_trace_mem_hyperfilter hS (not_subsingleton_iff.mpr h.1)
  have hTm := nat_trace_mem_hyperfilter hT (not_subsingleton_iff.mpr h.2)
  obtain ⟨n, hnS, hnT⟩ := Filter.nonempty_of_mem (Filter.inter_mem hSm hTm)
  exact Set.disjoint_left.mp hdisj hnS hnT

/-- `CompactUltrafilterDoubledCantor` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint CompactUltrafilterDoubledCantor := by
  intro ⟨p, hp⟩
  let A : Set CompactUltrafilterDoubledCantor := {x | ∃ n : ℕ, x = nat n ∧ nat n ≠ p}
  have hAsub : A ⊆ {p}ᶜ := fun _ ⟨_, hx, hne⟩ ↦ hx ▸ hne
  have hApc : IsPreconnected A := by
    intro U V hUo hVo _ ⟨_, ⟨m, rfl, _⟩, hmU⟩ ⟨_, ⟨k, rfl, _⟩, hkV⟩
    have hne_p : {n : ℕ | nat n ≠ p} ∈ (hyperfilter ℕ : Filter ℕ) := by
      cases p with
      | nat m₀ =>
        have hcof : ({n : ℕ | nat n ≠ nat m₀}ᶜ : Set ℕ).Finite := by
          refine (finite_singleton m₀).subset fun n hn ↦ ?_
          simp only [mem_compl_iff, mem_ofPred_eq, not_not, nat.injEq] at hn
          exact hn
        exact hyperfilter_le_cofinite (mem_cofinite.mpr hcof)
      | infty => exact Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
      | base _ => exact Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
      | dup _ => exact Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    obtain ⟨n, ⟨hnU, hnV⟩, hnp⟩ :=
      Filter.nonempty_of_mem
        (Filter.inter_mem (Filter.inter_mem (hUo.1 ⟨m, hmU⟩) (hVo.1 ⟨k, hkV⟩)) hne_p)
    exact ⟨nat n, ⟨n, rfl, hnp⟩, hnU, hnV⟩
  have hAnt : ¬A.Subsingleton := by
    intro hs
    have hinf : ({n : ℕ | nat n ≠ p}).Infinite := by
      cases p with
      | nat m₀ =>
        have : {n : ℕ | nat n ≠ nat m₀} = ({m₀}ᶜ : Set ℕ) := by ext n; simp [nat.injEq]
        rw [this]; exact (finite_singleton m₀).infinite_compl
      | infty => exact infinite_univ.mono fun _ _ h ↦ by cases h
      | base _ => exact infinite_univ.mono fun _ _ h ↦ by cases h
      | dup _ => exact infinite_univ.mono fun _ _ h ↦ by cases h
    obtain ⟨n₁, hn₁⟩ := hinf.nonempty
    obtain ⟨n₂, hn₂, hne⟩ := (hinf.sdiff (finite_singleton n₁)).nonempty
    exact hne (nat.inj (hs ⟨n₂, rfl, hn₂⟩ ⟨n₁, rfl, hn₁⟩))
  exact hAnt (hp A hAsub hApc)

end CompactUltrafilterDoubledCantor

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.CountableClosureDeleted
section _Consolidated_006

/-!
# An anticompact hereditarily separable space of cardinality `𝔠`

Let `Y` be a second countable Hausdorff space. The space `Deleted Y` is `Y` with the finer
topology in which a set `V` is open when each `y ∈ V` has a neighbourhood `U \ C ⊆ V` with `U`
open in `Y`, `y ∈ U`, `y ∉ C`, and `C` a set with countable closure in `Y`.

* An infinite compact set of `Deleted Y` is compact in `Y`, so it contains a convergent injective
  sequence together with its limit. That set is closed and countable in `Y`, so each of its
  subsets is closed in `Deleted Y`; it is then an infinite compact discrete set, which is absurd.
  So `Deleted Y` is anticompact.
* Given a subset `S`, take a countable `E ⊆ S` dense in `S` for the topology of `Y` and a countable
  base of `Y`. The set `D` formed by `E` together with the traces on `S` of the basic sets whose
  trace is countable is countable and dense in `S`: if a basic set `B` has uncountable trace on
  `S`, the trace lies in the closure of `E ∩ B`, so `E ∩ B` cannot lie in a set with countable
  closure. So `Deleted Y` is hereditarily separable.

Applied to the real line, this gives an anticompact hereditarily separable space of cardinality
`𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.CountableClosureDeleted

/-- The space `Y` refined by deleting sets with countable closure. -/
def Deleted (Y : Type) : Type := Y

namespace Deleted

variable {Y : Type} [TopologicalSpace Y]

/-- The identity map from `Deleted Y` to `Y`. -/
def toBase : Deleted Y ≃ Y := Equiv.refl _

/-- The topology of `Deleted Y`. -/
instance : TopologicalSpace (Deleted Y) where
  IsOpen V := ∀ y ∈ V, ∃ U C : Set Y, IsOpen U ∧ (closure C).Countable ∧ toBase y ∈ U ∧
    toBase y ∉ C ∧ ∀ z, toBase z ∈ U → toBase z ∉ C → z ∈ V
  isOpen_univ _ _ := ⟨univ, ∅, isOpen_univ, by simp, mem_univ _, notMem_empty _,
    fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter V W hV hW y hy := by
    obtain ⟨U₁, C₁, hU₁, hC₁, hy₁, hyC₁, h₁⟩ := hV y hy.1
    obtain ⟨U₂, C₂, hU₂, hC₂, hy₂, hyC₂, h₂⟩ := hW y hy.2
    refine ⟨U₁ ∩ U₂, C₁ ∪ C₂, hU₁.inter hU₂, by rw [closure_union]; exact hC₁.union hC₂,
      ⟨hy₁, hy₂⟩, fun h ↦ h.elim hyC₁ hyC₂, fun z hz hzC ↦ ⟨?_, ?_⟩⟩
    · exact h₁ z hz.1 fun h ↦ hzC (Or.inl h)
    · exact h₂ z hz.2 fun h ↦ hzC (Or.inr h)
  isOpen_sUnion S hS := by
    rintro y ⟨V, hVS, hyV⟩
    obtain ⟨U, C, hU, hC, hy, hyC, h⟩ := hS V hVS y hyV
    exact ⟨U, C, hU, hC, hy, hyC, fun z hz hzC ↦ ⟨V, hVS, h z hz hzC⟩⟩

/-- The open sets of `Deleted Y`. -/
theorem isOpen_iff {V : Set (Deleted Y)} :
    IsOpen V ↔ ∀ y ∈ V, ∃ U C : Set Y, IsOpen U ∧ (closure C).Countable ∧ toBase y ∈ U ∧
      toBase y ∉ C ∧ ∀ z, toBase z ∈ U → toBase z ∉ C → z ∈ V := by
  rfl

/-- The identity map to `Y` is continuous. -/
theorem continuous_toBase : Continuous (toBase : Deleted Y → Y) := by
  refine continuous_def.2 fun V hV ↦ isOpen_iff.2 fun y hy ↦ ?_
  exact ⟨V, ∅, hV, by simp, hy, notMem_empty _, fun z hz _ ↦ hz⟩

/-- A set whose image has countable closure in `Y` is closed. -/
theorem isClosed_of_countable_closure {A : Set (Deleted Y)}
    (hA : (closure (toBase '' A)).Countable) : IsClosed A := by
  refine ⟨isOpen_iff.2 fun y hy ↦ ⟨univ, toBase '' A, isOpen_univ, hA, mem_univ _, ?_, ?_⟩⟩
  · rintro ⟨x, hx, hxy⟩
    exact hy (toBase.injective hxy ▸ hx)
  · intro z _ hz hzA
    exact hz ⟨z, hzA, rfl⟩

variable [SecondCountableTopology Y] [T2Space Y]

/-- `Deleted Y` is anticompact. -/
instance : TopologyByExample.AnticompactSpace (Deleted Y) := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  have hK' : IsCompact (toBase '' K) := hK.image continuous_toBase
  have hinf' : (toBase '' K).Infinite := Set.Infinite.image toBase.injective.injOn hinf
  let x : ℕ → Y := fun n ↦ hinf'.natEmbedding _ n
  have hxK : ∀ n, x n ∈ toBase '' K := fun n ↦ (hinf'.natEmbedding _ n).property
  have hxinj : Function.Injective x :=
    fun m n h ↦ (hinf'.natEmbedding _).injective (Subtype.ext h)
  obtain ⟨a, haK, φ, hφ, hlim⟩ := hK'.tendsto_subseq hxK
  let B : Set Y := insert a (range (x ∘ φ))
  have hBcl : IsClosed B := hlim.isCompact_insert_range.isClosed
  have hBcount : B.Countable := (countable_range _).insert a
  have hBinf : B.Infinite :=
    (infinite_range_of_injective (hxinj.comp hφ.injective)).mono (subset_insert _ _)
  let B' : Set (Deleted Y) := toBase ⁻¹' B
  have hsub : ∀ A ⊆ B', IsClosed A := by
    intro A hA
    refine isClosed_of_countable_closure (hBcount.mono ?_)
    refine closure_minimal ?_ hBcl
    rintro _ ⟨z, hz, rfl⟩
    exact hA hz
  have hB'K : B' ⊆ K := by
    intro z hz
    have hzB : toBase z ∈ B := hz
    rcases hzB with h | ⟨n, hn⟩
    · obtain ⟨w, hw, hwz⟩ := haK
      rw [← h] at hwz
      exact toBase.injective hwz ▸ hw
    · obtain ⟨w, hw, hwz⟩ := hxK (φ n)
      rw [show x (φ n) = toBase z from hn] at hwz
      exact toBase.injective hwz ▸ hw
  have hB'compact : IsCompact B' := hK.of_isClosed_subset (hsub B' le_rfl) hB'K
  have hB'disc : IsDiscrete B' := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦
      ⟨(B' \ {y})ᶜ, (hsub _ sdiff_subset).isOpen_compl, ?_⟩
    ext z
    constructor
    · rintro ⟨hz, hzB⟩
      by_contra hzy
      exact hz ⟨hzB, hzy⟩
    · rintro rfl
      exact ⟨fun h ↦ h.2 rfl, hy⟩
  have hB'fin : B'.Finite := hB'compact.finite hB'disc
  have : toBase '' B' = B := toBase.image_preimage B
  exact hBinf (this ▸ hB'fin.image _)

/-- A subspace with a countable subset meeting every open set that meets the subspace is
separable. -/
theorem separableSpace_of_countable {X : Type} [TopologicalSpace X] {S D : Set X} (hDS : D ⊆ S)
    (hD : D.Countable) (h : ∀ V : Set X, IsOpen V → (V ∩ S).Nonempty → (V ∩ D).Nonempty) :
    SeparableSpace S := by
  refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective,
    dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_⟩⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨d, hdV, hdD⟩ := h V hV ⟨x, hx, x.property⟩
  exact ⟨⟨d, hDS hdD⟩, hdV, hdD⟩

/-- `Deleted Y` is hereditarily separable. -/
instance : TopologyByExample.HereditarilySeparableSpace (Deleted Y) := by
  refine ⟨fun S ↦ ?_⟩
  let S' : Set Y := toBase '' S
  obtain ⟨E, hEc, hES, hSE⟩ := exists_countable_dense_subset S'
  obtain ⟨𝔅, h𝔅c, -, h𝔅⟩ := exists_countable_basis Y
  let D' : Set Y := E ∪ ⋃₀ ((fun B ↦ B ∩ S') '' {B | B ∈ 𝔅 ∧ (B ∩ S').Countable})
  have hD'c : D'.Countable := by
    have hsubc : {B | B ∈ 𝔅 ∧ (B ∩ S').Countable}.Countable := h𝔅c.mono fun _ hB ↦ hB.1
    refine hEc.union ((hsubc.image _).sUnion ?_)
    rintro _ ⟨B, hB, rfl⟩
    exact hB.2
  have hD'S : D' ⊆ S' := by
    rintro y (hy | ⟨_, ⟨B, -, rfl⟩, hy⟩)
    · exact hES hy
    · exact hy.2
  refine separableSpace_of_countable (S := S) (D := toBase ⁻¹' D') ?_
    (hD'c.preimage toBase.injective) ?_
  · intro y hy
    obtain ⟨z, hz, hzy⟩ := hD'S hy
    exact toBase.injective hzy ▸ hz
  rintro V hV ⟨y, hyV, hyS⟩
  obtain ⟨U, C, hU, hC, hyU, hyC, hUC⟩ := isOpen_iff.1 hV y hyV
  obtain ⟨B, hB, hyB, hBU⟩ := h𝔅.exists_subset_of_mem_open hyU hU
  have hyS' : toBase y ∈ S' := ⟨y, hyS, rfl⟩
  by_cases hBc : (B ∩ S').Countable
  · exact ⟨y, hyV, Or.inr ⟨B ∩ S', ⟨B, ⟨hB, hBc⟩, rfl⟩, hyB, hyS'⟩⟩
  · obtain ⟨e, ⟨heE, heB⟩, heC⟩ : ∃ e, e ∈ E ∩ B ∧ e ∉ C := by
      by_contra hcon
      push Not at hcon
      refine hBc (hC.mono ?_)
      calc B ∩ S' ⊆ B ∩ closure E := inter_subset_inter_right _ hSE
        _ ⊆ closure (B ∩ E) := (h𝔅.isOpen hB).inter_closure
        _ ⊆ closure C := closure_mono fun z hz ↦ hcon z ⟨hz.2, hz.1⟩
    refine ⟨toBase.symm e, hUC _ ?_ ?_, Or.inl ?_⟩
    · simpa using hBU heB
    · simpa using heC
    · simpa using heE

end Deleted

/-- The real line refined by deleting sets with countable closure has cardinality `𝔠`. -/
theorem mk_deleted_real : #(Deleted ℝ) = 𝔠 := by
  rw [mk_congr (Deleted.toBase (Y := ℝ)), mk_real]

end TopologyByExample.CountableClosureDeleted

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.HartModifiedCocountable
section _Consolidated_007

/-!
# Hart's modified cocountable topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample

/-- A cocountable real line with an attached closed convergent sequence. -/
def HartModifiedCocountable : Type := ℝ ⊕ OnePoint ℕ

namespace HartModifiedCocountable

/-- The inclusion of the cocountable part. -/
def left : ℝ → HartModifiedCocountable := Sum.inl

/-- The inclusion of the convergent sequence. -/
def right : OnePoint ℕ → HartModifiedCocountable := Sum.inr

/-- Nonempty open sets are cocountable and have open trace on the attached sequence. -/
instance : TopologicalSpace HartModifiedCocountable where
  IsOpen s := s.Nonempty → sᶜ.Countable ∧ IsOpen (right ⁻¹' s)
  isOpen_univ := by simp
  isOpen_inter s t hs ht := by
    rintro ⟨x, hx, hxt⟩
    obtain ⟨hsc, hso⟩ := hs ⟨x, hx⟩
    obtain ⟨htc, hto⟩ := ht ⟨x, hxt⟩
    exact ⟨by simpa only [compl_inter] using hsc.union htc, hso.inter hto⟩
  isOpen_sUnion S hS := by
    intro hne
    obtain ⟨x, s, hs, hx⟩ := hne
    refine ⟨((hS s hs ⟨x, hx⟩).1).mono (compl_subset_compl.mpr
      (subset_sUnion_of_mem hs)), ?_⟩
    rw [preimage_sUnion]
    apply isOpen_biUnion
    intro t ht
    by_cases htn : t.Nonempty
    · exact (hS t ht htn).2
    · simp [Set.not_nonempty_iff_eq_empty.mp htn]

/-- The defining open-set criterion. -/
theorem isOpen_iff {s : Set HartModifiedCocountable} :
    IsOpen s ↔ (s.Nonempty → sᶜ.Countable ∧ IsOpen (right ⁻¹' s)) := Iff.rfl

/-- The underlying set is nonempty. -/
instance : Nonempty HartModifiedCocountable := ⟨left 0⟩

/-- The underlying set is uncountable. -/
instance : Uncountable HartModifiedCocountable := Sum.inl_injective.uncountable

/-- The attached sequence has a continuous inclusion. -/
theorem continuous_right : Continuous right := continuous_def.mpr fun s hs ↦ by
  by_cases hne : s.Nonempty
  · exact (hs hne).2
  · simp [Set.not_nonempty_iff_eq_empty.mp hne]

/-- Every singleton is closed. -/
instance : T1Space HartModifiedCocountable := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  intro _
  refine ⟨by simp, ?_⟩
  cases x with
  | inl a =>
    change IsOpen {b : OnePoint ℕ | (Sum.inr b : ℝ ⊕ OnePoint ℕ) ≠ Sum.inl a}
    convert (isOpen_univ : IsOpen (univ : Set (OnePoint ℕ))) using 1
    ext b
    exact iff_true_intro Sum.inr_ne_inl
  | inr b =>
    change IsOpen {c : OnePoint ℕ | (Sum.inr c : ℝ ⊕ OnePoint ℕ) ≠ Sum.inr b}
    convert (isOpen_compl_singleton (x := b)) using 1
    ext c
    exact not_congr ⟨Sum.inr.inj, congrArg Sum.inr⟩

/-- Any two nonempty open sets meet. -/
theorem nonempty_inter {U V : Set HartModifiedCocountable}
    (hU : IsOpen U) (hV : IsOpen V) (hneU : U.Nonempty) (hneV : V.Nonempty) :
    (U ∩ V).Nonempty := by
  by_contra h
  apply not_countable_univ (α := HartModifiedCocountable)
  rw [← compl_empty, ← Set.not_nonempty_iff_eq_empty.mp h, compl_inter]
  exact (hU hneU).1.union (hV hneV).1

/-- Hart's space is hyperconnected. -/
instance : PreirreducibleSpace HartModifiedCocountable :=
  ⟨fun _ _ hU hV ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ by
    simpa using nonempty_inter hU hV ⟨x, hxU⟩ ⟨y, hyV⟩⟩

/-- Proper closed subsets are countable. -/
theorem countable_of_isClosed_of_ne_univ {s : Set HartModifiedCocountable}
    (hs : IsClosed s) (hne : s ≠ univ) : s.Countable := by
  simpa using (hs.isOpen_compl (Set.nonempty_compl.mpr hne)).1

/-- Hart's space is not meagre in itself. -/
theorem not_isMeagre_univ : ¬ IsMeagre (univ : Set HartModifiedCocountable) := by
  intro h
  obtain ⟨S, hSn, hSc, hS⟩ := isMeagre_iff_countable_union_isNowhereDense.mp h
  have hcount (t : Set HartModifiedCocountable) (ht : t ∈ S) : t.Countable := by
    apply (countable_of_isClosed_of_ne_univ isClosed_closure ?_).mono subset_closure
    intro he
    have hn := hSn t ht
    rw [IsNowhereDense, he, interior_univ] at hn
    exact Set.univ_nonempty.ne_empty hn
  exact not_countable_univ ((hSc.sUnion hcount).mono hS)

/-- Collapse the attached sequence while keeping all real points distinct. -/
def collapse : HartModifiedCocountable → CocountableTopology (Option ℝ) :=
  fun x ↦ CocountableTopology.of (match x with | .inl a => some a | .inr _ => none)

/-- The collapse map is surjective. -/
theorem collapse_surjective : Function.Surjective collapse := by
  intro y
  obtain ⟨y, rfl⟩ := CocountableTopology.of.surjective y
  cases y with
  | none => exact ⟨right ∞, rfl⟩
  | some a => exact ⟨left a, rfl⟩

/-- The inverse image of a countable set under the collapse map is countable. -/
theorem countable_preimage_collapse {s : Set (CocountableTopology (Option ℝ))}
    (hs : s.Countable) : (collapse ⁻¹' s).Countable := by
  let : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have hleft : Function.Injective (fun a : ℝ ↦ collapse (left a)) := by
    intro a b hab
    exact Option.some.inj (CocountableTopology.of.injective hab)
  have hc := hs.preimage hleft
  apply ((hc.image left).union (countable_range right)).mono
  intro x hx
  cases x with
  | inl a => exact Or.inl ⟨a, hx, rfl⟩
  | inr b => exact Or.inr ⟨b, rfl⟩

/-- The collapse map is continuous. -/
theorem continuous_collapse : Continuous collapse := continuous_def.mpr fun s hs ↦ by
  intro hne
  have hsn : s.Nonempty := by
    obtain ⟨x, hx⟩ := hne
    exact ⟨collapse x, hx⟩
  have hsc := CocountableTopology.isOpen_iff.mp hs hsn
  refine ⟨?_, ?_⟩
  · simpa only [preimage_compl] using countable_preimage_collapse hsc
  · by_cases hn : CocountableTopology.of (none : Option ℝ) ∈ s
    · have he : right ⁻¹' (collapse ⁻¹' s) = univ := by
        ext x
        change (CocountableTopology.of (none : Option ℝ) ∈ s) ↔ _
        simp [hn]
      rw [he]
      exact isOpen_univ
    · have he : right ⁻¹' (collapse ⁻¹' s) = ∅ := by
        ext x
        change (CocountableTopology.of (none : Option ℝ) ∈ s) ↔ _
        simp [hn]
      rw [he]
      exact isOpen_empty

/-- One open set leaves only countably many points to cover. -/
instance : LindelofSpace HartModifiedCocountable := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcover ↦ ?_⟩
  let x := left 0
  have hmem (y : HartModifiedCocountable) : ∃ i, y ∈ U i :=
    mem_iUnion.mp (hcover (mem_univ y))
  choose f hf using hmem
  refine ⟨insert (f x) (f '' (U (f x))ᶜ),
    (((hU (f x)) ⟨x, hf x⟩).1.image f).insert _, fun y _ ↦ ?_⟩
  by_cases hy : y ∈ U (f x)
  · exact mem_biUnion (mem_insert _ _) hy
  · exact mem_biUnion (mem_insert_of_mem _ (mem_image_of_mem f hy)) (hf y)

/-- Hart's space is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace HartModifiedCocountable := by
  intro h
  have : SeparableSpace (CocountableTopology (Option ℝ)) :=
    collapse_surjective.denseRange.separableSpace continuous_collapse
  exact CocountableTopology.not_separableSpace this

/-- Hart's space is not a countable union of compact sets. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace HartModifiedCocountable := by
  intro h
  have : SigmaCompactSpace (CocountableTopology (Option ℝ)) :=
    ⟨by simpa only [collapse_surjective.range_eq] using isSigmaCompact_range continuous_collapse⟩
  have : Countable (CocountableTopology (Option ℝ)) := AnticompactSpace.countable
  have := CocountableTopology.uncountable (X := Option ℝ)
  exact not_countable (α := CocountableTopology (Option ℝ)) inferInstance

end HartModifiedCocountable
end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.MadFamilyKCSpace
section _Consolidated_008

/-!
# A large hereditarily separable KC space from a maximal almost disjoint family

Let `X` be a set of cardinality `2 ^ 2 ^ 𝔠` and `𝒜` a maximal family of countably infinite
subsets of `X` with pairwise finite intersections (Zorn's lemma). The proper closed sets are the
subsets of the sets `M₁ ∪ ⋯ ∪ Mₖ ∪ E` with `Mᵢ ∈ 𝒜` and `E` finite.

* Every subset of a member of `𝒜` is closed, so an infinite set `K` is never compact: by
  maximality a countably infinite part of `K` meets some `M ∈ 𝒜` in an infinite set, which is closed
  and discrete. Hence compact sets are finite, hence closed: the space is KC.
* An uncountable subspace `S` meets infinitely many members of `𝒜` in infinite sets (if only
  finitely many, apply maximality to a countably infinite part of `S` outside their union). The
  union of countably many of these traces is a countable subset of `S` contained in no proper
  closed set, hence dense. So the space is hereditarily separable.
* Its cardinality `2 ^ 2 ^ 𝔠` exceeds `2 ^ 𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function
open Cardinal (mk_set mk_real cantor)

namespace TopologyByExample.MadFamilyKCSpace

/-- The underlying set, of cardinality `2 ^ 2 ^ 𝔠`. -/
def Pt : Type := Set (Set ℝ)

/-- Families of countably infinite sets with pairwise finite intersections. -/
def IsAD (𝒜 : Set (Set Pt)) : Prop :=
  (∀ A ∈ 𝒜, A.Countable ∧ A.Infinite) ∧ 𝒜.Pairwise (fun A B ↦ (A ∩ B).Finite)

/-- A maximal almost disjoint family exists. -/
theorem exists_mad : ∃ 𝒜, Maximal IsAD 𝒜 := by
  have H : ∀ c ⊆ {𝒜 | IsAD 𝒜}, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ {𝒜 | IsAD 𝒜}, ∀ s ∈ c, s ⊆ ub := by
    intro c hc hchain _
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro A ⟨𝒜, h𝒜, hA⟩; exact (hc h𝒜).1 A hA
    · rintro A ⟨𝒜, h𝒜, hA⟩ B ⟨ℬ, hℬ, hB⟩ hAB
      rcases hchain.total h𝒜 hℬ with h | h
      · exact (hc hℬ).2 (h hA) hB hAB
      · exact (hc h𝒜).2 hA (h hB) hAB
  obtain ⟨m, -, hm⟩ := zorn_subset_nonempty {𝒜 | IsAD 𝒜} H ∅
    ⟨fun _ h ↦ absurd h (notMem_empty _), pairwise_empty _⟩
  exact ⟨m, hm⟩

/-- The chosen maximal almost disjoint family. -/
noncomputable def mad : Set (Set Pt) := exists_mad.choose

/-- The chosen family is almost disjoint. -/
theorem isAD_mad : IsAD mad := exists_mad.choose_spec.1

/-- Every countably infinite set meets a member of the family in an infinite set. -/
theorem mad_maximal {T : Set Pt} (hTc : T.Countable) (hTi : T.Infinite) :
    ∃ A ∈ mad, (A ∩ T).Infinite := by
  by_contra h
  push Not at h
  have hAD : IsAD (insert T mad) := by
    refine ⟨?_, ?_⟩
    · rintro A (rfl | hA)
      · exact ⟨hTc, hTi⟩
      · exact isAD_mad.1 A hA
    · refine pairwise_insert.2 ⟨isAD_mad.2, fun B hB _ ↦ ⟨?_, h B hB⟩⟩
      rw [inter_comm]; exact h B hB
  have hT : T ∈ mad := exists_mad.choose_spec.2 hAD (subset_insert _ _) (mem_insert _ _)
  exact hTi (by simpa using h T hT)

/-- An infinite set has a countably infinite subset. -/
theorem exists_countable_infinite_subset {s : Set Pt} (hs : s.Infinite) :
    ∃ T ⊆ s, T.Countable ∧ T.Infinite := by
  let e := hs.natEmbedding s
  refine ⟨range fun n ↦ (e n : Pt), ?_, countable_range _,
    infinite_range_of_injective (Subtype.val_injective.comp e.injective)⟩
  rintro _ ⟨n, rfl⟩
  exact (e n).property

/-- Closed sets: the whole space, and subsets of a finite union of members of the family together
with a finite set. -/
def IsClosedSet (C : Set Pt) : Prop :=
  C = univ ∨ ∃ F : Set (Set Pt), F ⊆ mad ∧ F.Finite ∧ ∃ E : Set Pt, E.Finite ∧ C ⊆ ⋃₀ F ∪ E

/-- The topology of the space. -/
instance : TopologicalSpace Pt :=
  TopologicalSpace.ofClosed {C | IsClosedSet C}
    (Or.inr ⟨∅, empty_subset _, finite_empty, ∅, finite_empty, empty_subset _⟩)
    (fun 𝒞 h𝒞 ↦ by
      by_cases hall : ∀ C ∈ 𝒞, C = univ
      · exact Or.inl (sInter_eq_univ.2 hall)
      push Not at hall
      obtain ⟨C, hC, hne⟩ := hall
      obtain ⟨F, hF, hFf, E, hE, hCE⟩ := (h𝒞 hC).resolve_left hne
      exact Or.inr ⟨F, hF, hFf, E, hE, (sInter_subset_of_mem hC).trans hCE⟩)
    (fun C hC D hD ↦ by
      rcases hC with rfl | ⟨F, hF, hFf, E, hE, hCE⟩
      · exact Or.inl (univ_union _)
      rcases hD with rfl | ⟨F', hF', hFf', E', hE', hDE⟩
      · exact Or.inl (union_univ _)
      refine Or.inr ⟨F ∪ F', union_subset hF hF', hFf.union hFf', E ∪ E', hE.union hE', ?_⟩
      rw [sUnion_union]
      exact union_subset (hCE.trans (union_subset_union subset_union_left subset_union_left))
        (hDE.trans (union_subset_union subset_union_right subset_union_right)))

/-- The closed sets of the space. -/
theorem isClosed_iff {C : Set Pt} : IsClosed C ↔ IsClosedSet C := by
  rw [← isOpen_compl_iff]
  change Cᶜᶜ ∈ {C | IsClosedSet C} ↔ _
  rw [compl_compl]
  rfl

/-- Subsets of members of the family are closed. -/
theorem isClosed_of_subset_mem {A C : Set Pt} (hA : A ∈ mad) (hC : C ⊆ A) : IsClosed C :=
  isClosed_iff.2 (Or.inr ⟨{A}, singleton_subset_iff.2 hA, finite_singleton A, ∅, finite_empty,
    by simpa using hC⟩)

/-- Finite sets are closed. -/
theorem isClosed_of_finite {C : Set Pt} (hC : C.Finite) : IsClosed C :=
  isClosed_iff.2 (Or.inr ⟨∅, empty_subset _, finite_empty, C, hC, subset_union_right⟩)

/-- Compact sets are finite. -/
theorem finite_of_isCompact {K : Set Pt} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  obtain ⟨T, hTK, hTc, hTi⟩ := exists_countable_infinite_subset hinf
  obtain ⟨A, hA, hAT⟩ := mad_maximal hTc hTi
  set S := A ∩ T
  have hS : IsCompact S := hK.of_isClosed_subset (isClosed_of_subset_mem hA inter_subset_left)
    (inter_subset_right.trans hTK)
  let W : S → Set Pt := fun s ↦ (S \ {s.val})ᶜ
  have hWo : ∀ s, IsOpen (W s) := fun s ↦
    (isClosed_of_subset_mem hA (sdiff_subset.trans inter_subset_left)).isOpen_compl
  have hcov : S ⊆ ⋃ s, W s := fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, by simp [W]⟩
  obtain ⟨F, hF⟩ := hS.elim_finite_subcover W hWo hcov
  apply hAT
  refine (F.finite_toSet.image fun s : S ↦ s.val).subset fun x hx ↦ ?_
  obtain ⟨s, hsF, hxs⟩ := mem_iUnion₂.1 (hF hx)
  simp only [W, mem_compl_iff, Set.mem_sdiff, mem_singleton_iff, not_and, not_not] at hxs
  exact ⟨s, hsF, (hxs hx).symm⟩

/-- The space is KC. -/
theorem kcSpace : TopologyByExample.KCSpace Pt :=
  ⟨fun _ hK ↦ isClosed_of_finite (finite_of_isCompact hK)⟩

/-- An uncountable set meets infinitely many members of the family in infinite sets. -/
theorem infinite_meeting {S : Set Pt} (hS : ¬ S.Countable) :
    {A | A ∈ mad ∧ (A ∩ S).Infinite}.Infinite := by
  intro hfin
  set U := ⋃₀ {A | A ∈ mad ∧ (A ∩ S).Infinite}
  have hU : U.Countable := hfin.countable.sUnion fun A hA ↦ (isAD_mad.1 A hA.1).1
  have hSU : (S \ U).Infinite := fun h ↦ hS (by
    have := (h.countable.union hU); exact this.mono fun x hx ↦ by
      by_cases hxU : x ∈ U
      · exact Or.inr hxU
      · exact Or.inl ⟨hx, hxU⟩)
  obtain ⟨T, hTS, hTc, hTi⟩ := exists_countable_infinite_subset hSU
  obtain ⟨A, hA, hAT⟩ := mad_maximal hTc hTi
  have hAS : (A ∩ S).Infinite := hAT.mono (inter_subset_inter_right _ (hTS.trans sdiff_subset))
  obtain ⟨x, hxA, hxT⟩ := hAT.nonempty
  exact (hTS hxT).2 ⟨A, ⟨hA, hAS⟩, hxA⟩

/-- The space is hereditarily separable. -/
theorem hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace Pt := by
  refine ⟨fun S ↦ ?_⟩
  by_cases hS : S.Countable
  · have : Countable S := hS.to_subtype
    exact ⟨⟨univ, countable_univ, dense_univ⟩⟩
  set 𝒮 := {A | A ∈ mad ∧ (A ∩ S).Infinite}
  let g := (infinite_meeting hS).natEmbedding 𝒮
  set D : Set Pt := ⋃ n, ((g n : Set Pt) ∩ S)
  have hDS : D ⊆ S := iUnion_subset fun _ ↦ inter_subset_right
  have hDc : D.Countable :=
    countable_iUnion fun n ↦ (isAD_mad.1 _ (g n).property.1).1.mono inter_subset_left
  have hcl : closure D = univ := by
    rcases isClosed_iff.1 (isClosed_closure (s := D)) with h | ⟨F, hF, hFf, E, hE, hDE⟩
    · exact h
    exfalso
    have hpre : ((fun n ↦ (g n : Set Pt)) ⁻¹' F).Finite :=
      hFf.preimage (Subtype.val_injective.comp g.injective).injOn
    obtain ⟨n, hn⟩ := hpre.infinite_compl.nonempty
    have hgn := (g n).property
    apply hgn.2
    have hfin : (⋃₀ ((fun M ↦ (g n : Set Pt) ∩ M) '' F) ∪ E).Finite := by
      refine ((hFf.image _).sUnion ?_).union hE
      rintro _ ⟨M, hM, rfl⟩
      exact isAD_mad.2 hgn.1 (hF hM) fun h ↦ hn (by simpa [h] using hM)
    refine hfin.subset fun x ⟨hxg, hxS⟩ ↦ ?_
    rcases hDE (subset_closure (mem_iUnion.2 ⟨n, hxg, hxS⟩)) with ⟨M, hM, hxM⟩ | hxE
    · exact Or.inl ⟨_, ⟨M, hM, rfl⟩, hxg, hxM⟩
    · exact Or.inr hxE
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_closure_eq, IsInducing.subtypeVal.closure_eq_preimage_closure_image,
    image_preimage_eq_inter_range, Subtype.range_coe, inter_eq_left.2 hDS, hcl, preimage_univ]

/-- The space has cardinality `2 ^ 2 ^ 𝔠`, which exceeds `2 ^ 𝔠`. -/
theorem not_mk_le : ¬ Cardinal.mk Pt ≤ 2 ^ Cardinal.continuum := by
  change ¬ Cardinal.mk (Set (Set ℝ)) ≤ 2 ^ Cardinal.continuum
  rw [mk_set, mk_set, mk_real, not_le]
  exact cantor _

end TopologyByExample.MadFamilyKCSpace

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.MadIdeal
section _Consolidated_009

/-!
# A hereditarily separable space with KC square and more than `2 ^ 𝔠` points

Let `X` be a set of cardinality `2 ^ 2 ^ 𝔠` and `𝒜` a maximal family of countably infinite
subsets of `X` with pairwise finite intersections. Call a set *small* if it is contained in a
finite union of members of `𝒜` together with a finite set; the closed sets are the small sets and
`X`. Small sets are countable.

* Every infinite set contains an infinite member-trace `B ∩ A`, which is closed and discrete, so
  compact sets are finite; hence compact subsets of `X × X` are finite, and closed since `X` is
  T₁.
* A set `S` that is not small meets infinitely many members of `𝒜` in infinite sets (otherwise
  the part of `S` outside those finitely many members would be infinite and, by maximality, would
  meet another member infinitely). The union of these countably many traces is a countable subset
  of `S` that is not small, so its closure is `X`. Small sets are countable. So every subspace is
  separable.

The space is `TopologyByExample.MadIdeal.Space`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.MadIdeal

/-- The points: families of sets of reals. -/
def Space : Type := Set (Set ℝ)

/-- A family of countably infinite sets with pairwise finite intersections. -/
def IsAD (𝒜 : Set (Set Space)) : Prop :=
  (∀ A ∈ 𝒜, A.Infinite ∧ A.Countable) ∧ ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A ≠ B → (A ∩ B).Finite

/-- There is a maximal almost disjoint family of countably infinite sets. -/
theorem exists_mad : ∃ 𝒜 : Set (Set Space), IsAD 𝒜 ∧
    ∀ B : Set Space, B.Infinite → B.Countable → ∃ A ∈ 𝒜, (B ∩ A).Infinite := by
  obtain ⟨𝒜, -, hmax⟩ := zorn_subset_nonempty {𝒜 | IsAD 𝒜} (fun c hc hch _ ↦ by
    refine ⟨⋃₀ c, ⟨fun A ⟨𝒜, h𝒜, hA⟩ ↦ (hc h𝒜).1 A hA, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    rintro A ⟨𝒜, h𝒜, hA⟩ B ⟨ℬ, hℬ, hB⟩ hAB
    rcases hch.total h𝒜 hℬ with h | h
    · exact (hc hℬ).2 A (h hA) B hB hAB
    · exact (hc h𝒜).2 A hA B (h hB) hAB) ∅
    ⟨fun A hA ↦ absurd hA (notMem_empty A), fun A hA ↦ absurd hA (notMem_empty A)⟩
  refine ⟨𝒜, hmax.prop, fun B hB hBc ↦ ?_⟩
  by_contra! h
  have hins : IsAD (insert B 𝒜) := by
    refine ⟨fun A hA ↦ ?_, fun A hA C hC hAC ↦ ?_⟩
    · rcases hA with rfl | hA
      exacts [⟨hB, hBc⟩, hmax.prop.1 A hA]
    · rcases hA with rfl | hA <;> rcases hC with rfl | hC
      · exact absurd rfl hAC
      · exact h C hC
      · rw [inter_comm]
        exact h A hA
      · exact hmax.prop.2 A hA C hC hAC
  have hB𝒜 : B ∈ 𝒜 := hmax.2 hins (subset_insert _ _) (mem_insert _ _)
  have := h B hB𝒜
  rw [inter_self] at this
  exact hB this

/-- A fixed maximal almost disjoint family. -/
noncomputable def mad : Set (Set Space) := exists_mad.choose

/-- The family `mad` is almost disjoint. -/
theorem isAD_mad : IsAD mad := exists_mad.choose_spec.1

/-- Every infinite set meets some member of `mad` in an infinite set. -/
theorem exists_mem_mad_infinite {B : Set Space} (hB : B.Infinite) :
    ∃ A ∈ mad, (B ∩ A).Infinite := by
  let e := hB.natEmbedding
  have hB' : (range fun n ↦ (e n : Space)).Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  obtain ⟨A, hA, hBA⟩ := exists_mad.choose_spec.2 _ hB' (countable_range _)
  refine ⟨A, hA, hBA.mono (inter_subset_inter_left _ ?_)⟩
  rintro _ ⟨n, rfl⟩
  exact (e n).property

/-- Small sets: those covered by finitely many members of `mad` and a finite set. -/
def Small (C : Set Space) : Prop :=
  ∃ F : Set (Set Space), F.Finite ∧ F ⊆ mad ∧ ∃ G : Set Space, G.Finite ∧ C ⊆ ⋃₀ F ∪ G

/-- Subsets of small sets are small. -/
theorem Small.mono {C D : Set Space} (hD : Small D) (h : C ⊆ D) : Small C := by
  obtain ⟨F, hF, hFm, G, hG, hDF⟩ := hD
  exact ⟨F, hF, hFm, G, hG, h.trans hDF⟩

/-- Small sets are countable. -/
theorem Small.countable {C : Set Space} (hC : Small C) : C.Countable := by
  obtain ⟨F, hF, hFm, G, hG, hCF⟩ := hC
  exact ((hF.countable.sUnion fun A hA ↦ (isAD_mad.1 A (hFm hA)).2).union hG.countable).mono hCF

/-- The space is uncountable. -/
theorem not_countable_univ : ¬(univ : Set Space).Countable := by
  intro h
  have : Countable Space := countable_univ_iff.1 h
  have hinj : Function.Injective fun r : ℝ ↦ ({{r}} : Set (Set ℝ)) := by
    intro r s hrs
    simpa using hrs
  exact Cardinal.not_countable_real
    (countable_univ_iff.2 (Function.Injective.countable (β := Space) hinj))

/-- The whole space is not small. -/
theorem not_small_univ : ¬Small univ := fun h ↦ not_countable_univ h.countable

/-- The closed sets. -/
def closedSets : Set (Set Space) := {C | C = univ ∨ Small C}

/-- The topology whose proper closed sets are the small sets. -/
instance : TopologicalSpace Space :=
  TopologicalSpace.ofClosed closedSets (Or.inr ⟨∅, finite_empty, empty_subset _, ∅, finite_empty,
    empty_subset _⟩)
    (fun 𝒞 h𝒞 ↦ by
      by_cases hall : ∀ C ∈ 𝒞, C = univ
      · exact Or.inl (sInter_eq_univ.2 hall)
      push Not at hall
      obtain ⟨C₀, hC₀, hC₀u⟩ := hall
      exact Or.inr (((h𝒞 hC₀).resolve_left hC₀u).mono (sInter_subset_of_mem hC₀)))
    (fun C hC D hD ↦ by
      rcases hC with rfl | ⟨F, hF, hFm, G, hG, hCF⟩
      · exact Or.inl (univ_union _)
      rcases hD with rfl | ⟨F', hF', hFm', G', hG', hDF⟩
      · exact Or.inl (union_univ _)
      refine Or.inr ⟨F ∪ F', hF.union hF', union_subset hFm hFm', G ∪ G', hG.union hG', ?_⟩
      rw [sUnion_union]
      intro z hz
      rcases hz with hz | hz
      · rcases hCF hz with h | h
        exacts [Or.inl (Or.inl h), Or.inr (Or.inl h)]
      · rcases hDF hz with h | h
        exacts [Or.inl (Or.inr h), Or.inr (Or.inr h)])

/-- The closed sets are the whole space and the small sets. -/
theorem isClosed_iff {C : Set Space} : IsClosed C ↔ C = univ ∨ Small C := by
  rw [← isOpen_compl_iff]
  change Cᶜᶜ ∈ closedSets ↔ _
  rw [compl_compl]
  rfl

/-- Small sets are closed. -/
theorem isClosed_of_small {C : Set Space} (h : Small C) : IsClosed C := isClosed_iff.2 (Or.inr h)

/-- Finite sets are small. -/
theorem small_of_finite {G : Set Space} (hG : G.Finite) : Small G :=
  ⟨∅, finite_empty, empty_subset _, G, hG, subset_union_right⟩

/-- Members of `mad` are small. -/
theorem small_of_mem_mad {A : Set Space} (hA : A ∈ mad) : Small A :=
  ⟨{A}, finite_singleton A, singleton_subset_iff.2 hA, ∅, finite_empty, by simp⟩

/-- The space is T₁. -/
instance : T1Space Space :=
  ⟨fun x ↦ isClosed_of_small (small_of_finite (finite_singleton x))⟩

/-- Compact sets are finite. -/
theorem finite_of_isCompact {K : Set Space} (hK : IsCompact K) : K.Finite := by
  by_contra hKi
  obtain ⟨A, hA, hKA⟩ := exists_mem_mad_infinite hKi
  set E := K ∩ A with hE
  have hEs : Small E := (small_of_mem_mad hA).mono inter_subset_right
  have hEc : IsCompact E := hK.of_isClosed_subset (isClosed_of_small hEs) inter_subset_left
  refine hKA ?_
  obtain ⟨t, ht⟩ := hEc.elim_finite_subcover (fun e : E ↦ (E \ {(e : Space)})ᶜ)
    (fun e ↦ (isClosed_of_small (hEs.mono sdiff_subset)).isOpen_compl)
    (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, fun h ↦ h.2 rfl⟩)
  refine ((t.finite_toSet.image fun e : E ↦ (e : Space))).subset fun x hx ↦ ?_
  obtain ⟨e, he, hxe⟩ := mem_iUnion₂.1 (ht hx)
  have : x = e := by
    by_contra hne
    exact hxe ⟨hx, hne⟩
  exact ⟨e, he, this.symm⟩

/-- The square of the space is KC. -/
theorem kcSquare : KCSquare Space := by
  refine ⟨⟨fun K hK ↦ Set.Finite.isClosed ?_⟩⟩
  refine ((finite_of_isCompact (hK.image continuous_fst)).prod
    (finite_of_isCompact (hK.image continuous_snd))).subset fun p hp ↦ ?_
  exact ⟨⟨p, hp, rfl⟩, ⟨p, hp, rfl⟩⟩

/-- A set that is not small meets infinitely many members of `mad` in infinite sets. -/
theorem infinite_traces {S : Set Space} (hS : ¬Small S) :
    {A ∈ mad | (S ∩ A).Infinite}.Infinite := by
  intro hF
  set F := {A ∈ mad | (S ∩ A).Infinite}
  by_cases hrest : (S \ ⋃₀ F).Finite
  · refine hS ⟨F, hF, sep_subset _ _, S \ ⋃₀ F, hrest, fun x hx ↦ ?_⟩
    by_cases h : x ∈ ⋃₀ F
    exacts [Or.inl h, Or.inr ⟨hx, h⟩]
  · obtain ⟨A, hA, hBA⟩ := exists_mem_mad_infinite hrest
    have hAF : A ∈ F := ⟨hA, hBA.mono (inter_subset_inter_left _ sdiff_subset)⟩
    refine hBA (finite_empty.subset ?_)
    rintro x ⟨⟨-, hx⟩, hxA⟩
    exact hx ⟨A, hAF, hxA⟩

/-- Every subset contains a countable set with the same closure. -/
theorem exists_countable_subset_closure (S : Set Space) :
    ∃ D ⊆ S, D.Countable ∧ S ⊆ closure D := by
  by_cases hS : Small S
  · exact ⟨S, subset_rfl, hS.countable, subset_closure⟩
  let e := (infinite_traces hS).natEmbedding
  let A : ℕ → Set Space := fun n ↦ (e n : Set Space)
  have hA : ∀ n, A n ∈ mad ∧ (S ∩ A n).Infinite := fun n ↦ (e n).property
  refine ⟨⋃ n, S ∩ A n, iUnion_subset fun n ↦ inter_subset_left,
    countable_iUnion fun n ↦ (isAD_mad.1 _ (hA n).1).2.mono inter_subset_right, ?_⟩
  have hD : ¬Small (⋃ n, S ∩ A n) := by
    rintro ⟨F, hF, hFm, G, hG, hDF⟩
    have hrange : (range A).Infinite :=
      infinite_range_of_injective fun m n h ↦ e.injective (Subtype.ext h)
    obtain ⟨_, ⟨n, rfl⟩, hnF⟩ := hrange.exists_notMem_finite hF
    refine (hA n).2 (((hF.biUnion fun B hB ↦ isAD_mad.2 _ (hA n).1 B (hFm hB)
      fun h ↦ hnF (h ▸ hB)).union hG).subset ?_)
    intro x hx
    rcases hDF (mem_iUnion.2 ⟨n, hx⟩) with ⟨B, hB, hxB⟩ | h
    · exact Or.inl (mem_iUnion₂.2 ⟨B, hB, hx.2, hxB⟩)
    · exact Or.inr h
  rcases isClosed_iff.1 (isClosed_closure (s := ⋃ n, S ∩ A n)) with h | h
  · rw [h]
    exact subset_univ _
  · exact absurd (h.mono subset_closure) hD

/-- The space is hereditarily separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace Space := by
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨D, hDS, hDc, hSD⟩ := exists_countable_subset_closure S
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [IsInducing.subtypeVal.dense_iff]
  intro x
  rw [Subtype.image_preimage_coe, inter_eq_right.2 hDS]
  exact hSD x.property

/-- The space has more than `2 ^ 𝔠` points. -/
theorem not_mk_le : ¬#Space ≤ 2 ^ 𝔠 := by
  have h : #Space = (2 : Cardinal) ^ (2 : Cardinal) ^ 𝔠 := by
    change #(Set (Set ℝ)) = _
    rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]
  rw [h, not_le]
  exact Cardinal.cantor _

end MadIdeal

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.SingleUltrafilter
section _Consolidated_010

/-!
# The single ultrafilter space

Let `F` be an ultrafilter on `ℕ`. The single ultrafilter space
`TopologyByExample.SingleUltrafilter F` is `ℕ` with one extra point `p`
(`SingleUltrafilter.point`): every natural number is isolated, and the neighbourhoods of `p` are
the sets containing `p` whose trace on `ℕ` belongs to `F`. Its topology is `nhdsAdjoint p F'`, where
`F'` is the image of `F` under the inclusion of `ℕ`.

When `F` is free (`(F : Filter ℕ) ≤ cofinite`), the space is the subspace of the Stone–Čech
compactification `Ultrafilter ℕ` consisting of the principal ultrafilters and `F`
(`SingleUltrafilter.isEmbedding_toUltrafilter`). Every value is proved for an arbitrary free
ultrafilter, then stated for the particular free ultrafilter `Filter.hyperfilter ℕ`.

## Main definitions

* `TopologyByExample.SingleUltrafilter F`: the space, a type synonym for `Option ℕ`.
* `TopologyByExample.SingleUltrafilter.nat`, `TopologyByExample.SingleUltrafilter.point`: its
  points.
* `TopologyByExample.SingleUltrafilter.toUltrafilter`: the map to `Ultrafilter ℕ`.

## Main results

* `TopologyByExample.exists_infinite_subset_notMem`: an infinite set has an infinite subset outside
  any given ultrafilter.

For every ultrafilter `F`:

* `TopologyByExample.SingleUltrafilter.isOpen_iff`: the open sets.
* `TopologyByExample.SingleUltrafilter.almostDiscreteSpace`: only `p` is not isolated.
* `TopologyByExample.SingleUltrafilter.extremallyDisconnected`;
* `TopologyByExample.SingleUltrafilter.anticompactSpace`: every compact set is finite.

For every free ultrafilter `F`:

* `TopologyByExample.SingleUltrafilter.totallySeparatedSpace`;
* `TopologyByExample.SingleUltrafilter.not_weaklyLocallyCompactSpace`;
* `TopologyByExample.SingleUltrafilter.isEmbedding_toUltrafilter`: the space is a subspace of
  `Ultrafilter ℕ`.

The statements at `Filter.hyperfilter ℕ` carry the suffix `_hyperfilter`.

## References

* [L. A. Steen and J. A. Seebach, *Counterexamples in Topology*][steen-seebach], Example 114.

## Tags

ultrafilter, Stone–Čech compactification, extremally disconnected, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Every infinite set `A` has an infinite subset that does not belong to a given ultrafilter:
split `A` into two disjoint infinite sets; they cannot both belong to it. -/
theorem exists_infinite_subset_notMem {α : Type*} {A : Set α} (hA : A.Infinite)
    (u : Ultrafilter α) : ∃ B ⊆ A, B.Infinite ∧ B ∉ u := by
  set e : ℕ → α := fun k ↦ hA.natEmbedding A k
  have he : Function.Injective e := fun a b h ↦ (hA.natEmbedding A).injective (Subtype.ext h)
  have heA (k : ℕ) : e k ∈ A := (hA.natEmbedding A k).property
  -- The images of the even and of the odd numbers are disjoint, so one of them is not in `u`.
  set E := range fun k ↦ e (2 * k)
  set O := range fun k ↦ e (2 * k + 1)
  have hE : E.Infinite := infinite_range_of_injective fun a b h ↦ by
    have := he h; omega
  have hO : O.Infinite := infinite_range_of_injective fun a b h ↦ by
    have := he h; omega
  by_cases hEu : E ∈ u
  · refine ⟨O, ?_, hO, fun hOu ↦ u.empty_notMem ?_⟩
    · rintro _ ⟨k, rfl⟩
      exact heA _
    · have hEO : E ∩ O = ∅ := by
        refine eq_empty_of_forall_notMem ?_
        rintro _ ⟨⟨a, rfl⟩, ⟨b, hb⟩⟩
        have := he hb; omega
      exact hEO ▸ inter_mem hEu hOu
  · refine ⟨E, ?_, hE, hEu⟩
    rintro _ ⟨k, rfl⟩
    exact heA _

/-- The single ultrafilter space of an ultrafilter `F` on `ℕ`: `ℕ` together with one new point,
every natural number isolated, the neighbourhoods of the new point being the sets containing it
whose trace on `ℕ` lies in `F`. -/
@[nolint unusedArguments]
def SingleUltrafilter (_F : Ultrafilter ℕ) : Type := Option ℕ

namespace SingleUltrafilter

variable {F : Ultrafilter ℕ}

/-- The identity equivalence between the single ultrafilter space and `Option ℕ`. -/
def equivOption (F : Ultrafilter ℕ) : SingleUltrafilter F ≃ Option ℕ := Equiv.refl _

/-- The single ultrafilter space is countable. -/
instance : Countable (SingleUltrafilter F) := inferInstanceAs (Countable (Option ℕ))

/-- The natural number `n` as a point of the single ultrafilter space. -/
def nat (F : Ultrafilter ℕ) (n : ℕ) : SingleUltrafilter F := (equivOption F).symm (some n)

/-- The point of the single ultrafilter space that is not a natural number. -/
def point (F : Ultrafilter ℕ) : SingleUltrafilter F := (equivOption F).symm none

/-- Distinct natural numbers are distinct points. -/
theorem nat_injective : Function.Injective (nat F) := Option.some_injective ℕ

/-- No natural number is the point `point F`. -/
theorem nat_ne_point (n : ℕ) : nat F n ≠ point F := Option.some_ne_none n

/-- Every point is `point F` or a natural number. -/
theorem eq_point_or_exists_nat (x : SingleUltrafilter F) : x = point F ∨ ∃ n, x = nat F n := by
  rcases x with _ | n
  exacts [Or.inl rfl, Or.inr ⟨n, rfl⟩]

/-- The topology of the single ultrafilter space: the natural numbers are isolated, and the
neighbourhood filter of `point F` is `pure (point F) ⊔ map (nat F) F`. -/
instance : TopologicalSpace (SingleUltrafilter F) := nhdsAdjoint (point F) (map (nat F) F)

/-- A set is open if and only if, when it contains `point F`, its trace on `ℕ` lies in `F`. -/
theorem isOpen_iff {s : Set (SingleUltrafilter F)} :
    IsOpen s ↔ (point F ∈ s → nat F ⁻¹' s ∈ F) :=
  Iff.rfl

/-- The neighbourhood filter of `point F`. -/
theorem nhds_point : 𝓝 (point F) = pure (point F) ⊔ map (nat F) F :=
  nhds_nhdsAdjoint_same _ _

/-- Every point other than `point F` is isolated. -/
theorem isOpen_singleton_of_ne {x : SingleUltrafilter F} (hx : x ≠ point F) : IsOpen {x} :=
  isOpen_singleton_nhdsAdjoint _ hx

/-- Every natural number is isolated. -/
theorem isOpen_singleton_nat (n : ℕ) : IsOpen {nat F n} :=
  isOpen_singleton_of_ne (nat_ne_point n)

/-- The point `point F` is not isolated. -/
theorem not_isOpen_singleton_point : ¬IsOpen {point F} := fun h ↦ by
  have : nat F ⁻¹' {point F} = ∅ := eq_empty_of_forall_notMem fun n hn ↦ nat_ne_point n hn
  exact F.empty_notMem (this ▸ isOpen_iff.1 h rfl)

/-- The single ultrafilter space is almost discrete: `point F` is its only non-isolated point. -/
theorem almostDiscreteSpace : AlmostDiscreteSpace (SingleUltrafilter F) :=
  ⟨⟨point F, not_isOpen_singleton_point, fun _ ↦ isOpen_singleton_of_ne⟩⟩

/-- A set whose trace on `ℕ` is not in `F` is closed. -/
theorem isClosed_of_preimage_notMem {s : Set (SingleUltrafilter F)} (hs : nat F ⁻¹' s ∉ F) :
    IsClosed s :=
  ⟨isOpen_iff.2 fun _ ↦ by rwa [preimage_compl, Ultrafilter.compl_mem_iff_notMem]⟩

/-- The single ultrafilter space is extremally disconnected, for every ultrafilter `F`. If the
trace of an open set `U` on `ℕ` lies in `F`, so does the trace of its closure, which is therefore
open; otherwise `U` is closed. -/
theorem extremallyDisconnected : ExtremallyDisconnected (SingleUltrafilter F) := by
  refine ⟨fun U hU ↦ ?_⟩
  by_cases h : nat F ⁻¹' U ∈ F
  · exact isOpen_iff.2 fun _ ↦ mem_of_superset h (preimage_mono subset_closure)
  · rwa [(isClosed_of_preimage_notMem h).closure_eq]

/-- The set of natural numbers is discrete. -/
theorem isDiscrete_compl_point : IsDiscrete ({point F}ᶜ : Set (SingleUltrafilter F)) :=
  isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦
    ⟨{y}, isOpen_singleton_of_ne hy, inter_eq_left.2 (singleton_subset_iff.2 hy)⟩

/-! ### Free ultrafilters -/

section Free

variable (hF : (F : Filter ℕ) ≤ cofinite)
include hF

/-- For a free ultrafilter, no finite set of natural numbers lies in `F`. -/
theorem notMem_of_finite {s : Set ℕ} (hs : s.Finite) : s ∉ F := fun h ↦
  F.compl_notMem_iff.2 h (hF hs.compl_mem_cofinite)

/-- For a free ultrafilter, every natural number is closed (and open). -/
theorem isClopen_singleton_of_ne {x : SingleUltrafilter F} (hx : x ≠ point F) : IsClopen {x} := by
  refine ⟨isClosed_of_preimage_notMem (notMem_of_finite hF ?_), isOpen_singleton_of_ne hx⟩
  exact (subsingleton_singleton.preimage nat_injective).finite

/-- For a free ultrafilter, the single ultrafilter space is totally separated: the natural numbers
are clopen points. -/
theorem totallySeparatedSpace : TotallySeparatedSpace (SingleUltrafilter F) := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  by_cases hx : x = point F
  · have hy : y ≠ point F := hx ▸ hxy.symm
    exact ⟨{y}ᶜ, (isClopen_singleton_of_ne hF hy).compl, hxy, by simp⟩
  · exact ⟨{x}, isClopen_singleton_of_ne hF hx, rfl, hxy.symm⟩

omit hF in
/-- Every compact subset of the single ultrafilter space is finite. If a
set `K` contains infinitely many natural numbers, split them into two disjoint infinite sets; one
of them is not in `F`, so it is closed, and it is discrete, so it is not compact. -/
theorem anticompactSpace : AnticompactSpace (SingleUltrafilter F) := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hKi
  set A := nat F ⁻¹' K
  have hA : A.Infinite := by
    refine fun hfin ↦ hKi ((hfin.image (nat F)).insert (point F) |>.subset fun x hx ↦ ?_)
    rcases eq_point_or_exists_nat x with rfl | ⟨n, rfl⟩
    exacts [mem_insert _ _, mem_insert_of_mem _ ⟨n, hx, rfl⟩]
  obtain ⟨B, hBA, hBi, hBF⟩ := exists_infinite_subset_notMem hA F
  set D := nat F '' B
  have hD : IsClosed D :=
    isClosed_of_preimage_notMem (by rwa [preimage_image_eq _ nat_injective])
  have hDK : D ⊆ K := by
    rintro _ ⟨n, hn, rfl⟩
    exact hBA hn
  have hDp : D ⊆ {point F}ᶜ := by
    rintro _ ⟨n, -, rfl⟩
    exact nat_ne_point n
  exact (hBi.image nat_injective.injOn)
    ((hK.of_isClosed_subset hD hDK).finite (isDiscrete_compl_point.mono hDp))

/-- For a free ultrafilter, the single ultrafilter space is not weakly locally compact: a compact
neighbourhood of `point F` would be finite, but its trace on `ℕ` lies in `F`. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace (SingleUltrafilter F) := by
  intro _
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (point F)
  rw [nhds_point] at hKn
  have hfin := anticompactSpace.finite_of_isCompact K hK
  exact notMem_of_finite hF (hfin.preimage nat_injective.injOn) (mem_map.1 hKn.2)

/-! ### The single ultrafilter space as a subspace of `βℕ` -/

omit hF in
/-- The map from the single ultrafilter space to the space of ultrafilters on `ℕ`: `n` goes to
the principal ultrafilter at `n`, and `point F` to `F`. -/
def toUltrafilter (F : Ultrafilter ℕ) (x : SingleUltrafilter F) : Ultrafilter ℕ :=
  Option.elim ((equivOption F) x) F pure

omit hF in
/-- A natural number goes to its principal ultrafilter. -/
theorem toUltrafilter_nat (n : ℕ) : toUltrafilter F (nat F n) = pure n := rfl

omit hF in
/-- The point `point F` goes to `F`. -/
theorem toUltrafilter_point : toUltrafilter F (point F) = F := rfl

omit hF in
/-- The map to the space of ultrafilters is continuous. -/
theorem continuous_toUltrafilter : Continuous (toUltrafilter F) := by
  refine ultrafilterBasis_is_basis.continuous_iff.2 ?_
  rintro _ ⟨s, rfl⟩
  exact isOpen_iff.2 fun h ↦ h

/-- For a free ultrafilter `F`, the single ultrafilter space is homeomorphic to its image in the
space of ultrafilters on `ℕ`: the subspace of the principal ultrafilters and `F`. -/
theorem isEmbedding_toUltrafilter : Topology.IsEmbedding (toUltrafilter F) := by
  have hpure (n : ℕ) : toUltrafilter F (point F) ≠ pure n := fun h ↦
    notMem_of_finite hF (finite_singleton n) (by
      rw [toUltrafilter_point] at h
      rw [h]
      exact Ultrafilter.mem_pure.2 rfl)
  refine ⟨Topology.isInducing_iff_nhds.2 fun x ↦ le_antisymm ?_ ?_, fun x y h ↦ ?_⟩
  · exact (continuous_toUltrafilter.tendsto x).le_comap
  · rcases eq_point_or_exists_nat x with rfl | ⟨n, rfl⟩
    · intro s hs
      rw [nhds_point] at hs
      refine ⟨{u | nat F ⁻¹' s ∈ u}, (ultrafilter_isOpen_basic _).mem_nhds hs.2, ?_⟩
      intro y hy
      rcases eq_point_or_exists_nat y with rfl | ⟨m, rfl⟩
      · exact hs.1
      · exact hy
    · intro s hs
      refine ⟨{u | {n} ∈ u}, (ultrafilter_isOpen_basic _).mem_nhds
        (Ultrafilter.mem_pure.2 rfl), ?_⟩
      intro y hy
      rcases eq_point_or_exists_nat y with rfl | ⟨m, rfl⟩
      · exact absurd hy (notMem_of_finite hF (finite_singleton n))
      · have : m = n := Ultrafilter.mem_pure.1 hy
        subst this
        exact mem_of_mem_nhds hs
  · rcases eq_point_or_exists_nat x with rfl | ⟨m, rfl⟩ <;>
      rcases eq_point_or_exists_nat y with rfl | ⟨n, rfl⟩
    · rfl
    · exact absurd h (hpure n)
    · exact absurd h.symm (hpure m)
    · exact congrArg _ (Ultrafilter.pure_injective h)

end Free

/-! ### The space at the hyperfilter -/

/-- The single ultrafilter space of the hyperfilter is totally separated. -/
theorem totallySeparatedSpace_hyperfilter :
    TotallySeparatedSpace (SingleUltrafilter (hyperfilter ℕ)) :=
  totallySeparatedSpace hyperfilter_le_cofinite

/-- The single ultrafilter space of the hyperfilter is extremally disconnected. -/
theorem extremallyDisconnected_hyperfilter :
    ExtremallyDisconnected (SingleUltrafilter (hyperfilter ℕ)) :=
  extremallyDisconnected

/-- The single ultrafilter space of the hyperfilter is almost discrete. -/
theorem almostDiscreteSpace_hyperfilter :
    AlmostDiscreteSpace (SingleUltrafilter (hyperfilter ℕ)) :=
  almostDiscreteSpace

/-- The single ultrafilter space of the hyperfilter is anticompact. -/
theorem anticompactSpace_hyperfilter : AnticompactSpace (SingleUltrafilter (hyperfilter ℕ)) :=
  anticompactSpace

/-- The single ultrafilter space of the hyperfilter is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace_hyperfilter :
    ¬WeaklyLocallyCompactSpace (SingleUltrafilter (hyperfilter ℕ)) :=
  not_weaklyLocallyCompactSpace hyperfilter_le_cofinite

/-- The single ultrafilter space of the hyperfilter embeds in the space of ultrafilters on `ℕ`. -/
theorem isEmbedding_toUltrafilter_hyperfilter :
    Topology.IsEmbedding (toUltrafilter (hyperfilter ℕ)) :=
  isEmbedding_toUltrafilter hyperfilter_le_cofinite

end SingleUltrafilter

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.FreeUltrafilterTopology
section _Consolidated_011

/-!
# The free ultrafilter topology

Let `F` be an ultrafilter on `ℕ`. The ultrafilter topology
`TopologyByExample.UltrafilterTopology F` is `ℕ` with the members of `F`, together with the empty
set, as its open sets.

When `F` is free (`(F : Filter ℕ) ≤ cofinite`), this is the free ultrafilter topology. Every value
is proved for an arbitrary free ultrafilter (or, where freeness is not needed, an arbitrary
ultrafilter), then stated for the particular free ultrafilter `Filter.hyperfilter ℕ`.

## Main definitions

* `TopologyByExample.UltrafilterTopology F`: the space, a type synonym for `ℕ`.
* `TopologyByExample.UltrafilterTopology.filter`: the ultrafilter `F` on the space.

## Main results

For every ultrafilter `F`:

* `TopologyByExample.UltrafilterTopology.isOpen_iff`: the open sets.
* `TopologyByExample.UltrafilterTopology.preirreducibleSpace`: any two nonempty open sets meet.
* `TopologyByExample.UltrafilterTopology.anticompactSpace`: every compact set is finite.

For every free ultrafilter `F`:

* `TopologyByExample.UltrafilterTopology.t1Space`;
* `TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace`.

The statements at `Filter.hyperfilter ℕ` carry the suffix `_hyperfilter`.

## Tags

ultrafilter, hyperconnected, door space, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The ultrafilter topology of an ultrafilter `F` on `ℕ`: the set `ℕ`, whose open sets are the
members of `F` and the empty set. -/
@[nolint unusedArguments]
def UltrafilterTopology (_F : Ultrafilter ℕ) : Type := ℕ

namespace UltrafilterTopology

variable {F : Ultrafilter ℕ}

/-- The identity equivalence between the ultrafilter topology and `ℕ`. -/
def equivNat (F : Ultrafilter ℕ) : UltrafilterTopology F ≃ ℕ := Equiv.refl _

/-- The ultrafilter topology is countable. -/
instance : Countable (UltrafilterTopology F) := inferInstanceAs (Countable ℕ)

/-- The ultrafilter `F`, as a filter on the space. -/
def filter (F : Ultrafilter ℕ) : Ultrafilter (UltrafilterTopology F) := F.map (equivNat F).symm

/-- Membership in `filter F` is membership in `F`. -/
theorem mem_filter {s : Set (UltrafilterTopology F)} :
    s ∈ filter F ↔ (equivNat F).symm ⁻¹' s ∈ F :=
  Ultrafilter.mem_map

/-- The ultrafilter topology: the open sets are the members of `F` and the empty set. -/
instance : TopologicalSpace (UltrafilterTopology F) where
  IsOpen s := s ∈ filter F ∨ s = ∅
  isOpen_univ := Or.inl univ_mem
  isOpen_inter s t := by
    rintro (hs | rfl) (ht | rfl)
    exacts [Or.inl (inter_mem hs ht), Or.inr (inter_empty s), Or.inr (empty_inter t),
      Or.inr (empty_inter _)]
  isOpen_sUnion k hk := by
    by_cases h : ∃ s ∈ k, s ∈ filter F
    · obtain ⟨s, hsk, hs⟩ := h
      exact Or.inl (mem_of_superset hs (subset_sUnion_of_mem hsk))
    · push Not at h
      exact Or.inr (sUnion_eq_empty.2 fun s hs ↦ (hk s hs).resolve_left (h s hs))

/-- A set is open if and only if it belongs to `F` or is empty. -/
theorem isOpen_iff {s : Set (UltrafilterTopology F)} : IsOpen s ↔ s ∈ filter F ∨ s = ∅ :=
  Iff.rfl

/-- A nonempty open set belongs to `F`. -/
theorem mem_filter_of_isOpen {s : Set (UltrafilterTopology F)} (hs : IsOpen s)
    (hne : s.Nonempty) : s ∈ filter F :=
  (isOpen_iff.1 hs).resolve_right hne.ne_empty

/-- Any two nonempty open sets meet: the space is hyperconnected, for every ultrafilter `F`. -/
theorem preirreducibleSpace : PreirreducibleSpace (UltrafilterTopology F) := by
  refine ⟨fun u v hu hv hu' hv' ↦ ?_⟩
  rw [univ_inter] at hu' hv' ⊢
  exact Ultrafilter.nonempty_of_mem
    (inter_mem (mem_filter_of_isOpen hu hu') (mem_filter_of_isOpen hv hv'))

/-- Every compact subset is finite, for every ultrafilter `F`. An infinite set `K` has an infinite
subset `B` outside `F`; the open sets `insert b Bᶜ`, `b ∈ B`, cover `K`, and each contains only
one point of `B`. -/
theorem anticompactSpace : AnticompactSpace (UltrafilterTopology F) := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hKi
  obtain ⟨B, hBK, hBi, hBF⟩ := exists_infinite_subset_notMem hKi (filter F)
  have hBc : Bᶜ ∈ filter F := (Ultrafilter.compl_mem_iff_notMem).2 hBF
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun b : B ↦ insert (b : UltrafilterTopology F) Bᶜ)
    (fun b ↦ Or.inl (mem_of_superset hBc (subset_insert _ _))) fun x hx ↦ by
      by_cases hxB : x ∈ B
      · exact mem_iUnion.2 ⟨⟨x, hxB⟩, mem_insert _ _⟩
      · obtain ⟨b⟩ := hBi.nonempty.to_subtype
        exact mem_iUnion.2 ⟨b, mem_insert_of_mem _ hxB⟩
  refine hBi ((t.finite_toSet.image Subtype.val).subset fun x hxB ↦ ?_)
  obtain ⟨b, hbt, hxb⟩ := mem_iUnion₂.1 (ht (hBK hxB))
  rcases hxb with rfl | hxc
  exacts [⟨b, hbt, rfl⟩, absurd hxB hxc]

/-! ### Free ultrafilters -/

section Free

variable (hF : (F : Filter ℕ) ≤ cofinite)
include hF

/-- For a free ultrafilter, no finite set belongs to `filter F`. -/
theorem notMem_filter_of_finite {s : Set (UltrafilterTopology F)} (hs : s.Finite) :
    s ∉ filter F := fun h ↦
  (filter F).compl_notMem_iff.2 h
    (mem_filter.2 (hF (hs.preimage (equivNat F).symm.injective.injOn).compl_mem_cofinite))

/-- For a free ultrafilter, the ultrafilter topology is T₁: the complement of a point is in `F`. -/
theorem t1Space : T1Space (UltrafilterTopology F) :=
  ⟨fun x ↦ ⟨Or.inl ((filter F).compl_mem_iff_notMem.2
    (notMem_filter_of_finite hF (finite_singleton x)))⟩⟩

/-- For a free ultrafilter, the ultrafilter topology is not weakly locally compact: a compact
neighbourhood of a point contains a nonempty open set, which is in `F` and so is infinite, but
compact sets are finite. -/
theorem not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace (UltrafilterTopology F) := by
  intro _
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds ((equivNat F).symm 0)
  obtain ⟨U, hUK, hU, hxU⟩ := mem_nhds_iff.1 hKn
  exact notMem_filter_of_finite hF ((anticompactSpace.finite_of_isCompact K hK).subset hUK)
    (mem_filter_of_isOpen hU ⟨_, hxU⟩)

end Free

/-! ### The space at the hyperfilter -/

/-- The free ultrafilter topology of the hyperfilter is hyperconnected. -/
theorem preirreducibleSpace_hyperfilter :
    PreirreducibleSpace (UltrafilterTopology (hyperfilter ℕ)) :=
  preirreducibleSpace

/-- Every compact subset of the free ultrafilter topology of the hyperfilter is finite. -/
theorem anticompactSpace_hyperfilter : AnticompactSpace (UltrafilterTopology (hyperfilter ℕ)) :=
  anticompactSpace

/-- The free ultrafilter topology of the hyperfilter is T₁. -/
theorem t1Space_hyperfilter : T1Space (UltrafilterTopology (hyperfilter ℕ)) :=
  t1Space hyperfilter_le_cofinite

/-- The free ultrafilter topology of the hyperfilter is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace_hyperfilter :
    ¬WeaklyLocallyCompactSpace (UltrafilterTopology (hyperfilter ℕ)) :=
  not_weaklyLocallyCompactSpace hyperfilter_le_cofinite

end UltrafilterTopology

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.KatetovSubspace
section _Consolidated_012

/-!
# Katětov's subspace of `βℕ`

Enumerate the rationals as `rat : ℕ ≃ ℚ`. For a real number `r` let `approx r n = ⌊2ⁿ r⌋ / 2ⁿ`, the
`n`-th dyadic truncation of `r`, and `code r n = rat.symm (approx r n)` its index. Fix a free
ultrafilter `v` on `ℕ` and let `point v r = v.map (code r)`, the ultrafilter of the sets `A` with
`{n | code r n ∈ A} ∈ v`. Katětov's space `KatetovSubspace v` is the subspace of
`βℕ = Ultrafilter ℕ` made of the principal ultrafilters and the ultrafilters `point v r` with
`r` irrational.

The key fact is `setOf_mem_point`: for every neighbourhood `V` of `r`, the set of indices of the
rationals in `V` belongs to `point v r`. So for `r` irrational `point v r` is free, and for `r ≠ t`
the set `range (code r)` belongs to `point v r` but not to `point v t`.

## Main statements

* `separableSpace`: the principal ultrafilters form a countable dense set.
* `extremallyDisconnected`: the space is a dense subspace of the extremally disconnected space
  `βℕ`.
* `scatteredSpace`: every principal ultrafilter is isolated, and the other points form a discrete
  set.
* `exists_closed_discrete_continuum_le`: the points `point v r`, `r` irrational, form a closed
  discrete set of cardinality `𝔠`.
* `not_weaklyLocallyCompactSpace`: no point `point v r` has a compact neighbourhood.
* `not_pseudocompactSpace`: the integer part of the rational enumerated by a point (the integer `m`
  with `{k | ⌊rat k⌋ = m}` in the ultrafilter) is a continuous unbounded function.

The statements are proved for every free ultrafilter `v`; the ones at `Filter.hyperfilter ℕ`
carry the suffix `_hyperfilter`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace KatetovSubspace

/-! ### The points -/

/-- An enumeration of the rationals. -/
noncomputable def rat : ℕ ≃ ℚ := (Denumerable.eqv ℚ).symm

/-- The `n`-th dyadic truncation `⌊2ⁿ r⌋ / 2ⁿ` of a real number `r`. -/
noncomputable def approx (r : ℝ) (n : ℕ) : ℚ := (⌊r * 2 ^ n⌋ : ℚ) / 2 ^ n

/-- The index of the `n`-th dyadic truncation of `r` in the enumeration of the rationals. -/
noncomputable def code (r : ℝ) (n : ℕ) : ℕ := rat.symm (approx r n)

/-- The ultrafilter on `ℕ` of the sets containing the indices of the dyadic truncations of `r`
along the ultrafilter `v`. -/
noncomputable def point (v : Ultrafilter ℕ) (r : ℝ) : Ultrafilter ℕ := v.map (code r)

theorem approx_cast (r : ℝ) (n : ℕ) : (approx r n : ℝ) = ⌊r * 2 ^ n⌋ / 2 ^ n := by
  simp [approx]

/-- The dyadic truncations of `r` lie within `2⁻ⁿ` below `r`. -/
theorem approx_le_and_sub_lt (r : ℝ) (n : ℕ) :
    (approx r n : ℝ) ≤ r ∧ r - (2 ^ n)⁻¹ < approx r n := by
  have h2 : (0 : ℝ) < 2 ^ n := by positivity
  rw [approx_cast]
  refine ⟨(div_le_iff₀ h2).2 (Int.floor_le _), ?_⟩
  rw [lt_div_iff₀ h2, sub_mul, inv_mul_cancel₀ h2.ne']
  linarith [Int.lt_floor_add_one (r * 2 ^ n)]

/-- The dyadic truncations of `r` converge to `r`. -/
theorem tendsto_approx (r : ℝ) : Tendsto (fun n ↦ (approx r n : ℝ)) atTop (𝓝 r) := by
  have h : Tendsto (fun n : ℕ ↦ r - ((2 : ℝ) ^ n)⁻¹) atTop (𝓝 r) := by
    simpa using tendsto_const_nhds.sub
      (tendsto_inv_atTop_zero.comp (tendsto_pow_atTop_atTop_of_one_lt (one_lt_two (α := ℝ))))
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le h tendsto_const_nhds
    (fun n ↦ (approx_le_and_sub_lt r n).2.le) fun n ↦ (approx_le_and_sub_lt r n).1

variable {v : Ultrafilter ℕ}

/-- For every neighbourhood `V` of `r`, the indices of the rationals in `V` form a member of
`point v r`. -/
theorem setOf_mem_point (hv : (v : Filter ℕ) ≤ cofinite) {r : ℝ} {V : Set ℝ} (hV : V ∈ 𝓝 r) :
    {k | (rat k : ℝ) ∈ V} ∈ point v r := by
  have h : {n | (approx r n : ℝ) ∈ V} ∈ (cofinite : Filter ℕ) := by
    rw [Nat.cofinite_eq_atTop]
    exact tendsto_approx r hV
  refine Ultrafilter.mem_map.2 (hv ?_)
  simpa [code] using h

/-- A finite set belongs to no free ultrafilter. -/
theorem notMem_of_le_cofinite {u : Ultrafilter ℕ} (hu : (u : Filter ℕ) ≤ cofinite) {s : Set ℕ}
    (hs : s.Finite) : s ∉ u :=
  Ultrafilter.compl_mem_iff_notMem.1 (hu hs.compl_mem_cofinite)

/-- For `r` irrational, `point v r` is free. -/
theorem point_le_cofinite (hv : (v : Filter ℕ) ≤ cofinite) {r : ℝ} (hr : Irrational r) :
    ((point v r : Ultrafilter ℕ) : Filter ℕ) ≤ cofinite := by
  refine (point v r).le_cofinite_or_eq_pure.resolve_right ?_
  rintro ⟨k, hk⟩
  have h : {j | (rat j : ℝ) ∈ ({(rat k : ℝ)}ᶜ : Set ℝ)} ∈ point v r :=
    setOf_mem_point hv (isOpen_compl_singleton.mem_nhds (hr.ne_rat (rat k)))
  rw [hk, Ultrafilter.mem_pure] at h
  exact h rfl

/-- The set of indices of the dyadic truncations of `r` belongs to `point v r`. -/
theorem range_code_mem (r : ℝ) : range (code r) ∈ point v r :=
  Ultrafilter.mem_map.2 (by rw [preimage_range]; exact univ_mem)

/-- For `r ≠ t` with `t` irrational, the set of indices of the dyadic truncations of `r` does not
belong to `point v t`: it meets the indices of the rationals near `t` in a finite set. -/
theorem range_code_notMem (hv : (v : Filter ℕ) ≤ cofinite) {r t : ℝ} (ht : Irrational t)
    (hrt : r ≠ t) :
    range (code r) ∉ point v t := by
  obtain ⟨V, W, hV, hW, hrV, htW, hVW⟩ := t2_separation hrt
  have hfin : {n | (approx r n : ℝ) ∈ W}.Finite := by
    have h : {n | (approx r n : ℝ) ∈ V} ∈ (cofinite : Filter ℕ) := by
      rw [Nat.cofinite_eq_atTop]
      exact tendsto_approx r (hV.mem_nhds hrV)
    refine (mem_cofinite.1 h).subset fun n hn ↦ ?_
    exact fun hnV ↦ hVW.le_bot ⟨hnV, hn⟩
  intro hmem
  have hW' := setOf_mem_point hv (r := t) (hW.mem_nhds htW)
  refine notMem_of_le_cofinite (point_le_cofinite hv ht) (hfin.image (code r))
    (mem_of_superset (inter_mem hmem hW') ?_)
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, by simpa [code] using hn, rfl⟩

/-- The points of different irrationals are different. -/
theorem point_injOn (hv : (v : Filter ℕ) ≤ cofinite) : InjOn (point v) {r | Irrational r} := by
  intro r _ t ht h
  by_contra hrt
  exact range_code_notMem hv ht hrt (h ▸ range_code_mem r)

/-- For `t` irrational, the indices of the dyadic truncations of `r` belong to `point v t` exactly
when `r = t`. -/
theorem range_code_mem_point_iff (hv : (v : Filter ℕ) ≤ cofinite) {r t : ℝ} (ht : Irrational t) :
    range (code r) ∈ point v t ↔ r = t :=
  ⟨fun h ↦ by_contra fun hrt ↦ range_code_notMem hv ht hrt h, by rintro rfl; exact range_code_mem r⟩

/-- If `point v t` contains the indices of the dyadic truncations of `r`, then `t = r`. -/
theorem eq_of_range_code_mem (hv : (v : Filter ℕ) ≤ cofinite) {r t : ℝ} (ht : Irrational t)
    (h : range (code r) ∈ point v t) : r = t :=
  by_contra fun hrt ↦ range_code_notMem hv ht hrt h

/-! ### The space -/

/-- The principal ultrafilters together with the ultrafilters `point v r`, `r` irrational. -/
noncomputable def katetovSet (v : Ultrafilter ℕ) : Set (Ultrafilter ℕ) :=
  range pure ∪ point v '' {r | Irrational r}

/-- **Katětov's subspace of `βℕ`**: the principal ultrafilters on `ℕ` and the ultrafilters
`point v r`, `r` irrational, as a subspace of `Ultrafilter ℕ`. -/
abbrev _root_.TopologyByExample.KatetovSubspace (v : Ultrafilter ℕ) : Type := katetovSet v

/-- The principal ultrafilter of `k`, as a point of the space. -/
def nat (v : Ultrafilter ℕ) (k : ℕ) : KatetovSubspace v := ⟨pure k, Or.inl ⟨k, rfl⟩⟩

/-- The space is nonempty. -/
instance (v : Ultrafilter ℕ) : Nonempty (KatetovSubspace v) := ⟨nat v 0⟩

/-- A point of the space is principal or of the form `point v r` with `r` irrational. -/
theorem mem_katetovSet {u : Ultrafilter ℕ} :
    u ∈ katetovSet v ↔ (∃ k, u = pure k) ∨ ∃ r, Irrational r ∧ point v r = u := by
  simp [katetovSet, eq_comm]

/-- The principal ultrafilters are dense in `βℕ`, so the space is a dense subset. -/
theorem dense_katetovSet : Dense (katetovSet v) :=
  denseRange_pure.mono subset_union_left

/-- A principal ultrafilter `pure k` is the only ultrafilter containing `{k}`. -/
theorem eq_pure_of_singleton_mem {u : Ultrafilter ℕ} {k : ℕ} (h : {k} ∈ u) : u = pure k := by
  obtain ⟨j, hj, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton k) h
  rw [mem_singleton_iff.1 hj]

/-- The set of principal ultrafilters is open in the space. -/
theorem isOpen_setOf_mem_range_pure : IsOpen {x : KatetovSubspace v | x.val ∈ range pure} := by
  refine isOpen_iff_mem_nhds.2 ?_
  rintro x ⟨k, hk⟩
  refine mem_of_superset (continuous_subtypeVal.continuousAt.preimage_mem_nhds
    ((ultrafilter_isOpen_basic {k}).mem_nhds (by simp [← hk]))) ?_
  intro y hy
  exact ⟨k, (eq_pure_of_singleton_mem hy).symm⟩

/-- The space is separable: the principal ultrafilters are dense. -/
theorem separableSpace : SeparableSpace (KatetovSubspace v) := by
  refine ⟨⟨range (nat v), countable_range _, Subtype.dense_iff.2 ?_⟩⟩
  rw [← range_comp]
  exact fun _ _ ↦ denseRange_pure.closure_range ▸ mem_univ _

/-- The space is extremally disconnected, as a dense subspace of `βℕ`. -/
theorem extremallyDisconnected : ExtremallyDisconnected (KatetovSubspace v) :=
  have := StoneCechNaturals.extremallyDisconnected
  ExtremallyDisconnected.of_dense dense_katetovSet

/-- The space is totally separated, as a subspace of `βℕ`. -/
theorem totallySeparatedSpace : TotallySeparatedSpace (KatetovSubspace v) := inferInstance

/-- The space is zero-dimensional, as a subspace of `βℕ`. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace (KatetovSubspace v) := inferInstance

/-- The basic open set of the indices of the dyadic truncations of `r` contains no other point of
the space outside the principal ultrafilters than `point v r`. -/
theorem eq_of_mem_of_notMem_range_pure (hv : (v : Filter ℕ) ≤ cofinite) {r : ℝ}
    {x : KatetovSubspace v}
    (hx : range (code r) ∈ x.val) (hxp : x.val ∉ range pure) : x.val = point v r := by
  rcases mem_katetovSet.1 x.property with ⟨k, hk⟩ | ⟨t, ht, htx⟩
  · exact absurd ⟨k, hk.symm⟩ hxp
  · rw [← htx] at hx ⊢
    rw [eq_of_range_code_mem hv ht hx]

/-- The space is scattered: a principal ultrafilter is isolated, and a set of non-principal
points has each point `point v r` isolated by the basic open set of `range (code r)`. -/
theorem scatteredSpace (hv : (v : Filter ℕ) ≤ cofinite) : ScatteredSpace (KatetovSubspace v) := by
  refine scatteredSpace_iff_exists_isolated.2 fun S hS ↦ ?_
  by_cases hp : ∃ x ∈ S, x.val ∈ range pure
  · obtain ⟨x, hxS, k, hk⟩ := hp
    refine ⟨x, hxS, Subtype.val ⁻¹' {u | {k} ∈ u},
      continuous_subtypeVal.continuousAt.preimage_mem_nhds
        ((ultrafilter_isOpen_basic {k}).mem_nhds (by simp [← hk])), ?_⟩
    rintro y ⟨hy, -⟩
    exact Subtype.ext ((eq_pure_of_singleton_mem hy).trans hk)
  · push Not at hp
    obtain ⟨x, hxS⟩ := hS
    obtain ⟨r, hr, hrx⟩ : ∃ r, Irrational r ∧ point v r = x.val :=
      (mem_katetovSet.1 x.property).resolve_left fun ⟨k, hk⟩ ↦ hp x hxS ⟨k, hk.symm⟩
    refine ⟨x, hxS, Subtype.val ⁻¹' {u | range (code r) ∈ u},
      continuous_subtypeVal.continuousAt.preimage_mem_nhds
        ((ultrafilter_isOpen_basic _).mem_nhds (by simp [← hrx, range_code_mem])), ?_⟩
    rintro y ⟨hy, hyS⟩
    exact Subtype.ext ((eq_of_mem_of_notMem_range_pure hv hy (hp y hyS)).trans hrx)

/-- The irrationals have the cardinality of the continuum. -/
theorem mk_irrational : #{r : ℝ | Irrational r} = 𝔠 := by
  have h : #(range ((↑) : ℚ → ℝ)) < #ℝ := by
    rw [mk_real]
    exact (le_aleph0_iff_set_countable.2 (countable_range _)).trans_lt aleph0_lt_continuum
  rw [← mk_real, ← mk_compl_of_infinite _ h]
  rfl

/-- The non-principal points of the space form a closed discrete set of cardinality `𝔠`. -/
theorem exists_closed_discrete_continuum_le (hv : (v : Filter ℕ) ≤ cofinite) :
    ∃ s : Set (KatetovSubspace v), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨{x | x.val ∉ range pure}, isOpen_setOf_mem_range_pure.isClosed_compl, ?_, ?_⟩
  · refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun x hx ↦ ?_
    obtain ⟨r, hr, hrx⟩ : ∃ r, Irrational r ∧ point v r = x.val :=
      (mem_katetovSet.1 x.property).resolve_left fun ⟨k, hk⟩ ↦ hx ⟨k, hk.symm⟩
    refine ⟨Subtype.val ⁻¹' {u | range (code r) ∈ u},
      (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal, ?_⟩
    ext y
    refine ⟨fun ⟨hy, hyp⟩ ↦ Subtype.ext ((eq_of_mem_of_notMem_range_pure hv hy hyp).trans hrx),
      ?_⟩
    rintro rfl
    exact ⟨by simp [← hrx, range_code_mem], hx⟩
  · rw [← mk_irrational]
    let f : {r : ℝ | Irrational r} → {x : KatetovSubspace v | x.val ∉ range pure} := fun r ↦
      ⟨⟨point v r, Or.inr ⟨r, r.property, rfl⟩⟩, fun ⟨k, hk⟩ ↦
        notMem_of_le_cofinite (point_le_cofinite hv r.property) (finite_singleton k)
          (by
            rw [show point v r = pure k from hk.symm]
            exact Ultrafilter.mem_pure.2 rfl)⟩
    refine mk_le_of_injective (f := f) fun r t h ↦
      Subtype.ext (point_injOn hv r.property t.property ?_)
    simpa [f] using congrArg (fun x ↦ x.val.val) h

/-- An ultrafilter containing a set `C` lies in the closure of the principal ultrafilters of the
points of `C`. -/
theorem mem_closure_image_pure {u : Ultrafilter ℕ} {C : Set ℕ} (hC : C ∈ u) :
    u ∈ closure (pure '' C) := by
  refine ultrafilterBasis_is_basis.mem_closure_iff.2 ?_
  rintro _ ⟨D, rfl⟩ hD
  obtain ⟨k, hkD, hkC⟩ := u.nonempty_of_mem (inter_mem hD hC)
  exact ⟨pure k, Ultrafilter.mem_pure.2 hkD, k, hkC, rfl⟩

/-- The space is not weakly locally compact: a compact neighbourhood of `point v √2` would contain
the principal ultrafilters of an infinite set `C` of indices of dyadic truncations of `√2`, with
`C ∉ point v √2`; it is closed in `βℕ`, so it would contain a free ultrafilter containing `C`,
which is no point of the space. -/
theorem not_weaklyLocallyCompactSpace (hv : (v : Filter ℕ) ≤ cofinite) :
    ¬WeaklyLocallyCompactSpace (KatetovSubspace v) := by
  intro h
  set r := √2
  have hr : Irrational r := irrational_sqrt_two
  let x : KatetovSubspace v := ⟨point v r, Or.inr ⟨r, hr, rfl⟩⟩
  obtain ⟨K, hK, hKx⟩ := h.exists_compact_mem_nhds x
  rw [nhds_subtype, mem_comap] at hKx
  obtain ⟨O, hO, hOK⟩ := hKx
  obtain ⟨_, ⟨A, rfl⟩, hA, hAO⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hO
  have hB : A ∩ range (code r) ∈ point v r := inter_mem hA (range_code_mem r)
  have hBinf : (A ∩ range (code r)).Infinite := fun hfin ↦
    notMem_of_le_cofinite (point_le_cofinite hv hr) hfin hB
  obtain ⟨C, hCB, hCinf, hCr⟩ := exists_infinite_subset_notMem hBinf (point v r)
  have := hCinf.cofinite_inf_principal_neBot
  set G := Ultrafilter.of (cofinite ⊓ 𝓟 C)
  have hGle : (G : Filter ℕ) ≤ cofinite ⊓ 𝓟 C := Ultrafilter.of_le _
  have hGC : C ∈ G := le_principal_iff.1 (hGle.trans inf_le_right)
  have hGfree : (G : Filter ℕ) ≤ cofinite := hGle.trans inf_le_left
  have hsub : pure '' C ⊆ Subtype.val '' K := by
    rintro _ ⟨k, hk, rfl⟩
    refine ⟨nat v k, hOK (hAO (Ultrafilter.mem_pure.2 (hCB hk).1)), rfl⟩
  have hGK : G ∈ Subtype.val '' K :=
    closure_minimal hsub (hK.image continuous_subtypeVal).isClosed (mem_closure_image_pure hGC)
  obtain ⟨y, -, hyG⟩ := hGK
  rcases mem_katetovSet.1 y.property with ⟨k, hk⟩ | ⟨t, ht, hty⟩
  · refine notMem_of_le_cofinite hGfree (finite_singleton k) ?_
    rw [← hyG, hk]
    exact Ultrafilter.mem_pure.2 rfl
  · have hrange : range (code r) ∈ point v t := by
      rw [hty, hyG]
      exact mem_of_superset hGC fun k hk ↦ (hCB hk).2
    have hrt := eq_of_range_code_mem hv ht hrange
    subst hrt
    exact hCr (by rw [hty, hyG]; exact hGC)

/-! ### Not pseudocompact -/

open scoped Classical in
/-- The integer `m` for which the ultrafilter `u` contains the indices of the rationals with
integer part `m`, if there is one (and `0` otherwise). -/
noncomputable def floorIndex (u : Ultrafilter ℕ) : ℤ :=
  if h : ∃ m : ℤ, {k | ⌊rat k⌋ = m} ∈ u then h.choose else 0

theorem floorIndex_eq {u : Ultrafilter ℕ} {m : ℤ} (h : {k | ⌊rat k⌋ = m} ∈ u) :
    floorIndex u = m := by
  have hex : ∃ m : ℤ, {k | ⌊rat k⌋ = m} ∈ u := ⟨m, h⟩
  rw [floorIndex, dite_eq_left_of_eq_true (eq_true hex)]
  obtain ⟨k, hk1, hk2⟩ := u.nonempty_of_mem (inter_mem hex.choose_spec h)
  exact hk1.symm.trans hk2

/-- Every point of the space contains the indices of the rationals with some integer part. -/
theorem exists_setOf_floor_mem (hv : (v : Filter ℕ) ≤ cofinite) (x : KatetovSubspace v) :
    ∃ m : ℤ, {k | ⌊rat k⌋ = m} ∈ x.val := by
  rcases mem_katetovSet.1 x.property with ⟨k, hk⟩ | ⟨r, hr, hrx⟩
  · exact ⟨⌊rat k⌋, by rw [hk]; exact Ultrafilter.mem_pure.2 rfl⟩
  · refine ⟨⌊r⌋, ?_⟩
    have hlt : (⌊r⌋ : ℝ) < r := (Int.floor_le r).lt_of_ne (hr.ne_int _).symm
    have h := setOf_mem_point hv (v := v) (Ioo_mem_nhds hlt (Int.lt_floor_add_one r))
    rw [← hrx]
    refine mem_of_superset h fun k hk ↦ ?_
    simp only [mem_ofPred_eq, mem_Ioo] at hk ⊢
    rw [← Rat.floor_cast (α := ℝ), Int.floor_eq_iff]
    exact ⟨hk.1.le, hk.2⟩

/-- The integer part of the rationals enumerated along a point, as a continuous real function on
the space: it is constant on the open set of the points containing the indices of the rationals
with a given integer part. -/
noncomputable def floorFunction (hv : (v : Filter ℕ) ≤ cofinite) : C(KatetovSubspace v, ℝ) where
  toFun x := floorIndex x.val
  continuous_toFun := by
    refine continuous_iff_continuousAt.2 fun x ↦ ?_
    obtain ⟨m, hm⟩ := exists_setOf_floor_mem hv x
    refine (continuousAt_const (y := (m : ℝ))).congr ?_
    filter_upwards [continuous_subtypeVal.continuousAt.preimage_mem_nhds
      ((ultrafilter_isOpen_basic _).mem_nhds hm)] with y hy
    rw [floorIndex_eq hy]

/-- The space is not pseudocompact: the integer part of the rationals enumerated along a point is
a continuous unbounded function. -/
theorem not_pseudocompactSpace (hv : (v : Filter ℕ) ≤ cofinite) :
    ¬PseudocompactSpace (KatetovSubspace v) := by
  intro h
  refine not_bddAbove_iff.2 (fun M ↦ ?_) (h.bddAbove_and_bddBelow_range (floorFunction hv)).1
  refine ⟨_, ⟨nat v (rat.symm ((⌊M⌋ + 1 : ℤ) : ℚ)), rfl⟩, ?_⟩
  have h1 : floorIndex (pure (rat.symm ((⌊M⌋ + 1 : ℤ) : ℚ))) = ⌊M⌋ + 1 :=
    floorIndex_eq (Ultrafilter.mem_pure.2 (by simp))
  change M < (floorIndex (pure (rat.symm ((⌊M⌋ + 1 : ℤ) : ℚ))) : ℝ)
  rw [h1]
  push_cast
  exact Int.lt_floor_add_one M

/-! ### The space at the hyperfilter -/

/-- Katětov's space at the hyperfilter is separable. -/
theorem separableSpace_hyperfilter : SeparableSpace (KatetovSubspace (hyperfilter ℕ)) :=
  separableSpace

/-- Katětov's space at the hyperfilter is extremally disconnected. -/
theorem extremallyDisconnected_hyperfilter :
    ExtremallyDisconnected (KatetovSubspace (hyperfilter ℕ)) :=
  extremallyDisconnected

/-- Katětov's space at the hyperfilter is totally separated. -/
theorem totallySeparatedSpace_hyperfilter :
    TotallySeparatedSpace (KatetovSubspace (hyperfilter ℕ)) :=
  totallySeparatedSpace

/-- Katětov's space at the hyperfilter is zero-dimensional. -/
theorem zeroDimensionalSpace_hyperfilter :
    ZeroDimensionalSpace (KatetovSubspace (hyperfilter ℕ)) :=
  zeroDimensionalSpace

/-- Katětov's space at the hyperfilter is scattered. -/
theorem scatteredSpace_hyperfilter : ScatteredSpace (KatetovSubspace (hyperfilter ℕ)) :=
  scatteredSpace hyperfilter_le_cofinite

/-- Katětov's space at the hyperfilter has a closed discrete set of cardinality `𝔠`. -/
theorem exists_closed_discrete_continuum_le_hyperfilter :
    ∃ s : Set (KatetovSubspace (hyperfilter ℕ)), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  exists_closed_discrete_continuum_le hyperfilter_le_cofinite

/-- Katětov's space at the hyperfilter is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace_hyperfilter :
    ¬WeaklyLocallyCompactSpace (KatetovSubspace (hyperfilter ℕ)) :=
  not_weaklyLocallyCompactSpace hyperfilter_le_cofinite

/-- Katětov's space at the hyperfilter is not pseudocompact. -/
theorem not_pseudocompactSpace_hyperfilter :
    ¬PseudocompactSpace (KatetovSubspace (hyperfilter ℕ)) :=
  not_pseudocompactSpace hyperfilter_le_cofinite

end KatetovSubspace

end TopologyByExample

end

end _Consolidated_012
