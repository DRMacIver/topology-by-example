/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.ShrinkingLemma
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.Consolidated.TbeOp0172

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0172`

Consolidated from 27 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0172/Seq.lean
section _Consolidated_001

/-!
# Sequences of graph epimorphisms

In these sequences the bonding maps need only be surjective on vertices and edges.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

instance (G : Graph) : TopologicalSpace G.V := ⊥
instance (G : Graph) : DiscreteTopology G.V := ⟨rfl⟩

/-- A graph homomorphism onto vertices and edges. -/
structure GraphEpi (A B : Graph) where
  /-- The underlying vertex map. -/
  f : A.V → B.V
  onto : Surjective f
  hom : ∀ {x y}, A.adj x y → B.adj (f x) (f y)
  lift : ∀ a b, B.adj a b → ∃ x y, f x = a ∧ f y = b ∧ A.adj x y

variable {A B C D : Graph}

namespace GraphEpi

instance : CoeFun (GraphEpi A B) (fun _ => A.V → B.V) := ⟨GraphEpi.f⟩

@[ext] theorem ext {f g : GraphEpi A B} (h : ∀ x, f x = g x) : f = g := by
  cases f
  cases g
  congr
  exact funext h

/-- The identity graph epimorphism. -/
def id (A : Graph) : GraphEpi A A where
  f x := x
  onto := surjective_id
  hom h := h
  lift a b h := ⟨a, b, rfl, rfl, h⟩

@[simp] theorem id_apply (x : A.V) : id A x = x := rfl

/-- Composition of graph epimorphisms. -/
def comp (g : GraphEpi B C) (f : GraphEpi A B) : GraphEpi A C where
  f x := g (f x)
  onto := g.onto.comp f.onto
  hom h := g.hom (f.hom h)
  lift a b h := by
    obtain ⟨x, y, rfl, rfl, hxy⟩ := g.lift a b h
    obtain ⟨u, v, rfl, rfl, huv⟩ := f.lift x y hxy
    exact ⟨u, v, rfl, rfl, huv⟩

@[simp] theorem comp_apply (g : GraphEpi B C) (f : GraphEpi A B) (x : A.V) :
    (g.comp f) x = g (f x) := rfl

@[simp] theorem id_comp (f : GraphEpi A B) : (id B).comp f = f := by ext; rfl

@[simp] theorem comp_id (f : GraphEpi A B) : f.comp (id A) = f := by ext; rfl

theorem comp_assoc (h : GraphEpi C D) (g : GraphEpi B C) (f : GraphEpi A B) :
    (h.comp g).comp f = h.comp (g.comp f) := by ext; rfl

end GraphEpi

/-- Forget connectedness of the fibers. -/
def CEpi.toGraphEpi (f : CEpi A B) : GraphEpi A B := ⟨f.f, f.onto, f.hom, f.lift⟩

@[simp] theorem CEpi.toGraphEpi_apply (f : CEpi A B) (x : A.V) : f.toGraphEpi x = f x := rfl

/-- An inverse sequence of finite connected graphs with surjections on vertices and edges. -/
structure GraphSeq where
  /-- The graph at each stage. -/
  obj : ℕ → Graph
  /-- Projection from a later stage to an earlier one. -/
  π : ∀ {m n : ℕ}, m ≤ n → GraphEpi (obj n) (obj m)
  self : ∀ m, π (le_refl m) = GraphEpi.id _
  comp : ∀ {m n k : ℕ} (h : m ≤ n) (i : n ≤ k), π (h.trans i) = (π h).comp (π i)

/-- Compatible sequences of vertices, called threads. -/
abbrev GraphSeq.Point (S : GraphSeq) :=
  {x : ∀ n, (S.obj n).V // ∀ {m n : ℕ} (h : m ≤ n), S.π h (x n) = x m}

/-- Two threads are adjacent when they are adjacent at every coordinate. -/
def GraphSeq.Adj (S : GraphSeq) (x y : S.Point) :=
  ∀ n, (S.obj n).adj (x.val n) (y.val n)

/-- The inverse sequence underlying a tower of connected epimorphisms. -/
def Tower.seq (S : Tower) : GraphSeq where
  obj := S.obj
  π h := (S.π h).toGraphEpi
  self m := by rw [S.self]; rfl
  comp h i := by rw [S.comp]; rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_001

-- Source: TbeOp0172/Collapse.lean
section _Consolidated_002

/-!
# Contracting one edge in a finite graph

A marked pair of adjacent vertices may be identified. Any connected epimorphism
that already identifies the pair factors through this contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

variable {A B C : Graph} {x y : A.V}

namespace Graph

/-- Vertices retained after identifying the second vertex with the first. -/
abbrev Remaining (x y : A.V) := {a : A.V // a = y → a = x}

open Classical in
/-- Send the second endpoint to the first and retain the other vertices. -/
def code (x y a : A.V) : Remaining x y :=
  if h : a = y then ⟨x, fun _ => rfl⟩ else ⟨a, fun ha => (h ha).elim⟩

theorem code_onto (x y : A.V) : Surjective (code x y) := by
  intro a
  obtain ⟨a, h⟩ := a
  refine ⟨a, ?_⟩
  classical
  by_cases ha : a = y
  · rw [code, dite_eq_left ha]
    exact Subtype.ext (h ha).symm
  · rw [code, dite_eq_right ha]

theorem code_eq (x y a b : A.V) : code x y a = code x y b ↔
    a = b ∨ (a = x ∨ a = y) ∧ (b = x ∨ b = y) := by
  classical
  unfold code
  split_ifs <;> simp_all
  grind

/-- Adjacency induced by the contraction. -/
def edge (x y : A.V) (a b : Remaining x y) : Prop :=
  ∃ i j, code x y i = a ∧ code x y j = b ∧ A.adj i j

/-- Identify two adjacent vertices and use adjacency of representatives. -/
def contract (_h : A.adj x y) : Graph where
  V := Remaining x y
  finite := inferInstanceAs (Finite {a : A.V // a = y → a = x})
  nonempty := ⟨code x y x⟩
  adj := edge x y
  refl a := by
    obtain ⟨u, rfl⟩ := code_onto x y a
    exact ⟨u, u, rfl, rfl, A.refl _⟩
  symm h := by
    obtain ⟨i, j, hi, hj, h⟩ := h
    exact ⟨j, i, hj, hi, A.symm h⟩
  conn := by
    intro P h a b
    obtain ⟨i, rfl⟩ := code_onto x y a
    obtain ⟨j, rfl⟩ := code_onto x y b
    exact A.conn (fun u => P (code x y u))
      (fun u v huv => h _ _ ⟨u, v, rfl, rfl, huv⟩) i j

/-- The quotient map of an edge contraction. -/
def collapse (h : A.adj x y) : CEpi A (contract h) where
  f := code x y
  onto := code_onto x y
  hom h := ⟨_, _, rfl, rfl, h⟩
  lift _ _ h := h
  fibers := by
    intro a P hp i j hi hj
    apply hp i j hi hj
    rcases (code_eq x y i j).mp (hi.trans hj.symm) with rfl | ⟨hi', hj'⟩
    · exact A.refl _
    rcases hi' with rfl | rfl <;> rcases hj' with rfl | rfl
    all_goals first | assumption | apply A.refl | exact A.symm h

theorem collapse_eq (h : A.adj x y) (a b : A.V) :
    collapse h a = collapse h b ↔ a = b ∨ (a = x ∨ a = y) ∧ (b = x ∨ b = y) :=
  code_eq _ _ _ _

theorem collapse_pair (h : A.adj x y) : collapse h x = collapse h y :=
  (collapse_eq h _ _).mpr (Or.inr ⟨Or.inl rfl, Or.inr rfl⟩)

theorem collapse_eq_left (h : A.adj x y) (a : A.V) :
    collapse h a = collapse h x ↔ a = x ∨ a = y := by
  rw [collapse_eq]
  tauto

theorem adj_of_collapse_eq (h : A.adj x y) {a b : A.V}
    (he : collapse h a = collapse h b) : A.adj a b := by
  rcases (collapse_eq h a b).mp he with rfl | ⟨ha, hb⟩
  · exact A.refl _
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  all_goals first | assumption | apply A.refl | exact A.symm h

end Graph

namespace CEpi

/-- Factor through an epimorphism on whose fibers the map is constant. -/
def factor (g : CEpi A C) (f : CEpi A B)
    (h : ∀ a b, f a = f b → g a = g b) : CEpi B C := by
  let p (x : B.V) := g (f.sectionMap x)
  have he (x) : p (f x) = g x := h _ _ (f.apply_sectionMap _)
  refine ⟨p, ?_, ?_, ?_, ?_⟩
  · intro z
    obtain ⟨x, rfl⟩ := g.onto z
    exact ⟨_, he x⟩
  · intro a b hab
    obtain ⟨x, y, rfl, rfl, hxy⟩ := f.lift _ _ hab
    rw [he, he]
    exact g.hom hxy
  · intro a b hab
    obtain ⟨x, y, rfl, rfl, hxy⟩ := g.lift _ _ hab
    exact ⟨_, _, he x, he y, f.hom hxy⟩
  intro c P hp a b ha hb
  obtain ⟨x, rfl⟩ := f.onto a
  obtain ⟨y, rfl⟩ := f.onto b
  rw [he] at ha hb
  exact g.fibers c (fun u => P (f u))
    (fun i j hi hj hij => hp _ _ ((he i).trans hi) ((he j).trans hj) (f.hom hij)) x y ha hb

@[simp] theorem factor_apply (g : CEpi A C) (f : CEpi A B)
    (h : ∀ a b, f a = f b → g a = g b) (x : A.V) :
    g.factor f h (f x) = g x := h _ _ (f.apply_sectionMap _)

/-- Descent along the contraction of a marked pair. -/
def desc (f : CEpi A B) (h : A.adj x y) (hf : f x = f y) : CEpi (Graph.contract h) B :=
  f.factor (Graph.collapse h) (by
    intro a b he
    rw [Graph.collapse_eq] at he
    grind)

@[simp] theorem desc_apply (f : CEpi A B) (h : A.adj x y) (hf : f x = f y) (a : A.V) :
    f.desc h hf (Graph.collapse h a) = f a :=
  factor_apply _ _ _ _

end CEpi

namespace Tower

variable {S : Tower} {x y : S.seq.Point} (h : S.seq.Adj x y)

/-- The bonding map between contracted stages. -/
def contractMap {m n : ℕ} (i : m ≤ n) :
    CEpi (Graph.contract (h n)) (Graph.contract (h m)) :=
  ((Graph.collapse (h m)).comp (S.π i)).desc (h n) (by
    change Graph.collapse (h m) (S.seq.π i (x.val n)) =
      Graph.collapse (h m) (S.seq.π i (y.val n))
    rw [x.property i, y.property i, Graph.collapse_pair])

@[simp] theorem contractMap_apply {m n : ℕ} (i : m ≤ n) (a : (S.obj n).V) :
    contractMap h i (Graph.collapse (h n) a) = Graph.collapse (h m) (S.π i a) :=
  CEpi.desc_apply _ _ _ _

/-- Contract the marked edge throughout a tower. -/
def contract : Tower where
  obj n := Graph.contract (h n)
  π := contractMap h
  self m := by
    ext a
    obtain ⟨b, rfl⟩ := (Graph.collapse (h m)).onto a
    erw [contractMap_apply, S.self, CEpi.id_apply, CEpi.id_apply]
  comp := by
    intro m n k i j
    ext a
    obtain ⟨b, rfl⟩ := (Graph.collapse (h k)).onto a
    refine (contractMap_apply h (i.trans j) b).trans ?_
    rw [S.comp i j, CEpi.comp_apply]
    exact (contractMap_apply h i (S.π j b)).symm.trans
      (congrArg (contractMap h i) (contractMap_apply h j b).symm)

/-- The thread obtained by identifying two adjacent threads. -/
def marked : (contract h).seq.Point :=
  ⟨fun n => Graph.collapse (h n) (x.val n), fun {m n} i => by
    change contractMap h i (Graph.collapse (h n) (x.val n)) = Graph.collapse (h m) (x.val m)
    erw [contractMap_apply]
    exact congrArg _ (x.property i)⟩

theorem marked_eq (n : ℕ) :
    (marked h).val n = Graph.collapse (h n) (x.val n) := rfl

/-- The pointed extension property for a tower. -/
def PointedGeneric (T : Tower) (z : T.seq.Point) : Prop :=
  ∀ n (B : Graph) (f : CEpi B (T.obj n)) (b : B.V), f b = z.val n →
    ∃ m, ∃ i : n ≤ m, ∃ g : CEpi (T.obj m) B, f.comp g = T.π i ∧ g (z.val m) = b

end Tower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_002

-- Source: TbeOp0172/CoverTower.lean
section _Consolidated_003

/-!
# Inverse sequences of finite covers

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

/-- Connected finite covers of the stages of an inverse sequence, with compatible
bonding maps on the covering graphs. -/
structure CoverTower (T : Tower) where
  /-- Connected covers of the individual base graphs. -/
  r : ∀ n, Cover (T.obj n)
  /-- Bonding maps between the covering graphs. -/
  π : ∀ {m n : ℕ}, m ≤ n → GraphEpi (r n).E (r m).E
  self : ∀ m, π (le_refl m) = GraphEpi.id _
  comp : ∀ {m n k : ℕ} (h : m ≤ n) (i : n ≤ k), π (h.trans i) = (π h).comp (π i)
  comm : ∀ {m n : ℕ} (h : m ≤ n) x, r m (π h x) = T.π h (r n x)

namespace CoverTower

variable {T : Tower} (C : CoverTower T)

/-- The inverse sequence of total spaces. -/
def seq : GraphSeq where
  obj n := (C.r n).E
  π := C.π
  self := C.self
  comp := C.comp

/-- Bonding map as a map of covers. -/
def map {m n : ℕ} (h : m ≤ n) : Cover.Map (C.r n) (C.r m) (T.π h).f :=
  ⟨(C.π h).f, (C.π h).hom, C.comm h⟩

/-- The inverse limit map to the base. -/
def proj (x : C.seq.Point) : T.seq.Point :=
  ⟨fun n => C.r n (x.val n), fun {_ _} h =>
    (C.comm h _).symm.trans (congrArg (C.r _) (x.property h))⟩

/-- Every pointed finite covering of an earlier stage is dominated over the base. -/
def Cofinal : Prop :=
  ∀ n (D : Cover (T.obj n)) (x : C.seq.Point) (d : D.E.V), D d = C.r n (x.val n) →
    ∃ m, ∃ h : n ≤ m, ∃ g : Cover.Map (C.r m) D (T.π h).f, g (x.val m) = d

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_003

-- Source: TbeOp0172/Threads.lean
section _Consolidated_004

/-!
# Threads in inverse sequences of finite graphs

Closed finite constraints allow any prescribed edge to lift. Compactness also lets a
sufficiently deep single graph detect any clopen partition of the thread space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172.GraphSeq

variable (S : GraphSeq)

instance : CompactSpace S.Point := by
  apply (isCompact_iff_compactSpace (s := {x : ∀ i, (S.obj i).V | ∀ (m n : ℕ) (h : m ≤ n),
    S.π h (x n) = x m})).mp
  apply IsClosed.isCompact
  simp only [ofPred_forall]
  exact isClosed_iInter fun m => isClosed_iInter fun n => isClosed_iInter fun h =>
    isClosed_eq (continuous_of_discreteTopology.comp (continuous_apply n)) (continuous_apply m)

theorem continuous_proj (n : ℕ) : Continuous (fun x : S.Point => x.val n) :=
  (continuous_apply n).comp continuous_subtypeVal

private def fill {m : ℕ} (a : (S.obj m).V) (i : ℕ) : (S.obj i).V :=
  if h : i ≤ m then S.π h a else Classical.arbitrary _

private theorem fill_coherent {m k : ℕ} (a : (S.obj m).V) (hk : k ≤ m)
    (i : ℕ) (hi : i ≤ k) (j : ℕ) (hj : j ≤ i) :
    S.π hj (S.fill a i) = S.fill a j := by
  simp only [fill, dite_eq_left (hi.trans hk), dite_eq_left (hj.trans (hi.trans hk))]
  rw [S.comp hj (hi.trans hk)]
  rfl

/-- Lifting an edge at one level to an adjacent pair of threads. -/
theorem edge_lift (n : ℕ) (a b : (S.obj n).V) (h : (S.obj n).adj a b) :
    ∃ x y : S.Point, x.val n = a ∧ y.val n = b ∧ S.Adj x y := by
  let X := ∀ i, (S.obj i).V
  let good (k : ℕ) (x : X) := ∀ i ≤ k, ∀ j, ∀ hj : j ≤ i, S.π hj (x i) = x j
  have cg (k : ℕ) : IsClosed {x : X | good k x} := by
    simp only [good, ofPred_forall]
    exact isClosed_iInter fun i => isClosed_iInter fun _ => isClosed_iInter fun j =>
      isClosed_iInter fun hj =>
        isClosed_eq (continuous_of_discreteTopology.comp (continuous_apply i)) (continuous_apply j)
  let F (k : ℕ) : Set (X × X) := {p | p.1 n = a ∧ p.2 n = b ∧ good k p.1 ∧ good k p.2 ∧
    ∀ i ≤ k, (S.obj i).adj (p.1 i) (p.2 i)}
  have hc (k : ℕ) : IsClosed (F k) := by
    simp only [F, ofPred_and, ofPred_forall]
    refine (isClosed_eq ((continuous_apply n).comp continuous_fst) continuous_const).inter
      ((isClosed_eq ((continuous_apply n).comp continuous_snd) continuous_const).inter
        (((cg k).preimage continuous_fst).inter (((cg k).preimage continuous_snd).inter ?_)))
    refine isClosed_iInter fun i => isClosed_iInter fun _ => ?_
    have hh : Continuous (fun p : X × X => (p.1 i, p.2 i)) :=
      ((continuous_apply i).comp continuous_fst).prodMk ((continuous_apply i).comp continuous_snd)
    exact (isClosed_discrete {e : (S.obj i).V × (S.obj i).V | (S.obj i).adj e.1 e.2}).preimage hh
  have hn (k : ℕ) : (F k).Nonempty := by
    obtain ⟨x, y, hx, hy, e⟩ := (S.π (le_max_left n k)).lift a b h
    refine ⟨(S.fill x, S.fill y), ?_, ?_, S.fill_coherent x (le_max_right n k),
      S.fill_coherent y (le_max_right n k), ?_⟩
    · exact (dite_eq_left (le_max_left n k)).trans hx
    · exact (dite_eq_left (le_max_left n k)).trans hy
    · intro i hi
      have h' := hi.trans (le_max_right n k)
      simp only [fill, dite_eq_left h']
      exact (S.π h').hom e
  have hd (k : ℕ) : F (k + 1) ⊆ F k :=
    fun _ hp => ⟨hp.1, hp.2.1, fun i hi => hp.2.2.1 i (Nat.le_succ_of_le hi),
      fun i hi => hp.2.2.2.1 i (Nat.le_succ_of_le hi),
      fun i hi => hp.2.2.2.2 i (Nat.le_succ_of_le hi)⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    F hd hn (hc 0).isCompact hc
  have H := mem_iInter.mp hp
  exact ⟨⟨p.1, fun {i j} hij => (H j).2.2.1 j le_rfl i hij⟩,
    ⟨p.2, fun {i j} hij => (H j).2.2.2.1 j le_rfl i hij⟩, (H 0).1, (H 0).2.1,
    fun i => (H i).2.2.2.2 i le_rfl⟩

theorem proj_onto (n : ℕ) : Surjective (fun x : S.Point => x.val n) := by
  intro a
  obtain ⟨x, _, h, _⟩ := S.edge_lift n a a ((S.obj n).refl a)
  exact ⟨x, h⟩

instance : Nonempty S.Point :=
  (S.proj_onto 0 (Classical.arbitrary _)).nonempty

/-- Finite approximation of a decreasing intersection from the outside. -/
theorem closed_stage {X : Type} [TopologicalSpace X] [CompactSpace X]
    (F : ℕ → Set X) (hc : ∀ i, IsClosed (F i)) (hd : ∀ i, F (i + 1) ⊆ F i)
    {U : Set X} (ho : IsOpen U) (hi : ∀ x, (∀ i, x ∈ F i) → x ∈ U) (n : ℕ) :
    ∃ m ≥ n, F m ⊆ U := by
  by_contra! h
  have ha : Antitone F := antitone_nat_of_succ_le hd
  have hn (k : ℕ) : (F k \ U).Nonempty := by
    obtain ⟨x, hx, hu⟩ := not_subset.mp (h (max k n) (le_max_right k n))
    exact ⟨x, ha (le_max_left k n) hx, hu⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun k => F k \ U) (fun i => sdiff_subset_sdiff_left (hd i)) hn
    ((hc 0).inter ho.isClosed_compl).isCompact (fun i => (hc i).inter ho.isClosed_compl)
  exact (mem_iInter.mp hx 0).2 (hi x fun i => (mem_iInter.mp hx i).1)

/-- Equality at any sufficiently late stage places the pair in the specified entourage. -/
theorem same_stage {U : Set (S.Point × S.Point)} (ho : IsOpen U) (h : ∀ x, (x, x) ∈ U)
    (n : ℕ) : ∃ m ≥ n, ∀ x y : S.Point, x.val m = y.val m → (x, y) ∈ U := by
  let F (k : ℕ) : Set (S.Point × S.Point) := {p | p.1.val k = p.2.val k}
  have hc (k : ℕ) : IsClosed (F k) := isClosed_eq
    ((S.continuous_proj k).comp continuous_fst) ((S.continuous_proj k).comp continuous_snd)
  have hd (k : ℕ) : F (k + 1) ⊆ F k := by
    rintro ⟨x,y⟩ e
    exact (x.property (Nat.le_succ k)).symm.trans
      ((congrArg (S.π (Nat.le_succ k)) e).trans (y.property _))
  have hi (p : S.Point × S.Point) (hp : ∀ k, p ∈ F k) : p ∈ U := by
    obtain ⟨x,y⟩ := p
    have e : x = y := Subtype.ext (funext hp)
    exact e ▸ h x
  obtain ⟨m, hm, he⟩ := closed_stage F hc hd ho hi n
  exact ⟨m, hm, fun x y => @he (x,y)⟩

theorem clopen_stage {U : Set S.Point} (h : IsClopen U) (n : ℕ) :
    ∃ m ≥ n, ∀ x y : S.Point, x.val m = y.val m → (x ∈ U ↔ y ∈ U) := by
  obtain ⟨m, hm, he⟩ := S.same_stage
    ((h.isOpen.prod h.isOpen).union (h.compl.isOpen.prod h.compl.isOpen))
    (fun x => (em (x ∈ U)).imp (fun hx => ⟨hx,hx⟩) (fun hx => ⟨hx,hx⟩)) n
  refine ⟨m, hm, fun x y e => ?_⟩
  rcases he x y e with ⟨a,b⟩ | ⟨a,b⟩
  · exact iff_of_true a b
  · exact iff_of_false a b

theorem cylinder_inside {U : Set S.Point} (ho : IsOpen U) {x : S.Point} (hx : x ∈ U) (n : ℕ) :
    ∃ m ≥ n, ∀ y : S.Point, x.val m = y.val m → y ∈ U := by
  have h : IsOpen (({x}ᶜ : Set S.Point) ×ˢ (univ : Set S.Point) ∪ (U ×ˢ U)) :=
    (isClosed_singleton.isOpen_compl.prod isOpen_univ).union (ho.prod ho)
  obtain ⟨m, hm, he⟩ := S.same_stage h (fun y => by
    by_cases e : y = x
    · exact Or.inr ⟨e.symm ▸ hx, e.symm ▸ hx⟩
    · exact Or.inl ⟨e, mem_univ _⟩) n
  exact ⟨m, hm, fun y e => ((he x y e).resolve_left (fun a => a.1 rfl)).2⟩

theorem closed_adj_stage (k : ℕ) :
    IsClosed {p : S.Point × S.Point | (S.obj k).adj (p.1.val k) (p.2.val k)} := by
  have c : Continuous (fun p : S.Point × S.Point => (p.1.val k, p.2.val k)) :=
    ((S.continuous_proj k).comp continuous_fst).prodMk ((S.continuous_proj k).comp continuous_snd)
  exact (isClosed_discrete {e : (S.obj k).V × (S.obj k).V | (S.obj k).adj e.1 e.2}).preimage c

theorem closed_adj : IsClosed {p : S.Point × S.Point | S.Adj p.1 p.2} := by
  simp only [Adj, ofPred_forall]
  exact isClosed_iInter S.closed_adj_stage

/-- An open neighborhood of the closed adjacency relation contains a finite approximation. -/
theorem adj_stage {U : Set (S.Point × S.Point)} (ho : IsOpen U)
    (h : ∀ x y : S.Point, S.Adj x y → (x, y) ∈ U) (n : ℕ) :
    ∃ m ≥ n, ∀ x y : S.Point, (S.obj m).adj (x.val m) (y.val m) → (x, y) ∈ U := by
  let F (k : ℕ) : Set (S.Point × S.Point) := {p | (S.obj k).adj (p.1.val k) (p.2.val k)}
  have hd (k : ℕ) : F (k + 1) ⊆ F k := by
    rintro ⟨x,y⟩ e
    have h' := (S.π (Nat.le_succ k)).hom (x := x.val _) (y := y.val _) e
    rw [x.property, y.property] at h'
    exact h'
  obtain ⟨m, hm, he⟩ := closed_stage F S.closed_adj_stage hd ho (fun p => h p.1 p.2) n
  exact ⟨m, hm, fun x y => @he (x,y)⟩

theorem neighbor_stage (ht : ∀ {x y z : S.Point}, S.Adj x y → S.Adj y z → S.Adj x z)
    (x : S.Point) (n : ℕ) :
    ∃ m, ∃ h : n ≤ m, ∀ y : S.Point, S.Adj x y → ∀ b, (S.obj m).adj (y.val m) b →
      ∃ z : S.Point, S.Adj x z ∧ z.val n = S.π h b := by
  let A := {z : S.Point | S.Adj x z}
  have ca : IsClosed A := S.closed_adj.preimage (continuous_const.prodMk continuous_id)
  let V := (fun y : S.Point => y.val n) '' A
  obtain ⟨m, hm, he⟩ := S.adj_stage
    ((ca.isOpen_compl.preimage continuous_fst).union
      ((isOpen_discrete V).preimage ((S.continuous_proj n).comp continuous_snd)))
    (fun y z e => (em (S.Adj x y)).symm.imp id (fun hy => ⟨z, ht hy e, rfl⟩)) n
  refine ⟨m, hm, fun y hy b hb => ?_⟩
  obtain ⟨w, rfl⟩ := S.proj_onto m b
  rw [w.property]
  exact (he y w hb).resolve_left (fun a => a hy)

end TopologyByExample.OpenProblems.Solutions.TbeOp0172.GraphSeq

end
end _Consolidated_004

-- Source: TbeOp0172/Interleave.lean
section _Consolidated_005

/-!
# Pointed back-and-forth for inverse sequences of finite graphs

Extend a finite map alternately in either direction. The two resulting cofinal
subsequences determine mutually inverse maps on threads.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Tower

variable {S R : Tower}

theorem at_stage (x : S.seq.Point) {m n : ℕ} (h : m ≤ n) :
    S.π h (x.val n) = x.val m := x.property h

private theorem extend {x : S.seq.Point} (hx : S.PointedGeneric x) (n k : ℕ)
    (B : Graph) (f : CEpi B (S.obj n)) (b : B.V) (e : f b = x.val n) :
    ∃ m, ∃ h : n ≤ m, k ≤ m ∧ ∃ g : CEpi (S.obj m) B,
      f.comp g = S.π h ∧ g (x.val m) = b := by
  obtain ⟨m,h,g,hg,he⟩ := hx n B f b e
  let i : m ≤ max m k := le_max_left _ _
  refine ⟨_, h.trans i, le_max_right _ _, g.comp (S.π i), ?_, ?_⟩
  · rw [← CEpi.comp_assoc, hg, ← S.comp]
  · erw [CEpi.comp_apply, at_stage, he]

private structure Link (x : S.seq.Point) (y : R.seq.Point) where
  m : ℕ
  n : ℕ
  f : CEpi (S.obj m) (R.obj n)
  eq : f (x.val m) = y.val n

variable {x : S.seq.Point} {y : R.seq.Point}

private structure Next (a b : Link x y) where
  hm : a.m < b.m
  hn : a.n < b.n
  g : CEpi (R.obj b.n) (S.obj a.m)
  fg : a.f.comp g = R.π hn.le
  gf : g.comp b.f = S.π hm.le

private theorem step (hx : S.PointedGeneric x) (hy : R.PointedGeneric y) (a : Link x y) :
    ∃ b : Link x y, Nonempty (Next a b) := by
  obtain ⟨l,_,hl,g,fg,he⟩ := extend hy a.n (a.n + 1) _ a.f _ a.eq
  obtain ⟨k,_,hk,f,gf,he'⟩ := extend hx a.m (a.m+1) _ g _ he
  exact ⟨⟨k,l,f,he'⟩, ⟨⟨hk,hl,g,fg,gf⟩⟩⟩

/-- Assemble compatible values at a strictly increasing sequence of stages. -/
private theorem assemble (S : Tower) (m : ℕ → ℕ) (h : StrictMono m)
    (v : ∀ i, (S.obj (m i)).V)
    (e : ∀ i, S.π (h (Nat.lt_succ_self i)).le (v (i + 1)) = v i) :
    ∃ z : S.seq.Point, ∀ i, z.val (m i) = v i := by
  have down (i j : ℕ) (hij : i ≤ j) : S.π (h.monotone hij) (v j) = v i := by
    induction j, hij using Nat.le_induction with
    | base => rw [S.self, CEpi.id_apply]
    | succ j hj ih =>
      rw [S.comp (h.monotone hj) (h (Nat.lt_succ_self j)).le, CEpi.comp_apply, e, ih]
  let z := fun i => S.π (h.id_le i) (v i)
  have hz {i j} (hij : i ≤ j) : S.π hij (z j) = z i := by
    change (S.π hij).comp (S.π (h.id_le j)) (v j) = _
    rw [← S.comp, S.comp (h.id_le i) (h.monotone hij), CEpi.comp_apply, down i j hij]
  refine ⟨⟨z,fun {_ _} i => hz i⟩, fun i => ?_⟩
  exact down i (m i) (h.id_le i)

private theorem unique {m : ℕ → ℕ} (h : StrictMono m) (x y : S.seq.Point)
    (e : ∀ i, x.val (m i) = y.val (m i)) : x = y := by
  apply Subtype.ext
  funext i
  erw [← at_stage x (h.id_le i), ← at_stage y (h.id_le i), e]

theorem PointedGeneric.interleave (hx : S.PointedGeneric x) (hy : R.PointedGeneric y)
    (hs : Subsingleton (S.obj 0).V) (hr : Subsingleton (R.obj 0).V) :
    ∃ F : S.seq.Point ≃ R.seq.Point, F x = y ∧
      (∀ n, ∃ m, ∃ f : CEpi (S.obj m) (R.obj n), ∀ z, (F z).val n = f (z.val m)) ∧
      (∀ n, ∃ m, ∃ g : CEpi (R.obj m) (S.obj n), ∀ z, (F.symm z).val n = g (z.val m)) := by
  let f₀ : CEpi (S.obj 0) (R.obj 0) := {
    f := fun _ => y.val 0
    onto := fun _ => ⟨x.val 0,hr.elim _ _⟩
    hom := fun _ => (R.obj 0).refl _
    lift := fun _ _ _ => ⟨_, _, hr.elim _ _, hr.elim _ _, (S.obj 0).refl (x.val 0)⟩
    fibers := fun _ _ _ a b _ _ => hs.elim a b ▸ Iff.rfl }
  choose b hb using step hx hy
  let a : ℕ → Link x y := Nat.rec ⟨0,0,f₀,rfl⟩ fun _ u => b u
  let r (i : ℕ) : Next (a i) (a (i + 1)) := (hb (a i)).some
  have hm : StrictMono (fun i => (a i).m) := strictMono_nat_of_lt_succ fun i => (r i).hm
  have hn : StrictMono (fun i => (a i).n) := strictMono_nat_of_lt_succ fun i => (r i).hn
  have hf (u : S.seq.Point) (i : ℕ) :
      R.π (r i).hn.le ((a (i + 1)).f (u.val (a (i + 1)).m)) = (a i).f (u.val (a i).m) := by
    erw [← (r i).fg, CEpi.comp_apply, ← CEpi.comp_apply (r i).g, (r i).gf, at_stage]
  have hg (v : R.seq.Point) (i : ℕ) :
      S.π (r i).hm.le ((r (i + 1)).g (v.val (a (i + 2)).n)) = (r i).g (v.val (a (i + 1)).n) := by
    erw [← (r i).gf, CEpi.comp_apply, ← CEpi.comp_apply (a (i + 1)).f, (r (i + 1)).fg, at_stage]
  choose F hF using fun u : S.seq.Point =>
    assemble R _ hn (fun i => (a i).f (u.val (a i).m)) (hf u)
  choose G hG using fun v : R.seq.Point =>
    assemble S _ hm (fun i => (r i).g (v.val (a (i + 1)).n)) (hg v)
  have l : LeftInverse G F := by
    intro u
    apply unique hm
    intro i
    exact (hG (F u) i).trans ((congrArg (r i).g (hF u (i + 1))).trans
      ((congrArg (fun t => t.f (u.val (a (i + 1)).m)) (r i).gf).trans (at_stage u (r i).hm.le)))
  have t : RightInverse G F := by
    intro v
    apply unique hn
    intro i
    erw [hF, hG, ← CEpi.comp_apply, (r i).fg, at_stage]
  refine ⟨⟨F,G,l,t⟩, unique hn _ _ (fun i => (hF x i).trans (a i).eq), ?_, ?_⟩
  · intro n
    refine ⟨_, (R.π (hn.id_le n)).comp (a n).f, fun u => ?_⟩
    exact (at_stage (F u) (hn.id_le n)).symm.trans (congrArg (R.π _) (hF u n))
  · intro n
    refine ⟨_, (S.π (hm.id_le n)).comp (r n).g, fun v => ?_⟩
    exact (at_stage (G v) (hm.id_le n)).symm.trans (congrArg (S.π _) (hG v n))

end Tower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_005

-- Source: TbeOp0172/Pullback.lean
section _Consolidated_006

/-!
# Pulling a finite cover back along a connected epimorphism

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Cover

variable {A B : Graph} {C : Cover A} {D : Cover B}

theorem edge (C : Cover A) {a b : A.V} (h : A.adj a b) :
    ∃ x y, C x = a ∧ C y = b ∧ C.E.adj x y := by
  obtain ⟨x, rfl⟩ := C.onto a
  obtain ⟨y, ⟨hy, rfl⟩, _⟩ := C.lift x b h
  exact ⟨x, y, rfl, rfl, hy⟩

/-- Composite of two connected covers. -/
def comp (C : Cover A) (U : Cover C.E) : Cover A where
  E := U.E
  f := C.f ∘ U.f
  onto := C.onto.comp U.onto
  hom h := C.hom (U.hom h)
  lift x a h := by
    obtain ⟨y, ⟨hy, rfl⟩, _⟩ := C.lift (U x) a h
    obtain ⟨z, ⟨hz, rfl⟩, _⟩ := U.lift x y hy
    exact ⟨z, ⟨hz, rfl⟩, fun w hw =>
      U.lift_unique hw.1 hz (C.lift_unique (U.hom hw.1) (U.hom hz) hw.2)⟩

variable (D) (f : CEpi A B)

/-- Vertices in the pullback square. -/
abbrev Pairs := {p : A.V × D.E.V // f p.1 = D p.2}

theorem pbConn (P : Pairs D f → Prop)
    (h : ∀ x y : Pairs D f, A.adj x.val.1 y.val.1 ∧ D.E.adj x.val.2 y.val.2 →
      (P x ↔ P y)) : ∀ x y, P x ↔ P y := by
  let s : D.E.V → Pairs D f := fun y => ⟨(f.sectionMap (D y), y), f.apply_sectionMap _⟩
  have aux (y : D.E.V) (a : A.V) (ha : f a = D y) : P ⟨(a, y), ha⟩ ↔ P (s y) := by
    let Q : A.V → Prop := fun b => ∃ e : f b = D y, P ⟨(b,y), e⟩
    have eq (b) (e : f b = D y) : Q b ↔ P ⟨(b,y), e⟩ :=
      ⟨fun ⟨_, he⟩ => he, fun he => ⟨e, he⟩⟩
    refine (eq a ha).symm.trans ((f.fibers (D y) Q ?_ a _ ha
      (f.apply_sectionMap _)).trans (eq _ (f.apply_sectionMap _)))
    intro i j hi hj hij
    exact (eq _ hi).trans ((h ⟨(i,y), hi⟩ ⟨(j,y), hj⟩ ⟨hij, D.E.refl y⟩).trans (eq _ hj).symm)
  rintro ⟨⟨a, x⟩, ha⟩ ⟨⟨b, y⟩, hb⟩
  refine (aux x a ha).trans (Iff.trans (D.E.conn (fun z => P (s z)) ?_ x y) (aux y b hb).symm)
  intro i j hij
  obtain ⟨u, v, hu, hv, huv⟩ := f.lift _ _ (D.hom hij)
  exact (aux i u hu).symm.trans
    ((h ⟨(u,i), hu⟩ ⟨(v,j), hv⟩ ⟨huv,hij⟩).trans (aux j v hv))

/-- The finite pullback of a connected covering along a connected epimorphism. -/
def pullback : Cover A where
  E := {
    V := Pairs D f
    finite := inferInstance
    nonempty := by
      obtain ⟨y, hy⟩ := D.onto (f (Classical.arbitrary A.V))
      exact ⟨⟨(_,y),hy.symm⟩⟩
    adj x y := A.adj x.val.1 y.val.1 ∧ D.E.adj x.val.2 y.val.2
    refl _ := ⟨A.refl _, D.E.refl _⟩
    symm h := ⟨A.symm h.1, D.E.symm h.2⟩
    conn := pbConn D f }
  f x := x.val.1
  onto a := by
    obtain ⟨y, hy⟩ := D.onto (f a)
    exact ⟨⟨(a,y),hy.symm⟩,rfl⟩
  hom h := h.1
  lift := by
    rintro ⟨⟨a,u⟩, ha⟩ b hab
    change f a = D u at ha
    obtain ⟨v, ⟨hv, he⟩, _⟩ := D.lift u (f b) (ha ▸ f.hom hab)
    refine ⟨⟨(b,v), he.symm⟩, ⟨⟨hab,hv⟩,rfl⟩, ?_⟩
    rintro ⟨⟨c,z⟩, hc⟩ ⟨⟨_, hz⟩, (rfl : c = b)⟩
    exact Subtype.ext (Prod.ext rfl (D.lift_unique hz hv (hc.symm.trans he.symm)))

/-- The second projection of a pullback. -/
def pullMap : Map (D.pullback f) D f.f where
  toFun x := x.val.2
  hom h := h.2
  comm x := x.property.symm

theorem card_pullback_le : Nat.card (D.pullback f).E.V ≤ Nat.card A.V * Nat.card D.E.V := by
  rw [← Nat.card_prod]
  exact Nat.card_le_card_of_injective (Subtype.val : Pairs D f → _) Subtype.val_injective

variable {D}

/-- A map over a connected epimorphism hits every lift of every point in each base fiber. -/
theorem Map.fiber_onto (g : Map C D f.f) (a : A.V) (y : D.E.V) (e : f a = D y) :
    ∃ x, C x = a ∧ g x = y := by
  let P := fun v => ∃ x, C x = (D.pullback f).f v ∧ g x = (D.pullMap f) v
  have step {u v : (D.pullback f).E.V} (h : (D.pullback f).E.adj u v) (hu : P u) : P v := by
    obtain ⟨x, hx, he⟩ := hu
    obtain ⟨z, ⟨hz, hval⟩, _⟩ := C.lift x ((D.pullback f) v) (hx.symm ▸ (D.pullback f).hom h)
    refine ⟨z, hval, D.lift_unique (g.hom hz) ?_ ?_⟩
    · rw [he]
      exact (D.pullMap f).hom h
    · rw [g.comm, hval, (D.pullMap f).comm]
  let x : C.E.V := Classical.arbitrary _
  let u : (D.pullback f).E.V := ⟨(C x,g x), (g.comm x).symm⟩
  exact ((D.pullback f).E.conn P (fun _ _ h => ⟨step h,step ((D.pullback f).E.symm h)⟩)
    u ⟨(a,y), e⟩).mp ⟨x,rfl,rfl⟩

theorem Map.onto (g : Map C D f.f) : Surjective g := by
  intro y
  obtain ⟨a, ha⟩ := f.onto (D y)
  obtain ⟨x, _, hx⟩ := Map.fiber_onto f g a y ha
  exact ⟨x, hx⟩

/-- A map over a connected epimorphism is onto vertices and edges. -/
def Map.epi (g : Map C D f.f) : GraphEpi C.E D.E where
  f := g
  hom := g.hom
  onto := Map.onto f g
  lift x y h := by
    obtain ⟨a,b,ha,hb,hab⟩ := f.lift _ _ (D.hom h)
    obtain ⟨u,hu,hx⟩ := Map.fiber_onto f g _ _ ha
    obtain ⟨v,⟨hv,he⟩,_⟩ := C.lift u b (hu.symm ▸ hab)
    exact ⟨u,v,hx,D.lift_unique (hx ▸ g.hom hv : D.E.adj x (g v)) h
      ((g.comm v).trans ((congrArg f.f he).trans hb)),hv⟩

end Cover

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_006

-- Source: TbeOp0172/TestGraph.lean
section _Consolidated_007

/-!
# Test graphs for a tower of covers

A graph consisting of two disjoint eight-cycles joined by a path of length two
already obstructs circle-likeness. The finite lifting argument works over any
test graph. An edge can be lifted starting in a specified nonempty part of a
vertex fiber provided that part is invariant under moves inside the fiber.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

/-- Every finite connected graph receives a connected epimorphism from a stage. -/
theorem Tower.test_graph {T : Tower} (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V)
    (B : Graph) : ∃ n, Nonempty (CEpi (T.obj n) B) := by
  let a : (T.obj 0).V := Classical.arbitrary _
  let f : CEpi B (T.obj 0) := {
    f := fun _ ↦ a
    onto := fun b ↦ ⟨Classical.arbitrary _, h0.elim a b⟩
    hom := fun _ ↦ (T.obj 0).refl a
    lift := fun b c _ ↦ ⟨Classical.arbitrary _, Classical.arbitrary _, h0.elim _ _,
      h0.elim _ _, B.refl _⟩
    fibers := fun _ P h a b _ _ ↦ B.conn P (fun x y ↦ h x y (h0.elim _ _) (h0.elim _ _)) a b }
  obtain ⟨n, -, g, -⟩ := hT 0 B f
  exact ⟨n, ⟨g⟩⟩

/-- Lifting over the composite of a covering and a connected epimorphism. -/
theorem Cover.lift_across {A B : Graph} (C : Cover A) (f : CEpi A B) {i j : B.V}
    (hij : B.adj i j) (P : C.E.V → Prop) (hp : ∃ x, f (C x) = i ∧ P x)
    (hc : ∀ x y, f (C x) = i → f (C y) = i → C.E.adj x y → (P x ↔ P y)) :
    ∃ x y, P x ∧ f (C x) = i ∧ f (C y) = j ∧ C.E.adj x y := by
  let Q (u : A.V) := ∃ x, C x = u ∧ P x
  have step (u v : A.V) (hu : f u = i) (hv : f v = i) (h : A.adj u v) :
      Q u → Q v := by
    rintro ⟨x, rfl, hx⟩
    obtain ⟨y, ⟨hxy, hy⟩, -⟩ := C.lift x v h
    exact ⟨y, hy, (hc x y hu (hy.symm ▸ hv) hxy).mp hx⟩
  obtain ⟨a, ha, hpa⟩ := hp
  obtain ⟨u, v, hu, hv, huv⟩ := f.lift i j hij
  have hqu := (f.fibers i Q (fun b c hb hc hbc ↦
    ⟨step b c hb hc hbc, step c b hc hb (A.symm hbc)⟩) _ _ ha hu).mp ⟨a, rfl, hpa⟩
  obtain ⟨x, rfl, hx⟩ := hqu
  obtain ⟨y, ⟨hxy, rfl⟩, -⟩ := C.lift x v huv
  exact ⟨x, y, hx, hu, hv, hxy⟩

namespace Test

/-- The sign chooses a cycle. The extra vertex lies on the path between cycles. -/
abbrev Vertex := Option (Bool × Fin 8)

/-- Adjacency on a reflexive eight-cycle. -/
def next (i j : Fin 8) : Prop := i = j ∨ i + 1 = j ∨ j + 1 = i

/-- The extra vertex is joined to the origin of each cycle. -/
def linked : Vertex → Vertex → Prop
  | none, none => True
  | none, some (_, i) => i = 0
  | some (_, i), none => i = 0
  | some (b, i), some (b', j) => b = b' ∧ next i j

theorem linked_conn (P : Vertex → Prop)
    (h : ∀ x y, linked x y → (P x ↔ P y)) : ∀ x y, P x ↔ P y := by
  have root (x : Vertex) : P x ↔ P none := by
    rcases x with _ | ⟨b, i⟩
    · rfl
    induction i using Fin.induction with
    | zero => exact h _ _ (show (0 : Fin 8) = 0 from rfl)
    | succ i ih =>
      refine (h (some (b, i.succ)) (some (b, i.castSucc)) ⟨rfl, Or.inr (Or.inr ?_)⟩).trans ih
      exact (show ∀ j : Fin 7, j.castSucc + 1 = j.succ from by decide) i
  exact fun x y ↦ (root x).trans (root y).symm

/-- Two eight-cycles joined by a path of length two. -/
def graph : Graph where
  V := Vertex
  finite := inferInstance
  nonempty := inferInstance
  adj := linked
  refl := by
    rintro (_ | ⟨_, _⟩)
    · trivial
    · exact ⟨rfl, Or.inl rfl⟩
  symm := by
    rintro (_ | ⟨b, i⟩) (_ | ⟨c, j⟩) h
    · trivial
    · exact h
    · exact h
    · exact ⟨h.1.symm, h.2.imp Eq.symm Or.symm⟩
  conn := linked_conn

/-- A vertex of one of the two cycles. -/
def node (b : Bool) (i : Fin 8) : graph.V := some (b, i)

theorem across (i j : Fin 8) : ¬graph.adj (node false i) (node true j) :=
  fun h ↦ Bool.false_ne_true h.1

theorem neighbors (b : Bool) (i : Fin 8) :
    ∃ j k, graph.adj (node b i) (node b j) ∧ graph.adj (node b i) (node b k) ∧
      ¬graph.adj (node b j) (node b k) := by
  refine ⟨i + 1, i - 1, ⟨rfl, Or.inr (Or.inl rfl)⟩,
    ⟨rfl, Or.inr (Or.inr (sub_add_cancel _ _))⟩, fun h ↦ ?_⟩
  exact (show ∀ i : Fin 8, ¬next (i + 1) (i - 1) from by unfold next; decide) i h.2

end Test

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_007

-- Source: TbeOp0172/Quotient.lean
section _Consolidated_008

/-!
# The quotient of threads by adjacency

When adjacency is transitive, its graph is a closed equivalence relation. The
quotient is a compact connected metrizable space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172.GraphSeq

variable (S : GraphSeq)
    (ht : ∀ {x y z : S.Point}, S.Adj x y → S.Adj y z → S.Adj x z)

/-- Adjacency as an equivalence relation. -/
def rel : Setoid S.Point where
  r := S.Adj
  iseqv := ⟨fun x n => (S.obj n).refl (x.val n), fun e n => (S.obj n).symm (e n), ht⟩

/-- Realize the graph sequence as its adjacency quotient. -/
abbrev Space := Quotient (S.rel ht)

/-- The quotient map. -/
def q : S.Point → S.Space ht := Quotient.mk _

theorem q_eq_iff {x y : S.Point} : S.q ht x = S.q ht y ↔ S.Adj x y :=
  Quotient.eq

theorem isQuotientMap_q : IsQuotientMap (S.q ht) := isQuotientMap_quotient_mk'

theorem continuous_q : Continuous (S.q ht) := (S.isQuotientMap_q ht).continuous

theorem surjective_q : Surjective (S.q ht) := (S.isQuotientMap_q ht).surjective

instance : Nonempty (S.Space ht) :=
  ⟨S.q ht (Classical.arbitrary _)⟩

instance : CompactSpace (S.Space ht) :=
  (S.surjective_q ht).compactSpace (S.continuous_q ht)

theorem isClosedMap_q : IsClosedMap (S.q ht) := by
  intro U hu
  apply (S.isQuotientMap_q ht).isCoinducing.isClosed_preimage.mp
  have e : S.q ht ⁻¹' (S.q ht '' U) =
      Prod.snd '' ({p : S.Point × S.Point | S.Adj p.1 p.2} ∩ Prod.fst ⁻¹' U) := by
    ext y
    constructor
    · rintro ⟨x, hx, he⟩
      exact ⟨(x,y), ⟨(S.q_eq_iff ht).mp he, hx⟩, rfl⟩
    · rintro ⟨⟨x,y⟩, ⟨he,hx⟩, rfl⟩
      exact ⟨x, hx, (S.q_eq_iff ht).mpr he⟩
  rw [e]
  exact ((S.closed_adj.inter (hu.preimage continuous_fst)).isCompact.image continuous_snd).isClosed

theorem isProperMap_q : IsProperMap (S.q ht) := by
  refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨S.continuous_q ht, S.isClosedMap_q ht, ?_⟩
  intro y
  obtain ⟨x,rfl⟩ := S.surjective_q ht y
  have e : S.q ht ⁻¹' {S.q ht x} = {p : S.Point | S.Adj p x} := by
    ext z
    exact S.q_eq_iff ht
  rw [e]
  exact (S.closed_adj.preimage (continuous_id.prodMk continuous_const)).isCompact

instance : T2Space (S.Space ht) := by
  apply t2_iff_isClosed_diagonal.mpr
  have e : diagonal (S.Space ht) =
      Prod.map (S.q ht) (S.q ht) '' {p : S.Point × S.Point | S.Adj p.1 p.2} := by
    ext ⟨x,y⟩
    constructor
    · intro h
      obtain ⟨a,rfl⟩ := S.surjective_q ht x
      obtain ⟨b,rfl⟩ := S.surjective_q ht y
      exact ⟨(a,b), (S.q_eq_iff ht).mp h, rfl⟩
    · rintro ⟨⟨a,b⟩, hab, e⟩
      exact e ▸ (show Prod.map (S.q ht) (S.q ht) (a,b) ∈ diagonal _ from (S.q_eq_iff ht).mpr hab)
  rw [e]
  exact ((S.isProperMap_q ht).prodMap (S.isProperMap_q ht)).isClosedMap _ S.closed_adj

instance : SecondCountableTopology (S.Space ht) := by
  let I := Σ n, Set (S.obj n).V
  let C (i : I) : Set S.Point := {x | x.val i.1 ∈ i.2}
  let G (i : I) : Set (S.Space ht) := (S.q ht '' (C i)ᶜ)ᶜ
  apply IsTopologicalBasis.secondCountableTopology _ (countable_range G)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨i,rfl⟩
    exact (S.isClosedMap_q ht _ (((isOpen_discrete i.2).preimage
      (S.continuous_proj i.1)).isClosed_compl)).isOpen_compl
  intro a U ha hu
  have h1 : IsOpen (S.q ht ⁻¹' {a}ᶜ) :=
    isClosed_singleton.isOpen_compl.preimage (S.continuous_q ht)
  have h2 := hu.preimage (S.continuous_q ht)
  obtain ⟨n, _, hn⟩ := S.same_stage
    ((h1.preimage continuous_fst).union (h2.preimage continuous_snd))
    (fun x => by
      by_cases h : S.q ht x = a
      · exact Or.inr (show S.q ht x ∈ U from h.symm ▸ ha)
      · exact Or.inl h) 0
  let i : I := ⟨n, (fun x : S.Point => x.val n) '' (S.q ht ⁻¹' {a})⟩
  refine ⟨G i, mem_range_self i, ?_, ?_⟩
  · rintro ⟨x,hx,he⟩
    exact hx ⟨x, he, rfl⟩
  · intro b hb
    obtain ⟨y,rfl⟩ := S.surjective_q ht b
    have hy : y ∈ C i := by
      by_contra h
      exact hb ⟨y,h,rfl⟩
    obtain ⟨x,hx,he⟩ := hy
    exact (hn x y he).resolve_left (fun h => h hx)

instance : MetrizableSpace (S.Space ht) := metrizableSpace_of_t3_secondCountable _

instance : ConnectedSpace (S.Space ht) := by
  refine connectedSpace_iff_clopen.mpr ⟨inferInstance, fun U hu => ?_⟩
  obtain ⟨n, _, hn⟩ := S.clopen_stage (hu.preimage (S.continuous_q ht)) 0
  let P (v : (S.obj n).V) := ∃ x : S.Point, x.val n = v ∧ S.q ht x ∈ U
  have ke (x : S.Point) : P (x.val n) ↔ S.q ht x ∈ U := by
    constructor
    · rintro ⟨y, h, e⟩
      exact (hn y x h).mp e
    · exact fun h => ⟨x, rfl, h⟩
  have hc : ∀ a b, (S.obj n).adj a b → (P a ↔ P b) := by
    intro a b h
    obtain ⟨x, y, rfl, rfl, e⟩ := S.edge_lift n a b h
    rw [ke, ke, (S.q_eq_iff ht).mpr e]
  rcases U.eq_empty_or_nonempty with h | ⟨a,ha⟩
  · exact Or.inl h
  refine Or.inr (eq_univ_of_forall fun b => ?_)
  obtain ⟨x,rfl⟩ := S.surjective_q ht a
  obtain ⟨y,rfl⟩ := S.surjective_q ht b
  exact (ke y).mp (((S.obj n).conn P hc _ _).mp ((ke x).mpr ha))

end TopologyByExample.OpenProblems.Solutions.TbeOp0172.GraphSeq

end
end _Consolidated_008

-- Source: TbeOp0172/Star.lean
section _Consolidated_009

/-!
# Adjacency in the projective limit

Subdivide by replacing each vertex with the clique of its incident directed edges,
including its loop. Only the two orientations of an edge connect different cliques.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Graph

variable (A : Graph)

/-- Vertices are directed edges with fixed initial point in each clique. -/
abbrev Incidence := {p : A.V × A.V // A.adj p.1 p.2}

/-- The incidence belonging to the loop at a vertex. -/
def hub (a : A.V) : A.Incidence := ⟨(a, a), A.refl a⟩

/-- Adjacency after separating the different edges incident to each vertex. -/
def refineAdj (a b : A.Incidence) : Prop :=
  a.val.1 = b.val.1 ∨ a.val.1 = b.val.2 ∧ a.val.2 = b.val.1

/-- Refinement of a graph by its incidences. -/
def refineGraph : Graph where
  V := A.Incidence
  finite := inferInstance
  nonempty := ⟨A.hub (Classical.arbitrary _)⟩
  adj := A.refineAdj
  refl _ := Or.inl rfl
  symm := fun h => h.imp Eq.symm fun he => ⟨he.2.symm, he.1.symm⟩
  conn := by
    intro P h a b
    have hc : ∀ i j, A.adj i j → (P (A.hub i) ↔ P (A.hub j)) := by
      intro i j hij
      have h₁ := h (A.hub i) ⟨(i, j), hij⟩ (Or.inl rfl)
      have h₂ := h ⟨(i, j), hij⟩ ⟨(j, i), A.symm hij⟩ (Or.inr ⟨rfl, rfl⟩)
      have h₃ := h ⟨(j, i), A.symm hij⟩ (A.hub j) (Or.inl rfl)
      exact h₁.trans (h₂.trans h₃)
    exact (h a (A.hub _) (Or.inl rfl)).trans ((A.conn _ hc _ _).trans (h _ b (Or.inl rfl)))

/-- Connected epimorphism from the refinement to the original graph. -/
def refineMap : CEpi A.refineGraph A where
  f a := a.val.1
  onto a := ⟨A.hub a, rfl⟩
  hom := by
    intro a b h
    rcases h with h | ⟨_, h⟩
    · rw [show a.val.1 = b.val.1 from h]
      exact A.refl _
    rw [← show a.val.2 = b.val.1 from h]
    exact a.property
  lift x y h := ⟨⟨(x,y), h⟩, ⟨(y,x), A.symm h⟩, rfl, rfl, Or.inr ⟨rfl, rfl⟩⟩
  fibers b P h a c ha hc := h a c ha hc (Or.inl (ha.trans hc.symm))

theorem refine_pair {x y z : A.refineGraph.V}
    (h : A.refineGraph.adj x y) (k : A.refineGraph.adj x z) :
    A.refineMap y = A.refineMap x ∨ A.refineMap z = A.refineMap x ∨
      A.refineMap y = A.refineMap z := by
  rcases h with h | ⟨_, h⟩
  · exact Or.inl h.symm
  rcases k with k | ⟨_, k⟩
  · exact Or.inr (Or.inl k.symm)
  exact Or.inr (Or.inr (h.symm.trans k))

end Graph

namespace Tower

variable {S : Tower} {x y z : S.seq.Point}

/-- Incidence refinements rule out trios of distinct adjacent points. -/
theorem Generic.two (h : S.Generic) (hxy : S.seq.Adj x y) (hxz : S.seq.Adj x z) :
    y = x ∨ z = x ∨ y = z := by
  have hfinite (n : ℕ) : y.val n = x.val n ∨ z.val n = x.val n ∨ y.val n = z.val n := by
    obtain ⟨m, i, g, hg⟩ := h n _ (S.obj n).refineMap
    have he := (S.obj n).refine_pair (g.hom (hxy m)) (g.hom (hxz m))
    change ((S.obj n).refineMap.comp g) (y.val m) = ((S.obj n).refineMap.comp g) (x.val m) ∨
      ((S.obj n).refineMap.comp g) (z.val m) = ((S.obj n).refineMap.comp g) (x.val m) ∨
      ((S.obj n).refineMap.comp g) (y.val m) = ((S.obj n).refineMap.comp g) (z.val m) at he
    rw [hg] at he
    exact he.imp (fun hy => (y.property i).symm.trans (hy.trans (x.property i))) (fun hh =>
      hh.imp (fun hz => (z.property i).symm.trans (hz.trans (x.property i)))
        fun hy => (y.property i).symm.trans (hy.trans (z.property i)))
  have hdiff (p q : S.seq.Point) (hne : p ≠ q) :
      ∃ n, ∀ m ≥ n, p.val m ≠ q.val m := by
    have he : ¬ ∀ n, p.val n = q.val n := fun he => hne (Subtype.ext (funext he))
    obtain ⟨n, hn⟩ := not_forall.mp he
    exact ⟨n, fun m i hm => hn ((p.property i).symm.trans
      ((congrArg (S.seq.π i).f hm).trans (q.property i)))⟩
  by_contra! ha
  obtain ⟨i, hi⟩ := hdiff y x ha.1
  obtain ⟨j, hj⟩ := hdiff z x ha.2.1
  obtain ⟨k, hk⟩ := hdiff y z ha.2.2
  rcases hfinite (i+j+k) with he | he | he
  · exact hi _ (by omega) he
  · exact hj _ (by omega) he
  exact hk _ (by omega) he

theorem Generic.trans (h : S.Generic) (hxy : S.seq.Adj x y) (hyz : S.seq.Adj y z) :
    S.seq.Adj x z := by
  rcases h.two (x := y) (y := x) (fun n => (S.seq.obj n).symm (hxy n)) hyz with rfl | rfl | rfl
  · exact hyz
  · exact hxy
  exact fun n => (S.seq.obj n).refl _

end Tower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_009

-- Source: TbeOp0172/Components.lean
section _Consolidated_010

/-!
# Selecting a connected component of a finite cover

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

/-- A graph over a finite graph with unique neighbor lifting, possibly disconnected. -/
structure Sheets (A : Graph) where
  /-- Vertices of the possibly disconnected covering. -/
  V : Type
  finite : Finite V
  /-- Projection to the base vertices. -/
  f : V → A.V
  /-- Adjacency in the covering graph. -/
  adj : V → V → Prop
  refl : ∀ x, adj x x
  symm : ∀ {x y}, adj x y → adj y x
  hom : ∀ {x y}, adj x y → A.adj (f x) (f y)
  lift : ∀ x y, A.adj (f x) y → ∃! z, adj x z ∧ f z = y

attribute [instance] Sheets.finite

namespace Sheets

variable {A : Graph} (S : Sheets A) (u : S.V)

/-- Vertices on which all locally constant predicates agree with their value at u. -/
def Reach (v : S.V) : Prop :=
  ∀ P : S.V → Prop, (∀ x y, S.adj x y → (P x ↔ P y)) → (P u ↔ P v)

theorem base : S.Reach u u := fun _ _ => Iff.rfl

theorem step {v w : S.V} (hv : S.Reach u v) (h : S.adj v w) : S.Reach u w :=
  fun P hp => (hv P hp).trans (hp _ _ h)

theorem lift_reach {a b : A.V} (h : A.adj a b) (ha : ∃ x, S.Reach u x ∧ S.f x = a) :
    ∃ x, S.Reach u x ∧ S.f x = b := by
  obtain ⟨x, hx, rfl⟩ := ha
  obtain ⟨y, ⟨hy, he⟩, _⟩ := S.lift x b h
  exact ⟨y, S.step u hx hy, he⟩

/-- Restricting to one component gives a connected covering of the whole base. -/
def component : Cover A where
  E := {
    V := {v : S.V // S.Reach u v}
    finite := inferInstance
    nonempty := ⟨⟨u, S.base u⟩⟩
    adj x y := S.adj x.val y.val
    refl x := S.refl x.val
    symm h := S.symm h
    conn := by
      intro P h x y
      let Q (v : S.V) := ∃ e : S.Reach u v, P ⟨v,e⟩
      have aux {i j} (hij : S.adj i j) : Q i → Q j := by
        rintro ⟨e,hi⟩
        exact ⟨S.step u e hij, (h _ _ hij).mp hi⟩
      have hq : ∀ i j, S.adj i j → (Q i ↔ Q j) :=
        fun _ _ hij => ⟨aux hij,aux (S.symm hij)⟩
      have e (z : {v : S.V // S.Reach u v}) : P z ↔ Q z.val :=
        ⟨fun hz => ⟨z.property,hz⟩,fun ⟨_,hz⟩ => hz⟩
      exact (e x).trans (((x.property Q hq).symm.trans (y.property Q hq)).trans (e y).symm) }
  f x := S.f x.val
  onto a := by
    obtain ⟨x, hx, he⟩ := (A.conn (fun b => ∃ t, S.Reach u t ∧ S.f t = b)
      (fun _ _ h => ⟨S.lift_reach u h,S.lift_reach u (A.symm h)⟩)
      (S.f u) a).mp ⟨u,S.base u,rfl⟩
    exact ⟨⟨x,hx⟩,he⟩
  hom h := S.hom h
  lift x b h := by
    obtain ⟨y, ⟨hy, he⟩, hu⟩ := S.lift x.val b h
    exact ⟨⟨y,S.step u x.property hy⟩, ⟨hy,he⟩, fun z hz => Subtype.ext (hu z.val hz)⟩

end Sheets

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_010

-- Source: TbeOp0172/Double.lean
section _Consolidated_011

/-!
# A double cover with sheet changes confined over one vertex

Thicken each vertex by three colors. Over a chosen vertex of the covering
graph, crossing between colors zero and one changes sheets. All other
edges preserve the sheet. The third color connects each individual sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace CoverTower

variable {T : Tower} {C : CoverTower T}

/-- A connected finite extension of the base together with a connected covering
mapping to the old cover can be dominated, compatibly with the given map. -/
theorem dominates (hT : T.Generic) (hc : C.Cofinal) (n : ℕ) {B : Graph}
    (f : CEpi B (T.obj n)) (D : Cover B) (g : Cover.Map D (C.r n) f.f) :
    ∃ m, ∃ h : n ≤ m, ∃ e : GraphEpi (C.r m).E D.E, ∀ y, g (e y) = C.π h y := by
  obtain ⟨k, i, t, he⟩ := hT n B f
  let x : C.seq.Point := Classical.arbitrary _
  have ex : f (t (C.r k (x.val k))) = C.r n (x.val n) := by
    change (f.comp t) _ = _
    rw [he]
    exact (C.comm i _).symm.trans (congrArg (C.r n) (x.property i))
  obtain ⟨d,hd,ed⟩ := Cover.Map.fiber_onto f g _ _ ex
  let u : (D.pullback t).E.V := ⟨(_,d), hd.symm⟩
  obtain ⟨m, j, p, hp⟩ := hc k (D.pullback t) x u rfl
  let e := (Cover.Map.epi t (D.pullMap t)).comp (Cover.Map.epi (T.π j) p)
  have comm (y : (C.r m).E.V) : C.r n (g (e y)) = T.π (i.trans j) (C.r m y) := by
    change C.r n (g (D.pullMap t (p y))) = _
    rw [g.comm, (D.pullMap t).comm, p.comm, T.comp i j, ← he]
    rfl
  let w : Cover.Map (C.r m) (C.r n) (T.π (i.trans j)).f :=
    ⟨g ∘ e, fun hh => g.hom (e.hom hh), comm⟩
  refine ⟨m, i.trans j, e, w.unique (C.map _) (x.val m) ?_⟩
  change g (D.pullMap t (p (x.val m))) = C.π (i.trans j) (x.val m)
  rw [hp]
  exact ed.trans (x.property (i.trans j)).symm

end CoverTower

namespace Triple

/-- Replace each vertex by a triangle, joining all vertices of neighboring triangles. -/
def graph (A : Graph) : Graph where
  V := A.V × Fin 3
  finite := inferInstance
  nonempty := inferInstance
  adj x y := A.adj x.1 y.1
  refl x := A.refl x.1
  symm h := A.symm h
  conn P h x y := by
    have hc := A.conn (fun z => P (z,0)) (fun a b hab => h _ _ hab) x.1 y.1
    exact (h x (x.1,0) (A.refl _)).trans (hc.trans (h (y.1,0) y (A.refl _)))

/-- Projection after thickening. -/
def drop (A : Graph) : CEpi (graph A) A where
  f x := x.1
  onto a := ⟨(a,0), rfl⟩
  hom h := h
  lift a b h := ⟨(a,0), (b,0), rfl, rfl, h⟩
  fibers _ _ h x y hx hy := h x y hx hy (by
    change A.adj x.1 y.1
    change x.1 = _ at hx
    change y.1 = _ at hy
    rw [hx,hy]
    exact A.refl _)

variable {A : Graph} (D : Cover A) (a : D.E.V)

/-- A vertex upstairs records its old vertex, color and sheet. -/
abbrev V := D.E.V × Fin 3 × Bool

/-- The only color pairs that can switch sheets. -/
def crossed (i j : Fin 3) : Prop := i = 0 ∧ j = 1 ∨ i = 1 ∧ j = 0

/-- Sheet transport along a step in the thickened graph. -/
def step (u v : D.E.V) (i j : Fin 3) (b : Bool) : Bool := by
  classical
  exact if u = a ∧ v = a ∧ crossed i j then !b else b

theorem reverse (u v : D.E.V) (i j : Fin 3) (b : Bool) :
    step D a v u j i (step D a u v i j b) = b := by
  have e : v = a ∧ u = a ∧ crossed j i ↔ u = a ∧ v = a ∧ crossed i j := by
    unfold crossed
    tauto
  by_cases h : u = a ∧ v = a ∧ crossed i j
  · simp only [step, ite_eq_left h, ite_eq_left (e.mpr h), Bool.not_not]
  · simp only [step, ite_eq_right h, ite_eq_right (mt e.mp h)]

/-- Adjacency in the double covering graph. -/
def Edge (x y : V D) : Prop :=
  D.E.adj x.1 y.1 ∧ step D a x.1 y.1 x.2.1 y.2.1 x.2.2 = y.2.2

theorem connects (P : V D → Prop) (h : ∀ x y, Edge D a x y → (P x ↔ P y)) :
    ∀ x y, P x ↔ P y := by
  have c (x : V D) : P x ↔ P (a,2,x.2.2) := by
    refine (h x (x.1,2,x.2.2) ⟨D.E.refl _, ?_⟩).trans ?_
    · simp only [step, crossed, Fin.isValue, Fin.reduceEq, and_false, or_self, ↓reduceIte]
    · refine D.E.conn (fun u => P (u,2,x.2.2)) (fun u v huv => h _ _ ⟨huv,?_⟩) x.1 a
      simp only [step, crossed, Fin.isValue, Fin.reduceEq, and_self, or_self, and_false, ↓reduceIte]
  have flip : P (a,2,false) ↔ P (a,2,true) := by
    refine (c (a,0,false)).symm.trans ((h (a,0,false) (a,1,true)
      ⟨D.E.refl _, ?_⟩).trans (c (a,1,true)))
    simp only [step, crossed, Fin.isValue, and_self, zero_ne_one, one_ne_zero, or_false,
        ↓reduceIte, Bool.not_false]
  intro x y
  refine (c x).trans (Iff.trans ?_ (c y).symm)
  cases x.2.2 <;> cases y.2.2 <;> first | rfl | exact flip | exact flip.symm

/-- The two-sheeted cover of the pulled-back graph, viewed over the thickened base. -/
def cover : Cover (graph A) where
  E := {
    V := V D
    finite := inferInstance
    nonempty := inferInstance
    adj := Edge D a
    refl x := by
      refine ⟨D.E.refl _, ?_⟩
      have h : ¬crossed x.2.1 x.2.1 := by
        unfold crossed
        omega
      simp only [step, h, and_false, ↓reduceIte]
    symm := by
      intro x y h
      refine ⟨D.E.symm h.1, ?_⟩
      rw [← h.2, reverse]
    conn := connects D a }
  f x := (D x.1, x.2.1)
  onto := by
    rintro ⟨u,i⟩
    obtain ⟨v,rfl⟩ := D.onto u
    exact ⟨(v,i,false), rfl⟩
  hom h := D.hom h.1
  lift := by
    rintro ⟨u,i,b⟩ ⟨v,j⟩ h
    obtain ⟨w, ⟨hw, rfl⟩, _⟩ := D.lift u v h
    refine ⟨(w,j,step D a u w i j b), ⟨⟨hw,rfl⟩,rfl⟩, ?_⟩
    rintro ⟨t,k,d⟩ ⟨⟨ht,he⟩,e⟩
    change (D t,k) = (D w,j) at e
    obtain ⟨et,rfl⟩ := Prod.mk.inj e
    obtain rfl := D.lift_unique ht hw et
    exact Prod.ext rfl (Prod.ext rfl he.symm)

/-- Forget the color and sheet. -/
def forget : Cover.Map (cover D a) D (drop A).f where
  toFun x := x.1
  hom h := h.1
  comm _ := rfl

end Triple

namespace CoverTower

variable {T : Tower} {C : CoverTower T}

/-- Above every vertex the two sheets both occur. Along an edge that starts
away from the prescribed vertex the sheet is constant. -/
theorem sheet_stage (hT : T.Generic) (hc : C.Cofinal) {n : ℕ} (a : (C.r n).E.V) :
    ∃ m, ∃ h : n ≤ m, ∃ f : (C.r m).E.V → Bool,
      (∀ x y, (C.r m).E.adj x y → C.π h x ≠ a → f x = f y) ∧
      (∀ b z, ∃ x, C.π h x = b ∧ f x = z) ∧
      (∃ x y, ¬(C.r m).E.adj x y) := by
  obtain ⟨m, h, e, he⟩ := dominates hT hc n (Triple.drop (T.obj n))
    (Triple.cover (C.r n) a) (Triple.forget _ _)
  refine ⟨m, h, fun x => (e x).2.2, ?_, ?_, ?_⟩
  · intro x y hxy hx
    have neq : (e x).1 ≠ a := fun h' => hx ((he x).symm.trans h')
    have eq := (e.hom hxy).2
    simpa only [Triple.step, neq, false_and, ite_false] using eq
  · intro b z
    obtain ⟨x,hx⟩ := e.onto (b,2,z)
    refine ⟨x, ?_, ?_⟩
    · rw [← he, hx]
      rfl
    · exact congrArg (fun p : (Triple.cover (C.r n) a).E.V => p.2.2) hx
  · obtain ⟨x,hx⟩ := e.onto (a,2,false)
    obtain ⟨y,hy⟩ := e.onto (a,2,true)
    refine ⟨x, y, fun hxy => ?_⟩
    have h' := e.hom hxy
    rw [hx,hy] at h'
    have h'' : Triple.step (C.r n) a a a 2 2 false = true := h'.2
    simp only [Triple.step, Triple.crossed, Fin.isValue, Fin.reduceEq, and_self, or_self,
        and_false, ↓reduceIte, Bool.false_eq_true] at h''

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_011

-- Source: TbeOp0172/Labels.lean
section _Consolidated_012

/-!
# Labelling finite graph maps by bounded tables

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Graph

/-- A finite labelling for a graph mapping to a fixed graph. -/
abbrev Table (A : Graph) (k : ℕ) :=
  Σ n : Fin (k+1), (Fin n.val → Fin n.val → Prop) × (Fin n.val → A.V)

variable {A B C : Graph} {k : ℕ}

/-- The table of a map, after enumerating the vertices of its domain. -/
def table (f : B.V → A.V) (h : Nat.card B.V ≤ k) : A.Table k :=
  let i := (Finite.equivFin B.V).symm
  ⟨⟨_,Nat.lt_succ_of_le h⟩, (fun x y => B.adj (i x) (i y)), f ∘ i⟩

/-- The vertices of the domain can be recovered up to isomorphism from the table. -/
theorem table_iso {f : B.V → A.V} {g : C.V → A.V}
    {hb : Nat.card B.V ≤ k} {hc : Nat.card C.V ≤ k} (he : table f hb = table g hc) :
    ∃ e : B.V ≃ C.V, (∀ x y, B.adj x y ↔ C.adj (e x) (e y)) ∧ ∀ x, g (e x) = f x := by
  suffices ∀ (b c : Fin (k+1)) (i : Fin b.val ≃ B.V) (j : Fin c.val ≃ C.V),
      (⟨b, (fun x y => B.adj (i x) (i y)), f ∘ i⟩ : A.Table k) =
        ⟨c, (fun x y => C.adj (j x) (j y)), g ∘ j⟩ →
      ∃ e : B.V ≃ C.V, (∀ x y, B.adj x y ↔ C.adj (e x) (e y)) ∧
        ∀ x, g (e x) = f x from
    this ⟨_,Nat.lt_succ_of_le hb⟩ ⟨_,Nat.lt_succ_of_le hc⟩
      (Finite.equivFin B.V).symm (Finite.equivFin C.V).symm he
  intro b c i j eq
  obtain ⟨rfl, h⟩ := Sigma.mk.inj_iff.mp eq
  obtain ⟨ha, hf⟩ := Prod.mk.inj (eq_of_heq h)
  refine ⟨i.symm.trans j, ?_, ?_⟩
  · intro x y
    simpa only [Equiv.trans_apply,
        Equiv.apply_symm_apply] using iff_of_eq (congrFun (congrFun ha (i.symm x)) (i.symm y))
  · intro x
    simpa only [Equiv.trans_apply, comp_apply,
        Equiv.apply_symm_apply] using (congrFun hf (i.symm x)).symm

/-- Relabelling the vertices is a connected epimorphism. -/
def relabel (e : B.V ≃ C.V) (he : ∀ x y, B.adj x y ↔ C.adj (e x) (e y)) : CEpi B C where
  f := e
  onto := e.surjective
  hom := (he _ _).mp
  lift a b h := by
    exact ⟨_,_,e.apply_symm_apply a, e.apply_symm_apply b, (he _ _).mpr (by simpa)⟩
  fibers := by
    intro b P _ x y hx hy
    rw [e.injective (hx.trans hy.symm)]

end Graph

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_012

-- Source: TbeOp0172/Sheets.lean
section _Consolidated_013

/-!
# Lifting across vertex cylinders

Pull a test graph back to the inverse limit of the covering graphs. Every nonempty
clopen part of one vertex cylinder that is saturated for adjacency within that
cylinder meets, across an edge, the cylinder of each neighboring vertex.
Indeed the clopen test factors through a finite stage, where the one-edge
lifting property and connectedness of the base fibers apply.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace CoverTower

variable {T : Tower} (C : CoverTower T) {B : Graph} {n : ℕ} (f : CEpi (T.obj n) B)

/-- Threads over one vertex of the test graph. -/
def sheet (i : B.V) : Set C.seq.Point :=
  {x | f (C.r n (x.val n)) = i}

theorem sheet_nonempty (i : B.V) : (C.sheet f i).Nonempty := by
  obtain ⟨v, hv⟩ := f.onto i
  obtain ⟨u, hu⟩ := (C.r n).onto v
  obtain ⟨x, hx⟩ := C.seq.proj_onto n u
  exact ⟨x, by change x.val n = u at hx; simp only [sheet, mem_ofPred_eq, hx, hu, hv]⟩

theorem sheet_clopen (i : B.V) : IsClopen (C.sheet f i) := by
  let U := {v : (C.seq.obj n).V | f (C.r n v) = i}
  exact ⟨(isClosed_discrete U).preimage (C.seq.continuous_proj _),
    (isOpen_discrete U).preimage (C.seq.continuous_proj _)⟩

theorem sheet_adj {i j : B.V} {x y : C.seq.Point}
    (hx : x ∈ C.sheet f i) (hy : y ∈ C.sheet f j) (h : C.seq.Adj x y) : B.adj i j := by
  rw [← (show f (C.r n (x.val n)) = i from hx), ← (show f (C.r n (y.val n)) = j from hy)]
  exact f.hom ((C.r n).hom (h n))

theorem mem_sheet_iff {m : ℕ} (h : n ≤ m) (i : B.V) (x : C.seq.Point) :
    x ∈ C.sheet f i ↔ (f.comp (T.π h)) (C.r m (x.val m)) = i := by
  exact iff_of_eq (congrArg (fun y ↦ f y = i) ((C.proj x).property h).symm)

theorem sheet_hit {i j : B.V} (hij : B.adj i j) {U : Set C.seq.Point} (hu : IsClopen U)
    (hn : ∃ x ∈ C.sheet f i, x ∈ U)
    (hs : ∀ x ∈ C.sheet f i, ∀ y ∈ C.sheet f i, C.seq.Adj x y → (x ∈ U ↔ y ∈ U)) :
    ∃ x ∈ C.sheet f i, x ∈ U ∧ ∃ y ∈ C.sheet f j, C.seq.Adj x y := by
  obtain ⟨m, h, hm⟩ := C.seq.clopen_stage hu n
  let g := f.comp (T.π h)
  let P (a : (C.r m).E.V) := ∃ x : C.seq.Point, x.val m = a ∧ x ∈ U
  have hp (x : C.seq.Point) : P (x.val m) ↔ x ∈ U := by
    constructor
    · rintro ⟨y, he, hy⟩
      exact (hm y x he).mp hy
    · exact fun hx ↦ ⟨x, rfl, hx⟩
  have hc (a b : (C.r m).E.V) (ha : g (C.r m a) = i) (hb : g (C.r m b) = i)
      (hab : (C.r m).E.adj a b) : P a ↔ P b := by
    obtain ⟨x, y, rfl, rfl, he⟩ := C.seq.edge_lift m a b hab
    rw [hp, hp]
    exact hs x ((C.mem_sheet_iff f h _ x).mpr ha) y ((C.mem_sheet_iff f h _ y).mpr hb) he
  obtain ⟨z, hz, hz'⟩ := hn
  obtain ⟨a, b, ha, hai, hbj, hab⟩ := (C.r m).lift_across g hij P
    ⟨z.val m, (C.mem_sheet_iff f h i z).mp hz, (hp z).mpr hz'⟩ hc
  obtain ⟨x, y, rfl, rfl, he⟩ := C.seq.edge_lift m a b hab
  exact ⟨x, (C.mem_sheet_iff f h _ x).mpr hai, (hp x).mp ha, y,
    (C.mem_sheet_iff f h _ y).mpr hbj, he⟩

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_013

-- Source: TbeOp0172/Approx.lean
section _Consolidated_014

/-!
# Homeomorphisms from finite approximations

Coordinatewise compatibility up to a single edge yields a closed relation on
threads. A path of length three projects to one edge at any prescribed earlier
stage if the path starts sufficiently far up the tower. Consequently the
relation defines a function after passing to the adjacency quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172.GraphSeq

variable (S : GraphSeq)
    (ht : ∀ {x y z : S.Point}, S.Adj x y → S.Adj y z → S.Adj x z)

/-- Pointed homomorphisms at each stage, compatible up to adjacency. -/
structure Approx (x y : S.Point) where
  /-- The proposed image in each finite graph. -/
  f : ∀ n, S.Point → (S.obj n).V
  cont : ∀ n, Continuous (f n)
  pointed : ∀ n, f n x = y.val n
  hom : ∀ n a b, S.Adj a b → (S.obj n).adj (f n a) (f n b)
  compat : ∀ {i j} (h : i ≤ j) a, (S.obj i).adj (f i a) (S.π h (f j a))

include ht in
theorem project_three (n : ℕ) :
    ∃ m, ∃ h : n ≤ m, ∀ a b c d, (S.obj m).adj a b → (S.obj m).adj b c →
      (S.obj m).adj c d → (S.obj n).adj (S.π h a) (S.π h d) := by
  let X := (S.Point × S.Point) × (S.Point × S.Point)
  let E (i : ℕ) := {p : S.Point × S.Point | (S.obj i).adj (p.1.val i) (p.2.val i)}
  have hd (i : ℕ) : E (i + 1) ⊆ E i := by
    rintro ⟨a,b⟩ e
    have h' := (S.π (Nat.le_succ i)).hom (x := a.val _) (y := b.val _) e
    rw [a.property, b.property] at h'
    exact h'
  let F (i : ℕ) : Set X := Prod.fst ⁻¹' E i ∩
    ((fun p : X => (p.1.2, p.2.1)) ⁻¹' E i ∩ Prod.snd ⁻¹' E i)
  have hc (i : ℕ) : IsClosed (F i) :=
    ((S.closed_adj_stage i).preimage continuous_fst).inter
      (((S.closed_adj_stage i).preimage
        ((continuous_snd.comp continuous_fst).prodMk (continuous_fst.comp continuous_snd))).inter
        ((S.closed_adj_stage i).preimage continuous_snd))
  have hd' (i : ℕ) : F (i + 1) ⊆ F i := by
    rintro p ⟨h,k,l⟩
    exact ⟨hd i h, hd i k, hd i l⟩
  have c : Continuous (fun p : X => (p.1.1.val n, p.2.2.val n)) :=
    ((S.continuous_proj n).comp (continuous_fst.comp continuous_fst)).prodMk
      ((S.continuous_proj n).comp (continuous_snd.comp continuous_snd))
  have ho := (isOpen_discrete {e : (S.obj n).V × (S.obj n).V |
    (S.obj n).adj e.1 e.2}).preimage c
  have hi (p : X) (hp : ∀ i, p ∈ F i) : (S.obj n).adj (p.1.1.val n) (p.2.2.val n) :=
    ht (x := p.1.1) (y := p.1.2) (z := p.2.2) (fun i => (hp i).1)
      (ht (y := p.2.1) (fun i => (hp i).2.1) (fun i => (hp i).2.2)) n
  obtain ⟨m, hm, h⟩ := closed_stage F hc hd' ho hi n
  refine ⟨m, hm, fun a b c d e f g => ?_⟩
  obtain ⟨a, rfl⟩ := S.proj_onto m a
  obtain ⟨b, rfl⟩ := S.proj_onto m b
  obtain ⟨c, rfl⟩ := S.proj_onto m c
  obtain ⟨d, rfl⟩ := S.proj_onto m d
  rw [a.property, d.property]
  exact @h ((a,b),(c,d)) ⟨e,f,g⟩

include ht in
theorem adj_of_three {a d : S.Point}
    (h : ∀ m, ∃ b c, (S.obj m).adj (a.val m) b ∧ (S.obj m).adj b c ∧
      (S.obj m).adj c (d.val m)) : S.Adj a d := by
  intro n
  obtain ⟨m, hm, e⟩ := S.project_three ht n
  obtain ⟨b,c,f,g,k⟩ := h m
  have l := e _ _ _ _ f g k
  rw [a.property, d.property] at l
  exact l

namespace Approx

variable {S} {x y : S.Point} (F : S.Approx x y)

/-- Possible image threads for this approximation. -/
def Witness (a b : S.Point) : Prop := ∀ n, (S.obj n).adj (b.val n) (F.f n a)

theorem witness (a : S.Point) : ∃ b, F.Witness a b := by
  let E (n : ℕ) : Set S.Point := {b | (S.obj n).adj (b.val n) (F.f n a)}
  have he (n : ℕ) : IsClosed (E n) :=
    (isClosed_discrete {u : (S.obj n).V | (S.obj n).adj u (F.f n a)}).preimage
      (S.continuous_proj n)
  let D (n : ℕ) := ⋂ i ≤ n, E i
  have hc (n : ℕ) : IsClosed (D n) := isClosed_iInter fun i => isClosed_iInter fun _ => he i
  have hn (n : ℕ) : (D n).Nonempty := by
    obtain ⟨b,hb⟩ := S.proj_onto n (F.f n a)
    refine ⟨b, mem_iInter₂.mpr fun i hi => ?_⟩
    have e := (S.obj i).symm (F.compat hi a)
    rw [← hb, b.property] at e
    exact e
  have hd (n : ℕ) : D (n + 1) ⊆ D n := fun _ h =>
    mem_iInter₂.mpr fun i hi => mem_iInter₂.mp h i (Nat.le_succ_of_le hi)
  obtain ⟨b,hb⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    D hd hn (hc 0).isCompact hc
  exact ⟨b, fun n => mem_iInter₂.mp (mem_iInter.mp hb n) n le_rfl⟩

theorem closed_witness : IsClosed {p : S.Point × S.Point | F.Witness p.1 p.2} := by
  simp only [Witness, ofPred_forall]
  refine isClosed_iInter fun n => ?_
  have c : Continuous (fun p : S.Point × S.Point => (p.2.val n, F.f n p.1)) :=
    ((S.continuous_proj n).comp continuous_snd).prodMk ((F.cont n).comp continuous_fst)
  exact (isClosed_discrete {e : (S.obj n).V × (S.obj n).V | (S.obj n).adj e.1 e.2}).preimage c

include ht in
theorem respects {a b c d : S.Point} (h : S.Adj a b)
    (i : F.Witness a c) (j : F.Witness b d) : S.q ht c = S.q ht d :=
  (S.q_eq_iff ht).mpr (S.adj_of_three ht fun n =>
    ⟨_, _, i n, F.hom n a b h, (S.obj n).symm (j n)⟩)

/-- A witness can be chosen arbitrarily once we take the quotient. -/
def induced : S.Space ht → S.Space ht :=
  Quotient.lift (fun a => S.q ht (F.witness a).choose)
    (fun a b h => F.respects ht h (F.witness a).choose_spec (F.witness b).choose_spec)

theorem apply_witness {a b : S.Point} (h : F.Witness a b) :
    F.induced ht (S.q ht a) = S.q ht b :=
  F.respects ht (fun n => (S.obj n).refl (a.val n)) (F.witness a).choose_spec h

theorem continuous_induced : Continuous (F.induced ht) := by
  apply continuous_iff_isClosed.mpr
  intro U hu
  let f (p : S.Point × S.Point) := S.q ht p.1
  have e : F.induced ht ⁻¹' U = f '' ({p : S.Point × S.Point | F.Witness p.1 p.2} ∩
      (fun p : S.Point × S.Point => S.q ht p.2) ⁻¹' U) := by
    ext a
    constructor
    · obtain ⟨a,rfl⟩ := S.surjective_q ht a
      obtain ⟨b,hb⟩ := F.witness a
      intro ha
      exact ⟨(a,b), ⟨hb, show S.q ht b ∈ U from F.apply_witness ht hb ▸ ha⟩, rfl⟩
    · rintro ⟨⟨a,b⟩, ⟨hb,hu'⟩, rfl⟩
      change F.induced ht (S.q ht a) ∈ U
      rw [F.apply_witness ht hb]
      exact hu'
  rw [e]
  exact ((F.closed_witness.inter
    (hu.preimage ((S.continuous_q ht).comp continuous_snd))).isCompact.image
      ((S.continuous_q ht).comp continuous_fst)).isClosed

theorem left_inverse (G : S.Approx y x)
    (h : ∀ a b : S.Point, F.Witness a b → ∀ n, ∃ c, (S.obj n).adj (a.val n) c ∧
      (S.obj n).adj c (G.f n b)) : LeftInverse (G.induced ht) (F.induced ht) := by
  intro p
  obtain ⟨a,rfl⟩ := S.surjective_q ht p
  obtain ⟨b,hb⟩ := F.witness a
  obtain ⟨d,hd⟩ := G.witness b
  rw [F.apply_witness ht hb, G.apply_witness ht hd, eq_comm, S.q_eq_iff ht]
  apply S.adj_of_three ht
  intro n
  obtain ⟨c,e,k⟩ := h a b hb n
  exact ⟨_, _, e, k, (S.obj n).symm (hd n)⟩

end Approx

theorem exists_homeo {x y : S.Point} (F : S.Approx x y) (G : S.Approx y x)
    (h : ∀ a b : S.Point, (∀ n, (S.obj n).adj (b.val n) (F.f n a)) →
      ∀ n, ∃ c, (S.obj n).adj (a.val n) c ∧ (S.obj n).adj c (G.f n b))
    (k : ∀ a b : S.Point, (∀ n, (S.obj n).adj (b.val n) (G.f n a)) →
      ∀ n, ∃ c, (S.obj n).adj (a.val n) c ∧ (S.obj n).adj c (F.f n b)) :
    ∃ e : S.Space ht ≃ₜ S.Space ht, e (S.q ht x) = S.q ht y := by
  let e : S.Space ht ≃ₜ S.Space ht :=
    { toFun := F.induced ht
      invFun := G.induced ht
      left_inv := F.left_inverse ht G h
      right_inv := G.left_inverse ht F k
      continuous_toFun := F.continuous_induced ht
      continuous_invFun := G.continuous_induced ht }
  refine ⟨e, F.apply_witness ht ?_⟩
  intro n
  rw [F.pointed]
  exact (S.obj n).refl _

end TopologyByExample.OpenProblems.Solutions.TbeOp0172.GraphSeq

end
end _Consolidated_014

-- Source: TbeOp0172/Pointed.lean
section _Consolidated_015

/-!
# Pointed genericity after contracting one fiber

Contract all images of a marked adjacency class. The graphic extension property
remains true for maps specifying the image of that class.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Tower

variable {S : Tower} {x : S.seq.Point}

/-- Pick both ends of the adjacency class of x, repeating x for a singleton. -/
structure Mark (x : S.seq.Point) where
  /-- The other endpoint, equal to the first for a singleton class. -/
  other : S.seq.Point
  adj : S.seq.Adj x other
  full : ∀ z, S.seq.Adj x z → z = x ∨ z = other

theorem Generic.mark (h : S.Generic) (x : S.seq.Point) : Nonempty (Mark (S := S) x) := by
  by_cases he : ∃ y, S.seq.Adj x y ∧ x ≠ y
  · obtain ⟨y, hy, hne⟩ := he
    exact ⟨y, hy, fun z hz => (h.two hz hy).imp id (fun hh => hh.resolve_left hne.symm)⟩
  exact ⟨x, fun n => (S.obj n).refl _, fun z hz => Or.inl
    (by_contra fun hne => he ⟨z, hz, Ne.symm hne⟩)⟩

namespace Mark

variable (M : Mark (S := S) x)

/-- The tower obtained by contracting the marked edges. -/
abbrev tower := Tower.contract M.adj
/-- The marked thread after contraction. -/
abbrev center := Tower.marked M.adj
/-- Projection to a contracted stage. -/
abbrev q (n : ℕ) := Graph.collapse (M.adj n)

/-- Membership in the projection of the marked class. -/
def On (n : ℕ) (a : (S.obj n).V) : Prop :=
  a = x.val n ∨ a = M.other.val n

theorem on_iff {n : ℕ} (a : (S.obj n).V) :
    M.On n a ↔ M.q n a = M.center.val n := (Graph.collapse_eq_left (M.adj n) _).symm

theorem on_adj {n : ℕ} {a b : (S.obj n).V} (ha : M.On n a) (hb : M.On n b) :
    (S.obj n).adj a b := Graph.adj_of_collapse_eq (M.adj n)
      (((M.on_iff a).mp ha).trans ((M.on_iff b).mp hb).symm)

theorem comm {m n : ℕ} (i : m ≤ n) (a : (S.obj n).V) :
    M.tower.π i (M.q n a) = M.q m (S.π i a) := contractMap_apply M.adj i _

theorem on_map {m n : ℕ} (i : m ≤ n) {a : (S.obj n).V} (ha : M.On n a) :
    M.On m (S.π i a) := by
  rcases ha with rfl | rfl
  · exact Or.inl (x.property i)
  exact Or.inr (M.other.property i)

/-- All neighbors of marked vertices still project to the marked pair. -/
def Safe (m n : ℕ) (i : m ≤ n) : Prop :=
  ∀ a b, M.On n a → (S.obj n).adj a b → M.On m (S.π i b)

theorem safe (h : S.Generic) (n : ℕ) : ∃ m, ∃ i : n ≤ m, M.Safe n m i := by
  obtain ⟨m, i, hi⟩ := S.seq.neighbor_stage h.trans x n
  refine ⟨m, i, fun a b ha hb => ?_⟩
  have he : ∃ z : S.seq.Point, S.seq.Adj x z ∧ z.val m = a := by
    rcases ha with rfl | rfl
    · exact ⟨x, fun k => (S.obj k).refl _, rfl⟩
    exact ⟨M.other, M.adj, rfl⟩
  obtain ⟨z, hz, rfl⟩ := he
  obtain ⟨w, hw, he⟩ := hi z hz b hb
  rcases M.full _ hw with rfl | rfl
  · exact Or.inl he.symm
  exact Or.inr he.symm

/-- Apply the contraction at every coordinate of a thread. -/
def image (z : S.seq.Point) : M.tower.seq.Point :=
  ⟨fun n => M.q n (z.val n), fun {_ _} i =>
    (M.comm i _).trans (congrArg _ (z.property i))⟩

theorem image_adj {a b : S.seq.Point} (h : S.seq.Adj a b) :
    M.tower.seq.Adj (M.image a) (M.image b) := fun n => (M.q n).hom (h n)

@[simp] theorem image_self : M.image x = M.center := rfl

theorem subsingleton (h : Subsingleton (S.obj 0).V) : Subsingleton (M.tower.obj 0).V :=
  ⟨fun a b => by
    obtain ⟨u, rfl⟩ := (M.q 0).onto a
    obtain ⟨v, rfl⟩ := (M.q 0).onto b
    exact congrArg (M.q 0).f (h.elim u v)⟩

theorem pointed (hs : S.Generic) : M.tower.PointedGeneric M.center := by
  intro n B f b hb
  obtain ⟨m, i, hi⟩ := M.safe hs n
  obtain ⟨k, j, g, hg⟩ := hs m _ (S.obj m).fold
  let F := (M.q n).comp (S.π i)
  let u := g (x.val k)
  let v := g (M.other.val k)
  have hmark (a c) (ha : a = u ∨ a = v) (hac : (S.obj m).triple.adj a c) :
      F ((S.obj m).fold c) = f b := by
    have h : M.On m ((S.obj m).fold a) := by
      have h₁ (z : S.seq.Point) : (S.obj m).fold (g (z.val k)) = z.val m :=
        (congrArg (fun q : CEpi _ _ => q (z.val k)) hg).trans (z.property j)
      rcases ha with rfl | rfl
      · exact Or.inl (h₁ x)
      exact Or.inr (h₁ M.other)
    exact ((M.on_iff _).mp (hi _ _ h ((S.obj m).fold.hom hac))).trans hb.symm
  obtain ⟨D, p, q, he, hforce⟩ := CEpi.reserve F f u v b hmark
  obtain ⟨E, r, s, hgs⟩ : ∃ E : Graph, ∃ r : CEpi E (S.obj k), ∃ s : CEpi E D,
      g.comp r = p.comp s := by
    obtain ⟨E, _, r, s, hgs⟩ := CEpi.amalgamate g p
    exact ⟨E, r, s, hgs⟩
  obtain ⟨l, t, w, hw⟩ := hs k _ r
  let a := q.comp (s.comp w)
  have comm₁ (e : (S.obj l).V) : p (s (w e)) = g (S.π t e) := by
    change (p.comp s) (w e) = g (S.π t e)
    rw [← hgs]
    exact congrArg g.f (congrArg (fun d : CEpi _ _ => d e) hw)
  have hval (z : S.seq.Point) (hz : z = x ∨ z = M.other) : a (z.val l) = b := by
    apply hforce
    erw [comm₁, show S.π t (z.val l) = z.val k from z.property t]
    rcases hz with rfl | rfl
    · exact Or.inl rfl
    exact Or.inr rfl
  have hx := hval x (Or.inl rfl)
  have hy := hval M.other (Or.inr rfl)
  let d := a.desc (M.adj l) (hx.trans hy.symm)
  let hnl := i.trans (j.trans t)
  refine ⟨l, hnl, d, ?_, ?_⟩
  · apply CEpi.ext
    intro z
    obtain ⟨e, rfl⟩ := (M.q l).onto z
    have hde : d (M.q l e) = a e := CEpi.desc_apply _ _ _ _
    refine (congrArg f.f hde).trans ((Eq.trans ?_ (M.comm hnl e).symm))
    change (f.comp q) (s (w e)) = M.q n (S.π hnl e)
    erw [← he, CEpi.comp_apply, CEpi.comp_apply, comm₁]
    change F (((S.obj m).fold.comp g) (S.π t e)) = _
    erw [hg]
    unfold hnl
    erw [S.comp i (j.trans t), S.comp j t]
    rfl
  exact (CEpi.desc_apply a (M.adj l) _ _).trans hx

end Mark
end Tower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_015

-- Source: TbeOp0172/Lift.lean
section _Consolidated_016

/-!
# Pointed lifts over arbitrary graph homomorphisms

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Cover

variable {A B : Graph}

/-- Pullback along a graph homomorphism, without assuming connected fibers. -/
def liftSheets (D : Cover B) (f : A.V → B.V)
    (hf : ∀ {a b}, A.adj a b → B.adj (f a) (f b)) : Sheets A where
  V := {p : A.V × D.E.V // f p.1 = D p.2}
  finite := inferInstance
  f x := x.val.1
  adj x y := A.adj x.val.1 y.val.1 ∧ D.E.adj x.val.2 y.val.2
  refl _ := ⟨A.refl _, D.E.refl _⟩
  symm h := ⟨A.symm h.1,D.E.symm h.2⟩
  hom h := h.1
  lift := by
    rintro ⟨⟨a,u⟩, ha⟩ b hab
    change f a = D u at ha
    obtain ⟨v, ⟨hv, he⟩, _⟩ := D.lift u (f b) (ha ▸ hf hab)
    refine ⟨⟨(b,v), he.symm⟩, ⟨⟨hab,hv⟩,rfl⟩, ?_⟩
    rintro ⟨⟨c,z⟩, hc⟩ ⟨⟨_, hz⟩, (rfl : c = b)⟩
    exact Subtype.ext (Prod.ext rfl (D.lift_unique hz hv (hc.symm.trans he.symm)))

theorem exists_lift (D : Cover B) (f : A.V → B.V)
    (hf : ∀ {a b}, A.adj a b → B.adj (f a) (f b)) (a : A.V) (d : D.E.V) (e : f a = D d) :
    ∃ C : Cover A, ∃ g : Map C D f, ∃ c, C c = a ∧ g c = d := by
  let S := liftSheets D f hf
  let u : S.V := ⟨(a,d),e⟩
  let g : Map (S.component u) D f := {
    toFun x := x.val.val.2
    hom h := h.2
    comm x := x.val.property.symm }
  exact ⟨S.component u, g, ⟨u,S.base u⟩,rfl,rfl⟩

end Cover

theorem CoverTower.Cofinal.lift {T : Tower} {C : CoverTower T}
    (hc : C.Cofinal) (m n : ℕ) (f : (T.obj m).V → (T.obj n).V)
    (hf : ∀ {a b}, (T.obj m).adj a b → (T.obj n).adj (f a) (f b))
    (x : C.seq.Point) (d : (C.r n).E.V) (e : f (C.r m (x.val m)) = C.r n d) :
    ∃ l, ∃ h : m ≤ l, ∃ g : Cover.Map (C.r l) (C.r n) (f ∘ (T.π h).f), g (x.val l) = d := by
  obtain ⟨R, g, c, hc', hd⟩ := Cover.exists_lift (C.r n) f hf _ _ e
  obtain ⟨l,h,p,hp⟩ := hc m R x c hc'
  refine ⟨l,h,⟨g ∘ p, fun h => g.hom (p.hom h), ?_⟩, (congrArg g hp).trans hd⟩
  exact fun t => (g.comm (p t)).trans (congrArg f (p.comm t))

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_016

-- Source: TbeOp0172/Indecomp.lean
section _Consolidated_017

/-!
# Indecomposability of the limit of a cofinal tower of covers

A proper subcontinuum with interior misses a vertex cylinder and contains
another. The double cover that changes sheets only above the missed cylinder
induces a separation of this subcontinuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace CoverTower

variable {T : Tower} (hT : T.Generic) {C : CoverTower T} (hc : C.Cofinal)
    (ht : ∀ {x y z : C.seq.Point}, C.seq.Adj x y → C.seq.Adj y z → C.seq.Adj x z)

include hT hc

theorem nontrivial_space : Nontrivial (C.seq.Space ht) := by
  let a : (C.r 0).E.V := Classical.arbitrary _
  obtain ⟨m, _, _, _, _, u, v, h⟩ := sheet_stage hT hc a
  obtain ⟨x,hx⟩ := C.seq.proj_onto m u
  obtain ⟨y,hy⟩ := C.seq.proj_onto m v
  refine ⟨C.seq.q ht x, C.seq.q ht y, fun e => h ?_⟩
  have h' := (C.seq.q_eq_iff ht).mp e m
  change x.val m = u at hx
  change y.val m = v at hy
  rw [hx, hy] at h'
  exact h'

/-- A cylinder outside a connected subset prevents it from containing any
other cylinder in full. -/
theorem no_cylinders {B : Set (C.seq.Space ht)} (hb : IsPreconnected B)
    {n : ℕ} (a b : (C.r n).E.V)
    (ha : ∀ x : C.seq.Point, x.val n = a → C.seq.q ht x ∉ B)
    (hi : ∀ x : C.seq.Point, x.val n = b → C.seq.q ht x ∈ B) : False := by
  obtain ⟨m, h, f, hs, hf, _⟩ := sheet_stage hT hc a
  let V (z : Bool) := C.seq.q ht '' {x : C.seq.Point | f (x.val m) = z}
  have hv (z : Bool) : IsClosed (V z) :=
    C.seq.isClosedMap_q ht _ ((isClosed_discrete {v : (C.seq.obj m).V | f v = z}).preimage
      (C.seq.continuous_proj m))
  have both (z : Bool) : (B ∩ V z).Nonempty := by
    obtain ⟨v,hv,he⟩ := hf b z
    obtain ⟨x,hx⟩ := C.seq.proj_onto m v
    refine ⟨C.seq.q ht x, hi x ?_, x, ?_, rfl⟩
    · exact (x.property h).symm.trans ((congrArg (C.π h) hx).trans hv)
    · exact (congrArg f hx).trans he
  have cov : B ⊆ V false ∪ V true := by
    intro p _
    obtain ⟨x, rfl⟩ := C.seq.surjective_q ht p
    cases e : f (x.val m) with
    | false => exact Or.inl ⟨x,e,rfl⟩
    | true => exact Or.inr ⟨x,e,rfl⟩
  obtain ⟨_,hp,⟨x,hx,rfl⟩,y,hy,e⟩ := isPreconnected_closed_iff.mp hb
    _ _ (hv false) (hv true) cov (both false) (both true)
  have hxy := (C.seq.q_eq_iff ht).mp e.symm m
  have hne : C.π h (x.val m) ≠ a := fun he => ha x ((x.property h).symm.trans he) hp
  have eq : false = true := hx.symm.trans ((hs _ _ hxy hne).trans hy)
  contradiction

theorem no_interior {B U : Set (C.seq.Space ht)}
    (hb : IsClosed B) (hconn : IsPreconnected B) (hp : B ≠ univ)
    (hu : IsOpen U) (hnu : U.Nonempty) (hsub : U ⊆ B) : False := by
  obtain ⟨p,hp⟩ := nonempty_compl.mpr hp
  obtain ⟨q,hq⟩ := hnu
  obtain ⟨x,rfl⟩ := C.seq.surjective_q ht p
  obtain ⟨y,rfl⟩ := C.seq.surjective_q ht q
  obtain ⟨k, _, hk⟩ := C.seq.cylinder_inside
    (hb.isOpen_compl.preimage (C.seq.continuous_q ht)) (x := x) hp 0
  obtain ⟨n, hkn, hn⟩ := C.seq.cylinder_inside
    (hu.preimage (C.seq.continuous_q ht)) (x := y) hq k
  refine no_cylinders hT hc ht hconn (x.val n) (y.val n) ?_ ?_
  · intro z hz
    exact hk z ((x.property hkn).symm.trans
      ((congrArg (C.seq.π hkn) hz.symm).trans (z.property hkn)))
  · exact fun z hz => hsub (hn z hz.symm)

/-- The adjacency quotient of a pointed-cofinal cover sequence over a generic
base is an indecomposable continuum. -/
theorem indecomp : IsIndecomposableContinuum (C.seq.Space ht) := by
  refine ⟨⟨nontrivial_space hT hc ht, inferInstance, inferInstance, inferInstance⟩, ?_⟩
  rintro ⟨_, A, B, ha, _, hpa, hb, hconn, hpb, he⟩
  refine no_interior hT hc ht hb.isClosed hconn.isPreconnected hpb
    ha.isClosed.isOpen_compl (nonempty_compl.mpr hpa) ?_
  intro x hx
  exact (show x ∈ A ∪ B by rw [he]; exact mem_univ x).resolve_left hx

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_017

-- Source: TbeOp0172/Generic.lean
section _Consolidated_018

/-!
# A generic tower of finite connected graphs

At step k the next graph dominates every connected epimorphism to the current
graph from a graph of bounded size. Amalgamation lets us meet all requirements
of size at most k over any earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Tower

private theorem common (A : Graph) (k : ℕ) :
    ∃ D : Graph, ∃ p : CEpi D A,
      ∀ B : Graph, Nat.card B.V ≤ k → ∀ f : CEpi B A, ∃ g : CEpi D B, f.comp g = p := by
  classical
  let := Fintype.ofFinite (A.Table k)
  suffices ∀ s : Finset (A.Table k), ∃ D : Graph, ∃ p : CEpi D A,
      ∀ (B : Graph) (h : Nat.card B.V ≤ k) (f : CEpi B A), Graph.table f.f h ∈ s →
        ∃ g : CEpi D B, f.comp g = p by
    obtain ⟨D, p, hp⟩ := this Finset.univ
    exact ⟨D,p,fun B h f => hp B h f (Finset.mem_univ _)⟩
  intro s
  induction s using Finset.induction_on with
  | empty => exact ⟨A, CEpi.id _, fun _ _ _ h => False.elim (Finset.notMem_empty _ h)⟩
  | @insert t s _ ih =>
    obtain ⟨C,p,hp⟩ := ih
    by_cases h : ∃ (B : Graph) (hb : Nat.card B.V ≤ k) (f : CEpi B A), Graph.table f.f hb = t
    · obtain ⟨B,hb,f,rfl⟩ := h
      obtain ⟨D,_,u,v,e⟩ := p.amalgamate f
      refine ⟨D, p.comp u, ?_⟩
      intro E he g hg
      rcases Finset.mem_insert.mp hg with ht | hs
      · obtain ⟨i,hi,hi'⟩ := Graph.table_iso ht.symm
        refine ⟨(Graph.relabel i hi).comp v, ?_⟩
        rw [e, ← CEpi.comp_assoc]
        exact congrArg (fun a : CEpi B A => a.comp v) (CEpi.ext hi')
      · obtain ⟨r,hr⟩ := hp E he g hs
        exact ⟨r.comp u,by rw [← CEpi.comp_assoc,hr]⟩
    · exact ⟨C,p, fun B hb f e => hp B hb f ((Finset.mem_insert.mp e).resolve_left
        (fun he => h ⟨B,hb,f,he⟩))⟩

variable (A : ℕ → Graph) (p : ∀ n, CEpi (A (n + 1)) (A n))

/-- Iterated projection between two stages. -/
def between {m n : ℕ} (h : m ≤ n) : CEpi (A n) (A m) :=
  Nat.leRec (motive := fun j _ => CEpi (A j) (A m)) (CEpi.id _)
    (fun {k} _ r => r.comp (p k)) h

theorem between_step {m n : ℕ} (h : m ≤ n) :
    between A p (Nat.le_succ_of_le h) = (between A p h).comp (p n) :=
  Nat.leRec_succ _ _ h

/-- The tower with prescribed immediate bonding maps. -/
def ofSeq : Tower where
  obj := A
  π h := between A p h
  self _ := Nat.leRec_self ..
  comp := by
    intro i j k hij hjk
    induction k, hjk using Nat.le_induction with
    | base => rw [show between A p (le_refl j) = CEpi.id _ from Nat.leRec_self .., CEpi.comp_id]
    | succ k h ih =>
      rw [between_step _ _ (hij.trans h), between_step _ _ h, ih, CEpi.comp_assoc]

/-- A graph on one vertex. -/
def first : Graph where
  V := Unit
  finite := inferInstance
  nonempty := inferInstance
  adj _ _ := True
  refl _ := trivial
  symm _ := trivial
  conn _ _ _ _ := by simp only

theorem exists_generic : ∃ T : Tower, T.Generic ∧ Subsingleton (T.obj 0).V := by
  choose G p h using common
  let A : ℕ → Graph := Nat.rec first fun n U => G U (Nat.card U.V * n)
  let q (n : ℕ) : CEpi (A (n + 1)) (A n) := p (A n) (Nat.card (A n).V * n)
  let S := ofSeq A q
  refine ⟨S, ?_, inferInstanceAs (Subsingleton Unit)⟩
  intro n B f
  let m := max n (Nat.card B.V)
  let e : n ≤ m := le_max_left _ _
  obtain ⟨D,hD,u,v,he⟩ := (S.π e).amalgamate f
  obtain ⟨g,hg⟩ := h (A m) (Nat.card (A m).V * m) D
    (hD.trans (Nat.mul_le_mul_left _ (le_max_right _ _))) u
  refine ⟨m + 1,Nat.le_succ_of_le e,v.comp g,?_⟩
  erw [← CEpi.comp_assoc,← he,CEpi.comp_assoc,hg]
  exact (between_step A q e).symm

end Tower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_018

-- Source: TbeOp0172/Listings.lean
section _Consolidated_019

/-!
# Simultaneous pointed domination of a finite family of covers

A tuple listing every point of a fiber moves coordinate by coordinate. Repeated
entries are harmless. This gives all prescribed values by choosing a coordinate
of the lifted tuple, without passing to a deck transformation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Cover

variable {A : Graph}

/-- The available coordinates hit every possible value over every vertex. -/
def Rich (C D : Cover A) :=
  ∀ (x : C.E.V) (y : D.E.V), C x = D y → ∃ g : Map C D id, g x = y

/-- Tuples that enumerate a fiber. -/
abbrev Listing (D : Cover A) := {p : A.V × (D.E.V → D.E.V) //
    (∀ i, D (p.2 i) = p.1) ∧ ∀ y, D y = p.1 → ∃ i, p.2 i = y}

/-- The covering of lists, with repetitions allowed. -/
def lists (D : Cover A) : Sheets A where
  V := Listing D
  finite := inferInstance
  f p := p.val.1
  adj p q := ∀ i, D.E.adj (p.val.2 i) (q.val.2 i)
  refl _ _ := D.E.refl _
  symm h i := D.E.symm (h i)
  hom := by
    intro p q h
    let i : D.E.V := Classical.arbitrary _
    exact (p.property.1 i) ▸ (q.property.1 i) ▸ D.hom (h i)
  lift := by
    intro p b h
    choose t ht using fun i => (D.lift (p.val.2 i) b
      (by rw [p.property.1 i]; exact h)).exists
    have hits (y : D.E.V) (hy : D y = b) : ∃ i, t i = y := by
      obtain ⟨z,⟨hz,he⟩,_⟩ := D.lift y p.val.1 (hy.symm ▸ A.symm h)
      obtain ⟨i,hi⟩ := p.property.2 z he
      exact ⟨i,D.lift_unique (ht i).1 (hi.symm ▸ D.E.symm hz) ((ht i).2.trans hy.symm)⟩
    refine ⟨⟨(b,t),fun i => (ht i).2,hits⟩,⟨fun i => (ht i).1,rfl⟩, ?_⟩
    rintro q ⟨hq,hb⟩
    exact Subtype.ext (Prod.ext hb (funext fun i => D.lift_unique (hq i) (ht i).1
      (((q.property.1 i).trans hb).trans (ht i).2.symm)))

theorem rich_single (D : Cover A) : ∃ C : Cover A, C.Rich D := by
  classical
  let z : D.E.V := Classical.arbitrary _
  let t (y : D.E.V) := if D y = D z then y else z
  have ht (y : D.E.V) : D (t y) = D z := by unfold t; split <;> first | assumption | rfl
  let u : D.lists.V := ⟨(D z,t),ht,fun y h => ⟨y,ite_eq_left h⟩⟩
  let C := D.lists.component u
  refine ⟨C,?_⟩
  intro x y he
  obtain ⟨i,hi⟩ := x.val.property.2 y he.symm
  exact ⟨⟨fun v => v.val.val.2 i, fun h => h i, fun v => v.val.property.1 i⟩,hi⟩

/-- The fiber product of two covers, before selecting a component. -/
def product (C D : Cover A) : Sheets A where
  V := {p : C.E.V × D.E.V // C p.1 = D p.2}
  finite := inferInstance
  f p := C p.val.1
  adj p q := C.E.adj p.val.1 q.val.1 ∧ D.E.adj p.val.2 q.val.2
  refl _ := ⟨C.E.refl _,D.E.refl _⟩
  symm h := ⟨C.E.symm h.1,D.E.symm h.2⟩
  hom h := C.hom h.1
  lift := by
    intro p b h
    obtain ⟨x,⟨hx,ex⟩,_⟩ := C.lift p.val.1 b h
    obtain ⟨y,⟨hy,ey⟩,_⟩ := D.lift p.val.2 b (p.property ▸ h)
    refine ⟨⟨(x,y),ex.trans ey.symm⟩,⟨⟨hx,hy⟩,ex⟩, ?_⟩
    rintro q ⟨⟨hu,hv⟩,he⟩
    exact Subtype.ext (Prod.ext (C.lift_unique hu hx (he.trans ex.symm))
      (D.lift_unique hv hy (q.property.symm.trans (he.trans ey.symm))))

theorem dominate (C D : Cover A) :
    ∃ E : Cover A, Nonempty (Map E C id) ∧ Nonempty (Map E D id) := by
  let c : C.E.V := Classical.arbitrary _
  obtain ⟨d,hd⟩ := D.onto (C c)
  let u : (C.product D).V := ⟨(c,d),hd.symm⟩
  exact ⟨(C.product D).component u,
    ⟨⟨fun x => x.val.val.1,fun h => h.1,fun _ => rfl⟩⟩,
    ⟨⟨fun x => x.val.val.2,fun h => h.2,fun x => x.val.property.symm⟩⟩⟩

theorem Rich.pre {C D E : Cover A} (h : C.Rich D) (f : Map E C id) : E.Rich D := by
  intro x y e
  obtain ⟨g,hg⟩ := h (f x) y ((f.comm x).trans e)
  exact ⟨⟨g ∘ f,fun i => g.hom (f.hom i), fun t => (g.comm (f t)).trans (f.comm t)⟩,hg⟩

theorem rich (A : Graph) (k : ℕ) :
    ∃ C : Cover A, ∀ D : Cover A, Nat.card D.E.V ≤ k → C.Rich D := by
  classical
  let _ := Fintype.ofFinite (A.Table k)
  suffices ∀ s : Finset (A.Table k), ∃ C : Cover A, ∀ (D : Cover A) (h : Nat.card D.E.V ≤ k),
      Graph.table (B := D.E) D.f h ∈ s → C.Rich D by
    obtain ⟨C,h⟩ := this Finset.univ
    exact ⟨C,fun D hd => h D hd (Finset.mem_univ _)⟩
  intro s
  induction s using Finset.induction_on with
  | empty => exact ⟨trivial A, fun _ _ e => False.elim (Finset.notMem_empty _ e)⟩
  | @insert t s _ ih =>
    obtain ⟨C,hc⟩ := ih
    by_cases h : ∃ (D : Cover A) (hd : Nat.card D.E.V ≤ k), Graph.table (B := D.E) D.f hd = t
    · obtain ⟨D,hd,rfl⟩ := h
      obtain ⟨E,he⟩ := rich_single D
      obtain ⟨U,⟨p⟩,⟨q⟩⟩ := dominate C E
      refine ⟨U,?_⟩
      intro F hf hF
      rcases Finset.mem_insert.mp hF with ht | hs
      · obtain ⟨i,hi,hi'⟩ := Graph.table_iso ht.symm
        intro u y e
        obtain ⟨v,rfl⟩ := i.surjective y
        obtain ⟨g,hg⟩ := he.pre q u v (e.trans (hi' v))
        exact ⟨⟨i ∘ g,fun h => (hi _ _).mp (g.hom h),
          fun x => (hi' (g x)).trans (g.comm x)⟩,congrArg i hg⟩
      · exact (hc F hf hs).pre p
    · exact ⟨C,fun D hd he => hc D hd ((Finset.mem_insert.mp he).resolve_left
        (fun e => h ⟨D,hd,e⟩))⟩

end Cover

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_019

-- Source: TbeOp0172/Potentials.lean
section _Consolidated_020

/-!
# Circle maps from oriented edges of a finite test graph

For a fixed vertex the intersections of its image with all other vertex images
are disjoint compact sets. We can therefore prescribe an angle of one full turn
on the intersections with selected neighbors and zero on the rest. The angles
give a continuous function on the thread space, whose exponential descends to
the adjacency quotient. The resulting jumps across edges can be chosen
independently in the two orientations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Real

namespace CoverTower

variable {T : Tower} (C : CoverTower T) {B : Graph} {n : ℕ} (f : CEpi (T.obj n) B)
  {X : Type} (q : C.seq.Point → X)

/-- The test vertex belonging to a given thread. -/
def label (x : C.seq.Point) : B.V := f (C.r n (x.val n))

theorem sheet_two (hT : T.Generic) (he : ∀ x y, q x = q y ↔ C.seq.Adj x y)
    {i j k : B.V} {p : X} (hi : p ∈ q '' C.sheet f i) (hj : p ∈ q '' C.sheet f j)
    (hk : p ∈ q '' C.sheet f k) : j = i ∨ k = i ∨ j = k := by
  obtain ⟨x, hx, rfl⟩ := hi
  obtain ⟨y, hy, hyx⟩ := hj
  obtain ⟨z, hz, hzx⟩ := hk
  have a : T.seq.Adj (C.proj x) (C.proj y) :=
    fun n ↦ (C.r n).hom (((he x y).mp hyx.symm) n)
  have b : T.seq.Adj (C.proj x) (C.proj z) :=
    fun n ↦ (C.r n).hom (((he x z).mp hzx.symm) n)
  let L (w : T.seq.Point) := f (w.val n)
  change L (C.proj x) = i at hx
  change L (C.proj y) = j at hy
  change L (C.proj z) = k at hz
  rw [← hx, ← hy, ← hz]
  exact (hT.two a b).imp (congrArg L) (Or.imp (congrArg L) (congrArg L))

variable [TopologicalSpace X] [T2Space X] [NormalSpace X]

open Classical in
/-- Real angles in one vertex image with prescribed values on all overlaps. -/
theorem local_angles (hT : T.Generic) (hq : Continuous q)
    (he : ∀ x y, q x = q y ↔ C.seq.Adj x y) (R : B.V → B.V → Prop) (i : B.V) :
    ∃ g : C(X, ℝ), ∀ j, j ≠ i → ∀ p ∈ q '' C.sheet f i, p ∈ q '' C.sheet f j →
      g p = if R i j then 2 * π else 0 := by
  let P (j : B.V) := q '' C.sheet f j
  have hc (j : B.V) : IsClosed (P j) :=
    ((C.sheet_clopen f j).isClosed.isCompact.image hq).isClosed
  let K (a : Prop) := ⋃ j : {j // j ≠ i ∧ (R i j ↔ a)}, P i ∩ P j.val
  have hk (a : Prop) : IsClosed (K a) :=
    isClosed_iUnion_of_finite (fun _ ↦ (hc i).inter (hc _))
  have hd : Disjoint (K False) (K True) := by
    apply disjoint_left.mpr
    intro p hp hp'
    obtain ⟨⟨j, hji, hj⟩, hi, hj'⟩ := mem_iUnion.mp hp
    obtain ⟨⟨k, hki, hk'⟩, -, hkp⟩ := mem_iUnion.mp hp'
    rcases C.sheet_two f q hT he hi hj' hkp with h | h | h
    · exact hji h
    · exact hki h
    · change j = k at h
      exact hj.mp (h.symm ▸ hk'.mpr trivial)
  obtain ⟨g, hg, hg', -⟩ := exists_continuous_zero_one_of_isClosed (hk False) (hk True) hd
  refine ⟨⟨fun p ↦ g p * (2 * π), g.continuous.mul continuous_const⟩, ?_⟩
  intro j hji p hi hj
  change g p * _ = _
  by_cases hr : R i j
  · have h : g p = 1 := hg' (mem_iUnion.mpr ⟨⟨j, hji, iff_true_intro hr⟩, hi, hj⟩)
    simp only [h, one_mul, hr, ↓reduceIte]
  · have h : g p = 0 := hg (mem_iUnion.mpr ⟨⟨j, hji, iff_false_intro hr⟩, hi, hj⟩)
    simp only [h, zero_mul, hr, ↓reduceIte]

open Classical in
/-- The exponential descends, although the assigned angles can jump by a full turn. -/
theorem edge_angles (hT : T.Generic) (hq : IsQuotientMap q)
    (he : ∀ x y, q x = q y ↔ C.seq.Adj x y) (R : B.V → B.V → Prop) :
    ∃ (u : C.seq.Point → ℝ) (g : X → Circle), Continuous u ∧ Continuous g ∧
      (∀ x, g (q x) = Circle.exp (u x)) ∧
      (∀ x y, C.seq.Adj x y → C.label f x = C.label f y → u x = u y) ∧
      ∀ x y, C.seq.Adj x y → C.label f x ≠ C.label f y →
        u x = if R (C.label f x) (C.label f y) then 2 * π else 0 := by
  choose a ha using C.local_angles f q hT hq.continuous he R
  let u (x : C.seq.Point) := a (C.label f x) (q x)
  have hu : Continuous u := by
    apply continuous_iff_continuousAt.mpr
    intro x
    apply ((a (C.label f x)).continuous.comp hq.continuous).continuousAt.congr_of_eventuallyEq
    filter_upwards [(C.sheet_clopen f (C.label f x)).isOpen.mem_nhds (show x ∈ _ from rfl)]
      with y hy
    change C.label f y = C.label f x at hy
    simp only [hy, comp_apply, u]
  have hsame (x y : C.seq.Point) (h : C.seq.Adj x y) (hl : C.label f x = C.label f y) :
      u x = u y := by simp only [hl, (he x y).mpr h, u]
  have hdiff (x y : C.seq.Point) (h : C.seq.Adj x y) (hl : C.label f x ≠ C.label f y) :
      u x = if R (C.label f x) (C.label f y) then 2 * π else 0 :=
    ha _ _ hl.symm _ ⟨x, rfl, rfl⟩ ⟨y, rfl, ((he x y).mpr h).symm⟩
  have hexp (x y : C.seq.Point) (h : q x = q y) : Circle.exp (u x) = Circle.exp (u y) := by
    by_cases hl : C.label f x = C.label f y
    · rw [hsame x y ((he x y).mp h) hl]
    rw [hdiff x y ((he x y).mp h) hl, hdiff y x ((he y x).mp h.symm) (Ne.symm hl)]
    split_ifs <;> simp
  obtain ⟨s, hs⟩ := hq.surjective.hasRightInverse
  let g (p : X) := Circle.exp (u (s p))
  have hg (x : C.seq.Point) : g (q x) = Circle.exp (u x) := hexp _ _ (hs (q x))
  refine ⟨u, g, hu, hq.continuous_iff.mpr ?_, hg, hsame, hdiff⟩
  rw [show g ∘ q = Circle.exp ∘ u from funext hg]
  exact Circle.exp.continuous.comp hu

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_020

-- Source: TbeOp0172/Compare.lean
section _Consolidated_021

/-!
# Comparison of lifts over a single edge

Two continuous graph maps from the vertex limit to a finite covering graph may
have slightly different projections. If every disagreement is confined to the same
edge as all of its neighbors, agreement at one point implies adjacency everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace GraphSeq

theorem invariant (S : GraphSeq) {P : S.Point → Prop} (hc : IsClopen {x | P x})
    (he : ∀ x y, S.Adj x y → (P x ↔ P y)) (x y : S.Point) : P x ↔ P y := by
  obtain ⟨n, _, hn⟩ := S.clopen_stage hc 0
  let v := fun a => (S.proj_onto n a).choose
  have hv (a) : (v a).val n = a := (S.proj_onto n a).choose_spec
  have hh (a : S.Point) : P a ↔ P (v (a.val n)) := hn _ _ (hv _).symm
  refine (hh x).trans (Iff.trans ?_ (hh y).symm)
  apply (S.obj n).conn (fun a => P (v a))
  intro a b hab
  obtain ⟨p, q, rfl, rfl, hpq⟩ := S.edge_lift _ _ _ hab
  exact (hh p).symm.trans ((he p q hpq).trans (hh q))

end GraphSeq

namespace Cover

variable {A : Graph} (D : Cover A)

theorem short {a b c : D.E.V} (ha : D.E.adj a b) (hb : D.E.adj b c)
    (h : D a = D b ∨ D c = D b ∨ D a = D c) : D.E.adj a c := by
  rcases h with h | h | h
  · rwa [D.lift_unique (D.E.symm ha) (D.E.refl b) h]
  · rwa [D.lift_unique hb (D.E.refl b) h]
  rw [D.lift_unique (D.E.symm ha) hb h]
  exact D.E.refl _

theorem pair_short {P : A.V → Prop}
    (hP : ∀ a b c, P a → P b → P c → a = b ∨ c = b ∨ a = c)
    {a b c : D.E.V} (ha : D.E.adj a b) (hb : D.E.adj b c)
    (h₁ : P (D a)) (h₂ : P (D b)) (h₃ : P (D c)) : D.E.adj a c :=
  D.short ha hb (hP _ _ _ h₁ h₂ h₃)

theorem compare {S : GraphSeq} {P : A.V → Prop}
    (hP : ∀ a b c, P a → P b → P c → a = b ∨ c = b ∨ a = c)
    (f g : S.Point → D.E.V) (hf : Continuous f) (hg : Continuous g)
    (h₁ : ∀ a b, S.Adj a b → D.E.adj (f a) (f b))
    (h₂ : ∀ a b, S.Adj a b → D.E.adj (g a) (g b))
    (hd : ∀ a b, S.Adj a b → D (f a) ≠ D (g a) → P (D (f b)) ∧ P (D (g b)))
    (x : S.Point) (hx : f x = g x) : ∀ y, D.E.adj (f y) (g y) := by
  let Q := fun a => D.E.adj (f a) (g a)
  have hc : IsClopen {a | Q a} :=
    (isClopen_discrete {p : D.E.V × D.E.V | D.E.adj p.1 p.2}).preimage (hf.prodMk hg)
  have symm {a b} (h : S.Adj a b) : S.Adj b a := fun n => (S.obj n).symm (h n)
  have step (a b) (hab : S.Adj a b) (ha : Q a) : Q b := by
    have within (hu : P (D (f a)) ∧ P (D (g a))) (hv : P (D (f b)) ∧ P (D (g b))) :
        Q b := D.pair_short hP (D.pair_short hP (D.E.symm (h₁ _ _ hab)) ha hv.1 hu.1 hu.2)
          (h₂ _ _ hab) hv.1 hu.2 hv.2
    by_cases ha' : D (f a) = D (g a)
    · by_cases hb' : D (f b) = D (g b)
      · have e := D.lift_unique (D.E.refl _) ha ha'
        have eb := D.lift_unique (h₁ _ _ hab) (e.symm ▸ h₂ _ _ hab) hb'
        exact (eb ▸ D.E.refl _ : D.E.adj (f b) (g b))
      exact within (hd b a (symm hab) hb') (hd b b (fun n => (S.obj n).refl _) hb')
    exact within (hd a a (fun n => (S.obj n).refl _) ha') (hd a b hab ha')
  exact fun y => (S.invariant hc (fun a b hab =>
    ⟨step a b hab, step b a (symm hab)⟩) x y).mp (hx ▸ D.E.refl _ : D.E.adj (f x) (g x))

end Cover

namespace CoverTower

variable {T : Tower} (C : CoverTower T)

theorem proj_adj {a b : C.seq.Point} (h : C.seq.Adj a b) :
    T.seq.Adj (C.proj a) (C.proj b) := fun n => (C.r n).hom (h n)

theorem adj_trans (h : T.Generic) {x y z : C.seq.Point} (hxy : C.seq.Adj x y)
    (hyz : C.seq.Adj y z) : C.seq.Adj x z := by
  rcases h.two (x := C.proj y) (y := C.proj x) (z := C.proj z)
    (C.proj_adj (fun n => (C.seq.obj n).symm (hxy n))) (C.proj_adj hyz) with he | he | he
  · exact fun n => (C.r n).short (hxy n) (hyz n) (Or.inl (congrArg (fun t => t.val n) he))
  · exact fun n => (C.r n).short (hxy n) (hyz n) (Or.inr (Or.inl (congrArg (fun t => t.val n) he)))
  exact fun n => (C.r n).short (hxy n) (hyz n) (Or.inr (Or.inr (congrArg (fun t => t.val n) he)))

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_021

-- Source: TbeOp0172/Cofinal.lean
section _Consolidated_022

/-!
# Construction of a pointed cofinal tower of covers

At each stage, dominate the pullback of the preceding cover together with every
cover of bounded size. The bound eventually exceeds the size of any given cover
pulled back from a fixed earlier level.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace CoverTower

variable {T : Tower} (A : ∀ n, Cover (T.obj n))
  (p : ∀ n, Cover.Map (A (n + 1)) (A n) (T.π (Nat.le_succ n)).f)

/-- Bonding maps between arbitrary levels of the sequence of covers. -/
def between {m n : ℕ} (h : m ≤ n) : GraphEpi (A n).E (A m).E :=
  Nat.leRec (motive := fun j _ => GraphEpi (A j).E (A m).E) (GraphEpi.id _)
    (fun {k} _ r => r.comp (Cover.Map.epi (T.π (Nat.le_succ k)) (p k))) h

theorem between_step {m n : ℕ} (h : m ≤ n) :
    between A p (Nat.le_succ_of_le h) =
      (between A p h).comp (Cover.Map.epi (T.π (Nat.le_succ n)) (p n)) :=
  Nat.leRec_succ _ _ h

/-- Assemble compatible covers from the immediate bonding maps. -/
def ofSeq : CoverTower T where
  r := A
  π h := between A p h
  self _ := Nat.leRec_self ..
  comp := by
    intro i j k hij hjk
    induction k, hjk using Nat.le_induction with
    | base =>
      rw [show between A p (le_refl j) = GraphEpi.id _ from Nat.leRec_self .., GraphEpi.comp_id]
    | succ k h ih =>
      rw [between_step _ _ (hij.trans h), between_step _ _ h, ih, GraphEpi.comp_assoc]
  comm := by
    intro i j hij
    induction j, hij using Nat.le_induction with
    | base =>
      intro x
      rw [show between A p (le_refl i) = GraphEpi.id _ from Nat.leRec_self .., T.self]
      rfl
    | succ k h ih =>
      intro x
      rw [between_step _ _ h, T.comp h (Nat.le_succ k), GraphEpi.comp_apply, ih]
      exact congrArg (T.π h) ((p k).comm x)

private theorem next (T : Tower) (n : ℕ) (C : Cover (T.obj n)) :
    ∃ E : Cover (T.obj (n + 1)),
      Nonempty (Cover.Map E C (T.π (Nat.le_succ n)).f) ∧
      ∀ D : Cover (T.obj (n + 1)), Nat.card D.E.V ≤ Nat.card (T.obj (n + 1)).V * n →
        E.Rich D := by
  let f := T.π (Nat.le_succ n)
  obtain ⟨U,hu⟩ := Cover.rich (T.obj (n + 1)) (Nat.card (T.obj (n + 1)).V * n)
  obtain ⟨E,⟨g⟩,⟨q⟩⟩ := (C.pullback f).dominate U
  exact ⟨E,⟨⟨C.pullMap f ∘ g,fun h => (C.pullMap f).hom (g.hom h),
    fun x => ((C.pullMap f).comm (g x)).trans (congrArg f (g.comm x))⟩⟩,
    fun D h => (hu D h).pre q⟩

theorem exists_cofinal (T : Tower) : ∃ C : CoverTower T, C.Cofinal := by
  choose G p r using next T
  let A : ∀ n, Cover (T.obj n) := Nat.rec (Cover.trivial (T.obj 0)) G
  let C := ofSeq A (fun n => (p n (A n)).some)
  refine ⟨C,?_⟩
  intro n D x d e
  let l := max n (Nat.card D.E.V)
  let h : n ≤ l + 1 := Nat.le_succ_of_le (le_max_left _ _)
  let f := T.π h
  let b := C.r (l + 1) (x.val (l + 1))
  have hb : f b = D d :=
    (C.comm h _).symm.trans ((congrArg (C.r n) (x.property h)).trans e.symm)
  let y : (D.pullback f).E.V := ⟨(b,d),hb⟩
  have rich : (C.r (l + 1)).Rich (D.pullback f) :=
    r l (A l) (D.pullback f) ((D.card_pullback_le f).trans
      (Nat.mul_le_mul_left _ (le_max_right _ _)))
  obtain ⟨g,hg⟩ := rich (x.val (l + 1)) y rfl
  exact ⟨_,h,⟨D.pullMap f ∘ g,fun i => (D.pullMap f).hom (g.hom i),
    fun z => ((D.pullMap f).comm (g z)).trans (congrArg f (g.comm z))⟩,
    congrArg (D.pullMap f) hg⟩

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_022

-- Source: TbeOp0172/Independent.lean
section _Consolidated_023

/-!
# Two independent circle maps on the adjacency quotient

Select all the forward edges of one cycle at a time. If an integral combination
of the resulting circle maps admitted a real angle, it would differ from the
corresponding combination of the assigned local angles by a locally constant
multiple of a full turn. On a selected cycle that error changes by the same
amount on each forward step. Its maximum level is clopen and saturated within
each vertex cylinder, so a forward step is possible there. The change is thus
nonpositive. Applying the same argument to the negative error makes it zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Real

namespace Test

/-- The forward edges on the given cycle. -/
def forward (b : Bool) (i j : graph.V) : Prop :=
  ∃ k : Fin 8, i = node b k ∧ j = node b (k + 1)

theorem forward_iff (b c : Bool) (i : Fin 8) :
    forward b (node c i) (node c (i + 1)) ↔ b = c := by
  constructor
  · rintro ⟨k, h, -⟩
    exact (congrArg Prod.fst (Option.some.inj h)).symm
  · rintro rfl
    exact ⟨i, rfl, rfl⟩

theorem not_backward (b c : Bool) (i : Fin 8) :
    ¬forward b (node c (i + 1)) (node c i) := by
  rintro ⟨k, h, h'⟩
  have h₁ : i + 1 = k := congrArg Prod.snd (Option.some.inj h)
  have h₂ : i = k + 1 := congrArg Prod.snd (Option.some.inj h')
  exact (show ∀ i : Fin 8, i ≠ (i + 1) + 1 from by decide) i (by rwa [h₁])

theorem node_ne_next (c : Bool) (i : Fin 8) : node c i ≠ node c (i + 1) :=
  fun h ↦ (show ∀ i : Fin 8, i ≠ i + 1 from by decide) i (congrArg Prod.snd (Option.some.inj h))

end Test

/-- A continuous function taking values in the kernel of the circle exponential
has clopen fibers. -/
theorem angle_clopen {W : Type} [TopologicalSpace W] {v : W → ℝ}
    (hv : Continuous v) (he : ∀ x, Circle.exp (v x) = 1) (r : ℝ) :
    IsClopen {x | v x = r} := by
  refine ⟨isClosed_eq hv continuous_const, isOpen_iff_mem_nhds.mpr ?_⟩
  intro x hx
  change v x = r at hx
  subst r
  let a := v x - π
  let b := v x + π
  have h : v x ∈ Ioo a b := ⟨sub_lt_self _ pi_pos, lt_add_of_pos_right _ pi_pos⟩
  have hi := Circle.exp_injOn_Ico (a := a) (b := b) (by dsimp only [b, a]; linarith)
  filter_upwards [(isOpen_Ioo.preimage hv).mem_nhds h] with y hy
  exact hi (Ioo_subset_Ico_self hy) (Ioo_subset_Ico_self h) ((he y).trans (he x).symm)

namespace CoverTower

variable {T : Tower} (C : CoverTower T) {n : ℕ} (f : CEpi (T.obj n) Test.graph)

/-- On every edge directed forwards around a cycle the difference has fixed value. -/
def Increment (c : Bool) (v : C.seq.Point → ℝ) (d : ℝ) : Prop :=
  ∀ i : Fin 8, ∀ x ∈ C.sheet f (Test.node c i), ∀ y ∈ C.sheet f (Test.node c (i + 1)),
    C.seq.Adj x y → v y - v x = d

theorem increment_nonpos {c : Bool} {v : C.seq.Point → ℝ} {d : ℝ} (hv : Continuous v)
    (he : ∀ x, Circle.exp (v x) = 1)
    (hs : ∀ x y, C.seq.Adj x y → C.label f x = C.label f y → v x = v y)
    (hd : C.Increment f c v d) : d ≤ 0 := by
  let U := fun i ↦ C.sheet f (Test.node c i)
  have hc : IsClosed (⋃ i, U i) :=
    isClosed_iUnion_of_finite fun _ ↦ (C.sheet_clopen f _).isClosed
  have hn : (⋃ i, U i).Nonempty :=
    (C.sheet_nonempty f (Test.node c 0)).mono (subset_iUnion U 0)
  obtain ⟨w, hw, hm⟩ := hc.isCompact.exists_isMaxOn hn hv.continuousOn
  obtain ⟨i, hi⟩ := mem_iUnion.mp hw
  have ha : Test.graph.adj (Test.node c i) (Test.node c (i + 1)) :=
    ⟨rfl, Or.inr (Or.inl rfl)⟩
  have hstable (x : C.seq.Point) (hx : x ∈ U i) (y : C.seq.Point) (hy : y ∈ U i)
      (hxy : C.seq.Adj x y) : v x = v w ↔ v y = v w := by
    change C.label f x = Test.node c i at hx
    change C.label f y = Test.node c i at hy
    rw [hs x y hxy (hx.trans hy.symm)]
  obtain ⟨x, hx, hxw, y, hy, hxy⟩ := C.sheet_hit f ha (angle_clopen hv he (v w))
    ⟨w, hi, rfl⟩ hstable
  change v x = v w at hxw
  rw [← hd i x hx y hy hxy, hxw, sub_nonpos]
  exact hm (mem_iUnion.mpr ⟨i + 1, hy⟩)

theorem increment_zero {c : Bool} {v : C.seq.Point → ℝ} {d : ℝ} (hv : Continuous v)
    (he : ∀ x, Circle.exp (v x) = 1)
    (hs : ∀ x y, C.seq.Adj x y → C.label f x = C.label f y → v x = v y)
    (hd : C.Increment f c v d) : d = 0 := by
  refine le_antisymm (C.increment_nonpos f hv he hs hd) ?_
  apply neg_nonpos.mp
  refine C.increment_nonpos f (c := c) (v := fun x ↦ -v x) hv.neg
    (fun x ↦ by simp [Circle.exp_neg, he x]) (fun x y h k ↦ congrArg Neg.neg (hs x y h k)) ?_
  intro i x hx y hy h
  rw [← hd i x hx y hy h]
  ring

variable {X : Type} [TopologicalSpace X] [T2Space X] [NormalSpace X]
  (hT : T.Generic) (q : C.seq.Point → X) (hq : IsQuotientMap q)
  (he : ∀ x y, q x = q y ↔ C.seq.Adj x y)

include hT hq he in
/-- A circle map recording a full turn on every forward edge of one cycle. -/
theorem cycle_map (b : Bool) :
    ∃ (u : C.seq.Point → ℝ) (g : X → Circle), Continuous u ∧ Continuous g ∧
      (∀ x, g (q x) = Circle.exp (u x)) ∧
      (∀ x y, C.seq.Adj x y → C.label f x = C.label f y → u x = u y) ∧
      ∀ c, C.Increment f c u (if b = c then -(2 * π) else 0) := by
  classical
  obtain ⟨u, g, hu, hg, hue, hs, hd⟩ := C.edge_angles f q hT hq he (Test.forward b)
  refine ⟨u, g, hu, hg, hue, hs, ?_⟩
  intro c i x hx y hy h
  change C.label f x = Test.node c i at hx
  change C.label f y = Test.node c (i + 1) at hy
  have hn : C.label f x ≠ C.label f y := by rw [hx, hy]; exact Test.node_ne_next _ _
  have h' : C.seq.Adj y x := fun n ↦ (C.seq.obj n).symm (h n)
  rw [hd y x h' hn.symm, hd x y h hn, hx, hy]
  by_cases hbc : b = c <;> simp [Test.not_backward, Test.forward_iff, hbc]

/-- The two cycle maps are independent modulo maps with real angles. -/
theorem exists_independent (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V)
    (q : C.seq.Point → X) (hq : IsQuotientMap q) (he : ∀ x y, q x = q y ↔ C.seq.Adj x y) :
    ∃ g h : X → Circle, Continuous g ∧ Continuous h ∧
      ∀ a b : ℤ, ∀ F : X → ℝ, Continuous F →
        (∀ x, Circle.exp (F x) = g x ^ a * h x ^ b) → a = 0 ∧ b = 0 := by
  obtain ⟨m, ⟨φ⟩⟩ := Tower.test_graph hT h0 Test.graph
  obtain ⟨u, g, hu, hg, hue, hus, hud⟩ := C.cycle_map φ hT q hq he false
  obtain ⟨v, h, hv, hh, hve, hvs, hvd⟩ := C.cycle_map φ hT q hq he true
  refine ⟨g, h, hg, hh, ?_⟩
  intro a b F hF hfe
  let z (x : C.seq.Point) := F (q x) - (a • u x + b • v x)
  have hz : Continuous z := (hF.comp hq.continuous).sub
    ((hu.const_smul a).add (hv.const_smul b))
  have hez (x : C.seq.Point) : Circle.exp (z x) = 1 := by
    simp only [z, Circle.exp_sub, hfe, hue, hve, Circle.exp_add, Circle.exp_zsmul, div_self']
  have hzs (x y : C.seq.Point) (hxy : C.seq.Adj x y) (hl : C.label φ x = C.label φ y) :
      z x = z y := by simp only [zsmul_eq_mul, (he x y).mpr hxy, hus x y hxy hl, hvs x y hxy hl, z]
  have hzd (c : Bool) : a • (if false = c then -(2 * π) else 0) +
      b • (if true = c then -(2 * π) else 0) = (0 : ℝ) := by
    apply neg_eq_zero.mp
    apply C.increment_zero φ (c := c) hz hez hzs
    intro i x hx y hy hxy
    rw [← hud c i x hx y hy hxy, ← hvd c i x hx y hy hxy]
    simp only [z, (he x y).mpr hxy, smul_sub]
    abel
  have hp : -(2 * π) ≠ 0 := neg_ne_zero.mpr (by positivity)
  constructor
  · simpa only [↓reduceIte, smul_neg, zsmul_eq_mul, Bool.true_eq_false, smul_zero, add_zero,
      neg_eq_zero, mul_eq_zero, Int.cast_eq_zero, OfNat.ofNat_ne_zero, pi_ne_zero, or_self,
      or_false] using hzd false
  · simpa only [Bool.false_eq_true, ↓reduceIte, smul_zero, smul_neg, zsmul_eq_mul, zero_add,
      neg_eq_zero, mul_eq_zero, Int.cast_eq_zero, OfNat.ofNat_ne_zero, pi_ne_zero, or_self,
      or_false] using hzd true

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_023

-- Source: TbeOp0172/Dimension.lean
section _Consolidated_024

/-!
# Dimension of the adjacency quotient

The clopen cells of a finite stage descend to a finite closed cover. At most
two of its cells meet at any quotient point. A shrinking argument preserves
this multiplicity when enlarging the sets to open neighborhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Dimension

variable {X : Type} [TopologicalSpace X]

/-- Enlarge a finite closed cover of order at most two without introducing
a triple intersection. Shrink the cover indexed by the possible sets of
indices at a point, then avoid each shrunken set at every index it omits. -/
theorem enlarge [NormalSpace X] {k : ℕ} {U F : Fin k → Set X} (ho : ∀ i, IsOpen (U i))
    (hf : ∀ i, IsClosed (F i)) (hu : ⋃ i, F i = univ) (hs : ∀ i, F i ⊆ U i)
    (hb : ∀ x, {i | x ∈ F i}.ncard ≤ 2) :
    ∃ V : Fin k → Set X, (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧
      (⋃ i, V i = univ) ∧ ∀ x, {i | x ∈ V i}.ncard ≤ 2 := by
  let J := {p : Set (Fin k) // p.ncard ≤ 2}
  let G (p : J) := ⋂ i ∉ p.val, (F i)ᶜ
  have hg (p : J) : IsOpen (G p) :=
    isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun _ => (hf i).isOpen_compl
  have hgu : ⋃ p, G p = univ := by
    apply eq_univ_of_forall
    intro x
    exact mem_iUnion.mpr ⟨⟨{i | x ∈ F i}, hb x⟩, mem_iInter₂.mpr fun _ h => h⟩
  obtain ⟨K,hk,hkc,hkg⟩ := exists_iUnion_eq_closed_subset hg (fun _ => toFinite _) hgu
  let V (i : Fin k) := U i ∩ ⋂ p : J, ⋂ (_ : i ∉ p.val), (K p)ᶜ
  have hv (i) : F i ⊆ V i := by
    intro x hx
    refine ⟨hs i hx, mem_iInter₂.mpr fun p hp h => ?_⟩
    exact mem_iInter₂.mp (hkg p h) i hp hx
  refine ⟨V, fun i => ⟨(ho i).inter (isOpen_iInter_of_finite fun p =>
    isOpen_iInter_of_finite fun _ => (hkc p).isOpen_compl), inter_subset_left⟩,
    eq_univ_of_forall fun x => ?_, fun x => ?_⟩
  · exact iUnion_mono hv (show x ∈ ⋃ i, F i by rw [hu]; exact mem_univ x)
  · obtain ⟨p,hp⟩ := mem_iUnion.mp (show x ∈ ⋃ p, K p by rw [hk]; exact mem_univ x)
    refine le_trans (ncard_le_ncard ?_) p.property
    intro i hi
    by_contra h
    exact mem_iInter₂.mp hi.2 p h hp

theorem not_zero [T1Space X] [Nontrivial X] [ConnectedSpace X] :
    ¬ CoveringDimLe 0 X := by
  intro hd
  obtain ⟨x,y,hxy⟩ := exists_pair_ne X
  let a (i : Fin 2) := if i = 0 then x else y
  let U (i : Fin 2) := ({a i}ᶜ : Set X)
  have hu : ⋃ i, U i = univ := by
    apply eq_univ_of_forall
    intro z
    by_cases h : z = x
    · exact mem_iUnion.mpr ⟨1, by simp [U, a, h, hxy]⟩
    · exact mem_iUnion.mpr ⟨0, by simp [U, a, h]⟩
  obtain ⟨m,V,hv,hvu,hb⟩ := hd 2 U (fun _ => isClosed_singleton.isOpen_compl) hu
  have ex (z : X) := mem_iUnion.mp (show z ∈ ⋃ i, V i by rw [hvu]; exact mem_univ z)
  obtain ⟨i,hi⟩ := ex x
  have he : (V i)ᶜ = ⋃ j ≠ i, V j := by
    ext z
    constructor
    · intro h
      obtain ⟨j,hj⟩ := ex z
      exact mem_iUnion₂.mpr ⟨j, fun e => h (e ▸ hj), hj⟩
    · intro h hz
      obtain ⟨j,hji,hj⟩ := mem_iUnion₂.mp h
      exact hji ((ncard_le_one_iff (toFinite _)).mp (hb z) hj hz)
  have hc : IsClopen (V i) := by
    refine ⟨isOpen_compl_iff.mp ?_, (hv i).1⟩
    rw [he]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => (hv j).1
  obtain ⟨j,hj⟩ := (hv i).2
  exact hj (show a j ∈ V i by rw [hc.eq_univ ⟨x,hi⟩]; exact mem_univ _) rfl

end Dimension

namespace GraphSeq

variable (S : GraphSeq) (ht : ∀ {x y z : S.Point}, S.Adj x y → S.Adj y z → S.Adj x z)

/-- A finite open cover of the quotient pulls back to a cover that is
refined by a finite clopen partition of the thread space. -/
theorem partition {k : ℕ} (U : Fin k → Set (S.Space ht)) (ho : ∀ i, IsOpen (U i))
    (hu : ⋃ i, U i = univ) :
    ∃ f : S.Point → Fin k, Continuous f ∧ ∀ x, S.q ht x ∈ U (f x) := by
  obtain ⟨R,hr,hrc,hrs⟩ := exists_iUnion_eq_closed_subset ho (fun _ => toFinite _) hu
  let H (i : Fin k) : Set (S.Point × S.Point) :=
    (S.q ht ∘ Prod.fst) ⁻¹' (R i)ᶜ ∪ (S.q ht ∘ Prod.snd) ⁻¹' U i
  have hh (i : Fin k) : IsOpen (H i) :=
    ((hrc i).isOpen_compl.preimage ((S.continuous_q ht).comp continuous_fst)).union
      ((ho i).preimage ((S.continuous_q ht).comp continuous_snd))
  have hd (x : S.Point) : (x,x) ∈ ⋂ i, H i :=
    mem_iInter.mpr fun i => (em (S.q ht x ∈ R i)).symm.imp id (fun e => hrs i e)
  obtain ⟨n,_,hn⟩ := S.same_stage (isOpen_iInter_of_finite hh) hd 0
  choose r er using S.proj_onto n
  have hc (a : (S.obj n).V) : ∃ i, S.q ht (r a) ∈ R i :=
    mem_iUnion.mp (by rw [hr]; exact mem_univ _)
  choose c ec using hc
  refine ⟨fun x => c (x.val n), continuous_of_discreteTopology.comp (S.continuous_proj n),
    fun x => ?_⟩
  exact (mem_iInter.mp (hn _ x (er (x.val n))) (c (x.val n))).resolve_left
    (fun e => e (ec _))

theorem dim_le_one
    (h2 : ∀ x y z : S.Point, S.Adj x y → S.Adj x z → y = x ∨ z = x ∨ y = z) :
    CoveringDimLe 1 (S.Space ht) := by
  intro k U ho hu
  obtain ⟨f,hf,ef⟩ := S.partition ht U ho hu
  let F (i : Fin k) := S.q ht '' (f ⁻¹' {i})
  have hc (i : Fin k) : IsClosed (F i) :=
    S.isClosedMap_q ht _ (isClosed_singleton.preimage hf)
  have hs (i : Fin k) : F i ⊆ U i := by
    rintro _ ⟨x,hx,rfl⟩
    exact (show f x = i from hx) ▸ ef x
  have hcov : ⋃ i, F i = univ := by
    apply eq_univ_of_forall
    intro p
    obtain ⟨x,rfl⟩ := S.surjective_q ht p
    exact mem_iUnion.mpr ⟨f x, x, rfl, rfl⟩
  have hb (p : S.Space ht) : {i | p ∈ F i}.ncard ≤ 2 := by
    by_contra! h
    obtain ⟨a,b,c,⟨x,hx,rfl⟩,⟨y,hy,ey⟩,⟨z,hz,ez⟩,hab,hac,hbc⟩ :=
      (two_lt_ncard_iff (toFinite _)).mp h
    change f x = a at hx
    change f y = b at hy
    change f z = c at hz
    rcases h2 x y z ((S.q_eq_iff ht).mp ey.symm) ((S.q_eq_iff ht).mp ez.symm)
      with rfl | rfl | rfl
    · exact hab (hx.symm.trans hy)
    · exact hac (hx.symm.trans hz)
    · exact hbc (hy.symm.trans hz)
  obtain ⟨V,hv,hcov',hb'⟩ := Dimension.enlarge ho hc hcov hs hb
  exact ⟨k,V,fun i => ⟨(hv i).1, i, (hv i).2⟩, hcov', hb'⟩

end GraphSeq

namespace CoverTower

variable {T : Tower} (C : CoverTower T) (hT : T.Generic) (hc : C.Cofinal)
    (ht : ∀ {x y z : C.seq.Point}, C.seq.Adj x y → C.seq.Adj y z → C.seq.Adj x z)

include hT hc in
theorem dim_one : CoveringDimLe 1 (C.seq.Space ht) ∧ ¬ CoveringDimLe 0 (C.seq.Space ht) := by
  have := nontrivial_space hT hc ht
  refine ⟨C.seq.dim_le_one ht ?_, Dimension.not_zero⟩
  intro x y z hxy hxz
  have lift {u v : C.seq.Point} (hu : C.seq.Adj x u) (hv : C.seq.Adj x v)
      (he : C.proj u = C.proj v) : u = v :=
    Subtype.ext (funext fun n => (C.r n).lift_unique (hu n) (hv n)
      (congrArg (fun w : T.seq.Point => w.val n) he))
  have hxx : C.seq.Adj x x := fun n => (C.seq.obj n).refl _
  exact (hT.two (C.proj_adj hxy) (C.proj_adj hxz)).imp (lift hxy hxx)
    (Or.imp (lift hxz hxx) (lift hxy hxz))

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_024

-- Source: TbeOp0172/Representative.lean
section _Consolidated_025

/-!
# Choosing representatives of a contracted edge

A representative of a contracted vertex need not preserve edges at that stage.
Projecting to any stage at which the marked star has shrunk avoids this difficulty.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Tower.Mark

variable {T : Tower} {x : T.seq.Point} (M : Mark (S := T) x)

theorem pair (n : ℕ) (a b c : (T.obj n).V) (ha : M.On n a) (hb : M.On n b)
    (hc : M.On n c) : a = b ∨ c = b ∨ a = c := by
  unfold On at *
  grind

theorem on_transfer {n : ℕ} {p q : (T.obj n).V}
    (he : M.q n p = M.q n q) (hp : M.On n p) : M.On n q :=
  (M.on_iff q).mpr (he.symm.trans ((M.on_iff p).mp hp))

theorem representatives (n : ℕ) :
    ∃ s : (M.tower.obj n).V → (T.obj n).V, (∀ a, M.q n (s a) = a) ∧
      s (M.center.val n) = x.val n := by
  classical
  refine ⟨fun a => if a = M.center.val n then x.val n else (M.q n).sectionMap a, ?_, ?_⟩
  · intro a
    dsimp only
    by_cases h : a = M.center.val n
    · erw [ite_eq_left h]
      exact h.symm
    erw [ite_eq_right h]
    exact (M.q n).apply_sectionMap _
  exact ite_eq_left rfl

theorem safe_hom {n k : ℕ} (h : n ≤ k) (hs : M.Safe n k h)
    {a b : (T.obj k).V} (he : (M.tower.obj k).adj (M.q k a) (M.q k b)) :
    (T.obj n).adj (T.π h a) (T.π h b) := by
  obtain ⟨i, j, hi, hj, hij⟩ := (M.q k).lift _ _ he
  rcases (Graph.collapse_eq (M.adj k) _ _).mp hi with rfl | ⟨hi', ha⟩
  · rcases (Graph.collapse_eq (M.adj k) _ _).mp hj with rfl | ⟨hj', hb⟩
    · exact (T.π h).hom hij
    exact M.on_adj (hs _ _ hj' ((T.obj k).symm hij)) (M.on_map h hb)
  exact M.on_adj (M.on_map h ha) (M.on_transfer (by
    exact (M.comm h _).symm.trans ((congrArg (M.tower.π h).f hj).trans (M.comm h _)))
      (hs _ _ hi' hij))

/-- A vertex obtained by selecting a representative at level k and projecting to n. -/
def Represents {n k : ℕ} (i : n ≤ k) (a : M.tower.seq.Point) (b : (T.obj n).V) : Prop :=
  ∃ u : (T.obj k).V, M.q k u = a.val k ∧ T.π i u = b

theorem projected {n k : ℕ} {i : n ≤ k} {a : M.tower.seq.Point} {b : (T.obj n).V}
    (h : M.Represents i a b) : M.q n b = a.val n := by
  obtain ⟨u, hu, rfl⟩ := h
  exact (M.comm i u).symm.trans
    ((congrArg (M.tower.π i).f hu).trans (a.property i))

theorem lower {n m k : ℕ} {i : m ≤ k} (j : n ≤ m)
    {a : M.tower.seq.Point} {b : (T.obj m).V} (h : M.Represents i a b) :
    M.Represents (j.trans i) a (T.π j b) := by
  obtain ⟨u, hu, rfl⟩ := h
  exact ⟨u, hu, by rw [T.comp j i]; rfl⟩

theorem earlier {n m k : ℕ} {i : n ≤ k} (j : n ≤ m) (l : m ≤ k)
    {a : M.tower.seq.Point} {b : (T.obj n).V} (h : M.Represents i a b) :
    M.Represents j a b := by
  obtain ⟨u, hu, rfl⟩ := h
  refine ⟨T.π l u, (M.comm l u).symm.trans
    ((congrArg (M.tower.π l).f hu).trans (a.property l)), ?_⟩
  rw [T.comp j l]
  rfl

theorem safe_lower {n m k : ℕ} {i : m ≤ k} (j : n ≤ m) (h : M.Safe m k i) :
    M.Safe n k (j.trans i) := by
  intro a b ha hb
  have he := M.on_map j (h a b ha hb)
  rw [T.comp j i]
  exact he

theorem on_neighbors {n k : ℕ} {i : n ≤ k} {a b : M.tower.seq.Point}
    {u v w : (T.obj n).V} (hs : M.Safe n k i) (h : M.tower.seq.Adj a b)
    (hu : M.Represents i a u) (hv : M.Represents i a v) (hne : u ≠ v)
    (hw : M.Represents i b w) : M.On n w := by
  obtain ⟨r, hr, rfl⟩ := hu
  obtain ⟨s, hs', rfl⟩ := hv
  obtain ⟨t, ht, rfl⟩ := hw
  have har : M.On k r := by
    rcases (Graph.collapse_eq (M.adj k) _ _).mp (hr.trans hs'.symm) with h' | hp
    · exact (hne (congrArg (T.π i).f h')).elim
    exact hp.1
  obtain ⟨c, d, hc, hd, hcd⟩ := (M.q k).lift _ _ (h k)
  have hac := M.on_transfer (hr.trans hc.symm) har
  exact M.on_transfer ((M.comm i d).symm.trans
    ((congrArg (M.tower.π i).f (hd.trans ht.symm)).trans (M.comm i t))) (hs _ _ hac hcd)

theorem all_neighbors {n k l : ℕ} {i : n ≤ k} {j : n ≤ l} {a b : M.tower.seq.Point}
    {u v w z : (T.obj n).V} (hi : M.Safe n k i) (hj : M.Safe n l j)
    (h : M.tower.seq.Adj a b)
    (hu : M.Represents i a u) (hv : M.Represents j a v)
    (hw : M.Represents i b w) (hz : M.Represents j b z) (hne : u ≠ v) :
    M.On n w ∧ M.On n z := by
  rcases le_total k l with hkl | hlk
  · have hg {r : (T.obj n).V} := M.on_neighbors (w := r) hi h hu (M.earlier i hkl hv) hne
    exact ⟨hg hw, hg (M.earlier i hkl hz)⟩
  have hg {r : (T.obj n).V} := M.on_neighbors (w := r) hj h (M.earlier j hlk hu) hv hne
  exact ⟨hg (M.earlier j hlk hw), hg hz⟩

end Tower.Mark

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_025

-- Source: TbeOp0172/Coordinate.lean
section _Consolidated_026

/-!
# Finite approximations to the pointed lift

At a sufficiently fine level we select representatives of contracted vertices.
Pointed cofinality supplies a lift of the resulting finite graph map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace CoverTower

variable {T : Tower} {C : CoverTower T} {x y : C.seq.Point}
  {M : Tower.Mark (S := T) (C.proj x)} {N : Tower.Mark (S := T) (C.proj y)}

/-- A continuous graph map on contracted thread spaces, given by finite stages. -/
structure Action (C : CoverTower T) {x y : C.seq.Point}
    (M : Tower.Mark (S := T) (C.proj x)) (N : Tower.Mark (S := T) (C.proj y)) where
  /-- The given map between contracted thread spaces. -/
  map : M.tower.seq.Point → N.tower.seq.Point
  pointed : map M.center = N.center
  stage : ∀ n, ∃ m, ∃ f : CEpi (M.tower.obj m) (N.tower.obj n),
    ∀ z, (map z).val n = f (z.val m)

namespace Action

variable (H : Action C (x := x) (y := y) M N)

theorem hom {a b : M.tower.seq.Point} (hab : M.tower.seq.Adj a b) :
    N.tower.seq.Adj (H.map a) (H.map b) := by
  intro k
  obtain ⟨m, f, hf⟩ := H.stage k
  rw [hf, hf]
  exact f.hom (hab m)

/-- A coordinate graph map coding a pointed lift at level n. Its base value is
represented by a vertex at a safe stage, and depends only on the contracted input. -/
structure Coord (n : ℕ) where
  /-- A level where neighbors of the marked vertices project into the marked set. -/
  k : ℕ
  i : n ≤ k
  safe : N.Safe n k i
  /-- The level at which to read the input thread. -/
  m : ℕ
  /-- The lift on vertices of the chosen finite stage. -/
  f : (C.r m).E.V → (C.r n).E.V
  hom : ∀ a b, (C.r m).E.adj a b → (C.r n).E.adj (f a) (f b)
  point : f (x.val m) = y.val n
  represents : ∀ (z : M.tower.seq.Point) a, M.q m (C.r m a) = z.val m →
    N.Represents i (H.map z) (C.r n (f a))

theorem coord_exists (h : T.Generic) (hc : C.Cofinal) (n : ℕ) : Nonempty (H.Coord n) := by
  obtain ⟨k, i, hi⟩ := N.safe h n
  obtain ⟨s, hs, hs'⟩ := N.representatives k
  obtain ⟨m, g, hg⟩ := H.stage k
  let p (a : (T.obj m).V) := s (g (M.q m a))
  let f (a : (T.obj m).V) := T.π i (p a)
  have hom : ∀ {a b}, (T.obj m).adj a b → (T.obj n).adj (f a) (f b) := by
    intro a b hab
    apply N.safe_hom i hi
    have he (u) : N.q k (p u) = g (M.q m u) := hs _
    erw [he, he]
    exact g.hom ((M.q m).hom hab)
  have hx : f (C.r m (x.val m)) = C.r n (y.val n) := by
    have he : g (M.q m (C.r m (x.val m))) = N.center.val k :=
      (hg M.center).symm.trans (congrArg (fun t => t.val k) H.pointed)
    have hp : p (C.r m (x.val m)) = (C.proj y).val k := (congrArg s he).trans hs'
    exact (congrArg (T.π i).f hp).trans ((C.proj y).property i)
  obtain ⟨l, j, u, hu⟩ := hc.lift m n f hom x (y.val n) hx
  refine ⟨k, i, hi, l, u.toFun, (fun _ _ h => u.hom h), hu, ?_⟩
  intro z a ha
  have he : M.q m (T.π j (C.r l a)) = z.val m :=
    (M.comm j _).symm.trans ((congrArg (M.tower.π j).f ha).trans (z.property j))
  exact ⟨p (T.π j (C.r l a)), (hs _).trans ((congrArg g.f he).trans (hg z).symm),
    (u.comm a).symm⟩

namespace Coord

variable {H} {n : ℕ} (F : H.Coord n)

/-- Evaluate the coordinate lift on a thread. -/
def eval (a : C.seq.Point) := F.f (a.val F.m)

theorem cont : Continuous F.eval :=
  continuous_of_discreteTopology.comp (C.seq.continuous_proj F.m)

theorem adj (a b : C.seq.Point) (h : C.seq.Adj a b) : (C.r n).E.adj (F.eval a) (F.eval b) :=
  F.hom _ _ (h F.m)

theorem base (a : C.seq.Point) : N.Represents F.i (H.map (M.image (C.proj a)))
    (C.r n (F.eval a)) :=
  F.represents _ _ rfl

theorem proj_eval (a : C.seq.Point) :
    N.q n (C.r n (F.eval a)) = (H.map (M.image (C.proj a))).val n :=
  N.projected (F.base a)

theorem compat {j : ℕ} (i : n ≤ j) (G : H.Coord j) (a : C.seq.Point) :
    (C.r n).E.adj (F.eval a) (C.π i (G.eval a)) := by
  have hp (t : C.seq.Point) : N.Represents (i.trans G.i) (H.map (M.image (C.proj t)))
      (C.r n (C.π i (G.eval t))) := by
    rw [C.comm]
    exact N.lower i (G.base t)
  refine (C.r n).compare (N.pair n) F.eval (fun t => C.π i (G.eval t))
    F.cont (continuous_of_discreteTopology.comp G.cont) F.adj
    (fun a b h => (C.π i).hom (G.adj a b h)) ?_ x ?_ a
  · intro t u h he
    exact N.all_neighbors F.safe (N.safe_lower i G.safe)
      (H.hom (M.image_adj (C.proj_adj h))) (F.base t) (hp t) (F.base u) (hp u) he
  exact F.point.trans (((congrArg (C.π i).f G.point).trans (y.property i)).symm)

variable {K : Action C (x := y) (y := x) N M}

theorem undo (G : K.Coord F.m) (hk : RightInverse K.map H.map) (a : C.seq.Point) :
    (C.r n).E.adj (a.val n) (F.f (G.eval a)) := by
  have hp (t : C.seq.Point) : N.Represents F.i (N.image (C.proj t)) (C.r n (F.f (G.eval t))) := by
    have he := F.represents _ _ (G.proj_eval t)
    rw [hk _] at he
    exact he
  have hq (t : C.seq.Point) : N.Represents F.i (N.image (C.proj t)) (C.r n (t.val n)) :=
    ⟨(C.proj t).val F.k, rfl, (C.proj t).property F.i⟩
  refine (C.r n).compare (N.pair n) (fun t : C.seq.Point => t.val n)
    (fun t => F.f (G.eval t)) (C.seq.continuous_proj n)
    (continuous_of_discreteTopology.comp G.cont) (fun a b h => h n)
    (fun a b h => F.hom _ _ (G.adj a b h)) ?_ y ?_ a
  · intro t u h he
    exact N.all_neighbors F.safe F.safe (N.image_adj (C.proj_adj h))
      (hq t) (hp t) (hq u) (hp u) he
  exact ((congrArg F.f G.point).trans F.point).symm

end Coord

variable {H} {K : Action C (x := y) (y := x) N M}

/-- An approximate map of thread spaces from compatible coordinate lifts. -/
def approximation (F : ∀ n, H.Coord n) : C.seq.Approx x y where
  f n := (F n).eval
  cont n := (F n).cont
  pointed n := (F n).point
  hom n := (F n).adj
  compat := fun {i j} h => (F i).compat h (F j)

theorem undo_approx (F : ∀ n, H.Coord n) (G : ∀ n, K.Coord n)
    (hk : LeftInverse K.map H.map) (a b : C.seq.Point)
    (h : ∀ n, (C.seq.obj n).adj (b.val n) ((approximation F).f n a)) (n : ℕ) :
    ∃ c, (C.seq.obj n).adj (a.val n) c ∧ (C.seq.obj n).adj c ((approximation G).f n b) := by
  refine ⟨_, (G n).undo (F _) hk a, (G n).hom _ _ ?_⟩
  exact (C.seq.obj _).symm (h _)

theorem lift_homeo (F : Action C (x := x) (y := y) M N)
    (G : Action C (x := y) (y := x) N M)
    (hf : LeftInverse G.map F.map) (hg : LeftInverse F.map G.map)
    (ht : T.Generic) (hc : C.Cofinal) :
    ∃ e : C.seq.Space (C.adj_trans ht) ≃ₜ C.seq.Space (C.adj_trans ht),
      e (C.seq.q (C.adj_trans ht) x) = C.seq.q (C.adj_trans ht) y := by
  let f (n : ℕ) := Classical.choice (F.coord_exists ht hc n)
  let g (n : ℕ) := Classical.choice (G.coord_exists ht hc n)
  exact C.seq.exists_homeo (C.adj_trans ht) (approximation f) (approximation g)
    (undo_approx f g hf) (undo_approx g f hg)

end Action
end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_026

-- Source: TbeOp0172/Homogeneous.lean
section _Consolidated_027

/-!
# Homogeneity of the quotient of the cover limit

Interleave the two pointed systems after collapsing the marked classes,
then lift this interleaving to a homeomorphism on the adjacency quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

theorem CoverTower.homogeneous {T : Tower} (C : CoverTower T) (h : T.Generic)
    (h0 : Subsingleton (T.obj 0).V) (hc : C.Cofinal) :
    IsHomogeneousSpace (C.seq.Space (C.adj_trans h)) := by
  intro a b
  obtain ⟨x, rfl⟩ := C.seq.surjective_q (C.adj_trans h) a
  obtain ⟨y, rfl⟩ := C.seq.surjective_q (C.adj_trans h) b
  obtain ⟨M⟩ := h.mark (C.proj x)
  obtain ⟨N⟩ := h.mark (C.proj y)
  obtain ⟨F, hF, hf, hg⟩ := (M.pointed h).interleave (N.pointed h)
    (M.subsingleton h0) (N.subsingleton h0)
  let f : CoverTower.Action C (x := x) (y := y) M N := ⟨F, hF, hf⟩
  let g : CoverTower.Action C (x := y) (y := x) N M :=
    ⟨F.symm, F.symm_apply_eq.mpr hF.symm, hg⟩
  exact CoverTower.Action.lift_homeo f g F.symm_apply_apply F.apply_symm_apply h hc

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_027
