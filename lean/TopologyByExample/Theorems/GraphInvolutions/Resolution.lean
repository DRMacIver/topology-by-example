/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphInvolutions.Splitting
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.MetricSpace.Pseudo.Constructions

/-!
# Resolving graph projections by refinements of closed covers

A family of arbitrarily fine nested covers with the disjoint bridge property realizes
every connected projection onto the nerve of a grouping. The proof reduces the problem
to splitting one cell at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.GraphInvolutions

variable {X : Type} [MetricSpace X] {G H : Graph}

namespace Cover

/-- Each cell has diameter bounded above by `ε`. -/
def Fine (C : Cover X G) (ε : ℝ) : Prop :=
  ∀ i, ∀ x ∈ C.cell i, ∀ y ∈ C.cell i, dist x y ≤ ε

/-- Exact refinement does not increase a diameter bound. -/
theorem Fine.refine {C : Cover X G} {D : Cover X H} {ε : ℝ} (hd : D.Fine ε)
    {f : G.V → H.V} (h : C.Refines D f) : C.Fine ε :=
  fun i _ hx _ hy ↦ hd _ _ (h.subset i hx) _ (h.subset i hy)

/-- Points of neighbouring cells are at most twice the diameter bound apart. -/
theorem Fine.neighbours {C : Cover X G} {ε : ℝ} (hf : C.Fine ε) {i j : G.V}
    (he : G.edge i j) {x y : X} (hx : x ∈ C.cell i) (hy : y ∈ C.cell j) :
    dist x y ≤ ε + ε := by
  obtain ⟨z, hz, hz'⟩ := C.nerve.mp he
  exact (dist_triangle _ z _).trans (add_le_add (hf i _ hx _ hz) (hf j _ hz' _ hy))

end Cover

/-- A sequence of closed covers with arbitrarily fine exact refinements. We require
disjoint bridges for connected unions of cells at each level. -/
structure Resolution (X : Type) [MetricSpace X] where
  /-- The nerve graphs. -/
  graph : ℕ → Graph
  /-- A closed connected cover at each level. -/
  cover : ∀ n, Cover X (graph n)
  /-- Each level admits arbitrarily fine exact refinements among the given covers. -/
  refine : ∀ n ε, 0 < ε → ∃ (m : ℕ) (f : (graph m).V → (graph n).V),
    (cover m).Refines (cover n) f ∧ (cover m).Fine ε
  /-- Every connected region admits disjoint bridges from its external contacts. -/
  bridges : ∀ (n : ℕ) (s : Set (graph n).V), (graph n).Linked s → s.Nonempty →
    Bridges ((cover n).region s) ((cover n).region s ∩ (cover n).region sᶜ)

namespace Resolution

variable (T : Resolution X)

/-- A cover is realized if it is refined by a level of the resolution. -/
def Realizes (C : Cover X G) : Prop :=
  ∃ (n : ℕ) (π : (T.graph n).Proj G), (T.cover n).Refines C π

/-- Every level is realized. -/
theorem realizes_level (n : ℕ) : T.Realizes (T.cover n) :=
  ⟨n, Graph.Proj.identity _, (T.cover n).refines_self⟩

variable {T} {C : Cover X G}

/-- Realizability is preserved on grouping the cells. -/
theorem Realizes.group (hc : T.Realizes C) (π : G.Proj H) : T.Realizes (C.group π) := by
  obtain ⟨n, q, h⟩ := hc
  exact ⟨n, π.comp q, h.trans (C.refines_group π)⟩

/-- A realized cover has refinements of arbitrarily small mesh among the given covers. -/
theorem Realizes.refine (hc : T.Realizes C) {ε : ℝ} (hε : 0 < ε) :
    ∃ (m : ℕ) (π : (T.graph m).Proj G), (T.cover m).Refines C π ∧ (T.cover m).Fine ε := by
  obtain ⟨n, q, h⟩ := hc
  obtain ⟨m, f, hf, he⟩ := T.refine n ε hε
  exact ⟨m, q.comp hf.projection, hf.trans h, he⟩

/-- A realized cell admits disjoint bridges from its contacts with the other cells. -/
theorem Realizes.bridges (hc : T.Realizes C) (x : G.V) : Bridges (C.cell x) (C.rim x) := by
  obtain ⟨n, π, h⟩ := hc
  have he : C.region {i | i ≠ x} = (T.cover n).region {i | π i = x}ᶜ := by
    ext y
    rw [C.mem_region, (T.cover n).mem_region]
    constructor
    · rintro ⟨i, hi, hy⟩
      obtain ⟨j, rfl, hj⟩ := (h _ _).mp hy
      exact ⟨j, hi, hj⟩
    · rintro ⟨j, hj, hy⟩
      exact ⟨π j, hj, h.subset _ hy⟩
  unfold Cover.rim
  rw [he, h.cell]
  exact T.bridges n _ (π.fibre x) (π.onto x)

variable [CompactSpace X]

/-- Disjoint closed sets in a compact metric space are a positive distance apart,
including the case of an empty set. -/
theorem separation {s t : Set X} (hs : IsClosed s) (ht : IsClosed t) (hd : Disjoint s t) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x ∈ s, ∀ y ∈ t, δ ≤ dist x y := by
  let f (z : X × X) := dist z.1 z.2
  have h : IsClosed (f '' (s ×ˢ t)) :=
    ((hs.isCompact.prod ht.isCompact).image (continuous_fst.dist continuous_snd)).isClosed
  have hz : (0 : ℝ) ∉ f '' (s ×ˢ t) := by
    rintro ⟨⟨x, y⟩, ⟨hx, hy⟩, he⟩
    have he' : x = y := dist_eq_zero.mp he
    exact disjoint_left.mp hd hx (he'.symm ▸ hy)
  obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.mp h.isOpen_compl 0 hz
  refine ⟨δ, hδ, fun x hx y hy ↦ le_of_not_gt fun hlt ↦ ?_⟩
  apply hsub (a := dist x y) _ ⟨(x, y), ⟨hx, hy⟩, rfl⟩
  simpa [Metric.mem_ball, Real.dist_eq] using hlt

private theorem Realizes.split (hc : T.Realizes C) {q : H.Proj G} {a b : H.V}
    (hq : q.Contracts a b) : ∃ D : Cover X H, T.Realizes D ∧ D.Refines C q := by
  obtain ⟨u, w, hcu, hcw, hu, hw, hpu, hpw, hd, hr, hr'⟩ :=
    C.split_cores hq (hc.bridges _)
  obtain ⟨δ, hδ, hδ'⟩ := separation hcu hcw hd
  obtain ⟨m, π, h, hf⟩ := hc.refine (half_pos hδ)
  have hsep (i) (hi : ((T.cover m).cell i ∩ u).Nonempty) :
      ¬((T.cover m).cell i ∩ w).Nonempty := by
    obtain ⟨x, hx, hx'⟩ := hi
    rintro ⟨y, hy, hy'⟩
    exact (half_lt_self hδ).not_ge ((hδ' x hx' y hy').trans (hf i x hx y hy))
  obtain ⟨f, hf'⟩ := Cover.split h hq hu hw hpu hpw hr hr' hsep
  exact ⟨_, (T.realizes_level m).group f, hf'⟩

/-- Every connected projection onto the nerve of a realized cover can be realized
by a refinement, itself coming from a level of the resolution. -/
theorem Realizes.lift (hc : T.Realizes C) (q : H.Proj G) :
    ∃ D : Cover X H, T.Realizes D ∧ D.Refines C q := by
  refine q.induction_on (fun {K} r ↦ ∃ D : Cover X K, T.Realizes D ∧ D.Refines C r) ?_ ?_
  · intro K r hi
    have h : C.Refines C (Graph.Proj.identity G) := C.refines_self
    exact ⟨_, hc.group (r.inverse hi),
      h.grouped (r.inverse hi) (fun i ↦ (r.onto i).choose_spec)⟩
  · intro K L f r a b hf hr
    obtain ⟨D, hD, h⟩ := hr
    obtain ⟨E, hE, h'⟩ := hD.split hf
    exact ⟨E, hE, h'.trans h⟩

end Resolution

end TopologyByExample.GraphInvolutions
