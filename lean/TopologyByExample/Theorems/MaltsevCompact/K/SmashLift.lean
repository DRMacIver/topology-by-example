/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Smash
public import TopologyByExample.Theorems.MaltsevCompact.K.Union

/-!
# Descending reduced classes from a product to a smash product

Vanishing on the two coordinate axes gives vanishing on their union
because either axis retracts onto their intersection. Excision now
descends the class. The two-axis injectivity lemma gives uniqueness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped OnePoint

variable {G : Type} [Group G] {X Y Z : Base G}

variable {V W U : Type}
  [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
  [NormedAddCommGroup W] [NormedSpace ℂ W] [FiniteDimensional ℂ W]
  [NormedAddCommGroup U] [NormedSpace ℂ U] [FiniteDimensional ℂ U]

namespace Smash

variable (X) (χ : G →* Circle)

variable {X χ}

theorem lift [Finite G] (e : (V × W) ≃L[ℂ] U)
    {a : K₀ ((X.prod (cap χ V)).prod (cap χ W))}
    (hl : pull (left X χ V W) a = 0) (hr : pull (right X χ V W) a = 0) :
    ∃ b, pull (collapse X χ e) b = a ∧ pull (infinity X χ U) b = 0 := by
  let D := Base.Piece.union (left X χ V W) (right X χ V W)
  have ha : pull D.incl a = 0 := by
    let s := (infinity X χ W).comp (X.fst (cap χ V))
    let t := (infinity X χ V).comp (X.fst (cap χ V))
    apply Base.Piece.vanish_union _ _ _ _ s t (fun _ ↦ rfl) _ hl hr
    · exact fun _ _ h ↦ congrArg (fun x ↦ (x.1.1,x.2)) h
    · exact fun _ _ h ↦ congrArg Prod.fst h
    · exact fun _ _ h ↦ Prod.ext rfl (congrArg (fun x ↦ x.1.2) h)
  have hc : Cover (collapse X χ e) (infinity X χ U) := fun y ↦ .inl (onto X χ e y)
  refine hc.excision ?_ D.incl Subtype.val_injective ?_ ha
  · rintro ⟨⟨x,v⟩,w⟩ ⟨⟨y,u⟩,t⟩ h
    obtain rfl : x = y := congrArg Prod.fst h
    have he : join e.toHomeomorph (v,w) = join e.toHomeomorph (u,t) := congrArg Prod.snd h
    rcases join_eq _ _ _ he with he | he
    · exact .inl (congrArg (fun q ↦ ((x,q.1),q.2)) he)
    · exact .inr ⟨x, Prod.ext rfl he⟩
  · rintro ⟨⟨x,v⟩,w⟩ y h
    have he : join e.toHomeomorph (v,w) = ∞ := congrArg Prod.snd h
    refine ⟨⟨((x,v),w), ?_⟩, rfl⟩
    rcases (join_infty _ _).mp he with hv | hw
    · exact .inl ⟨(x,w), congrArg (fun a ↦ ((x,a),w)) hv.symm⟩
    · exact .inr ⟨(x,v), congrArg (fun a ↦ ((x,v),a)) hw.symm⟩

theorem pull_left (e : (V × W) ≃L[ℂ] U) (q : K₀ (X.prod (cap χ U))) :
    pull (left X χ V W) (pull (collapse X χ e) q) =
      pull (X.fst (cap χ W)) (pull (infinity X χ U) q) := by
  rw [← pull_comp, ← pull_comp]
  exact congrArg (fun f ↦ pull f q) (Base.Map.ext fun _ ↦ rfl)

theorem pull_right (e : (V × W) ≃L[ℂ] U) (q : K₀ (X.prod (cap χ U))) :
    pull (right X χ V W) (pull (collapse X χ e) q) =
      pull (X.fst (cap χ V)) (pull (infinity X χ U) q) := by
  rw [← pull_comp, ← pull_comp]
  exact congrArg (fun f ↦ pull f q) (Base.Map.ext fun p ↦ Prod.ext rfl
    (join_snd e.toHomeomorph p.2))

theorem pull_zero (e : (V × W) ≃L[ℂ] U) (q : K₀ (X.prod (cap χ U))) :
    pull (origin X χ V) (pull (origin (X.prod (cap χ V)) χ W)
      (pull (collapse X χ e) q)) = pull (origin X χ U) q := by
  rw [← pull_comp, ← pull_comp]
  exact congrArg (fun f ↦ pull f q) (Base.Map.ext fun _ ↦ Prod.ext rfl
    (congrArg OnePoint.some (map_zero e)))

end Smash

end TopologyByExample.MaltsevCompact.K
