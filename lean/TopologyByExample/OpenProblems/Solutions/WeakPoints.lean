/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.WeakPPoints
public import TopologyByExample.OpenProblems.Solutions.TbeOp1900
import TopologyByExample.OpenProblems.Solutions.TbeOp2318

/-!
# Pseudocompactness of the weak P-points of the natural number remainder

The OK ultrafilter extending the row filter can be pushed through disjoint selections
from any given sequence of infinite sets of natural numbers. Each neighborhood of the
resulting weak P-point meets arbitrarily late selected rows in infinitely many points.
This forces a continuous real function on the weak P-points to be bounded.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.WeakPoints

open Set Filter Topology TopologicalSpace Function LinkedFilters LinkedMatrix StoneCechRemainder

private abbrev W := {p : StoneCechRemainder // SpecialPoints.IsWeakPPoint p}

private theorem map_ok {ι : Type} {u : Ultrafilter Ground} (h : IsOKUltrafilter ι u)
    {e : Ground → ℕ} (he : Injective e) : IsOKUltrafilter ι (u.map e) := by
  intro U hU
  obtain ⟨V, hV, hVU⟩ := h (fun n ↦ e ⁻¹' U n) hU
  refine ⟨fun x ↦ e '' V x, fun x ↦ ?_, fun E hE ↦ ?_⟩
  · change e ⁻¹' (e '' V x) ∈ u
    simpa only [he.preimage_image] using hV x
  · apply ((hVU E hE).image e).subset
    rintro z ⟨hzV, hzU⟩
    obtain ⟨i, hi⟩ := hE
    obtain ⟨a, _, rfl⟩ := mem_iInter₂.mp hzV i hi
    refine ⟨a, ⟨mem_iInter₂.mpr fun j hj ↦ ?_, hzU⟩, rfl⟩
    obtain ⟨y, hy, ha⟩ := mem_iInter₂.mp hzV j hj
    simpa only [he ha] using hy

private theorem select_rows (A : ℕ → Set ℕ) (hA : ∀ n, (A n).Infinite) :
    ∃ e : Ground → ℕ, Injective e ∧ ∀ z, e z ∈ A z.1 := by
  classical
  let d : Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((Cardinal.mk_eq_aleph0 Ground).trans Cardinal.mk_nat.symm))
  have H (n k : ℕ) : ∃ j ∈ A (d.symm n).1, k < j := by
    obtain ⟨j, hj, h⟩ := (hA (d.symm n).1).exists_notMem_finset (Finset.range (k+1))
    exact ⟨j, hj, by simpa only [Finset.mem_range, not_lt, Nat.succ_le_iff] using h⟩
  choose next hnext hlt using H
  let v : ℕ → ℕ := Nat.rec (next 0 0) fun n x ↦ next (n+1) x
  have hmono : StrictMono v := strictMono_nat_of_lt_succ fun n ↦ hlt _ _
  have hv (n : ℕ) : v n ∈ A (d.symm n).1 := by
    cases n with
    | zero => exact hnext _ _
    | succ n => exact hnext _ _
  exact ⟨v ∘ d, hmono.injective.comp d.injective, fun z ↦ by simpa using hv (d z)⟩

private theorem row_point (A : ℕ → Set ℕ) (hA : ∀ n, (A n).Infinite) :
    ∃ p : W, (∀ C : Set ℕ, (∀ n, A n ⊆ C) → C ∈ p.val.val) ∧
      ∀ B ∈ p.val.val, ∀ N : ℕ, ∃ r ≥ N, (B ∩ A r).Infinite := by
  classical
  obtain ⟨e, he, heA⟩ := select_rows A hA
  obtain ⟨u, hu, hOK⟩ := exists_row_ok_ultrafilter
  have hfree : (u.map e : Filter ℕ) ≤ cofinite := by
    intro s hs
    change e ⁻¹' s ∈ u
    apply hu
    apply rowFilter_le_cofinite
    exact mem_cofinite.mpr (by
      simpa only [preimage_compl] using (mem_cofinite.mp hs).preimage he.injOn)
  let p : StoneCechRemainder := ⟨u.map e, by
    rintro ⟨n, hn⟩
    have h := hfree (finite_singleton n).compl_mem_cofinite
    rw [← hn] at h
    simp at h⟩
  let : Uncountable Index := Cardinal.aleph0_lt_mk_iff.mp
    (by rw [cardinal_index]; exact Cardinal.aleph0_lt_continuum)
  have hp : SpecialPoints.IsOKPoint Index p := (map_ok hOK he).isOKPoint
  refine ⟨⟨p, hp.isWeakPPoint⟩, fun C hc ↦ ?_, fun B hB N ↦ ?_⟩
  · change e ⁻¹' C ∈ u
    exact mem_of_superset univ_mem fun z _ ↦ hc _ (heA z)
  · change e ⁻¹' B ∈ u at hB
    by_contra! hfin
    let T : Set Ground := e ⁻¹' B ∩ {z | N ≤ z.1}
    have hT : T ∈ u := inter_mem hB (hu (row_tail_mem N))
    apply (compl_notMem hT) (hu (row_finite_compl_mem ?_))
    intro r
    by_cases hr : N ≤ r
    · apply ((hfin r hr).preimage (f := fun v : Node ↦ e (r,v))
        (he.comp (Prod.mk_right_injective r)).injOn).subset
      exact fun v hv ↦ ⟨hv.1, heA (r,v)⟩
    · apply finite_empty.subset
      exact fun _ hv ↦ hr hv.2

private theorem weak_in_basic {A : Set ℕ} (hA : A.Infinite) : ∃ p : W, A ∈ p.val.val := by
  obtain ⟨p, h, _⟩ := row_point (fun _ ↦ A) (fun _ ↦ hA)
  exact ⟨p, h A fun _ ↦ Subset.rfl⟩

private theorem has_basic (p : W) {U : Set W} (hU : U ∈ 𝓝 p) :
    ∃ B ∈ p.val.val, ∀ w : W, B ∈ w.val.val → w ∈ U := by
  have h := (isTopologicalBasis_basic.induced ((↑) : W → StoneCechRemainder)).mem_nhds_iff.mp hU
  obtain ⟨_, ⟨_, ⟨B, rfl⟩, rfl⟩, hp, h⟩ := h
  exact ⟨B, hp, fun _ hw ↦ h hw⟩

private theorem bounded_above (f : C(W, ℝ)) : BddAbove (range f) := by
  by_contra hn
  have H (n : ℕ) : ∃ A : Set ℕ, A.Infinite ∧ ∀ w : W, A ∈ w.val.val → (n : ℝ) < f w := by
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := not_bddAbove_iff.mp hn n
    obtain ⟨A, hA, h⟩ := has_basic x ((isOpen_lt continuous_const f.continuous).mem_nhds hx)
    exact ⟨A, fun hfin ↦ notMem_of_finite x.val hfin hA, h⟩
  choose A hAi hA using H
  obtain ⟨p, _, hp⟩ := row_point A hAi
  obtain ⟨N, hN⟩ := exists_nat_gt (f p)
  obtain ⟨B, hB, hBound⟩ := has_basic p
    ((isOpen_lt f.continuous continuous_const).mem_nhds hN)
  obtain ⟨r, hr, hrinf⟩ := hp B hB N
  obtain ⟨w, hw⟩ := weak_in_basic hrinf
  exact (hBound w (inter_mem_iff.mp hw).1).not_ge
    (((Nat.cast_le.mpr hr).trans (hA r w (inter_mem_iff.mp hw).2).le))


private theorem weak_pseudocompact : PseudocompactSpace W := by
  refine ⟨fun f ↦ ⟨bounded_above f, ?_⟩⟩
  obtain ⟨b, hb⟩ := bounded_above (-f)
  refine ⟨-b, ?_⟩
  rintro _ ⟨x, rfl⟩
  have H : -f x ≤ b := hb (mem_range_self (f := ⇑(-f)) x)
  linarith

private theorem weak_infinite : Infinite W := by
  choose f hf using fun n ↦ weak_in_basic (infinite_natPairColumn n)
  apply Infinite.of_injective f
  intro n m heq
  by_contra hne
  have hm : natPairColumn m ∈ (f n).val.val := heq ▸ hf m
  have hh := inter_mem (hf n) hm
  rw [(disjoint_natPairColumn hne).inter_eq] at hh
  exact empty_notMem _ hh

/-- The subspace of weak P-points in the catalogue model of the remainder. -/
abbrev CW := {p : BetaNatRemainder // IsWeakPPoint p}

/-- The catalogue model of the weak P-points is infinite and pseudocompact. -/
theorem catalogue_properties : PseudocompactSpace CW ∧ Infinite CW := by
  let P (B : Set (Ultrafilter ℕ)) : Prop :=
    PseudocompactSpace {p : B // IsWeakPPoint p} ∧ Infinite {p : B // IsWeakPPoint p}
  let source : Set (Ultrafilter ℕ) := (range pure)ᶜ
  let target : Set (Ultrafilter ℕ) := {u | SetTheory.IsFreeUltrafilter u}
  have H : P source := ⟨weak_pseudocompact, weak_infinite⟩
  have heq : source = target := by
    ext u
    constructor
    · intro hu
      rcases u.le_cofinite_or_eq_pure with h | ⟨n, hn⟩
      · exact h
      · exact (hu ⟨n, hn.symm⟩).elim
    · intro hu
      rintro ⟨n, hn⟩
      have h := hu (finite_singleton n).compl_mem_cofinite
      rw [← hn] at h
      simp at h
  exact (heq ▸ H : P target)

/-- Some countable subset of the weak P-points of the natural number remainder
admits no continuous extender on bounded real-valued functions. -/
theorem disproved :
    ¬ TkachukCpOpenProblems.WeakPPointsBetaNatRemainderCountableContinuousExtender := by
  intro h
  have hfin := TbeOp2318.proved_continuousExtender CW inferInstance catalogue_properties.1 h
  exact (not_finite_iff_infinite.mpr catalogue_properties.2) hfin

/-- The same countable-subspace obstruction excludes linear continuous extenders. -/
theorem disproved_linear :
    ¬ TkachukCpOpenProblems.WeakPPointsBetaNatRemainderCountableLinearExtender := by
  intro h
  apply disproved
  intro A hA
  obtain ⟨φ, hφ⟩ := h A hA
  exact ⟨φ, hφ.1⟩

end TopologyByExample.OpenProblems.Solutions.WeakPoints
