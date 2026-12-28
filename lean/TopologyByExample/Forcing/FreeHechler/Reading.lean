/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Family
public import TopologyByExample.Forcing.HechlerSplitting.Combine
import TopologyByExample.Forcing.FreeHechler.Choice
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Naming presentations of the iterands

Choose all presentation names at once. Local arguments can then use any sufficiently
large elementary submodel containing this single function.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel TreePoset

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}}

/-- The name associated to one order and the corresponding bookkeeping entry. -/
@[expose] noncomputable def reading (B : Book M) (A β : ZFSet.{u}) : ZFSet.{u} :=
  apply A (ZFSet.pair (fsDomain M.carrier β)
    (ZFSet.pair (fsIterLe M.carrier B.f β) (apply B.f β)))

/-- A choice of presentations at every stage. -/
structure HasPresentations (B : Book M) (A : ZFSet.{u}) : Prop where
  /-- The table belongs to the ground model. -/
  mem : A ∈ M.carrier
  /-- Each entry names a presentation in every extension by the preceding stages. -/
  entry : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.reading A β ∈ M.carrier ∧
    IsName (fsDomain M.carrier β) (B.reading A β) ∧
    ∃ C : PresentationFamily.{u}, ∀ G, ∀ hg : IsGeneric (B.poset (B.index_lt hβ)) G,
      C.holds (M.extend _ hg).carrier (B.rel hβ G) (val G (B.reading A β))

variable (C : PresentationFamily.{u})

private def Presents (V : Set ZFSet.{u}) [TransitiveModel V] (z f g : ZFSet.{u}) :=
  ∃ R ∈ V, (∀ p ∈ V, p ∈ R ↔ p ∈ ZFSet.prod (aleph1In V) (aleph1In V) ∧
    ∃ t ∈ apply f p, t ∈ g) ∧ C.holds V R z

private theorem presents_iff (hβ : β ∈ aleph2In M.carrier) {G : Set ZFSet.{u}}
    (hg : IsGeneric (B.poset (B.index_lt hβ)) G) (z : ZFSet.{u}) :
    Presents C (M.extend _ hg).carrier z (apply B.f β) (genericSet (B.poset (B.index_lt hβ)) G) ↔
      C.holds (M.extend _ hg).carrier (B.rel hβ G) z := by
  have h1 := B.aleph1_stage (B.index_lt hβ) hg
  unfold Presents
  rw [h1]
  have hr := B.rel_mem_ext hβ hg
  have hm (x : ZFSet.{u}) : x ∈ B.rel hβ G ↔
      x ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      ∃ t ∈ apply (apply B.f β) x, t ∈ genericSet (B.poset (B.index_lt hβ)) G := by
    rw [rel_standard, fsEvalRel, ZFSet.mem_sep]
  constructor
  · rintro ⟨R, hR, hh, h⟩
    have eq : R = B.rel hβ G := ZFSet.ext fun x ↦
      ⟨fun hx ↦ (hm x).mpr ((hh x (trans hR hx)).mp hx),
        fun hx ↦ (hh x (trans hr hx)).mpr ((hm x).mp hx)⟩
    exact eq ▸ h
  · exact fun h ↦ ⟨_, hr, fun x _ ↦ hm x, h⟩

/-- A mixed book admits a joint choice of presentation names. -/
theorem exists_readings (h : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier,
    ∀ G, ∀ hg : IsGeneric (B.poset (B.index_lt hβ)) G, ∃ z ∈ (M.extend _ hg).carrier,
      C.holds (M.extend _ hg).carrier (B.rel hβ G) z) :
    ∃ A, B.HasPresentations A := by
  have hu : Uniform.{u} fun V _ ρ ↦ Presents C V (ρ 0) (ρ 1) (ρ 2) := by
    unfold Presents
    have h : Uniform.{u} fun V _ ρ ↦ ∀ p ∈ V, p ∈ ρ 0 ↔
        p ∈ ZFSet.prod (aleph1In V) (aleph1In V) ∧ ∃ t ∈ apply (ρ 2) p, t ∈ ρ 3 := by
      uform_auto
    exact (h.and (C.uniform.reindex (fun | 0 => 1 | _ => 0))).ex
  have hP := (B.poset B.index_top).P_mem
  have hx := prod_mem (powersetIn_mem hP)
    (prod_mem (powersetIn_mem (prod_mem hP hP)) fsNicePreorders_mem)
  obtain ⟨A, ha, hw⟩ := Uniform.choose_names (R := Presents C) hu hx
  refine ⟨A, ha, fun β hβ ↦ ?_⟩
  let P := B.poset (B.index_lt hβ)
  have hs := fsDomain_mono (B.index_mem (B.index_lt hβ)) aleph2In_mem
    (B.index_subset (B.index_lt hβ))
  have hl : P.le ⊆ ZFSet.prod (B.poset B.index_top).P (B.poset B.index_top).P := by
    intro z hz
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (P.le_subset hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hs hp, hs hq⟩
  have hf := B.name_mem hβ
  obtain ⟨hn, hnn, hval⟩ := hw P rfl _ (trans fsNicePreorders_mem hf)
    (ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn hP).mpr ⟨P.P_mem, hs⟩,
      ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn (prod_mem hP hP)).mpr ⟨P.le_mem, hl⟩, hf⟩⟩)
    fun G hg ↦ by
      obtain ⟨z, hz, h⟩ := h β hβ G hg
      exact ⟨z, hz, (presents_iff C hβ hg _).mpr h⟩
  exact ⟨hn, hnn, C, fun G hg ↦ (presents_iff C hβ hg _).mp (hval G hg)⟩

end TopologyByExample.Forcing.Book
