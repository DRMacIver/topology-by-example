/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Finite.Prod
public import Mathlib.Basic.Finite.Sigma
public import Mathlib.Basic.Finite.Sum
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import TopologyByExample.Theorems.PresentationIdentities.Faces

/-!
# From a relation identity to a closed diagram

Expand the product, pair by free cancellation, and pair the two copies
of each conjugating path. The induced pairing on the original faces
satisfies both the group coordinate and the cochain conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology.Identities

/-! ## Expanding identities as walks on letters

Separate the two occurrences of each edge of a conjugating word, and
give each face its own darts. A freely trivial product of conjugates
provides one matching on this set. Matching the two copies of each
conjugating path induces a pairing of the face darts.
-/

section

open Function

namespace Expansion

variable {I J G S : Type} {W : J → List (I × Bool)}
  (F : Faces W G S) (L : S → List (I × Bool))

/-- The original positions in all conjugating words. -/
abbrev Stem := Σ s, Fin (L s).length

/-- Occurrences in the product before any cancellations. -/
abbrev Occ := F.Dart ⊕ Stem L × Bool

/-- Each occurrence comes from one block of the product. -/
def part : Occ F L → S
  | .inl d => d.1
  | .inr (k, _) => k.1

/-- Signed letter at any occurrence, including either copy of each
conjugating path. -/
def raw : Occ F L → I × Bool
  | .inl d => F.letter d
  | .inr (k, b) => orient b ((L k.1).get k.2)

/-- List the face darts in the traversal order. -/
def body (s : S) : List (Occ F L) :=
  route (F.pos s) fun k ↦ .inl ⟨s, k⟩

/-- The outgoing or returning conjugating path. -/
def stalk (s : S) (b : Bool) : List (Occ F L) :=
  route b fun k ↦ .inr (⟨s, k⟩, b)

/-- Expansion of one conjugate in the product. -/
def block (s : S) : List (Occ F L) :=
  (stalk F L s true ++ body F L s) ++ stalk F L s false

/-- The word in the free group represented by this conjugate. -/
def word (s : S) : FreeGroup I :=
  FreeGroup.mk (L s) *
    cond (F.pos s) (FreeGroup.mk (W (F.index s))) (FreeGroup.mk (W (F.index s)))⁻¹ *
    (FreeGroup.mk (L s))⁻¹

theorem mk_stalk (s : S) (b : Bool) :
    FreeGroup.mk ((stalk F L s b).map (raw F L)) =
      cond b (FreeGroup.mk (L s)) (FreeGroup.mk (L s))⁻¹ := by
  rw [stalk, map_route]
  exact mk_route (L s) b

theorem mk_body (s : S) :
    FreeGroup.mk ((body F L s).map (raw F L)) =
      cond (F.pos s) (FreeGroup.mk (W (F.index s))) (FreeGroup.mk (W (F.index s)))⁻¹ := by
  rw [body, map_route]
  exact mk_route _ _

theorem mk_block (s : S) : FreeGroup.mk ((block F L s).map (raw F L)) = word F L s := by
  rw [block, List.map_append, List.map_append, ← FreeGroup.mul_mk, ← FreeGroup.mul_mk,
    mk_stalk, mk_stalk, mk_body]
  rfl

theorem mk_flat (order : List S) :
    FreeGroup.mk ((order.flatMap (block F L)).map (raw F L)) = (order.map (word F L)).prod := by
  induction order with
  | nil => rfl
  | cons s order ih =>
    rw [List.flatMap_cons, List.map_append, ← FreeGroup.mul_mk, mk_block, ih,
      List.map_cons, List.prod_cons]

theorem nodup (s : S) : (block F L s).Nodup := by
  have hs (b : Bool) : (stalk F L s b).Nodup := by
    apply nodup_route
    intro i j h
    simpa only [Sum.inr.injEq, Prod.mk.injEq, Sigma.mk.injEq, heq_eq_eq, true_and, and_true]
      using h
  have hb : (body F L s).Nodup := by
    apply nodup_route
    intro i j h
    simpa only [Sum.inl.injEq, Sigma.mk.injEq, heq_eq_eq, true_and] using h
  refine List.nodup_append.mpr ⟨List.nodup_append.mpr ⟨hs true, hb, ?_⟩, hs false, ?_⟩
  · simp [stalk, body, mem_route]
  · simp [stalk, body, mem_route]

theorem part_of_mem (s : S) (x : Occ F L) (h : x ∈ block F L s) : part F L x = s := by
  simp only [block, List.mem_append, stalk, body, mem_route] at h
  rcases h with ((⟨i, rfl⟩ | ⟨i, rfl⟩) | ⟨i, rfl⟩) <;> rfl

theorem all_mem (x : Occ F L) : x ∈ block F L (part F L x) := by
  simp only [block, List.mem_append, stalk, body, mem_route]
  rcases x with ⟨s, i⟩ | ⟨⟨s, i⟩, _ | _⟩
  · exact .inl (.inr ⟨i, rfl⟩)
  · exact .inr ⟨i, rfl⟩
  · exact .inl (.inl ⟨i, rfl⟩)

theorem nodup_flat {order : List S} (h : order.Nodup) :
    (order.flatMap (block F L)).Nodup := by
  refine List.nodup_flatMap.mpr ⟨fun s _ ↦ nodup F L s, h.imp ?_⟩
  intro s t hne x hx hx'
  exact hne ((part_of_mem F L s x hx).symm.trans (part_of_mem F L t x hx'))

/-- The dart occurrences are the external positions for the alternating paths. -/
def External : Occ F L → Prop
  | .inl _ => True
  | .inr _ => False

/-- Pair the two copies of each letter of a conjugating word. -/
def back : Occ F L → Occ F L
  | .inl d => .inl d
  | .inr (k, b) => .inr (k, !b)

/-- Enumeration of the external positions. -/
def outer : F.Dart ≃ Subtype (External F L) where
  toFun x := ⟨.inl x, trivial⟩
  invFun
    | ⟨.inl x, _⟩ => x
    | ⟨.inr _, h⟩ => False.elim h
  left_inv _ := rfl
  right_inv := by
    rintro ⟨(x | x), h⟩
    · rfl
    · exact False.elim h

variable {F L}

theorem mem_flat {order : List S} (h : ∀ s, s ∈ order) (x : Occ F L) :
    x ∈ order.flatMap (block F L) :=
  List.mem_flatMap_of_mem (h _) (all_mem F L x)

variable {order : List S} {A : Occ F L → Occ F L}
  (h : ∀ s, s ∈ order) (c : Cancels (raw F L) (order.flatMap (block F L)) A)

/-- Alternate free cancellations and reversals of conjugating paths. -/
def relay (h : ∀ s, s ∈ order) (c : Cancels (raw F L) (order.flatMap (block F L)) A) :
    Relay (Occ F L) (External F L) where
  A := A
  B := back F L
  left x := c.twice x (mem_flat h x)
  right := by
    rintro (d | ⟨k, _ | _⟩) <;> rfl
  fixed := by
    rintro (d | x) h'
    · rfl
    · exact False.elim h'

variable [Finite S]

theorem opposite (d : F.Dart) :
    F.letter ((relay h c).pairing (outer F L) d) = flip (F.letter d) := by
  apply ((relay h c).passage (outer F L) d).orient (raw F L) flip flip_twice
  · exact fun x ↦ c.opposite x (mem_flat h x)
  · rintro (x | ⟨k, b⟩) hx
    · exact (hx trivial).elim
    exact orient_flip _ _

end Expansion

end

/-! ## Potentials on the paired darts of an identity

Edge labels can be multiplied along the conjugating paths and the
oriented faces. The free cancellation matching identifies corresponding
endpoints, as does the reversal of each conjugating path. This gives both
the group label condition and exactness of closed binary edge labels.
-/

section

open Function

namespace Expansion

variable {I J G S H : Type} {W : J → List (I × Bool)}
  {F : Faces W G S} {L : S → List (I × Bool)}
  [Group H] (u : Stem L → H) (v : F.Dart → H)

/-- Product along each conjugating path. -/
def center (s : S) : H := (List.ofFn fun k ↦ u ⟨s, k⟩).prod

/-- Partial products on the conjugating paths and the faces. The flag
selects the beginning or the end of each directed side. -/
def atEnd (b : Bool) : Occ F L → H
  | .inl d => mark (center u d.1) (fun k ↦ v ⟨d.1, k⟩) (beginAt (b == F.pos d.1) d.2)
  | .inr (p, e) => mark 1 (fun k ↦ u ⟨p.1, k⟩) (beginAt (b == e) p.2)

/-- Value along an oriented occurrence. -/
def weight : Occ F L → H
  | .inl d => direct (F.pos d.1) (v d)
  | .inr (p, b) => direct b (u p)

theorem atEnd_mul (x : Occ F L) :
    atEnd u v true x * weight u v x = atEnd u v false x := by
  rcases x with d | ⟨p, b⟩
  · simpa [atEnd, weight] using
      mark_direct (center u d.1) (fun k ↦ v ⟨d.1, k⟩) (F.pos d.1) d.2
  · simpa [atEnd, weight] using mark_direct 1 (fun k ↦ u ⟨p.1, k⟩) b p.2

theorem walk_stalk (s : S) (b : Bool) :
    Walk (atEnd u v true) (atEnd u v false) (cond b 1 (center u s))
      (stalk F L s b) (cond b (center u s) 1) := by
  have h := walk_route (atEnd u v true) (atEnd u v false)
    (mark 1 fun k ↦ u ⟨s, k⟩) b (fun k ↦ .inr (⟨s, k⟩, b))
    (fun k ↦ by simp [atEnd]) (fun k ↦ by simp [atEnd])
  rw [mark_zero, mark_end, one_mul] at h
  exact h

variable (hv : ∀ s, (List.ofFn fun k ↦ v ⟨s, k⟩).prod = 1)

include hv

theorem walk_body (s : S) :
    Walk (atEnd u v true) (atEnd u v false) (center u s)
      (body F L s) (center u s) := by
  have h := walk_route (atEnd u v true) (atEnd u v false)
    (mark (center u s) fun k ↦ v ⟨s, k⟩) (F.pos s) (fun k ↦ .inl ⟨s, k⟩)
    (fun k ↦ by simp [atEnd]) (fun k ↦ by simp [atEnd])
  rw [mark_zero, mark_end, hv, mul_one] at h
  simpa only [body, Bool.cond_self] using h

theorem walk_flat (order : List S) :
    Walk (atEnd u v true) (atEnd u v false) 1 (order.flatMap (block F L)) 1 := by
  induction order with
  | nil => rfl
  | cons s order ih =>
    rw [List.flatMap_cons, block]
    exact (((walk_stalk u v s true).append (walk_body u v hv s)).append
      (walk_stalk u v s false)).append ih

theorem atEnd_next (d : F.Dart) :
    atEnd u v true (.inl (F.next d)) = atEnd u v false (.inl d) := by
  simpa [atEnd, Faces.next] using
    mark_turn (center u d.1) (fun k ↦ v ⟨d.1, k⟩) (hv d.1) (F.pos d.1) d.2

variable {order : List S} {A : Occ F L → Occ F L}
  (h : ∀ s, s ∈ order) (c : Cancels (raw F L) (order.flatMap (block F L)) A)
  (ha : ∀ x, weight u v (A x) = (weight u v x)⁻¹)

include h c ha

theorem atEnd_pair (x : Occ F L) : atEnd u v true (A x) = atEnd u v false x := by
  refine c.fits _ _ ?_ (walk_flat u v hv order) _ (mem_flat h x)
  intro y _ e
  rw [← atEnd_mul, ← e, ← atEnd_mul, ha, mul_inv_cancel_right]

variable [Finite S]

theorem atEnd_mate (d : F.Dart) :
    atEnd u v true (.inl ((relay h c).pairing (outer F L) d)) =
      atEnd u v true (.inl (F.next d)) := by
  rw [atEnd_next u v hv]
  have e := ((relay h c).passage (outer F L) d).orient
    (fun x ↦ (atEnd u v true x, atEnd u v false x)) Prod.swap Prod.swap_swap (by
      intro x
      have hs := atEnd_pair u v hv h c ha (A x)
      rw [c.twice x (mem_flat h x)] at hs
      exact Prod.ext (atEnd_pair u v hv h c ha x) hs.symm)
    (by
      rintro (x | ⟨k, b⟩) hx
      · exact (hx trivial).elim
      cases b <;> rfl)
  exact congrArg Prod.fst e

end Expansion

namespace Expansion

variable {I J G S : Type} {W : J → List (I × Bool)}
  {F : Faces W G S} {L : S → List (I × Bool)}
  {order : List S} {A : Occ F L → Occ F L}
  (h : ∀ s, s ∈ order) (c : Cancels (raw F L) (order.flatMap (block F L)) A)
  [Finite S]

section Nodes

variable [Group G] {a : I → G}

/-- Group increments along the original conjugating paths. -/
def stemImage (a : I → G) (p : Stem L) : G := image a ((L p.1).get p.2)

/-- Group increments along the original relators in positive order. -/
def faceImage (a : I → G) (d : F.Dart) : G := image a ((W (F.index d.1)).get d.2)

omit [Finite S] in
theorem weight_image (x : Occ F L) :
    weight (stemImage a) (faceImage a) x = image a (raw F L x) := by
  rcases x with d | ⟨k, b⟩ <;> exact (image_orient _ _ _).symm

omit [Finite S] in
theorem node_image (hb : ∀ s, F.base s = FreeGroup.lift a (FreeGroup.mk (L s))) (d : F.Dart) :
    atEnd (stemImage (L := L) a) (faceImage a) true (.inl d) = F.node a d := by
  have he : center (stemImage (L := L) a) d.1 = F.base d.1 :=
    (product_image a (L d.1)).trans (hb _).symm
  simp [atEnd, he, faceImage, Faces.node]

theorem reverse (ha : Kills a W) (hb : ∀ s, F.base s = FreeGroup.lift a (FreeGroup.mk (L s)))
    (d : F.Dart) : F.node a ((relay h c).pairing (outer F L) d) = F.node a (F.next d) := by
  rw [← node_image hb, ← node_image hb]
  refine atEnd_mate _ _ (fun s ↦ (product_image a _).trans (ha (F.index s))) h c ?_ d
  intro x
  rw [weight_image, weight_image, c.opposite _ (mem_flat h x), image_flip]

end Nodes

section Binary

open Multiplicative

theorem bit_inv (b : ZMod 2) : (ofAdd b)⁻¹ = ofAdd b :=
  congrArg ofAdd (ZMod.neg_eq_self_mod_two b)

theorem bit_direct (s : Bool) (b : ZMod 2) : direct s (ofAdd b) = ofAdd b := by
  cases s <;> simp [direct, bit_inv]

theorem sphere : F.Sphere ((relay h c).pairing (outer F L)) := by
  intro m he hm
  obtain ⟨p, pA, pB, po⟩ := (relay h c).extension (outer F L) 0 he
  change ∀ d, p (.inl d) = m d at po
  change ∀ x, p (A x) = p x at pA
  change ∀ x, p (back F L x) = p x at pB
  let u := fun k : Stem L ↦ ofAdd (p (.inr (k, true)))
  let v := fun d : F.Dart ↦ ofAdd (m d)
  have hw (x : Occ F L) : weight u v x = ofAdd (p x) := by
    rcases x with d | ⟨k, b⟩
    · exact (bit_direct _ _).trans (congrArg ofAdd (po d).symm)
    have hu : p (.inr (k, true)) = p (.inr (k, b)) := by
      cases b
      · exact pB (.inr (k, false))
      · rfl
    exact (bit_direct _ _).trans (congrArg ofAdd hu)
  have ha (x : Occ F L) : weight u v (A x) = (weight u v x)⁻¹ := by
    rw [hw, hw, pA, bit_inv]
  have hv (s : S) : (List.ofFn fun k ↦ v ⟨s, k⟩).prod = 1 := by
    rw [List.prod_ofFn]
    exact congrArg ofAdd (hm s)
  refine ⟨fun d ↦ (atEnd u v true (.inl d)).toAdd, fun d ↦ ?_, fun d ↦ ?_⟩
  · change (atEnd u v true (.inl (F.next d))).toAdd = _
    rw [atEnd_next u v hv, ← atEnd_mul, hw, po]
    rfl
  · exact congrArg toAdd (atEnd_mate u v hv h c ha d)

end Binary

variable [Group G] {a : I → G}

theorem closed (ha : Kills a W) (hb : ∀ s, F.base s = FreeGroup.lift a (FreeGroup.mk (L s))) :
    ClosedDiagram a F ((relay h c).pairing (outer F L)) :=
  ⟨(relay h c).pairing_twice _, opposite h c, reverse h c ha hb, sphere h c⟩

/-- From an expanded identity obtain a closed diagram with the given faces. -/
theorem exists_closed (F : Faces W G S) (L : S → List (I × Bool)) (ha : Kills a W)
    (hb : ∀ s, F.base s = FreeGroup.lift a (FreeGroup.mk (L s))) (order : List S)
    (hn : order.Nodup) (h : ∀ s, s ∈ order) (hid : (order.map (word F L)).prod = 1) :
    ∃ E, ClosedDiagram a F E := by
  obtain ⟨A, c⟩ := Cancels.exists_of_trivial (raw F L) _ (nodup_flat F L hn)
    ((mk_flat F L order).trans hid)
  exact ⟨_, closed h c ha hb⟩

end Expansion

section Identity

variable {I J G : Type} [Group G] {W : J → List (I × Bool)}
  {a : I → G} {r : J → FreeGroup I}

/-- Every identity among relations is represented by a closed diagram
with one face for each conjugate and with the same signed count. -/
theorem from_identity (p : Presents a r) (hw : ∀ j, r j = FreeGroup.mk (W j))
    (B : List (Entry I J)) (h : (B.map (factor r)).prod = 1) :
    ∃ (F : Faces W G (Fin B.length)) (E : F.Dart → F.Dart),
      ClosedDiagram a F E ∧ F.total = (B.map (value a)).sum := by
  classical
  let F : Faces W G (Fin B.length) :=
    ⟨fun i ↦ (B.get i).face, fun i ↦ (B.get i).pos,
      fun i ↦ FreeGroup.lift a (B.get i).stem⟩
  let L := fun i ↦ (B.get i).stem.toWord
  have he : Expansion.word F L = factor r ∘ B.get := by
    funext i
    simp only [Expansion.word, F, L, FreeGroup.mk_toWord, factor, comp_apply, hw]
  obtain ⟨E, hE⟩ := Expansion.exists_closed F L (kills_of_presents p hw)
    (fun i ↦ by simp only [F, L, FreeGroup.mk_toWord]) (List.finRange B.length)
    (List.nodup_finRange _) (fun s ↦ List.mem_finRange _) (by
      rw [he, ← List.map_map, ← List.ofFn_eq_map, List.ofFn_get]
      exact h)
  refine ⟨F, E, hE, ?_⟩
  change (∑ i, (value a ∘ B.get) i) = _
  rw [← List.sum_ofFn, ← List.map_ofFn, List.ofFn_get]

/-- To prove independence of the lifted relators, it suffices that
all finite closed diagrams have zero signed count. -/
theorem injective_of_diagrams (p : Presents a r) (hw : ∀ j, r j = FreeGroup.mk (W j))
    (h : ∀ {S : Type} [Fintype S] (F : Faces W G S) (E : F.Dart → F.Dart),
      ClosedDiagram a F E → F.total = 0) : Injective (boundary ℤ a r) := by
  apply injective_of_balanced p
  intro L hL
  obtain ⟨F, E, c, e⟩ := from_identity p hw L hL
  exact e.symm.trans (h F E c)

end Identity

end

end TopologyByExample.PresentationHomology.Identities
