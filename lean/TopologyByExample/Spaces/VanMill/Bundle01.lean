/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Data.ZMod.Basic
import Mathlib.MeasureTheory.Function.LpSpace.Complete
import Mathlib.MeasureTheory.Function.LpSpace.Indicator
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.SeparableMeasure
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Algebra.ContinuousMonoidHom
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Homotopy.Path
import Mathlib.Topology.MetricSpace.CantorScheme
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Metrizable.Real
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Spaces.VanMill.Bundle01`

Consolidated from 17 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.VanMill.Ambient
section _Consolidated_001

/-!
# The ambient Boolean group for van Mill's example

We realise the measure algebra of the unit interval as the additive group of integrable
functions taking values in the two-element group. Cutting off a function at a variable
endpoint gives a path from zero which stays within the original norm bound. In particular
every open ball is path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open MeasureTheory Filter Set Topology
open scoped ENNReal unitInterval

noncomputable section

namespace TopologyByExample.VanMill

private abbrev μ : Measure ℝ := volume.restrict (Ioc 0 1)

variable {E : Type} [NormedAddCommGroup E]

private def cut (f : Lp E 1 μ) (t : ℝ) : Lp E 1 μ :=
  ((Lp.memLp f).indicator (measurableSet_Iic (a := t)).nullMeasurableSet).toLp _

private theorem continuous_cut (f : Lp E 1 μ) : Continuous (cut f) := by
  let g := fun t : ℝ ↦ (Iic t).indicator (⇑f)
  have hg : ∀ t, MemLp (g t) 1 μ :=
    fun _ ↦ (Lp.memLp f).indicator measurableSet_Iic.nullMeasurableSet
  refine continuous_iff_continuousAt.mpr fun t ↦ ?_
  rw [ContinuousAt, tendsto_iff_edist_tendsto_0]
  have hm (s : ℝ) := ((hg s).sub (hg t)).aestronglyMeasurable
  have he (s : ℝ) : edist (cut f s) (cut f t) = ∫⁻ x, ‖(g s - g t) x‖ₑ ∂μ :=
    (Lp.edist_toLp_toLp _ _ (hg s) (hg t)).trans (eLpNorm_one_eq_lintegral_eNorm (hm s))
  simp_rw [he]
  have hz : (0 : ℝ≥0∞) = ∫⁻ _ : ℝ, (0 : ℝ≥0∞) ∂μ := by simp
  rw [hz]
  refine tendsto_lintegral_filter_of_dominated_convergence'
    (fun x ↦ ‖f x‖ₑ) (Eventually.of_forall fun s ↦ (hm s).eNorm) ?_ ?_ ?_
  · refine Eventually.of_forall fun s ↦ Eventually.of_forall fun x ↦ ?_
    by_cases hs : x ∈ Iic s <;> by_cases ht : x ∈ Iic t <;> simp [g, hs, ht]
  · rw [← eLpNorm_one_eq_lintegral_eNorm (Lp.memLp f).aestronglyMeasurable]
    exact (Lp.memLp f).eLpNorm_ne_top
  · have hne : ∀ᵐ x ∂μ, x ≠ t := by rw [ae_iff]; simp
    filter_upwards [hne] with x hx
    apply tendsto_const_nhds.congr'
    rcases hx.lt_or_gt with h | h
    · filter_upwards [lt_mem_nhds h] with s hs
      simp [g, h.le, hs.le]
    · filter_upwards [gt_mem_nhds h] with s hs
      simp [g, not_le.mpr h, not_le.mpr hs]

private theorem cut_zero (f : Lp E 1 μ) : cut f 0 = 0 := by
  apply Lp.ext
  refine (MemLp.coeFn_toLp _).trans (EventuallyEq.trans ?_ (Lp.coeFn_zero _ _ _).symm)
  filter_upwards [ae_restrict_mem (measurableSet_Ioc (a := (0 : ℝ)) (b := 1))] with x hx
  exact indicator_of_notMem (not_le.mpr hx.1 : x ∉ Iic (0 : ℝ)) _

private theorem cut_one (f : Lp E 1 μ) : cut f 1 = f := by
  apply Lp.ext
  refine (MemLp.coeFn_toLp _).trans ?_
  filter_upwards [ae_restrict_mem (measurableSet_Ioc (a := (0 : ℝ)) (b := 1))] with x hx
  exact indicator_of_mem (hx.2 : x ∈ Iic (1 : ℝ)) _

private def segment (x y : Lp E 1 μ) : Path x y where
  toFun t := cut (y - x) t + x
  continuous_toFun := ((continuous_cut _).comp continuous_subtypeVal).add continuous_const
  source' := by change cut (y - x) 0 + x = x; rw [cut_zero, zero_add]
  target' := by change cut (y - x) 1 + x = y; rw [cut_one, sub_add_cancel]

private theorem segment_dist_le (x y : Lp E 1 μ) (t : I) :
    dist (segment x y t) x ≤ dist y x := by
  change dist (cut (y - x) t + x) x ≤ _
  rw [dist_eq_norm, add_sub_cancel_right, dist_eq_norm, cut, Lp.norm_toLp, Lp.norm_def]
  exact ENNReal.toReal_mono (Lp.memLp _).eLpNorm_ne_top
    (eLpNorm_indicator_le _ measurableSet_Iic.nullMeasurableSet)

private def bitNorm : AddGroupNorm (ZMod 2) where
  toFun x := if x = 0 then 0 else 1
  map_zero' := by simp
  add_le' x y := by
    by_cases hx : x = 0
    · simp [hx]
    by_cases hy : y = 0
    · simp [hy]
    simp only [ite_eq_right hx, ite_eq_right hy]
    split <;> norm_num
  neg' x := by simp
  eq_zero_of_map_eq_zero' x := by simp

/-- A nontrivial Polish Boolean group with paths globally and locally. -/
public theorem exists_ambient :
    ∃ (G : Type) (_ : AddCommGroup G) (_ : TopologicalSpace G),
      IsTopologicalAddGroup G ∧ PolishSpace G ∧ Nontrivial G ∧ PathConnectedSpace G ∧
      LocallyPathConnectedSpace G ∧ ∀ x : G, x + x = 0 := by
  let := bitNorm.toNormedAddCommGroup
  let G := Lp (ZMod 2) 1 μ
  have : Fact ((1 : ℝ≥0∞) ≠ ∞) := ⟨ENNReal.one_ne_top⟩
  refine ⟨G, inferInstance, inferInstance, inferInstance, inferInstance, ?_,
    ⟨inferInstance, fun x y ↦ ⟨segment x y⟩⟩, ?_, ?_⟩
  · refine ⟨Lp.const 1 μ (1 : ZMod 2), 0, ?_⟩
    intro h
    have hnorm := Lp.norm_const' (μ := μ) (1 : ZMod 2) (p := 1) one_ne_zero ENNReal.one_ne_top
    simp [h, μ, Measure.real] at hnorm
    exact one_ne_zero (norm_eq_zero.mp hnorm.symm)
  · refine LocallyPathConnectedSpace.of_bases (fun x ↦ Metric.nhds_basis_ball (x := x))
      fun x _ hr ↦ ⟨x, Metric.mem_ball_self hr, fun y hy ↦ ⟨segment x y, fun t ↦ ?_⟩⟩
    exact Metric.mem_ball.mpr ((segment_dist_le x y t).trans_lt (Metric.mem_ball.mp hy))
  · intro f
    apply Lp.ext
    refine (Lp.coeFn_add f f).trans (EventuallyEq.trans ?_ (Lp.coeFn_zero _ _ _).symm)
    have h : ∀ z : ZMod 2, z + z = 0 := by decide
    exact Eventually.of_forall fun x ↦ h (f x)

end TopologyByExample.VanMill

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.VanMill.Baire
section _Consolidated_002

/-!
# The Baire property of van Mill's subgroup

A set meeting every uncountable closed set in a perfect Polish space meets every
uncountable Gδ set, since such a set contains a compact copy of Cantor space. In
particular it intersects every dense Gδ set densely, which makes it a Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Filter Set Topology Cardinal

namespace TopologyByExample.VanMill

variable {X : Type} [TopologicalSpace X] [PolishSpace X] {S : Set X}
  (h : ∀ K : Set X, IsClosed K → ¬ K.Countable → (K ∩ S).Nonempty)

private theorem residual_compl_countable [PerfectSpace X] {A : Set X} (hA : A.Countable) :
    Aᶜ ∈ residual X := by
  have : Countable A := hA.to_subtype
  have hr : (⋂ x : A, {x.val}ᶜ) ∈ residual X :=
    countable_iInter_mem.mpr fun x ↦
      residual_of_dense_open isOpen_compl_singleton (dense_compl_singleton x.val)
  exact mem_of_superset hr fun x hx hxA ↦ mem_iInter.mp hx ⟨x, hxA⟩ rfl

/-- Removing countably many points from a square leaves a dense path-connected grid.
Use every row and column that misses the deleted points. -/
public theorem dense_grid [Nontrivial X] [PathConnectedSpace X]
    (K : Set (X × X)) (hK : K.Countable) :
    ∃ D : Set (X × X), Dense D ∧ IsPathConnected D ∧ Disjoint D K := by
  let A := (Prod.fst '' K)ᶜ
  let B := (Prod.snd '' K)ᶜ
  have ha : Dense A := dense_of_mem_residual (residual_compl_countable (hK.image Prod.fst))
  have hb : Dense B := dense_of_mem_residual (residual_compl_countable (hK.image Prod.snd))
  obtain ⟨a, ha'⟩ := ha.nonempty
  obtain ⟨b, hb'⟩ := hb.nonempty
  refine ⟨A ×ˢ Set.univ ∪ Set.univ ×ˢ B,
    (ha.prod dense_univ).mono subset_union_left, ?_, ?_⟩
  · refine ⟨(a, b), Or.inl ⟨ha', trivial⟩, ?_⟩
    rintro ⟨x, y⟩ hxy
    have hx := joinedIn_univ.mpr (PathConnectedSpace.joined a x)
    have hy := joinedIn_univ.mpr (PathConnectedSpace.joined b y)
    rcases hxy with h | h
    · exact ((hx.prod (JoinedIn.refl hb')).mono subset_union_right).trans
        (((JoinedIn.refl h.1).prod hy).mono subset_union_left)
    · exact (((JoinedIn.refl ha').prod hy).mono subset_union_left).trans
        ((hx.prod (JoinedIn.refl h.2)).mono subset_union_right)
  · apply disjoint_left.mpr
    rintro p (hp | hp) h
    · exact hp.1 ⟨p, h, rfl⟩
    · exact hp.2 ⟨p, h, rfl⟩

include h

/-- Meeting all uncountable closed sets suffices to meet all uncountable Gδ sets. -/
public theorem meets_gdelta_of_meets_closed {A : Set X} (hA : IsGδ A) (hc : ¬ A.Countable) :
    (A ∩ S).Nonempty := by
  have := hA.polishSpace
  have hu : ¬ (univ : Set A).Countable :=
    fun h' ↦ hc (countable_coe_iff.mp (countable_univ_iff.mp h'))
  obtain ⟨f, _, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hu
  have hi' := Subtype.val_injective.comp hi
  have hr : ¬ (range (Subtype.val ∘ f)).Countable := by
    intro hcount
    have hcard : #(ℕ → Bool) = 𝔠 := by simp [Cardinal.mk_pi, Cardinal.two_power_aleph0]
    have : Countable (ℕ → Bool) := by
      apply countable_univ_iff.mp
      apply (hcount.preimage hi').mono
      intro x _
      exact ⟨x, rfl⟩
    have hle := Cardinal.mk_le_aleph0 (α := ℕ → Bool)
    rw [hcard] at hle
    exact aleph0_lt_continuum.not_ge hle
  obtain ⟨_, ⟨t, rfl⟩, ht⟩ := h _ (isCompact_range (continuous_subtypeVal.comp hf)).isClosed hr
  exact ⟨_, (f t).property, ht⟩

variable [PerfectSpace X]

/-- Every dense Gδ set intersects the subgroup densely in the ambient space. -/
public theorem dense_inter_of_meets_closed {D : Set X} (hD : IsGδ D) (hd : Dense D) :
    Dense (D ∩ S) := by
  apply dense_iff_inter_open.mpr
  intro U ho hu
  rw [← inter_assoc]
  apply meets_gdelta_of_meets_closed h (ho.isGδ.inter hD)
  intro hc
  have hr := residual_compl_countable hc
  obtain ⟨x, hx, hxD, hx'⟩ := (dense_of_mem_residual
    (inter_mem (residual_of_dense_Gδ hD hd) hr)).inter_open_nonempty U ho hu
  exact hx' ⟨hx, hxD⟩

/-- A subset of a perfect Polish space meeting every uncountable closed set is Baire. -/
public theorem baireSpace_of_meets_closed : BaireSpace S := by
  have hd : Dense S := by
    simpa using dense_inter_of_meets_closed h isOpen_univ.isGδ dense_univ
  constructor
  intro f ho hf
  choose g hgo hgd hg using fun n ↦ exists_open_dense_of_open_dense_subtype hd (ho n) (hf n)
  have hi := dense_inter_of_meets_closed h (IsGδ.iInter_of_isOpen hgo)
    (dense_iInter_of_isOpen hgo hgd)
  apply Subtype.dense_iff.mpr
  have he : Subtype.val '' (⋂ n, f n) = (⋂ n, g n) ∩ S := by
    simp_rw [← hg, ← preimage_iInter, image_preimage_eq_inter_range, Subtype.range_val]
  rw [he]
  exact fun x _ ↦ hi x

/-- Every open subspace also has the Baire property. -/
public theorem baireSpace_open_of_meets_closed {U : Set S} (ho : IsOpen U) :
    BaireSpace U := by
  have := baireSpace_of_meets_closed h
  exact ho.baireSpace

end TopologyByExample.VanMill

end _Consolidated_002

-- Source: TopologyByExample.Spaces.VanMill.CH
section _Consolidated_003

/-!
# Van Mill's constant-or-translation dichotomy

The topological step in van Mill's Theorem 4.1 only needs a countable set of candidate
values and displacements. Take ambient closures of the corresponding pieces. Away
from a countable exceptional set these closed sets are disjoint and cover. Along any
path avoiding the exceptional set, Sierpiński's theorem forces a single choice. One
dense path connected subset suffices to determine the map everywhere on its domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Function

namespace TopologyByExample.VanMill

variable {G : Type} [TopologicalSpace G] {ι : Type} [Countable ι]

/-- A countable closed cover with countably many exceptions and overlaps contains
the whole space as one of its members if every cocountable set contains a dense
path connected subset. -/
theorem exists_univ_of_countable_overlaps
    (hpath : ∀ K : Set G, K.Countable → ∃ D : Set G, Dense D ∧ IsPathConnected D ∧ Disjoint D K)
    (F : ι → Set G) (hF : ∀ i, IsClosed (F i)) (hmiss : (⋃ i, F i)ᶜ.Countable)
    (hover : ∀ i j, i ≠ j → (F i ∩ F j).Countable) : ∃ i, F i = univ := by
  let K := (⋃ i, F i)ᶜ ∪ ⋃ i, ⋃ j, ⋃ (_ : i ≠ j), F i ∩ F j
  have hk : K.Countable := hmiss.union (countable_iUnion fun i ↦ countable_iUnion fun j ↦
    countable_iUnion fun h ↦ hover i j h)
  obtain ⟨D, hd, ⟨x, hx, hxD⟩, hdK⟩ := hpath K hk
  have hcov : D ⊆ ⋃ i, F i := fun y hy ↦ by
    by_contra hn
    exact disjoint_left.mp hdK hy (Or.inl hn)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  refine ⟨i, eq_univ_of_forall fun y ↦ closure_minimal ?_ (hF i) (hd y)⟩
  intro z hz
  obtain ⟨γ, hγ⟩ := hxD hz
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov hz)
  have hpair : Pairwise (Disjoint on fun k ↦ γ ⁻¹' F k) := by
    intro a b hab
    apply disjoint_left.mpr
    intro t ha hb
    exact disjoint_left.mp hdK (hγ t) (Or.inr (mem_iUnion.mpr ⟨a, mem_iUnion.mpr
      ⟨b, mem_iUnion.mpr ⟨hab, ha, hb⟩⟩⟩))
  have hfull : ⋃ k, γ ⁻¹' F k = univ := by
    rw [← preimage_iUnion]
    exact eq_univ_of_forall fun t ↦ hcov (hγ t)
  have he : i = j := PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ
    (F := fun k ↦ γ ⁻¹' F k) (fun k ↦ (hF k).preimage γ.continuous) hpair hfull
    ⟨0, by simpa using hi⟩ ⟨1, by simpa using hj⟩
  exact he.symm ▸ hj

variable [PolishSpace G] [AddCommGroup G] [IsTopologicalAddGroup G]
  (H : AddSubgroup G)
  (hhit : ∀ K : Set G, IsGδ K → ¬K.Countable → (K ∩ (H : Set G)).Nonempty)
  (hpath : ∀ K : Set G, K.Countable → ∃ D : Set G, Dense D ∧ IsPathConnected D ∧ Disjoint D K)

include hhit hpath

omit [IsTopologicalAddGroup G] in
/-- A continuous selection from a countable family of maps with countable pairwise
coincidence sets agrees with a single member, even after countably many deletions. -/
theorem single_selection (A : Set H) (hA : A.Countable) (f : H → H) (hf : ContinuousOn f Aᶜ)
    (p : ι → H → H) (hp : ∀ i, Continuous (p i))
    (he : ∀ i j, i ≠ j → {x | p i x = p j x}.Countable)
    (hc : ∀ x ∈ Aᶜ, ∃ i, f x = p i x) : ∃ i, ∀ x ∈ Aᶜ, f x = p i x := by
  let v : H → G := Subtype.val
  let E (i : ι) := {x ∈ Aᶜ | f x = p i x}
  let F (i : ι) := closure (v '' E i)
  have hd (i : ι) {x : H} (hx : x ∈ Aᶜ) (hi : v x ∈ F i) : f x = p i x := by
    have hx' : x ∈ closure (E i) := by
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
      exact hi
    have heq : EqOn f (p i) (E i) := fun _ h ↦ h.2
    exact heq.of_subset_closure (t := closure (E i) ∩ Aᶜ) (hf.mono inter_subset_right)
      (hp i).continuousOn (fun _ h ↦ ⟨subset_closure h, h.1⟩) inter_subset_left ⟨hx', hx⟩
  have hsmall (K : Set G) (hK : IsGδ K) (B : Set H) (hb : B.Countable)
      (hsub : ∀ x : H, v x ∈ K → x ∈ B) : K.Countable := by
    refine Countable.of_sdiff (t := v '' B) ?_ (hb.image _)
    by_contra hu
    obtain ⟨x, ⟨hx, hn⟩, hxH⟩ := hhit _ (hK.inter (hb.image v).isGδ_compl) hu
    exact hn ⟨⟨x, hxH⟩, hsub _ hx, rfl⟩
  have hmiss : (⋃ i, F i)ᶜ.Countable := by
    refine hsmall _ ?_ A hA ?_
    · rw [compl_iUnion]
      exact IsGδ.iInter_of_isOpen fun i ↦ isClosed_closure.isOpen_compl
    · intro x hx
      by_contra hn
      obtain ⟨i, hi⟩ := hc x hn
      exact hx (mem_iUnion.mpr ⟨i, subset_closure ⟨x, ⟨hn, hi⟩, rfl⟩⟩)
  have hover (i j : ι) (hij : i ≠ j) : (F i ∩ F j).Countable := by
    refine hsmall _ (isClosed_closure.inter isClosed_closure).isGδ _ (hA.union (he i j hij)) ?_
    intro x hx
    by_cases ha : x ∈ A
    · exact Or.inl ha
    · exact Or.inr ((hd i ha hx.1).symm.trans (hd j ha hx.2))
  obtain ⟨i, hi⟩ := exists_univ_of_countable_overlaps hpath F
    (fun _ ↦ isClosed_closure) hmiss hover
  exact ⟨i, fun x hx ↦ hd i hx (hi.symm ▸ mem_univ (v x))⟩

/-- The topological step in van Mill's Theorem 4.1. Under CH every set of cardinality
less than the continuum is countable, so the diagonal construction supplies such an
`S` for each continuous self-map. -/
theorem constant_or_translation (bool : ∀ x : H, x + x = 0)
    (A : Set H) (hA : A.Countable) (f : H → H) (hf : ContinuousOn f Aᶜ)
    (S : Set H) (hS : S.Countable) (hc : ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S) :
    (∃ a : H, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a : H, ∀ x ∈ Aᶜ, f x = x + a := by
  have : Countable S := hS.to_subtype
  let p : S ⊕ S → H → H := Sum.elim (fun s _ ↦ s.val) (fun s x ↦ x + s.val)
  have hp : ∀ i, Continuous (p i) := by
    rintro (s | s)
    · exact continuous_const
    · exact continuous_id.add continuous_const
  have he : ∀ i j, i ≠ j → {x | p i x = p j x}.Countable := by
    rintro (s | s) (t | t) hn <;> apply Set.Subsingleton.countable <;> intro x hx y hy
    · exact (hn (congrArg Sum.inl (Subtype.ext hx))).elim
    · exact add_right_cancel (show x + t.val = y + t.val from Eq.trans (Eq.symm hx) hy)
    · exact add_right_cancel (show x + s.val = y + s.val from Eq.trans hx (Eq.symm hy))
    · exact (hn (congrArg Sum.inr (Subtype.ext (add_left_cancel hx)))).elim
  have hcov : ∀ x ∈ Aᶜ, ∃ i, f x = p i x := by
    intro x hx
    rcases hc x hx with hs | hs
    · exact ⟨Sum.inl ⟨_, hs⟩, rfl⟩
    · refine ⟨Sum.inr ⟨_, hs⟩, ?_⟩
      change f x = x + (f x + x)
      rw [add_comm (f x), ← add_assoc, bool, zero_add]
  obtain ⟨s | s, hs⟩ := single_selection H hhit hpath A hA f hf p hp he hcov
  · exact Or.inl ⟨s.val, hs⟩
  · exact Or.inr ⟨s.val, hs⟩

/-- Van Mill's Theorem 4.1 for a subgroup with the diagonal property, allowing
a countable exceptional set in the domain. -/
theorem constant_or_translation_of_ch (bool : ∀ x : H, x + x = 0)
    (hdiag : ∀ A : Set H, A.Countable → ∀ f : H → H, ContinuousOn f Aᶜ →
      ∃ S : Set H, Cardinal.mk S < Cardinal.continuum ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S)
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (A : Set H) (hA : A.Countable) (f : H → H) (hf : ContinuousOn f Aᶜ) :
    (∃ a : H, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a : H, ∀ x ∈ Aᶜ, f x = x + a := by
  obtain ⟨S, hs, hc⟩ := hdiag A hA f hf
  rw [hCH, Cardinal.lt_aleph_one_iff, Cardinal.le_aleph0_iff_set_countable] at hs
  exact constant_or_translation H hhit hpath bool A hA f hf S hs hc

end TopologyByExample.VanMill

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.VanMill.Connected
section _Consolidated_004

/-!
# Connected traces of large sets on open rectangles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

variable {X : Type} [TopologicalSpace X]

/-- A nondegenerate connected set in a metric space has size at least continuum. -/
theorem large_connected [MetrizableSpace X] {s : Set X} (hc : IsPreconnected s)
    {x y : X} (hx : x ∈ s) (hy : y ∈ s) (hne : x ≠ y) : 𝔠 ≤ #s := by
  let := metrizableSpaceMetric X
  have h := hc.intermediate_value hx hy (f := fun z ↦ dist z x)
    (continuous_id.dist continuous_const).continuousOn
  rw [dist_self] at h
  exact (mk_Icc_real (dist_pos.mpr hne.symm)).ge.trans
    ((mk_le_mk_of_subset h).trans mk_image_le)

/-- Every nonempty open set in a nontrivial connected metric space is large. -/
theorem large_open [MetrizableSpace X] [ConnectedSpace X] [Nontrivial X]
    {s : Set X} (ho : IsOpen s) (hn : s.Nonempty) : 𝔠 ≤ #s := by
  let := metrizableSpaceMetric X
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp ho x hx
  have h := isPreconnected_univ.intermediate_value (mem_univ x) (mem_univ y)
    (f := fun z ↦ dist z x) (continuous_id.dist continuous_const).continuousOn
  rw [dist_self] at h
  have hi : Icc 0 (min (r / 2) (dist y x)) ⊆ (fun z ↦ dist z x) '' s := by
    intro t ht
    obtain ⟨z, -, rfl⟩ := h ⟨ht.1, ht.2.trans (min_le_right _ _)⟩
    exact mem_image_of_mem _ (hs (lt_of_le_of_lt (ht.2.trans (min_le_left _ _)) (half_lt_self hr)))
  exact (mk_Icc_real (lt_min (half_pos hr) (dist_pos.mpr hy))).ge.trans
    ((mk_le_mk_of_subset hi).trans mk_image_le)

/-- Meeting every uncountable closed subset of the ambient space. -/
abbrev Hits (S : Set X) : Prop :=
  ∀ K : Set X, IsClosed K → ¬ K.Countable → (K ∩ S).Nonempty

/-- A relatively closed set missed in an open subspace is countable. -/
theorem Hits.small [PolishSpace X] {S : Set X} (hit : Hits S) {W U : Set X}
    (hw : IsOpen W) (hu : IsOpen U) (hs : W ∩ S ⊆ U) : (W \ U).Countable := by
  by_contra he
  obtain ⟨x, ⟨hx, hn⟩, hxs⟩ := meets_gdelta_of_meets_closed hit
    (hw.isGδ.inter hu.isClosed_compl.isGδ) he
  exact hn (hs ⟨hx, hxs⟩)

/-- The trace is dense. -/
theorem Hits.dense [PolishSpace X] [ConnectedSpace X] [Nontrivial X]
    {S : Set X} (hit : Hits S) : Dense S := by
  apply dense_iff_inter_open.mpr
  intro W hw hn
  by_contra he
  have h := hit.small hw isOpen_empty (fun x hx ↦ (he ⟨x, hx⟩).elim)
  rw [sdiff_empty] at h
  exact aleph0_lt_continuum.not_ge ((large_open hw hn).trans
    (Cardinal.mk_le_aleph0_iff.mpr h))

variable [PolishSpace X] [ConnectedSpace X] [Nontrivial X]

/-- A countable obstruction misses entire coordinate lines. Two such lines cross. -/
theorem Hits.rectangle {S : Set (X × X)} (hit : Hits S) {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (cu : IsPreconnected U) (cv : IsPreconnected V) :
    IsPreconnected ((U ×ˢ V) ∩ S) := by
  let W := U ×ˢ V
  have hw : IsOpen W := hu.prod hv
  intro a b ha hb hab hna hnb
  have hd := hit.small hw (ha.union hb) hab
  have pick {T : Set X} (ht : IsOpen T) (hn : T.Nonempty) {D : Set X}
      (hD : D.Countable) : ∃ x ∈ T, x ∉ D := by
    by_contra! h
    exact aleph0_lt_continuum.not_ge ((large_open ht hn).trans
      (Cardinal.mk_le_aleph0_iff.mpr (hD.mono h)))
  obtain ⟨p, ⟨hp, -⟩, hpa⟩ := hna
  obtain ⟨q, ⟨hq, -⟩, hqb⟩ := hnb
  obtain ⟨x, ⟨u, ⟨huW, hua⟩, rfl⟩, hx⟩ := pick (isOpenMap_fst _ (hw.inter ha))
    ⟨_, mem_image_of_mem _ (show p ∈ W ∩ a from ⟨hp, hpa⟩)⟩ (hd.image Prod.fst)
  obtain ⟨y, ⟨v, ⟨hvW, hvb⟩, rfl⟩, hy⟩ := pick (isOpenMap_snd _ (hw.inter hb))
    ⟨_, mem_image_of_mem _ (show q ∈ W ∩ b from ⟨hq, hqb⟩)⟩ (hd.image Prod.snd)
  let A := (fun z ↦ (u.1, z)) '' V
  let B := (fun z ↦ (z, v.2)) '' U
  have ca : IsPreconnected A := cv.image _ (continuous_const.prodMk continuous_id).continuousOn
  have cb : IsPreconnected B := cu.image _ (continuous_id.prodMk continuous_const).continuousOn
  have c := ca.union (u.1, v.2) (mem_image_of_mem _ hvW.2)
    (show (u.1, v.2) ∈ B from ⟨_, huW.1, rfl⟩) cb
  have sub : A ∪ B ⊆ W := by
    rintro _ (⟨z, hz, rfl⟩ | ⟨z, hz, rfl⟩)
    · exact ⟨huW.1, hz⟩
    · exact ⟨hz, hvW.2⟩
  have cov : A ∪ B ⊆ a ∪ b := by
    intro z hz
    by_contra h
    have hd' : z ∈ W \ (a ∪ b) := ⟨sub hz, h⟩
    rcases hz with ⟨t, -, rfl⟩ | ⟨t, -, rfl⟩
    · exact hx ⟨_, hd', rfl⟩
    · exact hy ⟨_, hd', rfl⟩
  obtain ⟨z, hz, hz'⟩ := c a b ha hb cov
    ⟨u, Or.inl (mem_image_of_mem _ huW.2), hua⟩
    ⟨v, Or.inr (mem_image_of_mem _ hvW.1), hvb⟩
  obtain ⟨t, ⟨ht, ht'⟩, hts⟩ := hit.dense.inter_open_nonempty _
    (hw.inter (ha.inter hb)) ⟨z, sub hz, hz'⟩
  exact ⟨t, ⟨ht, hts⟩, ht'⟩



/-- Connectedness of the whole trace. -/
theorem Hits.connected {S : Set (X × X)} (hit : Hits S) : IsPreconnected S := by
  simpa using hit.rectangle isOpen_univ isOpen_univ isPreconnected_univ isPreconnected_univ

/-- Open connected rectangles supply connected neighbourhoods. -/
theorem Hits.local [LocallyConnectedSpace X] {Y : Type} [TopologicalSpace Y]
    {f : Y → X × X} (hit : Hits (range f)) (hi : IsInducing f) : LocallyConnectedSpace Y := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro y W hw
  obtain ⟨A, ha, hao, hy⟩ := mem_nhds_iff.mp hw
  obtain ⟨B, hb, rfl⟩ := hi.isOpen_iff.mp hao
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp (hb.mem_nhds (show f y ∈ B from hy))
  have h := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    (inferInstance : LocallyConnectedSpace X)
  obtain ⟨u, hsu, hou, hyu, hcu⟩ := h _ _ hu
  obtain ⟨v, hsv, hov, hyv, hcv⟩ := h _ _ hv
  have hym : y ∈ f ⁻¹' (u ×ˢ v) := ⟨hyu, hyv⟩
  refine ⟨_, (preimage_mono ((prod_mono hsu hsv).trans hsub)).trans ha,
    (hou.prod hov).preimage hi.continuous, hym, ⟨y, hym⟩, hi.isPreconnected_image.mp ?_⟩
  rw [image_preimage_eq_inter_range]
  exact hit.rectangle hou hov hcu.2 hcv.2

end TopologyByExample.VanMill

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.VanMill.Diagonal
section _Consolidated_005

/-!
# Diagonal construction of a Boolean subgroup

The recursion of J. van Mill, *A topological group having no homeomorphisms other than
translations* (1983), §3.2, separated from its topological applications. Each step hits
a prescribed large set and deals with a function. For each prescribed function carrying
the final subgroup into itself, a fixed small set contains its value or its displacement
at every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Cardinal

namespace TopologyByExample.VanMill

variable {G I : Type} [AddCommGroup G]

private abbrev Stage (G : Type) [AddCommGroup G] := AddSubgroup G × Set G

private def Good (p : Stage G) (m : Cardinal.{0}) : Prop :=
  Disjoint (p.1 : Set G) p.2 ∧ #(p.1 : Set G) ≤ m ∧ #p.2 ≤ m

private def Settles (p : Stage G) (f : G → G) : Prop :=
  p.2.Nonempty ∧ ((∃ x ∈ p.1, f x ∈ p.2) ∨ ∃ S : Set G, #S < 𝔠 ∧ ∀ x : G,
    f x ∈ S ∨ f x + x ∈ S)

private theorem avoid (hG : ∀ x : G, x + x = 0) {p : Stage G} {m : Cardinal.{0}}
    (hm : ℵ₀ ≤ m) (hc : m < 𝔠) (hp : Good p m) (K : Set G) (hK : 𝔠 ≤ #K) :
    ∃ x ∈ K, x ∉ p.1 ∧ ∃ H : AddSubgroup G, p.1 ≤ H ∧ x ∈ H ∧ Good (H, p.2) m ∧
      ∀ y ∈ H, y ∈ p.1 ∨ y + x ∈ p.1 := by
  let bad := Set.range fun z : p.1 × p.2 ↦ z.1.val + z.2.val
  have hb : #bad ≤ m := by
    refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hp.2.1 hp.2.2).trans_eq (mul_eq_self hm)
  have hn : ¬ K ⊆ (p.1 : Set G) ∪ bad := by
    intro h
    exact hc.not_ge (hK.trans ((mk_le_mk_of_subset h).trans ((mk_union_le _ _).trans
      ((add_le_add hp.2.1 hb).trans_eq (add_eq_self hm)))))
  obtain ⟨x, hx, hxb⟩ := Set.not_subset.mp hn
  let H : AddSubgroup G :=
    { carrier := {y | y ∈ p.1 ∨ y + x ∈ p.1}
      zero_mem' := Or.inl p.1.zero_mem
      add_mem' := by
        intro a b ha hb
        rcases ha with ha | ha <;> rcases hb with hb | hb
        · exact Or.inl (p.1.add_mem ha hb)
        · exact Or.inr (by rw [add_assoc]; exact p.1.add_mem ha hb)
        · exact Or.inr (by rw [add_right_comm]; exact p.1.add_mem ha hb)
        · have h := p.1.add_mem ha hb
          rw [add_add_add_comm, hG, add_zero] at h
          exact Or.inl h
      neg_mem' := by
        intro a ha
        rwa [neg_eq_of_add_eq_zero_right (hG a)] }
  refine ⟨x, hx, fun h ↦ hxb (.inl h), H, fun _ h ↦ Or.inl h,
    Or.inr ((hG x).symm ▸ p.1.zero_mem), ⟨?_, ?_, hp.2.2⟩, fun _ h ↦ h⟩
  · refine disjoint_left.mpr ?_
    intro y hy hy'
    rcases hy with h | h
    · exact disjoint_left.mp hp.1 h hy'
    · apply hxb
      right
      refine ⟨(⟨y + x, h⟩, ⟨y, hy'⟩), ?_⟩
      change y + x + y = x
      rw [add_right_comm, hG, zero_add]
  · have hs : (H : Set G) ⊆ (p.1 : Set G) ∪ (· + x) '' (p.1 : Set G) := by
      intro y hy
      rcases hy with h | h
      · exact Or.inl h
      · exact Or.inr ⟨y + x, h, by simp only [add_assoc, hG, add_zero]⟩
    exact (mk_le_mk_of_subset hs).trans ((mk_union_le _ _).trans
      ((add_le_add hp.2.1 (mk_image_le.trans hp.2.1)).trans_eq (add_eq_self hm)))

private theorem settle (hG : ∀ x : G, x + x = 0) {p : Stage G} {m : Cardinal.{0}}
    (hm : ℵ₀ ≤ m) (hc : m < 𝔠) (hp : Good p m) (hcG : 𝔠 ≤ #G)
    (f : G → G) :
    ∃ q : Stage G, p ≤ q ∧ Good q m ∧ Settles q f := by
  let T := {x : G | f x ∉ p.1 ∧ f x + x ∉ p.1}
  rcases lt_or_ge #T 𝔠 with h | h
  · have hn : ¬ (univ : Set G) ⊆ (p.1 : Set G) := fun he ↦
      (hp.2.1.trans_lt hc).not_ge (hcG.trans (mk_univ.ge.trans (mk_le_mk_of_subset he)))
    obtain ⟨y, -, hy⟩ := Set.not_subset.mp hn
    refine ⟨(p.1, insert y p.2), ⟨le_rfl, Set.subset_insert _ _⟩, ⟨?_, hp.2.1, ?_⟩,
      ⟨y, Set.mem_insert _ _⟩, Or.inr ⟨(p.1 : Set G) ∪ f '' T, ?_, ?_⟩⟩
    · exact disjoint_left.mpr fun z hz hz' ↦ hz'.elim (fun he ↦ hy (he ▸ hz))
        (disjoint_left.mp hp.1 hz)
    · exact mk_insert_le.trans ((add_le_add hp.2.2 (one_lt_aleph0.le.trans hm)).trans_eq
        (add_eq_self hm))
    · exact (mk_union_le _ _).trans_lt (Cardinal.add_lt_of_lt aleph0_lt_continuum.le
        (hp.2.1.trans_lt hc) (mk_image_le.trans_lt h))
    · intro x
      by_cases h₁ : f x ∈ p.1
      · exact Or.inl (Or.inl h₁)
      by_cases h₂ : f x + x ∈ p.1
      · exact Or.inr (Or.inl h₂)
      exact Or.inl (Or.inr ⟨x, ⟨h₁, h₂⟩, rfl⟩)
  obtain ⟨x, hx, -, H, hH, hxH, hg, hmem⟩ := avoid hG hm hc hp T h
  refine ⟨(H, insert (f x) p.2), ⟨hH, Set.subset_insert _ _⟩, ⟨?_, hg.2.1, ?_⟩,
    ⟨f x, Set.mem_insert _ _⟩, Or.inl ⟨x, hxH, Set.mem_insert _ _⟩⟩
  · refine disjoint_left.mpr ?_
    intro y hy hy'
    rcases hy' with rfl | hy'
    · exact (hmem _ hy).elim hx.1 hx.2
    · exact disjoint_left.mp hg.1 hy hy'
  · exact mk_insert_le.trans ((add_le_add hp.2.2 (one_lt_aleph0.le.trans hm)).trans_eq
      (add_eq_self hm))

private theorem good_sup {J : Type} [LinearOrder J] {P : J → Stage G} {m : Cardinal.{0}}
    (hm : ℵ₀ ≤ m) (hJ : #J ≤ m) (hP : Monotone P) (hg : ∀ j, Good (P j) m) :
    Good (⨆ j, P j) m := by
  cases isEmpty_or_nonempty J with
  | inl h =>
    simpa [Good, AddSubgroup.coe_bot] using one_lt_aleph0.le.trans hm
  | inr h =>
    have hmono : Monotone fun j ↦ (P j).1 := fun _ _ h ↦ (hP h).1
    have bound (s : J → Set G) (hs : ∀ j, #(s j) ≤ m) : #(⋃ j, s j) ≤ m :=
      (mk_iUnion_le s).trans ((mul_le_mul' hJ (ciSup_le hs)).trans_eq (mul_eq_self hm))
    unfold Good
    rw [Prod.fst_iSup, Prod.snd_iSup, AddSubgroup.coe_iSup_of_directed hmono.directed_le,
      Set.iSup_eq_iUnion]
    refine ⟨disjoint_left.mpr ?_, bound _ fun j ↦ (hg j).2.1, bound _ fun j ↦ (hg j).2.2⟩
    intro x hx hx'
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx'
    obtain ⟨k, hik, hjk⟩ := hP.directed_le i j
    exact disjoint_left.mp (hg k).1 (hik.1 hi) (hjk.2 hj)

private theorem run {J : Type} [LinearOrder J] [WellFoundedLT J]
    (hG : ∀ x : G, x + x = 0) (hJ : ∀ i : J, #(Iio i) < 𝔠)
    (f : J → G → G) (K : J → Set G) (hK : ∀ i, #(K i) = 𝔠) :
    ∃ P : J → Stage G, Monotone P ∧ (∀ i, Good (P i) 𝔠 ∧ Settles (P i) (f i)) ∧
      ∀ i, ∃ x ∈ K i, x ∈ (P i).1 ∧ ∀ j < i, x ∉ (P j).1 := by
  classical
  let m (i : J) := max #(Iio i) ℵ₀
  have hm (i : J) : ℵ₀ ≤ m i := le_max_right _ _
  have hc (i : J) : m i < 𝔠 := max_lt (hJ i) aleph0_lt_continuum
  have step (i : J) (p : Stage G) :
      ∃ q : Stage G, Good p (m i) → p ≤ q ∧ Good q (m i) ∧ Settles q (f i) ∧
        ∃ x ∈ K i, x ∈ q.1 ∧ x ∉ p.1 := by
    by_cases hp : Good p (m i)
    · obtain ⟨x, hx, hn, H, hH, hxH, hg, -⟩ := avoid hG (hm i) (hc i) hp (K i) (hK i).ge
      obtain ⟨q, hq, hgq, hs⟩ := settle hG (hm i) (hc i) hg
        ((hK i).ge.trans (mk_set_le _)) (f i)
      exact ⟨q, fun _ ↦ ⟨le_trans (show p ≤ (H, p.2) from ⟨hH, le_rfl⟩) hq, hgq, hs,
        x, hx, hq.1 hxH, hn⟩⟩
    · exact ⟨p, fun h ↦ (hp h).elim⟩
  choose nextStage hnext using step
  let F (i : J) (prev : ∀ j, j < i → Stage G) :=
    nextStage i (⨆ j : Iio i, prev j.val j.property)
  let P : J → Stage G := wellFounded_lt.fix F
  have spec (i : J) : (∀ j < i, P j ≤ P i) ∧ Good (P i) (m i) ∧ Settles (P i) (f i) ∧
      ∃ x ∈ K i, x ∈ (P i).1 ∧ ∀ j < i, x ∉ (P j).1 := by
    induction i using (wellFounded_lt (α := J)).induction with
    | h i ih =>
      let R : Iio i → Stage G := fun j ↦ P j.val
      have hr : Monotone R := by
        intro j k hjk
        rcases hjk.eq_or_lt with rfl | h
        · exact le_rfl
        · exact (ih k.val k.property).1 j.val h
      have hg : Good (⨆ j, R j) (m i) := by
        apply good_sup (hm i) (le_max_left _ _) hr
        intro j
        obtain ⟨hd, ha, hb⟩ := (ih j.val j.property).2.1
        have hle : m j.val ≤ m i :=
          max_le_max (mk_le_mk_of_subset (Iio_subset_Iio (le_of_lt j.property))) le_rfl
        exact ⟨hd, ha.trans hle, hb.trans hle⟩
      have he : P i = nextStage i (⨆ j, R j) := wellFounded_lt.fix_eq F i
      obtain ⟨hle, hgood, hs, x, hx, hx', hn⟩ := hnext i _ hg
      rw [he]
      exact ⟨fun j hj ↦ (le_iSup R ⟨j, hj⟩).trans hle, hgood, hs, x, hx, hx',
        fun j hj h ↦ hn ((le_iSup R ⟨j, hj⟩).1 h)⟩
  refine ⟨P, fun i j hij ↦ hij.eq_or_lt.elim (fun h ↦ h ▸ le_rfl) ((spec j).1 i), fun i ↦ ?_,
    fun i ↦ (spec i).2.2.2⟩
  obtain ⟨hd, ha, hb⟩ := (spec i).2.1
  exact ⟨⟨hd, ha.trans (hc i).le, hb.trans (hc i).le⟩, (spec i).2.2.1⟩

/-- Van Mill's diagonal argument. The subgroup meets each prescribed set in continuum
many points. For each prescribed function carrying the subgroup into itself, a small set
captures the value or the displacement at every point of the ambient group. -/
public theorem diagonal (hG : ∀ x : G, x + x = 0) (hI : #I = 𝔠) (f : I → G → G)
    (K : I → Set G) (hK : ∀ i, #(K i) = 𝔠) :
    ∃ H : AddSubgroup G, H ≠ ⊤ ∧ (∀ i, #↥(K i ∩ (H : Set G)) = 𝔠) ∧
      ∀ i, (∃ x ∈ H, f i x ∉ H) ∨ ∃ S : Set G, #S < 𝔠 ∧ ∀ x : G, f i x ∈ S ∨ f i x + x ∈ S := by
  have hII : #(I × I) = 𝔠 := by
    rw [mk_prod, lift_id, hI, Cardinal.mul_eq_self aleph0_lt_continuum.le]
  obtain ⟨ord, wf, ho⟩ := Cardinal.exists_ord_eq_type_lt (I × I)
  have hJ (i : I × I) : #(Iio i) < 𝔠 := (mk_Iio_lt i ho).trans_eq hII
  obtain ⟨P, hp, hg, hx⟩ := run hG hJ (fun i ↦ f i.1) (fun i ↦ K i.1) (fun i ↦ hK i.1)
  have hd := (good_sup aleph0_lt_continuum.le hII.le hp fun i ↦ (hg i).1).1
  refine ⟨(⨆ i, P i).1, ?_, ?_, ?_⟩
  · obtain ⟨i⟩ := mk_ne_zero_iff.mp (hI.trans_ne
      ((aleph0_pos.trans aleph0_lt_continuum).ne'))
    obtain ⟨x, hx⟩ := (hg (i, i)).2.1
    intro he
    exact disjoint_left.mp hd (show x ∈ (⨆ i, P i).1 by rw [he]; exact AddSubgroup.mem_top _)
      ((le_iSup P (i, i)).2 hx)
  · intro i
    refine le_antisymm ((mk_le_mk_of_subset inter_subset_left).trans_eq (hK i)) ?_
    choose x hmem using hx
    have hinj : Function.Injective x := by
      intro a b he
      rcases lt_trichotomy a b with h | h | h
      · exact ((hmem b).2.2 a h (he ▸ (hmem a).2.1)).elim
      · exact h
      · exact ((hmem a).2.2 b h (he.symm ▸ (hmem b).2.1)).elim
    let g : I → ↥(K i ∩ ((⨆ j, P j).1 : Set G)) := fun j ↦
      ⟨x (i, j), (hmem (i, j)).1, (le_iSup P (i, j)).1 (hmem (i, j)).2.1⟩
    exact hI.ge.trans (mk_le_of_injective (f := g) fun a b h ↦
      congrArg Prod.snd (@hinj (i, a) (i, b) (congrArg Subtype.val h)))
  · intro i
    rcases (hg (i, i)).2.2 with ⟨x, hx, hy⟩ | hs
    · exact Or.inl ⟨x, (le_iSup P (i, i)).1 hx,
        fun h ↦ disjoint_left.mp hd h ((le_iSup P (i, i)).2 hy)⟩
    · exact Or.inr hs

end TopologyByExample.VanMill

end _Consolidated_005

-- Source: TopologyByExample.Spaces.VanMill.Coding
section _Consolidated_006

/-!
# Coding maps on subgroups by closed sets

To apply van Mill's diagonal argument we can avoid extending a continuous map to a larger
domain. Its graph is relatively closed in the product of its domain with the ambient group,
so an ambient closed set recovers its values at every point of the domain. We store a
countable set of omitted points separately and prescribe zero there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.VanMill

variable {G : Type} [TopologicalSpace G] [PolishSpace G] [AddCommGroup G]

omit [TopologicalSpace G] [PolishSpace G] [AddCommGroup G] in
private theorem enumerate_closed {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
    (hc : #G = 𝔠) :
    ∃ C : G → Set X, (∀ i, IsClosed (C i)) ∧ ∀ F : Set X, IsClosed F → ∃ i, C i = F := by
  obtain ⟨B, hB, -, hb⟩ := TopologicalSpace.exists_countable_basis X
  let : Countable B := hB.to_subtype
  let D := {F : Set X // IsClosed F}
  let code : D → Set B := fun F ↦ {U | U.val ⊆ F.valᶜ}
  have hinj : Function.Injective code := by
    have recover (F : D) : F.valᶜ = ⋃ U ∈ code F, U.val := by
      refine Subset.antisymm ?_ (iUnion₂_subset fun U hU ↦ hU)
      intro x hx
      obtain ⟨U, hU, hxU, hsub⟩ := hb.exists_subset_of_mem_open hx F.property.isOpen_compl
      exact mem_iUnion₂.mpr ⟨⟨U, hU⟩, hsub, hxU⟩
    intro F F' h
    apply Subtype.ext
    apply compl_injective
    rw [recover F, recover F', h]
  have hcard : #D ≤ #G := by
    refine (mk_le_of_injective hinj).trans ?_
    rw [mk_set, hc, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  have : Nonempty D := ⟨⟨∅, isClosed_empty⟩⟩
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hcard
  obtain ⟨g, hg⟩ := e.injective.hasLeftInverse
  exact ⟨fun i ↦ (g i).val, fun i ↦ (g i).property, fun F hF ↦
    ⟨e ⟨F, hF⟩, congrArg Subtype.val (hg ⟨F, hF⟩)⟩⟩

private def omitted : Option (ℕ → G) → Set G
  | none => ∅
  | some s => range s

private noncomputable def decode (F : Set (G × G)) (a : Option (ℕ → G)) (x : G) : G := by
  classical
  exact if h : x ∉ omitted a ∧ ∃ y, (x, y) ∈ F then h.2.choose else 0

private theorem code_map (H : AddSubgroup G) (A : Set H) (hA : A.Countable)
    (f : H → H) (hf : ContinuousOn f Aᶜ) :
    ∃ (F : Set (G × G)) (a : Option (ℕ → G)), IsClosed F ∧
      (∀ x : H, decode F a x ∈ H) ∧ ∀ x ∈ Aᶜ, decode F a x = (f x : G) := by
  have he : ∃ a : Option (ℕ → G), omitted a = Subtype.val '' A := by
    rcases A.eq_empty_or_nonempty with h | h
    · exact ⟨none, by rw [h, image_empty]; rfl⟩
    obtain ⟨s, hs⟩ := (hA.image Subtype.val).exists_eq_range (h.image _)
    exact ⟨some s, hs.symm⟩
  obtain ⟨a, ha⟩ := he
  let e : ↥Aᶜ → G := fun x ↦ x.val.val
  have hi : IsInducing e :=
    IsEmbedding.subtypeVal.isInducing.comp IsEmbedding.subtypeVal.isInducing
  let g : ↥Aᶜ → G := fun x ↦ f x.val
  have hg : Continuous g := continuous_subtypeVal.comp hf.domRestrict
  obtain ⟨F, hF, hgraph⟩ := (hi.prodMap (IsInducing.id (X := G))).isClosed_iff.mp
    hg.isClosed_graph
  have agrees (x : H) (hx : x ∈ Aᶜ) : decode F a x = (f x : G) := by
    have hxy (y : G) : (x.val, y) ∈ F ↔ (f x : G) = y := by
      change ((⟨x, hx⟩ : ↥Aᶜ), y) ∈ Prod.map e id ⁻¹' F ↔ _
      rw [hgraph, Function.mem_graph]
    have h : x.val ∉ omitted a ∧ ∃ y, (x.val, y) ∈ F := by
      refine ⟨?_, _, (hxy _).mpr rfl⟩
      rw [ha]
      rintro ⟨z, hz, heq⟩
      exact hx ((Subtype.ext heq : z = x) ▸ hz)
    rw [decode, dite_eq_left h]
    exact ((hxy _).mp h.2.choose_spec).symm
  refine ⟨F, a, hF, ?_, agrees⟩
  intro x
  by_cases hx : x ∈ A
  · have h : x.val ∈ omitted a := ha.symm ▸ mem_image_of_mem Subtype.val hx
    rw [decode, dite_eq_right fun hn ↦ hn.1 h]
    exact H.zero_mem
  rw [agrees x hx]
  exact (f x).property

/-- A proper subgroup meeting every uncountable closed set in continuum many points.
For a continuous map from a co-countable subspace into the subgroup, either its value
or its displacement belongs to a fixed set of size less than the continuum. -/
public theorem coded (hG : ∀ x : G, x + x = 0) (hc : #G = 𝔠) :
    ∃ H : AddSubgroup G, H ≠ ⊤ ∧
      (∀ K : Set G, IsClosed K → ¬ K.Countable → #↥(K ∩ (H : Set G)) = 𝔠) ∧
      ∀ (A : Set H), A.Countable → ∀ f : H → H, ContinuousOn f Aᶜ →
        ∃ S : Set H, #S < 𝔠 ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S := by
  classical
  obtain ⟨C, hC, hcover⟩ := enumerate_closed (X := G) hc
  obtain ⟨D, -, hgraphs⟩ := enumerate_closed (X := G × G) hc
  let I := G × Option (ℕ → G)
  have hI : #I = 𝔠 := by
    unfold I
    simp only [mk_prod, mk_option, mk_arrow, lift_id, hc, mk_nat, continuum_power_aleph0,
      Cardinal.add_one_eq aleph0_lt_continuum.le, Cardinal.mul_eq_self aleph0_lt_continuum.le]
  let K (i : I) : Set G := if (C i.1).Countable then univ else C i.1
  have hK (i : I) : #(K i) = 𝔠 := by
    unfold K
    split
    · exact mk_univ.trans hc
    next h =>
      obtain ⟨f, hf, -, hinj⟩ := (hC i.1).exists_nat_bool_injection_of_not_countable h
      refine le_antisymm ((mk_set_le _).trans_eq hc) ?_
      have he : #(ℕ → Bool) = 𝔠 := by simp [mk_pi, two_power_aleph0]
      exact he.ge.trans ((mk_range_eq f hinj).ge.trans (mk_le_mk_of_subset hf))
  obtain ⟨H, hproper, hhit, hmap⟩ := diagonal hG hI (fun i ↦ decode (D i.1) i.2) K hK
  refine ⟨H, hproper, ?_, ?_⟩
  · intro L hL hn
    obtain ⟨i, hi⟩ := hcover L hL
    simpa only [K, hi, ite_eq_right hn] using hhit (i, none)
  · intro A hA f hf
    obtain ⟨F, a, hF, hmem, hagree⟩ := code_map H A hA f hf
    obtain ⟨i, rfl⟩ := hgraphs F hF
    rcases hmap (i, a) with ⟨x, hx, hn⟩ | ⟨S, hS, hs⟩
    · exact (hn (hmem ⟨x, hx⟩)).elim
    refine ⟨Subtype.val ⁻¹' S, (mk_preimage_of_injective _ _ Subtype.val_injective).trans_lt hS,
      fun x hx ↦ ?_⟩
    have h : decode (D i) a x ∈ S ∨ decode (D i) a x + x.val ∈ S := hs x.val
    rw [hagree x hx] at h
    exact h

end TopologyByExample.VanMill

end _Consolidated_006

-- Source: TopologyByExample.Spaces.VanMill.Dimension
section _Consolidated_007

/-!
# Strong infinite dimension of large subspaces of a square

A trace meeting every uncountable closed set carries the strong infinite dimension of the
factor. Lift the sides of a sequence of partitions to the square. Only countably many points
can witness failure of the required inclusions, so some horizontal section preserves them all.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology

namespace TopologyByExample.VanMill

variable {X Y : Type} [TopologicalSpace X] [PolishSpace X] [Nontrivial X] [ConnectedSpace X]
  [TopologicalSpace Y] {f : Y → X × X}

omit [TopologicalSpace Y] [PolishSpace X] [Nontrivial X] [ConnectedSpace X] in
private theorem countable_error (hit : Hits (range f)) {C U : Set (X × X)}
    (hc : IsClosed C) (hu : IsOpen U) (h : f ⁻¹' C ⊆ f ⁻¹' U) : (C \ U).Countable := by
  by_contra he
  obtain ⟨_, ⟨hx, hn⟩, y, rfl⟩ := hit _ (hc.sdiff hu) he
  exact hn (h hx)

private theorem lift_partition (hi : IsInducing f) (hit : Hits (range f))
    {A B : Set X} (ha : IsClosed A) (hb : IsClosed B) {L : Set Y}
    (hp : IsPartitionBetween L ((Prod.fst ∘ f) ⁻¹' A) ((Prod.fst ∘ f) ⁻¹' B)) :
    ∃ U V : Set (X × X), IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      (Prod.fst ⁻¹' A \ U).Countable ∧ (Prod.fst ⁻¹' B \ V).Countable ∧ f ⁻¹' (U ∪ V) = Lᶜ := by
  obtain ⟨-, R, S, hr, hs, hd, har, hbs, he⟩ := hp
  obtain ⟨U, hu, rfl⟩ := hi.isOpen_iff.mp hr
  obtain ⟨V, hv, rfl⟩ := hi.isOpen_iff.mp hs
  refine ⟨U, V, hu, hv, ?_, countable_error hit (ha.preimage continuous_fst) hu har,
    countable_error hit (hb.preimage continuous_fst) hv hbs, he⟩
  refine disjoint_left.mpr fun x hx hx' ↦ ?_
  obtain ⟨_, ⟨hy, hy'⟩, y, rfl⟩ := hit.dense.inter_open_nonempty _
    (hu.inter hv) ⟨x, hx, hx'⟩
  exact disjoint_left.mp hd (show y ∈ f ⁻¹' U from hy) hy'

/-- If the factor is strongly infinite-dimensional, so is any subspace of its square
meeting all uncountable closed sets. -/
public theorem not_weaklyInfiniteDimensional_of_hits (hi : IsInducing f)
    (hit : Hits (range f)) (hd : ¬WeaklyInfiniteDimensionalSpace X) :
    ¬WeaklyInfiniteDimensionalSpace Y := by
  intro hY
  apply hd
  refine ⟨fun A B hAB ↦ ?_⟩
  have hc := continuous_fst.comp hi.continuous
  have hpre (n : ℕ) : IsClosed ((Prod.fst ∘ f) ⁻¹' A n) ∧
      IsClosed ((Prod.fst ∘ f) ⁻¹' B n) ∧
      Disjoint ((Prod.fst ∘ f) ⁻¹' A n) ((Prod.fst ∘ f) ⁻¹' B n) :=
    ⟨(hAB n).1.preimage hc, (hAB n).2.1.preimage hc, (hAB n).2.2.preimage _⟩
  obtain ⟨L, hpart, hempty⟩ := WeaklyInfiniteDimensionalSpace.out _ _ hpre
  choose U V hu hv hdisj hA hB heq using fun n ↦
    lift_partition hi hit (hAB n).1 (hAB n).2.1 (hpart n)
  let W := ⋃ n, U n ∪ V n
  have hcover : (univ \ W).Countable := by
    apply countable_error hit isClosed_univ (isOpen_iUnion fun n ↦ (hu n).union (hv n))
    rw [preimage_iUnion, preimage_univ]
    simp_rw [heq]
    rw [← compl_iInter, hempty, compl_empty]
  let bad := (univ \ W) ∪ (⋃ n, (Prod.fst ⁻¹' A n \ U n) ∪ (Prod.fst ⁻¹' B n \ V n))
  have hbad : bad.Countable := hcover.union (countable_iUnion fun n ↦ (hA n).union (hB n))
  obtain ⟨y, hy⟩ : ∃ y : X, y ∉ Prod.snd '' bad := by
    by_contra! h
    have hu : (univ : Set X).Countable := (hbad.image Prod.snd).mono fun y _ ↦ h y
    exact Cardinal.aleph0_lt_continuum.not_ge
      ((large_open isOpen_univ univ_nonempty).trans hu.le_aleph0)
  let g : X → X × X := fun x ↦ (x, y)
  have hg : Continuous g := continuous_id.prodMk continuous_const
  have good (x : X) : g x ∉ bad := fun hx ↦ hy ⟨g x, hx, rfl⟩
  refine ⟨fun n ↦ (g ⁻¹' (U n ∪ V n))ᶜ, fun n ↦ ?_, ?_⟩
  · refine ⟨((hu n).union (hv n) |>.preimage hg).isClosed_compl, g ⁻¹' U n, g ⁻¹' V n,
      (hu n).preimage hg, (hv n).preimage hg, (hdisj n).preimage g, ?_, ?_, ?_⟩
    · intro x hx
      by_contra hn
      exact good x (.inr (mem_iUnion.mpr ⟨n, Or.inl ⟨hx, hn⟩⟩))
    · intro x hx
      by_contra hn
      exact good x (.inr (mem_iUnion.mpr ⟨n, Or.inr ⟨hx, hn⟩⟩))
    · rw [compl_compl, preimage_union]
  · refine eq_empty_of_forall_notMem fun x hx ↦ good x (.inl ⟨mem_univ _, ?_⟩)
    intro h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact mem_iInter.mp hx n hn

end TopologyByExample.VanMill

end _Consolidated_007

-- Source: TopologyByExample.Spaces.VanMill.Extension
section _Consolidated_008

/-!
# Translations from a small set of values and displacements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

/-- For a countable-to-one map the exceptional fibres form a small set.
The displacement is constant on the dense connected remainder. -/
theorem extend_of_small {G : Type} [AddCommGroup G] [TopologicalSpace G]
    [MetrizableSpace G] [IsTopologicalAddGroup G] (bool : ∀ x : G, x + x = 0)
    (del : ∀ {A : Set G}, #A < 𝔠 → Dense Aᶜ ∧ IsPreconnected Aᶜ)
    (A : Set G) (ha : A.Countable) (f : G → G) (hf : ContinuousOn f Aᶜ)
    (hc : ∀ y, {x | x ∈ Aᶜ ∧ f x = y}.Countable)
    (diag : ∃ S : Set G, #S < 𝔠 ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S) :
    ∃ a : G, ∀ x ∈ Aᶜ, f x = x + a := by
  obtain ⟨S, hs, h⟩ := diag
  let F := fun y : S ↦ {x | x ∈ Aᶜ ∧ f x = y.val}
  let D := A ∪ ⋃ y, F y
  have hd : #D < 𝔠 := by
    apply (mk_union_le _ _).trans_lt
    refine add_lt_of_lt aleph0_le_continuum
      ((le_aleph0_iff_set_countable.mpr ha).trans_lt aleph0_lt_continuum) ?_
    apply (mk_iUnion_le F).trans_lt
    exact mul_lt_of_lt aleph0_le_continuum hs
      ((ciSup_le' fun y : S ↦ le_aleph0_iff_set_countable.mpr (hc y.val)).trans_lt
        aleph0_lt_continuum)
  have sub : Dᶜ ⊆ Aᶜ := compl_subset_compl.mpr subset_union_left
  let g := fun x ↦ f x + x
  have hg : g '' Dᶜ ⊆ S := by
    rintro _ ⟨x, hx, rfl⟩
    exact (h x (sub hx)).resolve_left fun he ↦ hx (Or.inr
      (mem_iUnion.mpr ⟨⟨f x, he⟩, sub hx, rfl⟩))
  obtain ⟨dense, conn⟩ := del hd
  obtain ⟨p, hp⟩ := dense.nonempty
  have eq : EqOn f (fun x ↦ x + g p) Dᶜ := by
    intro x hx
    have he : g x = g p := by
      by_contra hn
      exact hs.not_ge ((large_connected (conn.image g
        ((hf.mono sub).add continuousOn_id)) (mem_image_of_mem g hx)
        (mem_image_of_mem g hp) hn).trans (mk_le_mk_of_subset hg))
    change f x = x + g p
    rw [← he, show g x = f x + x from rfl, add_comm, add_assoc, bool, add_zero]
  exact ⟨g p, fun _ hx ↦ eq.of_subset_closure hf
    (continuous_id.add continuous_const).continuousOn sub (fun x _ ↦ dense x) hx⟩

end TopologyByExample.VanMill

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.VanMill.Construction
section _Consolidated_009

/-!
# Van Mill's Boolean subgroup and countable deletions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

/-- The path-connected group used in each coordinate. -/
def Factor : Type := exists_ambient.choose

instance : AddCommGroup Factor := exists_ambient.choose_spec.choose
instance : TopologicalSpace Factor := exists_ambient.choose_spec.choose_spec.choose

private theorem factor_spec :
    IsTopologicalAddGroup Factor ∧ PolishSpace Factor ∧ Nontrivial Factor ∧
      PathConnectedSpace Factor ∧ LocallyPathConnectedSpace Factor ∧ ∀ x : Factor, x + x = 0 :=
  exists_ambient.choose_spec.choose_spec.choose_spec

instance : IsTopologicalAddGroup Factor := factor_spec.1
instance : PolishSpace Factor := factor_spec.2.1
instance : Nontrivial Factor := factor_spec.2.2.1
instance : PathConnectedSpace Factor := factor_spec.2.2.2.1
instance : LocallyPathConnectedSpace Factor := factor_spec.2.2.2.2.1

/-- The square allows countable obstructions to be bypassed by coordinate lines. -/
abbrev Plane := (ℕ → Factor) × (ℕ → Factor)

/-- The ambient group is Boolean. -/
theorem twice (x : Plane) : x + x = 0 :=
  Prod.ext (funext fun i ↦ factor_spec.2.2.2.2.2 (x.1 i))
    (funext fun i ↦ factor_spec.2.2.2.2.2 (x.2 i))

/-- The ambient square has cardinality continuum. -/
theorem size_plane : #Plane = 𝔠 := by
  refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
  simpa using large_open (isOpen_univ (X := Plane)) univ_nonempty

/-- The subgroup obtained by diagonalising against continuous maps. -/
def subgroup : AddSubgroup Plane := (coded twice size_plane).choose

/-- Van Mill's space with its subspace topology. -/
abbrev Carrier : Type := ↥subgroup

/-- Addition in the subgroup has exponent two. -/
theorem boolean (x : Carrier) : x + x = 0 := Subtype.ext (twice _)

/-- Small deletions preserve the intersection property. -/
theorem hits_compl {A : Set Carrier} (ha : #A < 𝔠) :
    Hits (Subtype.val '' Aᶜ : Set Plane) := by
  intro K hk hn
  have hc : #↥(K ∩ (subgroup : Set Plane)) = 𝔠 :=
    (coded twice size_plane).choose_spec.2.1 K hk hn
  by_contra h
  have hs : K ∩ (subgroup : Set Plane) ⊆ Subtype.val '' A := by
    intro x hx
    refine ⟨⟨x, hx.2⟩, ?_, rfl⟩
    by_contra he
    exact h ⟨x, hx.1, ⟨x, hx.2⟩, he, rfl⟩
  exact ha.not_ge (hc.ge.trans ((mk_le_mk_of_subset hs).trans mk_image_le))

/-- The subgroup meets every uncountable closed set. -/
theorem hits : Hits (subgroup : Set Plane) := by
  intro K hk hn
  obtain ⟨x, hx, y, -, rfl⟩ := hits_compl (A := ∅)
    (mk_le_aleph0.trans_lt aleph0_lt_continuum) K hk hn
  exact ⟨_, hx, y.property⟩

/-- Deleting fewer than continuum many points leaves a dense connected subspace. -/
theorem deletion {A : Set Carrier} (ha : #A < 𝔠) : Dense Aᶜ ∧ IsPreconnected Aᶜ :=
  ⟨IsInducing.subtypeVal.dense_iff.mpr fun x ↦ (hits_compl ha).dense x.val,
    IsInducing.subtypeVal.isPreconnected_image.mp (hits_compl ha).connected⟩

instance : ConnectedSpace Carrier := by
  have h := (deletion (A := ∅)
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)).2
  rw [compl_empty] at h
  exact { isPreconnected_univ := h, toNonempty := inferInstance }

instance : Nontrivial Carrier := by
  obtain ⟨x, hx⟩ := (deletion (A := {0})
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)).1.nonempty
  exact ⟨x, 0, hx⟩

instance : LocallyConnectedSpace Carrier :=
  Hits.local (by rw [Subtype.range_val]; exact hits) IsInducing.subtypeVal

instance : MetrizableSpace Carrier :=
  IsEmbedding.subtypeVal.metrizableSpace

instance : BaireSpace Carrier := baireSpace_of_meets_closed hits

/-- Van Mill §3.3. On the complement of a countable set every continuous
countable-to-one map back into the group agrees with a translation. -/
theorem extend (A : Set Carrier) (ha : A.Countable) (f : Carrier → Carrier)
    (hf : ContinuousOn f Aᶜ) (hc : ∀ y, {x | x ∈ Aᶜ ∧ f x = y}.Countable) :
    ∃ a : Carrier, ∀ x ∈ Aᶜ, f x = x + a :=
  extend_of_small boolean deletion A ha f hf hc ((coded twice size_plane).choose_spec.2.2 A ha f hf)

end TopologyByExample.VanMill

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.VanMill.Matching
section _Consolidated_010

/-!
# Simultaneous injectivity on a Cantor family

For three continuous maps on a Polish space, there is a dichotomy. Either countably many
fibres of the maps cover the given set, or its closure contains a copy of Cantor space
on which all three maps are injective. After discarding all open patches admitting such
a countable cover, we split each remaining patch at a pair separated by all three maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace Filter Function Metric CantorScheme PiNat
open scoped ENNReal

namespace TopologyByExample.VanMill

private theorem separated_core {X Y : Type} [TopologicalSpace X] [SecondCountableTopology X]
    (p q r : X → Y) (B : Set X)
    (h : ¬ ∃ S : Set Y, S.Countable ∧ ∀ x ∈ B, p x ∈ S ∨ q x ∈ S ∨ r x ∈ S) :
    ∃ C ⊆ B, C.Nonempty ∧ ∀ U : Set X, IsOpen U → (U ∩ C).Nonempty →
      ∃ x ∈ U ∩ C, ∃ y ∈ U ∩ C, p x ≠ p y ∧ q x ≠ q y ∧ r x ≠ r y := by
  let I := {w : Set X × Set Y // IsOpen w.1 ∧ w.2.Countable ∧
    ∀ x ∈ B, x ∈ w.1 → p x ∈ w.2 ∨ q x ∈ w.2 ∨ r x ∈ w.2}
  let F : I → Set X := fun w ↦ w.val.1
  obtain ⟨J, hj, he⟩ := isOpen_iUnion_countable F (fun i ↦ i.property.1)
  let S := ⋃ i ∈ J, i.val.2
  have hs : S.Countable := hj.biUnion fun i _ ↦ i.property.2.1
  let C := B \ ⋃ i, F i
  have cov {x : X} (hx : x ∈ B) (hn : x ∉ C) : p x ∈ S ∨ q x ∈ S ∨ r x ∈ S := by
    have hm : x ∈ ⋃ i, F i := by_contra fun h' ↦ hn ⟨hx, h'⟩
    rw [← he] at hm
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hm
    have hsub : i.val.2 ⊆ S := fun _ hz ↦ mem_iUnion₂.mpr ⟨i, hi, hz⟩
    exact (i.property.2.2 x hx hxi).imp (fun h ↦ hsub h) (Or.imp (fun h ↦ hsub h) (fun h ↦ hsub h))
  refine ⟨C, sdiff_subset, ?_, ?_⟩
  · by_contra hem
    exact h ⟨S, hs, fun x hx ↦ cov hx fun hx' ↦ hem ⟨x, hx'⟩⟩
  rintro U ho ⟨x, hxu, hxc⟩
  refine ⟨x, ⟨hxu, hxc⟩, ?_⟩
  by_contra hn
  let T := insert (p x) (insert (q x) (insert (r x) S))
  have ht : T.Countable := ((hs.insert _).insert _).insert _
  have hh : ∀ y ∈ B, y ∈ U → p y ∈ T ∨ q y ∈ T ∨ r y ∈ T := by
    intro y hy hyu
    by_cases hyc : y ∈ C
    · by_contra! hy'
      exact hn ⟨y, ⟨hyu, hyc⟩, fun e ↦ hy'.1 (e ▸ Or.inl rfl),
        fun e ↦ hy'.2.1 (e ▸ Or.inr (Or.inl rfl)),
        fun e ↦ hy'.2.2 (e ▸ Or.inr (Or.inr (Or.inl rfl)))⟩
    have hsub : S ⊆ T := fun _ hz ↦ Or.inr (Or.inr (Or.inr hz))
    exact (cov hy hyc).imp (fun h ↦ hsub h) (Or.imp (fun h ↦ hsub h) (fun h ↦ hsub h))
  exact hxc.2 (mem_iUnion.mpr ⟨⟨(U, T), ho, ht, hh⟩, hxu⟩)

section Scheme

variable {X : Type} [MetricSpace X] {C : Set X}

private abbrev Patch (C : Set X) := {U : Set X // IsOpen U ∧ (U ∩ C).Nonempty}

private theorem small_patch (U : Patch C) {x : X} (hx : x ∈ U.val ∩ C)
    {V : Set X} (hv : V ∈ 𝓝 x) {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ W : Patch C, closure W.val ⊆ U.val ∧ ediam W.val ≤ ε ∧ W.val ⊆ V := by
  obtain ⟨K, hk, hkc, hku⟩ := exists_mem_nhds_isClosed_subset (U.property.1.mem_nhds hx.1)
  have hr : 0 < ε / 2 := ENNReal.div_pos_iff.mpr ⟨hε.ne', by simp⟩
  let W := interior K ∩ interior V ∩ eball x (ε / 2)
  have hw : IsOpen W := (isOpen_interior.inter isOpen_interior).inter isOpen_eball
  have hxw : x ∈ W := ⟨⟨mem_interior_iff_mem_nhds.mpr hk, mem_interior_iff_mem_nhds.mpr hv⟩,
    mem_eball_self hr⟩
  refine ⟨⟨W, hw, x, hxw, hx.2⟩, (closure_minimal ?_ hkc).trans hku,
    (ediam_mono (show W ⊆ eball x (ε / 2) from inter_subset_right)).trans ?_, ?_⟩
  · exact fun _ hz ↦ interior_subset hz.1.1
  · exact ediam_eball_le.trans_eq (by rw [mul_comm, ENNReal.div_mul_cancel] <;> simp)
  · exact fun _ hz ↦ interior_subset hz.1.2

private theorem branch_family [CompleteSpace X] (hc : C.Nonempty)
    (R : Set (X × X)) (ho : IsOpen R) (hs : ∀ x y, (x, y) ∈ R → (y, x) ∈ R)
    (h : ∀ U : Set X, IsOpen U → (U ∩ C).Nonempty →
      ∃ x ∈ U ∩ C, ∃ y ∈ U ∩ C, (x, y) ∈ R) :
    ∃ g : (ℕ → Bool) → X, Continuous g ∧ range g ⊆ closure C ∧
      ∀ a b, a ≠ b → (g a, g b) ∈ R := by
  obtain ⟨ε, -, he, ht⟩ := exists_seq_strictAnti_tendsto' (zero_lt_one' ℝ≥0∞)
  have split (U : Patch C) (n : ℕ) : ∃ f : Bool → Patch C,
      (∀ b, closure (f b).val ⊆ U.val ∧ ediam (f b).val ≤ ε n) ∧
      ∀ i j, i ≠ j → (f i).val ×ˢ (f j).val ⊆ R := by
    obtain ⟨x, hx, y, hy, hxy⟩ := h U.val U.property.1 U.property.2
    obtain ⟨V, hv, W, hw, hvw⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds hxy)
    obtain ⟨L, hl, hld, hlv⟩ := small_patch U hx hv (he n).1
    obtain ⟨M, hm, hmd, hmw⟩ := small_patch U hy hw (he n).1
    refine ⟨fun b ↦ if b then M else L, ?_, ?_⟩
    · rintro (_ | _)
      · exact ⟨hl, hld⟩
      · exact ⟨hm, hmd⟩
    · rintro (_ | _) (_ | _) hij ⟨a, b⟩ hab
      · exact (hij rfl).elim
      · exact hvw ⟨hlv hab.1, hmw hab.2⟩
      · exact hs b a (hvw ⟨hlv hab.2, hmw hab.1⟩)
      · exact (hij rfl).elim
  choose child hn hr using split
  let T : List Bool → Patch C :=
    List.rec ⟨univ, isOpen_univ, by simpa using hc⟩ (fun b l u ↦ child u l.length b)
  let D : List Bool → Set X := fun l ↦ (T l).val ∩ closure C
  have ha : ClosureAntitone D := by
    intro l b
    exact subset_inter ((closure_mono inter_subset_left).trans (hn (T l) l.length b).1)
      (closure_minimal inter_subset_right isClosed_closure)
  have hd : VanishingDiam D := by
    intro a
    rw [← tendsto_add_atTop_iff_nat 1]
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds ht
    · exact Eventually.of_forall fun _ ↦ bot_le
    · refine Eventually.of_forall fun n ↦ ?_
      have hb := (hn (T (res a n)) (res a n).length (a n)).2
      exact (ediam_mono inter_subset_left).trans (hb.trans_eq (congrArg ε (res_length a n)))
  have htotal : (inducedMap D).1 = univ := by
    apply ha.map_of_vanishingDiam hd
    intro l
    obtain ⟨x, hx, hx'⟩ := (T l).property.2
    exact ⟨x, hx, subset_closure hx'⟩
  let branch (a : ℕ → Bool) : (inducedMap D).1 := ⟨a, htotal.symm ▸ mem_univ a⟩
  let g := (inducedMap D).2 ∘ branch
  have hg (a : ℕ → Bool) (n : ℕ) : g a ∈ D (res a n) := map_mem (branch a) n
  refine ⟨g, hd.map_continuous.comp (continuous_id.subtype_mk _), ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact (hg a 0).2
  intro a b hab
  let n := firstDiff a b
  have hb := (hg b (n + 1)).1
  have heq : res a n = res b n := res_eq_res.mpr fun _ hm ↦ apply_eq_of_lt_firstDiff hm
  rw [res_succ, ← heq] at hb
  exact hr (T (res a n)) (res a n).length (a n) (b n) (apply_firstDiff_ne hab)
    ⟨(hg a (n + 1)).1, hb⟩

end Scheme

/-- If countably many fibres of three continuous maps do not cover a set, its
closure contains a Cantor family on which all three maps are injective. -/
public theorem matching {X Y : Type} [TopologicalSpace X] [PolishSpace X]
    [TopologicalSpace Y] [T2Space Y] (p q r : X → Y)
    (hp : Continuous p) (hq : Continuous q) (hr : Continuous r) (B : Set X)
    (h : ¬ ∃ S : Set Y, S.Countable ∧ ∀ x ∈ B, p x ∈ S ∨ q x ∈ S ∨ r x ∈ S) :
    ∃ g : (ℕ → Bool) → X, Continuous g ∧ range g ⊆ closure B ∧
      Injective (p ∘ g) ∧ Injective (q ∘ g) ∧ Injective (r ∘ g) := by
  let := upgradeIsCompletelyMetrizable X
  obtain ⟨C, hcb, hc, hs⟩ := separated_core p q r B h
  let R := {z : X × X | p z.1 ≠ p z.2 ∧ q z.1 ≠ q z.2 ∧ r z.1 ≠ r z.2}
  have ho : IsOpen R := (isOpen_ne_fun (hp.comp continuous_fst) (hp.comp continuous_snd)).inter
    ((isOpen_ne_fun (hq.comp continuous_fst) (hq.comp continuous_snd)).inter
    (isOpen_ne_fun (hr.comp continuous_fst) (hr.comp continuous_snd)))
  obtain ⟨g, hg, hgc, hj⟩ := branch_family hc R ho
    (fun _ _ h ↦ ⟨h.1.symm, h.2.1.symm, h.2.2.symm⟩) hs
  exact ⟨g, hg, hgc.trans (closure_mono hcb),
    fun _ _ he ↦ by_contra fun hn ↦ (hj _ _ hn).1 he,
    fun _ _ he ↦ by_contra fun hn ↦ (hj _ _ hn).2.1 he,
    fun _ _ he ↦ by_contra fun hn ↦ (hj _ _ hn).2.2 he⟩

end TopologyByExample.VanMill

end _Consolidated_010

-- Source: TopologyByExample.Spaces.VanMill.Profile
section _Consolidated_011

/-!
# Consequences of van Mill's translation property

When every homeomorphism of a topological group is a translation, evaluation at the
identity identifies its compact-open homeomorphism group with the original space.
The extension property in §3.3 of van Mill's *A topological group having no
homeomorphisms other than translations* also makes each one-point deletion rigid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.VanMillProfile

section Group

variable {G : Type} [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  (bool : ∀ x : G, x + x = 0)
  (translations : ∀ e : G ≃ₜ G, ∃ a : G, ∀ x, e x = x + a)

/-- A compatible additive group gives a compatible multiplicative group. -/
theorem admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure G := by
  let : Group G := inferInstanceAs (Group (Multiplicative G))
  exact ⟨inferInstance, { continuous_mul := continuous_add, continuous_inv := continuous_neg }⟩

include bool in
/-- Translation by the sum of two points interchanges them. -/
theorem bihomogeneous : BihomogeneousSpace G := by
  refine ⟨fun x y ↦ ⟨Homeomorph.addRight (x + y), ?_, ?_⟩⟩
  · change x + (x + y) = y
    rw [← add_assoc, bool, zero_add]
  · change y + (x + y) = x
    rw [add_comm x y, ← add_assoc, bool, zero_add]

include translations

omit [IsTopologicalAddGroup G] in
/-- The image of zero determines a translation. -/
theorem apply_eq_add_zero (e : G ≃ₜ G) (x : G) : e x = x + e 0 := by
  obtain ⟨a, ha⟩ := translations e
  rw [ha x, ha 0, zero_add]

/-- The action on points is sharply transitive. -/
theorem uniquelyHomogeneous : UniquelyHomogeneousSpace G := by
  refine ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), ?_, ?_⟩⟩
  · exact add_sub_cancel x y
  · intro e he
    obtain ⟨a, ha⟩ := translations e
    apply Homeomorph.ext
    intro z
    change e z = z + (y - x)
    rw [ha, ← he, ha x, add_sub_cancel_left]

omit [IsTopologicalAddGroup G] in
/-- All homeomorphisms commute. -/
theorem abelian : AbelianHomeomorphismGroup G := by
  refine ⟨fun e f ↦ Homeomorph.ext fun x ↦ ?_⟩
  change f (e x) = e (f x)
  obtain ⟨a, ha⟩ := translations e
  obtain ⟨b, hb⟩ := translations f
  rw [hb, ha, ha, hb, add_right_comm]

include bool in
omit [IsTopologicalAddGroup G] in
/-- Every homeomorphism squares to the identity. -/
theorem torsion : TorsionHomeomorphismGroup G := by
  refine ⟨fun e ↦ ⟨2, by decide, funext fun x ↦ ?_⟩⟩
  obtain ⟨a, ha⟩ := translations e
  change e (e x) = x
  rw [ha, ha x, add_assoc, bool, add_zero]

/-- Evaluation at zero is a homeomorphism for the compact-open topology. -/
def evalZeroHomeomorph :
    let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
    (G ≃ₜ G) ≃ₜ G := by
  let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
  exact
    { toFun := fun e ↦ e 0
      invFun := Homeomorph.addRight
      left_inv := fun e ↦ Homeomorph.ext fun x ↦ (apply_eq_add_zero translations e x).symm
      right_inv := fun a ↦ zero_add a
      continuous_toFun := by
        have h : Continuous (fun e : G ≃ₜ G ↦ e.toContinuousMap) := continuous_induced_dom
        exact (continuous_eval_const (F := C(G, G)) (0 : G)).comp h
      continuous_invFun := by
        rw [continuous_induced_rng]
        exact ContinuousMap.continuous_of_continuous_uncurry _ (continuous_snd.add continuous_fst) }

omit [IsTopologicalAddGroup G] in
/-- Van Mill §5. A topological automorphism fixes zero and is therefore trivial. -/
theorem automorphism_eq_id (e : G ≃ₜ+ G) (x : G) : e x = x := by
  have h : e x = x + e 0 := apply_eq_add_zero translations e.toHomeomorph x
  rwa [map_zero, add_zero] at h

/-- Van Mill §7. Evaluation at zero identifies the entire homeomorphism group,
with its compact-open topology, with the original topological group. -/
def evalZeroIso :
    let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
    (G ≃ₜ G) ≃ₜ* Multiplicative G := by
  let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
  exact
    { (evalZeroHomeomorph translations : (G ≃ₜ G) ≃ₜ Multiplicative G) with
      map_mul' := fun e f ↦ by
        change e (f 0) = e 0 + f 0
        exact (apply_eq_add_zero translations e (f 0)).trans (add_comm _ _) }

/-- Composition and inversion are continuous even without local compactness. -/
theorem compactOpenHomeoGroup : CompactOpenHomeoGroup G := by
  let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
  let e := evalZeroHomeomorph translations
  have h : Continuous (fun f : G ≃ₜ G ↦ f 0) := e.continuous
  refine ⟨?_, ?_⟩
  · apply (e.symm.continuous.comp ((h.comp continuous_fst).add (h.comp continuous_snd))).congr
    intro p
    apply e.injective
    rw [comp_apply, e.apply_symm_apply]
    exact (apply_eq_add_zero translations p.2 (p.1 0)).symm
  · apply (e.symm.continuous.comp h.neg).congr
    intro f
    apply e.injective
    rw [comp_apply, e.apply_symm_apply]
    change -(f 0) = f.symm 0
    apply f.injective
    rw [apply_eq_add_zero translations f, neg_add_cancel, f.apply_symm_apply]

omit translations [IsTopologicalAddGroup G]

omit [TopologicalSpace G] in
private theorem punctured_eq_id (p : G)
    (e : ({p}ᶜ : Set G) → ({p}ᶜ : Set G)) (a : G)
    (ha : ∀ x, (e x).val = x.val + a) : ∀ x, e x = x := by
  have hzero : a = 0 := by
    by_contra hn
    have hx : p - a ∈ ({p}ᶜ : Set G) := by
      change p - a ≠ p
      exact fun h ↦ hn (by simpa [h] using (sub_add_cancel p a))
    exact (e ⟨p - a, hx⟩).property ((ha _).trans (sub_add_cancel p a))
  exact fun x ↦ Subtype.ext <| (ha x).trans (by rw [hzero, add_zero])

omit [AddCommGroup G] in
private theorem extend_punctured (p : G)
    (e : ({p}ᶜ : Set G) → ({p}ᶜ : Set G)) (hc : Continuous e) :
    ∃ f : G → G, ContinuousOn f {p}ᶜ ∧ ∀ x, f x.val = (e x).val := by
  classical
  let D : Set G := {p}ᶜ
  let f : G → G := fun x ↦ if h : x ∈ D then e ⟨x, h⟩ else p
  have he : ∀ x : D, f x = e x := fun x ↦ dite_eq_left x.property
  refine ⟨f, ?_, he⟩
  rw [continuousOn_iff_continuous_domRestrict]
  exact (continuous_subtypeVal.comp hc).congr fun x ↦ (he x).symm

/-- Van Mill's Theorem 6.1. A translation preserving the complement of one point must
fix the missing point. -/
theorem punctured_rigid
    (extend : ∀ A : Set G, A.Countable → ∀ f : G → G, ContinuousOn f Aᶜ →
      Set.InjOn f Aᶜ → ∃ a : G, ∀ x ∈ Aᶜ, f x = x + a)
    (p : G) : RigidSpace ({p}ᶜ : Set G) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨f, hc, he⟩ := extend_punctured p e e.continuous
  have hi : Set.InjOn f {p}ᶜ := by
    intro x hx y hy h
    exact congrArg Subtype.val <| e.injective <| Subtype.ext <|
      (he ⟨x, hx⟩).symm.trans (h.trans (he ⟨y, hy⟩))
  obtain ⟨a, ha⟩ := extend {p} (countable_singleton p) f hc hi
  exact Homeomorph.ext (punctured_eq_id p e a fun x ↦ (he x).symm.trans (ha x x.property))

/-- The strengthening following Theorem 6.1. A constant-or-translation dichotomy
on cocountable domains makes each punctured space rigid even for nonconstant
continuous self-maps. -/
theorem punctured_constant_or_id
    (extend : ∀ A : Set G, A.Countable → ∀ f : G → G, ContinuousOn f Aᶜ →
      (∃ a : G, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a : G, ∀ x ∈ Aᶜ, f x = x + a)
    (p : G) (e : ({p}ᶜ : Set G) → ({p}ᶜ : Set G)) (hc : Continuous e) :
    (∀ x y, e x = e y) ∨ e = id := by
  obtain ⟨f, hf, he⟩ := extend_punctured p e hc
  rcases extend {p} (countable_singleton p) f hf with ⟨a, ha⟩ | ⟨a, ha⟩
  · have h : ∀ x, (e x).val = a := fun x ↦ (he x).symm.trans (ha x x.property)
    exact Or.inl fun x y ↦ Subtype.ext ((h x).trans (h y).symm)
  · exact Or.inr (funext (punctured_eq_id p e a fun x ↦ (he x).symm.trans (ha x x.property)))

end Group

/-- A proper subgroup meeting every uncountable closed set has only countable compacta.
Translate a putative uncountable compactum into another coset. -/
theorem compact_countable {X : Type} [TopologicalSpace X] [AddCommGroup X]
    [IsTopologicalAddGroup X] [T2Space X] (H : AddSubgroup X)
    (hproper : (H : Set X) ≠ Set.univ)
    (hhit : ∀ K : Set X, IsClosed K → ¬K.Countable → (K ∩ (H : Set X)).Nonempty) :
    ∀ K : Set H, IsCompact K → K.Countable := by
  intro K hk
  by_contra hu
  apply hproper
  refine eq_univ_of_forall fun x ↦ ?_
  let f : H → X := fun y ↦ y.val + x
  have hf : Continuous f := continuous_subtypeVal.add continuous_const
  have hi : Injective f := fun _ _ h ↦ Subtype.ext (add_right_cancel h)
  have huc : ¬(f '' K).Countable :=
    fun hc ↦ hu (countable_of_injective_of_countable_image hi.injOn hc)
  obtain ⟨_, ⟨y, _, rfl⟩, hy⟩ := hhit _ (hk.image hf).isClosed huc
  simpa [f] using H.sub_mem hy y.property

section Compacta

variable {G : Type} [TopologicalSpace G] [MetrizableSpace G]
  (hcompact : ∀ K : Set G, IsCompact K → K.Countable)

include hcompact

/-- Countability of compacta excludes nondegenerate subcontinua. -/
theorem punctiform : PunctiformSpace G :=
  ⟨fun K hk hp ↦ (hcompact K hk).isTotallyDisconnected K (Subset.refl K) hp⟩

/-- In particular no two distinct points are joined by a path. -/
theorem totallyPathDisconnected : TotallyPathDisconnectedSpace G := by
  let := punctiform hcompact
  exact PolishSpaces.punctiform_totallyPathDisconnected

variable [ConnectedSpace G] [Nontrivial G]

omit hcompact in
/-- A connected metrizable space with two distinct points is uncountable. -/
theorem not_countable : ¬Countable G := by
  intro h
  exact not_subsingleton G ⟨fun x y ↦ isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y)⟩

/-- Countably many compacta cannot cover the space. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace G := by
  intro h
  apply not_countable (G := G)
  rw [← countable_univ_iff, ← iUnion_compactCovering G]
  exact countable_iUnion fun n ↦ hcompact _ (isCompact_compactCovering G n)

/-- The whole space cannot be compact. -/
theorem not_compact : ¬CompactSpace G := by
  intro h
  exact not_sigmaCompact hcompact inferInstance

/-- A Polish space with these properties would contain a compact Cantor copy. -/
theorem not_polish : ¬PolishSpace G := by
  intro h
  have hu : ¬(univ : Set G).Countable := fun hc ↦ not_countable (countable_univ_iff.mp hc)
  obtain ⟨f, _, hc, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hu
  have hr := hcompact _ (isCompact_range hc)
  have hcard : #(ℕ → Bool) = 𝔠 := by simp
  have : Countable (ℕ → Bool) := countable_univ_iff.mp (by simpa using hr.preimage hi)
  have hle := Cardinal.mk_le_aleph0 (α := ℕ → Bool)
  rw [hcard] at hle
  exact aleph0_lt_continuum.not_ge hle

/-- A second-countable such space has no compatible complete metric. -/
theorem not_completelyMetrizable [SecondCountableTopology G] :
    ¬IsCompletelyMetrizableSpace G := by
  intro h
  exact not_polish hcompact inferInstance

end Compacta

section Negatives

variable {G : Type} [TopologicalSpace G] [Nontrivial G] [ConnectedSpace G]

/-- A connected nontrivial space is not discrete. -/
theorem not_discrete : ¬DiscreteTopology G := by
  intro h
  exact not_subsingleton G ⟨fun x y ↦ isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y)⟩

variable [AddCommGroup G] [IsTopologicalAddGroup G]
  (bool : ∀ x : G, x + x = 0)
  (translations : ∀ e : G ≃ₜ G, ∃ a : G, ∀ x, e x = x + a)

omit [ConnectedSpace G] in
/-- Nonzero translations have no fixed points. -/
theorem not_hfpp : ¬HomeomorphismFixedPointProperty G := by
  intro h
  let := admitsTopologicalGroupStructure (G := G)
  exact not_subsingleton G HomeoGroups.admitsGroup_hfpp_subsingleton

/-- Distinct points give distinct translations. -/
theorem not_countableHomeomorphismGroup [MetrizableSpace G] :
    ¬CountableHomeomorphismGroup G := by
  intro h
  have hc := CountableHomeomorphismGroup.out (X := G)
  have hr := countable_range (fun e : G ≃ₜ G ↦ e 0)
  apply not_countable (G := G)
  refine countable_univ_iff.mp (hr.mono fun x _ ↦ ?_)
  exact ⟨Homeomorph.addRight x, zero_add x⟩

omit [IsTopologicalAddGroup G]

variable [T2Space G]

include translations

/-- Sharp transitivity rules out strong local homogeneity here. -/
theorem not_slh : ¬StronglyLocallyHomogeneousSpace G := by
  intro h
  let := abelian translations
  exact not_discrete (G := G) HomeoGroups.slh_abelian_t0_discrete

/-- The action cannot be doubly transitive. -/
theorem not_stronglyTwoHomogeneous : ¬StronglyTwoHomogeneousSpace G := by
  intro h
  let := abelian translations
  exact not_discrete (G := G) HomeoGroups.stronglyTwoHomogeneous_abelian_t0_discrete

omit [T2Space G] in
include bool in
/-- An involution cannot carry a countable dense set onto a proper superset. -/
theorem not_cdh [MetrizableSpace G] [SecondCountableTopology G] :
    ¬CountableDenseHomogeneousSpace G := by
  intro h
  obtain ⟨D, hc, hd⟩ := SeparableSpace.exists_countable_dense (α := G)
  obtain ⟨p, hp⟩ : ∃ p, p ∉ D := by
    by_contra! hn
    exact not_countable (G := G) (countable_univ_iff.mp (hc.mono fun x _ ↦ hn x))
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out D (insert p D) hc hd (hc.insert p)
    (hd.mono (subset_insert p D))
  obtain ⟨a, ha⟩ := translations e
  obtain ⟨x, hx, hxp⟩ := show p ∈ e '' D by rw [he]; exact mem_insert p D
  obtain ⟨y, hy, hyx⟩ := show x ∈ e '' D by
    rw [he]
    exact mem_insert_of_mem p hx
  have hpy : p = y := by rw [← hxp, ← hyx, ha, ha y, add_assoc, bool, add_zero]
  exact hp (hpy.symm ▸ hy)

end Negatives

end TopologyByExample.VanMillProfile

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.VanMill.General
section _Consolidated_012

/-!
# Van Mill's theorem for general Polish Boolean groups

The joining hypothesis of Remark 3.6 in van Mill's *A topological group having no
homeomorphisms other than translations* lets us bypass countable sets of forbidden
points. This suffices both to obtain connectedness and, under the local version,
to obtain local connectedness. The argument applies to each trace meeting all
uncountable closed sets, including those left after small deletions from the subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.VanMill

variable {G : Type} [TopologicalSpace G]

/-- Any two points in `V` can be joined inside `W` avoiding a prescribed countable
set of other points. -/
def JoinsAvoiding (V W : Set G) : Prop :=
  ∀ x ∈ V, ∀ y ∈ V, ∀ K : Set G, K.Countable → x ∉ K → y ∉ K →
    ∃ C : Set G, C ⊆ W ∧ x ∈ C ∧ y ∈ C ∧ IsPreconnected C ∧ Disjoint C K

/-- A family of continuum many connected sets joining the endpoints inside `W`,
pairwise disjoint outside the two endpoints. -/
def ManyJoins (V W : Set G) : Prop :=
  ∀ x ∈ V, ∀ y ∈ V, x ≠ y → ∃ C : ℝ → Set G,
    (∀ i, C i ⊆ W ∧ x ∈ C i ∧ y ∈ C i ∧ IsPreconnected (C i)) ∧
      ∀ i j, i ≠ j → C i ∩ C j ⊆ {x, y}

/-- Van Mill's family of subcontinua in Remark 3.6 supplies the avoidance hypothesis.
Compactness of the connecting sets is unnecessary. -/
theorem ManyJoins.avoiding {V W : Set G} (hm : ManyJoins V W) (hs : V ⊆ W) :
    JoinsAvoiding V W := by
  intro x hx y hy K hk hnx hny
  by_cases he : x = y
  · subst y
    exact ⟨{x}, singleton_subset_iff.mpr (hs hx), rfl, rfl, isPreconnected_singleton,
      disjoint_singleton_left.mpr hnx⟩
  obtain ⟨C, hc, hd⟩ := hm x hx y hy he
  suffices ∃ i, Disjoint (C i) K by
    obtain ⟨i, hi⟩ := this
    exact ⟨C i, (hc i).1, (hc i).2.1, (hc i).2.2.1, (hc i).2.2.2, hi⟩
  by_contra! hn
  choose f hf using fun i ↦ not_disjoint_iff.mp (hn i)
  have hi : Function.Injective f := by
    intro i j hij
    by_contra h
    rcases hd i j h ⟨(hf i).1, hij.symm ▸ (hf j).1⟩ with hix | hiy
    · exact hnx ((show f i = x from hix) ▸ (hf i).2)
    · exact hny ((show f i = y from hiy) ▸ (hf i).2)
  have hle : #ℝ ≤ #K := mk_le_of_injective (f := fun i ↦ (⟨f i, (hf i).2⟩ : K))
    fun i j h ↦ hi (congrArg Subtype.val h)
  rw [mk_real] at hle
  exact aleph0_lt_continuum.not_ge (hle.trans (le_aleph0_iff_set_countable.mpr hk))

/-- Each neighbourhood contains a smaller open neighbourhood in which endpoints
can be joined in the original neighbourhood while bypassing countably many points. -/
def LocalJoinsAvoiding (G : Type) [TopologicalSpace G] : Prop :=
  ∀ W : Set G, IsOpen W → ∀ x ∈ W, ∃ V : Set G,
    IsOpen V ∧ x ∈ V ∧ V ⊆ W ∧ JoinsAvoiding V W

/-- The ambient space is locally connected under the local condition. -/
theorem LocalJoinsAvoiding.locallyConnected (h : LocalJoinsAvoiding G) :
    LocallyConnectedSpace G := by
  apply locallyConnectedSpace_iff_connectedComponentIn_open.mpr
  intro W hw x _
  rw [isOpen_iff_mem_nhds]
  intro y hy
  rw [connectedComponentIn_eq hy]
  obtain ⟨V, hv, hyv, -, hj⟩ := h W hw y (connectedComponentIn_subset W x hy)
  refine Filter.mem_of_superset (hv.mem_nhds hyv) fun z hz ↦ ?_
  obtain ⟨C, hs, hyc, hzc, hc, -⟩ :=
    hj y hyv z hz ∅ countable_empty (notMem_empty y) (notMem_empty z)
  exact hc.subset_connectedComponentIn hyc hs hzc

variable [PolishSpace G] [Nontrivial G] [ConnectedSpace G]

/-- In a separation of the trace, no endpoints on opposite sides can be joined
around the countable set missed by the two ambient open sets. -/
private theorem sides {S W a b : Set G} (hit : Hits S) (hw : IsOpen W)
    (ha : IsOpen a) (hb : IsOpen b) (hcov : W ∩ S ⊆ a ∪ b)
    (hn : ¬(W ∩ S ∩ (a ∩ b)).Nonempty) {V : Set G}
    (hj : JoinsAvoiding V W) : V ⊆ aᶜ ∨ V ⊆ bᶜ := by
  by_contra! h
  obtain ⟨x, hx, hxa⟩ := not_subset.mp h.1
  obtain ⟨y, hy, hyb⟩ := not_subset.mp h.2
  have hax : x ∈ a := not_not.mp hxa
  have hby : y ∈ b := not_not.mp hyb
  obtain ⟨C, hcw, hxc, hyc, hc, hd⟩ := hj x hx y hy _ (hit.small hw (ha.union hb) hcov)
    (fun he ↦ he.2 (Or.inl hax)) (fun he ↦ he.2 (Or.inr hby))
  have hsub : C ⊆ a ∪ b := by
    intro z hz
    by_contra he
    exact disjoint_left.mp hd hz ⟨hcw hz, he⟩
  obtain ⟨z, hz, hab⟩ := hc a b ha hb hsub ⟨x, hxc, hax⟩ ⟨y, hyc, hby⟩
  obtain ⟨t, ⟨ht, ht'⟩, hts⟩ := hit.dense.inter_open_nonempty _
    (hw.inter (ha.inter hb)) ⟨z, hcw hz, hab⟩
  exact hn ⟨t, ⟨ht, hts⟩, ht'⟩

/-- Global avoidance makes every trace meeting all uncountable closed sets connected. -/
theorem Hits.preconnected_of_avoiding {S : Set G} (hit : Hits S)
    (h : JoinsAvoiding Set.univ (Set.univ : Set G)) : IsPreconnected S := by
  intro a b ha hb hcov hna hnb
  by_contra hn
  rw [← univ_inter S] at hcov hn
  rcases sides hit isOpen_univ ha hb hcov hn h with he | he
  · obtain ⟨x, -, hx⟩ := hna
    exact he (mem_univ x) hx
  · obtain ⟨y, -, hy⟩ := hnb
    exact he (mem_univ y) hy

/-- Under local avoidance every connected open set has a connected trace. -/
theorem Hits.preconnected_inter_of_avoiding {S W : Set G} (hit : Hits S)
    (h : LocalJoinsAvoiding G) (hw : IsOpen W) (hc : IsPreconnected W) :
    IsPreconnected (W ∩ S) := by
  intro a b ha hb hcov hna hnb
  by_contra hn
  have cover : W ⊆ interior aᶜ ∪ interior bᶜ := by
    intro z hz
    obtain ⟨V, hv, hzv, -, hj⟩ := h W hw z hz
    rcases sides hit hw ha hb hcov hn hj with he | he
    · exact Or.inl (interior_maximal he hv hzv)
    · exact Or.inr (interior_maximal he hv hzv)
  obtain ⟨x, ⟨hx, -⟩, hxa⟩ := hna
  obtain ⟨y, ⟨hy, -⟩, hyb⟩ := hnb
  have hx' := (cover hx).resolve_left fun ht ↦ interior_subset ht hxa
  have hy' := (cover hy).resolve_right fun ht ↦ interior_subset ht hyb
  obtain ⟨z, hz, hz'⟩ := hc _ _ isOpen_interior isOpen_interior cover ⟨y, hy, hy'⟩ ⟨x, hx, hx'⟩
  obtain ⟨t, ⟨ht, hta, htb⟩, hts⟩ := hit.dense.inter_open_nonempty _
    (hw.inter (isOpen_interior.inter isOpen_interior)) ⟨z, hz, hz'⟩
  exact (hcov ⟨ht, hts⟩).elim (interior_subset hta) (interior_subset htb)

/-- Local connectedness of the trace follows by restricting connected open neighbourhoods. -/
theorem Hits.local_of_avoiding {S : Set G} (hit : Hits S) (h : LocalJoinsAvoiding G) :
    LocallyConnectedSpace S := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x W hw
  obtain ⟨A, ha, hao, hx⟩ := mem_nhds_iff.mp hw
  obtain ⟨B, hb, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hao
  obtain ⟨U, hu, ho, hxu, hcu⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h.locallyConnected
      x.val B (hb.mem_nhds hx)
  have hym : x ∈ Subtype.val ⁻¹' U := hxu
  refine ⟨_, (preimage_mono hu).trans ha, ho.preimage continuous_subtypeVal,
    hym, ⟨x, hym⟩, IsInducing.subtypeVal.isPreconnected_image.mp ?_⟩
  rw [image_preimage_eq_inter_range, Subtype.range_val]
  exact hit.preconnected_inter_of_avoiding h ho hcu.2

omit [ConnectedSpace G] [PolishSpace G] in
/-- Global avoidance in particular implies ambient connectedness. -/
theorem JoinsAvoiding.connectedSpace
    (h : JoinsAvoiding Set.univ (Set.univ : Set G)) : ConnectedSpace G := by
  refine { toNonempty := inferInstance, isPreconnected_univ := isPreconnected_of_forall_pair ?_ }
  intro x hx y hy
  obtain ⟨C, hs, hxc, hyc, hc, -⟩ :=
    h x hx y hy ∅ countable_empty (notMem_empty x) (notMem_empty y)
  exact ⟨C, hs, hxc, hyc, hc⟩

omit [ConnectedSpace G]

variable [AddCommGroup G] [IsTopologicalAddGroup G]

/-- Van Mill's Theorem 3.1 with the countable avoidance criterion. The same subgroup
has the extension property of §3.3, and all its one-point deletions are rigid. -/
theorem exists_translation_subgroup (hG : ∀ x : G, x + x = 0)
    (h : JoinsAvoiding Set.univ (Set.univ : Set G)) :
    ∃ H : AddSubgroup G, H ≠ ⊤ ∧ Dense (H : Set G) ∧ ConnectedSpace H ∧
      (LocalJoinsAvoiding G → LocallyConnectedSpace H) ∧
      (∀ e : H ≃ₜ H, ∃ a : H, ∀ x, e x = x + a) ∧
      (∀ p : H, RigidSpace ({p}ᶜ : Set H)) ∧
      ∀ A : Set H, A.Countable → ∀ f : H → H, ContinuousOn f Aᶜ →
        (∀ y, {x | x ∈ Aᶜ ∧ f x = y}.Countable) → ∃ a : H, ∀ x ∈ Aᶜ, f x = x + a := by
  have := h.connectedSpace
  have hcard : #G = 𝔠 := by
    refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
    simpa using large_open (isOpen_univ (X := G)) univ_nonempty
  obtain ⟨H, hproper, hhit, hdiag⟩ := coded hG hcard
  have ht {A : Set H} (ha : #A < 𝔠) : Hits (Subtype.val '' Aᶜ : Set G) := by
    intro K hk hn
    by_contra he
    have hs : K ∩ (H : Set G) ⊆ Subtype.val '' A := by
      intro x hx
      refine ⟨⟨x, hx.2⟩, ?_, rfl⟩
      by_contra hA
      exact he ⟨x, hx.1, ⟨x, hx.2⟩, hA, rfl⟩
    exact ha.not_ge ((hhit K hk hn).ge.trans ((mk_le_mk_of_subset hs).trans mk_image_le))
  have hit : Hits (H : Set G) := by
    have ht' := ht (A := ∅) (mk_le_aleph0.trans_lt aleph0_lt_continuum)
    rw [compl_empty, image_univ, Subtype.range_val] at ht'
    exact ht'
  have hd {A : Set H} (ha : #A < 𝔠) : Dense Aᶜ ∧ IsPreconnected Aᶜ :=
    ⟨IsInducing.subtypeVal.dense_iff.mpr fun x ↦ (ht ha).dense x.val,
      IsInducing.subtypeVal.isPreconnected_image.mp ((ht ha).preconnected_of_avoiding h)⟩
  have hconn : ConnectedSpace H := by
    have hc := (hd (A := ∅) (mk_le_aleph0.trans_lt aleph0_lt_continuum)).2
    rw [compl_empty] at hc
    exact { toNonempty := inferInstance, isPreconnected_univ := hc }
  have hbool : ∀ x : H, x + x = 0 := fun x ↦ Subtype.ext (hG x)
  have : MetrizableSpace H := IsEmbedding.subtypeVal.metrizableSpace
  have he (A : Set H) (ha : A.Countable) (f : H → H) (hf : ContinuousOn f Aᶜ)
      (hc : ∀ y, {x | x ∈ Aᶜ ∧ f x = y}.Countable) : ∃ a : H, ∀ x ∈ Aᶜ, f x = x + a :=
    extend_of_small hbool hd A ha f hf hc (hdiag A ha f hf)
  have hi (A : Set H) (ha : A.Countable) (f : H → H) (hf : ContinuousOn f Aᶜ)
      (hinj : InjOn f Aᶜ) : ∃ a : H, ∀ x ∈ Aᶜ, f x = x + a :=
    he A ha f hf fun _ ↦ Set.Subsingleton.countable
      fun _ hx _ hy ↦ hinj hx.1 hy.1 (hx.2.trans hy.2.symm)
  refine ⟨H, hproper, hit.dense, hconn, hit.local_of_avoiding, ?_,
    VanMillProfile.punctured_rigid hi, he⟩
  intro e
  obtain ⟨a, ha⟩ := hi ∅ countable_empty e e.continuous.continuousOn e.injective.injOn
  exact ⟨a, fun x ↦ ha x (by simp)⟩

/-- Van Mill's Theorem 3.1 in the form of Remark 3.6, using a continuum of joining
sets disjoint apart from their endpoints in place of a disc. -/
theorem exists_translation_subgroup_of_manyJoins (hG : ∀ x : G, x + x = 0)
    (h : ManyJoins Set.univ (Set.univ : Set G)) :
    ∃ H : AddSubgroup G, Dense (H : Set G) ∧ ConnectedSpace H ∧
      (∀ e : H ≃ₜ H, ∃ a : H, ∀ x, e x = x + a) ∧
      ((∀ W : Set G, IsOpen W → ∀ x ∈ W, ∃ V : Set G,
        IsOpen V ∧ x ∈ V ∧ V ⊆ W ∧ ManyJoins V W) → LocallyConnectedSpace H) := by
  obtain ⟨H, -, hd, hc, hl, he, -⟩ := exists_translation_subgroup hG (h.avoiding subset_rfl)
  refine ⟨H, hd, hc, he, fun hf ↦ hl ?_⟩
  intro W hw x hx
  obtain ⟨V, hv, hxv, hs, hm⟩ := hf W hw x hx
  exact ⟨V, hv, hxv, hs, hm.avoiding hs⟩

end TopologyByExample.VanMill

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.VanMill.Main
section _Consolidated_013

/-!
# Van Mill's translation group and its rigid puncture

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

open VanMillProfile

/-- The two defining properties of the chosen proper subgroup. -/
theorem construction : subgroup ≠ ⊤ ∧
    (∀ K : Set Plane, IsClosed K → ¬ K.Countable → #↥(K ∩ (subgroup : Set Plane)) = 𝔠) ∧
    ∀ A : Set Carrier, A.Countable → ∀ f : Carrier → Carrier, ContinuousOn f Aᶜ →
      ∃ S : Set Carrier, #S < 𝔠 ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S :=
  (coded twice size_plane).choose_spec

/-- The injective special case of the extension theorem. -/
theorem extend_injection (A : Set Carrier) (ha : A.Countable) (f : Carrier → Carrier)
    (hf : ContinuousOn f Aᶜ) (hi : InjOn f Aᶜ) :
    ∃ a : Carrier, ∀ x ∈ Aᶜ, f x = x + a :=
  extend A ha f hf fun _ ↦ Set.Subsingleton.countable
    fun _ hx _ hy ↦ hi hx.1 hy.1 (hx.2.trans hy.2.symm)

/-- Van Mill's Theorem 3.1 for the constructed group. -/
theorem translations (e : Carrier ≃ₜ Carrier) : ∃ a : Carrier, ∀ x, e x = x + a := by
  obtain ⟨a, ha⟩ := extend_injection ∅ countable_empty e e.continuous.continuousOn
    e.injective.injOn
  exact ⟨a, fun x ↦ ha x (by simp)⟩

/-- Under CH the countability assumption on fibres can be dropped at the
cost of allowing constant maps (van Mill's Theorem 4.1). -/
theorem dichotomy (ch : continuum.{0} = aleph 1) (A : Set Carrier) (ha : A.Countable)
    (f : Carrier → Carrier) (hf : ContinuousOn f Aᶜ) :
    (∃ a, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a, ∀ x ∈ Aᶜ, f x = x + a :=
  constant_or_translation_of_ch subgroup (fun _ ↦ meets_gdelta_of_meets_closed hits)
    dense_grid boolean (coded twice size_plane).choose_spec.2.2 ch A ha f hf

/-- Topological automorphisms are trivial. -/
theorem automorphism (e : Carrier ≃ₜ+ Carrier) : ∀ x, e x = x :=
  automorphism_eq_id translations e

/-- The compact-open group is isomorphic to the original group. -/
def evaluation :
    let : TopologicalSpace (Carrier ≃ₜ Carrier) := compactOpenHomeoTopology Carrier
    (Carrier ≃ₜ Carrier) ≃ₜ* Multiplicative Carrier :=
  evalZeroIso translations

/-- The topological group of homeomorphisms recovers the space. -/
theorem evaluation_iso :
    let : TopologicalSpace (Carrier ≃ₜ Carrier) := compactOpenHomeoTopology Carrier
    Nonempty ((Carrier ≃ₜ Carrier) ≃ₜ* Multiplicative Carrier) := ⟨evaluation⟩

/-- The self-map case of Theorem 4.1. -/
theorem self_maps (ch : continuum.{0} = aleph 1) (f : Carrier → Carrier) (hf : Continuous f) :
    (∃ a, ∀ x, f x = a) ∨ ∃ a, ∀ x, f x = x + a := by
  simpa using dichotomy ch ∅ countable_empty f hf.continuousOn

/-- Every compact subset is countable. -/
theorem small_compact : ∀ K : Set Carrier, IsCompact K → K.Countable :=
  compact_countable subgroup
    (fun he ↦ (coded twice size_plane).choose_spec.1 (SetLike.coe_injective he)) hits

instance : SecondCountableTopology Carrier :=
  IsEmbedding.subtypeVal.secondCountableTopology
instance : PunctiformSpace Carrier := punctiform small_compact
instance : AdmitsTopologicalGroupStructure Carrier := admitsTopologicalGroupStructure
instance : UniquelyHomogeneousSpace Carrier := uniquelyHomogeneous translations
instance : CompactOpenHomeoGroup Carrier := compactOpenHomeoGroup translations
instance : TorsionHomeomorphismGroup Carrier := torsion boolean translations
instance : AbelianHomeomorphismGroup Carrier := abelian translations
instance : BihomogeneousSpace Carrier := bihomogeneous boolean

/-- This transitive group of involutions is uncountable. -/
theorem uncountable_group : ¬CountableHomeomorphismGroup Carrier :=
  not_countableHomeomorphismGroup

/-- The group has size continuum. -/
theorem cardinality : #(Carrier ≃ₜ Carrier) = 𝔠 := by
  obtain ⟨x, y, hn⟩ := exists_pair_ne Carrier
  let : TopologicalSpace (Carrier ≃ₜ Carrier) := compactOpenHomeoTopology Carrier
  rw [mk_congr (evalZeroHomeomorph translations).toEquiv]
  refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
  simpa using large_connected isPreconnected_univ (mem_univ x) (mem_univ y) hn

/-- A dense connected complement cannot be totally disconnected. -/
private theorem no_dispersion {Y : Type} [TopologicalSpace Y] [T1Space Y] [Nontrivial Y]
    (h : ∀ A : Set Y, A.Countable → Dense Aᶜ ∧ IsPreconnected Aᶜ) :
    ¬HasCountableDispersionSet Y := by
  rintro ⟨A, ha, hd⟩
  obtain ⟨dens, conn⟩ := h A ha
  have hs := hd _ Subset.rfl conn
  have hu := hs.isClosed.closure_eq.symm.trans dens.closure_eq
  rw [hu] at hs
  exact not_subsingleton Y ⟨fun x y ↦ hs (mem_univ x) (mem_univ y)⟩

/-- No countable deletion disperses the group. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Carrier :=
  no_dispersion fun _ ha ↦ deletion
    ((le_aleph0_iff_set_countable.mpr ha).trans_lt aleph0_lt_continuum)

/-- Theorem 6.1 holds at every point. -/
theorem rigid_compl (p : Carrier) : RigidSpace ({p}ᶜ : Set Carrier) :=
  punctured_rigid extend_injection p

/-- The rigid space obtained by removing the identity. -/
abbrev Punctured := ↥({0}ᶜ : Set Carrier)

namespace Punctured

instance : RigidSpace Punctured := rigid_compl 0

instance : ConnectedSpace Punctured :=
  isConnected_iff_connectedSpace.mp
    (let h := deletion (A := {0}) (mk_le_aleph0.trans_lt aleph0_lt_continuum)
     ⟨h.1.nonempty, h.2⟩)

instance : LocallyConnectedSpace Punctured := isOpen_compl_singleton.locallyConnectedSpace
instance : BaireSpace Punctured := baireSpace_open_of_meets_closed hits isOpen_compl_singleton
instance : PunctiformSpace Punctured := punctiform fun _ hk ↦
  countable_of_injective_of_countable_image Subtype.val_injective.injOn
    (small_compact _ (hk.image continuous_subtypeVal))

instance : Nontrivial Punctured := by
  obtain ⟨x, hx⟩ := (deletion (A := {0}) (mk_le_aleph0.trans_lt aleph0_lt_continuum)).1.nonempty
  obtain ⟨y, hy⟩ := (deletion (A := {0, x}) (mk_le_aleph0.trans_lt aleph0_lt_continuum)).1.nonempty
  exact ⟨⟨x, hx⟩, ⟨y, fun h ↦ hy (Or.inl h)⟩, fun e ↦ hy
    (Or.inr (congrArg Subtype.val e.symm))⟩

/-- The puncture also withstands any countable deletion. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Punctured := by
  apply no_dispersion
  intro A ha
  have he : Subtype.val '' Aᶜ = (insert 0 (Subtype.val '' A) : Set Carrier)ᶜ := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩ (hz | ⟨z, hz, he⟩)
      · exact y.property hz
      · exact hy (Subtype.val_injective he ▸ hz)
    · intro hx
      exact ⟨⟨x, fun he ↦ hx (Or.inl he)⟩, fun h ↦ hx (Or.inr ⟨_, h, rfl⟩), rfl⟩
  obtain ⟨hd, hc⟩ := deletion ((le_aleph0_iff_set_countable.mpr
    ((ha.image Subtype.val).insert 0)).trans_lt aleph0_lt_continuum)
  rw [← he] at hd hc
  exact ⟨IsInducing.subtypeVal.dense_iff.mpr fun x ↦ hd x.val,
    IsInducing.subtypeVal.isPreconnected_image.mp hc⟩

/-- Under CH a continuous self-map of the puncture is constant or the identity. -/
theorem constant_or_id (ch : continuum.{0} = aleph 1)
    (f : Punctured → Punctured) (hf : Continuous f) :
    (∀ x y, f x = f y) ∨ f = id :=
  punctured_constant_or_id (dichotomy ch) 0 f hf

end Punctured
end TopologyByExample.VanMill

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.VanMill.Powers
section _Consolidated_014

/-!
# Dimension of the group and its puncture

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

/-- The countable power contains a closed copy of the Hilbert cube. -/
theorem factor_power : ¬WeaklyInfiniteDimensionalSpace (ℕ → Factor) := by
  apply PolishSpaces.piNat_not_weaklyInfiniteDimensional_of_not_totallyPathDisconnected
  intro h
  obtain ⟨x, y, hn⟩ := exists_pair_ne Factor
  exact hn (h.eq_of_joined x y (PathConnectedSpace.joined x y))

/-- The subgroup is strongly infinite-dimensional. -/
theorem not_weaklyInfiniteDimensional : ¬WeaklyInfiniteDimensionalSpace Carrier := by
  apply not_weaklyInfiniteDimensional_of_hits
    (f := (Subtype.val : Carrier → Plane)) IsInducing.subtypeVal _ factor_power
  rw [Subtype.range_val]
  exact hits

/-- The puncture remains strongly infinite-dimensional. -/
theorem Punctured.not_weaklyInfiniteDimensional :
    ¬WeaklyInfiniteDimensionalSpace Punctured := by
  apply not_weaklyInfiniteDimensional_of_hits
    (f := Subtype.val ∘ (Subtype.val : Punctured → Carrier))
    (IsInducing.subtypeVal.comp IsInducing.subtypeVal) _ factor_power
  rw [range_comp, Subtype.range_val]
  exact hits_compl (mk_le_aleph0.trans_lt aleph0_lt_continuum)

end TopologyByExample.VanMill

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.VanMill.Self
section _Consolidated_015

/-!
# Fixed points and H-space structures on a rigid puncture

If every continuous self-map is constant or the identity, a nonempty space has
the fixed-point property. On a totally path disconnected space the homotopy unit
of an H-space would be a strict unit. Left and right multiplication by points
other than that unit must be constant, with incompatible values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.VanMill

variable {X : Type} [TopologicalSpace X]
  (h : ∀ f : X → X, Continuous f → (∀ x y, f x = f y) ∨ f = id)

include h

/-- Constant maps fix their values and the identity fixes every point. -/
theorem fixedPointProperty_of_constant_or_id [Nonempty X] : FixedPointProperty X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  refine ⟨fun f hf ↦ ?_⟩
  rcases h f hf with hc | rfl
  · exact ⟨f x, hc (f x) x⟩
  · exact ⟨x, rfl⟩

/-- No nontrivial totally path disconnected space whose nonconstant continuous
self-maps are identities can be an H-space. -/
theorem not_admitsHSpaceStructure_of_constant_or_id [Nontrivial X]
    [TotallyPathDisconnectedSpace X] : ¬AdmitsHSpaceStructure X := by
  classical
  intro hX
  obtain ⟨H⟩ := hX.out
  obtain ⟨x, hx⟩ := exists_ne H.e
  have : Infinite X := by
    refine ⟨fun hfin ↦ ?_⟩
    let f : X → X := fun y ↦ if y = H.e then x else H.e
    obtain ⟨y, hy⟩ := (fixedPointProperty_of_constant_or_id h).out f continuous_of_discreteTopology
    by_cases he : y = H.e
    · exact hx (by simpa [f, he] using hy)
    · exact he (by simpa [f, he] using hy.symm)
  obtain ⟨y, hy⟩ := ((Set.finite_singleton H.e).insert x).exists_notMem
  have hl : H.hmul (x, H.e) = x :=
    TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨H.hmulE.toHomotopy.evalAt x⟩
  have hr : H.hmul (H.e, y) = y :=
    TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨H.eHmul.toHomotopy.evalAt y⟩
  have he : H.hmul (x, y) = x := by
    rcases h (fun z ↦ H.hmul (x, z))
        (H.hmul.continuous.comp (continuous_const.prodMk continuous_id)) with hc | hi
    · exact (hc y H.e).trans hl
    · exact (hx (hl.symm.trans (congrFun hi H.e))).elim
  rcases h (fun z ↦ H.hmul (z, y))
      (H.hmul.continuous.comp (continuous_id.prodMk continuous_const)) with hc | hi
  · exact hy (Or.inl (hr.symm.trans ((hc H.e x).trans he)))
  · exact hy (Or.inr (hr.symm.trans (congrFun hi H.e)))

end TopologyByExample.VanMill

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.VanMill.Maps
section _Consolidated_016

/-!
# A countable set of values and displacements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

/-- Extract a countable cover of the graph by constant and translation graphs. -/
theorem countable_cover (A : Set Carrier) (ha : A.Countable) (f : Carrier → Carrier)
    (hf : ContinuousOn f Aᶜ) :
    ∃ S : Set Carrier, S.Countable ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S := by
  let e : ↥Aᶜ → Plane := fun x ↦ x.val.val
  let u : ↥Aᶜ → Plane := fun x ↦ (f x.val).val
  let B := range (fun x ↦ (e x, u x))
  by_cases h : ∃ S : Set Plane, S.Countable ∧ ∀ x ∈ B, x.1 ∈ S ∨ x.2 ∈ S ∨ x.2 + x.1 ∈ S
  · obtain ⟨S, hs, hc⟩ := h
    let T : Set Carrier := Subtype.val ⁻¹' S
    have ht : T.Countable := hs.preimage Subtype.val_injective
    refine ⟨T ∪ f '' T, ht.union (ht.image _), fun x hx ↦ ?_⟩
    rcases hc _ (mem_range_self (f := fun x ↦ (e x, u x)) ⟨x, hx⟩) with h₁ | h₂ | h₃
    · exact Or.inl (Or.inr ⟨x, h₁, rfl⟩)
    · exact Or.inl (Or.inl h₂)
    · exact Or.inr (Or.inl h₃)
  obtain ⟨g, hg, hb, hp, hq, hr⟩ :=
    matching Prod.fst Prod.snd (fun x ↦ x.2 + x.1) continuous_fst continuous_snd
      (continuous_snd.add continuous_fst) B h
  let p := fun t ↦ (g t).1
  let q := fun t ↦ (g t).2
  let r := fun t ↦ q t + p t
  have hi : IsInducing e :=
    IsEmbedding.subtypeVal.isInducing.comp IsEmbedding.subtypeVal.isInducing
  have hu : Continuous u := continuous_subtypeVal.comp hf.domRestrict
  obtain ⟨F, hF, hgraph⟩ := (hi.prodMap (IsInducing.id (X := Plane))).isClosed_iff.mp
    hu.isClosed_graph
  have hs : B ⊆ F := by
    rintro _ ⟨x, rfl⟩
    change (x, u x) ∈ Prod.map e id ⁻¹' F
    rw [hgraph, Function.mem_graph]
  have agrees (t) (x : Carrier) (hx : x ∈ Aᶜ) (he : p t = x.val) :
      (f x).val = q t := by
    have hh : (p t, q t) ∈ F := closure_minimal hs hF (hb (mem_range_self t))
    rw [he] at hh
    change ((⟨x, hx⟩ : ↥Aᶜ), q t) ∈ Prod.map e id ⁻¹' F at hh
    rw [hgraph, Function.mem_graph] at hh
    exact hh
  obtain ⟨S, hS, hsmall⟩ := construction.2.2 A ha f hf
  let T : Set Plane := Subtype.val '' S
  let D := q ⁻¹' T ∪ r ⁻¹' T
  have ht : #T < 𝔠 := mk_image_le.trans_lt hS
  have hd : #D < 𝔠 := (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_le_continuum ((mk_preimage_of_injective q T hq).trans_lt ht)
      ((mk_preimage_of_injective r T hr).trans_lt ht))
  have sub : range p ∩ (subgroup : Set Plane) ⊆ Subtype.val '' A ∪ p '' D := by
    rintro _ ⟨⟨t, rfl⟩, hx⟩
    let x : Carrier := ⟨p t, hx⟩
    by_cases he : x ∈ A
    · exact Or.inl ⟨x, he, rfl⟩
    refine Or.inr ⟨t, ?_, rfl⟩
    have eq := agrees t x he rfl
    rcases hsmall x he with h₁ | h₂
    · exact Or.inl ⟨f x, h₁, eq⟩
    · exact Or.inr ⟨f x + x, h₂, congrArg (· + p t) eq⟩
  have hn : ¬(range p).Countable := by
    intro hc
    have he := le_aleph0_iff_set_countable.mpr hc
    have hp' : Function.Injective p := hp
    rw [mk_range_eq p hp', show #(ℕ → Bool) = 𝔠 by simp] at he
    exact aleph0_lt_continuum.not_ge he
  have hh := construction.2.1 _ (isCompact_range hg.fst).isClosed hn
  exact False.elim ((hh.ge.trans (mk_le_mk_of_subset sub)).not_gt
    ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
      ((le_aleph0_iff_set_countable.mpr (ha.image Subtype.val)).trans_lt aleph0_lt_continuum)
      (mk_image_le.trans_lt hd))))

/-- The constant-or-translation alternative follows without CH for this subgroup. -/
theorem classified (A : Set Carrier) (ha : A.Countable) (f : Carrier → Carrier)
    (hf : ContinuousOn f Aᶜ) :
    (∃ a, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a, ∀ x ∈ Aᶜ, f x = x + a := by
  obtain ⟨S, hs, hc⟩ := countable_cover A ha f hf
  exact constant_or_translation subgroup (fun _ ↦ meets_gdelta_of_meets_closed hits)
    dense_grid boolean A ha f hf S hs hc

/-- Only constants and the identity act continuously on the puncture. -/
theorem Punctured.classified (f : Punctured → Punctured) (hf : Continuous f) :
    (∀ x y, f x = f y) ∨ f = id :=
  VanMillProfile.punctured_constant_or_id TopologyByExample.VanMill.classified 0 f hf

/-- The rigid puncture has the fixed-point property for continuous maps. -/
theorem Punctured.fixedPointProperty : FixedPointProperty Punctured :=
  fixedPointProperty_of_constant_or_id Punctured.classified

/-- Removing the identity destroys even the possibility of an H-space structure. -/
theorem Punctured.not_hSpace : ¬AdmitsHSpaceStructure Punctured := by
  have : TotallyPathDisconnectedSpace Punctured :=
    PolishSpaces.punctiform_totallyPathDisconnected
  exact not_admitsHSpaceStructure_of_constant_or_id Punctured.classified

end TopologyByExample.VanMill

end

end _Consolidated_016

-- Source: TopologyByExample.Spaces.VanMill.All
section _Consolidated_017

/-!
# The complete profiles of van Mill's group and its puncture

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.VanMill

/-- Finitely many orbits and a torsion homeomorphism group do not imply
countability of that group, even for a connected metrizable space. -/
public theorem counterexample :
    T1Space Carrier ∧ FinitelyManyOrbitsSpace Carrier ∧ TorsionHomeomorphismGroup Carrier ∧
      ¬CountableHomeomorphismGroup Carrier := by
  have : HomogeneousSpace Carrier := HomeoGroups.uniquelyHomogeneous_homogeneous
  exact ⟨inferInstance, HomeoGroups.homogeneous_finitelyManyOrbits, inferInstance,
    uncountable_group⟩

end TopologyByExample.VanMill

end _Consolidated_017
