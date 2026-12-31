/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Resolved.IsometryGroup
import TopologyByExample.OpenProblems.Resolved.CpProjectiveProjection
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.SparseTwin053

/-!
# A pointwise function space carrying a complete group structure

If `C_p(X)` is homeomorphic to a Raĭkov complete group `G`, then `X` is discrete
(Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open Problem 3.6.4).

`G` is embedded densely in `ℝ^X`. By the countable chain condition, each coordinate of a product
or an inverse depends continuously on countably many coordinates of the factors. So for a set `S`
of coordinates closed under this dependence, the projection of `G` to `ℝ^S` is a topological
group, with a Raĭkov completion. The bonding maps of these completions are nearly open, which by
a Banach–Schauder argument makes them surjective from completions indexed by countable sets, and
two points agreeing on the overlap can be amalgamated. Zorn's lemma then shows that every point
of a countably indexed completion lifts to `G`. Hence the countable projections of `G` are
completely metrizable, so they are dense `G_δ` additive subgroups of `ℝ^S`, hence everything.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Resolved
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0854

/-! ### Dependence on countably many coordinates -/

theorem exists_saturated {I : Type} {O : Set (I → ℝ)} (hO : IsOpen O) :
    ∃ B : Set I, B.Countable ∧
      ∀ a b : I → ℝ, a ∈ closure O → (∀ i ∈ B, a i = b i) → b ∈ closure O := by
  classical
  let P : Set (Set (I → ℝ)) := {V | IsOpen V ∧ V.Nonempty ∧ V ⊆ O ∧
    ∃ s : Finset I, ∀ a b : I → ℝ, (∀ i ∈ s, a i = b i) → a ∈ V → b ∈ V}
  obtain ⟨M, hM⟩ := zorn_subset {M : Set (Set (I → ℝ)) | M ⊆ P ∧ M.PairwiseDisjoint id}
    fun c hc hchain ↦ ⟨⋃₀ c, ⟨sUnion_subset fun m hm ↦ (hc hm).1,
      (pairwiseDisjoint_sUnion hchain.directedOn).2 fun m hm ↦ (hc hm).2⟩,
      fun m hm ↦ subset_sUnion_of_mem hm⟩
  obtain ⟨hMP, hMd⟩ := hM.prop
  have hMc : M.Countable := ccc_pi_of_separable (Y := fun _ : I ↦ ℝ) M
    (fun U hU ↦ ⟨(hMP hU).1, (hMP hU).2.1⟩) hMd
  have := hMc.to_subtype
  choose s hs using fun V : M ↦ (hMP V.property).2.2.2
  let B : Set I := ⋃ V : M, (s V : Set I)
  have hW : closure O = closure (⋃₀ M) := by
    refine (closure_minimal (fun x hx ↦ ?_) isClosed_closure).antisymm
      (closure_mono (sUnion_subset fun V hV ↦ (hMP hV).2.2.1))
    by_contra h
    obtain ⟨t, u, hu, htu⟩ := isOpen_pi_iff.1 (hO.inter isClosed_closure.isOpen_compl) x ⟨hx, h⟩
    let V : Set (I → ℝ) := (t : Set I).pi u
    have hxV : x ∈ V := fun i hi ↦ (hu i hi).2
    have hVP : V ∈ P := by
      refine ⟨isOpen_set_pi t.finite_toSet fun i hi ↦ (hu i hi).1, ⟨x, hxV⟩,
        fun y hy ↦ (htu hy).1, t, fun a b hab ha i hi ↦ ?_⟩
      rw [← hab i hi]
      exact ha i hi
    have hins : insert V M ∈ {M : Set (Set (I → ℝ)) | M ⊆ P ∧ M.PairwiseDisjoint id} := by
      refine ⟨insert_subset hVP hMP, hMd.insert fun W hW _ ↦ ?_⟩
      exact disjoint_left.2 fun y hyV hyW ↦ (htu hyV).2 (subset_closure ⟨W, hW, hyW⟩)
    have hVM : V ∈ M := hM.le_of_ge hins (subset_insert _ _) (mem_insert _ _)
    exact h (subset_closure ⟨V, hVM, hxV⟩)
  refine ⟨B, countable_iUnion fun V ↦ (s V).countable_toSet, fun a b ha hab ↦ ?_⟩
  rw [hW] at ha ⊢
  refine mem_closure_iff.2 fun N hN hbN ↦ ?_
  obtain ⟨t, u, hu, htu⟩ := isOpen_pi_iff.1 hN b hbN
  have hopen : IsOpen ((t.filter (· ∈ B) : Set I).pi u) :=
    isOpen_set_pi (Finset.finite_toSet _) fun i hi ↦
      (hu i (Finset.mem_filter.1 (Finset.mem_coe.1 hi)).1).1
  have haN : a ∈ (t.filter (· ∈ B) : Set I).pi u := fun i hi ↦ by
    obtain ⟨hit, hiB⟩ := Finset.mem_filter.1 (Finset.mem_coe.1 hi)
    rw [hab i hiB]
    exact (hu i hit).2
  obtain ⟨y, hy, V, hV, hyV⟩ := mem_closure_iff.1 ha _ hopen haN
  let z : I → ℝ := fun i ↦ if i ∈ B then y i else b i
  refine ⟨z, htu fun i hi ↦ ?_, V, hV, ?_⟩
  · by_cases hiB : i ∈ B
    · simp only [z, ite_eq_left hiB]
      exact hy i (Finset.mem_coe.2 (Finset.mem_filter.2 ⟨hi, hiB⟩))
    · simp only [z, ite_eq_right hiB]
      exact (hu i hi).2
  · refine hs ⟨V, hV⟩ y z (fun i hi ↦ ?_) hyV
    have hiB : i ∈ B := mem_iUnion.2 ⟨⟨V, hV⟩, hi⟩
    simp only [z, ite_eq_left hiB]

theorem factor {S I : Type} [TopologicalSpace S] {c : S → I → ℝ} (hc : IsInducing c)
    (hd : DenseRange c) {f : S → ℝ} (hf : Continuous f) :
    ∃ B : Set I, B.Countable ∧ ∀ s, ∀ J ∈ 𝓝 (f s), ∃ t : Finset I, ↑t ⊆ B ∧
      ∃ u : I → Set ℝ, (∀ i ∈ t, IsOpen (u i)) ∧ (∀ i ∈ t, c s i ∈ u i) ∧
        ∀ s', (∀ i ∈ t, c s' i ∈ u i) → f s' ∈ J := by
  classical
  have hO (q : ℚ × ℚ) : ∃ O : Set (I → ℝ), IsOpen O ∧ c ⁻¹' O = f ⁻¹' Ioo (q.1 : ℝ) q.2 :=
    hc.isOpen_iff.1 (isOpen_Ioo.preimage hf)
  choose O hOo hOc using hO
  choose B hBc hB using fun q ↦ exists_saturated (hOo q)
  refine ⟨⋃ q, B q, countable_iUnion hBc, fun s J hJ ↦ ?_⟩
  obtain ⟨ε, hε, hεJ⟩ := Metric.mem_nhds_iff.1 hJ
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show f s - ε / 2 < f s by linarith)
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show f s < f s + ε / 2 by linarith)
  have hsO : c s ∈ O (q, r) := by
    change s ∈ c ⁻¹' O (q, r)
    rw [hOc]
    exact ⟨hq2, hr1⟩
  obtain ⟨t, u, hu, htu⟩ := isOpen_pi_iff.1 (hOo (q, r)) (c s) hsO
  refine ⟨t.filter (· ∈ B (q, r)), fun i hi ↦ ?_, u,
    fun i hi ↦ (hu i (Finset.mem_filter.1 hi).1).1,
    fun i hi ↦ (hu i (Finset.mem_filter.1 hi).1).2, fun s' hs' ↦ hεJ ?_⟩
  · exact mem_iUnion.2 ⟨(q, r), (Finset.mem_filter.1 (Finset.mem_coe.1 hi)).2⟩
  have h1 : c s' ∈ closure (O (q, r)) := by
    let b : I → ℝ := fun i ↦ if i ∈ B (q, r) then c s' i else c s i
    have hb : b ∈ O (q, r) := by
      refine htu fun i hi ↦ ?_
      by_cases hiB : i ∈ B (q, r)
      · simp only [b, ite_eq_left hiB]
        exact hs' i (Finset.mem_filter.2 ⟨hi, hiB⟩)
      · simp only [b, ite_eq_right hiB]
        exact (hu i hi).2
    exact hB (q, r) b (c s') (subset_closure hb) fun i hi ↦ by simp only [b, ite_eq_left hi]
  have h2 : s' ∈ closure (f ⁻¹' Ioo (q : ℝ) r) := by
    rw [← hOc (q, r), hc.closure_eq_preimage_closure_image, mem_preimage,
      image_preimage_eq_inter_range]
    exact closure_minimal (hd.open_subset_closure_inter (hOo _)) isClosed_closure h1
  have h3 := hf.closure_preimage_subset _ h2
  rw [mem_preimage, closure_Ioo (by exact_mod_cast (hq2.trans hr1).ne)] at h3
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  constructor <;> linarith [h3.1, h3.2]

/-! ### Cauchy filters and completions -/

/-- A filter is Cauchy, along `a`, for the two-sided uniformity of a group. -/
def IsCau {Q α : Type} [Group Q] [TopologicalSpace Q] (l : Filter α) (a : α → Q) : Prop :=
  Tendsto (fun p : α × α ↦ (a p.1)⁻¹ * a p.2) (l ×ˢ l) (𝓝 1) ∧
    Tendsto (fun p : α × α ↦ a p.1 * (a p.2)⁻¹) (l ×ˢ l) (𝓝 1)

theorem IsCau.map {Q R α : Type} [Group Q] [TopologicalSpace Q] [Group R]
    [TopologicalSpace R] {l : Filter α} {a : α → Q} (h : IsCau l a) (φ : Q →* R)
    (hφ : Continuous φ) : IsCau l (fun x ↦ φ (a x)) := by
  have h1 : Tendsto φ (𝓝 1) (𝓝 1) := by simpa only [map_one] using hφ.tendsto 1
  exact ⟨(h1.comp h.1).congr fun p ↦ by simp, (h1.comp h.2).congr fun p ↦ by simp⟩

theorem IsCau.of_map {Q R α : Type} [Group Q] [TopologicalSpace Q] [Group R]
    [TopologicalSpace R] {l : Filter α} {a : α → Q} (φ : Q →* R) (hφ : IsInducing φ)
    (h : IsCau l (fun x ↦ φ (a x))) : IsCau l a := by
  constructor
  · rw [hφ.tendsto_nhds_iff, map_one]
    exact h.1.congr fun p ↦ by simp
  · rw [hφ.tendsto_nhds_iff, map_one]
    exact h.2.congr fun p ↦ by simp

theorem isCau_of_tendsto {Q α : Type} [Group Q] [TopologicalSpace Q]
    [IsTopologicalGroup Q] {l : Filter α} {a : α → Q} {q : Q} (h : Tendsto a l (𝓝 q)) :
    IsCau l a := by
  have h1 := h.comp (tendsto_fst (f := l) (g := l))
  have h2 := h.comp (tendsto_snd (f := l) (g := l))
  constructor
  · have := h1.inv.mul h2
    rwa [inv_mul_cancel] at this
  · have := h1.mul h2.inv
    rwa [mul_inv_cancel] at this

attribute [local instance] IsometryGroup.pointwise IsometryGroup.isTopologicalGroup
  IsometryGroup.t2Space

theorem eval_limits {E α : Type} [MetricSpace E] [CompleteSpace E] {l : Filter α} [l.NeBot]
    (a : α → E ≃ᵢ E)
    (ha : Tendsto (fun p : α × α ↦ (a p.1)⁻¹ * a p.2) (l ×ˢ l) (𝓝 1)) (x : E) :
    ∃ y, Tendsto (fun g ↦ a g x) l (𝓝 y) := by
  rw [← cauchy_map_iff_exists_tendsto, cauchy_map_iff',
    tendsto_uniformity_iff_dist_tendsto_zero]
  have h := ((IsometryGroup.continuous_eval x).tendsto 1).comp ha
  have hd := tendsto_const_nhds (x := x) |>.dist h
  change Tendsto _ _ (𝓝 (dist x x)) at hd
  rw [dist_self] at hd
  refine hd.congr fun p ↦ ?_
  change dist x ((a p.1).symm (a p.2 x)) = dist (a p.1 x) (a p.2 x)
  rw [← (a p.1).dist_eq x ((a p.1).symm _), IsometryEquiv.apply_symm_apply]

theorem conv_isometry {E α : Type} [MetricSpace E] [CompleteSpace E] {l : Filter α}
    [l.NeBot] {a : α → E ≃ᵢ E} (h : IsCau l a) : ∃ g, Tendsto a l (𝓝 g) := by
  choose u hu using eval_limits a h.1
  have hinv : Tendsto (fun p : α × α ↦ ((a p.1)⁻¹)⁻¹ * (a p.2)⁻¹) (l ×ˢ l) (𝓝 1) :=
    h.2.congr fun p ↦ by rw [inv_inv]
  choose v hv using eval_limits (fun x ↦ (a x)⁻¹) hinv
  have hp : Tendsto (fun x ↦ IsometryGroup.pair (a x)) l (𝓝 (u, v)) :=
    (tendsto_pi_nhds.mpr hu).prodMk_nhds (tendsto_pi_nhds.mpr hv)
  have hpair := IsometryGroup.isClosedEmbedding_pair (E := E)
  obtain ⟨g, hg⟩ := hpair.isClosed_range.mem_of_tendsto hp
    (Eventually.of_forall fun _ ↦ mem_range_self _)
  rw [← hg] at hp
  exact ⟨g, hpair.isEmbedding.tendsto_nhds_iff.mpr hp⟩

theorem completeSpace_luc {Q : Type} [Group Q] [TopologicalSpace Q] :
    CompleteSpace (IsometryGroup.luc Q) :=
  (IsometryGroup.isClosed_luc Q).completeSpace_coe

attribute [local instance] completeSpace_luc

theorem raikov_conv {R α : Type} [Group R] [TopologicalSpace R]
    (hR : IsRaikovCompleteGroup R) {l : Filter α} [l.NeBot] {a : α → R} (h : IsCau l a) :
    ∃ r, Tendsto a l (𝓝 r) := by
  have := hR.1
  have := hR.2.1
  have hemb := IsometryGroup.isEmbedding_hom (R := R)
  obtain ⟨g, hg⟩ := conv_isometry (h.map IsometryGroup.hom hemb.continuous)
  have hcl := hR.2.2 _ IsometryGroup.hom IsometryGroup.isTopologicalGroup IsometryGroup.t2Space
    hemb
  obtain ⟨r, rfl⟩ := hcl.mem_of_tendsto hg (Eventually.of_forall fun _ ↦ mem_range_self _)
  exact ⟨r, hemb.tendsto_nhds_iff.2 hg⟩

/-- The Raĭkov completion, as a closed subgroup of an isometry group. -/
abbrev Compl (Q : Type) [Group Q] [TopologicalSpace Q] [IsTopologicalGroup Q] : Type :=
  (IsometryGroup.hom (R := Q)).range.topologicalClosure

/-- The inclusion of a group in its completion. -/
noncomputable def incl {Q : Type} [Group Q] [TopologicalSpace Q] [IsTopologicalGroup Q] :
    Q →* Compl Q :=
  (IsometryGroup.hom (R := Q)).codRestrict _ fun q ↦
    Subgroup.le_topologicalClosure _ ⟨q, rfl⟩

theorem isEmbedding_incl {Q : Type} [Group Q] [TopologicalSpace Q] [IsTopologicalGroup Q]
    [T2Space Q] : IsEmbedding (incl (Q := Q)) :=
  IsometryGroup.isEmbedding_hom.codRestrict _ _

theorem dense_incl {Q : Type} [Group Q] [TopologicalSpace Q] [IsTopologicalGroup Q] :
    DenseRange (incl (Q := Q)) := by
  refine Subtype.dense_iff.2 fun x hx ↦ ?_
  refine closure_mono (s := range (IsometryGroup.hom (R := Q))) ?_ hx
  rintro _ ⟨q, rfl⟩
  exact ⟨incl q, ⟨q, rfl⟩, rfl⟩

theorem isDenseInducing_incl {Q : Type} [Group Q] [TopologicalSpace Q]
    [IsTopologicalGroup Q] [T2Space Q] : IsDenseInducing (incl (Q := Q)) :=
  ⟨isEmbedding_incl.isInducing, dense_incl⟩

theorem compl_conv {Q α : Type} [Group Q] [TopologicalSpace Q] [IsTopologicalGroup Q]
    {l : Filter α} [l.NeBot] {a : α → Compl Q} (h : IsCau l a) : ∃ p, Tendsto a l (𝓝 p) := by
  obtain ⟨g, hg⟩ := conv_isometry
    (h.map (IsometryGroup.hom (R := Q)).range.topologicalClosure.subtype continuous_subtypeVal)
  have hmem : g ∈ (IsometryGroup.hom (R := Q)).range.topologicalClosure :=
    (Subgroup.isClosed_topologicalClosure _).mem_of_tendsto hg
      (Eventually.of_forall fun x ↦ (a x).property)
  exact ⟨⟨g, hmem⟩, tendsto_subtype_rng.2 hg⟩

theorem isCompletelyMetrizable_compl {Q : Type} [Group Q] [TopologicalSpace Q]
    [IsTopologicalGroup Q] [T2Space Q] [(𝓝 (1 : Q)).IsCountablyGenerated] :
    IsCompletelyMetrizableSpace (Compl Q) := by
  have hcg : (𝓝 (1 : Compl Q)).IsCountablyGenerated := by
    obtain ⟨U, hU⟩ := (𝓝 (1 : Q)).exists_antitone_basis
    have hbasis : (𝓝 (1 : Compl Q)).HasBasis (fun _ : ℕ ↦ True)
        (fun n ↦ closure (incl '' U n)) := by
      refine ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset ?_ hn⟩⟩
      · obtain ⟨W', hW', hcl, hsub⟩ := exists_mem_nhds_isClosed_subset hW
        have h1 : incl ⁻¹' W' ∈ 𝓝 (1 : Q) :=
          (isEmbedding_incl (Q := Q)).continuous.continuousAt (by rwa [map_one])
        obtain ⟨n, -, hn⟩ := hU.toHasBasis.mem_iff.1 h1
        have h2 : closure (incl '' U n) ⊆ W' := closure_minimal (image_subset_iff.2 hn) hcl
        exact ⟨n, trivial, h2.trans hsub⟩
      · have := isDenseInducing_incl.closure_image_mem_nhds
          (hU.toHasBasis.mem_of_mem (i := n) trivial)
        rwa [map_one] at this
    exact hbasis.isCountablyGenerated
  let u : UniformSpace (Compl Q) := (IsTopologicalGroup.rightUniformSpace (Compl Q) ⊓
    IsTopologicalGroup.leftUniformSpace (Compl Q)).replaceTopology (by
      exact (@inf_idem (TopologicalSpace (Compl Q)) _ inferInstance).symm)
  have hu : uniformity (Compl Q) =
      comap (fun p : Compl Q × Compl Q ↦ p.2 * p.1⁻¹) (𝓝 1) ⊓
        comap (fun p : Compl Q × Compl Q ↦ p.1⁻¹ * p.2) (𝓝 1) := rfl
  have : (uniformity (Compl Q)).IsCountablyGenerated := by
    rw [hu]
    infer_instance
  have : CompleteSpace (Compl Q) := by
    refine UniformSpace.complete_of_cauchySeq_tendsto fun a ha ↦ ?_
    have h1 : Tendsto (Prod.map a a) (atTop ×ˢ atTop) (uniformity (Compl Q)) := by
      rw [prod_atTop_atTop_eq]
      exact cauchySeq_iff_tendsto.1 ha
    rw [hu, tendsto_inf, tendsto_comap_iff, tendsto_comap_iff] at h1
    refine compl_conv ⟨h1.2, ?_⟩
    have := h1.1.inv
    rw [inv_one] at this
    exact this.congr fun p ↦ by simp
  exact IsCompletelyMetrizableSpace.of_completeSpace_metrizable

theorem exists_ext {Q R : Type} [Group Q] [TopologicalSpace Q] [IsTopologicalGroup Q]
    [T2Space Q] [Group R] [TopologicalSpace R] [IsTopologicalGroup R] [T2Space R]
    (ρ : Q →* R) (hρ : Continuous ρ) :
    ∃ ψ : Compl Q →* Compl R, Continuous ψ ∧ ∀ q, ψ (incl q) = incl (ρ q) := by
  have hi := isDenseInducing_incl (Q := Q)
  let f : Q → Compl R := fun q ↦ incl (ρ q)
  have hf : Continuous f := (isEmbedding_incl (Q := R)).continuous.comp hρ
  have hcont : Continuous (hi.extend f) := by
    refine hi.continuous_extend fun p ↦ ?_
    have : (comap incl (𝓝 p)).NeBot := hi.comap_nhds_neBot p
    have h1 : IsCau (comap incl (𝓝 p)) (fun q : Q ↦ q) :=
      IsCau.of_map incl (isEmbedding_incl (Q := Q)).isInducing
        (isCau_of_tendsto (q := p) tendsto_comap)
    exact compl_conv ((h1.map ρ hρ).map incl (isEmbedding_incl (Q := R)).continuous)
  have he (q : Q) : hi.extend f (incl q) = f q := hi.extend_eq hf q
  have hmul (x y : Compl Q) : hi.extend f (x * y) = hi.extend f x * hi.extend f y := by
    refine dense_incl.induction_on₂ (p := fun x y ↦ hi.extend f (x * y) =
      hi.extend f x * hi.extend f y) ?_ (fun a b ↦ ?_) x y
    · exact isClosed_eq (hcont.comp continuous_mul)
        ((hcont.comp continuous_fst).mul (hcont.comp continuous_snd))
    · rw [← map_mul, he, he, he]
      simp only [f, map_mul]
  exact ⟨MonoidHom.mk' _ hmul, hcont, he⟩

/-! ### Nearly open homomorphisms -/

theorem mem_interior_of_nearly {H K : Type} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [Group K] [TopologicalSpace K] [IsTopologicalGroup K] (ψ : H →* K)
    (hψ : ∀ U ∈ 𝓝 (1 : H), closure (ψ '' U) ∈ 𝓝 1) {P : Set H} (hP : IsOpen P) {x : H}
    (hx : x ∈ P) : ψ x ∈ interior (closure (ψ '' P)) := by
  have h1 : (x * ·) ⁻¹' P ∈ 𝓝 (1 : H) :=
    (hP.preimage (continuous_const_mul x)).mem_nhds (by simpa using hx)
  have h2 := hψ _ h1
  rw [mem_interior_iff_mem_nhds]
  have h3 : (fun y ↦ (ψ x)⁻¹ * y) ⁻¹' closure (ψ '' ((x * ·) ⁻¹' P)) ∈ 𝓝 (ψ x) :=
    (continuous_const_mul _).continuousAt (by rwa [inv_mul_cancel])
  refine mem_of_superset h3 fun y hy ↦ ?_
  have h4 : MapsTo (fun z ↦ ψ x * z) (ψ '' ((x * ·) ⁻¹' P)) (ψ '' P) := by
    rintro _ ⟨w, hw, rfl⟩
    exact ⟨x * w, hw, map_mul _ _ _⟩
  have h5 := h4.closure (continuous_const_mul _) hy
  exact mul_inv_cancel_left (ψ x) y ▸ h5

/-- A nearly open homomorphism with dense range from a completely metrizable group is onto. -/
theorem surjective_of_nearly {H K : Type} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [IsCompletelyMetrizableSpace H] [Group K] [TopologicalSpace K]
    [IsTopologicalGroup K] [T2Space K] (ψ : H →* K) (hc : Continuous ψ) (hd : DenseRange ψ)
    (hψ : ∀ U ∈ 𝓝 (1 : H), closure (ψ '' U) ∈ 𝓝 1) : Surjective ψ := by
  intro h
  let := upgradeIsCompletelyMetrizable H
  let O (P : Set H) : Set K := interior (closure (ψ '' P))
  have small (P : Set H) (hP : IsOpen P) (x : H) (hx : x ∈ P) (n : ℕ) :
      ∃ P' : Set H, IsOpen P' ∧ x ∈ P' ∧ closure P' ⊆ P ∧
        ∀ a ∈ P', ∀ b ∈ P', dist a b ≤ (1 / 2) ^ n := by
    obtain ⟨r, hr, hrP⟩ := Metric.isOpen_iff.1 hP x hx
    have hm : 0 < min (r / 2) ((1 / 2) ^ n / 2) := lt_min (by positivity) (by positivity)
    refine ⟨Metric.ball x (min (r / 2) ((1 / 2) ^ n / 2)), Metric.isOpen_ball,
      Metric.mem_ball_self hm, ?_, fun a ha b hb ↦ ?_⟩
    · refine Metric.closure_ball_subset_closedBall.trans
        ((Metric.closedBall_subset_ball ?_).trans hrP)
      exact (min_le_left _ _).trans_lt (half_lt_self hr)
    · have h1 := (Metric.mem_ball.1 ha).trans_le (min_le_right _ _)
      have h2 := (Metric.mem_ball.1 hb).trans_le (min_le_right _ _)
      linarith [dist_triangle_right a b x]
  have meet (P : Set H) (N : Set K) (hN : IsOpen N) (hne : (N ∩ O P).Nonempty) :
      ∃ x ∈ P, ψ x ∈ N ∩ O P := by
    obtain ⟨z, hz⟩ := hne
    obtain ⟨_, h1, x, hx, rfl⟩ := mem_closure_iff.1 (interior_subset hz.2) _
      (hN.inter isOpen_interior) hz
    exact ⟨x, hx, h1⟩
  let Good (p : Set H × Set H) : Prop :=
    IsOpen p.1 ∧ IsOpen p.2 ∧ ∃ z ∈ O p.1, h⁻¹ * z ∈ O p.2
  have step (n : ℕ) (p : {p // Good p}) : ∃ q : {p // Good p},
      closure q.val.1 ⊆ p.val.1 ∧ closure q.val.2 ⊆ p.val.2 ∧
      (∀ a ∈ q.val.1, ∀ b ∈ q.val.1, dist a b ≤ (1 / 2) ^ n) ∧
      (∀ a ∈ q.val.2, ∀ b ∈ q.val.2, dist a b ≤ (1 / 2) ^ n) := by
    obtain ⟨⟨P, Q⟩, hP, hQ, z, hzP, hzQ⟩ := p
    have hNQ : IsOpen ((h⁻¹ * ·) ⁻¹' O Q) := isOpen_interior.preimage (continuous_const_mul _)
    obtain ⟨x, hxP, hxQ, -⟩ := meet P _ hNQ ⟨z, hzQ, hzP⟩
    obtain ⟨P', hP', hxP', hPc, hPd⟩ := small P hP x hxP n
    have hx' : ψ x ∈ O P' := mem_interior_of_nearly ψ hψ hP' hxP'
    have hNP : IsOpen ((h * ·) ⁻¹' O P') := isOpen_interior.preimage (continuous_const_mul _)
    obtain ⟨y, hyQ, hyP, -⟩ := meet Q _ hNP ⟨h⁻¹ * ψ x, by
      change h * (h⁻¹ * ψ x) ∈ O P'
      rwa [mul_inv_cancel_left], hxQ⟩
    obtain ⟨Q', hQ', hyQ', hQc, hQd⟩ := small Q hQ y hyQ n
    refine ⟨⟨(P', Q'), hP', hQ', h * ψ y, hyP, ?_⟩, hPc, hQc, hPd, hQd⟩
    rw [inv_mul_cancel_left]
    exact mem_interior_of_nearly ψ hψ hQ' hyQ'
  have h0 : Good (univ, univ) := by
    have hu : O univ = univ := by
      simp only [O, image_univ, hd.closure_range, interior_univ]
    exact ⟨isOpen_univ, isOpen_univ, 1, by rw [hu]; trivial, by rw [hu]; trivial⟩
  choose next hn1 hn2 hn3 hn4 using step
  let s : ℕ → {p // Good p} := fun n ↦ Nat.rec ⟨_, h0⟩ (fun k p ↦ next k p) n
  have key (A : ℕ → Set H) (hA : ∀ n, closure (A (n + 1)) ⊆ A n)
      (hAd : ∀ n, ∀ a ∈ A (n + 1), ∀ b ∈ A (n + 1), dist a b ≤ (1 / 2) ^ n)
      (w : ℕ → K) (hw : ∀ n, w n ∈ closure (ψ '' A n)) :
      ∃ x, Tendsto w atTop (𝓝 (ψ x)) := by
    have hne (n : ℕ) : (A n).Nonempty :=
      (closure_nonempty_iff.1 ⟨_, hw n⟩).of_image
    choose x hx using hne
    have hmono : Antitone A := antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hA n)
    have hcau : CauchySeq x := by
      refine Metric.cauchySeq_iff'.2 fun ε hε ↦ ?_
      obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
      exact ⟨N + 1, fun m hm ↦ (hAd N _ (hmono hm (hx m)) _ (hx _)).trans_lt hN⟩
    obtain ⟨a, ha⟩ := cauchySeq_tendsto_of_complete hcau
    have haA (n : ℕ) : a ∈ A n := by
      refine hA n (mem_closure_of_tendsto ha ?_)
      filter_upwards [eventually_ge_atTop (n + 1)] with m hm
      exact hmono hm (hx m)
    refine ⟨a, (closed_nhds_basis (ψ a)).tendsto_right_iff.2 fun W hW ↦ ?_⟩
    obtain ⟨ε, hε, hεW⟩ := Metric.mem_nhds_iff.1 (hc.continuousAt.preimage_mem_nhds hW.1)
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
    filter_upwards [eventually_ge_atTop (N + 1)] with m hm
    refine closure_minimal (image_subset_iff.2 fun b hb ↦ hεW ?_) hW.2 (hw m)
    exact Metric.mem_ball.2 ((hAd N _ (hmono hm hb) _ (haA _)).trans_lt hN)
  choose w hw1 hw2 using fun n ↦ (s n).property.2.2
  obtain ⟨x, hx⟩ := key (fun n ↦ (s n).val.1) (fun n ↦ hn1 n (s n)) (fun n ↦ hn3 n (s n)) w
    fun n ↦ interior_subset (hw1 n)
  obtain ⟨y, hy⟩ := key (fun n ↦ (s n).val.2) (fun n ↦ hn2 n (s n)) (fun n ↦ hn4 n (s n))
    (fun n ↦ h⁻¹ * w n) fun n ↦ interior_subset (hw2 n)
  have he : h⁻¹ * ψ x = ψ y := tendsto_nhds_unique (hx.const_mul _) hy
  refine ⟨x * y⁻¹, ?_⟩
  rw [map_mul, map_inv, ← he, mul_inv_rev, inv_inv, mul_inv_cancel_left]

/-! ### The coordinate system -/

/-- A group densely embedded in a real power, with countable dependence sets for the operations. -/
structure Sys (X G : Type) [Group G] [TopologicalSpace G] where
  /-- The coordinates of an element. -/
  c : G → X → ℝ
  ind : IsInducing c
  dense : DenseRange c
  /-- The coordinates on which a given coordinate of the operations depends. -/
  dep : X → Set X
  dep_countable : ∀ x, (dep x).Countable
  mul : ∀ (x : X) {α : Type} (l : Filter α) (a b : α → G) (g h : G),
    (∀ y ∈ dep x, Tendsto (fun z ↦ c (a z) y) l (𝓝 (c g y))) →
    (∀ y ∈ dep x, Tendsto (fun z ↦ c (b z) y) l (𝓝 (c h y))) →
    Tendsto (fun z ↦ c (a z * b z) x) l (𝓝 (c (g * h) x))
  inv : ∀ (x : X) {α : Type} (l : Filter α) (a : α → G) (g : G),
    (∀ y ∈ dep x, Tendsto (fun z ↦ c (a z) y) l (𝓝 (c g y))) →
    Tendsto (fun z ↦ c (a z)⁻¹ x) l (𝓝 (c g⁻¹ x))

theorem exists_sys {X G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    (c : G → X → ℝ) (ind : IsInducing c) (dense : DenseRange c) :
    ∃ D : Sys X G, D.c = c := by
  let c2 : G × G → X ⊕ X → ℝ := fun p ↦ Sum.elim (c p.1) (c p.2)
  let e : (X ⊕ X → ℝ) ≃ₜ (X → ℝ) × (X → ℝ) := Homeomorph.sumArrowHomeomorphProdArrow
  have ind2 : IsInducing c2 := e.symm.isInducing.comp (ind.prodMap ind)
  have dense2 : DenseRange c2 :=
    e.symm.surjective.denseRange.comp (dense.prodMap dense) e.symm.continuous
  have hc (x : X) : Continuous fun g ↦ c g x := (continuous_apply x).comp ind.continuous
  choose Bm hBmc hBm using fun x ↦
    factor ind2 dense2 (f := fun p ↦ c (p.1 * p.2) x) ((hc x).comp continuous_mul)
  choose Bi hBic hBi using fun x ↦
    factor ind dense (f := fun g ↦ c g⁻¹ x) ((hc x).comp continuous_inv)
  refine ⟨⟨c, ind, dense, fun x ↦ Sum.inl ⁻¹' Bm x ∪ Sum.inr ⁻¹' Bm x ∪ Bi x,
    fun x ↦ (((hBmc x).preimage Sum.inl_injective).union
      ((hBmc x).preimage Sum.inr_injective)).union (hBic x), ?_, ?_⟩, rfl⟩
  · intro x α l a b g h ha hb J hJ
    obtain ⟨t, htB, u, hu, hmem, himp⟩ := hBm x (g, h) J hJ
    have h1 : ∀ᶠ z in l, ∀ i ∈ t, c2 (a z, b z) i ∈ u i := by
      refine (eventually_all_finset t).2 fun i hi ↦ ?_
      have h2 := (hu i hi).mem_nhds (hmem i hi)
      cases i with
      | inl y => exact (ha y (.inl (.inl (htB hi)))).eventually h2
      | inr y => exact (hb y (.inl (.inr (htB hi)))).eventually h2
    exact h1.mono fun z hz ↦ himp (a z, b z) hz
  · intro x α l a g ha J hJ
    obtain ⟨t, htB, u, hu, hmem, himp⟩ := hBi x g J hJ
    have h1 : ∀ᶠ z in l, ∀ i ∈ t, c (a z) i ∈ u i :=
      (eventually_all_finset t).2 fun i hi ↦
        (ha i (.inr (htB hi))).eventually ((hu i hi).mem_nhds (hmem i hi))
    exact h1.mono fun z hz ↦ himp (a z) hz

variable {X G : Type} [Group G] [TopologicalSpace G]

/-- A set of coordinates closed under dependence. -/
structure DepClosed (D : Sys X G) where
  /-- The underlying set of coordinates. -/
  set : Set X
  closed : ∀ x ∈ set, D.dep x ⊆ set

variable {D : Sys X G}


/-- The union of two closed sets of coordinates. -/
def unionClosed (S T : DepClosed D) : DepClosed D :=
  ⟨S.set ∪ T.set, fun x hx ↦ hx.elim
    (fun h ↦ (S.closed x h).trans subset_union_left)
    fun h ↦ (T.closed x h).trans subset_union_right⟩

/-- The intersection of two closed sets of coordinates. -/
def interClosed (S T : DepClosed D) : DepClosed D :=
  ⟨S.set ∩ T.set, fun x hx ↦ subset_inter (S.closed x hx.1) (T.closed x hx.2)⟩

theorem exists_countable_closed (x : X) : ∃ A : DepClosed D, A.set.Countable ∧ x ∈ A.set := by
  let next : Set X → Set X := fun S ↦ S ∪ ⋃ y ∈ S, D.dep y
  have hn (n : ℕ) : (next^[n] {x}).Countable := by
    induction n with
    | zero => exact countable_singleton x
    | succ n ih =>
      rw [iterate_succ_apply']
      exact ih.union (ih.biUnion fun y _ ↦ D.dep_countable y)
  refine ⟨⟨⋃ n, next^[n] {x}, fun y hy z hz ↦ ?_⟩, countable_iUnion hn,
    mem_iUnion.2 ⟨0, rfl⟩⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 hy
  refine mem_iUnion.2 ⟨n + 1, ?_⟩
  rw [iterate_succ_apply']
  exact .inr (mem_biUnion hn hz)

/-- Agreement on a closed set of coordinates. -/
def cg (A : DepClosed D) : Con G where
  r g h := ∀ x ∈ A.set, D.c g x = D.c h x
  iseqv := ⟨fun _ _ _ ↦ rfl, fun h x hx ↦ (h x hx).symm,
    fun h h' x hx ↦ (h x hx).trans (h' x hx)⟩
  mul' {g g' h h'} h1 h2 x hx := by
    have := D.mul x (α := Unit) (pure ()) (fun _ ↦ g') (fun _ ↦ h') g h
      (fun y hy ↦ by rw [h1 y (A.closed x hx hy)]; exact tendsto_pure_nhds _ _)
      (fun y hy ↦ by rw [h2 y (A.closed x hx hy)]; exact tendsto_pure_nhds _ _)
    exact tendsto_nhds_unique this (tendsto_pure_nhds (fun _ : Unit ↦ D.c (g' * h') x) ())

/-- The projection of the group to a closed set of coordinates. -/
def Q (A : DepClosed D) : Type := (cg A).Quotient

instance (A : DepClosed D) : Group (Q A) := inferInstanceAs (Group (cg A).Quotient)

/-- The projection homomorphism. -/
def pr (A : DepClosed D) : G →* Q A := (cg A).mk'

theorem pr_surjective (A : DepClosed D) : Surjective (pr A) := Con.mk'_surjective

/-- The coordinates of a point of the projection. -/
def coord (A : DepClosed D) (q : Q A) (x : A.set) : ℝ :=
  Con.liftOn (c := cg A) q (fun g ↦ D.c g x.val) fun _ _ h ↦ h x.val x.property

theorem coord_pr (A : DepClosed D) (g : G) (x : A.set) : coord A (pr A g) x = D.c g x.val := rfl

instance (A : DepClosed D) : TopologicalSpace (Q A) := .induced (coord A) inferInstance

theorem isEmbedding_coord (A : DepClosed D) : IsEmbedding (coord A) := by
  refine ⟨⟨rfl⟩, fun p q h ↦ ?_⟩
  obtain ⟨g, rfl⟩ := pr_surjective A p
  obtain ⟨g', rfl⟩ := pr_surjective A q
  exact (cg A).eq.2 fun x hx ↦ congrFun h ⟨x, hx⟩

instance (A : DepClosed D) : T2Space (Q A) := (isEmbedding_coord A).t2Space

theorem continuous_coord (A : DepClosed D) (x : A.set) : Continuous fun q ↦ coord A q x :=
  (continuous_apply x).comp (isEmbedding_coord A).continuous

instance (A : DepClosed D) : IsTopologicalGroup (Q A) := by
  choose out hout using pr_surjective A
  have hco (q : Q A) (x : A.set) : D.c (out q) x.val = coord A q x := by
    rw [← coord_pr A (out q) x, hout]
  refine { continuous_mul := ?_, continuous_inv := ?_ }
  · refine (isEmbedding_coord A).continuous_iff.2 (continuous_pi fun x ↦ ?_)
    refine continuous_iff_continuousAt.2 fun p ↦ ?_
    have h := D.mul x.val (𝓝 p) (fun q ↦ out q.1) (fun q ↦ out q.2) (out p.1) (out p.2)
      (fun y hy ↦ by
        have h1 := ((continuous_coord A ⟨y, A.closed _ x.property hy⟩).comp
          continuous_fst).tendsto p
        simpa only [Function.comp_def, ← hco] using h1)
      (fun y hy ↦ by
        have h1 := ((continuous_coord A ⟨y, A.closed _ x.property hy⟩).comp
          continuous_snd).tendsto p
        simpa only [Function.comp_def, ← hco] using h1)
    have he (q : Q A × Q A) : D.c (out q.1 * out q.2) x.val = coord A (q.1 * q.2) x := by
      rw [← coord_pr A (out q.1 * out q.2) x, map_mul, hout, hout]
    simp only [he] at h
    exact h
  · refine (isEmbedding_coord A).continuous_iff.2 (continuous_pi fun x ↦ ?_)
    refine continuous_iff_continuousAt.2 fun p ↦ ?_
    have h := D.inv x.val (𝓝 p) out (out p)
      (fun y hy ↦ by
        have h1 := (continuous_coord A ⟨y, A.closed _ x.property hy⟩).tendsto p
        simpa only [← hco] using h1)
    have he (q : Q A) : D.c (out q)⁻¹ x.val = coord A q⁻¹ x := by
      rw [← coord_pr A (out q)⁻¹ x, map_inv, hout]
    simp only [he] at h
    exact h

/-- The image of the group in the completion of a projection. -/
noncomputable def kap (A : DepClosed D) : G →* Compl (Q A) := incl.comp (pr A)

theorem continuous_pr (A : DepClosed D) : Continuous (pr A) :=
  (isEmbedding_coord A).continuous_iff.2 <| continuous_pi fun x ↦
    (continuous_apply x.val).comp D.ind.continuous

theorem continuous_kap (A : DepClosed D) : Continuous (kap A) :=
  (isEmbedding_incl (Q := Q A)).continuous.comp (continuous_pr A)

theorem dense_kap (A : DepClosed D) : DenseRange (kap A) :=
  dense_incl.comp (pr_surjective A).denseRange (isEmbedding_incl (Q := Q A)).continuous

theorem neBot_kap (A : DepClosed D) (p : Compl (Q A)) : (comap (kap A) (𝓝 p)).NeBot :=
  comap_neBot_iff_frequently.2 (mem_closure_iff_frequently.1 (dense_kap A p))

theorem cau_iff (A : DepClosed D) {α : Type} (l : Filter α) (a : α → G) :
    IsCau l (fun z ↦ pr A (a z)) ↔ ∀ x ∈ A.set,
      Tendsto (fun p : α × α ↦ D.c ((a p.1)⁻¹ * a p.2) x) (l ×ˢ l) (𝓝 (D.c 1 x)) ∧
      Tendsto (fun p : α × α ↦ D.c (a p.1 * (a p.2)⁻¹) x) (l ×ˢ l) (𝓝 (D.c 1 x)) := by
  have key (f : α × α → G) (m : Filter (α × α)) :
      Tendsto (fun p ↦ pr A (f p)) m (𝓝 1) ↔
        ∀ x ∈ A.set, Tendsto (fun p ↦ D.c (f p) x) m (𝓝 (D.c 1 x)) := by
    rw [(isEmbedding_coord A).tendsto_nhds_iff, tendsto_pi_nhds, ← map_one (pr A)]
    exact ⟨fun h x hx ↦ h ⟨x, hx⟩, fun h x ↦ h x.val x.property⟩
  simp only [IsCau, ← map_inv, ← map_mul, key]
  exact ⟨fun h x hx ↦ ⟨h.1 x hx, h.2 x hx⟩, fun h ↦ ⟨fun x hx ↦ (h x hx).1,
    fun x hx ↦ (h x hx).2⟩⟩

theorem conv_kap (A : DepClosed D) {l : Filter G} [l.NeBot] (h : IsCau l (fun g ↦ pr A g)) :
    ∃ p, Tendsto (kap A) l (𝓝 p) :=
  compl_conv (h.map incl (isEmbedding_incl (Q := Q A)).continuous)

theorem cau_comap (A : DepClosed D) (p : Compl (Q A)) :
    IsCau (comap (kap A) (𝓝 p)) (fun g ↦ pr A g) :=
  IsCau.of_map incl (isEmbedding_incl (Q := Q A)).isInducing
    (isCau_of_tendsto (q := p) (show Tendsto (kap A) _ _ from tendsto_comap))

theorem exists_box (A : DepClosed D) {U : Set (Q A)} (hU : IsOpen U) {g : G}
    (hg : pr A g ∈ U) : ∃ s : Finset X, ↑s ⊆ A.set ∧ ∃ u : X → Set ℝ, (∀ x ∈ s, IsOpen (u x)) ∧
      (∀ x ∈ s, D.c g x ∈ u x) ∧ ∀ g', (∀ x ∈ s, D.c g' x ∈ u x) → pr A g' ∈ U := by
  classical
  obtain ⟨V, hV, rfl⟩ := (isEmbedding_coord A).isInducing.isOpen_iff.1 hU
  obtain ⟨t, u, hu, htu⟩ := isOpen_pi_iff.1 hV _ hg
  let v : X → Set ℝ := fun x ↦ if h : x ∈ A.set then u ⟨x, h⟩ else univ
  have hv (y : A.set) : v y.val = u y := by simp [v, y.property]
  have hmem {x : X} (hx : x ∈ t.map (Embedding.subtype _)) : ∃ y ∈ t, y.val = x := by
    simpa using Finset.mem_map.1 hx
  refine ⟨t.map (Embedding.subtype _), fun x hx ↦ ?_, v, fun x hx ↦ ?_, fun x hx ↦ ?_,
    fun g' hg' ↦ htu fun y hy ↦ ?_⟩
  · obtain ⟨y, -, rfl⟩ := hmem (Finset.mem_coe.1 hx)
    exact y.property
  · obtain ⟨y, hy, rfl⟩ := hmem hx
    rw [hv]
    exact (hu y hy).1
  · obtain ⟨y, hy, rfl⟩ := hmem hx
    rw [hv]
    exact (hu y hy).2
  · have := hg' y.val (Finset.mem_map_of_mem (Embedding.subtype _) hy)
    rwa [hv] at this

theorem exists_mem_box {s : Finset X} {u : X → Set ℝ} (hu : ∀ x ∈ s, IsOpen (u x))
    (hne : ∀ x ∈ s, (u x).Nonempty) : ∃ g, ∀ x ∈ s, D.c g x ∈ u x := by
  have h1 : ((s : Set X).pi u).Nonempty := by
    classical
    choose a ha using hne
    exact ⟨fun x ↦ if h : x ∈ s then a x h else 0, fun x hx ↦ by
      simpa only [dite_eq_left (Finset.mem_coe.1 hx)] using ha x (Finset.mem_coe.1 hx)⟩
  exact D.dense.exists_mem_open (isOpen_set_pi s.finite_toSet hu) h1

/-- The bonding homomorphisms of the completions are continuous and nearly open. -/
theorem exists_bond (C A : DepClosed D) (h : C.set ⊆ A.set) :
    ∃ ψ : Compl (Q A) →* Compl (Q C), Continuous ψ ∧ (∀ g, ψ (kap A g) = kap C g) ∧
      DenseRange ψ ∧ ∀ U ∈ 𝓝 (1 : Compl (Q A)), closure (ψ '' U) ∈ 𝓝 1 := by
  classical
  let ρ : Q A →* Q C := (cg A).lift (pr C) fun g g' hg ↦
    (cg C).eq.2 fun x hx ↦ hg x (h hx)
  have hρ (g : G) : ρ (pr A g) = pr C g := rfl
  have hρc : Continuous ρ := by
    refine (isEmbedding_coord C).continuous_iff.2 (continuous_pi fun x ↦ ?_)
    have he : (fun q ↦ coord C (ρ q) x) = fun q ↦ coord A q ⟨x.val, h x.property⟩ := by
      funext q
      obtain ⟨g, rfl⟩ := pr_surjective A q
      rfl
    change Continuous fun q ↦ coord C (ρ q) x
    rw [he]
    exact continuous_coord A _
  have hopen : ∀ U ∈ 𝓝 (1 : Q A), closure (ρ '' U) ∈ 𝓝 1 := by
    intro U hU
    obtain ⟨U', hU', hU'o, h1⟩ := mem_nhds_iff.1 hU
    obtain ⟨s, hsA, u, hu, hmem, himp⟩ := exists_box A hU'o (g := 1) (by rwa [map_one])
    have hW : ∀ᶠ q in 𝓝 (1 : Q C), ∀ x ∈ s, ∀ hx : x ∈ C.set, coord C q ⟨x, hx⟩ ∈ u x := by
      refine (eventually_all_finset s).2 fun x hxs ↦ ?_
      by_cases hx : x ∈ C.set
      · have h2 : coord C 1 ⟨x, hx⟩ = D.c 1 x := by
          rw [← map_one (pr C), coord_pr]
        have h3 := ((hu x hxs).preimage (continuous_coord C ⟨x, hx⟩)).mem_nhds
          (show (1 : Q C) ∈ _ by rw [mem_preimage, h2]; exact hmem x hxs)
        exact mem_of_superset h3 fun q hq _ ↦ hq
      · exact .of_forall fun _ hx' ↦ absurd hx' hx
    refine mem_of_superset hW fun q hq ↦ mem_closure_iff.2 fun N hN hqN ↦ ?_
    obtain ⟨g, rfl⟩ := pr_surjective C q
    obtain ⟨t, htC, v, hv, hgv, htv⟩ := exists_box C hN hqN
    let w : X → Set ℝ := fun x ↦
      (if x ∈ s then u x else univ) ∩ (if x ∈ t then v x else univ)
    obtain ⟨g', hg'⟩ := exists_mem_box (D := D) (s := s ∪ t) (u := w)
      (fun x _ ↦ by
        refine IsOpen.inter ?_ ?_
        · split_ifs with hx
          exacts [hu x hx, isOpen_univ]
        · split_ifs with hx
          exacts [hv x hx, isOpen_univ])
      (fun x hx ↦ by
        by_cases hxt : x ∈ t
        · refine ⟨D.c g x, ?_, by rw [ite_eq_left hxt]; exact hgv x hxt⟩
          split_ifs with hxs
          exacts [hq x hxs (htC hxt), trivial]
        · have hxs : x ∈ s := (Finset.mem_union.1 hx).resolve_right hxt
          refine ⟨D.c 1 x, ?_, by rw [ite_eq_right hxt]; trivial⟩
          rw [ite_eq_left hxs]
          exact hmem x hxs)
    have hs' : ∀ x ∈ s, D.c g' x ∈ u x := fun x hx ↦ by
      simpa only [ite_eq_left hx] using (hg' x (Finset.mem_union_left _ hx)).1
    have ht' : ∀ x ∈ t, D.c g' x ∈ v x := fun x hx ↦ by
      simpa only [ite_eq_left hx] using (hg' x (Finset.mem_union_right _ hx)).2
    exact ⟨pr C g', htv g' ht', pr A g', h1 |> fun _ ↦ hU' (himp g' hs'), hρ g'⟩
  obtain ⟨ψ, hψc, hψ⟩ := exists_ext ρ hρc
  have hkap (g : G) : ψ (kap A g) = kap C g := (hψ (pr A g)).trans (by rw [hρ]; rfl)
  refine ⟨ψ, hψc, hkap, ?_, fun U hU ↦ ?_⟩
  · refine (dense_kap C).mono ?_
    rintro _ ⟨g, rfl⟩
    exact ⟨_, hkap g⟩
  · have h1 : incl ⁻¹' U ∈ 𝓝 (1 : Q A) :=
      (isEmbedding_incl (Q := Q A)).continuous.continuousAt (by rwa [map_one])
    have h2 := isDenseInducing_incl.closure_image_mem_nhds (hopen _ h1)
    rw [map_one] at h2
    refine mem_of_superset h2 (closure_minimal ?_ isClosed_closure)
    refine (image_closure_subset_closure_image
      (isEmbedding_incl (Q := Q C)).continuous).trans (closure_mono ?_)
    rintro _ ⟨_, ⟨q, hq, rfl⟩, rfl⟩
    exact ⟨incl q, hq, hψ q⟩

/-! ### Extending points of the completions -/

/-- The filter on the group determined by a point of a completion. -/
noncomputable def fil (A : DepClosed D) (p : Compl (Q A)) : Filter G := comap (kap A) (𝓝 p)

theorem fil_le {S T : DepClosed D} (h : S.set ⊆ T.set) {p : Compl (Q S)} {q : Compl (Q T)}
    {l : Filter G} [l.NeBot] (hp : l ≤ fil S p) (hq : Tendsto (kap T) l (𝓝 q)) :
    fil T q ≤ fil S p := by
  obtain ⟨ψ, hψc, hψ, -, -⟩ := exists_bond S T h
  have he : ψ ∘ kap T = kap S := funext hψ
  have h1 : Tendsto (kap S) l (𝓝 (ψ q)) := by
    rw [← he]
    exact (hψc.tendsto q).comp hq
  have h2 : ψ q = p := tendsto_nhds_unique h1 (tendsto_iff_comap.2 hp)
  refine tendsto_iff_comap.1 ?_
  rw [← he, ← h2]
  exact (hψc.tendsto q).comp tendsto_comap

theorem exists_join (S A : DepClosed D) (hA : A.set.Countable) (p : Compl (Q S)) :
    ∃ q : Compl (Q (unionClosed S A)), fil (unionClosed S A) q ≤ fil S p := by
  let C := interClosed S A
  obtain ⟨ψS, hSc, hSk, -, hSo⟩ := exists_bond C S inter_subset_left
  obtain ⟨ψA, hAc, hAk, hAd, hAo⟩ := exists_bond C A inter_subset_right
  have : (𝓝 (1 : Q A)).IsCountablyGenerated := by
    have := hA.to_subtype
    rw [(isEmbedding_coord A).isInducing.nhds_eq_comap]
    infer_instance
  have := isCompletelyMetrizable_compl (Q := Q A)
  obtain ⟨a, ha⟩ := surjective_of_nearly ψA hAc hAd hAo (ψS p)
  have hne : (fil S p ⊓ fil A a).NeBot := by
    refine inf_neBot_iff.2 fun {U'} hU' {V'} hV' ↦ ?_
    obtain ⟨U0, hU0, hU0s⟩ := mem_comap.1 hU'
    obtain ⟨V0, hV0, hV0s⟩ := mem_comap.1 hV'
    obtain ⟨U, hUs, hU, hpU⟩ := mem_nhds_iff.1 hU0
    obtain ⟨V, hVs, hV, haV⟩ := mem_nhds_iff.1 hV0
    suffices ∃ g, kap S g ∈ U ∧ kap A g ∈ V by
      obtain ⟨g, h1, h2⟩ := this
      exact ⟨g, hU0s (hUs h1), hV0s (hVs h2)⟩
    let N := interior (closure (ψS '' U)) ∩ interior (closure (ψA '' V))
    have hN : IsOpen N := isOpen_interior.inter isOpen_interior
    have hpN : ψS p ∈ N :=
      ⟨mem_interior_of_nearly ψS hSo hU hpU, ha ▸ mem_interior_of_nearly ψA hAo hV haV⟩
    have fact (T : DepClosed D) (ψ : Compl (Q T) →* Compl (Q C)) (hψc : Continuous ψ)
        (hψk : ∀ g, ψ (kap T g) = kap C g) (W : Set (Compl (Q T))) (hW : IsOpen W)
        (M : Set (Compl (Q C))) (hM : IsOpen M) (hne : (M ∩ closure (ψ '' W)).Nonempty) :
        ∃ g, kap T g ∈ W ∧ kap C g ∈ M := by
      obtain ⟨z, hzM, hz⟩ := hne
      obtain ⟨_, h1, w, hw, rfl⟩ := mem_closure_iff.1 hz M hM hzM
      obtain ⟨g, hg⟩ := (dense_kap T).exists_mem_open (hW.inter (hM.preimage hψc)) ⟨w, hw, h1⟩
      exact ⟨g, hg.1, hψk g ▸ hg.2⟩
    obtain ⟨g0, hg0⟩ := (dense_kap C).exists_mem_open hN ⟨_, hpN⟩
    obtain ⟨g1, hg1, hg1N⟩ := fact S ψS hSc hSk U hU N hN
      ⟨_, hg0, interior_subset hg0.1⟩
    let MU : Set (Q C) := {r | ∃ s : Finset X, ↑s ⊆ S.set ∧ ∃ u : X → Set ℝ,
      (∀ x ∈ s, IsOpen (u x)) ∧ (∀ x ∈ s, (u x).Nonempty) ∧
      (∀ x ∈ s, ∀ hx : x ∈ C.set, coord C r ⟨x, hx⟩ ∈ u x) ∧
      ∀ g', (∀ x ∈ s, D.c g' x ∈ u x) → kap S g' ∈ U}
    have hMU : IsOpen MU := by
      refine isOpen_iff_mem_nhds.2 fun r ⟨s, hs, u, hu, hune, hr, himp⟩ ↦ ?_
      have h1 : ∀ᶠ r' in 𝓝 r, ∀ x ∈ s, ∀ hx : x ∈ C.set, coord C r' ⟨x, hx⟩ ∈ u x := by
        refine (eventually_all_finset s).2 fun x hxs ↦ ?_
        by_cases hx : x ∈ C.set
        · have h3 := ((hu x hxs).preimage (continuous_coord C ⟨x, hx⟩)).mem_nhds
            (hr x hxs hx)
          exact mem_of_superset h3 fun q hq _ ↦ hq
        · exact .of_forall fun _ hx' ↦ absurd hx' hx
      exact h1.mono fun r' hr' ↦ ⟨s, hs, u, hu, hune, hr', himp⟩
    have hg1M : pr C g1 ∈ MU := by
      have h1 : IsOpen (incl ⁻¹' U : Set (Q S)) :=
        hU.preimage (isEmbedding_incl (Q := Q S)).continuous
      obtain ⟨s, hs, u, hu, hmem, himp⟩ := exists_box S h1 (g := g1) hg1
      exact ⟨s, hs, u, hu, fun x hx ↦ ⟨_, hmem x hx⟩, fun x hx _ ↦ hmem x hx, himp⟩
    obtain ⟨W, hW, hWM⟩ := (isEmbedding_incl (Q := Q C)).isInducing.isOpen_iff.1 hMU
    have hg1W : kap C g1 ∈ W := by
      change pr C g1 ∈ incl ⁻¹' W
      rwa [hWM]
    obtain ⟨g2, hg2, hg2N, hg2W⟩ := fact A ψA hAc hAk V hV (N ∩ W) (hN.inter hW)
      ⟨_, ⟨hg1N, hg1W⟩, interior_subset hg1N.2⟩
    have hg2M : pr C g2 ∈ MU := by
      rw [← hWM]
      exact hg2W
    obtain ⟨s, hsS, u, hu, hune, hg2u, himp⟩ := hg2M
    have h1 : IsOpen (incl ⁻¹' V : Set (Q A)) :=
      hV.preimage (isEmbedding_incl (Q := Q A)).continuous
    obtain ⟨t, htA, v, hv, hmem, himpv⟩ := exists_box A h1 (g := g2) hg2
    classical
    let w : X → Set ℝ := fun x ↦
      (if x ∈ s then u x else univ) ∩ (if x ∈ t then v x else univ)
    obtain ⟨g, hg⟩ := exists_mem_box (D := D) (s := s ∪ t) (u := w)
      (fun x _ ↦ by
        refine IsOpen.inter ?_ ?_
        · split_ifs with hx
          exacts [hu x hx, isOpen_univ]
        · split_ifs with hx
          exacts [hv x hx, isOpen_univ])
      (fun x hx ↦ by
        by_cases hxt : x ∈ t
        · refine ⟨D.c g2 x, ?_, by rw [ite_eq_left hxt]; exact hmem x hxt⟩
          split_ifs with hxs
          exacts [hg2u x hxs ⟨hsS hxs, htA hxt⟩, trivial]
        · have hxs : x ∈ s := (Finset.mem_union.1 hx).resolve_right hxt
          obtain ⟨y, hy⟩ := hune x hxs
          exact ⟨y, by rw [ite_eq_left hxs]; exact hy, by rw [ite_eq_right hxt]; trivial⟩)
    refine ⟨g, himp g fun x hx ↦ ?_, himpv g fun x hx ↦ ?_⟩
    · simpa only [ite_eq_left hx] using (hg x (Finset.mem_union_left _ hx)).1
    · simpa only [ite_eq_left hx] using (hg x (Finset.mem_union_right _ hx)).2
  have hcau : IsCau (fil S p ⊓ fil A a) (fun g ↦ pr (unionClosed S A) g) := by
    refine (cau_iff (unionClosed S A) _ (fun g ↦ g)).2 fun x hx ↦ ?_
    rcases hx with hx | hx
    · have h1 : fil S p ⊓ fil A a ≤ fil S p := inf_le_left
      have h2 := (cau_iff S _ (fun g ↦ g)).1 (cau_comap S p) x hx
      exact ⟨h2.1.mono_left (prod_mono h1 h1), h2.2.mono_left (prod_mono h1 h1)⟩
    · have h1 : fil S p ⊓ fil A a ≤ fil A a := inf_le_right
      have h2 := (cau_iff A _ (fun g ↦ g)).1 (cau_comap A a) x hx
      exact ⟨h2.1.mono_left (prod_mono h1 h1), h2.2.mono_left (prod_mono h1 h1)⟩
  obtain ⟨q, hq⟩ := conv_kap (unionClosed S A) hcau
  exact ⟨q, fil_le (S := S) (T := unionClosed S A) subset_union_left inf_le_left hq⟩

/-- Every point of a completion of a projection comes from the group. -/
theorem surjective_kap (hG : IsRaikovCompleteGroup G) (B : DepClosed D) :
    Surjective (kap B) := by
  intro p0
  let Pt := Σ S : DepClosed D, Compl (Q S)
  let le (a b : Pt) : Prop := a.1.set ⊆ b.1.set ∧ fil b.1 b.2 ≤ fil a.1 a.2
  have htrans {a b c : Pt} (h : le a b) (h' : le b c) : le a c :=
    ⟨h.1.trans h'.1, h'.2.trans h.2⟩
  let a0 : Pt := ⟨B, p0⟩
  have h0 : le a0 a0 := ⟨subset_rfl, le_rfl⟩
  obtain ⟨⟨m, hm0⟩, hm⟩ := exists_maximal_of_chains_bounded
    (α := {a : Pt // le a0 a}) (r := fun a b ↦ le a.val b.val) (fun c hc ↦ by
      rcases c.eq_empty_or_nonempty with rfl | hne
      · exact ⟨⟨a0, h0⟩, fun _ h ↦ h.elim⟩
      have := hne.to_subtype
      let U : DepClosed D := ⟨⋃ a : c, a.val.val.1.set, fun x hx ↦ by
        obtain ⟨a, ha⟩ := mem_iUnion.1 hx
        exact (a.val.val.1.closed x ha).trans
          (subset_iUnion (fun a : c ↦ a.val.val.1.set) a)⟩
      have hdir : Directed (· ≥ ·) fun a : c ↦ fil a.val.val.1 a.val.val.2 := by
        intro a b
        by_cases hab : a = b
        · exact ⟨a, le_rfl, hab ▸ le_rfl⟩
        rcases hc a.property b.property (fun h ↦ hab (Subtype.ext h)) with h | h
        · exact ⟨b, h.2, le_rfl⟩
        · exact ⟨a, le_rfl, h.2⟩
      let l : Filter G := ⨅ a : c, fil a.val.val.1 a.val.val.2
      have : l.NeBot := iInf_neBot_of_directed' hdir fun a ↦ neBot_kap _ _
      have hl (a : c) : l ≤ fil a.val.val.1 a.val.val.2 := iInf_le _ a
      have hcau : IsCau l (fun g ↦ pr U g) := by
        refine (cau_iff U l (fun g ↦ g)).2 fun x hx ↦ ?_
        obtain ⟨a, ha⟩ := mem_iUnion.1 hx
        have h2 := (cau_iff _ _ (fun g ↦ g)).1 (cau_comap a.val.val.1 a.val.val.2) x ha
        exact ⟨h2.1.mono_left (prod_mono (hl a) (hl a)),
          h2.2.mono_left (prod_mono (hl a) (hl a))⟩
      obtain ⟨q, hq⟩ := conv_kap U hcau
      have hub (a : c) : le a.val.val ⟨U, q⟩ :=
        ⟨subset_iUnion (fun a : c ↦ a.val.val.1.set) a,
          fil_le (subset_iUnion (fun a : c ↦ a.val.val.1.set) a) (hl a) hq⟩
      obtain ⟨b, hb⟩ := hne
      exact ⟨⟨⟨U, q⟩, htrans b.property (hub ⟨b, hb⟩)⟩, fun a ha ↦ hub ⟨a, ha⟩⟩)
    (fun h h' ↦ htrans h h')
  have huniv (x : X) : x ∈ m.1.set := by
    obtain ⟨A, hA, hxA⟩ := exists_countable_closed (D := D) x
    obtain ⟨q, hq⟩ := exists_join m.1 A hA m.2
    have hmq : le m ⟨unionClosed m.1 A, q⟩ := ⟨subset_union_left, hq⟩
    have := hm ⟨_, htrans hm0 hmq⟩ hmq
    exact this.1 (.inr hxA)
  have : (fil m.1 m.2).NeBot := neBot_kap m.1 m.2
  have hcau := (cau_iff _ _ (fun g ↦ g)).1 (cau_comap m.1 m.2)
  have hG' : IsCau (fil m.1 m.2) (fun g : G ↦ g) := by
    constructor
    · rw [D.ind.tendsto_nhds_iff, tendsto_pi_nhds]
      exact fun x ↦ (hcau x (huniv x)).1
    · rw [D.ind.tendsto_nhds_iff, tendsto_pi_nhds]
      exact fun x ↦ (hcau x (huniv x)).2
  obtain ⟨g, hg⟩ := raikov_conv hG hG'
  refine ⟨g, tendsto_nhds_unique (((continuous_kap B).tendsto g).comp hg) ?_⟩
  exact (show Tendsto (kap B) (fil B p0) (𝓝 p0) from tendsto_comap).mono_left hm0.2

theorem exists_eq_on (hG : IsRaikovCompleteGroup G)
    (hadd : ∀ g h : G, ∃ k, D.c k = D.c g + D.c h)
    (B : DepClosed D) (hB : B.set.Countable)
    (f : B.set → ℝ) : ∃ g, ∀ x : B.set, D.c g x.val = f x := by
  have := hB.to_subtype
  have : (𝓝 (1 : Q B)).IsCountablyGenerated := by
    rw [(isEmbedding_coord B).isInducing.nhds_eq_comap]
    infer_instance
  have := isCompletelyMetrizable_compl (Q := Q B)
  have hsurj : Surjective (incl (Q := Q B)) := fun p ↦ by
    obtain ⟨g, hg⟩ := surjective_kap hG B p
    exact ⟨pr B g, hg⟩
  have : IsCompletelyMetrizableSpace (Q B) :=
    (Homeomorph.isCompletelyMetrizableSpace_iff
      ((isEmbedding_incl (Q := Q B)).toHomeomorphOfSurjective hsurj)).2 this
  have : IsCompletelyMetrizableSpace (range (coord B)) :=
    (Homeomorph.isCompletelyMetrizableSpace_iff (isEmbedding_coord B).toHomeomorph).1 this
  have hGδ : IsGδ (range (coord B)) := isGδ_of_isCompletelyMetrizableSpace
  have hrange : range (coord B) = range fun (g : G) (x : B.set) ↦ D.c g x.val := by
    rw [← (pr_surjective B).range_comp (coord B)]
    rfl
  have hdense : Dense (range (coord B)) := by
    rw [hrange]
    have h1 : DenseRange fun (a : X → ℝ) (x : B.set) ↦ a x.val := by
      refine Surjective.denseRange fun a ↦ ?_
      classical
      exact ⟨fun x ↦ if h : x ∈ B.set then a ⟨x, h⟩ else 0, funext fun x ↦ by simp⟩
    exact h1.comp D.dense (by fun_prop)
  let L : (B.set → ℝ) ≃ₜ (B.set → ℝ) :=
    (Homeomorph.neg _).trans (Homeomorph.addLeft f)
  have h2 : Dense (range (coord B) ∩ L ⁻¹' range (coord B)) :=
    hdense.inter_of_Gδ hGδ (hGδ.preimage L.continuous) (hdense.preimage L.isOpenMap)
  obtain ⟨y, hy1, hy2⟩ := h2.nonempty
  rw [hrange] at hy1 hy2
  obtain ⟨g, hg⟩ := hy1
  obtain ⟨g', hg'⟩ := hy2
  obtain ⟨k, hk⟩ := hadd g' g
  refine ⟨k, fun x ↦ ?_⟩
  have h3 : D.c g x.val = y x := congrFun hg x
  have h4 : D.c g' x.val = f x + -y x := congrFun hg' x
  rw [hk, Pi.add_apply, h3, h4]
  ring

/-- If `C_p(X)` is homeomorphic to a Raĭkov complete group, then `X` is discrete. -/
theorem proved :
    ArhangelskiiTkachenkoGroups1.At364CpHomeoRaikovCompleteGroupImpliesDiscrete := by
  intro X _ hX ⟨G, _, _, hG, ⟨e⟩⟩
  have := hG.1
  let c : G → X → ℝ := fun g ↦ (e.symm g).val
  have hcp := Resolved.CpProjective.dense_cp (X := X)
  have ind : IsInducing c := hcp.isInducing.comp e.symm.isInducing
  have dense : DenseRange c :=
    hcp.dense.comp e.symm.surjective.denseRange continuous_subtypeVal
  obtain ⟨D, hD⟩ := exists_sys c ind dense
  have hsurj (f : CpSpace X) : ∃ g, D.c g = f.val := by
    refine ⟨e f, ?_⟩
    rw [hD]
    exact congrArg Subtype.val (e.symm_apply_apply f)
  have hcont (g : G) : Continuous (D.c g) := by
    rw [hD]
    exact (e.symm g).property
  have hadd (g h : G) : ∃ k, D.c k = D.c g + D.c h :=
    hsurj ⟨D.c g + D.c h, (hcont g).add (hcont h)⟩
  have key (f : X → ℝ) : Continuous f := by
    have hdi : IsDenseInducing D.c := ⟨D.ind, D.dense⟩
    let l : Filter G := comap D.c (𝓝 f)
    have : l.NeBot := hdi.comap_nhds_neBot f
    have hl : Tendsto D.c l (𝓝 f) := tendsto_comap
    have hcau : IsCau l (fun g : G ↦ g) := by
      have h1 (x : X) :
          Tendsto (fun p : G × G ↦ D.c (p.1⁻¹ * p.2) x) (l ×ˢ l) (𝓝 (D.c 1 x)) ∧
          Tendsto (fun p : G × G ↦ D.c (p.1 * p.2⁻¹) x) (l ×ˢ l) (𝓝 (D.c 1 x)) := by
        obtain ⟨B, hB, hxB⟩ := exists_countable_closed (D := D) x
        obtain ⟨d, hd⟩ := exists_eq_on hG hadd B hB fun y ↦ f y.val
        have h2 : Tendsto (pr B) l (𝓝 (pr B d)) := by
          rw [(isEmbedding_coord B).tendsto_nhds_iff, tendsto_pi_nhds]
          intro y
          change Tendsto (fun g ↦ D.c g y.val) l (𝓝 (D.c d y.val))
          rw [hd]
          exact tendsto_pi_nhds.1 hl y.val
        exact (cau_iff B l (fun g ↦ g)).1 (isCau_of_tendsto h2) x hxB
      constructor
      · rw [D.ind.tendsto_nhds_iff, tendsto_pi_nhds]
        exact fun x ↦ (h1 x).1
      · rw [D.ind.tendsto_nhds_iff, tendsto_pi_nhds]
        exact fun x ↦ (h1 x).2
    obtain ⟨g, hg⟩ := raikov_conv hG hcau
    have h2 : D.c g = f := tendsto_nhds_unique ((D.ind.continuous.tendsto g).comp hg) hl
    rw [← h2]
    exact hcont g
  refine discreteTopology_iff_isOpen_singleton.2 fun x ↦ ?_
  classical
  have h := (key fun y ↦ if y = x then 1 else 0).isOpen_preimage _ (isOpen_Ioi (a := (0 : ℝ)))
  convert h
  ext y
  by_cases hy : y = x <;> simp [hy]

end TopologyByExample.OpenProblems.Resolved.TbeOp0854
