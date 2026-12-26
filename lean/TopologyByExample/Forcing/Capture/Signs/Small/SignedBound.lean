/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Layers
public import TopologyByExample.Forcing.Capture.Signs.Small.Serve

/-!
# Size of the auxiliary graphs

Twenty power sets over a transitive ground set containing the
configuration domain and the first uncountable ordinal suffice to
contain the graph, including the entry with the certificate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Rule

open Germ Program TreePoset Levels CaptureFormula

variable {Ω π A r s q w E Q c k Z Y δ J D : ZFSet.{u}}

variable {N : Device.{u}} {U b T R : ZFSet.{u}}

open CaptureTraces

variable {H j C F W t η a : ZFSet.{u}}

open CreatureQSet CaptureGuides CaptureStart CaptureFrame

variable {M O : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel O]

variable {I : ℕ → ZFSet.{u}}

theorem Layers.bound (h : Layers V I) (hs : Stored V S B) (ha : Algebra S B)
    (hS : S ∈ I 0) (h₁ : aleph1In V ∈ I 0) (hΩ : Ω ∈ V) (ho : Ω ⊆ aleph1In V)
    (hr : R ∈ V) (hu : ∀ i ∈ Ω, Ultra V (apply R i))
    (hz : Signed N S B (aleph1In V) Ω π w q J R) : R ∈ I 20 := by
  have hω := h.closed 0 _ h₁ omega_mem_aleph1In
  have hB : B ∈ I 2 :=
    h.power hs.tests fun _ hb ↦
      h.power (trans hs.tests hb) fun _ hv ↦ h.closed 0 _ hS (ha.sub hb hv)
  have hO : Ω ∈ I 1 := h.power hΩ fun _ hi ↦ h.closed 0 _ h₁ (ho hi)
  have hA : indices S B Ω ∈ I 5 :=
    h.prod_sub (h.raise hO (by decide : 1 ≤ 2)) hB (indices_mem hs hΩ) fun p hp ↦ by
      obtain ⟨i, hi, f, hf, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hi, (mem_arrays.mp hf).mem⟩
  have hT : apply R (aleph1In V) ∈ I 17 := by
    obtain ⟨A, r, s, E, Q, c, b, heq, rfl, hir, his, hE, hQ, _, hc, _, hb, _⟩ := hz.2
    rw [heq]
    have hm := apply_mem hr (aleph1In_mem (M := V))
    rw [heq] at hm
    obtain ⟨_, hr', hs', he', hq', hc', hb'⟩ := stamp_fields hm
    have hg := h.prod hA hA
    have he : E ∈ I 11 := h.prod_sub hg (h.raise hB (by decide)) he' hE.1
    have hr : r ∈ I 11 :=
      h.prod_sub (h.raise hB (by decide : 2 ≤ 8)) (h.raise h₁ (by decide)) hr' hir.1.1
    have hs : s ∈ I 11 :=
      h.prod_sub (h.raise hA (by decide : 5 ≤ 8)) (h.raise h₁ (by decide)) hs' his.1.1
    have hq : Q ∈ I 11 :=
      h.prod_sub (h.raise hA (by decide : 5 ≤ 8)) (h.raise hB (by decide)) hq' hQ.1
    have hc : c ∈ I 11 :=
      h.prod_sub (h.raise hA (by decide : 5 ≤ 8)) (h.raise hB (by decide)) hc' hc.1
    have hb : b ∈ I 1 := h.power hb' fun _ hi ↦ h.closed 0 _ h₁ (hb.1 hi)
    exact h.pair (h.pack (h.raise hA (by decide : 5 ≤ 11)) hr hs (h.raise hb (by decide)))
      (h.pack he hq hc (h.raise (h.closed 0 _ hω ZFSet.omega_zero) (by decide)))
  refine h.power (n := 19) hr fun p hp ↦ ?_
  obtain ⟨i, hi, u, _, rfl⟩ := ZFSet.mem_prod.mp (hz.1.1 hp)
  obtain rfl := (apply_eq_of_mem (isFunction_of_isFunc hz.1) hp).symm
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  · exact h.pair (h.raise h₁ (by decide : 0 ≤ 17)) hT
  have hh : apply R i ∈ I 2 := by
    refine h.power (apply_mem hr (trans hΩ hi)) fun A hA ↦ ?_
    obtain ⟨hA, hs⟩ := (mem_powersetIn omega_mem).mp ((hu i hi).sub hA)
    exact h.power hA fun x hx ↦ h.closed 0 _ hω (hs hx)
  exact h.pair (h.raise (h.closed 0 _ h₁ (ho hi)) (by decide : 0 ≤ 17))
    (h.raise hh (by decide))

namespace Spec

variable (s : Spec M S X A) (h : Layers V I) (hs : Stored V S B) (ha : Algebra S B)
  (hS : S ∈ I 0) (h₁ : aleph1In V ∈ I 0) (hmv : M ⊆ V) (hone : aleph1In V = aleph1In M)
  (he : B = generated V S A) (hj : j ∈ V) (hr : R ∈ V)

include h hs ha hS h₁ hmv hone he hj hr

theorem fan_bound (ht : t ∈ V) (hu : Narrow.IsUltra V (apply R ∅))
    (hz : fanAux s.device V R s.key j W t) : R ∈ I 60 := by
  have hv := ((s.fan_read hmv hone he hj ht).mp hz).1
  refine h.raise (h.bound hs ha hS h₁ levels_flat.indices levels_flat.small hr ?_ hv)
    (by decide : 20 ≤ 60)
  intro i hi
  rw [ZFSet.mem_singleton.mp hi]
  exact Ultra.of_free hu

theorem tree_bound (hη : η ∈ V)
    (hu : Family V S B (aleph1In V) π inhabited (restrict R (aleph1In V)))
    (hz : treeAux s.device V R s.key j π η) : R ∈ I 60 := by
  have hv := (s.tree_read hmv hone he hj hη).mp hz
  refine h.raise (h.bound hs ha hS h₁ aleph1In_mem (fun _ h ↦ h) hr ?_ hv)
    (by decide : 20 ≤ 60)
  intro i hi
  rw [← signed_level hv hi]
  exact hu.ultra i hi

end Spec

end Rule

end TopologyByExample.Forcing.CaptureSmall
