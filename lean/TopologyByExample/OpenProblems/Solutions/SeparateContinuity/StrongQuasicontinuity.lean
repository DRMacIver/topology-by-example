/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SeparateContinuity.Basic
public import Mathlib.Topology.Bases

/-!
# Strong quasicontinuity of separately continuous maps

Let `f : X → Y → Z` be separately continuous. We say that `f` is *strongly quasicontinuous* (with
respect to the second variable) at `(x, y)` if for every neighbourhood `U` of `x` and every
neighbourhood `O` of `f x y` there are a nonempty open set `U' ⊆ U` and a neighbourhood `V'` of `y`
with `f a b ∈ O` for all `a ∈ U'` and `b ∈ V'`.

A point `y` is a *feebly q-point* if it has a sequence of neighbourhoods `Q n` such that every
sequence of nonempty open sets `S n ⊆ Q n` accumulates at some point. Every point of a space with
open accumulation (in particular of a feebly compact space) is a feebly q-point.

## Main results

* `stronglyQuasicontinuousAt_of_separable`: if `X` is a separable Baire space, `Z` is regular and
  `y` is a feebly q-point of `Y`, then every separately continuous `f : X → Y → Z` is strongly
  quasicontinuous at `(x, y)` for every `x`.
* `stronglyQuasicontinuousAt_of_hasOpenAccumulation`: the same at every point when `Y` has open
  accumulation.

## Implementation notes

We follow the proof of Theorem 3.1 of Reznichenko's paper, except for one step: where the paper
applies Oxtoby's theorem on the Banach–Mazur game, we use a direct Baire category argument. For
each `n` the set of `a ∈ U*` such that `f a b` lies in a fixed open set `B` for some `b` in the
`n`-th neighbourhood `W n` of `y` is open and meets every nonempty open subset of `U*`; the Baire
property then gives a single point `a` that works for every `n` simultaneously.

## References

* E. Reznichenko, *Separately continuous maps into regular spaces and continuity of operations
  in separable semitopological groups*, arXiv:2611.04891v2 (2026), preprint: Theorem 3.1 (read
  directly).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SeparateContinuity

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A map `f : X → Y → Z` is *strongly quasicontinuous* (with respect to the second variable) at
`(x, y)` if for every neighbourhood `U` of `x` and every neighbourhood `O` of `f x y` there are a
nonempty open set `U' ⊆ U` and a neighbourhood `V'` of `y` such that `f a b ∈ O` whenever `a ∈ U'`
and `b ∈ V'`. -/
def StronglyQuasicontinuousAt (f : X → Y → Z) (x : X) (y : Y) : Prop :=
  ∀ U ∈ 𝓝 x, ∀ O ∈ 𝓝 (f x y), ∃ U' : Set X, IsOpen U' ∧ U'.Nonempty ∧ U' ⊆ U ∧
    ∃ V' ∈ 𝓝 y, ∀ a ∈ U', ∀ b ∈ V', f a b ∈ O

/-- A point `y` is a *feebly q-point* if it has a sequence of neighbourhoods `Q n` such that every
sequence of nonempty open sets `S n ⊆ Q n` accumulates at some point. -/
def IsFeeblyQPoint (y : Y) : Prop :=
  ∃ Q : ℕ → Set Y, (∀ n, Q n ∈ 𝓝 y) ∧ ∀ S : ℕ → Set Y, (∀ n, IsOpen (S n)) →
    (∀ n, (S n).Nonempty) → (∀ n, S n ⊆ Q n) → ∃ p, AccumulatesAt S p

/-- In a space with open accumulation every point is a feebly q-point. -/
theorem HasOpenAccumulation.isFeeblyQPoint (h : HasOpenAccumulation Y) (y : Y) :
    IsFeeblyQPoint y :=
  ⟨fun _ => univ, fun _ => univ_mem, fun S hS hne _ => h S hS hne⟩

/-- **Reznichenko, Theorem 3.1.** Let `X` be a separable Baire space and `Z` a regular space. A
separately continuous map `f : X → Y → Z` is strongly quasicontinuous at `(x, y)` whenever `y` is a
feebly q-point of `Y`. -/
theorem stronglyQuasicontinuousAt_of_separable [TopologicalSpace.SeparableSpace X] [BaireSpace X]
    [RegularSpace Z] {f : X → Y → Z} (hfx : ∀ y, Continuous fun x => f x y)
    (hfy : ∀ x, Continuous (f x)) (x : X) {y : Y} (hy : IsFeeblyQPoint y) :
    StronglyQuasicontinuousAt f x y := by
  intro U hU O hO
  by_contra! H
  -- Step 1: open sets `A ∋ f x y` and `B ⊇ Oᶜ` with disjoint closures.
  obtain ⟨A₂, hA₂, hA₂c, hA₂O⟩ := exists_mem_nhds_isClosed_subset hO
  obtain ⟨A₁, hA₁, hA₁c, hA₁A₂⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.2 hA₂)
  set A := interior A₁ with hAdef
  set B := A₂ᶜ with hBdef
  have hAo : IsOpen A := isOpen_interior
  have hzA : f x y ∈ A := mem_interior_iff_mem_nhds.2 hA₁
  have hBo : IsOpen B := hA₂c.isOpen_compl
  have hOB : Oᶜ ⊆ B := compl_subset_compl.2 hA₂O
  have hAB : ∀ z, z ∈ closure A → z ∈ closure B → False := by
    intro z hzA hzB
    have h1 : z ∈ interior A₂ :=
      hA₁A₂ (closure_minimal interior_subset hA₁c hzA)
    rw [hBdef, closure_compl] at hzB
    exact hzB h1
  -- the open set `U*`
  set Us := interior U ∩ (fun u => f u y) ⁻¹' A with hUsdef
  have hUso : IsOpen Us := isOpen_interior.inter (hAo.preimage (hfx y))
  have hxUs : x ∈ Us := ⟨mem_interior_iff_mem_nhds.2 hU, hzA⟩
  have hUsU : Us ⊆ U := inter_subset_left.trans interior_subset
  -- a countable dense subset of `U*`, enumerated
  obtain ⟨s, hsc, hsd⟩ := TopologicalSpace.exists_countable_dense X
  have hUsD : Us ⊆ closure (Us ∩ s) := hsd.open_subset_closure_inter hUso
  have hDne : (Us ∩ s).Nonempty := hsd.inter_open_nonempty Us hUso ⟨x, hxUs⟩
  obtain ⟨d, hd⟩ := (hsc.mono inter_subset_right).exists_eq_range hDne
  have hdUs : ∀ n, d n ∈ Us := fun n => (hd ▸ mem_range_self n : d n ∈ Us ∩ s).1
  -- Step 2: the neighbourhoods `W n` of `y`
  obtain ⟨Q, hQ, hacc⟩ := hy
  set G : ℕ → Set Y := fun n => interior (Q n) ∩ f (d n) ⁻¹' A with hGdef
  have hGo : ∀ n, IsOpen (G n) := fun n => isOpen_interior.inter (hAo.preimage (hfy (d n)))
  have hyG : ∀ n, y ∈ G n := fun n => ⟨mem_interior_iff_mem_nhds.2 (hQ n), (hdUs n).2⟩
  set W : ℕ → Set Y := fun n => ⋂ k ∈ Iic n, G k with hWdef
  have hWo : ∀ n, IsOpen (W n) := fun n => (finite_Iic n).isOpen_biInter fun k _ => hGo k
  have hyW : ∀ n, y ∈ W n := fun n => mem_iInter₂.2 fun k _ => hyG k
  have hWG : ∀ n, W n ⊆ G n := fun n => biInter_subset_of_mem (mem_Iic.2 le_rfl)
  have hWanti : ∀ {n k : ℕ}, n ≤ k → W k ⊆ W n := fun hk =>
    biInter_subset_biInter_left (Iic_subset_Iic.2 hk)
  -- (a): on the "limit set" of the `W n`, every `f u` with `u ∈ U*` takes values in `closure A`
  have ha : ∀ c, (∀ n, c ∈ closure (W n)) → ∀ u ∈ Us, f u c ∈ closure A := by
    intro c hc u hu
    have hdn : ∀ n, f (d n) c ∈ closure A := fun n =>
      map_mem_closure (hfy (d n)) (hc n) fun b hb => (hWG n hb).2
    have hu' : u ∈ closure (range d) := hd ▸ hUsD hu
    have := map_mem_closure (hfx c) hu' (t := closure A) (by
      rintro _ ⟨n, rfl⟩
      exact hdn n)
    rwa [closure_closure] at this
  -- (d): from the failure of strong quasicontinuity
  have hdd : ∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ Us → ∀ n,
      ∃ a ∈ V, ∃ b ∈ W n, f a b ∈ B := by
    intro V hV hVne hVUs n
    obtain ⟨a, ha, b, hb, hab⟩ :=
      H V hV hVne (hVUs.trans hUsU) (W n) ((hWo n).mem_nhds (hyW n))
    exact ⟨a, ha, b, hb, hOB hab⟩
  -- Step 3: a Baire category argument
  set E : ℕ → Set X := fun n => Us ∩ ⋃ b ∈ W n, (fun a => f a b) ⁻¹' B with hEdef
  have hEo : ∀ n, IsOpen (E n ∪ (closure Us)ᶜ) := fun n =>
    (hUso.inter (isOpen_biUnion fun b _ => hBo.preimage (hfx b))).union
      isClosed_closure.isOpen_compl
  have hEd : ∀ n, Dense (E n ∪ (closure Us)ᶜ) := by
    intro n
    rw [dense_iff_inter_open]
    rintro V hV ⟨v, hv⟩
    by_cases hvc : v ∈ closure Us
    · obtain ⟨a, ⟨haV, haUs⟩, b, hb, hab⟩ :=
        hdd (V ∩ Us) (hV.inter hUso) (mem_closure_iff.1 hvc V hV hv) inter_subset_right n
      exact ⟨a, haV, Or.inl ⟨haUs, mem_biUnion hb hab⟩⟩
    · exact ⟨v, hv, Or.inr hvc⟩
  obtain ⟨xh, hxhUs, hxhE⟩ :=
    (dense_iInter_of_isOpen_nat hEo hEd).inter_open_nonempty Us hUso ⟨x, hxUs⟩
  have hseq : ∀ n, ∃ b ∈ W n, f xh b ∈ B := by
    intro n
    rcases mem_iInter.1 hxhE n with h | h
    · obtain ⟨b, hb, hfb⟩ := mem_iUnion₂.1 h.2
      exact ⟨b, hb, hfb⟩
    · exact absurd (subset_closure hxhUs) h
  choose yn hynW hynB using hseq
  -- Step 4: accumulation gives a point where `f xh` lies in both closures
  set S : ℕ → Set Y := fun n => W n ∩ f xh ⁻¹' B with hSdef
  obtain ⟨p, hp⟩ := hacc S (fun n => (hWo n).inter (hBo.preimage (hfy xh)))
    (fun n => ⟨yn n, hynW n, hynB n⟩)
    (fun n => inter_subset_left.trans ((hWG n).trans (inter_subset_left.trans interior_subset)))
  have hpW : ∀ n, p ∈ closure (W n) := fun n =>
    hp.mem_closure (m := n) fun _ hk => inter_subset_left.trans (hWanti hk)
  have hpB : f xh p ∈ closure B :=
    map_mem_closure (hfy xh) (hp.mem_closure (B := S 0) (m := 0) fun k _ b hb =>
      ⟨hWanti (Nat.zero_le k) hb.1, hb.2⟩) fun _ hb => hb.2
  exact hAB _ (ha p hpW xh hxhUs) hpB

/-- If `X` is a separable Baire space, `Y` has open accumulation and `Z` is regular, then every
separately continuous map `f : X → Y → Z` is strongly quasicontinuous at every point. -/
theorem stronglyQuasicontinuousAt_of_hasOpenAccumulation [TopologicalSpace.SeparableSpace X]
    [BaireSpace X] [RegularSpace Z] (hY : HasOpenAccumulation Y) {f : X → Y → Z}
    (hfx : ∀ y, Continuous fun x => f x y) (hfy : ∀ x, Continuous (f x)) (x : X) (y : Y) :
    StronglyQuasicontinuousAt f x y :=
  stronglyQuasicontinuousAt_of_separable hfx hfy x (hY.isFeeblyQPoint y)

end TopologyByExample.SeparateContinuity
