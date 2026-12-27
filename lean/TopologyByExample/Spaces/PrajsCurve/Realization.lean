/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Spaces.PrajsCurve.Charge
import TopologyByExample.Theorems.ShoreSets.Quotient

/-!
# A compact metrizable quotient of the space of charged threads

Collapse adjacent threads in the charged limit. We will obtain paths
and homeomorphisms on the quotient by descending compact relations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PrajsCurve

/-! ## Threads of valid states

An inverse limit of the finite covering graphs is a compact zero-dimensional
space. Coordinatewise adjacency is a closed equivalence relation because each
star projects inside an edge.
-/

section

open Set Function Filter TopologicalSpace Topology

/-- Ordinary dependent choice for a sequence of relations. -/
theorem choose_steps {A : ℕ → Type*} (P : ∀ i, A i → A (i + 1) → Prop)
    (h : ∀ i x, ∃ y, P i x y) (a : A 0) :
    ∃ z : ∀ i, A i, z 0 = a ∧ ∀ i, P i (z i) (z (i + 1)) := by
  choose s hs using h
  exact ⟨Nat.rec (motive := A) a s, rfl, fun i ↦ hs i _⟩

/-- Any chosen vertex in an inverse sequence of surjections occurs on a thread. -/
theorem choose_thread {A : ℕ → Type*} (p : ∀ i, A (i + 1) → A i)
    (h : ∀ i, Surjective (p i)) (n : ℕ) (x : A n) :
    ∃ z : ∀ i, A i, z n = x ∧ ∀ i, p i (z (i + 1)) = z i := by
  induction n generalizing A with
  | zero => exact choose_steps (fun i a b ↦ p i b = a) h x
  | succ n ih =>
    obtain ⟨z, hz, hs⟩ := ih (A := fun i ↦ A (i + 1)) (fun i ↦ p (i + 1)) (fun i ↦ h _) x
    let w : ∀ i, A i
      | 0 => p 0 (z 0)
      | i + 1 => z i
    exact ⟨w, hz, fun i ↦ by cases i with
      | zero => rfl
      | succ i => exact hs i⟩

/-- A compactness principle for decreasing closed conditions. -/
theorem choose_nested {X : Type*} [TopologicalSpace X] [CompactSpace X]
    (P : ℕ → X → Prop) (hc : ∀ n, IsClosed {x | P n x})
    (hd : ∀ n x, P (n + 1) x → P n x) (hn : ∀ n, ∃ x, P n x) :
    ∃ x, ∀ n, P n x := by
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ {x | P n x}) (fun n x h ↦ hd n x h) hn (hc 0).isCompact hc
  exact ⟨x, mem_iInter.mp hx⟩

instance (G : Graph) : TopologicalSpace (State G) := ⊥

instance (G : Graph) : DiscreteTopology (State G) := ⟨rfl⟩

namespace Tower

variable (T : Tower)

/-- The product of all finite sets of states. -/
abbrev Ambient := ∀ n, State (T.G n)

/-- Compatible threads of valid charges. -/
def threads : Set T.Ambient := {z | ∀ n, State.Valid (T.root n) (z n) ∧
  (z (n + 1)).map (T.down n) = z n}

/-- The space of representatives, before collapsing adjacent threads. -/
abbrev Raw := ↥T.threads

theorem closed_threads : IsClosed T.threads := by
  simp only [threads, ofPred_forall, ofPred_and]
  refine isClosed_iInter fun n ↦ IsClosed.inter ?_ ?_
  · exact (isClosed_discrete (s := {x | State.Valid (T.root n) x})).preimage
      (show Continuous (fun x : T.Ambient ↦ x n) from continuous_apply n)
  exact isClosed_eq ((continuous_of_discreteTopology (f := State.map (T.down n))).comp
    (continuous_apply (n + 1))) (continuous_apply n)

instance : CompactSpace T.Raw :=
  isCompact_iff_compactSpace.mp T.closed_threads.isCompact

/-- A distinguished representative over the sequence of roots. -/
def base : T.Raw := by
  refine ⟨fun n ↦ State.start (T.root n), fun n ↦ ⟨State.valid_start _, ?_⟩⟩
  exact State.ext (T.root_down n) rfl

/-- Each valid state occurs on some thread. -/
theorem realizes {n : ℕ} {s : State (T.G n)} (h : s.Valid (T.root n)) :
    ∃ x : T.Raw, x.val n = s := by
  let V (k : ℕ) := {x // State.Valid (T.root k) x}
  let f (k : ℕ) (x : V (k + 1)) : V k :=
    ⟨x.val.map (T.down k), T.root_down k ▸ x.property.map (T.epi k)⟩
  have hf (k) : Surjective (f k) := by
    intro y
    have h : y.val.Valid (T.down k (T.root (k + 1))) := by
      rw [T.root_down]
      exact y.property
    obtain ⟨z, hz, e⟩ := h.lift (T.epi k)
    exact ⟨⟨_, hz⟩, Subtype.ext e⟩
  obtain ⟨z, hz, hs⟩ := choose_thread (A := V) f hf n ⟨s, h⟩
  exact ⟨⟨fun k ↦ (z k).val, fun k ↦ ⟨(z k).property, congrArg Subtype.val (hs k)⟩⟩,
    congrArg Subtype.val hz⟩

/-- Read one state. -/
def read (n : ℕ) (x : T.Raw) : State (T.G n) := x.val n

theorem read_cont (n : ℕ) : Continuous (T.read n) :=
  (continuous_apply n).comp continuous_subtypeVal

theorem read_valid (n : ℕ) (x : T.Raw) : (T.read n x).Valid (T.root n) := (x.property n).1

theorem read_down (n : ℕ) (x : T.Raw) :
    (T.read (n + 1) x).map (T.down n) = T.read n x := (x.property n).2

theorem read_proj {n m : ℕ} (h : n ≤ m) (x : T.Raw) :
    (T.read m x).map (T.proj h) = T.read n x := by
  induction h with
  | refl => rw [T.proj_refl, State.map_id]
  | step h ih => rw [T.proj_succ h, State.map_comp, T.read_down, ih]

theorem read_pos {n m : ℕ} (h : n ≤ m) (x : T.Raw) :
    T.proj h (T.read m x).pos = (T.read n x).pos :=
  congrArg State.pos (T.read_proj h x)

theorem read_charge {n m : ℕ} (h : n ≤ m) (x : T.Raw) :
    push (T.proj h) (T.read m x).charge = (T.read n x).charge :=
  congrArg State.charge (T.read_proj h x)

/-- Adjacency at every finite level. -/
def Related (x y : T.Raw) : Prop := ∀ n, State.Adj (T.read n x) (T.read n y)

/-- Closed stars projecting inside edges gives transitivity. -/
def relation : Setoid T.Raw where
  r := T.Related
  iseqv := by
    refine ⟨fun _ _ ↦ State.adj_self _, fun h n ↦ (h n).symm, ?_⟩
    intro x y z h k n
    rw [← T.read_down n x, ← T.read_down n z]
    exact State.two_steps (T.tight n) (T.epi n) (h (n + 1)).symm (k (n + 1))

theorem closed_relation : IsClosed {p : T.Raw × T.Raw | T.Related p.1 p.2} := by
  simp only [Related, ofPred_forall]
  apply isClosed_iInter
  intro n
  exact (isClosed_discrete
    (s := {p : State (T.G n) × State (T.G n) | p.1.Adj p.2})).preimage
      (((T.read_cont n).comp continuous_fst).prodMk ((T.read_cont n).comp continuous_snd))

end Tower

end

/-! ## The compact metrizable realization

Collapse adjacent threads. The quotient has convenient open neighborhoods
described by conditions on every representative. Each finite open cover is
refined by the images of cylinders from one sufficiently late stage.
-/

section

open Set Function Filter TopologicalSpace Topology

namespace Tower

variable (T : Tower)

/-- Realization of the inverse system of finite covering graphs. -/
abbrev Space := Quotient T.relation

instance : MetrizableSpace T.Space :=
  metrizable_quotient_of_closed_graph T.relation T.closed_relation

/-- Identify adjacent threads. -/
def point : T.Raw → T.Space := Quotient.mk T.relation

theorem quotient_point : IsQuotientMap T.point := isQuotientMap_quotient_mk'

theorem point_surj : Surjective T.point := T.quotient_point.surjective

theorem point_cont : Continuous T.point := T.quotient_point.continuous

theorem point_eq {x y : T.Raw} : T.point x = T.point y ↔ T.Related x y :=
  ⟨Quotient.exact, Quotient.sound (s := T.relation)⟩

/-- Nontriviality already follows from the nonadjacent vertices at stage zero. -/
instance : Nontrivial T.Space := by
  obtain ⟨w⟩ := (T.conn 0).walk (T.root 0) T.far
  obtain ⟨y, hy⟩ := T.realizes (s := ⟨T.far, w.charge⟩) (n := 0) ⟨w, rfl⟩
  refine ⟨T.point T.base, T.point y, fun e ↦ T.apart ?_⟩
  have h := (T.point_eq.mp e 0).1
  change (T.G 0).edge (T.root 0) (y.val 0).pos at h
  rwa [hy] at h

theorem agree_earlier {n m : ℕ} (h : n ≤ m) {x y : T.Raw}
    (e : T.read m x = T.read m y) : T.read n x = T.read n y := by
  rw [← T.read_proj h x, ← T.read_proj h y, e]

theorem adjacent_earlier {n m : ℕ} (h : n ≤ m) {x y : T.Raw}
    (e : (T.read m x).Adj (T.read m y)) : (T.read n x).Adj (T.read n y) := by
  rw [← T.read_proj h x, ← T.read_proj h y]
  exact e.map (T.proj_epi h)

theorem cylinder {U : Set T.Raw} (hu : IsOpen U) {x : T.Raw} (hx : x ∈ U) :
    ∃ n, ∀ y : T.Raw, T.read n y = T.read n x → y ∈ U := by
  by_contra! h
  obtain ⟨y, hy⟩ := choose_nested (X := T.Raw)
    (fun n y ↦ T.read n y = T.read n x ∧ y ∉ U)
    (fun n ↦ (isClosed_eq (T.read_cont n) continuous_const).inter hu.isClosed_compl)
    (fun n _ e ↦ ⟨T.agree_earlier (Nat.le_succ n) e.1, e.2⟩) h
  have he : y = x := Subtype.ext <| funext fun i ↦ (hy i).1
  exact (hy 0).2 (he.symm ▸ hx)

theorem uniform_stage {ι : Type*} (U : ι → Set T.Space)
    (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ n, ∀ s : State (T.G n), ∃ i, ∀ x, T.read n x = s → T.point x ∈ U i := by
  classical
  let P (n : ℕ) (s : State (T.G n)) := ∃ i, ∀ x, T.read n x = s → T.point x ∈ U i
  have cover (x : T.Raw) : ∃ i, T.point x ∈ U i :=
    mem_iUnion.mp (hc.symm ▸ mem_univ (T.point x))
  obtain ⟨j, -⟩ := cover T.base
  by_contra! hn
  have bad (n) : ∃ x, ¬ P n (T.read n x) := by
    obtain ⟨s, hs⟩ := hn n
    obtain ⟨x, hx, -⟩ := hs j
    refine ⟨x, fun ⟨i, h⟩ ↦ ?_⟩
    obtain ⟨y, hy, he⟩ := hs i
    exact he (h y (hy.trans hx.symm))
  have desc (n) (x) (h : ¬ P (n + 1) (T.read (n + 1) x)) : ¬ P n (T.read n x) := by
    rintro ⟨i, hi⟩
    exact h ⟨i, fun y e ↦ hi y (T.agree_earlier (Nat.le_succ n) e)⟩
  obtain ⟨x, hx⟩ := choose_nested _ (fun n ↦
    (isClosed_discrete (s := {s | ¬ P n s})).preimage (T.read_cont n)) desc bad
  obtain ⟨i, hi⟩ := cover x
  obtain ⟨n, h⟩ := T.cylinder ((ho i).preimage T.point_cont) (mem_preimage.mpr hi)
  exact hx n ⟨i, h⟩

/-- An open set obtained by requiring all representatives to pass a finite test. -/
def inside (n : ℕ) (P : State (T.G n) → Prop) :=
  {x : T.Space | ∀ z, T.point z = x → P (T.read n z)}

theorem open_inside (n : ℕ) (P : State (T.G n) → Prop) : IsOpen (T.inside n P) := by
  have h := isClosed_discrete (s := {s | ¬ P s})
  have eq : T.inside n P = (T.point '' (T.read n ⁻¹' {s | ¬ P s}))ᶜ := by
    ext x
    constructor
    · rintro h ⟨z, hz, he⟩
      exact hz (h z he)
    exact fun h z he ↦ Classical.byContradiction fun hz ↦ h ⟨z, hz, he⟩
  rw [eq]
  exact ((h.preimage (T.read_cont n)).isCompact.image T.point_cont).isClosed.isOpen_compl

end Tower

end

/-! ## Descent of compact correspondences

A closed correspondence between compact spaces defines a continuous map
on Hausdorff images whenever it preserves equivalence of representatives.
-/

section

open Set Function Filter TopologicalSpace Topology

variable {X Y A B : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace A] [TopologicalSpace B] [CompactSpace X] [CompactSpace Y]
  [T2Space A] [T2Space B] [CompactSpace B] {p : X → A} {q : Y → B}
  {R : X → Y → Prop}

theorem map_of_relation (hc : IsClosed {z : X × Y | R z.1 z.2})
    (hp : Continuous p) (hq : Continuous q) (hs : Surjective p)
    (ht : ∀ x, ∃ y, R x y)
    (he : ∀ ⦃x x' y y'⦄, R x y → R x' y' → p x = p x' → q y = q y') :
    ∃ f : A → B, Continuous f ∧ ∀ ⦃x y⦄, R x y → f (p x) = q y := by
  choose s h using ht
  choose u hu using hs
  let f (a : A) := q (s (u a))
  have hr (x y) (hxy : R x y) : f (p x) = q y := he (h _) hxy (hu _)
  refine ⟨f, continuous_of_isClosed_graph ?_, fun _ _ ↦ hr _ _⟩
  have eq : Function.graph f =
      Prod.map p q '' {z : X × Y | R z.1 z.2} := by
    ext ⟨a, b⟩
    change f a = b ↔ _
    constructor
    · rintro rfl
      exact ⟨(u a, s (u a)), h _, Prod.ext (hu a) rfl⟩
    rintro ⟨⟨x, y⟩, hxy, e⟩
    exact (congrArg f (congrArg Prod.fst e).symm).trans
      ((hr x y hxy).trans (congrArg Prod.snd e))
  rw [eq]
  exact (hc.isCompact.image (hp.prodMap hq)).isClosed

theorem homeo_of_relation [CompactSpace A] (hc : IsClosed {z : X × Y | R z.1 z.2})
    (hp : Continuous p) (hq : Continuous q) (hs : Surjective p) (hs' : Surjective q)
    (ht : ∀ x, ∃ y, R x y) (ht' : ∀ y, ∃ x, R x y)
    (he : ∀ ⦃x x' y y'⦄, R x y → R x' y' → (p x = p x' ↔ q y = q y')) :
    ∃ f : A ≃ₜ B, ∀ ⦃x y⦄, R x y → f (p x) = q y := by
  obtain ⟨f, hf, h⟩ := map_of_relation (R := R) hc hp hq hs ht
    (fun _ _ _ _ h h' ↦ (he h h').mp)
  have hb : Bijective f := by
    constructor
    · intro a b
      obtain ⟨x, rfl⟩ := hs a
      obtain ⟨x', rfl⟩ := hs b
      obtain ⟨y, h'⟩ := ht x
      obtain ⟨y', h''⟩ := ht x'
      rw [h h', h h'']
      exact (he h' h'').mpr
    intro b
    obtain ⟨y, rfl⟩ := hs' b
    obtain ⟨x, h'⟩ := ht' y
    exact ⟨p x, h h'⟩
  exact ⟨hf.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hb), fun _ _ e ↦ h e⟩

end

end TopologyByExample.PrajsCurve
