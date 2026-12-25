/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TowerLimit
public import TopologyByExample.Forcing.CaptureTheta.BorelTower

/-!
# Limit-stage verification for `StrongThetaTower` and `CutState`

We assemble `CaptureTheta/TowerLimit.lean`, `CaptureTheta/BorelTower.lean`,
and `CaptureWide/Limit.lean` into concrete limit-stage closure theorems
(`notes/forcing/eight-models/extensions.md` lines 317–377):

1. `limit_sections_countable_cof`: `CaptureTraces.Sections` at a `cf(δ) = ω`
   limit cut from a countable family of earlier cuts whose ground hitting sets
   cover each Borel set (`sections_union_countable_of_sub`).
2. `limit_sections_uncountable_cof`: `CaptureTraces.Sections` at an
   uncountable-cofinality limit cut (such as `δ = ω₂`) where every Borel set
   already belongs to a single earlier stage.
3. `limit_rank_meets_antichain`: specializes `exists_compat_of_rank` to
   `ForcingPoset` maximal antichains (for `cf(δ) = ω` induced generics over a
   countable elementary model `N ≺ H(θ)^M` from `exists_good_cut_model`).
4. `limit_cut_state`: packages `CaptureWide.limit_ccc`, a limit
   `ThetaTower`, and `Sections` into a complete `CutState` at any limit cut
   `δ` of a wide iteration.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true} {G : Set ZFSet.{u}}
  {X δ f : ZFSet.{u}}

/-- `CaptureTraces.Sections` at a countable-cofinality limit cut `δ`:
given a countable set `I ∈ M[G]` of earlier cuts such that every Borel relation
`A ∈ borel M[G] X (more n)` is covered by definable countable hitting sets
`Y i ⊆ X` (`i ∈ I`), their union witnesses `Sections M[G] X`
(`extensions.md` lines 361–377). -/
theorem limit_sections_countable_cof {P : ForcingPoset M.carrier}
    (hX : X ∈ M.carrier) (hG : IsGeneric P G)
    {I : ZFSet.{u}} (hI : I ∈ (M.extend P hG).carrier)
    (hIc : IsCountableIn (M.extend P hG).carrier I)
    (hcov : ∀ n ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (M.extend P hG).carrier X (more n),
        ∃ Y : ZFSet.{u} → ZFSet.{u},
          (∀ i ∈ I, Y i ∈ (M.extend P hG).carrier) ∧
          Definable2 (M.extend P hG).carrier (fun i y ↦ y = Y i) ∧
          (∀ i ∈ I, Y i ⊆ X) ∧
          (∀ i ∈ I, IsCountableIn (M.extend P hG).carrier (Y i)) ∧
          ∀ t ∈ tuples (M.extend P hG).carrier X (more n), t ∈ A →
            ∃ i ∈ I, ∃ u ∈ A, Same n t u ∧
              (apply u n ∈ Y i ∨ ∃ j ∈ n, apply u n = apply t j)) :
    CaptureTraces.Sections (M.extend P hG).carrier X := by
  let V := (M.extend P hG).carrier
  have hXV : X ∈ V := subset_genericExtension P hG.one_mem hX
  intro n hn A hA
  obtain ⟨Y, hYm, hYd, hYs, hYc, hh⟩ := hcov n hn A hA
  have hnV : n ∈ V := subset_genericExtension P hG.one_mem (trans omega_mem hn)
  have hAsub : A ⊆ tuples V X (more n) :=
    borel_sub hXV (insert_mem hnV hnV) hA
  exact sections_union_countable_of_sub hI hIc hXV hAsub hYm hYd hYs hYc hh

/-- `CaptureTraces.Sections` at an uncountable-cofinality limit cut (such as
`δ = ω₂`), where every Borel set `A ∈ borel M[G] X (more n)` already belongs
to a single earlier stage `i` satisfying `Sections` with the same `X`. -/
theorem limit_sections_uncountable_cof {P : ForcingPoset M.carrier}
    (hX : X ∈ M.carrier) (hG : IsGeneric P G)
    {I : Type*} (P_stage : I → ForcingPoset M.carrier)
    (G_stage : I → Set ZFSet.{u})
    (hG_stage : ∀ i, IsGeneric (P_stage i) (G_stage i))
    (hsub : ∀ i, (M.extend (P_stage i) (hG_stage i)).carrier ⊆ (M.extend P hG).carrier)
    (hsec : ∀ i, CaptureTraces.Sections (M.extend (P_stage i) (hG_stage i)).carrier X)
    (hstage : ∀ n ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (M.extend P hG).carrier X (more n),
        ∃ i : I, A ∈ borel (M.extend (P_stage i) (hG_stage i)).carrier X (more n)) :
    CaptureTraces.Sections (M.extend P hG).carrier X := by
  let _ := hX
  intro n hn A hA
  obtain ⟨i, hAi⟩ := hstage n hn A hA
  obtain ⟨Y, hYm, hYX, hYc, hH⟩ := hsec i n hn A hAi
  obtain ⟨e, he, hi⟩ := hYc
  exact ⟨Y, hsub i hYm, hYX, ⟨e, hsub i he, hi⟩, hH⟩

/-- Rank-descent lemma for meeting a maximal antichain `A` of a forcing poset
`P` at a countable-cofinality limit stage (`extensions.md` lines 331–349):
if every condition `p ∈ P.P` of rank `β` either extends to a condition compatible
with some `a ∈ A` or has a strengthening of strictly smaller rank `rank q ∈ β`,
then every `p ∈ P.P` extends to a condition compatible with some `a ∈ A`. -/
theorem limit_rank_meets_antichain {P : ForcingPoset M.carrier}
    {A : Set ZFSet.{u}} {rank : ZFSet.{u} → ZFSet.{u}}
    (hstep : ∀ p ∈ P.P, ∀ β, rank p = β →
      (∃ r ∈ P.P, P.Le r p ∧ ∃ a ∈ A, P.Compat r a) ∨
      ∃ q ∈ P.P, P.Le q p ∧ rank q ∈ β) :
    ∀ p ∈ P.P, ∃ r ∈ P.P, P.Le r p ∧ ∃ a ∈ A, P.Compat r a :=
  exists_compat_of_rank (P := fun p ↦ p ∈ P.P) (Le := P.Le) (A := A)
    (Compat := P.Compat) (rank := rank) (fun _ _ _ h₁ h₂ ↦ h₁.trans h₂) hstep

/-- Assemble a `CutState` at a limit cut `δ` of a wide iteration from
`CaptureWide.limit_ccc`, a limit `ThetaTower M X`, and `Sections`. -/
@[nolint defsWithUnderscore]
def limit_cut_state (I : C.Iter f δ)
    (h0 : ∅ ∈ δ) (hl : ∀ k ∈ δ, insert k k ∈ δ)
    (hs : ∀ j, ∀ h : j ∈ δ, Safe (I.stage j h))
    (hprep : Prepared I)
    (T : ThetaTower M X) (hbase : T.order 0 = I.poset)
    (hsec : ∀ (G : Set ZFSet.{u}) (hg : IsGeneric I.poset G),
      CaptureTraces.Sections (M.extend _ hg).carrier X) :
    CutState M X C f δ where
  iter := I
  safe := ⟨hprep, limit_ccc I h0 hl hs⟩
  tower := T
  base_eq := hbase
  sections := hsec

end TopologyByExample.Forcing.CaptureTheta
