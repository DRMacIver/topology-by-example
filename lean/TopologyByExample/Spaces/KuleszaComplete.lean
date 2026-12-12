/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Kulesza.Metrizable
public import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Completeness of Kulesza's uniformity

For each Cauchy filter choose basic neighbourhoods belonging to the filter, one
at every depth. Their centres eventually agree in each coordinate, since any
limit value in that coordinate can be read off from the following coordinate.
The resulting sequence of ordinals satisfies the coding conditions and is the
limit of the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Order Uniformity

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

private theorem small_subset {m : ℕ} (A : Set KuleszaSpace) (ha : A.Nonempty)
    (h : A ×ˢ A ⊆ entourage (m + 1)) : ∃ z, A ⊆ nbhd m z := by
  by_cases hex : ∃ x ∈ A, ∃ z : KuleszaSpace, x ∈ nbhd (m + 1) z ∧
      ∃ k < m, IsSuccLimit (z.val k)
  · obtain ⟨x, hx, z, hz, k, hk, hl⟩ := hex
    refine ⟨z, fun y hy ↦ ?_⟩
    obtain ⟨w, hw, hyw⟩ := h (show (x, y) ∈ A ×ˢ A from ⟨hx, hy⟩)
    by_cases ht : ∀ i < m, ¬ IsSuccLimit (w.val i)
    · exact nbhd_succ_subset_of_forall_not_isSuccLimit hz hw ht hyw
    push Not at ht
    obtain ⟨i, hi, hl'⟩ := ht
    rw [← nbhd_succ_eq_of_isSuccLimit hz hw hk hi hl hl'] at hyw
    exact nbhd_antitone z m.le_succ hyw
  obtain ⟨x, hx⟩ := ha
  refine ⟨x, fun y hy ↦ ?_⟩
  obtain ⟨w, hw, hyw⟩ := h (show (x, y) ∈ A ×ˢ A from ⟨hx, hy⟩)
  apply mem_nbhd_of_eq (mem_nbhd_self m x)
  intro i hi
  have hn : ¬ IsSuccLimit (w.val i) := fun hl ↦ hex ⟨x, hx, w, hw, i, hi, hl⟩
  exact (eq_of_mem_nbhd hyw (by omega) hn).trans (eq_of_mem_nbhd hw (by omega) hn).symm

private theorem stable (z : ℕ → KuleszaSpace)
    (meet : ∀ m n, (nbhd m (z m) ∩ nbhd n (z n)).Nonempty) (i : ℕ) :
    ∃ a, ∀ᶠ n in atTop, (z n).val i = a := by
  have same {m n j : ℕ} (hm : j < m) (hn : j < n)
      (h₁ : ¬ IsSuccLimit ((z m).val j)) (h₂ : ¬ IsSuccLimit ((z n).val j)) :
      (z m).val j = (z n).val j := by
    obtain ⟨x, hx, hy⟩ := meet m n
    exact (eq_of_mem_nbhd hx hm h₁).symm.trans (eq_of_mem_nbhd hy hn h₂)
  have lim {m n : ℕ} (hm : i + 1 < m) (hn : i + 1 < n)
      (h₁ : IsSuccLimit ((z m).val i)) (h₂ : IsSuccLimit ((z n).val i)) :
      (z m).val i = (z n).val i := by
    have he := same hm hn (not_isSuccLimit_code _ h₁) (not_isSuccLimit_code _ h₂)
    rw [((z m).property.2 i h₁).2.1, ((z n).property.2 i h₂).2.1] at he
    exact succ_injective.iterate i he
  by_cases hex : ∃ m, i + 1 < m ∧ ¬ IsSuccLimit ((z m).val i)
  · obtain ⟨m, hm, h₁⟩ := hex
    refine ⟨(z m).val i, ?_⟩
    by_cases hl : ∃ j, i + 1 < j ∧ IsSuccLimit ((z j).val i)
    · obtain ⟨j, hj, h₂⟩ := hl
      obtain ⟨x, hx, hy⟩ := meet m j
      have hle := ((hy i (by omega)).1 h₂).2
      rw [eq_of_mem_nbhd hx (by omega) h₁] at hle
      obtain ⟨k, hk⟩ := exists_lt_ladder (hle.lt_of_ne fun e ↦ h₁ (e.symm ▸ h₂))
      filter_upwards [eventually_gt_atTop (i + 1), eventually_ge_atTop k] with n hn hkn
      by_cases ht : IsSuccLimit ((z n).val i)
      · obtain ⟨y, hm', hn'⟩ := meet m n
        have ha := ((hn' i (by omega)).1 ht).1
        rw [eq_of_mem_nbhd hm' (by omega) h₁, lim hn hj ht h₂] at ha
        exact (ha.not_ge (hk.le.trans ((ladder_strictMono _).monotone hkn))).elim
      exact same (by omega) (by omega) ht h₁
    push Not at hl
    filter_upwards [eventually_gt_atTop (i + 1)] with n hn
    exact same (by omega) (by omega) (hl n hn) h₁
  push Not at hex
  refine ⟨(z (i + 2)).val i, ?_⟩
  filter_upwards [eventually_gt_atTop (i + 1)] with n hn
  exact lim hn (by omega) (hex n hn) (hex _ (by omega))

private theorem coded (z : ℕ → KuleszaSpace) (a : ℕ → OmegaOne)
    (ha : ∀ i, ∀ᶠ n in atTop, (z n).val i = a i) : a ∈ kSet := by
  constructor
  · obtain ⟨n, hn⟩ := (ha 0).exists
    rw [← hn]
    exact (z n).property.1
  intro k hk
  refine ⟨fun j hj ↦ ?_, ?_, fun i ↦ ?_⟩
  · obtain ⟨n, hn, hn'⟩ := ((ha k).and (ha j)).exists
    exact ((z n).property.2 k (hn.symm ▸ hk)).1 j (hn'.symm ▸ hj)
  · obtain ⟨n, hn, hn'⟩ := ((ha k).and (ha (k + 1))).exists
    rw [← hn, ← hn']
    exact ((z n).property.2 k (hn.symm ▸ hk)).2.1
  · obtain ⟨n, hn, hn'⟩ := ((ha k).and (ha (k + 2 + i))).exists
    rw [← hn']
    exact ((z n).property.2 k (hn.symm ▸ hk)).2.2 i

/-- The compatible countably based uniformity on Kulesza's space is complete. -/
theorem completelyMetrizable : TopologicalSpace.IsCompletelyMetrizableSpace KuleszaSpace := by
  let := uniformSpace
  have : IsCountablyGenerated (𝓤 KuleszaSpace) := hasBasis_entourage.isCountablyGenerated
  have : CompleteSpace KuleszaSpace := by
    constructor
    intro F hf
    obtain ⟨hne, h⟩ := cauchy_iff.mp hf
    have hc (m : ℕ) : ∃ z, nbhd m z ∈ F := by
      obtain ⟨A, ha, hs⟩ := h (entourage (m + 1)) (hasBasis_entourage.mem_of_mem trivial)
      obtain ⟨z, hz⟩ := small_subset A (nonempty_of_mem ha) hs
      exact ⟨z, mem_of_superset ha hz⟩
    choose z hz using hc
    choose a ha using stable z (fun i j ↦ nonempty_of_mem (inter_mem (hz i) (hz j)))
    let x : KuleszaSpace := ⟨a, coded z a ha⟩
    refine ⟨x, (nhds_hasBasis_nbhd x).ge_iff.mpr fun m _ ↦ ?_⟩
    obtain ⟨n, hn, he⟩ := ((eventually_ge_atTop m).and
      ((eventually_all_finset (Finset.range m)).mpr fun i _ ↦ ha i)).exists
    rw [← nbhd_congr (z := z n) (z' := x) fun i hi ↦ he i (Finset.mem_range.mpr hi)]
    exact mem_of_superset (hz n) (nbhd_antitone (z n) hn)
  infer_instance

end TopologyByExample.OpenProblems.Solutions.Kulesza
