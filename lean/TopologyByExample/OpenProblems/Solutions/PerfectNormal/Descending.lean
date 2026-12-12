/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Subfamily
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Recursion

/-!
# Descending open sets in a nonseparable space

Taking complements of closures of countable subsets gives a family of
nonempty opens. Every countable subfamily has a strict lower bound, since
we can add a point of each open to the union of the countable sets.
An internal recursion preserves this property with only ℵ₁ opens.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {X T A : ZFSet.{0}}

/-- Every internally countable subfamily has a strict lower bound in the family. -/
def DescendingIn (M : Set ZFSet.{0}) (A : ZFSet.{0}) : Prop :=
  ∀ C ∈ M, C ⊆ A → IsCountableIn M C →
    ∃ V ∈ A, ∀ U ∈ C, V ⊆ U ∧ ∃ p ∈ U, p ∉ V

/-- A nonseparable space has a small family of opens with strict lower bounds. -/
theorem descending_opens (hx : X ∈ M) (ht : T ∈ M) (hb : IsTopologyIn M X T)
    (hn : ¬ SeparableIn M X T) :
    ∃ A ∈ M, A ⊆ T ∧ HasInjectionIn M A (aleph1In M) ∧ DescendingIn M A := by
  let R (U D : ZFSet.{0}) : Prop := IsCountableIn M D ∧
    (∃ p ∈ U, True) ∧ ∀ V ∈ T, (∀ x ∈ D, x ∉ V) → V ⊆ U
  let P := ZFSet.sep (fun U ↦ ∃ D ∈ powersetIn M X, R U D) T
  have hR : Definable2 M R := by
    have hne : DefinablePred M (fun ρ ↦ ∃ _p ∈ ρ 0, True) :=
      (DefinablePred.bex trans 0 (DefinablePred.eq nonempty 0 0)).of_iff
        fun _ _ ↦ by simp
    exact (DefinablePred.reindex (definable1_isCountableIn (M := M)) (fun _ ↦ 1)).and
      (hne.and (DefinablePred.ball_const trans ht
        ((DefinablePred.ball trans 2 (DefinablePred.mem nonempty 0 1).not).imp
          (Delta0Pred.subset trans nonempty 0 1).toDefinable)))
  have hp : P ∈ M := by
    apply sep_mem_of_definable _ ht
    exact DefinablePred.bex_const trans (powersetIn_mem hx)
      (DefinablePred.reindex hR (fun | 0 => 1 | _ => 0))
  have hlt : Definable2 M (fun U V ↦ V ⊆ U ∧ ∃ p ∈ U, p ∉ V) :=
    (Delta0Pred.subset trans nonempty 1 0).toDefinable.and
      (DefinablePred.bex trans 0 (DefinablePred.mem nonempty 0 2).not)
  suffices h : DescendingIn M P by
    obtain ⟨A, ha, hs, hi, hd, _⟩ := longChain hp hlt h
    exact ⟨A, ha, hs.trans ZFSet.sep_subset, hi, hd⟩
  intro C hc hcs hcc
  obtain ⟨B, hm, hbs, hbc, hhit, hsmall⟩ :=
    selectCountable hc (powersetIn_mem hx) hcc hR (fun _ hu ↦ (ZFSet.mem_sep.mp (hcs hu)).2)
  obtain ⟨E, he, hex, hec, hpick, _⟩ :=
    selectCountable hc hx hcc (show Definable2 M (fun U p ↦ p ∈ U) from
      DefinablePred.mem nonempty 1 0) (by
        intro U hu
        obtain ⟨_, _, _, ⟨p, hpu, _⟩, _⟩ := (ZFSet.mem_sep.mp (hcs hu)).2
        exact ⟨p, hb.2.1 U (ZFSet.sep_subset (hcs hu)) hpu, hpu⟩)
  let D := ZFSet.sUnion B ∪ E
  have hd : D ∈ M := union_mem (sUnion_mem hm) he
  have hdx : D ⊆ X := by
    intro p hpd
    rcases ZFSet.mem_union.mp hpd with hp | hp
    · obtain ⟨F, hf, hpf⟩ := ZFSet.mem_sUnion.mp hp
      exact ((mem_powersetIn hx).mp (hbs hf)).2 hpf
    · exact hex hp
  have hdc : IsCountableIn M D :=
    isCountableIn_union (sUnion_mem hm) he
      (isCountableIn_sUnion_of_isCountableIn hm hbc fun F hf ↦ by
        obtain ⟨_, _, hfc, _⟩ := hsmall F hf
        exact hfc) hec
  let S := ZFSet.sep (fun V ↦ ∀ x ∈ D, x ∉ V) T
  have hsm : S ∈ M := by
    apply sep_mem_of_definable _ ht
    exact DefinablePred.ball_const trans hd (DefinablePred.mem nonempty 0 1).not
  have hv := union_open hb hsm (show S ⊆ T from ZFSet.sep_subset)
  have hdis : ∀ p ∈ D, p ∉ ZFSet.sUnion S := by
    intro p hpd hpv
    obtain ⟨U, hu, hpu⟩ := ZFSet.mem_sUnion.mp hpv
    exact (ZFSet.mem_sep.mp hu).2 p hpd hpu
  have hmax : ∀ U ∈ T, (∀ x ∈ D, x ∉ U) → U ⊆ ZFSet.sUnion S :=
    fun U hu h _ hp ↦ ZFSet.mem_sUnion.mpr ⟨U, ZFSet.mem_sep.mpr ⟨hu, h⟩, hp⟩
  have hne : ∃ _p ∈ ZFSet.sUnion S, True := by
    by_contra hf
    apply hn
    refine ⟨D, hd, hdx, hdc, fun U hu hh ↦ ?_⟩
    obtain ⟨p, hpu, _⟩ := hh
    by_contra h
    exact hf ⟨p, hmax U hu (fun x hx hxu ↦ h ⟨x, hx, hxu⟩) hpu, trivial⟩
  refine ⟨_, ZFSet.mem_sep.mpr ⟨hv, D, (mem_powersetIn hx).mpr ⟨hd, hdx⟩, hdc, hne,
    hmax⟩, fun U hu ↦ ?_⟩
  obtain ⟨F, hf, _, _, hs⟩ := hhit U hu
  obtain ⟨p, hpe, hpu⟩ := hpick U hu
  exact ⟨hs _ hv (fun x hxf ↦ hdis x
    (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sUnion.mpr ⟨F, hf, hxf⟩)))),
    p, hpu, hdis p (ZFSet.mem_union.mpr (Or.inr hpe))⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
