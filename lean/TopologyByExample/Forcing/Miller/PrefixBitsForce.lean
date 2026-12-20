/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PrefixDefs
public import TopologyByExample.Forcing.Layer015
import TopologyByExample.Forcing.Layer007

/-!
# Forcing and realizing prescribed finite bits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

/-- All generic filters containing c give the indicated membership bits. -/
def ForcesMatch {A : Set ZFSet.{u}} [TransitiveModel A] (P : ForcingPoset A)
    (x i z c : ZFSet.{u}) : Prop :=
  ∀ G, IsGeneric P G → c ∈ G → Match i z (val G x)

/-- Strengthening preserves forced agreement. -/
theorem ForcesMatch.mono {A : Set ZFSet.{u}} [TransitiveModel A] {P : ForcingPoset A}
    {x i z c q : ZFSet.{u}} (h : ForcesMatch P x i z c) (hqc : P.Le q c) :
    ForcesMatch P x i z q :=
  fun G hG hq ↦ h G hG (hG.upward hq hqc.mem_right hqc)

private theorem match_def :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Match (ρ 0) (ρ 1) (ρ 2)) :=
  PureDelta0.ball 0 ((PureDelta0.mem 0 3).iff (PureDelta0.mem 0 2))

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) {x i z c : ZFSet.{u}}
    (hxm : x ∈ M.carrier) (hxn : IsName P.P x)

private def names (x i z : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => check P.one i
  | 1 => check P.one z
  | _ => x

include hxm in
private theorem names_mem (hi : i ∈ M.carrier) (hz : z ∈ M.carrier) :
    ∀ j, names M P x i z j ∈ M.carrier
  | 0 => check_mem P.one_mem hi
  | 1 => check_mem P.one_mem hz
  | _ + 2 => hxm

include hxn in
private theorem names_name (i z : ZFSet.{u}) :
    ∀ j, IsName P.P (names M P x i z j)
  | 0 => isName_check P.one_mem_P i
  | 1 => isName_check P.one_mem_P z
  | _ + 2 => hxn

include hxm hxn in
private theorem interpretation {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {φ : ZFFormula} (hφ : ∀ T : Set ZFSet.{u}, IsTransitiveClass T →
      ∀ ρ : ℕ → ZFSet.{u}, (∀ j, ρ j ∈ T) → (Realize T φ ρ ↔ R (ρ 0) (ρ 1) (ρ 2)))
    (hi : i ∈ M.carrier) (hz : z ∈ M.carrier) {G} (hG : IsGeneric P G) :
    Realize (M.extend P hG).carrier φ (val G ∘ names M P x i z) ↔ R i z (val G x) := by
  rw [hφ _ (M.extend P hG).model.trans (val G ∘ names M P x i z) fun j ↦
    ⟨_, names_mem M P hxm hi hz j, names_name M P hxn i z j, rfl⟩]
  simp only [Function.comp_apply, names, val_check hG.one_mem]


include hxm in
private theorem force_def (φ : ZFFormula) :
    Definable3 M.carrier (fun i z c ↦ Forces P φ c (names M P x i z)) := by
  have hd := ((definable_forces P φ).reindex
    (fun | 0 => 3 | 1 => 1 | 2 => 2 | _ => 0)).spec hxm
  have hc := definable2_check P.one_mem
  refine (DefinablePred.ex ((hc.reindex (fun | 0 => 1 | _ => 0)).and
    (DefinablePred.ex ((hc.reindex (fun | 0 => 3 | _ => 0)).and
      (hd.reindex (fun | 0 => 1 | 1 => 0 | _ => 4)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨_, _, rfl, _, _, rfl, hf⟩
    convert hf using 1
    funext j
    match j with
    | 0 | 1 | _ + 2 => rfl
  · intro hf
    refine ⟨_, check_mem P.one_mem (hρ 0), rfl, _, check_mem P.one_mem (hρ 1), rfl, ?_⟩
    convert hf using 1
    funext j
    match j with
    | 0 | 1 | _ + 2 => rfl

include hxm hxn in
private theorem all_def {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : PureDelta0 (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2))) :
    Definable3 M.carrier (fun i z c ↦ ∀ G, IsGeneric P G → c ∈ G → R i z (val G x)) := by
  obtain ⟨φ, -, hφ⟩ := h.exists_formula
  refine ((DefinablePred.mem_const P.P_mem 2).imp (force_def M P hxm φ)).of_iff fun ρ hρ ↦ ?_
  constructor
  · intro hf G hG hp
    have hv := (truth_lemma hG φ (names_mem M P hxm (hρ 0) (hρ 1))
      (names_name M P hxn _ _)).mpr ⟨_, hp, hf (hG.subset hp)⟩
    exact (interpretation M P hxm hxn (R := R) hφ (hρ 0) (hρ 1) hG).mp hv
  · intro ha hp
    refine (forces_iff_forall_generic M P φ hp (names_mem M P hxm (hρ 0) (hρ 1))
      (names_name M P hxn _ _)).mpr fun G hG hg ↦ ?_
    exact (interpretation M P hxm hxn (R := R) hφ (hρ 0) (hρ 1) hG).mpr (ha G hG hg)


include hxm hxn

/-- Forced agreement is definable in the ground model. -/
theorem forcesMatch_def : Definable3 M.carrier (ForcesMatch P x) :=
  all_def M P hxm hxn (R := Match) match_def

/-- The possible finite patterns below a condition are definable in the ground model. -/
theorem possible_def : Definable3 M.carrier (Possible P x) := by
  refine (all_def M P hxm hxn (R := fun i z y ↦ ¬ Match i z y) match_def.not).not.of_iff
    fun ρ _ ↦ ?_
  constructor
  · intro h
    by_contra hn
    exact h (fun G hg hp hm ↦ hn ⟨G, hg, hp, hm⟩)
  · exact fun ⟨G, hg, hp, hm⟩ h ↦ h G hg hp hm

/-- Agreement in a given generic extension is forced by some member of
that generic. -/
theorem forcesMatch_truth (hi : i ∈ M.carrier) (hz : z ∈ M.carrier)
    {G} (hG : IsGeneric P G) :
    Match i z (val G x) ↔ ∃ c ∈ G, ForcesMatch P x i z c := by
  obtain ⟨φ, -, hφ⟩ := match_def.exists_formula
  refine ⟨fun h ↦ ?_, fun ⟨_, hp, hf⟩ ↦ hf G hG hp⟩
  have hm := names_mem M P hxm hi hz
  have hn := names_name M P hxn i z
  obtain ⟨c, hc, hf⟩ := (truth_lemma hG φ hm hn).mp
    ((interpretation M P hxm hxn (R := Match) hφ hi hz hG).mpr h)
  exact ⟨c, hc, fun K hK hk ↦ (interpretation M P hxm hxn (R := Match) hφ hi hz hK).mp
    ((truth_lemma hK φ hm hn).mpr ⟨c, hk, hf⟩)⟩

end TopologyByExample.Forcing.MillerApprox
