/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# Lower bounds for the images under an isomorphism of submodels

Let `h : K₁ ≅ K₂` be an isomorphism of countable elementary submodels which fixes a poset. We
consider posets which have, below each condition of `K₁`, a condition `q` with the following
property: each dense set in `K₁` has a member `r` in `K₁` such that `q` is below `r` and below
`h r`. Such a poset is totally proper, and it satisfies Shelah's isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- For each isomorphism `h` of countable elementary submodels which fixes the poset, below each
condition of the first submodel there is a condition which, for each dense set of the submodel, is
below some member `r` of the dense set in the submodel and below `h r`. -/
@[expose] def HasPairedMasters (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) :
    Prop :=
  ∀ ⦃θ K₁ K₂ h : ZFSet.{u}⦄, IsoPair V θ K₁ K₂ h → Q.P ∈ K₁ → apply h Q.P = Q.P → Q.le ∈ K₁ →
    apply h Q.le = Q.le → ∀ ⦃p⦄, p ∈ Q.P → p ∈ K₁ → ∃ q, Q.Le q p ∧
      ∀ D ∈ K₁, D ⊆ Q.P → Q.IsDense D → ∃ r ∈ D, r ∈ K₁ ∧ Q.Le q r ∧ Q.Le q (apply h r)

theorem HasPairedMasters.totallyProper (hQ : HasPairedMasters V Q) :
    RowHitting.TotallyProper V Q := by
  intro θ hθ hr hl _ N hN hP hL p hp hpN
  obtain ⟨i, I, hI⟩ := IsoPair.refl hθ hr hl hN
  obtain ⟨q, hq, h⟩ := hQ I hP (hI _ hP) hL (hI _ hL) hp hpN
  exact ⟨q, hq, fun D hD hDs hd ↦
    let ⟨r, h1, h2, h3, _⟩ := h D hD hDs hd
    ⟨r, h1, h2, h3⟩⟩

theorem HasPairedMasters.isPicIn (hQ : HasPairedMasters V Q) : IsPicIn V Q := by
  intro θ K₁ K₂ h H _ hP hL hhP hhL p hp hpK
  obtain ⟨q, hq, hD⟩ := hQ H hP hhP hL hhL hp hpK
  let F : Set ZFSet.{u} := {r | Q.Le q r ∧ Q.Le q (apply h r)}
  have hF (D) (hDK : D ∈ K₁) (hs : D ⊆ Q.P) (hd : Q.IsDense D) : ∃ p ∈ F, p ∈ D ∧ p ∈ K₁ :=
    let ⟨r, h1, h2, h3, h4⟩ := hD D hDK hs hd
    ⟨r, ⟨h3, h4⟩, h1, h2⟩
  exact ⟨q, hq, generic_of_filter hq.mem_left hF fun _ h ↦ h.1,
    moves_of_filter H hP hL hhL hF (fun _ h ↦ h.1) fun _ h ↦ h.2⟩

end TopologyByExample.Forcing.ProperIteration
