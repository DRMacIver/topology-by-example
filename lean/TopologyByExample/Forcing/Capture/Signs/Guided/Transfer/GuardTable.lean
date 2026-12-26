/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.Guard
public import TopologyByExample.Forcing.Capture.Signs.Models.FamilyRelations
public import TopologyByExample.Forcing.Boolean.Elementary.Model
public import TopologyByExample.Forcing.Boolean.TruthFilter

/-!
# Simultaneous codes for bounding exams

One ground parameter works for all cuts, all upper input codes and
all natural bounds. Any elementary model containing that parameter
can read the resulting open code at a cut and an input in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel Capture.Trace Language CaptureEvents CaptureIteration Elementary

variable {M : CTM.{u}} {D S T θ N i F k : ZFSet.{u}} {m : Language.{u}} [Numerical m]

/-- Interpret a table at one cut and one exam code. -/
def boundedCode (T k i F : ZFSet.{u}) (r d : ℕ) :=
  let f : ZFSet.{u} := {ZFSet.pair i F}
  apply (apply T (ZFSet.pair (ZFSet.pair f f) (guardToken k r d))) i

/-- A guarded open code at an index of an internal family. -/
def GuardTable (Q : ForcingFamily M.carrier D) (S T k : ZFSet.{u}) :=
  ∀ i, ∀ hi : i ∈ D, ∀ F, CaptureEvents.Code (Q.poset i hi) S F → ∀ r d,
    CaptureEvents.Code (Q.poset i hi) S (boundedCode T k i F r d) ∧
    ∀ y : (Q.poset i hi).Generics,
      eval S (boundedCode T k i F r d) y.val = guard (eval S F y.val) r d

/-- The evaluated code stays in the elementary model of its inputs. -/
theorem boundedCode_mem (h : ElemModel M.carrier θ N)
    (hT : T ∈ N) (hk : k ∈ N) (hi : i ∈ N) (hf : F ∈ N) (r d : ℕ) :
    boundedCode T k i F r d ∈ N := by
  have hg := h.singleton (h.pair hi hf)
  have hn (n : ℕ) := h.omega_sub (zfNat_mem_omega n)
  exact h.lookup (h.lookup hT (h.pair (h.pair hg hg) (h.pair hk (h.pair (hn r) (hn d))))) hi

private theorem singleton_at (i F : ZFSet.{u}) : apply {ZFSet.pair i F} i = F := by
  refine apply_eq_of_mem ?_ (ZFSet.mem_singleton.mpr rfl)
  constructor
  · intro z hz
    exact ⟨_, _, ZFSet.mem_singleton.mp hz⟩
  intro z v w hv hw
  exact (ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp hv).trans (ZFSet.mem_singleton.mp hw).symm)).2

/-- The whole table is in the ambient ground, independently of the model
in which an exam will be used. -/
theorem exists_guardTable (Q : ForcingFamily M.carrier D) (hd : D ∈ M.carrier)
    (hs : Stored M.carrier m.space m.tests) :
    ∃ T ∈ M.carrier, ∃ k ∈ M.carrier, GuardTable Q m.space T k := by
  obtain ⟨α, k, hk, he⟩ := guard_test hs
  have hu := powersetIn_mem (prod_mem Q.bound_mem hs.domain)
  have hw := powersetIn_mem (prod_mem hd hu)
  have hh := prod_mem (singleton_mem hk) (prod_mem omega_mem omega_mem)
  obtain ⟨T, ht, hT⟩ := Q.relation_table α hd hs.domain hw hh
  refine ⟨T, ht, k, hk, fun i hi F hf r d ↦ ?_⟩
  let f : ZFSet.{u} := {ZFSet.pair i F}
  have hf' : F ∈ powersetIn M.carrier (ZFSet.prod Q.bound m.space) := by
    refine (mem_powersetIn (prod_mem Q.bound_mem hs.domain)).mpr ⟨hf.mem, fun z hz ↦ ?_⟩
    obtain ⟨p, hp, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hf.sub hz)
    exact ZFSet.pair_mem_prod.mpr ⟨Q.sub _ hi hp, hu⟩
  have hfm : f ∈ powersetIn M.carrier (ZFSet.prod D
      (powersetIn M.carrier (ZFSet.prod Q.bound m.space))) := by
    refine (mem_powersetIn (prod_mem hd hu)).mpr
      ⟨singleton_mem (pair_mem (trans hd hi) hf.mem), fun z hz ↦ ?_⟩
    rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hf'⟩
  have a := (hT _ hfm _ hfm (guardToken k r d) (ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega r, zfNat_mem_omega d⟩⟩)).2 _ hi
  refine ⟨a.1, fun y ↦ ZFSet.ext fun u ↦ ?_⟩
  have h := a.2 _ y.property u
  have hf0 : apply f i = F := singleton_at i F
  rw [hf0, he] at h
  exact h.trans (and_iff_right_of_imp fun hg ↦
    (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hg).1).1)

end TopologyByExample.Forcing.CaptureSmall.Program
