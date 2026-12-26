/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Flatten

/-!
# Positive initial requests

Let a jointly Borel relation restricted to a Borel set of witnesses be
jointly positive. There is a positive Borel set of parameters on which
the corresponding requests have positive finite intersections. Choose
one witness outside the support for all finite conjunctions and discard
parameters sharing any of its entries. The remaining parameters form the
required set. Elsewhere one may request the entire set of witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureVertices CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m n B D : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Avoiding a countable set in all coordinates is Borel. -/
theorem CaptureTraces.test_avoids (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    (hm : m ∈ ZFSet.omega) (hd : D ∈ cntSubsetsIn V X) :
    Test V X m fun t ↦ CaptureVertices.Avoids m t D := by
  have hv := trans (omega_mem (M := V)) hm
  have hd' := ((mem_cntSubsetsIn hx).mp hd).1
  have he : Definable2 V fun i t ↦ apply t i ∉ D := by zfdef [def_app, app_mem]
  exact Test.all hx hv hv (countable_index hm) he fun _ hi ↦ test_avoid hx hr hm hi hd

namespace CaptureFrame.BorelPair

/-- A single support works for arbitrary finite intersections of sections.
No disjointness is assumed among the parameter tuples. -/
theorem finite_support (h : BorelPair V X m n R) (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    (hs : Sections V X) (hf : FreshSections V X) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hb : B ∈ borel V X n) :
    ∃ D ∈ cntSubsetsIn V X, ∀ z ∈ B, Distinct n z → CaptureVertices.Avoids n z D →
      ∀ (k : ℕ) (xs : Fin k → ZFSet.{u}), (∀ i, xs i ∈ tuples V X m) →
        (∀ i, R (xs i) z ∧ CaptureVertices.Avoids m (xs i) (ran z)) →
        Positive V X n (ZFSet.sep (fun w ↦ ∀ i, R (xs i) w) B) := by
  let S x z := x ∈ tuples V X m ∧ z ∈ tuples V X n ∧ R x z
  have hS : BorelPair V X m n S := h.of_iff fun _ hx _ hz ↦
    ⟨fun h ↦ ⟨hx, hz, h⟩, fun h ↦ h.2.2⟩
  obtain ⟨D, hd, hu⟩ :=
    Conjunction.uniform_support hS (h.definable hx hm hn) hx hr hs hf hm hn hb
  refine ⟨_, hd, fun z hz dz az k xs ht hR E hv hsub hc ↦ ?_⟩
  have htz := borel_sub hx (trans omega_mem hn) hb hz
  have hp := Conjunction.positive hx hm hn hu htz hz dz az ht fun i ↦
    ⟨⟨ht i, htz, (hR i).1⟩, (hR i).2⟩
  obtain ⟨w, hw, dw, aw, h⟩ := hp E hv hsub hc
  obtain ⟨hB, h⟩ := ZFSet.mem_sep.mp h
  exact ⟨_, hw, dw, aw, ZFSet.mem_sep.mpr ⟨hB, fun i ↦ (h i).2.2⟩⟩

/-- A jointly positive relation has a positive Borel set of parameters whose
sections have positive finite intersections, with one common witness. -/
theorem initial_requests (h : BorelPair V X m n R) (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    (hs : Sections V X) (hf : FreshSections V X) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hb : B ∈ borel V X n) (hp : JointPositive V X m n fun x z ↦ z ∈ B ∧ R x z) :
    ∃ z ∈ B, ∃ A ∈ borel V X m, Positive V X m A ∧
      (∀ x ∈ tuples V X m, x ∈ A ↔ R x z ∧ CaptureVertices.Avoids m x (ran z)) ∧
      ∀ (k : ℕ) (xs : Fin k → ZFSet.{u}), (∀ i, xs i ∈ A) →
        Positive V X n (ZFSet.sep (fun w ↦ ∀ i, R (xs i) w) B) := by
  obtain ⟨D, hd, hu⟩ := h.finite_support hx hr hs hf hm hn hb
  have h' := (right hx hn hb).and h hx
  have hpz := (h'.swap.jointPositive_iff hx hr hs hf hn hm).mp (hp.swap hx hm hn)
  obtain ⟨hv, hsub, hc⟩ := (mem_cntSubsetsIn hx).mp hd
  obtain ⟨z, hz, dz, az, hs'⟩ := hpz D hv hsub hc
  have hpos := (ZFSet.mem_sep.mp hs').2
  obtain ⟨_, -, -, -, hh⟩ := hpos _ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
  have hB := (ZFSet.mem_sep.mp hh).2.1
  have hD := tuple_exclusions hx hn hz
  have hA := (h.swap.fibre hx hn hm hz).and (test_avoids hx hr hm hD) hx (trans omega_mem hm)
  refine ⟨z, hB, _, hA, ?_, fun _ ht ↦ ZFSet.mem_sep.trans (and_iff_right ht), ?_⟩
  · intro E hv hs hc
    obtain ⟨hv, hs, hc⟩ := (mem_cntSubsetsIn hx).mp
      (union_exclusions hx ((mem_cntSubsetsIn hx).mpr ⟨hv, hs, hc⟩) hD)
    obtain ⟨x, ht, dx, ax, hx'⟩ := hpos _ hv hs hc
    exact ⟨_, ht, dx, ax.mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
      ZFSet.mem_sep.mpr ⟨ht, (ZFSet.mem_sep.mp hx').2.2,
        ax.mono fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩
  intro k xs hxs
  exact hu z hB dz az k xs (fun i ↦ (ZFSet.mem_sep.mp (hxs i)).1)
    (fun i ↦ (ZFSet.mem_sep.mp (hxs i)).2)

/-- Request the whole cone outside the active set. Every finite family of
requests is then positive, with no qualification on its parameters. -/
theorem positive_requests (h : BorelPair V X m n R) (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    (hs : Sections V X) (hf : FreshSections V X) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hb : B ∈ borel V X n) (hp : JointPositive V X m n fun x z ↦ z ∈ B ∧ R x z) :
    ∃ A ∈ borel V X m, Positive V X m A ∧
      BorelPair V X m n (fun x z ↦ z ∈ B ∧ (x ∈ A → R x z)) ∧
      ∀ (k : ℕ) (xs : Fin k → ZFSet.{u}),
        Positive V X n (ZFSet.sep (fun w ↦ ∀ i, xs i ∈ A → R (xs i) w) B) := by
  classical
  obtain ⟨_, -, A, ha, pa, -, hA⟩ := h.initial_requests hx hr hs hf hm hn hb hp
  refine ⟨_, ha, pa, (right hx hn hb).and ?_ hx, ?_⟩
  · intro a ha' f g hf hg
    exact (left hx hm ha _ ha' _ _ hf hg).imp (h _ ha' _ _ hf hg) hx (trans omega_mem ha')
  obtain ⟨x, -, -, -, hx⟩ := pa _ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty
  intro k xs D hv hs hc
  let ys (i : Fin k) := if xs i ∈ A then xs i else x
  have hy (i) : ys i ∈ A := by unfold ys; split <;> assumption
  obtain ⟨w, hw, dw, aw, h⟩ := hA k ys hy D hv hs hc
  obtain ⟨hb, he⟩ := ZFSet.mem_sep.mp h
  exact ⟨_, hw, dw, aw, ZFSet.mem_sep.mpr ⟨hb, fun i hi ↦ by simpa [ys, hi] using he i⟩⟩

end CaptureFrame.BorelPair

end TopologyByExample.Forcing
