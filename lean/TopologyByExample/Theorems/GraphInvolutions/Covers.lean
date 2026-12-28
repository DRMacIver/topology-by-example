/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphInvolutions.Projections
public import Mathlib.Topology.Connected.Basic

/-!
# Finite closed covers and their nerve projections

We group cells along connected graph projections. Nontrivial pairwise contacts and the
absence of triple points are preserved under grouping.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.GraphInvolutions

variable {G H K : Graph} {X : Type} [TopologicalSpace X]

/-- A finite closed connected cover with no triple points and with each nonempty
intersection of different cells containing at least two points. -/
structure Cover (X : Type) [TopologicalSpace X] (G : Graph) where
  /-- The closed cells indexed by the vertices of the nerve. -/
  cell : G.V → Set X
  /-- The cells are closed. -/
  closed : ∀ i, IsClosed (cell i)
  /-- The cells are nonempty and connected. -/
  connected : ∀ i, IsConnected (cell i)
  /-- Every point lies in some cell. -/
  covers : ∀ x, ∃ i, x ∈ cell i
  /-- Two vertices are neighbours exactly when the corresponding cells meet. -/
  nerve : ∀ {i j}, G.edge i j ↔ (cell i ∩ cell j).Nonempty
  /-- No point belongs to three different cells. -/
  orderTwo : ∀ {i j k x}, x ∈ cell i → x ∈ cell j → x ∈ cell k → i ≠ j → k = i ∨ k = j
  /-- A nonempty contact of two distinct cells contains two different witnesses. -/
  contact : ∀ {i j}, G.edge i j → i ≠ j → (cell i ∩ cell j).Nontrivial

namespace Cover

variable (C : Cover X G) (D : Cover X H)

/-- The union of a family of cells. -/
def region (s : Set G.V) : Set X := ⋃ i ∈ s, C.cell i

/-- Membership in a union of cells. -/
theorem mem_region {s : Set G.V} {x : X} : x ∈ C.region s ↔ ∃ i ∈ s, x ∈ C.cell i :=
  by simp only [region, mem_iUnion, exists_prop]

/-- A union of cells is closed since the cover is finite. -/
theorem closed_region (s : Set G.V) : IsClosed (C.region s) :=
  s.toFinite.isClosed_biUnion fun i _ ↦ C.closed i

/-- A connected family of cells has connected union. -/
theorem connected_region {s : Set G.V} (hs : G.Linked s) (hne : s.Nonempty) :
    IsConnected (C.region s) := by
  apply IsConnected.biUnion_of_reflTransGen hne (fun i _ ↦ C.connected i)
  intro x hx y hy
  let R (i j : G.V) := (C.cell i ∩ C.cell j).Nonempty ∧ i ∈ s
  exact hs (Relation.ReflTransGen R x) (fun i hi _ _ he hr ↦ hr.tail ⟨C.nerve.mp he, hi⟩)
    x hx y hy .refl

/-- The cells meeting a connected set form a connected family, even if attention is
restricted to a subfamily covering that set. -/
theorem linked_touching (s : Set G.V) {t : Set X} (ht : IsPreconnected t)
    (hsub : t ⊆ C.region s) : G.Linked {i | i ∈ s ∧ (C.cell i ∩ t).Nonempty} := by
  intro p hp i hi j hj hpi
  by_contra hpj
  let a := {k ∈ s | p k}
  let b := {k ∈ s | ¬p k}
  have hab : t ⊆ C.region a ∪ C.region b := by
    intro x hx
    obtain ⟨k, hk, hxk⟩ := C.mem_region.mp (hsub hx)
    by_cases hpk : p k
    · exact Or.inl (C.mem_region.mpr ⟨k, ⟨hk, hpk⟩, hxk⟩)
    · exact Or.inr (C.mem_region.mpr ⟨k, ⟨hk, hpk⟩, hxk⟩)
  obtain ⟨x, hxi, hx⟩ := hi.2
  obtain ⟨y, hyj, hy⟩ := hj.2
  obtain ⟨z, hz, hza, hzb⟩ := isPreconnected_closed_iff.mp ht _ _
    (C.closed_region a) (C.closed_region b) hab
    ⟨x, hx, C.mem_region.mpr ⟨i, ⟨hi.1, hpi⟩, hxi⟩⟩
    ⟨y, hy, C.mem_region.mpr ⟨j, ⟨hj.1, hpj⟩, hyj⟩⟩
  obtain ⟨u, ⟨hu, hpu⟩, hzu⟩ := C.mem_region.mp hza
  obtain ⟨v, ⟨hv, hpv⟩, hzv⟩ := C.mem_region.mp hzb
  exact hpv (hp u ⟨hu, z, hzu, hz⟩ v ⟨hv, z, hzv, hz⟩ (C.nerve.mpr ⟨z, hzu, hzv⟩) hpu)

/-- Conversely, a family with connected union is connected in the nerve. -/
theorem linked_of_preconnected {s : Set G.V} (hs : IsPreconnected (C.region s)) :
    G.Linked s := by
  have he : {i | i ∈ s ∧ (C.cell i ∩ C.region s).Nonempty} = s := by
    ext i
    refine ⟨And.left, fun hi ↦ ⟨hi, ?_⟩⟩
    obtain ⟨x, hx⟩ := (C.connected i).nonempty
    exact ⟨x, hx, C.mem_region.mpr ⟨i, hi, hx⟩⟩
  exact he ▸ C.linked_touching s hs Subset.rfl

/-- In a preconnected space the whole nerve is connected. -/
theorem linked_univ (C : Cover X G) [PreconnectedSpace X] : G.Linked univ := by
  apply C.linked_of_preconnected
  have he : C.region univ = univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨i, hi⟩ := C.covers x
    exact C.mem_region.mpr ⟨i, trivial, hi⟩
  rw [he]
  exact isPreconnected_univ

/-- An exact refinement along a vertex map. Every coarse cell is the union of the
fine cells assigned to it. -/
def Refines (f : G.V → H.V) : Prop :=
  ∀ j x, x ∈ D.cell j ↔ ∃ i, f i = j ∧ x ∈ C.cell i

variable {C D}

/-- Fine cells are contained in their respective parents. -/
theorem Refines.subset {f : G.V → H.V} (h : C.Refines D f) (i : G.V) :
    C.cell i ⊆ D.cell (f i) :=
  fun x hx ↦ (h _ x).mpr ⟨i, rfl, hx⟩

/-- Each parent is a union of children. -/
theorem Refines.cell {f : G.V → H.V} (h : C.Refines D f) (j : H.V) :
    D.cell j = C.region {i | f i = j} := by
  ext x
  rw [h j x, C.mem_region]
  rfl

/-- Composing exact refinements gives an exact refinement. -/
theorem Refines.trans {E : Cover X K} {f : G.V → H.V} {g : H.V → K.V}
    (h : C.Refines D f) (h' : D.Refines E g) : C.Refines E (g ∘ f) := by
  intro k x
  rw [h' k x]
  constructor
  · rintro ⟨j, rfl, hx⟩
    obtain ⟨i, rfl, hxi⟩ := (h j x).mp hx
    exact ⟨i, rfl, hxi⟩
  · rintro ⟨i, rfl, hxi⟩
    exact ⟨f i, rfl, h.subset _ hxi⟩

/-- Exact refinements induce connected projections on nerves. -/
def Refines.projection {f : G.V → H.V} (h : C.Refines D f) : G.Proj H where
  toFun := f
  map he := by
    obtain ⟨x, hx, hy⟩ := C.nerve.mp he
    exact D.nerve.mpr ⟨x, h.subset _ hx, h.subset _ hy⟩
  lift he := by
    obtain ⟨x, hx, hy⟩ := D.nerve.mp he
    obtain ⟨i, hi, hxi⟩ := (h _ _).mp hx
    obtain ⟨j, hj, hxj⟩ := (h _ _).mp hy
    exact ⟨i, j, hi, hj, C.nerve.mpr ⟨x, hxi, hxj⟩⟩
  fibre j := C.linked_of_preconnected (by rw [← h.cell]; exact (D.connected j).isPreconnected)

variable (C)

/-- Group a cover by a connected projection. -/
def group (π : G.Proj H) : Cover X H where
  cell j := C.region {i | π i = j}
  closed _ := C.closed_region _
  connected j := C.connected_region (π.fibre j) (π.onto j)
  covers x := by
    obtain ⟨i, hi⟩ := C.covers x
    exact ⟨π i, C.mem_region.mpr ⟨i, rfl, hi⟩⟩
  nerve := by
    intro a b
    constructor
    · intro he
      obtain ⟨i, j, rfl, rfl, hij⟩ := π.lift he
      obtain ⟨x, hx, hy⟩ := C.nerve.mp hij
      exact ⟨x, C.mem_region.mpr ⟨i, rfl, hx⟩, C.mem_region.mpr ⟨j, rfl, hy⟩⟩
    · rintro ⟨x, hx, hy⟩
      obtain ⟨i, hi, hxi⟩ := C.mem_region.mp hx
      obtain ⟨j, hj, hxj⟩ := C.mem_region.mp hy
      change π i = a at hi
      change π j = b at hj
      rw [← hi, ← hj]
      exact π.map (C.nerve.mpr ⟨x, hxi, hxj⟩)
  orderTwo := by
    intro a b c x hx hy hz hn
    obtain ⟨i, hi, hxi⟩ := C.mem_region.mp hx
    obtain ⟨j, hj, hxj⟩ := C.mem_region.mp hy
    obtain ⟨k, hk, hxk⟩ := C.mem_region.mp hz
    have hne : i ≠ j := fun he ↦ hn ((Eq.symm hi).trans ((congrArg π he).trans hj))
    exact (C.orderTwo hxi hxj hxk hne).imp
      (fun he ↦ (Eq.symm hk).trans ((congrArg π he).trans hi))
      (fun he ↦ (Eq.symm hk).trans ((congrArg π he).trans hj))
  contact := by
    intro a b he hn
    obtain ⟨i, j, rfl, rfl, hij⟩ := π.lift he
    apply (C.contact hij (fun he ↦ hn (congrArg π he))).mono
    exact fun x hx ↦ ⟨C.mem_region.mpr ⟨i, rfl, hx.1⟩, C.mem_region.mpr ⟨j, rfl, hx.2⟩⟩

/-- Grouping is reversed by exact refinement. -/
theorem refines_group (π : G.Proj H) : C.Refines (C.group π) π :=
  fun j _ ↦ C.mem_region (s := {i | π i = j})

/-- Every cover refines itself. -/
theorem refines_self : C.Refines C id := by
  intro j x
  exact ⟨fun hx ↦ ⟨j, rfl, hx⟩, fun ⟨i, hi, hx⟩ ↦ (show i = j from hi) ▸ hx⟩

end Cover

end TopologyByExample.GraphInvolutions
