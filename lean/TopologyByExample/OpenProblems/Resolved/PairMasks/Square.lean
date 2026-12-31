/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.PairMasks.Family
import all TopologyByExample.OpenProblems.Resolved.RowFormsFrechet

/-!
# A countably compact Fréchet group with a non-Fréchet square under CH

Take a coordinate vector and its partner in the two components of the square,
marking the row in the first component. Each row converges to its marker and
the markers converge to zero. Any sequence from the array converging to zero
must escape every bounded set of rows. The paired character property detects
infinitely many of its entries and rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PairMasks

open RowForms Masks SequentialMasks

variable {χ : Family}

private def spike (χ : Family) (i : I) : group χ :=
  RowForms.graph χ (unit i.1 i.2)

private theorem row_null (h : Witness χ) (r : ℕ) :
    Tendsto (fun n ↦ spike χ (r,n)) atTop (𝓝 0) := by
  refine tendsto_subtype_rng.mpr (Tendsto.prodMk_nhds (unit_null r) (tendsto_pi_nhds.mpr ?_))
  exact fun i ↦ tendsto_const_nhds.congr' ((h.rows i r).mono fun _ he ↦ he.symm)

private def tagged (χ : Family) (i : I) : group χ × group χ :=
  (spike χ (0,i.1) + spike χ (i.1+1,i.2), spike χ (mate (i.1+1,i.2)))

private theorem cluster (h : Witness χ) : (0 : group χ × group χ) ∈ closure (range (tagged χ)) := by
  have ht : Tendsto (fun r ↦ (spike χ (0,r), (0 : group χ))) atTop (𝓝 0) :=
    (row_null h 0).prodMk_nhds tendsto_const_nhds
  refine isClosed_closure.mem_of_tendsto ht (.of_forall fun r ↦ ?_)
  have hp : Tendsto (fun n ↦ (mate (r+1,n)).2) atTop atTop := by
    apply tendsto_atTop.mpr
    intro b
    filter_upwards [eventually_ge_atTop (b+1)] with n hn
    simp only [mate]
    split <;> omega
  have hl : Tendsto (fun n ↦ tagged χ (r,n)) atTop (𝓝 (spike χ (0,r),0)) := by
    refine Tendsto.prodMk_nhds ?_ ((row_null h (r+1)).comp hp)
    simpa only [add_zero] using
      (tendsto_const_nhds (x := spike χ (0,r))).add (row_null h (r+1))
  exact mem_closure_of_tendsto hl (.of_forall fun n ↦ mem_range_self (r,n))

private theorem finite_hits {a : ℕ → I} (ht : Tendsto (spike χ ∘ a) atTop (𝓝 0))
    (i : OmegaOne) : ∀ᶠ n in atTop, a n ∉ hits (χ i) := by
  have hh : ∀ᶠ n in atTop, χ i (unit (a n).1 (a n).2) = 0 :=
    (tendsto_pi_nhds.mp (tendsto_subtype_rng.mp ht).snd_nhds i).eventually
      ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)
  exact hh.mono fun _ he hn ↦ hn he

private theorem bad_square (h : Witness χ) : ¬ FrechetUrysohnSpace (group χ × group χ) := by
  intro hf
  obtain ⟨u, hu, ht⟩ := hf.closure_subset_seqClosure _ (cluster h)
  choose a ha using hu
  have htag : Tendsto (tagged χ ∘ a) atTop (𝓝 0) := ht.congr fun n ↦ (ha n).symm
  have he (r) : ∀ᶠ n in atTop, (a n).1 ≠ r := by
    have h0 := tendsto_pi_nhds.mp (tendsto_subtype_rng.mp htag.fst_nhds).fst_nhds (0,r)
    have hh : ∀ᶠ n in atTop, (tagged χ (a n)).1.val.1 (0,r) = 0 :=
      h0.eventually ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)
    filter_upwards [hh] with n hn hr
    change unit 0 (a n).1 (0,r) + unit ((a n).1+1) (a n).2 (0,r) = 0 at hn
    rw [hr] at hn
    simp [unit] at hn
  have hr : Tendsto (fun n ↦ (a n).1) atTop atTop := by
    refine tendsto_atTop.mpr fun k ↦ ?_
    filter_upwards [(eventually_all_finite (finite_Iio k)).mpr (fun r _ ↦ he r)] with n hn
    exact le_of_not_gt fun h ↦ hn _ h rfl
  let b (n) : I := ((a n).1+1, (a n).2)
  have hb : Tendsto (spike χ ∘ b) atTop (𝓝 0) := by
    have h₁ : Tendsto (fun n ↦ spike χ (0,(a n).1) + spike χ (b n)) atTop (𝓝 0) :=
      htag.fst_nhds
    simpa only [comp_def, add_sub_cancel_left, sub_zero] using h₁.sub ((row_null h 0).comp hr)
  have hm : Tendsto (spike χ ∘ (mate ∘ b)) atTop (𝓝 0) := htag.snd_nhds
  have hfin (i) : (range b ∩ both (χ i)).Finite := by
    obtain ⟨N,hN⟩ := eventually_atTop.mp ((finite_hits hb i).and (finite_hits hm i))
    apply ((finite_Iio N).image b).subset
    rintro _ ⟨⟨n,rfl⟩,hne⟩
    exact ⟨n, lt_of_not_ge (fun h ↦ (not_or.mpr (hN n h)) hne), rfl⟩
  obtain ⟨n, hn⟩ := h.detects _ hfin
  obtain ⟨m, hm⟩ := (hr.eventually (eventually_ge_atTop n)).exists
  exact (Nat.not_succ_le_self _)
    ((hn (mem_image_of_mem Prod.fst (mem_range_self m))).trans hm)

/-- A negative answer to TBE-OP-0678 under CH. -/
public theorem op0678_not_of_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ PearlTopologyProceedings1.PearlL09CountablyCompactFrechetGroupSquare := by
  obtain ⟨χ,hχ⟩ := exists_witness hCH
  intro h
  exact bad_square hχ (h (Multiplicative (group χ)) inferInstance
    (inferInstance : T2Space (group χ)) (RowForms.cc hχ.captures) (RowForms.frechet hχ.captures))

end TopologyByExample.OpenProblems.Resolved.PairMasks
