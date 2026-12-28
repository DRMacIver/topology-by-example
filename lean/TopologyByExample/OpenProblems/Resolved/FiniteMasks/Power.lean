/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.FiniteMasks.Family
import all TopologyByExample.OpenProblems.Resolved.Masks.Groups

/-!
# A countable group separating finite and countable Fréchet powers under CH

Each finite power admits selection by the construction of the graph. In the
countable power, place all forward shifts of a coordinate vector in a tuple,
adding the same marker to every component. Each row converges to the constant
marker and the markers converge to zero. A sequence approaching zero from
the array would escape every bounded set of rows. One character detects
infinitely many terms at a fixed shift, preventing convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ


namespace TopologyByExample.OpenProblems.Resolved.FiniteMasks

open RowForms Masks SequentialMasks

variable {χ : Family}

private theorem finite_power (h : Witness χ) (N : ℕ) :
    FrechetUrysohnSpace (Fin N → direct χ) := by
  have := Masks.countable χ
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨u,rfl⟩ := (to_countable A).exists_eq_range (closure_nonempty_iff.mp ⟨x,hx⟩)
  let a (n : ℕ) (b : Fin N) := (u n b).val.1 - (x b).val.1
  have he (n b) : liftPoint χ (a n b) = (u n b).val - (x b).val := by
    refine Prod.ext rfl (funext fun α ↦ ?_)
    change χ α ((u n b).val.1 - (x b).val.1) = (u n b).val.2 α - (x b).val.2 α
    rw [map_sub, (u n b).property.2, (x b).property.2]
  let v (y : Fin N → direct χ) (b : Fin N) := (y b).val - (x b).val
  have hv : Continuous v := continuous_pi fun b ↦
    (continuous_subtypeVal.comp (continuous_apply b)).sub continuous_const
  obtain ⟨t,ht⟩ := h.captures N a (by
    have hu := image_closure_subset_closure_image hv (mem_image_of_mem _ hx)
    rw [← range_comp, show v x = 0 from funext fun b ↦ sub_self _] at hu
    rw [show (fun n b ↦ liftPoint χ (a n b)) = v ∘ u from funext fun n ↦ funext (he n)]
    exact hu)
  refine ⟨u ∘ t,fun n ↦ mem_range_self _,tendsto_pi_nhds.mpr fun b ↦
    tendsto_subtype_rng.mpr ?_⟩
  have ht' := (ht b).add_const (x b).val
  rw [zero_add] at ht'
  exact ht'.congr fun n ↦ by rw [he, sub_add_cancel]; rfl

private theorem row_null (h : Witness χ) (r : ℕ) :
    Tendsto (Masks.spike χ r) atTop (𝓝 0) := by
  refine tendsto_subtype_rng.mpr (Tendsto.prodMk_nhds (unit_null r) (tendsto_pi_nhds.mpr ?_))
  exact fun i ↦ tendsto_const_nhds.congr' ((h.rows i r).mono fun _ he ↦ he.symm)

private def tagged (χ : Family) (i : I) (j : ℕ) : direct χ :=
  Masks.spike χ 0 i.1 + Masks.spike χ (i.1 + 1) (i.2 + j)

private theorem cluster (h : Witness χ) :
    (0 : ℕ → direct χ) ∈ closure (range (tagged χ)) := by
  have ht : Tendsto (fun r (_ : ℕ) ↦ Masks.spike χ 0 r) atTop (𝓝 0) :=
    tendsto_pi_nhds.mpr fun _ ↦ row_null h 0
  refine isClosed_closure.mem_of_tendsto ht (.of_forall fun r ↦ ?_)
  have hl : Tendsto (fun n ↦ tagged χ (r,n)) atTop (𝓝 (fun _ ↦ Masks.spike χ 0 r)) := by
    refine tendsto_pi_nhds.mpr fun j ↦ ?_
    have hj : Tendsto (fun n ↦ n + j) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ Nat.le_add_right n j) tendsto_id
    simpa only [tagged, comp_apply, add_zero] using
      (tendsto_const_nhds (x := Masks.spike χ 0 r)).add
      ((row_null h (r + 1)).comp hj)
  exact mem_closure_of_tendsto hl (.of_forall fun n ↦ mem_range_self (r,n))

private theorem bad_power (h : Witness χ) : ¬ FrechetUrysohnSpace (ℕ → direct χ) := by
  intro hf
  obtain ⟨u, hu, ht⟩ := hf.closure_subset_seqClosure _ (cluster h)
  choose a ha using hu
  have htag : Tendsto (tagged χ ∘ a) atTop (𝓝 0) := ht.congr fun n ↦ (ha n).symm
  have he (r) : ∀ᶠ n in atTop, (a n).1 ≠ r := by
    have h0 := tendsto_pi_nhds.mp
      (tendsto_subtype_rng.mp (tendsto_pi_nhds.mp htag 0)).fst_nhds (0,r)
    have hh : ∀ᶠ n in atTop, (tagged χ (a n) 0).val.1 (0,r) = 0 :=
      h0.eventually ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)
    filter_upwards [hh] with n hn hr
    change unit 0 (a n).1 (0,r) + unit ((a n).1 + 1) (a n).2 (0,r) = 0 at hn
    rw [hr] at hn
    simp [unit] at hn
  have hr : Tendsto (fun n ↦ (a n).1) atTop atTop := by
    refine tendsto_atTop.mpr fun k ↦ ?_
    filter_upwards [(eventually_all_finite (finite_Iio k)).mpr (fun r _ ↦ he r)] with n hn
    exact le_of_not_gt fun h ↦ hn _ h rfl
  let b (n) : I := ((a n).1 + 1, (a n).2)
  have hfin (i j) : (range b ∩ visible (χ i) j).Finite := by
    let p (n) := Masks.spike χ (b n).1 ((b n).2 + j)
    have hb : Tendsto p atTop (𝓝 0) := by
      have h₁ : Tendsto (fun n ↦ Masks.spike χ 0 (a n).1 + p n) atTop (𝓝 0) :=
        tendsto_pi_nhds.mp htag j
      simpa only [comp_def,add_sub_cancel_left, sub_zero] using h₁.sub ((row_null h 0).comp hr)
    have hh : ∀ᶠ n in atTop, χ i (unit (b n).1 ((b n).2 + j)) = 0 :=
      (tendsto_pi_nhds.mp (tendsto_subtype_rng.mp hb).snd_nhds i).eventually
        ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)
    obtain ⟨N,hN⟩ := eventually_atTop.mp hh
    apply ((finite_Iio N).image b).subset
    rintro _ ⟨⟨n,rfl⟩,hne⟩
    exact ⟨n, lt_of_not_ge (fun h ↦ hne (hN n h)), rfl⟩
  obtain ⟨n, hn⟩ := h.detects _ hfin
  obtain ⟨m, hm⟩ := (hr.eventually (eventually_ge_atTop n)).exists
  exact (Nat.not_succ_le_self _)
    ((hn (mem_image_of_mem Prod.fst (mem_range_self m))).trans hm)

/-- A negative answer to TBE-OP-1155 under CH. -/
public theorem op1155_not_of_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ PearlTopologyProceedings1.PearlL10AllFinitePowersFrechetGroupOmegaPower := by
  obtain ⟨χ,hχ⟩ := exists_witness hCH
  intro h
  exact bad_power hχ (h (Multiplicative (direct χ)) inferInstance
    (inferInstance : T2Space (direct χ)) (finite_power hχ))

end TopologyByExample.OpenProblems.Resolved.FiniteMasks
