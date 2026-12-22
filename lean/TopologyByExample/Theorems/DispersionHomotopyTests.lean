/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionSupport
public import TopologyByExample.Theorems.CompactCircleCriteria
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Compact tests for homotopy groups under countable dispersion

A cube factors through a compact Hausdorff space of dimension at most one.
The injection preserves the boundary condition, so the higher homotopy
groups vanish. Factoring a circle map and a nullhomotopy of its power
simultaneously also rules out torsion in the fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DispersionCompact

variable {X : Type*} [TopologicalSpace X] [UniqueSequentialLimitsSpace X]
  [HasCountableDispersionSet X]

/-- A space with unique sequential limits and a countable dispersion set is aspherical. -/
theorem aspherical : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have trivial (f : GenLoop (Fin n) X x) : GenLoop.Homotopic f GenLoop.const := by
    obtain ⟨K, t, hk, ht, hd, g, i, hi, he⟩ := factor f.val
    have : WeakHausdorffSpace K := ⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩
    have hx : i (g 0) = x :=
      (DFunLike.congr_fun he 0).trans (f.property _ ⟨⟨0, by omega⟩, Or.inl rfl⟩)
    let p : GenLoop (Fin n) K (g 0) := ⟨g, fun y hy ↦
      hi ((DFunLike.congr_fun he y).trans ((f.property y hy).trans hx.symm))⟩
    have h := MonotoneLight.aspherical.out (g 0) n hn
    have hh : GenLoop.Homotopic p GenLoop.const := Quotient.exact (h.elim ⟦p⟧ ⟦GenLoop.const⟧)
    change g.HomotopicRel (ContinuousMap.const _ (g 0)) (Cube.boundary _) at hh
    have hc := hh.comp_continuousMap i
    rw [he, ContinuousMap.comp_const, hx] at hc
    exact hc
  exact ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦
    Quotient.sound ((trivial p).trans (trivial q).symm)⟩

/-- A space with unique sequential limits and a countable dispersion set has
torsion-free fundamental groups. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x a n hn h ↦ ?_⟩
  obtain ⟨f, ⟨g, he, y, ⟨H⟩⟩, hf⟩ :=
    MonotoneLight.loopPower x a n (Nat.pos_of_ne_zero hn) h
  let p : C(Circle ⊕ (I × Circle), X) :=
    ⟨Sum.elim f H, continuous_sum_dom.mpr ⟨f.continuous, H.continuous⟩⟩
  have : FirstCountableTopology (Circle ⊕ (I × Circle)) := firstCountable_sum
  obtain ⟨K, t, hk, ht, hd, q, i, hi, hq⟩ := factor p
  have : WeakHausdorffSpace K := ⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩
  let r : C(Circle, K) := ⟨fun z ↦ q (.inl z), q.continuous.comp continuous_inl⟩
  let s : C(I × Circle, K) := ⟨fun u ↦ q (.inr u), q.continuous.comp continuous_inr⟩
  have hr : i.comp r = f := ContinuousMap.ext fun z ↦ DFunLike.congr_fun hq (.inl z)
  have hs (u : I × Circle) : i (s u) = H u := DFunLike.congr_fun hq (.inr u)
  let d : C(Circle, K) := ⟨fun z ↦ r (z ^ n), by fun_prop⟩
  have hd' : d.Nullhomotopic := by
    refine ⟨s (1, 1), ⟨⟨s, fun z ↦ hi ?_, fun z ↦ hi ?_⟩⟩⟩
    · exact (hs _).trans ((H.apply_zero z).trans
        ((he z).trans (DFunLike.congr_fun hr (z ^ n)).symm))
    · exact (hs _).trans ((H.apply_one z).trans ((H.apply_one 1).symm.trans (hs _).symm))
  apply hf
  rw [← hr]
  exact (MonotoneLight.nullhomotopic_of_power n hn r d (fun _ ↦ rfl) hd').comp_right i

/-- A based loop which meets no injective circle in its range contracts. -/
theorem contract_loop {x : X} (p : Path x x)
    (h : ∀ e : C(Circle, X), range e ⊆ range p → ¬Injective e) :
    p.Homotopic (Path.refl x) := by
  obtain ⟨K, t, hk, ht, hd, g, i, hi, he⟩ := factor p.toContinuousMap
  have hn : NoSimpleClosedCurve (range g) := by
    intro e hf
    refine h (i.comp ((ContinuousMap.subtypeVal (range g)).comp e)) ?_
      (hi.comp (Subtype.val_injective.comp hf))
    rintro _ ⟨z, rfl⟩
    obtain ⟨a, ha⟩ := (e z).property
    exact ⟨a, (DFunLike.congr_fun he a).symm.trans (congrArg i ha)⟩
  have hg (a : I) : i (g a) = p a := DFunLike.congr_fun he a
  let y : range g := ⟨g 0, mem_range_self _⟩
  let q : Path y y :=
    ⟨⟨_, g.continuous.rangeFactorization⟩, rfl, Subtype.ext (hi
      ((hg 1).trans (p.target.trans (p.source.symm.trans (hg 0).symm))))⟩
  have heq := (hn.subsingleton_fundamentalGroup y).elim (.of ⟦q⟧) 1
  exact LocalHomotopy.loop_map q p (i.comp (ContinuousMap.subtypeVal (range g)))
    (p.source.symm.trans (hg 0).symm)
    (Quotient.exact (congrArg CategoryTheory.End.asHom heq)) (fun a ↦ (hg a).symm)

/-- Absence of injective circle maps forces each fundamental group to be finite. -/
theorem finite_of_no_circle (h : NoSimpleClosedCurve X) : FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have : Subsingleton (FundamentalGroup X x) := by
    have h1 (a : FundamentalGroup X x) : a = 1 := by
      obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective a.toPath
      apply CategoryTheory.End.ext
      exact hp.symm.trans (Path.Homotopic.Quotient.eq.mpr (contract_loop p fun e _ ↦ h e))
    exact ⟨fun a b ↦ (h1 a).trans (h1 b).symm⟩
  infer_instance

end TopologyByExample.DispersionCompact
