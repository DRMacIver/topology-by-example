/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Labels
import Mathlib.Tactic.Group

/-!
# Finitely many orbits of chamber pairs

Track both the parity and the label of a word corrected to have even parity.
Matching these finite data puts two pairs in the same deck orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Equiv Set Subgroup

namespace TopologyByExample.TriangleGroups

namespace Letters

open Signature

/-- Action of the first projection on the first chamber system. -/
@[expose] def one : Gamma →* first.W :=
  first.D.subtype.comp (fibre.left first_realizes.hom second_realizes.hom)

/-- Action of the second projection on the second chamber system. -/
@[expose] def two : Gamma →* second.W :=
  second.D.subtype.comp (fibre.right first_realizes.hom second_realizes.hom)

theorem even_one (g : Gamma) : first.parity (one g) = 1 := g.val.1.property

theorem even_two (g : Gamma) : second.parity (two g) = 1 := g.val.2.property

theorem projections {g : Gamma} (h : one g = 1) (k : two g = 1) : g = 1 :=
  Subtype.ext (Prod.ext (Subtype.ext h) (Subtype.ext k))

variable {t : Signature}

private def oddPart (t : Signature) (p : ℤˣ) : t.W := if p = 1 then 1 else t.s 2

private def corrected (w : t.W) : t.D :=
  ⟨w * oddPart t (t.parity w), by
    rw [MonoidHom.mem_ker, map_mul, oddPart]
    rcases Int.units_eq_one_or (t.parity w) with h | h <;> simp [h]⟩

private def data (f : t.D →* Perm (Fin 17)) (w : t.W) :=
  (t.parity w, f (corrected w))

private theorem compare {f : t.D →* Perm (Fin 17)} {w v : t.W}
    (h : data f w = data f v) : ∃ g : t.D, f g = 1 ∧ g.val * v = w := by
  obtain ⟨hp, he⟩ := Prod.mk.inj h
  refine ⟨corrected w * (corrected v)⁻¹, by rw [map_mul, map_inv, he, mul_inv_cancel], ?_⟩
  change w * oddPart t (t.parity w) * (v * oddPart t (t.parity v))⁻¹ * v = w
  rw [hp]
  group

/-- A finite family of pairs suffices up to simultaneous left translation
by the fibre product. -/
theorem transversal : ∃ S : Set (first.W × second.W), S.Finite ∧
    ∀ w, ∃ x ∈ S, ∃ g : Gamma, (one g, two g) * x = w := by
  let key (w : first.W × second.W) :=
    (data first_realizes.hom w.1, data second_realizes.hom w.2)
  let rep := Function.invFun key
  refine ⟨Set.range rep, finite_range _, fun w ↦ ⟨rep (key w), ⟨_, rfl⟩, ?_⟩⟩
  have h : key w = key (rep (key w)) := (Function.invFun_eq ⟨w, rfl⟩).symm
  obtain ⟨l, hl, hl'⟩ := compare (congrArg Prod.fst h)
  obtain ⟨r, hr, hr'⟩ := compare (congrArg Prod.snd h)
  exact ⟨⟨(l, r), hl.trans hr.symm⟩, Prod.ext hl' hr'⟩

end Letters

end TopologyByExample.TriangleGroups
