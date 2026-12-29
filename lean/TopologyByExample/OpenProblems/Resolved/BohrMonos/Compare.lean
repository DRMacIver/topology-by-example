/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrMonos.Kernel

/-!
# Embedding a source complement into a full target layer

A Bohr injection restricts near zero to an injection on a finite-index
subgroup of the source complement. The resulting cardinal inequality
gives a linear injection in the infinite case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrMonos

open BohrLayers

open Cardinal hiding univ

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {p i N : ℕ}
    {C : AddSubgroup D} {e : D → E}

theorem insert (hp : p.Prime) (hd : ∀ x : D, p • x = 0) (he : ∀ x : E, p • x = 0)
    [Infinite E] (h : #D ≤ #E) : ∃ f : D →+ E, Injective f := by
  have hl : #(D × E) = #E := by
    apply le_antisymm
    · rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' h le_rfl).trans (mul_eq_self (aleph0_le_mk E)).le
    · exact mk_le_of_injective (show Injective (fun y : E ↦ ((0 : D), y))
        from fun _ _ a ↦ congrArg Prod.snd a)
  obtain ⟨a⟩ := vector_iso hp (fun x : D × E ↦ Prod.ext (hd x.1) (he x.2)) he hl
  exact ⟨a.toAddMonoidHom.comp (AddMonoidHom.inl D E),
    fun _ _ h ↦ congrArg Prod.fst (a.injective h)⟩

theorem double (hp : p.Prime) (hd : ∀ x : D, p • x = 0) :
    ∃ f : D × D →+ D, Finite f.ker := by
  cases finite_or_infinite D with
  | inl h => exact ⟨0, inferInstance⟩
  | inr h =>
    obtain ⟨a⟩ := vector_iso hp (fun x : D × D ↦ Prod.ext (hd x.1) (hd x.2)) hd
      (by rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk D)])
    exact ⟨a.toAddMonoidHom, ker_of_injective a.injective⟩

theorem into_layer [NeZero N] (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : BohrEmbedding.Matches e) (hi : Injective e) (hp : p.Prime)
    (hc : C ≤ layer D p i) : ∃ f : C →+ layer E p i, Finite f.ker := by
  cases finite_or_infinite C with
  | inl h => exact ⟨0, inferInstance⟩
  | inr h =>
    obtain ⟨M, _, hm⟩ := preserve_layer hD hE hf p i 0
    let A := M.addSubgroupOf C
    let y (x : A) : layer E p i := ⟨_, hm x.val.val x.property (hc x.val.property)⟩
    have hy : Injective y := fun _ _ h ↦ Subtype.ext (Subtype.ext
      (add_left_cancel (hi (sub_left_inj.mp (congrArg Subtype.val h)))))
    have hl := (index_le_card A).trans (mk_le_of_injective hy)
    have : Infinite (layer E p i) := aleph0_le_mk_iff.mp ((aleph0_le_mk C).trans hl)
    obtain ⟨f, h⟩ := insert hp (fun x : C ↦ Subtype.ext (hc x.property).1)
      (fun x : layer E p i ↦ Subtype.ext x.property.1) hl
    exact ⟨f, ker_of_injective h⟩

end TopologyByExample.OpenProblems.Resolved.BohrMonos
