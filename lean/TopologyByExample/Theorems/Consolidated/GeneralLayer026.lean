/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Analysis.Convex.Caratheodory
public import Mathlib.Topology.Category.LightProfinite.Sequence
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.Consolidated.DoubleMidset
public import TopologyByExample.Theorems.Consolidated.GeneralLayer025
public import TopologyByExample.Theorems.Consolidated.GeneralLayer028
public import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.GeneralLayer033
public import TopologyByExample.Theorems.Consolidated.GeneralLayer036

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer026`

DAG-level domain-clustered bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: RealImage.lean
section _Consolidated_001

/-!
# A nonmetrizable continuous image of the real line in a countably tight compactum

Take the cone on the one-point compactification of the rational sequence space. This is
path connected, separable, compact Hausdorff and countably tight, and fails first countability.
A real curve can visit a countable dense set together with a point of uncountable character.
Its image cannot be first countable there. In a regular space, closures of neighborhoods
from a dense subspace give a neighborhood basis at each of its points.

The rational sequence space is Example 65 in Steen and Seebach. We use the project’s existing
verified results about its compactification and the uniform cone.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CompactHausdorff

namespace TopologyByExample.OpenProblems.Solutions.RealImage

private theorem bad_curve {K : Type} [TopologicalSpace K] [RegularSpace K] [Nonempty K]
    [SeparableSpace K] (h : ¬ FirstCountableTopology K)
    (visit : ∀ s : ℕ → K, ∃ f : ℝ → K, Continuous f ∧ ∀ n : ℕ, f n = s n) :
    ∃ f : ℝ → K, Continuous f ∧ ¬ MetrizableSpace (range f) := by
  obtain ⟨p, hp⟩ : ∃ p : K, ¬ (𝓝 p).IsCountablyGenerated := by
    by_contra! hall
    exact h ⟨hall⟩
  obtain ⟨s, hs⟩ := exists_dense_seq K
  let u : ℕ → K := fun n ↦ Nat.casesOn n p s
  obtain ⟨f, hf, hu⟩ := visit u
  refine ⟨f, hf, fun hmet ↦ ?_⟩
  have hd : Dense (range f) := hs.mono (by rintro _ ⟨n, rfl⟩; exact ⟨_, hu (n+1)⟩)
  let q : range f := ⟨p, _, hu 0⟩
  obtain ⟨B, hB⟩ := (𝓝 q).exists_antitone_basis
  exact hp (hB.toHasBasis.hasBasis_of_isDenseInducing hd.isDenseInducing_val).isCountablyGenerated

private abbrev L := OnePoint RationalSequence
private abbrev K := UniformCone L

/-- The cone admits a continuous real curve whose image is not metrizable. -/
theorem exists_counterexample :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : ℝ → Y),
      CompactSpace Y ∧ T2Space Y ∧ CountablyTightSpace Y ∧ Continuous f ∧
      ¬ MetrizableSpace (range f) := by
  have hcomp : CompactSpace K := UniformCone.compactSpace_iff.mpr inferInstance
  have hsep : SeparableSpace K := UniformCone.separableSpace_iff.mpr inferInstance
  have hct : CountablyTightSpace K :=
    uniformCone_countablyTight_iff.mpr rationalSequenceCompactification_countablyTight
  have hn : ¬ FirstCountableTopology K := fun h ↦
    RationalSequence.not_firstCountableTopology_onePoint (uniformCone_firstCountable_iff.mp h)
  obtain ⟨f, hf, hbad⟩ := bad_curve hn ContinuousVisit.exists_continuous_interpolant
  exact ⟨K, inferInstance, f, hcomp, inferInstance, hct, hf, hbad⟩

end TopologyByExample.OpenProblems.Solutions.RealImage

end

end _Consolidated_001

-- Source: TbeOp0801/Obstruction.lean
section _Consolidated_002

/-!
# A compact selection test for local convexity

At each isolated level of a convergent sequence a simplex forces any selection to visit
a prescribed point of the convex hull of its vertices. The vertices tend uniformly to zero,
which suffices for lower semicontinuity. The prescribed points avoid a fixed neighborhood
of zero, precluding continuity at the limit level.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint TopologyByExample.PolishSpaces
open scoped BigOperators
noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.SelectionObstruction

variable {E : Type} [AddCommGroup E] [Module ℝ E]

/-- An affine simplex with a chosen point given by barycentric coordinates. -/
structure Stage (E : Type) [AddCommGroup E] [Module ℝ E] where
  /-- Vertex indices. -/
  I : Type
  /-- Finiteness of the vertex set. -/
  [finite : Fintype I]
  /-- The vertices. -/
  v : I → E
  /-- Uniqueness of barycentric coordinates. -/
  indep : AffineIndependent ℝ v
  /-- The target coordinates. -/
  b : Delta I

attribute [instance] Stage.finite

namespace Stage

variable (s : Stage E)

/-- The point of the affine simplex given by a probability vector. -/
def blend (x : Delta s.I) := ∑ i, x.val i • s.v i

/-- The face supported on the nonzero coordinates of the argument. -/
def face (x : Delta s.I) : Set E :=
  s.blend '' {y : Delta s.I | ∀ i, x.val i = 0 → y.val i = 0}

theorem vertex_mem_face (x : Delta s.I) : ∃ i, s.v i ∈ s.face x := by
  classical
  obtain ⟨i, _, hi⟩ := Finset.exists_ne_zero_of_sum_ne_zero
    (x.property.2.trans_ne one_ne_zero)
  let p : Delta s.I := ⟨fun j => if j = i then 1 else 0,
    fun j => by dsimp only; split_ifs <;> norm_num, by simp⟩
  refine ⟨i, p, fun j hj => ?_, ?_⟩
  · exact ite_eq_right (show j ≠ i from fun h => hi (h ▸ hj))
  · simp only [blend, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ,
      ↓reduceIte, p]

theorem convex_face (x : Delta s.I) : Convex ℝ (s.face x) := by
  rintro _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩ a b ha hb hab
  let t : Delta s.I := ⟨fun i => a * y.val i + b * z.val i,
    fun i => add_nonneg (mul_nonneg ha (y.property.1 i)) (mul_nonneg hb (z.property.1 i)), by
      rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, y.property.2,
        z.property.2, mul_one, mul_one, hab]⟩
  refine ⟨t, fun i hi => ?_, ?_⟩
  · simp only [hy i hi, mul_zero, hz i hi, add_zero, t]
  · simp only [blend, t, add_smul, mul_smul, Finset.sum_add_distrib, Finset.smul_sum]

section

variable [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

theorem continuous_blend : Continuous s.blend :=
  continuous_finsetSum _ fun i _ =>
    ((continuous_apply i).comp continuous_subtypeVal).smul continuous_const

theorem closed_face [T2Space E] (x : Delta s.I) : IsClosed (s.face x) := by
  have h : IsClosed {y : Delta s.I | ∀ i, x.val i = 0 → y.val i = 0} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun i => isClosed_iInter fun _ =>
      isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  exact (h.isCompact.image s.continuous_blend).isClosed

end

theorem face_grows (x : Delta s.I) :
    ∀ᶠ y in 𝓝 x, s.face x ⊆ s.face y := by
  have h : ∀ᶠ y in 𝓝 x, ∀ i, y.val i = 0 → x.val i = 0 := by
    apply eventually_all.mpr
    intro i
    by_cases hi : x.val i = 0
    · exact Eventually.of_forall fun _ _ => hi
    have hc : Continuous fun y : Delta s.I => y.val i :=
      (continuous_apply i).comp continuous_subtypeVal
    filter_upwards [hc.continuousAt.eventually_ne hi] with y hy h
    exact (hy h).elim
  filter_upwards [h] with y hy
  exact image_mono fun z hz i hi => hz i (hy i hi)

variable [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [T2Space E]

theorem hits_blend {f : Delta s.I → E} (hf : Continuous f)
    (hsel : ∀ x, f x ∈ s.face x) : ∃ x, f x = s.blend s.b := by
  have he : IsEmbedding s.blend := by
    refine (s.continuous_blend.isClosedEmbedding ?_).isEmbedding
    intro x y h
    exact Subtype.ext (funext fun i =>
      s.indep.eq_of_sum_eq_sum (x.property.2.trans y.property.2.symm) h i (Finset.mem_univ _))
  choose g hg hg' using hsel
  have heq : s.blend ∘ g = f := funext hg'
  have hc := he.continuous_iff.mpr (heq.symm ▸ hf : Continuous (s.blend ∘ g))
  obtain ⟨x, hx⟩ := hits_target s.b g hc hg
  exact ⟨x, (hg' x).symm.trans (congrArg s.blend hx)⟩

end Stage

variable (s : ℕ → Stage E)

/-- A common compact space for the independent simplex variables at all levels. -/
abbrev Blocks := ∀ n, Delta (s n).I

/-- The multifunction at an isolated level uses only the corresponding block. -/
def testAt : OnePoint ℕ → Blocks s → Set E
  | ∞, _ => {0}
  | OnePoint.some n, x => (s n).face (x n)

variable [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [T2Space E]

theorem testAt_props (p : OnePoint ℕ × Blocks s) :
    (testAt s p.1 p.2).Nonempty ∧ IsClosed (testAt s p.1 p.2) ∧ Convex ℝ (testAt s p.1 p.2) := by
  rcases p with ⟨(_ | n), x⟩
  · exact ⟨singleton_nonempty _, isClosed_singleton, convex_singleton _⟩
  · obtain ⟨i, hi⟩ := (s n).vertex_mem_face (x n)
    exact ⟨⟨_, hi⟩, (s n).closed_face _, (s n).convex_face _⟩

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [T2Space E] in
theorem testAt_open (hsmall : ∀ V ∈ 𝓝 (0 : E), ∀ᶠ n in atTop, ∀ i, (s n).v i ∈ V)
    (V : Set E) (hV : IsOpen V) :
    IsOpen {p : OnePoint ℕ × Blocks s | (testAt s p.1 p.2 ∩ V).Nonempty} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro ⟨(_ | n), x⟩ ⟨z, hz, hzV⟩
  · change z = 0 at hz
    subst z
    have h : ∀ᶠ a in 𝓝 (∞ : OnePoint ℕ), ∀ y, (testAt s a y ∩ V).Nonempty := by
      rw [nhds_infty_eq, coclosedCompact_eq_cocompact, cocompact_eq_cofinite,
        Nat.cofinite_eq_atTop, eventually_sup, eventually_map, eventually_pure]
      refine ⟨?_, fun _ => ⟨0, rfl, hzV⟩⟩
      filter_upwards [hsmall V (hV.mem_nhds hzV)] with n hn y
      obtain ⟨i, hi⟩ := (s n).vertex_mem_face (y n)
      exact ⟨_, hi, hn i⟩
    filter_upwards [(continuous_fst.tendsto (∞, x)).eventually h] with p hp
    exact hp p.2
  · have ha : ∀ᶠ a in 𝓝 (OnePoint.some n), a = OnePoint.some n := by
      rw [← isOpenEmbedding_coe.map_nhds_eq, nhds_discrete, eventually_map, eventually_pure]
    have h := ((continuous_apply n).comp continuous_snd :
      Continuous fun p : OnePoint ℕ × Blocks s => p.2 n)
    filter_upwards [(continuous_fst.tendsto (OnePoint.some n, x)).eventually ha,
      (h.tendsto (OnePoint.some n, x)).eventually ((s n).face_grows (x n))] with p hp hg
    rw [hp]
    exact ⟨z, hg hz, hzV⟩

theorem testAt_no_selection {U : Set E} (hU : IsOpen U) (hu : 0 ∈ U)
    (havoid : ∀ n, (s n).blend (s n).b ∉ U)
    (f : OnePoint ℕ × Blocks s → E) (hf : Continuous f)
    (hsel : ∀ p, f p ∈ testAt s p.1 p.2) : False := by
  let b : Blocks s := fun n => (s n).b
  have hh (n : ℕ) : ∃ y : Blocks s, f (OnePoint.some n, y) ∉ U := by
    let k (x : Delta (s n).I) : Blocks s := Function.update b n x
    have hk : Continuous k := continuous_const.update n continuous_id
    have hm (x : Delta (s n).I) : f (OnePoint.some n, k x) ∈ (s n).face x := by
      have hp : f (OnePoint.some n, k x) ∈ (s n).face (k x n) := hsel (OnePoint.some n, k x)
      rwa [show k x n = x from Function.update_self n x b] at hp
    obtain ⟨x, hx⟩ := (s n).hits_blend (hf.comp (continuous_const.prodMk hk)) hm
    simp only [Function.comp_apply] at hx
    exact ⟨k x, hx.symm ▸ havoid n⟩
  choose y hy using hh
  obtain ⟨x, _, φ, hφ, ht⟩ := isCompact_univ.tendsto_subseq (x := y) fun _ => mem_univ _
  have hinfty : Tendsto OnePoint.some (atTop : Filter ℕ) (𝓝 ∞) :=
    (OnePoint.continuous_iff_from_nat id).mp continuous_id
  have hlim := (hf.tendsto (∞, x)).comp ((hinfty.comp hφ.tendsto_atTop).prodMk_nhds ht)
  have hfx : f (∞, x) = 0 := hsel (∞, x)
  obtain ⟨n, hn⟩ := (hlim.eventually (hU.mem_nhds (hfx.symm ▸ hu))).exists
  exact hy (φ n) hn

/-- Failure of local convexity yields a compact metrizable obstruction to selections.
Completeness of the range is unnecessary. -/
theorem counterexample [MetrizableSpace E] (U : Set E) (hU : IsOpen U) (hu : 0 ∈ U)
    (hbad : ∀ V : Set E, IsOpen V → 0 ∈ V → Convex ℝ V → ¬ V ⊆ U) :
    ∃ (X : Type) (_ : TopologicalSpace X) (F : X → Set E),
      CompactSpace X ∧ MetrizableSpace X ∧
      (∀ x, (F x).Nonempty ∧ IsClosed (F x) ∧ Convex ℝ (F x)) ∧
      (∀ V : Set E, IsOpen V → IsOpen {x | (F x ∩ V).Nonempty}) ∧
      ∀ f : X → E, Continuous f → (∀ x, f x ∈ F x) → False := by
  let := metrizableSpaceMetric E
  let V (n : ℕ) := Metric.ball (0 : E) (1 / ((n : ℝ) + 1))
  have hs (n : ℕ) : ∃ d : Stage E, (∀ i, d.v i ∈ V n) ∧ d.blend d.b ∉ U := by
    have h0 : (0 : E) ∈ V n := Metric.mem_ball_self (by positivity)
    have hV : IsOpen (V n) := Metric.isOpen_ball
    obtain ⟨w, hw, hwU⟩ := Set.not_subset.mp (hbad _ hV.convexHull
      (subset_convexHull ℝ (V n) h0) (convex_convexHull ℝ (V n)))
    obtain ⟨I, hI, v, b, hv, hi, hb, hsum, hw'⟩ :=
      eq_pos_convex_span_of_mem_convexHull hw
    let d : Stage E := ⟨I, v, hi, ⟨b, fun i => (hb i).le, hsum⟩⟩
    exact ⟨d, fun i => hv (mem_range_self i), fun h => hwU (hw' ▸ h)⟩
  choose d hd ha using hs
  have hsmall (W : Set E) (hW : W ∈ 𝓝 (0 : E)) : ∀ᶠ n in atTop, ∀ i, (d n).v i ∈ W := by
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hW
    filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually
      (gt_mem_nhds hε)] with n hn i
    exact hsub (Metric.ball_subset_ball hn.le (hd n i))
  exact ⟨OnePoint ℕ × Blocks d, inferInstance, fun p => testAt d p.1 p.2, inferInstance,
    inferInstance, testAt_props d, testAt_open d hsmall, testAt_no_selection d hU hu ha⟩

end TopologyByExample.OpenProblems.Solutions.SelectionObstruction

end
end

end _Consolidated_002

-- Source: TbeOp0917/Arms.lean
section _Consolidated_003

/-!
# Families of subcontinua with one common point

Count the nondegenerate subcontinua meeting pairwise only at the center.
A mark has one incident sheet for the parent and one for each child.
The corresponding subcontinua can be chosen in any open neighborhood
by boundary bumping.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.RigidPseudoArcTree TopologyByExample.RigidPseudoArcTree.Schedule

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0917

noncomputable section

/-- Index type for a family of size `n + 2`. -/
abbrev Branches (n : ℕ) := Option (Fin (n + 1))

/-- The point `p` belongs to `n + 2` nondegenerate subcontinua in `U`
that are otherwise disjoint. -/
def Arms (p : Space) (U : Set Space) (n : ℕ) : Prop :=
  ∃ K : Branches n → Set Space,
    (∀ a, K a ⊆ U ∧ IsCompact (K a) ∧ IsPreconnected (K a) ∧ (K a).Nontrivial ∧ p ∈ K a) ∧
      ∀ a b, a ≠ b → ∀ x ∈ K a, x ∈ K b → x = p

variable {U V : Set Space} {p : Space} {n : ℕ}

theorem Arms.image {g : Space → Space} (h : Arms p U n)
    (hg : ContinuousOn g U) (hi : InjOn g U) (hm : MapsTo g U V) : Arms (g p) V n := by
  obtain ⟨K, hk, hd⟩ := h
  refine ⟨fun i ↦ g '' K i, fun i ↦ ?_, ?_⟩
  · obtain ⟨hs, hc, hp, hn, h⟩ := hk i
    exact ⟨image_subset_iff.mpr (fun _ hx ↦ hm (hs hx)), hc.image_of_continuousOn (hg.mono hs),
      hp.image g (hg.mono hs), hn.image_of_injOn (hi.mono hs), mem_image_of_mem _ h⟩
  · rintro a b hab _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    obtain rfl := hi ((hk b).1 hy) ((hk a).1 hx) he
    exact congrArg g (hd a b hab _ hx hy)

/-- Every neighborhood of a point in a nondegenerate metric continuum contains
a nondegenerate subcontinuum through the point. -/
theorem small_continuum {X : Type} [TopologicalSpace X] [MetrizableSpace X]
    [CompactSpace X] [ConnectedSpace X] [Nontrivial X]
    {O : Set X} (ho : IsOpen O) {x : X} (hx : x ∈ O) :
    ∃ K ⊆ O, IsCompact K ∧ IsPreconnected K ∧ K.Nontrivial ∧ x ∈ K := by
  let := metrizableSpaceMetric X
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨A, ha, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    ((ho.sdiff isClosed_singleton).mem_nhds (show x ∈ O \ {y} from ⟨hx, hy.symm⟩))
  have hx' := mem_interior_iff_mem_nhds.mpr ha
  have hne : interior A ≠ univ := by
    intro he
    exact (hs (interior_subset (he.symm.subset (mem_univ y)))).2 rfl
  obtain ⟨z, hz, hz'⟩ := DoubleMidset.boundary_bumping_open isOpen_interior hne hx'
  have hx'' := subset_closure (mem_connectedComponentIn hx')
  refine ⟨_, ?_, isClosed_closure.isCompact, isPreconnected_connectedComponentIn.closure,
    ⟨_, hx'', _, hz, fun h ↦ hz' (h ▸ hx')⟩, hx''⟩
  exact (closure_minimal ((connectedComponentIn_subset _ _).trans interior_subset) hc).trans
    (hs.trans sdiff_subset)

/-- One index for the original sheet, one for each attached sheet. -/
def node (i k : ℕ) : Branches (Nat.pair i k) → ℕ
  | none => i
  | some j => (childEquiv i k j).val

theorem node_lt (i k : ℕ) (j : Fin (Nat.pair i k + 1)) : i < node i k (some j) := by
  have h := (childEquiv i k j).property
  exact h.2.1.symm.trans_lt (parent_lt _ h.1)

theorem node_injective (i k : ℕ) : Injective (node i k) := by
  rintro (_ | a) (_ | b) h
  · rfl
  · exact ((node_lt i k b).ne h).elim
  · exact ((node_lt i k a).ne' h).elim
  · exact congrArg some ((childEquiv i k).injective (Subtype.ext h))

theorem node_base (i k : ℕ) {a : Branches (Nat.pair i k)} (h : a ≠ none) :
    sheet (node i k a) base = markPoint i k := by
  obtain _ | j := a
  · contradiction
  have hj := (childEquiv i k j).property
  exact (stagePieceBase_eq_mark_iff hj.1).mpr hj.2

theorem common_node (i k : ℕ) {a b : Branches (Nat.pair i k)}
    (h : node i k a < node i k b) {x : Space}
    (ha : x ∈ range (sheet (node i k a))) (hb : x ∈ range (sheet (node i k b))) :
    x = markPoint i k := by
  have hn : b ≠ none := by
    rintro rfl
    cases a with
    | none => exact lt_irrefl _ h
    | some j => exact (node_lt i k j).not_gt h
  obtain ⟨u, hu⟩ := ha
  obtain ⟨v, rfl⟩ := hb
  have hv : v = base := by
    have he := stagePiece_mem (o := base) (attachment := attachment)
      parent_lt (node i k a) u (node i k b) h
    unfold sheet at hu
    rw [hu, stagePiece_self] at he
    exact he
  rw [hv, node_base i k hn]

/-- All incident sheets give nondegenerate subcontinua in every neighborhood
of the mark. -/
theorem arms_at_mark (i k : ℕ) (ho : IsOpen U) (hp : markPoint i k ∈ U) :
    Arms (markPoint i k) U (Nat.pair i k) := by
  have hex (a : Branches (Nat.pair i k)) :
      ∃ t, sheet (node i k a) t = markPoint i k := by
    by_cases ha : a = none
    · subst a
      exact ⟨marks k, rfl⟩
    exact ⟨base, node_base i k ha⟩
  choose t ht using hex
  let s (a) := sheet (node i k a)
  have hc (a) : Continuous (s a) := continuous_stagePiece parent_lt _
  choose K hs hk hpc hn ht' using fun a ↦ small_continuum (ho.preimage (hc a))
    (show t a ∈ s a ⁻¹' U by simpa [s, ht] using hp)
  refine ⟨fun a ↦ s a '' K a, fun a ↦ ?_, ?_⟩
  · exact ⟨image_subset_iff.mpr (hs a), (hk a).image (hc a),
      (hpc a).image _ (hc a).continuousOn, (hn a).image (stagePiece_injective parent_lt _),
      ⟨_, ht' a, ht a⟩⟩
  intro a b hab x hx hy
  rcases lt_or_gt_of_ne ((node_injective i k).ne hab) with h | h
  · exact common_node i k h (image_subset_range _ _ hx) (image_subset_range _ _ hy)
  · exact common_node i k h (image_subset_range _ _ hy) (image_subset_range _ _ hx)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0917

end

end _Consolidated_003

-- Source: TbeOp2456/NoRetraction.lean
section _Consolidated_004

/-!
# The coordinate circles cannot retract continuously from the torus

Lifting a putative retraction to the parameter square separates opposite faces
in each lifted coordinate. Brouwer's theorem forces a point above the middle
of the square, away from both coordinate circles.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Function Topology TopologyByExample.PolishSpaces
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2456

private abbrev wrap (t : I) : C₁ := ((t : ℝ) : C₁)

private theorem continuous_wrap : Continuous wrap :=
  (AddCircle.continuous_mk' 1).comp continuous_subtypeVal

private theorem wrap_zero : wrap 0 = 0 := rfl
private theorem wrap_one : wrap 1 = 0 := AddCircle.coe_period 1

private theorem liftCoordinate (f : C₁ × C₁ → C₁) (hf : Continuous f)
    (h₀ : ∀ y, f (0, y) = 0) (h₁ : ∀ x, f (x, 0) = x) :
    ∃ u : C(I × I, ℝ), (∀ s t, (u (s, t) : C₁) = f (wrap s, wrap t)) ∧
      (∀ t, u (0, t) = 0) ∧ ∀ t, u (1, t) = 1 := by
  let H : C(I × I, C₁) := ⟨fun p ↦ f (wrap p.1, wrap p.2),
    hf.comp ((continuous_wrap.comp continuous_fst).prodMk (continuous_wrap.comp continuous_snd))⟩
  let z : C(I, ℝ) := ContinuousMap.const _ 0
  let cov := AddCircle.isCoveringMap_coe (1 : ℝ)
  have hz (t : I) : H (0, t) = (z t : C₁) := h₀ _
  let u := cov.liftHomotopy H z hz
  have hu (s t : I) : (u (s, t) : C₁) = f (wrap s, wrap t) :=
    congrFun (cov.liftHomotopy_lifts H z hz) (s, t)
  have hleft (t : I) : u (0, t) = 0 := cov.liftHomotopy_zero H z hz t
  have hbot : (fun s : I ↦ u (s, 0)) = fun s : I ↦ (s : ℝ) := by
    apply cov.eq_of_comp_eq (u.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_subtypeVal _ 0 (hleft 0)
    exact funext fun t ↦ (hu t 0).trans (h₁ _)
  have hright : (fun t : I ↦ u (1, t)) = fun _ ↦ (1 : ℝ) := by
    apply cov.eq_of_comp_eq (u.continuous.comp (continuous_const.prodMk continuous_id))
      continuous_const _ 0 (congrFun hbot 1)
    exact funext fun t ↦ (hu 1 t).trans (by rw [wrap_one, h₀]; exact wrap_one.symm)
  exact ⟨u, hu, hleft, congrFun hright⟩

private theorem fixed_clamp (x : I) (g : ℝ) (hx : x = 0 → g = 0) (hy : x = 1 → g = 1)
    (h : projIcc 0 1 zero_le_one ((x : ℝ) + (1 / 2 - g)) = x) : g = 1 / 2 := by
  have H := congrArg Subtype.val h
  rw [coe_projIcc] at H
  have h₀ := x.property.1
  have h₁ := x.property.2
  by_cases hz : (x : ℝ) = 0
  · have := hx (Subtype.ext hz)
    rw [hz, this] at H
    norm_num at H
  by_cases ho : (x : ℝ) = 1
  · have := hy (Subtype.ext ho)
    rw [ho, this] at H
    norm_num at H
  rcases le_total (1 : ℝ) ((x : ℝ) + (1 / 2 - g)) with hl | hl
  · rw [min_eq_left hl, max_eq_right zero_le_one] at H
    exact (ho H.symm).elim
  rw [min_eq_right hl] at H
  rcases le_total (0 : ℝ) ((x : ℝ) + (1 / 2 - g)) with hm | hm
  · rw [max_eq_right hm] at H
    linarith
  · rw [max_eq_left hm] at H
    exact (hz H.symm).elim

/-- A continuous map from the torus to its figure eight cannot fix both coordinate circles. -/
theorem noRetraction (r : C₁ × C₁ → W) (hr : Continuous r)
    (hfix : ∀ p : W, r p.val = p) : False := by
  let f (p : C₁ × C₁) := (r p).val.1
  let g (p : C₁ × C₁) := (r p.swap).val.2
  have he (x : C₁ × C₁) (hx : x.1 = 0 ∨ x.2 = 0) : (r x).val = x :=
    congrArg Subtype.val (hfix ⟨x, hx⟩)
  obtain ⟨u, hu, hu₀, hu₁⟩ := liftCoordinate f
    (continuous_fst.comp (continuous_subtypeVal.comp hr))
    (fun y ↦ congrArg Prod.fst (he (0,y) (Or.inl rfl)))
    (fun x ↦ congrArg Prod.fst (he (x,0) (Or.inr rfl)))
  obtain ⟨v, hv, hv₀, hv₁⟩ := liftCoordinate g
    (continuous_snd.comp (continuous_subtypeVal.comp (hr.comp continuous_swap)))
    (fun y ↦ congrArg Prod.snd (he (y,0) (Or.inr rfl)))
    (fun x ↦ congrArg Prod.snd (he (0,x) (Or.inl rfl)))
  let G (x : Fin 2 → I) : Fin 2 → ℝ := ![u (x 0, x 1), v (x 1, x 0)]
  have hc (i : Fin 2) : Continuous (fun x ↦ G x i) := by
    fin_cases i
    · exact u.continuous.comp ((continuous_apply 0).prodMk (continuous_apply 1))
    · exact v.continuous.comp ((continuous_apply 1).prodMk (continuous_apply 0))
  let T (x : Fin 2 → I) (i : Fin 2) := projIcc 0 1 zero_le_one ((x i : ℝ) + (1 / 2 - G x i))
  have hT : Continuous T := continuous_pi fun i ↦ continuous_projIcc.comp
    ((continuous_subtypeVal.comp (continuous_apply i)).add (continuous_const.sub (hc i)))
  obtain ⟨x, hx⟩ := (fixedPointProperty_fin_unitInterval 2).out T hT
  have hU := fixed_clamp (x 0) (u (x 0, x 1))
    (fun h ↦ h ▸ hu₀ _) (fun h ↦ h ▸ hu₁ _) (congrFun hx 0)
  have hV := fixed_clamp (x 1) (v (x 1, x 0))
    (fun h ↦ h ▸ hv₀ _) (fun h ↦ h ▸ hv₁ _) (congrFun hx 1)
  have hn : (((1 / 2 : ℝ) : C₁)) ≠ 0 := fun H ↦ by
    have := (AddCircle.coe_eq_zero_iff_of_mem_Ico (p := (1 : ℝ)) (by norm_num)).mp H
    norm_num at this
  rcases (r (wrap (x 0), wrap (x 1))).property with H | H
  · exact hn (hU ▸ (hu (x 0) (x 1)).trans H)
  · exact hn (hV ▸ (hv (x 1) (x 0)).trans H)

end TopologyByExample.OpenProblems.Solutions.TbeOp2456

end

end _Consolidated_004

-- Source: TbeOp2578/Main.lean
section _Consolidated_005

/-!
# `[0, 1]^{ω₁}` does not have the complete invariance property

A space has the *complete invariance property* if every nonempty closed subset is the set of
fixed points of some continuous self-map. Koszmider proved that no uncountable power of `[0, 1]`
(more generally, no uncountable product of nontrivial compact convex subsets of normed spaces)
has it. This file proves the case `[0, 1]^{ω₁}` (`not_completeInvariance_omegaOne`).

The argument, for the cube indexed by `J = ω₁ ⊕ ω₁` and the closed set `splitSet`:
suppose `f` is continuous with fixed-point set `splitSet`. Each coordinate of `f` depends on
countably many coordinates (`exists_countable_dependsOn`), so there is a countable ordinal `δ`
with a cofinal sequence such that the set `B` of coordinates of rank below `δ` is closed under
these dependences (`exists_closed_rank`); then the coordinates of `f` in `B` depend only on the
coordinates in `B`. For `z` in the cube let `H z y` agree with `z` on `B` and with
`f` evaluated at (`z` on `B`, `y` off `B`) off `B`. If `x` is a fixed point of `f`, every fixed
point of `H x` is a fixed point of `f` agreeing with `x` on `B` (Koszmider's Lemma 8). Applied to
the approximating points `approx δ m` and to the constant point `1`, this puts us in the situation
of the perturbation lemma `false_of_perturbation`, a contradiction. A bijection `ω₁ ≃ ω₁ ⊕ ω₁`
transfers the result to the cube indexed by `ω₁`.

Reference: P. Koszmider, *On the complete invariance property in some uncountable products*,
Canad. Math. Bull. 35 (1992), 221–229, Theorems 12, 13 and 16 (read in full). The overall plan
(countable dependence, a closure ordinal, Lemma 8, and a contradiction with the fixed-point
property of the cube) is Koszmider's; the explicit splitting set, the single closure ordinal in
place of a stationary set, keeping the uncountable complement of `B` (which makes Koszmider's
Lemma 10 unnecessary) and the merged perturbation lemma are the agents' own simplifications.
Nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompleteInvariance

variable {ι : Type*}

/-- The point equal to `z` on `B` and to `y` off `B`. -/
noncomputable def glue (B : Set ι) (z y : ι → unitInterval) : ι → unitInterval :=
  open Classical in fun j ↦ if j ∈ B then z j else y j

/-- Gluing is jointly continuous. -/
theorem continuous_glue (B : Set ι) :
    Continuous fun p : (ι → unitInterval) × (ι → unitInterval) ↦ glue B p.1 p.2 := by
  classical
  refine continuous_pi fun j ↦ ?_
  by_cases hj : j ∈ B
  · simp only [glue, hj, ite_true]
    exact (continuous_apply j).comp continuous_fst
  · simp only [glue, hj, ite_false]
    exact (continuous_apply j).comp continuous_snd

/-- Gluing twice on the same set keeps only the first point on `B`. -/
theorem glue_glue (B : Set ι) (z w y : ι → unitInterval) :
    glue B (glue B z w) y = glue B z y := by
  classical
  funext j
  by_cases hj : j ∈ B <;> simp [glue, hj]

/-- **No continuous self-map of the cube `ω₁ ⊕ ω₁ → [0, 1]` has fixed-point set `splitSet`.** -/
theorem fixedSet_ne_splitSet
    (f : (OmegaOne ⊕ OmegaOne → unitInterval) → (OmegaOne ⊕ OmegaOne → unitInterval))
    (hf : Continuous f) : {x | f x = x} ≠ splitSet := by
  classical
  intro hfix
  have hF : ∀ x, x ∈ splitSet ↔ f x = x := fun x ↦ by rw [← hfix]; rfl
  choose A hAc hAdep using fun j ↦
    exists_countable_dependsOn (fun x ↦ f x j) ((continuous_apply j).comp hf)
  obtain ⟨δ, s, hs, hcl⟩ := exists_closed_rank A hAc
  have hδ : ∃ s, IsCof δ s := ⟨s, hs⟩
  set B : Set (OmegaOne ⊕ OmegaOne) := {j | rk j < δ} with hBdef
  have hB : ∀ x y, (∀ j ∈ B, x j = y j) → ∀ j ∈ B, f x j = f y j :=
    fun x y hxy j hj ↦ hAdep j fun k hk ↦ hxy k (hcl j hj k hk)
  let H : (OmegaOne ⊕ OmegaOne → unitInterval) → (OmegaOne ⊕ OmegaOne → unitInterval) →
      (OmegaOne ⊕ OmegaOne → unitInterval) := fun z y ↦ glue B z (f (glue B z y))
  have hHc : Continuous (Function.uncurry H) :=
    (continuous_glue B).comp (continuous_fst.prodMk (hf.comp (continuous_glue B)))
  -- Koszmider's Lemma 8.
  have hL8 : ∀ x ∈ splitSet, ∀ y, H x y = y → y ∈ splitSet ∧ ∀ j ∈ B, y j = x j := by
    intro x hx y hy
    have hyB : ∀ j ∈ B, y j = x j := fun j hj ↦ by
      have : glue B x (f (glue B x y)) j = y j := congrFun hy j
      simp only [glue, hj, ite_true] at this
      exact this.symm
    have hg : glue B x y = y := funext fun j ↦ by
      by_cases hj : j ∈ B
      · simp only [glue, hj, ite_true, hyB j hj]
      · simp only [glue, hj, ite_false]
    refine ⟨(hF y).2 (funext fun j ↦ ?_), hyB⟩
    by_cases hj : j ∈ B
    · rw [hB y x hyB j hj, (hF x).1 hx, hyB j hj]
    · have : glue B x (f (glue B x y)) j = y j := congrFun hy j
      rw [hg] at this
      simpa only [glue, hj, ite_false] using this
  let w : OmegaOne ⊕ OmegaOne → unitInterval := fun _ ↦ 1
  have hseqB : ∀ m, Sum.inr (seq δ m) ∈ B := fun m ↦ (seq_spec hδ).2.1 m
  -- Fixed points of `H` at a glued approximating point.
  have hZ : ∀ m y, H (glue B (approx δ m) w) y = y → y (Sum.inl δ) = par m := by
    intro m y hy
    have hy' : H (approx δ m) y = y := by simpa only [H, glue_glue] using hy
    obtain ⟨hyF, hyB⟩ := hL8 _ (approx_mem_splitSet δ m) y hy'
    refine splitSet_forced hyF hδ ?_
    rw [hyB _ (hseqB m), approx_inr_seq]
  -- The glued approximating points converge to `w`.
  have hlim : ∀ φ : ℕ → ℕ, Tendsto φ atTop atTop →
      Tendsto (fun k ↦ glue B (approx δ (φ k)) w) atTop (𝓝 w) := by
    intro φ hφ
    refine tendsto_pi_nhds.2 fun j ↦ ?_
    by_cases hj : j ∈ B
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [hφ.eventually (eventually_approx_eq_one hδ hj)] with k hk
      simp only [glue, hj, ite_true, hk, w]
    · simp only [glue, hj, ite_false]
      exact tendsto_const_nhds
  have hmul : Tendsto (fun k : ℕ ↦ 2 * k) atTop atTop :=
    tendsto_id.const_mul_atTop' (by norm_num)
  have hmul' : Tendsto (fun k : ℕ ↦ 2 * k + 1) atTop atTop :=
    tendsto_atTop_mono (fun k ↦ Nat.le_succ (2 * k)) hmul
  have := fixedPointProperty_pi_unitInterval (OmegaOne ⊕ OmegaOne)
  refine false_of_perturbation (Sum.inl δ) H hHc w
    (range fun k ↦ glue B (approx δ (2 * k)) w) (range fun k ↦ glue B (approx δ (2 * k + 1)) w)
    (mem_closure_of_tendsto (hlim _ hmul) (Eventually.of_forall fun k ↦ mem_range_self k))
    (mem_closure_of_tendsto (hlim _ hmul') (Eventually.of_forall fun k ↦ mem_range_self k))
    ?_ ?_ ?_
  · rintro _ ⟨k, rfl⟩ y hy
    rw [hZ _ y hy]
    simp only [par, even_two, Even.mul_right, ↓reduceIte]
  · rintro _ ⟨k, rfl⟩ y hy
    rw [hZ _ y hy]
    simp only [par, Nat.not_even_bit1, ↓reduceIte]
  · intro y hy
    exact (hL8 w one_mem_splitSet y hy).1.1 (Sum.inl δ)

/-- **Koszmider's theorem for `[0, 1]^{ω₁}`.** Some nonempty closed subset of the cube
`ω₁ → [0, 1]` is not the fixed-point set of any continuous self-map. -/
theorem not_completeInvariance_omegaOne :
    ¬ ∀ F : Set (OmegaOne → unitInterval), IsClosed F → F.Nonempty →
      ∃ f : (OmegaOne → unitInterval) → (OmegaOne → unitInterval),
        Continuous f ∧ {x | f x = x} = F := by
  intro hcip
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ OmegaOne ⊕ OmegaOne) := Cardinal.eq.1 (by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.add_eq_self (Cardinal.aleph0_le_mk _)])
  let φ : (OmegaOne ⊕ OmegaOne → unitInterval) → (OmegaOne → unitInterval) := fun x ↦ x ∘ e
  let ψ : (OmegaOne → unitInterval) → (OmegaOne ⊕ OmegaOne → unitInterval) :=
    fun y ↦ y ∘ e.symm
  have hψφ : ∀ x, ψ (φ x) = x := fun x ↦ funext fun j ↦ by simp only [Function.comp_apply,
      Equiv.apply_symm_apply, ψ, φ]
  have hφψ : ∀ y, φ (ψ y) = y := fun y ↦ funext fun i ↦ by simp only [Function.comp_apply,
      Equiv.symm_apply_apply, φ, ψ]
  have hφ : Continuous φ := continuous_pi fun i ↦ continuous_apply (e i)
  have hψ : Continuous ψ := continuous_pi fun j ↦ continuous_apply (e.symm j)
  obtain ⟨f, hf, hfix⟩ := hcip (ψ ⁻¹' splitSet) (isClosed_splitSet.preimage hψ)
    ⟨φ fun _ ↦ 1, by simpa only [mem_preimage, hψφ] using one_mem_splitSet⟩
  refine fixedSet_ne_splitSet (fun x ↦ ψ (f (φ x))) (hψ.comp (hf.comp hφ)) ?_
  ext x
  have : f (φ x) = φ x ↔ φ x ∈ ψ ⁻¹' splitSet := by rw [← hfix]; rfl
  simp only [mem_ofPred_eq, mem_preimage, hψφ] at this ⊢
  rw [← this]
  constructor
  · intro h
    rw [← hφψ (f (φ x)), h]
  · intro h
    rw [h, hψφ]

end TopologyByExample.CompleteInvariance

end

end _Consolidated_005

-- Source: TbeOp4583/Model.lean
section _Consolidated_006

/-!
# A model of the Möbius band and its edge

We realise the Möbius band as the image `Mob` of the unit square `I × I` under an explicit
polynomial map `mobiusMap : I × I → ℝ⁵`, whose fibres are exactly the Möbius identifications
`(0, t) ∼ (1, 1 - t)` (`mobiusMap_eq_iff`). The corestriction `mobQ : I × I → Mob` is then a
quotient map (`isQuotientMap_mobQ`), and `Mob` is compact and Hausdorff.

The open part `{(s, t) | 0 < s < 1, t < 1}` of the square embeds openly both in `Mob` and in the
closed half-plane `ℝ × [0, 1)`. Transporting the punctured-loop invariant (`PuncturedLoops`) along
these two open embeddings shows that the points `mobQ (s, 0)`, `0 < s < 1`, of the edge have the
invariant and the points `mobQ (s, t)`, `0 < s, t < 1`, do not. Hence the closure `edgeSet` of the
set of points with the invariant is a closed set, mapped onto itself by every homeomorphism of
`Mob`, containing every point `mobQ (s, 0)` and missing every point `mobQ (s, t)` with
`0 < s, t < 1`; in particular its complement is dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4583

/-- The Möbius identification on the unit square, exactly as in the catalogue statement. -/
def MobRel (p r : I × I) : Prop :=
  p = r ∨
    (p.1 = 0 ∧ r.1 = 1 ∧ (p.2 : ℝ) + (r.2 : ℝ) = 1) ∨
    (p.1 = 1 ∧ r.1 = 0 ∧ (p.2 : ℝ) + (r.2 : ℝ) = 1)

/-- A polynomial map `I × I → ℝ⁵` whose fibres are the Möbius identifications. -/
def mobiusMap (p : I × I) : ℝ × ℝ × ℝ × ℝ × ℝ :=
  ((p.1 : ℝ) * (1 - p.1), (2 * (p.1 : ℝ) - 1) * ((p.1 : ℝ) * (1 - p.1)),
    (1 - 2 * (p.1 : ℝ)) * ((p.2 : ℝ) - 1 / 2), ((p.2 : ℝ) - 1 / 2) ^ 2,
    (p.1 : ℝ) * (1 - p.1) * ((p.2 : ℝ) - 1 / 2))

/-- `mobiusMap` is continuous. -/
theorem continuous_mobiusMap : Continuous mobiusMap := by
  unfold mobiusMap
  fun_prop

/-- The fibres of `mobiusMap` are the Möbius identifications. -/
theorem mobiusMap_eq_iff (p r : I × I) : mobiusMap p = mobiusMap r ↔ MobRel p r := by
  obtain ⟨⟨s, hs0, hs1⟩, ⟨t, ht0, ht1⟩⟩ := p
  obtain ⟨⟨s', hs0', hs1'⟩, ⟨t', ht0', ht1'⟩⟩ := r
  simp only [mobiusMap, MobRel, Prod.mk.injEq, Subtype.mk.injEq, ← Set.Icc.coe_eq_zero,
    ← Set.Icc.coe_eq_one]
  constructor
  · rintro ⟨hA, hB, hC, hD, hE⟩
    have hA' : (s - s') * (1 - s - s') = 0 := by linear_combination hA
    by_cases hpos : 0 < s * (1 - s)
    · -- interior column: `s' = s` and then `t' = t`
      have hss : s = s' := by
        rw [← hA] at hB
        have := mul_right_cancel₀ hpos.ne' hB
        linarith
      subst hss
      have : t = t' := by
        have := mul_left_cancel₀ hpos.ne' hE
        linarith
      exact Or.inl ⟨rfl, this⟩
    · have h0 : s * (1 - s) = 0 := le_antisymm (not_lt.1 hpos) (by nlinarith)
      have h0' : s' * (1 - s') = 0 := hA ▸ h0
      rcases mul_eq_zero.1 h0 with h | h <;> rcases mul_eq_zero.1 h0' with h' | h'
      · subst h; subst h'
        exact Or.inl ⟨rfl, by linarith⟩
      · subst h
        have : s' = 1 := by linarith
        subst this
        exact Or.inr (Or.inl ⟨rfl, rfl, by linarith⟩)
      · have : s = 1 := by linarith
        subst this; subst h'
        exact Or.inr (Or.inr ⟨rfl, rfl, by linarith⟩)
      · have e1 : s = 1 := by linarith
        have e2 : s' = 1 := by linarith
        subst e1; subst e2
        exact Or.inl ⟨rfl, by linarith⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl, h⟩ | ⟨rfl, rfl, h⟩)
    · exact ⟨rfl, rfl, rfl, rfl, rfl⟩
    · have : t' = 1 - t := by linarith
      subst this
      refine ⟨by ring, by ring, by ring, by ring, by ring⟩
    · have : t' = 1 - t := by linarith
      subst this
      refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- The Möbius band, as the image of `mobiusMap`. -/
abbrev Mob : Type := Set.range mobiusMap

/-- The quotient map from the square onto the Möbius band. -/
def mobQ : I × I → Mob := Set.rangeFactorization mobiusMap

/-- `mobQ` is continuous. -/
theorem continuous_mobQ : Continuous mobQ :=
  continuous_mobiusMap.subtype_mk _

/-- `mobQ` is surjective. -/
theorem surjective_mobQ : Surjective mobQ := Set.rangeFactorization_surjective

/-- The Möbius band is compact. -/
instance : CompactSpace Mob :=
  isCompact_iff_compactSpace.1 (isCompact_range continuous_mobiusMap)

/-- `mobQ` is a quotient map. -/
theorem isQuotientMap_mobQ : IsQuotientMap mobQ :=
  Topology.IsQuotientMap.of_surjective_continuous (X := I × I) (Y := Mob) surjective_mobQ
    continuous_mobQ

/-- The fibres of `mobQ` are the Möbius identifications. -/
theorem mobQ_eq_iff (p r : I × I) : mobQ p = mobQ r ↔ MobRel p r := by
  rw [← mobiusMap_eq_iff]
  exact Subtype.ext_iff

/-- The open part of the square used as a chart: `0 < s < 1` and `t < 1`. -/
def chartSet : Set (I × I) := {p | 0 < (p.1 : ℝ) ∧ (p.1 : ℝ) < 1 ∧ (p.2 : ℝ) < 1}

/-- The chart set is open. -/
theorem isOpen_chartSet : IsOpen chartSet := by
  have h1 : Continuous fun p : I × I ↦ (p.1 : ℝ) := by fun_prop
  have h2 : Continuous fun p : I × I ↦ (p.2 : ℝ) := by fun_prop
  exact (isOpen_lt (continuous_const (y := (0 : ℝ))) h1).inter
    ((isOpen_lt h1 (continuous_const (y := (1 : ℝ)))).inter
      (isOpen_lt h2 (continuous_const (y := (1 : ℝ)))))

/-- The chart domain, as a type. -/
abbrev Chart : Type := chartSet

/-- Points of the chart set are identified only with themselves. -/
theorem mobQ_eq_iff_of_mem_chartSet {p r : I × I} (hp : p ∈ chartSet) :
    mobQ p = mobQ r ↔ p = r := by
  rw [mobQ_eq_iff]
  refine ⟨fun h ↦ ?_, fun h ↦ Or.inl h⟩
  rcases h with h | ⟨h, -⟩ | ⟨h, -⟩
  · exact h
  · exact absurd (congrArg Subtype.val h) (ne_of_gt hp.1)
  · exact absurd (congrArg Subtype.val h) (ne_of_lt hp.2.1)

/-- The chart into the Möbius band. -/
def chartMob (a : Chart) : Mob := mobQ a.val

/-- The chart into the Möbius band is an open embedding. -/
theorem isOpenEmbedding_chartMob : IsOpenEmbedding chartMob := by
  have hinj : Injective chartMob := fun a b h ↦
    Subtype.ext ((mobQ_eq_iff_of_mem_chartSet a.property).1 h)
  refine .of_continuous_injective_isOpenMap (continuous_mobQ.comp continuous_subtypeVal) hinj ?_
  intro V hV
  have hW : IsOpen (Subtype.val '' V : Set (I × I)) :=
    isOpen_chartSet.isOpenEmbedding_subtypeVal.isOpenMap V hV
  have hsat : mobQ ⁻¹' (chartMob '' V) = Subtype.val '' V := by
    ext r
    constructor
    · rintro ⟨a, ha, har⟩
      have := (mobQ_eq_iff_of_mem_chartSet a.property).1 har
      exact ⟨a, ha, this⟩
    · rintro ⟨a, ha, rfl⟩
      exact ⟨a, ha, rfl⟩
  rw [← isQuotientMap_mobQ.isOpen_preimage, hsat]
  exact hW

/-- The chart into the closed half-plane `ℝ × [0, 1)`. -/
def chartHalf (a : Chart) : ℝ × Set.Ico (0 : ℝ) 1 :=
  ((a.val.1 : ℝ), ⟨(a.val.2 : ℝ), a.val.2.property.1, a.property.2.2⟩)

/-- The chart into the closed half-plane is an open embedding. -/
theorem isOpenEmbedding_chartHalf : IsOpenEmbedding chartHalf := by
  let g : ℝ × Set.Ico (0 : ℝ) 1 → ℝ × ℝ := fun z ↦ (z.1, (z.2 : ℝ))
  have hg : IsEmbedding g := IsEmbedding.id.prodMap IsEmbedding.subtypeVal
  let k : I × I → ℝ × ℝ := fun p ↦ ((p.1 : ℝ), (p.2 : ℝ))
  have hk : IsEmbedding k := IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  have hcomp : g ∘ chartHalf = k ∘ Subtype.val := rfl
  have hemb : IsEmbedding chartHalf := by
    rw [← hg.of_comp_iff, hcomp]
    exact hk.comp IsEmbedding.subtypeVal
  refine ⟨hemb, ?_⟩
  have hrange : range chartHalf = {z | 0 < z.1 ∧ z.1 < 1} := by
    ext ⟨x, y⟩
    constructor
    · rintro ⟨a, ha⟩
      rw [← ha]
      exact ⟨a.property.1, a.property.2.1⟩
    · rintro ⟨h0, h1⟩
      refine ⟨⟨(⟨x, h0.le, h1.le⟩, ⟨y, y.property.1, y.property.2.le⟩),
        h0, h1, y.property.2⟩, rfl⟩
  rw [hrange]
  exact (isOpen_lt continuous_const continuous_fst).inter
    (isOpen_lt continuous_fst continuous_const)

/-- The point `(s, t)` of the square as a point of the chart. -/
def chartPt (s t : ℝ) (hs : 0 < s ∧ s < 1) (ht : 0 ≤ t ∧ t < 1) : Chart :=
  ⟨(⟨s, hs.1.le, hs.2.le⟩, ⟨t, ht.1, ht.2.le⟩), hs.1, hs.2, ht.2⟩

/-- Points of the edge `t = 0` (with `0 < s < 1`) have the punctured-loop invariant. -/
theorem edge_loops (s : ℝ) (hs : 0 < s ∧ s < 1) :
    HasNullHomotopicPuncturedLoops Mob
      (mobQ (⟨s, hs.1.le, hs.2.le⟩, ⟨0, le_rfl, zero_le_one⟩)) := by
  have h := (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding isOpenEmbedding_chartHalf
    (chartPt s 0 hs ⟨le_rfl, zero_lt_one⟩)).2 (closedHalfPlane_boundary_loops s)
  exact (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding isOpenEmbedding_chartMob _).1 h

/-- Points `(s, t)` with `0 < s, t < 1` do not have the punctured-loop invariant. -/
theorem interior_not_loops (a : Chart) (ht : 0 < (a.val.2 : ℝ)) :
    ¬HasNullHomotopicPuncturedLoops Mob (chartMob a) := by
  intro h
  have h' := (hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding isOpenEmbedding_chartMob
    a).2 h
  exact closedHalfPlane_interior_not_loops (a.val.1 : ℝ) (chartHalf a).2 ht
    ((hasNullHomotopicPuncturedLoops_iff_of_isOpenEmbedding isOpenEmbedding_chartHalf a).1 h')

/-- The (topologically defined) edge of the Möbius band: the closure of the set of points with
the punctured-loop invariant. -/
def edgeSet : Set Mob := closure {x | HasNullHomotopicPuncturedLoops Mob x}

/-- The edge set is closed. -/
theorem isClosed_edgeSet : IsClosed edgeSet := isClosed_closure

/-- Every homeomorphism of the Möbius band maps the edge set into itself. -/
theorem mapsTo_edgeSet (h : Mob ≃ₜ Mob) : MapsTo h edgeSet edgeSet := by
  have hmaps : MapsTo h {x | HasNullHomotopicPuncturedLoops Mob x}
      {x | HasNullHomotopicPuncturedLoops Mob x} :=
    fun x hx ↦ hasNullHomotopicPuncturedLoops_of_homeomorph h hx
  exact hmaps.closure h.continuous

/-- A homeomorphism of the Möbius band maps a point into the edge set iff the point is in it. -/
theorem apply_mem_edgeSet_iff (h : Mob ≃ₜ Mob) (x : Mob) : h x ∈ edgeSet ↔ x ∈ edgeSet :=
  ⟨fun hx ↦ by simpa using mapsTo_edgeSet h.symm hx, fun hx ↦ mapsTo_edgeSet h hx⟩

/-- Pushing a point of `I` towards `1/2`: `(1 - a) s + a / 2`. -/
def pushIn (a : ℝ) (ha : 0 ≤ a ∧ a ≤ 1) (s : I) : I :=
  ⟨(1 - a) * s + a / 2, by nlinarith [s.property.1, s.property.2],
    by nlinarith [s.property.1, s.property.2]⟩

/-- For `0 < a ≤ 1`, `pushIn a s` lies strictly between `0` and `1`. -/
theorem pushIn_mem (a : ℝ) (ha : 0 < a ∧ a ≤ 1) (s : I) :
    0 < ((pushIn a ⟨ha.1.le, ha.2⟩ s : I) : ℝ) ∧ ((pushIn a ⟨ha.1.le, ha.2⟩ s : I) : ℝ) < 1 := by
  simp only [pushIn]
  constructor <;> nlinarith [s.property.1, s.property.2]

/-- The sequence `1 / (n + 2)`. -/
def seqA (n : ℕ) : ℝ := 1 / ((n : ℝ) + 2)

/-- Bounds on `seqA`. -/
theorem seqA_mem (n : ℕ) : 0 < seqA n ∧ seqA n ≤ 1 := by
  unfold seqA
  constructor
  · positivity
  · rw [div_le_one (by positivity)]; linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]

/-- `seqA` tends to `0`. -/
theorem tendsto_seqA : Tendsto seqA atTop (𝓝 0) := by
  exact tendsto_const_nhds.div_atTop
    (tendsto_atTop_add_const_right _ 2 tendsto_natCast_atTop_atTop)

/-- `pushIn (seqA n) s` tends to `s`. -/
theorem tendsto_pushIn (s : I) :
    Tendsto (fun n ↦ pushIn (seqA n) ⟨(seqA_mem n).1.le, (seqA_mem n).2⟩ s) atTop (𝓝 s) := by
  rw [tendsto_subtype_rng]
  simp only [pushIn]
  have : Tendsto (fun n ↦ (1 - seqA n) * (s : ℝ) + seqA n / 2) atTop
      (𝓝 ((1 - 0) * (s : ℝ) + 0 / 2)) :=
    ((tendsto_const_nhds.sub tendsto_seqA).mul tendsto_const_nhds).add
      (tendsto_seqA.div_const 2)
  simpa only [sub_zero, one_mul, zero_div, add_zero] using this

/-- Every point `mobQ (s, 0)` of the bottom edge lies in the edge set. -/
theorem mobQ_bottom_mem_edgeSet (s : I) : mobQ (s, 0) ∈ edgeSet := by
  have hlim : Tendsto (fun n ↦ mobQ (pushIn (seqA n) ⟨(seqA_mem n).1.le, (seqA_mem n).2⟩ s, 0))
      atTop (𝓝 (mobQ (s, 0))) :=
    (continuous_mobQ.tendsto _).comp ((tendsto_pushIn s).prodMk_nhds tendsto_const_nhds)
  refine isClosed_edgeSet.mem_of_tendsto hlim (Eventually.of_forall fun n ↦ subset_closure ?_)
  have hm := pushIn_mem (seqA n) (seqA_mem n) s
  have := edge_loops _ hm
  exact this

/-- The interior points `mobQ (s, t)`, `0 < s, t < 1`, form an open set. -/
theorem isOpen_interiorImage :
    IsOpen (chartMob '' {a : Chart | 0 < (a.val.2 : ℝ)}) :=
  isOpenEmbedding_chartMob.isOpenMap _ (isOpen_lt continuous_const (by fun_prop))

/-- No interior point `mobQ (s, t)`, `0 < s, t < 1`, lies in the edge set. -/
theorem interiorImage_disjoint_edgeSet :
    Disjoint (chartMob '' {a : Chart | 0 < (a.val.2 : ℝ)}) edgeSet := by
  refine Disjoint.closure_right ?_ isOpen_interiorImage
  rw [Set.disjoint_left]
  rintro _ ⟨a, ha, rfl⟩ hloops
  exact interior_not_loops a ha hloops

/-- The complement of the edge set is dense. -/
theorem dense_compl_edgeSet : Dense edgeSetᶜ := by
  refine Dense.mono (fun x hx ↦ (interiorImage_disjoint_edgeSet).subset_compl_right hx) ?_
  intro x
  obtain ⟨⟨s, t⟩, rfl⟩ := surjective_mobQ x
  let u : ℕ → I × I := fun n ↦ (pushIn (seqA n) ⟨(seqA_mem n).1.le, (seqA_mem n).2⟩ s,
    pushIn (seqA n) ⟨(seqA_mem n).1.le, (seqA_mem n).2⟩ t)
  have hlim : Tendsto (fun n ↦ mobQ (u n)) atTop (𝓝 (mobQ (s, t))) :=
    (continuous_mobQ.tendsto _).comp ((tendsto_pushIn s).prodMk_nhds (tendsto_pushIn t))
  refine mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ ?_)
  have hs := pushIn_mem (seqA n) (seqA_mem n) s
  have ht := pushIn_mem (seqA n) (seqA_mem n) t
  exact ⟨⟨u n, hs.1, hs.2, ht.2⟩, ht.1, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4583

end

end _Consolidated_006
