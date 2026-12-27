/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Expressions
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Product

/-!
# First-order operations on the configuration tests

Pairing, equality and membership are Borel along expressions. For
projection, range over the countably many charts for the witness and
project off the tuple of variables used in each chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

open Capture.Trace (Algebra Binary Ternary Expr)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S A m f : ZFSet.{u}}
  {P : ZFSet.{u} → Prop} {R : ZFSet.{u} → ZFSet.{u} → Prop}
  {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {F G : ZFSet.{u} → ZFSet.{u}}

namespace Base

variable (h : Base V X S)
include h

/-- Membership in a given test as a configuration predicate. -/
theorem check_mem (ha : A ∈ tests V X S) : Check V X S (fun z ↦ z ∈ A) := by
  have e : ZFSet.sep (fun z ↦ z ∈ A) S = A := ZFSet.ext fun _ ↦
    ZFSet.mem_sep.trans (and_iff_right_of_imp fun hz ↦ h.test_sub ha hz)
  unfold Check Capture.Trace.Test
  rwa [e]

/-- A binary relation on configurations can be tested by evaluating it
on two families on the same power. -/
theorem binary (hd : Definable2 V R)
    (hr : ∀ m ∈ ZFSet.omega.{u}, ∀ a b : Family V X m,
      Test V X m fun t ↦ R (run a t) (run b t)) :
    Binary S (tests V X S) R := by
  intro e he
  have hf := expr_internal h.mem_S (he 0)
  have hg := expr_internal h.mem_S (he 1)
  change Check V X S (fun z ↦ R (e 0 z) (e 1 z))
  refine h.check (by zfdef [hd, hf.mem, hf.defn, hg.mem, hg.defn]) fun m hm f hff ↦ ?_
  exact h.reduce hm hff (he 0) (fun t x ↦ R x (e 1 (apply f t))) fun a ↦
    h.reduce hm hff (he 1) (fun t y ↦ R (run a t) y) (hr _ hm a)

/-- Ternary version of the family criterion. -/
theorem ternary (hd : Definable3 V Q)
    (hr : ∀ m ∈ ZFSet.omega.{u}, ∀ a b c : Family V X m,
      Test V X m fun t ↦ Q (run a t) (run b t) (run c t)) :
    Ternary S (tests V X S) Q := by
  intro e he
  have hf := expr_internal h.mem_S (he 0)
  have hg := expr_internal h.mem_S (he 1)
  have hk := expr_internal h.mem_S (he 2)
  change Check V X S (fun z ↦ Q (e 0 z) (e 1 z) (e 2 z))
  refine h.check (by zfdef [hd, hf.mem, hf.defn, hg.mem, hg.defn, hk.mem, hk.defn])
    fun m hm f hff ↦ ?_
  exact h.reduce hm hff (he 0) (fun t x ↦ Q x (e 1 (apply f t)) (e 2 (apply f t))) fun a ↦
    h.reduce hm hff (he 1) (fun t y ↦ Q (run a t) y (e 2 (apply f t))) fun b ↦
      h.reduce hm hff (he 2) (fun t z ↦ Q (run a t) (run b t) z) (hr _ hm a b)

/-- Read a test after a substitution of expressions. -/
theorem pred (ha : A ∈ tests V X S) (hf : Expr S F) :
    Check V X S (fun z ↦ F z ∈ A) := by
  have hi := expr_internal h.mem_S hf
  have hv := h.test_mem ha
  refine h.check (by zfdef [hi.mem, hi.defn]) fun m hm f hff ↦ ?_
  exact h.reduce hm hff hf (fun _ y ↦ y ∈ A)
    (h.read_family (h.check_mem ha) (trans omega_mem hm))

/-- Project a binary relation whose restrictions to pairs of families
are Borel. -/
theorem project_relation (hsec : Sections V X) (hd : Definable2 V R)
    (hr : ∀ m ∈ ZFSet.omega.{u}, ∀ a b : Family V X m,
      Test V X m fun t ↦ R (run a t) (run b t)) :
    Check V X S (fun z ↦ ∃ y ∈ S, R y z) := by
  have hs := h.mem_S
  have hx := h.mem_X
  refine h.check (by zfdef [hd]) fun m hm f hf ↦ ?_
  have hv := trans (omega_mem (M := V)) hm
  have hfv := trans (charts_mem hx hs _ hv) hf
  let W (n g t : ZFSet.{u}) := ∃ u ∈ tuples V X n, R (apply g u) (apply f t)
  have hd' : Definable2 V fun n t ↦ ∃ g ∈ charts V X S n, W n g t := by
    unfold W
    zfdef [hd, def_charts hx hs, charts_mem hx hs, def_tuples, tuples_mem, def_app, app_mem]
  refine (Test.ex hx hv omega_mem isCountableIn_omega hd' fun n hn ↦ ?_).of_iff fun t _ ↦ ?_
  · have hn' := trans (omega_mem (M := V)) hn
    have hw : Definable2 V (W n) := by
      unfold W
      zfdef [hd, def_tuples, tuples_mem, def_app, app_mem]
    refine Test.ex hx hv (charts_mem hx hs _ hn') (h.charts_count hn) hw fun g hg ↦ ?_
    refine project_product hx hsec hm hn (R := fun t u ↦ R (apply g u) (apply f t))
      fun a ha p q hp hq ↦ ?_
    have hav := trans (omega_mem (M := V)) ha
    obtain ⟨e, he⟩ := h.reindex hn hav hg hq
    obtain ⟨d, hh⟩ := h.reindex hm hav hf hp
    exact (hr _ ha e d).of_iff fun _ ht ↦ by rw [he _ ht, hh _ ht]
  constructor
  · rintro ⟨n, hn, g, hg, u, hu, hR⟩
    exact ⟨_, h.value (trans omega_mem hn) hg hu, hR⟩
  rintro ⟨y, hy, hR⟩
  obtain ⟨n, hn, g, hg, u, hu, rfl⟩ := h.cover hy
  exact ⟨_, hn, _, hg, _, hu, hR⟩

/-- Projection of configuration tests. -/
theorem proj (hsec : Sections V X) (hp : Check V X S P) :
    Check V X S fun z ↦ ∃ y ∈ S, P (ZFSet.pair y z) := by
  have ha := h.test_mem hp
  let R y z := ZFSet.pair y z ∈ ZFSet.sep P S
  have hd : Definable2 V R := by unfold R; zfdef
  have he (y z) (hy : y ∈ S) (hz : z ∈ S) :
      R y z ↔ P (ZFSet.pair y z) := ZFSet.mem_sep.trans (and_iff_right (h.domain.pair hy hz))
  refine (h.project_relation hsec hd fun m hm a b ↦ ?_).of_iff fun z hz ↦ ?_
  · refine (h.read_family hp (trans omega_mem hm) (a.pair b)).of_iff fun t ht ↦ ?_
    rw [run, Form.eval_pair]
    exact (he _ _ (h.run_mem a ht) (h.run_mem b ht)).symm
  exact exists_congr fun y ↦ and_congr_right fun hy ↦ he _ _ hy hz

/-- The test algebra required by the construction of the filter. -/
theorem algebra (hsec : Sections V X) : Algebra S (tests V X S) := by
  have he : Binary S (tests V X S) Eq :=
    h.binary (by zfdef) fun _ hm ↦ h.eq_families (trans omega_mem hm)
  have hi : Binary S (tests V X S) (fun x y ↦ x ∈ y) :=
    h.binary (by zfdef) fun _ hm ↦ h.mem_families (trans omega_mem hm)
  exact ⟨h.domain, fun _ ↦ h.test_sub, fun _ ↦ h.not, fun _ _ ↦ h.and,
    fun _ ↦ h.proj hsec, fun _ ha _ ↦ h.pred ha,
    fun F G hf hg ↦ he (fun | 0 => F | _ => G) (fun i ↦ by cases i <;> [exact hf; exact hg]),
    fun F G hf hg ↦ hi (fun | 0 => F | _ => G) (fun i ↦ by cases i <;> [exact hf; exact hg])⟩

end Base

end TopologyByExample.Forcing.CaptureFrame
