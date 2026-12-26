/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.SameReals
public import TopologyByExample.Forcing.Internal.HTheta

/-!
# Extensions with no new short sequences

For every ground set, sequences of its elements with length below κ are
already in the ground. Consequently so are small subsets of any ground
set, with their size bounds. Cardinality and regularity through κ are
preserved. This generalises the small-set argument for ω₁-sequences in
the power collapse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet

/-- An extension adding no sequences of ground elements indexed below κ. -/
structure ShortSequences (M N : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop where
  /-- The cutoff belongs to the ground. -/
  bound : κ ∈ M
  /-- The extension contains the ground. -/
  subset : M ⊆ N
  /-- The graph of each such sequence already belongs to the ground. -/
  mem : ∀ {δ Z f}, δ ∈ κ → Z ∈ M → f ∈ N → IsFunc δ Z f → f ∈ M

namespace ShortSequences

variable {M N W : Set ZFSet.{u}} {κ μ δ A B : ZFSet.{u}}

theorem trans (h : ShortSequences M N κ) (k : ShortSequences N W κ) :
    ShortSequences M W κ :=
  ⟨h.bound, h.subset.trans k.subset, fun hd hz hf he =>
    h.mem hd hz (k.mem hd (h.subset hz) hf he) he⟩

theorem lower (h : ShortSequences M N κ) (hm : μ ∈ M) (hle : μ ⊆ κ) :
    ShortSequences M N μ :=
  ⟨hm, h.subset, fun hd => h.mem (hle hd)⟩

theorem up (h : ShortSequences M N κ) (hi : HasInjectionIn M A B) : HasInjectionIn N A B := by
  obtain ⟨f, hf, he⟩ := hi
  exact ⟨f, h.subset hf, he⟩

variable [TransitiveModel M] [TransitiveModel N]

/-- Enumerate a nonempty subset by the short ordinal, then use the old
enumeration to recover both the set and the bound on its size. -/
theorem small (h : ShortSequences M N κ) (hd : δ ∈ κ) (ha : A ∈ N)
    (hb : B ∈ M) (hs : A ⊆ B) (hi : HasInjectionIn N A δ) :
    A ∈ M ∧ HasInjectionIn M A δ := by
  have hδ := TransitiveModel.trans h.bound hd
  rcases eq_empty_or_nonempty A with rfl | ⟨a, ha'⟩
  · exact ⟨TransitiveModel.empty_mem _,
      hasInjectionIn_of_subset (TransitiveModel.empty_mem _) (empty_subset _)⟩
  obtain ⟨f, hf, hu, he⟩ := hasSurjectionIn_of_hasInjectionIn ha (h.subset hδ) ha' hi
  have hm : f ∈ M := by
    refine h.mem hd hb hf ⟨fun _ hz => ?_, hu.2⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := mem_prod.mp (hu.1 hz)
    exact pair_mem_prod.mpr ⟨hx, hs hy⟩
  have heq : A = ran f := by
    ext y
    constructor
    · intro hy
      obtain ⟨x, _, hx⟩ := he y hy
      exact mem_ran.mpr ⟨x, hx⟩
    · intro hy
      obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact (pair_mem_prod.mp (hu.1 hx)).2
  have haM : A ∈ M := heq.symm ▸ ran_mem hm
  exact ⟨haM, hasInjectionIn_of_hasSurjectionIn haM hδ ⟨f, hm, hu, he⟩⟩

theorem injection_iff (h : ShortSequences M N κ) (ha : A ∈ M) (hd : δ ∈ κ) :
    HasInjectionIn N A δ ↔ HasInjectionIn M A δ :=
  ⟨fun hi => (h.small hd (h.subset ha) ha (fun _ hx => hx) hi).2, h.up⟩

theorem cardinal (h : ShortSequences M N κ) (ha : A ∈ M) (hs : A ⊆ κ)
    (hc : IsCardinalIn M A) : IsCardinalIn N A :=
  ⟨hc.1, fun _ hδ hi => hc.2 _ hδ ((h.injection_iff ha (hs hδ)).mp hi)⟩

theorem regular (h : ShortSequences M N κ) (ha : A ∈ M) (hs : A ⊆ κ)
    (hr : IsRegularCardinalIn M A) : IsRegularCardinalIn N A :=
  ⟨h.cardinal ha hs hr.1, hr.2.1, fun δ hd f hf he => hr.2.2 δ hd f (h.mem (hs hd) ha hf he) he⟩

theorem successor (h : ShortSequences M N κ) (hd : δ ∈ κ) :
    cardSuccIn N δ = cardSuccIn M δ := by
  have hm := TransitiveModel.trans h.bound hd
  exact (eq_cardSuccIn_of_char (h.subset hm) (isOrdinal_cardSuccIn hm)
    (fun hi => not_hasInjectionIn_cardSuccIn hm ((h.injection_iff (cardSuccIn_mem hm) hd).mp hi))
    fun _ ha => h.up (hasInjectionIn_of_mem_cardSuccIn hm ha)).symm

theorem aleph1 (h : ShortSequences M N κ) (hw : omega ∈ κ) :
    aleph1In N = aleph1In M :=
  h.successor hw

theorem reals (h : ShortSequences M N κ) (hw : omega ∈ κ) : SameReals M N :=
  ⟨h.subset, fun _ hf => h.mem hw TransitiveModel.omega_mem
    (mem_omegaFunsIn.mp hf).1 (mem_omegaFunsIn.mp hf).2⟩

end ShortSequences

end TopologyByExample.Forcing.Reflection
