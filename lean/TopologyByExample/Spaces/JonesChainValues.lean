/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountablyCompactChains
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Theorems.TailCleanupMainClosures

/-!
# Cellularity, size and real functions of the countably compact Jones chains

A Jones chain over a space of cardinality `𝔠` has cardinality `𝔠`. If the two glued closed sets
together have dense complement, then the countable chain condition passes from the chain to the
space, and if the space is completely regular, the chain has a nonconstant continuous real
function. We apply this to the chains over the long ray, over the product of the long ray with the
compactified strip, and over the convex extension of Vaughan's space. The convex extension itself
has cardinality `𝔠`, uncountable cellularity, and is not weakly locally compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal Order

namespace TopologyByExample

namespace DoubleJones.Data

variable {Y : Type*} [TopologicalSpace Y] (d : Data Y)

/-- The countable chain condition passes from a Jones chain to the space from which it is built, if
the two glued sets have dense complement. -/
theorem countableChainCondition_of_space (hd : Dense (d.H ∪ d.K)ᶜ)
    (h : ∀ S : Set (Set (Space d)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S hS hdis
  let F (s : Set Y) : Set (Space d) := d.chart 0 '' (s ∩ (d.H ∪ d.K)ᶜ)
  have hne (s) (hs : s ∈ S) : (s ∩ (d.H ∪ d.K)ᶜ).Nonempty :=
    hd.inter_open_nonempty s (hS s hs).1 (hS s hs).2
  have hF : S.PairwiseDisjoint F := fun s hs t ht hst ↦
    (disjoint_image_iff (d.closedEmbedding_chart 0).injective).2
      ((hdis hs ht hst).mono inter_subset_left inter_subset_left)
  have hinj : InjOn F S := fun s hs t ht hst ↦ by
    by_contra hne'
    have h1 : Disjoint (F s) (F t) := hF hs ht hne'
    rw [hst, disjoint_self, bot_eq_empty, image_eq_empty] at h1
    exact (hne t ht).ne_empty h1
  refine countable_of_injective_of_countable_image hinj (h (F '' S) ?_ ?_)
  · rintro _ ⟨s, hs, rfl⟩
    refine ⟨d.isOpen_chart_image ((hS s hs).1.inter (d.closedH.union d.closedK).isOpen_compl)
      ?_ ?_ 0, (hne s hs).image _⟩
    · exact disjoint_left.2 fun x hx hx' ↦ hx.2 (Or.inl hx')
    · exact disjoint_left.2 fun x hx hx' ↦ hx.2 (Or.inr hx')
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hst
    exact hF hs ht fun h' ↦ hst (congrArg F h')

/-- A Jones chain over a completely regular space has a nonconstant continuous real function, if
some point is not glued. -/
theorem not_stronglyConnectedSpace [CompletelyRegularSpace Y] {y : Y} (hy : y ∉ d.H ∪ d.K) :
    ¬ StronglyConnectedSpace (Space d) := fun h ↦ by
  classical
  obtain ⟨g, hg, hgy, hg1⟩ := CompletelyRegularSpace.completely_regular y (d.H ∪ d.K)
    (d.closedH.union d.closedK) hy
  let F : Space d → ℝ
    | .neg => 1
    | .pos => 1
    | .point k z => if k = 0 then (g z : ℝ) else 1
  have hF0 (z : Y) : F (d.chart 0 z) = g z := by
    have h0 : d.slot 0 z = 0 := by
      unfold slot
      split_ifs <;> rfl
    simp only [F, chart, h0, ↓reduceIte]
  have hF (n : ℤ) (hn : n ≠ 0) (z : Y) : F (d.chart n z) = 1 := by
    simp only [F, chart]
    split_ifs with hs
    · have hz : z ∈ d.H ∪ d.K := by
        by_contra hz
        rw [mem_union, not_or] at hz
        simp only [slot, hz.1, hz.2, ↓reduceIte] at hs
        exact hn hs
      rw [hg1 hz]
      rfl
    · rfl
  have hc : Continuous F := by
    refine continuous_def.2 fun V hV ↦ d.isOpen_iff.2 ⟨fun n ↦ ?_, fun h1 ↦ ?_, fun h1 ↦ ?_⟩
    · by_cases hn : n = 0
      · subst hn
        have h2 : d.chart 0 ⁻¹' (F ⁻¹' V) = (fun z ↦ (g z : ℝ)) ⁻¹' V := by
          ext z
          simp only [mem_preimage, hF0]
        rw [h2]
        exact hV.preimage (continuous_subtypeVal.comp hg)
      · have h2 : d.chart n ⁻¹' (F ⁻¹' V) = (fun _ ↦ (1 : ℝ)) ⁻¹' V := by
          ext z
          simp only [mem_preimage, hF n hn]
        rw [h2]
        exact hV.preimage continuous_const
    · refine ⟨-1, fun n hn z ↦ ?_⟩
      rw [mem_preimage, hF n (by omega)]
      exact h1
    · refine ⟨1, fun n hn z ↦ ?_⟩
      rw [mem_preimage, hF n (by omega)]
      exact h1
  have h1 := h.apply_eq_apply ⟨F, hc⟩ (d.chart 0 y) .pos
  change F (d.chart 0 y) = 1 at h1
  rw [hF0, hgy] at h1
  exact zero_ne_one h1

/-- A Jones chain over a space of cardinality `𝔠` has cardinality `𝔠`. -/
theorem mk_space {Y : Type} [TopologicalSpace Y] (d : Data Y) (h : #Y = 𝔠) :
    #(Space d) = 𝔠 := by
  refine le_antisymm ?_ (h ▸ mk_le_of_injective (d.closedEmbedding_chart 0).injective)
  let f : Space d → Option (Option (ℤ × Y))
    | .neg => none
    | .pos => some none
    | .point k z => some (some (k, z))
  have hf : Function.Injective f := by
    rintro (_ | _ | ⟨k, z⟩) (_ | _ | ⟨l, w⟩) h' <;> simp_all [f]
  refine (mk_le_of_injective hf).trans ?_
  rw [mk_option, mk_option, mk_prod, lift_id, lift_id, h, mk_int, aleph0_mul_continuum,
    add_one_eq aleph0_le_continuum, add_one_eq aleph0_le_continuum]

end DoubleJones.Data

/-- Countable tightness passes to subspaces. -/
private theorem countablyTightSpace_of_isEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f) (h : CountablyTightSpace Y) :
    CountablyTightSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨C, hCA, hC, hxC⟩ := h.out (f '' A) (f x)
    (image_closure_subset_closure_image hf.continuous (mem_image_of_mem f hx))
  obtain ⟨B, hBA, rfl⟩ := subset_image_iff.1 hCA
  refine ⟨B, hBA, countable_of_injective_of_countable_image hf.injective.injOn hC, ?_⟩
  rw [hf.isInducing.closure_eq_preimage_closure_image]
  exact hxC

/-- The complement of two points is dense in a nontrivial connected `T₁` space. -/
private theorem dense_compl_pair {X : Type*} [TopologicalSpace X] [T1Space X] [ConnectedSpace X]
    [Nontrivial X] (a b : X) : Dense ({a} ∪ {b} : Set X)ᶜ := by
  rw [compl_union]
  exact (dense_compl_singleton a).inter_of_isOpen_left (dense_compl_singleton b)
    isOpen_compl_singleton

/-- A set whose vertical sections have dense complements has dense complement. -/
private theorem dense_compl_of_sections {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {S : Set (X × Y)} (h : ∀ x, ∃ T : Set Y, Dense T ∧ ∀ y ∈ T, (x, y) ∉ S) : Dense Sᶜ := by
  rintro ⟨x, y⟩
  obtain ⟨T, hT, hTS⟩ := h x
  exact map_mem_closure (f := fun y ↦ (x, y)) (by fun_prop) (hT y) hTS

namespace LongRayChain

/-- The long ray chain has cardinality `𝔠`. -/
theorem mk_eq : #LongRayChain = 𝔠 := data.mk_space LongSpaceCardinalities.longRay

/-- The long ray chain does not satisfy the countable chain condition. -/
theorem not_ccc : ¬ ∀ S : Set (Set LongRayChain), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := fun h ↦ by
  have := pathConnectedSpace_longRay
  have : Nontrivial LongRay := ⟨⊥, LongRay.ofOmegaOne (succ ⊥),
    (LongRay.strictMono_ofOmegaOne (lt_succ (⊥ : OmegaOne))).ne⟩
  exact LongRay.not_countableChainCondition
    (data.countableChainCondition_of_space (dense_compl_pair _ _) h)

/-- The long ray chain is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬ PerfectlyNormalSpace LongRayChain := fun _ ↦
  LongRay.not_perfectlyNormalSpace
    (data.closedEmbedding_chart 0).isEmbedding.isInducing.perfectlyNormalSpace

end LongRayChain

namespace LongConeChain

open OpenProblems.Solutions.Deep1OtherPropsSpaces

/-- The product of the long ray with the compactified strip has cardinality `𝔠`. -/
theorem mk_prod_eq : #LongConeProduct = 𝔠 := by
  have h1 : #LongConeOnePoint = 𝔠 := by
    change #(Option (LongRay × Ioc (0 : ℝ) 1)) = 𝔠
    rw [mk_option, mk_prod, lift_id, lift_id, LongSpaceCardinalities.longRay,
      mk_Ioc_real zero_lt_one, continuum_mul_self, add_one_eq aleph0_le_continuum]
  rw [mk_prod, lift_id, lift_id, LongSpaceCardinalities.longRay, h1, continuum_mul_self]

/-- The product of the long ray with the compactified strip is not countably tight. -/
theorem not_countablyTightSpace_prod : ¬ CountablyTightSpace LongConeProduct := fun h ↦
  TailCleanupMainClosures.not_countablyTightSpace_onePoint_omegaOne
    (countablyTightSpace_of_isEmbedding ((isEmbedding_prodMkRight (⊥ : LongRay)).comp
      LongConeOnePoint.isClosedEmbedding_embedOmegaOne.isEmbedding) h)

/-- The product of the long ray with the compactified strip does not satisfy the countable chain
condition. -/
theorem not_ccc_prod : ¬ ∀ S : Set (Set LongConeProduct), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := fun h ↦ by
  refine LongRay.not_countableChainCondition fun S hS hd ↦ ?_
  have hi : Function.Injective fun s : Set LongRay ↦ (Prod.fst ⁻¹' s : Set LongConeProduct) :=
    Prod.fst_surjective.preimage_injective
  refine countable_of_injective_of_countable_image hi.injOn (h _ ?_ ?_)
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨(hS s hs).1.preimage continuous_fst, (hS s hs).2.preimage Prod.fst_surjective⟩
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hst
    exact (hd hs ht fun h' ↦ hst (by rw [h'])).preimage Prod.fst

/-- The long cone chain has cardinality `𝔠`. -/
theorem mk_eq : #LongConeChain = 𝔠 := data.mk_space mk_prod_eq

/-- The long cone chain is not countably tight. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace LongConeChain := fun h ↦
  not_countablyTightSpace_prod
    (countablyTightSpace_of_isEmbedding (data.closedEmbedding_chart 0).isEmbedding h)

private theorem dense_compl : Dense (data.H ∪ data.K)ᶜ := by
  have := pathConnectedSpace_onePoint
  have : Nontrivial LongConeOnePoint := ⟨.infty, top ⊥, (OnePoint.coe_ne_infty _).symm⟩
  refine dense_compl_of_sections fun x ↦ ⟨_, dense_compl_pair .infty (top x), ?_⟩
  rintro y hy (hz | ⟨z, hz⟩)
  · exact hy (Or.inl hz)
  · obtain rfl : z = x := congrArg Prod.fst hz
    exact hy (Or.inr (congrArg Prod.snd hz).symm)

/-- The long cone chain does not satisfy the countable chain condition. -/
theorem not_ccc : ¬ ∀ S : Set (Set LongConeChain), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := fun h ↦
  not_ccc_prod (data.countableChainCondition_of_space dense_compl h)

/-- The long cone chain has a nonconstant continuous real function. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace LongConeChain := by
  have : LocallyCompactSpace (Ioc (0 : ℝ) 1) :=
    (isOpen_Ioi.isLocallyClosed.inter isClosed_Iic.isLocallyClosed).locallyCompactSpace
  obtain ⟨y, hy⟩ := dense_compl.nonempty
  exact data.not_stronglyConnectedSpace hy

end LongConeChain

namespace CubeChain

/-- The cube chain has a nonconstant continuous real function. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace CubeChain := by
  have : Nontrivial ContinuumCube := ⟨fun _ ↦ 0, fun _ ↦ 1, fun h ↦ zero_ne_one (congrFun h 0)⟩
  have hd : Dense (data.H ∪ data.K)ᶜ := by
    refine dense_compl_of_sections fun x ↦
      ⟨_, dense_compl_pair DenseConvexCubeProduct.missing x.val, ?_⟩
    rintro y hy (hz | ⟨z, hz⟩)
    · exact hy (Or.inl hz)
    · obtain rfl : z = x := congrArg Prod.fst hz
      exact hy (Or.inr (congrArg Prod.snd hz).symm)
  obtain ⟨y, hy⟩ := hd.nonempty
  exact data.not_stronglyConnectedSpace hy

end CubeChain

namespace ConvexVaughanExtension

private theorem vertex_block (x : V) (a : OmegaOne) :
    vertex x (block a) = if VaughanSpace.rank x ≤ a then 1 else 0 := by
  classical
  simp only [vertex, indicator]
  rfl

/-- The point dividing the segment from a point of the extension to a vertex. -/
private noncomputable def seg (q : ConvexVaughanExtension) (t : unitInterval) (x : V) :
    ConvexVaughanExtension :=
  ⟨(1 - t.val) • q.val + t.val • (inc x).val, convex q.property (inc x).property
    (sub_nonneg.2 t.property.2) t.property.1 (sub_add_cancel _ _)⟩

private theorem seg_block (t : unitInterval) {a : OmegaOne} :
    (seg (inc (.pt ⊥ 0)) t (.pt (succ a) 0)).val (block a) = 1 - t.val := by
  change (1 - t.val) * vertex _ _ + t.val * vertex _ _ = 1 - t.val
  rw [vertex_block, vertex_block, ite_eq_left (by exact bot_le),
    ite_eq_right (by exact (lt_succ a).not_ge)]
  ring

/-- The convex extension of Vaughan's space has cardinality `𝔠`. -/
theorem mk_eq : #ConvexVaughanExtension = 𝔠 := by
  refine le_antisymm ?_ ?_
  · have hp (a : OmegaOne) : #(part a) ≤ 𝔠 := by
      have := count_cuts a
      have hi : Function.Injective fun (p : part a) (s : {s : Clopens V // s ≤ block a}) ↦
          p.val s.val := by
        intro p q h
        refine Subtype.ext (funext fun s ↦ ?_)
        have he : p.val (s ⊓ block a) = q.val (s ⊓ block a) := congrFun h ⟨_, inf_le_right⟩
        have hp1 : p.val (block a) = 1 := p.property.2
        have hq1 : q.val (block a) = 1 := q.property.2
        linarith [p.property.1.2.2 a s, q.property.1.2.2 a s]
      refine (mk_le_of_injective hi).trans ?_
      rw [← power_def, mk_real]
      exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans continuum_power_aleph0.le
    have h1 : space = ⋃ a, part a := by
      ext p
      exact mem_iUnion.symm
    have hO : #OmegaOne ≤ 𝔠 :=
      (mk_le_of_injective LongRay.strictMono_ofOmegaOne.injective).trans
        LongSpaceCardinalities.longRay.le
    change #space ≤ 𝔠
    rw [h1]
    refine (mk_iUnion_le _).trans ((mul_le_mul' hO (ciSup_le' hp)).trans ?_)
    rw [continuum_mul_self]
  · have h1 : #unitInterval = 𝔠 := mk_Icc_real zero_lt_one
    rw [← h1]
    refine mk_le_of_injective (f := fun t ↦ seg (inc (.pt ⊥ 0)) t (.pt (succ ⊥) 0))
      fun t u h ↦ Subtype.ext ?_
    have h2 := congrArg (fun p : ConvexVaughanExtension ↦ p.val (block ⊥)) h
    simp only [seg_block] at h2
    linarith

/-- The convex extension of Vaughan's space does not satisfy the countable chain condition. -/
theorem not_ccc : ¬ ∀ S : Set (Set ConvexVaughanExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := fun h ↦ by
  let O (a : OmegaOne) : Set ConvexVaughanExtension :=
    {p | 1 / 2 < p.val (block (succ a)) - p.val (block a)}
  have hmono (p : ConvexVaughanExtension) {a b : OmegaOne} (hab : a ≤ b) :
      p.val (block a) ≤ p.val (block b) := p.property.choose_spec.1.2.1 a b hab
  have hd {a b : OmegaOne} (hab : a < b) : Disjoint (O a) (O b) := by
    refine disjoint_left.2 fun p hp hp' ↦ ?_
    have h1 := hmono p (succ_le_of_lt hab)
    have h2 : 0 ≤ p.val (block a) := p.property.choose_spec.1.1.1 _
    have h3 : p.val (block (succ b)) ≤ 1 := p.property.choose_spec.1.1.2 _
    simp only [O, mem_ofPred_eq] at hp hp'
    linarith
  have hne (a : OmegaOne) : (O a).Nonempty := by
    refine ⟨inc (.pt (succ a) 0), ?_⟩
    change 1 / 2 < vertex _ _ - vertex _ _
    rw [vertex_block, vertex_block, ite_eq_left (by exact le_rfl),
      ite_eq_right (by exact (lt_succ a).not_ge)]
    norm_num
  have hd' : Pairwise (Function.onFun Disjoint O) := fun a b hab ↦
    (lt_or_gt_of_ne hab).elim hd fun h' ↦ (hd h').symm
  have hinj : Function.Injective O := by
    intro a b hab
    by_contra hne'
    have h1 : Disjoint (O a) (O b) := hd' hne'
    rw [hab, disjoint_self] at h1
    exact (hne b).ne_empty h1
  have hc := h (range O) ?_ ?_
  · refine not_countable_univ (α := OmegaOne) ?_
    exact countable_of_injective_of_countable_image hinj.injOn (image_univ ▸ hc)
  · rintro _ ⟨a, rfl⟩
    have hc (s : Clopens V) : Continuous fun p : ConvexVaughanExtension ↦ p.val s :=
      (continuous_apply s).comp continuous_subtypeVal
    exact ⟨isOpen_lt continuous_const ((hc _).sub (hc _)), hne a⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    exact hd' fun h' ↦ hab (congrArg O h')

/-- The convex extension of Vaughan's space is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace ConvexVaughanExtension := by
  intro _
  let q := inc (.pt ⊥ 0)
  obtain ⟨C, hC, hq⟩ := exists_compact_mem_nhds q
  obtain ⟨t, ht, htC⟩ : ∃ t : unitInterval, 0 < t.val ∧ ∀ x, seg q t x ∈ C := by
    obtain ⟨V', hV', hVC⟩ := isOpen_induced_iff.1 (isOpen_interior (s := C))
    have hqV : q.val ∈ V' := by
      have h1 : q ∈ interior C := mem_interior_iff_mem_nhds.2 hq
      rwa [← hVC] at h1
    let Φ (z : unitInterval × E) : E := (1 - z.1.val) • q.val + z.1.val • z.2
    have hΦ : Continuous Φ := by
      have h1 : Continuous fun z : unitInterval × E ↦ z.1.val :=
        continuous_subtypeVal.comp continuous_fst
      exact ((continuous_const.sub h1).smul continuous_const).add (h1.smul continuous_snd)
    obtain ⟨u, v, hu, -, hu0, hv, huv⟩ := generalized_tube_lemma
      (isCompact_singleton (x := (0 : unitInterval))) (isCompact_Icc (a := (0 : E)) (b := 1))
      (hV'.preimage hΦ) (by
        rintro ⟨t, z⟩ ⟨ht, -⟩
        obtain rfl := mem_singleton_iff.1 ht
        change (1 - (0 : ℝ)) • q.val + (0 : ℝ) • z ∈ V'
        rwa [sub_zero, one_smul, zero_smul, add_zero])
    have h1 : u ∈ 𝓝 (0 : unitInterval) := hu.mem_nhds (hu0 rfl)
    obtain ⟨t, htu, ht0⟩ := ((dense_compl_singleton (0 : unitInterval)).inter_nhds_nonempty
      h1)
    refine ⟨t, unitInterval.pos_iff_ne_zero.2 htu, fun x ↦ ?_⟩
    have h2 : seg q t x ∈ Subtype.val ⁻¹' V' :=
      huv (mk_mem_prod ht0 (hv ⟨(vertex_mem x).choose_spec.1.1.1,
        (vertex_mem x).choose_spec.1.1.2⟩))
    rw [hVC] at h2
    exact interior_subset h2
  let D (a : OmegaOne) : Set ConvexVaughanExtension := {p ∈ C | p.val (block a) ≤ 1 - t.val}
  have hcont (s : Clopens V) : Continuous fun p : ConvexVaughanExtension ↦ p.val s :=
    (continuous_apply s).comp continuous_subtypeVal
  have hDc (a : OmegaOne) : IsClosed (D a) :=
    hC.isClosed.inter (isClosed_le (hcont _) continuous_const)
  have hDn (a : OmegaOne) : (D a).Nonempty :=
    ⟨seg q t (.pt (succ a) 0), htC _, (seg_block t).le⟩
  have hanti {a b : OmegaOne} (hab : a ≤ b) : D b ⊆ D a := fun p hp ↦
    ⟨hp.1, (p.property.choose_spec.1.2.1 a b hab).trans hp.2⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed D
    (fun a b ↦ ⟨max a b, hanti (le_max_left a b), hanti (le_max_right a b)⟩) hDn
    (fun a ↦ hC.of_isClosed_subset (hDc a) fun _ h ↦ h.1) hDc
  obtain ⟨a, ha⟩ := p.property
  have h1 : p.val (block a) = 1 := ha.2
  have h2 := (mem_iInter.1 hp a).2
  linarith

end ConvexVaughanExtension

namespace ConvexVaughanChain

private theorem dense_compl : Dense (data.H ∪ data.K)ᶜ :=
  ConvexVaughanExtension.dense_compl_range_inc.mono (compl_subset_compl.2
    (union_subset (image_subset_range _ _) (image_subset_range _ _)))

/-- The convex Vaughan chain has cardinality `𝔠`. -/
theorem mk_eq : #ConvexVaughanChain = 𝔠 := data.mk_space ConvexVaughanExtension.mk_eq

/-- The convex Vaughan chain does not satisfy the countable chain condition. -/
theorem not_ccc : ¬ ∀ S : Set (Set ConvexVaughanChain), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := fun h ↦
  ConvexVaughanExtension.not_ccc (data.countableChainCondition_of_space dense_compl h)

/-- The convex Vaughan chain has a nonconstant continuous real function. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace ConvexVaughanChain := by
  have := ConvexVaughanExtension.instNonempty
  obtain ⟨y, hy⟩ := dense_compl.nonempty
  exact data.not_stronglyConnectedSpace hy

end ConvexVaughanChain

end TopologyByExample
