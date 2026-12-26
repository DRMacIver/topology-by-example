/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Isolate

/-!
# The discrete set in the extension

Apply transfinite recursion to separate the selected points in both
directions. Only the original basic sets and row table are used, so
the argument needs no interpretation of a topology in the extension.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace BasicSpace

variable {D A B U W K S F H E a c f g x y w α β γ δ κ : ZFSet.{u}}

open SpaceData

/-- The type of the witness produced at each stage of the recursion. -/
theorem isolated (h : Cores (aleph1In V) D F) (hr : Refines D) (hd : D ∈ V) (hf : F ∈ V)
    (hb : B ∈ V) (hs : Supply (aleph1In V) D F B) :
    ∃ A ∈ V, Isolated (aleph1In V) D A := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  obtain ⟨c, hc, ht⟩ := shrinks h hd hf
  obtain ⟨x, hx, _⟩ := hs.2.1 _ omega_mem_aleph1In
  obtain ⟨g, hg, hgf, hstep⟩ := exists_recursion_of_definable h1 isOrdinal_aleph1In hb hx
    (R := Isolate D B c) (by unfold Isolate; zfdef)
  have step {α} (ha : α ∈ aleph1In V) : Isolate D B c α (restrict g α) (apply g α) :=
    hstep α ha (isolate h hd hf hb hs hc ht ha (restrict_mem hg (trans h1 ha))
      (CohenSymmetry.restrict_func hgf (isOrdinal_aleph1In.isTransitive _ ha)))
  refine ⟨_, ran_mem hg, fun _ ha ↦ ?_, fun _ ha ↦
    ⟨_, mem_ran.mpr ⟨_, edge hgf ha⟩, (step ha).1⟩, fun x hx ↦ ?_⟩
  · obtain ⟨α, hα⟩ := mem_ran.mp ha
    exact hs.1 (ZFSet.pair_mem_prod.mp (hgf.1 hα)).2
  obtain ⟨α, he⟩ := mem_ran.mp hx
  obtain ⟨ha, hxb⟩ := ZFSet.pair_mem_prod.mp (hgf.1 he)
  obtain ⟨U, hu, hxU, hearly⟩ := (step ha).2.1
  have ex := apply_eq_of_mem (isFunction_of_isFunc hgf) he
  rw [ex] at hxU
  have hx' := hs.1 hxb
  obtain ⟨W, hw, hxw, hw₁, hw₂⟩ := hr _ hu _ (apply_mem_codomain ht.1 hx') x hxU (ht.2 _ hx').1
  refine ⟨W, hw, hxw, fun y hy hyw ↦ ?_⟩
  obtain ⟨β, he'⟩ := mem_ran.mp hy
  obtain ⟨hβ, hyb⟩ := ZFSet.pair_mem_prod.mp (hgf.1 he')
  rcases (isOrdinal_aleph1In.mem ha).mem_trichotomous (isOrdinal_aleph1In.mem hβ)
    with hlt | rfl | hlt
  · have hlate := (step hβ).2.2 _ hlt _ hxb (pair_mem_restrict.mpr ⟨he, hlt⟩)
      _ (apply_mem_codomain ht.1 hx') (edge ht.1 hx')
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) he'] at hlate
    exact (hlate (hw₂ hyw)).elim
  · exact (isFunction_of_isFunc hgf).2 _ _ _ he he'
  exact (hearly β hlt _ hyb (pair_mem_restrict.mpr ⟨he', hlt⟩) (hw₁ hyw)).elim

/-- The forcing conclusion in terms of ground-model basic sets. -/
theorem discrete {M : CTM.{u}} {T : SpaceData M.carrier} {i : ZFSet.{u}}
    {N : CTM.{u}} (he : aleph1In N.carrier = aleph1In M.carrier)
    (hd : D ∈ N.carrier) (hf : F ∈ N.carrier)
    (h : Cores (aleph1In M.carrier) D F) (hr : Refines D)
    (hcore : ∀ α ∈ aleph1In M.carrier, ∀ x ∈ aleph1In M.carrier,
      T.InCore i α x → ZFSet.pair α x ∈ F)
    (hsmall : ∀ s ∈ sections M.carrier, ZFSet.pair i s ∈ T.ideal →
      Tiny (aleph1In M.carrier) D F s)
    (hb : T.LargeSmall N.carrier i) :
    ∃ A ∈ N.carrier, Isolated (aleph1In M.carrier) D A := by
  have := N.model
  obtain ⟨B, hb, hsb, ht, hu⟩ := hb
  have hs : Supply (aleph1In M.carrier) D F B := by
    refine ⟨hsb, fun α ha ↦ ?_, fun α ha ↦ ?_⟩
    · obtain ⟨x, hx, h⟩ := ht _ ha
      exact ⟨x, hx, hcore _ ha _ (hsb hx) h⟩
    have ha' : α ∈ aleph1In N.carrier := he.symm ▸ ha
    have hav := trans aleph1In_mem ha'
    have hint := inter_mem hb hav
    obtain ⟨s, hs, hp, hsub⟩ := hu _ hint (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
      (isCountableIn_of_subset hint hav (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
        (isCountableIn_of_mem_aleph1In ha'))
    obtain ⟨β, hβ, hs'⟩ := hsmall s hs hp
    refine ⟨β, hβ, fun x hx h ↦ ?_⟩
    obtain ⟨U, hU, hxU, hh⟩ := hs' _ hx h
    exact ⟨U, hU, hxU, fun _ hy h ↦ hh _ hy (hsub h)⟩
  rw [← he] at hs h ⊢
  exact isolated h hr hd hf hb hs

end BasicSpace

end TopologyByExample.Forcing.ENS
