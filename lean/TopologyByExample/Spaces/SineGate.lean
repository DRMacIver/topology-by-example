/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.SineResolutionSelectedSets
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.DispersionSubspaceDimension
import TopologyByExample.Theorems.PolishSpacesAtlasBase

/-!
# A sine resolution of the zero endpoint

Resolve only zero in the unit interval, then recursively resolve the rational heights
on the inserted intervals. The inverse limit is compact and metrizable, and projects
onto the interval. Every selected point projects to a selected point, so any thread
through an unselected point is uniquely determined. In particular all fibres over
nonzero base points are singletons.

A path component projecting to a selected point at some stage can only project to
that one point there, by the sine-curve obstruction at the next stage. For a point
over zero, the component therefore projects to a singleton at stage zero. Inductively
the next projection lies in one vertical fibre. If nondegenerate, it contains a rational
height by connectedness, so the same obstruction forces it to be a singleton after all.

For dimension, cut each interval by countably many dense heights avoiding selected
points. These cuts and the lifts of all earlier cuts form countable dispersion sets at
each stage, since any connected set avoiding them projects to a point and therefore
lies in a single fibre. Each cut lifts to a unique thread. The union of the lifted cuts
is a countable dispersion set of the limit, giving small inductive dimension at most one.

The construction adapts the arcless continuum of `SineInsertionConstruction`. The
dispersion argument adapts `SpaceProperties.ArclessDispersion`, written by Codex
(OpenAI's AI model) and Claude (Anthropic's AI model) under the direction of Lucas Wiman.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SineGate

open SineInsertion SequentialInverseLimit

/-- A compact metric stage with the points to resolve marked. -/
structure Stage where
  /-- The space at this stage. -/
  carrier : Type
  /-- Its compatible metric. -/
  [metric : MetricSpace carrier]
  /-- Compactness at each stage. -/
  [compact : CompactSpace carrier]
  /-- Each stage is connected and nonempty. -/
  [connected : ConnectedSpace carrier]
  /-- The points to resolve. -/
  selected : Set carrier
  /-- Countability keeps the next stage metrizable. -/
  countable : selected.Countable

attribute [instance] Stage.metric Stage.compact Stage.connected

/-- Resolve each marked point and mark the rational heights of the new intervals. -/
def nextStage (A : Stage) : Stage := by
  let : Countable A.selected := A.countable.to_subtype
  let : MetricSpace (Simultaneous A.selected) := metrizableSpaceMetric (Simultaneous A.selected)
  exact {
    carrier := Simultaneous A.selected
    selected := nextSelected A.selected
    countable := countable_nextSelected A.selected }

/-- Begin with the interval marked only at zero. -/
def stage : ℕ → Stage
  | 0 => { carrier := unitInterval, selected := {0}, countable := countable_singleton 0 }
  | n + 1 => nextStage (stage n)

/-- Forget the heights inserted at the last step. -/
def bonding (n : ℕ) : C((stage (n + 1)).carrier, (stage n).carrier) :=
  simultaneousProjection (stage n).selected

/-- The inverse limit of the successive resolutions of the zero fibre. -/
abbrev Space := Limit (X := fun n ↦ (stage n).carrier) bonding

instance compactSpace : CompactSpace Space := inferInstanceAs
  (CompactSpace (Limit (X := fun n ↦ (stage n).carrier) bonding))

instance metrizableSpace : MetrizableSpace Space := inferInstanceAs
  (MetrizableSpace (Limit (X := fun n ↦ (stage n).carrier) bonding))

/-- The coordinate projection to a stage. -/
abbrev coord (n : ℕ) : C(Space, (stage n).carrier) :=
  SequentialInverseLimit.projection (X := fun n ↦ (stage n).carrier) bonding n

/-- The projection onto the original interval. -/
def base : C(Space, unitInterval) := coord 0

/-- Every point of the original interval has a lift. -/
theorem onto : Function.Surjective base :=
  SequentialInverseLimit.surjective_projection (X := fun n ↦ (stage n).carrier) bonding
    (fun n ↦ surjective_simultaneousProjection (stage n).selected) 0

private theorem unique_off_selected {X : Type*} [MetricSpace X] {D : Set X}
    {x y : Simultaneous D} (hx : simultaneousProjection D x ∉ D)
    (he : simultaneousProjection D x = simultaneousProjection D y) : x = y := by
  have hsub : (simultaneousProjection D ⁻¹' {simultaneousProjection D x}).Subsingleton := by
    rw [simultaneousFiber_eq_singleton D hx]
    exact subsingleton_singleton
  exact hsub (show x ∈ simultaneousProjection D ⁻¹' {simultaneousProjection D x} from rfl)
    (show y ∈ simultaneousProjection D ⁻¹' {simultaneousProjection D x} from he.symm)

private theorem selected_projects (n : ℕ) {x : (stage (n + 1)).carrier}
    (hx : x ∈ (stage (n + 1)).selected) : bonding n x ∈ (stage n).selected := by
  obtain ⟨d, t, _, rfl⟩ := mem_iUnion.mp hx
  exact d.property

private theorem unique_thread {x y : Space} {n : ℕ} (hx : x.val n ∉ (stage n).selected)
    (he : x.val n = y.val n) : x = y := by
  have hup (m : ℕ) (hm : n ≤ m) : x.val m ∉ (stage m).selected ∧ x.val m = y.val m := by
    induction m, hm using Nat.le_induction with
    | base => exact ⟨hx, he⟩
    | succ m _ ih =>
      refine ⟨fun h ↦ ih.1 (x.property m ▸ selected_projects m h), ?_⟩
      apply unique_off_selected (D := (stage m).selected)
      · exact fun h ↦ ih.1 (x.property m ▸ h)
      · exact (x.property m).trans (ih.2.trans (y.property m).symm)
  have hdown (i k : ℕ) (h : x.val (i + k) = y.val (i + k)) : x.val i = y.val i := by
    induction k with
    | zero => exact h
    | succ k ih =>
      exact ih <| (x.property (i + k)).symm.trans
        ((congrArg (bonding (i + k)) h).trans (y.property (i + k)))
  apply Subtype.ext
  funext i
  rcases le_total n i with hi | hi
  · exact (hup i hi).2
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hi
    exact hdown i k he

/-- Fibres over points other than zero are singletons. -/
theorem unique {x y : Space} (hx : base x ≠ 0) (he : base x = base y) : x = y :=
  unique_thread (n := 0) hx he

private theorem vertical_hits {X : Type*} [MetricSpace X] (D : Set X)
    {S : Set (Simultaneous D)} (hc : IsPreconnected S) (hn : ¬S.Subsingleton)
    (hv : (simultaneousProjection D '' S).Subsingleton) : (S ∩ nextSelected D).Nonempty := by
  obtain ⟨a, ha, b, hb, hab⟩ := Set.not_subsingleton_iff.mp hn
  let x := simultaneousProjection D a
  have hsame (z : Simultaneous D) (hz : z ∈ S) : simultaneousProjection D z = x :=
    hv (mem_image_of_mem _ hz) (mem_image_of_mem _ ha)
  have hx : x ∈ D := by
    by_contra hx
    exact hab (unique_off_selected hx (hsame b hb).symm)
  let d : D := ⟨x, hx⟩
  let H : Simultaneous D → ℝ := fun z ↦ (z.val.2 d).val
  have hH : Continuous H := continuous_subtypeVal.comp ((continuous_apply d).comp
    (continuous_snd.comp continuous_subtypeVal))
  have hne : H a ≠ H b := fun he ↦ hab
    (eq_of_selected_projection D (hsame a ha) (hsame b hb) he)
  have hrat {u v : Simultaneous D} (hu : u ∈ S) (hv : v ∈ S) (hlt : H u < H v) :
      ∃ z ∈ S, ∃ q : ℚ, H z = q := by
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
    obtain ⟨z, hz, he⟩ := (hc.image H hH.continuousOn).Icc_subset
      (mem_image_of_mem H hu) (mem_image_of_mem H hv) ⟨hq1.le, hq2.le⟩
    exact ⟨z, hz, q, he⟩
  obtain ⟨z, hz, q, hq⟩ := (lt_or_gt_of_ne hne).elim (hrat ha hb) (hrat hb ha)
  have he : simultaneousFiberEmbedding D d (z.val.2 d) = z := by
    apply eq_of_selected_projection D (d := d)
      (z := simultaneousFiberEmbedding D d (z.val.2 d)) rfl (hsame z hz)
    simp only [simultaneousFiberEmbedding, ContinuousMap.coe_mk, Function.update_self]
  exact ⟨z, hz, mem_iUnion.mpr ⟨d, z.val.2 d, ⟨q, hq.symm⟩, he⟩⟩

private theorem fixed_coord {x y : Space} (n : ℕ) (h : Joined x y)
    (hx : x.val n ∈ (stage n).selected) : x.val n = y.val n := by
  let d : (stage n).selected := ⟨x.val n, hx⟩
  have hj := (h.map (coord (n + 1)).continuous).map
    (singleCoordinate (stage n).selected d).continuous
  have he : bonding n (y.val (n + 1)) = x.val n := projection_eq_of_joined d.val hj (x.property n)
  exact he.symm.trans (y.property n)

private theorem singleton_image {x : Space} (hx : base x = 0) (n : ℕ) :
    (coord n '' pathComponent x).Subsingleton := by
  induction n with
  | zero =>
    rintro _ ⟨z, hz, rfl⟩ _ ⟨w, hw, rfl⟩
    exact (fixed_coord 0 hz hx).symm.trans (fixed_coord 0 hw hx)
  | succ n ih =>
    by_contra hn
    have hv : (bonding n '' (coord (n + 1) '' pathComponent x)).Subsingleton := by
      rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩ _ ⟨_, ⟨w, hw, rfl⟩, rfl⟩
      exact (z.property n).trans ((ih (mem_image_of_mem _ hz) (mem_image_of_mem _ hw)).trans
        (w.property n).symm)
    have hc : IsPreconnected (coord (n + 1) '' pathComponent x) :=
      isPathConnected_pathComponent.isConnected.isPreconnected.image _
        (coord (n + 1)).continuous.continuousOn
    obtain ⟨_, ⟨z, hz, rfl⟩, hsel⟩ := vertical_hits (stage n).selected hc hn hv
    apply hn
    rintro _ ⟨u, hu, rfl⟩ _ ⟨v, hv, rfl⟩
    have hj : Joined z x := (show Joined x z from hz).symm
    exact (fixed_coord (n + 1) (hj.trans hu) hsel).symm.trans
      (fixed_coord (n + 1) (hj.trans hv) hsel)

/-- A path starting over zero must stay at its starting point. -/
theorem stays {x y : Space} (h : Joined x y) (hx : base x = 0) : x = y := by
  apply Subtype.ext
  funext n
  exact singleton_image hx n ⟨x, Joined.refl x, rfl⟩ ⟨y, h, rfl⟩

private theorem real_cuts {X : Type*} [TopologicalSpace X] (F : Set X) (f : C(X, ℝ))
    (hi : InjOn f F) {A : Set X} (hA : A.Countable) :
    ∃ B : Set X, B.Countable ∧ B ⊆ Aᶜ ∧ IsTotallyDisconnected (F \ B) := by
  obtain ⟨T, hT, hTc, hTd⟩ :=
    ((hA.image f).dense_compl ℝ).exists_countable_dense_subset
  refine ⟨F ∩ f ⁻¹' T, ?_, ?_, ?_⟩
  · exact (show MapsTo f (F ∩ f ⁻¹' T) T from fun _ h ↦ h.2).countable_of_injOn
      (hi.mono inter_subset_left) hTc
  · exact fun x hx ha ↦ hT hx.2 (mem_image_of_mem f ha)
  · intro S hS hc x hx y hy
    have hno {a b : X} (ha : a ∈ S) (hb : b ∈ S) (hlt : f a < f b) : False := by
      obtain ⟨r, hr, har, hrb⟩ := hTd.exists_between hlt
      obtain ⟨z, hz, rfl⟩ := (hc.image f f.continuous.continuousOn).Icc_subset
        (mem_image_of_mem f ha) (mem_image_of_mem f hb) ⟨har.le, hrb.le⟩
      exact (hS hz).2 ⟨(hS hz).1, hr⟩
    exact hi (hS hx).1 (hS hy).1 <| le_antisymm
      (le_of_not_gt (hno hy hx)) (le_of_not_gt (hno hx hy))

private theorem stage_cuts (n : ℕ) :
    ∃ B : Set (stage n).carrier, B.Countable ∧ B ⊆ (stage n).selectedᶜ ∧
      IsTotallyDisconnected Bᶜ := by
  induction n with
  | zero =>
    obtain ⟨B, hBc, hB, hTd⟩ := real_cuts (X := unitInterval) univ
      ⟨Subtype.val, continuous_subtypeVal⟩ Subtype.val_injective.injOn (stage 0).countable
    refine ⟨B, hBc, hB, ?_⟩
    change IsTotallyDisconnected ((B : Set unitInterval)ᶜ)
    rw [Set.compl_eq_univ_sdiff]
    exact hTd
  | succ n ih =>
    obtain ⟨B, hBc, hB, hTd⟩ := ih
    let D := (stage n).selected
    let : Countable D := (stage n).countable.to_subtype
    let F (d : D) : Set (stage (n + 1)).carrier := bonding n ⁻¹' {d.val}
    let H (d : D) : C((stage (n + 1)).carrier, ℝ) :=
      ⟨fun z ↦ (z.val.2 d).val, continuous_subtypeVal.comp ((continuous_apply d).comp
        (continuous_snd.comp continuous_subtypeVal))⟩
    have hinj (d : D) : InjOn (H d) (F d) :=
      fun _ ha _ hb ↦ eq_of_selected_projection D ha hb
    choose E hEc hE hEt using fun d ↦ real_cuts (F d) (H d) (hinj d) (stage (n + 1)).countable
    let T := bonding n ⁻¹' B ∪ ⋃ d, E d
    refine ⟨T, ?_, ?_, ?_⟩
    · exact (hBc.preimage_of_injOn fun _ ha _ _ he ↦ unique_off_selected (hB ha) he).union
        (countable_iUnion hEc)
    · rintro z (hz | hz) hs
      · exact hB hz (selected_projects n hs)
      · obtain ⟨d, hd⟩ := mem_iUnion.mp hz
        exact hE d hd hs
    · intro S hS hc x hx y hy
      have hsingle := hTd (bonding n '' S)
        (show bonding n '' S ⊆ Bᶜ by
          rintro _ ⟨z, hz, rfl⟩ h
          exact hS hz (Or.inl h))
        (hc.image _ (bonding n).continuous.continuousOn)
      have hsame {z} (hz : z ∈ S) : bonding n z = bonding n x :=
        hsingle (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
      by_cases hsel : bonding n x ∈ D
      · let d : D := ⟨_, hsel⟩
        exact hEt d S (fun z hz ↦ ⟨hsame hz, fun he ↦
          hS hz (Or.inr (mem_iUnion.mpr ⟨d, he⟩))⟩) hc hx hy
      · exact unique_off_selected hsel (hsame hy).symm

/-- The union of the lifted cuts at all stages is a countable dispersion set. -/
theorem dispersion : HasCountableDispersionSet Space := by
  choose B hBc hB hTd using stage_cuts
  refine ⟨⋃ n, coord n ⁻¹' B n, countable_iUnion fun n ↦
    (hBc n).preimage_of_injOn (fun _ ha _ _ he ↦ unique_thread (hB n ha) he), ?_⟩
  intro S hS hc x hx y hy
  apply Subtype.ext
  funext n
  apply hTd n (coord n '' S) _ (hc.image _ (coord n).continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  rintro _ ⟨z, hz, rfl⟩ h
  exact hS hz (mem_iUnion.mpr ⟨n, h⟩)

/-- The resolved interval is a union of countably many zero-dimensional subspaces. -/
theorem countableDimensional : CountableDimensionalSpace Space := by
  let : MetricSpace Space := metrizableSpaceMetric Space
  have : HasCountableDispersionSet Space := dispersion
  have : HasSmallInductiveDimensionLE Space 1 :=
    PolishSpaces.smallInductiveDimensionLE_one_of_sigmaCompact_dispersion Space
  obtain ⟨A, B, hcov, hA, hB⟩ :=
    PolishSpaces.exists_two_zeroDimensional_cover_of_ind_le_one (X := Space)
  refine ⟨fun n ↦ if n = 0 then A else B, eq_univ_of_forall ?_, ?_⟩
  · intro x
    rcases hcov.symm.subset (mem_univ x) with hx | hx
    · exact mem_iUnion.mpr ⟨0, by simpa using hx⟩
    · exact mem_iUnion.mpr ⟨1, by simpa using hx⟩
  · rintro (_ | n)
    · exact hA
    · exact hB

end TopologyByExample.SineGate
