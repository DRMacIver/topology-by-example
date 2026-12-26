/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Height
public import TopologyByExample.Forcing.Capture.Signs.Small.PointRows

/-!
# Earlier tests at the height of a model

A numbering in an elementary model identifies its trace on the
tests. Two numberings agree on initial segments along a club. Thus
the numbering chosen during preparation and the one used to choose
a particular guide can be compared without a prescribed enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Elementary Capture.Trace Check Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {K θ S B A Z r s Y : ZFSet.{u}}

/-- Reading the members of an elementary model by an injection in
that model, with no requirement on the range of the injection. -/
theorem Ranked.inter (h : Ranked V B r) (hk : ElemModel V θ K) (hr : r ∈ K) :
    early B r (K ∩ aleph1In V) = K ∩ B := by
  ext x
  rw [mem_early, ZFSet.mem_inter, ZFSet.mem_inter]
  exact ⟨fun ⟨hx, h', _⟩ ↦ ⟨(hk.apply_mem_iff hr h.inj hx).mp h', hx⟩,
    fun ⟨h', hx⟩ ↦ ⟨hx, hk.lookup hr h', h.rank hx⟩⟩

/-- The trace on an earlier set of parameters is obtained by restricting
an initial segment of the larger set. -/
theorem Ranked.earlier (h : Ranked V B r) (g : Ranked V A s) (ha : A ⊆ B) :
    ∀ᶠ δ in clubs V, early B r δ ∩ A = early A s δ := by
  have hd : Definable2 V fun x y ↦ x = y := by zfdef
  filter_upwards [h.choose g.growth hd, g.choose h.growth hd] with δ h₁ h₂
  ext x
  rw [ZFSet.mem_inter]
  constructor
  · rintro ⟨hx, ha⟩
    obtain ⟨_, hy, rfl⟩ := h₂ x hx ⟨_, ha, rfl⟩
    exact hy
  intro hx
  obtain ⟨_, hy, rfl⟩ := h₁ x hx ⟨_, ha (early_sub hx), rfl⟩
  exact ⟨hy, early_sub hx⟩

/-- Two numberings give the same initial segments along a club. -/
theorem Ranked.renumber (h : Ranked V B r) (g : Ranked V B s) :
    ∀ᶠ δ in clubs V, early B r δ = early B s δ := by
  filter_upwards [h.earlier g (fun _ hx ↦ hx)] with δ he
  rw [← he]
  exact ZFSet.ext fun _ ↦ (ZFSet.mem_inter.trans (and_iff_left_of_imp (fun h ↦ early_sub h))).symm

/-- Any countable collection of parameters lies in elementary models
whose heights meet every internal club. -/
theorem frequently_height (h : HThetaSize V θ) (ha : A ∈ V)
    (hs : A ⊆ heredCardLtIn V θ) (hn : IsCountableIn V A) :
    ∃ᶠ δ in clubs V, ∃ K, CountableElemModel V θ K ∧ A ⊆ K ∧ K ∩ aleph1In V = δ := by
  rintro ⟨C, hc, hC, he⟩
  obtain ⟨K, hk, ha', hδ⟩ := h.exists_height ha hs hn hc hC
  exact he _ hδ ⟨_, hk, ha', rfl⟩

/-- Testing just the codes belonging to the chosen models suffices.
There is no quantification over external sequences of variables. -/
theorem PointRows.of_models (hr : Ranked V B r)
    (h : ∃ᶠ δ in clubs V, ∃ θ K Y, CountableElemModel V θ K ∧ r ∈ K ∧
      K ∩ aleph1In V = δ ∧ ZFSet.omega ⊆ Y ∧ Graded S B (K ∩ B) Y (apply Z δ)) :
    PointRows S B (aleph1In V) Z := by
  apply of_frequently hr
  refine h.mono ?_
  rintro δ ⟨θ, K, Y, hk, hr', rfl, hy, hg⟩
  rw [hr.inter hk.toElemModel hr']
  exact ⟨Y, hy, hg⟩

/-- The original signs pass all tests from a countable model containing
the initial numbering, at every configuration parameter. -/
theorem Origin.Rows.in_model (h : Origin.Rows V S B r Z)
    (hk : CountableElemModel V θ K) (hr : r ∈ K) :
    Graded S B (K ∩ B) S (apply Z (K ∩ aleph1In V)) := by
  rw [← h.ranked.inter hk.toElemModel hr]
  exact h.graded _ hk.inter_aleph1_isOrdinal.2

/-- Replacing the numbering preserves the initial grading on a club. -/
theorem Origin.Rows.renumber (h : Origin.Rows V S B r Z) (g : Ranked V B s) :
    ∀ᶠ δ in clubs V, Graded S B (early B s δ) S (apply Z δ) := by
  filter_upwards [club_limit V, h.ranked.renumber g] with δ hδ he
  rw [← he]
  exact h.graded _ hδ.1

end TopologyByExample.Forcing.CaptureSmall
