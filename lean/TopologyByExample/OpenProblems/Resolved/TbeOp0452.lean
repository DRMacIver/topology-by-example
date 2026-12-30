/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import Mathlib.Algebra.Group.MinimalAxioms
import TopologyByExample.Theorems.SparseTwin053

/-!
# Precompact groups homeomorphic to Raĭkov-complete groups are compact

A precompact Hausdorff topological group which is homeomorphic to a Raĭkov-complete group is
compact (TBE-OP-0452; Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*,
Open Problem 3.7.2).

Let `H` be the Raĭkov-complete group and `j : H → K` the embedding of its underlying space as a
dense subgroup of a compact group, obtained from the precompact group law. The closed normal
subgroups `N` of `K` serve as sets of coordinates. Such a set is *good* if `H`, with the topology
induced from `K ⧸ N`, is a topological group for its own law. Good sets are closed under
intersections, and under products because two points of `K ⧸ A` and `K ⧸ B` which agree in
`K ⧸ AB` lift jointly. Every `Gδ` coordinate set can be enlarged to a good one by the countable
chain condition of compact groups. For good `Gδ` sets the two-sided completions of `H` form an
inverse system with open surjective bonding maps, in which compatible points can be joined, so
every point of every completion lies on a thread. Raĭkov completeness of `H` says that every
thread comes from `H`. Hence the image of `H` in each metrizable quotient of `K` is completely
metrizable, therefore a dense `Gδ` subgroup, therefore everything. Consequently `j` is onto.

## Main result

* `TbeOp0452.proved`: the catalogue statement
  `At372PrecompactGroupHomeoRaikovCompleteIsCompact`.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Function Topology TopologicalSpace MeasureTheory
open TopologyByExample TopologyByExample.OpenProblems
open scoped Uniformity Pointwise

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0452

/-! ## Completion of a group for its two-sided uniformity -/

section Raikov

/-- A group carrying the two-sided uniformity of its topology. -/
class TwoSided (D : Type) [Group D] [UniformSpace D] : Prop extends IsTopologicalGroup D where
  uniformity_eq : 𝓤 D = comap (fun p : D × D => p.1⁻¹ * p.2) (𝓝 1) ⊓
    comap (fun p : D × D => p.2 * p.1⁻¹) (𝓝 1)

/-- The two-sided uniformity of a topological group. -/
@[expose, reducible] def twoSidedUniformity (D : Type) [Group D] [t : TopologicalSpace D]
    [IsTopologicalGroup D] : UniformSpace D :=
  (IsTopologicalGroup.leftUniformSpace D ⊓ IsTopologicalGroup.rightUniformSpace D).replaceTopology
    (by
      rw [UniformSpace.toTopologicalSpace_inf]
      exact (inf_idem t).symm)

theorem twoSided_of (D : Type) [Group D] [t : TopologicalSpace D] [IsTopologicalGroup D] :
    @TwoSided D _ (twoSidedUniformity D) :=
  letI := twoSidedUniformity D
  { (inferInstance : IsTopologicalGroup D) with
    uniformity_eq := rfl }

variable {D : Type} [Group D] [UniformSpace D] [TwoSided D]

theorem cauchy_iff_two (F : Filter D) : Cauchy F ↔ F.NeBot ∧
    Tendsto (fun p : D × D => p.1⁻¹ * p.2) (F ×ˢ F) (𝓝 1) ∧
    Tendsto (fun p : D × D => p.2 * p.1⁻¹) (F ×ˢ F) (𝓝 1) := by
  rw [Cauchy, TwoSided.uniformity_eq, le_inf_iff, tendsto_iff_comap, tendsto_iff_comap]

theorem cauchy_mul {F G : Filter D} (hF : Cauchy F) (hG : Cauchy G) :
    Cauchy (map (fun p : D × D => p.1 * p.2) (F ×ˢ G)) := by
  rw [cauchy_iff_two] at hF hG
  obtain ⟨hFn, hFl, hFr⟩ := hF
  obtain ⟨hGn, hGl, hGr⟩ := hG
  have key : ∀ U ∈ 𝓝 (1 : D), ∃ V ∈ 𝓝 (1 : D),
      ∀ a ∈ V, ∀ b ∈ V, ∀ c ∈ V, ∀ d ∈ V, a * b * c * d ∈ U := by
    intro U hU
    obtain ⟨W, hW, hWU⟩ := exists_nhds_one_split hU
    obtain ⟨V, hV, hVW⟩ := exists_nhds_one_split hW
    refine ⟨V, hV, fun a ha b hb c hc d hd => ?_⟩
    have := hWU _ (hVW a ha b hb) _ (hVW c hc d hd)
    simpa only [mul_assoc] using this
  rw [cauchy_iff_two, prod_map_map_eq, tendsto_map'_iff, tendsto_map'_iff]
  refine ⟨map_neBot, ?_, ?_⟩
  · rw [tendsto_def]
    intro U hU
    obtain ⟨V, hV, hVU⟩ := key U hU
    obtain ⟨t, ht, htt⟩ := mem_prod_same_iff.1 (inter_mem (hGl hV) (hGr hV))
    obtain ⟨y₀, hy₀⟩ := hGn.nonempty_of_mem ht
    have hc : Tendsto (fun z : D => y₀⁻¹ * z * y₀) (𝓝 1) (𝓝 1) := by
      have : Continuous (fun z : D => y₀⁻¹ * z * y₀) := by fun_prop
      simpa using this.tendsto 1
    obtain ⟨s, hs, hss⟩ := mem_prod_same_iff.1 (hFl (hc hV))
    refine mem_of_superset (prod_mem_prod (prod_mem_prod hs ht) (prod_mem_prod hs ht)) ?_
    rintro ⟨⟨x, y⟩, ⟨x', y'⟩⟩ ⟨⟨hx, hy⟩, ⟨hx', hy'⟩⟩
    have h1 : y⁻¹ * y₀ ∈ V := (htt (mk_mem_prod hy hy₀)).1
    have h2 : y₀⁻¹ * (x⁻¹ * x') * y₀ ∈ V := hss (mk_mem_prod hx hx')
    have h3 : y₀⁻¹ * y ∈ V := (htt (mk_mem_prod hy₀ hy)).1
    have h4 : y⁻¹ * y' ∈ V := (htt (mk_mem_prod hy hy')).1
    have := hVU _ h1 _ h2 _ h3 _ h4
    have e : (x * y)⁻¹ * (x' * y') =
        y⁻¹ * y₀ * (y₀⁻¹ * (x⁻¹ * x') * y₀) * (y₀⁻¹ * y) * (y⁻¹ * y') := by group
    change (x * y)⁻¹ * (x' * y') ∈ U
    rw [e]
    exact this
  · rw [tendsto_def]
    intro U hU
    obtain ⟨V, hV, hVU⟩ := key U hU
    obtain ⟨s, hs, hss⟩ := mem_prod_same_iff.1 (inter_mem (hFl hV) (hFr hV))
    obtain ⟨x₀, hx₀⟩ := hFn.nonempty_of_mem hs
    have hc : Tendsto (fun z : D => x₀ * z * x₀⁻¹) (𝓝 1) (𝓝 1) := by
      have : Continuous (fun z : D => x₀ * z * x₀⁻¹) := by fun_prop
      simpa using this.tendsto 1
    obtain ⟨t, ht, htt⟩ := mem_prod_same_iff.1 (hGr (hc hV))
    refine mem_of_superset (prod_mem_prod (prod_mem_prod hs ht) (prod_mem_prod hs ht)) ?_
    rintro ⟨⟨x, y⟩, ⟨x', y'⟩⟩ ⟨⟨hx, hy⟩, ⟨hx', hy'⟩⟩
    have h1 : x' * x₀⁻¹ ∈ V := (hss (mk_mem_prod hx₀ hx')).2
    have h2 : x₀ * (y' * y⁻¹) * x₀⁻¹ ∈ V := htt (mk_mem_prod hy hy')
    have h3 : x₀ * x'⁻¹ ∈ V := (hss (mk_mem_prod hx' hx₀)).2
    have h4 : x' * x⁻¹ ∈ V := (hss (mk_mem_prod hx hx')).2
    have := hVU _ h1 _ h2 _ h3 _ h4
    have e : (x' * y') * (x * y)⁻¹ =
        x' * x₀⁻¹ * (x₀ * (y' * y⁻¹) * x₀⁻¹) * (x₀ * x'⁻¹) * (x' * x⁻¹) := by group
    change (x' * y') * (x * y)⁻¹ ∈ U
    rw [e]
    exact this

/-- A continuous homomorphism is uniformly continuous for the two-sided uniformities. -/
theorem uniformContinuous_hom {E : Type} [Group E] [UniformSpace E] [TwoSided E]
    (φ : D →* E) (hφ : Continuous φ) : UniformContinuous φ := by
  have h1 : Tendsto φ (𝓝 1) (𝓝 1) := by simpa using hφ.tendsto 1
  rw [UniformContinuous, TwoSided.uniformity_eq, TwoSided.uniformity_eq, tendsto_inf,
    tendsto_comap_iff, tendsto_comap_iff]
  constructor
  · refine ((h1.comp tendsto_comap).mono_left inf_le_left).congr fun p => ?_
    simp
  · refine ((h1.comp tendsto_comap).mono_left inf_le_right).congr fun p => ?_
    simp

theorem uniformContinuous_inv_two : UniformContinuous (fun x : D => x⁻¹) := by
  have h1 : Tendsto (fun x : D => x⁻¹) (𝓝 1) (𝓝 1) := by
    simpa using (continuous_inv (G := D)).tendsto 1
  have h : Tendsto (Prod.map (fun x : D => x⁻¹) (fun x : D => x⁻¹)) (𝓤 D) (𝓤 D) := by
    conv => arg 3; rw [TwoSided.uniformity_eq]
    rw [tendsto_inf, tendsto_comap_iff, tendsto_comap_iff]
    constructor
    · have : Tendsto (fun p : D × D => p.2 * p.1⁻¹) (𝓤 D) (𝓝 1) := by
        rw [TwoSided.uniformity_eq]; exact tendsto_comap.mono_left inf_le_right
      refine (h1.comp this).congr fun p => ?_
      simp
    · have : Tendsto (fun p : D × D => p.1⁻¹ * p.2) (𝓤 D) (𝓝 1) := by
        rw [TwoSided.uniformity_eq]; exact tendsto_comap.mono_left inf_le_left
      refine (h1.comp this).congr fun p => ?_
      simp
  exact h

open UniformSpace Completion

theorem tendsto_mul_completion (a b : Completion D) :
    ∃ c : Completion D, Tendsto (fun p : D × D => ((p.1 * p.2 : D) : Completion D))
      (comap (Prod.map ((↑) : D → Completion D) (↑)) (𝓝 (a, b))) (𝓝 c) := by
  have di := isDenseInducing_coe (α := D)
  have hc : ∀ a : Completion D, Cauchy (comap ((↑) : D → Completion D) (𝓝 a)) := fun a =>
    have := di.comap_nhds_neBot a
    cauchy_nhds.comap' (isUniformInducing_coe D).comap_uniformity.le this
  have e : comap (Prod.map ((↑) : D → Completion D) (↑)) (𝓝 (a, b)) =
      comap ((↑) : D → Completion D) (𝓝 a) ×ˢ comap ((↑) : D → Completion D) (𝓝 b) := by
    rw [nhds_prod_eq, prod_comap_comap_eq]
    rfl
  rw [e]
  have h := (cauchy_mul (hc a) (hc b)).map (uniformContinuous_coe D)
  rw [Filter.map_map] at h
  exact CompleteSpace.complete h

/-- Multiplication extended from the dense subgroup to the two-sided completion. -/
noncomputable scoped instance instMulCompletion : Mul (Completion D) :=
  ⟨fun a b => ((isDenseInducing_coe.prodMap isDenseInducing_coe).extend
    (fun p : D × D => ((p.1 * p.2 : D) : Completion D))) (a, b)⟩

/-- The image of the identity in the completion. -/
noncomputable scoped instance instOneCompletion : One (Completion D) :=
  ⟨((1 : D) : Completion D)⟩

/-- Inversion extended using uniform continuity for the two-sided uniformity. -/
noncomputable scoped instance instInvCompletion : Inv (Completion D) :=
  ⟨Completion.map fun x : D => x⁻¹⟩

scoped instance instContinuousMulCompletion : ContinuousMul (Completion D) :=
  ⟨(isDenseInducing_coe.prodMap isDenseInducing_coe).continuous_extend
    fun x => tendsto_mul_completion x.1 x.2⟩

scoped instance instContinuousInvCompletion : ContinuousInv (Completion D) :=
  ⟨(Completion.uniformContinuous_map (f := fun x : D => x⁻¹)).continuous⟩

theorem coe_mul' (x y : D) : ((x * y : D) : Completion D) = x * y := by
  have h : Continuous (fun p : D × D => ((p.1 * p.2 : D) : Completion D)) :=
    (continuous_coe D).comp continuous_mul
  exact ((isDenseInducing_coe.prodMap isDenseInducing_coe).extend_eq h (x, y)).symm

theorem coe_inv' (x : D) : ((x⁻¹ : D) : Completion D) = (x : Completion D)⁻¹ :=
  (map_coe uniformContinuous_inv_two x).symm

omit [TwoSided D] in
theorem coe_one' : ((1 : D) : Completion D) = 1 := rfl

/-- The group structure on the two-sided completion, obtained by density. -/
noncomputable scoped instance instGroupCompletion : Group (Completion D) :=
  Group.ofLeftAxioms
    (fun a b c => by
      refine Completion.induction_on₃ a b c (isClosed_eq (by fun_prop) (by fun_prop)) ?_
      intro a b c
      simp only [← coe_mul', mul_assoc])
    (fun a => by
      refine Completion.induction_on a (isClosed_eq (by fun_prop) (by fun_prop)) ?_
      intro a
      rw [← coe_one', ← coe_mul', one_mul])
    (fun a => by
      refine Completion.induction_on a (isClosed_eq (by fun_prop) continuous_const) ?_
      intro a
      rw [← coe_inv', ← coe_mul', inv_mul_cancel, coe_one'])

scoped instance instIsTopologicalGroupCompletion : IsTopologicalGroup (Completion D) where
  continuous_mul := continuous_mul
  continuous_inv := continuous_inv

/-- The dense embedding of a group into its completion, as a homomorphism. -/
@[expose] noncomputable def coeHom : D →* Completion D where
  toFun := (↑)
  map_one' := rfl
  map_mul' := coe_mul'

theorem countable_uniformity_completion [(𝓝 (1 : D)).IsCountablyGenerated] :
    (𝓤 (Completion D)).IsCountablyGenerated := by
  have : (𝓤 D).IsCountablyGenerated := by
    rw [TwoSided.uniformity_eq]; infer_instance
  obtain ⟨s, hs⟩ := (𝓤 D).exists_antitone_basis
  have di := isDenseInducing_coe (α := D)
  have h : (𝓤 (Completion D)).HasBasis (fun _ : ℕ => True)
      fun n => closure (Prod.map ((↑) : D → Completion D) (↑) '' s n) := by
    refine ⟨fun t => ⟨fun ht => ?_, fun ⟨n, _, hn⟩ => ?_⟩⟩
    · obtain ⟨u, hu, huc, hut⟩ := mem_uniformity_isClosed ht
      have : Prod.map ((↑) : D → Completion D) (↑) ⁻¹' u ∈ 𝓤 D := by
        rw [← (isUniformInducing_coe D).comap_uniformity]
        exact preimage_mem_comap hu
      obtain ⟨n, hn⟩ := hs.mem_iff.1 this
      exact ⟨n, trivial, (closure_minimal (image_subset_iff.2 hn) huc).trans hut⟩
    · have hmem : s n ∈ 𝓤 D := hs.mem n
      rw [← (isUniformInducing_coe D).comap_uniformity] at hmem
      obtain ⟨u, hu, hus⟩ := mem_comap.1 hmem
      obtain ⟨v, ⟨hv, hvo⟩, hvu⟩ := uniformity_hasBasis_open.mem_iff.1 hu
      refine mem_of_superset hv fun p hp => hn ?_
      have dr : DenseRange (Prod.map ((↑) : D → Completion D) ((↑) : D → Completion D)) :=
        denseRange_coe.prodMap denseRange_coe
      refine closure_mono ?_ (dr.open_subset_closure_inter hvo hp)
      rintro q ⟨hq, ⟨d, rfl⟩⟩
      exact ⟨d, hus (hvu hq), rfl⟩
  exact h.isCountablyGenerated

/-- The image of an open set under an almost open map from a complete second countable space
contains a dense `Gδ` subset of the interior of its closure. -/
theorem exists_residual_subset_image {A C : Type} [MetricSpace A] [CompleteSpace A]
    [SecondCountableTopology A] [TopologicalSpace C] [T2Space C] (r : A → C) (hr : Continuous r)
    (ha : ∀ P : Set A, IsOpen P → ∀ a ∈ P, r a ∈ interior (closure (r '' P)))
    (U : Set A) (hU : IsOpen U) :
    ∃ g : ℕ → Set C, (∀ n, IsOpen (g n)) ∧
      (∀ n, interior (closure (r '' U)) ⊆ closure (g n)) ∧
      interior (closure (r '' U)) ∩ (⋂ n, g n) ⊆ r '' U := by
  obtain ⟨b, hbc, hbe, hb⟩ := exists_countable_basis A
  have hbne : b.Nonempty ∨ U = ∅ := by
    rcases U.eq_empty_or_nonempty with h | ⟨x, hx⟩
    · exact Or.inr h
    · obtain ⟨v, hv, -⟩ := hb.exists_subset_of_mem_open hx hU
      exact Or.inl ⟨v, hv⟩
  rcases hbne with hbne | rfl
  swap
  · refine ⟨fun _ => ∅, fun _ => isOpen_empty, fun _ => ?_, ?_⟩ <;> simp
  obtain ⟨Q, hQ⟩ := hbc.exists_eq_range hbne
  have hQo : ∀ i, IsOpen (Q i) := fun i => hb.isOpen (hQ ▸ mem_range_self i)
  let O : Set A → Set C := fun P => interior (closure (r '' P))
  let good : ℕ → Set A → ℕ → Prop := fun n P i =>
    closure (Q i) ⊆ P ∧ ∀ x ∈ Q i, ∀ y ∈ Q i, dist x y ≤ 1 / (n + 1)
  let E : ℕ → Set A → ℕ → Set C := fun n P i => ⋃ j, ⋃ (_ : j < i ∧ good n P j), O (Q j)
  let child : ℕ → Set A × Set C → ℕ → Set C := fun n p i =>
    (p.2 ∩ O (Q i)) \ closure (E n p.1 i)
  let L : ℕ → Set (Set A × Set C) := fun n => Nat.rec (motive := fun _ => Set (Set A × Set C))
    {(U, O U)} (fun n S => {q | ∃ p ∈ S, ∃ i, good n p.1 i ∧ q = (Q i, child n p i)}) n
  have hL0 : L 0 = {(U, O U)} := rfl
  have hLs : ∀ n, L (n + 1) = {q | ∃ p ∈ L n, ∃ i, good n p.1 i ∧ q = (Q i, child n p i)} :=
    fun n => rfl
  have hLp : ∀ n, ∀ p ∈ L n, IsOpen p.1 ∧ IsOpen p.2 ∧ p.2 ⊆ O p.1 := by
    intro n
    induction n with
    | zero =>
      rintro p rfl
      exact ⟨hU, isOpen_interior, Subset.rfl⟩
    | succ n ih =>
      rintro q ⟨p, hp, i, -, rfl⟩
      exact ⟨hQo i, ((ih p hp).2.1.inter isOpen_interior).sdiff isClosed_closure,
        sdiff_subset.trans inter_subset_right⟩
  have hdisj : ∀ n, ∀ p ∈ L n, ∀ q ∈ L n, ∀ y, y ∈ p.2 → y ∈ q.2 → p = q := by
    intro n
    induction n with
    | zero =>
      rintro p rfl q rfl y - -
      rfl
    | succ n ih =>
      rintro q ⟨p, hp, i, hi, rfl⟩ q' ⟨p', hp', i', hi', rfl⟩ y hy hy'
      obtain rfl := ih p hp p' hp' y hy.1.1 hy'.1.1
      rcases lt_trichotomy i i' with h | rfl | h
      · exact (hy'.2 (subset_closure (mem_iUnion₂.2 ⟨i, ⟨h, hi⟩, hy.1.2⟩))).elim
      · rfl
      · exact (hy.2 (subset_closure (mem_iUnion₂.2 ⟨i', ⟨h, hi'⟩, hy'.1.2⟩))).elim
  let g : ℕ → Set C := fun n => ⋃ p ∈ L n, p.2
  have hgo : ∀ n, IsOpen (g n) := fun n => isOpen_biUnion fun p hp => (hLp n p hp).2.1
  have hgd : ∀ n, O U ⊆ closure (g n) := by
    intro n
    induction n with
    | zero =>
      refine Subset.trans ?_ subset_closure
      exact fun y hy => mem_biUnion (x := (U, O U)) (by rw [hL0]; rfl) hy
    | succ n ih =>
      refine ih.trans (closure_minimal ?_ isClosed_closure)
      intro y hy
      obtain ⟨p, hp, hyp⟩ := mem_iUnion₂.1 hy
      obtain ⟨hPo, hWo, hWO⟩ := hLp n p hp
      rw [mem_closure_iff]
      intro N hN hyN
      have hyc : y ∈ closure (r '' p.1) := interior_subset (hWO hyp)
      obtain ⟨z, ⟨hzN, hzW⟩, ⟨x, hx, rfl⟩⟩ :=
        mem_closure_iff.1 hyc (N ∩ p.2) (hN.inter hWo) ⟨hyN, hyp⟩
      have hex : ∃ i, good n p.1 i ∧ r x ∈ O (Q i) := by
        obtain ⟨T, hT, hTc, hTP⟩ := exists_mem_nhds_isClosed_subset (hPo.mem_nhds hx)
        have hn : (0 : ℝ) < 1 / (n + 1) / 2 := by positivity
        have hW : interior T ∩ Metric.ball x (1 / (n + 1) / 2) ∈ 𝓝 x :=
          inter_mem (interior_mem_nhds.2 hT) (Metric.ball_mem_nhds x hn)
        obtain ⟨v, hvb, hxv, hvW⟩ := hb.mem_nhds_iff.1 hW
        rw [hQ] at hvb
        obtain ⟨i, rfl⟩ := hvb
        refine ⟨i, ⟨?_, fun a haa c hcc => ?_⟩, ha _ (hQo i) x hxv⟩
        · exact (closure_minimal (fun z hz => interior_subset (hvW hz).1) hTc).trans hTP
        · have h1 := (hvW haa).2
          have h2 := (hvW hcc).2
          rw [Metric.mem_ball] at h1 h2
          have := dist_triangle_right a c x
          linarith
      -- the least index of an allowed child meeting the open set has no earlier neighbour
      have hex' : ∃ i, good n p.1 i ∧ (N ∩ p.2 ∩ O (Q i)).Nonempty := by
        obtain ⟨i, hi, hxi⟩ := hex
        exact ⟨i, hi, r x, ⟨hzN, hzW⟩, hxi⟩
      classical
      have hk := Nat.find_spec hex'
      obtain ⟨v, hv⟩ := hk.2
      have hvc : v ∉ closure (E n p.1 (Nat.find hex')) := by
        intro h
        obtain ⟨w, hwN, hw⟩ := mem_closure_iff.1 h (N ∩ p.2) (hN.inter hWo) hv.1
        obtain ⟨j, hj, hwj⟩ := mem_iUnion₂.1 hw
        exact Nat.find_min hex' hj.1 ⟨hj.2, w, hwN, hwj⟩
      exact ⟨v, hv.1.1, mem_biUnion (x := (Q (Nat.find hex'), child n p (Nat.find hex')))
        (by rw [hLs]; exact ⟨p, hp, _, hk.1, rfl⟩) ⟨⟨hv.1.2, hv.2⟩, hvc⟩⟩
  refine ⟨g, hgo, hgd, ?_⟩
  rintro y ⟨hyU, hy⟩
  have hex : ∀ n, ∃ p ∈ L n, y ∈ p.2 := fun n => by
    simpa only [g, mem_iUnion, exists_prop] using mem_iInter.1 hy n
  choose p hp hyp using hex
  have hstep : ∀ n, closure (p (n + 1)).1 ⊆ (p n).1 ∧
      ∀ a ∈ (p (n + 1)).1, ∀ c ∈ (p (n + 1)).1, dist a c ≤ 1 / (n + 1) := by
    intro n
    obtain ⟨p', hp', i, hi, he⟩ := hp (n + 1)
    have hy' := hyp (n + 1)
    rw [he] at hy' ⊢
    obtain rfl := hdisj n p' hp' (p n) (hp n) y hy'.1.1 (hyp n)
    exact hi
  have hyc : ∀ n, y ∈ closure (r '' (p n).1) := fun n =>
    interior_subset ((hLp n _ (hp n)).2.2 (hyp n))
  have hne : ∀ n, (p n).1.Nonempty := fun n => by
    have : (r '' (p n).1).Nonempty := closure_nonempty_iff.1 ⟨y, hyc n⟩
    exact this.of_image
  choose x hx using hne
  have hanti : Antitone fun n => (p n).1 :=
    antitone_nat_of_succ_le fun n => subset_closure.trans (hstep n).1
  have hcau : CauchySeq x := by
    refine Metric.cauchySeq_iff'.2 fun ε hε => ?_
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N + 1, fun n hn => lt_of_le_of_lt ?_ hN⟩
    exact (hstep N).2 _ (hanti hn (hx n)) _ (hx (N + 1))
  obtain ⟨z, hz⟩ := cauchySeq_tendsto_of_complete hcau
  have hzc : ∀ n, z ∈ closure (p n).1 := fun n =>
    mem_closure_of_tendsto hz ((eventually_ge_atTop n).mono fun m hm => hanti hm (hx m))
  have hzp : ∀ n, z ∈ (p n).1 := fun n => (hstep n).1 (hzc (n + 1))
  refine ⟨z, ?_, ?_⟩
  · have := hzp 0
    have h0 : p 0 = (U, O U) := hp 0
    rwa [h0] at this
  by_contra hne'
  obtain ⟨T, S, hT, hS, hzT, hyS, hTS⟩ := t2_separation hne'
  obtain ⟨ε, hε, hεT⟩ := Metric.isOpen_iff.1 (hT.preimage hr) z hzT
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  obtain ⟨w, hwS, a, haa, rfl⟩ := mem_closure_iff.1 (hyc (N + 1)) S hS hyS
  have : a ∈ Metric.ball z ε :=
    Metric.mem_ball.2 (lt_of_le_of_lt ((hstep N).2 a haa z (hzp (N + 1))) hN)
  exact hTS.le_bot ⟨hεT this, hwS⟩

/-- A continuous homomorphism with complete second countable metrizable source which is almost
open and has dense range is open and surjective. -/
theorem open_surjective {A C : Type} [Group A] [MetricSpace A] [CompleteSpace A]
    [SecondCountableTopology A] [IsTopologicalGroup A] [Group C] [TopologicalSpace C]
    [IsTopologicalGroup C] [T2Space C] [BaireSpace C] (r : A →* C) (hr : Continuous r)
    (ha : ∀ U ∈ 𝓝 (1 : A), closure (r '' U) ∈ 𝓝 (1 : C)) (hd : DenseRange r) :
    IsOpenMap r ∧ Surjective r := by
  have hao : ∀ P : Set A, IsOpen P → ∀ a ∈ P, r a ∈ interior (closure (r '' P)) := by
    intro P hP a haP
    have h1 : (fun x => a * x) ⁻¹' P ∈ 𝓝 (1 : A) :=
      (hP.preimage (continuous_const_mul a)).mem_nhds (by simpa using haP)
    have h2 := (isOpenMap_mul_left (r a)).image_mem_nhds (ha _ h1)
    rw [mul_one] at h2
    rw [mem_interior_iff_mem_nhds]
    refine mem_of_superset h2 ?_
    refine (image_closure_subset_closure_image (continuous_const_mul (r a))).trans
      (closure_mono ?_)
    rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    exact ⟨a * x, hx, map_mul r a x⟩
  have key : ∀ U ∈ 𝓝 (1 : A), r '' U ∈ 𝓝 (1 : C) := by
    intro U hU
    have hcont : Tendsto (fun p : A × A => p.1 * p.2⁻¹) (𝓝 (1, 1)) (𝓝 1) := by
      have : Continuous (fun p : A × A => p.1 * p.2⁻¹) := by fun_prop
      simpa using this.tendsto (1, 1)
    have hpre : (fun p : A × A => p.1 * p.2⁻¹) ⁻¹' U ∈ 𝓝 (1 : A) ×ˢ 𝓝 (1 : A) := by
      rw [← nhds_prod_eq]
      exact hcont hU
    obtain ⟨V₀, hV₀, hV₀U⟩ := mem_prod_same_iff.1 hpre
    set V := interior V₀ with hVdef
    have hV1 : (1 : A) ∈ V := mem_interior_iff_mem_nhds.2 hV₀
    obtain ⟨g, hgo, hgd, hgr⟩ :=
      exists_residual_subset_image r hr hao V isOpen_interior
    set W := interior (closure (r '' V)) with hWdef
    have hW1 : (1 : C) ∈ W := by simpa using hao V isOpen_interior 1 hV1
    have hWo : IsOpen W := isOpen_interior
    -- the translates of `W` which meet `W`
    have hN : {h : C | ∃ w ∈ W, h * w ∈ W} ∈ 𝓝 (1 : C) := by
      filter_upwards [hWo.mem_nhds hW1] with h hh
      exact ⟨1, hW1, by rwa [mul_one]⟩
    refine mem_of_superset hN ?_
    rintro h ⟨w, hw, hhw⟩
    -- a generic point of the intersection
    let E : Set C := W ∩ (fun z => h * z) ⁻¹' W
    have hE : IsOpen E := hWo.inter (hWo.preimage (continuous_const_mul h))
    have hdense : Dense (⋂ n : ℕ, (g n ∪ (closure E)ᶜ) ∩
        ((fun z => h * z) ⁻¹' g n ∪ (closure E)ᶜ)) := by
      have hd1 : ∀ T : Set C, IsOpen T → E ⊆ closure T → Dense (T ∪ (closure E)ᶜ) := by
        intro T _ hET x
        by_cases hx : x ∈ closure E
        · exact closure_mono subset_union_left (closure_minimal hET isClosed_closure hx)
        · exact subset_closure (Or.inr hx)
      refine dense_iInter_of_isOpen (fun n => ?_) fun n => ?_
      · exact ((hgo n).union isClosed_closure.isOpen_compl).inter
          (((hgo n).preimage (continuous_const_mul h)).union isClosed_closure.isOpen_compl)
      refine Dense.inter_of_isOpen_left (hd1 _ (hgo n) (inter_subset_left.trans (hgd n)))
        (hd1 _ ((hgo n).preimage (continuous_const_mul h)) ?_)
        ((hgo n).union isClosed_closure.isOpen_compl)
      intro x hx
      have h1 : h * x ∈ closure (g n) := hgd n hx.2
      have h2 := (Homeomorph.mulLeft h).preimage_closure (g n)
      change x ∈ closure ((Homeomorph.mulLeft h) ⁻¹' g n)
      rw [← h2]
      exact h1
    obtain ⟨z, hzE, hz⟩ := hdense.inter_open_nonempty E hE ⟨w, hw, hhw⟩
    have hmem := mem_iInter.1 hz
    have hz1 : z ∈ r '' V := hgr ⟨hzE.1, mem_iInter.2 fun n =>
      (hmem n).1.resolve_right fun hc => hc (subset_closure hzE)⟩
    have hz2 : h * z ∈ r '' V := hgr ⟨hzE.2, mem_iInter.2 fun n =>
      (hmem n).2.resolve_right fun hc => hc (subset_closure hzE)⟩
    obtain ⟨a, haV, rfl⟩ := hz1
    obtain ⟨c, hcV, hc⟩ := hz2
    refine ⟨c * a⁻¹, hV₀U (mk_mem_prod (interior_subset hcV) (interior_subset haV)), ?_⟩
    rw [map_mul, map_inv, hc, mul_inv_cancel_right]
  have hopen : IsOpenMap r := by
    refine IsOpenMap.of_nhds_le fun x => ?_
    rw [← map_mul_left_nhds_one x, ← map_mul_left_nhds_one (r x), Filter.map_map]
    have : r ∘ (fun a => x * a) = (fun c => r x * c) ∘ r := by
      funext a; simp
    rw [this, ← Filter.map_map]
    refine map_mono fun U hU => ?_
    exact mem_of_superset (key _ hU) (image_preimage_subset r U)
  refine ⟨hopen, ?_⟩
  have ho : IsOpen (r.range : Set C) := by
    rw [MonoidHom.coe_range]
    exact hopen.isOpen_range
  have hc := r.range.isClosed_of_isOpen ho
  intro y
  have : y ∈ (r.range : Set C) := by
    rw [← hc.closure_eq, MonoidHom.coe_range]
    exact hd y
  exact this

end Raikov

/-! ## Closed normal subgroups of a compact group as coordinate sets -/

section Compact

variable {K : Type} [Group K] [TopologicalSpace K]

/-- A closed normal subgroup. -/
structure CN (K : Type) [Group K] [TopologicalSpace K] where
  /-- The underlying subgroup. -/
  carrier : Subgroup K
  /-- The subgroup is normal. -/
  normal : carrier.Normal
  /-- The subgroup is closed. -/
  closed : IsClosed (carrier : Set K)

instance (N : CN K) : N.carrier.Normal := N.normal

instance (N : CN K) : IsClosed (N.carrier : Set K) := N.closed

/-- The quotient map. -/
@[expose] def pr (N : CN K) : K → K ⧸ N.carrier := QuotientGroup.mk

theorem CN.ext {N M : CN K} (h : N.carrier = M.carrier) : N = M := by
  cases N
  cases M
  subst h
  rfl

/-- The intersection of a family of closed normal subgroups. -/
@[expose] def CN.inter {ι : Sort*} (s : ι → CN K) : CN K where
  carrier := ⨅ i, (s i).carrier
  normal := Subgroup.normal_iInf_normal fun i => (s i).normal
  closed := by
    rw [Subgroup.coe_iInf]
    exact isClosed_iInter fun i => (s i).closed

theorem CN.inter_le {ι : Sort*} (s : ι → CN K) (i : ι) :
    (CN.inter s).carrier ≤ (s i).carrier := iInf_le (fun i => (s i).carrier) i

theorem CN.le_inter {ι : Sort*} (s : ι → CN K) {N : Subgroup K} (h : ∀ i, N ≤ (s i).carrier) :
    N ≤ (CN.inter s).carrier := le_iInf h

/-- The intersection of two closed normal subgroups. -/
@[expose] def CN.meet (A B : CN K) : CN K where
  carrier := A.carrier ⊓ B.carrier
  normal := inferInstance
  closed := by
    rw [Subgroup.coe_inf]
    exact A.closed.inter B.closed

variable [IsTopologicalGroup K] [CompactSpace K] [T2Space K]

/-- The product of two closed normal subgroups. -/
@[expose] def CN.join (A B : CN K) : CN K where
  carrier := A.carrier ⊔ B.carrier
  normal := inferInstance
  closed := by
    rw [Subgroup.mul_normal]
    exact (A.closed.isCompact.mul B.closed.isCompact).isClosed

theorem pr_eq_of_pr_join {A B : CN K} {u v : K} (h : pr (A.join B) u = pr (A.join B) v) :
    ∃ w, pr A w = pr A u ∧ pr B w = pr B v := by
  have h' : u⁻¹ * v ∈ A.carrier ⊔ B.carrier := QuotientGroup.eq.1 h
  obtain ⟨a, ha, b, hb, hab⟩ := Subgroup.mem_sup_of_normal_right.1 h'
  refine ⟨u * a, QuotientGroup.mk_mul_of_mem u ha, QuotientGroup.eq.2 ?_⟩
  have : (u * a)⁻¹ * v = b := by
    rw [mul_inv_rev, mul_assoc, ← hab, inv_mul_cancel_left]
  rwa [this]

omit [CompactSpace K] [IsTopologicalGroup K] [T2Space K] in
theorem continuous_pr (N : CN K) : Continuous (pr N) := QuotientGroup.continuous_mk

omit [CompactSpace K] [T2Space K] in
theorem isOpenMap_pr (N : CN K) : IsOpenMap (pr N) := QuotientGroup.isOpenMap_coe

omit [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K] [T2Space K] in
theorem surjective_mk (N : Subgroup K) : Surjective (QuotientGroup.mk : K → K ⧸ N) :=
  QuotientGroup.mk_surjective

/-- A closed normal subgroup is small if it is a `Gδ` set. -/
@[expose] def Small (N : CN K) : Prop := IsGδ (N.carrier : Set K)

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] in
theorem small_inter {ι : Type*} [Countable ι] {s : ι → CN K} (h : ∀ i, Small (s i)) :
    Small (CN.inter s) := by
  change IsGδ ((⨅ i, (s i).carrier : Subgroup K) : Set K)
  rw [Subgroup.coe_iInf]
  exact IsGδ.iInter h

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] in
theorem small_meet {A B : CN K} (hA : Small A) (hB : Small B) : Small (A.meet B) := by
  change IsGδ ((A.carrier ⊓ B.carrier : Subgroup K) : Set K)
  rw [Subgroup.coe_inf]
  exact IsGδ.inter hA hB

omit [T2Space K] in
/-- Every neighbourhood of the identity contains a small closed normal subgroup. -/
theorem exists_small (U : Set K) (hU : U ∈ 𝓝 (1 : K)) :
    ∃ N : CN K, Small N ∧ (N.carrier : Set K) ⊆ U := by
  have step : ∀ V ∈ 𝓝 (1 : K), ∃ W ∈ 𝓝 (1 : K), IsClosed W ∧ (∀ x ∈ W, x⁻¹ ∈ W) ∧
      (∀ x ∈ W, ∀ g : K, g * x * g⁻¹ ∈ W) ∧ ∀ x ∈ W, ∀ y ∈ W, x * y ∈ V := by
    intro V hV
    obtain ⟨T, hT, hTc, hTi, hTV⟩ := exists_closed_nhds_one_inv_eq_mul_subset hV
    let W : Set K := {x | ∀ g : K, g * x * g⁻¹ ∈ T}
    have hWT : ∀ x ∈ W, x ∈ T := fun x hx => by simpa using hx 1
    have hW : W ∈ 𝓝 (1 : K) := by
      have := isCompact_univ.eventually_forall_of_forall_eventually (x₀ := (1 : K))
        (P := fun x g : K => g * x * g⁻¹ ∈ T) fun g _ => by
          have hc : Continuous (fun z : K × K => z.2 * z.1 * z.2⁻¹) := by fun_prop
          have := hc.tendsto (1, g)
          simp only [mul_one, mul_inv_cancel] at this
          exact mem_map.1 (this hT)
      exact this.mono fun x hx g => hx g (mem_univ g)
    refine ⟨W, hW, ?_, fun x hx g => ?_, fun x hx g h => ?_,
      fun x hx y hy => hTV (mul_mem_mul (hWT x hx) (hWT y hy))⟩
    · have : W = ⋂ g : K, (fun x => g * x * g⁻¹) ⁻¹' T := by
        ext x; simp [W]
      rw [this]
      exact isClosed_iInter fun g => hTc.preimage (by fun_prop)
    · have : g * x⁻¹ * g⁻¹ = (g * x * g⁻¹)⁻¹ := by group
      rw [this, ← Set.mem_inv, hTi]
      exact hx g
    · have : h * (g * x * g⁻¹) * h⁻¹ = (h * g) * x * (h * g)⁻¹ := by group
      rw [this]
      exact hx (h * g)
  choose! W hW hWc hWi hWn hWm using step
  let V : ℕ → Set K := fun n => Nat.rec (W U) (fun _ X => W X) n
  have hV : ∀ n, V n ∈ 𝓝 (1 : K) := by
    intro n
    induction n with
    | zero => exact hW U hU
    | succ n ih => exact hW _ ih
  have hVsub : ∀ n, ∀ x ∈ V (n + 1), ∀ y ∈ V (n + 1), x * y ∈ V n := fun n => hWm _ (hV n)
  have hVinv : ∀ n, ∀ x ∈ V n, x⁻¹ ∈ V n := by
    rintro (_ | n)
    exacts [hWi U hU, hWi _ (hV n)]
  have hVn : ∀ n, ∀ x ∈ V n, ∀ g : K, g * x * g⁻¹ ∈ V n := by
    rintro (_ | n)
    exacts [hWn U hU, hWn _ (hV n)]
  have hVc : ∀ n, IsClosed (V n) := by
    rintro (_ | n)
    exacts [hWc U hU, hWc _ (hV n)]
  let N : Subgroup K :=
    { carrier := ⋂ n, V n
      one_mem' := mem_iInter.2 fun n => mem_of_mem_nhds (hV n)
      mul_mem' := fun ha hb => mem_iInter.2 fun n =>
        hVsub n _ (mem_iInter.1 ha (n + 1)) _ (mem_iInter.1 hb (n + 1))
      inv_mem' := fun ha => mem_iInter.2 fun n => hVinv n _ (mem_iInter.1 ha n) }
  have hN : N.Normal := ⟨fun x hx g => mem_iInter.2 fun n => hVn n x (mem_iInter.1 hx n) g⟩
  refine ⟨⟨N, hN, isClosed_iInter hVc⟩, ?_, ?_⟩
  · have : (N : Set K) = ⋂ n, interior (V n) := by
      refine Subset.antisymm (fun x hx => mem_iInter.2 fun n => ?_)
        (iInter_mono fun n => interior_subset)
      have h1 : (fun y => x * y) '' interior (V (n + 1)) ⊆ interior (V n) := by
        refine interior_maximal ?_ (isOpenMap_mul_left x _ isOpen_interior)
        rintro _ ⟨y, hy, rfl⟩
        exact hVsub n x (mem_iInter.1 hx (n + 1)) y (interior_subset hy)
      exact h1 ⟨1, mem_interior_iff_mem_nhds.2 (hV (n + 1)), mul_one x⟩
    change IsGδ (N : Set K)
    rw [this]
    exact IsGδ.iInter_of_isOpen fun n => isOpen_interior
  · intro x hx
    have h1 : (1 : K) ∈ V 1 := mem_of_mem_nhds (hV 1)
    have h2 : x * 1 ∈ V 0 := hVsub 0 x (mem_iInter.1 hx 1) 1 h1
    rw [mul_one] at h2
    have h3 : x * 1 ∈ U := by
      have := hWm U hU x h2 1 (mem_of_mem_nhds (hV 0))
      exact this
    rwa [mul_one] at h3

omit [T2Space K] [Group K] [IsTopologicalGroup K] in
/-- In a compact space, if a filtered intersection of closed sets lies in a Gδ set, then
a countable subfamily already has intersection inside that set. -/
theorem exists_seq_subset {ι : Type*} (F : ι → Set K) (hF : ∀ i, IsClosed (F i))
    (hdir : ∀ t : Finset ι, ∃ i, F i ⊆ ⋂ j ∈ t, F j) {T : Set K} (hT : IsGδ T)
    (h : ⋂ i, F i ⊆ T) : ∃ q : ℕ → ι, ⋂ n, F (q n) ⊆ T := by
  obtain ⟨W, hW, rfl⟩ := hT.eq_iInter_nat
  have : ∀ n, ∃ i, F i ⊆ W n := by
    intro n
    have hcov : (W n)ᶜ ⊆ ⋃ i, (F i)ᶜ := by
      intro x hx
      rw [← compl_iInter]
      exact fun hx' => hx (mem_iInter.1 (h hx') n)
    obtain ⟨t, ht⟩ := (hW n).isClosed_compl.isCompact.elim_finite_subcover _
      (fun i => (hF i).isOpen_compl) hcov
    obtain ⟨i, hi⟩ := hdir t
    refine ⟨i, fun x hx => by_contra fun hxW => ?_⟩
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (ht hxW)
    exact hxj (mem_iInter₂.1 (hi hx) j hj)
  choose q hq using this
  exact ⟨q, iInter_mono hq⟩

omit [T2Space K] in
theorem countable_nhds_quotient {N : CN K} (hN : Small N) :
    (𝓝 (1 : K ⧸ N.carrier)).IsCountablyGenerated := by
  have h1 : IsGδ ({1} : Set (K ⧸ N.carrier)) := by
    obtain ⟨W, hW, hWe⟩ := IsGδ.eq_iInter_nat hN
    have : ({1} : Set (K ⧸ N.carrier)) = ⋂ n, (pr N '' (W n)ᶜ)ᶜ := by
      have hN1 : ∀ v : K, pr N v = 1 ↔ ∀ n, v ∈ W n := fun v => by
        rw [show pr N v = 1 ↔ v ∈ (N.carrier : Set K) from QuotientGroup.eq_one_iff v, hWe,
          mem_iInter]
      ext z
      obtain ⟨w, rfl⟩ : ∃ w, pr N w = z := surjective_mk N.carrier z
      rw [mem_singleton_iff, mem_iInter]
      constructor
      · rintro hw n ⟨v, hv, hvw⟩
        exact hv ((hN1 v).1 (hvw.trans hw) n)
      · intro hw
        refine (hN1 w).2 fun n => by_contra fun hc => hw n ⟨w, hc, rfl⟩
    rw [this]
    refine IsGδ.iInter_of_isOpen fun n => ?_
    exact ((hW n).isClosed_compl.isCompact.image (continuous_pr N)).isClosed.isOpen_compl
  obtain ⟨W, hW, hWe⟩ := h1.eq_iInter_nat
  have hmem : ∀ n, (1 : K ⧸ N.carrier) ∈ W n := fun n => by
    have : (1 : K ⧸ N.carrier) ∈ ({1} : Set (K ⧸ N.carrier)) := rfl
    rw [hWe] at this
    exact mem_iInter.1 this n
  have : ∀ n, ∃ V ∈ 𝓝 (1 : K ⧸ N.carrier), IsClosed V ∧ V ⊆ W n := fun n =>
    exists_mem_nhds_isClosed_subset ((hW n).mem_nhds (hmem n))
  choose V hV hVc hVW using this
  have e : 𝓝 (1 : K ⧸ N.carrier) = ⨅ t : Finset ℕ, 𝓟 (⋂ n ∈ t, V n) := by
    refine le_antisymm (le_iInf fun t => le_principal_iff.2 ?_) fun O hO => ?_
    · exact (biInter_finset_mem t).2 fun n _ => hV n
    obtain ⟨O', hO'O, hO', h1O⟩ := mem_nhds_iff.1 hO
    have hcov : O'ᶜ ⊆ ⋃ n, (V n)ᶜ := by
      intro z hz
      rw [← compl_iInter]
      intro hz'
      have : z ∈ ({1} : Set (K ⧸ N.carrier)) := by
        rw [hWe]
        exact mem_iInter.2 fun n => hVW n (mem_iInter.1 hz' n)
      rw [mem_singleton_iff] at this
      exact hz (this ▸ h1O)
    obtain ⟨t, ht⟩ := hO'.isClosed_compl.isCompact.elim_finite_subcover _
      (fun n => (hVc n).isOpen_compl) hcov
    refine mem_iInf_of_mem t (mem_principal.2 fun z hz => hO'O ?_)
    by_contra hzO
    obtain ⟨n, hn, hzn⟩ := mem_iUnion₂.1 (ht hzO)
    exact hzn (mem_iInter₂.1 hz n hn)
  rw [e]
  exact isCountablyGenerated_seq _

omit [T2Space K] in
theorem metrizable_quotient {N : CN K} (hN : Small N) :
    MetrizableSpace (K ⧸ N.carrier) := by
  have := countable_nhds_quotient hN
  let := IsTopologicalGroup.leftUniformSpace (K ⧸ N.carrier)
  have : (𝓤 (K ⧸ N.carrier)).IsCountablyGenerated := by
    change (comap (fun x : (K ⧸ N.carrier) × (K ⧸ N.carrier) => x.1⁻¹ * x.2)
      (𝓝 1)).IsCountablyGenerated
    infer_instance
  exact UniformSpace.metrizableSpace

omit [T2Space K] in
theorem secondCountable_quotient {N : CN K} (hN : Small N) :
    SecondCountableTopology (K ⧸ N.carrier) := by
  have := metrizable_quotient hN
  let := metrizableSpaceMetric (K ⧸ N.carrier)
  infer_instance

omit [T2Space K] in
theorem small_of_le {N M : CN K} (hN : Small N) (h : N.carrier ≤ M.carrier) : Small M := by
  have := metrizable_quotient hN
  have e : (M.carrier : Set K) = pr N ⁻¹' (pr N '' M.carrier) := by
    refine Subset.antisymm (subset_preimage_image _ _) fun x ⟨m, hm, he⟩ => ?_
    have : m⁻¹ * x ∈ M.carrier := h (QuotientGroup.eq.1 he)
    exact (mul_mem_cancel_left (inv_mem hm)).1 this
  change IsGδ (M.carrier : Set K)
  rw [e]
  refine IsGδ.preimage (continuous_pr N) (IsClosed.isGδ ?_)
  exact (M.closed.isCompact.image (continuous_pr N)).isClosed

omit [T2Space K] [CompactSpace K] [IsTopologicalGroup K] in
/-- Sets invariant under right translation by a subgroup. -/
@[expose] def Sat (M : CN K) (A : Set K) : Prop := ∀ a ∈ A, ∀ m ∈ M.carrier, a * m ∈ A

omit [T2Space K] in
theorem exists_box (O : Set K) (hO : IsOpen O) (k : K) (hk : k ∈ O) :
    ∃ M : CN K, Small M ∧ ∃ A : Set K, IsOpen A ∧ Sat M A ∧ k ∈ A ∧ A ⊆ O := by
  have h1 : (fun x => k * x) ⁻¹' O ∈ 𝓝 (1 : K) :=
    (hO.preimage (continuous_const_mul k)).mem_nhds (by simpa using hk)
  obtain ⟨V, hV, hVV⟩ := exists_nhds_one_split h1
  obtain ⟨M, hM, hMV⟩ := exists_small (interior V) (interior_mem_nhds.2 hV)
  refine ⟨M, hM, (fun x => k * x) '' interior V * (M.carrier : Set K),
    (isOpenMap_mul_left k _ isOpen_interior).mul_right, ?_, ?_, ?_⟩
  · rintro _ ⟨a, ha, b, hb, rfl⟩ m hm
    exact ⟨a, ha, b * m, mul_mem hb hm, (mul_assoc a b m).symm⟩
  · exact ⟨k, ⟨1, mem_interior_iff_mem_nhds.2 hV, mul_one k⟩, 1, one_mem _, mul_one k⟩
  · rintro _ ⟨_, ⟨v, hv, rfl⟩, m, hm, rfl⟩
    have := hVV v (interior_subset hv) m (interior_subset (hMV hm))
    change k * v * m ∈ O
    rw [mul_assoc]
    exact this

omit [T2Space K] in
/-- A compact group satisfies the countable chain condition, in the following form. -/
theorem exists_countable_dense_sUnion {Γ : Type} [Group Γ] [TopologicalSpace Γ]
    [IsTopologicalGroup Γ] [CompactSpace Γ] (𝒰 : Set (Set Γ)) (h𝒰 : ∀ U ∈ 𝒰, IsOpen U) :
    ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ∀ U ∈ 𝒰, U ⊆ closure (⋃₀ 𝒱) := by
  let := borel Γ
  have : BorelSpace Γ := ⟨rfl⟩
  let μ : Measure Γ := Measure.haar
  let S : Set ENNReal := {a | ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ μ (⋃₀ 𝒱) = a}
  have hS : S.Nonempty := ⟨_, ∅, empty_subset _, countable_empty, rfl⟩
  obtain ⟨u, -, hu, huS⟩ := exists_seq_tendsto_sSup hS (OrderTop.bddAbove S)
  choose 𝒱 h𝒱 h𝒱c h𝒱μ using huS
  refine ⟨⋃ n, 𝒱 n, iUnion_subset h𝒱, countable_iUnion h𝒱c, fun U hU => ?_⟩
  set W := ⋃₀ ⋃ n, 𝒱 n with hW
  have hsup : μ W = sSup S := by
    refine le_antisymm (le_sSup ⟨_, iUnion_subset h𝒱, countable_iUnion h𝒱c, rfl⟩)
      (le_of_tendsto' hu fun n => ?_)
    rw [← h𝒱μ n]
    exact measure_mono (sUnion_mono (subset_iUnion 𝒱 n))
  by_contra hcon
  have hne : (U \ closure W).Nonempty := sdiff_nonempty.2 hcon
  have hpos : 0 < μ (U \ closure W) := ((h𝒰 U hU).sdiff isClosed_closure).measure_pos μ hne
  have hle : μ W + μ (U \ closure W) ≤ sSup S := by
    rw [← measure_union (disjoint_sdiff_right.mono_left subset_closure)
      ((h𝒰 U hU).sdiff isClosed_closure).measurableSet]
    refine le_trans (measure_mono (t := ⋃₀ insert U (⋃ n, 𝒱 n)) ?_) (le_sSup
      ⟨_, insert_subset hU (iUnion_subset h𝒱), (countable_iUnion h𝒱c).insert U, rfl⟩)
    rw [sUnion_insert]
    exact union_subset subset_union_right (sdiff_subset.trans subset_union_left)
  rw [← hsup] at hle
  exact absurd hle (not_le.2 (ENNReal.lt_add_right (measure_ne_top μ W) hpos.ne'))

end Compact

/-! ## The second group law seen through the coordinates -/

section Main

variable {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
  [T2Space K]
variable {H : Type} [Group H] [TopologicalSpace H]

/-- The topology which `H` inherits from the coordinates `N`. -/
@[expose, reducible] def tp (j : H → K) (N : CN K) : TopologicalSpace H :=
  TopologicalSpace.induced (pr N ∘ j) inferInstance

/-- A set of coordinates is good if the group law of `H` descends continuously to it. -/
@[expose] def Good (j : H → K) (N : CN K) : Prop := @IsTopologicalGroup H (tp j N) _

variable {j : H → K}

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] [Group H] [TopologicalSpace H] in
theorem tp_mono {N M : CN K} (h : N.carrier ≤ M.carrier) : tp j N ≤ tp j M := by
  let q : K ⧸ N.carrier →* K ⧸ M.carrier := QuotientGroup.map _ _ (MonoidHom.id K) h
  have hq : Continuous q := by
    rw [(QuotientGroup.isQuotientMap_mk N.carrier).continuous_iff]
    exact continuous_pr M
  have e : pr M ∘ j = q ∘ (pr N ∘ j) := by
    funext x
    rfl
  have h' := induced_mono (g := pr N ∘ j) hq.le_induced
  rw [induced_compose, ← e] at h'
  exact h'

omit [T2Space K] [Group H] [TopologicalSpace H] in
theorem tp_inter {ι : Type*} (s : ι → CN K) : tp j (CN.inter s) = ⨅ i, tp j (s i) := by
  let q : ∀ i, K ⧸ (CN.inter s).carrier →* K ⧸ (s i).carrier := fun i =>
    QuotientGroup.map _ _ (MonoidHom.id K) (CN.inter_le s i)
  let Φ : K ⧸ (CN.inter s).carrier → ∀ i, K ⧸ (s i).carrier := fun z i => q i z
  have hq : ∀ i, Continuous (q i) := fun i => by
    rw [(QuotientGroup.isQuotientMap_mk _).continuous_iff]
    exact continuous_pr (s i)
  have hΦ : Continuous Φ := continuous_pi hq
  have hinj : Injective Φ := by
    intro a b hab
    obtain ⟨u, rfl⟩ := surjective_mk _ a
    obtain ⟨v, rfl⟩ := surjective_mk _ b
    refine QuotientGroup.eq.2 (CN.le_inter s (N := Subgroup.zpowers (u⁻¹ * v)) (fun i => ?_)
      (Subgroup.mem_zpowers _))
    rw [Subgroup.zpowers_le]
    exact QuotientGroup.eq.1 (congr_fun hab i)
  have he := (hΦ.isClosedEmbedding hinj).isInducing.eq_induced
  have e1 : tp j (CN.inter s) =
      TopologicalSpace.induced (Φ ∘ (pr (CN.inter s) ∘ j)) Pi.topologicalSpace := by
    rw [← induced_compose, ← he]
  rw [e1, Pi.topologicalSpace, induced_iInf]
  refine iInf_congr fun i => ?_
  rw [induced_compose]
  have e : (fun z => Φ z i) ∘ (pr (CN.inter s) ∘ j) = pr (s i) ∘ j := by
    funext x
    rfl
  exact congrArg (fun g : H → K ⧸ (s i).carrier => TopologicalSpace.induced g inferInstance) e

omit [T2Space K] [TopologicalSpace H] in
theorem good_inter {ι' : Type*} (s : ι' → CN K) (h : ∀ i, Good j (s i)) :
    Good j (CN.inter s) := by
  unfold Good
  rw [tp_inter]
  exact isTopologicalGroup_iInf h

omit [T2Space K] [TopologicalSpace H] in
theorem good_meet {A B : CN K} (hA : Good j A) (hB : Good j B) : Good j (A.meet B) := by
  have e : A.meet B = CN.inter fun b : Bool => cond b A B := by
    have : A.carrier ⊓ B.carrier = ⨅ b : Bool, (cond b A B).carrier := by
      rw [iInf_bool_eq]
      rfl
    simp only [CN.meet, CN.inter, this]
  rw [e]
  exact good_inter _ fun b => by cases b <;> assumption

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] [Group H] [TopologicalSpace H] in
theorem continuous_tp_pr {N M : CN K} (h : N.carrier ≤ M.carrier) :
    Continuous[tp j N, _] (pr M ∘ j) :=
  continuous_le_dom (tp_mono h) continuous_induced_dom

omit [TopologicalSpace H] [Group H] in
/-- A binary operation which is continuous in two sets of coordinates is continuous in the
coordinates which they share. -/
theorem continuous_join (hd : DenseRange j) (A B : CN K) {Z : Type*} [TopologicalSpace Z]
    [RegularSpace Z] (f : H → H → Z)
    (hA : Continuous[@instTopologicalSpaceProd H H (tp j A) (tp j A), _] fun p => f p.1 p.2)
    (hB : Continuous[@instTopologicalSpaceProd H H (tp j B) (tp j B), _] fun p => f p.1 p.2) :
    Continuous[@instTopologicalSpaceProd H H (tp j (A.join B)) (tp j (A.join B)), _]
      fun p => f p.1 p.2 := by
  have nhds_iff : ∀ (N : CN K) (p : H × H) (S : Set (H × H)),
      S ∈ @nhds _ (@instTopologicalSpaceProd H H (tp j N) (tp j N)) p ↔
        ∃ U V : Set (K ⧸ N.carrier), IsOpen U ∧ IsOpen V ∧ pr N (j p.1) ∈ U ∧ pr N (j p.2) ∈ V ∧
          ∀ x y, pr N (j x) ∈ U → pr N (j y) ∈ V → (x, y) ∈ S := by
    intro N p S
    rw [@nhds_prod_eq H H (tp j N) (tp j N), nhds_induced, nhds_induced, prod_comap_comap_eq,
      mem_comap, ← nhds_prod_eq]
    constructor
    · rintro ⟨T, hT, hTS⟩
      obtain ⟨U, V, hU, hxU, hV, hyV, hUV⟩ := mem_nhds_prod_iff'.1 hT
      exact ⟨U, V, hU, hV, hxU, hyV, fun x y hx hy => hTS (hUV (mk_mem_prod hx hy))⟩
    · rintro ⟨U, V, hU, hV, hxU, hyV, h⟩
      refine ⟨U ×ˢ V, prod_mem_nhds (hU.mem_nhds hxU) (hV.mem_nhds hyV), fun q hq => ?_⟩
      exact h q.1 q.2 hq.1 hq.2
  rw [@continuous_iff_continuousAt _ _
    (@instTopologicalSpaceProd H H (tp j (A.join B)) (tp j (A.join B)))]
  intro p O hO
  obtain ⟨J, hJ, hJc, hJO⟩ := exists_mem_nhds_isClosed_subset hO
  rw [mem_map]
  have hA' : (fun p => f p.1 p.2) ⁻¹' interior J ∈
      @nhds _ (@instTopologicalSpaceProd H H (tp j A) (tp j A)) p :=
    @IsOpen.mem_nhds (H × H) (@instTopologicalSpaceProd H H (tp j A) (tp j A)) _ _
      (@Continuous.isOpen_preimage _ _ (@instTopologicalSpaceProd H H (tp j A) (tp j A)) _ _
        hA _ isOpen_interior) (mem_interior_iff_mem_nhds.2 hJ)
  obtain ⟨U1, U2, hU1, hU2, hp1, hp2, hU⟩ := (nhds_iff A p _).1 hA'
  have hq : ∀ (N : CN K) (hN : N.carrier ≤ (A.join B).carrier) (u v : K),
      pr N u = pr N v → pr (A.join B) u = pr (A.join B) v := fun N hN u v h =>
    QuotientGroup.eq.2 (hN (QuotientGroup.eq.1 h))
  -- the images of open sets of `K` in the shared coordinates are open
  have hVo : ∀ U : Set (K ⧸ A.carrier), IsOpen U → IsOpen (pr (A.join B) '' (pr A ⁻¹' U)) :=
    fun U hU => isOpenMap_pr _ _ (hU.preimage (continuous_pr A))
  refine (nhds_iff (A.join B) p _).2 ⟨_, _, hVo U1 hU1, hVo U2 hU2, ⟨j p.1, hp1, rfl⟩,
    ⟨j p.2, hp2, rfl⟩, fun x y hx hy => hJO ?_⟩
  change f x y ∈ J
  rw [← hJc.closure_eq]
  rw [mem_closure_iff_nhds]
  intro T hT
  have hB' : (fun p => f p.1 p.2) ⁻¹' T ∈
      @nhds _ (@instTopologicalSpaceProd H H (tp j B) (tp j B)) (x, y) :=
    mem_of_superset (@IsOpen.mem_nhds (H × H) (@instTopologicalSpaceProd H H (tp j B) (tp j B))
      (x, y) _ (@Continuous.isOpen_preimage _ _
        (@instTopologicalSpaceProd H H (tp j B) (tp j B)) _ _ hB _ isOpen_interior)
      (mem_interior_iff_mem_nhds.2 hT)) (preimage_mono interior_subset)
  obtain ⟨W1, W2, hW1, hW2, hx1, hy2, hW⟩ := (nhds_iff B (x, y) _).1 hB'
  have lift : ∀ (U : Set (K ⧸ A.carrier)) (W : Set (K ⧸ B.carrier)), IsOpen U → IsOpen W →
      ∀ x : H, pr B (j x) ∈ W → pr (A.join B) (j x) ∈ pr (A.join B) '' (pr A ⁻¹' U) →
        ∃ x' : H, pr A (j x') ∈ U ∧ pr B (j x') ∈ W := by
    rintro U W hU hW x hxW ⟨u, huU, hux⟩
    obtain ⟨w, hwA, hwB⟩ := pr_eq_of_pr_join hux
    obtain ⟨x', hx'⟩ := hd.exists_mem_open
      ((hU.preimage (continuous_pr A)).inter (hW.preimage (continuous_pr B)))
      ⟨w, show pr A w ∈ U by rw [hwA]; exact huU, show pr B w ∈ W by rw [hwB]; exact hxW⟩
    exact ⟨x', hx'⟩
  obtain ⟨x', hx'A, hx'B⟩ := lift U1 W1 hU1 hW1 x hx1 hx
  obtain ⟨y', hy'A, hy'B⟩ := lift U2 W2 hU2 hW2 y hy2 hy
  have h1 := hU x' y' hx'A hy'A
  exact ⟨f x' y', hW x' y' hx'B hy'B, interior_subset h1⟩

omit [TopologicalSpace H] in
theorem good_join (hd : DenseRange j) {A B : CN K} (hA : Good j A) (hB : Good j B) :
    Good j (A.join B) := by
  have hle : ∀ N : CN K, N.carrier ≤ (A.join B).carrier → Good j N →
      (Continuous[@instTopologicalSpaceProd H H (tp j N) (tp j N), _]
        fun p : H × H => pr (A.join B) (j (p.1 * p.2))) ∧
      (Continuous[@instTopologicalSpaceProd H H (tp j N) (tp j N), _]
        fun p : H × H => pr (A.join B) (j p.1⁻¹)) := by
    intro N hN hG
    let := tp j N
    have : IsTopologicalGroup H := hG
    have h := continuous_tp_pr (j := j) hN
    exact ⟨h.comp continuous_mul, h.comp (continuous_inv.comp continuous_fst)⟩
  have hAle : A.carrier ≤ (A.join B).carrier := by
    change A.carrier ≤ A.carrier ⊔ B.carrier
    exact le_sup_left
  have hBle : B.carrier ≤ (A.join B).carrier := by
    change B.carrier ≤ A.carrier ⊔ B.carrier
    exact le_sup_right
  have hm := continuous_join hd A B (fun x y => pr (A.join B) (j (x * y)))
    (hle A hAle hA).1 (hle B hBle hB).1
  have hi := continuous_join hd A B (fun x _ => pr (A.join B) (j x⁻¹))
    (hle A hAle hA).2 (hle B hBle hB).2
  unfold Good
  let := tp j (A.join B)
  refine { continuous_mul := ?_, continuous_inv := ?_ }
  · exact continuous_induced_rng.2 hm
  · exact continuous_induced_rng.2 (hi.comp (continuous_id.prodMk continuous_id))

omit [T2Space K] [Group H] in
/-- Every continuous binary map depends on a small set of coordinates. -/
theorem exists_small_continuous (hj : IsEmbedding j) (hd : DenseRange j) {Z : Type*}
    [TopologicalSpace Z] [RegularSpace Z] [SecondCountableTopology Z] (f : H × H → Z)
    (hf : Continuous f) : ∃ M : CN K, Small M ∧
      Continuous[@instTopologicalSpaceProd H H (tp j M) (tp j M), _] f := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis Z
  let 𝒰 : Set Z → Set (Set (K × K)) := fun J => {W | ∃ M : CN K, Small M ∧ ∃ A1 A2 : Set K,
    IsOpen A1 ∧ IsOpen A2 ∧ Sat M A1 ∧ Sat M A2 ∧ W = A1 ×ˢ A2 ∧
      ∀ x y, (j x, j y) ∈ W → f (x, y) ∈ J}
  have h𝒰 : ∀ J, ∀ W ∈ 𝒰 J, IsOpen W := by
    rintro J W ⟨M, -, A1, A2, h1, h2, -, -, rfl, -⟩
    exact h1.prod h2
  choose 𝒱 h𝒱 h𝒱c h𝒱d using fun J => exists_countable_dense_sUnion (𝒰 J) (h𝒰 J)
  have : Countable b := hbc.to_subtype
  have : ∀ J : b, Countable (𝒱 J) := fun J => (h𝒱c J).to_subtype
  have hM : ∀ i : Σ J : b, 𝒱 J, ∃ M : CN K, Small M ∧ ∀ q ∈ (i.2 : Set (K × K)), ∀ m ∈ M.carrier,
      ∀ m' ∈ M.carrier, (q.1 * m, q.2 * m') ∈ (i.2 : Set (K × K)) := by
    rintro ⟨J, W, hW⟩
    obtain ⟨M, hMs, A1, A2, -, -, h1, h2, rfl, -⟩ := h𝒱 J hW
    exact ⟨M, hMs, fun q hq m hm m' hm' => ⟨h1 _ hq.1 m hm, h2 _ hq.2 m' hm'⟩⟩
  choose Mi hMs hMsat using hM
  refine ⟨CN.inter Mi, small_inter hMs, ?_⟩
  set M := CN.inter Mi
  rw [@continuous_iff_continuousAt _ _ (@instTopologicalSpaceProd H H (tp j M) (tp j M))]
  intro p O hO
  obtain ⟨C, hC, hCc, hCO⟩ := exists_mem_nhds_isClosed_subset hO
  obtain ⟨J, hJb, hzJ, hJC⟩ := hb.mem_nhds_iff.1 (interior_mem_nhds.2 hC)
  -- a box around `p`
  have hfp : f ⁻¹' J ∈ 𝓝 p := hf.continuousAt.preimage_mem_nhds ((hb.isOpen hJb).mem_nhds hzJ)
  have hind : IsInducing (Prod.map j j) := hj.isInducing.prodMap hj.isInducing
  rw [hind.nhds_eq_comap, mem_comap] at hfp
  obtain ⟨T, hT, hTJ⟩ := hfp
  obtain ⟨O1, O2, hO1, hp1, hO2, hp2, hO12⟩ := mem_nhds_prod_iff'.1 hT
  obtain ⟨M1, hM1, A1, hA1, hS1, hpA1, hA1O⟩ := exists_box O1 hO1 _ hp1
  obtain ⟨M2, hM2, A2, hA2, hS2, hpA2, hA2O⟩ := exists_box O2 hO2 _ hp2
  have hW0 : A1 ×ˢ A2 ∈ 𝒰 J := by
    refine ⟨M1.meet M2, small_meet hM1 hM2, A1, A2, hA1, hA2,
      fun a ha m hm => hS1 a ha m hm.1, fun a ha m hm => hS2 a ha m hm.2, rfl, fun x y hxy => ?_⟩
    exact hTJ (show Prod.map j j (x, y) ∈ T from hO12 ⟨hA1O hxy.1, hA2O hxy.2⟩)
  rw [mem_map]
  have hnh : ∀ (x : H) (A : Set K), IsOpen A → j x ∈ A →
      (pr M ∘ j) ⁻¹' (pr M '' A) ∈ @nhds H (tp j M) x := by
    intro x A hA hx
    rw [nhds_induced]
    exact preimage_mem_comap ((isOpenMap_pr M A hA).mem_nhds ⟨j x, hx, rfl⟩)
  rw [@nhds_prod_eq H H (tp j M) (tp j M)]
  refine mem_of_superset (prod_mem_prod (hnh p.1 A1 hA1 hpA1) (hnh p.2 A2 hA2 hpA2)) ?_
  rintro ⟨x, y⟩ ⟨⟨a1, ha1, he1⟩, ⟨a2, ha2, he2⟩⟩
  refine hCO ?_
  have hm1 : a1⁻¹ * j x ∈ M.carrier := QuotientGroup.eq.1 he1
  have hm2 : a2⁻¹ * j y ∈ M.carrier := QuotientGroup.eq.1 he2
  have hcl : (j x, j y) ∈ closure (⋃₀ 𝒱 J) := by
    have h0 : (a1, a2) ∈ closure (⋃₀ 𝒱 J) := h𝒱d J _ hW0 ⟨ha1, ha2⟩
    have := map_mem_closure (f := fun q : K × K => (q.1 * (a1⁻¹ * j x), q.2 * (a2⁻¹ * j y)))
      (t := ⋃₀ 𝒱 J) (by fun_prop) h0 (by
        rintro q ⟨W, hW, hqW⟩
        let i : Σ J : b, 𝒱 J := ⟨⟨J, hJb⟩, ⟨W, hW⟩⟩
        refine ⟨W, hW, ?_⟩
        exact hMsat i q hqW _ (CN.inter_le Mi i hm1) _ (CN.inter_le Mi i hm2))
    simpa only [mul_inv_cancel_left] using this
  change f (x, y) ∈ C
  by_contra hcon
  have hfo : f ⁻¹' Cᶜ ∈ 𝓝 (x, y) :=
    hf.continuousAt.preimage_mem_nhds (hCc.isOpen_compl.mem_nhds hcon)
  rw [hind.nhds_eq_comap, mem_comap] at hfo
  obtain ⟨T', hT', hTC⟩ := hfo
  obtain ⟨T'', hT''T, hT''o, hxT⟩ := mem_nhds_iff.1 hT'
  have hne : (T'' ∩ ⋃₀ 𝒱 J).Nonempty := mem_closure_iff.1 hcl T'' hT''o hxT
  have hopen : IsOpen (T'' ∩ ⋃₀ 𝒱 J) :=
    hT''o.inter (isOpen_sUnion fun W hW => h𝒰 J W (h𝒱 J hW))
  obtain ⟨⟨x', y'⟩, hxy⟩ := (hd.prodMap hd).exists_mem_open hopen hne
  obtain ⟨W, hW, hxyW⟩ := hxy.2
  obtain ⟨-, -, -, -, -, -, -, -, -, hWJ⟩ := h𝒱 J hW
  have h1 : f (x', y') ∈ J := hWJ x' y' hxyW
  have h2 : f (x', y') ∈ Cᶜ := hTC (hT''T hxy.1)
  exact h2 (interior_subset (hJC h1))

omit [T2Space K] in
/-- Every small set of coordinates can be enlarged to a small good one. -/
theorem exists_good_small_le [IsTopologicalGroup H] (hj : IsEmbedding j) (hd : DenseRange j)
    (N : CN K) (hN : Small N) :
    ∃ M : CN K, Small M ∧ Good j M ∧ M.carrier ≤ N.carrier := by
  have step : ∀ N : CN K, Small N → ∃ M : CN K, Small M ∧ M.carrier ≤ N.carrier ∧
      (Continuous[@instTopologicalSpaceProd H H (tp j M) (tp j M), _]
        fun p : H × H => pr N (j (p.1 * p.2))) ∧
      (Continuous[@instTopologicalSpaceProd H H (tp j M) (tp j M), _]
        fun p : H × H => pr N (j p.1⁻¹)) := by
    intro N hN
    have := secondCountable_quotient hN
    have hc : Continuous (pr N ∘ j) := (continuous_pr N).comp hj.continuous
    obtain ⟨M1, hM1, h1⟩ := exists_small_continuous hj hd (fun p : H × H => pr N (j (p.1 * p.2)))
      (hc.comp continuous_mul)
    obtain ⟨M2, hM2, h2⟩ := exists_small_continuous hj hd (fun p : H × H => pr N (j p.1⁻¹))
      (hc.comp (continuous_inv.comp continuous_fst))
    have mono : ∀ {M M' : CN K}, M.carrier ≤ M'.carrier →
        @instTopologicalSpaceProd H H (tp j M) (tp j M) ≤
          @instTopologicalSpaceProd H H (tp j M') (tp j M') := fun h =>
      inf_le_inf (induced_mono (tp_mono h)) (induced_mono (tp_mono h))
    refine ⟨(M1.meet M2).meet N, small_meet (small_meet hM1 hM2) hN, inf_le_right,
      continuous_le_dom (mono (inf_le_left.trans inf_le_left)) h1,
      continuous_le_dom (mono (inf_le_left.trans inf_le_right)) h2⟩
  choose! F hFs hFle hFm hFi using step
  let s : ℕ → CN K := fun n => Nat.rec N (fun _ M => F M) n
  have hs : ∀ n, Small (s n) := by
    intro n
    induction n with
    | zero => exact hN
    | succ n ih => exact hFs _ ih
  refine ⟨CN.inter s, small_inter hs, ?_, CN.inter_le s 0⟩
  have mono : ∀ n, @instTopologicalSpaceProd H H (tp j (CN.inter s)) (tp j (CN.inter s)) ≤
      @instTopologicalSpaceProd H H (tp j (s (n + 1))) (tp j (s (n + 1))) := fun n =>
    inf_le_inf (induced_mono (tp_mono (CN.inter_le s (n + 1))))
      (induced_mono (tp_mono (CN.inter_le s (n + 1))))
  have hm : ∀ n, Continuous[@instTopologicalSpaceProd H H (tp j (CN.inter s))
        (tp j (CN.inter s)), _] fun p : H × H => pr (s n) (j (p.1 * p.2)) := fun n =>
    continuous_le_dom (mono n) (hFm _ (hs n))
  have hi : ∀ n, Continuous[@instTopologicalSpaceProd H H (tp j (CN.inter s))
        (tp j (CN.inter s)), _] fun p : H × H => pr (s n) (j p.1⁻¹) := fun n =>
    continuous_le_dom (mono n) (hFi _ (hs n))
  unfold Good
  let := tp j (CN.inter s)
  have e : tp j (CN.inter s) = ⨅ n, tp j (s n) := tp_inter s
  have h1 : Continuous[@instTopologicalSpaceProd H H (tp j (CN.inter s)) (tp j (CN.inter s)),
      ⨅ n, tp j (s n)] fun p : H × H => p.1 * p.2 :=
    continuous_iInf_rng.2 fun n => continuous_induced_rng.2 (hm n)
  have h2 : Continuous[tp j (CN.inter s), ⨅ n, tp j (s n)] fun x : H => x⁻¹ :=
    continuous_iInf_rng.2 fun n => continuous_induced_rng.2
      ((hi n).comp (continuous_id.prodMk continuous_id))
  rw [← e] at h1 h2
  exact { continuous_mul := h1, continuous_inv := h2 }

end Main

/-! ## Completions on the countably generated coordinates -/

section Thread

variable {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
  [T2Space K]
variable {H : Type} [Group H] [TopologicalSpace H] {j : H → K}

/-- The small good sets of coordinates. -/
structure Coord (j : H → K) where
  /-- The underlying closed normal subgroup. -/
  cn : CN K
  /-- The quotient by the subgroup is metrizable. -/
  small : Small cn
  /-- The group law of `H` descends to these coordinates. -/
  good : Good j cn

/-- `H` with the topology of the coordinates `N`. -/
@[expose] def Co (j : H → K) (_N : Coord j) : Type := H

instance (N : Coord j) : Group (Co j N) := inferInstanceAs (Group H)

instance (N : Coord j) : TopologicalSpace (Co j N) := tp j N.cn

instance (N : Coord j) : IsTopologicalGroup (Co j N) := N.good

noncomputable instance (N : Coord j) : UniformSpace (Co j N) := twoSidedUniformity (Co j N)

instance (N : Coord j) : TwoSided (Co j N) := twoSided_of _

instance (N : Coord j) : SecondCountableTopology (Co j N) := by
  have := secondCountable_quotient N.small
  exact secondCountableTopology_induced H (K ⧸ N.cn.carrier) (pr N.cn ∘ j)

/-- The completion of `H` in the coordinates `N`. -/
abbrev R (j : H → K) (N : Coord j) : Type := UniformSpace.Completion (Co j N)

instance (N : Coord j) : (𝓤 (R j N)).IsCountablyGenerated := countable_uniformity_completion

instance (N : Coord j) : SecondCountableTopology (R j N) := by
  have : SeparableSpace (R j N) :=
    (UniformSpace.Completion.denseRange_coe (α := Co j N)).separableSpace
      (UniformSpace.Completion.continuous_coe _)
  exact UniformSpace.secondCountable_of_separable _

/-- The canonical map into the completion. -/
@[expose] noncomputable def emb (N : Coord j) : H →* R j N := coeHom (D := Co j N)

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] [TopologicalSpace H] in
theorem isInducing_emb (N : Coord j) : @IsInducing H (R j N) (tp j N.cn) _ (emb N) :=
  (UniformSpace.Completion.isUniformInducing_coe (Co j N)).isInducing

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] [TopologicalSpace H] in
theorem continuous_emb (N : Coord j) : Continuous[tp j N.cn, _] (emb N) := by
  let := tp j N.cn
  exact (isInducing_emb N).continuous

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] [TopologicalSpace H] in
theorem denseRange_emb (N : Coord j) : DenseRange (emb N) :=
  UniformSpace.Completion.denseRange_coe (α := Co j N)

/-- The identity of `H`, from finer to coarser coordinates. -/
@[expose] def idHom {N M : Coord j} : Co j N →* Co j M := MonoidHom.id H

omit [IsTopologicalGroup K] [CompactSpace K] [T2Space K] [TopologicalSpace H] in
theorem uniformContinuous_idHom {N M : Coord j} (h : N.cn.carrier ≤ M.cn.carrier) :
    UniformContinuous (idHom (N := N) (M := M)) :=
  uniformContinuous_hom _ (continuous_id_of_le (tp_mono h))

/-- The restriction map between completions. -/
noncomputable def res {N M : Coord j} (h : N.cn.carrier ≤ M.cn.carrier) : R j N →* R j M where
  toFun := UniformSpace.Completion.map (idHom (N := N) (M := M))
  map_one' := by
    exact UniformSpace.Completion.map_coe (uniformContinuous_idHom h) (1 : Co j N)
  map_mul' a b := by
    have hc := UniformSpace.Completion.continuous_map (f := idHom (N := N) (M := M))
    refine UniformSpace.Completion.induction_on₂ a b (isClosed_eq (hc.comp continuous_mul)
      ((hc.comp continuous_fst).mul (hc.comp continuous_snd))) fun a b => ?_
    rw [← coe_mul', UniformSpace.Completion.map_coe (uniformContinuous_idHom h),
      UniformSpace.Completion.map_coe (uniformContinuous_idHom h),
      UniformSpace.Completion.map_coe (uniformContinuous_idHom h), map_mul, coe_mul']

omit [T2Space K] [TopologicalSpace H] in
theorem continuous_res {N M : Coord j} (h : N.cn.carrier ≤ M.cn.carrier) : Continuous (res h) :=
  UniformSpace.Completion.continuous_map

omit [T2Space K] [TopologicalSpace H] in
@[simp]
theorem res_emb {N M : Coord j} (h : N.cn.carrier ≤ M.cn.carrier) (x : H) :
    res h (emb N x) = emb M x :=
  UniformSpace.Completion.map_coe (uniformContinuous_idHom h) (x : Co j N)

omit [T2Space K] [TopologicalSpace H] in
theorem res_res {N M L : Coord j} (h : N.cn.carrier ≤ M.cn.carrier)
    (h' : M.cn.carrier ≤ L.cn.carrier) (x : R j N) : res h' (res h x) = res (h.trans h') x := by
  refine UniformSpace.Completion.induction_on x (isClosed_eq
    ((continuous_res h').comp (continuous_res h)) (continuous_res _)) fun x => ?_
  let y : H := x
  change res h' (res h (emb N y)) = res (h.trans h') (emb N y)
  rw [res_emb, res_emb, res_emb]

omit [T2Space K] [TopologicalSpace H] in
theorem res_self {N : Coord j} (h : N.cn.carrier ≤ N.cn.carrier) (x : R j N) : res h x = x := by
  refine UniformSpace.Completion.induction_on x (isClosed_eq (continuous_res h) continuous_id)
    fun x => ?_
  exact res_emb h x

omit [T2Space K] [TopologicalSpace H] in
theorem isOpenMap_surjective_res (hd : DenseRange j) {N M : Coord j}
    (h : N.cn.carrier ≤ M.cn.carrier) : IsOpenMap (res h) ∧ Surjective (res h) := by
  let := UniformSpace.metricSpace (R j N)
  refine open_surjective (res h) (continuous_res h) (fun U hU => ?_)
    ((denseRange_emb M).mono ?_)
  swap
  · rintro _ ⟨x, rfl⟩
    exact ⟨emb N x, res_emb h x⟩
  have h1 : emb N ⁻¹' U ∈ @nhds H (tp j N.cn) 1 := by
    let := tp j N.cn
    refine (continuous_emb N).continuousAt.preimage_mem_nhds ?_
    rwa [map_one]
  rw [nhds_induced] at h1
  obtain ⟨O, hO, hOU⟩ := mem_comap.1 h1
  obtain ⟨O', hO'O, hO', h1O⟩ := mem_nhds_iff.1 hO
  set W := pr M.cn '' (pr N.cn ⁻¹' O') with hWdef
  have hW : IsOpen W := isOpenMap_pr _ _ (hO'.preimage (continuous_pr _))
  have h2 : (pr M.cn ∘ j) ⁻¹' W ∈ @nhds H (tp j M.cn) 1 := by
    rw [nhds_induced]
    exact preimage_mem_comap (hW.mem_nhds ⟨j 1, h1O, rfl⟩)
  have h3 : (pr M.cn ∘ j) ⁻¹' W ⊆ @closure H (tp j M.cn) ((pr N.cn ∘ j) ⁻¹' O') := by
    rintro y ⟨u, huO, huy⟩
    let := tp j M.cn
    rw [mem_closure_iff_nhds]
    intro T hT
    rw [nhds_induced] at hT
    obtain ⟨V, hV, hVT⟩ := mem_comap.1 hT
    obtain ⟨V', hV'V, hV', hyV⟩ := mem_nhds_iff.1 hV
    obtain ⟨x, hx⟩ := hd.exists_mem_open
      ((hO'.preimage (continuous_pr N.cn)).inter (hV'.preimage (continuous_pr M.cn)))
      ⟨u, huO, show pr M.cn u ∈ V' by rw [huy]; exact hyV⟩
    exact ⟨x, hVT (hV'V hx.2), hx.1⟩
  have h4 := (isInducing_emb M)
  have h5 : closure (emb M '' ((pr M.cn ∘ j) ⁻¹' W)) ∈ 𝓝 (emb M 1) := by
    let := tp j M.cn
    exact (IsDenseInducing.mk h4 (denseRange_emb M)).closure_image_mem_nhds h2
  rw [map_one] at h5
  refine mem_of_superset h5 (closure_minimal ?_ isClosed_closure)
  rintro _ ⟨y, hy, rfl⟩
  let := tp j M.cn
  have h6 := image_closure_subset_closure_image h4.continuous
    (s := (pr N.cn ∘ j) ⁻¹' O') ⟨y, h3 hy, rfl⟩
  refine closure_mono ?_ h6
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨emb N x, hOU (hO'O hx), res_emb h x⟩

omit [T2Space K] [TopologicalSpace H] in
/-- The completion in an intersection of coordinates is a closed subset of the product. -/
theorem exists_of_mem_closure {ι : Type} (s : ι → Coord j) (E : Coord j)
    (hle : ∀ i, E.cn.carrier ≤ (s i).cn.carrier) (htp : tp j E.cn = ⨅ i, tp j (s i).cn) :
    (∀ v : ∀ i, R j (s i), v ∈ closure (range fun (x : H) i => emb (s i) x) →
      ∃ e : R j E, ∀ i, res (hle i) e = v i) ∧
    ∀ e e' : R j E, (∀ i, res (hle i) e = res (hle i) e') → e = e' := by
  let g : Co j E → ∀ i, R j (s i) := fun x i => emb (s i) x
  have hn : @nhds H (tp j E.cn) 1 = ⨅ i, @nhds H (tp j (s i).cn) 1 := by
    rw [htp, nhds_iInf]
  have hg : IsUniformInducing g := by
    refine ⟨?_⟩
    have e1 : comap (fun x : Co j E × Co j E => (g x.1, g x.2)) (𝓤 (∀ i, R j (s i)))
        = ⨅ i, (comap (fun p : H × H => p.1⁻¹ * p.2) (@nhds H (tp j (s i).cn) 1) ⊓
          comap (fun p : H × H => p.2 * p.1⁻¹) (@nhds H (tp j (s i).cn) 1)) := by
      rw [Pi.uniformity, comap_iInf]
      refine iInf_congr fun i => ?_
      rw [comap_comap]
      have h1 := (UniformSpace.Completion.isUniformInducing_coe (Co j (s i))).comap_uniformity
      exact h1.trans (TwoSided.uniformity_eq (D := Co j (s i)))
    rw [e1, iInf_inf_eq, ← comap_iInf, ← comap_iInf, ← hn]
    exact (TwoSided.uniformity_eq (D := Co j E)).symm
  have hΦ := UniformSpace.Completion.isUniformInducing_extension hg
  set Φ := UniformSpace.Completion.extension g with hΦdef
  have hΦi : ∀ (e : R j E) (i : ι), Φ e i = res (hle i) e := by
    intro e i
    refine UniformSpace.Completion.induction_on e (isClosed_eq
      ((continuous_apply i).comp hΦ.uniformContinuous.continuous) (continuous_res _)) fun x => ?_
    rw [hΦdef, UniformSpace.Completion.extension_coe hg.uniformContinuous]
    exact (res_emb (hle i) x).symm
  constructor
  · intro v hv
    have hc : IsClosed (range Φ) := hΦ.isComplete_range.isClosed
    have : v ∈ range Φ := by
      refine closure_minimal ?_ hc hv
      rintro _ ⟨x, rfl⟩
      let y : Co j E := x
      exact ⟨(y : R j E), UniformSpace.Completion.extension_coe hg.uniformContinuous y⟩
    obtain ⟨e, he⟩ := this
    exact ⟨e, fun i => by rw [← hΦi, he]⟩
  · intro e e' h
    refine (hΦ.isUniformEmbedding).injective (funext fun i => ?_)
    rw [hΦi, hΦi]
    exact h i

/-- The intersection of countably many small good sets. -/
@[expose] def Coord.inter {ι : Type*} [Countable ι] (s : ι → Coord j) : Coord j :=
  ⟨CN.inter fun i => (s i).cn, small_inter fun i => (s i).small,
    good_inter _ fun i => (s i).good⟩

omit [T2Space K] [TopologicalSpace H] in
theorem Coord.inter_le {ι : Type*} [Countable ι] (s : ι → Coord j) (i : ι) :
    (Coord.inter s).cn.carrier ≤ (s i).cn.carrier :=
  CN.inter_le (fun i => (s i).cn) i

omit [T2Space K] [TopologicalSpace H] in
theorem Coord.tp_inter {ι : Type*} [Countable ι] (s : ι → Coord j) :
    tp j (Coord.inter s).cn = ⨅ i, tp j (s i).cn :=
  TbeOp0452.tp_inter (j := j) fun i => (s i).cn

/-- The intersection of two small good sets. -/
@[expose] def Coord.meet (A B : Coord j) : Coord j :=
  ⟨A.cn.meet B.cn, small_meet A.small B.small, good_meet A.good B.good⟩

/-- The product of a good set and a small good set. -/
@[expose] def Coord.join (hd : DenseRange j) (S : CN K) (hS : Good j S) (A : Coord j) : Coord j :=
  ⟨S.join A.cn,
    small_of_le A.small (show A.cn.carrier ≤ S.carrier ⊔ A.cn.carrier from le_sup_right),
    good_join hd hS A.good⟩

omit [TopologicalSpace H] in
/-- Compatible points over two coordinate sets have a common lift. -/
theorem exists_lift (hd : DenseRange j) (A B : Coord j) (a : R j A) (b : R j B)
    (h : res (N := A) (M := Coord.join hd A.cn A.good B)
          (show A.cn.carrier ≤ A.cn.carrier ⊔ B.cn.carrier from le_sup_left) a =
        res (show B.cn.carrier ≤ A.cn.carrier ⊔ B.cn.carrier from le_sup_right) b) :
    ∃ e : R j (A.meet B),
      res (show A.cn.carrier ⊓ B.cn.carrier ≤ A.cn.carrier from inf_le_left) e = a ∧
      res (show A.cn.carrier ⊓ B.cn.carrier ≤ B.cn.carrier from inf_le_right) e = b := by
  set C := Coord.join hd A.cn A.good B with hC
  have hAC : A.cn.carrier ≤ C.cn.carrier :=
    show A.cn.carrier ≤ A.cn.carrier ⊔ B.cn.carrier from le_sup_left
  have hBC : B.cn.carrier ≤ C.cn.carrier :=
    show B.cn.carrier ≤ A.cn.carrier ⊔ B.cn.carrier from le_sup_right
  let s : Bool → Coord j := fun t => cond t A B
  have hle : ∀ t, (A.meet B).cn.carrier ≤ (s t).cn.carrier := by
    intro t
    cases t
    exacts [show A.cn.carrier ⊓ B.cn.carrier ≤ B.cn.carrier from inf_le_right,
      show A.cn.carrier ⊓ B.cn.carrier ≤ A.cn.carrier from inf_le_left]
  have htp : tp j (A.meet B).cn = ⨅ t, tp j (s t).cn := by
    have e : (A.meet B).cn = CN.inter fun t => (s t).cn := by
      have : A.cn.carrier ⊓ B.cn.carrier = ⨅ t : Bool, (s t).cn.carrier := by
        rw [iInf_bool_eq]
        rfl
      simp only [Coord.meet, CN.meet, CN.inter, this]
    rw [e]
    exact TbeOp0452.tp_inter (j := j) _
  let v : ∀ t, R j (s t) := fun t => Bool.casesOn (motive := fun t => R j (s t)) t b a
  have key : v ∈ closure (range fun (x : H) t => emb (s t) x) := by
    rw [mem_closure_iff]
    intro T hT hvT
    obtain ⟨u, hu, huT⟩ := isOpen_pi_iff'.1 hT v hvT
    set U : Set (R j A) := u true with hUdef
    set V : Set (R j B) := u false with hVdef
    have hU : IsOpen U := (hu true).1
    have hV : IsOpen V := (hu false).1
    have haU : a ∈ U := (hu true).2
    have hbV : b ∈ V := (hu false).2
    suffices ∃ x : H, emb A x ∈ U ∧ emb B x ∈ V by
      obtain ⟨x, hxU, hxV⟩ := this
      refine ⟨_, huT fun t _ => ?_, x, rfl⟩
      cases t
      exacts [hxV, hxU]
    set W := res hAC '' U ∩ res hBC '' V with hWdef
    have hW : IsOpen W := ((isOpenMap_surjective_res hd hAC).1 U hU).inter
      ((isOpenMap_surjective_res hd hBC).1 V hV)
    have hWne : W.Nonempty := ⟨res hAC a, ⟨a, haU, rfl⟩, ⟨b, hbV, h.symm⟩⟩
    -- the points of `H` whose shared coordinates are covered by boxes inside `U`
    let cov : ∀ (N : Coord j), Set (R j N) → Set H := fun N U =>
      {y | ∃ O : Set (K ⧸ N.cn.carrier), IsOpen O ∧ (∀ x, pr N.cn (j x) ∈ O → emb N x ∈ U) ∧
        pr C.cn (j y) ∈ pr C.cn '' (pr N.cn ⁻¹' O)}
    have hcov : ∀ (N : Coord j) (hNC : N.cn.carrier ≤ C.cn.carrier) (U : Set (R j N)), IsOpen U →
        @IsOpen H (tp j C.cn) (cov N U) ∧
        ∀ T : Set (R j C), IsOpen T → T.Nonempty → T ⊆ res hNC '' U →
          ∃ x ∈ cov N U, emb C x ∈ T := by
      intro N hNC U hU
      constructor
      · let := tp j C.cn
        rw [isOpen_iff_mem_nhds]
        rintro y ⟨O, hO, hOU, hy⟩
        have : (pr C.cn ∘ j) ⁻¹' (pr C.cn '' (pr N.cn ⁻¹' O)) ∈ 𝓝 y := by
          rw [nhds_induced]
          exact preimage_mem_comap ((isOpenMap_pr _ _ (hO.preimage (continuous_pr _))).mem_nhds hy)
        exact mem_of_superset this fun z hz => ⟨O, hO, hOU, hz⟩
      · intro T hT ⟨t, ht⟩ hTU
        obtain ⟨z, hzU, hz⟩ := hTU ht
        obtain ⟨x, hx⟩ := (denseRange_emb N).exists_mem_open
          (hU.inter (hT.preimage (continuous_res hNC))) ⟨z, hzU, show res hNC z ∈ T by
            rw [hz]; exact ht⟩
        have hxT : emb C x ∈ T := by
          have := hx.2
          rwa [mem_preimage, res_emb] at this
        refine ⟨x, ?_, hxT⟩
        have : @IsOpen H (tp j N.cn) (emb N ⁻¹' U) := by
          let := tp j N.cn
          exact hU.preimage (continuous_emb N)
        obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 this
        refine ⟨O, hO, fun y hy => ?_, j x, ?_, rfl⟩
        · have : y ∈ (pr N.cn ∘ j) ⁻¹' O := hy
          rw [hOU] at this
          exact this
        · change x ∈ (pr N.cn ∘ j) ⁻¹' O
          rw [hOU]
          exact hx.1
    obtain ⟨hopenA, hdenseA⟩ := hcov A hAC U hU
    obtain ⟨-, hdenseB⟩ := hcov B hBC V hV
    obtain ⟨x1, hx1, hx1W⟩ := hdenseA W hW hWne inter_subset_left
    have hind : ∃ T, IsOpen T ∧ emb C ⁻¹' T = cov A U := by
      let := tp j C.cn
      exact (isInducing_emb C).isOpen_iff.1 hopenA
    obtain ⟨T, hT, hTc⟩ := hind
    have hx1T : emb C x1 ∈ T := by
      change x1 ∈ emb C ⁻¹' T
      rw [hTc]
      exact hx1
    obtain ⟨y, hyB, hyW⟩ := hdenseB (W ∩ T) (hW.inter hT) ⟨_, hx1W, hx1T⟩
      (inter_subset_left.trans inter_subset_right)
    have hyA : y ∈ cov A U := by
      rw [← hTc]
      exact hyW.2
    obtain ⟨O1, hO1, hO1U, u1, hu1, he1⟩ := hyA
    obtain ⟨O2, hO2, hO2V, u2, hu2, he2⟩ := hyB
    obtain ⟨w, hwA, hwB⟩ := pr_eq_of_pr_join (A := A.cn) (B := B.cn) (u := u1) (v := u2)
      (he1.trans he2.symm)
    obtain ⟨x, hx⟩ := hd.exists_mem_open
      ((hO1.preimage (continuous_pr A.cn)).inter (hO2.preimage (continuous_pr B.cn)))
      ⟨w, show pr A.cn w ∈ O1 by rw [hwA]; exact hu1,
        show pr B.cn w ∈ O2 by rw [hwB]; exact hu2⟩
    exact ⟨x, hO1U x hx.1, hO2V x hx.2⟩
  obtain ⟨e, he⟩ := (exists_of_mem_closure s (A.meet B) hle htp).1 v key
  exact ⟨e, he true, he false⟩

/-! ## Extending compatible families -/

variable {M : Coord j} {m : R j M}

/-- A compatible family over the coordinates of a good set `S`, containing the point `m`. -/
structure Part (j : H → K) (M : Coord j) (m : R j M) where
  /-- The coordinates covered by the family. -/
  S : CN K
  /-- The group law of `H` descends to them. -/
  good : Good j S
  /-- The points of the family. -/
  val : ∀ T : Coord j, S.carrier ≤ T.cn.carrier → R j T
  /-- The points are compatible. -/
  coh : ∀ (T T' : Coord j) (h : S.carrier ≤ T.cn.carrier) (hT : T.cn.carrier ≤ T'.cn.carrier),
    res hT (val T h) = val T' (h.trans hT)
  /-- The base coordinates are covered. -/
  le : S.carrier ≤ M.cn.carrier
  /-- The family passes through the base point. -/
  val_base : val M le = m

instance : Preorder (Part j M m) where
  le p q := ∃ h : q.S.carrier ≤ p.S.carrier,
    ∀ (T : Coord j) (hT : p.S.carrier ≤ T.cn.carrier), q.val T (h.trans hT) = p.val T hT
  le_refl p := ⟨le_rfl, fun _ _ => rfl⟩
  le_trans p q r := fun ⟨h1, e1⟩ ⟨h2, e2⟩ =>
    ⟨h2.trans h1, fun T hT => (e2 T (h1.trans hT)).trans (e1 T hT)⟩

instance : Nonempty (Part j M m) :=
  ⟨{ S := M.cn
     good := M.good
     val := fun _ h => res h m
     coh := fun _ _ _ hT => res_res _ hT m
     le := le_rfl
     val_base := res_self _ m }⟩

/-- Small good sets above a good set separate it from the other points. -/
theorem exists_coord_above [IsTopologicalGroup H] (hj : IsEmbedding j) (hd : DenseRange j)
    (S : CN K) (hS : Good j S) (x : K) (hx : x ∉ S.carrier) :
    ∃ F : Coord j, S.carrier ≤ F.cn.carrier ∧ x ∉ F.cn.carrier := by
  have h1 : {v : K | x * v⁻¹ ∉ S.carrier} ∈ 𝓝 (1 : K) := by
    have : Continuous fun v : K => x * v⁻¹ := by fun_prop
    refine (S.closed.isOpen_compl.preimage this).mem_nhds ?_
    simpa using hx
  obtain ⟨N, hN, hNU⟩ := exists_small _ h1
  obtain ⟨N', hN', hG, hle⟩ := exists_good_small_le hj hd N hN
  let A : Coord j := ⟨N', hN', hG⟩
  refine ⟨Coord.join hd S hS A, show S.carrier ≤ S.carrier ⊔ N'.carrier from le_sup_left,
    fun hxF => ?_⟩
  have hxF' : x ∈ S.carrier ⊔ N'.carrier := hxF
  obtain ⟨a, ha, b, hb, hab⟩ := Subgroup.mem_sup_of_normal_right.1 hxF'
  refine hNU (hle hb) ?_
  rw [← hab, mul_inv_cancel_right]
  exact ha

theorem exists_between [IsTopologicalGroup H] (hj : IsEmbedding j) (hd : DenseRange j)
    (S : CN K) (hS : Good j S) (A T : Coord j) (h : S.carrier ⊓ A.cn.carrier ≤ T.cn.carrier) :
    ∃ F : Coord j, S.carrier ≤ F.cn.carrier ∧ F.cn.carrier ⊓ A.cn.carrier ≤ T.cn.carrier := by
  let ι := {F : Coord j // S.carrier ≤ F.cn.carrier}
  have : Nonempty ι := ⟨⟨Coord.join hd S hS A,
    show S.carrier ≤ S.carrier ⊔ A.cn.carrier from le_sup_left⟩⟩
  have hdir : ∀ t : Finset ι, ∃ i : ι, ((i.val.cn.carrier ⊓ A.cn.carrier : Subgroup K) : Set K) ⊆
      ⋂ k ∈ t, ((k.val.cn.carrier ⊓ A.cn.carrier : Subgroup K) : Set K) := by
    intro t
    let G := Coord.inter fun k : t => k.val.val
    have hG : S.carrier ≤ G.cn.carrier := CN.le_inter _ fun k => k.val.property
    refine ⟨⟨G, hG⟩, subset_iInter₂ fun k hk x hx => ⟨?_, hx.2⟩⟩
    exact Coord.inter_le (fun k : t => k.val.val) ⟨k, hk⟩ hx.1
  have hsub : ⋂ i : ι, ((i.val.cn.carrier ⊓ A.cn.carrier : Subgroup K) : Set K) ⊆ T.cn.carrier := by
    intro x hx
    rw [mem_iInter] at hx
    refine h ⟨by_contra fun hxS => ?_, (hx (Classical.arbitrary ι)).2⟩
    obtain ⟨F, hF, hxF⟩ := exists_coord_above hj hd S hS x hxS
    exact hxF (hx ⟨F, hF⟩).1
  obtain ⟨q, hq⟩ := exists_seq_subset
    (fun i : ι => ((i.val.cn.carrier ⊓ A.cn.carrier : Subgroup K) : Set K))
    (fun i => by
      rw [Subgroup.coe_inf]
      exact i.val.cn.closed.inter A.cn.closed) hdir T.small hsub
  refine ⟨Coord.inter fun n => (q n).val, CN.le_inter _ fun n => (q n).property, fun x hx => hq ?_⟩
  exact mem_iInter.2 fun n => ⟨Coord.inter_le (fun n => (q n).val) n hx.1, hx.2⟩

/-- A compatible family can be extended to include any further small good set. -/
theorem exists_step [IsTopologicalGroup H] (hj : IsEmbedding j) (hd : DenseRange j)
    (p : Part j M m) (A : Coord j) : ∃ q : Part j M m, p ≤ q ∧ q.S.carrier ≤ A.cn.carrier := by
  set SA := Coord.join hd p.S p.good A with hSAdef
  have hSA : p.S.carrier ≤ SA.cn.carrier :=
    show p.S.carrier ≤ p.S.carrier ⊔ A.cn.carrier from le_sup_left
  have hASA : A.cn.carrier ≤ SA.cn.carrier :=
    show A.cn.carrier ≤ p.S.carrier ⊔ A.cn.carrier from le_sup_right
  obtain ⟨a, ha⟩ := (isOpenMap_surjective_res hd hASA).2 (p.val SA hSA)
  have hFA : ∀ F A' : Coord j, (F.meet A').cn.carrier ≤ F.cn.carrier := fun F A' =>
    show F.cn.carrier ⊓ A'.cn.carrier ≤ F.cn.carrier from inf_le_left
  have hFA' : ∀ F A' : Coord j, (F.meet A').cn.carrier ≤ A'.cn.carrier := fun F A' =>
    show F.cn.carrier ⊓ A'.cn.carrier ≤ A'.cn.carrier from inf_le_right
  have hex : ∀ F : Coord j, ∀ hF : p.S.carrier ≤ F.cn.carrier,
      ∃ e : R j (F.meet A), res (hFA F A) e = p.val F hF ∧ res (hFA' F A) e = a := by
    intro F hF
    refine exists_lift hd F A (p.val F hF) a ?_
    set FA := Coord.join hd F.cn F.good A with hFAdef
    have hSFA : SA.cn.carrier ≤ FA.cn.carrier :=
      show p.S.carrier ⊔ A.cn.carrier ≤ F.cn.carrier ⊔ A.cn.carrier from sup_le_sup_right hF _
    have h1 := p.coh F FA hF
      (show F.cn.carrier ≤ F.cn.carrier ⊔ A.cn.carrier from le_sup_left)
    have h2 := p.coh SA FA hSA hSFA
    rw [h1, ← h2, ← ha, res_res]
  -- the lifts are compatible
  have huniq : ∀ (F F' : Coord j) (hF : p.S.carrier ≤ F.cn.carrier)
      (hF' : p.S.carrier ≤ F'.cn.carrier) (hle : F'.cn.carrier ≤ F.cn.carrier)
      (e : R j (F.meet A)) (e' : R j (F'.meet A)),
      res (hFA F A) e = p.val F hF → res (hFA' F A) e = a →
      res (hFA F' A) e' = p.val F' hF' → res (hFA' F' A) e' = a →
      ∀ hm : (F'.meet A).cn.carrier ≤ (F.meet A).cn.carrier, res hm e' = e := by
    intro F F' hF hF' hle e e' h1 h2 h3 h4 hm
    let s : Bool → Coord j := fun t => cond t F A
    have hs : ∀ t, (F.meet A).cn.carrier ≤ (s t).cn.carrier := by
      intro t
      cases t
      exacts [hFA' F A, hFA F A]
    have htp : tp j (F.meet A).cn = ⨅ t, tp j (s t).cn := by
      have e : (F.meet A).cn = CN.inter fun t => (s t).cn := by
        have : F.cn.carrier ⊓ A.cn.carrier = ⨅ t : Bool, (s t).cn.carrier := by
          rw [iInf_bool_eq]
          rfl
        simp only [Coord.meet, CN.meet, CN.inter, this]
      rw [e]
      exact TbeOp0452.tp_inter (j := j) _
    refine (exists_of_mem_closure s (F.meet A) hs htp).2 _ _ fun t => ?_
    cases t
    · change res (hFA' F A) (res hm e') = res (hFA' F A) e
      rw [res_res, h2]
      exact h4
    · change res (hFA F A) (res hm e') = res (hFA F A) e
      rw [res_res, h1, ← p.coh F' F hF' hle, ← h3, res_res]
  have hval : ∀ T : Coord j, p.S.carrier ⊓ A.cn.carrier ≤ T.cn.carrier →
      ∃ x : R j T, ∀ (F : Coord j) (hF : p.S.carrier ≤ F.cn.carrier)
        (hFT : (F.meet A).cn.carrier ≤ T.cn.carrier) (e : R j (F.meet A)),
        res (hFA F A) e = p.val F hF → res (hFA' F A) e = a → res hFT e = x := by
    intro T hT
    obtain ⟨F0, hF0, hF0T⟩ := exists_between hj hd p.S p.good A T hT
    have hF0T' : (F0.meet A).cn.carrier ≤ T.cn.carrier := hF0T
    obtain ⟨e0, h01, h02⟩ := hex F0 hF0
    refine ⟨res hF0T' e0, fun F hF hFT e h1 h2 => ?_⟩
    set F'' := Coord.inter (fun t : Bool => cond t F F0) with hF''def
    have hS'' : p.S.carrier ≤ F''.cn.carrier :=
      CN.le_inter _ fun t => by cases t <;> assumption
    have l1 : F''.cn.carrier ≤ F.cn.carrier := Coord.inter_le (fun t : Bool => cond t F F0) true
    have l0 : F''.cn.carrier ≤ F0.cn.carrier := Coord.inter_le (fun t : Bool => cond t F F0) false
    obtain ⟨e'', h1'', h2''⟩ := hex F'' hS''
    have m1 : (F''.meet A).cn.carrier ≤ (F.meet A).cn.carrier :=
      show F''.cn.carrier ⊓ A.cn.carrier ≤ F.cn.carrier ⊓ A.cn.carrier from inf_le_inf_right _ l1
    have m0 : (F''.meet A).cn.carrier ≤ (F0.meet A).cn.carrier :=
      show F''.cn.carrier ⊓ A.cn.carrier ≤ F0.cn.carrier ⊓ A.cn.carrier from inf_le_inf_right _ l0
    rw [← huniq F F'' hF hS'' l1 e e'' h1 h2 h1'' h2'' m1,
      ← huniq F0 F'' hF0 hS'' l0 e0 e'' h01 h02 h1'' h2'' m0, res_res, res_res]
  choose val hspec using hval
  have hgood : Good j (p.S.meet A.cn) := good_meet p.good A.good
  have hcoh : ∀ (T T' : Coord j) (h : p.S.carrier ⊓ A.cn.carrier ≤ T.cn.carrier)
      (hT : T.cn.carrier ≤ T'.cn.carrier), res hT (val T h) = val T' (h.trans hT) := by
    intro T T' h hT
    obtain ⟨F, hF, hFT⟩ := exists_between hj hd p.S p.good A T h
    have hFT' : (F.meet A).cn.carrier ≤ T.cn.carrier := hFT
    obtain ⟨e, h1, h2⟩ := hex F hF
    rw [← hspec T h F hF hFT' e h1 h2, res_res,
      ← hspec T' (h.trans hT) F hF (hFT'.trans hT) e h1 h2]
  have hext : ∀ (T : Coord j) (hT : p.S.carrier ≤ T.cn.carrier),
      val T (inf_le_left.trans hT) = p.val T hT := by
    intro T hT
    obtain ⟨F, hF, hFT⟩ := exists_between hj hd p.S p.good A T (inf_le_left.trans hT)
    set F' := Coord.inter (fun t : Bool => cond t F T) with hF'def
    have hS' : p.S.carrier ≤ F'.cn.carrier := CN.le_inter _ fun t => by cases t <;> assumption
    have l1 : F'.cn.carrier ≤ F.cn.carrier := Coord.inter_le (fun t : Bool => cond t F T) true
    have l0 : F'.cn.carrier ≤ T.cn.carrier := Coord.inter_le (fun t : Bool => cond t F T) false
    have hF'T : (F'.meet A).cn.carrier ≤ T.cn.carrier := (hFA F' A).trans l0
    obtain ⟨e, h1, h2⟩ := hex F' hS'
    rw [← hspec T (inf_le_left.trans hT) F' hS' hF'T e h1 h2]
    have : res hF'T e = res l0 (res (hFA F' A) e) := by rw [res_res]
    rw [this, h1, p.coh F' T hS' l0]
  refine ⟨{ S := p.S.meet A.cn
            good := hgood
            val := val
            coh := hcoh
            le := inf_le_left.trans p.le
            val_base := (hext M p.le).trans p.val_base }, ⟨?_, hext⟩, ?_⟩
  · exact show p.S.carrier ⊓ A.cn.carrier ≤ p.S.carrier from inf_le_left
  · exact show p.S.carrier ⊓ A.cn.carrier ≤ A.cn.carrier from inf_le_right

omit [TopologicalSpace H] in
/-- Chains of compatible families have upper bounds. -/
theorem bddAbove_chain (hd : DenseRange j) (c : Set (Part j M m)) (hc : IsChain (· ≤ ·) c)
    (hne : c.Nonempty) : BddAbove c := by
  have : Nonempty c := hne.to_subtype
  set S := CN.inter fun p : c => p.val.S with hSdef
  have hSp : ∀ p : c, S.carrier ≤ p.val.S.carrier := fun p => CN.inter_le _ p
  have hgood : Good j S := good_inter _ fun p : c => p.val.good
  have htot : ∀ p q : c, p.val ≤ q.val ∨ q.val ≤ p.val := fun p q => hc.total p.property q.property
  let J : Coord j → c → Coord j := fun T p => Coord.join hd p.val.S p.val.good T
  have hTJ : ∀ (T : Coord j) (p : c), T.cn.carrier ≤ (J T p).cn.carrier := fun T p =>
    show T.cn.carrier ≤ p.val.S.carrier ⊔ T.cn.carrier from le_sup_right
  have hSJ : ∀ (T : Coord j) (p : c), p.val.S.carrier ≤ (J T p).cn.carrier := fun T p =>
    show p.val.S.carrier ≤ p.val.S.carrier ⊔ T.cn.carrier from le_sup_left
  have hJmono : ∀ (T : Coord j) (p q : c), p.val ≤ q.val →
      (J T q).cn.carrier ≤ (J T p).cn.carrier :=
    fun T p q ⟨h, _⟩ => show q.val.S.carrier ⊔ T.cn.carrier ≤ p.val.S.carrier ⊔ T.cn.carrier from
      sup_le_sup_right h _
  have hmax : ∀ (t : Finset c), ∃ p : c, ∀ q ∈ t, q.val ≤ p.val := by
    intro t
    classical
    induction t using Finset.induction with
    | empty => exact ⟨Classical.arbitrary c, by simp⟩
    | insert a t _ ih =>
      obtain ⟨p, hp⟩ := ih
      rcases htot a p with h | h
      · exact ⟨p, fun q hq => (Finset.mem_insert.1 hq).elim (fun e => e ▸ h) (hp q)⟩
      · refine ⟨a, fun q hq => (Finset.mem_insert.1 hq).elim (fun e => e ▸ le_rfl) fun hq => ?_⟩
        exact (hp q hq).trans h
  have hinter : ∀ (T : Coord j), S.carrier ≤ T.cn.carrier →
      ⋂ p : c, ((J T p).cn.carrier : Set K) ⊆ T.cn.carrier := by
    intro T hT x hx
    let F : c → Set K := fun p => (p.val.S.carrier : Set K) ∩ (fun s => x * s⁻¹) ⁻¹' T.cn.carrier
    have hFc : ∀ p, IsClosed (F p) := fun p =>
      p.val.S.closed.inter (T.cn.closed.preimage (by fun_prop))
    have hFne : ∀ p, (F p).Nonempty := by
      intro p
      have hxp : x ∈ p.val.S.carrier ⊔ T.cn.carrier := mem_iInter.1 hx p
      obtain ⟨a, ha, b, hb, hab⟩ := Subgroup.mem_sup_of_normal_left.1
        (show x ∈ T.cn.carrier ⊔ p.val.S.carrier by rwa [sup_comm])
      refine ⟨b, hb, ?_⟩
      change x * b⁻¹ ∈ T.cn.carrier
      rw [← hab, mul_inv_cancel_right]
      exact ha
    have hFd : Directed (· ⊇ ·) F := by
      intro p q
      rcases htot p q with h | h
      · obtain ⟨hle, -⟩ := h
        exact ⟨q, fun s hs => ⟨hle hs.1, hs.2⟩, Subset.rfl⟩
      · obtain ⟨hle, -⟩ := h
        exact ⟨p, Subset.rfl, fun s hs => ⟨hle hs.1, hs.2⟩⟩
    obtain ⟨s, hs⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F hFd hFne
      (fun p => (hFc p).isCompact) hFc
    rw [mem_iInter] at hs
    have hsS : s ∈ T.cn.carrier := by
      refine hT ?_
      change s ∈ (⨅ p : c, p.val.S.carrier : Subgroup K)
      rw [Subgroup.mem_iInf]
      exact fun p => (hs p).1
    have h2 : x * s⁻¹ ∈ T.cn.carrier := (hs (Classical.arbitrary c)).2
    simpa using mul_mem h2 hsS
  have hval : ∀ T : Coord j, S.carrier ≤ T.cn.carrier → ∃ x : R j T,
      (∀ p : c, res (hTJ T p) x = p.val.val (J T p) (hSJ T p)) ∧
      ∀ y : R j T, (∀ p : c, res (hTJ T p) y = p.val.val (J T p) (hSJ T p)) → y = x := by
    intro T hT
    obtain ⟨q, hq⟩ := exists_seq_subset (fun p : c => ((J T p).cn.carrier : Set K))
      (fun p => (J T p).cn.closed)
      (fun t => by
        obtain ⟨p, hp⟩ := hmax t
        exact ⟨p, subset_iInter₂ fun q hq => hJmono T q p (hp q hq)⟩)
      T.small (hinter T hT)
    -- an increasing subsequence
    let w : ℕ → c := fun n => Nat.rec (q 0)
      (fun n x => by
        classical
        exact if x.val ≤ (q (n + 1)).val then q (n + 1) else x) n
    have hwsucc : ∀ n, (w n).val ≤ (w (n + 1)).val ∧ (q (n + 1)).val ≤ (w (n + 1)).val := by
      intro n
      classical
      have e : w (n + 1) = if (w n).val ≤ (q (n + 1)).val then q (n + 1) else w n := rfl
      rw [e]
      split_ifs with h
      · exact ⟨h, le_rfl⟩
      · exact ⟨le_rfl, (htot (w n) (q (n + 1))).resolve_left h⟩
    have hwmono : ∀ n k, n ≤ k → (w n).val ≤ (w k).val := by
      intro n k h
      induction h with
      | refl => exact le_rfl
      | step _ ih => exact ih.trans (hwsucc _).1
    have hqw : ∀ n, (q n).val ≤ (w n).val := by
      rintro (_ | n)
      exacts [le_rfl, (hwsucc n).2]
    let B : ℕ → Coord j := fun n => J T (w n)
    have hBle : ∀ n, T.cn.carrier ≤ (B n).cn.carrier := fun n => hTJ T (w n)
    have htpB : tp j T.cn = ⨅ n, tp j (B n).cn := by
      have e : T.cn.carrier = ⨅ n, (B n).cn.carrier := by
        refine le_antisymm (le_iInf hBle) fun x hx => hq ?_
        rw [Subgroup.mem_iInf] at hx
        exact mem_iInter.2 fun n => hJmono T (q n) (w n) (hqw n) (hx n)
      have e' : T.cn = CN.inter fun n => (B n).cn := CN.ext e
      rw [e']
      exact TbeOp0452.tp_inter (j := j) _
    have hfam := exists_of_mem_closure B T hBle htpB
    let v : ∀ n, R j (B n) := fun n => (w n).val.val (B n) (hSJ T (w n))
    have hcompat : ∀ n k, ∀ hnk : n ≤ k,
        res (hJmono T (w n) (w k) (hwmono n k hnk)) (v k) = v n := by
      intro n k hnk
      obtain ⟨hle, hext⟩ := hwmono n k hnk
      change res _ ((w k).val.val (B k) (hSJ T (w k))) = (w n).val.val (B n) (hSJ T (w n))
      rw [(w k).val.coh (B k) (B n), hext (B n) (hSJ T (w n))]
    have hv : v ∈ closure (range fun (x : H) n => emb (B n) x) := by
      rw [mem_closure_iff]
      intro O hO hvO
      obtain ⟨I, u, hu, huO⟩ := isOpen_pi_iff.1 hO v hvO
      set N := I.sup id with hN
      have hIN : ∀ n ∈ I, n ≤ N := fun n hn => Finset.le_sup (f := id) hn
      let W : Set (R j (B N)) :=
        ⋂ n : I, res (hJmono T (w n.val) (w N) (hwmono _ _ (hIN _ n.property))) ⁻¹' u n.val
      have hW : IsOpen W := isOpen_iInter_of_finite fun n =>
        (hu n.val n.property).1.preimage (continuous_res _)
      have hvW : v N ∈ W := mem_iInter.2 fun n => by
        rw [mem_preimage, hcompat _ _ (hIN _ n.property)]
        exact (hu n.val n.property).2
      obtain ⟨x, hx⟩ := (denseRange_emb (B N)).exists_mem_open hW ⟨_, hvW⟩
      refine ⟨_, huO fun n hn => ?_, x, rfl⟩
      have := mem_iInter.1 hx ⟨n, hn⟩
      rwa [mem_preimage, res_emb] at this
    obtain ⟨x, hx⟩ := hfam.1 v hv
    have hspec : ∀ p : c, res (hTJ T p) x = p.val.val (J T p) (hSJ T p) := by
      intro p
      by_cases h : ∃ n, p.val ≤ (w n).val
      · obtain ⟨n, hn⟩ := h
        have hl := hJmono T p (w n) hn
        obtain ⟨_, hext⟩ := hn
        have e1 : res (hTJ T p) x = res hl (res (hBle n) x) := by rw [res_res]
        rw [e1, hx n]
        change res hl ((w n).val.val (B n) (hSJ T (w n))) = _
        rw [(w n).val.coh (B n) (J T p), hext (J T p) (hSJ T p)]
      · have hw : ∀ n, (w n).val ≤ p.val := fun n =>
          (htot (w n) p).resolve_right fun hle => h ⟨n, hle⟩
        have hpT : p.val.S.carrier ≤ T.cn.carrier := by
          intro s hs
          refine hq (mem_iInter.2 fun n => ?_)
          have h1 : p.val.S.carrier ≤ (w n).val.S.carrier := (hw n).1
          have h2 : s ∈ (B n).cn.carrier := hSJ T (w n) (h1 hs)
          exact hJmono T (q n) (w n) (hqw n) h2
        have e : p.val.val T hpT = x := by
          refine hfam.2 _ _ fun n => ?_
          rw [hx n]
          obtain ⟨hle, hext⟩ := hw n
          change _ = (w n).val.val (B n) (hSJ T (w n))
          rw [p.val.coh T (B n), ← hext (B n) (hSJ T (w n))]
        rw [← e, p.val.coh T (J T p)]
    refine ⟨x, hspec, fun y hy => hfam.2 _ _ fun n => ?_⟩
    rw [hx n]
    exact hy (w n)
  choose val hspec huniq using hval
  have hcoh : ∀ (T T' : Coord j) (h : S.carrier ≤ T.cn.carrier)
      (hT : T.cn.carrier ≤ T'.cn.carrier), res hT (val T h) = val T' (h.trans hT) := by
    intro T T' h hT
    refine huniq T' (h.trans hT) _ fun p => ?_
    have hl : (J T p).cn.carrier ≤ (J T' p).cn.carrier :=
      show p.val.S.carrier ⊔ T.cn.carrier ≤ p.val.S.carrier ⊔ T'.cn.carrier from
        sup_le_sup_left hT _
    have e1 : res (hTJ T' p) (res hT (val T h)) = res hl (res (hTJ T p) (val T h)) := by
      rw [res_res, res_res]
    rw [e1, hspec T h p, p.val.coh]
  have hext : ∀ (p : c) (T : Coord j) (hT : p.val.S.carrier ≤ T.cn.carrier),
      val T ((hSp p).trans hT) = p.val.val T hT := by
    intro p T hT
    have hl : (J T p).cn.carrier ≤ T.cn.carrier :=
      show p.val.S.carrier ⊔ T.cn.carrier ≤ T.cn.carrier from sup_le hT le_rfl
    have h1 := congrArg (res hl) (hspec T ((hSp p).trans hT) p)
    rw [res_res, res_self, p.val.coh (J T p) T (hSJ T p) hl] at h1
    exact h1
  obtain ⟨p0⟩ := ‹Nonempty c›
  refine ⟨{ S := S
            good := hgood
            val := val
            coh := hcoh
            le := (hSp p0).trans p0.val.le
            val_base := (hext p0 M p0.val.le).trans p0.val.val_base }, fun p hp => ?_⟩
  exact ⟨hSp ⟨p, hp⟩, hext ⟨p, hp⟩⟩

/-- Every point of every countably generated completion lies on a thread. -/
theorem exists_thread [IsTopologicalGroup H] (hj : IsEmbedding j) (hd : DenseRange j)
    (M : Coord j) (m : R j M) : ∃ φ : ∀ T : Coord j, R j T,
      (∀ (T T' : Coord j) (hT : T.cn.carrier ≤ T'.cn.carrier), res hT (φ T) = φ T') ∧ φ M = m := by
  obtain ⟨p, hp⟩ := zorn_le_nonempty (α := Part j M m) fun c hc hne =>
    bddAbove_chain hd c hc hne
  have hA : ∀ A : Coord j, p.S.carrier ≤ A.cn.carrier := by
    intro A
    obtain ⟨q, hpq, hqA⟩ := exists_step hj hd p A
    obtain ⟨h, -⟩ := hp hpq
    exact h.trans hqA
  have hbot : ∀ T : CN K, p.S.carrier ≤ T.carrier := by
    intro T x hx
    have hx1 : x = 1 := by
      by_contra hne
      obtain ⟨N, hN, hNU⟩ := exists_small ({x}ᶜ : Set K)
        (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne))
      obtain ⟨N', hN', hG, hle⟩ := exists_good_small_le hj hd N hN
      exact hNU (hle (hA ⟨N', hN', hG⟩ hx)) rfl
    rw [hx1]
    exact one_mem _
  refine ⟨fun T => p.val T (hbot T.cn), fun T T' hT => p.coh T T' _ hT, p.val_base⟩

/-- A dense embedding of a Raĭkov-complete group in a compact group, with subgroup image,
is surjective. -/
theorem surjective_of_raikov (hH : IsRaikovCompleteGroup H) (hj : IsEmbedding j)
    (hd : DenseRange j) (L : Subgroup K) (hL : range j = L) : Surjective j := by
  have : IsTopologicalGroup H := hH.1
  have : T2Space H := hH.2.1
  let Ψ : H →* ∀ T : Coord j, R j T := MonoidHom.pi fun T => emb T
  have htop : (‹TopologicalSpace H› : TopologicalSpace H) = ⨅ T : Coord j, tp j T.cn := by
    have h1 := TbeOp0452.tp_inter (j := j) fun T : Coord j => T.cn
    rw [← h1]
    set N := CN.inter fun T : Coord j => T.cn
    have hN : N.carrier = ⊥ := by
      rw [eq_bot_iff]
      intro x hx
      rw [Subgroup.mem_bot]
      by_contra hne
      obtain ⟨M, hM, hMU⟩ := exists_small ({x}ᶜ : Set K)
        (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne))
      obtain ⟨M', hM', hG, hle⟩ := exists_good_small_le hj hd M hM
      exact hMU (hle (CN.inter_le (fun T : Coord j => T.cn) ⟨M', hM', hG⟩ hx)) rfl
    have hinj : Injective (pr N) := by
      intro a b hab
      have : a⁻¹ * b ∈ N.carrier := QuotientGroup.eq.1 hab
      rwa [hN, Subgroup.mem_bot, inv_mul_eq_one] at this
    have he := ((continuous_pr N).isClosedEmbedding hinj).isInducing
    exact (he.comp hj.isInducing).eq_induced
  have hΨ : IsInducing Ψ := by
    refine ⟨?_⟩
    have e : (Pi.topologicalSpace : TopologicalSpace (∀ T : Coord j, R j T)).induced Ψ =
        ⨅ T : Coord j, tp j T.cn := by
      rw [Pi.topologicalSpace, induced_iInf]
      refine iInf_congr fun T => ?_
      rw [induced_compose]
      have h2 : tp j T.cn = TopologicalSpace.induced (emb T) inferInstance := by
        let := tp j T.cn
        exact (isInducing_emb T).eq_induced
      exact h2.symm
    exact htop.trans e.symm
  have hΨe : IsEmbedding Ψ := ⟨hΨ, hΨ.injective⟩
  have hclosed := hH.2.2 (∀ T : Coord j, R j T) Ψ inferInstance inferInstance hΨe
  have hthread : ∀ φ : ∀ T : Coord j, R j T,
      (∀ (T T' : Coord j) (hT : T.cn.carrier ≤ T'.cn.carrier), res hT (φ T) = φ T') →
      ∃ h : H, ∀ T : Coord j, emb T h = φ T := by
    intro φ hφ
    have : φ ∈ range Ψ := by
      rw [← hclosed.closure_eq, mem_closure_iff]
      intro O hO hφO
      obtain ⟨I, u, hu, huO⟩ := isOpen_pi_iff.1 hO φ hφO
      let T0 : Coord j := Coord.inter fun T : I => T.val
      have hT0 : ∀ T : I, T0.cn.carrier ≤ T.val.cn.carrier := fun T =>
        Coord.inter_le (fun T : I => T.val) T
      let W : Set (R j T0) := ⋂ T : I, res (hT0 T) ⁻¹' u T.val
      have hW : IsOpen W := isOpen_iInter_of_finite fun T =>
        (hu T.val T.property).1.preimage (continuous_res _)
      have hφW : φ T0 ∈ W := mem_iInter.2 fun T => by
        rw [mem_preimage, hφ]
        exact (hu T.val T.property).2
      obtain ⟨x, hx⟩ := (denseRange_emb T0).exists_mem_open hW ⟨_, hφW⟩
      refine ⟨Ψ x, huO fun T hT => ?_, x, rfl⟩
      have := mem_iInter.1 hx ⟨T, hT⟩
      rwa [mem_preimage, res_emb] at this
    obtain ⟨h, hh⟩ := this
    exact ⟨h, fun T => congrFun hh T⟩
  -- each countably generated coordinate set is filled by `H`
  have hsurj : ∀ M : Coord j, Surjective (emb M) := by
    intro M m
    obtain ⟨φ, hφ, hφM⟩ := exists_thread hj hd M m
    obtain ⟨h, hh⟩ := hthread φ hφ
    exact ⟨h, (hh M).trans hφM⟩
  have hiff : ∀ (M : Coord j) (a b : H), emb M a = emb M b ↔ pr M.cn (j a) = pr M.cn (j b) := by
    intro M a b
    let := tp j M.cn
    have h1 := (isInducing_emb M).inseparable_iff (x := a) (y := b)
    have h2 := (IsInducing.induced (pr M.cn ∘ j)).inseparable_iff (x := a) (y := b)
    rw [inseparable_iff_eq] at h1 h2
    exact h1.trans h2.symm
  have hfull : ∀ M : Coord j, Surjective (pr M.cn ∘ j) := by
    intro M
    have := metrizable_quotient M.small
    choose g hg using hsurj M
    let f : R j M → K ⧸ M.cn.carrier := fun z => pr M.cn (j (g z))
    have hf : ∀ x, f (emb M x) = pr M.cn (j x) := fun x => (hiff M _ _).1 (hg _)
    have hfe : f ∘ emb M = pr M.cn ∘ j := funext hf
    have hfc : Continuous f := by
      refine continuous_def.2 fun O hO => ?_
      have h1 : @IsOpen H (tp j M.cn) (emb M ⁻¹' (f ⁻¹' O)) := by
        rw [← preimage_comp, hfe]
        exact isOpen_induced hO
      have hind : ∃ V, IsOpen V ∧ emb M ⁻¹' V = emb M ⁻¹' (f ⁻¹' O) := by
        let := tp j M.cn
        exact (isInducing_emb M).isOpen_iff.1 h1
      obtain ⟨V, hV, hVO⟩ := hind
      rwa [← (hsurj M).preimage_injective hVO]
    have hfemb : IsEmbedding f := by
      refine ⟨⟨le_antisymm (continuous_iff_le_induced.1 hfc) fun W hW => ?_⟩, fun a b hab => ?_⟩
      · have h1 : @IsOpen H (tp j M.cn) (emb M ⁻¹' W) := by
          let := tp j M.cn
          exact hW.preimage (continuous_emb M)
        obtain ⟨O, hO, hOW⟩ := isOpen_induced_iff.1 h1
        refine isOpen_induced_iff.2 ⟨O, hO, ?_⟩
        ext z
        obtain ⟨x, rfl⟩ := hsurj M z
        rw [mem_preimage, hf]
        exact Set.ext_iff.1 hOW x
      · rw [← hg a, ← hg b]
        exact (hiff M _ _).2 hab
    have hr : range f = range (pr M.cn ∘ j) := by
      rw [← hfe]
      exact ((show Surjective (emb M) from hsurj M).range_comp f).symm
    have hG : IsGδ (range (pr M.cn ∘ j)) :=
      hr ▸ TopologyByExample.isGδ_range_of_isEmbedding hfemb
    have hD : Dense (range (pr M.cn ∘ j)) :=
      (surjective_mk M.cn.carrier).denseRange.comp hd (continuous_pr M.cn)
    intro z
    have hz : IsOpenMap fun w : K ⧸ M.cn.carrier => z * w := isOpenMap_mul_left z
    obtain ⟨w, ⟨a, ha⟩, b, hb⟩ := (Dense.inter_of_Gδ hG
      (hG.preimage (continuous_const_mul z)) hD (hD.preimage hz)).nonempty
    have hmem : j b * (j a)⁻¹ ∈ range j := by
      rw [hL]
      exact mul_mem (hL ▸ mem_range_self b : j b ∈ (L : Set K))
        (inv_mem (hL ▸ mem_range_self a : j a ∈ (L : Set K)))
    obtain ⟨x, hx⟩ := hmem
    refine ⟨x, ?_⟩
    change pr M.cn (j x) = z
    rw [hx]
    change pr M.cn (j b) * (pr M.cn (j a))⁻¹ = z
    change pr M.cn (j b) = z * w at hb
    change pr M.cn (j a) = w at ha
    rw [hb, ha, mul_inv_cancel_right]
  intro k
  have hk : ∀ M : Coord j, ∃ h : H, pr M.cn (j h) = pr M.cn k := fun M => hfull M _
  choose g hg using hk
  obtain ⟨h, hh⟩ := hthread (fun M => emb M (g M)) fun T T' hT => by
    rw [res_emb, hiff, hg T']
    have h1 : (g T : H) = g T := rfl
    exact QuotientGroup.eq.2 (hT (QuotientGroup.eq.1 (hg T)))
  refine ⟨h, ?_⟩
  have hall : ∀ M : Coord j, (j h)⁻¹ * k ∈ M.cn.carrier := fun M =>
    QuotientGroup.eq.1 (((hiff M _ _).1 (hh M)).trans (hg M))
  have : (j h)⁻¹ * k = 1 := by
    by_contra hne
    obtain ⟨N, hN, hNU⟩ := exists_small ({(j h)⁻¹ * k}ᶜ : Set K)
      (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne))
    obtain ⟨N', hN', hG, hle⟩ := exists_good_small_le hj hd N hN
    exact hNU (hle (hall ⟨N', hN', hG⟩)) rfl
  exact inv_mul_eq_one.1 this

end Thread

/-! ## The compact hull of a precompact group -/

/-- A precompact Hausdorff group homeomorphic to a Raĭkov-complete group is compact. -/
theorem proved :
    ArhangelskiiTkachenkoGroups1.At372PrecompactGroupHomeoRaikovCompleteIsCompact := by
  intro G H _ _ _ _ hG hT2 hH ⟨e⟩
  have : IsTopologicalGroup G := hG.1
  -- invariant neighbourhoods
  have hinv : ∀ U ∈ 𝓝 (1 : G), ∃ W ∈ 𝓝 (1 : G), ∀ g, ∀ w ∈ W, g * w * g⁻¹ ∈ U := by
    intro U hU
    obtain ⟨V, hVo, h1V, -, hVV⟩ : ∃ V : Set G, IsOpen V ∧ (1 : G) ∈ V ∧ True ∧
        ∀ a ∈ V, ∀ b ∈ V, ∀ c ∈ V, a⁻¹ * b * c ∈ U := by
      have hc : Continuous fun q : G × G × G => q.1⁻¹ * q.2.1 * q.2.2 := by fun_prop
      have : (fun q : G × G × G => q.1⁻¹ * q.2.1 * q.2.2) ⁻¹' U ∈ 𝓝 ((1 : G), (1 : G), (1 : G)) :=
        hc.continuousAt.preimage_mem_nhds (by simpa using hU)
      obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.1 this
      obtain ⟨C, hC, D, hD, hCD⟩ := mem_nhds_prod_iff.1 hB
      obtain ⟨V, hV, hVo, h1V⟩ := mem_nhds_iff.1 (inter_mem hA (inter_mem hC hD))
      exact ⟨V, hVo, h1V, trivial, fun a ha b hb c hc =>
        hAB (mk_mem_prod (hV ha).1 (hCD (mk_mem_prod (hV hb).2.1 (hV hc).2.2)))⟩
    obtain ⟨F, hF⟩ := hG.2 V hVo h1V
    refine ⟨⋂ f ∈ F, (fun w => f⁻¹ * w * f) ⁻¹' V, ?_, fun g w hw => ?_⟩
    · refine (biInter_finset_mem F).2 fun f _ => ?_
      have : Continuous fun w : G => f⁻¹ * w * f := by fun_prop
      exact this.continuousAt.preimage_mem_nhds (by simpa using hVo.mem_nhds h1V)
    · have : g⁻¹ ∈ ⋃ f ∈ F, (fun x => f * x) '' V := by rw [hF]; trivial
      obtain ⟨f, hf, v, hv, hfv⟩ := mem_iUnion₂.1 this
      have hg : g = v⁻¹ * f⁻¹ := by
        rw [← mul_inv_rev, show f * v = g⁻¹ from hfv, inv_inv]
      have h1 : f⁻¹ * w * f ∈ V := mem_iInter₂.1 hw f hf
      have := hVV v hv _ h1 v hv
      have e : g * w * g⁻¹ = v⁻¹ * (f⁻¹ * w * f) * v := by rw [hg]; group
      rwa [e]
  let := IsTopologicalGroup.leftUniformSpace G
  have h𝓤 : 𝓤 G = comap (fun p : G × G => p.1⁻¹ * p.2) (𝓝 1) := rfl
  have : IsUniformGroup G := by
    refine ⟨?_⟩
    rw [UniformContinuous, h𝓤, tendsto_comap_iff, uniformity_prod, tendsto_def]
    intro U hU
    obtain ⟨W, hW, hWU⟩ := hinv U hU
    obtain ⟨V, hV, hVW⟩ := exists_nhds_split_inv hW
    have h1 : (fun p : (G × G) × (G × G) => (p.1.1, p.2.1)) ⁻¹'
        ((fun p : G × G => p.1⁻¹ * p.2) ⁻¹' V) ∈
        comap (fun p : (G × G) × (G × G) => (p.1.1, p.2.1)) (𝓤 G) :=
      preimage_mem_comap (h𝓤 ▸ preimage_mem_comap hV)
    have h2 : (fun p : (G × G) × (G × G) => (p.1.2, p.2.2)) ⁻¹'
        ((fun p : G × G => p.1⁻¹ * p.2) ⁻¹' V) ∈
        comap (fun p : (G × G) × (G × G) => (p.1.2, p.2.2)) (𝓤 G) :=
      preimage_mem_comap (h𝓤 ▸ preimage_mem_comap hV)
    refine mem_of_superset (inter_mem_inf h1 h2) ?_
    rintro ⟨⟨a, b⟩, ⟨a', b'⟩⟩ ⟨ha, hb⟩
    change (a / b)⁻¹ * (a' / b') ∈ U
    have := hWU b _ (hVW _ ha _ hb)
    have e : (a / b)⁻¹ * (a' / b') = b * (a⁻¹ * a' / (b⁻¹ * b')) * b⁻¹ := by
      simp only [div_eq_mul_inv]
      group
    rwa [e]
  have htb : TotallyBounded (univ : Set G) := by
    intro d hd
    rw [h𝓤] at hd
    obtain ⟨U, hU, hUd⟩ := mem_comap.1 hd
    obtain ⟨V, hV, -, hVs, hVV⟩ := exists_closed_nhds_one_inv_eq_mul_subset hU
    have h1V : (1 : G) ∈ V := mem_of_mem_nhds hV
    obtain ⟨F, hF⟩ := hG.2 (interior V) isOpen_interior (mem_interior_iff_mem_nhds.2 hV)
    refine ⟨F, F.finite_toSet, fun x _ => ?_⟩
    have : x ∈ ⋃ f ∈ F, (fun x => f * x) '' interior V := by rw [hF]; trivial
    obtain ⟨f, hf, v, hv, rfl⟩ := mem_iUnion₂.1 this
    refine mem_iUnion₂.2 ⟨f, hf, hUd ?_⟩
    have : v⁻¹ ∈ V := by
      rw [← hVs]
      exact Set.inv_mem_inv.2 (interior_subset hv)
    have h2 : v⁻¹ * 1 ∈ U := hVV (mul_mem_mul this h1V)
    change (f * v)⁻¹ * f ∈ U
    rwa [mul_inv_rev, inv_mul_cancel_right, ← mul_one v⁻¹]
  have htb' : TotallyBounded (univ : Set (Additive G)) := htb
  have : T2Space (Additive G) := hT2
  have : IsUniformAddGroup (Additive G) := ⟨uniformContinuous_div (α := G)⟩
  let Ka := UniformSpace.Completion (Additive G)
  have : CompactSpace Ka := by
    refine ⟨isCompact_iff_totallyBounded_isComplete.2 ⟨?_, isComplete_univ⟩⟩
    have := (htb'.image (UniformSpace.Completion.uniformContinuous_coe (Additive G))).closure
    rwa [image_univ, (UniformSpace.Completion.denseRange_coe (α := Additive G)).closure_range]
      at this
  let K := Multiplicative Ka
  have : CompactSpace K := inferInstanceAs (CompactSpace Ka)
  have : T2Space K := inferInstanceAs (T2Space Ka)
  let c : G →* K := AddMonoidHom.toMultiplicativeRight
    (UniformSpace.Completion.toCompl (α := Additive G))
  have hc : IsEmbedding c :=
    (UniformSpace.Completion.isUniformEmbedding_coe (Additive G)).isEmbedding
  have hcd : DenseRange c := UniformSpace.Completion.denseRange_coe (α := Additive G)
  let j : H → K := c ∘ e.symm
  have hj : IsEmbedding j := hc.comp e.symm.isEmbedding
  have hrange : range j = c.range := by
    rw [MonoidHom.coe_range]
    exact e.symm.surjective.range_comp c
  have hd : DenseRange j := by
    change Dense (range j)
    rw [show range j = range c from e.symm.surjective.range_comp c]
    exact hcd
  have hs := surjective_of_raikov hH hj hd c.range hrange
  have hcs : Surjective c := Surjective.of_comp hs
  exact (hc.toHomeomorphOfSurjective hcs).symm.compactSpace

end TopologyByExample.OpenProblems.Resolved.TbeOp0452
