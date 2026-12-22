/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseStrataPower
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.SparseTwin044

/-!
# Refining a topology along a map with dense fibres

Let `r : X → P` be a map between topological spaces, all of whose fibres are dense. Give `X` the
topology induced by the map `x ↦ (x, r x)` to `X × P`. Local properties of `P` pass to this
refinement. If `P` has a point whose only neighbourhood is `P`, then the refinement has the same
continuous maps to regular spaces as `X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

namespace DenseStrata

variable {X P : Type*} [TopologicalSpace X] [TopologicalSpace P] (D : DenseStrata X P)

/-- The space `X` with the preimages of open sets of `P` declared open. -/
def Refined (_ : DenseStrata X P) := X

namespace Refined

/-- The identity map onto the original space. -/
def base : D.Refined ≃ X := Equiv.refl _

/-- The rank of a point of the refinement. -/
def rk (x : D.Refined) : P := D.rank (base D x)

instance : TopologicalSpace D.Refined := .induced (fun x ↦ (base D x, rk D x)) inferInstance

theorem isInducing : IsInducing fun x ↦ (base D x, rk D x) := ⟨rfl⟩

theorem continuous_base : Continuous (base D) := (isInducing D).continuous.fst

theorem continuous_rk : Continuous (rk D) := (isInducing D).continuous.snd

variable {D} in
omit [TopologicalSpace P] in
theorem rk_symm_mem {x : X} {p : P} {W : Set P} (h : D.rank x = p) (hp : p ∈ W) :
    rk D ((base D).symm x) ∈ W := by
  change D.rank x ∈ W
  rwa [h]

theorem isOpen_basic {U : Set X} {W : Set P} (hU : IsOpen U) (hW : IsOpen W) :
    IsOpen {y | base D y ∈ U ∧ rk D y ∈ W} :=
  (hU.preimage (continuous_base D)).inter (hW.preimage (continuous_rk D))

variable {D}

theorem mem_nhds_iff {x : D.Refined} {s : Set D.Refined} : s ∈ 𝓝 x ↔
    ∃ U : Set X, IsOpen U ∧ base D x ∈ U ∧ ∃ W : Set P, IsOpen W ∧ rk D x ∈ W ∧
      ∀ y, base D y ∈ U → rk D y ∈ W → y ∈ s := by
  rw [(isInducing D).nhds_eq_comap]
  constructor
  · rintro ⟨t, ht, hts⟩
    obtain ⟨U, W, hU, hxU, hW, hxW, hUW⟩ := mem_nhds_prod_iff'.1 ht
    exact ⟨U, hU, hxU, W, hW, hxW, fun y hy hy' ↦ hts (hUW ⟨hy, hy'⟩)⟩
  · rintro ⟨U, hU, hxU, W, hW, hxW, h⟩
    exact ⟨U ×ˢ W, prod_mem_nhds (hU.mem_nhds hxU) (hW.mem_nhds hxW), fun y hy ↦ h y hy.1 hy.2⟩

theorem mem_closure {U : Set X} {y : D.Refined} (hU : IsOpen U) (hy : base D y ∈ U)
    {A : Set P} (hA : rk D y ∈ closure A) : y ∈ closure {z | base D z ∈ U ∧ rk D z ∈ A} := by
  refine mem_closure_iff_nhds.2 fun s hs ↦ ?_
  obtain ⟨V, hV, hyV, W, hW, hyW, h⟩ := mem_nhds_iff.1 hs
  obtain ⟨p, hpW, hpA⟩ := mem_closure_iff.1 hA W hW hyW
  obtain ⟨z, hz, rfl⟩ := (D.dense_fibre p).inter_open_nonempty _ (hV.inter hU) ⟨_, hyV, hy⟩
  exact ⟨(base D).symm z, h _ hz.1 hpW, hz.2, hpA⟩

/-- Continuity into a regular space is unchanged. -/
theorem continuous_iff {o : P} (ho : ∀ p, p ⤳ o) {Y : Type*} [TopologicalSpace Y]
    [RegularSpace Y] {f : X → Y} : Continuous (f ∘ base D) ↔ Continuous f := by
  refine ⟨fun hf ↦ continuous_iff_continuousAt.2 fun x ↦ ?_, fun hf ↦ hf.comp (continuous_base D)⟩
  have hfx : ∀ y : X, Tendsto (f ∘ base D) (𝓝 ((base D).symm y)) (𝓝 (f y)) := fun y ↦
    (hf.continuousAt (x := (base D).symm y)).tendsto
  -- A point of rank `o` lies in the closure of every fibre near it.
  have hcl : ∀ {U : Set X} (z : X) (p : P), IsOpen U → z ∈ U → D.rank z = o →
      (base D).symm z ∈ closure {w | base D w ∈ U ∧ rk D w ∈ ({p} : Set P)} := fun z p hU hz h ↦
    mem_closure hU hz (specializes_iff_mem_closure.1
      (show p ⤳ D.rank z from h ▸ ho p))
  refine ((closed_nhds_basis (f x)).tendsto_right_iff).2 fun N hN ↦ ?_
  obtain ⟨M, ⟨hMn, hMc⟩, hMN⟩ := (closed_nhds_basis (f x)).mem_iff.1 (interior_mem_nhds.2 hN.1)
  obtain ⟨V, hV, hxV, W, -, hxW, hVM⟩ := mem_nhds_iff.1 (hfx x hMn)
  have key : ∀ z ∈ V, D.rank z = o → f z ∈ M := fun z hz h ↦
    mem_of_mem_closure_of_tendsto (hcl z _ hV hz h) (hfx z) hMc
      fun w hw ↦ hVM w hw.1 (Eq.symm hw.2 ▸ hxW)
  refine mem_of_superset (hV.mem_nhds hxV) fun y hy ↦ hN.2.closure_subset ?_
  refine mem_closure_iff_nhds.2 fun T hT ↦ ?_
  obtain ⟨T', ⟨hT', hT'c⟩, hTT⟩ := (closed_nhds_basis (f y)).mem_iff.1 hT
  obtain ⟨O, hO, hyO, W', -, hyW', hOT⟩ := mem_nhds_iff.1 (hfx y hT')
  obtain ⟨z, hz, hzo⟩ := (D.dense_fibre o).inter_open_nonempty (O ∩ V) (hO.inter hV) ⟨y, hyO, hy⟩
  have hzT : f z ∈ T' := mem_of_mem_closure_of_tendsto (hcl z _ hO hz.1 hzo) (hfx z) hT'c
    fun w hw ↦ hOT w hw.1 (Eq.symm hw.2 ▸ hyW')
  exact ⟨f z, hTT hzT, interior_subset (hMN (key z hz.2 hzo))⟩

instance [T2Space X] : T2Space D.Refined :=
  .of_injective_continuous (base D).injective (continuous_base D)

instance [TotallySeparatedSpace X] : TotallySeparatedSpace D.Refined :=
  totallySeparatedSpace_of_injective (continuous_base D) (base D).injective

instance [FunctionallyHausdorffSpace X] : FunctionallyHausdorffSpace D.Refined where
  exists_continuousMap x y hxy :=
    let ⟨f, hf⟩ := FunctionallyHausdorffSpace.exists_continuousMap (base D x) (base D y)
      ((base D).injective.ne hxy)
    ⟨f.comp ⟨_, continuous_base D⟩, hf⟩

theorem pseudocompactSpace {o : P} (ho : ∀ p, p ⤳ o) [PseudocompactSpace X] :
    PseudocompactSpace D.Refined := by
  refine ⟨fun f ↦ ?_⟩
  simpa [range_comp] using PseudocompactSpace.bddAbove_and_bddBelow_range (X := X)
    ⟨f ∘ (base D).symm, (continuous_iff (D := D) ho).1 f.continuous⟩

/-- If some open set of `P` is a proper nonempty subset, then the refinement is not regular. -/
theorem not_regularSpace {o : P} (ho : ∀ p, p ⤳ o) [Nonempty X] {W : Set P} (hW : IsOpen W)
    (hWn : W.Nonempty) (hoW : o ∉ W) : ¬RegularSpace D.Refined := by
  intro _
  have hc : Continuous (base D).symm := (continuous_iff (D := D) ho).1 (by
    simpa only [Equiv.symm_comp_self] using continuous_id)
  have hr : IsOpen (D.rank ⁻¹' W) := hW.preimage ((continuous_rk D).comp hc)
  obtain ⟨p, hp⟩ := hWn
  obtain ⟨x, -, rfl⟩ := (D.dense_fibre p).inter_open_nonempty univ isOpen_univ univ_nonempty
  obtain ⟨z, hz, hzo⟩ := (D.dense_fibre o).inter_open_nonempty _ hr ⟨x, hp⟩
  exact hoW (show o ∈ W from Eq.mp (congrArg (· ∈ W) hzo) hz)

instance semiregularSpace [SemiregularSpace X] [SemiregularSpace P] :
    SemiregularSpace D.Refined := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior)
    fun x s hx hs ↦ ?_⟩
  obtain ⟨V, hV, hxV, V', hV', hxV', hVs⟩ := mem_nhds_iff.1 (hs.mem_nhds hx)
  obtain ⟨U, hUr, hxU, hUV⟩ :=
    (SemiregularSpace.isTopologicalBasis (X := X)).exists_subset_of_mem_open hxV hV
  obtain ⟨W, hWr, hxW, hWV⟩ :=
    (SemiregularSpace.isTopologicalBasis (X := P)).exists_subset_of_mem_open hxV' hV'
  have hUr : interior (closure U) = U := hUr
  have hWr : interior (closure W) = W := hWr
  have hU : IsOpen U := hUr ▸ isOpen_interior
  have hW : IsOpen W := hWr ▸ isOpen_interior
  refine ⟨{y | base D y ∈ U ∧ rk D y ∈ W}, ?_, ⟨hxU, hxW⟩,
    fun y hy ↦ hVs y (hUV hy.1) (hWV hy.2)⟩
  refine Subset.antisymm (fun y hy ↦ ?_)
    (interior_maximal subset_closure (isOpen_basic D hU hW))
  obtain ⟨O, hO, hyO, Q, hQ, hyQ, hOQ⟩ := mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hy)
  have hsU : closure {y | base D y ∈ U ∧ rk D y ∈ W} ⊆ base D ⁻¹' closure U :=
    closure_minimal (fun a ha ↦ subset_closure (X := X) (And.left ha))
      (isClosed_closure.preimage (continuous_base D))
  have hsW : closure {y | base D y ∈ U ∧ rk D y ∈ W} ⊆ rk D ⁻¹' closure W :=
    closure_minimal (fun a ha ↦ subset_closure (X := P) (And.right ha))
      (isClosed_closure.preimage (continuous_rk D))
  constructor
  · rw [← hUr]
    refine mem_interior.2 ⟨O, fun z hz ↦ ?_, hO, hyO⟩
    refine isClosed_closure.closure_subset (mem_closure_iff.2 fun T hT hzT ↦ ?_)
    obtain ⟨w, hw, hwy⟩ := (D.dense_fibre (rk D y)).inter_open_nonempty (T ∩ O)
      (hT.inter hO) ⟨z, hzT, hz⟩
    exact ⟨w, hw.1, hsU (hOQ ((base D).symm w) hw.2 (rk_symm_mem hwy hyQ))⟩
  · rw [← hWr]
    refine mem_interior.2 ⟨Q, fun q hq ↦ ?_, hQ, hyQ⟩
    obtain ⟨w, hw, rfl⟩ := (D.dense_fibre q).inter_open_nonempty O hO ⟨_, hyO⟩
    exact hsW (hOQ ((base D).symm w) hw hq)

/-- A sequentially closed set that is not closed pulls back to the refinement. -/
theorem not_sequentialSpace [Nonempty X] (hP : ¬SequentialSpace P) :
    ¬SequentialSpace D.Refined := by
  refine fun h ↦ hP ⟨fun A hA ↦ isClosed_of_closure_subset fun p hp ↦ ?_⟩
  obtain ⟨x, -, rfl⟩ := (D.dense_fibre p).inter_open_nonempty univ isOpen_univ univ_nonempty
  have hc : IsClosed (rk D ⁻¹' A) :=
    h.isClosed_of_seq _ fun u x hu hx ↦ hA hu (((continuous_rk D).tendsto x).comp hx)
  have := mem_closure (D := D) (y := (base D).symm x) isOpen_univ (mem_univ _) hp
  exact hc.closure_subset_iff.2 (fun _ ↦ And.right) this

instance countableNetwork [SecondCountableTopology X] [Countable P] :
    CountableNetwork D.Refined := by
  obtain ⟨b, hb, -, hbb⟩ := exists_countable_basis X
  refine ⟨image2 (fun U p ↦ {y | base D y ∈ U ∧ rk D y = p}) b univ,
    hb.image2 countable_univ _, fun x s hs hx ↦ ?_⟩
  obtain ⟨V, hV, hxV, W, -, hxW, h⟩ := mem_nhds_iff.1 (hs.mem_nhds hx)
  obtain ⟨U, hU, hxU, hUV⟩ := hbb.exists_subset_of_mem_open hxV hV
  exact ⟨_, ⟨U, hU, _, mem_univ _, rfl⟩, ⟨hxU, rfl⟩,
    fun y hy ↦ h y (hUV hy.1) (hy.2.symm ▸ hxW)⟩

/-- If the fibres are countable unions of closed sets, then every closed set is a countable
intersection of open sets. -/
theorem isGδ_of_isClosed [PseudoMetrizableSpace X] [Countable P]
    (hF : ∀ p, ∃ C : ℕ → Set D.Refined, (∀ n, IsClosed (C n)) ∧ rk D ⁻¹' {p} = ⋃ n, C n)
    {s : Set D.Refined} (hs : IsClosed s) : IsGδ s := by
  let V : P → Set X := fun p ↦ ⋃₀ {U | IsOpen U ∧ ∀ y, base D y ∈ U → rk D y = p → y ∉ s}
  have hV : ∀ p, IsGδ (base D ⁻¹' V p)ᶜ := fun p ↦ by
    let := pseudoMetrizableSpacePseudoMetric X
    exact (isOpen_sUnion fun U hU ↦ And.left hU).isClosed_compl.isGδ.preimage (continuous_base D)
  have hr : ∀ p, IsGδ (rk D ⁻¹' {p})ᶜ := fun p ↦ by
    obtain ⟨C, hC, hp⟩ := hF p
    rw [hp, compl_iUnion]
    exact .iInter fun n ↦ (hC n).isOpen_compl.isGδ
  have hsV : s = ⋂ p, (base D ⁻¹' V p)ᶜ ∪ (rk D ⁻¹' {p})ᶜ := by
    ext y
    simp only [mem_iInter, ← compl_inter]
    constructor
    · rintro hy p ⟨⟨U, hU, hyU⟩, hp⟩
      exact hU.2 y hyU hp hy
    · intro h
      by_contra hy
      obtain ⟨U, hU, hyU, W, -, hyW, hUW⟩ := mem_nhds_iff.1 (hs.isOpen_compl.mem_nhds hy)
      exact h (rk D y) ⟨⟨U, ⟨hU, fun z hz hzr ↦ hUW z hz (hzr.symm ▸ hyW)⟩, hyU⟩, rfl⟩
  rw [hsV]
  exact .iInter fun p ↦ (hV p).union (hr p)

theorem metacompactSpace [PseudoMetrizableSpace X] [SecondCountableTopology X] [Countable P]
    (hF : ∀ p, ∃ C : ℕ → Set D.Refined, (∀ n, IsClosed (C n)) ∧ rk D ⁻¹' {p} = ⋃ n, C n) :
    MetacompactSpace D.Refined :=
  have := countablyMetacompactSpace_of_closed_gdelta fun _ ↦ isGδ_of_isClosed hF
  have := CountableNetwork.hereditarilyLindelof (X := D.Refined)
  metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace

/-- A set whose complement is dense in every fibre has empty interior in the refinement. -/
theorem interior_eq_empty {C : Set X} (hC : ∀ p, Dense (D.rank ⁻¹' {p} \ C)) :
    interior (base D ⁻¹' C) = ∅ := by
  refine eq_empty_of_forall_notMem fun y hy ↦ ?_
  obtain ⟨U, hU, hyU, W, -, hyW, hUC⟩ := mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hy)
  obtain ⟨z, hz, hzr, hzC⟩ := (hC (rk D y)).inter_open_nonempty U hU ⟨_, hyU⟩
  exact hzC (hUC ((base D).symm z) hz (rk_symm_mem hzr hyW))

/-- The fibre of a closed point that is not open is closed and nowhere dense. -/
theorem isNowhereDense_fibre {o : P} (hc : IsClosed {o}) (hi : ¬IsOpen {o}) :
    IsNowhereDense (rk D ⁻¹' {o}) := by
  refine (hc.preimage (continuous_rk D)).isNowhereDense_iff.2
    (eq_empty_of_forall_notMem fun y hy ↦ ?_)
  obtain ⟨U, hU, hyU, W, hW, hyW, hUC⟩ := mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hy)
  have hyo : rk D y = o := interior_subset hy
  refine hi ((Subset.antisymm (fun p hp ↦ ?_) (singleton_subset_iff.2 (hyo ▸ hyW)) :
    W = {o}) ▸ hW)
  obtain ⟨z, hz, rfl⟩ := (D.dense_fibre p).inter_open_nonempty U hU ⟨_, hyU⟩
  exact hUC ((base D).symm z) hz hp

/-- A compact subset of the refinement has empty interior in the original topology. -/
theorem interior_image_eq_empty [T2Space X] {o : P} {W : Set P} (hW : IsOpen W)
    (hWn : W.Nonempty) (hoW : o ∉ W) {K : Set D.Refined} (hK : IsCompact K) :
    interior (base D '' K) = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨p, hp⟩ := hWn
  obtain ⟨y, hy, rfl⟩ := (D.dense_fibre p).inter_open_nonempty _ isOpen_interior ⟨x, hx⟩
  have hF : IsClosed (base D '' (K \ rk D ⁻¹' W)) :=
    ((hK.diff (hW.preimage (continuous_rk D))).image (continuous_base D)).isClosed
  have hyF : y ∉ base D '' (K \ rk D ⁻¹' W) := by
    rintro ⟨z, hz, rfl⟩
    exact hz.2 hp
  obtain ⟨w, hw, hwo⟩ := (D.dense_fibre o).inter_open_nonempty _
    (isOpen_interior.inter hF.isOpen_compl) ⟨y, hy, hyF⟩
  obtain ⟨z, hz, rfl⟩ := interior_subset hw.1
  exact hw.2 ⟨z, ⟨hz, fun h ↦ hoW (Eq.mp (congrArg (· ∈ W) hwo) h)⟩, rfl⟩

theorem not_sigmaCompactSpace [T2Space X] [BaireSpace X] [Nonempty X] {o : P} {W : Set P}
    (hW : IsOpen W) (hWn : W.Nonempty) (hoW : o ∉ W) : ¬SigmaCompactSpace D.Refined := by
  intro _
  obtain ⟨n, hn⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun n ↦ base D '' compactCovering D.Refined n)
    (fun n ↦ ((isCompact_compactCovering _ n).image (continuous_base D)).isClosed)
    (by rw [← image_iUnion, iUnion_compactCovering, image_univ, (base D).range_eq_univ])
  exact hn.ne_empty (interior_image_eq_empty hW hWn hoW (isCompact_compactCovering _ n))

/-! ### Paths -/

/-- Any two points of `W` are joined by a chain in `W` in which neighbours specialize to each
other in one direction. -/
def ChainConnected (W : Set P) : Prop :=
  ∀ p ∈ W, ∀ q ∈ W, Relation.EqvGen (fun p q ↦ p ∈ W ∧ q ∈ W ∧ q ⤳ p) p q

variable {A : Type*} [TopologicalSpace A] {E : DenseStrata (ℕ → A) P}

theorem continuousAt_of {Y : Type*} [TopologicalSpace Y] {f : Y → D.Refined} {y : Y}
    (hf : ContinuousAt (base D ∘ f) y) (hr : ∀ᶠ z in 𝓝 y, rk D (f z) ⤳ rk D (f y)) :
    ContinuousAt f y := by
  intro s hs
  obtain ⟨U, hU, hyU, W, hW, hyW, hUs⟩ := mem_nhds_iff.1 hs
  rw [mem_map]
  filter_upwards [hf (hU.mem_nhds hyU), hr] with z hz hz'
  exact hUs _ hz (hz'.mem_open hW hyW)

/-- The part of a box over a set of ranks. -/
def part (E : DenseStrata (ℕ → A) P) (N : ℕ) (V : ℕ → Set A) (W : Set P) : Set E.Refined :=
  {x | base E x ∈ box N V ∧ rk E x ∈ W}

variable {t : P → ℕ → A} (ht : ∀ p, powerTail (t p) ⊆ E.rank ⁻¹' {p})
  {N : ℕ} {V : ℕ → Set A} {W : Set P}

include ht

theorem joinedIn_enter [PathConnectedSpace A] {x : E.Refined} (hx : base E x ∈ box N V)
    {p : P} (hp : p ⤳ rk E x) (hxW : rk E x ∈ W) (hpW : p ∈ W) :
    ∃ z ∈ powerTail (t p), z ∈ box N V ∧ JoinedIn (part E N V W) x ((base E).symm z) := by
  obtain ⟨g, hg, hg0, hgt, hgN⟩ := exists_path_enter (base E x) (t p) N
  have hgb : ∀ s, g s ∈ box N V := fun s k hk ↦ (hgN s k hk).symm ▸ hx k hk
  have hr : ∀ s : I, 0 < s → E.rank (g s) = p := fun s hs ↦ ht p (hgt s hs)
  have hs : ∀ s, E.rank (g s) = rk E x ∨ E.rank (g s) = p := fun s ↦ by
    rcases (unitInterval.nonneg s).eq_or_lt with h | h
    · left
      rw [← show (0 : I) = s from Subtype.ext h, hg0, rk]
    · exact .inr (hr s h)
  have hc : Continuous fun s ↦ (base E).symm (g s) := by
    refine continuous_iff_continuousAt.2 fun s ↦ continuousAt_of hg.continuousAt ?_
    rcases (unitInterval.nonneg s).eq_or_lt with h | h
    · obtain rfl : (0 : I) = s := Subtype.ext h
      refine .of_forall fun u ↦ ?_
      change E.rank (g u) ⤳ E.rank (g 0)
      rw [show E.rank (g 0) = rk E x from congrArg E.rank hg0]
      rcases hs u with h' | h' <;> rw [h']
      exact hp
    · filter_upwards [lt_mem_nhds (show (0 : I) < s from h)] with u hu
      exact specializes_of_eq ((hr u hu).trans (hr s h).symm)
  refine ⟨g 1, hgt 1 zero_lt_one, hgb 1, ⟨⟨⟨_, hc⟩, congrArg (base E).symm hg0, rfl⟩, fun s ↦
    ⟨hgb s, ?_⟩⟩⟩
  change E.rank (g s) ∈ W
  rcases hs s with h | h <;> rw [h]
  exacts [hxW, hpW]

theorem joinedIn_tail [PathConnectedSpace A] (hV : ∀ k, IsPathConnected (V k)) {p : P}
    (hpW : p ∈ W) {z w : ℕ → A} (hz : z ∈ powerTail (t p)) (hzb : z ∈ box N V)
    (hw : w ∈ powerTail (t p)) (hwb : w ∈ box N V) :
    JoinedIn (part E N V W) ((base E).symm z) ((base E).symm w) := by
  have hk : ∀ k, ∃ c : Path (z k) (w k), (k < N → ∀ s, c s ∈ V k) ∧
      (z k = w k → ∀ s, c s = z k) := fun k ↦ by
    by_cases he : z k = w k
    · exact ⟨(Path.refl _).cast rfl he.symm, fun hk _ ↦ hzb k hk, fun _ _ ↦ rfl⟩
    by_cases hk : k < N
    · obtain ⟨c, hc⟩ := (hV k).joinedIn _ (hzb k hk) _ (hwb k hk)
      exact ⟨c, fun _ ↦ hc, fun h ↦ (he h).elim⟩
    · exact ⟨PathConnectedSpace.somePath _ _, fun h ↦ (hk h).elim, fun h ↦ (he h).elim⟩
  choose c hcV hce using hk
  obtain ⟨m, hm⟩ := hz
  obtain ⟨n, hn⟩ := hw
  have hr : ∀ s : I, E.rank (fun k ↦ c k s) = p := fun s ↦ ht p ⟨max m n, fun k hk ↦ by
    have hmk := hm k (le_of_max_le_left hk)
    exact (hce k (hmk.trans (hn k (le_of_max_le_right hk)).symm) s).trans hmk⟩
  have hcc : Continuous fun s : I ↦ (base E).symm fun k ↦ c k s :=
    continuous_iff_continuousAt.2 fun s ↦ continuousAt_of
      (continuous_pi fun k ↦ (c k).continuous).continuousAt
      (.of_forall fun u ↦ specializes_of_eq ((hr u).trans (hr s).symm))
  exact ⟨⟨⟨_, hcc⟩, congrArg (base E).symm (funext fun k ↦ (c k).source),
    congrArg (base E).symm (funext fun k ↦ (c k).target)⟩,
    fun s ↦ ⟨fun k hk ↦ hcV k hk s, rk_symm_mem (hr s) hpW⟩⟩

theorem isPathConnected_part [PathConnectedSpace A] (hVo : ∀ k, IsOpen (V k))
    (hV : ∀ k, IsPathConnected (V k)) (hW : ChainConnected W) (hWn : W.Nonempty) :
    IsPathConnected (part E N V W) := by
  have hne : ∀ p, ∃ z ∈ box N V, z ∈ powerTail (t p) := fun p ↦
    (dense_powerTail (t p)).inter_open_nonempty (box N V) (isOpen_box hVo)
      ⟨fun k ↦ (hV k).nonempty.some, fun k _ ↦ (hV k).nonempty.some_mem⟩
  -- Points of tail sets over a chain are joined.
  have key : ∀ p q, Relation.EqvGen (fun p q ↦ p ∈ W ∧ q ∈ W ∧ q ⤳ p) p q → p ∈ W → q ∈ W ∧
      ∀ z ∈ powerTail (t p), z ∈ box N V → ∀ w ∈ powerTail (t q), w ∈ box N V →
        JoinedIn (part E N V W) ((base E).symm z) ((base E).symm w) := by
    have hstep : ∀ p q, p ∈ W → q ∈ W → q ⤳ p →
        ∀ z ∈ powerTail (t p), z ∈ box N V → ∀ w ∈ powerTail (t q), w ∈ box N V →
          JoinedIn (part E N V W) ((base E).symm z) ((base E).symm w) := by
      intro p q hp hq hpq z hz hzb w hw hwb
      have hzr : rk E ((base E).symm z) = p := ht p hz
      obtain ⟨y, hy, hyb, hzy⟩ := joinedIn_enter ht (x := (base E).symm z) (N := N) (V := V)
        hzb (hzr.symm ▸ hpq) (hzr.symm ▸ hp) hq
      exact hzy.trans (joinedIn_tail ht hV hq hy hyb hw hwb)
    have hgen : ∀ p q, Relation.EqvGen (fun p q ↦ p ∈ W ∧ q ∈ W ∧ q ⤳ p) p q → (p ∈ W ↔ q ∈ W) ∧
        (p ∈ W → ∀ z ∈ powerTail (t p), z ∈ box N V → ∀ w ∈ powerTail (t q), w ∈ box N V →
          JoinedIn (part E N V W) ((base E).symm z) ((base E).symm w)) := by
      intro p q h
      induction h with
      | rel p q h => exact ⟨iff_of_true h.1 h.2.1, fun _ ↦ hstep p q h.1 h.2.1 h.2.2⟩
      | refl p => exact ⟨Iff.rfl, fun hp z hz hzb w hw hwb ↦ joinedIn_tail ht hV hp hz hzb hw hwb⟩
      | symm p q _ ih =>
        exact ⟨ih.1.symm, fun hq z hz hzb w hw hwb ↦
          (ih.2 (ih.1.2 hq) w hw hwb z hz hzb).symm⟩
      | trans p q r _ _ ih ih' =>
        refine ⟨ih.1.trans ih'.1, fun hp z hz hzb w hw hwb ↦ ?_⟩
        obtain ⟨y, hyb, hy⟩ := hne q
        exact (ih.2 hp z hz hzb y hy hyb).trans (ih'.2 (ih.1.1 hp) y hy hyb w hw hwb)
    exact fun p q h hp ↦ ⟨(hgen p q h).1.1 hp, (hgen p q h).2 hp⟩
  obtain ⟨q, hq⟩ := hWn
  obtain ⟨c, hcb, hc⟩ := hne q
  refine ⟨(base E).symm c, ⟨hcb, show E.rank c ∈ W from Eq.symm (ht q hc) ▸ hq⟩, fun {x} hx ↦ ?_⟩
  obtain ⟨z, hz, hzb, hxz⟩ := joinedIn_enter ht hx.1 specializes_rfl hx.2 hx.2
  exact ((key _ _ (hW q hq _ hx.2) hq).2 c hc hcb z hz hzb).trans hxz.symm

theorem pathConnectedSpace [PathConnectedSpace A] [Nonempty P]
    (hP : ChainConnected (univ : Set P)) : PathConnectedSpace E.Refined := by
  have h := isPathConnected_part ht (N := 0) (V := fun _ ↦ univ) (fun _ ↦ isOpen_univ)
    (fun _ ↦ isPathConnected_univ) hP univ_nonempty
  refine pathConnectedSpace_iff_univ.2 (Eq.mp (congrArg _ (eq_univ_of_forall fun x ↦ ?_)) h)
  exact ⟨fun _ hk ↦ (Nat.not_lt_zero _ hk).elim, mem_univ _⟩

theorem locallyPathConnectedSpace [PathConnectedSpace A] [LocallyPathConnectedSpace A]
    (hP : ∀ (p : P) (W : Set P), IsOpen W → p ∈ W →
      ∃ W' ⊆ W, IsOpen W' ∧ p ∈ W' ∧ ChainConnected W') :
    LocallyPathConnectedSpace E.Refined := by
  refine ⟨fun x ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨u, hu, hus⟩ ↦ mem_of_superset hu.1 hus⟩⟩⟩
  obtain ⟨U, hU, hxU, W, hW, hxW, hUs⟩ := mem_nhds_iff.1 hs
  obtain ⟨W', hW'W, hW', hxW', hWc⟩ := hP _ W hW hxW
  obtain ⟨F, u, hu, huU⟩ := isOpen_pi_iff.1 hU _ hxU
  have hv : ∀ k, ∃ v : Set A, IsOpen v ∧ base E x k ∈ v ∧ IsPathConnected v ∧
      (k ∈ F → v ⊆ u k) := fun k ↦ by
    by_cases hk : k ∈ F
    · obtain ⟨v, ⟨hvo, hxv, hvc⟩, hvu⟩ := (isOpen_isPathConnected_basis (base E x k)).mem_iff.1
        ((hu k hk).1.mem_nhds (hu k hk).2)
      exact ⟨v, hvo, hxv, hvc, fun _ ↦ hvu⟩
    · exact ⟨univ, isOpen_univ, mem_univ _, isPathConnected_univ, fun h ↦ (hk h).elim⟩
  choose v hvo hxv hvc hvu using hv
  refine ⟨part E (F.sup id + 1) v W', ⟨?_, isPathConnected_part ht hvo hvc hWc ⟨_, hxW'⟩⟩,
    fun y hy ↦ hUs y (huU fun k hk ↦ hvu k hk ?_) (hW'W hy.2)⟩
  · exact (isOpen_basic E (isOpen_box hvo) hW').mem_nhds ⟨fun k _ ↦ hxv k, hxW'⟩
  · exact hy.1 k (Nat.lt_succ_of_le (Finset.le_sup (f := id) hk))

omit ht in
/-- Uncountably many disjoint segments lie in one fibre. -/
theorem not_hasCountableDispersionSet [Nonempty P] {t : P → ℕ → I}
    {E : DenseStrata (ℕ → I) P} (ht : ∀ p, powerTail (t p) ⊆ E.rank ⁻¹' {p}) :
    ¬HasCountableDispersionSet E.Refined := by
  obtain ⟨p⟩ := ‹Nonempty P›
  let g : I → I → ℕ → I := fun a b k ↦ if k = 0 then a else if k = 1 then b else t p k
  have hr : ∀ a b, E.rank (g a b) = p := fun a b ↦ ht p ⟨2, fun k hk ↦ by
    simp [g, show k ≠ 0 by lia, show k ≠ 1 by lia]⟩
  have hc : ∀ a, Continuous fun b ↦ (base E).symm (g a b) := fun a ↦
    continuous_iff_continuousAt.2 fun b ↦ continuousAt_of
      (Continuous.continuousAt (continuous_pi fun k ↦ by
        change Continuous fun b ↦ g a b k
        by_cases h0 : k = 0
        · simpa only [g, h0, ite_true] using continuous_const
        by_cases h1 : k = 1
        · subst h1
          exact continuous_id
        · simpa only [g, h0, h1, ite_false] using continuous_const))
      (.of_forall fun c ↦ specializes_of_eq ((hr a c).trans (hr a b).symm))
  intro h
  obtain ⟨S, hS, ht⟩ := h.exists_set
  have : Uncountable I := Cardinal.aleph0_lt_mk_iff.1
    (Cardinal.mk_unitInterval ▸ Cardinal.aleph0_lt_continuum)
  obtain ⟨a, ha⟩ : ∃ a : I, a ∉ (fun x : E.Refined ↦ base E x 0) '' S := by
    by_contra! hall
    exact Set.not_countable_univ ((hS.image _).mono fun a _ ↦ hall a)
  have := ht (range fun b ↦ (base E).symm (g a b))
    (by rintro _ ⟨b, rfl⟩ hb; exact ha ⟨_, hb, rfl⟩) (isPreconnected_range (hc a))
    (mem_range_self 0) (mem_range_self 1)
  exact zero_ne_one (congrFun this 1)

end Refined

end DenseStrata

end TopologyByExample
