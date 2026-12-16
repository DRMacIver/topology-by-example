/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Compactification.StoneCech
import all TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.Spaces.General.Bundle31
import all TopologyByExample.Spaces.General.Bundle31
import all TopologyByExample.Theorems.AlgebraicTopology.Bundle03
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle04
public import TopologyByExample.Theorems.CWComplexes.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle09
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.General.Bundle22
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle08
import all TopologyByExample.Theorems.HomeomorphismGroups.Bundle08
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.MetricAndDimension.Bundle07
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.CofiniteAndFilter.Bundle09`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CocountableBouquet
section _Consolidated_001

/-!
# A cocountable bouquet of four-point circles

An uncountable family of finite circles meets at a point. Every neighbourhood
of the common point contains all but countably many circles. This gives an
anticompact P-space admitting no injective convergent sequence, with essential
loops in every neighbourhood of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Filter
noncomputable section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A P-space without injective convergent sequences has only finite compact subsets. -/
theorem PSpace.anticompact_of_noSequence [PSpace X] (h : ¬ HasNontrivialConvergentSequence X) :
    AnticompactSpace X :=
  ⟨fun _ ↦ PSpace.finite_of_isCompact_of_not_hasNontrivialConvergentSequence h⟩

/-- A compact set covered by finite neighbourhoods is finite. -/
theorem LocallyFiniteSpace.anticompact [h : LocallyFiniteSpace X] : AnticompactSpace X := by
  choose U hu hf using h.out
  constructor
  intro K hk
  obtain ⟨t, _, ht⟩ := hk.elim_nhds_subcover U fun x _ ↦ hu x
  exact (t.finite_toSet.biUnion fun x _ ↦ hf x).subset ht

namespace CocountableBouquet

/-- The two lower points in each circle are labelled by the group of order two. -/
abbrev G := Multiplicative (ZMod 2)

/-- A common upper point, and in each circle a second upper point and two lower points. -/
inductive Space
  /-- The common point. -/
  | hub
  /-- In branch i, none labels the upper point and some g labels a lower point. -/
  | mark (i : ℝ) (label : Option G)

open Space TwoTops

instance : Nontrivial Space := ⟨hub, mark 0 none, by simp⟩

/-- The indices of circles with some off-centre point outside U. -/
def omitted (U : Set Space) : Set ℝ := {i | ∃ l, mark i l ∉ U}

instance : TopologicalSpace Space where
  IsOpen U := (∀ i g, mark i (some g) ∈ U → hub ∈ U ∧ mark i none ∈ U) ∧
    (hub ∈ U → (omitted U).Countable)
  isOpen_univ := by simp [omitted]
  isOpen_inter U V hu hv := by
    refine ⟨fun i g h ↦ ?_, fun h ↦ ((hu.2 h.1).union (hv.2 h.2)).mono ?_⟩
    · obtain ⟨ha, hb⟩ := hu.1 i g h.1
      obtain ⟨ha', hb'⟩ := hv.1 i g h.2
      exact ⟨⟨ha, ha'⟩, hb, hb'⟩
    rintro i ⟨l, hl⟩
    by_cases hi : mark i l ∈ U
    · exact Or.inr ⟨l, fun h ↦ hl ⟨hi, h⟩⟩
    exact Or.inl ⟨l, hi⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro i g ⟨U, hu, h⟩
      exact ⟨⟨U, hu, ((hs _ hu).1 i g h).1⟩, U, hu, ((hs _ hu).1 i g h).2⟩
    rintro ⟨U, hu, h⟩
    refine ((hs _ hu).2 h).mono ?_
    rintro i ⟨l, hl⟩
    exact ⟨l, fun h ↦ hl ⟨U, hu, h⟩⟩

/-- The exceptions to a countable intersection still involve only countably many branches. -/
theorem pSpace : PSpace Space where
  isOpen_of_isGδ s hs := by
    obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
    constructor
    · intro i g h
      have hv (n : ℕ) := (hu n).1 i g (mem_iInter.mp h n)
      exact ⟨mem_iInter.mpr fun n ↦ (hv n).1, mem_iInter.mpr fun n ↦ (hv n).2⟩
    intro h
    refine (countable_iUnion fun n ↦ (hu n).2 (mem_iInter.mp h n)).mono ?_
    rintro i ⟨l, hl⟩
    simp only [mem_iInter, not_forall] at hl
    obtain ⟨n, hn⟩ := hl
    exact mem_iUnion.mpr ⟨n, l, hn⟩

private def index : Space → ℝ
  | hub => 0
  | mark i _ => i

/-- A convergent sequence is eventually contained in a single circle. -/
theorem not_sequence : ¬ HasNontrivialConvergentSequence Space := by
  rintro ⟨f, x, hi, ht⟩
  let S := range (index ∘ f)
  let U := {v : Space | v = hub ∨ index v = index x ∨ index v ∉ S}
  have ho : IsOpen U := by
    refine ⟨fun _ _ h ↦ ⟨Or.inl rfl, ?_⟩, fun _ ↦ (countable_range (index ∘ f)).mono ?_⟩
    · simpa [U, index] using h
    rintro i ⟨l, hl⟩
    by_contra hn
    exact hl (Or.inr (Or.inr hn))
  have hx : x ∈ U := Or.inr (Or.inl rfl)
  obtain ⟨N, hn⟩ := eventually_atTop.mp (ht (ho.mem_nhds hx))
  let B := insert hub (range (mark (index x)))
  have hb : B.Finite := (finite_range _).insert _
  have hm (n : ℕ) : f (n + N) ∈ B := by
    rcases hn (n + N) (Nat.le_add_left _ _) with h | h | h
    · exact Or.inl h
    · generalize f (n + N) = v at h ⊢
      cases v with
      | hub => exact Or.inl rfl
      | mark i l => exact Or.inr ⟨l, by rw [← h]; rfl⟩
    exact (h (mem_range_self (f := index ∘ f) (n + N))).elim
  have := hb.to_subtype
  have : Finite ℕ := Finite.of_injective (fun n ↦ (⟨f (n + N), hm n⟩ : B))
    fun _ _ h ↦ Nat.add_right_cancel (hi (congrArg Subtype.val h))
  exact not_finite ℕ

private def branch (i : ℝ) : TwoTops G → Space
  | a => hub
  | b => mark i none
  | TwoTops.lower g => mark i (some g)

private def localPoint : Option G → TwoTops G
  | none => b
  | some g => lower g

open Classical in
private def collapse (i : ℝ) : Space → TwoTops G
  | hub => a
  | mark j l => if j = i then localPoint l else a

private theorem retract (i : ℝ) : LeftInverse (collapse i) (branch i) := by
  intro x
  cases x <;> simp [branch, collapse, localPoint]

private theorem continuous_branch (i : ℝ) : Continuous (branch i) :=
  continuous_def.mpr fun _ hu g hg ↦ hu.1 i g hg

private theorem continuous_collapse (i : ℝ) : Continuous (collapse i) := by
  apply continuous_def.mpr
  intro U hu
  constructor
  · intro j g h
    by_cases he : j = i
    · subst j
      have hg : lower g ∈ U := by simpa [collapse, localPoint] using h
      simpa [collapse, localPoint] using hu g hg
    have ha : a ∈ U := by simpa [collapse, he] using h
    simpa [collapse, he] using ha
  intro hh
  refine (countable_singleton i).mono ?_
  rintro j ⟨l, hl⟩
  by_contra h
  have he : j ≠ i := h
  apply hl
  simpa [collapse, he] using (show a ∈ U from hh)

/-- Each point can be joined to the common point inside its branch. -/
theorem pathConnected : PathPreconnectedSpace Space := by
  have h : PathPreconnectedSpace (TwoTops G) := TwoTops.pathConnected
  have hj (i : ℝ) (x : TwoTops G) : Joined hub (branch i x) :=
    (h.joined a x).map (continuous_branch i)
  have hh (v : Space) : Joined hub v := by
    cases v with
    | hub => exact Joined.refl _
    | mark i l =>
      cases l with
      | none => exact hj i b
      | some g => exact hj i (lower g)
  exact ⟨fun x y ↦ (hh x).symm.trans (hh y)⟩

private def other : G := Multiplicative.ofAdd 1

private theorem other_ne : other ≠ 1 := fun h ↦ one_ne_zero
  (show (1 : ZMod 2) = 0 from congrArg Multiplicative.toAdd h)

/-- Every neighbourhood of the common point contains a whole retract with essential loops. -/
theorem not_semiSimple : ¬ LocalHomotopy.SemiSimple Space := by
  intro h
  obtain ⟨V, hv, hc⟩ := h hub
  obtain ⟨U, hu, ho, hh⟩ := mem_nhds_iff.mp hv
  obtain ⟨i, hi⟩ := (ne_univ_iff_exists_notMem (omitted U)).mp
    (fun he ↦ not_countable_univ (α := ℝ) (he ▸ ho.2 hh))
  have hV (v : TwoTops G) : branch i v ∈ V := by
    apply hu
    cases v with
    | a => exact hh
    | b => exact by_contra fun h ↦ hi ⟨none, h⟩
    | lower g => exact by_contra fun h ↦ hi ⟨some g, h⟩
  have : Subsingleton (FundamentalGroup (TwoTops G) a) := by
    apply LocalHomotopy.subsingleton_of_loops
    intro p
    exact LocalHomotopy.contract_section ⟨branch i, continuous_branch i⟩
      ⟨collapse i, continuous_collapse i⟩ (retract i) a V hc p (fun _ ↦ hV _)
  obtain ⟨f, hf⟩ := TwoTops.quotient (G := G)
  exact other_ne (hf.subsingleton.elim _ _)

private abbrev base : TwoTops G := TwoTops.a

private def insertCircle (n : ℝ) : C(TwoTops G, Space) := ⟨branch n, continuous_branch n⟩

private def projectCircle (n : ℝ) : C(Space, TwoTops G) := ⟨collapse n, continuous_collapse n⟩

private theorem at_base (n : ℝ) : insertCircle n base = hub := by
  simp [insertCircle, branch, base]

private def push (n : ℝ) : FundamentalGroup (TwoTops G) base →* FundamentalGroup Space hub :=
  FundamentalGroup.mapOfEq (insertCircle n) (at_base n)

private theorem collapse_hub (n : ℝ) : projectCircle n hub = base := rfl

private def pull (n : ℝ) : FundamentalGroup Space hub →* FundamentalGroup (TwoTops G) base :=
  FundamentalGroup.mapOfEq (projectCircle n) (collapse_hub n)

private theorem pull_push (n : ℝ) (x : FundamentalGroup (TwoTops G) base) :
    pull n (push n x) = x := by
  unfold pull push
  rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
  rcases x with ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (retract n (γ t)).symm) rfl⟩

private theorem pull_other {m n : ℝ} (hmn : m ≠ n) (x : FundamentalGroup (TwoTops G) base) :
    pull m (push n x) = 1 := by
  have he (v : TwoTops G) : collapse m (branch n v) = base := by
    cases v <;> simp [branch, collapse, hmn.symm, base]
  unfold pull push
  rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
  rcases x with ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  change _ = (CategoryTheory.End.of ⟦Path.refl base⟧ : FundamentalGroup (TwoTops G) base)
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl (Path.refl base)).cast (by ext t; exact (he (γ t)).symm) rfl⟩

/-- The retractions give infinitely many characters to the group of order two. -/
theorem infinite_characters : Infinite (FundamentalGroup Space hub →* Multiplicative (ZMod 2)) := by
  obtain ⟨χ, hχ⟩ := TwoTops.quotient (G := G)
  obtain ⟨x, hx⟩ := hχ other
  refine Infinite.of_injective (fun n : ℝ ↦ χ.comp (pull n)) fun n m h ↦ ?_
  by_contra hne
  have he : χ (pull n (push n x)) = χ (pull m (push n x)) :=
    DFunLike.congr_fun h (push n x)
  rw [pull_push, pull_other (Ne.symm hne), map_one, hx] at he
  exact other_ne he

/-- Characters of a finitely generated fundamental group into a finite group would be finite. -/
theorem not_fg : ¬FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  have := h.out hub
  have := infinite_characters
  exact (not_finite_iff_infinite.mpr this) FiniteCircleEarring.finite_homs

private theorem abelianization_infinite :
    Infinite (Group.Abelianization (FundamentalGroup Space hub) →* G) := by
  have := infinite_characters
  refine Infinite.of_injective (fun f : FundamentalGroup Space hub →* G ↦
    Group.Abelianization.lift f) fun f g h ↦ ?_
  apply MonoidHom.ext
  intro x
  simpa only [Group.Abelianization.lift_apply_of] using
    DFunLike.congr_fun h (Group.Abelianization.of x)

/-- The first integral homology group cannot be finitely generated. -/
theorem not_fgHomology : ¬FinitelyGeneratedHomologySpace Space := by
  intro h
  have hfg := h.fg 1
  have heq : (SingularHomology ℤ Space 1).isModule =
      AddCommGroup.toIntModule _ := Subsingleton.elim _ _
  rw [heq] at hfg
  have := AddGroup.fg_iff_mul_fg.mp (Module.Finite.iff_addGroup_fg.mp hfg)
  have : PathPreconnectedSpace Space := pathConnected
  have : PathConnectedSpace Space := PathPreconnectedSpace.pathConnectedSpace
  have : Group.FG (Group.Abelianization (FundamentalGroup Space hub)) :=
    Group.fg_of_surjective (f := (hurewiczH1 hub).symm.toMonoidHom)
      (hurewiczH1 hub).symm.surjective
  exact (not_finite_iff_infinite.mpr abelianization_infinite) FiniteCircleEarring.finite_homs

/-- A nonzero character factors through first integral homology. -/
theorem not_trivialFirstHomology : ¬TrivialFirstHomologySpace Space := by
  intro h
  have : PathPreconnectedSpace Space := pathConnected
  have : PathConnectedSpace Space := PathPreconnectedSpace.pathConnectedSpace
  have := h.out
  have : Subsingleton (Group.Abelianization (FundamentalGroup Space hub)) :=
    (hurewiczH1 hub).injective.subsingleton
  exact (not_finite_iff_infinite.mpr abelianization_infinite) FiniteCircleEarring.finite_homs

end CocountableBouquet

end TopologyByExample

end
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CocountableCopies
section _Consolidated_002

/-!
# Cocountably many copies in each central neighbourhood

The projection onto the original space is continuous on every separable subspace.
Together with a pointwise specialisation this preserves fundamental groups and
singular homology while concentrating all loops near the central copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample

/-- A central copy together with an outer copy indexed by each real number. -/
inductive CocountableCopies (X : Type*)
  | centre (x : X)
  | side (i : ℝ) (x : X)

namespace CocountableCopies

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

instance [Nonempty X] : Nonempty (CocountableCopies X) := Nonempty.map centre inferInstance

instance [Nonempty X] : Nontrivial (CocountableCopies X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨centre x, side 0 x, by simp⟩

instance : TopologicalSpace (CocountableCopies X) where
  IsOpen U := IsOpen (centre ⁻¹' U) ∧ (∀ i, IsOpen (side i ⁻¹' U)) ∧
    (∀ x, centre x ∈ U → ∀ i, side i x ∈ U) ∧
    (∀ x, centre x ∈ U → {i | ∃ y, side i y ∉ U}.Countable)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun i ↦ (hu.2.1 i).inter (hv.2.1 i),
      fun x hx i ↦ ⟨hu.2.2.1 x hx.1 i, hv.2.2.1 x hx.2 i⟩, fun x hx ↦ ?_⟩
    apply ((hu.2.2.2 x hx.1).union (hv.2.2.2 x hx.2)).mono
    rintro i ⟨y, hy⟩
    by_cases he : side i y ∈ U
    · exact Or.inr ⟨y, fun hv ↦ hy ⟨he, hv⟩⟩
    exact Or.inl ⟨y, he⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, fun i ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hs u hu).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hs u hu).2.1 i
    · rintro x ⟨U, hu, hx⟩ i
      exact ⟨U, hu, (hs U hu).2.2.1 x hx i⟩
    rintro x ⟨U, hu, hx⟩
    apply ((hs U hu).2.2.2 x hx).mono
    rintro i ⟨y, hy⟩
    exact ⟨y, fun h ↦ hy ⟨U, hu, h⟩⟩

/-- Continuous inclusion of the central copy. -/
def includeX : C(X, CocountableCopies X) :=
  ⟨centre, continuous_def.mpr fun _ h ↦ h.1⟩

/-- The function forgetting which copy a point belongs to. -/
def read : CocountableCopies X → X
  | centre x => x
  | side _ x => x

/-- Every point specialises to its central mate. -/
theorem jump (z : CocountableCopies X) : z ⤳ centre (read z) := by
  cases z with
  | centre x => exact specializes_rfl
  | side i x => exact specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.2.2.1 x hx i

/-- Apply a homeomorphism on each copy. -/
def copyMap (e : X ≃ₜ Y) : CocountableCopies X → CocountableCopies Y
  | centre x => centre (e x)
  | side i x => side i (e x)

/-- Applying a homeomorphism on each copy is continuous. -/
theorem continuous_copyMap (e : X ≃ₜ Y) : Continuous (copyMap e) := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨hu.1.preimage e.continuous, fun i ↦ (hu.2.1 i).preimage e.continuous,
    fun x hx i ↦ hu.2.2.1 (e x) hx i, fun x hx ↦ ?_⟩
  apply (hu.2.2.2 (e x) hx).mono
  rintro i ⟨y, hy⟩
  exact ⟨e y, hy⟩

/-- Homeomorphisms act on the copies one at a time. -/
def congr (e : X ≃ₜ Y) : CocountableCopies X ≃ₜ CocountableCopies Y where
  toFun := copyMap e
  invFun := copyMap e.symm
  left_inv := by rintro (_ | _) <;> simp [copyMap]
  right_inv := by rintro (_ | _) <;> simp [copyMap]
  continuous_toFun := continuous_copyMap e
  continuous_invFun := continuous_copyMap e.symm

private theorem side_open (i : ℝ) : IsOpen (range (side i : X → CocountableCopies X)) := by
  refine ⟨?_, fun j ↦ ?_, ?_, ?_⟩
  · convert isOpen_empty using 1
    ext
    simp
  · by_cases h : j = i
    · subst j
      simp
    convert isOpen_empty using 1
    ext
    simp [Ne.symm h]
  all_goals rintro x ⟨y, h⟩; cases h

/-- Projection is continuous after precomposition by a map from a separable space. -/
theorem read_cont [SeparableSpace Y] {f : Y → CocountableCopies X} (hf : Continuous f) :
    Continuous (read ∘ f) := by
  let A (i : ℝ) := f ⁻¹' range (side i)
  let S := {i | (A i).Nonempty}
  have hd : S.PairwiseDisjoint A := by
    intro i _ j _ h
    apply Set.disjoint_left.mpr
    rintro y ⟨a, ha⟩ ⟨b, hb⟩
    exact h (side.inj (ha.trans hb.symm)).1
  have hs : S.Countable := hd.countable_of_isOpen (fun i _ ↦ (side_open i).preimage hf)
    (fun _ h ↦ h)
  apply continuous_def.mpr
  intro U hu
  let V : Set (CocountableCopies X) := read ⁻¹' U ∪ ⋃ i ∈ Sᶜ, range (side i)
  have hv : IsOpen V := by
    refine ⟨?_, fun i ↦ ?_, ?_, fun _ _ ↦ hs.mono ?_⟩
    · convert hu using 1
      ext
      simp [V, read]
    · by_cases h : i ∈ S
      · convert hu using 1
        ext
        simp [V, read, h]
      convert isOpen_univ using 1
      ext
      simp [V, read, h]
    · intro x hx i
      exact Or.inl (show x ∈ U by simpa [V, read] using hx)
    rintro i ⟨y, hy⟩
    exact by_contra fun h ↦ hy (Or.inr (mem_iUnion₂.mpr ⟨i, h, mem_range_self y⟩))
  convert hv.preimage hf using 1
  ext y
  refine ⟨fun hy ↦ Or.inl hy, ?_⟩
  rintro (hy | hy)
  · exact hy
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hy
  exact (hi ⟨y, hm⟩).elim

private def project {x y : X} (p : Path (centre x) (centre y)) : Path x y where
  toFun := read ∘ p
  continuous_toFun := read_cont p.continuous
  source' := by rw [comp_apply, p.source]; rfl
  target' := by rw [comp_apply, p.target]; rfl

private theorem project_homotopic {x y : X} {p q : Path (centre x) (centre y)}
    (h : p.Homotopic q) : (project p).Homotopic (project q) := by
  obtain ⟨H⟩ := h
  exact ⟨{
    toFun := read ∘ H
    continuous_toFun := read_cont H.continuous
    map_zero_left := fun t ↦ congrArg read (H.map_zero_left t)
    map_one_left := fun t ↦ congrArg read (H.map_one_left t)
    prop' := fun t s hs ↦ congrArg read (H.prop t s hs) }⟩

private theorem project_lift {x y : X} (p : Path (centre x) (centre y)) :
    (p.Homotopic ((project p).map includeX.continuous)) := by
  classical
  let S : Set (I × I) := Prod.fst ⁻¹' ({1} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  let q := (project p).map includeX.continuous
  exact ⟨{
    toFun := S.piecewise (q ∘ Prod.snd) (p ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes
      (q.continuous.comp continuous_snd) (p.continuous.comp continuous_snd)
      fun z ↦ jump (p z.2)
    map_zero_left := fun _ ↦ by simp [S, Set.piecewise]
    map_one_left := fun _ ↦ by simp [S, Set.piecewise]; rfl
    prop' := by
      rintro t s (rfl | hs)
      · simp only [piecewise, comp_apply, ContinuousMap.coe_mk, Path.source,
          Path.coe_toContinuousMap, ite_eq_right_iff]
        exact fun _ ↦ rfl
      rw [mem_singleton_iff] at hs
      subst s
      simp only [piecewise, comp_apply, ContinuousMap.coe_mk, Path.target,
        Path.coe_toContinuousMap, ite_eq_right_iff]
      exact fun _ ↦ rfl }⟩

/-- The central inclusion induces an isomorphism on fundamental groups. -/
theorem fundamental (x : X) : Bijective (FundamentalGroup.map includeX x) := by
  constructor
  · rintro ⟨p⟩ ⟨q⟩
    refine Quotient.inductionOn₂ p q fun s t h ↦ ?_
    have he : (s.map includeX.continuous).Homotopic (t.map includeX.continuous) :=
      Quotient.exact (congrArg CategoryTheory.End.asHom h)
    exact congrArg CategoryTheory.End.of (Quotient.sound (project_homotopic he))
  rintro ⟨p⟩
  refine Quotient.inductionOn p fun s ↦ ?_
  refine ⟨FundamentalGroup.fromPath ⟦project s⟧, ?_⟩
  exact congrArg CategoryTheory.End.of (Quotient.sound (project_lift s).symm)

/-- An outer point is joined to its central mate by a single jump. -/
def move (x : CocountableCopies X) : Path (centre (read x)) x where
  toFun := ({0} : Set I).piecewise (fun _ ↦ centre (read x)) (fun _ ↦ x)
  continuous_toFun := isClosed_singleton.continuous_piecewise_of_specializes
    continuous_const continuous_const (fun _ ↦ jump x)
  source' := by simp
  target' := by simp

/-- Reading off a point gives an isomorphic fundamental group at the original point. -/
def fundamentalEquiv (z : CocountableCopies X) :
    FundamentalGroup (CocountableCopies X) z ≃* FundamentalGroup X (read z) :=
  ((MulEquiv.ofBijective _ (fundamental (read z))).trans
    (FundamentalGroup.fundamentalGroupMulEquivOfPath (move z))).symm

/-- Finite fundamental groups persist. -/
theorem finite [h : FiniteFundamentalGroupSpace X] :
    FiniteFundamentalGroupSpace (CocountableCopies X) := by
  refine ⟨fun z ↦ ?_⟩
  have := h.out (read z)
  exact Finite.of_injective _ (fundamentalEquiv z).injective

/-- If the extension is semilocally simply connected all original fundamental groups vanish. -/
theorem trivial_of_semi (h : LocalHomotopy.SemiSimple (CocountableCopies X)) (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  classical
  obtain ⟨S, hs, hc⟩ := h (centre x)
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨i, hi⟩ : ∃ i, i ∉ {j | ∃ y, side j y ∉ U} := by
    by_contra! hall
    exact Set.not_countable_univ ((ho.2.2.2 x hx).mono fun j _ ↦ hall j)
  have hall (y : X) : side i y ∈ U := by_contra fun hn ↦ hi ⟨y, hn⟩
  have hi' : Continuous (side i : X → CocountableCopies X) :=
    continuous_def.mpr fun _ h ↦ h.2.1 i
  apply LocalHomotopy.subsingleton_of_loops
  intro p
  let A : Set I := {0, 1}
  have ha : IsClosed A := (toFinite A).isClosed
  let q : Path (centre x) (centre x) := {
    toFun := A.piecewise (centre ∘ p) (side i ∘ p)
    continuous_toFun := ha.continuous_piecewise_of_specializes
      (includeX.continuous.comp p.continuous) (hi'.comp p.continuous) (fun t ↦ jump (side i (p t)))
    source' := by simp [A, Set.piecewise]
    target' := by simp [A, Set.piecewise] }
  have hq (t : I) : q t ∈ S := by
    change (if t ∈ A then centre (p t) else side i (p t)) ∈ S
    split
    · rename_i ht
      rcases show t = 0 ∨ t = 1 by simpa [A] using ht with rfl | rfl <;> simpa using hu hx
    exact hu (hall _)
  have he : project q = p := by
    apply Path.ext
    funext t
    change read (if t ∈ A then centre (p t) else side i (p t)) = p t
    split <;> rfl
  have := project_homotopic (hc q hq)
  rw [he] at this
  exact this

open CategoryTheory Convexity

variable (R : Type) [CommRing R]

private theorem simplexSecondCountable (n : ℕ) :
    SecondCountableTopology (StdSimplex ℝ (Fin n)) :=
  (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin n)).secondCountableTopology

attribute [local instance] simplexSecondCountable

/-- Every singular homology class is the image of a class on a separable subspace. -/
theorem separable_support (n : ℕ) (x : SingularHomology R X n) :
    ∃ S : Set X, SeparableSpace S ∧ ∃ y : SingularHomology R S n,
      singularHomologyMap R ⟨Subtype.val, continuous_subtypeVal⟩ n y = x := by
  classical
  let K := concreteSingularChainComplex R X
  let e := singularHomologyIsoConcrete R X n
  obtain ⟨z, hz⟩ := (ModuleCat.epi_iff_surjective (K.homologyπ n)).mp inferInstance (e.hom x)
  let c : ConcreteChain R X n := K.iCycles n z
  let S := ⋃ s ∈ c.support, range s
  let i : C(S, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hm : ∀ s ∈ c.support, ∀ t, s t ∈ S := fun s hs t ↦
    mem_iUnion₂.mpr ⟨s, hs, mem_range_self t⟩
  let lift (s : {s // s ∈ c.support}) : C(StdSimplex ℝ (Fin (n + 1)), S) :=
    ⟨fun t ↦ ⟨s.val t, hm _ s.property t⟩, s.val.continuous.subtype_mk (hm _ s.property)⟩
  have hs : SeparableSpace S := by
    apply isSeparable_univ_iff.mp
    apply (IsSeparable.iUnion (fun s ↦ isSeparable_range (lift s).continuous)).mono
    intro y _
    obtain ⟨s, hs, t, ht⟩ := mem_iUnion₂.mp y.property
    exact mem_iUnion.mpr ⟨⟨s, hs⟩, t, Subtype.ext ht⟩
  let L := concreteSingularChainComplex R S
  let φ : L ⟶ K := concreteSingularChainMap R i
  let d : ConcreteChain R S n :=
    ∑ s ∈ c.support.attach, Finsupp.single (lift s) (c s.val)
  have hd : (φ.f n) d = c := by
    change concreteMapChain R i n d = c
    simp only [d, map_sum, concreteMapChain_single]
    have he : ∀ s, i.comp (lift s) = s.val := fun s ↦ ContinuousMap.ext fun _ ↦ rfl
    simp_rw [he]
    rw [Finset.sum_attach c.support (fun s ↦ Finsupp.single s (c s))]
    exact Finsupp.sum_single c
  have hd₀ : (L.sc n).g d = 0 := by
    let q := (ComplexShape.down ℕ).next n
    have hi : Injective (φ.f q) := Finsupp.mapDomain_injective fun s t h ↦
      ContinuousMap.ext fun u ↦ Subtype.ext (ContinuousMap.congr_fun h u)
    apply hi
    rw [map_zero]
    change (L.d n q ≫ φ.f q) d = 0
    rw [← φ.comm, ConcreteCategory.comp_apply, hd]
    change (K.iCycles n ≫ K.d n q) z = 0
    rw [HomologicalComplex.iCycles_d]
    rfl
  let t := (L.sc n).moduleCatCyclesIso.inv ⟨d, hd₀⟩
  have ht : L.iCycles n t = d := by
    change (L.sc n).iCycles t = _
    unfold t
    rw [← ConcreteCategory.comp_apply, ShortComplex.moduleCatCyclesIso_inv_iCycles]
    rfl
  have he : HomologicalComplex.cyclesMap φ n t = z := by
    apply (ModuleCat.mono_iff_injective (K.iCycles n)).mp inferInstance
    rw [← ConcreteCategory.comp_apply, HomologicalComplex.cyclesMap_i,
      ConcreteCategory.comp_apply, ht]
    exact hd
  let g := singularHomologyIsoConcrete R S n
  refine ⟨S, hs, g.inv (L.homologyπ n t), ?_⟩
  apply (ModuleCat.mono_iff_injective e.hom).mp inferInstance
  rw [← hz, ← ConcreteCategory.comp_apply, singularHomologyMap,
    singularHomologyIsoConcrete_naturality, ConcreteCategory.comp_apply]
  change HomologicalComplex.homologyMap φ n (g.hom (g.inv (L.homologyπ n t))) = _
  rw [← ConcreteCategory.comp_apply g.inv, Iso.inv_hom_id, ModuleCat.id_apply,
    ← ConcreteCategory.comp_apply, HomologicalComplex.homologyπ_naturality,
    ConcreteCategory.comp_apply, he]

open CompactReturns in
private theorem homology_injective (n : ℕ) :
    Injective (singularHomologyMap R (includeX (X := X)) n) := by
  apply (injective_iff_map_eq_zero _).mpr
  intro x hx
  obtain ⟨z, hz⟩ := (ModuleCat.epi_iff_surjective
    ((concreteSingularChainComplex R X).homologyπ n)).mp inferInstance
      ((singularHomologyIsoConcrete R X n).hom x)
  obtain ⟨b, hb⟩ := (zero_iff R includeX n x z hz).mp hx
  have he := zero_iff R (ContinuousMap.id X) n x z hz
  rw [singularHomologyMap_id, ModuleCat.id_apply] at he
  apply he.mpr
  refine ⟨push R read _ b, ?_⟩
  rw [on_boundary, hb, on_image R (f := ContinuousMap.id X) (fun _ ↦ rfl)]
  exact fun s _ ↦ read_cont s.continuous

private theorem homology_surjective (n : ℕ) :
    Surjective (singularHomologyMap R (includeX (X := X)) n) := by
  intro x
  obtain ⟨S, hs, y, hy⟩ := separable_support R n x
  let i : C(S, CocountableCopies X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let r : C(S, X) := ⟨read ∘ i, read_cont i.continuous⟩
  have hh : i.Homotopic (includeX.comp r) :=
    SpecializationContractions.homotopic_of_specializes fun z ↦ jump z.val
  refine ⟨singularHomologyMap R r n y, ?_⟩
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
    ← singularHomologyMap_congr_homotopic R hh]
  exact hy

/-- The central inclusion identifies singular homology in all degrees. -/
theorem homology (n : ℕ) : Bijective (singularHomologyMap R (includeX (X := X)) n) :=
  ⟨homology_injective R n, homology_surjective R n⟩

private def homEquiv (X : Type*) [TopologicalSpace X] (n : ℕ) :
    SingularHomology R X n ≃ₗ[R] SingularHomology R (CocountableCopies X) n :=
  LinearEquiv.ofBijective (singularHomologyMap R includeX n).hom (homology R n)


/-- Any path between original points extends to one between their lifts. -/
theorem pathConnected [h : PathPreconnectedSpace X] : PathPreconnectedSpace (CocountableCopies X) :=
  ⟨fun u v ↦ (show Joined (centre (read u)) u from ⟨move u⟩).symm.trans
    (((h.joined _ _).map includeX.continuous).trans ⟨move v⟩)⟩

/-- Semilocal simple connectivity forces finite fundamental groups downstairs. -/
theorem finite_of_semi (h : LocalHomotopy.SemiSimple (CocountableCopies X)) :
    FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := trivial_of_semi h x; infer_instance⟩

/-- Semilocal simple connectivity forces torsion-free fundamental groups downstairs. -/
theorem torsionFree_of_semi (h : LocalHomotopy.SemiSimple (CocountableCopies X)) :
    TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (trivial_of_semi h x).elim _ _⟩

/-- Torsion-free fundamental groups persist. -/
theorem torsionFreeFundamental [h : TorsionFreeFundamentalGroupSpace X] :
    TorsionFreeFundamentalGroupSpace (CocountableCopies X) := by
  refine ⟨fun z g n hn hg ↦ ?_⟩
  let e := fundamentalEquiv z
  apply e.injective
  rw [map_one]
  exact h.out (read z) (e g) n hn (by rw [← map_pow, hg, map_one])

/-- Abelian fundamental groups persist. -/
theorem abelian [h : AbelianFundamentalGroupSpace X] :
    AbelianFundamentalGroupSpace (CocountableCopies X) := by
  refine ⟨fun z a b ↦ ?_⟩
  apply (fundamentalEquiv z).injective
  rw [map_mul, map_mul]
  exact h.out _ _ _

/-- Finite generation of fundamental groups persists. -/
theorem fgFundamental [h : FinitelyGeneratedFundamentalGroupSpace X] :
    FinitelyGeneratedFundamentalGroupSpace (CocountableCopies X) := by
  refine ⟨fun z ↦ ?_⟩
  have := h.out (read z)
  let e := (fundamentalEquiv z).symm
  exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

/-- Vanishing first homology persists. -/
theorem trivialFirst [h : TrivialFirstHomologySpace X] :
    TrivialFirstHomologySpace (CocountableCopies X) := by
  have := h.out
  exact ⟨(homEquiv ℤ X 1).symm.toEquiv.subsingleton⟩

/-- Integral acyclicity persists. -/
theorem acyclic [h : AcyclicSpace X] : AcyclicSpace (CocountableCopies X) := by
  have := h.pathConnected
  have := pathConnected (X := X)
  refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
  have := h.vanish n hn
  exact (homEquiv ℤ X n).symm.toEquiv.subsingleton

/-- Rational acyclicity persists. -/
theorem rational [h : RationallyAcyclicSpace X] :
    RationallyAcyclicSpace (CocountableCopies X) := by
  have := h.pathConnected
  have := pathConnected (X := X)
  refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
  have := h.vanish n hn
  exact (homEquiv ℚ X n).symm.toEquiv.subsingleton

/-- Torsion-free integral homology persists. -/
theorem torsionFree [h : TorsionFreeHomologySpace X] :
    TorsionFreeHomologySpace (CocountableCopies X) := by
  refine ⟨fun n y k hk hky ↦ ?_⟩
  let e := (homEquiv ℤ X n).symm
  have h0 : k • e y = 0 := by rw [← map_nsmul, hky, map_zero]
  exact e.injective (by rw [map_zero]; exact h.out n (e y) k hk h0)

/-- Finitely generated integral homology persists. -/
theorem fg [h : FinitelyGeneratedHomologySpace X] :
    FinitelyGeneratedHomologySpace (CocountableCopies X) := by
  obtain ⟨⟨N, hvan⟩, hfin⟩ := h
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hvan n hn
    exact (homEquiv ℤ X n).symm.toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (homEquiv ℤ X n)

/-- Vanishing Euler characteristic persists. -/
theorem euler [h : EulerCharacteristicZeroSpace X] :
    EulerCharacteristicZeroSpace (CocountableCopies X) := by
  obtain ⟨N, hvan, hfin, hsum⟩ := h
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hvan n hn
    exact (homEquiv ℚ X n).symm.toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (homEquiv ℚ X n)
  · convert hsum using 2 with n _
    rw [(homEquiv ℚ X n).finrank_eq]


/-- The central inclusion also detects path connectedness. -/
theorem pathConnected_iff : PathPreconnectedSpace (CocountableCopies X) ↔
    PathPreconnectedSpace X := by
  refine ⟨fun h ↦ ⟨fun x y ↦ ?_⟩, fun _ ↦ pathConnected⟩
  obtain ⟨p⟩ := h.joined (centre x) (centre y)
  exact ⟨project p⟩

/-- Finiteness of fundamental groups can be read on either space. -/
theorem finite_iff : FiniteFundamentalGroupSpace (CocountableCopies X) ↔
    FiniteFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x ↦ ?_⟩, fun _ ↦ finite⟩
  have := h.out (includeX x)
  exact Finite.of_injective _ (fundamental x).injective

/-- Torsion in fundamental groups can be read on either space. -/
theorem torsionFreeFundamental_iff : TorsionFreeFundamentalGroupSpace (CocountableCopies X) ↔
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x g n hn hg ↦ ?_⟩, fun _ ↦ torsionFreeFundamental⟩
  let e := FundamentalGroup.map includeX x
  apply (fundamental x).injective
  change e g = e 1
  rw [map_one]
  exact h.out _ (e g) n hn (by rw [← map_pow, hg, map_one])

/-- Commutativity of fundamental groups can be read on either space. -/
theorem abelian_iff : AbelianFundamentalGroupSpace (CocountableCopies X) ↔
    AbelianFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x a b ↦ ?_⟩, fun _ ↦ abelian⟩
  apply (fundamental x).injective
  rw [map_mul, map_mul]
  exact h.out _ _ _

/-- Finite generation of fundamental groups can be read on either space. -/
theorem fgFundamental_iff : FinitelyGeneratedFundamentalGroupSpace (CocountableCopies X) ↔
    FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x ↦ ?_⟩, fun _ ↦ fgFundamental⟩
  have := h.out (centre x)
  let e := fundamentalEquiv (centre x)
  exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

/-- Semilocal simple connectivity is equivalent to triviality of all original π₁. -/
theorem semi_iff : LocalHomotopy.SemiSimple (CocountableCopies X) ↔
    FiniteFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨finite_of_semi h, torsionFree_of_semi h⟩, fun ⟨hf, ht⟩ ↦ ?_⟩
  have := finite_iff.mpr hf
  have := torsionFreeFundamental_iff.mpr ht
  exact LocalHomotopy.semiSimple_of_finite_torsionFree

/-- First homology vanishes simultaneously in both spaces. -/
theorem trivialFirst_iff : TrivialFirstHomologySpace (CocountableCopies X) ↔
    TrivialFirstHomologySpace X :=
  ⟨fun h ↦ have := h.out; ⟨(homEquiv ℤ X 1).toEquiv.subsingleton⟩, fun _ ↦ trivialFirst⟩

private theorem path_connected [PathConnectedSpace (CocountableCopies X)] :
    PathConnectedSpace X := by
  have := (inferInstance : Nonempty (CocountableCopies X)).map read
  have := pathConnected_iff.mp (inferInstance : PathPreconnectedSpace (CocountableCopies X))
  exact PathPreconnectedSpace.pathConnectedSpace

/-- Integral acyclicity can be read on either space. -/
theorem acyclic_iff : AcyclicSpace (CocountableCopies X) ↔ AcyclicSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ acyclic⟩
  have := h.pathConnected
  refine ⟨path_connected, fun n hn ↦ ?_⟩
  have := h.vanish n hn
  exact (homEquiv ℤ X n).toEquiv.subsingleton

/-- Rational acyclicity can be read on either space. -/
theorem rational_iff : RationallyAcyclicSpace (CocountableCopies X) ↔
    RationallyAcyclicSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ rational⟩
  have := h.pathConnected
  refine ⟨path_connected, fun n hn ↦ ?_⟩
  have := h.vanish n hn
  exact (homEquiv ℚ X n).toEquiv.subsingleton

/-- Integral homology torsion can be read on either space. -/
theorem torsionFree_iff : TorsionFreeHomologySpace (CocountableCopies X) ↔
    TorsionFreeHomologySpace X := by
  refine ⟨fun h ↦ ⟨fun n y k hk hky ↦ ?_⟩, fun _ ↦ torsionFree⟩
  let e := homEquiv ℤ X n
  have h0 : k • e y = 0 := by rw [← map_nsmul, hky, map_zero]
  exact e.injective (by rw [map_zero]; exact h.out n (e y) k hk h0)

/-- Finite generation of integral homology can be read on either space. -/
theorem fg_iff : FinitelyGeneratedHomologySpace (CocountableCopies X) ↔
    FinitelyGeneratedHomologySpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ fg⟩
  obtain ⟨⟨N, hvan⟩, hfin⟩ := h
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hvan n hn
    exact (homEquiv ℤ X n).toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (homEquiv ℤ X n).symm

/-- Vanishing Euler characteristic can be read on either space. -/
theorem euler_iff : EulerCharacteristicZeroSpace (CocountableCopies X) ↔
    EulerCharacteristicZeroSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ euler⟩
  obtain ⟨N, hvan, hfin, hsum⟩ := h
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hvan n hn
    exact (homEquiv ℚ X n).toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (homEquiv ℚ X n).symm
  · convert hsum using 2 with n _
    rw [← (homEquiv ℚ X n).finrank_eq]



/-- Cocountable copies preserve the fixed-point property for separable T₁ spaces. -/
theorem fixedPoint [SeparableSpace X] [T1Space X] [h : FixedPointProperty X] :
    FixedPointProperty (CocountableCopies X) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out _ (read_cont (hf.comp includeX.continuous))
  change read (f (centre x)) = x at hx
  cases he : f (centre x) with
  | centre y =>
    rw [he] at hx
    exact ⟨centre x, he.trans (congrArg centre hx)⟩
  | side i y =>
    rw [he] at hx
    change y = x at hx
    subst y
    have hs : f (side i x) ⤳ side i x := by
      have ht : f (side i x) ⤳ f (centre x) := (jump (side i x)).map hf
      rwa [he] at ht
    obtain ⟨z, hz⟩ := hs.mem_open (side_open i) (mem_range_self x)
    let S : Set (CocountableCopies X) := {f (side i x), side i x}
    have : Finite S := Set.toFinite S
    have hr : ContinuousOn read S :=
      continuousOn_iff_continuous_domRestrict.mpr (read_cont continuous_subtypeVal)
    have hq := specializes_iff_eq.mp (hs.map_of_continuousOn hr (by simp [S]) (by simp [S]))
    rw [← hz] at hq
    exact ⟨side i x, hz.symm.trans (congrArg (side i) hq)⟩

end CocountableCopies

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CofiniteEarring
section _Consolidated_003

/-!
# A Noetherian space that is not semilocally simply connected

Restricting the nonempty opens of the four-point circle earring to the
cofinite ones preserves all continuous maps from locally path connected
spaces, in particular contractions of loops.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CofiniteEarring

open FiniteCircleEarring.Space

/-- The same underlying points as in the shrinking bouquet, with a coarser topology. -/
structure Space where
  /-- The underlying point in the original bouquet. -/
  val : FiniteCircleEarring.Space

instance : Nonempty Space := ⟨⟨hub⟩⟩

private theorem injective : Function.Injective Space.val := by
  rintro ⟨x⟩ ⟨y⟩
  exact congrArg Space.mk

instance : Countable Space := injective.countable

instance : Infinite Space :=
  Infinite.of_injective (fun x ↦ Space.mk x) (fun _ _ h ↦ congrArg Space.val h)

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (Space.mk ⁻¹' U) ∧ (U.Nonempty → Uᶜ.Finite)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    rw [compl_inter]
    exact (hu.2 h.left).union (hv.2 h.right)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hs _ hU).1
    rintro ⟨x, U, hU, hx⟩
    exact ((hs _ hU).2 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hU))

/-- The space has countably infinitely many points. -/
theorem countablyInfinite : Cardinal.mk Space = Cardinal.aleph0 := Cardinal.mk_eq_aleph0 _

private theorem continuous_from_cofinite : Continuous (@CofiniteTopology.of Space).symm := by
  apply continuous_def.mpr
  intro U hU
  refine CofiniteTopology.isOpen_iff.mpr fun ⟨x, hx⟩ ↦ ?_
  exact (hU.2 ⟨_, hx⟩).preimage (CofiniteTopology.of.symm.injective.injOn)

/-- All nonempty open sets are cofinite, so the space is Noetherian. -/
theorem noetherian : NoetherianSpace Space :=
  noetherianSpace_of_surjective _ continuous_from_cofinite CofiniteTopology.of.symm.surjective

/-- Any two nonempty open sets meet. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  have ho : IsPreirreducible (univ : Set (CofiniteTopology Space)) :=
    PreirreducibleSpace.isPreirreducible_univ
  have h := ho.image _ continuous_from_cofinite.continuousOn
  rw [image_univ, CofiniteTopology.of.symm.surjective.range_eq] at h
  exact ⟨h⟩

private theorem continuous_mk : Continuous Space.mk :=
  continuous_def.mpr fun _ hU ↦ hU.1

/-- Paths in the original topology are still continuous. -/
theorem pathConnected : PathPreconnectedSpace Space := by
  have := FiniteCircleEarring.pathConnected
  have : PathConnectedSpace FiniteCircleEarring.Space := PathPreconnectedSpace.pathConnectedSpace
  exact ⟨fun x y ↦ (PathConnectedSpace.joined x.val y.val).map continuous_mk⟩

private def label : FiniteCircleEarring.Space → CofiniteTopology ℕ
  | hub => CofiniteTopology.of 0
  | left n | right n | tip n => CofiniteTopology.of n

private def off (V : Set (CofiniteTopology ℕ)) : Set Space :=
  {x | x.val ≠ hub ∧ label x.val ∈ V}

private theorem off_finite {V : Set (CofiniteTopology ℕ)} (hV : Vᶜ.Finite) :
    (off V)ᶜ.Finite := by
  let A := CofiniteTopology.of ⁻¹' Vᶜ
  have ha : A.Finite := hV.preimage CofiniteTopology.of.injective.injOn
  refine ((ha.image (Space.mk ∘ tip)).union
    ((ha.image (Space.mk ∘ left)).union (ha.image (Space.mk ∘ right)))).insert
      (Space.mk hub) |>.subset ?_
  rintro ⟨_ | n | n | n⟩ h
  · exact Or.inl rfl
  · exact Or.inr (Or.inl ⟨n, fun hn ↦ h ⟨by simp, hn⟩, rfl⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨n, fun hn ↦ h ⟨by simp, hn⟩, rfl⟩))
  exact Or.inr (Or.inr (Or.inr ⟨n, fun hn ↦ h ⟨by simp, hn⟩, rfl⟩))

private theorem off_open {V : Set (CofiniteTopology ℕ)} (hV : IsOpen V) :
    IsOpen (off V) := by
  refine ⟨⟨fun n h ↦ ?_, ?_⟩, ?_⟩
  · rcases h with h | h
    · exact (h.1 rfl).elim
    exact ⟨⟨by simp, h.2⟩, by simp, h.2⟩
  · intro h
    exact (h.1 rfl).elim
  rintro ⟨x, hx⟩
  exact off_finite (CofiniteTopology.isOpen_iff.mp hV ⟨label x.val, hx.2⟩)

private theorem constant_branch {Z : Type*} [TopologicalSpace Z] [PathConnectedSpace Z]
    (f : C(Z, Space)) (hf : ∀ z, (f z).val ≠ hub) (z w : Z) :
    label (f z).val = label (f w).val := by
  have hc : Continuous (fun z ↦ label (f z).val) := by
    apply continuous_def.mpr
    intro V hV
    have he : (fun z ↦ label (f z).val) ⁻¹' V = f ⁻¹' off V := by
      ext x
      simp [off, hf]
    rw [he]
    exact (off_open hV).preimage f.continuous
  exact TotallyPathDisconnectedSpace.eq_of_joined _ _ ((PathConnectedSpace.joined z w).map hc)

/-- Continuous maps from locally path connected spaces remain continuous for
the original bouquet topology. -/
theorem lift {Z : Type*} [TopologicalSpace Z] [LocallyPathConnectedSpace Z] (f : C(Z, Space)) :
    Continuous (Space.val ∘ f) := by
  apply continuous_def.mpr
  intro U hU
  by_cases hu : hub ∈ U
  · have ho : IsOpen (Space.val ⁻¹' U) :=
      ⟨hU, fun _ ↦ (hU.2 hu).preimage injective.injOn⟩
    exact ho.preimage f.continuous
  apply isOpen_iff_mem_nhds.mpr
  intro z hz
  have hz' : (f z).val ≠ hub := fun he ↦ hu (he ▸ (show (f z).val ∈ U from hz))
  have hd := (off_open (isOpen_univ (X := CofiniteTopology ℕ))).preimage f.continuous
  obtain ⟨K, ⟨hk, hzk, hp⟩, hK⟩ := (isOpen_isPathConnected_basis z).mem_iff.mp
    (hd.mem_nhds (show z ∈ f ⁻¹' off univ from ⟨hz', trivial⟩))
  have := isPathConnected_iff_pathConnectedSpace.mp hp
  let g : C(K, Space) := ⟨fun x ↦ f x, f.continuous.comp continuous_subtypeVal⟩
  let n := label (f z).val
  let W := Space.val ⁻¹' U ∪ off {n}ᶜ
  have hw : IsOpen W := by
    refine ⟨hU.union (off_open (isOpen_compl_iff.mpr isClosed_singleton)).1, fun _ ↦ ?_⟩
    exact (off_finite (V := {n}ᶜ) (by simp)).subset (compl_subset_compl.mpr subset_union_right)
  refine Filter.mem_of_superset (Filter.inter_mem (hk.mem_nhds hzk)
    ((hw.preimage f.continuous).mem_nhds (show z ∈ f ⁻¹' W from Or.inl hz))) ?_
  rintro w ⟨hwk, hw⟩
  rcases hw with h | h
  · exact h
  have he := constant_branch g (fun x ↦ (hK x.property).1) ⟨w, hwk⟩ ⟨z, hzk⟩
  exact (h.2 he).elim

/-- A contraction of a small loop in the coarser space would also be
a contraction in the original topology. -/
theorem not_semiSimple : ¬LocalHomotopy.SemiSimple Space := by
  intro h
  apply FiniteCircleEarring.not_semiSimple
  intro x
  obtain ⟨V, hv, hc⟩ := h ⟨x⟩
  refine ⟨Space.mk ⁻¹' V, continuous_mk.continuousAt.preimage_mem_nhds hv, fun p hp ↦ ?_⟩
  obtain ⟨H⟩ := hc (p.map continuous_mk) hp
  have : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact ⟨{
    toFun := fun t ↦ (H t).val
    continuous_toFun := lift H.toContinuousMap
    map_zero_left := fun t ↦ congrArg Space.val (H.apply_zero t)
    map_one_left := fun t ↦ congrArg Space.val (H.apply_one t)
    prop' := fun t u hu ↦ congrArg Space.val (H.prop' t u hu)
  }⟩

end TopologyByExample.CofiniteEarring

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CofiniteSigns
section _Consolidated_004

/-!
# Torsion in a hyperconnected space

An inclusion of a union of path components induces split injections in
singular homology. Adjoining a countable dense cofinite subspace to the
antipodal quotient of the nonzero sign triples gives a hyperconnected
Noetherian space with torsion in integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Convexity CategoryTheory

universe u

namespace TopologyByExample.ComponentInclusion

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

noncomputable section

variable (R : Type) [CommRing R] (r : Y → X)
    (hr : ∀ (n : ℕ) (s : C(StdSimplex ℝ (Fin (n + 1)), Y)), Continuous (r ∘ s))

private def push (n : ℕ) : ConcreteChain R Y n →ₗ[R] ConcreteChain R X n :=
  Finsupp.lmapDomain R R (fun s ↦ (⟨r ∘ s, hr n s⟩ : C(StdSimplex ℝ (Fin (n + 1)), X)))

private theorem commute (n : ℕ) :
    (concreteBoundary R X n).comp (push R r hr (n + 1)) =
      (push R r hr n).comp (concreteBoundary R Y n) := by
  apply Finsupp.lhom_ext'
  intro s
  apply LinearMap.ext
  intro t
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, push, Finsupp.lmapDomain_apply,
    Finsupp.mapDomain_single, concreteBoundary_single, map_sum, map_smul]
  rfl

private def retraction :
    concreteSingularChainComplex R Y ⟶ concreteSingularChainComplex R X where
  f n := ModuleCat.ofHom (push R r hr n)
  comm' i j hij := by
    change j + 1 = i at hij
    subst hij
    rw [concreteSingularChainComplex_d_succ, concreteSingularChainComplex_d_succ]
    apply ModuleCat.hom_ext
    exact commute R r hr j

include hr in
private theorem splits (i : C(X, Y)) (hi : Function.LeftInverse r i) :
    concreteSingularChainMap R i ≫ retraction R r hr = 𝟙 _ := by
  apply HomologicalComplex.Hom.ext
  funext n
  rw [HomologicalComplex.comp_f, HomologicalComplex.id_f]
  apply ModuleCat.hom_ext
  change (push R r hr n).comp (concreteMapChain R i n) = LinearMap.id
  apply Finsupp.lhom_ext'
  intro s
  apply LinearMap.ext
  intro t
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, push, concreteMapChain_single,
    Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, LinearMap.id_apply]
  exact congrArg (fun z ↦ Finsupp.single z t) (ContinuousMap.ext (fun x ↦ hi (s x)))

include hr in
/-- A left inverse continuous on singular simplices induces a left inverse on homology. -/
theorem split_of_simplexwise (i : C(X, Y)) (hi : Function.LeftInverse r i) (n : ℕ) :
    ∃ p : SingularHomology R Y n ⟶ SingularHomology R X n, singularHomologyMap R i n ≫ p = 𝟙 _ := by
  refine ⟨(singularHomologyIsoConcrete R Y n).hom ≫
    HomologicalComplex.homologyMap (retraction R r hr) n ≫
    (singularHomologyIsoConcrete R X n).inv, ?_⟩
  rw [← Category.assoc, singularHomologyMap, singularHomologyIsoConcrete_naturality,
    Category.assoc, ← Category.assoc (HomologicalComplex.homologyMap _ _),
    ← HomologicalComplex.homologyMap_comp, splits R r hr i hi, HomologicalComplex.homologyMap_id,
    Category.id_comp, Iso.hom_inv_id]

end

/-- A nonempty union of path components is a direct summand on singular homology. -/
theorem split_of_components [Nonempty X] (R : Type) [CommRing R] (i : C(X, Y))
    (hi : IsEmbedding i) (hc : ∀ x y, Joined (i x) y → y ∈ range i) (n : ℕ) :
    ∃ p : SingularHomology R Y n ⟶ SingularHomology R X n, singularHomologyMap R i n ≫ p = 𝟙 _ := by
  classical
  let a := Classical.choice (inferInstance : Nonempty X)
  let r (y : Y) := if y ∈ range i then Function.invFun i y else a
  have hri : Function.LeftInverse r i := by
    intro x
    exact (ite_eq_left (mem_range_self _)).trans (Function.leftInverse_invFun hi.injective x)
  apply split_of_simplexwise R r _ i hri
  intro k s
  by_cases h : ∃ t, s t ∈ range i
  · obtain ⟨t, x, hx⟩ := h
    apply hi.isInducing.continuous_iff.mpr
    have he : i ∘ r ∘ s = s := by
      funext u
      have hu : s u ∈ range i :=
        hc x _ (hx.symm ▸ (PathConnectedSpace.joined t u).map s.continuous)
      simp only [Function.comp_apply, r, ite_eq_left hu]
      exact Function.invFun_eq hu
    exact he.symm ▸ s.continuous
  push Not at h
  have he : r ∘ s = fun _ ↦ a := by
    funext t
    exact ite_eq_right (h t)
  rw [he]
  exact continuous_const

/-- Torsion-free integral homology passes to any nonempty union of path components. -/
theorem torsionFree_of_components [Nonempty X] [h : TorsionFreeHomologySpace Y] (i : C(X, Y))
    (hi : IsEmbedding i) (hc : ∀ x y, Joined (i x) y → y ∈ range i) :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x m hm hx ↦ ?_⟩
  obtain ⟨p, hp⟩ := split_of_components ℤ i hi hc n
  have hz : singularHomologyMap ℤ i n x = 0 :=
    h.out n _ m hm (by rw [← map_nsmul, hx, map_zero])
  have he : p (singularHomologyMap ℤ i n x) = x :=
    congrArg (fun f ↦ (f : SingularHomology ℤ X n ⟶ SingularHomology ℤ X n) x) hp
  rw [hz, map_zero] at he
  exact he.symm

end TopologyByExample.ComponentInclusion

namespace TopologyByExample.CofiniteSigns

/-- The antipodal sign quotient with an extra countable dense cofinite subset. -/
inductive Space
  /-- An orbit of nonzero sign triples. -/
  | old (x : SignTriples.Space)
  /-- A point of the dense cofinite subset. -/
  | extra (n : ℕ)

open Space

instance : Nonempty Space := ⟨extra 0⟩

instance : Infinite Space := Infinite.of_injective extra (by simp [Function.Injective])

instance : Countable Space := by
  have := SignTriples.finite
  apply Function.Surjective.countable (f := Sum.elim old extra)
  rintro (x | n)
  · exact ⟨.inl x, rfl⟩
  exact ⟨.inr n, rfl⟩

/-- The new points form an infinite subset. -/
theorem notFinite : ¬Finite Space := fun _ ↦ _root_.not_finite Space

instance : TopologicalSpace Space where
  IsOpen U := (U.Nonempty → Uᶜ.Finite) ∧ IsOpen (old ⁻¹' U)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨fun h ↦ ?_, hu.2.inter hv.2⟩
    rw [compl_inter]
    exact (hu.1 h.left).union (hv.1 h.right)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hU, hx⟩
      exact ((hs _ hU).1 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hU))
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hs _ hU).2

private theorem continuous_from_cofinite : Continuous (@CofiniteTopology.of Space).symm := by
  apply continuous_def.mpr
  intro U hU
  refine CofiniteTopology.isOpen_iff.mpr fun ⟨x, hx⟩ ↦ ?_
  exact (hU.1 ⟨_, hx⟩).preimage (CofiniteTopology.of.symm.injective.injOn)

/-- The space is Noetherian. -/
theorem noetherian : NoetherianSpace Space :=
  noetherianSpace_of_surjective _ continuous_from_cofinite CofiniteTopology.of.symm.surjective

/-- The space is hyperconnected. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  have ho : IsPreirreducible (univ : Set (CofiniteTopology Space)) :=
    PreirreducibleSpace.isPreirreducible_univ
  have h := ho.image _ continuous_from_cofinite.continuousOn
  rw [image_univ, CofiniteTopology.of.symm.surjective.range_eq] at h
  exact ⟨h⟩

private theorem finite_of_extra {s : Set Space} (h : (extra ⁻¹' s).Finite) : s.Finite := by
  have := SignTriples.finite
  refine ((finite_range old).union (h.image extra)).subset ?_
  rintro (x | n) hx
  · exact .inl ⟨x, rfl⟩
  exact .inr ⟨n, hx, rfl⟩

private theorem embedding : IsEmbedding old := by
  refine ⟨⟨TopologicalSpace.ext ?_⟩, fun _ _ h ↦ old.inj h⟩
  funext U
  apply propext
  rw [isOpen_induced_iff]
  constructor
  · intro hU
    let V := old '' U ∪ range extra
    have he : old ⁻¹' V = U := by
      ext x
      simp [V]
    refine ⟨V, ⟨fun _ ↦ finite_of_extra ?_, he.symm ▸ hU⟩, he⟩
    simp [V, preimage_compl]
  rintro ⟨V, hV, rfl⟩
  exact hV.2

private def label : Space → CofiniteTopology ℕ
  | old _ => CofiniteTopology.of 0
  | extra n => CofiniteTopology.of (n + 1)

private theorem continuous_label : Continuous label := by
  apply continuous_def.mpr
  intro U hU
  constructor
  · rintro ⟨x, hx⟩
    have hf := CofiniteTopology.isOpen_iff.mp hU ⟨label x, hx⟩
    have hi : Function.Injective (label ∘ extra) := by
      intro n m h
      exact Nat.succ.inj (CofiniteTopology.of.injective h)
    have : ((label ∘ extra) ⁻¹' Uᶜ).Finite := hf.preimage hi.injOn
    exact finite_of_extra this
  exact (continuous_const (y := CofiniteTopology.of 0)).isOpen_preimage _ hU

private theorem components (x : SignTriples.Space) (y : Space) (h : Joined (old x) y) :
    y ∈ range old := by
  have he := TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map continuous_label)
  cases y with
  | old z => exact ⟨z, rfl⟩
  | extra n => exact (Nat.succ_ne_zero n (CofiniteTopology.of.injective he.symm)).elim

/-- The old subspace is embedded and saturated by path components. -/
theorem inclusion : IsEmbedding old ∧ ∀ x y, Joined (old x) y → y ∈ range old :=
  ⟨embedding, components⟩

/-- The integral homology of the old subspace contributes torsion. -/
theorem not_torsionFreeHomology : ¬TorsionFreeHomologySpace Space := by
  have := SignTriples.nonempty
  intro h
  exact SignTriples.not_torsionFreeHomology
    (ComponentInclusion.torsionFree_of_components ⟨old, embedding.continuous⟩ embedding components)

end TopologyByExample.CofiniteSigns

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CofiniteSuspension
section _Consolidated_005

/-!
# A Noetherian space with infinitely generated fundamental group

Two path connected open sets whose intersection has infinitely many
path components give an obstruction to finite generation of first homology.
We apply it to two copies of the excluded point extension of the cofinite
naturals glued along their common open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A path connected space whose fundamental group at a point is finitely generated
has finitely generated first homology. -/
theorem moduleFinite_firstHomology_of_fg_pi1 [PathConnectedSpace X] (x : X)
    [Group.FG (FundamentalGroup X x)] : Module.Finite ℤ (SingularHomology ℤ X 1) := by
  let H := SingularHomology ℤ X 1
  let f := (hurewiczH1 x).toMonoidHom.comp (Group.Abelianization.of : FundamentalGroup X x →* _)
  have hf : Function.Surjective f :=
    (hurewiczH1 x).surjective.comp (Group.Abelianization.surjective_of _)
  have hfg : AddGroup.FG H := AddGroup.fg_iff_mul_fg.mpr (Group.fg_of_surjective hf)
  have hm : H.isModule = AddCommGroup.toIntModule (↑H : Type _) := Subsingleton.elim _ _
  exact hm.symm ▸ Module.Finite.iff_addGroup_fg.mpr hfg

/-- An open cover by two path connected sets with infinitely many path components
in the overlap forces infinitely generated first homology. -/
theorem not_moduleFinite_firstHomology_of_infinite_inter
    (R : Type) [CommRing R] [Nontrivial R] [IsNoetherianRing R] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (h : U ∪ V = univ)
    [PathConnectedSpace U] [PathConnectedSpace V] [Infinite (ZerothHomotopy (U ∩ V : Set X))] :
    ¬Module.Finite R (SingularHomology R X 1) := by
  intro hfin
  let f := mayerVietorisBoundary R hu hv h 0
  let g := mayerVietorisIn R U V 0
  have hu' : Module.Finite R (SingularHomology R U 0) :=
    Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv R).symm
  have hv' : Module.Finite R (SingularHomology R V 0) :=
    Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv R).symm
  have hex : Function.Exact f g.rangeRestrict := by
    intro y
    rw [Subtype.ext_iff]
    exact mayerVietoris_exact_left R hu hv h 0 y
  have hs : Function.Surjective g.rangeRestrict := by
    rintro ⟨_, a, rfl⟩
    exact ⟨a, rfl⟩
  have : Module.Finite R (SingularHomology R (U ∩ V : Set X) 0) := Module.Finite.of_exact hex hs
  have : Finite (ZerothHomotopy (U ∩ V : Set X)) :=
    (Module.finite_finsupp_self_iff.mp
      (Module.Finite.equiv (singularHomologyZeroEquivFinsupp R (U ∩ V : Set X)))).resolve_left
        (not_subsingleton R)
  exact _root_.not_finite (ZerothHomotopy (U ∩ V : Set X))

namespace CofiniteSuspension

/-- The cofinite naturals with two excluded points. -/
inductive Space
  /-- One of the two poles. -/
  | pole (b : Bool)
  /-- A point of the equator. -/
  | equator (n : ℕ)

open Space

instance : Countable Space := by
  apply Function.Surjective.countable (f := Sum.elim pole equator)
  rintro (b | n)
  · exact ⟨.inl b, rfl⟩
  exact ⟨.inr n, rfl⟩

instance : Nonempty Space := ⟨pole true⟩

instance : Infinite Space := Infinite.of_injective equator (by simp [Function.Injective])

/-- The equator contains infinitely many points. -/
theorem notFinite : ¬Finite Space := fun _ ↦ _root_.not_finite Space

/-- The complement of the opposite pole. -/
def patch (b : Bool) : Set Space := {pole (!b)}ᶜ

private theorem pole_mem (b : Bool) : pole b ∈ patch b := by
  cases b <;> simp [patch]

private theorem equator_mem (b : Bool) (n : ℕ) : equator n ∈ patch b := by
  simp [patch]

instance : TopologicalSpace Space where
  IsOpen U := (U.Nonempty → Uᶜ.Finite) ∧ ∀ b, pole b ∈ U → patch b ⊆ U
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨fun h ↦ ?_, fun b hb ↦ subset_inter (hu.2 b hb.1) (hv.2 b hb.2)⟩
    rw [compl_inter]
    exact (hu.1 h.left).union (hv.1 h.right)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hU, hx⟩
      exact ((hs _ hU).1 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hU))
    rintro b ⟨U, hU, hb⟩
    exact ((hs U hU).2 b hb).trans (subset_sUnion_of_mem hU)

private theorem continuous_from_cofinite : Continuous (@CofiniteTopology.of Space).symm := by
  apply continuous_def.mpr
  intro U hU
  refine CofiniteTopology.isOpen_iff.mpr fun ⟨x, hx⟩ ↦ ?_
  exact (hU.1 ⟨_, hx⟩).preimage (CofiniteTopology.of.symm.injective.injOn)

/-- Every subspace is compact. -/
theorem noetherian : NoetherianSpace Space :=
  noetherianSpace_of_surjective _ continuous_from_cofinite CofiniteTopology.of.symm.surjective

/-- Any two nonempty open sets meet. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  have ho : IsPreirreducible (univ : Set (CofiniteTopology Space)) :=
    PreirreducibleSpace.isPreirreducible_univ
  have h := ho.image _ continuous_from_cofinite.continuousOn
  rw [image_univ, CofiniteTopology.of.symm.surjective.range_eq] at h
  exact ⟨h⟩

private theorem patch_open (b : Bool) : IsOpen (patch b) := by
  refine ⟨fun _ ↦ by simp [patch], fun c hc ↦ ?_⟩
  have : c = b := by cases c <;> cases b <;> simp_all [patch]
  exact this ▸ Subset.rfl

private theorem patch_connected (b : Bool) : IsPathConnected (patch b) := by
  refine ⟨pole b, pole_mem _, fun x hx ↦ ?_⟩
  have h : x ⤳ pole b := specializes_iff_forall_open.mpr fun U hU hp ↦ hU.2 b hp hx
  exact (h.joinedIn hx (pole_mem _)).symm

private theorem cover : patch true ∪ patch false = univ := by
  ext x
  cases x with
  | pole b => cases b <;> simp [patch]
  | equator n => simp [patch]

/-- Both patches are path connected and have nonempty intersection. -/
theorem pathConnected : PathPreconnectedSpace Space := by
  have : PathConnectedSpace Space := pathConnectedSpace_iff_univ.mpr
    (cover ▸ (patch_connected true).union (patch_connected false)
      ⟨equator 0, equator_mem _ _, equator_mem _ _⟩)
  exact inferInstance

private abbrev overlap : Set Space := patch true ∩ patch false

private theorem overlap_t1 : T1Space overlap := by
  constructor
  intro x
  obtain ⟨n, hn⟩ : ∃ n, x.val = equator n := by
    rcases x with ⟨b | n, hx⟩
    · cases b <;> simp [overlap, patch] at hx
    exact ⟨n, rfl⟩
  let F : Set Space := {equator n, pole true, pole false}
  have ho : IsOpen Fᶜ := by
    refine ⟨fun _ ↦ by simp [F], fun b hb ↦ ?_⟩
    cases b <;> simp [F] at hb
  have he : ({x} : Set overlap) = Subtype.val ⁻¹' F := by
    ext y
    have h₁ : y.val ≠ pole true := y.property.2
    have h₂ : y.val ≠ pole false := y.property.1
    simp [F, ← hn, Subtype.ext_iff, h₁, h₂]
  rw [he]
  exact (isOpen_compl_iff.mp ho).preimage continuous_subtypeVal

private theorem overlap_infinite : Infinite (ZerothHomotopy overlap) := by
  have := overlap_t1
  let f (n : ℕ) : overlap := ⟨equator n, equator_mem _ _, equator_mem _ _⟩
  apply Infinite.of_injective (fun n ↦ ZerothHomotopy.mk (f n))
  intro n m h
  have he : f n = f m := TotallyPathDisconnectedSpace.eq_of_joined _ _ (Quotient.exact h)
  exact equator.inj (congrArg Subtype.val he)

/-- The first integral singular homology group is not finitely generated. -/
theorem not_moduleFinite : ¬Module.Finite ℤ (SingularHomology ℤ Space 1) := by
  have := isPathConnected_iff_pathConnectedSpace.mp (patch_connected true)
  have := isPathConnected_iff_pathConnectedSpace.mp (patch_connected false)
  have := overlap_infinite
  exact not_moduleFinite_firstHomology_of_infinite_inter ℤ (patch_open true)
    (patch_open false) cover

/-- The fundamental group is not finitely generated. -/
theorem not_fg_pi1 : ¬FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  have := pathConnected
  have : PathConnectedSpace Space := PathPreconnectedSpace.pathConnectedSpace
  have := h.out (pole true)
  exact not_moduleFinite (moduleFinite_firstHomology_of_fg_pi1 (pole true))

/-- Total integral homology is not finitely generated. -/
theorem not_fg_homology : ¬FinitelyGeneratedHomologySpace Space :=
  fun h ↦ not_moduleFinite (h.fg 1)

/-- The first integral homology group is nonzero. -/
theorem not_trivial : ¬TrivialFirstHomologySpace Space := by
  intro h
  have := h.out
  exact not_moduleFinite Module.Finite.of_finite

end TopologyByExample.CofiniteSuspension

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.MadFamilySpace
section _Consolidated_006

/-!
# A hereditarily separable space with unique sequential limits of cardinality above `2 ^ 𝔠`

Fix a maximal almost disjoint family `𝒜` of countably infinite subsets of a set `α` (Zorn's lemma):
any two members meet in a finite set, and every countably infinite subset of `α` meets some member
in an infinite set. Call a set *small* if it is covered by finitely many members of `𝒜` together
with finitely many points. The closed sets are the whole space and the small sets.

* Singletons are closed. A sequence with finite range takes some value infinitely often, and so can
  only converge to that value. A sequence with infinite range has a range meeting some member `A`
  of `𝒜` in an infinite set; then `A \ {a}` is closed and contains infinitely many terms, so the
  sequence does not converge to `a`. Hence limits of sequences are unique.
* A countable subspace is separable. If `S` is uncountable, infinitely many members of `𝒜` meet `S`
  in infinite sets (otherwise a countably infinite subset of `S` outside their union meets no
  member infinitely). The traces on `S` of countably many of them form a countable set that is not
  small, by almost disjointness, so its closure is the whole space.

On `α = Set (Set ℝ)`, of cardinality `2 ^ 2 ^ 𝔠`, this gives such a space of cardinality
above `2 ^ 𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.MadFamilySpace

universe u

variable {α : Type u}

/-- An almost disjoint family of countably infinite sets. -/
def IsAD (𝒜 : Set (Set α)) : Prop :=
  (∀ A ∈ 𝒜, A.Countable ∧ A.Infinite) ∧ 𝒜.Pairwise fun A B ↦ (A ∩ B).Finite

/-- There is a maximal almost disjoint family. -/
theorem exists_maximal_isAD : ∃ 𝒜 : Set (Set α), Maximal (fun 𝒜 ↦ 𝒜 ∈ {𝒜 | IsAD 𝒜}) 𝒜 := by
  refine zorn_subset _ fun c hc hchain ↦ ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
  · rintro A ⟨𝒜, h𝒜, hA⟩
    exact (hc h𝒜).1 A hA
  · rintro A ⟨𝒜, h𝒜, hA⟩ B ⟨ℬ, hℬ, hB⟩ hAB
    rcases hchain.total h𝒜 hℬ with h | h
    · exact (hc hℬ).2 (h hA) hB hAB
    · exact (hc h𝒜).2 hA (h hB) hAB

/-- A fixed maximal almost disjoint family. -/
noncomputable def mad (α : Type u) : Set (Set α) := (exists_maximal_isAD (α := α)).choose

theorem mad_maximal : Maximal (fun 𝒜 ↦ 𝒜 ∈ {𝒜 | IsAD 𝒜}) (mad α) :=
  (exists_maximal_isAD (α := α)).choose_spec

theorem isAD_mad : IsAD (mad α) := mad_maximal.1

/-- Every countably infinite set meets a member of the maximal family in an infinite set. -/
theorem exists_mem_mad_inter_infinite {T : Set α} (hTc : T.Countable) (hTi : T.Infinite) :
    ∃ A ∈ mad α, (A ∩ T).Infinite := by
  by_contra h
  push Not at h
  have hT : T ∈ mad α := by
    have hAD : IsAD (insert T (mad α)) := by
      refine ⟨?_, ?_⟩
      · rintro A (rfl | hA)
        · exact ⟨hTc, hTi⟩
        · exact isAD_mad.1 A hA
      · refine (isAD_mad.2.insert fun B hB _ ↦ ⟨?_, ?_⟩)
        · rw [inter_comm]
          exact h B hB
        · exact h B hB
    exact mad_maximal.2 hAD (subset_insert _ _) (mem_insert _ _)
  exact hTi (by simpa using h T hT)

/-- A set is small if it is covered by finitely many members of the maximal family and finitely
many points. -/
def IsSmall (C : Set α) : Prop :=
  ∃ ℱ : Set (Set α), ℱ.Finite ∧ ℱ ⊆ mad α ∧ ∃ G : Set α, G.Finite ∧ C ⊆ ⋃₀ ℱ ∪ G

theorem IsSmall.mono {C D : Set α} (hD : IsSmall D) (hCD : C ⊆ D) : IsSmall C := by
  obtain ⟨ℱ, hℱ, hℱm, G, hG, hDG⟩ := hD
  exact ⟨ℱ, hℱ, hℱm, G, hG, hCD.trans hDG⟩

theorem IsSmall.union {C D : Set α} (hC : IsSmall C) (hD : IsSmall D) : IsSmall (C ∪ D) := by
  obtain ⟨ℱ, hℱ, hℱm, G, hG, hCG⟩ := hC
  obtain ⟨ℱ', hℱ', hℱm', G', hG', hDG⟩ := hD
  refine ⟨ℱ ∪ ℱ', hℱ.union hℱ', union_subset hℱm hℱm', G ∪ G', hG.union hG', ?_⟩
  rw [sUnion_union]
  exact union_subset (hCG.trans (union_subset_union subset_union_left subset_union_left))
    (hDG.trans (union_subset_union subset_union_right subset_union_right))

theorem isSmall_empty : IsSmall (∅ : Set α) := ⟨∅, finite_empty, empty_subset _, ∅, finite_empty,
  empty_subset _⟩

theorem isSmall_singleton (a : α) : IsSmall ({a} : Set α) :=
  ⟨∅, finite_empty, empty_subset _, {a}, finite_singleton a, subset_union_right⟩

theorem isSmall_of_mem {A : Set α} (hA : A ∈ mad α) : IsSmall A :=
  ⟨{A}, finite_singleton A, singleton_subset_iff.2 hA, ∅, finite_empty, by simp⟩

/-- The space: `α` with the whole space and the small sets as closed sets. -/
def MadSpace (α : Type u) : Type u := α

/-- The topology whose closed sets are the whole space and the small sets. -/
instance : TopologicalSpace (MadSpace α) where
  IsOpen U := U = ∅ ∨ IsSmall (α := α) Uᶜ
  isOpen_univ := Or.inr (isSmall_empty.mono fun x hx ↦ (hx (mem_univ x)).elim)
  isOpen_inter s t hs ht := by
    rcases hs with rfl | hs
    · exact Or.inl (empty_inter t)
    rcases ht with rfl | ht
    · exact Or.inl (inter_empty s)
    exact Or.inr ((hs.union ht).mono fun x hx ↦ not_and_or.1 hx)
  isOpen_sUnion F hF := by
    by_cases h : ∃ U ∈ F, IsSmall (α := α) Uᶜ
    · obtain ⟨U, hU, hs⟩ := h
      exact Or.inr (hs.mono (compl_subset_compl.2 (subset_sUnion_of_mem hU)))
    · push Not at h
      exact Or.inl (sUnion_eq_empty.2 fun U hU ↦ (hF U hU).resolve_right (h U hU))

/-- Small sets are closed. -/
theorem isClosed_of_isSmall {C : Set (MadSpace α)} (hC : IsSmall (α := α) C) : IsClosed C :=
  ⟨Or.inr (hC.mono fun _ hx ↦ not_not.1 hx)⟩

instance : T1Space (MadSpace α) := ⟨fun a ↦ isClosed_of_isSmall (isSmall_singleton (α := α) a)⟩

/-- The closure of a set that is not small is the whole space. -/
theorem closure_eq_univ {D : Set (MadSpace α)} (hD : ¬ IsSmall (α := α) D) :
    closure D = Set.univ := by
  rcases (isClosed_closure (s := D)).isOpen_compl with h | h
  · exact compl_empty_iff.1 h
  · exact (hD (h.mono fun _ hx hc ↦ hc (subset_closure hx))).elim

/-- Limits of sequences are unique. -/
theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace (MadSpace α) := by
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  by_cases hfin : (range u).Finite
  · have : Finite (range u) := hfin.to_subtype
    obtain ⟨⟨y, hy0⟩, hy⟩ := Finite.exists_infinite_fiber (rangeFactorization u)
    have hfreq : ∃ᶠ n in atTop, u n = y := by
      rw [Nat.frequently_atTop_iff_infinite]
      convert (infinite_coe_iff.1 hy) using 1
      ext n
      simp [rangeFactorization, Subtype.ext_iff]
    obtain ⟨φ, hφ, hφy⟩ := extraction_of_frequently_atTop hfreq
    have hconst : u ∘ φ = fun _ ↦ y := funext hφy
    have h1 := ha.comp hφ.tendsto_atTop
    have h2 := hb.comp hφ.tendsto_atTop
    rw [hconst, tendsto_const_nhds_iff] at h1 h2
    exact h1.symm.trans h2
  · exfalso
    obtain ⟨A, hA, hAi⟩ := exists_mem_mad_inter_infinite (countable_range u) hfin
    have hopen : IsOpen ((A \ {a})ᶜ : Set (MadSpace α)) :=
      (isClosed_of_isSmall ((isSmall_of_mem hA).mono sdiff_subset)).isOpen_compl
    have hev := ha (hopen.mem_nhds (by simp))
    obtain ⟨N, hN⟩ := eventually_atTop.1 hev
    have hsub : A ∩ range u ⊆ insert a (u '' Iio N) := by
      rintro _ ⟨hA', n, rfl⟩
      by_cases hna : u n = a
      · exact Or.inl hna
      · refine Or.inr ⟨n, ?_, rfl⟩
        by_contra hn
        exact hN n (not_lt.1 hn) ⟨hA', hna⟩
    exact hAi (((finite_Iio N).image u).insert a |>.subset hsub)

/-- An uncountable set meets infinitely many members of the maximal family in infinite sets. -/
theorem infinite_blocks {S : Set α} (hS : ¬ S.Countable) :
    {A | A ∈ mad α ∧ (A ∩ S).Infinite}.Infinite := by
  intro hfin
  have hU : (⋃₀ {A | A ∈ mad α ∧ (A ∩ S).Infinite}).Countable :=
    hfin.countable.sUnion fun A hA ↦ (isAD_mad.1 A hA.1).1
  have hS' : (S \ ⋃₀ {A | A ∈ mad α ∧ (A ∩ S).Infinite}).Infinite := by
    intro h
    exact hS ((h.countable.union hU).mono fun x hx ↦ by
      by_cases h' : x ∈ ⋃₀ {A | A ∈ mad α ∧ (A ∩ S).Infinite}
      · exact Or.inr h'
      · exact Or.inl ⟨hx, h'⟩)
  let e := hS'.natEmbedding
  let T : Set α := range fun n ↦ (e n : α)
  have hTi : T.Infinite := infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  obtain ⟨A, hA, hAT⟩ := exists_mem_mad_inter_infinite (countable_range _) hTi
  have hAS : (A ∩ S).Infinite := hAT.mono (inter_subset_inter_right _ (by
    rintro _ ⟨n, rfl⟩
    exact (e n).property.1))
  obtain ⟨x, hxA, n, rfl⟩ := hAT.nonempty
  exact (e n).property.2 ⟨A, ⟨hA, hAS⟩, hxA⟩

/-- The space is hereditarily separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace (MadSpace α) := by
  refine hereditarilySeparableSpace_of_forall_subset_closure fun S ↦ ?_
  by_cases hS : S.Countable
  · exact ⟨S, subset_rfl, hS, subset_closure⟩
  · have hB := infinite_blocks (α := α) hS
    let e := hB.natEmbedding
    let D : Set (MadSpace α) := ⋃ k, ((e k : Set α) ∩ S)
    refine ⟨D, iUnion_subset fun k ↦ inter_subset_right, countable_iUnion fun k ↦
      (isAD_mad.1 _ (e k).property.1).1.mono inter_subset_left, fun x _ ↦ ?_⟩
    rw [closure_eq_univ]
    · trivial
    rintro ⟨ℱ, hℱ, hℱm, G, hG, hDG⟩
    obtain ⟨k, hk⟩ : ∃ k, (e k : Set α) ∉ ℱ := by
      by_contra h
      push Not at h
      have : Finite ℱ := hℱ.to_subtype
      exact not_injective_infinite_finite (fun k ↦ (⟨e k, h k⟩ : ℱ))
        fun i j hij ↦ e.injective (Subtype.ext (congrArg (Subtype.val : ℱ → Set α) hij))
    have hfin : ((e k : Set α) ∩ S).Finite := by
      refine ((hℱ.biUnion fun B hB ↦ isAD_mad.2 (e k).property.1 (hℱm hB) fun h ↦ hk (h ▸ hB)).union
        hG).subset fun y hy ↦ ?_
      rcases hDG (mem_iUnion.2 ⟨k, hy⟩) with ⟨B, hB, hyB⟩ | hyG
      · exact Or.inl (mem_iUnion₂.2 ⟨B, hB, hy.1, hyB⟩)
      · exact Or.inr hyG
    exact (e k).property.2 hfin

/-- The witness has cardinality `2 ^ 2 ^ 𝔠`, which exceeds `2 ^ 𝔠`. -/
theorem not_mk_le : ¬ #(MadSpace (Set (Set ℝ))) ≤ 2 ^ 𝔠 := by
  intro h
  have : #(MadSpace (Set (Set ℝ))) = (2 : Cardinal) ^ (2 : Cardinal) ^ 𝔠 := by
    change #(Set (Set ℝ)) = _
    rw [mk_set, mk_set, mk_real]
  rw [this] at h
  exact (cantor _).not_ge h

end TopologyByExample.MadFamilySpace

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.UltrafilterLevels
section _Consolidated_007

/-!
# Iterated levels of free ultrafilters

At the next level every free ultrafilter on a level acquires a limit. Conversely, any
map from a level to a compact Hausdorff space extends continuously over the levels above it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterLevels
noncomputable section

/-- The interval used at the bottom level. -/
abbrev J := Icc (0 : ℝ) 5

instance : Nonempty J := ⟨⟨0, by norm_num⟩⟩

/-- Each new level consists of the free ultrafilters on the previous one. -/
def Level : ℕ → Type
  | 0 => J
  | n + 1 => {p : Ultrafilter (Level n) // (p : Filter (Level n)) ≤ cofinite}

/-- The disjoint union of all levels. -/
def Space := Σ n, Level n

/-- Inclusion of one level. -/
def inc (n : ℕ) (x : Level n) : Space := ⟨n, x⟩

/-- The ultrafilter represented by a point at a positive level. -/
def filterAt (n : ℕ) (p : Level (n + 1)) : Ultrafilter (Level n) := p.val

instance : TopologicalSpace Space where
  IsOpen U := ∀ n (p : Level (n + 1)), inc (n + 1) p ∈ U → inc n ⁻¹' U ∈ filterAt n p
  isOpen_univ _ _ _ := univ_mem
  isOpen_inter _ _ hu hv n p h := inter_mem (hu n p h.1) (hv n p h.2)
  isOpen_sUnion _ hu n p h := by
    obtain ⟨U, hU, h⟩ := mem_sUnion.mp h
    exact mem_of_superset (hu _ hU n p h) (preimage_mono (subset_sUnion_of_mem hU))

/-- Distinct points are closed since all the ultrafilters used are free. -/
instance : T1Space Space where
  t1 x := by
    apply isOpen_compl_iff.mp
    intro n p _
    have hi : Function.Injective (inc n) := by
      intro a b h
      exact eq_of_heq (Sigma.mk.inj h).2
    exact p.property (show inc n ⁻¹' {x}ᶜ ∈ cofinite from
      mem_cofinite.mpr (by
        rw [preimage_compl, compl_compl]
        exact (finite_singleton _).preimage hi.injOn))

/-- Each level can be covered by finitely many members of every open cover. -/
theorem relative_level (n : ℕ) (U : Set (Set Space)) (hU : CoverGames.Legal .point U) :
    ∃ V ⊆ U, V.Finite ∧ range (inc n) ⊆ ⋃₀ V := by
  let O (u : U) := {p : Ultrafilter (Level n) | inc n ⁻¹' u.val ∈ p}
  have hc : univ ⊆ ⋃ u, O u := by
    intro p _
    rcases p.le_cofinite_or_eq_pure with h | ⟨x, rfl⟩
    · let y : Level (n + 1) := ⟨p, h⟩
      obtain ⟨u, hu, hmu⟩ := hU.2.2.2 {inc (n + 1) y} ⟨_, rfl⟩
      exact mem_iUnion.mpr ⟨⟨u, hu⟩, (hU.2.1 _ hu) n y (hmu (mem_singleton _))⟩
    · obtain ⟨u, hu, hmu⟩ := hU.2.2.2 {inc n x} ⟨_, rfl⟩
      exact mem_iUnion.mpr ⟨⟨u, hu⟩, Ultrafilter.mem_pure.mpr (hmu (mem_singleton _))⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover O
    (fun _ ↦ ultrafilter_isOpen_basic _) hc
  refine ⟨Subtype.val '' (s : Set U), image_subset_iff.mpr (fun u _ ↦ u.property),
    s.finite_toSet.image _, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨u, hu, hm⟩ := mem_iUnion₂.mp (hs (mem_univ (pure x)))
  exact mem_sUnion.mpr ⟨u.val, mem_image_of_mem _ hu, Ultrafilter.mem_pure.mp hm⟩

/-- The countable union of the levels is σ-relatively compact. -/
theorem relative : CoverGames.SigmaRelative Space := by
  refine ⟨fun n ↦ range (inc n), eq_univ_of_forall ?_, relative_level⟩
  rintro ⟨n, x⟩
  exact mem_iUnion.mpr ⟨n, mem_range_self x⟩

private def tail (n : ℕ) := {x : Space | n ≤ x.1}

private theorem closed_tail (n : ℕ) : IsClosed (tail n) := by
  apply isOpen_compl_iff.mp
  intro k p h
  change ¬n ≤ k + 1 at h
  exact mem_of_superset univ_mem fun _ _ hn ↦ h (Nat.le_succ_of_le hn)

private def step {k : ℕ} (g : Level k → J) (p : Level (k + 1)) : J :=
  ((filterAt k p).map g).lim

private def liftMap (n : ℕ) (f : Level n → J) (x : Space) : J :=
  if h : n ≤ x.1 then
    Nat.leRecOn (motive := fun k ↦ Level k → J) h (fun {_} ↦ step) f x.2
  else Classical.arbitrary J

private theorem atLevel (n : ℕ) (f : Level n → J) (x : Level n) :
    liftMap n f (inc n x) = f x := by
  simp [liftMap, inc, Nat.leRecOn_self]

private theorem lift_cont (n : ℕ) (f : Level n → J) :
    ContinuousOn (liftMap n f) (tail n) := by
  refine continuousOn_iff'.mpr fun s hs ↦
    ⟨liftMap n f ⁻¹' s ∪ (tail n)ᶜ, ?_, by simp [union_inter_distrib_right]⟩
  intro k p hp
  by_cases h : n ≤ k
  · let g := Nat.leRecOn (motive := fun k ↦ Level k → J) h (fun {_} ↦ step) f
    have he : liftMap n f (inc (k + 1) p) = step g p := by
      simp only [liftMap, inc, Nat.le_succ_of_le h, dite_true, Nat.leRecOn_succ h, g]
    have hm : step g p ∈ s := he ▸ hp.resolve_right (fun hh ↦ hh (Nat.le_succ_of_le h))
    have hu : g ⁻¹' s ∈ filterAt k p :=
      ((filterAt k p).map g).le_nhds_lim (hs.mem_nhds hm)
    refine mem_of_superset hu fun y hy ↦ Or.inl ?_
    change liftMap n f (inc k y) ∈ s
    rw [liftMap, dite_eq_left (show n ≤ (inc k y).1 from h)]
    exact hy
  · exact mem_of_superset univ_mem fun _ _ ↦ Or.inr h

instance : Uncountable J := by
  refine ⟨fun hc ↦ ?_⟩
  have h := Cardinal.mk_le_aleph0 (α := J)
  rw [Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 5)] at h
  exact Cardinal.aleph0_lt_continuum.not_ge h

private theorem down {K : Set Space} (hK : IsCompact K) (n : ℕ)
    (hf : (K ∩ tail (n + 1)).Finite) : (K ∩ tail n).Finite := by
  classical
  let D := inc n ⁻¹' K
  suffices D.Finite by
    apply ((this.image (inc n)).union hf).subset
    rintro ⟨m, x⟩ ⟨hx, hm⟩
    change n ≤ m at hm
    rcases hm.eq_or_lt with rfl | h
    · exact Or.inl ⟨x, hx, rfl⟩
    · exact Or.inr ⟨hx, h⟩
  by_contra hi
  let u (j : ℕ) := ((Set.Infinite.natEmbedding D hi) j).val
  have hu : Function.Injective u :=
    Subtype.val_injective.comp (Set.Infinite.natEmbedding D hi).injective
  let f := denseSeq J ∘ Function.invFun u
  let F := liftMap n f
  have hc : IsCompact (F '' (K ∩ tail n)) :=
    (hK.inter_right (closed_tail n)).image_of_continuousOn
      ((lift_cont n f).mono inter_subset_right)
  have hd : range (denseSeq J) ⊆ F '' (K ∩ tail n) := by
    rintro _ ⟨j, rfl⟩
    refine ⟨inc n (u j), ⟨((Set.Infinite.natEmbedding D hi) j).property, Nat.le_refl n⟩, ?_⟩
    exact (atLevel n f _).trans (congrArg (denseSeq J) (Function.leftInverse_invFun hu j))
  apply not_countable_univ (α := J)
  apply ((countable_range (denseSeq J)).union (hf.image F).countable).mono
  intro z _
  obtain ⟨⟨k, x⟩, ⟨hx, hk⟩, rfl⟩ :=
    closure_minimal hd hc.isClosed (denseRange_denseSeq J z)
  change n ≤ k at hk
  rcases hk.eq_or_lt with rfl | h
  · exact Or.inl ⟨Function.invFun u x, (atLevel _ f x).symm⟩
  · exact Or.inr ⟨_, ⟨hx, h⟩, rfl⟩

/-- Compact sets are finite, by descending induction on their levels. -/
theorem anticompact : AnticompactSpace Space := by
  classical
  constructor
  intro K hK
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun n ↦ (tail n)ᶜ)
    (fun n ↦ (closed_tail n).isOpen_compl)
    (fun x _ ↦ mem_iUnion.mpr ⟨x.1 + 1, Nat.not_succ_le_self x.1⟩)
  let N := s.sup id
  have he : (K ∩ tail N).Finite := by
    apply finite_empty.subset
    rintro x ⟨hx, hn⟩
    obtain ⟨m, hm, hl⟩ := mem_iUnion₂.mp (hs hx)
    exact (hl (le_trans (Finset.le_sup (f := id) hm) hn)).elim
  have hb : (K ∩ tail 0).Finite :=
    Nat.decreasingInduction (motive := fun k _ ↦ (K ∩ tail k).Finite)
      (fun k _ ↦ down hK k) he (Nat.zero_le N)
  exact hb.subset fun x hx ↦ ⟨hx, Nat.zero_le _⟩

/-- A continuous real-valued map covers the whole interval from zero to five. -/
theorem interval : ∃ f : Space → ℝ, Continuous f ∧ Icc 0 5 ⊆ range f := by
  have hc := lift_cont 0 id
  rw [show tail 0 = univ from eq_univ_of_forall fun _ ↦ Nat.zero_le _, continuousOn_univ] at hc
  refine ⟨fun x ↦ (liftMap 0 id x).val, continuous_subtypeVal.comp hc, fun x hx ↦ ?_⟩
  exact ⟨inc 0 ⟨x, hx⟩, congrArg Subtype.val (atLevel 0 id ⟨x, hx⟩)⟩

/-- Failure of the Rothberger selection principle. -/
theorem not_rothberger : ¬CoverGames.Wins .point .one .sequence Space := by
  obtain ⟨_, hf, hr⟩ := interval
  exact CoverGames.not_rothberger_of_interval hf hr

/-- The index of the level containing a point. -/
def height (x : Space) : ℕ := x.1

/-- The relatively compact subsets are precisely those of bounded height. -/
theorem bounded (A : Set Space) :
    (∀ U : Set (Set Space), CoverGames.Legal .point U →
      ∃ V ⊆ U, V.Finite ∧ A ⊆ ⋃₀ V) ↔ ∃ n : ℕ, ∀ x ∈ A, height x < n := by
  classical
  constructor
  · intro h
    let O (n : ℕ) := (tail n)ᶜ
    have ho : CoverGames.Legal .point (range O) := by
      refine ⟨range_nonempty _, ?_, fun h ↦ (h rfl).elim, ?_⟩
      · rintro _ ⟨n, rfl⟩
        exact (closed_tail _).isOpen_compl
      rintro _ ⟨x, rfl⟩
      exact ⟨_, mem_range_self (x.1 + 1), singleton_subset_iff.mpr (Nat.not_succ_le_self _)⟩
    obtain ⟨V, hv, hf, hc⟩ := h _ ho
    choose! k hk using fun v (h : v ∈ V) ↦ hv h
    obtain ⟨n, hn⟩ := (hf.image k).bddAbove
    refine ⟨n, fun x hx ↦ ?_⟩
    obtain ⟨v, hv, hm⟩ := mem_sUnion.mp (hc hx)
    rw [← hk v hv] at hm
    exact lt_of_lt_of_le (lt_of_not_ge hm) (hn (mem_image_of_mem k hv))
  · rintro ⟨n, hn⟩ U hU
    choose W hs hf hc using fun i ↦ relative_level i U hU
    refine ⟨⋃ i ∈ Finset.range n, W i, iUnion₂_subset (fun i _ ↦ hs i),
      (Finset.range n).finite_toSet.biUnion fun i _ ↦ hf i, ?_⟩
    rintro ⟨m, x⟩ hx
    obtain ⟨v, hv, hm⟩ := mem_sUnion.mp (hc m (mem_range_self x))
    exact mem_sUnion.mpr ⟨v, mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr (hn _ hx), hv⟩, hm⟩

theorem not_countable : ¬Countable Space := by
  intro hc
  have hi : Function.Injective (inc 0) := fun _ _ h ↦ eq_of_heq (Sigma.mk.inj h).2
  exact (inferInstance : Uncountable J).not_countable hi.countable

instance : Nontrivial Space := by
  by_contra! he
  exact not_countable inferInstance

open CoverGames

/-- The Markov k-Menger property holds without even the k-Rothberger selection principle. -/
theorem separation : Wins .compact .fin .current Space ∧ ¬Wins .compact .one .sequence Space := by
  have := anticompact
  have := relative
  exact ⟨markovK_of_anticompact_relative, fun h ↦ not_rothberger (rothberger_of_omega
    ((ForbiddenTriples.anticompact_games Space anticompact _ _).mpr h))⟩

/-- This relatively hemicompact space is not hemicompact. -/
theorem not_hemi : ¬CompactTests.Hemicompact Space := by
  intro h
  have := CompactTests.hemi_sigma (X := Space)
  have := anticompact
  exact not_countable (AnticompactSpace.countable (X := Space))

end
end TopologyByExample.UltrafilterLevels

end

end _Consolidated_007
