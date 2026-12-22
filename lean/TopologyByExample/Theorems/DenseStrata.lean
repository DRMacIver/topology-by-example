/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Connectedness

/-!
# Refining a topology by a dense stratification

Let `r : X → P` be a map to a partially ordered set with a least element, all of whose fibres are
dense. Refine the topology of `X` by declaring the preimage of every upper set open. The
refinement has the same continuous maps to regular spaces. It is semiregular if `X` is and the
order is separative, but not if the order has a greatest element and `r` is not constant. It is
never regular unless all values of `r` agree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A map to a partially ordered set with dense fibres. -/
structure DenseStrata (X P : Type*) [TopologicalSpace X] where
  /-- The stratum of a point. -/
  rank : X → P
  dense_fibre : ∀ p, Dense (rank ⁻¹' {p})

namespace DenseStrata

variable {X P : Type*} [TopologicalSpace X] [PartialOrder P] (D : DenseStrata X P)

/-- The space `X` with preimages of upper sets declared open. -/
def Space (_ : DenseStrata X P) := X

/-- The identity map onto the original space. -/
def forget : D.Space ≃ X := Equiv.refl _

instance : TopologicalSpace D.Space where
  IsOpen s := ∀ x ∈ s, ∃ U : Set X, IsOpen U ∧ D.forget x ∈ U ∧
    ∀ y, D.forget y ∈ U → D.rank (D.forget x) ≤ D.rank (D.forget y) → y ∈ s
  isOpen_univ _ _ := ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter s t hs ht x hx := by
    obtain ⟨U, hU, hxU, hUs⟩ := hs x hx.1
    obtain ⟨V, hV, hxV, hVt⟩ := ht x hx.2
    exact ⟨U ∩ V, hU.inter hV, ⟨hxU, hxV⟩, fun y hy h ↦ ⟨hUs y hy.1 h, hVt y hy.2 h⟩⟩
  isOpen_sUnion S hS x := by
    rintro ⟨s, hs, hx⟩
    obtain ⟨U, hU, hxU, hUs⟩ := hS s hs x hx
    exact ⟨U, hU, hxU, fun y hy h ↦ ⟨s, hs, hUs y hy h⟩⟩

theorem isOpen_iff {s : Set D.Space} : IsOpen s ↔ ∀ x ∈ s, ∃ U : Set X, IsOpen U ∧
    D.forget x ∈ U ∧ ∀ y, D.forget y ∈ U → D.rank (D.forget x) ≤ D.rank (D.forget y) → y ∈ s :=
  Iff.rfl

theorem isOpen_basic {U : Set X} (hU : IsOpen U) (p : P) :
    IsOpen {y : D.Space | D.forget y ∈ U ∧ p ≤ D.rank (D.forget y)} :=
  D.isOpen_iff.2 fun _ hx ↦ ⟨U, hU, hx.1, fun _ hy h ↦ ⟨hy, hx.2.trans h⟩⟩

theorem mem_nhds_iff {x : D.Space} {s : Set D.Space} : s ∈ 𝓝 x ↔ ∃ U : Set X, IsOpen U ∧
    D.forget x ∈ U ∧ ∀ y, D.forget y ∈ U → D.rank (D.forget x) ≤ D.rank (D.forget y) → y ∈ s := by
  rw [_root_.mem_nhds_iff]
  constructor
  · rintro ⟨t, hts, ht, hx⟩
    obtain ⟨U, hU, hxU, hUt⟩ := D.isOpen_iff.1 ht x hx
    exact ⟨U, hU, hxU, fun y hy h ↦ hts (hUt y hy h)⟩
  · rintro ⟨U, hU, hx, hs⟩
    exact ⟨{y | D.forget y ∈ U ∧ D.rank (D.forget x) ≤ D.rank (D.forget y)},
      fun y hy ↦ hs y hy.1 hy.2, D.isOpen_basic hU _, hx, le_rfl⟩

theorem continuous_forget : Continuous D.forget :=
  continuous_def.2 fun U hU ↦ D.isOpen_iff.2 fun _ hx ↦ ⟨U, hU, hx, fun _ hy _ ↦ hy⟩

/-- Near each of its points `y`, an open set of `X` meets every fibre above the stratum of `y`. -/
theorem mem_closure_fibre {U : Set X} {y : D.Space} (hU : IsOpen U) (hy : D.forget y ∈ U)
    {p : P} (hp : D.rank (D.forget y) ≤ p) :
    y ∈ closure {z : D.Space | D.forget z ∈ U ∧ D.rank (D.forget z) = p} := by
  refine mem_closure_iff_nhds.2 fun s hs ↦ ?_
  obtain ⟨V, hV, hyV, hVs⟩ := D.mem_nhds_iff.1 hs
  obtain ⟨z, hz, hzp⟩ := (D.dense_fibre p).inter_open_nonempty _ (hV.inter hU) ⟨_, hyV, hy⟩
  exact ⟨D.forget.symm z, hVs _ hz.1 (hp.trans_eq hzp.symm), hz.2, hzp⟩

private theorem mem_of_mem_closure_of_tendsto {A B : Type*} [TopologicalSpace A]
    [TopologicalSpace B] {g : A → B} {S : Set A} {M : Set B} {a : A} {b : B}
    (ha : a ∈ closure S) (hg : Tendsto g (𝓝 a) (𝓝 b)) (hM : IsClosed M)
    (hS : ∀ z ∈ S, g z ∈ M) : b ∈ M := by
  have := mem_closure_iff_nhdsWithin_neBot.1 ha
  exact hM.mem_of_tendsto (hg.mono_left nhdsWithin_le_nhds) (eventually_mem_nhdsWithin.mono hS)

/-- On open sets of the original space, continuity into a regular space is unchanged. -/
theorem continuousOn_iff [OrderBot P] {Y : Type*} [TopologicalSpace Y] [RegularSpace Y]
    {f : X → Y} {U : Set X} (hU : IsOpen U) :
    ContinuousOn (f ∘ D.forget) (D.forget ⁻¹' U) ↔ ContinuousOn f U := by
  refine ⟨fun hf x hxU ↦ ?_, fun hf ↦ hf.comp D.continuous_forget.continuousOn fun _ h ↦ h⟩
  have hfx : ∀ y ∈ U, Tendsto (f ∘ D.forget) (𝓝 (D.forget.symm y)) (𝓝 (f y)) := fun y hy ↦
    (hf.continuousAt ((hU.preimage D.continuous_forget).mem_nhds hy)).tendsto
  refine ContinuousAt.continuousWithinAt
    (((closed_nhds_basis (f x)).tendsto_right_iff).2 fun N hN ↦ ?_)
  obtain ⟨M, ⟨hMn, hMc⟩, hMN⟩ :=
    (closed_nhds_basis (f x)).mem_iff.1 (interior_mem_nhds.2 hN.1)
  obtain ⟨V, hV, hxV, hVM⟩ := D.mem_nhds_iff.1 (hfx x hxU hMn)
  have hO : IsOpen (V ∩ U) := hV.inter hU
  -- The least stratum near `x` is sent to `M`.
  have key : ∀ z ∈ V ∩ U, D.rank z = ⊥ → f z ∈ M := fun z hz hzb ↦
    mem_of_mem_closure_of_tendsto
      (D.mem_closure_fibre (y := D.forget.symm z) (p := D.rank x) hO hz (hzb.trans_le bot_le))
      (hfx z hz.2) hMc fun w hw ↦ hVM w hw.1.1 hw.2.ge
  refine mem_of_superset (hO.mem_nhds ⟨hxV, hxU⟩) fun y hy ↦ hN.2.closure_subset ?_
  refine mem_closure_iff_nhds.2 fun T hT ↦ ?_
  obtain ⟨T', ⟨hT', hT'c⟩, hTT⟩ := (closed_nhds_basis (f y)).mem_iff.1 hT
  obtain ⟨W, hW, hyW, hWT⟩ := D.mem_nhds_iff.1 (hfx y hy.2 hT')
  obtain ⟨z, hz, hzb⟩ :=
    (D.dense_fibre ⊥).inter_open_nonempty (W ∩ (V ∩ U)) (hW.inter hO) ⟨y, hyW, hy⟩
  have hzT : f z ∈ T' := mem_of_mem_closure_of_tendsto
    (D.mem_closure_fibre (y := D.forget.symm z) (p := D.rank y) (hW.inter hO) hz
      ((show D.rank z = ⊥ from hzb).trans_le bot_le))
    (hfx z hz.2.2) hT'c fun w hw ↦ hWT w hw.1.1 hw.2.ge
  exact ⟨f z, hTT hzT, interior_subset (hMN (key z hz.2 hzb))⟩

theorem continuous_iff [OrderBot P] {Y : Type*} [TopologicalSpace Y] [RegularSpace Y]
    {f : X → Y} : Continuous (f ∘ D.forget) ↔ Continuous f := by
  simpa using D.continuousOn_iff (f := f) isOpen_univ

/-- An open set of `X` is preconnected in the refinement if it is preconnected in `X`. -/
theorem isPreconnected_preimage [OrderBot P] {U : Set X} (hU : IsOpen U)
    (h : IsPreconnected U) : IsPreconnected (D.forget ⁻¹' U) := by
  refine isPreconnected_of_forall_constant fun f hf x hx y hy ↦ ?_
  exact h.constant ((D.continuousOn_iff (f := f ∘ D.forget.symm) hU).1 hf) hx hy

instance [T1Space X] : T1Space D.Space :=
  t1Space_of_injective_of_continuous D.forget.injective D.continuous_forget

instance [T2Space X] : T2Space D.Space :=
  .of_injective_continuous D.forget.injective D.continuous_forget

instance [TotallySeparatedSpace X] : TotallySeparatedSpace D.Space :=
  totallySeparatedSpace_of_injective D.continuous_forget D.forget.injective

instance [FunctionallyHausdorffSpace X] : FunctionallyHausdorffSpace D.Space where
  exists_continuousMap x y hxy :=
    let ⟨f, hf⟩ := FunctionallyHausdorffSpace.exists_continuousMap (D.forget x) (D.forget y)
      (D.forget.injective.ne hxy)
    ⟨f.comp ⟨_, D.continuous_forget⟩, hf⟩

/-- Real functions on the refinement are real functions on the original space. -/
theorem pseudocompactSpace_iff [OrderBot P] :
    PseudocompactSpace D.Space ↔ PseudocompactSpace X := by
  refine ⟨fun h ↦ ⟨fun f ↦ ?_⟩, fun h ↦ ⟨fun f ↦ ?_⟩⟩
  · simpa [range_comp] using h.bddAbove_and_bddBelow_range (f.comp ⟨_, D.continuous_forget⟩)
  · simpa [range_comp] using
      h.bddAbove_and_bddBelow_range ⟨f ∘ D.forget.symm, D.continuous_iff.1 f.continuous⟩

/-- If the order is separative and `X` is semiregular, then the refinement is semiregular. -/
theorem semiregularSpace [SemiregularSpace X]
    (hP : ∀ p q : P, (∀ s, q ≤ s → ∃ t, s ≤ t ∧ p ≤ t) → p ≤ q) : SemiregularSpace D.Space := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior)
    fun x s hx hs ↦ ?_⟩
  obtain ⟨V, hV, hxV, hVs⟩ := D.mem_nhds_iff.1 (hs.mem_nhds hx)
  obtain ⟨U, hUr, hxU, hUV⟩ :=
    (SemiregularSpace.isTopologicalBasis (X := X)).exists_subset_of_mem_open hxV hV
  have hUr : interior (closure U) = U := hUr
  have hU : IsOpen U := hUr ▸ isOpen_interior
  set p := D.rank (D.forget x)
  refine ⟨{y | D.forget y ∈ U ∧ p ≤ D.rank (D.forget y)}, ?_, ⟨hxU, le_rfl⟩,
    fun y hy ↦ hVs y (hUV hy.1) hy.2⟩
  refine Subset.antisymm (fun y hy ↦ ?_)
    (interior_maximal subset_closure (D.isOpen_basic hU p))
  obtain ⟨W, hW, hyW, hWT⟩ := D.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hy)
  constructor
  · rw [← hUr]
    refine mem_interior.2 ⟨W, fun z hz ↦ ?_, hW, hyW⟩
    refine isClosed_closure.closure_subset (mem_closure_iff.2 fun O hO hzO ↦ ?_)
    obtain ⟨w, hw, hwy⟩ := (D.dense_fibre (D.rank (D.forget y))).inter_open_nonempty (O ∩ W)
      (hO.inter hW) ⟨z, hzO, hz⟩
    have hsub : closure {y : D.Space | D.forget y ∈ U ∧ p ≤ D.rank (D.forget y)} ⊆
        D.forget ⁻¹' closure U :=
      closure_minimal (fun a ha ↦ subset_closure (X := X) (And.left ha))
        (isClosed_closure.preimage D.continuous_forget)
    exact ⟨w, hw.1, hsub (hWT (D.forget.symm w) hw.2 (Eq.ge hwy))⟩
  · refine hP _ _ fun q hq ↦ ?_
    obtain ⟨w, hw, rfl⟩ := (D.dense_fibre q).inter_open_nonempty W hW ⟨_, hyW⟩
    obtain ⟨v, hv, -, hpv⟩ := mem_closure_iff.1
      (show D.forget.symm w ∈ closure _ from hWT _ hw hq) _
      (D.isOpen_basic isOpen_univ (D.rank w)) ⟨mem_univ _, le_rfl⟩
    exact ⟨_, hv.2, hpv⟩

/-- If the order has a greatest element then the refinement is not semiregular: every open set
of `X` is contained in the closure of its part in the top stratum. -/
theorem not_semiregularSpace [Nonempty X] [OrderTop P] [Nontrivial P] :
    ¬SemiregularSpace D.Space := by
  intro _
  obtain ⟨x, -, hx⟩ := (D.dense_fibre ⊤).inter_open_nonempty univ isOpen_univ univ_nonempty
  obtain ⟨B, hBr, hxB, hBs⟩ := (SemiregularSpace.isTopologicalBasis
    (X := D.Space)).exists_subset_of_mem_open (a := D.forget.symm x)
      (u := {y | D.forget y ∈ univ ∧ ⊤ ≤ D.rank (D.forget y)})
      ⟨mem_univ _, (Eq.ge hx : ⊤ ≤ D.rank x)⟩ (D.isOpen_basic isOpen_univ ⊤)
  have hBr : interior (closure B) = B := hBr
  obtain ⟨U, hU, hxU, hUB⟩ := D.mem_nhds_iff.1 ((hBr ▸ isOpen_interior).mem_nhds hxB)
  have hUB' : D.forget ⁻¹' U ⊆ B := by
    rw [← hBr]
    refine interior_maximal (fun y hy ↦ ?_) (hU.preimage D.continuous_forget)
    refine closure_mono ?_ (D.mem_closure_fibre hU hy (p := ⊤) le_top)
    exact fun z hz ↦ hUB z hz.1 (le_top.trans_eq hz.2.symm)
  obtain ⟨p, hp⟩ := exists_ne (⊤ : P)
  obtain ⟨z, hz, hzp⟩ := (D.dense_fibre p).inter_open_nonempty U hU ⟨_, hxU⟩
  exact hp (top_le_iff.1 ((hBs (hUB' (show D.forget.symm z ∈ _ from hz))).2.trans_eq hzp))

/-- A point whose stratum is not least has an open neighbourhood containing no closed
neighbourhood. -/
theorem not_regularSpace [OrderBot P] {x : X} (hx : D.rank x ≠ ⊥) : ¬RegularSpace D.Space := by
  intro _
  obtain ⟨F, ⟨hF, hFc⟩, hFD⟩ := (closed_nhds_basis (D.forget.symm x)).mem_iff.1
    ((D.isOpen_basic isOpen_univ (D.rank x)).mem_nhds ⟨mem_univ _, le_rfl⟩)
  obtain ⟨V, hV, hxV, hVF⟩ := D.mem_nhds_iff.1 hF
  obtain ⟨z, hzV, hz⟩ := (D.dense_fibre ⊥).inter_open_nonempty V hV ⟨_, hxV⟩
  have hz : D.rank z = ⊥ := hz
  have hsub : {y : D.Space | D.forget y ∈ V ∧ D.rank (D.forget y) = D.rank x} ⊆ F :=
    fun y hy ↦ hVF y hy.1 hy.2.ge
  have hzF : D.forget.symm z ∈ F := hFc.closure_subset <|
    closure_mono hsub
      (D.mem_closure_fibre (y := D.forget.symm z) (p := D.rank x) hV hzV (hz.trans_le bot_le))
  exact hx (le_bot_iff.1 ((hFD hzF).2.trans_eq hz))

instance [SecondCountableTopology X] [Countable P] :
    SecondCountableTopology D.Space := by
  obtain ⟨b, hb, -, hbb⟩ := exists_countable_basis X
  refine (isTopologicalBasis_of_isOpen_of_nhds
    (s := image2 (fun U p ↦ {y : D.Space | D.forget y ∈ U ∧ p ≤ D.rank (D.forget y)}) b univ)
    ?_ fun x s hx hs ↦ ?_).secondCountableTopology (hb.image2 countable_univ _)
  · rintro _ ⟨U, hU, p, -, rfl⟩
    exact D.isOpen_basic (hbb.isOpen hU) p
  · obtain ⟨V, hV, hxV, hVs⟩ := D.mem_nhds_iff.1 (hs.mem_nhds hx)
    obtain ⟨U, hU, hxU, hUV⟩ := hbb.exists_subset_of_mem_open hxV hV
    exact ⟨_, ⟨U, hU, _, mem_univ _, rfl⟩, ⟨hxU, le_rfl⟩, fun y hy ↦ hVs y (hUV hy.1) hy.2⟩

/-- A set whose complement is dense in every fibre has empty interior in the refinement. -/
theorem interior_eq_empty {C : Set X} (hC : ∀ p, Dense (D.rank ⁻¹' {p} \ C)) :
    interior (D.forget ⁻¹' C) = ∅ := by
  refine eq_empty_of_forall_notMem fun y hy ↦ ?_
  obtain ⟨U, hU, hyU, hUC⟩ := D.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hy)
  obtain ⟨z, hz, hzr, hzC⟩ := (hC (D.rank (D.forget y))).inter_open_nonempty U hU ⟨_, hyU⟩
  exact hzC (hUC (D.forget.symm z) hz (Eq.ge hzr))

/-- The least fibre is closed and nowhere dense if there is another one. -/
theorem isNowhereDense_bot [OrderBot P] [Nontrivial P] :
    IsNowhereDense (D.forget ⁻¹' (D.rank ⁻¹' {⊥})) := by
  have hc : IsClosed (D.forget ⁻¹' (D.rank ⁻¹' {⊥})) := by
    refine isOpen_compl_iff.1 (D.isOpen_iff.2 fun x hx ↦
      ⟨univ, isOpen_univ, mem_univ _, fun y _ h hy ↦ hx (le_bot_iff.1 (h.trans_eq hy))⟩)
  refine hc.isNowhereDense_iff.2 (eq_empty_of_forall_notMem fun y hy ↦ ?_)
  obtain ⟨U, hU, hyU, hUC⟩ := D.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hy)
  obtain ⟨p, hp⟩ := exists_ne (⊥ : P)
  obtain ⟨z, hz, hzr⟩ := (D.dense_fibre p).inter_open_nonempty U hU ⟨_, hyU⟩
  have hyb : D.rank (D.forget y) = ⊥ := interior_subset hy
  exact hp (Eq.trans (Eq.symm hzr) (hUC (D.forget.symm z) hz (hyb.trans_le bot_le)))

/-- A compact subset of the refinement has empty interior in the original topology. -/
theorem interior_image_eq_empty [T2Space X] [OrderBot P] [Nontrivial P] {K : Set D.Space}
    (hK : IsCompact K) : interior (D.forget '' K) = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨p, hp⟩ := exists_ne (⊥ : P)
  obtain ⟨y, hy, hyp⟩ := (D.dense_fibre p).inter_open_nonempty _ isOpen_interior ⟨x, hx⟩
  let O : Set D.Space := {z | D.forget z ∈ univ ∧ p ≤ D.rank (D.forget z)}
  have hF : IsClosed (D.forget '' (K \ O)) :=
    ((hK.diff (D.isOpen_basic isOpen_univ p)).image D.continuous_forget).isClosed
  have hyF : y ∉ D.forget '' (K \ O) := by
    rintro ⟨z, hz, rfl⟩
    exact hz.2 ⟨mem_univ _, Eq.ge hyp⟩
  obtain ⟨w, hw, hwb⟩ := (D.dense_fibre ⊥).inter_open_nonempty _
    (isOpen_interior.inter hF.isOpen_compl) ⟨y, hy, hyF⟩
  obtain ⟨z, hz, rfl⟩ := interior_subset hw.1
  refine hw.2 ⟨z, ⟨hz, fun h ↦ hp (le_bot_iff.1 (h.2.trans_eq hwb))⟩, rfl⟩

/-- The refinement of a nonempty Hausdorff Baire space is not σ-compact. -/
theorem not_sigmaCompactSpace [T2Space X] [BaireSpace X] [Nonempty X] [OrderBot P]
    [Nontrivial P] : ¬SigmaCompactSpace D.Space := by
  intro _
  obtain ⟨n, hn⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun n ↦ D.forget '' compactCovering D.Space n)
    (fun n ↦ ((isCompact_compactCovering _ n).image D.continuous_forget).isClosed)
    (by rw [← image_iUnion, iUnion_compactCovering, image_univ, D.forget.range_eq_univ])
  exact hn.ne_empty (D.interior_image_eq_empty (isCompact_compactCovering _ n))

end DenseStrata

end TopologyByExample
