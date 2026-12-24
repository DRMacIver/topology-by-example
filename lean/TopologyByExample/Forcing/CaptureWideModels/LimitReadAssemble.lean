/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.LimitTowerBuild

/-!
# Assembling `read_tab` at a `cf(δ) = ω` limit cut from stage reading tables

Because `LimitReadTab.PairIter.mem_generic_iff_cuts_uncond` reduces membership
of `(a, u) ∈ I.poset.P` to `(a, ∅) ∈ G` together with the proper prefixes
`(a, restrict u (insert j j)) ∈ G` (`j ∈ dom u`), and `insert j j ∈ δ` at
every limit ordinal `δ`, we do **not** need a separate per-coordinate
`L` / `S` / `C_l ↾ B` case split to build `f_read` at `δ`:

Given a single `W₀`-function `R_tbl` assigning to each proper cut `k ∈ δ` a
valid reading table for `(I n).stage k`, we build `f_coord` directly inside
`W₀` and call `PairIter.limit_read_table`!

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CapturePatterns CaptureIteration
open CaptureIteration.Plan CaptureTheta CaptureBorelStep

variable {s : WideSource.{u}} {c : Construction s.ground.carrier} {δ : ZFSet.{u}}

namespace PairIter

/-- Given a stage reading table family `R_tbl ∈ W₀` indexed by `k ∈ δ`, build
a single `W₀`-function `f_coord` on `(I n).poset.P` reading every proper-cut
prefix `ZFSet.pair a (restrict u (insert j j))` (`j ∈ dom u`), and assemble
the full limit reading table `f_read ∈ W₀` via `PairIter.limit_read_table`. -/
theorem limit_read_table_of_stage_tables {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    (books : ℕ → ZFSet.{u})
    (I : ∀ n, PairIter s.base (extraZeroLift s c n) (books n) δ)
    {n : ℕ} (hn : 0 < n) (hMW₀ : s.middle.carrier ⊆ W₀)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    {f_base R_tbl : ZFSet.{u}}
    (hfb_m : f_base ∈ W₀)
    (hfb_f : ZFSet.IsFunc (extraZeroLift s c n).P (powersetIn W₀ (codeBase (zfNat n))) f_base)
    (hfb_ev : ∀ a ∈ (extraZeroLift s c n).P,
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_base a) A)
    (hR_m : R_tbl ∈ W₀)
    (hR_stage : ∀ k, ∀ hk : k ∈ δ,
      ZFSet.IsFunc ((I n).stage k hk).poset.P
        (powersetIn W₀ (codeBase (zfNat n))) (apply R_tbl k) ∧
      ∀ q ∈ ((I n).stage k hk).poset.P,
        ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply (apply R_tbl k) q) A) :
    ∃ f_read ∈ W₀,
      ZFSet.IsFunc (I n).poset.P (powersetIn W₀ (codeBase (zfNat n))) f_read ∧
      (∀ q ∈ (I n).poset.P,
        ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) A) ∧
      ∀ G, ∀ hG : IsGeneric (I n).poset G,
        W₀ ⊆ (s.middle.extend (I n).poset hG).carrier →
        ∀ z ∈ tuples (s.middle.extend (I n).poset hG).carrier
          (cantorRealsIn (s.middle.extend (I n).poset hG).carrier) (zfNat n),
        (∀ a ∈ (extraZeroLift s c n).P, ZFSet.pair a ∅ ∈ G ↔
          evalCodeOn (s.middle.extend (I n).poset hG).carrier n (apply f_base a) z) →
        (∀ k, ∀ hk : k ∈ δ, ∀ q ∈ ((I n).stage k hk).poset.P,
          q ∈ G ↔ evalCodeOn (s.middle.extend (I n).poset hG).carrier n
            (apply (apply R_tbl k) q) z) →
        ∀ q ∈ (I n).poset.P,
          q ∈ G ↔ evalCodeOn (s.middle.extend (I n).poset hG).carrier n (apply f_read q) z := by
  have hcb_m : codeBase.{u} (zfNat n) ∈ W₀ :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hpcb_m : powersetIn W₀ (codeBase (zfNat n)) ∈ W₀ := powersetIn_mem hcb_m
  have hP_m : (I n).poset.P ∈ W₀ := hMW₀ (I n).poset.P_mem
  have hδ_m : δ ∈ W₀ := hMW₀ (I n).mem
  have htop_m : topCode W₀ n ∈ W₀ := topCode_mem n
  have htop_ev : HasEval W₀ (cantorRealsIn W₀) (zfNat n) (topCode W₀ n)
      (tuples W₀ (cantorRealsIn W₀) (zfNat n)) :=
    hasEval_topCode cantorRealsIn_mem hn
  let IsMaxCut (q j : ZFSet.{u}) : Prop :=
    ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
      q = ZFSet.pair a u ∧ j ∈ dom u ∧ ∀ l ∈ dom u, l ∈ insert j j
  have hIsMaxCut_def : Definable2 W₀ IsMaxCut := by
    have _ : (extraZeroLift s c n).P ∈ W₀ := hMW₀ (extraZeroLift s c n).P_mem
    have _ : s.base.pool δ ∈ W₀ := hMW₀ (s.base.pool_mem (I n).mem)
    unfold IsMaxCut; zfdef
  have hmax_uniq : ∀ q j₁ j₂, IsMaxCut q j₁ → IsMaxCut q j₂ → j₁ = j₂ := by
    rintro q j₁ j₂ ⟨a₁, -, u₁, hu₁, rfl, h1, hm₁⟩ ⟨a₂, -, u₂, -, heq, h2, hm₂⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    have ho₁ := (I n).ord.mem ((mem_pool.mp hu₁).bound h1)
    have ho₂ := (I n).ord.mem ((mem_pool.mp hu₁).bound h2)
    rcases ZFSet.mem_insert_iff.mp (hm₁ j₂ h2) with rfl | h21
    · rfl
    · rcases ZFSet.mem_insert_iff.mp (hm₂ j₁ h1) with rfl | h12
      · rfl
      · exact (ZFSet.mem_irrefl j₁ (ho₁.isTransitive j₂ h21 h12)).elim
  have hdef_fc : Definable2 W₀ fun q C ↦
      (∃ j ∈ δ, IsMaxCut q j ∧ C = apply (apply R_tbl (insert j j)) q) ∨
      ((¬ ∃ j ∈ δ, IsMaxCut q j) ∧ C = topCode W₀ n) := by
    zfdef [hIsMaxCut_def, def_app, app_mem]
  have hmax_mem_stage : ∀ {q j}, IsMaxCut q j →
      ∃ hj : j ∈ δ, q ∈ ((I n).stage (insert j j) (hlim j hj)).poset.P := by
    rintro q j ⟨a, ha, u, hu, rfl, hjdom, hmax⟩
    have hjδ : j ∈ δ := (mem_pool.mp hu).bound hjdom
    have hsub : dom u ⊆ insert j j := fun l hl ↦ hmax l hl
    have hu' : u ∈ s.base.pool (insert j j) :=
      mem_pool.mpr ⟨(mem_pool.mp hu).mem, (mem_pool.mp hu).sub, (mem_pool.mp hu).fn,
        hsub, (mem_pool.mp hu).pattern⟩
    exact ⟨hjδ, ZFSet.pair_mem_prod.mpr ⟨ha, hu'⟩⟩
  obtain ⟨f_coord, hfc_m, hfc_f, hfc_spec⟩ :=
    exists_selector_of_definable hP_m hpcb_m hdef_fc fun q _ ↦ by
      by_cases hx : ∃ j ∈ δ, IsMaxCut q j
      · obtain ⟨j, _, hjmax⟩ := hx
        obtain ⟨hjδ, hqst⟩ := hmax_mem_stage hjmax
        have hC := apply_mem_codomain (hR_stage (insert j j) (hlim j hjδ)).1 hqst
        exact ⟨_, hC, .inl ⟨j, hjδ, hjmax, rfl⟩⟩
      · exact ⟨topCode W₀ n, (mem_powersetIn hcb_m).mpr ⟨htop_m, htop_ev.1⟩,
          .inr ⟨hx, rfl⟩⟩
  have hfc_ev : ∀ q ∈ (I n).poset.P,
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_coord q) A := by
    intro q hq
    rcases hfc_spec q hq with ⟨j, _, hjmax, hC⟩ | ⟨_, hC⟩
    · obtain ⟨hjδ, hqst⟩ := hmax_mem_stage hjmax
      rw [hC]; exact (hR_stage (insert j j) (hlim j hjδ)).2 q hqst
    · rw [hC]; exact ⟨_, tuples_mem _ cantorRealsIn_mem _
        (TransitiveModel.trans omega_mem (zfNat_mem_omega n)), htop_ev⟩
  obtain ⟨f_read, hf_m, hf_f, hf_ev, hf_read⟩ :=
    limit_read_table books I hn hMW₀ hfb_m hfb_f hfb_ev hfc_m hfc_f hfc_ev
  refine ⟨f_read, hf_m, hf_f, hf_ev, fun G hG hW₀W z hz hbase hstage ↦ ?_⟩
  refine hf_read G hG hW₀W z hz hbase fun a ha u hu j hjdom ↦ ?_
  have hjδ : j ∈ δ := (mem_pool.mp hu).bound hjdom
  have hrv : s.base.Valid (insert j j) (restrict u (insert j j)) :=
    ((mem_pool.mp hu).cut (insert_mem (TransitiveModel.trans (I n).mem hjδ)
      (TransitiveModel.trans (I n).mem hjδ)))
  have hrv_δ : restrict u (insert j j) ∈ s.base.pool δ :=
    mem_pool.mpr (hrv.mono fun k hk ↦
      (ZFSet.mem_insert_iff.mp hk).elim (fun h ↦ h ▸ hjδ)
        (fun h ↦ (I n).ord.isTransitive j hjδ h))
  have hqP : ZFSet.pair a (restrict u (insert j j)) ∈ (I n).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha, hrv_δ⟩
  have hq_st : ZFSet.pair a (restrict u (insert j j)) ∈
      ((I n).stage (insert j j) (hlim j hjδ)).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hrv⟩
  have hjmax : IsMaxCut (ZFSet.pair a (restrict u (insert j j))) j :=
    ⟨a, ha, restrict u (insert j j), hrv_δ, rfl,
      mem_dom.mpr ⟨apply u j,
        mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hu).fn hjdom,
          ⟨j, ZFSet.mem_insert _ _, apply u j, rfl⟩⟩⟩,
      fun l hl ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hl
        obtain ⟨_, l', hl', _, he⟩ := mem_restrict.mp hy
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
        exact hl'⟩
  have hfc_eq : apply f_coord (ZFSet.pair a (restrict u (insert j j))) =
      apply (apply R_tbl (insert j j)) (ZFSet.pair a (restrict u (insert j j))) := by
    rcases hfc_spec _ hqP with ⟨j', _, hj'max, hC⟩ | ⟨hno, _⟩
    · rw [hmax_uniq _ j j' hjmax hj'max] at *; exact hC
    · exact (hno ⟨j, hjδ, hjmax⟩).elim
  rw [hfc_eq]
  exact hstage (insert j j) (hlim j hjδ) _ hq_st

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
