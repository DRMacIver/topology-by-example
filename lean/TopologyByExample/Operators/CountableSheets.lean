/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.TraceIdeals
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Operators.ProductTransfers
import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Operators.SeparableProduct
import TopologyByExample.Theorems.ExtremallyDisconnectedSequential
import TopologyByExample.Theorems.LocallyCompactCategory
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.SparseTwin085

/-!
# Refined products with the Cantor set and the unit square

Let `P` be a compact metrizable space with a level function. We refine the product `X × P` by the
ideal of countable sets (`Sheet X P false`), or by the ideal of all sets that have only countably
many points of large level (`Sheet X P true`). The refinement is anticompact, and it has the same
clopen sets and the same continuous real functions as the product. Over the unit square it has no
countable dispersion set, and it is connected or locally connected if and only if `X` is.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

/-- The ideal of all countable subsets of the product of `X` and `P`, or, if `b` is true, the ideal
of all sets with only countably many points of level at least `n` for some `n`. -/
abbrev Sheet.ideal (X P : Type*) [TopologicalSpace P] [LayeredFactor P] (b : Bool) :
    Order.Ideal (Set (X × P)) :=
  traceIdeal (id : X × P → X × P) (fun z ↦ LayeredFactor.level z.2) b

/-- The product of `X` and `P`, refined by `Sheet.ideal X P b`. -/
abbrev Sheet (X P : Type*) [TopologicalSpace P] [LayeredFactor P] (b : Bool) :
    Type _ :=
  IdealRefinement (Sheet.ideal X P b)

namespace Sheet

open IdealRefinement LayeredFactor

variable {X P : Type*} [TopologicalSpace X] [TopologicalSpace P] [LayeredFactor P] {b : Bool}

omit [TopologicalSpace X] in
/-- A member of the ideal misses a point of `{x} × V` for each nonempty open `V`. -/
theorem slice_nonempty {E : Set (X × P)} (hE : E ∈ ideal X P b) (x : X) {V : Set P} (hV : IsOpen V)
    (hne : V.Nonempty) : ∃ p ∈ V, (x, p) ∉ E := by
  obtain ⟨n, -, hE⟩ := hE
  by_contra! h
  refine uncountable_level V hV hne n ((hE.image Prod.snd).mono fun p hp ↦ ?_)
  exact ⟨(x, p), ⟨(x, p), ⟨h p hp.1, (show n ≤ level p from hp.2.ge)⟩, rfl⟩, rfl⟩

/-- The ideal of a sheet is codense. -/
theorem codense : Codense (ideal X P b) := by
  rintro E hE U hU ⟨⟨x, p⟩, hp⟩
  obtain ⟨q, hq, hqE⟩ := slice_nonempty hE x (hU.preimage (.prodMk_right x)) ⟨p, hp⟩
  exact ⟨_, hq, hqE⟩

omit [TopologicalSpace X] in
/-- Countable sets are in the ideal of a sheet. -/
theorem mem_of_countable {E : Set (X × P)} (h : E.Countable) : E ∈ ideal X P b :=
  mem_traceIdeal_of_countable (h.image _)

/-- The first coordinate. -/
def fst (z : Sheet X P b) : X := (toBase z).1

omit [TopologicalSpace X] in
/-- Sheets over nonempty spaces are nonempty. -/
instance [Nonempty X] [Nonempty P] : Nonempty (Sheet X P b) :=
  (toBase (J := ideal X P b)).nonempty

omit [TopologicalSpace X] in
/-- Sheets over nonempty spaces are nontrivial. -/
instance [Nonempty X] [Nontrivial P] : Nontrivial (Sheet X P b) :=
  (toBase (J := ideal X P b)).nontrivial

/-- The projection of a sheet to `X` is continuous. -/
theorem continuous_fst : Continuous (fst : Sheet X P b → X) :=
  _root_.continuous_fst.comp continuous_toBase

/-- The projection of a sheet to `X` is open. -/
theorem isOpenMap_fst : IsOpenMap (fst : Sheet X P b → X) := by
  refine fun W hW ↦ isOpen_iff_mem_nhds.2 ?_
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨U, hU, hzU, E, hE, h⟩ := isOpen_iff.1 hW z hz
  obtain ⟨V, V', hV, hV', hz1, hz2, hVU⟩ := isOpen_prod_iff.1 hU _ _ hzU
  refine mem_of_superset (hV.mem_nhds hz1) fun x hx ↦ ?_
  obtain ⟨p, hp, hpE⟩ := slice_nonempty hE x hV' ⟨_, hz2⟩
  exact ⟨toBase.symm (x, p), h ⟨hVU ⟨hx, hp⟩, hpE⟩, rfl⟩

section

variable [Nonempty P]

omit [TopologicalSpace X] in
/-- The projection of a sheet to `X` is surjective. -/
theorem surjective_fst : Function.Surjective (fst : Sheet X P b → X) :=
  fun x ↦ ⟨toBase.symm (x, Classical.arbitrary P), rfl⟩

/-- If a sheet over `X` is locally connected, then so is `X`. -/
theorem locallyConnectedSpace_of [LocallyConnectedSpace (Sheet X P b)] :
    LocallyConnectedSpace X :=
  ((isOpenMap_fst (X := X) (P := P) (b := b)).isQuotientMap continuous_fst
    surjective_fst).isCoinducing.locallyConnectedSpace

end

/-! ### Separation -/

section

variable [Nonempty P]

/-- A sheet over `X` is Hausdorff if and only if `X` is. -/
theorem t2Space_iff [T2Space P] : T2Space (Sheet X P b) ↔ T2Space X := by
  rw [codense.t2Space_iff]
  exact ⟨fun _ ↦ .of_injective_continuous (f := fun x : X ↦ (x, Classical.arbitrary P))
    (fun _ _ h ↦ congrArg Prod.fst h) (by fun_prop), fun _ ↦ inferInstance⟩

/-- A sheet over `X` is Urysohn if and only if `X` is. -/
theorem t25Space_iff [T25Space P] : T25Space (Sheet X P b) ↔ T25Space X := by
  rw [codense.t25Space_iff]
  exact ⟨fun _ ↦ .of_injective_continuous (f := fun x : X ↦ (x, Classical.arbitrary P))
    (fun _ _ h ↦ congrArg Prod.fst h) (by fun_prop), fun _ ↦ inferInstance⟩

/-- A sheet over `X` is functionally Hausdorff if and only if `X` is. -/
theorem functionallyHausdorffSpace_iff [Nonempty X] [FunctionallyHausdorffSpace P] :
    FunctionallyHausdorffSpace (Sheet X P b) ↔ FunctionallyHausdorffSpace X := by
  rw [codense.functionallyHausdorffSpace_iff, functionallyHausdorffSpace_prod_iff]
  exact and_iff_left ‹_›

/-- A sheet with totally separated `P` is totally separated if and only if `X` is. -/
theorem totallySeparatedSpace_iff [Nonempty X] [TotallySeparatedSpace P] :
    TotallySeparatedSpace (Sheet X P b) ↔ TotallySeparatedSpace X := by
  rw [codense.totallySeparatedSpace_iff]
  rw [totallySeparatedSpace_prod_iff]
  exact and_iff_left ‹_›

end

/-! ### Properties given by open sets and real functions -/

/-- A sheet over `X` is pseudocompact if and only if `X` is. -/
theorem pseudocompactSpace_iff [CompactSpace P] [Nonempty P] :
    PseudocompactSpace (Sheet X P b) ↔ PseudocompactSpace X :=
  codense.pseudocompactSpace_iff.trans ⟨fun _ ↦ pseudocompactSpace_of_prod_left (Y := P),
    fun _ ↦ .prod_of_compactSpace⟩

/-- A sheet over `X` satisfies the countable chain condition if and only if `X` does. -/
theorem ccc_iff [SeparableSpace P] [Nonempty P] :
    (∀ S : Set (Set (Sheet X P b)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  codense.ccc_iff.trans ⟨fun h ↦ ccc_of_ccc_prod_left (Y := P) h,
    fun h ↦ ccc_prod_of_separable_right h⟩

/-- A sheet is not strongly connected if `P` is not. -/
theorem not_stronglyConnectedSpace [Nonempty X] (hP : ¬StronglyConnectedSpace P) :
    ¬StronglyConnectedSpace (Sheet X P b) := by
  rw [codense.stronglyConnectedSpace_iff]
  exact fun h ↦ hP ⟨fun f p q ↦ h.apply_eq_apply (f.comp ⟨Prod.snd, _root_.continuous_snd⟩)
    (Classical.arbitrary X, p) (Classical.arbitrary X, q)⟩

/-- A sheet is not extremally disconnected if `P` is not. -/
theorem not_extremallyDisconnected [Nonempty X] (hP : ¬ExtremallyDisconnected P) :
    ¬ExtremallyDisconnected (Sheet X P b) := fun _ ↦
  have := codense.extremallyDisconnected_of (J := ideal X P b)
  hP (extremallyDisconnected_of_prod_right (X := X))

/-! ### Small sets -/

/-- Compact subsets of a sheet are finite. -/
theorem anticompactSpace : AnticompactSpace (Sheet X P b) :=
  IdealRefinement.anticompactSpace fun _ ↦ mem_of_countable

section

variable [Nonempty X] [Nonempty P]

/-- A sheet is not separable. -/
theorem not_separableSpace : ¬SeparableSpace (Sheet X P b) :=
  codense.not_separableSpace fun _ ↦ mem_of_countable

/-- A sheet is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace (Sheet X P b) :=
  codense.not_countablyTightSpace fun _ ↦ mem_of_countable

variable [T1Space P] [SecondCountableTopology P]

/-- A slice contains a sequence in the ideal all of whose tails are dense in the slice. -/
theorem exists_seq : ∃ q : ℕ → X × P, Function.Injective q ∧ range q ∈ ideal X P b ∧
    ∃ x : X, ∀ (p : P) n, (x, p) ∈ closure (q '' Ici n) := by
  obtain ⟨q, hq, hd⟩ := exists_seq_dense_tails P
  let x := Classical.arbitrary X
  refine ⟨fun n ↦ (x, q n), fun m n h ↦ hq (congrArg Prod.snd h),
    mem_of_countable (countable_range _), x, fun p n ↦ ?_⟩
  have := image_closure_subset_closure_image (Continuous.prodMk_right x : Continuous fun p : P ↦
    (x, p)) (mem_image_of_mem _ (hd n p))
  rwa [image_image] at this

/-- A sheet is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace (Sheet X P b) := by
  obtain ⟨q, hq, hr, x, hx⟩ := exists_seq (X := X) (P := P) (b := b)
  refine codense.not_semiregularSpace hr fun hc ↦ ?_
  obtain ⟨p, -, hp⟩ := slice_nonempty hr x isOpen_univ univ_nonempty
  exact hp (hc.closure_eq ▸ closure_mono (image_subset_range q (Ici 0)) (hx p 0))

/-- A sheet is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace (Sheet X P b) := by
  obtain ⟨q, hq, hr, x, hx⟩ := exists_seq (X := X) (P := P) (b := b)
  exact codense.not_countablyParacompactSpace hq hr (hx (Classical.arbitrary P))

end

/-- The closed copy of the refinement of `P` over a point of `X`. -/
theorem isClosedEmbedding_slice [T1Space X] (x : X) :
    IsClosedEmbedding fun y : IdealRefinement (traceIdeal (id : P → P) level b) ↦
      (toBase.symm (x, toBase y) : Sheet X P b) := by
  refine isClosedEmbedding_map (f := fun p : P ↦ (x, p)) ?_ ?_ ?_
  · refine ⟨isEmbedding_prodMkRight x, ?_⟩
    convert (isClosed_singleton (x := x)).preimage (_root_.continuous_fst (Y := P)) using 1
    ext ⟨y, p⟩
    simp [eq_comm]
  · rintro E ⟨n, hn, h⟩
    refine ⟨n, hn, (h.image Prod.snd).mono ?_⟩
    rintro _ ⟨p, ⟨hp, hl⟩, rfl⟩
    exact ⟨(x, p), ⟨_, ⟨hp, hl⟩, rfl⟩, rfl⟩
  · rintro E ⟨n, hn, h⟩
    refine ⟨n, hn, (h.image (Prod.mk x)).mono ?_⟩
    rintro _ ⟨_, ⟨⟨p, hp, rfl⟩, hl⟩, rfl⟩
    exact ⟨p, ⟨p, ⟨hp, hl⟩, rfl⟩, rfl⟩

/-- The trace ideal of the layered factor itself is codense. -/
theorem codense_level : Codense (traceIdeal (id : P → P) level b) :=
  codense_traceIdeal fun U hU hne n h ↦ by
    refine uncountable_level U hU hne n (h.mono fun p hp ↦ ?_)
    exact ⟨p, ⟨hp.1, (show level p = n from hp.2).ge⟩, rfl⟩

/-! ### Countable metacompactness and the Lindelöf property -/

section

variable [Nonempty P] [T1Space X] [Nonempty X] [T1Space P] [SecondCountableTopology P]

/-- The sheet with the ideal of countable sets is not countably metacompact. -/
theorem not_countablyMetacompactSpace [BaireSpace P] :
    ¬CountablyMetacompactSpace (Sheet X P false) := by
  intro h
  have := (isClosedEmbedding_slice (P := P) (b := false)
    (Classical.arbitrary X)).countablyMetacompactSpace
  obtain ⟨q, hq, hd⟩ := exists_seq_dense_tails P
  refine IdealRefinement.not_countablyMetacompactSpace (fun E hE ↦ ?_) hq
    (mem_traceIdeal_of_countable ((countable_range q).image _)) hd this
  have hE' : E.Countable := by simpa using countable_of_mem_traceIdeal hE
  rw [← biUnion_of_singleton E]
  exact isMeagre_biUnion hE' fun p _ ↦ IsNowhereDense.isMeagre (by
    rw [isClosed_singleton.isNowhereDense_iff, interior_singleton])

omit [T1Space P] in
/-- A layered sheet is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace (Sheet X P true) := by
  intro h
  have := (isClosedEmbedding_slice (P := P) (b := true) (Classical.arbitrary X)).metacompactSpace
  exact codense_level.not_metacompactSpace_traceIdeal (lt_mem_traceIdeal 1)
    (fun hc ↦ uncountable_level (P := P) univ isOpen_univ univ_nonempty 0 (hc.mono fun p hp ↦
      (show level p < 1 by rw [show level p = 0 from hp.2]; exact one_pos))) this

end

/-- A layered sheet is not Lindelöf. -/
theorem not_lindelofSpace [Nonempty P] [Nonempty X] : ¬LindelofSpace (Sheet X P true) := by
  refine IdealRefinement.not_lindelofSpace (lt_mem_traceIdeal 1) fun hc ↦ ?_
  refine uncountable_level (P := P) univ isOpen_univ univ_nonempty 0
    ((hc.image Prod.snd).mono fun p hp ↦ ?_)
  refine ⟨(Classical.arbitrary X, p), ?_, rfl⟩
  exact (show level p < 1 by rw [show level p = 0 from hp.2]; exact one_pos)

/-- The sheet with the ideal of countable sets is Lindelöf if and only if `X` is. -/
theorem lindelofSpace_iff [CompactSpace P] [Nonempty P] :
    LindelofSpace (Sheet X P false) ↔ LindelofSpace X := by
  refine ⟨fun h ↦ ?_, fun h ↦ IdealRefinement.lindelofSpace fun E hE ↦ by
    simpa using countable_of_mem_traceIdeal hE⟩
  exact ⟨(surjective_fst (X := X) (P := P) (b := false)).range_eq ▸
    isLindelof_range continuous_fst⟩

/-- A layered sheet is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace (Sheet X P true) :=
  countablyMetacompactSpace_traceIdeal

/-! ### Category -/

/-- A layered sheet is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set (Sheet X P true)) := codense.isMeagre_traceIdeal

/-- The sheet with the countable ideal is of the second category if and only if `X` is. -/
theorem secondCategory_iff [T1Space X] [CompactSpace P] [T2Space P] [Nonempty P] :
    ¬IsMeagre (univ : Set (Sheet X P false)) ↔ ¬IsMeagre (univ : Set X) := by
  have h1 : IsMeagre (univ : Set (Sheet X P false)) ↔ IsMeagre (univ : Set (X × P)) := by
    refine ⟨Codense.isMeagre_univ_of fun E hE ↦ ?_, codense.isMeagre_univ⟩
    have hE' : E.Countable := by simpa using countable_of_mem_traceIdeal hE
    rw [← biUnion_of_singleton E]
    refine isMeagre_biUnion hE' fun z _ ↦ IsNowhereDense.isMeagre ?_
    rw [isClosed_singleton.isNowhereDense_iff]
    by_contra h
    obtain ⟨y, hy, hyz⟩ := codense (X := X) (P := P) (b := false) {z}
      (mem_of_countable (countable_singleton z)) _ isOpen_interior (ne_empty_iff_nonempty.1 h)
    exact hyz (interior_subset hy)
  rw [h1]
  exact ⟨fun h ↦ not_isMeagre_univ_of_prod_left (Y := P) h,
    fun h ↦ not_isMeagre_univ_prod_of_locallyCompact_right h⟩

/-! ### Cardinality -/

section

open Cardinal

universe u

variable {X : Type u} {P : Type} [TopologicalSpace X] [TopologicalSpace P] [LayeredFactor P]
  {b : Bool}

/-- The cardinality of a product with a set of size continuum. -/
theorem mk_prod_continuum {X : Type u} {P : Type} (hP : #P = 𝔠) : #(X × P) = #X * 𝔠 := by
  rw [mk_prod, hP, lift_continuum, lift_id'.{0, u}]

omit [TopologicalSpace X] in
/-- The cardinality of a sheet. -/
theorem mk_eq (hP : #P = 𝔠) : #(Sheet X P b) = #X * 𝔠 :=
  (mk_congr toBase).trans (mk_prod_continuum hP)

omit [TopologicalSpace X] in
/-- If `P` has the cardinality of the continuum, the sheet is at most as large as an infinite
cardinal `κ ≥ 𝔠` if and only if `X` is. -/
theorem mk_le_iff (hP : #P = 𝔠) {κ : Cardinal} (hκ : 𝔠 ≤ κ) : #(Sheet X P b) ≤ κ ↔ #X ≤ κ := by
  rw [mk_eq hP]
  refine ⟨fun h ↦ (le_mul_right continuum_ne_zero).trans h, fun h ↦ ?_⟩
  exact (mul_le_mul' h hκ).trans (mul_eq_self (aleph0_le_continuum.trans hκ)).le

omit [TopologicalSpace X] in
/-- A sheet has at least continuum many points. -/
theorem continuum_le_mk [Nonempty X] (hP : #P = 𝔠) : 𝔠 ≤ #(Sheet X P b) := by
  rw [mk_eq hP]
  exact le_mul_left (mk_ne_zero X)

omit [TopologicalSpace X] in
/-- A sheet has cardinality continuum if and only if `X` has at most that many points. -/
theorem mk_eq_continuum_iff [Nonempty X] (hP : #P = 𝔠) : #(Sheet X P b) = 𝔠 ↔ #X ≤ 𝔠 :=
  ⟨fun h ↦ (mk_le_iff hP le_rfl).1 h.le, fun h ↦
    ((mk_le_iff hP le_rfl).2 h).antisymm (continuum_le_mk hP)⟩

/-- The Cantor set has cardinality continuum. -/
theorem mk_cantor : #(ℕ → Bool) = 𝔠 := by simp

/-- The unit square has cardinality continuum. -/
theorem mk_square : #(unitInterval × unitInterval) = 𝔠 := by
  rw [mk_prod, unitInterval, mk_Icc_real zero_lt_one]
  simp

end

/-- The Cantor set is not extremally disconnected. -/
theorem not_extremallyDisconnected_cantor [Nonempty X] :
    ¬ExtremallyDisconnected (Sheet X (ℕ → Bool) b) :=
  not_extremallyDisconnected fun _ ↦ by
    have := locallyConnectedSpace_of_extremallyDisconnected_sequential (X := ℕ → Bool)
    have h : IsOpen (connectedComponent fun _ : ℕ ↦ false) := isOpen_connectedComponent
    rw [connectedComponent_eq_singleton] at h
    exact uncountable_level _ h (singleton_nonempty _) 0
      ((countable_singleton _).mono inter_subset_left)

end Sheet

end TopologyByExample
