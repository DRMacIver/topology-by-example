/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Split

/-!
# Fubini for positive Borel traces

For a jointly Borel relation, the parameters with positive sections form a
Borel set. A single countable support covers all thin sections, in the sense
that any distinct tuple in such a section meets the support or the parameters.
Joint positivity is equivalent to positivity of the set of parameters with
positive sections in either order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureFrame.BorelPair

open TransitiveModel CaptureVertices CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m n : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Borel detection of positive sections, with a uniform support for thin sections. -/
theorem sections (h : BorelPair V X m n R) (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    (hs : Sections V X) (hf : FreshSections V X) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    Test V X m (SectionPositive V X n R) ∧
      ∃ D ∈ cntSubsetsIn V X, ∀ x ∈ tuples V X m, ∀ y ∈ tuples V X n,
        Distinct n y → CaptureVertices.Avoids n y D → CaptureVertices.Avoids n y (ran x) →
        R x y → SectionPositive V X n R x := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨s⟩ := exists_tupleSplit hx k l
  obtain ⟨hb, D, hd, hh⟩ := block_sections hx hr hs hf hm (zfNat_mem_omega (k + l))
    (zfNat_subset_iff.mpr (Nat.le_add_right k l)) (s.borel h)
  refine ⟨hb.of_iff (fun _ ht ↦ s.largeBlock_iff hx ht), D, hd, ?_⟩
  intro x htx y hty dy ay hxy hR
  obtain ⟨t, ht, rfl, rfl⟩ := s.join _ htx _ hty
  exact (s.largeBlock_iff hx htx).mp ((hh t (ZFSet.mem_sep.mpr ⟨ht, hR⟩)
    ((s.fresh_iff hx ht).mpr ⟨dy, ay, hxy⟩)).of_same (s.initial _ ht))

/-- Joint positivity is positivity of the set of parameters having positive sections. -/
theorem jointPositive_iff (h : BorelPair V X m n R) (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    (hs : Sections V X) (hf : FreshSections V X) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    JointPositive V X m n R ↔
      Positive V X m (ZFSet.sep (SectionPositive V X n R) (tuples V X m)) := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨s⟩ := exists_tupleSplit hx k l
  rw [s.jointPositive_iff hx, positive_iff_largeBlock hx hr hs hf hm (zfNat_mem_omega (k + l))
    (zfNat_subset_iff.mpr (Nat.le_add_right k l)) (s.borel h)]
  refine iff_of_eq (congrArg (Positive V X (zfNat k)) (ZFSet.ext fun x ↦ ?_))
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  exact and_congr_right fun ht ↦ s.largeBlock_iff hx ht

/-- The two orders of taking positive sections agree. -/
theorem fubini (h : BorelPair V X m n R) (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    (hs : Sections V X) (hf : FreshSections V X) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    Positive V X m (ZFSet.sep (SectionPositive V X n R) (tuples V X m)) ↔
      Positive V X n (ZFSet.sep (SectionPositive V X m fun y x ↦ R x y) (tuples V X n)) := by
  rw [← h.jointPositive_iff hx hr hs hf hm hn, ← h.swap.jointPositive_iff hx hr hs hf hn hm]
  exact ⟨fun h ↦ h.swap hx hm hn, fun h ↦ h.swap hx hn hm⟩

end TopologyByExample.Forcing.CaptureFrame.BorelPair
