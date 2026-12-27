/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Finite.Prod
public import Mathlib.Basic.Finite.Set
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Nat.Init

/-!
# Towers of finite graphs

Use connected epimorphisms as bonding maps. The basic refinements
come from amalgamation, sometimes with a restriction on a marked set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PrajsCurve

/-! ## Connected epimorphisms of finite graphs

A graph has a loop at every vertex. A connected epimorphism is onto edges and
has connected vertex fibres. We retain the binary concatenation structure of
walks, since each step will later be refined on its own subinterval.

Compare Panagiotopoulos and Solecki, A combinatorial model for the Menger
curve, §1.
-/

section

open Set Function

/-- A finite reflexive symmetric graph. -/
structure Graph where
  /-- The set of vertices. -/
  Vertex : Type
  /-- Finiteness of the vertex set. -/
  finite : Finite Vertex
  /-- Adjacency, including loops. -/
  edge : Vertex → Vertex → Prop
  /-- A vertex is adjacent to itself. -/
  loop : ∀ v, edge v v
  /-- Edges may be traversed backwards. -/
  symm : ∀ {v w}, edge v w → edge w v

attribute [instance] Graph.finite

instance : CoeSort Graph Type := ⟨Graph.Vertex⟩

variable {G H K : Graph}

/-- A walk with parentheses indicating the order of concatenation. -/
inductive Walk {G : Graph} : G → G → Type where
  /-- One step, possibly stationary. -/
  | step {u v} : G.edge u v → Walk u v
  /-- Concatenate two walks sharing an endpoint. -/
  | join {u v w} : Walk u v → Walk v w → Walk u w

namespace Walk

variable {x y z : G} {S T : Set G}

/-- One stationary step. -/
def stay (x : G) : Walk x x := .step (G.loop x)

/-- Reverse a walk. -/
def rev {x y : G} : Walk x y → Walk y x
  | .step h => .step (G.symm h)
  | .join u v => .join v.rev u.rev

/-- All vertices are in a prescribed set. -/
def Inside {x y : G} (w : Walk x y) (S : Set G) : Prop :=
  match w with
  | .step _ => x ∈ S ∧ y ∈ S
  | .join u v => u.Inside S ∧ v.Inside S

theorem inside_stay (h : x ∈ S) : (stay x).Inside S := ⟨h, h⟩

theorem Inside.left {w : Walk x y} (h : w.Inside S) : x ∈ S := by
  induction w with
  | step => exact h.1
  | join _ _ ih _ => exact ih h.1

theorem Inside.right {w : Walk x y} (h : w.Inside S) : y ∈ S := by
  induction w with
  | step => exact h.2
  | join _ _ _ ih => exact ih h.2

theorem Inside.mono {w : Walk x y} (h : w.Inside S) (hst : S ⊆ T) : w.Inside T := by
  induction w with
  | step => exact ⟨hst h.1, hst h.2⟩
  | join _ _ iu iv => exact ⟨iu h.1, iv h.2⟩

theorem Inside.rev {w : Walk x y} (h : w.Inside S) : w.rev.Inside S := by
  induction w with
  | step => exact ⟨h.2, h.1⟩
  | join _ _ iu iv => exact ⟨iv h.2, iu h.1⟩

theorem inside_univ (w : Walk x y) : w.Inside univ := by
  induction w with
  | step => exact ⟨mem_univ _, mem_univ _⟩
  | join _ _ iu iv => exact ⟨iu, iv⟩

/-- The walk traverses a given ordered pair in that direction. -/
def Hits {x y : G} (w : Walk x y) (u v : G) : Prop :=
  match w with
  | .step _ => x = u ∧ y = v
  | .join s t => s.Hits u v ∨ t.Hits u v

/-- Every directed edge supported in this set occurs. -/
def Rich (w : Walk x y) (S : Set G) : Prop :=
  ∀ u ∈ S, ∀ v ∈ S, G.edge u v → w.Hits u v

/-- Every directed edge of the graph occurs. -/
def Full (w : Walk x y) : Prop := ∀ u v, G.edge u v → w.Hits u v

theorem Rich.full {w : Walk x y} (h : w.Rich univ) : w.Full :=
  fun u v e ↦ h u (mem_univ _) v (mem_univ _) e

/-- A walk pushed through a map of graphs. -/
def map {x y : G} (w : Walk x y) (p : G → H)
    (hp : ∀ ⦃a b⦄, G.edge a b → H.edge (p a) (p b)) : Walk (p x) (p y) :=
  match w with
  | .step h => .step (hp h)
  | .join u v => .join (u.map p hp) (v.map p hp)

theorem Inside.map {w : Walk x y} (h : w.Inside S) {p : G → H}
    (hp : ∀ ⦃a b⦄, G.edge a b → H.edge (p a) (p b)) {A : Set H} (ha : MapsTo p S A) :
    (w.map p hp).Inside A := by
  induction w with
  | step => exact ⟨ha h.1, ha h.2⟩
  | join _ _ iu iv => exact ⟨iu h.1, iv h.2⟩

end Walk

/-- Any two vertices of the set can be joined within it. -/
def Linked (S : Set G) : Prop :=
  ∀ ⦃x y : G⦄, x ∈ S → y ∈ S → ∃ w : Walk x y, w.Inside S

/-- Connectedness of the whole graph, allowing the empty graph. -/
def Graph.Connected (G : Graph) := Linked (univ : Set G)

theorem Graph.Connected.walk (h : G.Connected) (x y : G) : Nonempty (Walk x y) :=
  let ⟨w, _⟩ := h (mem_univ x) (mem_univ y)
  ⟨w⟩

theorem Linked.pair {x y : G} (h : G.edge x y) : Linked ({x, y} : Set G) := by
  intro u v hu hv
  have e : G.edge u v := by
    simp only [mem_insert_iff, mem_singleton_iff] at hu hv
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
    · exact G.loop _
    · exact h
    · exact G.symm h
    exact G.loop _
  exact ⟨.step e, hu, hv⟩

/-- An edge-surjective graph homomorphism with connected vertex fibres. -/
structure Epi (p : G → H) : Prop where
  /-- Adjacent vertices map to adjacent vertices. -/
  hom : ∀ ⦃x y⦄, G.edge x y → H.edge (p x) (p y)
  /-- Each edge has an edge above it. -/
  onto : ∀ ⦃a b⦄, H.edge a b → ∃ x y, p x = a ∧ p y = b ∧ G.edge x y
  /-- Connectedness of each fibre. -/
  fiber : ∀ a, Linked {x | p x = a}

namespace Epi

variable {p : G → H} {q : H → K} {S : Set H}

theorem surj (h : Epi p) : Surjective p := by
  intro a
  obtain ⟨x, _, hx, -⟩ := h.onto (H.loop a)
  exact ⟨x, hx⟩

theorem over (h : Epi p) {a b : H} (w : Walk a b) (hw : w.Inside S)
    {x y : G} (hx : p x = a) (hy : p y = b) :
    ∃ v : Walk x y, v.Inside (p ⁻¹' S) := by
  induction w generalizing x y with
  | @step a b he =>
    obtain ⟨u, v, hu, hv, he⟩ := h.onto he
    obtain ⟨s, hs⟩ := h.fiber a hx hu
    obtain ⟨t, ht⟩ := h.fiber b hv hy
    refine ⟨.join s (.join (.step he) t), hs.mono ?_, ⟨?_, ?_⟩, ht.mono ?_⟩
    · intro z hz
      exact mem_preimage.mpr ((show p z = a from hz).symm ▸ hw.1)
    · exact mem_preimage.mpr (hu.symm ▸ hw.1)
    · exact mem_preimage.mpr (hv.symm ▸ hw.2)
    intro z hz
    exact mem_preimage.mpr ((show p z = b from hz).symm ▸ hw.2)
  | @join a b c s t hs ht =>
    obtain ⟨z, hz⟩ := h.surj b
    obtain ⟨u, hu⟩ := hs hw.1 hx hz
    obtain ⟨v, hv⟩ := ht hw.2 hz hy
    exact ⟨.join u v, hu, hv⟩

theorem preimage (h : Epi p) (hs : Linked S) : Linked (p ⁻¹' S) := by
  intro x y hx hy
  obtain ⟨w, hw⟩ := hs (mem_preimage.mp hx) (mem_preimage.mp hy)
  exact h.over w hw rfl rfl

theorem connected (h : Epi p) (hh : H.Connected) : G.Connected :=
  h.preimage hh

theorem comp (h : Epi q) (g : Epi p) : Epi (q ∘ p) where
  hom _ _ he := h.hom (g.hom he)
  onto a b e := by
    obtain ⟨u, v, hu, hv, he⟩ := h.onto e
    obtain ⟨x, y, hx, hy, e'⟩ := g.onto he
    exact ⟨x, y, (congrArg q hx).trans hu, (congrArg q hy).trans hv, e'⟩
  fiber a := g.preimage (h.fiber a)

theorem cancel (h : Epi (q ∘ p)) (g : Epi p) : Epi q where
  hom a b e := by
    obtain ⟨x, y, rfl, rfl, he⟩ := g.onto e
    exact h.hom he
  onto a b e := by
    obtain ⟨x, y, hx, hy, he⟩ := h.onto e
    exact ⟨_, _, hx, hy, g.hom he⟩
  fiber a := by
    intro x y hx hy
    obtain ⟨u, rfl⟩ := g.surj x
    obtain ⟨v, rfl⟩ := g.surj y
    obtain ⟨w, hw⟩ := h.fiber a (x := u) (y := v) hx hy
    exact ⟨w.map p g.hom, hw.map g.hom (fun _ h ↦ h)⟩

theorem identity (G : Graph) : Epi (id : G → G) where
  hom _ _ e := e
  onto a b e := ⟨a, b, rfl, rfl, e⟩
  fiber _ := by
    rintro x y (rfl : x = _) (h : y = x)
    subst y
    exact ⟨Walk.stay x, Walk.inside_stay rfl⟩

end Epi

end

/-! ## Fibre products and local refinements

A subgraph of a product projects by connected epimorphisms when each projection
lifts edges and the corresponding slices are connected. The ordinary fibre
product and the restricted product used for pointed lifting share this criterion.
-/

section

open Set Function

variable {A B D G H : Graph}

theorem Walk.Inside.restrict {x y : G} {w : Walk x y} {S : Set G}
    (h : w.Inside S) (f : S → H)
    (hf : ∀ u v : S, G.edge u v → H.edge (f u) (f v)) :
    ∃ t : Walk (f ⟨x, h.left⟩) (f ⟨y, h.right⟩), t.Inside (range f) := by
  induction w with
  | step he => exact ⟨.step (hf _ _ he), mem_range_self _, mem_range_self _⟩
  | join _ _ ih ih' =>
    obtain ⟨p, hp⟩ := ih h.1
    obtain ⟨q, hq⟩ := ih' h.2
    exact ⟨.join p q, hp, hq⟩

theorem Linked.range {S : Set G} (h : Linked S) (f : S → H)
    (hf : ∀ u v : S, G.edge u v → H.edge (f u) (f v)) : Linked (range f) := by
  rintro _ _ ⟨x, rfl⟩ ⟨y, rfl⟩
  obtain ⟨w, hw⟩ := h x.property y.property
  exact hw.restrict f hf

theorem Linked.clique {S : Set G} (h : ∀ a ∈ S, ∀ b ∈ S, G.edge a b) : Linked S :=
  fun x y hx hy ↦ ⟨.step (h x hx y hy), hx, hy⟩

namespace Square

/-- The subgraph of the product cut out by a relation. -/
def graph (R : G → H → Prop) : Graph where
  Vertex := {p : G × H // R p.1 p.2}
  finite := inferInstance
  edge x y := G.edge x.val.1 y.val.1 ∧ H.edge x.val.2 y.val.2
  loop _ := ⟨G.loop _, H.loop _⟩
  symm e := ⟨G.symm e.1, H.symm e.2⟩

variable {R : G → H → Prop}

/-- First projection. -/
def fst (u : graph R) : G := u.val.1

/-- Second projection. -/
def snd (u : graph R) : H := u.val.2

theorem first (h : ∀ a b, G.edge a b → ∃ c d, H.edge c d ∧ R a c ∧ R b d)
    (k : ∀ a, Linked {c | R a c}) : Epi (fst (R := R)) where
  hom _ _ e := e.1
  onto a b e := by
    obtain ⟨c, d, e', ha, hb⟩ := h a b e
    exact ⟨⟨(a, c), ha⟩, ⟨(b, d), hb⟩, rfl, rfl, e, e'⟩
  fiber a := by
    let f (z : {c | R a c}) : graph R := ⟨(a, z.val), z.property⟩
    have eq : {u : graph R | fst u = a} = range f := by
      ext u
      constructor
      · rintro (h : fst u = a)
        subst a
        exact ⟨⟨u.val.2, u.property⟩, rfl⟩
      rintro ⟨z, rfl⟩
      rfl
    rw [eq]
    exact (k a).range f (fun _ _ e ↦ ⟨G.loop _, e⟩)

theorem second (h : ∀ c d, H.edge c d → ∃ a b, G.edge a b ∧ R a c ∧ R b d)
    (k : ∀ c, Linked {a | R a c}) : Epi (snd (R := R)) where
  hom _ _ e := e.2
  onto c d e := by
    obtain ⟨a, b, e', ha, hb⟩ := h c d e
    exact ⟨⟨(a, c), ha⟩, ⟨(b, d), hb⟩, rfl, rfl, e', e⟩
  fiber c := by
    let f (z : {a | R a c}) : graph R := ⟨(z.val, c), z.property⟩
    have eq : {u : graph R | snd u = c} = range f := by
      ext u
      constructor
      · rintro (h : snd u = c)
        subst c
        exact ⟨⟨u.val.1, u.property⟩, rfl⟩
      rintro ⟨z, rfl⟩
      rfl
    rw [eq]
    exact (k c).range f (fun _ _ e ↦ ⟨e, H.loop _⟩)

/-- Fibre-product amalgamation of connected epimorphisms. -/
theorem amalgamate {f : G → A} {g : B → A} (hf : Epi f) (hg : Epi g) :
    ∃ (D : Graph) (p : D → G) (q : D → B), Epi p ∧ Epi q ∧ f ∘ p = g ∘ q := by
  let R (a : G) (b : B) := f a = g b
  refine ⟨graph R, fst, snd, first ?_ ?_, second ?_ ?_, funext fun x ↦ x.property⟩
  · intro a b e
    obtain ⟨c, d, h, h', he⟩ := hg.onto (hf.hom e)
    exact ⟨c, d, he, h.symm, h'.symm⟩
  · intro a
    change Linked {b | f a = g b}
    simpa only [eq_comm] using hg.fiber (f a)
  · intro c d e
    obtain ⟨a, b, h, h', he⟩ := hf.onto (hg.hom e)
    exact ⟨a, b, he, h, h'⟩
  exact fun c ↦ hf.fiber (g c)

end Square

/-- Each closed star maps into one edge. -/
def Tight (p : H → G) : Prop :=
  ∀ u, ∃ v, G.edge (p u) v ∧ ∀ w, H.edge u w → p w = p u ∨ p w = v

theorem Tight.comp {h : D → H} {g : H → G} (hh : Tight h) (hg : Epi g) :
    Tight (g ∘ h) := by
  intro u
  obtain ⟨v, e, he⟩ := hh u
  exact ⟨g v, hg.hom e, fun w hw ↦ (he w hw).imp (congrArg g) (congrArg g)⟩

namespace Graph

/-- Distinguish the ends of the directed edges while keeping each star connected. -/
def split (G : Graph) : Graph where
  Vertex := {p : G × G // G.edge p.1 p.2}
  finite := inferInstance
  edge u v := u.val.1 = v.val.1 ∨ (u.val.1 = v.val.2 ∧ u.val.2 = v.val.1)
  loop _ := .inl rfl
  symm e := e.imp Eq.symm (fun p ↦ ⟨p.2.symm, p.1.symm⟩)

/-- Collapse each cluster to its first vertex. -/
def collapse (v : G.split) : G := v.val.1

theorem epi_collapse (G : Graph) : Epi (collapse (G := G)) where
  hom u v e := by
    change G.edge u.val.1 v.val.1
    rcases e with e | e
    · rw [e]
      exact G.loop _
    rw [← e.2]
    exact u.property
  onto a b e := ⟨⟨(a, b), e⟩, ⟨(b, a), G.symm e⟩, rfl, rfl, Or.inr ⟨rfl, rfl⟩⟩
  fiber a := Linked.clique (fun _ (hu : _ = a) _ (hv : _ = a) ↦ Or.inl (hu.trans hv.symm))

theorem tight_collapse (G : Graph) : Tight (collapse (G := G)) :=
  fun u ↦ ⟨u.val.2, u.property, fun _ h ↦ h.imp Eq.symm (fun e ↦ e.2.symm)⟩

/-- Triple each vertex to leave a spare copy after two specified vertices are marked. -/
def triple (G : Graph) : Graph where
  Vertex := G × Fin 3
  finite := inferInstance
  edge u v := G.edge u.1 v.1
  loop _ := G.loop _
  symm h := G.symm h

/-- Forget the copy. -/
def forget (v : G.triple) : G := v.1

theorem epi_forget (G : Graph) : Epi (forget (G := G)) where
  hom _ _ h := h
  onto a b e := ⟨(a, 0), (b, 0), rfl, rfl, e⟩
  fiber a := by
    apply Linked.clique
    intro u hu v hv
    change G.edge (forget u) (forget v)
    rw [show forget u = a from hu, show forget v = a from hv]
    exact G.loop _

end Graph

end

/-! ## Sequences of finite graphs

The bonding epimorphisms collapse closed stars into edges. A generic sequence
also lifts every finite diagram with connected epimorphisms.
-/

section

open Set Function

/-- A pointed inverse sequence of finite connected graphs, with one marked
vertex not adjacent to the first root. -/
structure Tower where
  /-- The graphs. -/
  G : ℕ → Graph
  /-- Roots for walk charges. -/
  root : ∀ n, G n
  /-- The bonding maps. -/
  down : ∀ n, G (n + 1) → G n
  /-- Root compatibility. -/
  root_down : ∀ n, down n (root (n + 1)) = root n
  /-- Connected epimorphisms. -/
  epi : ∀ n, Epi (down n)
  /-- Closed stars project into edges. -/
  tight : ∀ n, Tight (down n)
  /-- Each graph is connected. -/
  conn : ∀ n, (G n).Connected
  /-- A vertex remote from the first root. -/
  far : G 0
  /-- The first root is not joined to the remote vertex by an edge. -/
  apart : ¬ (G 0).edge (root 0) far

namespace Tower

variable (T : Tower) {i j k : ℕ}

/-- Projection from a later stage to an earlier one. -/
def proj (h : i ≤ j) (x : T.G j) : T.G i :=
  Nat.decreasingInduction (motive := fun n _ ↦ T.G n) (fun n _ ↦ T.down n) x h

theorem proj_refl (i : ℕ) : T.proj (le_refl i) = id :=
  funext fun _ ↦ Nat.decreasingInduction_self _ _

theorem proj_succ (h : i ≤ j) : T.proj (Nat.le_succ_of_le h) = T.proj h ∘ T.down j :=
  funext fun _ ↦ Nat.decreasingInduction_succ
    (motive := fun n _ ↦ T.G n) _ _ h _

theorem proj_next (i : ℕ) : T.proj (Nat.le_succ i) = T.down i :=
  funext fun _ ↦ Nat.decreasingInduction_succ' (motive := fun n _ ↦ T.G n) _ _

theorem proj_trans (h : i ≤ j) (g : j ≤ k) :
    T.proj (h.trans g) = T.proj h ∘ T.proj g :=
  funext fun _ ↦ Nat.decreasingInduction_trans (motive := fun n _ ↦ T.G n) h g _ _

theorem proj_epi (h : i ≤ j) : Epi (T.proj h) := by
  induction h with
  | refl =>
    rw [T.proj_refl]
    exact .identity _
  | @step j h ih =>
    rw [T.proj_succ h]
    exact ih.comp (T.epi j)

theorem proj_root (h : i ≤ j) : T.proj h (T.root j) = T.root i := by
  induction h with
  | refl => rw [T.proj_refl, id_eq]
  | step h ih => rw [T.proj_succ h, comp_apply, T.root_down, ih]

/-- The finite extension property for a projective sequence. -/
def Generic : Prop :=
  ∀ (n : ℕ) {A B : Graph} (f : T.G n → A) (g : B → A), Epi f → Epi g →
    ∃ (m : ℕ) (h : n ≤ m) (q : T.G m → B), Epi q ∧ g ∘ q = f ∘ T.proj h

variable {T}

theorem Generic.above (h : T.Generic) {n : ℕ} {B : Graph} {p : B → T.G n} (hp : Epi p) :
    ∃ (m : ℕ) (e : n ≤ m) (q : T.G m → B), Epi q ∧ p ∘ q = T.proj e :=
  h n id p (.identity _) hp

end Tower

end

/-! ## Pointed amalgamation of finite graphs

We restrict a fibre product over the marked vertices. One spare layer
suffices to keep fibres of the second projection connected.
-/

section

open Set Function

namespace Square

variable {G A B : Graph}

/-- Amalgamate over the first graph with the prescribed image on the marked vertices. -/
theorem pointed {p : G → A} {g : B → A} (hp : Epi p) (hg : Epi g) (b : B)
    (M : Set G.triple) {i : Fin 3} (spare : ∀ u : G, (u, i) ∉ M)
    (lock : ∀ u ∈ M, ∀ v, G.triple.edge u v → p (Graph.forget v) = g b) :
    ∃ (D : Graph) (s : D → G.triple) (t : D → B), Epi s ∧ Epi t ∧
      (p ∘ Graph.forget) ∘ s = g ∘ t ∧ ∀ z, s z ∈ M → t z = b := by
  let R (u : G.triple) (v : B) := p (Graph.forget u) = g v ∧ (u ∈ M → v = b)
  refine ⟨graph R, fst, snd, first ?_ ?_, second ?_ ?_, funext fun z ↦ z.property.1,
    fun z ↦ z.property.2⟩
  · intro u v e
    by_cases hu : u ∈ M
    · exact ⟨b, b, B.loop _, ⟨lock _ hu _ (G.triple.loop _), fun _ ↦ rfl⟩,
        lock _ hu v e, fun _ ↦ rfl⟩
    by_cases hv : v ∈ M
    · exact ⟨b, b, B.loop _, ⟨lock _ hv u (G.triple.symm e), fun _ ↦ rfl⟩,
        lock _ hv _ (G.triple.loop _), fun _ ↦ rfl⟩
    obtain ⟨c, d, hc, hd, he⟩ := hg.onto (hp.hom (G.epi_forget.hom e))
    exact ⟨c, d, he, ⟨hc.symm, fun h ↦ (hu h).elim⟩, hd.symm, fun h ↦ (hv h).elim⟩
  · intro u
    by_cases hu : u ∈ M
    · apply Linked.clique
      intro a ha c hc
      rw [ha.2 hu, hc.2 hu]
      exact B.loop _
    simpa only [R, hu, false_implies, and_true, eq_comm] using hg.fiber (p (Graph.forget u))
  · intro c d e
    obtain ⟨a, a', ha, ha', he⟩ := hp.onto (hg.hom e)
    exact ⟨(a, i), (a', i), he, ⟨ha, fun h ↦ (spare a h).elim⟩,
      ha', fun h ↦ (spare a' h).elim⟩
  intro c
  let f (z : {a | p a = g c}) : G.triple := (z.val, i)
  have hl := (hp.fiber (g c)).range f (fun _ _ e ↦ e)
  have sub : range f ⊆ {u | R u c} := by
    rintro _ ⟨z, rfl⟩
    exact ⟨z.property, fun h ↦ (spare _ h).elim⟩
  intro u v hu hv
  have au : (u.1, i) ∈ range f := ⟨⟨u.1, hu.1⟩, rfl⟩
  have av : (v.1, i) ∈ range f := ⟨⟨v.1, hv.1⟩, rfl⟩
  obtain ⟨w, hw⟩ := hl au av
  have eu : G.triple.edge u (u.1, i) := G.loop _
  have ev : G.triple.edge (v.1, i) v := G.loop _
  exact ⟨.join (.step eu) (.join w (.step ev)), ⟨hu, sub au⟩, hw.mono sub, sub av, hv⟩

end Square

end

end TopologyByExample.PrajsCurve
