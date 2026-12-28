/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPHeights
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.WellOrderUpperSets
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# An ordinal rectangle and its upper corner

Take the product of two ordinals with different uncountable cofinalities.
In the product of the extended right order spaces keep the open-ended
rectangle and the upper corner, deleting the two sides between them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalCorner

open RankedP

/-- An ordinal with its upper endpoint, in the right order topology. -/
abbrev Axis (A : Type) := WithUpper (WithTop A)

variable {A : Type} [LinearOrder A]

/-- The extra endpoint. -/
def last (A : Type) := WithUpper.toUpper (⊤ : WithTop A)

/-- An ordinary point on a coordinate axis. -/
def atVal (a : A) : Axis A := WithUpper.toUpper (WithTop.some a)

theorem atVal_lt_last (a : A) : atVal a < last A := WithTop.coe_lt_top _

theorem atVal_lt {a b : A} : atVal a < atVal b ↔ a < b := WithTop.coe_lt_coe

theorem atVal_le {a b : A} : atVal a ≤ atVal b ↔ a ≤ b := WithTop.coe_le_coe

omit [LinearOrder A] in
theorem last_or_val (x : Axis A) : x = last A ∨ ∃ a, x = atVal a := by
  exact WithTop.recTopCoe
    (motive := fun t : WithTop A ↦ t = ⊤ ∨ ∃ a, t = WithTop.some a)
    (.inl rfl) (fun a ↦ .inr ⟨a, rfl⟩) (WithUpper.ofUpper x)

theorem axisNoetherian (A : Type) [LinearOrder A] [WellFoundedLT A] :
    NoetherianSpace (Axis A) := by
  let : WellFoundedLT (Axis A) := inferInstanceAs (WellFoundedLT (WithTop A))
  exact noetherianSpace_of_isOpen_isUpperSet fun _ h ↦ IsUpper.isUpperSet_of_isOpen h

/-- The two coordinates are either both ordinary or both endpoints. -/
abbrev Space :=
  {p : Axis OmegaOne × Axis Height // p.1 = last OmegaOne ↔ p.2 = last Height}

/-- The upper corner. -/
def corner : Space := ⟨(last _, last _), iff_of_true rfl rfl⟩

/-- Points in the rectangle. -/
def point (a : OmegaOne) (b : Height) : Space :=
  ⟨(atVal a, atVal b), iff_of_false (atVal_lt_last _).ne (atVal_lt_last _).ne⟩

theorem ne_corner (a : OmegaOne) (b : Height) : point a b ≠ corner :=
  fun h ↦ (atVal_lt_last a).ne (congrArg (fun z : Space ↦ z.val.1) h)

theorem of_ne_corner {x : Space} (hx : x ≠ corner) :
    ∃ a b, x = point a b := by
  rcases last_or_val x.val.1 with h | ⟨a, ha⟩
  · exact (hx (Subtype.ext (Prod.ext h (x.property.mp h)))).elim
  rcases last_or_val x.val.2 with h | ⟨b, hb⟩
  · exact (hx (Subtype.ext (Prod.ext (x.property.mpr h) h))).elim
  exact ⟨a, b, Subtype.ext (Prod.ext ha hb)⟩

theorem nonempty : Nonempty Space := ⟨corner⟩

theorem nontrivial : Nontrivial Space := by
  obtain ⟨b, -⟩ := bound_height (I := Empty) (mk_le_aleph0.trans aleph0_le_continuum)
    (fun i ↦ i.elim)
  exact ⟨_, _, ne_corner ⊥ b⟩

theorem noetherian : NoetherianSpace Space := by
  let := axisNoetherian OmegaOne
  let := axisNoetherian Height
  exact IsInducing.noetherianSpace (i := fun x : Space ↦ x.val) ⟨rfl⟩

/-- An open neighbourhood of the endpoint reaches the initial ordinal. -/
theorem reaches [Nonempty A] [NoMaxOrder A] {U : Set (Axis A)}
    (hu : IsOpen U) (hx : last A ∈ U) : ∃ a, atVal a ∈ U := by
  rcases IsUpper.exists_Ioi_subset_of_mem_nhds (hu.mem_nhds hx) with ⟨y, hy, hs⟩ | he
  · obtain ⟨a, rfl⟩ := (last_or_val y).resolve_left hy.ne
    obtain ⟨b, hb⟩ := exists_gt a
    exact ⟨b, hs (atVal_lt.mpr hb)⟩
  exact Nonempty.elim ‹Nonempty A› fun a ↦ ⟨a, he.symm ▸ mem_univ _⟩

theorem prod_upper {U : Set Space} (hu : IsOpen U) : IsUpperSet U := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
  intro x y hxy hx
  obtain ⟨P, Q, hp, hq, hx₁, hx₂, hs⟩ := isOpen_prod_iff.mp hw x.val.1 x.val.2 hx
  exact hs ⟨IsUpper.isUpperSet_of_isOpen hp hxy.1 hx₁,
    IsUpper.isUpperSet_of_isOpen hq hxy.2 hx₂⟩

end TopologyByExample.OrdinalCorner
