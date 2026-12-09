/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The Effros theorem for homogeneous compact metric spaces (pointwise form)

Let `X` be a compact metric space whose homeomorphism group acts transitively. For every point
`a` and every `η > 0` there is `δ > 0` such that every point `b` with `dist b a < δ` is the image
of `a` under a homeomorphism `h` of `X` moving no point by `η` or more
(`effros_pointwise`). This is the classical theorem of Effros (in the form used for homogeneous
continua, e.g. by Prajs).

The proof represents the homeomorphisms of `X` as the closed set `homeoPairs X` of pairs
`(f, g)` of mutually inverse continuous self-maps inside `C(X, X) × C(X, X)` with the sup metric.
That set is a group under composition, a topological group, complete (a closed subset of a
complete space) and separable (a subspace of the second-countable space `C(X, X)`). It acts
continuously and transitively on the Baire space `X`, and the Effros open mapping theorem for such
actions (`effros_nhds_of_transitive`, proved by the usual back-and-forth Cauchy sequence argument)
gives that the image of the orbit map at `a` of the sup-ball of radius `η` about the identity is a
neighbourhood of `a`.

## Provenance

The following declarations are adapted, closely, from private declarations of the module
`TopologyByExample.Theorems.PolishSpacesExclusionsV3`, whose disclosure line says that it "was
written by Gemini (Google's AI model) working under the direction of David R. MacIver":

* `continuous_comp_continuousMap` and `continuous_eval_compact` (copied with only renaming of
  universe variables);
* `homeoPairs` and `isClosed_homeoPairs`, the `Group` and `IsTopologicalGroup` instances, adapted
  from `HomeoSubSet`, `isClosed_homeoSubSet`, `instGroupHomeoSub` and
  `instIsTopologicalGroupHomeoSub` by dropping the basepoint condition;
* `effros_mem_interior_closure` and `effros_nhds_of_transitive` (copied essentially verbatim).

The remaining declarations (the completeness and separability of `homeoPairs`, the action and
its properties, the conversion of a pair to a homeomorphism, and `effros_pointwise`) were written
for this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

/-- Composition of continuous self-maps of a compact metric space is jointly continuous. -/
theorem continuous_comp_continuousMap {K : Type*} [MetricSpace K] [CompactSpace K] :
    Continuous (fun fg : C(K, K) × C(K, K) ↦ fg.1.comp fg.2) := by
  rw [Metric.continuous_iff]
  rintro ⟨f, g⟩ ε hε
  obtain ⟨δ, hδ, huc⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous f.continuous) (ε / 2) (half_pos hε)
  refine ⟨min (ε / 2) δ, lt_min (half_pos hε) hδ, ?_⟩
  rintro ⟨f', g'⟩ hdist
  have hf' : dist f' f < ε / 2 :=
    lt_of_le_of_lt (le_max_left _ _) (lt_of_lt_of_le hdist (min_le_left _ _))
  have hg' : dist g' g < δ :=
    lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hdist (min_le_right _ _))
  rw [ContinuousMap.dist_lt_iff hε]
  intro z
  calc dist (f' (g' z)) (f (g z))
      ≤ dist (f' (g' z)) (f (g' z)) + dist (f (g' z)) (f (g z)) := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add
        (lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist (g' z)) hf')
        (huc (lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist z) hg'))
    _ = ε := add_halves ε

/-- Continuous evaluation `C(K, K) × K → K` on a compact metric space. -/
theorem continuous_eval_compact {K : Type*} [MetricSpace K] [CompactSpace K] :
    Continuous (fun p : C(K, K) × K ↦ p.1 p.2) := by
  rw [Metric.continuous_iff]
  rintro ⟨f, x⟩ ε hε
  obtain ⟨δ, hδ, hcont⟩ :=
    Metric.continuousAt_iff.1 f.continuous.continuousAt (ε / 2) (half_pos hε)
  refine ⟨min (ε / 2) δ, lt_min (half_pos hε) hδ, ?_⟩
  rintro ⟨g, y⟩ hdist
  have hgf : dist g f < ε / 2 :=
    lt_of_le_of_lt (le_max_left _ _) (lt_of_lt_of_le hdist (min_le_left _ _))
  have hyx : dist y x < δ :=
    lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hdist (min_le_right _ _))
  calc dist (g y) (f x) ≤ dist (g y) (f y) + dist (f y) (f x) := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add
        (lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist y) hgf) (hcont hyx)
    _ = ε := add_halves ε

/-- The set of pairs `(f, g)` of mutually inverse continuous self-maps of `K`. -/
def homeoPairs (K : Type*) [TopologicalSpace K] : Set (C(K, K) × C(K, K)) :=
  { fg | fg.1.comp fg.2 = ContinuousMap.id K ∧ fg.2.comp fg.1 = ContinuousMap.id K }

/-- The homeomorphisms of `K`, represented as pairs inside `C(K, K) × C(K, K)`. -/
abbrev HomeoPairs (K : Type*) [TopologicalSpace K] : Type _ :=
  ↥(homeoPairs K)

/-- The pairs of mutually inverse self-maps form a closed subset of `C(K, K) × C(K, K)`. -/
theorem isClosed_homeoPairs {K : Type*} [MetricSpace K] [CompactSpace K] :
    IsClosed (homeoPairs K) := by
  have h1 : IsClosed { fg : C(K, K) × C(K, K) | fg.1.comp fg.2 = ContinuousMap.id K } :=
    isClosed_singleton.preimage continuous_comp_continuousMap
  have h2 : IsClosed { fg : C(K, K) × C(K, K) | fg.2.comp fg.1 = ContinuousMap.id K } :=
    isClosed_singleton.preimage (continuous_comp_continuousMap.comp continuous_swap)
  exact h1.inter h2

/-- Pairs of mutually inverse maps form a group under composition. -/
instance instGroupHomeoPairs {K : Type*} [TopologicalSpace K] : Group (HomeoPairs K) where
  one := ⟨(ContinuousMap.id K, ContinuousMap.id K), by simp [homeoPairs]⟩
  mul a b := ⟨(a.val.1.comp b.val.1, b.val.2.comp a.val.2), by
    refine ⟨?_, ?_⟩
    · ext z
      change a.val.1 (b.val.1 (b.val.2 (a.val.2 z))) = z
      have hb : b.val.1 (b.val.2 (a.val.2 z)) = a.val.2 z :=
        congrArg (fun f : C(K, K) ↦ f (a.val.2 z)) b.property.1
      rw [hb]
      exact congrArg (fun f : C(K, K) ↦ f z) a.property.1
    · ext z
      change b.val.2 (a.val.2 (a.val.1 (b.val.1 z))) = z
      have ha : a.val.2 (a.val.1 (b.val.1 z)) = b.val.1 z :=
        congrArg (fun f : C(K, K) ↦ f (b.val.1 z)) a.property.2
      rw [ha]
      exact congrArg (fun f : C(K, K) ↦ f z) b.property.2⟩
  inv a := ⟨(a.val.2, a.val.1), ⟨a.property.2, a.property.1⟩⟩
  mul_assoc a b c := Subtype.ext (Prod.ext (by ext z; rfl) (by ext z; rfl))
  one_mul a := Subtype.ext (Prod.ext (by ext z; rfl) (by ext z; rfl))
  mul_one a := Subtype.ext (Prod.ext (by ext z; rfl) (by ext z; rfl))
  inv_mul_cancel a := Subtype.ext (Prod.ext a.property.2 a.property.2)

/-- With the sup metric, composition and inversion of pairs are continuous. -/
instance instIsTopologicalGroupHomeoPairs {K : Type*} [MetricSpace K] [CompactSpace K] :
    IsTopologicalGroup (HomeoPairs K) where
  continuous_mul := by
    refine Continuous.subtype_mk ?_ _
    refine Continuous.prodMk ?_ ?_
    · exact continuous_comp_continuousMap.comp
        ((continuous_fst.comp continuous_subtypeVal).comp continuous_fst |>.prodMk
          ((continuous_fst.comp continuous_subtypeVal).comp continuous_snd))
    · exact continuous_comp_continuousMap.comp
        ((continuous_snd.comp continuous_subtypeVal).comp continuous_snd |>.prodMk
          ((continuous_snd.comp continuous_subtypeVal).comp continuous_fst))
  continuous_inv := by
    refine Continuous.subtype_mk ?_ _
    exact (continuous_snd.comp continuous_subtypeVal).prodMk
      (continuous_fst.comp continuous_subtypeVal)

/-- The group of pairs is complete, being closed in a complete space. -/
instance instCompleteSpaceHomeoPairs {K : Type*} [MetricSpace K] [CompactSpace K] :
    CompleteSpace (HomeoPairs K) :=
  isClosed_homeoPairs.completeSpace_coe

/-- The group of pairs is separable, as a subspace of a second-countable space. -/
instance instSeparableSpaceHomeoPairs {K : Type*} [MetricSpace K] [CompactSpace K] :
    SeparableSpace (HomeoPairs K) :=
  inferInstance

/-- Helper: if a separable topological group `G` acts continuously on `Y` and an orbit `G • y₀`
is not covered by countably many nowhere-dense sets in `Y`, then for every open neighborhood `W`
of `1` in `G`, `y₀ ∈ interior (closure ((fun g ↦ act g y₀) '' W))`. -/
theorem effros_mem_interior_closure {G Y : Type*}
    [TopologicalSpace G] [SeparableSpace G] [Group G] [IsTopologicalGroup G]
    [TopologicalSpace Y] (act : G → Y → Y)
    (hact_cont : Continuous (fun p : G × Y ↦ act p.1 p.2))
    (hact_one : ∀ y, act 1 y = y)
    (hact_mul : ∀ g h y, act (g * h) y = act g (act h y))
    {y₀ : Y}
    (hnonmeager : ¬∃ N : ℕ → Set Y,
      (∀ k, interior (closure (N k)) = ∅) ∧ range (fun g ↦ act g y₀) ⊆ ⋃ k, N k)
    {W : Set G} (hWo : IsOpen W) (hW1 : (1 : G) ∈ W) :
    y₀ ∈ interior (closure ((fun g ↦ act g y₀) '' W)) := by
  let hhomeo : ∀ g : G, Y ≃ₜ Y := fun g ↦
    { toFun := act g
      invFun := act g⁻¹
      left_inv := fun y ↦ by rw [← hact_mul, inv_mul_cancel, hact_one]
      right_inv := fun y ↦ by rw [← hact_mul, mul_inv_cancel, hact_one]
      continuous_toFun := hact_cont.comp (continuous_const.prodMk continuous_id)
      continuous_invFun := hact_cont.comp (continuous_const.prodMk continuous_id) }
  have hmul_cont : Continuous (fun p : G × G ↦ p.1⁻¹ * p.2) :=
    (continuous_inv.comp continuous_fst).mul continuous_snd
  have hpre : (fun p : G × G ↦ p.1⁻¹ * p.2) ⁻¹' W ∈ 𝓝 ((1 : G), (1 : G)) :=
    (hWo.preimage hmul_cont).mem_nhds (by simpa using hW1)
  rw [nhds_prod_eq] at hpre
  obtain ⟨V₁, hV₁, V₂, hV₂, hV12⟩ := Filter.mem_prod_iff.1 hpre
  let V : Set G := interior V₁ ∩ interior V₂
  have hVo : IsOpen V := isOpen_interior.inter isOpen_interior
  have hV1 : (1 : G) ∈ V := ⟨mem_interior_iff_mem_nhds.2 hV₁, mem_interior_iff_mem_nhds.2 hV₂⟩
  have hVV : ∀ a ∈ V, ∀ b ∈ V, a⁻¹ * b ∈ W := fun a ha b hb ↦
    hV12 (show (a, b) ∈ V₁ ×ˢ V₂ from ⟨interior_subset ha.1, interior_subset hb.2⟩)
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense G
  have hDne : D.Nonempty := hDd.nonempty_iff.2 ⟨1⟩
  obtain ⟨d, hd_range⟩ := hDc.exists_eq_range hDne
  have hGcov : (⋃ k : ℕ, (fun h ↦ d k * h) '' V) = univ := by
    ext g
    simp only [mem_iUnion, mem_image, mem_univ, iff_true]
    have hopen : IsOpen ((fun x ↦ x⁻¹ * g) ⁻¹' V) :=
      hVo.preimage (continuous_inv.mul continuous_const)
    have hgmem : g ∈ (fun x ↦ x⁻¹ * g) ⁻¹' V := by simpa using hV1
    obtain ⟨x, hxV, hxD⟩ := hDd.inter_open_nonempty _ hopen ⟨g, hgmem⟩
    rw [hd_range] at hxD
    obtain ⟨k, rfl⟩ := hxD
    exact ⟨k, (d k)⁻¹ * g, hxV, by simp⟩
  have hOcov : range (fun g ↦ act g y₀) ⊆
      ⋃ k : ℕ, (hhomeo (d k)) '' ((fun h ↦ act h y₀) '' V) := by
    rintro _ ⟨g, rfl⟩
    obtain ⟨k, v, hv, rfl⟩ := mem_iUnion.1 (hGcov ▸ (mem_univ g))
    exact mem_iUnion.2 ⟨k, act v y₀, ⟨v, hv, rfl⟩, (hact_mul (d k) v y₀).symm⟩
  have hex : ∃ k : ℕ,
      (interior (closure ((hhomeo (d k)) '' ((fun h ↦ act h y₀) '' V)))).Nonempty := by
    by_contra hnone
    push Not at hnone
    exact hnonmeager ⟨fun k ↦ (hhomeo (d k)) '' ((fun h ↦ act h y₀) '' V), hnone, hOcov⟩
  obtain ⟨k, z, hz⟩ := hex
  have hneV : (interior (closure ((fun h ↦ act h y₀) '' V))).Nonempty := by
    rw [← (hhomeo (d k)).image_closure, ← (hhomeo (d k)).image_interior] at hz
    obtain ⟨w, hw, _⟩ := hz
    exact ⟨w, hw⟩
  obtain ⟨u, hu⟩ := hneV
  obtain ⟨w, hwint, ⟨v₀, hv₀, rfl⟩⟩ :=
    mem_closure_iff.1 (interior_subset hu) _ isOpen_interior hu
  have hy₀_mem : y₀ ∈ (hhomeo v₀⁻¹) '' interior (closure ((fun h ↦ act h y₀) '' V)) :=
    ⟨act v₀ y₀, hwint, by
      change act v₀⁻¹ (act v₀ y₀) = y₀
      rw [← hact_mul, inv_mul_cancel, hact_one]⟩
  rw [(hhomeo v₀⁻¹).image_interior, (hhomeo v₀⁻¹).image_closure] at hy₀_mem
  refine interior_mono (closure_mono ?_) hy₀_mem
  rintro _ ⟨_, ⟨v, hv, rfl⟩, rfl⟩
  exact ⟨v₀⁻¹ * v, hVV v₀ hv₀ v hv, hact_mul v₀⁻¹ v y₀⟩

/-- Back-and-forth Effros open mapping theorem for a transitive continuous action of a complete
separable metric group on a Baire metric space. -/
theorem effros_nhds_of_transitive {G Z : Type*}
    [MetricSpace G] [CompleteSpace G] [SeparableSpace G] [Group G] [IsTopologicalGroup G]
    [MetricSpace Z] [BaireSpace Z]
    (act : G → Z → Z)
    (hact_cont : Continuous (fun p : G × Z ↦ act p.1 p.2))
    (hact_one : ∀ z, act 1 z = z)
    (hact_mul : ∀ g h z, act (g * h) z = act g (act h z))
    (htrans : ∀ z w : Z, ∃ g : G, act g z = w)
    (z₀ : Z) {U : Set G} (hUo : IsOpen U) (hU1 : (1 : G) ∈ U) :
    (fun g ↦ act g z₀) '' U ∈ 𝓝 z₀ := by
  have hclaim : ∀ (z : Z) {W : Set G}, IsOpen W → (1 : G) ∈ W →
      z ∈ interior (closure ((fun g ↦ act g z) '' W)) := fun z W hWo hW1 ↦ by
    refine effros_mem_interior_closure act hact_cont hact_one hact_mul ?_ hWo hW1
    rintro ⟨N, hNnd, hNcov⟩
    have hrange : range (fun g ↦ act g z) = univ :=
      eq_univ_iff_forall.2 fun w ↦ htrans z w
    rw [hrange] at hNcov
    have hdense : Dense (⋂ k : ℕ, (closure (N k))ᶜ) :=
      dense_iInter_of_isOpen (fun _ ↦ isClosed_closure.isOpen_compl) fun k ↦ by
        rw [← interior_eq_empty_iff_dense_compl]; exact hNnd k
    obtain ⟨w, hw⟩ := hdense.nonempty_iff.2 ⟨z⟩
    obtain ⟨k, hwk⟩ := mem_iUnion.1 (hNcov (mem_univ w))
    exact (mem_iInter.1 hw k) (subset_closure hwk)
  -- Pick `r > 0` such that `dist q 1 < r` and `dist p 1 < r` imply `q⁻¹ * p ∈ U`.
  have hqp_cont : Continuous (fun pq : G × G ↦ pq.1⁻¹ * pq.2) :=
    (continuous_inv.comp continuous_fst).mul continuous_snd
  obtain ⟨r, hrpos, hrU⟩ := Metric.isOpen_iff.1 (hUo.preimage hqp_cont) ((1 : G), (1 : G))
    (by simpa using hU1)
  have hnbhd : ∀ (g : G) (ε : ℝ), 0 < ε →
      ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧ ∀ h ∈ W, dist (h * g) g < ε := by
    intro g ε hε
    have hcont : Continuous (fun h : G ↦ h * g) := continuous_id.mul continuous_const
    let W : Set G := (fun h : G ↦ h * g) ⁻¹' Metric.ball g ε
    exact ⟨W, Metric.isOpen_ball.preimage hcont, by simp [W, hε], fun h hh ↦ hh⟩
  let W₀ : Set G := Metric.ball (1 : G) (r / 4)
  have hW₀o : IsOpen W₀ := Metric.isOpen_ball
  have hW₀1 : (1 : G) ∈ W₀ := Metric.mem_ball_self (by linarith)
  let N : Set Z := interior (closure ((fun g ↦ act g z₀) '' W₀))
  have hNnhds : N ∈ 𝓝 z₀ := isOpen_interior.mem_nhds (hclaim z₀ hW₀o hW₀1)
  refine Filter.mem_of_superset hNnhds fun y hyN ↦ ?_
  -- Back-and-forth inductive state at stage `n`.
  let State (n : ℕ) : Type _ :=
    { tup : G × G × Set G //
      IsOpen tup.2.2 ∧ (1 : G) ∈ tup.2.2 ∧
      (∀ h ∈ tup.2.2, dist (h * tup.1) tup.1 < (r / 4) * (1 / 2 : ℝ) ^ n) ∧
      act tup.2.1 y ∈ interior (closure ((fun h ↦ act h (act tup.1 z₀)) '' tup.2.2)) }
  have hstep : ∀ n (s : State n), ∃ t : State (n + 1),
      dist t.val.1 s.val.1 < (r / 4) * (1 / 2 : ℝ) ^ n ∧
      dist t.val.2.1 s.val.2.1 < (r / 4) * (1 / 2 : ℝ) ^ n ∧
      dist (act t.val.2.1 y) (act t.val.1 z₀) < (1 / 2 : ℝ) ^ (n + 1) := by
    intro n ⟨⟨p, q, W⟩, hWo, hW1, hWdist, hqmem⟩
    have hεn : (0 : ℝ) < (r / 4) * (1 / 2 : ℝ) ^ n := by positivity
    have hεn1 : (0 : ℝ) < (r / 4) * (1 / 2 : ℝ) ^ (n + 1) := by positivity
    obtain ⟨W', hW'o, hW'1, hW'dist⟩ := hnbhd q ((r / 4) * (1 / 2 : ℝ) ^ n) hεn
    let M : Set Z := interior (closure ((fun h ↦ act h (act q y)) '' W'))
    have hqM : act q y ∈ M := hclaim (act q y) hW'o hW'1
    let O : Set Z := M ∩ interior (closure ((fun h ↦ act h (act p z₀)) '' W))
    have hOo : IsOpen O := isOpen_interior.inter isOpen_interior
    have hqO : act q y ∈ O := ⟨hqM, hqmem⟩
    obtain ⟨_, hmemO, ⟨a, haW, rfl⟩⟩ :=
      mem_closure_iff.1 (interior_subset hqmem) O hOo hqO
    let p' : G := a * p
    have hp'_act : act p' z₀ = act a (act p z₀) := hact_mul a p z₀
    have hp'_M : act p' z₀ ∈ M := hp'_act.symm ▸ hmemO.1
    obtain ⟨W₁, hW₁o, hW₁1, hW₁dist⟩ := hnbhd p' ((r / 4) * (1 / 2 : ℝ) ^ (n + 1)) hεn1
    let M' : Set Z := interior (closure ((fun h ↦ act h (act p' z₀)) '' W₁))
    have hp'_M' : act p' z₀ ∈ M' := hclaim (act p' z₀) hW₁o hW₁1
    let O' : Set Z := M' ∩ M ∩ Metric.ball (act p' z₀) ((1 / 2 : ℝ) ^ (n + 1))
    have hO'o : IsOpen O' := (isOpen_interior.inter isOpen_interior).inter Metric.isOpen_ball
    have hp'_O' : act p' z₀ ∈ O' := ⟨⟨hp'_M', hp'_M⟩, Metric.mem_ball_self (by positivity)⟩
    obtain ⟨_, hmemO', ⟨b, hbW', rfl⟩⟩ :=
      mem_closure_iff.1 (interior_subset hp'_M) O' hO'o hp'_O'
    let q' : G := b * q
    have hq'_act : act q' y = act b (act q y) := hact_mul b q y
    refine ⟨⟨(p', q', W₁), hW₁o, hW₁1, hW₁dist, hq'_act.symm ▸ hmemO'.1.1⟩,
      hWdist a haW, hW'dist b hbW', ?_⟩
    simpa [q', p', hq'_act] using hmemO'.2
  let hs0 : State 0 := ⟨(1, 1, W₀), hW₀o, hW₀1, fun h hh ↦ by
    simpa [W₀, Metric.mem_ball] using hh, by simpa [hact_one] using hyN⟩
  let seq : ∀ n : ℕ, State n := Nat.rec hs0 fun n prev ↦ (hstep n prev).choose
  have hseq_p : ∀ n, dist (seq (n + 1)).val.1 (seq n).val.1 < (r / 4) * (1 / 2 : ℝ) ^ n :=
    fun n ↦ (hstep n (seq n)).choose_spec.1
  have hseq_q : ∀ n,
      dist (seq (n + 1)).val.2.1 (seq n).val.2.1 < (r / 4) * (1 / 2 : ℝ) ^ n :=
    fun n ↦ (hstep n (seq n)).choose_spec.2.1
  have hseq_close : ∀ n,
      dist (act (seq (n + 1)).val.2.1 y) (act (seq (n + 1)).val.1 z₀) <
        (1 / 2 : ℝ) ^ (n + 1) :=
    fun n ↦ (hstep n (seq n)).choose_spec.2.2
  have hp_cauchy : CauchySeq (fun n ↦ (seq n).val.1) :=
    cauchySeq_of_le_geometric (1 / 2) (r / 4) (by norm_num) fun n ↦ by
      rw [dist_comm]; exact le_of_lt (hseq_p n)
  have hq_cauchy : CauchySeq (fun n ↦ (seq n).val.2.1) :=
    cauchySeq_of_le_geometric (1 / 2) (r / 4) (by norm_num) fun n ↦ by
      rw [dist_comm]; exact le_of_lt (hseq_q n)
  obtain ⟨p, hp_lim⟩ := cauchySeq_tendsto_of_complete hp_cauchy
  obtain ⟨q, hq_lim⟩ := cauchySeq_tendsto_of_complete hq_cauchy
  have hp_dist : dist p 1 < r := by
    have hle : dist (seq 0).val.1 p ≤ (r / 4) / (1 - 1 / 2) :=
      dist_le_of_le_geometric_of_tendsto₀ (1 / 2) (r / 4) (by norm_num)
        (fun n ↦ by rw [dist_comm]; exact le_of_lt (hseq_p n)) hp_lim
    have h0 : (seq 0).val.1 = 1 := rfl
    rw [h0, dist_comm] at hle
    have hr2 : (r / 4) / (1 - 1 / 2 : ℝ) = r / 2 := by ring
    linarith
  have hq_dist : dist q 1 < r := by
    have hle : dist (seq 0).val.2.1 q ≤ (r / 4) / (1 - 1 / 2) :=
      dist_le_of_le_geometric_of_tendsto₀ (1 / 2) (r / 4) (by norm_num)
        (fun n ↦ by rw [dist_comm]; exact le_of_lt (hseq_q n)) hq_lim
    have h0 : (seq 0).val.2.1 = 1 := rfl
    rw [h0, dist_comm] at hle
    have hr2 : (r / 4) / (1 - 1 / 2 : ℝ) = r / 2 := by ring
    linarith
  have hqp_mem : q⁻¹ * p ∈ U := hrU (show (q, p) ∈ Metric.ball ((1 : G), (1 : G)) r by
    rw [Metric.mem_ball, Prod.dist_eq]
    exact max_lt hq_dist hp_dist)
  have hp_act : Tendsto (fun n ↦ act (seq (n + 1)).val.1 z₀) atTop (𝓝 (act p z₀)) :=
    (hact_cont.comp (continuous_id.prodMk continuous_const)).continuousAt.tendsto.comp
      (hp_lim.comp (tendsto_add_atTop_nat 1))
  have hq_act : Tendsto (fun n ↦ act (seq (n + 1)).val.2.1 y) atTop (𝓝 (act q y)) :=
    (hact_cont.comp (continuous_id.prodMk continuous_const)).continuousAt.tendsto.comp
      (hq_lim.comp (tendsto_add_atTop_nat 1))
  have hdist_lim : Tendsto
      (fun n ↦ dist (act (seq (n + 1)).val.2.1 y) (act (seq (n + 1)).val.1 z₀))
      atTop (𝓝 (dist (act q y) (act p z₀))) := hq_act.dist hp_act
  have hdist_zero : Tendsto
      (fun n ↦ dist (act (seq (n + 1)).val.2.1 y) (act (seq (n + 1)).val.1 z₀))
      atTop (𝓝 0) :=
    squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ le_of_lt (hseq_close n))
      ((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp
        (tendsto_add_atTop_nat 1))
  have heq : act q y = act p z₀ := dist_eq_zero.1 (tendsto_nhds_unique hdist_lim hdist_zero)
  refine ⟨q⁻¹ * p, hqp_mem, ?_⟩
  change act (q⁻¹ * p) z₀ = y
  rw [hact_mul, ← heq, ← hact_mul, inv_mul_cancel, hact_one]

section Pointwise

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- The homeomorphism of `X` represented by a pair in `homeoPairs X`. -/
def HomeoPairs.toHomeomorph (g : HomeoPairs X) : X ≃ₜ X where
  toFun := g.val.1
  invFun := g.val.2
  left_inv z := congrArg (fun f : C(X, X) ↦ f z) g.property.2
  right_inv z := congrArg (fun f : C(X, X) ↦ f z) g.property.1
  continuous_toFun := g.val.1.continuous
  continuous_invFun := g.val.2.continuous

/-- A homeomorphism of `X` as a pair in `homeoPairs X`. -/
def HomeoPairs.ofHomeomorph (h : X ≃ₜ X) : HomeoPairs X :=
  ⟨(⟨h, h.continuous⟩, ⟨h.symm, h.symm.continuous⟩), by
    refine ⟨?_, ?_⟩ <;> ext z <;> simp⟩

/-- The evaluation action of `homeoPairs X` on `X` is jointly continuous. -/
theorem continuous_homeoPairs_act :
    Continuous (fun p : HomeoPairs X × X ↦ p.1.val.1 p.2) :=
  continuous_eval_compact.comp
    (((continuous_fst.comp continuous_subtypeVal).comp continuous_fst).prodMk continuous_snd)

/-- **Effros theorem** (pointwise form) for a compact metric space with a transitive
homeomorphism group: homeomorphisms close to the identity move a given point `a` onto every point
of some neighbourhood of `a`. -/
theorem effros_pointwise
    (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) (a : X) {η : ℝ} (hη : 0 < η) :
    ∃ δ > 0, ∀ b, dist b a < δ → ∃ h : X ≃ₜ X, h a = b ∧ ∀ z, dist (h z) z < η := by
  have hnhds := effros_nhds_of_transitive (G := HomeoPairs X) (Z := X)
    (fun g z ↦ g.val.1 z) continuous_homeoPairs_act (fun _ ↦ rfl) (fun _ _ _ ↦ rfl)
    (fun z w ↦ by
      obtain ⟨h, hh⟩ := hX z w
      exact ⟨HomeoPairs.ofHomeomorph h, hh⟩)
    a (U := Metric.ball 1 η) Metric.isOpen_ball (Metric.mem_ball_self hη)
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hnhds
  refine ⟨δ, hδ, fun b hb ↦ ?_⟩
  obtain ⟨g, hg, hgb⟩ := hball (Metric.mem_ball.2 hb)
  refine ⟨g.toHomeomorph, hgb, fun z ↦ ?_⟩
  have h1 : dist g.val.1 (ContinuousMap.id X) < η := by
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq] at hg
    exact lt_of_le_of_lt (le_max_left _ _) hg
  exact lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist (f := g.val.1)
    (g := ContinuousMap.id X) z) h1

end Pointwise

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected
