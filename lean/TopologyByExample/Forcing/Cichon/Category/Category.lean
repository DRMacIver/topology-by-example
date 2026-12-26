/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Ground
public import TopologyByExample.Forcing.Cichon.Category.Ideal
public import TopologyByExample.Forcing.Cichon.Category.SequentialConverse
public import TopologyByExample.Forcing.Cichon.Diagram.Separation

/-!
# The category endpoints of Cichoń's diagram

The membership relation uses all extensional meagre predicates on names
for Baire reals. Its covering number is the right endpoint for eventual
difference. Its uniformity number, the least size of a nonmeagre family,
is the left endpoint. The converse comparison for covering uses ccc.
The directions needed for the forcing construction hold in every complete
Boolean algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open Cardinal Preparation BooleanRelation

variable {B : Type u} [CompleteBooleanAlgebra B] {κ : Cardinal.{u}}

namespace BooleanCategory

theorem covering (h : Minimum (@rel B _ 3) κ) : Minimum (@membership B _) κ :=
  (code_covering h).transfer codes_to_sets sets_to_codes

theorem uniformity (hκ : ℵ₀ ≤ κ) (h : Minimum (dual (@rel B _ 3)) κ) :
    Minimum (dual (@membership B _)) κ :=
  (code_uniformity hκ h).transfer sets_to_codes.dual codes_to_sets.dual

/-- The covering number of the meagre ideal agrees with the dominating
number for eventual difference. -/
theorem covering_iff (hc : BooleanCCC B) (hκ : ℵ₀ ≤ κ) :
    Minimum (@membership B _) κ ↔ Minimum (@rel B _ 3) κ :=
  ⟨fun h => (h.transfer sets_to_codes codes_to_sets).from_sequential hc hκ
    meagre_from_disagreement disagreement_from_meagre, covering⟩

/-- The uniformity number of the meagre ideal agrees with the unbounding
number for eventual difference. -/
theorem uniformity_iff (hκ : ℵ₀ ≤ κ) :
    Minimum (dual (@membership B _)) κ ↔ Minimum (dual (@rel B _ 3)) κ :=
  ⟨fun h => (h.transfer codes_to_sets.dual sets_to_codes.dual).from_dual_sequential hκ
    meagre_from_disagreement disagreement_from_meagre, uniformity hκ⟩

end BooleanCategory

namespace Cichon.Forces

variable {p : Thinning.Targets.{u} 4}

open BooleanCategory

/-- The forced covering number of the meagre ideal of Baire space. -/
theorem covMeagre (h : Forces B p) : Minimum (@membership B _) (p.d 3) :=
  covering (h.right 3)

/-- The forced least size of a nonmeagre set of Baire reals. -/
theorem nonMeagre (h : Forces B p) : Minimum (dual (@membership B _)) (p.b 3) :=
  uniformity (p.uncountable 3).le (h.left 3)

end Cichon.Forces

end TopologyByExample.Forcing
