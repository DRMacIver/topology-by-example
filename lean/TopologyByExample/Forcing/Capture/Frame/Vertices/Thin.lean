/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Reflection
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Countable predense subfamilies

Every predense family in a finite power contains a countable subfamily
which was sealed in the construction. The countable chain condition follows
by adjoining to any antichain the set of conditions incompatible with it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J m p q D : ZFSet.{u}}

/-- Coordinatewise compatibility is symmetric. -/
theorem Compatible.symm (h : Compatible J m p q) : Compatible J m q p := by
  intro i hi
  obtain ⟨T, ht, ht₁, ht₂⟩ := h i hi
  exact ⟨_, ht, ht₂, ht₁⟩

/-- Every tuple is compatible with itself. -/
theorem compatible_self (h : ZFSet.IsFunc m J p) : Compatible J m p p :=
  fun _ hi ↦ ⟨_, apply_mem_codomain h hi, fun _ h ↦ h, fun _ h ↦ h⟩

/-- Every family can be made predense by adding only tuples incompatible with it. -/
theorem Forest.complete (hj : Forest V J) (hm : m ∈ ZFSet.omega) (hd : D ∈ V)
    (hD : ∀ d ∈ D, ZFSet.IsFunc m J d) :
    ∃ E ∈ V, Predense J m E ∧ ∀ d ∈ D, ∀ e ∈ E, Compatible J m d e → e ∈ D := by
  have hv := trans (omega_mem (M := V)) hm
  have hjv := hj.mem
  have h : Definable1 V fun e ↦ ∀ d ∈ D, ¬ Compatible J m d e := by
    unfold Compatible
    zfdef [definable_common]
  have ha := sep_mem_of_definable h (funs_mem hm hj.mem)
  refine ⟨_, union_mem hd ha, ⟨fun e he ↦ ?_, fun p hp ↦ ?_⟩, fun d hd e he hc ↦ ?_⟩
  · exact (ZFSet.mem_union.mp he).elim (hD e) fun h ↦ ZFSet.mem_funs.mp (ZFSet.mem_sep.mp h).1
  · by_cases hex : ∃ d ∈ D, Compatible J m p d
    · obtain ⟨d, hd, h⟩ := hex
      exact ⟨d, ZFSet.mem_union.mpr (.inl hd), h⟩
    exact ⟨p, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨ZFSet.mem_funs.mpr hp,
      fun d hd he ↦ hex ⟨d, hd, he.symm⟩⟩)), compatible_self hp⟩
  exact (ZFSet.mem_union.mp he).resolve_right fun h ↦ (ZFSet.mem_sep.mp h).2 _ hd hc

namespace Construction

variable (c : Construction V)

/-- Every predense family has a countable trace sealed at a countable stage. -/
theorem thin (hm : m ∈ ZFSet.omega) (hd : D ∈ V) (hD : Predense c.J m D) :
    ∃ δ ∈ aleph1In V, ∃ E ∈ V, E ⊆ D ∧ IsCountableIn V E ∧
      ZFSet.pair m E ∈ marks c.sequence δ := by
  have hs : D ⊆ finSeqs (sacksP V) :=
    fun _ h ↦ mem_finSeqs.mpr ⟨_, hm, isFunc_mono_right (hD.1 _ h) c.forest.sub⟩
  obtain ⟨δ, hδ, hne, h, hg⟩ := c.plan.closedGuess hd hs (c.def_reflects hm hd)
    (c.reflects hm hd hD)
  have hj := c.start hδ
  have hjv := hj.mem
  have hδv := trans aleph1In_mem hδ
  have hc := c.plan.code_mem
  have hv := trans (omega_mem (M := V)) hm
  let R (d : ZFSet.{u}) := ZFSet.IsFunc m (c.before δ) d ∧ apply c.plan.code d ∈ δ
  have hr : Definable1 V R := by unfold R; zfdef
  let E := ZFSet.sep R D
  have he : E ∈ V := sep_mem_of_definable hr hd
  have hE : Predense (c.before δ) m E := by
    refine ⟨fun _ he ↦ (ZFSet.mem_sep.mp he).2.1, fun p hp ↦ ?_⟩
    obtain ⟨α, hα, d, hd, hc, hf, h⟩ := c.reflected hm hδ hne h hp
    have hsub : c.before α ⊆ c.before δ := history_mono (sub_stage hδ hα)
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hd, isFunc_mono_right hf hsub, sub_stage hδ hα hc⟩,
      fun _ hi ↦ (h _ hi).mono hsub⟩
  have hec := isCountableIn_of_subset he (funs_mem hm hjv)
    (fun _ h ↦ ZFSet.mem_funs.mpr (hE.1 _ h)) (countable_power hm hjv (c.count_before hδ))
  refine ⟨_, hδ, E, he, ZFSet.sep_subset, hec,
    (c.all.step _ hδ).accepts _ hm _ he ?_ ⟨hm, hE⟩⟩
  intro d _
  constructor
  · intro h
    obtain ⟨hd, hf, h⟩ := ZFSet.mem_sep.mp h
    exact ⟨⟨_, hm, hf⟩, (hg d (hs hd)).mpr ⟨hd, h⟩⟩
  rintro ⟨⟨n, hn, hf⟩, h⟩
  obtain ⟨hd, h⟩ := (hg d (mem_finSeqs.mpr ⟨_, hn, isFunc_mono_right hf hj.sub⟩)).mp h
  have he := (dom_eq_of_isFunc hf).symm.trans (dom_eq_of_isFunc (hD.1 d hd))
  exact ZFSet.mem_sep.mpr ⟨hd, he ▸ hf, h⟩

/-- The final order has countable predense subfamilies in every finite power. -/
theorem countable_predense (hm : m ∈ ZFSet.omega) (hd : D ∈ V) (hD : Predense c.J m D) :
    ∃ E ∈ V, E ⊆ D ∧ IsCountableIn V E ∧ Predense c.J m E := by
  obtain ⟨δ, hδ, E, he, hs, hc, h⟩ := c.thin hm hd hD
  exact ⟨_, he, hs, hc, c.sealed hδ h⟩

/-- Every finite power satisfies the countable chain condition. -/
theorem ccc (l : ℕ) : HasCCC V (c.forest.power l) := by
  intro A ha hA
  have hm := zfNat_mem_omega.{u} l
  have h (a) (h : a ∈ A) := c.forest.mem_power.mp (hA.1 h)
  obtain ⟨D, hd, hD, hd'⟩ := c.forest.complete hm ha h
  obtain ⟨E, he, hs, hc, hE⟩ := c.countable_predense hm hd hD
  refine isCountableIn_of_subset ha he ?_ hc
  intro a ha
  obtain ⟨e, he, h'⟩ := hE.2 a (h a ha)
  have hea := hd' _ ha _ (hs he) h'
  have heq : a = e := by
    by_contra hne
    exact hA.2 a ha e hea hne ((c.forest.compat_iff (h a ha) (h e hea)).mpr h')
  exact heq.symm ▸ he

end Construction

end TopologyByExample.Forcing.CaptureVertices
