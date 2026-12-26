/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Suborder

/-!
# Regular open values and their projections

A value is stored as the set of actual conditions forcing it.
For any family of conditions the same density test gives its join
at the current cut and its least Boolean cover at a smaller cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureCuts

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r s t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

/-- Some member of the family is compatible with the condition. -/
def Over (Q : ForcingPoset V) (p A : ZFSet.{u}) : Prop := ∃ a ∈ A, Q.Compat p a

/-- The least Boolean cover in a complete suborder. The same expression with
both orders equal takes the regular open hull of an arbitrary family. -/
def cover (P Q : ForcingPoset V) (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∀ q ∈ P.P, P.Le q p → Over Q q A) P.P

/-- The Boolean value of a single condition at a cut. -/
def shadow (P Q : ForcingPoset V) (a : ZFSet.{u}) := cover P Q {a}

/-- A regular open set. Membership in the ground model is kept separate
so the same property applies to old values in a new completion. -/
structure Value (P : ForcingPoset V) (A : ZFSet.{u}) : Prop where
  /-- Members are conditions. -/
  sub : A ⊆ P.P
  /-- Stronger conditions suffice. -/
  down : ∀ ⦃p q⦄, P.Le p q → q ∈ A → p ∈ A
  /-- Predensity implies membership. -/
  closed : cover P P A ⊆ A

/-- Compatibility with a family is definable. -/
theorem def_over (Q : ForcingPoset V) : Definable2 V (Over Q) := by
  unfold Over
  zfdef [def_compat Q]

/-- Membership in the projected value. -/
theorem mem_cover : p ∈ cover P Q A ↔ p ∈ P.P ∧ ∀ q ∈ P.P, P.Le q p → Over Q q A :=
  ZFSet.mem_sep

/-- Membership in a shadow is precisely reduction. -/
theorem mem_shadow : p ∈ shadow P Q a ↔ p ∈ P.P ∧ Reduces P Q p a := by
  simp only [shadow, mem_cover, Over, ZFSet.mem_singleton, exists_eq_left, Reduces]

/-- Projection remains inside the universe. -/
theorem cover_mem (P Q : ForcingPoset V) (ha : A ∈ V) : cover P Q A ∈ V := by
  have hp := P.P_mem
  exact sep_mem_of_definable (by zfdef [definable_le P, def_over Q]) hp

/-- A principal Boolean projection belongs to the universe. -/
theorem shadow_mem (P Q : ForcingPoset V) (ha : a ∈ V) : shadow P Q a ∈ V :=
  cover_mem P Q (singleton_mem ha)

/-- Weakening preserves compatibility with a family. -/
theorem Over.weaken (ho : Over Q p A) (hl : Q.Le p q) : Over Q q A := by
  obtain ⟨a, ha, r, hr, hrp, hra⟩ := ho
  exact ⟨_, ha, _, hr, hrp.trans hl, hra⟩

/-- A family meets its own hull. -/
theorem into_cover (h : A ⊆ P.P) : A ⊆ cover P P A :=
  fun _ hp ↦ mem_cover.mpr ⟨h hp, fun q hq hl ↦ ⟨_, hp, q, hq, .refl hq, hl⟩⟩

/-- The hull is monotone. -/
theorem cover_mono (P Q : ForcingPoset V) (hs : A ⊆ B) : cover P Q A ⊆ cover P Q B := by
  intro p hp
  obtain ⟨hp, h⟩ := mem_cover.mp hp
  refine mem_cover.mpr ⟨hp, fun q hq hl ↦ ?_⟩
  obtain ⟨a, ha, hc⟩ := h _ hq hl
  exact ⟨_, hs ha, hc⟩

/-- A shadow of a member is below the projection. -/
theorem shadow_sub (P Q : ForcingPoset V) (ha : a ∈ A) : shadow P Q a ⊆ cover P Q A :=
  cover_mono P Q fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ ha

/-- Every condition is in its own shadow. -/
theorem self_shadow (ha : a ∈ P.P) : a ∈ shadow P P a :=
  mem_shadow.mpr ⟨ha, fun _ hp hl ↦ ⟨_, hp, .refl hp, hl⟩⟩

/-- Principal values are monotone in the condition. -/
theorem shadow_mono (P : ForcingPoset V) (hl : Q.Le a b) : shadow P Q a ⊆ shadow P Q b :=
  fun _ hp ↦ mem_shadow.mpr ⟨(mem_shadow.mp hp).1, (mem_shadow.mp hp).2.weaken hl⟩

namespace Value

/-- The top value. -/
theorem top (P : ForcingPoset V) : Value P P.P :=
  ⟨fun _ h ↦ h, fun _ _ h _ ↦ h.mem_left, ZFSet.sep_subset⟩

/-- Finite meets are actual intersections. -/
theorem inter (ha : Value P A) (hb : Value P B) : Value P (A ∩ B) :=
  ⟨fun _ h ↦ ha.sub (ZFSet.mem_inter.mp h).1,
   fun _ _ hl h ↦ ZFSet.mem_inter.mpr ⟨ha.down hl (ZFSet.mem_inter.mp h).1,
     hb.down hl (ZFSet.mem_inter.mp h).2⟩,
   fun _ h ↦ ZFSet.mem_inter.mpr
     ⟨ha.closed (cover_mono P P (fun _ h ↦ (ZFSet.mem_inter.mp h).1) h),
      hb.closed (cover_mono P P (fun _ h ↦ (ZFSet.mem_inter.mp h).2) h)⟩⟩

/-- An old value is still regular open. -/
theorem later (ha : Value P A) (hw : V ⊆ W) : Value (later P hw) A :=
  ⟨ha.sub, ha.down, ha.closed⟩

/-- The hull of a regular open set is itself. -/
theorem eq (ha : Value P A) : cover P P A = A := by
  ext x
  exact ⟨fun h ↦ ha.closed h, fun h ↦ into_cover ha.sub h⟩

/-- A value contains the principal values of its elements. -/
theorem contains (ha : Value P A) (hp : p ∈ A) : shadow P P p ⊆ A :=
  fun _ hx ↦ ha.closed (shadow_sub _ _ hp hx)

/-- Density of members of the value below a condition suffices. -/
theorem dense (ha : Value P A) (hp : p ∈ P.P)
    (hd : ∀ q ∈ P.P, P.Le q p → ∃ r ∈ A, P.Le r q) : p ∈ A := by
  refine ha.closed (mem_cover.mpr ⟨hp, fun q hq hl ↦ ?_⟩)
  obtain ⟨r, hr, hle⟩ := hd _ hq hl
  exact ⟨_, hr, _, ha.sub hr, hle, .refl (ha.sub hr)⟩

end Value

namespace Cut

/-- Covers are regular open. -/
theorem value (h : Cut P Q) (A : ZFSet.{u}) : Value P (cover P Q A) := by
  refine ⟨ZFSet.sep_subset, fun _ _ hl hx ↦ mem_cover.mpr
    ⟨hl.mem_left, fun _ hr hrp ↦ (mem_cover.mp hx).2 _ hr (hrp.trans hl)⟩, ?_⟩
  intro p hp
  obtain ⟨hp, hv⟩ := mem_cover.mp hp
  refine mem_cover.mpr ⟨hp, fun q hq hl ↦ ?_⟩
  obtain ⟨a, ha, r, hr, hrq, hra⟩ := hv _ hq hl
  exact ((mem_cover.mp ha).2 _ hr hra).weaken (h.mono hrq)

/-- A principal projection is regular open. -/
theorem principal (h : Cut P Q) (a : ZFSet.{u}) : Value P (shadow P Q a) := h.value _

end Cut

end TopologyByExample.Forcing.CaptureCuts
