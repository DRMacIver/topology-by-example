/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Dynamics.PeriodicPts.Lemmas
public import Mathlib.Logic.Equiv.Fin.Rotate
public import TopologyByExample.Theorems.FiniteT0ReductionWeightCurvature
public import TopologyByExample.Theorems.PresentationIdentities.Surgery
import Mathlib.Tactic.Linarith

/-!
# Positive Euler characteristic of a spherical diagram

We enumerate the cycles of the vertex permutation and use binary edge
labels and vertex potentials to prove the strict Euler inequality. Local
curvature bounds now exclude a nonempty spherical diagram.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology.Identities

/-! ## Enumerating the cycles of a permutation

A finite injective self-map partitions the domain into its periodic
orbits. Summing along one cyclic list amounts to summing on the
corresponding fibre. Invariant functions factor through the set of cycles.
-/

section

open Function Set

namespace Orbits

variable {X : Type} (f : X → X)

/-- The cycles, including any fixed points. -/
abbrev Cycles := range (periodicOrbit f)

/-- The cycle of an element. -/
def cycle (x : X) : Cycles f := ⟨periodicOrbit f x, mem_range_self x⟩

/-- Select one representative for each cycle. -/
def root (c : Cycles f) : X := c.property.choose

theorem cycle_root (c : Cycles f) : cycle f (root f c) = c := Subtype.ext c.property.choose_spec

/-- Index on the cycle, before the first return. -/
abbrev Index (c : Cycles f) := Fin (minimalPeriod f (root f c))

/-- Enumerate one cycle in forward order. -/
def entry (c : Cycles f) (k : Index f c) : X := f^[k.val] (root f c)

theorem entry_injective (c : Cycles f) : Injective (entry f c) :=
  fun i j he ↦ Fin.ext (iterate_injOn_Iio_minimalPeriod i.isLt j.isLt he)

theorem rotate {n : ℕ} (k : Fin n) :
    (finRotate _ k).val = (k.val + 1) % n := by
  cases n with
  | zero => exact k.elim0
  | succ n =>
    rcases k with ⟨k, hk⟩
    rcases lt_or_eq_of_le (Nat.le_of_lt_succ hk) with he | rfl
    · rw [finRotate_of_lt he, Nat.mod_eq_of_lt (Nat.succ_lt_succ he)]
    rw [finRotate_last']
    exact (Nat.mod_self _).symm

theorem entry_rotate (c : Cycles f) (k : Index f c) :
    entry f c (finRotate _ k) = f (entry f c k) := by
  rw [entry, entry, rotate, iterate_mod_minimalPeriod_eq, iterate_succ_apply']

variable {f} [Finite X] (hf : Injective f)

include hf

theorem cycle_entry (c : Cycles f) (k : Index f c) : cycle f (entry f c k) = c :=
  (Subtype.ext (periodicOrbit_apply_iterate_eq (hf.mem_periodicPts _) k.val)).trans
    (cycle_root f c)

theorem cycle_apply (x : X) : cycle f (f x) = cycle f x :=
  Subtype.ext (periodicOrbit_apply_eq (hf.mem_periodicPts x))

theorem factor {Y : Type*} (v : X → Y) (h : ∀ x, v (f x) = v x) (x : X) :
    v (root f (cycle f x)) = v x := by
  have he : root f (cycle f x) ∈ periodicOrbit f x := by
    have hj : periodicOrbit f (root f (cycle f x)) = periodicOrbit f x :=
      congrArg Subtype.val (cycle_root f (cycle f x))
    rw [← hj]
    exact self_mem_periodicOrbit (hf.mem_periodicPts _)
  obtain ⟨n, hn⟩ := (mem_periodicOrbit_iff (hf.mem_periodicPts x)).mp he
  rw [← hn]
  clear hn
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', h, ih]

theorem complete (c : Cycles f) (x : X) (e : cycle f x = c) :
    ∃ k : Index f c, entry f c k = x := by
  have he : x ∈ periodicOrbit f (root f c) := by
    rw [show periodicOrbit f (root f c) = periodicOrbit f x from
      congrArg Subtype.val ((cycle_root f c).trans e.symm)]
    exact self_mem_periodicOrbit (hf.mem_periodicPts _)
  obtain ⟨n, hn⟩ := (mem_periodicOrbit_iff (hf.mem_periodicPts _)).mp he
  have hp := minimalPeriod_pos_of_mem_periodicPts (hf.mem_periodicPts (root f c))
  exact ⟨⟨n % _, Nat.mod_lt _ hp⟩, iterate_mod_minimalPeriod_eq.trans hn⟩

omit [Finite X] in
theorem sum [Fintype X] [DecidableEq (Cycles f)] {Y : Type*} [AddCommMonoid Y]
    (w : X → Y) (c : Cycles f) :
    ∑ x ∈ Finset.univ.filter (fun x ↦ cycle f x = c), w x =
      ∑ k : Index f c, w (entry f c k) := by
  symm
  refine Finset.sum_bij (fun k _ ↦ entry f c k) (fun k _ ↦ ?_)
    (fun _ _ _ _ h ↦ entry_injective _ _ h) ?_ (fun _ _ ↦ rfl)
  · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, cycle_entry hf c k⟩
  · intro x hx
    obtain ⟨k, hk⟩ := complete hf c x (Finset.mem_filter.mp hx).2
    exact ⟨k, Finset.mem_univ _, hk⟩

end Orbits

end

/-! ## Euler obstruction for spherical diagrams

Sum binary edge labels around the faces. For any prescribed vector of
sums the labellings giving that vector differ only by gradients of vertex
potentials. One potential value can be normalized. This proves the strict
Euler inequality that excludes a nonpositive curvature assignment.
-/

section

open Function

variable {I J G S : Type} {W : J → List (I × Bool)}
  {F : Faces W G S} {E : F.Dart → F.Dart}

namespace Faces

variable (F : Faces W G S) (E : F.Dart → F.Dart)

/-- Go to the next corner around the same vertex. -/
def swivel (d : F.Dart) : F.Dart := E (F.prev d)

/-- Vertices of the polygon gluing, including the cycles of length one
when a side is folded back along its neighbour. -/
abbrev Vertex := Orbits.Cycles (F.swivel E)

/-- Source vertex of a dart. -/
def vertex : F.Dart → F.Vertex E := Orbits.cycle (F.swivel E)

/-- Represent each undirected edge by its occurrence with positive letter. -/
abbrev Edge := {d : F.Dart // (F.letter d).2 = true}

theorem sum_face [Fintype S] [DecidableEq S] {Y : Type*} [AddCommMonoid Y] (w : F.Dart → Y)
    (s : S) : ∑ d ∈ Finset.univ.filter (fun d : F.Dart ↦ d.1 = s), w d =
      ∑ k : F.Pos s, w ⟨s, k⟩ := by
  symm
  refine Finset.sum_bij (fun k _ ↦ ⟨s, k⟩) (fun k _ ↦ ?_) ?_ ?_ (fun _ _ ↦ rfl)
  · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, rfl⟩
  · intro k _ l _ he
    exact eq_of_heq (Sigma.mk.inj he).2
  · rintro ⟨t, j⟩ hj
    have he : t = s := (Finset.mem_filter.mp hj).2
    subst t
    exact ⟨j, Finset.mem_univ _, rfl⟩

theorem count_face [Fintype S] [DecidableEq S] (s : S) :
    (Finset.univ.filter (fun d : F.Dart ↦ d.1 = s)).card = (W (F.index s)).length := by
  simpa [Pos] using F.sum_face (fun _ ↦ (1 : ℕ)) s

end Faces

namespace ClosedDiagram

variable [Group G] {a : I → G} (D : ClosedDiagram a F E)

include D

theorem swivel_injective : Injective (F.swivel E) := by
  intro x y h
  exact (show LeftInverse F.next F.prev from F.next_prev).injective (D.twice.injective h)

theorem sign (x : F.Dart) : (F.letter (E x)).2 = !(F.letter x).2 := by
  rw [D.opposite]
  rfl

/-- Edge represented by its positive occurrence. -/
def edge (d : F.Dart) : F.Edge :=
  if h : (F.letter d).2 then ⟨d, h⟩ else ⟨E d, by rw [D.sign]; simpa using h⟩

theorem edge_self (e : F.Edge) : D.edge e.val = e := by
  rw [edge, dite_eq_left e.property]

theorem edge_pair (d : F.Dart) : D.edge (E d) = D.edge d := by
  apply Subtype.ext
  cases h : (F.letter d).2 <;> simp [edge, D.sign, h, D.twice _]

/-- The two oriented occurrences of each edge. -/
def sides : F.Edge × Bool ≃ F.Dart where
  toFun e := cond e.2 e.1.val (E e.1.val)
  invFun d := (D.edge d, (F.letter d).2)
  left_inv := by
    rintro ⟨e, _ | _⟩
    · simp only [Bool.cond_false, D.edge_pair, D.edge_self, D.sign, e.property, Bool.not_true]
    · simp only [Bool.cond_true, D.edge_self, e.property]
  right_inv := by
    intro d
    by_cases h : (F.letter d).2
    · simp only [h, edge, dite_eq_left, Bool.cond_true]
    · simp [Bool.eq_false_iff.mpr h, edge, D.twice _]

theorem edge_count [Fintype S] : Fintype.card F.Dart = 2 * Fintype.card F.Edge := by
  rw [← Fintype.card_congr D.sides, Fintype.card_prod, Fintype.card_bool, mul_comm]

/-- Sums of an edge labeling around each face. -/
def sums (m : F.Edge → ZMod 2) (s : S) : ZMod 2 :=
  ∑ k : F.Pos s, m (D.edge ⟨s, k⟩)

variable [Finite S]

theorem potential (z : F.Vertex E) (m m' : F.Edge → ZMod 2)
    (h : D.sums m = D.sums m') :
    ∃ w : F.Vertex E → ZMod 2, w z = 0 ∧
      ∀ d, w (F.vertex E (F.next d)) - w (F.vertex E d) = m (D.edge d) - m' (D.edge d) := by
  let n := fun d ↦ m (D.edge d) - m' (D.edge d)
  have hn (d : F.Dart) : n (E d) = n d := by simp [n, D.edge_pair]
  have hz (s : S) : F.SumZero n s := by
    unfold Faces.SumZero n
    rw [Finset.sum_sub_distrib]
    exact sub_eq_zero.mpr (congrFun h _)
  obtain ⟨v, hv, he⟩ := D.sphere n hn hz
  have hw (d : F.Dart) : v (F.swivel E d) = v d := by rw [Faces.swivel, he, Faces.next_prev]
  let w := v ∘ Orbits.root (F.swivel E)
  have e (d : F.Dart) : w (F.vertex E d) = v d := Orbits.factor D.swivel_injective v hw d
  refine ⟨fun x ↦ w x - w z, sub_self _, fun d ↦ ?_⟩
  rw [sub_sub_sub_cancel_right, e, e, hv, add_sub_cancel_left]

omit [Finite S] in
/-- A spherical diagram with at least one dart has positive Euler
characteristic. Orientations and connectedness of the underlying space
are not needed for the binary label count. -/
theorem positive [Fintype S] [Fintype (F.Vertex E)] [Nonempty F.Dart] :
    Fintype.card F.Edge < Fintype.card S + Fintype.card (F.Vertex E) := by
  classical
  obtain ⟨x⟩ := ‹Nonempty F.Dart›
  let z := F.vertex E x
  have h (m : F.Edge → ZMod 2) := D.potential z m (invFun D.sums (D.sums m))
    (invFun_eq ⟨m, rfl⟩).symm
  choose w hz hw using h
  let code := fun m ↦ (D.sums m, w m)
  have hi : Injective code := by
    intro m n he
    have h1 : D.sums m = D.sums n := congrArg Prod.fst he
    have h2 : w m = w n := congrArg Prod.snd he
    funext e
    have h3 := hw m e.val
    rw [h1, h2, hw n, D.edge_self] at h3
    exact (sub_left_inj.mp h3).symm
  have hs : ¬ Surjective code := by
    intro hs
    obtain ⟨m, hm⟩ := hs (0, 1)
    have he : w m = 1 := congrArg Prod.snd hm
    have hz' := hz m
    rw [he, Pi.one_apply] at hz'
    exact one_ne_zero hz'
  have hc := Fintype.card_lt_of_injective_not_surjective code hi hs
  rw [Fintype.card_prod, Fintype.card_fun, Fintype.card_fun, Fintype.card_fun,
    ZMod.card, ← pow_add] at hc
  exact lt_of_not_ge fun h ↦ hc.not_ge (Nat.pow_le_pow_right (by decide) h)

/-- Corner weights satisfying both local curvature bounds exclude a
nonempty spherical diagram. -/
theorem impossible [Nonempty F.Dart] (w : F.Dart → ℚ)
    (hV : ∀ (n : ℕ), 0 < n → ∀ l : Fin n → F.Dart, Injective l →
      (∀ i, l (finRotate _ i) = F.swivel E (l i)) → 2 ≤ ∑ i, w (l i))
    (hF : ∀ s, (∑ k : F.Pos s, w ⟨s, k⟩) ≤ ((W (F.index s)).length : ℚ) - 2) : False := by
  classical
  let := Fintype.ofFinite S
  let := Fintype.ofFinite (F.Vertex E)
  have h := euler_nonpos_of_corner_weights (F.vertex E) Sigma.fst w D.edge_count (by
    intro c
    rw [Faces.vertex, Orbits.sum D.swivel_injective]
    exact hV _ (minimalPeriod_pos_of_mem_periodicPts (D.swivel_injective.mem_periodicPts _))
      _ (Orbits.entry_injective _ _) (Orbits.entry_rotate _ _)) (by
    intro s
    rw [F.sum_face w s, F.count_face s]
    exact hF _)
  have hp : (Fintype.card F.Edge : ℚ) < Fintype.card S + Fintype.card (F.Vertex E) := by
    exact_mod_cast D.positive
  linarith

end ClosedDiagram

end

end TopologyByExample.PresentationHomology.Identities
