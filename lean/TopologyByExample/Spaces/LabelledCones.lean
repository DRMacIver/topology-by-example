/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinementCardinals
public import TopologyByExample.Operators.NowhereDenseRefinementProperties
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.LocalCountability
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Instances.Rat

/-!
# Finite labels over a crowded space

Replace a point by a discrete fibre of finite sets of real labels. Near
one point of the fibre, include all extensions of its label on a punctured
neighbourhood in the base. Compatible labels give the countable chain
condition, while new labels prevent local separability.

The nowhere dense refinement of the rationals has countable π-weight,
no isolated points and only finite compact subsets. Its labelled space
retains the last two properties and has countable π-character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LabelledCones

/-- A point and a finite set of real labels. -/
structure Point (Y : Type*) where
  /-- The coordinate in the base. -/
  base : Y
  /-- The prescribed labels for nearby fibres. -/
  label : Finset ℝ

variable {Y : Type*} [TopologicalSpace Y]

/-- Neighbourhoods impose label inclusion off the fibre of the point. -/
instance : TopologicalSpace (Point Y) where
  IsOpen S := ∀ p ∈ S, ∃ V : Set Y, IsOpen V ∧ p.base ∈ V ∧
    ∀ q : Point Y, p.label ⊆ q.label → q.base ∈ V → q.base ≠ p.base → q ∈ S
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter := by
    intro S T hs ht p hp
    obtain ⟨U, hu, hpu, hU⟩ := hs p hp.1
    obtain ⟨V, hv, hpv, hV⟩ := ht p hp.2
    exact ⟨U ∩ V, hu.inter hv, ⟨hpu, hpv⟩, fun q h hq hn ↦
      ⟨hU q h hq.1 hn, hV q h hq.2 hn⟩⟩
  isOpen_sUnion := by
    intro S hs p hp
    obtain ⟨U, hu, hpu⟩ := mem_sUnion.mp hp
    obtain ⟨V, hv, hpv, hV⟩ := hs U hu p hpu
    exact ⟨V, hv, hpv, fun q h hq hn ↦ mem_sUnion.mpr ⟨U, hu, hV q h hq hn⟩⟩

/-- Over a set in the base, keep all points carrying at least the prescribed labels. -/
def cone (s : Finset ℝ) (U : Set Y) : Set (Point Y) :=
  {p | s ⊆ p.label ∧ p.base ∈ U}

/-- Cones over open sets are open. -/
theorem isOpen_cone (s : Finset ℝ) {U : Set Y} (hu : IsOpen U) : IsOpen (cone s U) :=
  fun _ hp ↦ ⟨U, hu, hp.2, fun _ h hq _ ↦ ⟨hp.1.trans h, hq⟩⟩

/-- The projection to the base is continuous. -/
theorem continuous_base : Continuous (Point.base : Point Y → Y) :=
  continuous_def.mpr fun U hu _ hp ↦ ⟨U, hu, hp, fun _ _ hq _ ↦ hq⟩

/-- Fibres are discrete, even over a non-isolated point. -/
theorem discrete_fibre [T1Space Y] (y : Y) :
    IsDiscrete {p : Point Y | p.base = y} := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro p (rfl : p.base = y)
  let U := {q : Point Y | q = p ∨ q.base ≠ p.base}
  have ho : IsOpen U := by
    intro q hq
    rcases hq with rfl | hn
    · exact ⟨univ, isOpen_univ, trivial, fun _ _ _ hz ↦ Or.inr hz⟩
    exact ⟨{p.base}ᶜ, isClosed_singleton.isOpen_compl, hn, fun _ _ hz _ ↦ Or.inr hz⟩
  exact ⟨U, ho, subset_antisymm (fun _ h ↦ h.1.resolve_right fun hn ↦ hn h.2)
    (singleton_subset_iff.mpr ⟨Or.inl rfl, rfl⟩)⟩

/-- Each fibre is closed over a T₁ base. -/
theorem closed_fibre [T1Space Y] (y : Y) : IsClosed {p : Point Y | p.base = y} :=
  (isClosed_singleton (x := y)).preimage continuous_base

/-- A countable T₁ base gives a countable cover by closed discrete fibres. -/
theorem sigmaClosedDiscrete [T1Space Y] [Countable Y] [Nonempty Y] :
    SigmaClosedDiscreteSpace (Point Y) := by
  obtain ⟨f, hf⟩ := exists_surjective_nat Y
  refine ⟨fun n ↦ {p | p.base = f n}, eq_univ_of_forall fun p ↦ ?_,
    fun n ↦ ⟨closed_fibre _, discrete_fibre _⟩⟩
  obtain ⟨n, hn⟩ := hf p.base
  exact mem_iUnion.mpr ⟨n, hn.symm⟩

/-- Compact sets have finite projection and meet each fibre in a finite set. -/
theorem anticompact [T1Space Y] [AnticompactSpace Y] : AnticompactSpace (Point Y) := by
  constructor
  intro K hk
  have hm := AnticompactSpace.finite_of_isCompact _ (hk.image continuous_base)
  refine (hm.biUnion fun y _ ↦ (hk.inter_right (closed_fibre y)).finite
    ((discrete_fibre y).mono inter_subset_right)).subset ?_
  exact fun p hp ↦ mem_iUnion₂.mpr ⟨p.base, mem_image_of_mem _ hp, hp, rfl⟩

variable [T1Space Y]

private theorem refine_cone (hn : ¬ HasIsolatedPoint Y) (p : Point Y)
    {U : Set (Point Y)} (hu : IsOpen U) (hp : p ∈ U) :
    ∃ V : Set Y, IsOpen V ∧ V.Nonempty ∧ cone p.label V ⊆ U := by
  obtain ⟨V, hv, hx, h⟩ := hu p hp
  refine ⟨V \ {p.base}, hv.sdiff isClosed_singleton, ?_, fun q hq ↦ h q hq.1 hq.2.1 hq.2.2⟩
  by_contra he
  have heq : V = {p.base} := subset_antisymm
    (fun y hy ↦ Classical.byContradiction fun h ↦ he ⟨y, hy, h⟩) (singleton_subset_iff.mpr hx)
  exact hn ⟨_, heq ▸ hv⟩

/-- Adjoining a real missing from all the labels defeats any countable dense set. -/
theorem not_separable_of_mem_nhds (hn : ¬ HasIsolatedPoint Y) {p : Point Y}
    {S : Set (Point Y)} (hs : S ∈ 𝓝 p) : ¬ SeparableSpace S := by
  classical
  intro hsep
  obtain ⟨D, hd, _, hcl⟩ := exists_countable_dense_subset S
  have hc := hd.biUnion fun q _ ↦ q.label.finite_toSet.countable
  obtain ⟨r, _, hr⟩ := not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  obtain ⟨V, hv, ⟨y, hy⟩, hvu⟩ := refine_cone hn p isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hs)
  let q : Point Y := ⟨y, insert r p.label⟩
  have hq : q ∈ S := interior_subset (hvu ⟨Finset.subset_insert _ _, hy⟩)
  obtain ⟨z, hz, hzD⟩ := mem_closure_iff.mp (hcl hq) _ (isOpen_cone q.label hv) ⟨le_rfl, hy⟩
  exact hr (mem_iUnion₂.mpr ⟨z, hzD, hz.1 (Finset.mem_insert_self _ _)⟩)

/-- Over a nonempty crowded base the space is not locally separable. -/
theorem not_locallySeparable [Nonempty Y] (hn : ¬ HasIsolatedPoint Y) :
    ¬ LocallySeparableSpace (Point Y) := by
  rintro ⟨h⟩
  obtain ⟨S, hs, hsep⟩ := h ⟨Classical.arbitrary Y, ∅⟩
  exact not_separable_of_mem_nhds hn hs hsep

/-- Points in distinct fibres can be separated in the base. Inside a fibre
each point can be omitted from the neighbourhood of any other. -/
instance : T1Space (Point Y) where
  t1 p := by
    rw [← isOpen_compl_iff]
    intro q hq
    by_cases h : p.base = q.base
    · exact ⟨univ, isOpen_univ, trivial, fun z _ _ hz he ↦
        hz ((show z = p from he) ▸ h)⟩
    exact ⟨{p.base}ᶜ, isClosed_singleton.isOpen_compl, Ne.symm h,
      fun _ _ hz _ he ↦ hz (congrArg Point.base he)⟩

variable [w : CountablePiWeight Y]

/-- Cones with a fixed label turn a global π-base into a local one. -/
theorem countablePiCharacter (hn : ¬ HasIsolatedPoint Y) : CountablePiCharacter (Point Y) := by
  obtain ⟨B, hb, hc⟩ := w.out
  constructor
  intro p
  refine ⟨_, ⟨?_, ?_⟩, hc.image (cone p.label)⟩
  · rintro _ ⟨V, hv, rfl⟩
    obtain ⟨ho, y, hy⟩ := hb.1 V hv
    exact ⟨isOpen_cone _ ho, ⟨y, p.label⟩, le_rfl, hy⟩
  intro U hu hp
  obtain ⟨V, hv, hne, hs⟩ := refine_cone hn p hu hp
  obtain ⟨W, hw, hm⟩ := hb.2 _ hv hne
  exact ⟨_, mem_image_of_mem _ hw, fun _ h ↦ hs ⟨h.1, hm h.2⟩⟩

/-- Two cones over the same nonempty set meet at the union of their labels. -/
theorem ccc (hn : ¬ HasIsolatedPoint Y) : HasCountableChainCondition (Point Y) := by
  classical
  obtain ⟨B, hb, hc⟩ := w.out
  intro S ho hd
  have hit (U : S) : ∃ V ∈ B, ∃ s, cone s V ⊆ U.val := by
    obtain ⟨hu, p, hp⟩ := ho U U.property
    obtain ⟨V, hv, hne, hs⟩ := refine_cone hn p hu hp
    obtain ⟨W, hw, hm⟩ := hb.2 _ hv hne
    exact ⟨W, hw, p.label, fun _ h ↦ hs ⟨h.1, hm h.2⟩⟩
  choose V hv s hs using hit
  have hi : Function.Injective V := by
    intro U W he
    by_contra h
    obtain ⟨y, hy⟩ := (hb.1 _ (hv U)).2
    let p : Point Y := ⟨y, s U ∪ s W⟩
    exact disjoint_left.mp (hd U.property W.property (Subtype.val_injective.ne h))
      (hs U (show p ∈ cone (s U) (V U) from ⟨Finset.subset_union_left, hy⟩))
      (hs W ⟨Finset.subset_union_right, he ▸ hy⟩)
  exact countable_coe_iff.mp (countable_univ_iff.mp
    ((hc.preimage hi).mono fun U _ ↦ hv U))

/-- The labelled space over the nowhere dense refinement of the rationals. -/
abbrev Space := Point (NowhereDenseRefinement ℚ)

namespace Space

private abbrev Ground := NowhereDenseRefinement ℚ

private theorem crowded : ¬ HasIsolatedPoint Ground := by
  rw [NowhereDenseRefinement.hasIsolated_iff]
  exact fun ⟨x, hx⟩ ↦ not_isOpen_singleton x hx

private instance : T2Space Ground := NowhereDenseRefinement.t2_iff.mpr inferInstance

private instance : CountablePiWeight Ground :=
  NowhereDenseRefinement.countablePiWeight_iff.mpr CountablePiWeight.of_second

private instance : Nonempty Ground := ⟨NowhereDenseRefinement.forget.symm 0⟩

instance : Nontrivial Space := by
  let y := Classical.arbitrary Ground
  exact ⟨⟨⟨y, ∅⟩, ⟨y, {0}⟩, fun h ↦
    (Finset.singleton_nonempty (0 : ℝ)).ne_empty (congrArg Point.label h).symm⟩⟩

instance : T1Space Space := inferInstanceAs (T1Space (Point Ground))

/-- The fibres form a countable closed discrete cover. -/
theorem sigmaClosedDiscrete : SigmaClosedDiscreteSpace Space := by
  have : Countable Ground := NowhereDenseRefinement.countable_iff.mpr inferInstance
  exact LabelledCones.sigmaClosedDiscrete

/-- Compact subsets are finite. -/
theorem anticompact : AnticompactSpace Space := by
  have : AnticompactSpace Ground := NowhereDenseRefinement.nodec.anticompact crowded
  exact LabelledCones.anticompact

/-- Every point has countable π-character. -/
theorem countablePiCharacter : CountablePiCharacter Space :=
  LabelledCones.countablePiCharacter crowded

/-- The countable chain condition holds. -/
theorem ccc : HasCountableChainCondition Space := LabelledCones.ccc crowded

/-- There are no separable neighbourhoods. -/
theorem not_locallySeparable : ¬ LocallySeparableSpace Space :=
  LabelledCones.not_locallySeparable crowded

end Space

end TopologyByExample.LabelledCones
