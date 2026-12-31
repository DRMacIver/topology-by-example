/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylinders
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Failure of the Gδ diagonal

A neighbourhood of the diagonal is dense on all rectangles between different
first-letter pieces after discarding countably many letters. The proof uses sparse
rows built in pairs. Baire's theorem on the product of the word spaces then rules
out a Gδ diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace PiNat

namespace TopologyByExample.LabelledCylinders

variable {ι : Type} [Infinite ι]

open Space

private theorem pair_sparse (P : Word ι → Word ι → Prop)
    (h : ∀ S : Set (Letter ι), S.Countable →
      ∃ d e, d 0 ∉ S ∧ e 0 ∉ S ∧ d 0 ≠ e 0 ∧ P d e) :
    ∃ d : ℕ → Word ι, Row.Sparse d ∧ ∀ n, P (d (2 * n)) (d (2 * n + 1)) := by
  let B (p : Word ι × Word ι) := Row.forbidden p.1 ∪ Row.forbidden p.2
  let Q (p : Word ι × Word ι) := p.1 0 ≠ p.2 0 ∧ P p.1 p.2
  let R (p q : Word ι × Word ι) := q.1 0 ∉ B p ∧ q.2 0 ∉ B p
  have hex : ∀ s : Finset (Word ι × Word ι), (∀ p ∈ s, Q p) → ∃ q, Q q ∧ ∀ p ∈ s, R p q := by
    intro s _
    have hc (p) : (B p).Countable :=
      (Row.forbidden_countable _).union (Row.forbidden_countable _)
    obtain ⟨d, e, hd, he, hne, hp⟩ := h _ (s.countable_toSet.biUnion fun p _ ↦ hc p)
    exact ⟨(d, e), ⟨hne, hp⟩, fun p hmem ↦
      ⟨fun hu ↦ hd (mem_iUnion₂.mpr ⟨p, hmem, hu⟩), fun hu ↦ he (mem_iUnion₂.mpr ⟨p, hmem, hu⟩)⟩⟩
  obtain ⟨p, hp, hr⟩ := exists_seq_of_forall_finset_exists Q R hex
  let d (n : ℕ) := if n % 2 = 0 then (p (n / 2)).1 else (p (n / 2)).2
  have he (i j : ℕ) (hij : i / 2 < j / 2) : d j 0 ∉ Row.forbidden (d i) := by
    obtain ⟨h1, h2⟩ := hr _ _ hij
    unfold d
    split_ifs
    · exact fun h ↦ h1 (Or.inl h)
    · exact fun h ↦ h2 (Or.inl h)
    · exact fun h ↦ h1 (Or.inr h)
    · exact fun h ↦ h2 (Or.inr h)
  refine ⟨d, ⟨Injective.of_lt_imp_ne ?_, fun r ↦ ?_⟩, fun n ↦ ?_⟩
  · intro i j hij heq
    rcases lt_or_eq_of_le (show i / 2 ≤ j / 2 by omega) with h | h
    · exact he i j h (Or.inl heq.symm)
    change d i 0 = d j 0 at heq
    dsimp only [d] at heq
    rw [ite_eq_left (by omega), ite_eq_right (by omega), h] at heq
    exact (hp _).1 heq
  · by_cases hm : ∃ i, r.marked (d i)
    · obtain ⟨i, _, hi⟩ := hm
      refine eventually_atTop.mpr ⟨i + 2, fun j hj hmark ↦ ?_⟩
      exact he i j (by omega) (Or.inr (mem_iUnion₂.mpr ⟨r, hi, hmark.1⟩))
    · exact Eventually.of_forall fun j hj ↦ hm ⟨j, hj⟩
  · dsimp only [d]
    rw [ite_eq_left (by omega), ite_eq_right (by omega), show 2 * n / 2 = n by omega,
      show (2 * n + 1) / 2 = n by omega]
    exact (hp n).2

/-- Off a countable set of first letters, every rectangle of cylinders of a given
length between distinct first-letter pieces meets the neighbourhood. -/
theorem rectangle_meets {V : Set (Space ι × Space ι)} (ho : IsOpen V) (hd : diagonal _ ⊆ V)
    (m : ℕ) : ∃ S : Set (Letter ι), S.Countable ∧
      ∀ d e : Word ι, d 0 ∉ S → e 0 ∉ S → d 0 ≠ e 0 →
        ∃ x ∈ cylinder d m, ∃ y ∈ cylinder e m, (ordinary x, ordinary y) ∈ V := by
  by_contra! h
  obtain ⟨d, hs, hbad⟩ := pair_sparse (fun d e ↦
    ∀ x ∈ cylinder d m, ∀ y ∈ cylinder e m, (ordinary x, ordinary y) ∉ V) h
  let r : family ι := ⟨_, seed_mem d hs m⟩
  obtain ⟨U, hu, W, hw, hsub⟩ := mem_nhds_prod_iff.mp
    (ho.mem_nhds (hd (show (added r, added r) ∈ diagonal _ from rfl)))
  obtain ⟨i, hi⟩ := mem_nhds_iff.mp hu
  obtain ⟨j, hj⟩ := mem_nhds_iff.mp hw
  let n := i + j
  obtain ⟨x, hx⟩ := r.val.cell_nonempty (2 * n)
  obtain ⟨y, hy⟩ := r.val.cell_nonempty (2 * n + 1)
  exact hbad n x (cylinder_anti _ (Nat.le_succ _) (r.val.cell_subset _ hx))
    y (cylinder_anti _ (Nat.le_succ _) (r.val.cell_subset _ hy)) (hsub
      ⟨hi (show ordinary x ∈ basic (added r) i from ⟨2 * n, by omega, hx⟩),
        hj (show ordinary y ∈ basic (added r) j from ⟨2 * n + 1, by omega, hy⟩)⟩)

/-- The intersection of countably many open neighbourhoods of the diagonal always
contains a pair of distinct points. -/
theorem not_gdeltaDiagonal : ¬ IsGδ (diagonal (Space ι)) := by
  intro h
  obtain ⟨V, ho, he⟩ := h.eq_iInter_nat
  have hd (n) : diagonal _ ⊆ V n := he.subset.trans (iInter_subset _ n)
  choose S hs hv using fun n ↦ rectangle_meets (ho n) (hd n)
  have hc := countable_iUnion fun n ↦ countable_iUnion (hs n)
  obtain ⟨a, _, ha⟩ := Set.not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  obtain ⟨b, _, hb⟩ := Set.not_subset.mp (fun h ↦ not_countable_univ ((hc.insert a).mono h))
  have hne : b ≠ a := fun h ↦ hb (Or.inl h)
  let C : Set (Word ι × Word ι) := {p | p.1 0 = a ∧ p.2 0 = b}
  have hC : IsClopen C := by
    have hf : Continuous (fun p : Word ι × Word ι ↦ p.1 0) :=
      (continuous_apply 0).comp continuous_fst
    have hg : Continuous (fun p : Word ι × Word ι ↦ p.2 0) :=
      (continuous_apply 0).comp continuous_snd
    exact ((isClopen_discrete {a}).preimage hf).inter ((isClopen_discrete {b}).preimage hg)
  let f : Word ι × Word ι → Space ι × Space ι := fun p ↦ (ordinary p.1, ordinary p.2)
  have hf : Continuous f :=
    ((denseEmbedding (ι := ι)).1.continuous.comp continuous_fst).prodMk
      ((denseEmbedding (ι := ι)).1.continuous.comp continuous_snd)
  let U (n) := f ⁻¹' V n ∪ Cᶜ
  have hu (n) : IsOpen (U n) := ((ho n).preimage hf).union hC.isClosed.isOpen_compl
  have hdu (n) : Dense (U n) := by
    rintro ⟨d, e⟩
    by_cases hm : (d, e) ∈ C
    · obtain ⟨hda, heb⟩ := hm
      change d 0 = a at hda
      change e 0 = b at heb
      refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
      obtain ⟨A, hA, B, hB, hsub⟩ := mem_nhds_prod_iff.mp hw
      obtain ⟨i, hi⟩ := exists_cylinder hA
      obtain ⟨j, hj⟩ := exists_cylinder hB
      obtain ⟨x, hx, y, hy, hxy⟩ := hv n (max i j) d e
        (fun h ↦ ha (mem_iUnion₂.mpr ⟨n, max i j, hda ▸ h⟩))
        (fun h ↦ hb (Or.inr (mem_iUnion₂.mpr ⟨n, max i j, heb ▸ h⟩)))
        (fun h ↦ hne (heb.symm.trans (h.symm.trans hda)))
      exact ⟨(x, y), hsub ⟨hi (cylinder_anti _ (le_max_left _ _) hx),
        hj (cylinder_anti _ (le_max_right _ _) hy)⟩, Or.inl hxy⟩
    · exact subset_closure (Or.inr hm)
  let : MetricSpace (Word ι) := PiNat.metricSpace
  let : CompleteSpace (Word ι) := PiNat.completeSpace
  obtain ⟨⟨d, e⟩, ⟨hda, heb⟩, hmem⟩ := (dense_iInter_of_isOpen hu hdu).inter_open_nonempty C
    hC.isOpen ⟨(fun _ ↦ a, fun _ ↦ b), rfl, rfl⟩
  have heq : (ordinary d, ordinary e) ∈ diagonal (Space ι) := by
    rw [he]
    exact mem_iInter.mpr fun n ↦ (mem_iInter.mp hmem n).resolve_right fun h ↦ h ⟨hda, heb⟩
  exact hne (heb.symm.trans ((congrFun (ordinary.inj heq) 0).symm.trans hda))

end TopologyByExample.LabelledCylinders
