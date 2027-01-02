/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.TowerMoves
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences

/-!
# The order automorphism defined by a coherent tower

A row of the tower almost decides each subset of ω in the model. Thus its
preimages under all sufficiently late involutions agree modulo finite sets.
Choose a representative of this value for each set in the model. Comparing two
sets at a common stage shows that this defines an order automorphism modulo
finite sets, which is itself an involution there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Tr

open Filter TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
variable {A T X Y X' Y' ξ η F : ZFSet.{u}}

/-- `Y` represents the preimage of `X` under all sufficiently late involutions. -/
@[expose] def Follows (o T X Y : ZFSet.{u}) : Prop :=
  ∃ η ∈ o, ∀ ξ ∈ o, η ⊆ ξ →
    ∀ᶠ i in atOmega, i ∈ Y ↔ apply (apply T ξ) i ∈ X

/-- Each stage of a coherent tower is a function on ω in the model. -/
theorem Coherent.stage (h : Coherent M A T) (hξ : ξ ∈ aleph1In M) :
    apply T ξ ∈ omegaFunsIn M := apply_mem_codomain h.func hξ

/-- The involution at each stage preserves eventual statements. -/
theorem Coherent.tendsto (h : Coherent M A T) (hξ : ξ ∈ aleph1In M) :
    Tendsto (apply (apply T ξ)) atOmega atOmega :=
  (h.supported _ hξ).1.tendsto (h.stage hξ)

/-- Coherence also holds for a pair of equal stages. -/
theorem Coherent.agrees_of_subset (h : Coherent M A T) (hη : η ∈ aleph1In M)
    (hξ : ξ ∈ aleph1In M) (hsub : η ⊆ ξ) : Agrees A η (apply T η) (apply T ξ) := by
  rcases (isOrdinal_aleph1In.mem hη).mem_trichotomous (isOrdinal_aleph1In.mem hξ) with
    hh | rfl | hh
  · exact h.agrees _ hξ _ hh
  · exact .of_forall fun _ _ ↦ rfl
  · exact (ZFSet.mem_irrefl _ (hsub hh)).elim

private theorem stable (h : Coherent M A T) (hη : η ∈ aleph1In M)
    (hξ : ξ ∈ aleph1In M) (hsub : η ⊆ ξ) {P : Prop}
    (hd : ∀ᶠ i in atOmega, ZFSet.pair η i ∈ A → (i ∈ X ↔ P)) :
    ∀ᶠ i in atOmega, apply (apply T η) i ∈ X ↔ apply (apply T ξ) i ∈ X := by
  have he := h.agrees_of_subset hη hξ hsub
  have ht := h.tendsto hξ
  filter_upwards [eventually_mem_omega, he, ht.eventually he, hd, ht.eventually hd]
    with i hi he he' hd hd'
  by_cases hηi : ZFSet.pair η i ∈ A
  · rw [(h.supported _ hη).2 i hi hηi]
    refine (hd hηi).trans (hd' ?_).symm
    by_contra h'
    have hq := (mem_omegaFunsIn.mp (h.stage hξ)).2
    have hne := (h.supported _ hη).maps (mem_omegaFunsIn.mp (h.stage hη)).2
      (apply_mem_codomain hq hi) h'
    exact hne ((((h.supported _ hξ).1 i hi).symm.trans (he' h')) ▸ hηi)
  · rw [he hηi]

private theorem exists_follows (h : Coherent M A T) (hd : Decides M A)
    (hX : X ∈ powersetIn M ZFSet.omega) :
    ∃ Y ∈ powersetIn M ZFSet.omega, Follows (aleph1In M) T X Y := by
  have hXM := ((mem_powersetIn omega_mem).mp hX).1
  obtain ⟨η, hη, hdec⟩ := hd X hXM
  obtain ⟨P, hp⟩ : ∃ P : Prop, ∀ᶠ i in atOmega, ZFSet.pair η i ∈ A → (i ∈ X ↔ P) := by
    rcases hdec with hn | hy
    · exact ⟨False, (eventually_atOmega.mpr hn).mono fun i hi h ↦ iff_false_intro (hi h)⟩
    · exact ⟨True, (eventually_atOmega.mpr hy).mono fun i hi h ↦ iff_true_intro (hi h)⟩
  let Y := ZFSet.sep (fun i ↦ apply (apply T η) i ∈ X) ZFSet.omega
  have hT := h.mem
  have hηM := trans aleph1In_mem hη
  have hY : Y ∈ M := by unfold Y; in_model
  refine ⟨Y, (mem_powersetIn omega_mem).mpr ⟨hY, ZFSet.sep_subset⟩, η, hη, fun ξ hξ hsub ↦ ?_⟩
  filter_upwards [eventually_mem_omega, stable h hη hξ hsub hp] with i hi he
  exact ZFSet.mem_sep.trans ((and_iff_right hi).trans he)

/-- Choose a function on all the subsets in the model representing the eventual preimages. -/
theorem Coherent.exists_lift (h : Coherent M A T) (hd : Decides M A) :
    ∃ F ∈ M, ZFSet.IsFunc (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega) F ∧
      ∀ X ∈ powersetIn M ZFSet.omega, Follows (aleph1In M) T X (apply F X) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 := aleph1In_mem (M := M)
  have hT := h.mem
  exact exists_selector_of_definable (powersetIn_mem hw) (powersetIn_mem hw)
    (P := Follows (aleph1In M) T) (by unfold Follows; simp only [eventually_atOmega]; zfdef)
    fun _ hX ↦ exists_follows h hd hX

/-- Two values of the lift are represented by a common involution. -/
theorem Follows.common (hx : Follows (aleph1In M) T X X') (hy : Follows (aleph1In M) T Y Y') :
    ∃ ξ ∈ aleph1In M, ∀ᶠ i in atOmega, (i ∈ X' ↔ apply (apply T ξ) i ∈ X) ∧
      (i ∈ Y' ↔ apply (apply T ξ) i ∈ Y) := by
  obtain ⟨ξ, hξ, hx⟩ := hx
  obtain ⟨η, hη, hy⟩ := hy
  rcases (isOrdinal_aleph1In.mem hξ).mem_or_subset (isOrdinal_aleph1In.mem hη) with h | h
  · exact ⟨η, hη, (hx _ hη ((isOrdinal_aleph1In.mem hη).isTransitive _ h)).and
      (hy _ hη (fun _ hi ↦ hi))⟩
  · exact ⟨ξ, hξ, (hx _ hξ (fun _ hi ↦ hi)).and (hy _ hξ h)⟩

/-- The function chosen along the tower lifts an automorphism of the order modulo finite. -/
theorem Coherent.liftsOrderAut (h : Coherent M A T)
    (hf : ZFSet.IsFunc (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega) F)
    (hF : ∀ X ∈ powersetIn M ZFSet.omega, Follows (aleph1In M) T X (apply F X)) :
    LiftsOrderAut ZFSet.omega (powersetIn M ZFSet.omega) F := by
  constructor
  · intro x hx y hy x' _ y' _ hxx' hyy'
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hf) hxx'
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hf) hyy'
    obtain ⟨ξ, hξ, hc⟩ := (hF _ hx).common (hF _ hy)
    have ht := h.tendsto hξ
    rw [← eventually_atOmega, ← eventually_atOmega]
    constructor
    · intro hxy
      filter_upwards [hc, ht.eventually hxy] with i hc hi
      exact fun hx ↦ hc.2.mpr (hi (hc.1.mp hx))
    · intro hxy
      filter_upwards [eventually_mem_omega, ht.eventually hc, ht.eventually hxy] with i hi hc hxy
      rw [(h.supported _ hξ).1 i hi] at hc
      exact fun hx ↦ hc.2.mp (hxy (hc.1.mpr hx))
  · intro y hy
    have hx := apply_mem_codomain hf hy
    obtain ⟨ξ, hξ, hc⟩ := (hF _ hx).common (hF _ hy)
    refine ⟨_, hx, _, apply_mem_codomain hf hx, (pair_mem_iff_apply_eq hf hx).mpr rfl,
      eventually_atOmega.mp ?_⟩
    filter_upwards [eventually_mem_omega, hc, (h.tendsto hξ).eventually hc] with i hi hc hc'
    rw [(h.supported _ hξ).1 i hi] at hc'
    exact hc.1.trans hc'.2

end TopologyByExample.Forcing.Internal.Tr
