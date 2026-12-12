/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.ShelahWeight.Joins
public import Mathlib.Data.W.Cardinal

/-!
# Small complete Boolean subalgebras

Shelah, *Remarks on the numbers of ideals of Boolean algebra and open sets of
a topology*, §2.14. Close a set of generators under complements and joins whose
arities are below the chain condition. Well-founded trees bound the size of
this closure.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Solutions.ShelahWeight

/-- The operation symbols for generators, complementation and joins of arity below κ. -/
abbrev Symbol (G : Type) (κ : Cardinal) := Option (G ⊕ κ.ord.ToType)

/-- The type of inputs required at a node with a given operation symbol. -/
def arity (G : Type) (κ : Cardinal) : Symbol G κ → Type
  | none => Unit
  | some (.inl _) => Empty
  | some (.inr i) => Iio i

variable {B : Type} [CompleteBooleanAlgebra B] {G : Type}

/-- Interpret one operation with inputs already valued in the Boolean algebra. -/
noncomputable def interp (κ : Cardinal) (g : G → B) :
    (Σ s : Symbol G κ, arity G κ s → B) → B
  | ⟨none, v⟩ => (v ())ᶜ
  | ⟨some (.inl j), _⟩ => g j
  | ⟨some (.inr _), v⟩ => iSup v

/-- Evaluate a well-founded expression recursively at its generators. -/
noncomputable def eval (κ : Cardinal) (g : G → B) :=
  WType.elim B (interp κ g)

/-- The complete Boolean subalgebra closure of the generator family, presented
as values of well-founded expressions of varying arities. -/
noncomputable def hull (κ : Cardinal) (g : G → B) : Set B := range (eval κ g)

theorem gen_mem_hull (κ : Cardinal) (g : G → B) (j : G) : g j ∈ hull κ g :=
  ⟨⟨some (.inl j), Empty.elim⟩, rfl⟩

theorem compl_mem_hull {κ : Cardinal} {g : G → B} {x : B} (hx : x ∈ hull κ g) :
    xᶜ ∈ hull κ g := by
  obtain ⟨t, rfl⟩ := hx
  exact ⟨⟨none, fun _ ↦ t⟩, rfl⟩

private theorem arity_repr (κ : Cardinal.{0}) (T : Type) (hT : #T < κ) :
    ∃ i : κ.ord.ToType, Nonempty (Iio i ≃ T) := by
  let i := Ordinal.enum (α := κ.ord.ToType) (· < ·)
    ⟨(#T).ord, by simpa using (ord_lt_ord.mpr hT)⟩
  refine ⟨i, Cardinal.eq.mp ?_⟩
  change (Ordinal.typein LT.lt i).card = #T
  simp [i]

theorem iSup_mem_hull {κ : Cardinal} {g : G → B} {T : Type} (hT : #T < κ)
    (v : T → B) (hv : ∀ t, v t ∈ hull κ g) : iSup v ∈ hull κ g := by
  change ∀ t, ∃ w, eval κ g w = v t at hv
  choose w hw using hv
  obtain ⟨i, ⟨e⟩⟩ := arity_repr κ T hT
  refine ⟨⟨some (.inr i), fun j ↦ w (e j)⟩, ?_⟩
  change (⨆ j, eval κ g (w (e j))) = iSup v
  simpa only [hw] using e.iSup_comp (g := fun t ↦ eval κ g (w t))

/-- Under the indicated chain condition the hull is closed under *all* joins. -/
theorem sSup_mem_hull {κ : Cardinal} {g : G → B}
    (hc : ∀ D : Set B, D.Pairwise Disjoint → (∀ d ∈ D, d ≠ ⊥) → #D < κ)
    (S : Set B) (hS : S ⊆ hull κ g) : sSup S ∈ hull κ g := by
  obtain ⟨T, hT, hsmall, hsup⟩ := small_subfamily_sup κ hc S
  rw [← hsup, sSup_eq_iSup']
  exact iSup_mem_hull hsmall Subtype.val fun t ↦ hS (hT t.property)

/-- Cardinal bound for the hull of an arbitrary generator family. -/
theorem mk_hull_le (κ θ : Cardinal) (hθ : ℵ₀ ≤ θ) (hκ : ℵ₀ ≤ κ) (hκθ : κ ≤ θ)
    (hp : ∀ d < κ, θ ^ d ≤ θ) (g : G → B) (hg : #G ≤ θ) : #(hull κ g) ≤ θ := by
  apply Cardinal.mk_range_le.trans
  apply WType.cardinalMk_le_of_le
  apply (Cardinal.sum_le_mk_mul_iSup _).trans
  apply Cardinal.mul_le_of_le hθ
  · change #(Option (G ⊕ κ.ord.ToType)) ≤ θ
    simp only [mk_option, mk_sum, Cardinal.lift_id, mk_ord_toType]
    exact add_le_of_le hθ (add_le_of_le hθ hg hκθ) (one_lt_aleph0.le.trans hθ)
  · apply ciSup_le'
    intro s
    apply hp
    rcases s with _ | (j | i)
    · change #Unit < κ
      simpa using one_lt_aleph0.trans_le hκ
    · change #Empty < κ
      simpa using aleph0_pos.trans_le hκ
    · change #(Iio i) < κ
      simpa using Cardinal.mk_Iio_lt i (by simp)

/-- Induction on the expression defining a member of the generated hull. -/
theorem hull_induct {κ : Cardinal} {g : G → B} {A : Set B}
    (hg : ∀ i, g i ∈ A) (hn : ∀ b ∈ A, bᶜ ∈ A)
    (hs : ∀ (T : Type), #T < κ → ∀ f : T → B, (∀ t, f t ∈ A) → iSup f ∈ A) :
    hull κ g ⊆ A := by
  rintro _ ⟨t, rfl⟩
  induction t with
  | mk s v ih =>
    rcases s with _ | (i | i)
    · exact hn _ (ih ())
    · exact hg i
    · exact hs (Iio i) (by simpa using Cardinal.mk_Iio_lt i (by simp)) _ ih

/-- The hull also contains arbitrary infima of its members. -/
theorem sInf_mem_hull {κ : Cardinal} {g : G → B}
    (hc : ∀ D : Set B, D.Pairwise Disjoint → (∀ d ∈ D, d ≠ ⊥) → #D < κ)
    (S : Set B) (hS : S ⊆ hull κ g) : sInf S ∈ hull κ g := by
  have h : (sInf S)ᶜ ∈ hull κ g := by
    rw [compl_sInf']
    exact sSup_mem_hull hc _ (by rintro _ ⟨b, hb, rfl⟩; exact compl_mem_hull (hS hb))
  simpa using compl_mem_hull h

end TopologyByExample.OpenProblems.Solutions.ShelahWeight
