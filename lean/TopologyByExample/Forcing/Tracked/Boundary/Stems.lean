/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.BoundaryTable
public import TopologyByExample.Forcing.HitSystems.StemPosets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Clopens accessible at a stem

A clopen is accessible at a finite stem if every condition with that stem
has an extension putting it in the hit code. A condition with this stem
can rule out any finite set of inaccessible clopens at once. This yields
the finite cover property of the family of accessible clopens.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel SubOstaszewski Hechler

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A : Boundary.{u}} {Q : ForcingPoset V}
  {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
  {F e D p q t b : ZFSet.{u}}

/-- Every condition with stem `t` has a common extension with `q` deciding `b` positively. -/
def Possible (Q : ForcingPoset V) (F e D q t b : ZFSet.{u}) : Prop :=
  ∀ φ ∈ F, ∀ r ∈ Q.P, ZFSet.pair r (ZFSet.pair t φ) ∈ e →
    ∃ s ∈ Q.P, Q.Le s r ∧ Q.Le s q ∧ ZFSet.pair s b ∈ D

/-- The basic clopens accessible at a stem. -/
def kernel (A : Boundary.{u}) (Q : ForcingPoset V) (F e D q t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Possible Q F e D q t) A.T.B

theorem mem_kernel : b ∈ A.kernel Q F e D q t ↔ b ∈ A.T.B ∧ Possible Q F e D q t b :=
  ZFSet.mem_sep

variable (hC : IsStemCopy V L F Q.le Q.P e)

include hC

theorem def_possible (hD : D ∈ V) (hq : q ∈ V) : Definable2 V (Possible Q F e D q) := by
  have hF := hC.F_mem
  have he := hC.e_mem
  have hP := Q.P_mem
  unfold Possible
  zfdef [definable_le Q]

theorem kernel_mem (hT : A.T.Internal V) (hD : D ∈ V) (hq : q ∈ V) (ht : t ∈ V) :
    A.kernel Q F e D q t ∈ V :=
  sep_mem_of_definable (by zfdef [def_possible hC hD hq]) hT.b_mem

/-- Conditions with the same stem admit a common extension with that stem. -/
theorem same_stem {r s φ ψ : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hφ : φ ∈ F) (hψ : ψ ∈ F)
    (hr : r ∈ Q.P) (hs : s ∈ Q.P) (htr : ZFSet.pair r (ZFSet.pair t φ) ∈ e)
    (hts : ZFSet.pair s (ZFSet.pair t ψ) ∈ e) :
    ∃ χ ∈ F, ∃ u ∈ Q.P, ZFSet.pair u (ZFSet.pair t χ) ∈ e ∧ Q.Le u r ∧ Q.Le u s := by
  obtain ⟨χ, hχ, hu⟩ := hC.upper φ hφ ψ hψ
  obtain ⟨u, hq, he⟩ := hC.surj t ht χ hχ
  exact ⟨χ, hχ, u, hq, he, (hC.le_iff u hq r hr t ht t ht χ hχ φ hφ he htr).mpr (hu t ht).1,
    (hC.le_iff u hq s hs t ht t ht χ hχ ψ hψ he hts).mpr (hu t ht).2⟩

private theorem avoid_finite (ht : t ∈ natSeqs.{u}) {S : Set ZFSet.{u}} (hf : S.Finite)
    (h : ∀ b ∈ S, ¬ Possible Q F e D q t b) :
    ∃ φ ∈ F, ∃ r ∈ Q.P, ZFSet.pair r (ZFSet.pair t φ) ∈ e ∧
      ∀ s ∈ Q.P, Q.Le s r → Q.Le s q → ∀ b ∈ S, ZFSet.pair s b ∉ D := by
  induction S, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨-, -, φ, hφ, -⟩ := hC.total _ Q.one_mem_P
    obtain ⟨r, hr, htr⟩ := hC.surj t ht φ hφ
    exact ⟨φ, hφ, r, hr, htr, fun _ _ _ _ _ hb ↦ hb.elim⟩
  | @insert b S _ _ ih =>
    obtain ⟨φ, hφ, r, hr, htr, hh⟩ := ih fun c hc ↦ h c (.inr hc)
    have hn := h b (.inl rfl)
    unfold Possible at hn
    push Not at hn
    obtain ⟨ψ, hψ, s, hs, hts, hm⟩ := hn
    obtain ⟨χ, hχ, u, hu, htu, hur, hus⟩ := same_stem hC ht hφ hψ hr hs htr hts
    refine ⟨χ, hχ, u, hu, htu, fun v hv hvu hvq c hc ↦ ?_⟩
    rcases hc with rfl | hc
    · exact hm v hv (hvu.trans hus) hvq
    · exact hh v hv (hvu.trans hur) hvq c hc

/-- The basic clopens accessible at a stem pass the finite cover test. -/
theorem hit_kernel (hB : A.T.B ∈ V) (ht : t ∈ natSeqs.{u}) (ho : A.Offers Q p D q) :
    A.Hit (A.kernel Q F e D q t) := by
  refine ⟨ZFSet.sep_subset, fun b hb S hf hS hcover ↦ ?_⟩
  by_contra! hn
  obtain ⟨hb, h⟩ := mem_kernel.mp hb
  obtain ⟨φ, hφ, r, hr, he, hh⟩ :=
    avoid_finite (D := D) (q := q) hC ht hf fun c hc h ↦ hn c hc (mem_kernel.mpr ⟨hS hc, h⟩)
  obtain ⟨s, hs, hsr, hsq, hsb⟩ := h φ hφ r hr he
  obtain ⟨u, hu, hus, c, hc, huc⟩ :=
    (ho s hs hsq).1 b hb hsb S (mem_finSubsetsIn_of_finite hB hf hS) (covered_iff.mpr hcover)
  exact hh u hu (hus.trans hsr) (hus.trans hsq) c hc huc

/-- An actual decision remains accessible with its stem. -/
theorem possible_of_decision {φ r : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hφ : φ ∈ F)
    (hr : r ∈ Q.P) (htr : ZFSet.pair r (ZFSet.pair t φ) ∈ e) (hrq : Q.Le r q)
    (hD : IsFamily Q A.T.B D) (hrb : ZFSet.pair r b ∈ D) :
    Possible Q F e D q t b := by
  intro ψ hψ s hs hts
  obtain ⟨-, -, u, hu, -, hur, hus⟩ := same_stem hC ht hφ hψ hr hs htr hts
  exact ⟨u, hu, hus, hur.trans hrq, hD.down hrb hur⟩

end TopologyByExample.Forcing.Tracked.Boundary
