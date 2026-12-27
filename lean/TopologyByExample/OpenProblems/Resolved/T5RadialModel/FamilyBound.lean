/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Diagonal
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Prepare
import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition

/-!
# Simultaneous bounds for earlier terms and scheduled sets

At stage γ bound two countable families, the earlier ladder terms and
the ideal members with codes below γ. Only intersections with γ are
needed, so that the current term can be taken below γ.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Columns

open TransitiveModel StageReflection

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T H γ e F r : ZFSet.{u}}

/-- Inclusion up to finitely many exceptions below γ. -/
def Covers (γ U B : ZFSet.{u}) := Set.Finite {x | x ∈ U ∧ x ∈ γ ∧ x ∉ B}

/-- Definability of the bounded almost inclusion test. -/
theorem definable_covers (V : Set ZFSet.{u}) [TransitiveModel V] :
    Definable3 V Covers := by
  have hd : Definable3 V fun γ U B ↦ ∃ E ∈ V, IsFiniteIn V E ∧
      ∀ x ∈ U, x ∈ γ → x ∉ B → x ∈ E := by zfdef [definable1_isFiniteIn (M := V)]
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨E, _, hf, he⟩
    exact (IsFiniteIn.finite hf).subset fun _ hx ↦ he _ hx.1 hx.2.1 hx.2.2
  obtain ⟨E, he, hf, hE⟩ := exists_isFiniteIn_of_finite (M := V) h fun _ hx ↦ trans (hρ 1) hx.1
  exact ⟨E, he, hf, fun x hx hy hz ↦ (hE _).mpr ⟨hx, hy, hz⟩⟩

/-- Bound the traces below γ of an arbitrary countable family in the column ideal. -/
theorem Diagonal.family (hd : Diagonal V (aleph1In V) T) (hγ : γ ∈ aleph1In V)
    (hf : F ∈ V) (hc : IsCountableIn V F) (hs : ∀ U ∈ F, Avoid (aleph1In V) T U) :
    ∃ B ∈ V, B ⊆ γ ∧ Avoid (aleph1In V) T B ∧ ∀ U ∈ F, Covers γ U B := by
  have hγV := trans aleph1In_mem hγ
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨c, hm, hi⟩ := hc
  let R := ZFSet.pairSep (fun n x ↦ ∃ U ∈ F, ZFSet.pair U n ∈ c ∧ x ∈ U) ZFSet.omega γ
  have hr : R ∈ V := pairSep_mem (by zfdef) hw hγV
  have hsub : R ⊆ ZFSet.prod ZFSet.omega γ := by
    intro z hz
    obtain ⟨n, hn, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩
  have hrows : Rows (aleph1In V) T γ R := by
    intro n hn i hi'
    by_cases h : ∃ U ∈ F, ZFSet.pair U n ∈ c
    · obtain ⟨U, hu, he⟩ := h
      refine (hs U hu i hi').subset fun x hx ↦ ?_
      obtain ⟨m, _, y, _, eq, B, hb, hbn, hy⟩ := ZFSet.mem_pairSep.mp hx.2.1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      exact ⟨hi.2 B hb U hu n hn hbn he ▸ hy, hx.2.2⟩
    refine Set.finite_empty.subset fun x hx ↦ ?_
    obtain ⟨m, _, y, _, eq, B, hb, hbn, -⟩ := ZFSet.mem_pairSep.mp hx.2.1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
    exact (h ⟨_, hb, hbn⟩).elim
  obtain ⟨B, hb, hbg, ha, hfin⟩ := hd γ hγ R hr hsub hrows
  refine ⟨B, hb, hbg, ha, fun U hu ↦ ?_⟩
  have hn := apply_mem_codomain hi.1 hu
  exact (hfin _ hn).subset fun x hx ↦ ⟨hx.2.1, ZFSet.mem_pairSep.mpr
    ⟨_, hn, _, hx.2.1, rfl, U, hu, edge hi.1 hu, hx.1⟩, hx.2.2⟩

/-- A single recursion step. The graph r contains all earlier choices.
The injection e schedules all members of the ideal H. -/
def Requirement (H e γ r B : ZFSet.{u}) : Prop :=
  (∀ x ∈ B, x ∈ γ) ∧ ∀ U ∈ H, ((∃ i ∈ γ, ZFSet.pair i U ∈ r) ∨
    (∃ i ∈ γ, ZFSet.pair U i ∈ e)) → Covers γ U B

/-- The recursion step is definable. -/
theorem definable_requirement (hh : H ∈ V) (he : e ∈ V) :
    Definable3 V (Requirement H e) := by
  unfold Requirement
  zfdef [definable_covers V]

/-- The one-step requirement is always satisfiable in the orthogonal ideal. -/
theorem exists_term (hd : Diagonal V (aleph1In V) T) (hh : H ∈ V)
    (hm : ∀ U, U ∈ H ↔ U ∈ V ∧ U ⊆ aleph1In V ∧ IsCountableIn V U ∧ Avoid (aleph1In V) T U)
    (he : e ∈ V) (hi : IsInjection (cntSubsetsIn V (aleph1In V)) (aleph1In V) e)
    (hγ : γ ∈ aleph1In V) (hr : r ∈ V) (hf : ZFSet.IsFunc γ H r) :
    ∃ B ∈ H, Requirement H e γ r B := by
  have hγV := trans aleph1In_mem hγ
  have hc := isCountableIn_of_mem_aleph1In hγ
  let E := ZFSet.sep (fun U ↦ ∃ i ∈ γ, ZFSet.pair U i ∈ e) H
  have hE : E ∈ V := sep_mem_of_definable (by zfdef) hh
  have hsub {U} (h : U ∈ E) : U ∈ cntSubsetsIn V (aleph1In V) := by
    obtain ⟨hU, hs, hc', -⟩ := (hm U).mp (ZFSet.mem_sep.mp h).1
    exact (mem_cntSubsetsIn aleph1In_mem).mpr ⟨hU, hs, hc'⟩
  have hEc : IsCountableIn V E := hasInjectionIn_trans hE hγV omega_mem
    (hasInjectionIn_of_uniqueCode hE hγV (R := fun U i ↦ ZFSet.pair U i ∈ e)
      (by zfdef) (fun _ hu ↦ (ZFSet.mem_sep.mp hu).2) fun _ hu _ hv _ hx ↦
        hi.2 _ (hsub hu) _ (hsub hv) _ (isOrdinal_aleph1In.isTransitive _ hγ hx)) hc
  have hrc : IsCountableIn V (ran r) := hasInjectionIn_trans (ran_mem hr) hγV omega_mem
    (hasInjectionIn_ran_of_func hγV hr hf) hc
  have hfv := union_mem (ran_mem hr) hE
  have hfc := isCountableIn_union (ran_mem hr) hE hrc hEc
  obtain ⟨B, hb, hbγ, hav, hub⟩ := hd.family hγ hfv hfc (fun U hu ↦ by
    apply fun h ↦ ((hm U).mp h).2.2.2
    rcases ZFSet.mem_union.mp hu with h | h
    · obtain ⟨i, hi', rfl⟩ := value hf h
      exact apply_mem_codomain hf hi'
    exact (ZFSet.mem_sep.mp h).1)
  refine ⟨B, (hm B).mpr ⟨hb, fun _ h ↦ isOrdinal_aleph1In.isTransitive _ hγ (hbγ h),
    isCountableIn_of_subset hb hγV hbγ hc, hav⟩, fun _ h ↦ hbγ h, fun U hu h ↦ hub U ?_⟩
  rcases h with ⟨i, _, hi'⟩ | h
  · exact ZFSet.mem_union.mpr (.inl (mem_ran.mpr ⟨i, hi'⟩))
  exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hu, h⟩))

end TopologyByExample.Forcing.Columns
