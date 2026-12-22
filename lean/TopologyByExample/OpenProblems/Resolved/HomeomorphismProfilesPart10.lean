/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.VanMill.Main
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.TinyBundle055

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart10`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgyHomeoVanMillRefinements.lean
section _Consolidated_001

/-!
# Ideal refinements of van Mill's translation group and Hausdorff torsion sums

We refine the metrizable topology of van Mill's connected Boolean group
`TopologyByExample.VanMill.Carrier` by translation-invariant ideals of countable sets
containing all convergent sequences:

* the ideal of all countable sets (`I_cc`), yielding a non-separable (vacuously CDH) space;
* the ideal of sets with countable base-topology closure (`I_sep`), yielding a separable
  (non-CDH) space;
* the ideals `I_cb n` of sets whose base closure is countable and has empty `(n + 2)`-th
  Cantor–Bendixson derived set, yielding countably many pairwise non-homeomorphic separable
  spaces.

Every such refinement lies between the base metrizable topology and the cocountable
refinement, so all of them share the exact same regular-open sets as the base topology.
Consequently every homeomorphism between any two of them is a base-topology homeomorphism,
hence a translation. All compact subsets are finite, so the compact-open topology on
`Homeo(X)` coincides with the refined topology itself, which is not regular and therefore
cannot be a topological group.

Taking disjoint unions of these spaces with `Unit`, `Bool`, three-copy triples `Fin 3 × X`,
and the countable spectrum `Σ n : ℕ, Ref (I_cb n)` realizes all 18 Hausdorff D4
profiles (`TBE-OP-6223`, `6226`, `6564`, `6566`, `6572`, `6574`, `6580`, `6582`, `6588`,
`6590`, `6624`, `6626`, `6628`, `6630`, `6632`, `6634`, `6636`, `6638`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction
of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Solutions.AgyHomeoVanMillRefinements

private abbrev G : Type := TopologyByExample.VanMill.Carrier

private theorem g_uncountable_open {V : Set G} (hV : IsOpen V) (hne : V.Nonempty) :
    ¬ V.Countable := by
  intro hc
  obtain ⟨x, hx⟩ := hne
  let : MetricSpace G := metrizableSpaceMetric G
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp (hV.mem_nhds hx)
  have hbc : (Metric.ball x r).Countable := hc.mono hball
  have hconn : IsConnected (connectedComponentIn (Metric.ball x r) x) :=
    isConnected_connectedComponentIn_iff.mpr (Metric.mem_ball_self hr)
  have hopen : IsOpen (connectedComponentIn (Metric.ball x r) x) :=
    Metric.isOpen_ball.connectedComponentIn
  have htriv : ¬ (connectedComponentIn (Metric.ball x r) x).Subsingleton := by
    intro hss
    have heq : connectedComponentIn (Metric.ball x r) x = {x} :=
      Subset.antisymm (fun y hy ↦ hss hy (mem_connectedComponentIn (Metric.mem_ball_self hr)))
        (singleton_subset_iff.mpr (mem_connectedComponentIn (Metric.mem_ball_self hr)))
    have hiso : IsOpen ({x} : Set G) := heq ▸ hopen
    have hdis : DiscreteTopology G := by
      rw [discreteTopology_iff_isOpen_singleton]
      intro y
      have he : ({y} : Set G) = (Homeomorph.addRight (x - y)) ⁻¹' {x} := by
        ext z
        simp only [mem_singleton_iff, eq_comm, Homeomorph.coe_addRight,
            preimage_add_right_singleton, neg_sub, add_sub_cancel]
      rw [he]
      exact hiso.preimage (Homeomorph.addRight (x - y)).continuous
    exact VanMillProfile.not_discrete (G := G) hdis
  have hct : (connectedComponentIn (Metric.ball x r) x).Countable :=
    hbc.mono (connectedComponentIn_subset _ _)
  exact htriv (hct.isTotallyDisconnected _ Subset.rfl hconn.isPreconnected)

/-! ### Translation-invariant ideals of countable sets -/

private structure IdealRef where
  sets : Set (Set G)
  empty_mem : ∅ ∈ sets
  subset_mem : ∀ {A B : Set G}, B ⊆ A → A ∈ sets → B ∈ sets
  union_mem : ∀ {A B : Set G}, A ∈ sets → B ∈ sets → A ∪ B ∈ sets
  add_mem : ∀ {A : Set G} (a : G), A ∈ sets → (fun x ↦ x + a) '' A ∈ sets
  countable : ∀ {A : Set G}, A ∈ sets → A.Countable
  seq_mem : ∀ {u : ℕ → G} {p : G}, Tendsto u atTop (𝓝 p) → range u ∈ sets

private structure Ref (I : IdealRef) where
  val : G

private theorem Ref.ext' {I : IdealRef} {x y : Ref I} (h : x.val = y.val) : x = y := by
  cases x
  cases y
  simp_all only

private theorem Ref.val_injective (I : IdealRef) : Injective (Ref.val (I := I)) :=
  fun _ _ h ↦ Ref.ext' h

private def Ref.equivG (I : IdealRef) : Ref I ≃ G where
  toFun := Ref.val
  invFun := Ref.mk
  left_inv := fun _ ↦ rfl
  right_inv := fun _ ↦ rfl

private instance refTopology (I : IdealRef) : TopologicalSpace (Ref I) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set G, IsOpen V ∧ x.val ∈ V ∧ (V \ (Ref.val '' U)) ∈ I.sets
  isOpen_univ x _ := ⟨univ, isOpen_univ, mem_univ _, by
    have : univ \ (Ref.val '' (univ : Set (Ref I))) = ∅ := by
      ext y
      simp only [Set.mem_sdiff, mem_univ, mem_image, true_and, mem_empty_iff_false, iff_false,
        not_not]
      exact ⟨⟨y⟩, rfl⟩
    rw [this]
    exact I.empty_mem⟩
  isOpen_inter U₁ U₂ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, hI₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, hI₂⟩ := h₂ x hx.2
    refine ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩, ?_⟩
    refine I.subset_mem ?_ (I.union_mem hI₁ hI₂)
    intro y hy
    by_contra h
    rw [mem_union, not_or] at h
    have hy₁ : y ∈ Ref.val '' U₁ := by
      by_contra hn
      exact h.1 ⟨hy.1.1, hn⟩
    have hy₂ : y ∈ Ref.val '' U₂ := by
      by_contra hn
      exact h.2 ⟨hy.1.2, hn⟩
    obtain ⟨a, ha, rfl⟩ := hy₁
    obtain ⟨b, hb, hab⟩ := hy₂
    have heq : a = b := Ref.ext' hab.symm
    exact hy.2 ⟨a, ⟨ha, heq ▸ hb⟩, rfl⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨V, hV, hxV, hI⟩ := hS U hU x hxU
    refine ⟨V, hV, hxV, I.subset_mem ?_ hI⟩
    exact sdiff_subset_sdiff_right (image_mono (subset_sUnion_of_mem hU))

private theorem continuous_ref_val (I : IdealRef) : Continuous (Ref.val (I := I)) := by
  rw [continuous_def]
  intro V hV x hx
  refine ⟨V, hV, hx, ?_⟩
  have hsub : V \ (Ref.val '' (Ref.val ⁻¹' V : Set (Ref I))) = ∅ := by
    ext y
    simp only [Set.mem_sdiff, mem_image, mem_preimage, mem_empty_iff_false, iff_false, not_and,
      not_not]
    intro hy
    exact ⟨⟨y⟩, hy, rfl⟩
  rw [hsub]
  exact I.empty_mem

private theorem ref_t2 (I : IdealRef) : T2Space (Ref I) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation (fun h ↦ hxy (Ref.ext' h))
  exact ⟨Ref.val ⁻¹' U, Ref.val ⁻¹' V, hUo.preimage (continuous_ref_val I),
    hVo.preimage (continuous_ref_val I), hxU, hyV, hdisj.preimage Ref.val⟩

private theorem ref_isOpen_of_compl_mem (I : IdealRef) {A : Set G} (hA : A ∈ I.sets) :
    IsOpen (Ref.val ⁻¹' Aᶜ : Set (Ref I)) := by
  intro x _
  refine ⟨univ, isOpen_univ, mem_univ _, I.subset_mem ?_ hA⟩
  intro y hy
  by_contra hn
  exact hy.2 ⟨⟨y⟩, hn, rfl⟩

private theorem ref_isClosed_of_mem (I : IdealRef) {A : Set G} (hA : A ∈ I.sets) :
    IsClosed (Ref.val ⁻¹' A : Set (Ref I)) := by
  rw [← isOpen_compl_iff]
  exact ref_isOpen_of_compl_mem I hA

private theorem ref_add_continuous (I : IdealRef) (a : G) :
    Continuous (fun x : Ref I ↦ (⟨x.val + a⟩ : Ref I)) := by
  rw [continuous_def]
  intro U hU x hx
  obtain ⟨V, hV, hxV, hI⟩ := hU ⟨x.val + a⟩ hx
  refine ⟨(fun y ↦ y + a) ⁻¹' V, hV.preimage (continuous_id.add continuous_const), hxV, ?_⟩
  have hsub : ((fun y ↦ y + a) ⁻¹' V) \
      (Ref.val '' ((fun z : Ref I ↦ (⟨z.val + a⟩ : Ref I)) ⁻¹' U))
      ⊆ (fun y ↦ y + (-a)) '' (V \ (Ref.val '' U)) := by
    intro y hy
    refine ⟨y + a, ⟨hy.1, ?_⟩, by simp only [add_neg_cancel_right]⟩
    rintro ⟨z, hzU, hzy⟩
    apply hy.2
    refine ⟨⟨y⟩, ?_, rfl⟩
    change (⟨y + a⟩ : Ref I) ∈ U
    rwa [Ref.ext' hzy.symm]
  exact I.subset_mem hsub (I.add_mem (-a) hI)

private def refAddRight (I : IdealRef) (a : G) : Ref I ≃ₜ Ref I where
  toFun x := ⟨x.val + a⟩
  invFun x := ⟨x.val + (-a)⟩
  left_inv x := Ref.ext' (by simp only [add_neg_cancel_right])
  right_inv x := Ref.ext' (by simp only [neg_add_cancel_right])
  continuous_toFun := ref_add_continuous I a
  continuous_invFun := ref_add_continuous I (-a)

private theorem ref_closure_open (I : IdealRef) {U : Set (Ref I)} (hU : IsOpen U) :
    Ref.val '' closure U = closure (Ref.val '' U) := by
  apply Subset.antisymm
  · exact image_closure_subset_closure_image (continuous_ref_val I)
  · intro y hy
    refine ⟨⟨y⟩, ?_, rfl⟩
    rw [mem_closure_iff]
    intro W hW hyW
    obtain ⟨V₁, hV₁, hyV₁, hI₁⟩ := hW ⟨y⟩ hyW
    obtain ⟨_, hzV₁, ⟨u, huU, rfl⟩⟩ := mem_closure_iff.mp hy V₁ hV₁ hyV₁
    obtain ⟨V₂, hV₂, huV₂, hI₂⟩ := hU u huU
    have hne : (V₁ ∩ V₂).Nonempty := ⟨u.val, hzV₁, huV₂⟩
    have hunc := g_uncountable_open (hV₁.inter hV₂) hne
    have hc : ((V₁ \ (Ref.val '' W)) ∪ (V₂ \ (Ref.val '' U))).Countable :=
      (I.countable hI₁).union (I.countable hI₂)
    have hdiff : ((V₁ ∩ V₂) \ ((V₁ \ (Ref.val '' W)) ∪ (V₂ \ (Ref.val '' U)))).Nonempty := by
      by_contra hem
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hem
      exact hunc (hc.mono hem)
    obtain ⟨p, ⟨hp₁, hp₂⟩, hpnot⟩ := hdiff
    rw [mem_union, not_or] at hpnot
    have hpW : p ∈ Ref.val '' W := by by_contra hn; exact hpnot.1 ⟨hp₁, hn⟩
    have hpU : p ∈ Ref.val '' U := by by_contra hn; exact hpnot.2 ⟨hp₂, hn⟩
    obtain ⟨w, hwW, rfl⟩ := hpW
    obtain ⟨v, hvU, hvw⟩ := hpU
    exact ⟨w, hwW, (Ref.ext' hvw) ▸ hvU⟩

private theorem ref_interior_closure_open (I : IdealRef) {U : Set (Ref I)} (hU : IsOpen U) :
    Ref.val '' interior (closure U) = interior (closure (Ref.val '' U)) := by
  apply Subset.antisymm
  · rintro y ⟨x, hx, rfl⟩
    obtain ⟨W, hWsub, hWo, hxW⟩ := mem_interior.mp hx
    obtain ⟨V, hVo, hxV, hI⟩ := hWo x hxW
    have hsub : V ⊆ closure (Ref.val '' U) := by
      have hdiff : (V \ closure (Ref.val '' U)) = ∅ := by
        by_contra hne
        have hopen : IsOpen (V \ closure (Ref.val '' U)) := hVo.sdiff isClosed_closure
        have hunc := g_uncountable_open hopen (ne_empty_iff_nonempty.mp hne)
        have hsub' : V \ closure (Ref.val '' U) ⊆ V \ (Ref.val '' W) := by
          intro z hz
          refine ⟨hz.1, ?_⟩
          rintro ⟨w, hwW, rfl⟩
          apply hz.2
          rw [← ref_closure_open I hU]
          exact ⟨w, hWsub hwW, rfl⟩
        exact hunc ((I.countable hI).mono hsub')
      exact sdiff_eq_empty.mp hdiff
    exact mem_interior.mpr ⟨V, hsub, hVo, hxV⟩
  · rintro y hy
    obtain ⟨V, hVsub, hVo, hyV⟩ := mem_interior.mp hy
    refine ⟨⟨y⟩, mem_interior.mpr ⟨Ref.val ⁻¹' V, ?_, hVo.preimage (continuous_ref_val I), hyV⟩,
      rfl⟩
    intro z hz
    have hzcl : z.val ∈ closure (Ref.val '' U) := hVsub hz
    rw [← ref_closure_open I hU] at hzcl
    obtain ⟨w, hw, hzw⟩ := hzcl
    exact (Ref.ext' hzw) ▸ hw

private theorem ref_isRegularOpen_iff (I : IdealRef) (U : Set (Ref I)) :
    (IsOpen U ∧ interior (closure U) = U) ↔
      (IsOpen (Ref.val '' U) ∧ interior (closure (Ref.val '' U)) = Ref.val '' U) := by
  constructor
  · rintro ⟨hUo, hreg⟩
    have heq : interior (closure (Ref.val '' U)) = Ref.val '' U := by
      rw [← ref_interior_closure_open I hUo, hreg]
    exact ⟨heq ▸ isOpen_interior, heq⟩
  · rintro ⟨hVo, hreg⟩
    have hUeq : U = Ref.val ⁻¹' (Ref.val '' U) :=
      (preimage_image_eq U (Ref.val_injective I)).symm
    have hUo : IsOpen U := hUeq ▸ hVo.preimage (continuous_ref_val I)
    refine ⟨hUo, ?_⟩
    apply (Ref.val_injective I).image_injective
    rw [ref_interior_closure_open I hUo, hreg]

private theorem ref_homeo_base_continuous {I J : IdealRef} (e : Ref I ≃ₜ Ref J) :
    Continuous (fun x : G ↦ (e ⟨x⟩).val) := by
  let : MetricSpace G := metrizableSpaceMetric G
  rw [continuous_def]
  intro W hW
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hW (e ⟨x⟩).val hx
  let O : Set G := Metric.ball (e ⟨x⟩).val (r / 2)
  have hOo : IsOpen O := Metric.isOpen_ball
  have hxe : (e ⟨x⟩).val ∈ O := Metric.mem_ball_self (half_pos hr)
  have hOcl : closure O ⊆ W :=
    (closure_minimal Metric.ball_subset_closedBall Metric.isClosed_closedBall).trans
      ((Metric.closedBall_subset_ball (half_lt_self hr)).trans hball)
  let R : Set G := interior (closure O)
  have hRo : IsOpen R := isOpen_interior
  have hxR : (e ⟨x⟩).val ∈ R := interior_maximal subset_closure hOo hxe
  have hRW : R ⊆ W := interior_subset.trans hOcl
  have hRreg : interior (closure R) = R := by
    apply Subset.antisymm
    · exact interior_mono (closure_minimal interior_subset isClosed_closure)
    · exact interior_maximal subset_closure isOpen_interior
  let R' : Set (Ref J) := Ref.val ⁻¹' R
  have hR'img : Ref.val '' R' = R := by
    ext y
    simp only [R', mem_image, mem_preimage]
    exact ⟨fun ⟨_, hy, h⟩ ↦ h ▸ hy, fun hy ↦ ⟨⟨y⟩, hy, rfl⟩⟩
  have hR'reg : IsOpen R' ∧ interior (closure R') = R' :=
    (ref_isRegularOpen_iff J R').mpr (by rw [hR'img]; exact ⟨hRo, hRreg⟩)
  let S' : Set (Ref I) := e ⁻¹' R'
  have hS'reg : IsOpen S' ∧ interior (closure S') = S' := by
    refine ⟨hR'reg.1.preimage e.continuous, ?_⟩
    rw [← e.preimage_closure, ← e.preimage_interior, hR'reg.2]
  have hSimg : IsOpen (Ref.val '' S') := ((ref_isRegularOpen_iff I S').mp hS'reg).1
  refine ⟨Ref.val '' S', ?_, hSimg, ⟨⟨x⟩, hxR, rfl⟩⟩
  rintro y ⟨⟨z⟩, hz, rfl⟩
  exact hRW hz

private def refHomeoToBase {I J : IdealRef} (e : Ref I ≃ₜ Ref J) : G ≃ₜ G where
  toFun x := (e ⟨x⟩).val
  invFun y := (e.symm ⟨y⟩).val
  left_inv x := congrArg Ref.val (e.symm_apply_apply ⟨x⟩)
  right_inv y := congrArg Ref.val (e.apply_symm_apply ⟨y⟩)
  continuous_toFun := ref_homeo_base_continuous e
  continuous_invFun := ref_homeo_base_continuous e.symm

private theorem ref_homeo_translation {I J : IdealRef} (e : Ref I ≃ₜ Ref J) :
    ∃ a : G, ∀ x : Ref I, (e x).val = x.val + a := by
  obtain ⟨a, ha⟩ := VanMill.translations (refHomeoToBase e)
  exact ⟨a, fun x ↦ ha x.val⟩

private theorem ref_not_homeo_of_closed_diff {I J : IdealRef} {A : Set G}
    (hJ : IsClosed (Ref.val ⁻¹' A : Set (Ref J)))
    (hI : ¬ IsClosed (Ref.val ⁻¹' A : Set (Ref I))) :
    IsEmpty (Ref I ≃ₜ Ref J) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨a, ha⟩ := ref_homeo_translation e
  let f : Ref I ≃ₜ Ref J := (refAddRight I (-a)).trans e
  have hf : ∀ x : Ref I, (f x).val = x.val := by
    intro x
    change (e ⟨x.val + -a⟩).val = x.val
    rw [ha ⟨x.val + -a⟩]
    simp only [neg_add_cancel_right]
  have hpre : f ⁻¹' (Ref.val ⁻¹' A) = (Ref.val ⁻¹' A : Set (Ref I)) := by
    ext x
    simp only [mem_preimage, hf]
  exact hI (hpre ▸ hJ.preimage f.continuous)

private theorem ref_preconnected (I : IdealRef) : PreconnectedSpace (Ref I) := by
  rw [preconnectedSpace_iff_clopen]
  intro U hU
  have hreg : IsOpen U ∧ interior (closure U) = U :=
    ⟨hU.isOpen, by rw [hU.isClosed.closure_eq, hU.isOpen.interior_eq]⟩
  have hcreg : IsOpen Uᶜ ∧ interior (closure Uᶜ) = Uᶜ :=
    ⟨hU.compl.isOpen, by rw [hU.compl.isClosed.closure_eq, hU.compl.isOpen.interior_eq]⟩
  have hVo : IsOpen (Ref.val '' U) := ((ref_isRegularOpen_iff I U).mp hreg).1
  have hVc : IsOpen (Ref.val '' Uᶜ) := ((ref_isRegularOpen_iff I Uᶜ).mp hcreg).1
  have hcompl : (Ref.val '' U)ᶜ = Ref.val '' Uᶜ := by
    ext y
    simp only [mem_compl_iff, mem_image]
    constructor
    · intro h
      exact ⟨⟨y⟩, fun hu ↦ h ⟨⟨y⟩, hu, rfl⟩, rfl⟩
    · rintro ⟨⟨z⟩, hz, rfl⟩ ⟨⟨w⟩, hw, hzw⟩
      exact hz ((Ref.ext' hzw) ▸ hw)
  have hclopen : IsClopen (Ref.val '' U) :=
    ⟨isOpen_compl_iff.mp (hcompl ▸ hVc), hVo⟩
  rcases preconnectedSpace_iff_clopen.mp inferInstance _ hclopen with h | h
  · left
    exact image_eq_empty.mp h
  · right
    ext x
    simp only [mem_univ, iff_true]
    have hx : x.val ∈ Ref.val '' U := h.symm ▸ mem_univ x.val
    obtain ⟨y, hy, hyx⟩ := hx
    exact (Ref.ext' hyx) ▸ hy

private theorem ref_connected (I : IdealRef) : ConnectedSpace (Ref I) :=
  { isPreconnected_univ := (ref_preconnected I).isPreconnected_univ
    toNonempty := ⟨⟨0⟩⟩ }

private theorem ref_nontrivial (I : IdealRef) : Nontrivial (Ref I) := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne G
  exact ⟨⟨x⟩, ⟨y⟩, fun h ↦ hxy (congrArg Ref.val h)⟩

private theorem ref_uniquelyHomogeneous (I : IdealRef) : UniquelyHomogeneousSpace (Ref I) := by
  refine ⟨fun x y ↦ ⟨refAddRight I (y.val - x.val), Ref.ext' (add_sub_cancel x.val y.val), ?_⟩⟩
  intro e he
  obtain ⟨a, ha⟩ := ref_homeo_translation e
  have hxa : a = y.val - x.val := by
    have h1 := ha x
    rw [he] at h1
    exact eq_sub_of_add_eq' h1.symm
  ext z
  exact Ref.ext' ((ha z).trans (by rw [hxa]; rfl))

private theorem ref_abelian (I : IdealRef) : AbelianHomeomorphismGroup (Ref I) := by
  refine ⟨fun e f ↦ ?_⟩
  obtain ⟨a, ha⟩ := ref_homeo_translation e
  obtain ⟨b, hb⟩ := ref_homeo_translation f
  ext x
  exact Ref.ext' (by change (f (e x)).val = (e (f x)).val; rw [hb, ha, ha, hb, add_right_comm])

private theorem ref_torsion (I : IdealRef) : TorsionHomeomorphismGroup (Ref I) := by
  refine ⟨fun e ↦ ⟨2, by decide, funext fun x ↦ ?_⟩⟩
  obtain ⟨a, ha⟩ := ref_homeo_translation e
  exact Ref.ext' (by
    change (e (e x)).val = x.val
    rw [ha, ha, add_assoc, VanMill.boolean, add_zero])

private theorem ref_bihomogeneous (I : IdealRef) : BihomogeneousSpace (Ref I) := by
  refine ⟨fun x y ↦ ⟨refAddRight I (x.val + y.val), Ref.ext' ?_, Ref.ext' ?_⟩⟩
  · change x.val + (x.val + y.val) = y.val
    rw [← add_assoc, VanMill.boolean, zero_add]
  · change y.val + (x.val + y.val) = x.val
    rw [add_comm x.val y.val, ← add_assoc, VanMill.boolean, zero_add]

private theorem ref_not_countableHomeo (I : IdealRef) :
    ¬ CountableHomeomorphismGroup (Ref I) := by
  intro hc
  have : Countable (Ref I ≃ₜ Ref I) := hc.out
  have hG : Countable G :=
    Function.Injective.countable (f := fun a : G ↦ refAddRight I a) fun a b h ↦ by
      have h0 := congrArg (fun e : Ref I ≃ₜ Ref I ↦ (e ⟨0⟩).val) h
      simpa only [refAddRight, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, zero_add] using h0
  exact VanMillProfile.not_countable (G := G) hG

private theorem ref_not_regular (I : IdealRef) : ¬ RegularSpace (Ref I) := by
  intro hreg
  let : MetricSpace G := metrizableSpaceMetric G
  have hseq : ∀ n : ℕ, ∃ x : G, x ∈ Metric.ball (0 : G) (1 / (n + 1 : ℝ)) ∧ x ≠ 0 := by
    intro n
    have hunc := g_uncountable_open (Metric.isOpen_ball (x := (0 : G)) (ε := 1 / (n + 1 : ℝ)))
      ⟨0, Metric.mem_ball_self (by positivity)⟩
    by_contra! h
    have hsub : Metric.ball (0 : G) (1 / (n + 1 : ℝ)) ⊆ {0} := fun x hx ↦ h x hx
    exact hunc ((countable_singleton 0).mono hsub)
  choose u hu hune using hseq
  have htend : Tendsto u atTop (𝓝 (0 : G)) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun n hn ↦ lt_trans (Metric.mem_ball.mp (hu n)) (lt_of_le_of_lt ?_ hN)⟩
    have h1 : (N + 1 : ℝ) ≤ n + 1 := by exact_mod_cast Nat.add_le_add_right hn 1
    exact one_div_le_one_div_of_le (by positivity) h1
  have hcl : IsClosed (Ref.val ⁻¹' range u : Set (Ref I)) :=
    ref_isClosed_of_mem I (I.seq_mem htend)
  have h0 : (⟨0⟩ : Ref I) ∉ (Ref.val ⁻¹' range u : Set (Ref I)) := by
    rintro ⟨n, hn⟩
    exact hune n hn
  have hnhd : (Ref.val ⁻¹' range u : Set (Ref I))ᶜ ∈ 𝓝 (⟨0⟩ : Ref I) :=
    hcl.isOpen_compl.mem_nhds h0
  obtain ⟨K, ⟨hKmem, hKcl⟩, hKsub⟩ :=
    (@closed_nhds_basis (Ref I) _ hreg (⟨0⟩ : Ref I)).mem_iff.mp hnhd
  let U : Set (Ref I) := interior K
  let W : Set (Ref I) := Kᶜ
  have hUo : IsOpen U := isOpen_interior
  have hWo : IsOpen W := hKcl.isOpen_compl
  have h0U : (⟨0⟩ : Ref I) ∈ U := mem_interior_iff_mem_nhds.mpr hKmem
  have hsubW : (Ref.val ⁻¹' range u : Set (Ref I)) ⊆ W := fun z hz hzK ↦ hKsub hzK hz
  have hdisj : Disjoint U W := disjoint_left.mpr fun _ h1 h2 ↦ h2 (interior_subset h1)
  obtain ⟨V₁, hV₁o, h0V₁, hI₁⟩ := hUo ⟨0⟩ h0U
  obtain ⟨N, hN⟩ := (htend.eventually (hV₁o.mem_nhds h0V₁)).exists
  have huW : (⟨u N⟩ : Ref I) ∈ W := hsubW ⟨N, rfl⟩
  obtain ⟨V₂, hV₂o, huV₂, hI₂⟩ := hWo ⟨u N⟩ huW
  have hunc := g_uncountable_open (hV₁o.inter hV₂o) ⟨u N, hN, huV₂⟩
  have hc : ((V₁ \ (Ref.val '' U)) ∪ (V₂ \ (Ref.val '' W))).Countable :=
    (I.countable hI₁).union (I.countable hI₂)
  have hne : ((V₁ ∩ V₂) \ ((V₁ \ (Ref.val '' U)) ∪ (V₂ \ (Ref.val '' W)))).Nonempty := by
    by_contra hem
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hem
    exact hunc (hc.mono hem)
  obtain ⟨p, ⟨hp₁, hp₂⟩, hpnot⟩ := hne
  rw [mem_union, not_or] at hpnot
  have hpU : p ∈ Ref.val '' U := by by_contra hn; exact hpnot.1 ⟨hp₁, hn⟩
  have hpW : p ∈ Ref.val '' W := by by_contra hn; exact hpnot.2 ⟨hp₂, hn⟩
  obtain ⟨a, haU, rfl⟩ := hpU
  obtain ⟨b, hbW, hab⟩ := hpW
  exact disjoint_left.mp hdisj haU ((Ref.ext' hab.symm) ▸ hbW)

private theorem ref_not_metrizable (I : IdealRef) : ¬ MetrizableSpace (Ref I) := by
  intro hm
  exact ref_not_regular I inferInstance

private theorem ref_not_admitsGroup (I : IdealRef) :
    ¬ AdmitsTopologicalGroupStructure (Ref I) := by
  rintro ⟨_, _⟩
  have := ref_t2 I
  exact ref_not_regular I inferInstance

private theorem ref_compact_finite (I : IdealRef) {K : Set (Ref I)} (hK : IsCompact K) :
    K.Finite := by
  by_contra hinf
  let : MetricSpace G := metrizableSpaceMetric G
  have hKimg : IsCompact (Ref.val '' K) := hK.image (continuous_ref_val I)
  have hKinf : (Ref.val '' K).Infinite :=
    Set.Infinite.image ((Ref.val_injective I).injOn) hinf
  let e : ℕ ↪ Ref.val '' K := hKinf.to_subtype.natEmbedding _
  obtain ⟨p, _, φ, hφmono, hφlim⟩ :=
    hKimg.isSeqCompact (fun n ↦ (e n).property)
  let v : ℕ → G := fun n ↦ (e (φ n)).val
  have hvinj : Injective v := fun a b h ↦
    hφmono.injective (e.injective (Subtype.ext h))
  have hmemI : range v ∈ I.sets := I.seq_mem hφlim
  have hcl : IsClosed (Ref.val ⁻¹' range v : Set (Ref I)) := ref_isClosed_of_mem I hmemI
  have hsub : (Ref.val ⁻¹' range v : Set (Ref I)) ⊆ K := by
    rintro x ⟨n, hn⟩
    obtain ⟨k, hk, hkx⟩ := (e (φ n)).property
    exact (Ref.ext' (hkx.trans hn)) ▸ hk
  have hcomp : IsCompact (Ref.val ⁻¹' range v : Set (Ref I)) := hK.of_isClosed_subset hcl hsub
  have hdisc : IsDiscrete (Ref.val ⁻¹' range v : Set (Ref I)) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro x hx
    refine ⟨Ref.val ⁻¹' (range v \ {x.val})ᶜ,
      ref_isOpen_of_compl_mem I (I.subset_mem sdiff_subset hmemI), ?_⟩
    ext y
    simp only [mem_inter_iff, mem_preimage, mem_compl_iff, Set.mem_sdiff, mem_singleton_iff,
      not_and, not_not]
    constructor
    · rintro ⟨hy1, hy2⟩
      exact Ref.ext' (hy1 hy2)
    · rintro rfl
      exact ⟨fun _ ↦ rfl, hx⟩
  have hfin : (Ref.val ⁻¹' range v : Set (Ref I)).Finite := hcomp.finite hdisc
  have hinf' : (Ref.val ⁻¹' range v : Set (Ref I)).Infinite :=
    Set.infinite_of_injective_forall_mem (f := fun n ↦ (⟨v n⟩ : Ref I))
      (fun a b h ↦ hvinj (congrArg Ref.val h)) (fun n ↦ ⟨n, rfl⟩)
  exact hinf' hfin

private theorem ref_not_compact (I : IdealRef) : ¬ CompactSpace (Ref I) := by
  intro hc
  have hfin : (univ : Set (Ref I)).Finite := ref_compact_finite I isCompact_univ
  have : Finite (Ref I) := Set.finite_univ_iff.mp hfin
  have hGfin : Finite G := Finite.of_equiv (Ref I) (Ref.equivG I)
  exact VanMillProfile.not_countable (G := G) inferInstance

private theorem ref_not_compactOpenHomeoGroup (I : IdealRef) :
    ¬ CompactOpenHomeoGroup (Ref I) := by
  intro hcog
  let : TopologicalSpace (Ref I ≃ₜ Ref I) := compactOpenHomeoTopology (Ref I)
  have hcont_to : Continuous (fun e : Ref I ≃ₜ Ref I ↦ e ⟨0⟩) := by
    have h1 : Continuous (fun e : Ref I ≃ₜ Ref I ↦ e.toContinuousMap) := continuous_induced_dom
    exact (continuous_eval_const (F := C(Ref I, Ref I)) (⟨0⟩ : Ref I)).comp h1
  have hcont_inv : Continuous (fun x : Ref I ↦ refAddRight I x.val) := by
    rw [continuous_induced_rng]
    rw [continuous_iff_continuousAt]
    intro x
    rw [ContinuousAt, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK U hUo hmap
    have hKfin : K.Finite := ref_compact_finite I hK
    have hmem : ∀ y ∈ K, x ∈ (fun z : Ref I ↦ (⟨y.val + z.val⟩ : Ref I)) ⁻¹' U := by
      intro y hy
      exact hmap hy
    have hopen : ∀ y ∈ K, IsOpen ((fun z : Ref I ↦ (⟨y.val + z.val⟩ : Ref I)) ⁻¹' U) := by
      intro y _
      have heq : (fun z : Ref I ↦ (⟨y.val + z.val⟩ : Ref I)) =
          (fun z : Ref I ↦ (⟨z.val + y.val⟩ : Ref I)) := by
        funext z
        exact Ref.ext' (add_comm y.val z.val)
      rw [heq]
      exact hUo.preimage (ref_add_continuous I y.val)
    have hnhd : (⋂ y ∈ K, (fun z : Ref I ↦ (⟨y.val + z.val⟩ : Ref I)) ⁻¹' U) ∈ 𝓝 x :=
      (hKfin.isOpen_biInter hopen).mem_nhds (mem_iInter₂.mpr hmem)
    filter_upwards [hnhd] with z hz y hy
    exact mem_iInter₂.mp hz y hy
  let ev : (Ref I ≃ₜ Ref I) ≃ₜ Ref I :=
    { toFun := fun e ↦ e ⟨0⟩
      invFun := fun x ↦ refAddRight I x.val
      left_inv := fun e ↦ by
        obtain ⟨a, ha⟩ := ref_homeo_translation e
        ext z
        exact Ref.ext' (by
          change z.val + (e ⟨0⟩).val = (e z).val
          rw [ha ⟨0⟩, ha z, zero_add])
      right_inv := fun x ↦ Ref.ext' (zero_add x.val)
      continuous_toFun := hcont_to
      continuous_invFun := hcont_inv }
  have hgrp : AdmitsTopologicalGroupStructure (Ref I) := by
    have hco_grp : AdmitsTopologicalGroupStructure (Ref I ≃ₜ Ref I) := by
      refine ⟨inferInstance, ?_⟩
      exact {
        continuous_mul := by
          have heq : (fun p : (Ref I ≃ₜ Ref I) × (Ref I ≃ₜ Ref I) ↦ p.1 * p.2) =
              (fun p ↦ p.2.trans p.1) := rfl
          rw [heq]
          exact hcog.continuous_comp.comp continuous_swap
        continuous_inv := hcog.continuous_symm }
    exact (Homeomorph.admitsTopologicalGroupStructure_iff ev).mp hco_grp
  exact ref_not_admitsGroup I hgrp

private theorem ref_not_slh (I : IdealRef) : ¬ StronglyLocallyHomogeneousSpace (Ref I) := by
  intro hslh
  have := ref_t2 I
  have := ref_uniquelyHomogeneous I
  have hdis : DiscreteTopology (Ref I) := slh_uniquelyHomogeneous_t0_discrete
  have := ref_connected I
  have := ref_nontrivial I
  exact VanMillProfile.not_discrete (G := Ref I) hdis

private theorem ref_not_hfpp (I : IdealRef) : ¬ HomeomorphismFixedPointProperty (Ref I) := by
  intro hf
  have := ref_uniquelyHomogeneous I
  have := ref_nontrivial I
  exact not_subsingleton (Ref I) uniquelyHomogeneous_hfpp_subsingleton

private theorem not_cdh_of_separable_uncountable_torsion {X : Type*} [TopologicalSpace X]
    [SeparableSpace X] [TorsionHomeomorphismGroup X] (hunc : ¬ Countable X) :
    ¬ CountableDenseHomogeneousSpace X := by
  intro hcdh
  obtain ⟨D, hDc, hDd⟩ := SeparableSpace.exists_countable_dense (α := X)
  obtain ⟨p, hp⟩ : ∃ p : X, p ∉ D := by
    by_contra! hall
    exact hunc (countable_univ_iff.mp (hDc.mono fun x _ ↦ hall x))
  obtain ⟨e, he⟩ := hcdh.out D (insert p D) hDc hDd (hDc.insert p) (hDd.mono (subset_insert p D))
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out e
  have hmono : ∀ k : ℕ, D ⊆ (e : X → X)^[k] '' D := by
    intro k
    induction k with
    | zero => simp only [iterate_zero, id_eq, image_id_eq, Std.le_refl]
    | succ k ih =>
      rw [Function.iterate_succ', Set.image_comp]
      exact (subset_insert p D).trans (he ▸ image_mono ih)
  have hp_in : p ∈ (e : X → X)^[n] '' D := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
    rw [Function.iterate_succ', Set.image_comp]
    have hp1 : p ∈ e '' D := he ▸ mem_insert p D
    exact (image_mono (hmono k)) hp1
  rw [hiter, Set.image_id] at hp_in
  exact hp hp_in

/-! ### Three families of ideals on `VanMill.Carrier` -/

/-- The ideal of all countable subsets. -/
private def I_cc : IdealRef where
  sets := {A : Set G | A.Countable}
  empty_mem := countable_empty
  subset_mem hsub hA := hA.mono hsub
  union_mem hA hB := hA.union hB
  add_mem _ hA := hA.image _
  countable hA := hA
  seq_mem _ := countable_range _

private theorem ref_I_cc_not_separable : ¬ SeparableSpace (Ref I_cc) := by
  rintro ⟨D, hDc, hDd⟩
  have hcl : IsClosed D := by
    have heq : D = Ref.val ⁻¹' (Ref.val '' D) := (preimage_image_eq D (Ref.val_injective I_cc)).symm
    rw [heq]
    exact ref_isClosed_of_mem I_cc (hDc.image Ref.val)
  have huniv : D = univ := hcl.closure_eq.symm.trans hDd.closure_eq
  have hG : Countable G := by
    have : Countable (Ref I_cc) := countable_univ_iff.mp (huniv ▸ hDc)
    exact Function.Injective.countable (f := (Ref.equivG I_cc).symm)
      (Ref.equivG I_cc).symm.injective
  exact VanMillProfile.not_countable (G := G) hG

private theorem ref_I_cc_cdh : CountableDenseHomogeneousSpace (Ref I_cc) :=
  ⟨fun D _ hDc hDd _ _ ↦ (ref_I_cc_not_separable ⟨D, hDc, hDd⟩).elim⟩

/-- The ideal of subsets with countable base-topology closure. -/
private def I_sep : IdealRef where
  sets := {A : Set G | (closure A).Countable}
  empty_mem := by simp only [mem_ofPred_eq, finite_empty, Finite.isClosed, IsClosed.closure_eq,
      countable_empty]
  subset_mem hsub hA := hA.mono (closure_mono hsub)
  union_mem {A B} hA hB := by
    change (closure (A ∪ B)).Countable
    rw [closure_union]
    exact hA.union hB
  add_mem {A} a hA := by
    change (closure ((fun x ↦ x + a) '' A)).Countable
    have heq : closure ((fun x ↦ x + a) '' A) = (fun x ↦ x + a) '' closure A :=
      ((Homeomorph.addRight a).image_closure A).symm
    rw [heq]
    exact hA.image _
  countable hA := hA.mono subset_closure
  seq_mem {u p} htend := by
    change (closure (range u)).Countable
    have hsub : closure (range u) ⊆ insert p (range u) :=
      closure_minimal (subset_insert p _) htend.isCompact_insert_range.isClosed
    exact ((countable_range u).insert p).mono hsub

private theorem ref_separable_of_le_sep {I : IdealRef} (hle : I.sets ⊆ I_sep.sets) :
    SeparableSpace (Ref I) := by
  obtain ⟨D, hDc, hDd⟩ := SeparableSpace.exists_countable_dense (α := G)
  refine ⟨Ref.val ⁻¹' D, hDc.preimage (Ref.val_injective I), ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨V, hVo, hxV, hI⟩ := hUo x hxU
  have hclC : (closure (V \ (Ref.val '' U))).Countable := hle hI
  let O : Set G := V \ closure (V \ (Ref.val '' U))
  have hOo : IsOpen O := hVo.sdiff isClosed_closure
  have hOne : O.Nonempty := by
    by_contra hem
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hem
    exact g_uncountable_open hVo ⟨x.val, hxV⟩ (hclC.mono hem)
  obtain ⟨d, hdO, hdD⟩ := dense_iff_inter_open.mp hDd O hOo hOne
  have hdU : d ∈ Ref.val '' U := by
    by_contra hn
    exact hdO.2 (subset_closure ⟨hdO.1, hn⟩)
  obtain ⟨u, huU, rfl⟩ := hdU
  exact ⟨u, huU, hdD⟩

/-- Cantor–Bendixson derived set in the base topology of `G`. -/
private def cbDeriv (S : Set G) : Set G :=
  {x ∈ S | x ∈ closure (S \ {x})}

private theorem cbDeriv_mono {S T : Set G} (h : S ⊆ T) : cbDeriv S ⊆ cbDeriv T :=
  fun _ hx ↦ ⟨h hx.1, closure_mono (sdiff_subset_sdiff_left h) hx.2⟩

private theorem cbDeriv_empty : cbDeriv ∅ = ∅ := by
  ext x; simp only [cbDeriv, mem_empty_iff_false, not_false_eq_true, sdiff_singleton_eq_self,
      finite_empty, Finite.isClosed, IsClosed.closure_eq, and_self, ofPred_false]

private theorem isClosed_cbDeriv {S : Set G} (hS : IsClosed S) : IsClosed (cbDeriv S) := by
  rw [← closure_subset_iff_isClosed]
  intro x hx
  have hxS : x ∈ S := hS.closure_subset (closure_mono (fun _ (h : _ ∈ cbDeriv S) ↦ h.1) hx)
  refine ⟨hxS, mem_closure_iff.mpr fun U hUo hxU ↦ ?_⟩
  obtain ⟨y, hyU, hy⟩ := mem_closure_iff.mp hx U hUo hxU
  by_cases hxy : y = x
  · subst hxy
    exact mem_closure_iff.mp hy.2 U hUo hxU
  · exact ⟨y, hyU, hy.1, hxy⟩

private theorem cbDeriv_union_of_isClosed {S T : Set G} (hS : IsClosed S) (hT : IsClosed T) :
    cbDeriv (S ∪ T) = cbDeriv S ∪ cbDeriv T := by
  apply Subset.antisymm
  · rintro x ⟨_, hcl⟩
    rw [union_sdiff_distrib, closure_union] at hcl
    rcases hcl with h1 | h2
    · exact Or.inl ⟨hS.closure_subset (closure_mono sdiff_subset h1), h1⟩
    · exact Or.inr ⟨hT.closure_subset (closure_mono sdiff_subset h2), h2⟩
  · exact union_subset (cbDeriv_mono subset_union_left) (cbDeriv_mono subset_union_right)

private theorem isClosed_cbIter (n : ℕ) {S : Set G} (hS : IsClosed S) :
    IsClosed (cbDeriv^[n] S) := by
  induction n with
  | zero => exact hS
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact isClosed_cbDeriv ih

private theorem cbIter_mono (n : ℕ) {S T : Set G} (h : S ⊆ T) :
    cbDeriv^[n] S ⊆ cbDeriv^[n] T := by
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
    exact cbDeriv_mono ih

private theorem cbIter_union_of_isClosed (n : ℕ) {S T : Set G} (hS : IsClosed S) (hT : IsClosed T) :
    cbDeriv^[n] (S ∪ T) = cbDeriv^[n] S ∪ cbDeriv^[n] T := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', Function.iterate_succ_apply',
      ih]
    exact cbDeriv_union_of_isClosed (isClosed_cbIter n hS) (isClosed_cbIter n hT)

private theorem cbIter_empty (n : ℕ) : cbDeriv^[n] ∅ = ∅ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    exact cbDeriv_empty

private theorem cbDeriv_image_homeo (e : G ≃ₜ G) (S : Set G) :
    cbDeriv (e '' S) = e '' cbDeriv S := by
  ext y
  obtain ⟨x, rfl⟩ := e.surjective y
  constructor
  · rintro ⟨hx, hcl⟩
    refine ⟨x, ⟨?_, ?_⟩, rfl⟩
    · obtain ⟨z, hz, hzx⟩ := hx
      exact (e.injective hzx) ▸ hz
    · have h1 : (e '' S) \ {e x} = e '' (S \ {x}) := by
        ext w
        obtain ⟨u, rfl⟩ := e.surjective w
        simp only [Set.mem_sdiff, mem_image, e.injective.eq_iff, exists_eq_right, mem_singleton_iff]
      rw [h1, ← e.image_closure] at hcl
      obtain ⟨z, hz, hzx⟩ := hcl
      exact (e.injective hzx) ▸ hz
  · rintro ⟨z, ⟨hzS, hzcl⟩, hzx⟩
    have heq : z = x := e.injective hzx
    subst heq
    refine ⟨⟨z, hzS, rfl⟩, ?_⟩
    have h1 : (e '' S) \ {e z} = e '' (S \ {z}) := by
      ext w
      obtain ⟨u, rfl⟩ := e.surjective w
      simp only [Set.mem_sdiff, mem_image, e.injective.eq_iff, exists_eq_right, mem_singleton_iff]
    rw [h1, ← e.image_closure]
    exact ⟨z, hzcl, rfl⟩

private theorem cbIter_image_homeo (n : ℕ) (e : G ≃ₜ G) (S : Set G) :
    cbDeriv^[n] (e '' S) = e '' cbDeriv^[n] S := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih, cbDeriv_image_homeo]

private theorem cbIter_inter_open (n : ℕ) {V S : Set G} (hV : IsOpen V) :
    V ∩ cbDeriv^[n] (closure (V ∩ S)) = V ∩ cbDeriv^[n] (closure S) := by
  induction n with
  | zero =>
    apply Subset.antisymm
    · exact inter_subset_inter_right V (closure_mono inter_subset_right)
    · rintro x ⟨hxV, hxcl⟩
      refine ⟨hxV, mem_closure_iff.mpr fun U hUo hxU ↦ ?_⟩
      obtain ⟨y, ⟨hyU, hyV⟩, hyS⟩ :=
        mem_closure_iff.mp hxcl (U ∩ V) (hUo.inter hV) ⟨hxU, hxV⟩
      exact ⟨y, hyU, hyV, hyS⟩
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
    have hstep : ∀ A B : Set G, V ∩ A = V ∩ B → V ∩ cbDeriv A = V ∩ cbDeriv B := by
      intro A B hAB
      ext x
      constructor
      · rintro ⟨hxV, hxA, hxcl⟩
        have hxB : x ∈ B := ((Set.ext_iff.mp hAB x).mp ⟨hxV, hxA⟩).2
        refine ⟨hxV, hxB, mem_closure_iff.mpr fun U hUo hxU ↦ ?_⟩
        obtain ⟨y, ⟨hyU, hyV⟩, hyA, hyne⟩ :=
          mem_closure_iff.mp hxcl (U ∩ V) (hUo.inter hV) ⟨hxU, hxV⟩
        have hyB : y ∈ B := ((Set.ext_iff.mp hAB y).mp ⟨hyV, hyA⟩).2
        exact ⟨y, hyU, hyB, hyne⟩
      · rintro ⟨hxV, hxB, hxcl⟩
        have hxA : x ∈ A := ((Set.ext_iff.mp hAB x).mpr ⟨hxV, hxB⟩).2
        refine ⟨hxV, hxA, mem_closure_iff.mpr fun U hUo hxU ↦ ?_⟩
        obtain ⟨y, ⟨hyU, hyV⟩, hyB, hyne⟩ :=
          mem_closure_iff.mp hxcl (U ∩ V) (hUo.inter hV) ⟨hxU, hxV⟩
        have hyA : y ∈ A := ((Set.ext_iff.mp hAB y).mpr ⟨hyV, hyB⟩).2
        exact ⟨y, hyU, hyA, hyne⟩
    exact hstep _ _ ih

private theorem cbDeriv_singleton (p : G) : cbDeriv {p} = ∅ := by
  ext x
  simp only [cbDeriv, mem_ofPred_eq, mem_singleton_iff, mem_empty_iff_false, iff_false, not_and]
  rintro rfl
  simp only [_root_.sdiff_self, bot_eq_empty, finite_empty, Finite.isClosed, IsClosed.closure_eq,
      mem_empty_iff_false, not_false_eq_true]

private theorem cbDeriv_insert_seq {u : ℕ → G} {p : G} (htend : Tendsto u atTop (𝓝 p)) :
    cbDeriv (insert p (range u)) ⊆ {p} := by
  rintro x ⟨hx, hxcl⟩
  by_contra hxp
  obtain ⟨U, V, hUo, hVo, hxU, hpV, hdisj⟩ := t2_separation hxp
  obtain ⟨N, hN⟩ := eventually_atTop.mp (htend.eventually (hVo.mem_nhds hpV))
  have hfin : (U ∩ (insert p (range u) \ {x})).Finite := by
    have hsub : U ∩ (insert p (range u) \ {x}) ⊆ u '' Iio N := by
      rintro y ⟨hyU, hyins, _⟩
      rcases hyins with rfl | ⟨n, rfl⟩
      · exact (disjoint_left.mp hdisj hyU hpV).elim
      · refine ⟨n, ?_, rfl⟩
        by_contra hge
        exact disjoint_left.mp hdisj hyU (hN n (le_of_not_gt hge))
    exact ((finite_Iio N).image u).subset hsub
  have hopen : IsOpen (U \ (U ∩ (insert p (range u) \ {x}))) := hUo.sdiff hfin.isClosed
  have hxmem : x ∈ U \ (U ∩ (insert p (range u) \ {x})) := ⟨hxU, fun h ↦ h.2.2 rfl⟩
  obtain ⟨y, ⟨hyU, hynot⟩, hyin⟩ := mem_closure_iff.mp hxcl _ hopen hxmem
  exact hynot ⟨hyU, hyin⟩

/-- The ideal of subsets whose base closure is countable and has empty `(n + 2)`-th
Cantor–Bendixson derived set. -/
private def I_cb (n : ℕ) : IdealRef where
  sets := {A : Set G | (closure A).Countable ∧ cbDeriv^[n + 2] (closure A) = ∅}
  empty_mem := ⟨by simp, by rw [closure_empty]; exact cbIter_empty (n + 2)⟩
  subset_mem hsub hA :=
    ⟨hA.1.mono (closure_mono hsub),
      subset_empty_iff.mp ((cbIter_mono (n + 2) (closure_mono hsub)).trans hA.2.subset)⟩
  union_mem {A B} hA hB := by
    change (closure (A ∪ B)).Countable ∧ cbDeriv^[n + 2] (closure (A ∪ B)) = ∅
    rw [closure_union]
    refine ⟨hA.1.union hB.1, ?_⟩
    rw [cbIter_union_of_isClosed (n + 2) isClosed_closure isClosed_closure, hA.2, hB.2, union_empty]
  add_mem {A} a hA := by
    change (closure ((fun x ↦ x + a) '' A)).Countable ∧
      cbDeriv^[n + 2] (closure ((fun x ↦ x + a) '' A)) = ∅
    have heq : closure ((fun x ↦ x + a) '' A) = (Homeomorph.addRight a) '' closure A :=
      ((Homeomorph.addRight a).image_closure A).symm
    rw [heq]
    refine ⟨hA.1.image _, ?_⟩
    rw [cbIter_image_homeo (n + 2) (Homeomorph.addRight a), hA.2, image_empty]
  countable hA := hA.1.mono subset_closure
  seq_mem {u p} htend := by
    change (closure (range u)).Countable ∧ cbDeriv^[n + 2] (closure (range u)) = ∅
    have hcl : closure (range u) ⊆ insert p (range u) :=
      closure_minimal (subset_insert p _) htend.isCompact_insert_range.isClosed
    refine ⟨((countable_range u).insert p).mono hcl, ?_⟩
    have h2 : cbDeriv^[2] (closure (range u)) = ∅ := by
      have hsub1 : cbDeriv (closure (range u)) ⊆ {p} :=
        (cbDeriv_mono hcl).trans (cbDeriv_insert_seq htend)
      have hsub2 : cbDeriv (cbDeriv (closure (range u))) ⊆ ∅ :=
        (cbDeriv_mono hsub1).trans (cbDeriv_singleton p).subset
      exact subset_empty_iff.mp hsub2
    have hiter : cbDeriv^[n + 2] (closure (range u)) =
        cbDeriv^[n] (cbDeriv^[2] (closure (range u))) := by
      rw [Function.iterate_add_apply]
    rw [hiter, h2, cbIter_empty]

private theorem I_cb_le_sep (n : ℕ) : (I_cb n).sets ⊆ I_sep.sets := fun _ h ↦ h.1

/-- Geometric sequence converging to `p` inside `Metric.ball p ε` with pairwise disjoint balls of
radius `dist (q n) p / 3` avoiding `p`. -/
private theorem exists_geom_seq_balls :
    let _ : MetricSpace G := metrizableSpaceMetric G
    ∀ (p : G) (ε : ℝ), 0 < ε →
      ∃ q : ℕ → G,
        (∀ n, q n ≠ p) ∧
        (∀ n, dist (q n) p < ε / 4) ∧
        Tendsto q atTop (𝓝 p) ∧
        (∀ i j, i ≠ j →
          Disjoint (Metric.ball (q i) (dist (q i) p / 3))
            (Metric.ball (q j) (dist (q j) p / 3))) ∧
        (∀ n, p ∉ Metric.ball (q n) (dist (q n) p / 3)) := by
  intro _ p ε hε
  have pick : ∀ r : ℝ, 0 < r → ∃ q : G, q ∈ Metric.ball p r ∧ q ≠ p := by
    intro r hr
    by_contra! h
    exact g_uncountable_open Metric.isOpen_ball ⟨p, Metric.mem_ball_self hr⟩
      ((countable_singleton p).mono fun x hx ↦ h x hx)
  have step : ∀ prev : G × ℝ, 0 < prev.2 →
      ∃ next : G × ℝ, next.1 ≠ p ∧ 0 < next.2 ∧
        dist next.1 p < prev.2 / 4 ∧ next.2 = dist next.1 p := by
    intro prev hprev
    obtain ⟨q, hq, hne⟩ := pick (prev.2 / 4) (by linarith)
    exact ⟨(q, dist q p), hne, dist_pos.mpr hne, Metric.mem_ball.mp hq, rfl⟩
  let r₀ : ℝ := min ε 1
  have hr₀ : 0 < r₀ := lt_min hε one_pos
  have build : ∃ q : ℕ → G,
      (∀ n, q n ≠ p) ∧ (∀ n, dist (q n) p < r₀ / 4) ∧
      (∀ n, dist (q (n + 1)) p < dist (q n) p / 4) := by
    let S := {x : G × ℝ // 0 < x.2}
    have stepS : ∀ s : S, ∃ t : S, t.val.1 ≠ p ∧ dist t.val.1 p < s.val.2 / 4 ∧
        t.val.2 = dist t.val.1 p := by
      intro s
      obtain ⟨next, hne, hpos, hlt, heq⟩ := step s.val s.property
      exact ⟨⟨next, hpos⟩, hne, hlt, heq⟩
    choose f hf using stepS
    obtain ⟨q₀, hq₀, hne₀⟩ := pick (r₀ / 4) (by positivity)
    let seq : ℕ → S := Nat.rec ⟨(q₀, dist q₀ p), dist_pos.mpr hne₀⟩ (fun _ s ↦ f s)
    have hrad : ∀ n, (seq n).val.2 = dist (seq n).val.1 p := by
      intro n
      cases n with
      | zero => rfl
      | succ n => exact (hf (seq n)).2.2
    have hne : ∀ n, (seq n).val.1 ≠ p := by
      intro n
      cases n with
      | zero => exact hne₀
      | succ n => exact (hf (seq n)).1
    have hdec : ∀ n, dist (seq (n + 1)).val.1 p < dist (seq n).val.1 p / 4 := by
      intro n
      have h1 := (hf (seq n)).2.1
      rwa [hrad n] at h1
    have hlt0 : ∀ n, dist (seq n).val.1 p < r₀ / 4 := by
      intro n
      induction n with
      | zero => exact Metric.mem_ball.mp hq₀
      | succ n ihn =>
        have h1 := hdec n
        have hpos : 0 ≤ dist (seq n).val.1 p := dist_nonneg
        linarith
    exact ⟨fun n ↦ (seq n).val.1, hne, hlt0, hdec⟩
  obtain ⟨q, hqne, hq0, hqdec⟩ := build
  have hq_pos : ∀ n, 0 < dist (q n) p := fun n ↦ dist_pos.mpr (hqne n)
  have hq_bound : ∀ n, dist (q n) p ≤ (1 / 4 : ℝ) ^ n * dist (q 0) p := by
    intro n
    induction n with
    | zero => simp only [one_div, pow_zero, one_mul, Std.le_refl]
    | succ n ihn =>
      have h1 := hqdec n
      calc dist (q (n + 1)) p ≤ dist (q n) p / 4 := h1.le
        _ ≤ ((1 / 4 : ℝ) ^ n * dist (q 0) p) / 4 := by linarith
        _ = (1 / 4 : ℝ) ^ (n + 1) * dist (q 0) p := by ring
  have hq_tend : Tendsto q atTop (𝓝 p) := by
    rw [Metric.tendsto_atTop]
    intro δ hδ
    have ht0 : Tendsto (fun n : ℕ ↦ (1 / 4 : ℝ) ^ n) atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
    have ht : Tendsto (fun n : ℕ ↦ (1 / 4 : ℝ) ^ n * dist (q 0) p) atTop (𝓝 0) := by
      simpa only [one_div, inv_pow, zero_mul] using ht0.mul_const (dist (q 0) p)
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp ht δ hδ
    refine ⟨N, fun n hn ↦ lt_of_le_of_lt (hq_bound n) ?_⟩
    have h1 := hN n hn
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (mul_nonneg (by positivity) dist_nonneg)] at h1
    exact h1
  have hdisj_ball : ∀ i j : ℕ, i ≠ j →
      Disjoint (Metric.ball (q i) (dist (q i) p / 3))
        (Metric.ball (q j) (dist (q j) p / 3)) := by
    have hlt : ∀ i j : ℕ, i < j →
        Disjoint (Metric.ball (q i) (dist (q i) p / 3))
          (Metric.ball (q j) (dist (q j) p / 3)) := by
      intro i j hij
      have hle : dist (q j) p < dist (q i) p / 4 := by
        have hmono : ∀ m, dist (q (i + 1 + m)) p ≤ dist (q (i + 1)) p := by
          intro m
          induction m with
          | zero => simp only [add_zero, Std.le_refl]
          | succ m ihm =>
            have h1 := hqdec (i + 1 + m)
            have h2 := hq_pos (i + 1 + m)
            rw [← Nat.add_assoc]
            linarith
        obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hij
        have h1 := hmono m
        have h2 := hqdec i
        linarith
      rw [disjoint_left]
      intro x hxi hxj
      have d1 : dist x (q i) < dist (q i) p / 3 := Metric.mem_ball.mp hxi
      have d2 : dist x (q j) < dist (q j) p / 3 := Metric.mem_ball.mp hxj
      have d3 : dist (q i) p ≤ dist (q i) (q j) + dist (q j) p := dist_triangle _ _ _
      have d4 : dist (q i) (q j) ≤ dist (q i) x + dist x (q j) := dist_triangle _ _ _
      rw [dist_comm (q i) x] at d4
      linarith [hq_pos i]
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact hlt i j h
    · exact (hlt j i h).symm
  have hp_not_ball : ∀ n, p ∉ Metric.ball (q n) (dist (q n) p / 3) := by
    intro n hp
    have h1 : dist p (q n) < dist (q n) p / 3 := Metric.mem_ball.mp hp
    rw [dist_comm] at h1
    linarith [hq_pos n]
  exact ⟨q, hqne, fun n ↦ lt_of_lt_of_le (hq0 n) (by linarith [min_le_left ε 1]),
    hq_tend, hdisj_ball, hp_not_ball⟩

/-- Inductive construction of a compact countable subset of `G` with prescribed finite
Cantor–Bendixson rank `k` inside any metric ball. -/
private theorem exists_cb_compact (k : ℕ) :
    let _ : MetricSpace G := metrizableSpaceMetric G
    ∀ (p : G) (ε : ℝ), 0 < ε →
      ∃ K : Set G, K ⊆ Metric.ball p ε ∧
        IsCompact K ∧ K.Countable ∧ cbDeriv^[k] K = {p} ∧ cbDeriv^[k + 1] K = ∅ := by
  intro _
  induction k with
  | zero =>
    intro p ε hε
    refine ⟨{p}, singleton_subset_iff.mpr (Metric.mem_ball_self hε), isCompact_singleton,
      countable_singleton p, rfl, cbDeriv_singleton p⟩
  | succ k ih =>
    intro p ε hε
    obtain ⟨q, hqne, hq0, hq_tend, hdisj_ball, hp_not_ball⟩ := exists_geom_seq_balls p ε hε
    have hq_pos : ∀ n, 0 < dist (q n) p := fun n ↦ dist_pos.mpr (hqne n)
    let rad : ℕ → ℝ := fun n ↦ dist (q n) p / 3
    have hrad_pos : ∀ n, 0 < rad n := fun n ↦ by dsimp only [rad]; linarith [hq_pos n]
    choose K hKball hKcomp hKcnt hKk hKk1 using fun n ↦ ih (q n) (rad n) (hrad_pos n)
    let Ktot : Set G := insert p (⋃ n, K n)
    have hKtot_ball : Ktot ⊆ Metric.ball p ε := by
      rintro x (rfl | hx)
      · exact Metric.mem_ball_self hε
      · obtain ⟨n, hxn⟩ := mem_iUnion.mp hx
        have d1 : dist x (q n) < dist (q n) p / 3 := Metric.mem_ball.mp (hKball n hxn)
        have d2 : dist (q n) p < ε / 4 := hq0 n
        have d3 : dist x p ≤ dist x (q n) + dist (q n) p := dist_triangle _ _ _
        rw [Metric.mem_ball]
        linarith
    have hKtot_cnt : Ktot.Countable := (countable_iUnion hKcnt).insert p
    have hKtot_comp : IsCompact Ktot := by
      apply isCompact_of_finite_subcover
      intro ι U hUo hcov
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert p _))
      obtain ⟨δ, hδ, hballδ⟩ := Metric.isOpen_iff.mp (hUo i₀) p hi₀
      obtain ⟨N, hN⟩ := eventually_atTop.mp
        (hq_tend.eventually (Metric.ball_mem_nhds p (show 0 < δ / 2 by linarith)))
      have htail : ∀ n ≥ N, K n ⊆ U i₀ := by
        intro n hn x hx
        apply hballδ
        rw [Metric.mem_ball]
        have d1 : dist x (q n) < dist (q n) p / 3 := Metric.mem_ball.mp (hKball n hx)
        have d2 : dist (q n) p < δ / 2 := Metric.mem_ball.mp (hN n hn)
        have d3 : dist x p ≤ dist x (q n) + dist (q n) p := dist_triangle _ _ _
        linarith
      have hhead_comp : IsCompact (⋃ n ∈ Finset.range N, K n) :=
        (Finset.finite_toSet _).isCompact_biUnion fun n _ ↦ hKcomp n
      have hhead_cov : (⋃ n ∈ Finset.range N, K n) ⊆ ⋃ i, U i := by
        intro x hx
        obtain ⟨n, _, hxn⟩ := mem_iUnion₂.mp hx
        exact hcov (mem_insert_of_mem p (mem_iUnion.mpr ⟨n, hxn⟩))
      obtain ⟨t, ht⟩ := hhead_comp.elim_finite_subcover U hUo hhead_cov
      classical
      refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
      · obtain ⟨n, hxn⟩ := mem_iUnion.mp hx
        by_cases hn : n < N
        · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hn,
            hxn⟩))
          exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hxj⟩
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, htail n (le_of_not_gt hn) hxn⟩
    have hKtot_inter : ∀ n, Metric.ball (q n) (rad n) ∩ Ktot = K n := by
      intro n
      ext x
      constructor
      · rintro ⟨hxb, rfl | hx⟩
        · exact (hp_not_ball n hxb).elim
        · obtain ⟨m, hxm⟩ := mem_iUnion.mp hx
          by_cases hmn : m = n
          · exact hmn ▸ hxm
          · exact (disjoint_left.mp (hdisj_ball n m (Ne.symm hmn)) hxb (hKball m hxm)).elim
      · intro hx
        exact ⟨hKball n hx, mem_insert_of_mem p (mem_iUnion.mpr ⟨n, hx⟩)⟩
    have hKtot_cl : IsClosed Ktot := hKtot_comp.isClosed
    have hKn_cl : ∀ n, IsClosed (K n) := fun n ↦ (hKcomp n).isClosed
    have hlocal : ∀ j n, Metric.ball (q n) (rad n) ∩ cbDeriv^[j] Ktot = cbDeriv^[j] (K n) := by
      intro j n
      have h1 := cbIter_inter_open j (V := Metric.ball (q n) (rad n)) (S := Ktot) Metric.isOpen_ball
      rw [hKtot_inter n, (hKn_cl n).closure_eq, hKtot_cl.closure_eq] at h1
      have hsub : cbDeriv^[j] (K n) ⊆ Metric.ball (q n) (rad n) := by
        have hstep : ∀ m, cbDeriv^[m] (K n) ⊆ K n := by
          intro m
          induction m with
          | zero => exact Subset.rfl
          | succ m ihm =>
            rw [Function.iterate_succ_apply']
            exact Subset.trans (fun _ h ↦ h.1) ihm
        exact (hstep j).trans (hKball n)
      rw [inter_eq_right.mpr hsub] at h1
      exact h1.symm
    have hstep_k : cbDeriv^[k] Ktot = insert p (range q) := by
      ext x
      constructor
      · intro hx
        by_cases hxp : x = p
        · exact Or.inl hxp
        · have hxKtot : x ∈ Ktot := by
            have hsub : ∀ m, cbDeriv^[m] Ktot ⊆ Ktot := by
              intro m
              induction m with
              | zero => exact Subset.rfl
              | succ m ihm =>
                rw [Function.iterate_succ_apply']
                exact Subset.trans (fun _ h ↦ h.1) ihm
            exact hsub k hx
          have hxU : x ∈ ⋃ n, K n := hxKtot.resolve_left hxp
          obtain ⟨n, hxn⟩ := mem_iUnion.mp hxU
          have hx_in : x ∈ cbDeriv^[k] (K n) := by
            rw [← hlocal k n]
            exact ⟨hKball n hxn, hx⟩
          rw [hKk n] at hx_in
          exact Or.inr ⟨n, hx_in.symm⟩
      · rintro (hxp | ⟨n, rfl⟩)
        · rw [hxp]
          have hp_in : ∀ j, j ≤ k → p ∈ cbDeriv^[j] Ktot := by
            intro j hj
            induction j with
            | zero => exact mem_insert p _
            | succ j ihj =>
              rw [Function.iterate_succ_apply']
              refine ⟨ihj (Nat.le_of_succ_le hj), mem_closure_iff.mpr fun U hUo hpU ↦ ?_⟩
              obtain ⟨n, hn⟩ := (hq_tend.eventually (hUo.mem_nhds hpU)).exists
              have hqn : q n ∈ cbDeriv^[j] (K n) := by
                have hmon : cbDeriv^[k] (K n) ⊆ cbDeriv^[j] (K n) := by
                  have hsub : ∀ d, cbDeriv^[j + d] (K n) ⊆ cbDeriv^[j] (K n) := by
                    intro d
                    induction d with
                    | zero => exact Subset.rfl
                    | succ d ihd =>
                      rw [← Nat.add_assoc, Function.iterate_succ_apply']
                      exact Subset.trans (fun _ h ↦ h.1) ihd
                  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_succ_le hj)
                  exact hsub d
                exact hmon (by rw [hKk n]; rfl)
              have hqn' : q n ∈ cbDeriv^[j] Ktot := by
                have h2 := hlocal j n
                rw [← h2] at hqn
                exact hqn.2
              exact ⟨q n, hn, hqn', hqne n⟩
          exact hp_in k le_rfl
        · have hqn : q n ∈ cbDeriv^[k] (K n) := by rw [hKk n]; rfl
          rw [← hlocal k n] at hqn
          exact hqn.2
    have hstep_k1 : cbDeriv^[k + 1] Ktot = {p} := by
      rw [Function.iterate_succ_apply', hstep_k]
      apply Subset.antisymm (cbDeriv_insert_seq hq_tend)
      rw [singleton_subset_iff]
      refine ⟨mem_insert p _, mem_closure_iff.mpr fun U hUo hpU ↦ ?_⟩
      obtain ⟨n, hn⟩ := (hq_tend.eventually (hUo.mem_nhds hpU)).exists
      exact ⟨q n, hn, mem_insert_of_mem p ⟨n, rfl⟩, hqne n⟩
    have hstep_k2 : cbDeriv^[k + 2] Ktot = ∅ := by
      rw [Function.iterate_succ_apply', hstep_k1, cbDeriv_singleton]
    exact ⟨Ktot, hKtot_ball, hKtot_comp, hKtot_cnt, hstep_k1, hstep_k2⟩

private theorem ref_I_cb_not_closed_rank (n : ℕ) :
    ∃ A : Set G, A ∈ I_sep.sets ∧ (∀ m, n < m → A ∈ (I_cb m).sets) ∧
      ¬ IsClosed (Ref.val ⁻¹' A : Set (Ref (I_cb n))) := by
  obtain ⟨K, _, hKcomp, hKcnt, hKn, hKn1⟩ := exists_cb_compact (n + 2) 0 1 one_pos
  let A : Set G := K \ {0}
  have h0_mem_clA : (0 : G) ∈ closure A := by
    have h0_in : (0 : G) ∈ cbDeriv^[n + 2] K := by rw [hKn]; rfl
    have h1 : cbDeriv^[n + 2] K ⊆ cbDeriv K := by
      have hsub : ∀ d, cbDeriv^[1 + d] K ⊆ cbDeriv K := by
        intro d
        induction d with
        | zero => simp only [add_zero, iterate_one, Std.le_refl]
        | succ d ihd =>
          rw [← Nat.add_assoc, Function.iterate_succ_apply']
          exact Subset.trans (fun _ h ↦ h.1) ihd
      have h2 := hsub (n + 1)
      have heq : 1 + (n + 1) = n + 2 := by omega
      rwa [heq] at h2
    exact (h1 h0_in).2
  have hclA : closure A = K := by
    apply Subset.antisymm (closure_minimal sdiff_subset hKcomp.isClosed)
    intro x hx
    by_cases hx0 : x = 0
    · rw [hx0]
      exact h0_mem_clA
    · exact subset_closure ⟨hx, hx0⟩
  refine ⟨A, by change (closure A).Countable; rw [hclA]; exact hKcnt, ?_, ?_⟩
  · intro m hm
    refine ⟨by rw [hclA]; exact hKcnt, ?_⟩
    rw [hclA]
    have hle : n + 3 ≤ m + 2 := by omega
    obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hle
    have heq : m + 2 = d + (n + 3) := by omega
    rw [heq, Function.iterate_add_apply, hKn1, cbIter_empty]
  · intro hcl
    have hopen : IsOpen (Ref.val ⁻¹' A : Set (Ref (I_cb n)))ᶜ := hcl.isOpen_compl
    have h0mem : (⟨0⟩ : Ref (I_cb n)) ∈ (Ref.val ⁻¹' A : Set (Ref (I_cb n)))ᶜ := fun h ↦ h.2 rfl
    obtain ⟨V, hVo, h0V, hI⟩ := hopen ⟨0⟩ h0mem
    have hsub : V ∩ A ⊆ V \ (Ref.val '' (Ref.val ⁻¹' A : Set (Ref (I_cb n)))ᶜ) := by
      rintro y ⟨hyV, hyA⟩
      refine ⟨hyV, ?_⟩
      rintro ⟨z, hz, rfl⟩
      exact hz hyA
    have hVA : V ∩ A ∈ (I_cb n).sets := (I_cb n).subset_mem hsub hI
    have h0_in : (0 : G) ∈ V ∩ cbDeriv^[n + 2] (closure (V ∩ A)) := by
      rw [cbIter_inter_open (n + 2) hVo, hclA, hKn]
      exact ⟨h0V, rfl⟩
    have hem := hVA.2
    rw [hem] at h0_in
    exact h0_in.2

private theorem ref_I_cb_not_homeo_of_ne {n m : ℕ} (hnm : n ≠ m) :
    IsEmpty (Ref (I_cb n) ≃ₜ Ref (I_cb m)) := by
  rcases lt_or_gt_of_ne hnm with h | h
  · obtain ⟨A, _, hmA, hnA⟩ := ref_I_cb_not_closed_rank n
    exact ref_not_homeo_of_closed_diff (ref_isClosed_of_mem (I_cb m) (hmA m h)) hnA
  · obtain ⟨A, _, hnA, hmA⟩ := ref_I_cb_not_closed_rank m
    have hemp := ref_not_homeo_of_closed_diff (ref_isClosed_of_mem (I_cb n) (hnA n h)) hmA
    exact ⟨fun e ↦ hemp.false e.symm⟩

private theorem ref_I_cb_not_homeo_sep (n : ℕ) :
    IsEmpty (Ref (I_cb n) ≃ₜ Ref I_sep) := by
  obtain ⟨A, hsep, _, hnA⟩ := ref_I_cb_not_closed_rank n
  exact ref_not_homeo_of_closed_diff (ref_isClosed_of_mem I_sep hsep) hnA

private theorem ref_not_homeo_cc_of_separable {I : IdealRef} (hle : I.sets ⊆ I_sep.sets) :
    IsEmpty (Ref I ≃ₜ Ref I_cc) := by
  refine ⟨fun e ↦ ?_⟩
  have := ref_separable_of_le_sep hle
  obtain ⟨D, hDc, hDd⟩ := SeparableSpace.exists_countable_dense (α := Ref I)
  exact ref_I_cc_not_separable ⟨e '' D, hDc.image e, e.surjective.denseRange.dense_image
    e.continuous hDd⟩

/-! ### Disjoint-union helpers: triples, countable spectrum, and invariant sums -/

private theorem homeo_image_connectedComponent {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (x : X) :
    e '' connectedComponent x = connectedComponent (e x) := by
  apply Subset.antisymm
  · exact (isPreconnected_connectedComponent.image e
      e.continuous.continuousOn).subset_connectedComponent
      ⟨x, mem_connectedComponent, rfl⟩
  · intro y hy
    have h1 : e.symm y ∈ connectedComponent x := by
      have h2 := (isPreconnected_connectedComponent.image e.symm
        e.symm.continuous.continuousOn).subset_connectedComponent
        (x := x) ⟨e x, mem_connectedComponent, e.symm_apply_apply x⟩
      exact h2 ⟨y, hy, rfl⟩
    exact ⟨e.symm y, h1, e.apply_symm_apply y⟩

private abbrev Triple (X : Type) := Fin 3 × X

private theorem triple_homeo_perm {I : IdealRef} (e : Triple (Ref I) ≃ₜ Triple (Ref I)) :
    ∃ (σ : Equiv.Perm (Fin 3)) (a : Fin 3 → G),
      ∀ i x, e (i, x) = (σ i, ⟨x.val + a i⟩) := by
  have := ref_connected I
  have hcomp : ∀ i : Fin 3, ∃ j : Fin 3, ∀ x : Ref I, (e (i, x)).1 = j := by
    intro i
    let f : Ref I → Fin 3 := fun x ↦ (e (i, x)).1
    have hf : Continuous f :=
      continuous_fst.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
    have hcl : IsClopen (f ⁻¹' {f ⟨0⟩}) := (isClopen_discrete _).preimage hf
    have huniv : f ⁻¹' {f ⟨0⟩} = univ :=
      (isClopen_iff.mp hcl).resolve_left (ne_empty_iff_nonempty.mpr ⟨⟨0⟩, rfl⟩)
    refine ⟨f ⟨0⟩, fun x ↦ ?_⟩
    have hx : x ∈ f ⁻¹' {f ⟨0⟩} := huniv.symm ▸ trivial
    exact hx
  choose σ_fun hσ using hcomp
  have hcomp_symm : ∀ j : Fin 3, ∃ i : Fin 3, ∀ x : Ref I, (e.symm (j, x)).1 = i := by
    intro j
    let f : Ref I → Fin 3 := fun x ↦ (e.symm (j, x)).1
    have hf : Continuous f :=
      continuous_fst.comp (e.symm.continuous.comp (continuous_const.prodMk continuous_id))
    have hcl : IsClopen (f ⁻¹' {f ⟨0⟩}) := (isClopen_discrete _).preimage hf
    have huniv : f ⁻¹' {f ⟨0⟩} = univ :=
      (isClopen_iff.mp hcl).resolve_left (ne_empty_iff_nonempty.mpr ⟨⟨0⟩, rfl⟩)
    refine ⟨f ⟨0⟩, fun x ↦ ?_⟩
    have hx : x ∈ f ⁻¹' {f ⟨0⟩} := huniv.symm ▸ trivial
    exact hx
  choose τ_fun hτ using hcomp_symm
  have hleft : LeftInverse τ_fun σ_fun := fun i ↦ by
    have h1 := congrArg Prod.fst (e.symm_apply_apply (i, ⟨0⟩))
    have h2 : e (i, ⟨0⟩) = (σ_fun i, (e (i, ⟨0⟩)).2) := Prod.ext (hσ i ⟨0⟩) rfl
    rw [h2] at h1
    exact (hτ (σ_fun i) _).symm.trans h1
  have hright : RightInverse τ_fun σ_fun := fun j ↦ by
    have h1 := congrArg Prod.fst (e.apply_symm_apply (j, ⟨0⟩))
    have h2 : e.symm (j, ⟨0⟩) = (τ_fun j, (e.symm (j, ⟨0⟩)).2) := Prod.ext (hτ j ⟨0⟩) rfl
    rw [h2] at h1
    exact (hσ (τ_fun j) _).symm.trans h1
  let σ : Equiv.Perm (Fin 3) := ⟨σ_fun, τ_fun, hleft, hright⟩
  have hslice : ∀ i : Fin 3, ∃ a : G, ∀ x : Ref I, ((e (i, x)).2).val = x.val + a := by
    intro i
    let fi : Ref I ≃ₜ Ref I :=
      { toFun := fun x ↦ (e (i, x)).2
        invFun := fun y ↦ (e.symm (σ i, y)).2
        left_inv := fun x ↦ by
          dsimp only
          have h1 : (σ i, (e (i, x)).2) = e (i, x) := Prod.ext (hσ i x).symm rfl
          rw [h1, e.symm_apply_apply]
        right_inv := fun y ↦ by
          dsimp only
          have h1 : (i, (e.symm (σ i, y)).2) = e.symm (σ i, y) :=
            Prod.ext ((hτ (σ i) y).trans (hleft i)).symm rfl
          rw [h1, e.apply_symm_apply]
        continuous_toFun :=
          continuous_snd.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
        continuous_invFun :=
          continuous_snd.comp (e.symm.continuous.comp (continuous_const.prodMk continuous_id)) }
    exact ref_homeo_translation fi
  choose a ha using hslice
  refine ⟨σ, a, fun i x ↦ Prod.ext (hσ i x) (Ref.ext' (ha i x))⟩

private theorem triple_torsion (I : IdealRef) : TorsionHomeomorphismGroup (Triple (Ref I)) := by
  refine ⟨fun e ↦ ⟨12, by decide, funext fun ⟨i, x⟩ ↦ ?_⟩⟩
  obtain ⟨σ, a, he⟩ := triple_homeo_perm e
  have hpow6 : σ ^ 6 = 1 := by
    have hcard : Fintype.card (Equiv.Perm (Fin 3)) = 6 := by decide
    rw [← hcard]
    exact pow_card_eq_one
  have hiter6 : ∀ j : Fin 3, ∃ c : G, ∀ y : Ref I,
      (e : Triple (Ref I) → Triple (Ref I))^[6] (j, y) = (j, ⟨y.val + c⟩) := by
    intro j
    have hform : ∀ k : ℕ, ∃ c : G, ∀ y : Ref I,
        (e : Triple (Ref I) → Triple (Ref I))^[k] (j, y) = ((σ ^ k) j, ⟨y.val + c⟩) := by
      intro k
      induction k with
      | zero => exact ⟨0, fun y ↦ by simp⟩
      | succ k ih =>
        obtain ⟨c, hc⟩ := ih
        refine ⟨c + a ((σ ^ k) j), fun y ↦ ?_⟩
        rw [Function.iterate_succ_apply', hc y, he, pow_succ', Equiv.Perm.mul_apply]
        simp only [add_assoc]
    obtain ⟨c, hc⟩ := hform 6
    refine ⟨c, fun y ↦ ?_⟩
    rw [hc y, hpow6]
    rfl
  obtain ⟨c, hc⟩ := hiter6 i
  have h12 : (e : Triple (Ref I) → Triple (Ref I))^[12] (i, x) =
      (e : Triple (Ref I) → Triple (Ref I))^[6]
        ((e : Triple (Ref I) → Triple (Ref I))^[6] (i, x)) := by
    rw [← Function.iterate_add_apply]
  rw [h12, hc x, hc ⟨x.val + c⟩]
  exact Prod.ext rfl (Ref.ext' (by simp only [add_assoc, VanMill.boolean, add_zero, id_eq]))

private theorem triple_not_abelian (I : IdealRef) :
    ¬ AbelianHomeomorphismGroup (Triple (Ref I)) := by
  intro hab
  let s01 : Equiv.Perm (Fin 3) := Equiv.swap 0 1
  let s12 : Equiv.Perm (Fin 3) := Equiv.swap 1 2
  let f : Triple (Ref I) ≃ₜ Triple (Ref I) :=
    Homeomorph.prodCongr (discreteHomeomorph s01) (Homeomorph.refl (Ref I))
  let g : Triple (Ref I) ≃ₜ Triple (Ref I) :=
    Homeomorph.prodCongr (discreteHomeomorph s12) (Homeomorph.refl (Ref I))
  have hcomm := congrArg (fun k : Triple (Ref I) ≃ₜ Triple (Ref I) ↦ (k (0, ⟨0⟩)).1)
    (hab.out f g)
  have h1 : ((f.trans g) (0, ⟨0⟩)).1 = 2 := by
    change s12 (s01 0) = 2
    decide
  have h2 : ((g.trans f) (0, ⟨0⟩)).1 = 1 := by
    change s01 (s12 0) = 1
    decide
  rw [h1, h2] at hcomm
  exact (by decide : (2 : Fin 3) ≠ 1) hcomm

private theorem triple_homogeneous (I : IdealRef) : HomogeneousSpace (Triple (Ref I)) := by
  refine ⟨fun ⟨i, x⟩ ⟨j, y⟩ ↦ ?_⟩
  let h : Triple (Ref I) ≃ₜ Triple (Ref I) :=
    Homeomorph.prodCongr (discreteHomeomorph (Equiv.swap i j)) (refAddRight I (y.val - x.val))
  refine ⟨h, Prod.ext (Equiv.swap_apply_left i j) (Ref.ext' (add_sub_cancel x.val y.val))⟩

private theorem triple_not_hfpp (I : IdealRef) :
    ¬ HomeomorphismFixedPointProperty (Triple (Ref I)) := by
  intro hf
  obtain ⟨a, ha⟩ := exists_ne (0 : G)
  let h : Triple (Ref I) ≃ₜ Triple (Ref I) :=
    Homeomorph.prodCongr (Homeomorph.refl (Fin 3)) (refAddRight I a)
  obtain ⟨⟨i, x⟩, hfix⟩ := hf.out h
  have h1 : x.val + a = x.val := congrArg (fun p : Triple (Ref I) ↦ p.2.val) hfix
  exact ha (add_left_cancel (h1.trans (add_zero x.val).symm))

private def tripleSplit (I : IdealRef) : Ref I ⊕ (Fin 2 × Ref I) ≃ₜ Triple (Ref I) where
  toFun s := match s with
    | .inl x => (0, x)
    | .inr (0, x) => (1, x)
    | .inr (1, x) => (2, x)
  invFun p := match p with
    | (0, x) => .inl x
    | (1, x) => .inr (0, x)
    | (2, x) => .inr (1, x)
  left_inv := by
    rintro (x | ⟨i, x⟩)
    · rfl
    · fin_cases i <;> rfl
  right_inv := by rintro ⟨i, x⟩; fin_cases i <;> rfl
  continuous_toFun := by
    refine continuous_sum_dom.mpr ⟨continuous_const.prodMk continuous_id, ?_⟩
    refine continuous_iff_continuousAt.mpr fun ⟨i, x⟩ ↦ ?_
    have hopen : IsOpen ({i} ×ˢ (univ : Set (Ref I))) :=
      (isOpen_discrete {i}).prod isOpen_univ
    fin_cases i
    · exact (continuous_const.prodMk continuous_snd).continuousAt.congr
        (Filter.eventually_of_mem (hopen.mem_nhds ⟨rfl, trivial⟩) fun ⟨j, y⟩ ⟨hj, _⟩ ↦ by
          simp only [mem_singleton_iff] at hj; subst hj; rfl)
    · exact (continuous_const.prodMk continuous_snd).continuousAt.congr
        (Filter.eventually_of_mem (hopen.mem_nhds ⟨rfl, trivial⟩) fun ⟨j, y⟩ ⟨hj, _⟩ ↦ by
          simp only [mem_singleton_iff] at hj; subst hj; rfl)
  continuous_invFun := by
    refine continuous_iff_continuousAt.mpr fun ⟨i, x⟩ ↦ ?_
    have hopen : IsOpen ({i} ×ˢ (univ : Set (Ref I))) :=
      (isOpen_discrete {i}).prod isOpen_univ
    fin_cases i
    · exact (continuous_inl.comp continuous_snd).continuousAt.congr
        (Filter.eventually_of_mem (hopen.mem_nhds ⟨rfl, trivial⟩) fun ⟨j, y⟩ ⟨hj, _⟩ ↦ by
          simp only [mem_singleton_iff] at hj; subst hj; rfl)
    · exact (continuous_inr.comp (continuous_const.prodMk continuous_snd)).continuousAt.congr
        (Filter.eventually_of_mem (hopen.mem_nhds ⟨rfl, trivial⟩) fun ⟨j, y⟩ ⟨hj, _⟩ ↦ by
          simp only [mem_singleton_iff] at hj; subst hj; rfl)
    · exact (continuous_inr.comp (continuous_const.prodMk continuous_snd)).continuousAt.congr
        (Filter.eventually_of_mem (hopen.mem_nhds ⟨rfl, trivial⟩) fun ⟨j, y⟩ ⟨hj, _⟩ ↦ by
          simp only [mem_singleton_iff] at hj; subst hj; rfl)

private theorem triple_not_compactOpenHomeoGroup (I : IdealRef) :
    ¬ CompactOpenHomeoGroup (Triple (Ref I)) := by
  intro hcog
  have : CompactOpenHomeoGroup (Ref I ⊕ (Fin 2 × Ref I)) :=
    (Homeomorph.compactOpenHomeoGroup_iff (tripleSplit I)).mpr hcog
  exact ref_not_compactOpenHomeoGroup I
    (sum_compactOpenHomeoGroup_reflects_left (X := Ref I) (Y := Fin 2 × Ref I))

private theorem triple_not_slh (I : IdealRef) :
    ¬ StronglyLocallyHomogeneousSpace (Triple (Ref I)) := by
  intro hslh
  have : StronglyLocallyHomogeneousSpace (Ref I ⊕ (Fin 2 × Ref I)) :=
    (Homeomorph.stronglyLocallyHomogeneousSpace_iff (tripleSplit I)).mpr hslh
  exact ref_not_slh I ((sum_slh_iff (X := Ref I) (Y := Fin 2 × Ref I)).mp inferInstance).1

private theorem triple_not_compact (I : IdealRef) : ¬ CompactSpace (Triple (Ref I)) := by
  intro hc
  have hcomp : IsCompact (univ : Set (Ref I)) := by
    have heq : (Prod.snd : Triple (Ref I) → Ref I) '' univ = univ :=
      image_univ_of_surjective Prod.snd_surjective
    rw [← heq]
    exact isCompact_univ.image continuous_snd
  exact ref_not_compact I (isCompact_univ_iff.mp hcomp)

private theorem triple_not_metrizable (I : IdealRef) : ¬ MetrizableSpace (Triple (Ref I)) := by
  intro hm
  have h1 : Topology.IsEmbedding (fun x : Ref I ↦ ((0 : Fin 3), x)) :=
    Topology.IsEmbedding.of_comp (continuous_const.prodMk continuous_id) continuous_snd
      Topology.IsEmbedding.id
  exact ref_not_metrizable I h1.metrizableSpace

private theorem triple_not_countableHomeo (I : IdealRef) :
    ¬ CountableHomeomorphismGroup (Triple (Ref I)) := by
  intro hc
  have : Countable (Triple (Ref I) ≃ₜ Triple (Ref I)) := hc.out
  have hG : Countable G :=
    Function.Injective.countable
      (f := fun a : G ↦ Homeomorph.prodCongr (Homeomorph.refl (Fin 3)) (refAddRight I a))
      fun a b h ↦ by
        have h0 := congrArg (fun e : Triple (Ref I) ≃ₜ Triple (Ref I) ↦ (e (0, ⟨0⟩)).2.val) h
        simpa only [refAddRight, Fin.isValue, Homeomorph.coe_prodCongr, Homeomorph.refl_apply,
            Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, Prod.map_apply, id_eq, zero_add] using h0
  exact VanMillProfile.not_countable (G := G) hG

private theorem triple_not_separable_cc : ¬ SeparableSpace (Triple (Ref I_cc)) := by
  intro hs
  obtain ⟨D, hDc, hDd⟩ := SeparableSpace.exists_countable_dense (α := Triple (Ref I_cc))
  exact ref_I_cc_not_separable
    ⟨Prod.snd '' D, hDc.image Prod.snd, Prod.snd_surjective.denseRange.dense_image
      continuous_snd hDd⟩

private theorem triple_separable_sep : SeparableSpace (Triple (Ref I_sep)) := by
  have := ref_separable_of_le_sep (I := I_sep) Subset.rfl
  infer_instance

/-! ### Countable spectrum of pairwise non-homeomorphic CB-rank refinements -/

private abbrev Spectrum : Type := Σ n : ℕ, Ref (I_cb n)

private abbrev specMk (n : ℕ) : Ref (I_cb n) → Spectrum := fun x ↦ ⟨n, x⟩

private theorem continuous_specMk (n : ℕ) : Continuous (specMk n) :=
  continuous_sigmaMk (σ := fun k ↦ Ref (I_cb k)) (i := n)

private theorem specMk_injective (n : ℕ) : Injective (specMk n) :=
  fun _ _ h ↦ eq_of_heq (Sigma.mk.inj h).2

private theorem isOpen_specMk_image (n : ℕ) {U : Set (Ref (I_cb n))} (hU : IsOpen U) :
    IsOpen (specMk n '' U) := by
  rw [isOpen_sigma_iff]
  intro m
  by_cases h : m = n
  · subst h
    have heq : Sigma.mk m ⁻¹' (specMk m '' U) = U := by
      ext x
      simp only [specMk, mem_preimage, mem_image, Sigma.mk.injEq, heq_eq_eq, true_and,
          exists_eq_right]
    rw [heq]
    exact hU
  · have heq : Sigma.mk m ⁻¹' (specMk n '' U) = ∅ := by
      ext x
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
      rintro ⟨y, _, hy⟩
      exact h (congrArg Sigma.fst hy).symm
    rw [heq]
    exact isOpen_empty

private theorem isEmbedding_specMk (n : ℕ) : Topology.IsEmbedding (specMk n) := by
  refine ⟨⟨?_⟩, specMk_injective n⟩
  ext U
  rw [isOpen_induced_iff]
  constructor
  · intro hU
    refine ⟨specMk n '' U, isOpen_specMk_image n hU, ?_⟩
    ext x
    simp only [specMk, mem_preimage, mem_image, Sigma.mk.injEq, heq_eq_eq, true_and,
        exists_eq_right]
  · rintro ⟨V, hV, rfl⟩
    exact (isOpen_sigma_iff.mp hV) n

private theorem isOpen_range_specMk (n : ℕ) : IsOpen (range (specMk n)) := by
  rw [← image_univ]
  exact isOpen_specMk_image n isOpen_univ

private theorem isClosed_range_specMk (n : ℕ) : IsClosed (range (specMk n)) := by
  rw [isClosed_sigma_iff]
  intro m
  by_cases h : m = n
  · subst h
    have heq : Sigma.mk m ⁻¹' range (specMk m) = univ := by
      ext x; simp only [preimage_range, mem_univ]
    rw [heq]; exact isClosed_univ
  · have heq : Sigma.mk m ⁻¹' range (specMk n) = ∅ := by
      ext x
      simp only [mem_preimage, mem_range, mem_empty_iff_false, iff_false]
      rintro ⟨y, hy⟩
      exact h (congrArg Sigma.fst hy).symm
    rw [heq]; exact isClosed_empty

private theorem spectrum_connectedComponent (n : ℕ) (x : Ref (I_cb n)) :
    connectedComponent (⟨n, x⟩ : Spectrum) = range (specMk n) := by
  have := ref_connected (I_cb n)
  apply Subset.antisymm
  · have hcl : IsClopen (range (specMk n)) :=
      ⟨isClosed_range_specMk n, isOpen_range_specMk n⟩
    exact hcl.connectedComponent_subset ⟨x, rfl⟩
  · have himg : specMk n '' univ = range (specMk n) := image_univ
    rw [← himg]
    exact (isPreconnected_univ.image _ (continuous_specMk n).continuousOn).subset_connectedComponent
      ⟨x, trivial, rfl⟩

private theorem spectrum_homeo_fiber (e : Spectrum ≃ₜ Spectrum) :
    ∀ n : ℕ, ∃ a : G, ∀ x : Ref (I_cb n), e ⟨n, x⟩ = ⟨n, ⟨x.val + a⟩⟩ := by
  intro n
  have := ref_connected (I_cb n)
  let m : ℕ := (e ⟨n, ⟨0⟩⟩).1
  have hmap : e '' range (specMk n) = range (specMk m) := by
    have h1 := homeo_image_connectedComponent e (⟨n, ⟨0⟩⟩ : Spectrum)
    rw [spectrum_connectedComponent n ⟨0⟩, spectrum_connectedComponent m (e ⟨n, ⟨0⟩⟩).2] at h1
    exact h1
  have hmn : n = m := by
    by_contra hne
    have hsub : ∀ x : Ref (I_cb n), (e ⟨n, x⟩).1 = m := by
      intro x
      have hx : e ⟨n, x⟩ ∈ range (specMk m) := by
        rw [← hmap]
        exact ⟨⟨n, x⟩, ⟨x, rfl⟩, rfl⟩
      obtain ⟨y, hy⟩ := hx
      exact (congrArg Sigma.fst hy).symm
    have hsub' : ∀ y : Ref (I_cb m), (e.symm ⟨m, y⟩).1 = n := by
      intro y
      have hy : ⟨m, y⟩ ∈ e '' range (specMk n) := hmap.symm ▸ ⟨y, rfl⟩
      obtain ⟨z, ⟨x, rfl⟩, hze⟩ := hy
      have h1 : e.symm ⟨m, y⟩ = ⟨n, x⟩ := e.symm_apply_eq.mpr hze.symm
      exact congrArg Sigma.fst h1
    let fn : Ref (I_cb n) → Ref (I_cb m) := fun x ↦ cast (by rw [hsub x]) (e ⟨n, x⟩).2
    let gn : Ref (I_cb m) → Ref (I_cb n) := fun y ↦ cast (by rw [hsub' y]) (e.symm ⟨m, y⟩).2
    have hfn_eq : ∀ x, specMk m (fn x) = e ⟨n, x⟩ := by
      intro x
      exact Sigma.ext (hsub x).symm (by simp only [cast_heq, fn])
    have hgn_eq : ∀ y, specMk n (gn y) = e.symm ⟨m, y⟩ := by
      intro y
      exact Sigma.ext (hsub' y).symm (by simp only [cast_heq, gn])
    have hcont_f : Continuous fn := by
      rw [(isEmbedding_specMk m).continuous_iff]
      have hEq : (specMk m ∘ fn) = fun x ↦ e (specMk n x) := funext hfn_eq
      rw [hEq]
      exact e.continuous.comp (continuous_specMk n)
    have hcont_g : Continuous gn := by
      rw [(isEmbedding_specMk n).continuous_iff]
      have hEq : (specMk n ∘ gn) = fun y ↦ e.symm (specMk m y) := funext hgn_eq
      rw [hEq]
      exact e.symm.continuous.comp (continuous_specMk m)
    let fhomeo : Ref (I_cb n) ≃ₜ Ref (I_cb m) :=
      { toFun := fn
        invFun := gn
        left_inv := fun x ↦ specMk_injective n (by
          rw [hgn_eq]
          change e.symm (specMk m (fn x)) = specMk n x
          rw [hfn_eq, e.symm_apply_apply])
        right_inv := fun y ↦ specMk_injective m (by
          rw [hfn_eq]
          change e (specMk n (gn y)) = specMk m y
          rw [hgn_eq, e.apply_symm_apply])
        continuous_toFun := hcont_f
        continuous_invFun := hcont_g }
    exact (ref_I_cb_not_homeo_of_ne hne).false fhomeo
  have hmap' : e '' range (specMk n) = range (specMk n) := hmn ▸ hmap
  have hsub : ∀ x : Ref (I_cb n), (e ⟨n, x⟩).1 = n := by
    intro x
    have hx : e ⟨n, x⟩ ∈ range (specMk n) := hmap' ▸ ⟨⟨n, x⟩, ⟨x, rfl⟩, rfl⟩
    obtain ⟨y, hy⟩ := hx
    exact (congrArg Sigma.fst hy).symm
  have hsub' : ∀ y : Ref (I_cb n), (e.symm ⟨n, y⟩).1 = n := by
    intro y
    have hy : ⟨n, y⟩ ∈ e '' range (specMk n) := hmap'.symm ▸ ⟨y, rfl⟩
    obtain ⟨z, ⟨x, rfl⟩, hze⟩ := hy
    exact congrArg Sigma.fst (e.symm_apply_eq.mpr hze.symm)
  let fn : Ref (I_cb n) → Ref (I_cb n) := fun x ↦ cast (by rw [hsub x]) (e ⟨n, x⟩).2
  let gn : Ref (I_cb n) → Ref (I_cb n) := fun y ↦ cast (by rw [hsub' y]) (e.symm ⟨n, y⟩).2
  have hfn_eq : ∀ x, specMk n (fn x) = e ⟨n, x⟩ := fun x ↦
    Sigma.ext (hsub x).symm (by simp only [cast_heq, fn])
  have hgn_eq : ∀ y, specMk n (gn y) = e.symm ⟨n, y⟩ := fun y ↦
    Sigma.ext (hsub' y).symm (by simp only [cast_heq, gn])
  let fhomeo : Ref (I_cb n) ≃ₜ Ref (I_cb n) :=
    { toFun := fn
      invFun := gn
      left_inv := fun x ↦ specMk_injective n (by
        rw [hgn_eq]
        change e.symm (specMk n (fn x)) = specMk n x
        rw [hfn_eq, e.symm_apply_apply])
      right_inv := fun y ↦ specMk_injective n (by
        rw [hfn_eq]
        change e (specMk n (gn y)) = specMk n y
        rw [hgn_eq, e.apply_symm_apply])
      continuous_toFun := by
        rw [(isEmbedding_specMk n).continuous_iff]
        have hEq : (specMk n ∘ fn) = fun x ↦ e (specMk n x) := funext hfn_eq
        rw [hEq]
        exact e.continuous.comp (continuous_specMk n)
      continuous_invFun := by
        rw [(isEmbedding_specMk n).continuous_iff]
        have hEq : (specMk n ∘ gn) = fun y ↦ e.symm (specMk n y) := funext hgn_eq
        rw [hEq]
        exact e.symm.continuous.comp (continuous_specMk n) }
  obtain ⟨a, ha⟩ := ref_homeo_translation fhomeo
  exact ⟨a, fun x ↦ (hfn_eq x).symm.trans (congrArg (specMk n) (Ref.ext' (ha x)))⟩

private theorem spectrum_t2 : T2Space Spectrum := by
  have : ∀ n, T2Space (Ref (I_cb n)) := fun n ↦ ref_t2 (I_cb n)
  infer_instance

private theorem spectrum_abelian : AbelianHomeomorphismGroup Spectrum := by
  refine ⟨fun e f ↦ ?_⟩
  choose a ha using spectrum_homeo_fiber e
  choose b hb using spectrum_homeo_fiber f
  apply Homeomorph.ext
  rintro ⟨n, x⟩
  change f (e ⟨n, x⟩) = e (f ⟨n, x⟩)
  rw [ha n x, hb n ⟨x.val + a n⟩, hb n x, ha n ⟨x.val + b n⟩]
  exact congrArg (Sigma.mk n) (Ref.ext' (add_right_comm x.val (a n) (b n)))

private theorem spectrum_torsion : TorsionHomeomorphismGroup Spectrum := by
  refine ⟨fun e ↦ ⟨2, by decide, funext fun ⟨n, x⟩ ↦ ?_⟩⟩
  choose a ha using spectrum_homeo_fiber e
  change e (e ⟨n, x⟩) = ⟨n, x⟩
  rw [ha n x, ha n ⟨x.val + a n⟩]
  exact congrArg (Sigma.mk n) (Ref.ext' (by rw [add_assoc, VanMill.boolean, add_zero]))

private def spectrumShift (a : ℕ → G) : Spectrum ≃ₜ Spectrum where
  toFun p := ⟨p.1, ⟨p.2.val + a p.1⟩⟩
  invFun p := ⟨p.1, ⟨p.2.val + (-a p.1)⟩⟩
  left_inv p := congrArg (Sigma.mk p.1) (Ref.ext' (by simp only [add_neg_cancel_right]))
  right_inv p := congrArg (Sigma.mk p.1) (Ref.ext' (by simp only [neg_add_cancel_right]))
  continuous_toFun := continuous_sigma fun n ↦
    continuous_sigmaMk.comp (ref_add_continuous (I_cb n) (a n))
  continuous_invFun := continuous_sigma fun n ↦
    continuous_sigmaMk.comp (ref_add_continuous (I_cb n) (-a n))

private theorem spectrum_openOrbits : OpenOrbitsSpace Spectrum := by
  refine ⟨fun ⟨n, x⟩ ↦ ?_⟩
  have heq : {y : Spectrum | ∃ h : Spectrum ≃ₜ Spectrum, h ⟨n, x⟩ = y} =
      range (specMk n) := by
    ext ⟨m, y⟩
    constructor
    · rintro ⟨h, hh⟩
      obtain ⟨a, ha⟩ := spectrum_homeo_fiber h n
      rw [ha x] at hh
      exact ⟨⟨x.val + a⟩, hh⟩
    · rintro ⟨z, hz⟩
      obtain rfl := congrArg Sigma.fst hz
      have hzy : z = y := eq_of_heq (Sigma.mk.inj hz).2
      subst hzy
      refine ⟨spectrumShift (fun _ ↦ z.val - x.val), ?_⟩
      exact congrArg (specMk n) (Ref.ext' (add_sub_cancel x.val z.val))
  rw [heq]
  exact isOpen_range_specMk n

private theorem spectrum_not_finitelyManyOrbits : ¬ FinitelyManyOrbitsSpace Spectrum := by
  intro hf
  have : Finite (Quotient (homeoOrbitSetoid Spectrum)) := hf.out
  have hinj : Injective (fun n : ℕ ↦ Quotient.mk (homeoOrbitSetoid Spectrum) ⟨n, ⟨0⟩⟩) := by
    intro n m hnm
    obtain ⟨h, hh⟩ := Quotient.exact hnm
    obtain ⟨a, ha⟩ := spectrum_homeo_fiber h n
    rw [ha ⟨0⟩] at hh
    exact congrArg Sigma.fst hh
  have : Finite ℕ := Finite.of_injective _ hinj
  exact not_finite ℕ

private theorem spectrum_not_homogeneous : ¬ HomogeneousSpace Spectrum := by
  intro hh
  exact spectrum_not_finitelyManyOrbits homogeneous_finitelyManyOrbits

private theorem spectrum_not_hfpp : ¬ HomeomorphismFixedPointProperty Spectrum := by
  intro hf
  obtain ⟨a, ha⟩ := exists_ne (0 : G)
  obtain ⟨⟨n, x⟩, hfix⟩ := hf.out (spectrumShift (fun _ ↦ a))
  have h1 : x.val + a = x.val := congrArg Ref.val (eq_of_heq (Sigma.mk.inj hfix).2)
  exact ha (add_left_cancel (h1.trans (add_zero x.val).symm))

private def spectrumSplit : Ref (I_cb 0) ⊕ (Σ n : ℕ, Ref (I_cb (n + 1))) ≃ₜ Spectrum where
  toFun s := match s with
    | .inl x => ⟨0, x⟩
    | .inr ⟨n, x⟩ => ⟨n + 1, x⟩
  invFun p := match p with
    | ⟨0, x⟩ => .inl x
    | ⟨n + 1, x⟩ => .inr ⟨n, x⟩
  left_inv := by rintro (x | ⟨n, x⟩) <;> rfl
  right_inv := by rintro ⟨_ | n, x⟩ <;> rfl
  continuous_toFun := continuous_sum_dom.mpr
    ⟨continuous_specMk 0, continuous_sigma fun n ↦ continuous_specMk (n + 1)⟩
  continuous_invFun := continuous_sigma fun n ↦ by
    cases n with
    | zero => exact continuous_inl
    | succ n =>
      exact continuous_inr.comp (continuous_sigmaMk (σ := fun k ↦ Ref (I_cb (k + 1))) (i := n))

private theorem spectrum_not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Spectrum := by
  intro hcog
  have : CompactOpenHomeoGroup (Ref (I_cb 0) ⊕ (Σ n : ℕ, Ref (I_cb (n + 1)))) :=
    (Homeomorph.compactOpenHomeoGroup_iff spectrumSplit).mpr hcog
  exact ref_not_compactOpenHomeoGroup (I_cb 0)
    (sum_compactOpenHomeoGroup_reflects_left
      (X := Ref (I_cb 0)) (Y := Σ n : ℕ, Ref (I_cb (n + 1))))

private theorem spectrum_not_slh : ¬ StronglyLocallyHomogeneousSpace Spectrum := by
  intro hslh
  have : StronglyLocallyHomogeneousSpace (Ref (I_cb 0) ⊕ (Σ n : ℕ, Ref (I_cb (n + 1)))) :=
    (Homeomorph.stronglyLocallyHomogeneousSpace_iff spectrumSplit).mpr hslh
  exact ref_not_slh (I_cb 0)
    ((sum_slh_iff (X := Ref (I_cb 0)) (Y := Σ n : ℕ, Ref (I_cb (n + 1)))).mp inferInstance).1

private theorem spectrum_not_compact : ¬ CompactSpace Spectrum := by
  intro hc
  have : CompactSpace (Ref (I_cb 0) ⊕ (Σ n : ℕ, Ref (I_cb (n + 1)))) :=
    spectrumSplit.symm.compactSpace
  exact ref_not_compact (I_cb 0)
    ((compactSpace_sum_iff (X := Ref (I_cb 0)) (Y := Σ n : ℕ, Ref (I_cb (n + 1)))).mp
      inferInstance).1

private theorem spectrum_not_metrizable : ¬ MetrizableSpace Spectrum := by
  intro hm
  exact ref_not_metrizable (I_cb 0) (isEmbedding_specMk 0).metrizableSpace

private theorem spectrum_not_countableHomeo : ¬ CountableHomeomorphismGroup Spectrum := by
  intro hc
  have : CountableHomeomorphismGroup (Ref (I_cb 0) ⊕ (Σ n : ℕ, Ref (I_cb (n + 1)))) :=
    (Homeomorph.countableHomeomorphismGroup_iff spectrumSplit).mpr hc
  exact ref_not_countableHomeo (I_cb 0)
    (sum_countableHomeo_reflects (X := Ref (I_cb 0)) (Y := Σ n : ℕ, Ref (I_cb (n + 1)))).1

private theorem spectrum_separable : SeparableSpace Spectrum := by
  have hsep : ∀ n, SeparableSpace (Ref (I_cb n)) := fun n ↦ ref_separable_of_le_sep (I_cb_le_sep n)
  choose D hDc hDd using fun n ↦ @SeparableSpace.exists_countable_dense _ _ (hsep n)
  refine ⟨⋃ n : ℕ, specMk n '' D n,
    countable_iUnion fun n ↦ (hDc n).image _, ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨⟨n, x⟩, hxU⟩
  have hUn : IsOpen (specMk n ⁻¹' U) := hUo.preimage (continuous_specMk n)
  obtain ⟨y, hyU, hyD⟩ := dense_iff_inter_open.mp (hDd n) _ hUn ⟨x, hxU⟩
  exact ⟨⟨n, y⟩, hyU, mem_iUnion.mpr ⟨n, y, hyD, rfl⟩⟩

private theorem spectrum_not_countable : ¬ Countable Spectrum := by
  intro hc
  have : Countable (Ref (I_cb 0)) :=
    Function.Injective.countable (f := specMk 0) (specMk_injective 0)
  exact VanMillProfile.not_countable (G := G)
    (Function.Injective.countable (f := (Ref.equivG (I_cb 0)).symm)
      (Ref.equivG (I_cb 0)).symm.injective)

/-! ### General component-disjointness invariance for `X ⊕ Y` -/

private theorem connectedComponent_sum_inl {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (x : X) :
    connectedComponent (Sum.inl x : X ⊕ Y) = Sum.inl '' connectedComponent x := by
  apply Subset.antisymm
  · intro z hz
    obtain ⟨u, rfl⟩ := isClopen_range_inl.connectedComponent_subset ⟨x, rfl⟩ hz
    refine ⟨u, ?_, rfl⟩
    have himg : Sum.inl '' (Sum.inl ⁻¹' connectedComponent (Sum.inl x : X ⊕ Y)) =
        connectedComponent (Sum.inl x : X ⊕ Y) := by
      ext w
      constructor
      · rintro ⟨a, ha, rfl⟩; exact ha
      · intro hw
        obtain ⟨a, rfl⟩ := isClopen_range_inl.connectedComponent_subset ⟨x, rfl⟩ hw
        exact ⟨a, hw, rfl⟩
    have hpre : IsPreconnected (Sum.inl ⁻¹' connectedComponent (Sum.inl x : X ⊕ Y)) :=
      (Topology.IsEmbedding.inl.isPreconnected_image).mp
        (himg.symm ▸ isPreconnected_connectedComponent)
    exact hpre.subset_connectedComponent mem_connectedComponent hz
  · exact (isPreconnected_connectedComponent.image _
      continuous_inl.continuousOn).subset_connectedComponent ⟨x, mem_connectedComponent, rfl⟩

private theorem connectedComponent_sum_inr {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (y : Y) :
    connectedComponent (Sum.inr y : X ⊕ Y) = Sum.inr '' connectedComponent y := by
  apply Subset.antisymm
  · intro z hz
    obtain ⟨u, rfl⟩ := isClopen_range_inr.connectedComponent_subset ⟨y, rfl⟩ hz
    refine ⟨u, ?_, rfl⟩
    have himg : Sum.inr '' (Sum.inr ⁻¹' connectedComponent (Sum.inr y : X ⊕ Y)) =
        connectedComponent (Sum.inr y : X ⊕ Y) := by
      ext w
      constructor
      · rintro ⟨a, ha, rfl⟩; exact ha
      · intro hw
        obtain ⟨a, rfl⟩ := isClopen_range_inr.connectedComponent_subset ⟨y, rfl⟩ hw
        exact ⟨a, hw, rfl⟩
    have hpre : IsPreconnected (Sum.inr ⁻¹' connectedComponent (Sum.inr y : X ⊕ Y)) :=
      (Topology.IsEmbedding.inr.isPreconnected_image).mp
        (himg.symm ▸ isPreconnected_connectedComponent)
    exact hpre.subset_connectedComponent mem_connectedComponent hz
  · exact (isPreconnected_connectedComponent.image _
      continuous_inr.continuousOn).subset_connectedComponent ⟨y, mem_connectedComponent, rfl⟩

private def connectedComponentSumInlHomeo {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (x : X) : connectedComponent (Sum.inl x : X ⊕ Y) ≃ₜ connectedComponent x :=
  let eL : connectedComponent x ≃ₜ (Sum.inl '' connectedComponent x : Set (X ⊕ Y)) :=
    (Topology.IsEmbedding.inl.comp Topology.IsEmbedding.subtypeVal).toHomeomorph.trans
      (Homeomorph.setCongr (by ext z; simp))
  (Homeomorph.setCongr (connectedComponent_sum_inl x)).trans eL.symm

private def connectedComponentSumInrHomeo {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (y : Y) : connectedComponent (Sum.inr y : X ⊕ Y) ≃ₜ connectedComponent y :=
  let eR : connectedComponent y ≃ₜ (Sum.inr '' connectedComponent y : Set (X ⊕ Y)) :=
    (Topology.IsEmbedding.inr.comp Topology.IsEmbedding.subtypeVal).toHomeomorph.trans
      (Homeomorph.setCongr (by ext z; simp))
  (Homeomorph.setCongr (connectedComponent_sum_inr y)).trans eR.symm

private theorem sum_preserves_inl_of_component_nonhomeo {X Y : Type}
    [TopologicalSpace X] [TopologicalSpace Y]
    (h : ∀ (x : X) (y : Y), IsEmpty (connectedComponent x ≃ₜ connectedComponent y)) :
    ∀ e : (X ⊕ Y) ≃ₜ (X ⊕ Y), e '' range Sum.inl = range Sum.inl := by
  have hmaps : ∀ e : (X ⊕ Y) ≃ₜ (X ⊕ Y), ∀ x : X, e (Sum.inl x) ∈ range Sum.inl := by
    intro e x
    cases he : e (Sum.inl x) with
    | inl x' => exact ⟨x', rfl⟩
    | inr y =>
      exfalso
      have himg : e '' connectedComponent (Sum.inl x : X ⊕ Y) =
          connectedComponent (Sum.inr y : X ⊕ Y) := by
        rw [← he]
        exact homeo_image_connectedComponent e (Sum.inl x)
      let eM : connectedComponent (Sum.inl x : X ⊕ Y) ≃ₜ
          connectedComponent (Sum.inr y : X ⊕ Y) :=
        (e.image (connectedComponent (Sum.inl x : X ⊕ Y))).trans (Homeomorph.setCongr himg)
      exact (h x y).false
        (((connectedComponentSumInlHomeo x).symm.trans eM).trans (connectedComponentSumInrHomeo y))
  intro e
  apply Subset.antisymm
  · rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    exact hmaps e x
  · rintro _ ⟨x, rfl⟩
    obtain ⟨x', hx'⟩ := hmaps e.symm x
    exact ⟨Sum.inl x', ⟨x', rfl⟩, by rw [hx', e.apply_symm_apply]⟩

private def connectedComponentHomeoUniv {X : Type} [TopologicalSpace X]
    [ConnectedSpace X] (x : X) : connectedComponent x ≃ₜ X :=
  (Homeomorph.setCongr (eq_univ_of_forall fun y ↦
    isPreconnected_univ.subset_connectedComponent (mem_univ x) (mem_univ y))).trans
    (Homeomorph.Set.univ X)

private def connectedComponentTriple {I : IdealRef} (p : Triple (Ref I)) :
    connectedComponent p ≃ₜ Ref I := by
  have := ref_connected I
  have heq : connectedComponent p = {p.1} ×ˢ (univ : Set (Ref I)) := by
    apply Subset.antisymm
    · have hcl : IsClopen ({p.1} ×ˢ (univ : Set (Ref I))) :=
        ⟨(isClosed_discrete {p.1}).prod isClosed_univ,
          (isOpen_discrete {p.1}).prod isOpen_univ⟩
      exact hcl.connectedComponent_subset ⟨rfl, trivial⟩
    · have hpre : IsPreconnected ((fun x : Ref I ↦ (p.1, x)) '' univ) :=
        isPreconnected_univ.image _ (continuous_const.prodMk continuous_id).continuousOn
      have himg : (fun x : Ref I ↦ (p.1, x)) '' univ = {p.1} ×ˢ (univ : Set (Ref I)) := by
        ext ⟨i, x⟩
        simp only [image_univ, mem_range, eq_comm, Prod.mk.injEq, exists_and_left, ↓existsAndEq,
            and_true, mem_prod, mem_singleton_iff, mem_univ]
      rw [← himg]
      exact hpre.subset_connectedComponent ⟨p.2, trivial, rfl⟩
  let f : Ref I ≃ₜ ({p.1} ×ˢ (univ : Set (Ref I)) : Set (Triple (Ref I))) :=
    { toFun := fun x ↦ ⟨(p.1, x), rfl, trivial⟩
      invFun := fun z ↦ z.val.2
      left_inv := fun _ ↦ rfl
      right_inv := fun z ↦ Subtype.ext (Prod.ext z.property.1.symm rfl)
      continuous_toFun := (continuous_const.prodMk continuous_id).subtype_mk _
      continuous_invFun := continuous_snd.comp continuous_subtypeVal }
  exact (Homeomorph.setCongr heq).trans f.symm

private def connectedComponentSpectrum (p : Spectrum) :
    connectedComponent p ≃ₜ Ref (I_cb p.1) :=
  (Homeomorph.setCongr (spectrum_connectedComponent p.1 p.2)).trans
    (isEmbedding_specMk p.1).toHomeomorph.symm

private theorem connectedComponent_discrete {Y : Type} [TopologicalSpace Y] [DiscreteTopology Y]
    (y : Y) : Subsingleton (connectedComponent y) := by
  have heq : connectedComponent y = {y} := connectedComponent_eq_singleton y
  rw [heq]
  infer_instance

private theorem ref_not_homeo_subsingleton (I : IdealRef) {Z : Type} [TopologicalSpace Z]
    [Subsingleton Z] : IsEmpty (Ref I ≃ₜ Z) := by
  refine ⟨fun e ↦ ?_⟩
  have := ref_nontrivial I
  obtain ⟨a, b, hab⟩ := exists_pair_ne (Ref I)
  exact hab (e.injective (Subsingleton.elim (e a) (e b)))

/-! ### Reusable builder for the 16 disconnected non-homogeneous torsion profiles -/

private theorem build_sum_profile {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] [T2Space Y] [Nonempty X] [Nonempty Y]
    [TorsionHomeomorphismGroup X] [TorsionHomeomorphismGroup Y]
    [OpenOrbitsSpace X] [OpenOrbitsSpace Y]
    (hnc : ¬ CompactSpace X) (hnm : ¬ MetrizableSpace X)
    (hcnt : ¬ CountableHomeomorphismGroup X) (hncog : ¬ CompactOpenHomeoGroup X)
    (hnslh : ¬ StronglyLocallyHomogeneousSpace X) (hnhfpp : ¬ HomeomorphismFixedPointProperty X)
    (hinv : ∀ e : (X ⊕ Y) ≃ₜ (X ⊕ Y), e '' range Sum.inl = range Sum.inl)
    {ab few fixed cdh : Prop}
    (hab : AbelianHomeomorphismGroup (X ⊕ Y) ↔ ab)
    (hfew : FinitelyManyOrbitsSpace (X ⊕ Y) ↔ few)
    (hfixed : HomeomorphismFixedPointProperty Y ↔ fixed)
    (hcdh : CountableDenseHomogeneousSpace (X ⊕ Y) ↔ cdh) :
    ∃ (Z : Type) (_ : TopologicalSpace Z),
      T1Space Z ∧ T2Space Z ∧ ¬ CompactSpace Z ∧ ¬ MetrizableSpace Z ∧
      ¬ CountableHomeomorphismGroup Z ∧ (AbelianHomeomorphismGroup Z ↔ ab) ∧
      TorsionHomeomorphismGroup Z ∧ ¬ CompactOpenHomeoGroup Z ∧
      ¬ HomogeneousSpace Z ∧ (FinitelyManyOrbitsSpace Z ↔ few) ∧
      OpenOrbitsSpace Z ∧ (HomeomorphismFixedPointProperty Z ↔ fixed) ∧
      ¬ StronglyLocallyHomogeneousSpace Z ∧ (CountableDenseHomogeneousSpace Z ↔ cdh) := by
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance,
    fun hc ↦ hnc (compactSpace_sum_iff.mp hc).1,
    fun hm ↦ hnm (metrizableSpace_sum_iff.mp hm).1,
    fun hc ↦ hcnt (sum_countableHomeo_reflects (X := X) (Y := Y)).1,
    hab, sum_torsion_of_inv hinv,
    fun hc ↦ hncog (sum_compactOpenHomeoGroup_reflects_left (X := X) (Y := Y)),
    sum_not_homogeneous_of_inv hinv, hfew, sum_openOrbits,
    Iff.trans ⟨fun h ↦ by_contra fun hy ↦ sum_not_hfpp_of_both hnhfpp hy h,
      fun _ ↦ sum_hfpp_of_right_of_inv hinv⟩ hfixed,
    fun hs ↦ hnslh (sum_slh_iff.mp hs).1, hcdh⟩

private theorem unit_hfpp : HomeomorphismFixedPointProperty Unit :=
  ⟨fun _ ↦ ⟨(), Subsingleton.elim _ _⟩⟩

private theorem bool_not_hfpp : ¬ HomeomorphismFixedPointProperty Bool :=
  fun _ ↦ not_subsingleton Bool discrete_hfpp_subsingleton

private theorem unit_openOrbits : OpenOrbitsSpace Unit := subsingleton_openOrbitsSpace

private theorem bool_openOrbits : OpenOrbitsSpace Bool := by
  have := bool_uniquelyHomogeneous
  have : HomogeneousSpace Bool := uniquelyHomogeneous_homogeneous
  exact homogeneous_openOrbits

private theorem unit_torsion : TorsionHomeomorphismGroup Unit :=
  subsingleton_torsionHomeomorphismGroup

private theorem bool_torsion : TorsionHomeomorphismGroup Bool := by
  have : FiniteHomeomorphismGroup Bool := finite_finiteHomeomorphismGroup
  exact finiteHomeomorphismGroup_torsionHomeomorphismGroup

private theorem ref_not_countable (I : IdealRef) : ¬ Countable (Ref I) := fun _ ↦
  VanMillProfile.not_countable (G := G)
    (Function.Injective.countable (f := (Ref.equivG I).symm) (Ref.equivG I).symm.injective)

private theorem triple_not_countable (I : IdealRef) : ¬ Countable (Triple (Ref I)) := fun _ ↦
  ref_not_countable I
    (Function.Injective.countable (f := fun x : Ref I ↦ ((0 : Fin 3), x))
      fun _ _ h ↦ (Prod.mk.inj h).2)

private theorem sum_not_countable_left {X Y : Type} (hX : ¬ Countable X) : ¬ Countable (X ⊕ Y) :=
  fun _ ↦ hX (Function.Injective.countable (f := (Sum.inl : X → X ⊕ Y)) Sum.inl_injective)

private theorem sum_cdh_of_not_separable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : ¬ SeparableSpace (X ⊕ Y)) : CountableDenseHomogeneousSpace (X ⊕ Y) :=
  ⟨fun D _ hDc hDd _ _ ↦ (h ⟨D, hDc, hDd⟩).elim⟩

private theorem sum_not_separable_left {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : ¬ SeparableSpace X) : ¬ SeparableSpace (X ⊕ Y) :=
  fun hs ↦ h (separableSpace_sum_iff.mp hs).1

private theorem sum_not_separable_right {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : ¬ SeparableSpace Y) : ¬ SeparableSpace (X ⊕ Y) :=
  fun hs ↦ h (separableSpace_sum_iff.mp hs).2

/-! ### The 18 verified open problem resolutions -/

/-- TBE-OP-6226. The cocountable refinement of van Mill's translation group. -/
public theorem op6226 : HomeomorphismProfile00011011011100101101000 := by
  refine ⟨Ref I_cc, inferInstance, ref_uniquelyHomogeneous I_cc, ref_not_compact I_cc,
    ref_t2 I_cc, ref_not_metrizable I_cc, ref_not_countableHomeo I_cc, ref_abelian I_cc,
    ref_torsion I_cc, ref_bihomogeneous I_cc, ref_not_compactOpenHomeoGroup I_cc,
    ref_I_cc_cdh, ref_not_admitsGroup I_cc⟩

/-- TBE-OP-6223. The countable-closure refinement of van Mill's translation group. -/
public theorem op6223 : HomeomorphismProfile00011011011100001101000 := by
  have := ref_separable_of_le_sep (I := I_sep) Subset.rfl
  have := ref_torsion I_sep
  refine ⟨Ref I_sep, inferInstance, ref_uniquelyHomogeneous I_sep, ref_not_compact I_sep,
    ref_t2 I_sep, ref_not_metrizable I_sep, ref_not_countableHomeo I_sep, ref_abelian I_sep,
    ref_torsion I_sep, ref_bihomogeneous I_sep, ref_not_compactOpenHomeoGroup I_sep,
    not_cdh_of_separable_uncountable_torsion (ref_not_countable I_sep),
    ref_not_admitsGroup I_sep⟩

/-- TBE-OP-6634. `Ref I_cc ⊕ Bool`. -/
public theorem op6634 : HomeomorphismProfile00011000001100101100000 := by
  have := ref_t2 I_cc
  have := ref_connected I_cc
  have := ref_uniquelyHomogeneous I_cc
  have : HomogeneousSpace (Ref I_cc) := uniquelyHomogeneous_homogeneous
  have : OpenOrbitsSpace (Ref I_cc) := homogeneous_openOrbits
  have : FinitelyManyOrbitsSpace (Ref I_cc) := homogeneous_finitelyManyOrbits
  have := ref_abelian I_cc
  have := ref_torsion I_cc
  have := bool_abelian
  have := bool_torsion
  have := bool_openOrbits
  have : FinitelyManyOrbitsSpace Bool := finite_finitelyManyOrbits
  have hinv := sum_preserves_inl_of_component_nonhomeo (X := Ref I_cc) (Y := Bool) fun x y ↦ by
    have := connectedComponent_discrete y
    exact ⟨fun e ↦ (ref_not_homeo_subsingleton I_cc).false
      ((connectedComponentHomeoUniv x).symm.trans e)⟩
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Ref I_cc) (Y := Bool)
      (ref_not_compact I_cc) (ref_not_metrizable I_cc) (ref_not_countableHomeo I_cc)
      (ref_not_compactOpenHomeoGroup I_cc) (ref_not_slh I_cc) (ref_not_hfpp I_cc) hinv
      (iff_true_intro (sum_abelian_of_inv hinv))
      (iff_true_intro sum_finitelyManyOrbits)
      (iff_false_intro bool_not_hfpp)
      (iff_true_intro (sum_cdh_of_not_separable (sum_not_separable_left ref_I_cc_not_separable)))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mpr trivial, h7, h8, h9, h10.mpr trivial, h11, h12.mp,
    h13, h14.mpr trivial⟩

/-- TBE-OP-6638. `Ref I_cc ⊕ Unit`. -/
public theorem op6638 : HomeomorphismProfile00011000001110101100000 := by
  have := ref_t2 I_cc
  have := ref_connected I_cc
  have := ref_uniquelyHomogeneous I_cc
  have : HomogeneousSpace (Ref I_cc) := uniquelyHomogeneous_homogeneous
  have : OpenOrbitsSpace (Ref I_cc) := homogeneous_openOrbits
  have : FinitelyManyOrbitsSpace (Ref I_cc) := homogeneous_finitelyManyOrbits
  have := ref_abelian I_cc
  have := ref_torsion I_cc
  have : AbelianHomeomorphismGroup Unit := subsingleton_abelianHomeomorphismGroup
  have := unit_torsion
  have := unit_openOrbits
  have : FinitelyManyOrbitsSpace Unit := finite_finitelyManyOrbits
  have hinv := sum_preserves_inl_of_component_nonhomeo (X := Ref I_cc) (Y := Unit) fun x y ↦ by
    have := connectedComponent_discrete y
    exact ⟨fun e ↦ (ref_not_homeo_subsingleton I_cc).false
      ((connectedComponentHomeoUniv x).symm.trans e)⟩
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Ref I_cc) (Y := Unit)
      (ref_not_compact I_cc) (ref_not_metrizable I_cc) (ref_not_countableHomeo I_cc)
      (ref_not_compactOpenHomeoGroup I_cc) (ref_not_slh I_cc) (ref_not_hfpp I_cc) hinv
      (iff_true_intro (sum_abelian_of_inv hinv))
      (iff_true_intro sum_finitelyManyOrbits)
      (iff_true_intro unit_hfpp)
      (iff_true_intro (sum_cdh_of_not_separable (sum_not_separable_left ref_I_cc_not_separable)))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mpr trivial, h7, h8, h9, h10.mpr trivial, h11,
    h12.mpr trivial, h13, h14.mpr trivial⟩

/-- TBE-OP-6632. `Ref I_sep ⊕ Bool`. -/
public theorem op6632 : HomeomorphismProfile00011000001100001100000 := by
  have := ref_t2 I_sep
  have := ref_connected I_sep
  have := ref_uniquelyHomogeneous I_sep
  have : HomogeneousSpace (Ref I_sep) := uniquelyHomogeneous_homogeneous
  have : OpenOrbitsSpace (Ref I_sep) := homogeneous_openOrbits
  have : FinitelyManyOrbitsSpace (Ref I_sep) := homogeneous_finitelyManyOrbits
  have := ref_abelian I_sep
  have := ref_torsion I_sep
  have := ref_separable_of_le_sep (I := I_sep) Subset.rfl
  have := bool_abelian
  have := bool_torsion
  have := bool_openOrbits
  have : FinitelyManyOrbitsSpace Bool := finite_finitelyManyOrbits
  have hinv := sum_preserves_inl_of_component_nonhomeo (X := Ref I_sep) (Y := Bool) fun x y ↦ by
    have := connectedComponent_discrete y
    exact ⟨fun e ↦ (ref_not_homeo_subsingleton I_sep).false
      ((connectedComponentHomeoUniv x).symm.trans e)⟩
  have : TorsionHomeomorphismGroup (Ref I_sep ⊕ Bool) := sum_torsion_of_inv hinv
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Ref I_sep) (Y := Bool)
      (ref_not_compact I_sep) (ref_not_metrizable I_sep) (ref_not_countableHomeo I_sep)
      (ref_not_compactOpenHomeoGroup I_sep) (ref_not_slh I_sep) (ref_not_hfpp I_sep) hinv
      (iff_true_intro (sum_abelian_of_inv hinv))
      (iff_true_intro sum_finitelyManyOrbits)
      (iff_false_intro bool_not_hfpp)
      (iff_false_intro (not_cdh_of_separable_uncountable_torsion
        (sum_not_countable_left (ref_not_countable I_sep))))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mpr trivial, h7, h8, h9, h10.mpr trivial, h11, h12.mp,
    h13, h14.mp⟩

/-- TBE-OP-6636. `Ref I_sep ⊕ Unit`. -/
public theorem op6636 : HomeomorphismProfile00011000001110001100000 := by
  have := ref_t2 I_sep
  have := ref_connected I_sep
  have := ref_uniquelyHomogeneous I_sep
  have : HomogeneousSpace (Ref I_sep) := uniquelyHomogeneous_homogeneous
  have : OpenOrbitsSpace (Ref I_sep) := homogeneous_openOrbits
  have : FinitelyManyOrbitsSpace (Ref I_sep) := homogeneous_finitelyManyOrbits
  have := ref_abelian I_sep
  have := ref_torsion I_sep
  have := ref_separable_of_le_sep (I := I_sep) Subset.rfl
  have : AbelianHomeomorphismGroup Unit := subsingleton_abelianHomeomorphismGroup
  have := unit_torsion
  have := unit_openOrbits
  have : FinitelyManyOrbitsSpace Unit := finite_finitelyManyOrbits
  have hinv := sum_preserves_inl_of_component_nonhomeo (X := Ref I_sep) (Y := Unit) fun x y ↦ by
    have := connectedComponent_discrete y
    exact ⟨fun e ↦ (ref_not_homeo_subsingleton I_sep).false
      ((connectedComponentHomeoUniv x).symm.trans e)⟩
  have : TorsionHomeomorphismGroup (Ref I_sep ⊕ Unit) := sum_torsion_of_inv hinv
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Ref I_sep) (Y := Unit)
      (ref_not_compact I_sep) (ref_not_metrizable I_sep) (ref_not_countableHomeo I_sep)
      (ref_not_compactOpenHomeoGroup I_sep) (ref_not_slh I_sep) (ref_not_hfpp I_sep) hinv
      (iff_true_intro (sum_abelian_of_inv hinv))
      (iff_true_intro sum_finitelyManyOrbits)
      (iff_true_intro unit_hfpp)
      (iff_false_intro (not_cdh_of_separable_uncountable_torsion
        (sum_not_countable_left (ref_not_countable I_sep))))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mpr trivial, h7, h8, h9, h10.mpr trivial, h11,
    h12.mpr trivial, h13, h14.mp⟩

/-- TBE-OP-6582. `Triple (Ref I_cc) ⊕ Bool`. -/
public theorem op6582 : HomeomorphismProfile00001000001100101100000 := by
  have := ref_t2 I_cc
  have : Nonempty (Triple (Ref I_cc)) := ⟨(0, ⟨0⟩)⟩
  have := triple_homogeneous I_cc
  have : OpenOrbitsSpace (Triple (Ref I_cc)) := homogeneous_openOrbits
  have : FinitelyManyOrbitsSpace (Triple (Ref I_cc)) := homogeneous_finitelyManyOrbits
  have := triple_torsion I_cc
  have := bool_torsion
  have := bool_openOrbits
  have : FinitelyManyOrbitsSpace Bool := finite_finitelyManyOrbits
  have hinv := sum_preserves_inl_of_component_nonhomeo (X := Triple (Ref I_cc)) (Y := Bool)
    fun x y ↦ by
      have := connectedComponent_discrete y
      exact ⟨fun e ↦ (ref_not_homeo_subsingleton I_cc).false
        ((connectedComponentTriple x).symm.trans e)⟩
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Triple (Ref I_cc)) (Y := Bool)
      (triple_not_compact I_cc) (triple_not_metrizable I_cc) (triple_not_countableHomeo I_cc)
      (triple_not_compactOpenHomeoGroup I_cc) (triple_not_slh I_cc) (triple_not_hfpp I_cc) hinv
      (iff_false_intro fun _ ↦ triple_not_abelian I_cc (sum_abelian_reflects (Y := Bool)).1)
      (iff_true_intro sum_finitelyManyOrbits)
      (iff_false_intro bool_not_hfpp)
      (iff_true_intro (sum_cdh_of_not_separable
        (sum_not_separable_left triple_not_separable_cc)))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mp, h7, h8, h9, h10.mpr trivial, h11, h12.mp,
    h13, h14.mpr trivial⟩

/-- TBE-OP-6590. `Triple (Ref I_cc) ⊕ Unit`. -/
public theorem op6590 : HomeomorphismProfile00001000001110101100000 := by
  have := ref_t2 I_cc
  have : Nonempty (Triple (Ref I_cc)) := ⟨(0, ⟨0⟩)⟩
  have := triple_homogeneous I_cc
  have : OpenOrbitsSpace (Triple (Ref I_cc)) := homogeneous_openOrbits
  have : FinitelyManyOrbitsSpace (Triple (Ref I_cc)) := homogeneous_finitelyManyOrbits
  have := triple_torsion I_cc
  have := unit_torsion
  have := unit_openOrbits
  have : FinitelyManyOrbitsSpace Unit := finite_finitelyManyOrbits
  have hinv := sum_preserves_inl_of_component_nonhomeo (X := Triple (Ref I_cc)) (Y := Unit)
    fun x y ↦ by
      have := connectedComponent_discrete y
      exact ⟨fun e ↦ (ref_not_homeo_subsingleton I_cc).false
        ((connectedComponentTriple x).symm.trans e)⟩
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Triple (Ref I_cc)) (Y := Unit)
      (triple_not_compact I_cc) (triple_not_metrizable I_cc) (triple_not_countableHomeo I_cc)
      (triple_not_compactOpenHomeoGroup I_cc) (triple_not_slh I_cc) (triple_not_hfpp I_cc) hinv
      (iff_false_intro fun _ ↦ triple_not_abelian I_cc (sum_abelian_reflects (Y := Unit)).1)
      (iff_true_intro sum_finitelyManyOrbits)
      (iff_true_intro unit_hfpp)
      (iff_true_intro (sum_cdh_of_not_separable
        (sum_not_separable_left triple_not_separable_cc)))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mp, h7, h8, h9, h10.mpr trivial, h11,
    h12.mpr trivial, h13, h14.mpr trivial⟩

/-- TBE-OP-6580. `Triple (Ref I_sep) ⊕ Bool`. -/
public theorem op6580 : HomeomorphismProfile00001000001100001100000 := by
  have := ref_t2 I_sep
  have : Nonempty (Triple (Ref I_sep)) := ⟨(0, ⟨0⟩)⟩
  have := triple_homogeneous I_sep
  have : OpenOrbitsSpace (Triple (Ref I_sep)) := homogeneous_openOrbits
  have : FinitelyManyOrbitsSpace (Triple (Ref I_sep)) := homogeneous_finitelyManyOrbits
  have := triple_torsion I_sep
  have := triple_separable_sep
  have := bool_torsion
  have := bool_openOrbits
  have : FinitelyManyOrbitsSpace Bool := finite_finitelyManyOrbits
  have hinv := sum_preserves_inl_of_component_nonhomeo (X := Triple (Ref I_sep)) (Y := Bool)
    fun x y ↦ by
      have := connectedComponent_discrete y
      exact ⟨fun e ↦ (ref_not_homeo_subsingleton I_sep).false
        ((connectedComponentTriple x).symm.trans e)⟩
  have : TorsionHomeomorphismGroup (Triple (Ref I_sep) ⊕ Bool) := sum_torsion_of_inv hinv
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Triple (Ref I_sep)) (Y := Bool)
      (triple_not_compact I_sep) (triple_not_metrizable I_sep) (triple_not_countableHomeo I_sep)
      (triple_not_compactOpenHomeoGroup I_sep) (triple_not_slh I_sep) (triple_not_hfpp I_sep) hinv
      (iff_false_intro fun _ ↦ triple_not_abelian I_sep (sum_abelian_reflects (Y := Bool)).1)
      (iff_true_intro sum_finitelyManyOrbits)
      (iff_false_intro bool_not_hfpp)
      (iff_false_intro (not_cdh_of_separable_uncountable_torsion
        (sum_not_countable_left (triple_not_countable I_sep))))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mp, h7, h8, h9, h10.mpr trivial, h11, h12.mp,
    h13, h14.mp⟩

/-- TBE-OP-6588. `Triple (Ref I_sep) ⊕ Unit`. -/
public theorem op6588 : HomeomorphismProfile00001000001110001100000 := by
  have := ref_t2 I_sep
  have : Nonempty (Triple (Ref I_sep)) := ⟨(0, ⟨0⟩)⟩
  have := triple_homogeneous I_sep
  have : OpenOrbitsSpace (Triple (Ref I_sep)) := homogeneous_openOrbits
  have : FinitelyManyOrbitsSpace (Triple (Ref I_sep)) := homogeneous_finitelyManyOrbits
  have := triple_torsion I_sep
  have := triple_separable_sep
  have := unit_torsion
  have := unit_openOrbits
  have : FinitelyManyOrbitsSpace Unit := finite_finitelyManyOrbits
  have hinv := sum_preserves_inl_of_component_nonhomeo (X := Triple (Ref I_sep)) (Y := Unit)
    fun x y ↦ by
      have := connectedComponent_discrete y
      exact ⟨fun e ↦ (ref_not_homeo_subsingleton I_sep).false
        ((connectedComponentTriple x).symm.trans e)⟩
  have : TorsionHomeomorphismGroup (Triple (Ref I_sep) ⊕ Unit) := sum_torsion_of_inv hinv
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Triple (Ref I_sep)) (Y := Unit)
      (triple_not_compact I_sep) (triple_not_metrizable I_sep) (triple_not_countableHomeo I_sep)
      (triple_not_compactOpenHomeoGroup I_sep) (triple_not_slh I_sep) (triple_not_hfpp I_sep) hinv
      (iff_false_intro fun _ ↦ triple_not_abelian I_sep (sum_abelian_reflects (Y := Unit)).1)
      (iff_true_intro sum_finitelyManyOrbits)
      (iff_true_intro unit_hfpp)
      (iff_false_intro (not_cdh_of_separable_uncountable_torsion
        (sum_not_countable_left (triple_not_countable I_sep))))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mp, h7, h8, h9, h10.mpr trivial, h11,
    h12.mpr trivial, h13, h14.mp⟩

/-- TBE-OP-6624. The countable CB-rank spectrum `Spectrum`. -/
public theorem op6624 : HomeomorphismProfile00011000000100001100000 := by
  have := spectrum_t2
  have := spectrum_separable
  have := spectrum_torsion
  exact ⟨Spectrum, inferInstance, inferInstance, spectrum_t2, spectrum_not_compact,
    spectrum_not_metrizable, spectrum_not_countableHomeo, spectrum_abelian, spectrum_torsion,
    spectrum_not_compactOpenHomeoGroup, spectrum_not_homogeneous,
    spectrum_not_finitelyManyOrbits, spectrum_openOrbits, spectrum_not_hfpp,
    spectrum_not_slh, not_cdh_of_separable_uncountable_torsion spectrum_not_countable⟩

/-- TBE-OP-6628. `Spectrum ⊕ Unit`. -/
public theorem op6628 : HomeomorphismProfile00011000000110001100000 := by
  have := spectrum_t2
  have : Nonempty Spectrum := ⟨⟨0, ⟨0⟩⟩⟩
  have := spectrum_abelian
  have := spectrum_torsion
  have := spectrum_openOrbits
  have := spectrum_separable
  have : AbelianHomeomorphismGroup Unit := subsingleton_abelianHomeomorphismGroup
  have := unit_torsion
  have := unit_openOrbits
  have hinv := sum_preserves_inl_of_component_nonhomeo (X := Spectrum) (Y := Unit) fun x y ↦ by
    have := connectedComponent_discrete y
    exact ⟨fun e ↦ (ref_not_homeo_subsingleton (I_cb x.1)).false
      ((connectedComponentSpectrum x).symm.trans e)⟩
  have : TorsionHomeomorphismGroup (Spectrum ⊕ Unit) := sum_torsion_of_inv hinv
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Spectrum) (Y := Unit)
      spectrum_not_compact spectrum_not_metrizable spectrum_not_countableHomeo
      spectrum_not_compactOpenHomeoGroup spectrum_not_slh spectrum_not_hfpp hinv
      (iff_true_intro (sum_abelian_of_inv hinv))
      (iff_false_intro fun _ ↦ spectrum_not_finitelyManyOrbits
        (sum_finitelyManyOrbits_reflects_of_inv hinv).1)
      (iff_true_intro unit_hfpp)
      (iff_false_intro (not_cdh_of_separable_uncountable_torsion
        (sum_not_countable_left spectrum_not_countable)))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mpr trivial, h7, h8, h9, h10.mp, h11,
    h12.mpr trivial, h13, h14.mp⟩

/-- TBE-OP-6626. `Spectrum ⊕ Ref I_cc`. -/
public theorem op6626 : HomeomorphismProfile00011000000100101100000 := by
  have := spectrum_t2
  have : Nonempty Spectrum := ⟨⟨0, ⟨0⟩⟩⟩
  have := spectrum_abelian
  have := spectrum_torsion
  have := spectrum_openOrbits
  have := ref_t2 I_cc
  have := ref_connected I_cc
  have := ref_uniquelyHomogeneous I_cc
  have : HomogeneousSpace (Ref I_cc) := uniquelyHomogeneous_homogeneous
  have : OpenOrbitsSpace (Ref I_cc) := homogeneous_openOrbits
  have := ref_abelian I_cc
  have := ref_torsion I_cc
  have hinv := sum_preserves_inl_of_component_nonhomeo (X := Spectrum) (Y := Ref I_cc)
    fun x y ↦ ⟨fun e ↦ (ref_not_homeo_cc_of_separable (I_cb_le_sep x.1)).false
      (((connectedComponentSpectrum x).symm.trans e).trans (connectedComponentHomeoUniv y))⟩
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Spectrum) (Y := Ref I_cc)
      spectrum_not_compact spectrum_not_metrizable spectrum_not_countableHomeo
      spectrum_not_compactOpenHomeoGroup spectrum_not_slh spectrum_not_hfpp hinv
      (iff_true_intro (sum_abelian_of_inv hinv))
      (iff_false_intro fun _ ↦ spectrum_not_finitelyManyOrbits
        (sum_finitelyManyOrbits_reflects_of_inv hinv).1)
      (iff_false_intro (ref_not_hfpp I_cc))
      (iff_true_intro (sum_cdh_of_not_separable
        (sum_not_separable_right ref_I_cc_not_separable)))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mpr trivial, h7, h8, h9, h10.mp, h11, h12.mp,
    h13, h14.mpr trivial⟩

/-- TBE-OP-6630. `(Spectrum ⊕ Ref I_cc) ⊕ Unit`. -/
public theorem op6630 : HomeomorphismProfile00011000000110101100000 := by
  have := spectrum_t2
  have : Nonempty Spectrum := ⟨⟨0, ⟨0⟩⟩⟩
  have := spectrum_abelian
  have := spectrum_torsion
  have := spectrum_openOrbits
  have := ref_t2 I_cc
  have := ref_connected I_cc
  have := ref_uniquelyHomogeneous I_cc
  have : HomogeneousSpace (Ref I_cc) := uniquelyHomogeneous_homogeneous
  have : OpenOrbitsSpace (Ref I_cc) := homogeneous_openOrbits
  have := ref_abelian I_cc
  have := ref_torsion I_cc
  have hinv1 := sum_preserves_inl_of_component_nonhomeo (X := Spectrum) (Y := Ref I_cc)
    fun x y ↦ ⟨fun e ↦ (ref_not_homeo_cc_of_separable (I_cb_le_sep x.1)).false
      (((connectedComponentSpectrum x).symm.trans e).trans (connectedComponentHomeoUniv y))⟩
  have : AbelianHomeomorphismGroup (Spectrum ⊕ Ref I_cc) := sum_abelian_of_inv hinv1
  have : TorsionHomeomorphismGroup (Spectrum ⊕ Ref I_cc) := sum_torsion_of_inv hinv1
  have : OpenOrbitsSpace (Spectrum ⊕ Ref I_cc) := sum_openOrbits
  have : AbelianHomeomorphismGroup Unit := subsingleton_abelianHomeomorphismGroup
  have := unit_torsion
  have := unit_openOrbits
  have hinv2 := sum_preserves_inl_of_component_nonhomeo (X := Spectrum ⊕ Ref I_cc) (Y := Unit)
    fun p y ↦ by
      have := connectedComponent_discrete y
      rcases p with x | x
      · exact ⟨fun e ↦ (ref_not_homeo_subsingleton (I_cb x.1)).false
          (((connectedComponentSumInlHomeo x).trans (connectedComponentSpectrum x)).symm.trans e)⟩
      · exact ⟨fun e ↦ (ref_not_homeo_subsingleton I_cc).false
          (((connectedComponentSumInrHomeo x).trans (connectedComponentHomeoUniv x)).symm.trans e)⟩
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Spectrum ⊕ Ref I_cc) (Y := Unit)
      (fun hc ↦ spectrum_not_compact (compactSpace_sum_iff.mp hc).1)
      (fun hm ↦ spectrum_not_metrizable (metrizableSpace_sum_iff.mp hm).1)
      (fun hc ↦ spectrum_not_countableHomeo
        (sum_countableHomeo_reflects (X := Spectrum) (Y := Ref I_cc)).1)
      (fun hc ↦ spectrum_not_compactOpenHomeoGroup
        (sum_compactOpenHomeoGroup_reflects_left (X := Spectrum) (Y := Ref I_cc)))
      (fun hs ↦ spectrum_not_slh (sum_slh_iff.mp hs).1)
      (sum_not_hfpp_of_both spectrum_not_hfpp (ref_not_hfpp I_cc)) hinv2
      (iff_true_intro (sum_abelian_of_inv hinv2))
      (iff_false_intro fun _ ↦ by
        have := (sum_finitelyManyOrbits_reflects_of_inv hinv2).1
        exact spectrum_not_finitelyManyOrbits (sum_finitelyManyOrbits_reflects_of_inv hinv1).1)
      (iff_true_intro unit_hfpp)
      (iff_true_intro (sum_cdh_of_not_separable
        (sum_not_separable_left (sum_not_separable_right ref_I_cc_not_separable))))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mpr trivial, h7, h8, h9, h10.mp, h11,
    h12.mpr trivial, h13, h14.mpr trivial⟩

/-- TBE-OP-6564. `Spectrum ⊕ Triple (Ref I_sep)`. -/
public theorem op6564 : HomeomorphismProfile00001000000100001100000 := by
  have := spectrum_t2
  have : Nonempty Spectrum := ⟨⟨0, ⟨0⟩⟩⟩
  have := spectrum_torsion
  have := spectrum_openOrbits
  have := spectrum_separable
  have := ref_t2 I_sep
  have : Nonempty (Triple (Ref I_sep)) := ⟨(0, ⟨0⟩)⟩
  have := triple_homogeneous I_sep
  have : OpenOrbitsSpace (Triple (Ref I_sep)) := homogeneous_openOrbits
  have := triple_torsion I_sep
  have := triple_separable_sep
  have hinv := sum_preserves_inl_of_component_nonhomeo (X := Spectrum) (Y := Triple (Ref I_sep))
    fun x y ↦ ⟨fun e ↦ (ref_I_cb_not_homeo_sep x.1).false
      (((connectedComponentSpectrum x).symm.trans e).trans (connectedComponentTriple y))⟩
  have : TorsionHomeomorphismGroup (Spectrum ⊕ Triple (Ref I_sep)) := sum_torsion_of_inv hinv
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Spectrum) (Y := Triple (Ref I_sep))
      spectrum_not_compact spectrum_not_metrizable spectrum_not_countableHomeo
      spectrum_not_compactOpenHomeoGroup spectrum_not_slh spectrum_not_hfpp hinv
      (iff_false_intro fun _ ↦ triple_not_abelian I_sep (sum_abelian_reflects (X := Spectrum)).2)
      (iff_false_intro fun _ ↦ spectrum_not_finitelyManyOrbits
        (sum_finitelyManyOrbits_reflects_of_inv hinv).1)
      (iff_false_intro (triple_not_hfpp I_sep))
      (iff_false_intro (not_cdh_of_separable_uncountable_torsion
        (sum_not_countable_left spectrum_not_countable)))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mp, h7, h8, h9, h10.mp, h11, h12.mp, h13, h14.mp⟩

/-- TBE-OP-6572. `(Spectrum ⊕ Triple (Ref I_sep)) ⊕ Unit`. -/
public theorem op6572 : HomeomorphismProfile00001000000110001100000 := by
  have := spectrum_t2
  have : Nonempty Spectrum := ⟨⟨0, ⟨0⟩⟩⟩
  have := spectrum_torsion
  have := spectrum_openOrbits
  have := spectrum_separable
  have := ref_t2 I_sep
  have : Nonempty (Triple (Ref I_sep)) := ⟨(0, ⟨0⟩)⟩
  have := triple_homogeneous I_sep
  have : OpenOrbitsSpace (Triple (Ref I_sep)) := homogeneous_openOrbits
  have := triple_torsion I_sep
  have := triple_separable_sep
  have hinv1 := sum_preserves_inl_of_component_nonhomeo (X := Spectrum) (Y := Triple (Ref I_sep))
    fun x y ↦ ⟨fun e ↦ (ref_I_cb_not_homeo_sep x.1).false
      (((connectedComponentSpectrum x).symm.trans e).trans (connectedComponentTriple y))⟩
  have : TorsionHomeomorphismGroup (Spectrum ⊕ Triple (Ref I_sep)) := sum_torsion_of_inv hinv1
  have : OpenOrbitsSpace (Spectrum ⊕ Triple (Ref I_sep)) := sum_openOrbits
  have := unit_torsion
  have := unit_openOrbits
  have hinv2 := sum_preserves_inl_of_component_nonhomeo
    (X := Spectrum ⊕ Triple (Ref I_sep)) (Y := Unit) fun p y ↦ by
      have := connectedComponent_discrete y
      rcases p with x | x
      · exact ⟨fun e ↦ (ref_not_homeo_subsingleton (I_cb x.1)).false
          (((connectedComponentSumInlHomeo x).trans (connectedComponentSpectrum x)).symm.trans e)⟩
      · exact ⟨fun e ↦ (ref_not_homeo_subsingleton I_sep).false
          (((connectedComponentSumInrHomeo x).trans (connectedComponentTriple x)).symm.trans e)⟩
  have : TorsionHomeomorphismGroup ((Spectrum ⊕ Triple (Ref I_sep)) ⊕ Unit) :=
    sum_torsion_of_inv hinv2
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Spectrum ⊕ Triple (Ref I_sep)) (Y := Unit)
      (fun hc ↦ spectrum_not_compact (compactSpace_sum_iff.mp hc).1)
      (fun hm ↦ spectrum_not_metrizable (metrizableSpace_sum_iff.mp hm).1)
      (fun hc ↦ spectrum_not_countableHomeo
        (sum_countableHomeo_reflects (X := Spectrum) (Y := Triple (Ref I_sep))).1)
      (fun hc ↦ spectrum_not_compactOpenHomeoGroup
        (sum_compactOpenHomeoGroup_reflects_left (X := Spectrum) (Y := Triple (Ref I_sep))))
      (fun hs ↦ spectrum_not_slh (sum_slh_iff.mp hs).1)
      (sum_not_hfpp_of_both spectrum_not_hfpp (triple_not_hfpp I_sep)) hinv2
      (iff_false_intro fun _ ↦ by
        have := (sum_abelian_reflects (X := Spectrum ⊕ Triple (Ref I_sep)) (Y := Unit)).1
        exact triple_not_abelian I_sep
          (sum_abelian_reflects (X := Spectrum) (Y := Triple (Ref I_sep))).2)
      (iff_false_intro fun _ ↦ by
        have := (sum_finitelyManyOrbits_reflects_of_inv hinv2).1
        exact spectrum_not_finitelyManyOrbits (sum_finitelyManyOrbits_reflects_of_inv hinv1).1)
      (iff_true_intro unit_hfpp)
      (iff_false_intro (not_cdh_of_separable_uncountable_torsion
        (sum_not_countable_left (sum_not_countable_left spectrum_not_countable))))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mp, h7, h8, h9, h10.mp, h11,
    h12.mpr trivial, h13, h14.mp⟩

/-- TBE-OP-6566. `Spectrum ⊕ Triple (Ref I_cc)`. -/
public theorem op6566 : HomeomorphismProfile00001000000100101100000 := by
  have := spectrum_t2
  have : Nonempty Spectrum := ⟨⟨0, ⟨0⟩⟩⟩
  have := spectrum_torsion
  have := spectrum_openOrbits
  have := ref_t2 I_cc
  have : Nonempty (Triple (Ref I_cc)) := ⟨(0, ⟨0⟩)⟩
  have := triple_homogeneous I_cc
  have : OpenOrbitsSpace (Triple (Ref I_cc)) := homogeneous_openOrbits
  have := triple_torsion I_cc
  have hinv := sum_preserves_inl_of_component_nonhomeo (X := Spectrum) (Y := Triple (Ref I_cc))
    fun x y ↦ ⟨fun e ↦ (ref_not_homeo_cc_of_separable (I_cb_le_sep x.1)).false
      (((connectedComponentSpectrum x).symm.trans e).trans (connectedComponentTriple y))⟩
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Spectrum) (Y := Triple (Ref I_cc))
      spectrum_not_compact spectrum_not_metrizable spectrum_not_countableHomeo
      spectrum_not_compactOpenHomeoGroup spectrum_not_slh spectrum_not_hfpp hinv
      (iff_false_intro fun _ ↦ triple_not_abelian I_cc (sum_abelian_reflects (X := Spectrum)).2)
      (iff_false_intro fun _ ↦ spectrum_not_finitelyManyOrbits
        (sum_finitelyManyOrbits_reflects_of_inv hinv).1)
      (iff_false_intro (triple_not_hfpp I_cc))
      (iff_true_intro (sum_cdh_of_not_separable
        (sum_not_separable_right triple_not_separable_cc)))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mp, h7, h8, h9, h10.mp, h11, h12.mp,
    h13, h14.mpr trivial⟩

/-- TBE-OP-6574. `(Spectrum ⊕ Triple (Ref I_cc)) ⊕ Unit`. -/
public theorem op6574 : HomeomorphismProfile00001000000110101100000 := by
  have := spectrum_t2
  have : Nonempty Spectrum := ⟨⟨0, ⟨0⟩⟩⟩
  have := spectrum_torsion
  have := spectrum_openOrbits
  have := ref_t2 I_cc
  have : Nonempty (Triple (Ref I_cc)) := ⟨(0, ⟨0⟩)⟩
  have := triple_homogeneous I_cc
  have : OpenOrbitsSpace (Triple (Ref I_cc)) := homogeneous_openOrbits
  have := triple_torsion I_cc
  have hinv1 := sum_preserves_inl_of_component_nonhomeo (X := Spectrum) (Y := Triple (Ref I_cc))
    fun x y ↦ ⟨fun e ↦ (ref_not_homeo_cc_of_separable (I_cb_le_sep x.1)).false
      (((connectedComponentSpectrum x).symm.trans e).trans (connectedComponentTriple y))⟩
  have : TorsionHomeomorphismGroup (Spectrum ⊕ Triple (Ref I_cc)) := sum_torsion_of_inv hinv1
  have : OpenOrbitsSpace (Spectrum ⊕ Triple (Ref I_cc)) := sum_openOrbits
  have := unit_torsion
  have := unit_openOrbits
  have hinv2 := sum_preserves_inl_of_component_nonhomeo
    (X := Spectrum ⊕ Triple (Ref I_cc)) (Y := Unit) fun p y ↦ by
      have := connectedComponent_discrete y
      rcases p with x | x
      · exact ⟨fun e ↦ (ref_not_homeo_subsingleton (I_cb x.1)).false
          (((connectedComponentSumInlHomeo x).trans (connectedComponentSpectrum x)).symm.trans e)⟩
      · exact ⟨fun e ↦ (ref_not_homeo_subsingleton I_cc).false
          (((connectedComponentSumInrHomeo x).trans (connectedComponentTriple x)).symm.trans e)⟩
  obtain ⟨Z, tZ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    build_sum_profile (X := Spectrum ⊕ Triple (Ref I_cc)) (Y := Unit)
      (fun hc ↦ spectrum_not_compact (compactSpace_sum_iff.mp hc).1)
      (fun hm ↦ spectrum_not_metrizable (metrizableSpace_sum_iff.mp hm).1)
      (fun hc ↦ spectrum_not_countableHomeo
        (sum_countableHomeo_reflects (X := Spectrum) (Y := Triple (Ref I_cc))).1)
      (fun hc ↦ spectrum_not_compactOpenHomeoGroup
        (sum_compactOpenHomeoGroup_reflects_left (X := Spectrum) (Y := Triple (Ref I_cc))))
      (fun hs ↦ spectrum_not_slh (sum_slh_iff.mp hs).1)
      (sum_not_hfpp_of_both spectrum_not_hfpp (triple_not_hfpp I_cc)) hinv2
      (iff_false_intro fun _ ↦ by
        have := (sum_abelian_reflects (X := Spectrum ⊕ Triple (Ref I_cc)) (Y := Unit)).1
        exact triple_not_abelian I_cc
          (sum_abelian_reflects (X := Spectrum) (Y := Triple (Ref I_cc))).2)
      (iff_false_intro fun _ ↦ by
        have := (sum_finitelyManyOrbits_reflects_of_inv hinv2).1
        exact spectrum_not_finitelyManyOrbits (sum_finitelyManyOrbits_reflects_of_inv hinv1).1)
      (iff_true_intro unit_hfpp)
      (iff_true_intro (sum_cdh_of_not_separable
        (sum_not_separable_left (sum_not_separable_right triple_not_separable_cc))))
  exact ⟨Z, tZ, h1, h2, h3, h4, h5, h6.mp, h7, h8, h9, h10.mp, h11,
    h12.mpr trivial, h13, h14.mpr trivial⟩

end TopologyByExample.OpenProblems.Solutions.AgyHomeoVanMillRefinements

end
end _Consolidated_001
