/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LaverModel
public import TopologyByExample.Forcing.LaverHitting.SuccessorContext
public import TopologyByExample.Forcing.LaverHitting.SuccessorLift
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Successor preservation of hitting for the Laver iteration

Extend the prescribed master condition to the predecessor stage. Use its
hitting property to choose a master tree at the last coordinate, imposing
comparison with the prescribed continuation whenever that coordinate is
a condition. Inserting the name for this tree gives the desired extension.

The reflection of the predecessor and the evaluation of the iterand adapt
arguments from the countable support and Laver model libraries written by
Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

open TransitiveModel PPointLimit Successor

variable {M : CTM.{u}} {γ θ N p : ZFSet.{u}}

private theorem predecessor (h : Model M.carrier θ N) (hs : insert γ γ ∈ N) :
    γ ∈ N := by
  have ht := heredCardLtIn_isTransitive h.mem h.regular.1
  obtain ⟨φ, -, hφ⟩ := (PureDelta0.mem 0 1).and
    (PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1)))
  have hg := ht _ (h.elem.2.2.1 hs) (ZFSet.mem_insert γ γ)
  refine elemSubmodel_mem_of_unique_def h.elem.2.2 (φ := φ) (ρ := fun _ ↦ insert γ γ)
    (fun _ ↦ hs) hg fun x hx ↦ ?_
  rw [hφ {z | z ∈ heredCardLtIn M.carrier θ} (fun _ _ ha hb ↦ ht _ ha hb) _
    (fun i ↦ by cases i <;> [exact hx; exact h.elem.2.2.1 hs])]
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨hx', hm⟩
    rcases ZFSet.mem_insert_iff.mp hx' with rfl | hxg
    · rfl
    rcases hm γ (ZFSet.mem_insert _ _) with he | hgx
    · exact he.symm
    · exact (ZFSet.mem_asymm hxg hgx).elim
  rintro rfl
  exact ⟨ZFSet.mem_insert _ _, fun _ hz ↦ ZFSet.mem_insert_iff.mp hz⟩

private theorem iterand (M : CTM.{u}) (hγ : γ ∈ aleph2In M.carrier)
    (K) (hk : IsGeneric (stage (laverIterSpec M) hγ) K) :
    (csIterStageQ M (laverIterSpec M) hγ).eval hk =
      laverPoset (M.extend (stage (laverIterSpec M) hγ) hk).carrier := by
  obtain ⟨hp, hl, ho⟩ := laverIterStageQ_eval M hγ hk
  cases he : (csIterStageQ M (laverIterSpec M) hγ).eval hk with
  | mk A L t _ _ _ _ _ _ _ _ =>
    simp only [he] at hp hl ho
    subst hp
    subst hl
    subst ho
    rfl

private theorem prescribed {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (hγ : γ ∈ κ)
    (hγ1 : insert γ γ ∈ insert κ κ) (h : Model M.carrier θ N) (hgn : γ ∈ N)
    (hpn : p ∈ N) (hp : p ∈ (P spec hγ1).P) :
    ∃ T ∈ N, IsName (stage spec hγ).P T ∧ (γ ∈ dom p → T = apply p γ) := by
  by_cases hd : γ ∈ dom p
  · have hp' := (mem_csIterP spec hγ1).mp hp
    have hn := elemSubmodel_apply_mem h.mem h.regular h.elem.2.2 hpn hgn hp'.2.1 hd
    exact ⟨_, hn, (csIterStageQ M spec hγ).B_names _
      (hp'.2.2.2.2 γ (ZFSet.mem_insert _ _) hd).1, fun _ ↦ rfl⟩
  exact ⟨∅, elemSubmodel_empty_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, hpn⟩,
    isName_empty _, fun hd' ↦ (hd hd').elim⟩

/-- A hitting master condition extends through a successor stage of
the Laver iteration, with conditional comparison for the continuation. -/
theorem extension_succ (M : CTM.{u}) {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    (ih : ConditionalExtension M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) :
    ConditionalExtension M (laverIterSpec M)
      (ZFSet.mem_insert_of_mem _ (isLimitOrdinal_aleph2In.2.2 _ hγ)) := by
  intro θ N β q H p hθ hr hw hpow hel hA hL hβ hsub hbn hq hqg hh hn hhit hpn hp
  let spec := laverIterSpec M
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ
  have hs := ZFSet.mem_insert_of_mem (aleph2In M.carrier) (isLimitOrdinal_aleph2In.2.2 _ hγ)
  have h : Model M.carrier θ N := ⟨hθ, hr, hw, hel⟩
  by_cases he : β = insert γ γ
  · subst β
    exact ⟨q, ⟨res_self hq, hqg, fun _ _ _ hle ↦ by rwa [res_self hp] at hle⟩, hhit⟩
  have hbg : β ⊆ γ := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp (hsub hx) with rfl | hxg
    · apply False.elim
      apply he
      ext z
      refine ⟨fun hz ↦ hsub hz, fun hz ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact hx
      exact (csIter_isOrdinal spec hβ).isTransitive _ hx hz'
    exact hxg
  have hgn := predecessor h (csIter_reflect_ord spec hθ hr h.omega hel hs hA)
  have hgs : γ ⊆ insert γ γ := fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx
  obtain ⟨ha, hl, hw'⟩ := csIter_reflect_stage spec hθ hr hs hpow hel hA hL hi hgs hgn
  obtain ⟨hb, hc, hw''⟩ := csIter_reflect_twoStep spec hθ hr h.omega hs hpow hel hA hL
    (ZFSet.mem_insert γ γ) hgn
  obtain ⟨r, hm, hhit'⟩ := ih hθ hr hw hw' hel ha hl hβ hbg hbn hq hqg hh hn hhit
    (h.restrict_mem hpn hgn) (res_mem hi hp)
  obtain ⟨T, ht, htn, hte⟩ := prescribed spec hγ hs h hgn hpn hp
  have ho : (stage spec hγ).one ∈ N :=
    elemSubmodel_empty_mem hθ hr h.omega hel.2.2 ⟨_, ha⟩
  have hn' : IsName (stage spec hγ).P H := name_later hbg hn
  obtain ⟨S, hpair, hgen, hgood⟩ := coordinate (csIterStageQ M spec hγ) h hw'' hb hc ha hl ho
    hm.2.1 hh hn' hhit' ht htn (iterand M hγ)
  exact ⟨_, master spec hγ hs h hgn hb hβ hbg hp hm hte hpair hgen hgood,
    hit spec hγ hs h hpow hgn hA hL hb hh hn' hpair hgood⟩

end TopologyByExample.Forcing.LaverHitting
