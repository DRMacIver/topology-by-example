/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Resolved.Telescope
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Polyhedron
public import TopologyByExample.Theorems.CellLike.CubeDimensionRaising
import TopologyByExample.Theorems.MarkedSheetsSections
import Mathlib.Tactic

/-!
# Cell-like images of three-dimensional compact absolute neighbourhood retracts

There is a cell-like map of a compact metrizable absolute retract of covering dimension at most
three onto a compact metrizable space whose covering dimension is larger than three.

Cell-like maps of two-dimensional compacta can raise the dimension by any amount (J. Dydak and
J. J. Walsh, *Infinite dimensional compacta having cohomological dimension two*, Topology 32
(1993), 93–104). The domain of such a map is the inverse limit of two-dimensional polyhedra. The
telescope of the inverse sequence, compactified by the limit, is an absolute retract of dimension at
most three. We extend the given decomposition of the limit to the telescope by points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CellLikeAnr

open NbhdExtensor SequentialInverseLimit CellLike
open scoped Paired

/-- The skeleta of finite order complexes are neighbourhood extensors. -/
theorem nbhdExt_skel (P : Type) [PartialOrder P] [Fintype P] [Nonempty P] {k : ℕ} (hk : 1 ≤ k)
    [Nonempty (Poly.skel P k)] : NbhdExt (Poly.skel P k) := by
  classical
  let e := Fintype.equivFin P
  let K : Set (Finset (Fin (Fintype.card P))) :=
    {s | Flags.Face (s.map e.symm.toEmbedding) ∧ s.card ≤ k}
  have hK : QagtPartQ1.IsSimplicialComplex (Fintype.card P) K := by
    refine ⟨Fintype.card_pos, fun i ↦ ⟨?_, by simpa using hk⟩, fun s hs t ht ↦
      ⟨hs.1.mono (Finset.map_subset_map.2 ht), (Finset.card_le_card ht).trans hs.2⟩⟩
    intro x hx y hy
    simp only [Finset.map_singleton, Finset.mem_singleton] at hx hy
    exact .inl (hx.trans hy.symm).le
  have hto : ∀ x ∈ Poly.skel P k, (fun i ↦ x.weight (e.symm i)) ∈ QagtPartQ1.GeomRealization K := by
    intro x hx
    obtain ⟨s, hs, hc, h⟩ := Poly.mem_skel.1 hx
    refine ⟨fun i ↦ h.nonneg _, ?_, s.map e.toEmbedding, ⟨?_, by simpa using hc⟩, fun i hi ↦ ?_⟩
    · rw [← h.mass]
      exact e.symm.sum_comp x.weight
    · intro x hx y hy
      simp only [Finset.mem_map_equiv, Equiv.symm_symm, Equiv.symm_apply_apply] at hx hy
      exact hs x (by simpa using hx) y (by simpa using hy)
    · simpa using h.vertices _ hi
  have hfrom : ∀ w ∈ QagtPartQ1.GeomRealization K, (fun p ↦ w (e p)) ∈ Cells P k := by
    rintro w ⟨h0, h1, s, hs, hw⟩
    refine ⟨s.map e.symm.toEmbedding, hs.1, by simpa using hs.2, fun p ↦ h0 _, ?_, fun p hp ↦ ?_⟩
    · rw [← h1]
      exact e.sum_comp w
    · simpa using hw _ hp
  intro Z _ _ A f hA hf
  have hwt : ∀ p, Continuous fun x : Poly.skel P k ↦ x.val.weight p := fun p ↦
    ((continuous_apply p).comp Poly.continuous_coords).comp continuous_subtypeVal
  obtain ⟨φ, O, hφ, hO, hAO, hOK, hφf⟩ := Polyhedron.exists_nhds_extension hK hA
    (f := fun a : A ↦ ⟨_, hto (f a).val (f a).property⟩)
    ((continuous_pi fun i ↦ (hwt _).comp hf.domRestrict).subtype_mk _)
  let g : Z → Poly.skel P k := fun z ↦ if h : φ z ∈ QagtPartQ1.GeomRealization K then
    ⟨Poly.ofCells _ (hfrom _ h), Poly.ofCells_mem _ _⟩ else Classical.arbitrary _
  have hg : ∀ z ∈ O, ∀ p, (g z).val.weight p = φ z (e p) := fun z hz p ↦ by
    have h : g z = ⟨Poly.ofCells _ (hfrom _ (hOK z hz)), Poly.ofCells_mem _ _⟩ :=
      dite_eq_left (hOK z hz)
    rw [h]
    rfl
  refine ⟨O, g, hO, hAO, ?_, fun a ha ↦ ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    refine continuous_induced_rng.2 (Poly.continuous fun p ↦ ?_)
    refine ((continuous_apply (e p)).comp (hφ.comp continuous_subtypeVal)).congr fun z ↦ ?_
    exact (hg z z.property p).symm
  · refine Subtype.ext (Poly.ext fun p ↦ ?_)
    rw [hg a (hAO ha), hφf ⟨a, ha⟩]
    change (f a).val.weight (e.symm (e p)) = _
    rw [e.symm_apply_apply]

/-- The product of a two-dimensional skeleton with the unit interval has dimension at most three. -/
theorem coveringDimLe_skel_prod (P : Type) [PartialOrder P] [Fintype P] [Nonempty P] :
    TopologyByExample.CoveringDimLe (Poly.skel P 3 × I) 3 := by
  classical
  have : CompactSpace (Poly P) := McCord.compactSpace_realization
  have : MetrizableSpace (Poly P) := Poly.metrizable _
  have : CompactSpace (Poly.skel P 3) :=
    isCompact_iff_compactSpace.1 (Poly.skel_closed P 3).isCompact
  obtain ⟨g, hg⟩ := exists_surjective_nat (Finset P)
  let F : ℕ → Set (Poly.skel P 3 × I) := fun n ↦
    {z | Weights.On (g n) z.1.val.weight ∧ (g n).card ≤ 3}
  have hwt : ∀ p, Continuous fun z : Poly.skel P 3 × I ↦ z.1.val.weight p := fun p ↦
    ((continuous_apply p).comp Poly.continuous_coords).comp
      (continuous_subtypeVal.comp continuous_fst)
  have hF : ∀ n, IsClosed (F n) := fun n ↦
    ((Weights.isClosed_on (g n)).preimage (continuous_pi hwt)).inter isClosed_const
  refine PolishSpaces.coveringDimLe_of_iUnion_isClosed F hF ?_ fun n ↦ ?_
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨n, hn⟩ := hg (Poly.support z.1.val)
    refine mem_iUnion.2 ⟨n, ?_⟩
    change _ ∧ _
    rw [hn]
    exact ⟨Poly.on_support _, z.1.property⟩
  · by_cases hc : (g n).card ≤ 3
    · obtain ⟨v, hv⟩ : ∃ v : Fin 3 → P, ∀ p ∈ g n, ∃ i, v i = p := by
        refine ⟨fun i ↦ if h : i.val < (g n).card then ((g n).equivFin.symm ⟨i, h⟩).val else
          Classical.arbitrary P, fun p hp ↦ ?_⟩
        refine ⟨⟨(g n).equivFin ⟨p, hp⟩, ((g n).equivFin ⟨p, hp⟩).isLt.trans_le hc⟩, ?_⟩
        simp
      have : CompactSpace (F n) := isCompact_iff_compactSpace.1 (hF n).isCompact
      let _ : MetricSpace (F n) := metrizableSpaceMetric (F n)
      have hw1 : ∀ (z : F n) p, z.val.1.val.weight p ∈ I := fun z p ↦
        ⟨z.property.1.nonneg p, Poly.weight_le_one _ p⟩
      let e : F n → (Fin 3 → I) × Unit := fun z ↦
        (![⟨_, hw1 z (v 0)⟩, ⟨_, hw1 z (v 1)⟩, z.val.2], ())
      have he : Continuous e := by
        refine Continuous.prodMk (continuous_pi fun i ↦ ?_) continuous_const
        fin_cases i
        · exact ((hwt (v 0)).comp continuous_subtypeVal).subtype_mk _
        · exact ((hwt (v 1)).comp continuous_subtypeVal).subtype_mk _
        · exact continuous_snd.comp continuous_subtypeVal
      refine MarkedSheets.coveringDimLe_cube (he.isClosedEmbedding fun x y h ↦ ?_).isInducing
      have h' := congrArg Prod.fst h
      have h0 : x.val.1.val.weight (v 0) = y.val.1.val.weight (v 0) :=
        congrArg Subtype.val (congrFun h' 0)
      have h1 : x.val.1.val.weight (v 1) = y.val.1.val.weight (v 1) :=
        congrArg Subtype.val (congrFun h' 1)
      have h2 : x.val.2 = y.val.2 := congrFun h' 2
      have hout : ∀ p, p ≠ v 2 → x.val.1.val.weight p = y.val.1.val.weight p := fun p hp ↦ by
        by_cases hpg : p ∈ g n
        · obtain ⟨i, rfl⟩ := hv p hpg
          fin_cases i
          exacts [h0, h1, absurd rfl hp]
        · rw [x.property.1.zero hpg, y.property.1.zero hpg]
      refine Subtype.ext (Prod.ext (Subtype.ext (Poly.ext fun p ↦ ?_)) h2)
      by_cases hp : p = v 2
      · have h3 := x.property.1.mass.trans y.property.1.mass.symm
        rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (v 2)),
          ← Finset.add_sum_erase _ _ (Finset.mem_univ (v 2)),
          Finset.sum_congr rfl fun q hq ↦ hout q (Finset.ne_of_mem_erase hq)] at h3
        rw [hp]
        exact add_right_cancel h3
      · exact hout p hp
    · have : IsEmpty (F n) := ⟨fun z ↦ hc z.property.2⟩
      exact PolishSpaces.coveringDimLe_of_subsingleton 3

/-- Compact metrizable absolute extensors are absolute neighbourhood retracts. -/
theorem isCompactAnr_of_absExt {T : Type} [TopologicalSpace T] [CompactSpace T] [MetrizableSpace T]
    (h : AbsExt T) : RecentProgress3Part1.IsCompactAnr T := by
  classical
  refine ⟨inferInstance, inferInstance, fun M _ e hM he ↦ ?_⟩
  rcases isEmpty_or_nonempty T with hT | hT
  · exact ⟨∅, fun u ↦ absurd u.property (notMem_empty _), isOpen_empty,
      range_subset_iff.2 fun x ↦ hT.elim x, continuous_of_discreteTopology, fun u ↦
      absurd u.property (notMem_empty _)⟩
  have hinv : ∀ x, Function.invFun e (e x) = x := Function.leftInverse_invFun he.injective
  obtain ⟨g, hg, hge⟩ := h M (range e) (Function.invFun e) (isCompact_range he.continuous).isClosed
    (by
      rw [he.isInducing.continuousOn_iff]
      refine continuousOn_id.congr ?_
      rintro _ ⟨x, rfl⟩
      exact congrArg e (hinv x))
  refine ⟨univ, fun u ↦ g u, isOpen_univ, subset_univ _, hg.comp continuous_subtypeVal,
    fun u x hu ↦ ?_⟩
  change g u.val = x
  rw [hu, hge ⟨x, rfl⟩, hinv]

/-- The fibres of a cell-like map contract in neighbourhoods. -/
theorem isCellLikeMap_of_cellMap {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : CellMap f) : RecentProgress3Part1.IsCellLikeMap f := by
  classical
  refine ⟨hf.1, hf.2.1, fun y ↦ ?_⟩
  obtain ⟨e, he, hK, -, hc⟩ := hf.2.2 y
  refine ⟨e, he, fun U hU hKU ↦ ?_⟩
  obtain ⟨p, H, -, hH, hHU, hH0, hH1⟩ := hc U hU hKU
  let C : Set (Cube × I) := {z | z.1 ∈ range e}
  let B₀ : Set (Cube × I) := {z | z.2 = 0}
  let B₁ : Set (Cube × I) := {z | z.2 = 1}
  have hC : IsClosed C := hK.isClosed.preimage continuous_fst
  have hB₀ : IsClosed B₀ := isClosed_singleton.preimage continuous_snd
  have hB₁ : IsClosed B₁ := isClosed_singleton.preimage continuous_snd
  let g : Cube × I → Cube := fun z ↦ if h : z.1 ∈ range e then H (⟨z.1, h⟩, z.2) else
    if z.2 = 0 then z.1 else p
  have hgC : ∀ (z : Cube × I) (h : z.1 ∈ range e), g z = H (⟨z.1, h⟩, z.2) := fun z h ↦
    dite_eq_left h
  have hg0 : ∀ z ∈ B₀, g z = z.1 := fun z hz ↦ by
    have hz' : z.2 = 0 := hz
    by_cases h : z.1 ∈ range e
    · rw [hgC z h, hz']
      exact hH0 _
    · exact (dite_eq_right h).trans (ite_eq_left hz')
  have hg1 : ∀ z ∈ B₁, g z = p := fun z hz ↦ by
    have hz' : z.2 = 1 := hz
    by_cases h : z.1 ∈ range e
    · rw [hgC z h, hz']
      exact hH1 _
    · refine (dite_eq_right h).trans (ite_eq_right ?_)
      rw [hz']
      exact one_ne_zero
  have hgc : ContinuousOn g (C ∪ (B₀ ∪ B₁)) := by
    refine ContinuousOn.union_of_isClosed ?_ ((continuous_fst.continuousOn.congr hg0
      ).union_of_isClosed (continuousOn_const.congr hg1) hB₀ hB₁) hC (hB₀.union hB₁)
    rw [continuousOn_iff_continuous_domRestrict]
    have h1 : Continuous fun z : C ↦ H (⟨z.val.1, z.property⟩, z.val.2) :=
      hH.comp (((continuous_fst.comp continuous_subtypeVal).subtype_mk _).prodMk
        (continuous_snd.comp continuous_subtypeVal))
    exact h1.congr fun z ↦ (hgC z.val z.property).symm
  choose G hG hGg using fun i : ℕ ↦ exists_interval_extension (hC.union (hB₀.union hB₁))
    ((continuous_apply i).comp_continuousOn hgc)
  let Φ : Cube × I → Cube := fun z i ↦ G i z
  have hΦ : Continuous Φ := continuous_pi hG
  have hΦg : ∀ z ∈ C ∪ (B₀ ∪ B₁), Φ z = g z := fun z hz ↦ funext fun i ↦ hGg i hz
  refine ⟨{v | ∀ t : I, (v, t) ∈ Φ ⁻¹' U}, p, fun z ↦ Φ (z.1.val, z.2),
    isOpen_forall_unitInterval (hU.preimage hΦ), fun v hv t ↦ ?_, fun v hv ↦ ?_,
    hΦ.comp (by fun_prop), fun v ↦ ⟨?_, ?_⟩, fun v t ↦ v.property t⟩
  · change Φ (v, t) ∈ U
    rw [hΦg _ (.inl hv), hgC (v, t) hv]
    exact hHU _
  · have h := hv 0
    change Φ (v, 0) ∈ U at h
    rwa [hΦg _ (.inr (.inl rfl)), hg0 _ rfl] at h
  · exact (hΦg _ (.inr (.inl rfl))).trans (hg0 _ rfl)
  · exact (hΦg _ (.inr (.inr rfl))).trans (hg1 _ rfl)

/-- TBE-OP-1244. A cell-like image of a compact absolute neighbourhood retract of dimension at most
three may have dimension larger than three. -/
theorem op1244 : ¬ RecentProgress3Part1.CellLikeImageOfThreeDimCompactAnrDimLeThree := by
  intro h
  obtain ⟨D⟩ := paired_nonempty (m := 4) (by norm_num)
  have (i : ℕ) : MetrizableSpace (D.Full i) := inferInstance
  have (i : ℕ) : MetrizableSpace (D.Low i) :=
    inferInstanceAs (MetrizableSpace (Poly.skel (D.P i) 3))
  have (i : ℕ) : Nonempty (Poly.skel (D.P i) 3) := Paired.low_nonempty D i
  obtain ⟨T, _, _, _, hT, hd, e, he⟩ := exists_telescope D.b
    (fun i ↦ nbhdExt_skel (D.P i) (by norm_num)) fun i ↦ coveringDimLe_skel_prod (D.P i)
  have hf := D.cellMap
  have hm := Enlarge.metrizable he hf.1
  have h1 := h T (Enlarge.Target he.injective D.resolve) (Enlarge.collapse he.injective D.resolve)
    (isCompactAnr_of_absExt hT) (DimBasic.coveringDimLe_iff.2 hd) inferInstance hm
    (isCellLikeMap_of_cellMap (Enlarge.cellMap he hf))
  exact D.lower (by norm_num : 3 < 4) (PolishSpaces.coveringDimLe_of_isClosedEmbedding
    (Enlarge.embedding he hf.1 hf.2.1) (DimBasic.coveringDimLe_iff.1 h1))

end TopologyByExample.OpenProblems.Resolved.CellLikeAnr
