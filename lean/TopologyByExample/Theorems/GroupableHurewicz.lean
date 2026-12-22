/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczGroupable
public import TopologyByExample.Theorems.LuzinSets
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.HurewiczGroupable

/-!
# Bounded covers from groupable ω-subcovers

An ω-Menger space with groupable ω-subcovers has bounded selections from every sequence of
countable open covers. A subset of a separable metric space with this bounding property and dense
complement is meagre, so Luzin sets of reals which are ω-Menger do not have groupable ω-subcovers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- An ω-cover listed as a sequence has finite blocks of indices, the `m`th beyond `m`, such that
every finite set lies in one member of each sufficiently late block. -/
theorem OmegaChooseGroupable.exists_blocks (hg : OmegaChooseGroupable X) {w : ℕ → Set X}
    (hw : range w ∈ omegaCovers X) : ∃ J : ℕ → Finset ℕ, (∀ m, ∀ j ∈ J m, m ≤ j) ∧
      ∀ s : Finset X, ∀ᶠ m in atTop, ∃ j ∈ J m, (s : Set X) ⊆ w j := by
  classical
  obtain ⟨A, hA, -, B, hB, hd, hBA, he⟩ := hg _ hw
  have hA' : ∀ u ∈ A, ∃ j, w j = u := fun u hu ↦ hA hu
  choose! e hew using hA'
  have hmem {n u} (hu : u ∈ B n) : w (e u) = u := hew u (hBA ▸ mem_iUnion.mpr ⟨n, hu⟩)
  have hlate (m : ℕ) : ∃ n ≥ m, ∀ u ∈ B n, m ≤ e u := by
    have h1 : ∀ᶠ n in atTop, ∀ j ∈ Iio m, w j ∉ B n := by
      refine (eventually_all_finite (finite_Iio m)).mpr fun j _ ↦ ?_
      by_cases hj : ∃ n, w j ∈ B n
      · obtain ⟨n, hn⟩ := hj
        filter_upwards [eventually_gt_atTop n] with i hi hi'
        exact Set.disjoint_left.mp (hd hi.ne) hn hi'
      · exact Eventually.of_forall fun n hn ↦ hj ⟨n, hn⟩
    obtain ⟨n, hn, hmn⟩ := (h1.and (eventually_ge_atTop m)).exists
    refine ⟨n, hmn, fun u hu ↦ not_lt.mp fun hlt ↦ hn (e u) hlt ?_⟩
    rwa [hmem hu]
  choose ν hν hνe using hlate
  refine ⟨fun m ↦ (hB (ν m)).1.toFinset.image e, fun m j hj ↦ ?_, fun s ↦ ?_⟩
  · obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp hj
    exact hνe m u ((hB (ν m)).1.mem_toFinset.mp hu)
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (he s)
    filter_upwards [eventually_ge_atTop N] with m hm
    obtain ⟨u, hu, hsu⟩ := hN (ν m) (hm.trans (hν m))
    exact ⟨e u, Finset.mem_image_of_mem e ((hB (ν m)).1.mem_toFinset.mpr hu), (hmem hu).symm ▸ hsu⟩

/-- In an ω-Menger space with groupable ω-subcovers, finite initial parts of countable open covers
can be chosen so that every point is covered in all sufficiently late rounds. -/
theorem OmegaChooseGroupable.boundedCovers (hg : OmegaChooseGroupable X)
    (hm : CoverGames.Wins .omega .fin .sequence X) : BoundedCovers X := by
  classical
  intro U ho hc
  let V (m i : ℕ) : Set X := ⋃ j ∈ Finset.range (i + 1), U m j
  have hV {m i x} : x ∈ V m i ↔ ∃ j ≤ i, x ∈ U m j := by
    simp only [V, mem_iUnion₂, Finset.mem_range, Nat.lt_succ_iff, exists_prop]
  have hVm (m : ℕ) : Monotone (V m) := fun i j hij x hx ↦ by
    obtain ⟨l, hl, hx⟩ := hV.mp hx
    exact hV.mpr ⟨l, hl.trans hij, hx⟩
  have hVo (m i : ℕ) : IsOpen (V m i) := isOpen_biUnion fun j _ ↦ ho m j
  by_cases hfull : ∀ m, ∃ i, V m i = univ
  · choose b hb using hfull
    exact ⟨b, fun x ↦ Eventually.of_forall fun m ↦ hV.mp (hb m ▸ mem_univ x)⟩
  push Not at hfull
  obtain ⟨m₀, hm₀⟩ := hfull
  -- common refinements of the covers up to round `m₀ + m`
  let W (m i : ℕ) : Set X := ⋂ l ∈ Finset.range (m₀ + m + 1), V l i
  have hW {m i x} : x ∈ W m i ↔ ∀ l ≤ m₀ + m, x ∈ V l i := by
    simp only [W, mem_iInter₂, Finset.mem_range, Nat.lt_succ_iff]
  have hWm (m : ℕ) : Monotone (W m) := fun i j hij x hx ↦
    hW.mpr fun l hl ↦ hVm l hij (hW.mp hx l hl)
  have hWo (m i : ℕ) : IsOpen (W m i) := isOpen_biInter_finset fun l _ ↦ hVo l i
  have hWu (m i : ℕ) : W m i ≠ univ := fun h ↦
    hm₀ i (eq_univ_of_forall fun x ↦ hW.mp (h ▸ mem_univ x) m₀ (Nat.le_add_right _ _))
  have hWc (m : ℕ) (s : Set X) (hs : s.Finite) : ∃ i, s ⊆ W m i := by
    choose f hf using hc
    let g (x : X) : ℕ := (Finset.range (m₀ + m + 1)).sup fun l ↦ f l x
    refine ⟨hs.toFinset.sup g, fun x hx ↦ hW.mpr fun l hl ↦ hV.mpr ⟨f l x, ?_, hf l x⟩⟩
    exact (Finset.le_sup (f := fun l ↦ f l x) (Finset.mem_range.mpr (Nat.lt_succ_of_le hl))).trans
      (Finset.le_sup (f := g) (hs.mem_toFinset.mpr hx))
  -- one member per round suffices, as the refinements increase
  obtain ⟨F, -, hF⟩ := hm.out
  obtain ⟨hsel, hcov⟩ := hF (fun m ↦ range (W m)) fun m ↦
    ⟨range_nonempty _, forall_mem_range.mpr (hWo m), fun _ ⟨i, hi⟩ ↦ hWu m i hi, fun s hs ↦ by
      obtain ⟨i, hi⟩ := hWc m s hs
      exact ⟨_, mem_range_self i, hi⟩⟩
  have hk (m : ℕ) : ∃ k, ∀ u ∈ F (fun m ↦ range (W m)) m, u ⊆ W m k := by
    choose! g hg using (hsel m).1
    obtain ⟨k, hk⟩ := (Set.Finite.image g (hsel m).2).bddAbove
    exact ⟨k, fun u hu ↦ (hg hu).symm.subset.trans (hWm m (hk (mem_image_of_mem g hu)))⟩
  choose k hk using hk
  let w (m : ℕ) : Set X := W m (k m)
  have hw : range w ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset (forall_mem_range.mpr fun m ↦ hWo _ _)
      (fun ⟨m, h⟩ ↦ hWu _ _ h) fun s ↦ ?_
    obtain ⟨u, hu, hsu⟩ := hcov s s.finite_toSet
    obtain ⟨m, hm⟩ := mem_iUnion.mp hu
    exact ⟨w m, mem_range_self m, hsu.trans (hk m u hm)⟩
  -- a sufficiently late block uses late rounds only
  obtain ⟨J, hJ, he⟩ := hg.exists_blocks hw
  refine ⟨fun l ↦ (J (l - m₀)).sup k, fun x ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he {x})
  filter_upwards [eventually_ge_atTop (m₀ + N)] with l hl
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le ((Nat.le_add_right m₀ N).trans hl)
  obtain ⟨j, hj, hxj⟩ := hN m (Nat.le_of_add_le_add_left hl)
  have hx : x ∈ W j (k j) := hxj (by simp)
  have hxV := hW.mp hx (m₀ + m) (Nat.add_le_add_left (hJ m j hj) m₀)
  rw [Nat.add_sub_cancel_left]
  exact hV.mp (hVm _ (Finset.le_sup (f := k) hj) hxV)

/-- A subset of a separable metric space with dense complement is meagre if it has bounded
selections from countable open covers. -/
theorem BoundedCovers.isMeagre {Y : Type*} [MetricSpace Y] [SecondCountableTopology Y]
    {L : Set Y} (hd : Dense Lᶜ) (h : BoundedCovers L) : IsMeagre L := by
  rcases isEmpty_or_nonempty Y with hY | hY
  · rw [eq_empty_of_isEmpty L]
    exact IsMeagre.empty
  have : Nonempty (Lᶜ : Set Y) := hd.nonempty.to_subtype
  obtain ⟨d, hdd⟩ := TopologicalSpace.exists_dense_seq (Lᶜ : Set Y)
  have hdY : Dense (range fun n ↦ (d n : Y)) :=
    hd.denseRange_subtypeVal.comp hdd continuous_subtypeVal
  -- every point of the sequence occurs in arbitrarily late rounds
  let p (m : ℕ) : Y := d m.unpair.1
  let r (i : ℕ) : ℝ := 1 / ((i : ℝ) + 1)
  have hr (i : ℕ) : 0 < r i := by positivity
  obtain ⟨b, hb⟩ := h (fun m i ↦ {x : L | r i < dist x.val (p m)})
    (fun m i ↦ isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const))
    fun m x ↦ exists_nat_one_div_lt (dist_pos.mpr fun he ↦
      (d m.unpair.1).property (show (d m.unpair.1 : Y) ∈ L from
        (show x.val = d m.unpair.1 from he) ▸ x.property))
  let E (M : ℕ) : Set Y := {y | ∀ m ≥ M, r (b m) ≤ dist y (p m)}
  have hE (M : ℕ) : IsNowhereDense (E M) := by
    have hcl : IsClosed (E M) := by
      simp only [E, ofPred_forall]
      exact isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦
        isClosed_le continuous_const (continuous_id.dist continuous_const)
    refine hcl.isNowhereDense_iff.mpr (interior_eq_empty_iff_dense_compl.mpr (hdY.mono ?_))
    rintro _ ⟨n, rfl⟩ hn
    have := hn (Nat.pair n M) (Nat.right_le_pair n M)
    simp only [p, Nat.unpair_pair, dist_self] at this
    exact (hr _).not_ge this
  refine (isMeagre_iUnion fun M ↦ (hE M).isMeagre).mono fun x hx ↦ ?_
  obtain ⟨M, hM⟩ := eventually_atTop.mp (hb ⟨x, hx⟩)
  refine mem_iUnion.mpr ⟨M, fun m hm ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := hM m hm
  exact (one_div_le_one_div_of_le (by positivity) (by gcongr)).trans
    (show r i < dist x (p m) from hxi).le

/-- An ω-Menger Luzin set of reals does not have groupable ω-subcovers. -/
theorem not_omegaChooseGroupable_of_isLuzinSet {L : Set ℝ} (hL : IsLuzinSet L)
    (hm : CoverGames.Wins .omega .fin .sequence L) : ¬OmegaChooseGroupable L := fun h ↦ by
  have := hL.countable_inter L ((h.boundedCovers hm).isMeagre (LuzinRealSubsets.dense_compl hL))
  exact hL.not_countable (by rwa [inter_self] at this)

end TopologyByExample.SelectionPrinciples
