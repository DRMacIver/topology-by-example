/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0263.Core

/-!
# Closed incidence strata

We use the Siwiec–Nagata refinement twice. A closure-preserving closed family
determines a partition into classes of points with the same memberships. In the
presence of a monotone closed exhaustion of open sets, this partition admits a
refinement by countably many discrete families of closed sets. For the attribution
see K. Tamano, *The M₃ ⇒ M₁ question and function spaces*, RIMS Kôkyûroku 1188
(2001), Theorem 9.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Op0263

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- Closed subunions for a discrete family of closed sets. -/
theorem closed_union_of_discrete {D : ι → Set X} (hd : IsDiscreteFamily D)
    (hc : ∀ i, IsClosed (D i)) (J : Set ι) : IsClosed (⋃ i ∈ J, D i) := by
  rw [← closure_subset_iff_isClosed]
  intro x hx
  obtain ⟨W, hw, hxw, hu⟩ := hd x
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx W hw hxw
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp hy'
  refine mem_iUnion₂.mpr ⟨i, hi, ?_⟩
  have hsub : W ∩ (⋃ i ∈ J, D i) ⊆ D i := by
    rintro z ⟨hz, hz'⟩
    obtain ⟨j, _, hzj⟩ := mem_iUnion₂.mp hz'
    rwa [hu i j ⟨y, hy, hyi⟩ ⟨z, hz, hzj⟩]
  exact closure_minimal hsub (hc i) (hw.inter_closure ⟨hxw, hx⟩)

/-- Closed approximants to open sets, monotone in the open set. -/
structure Exhaustion (X : Type*) [TopologicalSpace X] where
  /-- The closed approximants. -/
  c : ℕ → Set X → Set X
  /-- Closedness. -/
  closed : ∀ m U, IsClosed (c m U)
  /-- Containment in the argument. -/
  small : ∀ m U, c m U ⊆ U
  /-- Monotonicity in the argument. -/
  mono : ∀ m {U V}, U ⊆ V → c m U ⊆ c m V
  /-- Exhaustion of open sets. -/
  cover : ∀ {U}, IsOpen U → ∀ ⦃x⦄, x ∈ U → ∃ m, x ∈ c m U

/-- Each stratification gives such a closed exhaustion. -/
def Stratification.exhaustion (S : Stratification X) : Exhaustion X where
  c m U := closure (S.s m U)
  closed _ _ := isClosed_closure
  small := S.small
  mono _ _ _ h := closure_mono (S.mono le_rfl h)
  cover h _ hx := (S.cover h hx).imp fun _ hy => subset_closure hy

/-- A continuous closed surjection transports a closed exhaustion. -/
def Exhaustion.map (E : Exhaustion X) {Y : Type*} [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) (hc : IsClosedMap f) (hs : Function.Surjective f) :
    Exhaustion Y where
  c m U := f '' E.c m (f ⁻¹' U)
  closed m U := hc _ (E.closed m _)
  small m U := image_subset_iff.mpr (E.small m _)
  mono m _ _ h := image_mono (E.mono m (preimage_mono h))
  cover hU y hy := by
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨m, hm⟩ := E.cover (hU.preimage hf) hy
    exact ⟨m, x, hm, rfl⟩

/-- Layers refining the partition by incidence with the members of `K`. -/
structure Strata (K : ι → Set X) where
  /-- A closed piece with prescribed membership pattern. -/
  d : ℕ → Set ι → Set X
  /-- Closedness of each piece. -/
  closed : ∀ m P, IsClosed (d m P)
  /-- Discreteness at each level. -/
  discrete : ∀ m, IsDiscreteFamily (d m)
  /-- Every point belongs to a piece. -/
  cover : ∀ x, ∃ m P, x ∈ d m P
  /-- Every point of a piece has the indicated memberships. -/
  pattern : ∀ {m P x}, x ∈ d m P → ∀ i, x ∈ K i ↔ i ∈ P

/-- A closed family with closed subunions can be decomposed into incidence strata. -/
theorem exists_strata (E : Exhaustion X) {K : ι → Set X} (hc : ∀ i, IsClosed (K i))
    (h : ∀ J : Set ι, IsClosed (⋃ i ∈ J, K i)) : Nonempty (Strata K) := by
  let p (x : X) := {i | x ∈ K i}
  let u (P : Set ι) := (⋃ i ∈ Pᶜ, K i)ᶜ
  have hu (P : Set ι) : IsOpen (u P) := (h _).isOpen_compl
  have hmem (x : X) (P : Set ι) : x ∈ u P ↔ p x ⊆ P := by
    constructor
    · intro hx i hi
      by_contra hi'
      exact hx (mem_iUnion₂.mpr ⟨i, hi', hi⟩)
    · intro hx hy
      obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hy
      exact hi (hx hi')
  let d (m : ℕ) (P : Set ι) := (⋂ i ∈ P, K i) ∩ E.c m (u P)
  have lower {m P x} (hx : x ∈ d m P) : P ⊆ p x :=
    fun i hi => mem_iInter₂.mp hx.1 i hi
  refine ⟨⟨d, ?_, ?_, ?_, ?_⟩⟩
  · exact fun m P => (isClosed_biInter fun i _ => hc i).inter (E.closed m (u P))
  · intro m y
    let W := u (p y) \ E.c m {y}ᶜ
    have hw (P : Set ι) (hwP : (W ∩ d m P).Nonempty) : P = p y := by
      obtain ⟨x, ⟨hx, hx'⟩, hxd⟩ := hwP
      refine Subset.antisymm ((lower hxd).trans ((hmem x _).mp hx)) ((hmem y _).mp ?_)
      by_contra hy
      have hsub : u P ⊆ {y}ᶜ := by
        rintro z hz (rfl : z = y)
        exact hy hz
      exact hx' (E.mono m hsub hxd.2)
    refine ⟨W, (hu _).sdiff (E.closed _ _), ⟨(hmem y _).mpr Subset.rfl, ?_⟩,
      fun P Q hP hQ => (hw P hP).trans (hw Q hQ).symm⟩
    exact fun hy => E.small m _ hy rfl
  · intro x
    obtain ⟨m, hm⟩ := E.cover (hu (p x)) ((hmem x _).mpr Subset.rfl)
    exact ⟨m, p x, mem_iInter₂.mpr fun _ hi => hi, hm⟩
  · intro m P x hx i
    exact ⟨fun hxi => (hmem x P).mp (E.small m _ hx.2) hxi, fun hi => lower hx hi⟩

namespace Strata

variable {K : ι → Set X} (D : Strata K)

/-- The union of each level is closed. -/
theorem closed_level (m : ℕ) : IsClosed (⋃ P, D.d m P) := by
  simpa using closed_union_of_discrete (D.discrete m) (D.closed m) univ

/-- On each level, membership in any fixed `K i` is locally constant. -/
theorem local_subset {m : ℕ} {x : X} (hx : x ∈ ⋃ P, D.d m P) {i : ι} (hi : x ∈ K i) :
    ∃ W, IsOpen W ∧ x ∈ W ∧ W ∩ (⋃ P, D.d m P) ⊆ K i := by
  obtain ⟨P, hp⟩ := mem_iUnion.mp hx
  obtain ⟨W, hw, hxw, hu⟩ := D.discrete m x
  refine ⟨W, hw, hxw, ?_⟩
  rintro y ⟨hy, hy'⟩
  obtain ⟨Q, hq⟩ := mem_iUnion.mp hy'
  have he := hu P Q ⟨x, hxw, hp⟩ ⟨y, hy, hq⟩
  exact (D.pattern hq i).mpr (he ▸ (D.pattern hp i).mp hi)

end Strata

end TopologyByExample.OpenProblems.Op0263
