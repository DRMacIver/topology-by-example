/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Operators.ConsolidatedPart01
public import Mathlib.Topology.Algebra.Module.Cardinality
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.BingMetrization
public import TopologyByExample.Theorems.Realcompact
public import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.MysiorPlane
public import Mathlib.Topology.MetricSpace.Ultra.Basic
public import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Completeness and clopen separation

A clopen set and its complement witness separation of the two prescribed sets.
The strong zero-dimensionality condition only asks for this for zero sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology TopologicalSpace Set Filter Metric

namespace TopologyByExample

open ZeroSets

/-- Disjoint zero sets admit a clopen separator. -/
class StronglyZeroDimensionalSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- One clopen set and its complement suffice. -/
  out : ∀ A B : Set X, IsZeroSet A → IsZeroSet B → Disjoint A B →
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ B ⊆ Uᶜ

/-- Disjoint closed sets admit a clopen separator. -/
class UltranormalSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Separate closed sets by a clopen set. -/
  out : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ B ⊆ Uᶜ

/-- Existence of a compatible ultrametric. -/
class UltrametrizableSpace (X : Type*) [t : TopologicalSpace X] : Prop where
  /-- The distance satisfies the strong triangle inequality. -/
  out : ∃ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t ∧
    ∀ x y z, m.dist x z ≤ max (m.dist x y) (m.dist y z)

/-- Existence of a compatible complete uniformity, without a separation requirement. -/
class DieudonneCompleteSpace (X : Type*) [t : TopologicalSpace X] : Prop where
  /-- A complete uniformity inducing the given topology. -/
  out : ∃ u : UniformSpace X, u.toTopologicalSpace = t ∧ @CompleteSpace X u

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem strong_map (e : X ≃ₜ Y) [StronglyZeroDimensionalSpace X] :
    StronglyZeroDimensionalSpace Y := by
  constructor
  intro A B ha hb hd
  obtain ⟨f, hf, rfl⟩ := ha
  obtain ⟨g, hg, rfl⟩ := hb
  obtain ⟨U, hu, ha, hb⟩ := StronglyZeroDimensionalSpace.out _ _
    ⟨f ∘ e, hf.comp e.continuous, rfl⟩ ⟨g ∘ e, hg.comp e.continuous, rfl⟩
    (hd.preimage e)
  refine ⟨e.symm ⁻¹' U, hu.preimage e.symm.continuous, ?_, ?_⟩
  · simpa [preimage_preimage, Function.comp_def] using preimage_mono (f := e.symm) ha
  · simpa [preimage_preimage, Function.comp_def] using preimage_mono (f := e.symm) hb

/-- Strong zero-dimensionality is invariant under homeomorphism. -/
theorem Homeomorph.stronglyZeroDimensional_iff (e : X ≃ₜ Y) :
    StronglyZeroDimensionalSpace X ↔ StronglyZeroDimensionalSpace Y :=
  ⟨fun _ ↦ strong_map e, fun _ ↦ strong_map e.symm⟩

private theorem ultra_map (e : X ≃ₜ Y) [UltranormalSpace X] : UltranormalSpace Y := by
  constructor
  intro A B ha hb hd
  obtain ⟨U, hu, ha, hb⟩ := UltranormalSpace.out _ _
    (ha.preimage e.continuous) (hb.preimage e.continuous) (hd.preimage e)
  refine ⟨e.symm ⁻¹' U, hu.preimage e.symm.continuous, ?_, ?_⟩
  · simpa [preimage_preimage, Function.comp_def] using preimage_mono (f := e.symm) ha
  · simpa [preimage_preimage, Function.comp_def] using preimage_mono (f := e.symm) hb

/-- Ultranormality is invariant under homeomorphism. -/
theorem Homeomorph.ultranormal_iff (e : X ≃ₜ Y) :
    UltranormalSpace X ↔ UltranormalSpace Y :=
  ⟨fun _ ↦ ultra_map e, fun _ ↦ ultra_map e.symm⟩

/-- Pull back an ultrametric along an embedding. -/
theorem UltrametrizableSpace.of_embedding {f : X → Y} (hf : IsEmbedding f)
    [h : UltrametrizableSpace Y] : UltrametrizableSpace X := by
  obtain ⟨m, ht, hu⟩ := h.out
  refine ⟨MetricSpace.induced f hf.injective m, ?_, fun x y z ↦ hu (f x) (f y) (f z)⟩
  exact (congrArg (TopologicalSpace.induced f) ht).trans hf.eq_induced.symm

/-- Ultrametrizability is invariant under homeomorphism. -/
theorem Homeomorph.ultrametrizable_iff (e : X ≃ₜ Y) :
    UltrametrizableSpace X ↔ UltrametrizableSpace Y :=
  ⟨fun _ ↦ UltrametrizableSpace.of_embedding e.symm.isEmbedding,
    fun _ ↦ UltrametrizableSpace.of_embedding e.isEmbedding⟩

private theorem dieudonne_map (e : X ≃ₜ Y) [h : DieudonneCompleteSpace X] :
    DieudonneCompleteSpace Y := by
  obtain ⟨u, ht, hc⟩ := h.out
  let := u
  let := UniformSpace.comap e.symm u
  have hi : IsUniformInducing e.symm := ⟨rfl⟩
  exact ⟨_, (congrArg (TopologicalSpace.induced e.symm) ht).trans
    e.symm.isEmbedding.eq_induced.symm, (hi.completeSpace_congr e.symm.surjective).mpr hc⟩

/-- Dieudonné completeness is invariant under homeomorphism. -/
theorem Homeomorph.dieudonneComplete_iff (e : X ≃ₜ Y) :
    DieudonneCompleteSpace X ↔ DieudonneCompleteSpace Y :=
  ⟨fun _ ↦ dieudonne_map e, fun _ ↦ dieudonne_map e.symm⟩

/-- A complete compatible metric induces a complete compatible uniformity. -/
theorem dieudonneComplete_of_completelyMetrizable [IsCompletelyMetrizableSpace X] :
    DieudonneCompleteSpace X :=
  ⟨(completelyMetrizableMetric X).toUniformSpace, rfl, complete_completelyMetrizableMetric X⟩

/-- Every ultranormal space is normal. -/
theorem normal_of_ultranormal [UltranormalSpace X] : NormalSpace X := by
  constructor
  intro A B ha hb hd
  obtain ⟨U, hu, ha, hb⟩ := UltranormalSpace.out _ _ ha hb hd
  exact ⟨U, Uᶜ, hu.isOpen, hu.isClosed.isOpen_compl, ha, hb, disjoint_compl_right⟩

/-- Zero sets are closed. -/
theorem strong_of_ultranormal [UltranormalSpace X] : StronglyZeroDimensionalSpace X :=
  ⟨fun A B ha hb ↦ UltranormalSpace.out A B ha.isClosed hb.isClosed⟩

/-- In a normal space disjoint closed sets can be enlarged to disjoint zero sets. -/
theorem ultra_of_normal_strong [NormalSpace X] [StronglyZeroDimensionalSpace X] :
    UltranormalSpace X := by
  constructor
  intro A B ha hb hd
  obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed ha hb hd
  obtain ⟨U, hu, hU, hV⟩ := StronglyZeroDimensionalSpace.out _ _
    ⟨f, f.continuous, rfl⟩ ⟨fun x ↦ f x - 1, f.continuous.sub continuous_const, rfl⟩
    (disjoint_left.mpr fun {x} (h : f x = 0) (h' : f x - 1 = 0) ↦
      zero_ne_one (h.symm.trans (sub_eq_zero.mp h')))
  exact ⟨U, hu, fun _ h ↦ hU (h0 h), fun _ h ↦ hV (sub_eq_zero.mpr (h1 h))⟩


/-- Compatible ultrametrics are compatible metrics. -/
theorem metrizable_of_ultrametrizable [h : UltrametrizableSpace X] : MetrizableSpace X := by
  obtain ⟨m, ht, -⟩ := h.out
  cases ht
  let := m
  infer_instance

private theorem ultra_of_metric {Z : Type*} [MetricSpace Z] [IsUltrametricDist Z] :
    UltranormalSpace Z := by
  constructor
  intro A B ha hb hd
  let U := {z | ∃ a ∈ A, ∃ r : ℝ, z ∈ ball a r ∧ ball a r ⊆ Bᶜ}
  have ho : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    rintro z ⟨a, ha', r, hz, h⟩
    exact mem_of_superset (isOpen_ball.mem_nhds hz) fun _ h' ↦ ⟨a, ha', r, h', h⟩
  have hA : A ⊆ U := by
    intro a h
    obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp
      (hb.isOpen_compl.mem_nhds (disjoint_left.mp hd h))
    exact ⟨a, h, r, mem_ball_self hr, hsub⟩
  refine ⟨U, ⟨isOpen_compl_iff.mp ?_, ho⟩, hA, ?_⟩
  · rw [isOpen_iff_mem_nhds]
    intro z hz
    obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp
      (ha.isOpen_compl.mem_nhds (show z ∉ A from fun h ↦ hz (hA h)))
    refine mem_of_superset (ball_mem_nhds z hr) ?_
    rintro w hw ⟨a, h, t, hwt, hbt⟩
    rcases IsUltrametricDist.ball_subset_trichotomy z a r t with h₁ | h₂ | h₃
    · exact hz ⟨a, h, t, h₁ (mem_ball_self hr), hbt⟩
    · exact hsub (h₂ (mem_ball_self (pos_of_mem_ball hwt))) h
    · exact disjoint_left.mp h₃ hw hwt
  · rintro z hz ⟨a, -, r, h, hs⟩
    exact hs h hz

/-- Ultrametric balls meeting a closed set and missing a second one give a separator. -/
theorem ultranormal_of_ultrametrizable [h : UltrametrizableSpace X] : UltranormalSpace X := by
  obtain ⟨m, ht, hu⟩ := h.out
  cases ht
  let := m
  have : IsUltrametricDist X := ⟨hu⟩
  exact ultra_of_metric

/-- A countable power of a discrete space carries the first-difference ultrametric. -/
theorem ultrametrizable_nat_power [DiscreteTopology X] : UltrametrizableSpace (ℕ → X) :=
  ⟨PiNat.metricSpace, rfl, PiNat.dist_triangle_nonarch⟩

/-- A real cut can be chosen away from all nonisolated points. -/
theorem strong_of_countable_nonisolated_image
    (h : ∀ f : X → ℝ, Continuous f → (f '' {x | ¬IsOpen ({x} : Set X)}).Countable) :
    StronglyZeroDimensionalSpace X := by
  constructor
  intro A B ha hb hd
  obtain ⟨f, hf, rfl⟩ := ha
  obtain ⟨g, hg, rfl⟩ := hb
  have hpos (x : X) : 0 < |f x| + |g x| := by
    by_cases he : f x = 0
    · exact add_pos_of_nonneg_of_pos (abs_nonneg _) (abs_pos.mpr (disjoint_left.mp hd he))
    · exact add_pos_of_pos_of_nonneg (abs_pos.mpr he) (abs_nonneg _)
  let k := fun x ↦ |f x| / (|f x| + |g x|)
  have hk : Continuous k := hf.abs.div (hf.abs.add hg.abs) fun x ↦ (hpos x).ne'
  obtain ⟨r, ⟨h0, h1⟩, hr⟩ := ((h k hk).dense_compl ℝ).inter_open_nonempty _
    isOpen_Ioo (nonempty_Ioo.mpr zero_lt_one)
  refine ⟨{x | k x < r}, ⟨isOpen_compl_iff.mp ?_, isOpen_lt hk continuous_const⟩, ?_, ?_⟩
  · rw [isOpen_iff_mem_nhds]
    intro x hx
    rcases (not_lt.mp (show ¬k x < r from hx)).eq_or_lt with he | hl
    · have ho : IsOpen ({x} : Set X) := by_contra fun hn ↦ hr ⟨x, hn, he.symm⟩
      exact mem_of_superset (ho.mem_nhds rfl) (singleton_subset_iff.mpr hx)
    · exact mem_of_superset ((isOpen_lt continuous_const hk).mem_nhds hl) fun y hy ↦
        not_lt.mpr (le_of_lt hy)
  · intro x hx
    change f x = 0 at hx
    change k x < r
    simpa [k, hx] using h0
  · intro x hx
    change g x = 0 at hx
    have he : f x ≠ 0 := disjoint_left.mp hd.symm hx
    change ¬k x < r
    simp [k, hx, he, h1.le]

/-- The nonisolated points of a modified Fort space form a pair. -/
theorem ModifiedFort.stronglyZeroDimensional {D : Type*} :
    StronglyZeroDimensionalSpace (ModifiedFort D) := by
  apply strong_of_countable_nonisolated_image
  intro f _
  apply (countable_range (fun b : Bool ↦ f (infty b))).mono
  rintro _ ⟨x, hx, rfl⟩
  cases x with
  | coe x => exact (hx (isOpen_singleton_some x)).elim
  | infty b => exact ⟨b, rfl⟩

private theorem countable_ordinal_image {f : OmegaOne → ℝ} (hf : Continuous f) :
    (range f).Countable := by
  obtain ⟨a, ha⟩ := OmegaOnePlusOne.exists_forall_ge_apply_eq hf
  apply ((OmegaOne.countable_Iic a).image f).mono
  rintro _ ⟨b, rfl⟩
  rcases le_total b a with h | h
  · exact ⟨b, h, rfl⟩
  · exact ⟨a, mem_Iic.mpr le_rfl, (ha _ h).symm⟩

/-- Only the top edge is relevant to the choice of cut. -/
theorem CohenModifiedPlank.stronglyZeroDimensional :
    StronglyZeroDimensionalSpace CohenModifiedPlank := by
  apply strong_of_countable_nonisolated_image
  intro f hf
  apply (countable_ordinal_image (hf.comp continuous_edge)).mono
  rintro _ ⟨x, hx, rfl⟩
  have he : (toProd x).2 = ⊤ := by_contra fun h ↦ hx (isOpen_singleton h)
  refine ⟨(toProd x).1, congrArg f (toProd.injective ?_)⟩
  simp only [edge, Equiv.apply_symm_apply]
  exact Prod.ext rfl he.symm

open WithOrigins _root_.OnePoint in
/-- Each sheet contributes only countably many values. -/
theorem OmegaOnePlusOneDoubledEndpoint.stronglyZeroDimensional :
    StronglyZeroDimensionalSpace OmegaOnePlusOneDoubledEndpoint := by
  apply strong_of_countable_nonisolated_image
  intro f hf
  let g (i : Bool) (a : OmegaOne) := f (chart i (a : OnePoint OmegaOne))
  have hg (i : Bool) : (range (g i)).Countable :=
    countable_ordinal_image ((hf.comp (continuous_chart i)).comp continuous_coe)
  apply (countable_iUnion fun i ↦ (hg i).insert (f (chart i ∞))).mono
  rintro _ ⟨x, -, rfl⟩
  obtain ⟨y, i, rfl⟩ := exists_mk x
  apply mem_iUnion.mpr
  refine ⟨i, ?_⟩
  induction y using OnePoint.rec with
  | infty => exact Or.inl rfl
  | coe a => exact Or.inr ⟨a, rfl⟩

/-- The countably many rows have a common bound for eventual constancy. -/
theorem DeletedTychonoffPlank.stronglyZeroDimensional :
    StronglyZeroDimensionalSpace DeletedTychonoffPlank := by
  apply strong_of_countable_nonisolated_image
  intro f hf
  have : Countable (OnePoint ℕ) := countable_onePoint_iff.mpr inferInstance
  obtain ⟨c, hc⟩ := exists_forall_apply_eq hf
  apply (((OmegaOne.countable_Iic c).prod (to_countable (univ : Set (OnePoint ℕ)))).image
    (fun p ↦ f (mkCoe p.1 p.2))).mono
  rintro _ ⟨p, -, rfl⟩
  by_cases he : p.val.1 ∈ ((↑) '' Iio c : Set (OnePoint OmegaOne))
  · obtain ⟨a, ha, he'⟩ := he
    exact ⟨(a, p.val.2), ⟨mem_Iic.mpr (mem_Iio.mp ha).le, trivial⟩,
      congrArg f (Subtype.ext (Prod.ext he' rfl))⟩
  · exact ⟨(c, p.val.2), ⟨mem_Iic.mpr le_rfl, trivial⟩, (hc p he).symm⟩


/-- A sequence of neighbourhood covers detecting convergence of ultrafilters. -/
def CompleteCovers (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ U : ℕ → X → Set X, (∀ n x, U n x ∈ 𝓝 x) ∧
    ∀ f : Ultrafilter X, (∀ n, ∃ x, U n x ∈ f) → ∃ x, (f : Filter X) ≤ 𝓝 x

/-- A Tychonoff space admitting a complete sequence of neighbourhood covers. -/
class CechCompleteSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The separation hypothesis for compactification. -/
  t35 : T35Space X
  /-- A sequence of covers testing convergence. -/
  covers : CompleteCovers X

namespace CechCompleteSpace

/-- A Čech-complete space is Gδ in any Hausdorff space in which it is densely embedded. -/
theorem isGδ_range [h : CechCompleteSpace X] [T2Space Y] {e : X → Y}
    (he : IsDenseEmbedding e) : IsGδ (range e) := by
  obtain ⟨U, hu, hc⟩ := h.covers
  let W (n : ℕ) := {y | ∃ x, U n x ∈ comap e (𝓝 y)}
  have ho (n : ℕ) : IsOpen (W n) := by
    rw [isOpen_iff_mem_nhds]
    rintro y ⟨x, hx⟩
    obtain ⟨s, hs, hsub⟩ := mem_comap.mp hx
    exact mem_of_superset (interior_mem_nhds.mpr hs) fun z hz ↦
      ⟨x, mem_comap.mpr ⟨s, mem_interior_iff_mem_nhds.mp hz, hsub⟩⟩
  refine isGδ_iff_eq_iInter_nat.mpr ⟨W, ho, ?_⟩
  ext y
  constructor
  · rintro ⟨x, rfl⟩
    exact mem_iInter.mpr fun n ↦ ⟨x, by rw [← he.isInducing.nhds_eq_comap]; exact hu n x⟩
  intro hy
  have := he.isDenseInducing.comap_nhds_neBot y
  let f := Ultrafilter.of (comap e (𝓝 y))
  have hf : (f : Filter X) ≤ comap e (𝓝 y) := Ultrafilter.of_le _
  obtain ⟨x, hx⟩ := hc f fun n ↦ by
    obtain ⟨x, h⟩ := mem_iInter.mp hy n
    exact ⟨x, hf h⟩
  exact ⟨x, tendsto_nhds_unique ((he.continuous.tendsto x).mono_left hx)
    (tendsto_iff_comap.mpr hf)⟩

/-- A Gδ subspace of a compact Hausdorff space is Čech complete. -/
theorem of_isGδ_range [CompactSpace Y] [T2Space Y] {e : X → Y} (he : IsEmbedding e)
    (hg : IsGδ (range e)) : CechCompleteSpace X := by
  obtain ⟨V, ho, hv⟩ := hg.eq_iInter_nat
  have hmem (n : ℕ) (x : X) : e x ∈ V n :=
    mem_iInter.mp (hv ▸ mem_range_self x) n
  choose F hf hc hsub using fun n x ↦ exists_mem_nhds_isClosed_subset
    ((ho n).mem_nhds (hmem n x))
  refine ⟨he.t35Space, fun n x ↦ e ⁻¹' F n x,
    fun n x ↦ he.continuous.continuousAt.preimage_mem_nhds (hf n x), ?_⟩
  intro f h
  obtain ⟨y, -, hy⟩ := isCompact_univ.ultrafilter_le_nhds' (f.map e) univ_mem
  have ht : Tendsto e f (𝓝 y) := hy
  have hye : y ∈ range e := by
    rw [hv]
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨x, hx⟩ := h n
    exact hsub n x ((hc n x).mem_of_tendsto ht hx)
  obtain ⟨x, rfl⟩ := hye
  exact ⟨x, by rw [he.nhds_eq_comap]; exact tendsto_iff_comap.mp ht⟩

/-- Closed subspaces inherit complete covers. -/
theorem of_closedEmbedding [h : CechCompleteSpace Y] {e : X → Y} (he : IsClosedEmbedding e) :
    CechCompleteSpace X := by
  have := h.t35
  obtain ⟨U, hu, hc⟩ := h.covers
  refine ⟨he.isEmbedding.t35Space, fun n x ↦ e ⁻¹' U n (e x),
    fun n x ↦ he.continuous.continuousAt.preimage_mem_nhds (hu n (e x)), ?_⟩
  intro f h
  obtain ⟨y, hy⟩ := hc (f.map e) fun n ↦ by
    obtain ⟨x, hx⟩ := h n
    exact ⟨e x, hx⟩
  have ht : Tendsto e f (𝓝 y) := hy
  obtain ⟨x, rfl⟩ := he.isClosed_range.mem_of_tendsto ht
    (Eventually.of_forall fun x ↦ mem_range_self x)
  exact ⟨x, by rw [he.isEmbedding.nhds_eq_comap]; exact tendsto_iff_comap.mp ht⟩

/-- Product neighbourhoods test convergence in both coordinates. -/
theorem prod [h : CechCompleteSpace X] [k : CechCompleteSpace Y] :
    CechCompleteSpace (X × Y) := by
  have := h.t35
  have := k.t35
  obtain ⟨U, hu, hc⟩ := h.covers
  obtain ⟨V, hv, hd⟩ := k.covers
  refine ⟨inferInstance, fun n p ↦ U n p.1 ×ˢ V n p.2,
    fun n p ↦ prod_mem_nhds (hu n p.1) (hv n p.2), ?_⟩
  intro f h
  choose p hp using h
  obtain ⟨x, hx⟩ := hc (f.map Prod.fst) fun n ↦
    ⟨(p n).1, Ultrafilter.mem_map.mpr (mem_of_superset (hp n) fun _ h' ↦ h'.1)⟩
  obtain ⟨y, hy⟩ := hd (f.map Prod.snd) fun n ↦
    ⟨(p n).2, Ultrafilter.mem_map.mpr (mem_of_superset (hp n) fun _ h' ↦ h'.2)⟩
  have h1 : Tendsto Prod.fst (f : Filter (X × Y)) (𝓝 x) := hx
  have h2 : Tendsto Prod.snd (f : Filter (X × Y)) (𝓝 y) := hy
  exact ⟨(x, y), h1.prodMk_nhds h2⟩

/-- A nonempty product contains both factors as closed subspaces. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    CechCompleteSpace (X × Y) ↔ CechCompleteSpace X ∧ CechCompleteSpace Y := by
  constructor
  · intro h
    have := h.t35
    have : T2Space X := (isEmbedding_prodMkLeft (Classical.arbitrary Y)).t2Space
    have : T2Space Y := (isEmbedding_prodMkRight (Classical.arbitrary X)).t2Space
    constructor
    · refine of_closedEmbedding ⟨isEmbedding_prodMkLeft (Classical.arbitrary Y), ?_⟩
      convert (isClosed_singleton (x := Classical.arbitrary Y)).preimage
        (continuous_snd (X := X)) using 1
      ext ⟨x, y⟩
      simp [eq_comm]
    · refine of_closedEmbedding ⟨isEmbedding_prodMkRight (Classical.arbitrary X), ?_⟩
      convert (isClosed_singleton (x := Classical.arbitrary X)).preimage
        (continuous_fst (Y := Y)) using 1
      ext ⟨x, y⟩
      simp [eq_comm]
  · rintro ⟨_, _⟩
    exact prod

/-- Compact neighbourhoods already force ultrafilters to converge. -/
theorem of_weaklyLocallyCompact [WeaklyLocallyCompactSpace X] [T2Space X] :
    CechCompleteSpace X := by
  have : T35Space X := @T35Space.mk _ _ inferInstance
    completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace
  choose K hc hk using fun x : X ↦ exists_compact_mem_nhds x
  refine ⟨inferInstance, fun _ ↦ K, fun _ ↦ hk, ?_⟩
  intro f h
  obtain ⟨x, hx⟩ := h 0
  obtain ⟨y, -, hy⟩ := (hc x).ultrafilter_le_nhds' f hx
  exact ⟨y, hy⟩

/-- Balls of radii tending to zero detect Cauchy ultrafilters. -/
theorem of_completelyMetrizable [IsCompletelyMetrizableSpace X] : CechCompleteSpace X := by
  let := completelyMetrizableMetric X
  have := complete_completelyMetrizableMetric X
  refine ⟨inferInstance, fun n x ↦ ball x (1 / ((n : ℝ) + 1)),
    fun n x ↦ ball_mem_nhds _ (by positivity), ?_⟩
  intro f h
  apply CompleteSpace.complete
  refine Metric.cauchy_iff.mpr ⟨inferInstance, fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨x, hx⟩ := h n
  refine ⟨_, hx, fun y hy z hz ↦ ?_⟩
  exact lt_of_le_of_lt (dist_triangle_right y z x)
    ((add_lt_add ((mem_ball.mp hy).trans hn) ((mem_ball.mp hz).trans hn)).trans_eq
      (add_halves ε))

end CechCompleteSpace

/-- Čech completeness is invariant under homeomorphism. -/
theorem Homeomorph.cechComplete_iff (e : X ≃ₜ Y) : CechCompleteSpace X ↔ CechCompleteSpace Y :=
  ⟨fun _ ↦ CechCompleteSpace.of_closedEmbedding e.symm.isClosedEmbedding,
    fun _ ↦ CechCompleteSpace.of_closedEmbedding e.isClosedEmbedding⟩


/-- In a Čech-complete space a Gδ singleton has countable character. -/
theorem firstCountable_of_cech_of_gdelta [h : CechCompleteSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : FirstCountableTopology X := by
  have := h.t35
  obtain ⟨U, hu, hc⟩ := h.covers
  constructor
  intro x
  obtain ⟨V, ho, hv⟩ := (hg x).eq_iInter_nat
  have hx (n : ℕ) : x ∈ V n := mem_iInter.mp (hv ▸ mem_singleton _) n
  choose F hf hfc hsub using fun n ↦ exists_mem_nhds_isClosed_subset
    ((ho n).mem_nhds (hx n))
  apply isCountablyGenerated_of_seq
  refine ⟨fun n ↦ U n x ∩ F n, le_antisymm
    (le_iInf fun n ↦ le_principal_iff.mpr (inter_mem (hu n x) (hf n))) ?_⟩
  rw [le_iff_ultrafilter]
  intro f h
  have hm (n : ℕ) : U n x ∩ F n ∈ f :=
    le_principal_iff.mp (h.trans (iInf_le _ n))
  obtain ⟨y, hy⟩ := hc f fun n ↦ ⟨x, mem_of_superset (hm n) inter_subset_left⟩
  have he : y ∈ ({x} : Set X) := by
    rw [hv]
    exact mem_iInter.mpr fun n ↦ hsub n ((hfc n).mem_of_tendsto
      (show Tendsto id f (𝓝 y) from hy) (mem_of_superset (hm n) inter_subset_right))
  exact mem_singleton_iff.mp he ▸ hy

/-- Perfect normality provides Gδ singletons in a Čech-complete space. -/
theorem firstCountable_of_cech_perfectlyNormal [h : CechCompleteSpace X]
    [PerfectlyNormalSpace X] : FirstCountableTopology X := by
  have := h.t35
  exact firstCountable_of_cech_of_gdelta fun _ ↦ isClosed_singleton.isGδ

/-- A Čech-complete space is Tychonoff. -/
theorem tychonoff_of_cech [h : CechCompleteSpace X] : CompletelyRegularSpace X ∧ T2Space X := by
  have := h.t35
  exact ⟨inferInstance, inferInstance⟩

namespace MysiorPlane

/-- A nonprincipal ultrafilter meeting every stage of this cover sequence must
choose basic sets with one common centre. -/
theorem cechComplete : CechCompleteSpace MysiorPlane := by
  classical
  let r (n : ℕ) := 1 / ((n : ℝ) + 1)
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  let U (n : ℕ) (p : MysiorPlane) :=
    if vertical p = 0 then basic (horizontal p) (r n) else {p}
  refine ⟨inferInstance, U, ?_, ?_⟩
  · intro n p
    dsimp [U]
    split
    next h =>
      apply (isOpen_basic _ (hr n)).mem_nhds
      exact (eq_axis_of_vertical_eq_zero h).symm ▸ axis_mem_basic _ (hr n)
    next h => exact (isOpen_singleton h).mem_nhds rfl
  intro f h
  rcases f.le_cofinite_or_eq_pure with hf | ⟨x, rfl⟩
  swap
  · exact ⟨x, pure_le_nhds _⟩
  have ht (n : ℕ) : ∃ x, basic x (r n) ∈ f := by
    obtain ⟨p, hp⟩ := h n
    dsimp [U] at hp
    split at hp
    · exact ⟨_, hp⟩
    · exact (Ultrafilter.compl_notMem_iff.mpr hp (hf (finite_singleton p).compl_mem_cofinite)).elim
  choose x hx using ht
  refine ⟨axis (x 0), (hasBasis_axis _).ge_iff.mpr fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have he : x n = x 0 := by
    by_contra hne
    exact Ultrafilter.compl_notMem_iff.mpr (inter_mem (hx n) (hx 0))
      (hf (finite_inter_basic hne).compl_mem_cofinite)
  have ht' := hx n
  rw [he] at ht'
  exact mem_of_superset ht' (basic_mono _ hn.le)

end MysiorPlane


namespace Niemytzki

/-- Localize the Euclidean image in a compact ball. At an axis limit, only
tangent discs with exactly that base point are possible. -/
theorem cechComplete : CechCompleteSpace Niemytzki := by
  classical
  have : T35Space Niemytzki := @T35Space.mk _ _ inferInstance inferInstance
  let r (n : ℕ) := 1 / ((n : ℝ) + 1)
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  let V (n : ℕ) (p : Niemytzki) := if p.toPlane.2 = 0 then
      insert (axisPt p.toPlane.1) (disc p.toPlane.1 (r n))
    else {z : Niemytzki | p.toPlane.2 / 2 ≤ z.toPlane.2}
  have hv (n : ℕ) (p : Niemytzki) : V n p ∈ 𝓝 p := by
    dsimp [V]
    split
    next h =>
      have h' := (hasBasis_nhds_axisPt p.toPlane.1).mem_of_mem (hr n)
      rw [← eq_axisPt h] at h' ⊢
      exact h'
    next h =>
      exact (continuous_snd.comp continuous_toPlane).continuousAt.preimage_mem_nhds
        (Ici_mem_nhds (half_lt_self (lt_of_le_of_ne (snd_nonneg p) (Ne.symm h))))
  refine ⟨inferInstance, fun n p ↦ V n p ∩ toPlane ⁻¹' closedBall p.toPlane 1,
    fun n p ↦ inter_mem (hv n p) (continuous_toPlane.continuousAt.preimage_mem_nhds
      (closedBall_mem_nhds _ zero_lt_one)), ?_⟩
  intro f h
  obtain ⟨p, hp⟩ := h 0
  obtain ⟨y, -, hy⟩ := (isCompact_closedBall p.toPlane 1).ultrafilter_le_nhds'
    (f.map toPlane) (Ultrafilter.mem_map.mpr (mem_of_superset hp inter_subset_right))
  have ht : Tendsto toPlane f (𝓝 y) := hy
  have hpos : 0 ≤ y.2 := mem_Ici.mp ((isClosed_Ici (a := (0 : ℝ))).mem_of_tendsto
    ((continuous_snd.tendsto y).comp ht) (Eventually.of_forall fun z ↦
      mem_Ici.mpr (snd_nonneg z)))
  by_cases hy0 : y.2 = 0
  swap
  · refine ⟨ofPlane y, ?_⟩
    rw [nhds_of_ne_zero (by rwa [toPlane_ofPlane hpos]), toPlane_ofPlane hpos]
    exact tendsto_iff_comap.mp ht
  refine ⟨axisPt y.1, (hasBasis_nhds_axisPt _).ge_iff.mpr fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨q, hq⟩ := h n
  have hV : V n q ∈ f := mem_of_superset hq inter_subset_left
  dsimp [V] at hV
  split at hV
  next hq0 =>
    let C := {z : ℝ × ℝ | (z.1 - q.toPlane.1) ^ 2 + z.2 ^ 2 ≤ 2 * r n * z.2}
    have hc : IsClosed C := isClosed_le (by fun_prop) (by fun_prop)
    have hyC : y ∈ C := by
      apply hc.mem_of_tendsto ht
      refine mem_of_superset hV ?_
      rintro z (rfl | hz)
      · simp [C]
      · exact le_of_lt (show (z.toPlane.1 - q.toPlane.1) ^ 2 + z.toPlane.2 ^ 2 <
          2 * r n * z.toPlane.2 from hz)
    simp [C, hy0] at hyC
    have he : y.1 = q.toPlane.1 := by nlinarith
    rw [he]
    exact mem_of_superset hV (insert_subset_insert (disc_mono hn.le))
  next hq0 =>
    have hle : q.toPlane.2 / 2 ≤ y.2 := mem_Ici.mp
      ((isClosed_Ici (a := q.toPlane.2 / 2)).mem_of_tendsto ((continuous_snd.tendsto y).comp ht) hV)
    exact (hq0 (by linarith [snd_nonneg q])).elim

end Niemytzki

private theorem compression_of_real_injection {f : X → ℝ} (hf : Continuous f)
    (hi : Function.Injective f) : SeparableCompression X := by
  refine ⟨⟨induced f inferInstance, continuous_iff_le_induced.mp hf, ?_⟩⟩
  let : TopologicalSpace X := induced f inferInstance
  have he : IsEmbedding f := ⟨⟨rfl⟩, hi⟩
  have := he.isInducing.secondCountableTopology
  exact ⟨he.metrizableSpace, inferInstance⟩

/-- Forgetting the isolated irrationals gives a continuous injection into the real line. -/
theorem MichaelLine.separableCompression : SeparableCompression MichaelLine :=
  compression_of_real_injection continuous_toReal toReal.injective

/-- Forgetting the lower-limit topology gives a continuous injection into the real line. -/
theorem SorgenfreyLine.separableCompression : SeparableCompression SorgenfreyLine :=
  compression_of_real_injection continuous_toReal toReal.injective


private theorem cech_metrizable_aux [h : CechCompleteSpace X] [ParacompactSpace X]
    [T2Space Y] (D : Development Y) {g : X → Y} (hg : Continuous g) (hi : Function.Injective g) :
    MetrizableSpace X := by
  classical
  have := h.t35
  have := collectionwiseNormalSpace_of_paracompactSpace (X := X)
  obtain ⟨U, hu, hc⟩ := h.covers
  choose R hr hR using fun n x ↦ D.exists_mem n (g x)
  let W (n : ℕ) (x : X) := interior (U n x) ∩ g ⁻¹' R n x
  have ho (n : ℕ) (x : X) : IsOpen (W n x) :=
    isOpen_interior.inter ((D.isOpen _ _ (hr n x)).preimage hg)
  have hw (n : ℕ) : ⋃₀ range (W n) = univ := by
    rw [sUnion_range, iUnion_eq_univ_iff]
    exact fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hu n x), hR n x⟩
  choose V hv hvu hvf hsub using fun n ↦ paracompactSpace_iff_sets.mp
    (inferInstance : ParacompactSpace X) _ (forall_mem_range.mpr (ho n)) (hw n)
  let C (n : ℕ) := {s : Set X | IsOpen s ∧ ∀ i ≤ n, ∃ v ∈ V i, s ⊆ v}
  refine metrizableSpace_of_collectionwiseNormal_development ⟨C, fun _ _ h ↦ h.1, ?_, ?_⟩
  · intro n
    apply eq_univ_of_forall
    intro x
    choose A hA ha using fun i ↦ mem_sUnion.mp (show x ∈ ⋃₀ V i by rw [hvu]; trivial)
    refine mem_sUnion.mpr ⟨⋂ i ∈ Iic n, A i,
      ⟨(finite_Iic n).isOpen_biInter fun i _ ↦ hv i _ (hA i),
      fun i hi ↦ ⟨A i, hA i, iInter₂_subset i hi⟩⟩, mem_iInter₂.mpr fun i _ ↦ ha i⟩
  intro x O ho hx
  by_contra! bad
  have hex (n : ℕ) : ∃ y ∈ Oᶜ, ∀ i ≤ n, ∃ v ∈ V i, x ∈ v ∧ y ∈ v := by
    obtain ⟨s, hs, hxs, hbad⟩ := bad n
    obtain ⟨y, hy, hyo⟩ := Set.not_subset.mp hbad
    refine ⟨y, hyo, fun i hi ↦ ?_⟩
    obtain ⟨v, hv, hsub⟩ := hs.2 i hi
    exact ⟨v, hv, hsub hxs, hsub hy⟩
  choose y hy hy' using hex
  let u := Ultrafilter.of (atTop : Filter ℕ)
  let f := u.map y
  have hit (i : ℕ) : ∃ z, x ∈ W i z ∧ W i z ∈ f := by
    obtain ⟨t, ht, hfin⟩ := locallyFinite_subtype_iff.mp (hvf i) x
    have hf : {v ∈ V i | x ∈ v}.Finite :=
      hfin.subset fun v h ↦ ⟨h.1, x, h.2, mem_of_mem_nhds ht⟩
    have hm : ⋃₀ {v ∈ V i | x ∈ v} ∈ f := by
      apply Ultrafilter.mem_map.mpr
      apply Ultrafilter.of_le
      refine mem_of_superset (Ici_mem_atTop i) fun n hn ↦ ?_
      obtain ⟨v, hv, hxv, hyv⟩ := hy' n i hn
      exact mem_sUnion.mpr ⟨v, ⟨hv, hxv⟩, hyv⟩
    obtain ⟨v, ⟨hv, hxv⟩, hvf⟩ := (Ultrafilter.finite_sUnion_mem_iff hf).mp hm
    obtain ⟨_, ⟨z, rfl⟩, h⟩ := hsub i _ hv
    exact ⟨z, h hxv, mem_of_superset hvf h⟩
  choose z hz hzf using hit
  obtain ⟨p, hp⟩ := hc f fun i ↦ ⟨z i,
    mem_of_superset (hzf i) (inter_subset_left.trans interior_subset)⟩
  have ht : Tendsto g f (𝓝 (g x)) := by
    apply tendsto_def.mpr
    intro s hs
    obtain ⟨t, hts, hto, hxt⟩ := mem_nhds_iff.mp hs
    obtain ⟨i, hi⟩ := D.refines _ t hto hxt
    exact mem_of_superset (hzf i) fun _ h ↦ hts (hi _ (hr i _) (hz i).2 h.2)
  have he := hi (tendsto_nhds_unique ((hg.tendsto p).mono_left hp) ht)
  subst p
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem
    (show y ⁻¹' O ∈ (u : Filter ℕ) from hp (ho.mem_nhds hx))
  exact hy n hn

/-- Paracompact Čech-complete spaces with a coarser metric topology are metrizable. -/
theorem metrizable_of_cech_paracompact_submetrizable {Z : Type*} [τ : TopologicalSpace Z]
    [CechCompleteSpace Z] [ParacompactSpace Z] [h : SubmetrizableSpace Z] :
    MetrizableSpace Z := by
  obtain ⟨t, hle, hm⟩ := h.exists_metrizable_le
  let m := @metrizableSpaceMetric Z t hm
  exact @cech_metrizable_aux Z Z τ t _ _ (@t2Space_of_metrizableSpace Z t hm)
    (@metricDevelopment Z m.toPseudoMetricSpace) id (continuous_id_of_le hle) Function.injective_id


/-- A closed subspace of a product of real lines inherits the complete product uniformity. -/
theorem dieudonneComplete_of_realcompact [RealcompactSpace X] : DieudonneCompleteSpace X := by
  have he := RealcompactSpace.isClosedEmbedding_realEvaluation (X := X)
  let u := UniformSpace.comap (realEvaluation (X := X)) inferInstance
  refine ⟨u, he.isEmbedding.eq_induced.symm, ?_⟩
  let := u
  have hu : IsUniformInducing (realEvaluation (X := X)) := ⟨rfl⟩
  exact hu.completeSpace he.isClosed_range.isComplete

/-- Uniform spaces are completely regular even without a separation axiom. -/
theorem completelyRegular_of_dieudonneComplete [h : DieudonneCompleteSpace X] :
    CompletelyRegularSpace X := by
  obtain ⟨u, ht, -⟩ := h.out
  cases ht
  let := u
  infer_instance

/-- The constant sequences embed a discrete space in its countable power. -/
theorem ultrametrizable_of_discrete [DiscreteTopology X] : UltrametrizableSpace X := by
  have := ultrametrizable_nat_power (X := X)
  exact UltrametrizableSpace.of_embedding
    (Function.LeftInverse.isEmbedding (g := fun x : X ↦ fun _ : ℕ ↦ x) (f := fun u ↦ u 0)
      (fun _ ↦ rfl) (continuous_apply 0) continuous_of_discreteTopology)

/-- Strong zero-dimensionality supplies a clopen base in a completely regular space. -/
theorem zeroDimensional_of_completelyRegular_strong [CompletelyRegularSpace X]
    [StronglyZeroDimensionalSpace X] : ZeroDimensionalSpace X := by
  refine ZeroDimensionalSpace.of_hasBasis fun x ↦
    ⟨Set X, fun V ↦ IsClopen V ∧ x ∈ V, id, fun _ h ↦ h.1, ⟨fun s ↦ ?_⟩⟩
  refine ⟨fun hs ↦ ?_, fun ⟨_, h, hv⟩ ↦ mem_of_superset (h.1.isOpen.mem_nhds h.2) hv⟩
  obtain ⟨U, hus, hu, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨f, hf, h0, h1⟩ := completelyRegularSpace_iff_isOpen.mp
    (inferInstance : CompletelyRegularSpace X) x U hu hx
  let g : X → ℝ := fun x ↦ f x
  have hg : Continuous g := continuous_subtypeVal.comp hf
  obtain ⟨V, hv, hV, hW⟩ := StronglyZeroDimensionalSpace.out _ _
    ⟨g, hg, rfl⟩ ⟨fun x ↦ g x - 1, hg.sub continuous_const, rfl⟩
    (disjoint_left.mpr fun {z} (h : g z = 0) (h' : g z - 1 = 0) ↦
      zero_ne_one (h.symm.trans (sub_eq_zero.mp h')))
  refine ⟨V, ⟨hv, hV (show g x = 0 from congrArg Subtype.val h0)⟩, ?_⟩
  intro y hy
  apply hus
  by_contra hn
  exact hW (sub_eq_zero.mpr (show g y = 1 from congrArg Subtype.val (h1 hn))) hy


/-- For any fixed Hausdorff compactification the cover criterion is equivalent to
the original Gδ criterion. -/
theorem cechComplete_iff_isGδ [CompactSpace Y] [T2Space Y] {e : X → Y}
    (he : IsDenseEmbedding e) : CechCompleteSpace X ↔ IsGδ (range e) :=
  ⟨fun _ ↦ CechCompleteSpace.isGδ_range he,
    CechCompleteSpace.of_isGδ_range he.isEmbedding⟩

end TopologyByExample
