/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.CWWedgeLandmarks
import Mathlib.Tactic.TypeStar

/-!
# Convergence and local compactness in CW-complexes

A first-countable CW-complex is locally compact. The infinite stars and
bouquets, though not first countable, are Fréchet–Urysohn.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

private theorem finite_at_nhds [FirstCountableTopology X] {ι : Type*} (A : ι → Set X)
    (hc : ∀ K : Set X, IsCompact K → {i | (K ∩ A i).Nonempty}.Finite) (x : X) :
    ∃ U ∈ 𝓝 x, {i | (U ∩ A i).Nonempty}.Finite := by
  classical
  by_contra! h
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  let P (z : ℕ × ι) := (U z.1 ∩ A z.2).Nonempty
  let R (w z : ℕ × ι) := w.1 < z.1 ∧ w.2 ≠ z.2
  have hs (s : Finset (ℕ × ι)) (_ : ∀ w ∈ s, P w) : ∃ z, P z ∧ ∀ w ∈ s, R w z := by
    let n := s.sup Prod.fst + 1
    obtain ⟨i, hi, he⟩ := (h (U n) (hu.mem n)).exists_notMem_finite
      (s.finite_toSet.image Prod.snd)
    exact ⟨(n,i), hi, fun w hw ↦ ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hw),
      fun e ↦ he ⟨w, hw, e⟩⟩⟩
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists P R hs
  choose y hy using (show ∀ n, (U (f n).1 ∩ A (f n).2).Nonempty from hf)
  have hm : StrictMono (fun n ↦ (f n).1) := fun m n hmn ↦ (hr m n hmn).1
  have ht : Tendsto y atTop (𝓝 x) := by
    refine hu.toHasBasis.tendsto_right_iff.mpr fun n _ ↦ ?_
    filter_upwards [eventually_ge_atTop n] with k hk
    exact hu.antitone (hk.trans (hm.id_le k)) (hy k).1
  have hinj : Function.Injective (fun n ↦ (f n).2) := by
    intro m n e
    exact le_antisymm (not_lt.mp fun hnm ↦ (hr n m hnm).2 e.symm)
      (not_lt.mp fun hmn ↦ (hr m n hmn).2 e)
  exact (infinite_range_of_injective hinj)
    ((hc _ ht.isCompact_insert_range).subset (by
      rintro _ ⟨n, rfl⟩
      exact ⟨y n, Or.inr (mem_range_self n), (hy n).2⟩))

/-- A countable local base forces a neighbourhood meeting only finitely many cells. -/
theorem cw_firstCountable_locallyCompact [h : CWComplexSpace X] [FirstCountableTopology X] :
    LocallyCompactSpace X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  have : WeaklyLocallyCompactSpace X := by
    constructor
    intro x
    obtain ⟨U, hu, hf⟩ := finite_at_nhds (fun c : Σ n, cw.cell n ↦ cwOpenCell c.1 c.2)
      (fun _ ↦ cw_isCompact_finite_openCells) x
    refine ⟨_, hf.isCompact_biUnion (fun c _ ↦
      (show IsCompact (cwClosedCell c.1 c.2) from Topology.RelCWComplex.isCompact_closedCell)),
      mem_of_superset hu ?_⟩
    intro y hy
    have hcov : (⋃ n, ⋃ i : cw.cell n, cwOpenCell n i) = (univ : Set X) :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ y :
      y ∈ ⋃ n, ⋃ i : cw.cell n, cwOpenCell n i)
    exact mem_biUnion (x := ⟨n,i⟩) ⟨y, hy, hi⟩
      (Topology.RelCWComplex.openCell_subset_closedCell (C := (univ : Set X))
        (D := ∅) n i hi)
  infer_instance

/-- Closedness of a sequentially closed set can be tested on the characteristic balls. -/
theorem cw_sequential [h : CWComplexSpace X] : SequentialSpace X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  refine ⟨fun s hs ↦ cw.closed' s (subset_univ _) fun n i ↦ ?_⟩
  let f : Metric.closedBall (0 : Fin n → ℝ) 1 → X :=
    (Metric.closedBall 0 1).domRestrict (cw.map n i)
  have hf : Continuous f := (cw.continuousOn n i).domRestrict
  have he : f '' (f ⁻¹' s) = s ∩ cw.map n i '' Metric.closedBall 0 1 := by
    rw [image_preimage_eq_inter_range]
    exact congrArg (s ∩ ·) (range_domRestrict _ _)
  rw [← he]
  exact hf.isClosedMap _ (hs.preimage hf.seqContinuous).isClosed

private theorem frechet_of_intervals [T2Space X] {ι : Type*} (p : X) (f : ι → I → X)
    (hf : ∀ i, Continuous (f i))
    (hc : ∀ s, IsClosed s ↔ ∀ i, IsClosed (f i ⁻¹' s))
    (hd : ∀ i j a b, f i a = f j b → f i a ≠ p → i = j) : FrechetUrysohnSpace X := by
  refine ⟨fun s x hx ↦ ?_⟩
  let A (i : ι) := f i '' closure (f i ⁻¹' s)
  let B := s ∪ ⋃ i, A i
  have hB : IsClosed B := by
    refine (hc B).mpr fun i ↦ ?_
    have he : f i ⁻¹' B = f i ⁻¹' (A i ∪ ({p} ∩ B)) := by
      ext t
      constructor
      · intro ht
        by_cases h : f i t = p
        · exact Or.inr ⟨h, ht⟩
        left
        rcases ht with hs | hu
        · exact ⟨t, subset_closure hs, rfl⟩
        obtain ⟨j, a, ha, e⟩ := mem_iUnion.mp hu
        obtain rfl := hd i j t a e.symm h
        exact ⟨a, ha, e⟩
      · rintro (ha | hb)
        · exact Or.inr (mem_iUnion.mpr ⟨i, ha⟩)
        · exact hb.2
    rw [he]
    exact (((hf i).isClosedMap _ isClosed_closure).union
      (finite_singleton p |>.inter_of_left B |>.isClosed)).preimage (hf i)
  rcases closure_minimal (show s ⊆ B from subset_union_left) hB hx with hs | ha
  · exact subset_seqClosure hs
  obtain ⟨i, t, ht, rfl⟩ := mem_iUnion.mp ha
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp ht
  exact ⟨f i ∘ u, hu, ((hf i).tendsto t).comp ht⟩

variable {ι : Type*}

/-- The weak wedge of intervals is Fréchet–Urysohn, regardless of the number of spokes. -/
theorem star_frechet : FrechetUrysohnSpace (CWStar ι) := by
  apply frechet_of_intervals CWStar.center CWStar.spoke CWStar.continuous_spoke CWStar.isClosed_iff
  intro i j a b he hn
  unfold CWStar.spoke at he hn
  split at he <;> split at he <;> simp_all

/-- The weak wedge of circles is Fréchet–Urysohn, regardless of the number of petals. -/
theorem bouquet_frechet : FrechetUrysohnSpace (Bouquet ι) := by
  apply frechet_of_intervals Bouquet.center Bouquet.petal Bouquet.continuous_petal
    Bouquet.isClosed_iff
  intro i j a b he hn
  unfold Bouquet.petal at he hn
  split at he <;> split at he <;> simp_all

theorem countableBouquet_frechet : FrechetUrysohnSpace CountableBouquet := by
  have := bouquet_frechet (ι := ℤ)
  exact countableBouquetHomeomorph.isInducing.frechetUrysohnSpace

/-- One point from each cell gives a closed discrete set. -/
private theorem countable_cells [T2Space X] [cw : Topology.CWComplex (univ : Set X)]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : Countable (Σ n, cw.cell n) := by
  let f (c : Σ n, cw.cell n) := cw.map c.1 c.2 0
  have hf (c : Σ n, cw.cell n) : f c ∈ cwOpenCell c.1 c.2 :=
    Topology.RelCWComplex.map_zero_mem_openCell _ _
  have unique (c d : Σ n, cw.cell n) (h : f c ∈ cwOpenCell d.1 d.2) : c = d := by
    by_contra hne
    exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ c) (mem_univ d) hne) (hf c) h
  have hinj : Function.Injective f := fun c d h ↦ unique c d (h.symm ▸ hf d)
  suffices (range f).Countable by
    have := this.to_subtype
    exact (rangeFactorization_injective.mpr hinj).countable
  by_contra hn
  obtain ⟨x, hx⟩ := he _ hn
  have hcl : IsClosed (range f \ {x}) := by
    refine cw_isClosed_of_subsingleton_inter_openCell fun n i ↦ ?_
    rintro _ ⟨⟨⟨c, rfl⟩, -⟩, hc⟩ _ ⟨⟨⟨d, rfl⟩, -⟩, hd⟩
    exact congrArg f ((unique c ⟨n,i⟩ hc).trans (unique d ⟨n,i⟩ hd).symm)
  have hx' : x ∈ closure (range f \ {x}) :=
    mem_closure_iff_nhdsWithin_neBot.mpr (accPt_principal_iff_nhdsWithin.mp hx)
  rw [hcl.closure_eq] at hx'
  exact hx'.2 rfl

/-- A CW-complex of countable extent is separable. -/
theorem cw_countableExtent_separable [h : CWComplexSpace X]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : SeparableSpace X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  have : Countable (Σ n, cw.cell n) := countable_cells he
  have hcov : (⋃ c : Σ n, cw.cell n, cwClosedCell c.1 c.2) = univ := by
    rw [iUnion_sigma]
    exact cw.union'
  apply isSeparable_univ_iff.mp
  rw [← hcov]
  refine isSeparable_iUnion.mpr ?_
  rintro ⟨n,i⟩
  have hsep := isSeparable_range (cw.continuousOn n i).domRestrict
  rw [range_domRestrict] at hsep
  exact hsep

/-- A countable dense set generates a countable subcomplex, necessarily the entire space. -/
theorem cw_separable_sigmaCompact [h : CWComplexSpace X] [SeparableSpace X] :
    SigmaCompactSpace X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  let cells (s : Set X) := {c : Σ n, cw.cell n | (s ∩ cwOpenCell c.1 c.2).Nonempty}
  let fill (s : Set X) := ⋃ c : cells s, cwClosedCell c.val.1 c.val.2
  have hfill (s : Set X) (hs : IsSigmaCompact s) : IsSigmaCompact (fill s) := by
    obtain ⟨K, hk, rfl⟩ := hs
    have hc : (cells (⋃ n, K n)).Countable := by
      refine (countable_iUnion (fun n ↦ (cw_isCompact_finite_openCells (hk n)).countable)).mono ?_
      rintro c ⟨x, hx, hxc⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨n, x, hn, hxc⟩
    have := hc.to_subtype
    exact isSigmaCompact_iUnion_of_isCompact _ fun _ ↦ Topology.RelCWComplex.isCompact_closedCell
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense X
  let A (k : ℕ) := fill^[k] D
  have ha (k : ℕ) : IsSigmaCompact (A k) := by
    induction k with
    | zero =>
      change IsSigmaCompact D
      have := hd.to_subtype
      simpa using isSigmaCompact_iUnion_of_isCompact (fun x : D ↦ ({x.val} : Set X))
        (fun _ ↦ isCompact_singleton)
    | succ k ih =>
      unfold A
      rw [Function.iterate_succ_apply']
      exact hfill _ ih
  have hcl : IsClosed (⋃ k, A k) := by
    apply Topology.CWComplex.isClosed_of_disjoint_openCell_or_isClosed_inter_closedCell
      (C := (univ : Set X)) (subset_univ _)
    intro n _ i
    by_cases hd : Disjoint (⋃ k, A k) (cwOpenCell n i)
    · exact Or.inl hd
    obtain ⟨x, hx, hxi⟩ := not_disjoint_iff.mp hd
    obtain ⟨k, hk⟩ := mem_iUnion.mp hx
    have hsub : cwClosedCell n i ⊆ ⋃ k, A k := by
      intro y hy
      apply mem_iUnion.mpr
      refine ⟨k + 1, ?_⟩
      unfold A
      rw [Function.iterate_succ_apply']
      exact mem_iUnion.mpr ⟨⟨⟨n,i⟩, x, hk, hxi⟩, hy⟩
    exact Or.inr ((inter_eq_right.mpr hsub).symm ▸
      (show IsClosed (cwClosedCell n i) from Topology.RelCWComplex.isClosed_closedCell))
  have he : (⋃ k, A k) = univ := eq_univ_of_forall fun x ↦
    closure_minimal (show D ⊆ ⋃ k, A k from subset_iUnion A 0) hcl (hdense x)
  exact isSigmaCompact_univ_iff.mp (he ▸ isSigmaCompact_iUnion A ha)

private theorem open_inter_of_max [T2Space X] [cw : Topology.CWComplex (univ : Set X)]
    {U : Set X} (hu : IsOpen U) {n : ℕ} (i : cw.cell n)
    (hmax : ∀ m, ∀ j : cw.cell m, (U ∩ cwOpenCell m j).Nonempty → m ≤ n) :
    IsOpen (U ∩ cwOpenCell n i) := by
  apply isClosed_compl_iff.mp
  refine cw.closed' _ (subset_univ _) fun m j ↦ ?_
  by_cases hle : m ≤ n
  · let F := Topology.CWComplex.cellFrontier (C := (univ : Set X)) m j
    have hdis : Disjoint F (cwOpenCell n i) :=
      (Topology.CWComplex.disjoint_skeletonLT_openCell (C := (univ : Set X)) (j := i)
        (show (m : ℕ∞) ≤ n by exact_mod_cast hle)).mono_left
        (Topology.CWComplex.cellFrontier_subset_skeletonLT (C := (univ : Set X)) m j)
    have hcl : IsClosed (cwClosedCell m j) := Topology.CWComplex.isClosed_closedCell
    change IsClosed (_ ∩ cwClosedCell m j)
    have he : cwClosedCell m j = F ∪ cwOpenCell m j :=
      (Topology.CWComplex.cellFrontier_union_openCell_eq_closedCell (C := (univ : Set X)) m j).symm
    by_cases h : (⟨m,j⟩ : Σ k, cw.cell k) = ⟨n,i⟩
    · have heq : cwOpenCell m j = cwOpenCell n i := congrArg
        (fun c : Σ k, cw.cell k ↦ cwOpenCell c.1 c.2) h
      rw [show (U ∩ cwOpenCell n i)ᶜ ∩ cwClosedCell m j =
          (Uᶜ ∩ cwClosedCell m j) ∪ F from by
            rw [he, heq]
            ext x
            have hne : x ∈ F → x ∈ cwOpenCell n i → False := fun hx hy ↦
              disjoint_left.mp hdis hx hy
            simp only [mem_inter_iff, mem_union, mem_compl_iff]
            tauto]
      exact (hu.isClosed_compl.inter hcl).union Topology.CWComplex.isClosed_cellFrontier
    have hd : Disjoint (cwClosedCell m j) (cwOpenCell n i) := by
      rw [he, disjoint_union_left]
      exact ⟨hdis, cw.pairwiseDisjoint' (mem_univ _) (mem_univ _) h⟩
    rw [inter_eq_right.mpr (show cwClosedCell m j ⊆ (U ∩ cwOpenCell n i)ᶜ from
      fun _ hx hy ↦ disjoint_left.mp hd hx hy.2)]
    exact hcl
  have hsub : cwClosedCell m j ⊆ Uᶜ := by
    rw [cwClosedCell, ← Topology.RelCWComplex.closure_openCell_eq_closedCell]
    exact closure_minimal (fun x hx hxU ↦ hle (hmax m j ⟨x,hxU,hx⟩)) hu.isClosed_compl
  change IsClosed (_ ∩ cwClosedCell m j)
  rw [inter_eq_right.mpr (hsub.trans (compl_subset_compl.mpr inter_subset_left))]
  exact Topology.CWComplex.isClosed_closedCell

/-- Every nonempty open set in a finite-dimensional CW-complex has a nonempty
open part inside a compact closed cell. -/
theorem cw_finiteDimensional_baire [h : CWComplexSpace X] [hdim : FiniteDimensionalSpace X] :
    BaireSpace X := by
  classical
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  obtain ⟨D, hD⟩ := hdim.out
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun U hu ⟨x,hx⟩ ↦ ?_⟩
  let dims := {m : ℕ | ∃ j : cw.cell m, (U ∩ cwOpenCell m j).Nonempty}
  have hb : BddAbove dims :=
    ⟨D, fun m ⟨j,_⟩ ↦ not_lt.mp fun hgt ↦ (cw_coveringDimLe_isEmpty_cell_gt hD hgt).false j⟩
  have hne : dims.Nonempty := by
    have hcov : (⋃ n, ⋃ i : cw.cell n, cwOpenCell n i) = (univ : Set X) :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x :
      x ∈ ⋃ n, ⋃ i : cw.cell n, cwOpenCell n i)
    exact ⟨n, i, x, hx, hi⟩
  obtain ⟨i,hi⟩ := Nat.sSup_mem hne hb
  let V := U ∩ cwOpenCell (sSup dims) i
  have hv : IsOpen V := open_inter_of_max hu i fun m j hj ↦ le_csSup hb ⟨j,hj⟩
  have hs : V ⊆ cwClosedCell (sSup dims) i := inter_subset_right.trans
    (Topology.CWComplex.openCell_subset_closedCell _ _)
  have : CompactSpace (cwClosedCell (sSup dims) i) :=
    isCompact_iff_compactSpace.mp Topology.CWComplex.isCompact_closedCell
  have : LocallyCompactSpace V :=
    (IsOpenEmbedding.inclusion hs (hv.preimage continuous_subtypeVal)).locallyCompactSpace
  have : Nonempty V := hi.to_subtype
  obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen (fun n ↦ (ho n).preimage
    (continuous_subtypeVal (p := (· ∈ V)))) (fun n ↦
      (hd n).preimage hv.isOpenMap_subtypeVal)).nonempty
  exact ⟨y.val, y.property.1, mem_iInter.mpr (fun n ↦ mem_iInter.mp hy n)⟩

private theorem not_ccc_of_petals {ι : Type*} [Uncountable ι] (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hn : ∀ i, (U i).Nonempty)
    (hd : ∀ i j x, x ∈ U i → x ∈ U j → i = j) :
    ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  have hi : Function.Injective U := by
    intro i j he
    obtain ⟨x, hx⟩ := hn i
    exact hd i j x hx (he ▸ hx)
  have hc : (range U).Countable := by
    apply h
    · rintro _ ⟨i,rfl⟩
      exact ⟨ho i, hn i⟩
    · rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩ hne
      exact disjoint_left.mpr fun _ hx hy ↦ hne (congrArg U (hd i j _ hx hy))
  exact not_countable_univ (α := ι) (by simpa using hc.preimage hi)

open CWStar in
theorem uncountableStar_not_ccc :
    ¬∀ S : Set (Set UncountableStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  refine not_ccc_of_petals (ι := OmegaOne) _ isOpen_openSpoke
    (fun i ↦ ⟨_, ⟨1, zero_lt_one, le_rfl⟩, rfl⟩) ?_
  rintro i j _ ⟨r,rfl⟩ ⟨s,h⟩
  exact (pt.inj h).1

open Bouquet in
theorem uncountableBouquet_not_ccc :
    ¬∀ S : Set (Set UncountableBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  refine not_ccc_of_petals openPetal isOpen_openPetal
    (fun i ↦ ⟨_, ⟨1/2, by norm_num, by norm_num⟩, rfl⟩) ?_
  rintro i j _ ⟨r,rfl⟩ ⟨s,h⟩
  exact (pt.inj h).1

end TopologyByExample.CWComplexes
