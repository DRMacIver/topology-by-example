/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Atomic
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Product

/-!
# Passing tests between powers and configurations

Each tuple is itself a finite configuration, and the identity map on a
power is a chart. Conversely, the image of any Borel set under any chart
is a configuration test by projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

universe v

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S m n f A t z : ZFSet.{u}} {P : ZFSet.{u} → Prop}

/-- Every finite ordinal is the value of a constant expression in any variables. -/
theorem numeral (α : Type v) (hn : n ∈ ZFSet.omega) :
    ∃ e : Form α, ∀ g : α → ZFSet.{u}, e.eval g = n := by
  induction n using ZFSet.inductionOn with
  | _ n ih =>
    have hf : {i | i ∈ n}.Finite := by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      exact Set.encard_ne_top_iff.mp
        (PartitionForcing.size_ne_top_of_le (PartitionForcing.size_zfNat _).le)
    obtain ⟨k, f, -, h, he⟩ := enumerate_set hf
    choose e hh using fun i ↦ ih _ (h i) (isOrdinal_omega.isTransitive.mem_trans (h i) hn)
    exact ⟨.node k e, fun g ↦ (congrArg ZFSet.range (funext fun i ↦ hh i g)).trans he⟩

/-- The image of a set under a chart, restricted to the domain. -/
def picture (S f A : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun z ↦ ∃ t ∈ A, apply f t = z) S

/-- Membership in a chart image. -/
theorem mem_picture : z ∈ picture S f A ↔ z ∈ S ∧ ∃ t ∈ A, apply f t = z := ZFSet.mem_sep

/-- The image is internal. -/
theorem picture_mem (hs : S ∈ V) (hf : f ∈ V) (ha : A ∈ V) : picture S f A ∈ V :=
  sep_mem_of_definable (by zfdef [def_app, app_mem]) hs

namespace Base

variable (h : Base V X S)
include h

/-- A chart sending a tuple to itself. -/
theorem identity_chart (hm : m ∈ ZFSet.omega) :
    ∃ f ∈ charts V X S m, ∀ t ∈ tuples V X m, apply f t = t := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  choose a ha using fun i : Fin k ↦ numeral (zfNat.{u} k) (zfNat_mem_omega.{u} i.val)
  let b (i : Fin k) := Form.label (α := zfNat.{u} k) ⟨_, index_mem i⟩
  let e := Form.node k fun i ↦ (a i).pair (b i)
  obtain ⟨f, hf, he⟩ := h.chart hm e
  refine ⟨_, hf, fun t ht ↦ ?_⟩
  rw [he _ ht]
  obtain ⟨g, -, rfl⟩ := tuple_cases ((mem_tuples h.mem_X hm).mp ht)
  ext z
  rw [CaptureFrame.value, Form.mem_eval, mem_zfFinSeq_iff]
  apply exists_congr
  intro i
  rw [Form.eval_pair, ha]
  change ZFSet.pair (zfNat i.val) (apply (zfFinSeq k g) (zfNat i.val)) = z ↔ _
  rw [tuple_apply]
  exact eq_comm

/-- Every tuple belongs to the configuration domain. -/
theorem tuples_sub (hm : m ∈ ZFSet.omega) : tuples V X m ⊆ S := by
  obtain ⟨f, hf, he⟩ := h.identity_chart hm
  exact fun _ ht ↦ he _ ht ▸ h.value (trans omega_mem hm) hf ht

/-- Configuration tests restrict to Borel tests on the tuple space. -/
theorem read_tuples (hm : m ∈ ZFSet.omega) (ha : A ∈ tests V X S) :
    Test V X m (fun t ↦ t ∈ A) := by
  obtain ⟨f, hf, he⟩ := h.identity_chart hm
  exact ((h.mem_tests.mp ha).2.2 _ hm _ hf).of_iff fun _ ht ↦ by rw [he _ ht]

/-- Images of Borel sets under charts are tests. -/
theorem image_borel (hsec : Sections V X) (hm : m ∈ ZFSet.omega)
    (hf : f ∈ charts V X S m) (ha : A ∈ borel V X m) :
    picture S f A ∈ tests V X S := by
  have hx := h.mem_X
  have hv := trans (omega_mem (M := V)) hm
  have hfv := trans (charts_mem hx h.mem_S _ hv) hf
  have hav := trans (borel_mem _ hx _ hv) ha
  refine h.mem_tests.mpr ⟨picture_mem h.mem_S hfv hav, ZFSet.sep_subset, fun n hn p hp ↦ ?_⟩
  have ht : Test V X n fun t ↦ ∃ u ∈ tuples V X m, u ∈ A ∧ apply f u = apply p t := by
    refine project_product hx hsec hn hm
      (R := fun t u ↦ u ∈ A ∧ apply f u = apply p t) fun a h₁ g q hg hq ↦ ?_
    have hw := trans (omega_mem (M := V)) h₁
    obtain ⟨e, he⟩ := h.reindex hm hw hf hq
    obtain ⟨d, hd⟩ := h.reindex hn hw hp hg
    refine ((Test.of_borel hx hv ha).pull hx hv hw hq.mem hq.func hq.read).and ?_ hx hw
    exact (h.eq_families hw e d).of_iff fun _ ht ↦ by rw [he _ ht, hd _ ht]
  refine ht.of_iff fun _ ht ↦ ?_
  rw [mem_picture, and_iff_right (h.value (trans omega_mem hn) hp ht)]
  exact ⟨fun ⟨_, _, h⟩ ↦ ⟨_, h⟩, fun ⟨_, hu, he⟩ ↦ ⟨_, borel_sub hx hv ha hu, hu, he⟩⟩

/-- A Borel subset of a finite power is itself a configuration test. -/
theorem tuple_borel (hsec : Sections V X) (hm : m ∈ ZFSet.omega)
    (ha : A ∈ borel V X m) : A ∈ tests V X S := by
  obtain ⟨f, hf, he⟩ := h.identity_chart hm
  have hs := borel_sub h.mem_X (trans omega_mem hm) ha
  have eq : picture S f A = A := by
    ext t
    rw [mem_picture]
    exact ⟨fun ⟨_, u, hu, e⟩ ↦ ((he _ (hs hu)).symm.trans e) ▸ hu, fun ht ↦
      ⟨h.tuples_sub hm (hs ht), _, ht, he _ (hs ht)⟩⟩
  exact eq ▸ h.image_borel hsec hm hf ha

/-- A Borel predicate of tuples gives exactly its trace as a configuration test. -/
theorem lift_tuples (hsec : Sections V X) (hm : m ∈ ZFSet.omega) (ha : Test V X m P) :
    ZFSet.sep P (tuples V X m) ∈ tests V X S :=
  h.tuple_borel hsec hm ha

end Base

end TopologyByExample.Forcing.CaptureFrame
