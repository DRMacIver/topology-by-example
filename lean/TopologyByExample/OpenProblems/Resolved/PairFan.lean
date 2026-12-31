/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.Metrizable.Urysohn
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A finite-fibre quotient containing a sequential fan

An isolated term in row k occurs in several convergent sequences. Their limits
are themselves the isolated terms of a sequence converging to the apex. Each
row then converges to the apex too. A compact-covering map with compact fibres
would give countably many tests at the apex, contradicting a diagonal choice.
The quotient is T₁ but not Hausdorff, since each row has
infinitely many limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.PairFan

open Function SpmAndArxivSurveys
open scoped _root_.OnePoint

private abbrev Source :=
  OnePoint (ℕ × ℕ) ⊕ (ℕ × ℕ) × OnePoint ℕ

private inductive Target
  | top
  | mid (k m : ℕ)
  | leaf (k n : ℕ)

open Target

private def label : Source → Target
  | .inl z => z.elim top (fun p ↦ mid p.1 p.2)
  | .inr (p, z) => z.elim (mid p.1 p.2) (fun n ↦ leaf p.1 (p.2 + n))

private instance : TopologicalSpace Target :=
  TopologicalSpace.coinduced label inferInstance

private theorem quotient : IsQuotientMap label := by
  refine ⟨⟨rfl⟩, ?_⟩
  rintro (_ | ⟨k, m⟩ | ⟨k, n⟩)
  · exact ⟨.inl ∞, rfl⟩
  · exact ⟨.inl ↑(k, m), rfl⟩
  · exact ⟨.inr ((k, n), ↑(0 : ℕ)), rfl⟩

private theorem compact_fibres : IsCompactFiberMap label := by
  intro x
  apply Set.Finite.isCompact
  cases x with
  | top =>
    refine (finite_singleton (.inl ∞ : Source)).subset ?_
    rintro (z | ⟨⟨k, m⟩, z⟩) hx <;> cases z <;> simp_all [label]
  | mid i j =>
    refine (show ({.inl ↑(i, j), .inr ((i, j), ∞)} : Set Source).Finite by simp).subset ?_
    rintro (z | ⟨⟨k, m⟩, z⟩) hx <;> cases z <;> simp_all [label, Prod.ext_iff]
  | leaf i j =>
    let L : ℕ × ℕ → Source := fun p ↦ .inr ((i, p.1), ↑p.2)
    refine (((finite_Iic j).prod (finite_Iic j)).image L).subset ?_
    rintro (z | ⟨⟨k, m⟩, z⟩) hx
    · cases z <;> simp [label] at hx
    cases z with
    | infty => simp [label] at hx
    | coe n =>
      change leaf k (m + n) = leaf i j at hx
      cases hx
      exact ⟨(m, n), ⟨Nat.le_add_right .., Nat.le_add_left ..⟩, rfl⟩

private theorem rows (k : ℕ) : Tendsto (leaf k) atTop (𝓝 top) := by
  have h := (OnePoint.continuous_iff_from_discrete
    (fun z : OnePoint (ℕ × ℕ) ↦ label (.inl z))).mp
      (quotient.continuous.comp continuous_inl)
  have hm (m : ℕ) : Tendsto (fun n ↦ leaf k (m + n)) atTop (𝓝 (mid k m)) := by
    rw [← Nat.cofinite_eq_atTop]
    exact (OnePoint.continuous_iff_from_discrete
      (fun z : OnePoint ℕ ↦ label (.inr ((k, m), z)))).mp
        (quotient.continuous.comp (continuous_inr.comp
          (continuous_const.prodMk continuous_id)))
  refine (nhds_basis_opens _).tendsto_right_iff.mpr fun U hu ↦ ?_
  have hf : {p : ℕ × ℕ | mid p.1 p.2 ∉ U}.Finite :=
    mem_cofinite.mp (h (hu.2.mem_nhds hu.1))
  obtain ⟨m, hm'⟩ := Infinite.exists_notMem_finset (hf.image Prod.snd).toFinset
  have hx : mid k m ∈ U := by
    by_contra hn
    exact hm' ((hf.image Prod.snd).mem_toFinset.mpr ⟨(k, m), hn, rfl⟩)
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((hm m).eventually (hu.2.eventually_mem hx))
  filter_upwards [eventually_ge_atTop (m + N)] with n hn
  simpa only [Nat.add_sub_of_le (by omega : m ≤ n)] using hN (n - m) (by omega)


private theorem opened (U : Set Target)
    (h : top ∈ U → ∀ k m, mid k m ∈ U)
    (hl : ∀ k m, mid k m ∈ U → {n | leaf k (m + n) ∉ U}.Finite) : IsOpen U := by
  rw [quotient.isOpen_preimage.symm, isOpen_sum_iff]
  constructor
  · by_cases ht : top ∈ U
    · refine (OnePoint.isOpen_iff_of_mem' ht).mpr ⟨?_, isOpen_discrete _⟩
      apply Set.Finite.isCompact
      refine (finite_empty (α := ℕ × ℕ)).subset ?_
      rintro ⟨k, m⟩ hh
      exact (hh (h ht k m)).elim
    · exact (OnePoint.isOpen_iff_of_notMem ht).mpr (isOpen_discrete _)
  · let V (p : ℕ × ℕ) := {z : OnePoint ℕ | label (.inr (p, z)) ∈ U}
    have hv (p : ℕ × ℕ) : IsOpen (V p) := by
      by_cases hm : ∞ ∈ V p
      · exact (OnePoint.isOpen_iff_of_mem' hm).mpr
          ⟨(hl p.1 p.2 hm).isCompact, isOpen_discrete _⟩
      · exact (OnePoint.isOpen_iff_of_notMem hm).mpr (isOpen_discrete _)
    apply isOpen_iff_mem_nhds.mpr
    rintro ⟨p, z⟩ hz
    refine mem_of_superset
      (((isOpen_discrete {p}).prod (hv p)).mem_nhds
        (show (p, z) ∈ {p} ×ˢ V p from ⟨rfl, hz⟩)) ?_
    rintro ⟨q, w⟩ ⟨he, hw⟩
    obtain rfl : q = p := he
    exact hw

private theorem isolated (k n : ℕ) : IsOpen ({leaf k n} : Set Target) :=
  opened _ (by simp) (by simp)

private theorem diagonal (f : ℕ → ℕ) : IsOpen (range (fun k ↦ leaf k (f k)))ᶜ := by
  apply opened
  · simp
  · intro k m _
    refine (finite_Iic (f k)).subset ?_
    intro n hn
    simp only [mem_ofPred_eq, notMem_compl_iff, mem_range, leaf.injEq] at hn
    obtain ⟨l, rfl, h⟩ := hn
    exact le_trans (Nat.le_add_left ..) h.ge

private theorem meets {M : Type} [TopologicalSpace M] (g : M → Target)
    (hc : IsCompactCoveringMap g) (k : ℕ) {U : Set M} (ho : IsOpen U)
    (hs : g ⁻¹' {top} ⊆ U) : ∃ n, leaf k n ∈ g '' U := by
  obtain ⟨L, hl, he⟩ := hc.2.2 _ (rows k).isCompact_insert_range
  let V (n : ℕ) := U ∪ g ⁻¹' {leaf k n}
  have hv (n) : IsOpen (V n) := ho.union ((isolated k n).preimage hc.1)
  have hcover : L ⊆ ⋃ n, V n := by
    intro a ha
    have hx : g a ∈ insert top (range (leaf k)) := he ▸ mem_image_of_mem g ha
    rcases hx with hx | ⟨n, hn⟩
    · exact mem_iUnion.mpr ⟨0, Or.inl (hs hx)⟩
    · exact mem_iUnion.mpr ⟨n, Or.inr hn.symm⟩
  obtain ⟨F, hf⟩ := hl.elim_finite_subcover V hv hcover
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset F
  have hx : leaf k n ∈ g '' L := by rw [he]; exact Or.inr (mem_range_self n)
  obtain ⟨x, hxl, hxn⟩ := hx
  obtain ⟨m, hm, hu | hm'⟩ := mem_iUnion₂.mp (hf hxl)
  · exact ⟨n, x, hu, hxn⟩
  · have heq : leaf k n = leaf k m := hxn.symm.trans hm'
    cases heq
    contradiction

/-- A countable quotient with finite fibres refutes the statement without Hausdorffness. -/
public theorem op3863 : ¬ LinZhangQuotientCompactImageSepMetricIsCompactCovering := by
  intro hall
  have : SecondCountableTopology (OnePoint ℕ) :=
    PolishSpaces.secondCountableTopology_onePoint_of_locallyCompact
  have : SecondCountableTopology (OnePoint (ℕ × ℕ)) :=
    PolishSpaces.secondCountableTopology_onePoint_of_locallyCompact
  let : MetricSpace Source := metrizableSpaceMetric Source
  obtain ⟨M, _, _, g, _, hf, hg⟩ := hall Target
    ⟨Source, inferInstance, inferInstance, label, quotient, compact_fibres⟩
  let K := g ⁻¹' {top}
  choose f h using fun k : ℕ ↦ meets g hg k
    (Metric.isOpen_thickening (δ := 1 / ((k : ℝ) + 1)) (E := K))
    (Metric.self_subset_thickening (by positivity) K)
  have ho := (diagonal f).preimage hg.1
  obtain ⟨δ, hd, hδ⟩ := (hf top).exists_thickening_subset_open ho (by
    intro x hx
    change g x = top at hx
    simp [hx])
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hd
  obtain ⟨x, hx, he⟩ := h k
  exact hδ (Metric.thickening_mono hk.le K hx) ⟨k, he.symm⟩

assert_standard_axioms op3863

end TopologyByExample.OpenProblems.Resolved.PairFan
