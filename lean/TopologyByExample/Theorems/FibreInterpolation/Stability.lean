/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Matching
public import Mathlib.Topology.Sets.VietorisTopology

/-!
# Stability of chains and graph constraints in the Vietoris topology

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace

variable {X : Type*} [MetricSpace X] {n : ℕ} {F : NonemptyCompacts X}
  {L D : Fin n → Set X} {U : Set X} {R : Set (X × X)}

theorem hit_near (ho : IsOpen U) (h : ((F : Set X) ∩ U).Nonempty) :
    ∀ᶠ G : NonemptyCompacts X in 𝓝 F, ((G : Set X) ∩ U).Nonempty :=
  (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen ho).mem_nhds h

theorem inside_near (ho : IsOpen U) (h : (F : Set X) ⊆ U) :
    ∀ᶠ G : NonemptyCompacts X in 𝓝 F, (G : Set X) ⊆ U :=
  (NonemptyCompacts.isOpen_subsets_of_isOpen ho).mem_nhds h

theorem Links.near (h : Links F L) :
    ∀ᶠ G : NonemptyCompacts X in 𝓝 F, Links G L := by
  have hc := inside_near (F := F) (isOpen_iUnion h.opened)
    (fun x hx ↦ mem_iUnion.mpr (h.cover x hx))
  have ht : ∀ᶠ G : NonemptyCompacts X in 𝓝 F, ∀ i j, ∀ x ∈ G,
      x ∈ closure (L i) → x ∈ closure (L j) →
        i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1 := by
    refine eventually_all.mpr fun i ↦ eventually_all.mpr fun j ↦ ?_
    by_cases hij : i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1
    · exact Eventually.of_forall fun _ _ _ _ _ ↦ hij
    have hh : (F : Set X) ⊆ (closure (L i) ∩ closure (L j))ᶜ :=
      fun x hx h' ↦ hij (h.taut x hx i j h'.1 h'.2)
    filter_upwards [inside_near (isClosed_closure.inter isClosed_closure).isOpen_compl hh]
      with G hg x hx hi hj
    exact (hg hx ⟨hi, hj⟩).elim
  filter_upwards [hc, ht, hit_near (isOpen_tip L 0) (h.ends 0 (.inl rfl)),
    hit_near (isOpen_tip L (n - 1)) (h.ends _ (.inr rfl))] with G hG hG' h₀ h₁
  refine ⟨h.opened, fun _ hx ↦ mem_iUnion.mp (hG hx),
    fun x hx i j ↦ hG' i j x hx, fun k hk ↦ ?_⟩
  rcases hk with rfl | rfl
  · exact h₀
  · exact h₁

variable {G : NonemptyCompacts X}

/-- Closed rectangles from the source and target lie in the prescribed relation. -/
def Fits (F G : Set X) (L D : Fin n → Set X) (R : Set (X × X)) : Prop :=
  ∀ i, ∀ x ∈ F, ∀ y ∈ G, x ∈ closure (L i) → y ∈ closure (D i) → (x, y) ∈ R

theorem Fits.near (h : Fits F G L D R) (hr : IsOpen R)
    {α : Type*} {l : Filter α} {P Q : α → NonemptyCompacts X}
    (hP : Tendsto P l (𝓝 F)) (hQ : Tendsto Q l (𝓝 G)) :
    ∀ᶠ i in l, Fits (P i) (Q i) L D R := by
  unfold Fits
  refine eventually_all.mpr fun i ↦ ?_
  let W := (closure (L i) ×ˢ closure (D i))ᶜ ∪ R
  have ho : IsOpen W := (isClosed_closure.prod isClosed_closure).isOpen_compl.union hr
  have hs : ((F : Set X) ×ˢ (G : Set X)) ⊆ W := by
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    by_cases h' : (x, y) ∈ closure (L i) ×ˢ closure (D i)
    · exact Or.inr (h i x hx y hy h'.1 h'.2)
    · exact Or.inl h'
  have ht : Tendsto (fun i ↦ P i ×ˢ Q i) l (𝓝 (F ×ˢ G)) :=
    NonemptyCompacts.continuous_prod.continuousAt.tendsto.comp (hP.prodMk_nhds hQ)
  filter_upwards [ht.eventually (inside_near (F := F ×ˢ G) ho hs)] with k hg x hx y hy hi hj
  exact (hg (show (x, y) ∈ ((P k ×ˢ Q k : NonemptyCompacts (X × X)) : Set (X × X)) from
    ⟨hx, hy⟩)).resolve_left (fun hh ↦ hh ⟨hi, hj⟩)

/-- The relation contains the graph of a homeomorphism between the two parts. -/
def Admits (F G : Set X) (R : Set (X × X)) : Prop :=
  ∃ u : F ≃ₜ G, ∀ x : F, (x.val, (u x).val) ∈ R

theorem Fits.admits {A B : Set X} (h : Fits A B L D R) (hf : Fibre A) (hg : Fibre B)
    (hn : 2 ≤ n) (hL : Links A L) (hD : Links B D) : Admits A B R := by
  obtain ⟨u, hu⟩ := hf.matching hg hn hL hD
  refine ⟨u, fun x ↦ ?_⟩
  obtain ⟨i, hi, hj⟩ := hu x
  exact h i _ x.property _ (u x).property (subset_closure hi) (subset_closure hj)

end TopologyByExample.FibreInterpolation
