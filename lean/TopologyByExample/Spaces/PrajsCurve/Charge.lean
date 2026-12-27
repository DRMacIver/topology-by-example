/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ZMod.Basic
public import TopologyByExample.Spaces.PrajsCurve.Graph
import Mathlib.SetTheory.Cardinal.NatCard
import Mathlib.Tactic.Abel

/-!
# Walks with prescribed parities

Record the parity of traversals of edges through all symmetric binary
tests vanishing on the diagonal. We can refine a walk traversing every
edge so that it still traverses every edge upstairs and has any given
charge consistent with its projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PrajsCurve

/-! ## Parity charges of walks

Each directed step records the value of every undirected mod-two test.
Composition with maps of vertices makes these coordinates functorial.
A walk over a single edge has the projected charge of its endpoints.
-/

section

open Set Function

/-- An undirected bit test. Values away from edges will be immaterial. -/
structure Test (G : Graph) where
  /-- Values on pairs of vertices. -/
  val : G → G → ZMod 2
  /-- Traversing a step backwards has the same value. -/
  symm : ∀ a b, val a b = val b a
  /-- A stationary step contributes zero. -/
  loop : ∀ a, val a a = 0

variable {G H K : Graph}

instance : Finite (Test G) :=
  Finite.of_injective Test.val (by
    rintro ⟨a, _, _⟩ ⟨b, _, _⟩ h
    cases h
    rfl)

/-- A vector of parities indexed by all tests. -/
abbrev Charge (G : Graph) := Test G → ZMod 2

/-- Charge contributed by one step. -/
def cost (x y : G) : Charge G := fun f ↦ f.val x y

/-- Pull a test back along any vertex map. -/
def Test.pull (f : Test H) (p : G → H) : Test G where
  val x y := f.val (p x) (p y)
  symm _ _ := f.symm _ _
  loop _ := f.loop _

/-- Push a charge forward along any vertex map. -/
def push (p : G → H) (c : Charge G) : Charge H := fun f ↦ c (f.pull p)

theorem twice (x : Charge G) : x + x = 0 := by
  funext f
  change x f + x f = 0
  rw [← two_mul, show (2 : ZMod 2) = 0 from by decide, zero_mul]

theorem cancelR (x y : Charge G) : x + y + y = x := by
  rw [add_assoc, twice, add_zero]

theorem cancelL (x y : Charge G) : x + (x + y) = y := by
  rw [← add_assoc, twice, zero_add]

theorem cancelMiddle (x y : Charge G) : x + y + x = y := by
  rw [add_comm x y, cancelR]

theorem cancelFour (x y z : Charge G) : x + y + (y + z) = x + z := by
  rw [← add_assoc, cancelR]

theorem cancelPair (x y z : Charge G) : x + z + (y + z) = x + y := by
  rw [add_comm y z, cancelFour]

theorem cost_symm (x y : G) : cost x y = cost y x :=
  funext fun f ↦ f.symm x y

theorem cost_self (x : G) : cost x x = 0 :=
  funext fun f ↦ f.loop x

theorem push_cost (p : G → H) (x y : G) : push p (cost x y) = cost (p x) (p y) := rfl

theorem push_zero (p : G → H) : push p 0 = 0 := rfl

theorem push_add (p : G → H) (x y : Charge G) : push p (x + y) = push p x + push p y := rfl

theorem push_comp (p : G → H) (q : H → K) (x : Charge G) :
    push (q ∘ p) x = push q (push p x) := rfl

theorem push_id (x : Charge G) : push id x = x := rfl

/-- On two vertices, any intermediate stop cancels. -/
theorem cost_pair {a b x y z : G} (hx : x ∈ ({a, b} : Set G)) (hy : y ∈ ({a, b} : Set G))
    (hz : z ∈ ({a, b} : Set G)) : cost x y + cost y z = cost x z := by
  have h : x = y ∨ y = z ∨ x = z := by
    simp only [mem_insert_iff, mem_singleton_iff] at hx hy hz
    grind
  rcases h with rfl | rfl | rfl
  · rw [cost_self, zero_add]
  · rw [cost_self, add_zero]
  rw [cost_symm y x, twice, cost_self]

namespace Walk

variable {x y z : G}

/-- Total charge of a walk. -/
def charge {x y : G} (w : Walk x y) : Charge G :=
  match w with
  | .step _ => cost x y
  | .join u v => u.charge + v.charge

theorem charge_step (h : G.edge x y) : (step h).charge = cost x y := rfl

theorem charge_stay (x : G) : (stay x).charge = 0 := cost_self _

theorem charge_join (u : Walk x y) (v : Walk y z) :
    (u.join v).charge = u.charge + v.charge := rfl

theorem charge_rev (w : Walk x y) : w.rev.charge = w.charge := by
  induction w with
  | step => exact cost_symm _ _
  | join u v hu hv =>
    change v.rev.charge + u.rev.charge = u.charge + v.charge
    rw [hv, hu, add_comm]

theorem charge_map (w : Walk x y) (p : G → H)
    (hp : ∀ ⦃a b⦄, G.edge a b → H.edge (p a) (p b)) :
    (w.map p hp).charge = push p w.charge := by
  induction w with
  | step => rfl
  | join u v hu hv =>
    change (u.map p hp).charge + (v.map p hp).charge = push p (u.charge + v.charge)
    rw [hu, hv, push_add]

theorem Inside.charge_pair {w : Walk x y} {p : G → H} {a b : H}
    (h : w.Inside (p ⁻¹' ({a, b} : Set H))) : push p w.charge = cost (p x) (p y) := by
  induction w with
  | step => rfl
  | join u v hu hv =>
    rw [charge_join, push_add, hu h.1, hv h.2]
    exact cost_pair (a := a) (b := b) h.1.left h.1.right h.2.right

theorem Inside.charge_const {w : Walk x y} {p : G → H} {a : H}
    (h : w.Inside {u | p u = a}) : push p w.charge = 0 := by
  have e : p x = a := h.left
  have f : p y = a := h.right
  rw [(h.mono (show {u | p u = a} ⊆ p ⁻¹' ({a, a} : Set H)
    from fun _ h ↦ Or.inl h)).charge_pair, e, f, cost_self]

/-- Adding a return along the same path leaves the parity of a loop unchanged. -/
theorem conjugate (v : Walk x y) (w : Walk y y) :
    ((v.join w).join v.rev).charge = w.charge := by
  rw [charge_join, charge_join, charge_rev, cancelMiddle]

end Walk

/-- Lift the parity of a walk with prescribed endpoints, allowing arbitrary
travel inside each vertex fibre. -/
theorem Epi.lift_charge {p : G → H} (hp : Epi p) {a b : H} (w : Walk a b)
    {x y : G} (hx : p x = a) (hy : p y = b) :
    ∃ u : Walk x y, push p u.charge = w.charge := by
  induction w generalizing x y with
  | @step a b h =>
    have hs := hp.preimage (Linked.pair h)
    obtain ⟨u, hu⟩ := hs (x := x) (y := y) (Or.inl hx) (Or.inr hy)
    exact ⟨u, by rw [hu.charge_pair, hx, hy, Walk.charge_step]⟩
  | @join a b c u v hu hv =>
    obtain ⟨z, hz⟩ := hp.surj b
    obtain ⟨r, hr⟩ := hu hx hz
    obtain ⟨s, hs⟩ := hv hz hy
    exact ⟨r.join s, by rw [Walk.charge_join, push_add, hr, hs, Walk.charge_join]⟩

end

/-! ## Finite covers by charged states

A state retains a vertex and the parity of a walk to it. Each edge has a
unique lift with specified starting state. The closed-star condition passes
from the underlying graphs to these covers.
-/

section

open Set Function

/-- A vertex together with all the mod-two tests of a walk ending there. -/
@[ext]
structure State (G : Graph) where
  /-- Endpoint in the base graph. -/
  pos : G
  /-- Accumulated charge. -/
  charge : Charge G

variable {G H K : Graph}

namespace State

instance : Finite (State G) :=
  Finite.of_injective (fun x ↦ (x.pos, x.charge)) (fun _ _ h ↦
    State.ext (congrArg Prod.fst h) (congrArg Prod.snd h))

/-- The state has a walk from a given root. -/
def Valid (r : G) (x : State G) : Prop := ∃ w : Walk r x.pos, w.charge = x.charge

/-- Adjacency in the covering graph. -/
def Adj (x y : State G) : Prop :=
  G.edge x.pos y.pos ∧ y.charge = x.charge + cost x.pos y.pos

/-- Transport a state along a map of vertices. -/
def map (p : G → H) (x : State G) : State H := ⟨p x.pos, push p x.charge⟩

/-- Translate all charges by one vector. -/
def shift (t : Charge G) (x : State G) : State G := ⟨x.pos, x.charge + t⟩

/-- The zero state at a root. -/
def start (r : G) : State G := ⟨r, 0⟩

/-- The state reached by one step. -/
def next (x : State G) (v : G) : State G := ⟨v, x.charge + cost x.pos v⟩

theorem valid_start (r : G) : Valid r (start r) := ⟨Walk.stay r, Walk.charge_stay _⟩

theorem adj_self (x : State G) : Adj x x :=
  ⟨G.loop _, by rw [cost_self, add_zero]⟩

theorem adj_next {x : State G} {v : G} (h : G.edge x.pos v) : Adj x (x.next v) :=
  ⟨h, rfl⟩

theorem map_comp (p : G → H) (q : H → K) (x : State G) :
    map (q ∘ p) x = map q (map p x) := rfl

theorem map_id (x : State G) : map id x = x := rfl

theorem shift_shift (t : Charge G) (x : State G) : shift t (shift t x) = x :=
  State.ext rfl (cancelR _ _)

theorem map_shift (p : G → H) (t : Charge G) (x : State G) :
    map p (shift t x) = shift (push p t) (map p x) := rfl

variable {x y z : State G} {p : G → H} {r : G}

theorem Adj.symm (h : Adj x y) : Adj y x :=
  ⟨G.symm h.1, by rw [h.2, cost_symm y.pos, cancelR]⟩

theorem Adj.map (h : Adj x y) (hp : Epi p) : Adj (map p x) (map p y) :=
  ⟨hp.hom h.1, congrArg (push p) h.2⟩

theorem Adj.shift (h : Adj x y) (t : Charge G) : Adj (shift t x) (shift t y) := by
  refine ⟨h.1, ?_⟩
  change y.charge + t = x.charge + t + cost x.pos y.pos
  rw [h.2, add_right_comm]

theorem Adj.valid (h : Adj x y) (hx : Valid r x) : Valid r y := by
  obtain ⟨w, hw⟩ := hx
  exact ⟨w.join (.step h.1), by rw [Walk.charge_join, Walk.charge_step, hw, h.2]⟩

theorem Valid.map (h : Valid r x) (hp : Epi p) : Valid (p r) (x.map p) := by
  obtain ⟨w, hw⟩ := h
  exact ⟨w.map p hp.hom, (w.charge_map p hp.hom).trans (congrArg (push p) hw)⟩

theorem Valid.shift (h : Valid r y) (hx : Valid r x) :
    Valid x.pos (y.shift x.charge) := by
  obtain ⟨w, hw⟩ := h
  obtain ⟨u, hu⟩ := hx
  exact ⟨u.rev.join w, by
    change u.rev.charge + w.charge = y.charge + x.charge
    rw [Walk.charge_rev, hu, hw, add_comm]⟩

theorem Valid.unshift (h : Valid x.pos y) (hx : Valid r x) :
    Valid r (y.shift x.charge) := by
  obtain ⟨w, hw⟩ := h
  obtain ⟨u, hu⟩ := hx
  exact ⟨u.join w, by
    change u.charge + w.charge = y.charge + x.charge
    rw [hu, hw, add_comm]⟩

theorem Valid.lift {z : State H} (h : Valid (p r) z) (hp : Epi p) :
    ∃ x : State G, Valid r x ∧ x.map p = z := by
  obtain ⟨w, hw⟩ := h
  obtain ⟨x, hx⟩ := hp.surj z.pos
  obtain ⟨u, hu⟩ := hp.lift_charge w (x := r) rfl hx
  exact ⟨⟨x, u.charge⟩, ⟨u, rfl⟩, State.ext hx (hu.trans hw)⟩

/-- All lifts of the neighbors of a given state project to at most two states. -/
theorem star (h : Tight p) (hp : Epi p) (x : State G) :
    ∃ y, Adj (x.map p) y ∧ ∀ z, Adj x z → z.map p = x.map p ∨ z.map p = y := by
  obtain ⟨v, he, hs⟩ := h x.pos
  refine ⟨(x.map p).next v, adj_next he, fun z hz ↦ ?_⟩
  have e := (hz.map hp).2
  rcases hs _ hz.1 with h | h
  · have h' : (z.map p).pos = (x.map p).pos := h
    exact .inl (State.ext h' (by rw [e, h', cost_self, add_zero]))
  have h' : (z.map p).pos = v := h
  exact .inr (State.ext h' (by rw [e, h']; rfl))

theorem two_steps (h : Tight p) (hp : Epi p) (hx : Adj y x) (hz : Adj y z) :
    Adj (x.map p) (z.map p) := by
  obtain ⟨w, hw, hh⟩ := star h hp y
  rcases hh _ hx with e | e <;> rcases hh _ hz with d | d <;> rw [e, d]
  · exact adj_self _
  · exact hw
  · exact hw.symm
  exact adj_self _

end State

end

/-! ## Refining full walks

Each step downstairs is replaced by a walk covering every edge over it.
These replacements allow insertion of any loop over one edge without changing
the possible time intervals for the refinement.
-/

section

open Set Function

variable {G H : Graph} {p : H → G}

namespace Walk

variable {S : Set G} {x y : G}

theorem exists_rich (hs : Linked S) (hx : x ∈ S) (hy : y ∈ S) :
    ∃ w : Walk x y, w.Inside S ∧ w.Rich S := by
  let E := {e : G × G | e.1 ∈ S ∧ e.2 ∈ S ∧ G.edge e.1 e.2}
  suffices ∀ A : Set (G × G), A ⊆ E →
      ∃ w : Walk x y, w.Inside S ∧ ∀ e ∈ A, w.Hits e.1 e.2 by
    obtain ⟨w, hw, h⟩ := this E Subset.rfl
    exact ⟨w, hw, fun u hu v hv he ↦ h (u, v) ⟨hu, hv, he⟩⟩
  intro A
  induction A, A.toFinite using Set.Finite.induction_on with
  | empty =>
    obtain ⟨w, hw⟩ := hs hx hy
    exact fun _ ↦ ⟨w, hw, fun _ h ↦ (notMem_empty _ h).elim⟩
  | @insert e A _ _ ih =>
    intro ha
    obtain ⟨hu, hv, he⟩ := ha (mem_insert e A)
    obtain ⟨w, hw, h⟩ := ih ((subset_insert _ _).trans ha)
    obtain ⟨s, hs'⟩ := hs hx hu
    obtain ⟨t, ht⟩ := hs hv hx
    refine ⟨((s.join (.step he)).join t).join w, ⟨⟨⟨hs', hu, hv⟩, ht⟩, hw⟩, ?_⟩
    rintro z (rfl | hz)
    · exact .inl (.inl (.inr ⟨rfl, rfl⟩))
    exact .inr (h z hz)

theorem full_charge (h : G.Connected) (u : Walk x y) :
    ∃ v : Walk x y, v.Full ∧ v.charge = u.charge := by
  obtain ⟨w, -, hw⟩ := exists_rich h (mem_univ x) (mem_univ x)
  refine ⟨(w.join w.rev).join u, fun a b e ↦ .inl (.inl (hw.full a b e)), ?_⟩
  rw [charge_join, charge_join, charge_rev, twice, zero_add]

end Walk

/-- A refinement of a parenthesized walk. At a single step the replacement
traverses all edges above the step and no others. -/
inductive Expands (p : H → G) :
    {a b : G} → Walk a b → {x y : H} → Walk x y → Prop where
  /-- Replace one step. -/
  | step {a b} (e : G.edge a b) {x y} {w : Walk x y} (hx : p x = a) (hy : p y = b)
      (inside : w.Inside (p ⁻¹' {a, b})) (rich : w.Rich (p ⁻¹' {a, b})) :
      Expands p (.step e) w
  /-- Concatenate replacements respecting the original parentheses. -/
  | join {a b c x y z} {u : Walk a b} {v : Walk b c} {w : Walk x y} {t : Walk y z}
      (left : Expands p u w) (right : Expands p v t) :
      Expands p (u.join v) (w.join t)

namespace Expands

variable {a b c : G} {x y : H} {u : Walk a b} {w : Walk x y}

theorem left (h : Expands p u w) : p x = a := by
  induction h with
  | step _ hx => exact hx
  | join _ _ ih _ => exact ih

theorem right (h : Expands p u w) : p y = b := by
  induction h with
  | step _ _ hy => exact hy
  | join _ _ _ ih => exact ih

theorem charge (h : Expands p u w) : push p w.charge = u.charge := by
  induction h with
  | step _ hx hy hi => rw [hi.charge_pair, hx, hy, Walk.charge_step]
  | join _ _ ih ih' => rw [Walk.charge_join, push_add, ih, ih', Walk.charge_join]

theorem hits (h : Expands p u w) {i j : H} (he : H.edge i j)
    (hh : u.Hits (p i) (p j)) : w.Hits i j := by
  induction h with
  | step _ _ _ _ hr => exact hr i (Or.inl hh.1.symm) j (Or.inr hh.2.symm) he
  | join _ _ ih ih' => exact (show _ ∨ _ from hh).imp ih ih'

theorem full (h : Expands p u w) (hp : Epi p) (hu : u.Full) : w.Full :=
  fun _ _ he ↦ h.hits he (hu _ _ (hp.hom he))

theorem exists_walk (hp : Epi p) (u : Walk a b) (hx : p x = a) (hy : p y = b) :
    ∃ w : Walk x y, Expands p u w := by
  induction u generalizing x y with
  | step e =>
    have hs := hp.preimage (Linked.pair e)
    obtain ⟨w, hi, hr⟩ := Walk.exists_rich hs (x := x) (y := y) (Or.inl hx) (Or.inr hy)
    exact ⟨w, .step e hx hy hi hr⟩
  | @join a b c _ _ ih ih' =>
    obtain ⟨z, hz⟩ := hp.surj b
    obtain ⟨w, hw⟩ := ih hx hz
    obtain ⟨v, hv⟩ := ih' hz hy
    exact ⟨w.join v, .join hw hv⟩

theorem add_loop (h : Expands p u w) (hp : Epi p) {i j : G} {z : H} (v : Walk z z)
    (hv : v.Inside (p ⁻¹' {i, j})) (hh : u.Hits i j) :
    ∃ w' : Walk x y, Expands p u w' ∧ w'.charge = w.charge + v.charge := by
  induction h with
  | @step a b he x y w hx hy hi hr =>
    obtain ⟨rfl, rfl⟩ := (show a = i ∧ b = j from hh)
    obtain ⟨s, hs⟩ := (hp.preimage (Linked.pair he)) hi.left hv.left
    refine ⟨((s.join v).join s.rev).join w, .step he hx hy
      ⟨⟨⟨hs, hv⟩, hs.rev⟩, hi⟩ (fun u hu t ht e ↦ .inr (hr u hu t ht e)), ?_⟩
    rw [Walk.charge_join, Walk.conjugate, add_comm]
  | @join _ _ _ _ _ _ _ _ w t hw ht ih ih' =>
    rcases hh with h | h
    · obtain ⟨w', hw', he⟩ := ih h
      refine ⟨w'.join t, .join hw' ht, ?_⟩
      rw [Walk.charge_join, he, Walk.charge_join, add_right_comm]
    obtain ⟨t', ht', he⟩ := ih' h
    refine ⟨w.join t', .join hw ht', ?_⟩
    rw [Walk.charge_join, he, Walk.charge_join, add_assoc]

end Expands

end

/-! ## Realizing a prescribed parity in the refinement

Choose one lifted route over every edge and a route from each vertex to the
section inside its fibre. The discrepancy between a walk and the corresponding
section routes splits into loops, one per step, each over just one edge.
This permits realization of any prescribed compatible charge.
-/

section

open Set Function

variable {G H : Graph} {p : H → G}

/-- Reference choices for transporting parities through a graph epimorphism. -/
structure Routes (p : H → G) where
  /-- One chosen vertex upstairs at each vertex downstairs. -/
  pick : G → H
  /-- The choices are over the specified vertices. -/
  section_eq : ∀ a, p (pick a) = a
  /-- A path to the chosen representative of each fibre. -/
  toPick : ∀ x, Walk x (pick (p x))
  /-- The path stays over this one vertex. -/
  inside : ∀ x, (toPick x).Inside {z | p z = p x}
  /-- Reference charges for each pair downstairs. -/
  route : G → G → Charge H
  /-- Orientation does not affect the reference charge. -/
  symm : ∀ a b, route a b = route b a
  /-- Stationary steps have zero charge. -/
  loop : ∀ a, route a a = 0
  /-- A reference charge is realized by a walk above that edge. -/
  realize : ∀ ⦃a b⦄, G.edge a b →
    ∃ w : Walk (pick a) (pick b), w.Inside (p ⁻¹' {a, b}) ∧ w.charge = route a b

namespace Routes

theorem exists_routes (hp : Epi p) : Nonempty (Routes p) := by
  classical
  choose s hs using hp.surj
  choose d hd using fun x ↦ hp.fiber (p x) (x := x) rfl (hs _)
  have over (a b) (e : G.edge a b) :
      ∃ w : Walk (s a) (s b), w.Inside (p ⁻¹' {a, b}) :=
    hp.preimage (Linked.pair e) (Or.inl (hs a)) (Or.inr (hs b))
  let f := Finite.equivFin G
  let L (a b : G) := if h : G.edge a b then (over a b h).choose.charge else 0
  let R (a b : G) := if a = b then 0 else if f a < f b then L a b else L b a
  refine ⟨⟨s, hs, d, hd, R, ?_, ?_, ?_⟩⟩
  · intro a b
    by_cases h : a = b
    · rw [h]
    rcases (f.injective.ne h).lt_or_gt with e | e
    · simp only [R, ite_eq_right h, ite_eq_right (Ne.symm h), ite_eq_left e, ite_eq_right e.not_gt]
    simp only [R, ite_eq_right h, ite_eq_right (Ne.symm h), ite_eq_left e, ite_eq_right e.not_gt]
  · intro a
    exact ite_eq_left rfl
  intro a b e
  by_cases h : a = b
  · subst b
    exact ⟨Walk.stay _, Walk.inside_stay (Or.inl (hs a)), (Walk.charge_stay _).trans
      (ite_eq_left rfl).symm⟩
  by_cases h' : f a < f b
  · refine ⟨(over a b e).choose, (over a b e).choose_spec, ?_⟩
    simp only [R, ite_eq_right h, ite_eq_left h', L, dite_eq_left e]
  refine ⟨(over b a (G.symm e)).choose.rev, ?_, ?_⟩
  · apply (over b a (G.symm e)).choose_spec.rev.mono
    exact preimage_mono (Set.pair_comm b a).subset
  simp only [R, ite_eq_right h, ite_eq_right h', L, dite_eq_left (G.symm e), Walk.charge_rev]

variable (R : Routes p) {x y z : H}

/-- Evaluate a charge on the chosen routes over its steps. -/
def lift (c : Charge G) : Charge H :=
  fun f ↦ c ⟨fun a b ↦ R.route a b f,
    fun a b ↦ congrFun (R.symm a b) f, fun a ↦ congrFun (R.loop a) f⟩

theorem lift_add (c d : Charge G) : R.lift (c + d) = R.lift c + R.lift d := rfl

theorem lift_cost (a b : G) : R.lift (cost a b) = R.route a b := rfl

/-- The correction for a walk, after accounting for its projection and
the routes from the endpoints to their chosen representatives. -/
def err (w : Walk x y) : Charge H :=
  w.charge + ((R.toPick x).charge + (R.toPick y).charge + R.lift (push p w.charge))

theorem err_join (u : Walk x y) (v : Walk y z) :
    R.err (u.join v) = R.err u + R.err v := by
  simp only [err, Walk.charge_join, push_add, lift_add]
  calc
    _ = u.charge + v.charge +
        ((R.toPick x).charge + (R.toPick y).charge +
          ((R.toPick y).charge + (R.toPick z).charge) +
          (R.lift (push p u.charge) + R.lift (push p v.charge))) := by rw [cancelFour]
    _ = _ := by abel

theorem err_step (hp : Epi p) (h : H.edge x y) :
    ∃ l : Walk x x, l.Inside (p ⁻¹' {p x, p y}) ∧ l.charge = R.err (.step h) := by
  obtain ⟨k, hk, he⟩ := R.realize (hp.hom h)
  refine ⟨(((Walk.step h).join (R.toPick y)).join k.rev).join (R.toPick x).rev,
    ⟨⟨⟨⟨Or.inl rfl, Or.inr rfl⟩, (R.inside y).mono (fun _ h ↦ Or.inr h)⟩,
      hk.rev⟩, (R.inside x).rev.mono (fun _ h ↦ Or.inl h)⟩, ?_⟩
  simp only [err, Walk.charge_join, Walk.charge_rev, he, Walk.charge_step, push_cost,
    lift_cost]
  abel

theorem add_err (hp : Epi p) {a b : G} {u : Walk a b} (hu : u.Full)
    {s t : H} {w : Walk s t} (hw : Expands p u w) (v : Walk x y) :
    ∃ w' : Walk s t, Expands p u w' ∧ w'.charge = w.charge + R.err v := by
  induction v generalizing w with
  | step h =>
    obtain ⟨l, hl, e⟩ := R.err_step hp h
    rw [← e]
    exact hw.add_loop hp l hl (hu _ _ (hp.hom h))
  | join v v' ih ih' =>
    obtain ⟨z, hz, he⟩ := ih hw
    obtain ⟨k, hk, hk'⟩ := ih' hz
    exact ⟨k, hk, by rw [hk', he, err_join, add_assoc]⟩

end Routes

/-- Full walks lift by refinement with any compatible attainable charge,
even when many different edges project to the same edge. -/
theorem Expands.prescribe (hp : Epi p) {a b : G} {u : Walk a b} (hu : u.Full)
    {s t : H} (hs : p s = a) (ht : p t = b) (v : Walk s t)
    (hv : push p v.charge = u.charge) :
    ∃ w : Walk s t, Expands p u w ∧ w.charge = v.charge := by
  obtain ⟨R⟩ := Routes.exists_routes hp
  obtain ⟨w, hw⟩ := exists_walk hp u hs ht
  obtain ⟨w', hw', he⟩ := R.add_err hp hu hw w
  obtain ⟨z, hz, he'⟩ := R.add_err hp hu hw' v
  refine ⟨z, hz, ?_⟩
  rw [he', he, Routes.err, Routes.err, hw.charge, hv, cancelL]
  rw [← add_assoc, cancelMiddle]

end

end TopologyByExample.PrajsCurve
