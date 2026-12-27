/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.Bases

/-!
# A rigid family of real numbers

We list `𝔠` many different points of the unit interval in the order type of the cardinal `𝔠`, such
that no continuous function defined on a set of these points moves a point of the list to a later
one, apart from an initial segment of the list. The points are chosen by transfinite recursion: a
continuous function on a set of reals is determined by its restriction to a countable dense set, so
there are only `𝔠` many functions, and each new point avoids the values of the earlier functions at
the earlier points. This is the standard construction of a rigid set of reals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.MutualClosed

/-- The index set of the labels: a well-ordered set of cardinality `𝔠` whose proper initial segments
have smaller cardinality. -/
abbrev Idx : Type := (𝔠 : Cardinal.{0}).ord.ToType

theorem mk_idx : #Idx = 𝔠 := mk_ord_toType _

theorem mk_Iio_idx (i : Idx) : #(Iio i) < 𝔠 := by
  have h := mk_Iio_lt i (by rw [mk_idx]; simp)
  rwa [mk_idx] at h

theorem mk_Iic_idx (i : Idx) : #(Iic i) < 𝔠 := by
  rw [← insert_Iio]
  exact (mk_insert_le).trans_lt (add_lt_of_lt aleph0_le_continuum (mk_Iio_idx i)
    (one_lt_aleph0.trans_le aleph0_le_continuum))

instance : Nonempty Idx := by
  rw [← mk_ne_zero_iff, mk_idx]
  exact continuum_ne_zero

/-- Countably many labels have an upper bound. -/
theorem exists_bound {ι : Type} [Countable ι] (f : ι → Idx) : ∃ g, ∀ n, f n ≤ g := by
  have h2 : ℵ₀ < (𝔠 : Cardinal.{0}).ord.cof := by
    rw [← two_power_aleph0]
    exact lt_cof_ord_power le_rfl one_lt_two
  have h3 : ¬ IsCofinal (range f) := fun h ↦ by
    have h4 := (Order.cof_le h).trans (mk_range_le.trans mk_le_aleph0)
    rw [← Ordinal.cof_type, Ordinal.type_toType] at h4
    exact absurd h4 (not_le.2 h2)
  obtain ⟨g, hg⟩ := not_isCofinal_iff.1 h3
  exact ⟨g, fun n ↦ (hg _ (mem_range_self n)).le⟩

/-- The limit of the second coordinates of a sequence in the plane, where the first coordinates
converge to `x`. -/
noncomputable def limitAt (φ : ℕ → ℝ × ℝ) (x : ℝ) : ℝ :=
  limUnder (comap (fun n ↦ (φ n).1) (𝓝 x)) fun n ↦ (φ n).2

/-- The relation `G` is the graph of a function which is continuous on its domain. -/
@[expose] def IsGraph (G : Set (ℝ × ℝ)) : Prop :=
  ∀ p ∈ G, ∀ V ∈ 𝓝 p.2, ∀ᶠ x in 𝓝 p.1, ∀ y, (x, y) ∈ G → y ∈ V

/-- A continuous function on a set of reals is determined by countably many points of its
graph. -/
theorem IsGraph.exists_limitAt {G : Set (ℝ × ℝ)} (hG : IsGraph G) :
    ∃ φ : ℕ → ℝ × ℝ, ∀ p ∈ G, limitAt φ p.1 = p.2 := by
  rcases G.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ 0, fun p hp ↦ hp.elim⟩
  obtain ⟨D, hDG, hDc, hD⟩ :=
    (TopologicalSpace.IsSeparable.of_separableSpace G).exists_countable_dense_subset
  have hDne : D.Nonempty := by
    refine ne_empty_iff_nonempty.1 ?_
    rintro rfl
    simpa using hD hne.some_mem
  obtain ⟨φ, rfl⟩ := hDc.exists_eq_range hDne
  refine ⟨φ, fun p hp ↦ ?_⟩
  have : (comap (fun n ↦ (φ n).1) (𝓝 p.1)).NeBot := by
    refine comap_neBot fun U hU ↦ ?_
    obtain ⟨_, h1, n, rfl⟩ := mem_closure_iff_nhds.1 (hD hp) _ (continuous_fst.continuousAt hU)
    exact ⟨n, h1⟩
  refine Tendsto.limUnder_eq fun V hV ↦ ?_
  have h1 : ∀ᶠ n in comap (fun n ↦ (φ n).1) (𝓝 p.1), ∀ y, ((φ n).1, y) ∈ G → y ∈ V :=
    tendsto_comap.eventually (hG p hp V hV)
  exact h1.mono fun n hn ↦ hn _ (hDG (mem_range_self n))

private theorem exists_new (e : Idx → ℕ → ℝ × ℝ) (i : Idx) (f : ∀ j, j < i → ℝ) :
    ∃ x ∈ Icc (0 : ℝ) 1, ∀ j (hj : j < i), x ≠ f j hj ∧ ∀ k < i, x ≠ limitAt (e k) (f j hj) := by
  by_contra! h
  have h1 : Icc (0 : ℝ) 1 ⊆ (range fun j : Iio i ↦ f j.val j.property) ∪
      range fun q : Iio i × Iio i ↦ limitAt (e q.2.val) (f q.1.val q.1.property) := fun x hx ↦ by
    obtain ⟨j, hj, h2⟩ := h x hx
    by_cases h3 : x = f j hj
    · exact .inl ⟨⟨j, hj⟩, h3.symm⟩
    · obtain ⟨k, hk, h4⟩ := h2 h3
      exact .inr ⟨(⟨j, hj⟩, ⟨k, hk⟩), h4.symm⟩
  have h2 := mk_le_mk_of_subset h1
  rw [mk_Icc_real zero_lt_one] at h2
  refine absurd h2 (not_le.2 ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
    (mk_range_le.trans_lt (mk_Iio_idx i)) (mk_range_le.trans_lt ?_))))
  rw [mk_prod, Cardinal.lift_id]
  exact mul_lt_of_lt aleph0_le_continuum (mk_Iio_idx i) (mk_Iio_idx i)

/-- There are `𝔠` many labels in the unit interval such that a continuous function on a set of
labels moves only labels of an initial segment to later ones. -/
theorem exists_rigid : ∃ b : Idx → ℝ, Injective b ∧ (∀ i, b i ∈ Icc (0 : ℝ) 1) ∧
    ∀ G : Set (ℝ × ℝ), IsGraph G → ∃ g : Idx, ∀ i j, i < j → (b i, b j) ∈ G → j ≤ g := by
  have h1 : #Idx = #(ℕ → ℝ × ℝ) := by simp [mk_real]
  obtain ⟨e⟩ := Cardinal.eq.1 h1
  choose! F hF hF' using exists_new e
  let b : Idx → ℝ := WellFoundedLT.fix fun i f ↦ F i f
  have hb (i : Idx) : b i = F i fun j _ ↦ b j := WellFoundedLT.fix_eq _ i
  have hnew (i j : Idx) (hj : j < i) : b i ≠ b j ∧ ∀ k < i, b i ≠ limitAt (e k) (b j) := by
    have h := hF' i (fun j _ ↦ b j) j hj
    rwa [← hb] at h
  refine ⟨b, fun i j hij ↦ ?_, fun i ↦ hb i ▸ hF _ _, fun G hG ↦ ?_⟩
  · rcases lt_trichotomy i j with h | h | h
    · exact ((hnew j i h).1 hij.symm).elim
    · exact h
    · exact ((hnew i j h).1 hij).elim
  · obtain ⟨φ, hφ⟩ := hG.exists_limitAt
    obtain ⟨g, rfl⟩ := e.surjective φ
    refine ⟨g, fun i j hij hm ↦ ?_⟩
    by_contra! h
    exact (hnew j i hij).2 g h (hφ _ hm).symm

/-- The labels can be divided into countably many classes which are all unbounded. -/
theorem exists_classes (S : Type) [Countable S] [Nonempty S] :
    ∃ c : Idx → S, ∀ s g, ∃ i, g < i ∧ c i = s := by
  have h1 : #Idx = #(Idx × S) := by
    rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_idx, mul_eq_left aleph0_le_continuum
      (mk_le_aleph0.trans aleph0_le_continuum) (mk_ne_zero _)]
  obtain ⟨e⟩ := Cardinal.eq.1 h1
  refine ⟨fun i ↦ (e i).2, fun s g ↦ ?_⟩
  by_contra! h
  have h2 : Injective fun i : Idx ↦ (⟨e.symm (i, s), by
      by_contra h3
      exact h _ (not_le.1 h3) (by simp)⟩ : Iic g) := fun i j hij ↦ by
    simpa using hij
  have h3 := mk_le_of_injective h2
  rw [mk_idx] at h3
  exact absurd h3 (not_le.2 (mk_Iic_idx g))

end TopologyByExample.OpenProblems.Resolved.MutualClosed
