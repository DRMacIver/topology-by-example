/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrajsCurve.Realization

/-!
# Matching two points in the charged limit

Relative charges allow us to choose an arbitrary point as the origin.
The generic extension property lets us match any two such origins
by a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PrajsCurve

/-! ## Collapsing a finite clique

The quotient map identifies all members of a marked clique. The image
of an edge still lifts to an edge; arbitrary lifts of adjacent vertices
and their canonical representatives all lie in a common closed star.
-/

section

open Set Function

variable {G H : Graph}

/-- A clique with a distinguished vertex. -/
structure Clique (G : Graph) where
  /-- The points to be identified. -/
  M : Set G
  /-- Their representative. -/
  o : G
  /-- The representative belongs to the clique. -/
  mem : o ∈ M
  /-- Pairwise adjacency. -/
  edge : ∀ ⦃u v⦄, u ∈ M → v ∈ M → G.edge u v

namespace Clique

variable (C : Clique G)

open Classical in
/-- Move every member of the clique to the representative. -/
def rep (u : G) : G := if u ∈ C.M then C.o else u

theorem inside {u : G} (h : u ∈ C.M) : C.rep u = C.o := ite_eq_left h

theorem outside {u : G} (h : u ∉ C.M) : C.rep u = u := ite_eq_right h

theorem fiber {u v : G} (h : C.rep u = C.rep v) : u = v ∨ u ∈ C.M ∧ v ∈ C.M := by
  by_cases hu : u ∈ C.M
  · by_cases hv : v ∈ C.M
    · exact .inr ⟨hu, hv⟩
    rw [C.inside hu, C.outside hv] at h
    exact (hv (h ▸ C.mem)).elim
  by_cases hv : v ∈ C.M
  · rw [C.outside hu, C.inside hv] at h
    exact (hu (h.symm ▸ C.mem)).elim
  rw [C.outside hu, C.outside hv] at h
  exact Or.inl h

/-- The graph after collapsing a clique to its distinguished vertex. -/
def graph : Graph where
  Vertex := range C.rep
  finite := inferInstance
  edge u v := ∃ a b, C.rep a = u.val ∧ C.rep b = v.val ∧ G.edge a b
  loop u := by
    obtain ⟨a, ha⟩ := u.property
    exact ⟨a, a, ha, ha, G.loop _⟩
  symm h := by
    obtain ⟨a, b, ha, hb, e⟩ := h
    exact ⟨b, a, hb, ha, G.symm e⟩

/-- Send each point to its class. -/
def q (u : G) : C.graph := ⟨C.rep u, mem_range_self _⟩

/-- Choose the preferred representative. -/
def s (u : C.graph) : G := u.val

theorem epi : Epi C.q where
  hom u v e := ⟨u, v, rfl, rfl, e⟩
  onto _ _ h := by
    obtain ⟨a, b, ha, hb, e⟩ := h
    exact ⟨a, b, Subtype.ext ha, Subtype.ext hb, e⟩
  fiber u := by
    apply Linked.clique
    intro a ha b hb
    have e : C.q a = C.q b := (show C.q a = u from ha).trans (show C.q b = u from hb).symm
    rcases C.fiber (congrArg C.s e) with he | ⟨h, k⟩
    · rw [he]
      exact G.loop _
    exact C.edge h k

theorem factor {f : G → H} (hf : Epi f) (h : ∀ a ∈ C.M, f a = f C.o) :
    Epi (f ∘ C.s) ∧ (f ∘ C.s) ∘ C.q = f := by
  have eq : (f ∘ C.s) ∘ C.q = f := by
    ext u
    change f (C.rep u) = f u
    by_cases hu : u ∈ C.M
    · rw [C.inside hu, h u hu]
    rw [C.outside hu]
  exact ⟨Epi.cancel (eq.symm ▸ hf) C.epi, eq⟩

theorem star {u v : G} (e : C.graph.edge (C.q u) (C.q v)) :
    ∃ z, G.edge z u ∧ G.edge z v ∧ G.edge z (C.rep u) ∧ G.edge z (C.rep v) := by
  obtain ⟨a, b, ha, hb, e⟩ := e
  have hu : C.rep a = C.rep u := ha
  have hv : C.rep b = C.rep v := hb
  by_cases h : a ∈ C.M
  · have h' : u ∈ C.M := (C.fiber hu).elim (fun r ↦ r ▸ h) And.right
    rw [C.inside h']
    by_cases k : b ∈ C.M
    · have k' : v ∈ C.M := (C.fiber hv).elim (fun r ↦ r ▸ k) And.right
      rw [C.inside k']
      exact ⟨a, C.edge h h', C.edge h k', C.edge h C.mem, C.edge h C.mem⟩
    have rv := (C.fiber hv).resolve_right (fun l ↦ k l.1)
    rw [← rv, C.outside k]
    exact ⟨a, C.edge h h', e, C.edge h C.mem, e⟩
  have ru := (C.fiber hu).resolve_right (fun l ↦ h l.1)
  rw [← ru, C.outside h]
  by_cases k : b ∈ C.M
  · have k' : v ∈ C.M := (C.fiber hv).elim (fun r ↦ r ▸ k) And.right
    rw [C.inside k']
    exact ⟨b, G.symm e, C.edge k k', G.symm e, C.edge k C.mem⟩
  have rv := (C.fiber hv).resolve_right (fun l ↦ k l.1)
  rw [← rv, C.outside k]
  exact ⟨a, G.loop _, e, G.loop _, e⟩

variable {p : G → H}

/-- The correction for changing to preferred representatives across one quotient edge. -/
theorem step {u v : G} (hp : Tight p) (e : C.graph.edge (C.q u) (C.q v)) :
    H.edge (p u) (p v) ∧ cost (p u) (p v) + cost (p v) (p (C.rep v)) =
      cost (p u) (p (C.rep u)) + cost (p (C.rep u)) (p (C.rep v)) := by
  obtain ⟨z, hu, hv, ha, hb⟩ := C.star e
  obtain ⟨t, et, ht⟩ := hp z
  have mem (w) (h : G.edge z w) : p w ∈ ({p z, t} : Set H) := ht w h
  refine ⟨?_, (cost_pair (mem _ hu) (mem _ hv) (mem _ hb)).trans
    (cost_pair (mem _ hu) (mem _ ha) (mem _ hb)).symm⟩
  rcases ht u hu with eu | eu <;> rcases ht v hv with ev | ev <;> rw [eu, ev]
  · exact H.loop _
  · exact et
  · exact H.symm et
  exact H.loop _

/-- Along a walk all intermediate corrections cancel. -/
theorem walk {u v : G} (hp : Tight p) (w : Walk u v) :
    push p w.charge + cost (p v) (p (C.rep v)) =
      cost (p u) (p (C.rep u)) + push (p ∘ C.rep) w.charge := by
  induction w with
  | step h => exact (C.step hp (C.epi.hom h)).2
  | join _ _ ih ih' =>
    rw [Walk.charge_join, push_add, push_add, add_assoc, ih', ← add_assoc, ih, add_assoc]

theorem adjust {u : State G} (hp : Tight p) (hu : u.Valid C.o) :
    push p u.charge + cost (p u.pos) (p (C.rep u.pos)) =
      push (p ∘ C.rep) u.charge := by
  obtain ⟨w, hw⟩ := hu
  rw [← hw, C.walk hp, C.inside C.mem, cost_self, zero_add]

/-- Adjacency after collapsing a clique forces adjacency one level down. -/
theorem descend {u v : State G} (hp : Tight p) (hu : u.Valid C.o) (hv : v.Valid C.o)
    (e : (u.map C.q).Adj (v.map C.q)) : (u.map p).Adj (v.map p) := by
  obtain ⟨he, ec⟩ := C.step hp (u := u.pos) (v := v.pos) e.1
  have et : push (p ∘ C.rep) v.charge =
      push (p ∘ C.rep) u.charge + cost (p (C.rep u.pos)) (p (C.rep v.pos)) :=
    congrArg (push (p ∘ C.s)) e.2
  refine ⟨he, ?_⟩
  change push p v.charge = push p u.charge + cost (p u.pos) (p v.pos)
  apply add_right_cancel (b := cost (p v.pos) (p (C.rep v.pos)))
  rw [C.adjust hp hv, et, add_assoc, ec, ← add_assoc, C.adjust hp hu]

end Clique

end

/-! ## Pointed finite graph charts

A chart at a thread collapses every representative of its quotient point
to the same base vertex. We read the charges relative to the distinguished
thread, so two charts with the same centre have identical ranges of states.
-/

section

open Set Function Filter TopologicalSpace Topology

namespace Tower

variable {T : Tower} {A B : Graph} {x : T.Raw}

/-- The projection of the class of a thread to the base graph. -/
def marked (x : T.Raw) (n : ℕ) :=
  {a : T.G n | ∃ y, T.point y = T.point x ∧ (T.read n y).pos = a}

theorem marked_self (x : T.Raw) (n : ℕ) : (T.read n x).pos ∈ marked x n :=
  ⟨x, rfl, rfl⟩

theorem marked_clique {n : ℕ} {a b : T.G n} (ha : a ∈ marked x n)
    (hb : b ∈ marked x n) : (T.G n).edge a b := by
  obtain ⟨u, hu, rfl⟩ := ha
  obtain ⟨v, hv, rfl⟩ := hb
  exact (T.point_eq.mp (hu.trans hv.symm) n).1

theorem marked_pair (x : T.Raw) (n : ℕ) :
    ∃ a b : T.G n, marked x n ⊆ {a, b} := by
  obtain ⟨v, -, h⟩ := State.star (T.tight n) (T.epi n) (T.read (n + 1) x)
  refine ⟨(T.read n x).pos, v.pos, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  have he := h _ (T.point_eq.mp hy.symm _)
  rw [T.read_down, T.read_down] at he
  exact he.imp (congrArg State.pos) (congrArg State.pos)

theorem marked_proj {i j : ℕ} (h : i ≤ j) {a : T.G j} (ha : a ∈ marked x j) :
    T.proj h a ∈ marked x i := by
  obtain ⟨y, hy, rfl⟩ := ha
  exact ⟨y, hy, (T.read_pos h y).symm⟩

/-- A connected epimorphism constant on the marked class. -/
structure Chart (x : T.Raw) (A : Graph) where
  /-- Stage of the chart. -/
  n : ℕ
  /-- Projection on base vertices. -/
  f : T.G n → A
  /-- This projection is a connected epimorphism. -/
  epi : Epi f
  /-- All representatives of the chosen point have the same value. -/
  fixed : ∀ a ∈ marked x n, f a = f (T.read n x).pos

namespace Chart

/-- The marked vertex in the chart. -/
def center (C : Chart x A) := C.f (T.read C.n x).pos

/-- The test of a thread in a chart, using parity relative to the marked thread. -/
def test (C : Chart x A) (u : T.Raw) : State A :=
  ((T.read C.n u).shift (T.read C.n x).charge).map C.f

theorem test_self (C : Chart x A) : C.test x = State.start C.center := by
  refine State.ext ?_ ?_
  · rfl
  change push C.f ((T.read C.n x).charge + (T.read C.n x).charge) = 0
  rw [twice, push_zero]

theorem test_cont (C : Chart x A) : Continuous C.test :=
  (continuous_of_discreteTopology (f := State.map C.f ∘ State.shift (T.read C.n x).charge)).comp
    (T.read_cont C.n)

theorem test_valid (C : Chart x A) (u : T.Raw) : (C.test u).Valid C.center :=
  ((T.read_valid _ u).shift (T.read_valid _ x)).map C.epi

theorem test_onto (C : Chart x A) {s : State A} (hs : s.Valid C.center) :
    ∃ u, C.test u = s := by
  obtain ⟨z, hz, e⟩ := State.Valid.lift (p := C.f) (r := (T.read C.n x).pos) hs C.epi
  obtain ⟨u, hu⟩ := T.realizes (hz.unshift (T.read_valid _ x))
  change T.read C.n u = _ at hu
  exact ⟨u, by rw [test, hu, State.shift_shift, e]⟩

theorem test_adj (C : Chart x A) {u v : T.Raw} (h : T.point u = T.point v) :
    (C.test u).Adj (C.test v) :=
  ((T.point_eq.mp h C.n).shift _).map C.epi

theorem test_factor {C : Chart x A} {D : Chart x B} {g : B → A}
    (h : C.n ≤ D.n) (e : g ∘ D.f = C.f ∘ T.proj h) (u : T.Raw) :
    (D.test u).map g = C.test u := by
  rw [test, ← State.map_comp, e, State.map_comp, State.map_shift,
    T.read_proj h, T.read_charge h]
  rfl

/-- At some sufficiently high level the chart is constant even on the
closed stars around the marked vertices. -/
theorem lock (C : Chart x A) :
    ∃ (m : ℕ) (h : C.n ≤ m), ∀ a ∈ marked x m, ∀ b, (T.G m).edge a b →
      C.f (T.proj h b) = C.center := by
  let P (m : ℕ) (z : T.Raw × T.Raw) :=
    T.point z.1 = T.point x ∧ (T.read m z.1).Adj (T.read m z.2) ∧
      C.f (T.read C.n z.2).pos ≠ C.center
  have hc (m) : IsClosed {z | P m z} := by
    simp only [P, ofPred_and]
    refine (isClosed_eq (T.point_cont.comp continuous_fst) continuous_const).inter
      (IsClosed.inter ?_ ?_)
    · exact (isClosed_discrete {z : State (T.G m) × State (T.G m) | z.1.Adj z.2}).preimage
        (((T.read_cont m).comp continuous_fst).prodMk ((T.read_cont m).comp continuous_snd))
    exact (isClosed_discrete {s : State (T.G C.n) | C.f s.pos ≠ C.center}).preimage
      ((T.read_cont C.n).comp continuous_snd)
  have hd (m) (z) (h : P (m + 1) z) : P m z :=
    ⟨h.1, T.adjacent_earlier (Nat.le_succ m) h.2.1, h.2.2⟩
  by_contra hn
  have bad (i) : ∃ z, P i z := by
    let m := max i C.n
    have h : C.n ≤ m := le_max_right _ _
    have h' : ¬ ∀ a ∈ marked x m, ∀ b, (T.G m).edge a b → C.f (T.proj h b) = C.center :=
      fun k ↦ hn ⟨m, h, k⟩
    push Not at h'
    obtain ⟨_, ⟨u, hu, rfl⟩, b, hb, hb'⟩ := h'
    have e := State.adj_next (x := T.read m u) hb
    obtain ⟨v, hv⟩ := T.realizes (e.valid (T.read_valid m u))
    change T.read m v = _ at hv
    refine ⟨(u, v), hu, T.adjacent_earlier (show i ≤ m from le_max_left _ _) ?_, ?_⟩
    · rw [hv]
      exact e
    change C.f (T.read C.n v).pos ≠ C.center
    rw [← T.read_pos h v, hv]
    exact hb'
  obtain ⟨⟨u, v⟩, h⟩ := choose_nested P hc hd bad
  have he : T.point u = T.point v := T.point_eq.mpr fun n ↦ (h n).2.1
  exact (h 0).2.2 (C.fixed _ ⟨v, he.symm.trans (h 0).1, rfl⟩)

/-- A common target for the trivial charts. -/
def one : Graph := ⟨Unit, inferInstance, fun _ _ ↦ True, fun _ ↦ trivial, fun _ ↦ trivial⟩

/-- Start with the constant chart. -/
def trivialChart (x : T.Raw) : Chart x one where
  n := 0
  f _ := ()
  fixed _ _ := rfl
  epi := by
    refine ⟨fun _ _ _ ↦ trivial, ?_, ?_⟩
    · exact fun _ _ _ ↦ ⟨T.root 0, T.root 0, rfl, rfl, (T.G 0).loop _⟩
    intro a u v _ _
    obtain ⟨w⟩ := (T.conn 0).walk u v
    exact ⟨w, w.inside_univ.mono (fun _ _ ↦ rfl)⟩

/-- A generic tower realizes arbitrary pointed refinements of a chart. -/
theorem lift (C : Chart x A) (h : T.Generic) {g : B → A} (hg : Epi g) {b : B}
    (hb : g b = C.center) : ∃ D : Chart x B, D.center = b ∧ ∀ u, (D.test u).map g = C.test u := by
  obtain ⟨m, hcm, hlock⟩ := C.lock
  obtain ⟨k, hmk, q, hq, eq⟩ := h.above (T.G m).epi_forget
  let M := q '' marked x k
  obtain ⟨a, a', hpair⟩ := marked_pair x k
  have spare : ∀ i j : Fin 3, ∃ r, r ≠ i ∧ r ≠ j := by decide
  obtain ⟨i, hi, hi'⟩ := spare (q a).2 (q a').2
  have hiM : ∀ z : T.G m, (z, i) ∉ M := by
    rintro z ⟨y, hy, he⟩
    rcases hpair hy with h | h
    · exact hi (congrArg Prod.snd (he.symm.trans (congrArg q h)))
    exact hi' (congrArg Prod.snd (he.symm.trans (congrArg q h)))
  let p := C.f ∘ T.proj hcm
  have hp : Epi p := C.epi.comp (T.proj_epi hcm)
  have hstar : ∀ u ∈ M, ∀ v, (T.G m).triple.edge u v → p (Graph.forget v) = g b := by
    rintro _ ⟨u, hu, rfl⟩ v hv
    have e := (T.G m).epi_forget.hom hv
    rw [show Graph.forget (q u) = _ from congrFun eq u] at e
    exact (hlock _ (marked_proj hmk hu) _ e).trans hb.symm
  obtain ⟨D, s, t, hs, ht, em, mark⟩ := Square.pointed hp hg b M hiM hstar
  obtain ⟨l, hkl, r, hr, er⟩ := h k q s hq hs
  have central (u) (hu : u ∈ marked x l) : (t ∘ r) u = b :=
    mark _ ⟨_, marked_proj hkl hu, (congrFun er u).symm⟩
  have e := central _ (marked_self x l)
  let E : Chart x B := ⟨l, t ∘ r, ht.comp hr, fun u hu ↦ (central u hu).trans e.symm⟩
  refine ⟨E, e, test_factor (hcm.trans (hmk.trans hkl)) ?_⟩
  change g ∘ (t ∘ r) = C.f ∘ T.proj _
  rw [← comp_assoc, ← em, comp_assoc, er, comp_assoc p, ← comp_assoc Graph.forget, eq,
    ← T.proj_trans, T.proj_trans hcm, ← comp_assoc]

end Chart
end Tower

end

/-! ## Homogeneity of the quotient of the charged limit

One can refine a pair of matching centred charts so that the new
tests separate at a prescribed level on both sides. Iterating gives
a homeomorphism between the two marked spaces.
-/

section

open Set Function Filter TopologicalSpace Topology

namespace Tower

variable {T : Tower} {x y : T.Raw}

/-- A separating refinement retains the old tests and turns adjacency
of the new tests into adjacency at a prescribed earlier level. -/
theorem Chart.separate {A : Graph} (C : Chart x A) (j : ℕ) :
    ∃ (B : Graph) (D : Chart x B) (g : B → A), Epi g ∧ g D.center = C.center ∧
      (∀ u, (D.test u).map g = C.test u) ∧
      ∀ u v, (D.test u).Adj (D.test v) → (T.read j u).Adj (T.read j v) := by
  let n := max C.n j
  let K : Clique (T.G (n + 1)) :=
    ⟨marked x (n + 1), (T.read (n + 1) x).pos, marked_self x _, fun _ _ ↦ marked_clique⟩
  have h : C.n ≤ n + 1 := Nat.le_succ_of_le (le_max_left _ _)
  let f := C.f ∘ T.proj h
  have fix (a) (ha : a ∈ K.M) : f a = f K.o :=
    (C.fixed _ (marked_proj h ha)).trans (C.fixed _ (marked_proj h K.mem)).symm
  obtain ⟨hg, eq⟩ := K.factor (C.epi.comp (T.proj_epi h)) fix
  let D : Chart x K.graph := ⟨n + 1, K.q, K.epi, by
    intro a ha
    apply Subtype.ext
    exact (K.inside ha).trans (K.inside K.mem).symm⟩
  refine ⟨K.graph, D, f ∘ K.s, hg, ?_, Chart.test_factor h eq, ?_⟩
  · exact (congrFun eq K.o).trans (C.fixed _ (marked_proj h K.mem))
  intro u v e
  have ht := K.descend (T.tight n) ((T.read_valid _ u).shift (T.read_valid _ x))
    ((T.read_valid _ v).shift (T.read_valid _ x)) e
  rw [State.map_shift, State.map_shift, T.read_down, T.read_down] at ht
  have hu := ht.shift (push (T.down n) (T.read (n + 1) x).charge)
  rw [State.shift_shift, State.shift_shift] at hu
  exact T.adjacent_earlier (le_max_right _ _) hu

/-- A pair of charts based at two given representatives, with a common centre. -/
structure Match (x y : T.Raw) where
  /-- The common target. -/
  A : Graph
  /-- Chart at the first point. -/
  left : Chart x A
  /-- Chart at the second point. -/
  right : Chart y A
  /-- Agreement at the centres. -/
  centered : left.center = right.center

namespace Match

/-- Exchange the marked points. -/
def swap (M : Match x y) : Match y x :=
  ⟨M.A, M.right, M.left, M.centered.symm⟩

/-- Equality of the two tests. -/
def rel (M : Match x y) (u v : T.Raw) := M.left.test u = M.right.test v

theorem marked (M : Match x y) : M.rel x y := by
  rw [rel, M.left.test_self, M.right.test_self, M.centered]

theorem total (M : Match x y) (u : T.Raw) : ∃ v, M.rel u v := by
  obtain ⟨v, hv⟩ := M.right.test_onto (M.centered ▸ M.left.test_valid u)
  exact ⟨v, hv.symm⟩

/-- The first component is separated at level n. -/
def Separates (M : Match x y) (n : ℕ) : Prop :=
  ∀ ⦃a b u v⦄, M.rel a u → M.rel b v → T.point u = T.point v →
    (T.read n a).Adj (T.read n b)

/-- Refine the first component and lift on the other side. -/
theorem split (M : Match x y) (h : T.Generic) (n : ℕ) :
    ∃ N : Match x y, (∀ a b, N.rel a b → M.rel a b) ∧ N.Separates n := by
  obtain ⟨B, D, g, hg, e, ht, hs⟩ := M.left.separate n
  obtain ⟨E, hE, hu⟩ := M.right.lift h hg (e.trans M.centered)
  refine ⟨⟨B, D, E, hE.symm⟩, ?_, ?_⟩
  · intro a b hab
    exact (ht a).symm.trans ((congrArg (State.map g) hab).trans (hu b))
  intro a b u v ha hb huv
  apply hs a b
  rw [show D.test a = E.test u from ha, show D.test b = E.test v from hb]
  exact E.test_adj huv

/-- Refine both charts, separating on both sides. -/
theorem refine_both (M : Match x y) (h : T.Generic) (n : ℕ) :
    ∃ N : Match x y, (∀ a b, N.rel a b → M.rel a b) ∧ N.Separates n ∧ N.swap.Separates n := by
  obtain ⟨L, hl, ls⟩ := M.split h n
  obtain ⟨R, hr, rs⟩ := L.swap.split h n
  have k (a b) (hab : R.swap.rel a b) : L.rel a b := Eq.symm (hr b a (Eq.symm hab))
  exact ⟨R.swap, fun a b e ↦ hl a b (k a b e), fun _ _ _ _ e e' ↦ ls (k _ _ e) (k _ _ e'), rs⟩

end Match

/-- The generic tower gives a homogeneous curve. -/
theorem Generic.homogeneous (h : T.Generic) (p q : T.Space) :
    ∃ e : T.Space ≃ₜ T.Space, e p = q := by
  obtain ⟨x, rfl⟩ := T.point_surj p
  obtain ⟨y, rfl⟩ := T.point_surj q
  let M : Match x y := ⟨Chart.one, Chart.trivialChart x, Chart.trivialChart y, rfl⟩
  obtain ⟨s, -, hs⟩ := choose_steps (A := fun _ ↦ Match x y)
    (fun n L N ↦ (∀ a b, N.rel a b → L.rel a b) ∧ N.Separates n ∧ N.swap.Separates n)
    (fun n L ↦ L.refine_both h n) M
  let R (a b : T.Raw) := ∀ n, (s n).rel a b
  have hc : IsClosed {z : T.Raw × T.Raw | R z.1 z.2} := by
    simp only [R, ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_eq
      ((s n).left.test_cont.comp continuous_fst) ((s n).right.test_cont.comp continuous_snd)
  have hl (a) : ∃ b, R a b :=
    choose_nested (fun n b ↦ (s n).rel a b)
      (fun n ↦ isClosed_eq continuous_const (s n).right.test_cont)
      (fun n ↦ (hs n).1 a) (fun n ↦ (s n).total a)
  have hr (b) : ∃ a, R a b :=
    choose_nested (fun n a ↦ (s n).rel a b)
      (fun n ↦ isClosed_eq (s n).left.test_cont continuous_const)
      (fun n a ↦ (hs n).1 a b) (fun n ↦ ((s n).swap.total b).imp fun _ ↦ Eq.symm)
  have he : ∀ ⦃a a' b b'⦄, R a b → R a' b' → (T.point a = T.point a' ↔ T.point b = T.point b') := by
    intro a a' b b' hab hab'
    exact ⟨fun e ↦ T.point_eq.mpr fun n ↦ (hs n).2.2 (Eq.symm (hab _)) (Eq.symm (hab' _)) e,
      fun e ↦ T.point_eq.mpr fun n ↦ (hs n).2.1 (hab _) (hab' _) e⟩
  obtain ⟨e, he⟩ := homeo_of_relation (R := R) hc T.point_cont T.point_cont
    T.point_surj T.point_surj hl hr he
  exact ⟨e, he (fun n ↦ (s n).marked)⟩

end Tower

end

end TopologyByExample.PrajsCurve
