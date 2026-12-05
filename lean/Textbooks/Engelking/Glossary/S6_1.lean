module

public import Engelking.Glossary.Ch5

@[expose] public section

/-!
# Glossary for Engelking, Section 6.1 (Connected spaces)

Conventions:
* Spaces are types `X : Type u` with `[TopologicalSpace X]` (decision D6). A mapping `f : X → Y` between
  two spaces has `Y : Type v`.
* *Connected* (6.1.D.connected) is Mathlib's `PreconnectedSpace X`. The book's definition admits the empty
  space, and so does `PreconnectedSpace` (the book says so in 6.1.5). Mathlib's `ConnectedSpace` also requires
  `Nonempty`, so it must not be used for the book's "connected".
* A *connected subspace* `C ⊆ X` (used in 6.1.D.component, 6.1.7, 6.1.9, …) is Mathlib's `IsPreconnected C`.
  The empty set counts as connected.
* *Compact* is Engelking's `IsCompactSpace` (§3.1): Hausdorff and quasi-compact. A *continuum* (6.1.D.continuum)
  is therefore `IsContinuum`, which also admits the empty space, as the literal definition does.
* *Mapping* means continuous map (§1.4). So a monotone mapping (6.1.D.monotone) includes continuity.
* The *component* of a point (6.1.D.component) is Mathlib's `connectedComponent x`. The *quasi-component*
  (6.1.D.quasi-component) has no Mathlib counterpart and is defined here as `Engelking.quasiComponent`.
* Item ids refer to `items/6.1.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u v

/-! ## Continua (6.1.D.continuum) -/

/-- Engelking 6.1.D.continuum: a *continuum* is a space that is both connected and compact. Connected is
`PreconnectedSpace` and compact is `IsCompactSpace` (Hausdorff and quasi-compact, §3.1). -/
def IsContinuum (X : Type u) [TopologicalSpace X] : Prop :=
  IsCompactSpace X ∧ PreconnectedSpace X

/-- Engelking 6.1.D.continuum (bridge): a continuum is a Hausdorff, quasi-compact, connected space, in
Mathlib's classes. -/
theorem isContinuum_iff {X : Type u} [TopologicalSpace X] :
    IsContinuum X ↔ T2Space X ∧ CompactSpace X ∧ PreconnectedSpace X := by
  unfold IsContinuum IsCompactSpace
  constructor
  · rintro ⟨⟨h1, h2⟩, h3⟩
    exact ⟨h1, h2, h3⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨⟨h1, h2⟩, h3⟩

/-! ## Components of a point and of a space (6.1.D.component, 6.1.D.components-of-space)

The component of a point is Mathlib's `connectedComponent x`, the union of all connected subspaces containing `x`.
The components of the space are the sets `connectedComponent x`, i.e. `Set.range connectedComponent`.
Components are closed (6.1.D.component-closed) by Mathlib's `isClosed_connectedComponent`. -/

/-- Engelking 6.1.D.components-of-space (bridge): the components of two points either coincide or are disjoint,
so `Set.range connectedComponent` is a decomposition of the space. -/
theorem connectedComponent_eq_or_disjoint {X : Type u} [TopologicalSpace X] (x y : X) :
    connectedComponent x = connectedComponent y ∨
      Disjoint (connectedComponent x) (connectedComponent y) := by
  by_cases h : connectedComponent x = connectedComponent y
  · exact Or.inl h
  · exact Or.inr (connectedComponent_disjoint h)

/-! ## Quasi-components (6.1.D.quasi-component, 6.1.D.quasi-components-of-space, 6.1.22, 6.1.23) -/

section QuasiComponent

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 6.1.D.quasi-component: the *quasi-component* of `x` is the intersection of all closed-and-open
subsets of `X` that contain `x`. The quasi-components of the space are `Set.range quasiComponent`. -/
def quasiComponent (x : X) : Set X :=
  ⋂₀ {F : Set X | IsClopen F ∧ x ∈ F}

/-- Engelking 6.1.D.quasi-component (bridge): `y` lies in the quasi-component of `x` iff every closed-and-open
set containing `x` contains `y`. -/
theorem mem_quasiComponent {x y : X} :
    y ∈ quasiComponent x ↔ ∀ F : Set X, IsClopen F → x ∈ F → y ∈ F := by
  simp only [quasiComponent, mem_sInter, mem_ofPred_eq, and_imp]

/-- Engelking 6.1.D.quasi-component: a point lies in its own quasi-component. -/
theorem mem_quasiComponent_self (x : X) : x ∈ quasiComponent x :=
  mem_quasiComponent.2 fun _ _ hx => hx

/-- Engelking 6.1.D.quasi-component-closed: quasi-components are closed. -/
theorem isClosed_quasiComponent (x : X) : IsClosed (quasiComponent x) :=
  isClosed_sInter fun _ hF => hF.1.isClosed

/-- Engelking 6.1.22: the component of a point is contained in its quasi-component. -/
theorem connectedComponent_subset_quasiComponent (x : X) :
    connectedComponent x ⊆ quasiComponent x := by
  intro y hy
  rw [mem_quasiComponent]
  intro F hF hxF
  exact hF.connectedComponent_subset hxF hy

/-- Engelking 6.1.23: in a compact space (Hausdorff and quasi-compact, §3.1) the component and the
quasi-component of a point coincide. -/
theorem quasiComponent_eq_connectedComponent (hX : IsCompactSpace X) (x : X) :
    quasiComponent x = connectedComponent x := by
  obtain ⟨h2, h3⟩ := hX
  have := h2
  have := h3
  refine Subset.antisymm ?_ (connectedComponent_subset_quasiComponent x)
  rw [connectedComponent_eq_iInter_isClopen]
  intro y hy
  refine mem_iInter.2 fun s => ?_
  exact (mem_quasiComponent.1 hy) s.1 s.2.1 s.2.2

end QuasiComponent

/-! ## Monotone mappings (6.1.D.monotone) -/

section Monotone

/-- Engelking 6.1.D.monotone: a continuous mapping `f : X → Y` is *monotone* if all its fibres
`f⁻¹(y)` are connected subspaces (`IsPreconnected`, so the empty fibre counts as connected). -/
def IsMonotoneMapping {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  Continuous f ∧ ∀ y : Y, IsPreconnected (f ⁻¹' {y})

/-- Engelking 6.1.D.monotone (bridge): the fibres are connected in the sense of Mathlib's `PreconnectedSpace`
on the subtype `↥(f ⁻¹' {y})`. -/
theorem isMonotoneMapping_iff_preconnectedSpace {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] (f : X → Y) :
    IsMonotoneMapping f ↔ Continuous f ∧ ∀ y : Y, PreconnectedSpace ↥(f ⁻¹' {y}) := by
  unfold IsMonotoneMapping
  simp only [isPreconnected_iff_preconnectedSpace]

/-- Engelking 6.1.D.monotone-real-line (Cited: the proof is Exercise 6.1.H, which is outside the formalized
scope, decision D2). A continuous function `ℝ → ℝ` has all its fibres connected if and only if it is
nondecreasing or nonincreasing. -/
def Cited.monotone_real_line : Prop :=
  ∀ f : ℝ → ℝ, Continuous f → ((∀ y : ℝ, IsPreconnected (f ⁻¹' {y})) ↔ (Monotone f ∨ Antitone f))

end Monotone

/-! ## Example spaces (6.1.5, 6.1.17, 6.1.24)

* The two-point space `F = {0,1}` of 6.1.5 (open sets `∅`, `{0}`, whole space) is Engelking's `F` of §2.3,
  which is `AlexandroffF` with points `alexZero` and `alexOne` (no new definition).
* The Sorgenfrey line of 6.1.5 is `SorgenfreyLine` (§1.2).
* The countable connected Hausdorff space of 6.1.6 is not defined here; see the review document.

Each set below is used with the subspace topology, as `↥example617Set` and `↥example624Set`. -/

/-- Engelking 6.1.17: the plane `ℝ²` without the open interval with endpoints `(-1,0)` and `(1,0)`. -/
def example617Set : Set (ℝ × ℝ) :=
  {p | ¬ (p.2 = 0 ∧ -1 < p.1 ∧ p.1 < 1)}

/-- Engelking 6.1.17: the piece `X_i`, the intersection of `X` with the closed rectangle with vertices
`(±(1 + 1/i), ±1/i)`. -/
noncomputable def example617Piece (i : ℕ+) : Set (ℝ × ℝ) :=
  example617Set ∩ {p | |p.1| ≤ 1 + 1 / (i : ℝ) ∧ |p.2| ≤ 1 / (i : ℝ)}

/-- Engelking 6.1.24: the space consisting of the segments `[0,1] × {1/i}` (`i = 1, 2, …`) together with the
points `p₀ = (0,0)` and `p₁ = (1,0)`. -/
noncomputable def example624Set : Set (ℝ × ℝ) :=
  (⋃ i : ℕ+, Icc (0 : ℝ) 1 ×ˢ {1 / (i : ℝ)}) ∪ {((0 : ℝ), (0 : ℝ)), ((1 : ℝ), (0 : ℝ))}

end Engelking
