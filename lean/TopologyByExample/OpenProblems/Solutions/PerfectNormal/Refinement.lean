/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Selection

/-!
# Refining open covers inside a transitive model

Every open set is a countable union of closed pieces. Normality gives an open
neighbourhood of each piece whose closure is contained in the original open.
Collecting these neighbourhoods preserves an upper bound of ℵ₁ on the size of a family.
The same decomposition reduces countable subcovers of an open union to its closed pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- It is enough to cover each closed piece of an open union countably. -/
theorem countable_subfamily (hx : X ∈ M) (hb : BaseIn M X T)
    (ha : A ∈ M) (hao : A ⊆ T)
    (h : ∀ V ∈ T, X \ V ⊆ ZFSet.sUnion A →
      ∃ C ∈ M, C ⊆ A ∧ IsCountableIn M C ∧ X \ V ⊆ ZFSet.sUnion C) :
    ∃ C ∈ M, C ⊆ A ∧ IsCountableIn M C ∧ ZFSet.sUnion A ⊆ ZFSet.sUnion C := by
  have hu := union_open hb.1 ha hao
  obtain ⟨G, hg, hgo, hgc, he⟩ := hb.2.2.1 _ hu
  let R : ZFSet.{0} → ZFSet.{0} → Prop := fun V C ↦
    IsCountableIn M C ∧ ∀ x ∈ X, x ∉ V → ∃ U ∈ C, x ∈ U
  have hd : Definable2 M R :=
    (DefinablePred.reindex (definable1_isCountableIn (M := M)) (fun _ ↦ 1)).and
      (DefinablePred.ball_const trans hx ((DefinablePred.mem nonempty 0 1).not.imp
        (DefinablePred.bex trans 2 (DefinablePred.mem nonempty 1 0))))
  have hex : ∀ V ∈ G, ∃ C ∈ powersetIn M A, R V C := by
    intro V hv
    obtain ⟨C, hc, hca, hcc, hcover⟩ := h V (hgo hv) (by
      intro x hxx
      obtain ⟨hxX, hnv⟩ := ZFSet.mem_sdiff.mp hxx
      exact of_not_not fun hnu ↦ hnv ((he x hxX).mp hnu V hv))
    exact ⟨C, (mem_powersetIn ha).mpr ⟨hc, hca⟩, hcc,
      fun x hxx hnv ↦ ZFSet.mem_sUnion.mp (hcover (ZFSet.mem_sdiff.mpr ⟨hxx, hnv⟩))⟩
  obtain ⟨B, hm, hsub, hc, hhit, hsmall⟩ :=
    selectCountable hg (powersetIn_mem ha) hgc hd hex
  refine ⟨_, sUnion_mem hm, ?_, isCountableIn_sUnion_of_isCountableIn hm hc ?_, ?_⟩
  · intro U hu'
    obtain ⟨C, hC, hU⟩ := ZFSet.mem_sUnion.mp hu'
    exact ((mem_powersetIn ha).mp (hsub hC)).2 hU
  · intro C hC
    obtain ⟨_, _, hcc, _⟩ := hsmall C hC
    exact hcc
  · intro x hxu
    have hxx := hb.1.2.1 _ hu hxu
    by_contra hn
    apply (he x hxx).mpr _ hxu
    intro V hv
    obtain ⟨C, hC, _, hcV⟩ := hhit V hv
    by_contra hnv
    obtain ⟨U, hU, hxU⟩ := hcV x hxx hnv
    exact hn (ZFSet.mem_sUnion.mpr ⟨U, ZFSet.mem_sUnion.mpr ⟨C, hC, hU⟩, hxU⟩)

/-- An open set separating the complement of U from W witnesses that the closure
of W is contained in U. This formulation avoids a separate closure operator. -/
def Shrunk (X T W U : ZFSet.{0}) : Prop :=
  ∃ V ∈ T, (∀ x ∈ X, x ∈ U ∨ x ∈ V) ∧ ∀ x ∈ W, x ∉ V

theorem shrunk_definable (hx : X ∈ M) (ht : T ∈ M) : Definable2 M (Shrunk X T) :=
  (Delta0Pred.bex_const trans ht
    ((Delta0Pred.ball_const trans hx ((Delta0Pred.mem nonempty 0 3).or
      (Delta0Pred.mem nonempty 0 1))).and
      (Delta0Pred.ball trans 1 (Delta0Pred.mem nonempty 0 1).not))).toDefinable

/-- Use perfect normality to shrink one open to a countable family. -/
theorem shrink_one {U : ZFSet.{0}} (hx : X ∈ M) (ht : T ∈ M)
    (hb : BaseIn M X T) (hu : U ∈ T) :
    ∃ C ∈ powersetIn M T, IsCountableIn M C ∧
      (∀ x ∈ U, ∃ W ∈ C, x ∈ W) ∧ ∀ W ∈ C, Shrunk X T W U := by
  obtain ⟨G, hg, hgo, hgc, he⟩ := hb.2.2.1 U hu
  let R : ZFSet.{0} → ZFSet.{0} → Prop := fun V W ↦
    Shrunk X T W U ∧ ∀ x ∈ X, x ∈ V ∨ x ∈ W
  have hd : Definable2 M R := by
    have hU := trans ht hu
    have hs : DefinablePred M (fun ρ ↦ Shrunk X T (ρ 1) U) :=
      (DefinablePred.reindex (shrunk_definable hx ht)
        (fun | 0 => 2 | _ => 0)).spec hU
    exact hs.and (DefinablePred.ball_const trans hx ((DefinablePred.mem nonempty 0 1).or
      (DefinablePred.mem nonempty 0 2)))
  have hex : ∀ V ∈ G, ∃ W ∈ T, R V W := by
    intro V hv
    obtain ⟨W, hw, Y, hy, hW, hY, hd'⟩ := hb.2.1 U hu V (hgo hv)
      (fun x hxx ↦ or_iff_not_imp_right.mpr fun hn ↦ (he x hxx).mp hn V hv)
    exact ⟨W, hw, ⟨Y, hy, hY,
      fun x hxw hxy ↦ hd' x (hb.1.2.1 W hw hxw) ⟨hxy, hxw⟩⟩, hW⟩
  obtain ⟨C, hm, hsub, hc, hhit, hall⟩ := selectCountable hg ht hgc hd hex
  refine ⟨C, (mem_powersetIn ht).mpr ⟨hm, hsub⟩, hc, fun x hxu ↦ ?_, fun W hw ↦ ?_⟩
  · have hxx := hb.1.2.1 _ hu hxu
    by_contra hn
    apply (he x hxx).mpr _ hxu
    intro V hv
    obtain ⟨W, hw, _, hW⟩ := hhit V hv
    exact (hW x hxx).resolve_right fun hxw ↦ hn ⟨W, hw, hxw⟩
  · obtain ⟨V, _, hW, _⟩ := hall W hw
    exact hW

/-- Shrink an entire family of size at most ω₁ without increasing this bound. -/
theorem shrink_family (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T)
    (ha : A ∈ M) (hao : A ⊆ T) (hi : HasInjectionIn M A (aleph1In M)) :
    ∃ B ∈ M, B ⊆ T ∧ HasInjectionIn M B (aleph1In M) ∧
      ZFSet.sUnion A ⊆ ZFSet.sUnion B ∧ ∀ W ∈ B, ∃ U ∈ A, Shrunk X T W U := by
  let R : ZFSet.{0} → ZFSet.{0} → Prop := fun U C ↦ IsCountableIn M C ∧
    (∀ x ∈ U, ∃ W ∈ C, x ∈ W) ∧ ∀ W ∈ C, Shrunk X T W U
  have hd : Definable2 M R :=
    (DefinablePred.reindex (definable1_isCountableIn (M := M)) (fun _ ↦ 1)).and
      ((DefinablePred.ball trans 0 (DefinablePred.bex trans 2 (DefinablePred.mem nonempty 1 0))).and
        (DefinablePred.ball trans 1 (shrunk_definable hx ht)))
  obtain ⟨S, hs, hsub, hsi, hhit, hall⟩ :=
    selectFamily ha (powersetIn_mem ht) aleph1In_mem isOrdinal_aleph1In hi hd
      (fun _ hu ↦ shrink_one hx ht hb (hao hu))
  refine ⟨_, sUnion_mem hs, ?_, hasInjectionIn_sUnion_of_aleph1 hs hsi ?_, ?_, ?_⟩
  · intro W hw
    obtain ⟨C, hc, hW⟩ := ZFSet.mem_sUnion.mp hw
    exact ((mem_powersetIn ht).mp (hsub hc)).2 hW
  · intro C hc
    obtain ⟨_, _, hcc, _⟩ := hall C hc
    exact hasInjectionIn_trans (trans hs hc) omega_mem aleph1In_mem hcc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  · intro x h
    obtain ⟨U, hu, hxU⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨C, hc, _, hcov, _⟩ := hhit U hu
    obtain ⟨W, hw, hxw⟩ := hcov x hxU
    exact ZFSet.mem_sUnion.mpr ⟨W, ZFSet.mem_sUnion.mpr ⟨C, hc, hw⟩, hxw⟩
  · intro W hw
    obtain ⟨C, hc, hW⟩ := ZFSet.mem_sUnion.mp hw
    obtain ⟨U, hu, _, _, hsh⟩ := hall C hc
    exact ⟨U, hu, hsh W hW⟩

/-- If a finite family of shrunk opens covers D, a countable family of original opens
covers its closure. This form gives a separating neighbourhood at each remaining point. -/
theorem separate_countable {D C : ZFSet.{0}} (hx : X ∈ M) (ht : T ∈ M)
    (hb : BaseIn M X T) (ha : A ∈ M) (hc : C ∈ M) (hfin : IsFiniteIn M C)
    (hcover : Covers D C) (hs : ∀ W ∈ C, ∃ U ∈ A, Shrunk X T W U) :
    ∃ B ∈ M, B ⊆ A ∧ IsCountableIn M B ∧
      ∀ x ∈ X, x ∉ ZFSet.sUnion B → ∃ W ∈ T, x ∈ W ∧ ∀ y ∈ D, y ∉ W := by
  obtain ⟨B, hm, hsub, hbc, hhit, _⟩ := selectCountable hc ha
    (isCountableIn_of_isFiniteIn hc hfin) (shrunk_definable hx ht) hs
  refine ⟨B, hm, hsub, hbc, fun x hxx hn ↦ ?_⟩
  have hsep : ∀ U ∈ C, ∃ V ∈ T, x ∈ V ∧ ∀ y ∈ V, y ∉ U := by
    intro U hu
    obtain ⟨Y, hy, V, hv, hpair, hd⟩ := hhit U hu
    exact ⟨V, hv, (hpair x hxx).resolve_left
      (fun hxy ↦ hn (ZFSet.mem_sUnion.mpr ⟨Y, hy, hxy⟩)),
      fun y hyv hyu ↦ hd y hyu hyv⟩
  obtain ⟨W, hw, hxw, hd⟩ := avoid_finite hb.1 hxx hfin hsep
  refine ⟨W, hw, hxw, fun y hy hyw ↦ ?_⟩
  obtain ⟨U, hu, hyu⟩ := hcover y hy
  exact hd U hu y hyw hyu

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
