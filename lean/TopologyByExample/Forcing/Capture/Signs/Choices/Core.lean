/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Combine
public import TopologyByExample.Forcing.Capture.Frame.Base.Stored

/-!
# The countable part of the configuration domain

Configurations that use no vertices form a countable domain closed under pairs
and finite sets. On this domain every internal relation can be read as a trace.
This permits finite certificates to be selected uniformly in the parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

/-- The configurations with empty support. -/
def core (F : Frame V S X B) := ZFSet.sep (fun x ↦ F.supp x = ∅) S

namespace Core

variable (F : Frame V S X B) {x t : ZFSet.{u}}

omit [TransitiveModel V] in
theorem mem : x ∈ core F ↔ x ∈ S ∧ F.supp x = ∅ := ZFSet.mem_sep

omit [TransitiveModel V] in
theorem sub : core F ⊆ S := ZFSet.sep_subset

omit [TransitiveModel V] in
theorem small (ht : t ∈ core F) : Small S t := by
  obtain ⟨ht, he⟩ := (mem F).mp ht
  exact (F.small ht).mpr fun h ↦ by rw [F.singleton h] at he; simp at he

omit [TransitiveModel V] in
theorem domain : Domain (core F) where
  trans t ht x hx := by
    have h := small F ht
    have he := ((mem F).mp ht).2
    refine (mem F).mpr ⟨h.2 hx, Set.eq_empty_of_forall_notMem fun a ha ↦ ?_⟩
    have : a ∈ F.supp t := (F.members h a).mpr ⟨x, hx, ha⟩
    simp [he] at this
  finite t hf hs := by
    have h : Small S t := ⟨hf, fun _ hx ↦ sub F (hs hx)⟩
    refine (mem F).mpr ⟨h.mem F.alg.toDomain, Set.eq_empty_of_forall_notMem fun a ha ↦ ?_⟩
    obtain ⟨x, hx, ha⟩ := (F.members h a).mp ha
    simp [((mem F).mp (hs hx)).2] at ha

omit [TransitiveModel V] in
theorem test : core F ∈ B := by
  have h := F.alg
  have ht : Unary S B (fun u ↦ ∀ x ∈ S, x ∉ F.supp u) := by trace_def h [F.occurs]
  refine ht.test.of_iff fun u hu ↦ ?_
  exact ⟨fun hs ↦ Set.eq_empty_of_forall_notMem fun a ha ↦
    hs _ (F.vertex (F.atom hu ha)) ha, fun he _ _ ↦ by simp [he]⟩

theorem internal (hs : Stored V S B) : core F ∈ V := trans hs.tests (test F)

theorem countable (hs : Stored V S B) : IsCountableIn V (core F) := by
  obtain ⟨E, hE, hl⟩ := F.list ∅ F.no_constants
  have h := F.alg
  have ht : Binary S B (fun u i ↦ E ∅ i u) := by trace_def h [hE.test]
  let R := code S (fun u i ↦ E ∅ i u)
  have hr : R ∈ V := trans hs.tests ht.test
  have hd : Definable2 V (fun u i ↦ row R u i) := by unfold row; zfdef
  have he : ∀ u ∈ core F, ∃ i ∈ ZFSet.omega, row R u i := by
    intro u hu
    obtain ⟨hu, hs⟩ := (mem F).mp hu
    obtain ⟨i, hi, hei⟩ := hl ∅ h.empty u hu (by simp [hs])
    exact ⟨i, hi, (row_code h.toDomain hu (h.nat hi)).mpr hei⟩
  obtain ⟨f, hf, hff, hfr⟩ := exists_selector_of_definable (internal F hs) omega_mem hd he
  refine ⟨f, hf, hff, ?_⟩
  intro u hu u' hu' i hi hui hui'
  have he' (x) (hx : x ∈ core F) (hxi : ZFSet.pair x i ∈ f) : x ∈ S ∧ E ∅ i x := by
    refine ⟨sub F hx, (row_code (Γ := fun u i ↦ E ∅ i u) h.toDomain (sub F hx)
      (h.nat hi)).mp ?_⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hff) hxi ▸ hfr x hx
  exact (hE.unique ∅ h.empty i hi).unique (he' u hu hui) (he' u' hu' hui')

theorem subset_test (hs : Stored V S B) (ht : t ∈ V) (h : t ⊆ core F) : t ∈ B :=
  hs.countable F.alg ht (isCountableIn_of_subset ht (internal F hs) h (countable F hs))
    (fun _ hx ↦ sub F (h hx))

/-- All definable relations on the core are tests. -/
theorem formula (hs : Stored V S B) {P : ZFSet.{u} → Prop} (hp : Definable1 V P) :
    Unary S B (fun x ↦ x ∈ core F ∧ P x) := by
  have ht := subset_test F hs (sep_mem_of_definable hp (internal F hs)) ZFSet.sep_subset
  have h := F.alg
  have h' : Unary S B (fun x ↦ x ∈ ZFSet.sep P (core F)) := by trace_def h
  exact Read.of_iff h.toDomain h' fun _ _ ↦ ZFSet.mem_sep

omit [TransitiveModel V] in
theorem pair_mem {a b : ZFSet.{u}} : ZFSet.pair a b ∈ core F ↔ a ∈ core F ∧ b ∈ core F := by
  refine ⟨fun h ↦ ?_, fun h ↦ (domain F).pair h.1 h.2⟩
  simpa using (domain F).projections h

theorem binary (hs : Stored V S B) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hp : Definable2 V P) : Binary S B fun x y ↦ x ∈ core F ∧ y ∈ core F ∧ P x y := by
  let R t := ∃ x ∈ V, ∃ y ∈ V, t = ZFSet.pair x y ∧ P x y
  have hR : Definable1 V R := by unfold R; zfdef [hp]
  refine Read.of_iff F.alg.toDomain (Unary.app (formula F hs hR)
    (.pair (.var 0) (.var 1))) fun ρ hρ ↦ ?_
  rw [pair_mem, and_assoc]
  refine and_congr_right fun hx ↦ and_congr_right fun hy ↦ ?_
  constructor
  · rintro ⟨x, -, y, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · exact fun h ↦ ⟨_, trans hs.domain (hρ 0), _, trans hs.domain (hρ 1), rfl, h⟩

theorem ternary (hs : Stored V S B) {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hp : Definable3 V P) :
    Ternary S B fun x y z ↦ x ∈ core F ∧ y ∈ core F ∧ z ∈ core F ∧ P x y z := by
  let R x t := ∃ y ∈ V, ∃ z ∈ V, t = ZFSet.pair y z ∧ P x y z
  have hR : Definable2 V R := by unfold R; zfdef [hp]
  refine Read.of_iff F.alg.toDomain (Binary.app (binary F hs hR)
    (.var 0) (.pair (.var 1) (.var 2))) fun ρ hρ ↦ ?_
  rw [pair_mem, and_assoc]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨y, -, z, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · exact fun h ↦ ⟨_, trans hs.domain (hρ 1), _, trans hs.domain (hρ 2), rfl, h⟩

end Core

end TopologyByExample.Forcing.CaptureSmall
