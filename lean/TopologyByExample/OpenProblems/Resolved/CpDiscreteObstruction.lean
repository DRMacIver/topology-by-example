/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.SparseTwin024
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# A closed discrete obstruction to normality of a pointwise function space

For a Tychonoff space of size at most the continuum, the ambient power of the
line is separable and the pointwise function space is dense in it. Jones's
counting argument works with the ambient countable dense set. Two disjoint
open sets in the function space lift to disjoint ambient opens by density.
The trace on the countable set of one of those opens encodes the side of the
separation containing each member of a closed discrete family.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpDiscreteObstruction

variable {X : Type} [TopologicalSpace X]

private theorem dense [T35Space X] : DenseRange (Subtype.val : CpSpace X → X → ℝ) := by
  intro f
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨s, A, ha, hs⟩ := isOpen_pi_iff.mp ho f hu
  obtain ⟨g, hg⟩ := PointwiseFunctionSpace.exists_interpolant s.finite_toSet f
  exact ⟨g.toFun, hs fun i hi ↦ (hg i hi).symm ▸ (ha i hi).2,
    (mem_range_self (⟨g.toFun, g.toContinuousMap.continuous⟩ : CpSpace X))⟩

/-- A continuum-sized closed discrete family contradicts both normality and
countable extent. -/
public theorem obstruction [T35Space X] (hX : #X ≤ 𝔠) (g : (ℕ → Bool) → CpSpace X)
    (hg : Function.Injective g) (hc : ∀ B : Set (ℕ → Bool), IsClosed (g '' B)) :
    ¬ NormalSpace (CpSpace X) ∧ ¬ topExtent (CpSpace X) ≤ ℵ₀ := by
  classical
  have hcard : #(ℕ → Bool) = 𝔠 := by
    simp only [mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0]
  constructor
  · intro hn
    obtain ⟨i⟩ := (le_def _ _).mp (hX.trans_eq hcard.symm)
    have : SeparableSpace (X → ℝ) :=
      Solutions.CompactAbelian.separableSpace_pi_of_injective i i.injective
    obtain ⟨d, hd⟩ := exists_dense_seq (X → ℝ)
    have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
    have sep (B : Set (ℕ → Bool)) : ∃ U V : Set (X → ℝ),
        IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
        (∀ a ∈ B, (g a).val ∈ U) ∧ ∀ a ∉ B, (g a).val ∈ V := by
      have hdis : Disjoint (g '' B) (g '' Bᶜ) := by
        rw [Set.disjoint_left]
        rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
        exact hb (hg he ▸ ha)
      obtain ⟨P, Q, hp, hq, hP, hQ, hd⟩ := normal_separation (hc B) (hc Bᶜ) hdis
      obtain ⟨U, hu, rfl⟩ := hi.isOpen_iff.mp hp
      obtain ⟨V, hv, rfl⟩ := hi.isOpen_iff.mp hq
      refine ⟨U, V, hu, hv, ?_, fun a ha ↦ hP (mem_image_of_mem g ha),
        fun a ha ↦ hQ (mem_image_of_mem g ha)⟩
      rw [Set.disjoint_left]
      intro f hf h'f
      obtain ⟨x, hx, hx'⟩ := dense.exists_mem_open (hu.inter hv) ⟨f, hf, h'f⟩
      exact Set.disjoint_left.mp hd hx hx'
    choose U V hu hv hdis hU hV using sep
    let code (B : Set (ℕ → Bool)) := d ⁻¹' U B
    have sub (B C : Set (ℕ → Bool)) (h : code B = code C) : B ⊆ C := by
      intro a ha
      by_contra hn
      obtain ⟨n, h1, h2⟩ := hd.exists_mem_open ((hu B).inter (hv C))
        ⟨(g a).val, hU B a ha, hV C a hn⟩
      have hmem : n ∈ code C := h ▸ (show n ∈ code B from h1)
      exact Set.disjoint_left.mp (hdis C) hmem h2
    have hcode : Function.Injective code := fun B C he ↦ (sub B C he).antisymm (sub C B he.symm)
    have hle := mk_le_of_injective hcode
    rw [mk_set, mk_set, mk_nat, two_power_aleph0, hcard] at hle
    exact (cantor 𝔠).not_ge hle
  · intro he
    have hcl : IsClosed (range g) := by simpa using hc univ
    have hdi : IsDiscrete (range g) := by
      rw [isDiscrete_iff_forall_mem_exists_isClosed]
      intro S hS
      refine ⟨S, ?_, inter_eq_left.mpr hS⟩
      rw [← image_preimage_eq_of_subset hS]
      exact hc _
    have hb : BddAbove {κ : Cardinal.{0} | ∃ D : Set (CpSpace X),
        IsClosed D ∧ IsDiscrete D ∧ #D = κ} := by
      refine ⟨#(CpSpace X), ?_⟩
      rintro _ ⟨E, _, _, rfl⟩
      exact mk_set_le E
    have hle : #(range g) ≤ ℵ₀ := (le_csSup hb ⟨range g, hcl, hdi, rfl⟩).trans he
    rw [mk_range_eq g hg, hcard] at hle
    exact aleph0_lt_continuum.not_ge hle

/-- Choose a limit parameter on the unmarked coordinates by compactness. Its
own marked coordinate then isolates the only possible member of the image. -/
public theorem closed_images (g : (ℕ → Bool) → CpSpace X) (m : (ℕ → Bool) → X)
    (h : ∀ a b, (g a).val (m b) ≠ 0 ↔ a = b)
    (hc : ∀ x ∉ Set.range m, Continuous (fun a ↦ (g a).val x))
    (hd : ∀ f : CpSpace X, ∀ a, (∀ x ∉ Set.range m, f.val x = (g a).val x) →
      f.val (m a) = (g a).val (m a)) (B : Set (ℕ → Bool)) :
    IsClosed (g '' B) := by
  let D := (range m)ᶜ
  let p (f : CpSpace X) (x : D) := f.val x.val
  have hi : IsEmbedding (Subtype.val : CpSpace X → X → ℝ) := ⟨⟨rfl⟩, Subtype.val_injective⟩
  have : T2Space (CpSpace X) := hi.t2Space
  have hp : Continuous p :=
    continuous_pi fun x ↦ (continuous_apply x.val).comp hi.continuous
  have hg : Continuous (p ∘ g) := continuous_pi fun x ↦ hc x.val x.property
  have hcl : IsClosed (p ⁻¹' range (p ∘ g)) := (isCompact_range hg).isClosed.preimage hp
  refine isClosed_of_closure_subset fun f hf ↦ ?_
  have hmem : f ∈ p ⁻¹' range (p ∘ g) :=
    closure_minimal (show g '' B ⊆ _ from image_subset_iff.mpr
      fun a _ ↦ mem_range_self a) hcl hf
  obtain ⟨a, ha⟩ := hmem
  have hfa : f.val (m a) ≠ 0 := by
    rw [hd f a fun x hx ↦ (congrFun ha ⟨x, hx⟩).symm]
    exact (h a a).mpr rfl
  let U := {z : CpSpace X | z.val (m a) ≠ 0}
  have hu : IsOpen U :=
    isOpen_compl_singleton.preimage ((continuous_apply (m a)).comp hi.continuous)
  obtain ⟨_, hy, b, hb, rfl⟩ := mem_closure_iff.mp hf U hu hfa
  have he := (h b a).mp hy
  subst b
  refine ⟨a, hb, ?_⟩
  by_contra hn
  obtain ⟨_, ⟨hz, hn'⟩, c, _, rfl⟩ := mem_closure_iff.mp hf _
    (hu.sdiff isClosed_singleton) ⟨hfa, Ne.symm hn⟩
  exact hn' (congrArg g ((h c a).mp hz))

end TopologyByExample.OpenProblems.Resolved.CpDiscreteObstruction
