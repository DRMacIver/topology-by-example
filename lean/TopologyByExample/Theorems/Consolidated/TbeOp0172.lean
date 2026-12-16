/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Complex.Log
public import Mathlib.Basic.Countable.Basic
public import Mathlib.Basic.Finite.Prod
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Set.Card

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0172`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0172/Angle.lean
section _Consolidated_001

/-!
# The first gap in the image of a vertex

For a nonempty compact set on the real line, consider the infimum of all omitted
values strictly above its minimum. The entire interval from the minimum through
this infimum belongs to the set. Suppose the images of a finite set of vertices
have the property that each nonempty sublevel cut at an omitted value forces a
nonempty sublevel cut at every neighbor. Then all neighbors of the vertex with
the earliest gap have to contain its gap's lower endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Angle

/-- The first possible break in a compact set above its minimum. -/
def firstGap (A : Set ℝ) : ℝ := sInf {t | t ∉ A ∧ sInf A < t}

theorem interval_subset {A : Set ℝ} (hc : IsCompact A) (hn : A.Nonempty) :
    Icc (sInf A) (firstGap A) ⊆ A := by
  intro r hr
  rcases hr.1.eq_or_lt with h | h
  · exact h ▸ hc.sInf_mem hn
  have hu : Ioo (sInf A) r ⊆ A := by
    intro t ht
    by_contra ha
    have hl : firstGap A ≤ t := csInf_le
      (show BddBelow {s | s ∉ A ∧ sInf A < s} from ⟨_, fun _ hs ↦ hs.2.le⟩) ⟨ha, ht.1⟩
    exact ht.2.not_ge (hr.2.trans hl)
  exact hc.isClosed.closure_subset (closure_mono hu (by
    rw [closure_Ioo h.ne]
    exact ⟨h.le, le_rfl⟩))

/-- The earliest gap forces a common value for the neighbors. -/
theorem common_value {V : Type} [Finite V] [Nonempty V] (adj : V → V → Prop)
    (A : V → Set ℝ) (hc : ∀ i, IsCompact (A i)) (hn : ∀ i, (A i).Nonempty)
    (hh : ∀ i j, adj i j → ∀ t, t ∉ A i → (∃ x ∈ A i, x < t) → ∃ y ∈ A j, y < t) :
    ∃ i t, ∀ j, adj i j → t ∈ A j := by
  obtain ⟨i, hi⟩ := Finite.exists_min fun i ↦ firstGap (A i)
  refine ⟨i, firstGap (A i), fun j hij ↦ interval_subset (hc j) (hn j) ⟨?_, hi j⟩⟩
  obtain ⟨r, hr⟩ := (hc i).bddAbove
  have hm := (hc i).sInf_mem (hn i)
  apply le_csInf (s := {t | t ∉ A i ∧ sInf (A i) < t})
  · exact ⟨r + 1, fun h ↦ (lt_add_one r).not_ge (hr h), (hr hm).trans_lt (lt_add_one _)⟩
  · rintro t ⟨ht, hlt⟩
    obtain ⟨y, hy, hy'⟩ := hh i j hij t ht ⟨_, hm, hlt⟩
    exact (csInf_le (hc j).bddBelow hy).trans hy'.le

/-- The usual argument, cut at an arbitrary point `p`. -/
def cut (p z : Circle) : ℝ := Complex.arg (((-1 : Circle) * (z / p) : Circle) : ℂ)

theorem injective_cut (p : Circle) : Injective (cut p) :=
  fun _ _ h ↦ div_left_inj.mp (mul_left_cancel (Circle.injective_arg h))

theorem continuousAt_cut {p z : Circle} (h : z ≠ p) : ContinuousAt (cut p) z := by
  let f := fun w : Circle ↦ (-1 : Circle) * (w / p)
  have hf : Continuous f := continuous_const.mul (continuous_id.div' continuous_const)
  have he : (f z : ℂ) ∈ Complex.slitPlane := by
    refine Complex.mem_slitPlane_iff_arg.mpr ⟨?_, Circle.coe_ne_zero _⟩
    intro he
    have he' : f z = -1 := Circle.injective_arg (by
      simp only [Circle.coe_neg, Circle.coe_one, Complex.arg_neg_one]
      exact he)
    exact h (div_eq_one.mp (mul_left_cancel (he'.trans (mul_one _).symm)))
  exact (Complex.continuousAt_arg he).comp (f := fun w ↦ (f w : ℂ))
    (continuous_subtypeVal.comp hf).continuousAt

/-- Sublevel sets cut at a missing value are clopen on a clopen domain. -/
theorem clopen_sublevel {W : Type} [TopologicalSpace W] {U : Set W} {g : W → ℝ}
    (hu : IsClopen U) (hg : ∀ x ∈ U, ContinuousAt g x) {t : ℝ} (ht : t ∉ g '' U) :
    IsClopen (U ∩ g ⁻¹' Iio t) := by
  constructor
  · have he : U ∩ g ⁻¹' Iio t = U ∩ g ⁻¹' Iic t := by
      ext x
      exact ⟨fun h ↦ ⟨h.1, le_of_lt h.2⟩,
        fun h ↦ ⟨h.1, lt_of_le_of_ne h.2 (fun he ↦ ht ⟨_, h.1, he⟩)⟩⟩
    rw [he]
    exact (show ContinuousOn g U from fun x hx ↦ (hg x hx).continuousWithinAt)
      |>.preimage_isClosed_of_isClosed hu.isClosed isClosed_Iic
  · exact isOpen_iff_mem_nhds.mpr fun x hx ↦ Filter.inter_mem (hu.isOpen.mem_nhds hx.1)
      ((hg x hx.1).preimage_mem_nhds (isOpen_Iio.mem_nhds hx.2))

end Angle

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_001

-- Source: TbeOp0172/Graph.lean
section _Consolidated_002

/-!
# Finite connected graphs and connected epimorphisms

These are finite reflexive symmetric graphs, with connectivity expressed by constancy
of predicates that agree across every edge. The projective approach follows
A. Panagiotopoulos and S. Solecki, *A combinatorial model for the Menger curve*,
arXiv:1803.02516, §§3–4.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

/-- A nonempty finite connected reflexive undirected graph. -/
structure Graph where
  /-- Vertex set. -/
  V : Type
  finite : Finite V
  nonempty : Nonempty V
  /-- Reflexive symmetric adjacency relation. -/
  adj : V → V → Prop
  refl : ∀ x, adj x x
  symm : ∀ {x y}, adj x y → adj y x
  conn : ∀ P : V → Prop, (∀ x y, adj x y → (P x ↔ P y)) → ∀ x y, P x ↔ P y

attribute [instance] Graph.finite Graph.nonempty

/-- A map onto vertices and edges, with connected fibers. -/
structure CEpi (A B : Graph) where
  /-- The function on vertices. -/
  f : A.V → B.V
  onto : Surjective f
  hom : ∀ {x y}, A.adj x y → B.adj (f x) (f y)
  lift : ∀ a b, B.adj a b → ∃ x y, f x = a ∧ f y = b ∧ A.adj x y
  fibers : ∀ b (P : A.V → Prop),
    (∀ x y, f x = b → f y = b → A.adj x y → (P x ↔ P y)) →
      ∀ x y, f x = b → f y = b → (P x ↔ P y)

namespace CEpi

variable {A B C D : Graph}

instance : CoeFun (CEpi A B) (fun _ => A.V → B.V) := ⟨CEpi.f⟩

@[ext] theorem ext {f g : CEpi A B} (h : ∀ x, f x = g x) : f = g := by
  cases f
  cases g
  congr
  exact funext h

/-- The identity map is a connected epimorphism. -/
def id (A : Graph) : CEpi A A where
  f x := x
  onto := surjective_id
  hom h := h
  lift a b h := ⟨a, b, rfl, rfl, h⟩
  fibers := by
    intro b P _ x y hx hy
    change x = b at hx
    change y = b at hy
    rw [hx, hy]

@[simp] theorem id_apply (x : A.V) : id A x = x := rfl

/-- Vertex choices on the fibers of an epimorphism. -/
def sectionMap (f : CEpi A B) (b : B.V) : A.V := (f.onto b).choose

@[simp] theorem apply_sectionMap (f : CEpi A B) (b : B.V) : f (f.sectionMap b) = b :=
  (f.onto b).choose_spec

/-- Connected epimorphisms compose. -/
def comp (g : CEpi B C) (f : CEpi A B) : CEpi A C where
  f x := g (f x)
  onto := g.onto.comp f.onto
  hom h := g.hom (f.hom h)
  lift a b h := by
    obtain ⟨x, y, rfl, rfl, hxy⟩ := g.lift a b h
    obtain ⟨u, v, rfl, rfl, huv⟩ := f.lift x y hxy
    exact ⟨u, v, rfl, rfl, huv⟩
  fibers := by
    intro c P hp x y hx hy
    let Q := fun b => P (f.sectionMap b)
    have hq : ∀ u, g (f u) = c → (P u ↔ Q (f u)) := by
      intro u hu
      exact f.fibers (f u) P (fun i j hi hj => hp i j (hi ▸ hu) (hj ▸ hu))
        _ _ rfl (f.apply_sectionMap (f u))
    refine (hq x hx).trans (Iff.trans ?_ (hq y hy).symm)
    apply g.fibers c Q _ _ _ hx hy
    intro a b ha hb hab
    obtain ⟨u, v, rfl, rfl, huv⟩ := f.lift a b hab
    exact (hq u ha).symm.trans ((hp u v ha hb huv).trans (hq v hb))

@[simp] theorem comp_apply (g : CEpi B C) (f : CEpi A B) (x : A.V) :
    (g.comp f) x = g (f x) := rfl

@[simp] theorem id_comp (f : CEpi A B) : (id B).comp f = f := by ext; rfl

@[simp] theorem comp_id (f : CEpi A B) : f.comp (id A) = f := by ext; rfl

theorem comp_assoc (h : CEpi C D) (g : CEpi B C) (f : CEpi A B) :
    (h.comp g).comp f = h.comp (g.comp f) := by ext; rfl

end CEpi

/-- An inverse sequence of finite graphs and connected epimorphisms. -/
structure Tower where
  /-- The successive finite graphs. -/
  obj : ℕ → Graph
  /-- Bonding maps from later to earlier stages. -/
  π : ∀ {m n : ℕ}, m ≤ n → CEpi (obj n) (obj m)
  self : ∀ m, π (le_refl m) = CEpi.id _
  comp : ∀ {m n k : ℕ} (h : m ≤ n) (i : n ≤ k), π (h.trans i) = (π h).comp (π i)

/-- Every finite extension problem factors through a later stage. -/
def Tower.Generic (S : Tower) : Prop :=
  ∀ n (B : Graph) (f : CEpi B (S.obj n)), ∃ m, ∃ h : n ≤ m,
    ∃ g : CEpi (S.obj m) B, f.comp g = S.π h

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_002

-- Source: TbeOp0172/Amalgam.lean
section _Consolidated_003

/-!
# Amalgamation for connected graph epimorphisms

The ordinary pullback gives amalgamation for connected epimorphisms.
The pointed construction in `Reserve` uses a variant of this pullback.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

variable {A B C D : Graph}

/-- A connected set of vertices, possibly empty. -/
def Joined (A : Graph) (P : A.V → Prop) : Prop :=
  ∀ Q : A.V → Prop, (∀ x y, P x → P y → A.adj x y → (Q x ↔ Q y)) →
    ∀ x y, P x → P y → (Q x ↔ Q y)

namespace CEpi

/-- A connected epimorphism pulls back connected vertex sets to connected sets. -/
theorem joined_preimage (f : CEpi A B) {P : B.V → Prop} (hP : Joined B P) :
    Joined A (fun x => P (f x)) := by
  intro Q hQ x y hx hy
  let T := fun b => Q (f.sectionMap b)
  have ht : ∀ u, P (f u) → (Q u ↔ T (f u)) := by
    intro u hu
    exact f.fibers (f u) Q (fun i j hi hj =>
      hQ i j (hi.symm ▸ hu : P (f i)) (hj.symm ▸ hu : P (f j)))
      _ _ rfl (f.apply_sectionMap (f u))
  refine (ht x hx).trans (Iff.trans ?_ (ht y hy).symm)
  apply hP T _ _ _ hx hy
  intro a b ha hb hab
  obtain ⟨u, v, rfl, rfl, huv⟩ := f.lift a b hab
  exact (ht u ha).symm.trans ((hQ u v ha hb huv).trans (ht v hb))

/-- A connected epimorphism pulls back an entire edge to a connected subgraph. -/
theorem joined_edge (f : CEpi A B) {a b : B.V} (h : B.adj a b) :
    Joined A (fun x => f x = a ∨ f x = b) := by
  refine f.joined_preimage (P := fun z => z = a ∨ z = b) ?_
  intro Q hQ x y hx hy
  apply hQ x y hx hy
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
  all_goals first | assumption | apply B.refl | exact B.symm h

end CEpi

/-- Conditions on a relation that make both projections connected epimorphisms. -/
structure Span (B C : Graph) where
  /-- Pairs of vertices retained in the span. -/
  R : B.V → C.V → Prop
  left : ∀ x y, B.adj x y → ∃ a b, R x a ∧ R y b ∧ C.adj a b
  right : ∀ x y, C.adj x y → ∃ a b, R a x ∧ R b y ∧ B.adj a b
  row : ∀ x, Joined C (R x)
  col : ∀ y, Joined B (fun x => R x y)

namespace Span

variable (S : Span B C)

/-- The vertices of the span. -/
def V := {p : B.V × C.V // S.R p.1 p.2}

/-- Projection to the left vertex. -/
def fst (p : S.V) : B.V := (show Subtype _ from p).val.1
/-- Projection to the right vertex. -/
def snd (p : S.V) : C.V := (show Subtype _ from p).val.2

theorem mem (p : S.V) : S.R (S.fst p) (S.snd p) := (show Subtype _ from p).property

/-- Two pairs are adjacent if both coordinates are adjacent. -/
def adj (p q : S.V) := B.adj (S.fst p) (S.fst q) ∧ C.adj (S.snd p) (S.snd q)

theorem const_row (x : B.V) (P : S.V → Prop)
    (h : ∀ a b, S.fst a = x → S.fst b = x → S.adj a b → (P a ↔ P b)) :
    ∀ a b, S.fst a = x → S.fst b = x → (P a ↔ P b) := by
  let Q (y : C.V) := ∃ h : S.R x y, P ⟨(x, y), h⟩
  have hQ : ∀ a b, S.R x a → S.R x b → C.adj a b → (Q a ↔ Q b) := by
    intro a b ha hb hab
    have hm := h ⟨(x, a), ha⟩ ⟨(x, b), hb⟩ rfl rfl ⟨B.refl _, hab⟩
    exact ⟨fun ⟨_, hv⟩ => ⟨hb, hm.mp hv⟩, fun ⟨_, hv⟩ => ⟨ha, hm.mpr hv⟩⟩
  rintro ⟨⟨a, b⟩, hab⟩ ⟨⟨c, d⟩, hcd⟩ (rfl : a = x) (rfl : c = a)
  have hm := S.row _ Q hQ b d hab hcd
  exact ⟨fun hp => (hm.mp ⟨hab, hp⟩).choose_spec, fun hp => (hm.mpr ⟨hcd, hp⟩).choose_spec⟩

theorem const_col (y : C.V) (P : S.V → Prop)
    (h : ∀ a b, S.snd a = y → S.snd b = y → S.adj a b → (P a ↔ P b)) :
    ∀ a b, S.snd a = y → S.snd b = y → (P a ↔ P b) := by
  let Q (x : B.V) := ∃ h : S.R x y, P ⟨(x, y), h⟩
  have hQ : ∀ a b, S.R a y → S.R b y → B.adj a b → (Q a ↔ Q b) := by
    intro a b ha hb hab
    have hm := h ⟨(a, y), ha⟩ ⟨(b, y), hb⟩ rfl rfl ⟨hab, C.refl _⟩
    exact ⟨fun ⟨_, hv⟩ => ⟨hb, hm.mp hv⟩, fun ⟨_, hv⟩ => ⟨ha, hm.mpr hv⟩⟩
  rintro ⟨⟨a, b⟩, hab⟩ ⟨⟨c, d⟩, hcd⟩ (rfl : b = y) (rfl : d = b)
  have hm := S.col _ Q hQ a c hab hcd
  exact ⟨fun hp => (hm.mp ⟨hab, hp⟩).choose_spec, fun hp => (hm.mpr ⟨hcd, hp⟩).choose_spec⟩

/-- Choose a point above a given left vertex. -/
def select (x : B.V) : S.V :=
  let h := S.left x x (B.refl x)
  ⟨(x, h.choose), h.choose_spec.choose_spec.1⟩

theorem conn (P : S.V → Prop) (h : ∀ a b, S.adj a b → (P a ↔ P b)) :
    ∀ a b, P a ↔ P b := by
  have hs (a) : P a ↔ P (S.select (S.fst a)) :=
    S.const_row (S.fst a) P (fun _ _ _ _ => h _ _) _ _ rfl rfl
  intro a b
  refine (hs a).trans (Iff.trans ?_ (hs b).symm)
  apply B.conn (fun x => P (S.select x))
  intro x y hxy
  obtain ⟨i, j, hi, hj, hij⟩ := S.left x y hxy
  exact (hs ⟨(x, i), hi⟩).symm.trans
    ((h ⟨(x, i), hi⟩ ⟨(y, j), hj⟩ ⟨hxy, hij⟩).trans (hs ⟨(y, j), hj⟩))

/-- The graph on the pairs satisfying the relation. -/
def graph : Graph where
  V := S.V
  finite := inferInstanceAs (Finite {p : B.V × C.V // S.R p.1 p.2})
  nonempty := ⟨S.select (Classical.arbitrary _)⟩
  adj := S.adj
  refl _ := ⟨B.refl _, C.refl _⟩
  symm h := ⟨B.symm h.1, C.symm h.2⟩
  conn := S.conn

/-- Left projection as a connected epimorphism. -/
def p : CEpi S.graph B where
  f := S.fst
  onto x := ⟨S.select x, rfl⟩
  hom h := h.1
  lift x y h := by
    obtain ⟨a, b, ha, hb, hab⟩ := S.left x y h
    exact ⟨⟨(x, a), ha⟩, ⟨(y, b), hb⟩, rfl, rfl, h, hab⟩
  fibers := S.const_row

/-- Right projection as a connected epimorphism. -/
def q : CEpi S.graph C where
  f := S.snd
  onto y := by
    obtain ⟨a, _, ha, _⟩ := S.right y y (C.refl y)
    exact ⟨⟨(a, y), ha⟩, rfl⟩
  hom h := h.2
  lift x y h := by
    obtain ⟨a, b, ha, hb, hab⟩ := S.right x y h
    exact ⟨⟨(a, x), ha⟩, ⟨(b, y), hb⟩, rfl, rfl, hab, h⟩
  fibers := S.const_col

end Span

theorem CEpi.amalgamate (f : CEpi B A) (g : CEpi C A) :
    ∃ D : Graph, Nat.card D.V ≤ Nat.card B.V * Nat.card C.V ∧
      ∃ p : CEpi D B, ∃ q : CEpi D C, f.comp p = g.comp q := by
  let S : Span B C := {
    R := fun x y => f x = g y
    left := by
      intro a b h
      obtain ⟨i, j, hi, hj, hij⟩ := g.lift _ _ (f.hom h)
      exact ⟨i, j, hi.symm, hj.symm, hij⟩
    right := fun a b h => f.lift _ _ (g.hom h)
    row := by
      intro x P h a b ha hb
      exact g.fibers (f x) P (fun i j hi hj => h i j hi.symm hj.symm)
        a b ha.symm hb.symm
    col := fun y => f.fibers (g y) }
  refine ⟨S.graph, ?_, S.p, S.q, CEpi.ext (fun x => S.mem x)⟩
  rw [← Nat.card_prod]
  exact Nat.card_le_card_of_injective
    (Subtype.val : {p : B.V × C.V // S.R p.1 p.2} → _) Subtype.val_injective

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_003

-- Source: TbeOp0172/Cover.lean
section _Consolidated_004

/-!
# Connected finite graph coverings

Over each vertex, each possible step downstairs determines a unique step upstairs.
Consequently a graph map into a cover is determined by its projection and one value.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

/-- A connected covering graph with the one-edge lifting property. -/
structure Cover (A : Graph) where
  /-- The connected covering graph. -/
  E : Graph
  /-- Projection to the base. -/
  f : E.V → A.V
  onto : Surjective f
  hom : ∀ {x y}, E.adj x y → A.adj (f x) (f y)
  lift : ∀ x y, A.adj (f x) y → ∃! z, E.adj x z ∧ f z = y

namespace Cover

variable {A B : Graph}

instance : CoeFun (Cover A) (fun c => c.E.V → A.V) := ⟨Cover.f⟩

/-- The one-sheeted cover. -/
def trivial (A : Graph) : Cover A where
  E := A
  f := id
  onto := surjective_id
  hom h := h
  lift _ y h := ⟨y, ⟨h, rfl⟩, fun _ hy => hy.2⟩

/-- A map of covering spaces over a graph map. -/
structure Map (C : Cover A) (D : Cover B) (f : A.V → B.V) where
  /-- The map between total spaces. -/
  toFun : C.E.V → D.E.V
  hom : ∀ {x y}, C.E.adj x y → D.E.adj (toFun x) (toFun y)
  comm : ∀ x, D (toFun x) = f (C x)

variable {C : Cover A} {D : Cover B} {f : A.V → B.V}

instance : CoeFun (Map C D f) (fun _ => C.E.V → D.E.V) := ⟨Map.toFun⟩

theorem lift_unique (C : Cover A) {x y z : C.E.V}
    (h : C.E.adj x y) (i : C.E.adj x z) (e : C y = C z) : y = z :=
  (C.lift x (C z) (C.hom i)).unique ⟨h, e⟩ ⟨i, rfl⟩

theorem Map.unique (u v : Map C D f) (x : C.E.V) (e : u x = v x) :
    ∀ y, u y = v y := by
  intro y
  refine (C.E.conn (fun a => u a = v a) ?_ x y).mp e
  intro a b hab
  constructor
  · intro ha
    exact D.lift_unique (u.hom hab) (ha.symm ▸ v.hom hab) ((u.comm b).trans (v.comm b).symm)
  · intro hb
    exact D.lift_unique (u.hom (C.E.symm hab)) (hb.symm ▸ v.hom (C.E.symm hab))
      ((u.comm a).trans (v.comm a).symm)

end Cover

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_004

-- Source: TbeOp0172/Reserve.lean
section _Consolidated_005

/-!
# Amalgamation with two marked vertices

Tripling a graph leaves a full copy available after two prescribed vertices have
been made exceptional. We can therefore force an entire marked pair into the same
fiber in an amalgamation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

variable {A B C : Graph}

namespace Graph

/-- Replace each vertex by a three-element clique. -/
def triple (B : Graph) : Graph where
  V := B.V × Fin 3
  finite := inferInstance
  nonempty := inferInstance
  adj p q := B.adj p.1 q.1
  refl _ := B.refl _
  symm := B.symm
  conn := by
    intro P h a b
    exact (h a (a.1, 0) (B.refl _)).trans
      ((B.conn (fun x => P (x, 0)) (fun x y hxy => h _ _ hxy) _ _).trans
        (h (b.1, 0) b (B.refl _)))

/-- The projection from the tripled graph. -/
def fold (B : Graph) : CEpi B.triple B where
  f := Prod.fst
  onto x := ⟨(x, 0), rfl⟩
  hom h := h
  lift x y h := ⟨(x, 0), (y, 0), rfl, rfl, h⟩
  fibers := by
    intro b P h a c ha hc
    exact h a c ha hc (by change B.adj a.1 c.1; rw [ha, hc]; exact B.refl b)

theorem spare (u v : B.triple.V) :
    ∃ σ : B.triple.V → B.triple.V,
      (∀ x, σ x ≠ u ∧ σ x ≠ v ∧ B.fold (σ x) = B.fold x) ∧
        ∀ x y, B.triple.adj x y → B.triple.adj (σ x) y ∧ B.triple.adj (σ x) (σ y) := by
  have h : ∀ i j : Fin 3, ∃ k, k ≠ i ∧ k ≠ j := by decide
  obtain ⟨k, hi, hj⟩ := h u.2 v.2
  exact ⟨fun x => (x.1, k), fun x => ⟨fun h => hi (congrArg Prod.snd h),
    fun h => hj (congrArg Prod.snd h), rfl⟩, fun _ _ ha => ⟨ha, ha⟩⟩

end Graph

/-- In an amalgam over a tripled graph, force the two given vertices to map to b
whenever their stars are entirely over the image of b. -/
theorem CEpi.reserve (f : CEpi B A) (g : CEpi C A) (u v : B.triple.V) (b : C.V)
    (h : ∀ x y, (x = u ∨ x = v) → B.triple.adj x y → f (B.fold y) = g b) :
    ∃ D : Graph, ∃ p : CEpi D B.triple, ∃ q : CEpi D C,
      (f.comp B.fold).comp p = g.comp q ∧
      ∀ x, (p x = u ∨ p x = v) → q x = b := by
  obtain ⟨σ, hs, ha⟩ := Graph.spare u v
  let F := f.comp B.fold
  let R (i : B.triple.V) (j : C.V) := F i = g j ∧ ((i = u ∨ i = v) → j = b)
  have hσ (i : B.triple.V) (j : C.V) (he : F i = g j) : R (σ i) j := by
    refine ⟨?_, fun hj => (hj.elim (hs i).1 (hs i).2.1).elim⟩
    exact (congrArg f.f (hs i).2.2).trans he
  have left : ∀ x y, B.triple.adj x y → ∃ i j, R x i ∧ R y j ∧ C.adj i j := by
    intro x y hxy
    by_cases hx : x = u ∨ x = v
    · exact ⟨b, b, ⟨h x x hx (B.triple.refl _), fun _ => rfl⟩, ⟨h x y hx hxy,
        fun _ => rfl⟩, C.refl _⟩
    by_cases hy : y = u ∨ y = v
    · exact ⟨b, b, ⟨h y x hy (B.triple.symm hxy), fun _ => rfl⟩,
        ⟨h y y hy (B.triple.refl _), fun _ => rfl⟩, C.refl _⟩
    obtain ⟨i, j, hi, hj, hij⟩ := g.lift _ _ (F.hom hxy)
    exact ⟨i, j, ⟨hi.symm, fun he => (hx he).elim⟩, ⟨hj.symm, fun he => (hy he).elim⟩, hij⟩
  have right : ∀ x y, C.adj x y → ∃ i j, R i x ∧ R j y ∧ B.triple.adj i j := by
    intro x y hxy
    obtain ⟨i, j, hi, hj, hij⟩ := F.lift _ _ (g.hom hxy)
    exact ⟨σ i, σ j, hσ i x hi, hσ j y hj, (ha i j hij).2⟩
  have row : ∀ i, Joined C (R i) := by
    intro i P hp a c h₁ h₂
    by_cases hi : i = u ∨ i = v
    · rw [h₁.2 hi, h₂.2 hi]
    exact g.fibers (F i) P (fun x y hx hy => hp x y ⟨hx.symm, fun he => (hi he).elim⟩
      ⟨hy.symm, fun he => (hi he).elim⟩) a c h₁.1.symm h₂.1.symm
  have col : ∀ j, Joined B.triple (fun i => R i j) := by
    intro j P hp i k hi hk
    have ht a (he : R a j) : P (σ a) ↔ P a :=
      hp _ _ (hσ a j he.1) he (ha a a (B.triple.refl _)).1
    refine (ht i hi).symm.trans (Iff.trans ?_ (ht k hk))
    exact F.fibers (g j) (fun x => P (σ x)) (fun a c he he' hac =>
      hp _ _ (hσ a j he) (hσ c j he') (ha a c hac).2) i k hi.1 hk.1
  let S : Span B.triple C := ⟨R, left, right, row, col⟩
  exact ⟨S.graph, S.p, S.q, CEpi.ext (fun x => (show R _ _ from S.mem x).1),
    fun x => (show R _ _ from S.mem x).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_005
