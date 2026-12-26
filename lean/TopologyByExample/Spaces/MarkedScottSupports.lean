/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottCodes
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import Mathlib.Topology.Order.ScottTopology
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# A Scott space of supports with isolated marked branches

Starting with the singletons of Cantor space, take the unions of supports
over rapid convergent sequences of codes, including the limiting support.
From all finite stages keep the supports isolating a prescribed set of
branches. Give them the Scott topology of reverse inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order TopologicalSpace PiNat

namespace TopologyByExample.MarkedScottSum

open ScottTower

/-- The support of a code after `n` successive jumps. -/
def support : ℕ → C → Set C
  | 0, x => {x}
  | n + 1, x => {a | ∃ y, Jump x y ∧ a ∈ support n y}

/-- The centres and terms, indexed together. -/
def child : ℕ → C → C
  | 0 => centre
  | i + 1 => term i

/-- Enumerate all leaves of a code at a fixed depth. -/
def leaf : ℕ → ℕ → C → C
  | 0, _ => id
  | n + 1, i => leaf n (Nat.unpair i).2 ∘ child (Nat.unpair i).1

/-- Each fixed leaf is a continuous function of the root code. -/
@[fun_prop] theorem continuous_leaf (n i : ℕ) : Continuous (leaf n i) := by
  induction n generalizing i with
  | zero => exact continuous_id
  | succ n ih =>
    have hc (k : ℕ) : Continuous (child k) := by
      cases k
      · exact continuous_centre
      exact continuous_term _
    exact (ih _).comp (hc _)

/-- The enumeration includes all and only the branches in the support. -/
theorem mem_support {a x : C} {n : ℕ} :
    a ∈ support n x ↔ ∃ i, leaf n i x = a := by
  induction n generalizing x with
  | zero => simp [support, leaf, eq_comm]
  | succ n ih =>
    constructor
    · rintro ⟨y, hy, ha⟩
      obtain ⟨i, hi⟩ := ih.mp ha
      rcases hy with rfl | ⟨j, rfl⟩
      · exact ⟨Nat.pair 0 i, by simpa [leaf, child] using hi⟩
      exact ⟨Nat.pair (j + 1) i, by simpa [leaf, child] using hi⟩
    rintro ⟨i, rfl⟩
    refine ⟨child (Nat.unpair i).1 x, ?_, ih.mpr ⟨(Nat.unpair i).2, rfl⟩⟩
    cases (Nat.unpair i).1 with
    | zero => exact .inl rfl
    | succ j => exact .inr ⟨j, rfl⟩

/-- Membership in a support is closed jointly in the code and the branch. -/
theorem isClosed_graph (n : ℕ) : IsClosed {p : C × C | p.2 ∈ support n p.1} := by
  induction n with
  | zero => exact isClosed_eq continuous_snd continuous_fst
  | succ n ih =>
    let S := {p : C × C × C | Jump p.1 p.2.1} ∩ {p | p.2.2 ∈ support n p.2.1}
    have hc : IsClosed S :=
      (isClosed_jump.preimage (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).inter
        (ih.preimage continuous_snd)
    have he : {p : C × C | p.2 ∈ support (n + 1) p.1} = (fun p ↦ (p.1, p.2.2)) '' S := by
      ext ⟨x, y⟩
      constructor
      · rintro ⟨z, hz, hy⟩
        exact ⟨(x, z, y), ⟨hz, hy⟩, rfl⟩
      rintro ⟨⟨x, z, y⟩, hp, h⟩
      cases h
      exact ⟨z, hp.1, hp.2⟩
    rw [he]
    exact (hc.isCompact.image (by fun_prop)).isClosed

/-- Cantor cylinders are closed. -/
theorem closed_cylinder (x : C) (k : ℕ) : IsClosed (cylinder x k) := by
  rw [cylinder_eq_pi]
  exact isClosed_set_pi fun _ _ ↦ isClosed_discrete _

/-- Each marked branch has a neighbourhood meeting the support at most there. -/
def Isolates (A s : Set C) : Prop :=
  ∀ a ∈ A, ∃ k, ∀ b ∈ s, b ∈ cylinder a k → b = a

/-- The allowed supports. Different codes or depths may give the same point. -/
@[ext] structure Tower (A : Set C) where
  /-- Underlying set of branches. -/
  val : Set C
  /-- The support occurs at some finite stage. -/
  shape : ∃ n x, support n x = val
  /-- The isolation requirement at marked branches. -/
  isolates : Isolates A val

variable {A : Set C}

instance : PartialOrder (Tower A) :=
  PartialOrder.lift (fun p ↦ OrderDual.toDual p.val) fun _ _ h ↦ Tower.ext h

instance : TopologicalSpace (Tower A) := Topology.scott _ univ
instance : Topology.IsScott (Tower A) univ := ⟨rfl⟩

/-- The order on supports is reverse inclusion. -/
theorem le_iff {p q : Tower A} : p ≤ q ↔ q.val ⊆ p.val := Iff.rfl

/-- Specialisation agrees with the order on supports. -/
theorem spec {p q : Tower A} : SpecLE p q ↔ p ≤ q := by
  rw [SpecLE, Topology.IsScott.closure_singleton]
  exact Iff.rfl

instance : ScottTopologySpace (Tower A) where
  isOpen_iff_isScottOpenSpec U := by
    rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ),
      dirSupInaccOn_univ, IsScottOpenSpec, isSaturated_iff_forall_specLE]
    have hd (D : Set (Tower A)) : DirectedOn SpecLE D ↔ DirectedOn (· ≤ ·) D := by
      simp only [DirectedOn, spec]
    have hl (D : Set (Tower A)) (s : Tower A) : IsSpecLUB D s ↔ IsLUB D s := by
      simp only [IsSpecLUB, spec]
      exact Iff.rfl
    simp only [hd, hl, spec]
    exact and_congr ⟨fun h _ hx _ hy ↦ h hy hx, fun h _ _ hy hx ↦ h _ hx _ hy⟩ Iff.rfl

/-- Every support is closed in Cantor space. -/
theorem Tower.isClosed (p : Tower A) : IsClosed p.val := by
  obtain ⟨n, x, hx⟩ := p.shape
  rw [← hx]
  exact (isClosed_graph n).preimage (continuous_const.prodMk continuous_id)

/-- A singleton support. -/
def atom (A : Set C) (x : C) : Tower A where
  val := {x}
  shape := ⟨0, x, rfl⟩
  isolates := by
    intro a _
    by_cases h : a = x
    · exact ⟨0, fun _ hb _ ↦ Eq.trans hb h.symm⟩
    obtain ⟨k, hk⟩ := exists_disjoint_cylinder (s := {x}) isClosed_singleton h
    exact ⟨k, fun _ hb hc ↦ (disjoint_left.mp hk hb hc).elim⟩

instance : Nonempty (Tower A) := ⟨atom A blank⟩

/-- An avoidance condition is Scott open whenever the forbidden set cuts
every support in a compact set. -/
theorem isOpen_disjoint {B : Set C} (hc : ∀ p : Tower A, IsCompact (p.val ∩ B)) :
    IsOpen {p : Tower A | Disjoint p.val B} := by
  apply (Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ)).mpr
  refine ⟨fun _ _ h h' ↦ Disjoint.mono_left (le_iff.mp h) h', ?_⟩
  intro D _ hn hd s hs hu
  by_contra h
  have : Nonempty D := hn.to_subtype
  have hdir : Directed (· ⊇ ·) (fun p : D ↦ p.val.val ∩ B) := by
    intro p q
    obtain ⟨r, hr, hp, hq⟩ := hd _ p.property _ q.property
    exact ⟨⟨r, hr⟩, inter_subset_inter_left _ (le_iff.mp hp),
      inter_subset_inter_left _ (le_iff.mp hq)⟩
  have hne (p : D) : (p.val.val ∩ B).Nonempty :=
    not_disjoint_iff_nonempty_inter.mp fun hd ↦ h ⟨p.val, p.property, hd⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    _ hdir hne (fun p ↦ hc p.val) (fun p ↦ (hc p.val).isClosed)
  have hub : atom A x ∈ upperBounds D := fun p hp ↦
    le_iff.mpr (singleton_subset_iff.mpr (mem_iInter.mp hx ⟨p, hp⟩).1)
  exact disjoint_left.mp hu (le_iff.mp (hs.2 hub) (mem_singleton x))
    (mem_iInter.mp hx (Classical.arbitrary D)).2

/-- A cylinder punctured at a marked branch can be avoided by a Scott open set. -/
theorem isOpen_isolate {a : C} (ha : a ∈ A) (k : ℕ) :
    IsOpen {p : Tower A | ∀ b ∈ p.val, b ∈ cylinder a k → b = a} := by
  have he : {p : Tower A | ∀ b ∈ p.val, b ∈ cylinder a k → b = a} =
      {p | Disjoint p.val (cylinder a k \ {a})} := by
    ext p
    simp [disjoint_left]
  rw [he]
  refine isOpen_disjoint fun p ↦ ?_
  obtain ⟨l, hl⟩ := p.isolates a ha
  have eq : p.val ∩ (cylinder a k \ {a}) = (p.val ∩ cylinder a k) \ cylinder a l := by
    ext b
    constructor
    · rintro ⟨hb, hk, hn⟩
      exact ⟨⟨hb, hk⟩, fun h ↦ hn (hl b hb h)⟩
    rintro ⟨⟨hb, hk⟩, hn⟩
    exact ⟨hb, hk, fun h ↦ hn ((show b = a from h).symm ▸ self_mem_cylinder a l)⟩
  rw [eq]
  exact ((p.isClosed.inter (closed_cylinder a k)).sdiff
    (isOpen_cylinder (fun _ ↦ Bool) a l)).isCompact

open SmythPowerdomain

/-- Sum of the marked support tower and the Smyth powerdomain of the marked subspace. -/
abbrev Space (A : Set C) := Tower A ⊕ SmythPowerdomain A

/-- A cylinder isolates a point, or misses the support. -/
def Alone (a : C) (k : ℕ) (s : Set C) : Prop := ∀ b ∈ s, b ∈ cylinder a k → b = a

/-- On a compact family a single isolating cylinder works at a fixed mark. -/
theorem uniform_isolation {S : Set (Tower A)} (hc : IsCompact S) (a : A) :
    ∃ k, ∀ p ∈ S, Alone a.val k p.val := by
  let V (k : ℕ) := {p : Tower A | Alone a.val k p.val}
  have hmono : Monotone V := fun _ _ h _ hp b hb ht ↦ hp b hb (cylinder_anti _ h ht)
  refine hc.elim_directed_cover V (isOpen_isolate a.property) ?_ hmono.directed_le
  exact fun p _ ↦ mem_iUnion.mpr (p.isolates _ a.property)

/-- The singleton in the Smyth summand. -/
def singleton (a : A) : SmythPowerdomain A :=
  ⟨{a}, singleton_nonempty _, isCompact_singleton, isSaturated_of_t1Space _⟩

end TopologyByExample.MarkedScottSum
