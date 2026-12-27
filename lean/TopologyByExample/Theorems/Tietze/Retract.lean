/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Theorems.Tietze.Diamond

/-!
# Collapsing one new loop with a prescribed homotopy

Add one circle to an arbitrary space. Attach a disk following the
new loop forward and a given loop in the old space backward. The
result admits a strong deformation retraction onto the old space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationMoves

/-! ## One extra loop with a prescribed homotopy

Add a new loop and attach a disk following the new loop forward and
a given old loop backward. The result is equivalently obtained by
gluing a disk by its lower arc alone.
-/

section

open Function Topology

open scoped unitInterval

namespace Extra

open Diamond

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Add one oriented circle at the chosen point. -/
abbrev Base (x : X) := WedgeAt X UnitAddCircle x 0

/-- Include the old space. -/
def old (x : X) : C(X, Base x) := ⟨WedgeAt.inl, WedgeAt.continuous_inl⟩

/-- Include the new circle. -/
def edge (x : X) : C(UnitAddCircle, Base x) := ⟨WedgeAt.inr, WedgeAt.continuous_inr⟩

theorem meet (x : X) : old x x = edge x 0 :=
  WedgeAt.inl_base.trans WedgeAt.inr_base.symm

/-- The new generator. -/
def fresh (x : X) : Path (old x x) (old x x) :=
  (turn.map (edge x).continuous).cast (meet x) (meet x)

@[simp] theorem fresh_apply (x : X) (t : I) : fresh x t = edge x (turn t) := rfl

variable {x : X} (p : Path x x)

/-- Traverse the extra edge, then the old loop in reverse. -/
def attaching := loop ((fresh x).trans (p.map (old x).continuous).symm)

@[simp] theorem attaching_upper (t : I) :
    attaching p (turn (early t)) = edge x (turn t) := by
  rw [attaching, loop_apply, trans_early, fresh_apply]

@[simp] theorem attaching_lower (t : I) :
    attaching p (turn (late (σ t))) = old x (p t) := by
  rw [attaching, loop_apply, trans_late, Path.symm_apply, comp_apply, unitInterval.symm_symm]
  rfl

/-- The space carrying the homotopy. -/
abbrev Space := ConeFamily.Single (attaching p)

/-- Include the expanded base into the new space. -/
abbrev insert : C(Base x, Space p) := ConeFamily.incl _

/-- Include the original space into the new space. -/
def incl : C(X, Space p) := (insert p).comp (old x)

/-- The characteristic map of the new cell. -/
abbrev disk : C(Diamond, Space p) := chart (attaching p)

theorem disk_upper (t : I) : disk p (upper t) = insert p (edge x (turn t)) := by
  rw [disk, ← rim_upper, chart_rim, attaching_upper]

@[simp] theorem disk_lower (t : I) : disk p (lower t) = incl p (p t) := by
  rw [disk, ← rim_lower, chart_rim, attaching_lower]
  rfl

theorem cases {P : Space p → Prop} (h : ∀ a, P (incl p a)) (d : ∀ z, P (disk p z))
    (u : Space p) : P u := by
  induction u using ConeFamily.cases _ with
  | b y =>
    have hy : y ∈ Set.range (old x) ∪ Set.range (edge x) :=
      WedgeAt.range_inl_union_range_inr.symm ▸ Set.mem_univ y
    rcases hy with ⟨a, rfl⟩ | ⟨s, rfl⟩
    · exact h a
    obtain ⟨t, rfl⟩ := turn_surjective s
    exact disk_upper p t ▸ d (upper t)
  | d j z =>
    cases j
    exact chart_cone (attaching p) z ▸ d (cone z)

theorem continuous_iff {f : Space p → Y} :
    Continuous f ↔ Continuous (f ∘ incl p) ∧ Continuous (f ∘ disk p) := by
  refine ⟨fun h ↦ ⟨h.comp (incl p).continuous, h.comp (disk p).continuous⟩, ?_⟩
  rintro ⟨hb, hd⟩
  rw [ConeFamily.continuous_iff]
  constructor
  · rw [WedgeAt.continuous_iff]
    refine ⟨hb, turn_quotient.continuous_iff.mpr ?_⟩
    convert hd.comp upper.continuous using 1
    funext t
    exact congrArg f (disk_upper p t).symm
  rintro ⟨⟩
  convert hd.comp cone.continuous using 1
  funext z
  exact congrArg f (chart_cone _ z).symm

section Paste

variable (b : C(X, Y)) (d : C(Diamond, Y)) (hd : ∀ t, d (lower t) = b (p t))

include hd in
theorem at_left : b x = d left := by simpa using (hd 0).symm

include hd in
theorem at_right : b x = d right := by simpa using (hd 1).symm

/-- The map on the extra circle dictated by the upper arc. -/
def circle := loop ((upper.map d.continuous).cast (at_left p b d hd) (at_right p b d hd))

@[simp] theorem circle_turn (t : I) : circle p b d hd (turn t) = d (upper t) :=
  loop_apply _ t

theorem agree : b x = circle p b d hd 0 := (loop_zero _).symm

/-- Restriction of a compatible pair to the space with the new edge. -/
def restrict : C(Base x, Y) :=
  ⟨WedgeAt.paste b (circle p b d hd),
    WedgeAt.continuous_paste b.continuous (circle p b d hd).continuous (agree p b d hd)⟩

@[simp] theorem restrict_old (a : X) : restrict p b d hd (old x a) = b a :=
  WedgeAt.paste_inl _ _ _

theorem restrict_edge (s : UnitAddCircle) : restrict p b d hd (edge x s) = circle p b d hd s :=
  WedgeAt.paste_inr _ _ (agree p b d hd) s

/-- Map out by prescribing compatible maps on X and the diamond. -/
def paste : C(Space p, Y) :=
  ConeFamily.paste (restrict p b d hd) (fun _ ↦ d.comp cone) (by
    intro j s
    change d (cone (0, s)) = restrict p b d hd (attaching p s)
    obtain ⟨t, rfl | rfl⟩ := arcs s
    · rw [cone_zero, rim_upper, attaching_upper, restrict_edge, circle_turn]
    rw [cone_zero, rim_lower, attaching_lower, restrict_old, hd]) (fun _ s s' ↦
      congrArg d (cone_one s s'))

@[simp] theorem paste_incl (a : X) : paste p b d hd (incl p a) = b a :=
  restrict_old _ _ _ _ _

@[simp] theorem paste_disk (z : Diamond) : paste p b d hd (disk p z) = d z := by
  obtain ⟨q, rfl⟩ := cone_onto z
  rw [disk, chart_cone]
  rfl

end Paste

end Extra

end

/-! ## The extra generator and its defining disk collapse together

Descend the vertical contraction of the diamond. The resulting strong
deformation retraction fixes the old space and extends over all further
cells attached in the old space.
-/

section

open Function Topology

open scoped unitInterval ContinuousMap

namespace Extra

open Diamond

variable {X : Type*} [TopologicalSpace X] {x : X} (p : Path x x)

/-- Collapse to the old space by the horizontal coordinate in the diamond. -/
def retract : C(Space p, X) :=
  paste p (.id _) (p.toContinuousMap.comp slot) fun t ↦
    congrArg p (slot_lower t)

@[simp] theorem retract_incl (a : X) : retract p (incl p a) = a := paste_incl _ _ _ _ _

@[simp] theorem retract_disk (z : Diamond) : retract p (disk p z) = p (slot z) :=
  paste_disk _ _ _ _ _

/-- The paths followed by the points of the disk in the collapse. -/
def track : C(Diamond, C(I, Space p)) :=
  (⟨fun z : Diamond × I ↦ disk p (slide z.2 z.1),
    (disk p).continuous.comp (continuous_slide.comp continuous_swap)⟩ :
    C(Diamond × I, Space p)).curry

/-- The collapse, as a continuous family of paths. -/
def move : C(Space p, C(I, Space p)) :=
  paste p (ContinuousMap.const'.comp (incl p)) (track p) (by
    intro t
    ext u
    change disk p (slide u (lower t)) = incl p (p t)
    rw [slide_lower, disk_lower])

@[simp] theorem move_incl (a : X) (u : I) : move p (incl p a) u = incl p a := by
  rw [move, paste_incl]
  rfl

@[simp] theorem move_disk (z : Diamond) (u : I) :
    move p (disk p z) u = disk p (slide u z) := by
  rw [move, paste_disk]
  rfl

/-- Strong deformation retraction relative to the old space. -/
def collapse :
    (ContinuousMap.id (Space p)).HomotopyRel ((incl p).comp (retract p)) (Set.range (incl p)) where
  toFun z := move p z.2 z.1
  continuous_toFun := (move p).uncurry.continuous.comp continuous_swap
  map_zero_left := by
    refine cases p (fun a ↦ move_incl p a 0) ?_
    intro z
    exact (move_disk p z 0).trans (congrArg _ (slide_zero _))
  map_one_left := by
    refine cases p (fun a ↦ ?_) (fun z ↦ ?_)
    · simpa only [ContinuousMap.comp_apply, retract_incl] using move_incl p a 1
    · change move p (disk p z) 1 = incl p (retract p (disk p z))
      rw [move_disk, slide_one, disk_lower, retract_disk]
  prop' := by
    rintro u _ ⟨a, rfl⟩
    exact move_incl p a u

/-- The homotopy equivalence preserving the old space. -/
def equivalence : X ≃ₕ Space p where
  toFun := incl p
  invFun := retract p
  left_inv := by
    have he : (retract p).comp (incl p) = .id _ := ContinuousMap.ext (retract_incl p)
    rw [he]
  right_inv := ⟨(collapse p).symm.toHomotopy⟩

/-- Carry the deformation through any family of attachments to the original space. -/
def cancel {S J : Type*} [TopologicalSpace S] (q : J → C(S, X)) :
    ConeFamily.Space (fun j ↦ (incl p).comp (q j)) ≃ₕ ConeFamily.Space q :=
  (ConeFamily.deformBase q (incl p) (retract p) (retract_incl p) ⟨(collapse p).symm⟩).symm

end Extra

end

end TopologyByExample.PresentationMoves
