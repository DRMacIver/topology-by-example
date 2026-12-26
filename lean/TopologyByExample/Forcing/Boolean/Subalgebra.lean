/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.CCC
public import Mathlib.Order.BooleanSubalgebra
public import Mathlib.Order.CompleteSublattice

/-!
# Complete subalgebras of a forcing algebra

For ccc algebras it suffices to check closure under complements and countable
joins. The inclusion is a complete homomorphism, so formulas assembled with
arbitrary Boolean operations over fixed index sets are preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v

variable {B : Type u} {C : Type v} [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]

/-- The countable chain condition descends along injective complete homomorphisms. -/
theorem BooleanCCC.of_embedding (hc : BooleanCCC C)
    (f : CompleteLatticeHom B C) (hf : Function.Injective f) : BooleanCCC B := by
  intro s hp hd
  apply Set.countable_of_injective_of_countable_image (f := f) hf.injOn
  apply hc
  · rintro _ ⟨b, hb, rfl⟩ h
    exact hp b hb (hf (h.trans (map_bot f).symm))
  · rintro _ ⟨b, hb, rfl⟩ _ ⟨d, hd', rfl⟩ h
    exact (hd hb hd' (ne_of_apply_ne f h)).map f

/-- A complete sublattice closed under Boolean complementation. -/
structure CompleteSubalgebra (B : Type u) [CompleteBooleanAlgebra B] extends
    CompleteSublattice B where
  /-- The inherited complement is defined everywhere. -/
  compl_mem' : ∀ ⦃b⦄, b ∈ carrier → bᶜ ∈ carrier

namespace CompleteSubalgebra

instance : SetLike (CompleteSubalgebra B) B where
  coe A := A.carrier
  coe_injective A D h := by
    cases A
    cases D
    congr
    exact SetLike.coe_injective h

instance : PartialOrder (CompleteSubalgebra B) := .ofSetLike _

variable (A : CompleteSubalgebra B)

/-- Forget closure under infinitary operations. -/
abbrev toBooleanSubalgebra : BooleanSubalgebra B where
  toSublattice := A.toSublattice
  compl_mem' := fun h => A.compl_mem' h
  bot_mem' := A.toCompleteSublattice.bot_mem

instance : CompleteBooleanAlgebra A :=
  { (inferInstance : BooleanAlgebra A.toBooleanSubalgebra),
    (inferInstance : CompleteLattice A.toCompleteSublattice) with }

/-- Inclusion into the ambient algebra. -/
def incl : CompleteLatticeHom A B := A.toCompleteSublattice.subtype

theorem incl_injective : Function.Injective A.incl := fun _ _ h => Subtype.ext h

theorem ccc (hc : BooleanCCC B) : BooleanCCC A :=
  hc.of_embedding A.incl A.incl_injective

instance [Nontrivial B] : Nontrivial A :=
  ⟨⊥, ⊤, fun h => bot_ne_top ((map_bot A.incl).symm.trans
    ((congrArg A.incl h).trans (map_top A.incl)))⟩

/-- Closure under arbitrary joins and complement suffices. -/
def ofSup (s : Set B) (hcompl : ∀ ⦃b⦄, b ∈ s → bᶜ ∈ s)
    (hjoin : ∀ ⦃t : Set B⦄, t ⊆ s → sSup t ∈ s) : CompleteSubalgebra B where
  toCompleteSublattice := CompleteSublattice.mk' s hjoin fun t ht => by
    rw [← compl_compl (sInf t), compl_sInf']
    exact hcompl (hjoin (Set.image_subset_iff.mpr fun _ hx => hcompl (ht hx)))
  compl_mem' := hcompl

/-- Closure under countable operations in a ccc algebra gives a complete subalgebra. -/
def ofCountable (hc : BooleanCCC B) (s : Set B) (hbot : ⊥ ∈ s)
    (hcompl : ∀ ⦃b⦄, b ∈ s → bᶜ ∈ s)
    (hjoin : ∀ f : ℕ → B, (∀ n, f n ∈ s) → (⨆ n, f n) ∈ s) : CompleteSubalgebra B :=
  ofSup s hcompl fun t ht => by
    obtain ⟨u, hu, hcount, heq⟩ := hc.countable_sSup t
    rw [heq]
    rcases u.eq_empty_or_nonempty with rfl | hu'
    · rwa [sSup_empty]
    obtain ⟨f, rfl⟩ := hcount.exists_eq_range hu'
    exact hjoin f fun n => ht (hu (Set.mem_range_self n))

end CompleteSubalgebra

end TopologyByExample.Forcing
