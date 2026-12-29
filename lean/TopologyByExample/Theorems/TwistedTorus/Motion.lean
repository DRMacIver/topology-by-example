/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Orbit

/-!
# Translation homeomorphisms of the torus bundle

A vector fixed modulo the lattice by every coordinate permutation gives
a translation on the bundle. Freeness of the action upstairs over the
base prevents such a translation from having a fixed point unless the
vector itself is integral.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Set SemidirectProduct

variable {Γ ι U : Type*} [Group Γ] [Fintype ι] [MulAction Γ U]

/-- The translation vector is permutation-invariant modulo the lattice. -/
def Compatible (v : Plane ι) : Prop :=
  ∀ σ : Equiv.Perm ι, ∃ n : Lattice ι, embed n + permute σ v = v

theorem Compatible.neg {v : Plane ι} (hv : Compatible v) : Compatible (-v) := by
  intro σ
  obtain ⟨n, hn⟩ := hv σ
  exact ⟨-n, by rw [map_neg, map_neg, ← neg_add, hn]⟩

variable (ρ : Γ →* Equiv.Perm ι) (v : Plane ι) (hv : Compatible v)

/-- Translate each fibre by the same invariant class. -/
def translate (hv : Compatible v) : Bundle ρ U → Bundle ρ U :=
  Quotient.lift (fun x : U × Plane ι ↦ q ρ (x.1, x.2 + v)) (by
    intro x y h
    obtain ⟨g, rfl⟩ := (q_eq ρ).mp (show q ρ x = q ρ y from Quotient.sound h)
    obtain ⟨n, hn⟩ := hv (ρ g.right)
    refine (q_eq ρ).mpr ⟨⟨Multiplicative.ofAdd (g.left.toAdd + n), g.right⟩, Prod.ext rfl ?_⟩
    change embed (g.left.toAdd + n) + permute (ρ g.right) (y.2 + v) =
      embed g.left.toAdd + permute (ρ g.right) y.2 + v
    rw [map_add, map_add, add_add_add_comm, hn])

variable [TopologicalSpace U]

theorem continuous_translate : Continuous (translate ρ v hv (U := U)) := by
  apply (q_quotient ρ).continuous_iff.mpr
  exact (q_continuous ρ).comp (continuous_fst.prodMk (continuous_snd.add continuous_const))

/-- Translation by an invariant class, with inverse translation by its negative. -/
def motion (hv : Compatible v) : Bundle ρ U ≃ₜ Bundle ρ U where
  toFun := translate ρ v hv
  invFun := translate ρ (-v) hv.neg
  continuous_toFun := continuous_translate _ _ _
  continuous_invFun := continuous_translate _ _ _
  left_inv z := by
    obtain ⟨x, rfl⟩ := q_surjective ρ z
    change q ρ (x.1, x.2 + v + -v) = q ρ x
    rw [add_assoc, add_neg_cancel, add_zero]
  right_inv z := by
    obtain ⟨x, rfl⟩ := q_surjective ρ z
    change q ρ (x.1, x.2 + -v + v) = q ρ x
    rw [add_assoc, neg_add_cancel, add_zero]

theorem motion_ne [IsCancelSMul Γ U] (hn : v ∉ range embed) (z : Bundle ρ U) :
    motion ρ v hv z ≠ z := by
  obtain ⟨x, rfl⟩ := q_surjective ρ z
  intro h
  obtain ⟨g, hg⟩ := (q_eq ρ).mp (show q ρ (x.1, x.2 + v) = q ρ x from h)
  have hr : g.right = 1 := IsCancelSMul.right_cancel _ _ x.1
    ((congrArg Prod.fst hg).trans (one_smul Γ x.1).symm)
  have ht : embed g.left.toAdd + permute (ρ g.right) x.2 = x.2 + v := congrArg Prod.snd hg
  rw [hr, map_one, permute_one, add_comm x.2, add_right_cancel_iff] at ht
  exact hn ⟨g.left.toAdd, ht⟩

end TopologyByExample.TwistedTorus
