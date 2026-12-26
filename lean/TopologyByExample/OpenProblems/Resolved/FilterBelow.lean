/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Theorems.EulerCorrection
import all TopologyByExample.Theorems.HighLeverageImplications
import all TopologyByExample.Theorems.DispersionHomotopy
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Spaces.CWCircleBase
import TopologyByExample.Theorems.ArtinianUnitEuler
import TopologyByExample.Theorems.ProjectionNegative
import TopologyByExample.Theorems.SparseTwin029

/-!
# Extremally disconnected spaces with a prescribed path component

Let `Y` and `P` be spaces and let `F` be a filter on `P`. In the space `Below Y P F` the set `P` is
open and has its own topology, and the neighbourhoods of a point of `Y` consist of a neighbourhood
in `Y` and a member of `F`. If no sequence in `P` converges to `F`, a path that meets `Y` stays in
`Y`, so `Y` is a path component if it is path connected.

* If `P` is the set of natural numbers and `F` is a free ultrafilter, the space is extremally
  disconnected, and it is sober if `Y` is Hausdorff. We take for `Y` the circle.
* If `P` is an uncountable regular well-ordered set with its upper sets, the space is extremally
  disconnected and `P` is contractible. We take for `Y` the figure eight, and
  then the sum of two copies of the resulting space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FilterBelow

/-- The disjoint union of `Y` and `P`, with the filter `F` below each point of `Y`. -/
@[expose] def Below (Y P : Type) (_ : Filter P) : Type := Y ⊕ P

variable {Y P : Type} {F : Filter P}

/-- A point of `Y`. -/
@[expose] def up (y : Y) : Below Y P F := Sum.inl y

/-- A point of `P`. -/
@[expose] def low (p : P) : Below Y P F := Sum.inr p

variable [TopologicalSpace Y] [TopologicalSpace P]

instance : TopologicalSpace (Below Y P F) where
  IsOpen U := IsOpen (up ⁻¹' U : Set Y) ∧ IsOpen (low ⁻¹' U : Set P) ∧
    ((up ⁻¹' U : Set Y).Nonempty → (low ⁻¹' U : Set P) ∈ F)
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ ↦ univ_mem⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, hU.2.1.inter hV.2.1, fun ⟨y, hy⟩ ↦
    inter_mem (hU.2.2 ⟨y, hy.1⟩) (hV.2.2 ⟨y, hy.2⟩)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, fun ⟨y, U, hU, hy⟩ ↦
      mem_of_superset ((hS U hU).2.2 ⟨y, hy⟩) fun p hp ↦ ⟨U, hU, hp⟩⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).2.1

private theorem isOpen_iff {U : Set (Below Y P F)} : IsOpen U ↔
    IsOpen (up ⁻¹' U : Set Y) ∧ IsOpen (low ⁻¹' U : Set P) ∧
      ((up ⁻¹' U : Set Y).Nonempty → (low ⁻¹' U : Set P) ∈ F) := Iff.rfl

omit [TopologicalSpace Y] [TopologicalSpace P] in
private theorem cases' (x : Below Y P F) : (∃ y, x = up y) ∨ ∃ p, x = low p := by
  rcases x with y | p
  · exact Or.inl ⟨y, rfl⟩
  · exact Or.inr ⟨p, rfl⟩

omit [TopologicalSpace Y] [TopologicalSpace P] in
private theorem up_ne_low (y : Y) (p : P) : (up y : Below Y P F) ≠ low p := Sum.inl_ne_inr

omit [TopologicalSpace Y] [TopologicalSpace P] in
private theorem up_inj {y z : Y} (h : (up y : Below Y P F) = up z) : y = z := Sum.inl.inj h

omit [TopologicalSpace Y] [TopologicalSpace P] in
private theorem low_inj {y z : P} (h : (low y : Below Y P F) = low z) : y = z := Sum.inr.inj h

/-- An open set of `Y` together with an open member of `F`. -/
private def nhd (F : Filter P) (V : Set Y) (A : Set P) : Set (Below Y P F) := up '' V ∪ low '' A

omit [TopologicalSpace Y] [TopologicalSpace P] in
private theorem up_nhd (V : Set Y) (A : Set P) : up ⁻¹' nhd F V A = V := by
  ext y
  refine ⟨?_, fun h ↦ Or.inl ⟨y, h, rfl⟩⟩
  rintro (⟨z, hz, h⟩ | ⟨p, -, h⟩)
  · exact up_inj h ▸ hz
  · exact (up_ne_low _ _ h.symm).elim

omit [TopologicalSpace Y] [TopologicalSpace P] in
private theorem low_nhd (V : Set Y) (A : Set P) : low ⁻¹' nhd F V A = A := by
  ext y
  refine ⟨?_, fun h ↦ Or.inr ⟨y, h, rfl⟩⟩
  rintro (⟨p, -, h⟩ | ⟨z, hz, h⟩)
  · exact (up_ne_low _ _ h).elim
  · exact low_inj h ▸ hz

private theorem isOpen_nhd {V : Set Y} {A : Set P} (hV : IsOpen V) (hA : IsOpen A)
    (h : V.Nonempty → A ∈ F) : IsOpen (nhd F V A) := by
  rw [isOpen_iff, up_nhd, low_nhd]
  exact ⟨hV, hA, h⟩

private theorem isEmbedding_up : IsEmbedding (up : Y → Below Y P F) := by
  refine ⟨isInducing_iff_nhds.2 fun y ↦ le_antisymm ?_ ?_, fun _ _ h ↦ up_inj h⟩
  · exact (continuous_def.2 fun U hU ↦ (isOpen_iff.1 hU).1).continuousAt.tendsto.le_comap
  · intro V hV
    obtain ⟨W, hWV, hW, hy⟩ := mem_nhds_iff.1 hV
    refine ⟨nhd F W univ, (isOpen_nhd hW isOpen_univ fun _ ↦ univ_mem).mem_nhds
      (Or.inl ⟨y, hy, rfl⟩), ?_⟩
    rw [up_nhd]
    exact hWV

private theorem isOpenEmbedding_low : IsOpenEmbedding (low : P → Below Y P F) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.2 fun U hU ↦ (isOpen_iff.1 hU).2.1)
    (fun _ _ h ↦ low_inj h) fun A hA ↦ ?_
  convert isOpen_nhd (F := F) (V := (∅ : Set Y)) isOpen_empty hA fun h ↦ (not_nonempty_empty h).elim
  rw [nhd, image_empty, empty_union]

/-- No sequence of points of `P` converges to the filter `F`. -/
@[expose] def NoLimit (F : Filter P) : Prop :=
  ∀ p : ℕ → P, ∃ A ∈ F, IsOpen A ∧ ∃ᶠ n in atTop, p n ∉ A

/-- A path that meets `Y` stays in `Y`. -/
private theorem joined_up (hF : NoLimit F) {y : Y} {x : Below Y P F} (h : Joined (up y) x) :
    x ∈ range (up : Y → Below Y P F) := by
  obtain ⟨γ⟩ := h
  have ho : IsOpen (γ ⁻¹' range low) := isOpenEmbedding_low.isOpen_range.preimage γ.continuous
  have hc : IsClosed (γ ⁻¹' range low) := by
    refine IsSeqClosed.isClosed fun u t hu ht ↦ ?_
    choose p hp using hu
    rcases cases' (γ t) with ⟨z, hz⟩ | ⟨q, hq⟩
    · obtain ⟨A, hAF, hA, hf⟩ := hF p
      have hn := (isOpen_nhd (F := F) (isOpen_univ (X := Y)) hA fun _ ↦ hAF).mem_nhds
        (show γ t ∈ _ from hz ▸ Or.inl ⟨z, mem_univ _, rfl⟩)
      have hev := ((γ.continuous.tendsto t).comp ht).eventually hn
      obtain ⟨n, hnA, hn⟩ := (hf.and_eventually hev).exists
      refine (hnA ?_).elim
      have : low (p n) ∈ nhd F (univ : Set Y) A := by
        rw [hp n]
        exact hn
      rw [← low_nhd (F := F) (univ : Set Y) A]
      exact this
    · exact ⟨q, hq.symm⟩
  rcases isClopen_iff.1 ⟨hc, ho⟩ with h | h
  · rcases cases' x with ⟨z, rfl⟩ | ⟨p, rfl⟩
    · exact mem_range_self z
    · exact (h.subset (show (1 : unitInterval) ∈ _ from ⟨p, γ.target.symm⟩)).elim
  · obtain ⟨p, hp⟩ := h.symm.subset (mem_univ (0 : unitInterval))
    exact (up_ne_low y p (γ.source.symm.trans hp.symm)).elim

private theorem component [PathConnectedSpace Y] (hF : NoLimit F) (y : Y) :
    pathComponent (up y : Below Y P F) = range up := by
  refine Subset.antisymm (fun x hx ↦ joined_up hF hx) ?_
  rintro _ ⟨z, rfl⟩
  exact (PathConnectedSpace.joined y z).map isEmbedding_up.continuous

private noncomputable def equivComponent [PathConnectedSpace Y] (hF : NoLimit F) (y : Y) :
    Y ≃ₜ pathComponent (up y : Below Y P F) :=
  isEmbedding_up.toHomeomorph.trans (.setCongr (component hF y).symm)

omit [TopologicalSpace Y] [TopologicalSpace P] in
private theorem compl_range_up : (range (up : Y → Below Y P F))ᶜ = range low := by
  ext x
  constructor
  · intro h
    rcases cases' x with ⟨y, rfl⟩ | ⟨p, rfl⟩
    · exact (h (mem_range_self y)).elim
    · exact mem_range_self p
  · rintro ⟨p, rfl⟩ ⟨y, hy⟩
    exact up_ne_low y p hy

private noncomputable def equivCompl [PathConnectedSpace Y] (hF : NoLimit F) (y : Y) :
    P ≃ₜ ((pathComponent (up y : Below Y P F))ᶜ : Set (Below Y P F)) :=
  isOpenEmbedding_low.isEmbedding.toHomeomorph.trans
    (.setCongr (by rw [component hF y, compl_range_up]))

/-- The homology of the disjoint sum of `Y` and `P`. -/
private noncomputable def homology [PathConnectedSpace Y] (hF : NoLimit F) (y : Y) (R : Type)
    [CommRing R] (n : ℕ) :
    SingularHomology R (Y ⊕ P) n ≃ₗ[R] SingularHomology R (Below Y P F) n :=
  (Homeomorph.singularHomologyEquiv R
    (Homeomorph.sumCongr (equivComponent hF y) (equivCompl hF y)) n).trans
    (BiconnectedSpace.sumIso (up y) R n).toLinearEquiv

/-! ### A free ultrafilter -/

private theorem noLimit_ultrafilter : NoLimit (hyperfilter ℕ : Filter ℕ) := by
  intro p
  by_contra! h
  have hev : ∀ A ∈ (hyperfilter ℕ : Filter ℕ), ∀ᶠ n in atTop, p n ∈ A := fun A hA ↦ by
    have := h A hA (isOpen_discrete A)
    simpa only [not_frequently, not_not] using this
  have ht : Tendsto p atTop cofinite := fun A hA ↦ hev A (hyperfilter_le_cofinite hA)
  rw [Nat.cofinite_eq_atTop] at ht
  obtain ⟨φ, hφ, hpφ⟩ := strictMono_subseq_of_tendsto_atTop ht
  rcases Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) (range fun k ↦ p (φ (2 * k))) with hB | hB
  · obtain ⟨N, hN⟩ := eventually_atTop.1 (hev _ hB)
    obtain ⟨j, hj⟩ := hN (φ (2 * N + 1)) (le_trans (by omega) (hφ.le_apply))
    have := hpφ.injective hj
    omega
  · obtain ⟨N, hN⟩ := eventually_atTop.1 (hev _ hB)
    exact hN (φ (2 * N)) (le_trans (by omega) (hφ.le_apply)) ⟨N, rfl⟩

private abbrev Ultra (Y : Type) : Type := Below Y ℕ (hyperfilter ℕ : Filter ℕ)

private theorem isClosed_low (S : Set ℕ) (hS : S ∉ (hyperfilter ℕ : Filter ℕ)) :
    IsClosed (low '' S : Set (Ultra Y)) := by
  refine ⟨isOpen_iff.2 ⟨?_, isOpen_discrete _, fun _ ↦ ?_⟩⟩
  · convert isOpen_univ
    exact eq_univ_of_forall fun y ⟨p, _, h⟩ ↦ up_ne_low y p h.symm
  · rw [preimage_compl, preimage_image_eq _ fun _ _ h ↦ low_inj h]
    exact Ultrafilter.compl_mem_iff_notMem.2 hS

private instance : ExtremallyDisconnected (Ultra Y) where
  open_closure U hU := by
    by_cases h : (low ⁻¹' U : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ)
    · refine isOpen_iff.2 ⟨?_, isOpen_discrete _, fun _ ↦
        mem_of_superset h (preimage_mono subset_closure)⟩
      convert isOpen_univ
      refine eq_univ_of_forall fun y ↦ mem_closure_iff.2 fun V hV hy ↦ ?_
      obtain ⟨n, hn⟩ := (hyperfilter ℕ).nonempty_of_mem
        (inter_mem h ((isOpen_iff.1 hV).2.2 ⟨y, hy⟩))
      exact ⟨low n, hn.2, hn.1⟩
    · have : U = low '' (low ⁻¹' U : Set ℕ) := by
        refine Subset.antisymm (fun x hx ↦ ?_) (image_preimage_subset _ _)
        rcases cases' x with ⟨y, rfl⟩ | ⟨p, rfl⟩
        · exact (h ((isOpen_iff.1 hU).2.2 ⟨y, hx⟩)).elim
        · exact ⟨p, hx, rfl⟩
      rw [this, (isClosed_low _ h).closure_eq, ← this]
      exact hU

private theorem isClosed_low_singleton (n : ℕ) : IsClosed ({low n} : Set (Ultra Y)) := by
  rw [← image_singleton]
  exact isClosed_low _ fun h ↦ notMem_hyperfilter_of_finite (finite_singleton n) h

private theorem isClosed_up [T1Space Y] (y : Y) : IsClosed ({up y} : Set (Ultra Y)) := by
  refine ⟨isOpen_iff.2 ⟨?_, isOpen_discrete _, fun _ ↦ mem_of_superset univ_mem fun n _ h ↦
    up_ne_low y n h.symm⟩⟩
  convert isOpen_compl_singleton (x := y) using 1
  ext z
  exact not_congr ⟨fun h ↦ up_inj h, fun h ↦ congrArg up h⟩

private instance [T1Space Y] : T1Space (Ultra Y) where
  t1 x := by
    rcases cases' x with ⟨y, rfl⟩ | ⟨p, rfl⟩
    · exact isClosed_up y
    · exact isClosed_low_singleton p

private instance [T2Space Y] : QuasiSober (Ultra Y) where
  sober {S} hS hc := by
    suffices ∃ x, S = {x} by
      obtain ⟨x, rfl⟩ := this
      exact ⟨x, hc.closure_eq⟩
    obtain ⟨x, hx⟩ := hS.nonempty
    refine ⟨x, eq_singleton_iff_unique_mem.2 ⟨hx, fun z hz ↦ ?_⟩⟩
    by_contra hne
    have low_case (n : ℕ) (w : Ultra Y) (hw : w ∈ S) (hn : low n ∈ S) (hne : w ≠ low n) :
        False := by
      obtain ⟨v, -, hv, hv'⟩ := hS.isPreirreducible {low n}ᶜ (low '' {n})
        (isClosed_low_singleton n).isOpen_compl
        (isOpenEmbedding_low.isOpenMap _ (isOpen_discrete _)) ⟨w, hw, hne⟩
        ⟨low n, hn, n, rfl, rfl⟩
      obtain ⟨m, rfl, rfl⟩ := hv'
      exact hv rfl
    rcases cases' x with ⟨y, rfl⟩ | ⟨p, rfl⟩
    · rcases cases' z with ⟨y', rfl⟩ | ⟨p, rfl⟩
      · obtain ⟨V, W, hV, hW, hyV, hyW, hd⟩ := t2_separation
          (show y ≠ y' from fun h ↦ hne (congrArg up h.symm))
        obtain ⟨v, hvS, hv, hv'⟩ := hS.isPreirreducible
          (nhd (hyperfilter ℕ : Filter ℕ) V univ) (nhd (hyperfilter ℕ : Filter ℕ) W univ)
          (isOpen_nhd hV isOpen_univ fun _ ↦ univ_mem) (isOpen_nhd hW isOpen_univ fun _ ↦ univ_mem)
          ⟨up y, hx, Or.inl ⟨y, hyV, rfl⟩⟩ ⟨up y', hz, Or.inl ⟨y', hyW, rfl⟩⟩
        rcases cases' v with ⟨u, rfl⟩ | ⟨n, rfl⟩
        · have h₁ : u ∈ V := (up_nhd (F := (hyperfilter ℕ : Filter ℕ)) V univ).subset hv
          have h₂ : u ∈ W := (up_nhd (F := (hyperfilter ℕ : Filter ℕ)) W univ).subset hv'
          exact disjoint_left.1 hd h₁ h₂
        · exact low_case n _ hx hvS (up_ne_low y n)
      · exact low_case p _ hx hz (up_ne_low y p)
    · exact low_case p z hz hx hne

private theorem ultra_homology : ¬TrivialFirstHomologySpace (Ultra Circle) := by
  intro h
  have h₁ := h.out
  refine CWManifolds.circle_not_trivialFirstHomology
    (CWComplexes.sum_trivialFirstHomology_iff (Y := ℕ).1 ⟨?_⟩).1
  exact (homology noLimit_ultrafilter (1 : Circle) ℤ 1).toEquiv.subsingleton

private theorem ultra_group : ¬FiniteFundamentalGroupSpace (Ultra Circle) := by
  intro h
  refine CWManifolds.circle_not_finiteFundamentalGroup ⟨fun y ↦ ?_⟩
  have h₁ := h.out (up y)
  have h₂ : Finite (FundamentalGroup (pathComponent (up y : Ultra Circle))
      ⟨up y, mem_pathComponent_self _⟩) :=
    Finite.of_equiv _ (HighLeverage.fundamentalGroupPathComponentEquiv (up y)).symm.toEquiv
  exact @Finite.of_equiv _ _ h₂
    (Homeomorph.fundamentalGroupMulEquiv (equivComponent noLimit_ultrafilter y) y).toEquiv.symm

/-! ### An uncountable chain -/

private theorem exists_order : ∃ (W : Type) (_ : LinearOrder W) (_ : WellFoundedLT W),
    Uncountable W ∧ ∀ w : W, (Iio w).Countable := by
  obtain ⟨S, hS⟩ : ∃ S : Set ℝ, Cardinal.mk S = Cardinal.aleph 1 :=
    Cardinal.le_mk_iff_exists_set.mp (Cardinal.mk_real ▸ Cardinal.aleph_one_le_continuum)
  obtain ⟨o, w, hord⟩ := Cardinal.exists_ord_eq_type_lt S
  refine ⟨S, o, w, ?_, fun s ↦ ?_⟩
  · rw [← Cardinal.aleph0_lt_mk_iff, hS]
    exact Cardinal.aleph0_lt_aleph_one
  · have := Cardinal.mk_Iio_lt s hord
    rw [hS] at this
    exact Cardinal.mk_le_aleph0_iff.mp (Cardinal.lt_aleph_one_iff.mp this)

section Chain

variable {W : Type} [LinearOrder W]

/-- The final segments of the chain, as a filter for its topology of upper sets. -/
private def tails (W : Type) [LinearOrder W] : Filter (Topology.WithUpperSet W) :=
  map Topology.WithUpperSet.toUpperSet atTop

private theorem noLimit_tails [Uncountable W] (hW : ∀ w : W, (Iio w).Countable) :
    NoLimit (tails W) := by
  intro p
  have hc : (⋃ n, Iic (Topology.WithUpperSet.ofUpperSet (p n))).Countable :=
    countable_iUnion fun n ↦ by
      rw [← insert_Iio]
      exact (hW _).insert _
  obtain ⟨a, ha⟩ : ∃ a, a ∉ ⋃ n, Iic (Topology.WithUpperSet.ofUpperSet (p n)) := by
    by_contra! h
    exact not_countable_univ (hc.mono fun a _ ↦ h a)
  refine ⟨Topology.WithUpperSet.ofUpperSet ⁻¹' Ici a, Ici_mem_atTop a, ?_,
    Frequently.of_forall fun n hn ↦ ha (mem_iUnion.2 ⟨n, hn⟩)⟩
  exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2 fun x y hxy hx ↦ le_trans hx hxy

private theorem mem_tails {U : Set (Below Y (Topology.WithUpperSet W) (tails W))}
    (hU : IsOpen U) (hne : U.Nonempty) :
    (low ⁻¹' U : Set (Topology.WithUpperSet W)) ∈ tails W := by
  obtain ⟨x, hx⟩ := hne
  rcases cases' x with ⟨y, rfl⟩ | ⟨p, rfl⟩
  · exact (isOpen_iff.1 hU).2.2 ⟨y, hx⟩
  · exact mem_of_superset (Ici_mem_atTop (Topology.WithUpperSet.ofUpperSet p)) fun q hq ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.1 (isOpen_iff.1 hU).2.1 hq hx

private theorem irreducible [Nonempty W] :
    PreirreducibleSpace (Below Y (Topology.WithUpperSet W) (tails W)) where
  isPreirreducible_univ U V hU hV := by
    rintro ⟨x, -, hx⟩ ⟨y, -, hy⟩
    have : (tails W).NeBot := map_neBot
    obtain ⟨p, hp⟩ := Filter.nonempty_of_mem
      (inter_mem (mem_tails hU ⟨x, hx⟩) (mem_tails hV ⟨y, hy⟩))
    exact ⟨low p, mem_univ _, hp⟩

private theorem focal [Nonempty W] [WellFoundedLT W] :
    HasFocalPoint (Topology.WithUpperSet W) := by
  let : OrderBot W := WellFoundedLT.toOrderBot W
  refine HasFocalPoint.iff_unique_nhds.2 ⟨Topology.WithUpperSet.toUpperSet ⊥, fun U hU ↦ ?_⟩
  obtain ⟨V, hVU, hV, hm⟩ := mem_nhds_iff.1 hU
  refine eq_univ_of_forall fun x ↦ hVU ?_
  exact Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV
    (show Topology.WithUpperSet.toUpperSet ⊥ ≤ x from
      bot_le (a := Topology.WithUpperSet.ofUpperSet x)) hm

end Chain

private theorem sum_ed {X : Type} [TopologicalSpace X] [ExtremallyDisconnected X] :
    ExtremallyDisconnected (X ⊕ X) where
  open_closure U hU := by
    rw [isOpen_sum_iff] at hU ⊢
    rw [isOpenMap_inl.preimage_closure_eq_closure_preimage continuous_inl,
      isOpenMap_inr.preimage_closure_eq_closure_preimage continuous_inr]
    exact ⟨ExtremallyDisconnected.open_closure _ hU.1, ExtremallyDisconnected.open_closure _ hU.2⟩

private theorem euler_one {X : Type} [TopologicalSpace X] [ContractibleSpace X] :
    IndependentProjection.HasEuler X 1 :=
  have := CWComplexes.contractible_acyclic (X := X)
  have := CWComplexes.acyclic_rationallyAcyclic (X := X)
  IndependentProjection.hasEuler_iff_over_rat.mpr CWComplexes.HasEulerOver.of_acyclic

open FrontierMined in
/-- A disconnected extremally disconnected space may have vanishing Euler characteristic. -/
theorem op11423 : RankedTriple0682 := by
  obtain ⟨W, _, _, _, hW⟩ := exists_order
  let X : Type := Below FigureEight (Topology.WithUpperSet W) (tails W)
  have : PreirreducibleSpace X := irreducible
  have := focal (W := W)
  have : ContractibleSpace (Topology.WithUpperSet W) := HasFocalPoint.contractible
  have : PathConnectedSpace FigureEight := inferInstance
  have hX : IndependentProjection.HasEuler X 0 := by
    have h := IndependentProjection.hasEuler_figureEight.sum
      (euler_one (X := Topology.WithUpperSet W))
    rw [neg_add_cancel] at h
    exact h.of_equiv fun n ↦
      (homology (noLimit_tails hW) (Classical.arbitrary FigureEight) ℚ n).symm
  refine ⟨X ⊕ X, inferInstance, fun h ↦ ?_, ?_, sum_ed⟩
  · let x : X := up (Classical.arbitrary FigureEight)
    have := (isClopen_range_inl (X := X) (Y := X)).eq_univ (range_nonempty_iff_nonempty.2 ⟨x⟩)
    obtain ⟨y, hy⟩ := this.symm.subset (mem_univ (Sum.inr x))
    exact Sum.inl_ne_inr hy
  · have h := hX.sum hX
    rw [add_zero] at h
    exact IndependentProjection.hasEuler_zero_iff.1 h

open FrontierMined in
/-- An extremally disconnected quasi-sober space may have nontrivial first homology. -/
theorem op11407 : RankedTriple0635 :=
  ⟨Ultra Circle, inferInstance, inferInstance, inferInstance, ultra_homology⟩

open FrontierMined in
/-- An extremally disconnected sober space may have an infinite fundamental group. -/
theorem op11441 : RankedTriple0744 :=
  ⟨Ultra Circle, inferInstance, inferInstance, ultra_group, {}⟩

end TopologyByExample.OpenProblems.Resolved.FilterBelow
