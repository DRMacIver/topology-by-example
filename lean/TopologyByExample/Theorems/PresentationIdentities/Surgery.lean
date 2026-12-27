/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationIdentities.Expansion
import Mathlib.Tactic.Abel

/-!
# Reduction of closed diagrams

Oppositely oriented faces paired at a common position can be removed
without changing the signed count or destroying the cochain condition.
Consequently the absence of nonempty reduced diagrams implies injectivity
of the Fox boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology.Identities

/-! ## Opposite copies of a relator

When two paired darts use exactly the same original occurrence, their
faces are oppositely oriented copies of the same relator at the same
base point. Pairing corresponding positions of the two copies reverses
all labels and endpoints.
-/

section

open Function

variable {I J G S : Type} {W : J → List (I × Bool)}
  {F : Faces W G S} {E : F.Dart → F.Dart}

/-- Letter at an original position, with the original sign. -/
def Location.symbol (x : Location W) : I × Bool := (W x.1).get x.2

/-- Prefix product, omitting the left translation by the base point. -/
def Location.prefix [Group G] (a : I → G) (b : Bool) (x : Location W) : G :=
  ((List.ofFn fun k ↦ image a ((W x.1).get k)).take (beginAt b x.2)).prod

namespace Faces

theorem letter_eq (d : F.Dart) :
    F.letter d = orient (F.pos d.1) (Location.symbol (F.location d)) := rfl

variable [Group G] {a : I → G}

theorem node_eq (d : F.Dart) : F.node a d =
    F.base d.1 * Location.prefix a (F.pos d.1) (F.location d) := rfl

theorem node_next_eq (h : Kills a W) (d : F.Dart) : F.node a (F.next d) =
    F.base d.1 * Location.prefix a (!(F.pos d.1)) (F.location d) := by
  have he := (product_image a (W (F.index d.1))).trans (h _)
  rw [node, next, mark_turn _ _ he]
  rfl

end Faces

/-- Two faces joined at the same original occurrence with opposite signs
and equal group coordinates. -/
structure Fold (F : Faces W G S) (E : F.Dart → F.Dart) where
  /-- One of the two faces. -/
  s : S
  /-- The other face. -/
  t : S
  ne : s ≠ t
  index : F.index s = F.index t
  pos : F.pos t = !(F.pos s)
  base : F.base t = F.base s
  /-- Position at which the two faces meet. -/
  atPos : F.Pos s
  gluing : E ⟨s, atPos⟩ = ⟨t, finCongr (congrArg (fun j ↦ (W j).length) index) atPos⟩

theorem ClosedDiagram.fold [Group G] {a : I → G} (D : ClosedDiagram a F E)
    (h : Kills a W) (d : F.Dart) (he : F.location (E d) = F.location d) : Nonempty (Fold F E) := by
  have hi : F.index d.1 = F.index (E d).1 := congrArg Sigma.fst he.symm
  have hp : F.pos (E d).1 = !(F.pos d.1) := by
    have ho := D.opposite d
    rw [Faces.letter_eq, Faces.letter_eq d, he] at ho
    by_contra hne
    have : F.pos (E d).1 = F.pos d.1 := by
      revert hne
      cases F.pos (E d).1 <;> cases F.pos d.1 <;> decide
    rw [this] at ho
    exact flip_ne _ ho.symm
  have hb := D.reverse d
  rw [Faces.node_eq, Faces.node_next_eq h, hp, he] at hb
  have hd : d.1 ≠ (E d).1 := by
    intro hh
    rw [hh] at hp
    revert hp
    cases F.pos (E d).1 <;> decide
  refine ⟨⟨_, _, hd, hi, hp, mul_right_cancel hb, d.2, ?_⟩⟩
  exact congrArg (Sigma.mk (E d).1) (Fin.ext (congrArg (fun z : Location W ↦ z.2.val) he))

namespace Fold

variable (B : Fold F E)

/-- Identity on the positions of a relator, viewed as positions in its
oppositely oriented copy. -/
def shift : F.Pos B.s ≃ F.Pos B.t :=
  finCongr (congrArg (fun j ↦ (W j).length) B.index)

/-- Faces remaining after deletion. -/
def Keep (x : S) : Prop := x ≠ B.s ∧ x ≠ B.t

open scoped Classical in
/-- Swap the darts in the matched copies, leaving all others fixed. -/
def mirror (x : F.Dart) : F.Dart :=
  if h : x.1 = B.s then ⟨B.t, B.shift (h ▸ x.2)⟩
  else if h : x.1 = B.t then ⟨B.s, B.shift.symm (h ▸ x.2)⟩ else x

theorem mirror_s (k : F.Pos B.s) : B.mirror ⟨B.s, k⟩ = ⟨B.t, B.shift k⟩ := by
  simp [mirror]

theorem mirror_t (k : F.Pos B.t) : B.mirror ⟨B.t, k⟩ = ⟨B.s, B.shift.symm k⟩ := by
  simp [mirror, B.ne.symm]

theorem fixed (d : F.Dart) (h : B.Keep d.1) : B.mirror d = d := by
  rw [mirror, dite_eq_right h.1, dite_eq_right h.2]

theorem twice : Involutive B.mirror := by
  rintro ⟨x, k⟩
  by_cases hs : x = B.s
  · subst x
    rw [mirror_s, mirror_t, Equiv.symm_apply_apply]
  by_cases ht : x = B.t
  · subst x
    rw [mirror_t, mirror_s, Equiv.apply_symm_apply]
  rw [B.fixed ⟨x, k⟩ ⟨hs, ht⟩, B.fixed ⟨x, k⟩ ⟨hs, ht⟩]

theorem mirror_gluing : E ⟨B.s, B.atPos⟩ = B.mirror ⟨B.s, B.atPos⟩ := by
  rw [B.mirror_s]
  exact B.gluing

theorem data (d : F.Dart) (h : ¬ B.Keep d.1) :
    F.location (B.mirror d) = F.location d ∧ F.pos (B.mirror d).1 = !(F.pos d.1) ∧
    F.base (B.mirror d).1 = F.base d.1 := by
  have he (k : F.Pos B.s) :
      F.location ⟨B.t, B.shift k⟩ = F.location ⟨B.s, k⟩ := by
    apply Sigma.ext B.index.symm
    have coe {m n : ℕ} (e : m = n) (i : Fin m) : HEq (finCongr e i) i := by subst n; rfl
    exact coe _ k
  rcases d with ⟨x, k⟩
  change ¬ B.Keep x at h
  by_cases hs : x = B.s
  · subst x
    rw [mirror_s]
    exact ⟨he k, B.pos, B.base⟩
  have ht : x = B.t := by_contra fun ht ↦ h ⟨hs, ht⟩
  subst x
  rw [mirror_t]
  have hi := he (B.shift.symm k)
  rw [Equiv.apply_symm_apply] at hi
  exact ⟨hi.symm, by simp only [B.pos, Bool.not_not], B.base.symm⟩

theorem opposite (d : F.Dart) (h : ¬ B.Keep d.1) :
    F.letter (B.mirror d) = flip (F.letter d) := by
  obtain ⟨hi, hp, _⟩ := B.data d h
  rw [Faces.letter_eq, Faces.letter_eq d, hp, hi, orient_flip]

theorem reverse [Group G] {a : I → G} (ha : Kills a W) (d : F.Dart)
    (h : ¬ B.Keep d.1) : F.node a (B.mirror d) = F.node a (F.next d) := by
  obtain ⟨hi, hp, hb⟩ := B.data d h
  rw [Faces.node_eq, hp, hb, hi, Faces.node_next_eq ha]

private theorem shift_turn (k : F.Pos B.s) :
    B.shift (turn (F.pos B.s) k) = (turn (F.pos B.t)).symm (B.shift k) := by
  have he {b : Bool} {m n : ℕ} (h : m = n) (i : Fin m) :
      finCongr h (turn b i) = turn b (finCongr h i) := by subst n; rfl
  rw [B.pos, turn_back, Equiv.symm_symm]
  exact he _ k

theorem mirror_next (k : F.Pos B.s) :
    F.next (B.mirror (F.next ⟨B.s, k⟩)) = B.mirror ⟨B.s, k⟩ := by
  change F.next (B.mirror ⟨B.s, turn (F.pos B.s) k⟩) = _
  rw [mirror_s, mirror_s, B.shift_turn]
  exact congrArg (Sigma.mk B.t) ((turn (F.pos B.t)).apply_symm_apply _)

end Fold

/-- Invariance under one cyclic step implies constancy on the whole face. -/
theorem turn_constant {V : Type*} {n : ℕ} (b : Bool) (f : Fin n → V)
    (h : ∀ k, f (turn b k) = f k) (i j : Fin n) : f i = f j := by
  have hr (k : Fin n) : f (finRotate _ k) = f k := by
    cases b
    · have he := h (finRotate _ k)
      change f ((finRotate n).symm (finRotate _ k)) = _ at he
      rw [Equiv.symm_apply_apply] at he
      exact he.symm
    exact h k
  cases n with
  | zero => exact i.elim0
  | succ n =>
    have e (k : Fin (n + 1)) : f k = f 0 := by
      rcases k with ⟨k, hk⟩
      induction k with
      | zero => rfl
      | succ k ih =>
        have he := hr ⟨k, Nat.lt_of_succ_lt hk⟩
        rw [finRotate_of_lt (Nat.lt_of_succ_lt_succ hk)] at he
        exact he.trans (ih _)
    exact (e i).trans (e j).symm

namespace Fold

variable (B : Fold F E)

/-- A potential compatible with both edge labels also matches at all
corresponding corners once it matches at the glued edge. -/
theorem potential {m v : F.Dart → ZMod 2}
    (hb : ∀ x, m (B.mirror x) = m x) (hg : ∀ x, v (F.next x) = v x + m x)
    (ha : ∀ x, v (E x) = v (F.next x)) (d : F.Dart) (hd : ¬ B.Keep d.1) :
    v (B.mirror d) = v (F.next d) := by
  let f := fun k : F.Pos B.s ↦ v (B.mirror ⟨B.s, k⟩) - v (F.next ⟨B.s, k⟩)
  have eq (k : F.Pos B.s) : f (turn (F.pos B.s) k) = f k := by
    let x : F.Dart := ⟨B.s, k⟩
    change v (B.mirror (F.next x)) - v (F.next (F.next x)) = v (B.mirror x) - v (F.next x)
    have he := hg (B.mirror (F.next x))
    rw [B.mirror_next k, hb] at he
    rw [he, hg (F.next x), sub_eq_add_neg, neg_add_rev, ZMod.neg_eq_self_mod_two (m (F.next x))]
    abel
  have hh (k : F.Pos B.s) : v (B.mirror ⟨B.s, k⟩) = v (F.next ⟨B.s, k⟩) := by
    apply sub_eq_zero.mp
    exact (turn_constant _ f eq k B.atPos).trans
      (sub_eq_zero.mpr ((congrArg v B.mirror_gluing.symm).trans (ha _)))
  rcases d with ⟨x, k⟩
  change ¬ B.Keep x at hd
  by_cases hs : x = B.s
  · subst x
    exact hh k
  have ht : x = B.t := by_contra fun ht ↦ hd ⟨hs, ht⟩
  subst x
  have e : B.mirror ⟨B.s, B.shift.symm k⟩ = ⟨B.t, k⟩ := by
    rw [mirror_s, Equiv.apply_symm_apply]
  rw [← e, B.twice _, hg, hb, hh, hg, add_assoc, ZModModule.add_self, add_zero]

/-- The face family after removal of the two matched copies. -/
def remaining : Faces W G (Subtype B.Keep) :=
  ⟨fun z ↦ F.index z.val, fun z ↦ F.pos z.val, fun z ↦ F.base z.val⟩

/-- Reindexing the darts on the surviving faces. -/
def outer : B.remaining.Dart ≃ {d : F.Dart // B.Keep d.1} where
  toFun x := ⟨⟨x.1.val, x.2⟩, x.1.property⟩
  invFun x := ⟨⟨x.val.1, x.property⟩, x.val.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem smaller [Fintype S] [Fintype (Subtype B.Keep)] :
    Fintype.card (Subtype B.Keep) < Fintype.card S :=
  Fintype.card_subtype_lt (x := B.s) fun h ↦ h.1 rfl

theorem total [Group G] [Fintype S] [Fintype (Subtype B.Keep)] :
    B.remaining.total = F.total := by
  classical
  let f := fun x ↦ charge (F.index x) (F.base x) (F.pos x)
  have h (x : S) : f x = (if B.Keep x then f x else 0) +
      ((if x = B.s then f B.s else 0) + (if x = B.t then f B.t else 0)) := by
    by_cases hs : x = B.s
    · subst x
      simp [Keep, B.ne]
    by_cases ht : x = B.t
    · subst x
      simp [Keep, B.ne.symm]
    simp [Keep, hs, ht]
  have he : (∑ x, if B.Keep x then f x else 0) = B.remaining.total := by
    rw [← Finset.sum_filter]
    exact Finset.sum_subtype _ (by simp) f
  have hz : f B.s + f B.t = 0 := by
    unfold f
    rw [B.index, B.pos, B.base]
    cases F.pos B.s <;> simp [charge]
  change _ = ∑ x, f x
  rw [Finset.sum_congr rfl (fun x _ ↦ h x), Finset.sum_add_distrib, he,
    Finset.sum_add_distrib]
  simp [hz]

end Fold

end

/-! ## Reducing identities by cancelling opposite faces

Removing opposite copies of one relator preserves the signed count.
The pairing induced on the remaining darts satisfies the sphere condition:
a closed edge label extends over the removed faces by correcting its value
on the original fold. A potential then descends along the new pairing.
-/

section

open Function

variable {I J G S : Type} {W : J → List (I × Bool)}
  {F : Faces W G S} {E : F.Dart → F.Dart}

namespace Fold

variable (B : Fold F E) (hE : Involutive E)

/-- Alternate the original matching and the correspondence between the
matched faces. -/
def relay : Relay F.Dart (fun d ↦ B.Keep d.1) :=
  ⟨E, B.mirror, hE, B.twice, B.fixed⟩

variable [Finite S]

/-- The new matching on the remaining faces. -/
def pair : B.remaining.Dart → B.remaining.Dart :=
  (B.relay hE).pairing B.outer

omit [Finite S] in
private theorem swap_iff (A : F.Dart → F.Dart) (h : Involutive A) {x y : F.Dart}
    (e : A x = y) (d : F.Dart) : A d = x ∨ A d = y ↔ d = x ∨ d = y := by
  subst y
  rw [h.injective.eq_iff, ← h.eq_iff, or_comm]

/-- A closed edge label on the remaining faces extends to one on all
the original faces, constant on both kinds of pairs. -/
theorem extend {m : B.remaining.Dart → ZMod 2} (he : ∀ d, m (B.pair hE d) = m d)
    (hm : ∀ u, B.remaining.SumZero m u) :
    ∃ q, (∀ d, q (E d) = q d) ∧ (∀ d, q (B.mirror d) = q d) ∧
      (∀ u, F.SumZero q u) ∧ ∀ d, q (B.outer d).val = m d := by
  classical
  obtain ⟨p, pA, pB, po⟩ := (B.relay hE).extension B.outer 0 he
  change ∀ d, p (E d) = p d at pA
  change ∀ d, p (B.mirror d) = p d at pB
  let x : F.Dart := ⟨B.s, B.atPos⟩
  let y : F.Dart := ⟨B.t, B.shift B.atPos⟩
  let c := ∑ k : F.Pos B.s, p ⟨B.s, k⟩
  let q := fun d ↦ p d + if d = x ∨ d = y then c else 0
  have qA (d : F.Dart) : q (E d) = q d := by
    have hs : E x = y := B.gluing
    simp only [q, pA, swap_iff E hE hs d]
  have qB (d : F.Dart) : q (B.mirror d) = q d := by
    have hs : B.mirror x = y := B.mirror_s B.atPos
    simp only [q, pB, swap_iff _ B.twice hs d]
  have qo (d : B.remaining.Dart) : q (B.outer d).val = m d := by
    have hx : (B.outer d).val ≠ x := fun e ↦ (B.outer d).property.1 (congrArg Sigma.fst e)
    have hy : (B.outer d).val ≠ y := fun e ↦ (B.outer d).property.2 (congrArg Sigma.fst e)
    simp [q, hx, hy, po]
  refine ⟨q, qA, qB, ?_, qo⟩
  have hs : F.SumZero q B.s := by
    have hy (k : F.Pos B.s) : (⟨B.s, k⟩ : F.Dart) ≠ y :=
      fun e ↦ B.ne (congrArg Sigma.fst e)
    unfold Faces.SumZero
    simp only [q, hy, or_false, x, Sigma.mk.injEq, heq_eq_eq, true_and, Finset.sum_add_distrib]
    rw [Finset.sum_ite_eq', ite_eq_left (Finset.mem_univ _)]
    exact ZModModule.add_self c
  intro u
  by_cases hus : u = B.s
  · subst u
    exact hs
  by_cases hut : u = B.t
  · subst u
    unfold Faces.SumZero
    rw [← B.shift.sum_comp]
    have hmk (k : F.Pos B.s) : q ⟨B.t, B.shift k⟩ = q ⟨B.s, k⟩ := by
      rw [← B.mirror_s, qB]
    simp_rw [hmk]
    exact hs
  let z : Subtype B.Keep := ⟨u, hus, hut⟩
  have hmk (k : F.Pos u) : q ⟨u, k⟩ = m ⟨z, k⟩ := qo ⟨z, k⟩
  unfold Faces.SumZero
  simp_rw [hmk]
  exact hm z

theorem sphere (hs : F.Sphere E) : B.remaining.Sphere (B.pair hE) := by
  intro m he hm
  obtain ⟨q, qA, qB, qz, qo⟩ := B.extend hE he hm
  obtain ⟨v, hg, ha⟩ := hs q qA qz
  refine ⟨fun d ↦ v (B.outer d).val, fun d ↦ ?_, fun d ↦ ?_⟩
  · rw [← qo]
    exact hg (B.outer d).val
  have rev (d : F.Dart) : v (F.next (E d)) = v d := by
    rw [← ha, hE _]
  have hb (d : F.Dart) (hd : ¬ B.Keep d.1) :
      v (F.next (B.mirror d)) = v d := by
    rw [hg, qB, B.potential qB hg ha d hd, hg, add_assoc, ZModModule.add_self, add_zero]
  have h := ((B.relay hE).passage B.outer d).orient
    (fun x ↦ (v x, v (F.next x))) Prod.swap Prod.swap_swap
    (fun x ↦ Prod.ext (ha x) (rev x))
    (fun x hx ↦ Prod.ext (B.potential qB hg ha x hx) (hb x hx))
  exact congrArg Prod.fst h

variable [Group G] {a : I → G}

/-- Cancellation of a pair preserves the closed diagram conditions. -/
theorem closed (D : ClosedDiagram a F E) (h : Kills a W) :
    ClosedDiagram a B.remaining (B.pair D.twice) := by
  refine ⟨(B.relay D.twice).pairing_twice B.outer, fun d ↦ ?_, fun d ↦ ?_,
    B.sphere D.twice D.sphere⟩
  · exact ((B.relay D.twice).passage B.outer d).orient F.letter flip flip_twice
      D.opposite B.opposite
  have hb (d : F.Dart) (hd : ¬ B.Keep d.1) :
      F.node a (F.next (B.mirror d)) = F.node a d := by
    have hy : ¬ B.Keep (B.mirror d).1 :=
      fun hh ↦ hd (((B.relay D.twice).outside _).mp hh)
    rw [← B.reverse h _ hy, B.twice _]
  have he := ((B.relay D.twice).passage B.outer d).orient
    (fun x ↦ (F.node a x, F.node a (F.next x))) Prod.swap Prod.swap_swap
    (fun x ↦ Prod.ext (D.reverse x) (D.reverse_next x))
    (fun x hx ↦ Prod.ext (B.reverse h x hx) (hb x hx))
  exact congrArg Prod.fst he

end Fold

variable [Group G] {a : I → G} {r : J → FreeGroup I}

/-- Every closed diagram has a reduced diagram with the same signed count. -/
theorem ClosedDiagram.reduce [Fintype S] (D : ClosedDiagram a F E) (h : Kills a W) :
    ∃ (S' : Type) (_i : Fintype S') (F' : Faces W G S') (E' : F'.Dart → F'.Dart),
      ClosedDiagram a F' E' ∧ F'.Reduced E' ∧ F'.total = F.total := by
  classical
  generalize hn : Fintype.card S = n
  induction n using Nat.strong_induction_on generalizing S with
  | ind n ih =>
    by_cases hr : F.Reduced E
    · exact ⟨S, inferInstance, F, E, D, hr, rfl⟩
    obtain ⟨d, he⟩ := not_forall.mp hr
    obtain ⟨B⟩ := D.fold h d (not_not.mp he)
    obtain ⟨T, iT, K, P, hK, hP, ht⟩ := ih _ (B.smaller.trans_eq hn) (B.closed D h) rfl
    exact ⟨T, iT, K, P, hK, hP, ht.trans B.total⟩

/-- Diagrammatic reducibility suffices for independence of the Fox boundary. -/
theorem injective_of_reduced (p : Presents a r) (hw : ∀ j, r j = FreeGroup.mk (W j))
    (h : ∀ {S : Type} [Fintype S] [Nonempty S] (F : Faces W G S) (E : F.Dart → F.Dart),
      ClosedDiagram a F E → F.Reduced E → False) : Injective (boundary ℤ a r) := by
  apply injective_of_diagrams p hw
  intro S _ F E D
  obtain ⟨T, iT, K, P, hK, hP, ht⟩ := D.reduce (kills_of_presents p hw)
  cases isEmpty_or_nonempty T
  · rw [← ht, Faces.total]
    exact Finset.sum_of_isEmpty _
  exact (h _ _ hK hP).elim

end

end TopologyByExample.PresentationHomology.Identities
