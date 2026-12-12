/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Cuts
import TopologyByExample.Forcing.Examples.NSVGammaNModel

/-!
# Compactness and normality of an interval of cuts

The cuts whose initial segments admit finite subcovers form a set in the model.
Their union is a cut. A basic neighbourhood of that union extends a finite
subcover to all cuts omitting its upper coordinate. If any cut contained
that coordinate, one more open set would extend the subcover to the principal
cut there, contradicting the choice of the union.
Compactness and the clopen basis then separate disjoint closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {L X T a b : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}

private def principal (L : ZFSet.{0}) (r : ZFSet.{0} → ZFSet.{0} → Prop) (i : ZFSet.{0}) :
    ZFSet.{0} :=
  ZFSet.sep (fun j ↦ j = i ∨ r j i) L

private theorem principal_mem (s : CutSystem M L X T a b r) {i : ZFSet.{0}}
    (hi : i ∈ L) (hai : a = i ∨ r a i) (hbi : ¬ (b = i ∨ r b i)) :
    principal L r i ∈ X := by
  have him := trans s.hl hi
  have hdef : Definable1 M (fun j ↦ j = i ∨ r j i) :=
    (DefinablePred.eq_const him 0).or
      ((DefinablePred.reindex s.hr (fun | 0 => 1 | _ => 0)).spec him)
  refine (s.cut _).mpr ⟨sep_mem_of_definable hdef s.hl, fun _ hj ↦ (ZFSet.mem_sep.mp hj).1,
    ZFSet.mem_sep.mpr ⟨s.ha, hai⟩, fun h ↦ hbi (ZFSet.mem_sep.mp h).2, ?_⟩
  intro j hj k hk hjk
  obtain ⟨hkL, rfl | hki⟩ := ZFSet.mem_sep.mp hk
  · exact ZFSet.mem_sep.mpr ⟨hj, Or.inr hjk⟩
  · exact ZFSet.mem_sep.mpr ⟨hj, Or.inr (s.tr j hj k hkL i hi hjk hki)⟩

private theorem principal_subset (s : CutSystem M L X T a b r) {i d : ZFSet.{0}}
    (hd : d ∈ X) (hi : i ∈ d) : principal L r i ⊆ d := by
  intro j hj
  obtain ⟨hjL, rfl | hji⟩ := ZFSet.mem_sep.mp hj
  · exact hi
  · exact ((s.cut _).mp hd).2.2.2.2 j hjL _ hi hji

private def FiniteInitialCover (M : Set ZFSet.{0}) (X F d : ZFSet.{0}) : Prop :=
  ∃ G ∈ M, G ⊆ F ∧ IsFiniteIn M G ∧ ∀ e ∈ X, e ⊆ d → ∃ U ∈ G, e ∈ U

private theorem definable_finiteInitialCover {F : ZFSet.{0}} (hx : X ∈ M) (hf : F ∈ M) :
    Definable1 M (FiniteInitialCover M X F) := by
  have hsub := (Delta0Pred.subset trans nonempty 1 0).spec hf
  have hfin : DefinablePred M (fun ρ ↦ IsFiniteIn M (ρ 0)) := definable1_isFiniteIn
  have hcover := DefinablePred.ball_const trans hx
    ((Delta0Pred.subset trans nonempty 0 2).toDefinable.imp
      (DefinablePred.bex trans 1 (DefinablePred.mem nonempty 1 0)))
  exact (hsub.toDefinable.and (hfin.and hcover)).ex

private theorem insert_cover {F G U : ZFSet.{0}} (hf : F ∈ M) (hg : G ∈ M)
    (hgf : G ⊆ F) (hfin : IsFiniteIn M G) (hu : U ∈ F) :
    insert U G ∈ M ∧ insert U G ⊆ F ∧ IsFiniteIn M (insert U G) := by
  have hum := trans hf hu
  refine ⟨insert_mem hum hg, ?_, isFiniteIn_insert hum hg hfin⟩
  intro V hv
  rcases ZFSet.mem_insert_iff.mp hv with rfl | hv
  · exact hu
  · exact hgf hv

/-- The interval of internal cuts is compact in the model. -/
theorem CutSystem.compact (s : CutSystem M L X T a b r) : CompactIn M X T false := by
  classical
  intro F hf hF
  obtain ⟨hFT, hcov⟩ := hF
  let D := ZFSet.sep (FiniteInitialCover M X F) X
  have hD : D ∈ M := sep_mem_of_definable (definable_finiteInitialCover s.hx hf) s.hx
  let d₀ := principal L r a
  have hd₀ : d₀ ∈ X := principal_mem s s.ha (Or.inl rfl) (by
    rintro (h | h)
    · exact s.irr a s.ha (h ▸ s.hab)
    · exact s.irr a s.ha (s.tr a s.ha b s.hb a s.ha s.hab h))
  have hd₀D : d₀ ∈ D := by
    obtain ⟨U, hu, hd₀U⟩ := hcov d₀ hd₀
    refine ZFSet.mem_sep.mpr ⟨hd₀,
      {U}, singleton_mem (trans hf hu), ?_, ?_, ?_⟩
    · intro W hW
      exact (ZFSet.mem_singleton.mp hW).symm ▸ hu
    · have hEq : insert U (∅ : ZFSet.{0}) = {U} := by
        ext W
        simp only [ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false, ZFSet.mem_singleton]
      rw [← hEq]
      exact isFiniteIn_insert (trans hf hu) (empty_mem M) isFiniteIn_empty
    · intro d hd hdd₀
      have hEq := le_antisymm hdd₀ (principal_subset s hd ((s.cut _).mp hd).2.2.1)
      exact ⟨U, ZFSet.mem_singleton.mpr rfl, hEq ▸ hd₀U⟩
  let d := ZFSet.sUnion D
  have hd : d ∈ X := by
    refine (s.cut _).mpr ⟨sUnion_mem hD, ?_, ?_, ?_, ?_⟩
    · intro i hi
      obtain ⟨e, he, hie⟩ := ZFSet.mem_sUnion.mp hi
      exact ((s.cut _).mp (ZFSet.mem_sep.mp he).1).2.1 hie
    · exact ZFSet.mem_sUnion.mpr ⟨d₀, hd₀D, ((s.cut _).mp hd₀).2.2.1⟩
    · intro h
      obtain ⟨e, he, hbe⟩ := ZFSet.mem_sUnion.mp h
      exact ((s.cut _).mp (ZFSet.mem_sep.mp he).1).2.2.2.1 hbe
    · intro i hi j hj hij
      obtain ⟨e, he, hje⟩ := ZFSet.mem_sUnion.mp hj
      exact ZFSet.mem_sUnion.mpr ⟨e, he,
        ((s.cut _).mp (ZFSet.mem_sep.mp he).1).2.2.2.2 i hi j hje hij⟩
  obtain ⟨U, hu, hdU⟩ := hcov d hd
  obtain ⟨i, hid, j, hj, hjd, hU⟩ := s.basic U (hFT hu) d hdU
  obtain ⟨p, hp, hip⟩ := ZFSet.mem_sUnion.mp hid
  obtain ⟨hpX, G, hg, hgf, hfin, hG⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨hH, hHf, hHfin⟩ := insert_cover hf hg hgf hfin hu
  have hHcov (e : ZFSet.{0}) (he : e ∈ X) (hje : j ∉ e) :
      ∃ V ∈ insert U G, e ∈ V := by
    rcases s.compare he hpX with hep | hpe
    · obtain ⟨V, hv, hev⟩ := hG e he hep
      exact ⟨V, ZFSet.mem_insert_of_mem U hv, hev⟩
    · exact ⟨U, ZFSet.mem_insert U G, hU e he (hpe hip) hje⟩
  have hNo (e : ZFSet.{0}) (he : e ∈ X) : j ∉ e := by
    intro hje
    let q := principal L r j
    have hqX : q ∈ X := principal_mem s hj
      (Or.inr (by
        have ha := ((s.cut _).mp hd).2.2.1
        rcases s.total a s.ha j hj (fun h ↦ hjd (h ▸ ha)) with haj | hja
        · exact haj
        · exact (hjd (((s.cut _).mp hd).2.2.2.2 j hj a ha hja)).elim))
      (by
        rintro (h | h)
        · exact ((s.cut _).mp he).2.2.2.1 (h.symm ▸ hje)
        · exact ((s.cut _).mp he).2.2.2.1 (((s.cut _).mp he).2.2.2.2 b s.hb j hje h))
    obtain ⟨V, hv, hqV⟩ := hcov q hqX
    obtain ⟨hI, hIf, hIfin⟩ := insert_cover hf hH hHf hHfin hv
    have hqD : q ∈ D := ZFSet.mem_sep.mpr ⟨hqX, _, hI, hIf, hIfin, by
      intro e he heq
      by_cases hje : j ∈ e
      · have heq' := le_antisymm heq (principal_subset s he hje)
        exact ⟨V, ZFSet.mem_insert _ _, heq' ▸ hqV⟩
      · obtain ⟨W, hw, hew⟩ := hHcov e he hje
        exact ⟨W, ZFSet.mem_insert_of_mem V hw, hew⟩⟩
    exact hjd (ZFSet.mem_sUnion.mpr ⟨q, hqD, ZFSet.mem_sep.mpr ⟨hj, Or.inl rfl⟩⟩)
  exact ⟨insert U G, hH, hHf, fun e he ↦ hHcov e he (hNo e he),
    (isFiniteIn_iff_exists_hasInjectionIn_omega hH).mp hHfin⟩

private theorem open_of_neighbourhoods (s : CutSystem M L X T a b r)
    {A : ZFSet.{0}} (ha : A ∈ M)
    (h : ∀ p ∈ A, ∃ U ∈ T, p ∈ U ∧ U ⊆ A) : A ∈ T := by
  let F := ZFSet.sep (fun U ↦ U ⊆ A) T
  have hdef : Definable1 M (fun U ↦ U ⊆ A) :=
    ((Delta0Pred.subset trans nonempty 1 0).spec ha).toDefinable
  have hf : F ∈ M := sep_mem_of_definable hdef s.ht
  have heq : ZFSet.sUnion F = A := by
    refine ZFSet.ext (fun p ↦ ⟨?_, ?_⟩)
    · intro hp
      obtain ⟨U, hu, hpU⟩ := ZFSet.mem_sUnion.mp hp
      exact (ZFSet.mem_sep.mp hu).2 hpU
    · intro hp
      obtain ⟨U, hu, hpU, huA⟩ := h p hp
      exact ZFSet.mem_sUnion.mpr ⟨U, ZFSet.mem_sep.mpr ⟨hu, huA⟩, hpU⟩
  rw [← heq]
  exact union_open s.top hf (fun _ hu ↦ (ZFSet.mem_sep.mp hu).1)

private theorem clopen_neighbourhood (s : CutSystem M L X T a b r) {U d : ZFSet.{0}}
    (hu : U ∈ T) (hd : d ∈ U) : ∃ W ∈ T, X \ W ∈ T ∧ d ∈ W ∧ W ⊆ U := by
  classical
  have hdX := s.top.2.1 U hu hd
  obtain ⟨i, hi, j, hj, hjd, hU⟩ := s.basic U hu d hd
  have hiL := ((s.cut _).mp hdX).2.1 hi
  obtain ⟨W, hw, hW⟩ := s.top.2.2.1 _ (s.neg j hj) _ (s.pos i hiL)
  have hmem (e : ZFSet.{0}) (he : e ∈ X) : e ∈ W ↔ i ∈ e ∧ j ∉ e := by
    simpa only [ZFSet.mem_sep, he, true_and] using hW e he
  refine ⟨W, hw, ?_, (hmem d hdX).mpr ⟨hi, hjd⟩, fun e he ↦ ?_⟩
  · apply open_of_neighbourhoods s (sdiff_mem s.hx (trans s.ht hw))
    intro e he
    obtain ⟨heX, hne⟩ := ZFSet.mem_sdiff.mp he
    by_cases hie : i ∈ e
    · have hje : j ∈ e := by
        by_contra hj'
        exact hne ((hmem e heX).mpr ⟨hie, hj'⟩)
      refine ⟨_, s.pos j hj, ZFSet.mem_sep.mpr ⟨heX, hje⟩, ?_⟩
      intro p hp
      obtain ⟨hpX, hjp⟩ := ZFSet.mem_sep.mp hp
      exact ZFSet.mem_sdiff.mpr ⟨hpX, fun hpW ↦ ((hmem p hpX).mp hpW).2 hjp⟩
    · refine ⟨_, s.neg i hiL, ZFSet.mem_sep.mpr ⟨heX, hie⟩, ?_⟩
      intro p hp
      obtain ⟨hpX, hip⟩ := ZFSet.mem_sep.mp hp
      exact ZFSet.mem_sdiff.mpr ⟨hpX, fun hpW ↦ hip ((hmem p hpX).mp hpW).1⟩
  · have heX := s.top.2.1 W hw he
    exact hU e heX ((hmem e heX).mp he).1 ((hmem e heX).mp he).2

/-- Compactness and the clopen basis give normality of the interval of cuts. -/
theorem CutSystem.normal (s : CutSystem M L X T a b r)
    (hk : CompactIn M X T false) : NormalIn X T := by
  classical
  intro U hu V hv hUV
  let F := ZFSet.sep (fun W ↦ (W ⊆ U ∨ W ⊆ V) ∧
    ∃ Y ∈ T, ∀ p ∈ X, p ∈ Y ↔ p ∉ W) T
  have hsub (A : ZFSet.{0}) (ha : A ∈ M) : Definable1 M (fun W ↦ W ⊆ A) :=
    ((Delta0Pred.subset trans nonempty 1 0).spec ha).toDefinable
  have hdef : Definable1 M (fun W ↦ (W ⊆ U ∨ W ⊆ V) ∧
      ∃ Y ∈ T, ∀ p ∈ X, p ∈ Y ↔ p ∉ W) :=
    (DefinablePred.or (hsub U (trans s.ht hu)) (hsub V (trans s.ht hv))).and
      (DefinablePred.bex_const trans s.ht
        (DefinablePred.ball_const trans s.hx
          ((DefinablePred.mem nonempty 0 1).iff (DefinablePred.mem nonempty 0 2).not)))
  have hf : F ∈ M := sep_mem_of_definable hdef s.ht
  have hfT : F ⊆ T := fun _ hw ↦ (ZFSet.mem_sep.mp hw).1
  have hfCover : Covers X F := by
    intro p hp
    have hAdd {A : ZFSet.{0}} (ha : A ∈ T) (hpA : p ∈ A)
        (hA : ∀ W ⊆ A, W ⊆ U ∨ W ⊆ V) : ∃ W ∈ F, p ∈ W := by
      obtain ⟨W, hw, hWc, hpW, hWA⟩ := clopen_neighbourhood s ha hpA
      exact ⟨W, ZFSet.mem_sep.mpr ⟨hw, hA W hWA, X \ W, hWc, fun p hp ↦ by
        simp only [ZFSet.mem_sdiff, hp, true_and]⟩, hpW⟩
    rcases hUV p hp with hpV | hpU
    · exact hAdd hv hpV (fun _ h ↦ Or.inr h)
    · exact hAdd hu hpU (fun _ h ↦ Or.inl h)
  obtain ⟨G, hg, hgF, hgCover, hgFin⟩ := hk F hf ⟨hfT, hfCover⟩
  let H := ZFSet.sep (fun W ↦ W ⊆ U) G
  have hh : H ∈ M := sep_mem_of_definable (hsub U (trans s.ht hu)) hg
  have hhG : H ⊆ G := fun _ hw ↦ (ZFSet.mem_sep.mp hw).1
  have hhFin := isFiniteIn_of_subset hh hg hhG ((isFiniteIn_iff_exists_hasInjectionIn_omega hg).mpr
    hgFin)
  let A := ZFSet.sUnion H
  have ha : A ∈ T := union_open s.top hh (fun _ hw ↦ hfT (hgF (hhG hw)))
  have haU : A ⊆ U := by
    intro p hp
    obtain ⟨W, hw, hpW⟩ := ZFSet.mem_sUnion.mp hp
    exact (ZFSet.mem_sep.mp hw).2 hpW
  have hb : X \ A ∈ T := by
    apply open_of_neighbourhoods s (sdiff_mem s.hx (sUnion_mem hh))
    intro p hp
    obtain ⟨hpX, hpA⟩ := ZFSet.mem_sdiff.mp hp
    obtain ⟨B, hB, hpB, hAvoid⟩ := avoid_finite s.top hpX hhFin (by
      intro W hw
      obtain ⟨Y, hy, hY⟩ := (ZFSet.mem_sep.mp (hgF (hhG hw))).2.2
      refine ⟨Y, hy, (hY p hpX).mpr (fun hpW ↦ hpA (ZFSet.mem_sUnion.mpr ⟨W, hw, hpW⟩)),
        fun q hq ↦ (hY q (s.top.2.1 Y hy hq)).mp hq⟩)
    refine ⟨B, hB, hpB, fun q hq ↦ ZFSet.mem_sdiff.mpr ⟨s.top.2.1 B hB hq, ?_⟩⟩
    intro hqA
    obtain ⟨W, hw, hqW⟩ := ZFSet.mem_sUnion.mp hqA
    exact hAvoid W hw q hq hqW
  refine ⟨A, ha, X \ A, hb, ?_, ?_, fun _ _ hp ↦ (ZFSet.mem_sdiff.mp hp.1).2 hp.2⟩
  · intro p hp
    by_cases hpV : p ∈ V
    · exact Or.inl hpV
    · obtain ⟨W, hw, hpW⟩ := hgCover p hp
      have hwU : W ⊆ U := ((ZFSet.mem_sep.mp (hgF hw)).2.1).resolve_right
        (fun hwV ↦ hpV (hwV hpW))
      exact Or.inr (ZFSet.mem_sUnion.mpr ⟨W, ZFSet.mem_sep.mpr ⟨hw, hwU⟩, hpW⟩)
  · intro p hp
    by_cases hpU : p ∈ U
    · exact Or.inl hpU
    · exact Or.inr (ZFSet.mem_sdiff.mpr ⟨hp, fun hpA ↦ hpU (haU hpA)⟩)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
