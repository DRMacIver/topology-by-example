/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteHitting.Chain
public import TopologyByExample.Forcing.IndependentSplitting.LimitStep

/-!
# Possible members at earlier stages

For an infinite set in a limit extension, fix a decision table from a
stage `α`. At each intermediate stage consider the natural numbers which
are possible according to some condition of the quotient forcing.
These approximations decrease and contain the set. A real from stage
`α` meeting all the approximations meets the actual set. The reason is
finite support. If the real misses the set, bound the support of a
condition preventing any meeting in the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.FiniteHitting

open Forcing Forcing.TransitiveModel

open IndependentSplitting Forcing.Book

/-- Natural numbers which the table assigns to some available condition. -/
def possible (P D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ∃ p ∈ P, ZFSet.pair p i ∈ D) ZFSet.omega

theorem mem_possible {i P D : ZFSet.{u}} : i ∈ possible P D ↔
    i ∈ ZFSet.omega ∧ ∃ p ∈ P, ZFSet.pair p i ∈ D := ZFSet.mem_sep

theorem possible_mem {V : Set ZFSet.{u}} [TransitiveModel V] {P D : ZFSet.{u}}
    (hP : P ∈ V) (hD : D ∈ V) : possible P D ∈ V :=
  sep_mem_of_definable (by zfdef) omega_mem

/-- Evaluate all the earlier quotients in one model, using the generic set `K`. -/
def earlier (P K D δ : ZFSet.{u}) : ZFSet.{u} :=
  possible (ZFSet.sep (fun p ↦ restrict p δ ∈ K) P) D

theorem earlier_def {V : Set ZFSet.{u}} [TransitiveModel V] {P K D : ZFSet.{u}}
    (hP : P ∈ V) (hK : K ∈ V) (hD : D ∈ V) :
    DefTerm V (fun ρ ↦ earlier P K D (ρ 0)) := by
  unfold earlier possible
  zfdef

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} [Book.Ccc B]
  {G : Set ZFSet.{u}} {α β δ ξ A D X : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

include hG in
omit [Book.Ccc B] in
theorem earlier_eq (hβ : B.Index β) (hδ : B.Index δ) (hs : δ ⊆ β) (D : ZFSet.{u}) :
    earlier (U.frame.conds β) (gs (G := G) hβ) D δ = possible (quot G hδ β) D := by
  unfold earlier
  congr 1
  ext p
  rw [ZFSet.mem_sep, mem_quot hG hδ hβ hs, mem_gs hG hβ]
  exact and_congr_right fun hp ↦ and_iff_left
    (domain_mono_label hβ hδ hs (restrict_mem_domain hβ hδ hs hp))

include hG in
omit [Book.Ccc B] in
theorem possible_anti (hβ : B.Index β) (hδ : B.Index δ) (hξ : B.Index ξ)
    (hs : δ ⊆ β) (ht : ξ ⊆ δ) (D : ZFSet.{u}) :
    possible (quot G hδ β) D ⊆ possible (quot G hξ β) D := by
  intro i hi
  obtain ⟨hi, p, hp, hpi⟩ := mem_possible.mp hi
  exact mem_possible.mpr ⟨hi, p, quot_anti hG hβ hδ hξ hs ht hp, hpi⟩

/-- An actual infinite set gives infinite approximations. -/
theorem possible_infinite (hα : B.Index α) (hβ : B.Index β) (hδ : B.Index δ)
    (hs : δ ⊆ β) (hi : IsInfiniteSubOmega A)
    (ht : IsTable (quot G hα β) (U.frame.le B.f β) (B.res G β) (aleph1In (St hG hα)) A D) :
    IsInfiniteSubOmega (possible (quot G hδ β) D) := by
  refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
  obtain ⟨i, h, hmi⟩ := hi.2 m hm
  obtain ⟨p, hp, hpi⟩ := (ht.mem_iff i (omega_subset_aleph1In (hi.1 h))).mp h
  exact ⟨i, mem_possible.mpr ⟨hi.1 h, p, (isGenExt_quot hG hδ hβ hs).subset p hp, hpi⟩, hmi⟩

/-- A ground real hitting every earlier approximation hits the limit. -/
theorem hits_limit (hα : B.Index α) (hβ : B.Index β) (ha : α ∈ β) (hl : IsLim β)
    (hD : D ∈ St hG hα)
    (ht : IsTable (quot G hα β) (U.frame.le B.f β) (B.res G β) (aleph1In (St hG hα)) A D)
    (hX : X ∈ St hG hα)
    (hh : ∀ δ, ∀ hd : δ ∈ β, α ∈ δ →
      ∃ i ∈ possible (quot G (B.index_of_mem hβ hd) β) D, i ∈ X) :
    ∃ i ∈ A, i ∈ X := by
  by_contra hn
  have hs := B.subset_of_mem hβ ha
  have he := isGenExt_quot hG hα hβ hs
  obtain ⟨p, hp, hav⟩ := he.exists_avoiding
    (Φ := fun p ↦ ∃ i ∈ ZFSet.omega, i ∈ X ∧ ZFSet.pair p i ∈ D) (by zfdef) fun p hp h ↦ by
      obtain ⟨i, hiω, hiX, hpi⟩ := h
      exact hn ⟨i, (ht.mem_iff i (omega_subset_aleph1In hiω)).mpr ⟨p, hp, hpi⟩, hiX⟩
  obtain ⟨δ, hd, had, hb⟩ := exists_bound_lim hβ hl ha (dom_finite hβ hp.2)
    fun _ h ↦ dom_subset hβ hp.2 h
  have hδ := B.index_of_mem hβ hd
  have hsδ := B.subset_of_mem hβ hd
  have hsα := B.subset_of_mem hδ had
  obtain ⟨i, hi, hiX⟩ := hh δ hd had
  obtain ⟨hiω, q, hq, hqi⟩ := mem_possible.mp hi
  obtain ⟨hqd, hqG⟩ := (mem_quot hG hδ hβ hsδ).mp hq
  have hpr := restrict_mem_res hβ hδ hsδ (res_gen hG hβ) hp
  have hp' : restrict p δ ∈ B.res G δ := ⟨hpr.1.1, hpr.2⟩
  obtain ⟨r, hr, hrp, hrq⟩ := (res_gen hG hδ).directed hp'
    ⟨hqG, restrict_mem_domain hβ hδ hsδ hqd⟩
  obtain ⟨w, hw, hwp, hwq, hwr, -⟩ := exists_amalgam hβ hδ hsδ hp.2 hqd
    (fun γ hγ _ ↦ hb γ hγ) hr.2 hrp hrq
  have hw' := quot_anti hG hβ hδ hα hsδ hsα ((mem_quot hG hδ hβ hsδ).mpr ⟨hw, hwr ▸ hr.1⟩)
  exact hav w hw' hwp ⟨i, hiω, hiX,
    ht.mono _ (quot_anti hG hβ hδ hα hsδ hsα hq) w hw' i hwq hqi⟩

end TopologyByExample.FiniteHitting
