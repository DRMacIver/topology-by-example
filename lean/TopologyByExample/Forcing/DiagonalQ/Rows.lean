/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Matrix
import TopologyByExample.Forcing.Capture.Steps.Branch.Bijection
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.LabelCovers.Definable

/-!
# A countable family of movable rows

Row `(m,s)` will concern every change whose restriction to `m` is `s`. The change `g`
translates `s` by `g ∩ m`. The rows with `s` not contained in `m` will be harmless.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel Orbit

local notation "ω" => ZFSet.omega

/-- A numbering of rows equipped with their action by changes in the prefix filter. -/
structure Rows (Γ c π : ZFSet.{u}) : Prop where
  bij : IsBijection (ZFSet.prod ω Γ) ω c
  perm : Perm ω Γ π
  act : ∀ g ∈ Γ, ∀ m ∈ ω, ∀ s ∈ Γ, apply (apply π g) (apply c (ZFSet.pair m s)) =
    apply c (ZFSet.pair m (add (g ∩ m) s))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Γ c π g m s k : ZFSet.{u}}

theorem add_inter (g h m : ZFSet.{u}) : add g h ∩ m = add (g ∩ m) (h ∩ m) := by
  refine ZFSet.ext fun _ ↦ ?_
  simp only [ZFSet.mem_inter, mem_add]
  tauto

theorem slice_mem (hg : g ∈ finSubsetsIn V ω) (m : ZFSet.{u}) :
    g ∩ m ∈ finSubsetsIn V ω :=
  mem_finSubsetsIn_of_subset omega_mem hg fun _ hx ↦ (ZFSet.mem_inter.mp hx).1

theorem Rows.val (h : Rows Γ c π) (hm : m ∈ ω) (hs : s ∈ Γ) :
    apply c (ZFSet.pair m s) ∈ ω :=
  apply_mem_codomain h.bij.1.1 (ZFSet.pair_mem_prod.mpr ⟨hm, hs⟩)

private theorem decode (hb : IsBijection (ZFSet.prod ω Γ) ω c) (hk : k ∈ ω) :
    ∃ m ∈ ω, ∃ s ∈ Γ, k = apply c (ZFSet.pair m s) := by
  obtain ⟨z, hz, he⟩ := hb.2.2 _ hk
  obtain ⟨m, hm, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ⟨_, hm, _, hs, (apply_eq_of_mem (isFunction_of_isFunc hb.1.1) he).symm⟩

theorem Rows.cases (h : Rows Γ c π) (hk : k ∈ ω) :
    ∃ m ∈ ω, ∃ s ∈ Γ, k = apply c (ZFSet.pair m s) :=
  decode h.bij hk

private theorem bijection (V : Set ZFSet.{u}) [TransitiveModel V] :
    HasBijectionIn V (ZFSet.prod ω (finSubsetsIn V ω)) ω := by
  have ho : ZFSet.omega.{u} ∈ V := omega_mem
  have hp := prod_mem ho (finSubsetsIn_mem ho)
  refine CaptureBranch.bijection_of_injections hp ho
    (isCountableIn_prod ho (finSubsetsIn_mem ho) isCountableIn_omega
      isCountableIn_finSubsetsIn_omega) ?_
  refine hasInjectionIn_of_selector (P := fun m z ↦ z = ZFSet.pair m ∅) ho hp
    (by zfdef) (fun m hm ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hm, empty_mem_finSubsetsIn ho⟩, rfl⟩) ?_
  intro _ _ _ _ _ _ h h'
  exact (ZFSet.pair_inj.mp (h.symm.trans h')).1

theorem exists_rows (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ c ∈ V, ∃ π ∈ V, Rows (finSubsetsIn V ω) c π := by
  obtain ⟨c, hc, hb⟩ := bijection V
  let Γ := finSubsetsIn V ω
  have ho : ZFSet.omega.{u} ∈ V := omega_mem
  have hg : Γ ∈ V := finSubsetsIn_mem ho
  let P (g i j : ZFSet.{u}) := ∃ m ∈ ω, ∃ s ∈ Γ, i = apply c (ZFSet.pair m s) ∧
    j = apply c (ZFSet.pair m (add (g ∩ m) s))
  have hp : Definable3 V P := by
    unfold P add
    zfdef
    · exact LabelCovers.term_sdiff (.inter (.var _) (.var _)) (.var _)
    · exact LabelCovers.term_sdiff (.var _) (.inter (.var _) (.var _))
  obtain ⟨π, hπ, h⟩ := matrix hg ho hp fun g hg' i hi ↦ by
    obtain ⟨m, hm, s, hs, rfl⟩ := decode hb hi
    exact ⟨_, apply_mem_codomain hb.1.1 (ZFSet.pair_mem_prod.mpr
      ⟨hm, add_fin ho (slice_mem hg' m) hs⟩), m, hm, s, hs, rfl, rfl⟩
  have act (g) (hg' : g ∈ Γ) (m) (hm : m ∈ ω) (s) (hs : s ∈ Γ) :
      apply (apply π g) (apply c (ZFSet.pair m s)) =
        apply c (ZFSet.pair m (add (g ∩ m) s)) := by
    have hms := ZFSet.pair_mem_prod.mpr ⟨hm, hs⟩
    obtain ⟨m', hm', s', hs', he, he'⟩ := (h g hg').2 _ (apply_mem_codomain hb.1.1 hms)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
      (hb.1.apply_inj hms (ZFSet.pair_mem_prod.mpr ⟨hm', hs'⟩) he)
    exact he'
  refine ⟨c, hc, π, hπ, hb, ⟨fun g hg' ↦ (h g hg').1, ?_, ?_, ?_⟩, act⟩
  · intro i hi
    obtain ⟨m, hm, s, hs, rfl⟩ := decode hb hi
    rw [act _ (empty_mem_finSubsetsIn ho) _ hm _ hs, show ∅ ∩ m = ∅ by ext; simp, empty_add]
  · intro g hg' k hk i hi
    obtain ⟨m, hm, s, hs, rfl⟩ := decode hb hi
    rw [act _ hk _ hm _ hs, act _ hg' _ hm _ (add_fin ho (slice_mem hk m) hs),
      act _ (add_fin ho hg' hk) _ hm _ hs, add_inter, Orbit.add_assoc]
  · intro i hi
    obtain ⟨m, hm, s, hs, rfl⟩ := decode hb hi
    exact ⟨m, hm, fun g hg' hd ↦ by rw [act _ hg' _ hm _ hs, hd, empty_add]⟩

end TopologyByExample.Forcing.DiagonalQ
