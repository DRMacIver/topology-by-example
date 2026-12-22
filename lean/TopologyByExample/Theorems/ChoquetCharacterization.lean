/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Ordinal.FixedPointApproximants
public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.Theorems.ChoquetWinningStrategies
public import TopologyByExample.Theorems.Disconnectedness
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.SparseTwin044

/-!
# Strong Choquet spaces with the Menger or Rothberger property

A rank for arbitrary families of relatively open pieces gives strong Choquet strategies.
We identify the spaces supporting both a strong Choquet win and a covering selection
principle, and show that the selection can then be made by a winning strategy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every nonempty closed subspace has a nonempty relatively open part inside a member
of the given family. No heredity or closure assumptions on the family are required. -/
@[expose] def ScatteredBy (P : Set X → Prop) : Prop :=
  ∀ A : Set X, IsClosed A → A.Nonempty →
    ∃ W : Set X, IsOpen W ∧ (W ∩ A).Nonempty ∧ ∃ K, P K ∧ W ∩ A ⊆ K

/-- A rank description of scattering by a family. Near each point the points of
at least its rank belong to a single member of the family. -/
theorem scatteredBy_iff_rank {P : Set X → Prop} :
    ScatteredBy P ↔ ∃ r : X → Ordinal.{u}, ∀ x, ∃ W ∈ 𝓝 x,
      ∃ K, P K ∧ ∀ y ∈ W, r x ≤ r y → y ∈ K := by
  constructor
  · intro h
    let Φ : Set X →o Set X :=
      ⟨fun B ↦ {x | ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ ∃ K, P K ∧ W ⊆ B ∪ K}, by
        rintro B C hBC x ⟨W, hw, hx, K, hk, hs⟩
        exact ⟨W, hw, hx, K, hk, hs.trans (union_subset_union_left _ hBC)⟩⟩
    have hop : IsOpen Φ.lfp := by
      rw [← Φ.map_lfp, isOpen_iff_forall_mem_open]
      rintro x ⟨W, hw, hx, hk⟩
      exact ⟨W, fun _ hy ↦ ⟨W, hw, hy, hk⟩, hw, hx⟩
    have hall (x : X) : x ∈ Φ.lfp := by
      by_contra hx
      obtain ⟨W, hw, ⟨y, hy, hy'⟩, K, hk, hs⟩ := h _ hop.isClosed_compl ⟨x, hx⟩
      apply hy'
      rw [← Φ.map_lfp]
      exact ⟨W, hw, hy, K, hk, fun z hz ↦ or_iff_not_imp_left.mpr fun hn ↦ hs ⟨hz, hn⟩⟩
    let R (x : X) := {a | x ∈ Φ (OrdinalApprox.lfpApprox Φ ⊥ a)}
    have hn (x : X) : (R x).Nonempty := by
      refine ⟨Cardinal.ord (Order.succ (Cardinal.mk (Set X))), ?_⟩
      change x ∈ Φ (OrdinalApprox.lfpApprox Φ ⊥ _)
      rw [OrdinalApprox.lfpApprox_ord_eq_lfp, Φ.map_lfp]
      exact hall x
    let r (x : X) := sInf (R x)
    refine ⟨r, fun x ↦ ?_⟩
    obtain ⟨W, hw, hx, K, hk, hs⟩ := show r x ∈ R x from csInf_mem (hn x)
    refine ⟨W, hw.mem_nhds hx, K, hk, fun y hy hxy ↦ (hs hy).resolve_left fun hmem ↦ ?_⟩
    have hm : ∃ b < r x, y ∈ Φ (OrdinalApprox.lfpApprox Φ ⊥ b) := by
      rw [OrdinalApprox.lfpApprox] at hmem
      simpa only [bot_eq_empty, iSup_eq_iUnion, empty_subset, sup_of_le_right, mem_iUnion,
        exists_prop] using hmem
    obtain ⟨b, hb, hby⟩ := hm
    exact hb.not_ge (hxy.trans (csInf_le' (show b ∈ R y from hby)))
  · rintro ⟨r, hr⟩ A _ ha
    obtain ⟨_, ⟨x, hx, rfl⟩, hmin⟩ := Ordinal.lt_wf.has_min (r '' A) (ha.image r)
    obtain ⟨W, hw, K, hk, hs⟩ := hr x
    refine ⟨interior W, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hw, hx⟩, K, hk, ?_⟩
    exact fun y hy ↦ hs y (interior_subset hy.1) (not_lt.mp (hmin _ (mem_image_of_mem r hy.2)))

/-- Regularity and scattering by countably compact sets suffice for strong Choquet.
The witnessing sets need not be closed. -/
theorem StronglyChoquetSpace.of_countablyCompact_pieces [RegularSpace X]
    (h : ScatteredBy (IsCountablyCompact (E := X))) : StronglyChoquetSpace X := by
  obtain ⟨r, hr⟩ := scatteredBy_iff_rank.mp h
  choose W hw K hk hs using hr
  refine tactic (fun _ x _ V ↦ IsClosed V ∧ V ⊆ W x) (fun _ x U hu ↦ ?_)
    fun x U hu ha hp ↦ ?_
  · obtain ⟨V, hv, hc, hsub⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu (hw x))
    exact ⟨V, hv, hsub.trans inter_subset_left, hc, hsub.trans inter_subset_right⟩
  choose V _hV hsub hc hnext using hp
  have tail (n : ℕ) : ∀ᶠ m in atTop, x m ∈ V n :=
    eventually_atTop.2 ⟨n + 1, fun m hm ↦ hnext n (ha hm (mem_of_mem_nhds (hu m)))⟩
  obtain ⟨_, ⟨n, rfl⟩, hmin⟩ := Ordinal.lt_wf.has_min (range (r ∘ x)) (range_nonempty _)
  obtain ⟨y, _, hy⟩ := (hk (x n)).seq_clusterPt x ((tail n).mono fun m hm ↦
    hs _ _ ((hc n).2 hm) (not_lt.mp (hmin _ (mem_range_self m))))
  exact ⟨y, fun i ↦ hsub i ((hc i).1.mem_of_mapClusterPt hy (tail i))⟩

/-- A space is C-scattered if each nonempty closed set has a point with a relatively
open neighbourhood whose closure is compact. -/
@[expose] def CScattered (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → F.Nonempty →
    ∃ x ∈ F, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsCompact (closure (F ∩ U))

/-- Every regular C-scattered space is strongly Choquet. -/
theorem CScattered.stronglyChoquet [RegularSpace X] (h : CScattered X) :
    StronglyChoquetSpace X := by
  apply StronglyChoquetSpace.of_countablyCompact_pieces
  intro A hc hn
  obtain ⟨x, hx, W, hw, hy, hk⟩ := h _ hc hn
  exact ⟨W, hw, ⟨x, hy, hx⟩, _, hk.isCountablyCompact, (inter_comm W A).subset.trans
    subset_closure⟩

open CoverGames

/-- The Menger property in a paracompact strong Choquet space forces C-scattering. -/
theorem StronglyChoquetSpace.cScattered_of_menger [ParacompactSpace X] [StronglyChoquetSpace X]
    (hw : Wins .point .fin .sequence X) : CScattered X := by
  intro A _ ha
  obtain ⟨W, ho, ⟨x, hx, hxa⟩, hcov⟩ := SatE.exists_relative_dense_of_choquet hw ha
  refine ⟨x, hxa, W, ho, hx, SatE.isCompact_of_finite_dense_of_paracompact isClosed_closure ?_⟩
  intro U hu
  obtain ⟨D, hd, hf, hs⟩ := hcov U hu
  exact ⟨D, hd, hf, closure_minimal ((inter_comm A W).subset.trans hs) isClosed_closure⟩

/-- The second player wins the Menger game on a Lindelöf countably metacompact
C-scattered space. -/
theorem CScattered.strategicallyMenger [CountablyMetacompactSpace X] [LindelofSpace X]
    (h : CScattered X) : Wins .point .fin .history X := by
  refine strategic_of_relative_selections fun A hc hn ↦ ?_
  obtain ⟨x, hx, W, hw, hy, hk⟩ := h _ hc hn
  refine ⟨W, hw, ⟨x, hy, hx⟩, fun U hu ↦ ?_⟩
  have hcover : closure (A ∩ W) ⊆ ⋃ u ∈ U, u := by
    intro y _
    obtain ⟨u, hum, hyu⟩ := hu.2.2.2 {y} ⟨y, rfl⟩
    exact mem_iUnion₂.mpr ⟨u, hum, hyu rfl⟩
  obtain ⟨D, hd, hf, hs⟩ := hk.elim_finite_subcover_image (c := id) hu.2.1 hcover
  refine ⟨D, hd, hf, (inter_comm W A).subset.trans (subset_closure.trans ?_)⟩
  simpa only [id_eq, sUnion_eq_biUnion] using hs

/-- Among regular spaces, strong Choquet together with Menger characterises
Lindelöf C-scattered spaces. -/
theorem choquet_menger_iff [RegularSpace X] :
    StronglyChoquetSpace X ∧ Wins .point .fin .sequence X ↔ LindelofSpace X ∧ CScattered X := by
  constructor
  · rintro ⟨h, hw⟩
    have := menger_lindelof hw
    have := paracompactSpace_of_regularSpace_of_lindelofSpace (X := X)
    exact ⟨inferInstance, StronglyChoquetSpace.cScattered_of_menger hw⟩
  · rintro ⟨hl, h⟩
    have := paracompactSpace_of_regularSpace_of_lindelofSpace (X := X)
    exact ⟨h.stronglyChoquet, h.strategicallyMenger.selection⟩

/-- The strategic version of the regular strong Choquet and Menger criterion. -/
theorem choquet_strategicallyMenger_iff [RegularSpace X] :
    StronglyChoquetSpace X ∧ Wins .point .fin .history X ↔ LindelofSpace X ∧ CScattered X := by
  refine ⟨fun h ↦ choquet_menger_iff.mp ⟨h.1, h.2.selection⟩, ?_⟩
  rintro ⟨hl, h⟩
  have := paracompactSpace_of_regularSpace_of_lindelofSpace (X := X)
  exact ⟨h.stronglyChoquet, h.strategicallyMenger⟩

/-- A relative piece in a closure cuts out a relative piece of the original set. -/
theorem ScatteredBy.exists_piece {P : Set X → Prop} (h : ScatteredBy P)
    {A : Set X} (ha : A.Nonempty) :
    ∃ W : Set X, IsOpen W ∧ (W ∩ A).Nonempty ∧ ∃ K, P K ∧ W ∩ A ⊆ K := by
  obtain ⟨W, hw, ⟨x, hx, hxa⟩, K, hk, hs⟩ := h _ isClosed_closure (ha.mono subset_closure)
  exact ⟨W, hw, mem_closure_iff.mp hxa W hw hx, K, hk,
    (inter_subset_inter_right _ subset_closure).trans hs⟩

/-- Scattering into sets of topologically indistinguishable points is equivalent
to scatteredness of the Kolmogorov quotient. -/
theorem scatteredBy_inseparable_iff :
    ScatteredBy (fun K : Set X ↦ ∀ x ∈ K, ∀ y ∈ K, Inseparable x y) ↔
      ScatteredSpace (SeparationQuotient X) := by
  let q : X → SeparationQuotient X := SeparationQuotient.mk
  constructor
  · intro h
    refine scatteredSpace_iff_exists_isolated.mpr fun A ha ↦ ?_
    obtain ⟨W, hw, ⟨x, hx, hxa⟩, K, hk, hs⟩ :=
      h.exists_piece (A := q ⁻¹' A) (ha.preimage SeparationQuotient.surjective_mk)
    refine ⟨q x, hxa, q '' W, (SeparationQuotient.isOpenMap_mk _ hw).mem_nhds
      (mem_image_of_mem q hx), ?_⟩
    rintro _ ⟨⟨y, hy, rfl⟩, hya⟩
    exact SeparationQuotient.mk_eq_mk.mpr (hk y (hs ⟨hy, hya⟩) x (hs ⟨hx, hxa⟩))
  · intro h A _ ha
    obtain ⟨_, ⟨x, hx, rfl⟩, V, hv, hs⟩ :=
      scatteredSpace_iff_exists_isolated.mp h _ (ha.image q)
    let W := q ⁻¹' interior V
    have he (y : X) (hy : y ∈ W ∩ A) : q y = q x :=
      hs ⟨interior_subset hy.1, mem_image_of_mem q hy.2⟩
    exact ⟨W, isOpen_interior.preimage SeparationQuotient.continuous_mk,
      ⟨x, mem_interior_iff_mem_nhds.mpr hv, hx⟩, W ∩ A,
      fun y hy z hz ↦ SeparationQuotient.mk_eq_mk.mp ((he y hy).trans (he z hz).symm),
      Subset.rfl⟩

/-- The Kolmogorov quotient of a T₀ space is scattered exactly when the space is. -/
theorem scattered_separationQuotient_iff [T0Space X] :
    ScatteredSpace (SeparationQuotient X) ↔ ScatteredSpace X := by
  rw [← scatteredBy_inseparable_iff, scatteredSpace_iff_exists_isolated]
  constructor
  · intro h A ha
    obtain ⟨W, hw, ⟨x, hx, hxa⟩, K, hk, hs⟩ := h.exists_piece ha
    exact ⟨x, hxa, W, hw.mem_nhds hx, fun y hy ↦
      inseparable_iff_eq.mp (hk y (hs hy) x (hs ⟨hx, hxa⟩))⟩
  · intro h A _ ha
    obtain ⟨x, hx, V, hv, hs⟩ := h A ha
    exact ⟨interior V, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hv, hx⟩,
      {x}, by rintro _ rfl _ rfl; exact Inseparable.rfl,
      fun _ hy ↦ hs ⟨interior_subset hy.1, hy.2⟩⟩

/-- A scattered Kolmogorov quotient supplies a strong Choquet strategy. -/
theorem StronglyChoquetSpace.of_scattered_quotient (h : ScatteredSpace (SeparationQuotient X)) :
    StronglyChoquetSpace X := by
  obtain ⟨r, hr⟩ := scatteredBy_iff_rank.mp (scatteredBy_inseparable_iff.mpr h)
  choose W hw K hk hs using hr
  refine tactic (fun _ x _ V ↦ V ⊆ W x)
    (fun _ x _ hu ↦ ⟨_, inter_mem hu (hw x), inter_subset_left, inter_subset_right⟩)
    fun x U hu ha hp ↦ ?_
  obtain ⟨_, ⟨n, rfl⟩, hmin⟩ := Ordinal.lt_wf.has_min (range (r ∘ x)) (range_nonempty _)
  obtain ⟨V, _, _, hv, hnext⟩ := hp n
  refine ⟨x n, fun m ↦ ?_⟩
  rcases le_or_gt m n with hmn | hnm
  · exact ha hmn (mem_of_mem_nhds (hu n))
  have hm := hv (hnext (ha hnm (mem_of_mem_nhds (hu m))))
  have hi := hk (x n) _ (hs _ _ (mem_of_mem_nhds (hw (x n))) le_rfl) _
    (hs _ _ hm (not_lt.mp (hmin _ (mem_range_self m))))
  exact mem_of_mem_nhds (hi.nhds_eq.symm ▸ hu m)

/-- A Rothberger strong Choquet R₁ space has scattered Kolmogorov quotient. -/
theorem StronglyChoquetSpace.scattered_quotient_of_rothberger [R1Space X]
    [StronglyChoquetSpace X] (hw : Wins .point .one .sequence X) :
    ScatteredSpace (SeparationQuotient X) := by
  classical
  refine scatteredBy_inseparable_iff.mp fun A _ ha ↦ ?_
  obtain ⟨W, ho, hn, hcov⟩ := SatE.exists_relative_dense_of_choquet hw ha
  have hp : ∃ p : X, ∀ U : Set X, IsOpen U → p ∈ U → W ∩ A ⊆ closure U := by
    by_contra! h
    choose N hn' hx hmiss using h
    obtain ⟨D, hd, ⟨u, rfl⟩, hs⟩ := hcov _ (SatE.legal_range ⟨ha.choose⟩ hn' hx)
    obtain ⟨x, rfl⟩ := hd (mem_singleton u)
    exact hmiss x (by rwa [sUnion_singleton] at hs)
  obtain ⟨p, hp⟩ := hp
  have hi (x : X) (hx : x ∈ W ∩ A) : Inseparable p x := by
    by_contra h
    obtain ⟨U, V, hu, hv, hpu, hxv, hd⟩ := r1_separation h
    obtain ⟨_, hyv, hyu⟩ := mem_closure_iff.mp (hp U hu hpu hx) V hv hxv
    exact disjoint_left.mp hd hyu hyv
  exact ⟨W, ho, hn, W ∩ A, fun x hx y hy ↦ (hi x hx).symm.trans (hi y hy), Subset.rfl⟩

/-- Hausdorff strong Choquet spaces with the Rothberger property are scattered. -/
theorem StronglyChoquetSpace.scattered_of_rothberger [T2Space X] [StronglyChoquetSpace X]
    (hw : Wins .point .one .sequence X) : ScatteredSpace X :=
  scattered_separationQuotient_iff.mp (scattered_quotient_of_rothberger hw)

/-- A Rothberger strategy from scatteredness of the Kolmogorov quotient. -/
theorem CoverGames.strategicallyRothberger_of_scattered_quotient
    [CountablyMetacompactSpace X] [LindelofSpace X] (h : ScatteredSpace (SeparationQuotient X)) :
    Wins .point .one .history X := by
  refine strategic_of_relative_selections fun A hc hn ↦ ?_
  obtain ⟨W, ho, ⟨x, hx⟩, K, hk, hs⟩ := scatteredBy_inseparable_iff.mpr h A hc hn
  refine ⟨W, ho, ⟨x, hx⟩, fun U hu ↦ ?_⟩
  obtain ⟨u, hum, hxu⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
  refine ⟨{u}, singleton_subset_iff.mpr hum, ⟨u, rfl⟩, ?_⟩
  rw [sUnion_singleton]
  exact fun y hy ↦ ((hk _ (hs hx) y (hs hy)).mem_open_iff (hu.2.1 u hum)).mp (hxu rfl)

/-- Strong Choquet and Rothberger together characterise the Lindelöf spaces with
scattered Kolmogorov quotient among countably metacompact R₁ spaces. -/
theorem choquet_rothberger_iff [R1Space X] [CountablyMetacompactSpace X] :
    StronglyChoquetSpace X ∧ Wins .point .one .sequence X ↔
      LindelofSpace X ∧ ScatteredSpace (SeparationQuotient X) := by
  constructor
  · rintro ⟨h, hw⟩
    exact ⟨menger_lindelof hw.finite, StronglyChoquetSpace.scattered_quotient_of_rothberger hw⟩
  · rintro ⟨hl, h⟩
    exact ⟨StronglyChoquetSpace.of_scattered_quotient h,
      (strategicallyRothberger_of_scattered_quotient h).selection⟩

/-- The strategic form of the strong Choquet and Rothberger criterion. -/
theorem choquet_strategicallyRothberger_iff [R1Space X] [CountablyMetacompactSpace X] :
    StronglyChoquetSpace X ∧ Wins .point .one .history X ↔
      LindelofSpace X ∧ ScatteredSpace (SeparationQuotient X) := by
  refine ⟨fun h ↦ choquet_rothberger_iff.mp ⟨h.1, h.2.selection⟩, ?_⟩
  rintro ⟨hl, h⟩
  exact ⟨StronglyChoquetSpace.of_scattered_quotient h,
    strategicallyRothberger_of_scattered_quotient h⟩

/-- Countably metacompact scattered Lindelöf spaces are strategically Rothberger. -/
theorem CoverGames.strategicallyRothberger_of_scattered [CountablyMetacompactSpace X]
    [LindelofSpace X] [h : ScatteredSpace X] : Wins .point .one .history X :=
  strategicallyRothberger_of_scattered_quotient (scattered_separationQuotient_iff.mpr h)

/-- On a countably metacompact, strongly Choquet R₁ space, Rothberger gives a strategy. -/
theorem CoverGames.strategicallyRothberger_of_choquet [R1Space X]
    [CountablyMetacompactSpace X] [StronglyChoquetSpace X]
    (hw : Wins .point .one .sequence X) : Wins .point .one .history X :=
  (choquet_strategicallyRothberger_iff.mpr (choquet_rothberger_iff.mp ⟨inferInstance, hw⟩)).2

/-- The structural criterion in regular Hausdorff spaces. -/
theorem choquet_rothberger_iff_of_regular [RegularSpace X] [T2Space X] :
    StronglyChoquetSpace X ∧ Wins .point .one .sequence X ↔ LindelofSpace X ∧ ScatteredSpace X := by
  rw [← scattered_separationQuotient_iff]
  constructor
  · intro h
    have := menger_lindelof h.2.finite
    have := paracompactSpace_of_regularSpace_of_lindelofSpace (X := X)
    exact choquet_rothberger_iff.mp h
  · rintro ⟨hl, h⟩
    have := paracompactSpace_of_regularSpace_of_lindelofSpace (X := X)
    exact choquet_rothberger_iff.mpr ⟨hl, h⟩

/-- The game criterion in regular Hausdorff spaces. -/
theorem choquet_strategicallyRothberger_iff_of_regular [RegularSpace X] [T2Space X] :
    StronglyChoquetSpace X ∧ Wins .point .one .history X ↔ LindelofSpace X ∧ ScatteredSpace X := by
  refine ⟨fun h ↦ choquet_rothberger_iff_of_regular.mp ⟨h.1, h.2.selection⟩, ?_⟩
  rintro ⟨hl, h⟩
  have := paracompactSpace_of_regularSpace_of_lindelofSpace (X := X)
  exact choquet_strategicallyRothberger_iff.mpr ⟨hl, scattered_separationQuotient_iff.mpr h⟩

/-- Induction on closed subsets in a countably metacompact Lindelöf space.
In the induction step one may choose a nonempty relatively open piece of any
nonempty closed set, and handle every closed set meeting it only in that piece. -/
theorem closed_piece_induction [CountablyMetacompactSpace X] [LindelofSpace X]
    (Q : Set X → Prop) (he : Q ∅)
    (hσ : ∀ F : Set X, IsClosed F → ∀ D : ℕ → Set X, (∀ i, IsClosed (D i)) →
      (∀ i, Q (D i)) → F ⊆ ⋃ i, D i → Q F)
    (step : ∀ A : Set X, IsClosed A → A.Nonempty →
      ∃ W : Set X, IsOpen W ∧ (W ∩ A).Nonempty ∧
      ∀ F : Set X, IsClosed F → F ∩ A ⊆ W → (∀ C ⊆ F \ A, IsClosed C → Q C) → Q F) :
    Q univ := by
  classical
  let good (U : Set X) := IsOpen U ∧ ∀ F ⊆ U, IsClosed F → Q F
  have hchain (C : Set (Set X)) (hc : ∀ U ∈ C, good U) (hch : IsChain (· ⊆ ·) C) :
      good (⋃₀ C) := by
    refine ⟨isOpen_sUnion fun U hu ↦ (hc U hu).1, fun F hf hclosed ↦ ?_⟩
    rcases F.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact he
    obtain ⟨U, hu, -⟩ := mem_sUnion.mp (hf hx)
    have : Nonempty C := ⟨⟨U, hu⟩⟩
    obtain ⟨f, hcov⟩ := hclosed.isLindelof.indexed_countable_subcover (fun u : C ↦ u.val)
      (fun u ↦ (hc _ u.property).1) (by simpa only [sUnion_eq_iUnion] using hf)
    let E (n : ℕ) := F \ ⋃ i ≤ n, (f i).val
    have hsub (n : ℕ) : ∃ U ∈ C, (⋃ i ≤ n, (f i).val) ⊆ U := by
      induction n with
      | zero => exact ⟨_, (f 0).property, by simp⟩
      | succ n ih =>
        obtain ⟨U, hu, hs⟩ := ih
        obtain ⟨V, hv, h₁, h₂⟩ := hch.directedOn U hu _ (f (n + 1)).property
        refine ⟨V, hv, iUnion₂_subset fun i hi ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp (Nat.lt_succ_of_le hi) with hlt | rfl
        · exact fun _ hy ↦ h₁ (hs (mem_iUnion₂.mpr ⟨i, Nat.le_of_lt_succ hlt, hy⟩))
        exact h₂
    have hem : ⋂ n, E n = ∅ := by
      refine eq_empty_iff_forall_notMem.mpr fun y hy ↦ ?_
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov (mem_iInter.mp hy 0).1)
      exact (mem_iInter.mp hy n).2 (mem_iUnion₂.mpr ⟨n, le_rfl, hn⟩)
    obtain ⟨G, ho, hEG, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace E
      (fun n ↦ hclosed.sdiff (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
        (hc _ (f i).property).1)) (fun _ _ h ↦ sdiff_subset_sdiff_right
        (iUnion₂_mono' fun i hi ↦ ⟨i, hi.trans h, Subset.rfl⟩)) hem
    refine hσ _ hclosed (fun n ↦ F \ G n) (fun n ↦ hclosed.sdiff (ho n)) (fun n ↦ ?_) ?_
    · obtain ⟨U, hu, hs⟩ := hsub n
      exact (hc _ hu).2 _ (fun y hy ↦ hs (by_contra fun hn ↦ hy.2 (hEG n ⟨hy.1, hn⟩)))
        (hclosed.sdiff (ho n))
    intro y hy
    by_contra hn
    have hm : y ∈ ⋂ n, G n := mem_iInter.mpr fun n ↦
      by_contra fun h ↦ hn (mem_iUnion.mpr ⟨n, hy, h⟩)
    exact (hG ▸ hm : y ∈ (∅ : Set X))
  obtain ⟨U, hu⟩ := zorn_subset {U | good U} fun C hc hch ↦
    ⟨⋃₀ C, hchain C (fun _ h ↦ hc h) hch, fun _ h ↦ subset_sUnion_of_mem h⟩
  have hg : good U := hu.prop
  suffices heq : U = univ from hg.2 _ heq.ge isClosed_univ
  by_contra hne
  obtain ⟨W, hw, ⟨x, hx, hnx⟩, hh⟩ := step _ hg.1.isClosed_compl (nonempty_compl.mpr hne)
  have hmore : good (U ∪ W) := by
    refine ⟨hg.1.union hw, fun F hf hc ↦ hh F hc ?_ ?_⟩
    · exact fun _ hy ↦ (hf hy.1).resolve_left hy.2
    exact fun C hC hcl ↦ hg.2 C (fun _ hy ↦ not_not.mp (hC hy).2) hcl
  exact hnx (hu.2 hmore subset_union_left (Or.inr hx))

/-- Scattering by Gδ sets gives a countable subcover in a Lindelöf countably
metacompact space. -/
theorem ScatteredBy.countable_cover [CountablyMetacompactSpace X] [LindelofSpace X]
    {P : Set X → Prop} (h : ScatteredBy P) (hg : ∀ K, P K → IsGδ K) :
    ∃ D : Set (Set X), (∀ K ∈ D, P K) ∧ D.Countable ∧ ⋃₀ D = univ := by
  classical
  let Q (F : Set X) := ∃ D : Set (Set X), (∀ K ∈ D, P K) ∧ D.Countable ∧ F ⊆ ⋃₀ D
  have hu (D : ℕ → Set X) (hd : ∀ n, Q (D n)) : Q (⋃ n, D n) := by
    choose E he hc hs using hd
    refine ⟨⋃ n, E n, forall_mem_iUnion.mpr he, countable_iUnion hc, ?_⟩
    exact iUnion_subset fun n ↦ (hs n).trans (sUnion_mono (subset_iUnion E n))
  have hall : Q univ := by
    refine closed_piece_induction Q ⟨∅, by simp, countable_empty, empty_subset _⟩
      (fun F _ D _ hd hs ↦ ?_) (fun A hc hn ↦ ?_)
    · obtain ⟨E, he, hce, hsub⟩ := hu D hd
      exact ⟨E, he, hce, hs.trans hsub⟩
    obtain ⟨W, hw, hwA, K, hk, hs⟩ := h _ hc hn
    obtain ⟨V, ho, hv⟩ := (hg K hk).eq_iInter_nat
    refine ⟨W, hw, hwA, fun F hf ha ih ↦ ?_⟩
    obtain ⟨E, he, hce, hsub⟩ := hu (fun n ↦ F \ V n) fun n ↦
      ih _ (fun _ hy ↦ ⟨hy.1, fun hya ↦ hy.2 (iInter_subset V n
        (hv ▸ hs ⟨ha ⟨hy.1, hya⟩, hya⟩))⟩) (hf.sdiff (ho n))
    refine ⟨insert K E, forall_mem_insert.mpr ⟨hk, he⟩, hce.insert K, ?_⟩
    rw [sUnion_insert]
    intro y hy
    refine or_iff_not_imp_left.mpr fun hny ↦ hsub ?_
    rw [hv, mem_iInter, not_forall] at hny
    obtain ⟨n, hn⟩ := hny
    exact mem_iUnion.mpr ⟨n, hy, hn⟩
  obtain ⟨D, hd, hc, hs⟩ := hall
  exact ⟨D, hd, hc, univ_subset_iff.mp hs⟩

/-- Every family of Gδ sets covering each compact set by finitely many members
has a countable subcover. -/
@[expose] def Alster (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ G : Set (Set X), (∀ U ∈ G, IsGδ U) →
    (∀ K : Set X, IsCompact K → ∃ D : Finset (Set X), (∀ U ∈ D, U ∈ G) ∧ K ⊆ ⋃ U ∈ D, U) →
    ∃ H ⊆ G, H.Countable ∧ ⋃₀ H = univ

/-- Every countably metacompact Lindelöf C-scattered space is Alster. -/
theorem CScattered.alster [CountablyMetacompactSpace X] [LindelofSpace X]
    (h : CScattered X) : Alster X := by
  classical
  intro G hg hc
  let P (L : Set X) := ∃ D : Set (Set X), D ⊆ G ∧ D.Finite ∧ L = ⋃₀ D
  have hp : ScatteredBy P := by
    intro A ha hn
    obtain ⟨x, hx, W, hw, hy, hk⟩ := h _ ha hn
    obtain ⟨D, hd, hs⟩ := hc _ hk
    refine ⟨W, hw, ⟨x, hy, hx⟩, ⋃₀ (D : Set (Set X)), ⟨_, fun U hu ↦ hd U hu,
      D.finite_toSet, rfl⟩, (inter_comm W A).subset.trans (subset_closure.trans ?_)⟩
    simpa only [sUnion_eq_biUnion, Finset.mem_coe] using hs
  obtain ⟨E, he, hce, hE⟩ := hp.countable_cover (by
    rintro _ ⟨D, hd, hf, rfl⟩
    exact IsGδ.sUnion hf fun U hu ↦ hg _ (hd hu))
  choose! D hd hf hs using he
  refine ⟨⋃ K ∈ E, D K, iUnion₂_subset hd, hce.biUnion fun K hk ↦ (hf K hk).countable, ?_⟩
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨K, hk, hx⟩ := mem_sUnion.mp (hE.ge (mem_univ x))
  exact sUnion_mono (subset_iUnion₂_of_subset K hk Subset.rfl) ((hs K hk).le hx)

/-- Every regular strong Choquet Menger space is Alster. -/
theorem StronglyChoquetSpace.alster_of_menger [RegularSpace X] [StronglyChoquetSpace X]
    (hw : Wins .point .fin .sequence X) : Alster X := by
  obtain ⟨hl, h⟩ := choquet_menger_iff.mp ⟨inferInstance, hw⟩
  have := paracompactSpace_of_regularSpace_of_lindelofSpace (X := X)
  exact h.alster

/-- A countable compact cover follows when all compact subsets are Gδ. -/
theorem CScattered.sigmaCompact [CountablyMetacompactSpace X] [LindelofSpace X]
    (h : CScattered X) (hg : ∀ K : Set X, IsCompact K → IsGδ K) :
    SigmaCompactSpace X := by
  have hp : ScatteredBy (IsCompact (X := X)) := by
    intro A ha hn
    obtain ⟨x, hx, W, hw, hy, hk⟩ := h _ ha hn
    exact ⟨W, hw, ⟨x, hy, hx⟩, _, hk, (inter_comm W A).subset.trans subset_closure⟩
  obtain ⟨D, hd, hc, hs⟩ := hp.countable_cover hg
  exact isSigmaCompact_univ_iff.mp (hs ▸ isSigmaCompact_sUnion_of_isCompact hc hd)

/-- Under countable metacompactness, a scattered Lindelöf space with Gδ points is countable. -/
theorem ScatteredSpace.countable_of_gdelta_points [CountablyMetacompactSpace X]
    [LindelofSpace X] [h : ScatteredSpace X] (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    Countable X := by
  have hp : ScatteredBy (fun K : Set X ↦ ∃ x, K = {x}) := by
    intro A _ ha
    obtain ⟨x, hx, V, hv, hs⟩ := scatteredSpace_iff_exists_isolated.mp h A ha
    exact ⟨interior V, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hv, hx⟩,
      {x}, ⟨x, rfl⟩, fun _ hy ↦ hs ⟨interior_subset hy.1, hy.2⟩⟩
  obtain ⟨D, hd, hc, hs⟩ := hp.countable_cover (by rintro _ ⟨x, rfl⟩; exact hg x)
  refine countable_univ_iff.mp (hs ▸ hc.sUnion ?_)
  intro K hk
  obtain ⟨x, rfl⟩ := hd K hk
  exact countable_singleton x

variable {A : Type*} [Uncountable A]

/-- The T₁ axiom cannot replace R₁ in the Rothberger criterion, even on compact spaces. -/
theorem CofiniteTopology.choquet_games :
    let Y := _root_.CofiniteTopology A
    T1Space Y ∧ CompactSpace Y ∧ CountablyMetacompactSpace Y ∧
      StronglyChoquetSpace Y ∧ Wins .point .one .history Y ∧ ¬ScatteredSpace Y := by
  have : Uncountable (_root_.CofiniteTopology A) :=
    (_root_.CofiniteTopology.of (X := A)).injective.uncountable
  refine ⟨inferInstance, inferInstance, inferInstance, StronglyChoquetSpace.small_complements
    (fun _ hu hn ↦ (_root_.CofiniteTopology.isOpen_iff.mp hu hn).countable),
    cofinite_space, fun h ↦ ?_⟩
  obtain ⟨x, _, U, hu, hs⟩ := scatteredSpace_iff_exists_isolated.mp h _ univ_nonempty
  have hfin := _root_.CofiniteTopology.isOpen_iff.mp isOpen_interior
    ⟨x, mem_interior_iff_mem_nhds.mpr hu⟩
  apply not_countable_univ (α := _root_.CofiniteTopology A)
  refine ((countable_singleton x).union hfin.countable).mono fun y _ ↦ ?_
  by_cases hy : y ∈ interior U
  · exact Or.inl (hs ⟨interior_subset hy, mem_univ y⟩)
  · exact Or.inr hy

/-- T₁ alone does not give C-scattering even with both winning strategies. -/
theorem CocountableTopology.choquet_games :
    let Y := CocountableTopology A
    T1Space Y ∧ StronglyChoquetSpace Y ∧ Wins .point .one .history Y ∧
      Wins .point .fin .sequence Y ∧ ¬CScattered Y := by
  have := uncountable (X := A)
  refine ⟨inferInstance, StronglyChoquetSpace.cocountable, cocountable,
    cocountable.selection.finite, fun h ↦ ?_⟩
  obtain ⟨x, _, U, hu, hx, hk⟩ := h _ isClosed_univ univ_nonempty
  rw [univ_inter] at hk
  have hc := ((isCompact_iff_finite.mp hk).subset subset_closure).countable
  apply not_countable_univ (α := CocountableTopology A)
  simpa using hc.union (isOpen_iff.mp hu ⟨x, hx⟩)

end TopologyByExample
