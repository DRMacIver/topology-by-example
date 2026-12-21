/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Homotopy.Contractible

/-!
# A compact extension with a separate path component

Keep the original copy open. A neighbourhood of an added ultrafilter
can exclude a compact set and can test membership of an open set in
the filter. A further point belongs to every open set meeting the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A compact extension by a copy of the ultrafilters and a generic point
of the remainder. -/
inductive Envelope (X : Type)
  | old (x : X)
  | added (u : Ultrafilter X)
  | tip

namespace Envelope

variable {X : Type} [TopologicalSpace X]

/-- Extend an open set by all ultrafilters containing it and by the tip. -/
def test (U : Set X) : Set (Envelope X) := {z | match z with
  | old x => x ∈ U
  | added u => U ∈ u
  | tip => True}

/-- Three types of subbasic opens. -/
inductive Subbasic : Set (Envelope X) → Prop
  | orig (U : Set X) (h : IsOpen U) : Subbasic (old '' U)
  | avoid (K : Set X) (h : IsCompact K) : Subbasic (old '' K)ᶜ
  | check (U : Set X) (h : IsOpen U) : Subbasic (test U)

instance : TopologicalSpace (Envelope X) := generateFrom {s | Subbasic s}

/-- The set of added points. -/
def rest (X : Type) : Set (Envelope X) := (range old)ᶜ

end Envelope

end TopologyByExample
