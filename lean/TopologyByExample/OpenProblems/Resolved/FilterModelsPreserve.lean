/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsPrune
public import TopologyByExample.OpenProblems.Resolved.FilterModelsPic
public import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.FilterMiller.Reaping
import TopologyByExample.Forcing.FiniteNorm.Decide

/-!
# The forcing with big families and promises preserves P-points

A name for a set of numbers is decided below some condition in the same way at all members of a
set in the P-point. This is the combinatorial theorem about pairs with promises, applied to the
tables of the conditions which decide the name.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel Forcing.PPointLimit
  Forcing.ProperIteration Forcing.PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D E U 𝒜 ℬ x : ZFSet.{u}} {p q : Pre} {i : ℕ}

/-- A table holds densely below a pair with a promise at a number. -/
def Densely (V : Set ZFSet.{u}) (D : ZFSet.{u}) (i : ℕ) (p : Pre) (𝒜 : ZFSet.{u}) : Prop :=
  ∀ r, RealP V r → ∀ ℬ ∈ V, ∀ u, Good V r ℬ → Cond r u → Below' r p → 𝒜 ⊆ ℬ →
    ∃ d, RealP V d ∧ ∃ 𝒞 ∈ V, ∃ t, Good V d 𝒞 ∧ Cond d t ∧ Below' d r ∧ ℬ ⊆ 𝒞 ∧
      ZFSet.pair (code' d 𝒞) (en i) ∈ D

/-- Holding densely is a property as in the theorem on decisions. -/
theorem forced_densely (hD : D ∈ V) : Forced V (Densely V D) where
  defn := by
    have h1 {P : (ℕ → ZFSet.{u}) → Pre} {A : (ℕ → ZFSet.{u}) → ZFSet.{u}}
        {n : (ℕ → ZFSet.{u}) → ℕ} (hP : PTerm V P) (hA : DefTerm V A) (hn : Term V n) :
        DefinablePred V fun ρ ↦ ZFSet.pair (code' (P ρ) (A ρ)) (en (n ρ)) ∈ D :=
      .mem' (.pair (defTerm_code' hP hA) (.en hn)) (.const hD)
    unfold Densely
    gdef [app_pre definable_good, h1]
  mono _ _ _ _ _ h hq hle hs r hr ℬ hB u hg hu hrq hsB :=
    h r hr ℬ hB u hg hu (hrq.trans hle) fun _ h ↦ hsB (hs h)
  dense _ _ _ _ h r hr ℬ hB u hg hu hle hs := by
    obtain ⟨d, 𝒞, t, hd, hdt, hdr, hBC, h⟩ := h r ℬ u hg hu hle hs
    obtain ⟨d', hd', 𝒟, hDV, t', h1, h2, h3, h4, h5⟩ :=
      h d hd.real 𝒞 hd.rows.mem t hd hdt (.refl d) fun _ h ↦ h
    exact ⟨d', hd', 𝒟, hDV, t', h1, h2, h3.trans hdr, fun _ h ↦ h4 (hBC h), h5⟩

/-- A table which holds at a condition holds densely below it. -/
theorem Densely.of_table (hD : Table (poset V) D) (hp : Full V p 𝒜)
    (h : ZFSet.pair (code' p 𝒜) (en i) ∈ D) : Densely V D i p 𝒜 :=
  fun r hr ℬ hB u hg hu hle hs ↦ ⟨r, hr, ℬ, hB, u, hg, hu, .refl r, fun _ h ↦ h,
    hD.mono (le_iff.mpr ⟨⟨hg, u, hu⟩, hp, stronger_of_subset hle hs⟩) h⟩

/-- Below each condition some extension decides a member of a P-point homogeneously. -/
theorem poset_decisions (hu : IsPPointIn V U) (h : Decisions (poset V) D E)
    (hx : x ∈ (poset V).P) : ∃ q, (poset V).Le q x ∧ ∃ A ∈ U,
      (∀ i ∈ A, ∀ v, (poset V).Le v q → ∃ w, (poset V).Le w v ∧ ZFSet.pair w i ∈ D) ∨
      (∀ i ∈ A, ∀ v, (poset V).Le v q → ∃ w, (poset V).Le w v ∧ ZFSet.pair w i ∈ E) := by
  obtain ⟨p, 𝒜, rfl, hp⟩ := mem_P.mp hx
  obtain ⟨o, hpo⟩ := id hp.cond
  have ht : Total V (Densely V D) (Densely V E) := fun i p 𝒜 o hp hpo ↦ by
    have hF : Full V p 𝒜 := ⟨hp, o, hpo⟩
    obtain ⟨y, hy, h'⟩ := h.dense (code'_mem_P.mpr hF) (en_mem_omega i)
    obtain ⟨d, 𝒟, rfl, hd, -, hst⟩ := le_code'_iff.mp hy
    have hJ := hd.combine hF hst
    obtain ⟨t, hdt⟩ := id hd.cond
    have hle : (poset V).Le (code' d (𝒟 ∪ 𝒜)) (code' d 𝒟) := le_iff.mpr ⟨hJ, hd,
      stronger_of_subset (.refl d) fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩
    exact ⟨d, _, t, hJ.good, hdt, hst.below, fun _ h ↦ ZFSet.mem_union.mpr (.inr h),
      h'.imp (fun h1 ↦ .of_table h.yes hJ (h.yes.mono hle h1))
        fun h1 ↦ .of_table h.no hJ (h.no.mono hle h1)⟩
  obtain ⟨q, ℬ, t, hq, hqt, hqp, hs, X, hX, h'⟩ := AlmostDisjointness.exists_decided
    (forced_densely h.yes.mem) (forced_densely h.no.mem) ht hu hp.good hpo
  have hF : Full V q ℬ := ⟨hq, t, hqt⟩
  have key {D : ZFSet.{u}} (h : ∀ i ∈ X, Densely V D i q ℬ) : ∀ i ∈ st X, ∀ v,
      (poset V).Le v (code' q ℬ) → ∃ w, (poset V).Le w v ∧ ZFSet.pair w i ∈ D := by
    intro i hi v hv
    obtain ⟨a, ha, rfl⟩ := mem_st.mp hi
    obtain ⟨r, ℰ, rfl, hr, -, hst⟩ := le_code'_iff.mp hv
    have hJ := hr.combine hF hst
    obtain ⟨u, hru⟩ := id hr.cond
    obtain ⟨d, -, 𝒞, -, t, hd, hdt, hdr, hsub, h⟩ := h a ha r hr.good.real _ hJ.good.rows.mem u
      hJ.good hru hst.below fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
    exact ⟨_, le_iff.mpr ⟨⟨hd, t, hdt⟩, hr, stronger_of_subset hdr fun _ h ↦
      hsub (ZFSet.mem_union.mpr (.inl h))⟩, h⟩
  exact ⟨_, le_iff.mpr ⟨hF, hp, stronger_of_subset hqp hs⟩, _, hX, h'.imp key key⟩

/-- **The forcing with big families and promises preserves P-points.** -/
theorem preservesPPoints_poset {N : CTM.{u}} : PreservesPPoints N (poset N.carrier) :=
  fun _ hu _ hH ↦ generates_of_decisions hu (fun _ _ h _ hx ↦ poset_decisions hu h hx) hH

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
