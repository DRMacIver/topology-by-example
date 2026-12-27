/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.PresentedGroup
public import TopologyByExample.Theorems.PresentationMoves.Words

/-!
# Changing the attaching words of a presentation complex

Attach one family of disks first. The remaining words can then
be changed up to conjugacy and inversion modulo the imposed relations.
The construction specializes to ordinary presentation complexes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationMoves

/-! ## Changes of attaching words

Relators may be changed simultaneously if their images after imposing
the remaining relations agree. We allow independent conjugations and
inversions, as well as multiplying one word by another conjugated word.
-/

section

open Function Set

open scoped ContinuousMap
open ConeFamily PresentedGroup

variable {X G J K : Type*} [TopologicalSpace X] {x : X}
  (a : G → Path x x) (r : J → FreeGroup G)

/-- Attach a first family, then read all the new relators in its space. -/
def successive (s : K → FreeGroup G) :
    Attach a (Sum.elim r s) ≃ₜ Space (fun k ↦ (inclusion a r).comp (attachMap a (s k))) := by
  have e : attachMap a ∘ Sum.elim r s = Sum.elim (attachMap a ∘ r) (attachMap a ∘ s) := by
    funext i
    cases i <;> rfl
  unfold Attach
  rw [e]
  exact stages _ _

/-- The image of a word in the group defined by the current relators. -/
abbrev impose := mk (range r)

theorem impose_one (j : J) : impose r (r j) = 1 := one_of_mem (mem_range_self j)

/-- Equality after imposing the previous relators suffices for an
attaching homotopy over the previous complex. -/
theorem imposed_homotopy {u v : FreeGroup G} (h : impose r u = impose r v) :
    ((inclusion a r).comp (attachMap a u)).Homotopic
      ((inclusion a r).comp (attachMap a v)) := by
  apply attachMap_homotopic
  have hm : u * v⁻¹ ∈ Subgroup.normalClosure (range r) := mk_eq_one_iff.mp (by
    rw [map_mul, map_inv, show mk (range r) u = _ from h, mul_inv_cancel])
  have he := MonoidHom.mem_ker.mp (attach_kills a r hm)
  rw [MonoidHom.comp_apply, map_mul, map_inv, map_mul, map_inv] at he
  exact eq_of_mul_inv_eq_one he

theorem imposed_null {u : FreeGroup G} (h : impose r u = 1) :
    ((inclusion a r).comp (attachMap a u)).Homotopic
      (.const UnitAddCircle (inclusion a r x)) := by
  refine (imposed_homotopy a r (v := 1) (by rw [h, map_one])).trans ?_
  have hh := loop_homotopic (realize_one a)
  rw [loop_refl] at hh
  exact (ContinuousMap.Homotopic.refl _).comp hh

/-- Change an arbitrary block, leaving all earlier relators in place. -/
theorem change_block {s t : K → FreeGroup G}
    (h : ∀ k, impose r (s k) = impose r (t k)) :
    Nonempty (Attach a (Sum.elim r s) ≃ₕ Attach a (Sum.elim r t)) := by
  obtain ⟨e⟩ := equivalent (fun k ↦ imposed_homotopy a r (h k))
  exact ⟨(successive a r s).toHomotopyEquiv.trans
    (e.trans (successive a r t).symm.toHomotopyEquiv)⟩

/-- Omit one word. The other relators retain their own labels. -/
abbrev omitAt (j : J) (i : {i // i ≠ j}) := r i.val

/-- A distinguished relator may be moved to a separate, last stage. -/
def last (j : J) :
    Attach a r ≃ₜ Single ((inclusion a (omitAt r j)).comp (attachMap a (r j))) :=
  separate _ j

theorem change_one {s : J → FreeGroup G} (j : J)
    (h₀ : ∀ i, i ≠ j → r i = s i)
    (h : impose (omitAt r j) (r j) = impose (omitAt r j) (s j)) :
    Nonempty (Attach a r ≃ₕ Attach a s) := by
  have he : omitAt r j = omitAt s j := funext fun i ↦ h₀ i i.property
  have e := last a s j
  rw [← he] at e
  obtain ⟨c⟩ := equivalent (fun _ : Unit ↦ imposed_homotopy a _ h)
  exact ⟨(last a r j).toHomotopyEquiv.trans (c.trans e.symm.toHomotopyEquiv)⟩

section

variable [DecidableEq J]

/-- Multiply on either side by any consequence of the remaining relations. -/
theorem multiply (j : J) {v : FreeGroup G} (hv : v ∈ Subgroup.normalClosure
    (range (omitAt r j))) (left : Bool) :
    Nonempty (Attach a r ≃ₕ Attach a (update r j (if left then v * r j else r j * v))) := by
  refine change_one a r j (fun i hi ↦ (update_of_ne hi _ _).symm) ?_
  have he : impose (omitAt r j) v = 1 := mk_eq_one_iff.mpr hv
  cases left <;> simp [he]

/-- Multiply by a conjugate of another word or its inverse. -/
theorem relator_product {i j : J} (hne : i ≠ j) (g : FreeGroup G) (inverse : Bool) :
    Nonempty (Attach a r ≃ₕ Attach a
      (update r j (r j * (g * (if inverse then (r i)⁻¹ else r i) * g⁻¹)))) := by
  refine multiply a r j (v := g * (if inverse then (r i)⁻¹ else r i) * g⁻¹) ?_ false
  apply mk_eq_one_iff.mp
  have he : mk (range (omitAt r j)) (r i) = 1 := impose_one (omitAt r j) ⟨i, hne⟩
  cases inverse <;> simp [he]

end

/-- An independent orientation of the circle. -/
def orient (inverse : Bool) : UnitAddCircle ≃ₜ UnitAddCircle :=
  if inverse then .neg _ else .refl _

theorem sign (v : FreeGroup G) (inverse : Bool) :
    (attachMap a (if inverse then v⁻¹ else v)).Homotopic
      ((attachMap a v).comp (orient inverse).toContinuousMap) := by
  cases inverse
  · exact .refl _
  have he : loop (realize a v).symm =
      (attachMap a v).comp (orient true).toContinuousMap :=
    ContinuousMap.ext (loop_symm _)
  rw [← he]
  exact loop_homotopic (realize_inv _ _)

/-- Each relator can independently be conjugated or inverted. -/
theorem reorient {s : J → FreeGroup G}
    (h : ∀ j, ∃ g : FreeGroup G, ∃ i : Bool,
      r j = g * (if i then (s j)⁻¹ else s j) * g⁻¹) :
    Nonempty (Attach a r ≃ₕ Attach a s) := by
  choose g i hi using h
  let q := attachMap a ∘ s
  let u := fun j ↦ orient (i j)
  have hh (j : J) : (attachMap a (r j)).Homotopic ((q j).comp (u j).toContinuousMap) := by
    rw [hi]
    exact (attachMap_conj a _ _).trans (sign a _ _)
  obtain ⟨e⟩ := equivalent (p := attachMap a ∘ r) hh
  exact ⟨e.trans (reparam q u).toHomotopyEquiv⟩

/-- The same comparison of attaching words can be made in the
quotient by an arbitrary earlier block. -/
theorem change_block_conj {s t : K → FreeGroup G}
    (h : ∀ k, ∃ g : FreeGroup G, ∃ i : Bool,
      impose r (s k) = impose r (g * (if i then (t k)⁻¹ else t k) * g⁻¹)) :
    Nonempty (Attach a (Sum.elim r s) ≃ₕ Attach a (Sum.elim r t)) := by
  choose g i hi using h
  let v (k : K) := g k * (if i k then (t k)⁻¹ else t k) * (g k)⁻¹
  obtain ⟨e⟩ := change_block a r (s := s) (t := v) hi
  refine ⟨e.trans (Classical.choice <| reorient a _ ?_)⟩
  rintro (j | k)
  · exact ⟨1, false, by simp⟩
  exact ⟨g k, i k, rfl⟩

/-- Literal concatenations without free reduction give the same homotopy type. -/
theorem raw_words (w : J → List (G × Bool)) :
    Nonempty (Space (fun j ↦ loop (walk a (w j))) ≃ₕ Attach a (FreeGroup.mk ∘ w)) :=
  equivalent (fun j ↦ loop_homotopic (walk_realize a (w j)))

end

/-! ## Ordinary presentation complexes

The bouquet is the quotient of one vertex and one circle per generator,
identifying their origins with the vertex. The resulting presentation
complex may have infinitely many generators and relators.
-/

section

open Function Topology

open scoped ContinuousMap

/-- The points before identifying the origins of the circles. -/
abbrev Branches (G : Type*) := Unit ⊕ Σ _ : G, UnitAddCircle

/-- Identify the origins with one vertex. -/
inductive Join (G : Type*) : Branches G → Branches G → Prop
  | origin (g : G) : Join G (.inr ⟨g, 0⟩) (.inl ())

/-- A bouquet of oriented circles, one for each generator. -/
abbrev Bouquet (G : Type*) := Quot (Join G)

namespace Bouquet

variable {G X : Type*} [TopologicalSpace X]

/-- The vertex common to all the circles. -/
def vertex (G : Type*) : Bouquet G := Quot.mk _ (.inl ())

/-- A particular circle of the bouquet. -/
def branch (g : G) : C(UnitAddCircle, Bouquet G) :=
  ⟨fun s ↦ Quot.mk _ (.inr ⟨g, s⟩),
    continuous_quot_mk.comp (continuous_inr.comp continuous_sigmaMk)⟩

@[simp] theorem branch_zero (g : G) : branch g 0 = vertex G := Quot.sound (.origin _)

theorem cases {P : Bouquet G → Prop} (h : P (vertex G))
    (e : ∀ g t, P (branch g t)) (z : Bouquet G) : P z := by
  induction z using Quot.inductionOn with
  | h u =>
    rcases u with ⟨⟩ | ⟨g, t⟩
    · exact h
    exact e g t

theorem continuous_iff {f : Bouquet G → X} :
    Continuous f ↔ ∀ g, Continuous (f ∘ branch g) := by
  rw [isQuotientMap_quot_mk.continuous_iff, continuous_sum_dom, continuous_sigma_iff,
    and_iff_right continuous_of_discreteTopology]
  rfl

section

variable (x : X) (f : G → C(UnitAddCircle, X)) (hf : ∀ g, f g 0 = x)

/-- Paste maps on the circles which agree at the vertex. -/
def paste : C(Bouquet G, X) where
  toFun := Quot.lift (Sum.elim (fun _ ↦ x) (fun z : Σ _ : G, UnitAddCircle ↦ f z.1 z.2))
    (by intro u v r; cases r with | origin g => exact hf g)
  continuous_toFun := continuous_iff.mpr fun g ↦ (f g).continuous

@[simp] theorem paste_vertex : paste x f hf (vertex G) = x := rfl

@[simp] theorem paste_branch (g : G) (t : UnitAddCircle) :
    paste x f hf (branch g t) = f g t := rfl

end

/-- The oriented loop of a generator. -/
def generator (g : G) : Path (vertex G) (vertex G) :=
  (turn.map (branch g).continuous).cast (branch_zero g).symm (branch_zero g).symm

theorem generator_apply (g : G) (t : unitInterval) : generator g t = branch g (turn t) := rfl

@[simp] theorem loop_generator (g : G) : loop (generator g) = branch g := by
  ext z
  obtain ⟨t, rfl⟩ := turn_surjective z
  exact loop_apply _ t

variable {H : Type*}

/-- Map a bouquet by relabelling its circles. -/
def map (f : G → H) : C(Bouquet G, Bouquet H) :=
  paste (vertex H) (branch ∘ f) (fun _ ↦ branch_zero _)

@[simp] theorem map_vertex (f : G → H) : map f (vertex G) = vertex H := rfl

@[simp] theorem map_branch (f : G → H) (g : G) (s : UnitAddCircle) :
    map f (branch g s) = branch (f g) s := rfl

/-- A bijection of the generators gives a homeomorphism of bouquets. -/
def congr (f : G ≃ H) : Bouquet G ≃ₜ Bouquet H where
  toFun := map f
  invFun := map f.symm
  left_inv := cases rfl (fun g t ↦ by simp)
  right_inv := cases rfl (fun h t ↦ by simp)
  continuous_toFun := (map f).continuous
  continuous_invFun := (map f.symm).continuous

end Bouquet

open Bouquet

variable {G H J K : Type*}

/-- The ordinary presentation complex, including one disk for every
empty word and distinct disks for repeated relators. -/
abbrev Complex (r : J → FreeGroup G) := Attach generator r

theorem presentation_words (w : J → List (G × Bool)) :
    Nonempty (ConeFamily.Space (fun j ↦ loop (walk generator (w j))) ≃ₕ
      Complex (FreeGroup.mk ∘ w)) :=
  raw_words generator w

/-- Change only the names of the relators. -/
def relabel (r : J → FreeGroup G) (e : K ≃ J) : Complex (r ∘ e) ≃ₜ Complex r :=
  ConeFamily.reindex (attachMap generator ∘ r) e

/-- Relabel the generators. -/
theorem rename (r : J → FreeGroup G) (e : G ≃ H) :
    Nonempty (Complex r ≃ₕ Complex (FreeGroup.map e ∘ r)) := by
  let p := attachMap (generator (G := G)) ∘ r
  let q (j : J) := ((congr e).toContinuousMap).comp (p j)
  let d : ConeFamily.Space p ≃ₜ ConeFamily.Space q :=
    ConeFamily.congr (congr e) (Equiv.refl _) (fun _ ↦ Homeomorph.refl _) (fun _ _ ↦ rfl)
  refine ⟨d.toHomotopyEquiv.trans (Classical.choice (ConeFamily.equivalent fun j ↦ ?_))⟩
  change ((congr e).toContinuousMap.comp (loop _)).Homotopic (loop _)
  rw [← loop_map]
  apply loop_homotopic
  rw [realize_map]
  exact realize_rename generator e (r j)

end

end TopologyByExample.PresentationMoves
