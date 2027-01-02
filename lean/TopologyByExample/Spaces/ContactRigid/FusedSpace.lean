/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactRigid.Realises
public import TopologyByExample.Spaces.ContactRigid.Groups.ProductActions
public import TopologyByExample.Spaces.ContactRigid.Groups.FusedWords
import TopologyByExample.Spaces.ContactRigid.Fused

/-!
# The fused contact topology on words times a projective line

Finitary permutations act on the words and projective transformations on the line. Points with the
same projective coordinate, whose words agree once two letters are identified, have no disjoint
neighbourhoods. The homeomorphisms are still exactly the coordinatewise permutations.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.ContactRigid

open ProjectiveAction FinitaryWords

/-- Words times a projective line, to carry the fused contact topology. -/
def FusedContact (K : Type) : Type := ProjectiveProduct Word K

namespace FusedContact

variable {K : Type} [Field K]

noncomputable instance : MulAction (G × projective K) (FusedContact K) :=
  inferInstanceAs (MulAction (G × projective K) (ProjectiveProduct Word K))

variable [IsAlgClosed K] [NeZero (2 : K)] [Countable K]

instance : EscapingAction (G × projective K) (FusedContact K) :=
  inferInstanceAs (EscapingAction (G × projective K) (ProjectiveProduct Word K))

variable (K) in
/-- The realisation theorem from which the topology is chosen. -/
theorem exists_topology : ∃ (_ : TopologicalSpace (FusedContact K)),
    T1Space (FusedContact K) ∧ ¬ T2Space (FusedContact K) ∧ ¬ CompactSpace (FusedContact K) ∧
      ¬ StronglyLocallyHomogeneousSpace (FusedContact K) ∧ PreconnectedSpace (FusedContact K) ∧
      (∀ g : G × projective K, Continuous (fun x : FusedContact K ↦ g • x)) ∧
      (∀ e : FusedContact K ≃ₜ FusedContact K, ∃ g : G × projective K, ∀ x, e x = g • x) ∧
      ¬ CompactOpenHomeoGroup (FusedContact K) := by
  obtain ⟨D, hd, hs, hf⟩ := linked_graph (K := K)
  have : Infinite (FusedContact K) := hd.to_type
  have := SparseAction.countable_points (G := G × projective K) (X := FusedContact K)
  obtain ⟨w, _, _, _⟩ := paired_ne
  exact fused_on hd (SparseAction.transitive (G := G × projective K) (X := FusedContact K))
    link_equivalence invariant linked hs hf (linked_escape w)

variable (K) in
/-- The action on words times a projective line, the relation obtained by identifying the two lowest
letters, and the finite sets that can be moved. -/
theorem relation_facts :
    (Countable (G × projective K) ∧ Countable (Word × Option K) ∧
      ∀ x y : FusedContact K, ∃ g : G × projective K, g • x = y) ∧
    Equivalence (link (K := K)) ∧
    (∀ (g : G × projective K) (x y : FusedContact K), link x y → link (g • x) (g • y)) ∧
    (∃ x y : FusedContact K, x ≠ y ∧ link x y) ∧
    (∃ D : Set (FusedContact K), D.Infinite ∧ (∀ x, {y ∈ D | link y x}.Finite) ∧
      ∀ g : G × projective K, g ≠ 1 → {x ∈ D | link (g • x) x}.Finite) ∧
    ∀ w : Word, EscapeRel (X := FusedContact K) (G × projective K) link (w, none) := by
  exact ⟨⟨SparseAction.countable_group (X := FusedContact K),
    SparseAction.countable_points (G := G × projective K) (X := FusedContact K),
    SparseAction.transitive⟩, link_equivalence, invariant, linked, linked_graph, linked_escape⟩

/-- The fused contact topology. -/
noncomputable instance : TopologicalSpace (FusedContact K) := (exists_topology K).choose

private theorem spec : T1Space (FusedContact K) ∧ ¬ T2Space (FusedContact K) ∧
    ¬ CompactSpace (FusedContact K) ∧
      ¬ StronglyLocallyHomogeneousSpace (FusedContact K) ∧ PreconnectedSpace (FusedContact K) ∧
      (∀ g : G × projective K, Continuous (fun x : FusedContact K ↦ g • x)) ∧
      (∀ e : FusedContact K ≃ₜ FusedContact K, ∃ g : G × projective K, ∀ x, e x = g • x) ∧
      ¬ CompactOpenHomeoGroup (FusedContact K) :=
  (exists_topology K).choose_spec

instance : T1Space (FusedContact K) := spec.1

/-- Points in the same class have no disjoint neighbourhoods. -/
theorem not_t2 : ¬ T2Space (FusedContact K) := spec.2.1

/-- Compact sets are finite, and the space is infinite. -/
theorem not_compact : ¬ CompactSpace (FusedContact K) := spec.2.2.1

/-- A homeomorphism supported in a small open set is the identity. -/
theorem not_slh : ¬ StronglyLocallyHomogeneousSpace (FusedContact K) := spec.2.2.2.1

instance : PreconnectedSpace (FusedContact K) := spec.2.2.2.2.1

instance realises : Realises (G × projective K) (FusedContact K) :=
  ⟨spec.2.2.2.2.2.1, spec.2.2.2.2.2.2.1⟩

/-- Inversion of homeomorphisms is discontinuous. -/
theorem not_compactOpen : ¬ CompactOpenHomeoGroup (FusedContact K) := spec.2.2.2.2.2.2.2

/-- There are infinitely many points. -/
theorem infinite : Infinite (FusedContact K) :=
  SparseAction.infinite (G × projective K) (FusedContact K)

/-- All homeomorphisms are coordinatewise, so there are countably many. -/
theorem countable_homeo : CountableHomeomorphismGroup (FusedContact K) :=
  Realises.countable (G × projective K)

/-- The coordinatewise action is transitive. -/
theorem homogeneous : HomogeneousSpace (FusedContact K) :=
  Realises.homogeneous (G × projective K) SparseAction.transitive

/-- Two words that cannot be interchanged give two such points. -/
theorem not_bihomogeneous : ¬ BihomogeneousSpace (FusedContact K) :=
  Realises.not_bihomogeneous (G × projective K) (ProjectiveProduct.no_swap unswappable)

/-- Every homeomorphism fixes a word and a point of the line. -/
theorem fixed_point : HomeomorphismFixedPointProperty (FusedContact K) :=
  Realises.fixed_point (G × projective K) (ProjectiveProduct.fixed FinitaryWords.fixed)

/-- If projective permutations have finite order then so do all homeomorphisms. -/
theorem torsion (per : ∀ g : projective K, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TorsionHomeomorphismGroup (FusedContact K) :=
  Realises.torsion (G × projective K) (ProjectiveProduct.periodic periodic per)

/-- In characteristic zero a translation of the line has infinite order. -/
theorem not_torsion [CharZero K] : ¬ TorsionHomeomorphismGroup (FusedContact K) :=
  Realises.not_torsion (G × projective K)
    (SparseAction.faithful (G := G × projective K) (FusedContact K))
    (ProjectiveProduct.infinite_order G K)

end FusedContact

end TopologyByExample.ContactRigid
