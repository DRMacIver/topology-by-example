/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitBranchMarks
import TopologyByExample.Theorems.ArtinianAttachmentMarks
import TopologyByExample.Theorems.SierpinskiProduct
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion

/-!
# Removing marked cuts by a Sierpiński factor

Mark both points of each vertical line over a marked point. The
product has no cuts, and both the closed-point and the separation
tests descend to the first factor. When all self-homeomorphisms
preserve the vertical lines, control of the action also transfers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.MarkedFibres.Moving

open SierpinskiProduct

variable {X : Type*} [TopologicalSpace X] {P : X → Prop} {H D C : Prop}

private theorem closed_false (x : X) (hx : IsClosed ({x} : Set X)) :
    IsClosed ({(x, False)} : Set (X × Prop)) := by
  rw [← singleton_prod_singleton, show ({False} : Set Prop) = {True}ᶜ from by ext; simp]
  exact hx.prod isOpen_singleton_true.isClosed_compl

private theorem fst_closed {z : X × Prop} (h : IsClosed ({z} : Set (X × Prop))) :
    IsClosed ({z.1} : Set X) ∧ z.2 = False := by
  obtain ⟨x, p⟩ := z
  have hs := h.preimage (show Continuous (fun y : X ↦ (y, p)) from
    continuous_id.prodMk continuous_const)
  refine ⟨by simpa [preimage, ofPred_eq_eq_singleton] using hs, eq_false ?_⟩
  intro hp
  change p at hp
  have hl : (x, False) = (x, p) :=
    (show (x, p) ⤳ (x, False) by rw [eq_true hp]; exact specializes_true x False).mem_closed
      h (mem_singleton _)
  exact (congrArg Prod.snd hl).mpr hp

/-- Mark both levels of the Sierpiński product at each mark. -/
theorem ClosedMotion.product (f : ClosedMotion P H D C) :
    ClosedMotion (P ∘ (Prod.fst : X × Prop → X)) H D False := by
  obtain ⟨x, b, c, h₁, h₂, hb, hc, hn, hp, -⟩ := f.pair
  have : Nontrivial X := ⟨c, b, hn⟩
  obtain ⟨a, ha, hna, hA⟩ := f.high
  obtain ⟨u, hu⟩ := f.omitted
  obtain ⟨e, he, hk, hm⟩ := f.move
  have ho : IsOpen ({(a, True)} : Set (X × Prop)) := by
    rw [← singleton_prod_singleton]
    exact ha.prod isOpen_singleton_true
  refine ⟨⟨⟨(u, True), hu⟩, ⟨e.prodCongr (Homeomorph.refl Prop), ?_, fun z ↦ hk z.1,
    fun z hz he ↦ hm z.1 hz (congrArg Prod.fst he)⟩, ⟨(a, True), ho,
    fun h ↦ hna (fst_closed h).1, hA⟩, fun _ _ _ ↦ trivial,
    iff_of_true ⟨(b, False), closed_false _ hb, hp⟩ trivial, ?_, ?_, ?_⟩,
    (x, False), (b, False), (c, False), specializes_prod.mpr ⟨h₁, specializes_rfl⟩,
    specializes_prod.mpr ⟨h₂, specializes_rfl⟩, closed_false _ hb, closed_false _ hc,
    fun he ↦ hn (congrArg Prod.fst he), hp, False.elim⟩
  · intro h
    exact he (Homeomorph.ext fun x ↦ congrArg Prod.fst (DFunLike.congr_fun h (x, True)))
  · rw [← f.cwh]
    constructor
    · intro h x y z hxy hxz h₁ h₂ h₃ h₄
      exact congrArg Prod.fst (h (x, False) (y, False) (z, False)
        (specializes_prod.mpr ⟨hxy, specializes_rfl⟩) (specializes_prod.mpr ⟨hxz, specializes_rfl⟩)
        (closed_false _ h₁) h₂ (closed_false _ h₃) h₄)
    intro h x y z hxy hxz hy py hz pz
    exact Prod.ext (h _ _ _ (specializes_prod.mp hxy).1 (specializes_prod.mp hxz).1
      (fst_closed hy).1 py (fst_closed hz).1 pz)
      ((fst_closed hy).2.trans (fst_closed hz).2.symm)
  · rw [← f.kernel]
    exact ⟨fun h x hx ↦ h (x, False) (closed_false _ hx),
      fun h z hz ↦ h _ (fst_closed hz).1⟩
  refine iff_false_intro ?_
  rintro ⟨_, x, hx, -⟩
  exact ChainAttachment.product_no_cut (F := X) (Y := Prop) ⟨x, hx⟩

omit [TopologicalSpace X] in
/-- Finitely many omissions stay finite in the two-level marking. -/
theorem product_finite_omissions (h : {x | ¬P x}.Finite) :
    {z : X × Prop | ¬P z.1}.Finite :=
  (h.prod (toFinite univ)).subset fun _ hx ↦ ⟨hx, mem_univ _⟩

variable [T0Space X] [AlexandrovDiscrete X] [PreconnectedSpace X]

/-- A nonempty region of unbounded points with chain closures forces
the whole product group to act via the first factor. -/
theorem product_group (hn : ∃ x : X, Unbounded x) (hl : ∀ x : X, Unbounded x → Linear x)
    (hf : FiniteHomeomorphismGroup X) :
    FiniteHomeomorphismGroup (X × Prop) ∧
    (MarkedFibres.Controlled P → MarkedFibres.Controlled (P ∘ (Prod.fst : X × Prop → X))) := by
  have := hf.out
  refine ⟨⟨Finite.of_surjective (fun f : X ≃ₜ X ↦ f.prodCongr (Homeomorph.refl Prop))
    (fun e ↦ (vertical_action hn hl e).imp fun _ he ↦ he.symm)⟩, ?_⟩
  intro hc
  constructor
  · intro e d he hd
    obtain ⟨f, rfl⟩ := vertical_action hn hl e
    obtain ⟨g, rfl⟩ := vertical_action hn hl d
    have h := hc.1 f g (fun x ↦ he (x, True)) (fun x ↦ hd (x, True))
    exact Homeomorph.ext fun p ↦ Prod.ext (DFunLike.congr_fun h p.1) rfl
  intro e he z hz
  obtain ⟨f, rfl⟩ := vertical_action hn hl e
  exact Prod.ext (hc.2 f (fun x ↦ he (x, True)) z.1 hz) rfl

end TopologyByExample.MarkedFibres.Moving
