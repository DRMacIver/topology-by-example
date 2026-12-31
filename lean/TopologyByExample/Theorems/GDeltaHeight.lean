/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosures
public import TopologyByExample.Theorems.EscapeExpand
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Tactic.TypeStar

/-!
# The height of the Gδ modification

Suppose the closures of countably many members of every open family cover
its union in every subspace. Each further derivative in the Gδ modification
produces another point in a finite family whose open neighbourhoods must
intersect. Covering dimension bounds the size of such families in T₁ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DeltaHeight

variable {X : Type*} [TopologicalSpace X]
  (h : ∀ E : Set X, AlmostHereditarilyLindelof E)

include h

/-- Countably many neighbourhoods capture the common part of all closed
neighbourhoods relative to the given subspace. -/
theorem countable_test (E : Set X) (x : X) :
    ∃ G : Set X, IsGδ G ∧ x ∈ G ∧
      ∀ V : Set X, IsOpen V → x ∈ V → E ∩ G ⊆ closure (E ∩ V) := by
  let S := {V : Set X | IsOpen V ∧ x ∈ V}
  let W (i : S) : Set E := Subtype.val ⁻¹' (closure (E ∩ i.val))ᶜ
  obtain ⟨D, hc, hs⟩ := (h E).elim W fun _ ↦
    isClosed_closure.isOpen_compl.preimage continuous_subtypeVal
  refine ⟨⋂ i ∈ D, i.val, .biInter_of_isOpen hc (fun i _ ↦ i.property.1),
    mem_iInter₂.mpr fun i _ ↦ i.property.2, fun V ho hv y hy ↦ ?_⟩
  by_contra hn
  let z : E := ⟨y, hy.1⟩
  have hz : z ∈ ⋃ i, W i := mem_iUnion.mpr ⟨⟨V, ho, hv⟩, hn⟩
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (hs hz)
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hzi (Subtype.val ⁻¹' i.val)
    (i.property.1.preimage continuous_subtypeVal) (mem_iInter₂.mp hy.2 i hi)
  exact hw' (subset_closure ⟨w.property, hw⟩)

variable [T1Space X] {A : ℕ → Set X}
  (ha : ∀ n, ∀ x ∈ A (n + 1), ∀ G : Set X, IsGδ G → x ∈ G →
    ∃ y ∈ A n, y ∈ G ∧ y ≠ x)

include ha in
private theorem common_intersection (n : ℕ) (E : Set X) (he : IsGδ E)
    (hne : (E ∩ A n).Nonempty) :
    ∃ f : Fin (n + 1) → X, Function.Injective f ∧ (∀ i, f i ∈ E) ∧
      ∀ V : Fin (n + 1) → Set X, (∀ i, IsOpen (V i)) → (∀ i, f i ∈ V i) →
        ∃ y ∈ E, ∀ i, y ∈ V i := by
  induction n generalizing E with
  | zero =>
    obtain ⟨x, hx, -⟩ := hne
    exact ⟨fun _ ↦ x, fun i j _ ↦ Fin.ext (by omega), fun _ ↦ hx,
      fun _ _ hm ↦ ⟨x, hx, hm⟩⟩
  | succ n ih =>
    obtain ⟨x, hx, ha'⟩ := hne
    obtain ⟨G, hg, hxg, ht⟩ := countable_test h E x
    let D := (E ∩ G) ∩ ({x} : Set X)ᶜ
    have hd : IsGδ D := (he.inter hg).inter isClosed_singleton.isOpen_compl.isGδ
    obtain ⟨z, hz, hzg, hzx⟩ := ha n x ha' _ (he.inter hg) ⟨hx, hxg⟩
    obtain ⟨f, hf, hs, hi⟩ := ih D hd ⟨z, ⟨hzg, hzx⟩, hz⟩
    refine ⟨Fin.cons x f, Fin.cons_injective_iff.mpr ⟨?_, hf⟩, ?_, fun V ho hm ↦ ?_⟩
    · rintro ⟨i, hi⟩
      exact (hs i).2 hi
    · exact Fin.cases hx fun i ↦ (hs i).1.1
    obtain ⟨y, hy, hyV⟩ := hi (fun i ↦ V i.succ) (fun i ↦ ho _) (fun i ↦ hm i.succ)
    have hc := ht _ (ho 0) (hm 0) hy.1
    obtain ⟨w, hw, hwE, hwV⟩ := mem_closure_iff.mp hc (⋂ i : Fin (n + 1), V i.succ)
      (isOpen_iInter_of_finite fun _ ↦ ho _) (mem_iInter.mpr hyV)
    exact ⟨w, hwE, Fin.cases hwV (mem_iInter.mp hw)⟩

include ha in
/-- The derivative in the Gδ modification vanishes after at most dimension plus
one steps, even if subsets are discarded at intermediate stages. -/
theorem exhaustion {d : ℕ} (hd : CoveringDimLe X d) : A (d + 1) = ∅ := by
  by_contra hn
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp hn
  obtain ⟨f, hf, -, hi⟩ :=
    common_intersection h ha (d + 1) univ isOpen_univ.isGδ ⟨x, mem_univ _, hx⟩
  obtain ⟨V, ho, hs, he⟩ := Escape.expand hd (fun i ↦ {f i}) (fun _ ↦ isClosed_singleton)
    (fun _ _ hne ↦ disjoint_singleton.mpr (hf.ne hne))
  obtain ⟨y, -, hy⟩ := hi V ho (fun i ↦ hs i rfl)
  exact he y hy

variable [FiniteDimensionalSpace X]

/-- Every nonempty subset has a relative Gδ point. -/
theorem relative_point {E : Set X} (hne : E.Nonempty) :
    ∃ x ∈ E, ∃ G : Set X, IsGδ G ∧ x ∈ G ∧ E ∩ G ⊆ {x} := by
  by_contra! hn
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  refine hne.ne_empty (exhaustion h (A := fun _ ↦ E) ?_ hd)
  intro n x hx G hg hxg
  obtain ⟨y, hy, hne'⟩ := not_subset.mp (hn x hx G hg hxg)
  exact ⟨y, hy.1, hy.2, hne'⟩

variable [OpenOrbitsSpace X]

/-- Each open orbit has a Gδ point and hence consists of Gδ points. -/
theorem of_open_orbits (x : X) : IsGδ ({x} : Set X) := by
  have hne : {y : X | ∃ e : X ≃ₜ X, e x = y}.Nonempty := ⟨x, Homeomorph.refl X, rfl⟩
  obtain ⟨y, ⟨e, he⟩, G, hg, hy, hs⟩ := relative_point h hne
  have hgy := (OpenOrbitsSpace.out x).isGδ.inter hg
  have heq := Subset.antisymm hs (singleton_subset_iff.mpr ⟨⟨e, he⟩, hy⟩)
  rw [heq, ← he] at hgy
  have hpre : e ⁻¹' ({e x} : Set X) = {x} := by ext; exact e.injective.eq_iff
  rw [← hpre]
  exact hgy.preimage e.continuous

omit h

/-- Finite-dimensional hereditarily Lindelöf T₁ spaces with open orbits
have Gδ singletons. -/
theorem of_hereditarilyLindelof [HereditarilyLindelofSpace X] (x : X) :
    IsGδ ({x} : Set X) :=
  of_open_orbits (fun _ ↦ AlmostHereditarilyLindelof.of_hereditarilyLindelof) x

/-- Under PFA countable spread suffices. -/
theorem of_pfa (hp : SetTheory.PFA) [CountableSpread X] (x : X) :
    IsGδ ({x} : Set X) := by
  apply of_open_orbits _ x
  intro E
  have : CountableSpread E := countableSpread_of_embedding IsEmbedding.subtypeVal
  exact NoS.pfa_almostHereditarilyLindelof hp

end TopologyByExample.DeltaHeight
