/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Replacement
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Topology of the replacement projection

On a nontrivial connected T₁ base, each nonempty open set contains the
preimage of a nonempty open set. Over a nontrivial connected subset, even
one section is dense. These facts control category, π-weight and cut points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Pilot.Replacement

variable {B : Type*} {F : B → Type*} [TopologicalSpace B] [∀ b, TopologicalSpace (F b)]

/-- Closed points of closed fibres remain closed. -/
instance [T1Space B] [∀ b, T1Space (F b)] : T1Space (Replacement F) := by
  constructor
  rintro ⟨b, t⟩
  have he : IsClosedEmbedding (mk (F := F) b) := ⟨embedding_mk b, by
    rw [range_mk]
    exact isClosed_singleton.preimage continuous_base⟩
  simpa only [image_singleton] using he.isClosedMap _ (isClosed_singleton (x := t))

variable [∀ b, Nonempty (F b)]

/-- Projection is open, including at the replaced points. -/
theorem open_base : IsOpenMap (base (F := F)) := by
  intro U hu
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨V, hv, h, hs⟩ := collar hu hx
  refine ⟨V, ?_, hv, h⟩
  intro b hb
  by_cases e : b = x.base
  · exact ⟨x, hx, e.symm⟩
  · exact ⟨mk b Classical.ofNonempty, hs _ hb e, rfl⟩

variable [T1Space B]

private theorem nearby {S : Set B} (hc : IsPreconnected S) (hn : S.Nontrivial)
    {V : Set B} (hv : IsOpen V) {b : B} (hb : b ∈ S) (h : b ∈ V) :
    ∃ c ∈ S, c ∈ V ∧ c ≠ b := by
  obtain ⟨a, ha, ha'⟩ := hn.exists_ne b
  refine hc V {b}ᶜ hv isOpen_compl_singleton ?_ ⟨b, hb, h⟩ ⟨a, ha, ha'⟩
  intro x _
  by_cases e : x = b
  · exact Or.inl (e.symm ▸ h)
  · exact Or.inr e

/-- Over a nontrivial connected set every section is dense. -/
theorem preconnected_of_image {U : Set (Replacement F)}
    (hc : IsPreconnected (base '' U)) (hn : (base '' U).Nontrivial) :
    IsPreconnected U := by
  have hs (b : B) : ∃ t : F b, b ∈ base '' U → mk b t ∈ U := by
    by_cases h : b ∈ base '' U
    · obtain ⟨⟨c, t⟩, ht, (he : c = b)⟩ := h
      subst c
      exact ⟨t, fun _ ↦ ht⟩
    · exact ⟨Classical.ofNonempty, fun e ↦ (h e).elim⟩
  choose s hs using hs
  refine (hc.image _ (continuous_select s).continuousOn).subset_closure
    (image_subset_iff.mpr fun b hb ↦ hs b hb) ?_
  intro x hx
  rw [mem_closure_iff]
  intro V hv hvx
  obtain ⟨W, hw, h, hw'⟩ := collar hv hvx
  obtain ⟨b, hb, hb', he⟩ := nearby hc hn hw (mem_image_of_mem _ hx) h
  exact ⟨select s b, hw' _ hb' he, mem_image_of_mem _ hb⟩

/-- Replacing all potential cut points by nonsingleton spaces removes every cut. -/
theorem no_cut [PreconnectedSpace B] [Infinite B]
    (h : ∀ b, Subsingleton (F b) → IsPreconnected ({b}ᶜ : Set B)) :
    ¬HasCutPoint (Replacement F) := by
  intro hc
  obtain ⟨⟨b, t⟩, hn⟩ := hc.exists_point
  apply hn
  suffices H : IsPreconnected (base '' ({mk b t}ᶜ : Set (Replacement F))) ∧
      (base '' ({mk b t}ᶜ : Set (Replacement F))).Nontrivial from preconnected_of_image H.1 H.2
  by_cases ht : Subsingleton (F b)
  · have e : base '' ({mk b t}ᶜ : Set (Replacement F)) = {b}ᶜ := by
      ext a
      constructor
      · rintro ⟨⟨c, u⟩, hu, rfl⟩ (e : c = b)
        subst c
        exact hu (congrArg (mk b) (ht.elim u t))
      · exact fun ha ↦ ⟨mk a Classical.ofNonempty, fun e ↦ ha (congrArg base e), rfl⟩
    rw [e]
    exact ⟨h b ht, by simpa only [compl_eq_univ_sdiff] using
      (infinite_univ.sdiff (finite_singleton b)).nontrivial⟩
  · have e : base '' ({mk b t}ᶜ : Set (Replacement F)) = univ := by
      refine eq_univ_of_forall fun a ↦ ?_
      by_cases ha : a = b
      · subst a
        have := not_subsingleton_iff_nontrivial.mp ht
        obtain ⟨u, hu⟩ := exists_ne t
        exact ⟨mk b u, fun e ↦ hu ((embedding_mk b).injective e), rfl⟩
      · exact ⟨mk a Classical.ofNonempty, fun e ↦ ha (congrArg base e), rfl⟩
    rw [e]
    exact ⟨isPreconnected_univ, infinite_univ.nontrivial⟩

variable [PreconnectedSpace B] [Nontrivial B]

omit [∀ b, Nonempty (F b)] in
/-- Full fibres over a nonempty open subset refine any given nonempty open. -/
theorem refine_open {U : Set (Replacement F)} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ V : Set B, IsOpen V ∧ V.Nonempty ∧ base ⁻¹' V ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, hv, h, hs⟩ := collar hu hx
  obtain ⟨b, -, hb, he⟩ := nearby isPreconnected_univ nontrivial_univ hv (mem_univ _) h
  exact ⟨V \ {x.base}, hv.sdiff isClosed_singleton, ⟨b, hb, he⟩, fun z hz ↦ hs z hz.1 hz.2⟩

/-- Baireness is insensitive to the inserted spaces. -/
theorem baire_iff : BaireSpace (Replacement F) ↔ BaireSpace B := by
  constructor
  · intro h
    exact (show IsOpenQuotientMap (base (F := F)) from
      ⟨quotient_base.surjective, continuous_base, open_base⟩).baireSpace
  intro h
  let V (U : Set (Replacement F)) := (base '' Uᶜ)ᶜ
  have hv (U : Set (Replacement F)) (hu : IsOpen U) (hd : Dense U) : Dense (V U) := by
    refine dense_iff_inter_open.mpr fun W hw hne ↦ ?_
    obtain ⟨y, hy, hy'⟩ := hd.inter_open_nonempty _ (hw.preimage continuous_base)
      (hne.preimage (quotient_base (F := F)).surjective)
    obtain ⟨T, -, ⟨b, hb⟩, ht⟩ := refine_open ((hw.preimage continuous_base).inter hu)
      ⟨y, hy, hy'⟩
    exact ⟨b, (ht (show mk b Classical.ofNonempty ∈ base ⁻¹' T from hb)).1,
      fun ⟨x, hx, e⟩ ↦ hx (ht (show x.base ∈ T from e.symm ▸ hb)).2⟩
  refine ⟨fun u ho hd ↦ dense_iff_inter_open.mpr fun W hw hne ↦ ?_⟩
  have hd' := dense_iInter_of_isOpen_nat (f := fun n ↦ V (u n))
    (fun n ↦ (closed_base _ (ho n).isClosed_compl).isOpen_compl)
    (fun n ↦ hv _ (ho n) (hd n))
  obtain ⟨_, ⟨x, hx, rfl⟩, hmem⟩ := hd'.inter_open_nonempty _ (open_base W hw)
    (hne.image base)
  exact ⟨x, hx, mem_iInter.mpr fun i ↦ by_contra fun e ↦ mem_iInter.mp hmem i ⟨x, e, rfl⟩⟩

/-- Countable π-weight is insensitive to the inserted spaces. -/
theorem pi_iff : CountablePiWeight (Replacement F) ↔ CountablePiWeight B := by
  constructor
  · intro h
    exact CountablePiWeight.map (open_base (F := F)) continuous_base quotient_base.surjective
  intro h
  obtain ⟨D, ⟨ho, hr⟩, hd⟩ := h.out
  refine ⟨_, ⟨?_, ?_⟩, hd.image (preimage base)⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨(ho V hv).1.preimage continuous_base, (ho V hv).2.preimage quotient_base.surjective⟩
  intro U hu hn
  obtain ⟨V, hv, hv', hvu⟩ := refine_open hu hn
  obtain ⟨W, hw, hs⟩ := hr V hv hv'
  exact ⟨_, mem_image_of_mem _ hw, (preimage_mono hs).trans hvu⟩

end TopologyByExample.Pilot.Replacement
