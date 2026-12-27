/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Arrays
public import TopologyByExample.Forcing.Capture.Frame.Base.Numbering
public import TopologyByExample.Forcing.Capture.Steps.Fan.Lists

/-!
# Using the lists in a Laver fan

For the unparameterized requirement the alphabets may be arbitrary sets.
Number each section of the relation of possible values, use one parameter
for the coded array, then pull the slalom back to the original values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

open PartitionForcing CreatureQSet
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X H U L I W Y J Z : ZFSet.{u}} {b c r : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
variable {g e d z i l u₀ j t s : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}
  {Γ Δ : ZFSet.{u} → ZFSet.{u} → Prop} {v : ZFSet.{u} → Prop}

/-- An internal relation on three integers can be read as an array, independent
of the configuration. -/
theorem array_of_relation (h : Algebra S B) (hs : Stored V S B) (hg : Definable3 V G) :
    ∃ e ∈ B, ∀ z ∈ S, ∀ l ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega,
      entry e z l j a ↔ G l j a := by
  have hω := omega_mem (M := V)
  let P := ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega.{u})
  let T := ZFSet.sep (fun t ↦ ∃ l ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, ∃ a ∈ ZFSet.omega,
    t = ZFSet.pair l (ZFSet.pair j a) ∧ G l j a) P
  have hp : P ∈ V := prod_mem hω (prod_mem hω hω)
  have ht : T ∈ V := sep_mem_of_definable (by zfdef [hg]) hp
  have hc := isCountableIn_prod hω (prod_mem hω hω)
    isCountableIn_omega hasInjectionIn_omega_prod_omega
  have ht' : T ∈ B := hs.countable h ht (isCountableIn_of_subset ht hp ZFSet.sep_subset hc) (by
    intro t he
    obtain ⟨-, _, hl, _, hj, _, ha, rfl, _⟩ := ZFSet.mem_sep.mp he
    exact h.pair (h.nat hl) (h.pair (h.nat hj) (h.nat ha)))
  let E (z l : ZFSet.{u}) := row T l (unpack z).2
  have he : Binary S B E := (binary_row h ht').app (.var 1) (.right (.var 0))
  refine ⟨code S E, he.test, fun z hz l hl j hj a ha ↦ ?_⟩
  unfold entry
  rw [row_code (Γ := E) h.toDomain (h.pair hz (h.pair (h.nat hj) (h.nat ha))) (h.nat hl)]
  simp only [E, row, unpack_pair, T, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, _, _, _, _, _, _, hh, hg⟩
    obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp hh
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hg
  · exact fun hh ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hl, ZFSet.pair_mem_prod.mpr ⟨hj, ha⟩⟩,
      l, hl, j, hj, a, ha, rfl, hh⟩

/-- Code all the rows by natural numbers. -/
theorem Numbering.matrix (h : Algebra S B) (hs : Stored V S B) (hn : Numbering V Y H b G)
    (hy : Y ∈ V) (hj : J ∈ V) (hr : CaptureFan.Rows Y H J) :
    ∃ e, Matrix S B b e ∧ ∀ z ∈ S, ∀ l ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
      ∀ a ∈ ZFSet.omega, entry e z l j a ↔ ∃ x ∈ Y, row J l (ZFSet.pair j x) ∧ G j x a := by
  have hd : Definable3 V (fun l j a ↦ ∃ x ∈ Y, row J l (ZFSet.pair j x) ∧ G j x a) := by
    unfold row
    zfdef [hn.defn]
  obtain ⟨e, he, hh⟩ := array_of_relation h hs hd
  refine ⟨e, ⟨he, ?_, ?_⟩, hh⟩
  · intro z hz l hl n a ha he
    obtain ⟨x, _, _, hg⟩ := (hh z hz l hl _ (zfNat_mem_omega n) a ha).mp he
    exact hn.bound n x a hg
  · intro z hz l hl j hj a ha b hb ha' hb'
    obtain ⟨x, hx, hx', hg⟩ := (hh z hz l hl j hj a ha).mp ha'
    obtain ⟨y, hy, hy', hg'⟩ := (hh z hz l hl j hj b hb).mp hb'
    obtain ⟨w, _, _, _, hw⟩ := hr l hl j hj
    obtain rfl := (hw x hx hx').trans (hw y hy hy').symm
    exact hn.unique j hj _ _ _ hg hg'

/-- Parameterized lists imply the one-fan lists property with arbitrary alphabets. -/
theorem Lists.hasLists (hmv : M ⊆ V) (h : Algebra S B) (hs : Stored V S B)
    (hu : Narrow.IsUltra V U) (hl : Lists M V S B U) :
    CaptureFan.HasLists (widths M) (Bound M) V U := by
  intro c γ hc hg h₁ hw Y hy H hh hsub hbound J hj hr
  obtain ⟨b, hb, hb'⟩ := hbound
  obtain ⟨β, hβ⟩ := hb.1
  obtain ⟨G, hn⟩ := numbering (hmv hy) hh hsub (hβ.mono hmv) hb'
  obtain ⟨e, he, he'⟩ := hn.matrix h hs (hmv hy) hj hr
  obtain ⟨L, hL, hfits⟩ := hl c ⟨⟨γ, hc⟩, hg, h₁, widths_wide_iff.mp hw⟩ b hb e he
  obtain ⟨D, hd, hp⟩ := hn.pull (hmv hy) hL
  obtain ⟨A, ha, hh⟩ := hfits ∅ h.empty
  have hω {A l} (ha : A ∈ U) (hl : l ∈ A) := ((mem_powersetIn omega_mem).mp (hu.sub ha)).2 hl
  refine ⟨A, D, hd, ha, fun k hk j hj x hx he ↦ ?_⟩
  obtain ⟨x', _, hx', _, huniq⟩ := hr _ (hω ha hk) j hj
  obtain rfl := huniq x hx he
  obtain ⟨a, ha', hga⟩ := hn.total j hj _ hx hx'
  have hen := (he' ∅ h.empty k (hω ha hk) j hj a ha').mpr ⟨_, hx, he, hga⟩
  rcases hh k hk j hj a ha' hen with hL | ⟨T, ht, ht'⟩
  · exact .inl (hp _ hj _ hx _ ha' hga hL)
  right
  refine ⟨T, ht, fun l hl ↦ ?_⟩
  obtain ⟨y, _, hy, hg⟩ := (he' ∅ h.empty l (hω ht hl) j hj a ha').mp (ht' l hl)
  exact hn.inj j hj _ _ _ hg hga ▸ hy

end Trace

end TopologyByExample.Forcing.Capture
