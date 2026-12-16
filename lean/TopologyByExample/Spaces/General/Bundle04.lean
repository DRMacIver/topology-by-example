/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Fintype.Perm
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.GroupTheory.Subgroup.Center
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Order.Ideal
public import Mathlib.Topology.Separation.Hausdorff
import all TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.GroupsAndActions.Bundle01

/-!
# `TopologyByExample.Spaces.General.Bundle04`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.IncidenceExamples
section _Consolidated_001

/-!
# Five incidence spaces

The examples use two elementary abelian groups, the infinite cyclic group,
and two products with the symmetric group on three letters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence

/-- A group with incidence labels and one of three rigidity hypotheses. -/
structure Model where
  /-- Underlying group. -/
  G : Type
  /-- The group law. -/
  [group : Group G]
  /-- The group is countable. -/
  [countable : Countable G]
  /-- The group is infinite. -/
  [infinite : Infinite G]
  /-- Conjugacy classes are finite. -/
  fc : FC G
  /-- Set defining the blocks. -/
  S : Set G
  /-- Distinguishing difference counts. -/
  labels : Labels S
  /-- Boolean groups, asymmetric labels on abelian groups, or noncommuting involutions. -/
  rigidity : (∀ g : G, g⁻¹ = g) ∨
    ((∀ a b : G, a * b = b * a) ∧ ∀ a : G, ∃ x ∈ S, a * x⁻¹ ∉ S) ∨
    ∃ a b : G, a⁻¹ = a ∧ b⁻¹ = b ∧ a * b ≠ b * a

attribute [instance] Model.group Model.countable Model.infinite

namespace Model

variable (M : Model)

/-- The incidence space associated with the model. -/
abbrev X := Point M.S

/-- The point stabilizer is trivial. -/
theorem sharp : Sharp M.S := by
  rcases M.rigidity with hi | ⟨hc, ha⟩ | ⟨a, b, ha, hb, hn⟩
  · exact sharp_boolean M.labels M.fc hi
  · let : CommGroup M.G := { M.group with mul_comm := hc }
    exact sharp_asymmetric M.labels ha
  · exact sharp_involutions M.labels M.fc ha hb hn

/-- Commutativity transfers to the whole homeomorphism group. -/
theorem comm (hc : ∀ a b : M.G, a * b = b * a) : AbelianHomeomorphismGroup M.X := by
  let : CommGroup M.G := { M.group with mul_comm := hc }
  exact abelian M.sharp

/-- Noncommuting translations persist. -/
theorem noncomm (h : ∃ a b : M.G, a * b ≠ b * a) : ¬ AbelianHomeomorphismGroup M.X := by
  obtain ⟨a, b, hn⟩ := h
  exact not_abelian hn

/-- Non-Boolean groups fail to interchange a pair. -/
theorem nonbool (h : ∃ a : M.G, a⁻¹ ≠ a) : ¬ BihomogeneousSpace M.X := by
  obtain ⟨a, ha⟩ := h
  exact not_bihomogeneous M.sharp ha

/-- An element of infinite order rules out torsion. -/
theorem aperiodic (h : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬ TorsionHomeomorphismGroup M.X := by
  obtain ⟨g, hg⟩ := h
  exact not_torsion hg

/-- Incidence spaces here have infinitely many points. -/
theorem not_finite : ¬ Finite M.X := not_finite_iff_infinite.mpr inferInstance

end Model

local instance multCountable {A : Type} [Countable A] : Countable (Multiplicative A) :=
  Multiplicative.toAdd.countable_iff.mpr inferInstance

local instance multInfinite {A : Type} [Infinite A] : Infinite (Multiplicative A) :=
  Multiplicative.toAdd.infinite_iff.mpr inferInstance

/-- Direct sum of countably many cyclic groups of order n. -/
abbrev V (n : ℕ) := Multiplicative (ℕ →₀ ZMod n)

/-- Every vector over the field with two elements is its own inverse. -/
theorem neg_two (g : V 2) : g⁻¹ = g := by
  apply Multiplicative.toAdd.injective
  apply Finsupp.ext
  intro i
  simp only [toAdd_inv, Finsupp.neg_apply]
  exact (by decide : ∀ a : ZMod 2, -a = a) _

/-- The countable elementary abelian 2-group incidence example. -/
noncomputable def boolean : Model where
  G := V 2
  fc := fc_comm _
  S := (exists_labels (V 2)).choose
  labels := (exists_labels (V 2)).choose_spec
  rigidity := Or.inl neg_two

/-- Every element is its own inverse. -/
theorem boolean_inv : ∀ a : boolean.G, a⁻¹ = a := neg_two

/-- A seed with one horizontal and one vertical generator in the ternary group. -/
theorem ternary_seed : ∃ S : Set (V 3), Labels S ∧ ∀ a : V 3, ∃ x ∈ S, a * x⁻¹ ∉ S := by
  let p : V 3 := Multiplicative.ofAdd (Finsupp.single 0 1)
  let q : V 3 := Multiplicative.ofAdd (Finsupp.single 1 1)
  apply exists_asymmetric p q
  all_goals
    intro he
    have h₀ := congrArg (fun g : V 3 ↦ g.toAdd 0) he
    have h₁ := congrArg (fun g : V 3 ↦ g.toAdd 1) he
    simp [p, q, show (1 : ZMod 3) + 1 ≠ 0 by decide] at h₀ h₁

/-- The countable elementary abelian 3-group incidence example. -/
noncomputable def ternary : Model where
  G := V 3
  fc := fc_comm _
  S := ternary_seed.choose
  labels := ternary_seed.choose_spec.1
  rigidity := Or.inr (Or.inl ⟨mul_comm, ternary_seed.choose_spec.2⟩)

/-- Ternary translations commute. -/
theorem ternary_comm : ∀ a b : ternary.G, a * b = b * a := mul_comm (G := V 3)

/-- A generator of order three differs from its inverse. -/
theorem ternary_nonbool : ∃ a : ternary.G, a⁻¹ ≠ a := by
  change ∃ a : V 3, a⁻¹ ≠ a
  refine ⟨Multiplicative.ofAdd (Finsupp.single 0 1), fun h ↦ ?_⟩
  have he := congrArg (fun g : V 3 ↦ g.toAdd 0) h
  simp only [toAdd_inv, toAdd_ofAdd, Finsupp.coe_neg, Pi.neg_apply, Finsupp.single_eq_same] at he
  revert he
  decide

/-- Cubing annihilates the ternary group. -/
theorem ternary_torsion : ∀ g : ternary.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  change ∀ g : V 3, ∃ n : ℕ, 0 < n ∧ g ^ n = 1
  intro g
  refine ⟨3, by decide, ?_⟩
  apply Multiplicative.toAdd.injective
  apply Finsupp.ext
  intro i
  simp only [toAdd_pow, Finsupp.smul_apply, toAdd_one, Finsupp.zero_apply]
  exact (by decide : ∀ a : ZMod 3, (3 : ℕ) • a = 0) _

/-- The points 0, 1 and 3 give a seed on the integers. -/
theorem cyclic_seed : ∃ S : Set (Multiplicative ℤ), Labels S ∧
    ∀ a : Multiplicative ℤ, ∃ x ∈ S, a * x⁻¹ ∉ S := by
  apply exists_asymmetric (Multiplicative.ofAdd 1) (Multiplicative.ofAdd 3) <;> decide

/-- Infinite cyclic incidence example. -/
noncomputable def cyclic : Model where
  G := Multiplicative ℤ
  fc := fc_comm _
  S := cyclic_seed.choose
  labels := cyclic_seed.choose_spec.1
  rigidity := Or.inr (Or.inl ⟨mul_comm, cyclic_seed.choose_spec.2⟩)

/-- Integer translations commute. -/
theorem cyclic_comm : ∀ a b : cyclic.G, a * b = b * a := mul_comm (G := Multiplicative ℤ)

private theorem generator (n : ℕ) (hn : 0 < n) :
    (Multiplicative.ofAdd (1 : ℤ)) ^ n ≠ 1 := by
  intro h
  have he := congrArg Multiplicative.toAdd h
  simp at he
  omega

/-- Integer translation by one has infinite order. -/
theorem cyclic_order : ∃ g : cyclic.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 :=
  ⟨Multiplicative.ofAdd (1 : ℤ), generator⟩

/-- Permutations of three letters. -/
abbrev D := Equiv.Perm (Fin 3)
/-- The first adjacent transposition. -/
def a : D := Equiv.swap 0 1
/-- The second adjacent transposition. -/
def b : D := Equiv.swap 1 2
private theorem noncomm : a * b ≠ b * a := by
  intro h
  have := DFunLike.congr_fun h 0
  exact (by decide : (a * b) 0 ≠ (b * a) 0) this

/-- All conjugates have the same second component. -/
theorem fc_prod (A : Type) [CommGroup A] : FC (D × A) := by
  intro g
  apply ((finite_univ (α := D)).prod (finite_singleton g.2)).subset
  rintro _ ⟨x, rfl⟩
  simp [mul_assoc]

/-- Adjacent transpositions do not commute. -/
theorem noncomm_prod (A : Type) [CommGroup A] :
    (a, (1 : A)) * (b, 1) ≠ (b, 1) * (a, 1) :=
  fun he ↦ noncomm (congrArg Prod.fst he)

/-- Product of the permutation group with an infinite countable abelian group. -/
noncomputable def product (A : Type) [CommGroup A] [Countable A] [Infinite A] : Model where
  G := D × A
  fc := fc_prod A
  S := (exists_labels (D × A)).choose
  labels := (exists_labels (D × A)).choose_spec
  rigidity := Or.inr (Or.inr ⟨(a, 1), (b, 1), by simp [a], by simp [b], noncomm_prod A⟩)

/-- A nonabelian torsion incidence example. -/
noncomputable def periodic : Model := product (V 2)

/-- A nonabelian incidence example with an element of infinite order. -/
noncomputable def mixed : Model := product (Multiplicative ℤ)

/-- Transpositions in the finite factor fail to commute. -/
theorem periodic_noncomm : ∃ x y : periodic.G, x * y ≠ y * x :=
  ⟨(a, 1), (b, 1), noncomm_prod (V 2)⟩

/-- Transpositions in the finite factor fail to commute. -/
theorem mixed_noncomm : ∃ x y : mixed.G, x * y ≠ y * x :=
  ⟨(a, 1), (b, 1), noncomm_prod (Multiplicative ℤ)⟩

/-- Every element of the product with the Boolean group has finite order. -/
theorem periodic_order : ∀ g : periodic.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  change ∀ g : D × V 2, ∃ n : ℕ, 0 < n ∧ g ^ n = 1
  intro g
  refine ⟨Fintype.card D * 2, Nat.mul_pos Fintype.card_pos (by decide), ?_⟩
  apply Prod.ext
  · simp [pow_mul, pow_card_eq_one]
  · rw [Nat.mul_comm, pow_mul]
    have he : g.2 ^ 2 = 1 := by
      rw [pow_two]
      exact (congrArg (· * g.2) (neg_two g.2).symm).trans (inv_mul_cancel _)
    simp [he]

/-- Translation by one on the integer factor has infinite order. -/
theorem mixed_order : ∃ g : mixed.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 := by
  change ∃ g : D × Multiplicative ℤ, ∀ n : ℕ, 0 < n → g ^ n ≠ 1
  exact ⟨(1, Multiplicative.ofAdd 1), fun n hn h ↦
    generator n hn (by simpa using congrArg Prod.snd h)⟩

end TopologyByExample.Spaces.Incidence

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ContactGraph
section _Consolidated_002

/-!
# A graph with an action of an incidence group

Attach a private leaf to each point of a point-block incidence graph.
The optional apex, indexed by a subsingleton type, is adjacent to every vertex.
The leaves distinguish points from blocks even if the incidence graph admits dualities.

This file was written by Codex (OpenAI GPT-6.3 Astra and GPT-6) under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.Spaces.ContactGraph

open Incidence (Model)

/-- The four kinds of vertices. Use Empty or Unit for the apex index. -/
inductive V (M : Model) (A : Type) where
  | pt (x : M.G)
  | block (i : M.G)
  | leaf (x : M.G)
  | apex (a : A)

open V

variable {M : Model} {A : Type}

/-- The contact relation includes the diagonal. -/
def Touch : V M A → V M A → Prop
  | apex _, _ | _, apex _ => True
  | pt x, pt y | block x, block y | leaf x, leaf y => x = y
  | pt x, block i | block i, pt x => i⁻¹ * x ∈ M.S
  | pt x, leaf y | leaf y, pt x => x = y
  | _, _ => False

/-- Left translation acts on all three ordinary layers. -/
def shift (g : M.G) : V M A → V M A
  | pt x => pt (g * x)
  | block x => block (g * x)
  | leaf x => leaf (g * x)
  | apex a => apex a

@[simp] theorem shift_one (x : V M A) : shift 1 x = x := by cases x <;> simp [shift]

theorem shift_mul (g h : M.G) (x : V M A) : shift (g * h) x = shift g (shift h x) := by
  cases x <;> simp [shift, mul_assoc]

theorem symm {x y : V M A} (h : Touch x y) : Touch y x := by
  cases x <;> cases y <;> simp_all [Touch, eq_comm]

theorem touch_shift (g : M.G) (x y : V M A) :
    Touch (shift g x) (shift g y) ↔ Touch x y := by
  cases x <;> cases y <;> simp [Touch, shift, mul_assoc]

/-- A state is a nonempty set of colours avoiding the two opposite colours together. -/
def Legal (s : Set (Fin 4)) : Prop := s.Nonempty ∧ ¬ (0 ∈ s ∧ 2 ∈ s)

/-- The local constraints shared by both kinds of colourings. -/
structure Valid (c : V M A → Set (Fin 4)) : Prop where
  legal : ∀ x, Legal (c x)
  compatible : ∀ x y, Touch x y → 0 ∈ c x → 2 ∉ c y
  apex : ∀ a, c (.apex a) = {1}

/-- Finite shift tests will generate the topology. The leaf orbit realizes all finite
patterns, and the two separation requirements recover exactly the contact relation. -/
structure Paint (M : Model) (A : Type) where
  /-- The nonempty set of colours carried by each vertex. -/
  c : V M A → Set (Fin 4)
  valid : Valid c
  sep : ∀ x y, x ≠ y → ∃ g : M.G, Disjoint (c (shift g x)) (c (shift g y))
  apart : ∀ x y, ¬Touch x y → ∃ g : M.G, c (shift g x) = {0} ∧ c (shift g y) = {2}
  rich : ∀ (T : Set M.G), T.Finite → ∀ d : M.G → Set (Fin 4),
    (∀ t ∈ T, Legal (d t)) → ∃ b : M.G, ∀ t ∈ T, c (.leaf (t * b)) = d t

/-- The fourth colour marks just the identity among point vertices. -/
def Paint.Marked (P : Paint M A) : Prop :=
  (∀ g, 3 ∈ P.c (.pt g) ↔ g = 1) ∧ P.c (.pt 1) = {3}

/-- Two central translations reproduce every prescribed finite window but their product
changes the colour at the identity. Both translations can avoid a prescribed finite set. -/
def Paint.Recurrent (P : Paint M A) : Prop :=
  P.c (.pt 1) = {3} ∧
    ∀ T : Set (V M A), T.Finite → ∀ F : Set M.G, F.Finite →
      ∃ a b : M.G, (∀ g, a * g = g * a) ∧ (∀ g, b * g = g * b) ∧ a ∉ F ∧ b ∉ F ∧
        (∀ x ∈ T, P.c (shift a x) = P.c x ∧ P.c (shift b x) = P.c x) ∧
        P.c (shift (a * b) (.pt 1)) = {1}

end TopologyByExample.Spaces.ContactGraph

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.ContactAvoidance
section _Consolidated_003

/-!
# Separating finite patterns in a contact graph

For distinct multipliers `a` and `b`, only finitely many `z` can give contact for
the same ordinary vertex pair at both `a * z` and `b * z`. In one orientation
of a point-block pair this follows from finite block intersections. In the
other orientation the two labels have a fixed nonidentity right difference.

If every translation caused a contact, a free ultrafilter on the varying
factor `z` would select a pair for each multiplier. No pair can be selected
twice, contradicting finiteness of the patterns.

The subgroup and exclusion refinements are by Codex (OpenAI GPT-6).
This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.Spaces.ContactGraph

open Incidence (Model Point)

variable {M : Model} {A : Type}

private theorem point_block {a b : M.G} (hab : a ≠ b) (x i : M.G) :
    {z : M.G | i⁻¹ * (a * z * x) ∈ M.S ∧ i⁻¹ * (b * z * x) ∈ M.S}.Finite := by
  have hn : a⁻¹ * i ≠ b⁻¹ * i := fun h ↦ hab (inv_injective (mul_right_cancel h))
  let f (z : M.G) : Point M.S := ⟨z * x⟩
  have hi : Function.Injective f := fun _ _ h ↦ mul_right_cancel (congrArg Point.val h)
  refine ((Incidence.block_inter M.labels M.fc hn).preimage hi.injOn).subset ?_
  intro z hz
  change (a⁻¹ * i)⁻¹ * (z * x) ∈ M.S ∧ (b⁻¹ * i)⁻¹ * (z * x) ∈ M.S
  change i⁻¹ * (a * z * x) ∈ M.S ∧ i⁻¹ * (b * z * x) ∈ M.S at hz
  simpa only [mul_inv_rev, inv_inv, mul_assoc] using hz

private theorem block_point {a b : M.G} (hab : a ≠ b) (i x : M.G) :
    {z : M.G | (a * z * i)⁻¹ * x ∈ M.S ∧ (b * z * i)⁻¹ * x ∈ M.S}.Finite := by
  let d := x⁻¹ * a * b⁻¹ * x
  have hd : d ≠ 1 := by
    intro h
    apply hab
    have he := congrArg (fun t ↦ x * t * x⁻¹ * b) h
    simpa [d, mul_assoc] using he
  let f (z : M.G) := (a * z * i)⁻¹ * x
  have hi : Function.Injective f := by
    intro z w h
    change (a * z * i)⁻¹ * x = (a * w * i)⁻¹ * x at h
    exact mul_left_cancel (mul_right_cancel (inv_injective (mul_right_cancel h)))
  refine ((M.labels.finite d hd).preimage hi.injOn).subset ?_
  rintro z ⟨ha, hb⟩
  refine ⟨ha, ?_⟩
  simpa [f, d, mul_assoc] using hb

private theorem common_contacts {a b : M.G} (hab : a ≠ b) (x y : V M A)
    (hx : ∀ c, x ≠ V.apex c) (hy : ∀ c, y ≠ V.apex c) :
    {z : M.G | Touch (shift (a * z) x) y ∧ Touch (shift (b * z) x) y}.Finite := by
  have he (u v : M.G) : {z : M.G | a * z * u = v ∧ b * z * u = v}.Finite := by
    refine (finite_empty (α := M.G)).subset ?_
    rintro z ⟨h, k⟩
    exact False.elim (hab (mul_right_cancel (mul_right_cancel (h.trans k.symm))))
  cases x with
  | apex c => exact (hx c rfl).elim
  | pt u =>
    cases y with
    | apex c => exact (hy c rfl).elim
    | pt v | leaf v => exact he u v
    | block i => exact point_block (M := M) hab u i
  | block i =>
    cases y with
    | apex c => exact (hy c rfl).elim
    | pt v => exact block_point (M := M) hab i v
    | block j => exact he i j
    | leaf _ => simp [shift, Touch]
  | leaf u =>
    cases y with
    | apex c => exact (hy c rfl).elim
    | pt v => exact (he u v).subset fun _ h ↦ ⟨Eq.symm h.1, Eq.symm h.2⟩
    | block _ => simp [shift, Touch]
    | leaf v => exact he u v

private theorem avoid_in (H : Subgroup M.G) [Infinite H]
    (D E : Set (V M A)) (hd : D.Finite) (he : E.Finite)
    (hd' : ∀ a, V.apex a ∉ D) (he' : ∀ a, V.apex a ∉ E)
    (K : Set M.G) (hk : K.Finite) :
    ∃ g : M.G, g ∈ H ∧ g ∉ K ∧ ∀ x ∈ D, ∀ y ∈ E, ¬ Touch (shift g x) y := by
  by_contra h
  push Not at h
  let : Finite D := hd.to_subtype
  let : Finite E := he.to_subtype
  have select (a : H) : ∃ p : ↥D × ↥E,
      ∀ᶠ (z : H) in hyperfilter H, Touch (shift (a.val * z.val) p.1.val) p.2.val := by
    apply (Ultrafilter.eventually_exists_iff (f := hyperfilter H)
      (P := fun (p : ↥D × ↥E) (z : H) ↦ Touch (shift (a.val * z.val) p.1.val) p.2.val)).mp
    have hinj : Function.Injective (fun z : H ↦ a.val * z.val) :=
      fun _ _ e ↦ Subtype.ext (mul_left_cancel e)
    have hK : ∀ᶠ (z : H) in hyperfilter H, a.val * z.val ∉ K :=
      Ultrafilter.compl_mem_iff_notMem.mpr (hk.preimage hinj.injOn).notMem_hyperfilter
    filter_upwards [hK] with z hz
    obtain ⟨x, hx, y, hy, hxy⟩ := h (a.val * z.val) (H.mul_mem a.property z.property) hz
    exact ⟨(⟨x, hx⟩, ⟨y, hy⟩), hxy⟩
  choose p hp using select
  apply not_injective_infinite_finite p
  intro a b heq
  by_contra hab
  have ha := hp a
  rw [heq] at ha
  have hx (c : A) : (p b).1.val ≠ V.apex c := fun h ↦ hd' c (h ▸ (p b).1.property)
  have hy (c : A) : (p b).2.val ≠ V.apex c := fun h ↦ he' c (h ▸ (p b).2.property)
  have hf := common_contacts (a := a.val) (b := b.val) (fun e ↦ hab (Subtype.ext e)) _ _ hx hy
  exact (hf.preimage (Subtype.val_injective (p := (· ∈ H))).injOn).notMem_hyperfilter
    (ha.and (hp b))

/-- A translate of one finite pattern of ordinary vertices avoids all contacts
with another, including coincidences of vertices. -/
public theorem avoid (D E : Set (V M A)) (hd : D.Finite) (he : E.Finite)
    (hd' : ∀ a, V.apex a ∉ D) (he' : ∀ a, V.apex a ∉ E) :
    ∃ g : M.G, ∀ x ∈ D, ∀ y ∈ E, ¬ Touch (shift g x) y := by
  let : Infinite (⊤ : Subgroup M.G) := Infinite.of_injective
    (fun g : M.G ↦ (⟨g, trivial⟩ : (⊤ : Subgroup M.G))) (fun _ _ h ↦ congrArg Subtype.val h)
  obtain ⟨g, _, _, hg⟩ := avoid_in ⊤ D E hd he hd' he' ∅ finite_empty
  exact ⟨g, hg⟩

/-- An infinite centre supplies translates commuting with all neighbourhood tests. -/
public theorem avoid_center [Infinite (Subgroup.center M.G)]
    (D E : Set (V M A)) (hd : D.Finite) (he : E.Finite)
    (hd' : ∀ a, V.apex a ∉ D) (he' : ∀ a, V.apex a ∉ E)
    (K : Set M.G) (hk : K.Finite) :
    ∃ g : M.G, g ∈ Subgroup.center M.G ∧ g ∉ K ∧ ∀ x ∈ D, ∀ y ∈ E, ¬ Touch (shift g x) y :=
  avoid_in _ D E hd he hd' he' K hk

end TopologyByExample.Spaces.ContactGraph

end _Consolidated_003

-- Source: TopologyByExample.Spaces.ContactPaint
section _Consolidated_004

/-!
# Colouring the contact graph

We meet countably many requirements by extending finite colourings. Colour 1 is
neutral. Two vertices without contact can be assigned opposite colours 0 and 2.
On the leaves, we insert every finite pattern of legal colour sets.

We have two choices. In the marked version, only the group identity receives
colour 3 among the points. Alternatively, we ask that every finite window be
replicated at two central translates whose product changes the identity colour.

This file was written by Codex (OpenAI GPT-6.3 Astra and GPT-6) under the direction of
Evgenii Pavlov.
-/

open Set Order

namespace TopologyByExample.Spaces.ContactGraph

open V
open Incidence (Model)

variable {M : Model} {A : Type}

private def Ordinary (x : V M A) : Prop := ∀ a, x ≠ apex a

private theorem diag (x : V M A) : Touch x x := by cases x <;> simp [Touch]

/-- A finite partial assignment, extended by the neutral colour outside its domain. -/
private structure Stage (M : Model) (A : Type) (mark : Bool) where
  D : Set (V M A)
  fin : D.Finite
  ordinary : ∀ x ∈ D, Ordinary x
  root : pt 1 ∈ D
  c : V M A → Set (Fin 4)
  valid : Valid c
  anchor : c (pt 1) = {3}
  marker : mark = true → ∀ g, 3 ∈ c (pt g) ↔ g = 1
  off : ∀ x ∉ D, c x = {1}

variable {mark : Bool}

local instance : Preorder (Stage M A mark) where
  le p q := p.D ⊆ q.D ∧ ∀ x ∈ p.D, q.c x = p.c x
  le_refl _ := ⟨Subset.rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ h k :=
    ⟨h.1.trans k.1, fun x hx ↦ (k.2 x (h.1 hx)).trans (h.2 x hx)⟩

private noncomputable def initial (M : Model) (A : Type) (mark : Bool) : Stage M A mark := by
  classical
  let c (x : V M A) : Set (Fin 4) := if x = pt 1 then {3} else {1}
  refine ⟨{pt 1}, finite_singleton _, ?_, mem_singleton _, c, ?_, ?_, ?_, ?_⟩
  · rintro _ rfl a
    simp
  · constructor
    · intro x
      unfold c
      split <;> simp [Legal]
    · intro x y _ h
      unfold c at h
      split at h <;> simp at h
    · simp [c]
  · simp [c]
  · intro _ g
    by_cases h : g = 1 <;> simp [c, h]
  · intro x h
    simp [c, show x ≠ pt 1 from h]

private theorem extend (p : Stage M A mark) (E : Set (V M A)) (he : E.Finite)
    (far : ∀ x ∈ E, ∀ y ∈ p.D, ¬ Touch x y) (d : V M A → Set (Fin 4))
    (legal : ∀ x ∈ E, Legal (d x))
    (marker : mark = true → ∀ g, pt g ∈ E → 3 ∉ d (pt g))
    (compat : ∀ x ∈ E, ∀ y ∈ E, Touch x y → 0 ∈ d x → 2 ∉ d y) :
    ∃ q : Stage M A mark, p ≤ q ∧ ∀ x ∈ E, x ∈ q.D ∧ q.c x = d x := by
  classical
  let c (x : V M A) := if x ∈ E then d x else p.c x
  have outside (x) (hx : x ∈ p.D) : x ∉ E := fun h ↦ far x h x hx (diag x)
  have ordinary (x) (hx : x ∈ E) : Ordinary x := by
    rintro a rfl
    exact far _ hx _ p.root trivial
  have hv : Valid c := by
    constructor
    · intro x
      unfold c
      split
      · exact legal _ ‹_›
      · exact p.valid.legal _
    · intro x y hxy
      unfold c
      split <;> rename_i hx <;> split <;> rename_i hy
      · exact compat x hx y hy hxy
      · rw [p.off y (fun h ↦ far x hx y h hxy)]
        simp
      · rw [p.off x (fun h ↦ far y hy x h (symm hxy))]
        simp
      · exact p.valid.compatible x y hxy
    · intro a
      have h : apex a ∉ E := fun ha ↦ ordinary _ ha a rfl
      simp [c, h, p.valid.apex]
  have hm (hmark : mark = true) (g) : 3 ∈ c (pt g) ↔ g = 1 := by
    by_cases h : pt g ∈ E
    · have hn : g ≠ 1 := fun heq ↦ outside _ p.root (heq ▸ h)
      simp [c, h, hn, marker hmark g h]
    · simpa only [c, h, ↓reduceIte] using p.marker hmark g
  let q : Stage M A mark := ⟨p.D ∪ E, p.fin.union he, fun x h ↦ h.elim (p.ordinary x) (ordinary x),
    Or.inl p.root, c, hv, by simp [c, outside _ p.root, p.anchor], hm, fun x h ↦ by
      have : x ∉ p.D ∧ x ∉ E := not_or.mp h
      simp [c, this.2, p.off _ this.1]⟩
  exact ⟨q, ⟨subset_union_left, fun x h ↦ by simp [q, c, outside _ h]⟩,
    fun x h ↦ ⟨Or.inr h, by simp [q, c, h]⟩⟩

private def PairGoal (u v : V M A) (p : Stage M A mark) : Prop :=
  ∃ g : M.G, shift g u ∈ p.D ∧ shift g v ∈ p.D ∧ p.c (shift g u) = {0} ∧
    (u ≠ v → Disjoint (p.c (shift g u)) (p.c (shift g v))) ∧
    (¬ Touch u v → p.c (shift g v) = {2})

private theorem pair_extend (p : Stage M A mark) (u v : V M A) (hu : Ordinary u) (hv : Ordinary v) :
    ∃ q, PairGoal u v q ∧ p ≤ q := by
  classical
  let D : Set (V M A) := {u, v}
  have hd : D.Finite := (finite_singleton v).insert _
  have ha (a : A) : apex a ∉ D := by simp [D, Ne.symm (hu a), Ne.symm (hv a)]
  obtain ⟨g, hg⟩ := avoid D p.D hd p.fin ha (fun a h ↦ p.ordinary _ h a rfl)
  let x := shift g u
  let y := shift g v
  have hf : ∀ z ∈ ({x, y} : Set (V M A)), ∀ t ∈ p.D, ¬ Touch z t := by
    rintro _ (rfl | rfl)
    · exact hg u (Or.inl rfl)
    · exact hg v (Or.inr rfl)
  let d (z : V M A) : Set (Fin 4) := if z = x then {0} else if Touch u v then {1} else {2}
  have hl (z) (_ : z ∈ ({x, y} : Set (V M A))) : Legal (d z) := by
    unfold d
    split_ifs <;> simp [Legal]
  have hm (a) (_ : pt a ∈ ({x, y} : Set (V M A))) : 3 ∉ d (pt a) := by
    unfold d
    split_ifs <;> simp
  have hc : ∀ a ∈ ({x, y} : Set (V M A)), ∀ b ∈ ({x, y} : Set (V M A)),
      Touch a b → 0 ∈ d a → 2 ∉ d b := by
    rintro a ha b hb hab h0 h2
    have hx : a = x := by
      by_contra h
      by_cases ht : Touch u v <;> simp [d, h, ht] at h0
    have hy : b = y := hb.resolve_left (fun h ↦ by simp [d, h] at h2)
    rw [hx, hy] at hab
    have ht := (touch_shift g u v).mp hab
    by_cases h : b = x <;> simp [d, h, ht] at h2
  obtain ⟨q, hq, h⟩ := extend p {x, y} ((finite_singleton _).insert _) hf d hl (fun _ ↦ hm) hc
  obtain ⟨h₁, hx⟩ := h x (Or.inl rfl)
  obtain ⟨h₂, hy⟩ := h y (Or.inr rfl)
  have hs (hne : u ≠ v) : y ≠ x := by
    intro he
    have := congrArg (shift g⁻¹) he
    simp only [x, y, ← shift_mul, inv_mul_cancel, shift_one] at this
    exact hne this.symm
  refine ⟨q, ⟨g, h₁, h₂, ?_, ?_, ?_⟩, hq⟩
  · exact hx.trans (by simp [d])
  · intro hn
    change Disjoint (q.c x) (q.c y)
    by_cases ht : Touch u v <;> simp [hx, hy, d, hs hn, ht]
  · intro ht
    exact hy.trans (by simp [d, hs (fun h ↦ ht (h ▸ diag u)), ht])

private def coord : V M A → M.G
  | pt x | block x | leaf x => x
  | apex _ => 1

private abbrev Pattern (M : Model) := Σ T : Finset M.G, ↥T → {s // Legal s}

private def LeafGoal (w : Pattern M) (p : Stage M A mark) : Prop :=
  ∃ b : M.G, ∀ t : w.1, leaf (t.val * b) ∈ p.D ∧ p.c (leaf (t.val * b)) = (w.2 t).val

private theorem leaf_extend (p : Stage M A mark) (w : Pattern M) :
    ∃ q, LeafGoal w q ∧ p ≤ q := by
  classical
  let bad := ⋃ t : w.1, (fun y ↦ t.val⁻¹ * coord y) '' p.D
  have hbad : bad.Finite := finite_iUnion fun _ ↦ p.fin.image _
  obtain ⟨b, hb⟩ := hbad.exists_notMem
  let f : ↥w.1 → V M A := fun t ↦ leaf (t.val * b)
  have hi : Function.Injective f := fun _ _ h ↦ Subtype.ext (mul_right_cancel (leaf.inj h))
  have hfar : ∀ x ∈ range f, ∀ y ∈ p.D, ¬ Touch x y := by
    rintro _ ⟨t, rfl⟩ y hy ht
    have he : t.val * b = coord y := by
      cases y with
      | apex a => exact (p.ordinary _ hy a rfl).elim
      | leaf x => exact ht
      | block i => exact ht.elim
      | pt x => exact Eq.symm ht
    exact hb (mem_iUnion.mpr ⟨t, y, hy, by simp [← he]⟩)
  let d := Function.extend f (fun t ↦ (w.2 t).val) (fun _ ↦ {1})
  have hd (t) : d (f t) = (w.2 t).val := hi.extend_apply _ _ _
  have hl : ∀ x ∈ range f, Legal (d x) := by
    rintro _ ⟨t, rfl⟩
    rw [hd]
    exact (w.2 t).property
  have hm : ∀ g, pt g ∈ range f → 3 ∉ d (pt g) := by
    rintro g ⟨t, h⟩
    cases h
  have hc : ∀ x ∈ range f, ∀ y ∈ range f, Touch x y → 0 ∈ d x → 2 ∉ d y := by
    rintro _ ⟨t, rfl⟩ _ ⟨u, rfl⟩ h h0 h2
    have he : f t = f u := congrArg leaf (show t.val * b = u.val * b from h)
    exact (hl _ (mem_range_self t)).2 ⟨h0, he.symm ▸ h2⟩
  obtain ⟨q, hq, h⟩ := extend p _ (finite_range f) hfar d hl (fun _ ↦ hm) hc
  exact ⟨q, ⟨b, fun t ↦ ⟨(h _ (mem_range_self t)).1,
    (h _ (mem_range_self t)).2.trans (hd t)⟩⟩, hq⟩

/-- Copy an older colouring on the whole current domain, including the neutral
colours at vertices outside the older domain. -/
private theorem copy [Infinite (Subgroup.center M.G)] (hm : mark = false)
    (p : Stage M A mark) (F : Finset M.G) (d : V M A → Set (Fin 4)) (hd : Valid d) :
    ∃ a : M.G, (∀ g, a * g = g * a) ∧ a ∉ F ∧ shift a (pt 1) ∉ p.D ∧
      ∃ q : Stage M A mark, p ≤ q ∧ ∀ x ∈ p.D, shift a x ∈ q.D ∧ q.c (shift a x) = d x := by
  have no (u : A) : apex u ∉ p.D := fun h ↦ p.ordinary _ h u rfl
  obtain ⟨a, ha, hf, far⟩ := avoid_center p.D p.D p.fin p.fin no no F F.finite_toSet
  have inv (x : V M A) : shift a⁻¹ (shift a x) = x := by
    rw [← shift_mul, inv_mul_cancel, shift_one]
  let e (x : V M A) := d (shift a⁻¹ x)
  have he (x : V M A) : e (shift a x) = d x := by simp only [e, inv]
  have away : ∀ x ∈ shift a '' p.D, ∀ y ∈ p.D, ¬ Touch x y := by
    rintro _ ⟨x, hx, rfl⟩
    exact far x hx
  obtain ⟨q, hq, h⟩ := extend p _ (p.fin.image (shift a)) away e
    (fun x _ ↦ hd.legal _) (fun h ↦ by simp [hm] at h)
    (fun x _ y _ h ↦ hd.compatible _ _ ((touch_shift a⁻¹ x y).mpr h))
  refine ⟨a, fun g ↦ ((Subgroup.mem_center_iff.mp ha) g).symm, hf,
    fun h ↦ far _ p.root _ h (diag _), q, hq, fun x hx ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := h _ (mem_image_of_mem _ hx)
  exact ⟨h₁, h₂.trans (he x)⟩

private def CopyGoal (T : Finset (V M A)) (F : Finset M.G) (p : Stage M A mark) : Prop :=
  ∃ a b : M.G, (∀ g, a * g = g * a) ∧ (∀ g, b * g = g * b) ∧ a ∉ F ∧ b ∉ F ∧
    (∀ x ∈ T, Ordinary x →
      x ∈ p.D ∧ shift a x ∈ p.D ∧ shift b x ∈ p.D ∧
      p.c (shift a x) = p.c x ∧ p.c (shift b x) = p.c x) ∧
    shift (a * b) (pt 1) ∈ p.D ∧ p.c (shift (a * b) (pt 1)) = {1}

private theorem copy_extend [Infinite (Subgroup.center M.G)] (hm : mark = false)
    (s : Stage M A mark) (T : Finset (V M A)) (F : Finset M.G) :
    ∃ r, CopyGoal T F r ∧ s ≤ r := by
  let p : Stage M A mark := { s with
    D := s.D ∪ {x | x ∈ T ∧ Ordinary x}
    fin := s.fin.union (T.finite_toSet.subset fun _ h ↦ h.1)
    ordinary := fun x h ↦ h.elim (s.ordinary x) (fun h ↦ h.2)
    root := Or.inl s.root
    off := fun y hy ↦ s.off y (fun h ↦ hy (Or.inl h)) }
  have hsp : s ≤ p := ⟨subset_union_left, fun _ _ ↦ rfl⟩
  obtain ⟨a, ha, haf, hfar, q, hpq, hq⟩ := copy hm p F p.c p.valid
  obtain ⟨b, hb, hbf, _, r, hqr, hr⟩ := copy hm q F p.c p.valid
  have hpr := le_trans hpq hqr
  refine ⟨r, ⟨a, b, ha, hb, haf, hbf, ?_, ?_⟩, le_trans hsp hpr⟩
  · intro x hx ho
    have hx' : x ∈ p.D := Or.inr ⟨hx, ho⟩
    obtain ⟨h₁, e₁⟩ := hq x hx'
    obtain ⟨h₂, e₂⟩ := hr x (hpq.1 hx')
    exact ⟨hpr.1 hx', hqr.1 h₁, h₂, (hqr.2 _ h₁).trans (e₁.trans (hpr.2 _ hx').symm),
      e₂.trans (hpr.2 _ hx').symm⟩
  · rw [ha b, shift_mul]
    obtain ⟨h, e⟩ := hr _ (hq _ p.root).1
    exact ⟨h, e.trans (p.off _ hfar)⟩

/-- A countable group and at most one apex give a countable space. -/
public theorem vertices_countable [Subsingleton A] : Countable (V M A) := by
  let f : M.G ⊕ M.G ⊕ M.G ⊕ A → V M A :=
    Sum.elim pt (Sum.elim block (Sum.elim leaf apex))
  apply Function.Surjective.countable (f := f)
  rintro (x | x | x | a)
  · exact ⟨.inl x, rfl⟩
  · exact ⟨.inr (.inl x), rfl⟩
  · exact ⟨.inr (.inr (.inl x)), rfl⟩
  · exact ⟨.inr (.inr (.inr a)), rfl⟩

private abbrev Request (M : Model) (A : Type) :=
  V M A ⊕ ({x : V M A // Ordinary x} × {x : V M A // Ordinary x}) ⊕
    Pattern M ⊕ Finset (V M A) × Finset M.G

private def requests (hi : mark = false → Infinite (Subgroup.center M.G)) :
    Request M A → Cofinal (Stage M A mark)
  | .inl x => ⟨{p | Ordinary x → x ∈ p.D}, by
      intro p
      by_cases h : Ordinary x
      · let q : Stage M A mark := { p with
          D := insert x p.D
          fin := p.fin.insert x
          ordinary := by
            rintro y (rfl | hy)
            · exact h
            · exact p.ordinary y hy
          root := Or.inr p.root
          off := fun y hy ↦ p.off y (fun h ↦ hy (Or.inr h)) }
        exact ⟨q, fun _ ↦ Or.inl rfl, subset_insert _ _, fun _ _ ↦ rfl⟩
      · exact ⟨p, fun ho ↦ (h ho).elim, le_rfl⟩⟩
  | .inr (.inl (x, y)) => ⟨{p | PairGoal x.val y.val p},
      fun p ↦ pair_extend p _ _ x.property y.property⟩
  | .inr (.inr (.inl w)) => ⟨{p | LeafGoal w p}, fun p ↦ leaf_extend p w⟩
  | .inr (.inr (.inr (T, F))) => ⟨{p | mark = false → CopyGoal T F p}, by
      intro p
      by_cases h : mark = false
      · let := hi h
        obtain ⟨q, hq, hp⟩ := copy_extend h p T F
        exact ⟨q, fun _ ↦ hq, hp⟩
      · exact ⟨p, fun he ↦ (h he).elim, le_rfl⟩⟩

private theorem make (M : Model) (A : Type) [Subsingleton A] (mark : Bool)
    (hi : mark = false → Infinite (Subgroup.center M.G)) :
    ∃ P : Paint M A, (mark = true → P.Marked) ∧ (mark = false → P.Recurrent) := by
  classical
  have : Countable (V M A) := vertices_countable
  let : Encodable (Request M A) := Encodable.nonempty_encodable.mpr inferInstance |>.some
  let I := idealOfCofinals (initial M A mark) (requests hi)
  have meet (r : Request M A) : ∃ p : Stage M A mark, p ∈ requests hi r ∧ p ∈ I :=
    cofinal_meets_idealOfCofinals _ _ _
  choose stage goal mem using meet
  let c (x : V M A) := (stage (.inl x)).c x
  have agree (x : V M A) (p : Stage M A mark) (hp : p ∈ I) (hx : x ∈ p.D) : c x = p.c x := by
    obtain ⟨q, _, h, k⟩ := I.directed _ (mem (.inl x)) _ hp
    have hh : Ordinary x → x ∈ (stage (.inl x)).D := goal (.inl x)
    exact (h.2 x (hh (p.ordinary x hx))).symm.trans (k.2 x hx)
  have hv : Valid c := by
    constructor
    · intro x
      exact (stage (.inl x)).valid.legal x
    · intro x y hxy
      obtain ⟨q, hq, h, k⟩ := I.directed _ (mem (.inl x)) _ (mem (.inl y))
      have aux (z : V M A) (hz : stage (.inl z) ≤ q) : c z = q.c z := by
        by_cases ho : Ordinary z
        · exact agree z q hq (hz.1 ((show Ordinary z → z ∈ (stage (.inl z)).D from
            goal (.inl z)) ho))
        · unfold Ordinary at ho
          push Not at ho
          obtain ⟨a, rfl⟩ := ho
          exact ((stage (.inl (apex a))).valid.apex a).trans (q.valid.apex a).symm
      rw [aux x h, aux y k]
      exact q.valid.compatible _ _ hxy
    · intro a
      exact (stage (.inl (apex a))).valid.apex a
  have pair (x y : V M A) (hx : Ordinary x) (hy : Ordinary y) :
      ∃ g : M.G, c (shift g x) = {0} ∧
        (x ≠ y → Disjoint (c (shift g x)) (c (shift g y))) ∧
        (¬ Touch x y → c (shift g y) = {2}) := by
    let r : Request M A := .inr (.inl (⟨x, hx⟩, ⟨y, hy⟩))
    obtain ⟨g, h, k, hp⟩ := (show PairGoal x y (stage r) from goal r)
    refine ⟨g, ?_⟩
    rw [agree _ _ (mem r) h, agree _ _ (mem r) k]
    exact hp
  have sep (x y : V M A) (hne : x ≠ y) :
      ∃ g : M.G, Disjoint (c (shift g x)) (c (shift g y)) := by
    by_cases hx : Ordinary x
    · by_cases hy : Ordinary y
      · obtain ⟨g, _, h, _⟩ := pair _ _ hx hy
        exact ⟨g, h hne⟩
      · unfold Ordinary at hy
        push Not at hy
        obtain ⟨a, rfl⟩ := hy
        obtain ⟨g, h, _⟩ := pair _ _ hx hx
        exact ⟨g, by rw [h, show shift g (apex a) = (apex a : V M A) from rfl, hv.apex]; simp⟩
    · unfold Ordinary at hx
      push Not at hx
      obtain ⟨a, rfl⟩ := hx
      have hy : Ordinary y := fun b he ↦ hne (by rw [he, Subsingleton.elim a b])
      obtain ⟨g, h, _⟩ := pair _ _ hy hy
      exact ⟨g, by rw [h, show shift g (apex a) = (apex a : V M A) from rfl, hv.apex]; simp⟩
  refine ⟨⟨c, hv, sep, ?_, ?_⟩, ?_, ?_⟩
  · intro x y hn
    have hx : Ordinary x := by rintro a rfl; exact hn trivial
    have hy : Ordinary y := by rintro a rfl; exact hn (symm trivial)
    obtain ⟨g, h, _, k⟩ := pair _ _ hx hy
    exact ⟨g, h, k hn⟩
  · intro T ht d hd
    let w : Pattern M := ⟨ht.toFinset, fun t ↦ ⟨d t, hd t (ht.mem_toFinset.mp t.property)⟩⟩
    let r : Request M A := .inr (.inr (.inl w))
    obtain ⟨b, hb⟩ := (show LeafGoal w (stage r) from goal r)
    refine ⟨b, fun t h ↦ ?_⟩
    obtain ⟨hm, he⟩ := hb ⟨t, ht.mem_toFinset.mpr h⟩
    exact (agree _ _ (mem r) hm).trans he
  · intro h
    exact ⟨fun g ↦ (stage (.inl (pt g))).marker h g, (stage (.inl (pt 1))).anchor⟩
  · intro h
    refine ⟨(stage (.inl (pt 1))).anchor, ?_⟩
    intro T ht F hf
    let r : Request M A := .inr (.inr (.inr (ht.toFinset, hf.toFinset)))
    obtain ⟨a, b, ha, hb, haf, hbf, hT, hd, hc⟩ :=
      (show mark = false → CopyGoal ht.toFinset hf.toFinset (stage r) from goal r) h
    refine ⟨a, b, ha, hb, fun h ↦ haf (hf.mem_toFinset.mpr h),
      fun h ↦ hbf (hf.mem_toFinset.mpr h), ?_, (agree _ _ (mem r) hd).trans hc⟩
    intro x hx
    change c (shift a x) = c x ∧ c (shift b x) = c x
    by_cases ho : Ordinary x
    · obtain ⟨h₀, h₁, h₂, h₃⟩ := hT x (ht.mem_toFinset.mpr hx) ho
      rw [agree _ _ (mem r) h₁, agree _ _ (mem r) h₂, agree _ _ (mem r) h₀]
      exact h₃
    · unfold Ordinary at ho
      push Not at ho
      obtain ⟨u, rfl⟩ := ho
      exact ⟨rfl, rfl⟩

/-- A colouring with a unique marker among point vertices. -/
public theorem paint_exists (M : Model) (A : Type) [Subsingleton A] :
    ∃ P : Paint M A, P.Marked := by
  obtain ⟨P, h, _⟩ := make M A true (by simp)
  exact ⟨P, h rfl⟩

/-- Finite windows recur under pairs of shifts whose products change the root colour. -/
public theorem recurrent_exists (M : Model) (A : Type) [Subsingleton A]
    [Infinite (Subgroup.center M.G)] : ∃ P : Paint M A, P.Recurrent := by
  obtain ⟨P, _, h⟩ := make M A false (fun _ ↦ inferInstance)
  exact ⟨P, h rfl⟩

end TopologyByExample.Spaces.ContactGraph

end _Consolidated_004

-- Source: TopologyByExample.Spaces.ContactTopology
section _Consolidated_005

/-!
# A Hausdorff topology realizing the contact graph

At finitely many translates we may require that the colours of a nearby vertex
be contained in those of the given vertex. For two vertices in contact, the
union of their states at every translate is legal. Realizing finitely many of
these unions on a leaf gives a point in the closures of both neighbourhoods.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.Spaces.ContactGraph.Paint

open Incidence (Model)

variable {M : Model} {A : Type} (P : Paint M A)

/-- A basic neighbourhood compares the colours at a finite set of translates. -/
def basic (x : V M A) (T : Set M.G) : Set (V M A) :=
  {y | ∀ t ∈ T, P.c (shift t y) ⊆ P.c (shift t x)}

/-- The topology of finite shift tests. -/
@[instance_reducible] def topology : TopologicalSpace (V M A) where
  IsOpen U := ∀ x ∈ U, ∃ T : Set M.G, T.Finite ∧ P.basic x T ⊆ U
  isOpen_univ _ _ := ⟨∅, finite_empty, subset_univ _⟩
  isOpen_inter _ _ hU hW x hx := by
    obtain ⟨T, hT, h⟩ := hU x hx.1
    obtain ⟨S, hS, k⟩ := hW x hx.2
    exact ⟨T ∪ S, hT.union hS, fun _ hy ↦
      ⟨h (fun t ht ↦ hy t (Or.inl ht)), k (fun t ht ↦ hy t (Or.inr ht))⟩⟩
  isOpen_sUnion _ hs x hx := by
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hx
    obtain ⟨T, hT, h⟩ := hs U hU x hu
    exact ⟨T, hT, h.trans (subset_sUnion_of_mem hU)⟩

/-- An open set contains a finite basic neighbourhood of each of its points. -/
theorem isOpen_iff {U : Set (V M A)} :
    @IsOpen _ P.topology U ↔ ∀ x ∈ U, ∃ T : Set M.G, T.Finite ∧ P.basic x T ⊆ U :=
  Iff.rfl

/-- Finite basic neighbourhoods are open by transitivity of inclusion of states. -/
theorem isOpen_basic (x : V M A) {T : Set M.G} (hT : T.Finite) :
    @IsOpen _ P.topology (P.basic x T) :=
  P.isOpen_iff.mpr fun _ hy ↦ ⟨T, hT, fun _ hz t ht ↦ (hz t ht).trans (hy t ht)⟩

/-- Each test on a single translate is open. -/
theorem isOpen_test (t : M.G) (s : Set (Fin 4)) :
    @IsOpen _ P.topology {x | P.c (shift t x) ⊆ s} := by
  refine P.isOpen_iff.mpr fun _ hx ↦ ⟨{t}, finite_singleton _, fun _ hy ↦ ?_⟩
  exact (hy t (mem_singleton _)).trans hx

/-- The open test for the marker colour. -/
theorem isOpen_marker : @IsOpen _ P.topology {x | P.c x ⊆ {3}} := by
  simpa only [shift_one] using P.isOpen_test 1 {3}

/-- Disjoint states at one translate separate two vertices. -/
theorem t2 : @T2Space (V M A) P.topology := by
  let := P.topology
  constructor
  intro x y hxy
  obtain ⟨t, ht⟩ := P.sep x y hxy
  refine ⟨_, _, P.isOpen_test t (P.c (shift t x)), P.isOpen_test t (P.c (shift t y)),
    Subset.rfl, Subset.rfl, Set.disjoint_left.mpr ?_⟩
  intro z hx hy
  obtain ⟨i, hi⟩ := (P.valid.legal (shift t z)).1
  exact Set.disjoint_left.mp ht (hx hi) (hy hi)

/-- Pulling back a basic neighbourhood multiplies its indices on the right. -/
theorem continuous_shift (g : M.G) :
    letI := P.topology
    Continuous (shift g : V M A → V M A) := by
  let := P.topology
  refine continuous_def.mpr fun U hU ↦ P.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨T, hT, h⟩ := P.isOpen_iff.mp hU (shift g x) hx
  refine ⟨(fun t ↦ t * g) '' T, hT.image _, fun y hy ↦ @h (shift g y) ?_⟩
  intro t ht
  rw [← shift_mul, ← shift_mul]
  exact hy (t * g) ⟨t, ht, rfl⟩

/-- Left translation is a homeomorphism. -/
def shiftHomeomorph (g : M.G) :
    @Homeomorph (V M A) (V M A) P.topology P.topology := by
  let := P.topology
  exact {
    toFun := shift g
    invFun := shift g⁻¹
    left_inv x := by rw [← shift_mul, inv_mul_cancel, shift_one]
    right_inv x := by rw [← shift_mul, mul_inv_cancel, shift_one]
    continuous_toFun := P.continuous_shift g
    continuous_invFun := P.continuous_shift g⁻¹ }

/-- Translation preserves open sets. -/
theorem isOpenMap_shift (g : M.G) :
    letI := P.topology
    IsOpenMap (shift g : V M A → V M A) :=
  by
    let := P.topology
    exact (P.shiftHomeomorph g).isOpenMap

/-- A limit of vertices passing a singleton test retains that colour. -/
private theorem mem_of_mem_closure_test (t : M.G) (i : Fin 4) {z : V M A}
    (hz : z ∈ @closure _ P.topology {w | P.c (shift t w) ⊆ {i}}) :
    i ∈ P.c (shift t z) := by
  let := P.topology
  by_contra hn
  have hz' : P.c (shift t z) ⊆ {i}ᶜ := by
    intro j hj hji
    exact hn ((mem_singleton_iff.mp hji) ▸ hj)
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hz _ (P.isOpen_test t {i}ᶜ) hz'
  obtain ⟨j, hj⟩ := (P.valid.legal (shift t w)).1
  exact hw hj (hw' hj)

/-- If the states at a vertex contain the specified states of a basic neighbourhood,
then any further finite requirements at the vertex can be met inside that neighbourhood. -/
private theorem mem_closure_basic {x z : V M A} {T : Set M.G} (hT : T.Finite)
    (h : ∀ t ∈ T, P.c (shift t x) ⊆ P.c (shift t z)) :
    z ∈ @closure _ P.topology (P.basic x T) := by
  classical
  let := P.topology
  refine mem_closure_iff.mpr fun U hU hz ↦ ?_
  obtain ⟨S, hS, k⟩ := P.isOpen_iff.mp hU z hz
  let d := fun t : M.G ↦ P.c (shift t (if t ∈ T then x else z))
  obtain ⟨b, hb⟩ := P.rich (T ∪ S) (hT.union hS) d fun _ _ ↦ P.valid.legal _
  have hb' (t : M.G) (ht : t ∈ T ∪ S) : P.c (shift t (.leaf b)) = d t := hb t ht
  refine ⟨.leaf b, k ?_, ?_⟩
  · intro t ht
    rw [hb' t (Or.inr ht)]
    by_cases ht' : t ∈ T
    · simpa only [d, ht', ↓reduceIte] using h t ht'
    · simp [d, ht']
  · intro t ht
    rw [hb' t (Or.inl ht)]
    simp [d, ht]

/-- At vertices in contact even the union of the two full states is legal. -/
private theorem legal_union {x y : V M A} (h : Touch x y) : Legal (P.c x ∪ P.c y) := by
  refine ⟨(P.valid.legal x).1.mono subset_union_left, ?_⟩
  rintro ⟨hx | hy, hx' | hy'⟩
  · exact (P.valid.legal x).2 ⟨hx, hx'⟩
  · exact P.valid.compatible x y h hx hy'
  · exact P.valid.compatible y x (ContactGraph.symm h) hy hx'
  · exact (P.valid.legal y).2 ⟨hy, hy'⟩

/-- The contact relation is determined by intersections of closures of neighbourhoods. -/
theorem touch_iff (x y : V M A) :
    letI := P.topology
    Touch x y ↔ ∀ U W : Set (V M A), IsOpen U → IsOpen W → x ∈ U → y ∈ W →
      (closure U ∩ closure W).Nonempty := by
  let := P.topology
  constructor
  · intro h U W hU hW hx hy
    obtain ⟨T, hT, hu⟩ := P.isOpen_iff.mp hU x hx
    obtain ⟨S, hS, hw⟩ := P.isOpen_iff.mp hW y hy
    let d := fun t : M.G ↦ P.c (shift t x) ∪ P.c (shift t y)
    obtain ⟨b, hb⟩ := P.rich (T ∪ S) (hT.union hS) d fun t _ ↦
      P.legal_union ((touch_shift t x y).mpr h)
    have hb' (t : M.G) (ht : t ∈ T ∪ S) : P.c (shift t (.leaf b)) = d t := hb t ht
    refine ⟨.leaf b, closure_mono hu (P.mem_closure_basic hT ?_),
      closure_mono hw (P.mem_closure_basic hS ?_)⟩
    · intro t ht
      rw [hb' t (Or.inl ht)]
      exact subset_union_left
    · intro t ht
      rw [hb' t (Or.inr ht)]
      exact subset_union_right
  · intro h
    by_contra hn
    obtain ⟨t, hx, hy⟩ := P.apart x y hn
    obtain ⟨z, hz, hz'⟩ := h _ _ (P.isOpen_test t {0}) (P.isOpen_test t {2})
      (by simp [hx]) (by simp [hy])
    exact (P.valid.legal (shift t z)).2
      ⟨P.mem_of_mem_closure_test t 0 hz, P.mem_of_mem_closure_test t 2 hz'⟩

end TopologyByExample.Spaces.ContactGraph.Paint

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.PeriodicComponents
section _Consolidated_006

/-!
# Pairwise distinct homogeneous components of exponent six

The number of points that can be interchanged with a fixed point detects the
finite Boolean factor of each incidence group. More generally, a sum of
pairwise nonhomeomorphic hyperconnected incidence spaces inherits a common
period from the summands. Independent translations give uncountably many
homeomorphisms even when the space is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Multiplicative

namespace TopologyByExample.Spaces.Incidence.Periodic

/-- Finite Boolean factor. -/
abbrev B (n : ℕ) := Multiplicative (Fin n → ZMod 2)

/-- The group of translations of component number n. -/
abbrev A (n : ℕ) := V 3 × B n

variable (n : ℕ)

local instance multCountable {T : Type} [Countable T] : Countable (Multiplicative T) :=
  Multiplicative.toAdd.countable_iff.mpr inferInstance

local instance multInfinite {T : Type} [Infinite T] : Infinite (Multiplicative T) :=
  Multiplicative.toAdd.infinite_iff.mpr inferInstance

/-- A seed in the ternary factor gives asymmetric labels. -/
theorem seed : ∃ S : Set (A n), Labels S ∧ ∀ a : A n, ∃ x ∈ S, a * x⁻¹ ∉ S := by
  let p : A n := (ofAdd (Finsupp.single 0 1), 1)
  let q : A n := (ofAdd (Finsupp.single 1 1), 1)
  apply exists_asymmetric p q
  all_goals
    intro he
    have h₀ := congrArg (fun g : A n ↦ g.1.toAdd 0) he
    have h₁ := congrArg (fun g : A n ↦ g.1.toAdd 1) he
    simp [p, q, show (1 : ZMod 3) + 1 ≠ 0 by decide] at h₀ h₁

/-- Labels chosen to rule out inversion. -/
noncomputable def labels : Set (A n) := (seed n).choose

/-- The nth homogeneous space. -/
abbrev X := Point (labels n)

/-- The point stabilizer is trivial. -/
theorem free : Sharp (labels n) :=
  sharp_asymmetric (seed n).choose_spec.1 (seed n).choose_spec.2

/-- Any two nonempty open sets intersect. -/
theorem irreducible : PreirreducibleSpace (X n) :=
  hyperconnected (seed n).choose_spec.1 (fc_comm _)

private theorem two (x : B n) : x ^ 2 = 1 := by
  apply Multiplicative.toAdd.injective
  ext i
  simp only [toAdd_pow, toAdd_one, Pi.smul_apply, Pi.zero_apply]
  exact (by decide : ∀ a : ZMod 2, (2 : ℕ) • a = 0) _

private theorem three (x : V 3) : x ^ 3 = 1 := by
  apply Multiplicative.toAdd.injective
  apply Finsupp.ext
  intro i
  simp only [toAdd_pow, Finsupp.smul_apply, toAdd_one, Finsupp.zero_apply]
  exact (by decide : ∀ a : ZMod 3, (3 : ℕ) • a = 0) _

/-- Each homeomorphism acts by translation. -/
theorem acts (f : X n ≃ₜ X n) : ∃ a : A n, ∀ x, (f x).val = a * x.val := by
  let a := (f ⟨1⟩).val
  have h : left (labels n) a ⟨1⟩ = f ⟨1⟩ := Point.ext (mul_one a)
  have e := (unique (free n)).out (⟨1⟩ : X n) (f ⟨1⟩)
  exact ⟨a, fun x ↦ by rw [e.unique (rfl : f ⟨1⟩ = _) h]; rfl⟩

/-- A common bound for the orders, even as the components vary. -/
theorem sixth (f : X n ≃ₜ X n) (x : X n) : f^[6] x = x := by
  obtain ⟨a, ha⟩ := acts n f
  have he : a ^ 6 = 1 := by
    apply Prod.ext
    · change a.1 ^ 6 = 1
      rw [show 6 = 3 * 2 by decide, pow_mul, three, one_pow]
    · change a.2 ^ 6 = 1
      rw [show 6 = 2 * 3 by decide, pow_mul, two, one_pow]
  have hi (m : ℕ) : (f^[m] x).val = a ^ m * x.val := by
    induction m with
    | zero => simp
    | succ m ih => rw [Function.iterate_succ_apply', ha, ih, pow_succ', mul_assoc]
  exact Point.ext (by rw [hi, he, one_mul])

private theorem axis {m : ℕ} (e : X n ≃ₜ X m) (x : B n) :
    (e ⟨(1, x)⟩).val.1 = (e ⟨1⟩).val.1 := by
  let g := left (labels n) (1, x)
  let f := e.symm.trans (g.trans e)
  have h₁ : f (e ⟨1⟩) = e ⟨(1, x)⟩ := by
    simp [f, g, left]
  have h₂ : f (e ⟨(1, x)⟩) = e ⟨1⟩ := by
    have hx : x * x = 1 := by rw [← sq, two]
    simp [f, g, left, hx, Prod.mk_one_one]
  obtain ⟨a, ha⟩ := acts m f
  have he := ha (e ⟨1⟩)
  rw [h₁] at he
  have hd := ha (e ⟨(1, x)⟩)
  rw [h₂, he, ← mul_assoc] at hd
  have hsq : a * a = 1 := mul_right_cancel (hd.symm.trans (one_mul _).symm)
  have hfst : a.1 * a.1 = 1 := congrArg Prod.fst hsq
  have ht := three a.1
  rw [pow_succ, sq, hfst, one_mul] at ht
  rw [he, Prod.fst_mul, ht, one_mul]

private theorem bound {m : ℕ} (e : X n ≃ₜ X m) : 2 ^ n ≤ (2 : ℕ) ^ m := by
  let t : (Fin n → ZMod 2) → Fin m → ZMod 2 := fun x ↦ (e ⟨(1, ofAdd x)⟩).val.2.toAdd
  have hi : Function.Injective t := by
    intro x y h
    have he : e ⟨(1, ofAdd x)⟩ = e ⟨(1, ofAdd y)⟩ :=
      Point.ext (Prod.ext ((axis n e _).trans (axis n e _).symm) (toAdd.injective h))
    exact ofAdd.injective (congrArg (fun z : X n ↦ z.val.2) (e.injective he))
  simpa [Fintype.card_fun, ZMod.card] using Fintype.card_le_of_injective t hi

/-- The Boolean rank is a topological invariant. -/
theorem rank {m : ℕ} (e : X n ≃ₜ X m) : n = m :=
  (pow_right_strictMono₀ (by decide : (1 : ℕ) < 2)).injective
    (le_antisymm (bound n e) (bound m e.symm))

/-- An infinite family of pairwise nonhomeomorphic incidence spaces with
abelian translation groups and a common period of six. -/
structure System where
  /-- Component indices. -/
  I : Type
  /-- There are infinitely many components. -/
  [infinite : Infinite I]
  /-- Translation groups. -/
  G : I → Type
  /-- Translations in any component commute. -/
  [group : ∀ i, CommGroup (G i)]
  /-- All components are infinite. -/
  [largeGroup : ∀ i, Infinite (G i)]
  /-- The labels defining each topology. -/
  S : ∀ i, Set (G i)
  /-- Each component is hyperconnected. -/
  hyper : ∀ i, PreirreducibleSpace (Point (S i))
  /-- Each point stabilizer is trivial. -/
  sharp : ∀ i, Sharp (S i)
  /-- The sixth iterate is the identity. -/
  power : ∀ i, ∀ f : Point (S i) ≃ₜ Point (S i), ∀ x, f^[6] x = x
  /-- Distinct indices specify nonhomeomorphic spaces. -/
  distinct : ∀ i j, (Point (S i) ≃ₜ Point (S j)) → i = j

attribute [instance] System.infinite System.group System.largeGroup

namespace System

variable (F : System)

/-- The incidence space of a single component. -/
abbrev piece (i : F.I) := Point (F.S i)

/-- The topological sum of the components. -/
abbrev total := Σ i, F.piece i

/-- Each component contains the identity. -/
theorem inhabitedSum : Nonempty F.total := by
  obtain ⟨i⟩ := (inferInstance : Nonempty F.I)
  exact ⟨⟨i, ⟨1⟩⟩⟩

private abbrev part (i : F.I) : Set F.total := range (Sigma.mk (β := F.piece) i)

private theorem inside {i j : F.I} (f : F.total ≃ₜ F.total) {x : F.piece i} {y : F.piece j}
    (h : f ⟨i, x⟩ = ⟨j, y⟩) : f '' part F i ⊆ part F j := by
  let := F.hyper i
  have hc : IsPreconnected (part F i) := isPreconnected_range continuous_sigmaMk
  exact (hc.image f f.continuous.continuousOn).subset_isClopen isClopen_range_sigmaMk
    ⟨⟨j, y⟩, ⟨⟨i, x⟩, ⟨x, rfl⟩, h⟩, y, rfl⟩

private theorem invariant (n : F.I) (f : F.total ≃ₜ F.total) : f '' part F n = part F n := by
  obtain ⟨j, y, he⟩ : ∃ j, ∃ y : F.piece j, f ⟨n, ⟨1⟩⟩ = ⟨j, y⟩ := by
    exact ⟨_, _, (Sigma.eta _).symm⟩
  have eq : f '' part F n = part F j := by
    refine Subset.antisymm (inside F f he) fun z hz ↦ ?_
    exact ⟨f.symm z, inside F f.symm (f.symm_apply_eq.mpr he.symm) ⟨z, hz, rfl⟩,
      f.apply_symm_apply _⟩
  let a (i : F.I) : F.piece i ≃ₜ part F i := IsEmbedding.sigmaMk.toHomeomorph
  have hij := F.distinct n j ((a n).trans ((f.image (part F n)).trans
    ((Homeomorph.setCongr eq).trans (a j).symm)))
  rwa [← hij] at eq

private theorem restrict (n : F.I) (f : F.total ≃ₜ F.total) :
    ∃ g : F.piece n ≃ₜ F.piece n, ∀ x, f ⟨n, x⟩ = ⟨n, g x⟩ := by
  let a : F.piece n ≃ₜ part F n := IsEmbedding.sigmaMk.toHomeomorph
  let b := (f.image (part F n)).trans (Homeomorph.setCongr (invariant F n f))
  refine ⟨a.trans (b.trans a.symm), fun x ↦ ?_⟩
  exact congrArg Subtype.val (a.apply_symm_apply (b (a x))).symm

/-- Every homeomorphism of the sum has order dividing six. -/
theorem periodic : TorsionHomeomorphismGroup F.total where
  out f := by
    refine ⟨6, by decide, funext ?_⟩
    rintro ⟨i, x⟩
    obtain ⟨g, hg⟩ := restrict F i f
    have hi (k : ℕ) : f^[k] ⟨i, x⟩ = ⟨i, g^[k] x⟩ := by
      induction k with
      | zero => rfl
      | succ k ih => rw [Function.iterate_succ_apply', ih, hg, Function.iterate_succ_apply']
    rw [hi, F.power]; rfl

/-- Independent translations commute. -/
theorem commutative : AbelianHomeomorphismGroup F.total where
  out f g := by
    apply Homeomorph.ext
    rintro ⟨i, x⟩
    obtain ⟨a, ha⟩ := restrict F i f
    obtain ⟨b, hb⟩ := restrict F i g
    change g (f ⟨i, x⟩) = f (g ⟨i, x⟩)
    rw [ha, hb, hb, ha]
    exact congrArg (Sigma.mk i) (DFunLike.congr_fun ((abelian (F.sharp i)).out a b) x)

/-- There are infinitely many distinct orbits. -/
theorem many : ¬ FinitelyManyOrbitsSpace F.total := by
  intro h
  let := h.out
  let q (i : F.I) := Quotient.mk (homeoOrbitSetoid F.total) (⟨i, ⟨1⟩⟩ : F.total)
  have hi : Function.Injective q := by
    intro i j he
    obtain ⟨f, hf⟩ := Quotient.exact he
    obtain ⟨g, hg⟩ := restrict F i f
    exact congrArg Sigma.fst ((hg _).symm.trans hf)
  let := Finite.of_injective q hi
  exact _root_.not_finite F.I

/-- Independent translations on the components. -/
noncomputable def shift (a : ∀ i, F.G i) : F.total ≃ₜ F.total where
  toFun y := ⟨y.1, left (F.S y.1) (a y.1) y.2⟩
  invFun y := ⟨y.1, (left (F.S y.1) (a y.1)).symm y.2⟩
  left_inv := by rintro ⟨i, x⟩; simp
  right_inv := by rintro ⟨i, x⟩; simp
  continuous_toFun := continuous_sigma_iff.mpr fun i ↦
    continuous_sigmaMk.comp (left (F.S i) (a i)).continuous
  continuous_invFun := continuous_sigma_iff.mpr fun i ↦
    continuous_sigmaMk.comp (left (F.S i) (a i)).symm.continuous

/-- The orbits are exactly the open summands. -/
theorem orbits : OpenOrbitsSpace F.total where
  out := by
    rintro ⟨i, x⟩
    suffices {y : F.total | ∃ h : F.total ≃ₜ F.total, h ⟨i, x⟩ = y} = part F i by
      rw [this]
      exact isOpen_range_sigmaMk
    ext y
    constructor
    · rintro ⟨h, rfl⟩
      obtain ⟨g, hg⟩ := restrict F i h
      exact ⟨g x, (hg x).symm⟩
    · rintro ⟨z, rfl⟩
      classical
      let a : ∀ j, F.G j := Function.update (fun _ ↦ 1) i (z.val * x.val⁻¹)
      refine ⟨shift F a, congrArg (Sigma.mk i) (Point.ext ?_)⟩
      change a i * x.val = z.val
      simp [a, mul_assoc]

/-- There are uncountably many independent choices of translations. -/
theorem large : ¬ CountableHomeomorphismGroup F.total := by
  intro h
  let := h.out
  have hi : Function.Injective (shift F) := by
    intro a b he
    funext i
    have hx := congrArg (fun f : F.total ≃ₜ F.total ↦ f ⟨i, ⟨1⟩⟩) he
    have ha : a i * 1 = b i * 1 := congrArg (fun z : F.piece i ↦ z.val)
      (sigma_mk_injective (β := F.piece) (i := i) hx)
    simpa using ha
  have := hi.countable
  obtain ⟨e, he⟩ := exists_surjective_nat (∀ i, F.G i)
  let j := Infinite.natEmbedding F.I
  let r := Function.invFun j
  have hr : Function.LeftInverse r j := Function.leftInverse_invFun j.injective
  choose a ha using fun i ↦ exists_ne (1 : F.G i)
  obtain ⟨n, hn⟩ := he (fun i ↦ a i * e (r i) i)
  have hmul : e n (j n) = a (j n) * e n (j n) := by
    simpa only [hr n] using congrFun hn (j n)
  exact ha (j n) (mul_right_cancel (hmul.symm.trans (one_mul _).symm))

/-- Independent nonidentity translations give a fixed-point-free homeomorphism. -/
theorem moves : ¬ HomeomorphismFixedPointProperty F.total := by
  intro h
  choose a ha using fun i ↦ exists_ne (1 : F.G i)
  obtain ⟨⟨i, x⟩, hx⟩ := h.out (shift F a)
  have he : a i * x.val = x.val :=
    congrArg (fun z : F.piece i ↦ z.val) (sigma_mk_injective (β := F.piece) (i := i) hx)
  exact ha i (mul_right_cancel (he.trans (one_mul _).symm))

/-- Each point has a neighbourhood on which every subset is compact. -/
theorem localCompact : LocallyCompactSpace F.total where
  local_compact_nhds := by
    rintro ⟨i, x⟩ U hU
    let s : Set (F.piece i) := Sigma.mk i ⁻¹' U
    have hs : IsCompact s := noetherianSpace_iff_isCompact.mp noetherian _
    exact ⟨_, isOpenMap_sigmaMk.image_mem_nhds (continuous_sigmaMk.continuousAt hU),
      image_preimage_subset _ _, hs.image continuous_sigmaMk⟩

/-- Composition is continuous by local compactness and inversion is the fifth power. -/
theorem compactOpenGroup : CompactOpenHomeoGroup F.total := by
  let := localCompact F
  let : TopologicalSpace (F.total ≃ₜ F.total) := compactOpenHomeoTopology F.total
  have hc : Continuous (fun p : (F.total ≃ₜ F.total) × (F.total ≃ₜ F.total) ↦ p.1.trans p.2) := by
    have ht : Continuous
        (Homeomorph.toContinuousMap : (F.total ≃ₜ F.total) → C(F.total, F.total)) :=
      continuous_induced_dom
    exact continuous_induced_rng.mpr
      (ContinuousMap.continuous_comp'.comp
        ((ht.comp continuous_fst).prodMk (ht.comp continuous_snd)))
  refine ⟨hc, ?_⟩
  let t (f : F.total ≃ₜ F.total) := (((f.trans f).trans f).trans f).trans f
  have eq : Homeomorph.symm (X := F.total) (Y := F.total) = t := by
    funext f
    apply Homeomorph.ext
    rintro ⟨i, x⟩
    apply f.injective
    rw [f.apply_symm_apply]
    obtain ⟨g, hg⟩ := restrict F i f
    change _ = f (f (f (f (f (f ⟨i, x⟩)))))
    rw [hg, hg, hg, hg, hg, hg]
    exact congrArg (Sigma.mk i) (F.power i g x).symm
  rw [eq]
  exact hc.comp ((hc.comp ((hc.comp ((hc.comp
    (continuous_id.prodMk continuous_id)).prodMk continuous_id)).prodMk continuous_id)).prodMk
      continuous_id)

/-- A summand is an infinite hyperconnected subspace. -/
theorem notT2 : ¬ T2Space F.total := by
  intro h
  obtain ⟨i⟩ := (inferInstance : Nonempty F.I)
  let : T2Space (F.piece i) := IsEmbedding.sigmaMk.t2Space
  let := F.hyper i
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (F.piece i)
  exact hxy (isPreirreducible_iff_subsingleton.mp
    PreirreducibleSpace.isPreirreducible_univ
    (mem_univ x) (mem_univ y))

/-- A singleton cannot be dense and closed in an infinite summand. -/
theorem crowded : ¬ HasIsolatedPoint F.total := by
  intro h
  obtain ⟨⟨i, x⟩, hx⟩ := h.exists_isOpen_singleton
  let := F.hyper i
  have ho : IsOpen ({x} : Set (F.piece i)) := by
    simpa [Set.preimage] using hx.preimage (continuous_sigmaMk (σ := F.piece) (i := i))
  obtain ⟨y, hy⟩ := exists_ne x
  have hm := ho.dense (singleton_nonempty x) y
  rw [isClosed_singleton.closure_eq] at hm
  exact hy hm

/-- Points are closed in the topological sum. -/
theorem separated : T1Space F.total where
  t1 := by
    rintro ⟨i, x⟩
    simpa using isClosedMap_sigmaMk (σ := F.piece) (i := i) {x} isClosed_singleton

/-- A dense subset of the sum must meet every component. -/
theorem nonsep [Uncountable F.I] : ¬ SeparableSpace F.total := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense F.total
  refine not_countable_univ (α := F.I) ((hc.image Sigma.fst).mono ?_)
  intro i _
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hd.inter_open_nonempty (part F i) isOpen_range_sigmaMk
    ⟨_, ⟨1⟩, rfl⟩
  exact ⟨_, hx, rfl⟩

end System

/-- The sequence of components with increasing Boolean rank. -/
noncomputable def sequence : System where
  I := ℕ
  G := A
  S := labels
  hyper := irreducible
  sharp := free
  power := sixth
  distinct := fun n _ ↦ rank n

/-- The sum over all finite Boolean ranks. -/
abbrev Y := sequence.total

/-- Countably many countable components. -/
theorem small : Countable sequence.total := inferInstanceAs (Countable (Σ i, X i))

end TopologyByExample.Spaces.Incidence.Periodic

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.PeriodicSpectrum
section _Consolidated_007

/-!
# Uncountably many orbits of exponent two

Choose label multiplicities on a countable Boolean group to distinguish
continuum many clopen summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.Periodic

attribute [local instance] multCountable multInfinite

/-- One set of labels per binary sequence, with distinct spectra. -/
noncomputable def codes := (exists_many_labels (V 2)).choose

/-- Every code gives distinguishing multiplicities. -/
theorem codes_spec (i : ℕ → Bool) : Labels (codes i) :=
  (exists_many_labels (V 2)).choose_spec.1 i

/-- Each translation on a Boolean group is its own inverse. -/
theorem involutive (i : ℕ → Bool) (f : Point (codes i) ≃ₜ Point (codes i))
    (x : Point (codes i)) : f (f x) = x := by
  let a := (f ⟨1⟩).val
  have h : left (codes i) a ⟨1⟩ = f ⟨1⟩ := Point.ext (mul_one a)
  have hu := unique (sharp_boolean (codes_spec i) (fc_comm _) neg_two)
  rw [(hu.out ⟨1⟩ (f ⟨1⟩)).unique (rfl : f ⟨1⟩ = _) h]
  apply Point.ext
  change a * (a * x.val) = x.val
  exact (congrArg (fun b ↦ b * (a * x.val)) (neg_two a).symm).trans (inv_mul_cancel_left _ _)

/-- The incidence summands distinguished by spectra. -/
noncomputable def spectrum : System where
  I := ℕ → Bool
  G _ := V 2
  S := codes
  hyper i := hyperconnected (codes_spec i) (fc_comm _)
  sharp i := sharp_boolean (codes_spec i) (fc_comm _) neg_two
  power i f x := by
    change f (f (f (f (f (f x))))) = x
    rw [involutive, involutive, involutive]
  distinct i j e := (exists_many_labels (V 2)).choose_spec.2
    (spectrum_eq (codes_spec i) (codes_spec j) (fc_comm _) e)

/-- A dense set would have to meet uncountably many summands. -/
theorem notSeparable : ¬ SeparableSpace spectrum.total := by
  have hu : Uncountable (ℕ → Bool) := by
    constructor
    intro h
    obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → Bool)
    obtain ⟨k, hk⟩ := he (fun n ↦ !(e n n))
    have hx := congrFun hk k
    simp at hx
  let : Uncountable spectrum.I := hu
  exact spectrum.nonsep

end TopologyByExample.Spaces.Incidence.Periodic

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.CountableSpectrum
section _Consolidated_008

/-!
# Countably many distinct Boolean incidence components

Restrict the Boolean spectrum to sequences supported at a single coordinate.
The chosen models are countable, compact, connected and pairwise nonhomeomorphic.
Every homeomorphism of the sum preserves each component and acts there by a
translation.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.CountSpec

open Periodic

attribute [local instance] multCountable multInfinite

/-- Choose the binary sequence with its unique true bit in position n. -/
def code (n i : ℕ) := decide (n = i)

/-- A countably infinite restriction of the system of Boolean incidence models. -/
def S : Periodic.System where
  I := ℕ
  G _ := V 2
  S i := codes (code i)
  hyper i := spectrum.hyper (code i)
  sharp i := spectrum.sharp (code i)
  power i := spectrum.power (code i)
  distinct i j e := by
    have h := congrFun (spectrum.distinct (code i) (code j) e) j
    simpa [code] using h

/-- The topological sum of the selected components. -/
abbrev X := S.total

/-- The sum has countably many points. -/
theorem small : Countable X :=
  inferInstanceAs (Countable (Σ i : ℕ, Point (codes (code i))))

/-- Every connected component lies in one clopen summand, all of whose subsets
are compact. -/
theorem compact_component (y : X) : IsCompact (connectedComponent y) := by
  obtain ⟨i, x⟩ := y
  let u : S.piece i → X := Sigma.mk i
  have hs : connectedComponent (⟨i, x⟩ : X) ⊆ range u :=
    isClopen_range_sigmaMk.connectedComponent_subset ⟨x, rfl⟩
  have hc : IsCompact (u ⁻¹' connectedComponent (⟨i, x⟩ : X)) :=
    noetherianSpace_iff_isCompact.mp noetherian _
  simpa only [image_preimage_eq_of_subset hs] using hc.image (show Continuous u from
    continuous_sigmaMk)

end TopologyByExample.Spaces.Incidence.CountSpec

end

end _Consolidated_008
