/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitHidden
public import TopologyByExample.Theorems.ArtinianMarkedMotionExtension
public import TopologyByExample.Theorems.ArtinianIsolatedSpurs
import TopologyByExample.Theorems.ArtinianMarkedLayers
import TopologyByExample.Theorems.ArtinianAttachmentDimension

/-!
# Omitting all closed points from a moving marking

The omitted set changes by only finitely many points. On a compact
quotient every point specialises to an omitted point, so large
fibres suffice for pseudonormality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

universe u

open InfiniteBase

variable {X : Type u} [TopologicalSpace X] {P : X → Prop} {A B H D C : Prop}

/-- Erase every closed point. -/
@[expose] def eraseClosed (P : X → Prop) (x : X) : Prop := P x ∧ ¬IsClosed ({x} : Set X)

theorem Marks.escape [CompactSpace X] [T0Space X] (h : Marks P A False H D C) :
    Escapes P := by
  intro x
  obtain ⟨y, hy, hc⟩ := (isClosed_closure (s := {x})).exists_closed_singleton
    ⟨x, subset_closure (mem_singleton _)⟩
  exact ⟨y, specializes_iff_mem_closure.mpr hy, fun hp ↦ h.closed.mp ⟨y, hc, hp⟩⟩

private theorem erase_finite [ArtinianSpace X] (P : X → Prop) :
    {x | ¬eraseClosed P x}.Finite ↔ {x | ¬P x}.Finite := by
  constructor
  · exact fun h ↦ h.subset fun _ hx k ↦ hx k.1
  intro h
  apply (h.union (finite_ends X)).subset
  intro x hx
  exact or_iff_not_imp_left.mpr fun k ↦ Or.inr (by_contra fun hc ↦ hx ⟨not_not.mp k, hc⟩)

private theorem erase_marks [HasClosedPoint X]
    (hm : ∃ e : X ≃ₜ X, e ≠ Homeomorph.refl X ∧
      (∀ x, P (e x) ↔ P x) ∧ ∀ x, P x → e x ≠ x)
    (ho : ∃ x : X, IsOpen ({x} : Set X) ∧ ¬ IsClosed ({x} : Set X) ∧ (A → P x))
    (hi : ∀ x : X, IsOpen ({x} : Set X) → P x → A)
    (hc : (PreconnectedSpace X ∧ ∃ x : X, ¬ IsPreconnected ({x}ᶜ : Set X) ∧ eraseClosed P x)
      ↔ C) : Marks (eraseClosed P) A False True False C := by
  obtain ⟨b, hb⟩ := HasClosedPoint.exists_isClosed (X := X)
  obtain ⟨e, he, hp, hf⟩ := hm
  obtain ⟨x, hx, hn, hpx⟩ := ho
  refine ⟨⟨b, fun h ↦ h.2 hb⟩, ⟨e, he, ?_, fun y h ↦ hf _ h.1⟩,
    ⟨x, hx, hn, fun h ↦ ⟨hpx h, hn⟩⟩, fun y hy h ↦ hi y hy h.1,
    iff_false_intro ?_, iff_true_intro ?_, iff_false_intro ?_, hc⟩
  · exact fun y ↦ and_congr (hp y) (not_congr (endpoint_image e y).2)
  · rintro ⟨z, hz, h⟩
    exact h.2 hz
  · exact fun _ _ _ _ _ h k _ _ ↦ (k.2 h).elim
  exact fun h ↦ (h b hb).2 hb

variable [ArtinianSpace X] [T0Space X] [PreconnectedSpace X] [Infinite X]

omit [T0Space X] in
/-- Removing closed marks preserves the motion and changes only
finitely many omissions. Isolated marks can also be omitted. -/
theorem Marks.erase [HasClosedPoint X] (h : Marks P A B H D False) :
    Marks (eraseClosed P) A False True False False ∧
    Marks (hidden (eraseClosed P)) False False True False False ∧
    ({x | ¬eraseClosed P x}.Finite ↔ {x | ¬P x}.Finite) ∧
    ({x | ¬hidden (eraseClosed P) x}.Finite ↔ {x | ¬P x}.Finite) := by
  have he : Marks (eraseClosed P) A False True False False :=
    erase_marks h.move h.high h.opens (iff_false_intro (by
      rintro ⟨hpc, x, hx, hp⟩
      exact h.cuts.mp ⟨hpc, x, hx, hp.1⟩))
  obtain ⟨hf, hs, _⟩ := he.hide False.elim
  exact ⟨he, hf, erase_finite P, hs.trans (erase_finite P)⟩

open ChainAttachment

/-- Attach a finite chain at each closed point, connecting it at its
first position. This leaves an isolated cut marked even after every
closed point is omitted. -/
theorem Marks.spurs (h : Marks P A True H D C) :
    ∃ (E : Type u) (_ : TopologicalSpace E), Agreement E X ∧ HasClosedPoint E ∧
      ¬ExtremallyDisconnected E ∧ ¬CollectionwiseHausdorffSpace E ∧
      (DimAtMostOneSpace E ↔ DimAtMostOneSpace X) ∧
      ∃ Q : E → Prop, Marks Q True False True False True ∧
        ({z | ¬Q z}.Finite ↔ {x | ¬P x}.Finite) := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have : Finite (closedPoints X) := finite_closed
  let a := (Subtype.val : closedPoints X → X)
  obtain ⟨n, hi⟩ := exists_fork_length (a := a) (fun i ↦ i.property)
  let m : Fin (n + 2 + 1) := 0
  have hm : m < ⊤ := by change 0 < n + 2; omega
  let E := ChainAttachment a m
  let R := P ∘ (project : E → X)
  have h₁ (i j : closedPoints X) (h : a i ⤳ a j) : i = j :=
    Subtype.ext (show a j = a i from h.mem_closed i.property (mem_singleton _)).symm
  have h₂ (f : X ≃ₜ X) : ∃ s : Equiv.Perm (closedPoints X), ∀ i, f (a i) = a (s i) :=
    ⟨closedPerm f, fun _ ↦ rfl⟩
  obtain ⟨x, hx, hp⟩ := h.closed.mpr trivial
  let i : closedPoints X := ⟨x, hx⟩
  have hc : IsClosed ({old x} : Set E) := old_isClosed.mpr hx
  have ht : IsClosed ({arm i ⊤} : Set E) := arm_isClosed.mpr ⟨rfl, hm⟩
  have ho : IsOpen ({arm i m} : Set E) := by
    simpa [m, show Iic (0 : Fin (n + 2 + 1)) = {0} by ext; simp] using
      open_segment (a := a) (m := m) i 0
  have hn : ¬IsClosed ({arm i m} : Set E) := fun h ↦ hm.ne (arm_isClosed.mp h).1
  have : HasClosedPoint E := ⟨old x, hc⟩
  obtain ⟨g, he⟩ := attached hi h₁ h₂ h
  refine ⟨E, inferInstance, agreement hi h₁ h₂, inferInstance, ?_, ?_, ?_,
    eraseClosed R, ?_, (erase_finite R).trans ⟨?_, g.finite⟩⟩
  · intro h
    exact InfiniteBase.no_clopen x ⟨hx, isolated_mark (a := a) (m := m) i⟩
  · intro h
    have hid : IndiscreteFibres (fun _ ↦ 1) (id : E → E) :=
      ⟨IsInducing.id, surjective_id, fun y ↦ mk_singleton y⟩
    have hd := hid.collectionwiseHausdorff_iff.mp h _ _ _ (below i (le_refl m))
      (arm_spec.mpr ⟨rfl, le_top⟩) hc rfl ht rfl
    contradiction
  · have hd : Pairwise fun i j ↦ Disjoint (closure {a i}) (closure {a j}) := by
      intro j k hj
      rw [(show IsClosed ({a j} : Set X) from j.property).closure_eq,
        (show IsClosed ({a k} : Set X) from k.property).closure_eq]
      exact disjoint_singleton.mpr fun he ↦ hj (Subtype.ext he)
    have hu (j : closedPoints X) : UltraconnectedSpace (closure {a j}) := by
      rw [(show IsClosed ({a j} : Set X) from j.property).closure_eq]
      infer_instance
    have hd' := dimension_iff_of_marks (m := m) hd hu (le_refl 1)
    exact ⟨fun h ↦ ⟨hd'.mp h.out⟩, fun h ↦ ⟨hd'.mpr h.out⟩⟩
  · exact erase_marks he ⟨arm i m, ho, hn, fun _ ↦ hp⟩ (fun _ _ _ ↦ trivial)
      (iff_true_intro ⟨preconnected, arm i m, puncture_arm i rfl hm, hp, hn⟩)
  exact fun h ↦ by_contra fun hn ↦ (g.infinite hn) h

end TopologyByExample.MarkedFibres.Moving
