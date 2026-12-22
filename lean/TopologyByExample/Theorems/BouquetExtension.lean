/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.PeanoRecognition
public import TopologyByExample.Spaces.BouquetCore

/-!
# Extending maps into a finite bouquet

A finite bouquet embeds in a product of circles as the tuples with at most one
coordinate different from the basepoint. Extend each coordinate to the ambient
space. The open sets where a given coordinate is strictly farther from the
basepoint than every other coordinate are pairwise disjoint. Extend a second
time, prescribing the basepoint outside these sets. Now all values belong to
the bouquet, including when the family of circles is empty.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Function Set Topology

namespace TopologyByExample.GraphRecognition

variable {ι K A : Type*} [TopologicalSpace K] [TopologicalSpace A]

open Bouquet

private def coordinates (x : Bouquet ι) (i : ι) : Circle := retractCircle i x

private theorem coordinate_ne_one {i : ι} {x : Bouquet ι} (h : coordinates x i ≠ 1) :
    ∃ r, x = pt i r := by
  classical
  cases x with
  | center => exact (h rfl).elim
  | pt j r =>
    by_cases he : j = i
    · exact ⟨r, by rw [he]⟩
    exact (h (by simp [coordinates, retractCircle, he])).elim

private theorem unique_coordinate {x : Bouquet ι} {i j : ι}
    (hi : coordinates x i ≠ 1) (hj : coordinates x j ≠ 1) : i = j := by
  obtain ⟨r, hr⟩ := coordinate_ne_one hi
  obtain ⟨s, hs⟩ := coordinate_ne_one hj
  exact (pt.inj (hr.symm.trans hs)).1

private theorem coordinates_embedding [Finite ι] :
    IsEmbedding (coordinates : Bouquet ι → ι → Circle) := by
  have := compactSpace (ι := ι)
  have hcont : Continuous (coordinates : Bouquet ι → ι → Circle) :=
    continuous_pi continuous_retractCircle
  have hpt (i : ι) (r : Ioo (0 : ℝ) 1) :
      coordinates (pt i r) i = Circle.exp (2 * Real.pi * r.val) := by
    simp [coordinates, retractCircle]
  refine (hcont.isClosedEmbedding ?_).isEmbedding
  intro x y heq
  cases x with
  | center =>
    cases y with
    | center => rfl
    | pt j s =>
      exact (circle_exp_two_pi_ne_one s.property.1 s.property.2
        ((hpt j s).symm.trans (congrFun heq j).symm)).elim
  | pt i r =>
    have hr : coordinates (pt i r) i ≠ 1 := by
      rw [hpt]
      exact circle_exp_two_pi_ne_one r.property.1 r.property.2
    obtain ⟨s, rfl⟩ := coordinate_ne_one (x := y) (i := i) (heq ▸ hr)
    have h := congrFun heq i
    rw [hpt, hpt] at h
    exact congrArg (pt i) (Subtype.ext (circle_exp_two_pi_injOn r.property s.property h))

private theorem coordinates_range (v : ι → Circle)
    (h : ∀ i j, v i ≠ 1 → v j ≠ 1 → i = j) : v ∈ range coordinates := by
  by_cases hv : ∃ i, v i ≠ 1
  · obtain ⟨i, hi⟩ := hv
    refine ⟨petalCircle i (v i), funext fun j ↦ ?_⟩
    by_cases he : i = j
    · subst j
      exact retractCircle_petalCircle_self i (v i)
    exact (retractCircle_petalCircle_ne he (v i)).trans
      (not_ne_iff.mp (fun hj ↦ he (h i j hi hj))).symm
  push Not at hv
  exact ⟨center, funext fun i ↦ (hv i).symm⟩

private theorem restrict_coordinate [NormalSpace K] [DimAtMostOneSpace K]
    {F U : Set K} (hF : IsClosed F) (hU : IsOpen U) (p : C(K, Circle))
    (hs : ∀ x ∈ F, p x ≠ 1 → x ∈ U) :
    ∃ g : C(K, Circle), (∀ x ∈ F, g x = p x) ∧ ∀ x ∉ U, g x = 1 := by
  classical
  let v := F.piecewise p (fun _ ↦ (1 : Circle))
  have hv (x : K) (hx : x ∈ F) : v x = p x := piecewise_eq_of_mem _ _ _ hx
  have hu (x : K) (hx : x ∉ U) : v x = 1 := by
    by_cases h : x ∈ F
    · exact (hv x h).trans (not_ne_iff.mp (fun hn ↦ hx (hs x h hn)))
    exact piecewise_eq_of_notMem _ _ _ h
  have hc : ContinuousOn v (F ∪ Uᶜ) :=
    (continuousOn_union_iff_of_isClosed hF hU.isClosed_compl).mpr
      ⟨p.continuous.continuousOn.congr hv, continuousOn_const.congr hu⟩
  obtain ⟨g, hg⟩ := PolishSpaces.circle_extension
    (hF.union hU.isClosed_compl).isClosedEmbedding_subtypeVal
    ⟨(F ∪ Uᶜ).domRestrict v, hc.domRestrict⟩
  have h (x : K) (hx : x ∈ F ∪ Uᶜ) : g x = v x := hg ⟨x, hx⟩
  exact ⟨g, fun x hx ↦ (h x (.inl hx)).trans (hv x hx),
    fun x hx ↦ (h x (.inr hx)).trans (hu x hx)⟩

/-- A finite bouquet of circles is an extension target for normal spaces of
covering dimension at most one. -/
theorem finite_bouquet_extension [Finite ι] [NormalSpace K] [DimAtMostOneSpace K]
    {e : A → K} (he : IsClosedEmbedding e) (f : C(A, Bouquet ι)) :
    ∃ g : C(K, Bouquet ι), ∀ a, g (e a) = f a := by
  choose p hp using fun i : ι ↦ PolishSpaces.circle_extension he
    (⟨retractCircle i ∘ f, (continuous_retractCircle i).comp f.continuous⟩ : C(A, Circle))
  have hp' (i : ι) (a : A) : p i (e a) = coordinates (f a) i := hp i a
  let d (i : ι) (x : K) := dist (p i x) 1
  have hd (i : ι) : Continuous (d i) := (p i).continuous.dist continuous_const
  let U (i : ι) := ⋂ j : {j : ι // j ≠ i}, {x | d j x < d i x}
  have hopen (i : ι) : IsOpen (U i) :=
    isOpen_iInter_of_finite fun j ↦ isOpen_lt (hd j) (hd i)
  have hs (i : ι) (x : K) (hx : x ∈ range e) (hn : p i x ≠ 1) : x ∈ U i := by
    obtain ⟨a, rfl⟩ := hx
    refine mem_iInter.mpr fun j ↦ ?_
    have hj : p j (e a) = 1 := by
      by_contra h
      rw [hp'] at hn h
      exact j.property (unique_coordinate h hn)
    change dist (p j (e a)) 1 < dist (p i (e a)) 1
    rw [hj, dist_self]
    exact dist_pos.mpr hn
  choose q hq hq' using fun i ↦
    restrict_coordinate he.isClosed_range (hopen i) (p i) (hs i)
  have hmem (x : K) : (fun i ↦ q i x) ∈ range coordinates := by
    apply coordinates_range
    intro i j hi hj
    have hui : x ∈ U i := by_contra fun h ↦ hi (hq' i x h)
    have huj : x ∈ U j := by_contra fun h ↦ hj (hq' j x h)
    by_contra h
    exact lt_asymm (show d j x < d i x from mem_iInter.mp hui ⟨j, Ne.symm h⟩)
      (mem_iInter.mp huj ⟨i, h⟩)
  choose g hg using fun x ↦ show ∃ y, coordinates y = fun i ↦ q i x from hmem x
  have hc : Continuous g := by
    rw [coordinates_embedding.continuous_iff]
    exact (continuous_pi fun i ↦ (q i).continuous).congr fun x ↦ (hg x).symm
  refine ⟨⟨g, hc⟩, fun a ↦ coordinates_embedding.injective ?_⟩
  change coordinates (g (e a)) = coordinates (f a)
  rw [hg]
  exact funext fun i ↦ (hq i _ (mem_range_self a)).trans (hp' i a)

/-- A map from a closed subspace of a compact Hausdorff space of dimension
at most one to a bouquet of finitely many circles extends to the whole space. -/
theorem bouquet_extension [CompactSpace K] [T2Space K] [DimAtMostOneSpace K]
    {e : A → K} (he : IsClosedEmbedding e) {n : ℕ} (f : C(A, Bouquet (Fin n))) :
    ∃ g : C(K, Bouquet (Fin n)), ∀ a, g (e a) = f a :=
  finite_bouquet_extension he f

end TopologyByExample.GraphRecognition
