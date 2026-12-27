/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import TopologyByExample.Cardinals.TinyBundle006

/-!
# Orbits of invariant subspaces and of βℕ

An invariant subspace gives a lower bound on the number of orbits.
Every homeomorphism of βℕ is determined by its action on the dense
set of principal ultrafilters, yielding more than continuum many orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

section

open Filter Set Topology Function Cardinal

/-- The set of orbits for the full homeomorphism group. -/
abbrev Orbits (X : Type) [TopologicalSpace X] := Quotient (homeoOrbitSetoid X)

theorem orbit_bound {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f)
    (h : ∀ e : Y ≃ₜ Y, ∀ y : Y, y ∈ range f ↔ e y ∈ range f) :
    #(Orbits X) ≤ #(Orbits Y) := by
  apply mk_le_of_injective (f := fun i : Orbits X ↦ Quotient.mk (homeoOrbitSetoid Y) (f i.out))
  intro i j he
  obtain ⟨e, he⟩ : ∃ e : Y ≃ₜ Y, e (f i.out) = f j.out := Quotient.exact he
  let g : range f ≃ₜ range f := e.subtype (h e)
  have hg : g (hf.toHomeomorph i.out) = hf.toHomeomorph j.out := Subtype.ext he
  have hq : Quotient.mk (homeoOrbitSetoid X) i.out = Quotient.mk (homeoOrbitSetoid X) j.out :=
    Quotient.sound (show ∃ a : X ≃ₜ X, a i.out = j.out from
      ⟨hf.toHomeomorph.trans (g.trans hf.toHomeomorph.symm), by
        change hf.toHomeomorph.symm (g (hf.toHomeomorph i.out)) = _
        rw [hg, Homeomorph.symm_apply_apply]⟩)
  simpa using hq

theorem iso_invariant {X : Type} [TopologicalSpace X] (e : X ≃ₜ X) (x : X) :
    IsOpen {x} ↔ IsOpen {e x} := by
  constructor
  · intro h
    simpa using e.isOpenMap _ h
  intro h
  simpa using e.symm.isOpenMap _ h

theorem beta_orbits : 𝔠 < #(Orbits (Ultrafilter ℕ)) := by
  let X := Ultrafilter ℕ
  have h (e : X ≃ₜ X) (n : ℕ) : ∃ m : ℕ, pure m = e (pure n) := by
    have ho := (iso_invariant e _).mp (Cardinals.Standard.isOpen_singleton_pure ℕ n)
    exact denseRange_pure.exists_mem_open ho (singleton_nonempty _)
  choose a ha using h
  have hi : Injective a := by
    intro e d he
    apply Homeomorph.ext
    have h' : (e : X → X) = d := by
      apply denseRange_pure.equalizer e.continuous d.continuous
      funext n
      exact (ha e n).symm.trans (by rw [he]; exact ha d n)
    exact congrFun h'
  have hc : #(X ≃ₜ X) ≤ 𝔠 := by
    apply (mk_le_of_injective hi).trans
    rw [mk_arrow, lift_id, mk_nat]
    exact (power_le_power_right aleph0_lt_continuum.le).trans_eq continuum_power_aleph0
  by_contra! hn
  have hs : Surjective (fun z : Orbits X × (X ≃ₜ X) ↦ z.2 z.1.out) := by
    intro x
    let i := Quotient.mk (homeoOrbitSetoid X) x
    obtain ⟨e, he⟩ : ∃ e : X ≃ₜ X, e i.out = x := Quotient.exact (Quotient.out_eq i)
    exact ⟨(i, e), he⟩
  have ht : #X ≤ 𝔠 := by
    apply (mk_le_of_surjective hs).trans
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hn hc).trans_eq continuum_mul_self
  unfold X at ht
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at ht
  exact (cantor 𝔠).not_ge ht

end

end TopologyByExample.CubeBeta.Layers
