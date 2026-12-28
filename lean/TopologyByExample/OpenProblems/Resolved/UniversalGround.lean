/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.ProperModels.Stem
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.LargeCardinals.Supercompact
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import all TopologyByExample.Forcing.LargeCardinals.StageClosure

/-!
# A cardinal of cofinality ω₂ absorbing powers at ω₁

Work in a transitive model of ZFC. The stage V_ω₂ of the cumulative hierarchy contains all
functions from ω₁ into it, because ω₂ is regular. So its cardinality κ satisfies κ^ω₁ = κ. The
stage is the union of the earlier stages, and each of them has fewer elements because the next
stage contains its power set. Hence κ is a union of ω₂ sets of smaller cardinality.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.UniversalCompacta

open Forcing Forcing.TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set `E` of pairs displays `κ` as a union of sections, indexed by the elements of `I`, each
of which embeds into an element of `κ`. -/
@[expose] def Covers (M : Set ZFSet.{u}) (I κ E : ZFSet.{u}) : Prop :=
  (∀ a ∈ κ, ∃ i ∈ I, ZFSet.pair i a ∈ E) ∧
    ∀ i ∈ I, ∀ S ∈ M, (∀ a ∈ S, ZFSet.pair i a ∈ E) → ∃ μ ∈ κ, HasInjectionIn M S μ

private theorem omega_mem_aleph2 : ZFSet.omega.{u} ∈ aleph2In M :=
  (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)).2

private theorem regular_aleph2 : IsRegularCardinalIn M (aleph2In M) :=
  (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)).1

/-- Functions from ω₁ into the stage V_ω₂ belong to that stage. -/
theorem funsIn_subset_stage :
    funsIn M (aleph1In M) (vStageIn M (aleph2In M)) ⊆ vStageIn M (aleph2In M) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hW : vStageIn M (aleph2In M) ∈ M := vStageIn_mem h2
  have hr := regular_aleph2 (M := M)
  have hω := omega_mem_aleph2 (M := M)
  have h12 : aleph1In M ∈ aleph2In M := mem_cardSuccIn_of_isOrdinal h1 isCardinalIn_aleph1In.1
  intro f hf
  obtain ⟨hfM, hfun⟩ := (mem_funsIn h1 hW).mp hf
  refine mem_vStageIn_of_subset_and_small h2 hω hr hfM (fun z hz ↦ ?_) ⟨_, h12, ?_⟩
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
    refine pair_mem_vStageIn h2 hω hr.1 ((mem_vStageIn_iff h2 hr.1.1).mpr
      ⟨trans h1 ha, ZFSet.rank_lt_of_mem (hr.1.1.isTransitive _ h12 ha)⟩) hb
  · let g := ZFSet.sep (fun z ↦ ∃ p ∈ f, ∃ a ∈ aleph1In M, z = ZFSet.pair p a ∧
      ∃ b ∈ vStageIn M (aleph2In M), p = ZFSet.pair a b) (ZFSet.prod f (aleph1In M))
    have hg : g ∈ M := sep_mem_of_definable (by zfdef) (prod_mem hfM h1)
    refine ⟨g, hg, ⟨ZFSet.sep_subset, fun p hp ↦ ?_⟩, fun p hp q hq a _ hpa hqa ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hp)
      refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ha⟩, _, hp, a, ha, rfl, b, hb,
        rfl⟩, fun c hc ↦ ?_⟩
      obtain ⟨-, p', -, a', -, he, b', -, he'⟩ := ZFSet.mem_sep.mp hc
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (ZFSet.pair_inj.mp he').1.symm
    · obtain ⟨-, p', hp', a', ha', he, b, -, he'⟩ := ZFSet.mem_sep.mp hpa
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨-, q', hq', a', -, he, c, -, he''⟩ := ZFSet.mem_sep.mp hqa
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      subst he' he''
      exact congrArg _ ((hfun.2 _ ha').unique hp' hq')

/-- The stage V_ω₂ does not embed into an earlier stage. -/
theorem not_hasInjectionIn_stage {i : ZFSet.{u}} (hi : i ∈ aleph2In M) :
    ¬ HasInjectionIn M (vStageIn M (aleph2In M)) (vStageIn M i) := by
  intro h
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hr := regular_aleph2 (M := M)
  have hi' := trans h2 hi
  have hV : vStageIn M i ∈ M := vStageIn_mem hi'
  have hP := powersetIn_mem hV
  have hmem : vStageIn M i ∈ vStageIn M (aleph2In M) := by
    refine (mem_vStageIn_iff h2 hr.1.1).mpr ⟨hV, lt_of_le_of_lt ?_ (ZFSet.rank_lt_of_mem hi)⟩
    exact ZFSet.rank_le_iff.mpr fun y hy ↦ ((mem_vStageIn_iff hi' (hr.1.1.mem hi)).mp hy).2
  have hsub : powersetIn M (vStageIn M i) ⊆ vStageIn M (aleph2In M) := fun y hy ↦
    subset_mem_vStageIn h2 hr.1 ((mem_powersetIn hV).mp hy).1 ((mem_powersetIn hV).mp hy).2 hmem
  exact not_hasSurjectionIn_powersetIn hV (hasSurjectionIn_of_hasInjectionIn hP hV
    ((mem_powersetIn hV).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩)
    (hasInjectionIn_trans hP (vStageIn_mem h2) hV
      (hasInjectionIn_of_subset hP hsub) h))

private theorem hasInjectionIn_aleph2_powersetIn_aleph1 :
    HasInjectionIn M (aleph2In M) (powersetIn M (aleph1In M)) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := powersetIn_mem (M := M) h1
  exact hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP h1 fun h ↦
    not_hasSurjectionIn_powersetIn h1 (hasSurjectionIn_of_hasInjectionIn hP h1
      ((mem_powersetIn h1).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩) h)

/-- There is a cardinal above ℵ₂ which absorbs powers at ℵ₁ and is a union of ω₂ sets of smaller
cardinality. -/
theorem exists_cardinal (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ κ ∈ M, IsCardinalIn M κ ∧ aleph2In M ∈ κ ∧
      HasInjectionIn M (funsIn M (aleph1In M) κ) κ ∧ ∃ E ∈ M, Covers M (aleph2In M) κ E := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hr := regular_aleph2 (M := M)
  have hW : vStageIn M (aleph2In M) ∈ M := vStageIn_mem h2
  obtain ⟨γ, hγM, hγ, hb⟩ := exists_hasBijectionIn_ordinal (M := M) hW
  have hγW : HasInjectionIn M γ (vStageIn M (aleph2In M)) :=
    ⟨hb.choose, hb.choose_spec.1, hb.choose_spec.2.1⟩
  have hWγ : HasInjectionIn M (vStageIn M (aleph2In M)) γ :=
    let hs := hasBijectionIn_symm hγM hW hb
    ⟨hs.choose, hs.choose_spec.1, hs.choose_spec.2.1⟩
  let κ := cardIn M (vStageIn M (aleph2In M))
  have hκ : κ ∈ M := cardIn_mem hW
  have hκc : IsCardinalIn M κ := isCardinalIn_cardIn hW
  have hWκ : HasInjectionIn M (vStageIn M (aleph2In M)) κ := hasInjectionIn_cardIn hW
  have hκW : HasInjectionIn M κ (vStageIn M (aleph2In M)) := hasInjectionIn_trans hκ hγM hW
    (hasInjectionIn_of_subset hκ (cardIn_le_of_hasInjectionIn hW hγM hγ hWγ)) hγW
  have hsmall {i : ZFSet.{u}} (hi : i ∈ aleph2In M) :
      ∃ μ ∈ κ, HasInjectionIn M (vStageIn M i) μ :=
    exists_mem_hasInjectionIn_of_not_hasInjectionIn hκ hκc.1 (vStageIn_mem (trans h2 hi))
      fun h ↦ not_hasInjectionIn_stage hi
        (hasInjectionIn_trans hW hκ (vStageIn_mem (trans h2 hi)) hWκ h)
  refine ⟨κ, hκ, hκc, ?_, ?_, ?_⟩
  · -- the second power set of ω₁ is contained in the stage
    have hω := omega_mem_aleph2 (M := M)
    have hP := powersetIn_mem h1
    have hPP := powersetIn_mem hP
    have h1W : aleph1In M ∈ vStageIn M (aleph2In M) := (mem_vStageIn_iff h2 hr.1.1).mpr
      ⟨h1, ZFSet.rank_lt_of_mem (mem_cardSuccIn_of_isOrdinal h1 isCardinalIn_aleph1In.1)⟩
    have hsub : powersetIn M (powersetIn M (aleph1In M)) ⊆ vStageIn M (aleph2In M) := fun _ hy ↦
      vStageIn_trans h2 hr.1.1 (powersetIn_mem_vStageIn h2 hω hr.1
        (powersetIn_mem_vStageIn h2 hω hr.1 h1W)) hy
    have hno : ¬ κ ⊆ aleph2In M := fun h ↦
      not_hasSurjectionIn_powersetIn hP (hasSurjectionIn_of_hasInjectionIn hPP hP
        ((mem_powersetIn hP).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩)
        (hasInjectionIn_trans hPP hW hP (hasInjectionIn_of_subset hPP hsub)
          (hasInjectionIn_trans hW hκ hP hWκ (hasInjectionIn_trans hκ h2 hP
            (hasInjectionIn_of_subset hκ h) hasInjectionIn_aleph2_powersetIn_aleph1))))
    rcases ZFSet.IsOrdinal.mem_trichotomous hr.1.1 hκc.1 with h | h | h
    · exact h
    · exact (hno (h ▸ fun _ hx ↦ hx)).elim
    · exact (hno (hr.1.1.isTransitive _ h)).elim
  · exact hasInjectionIn_trans (funsIn_mem h1 hκ) (funsIn_mem h1 hW) hκ
      (hasInjectionIn_funsIn_of_codomain h1 hκ hW hκW)
      (hasInjectionIn_trans (funsIn_mem h1 hW) hW hκ
        (hasInjectionIn_of_subset (funsIn_mem h1 hW) funsIn_subset_stage) hWκ)
  · obtain ⟨h, hh, hinj⟩ := hκW
    let R := wfRecGraph (vStageStep M) (aleph2In M)
    have hR : R ∈ M :=
      wfRecGraph_mem (fun _ _ _ hr ↦ vStageStep_mem hr) definable3_vStageStep h2
    have hRr : ran R ∈ M := ran_mem hR
    have hRv {i v : ZFSet.{u}} (h' : ZFSet.pair i v ∈ R) : v = vStageIn M i := by
      obtain ⟨_, _, he⟩ := mem_wfRecGraph.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
    let E := ZFSet.sep (fun z ↦ ∃ i ∈ aleph2In M, ∃ a ∈ κ, z = ZFSet.pair i a ∧
      ∃ v ∈ ran R, ZFSet.pair i v ∈ R ∧ ∃ w ∈ v, ZFSet.pair a w ∈ h) (ZFSet.prod (aleph2In M) κ)
    have hE : E ∈ M := sep_mem_of_definable (by zfdef) (prod_mem h2 hκ)
    have hEm {i a : ZFSet.{u}} (h' : ZFSet.pair i a ∈ E) :
        a ∈ κ ∧ ∃ w ∈ vStageIn M i, ZFSet.pair a w ∈ h := by
      obtain ⟨-, i', -, a', ha', he, v, -, hv, w, hw, haw⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha', w, hRv hv ▸ hw, haw⟩
    refine ⟨E, hE, fun a ha ↦ ?_, fun i hi S hS hSE ↦ ?_⟩
    · obtain ⟨w, haw, -⟩ := hinj.1.2 a ha
      have hw := (ZFSet.pair_mem_prod.mp (hinj.1.1 haw)).2
      obtain ⟨hwM, hwr⟩ := (mem_vStageIn_iff h2 hr.1.1).mp hw
      have hlt := rank_add_one_lt_of_isCardinalIn h2 omega_mem_aleph2 hr.1 hwr
      have hi : (w.rank + 1).toZFSet ∈ aleph2In M := by
        rw [← hr.1.1.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
        exact ⟨_, hlt, rfl⟩
      have hv : ZFSet.pair (w.rank + 1).toZFSet (vStageIn M (w.rank + 1).toZFSet) ∈ R :=
        mem_wfRecGraph.mpr ⟨_, hi, rfl⟩
      refine ⟨_, hi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩, _, hi, a, ha, rfl, _,
        mem_ran.mpr ⟨_, hv⟩, hv, w, ?_, haw⟩⟩
      refine (mem_vStageIn_iff (trans h2 hi) (ZFSet.isOrdinal_toZFSet _)).mpr ⟨hwM, ?_⟩
      rw [Ordinal.rank_toZFSet]
      exact Order.lt_succ _
    · obtain ⟨μ, hμ, hVμ⟩ := hsmall hi
      refine ⟨μ, hμ, hasInjectionIn_trans hS (vStageIn_mem (trans h2 hi)) (trans hκ hμ) ?_ hVμ⟩
      refine ⟨restrict h S, restrict_mem hh hS, ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩,
        fun a ha b hb w _ haw hbw ↦ hinj.2 a (hEm (hSE a ha)).1 b (hEm (hSE b hb)).1 w
          (ZFSet.pair_mem_prod.mp (hinj.1.1 (pair_mem_restrict.mp haw).1)).2
          (pair_mem_restrict.mp haw).1 (pair_mem_restrict.mp hbw).1⟩
      · obtain ⟨hzh, a, ha, w, rfl⟩ := mem_restrict.mp hz
        obtain ⟨haκ, w', hw', haw'⟩ := hEm (hSE a ha)
        exact ZFSet.pair_mem_prod.mpr ⟨ha, (hinj.1.2 a haκ).unique haw' hzh ▸ hw'⟩
      · obtain ⟨haκ, w, hw, haw⟩ := hEm (hSE a ha)
        exact ⟨w, pair_mem_restrict.mpr ⟨haw, ha⟩, fun w' hw' ↦
          (hinj.1.2 a haκ).unique (pair_mem_restrict.mp hw').1 haw⟩

end TopologyByExample.OpenProblems.Resolved.UniversalCompacta
