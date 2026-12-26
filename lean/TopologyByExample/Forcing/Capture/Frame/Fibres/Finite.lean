/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Joint
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Fubini

/-!
# Testing positive finite intersections

Apply finitely many substitutions in the first variable of a relation.
The assertion that the resulting requests have positive intersection
in a given Borel set is Borel in all the free parameters. The substituted
tuples may coincide and the list may be empty.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X m n p a f g B : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Composition of Borel substitutions. -/
theorem Substitution.comp (hf : Substitution V X m p f) (hg : Substitution V X p a g)
    (hx : X ∈ V) (hm : m ∈ V) (hp : p ∈ V) (ha : a ∈ V) :
    ∃ u, Substitution V X m a u ∧ ∀ t ∈ tuples V X a, apply u t = apply f (apply g t) := by
  have hv := hf.mem
  have hw := hg.mem
  have hd : Definable2 V fun t y ↦ y = apply f (apply g t) := by zfdef [def_app, app_mem]
  obtain ⟨u, hu, huf, he⟩ := exists_selector_of_definable (tuples_mem _ hx _ ha)
    (tuples_mem _ hx _ hm) hd fun _ ht ↦
      ⟨_, apply_mem_codomain hf.func (apply_mem_codomain hg.func ht), rfl⟩
  refine ⟨_, ⟨hu, huf, ?_⟩, he⟩
  intro i hi j hj k hk
  exact ((hf.read i hi j hj k hk).pull hx hp ha hg.mem hg.func hg.read).of_iff
    fun _ ht ↦ by rw [he _ ht]

namespace BorelPair

/-- A Borel substitution in the first variable preserves joint Borelness. -/
theorem precompose (h : BorelPair V X m n R) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hp : p ∈ ZFSet.omega) (hf : Substitution V X m p f) :
    BorelPair V X p n fun t y ↦ R (apply f t) y := by
  intro a ha g g' hg hg'
  obtain ⟨u, hu, he⟩ := hf.comp hg hx (trans omega_mem hm) (trans omega_mem hp)
    (trans omega_mem ha)
  exact (h a ha u g' hu hg').of_iff fun _ ht ↦ by rw [he _ ht]

variable {ι : Type v} [Finite ι]

/-- A finite conjunction needs no uniform definability assumption. -/
theorem finite (hx : X ∈ V) {T : ι → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ i, BorelPair V X m n (T i)) :
    BorelPair V X m n fun x y ↦ ∀ i, T i x y := by
  classical
  let _ := Fintype.ofFinite ι
  have hh (s : Finset ι) : BorelPair V X m n fun x y ↦ ∀ i ∈ s, T i x y := by
    induction s using Finset.induction_on with
    | empty =>
      intro a ha f g hf hg
      exact (Test.const hx (trans omega_mem ha) True).of_iff fun _ _ ↦ by simp
    | insert i s hi ih =>
      exact ((h i).and ih hx).of_iff fun _ _ _ _ ↦ by simp
  exact (hh Finset.univ).of_iff fun _ _ _ _ ↦ by simp

/-- Read a finite intersection of sections after arbitrary substitutions, with
all the resulting requests restricted to the same Borel set. -/
theorem finite_meet (h : BorelPair V X m n R) (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (hn : n ∈ ZFSet.omega) (hp : p ∈ ZFSet.omega) (hb : B ∈ borel V X n)
    {f : ι → ZFSet.{u}} (hf : ∀ i, Substitution V X m p (f i)) :
    BorelPair V X p n fun t z ↦ z ∈ B ∧ ∀ i, R (apply (f i) t) z :=
  (right hx hn hb).and (finite hx fun i ↦ h.precompose hx hm hp (hf i)) hx

/-- Positive finite intersection is a Borel condition on the parameters. -/
theorem test_positive_meet (h : BorelPair V X m n R) (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    (hs : Sections V X) (hf : FreshSections V X) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hp : p ∈ ZFSet.omega) (hb : B ∈ borel V X n) {f : ι → ZFSet.{u}}
    (hg : ∀ i, Substitution V X m p (f i)) :
    Test V X p fun t ↦ Positive V X n (ZFSet.sep (fun z ↦ ∀ i, R (apply (f i) t) z) B) := by
  have ht := ((h.finite_meet hx hm hn hp hb hg).sections hx hr hs hf hp hn).1
  refine ht.of_iff fun t _ ↦ ?_
  unfold SectionPositive
  refine iff_of_eq (congrArg (Positive V X n) (ZFSet.ext fun z ↦ ?_))
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  exact and_iff_right_of_imp fun h ↦ borel_sub hx (trans omega_mem hn) hb h.1

end BorelPair

end TopologyByExample.Forcing.CaptureFrame
