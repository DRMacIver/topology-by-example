/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.Induction
public import TopologyByExample.Forcing.Capture.Steps.Cone.Last

/-!
# Preserving both section properties on a positive cone

A generic tuple avoids every fixed old tuple. Thus the support for
the joint test with the last entry fresh over both blocks applies to
each old tuple throughout a member of the generic. For an exclusion
in the extension use a ground countable cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

open CaptureFrame CaptureEvents

variable {M : CTM.{u}} {X m n E A : ZFSet.{u}} {G : Set ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} {C : PositiveCone M.carrier X n}

/-- One countable set supplies ordinary witnesses and supports the small
sections of the test in the extension. -/
theorem last_support (C : PositiveCone M.carrier X n) (hr : X ⊆ omegaFunsIn M.carrier)
    (hc : TraceCCC M.carrier X) (hs : Sections M.carrier X) (hf : FreshSections M.carrier X)
    (hg : IsGeneric C.poset G) (hm : m ∈ ZFSet.omega)
    (ha : A ∈ borel (M.extend _ hg).carrier X (more m)) :
    ∃ D ∈ cntSubsetsIn (M.extend _ hg).carrier X,
      Hits m A D ∧ SupportsLast (M.extend _ hg).carrier X m A D := by
  have hm' := ZFSet.omega_succ hm
  have hx := hg.base_subset C.ground
  have ha' : A ⊆ tuples M.carrier X (more m) := by
    rw [← tuples_ext hg.base_subset C.ground hm']
    exact borel_sub hx (trans omega_mem hm') ha
  obtain ⟨R, h, he⟩ := C.read_borel hc hg hm' ha
  obtain ⟨D, hd, hD⟩ := h.last_sections C.ground hr hs hf hm C.arity
  have hh (t) (ht : t ∈ A) (hne : ∀ i ∈ m, apply t m ≠ apply t i) :=
    ((C.eventually_tuple hg).and ((C.eventually_disjoint hr hg hm' (ha' ht)).and
      ((he t (ha' ht)).mp ht))).mono fun z hz ↦
        hD _ (ha' ht) z hz.1 hz.2.2 (hz.2.1 m (ZFSet.mem_insert _ _)) hne
  refine ⟨_, Replacement.countable_mono hg.base_subset C.ground hd, ?_, ?_⟩
  · intro t ht
    by_cases hrep : ∃ i ∈ m, apply t m = apply t i
    · exact ⟨_, ht, fun _ _ ↦ rfl, .inr hrep⟩
    obtain ⟨u, hu, hs, hdu, huR⟩ := C.constant_last hg hm h (ha' ht) hd
      ((hh t ht fun i hi e ↦ hrep ⟨i, hi, e⟩).mono fun _ h ↦ h.1)
    exact ⟨_, (he u hu).mpr huR, hs, .inl hdu⟩
  intro t ht hn hne B hb
  obtain ⟨hb, hbx, hbc⟩ := (mem_cntSubsetsIn hx).mp hb
  obtain ⟨I, hi, hix, hic, hbi⟩ := cover (C.ccc hc) hg C.ground hb hbx hbc
  obtain ⟨u, hu, hs, hnu, huR⟩ := C.fresh_last hr hs hf hg hm h (ha' ht)
    ((mem_cntSubsetsIn C.ground).mpr ⟨hi, hix, hic⟩) ((hh t ht hne).mono fun _ h ↦ h.2 hn)
  exact ⟨_, (he u hu).mpr huR, hs, fun h ↦ hnu (hbi h)⟩

/-- The ordinary section property persists at every finite arity. -/
theorem sections (C : PositiveCone M.carrier X n) (hr : X ⊆ omegaFunsIn M.carrier)
    (hc : TraceCCC M.carrier X) (hs : Sections M.carrier X) (hf : FreshSections M.carrier X)
    (hg : IsGeneric C.poset G) : Sections (M.extend _ hg).carrier X := by
  intro m hm A ha
  obtain ⟨D, hd, h, -⟩ := C.last_support hr hc hs hf hg hm ha
  obtain ⟨hd, hs, hc⟩ := (mem_cntSubsetsIn (hg.base_subset C.ground)).mp hd
  exact ⟨_, hd, hs, hc, h⟩

/-- Small sections in the extension still have uniform countable support. -/
theorem freshSections (C : PositiveCone M.carrier X n) (hr : X ⊆ omegaFunsIn M.carrier)
    (hc : TraceCCC M.carrier X) (hs : Sections M.carrier X) (hf : FreshSections M.carrier X)
    (hg : IsGeneric C.poset G) : FreshSections (M.extend _ hg).carrier X := by
  intro m hm A ha
  obtain ⟨D, hd, -, h⟩ := C.last_support hr hc hs hf hg hm ha
  obtain ⟨hd, hs, hc⟩ := (mem_cntSubsetsIn (hg.base_subset C.ground)).mp hd
  exact ⟨_, hd, hs, hc, h⟩

end TopologyByExample.Forcing.PositiveCone
