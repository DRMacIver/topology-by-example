/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Theorems.AlphaInjection
public import TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Simultaneous intersections from α₁.₅

Colour the points of the array so every colour occurs infinitely often
on each prescribed infinite subset of an individual row. The points of
colour i in the first i + 1 rows form the disjoint input for α₁.₅.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.Alpha.Cohen

open CardinalCharacteristics

private theorem meagre_omissions {D : Set ℕ} (hd : D.Infinite) :
    IsMeagre {c : ℕ → ℕ | ∃ i, (D ∩ {n | c n = i}).Finite} := by
  have bad (i k : ℕ) :
      IsNowhereDense {c : ℕ → ℕ | ∀ n ∈ D, k ≤ n → c n ≠ i} := by
    have hc : IsClosed {c : ℕ → ℕ | ∀ n ∈ D, k ≤ n → c n ≠ i} := by
      simp only [ofPred_forall]
      refine isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ ?_
      change IsClosed ((fun c : ℕ → ℕ ↦ c n) ⁻¹' {m | m ≠ i})
      exact (isClosed_discrete _).preimage (continuous_apply n)
    rw [hc.isNowhereDense_iff, ← not_nonempty_iff_eq_empty]
    rintro ⟨c, hc'⟩
    have ht : Tendsto (fun n ↦ Function.update c n i) atTop (𝓝 c) :=
      tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' <| by
        filter_upwards [eventually_gt_atTop j] with n hn
        exact (Function.update_of_ne hn.ne _ _).symm
    obtain ⟨m, hm⟩ := eventually_atTop.mp (ht.eventually (mem_interior_iff_mem_nhds.mp hc'))
    obtain ⟨n, hn, hgt⟩ := hd.exists_gt (max m k)
    exact hm n ((le_max_left _ _).trans hgt.le) n hn ((le_max_right _ _).trans hgt.le)
      (Function.update_self _ _ _)
  refine (isMeagre_iUnion fun p : ℕ × ℕ ↦ (bad p.1 p.2).isMeagre).mono ?_
  rintro c ⟨i, hi⟩
  obtain ⟨m, hm⟩ := hi.bddAbove
  exact mem_iUnion.mpr ⟨(i, m + 1), fun n hn hgt he ↦ (hm ⟨hn, he⟩).not_gt hgt⟩

/-- Fewer than cov(ℳ) infinite sets can simultaneously receive every colour
infinitely often. Finite sets impose no requirement. -/
theorem colours (F : Set (Set ℕ)) (hf : #F < meagreCoveringNumber) :
    ∃ c : ℕ → ℕ, ∀ D ∈ F, D.Infinite → ∀ i, (D ∩ {n | c n = i}).Infinite := by
  let J := {D ∈ F | D.Infinite}
  let bad (D : Set ℕ) := {c : ℕ → ℕ | ∃ i, (D ∩ {n | c n = i}).Finite}
  have hj : #J ≤ #F := mk_le_mk_of_subset (fun _ hd ↦ hd.1)
  have h := sUnion_ne_univ_of_mk_lt_meagreCoveringNumber (ℱ := bad '' J)
    (by rintro _ ⟨D, hd, rfl⟩; exact meagre_omissions hd.2)
    (mk_image_le.trans_lt (hj.trans_lt hf))
  obtain ⟨c, hc⟩ := (ne_univ_iff_exists_notMem _).mp h
  exact ⟨c, fun D hd hinf i hfin ↦ hc ⟨bad D, ⟨D, ⟨hd, hinf⟩, rfl⟩, i, hfin⟩⟩

/-- At an α₁.₅ point in a topology on the naturals, a single converging set
meets every prescribed infinite subset of an individual row infinitely often
if the family of prescriptions has size below cov(ℳ). -/
theorem simultaneous {u : TopologicalSpace ℕ} {x : ℕ} (hx : @Selects ℕ u .half x)
    {s : ℕ → Set ℕ} (hs : @Rows ℕ u x s) (F : Set (Set ℕ)) (hf : #F < meagreCoveringNumber) :
    ∃ A, @Converges ℕ u x A ∧ ∀ D ∈ F, D.Infinite → ∀ n, D ⊆ s n → (D ∩ A).Infinite := by
  let : TopologicalSpace ℕ := u
  have hc := aleph0_lt_aleph_one.trans_le aleph_one_le_meagreCoveringNumber
  obtain ⟨c, hcol⟩ := colours (insert (s 0) F)
    (mk_insert_le.trans_lt (add_lt_of_lt hc.le hf (one_lt_aleph0.trans hc)))
  let t (i : ℕ) := (⋃ n ≤ i, s n) ∩ {j | c j = i}
  have ht : Rows x t := by
    intro i
    refine ⟨to_countable _, ?_, fun U hu ↦ ?_⟩
    · apply (hcol (s 0) (mem_insert _ _) (hs 0).2.1 i).mono
      exact fun j hj ↦ ⟨mem_iUnion₂.mpr ⟨0, Nat.zero_le i, hj.1⟩, hj.2⟩
    · refine ((finite_Iic i).biUnion (t := fun n ↦ s n \ U) fun n _ ↦ (hs n).2.2 U hu).subset ?_
      intro j hj
      obtain ⟨n, hn, hm⟩ := mem_iUnion₂.mp hj.1.1
      exact mem_iUnion₂.mpr ⟨n, hn, hm, hj.2⟩
  have hd : Pairwise (Function.onFun Disjoint t) := by
    intro i j hij
    exact disjoint_left.mpr fun _ hi hj ↦ hij (Eq.trans (Eq.symm hi.2) hj.2)
  obtain ⟨A, -, -, -, ha, hcap⟩ := hx t ht fun _ ↦ hd
  change {i | (t i \ A).Finite}.Infinite at hcap
  refine ⟨A, ha, fun D hD hinf n hsub ↦ ?_⟩
  obtain ⟨i, hi, hgt⟩ := hcap.exists_gt n
  change (t i \ A).Finite at hi
  apply ((hcol D (mem_insert_of_mem _ hD) hinf i).sdiff hi).mono
  intro j hj
  refine ⟨hj.1.1, ?_⟩
  exact by_contra fun hn ↦ hj.2 ⟨⟨mem_iUnion₂.mpr ⟨n, hgt.le, hsub hj.1.1⟩, hj.1.2⟩, hn⟩

end TopologyByExample.Alpha.Cohen
