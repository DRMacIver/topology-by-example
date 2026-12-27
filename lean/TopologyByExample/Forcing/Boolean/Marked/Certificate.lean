/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Transport
public import TopologyByExample.Forcing.Boolean.Marked.Ground
public import TopologyByExample.Forcing.Boolean.Marked.Question

/-!
# Which facts about marked names survive?

Replacing the target names by forced equals has no effect on the
answers. This separates a change of codes from the substantive
issue of absoluteness between models.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Marked

open ZFSet

open CategoryTheory ForcingPoset Joint

variable {M N : CTM.{u}} {X Y : Marked M} {Z : Marked N}

theorem translate_request (h : M.carrier ⊆ N.carrier) (f : (over h).obj X ⟶ Z)
    (q : Question X.Label) :
    (Request.transport (h := h) f.base (X.request q)).value =
      (Z.request (q.map f.labels)).value := by
  apply eq_of_point
  intro H hh
  rw [Request.point_value _ hh, Request.point_value _ hh, Request.holds_iff, Request.holds_iff]
  have he : val H ∘ (f.base.mapName ∘ (X.request q).env) =
      val H ∘ (Z.request (q.map f.labels)).env := by
    funext n
    refine (f.base.val_mapName ((X.request q).name n)).trans ?_
    have ha : X.resolve (q.env n) = ((over h).obj X).resolve (q.env n) := by
      cases q.env n <;> rfl
    exact (congrArg (val (f.base.preimage H)) ha).trans (f.eval_resolve hh _)
  exact iff_of_eq (congrArg (Realize _ (X.request q).signed) he)

theorem translate_certificate (h : M.carrier ⊆ N.carrier) (f : (over h).obj X ⟶ Z)
    (qs : List (Question X.Label)) :
    value ((qs.map X.request).map (Request.transport (h := h) f.base)) =
      Z.certificate (qs.map (Question.map f.labels)) := by
  induction qs with
  | nil => rfl
  | cons q qs ih => exact congrArg₂ (· ⊓ ·) (translate_request h f q) ih

/-- Bounded questions survive arbitrary complete embeddings and
enlargements of the ground. -/
theorem certificate_delta0 (h : M.carrier ⊆ N.carrier) (f : (over h).obj X ⟶ Z)
    (qs : List (Question X.Label)) (hb : ∀ q ∈ qs, ZFFormula.IsDelta0Formula q.formula) :
    CompleteEmbedding.transport (h := h) f.base (X.certificate qs) =
      Z.certificate (qs.map (Question.map f.labels)) := by
  refine Eq.trans ?_ (translate_certificate h f qs)
  apply transport_value_delta0
  intro r hr
  obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hr
  exact hb q hq

/-- In particular, relabelling along any marked arrow preserves
joint certificates for bounded questions. -/
theorem Hom.certificate_delta0 (f : X ⟶ Y) (qs : List (Question X.Label))
    (hb : ∀ q ∈ qs, ZFFormula.IsDelta0Formula q.formula) :
    f.base.internalHom (X.certificate qs) = Y.certificate (qs.map (Question.map f.labels)) :=
  Marked.certificate_delta0 (X := X) (Set.Subset.refl M.carrier) f qs hb

/-- In the same ground, all questions survive a change of dense
presentation, even if the target uses different codes. -/
theorem Hom.certificate_dense (f : X ⟶ Y) (hf : f.base.RegularDense)
    (qs : List (Question X.Label)) :
    f.base.internalHom (X.certificate qs) = Y.certificate (qs.map (Question.map f.labels)) :=
  (map_value (qs.map X.request) hf).trans
    (translate_certificate (X := X) (Set.Subset.refl M.carrier) f qs)

theorem certificate_boolean (X : Marked M) (qs : List (Question X.Label)) :
    X.poset.booleanEmbedding.internalHom (X.certificate qs) =
      ((boolean M).obj X).certificate qs := by
  have h := Hom.certificate_dense ((unit M).app X) (unit_dense M X).regularDense qs
  have he : qs.map (Question.map (@id X.Label)) = qs := by
    have hi : Question.map (@id X.Label) = id := by
      funext q
      simp [Question.map]
    rw [hi, List.map_id]
  exact h.trans (congrArg ((boolean M).obj X).certificate he)

end TopologyByExample.Forcing.Marked
