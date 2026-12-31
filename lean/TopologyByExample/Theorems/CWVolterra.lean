/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedCategory
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Volterra properties and category for CW-complexes

Take two disjoint sequences of radii tending to one. The corresponding
shells in the open cells accumulate at every attaching point. Adjoining
the ambient interiors of the cells to each system of shells gives two
dense Gδ sets whose intersection detects the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

section Cells

variable [T2Space X] [cw : CWComplex (univ : Set X)]

/-- Assembling σ-compact pieces cell by cell gives an Fσ set.
The compact pieces at a fixed index have closed union by the weak topology. -/
private theorem gdelta_of_pieces (P : (Σ n, cw.cell n) → Set X)
    (hp : ∀ c, P c ⊆ cwOpenCell c.1 c.2) (hs : ∀ c, IsSigmaCompact (P c)) :
    IsGδ (⋃ c, P c)ᶜ := by
  choose K hk hcov using hs
  let D (k : ℕ) := ⋃ c, K c k
  have hsub (c : Σ n, cw.cell n) (k) : K c k ⊆ cwOpenCell c.1 c.2 :=
    (subset_iUnion (K c) k).trans ((hcov c).subset.trans (hp c))
  have hcl (k) : IsClosed (D k) := by
    refine CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
      (subset_univ _) fun n _ i ↦ Or.inl ?_
    have he : D k ∩ cwOpenCell n i = K ⟨n, i⟩ k := by
      apply Subset.antisymm
      · rintro x ⟨hx, hi⟩
        obtain ⟨c, hc⟩ := mem_iUnion.mp hx
        have heq : c = ⟨n, i⟩ := by
          by_contra hn
          exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ c)
            (mem_univ (⟨n, i⟩ : Σ m, cw.cell m)) hn) (hsub c k hc) hi
        exact heq ▸ hc
      · exact fun _ hx ↦ ⟨mem_iUnion.mpr ⟨⟨n, i⟩, hx⟩, hsub ⟨n, i⟩ k hx⟩
    rw [he]
    exact (hk _ _).isClosed
  have heq : (⋃ k, D k) = ⋃ c, P c := by
    unfold D
    rw [iUnion_comm]
    simp_rw [hcov]
  rw [← heq, compl_iUnion]
  exact IsGδ.iInter fun k ↦ (hcl k).isOpen_compl.isGδ

/-- Keep the points whose unique parameter in an open ball has norm in R. -/
private def shells (cw : CWComplex (univ : Set X)) (R : Set ℝ) : Set X :=
  (⋃ c : Σ n, cw.cell n, cw.map c.1 c.2 ''
    (ball 0 1 ∩ (fun v ↦ ‖v‖) ⁻¹' Rᶜ))ᶜ

omit [T2Space X] in
private theorem mem_shells {R : Set ℝ} {n : ℕ} (i : cw.cell n) {u : Fin n → ℝ}
    (hu : u ∈ ball 0 1) : cw.map n i u ∈ shells cw R ↔ ‖u‖ ∈ R := by
  constructor
  · intro hx
    by_contra hn
    exact hx (mem_iUnion.mpr ⟨⟨n, i⟩, u, ⟨hu, hn⟩, rfl⟩)
  intro hr hx
  obtain ⟨c, hc⟩ := mem_iUnion.mp hx
  have heq : c = ⟨n, i⟩ := by
    by_contra hn
    apply disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ c)
      (mem_univ (⟨n, i⟩ : Σ m, cw.cell m)) hn) _ (mem_image_of_mem _ hu)
    exact image_mono inter_subset_left hc
  subst c
  obtain ⟨v, ⟨hv, hbad⟩, he⟩ := hc
  have h : v = u := (cw.map n i).injOn (by rwa [cw.source_eq]) (by rwa [cw.source_eq]) he
  exact hbad (h.symm ▸ hr)

private theorem shells_gdelta {R : Set ℝ} (hr : IsClosed R) : IsGδ (shells cw R) := by
  refine gdelta_of_pieces _ (fun _ ↦ image_mono inter_subset_left) fun c ↦ ?_
  let B := ball (0 : Fin c.1 → ℝ) 1 ∩ (fun v ↦ ‖v‖) ⁻¹' Rᶜ
  have ho : IsOpen B := isOpen_ball.inter (hr.isOpen_compl.preimage continuous_norm)
  have : LocallyCompactSpace B := ho.isOpenEmbedding_subtypeVal.locallyCompactSpace
  have hs : IsSigmaCompact B := isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
  exact hs.image_of_continuousOn
    ((cw.continuousOn c.1 c.2).mono (inter_subset_left.trans ball_subset_closedBall))

private theorem open_trace {U : Set X} (ho : IsOpen U)
    (h : ∀ (n) (i : cw.cell n) (v : Fin n → ℝ), v ∈ closedBall 0 1 →
      cw.map n i v ∈ U → v ∈ ball 0 1)
    {n : ℕ} (i : cw.cell n) : IsOpen (U ∩ cwOpenCell n i) := by
  rw [cw_isOpen_iff_preimage_closedBall]
  intro m j
  by_cases he : (⟨m, j⟩ : Σ k, cw.cell k) = ⟨n, i⟩
  · obtain rfl : m = n := congrArg Sigma.fst he
    obtain rfl : j = i := by simpa using he
    suffices (fun v : closedBall (0 : Fin m → ℝ) 1 ↦ cw.map m j v.val) ⁻¹'
        (U ∩ cwOpenCell m j) = (fun v : closedBall (0 : Fin m → ℝ) 1 ↦
          cw.map m j v.val) ⁻¹' U by
      rw [this]
      exact ho.preimage (cw.continuousOn _ _).domRestrict
    exact Subset.antisymm (preimage_mono inter_subset_left)
      (fun v hv ↦ ⟨hv, mem_image_of_mem _ (h m j v.val v.prop hv)⟩)
  have hd := cw.pairwiseDisjoint' (mem_univ (⟨m, j⟩ : Σ k, cw.cell k))
    (mem_univ (⟨n, i⟩ : Σ k, cw.cell k)) he
  suffices (fun v : closedBall (0 : Fin m → ℝ) 1 ↦ cw.map m j v.val) ⁻¹'
      (U ∩ cwOpenCell n i) = ∅ from this.symm ▸ isOpen_empty
  exact eq_empty_of_forall_notMem fun v hv ↦ disjoint_left.mp hd
    (mem_image_of_mem _ (h m j v.val v.prop hv.1)) hv.2

/-- The shells accumulate at every point of attachment. Any open set
that misses them therefore splits into ambient open pieces of cells. -/
private theorem dense_shells {r : ℕ → ℝ} (hr : ∀ k, r k ∈ Ico 0 1)
    (ht : Tendsto r atTop (𝓝 1)) :
    Dense (shells cw (insert 1 (range r)) ∪ ⋃ n, ⋃ i : cw.cell n, interior (cwOpenCell n i)) := by
  apply dense_iff_inter_open.mpr
  intro U ho hne
  by_cases hm : (U ∩ shells cw (insert 1 (range r))).Nonempty
  · obtain ⟨x, hx, hs⟩ := hm
    exact ⟨x, hx, Or.inl hs⟩
  have h (n) (i : cw.cell n) (v : Fin n → ℝ) (hv : v ∈ closedBall 0 1)
      (hu : cw.map n i v ∈ U) : v ∈ ball 0 1 := by
    by_contra hnb
    have he : ‖v‖ = 1 := le_antisymm (by simpa using hv) (by simpa using hnb)
    let f := fun k ↦ r k • v
    have hf (k) : ‖f k‖ = r k := by
      simp only [f, norm_smul, Real.norm_eq_abs, he, mul_one, abs_of_nonneg (hr k).1]
    have hb (k) : f k ∈ ball 0 1 := by simpa [hf k] using (hr k).2
    have ht' : Tendsto f atTop (𝓝 v) := by
      simpa only [one_smul] using ht.smul (tendsto_const_nhds (x := v))
    have hg := (cw.continuousOn n i v hv).tendsto.comp
      (tendsto_nhdsWithin_iff.mpr ⟨ht',
        (Eventually.of_forall fun k ↦ ball_subset_closedBall (hb k))⟩)
    obtain ⟨k, hk⟩ := (hg.eventually (ho.mem_nhds hu)).exists
    exact hm ⟨_, hk, (mem_shells i (hb k)).mpr (Or.inr ⟨k, (hf k).symm⟩)⟩
  obtain ⟨x, hx⟩ := hne
  have hc : (⋃ k, ⋃ i : cw.cell k, cwOpenCell k i) = (univ : Set X) :=
    CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hc.symm ▸ mem_univ x :
    x ∈ ⋃ k, ⋃ i : cw.cell k, cwOpenCell k i)
  exact ⟨x, hx, Or.inr (mem_iUnion₂.mpr ⟨n, i,
    interior_maximal inter_subset_right (open_trace ho h i) ⟨hx, hi⟩⟩)⟩

private theorem exists_radii : ∃ r : ℕ → ℝ, StrictMono r ∧ (∀ k, r k ∈ Ico 0 1) ∧
    Tendsto r atTop (𝓝 1) := by
  let r := fun k : ℕ ↦ 1 - (1 / 2 : ℝ) ^ (k + 1)
  have h (k : ℕ) : 0 < (1 / 2 : ℝ) ^ (k + 1) := by positivity
  refine ⟨r, strictMono_nat_of_lt_succ fun k ↦ ?_, fun k ↦ ?_, ?_⟩
  · unfold r
    rw [pow_succ _ (k + 1)]
    linarith [h k]
  · exact ⟨sub_nonneg.mpr (pow_le_one₀ (by norm_num) (by norm_num)), sub_lt_self _ (h k)⟩
  have ht : Tendsto (fun k : ℕ ↦ (1 / 2 : ℝ) ^ (k + 1)) atTop (𝓝 0) :=
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp
      (tendsto_atTop_mono (fun k ↦ Nat.le_succ k) tendsto_id)
  simpa only [sub_zero] using ht.const_sub 1

/-- Two dense Gδ sets meet precisely in the union of the ambient interiors
of the open cells. -/
theorem cw_dense_gdelta_inter_cell_interiors :
    ∃ A B : Set X, Dense A ∧ IsGδ A ∧ Dense B ∧ IsGδ B ∧
      A ∩ B = ⋃ n, ⋃ i : cw.cell n, interior (cwOpenCell n i) := by
  obtain ⟨r, hr, hm, ht⟩ := exists_radii
  let O := ⋃ n, ⋃ i : cw.cell n, interior (cwOpenCell n i)
  have ho : IsOpen O := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_interior
  let R (b : ℕ) := insert (1 : ℝ) (range fun k : ℕ ↦ r (2 * k + b))
  have ha (b : ℕ) : Dense (shells cw (R b) ∪ O) ∧ IsGδ (shells cw (R b) ∪ O) := by
    have h : Tendsto (fun k : ℕ ↦ r (2 * k + b)) atTop (𝓝 1) :=
      ht.comp (tendsto_atTop_mono (fun k ↦ (by omega : k ≤ 2 * k + b)) tendsto_id)
    exact ⟨dense_shells (fun k ↦ hm _) h, (shells_gdelta h.isCompact_insert_range.isClosed).union
      ho.isGδ⟩
  refine ⟨_, _, (ha 0).1, (ha 0).2, (ha 1).1, (ha 1).2, Subset.antisymm ?_
    (subset_inter subset_union_right subset_union_right)⟩
  rintro x ⟨h₀, h₁⟩
  by_contra hx
  have hc : (⋃ k, ⋃ i : cw.cell k, cwOpenCell k i) = (univ : Set X) :=
    CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
  obtain ⟨n, i, u, hu, rfl⟩ := mem_iUnion₂.mp (hc.symm ▸ mem_univ x :
    x ∈ ⋃ k, ⋃ i : cw.cell k, cwOpenCell k i)
  have he : ‖u‖ ≠ 1 := (show ‖u‖ < 1 by simpa using hu).ne
  obtain ⟨k, hk⟩ := ((mem_shells i hu).mp (h₀.resolve_right hx)).resolve_left he
  obtain ⟨l, hl⟩ := ((mem_shells i hu).mp (h₁.resolve_right hx)).resolve_left he
  have : 2 * k + 0 = 2 * l + 1 := hr.injective (hk.trans hl.symm)
  omega

end Cells

/-- In a CW-complex the Volterra property implies the Baire property. -/
theorem cw_baire_of_volterra [h : CWComplexSpace X] (hv : VolterraSpace X) : BaireSpace X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  obtain ⟨A, B, ha, ha', hb, hb', he⟩ := cw_dense_gdelta_inter_cell_interiors (X := X)
  exact cw_baire_iff_dense_cell_interiors.mpr (he ▸ hv A B ha ha' hb hb')

/-- A weakly Volterra CW-complex is of second category. -/
theorem cw_secondCategory_of_weaklyVolterra [h : CWComplexSpace X] (hv : WeaklyVolterraSpace X) :
    ¬ IsMeagre (univ : Set X) := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  obtain ⟨A, B, ha, ha', hb, hb', he⟩ := cw_dense_gdelta_inter_cell_interiors (X := X)
  obtain ⟨x, hx⟩ := hv A B ha ha' hb hb'
  rw [he] at hx
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
  intro hm
  exact nowhereLocallyCompactSpace_iff_no_compact_nhds.mp
    (cw_isMeagre_iff_nowhereLocallyCompact.mp hm) x
    ⟨cwClosedCell n i, mem_of_superset (mem_interior_iff_mem_nhds.mp hi)
      (CWComplex.openCell_subset_closedCell _ _), CWComplex.isCompact_closedCell⟩

end TopologyByExample.CWComplexes
