/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.CompleteBooleanAlgebra
public import Mathlib.Order.Hom.BoundedLattice
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Order.Zorn

/-!
# Simultaneous lower bounds for a Boolean homomorphism

A prescribed lower bound on the image of each element of a Boolean algebra
extends to a homomorphism into a complete Boolean algebra precisely when
the bounds respect vanishing finite meets. We use this form of the Sikorski
extension argument both for ultralimits and to preserve the null-covering
number through centred forcings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation

variable {A B : Type*} [BooleanAlgebra A] [CompleteBooleanAlgebra B]

private structure Candidate (f : A → B) : Prop where
  bot : f ⊥ = ⊥
  top : f ⊤ = ⊤
  mono : Monotone f
  combine : ∀ a b, f a ⊓ f b ≤ f (a ⊓ b)

private theorem Candidate.maximal {f : A → B} (hf : Candidate f) :
    ∃ g, f ≤ g ∧ Maximal Candidate g := by
  refine zorn_le_nonempty₀ {g : A → B | Candidate g} ?_ f hf
  intro c hc hchain y hy
  let g (a : A) := ⨆ i : c, i.val a
  refine ⟨g, ⟨?_, ?_, ?_, ?_⟩, fun z hz a => le_iSup (fun i : c => i.val a) ⟨z, hz⟩⟩
  · exact bot_unique (iSup_le fun i => (hc i.property).bot.le)
  · exact top_unique (le_iSup_of_le (⟨y, hy⟩ : c) (hc hy).top.ge)
  · intro a b hab
    exact iSup_mono fun i => (hc i.property).mono hab
  · intro a b
    dsimp only [g]
    rw [iSup_inf_iSup]
    refine iSup_le fun ⟨i, j⟩ => ?_
    rcases hchain.total i.property j.property with hij | hji
    · exact le_iSup_of_le j ((inf_le_inf_right _ (hij a)).trans ((hc j.property).combine a b))
    · exact le_iSup_of_le i ((inf_le_inf_left _ (hji b)).trans ((hc i.property).combine a b))

private theorem candidate_compl {g : A → B} (hg : Maximal Candidate g) (x : A) :
    g xᶜ = (g x)ᶜ := by
  have c := hg.prop
  let h : A → B := fun y => (g (x ⊔ y) ⊓ (g x)ᶜ) ⊔ g y
  have e : g ≤ h := fun _ => le_sup_right
  have ch : Candidate h := by
    refine ⟨?_, top_unique (c.top.ge.trans (e _)), ?_, ?_⟩
    · dsimp only [h]
      rw [sup_bot_eq, inf_compl_eq_bot, c.bot, sup_bot_eq]
    · exact fun a b hab => sup_le_sup
        (inf_le_inf_right _ (c.mono (sup_le_sup_left hab x))) (c.mono hab)
    · intro a b
      have cab : g (x ⊔ a) ⊓ g (x ⊔ b) ≤ g (x ⊔ (a ⊓ b)) := by
        rw [sup_inf_left]
        exact c.combine _ _
      dsimp only [h]
      rw [inf_sup_right, inf_sup_left, inf_sup_left]
      refine sup_le (sup_le ?_ ?_) (sup_le ?_ (le_sup_of_le_right (c.combine _ _)))
      · exact le_sup_of_le_left (le_inf
          ((inf_le_inf inf_le_left inf_le_left).trans cab) (inf_le_left.trans inf_le_right))
      · exact le_sup_of_le_left (le_inf
          ((inf_le_inf inf_le_left (c.mono le_sup_right)).trans cab)
          (inf_le_left.trans inf_le_right))
      · exact le_sup_of_le_left (le_inf
          ((inf_le_inf (c.mono le_sup_right) inf_le_left).trans cab)
          (inf_le_right.trans inf_le_right))
  refine le_antisymm (le_compl_iff_disjoint_right.mpr (disjoint_iff_inf_le.mpr ?_)) ?_
  · rw [inf_comm]
    exact (c.combine _ _).trans (by rw [inf_compl_eq_bot, c.bot])
  · apply le_trans _ ((hg.le_of_ge ch e) xᶜ)
    dsimp only [h]
    rw [sup_compl_eq_top, c.top, top_inf_eq]
    exact le_sup_left

private theorem Candidate.extend {f : A → B} (hf : Candidate f) :
    ∃ g : BoundedLatticeHom A B, ∀ x, f x ≤ g x := by
  obtain ⟨g, hg, hm⟩ := hf.maximal
  have c := hm.prop
  have hi (a b : A) : g (a ⊓ b) = g a ⊓ g b :=
    le_antisymm (le_inf (c.mono inf_le_left) (c.mono inf_le_right)) (c.combine a b)
  refine ⟨{ toFun := g, map_inf' := hi, map_top' := c.top, map_bot' := c.bot, map_sup' := ?_ }, hg⟩
  intro a b
  apply compl_injective
  rw [← candidate_compl hm, compl_sup, hi, candidate_compl hm, candidate_compl hm, compl_sup]

/-- A directed family of prescriptions extends if no impossible event
is required to hold on a positive value. -/
theorem extend_directed {ι : Type*} (a : ι → A) (b : ι → B)
    (htop : ∃ i, b i = ⊤)
    (hbot : ∀ i, a i = ⊥ → b i = ⊥)
    (hdir : ∀ i j, ∃ k, a k ≤ a i ⊓ a j ∧ b i ⊓ b j ≤ b k) :
    ∃ g : BoundedLatticeHom A B, ∀ i, b i ≤ g (a i) := by
  let f (x : A) := ⨆ i, ⨆ _ : a i ≤ x, b i
  have cf : Candidate f := by
    refine ⟨bot_unique (iSup₂_le fun i hi => (hbot i (bot_unique hi)).le), ?_, ?_, ?_⟩
    · obtain ⟨i, hi⟩ := htop
      exact top_unique (le_iSup₂_of_le i le_top hi.ge)
    · intro x y h
      exact iSup₂_le fun i hi => le_iSup₂_of_le i (hi.trans h) le_rfl
    · intro x y
      dsimp only [f]
      simp only [iSup_inf_eq]
      simp only [inf_iSup_eq]
      refine iSup₂_le fun i hi => iSup₂_le fun j hj => ?_
      obtain ⟨k, hk, hk'⟩ := hdir i j
      exact le_iSup₂_of_le k (hk.trans (inf_le_inf hi hj)) hk'
  obtain ⟨g, hg⟩ := cf.extend
  exact ⟨g, fun i => le_trans (b := f (a i)) (le_iSup₂_of_le i le_rfl le_rfl) (hg (a i))⟩

/-- Extend lower bounds on arbitrary Boolean values by checking only finite meets. -/
theorem extend_finite {ι : Type*} (a : ι → A) (b : ι → B)
    (h : ∀ s : Finset ι, s.inf a = ⊥ → s.inf b = ⊥) :
    ∃ g : BoundedLatticeHom A B, ∀ i, b i ≤ g (a i) := by
  classical
  obtain ⟨g, hg⟩ := extend_directed (fun s : Finset ι => s.inf a) (fun s => s.inf b)
    ⟨∅, Finset.inf_empty⟩ h
    (fun s t => ⟨s ∪ t, (Finset.inf_union (f := a)).le, (Finset.inf_union (f := b)).ge⟩)
  exact ⟨g, fun i => by simpa only [Finset.inf_singleton] using hg {i}⟩

end TopologyByExample.Forcing.Preparation
