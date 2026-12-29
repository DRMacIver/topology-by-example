/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch7Track1
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.CompactHausdorffBatch9MeasureFedorchuk
import all TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
import all TopologyByExample.Spaces.CompactHausdorffBatch7Track1
import all TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
import TopologyByExample.Theorems.ProductStages

/-!
# The connected Fedorchuk compactum is not locally connected

Let `X` be compact, let `δ` and `g` be continuous real functions on `X`, and suppose that
where `δ` is positive it determines `g`. If `g` takes two values `u ≠ v` at points where `δ` is
positive and arbitrarily small, then `X` is not locally connected, as for the closed topologist's
sine curve. The connected Fedorchuk compactum has such functions: a coordinate at which a point is
split, and the distance from that point in the earlier coordinates.

A compact space that maps onto a Hausdorff space that is not locally connected is not locally
connected. This settles the products, cones and duplicates formed from that compactum.

## Main results

* `TopologyByExample.not_locallyConnectedSpace_of_oscillation`
* `TopologyByExample.not_locallyConnectedSpace_of_surjective`
* `TopologyByExample.ConnectedFedorchuk.not_locallyConnectedSpace`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

open TopologyByExample.ProductStages

namespace TopologyByExample

open OrdinalCombinatorics

/-- A space is not locally connected if a point `z` of an open set `U` is a limit of points
that lie in relatively clopen subsets of `U` missing `z`. -/
theorem not_locallyConnectedSpace_of_separated {X : Type*} [TopologicalSpace X] {z : X}
    {U : Set X} (hU : IsOpen U) (hz : z ∈ U)
    (h : ∀ N ∈ 𝓝 z, ∃ x ∈ N, x ∈ U ∧ ∃ O P : Set X, IsOpen O ∧ IsOpen P ∧ Disjoint O P ∧
      U ⊆ O ∪ P ∧ x ∈ O ∧ z ∈ P) : ¬ LocallyConnectedSpace X := by
  intro hL
  obtain ⟨V, hVU, hVo, hzV, hVc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hL z U (hU.mem_nhds hz)
  obtain ⟨x, hxV, -, O, P, hO, hP, hd, hUO, hxO, hzP⟩ := h V (hVo.mem_nhds hzV)
  obtain ⟨w, -, hw⟩ := hVc.isPreconnected O P hO hP (hVU.trans hUO) ⟨x, hxV, hxO⟩ ⟨z, hzV, hzP⟩
  exact disjoint_left.1 hd hw.1 hw.2

/-- A compact space with continuous real functions `δ` and `g` is not locally connected if there
are points `x` with `δ x` positive and arbitrarily small and `g x = u`, and inside a fixed open set
that contains all points with `g = u` each of them can be separated from the points where
`δ ≤ 0`. -/
theorem not_locallyConnectedSpace_of_small {X : Type*} [TopologicalSpace X] [CompactSpace X]
    {δ g : X → ℝ} (hδ : Continuous δ) (hg : Continuous g) {u : ℝ}
    (hu : ∀ ε > 0, ∃ x, 0 < δ x ∧ δ x < ε ∧ g x = u) {U : Set X} (hU : IsOpen U)
    (hUu : ∀ x, g x = u → x ∈ U)
    (h : ∀ x, 0 < δ x → g x = u → ∃ O P : Set X, IsOpen O ∧ IsOpen P ∧ Disjoint O P ∧
      U ⊆ O ∪ P ∧ x ∈ O ∧ ∀ z, δ z ≤ 0 → z ∈ P) : ¬ LocallyConnectedSpace X := by
  choose x hx0 hx1 hxu using fun n : ℕ ↦ hu (1 / ((n : ℝ) + 1)) Nat.one_div_pos_of_nat
  obtain ⟨z, hz⟩ : ∃ z, MapClusterPt z atTop x := exists_clusterPt_of_compactSpace (map x atTop)
  have hδz : δ z ≤ 0 := by
    by_contra! h0
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos h0)
    have h1 : ∀ᶠ y in 𝓝 z, δ z / 2 < δ y :=
      hδ.continuousAt.eventually (lt_mem_nhds (half_lt_self h0))
    obtain ⟨n, hn, hNn⟩ := ((hz.frequently h1).and_eventually (eventually_ge_atTop N)).exists
    have h2 : (1 : ℝ) / (n + 1) ≤ 1 / (N + 1) := Nat.one_div_le_one_div hNn
    linarith [hx1 n]
  have hgz : g z = u := by
    by_contra hne
    obtain ⟨n, hn⟩ := (hz.frequently
      ((isOpen_compl_singleton.preimage hg).mem_nhds (show z ∈ g ⁻¹' {u}ᶜ from hne))).exists
    exact hn (hxu n)
  refine not_locallyConnectedSpace_of_separated hU (hUu z hgz) fun N hN ↦ ?_
  obtain ⟨n, hn⟩ := (hz.frequently hN).exists
  obtain ⟨O, P, hO, hP, hd, hUO, hxO, hzP⟩ := h (x n) (hx0 n) (hxu n)
  exact ⟨x n, hn, hUu _ (hxu n), O, P, hO, hP, hd, hUO, hxO, hzP z hδz⟩

/-- A compact space is not locally connected if it has continuous real functions `δ` and `g`
such that `δ` determines `g` where it is positive and `g` takes two different values at points
where `δ` is positive and arbitrarily small. -/
theorem not_locallyConnectedSpace_of_oscillation {X : Type*} [TopologicalSpace X] [CompactSpace X]
    {δ g : X → ℝ} (hδ : Continuous δ) (hg : Continuous g)
    (hfac : ∀ x y, 0 < δ x → δ x = δ y → g x = g y) {u v : ℝ} (huv : u ≠ v)
    (hu : ∀ ε > 0, ∃ x, 0 < δ x ∧ δ x < ε ∧ g x = u)
    (hv : ∀ ε > 0, ∃ x, 0 < δ x ∧ δ x < ε ∧ g x = v) : ¬ LocallyConnectedSpace X := by
  refine not_locallyConnectedSpace_of_small hδ hg hu (U := {y | g y ≠ v})
    (isOpen_ne_fun hg continuous_const) (fun x hx ↦ hx.trans_ne huv) fun x hx0 hxu ↦ ?_
  obtain ⟨y, hy0, hyx, hyv⟩ := hv (δ x) hx0
  refine ⟨{w | δ y < δ w}, {w | δ w < δ y}, isOpen_lt continuous_const hδ,
    isOpen_lt hδ continuous_const, disjoint_left.2 fun w (hw : _ < _) (hw' : _ < _) ↦
      lt_asymm hw hw', fun w hw ↦ ?_, hyx, fun z hz ↦ hz.trans_lt hy0⟩
  rcases lt_trichotomy (δ y) (δ w) with h | h | h
  · exact Or.inl h
  · exact (hw ((hfac y w hy0 h).symm.trans hyv)).elim
  · exact Or.inr h

/-- A compact space that maps continuously onto a Hausdorff space that is not locally connected is
not locally connected. -/
theorem not_locallyConnectedSpace_of_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CompactSpace X] [T2Space Y] (hY : ¬ LocallyConnectedSpace Y) {f : X → Y}
    (hf : Continuous f) (hs : Surjective f) : ¬ LocallyConnectedSpace X := fun _ ↦
  hY (IsQuotientMap.of_surjective_continuous hs hf).isCoinducing.locallyConnectedSpace

/-- A dense sequence in a nontrivial T₁ space takes two values. -/
theorem exists_ne_of_denseRange {X : Type*} [TopologicalSpace X] [T1Space X] [Nontrivial X]
    {e : ℕ → X} (he : DenseRange e) : ∃ k l, e k ≠ e l := by
  by_contra! h
  have hr : range e ⊆ {e 0} := by
    rintro _ ⟨k, rfl⟩
    exact h k 0
  obtain ⟨y, hy⟩ := exists_ne (e 0)
  exact hy (closure_minimal hr isClosed_singleton (he y))

namespace ConnectedFedorchuk

/-- The least element of the index set of the stages. -/
noncomputable local instance : OrderBot OrdinalCombinatorics.OmegaOne :=
  WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne

/-- Successors in the index set of the stages. -/
noncomputable local instance : SuccOrder OrdinalCombinatorics.OmegaOne :=
  SuccOrder.ofLinearWellFoundedLT OrdinalCombinatorics.OmegaOne

private theorem splitMap_factor (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α) {x y : Ambient}
    (h : distBelow α hα x (splitPt D α) = distBelow α hα y (splitPt D α)) :
    splitMap D α x = splitMap D α y := by
  have hV := validBefore_stage D α
  have hst := stage_eq_buildStep D α
  have hpt : splitPt D α = chooseSplitPoint D (fun ξ _ ↦ stage D ξ) hV := by
    dsimp only [splitPt]; rw [hst]; dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV), dite_eq_left_of_eq_true (eq_true hα)]
  have hmp : splitMap D α = stageMapPos D hα (fun ξ _ ↦ stage D ξ) hV
      (chooseSplitPoint_mem D _ hV) := by
    dsimp only [splitMap]; rw [hst]; dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV), dite_eq_left_of_eq_true (eq_true hα)]
  rw [hpt] at h
  rw [hmp]
  unfold stageMapPos
  rw [h]

private theorem not_locallyConnectedSpace_XSet (D : FedorchukData) :
    ¬ LocallyConnectedSpace (XSet D) := by
  have : CompactSpace (XSet D) := isCompact_iff_compactSpace.1 (isClosed_XSet D).isCompact
  obtain ⟨α, hα⟩ : ∃ α : StageOrd, ⊥ < α := ⟨Order.succ ⊥, Order.lt_succ _⟩
  set p := splitPt D α with hp
  have hval (k : ℕ) (ε : ℝ) (hε : 0 < ε) : ∃ x : XSet D, 0 < distBelow α hα x.val p ∧
      distBelow α hα x.val p < ε ∧ ((x.val α : UnitI) : ℝ) = denseUnitI k := by
    obtain ⟨z, ⟨hzU, hzX⟩, -, hne, hg⟩ := splitMap_spec2 D hα (δ := ⊥) hα
      (fun ξ hξ ↦ (not_lt_bot hξ).elim) k (U := {y | distBelow α hα y p < ε})
      (isOpen_lt (continuous_distBelow_left α hα p) continuous_const)
      (fun x y hxy ↦ by simp only [mem_ofPred_eq, distBelow_sat_left hα hxy])
      (by
        change distBelow α hα p p < ε
        rwa [(distBelow_eq_zero_iff α hα p p).2 (agree_refl α p)])
    obtain ⟨x, hx, hxz⟩ := XSet_surj D α hzX
    have hne' : ¬ Agree α x p := fun h ↦ hne (agree_trans (agree_symm hxz) h)
    refine ⟨⟨x, hx⟩, (distBelow_pos_iff α hα x p).2 hne', ?_, ?_⟩
    · rw [distBelow_sat_left hα hxz]
      exact hzU
    · change ((x α : UnitI) : ℝ) = _
      rw [(hx α).resolve_left hne', splitMap_sat D α hxz, hg]
  obtain ⟨k, l, hkl⟩ := exists_ne_of_denseRange dense_range_denseUnitI
  refine not_locallyConnectedSpace_of_oscillation (X := XSet D)
    (δ := fun x ↦ distBelow α hα x.val p) (g := fun x ↦ ((x.val α : UnitI) : ℝ))
    ((continuous_distBelow_left α hα p).comp continuous_subtypeVal)
    (continuous_subtypeVal.comp ((continuous_apply α).comp continuous_subtypeVal))
    (fun x y h0 hxy ↦ ?_) (fun h ↦ hkl (Subtype.ext h)) (hval k) (hval l)
  have hx := (x.property α).resolve_left ((distBelow_pos_iff α hα x.val p).1 h0)
  have hy := (y.property α).resolve_left ((distBelow_pos_iff α hα y.val p).1 (hxy ▸ h0))
  change ((x.val α : UnitI) : ℝ) = (y.val α : UnitI)
  rw [hx, hy, splitMap_factor D hα hxy]

/-- The connected Fedorchuk compactum is not locally connected. -/
theorem not_locallyConnectedSpace {h : Diamond} : ¬ LocallyConnectedSpace (Space h) :=
  not_locallyConnectedSpace_XSet (chosenData h)

/-- A compact space that maps onto the connected Fedorchuk compactum is not locally connected. -/
theorem not_locallyConnectedSpace_of_surjective {h : Diamond} {X : Type*} [TopologicalSpace X]
    [CompactSpace X] {f : X → Space h} (hf : Continuous f) (hs : Surjective f) :
    ¬ LocallyConnectedSpace X :=
  TopologyByExample.not_locallyConnectedSpace_of_surjective not_locallyConnectedSpace hf hs

end ConnectedFedorchuk

/-- A pointed cone over a nonempty compact space with the connected Fedorchuk compactum as second
factor is not locally connected. -/
theorem PointedCone.not_locallyConnectedSpace_connectedFedorchuk {h : Diamond} {X : Type*}
    [TopologicalSpace X] [Nonempty X] {y₀ : ConnectedFedorchuk.Space h}
    [CompactSpace (PointedCone X (ConnectedFedorchuk.Space h) y₀)] :
    ¬ LocallyConnectedSpace (PointedCone X (ConnectedFedorchuk.Space h) y₀) := by
  refine ConnectedFedorchuk.not_locallyConnectedSpace_of_surjective continuous_projY fun y ↦ ?_
  by_cases hy : y = y₀
  · exact ⟨apex, hy.symm⟩
  · exact ⟨of (Classical.arbitrary X, ⟨y, hy⟩), rfl⟩

/-- The cone over the Parovičenko-type compactum is not locally connected. -/
theorem FedorchukParovicenkoCone.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : CompactSpace
      (PointedCone (FedorchukParovicenkoZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)) :=
        this
  have : Nonempty (FedorchukParovicenkoZd.Space h) := FedorchukParovicenkoZd.nonempty
  exact PointedCone.not_locallyConnectedSpace_connectedFedorchuk

/-- The cone over the measure-carrying compactum is not locally connected. -/
theorem MeasureFedorchukCone.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : CompactSpace
      (PointedCone (MeasureFedorchukZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)) := this
  have : Nonempty (MeasureFedorchukZd.Space h) := MeasureFedorchukZd.nonempty
  exact PointedCone.not_locallyConnectedSpace_connectedFedorchuk

/-- The cone over the ordered Efimov compactum is not locally connected. -/
theorem EfimovNonTightOrdCone.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : CompactSpace
      (PointedCone (EfimovNonTightOrd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)) := this
  have : Nonempty (EfimovNonTightOrd.Space h) := EfimovNonTightOrd.nonempty
  exact PointedCone.not_locallyConnectedSpace_connectedFedorchuk

/-- The cone over the duplicate of the ordered Efimov compactum is not locally connected. -/
theorem EfimovNonTightOrdADCone.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : CompactSpace
      (PointedCone (AlexandroffDuplicate (EfimovNonTightOrd.Space h)) (ConnectedFedorchuk.Space h)
        (fedBasePt h)) := this
  have : Nonempty (AlexandroffDuplicate (EfimovNonTightOrd.Space h)) :=
    ⟨.inner (EfimovNonTightOrd.nonempty (h := h)).some⟩
  exact PointedCone.not_locallyConnectedSpace_connectedFedorchuk

/-- The cone over the separable Efimov compactum is not locally connected. -/
theorem EfimovNonTightSepCone.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : CompactSpace
      (PointedCone (EfimovNonTightSepZd.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)) := this
  have : Nonempty (EfimovNonTightSepZd.Space h) := EfimovNonTightSepZd.nonempty
  exact PointedCone.not_locallyConnectedSpace_connectedFedorchuk

/-- The cone over `βℕ` is not locally connected. -/
theorem FedorchukConeBetaNat.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : CompactSpace
      (PointedCone (Ultrafilter ℕ) (ConnectedFedorchuk.Space h) (fedBasePt h)) := this
  have : Nonempty (Ultrafilter ℕ) := inferInstance
  exact PointedCone.not_locallyConnectedSpace_connectedFedorchuk

/-- The cone over the Stone space of the measure algebra is not locally connected. -/
theorem FedorchukConeMeasureAlgebra.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : CompactSpace
      (PointedCone MeasureAlgebraStoneSpace.Space (ConnectedFedorchuk.Space h) (fedBasePt h)) :=
        this
  have : Nonempty MeasureAlgebraStoneSpace.Space := MeasureAlgebraStoneSpace.nonempty
  exact PointedCone.not_locallyConnectedSpace_connectedFedorchuk

/-- The cone over the Stone space of the measure algebra on `{0, 1}^{2^𝔠}` is not locally
connected. -/
theorem FedorchukConeMeasureAlgebraTwoToC.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : CompactSpace
      (PointedCone MeasureAlgebraTwoToC.Space (ConnectedFedorchuk.Space h) (fedBasePt h)) := this
  have : Nonempty MeasureAlgebraTwoToC.Space := MeasureAlgebraTwoToC.nonempty
  exact PointedCone.not_locallyConnectedSpace_connectedFedorchuk

/-- The product of the ordered Efimov compactum and the connected Fedorchuk compactum is not
locally connected. -/
theorem EfimovNonTightOrdProdConn.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  exact ConnectedFedorchuk.not_locallyConnectedSpace_of_surjective (h := h) (X := Space h)
    (f := Prod.snd) continuous_snd fun y ↦ ⟨((EfimovNonTightOrd.nonempty (h := h)).some, y), rfl⟩

/-- The product of the duplicate of the ordered Efimov compactum and the connected Fedorchuk
compactum is not locally connected. -/
theorem EfimovNonTightOrdADProdConn.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  exact ConnectedFedorchuk.not_locallyConnectedSpace_of_surjective (h := h) (X := Space h)
    (f := Prod.snd) continuous_snd fun y ↦
      ⟨(.inner (EfimovNonTightOrd.nonempty (h := h)).some, y), rfl⟩

/-- The partial stalk duplicate is not locally connected. -/
theorem FedorchukStalkDupPart.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  exact ConnectedFedorchuk.not_locallyConnectedSpace_of_surjective (h := h) (X := Space h)
    (f := StalkDuplicate.proj) StalkDuplicate.continuous_proj fun y ↦ ⟨Sum.inl y, rfl⟩

/-- The full stalk duplicate is not locally connected. -/
theorem FedorchukStalkDupFull.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  exact ConnectedFedorchuk.not_locallyConnectedSpace_of_surjective (h := h) (X := Space h)
    (f := StalkDuplicate.proj) StalkDuplicate.continuous_proj fun y ↦ ⟨Sum.inl y, rfl⟩

/-- The Alexandroff duplicate of the connected Fedorchuk compactum is not locally connected. -/
theorem ConnectedFedorchukDuplicate.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  exact ConnectedFedorchuk.not_locallyConnectedSpace_of_surjective (h := h) (X := Space h)
    (f := AlexandroffDuplicate.fst) AlexandroffDuplicate.continuous_fst fun y ↦ ⟨.inner y, rfl⟩

/-- The partial duplicate of the connected Fedorchuk compactum is not locally connected. -/
theorem ConnectedFedorchukPartialDuplicate.not_locallyConnectedSpace {h : Diamond} :
    ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  exact ConnectedFedorchuk.not_locallyConnectedSpace_of_surjective (h := h) (X := Space h)
    (f := fun p ↦ AlexandroffDuplicate.fst p.val)
      (AlexandroffDuplicate.continuous_fst.comp continuous_subtypeVal) fun y ↦
      ⟨⟨.inner y, Or.inl rfl⟩, rfl⟩

end TopologyByExample
