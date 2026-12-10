/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Solutions.GenericPoints.Basic

/-!
# Basic facts about `d`-reflections

Let `μ : X → R` be a `d`-reflection: `R` is a `d`-space (monotone convergence space) and every
continuous map from `X` into a `d`-space factors uniquely through `μ`. Since the Sierpiński space
`Prop` is a `d`-space (`isMonotoneConvergenceSpace_prop`), the open sets of `R` correspond exactly
to those of `X` under `μ⁻¹` (`exists_open_preimage_eq`, `eq_of_preimage_eq`). Hence for `r : R`
the set `μ⁻¹ (closure {r})` meets `μ⁻¹ W` (with `W` open) exactly when `r ∈ W`
(`inter_preimage_nonempty_iff`); it is nonempty, and its image under a continuous map `h` into a
`d`-space has the generic point `h̄ r`, where `h̄` is the extension of `h`
(`hasImageProp_preimage_closure`). Moreover `μ` reflects the specialization order
(`mem_closure_of_map_mem_closure`), and products of `d`-spaces are `d`-spaces
(`isMonotoneConvergenceSpace_pi`).

These facts are used in `TopologyByExample.OpenProblems.Solutions.TbeOp2270` to show that a product
of `d`-reflections is a `d`-reflection, answering Xu and Zhao, *Some open problems on well-filtered
spaces and sober spaces*, arXiv:2005.00539, Question 7.16 (read directly). X. Xu, *K-reflections of
product spaces*, Topology Appl. 289 (2021) 107571, reportedly treats this question; it was not
read. The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2270

open Set Function Topology TopologyByExample.OpenProblems
  TopologyByExample.OpenProblems.SpmAndArxivSurveys
  TopologyByExample.OpenProblems.Solutions.GenericPoints

/-- The class of `d`-spaces (monotone convergence spaces). -/
abbrev dClass : ∀ Y : Type, TopologicalSpace Y → Prop :=
  fun Y t => @IsMonotoneConvergenceSpace Y t

/-- In the Sierpiński space `Prop`, the specialization order is implication. -/
theorem mem_closure_singleton_prop {p q : Prop} : p ∈ closure ({q} : Set Prop) ↔ (p → q) := by
  have key : ¬(pure True : Filter Prop) = ⊤ := fun h => by
    have h' := h ▸ (Filter.mem_pure.2 rfl : ({True} : Set Prop) ∈ (pure True : Filter Prop))
    rw [Filter.mem_top] at h'
    exact cast (mem_singleton_iff.1 (h' ▸ mem_univ False : False ∈ ({True} : Set Prop))).symm
      trivial
  rw [← specializes_iff_mem_closure, specializes_iff_nhds]
  by_cases hp : p <;> by_cases hq : q <;> simp [hp, hq, key]

/-- The Sierpiński space `Prop` is a `d`-space. -/
theorem isMonotoneConvergenceSpace_prop : IsMonotoneConvergenceSpace Prop := by
  refine ⟨inferInstance, fun D hD _ => ⟨∃ p ∈ D, p, ?_, ?_, ?_⟩⟩
  · exact fun x hx => mem_closure_singleton_prop.2 fun h => ⟨x, hx, h⟩
  · exact fun u hu => mem_closure_singleton_prop.2 fun ⟨x, hx, h⟩ =>
      mem_closure_singleton_prop.1 (hu x hx) h
  · intro U _ hs
    by_cases h : ∃ p ∈ D, p
    · obtain ⟨p, hp, hpp⟩ := h
      refine ⟨p, hp, ?_⟩
      have : p = (∃ p ∈ D, p) := propext ⟨fun hpp' => ⟨p, hp, hpp'⟩, fun _ => hpp⟩
      rwa [this]
    · obtain ⟨p, hp⟩ := hD
      refine ⟨p, hp, ?_⟩
      have : p = (∃ p ∈ D, p) :=
        propext ⟨fun hpp => (h ⟨p, hp, hpp⟩).elim, fun hh => (h hh).elim⟩
      rwa [this]

/-- Specialization in a product is coordinatewise. -/
theorem mem_closure_singleton_pi_iff {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    {x z : ∀ i, Y i} :
    x ∈ closure ({z} : Set (∀ i, Y i)) ↔ ∀ i, x i ∈ closure ({z i} : Set (Y i)) := by
  simp only [← specializes_iff_mem_closure, specializes_pi]

/-- A nonempty directed set contains an upper bound of any finitely many of its elements. -/
theorem exists_ub_finset {Y κ : Type*} [TopologicalSpace Y] {D : Set Y} (hDne : D.Nonempty)
    (hD : ∀ x ∈ D, ∀ y ∈ D, ∃ z ∈ D, x ∈ closure ({z} : Set Y) ∧ y ∈ closure ({z} : Set Y))
    (I : Finset κ) (e : κ → Y) (he : ∀ k ∈ I, e k ∈ D) :
    ∃ d ∈ D, ∀ k ∈ I, e k ∈ closure ({d} : Set Y) := by
  classical
  induction I using Finset.induction_on with
  | empty =>
    obtain ⟨d, hd⟩ := hDne
    exact ⟨d, hd, by simp⟩
  | insert j I _ ih =>
    obtain ⟨d, hd, hdI⟩ := ih fun k hk => he k (Finset.mem_insert_of_mem hk)
    obtain ⟨d', hd', h₁, h₂⟩ := hD (e j) (he j (Finset.mem_insert_self _ _)) d hd
    refine ⟨d', hd', fun k hk => ?_⟩
    rcases Finset.mem_insert.1 hk with rfl | hk
    · exact h₁
    · exact mem_closure_singleton_trans (hdI k hk) h₂

/-- A product of `d`-spaces is a `d`-space. -/
theorem isMonotoneConvergenceSpace_pi {ι : Type} {Y : ι → Type} [∀ i, TopologicalSpace (Y i)]
    (h : ∀ i, IsMonotoneConvergenceSpace (Y i)) : IsMonotoneConvergenceSpace (∀ i, Y i) := by
  have : ∀ i, T0Space (Y i) := fun i => (h i).1
  refine ⟨inferInstance, fun D hDne hD => ?_⟩
  have hDi : ∀ i, ∃ s : Y i, (∀ x ∈ eval i '' D, x ∈ closure {s}) ∧
      (∀ u, (∀ x ∈ eval i '' D, x ∈ closure {u}) → s ∈ closure {u}) ∧
      ∀ U, IsOpen U → s ∈ U → (eval i '' D ∩ U).Nonempty := fun i =>
    (h i).2 _ (hDne.image _) (by
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      obtain ⟨z, hz, hxz, hyz⟩ := hD x hx y hy
      exact ⟨z i, mem_image_of_mem _ hz, mem_closure_singleton_pi_iff.1 hxz i,
        mem_closure_singleton_pi_iff.1 hyz i⟩)
  choose s hub hlub hconv using hDi
  refine ⟨s, fun x hx => mem_closure_singleton_pi_iff.2 fun i => hub i _ (mem_image_of_mem _ hx),
    fun u hu => mem_closure_singleton_pi_iff.2 fun i => hlub i (u i) ?_, fun U hU hsU => ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact mem_closure_singleton_pi_iff.1 (hu x hx) i
  · obtain ⟨I, O, hO, hIO⟩ := isOpen_pi_iff.1 hU s hsU
    have hex : ∀ i ∈ I, ∃ d ∈ D, d i ∈ O i := fun i hi => by
      obtain ⟨_, ⟨d, hd, rfl⟩, hdO⟩ := hconv i (O i) (hO i hi).1 (hO i hi).2
      exact ⟨d, hd, hdO⟩
    have : Nonempty (∀ i, Y i) := ⟨s⟩
    choose! e heD heO using hex
    obtain ⟨d, hd, hed⟩ := exists_ub_finset hDne hD I e heD
    refine ⟨d, hd, hIO fun i hi => ?_⟩
    have hi' := Finset.mem_coe.1 hi
    exact mem_closure_singleton_iff.1 (mem_closure_singleton_pi_iff.1 (hed i hi') i) (O i)
      (hO i hi').1 (heO i hi')

/-- A point of a product lying in finitely many prescribed sets `U i ∩ A i` and in all `A i`. -/
theorem exists_mem_pi_inter {ι : Type*} {Y : ι → Type*} {A U : ∀ i, Set (Y i)}
    (hne : ∀ i, (A i).Nonempty) (I : Finset ι) (hI : ∀ i ∈ I, (A i ∩ U i).Nonempty) :
    ∃ y, y ∈ pi univ A ∧ y ∈ (I : Set ι).pi U := by
  classical
  have : ∀ i, ∃ y ∈ A i, i ∈ I → y ∈ U i := fun i => by
    by_cases hi : i ∈ I
    · obtain ⟨y, hy, hyU⟩ := hI i hi
      exact ⟨y, hy, fun _ => hyU⟩
    · obtain ⟨y, hy⟩ := hne i
      exact ⟨y, hy, fun h => absurd h hi⟩
  choose y hy hyU using this
  exact ⟨y, fun i _ => hy i, fun i hi => hyU i hi⟩

section Reflection

variable {X R : Type} [TopologicalSpace X] [TopologicalSpace R] {μ : X → R}

/-- Every open set of `X` is the preimage of an open set of its `d`-reflection. -/
theorem exists_open_preimage_eq (hμ : IsReflectionIn dClass X R μ) {U : Set X} (hU : IsOpen U) :
    ∃ W : Set R, IsOpen W ∧ μ ⁻¹' W = U := by
  obtain ⟨g, ⟨hg, hgμ⟩, -⟩ :=
    hμ.2.2 Prop isMonotoneConvergenceSpace_prop (· ∈ U) (isOpen_iff_continuous_mem.1 hU)
  exact ⟨{r | g r}, continuous_Prop.1 hg, ext fun x => Iff.of_eq (congrFun hgμ x)⟩

/-- Open sets of a `d`-reflection with the same preimage are equal. -/
theorem eq_of_preimage_eq (hμ : IsReflectionIn dClass X R μ) {W W' : Set R} (hW : IsOpen W)
    (hW' : IsOpen W') (h : μ ⁻¹' W = μ ⁻¹' W') : W = W' := by
  obtain ⟨g, -, hu⟩ := hμ.2.2 Prop isMonotoneConvergenceSpace_prop (fun x => μ x ∈ W)
    ((isOpen_iff_continuous_mem.1 hW).comp hμ.2.1)
  have h₁ := hu (· ∈ W) ⟨isOpen_iff_continuous_mem.1 hW, rfl⟩
  have h₂ := hu (· ∈ W') ⟨isOpen_iff_continuous_mem.1 hW', funext fun x => by
    change (x ∈ μ ⁻¹' W') = (x ∈ μ ⁻¹' W)
    rw [h]⟩
  exact ext fun r => Iff.of_eq (congrFun (h₁.trans h₂.symm) r)

/-- Taking preimages under a `d`-reflection reflects inclusion of open sets. -/
theorem subset_of_preimage_subset (hμ : IsReflectionIn dClass X R μ) {W W' : Set R}
    (hW : IsOpen W) (hW' : IsOpen W') (h : μ ⁻¹' W ⊆ μ ⁻¹' W') : W ⊆ W' :=
  union_eq_right.1 (eq_of_preimage_eq hμ (hW.union hW') hW'
    (by rw [preimage_union, union_eq_right.2 h]))

/-- The set `μ⁻¹ (closure {r})` meets `μ⁻¹ W`, for `W` open, exactly when `r ∈ W`. -/
theorem inter_preimage_nonempty_iff (hμ : IsReflectionIn dClass X R μ) {W : Set R}
    (hW : IsOpen W) (r : R) : (μ ⁻¹' closure {r} ∩ μ ⁻¹' W).Nonempty ↔ r ∈ W := by
  constructor
  · rintro ⟨x, hx, hxW⟩
    exact mem_closure_singleton_iff.1 hx W hW hxW
  · intro hr
    by_contra hne
    have hsub : W ⊆ (closure {r})ᶜ := subset_of_preimage_subset hμ hW
      isClosed_closure.isOpen_compl fun x hxW hx => hne ⟨x, hx, hxW⟩
    exact hsub hr (subset_closure rfl)

/-- The set `μ⁻¹ (closure {r})` is nonempty. -/
theorem preimage_closure_nonempty (hμ : IsReflectionIn dClass X R μ) (r : R) :
    (μ ⁻¹' closure {r}).Nonempty :=
  ((inter_preimage_nonempty_iff hμ isOpen_univ r).2 (mem_univ r)).mono inter_subset_left

/-- The set `μ⁻¹ (closure {r})` has the image property for `d`-spaces. -/
theorem hasImageProp_preimage_closure (hμ : IsReflectionIn dClass X R μ) (r : R) :
    HasImageProp dClass (μ ⁻¹' closure {r}) := by
  intro Z _ hZ h hh
  obtain ⟨hbar, ⟨hc, hcomp⟩, -⟩ := hμ.2.2 Z hZ h hh
  refine ⟨hbar r, fun V hV => ?_⟩
  have hpre : μ ⁻¹' (hbar ⁻¹' V) = h ⁻¹' V := by rw [← preimage_comp, hcomp]
  change r ∈ hbar ⁻¹' V ↔ _
  rw [← inter_preimage_nonempty_iff hμ (hV.preimage hc), hpre, image_inter_nonempty_iff]

/-- A `d`-reflection reflects the specialization order. -/
theorem mem_closure_of_map_mem_closure (hμ : IsReflectionIn dClass X R μ) {x y : X}
    (h : μ y ∈ closure ({μ x} : Set R)) : y ∈ closure ({x} : Set X) := by
  refine mem_closure_singleton_iff.2 fun U hU hyU => ?_
  obtain ⟨W, hW, rfl⟩ := exists_open_preimage_eq hμ hU
  exact mem_closure_singleton_iff.1 h W hW hyU

end Reflection

end TopologyByExample.OpenProblems.Solutions.TbeOp2270
