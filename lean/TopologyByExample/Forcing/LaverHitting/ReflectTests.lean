/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.ReflectContinuity

/-!
# Reflection of definable tests along the Laver iteration

Use the closure lemma from the Miller reflection argument with the
stage size and continuity bounds for Laver forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverReflect

open TransitiveModel MillerReflect

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G)
    {Z A : ZFSet.{u}} {T : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Bound the reflection stages needed on a family of size at most ℵ₁. -/
theorem uniform (hCH : CHIn M.carrier) (ha : A ∈ (finalModel M hG).carrier)
    (hs : HasInjectionIn (finalModel M hG).carrier A (aleph1In (finalModel M hG).carrier))
    (hd : Definable2 (finalModel M hG).carrier T)
    (h : ∀ x ∈ A, ∃ β ∈ aleph2In M.carrier, T x β)
    (hm : ∀ x ∈ A, ∀ β γ : ZFSet.{u}, β ⊆ γ → T x β → T x γ) :
    ∃ β ∈ aleph2In M.carrier, ∀ x ∈ A, T x β := by
  obtain ⟨β, hb, hh⟩ := regular_bound (ground_subset M hG aleph2In_mem) (regular M hG hCH)
    (first_lt M hG hCH) ha hs hd h
  refine ⟨β, hb, fun x hx ↦ ?_⟩
  obtain ⟨γ, hg, ht⟩ := hh x hx
  exact hm x hx γ β ((isOrdinal_aleph2In.mem hb).isTransitive _ hg) ht

/-- Reflect an increasing definable test on subsets of a countable ground set
to a single initial stage of uncountable cofinality. -/
theorem reflect (hCH : CHIn M.carrier) (hz : Z ∈ M.carrier)
    (hc : IsCountableIn M.carrier Z) (hd : Definable2 (finalModel M hG).carrier T)
    (h : ∀ x ∈ powersetIn (finalModel M hG).carrier Z, ∃ β ∈ aleph2In M.carrier, T x β)
    (hm : ∀ x ∈ powersetIn (finalModel M hG).carrier Z,
      ∀ β γ : ZFSet.{u}, β ⊆ γ → T x β → T x γ) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel M hG).carrier α ∧
      ∀ x ∈ powersetIn (laverReflectStage M hG hα).carrier Z, T x α := by
  let U := powersetIn (finalModel M hG).carrier Z
  let P (β γ : ZFSet.{u}) := ∀ x ∈ U, Appears M G Z x β → T x γ
  have hz' := ground_subset M hG hz
  have hP : Definable2 (finalModel M hG).carrier P :=
    DefinablePred.ball_const trans (powersetIn_mem hz')
      (((appears_def M hG hz).reindex (fun | 0 => 0 | _ => 1)).imp
        (hd.reindex (fun | 0 => 0 | _ => 2)))
  have hmono (β γ δ) (hsub : γ ⊆ δ) (hp : P β γ) : P β δ :=
    fun x hx he ↦ hm x hx γ δ hsub (hp x hx he)
  have hh (β) (hb : β ∈ aleph2In M.carrier) : ∃ γ ∈ aleph2In M.carrier, β ∈ γ ∧ P β γ := by
    let A := powersetIn (laverReflectStage M hG hb).carrier Z
    have ha : A ∈ (finalModel M hG).carrier :=
      stage_subset M hG hb (powersetIn_mem (ground_stage M hG hb hz))
    have hsub : A ⊆ U := fun x hx ↦ by
      obtain ⟨hx', hs⟩ := (mem_powersetIn (ground_stage M hG hb hz)).mp hx
      exact (mem_powersetIn hz').mpr ⟨stage_subset M hG hb hx', hs⟩
    obtain ⟨γ, hg, hγ⟩ := uniform M hG hCH ha (small M hG hCH hb hz hc) hd
      (fun x hx ↦ h x (hsub hx)) (fun x hx ↦ hm x (hsub hx))
    have hpg : P β γ := fun x hx he ↦ by
      have hs := ((mem_powersetIn hz').mp hx).2
      exact hγ x ((mem_powersetIn (ground_stage M hG hb hz)).mpr
        ⟨(appears_iff M hG hb hz hs).mp he, hs⟩)
    rcases (isOrdinal_aleph2In.mem hb).mem_trichotomous (isOrdinal_aleph2In.mem hg) with
      hl | rfl | hl
    · exact ⟨γ, hg, hl, hpg⟩
    · exact ⟨_, isLimitOrdinal_aleph2In.2.2 β hb, ZFSet.mem_insert _ _,
        hmono _ _ _ (fun _ hh ↦ ZFSet.mem_insert_of_mem _ hh) hpg⟩
    · exact ⟨_, isLimitOrdinal_aleph2In.2.2 β hb, ZFSet.mem_insert _ _,
        hmono _ _ _ (fun _ hh ↦ ZFSet.mem_insert_of_mem _
          ((isOrdinal_aleph2In.mem hb).isTransitive _ hl hh)) hpg⟩
  obtain ⟨α, ha, hca, hhα⟩ := exists_closure (ground_subset M hG aleph2In_mem)
    (regular M hG hCH) (first_lt M hG hCH) hP hh
    (fun β _ γ _ δ hd hg ↦ hmono β γ δ ((isOrdinal_aleph2In.mem hd).isTransitive _ hg))
  refine ⟨α, ha, hca, fun x hx ↦ ?_⟩
  obtain ⟨hxa, hs⟩ := (mem_powersetIn (ground_stage M hG ha hz)).mp hx
  have hxf := stage_subset M hG ha hxa
  obtain ⟨β, hb, he⟩ := earlier M hG (isOrdinal_aleph2In.isTransitive _ ha)
    (isOrdinal_aleph2In.mem ha) (trans aleph2In_mem ha) hca hz hc hxf hs
    ((appears_iff M hG ha hz hs).mpr hxa)
  obtain ⟨γ, hg, hbg, hp⟩ := hhα β hb
  exact hp x ((mem_powersetIn hz').mpr ⟨hxf, hs⟩)
    (Appears.mono M he (((isOrdinal_aleph2In.mem ha).mem hg).isTransitive _ hbg))

end TopologyByExample.Forcing.LaverReflect
