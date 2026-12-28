/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.RegularOpen
public import Mathlib.Order.Hom.CompleteLattice
public import Mathlib.Order.Hom.BoundedLattice

/-!
# Extending a presentation to the Boolean completion

A map of conditions into a complete Boolean algebra that preserves the order
and incompatibility and admits reductions determines a unique complete embedding.
Density gives an isomorphism. We also use this for embeddings that are not dense.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v

namespace RO

variable {P : Type u} [Preorder P] {B : Type v} [CompleteBooleanAlgebra B]

/-- Conditions represented by positive Boolean values. A reduction of a nonzero
value is a condition all of whose extensions remain compatible with that value. -/
structure IsPresentation (e : P → B) : Prop where
  positive : ∀ p, e p ≠ ⊥
  mono : Monotone e
  compatible : ∀ p q, e p ⊓ e q ≠ ⊥ → ∃ r, r ≤ p ∧ r ≤ q
  reduction : ∀ b : B, b ≠ ⊥ → ∃ p, ∀ q ≤ p, e q ⊓ b ≠ ⊥

/-- Join of all the values of conditions in a given regular open. -/
def extend (e : P → B) (a : RO P) : B := ⨆ p ∈ a, e p

variable {e : P → B} {a b : RO P} {p : P}

theorem le_extend (hp : p ∈ a) : e p ≤ extend e a :=
  le_iSup₂_of_le p hp le_rfl

theorem extend_mono (e : P → B) : Monotone (extend e) :=
  fun _ _ h => iSup_le fun _ => iSup_le fun hp => le_extend (le_iff.mp h hp)

theorem IsPresentation.disjoint (he : IsPresentation e) (h : Disjoint a b) :
    Disjoint (extend e a) (extend e b) := by
  simp only [extend, iSup_disjoint_iff, disjoint_iSup_iff]
  intro q hq p hp
  rw [disjoint_iff]
  by_contra hne
  obtain ⟨r, hrp, hrq⟩ := he.compatible p q hne
  exact mem_compl.mp (le_iff.mp h.le_compl_right hp) r hrp (mem_of_le hrq hq)

/-- A reduction lets us descend from an arbitrary positive Boolean value
to a question about density in the original preorder. -/
theorem IsPresentation.le_of_dense (he : IsPresentation e) {y : B}
    (h : ∀ q ≤ p, ∃ r ≤ q, e r ≤ y) : e p ≤ y := by
  by_contra hn
  have hne : e p ⊓ yᶜ ≠ ⊥ := fun heq =>
    hn (disjoint_compl_right_iff.mp (disjoint_iff.mpr heq))
  obtain ⟨q, hq⟩ := he.reduction _ hne
  have hpq : e q ⊓ e p ≠ ⊥ := by
    intro hbot
    exact hq q le_rfl (bot_unique (le_trans (inf_le_inf_left _ inf_le_left) hbot.le))
  obtain ⟨r, hrq, hrp⟩ := he.compatible q p hpq
  obtain ⟨s, hsr, hs⟩ := h r hrp
  exact hq s (hsr.trans hrq)
    (disjoint_iff.mp (disjoint_compl_right.mono hs inf_le_right))

theorem IsPresentation.extend_principal (he : IsPresentation e) (p : P) :
    extend e (principal p) = e p := by
  refine le_antisymm ?_ (le_extend (mem_principal _))
  refine iSup_le fun _ => iSup_le fun hq => he.le_of_dense fun r hr => ?_
  obtain ⟨s, hsr, hsp⟩ := mem_principal_iff.mp hq r hr
  exact ⟨s, hsr, he.mono hsp⟩

namespace IsPresentation

variable (he : IsPresentation e)

include he in
theorem extend_top : extend e ⊤ = ⊤ := by
  by_contra h
  obtain ⟨p, hp⟩ := he.reduction (extend e ⊤)ᶜ (mt compl_eq_bot.mp h)
  exact hp p le_rfl (disjoint_iff.mp (disjoint_compl_right_iff.mpr (le_extend (mem_top _))))

include he in
theorem extend_sSup (s : Set (RO P)) : extend e (sSup s) = sSup (extend e '' s) := by
  refine le_antisymm ?_ (sSup_le fun _ ⟨_, ha, heq⟩ =>
    heq ▸ extend_mono e (le_sSup ha))
  refine iSup_le fun _ => iSup_le fun hp => he.le_of_dense fun q hq => ?_
  obtain ⟨r, hr, a, ha, hra⟩ := mem_sSup.mp hp q hq
  exact ⟨r, hr, (le_extend hra).trans (le_sSup (Set.mem_image_of_mem _ ha))⟩

include he in
theorem extend_compl (a : RO P) : extend e aᶜ = (extend e a)ᶜ := by
  refine (compl_unique (disjoint_iff.mp (he.disjoint disjoint_compl_right)) ?_).symm
  have h := he.extend_sSup {a, aᶜ}
  rw [Set.image_insert_eq, Set.image_singleton, sSup_pair, sup_compl_eq_top, he.extend_top,
    sSup_pair] at h
  exact h.symm

/-- The induced complete embedding. -/
def hom : CompleteLatticeHom (RO P) B where
  toFun := extend e
  map_sSup' := he.extend_sSup
  map_sInf' s := by
    apply compl_injective
    rw [← he.extend_compl, compl_sInf', compl_sInf', he.extend_sSup,
      Set.image_image, Set.image_image]
    simp only [he.extend_compl]

theorem hom_apply (a : RO P) : he.hom a = extend e a := rfl

@[simp]
theorem hom_principal (p : P) : he.hom (principal p) = e p := he.extend_principal p

theorem hom_le_iff : he.hom a ≤ he.hom b ↔ a ≤ b := by
  refine ⟨fun h => disjoint_compl_right_iff.mp (disjoint_iff.mpr ?_), fun h => extend_mono e h⟩
  by_contra hne
  obtain ⟨p, hp⟩ := ne_bot_iff.mp hne
  have hz := he.disjoint (a := b) disjoint_compl_right
  exact he.positive p ((hz.mono ((le_extend (mem_inf.mp hp).1).trans h)
    (le_extend (mem_inf.mp hp).2)).eq_bot_of_le le_rfl)

theorem hom_injective : Function.Injective he.hom :=
  fun _ _ h => le_antisymm (he.hom_le_iff.mp h.le) (he.hom_le_iff.mp h.ge)

/-- If every positive value has a condition below it, the embedding is onto. -/
theorem hom_surjective (hd : ∀ y : B, y ≠ ⊥ → ∃ p, e p ≤ y) :
    Function.Surjective he.hom := by
  intro y
  let x : RO P := ⨆ p, ⨆ _ : e p ≤ y, principal p
  refine ⟨x, le_antisymm ?_ ?_⟩
  · simp only [x, map_iSup, hom_principal]
    exact iSup_le fun _ => iSup_le id
  · by_contra hn
    obtain ⟨p, hp⟩ := hd (y ⊓ (he.hom x)ᶜ)
      fun hz => hn (disjoint_compl_right_iff.mp (disjoint_iff.mpr hz))
    have hle : e p ≤ he.hom x := by
      rw [← he.hom_principal p]
      exact extend_mono e (le_iSup₂_of_le p (hp.trans inf_le_left) le_rfl)
    exact he.positive p (disjoint_self.mp (disjoint_compl_right.mono hle (hp.trans inf_le_right)))

/-- Uniqueness of the Boolean completion up to unique isomorphism over conditions. -/
def iso (hd : ∀ y : B, y ≠ ⊥ → ∃ p, e p ≤ y) : RO P ≃o B where
  toEquiv := Equiv.ofBijective he.hom ⟨he.hom_injective, he.hom_surjective hd⟩
  map_rel_iff' := he.hom_le_iff

end IsPresentation

/-- A complete homomorphism is determined by its action on conditions. -/
theorem hom_ext {f g : CompleteLatticeHom (RO P) B}
    (h : ∀ p, f (principal p) = g (principal p)) : f = g := by
  ext a
  rw [← iSup_principal a]
  simp only [map_iSup, h]

end RO

end TopologyByExample.Forcing
