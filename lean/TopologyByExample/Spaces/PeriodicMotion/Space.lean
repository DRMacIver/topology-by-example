/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.PeriodicMotion.Frames
public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.SmallClasses

/-!
# Connected spaces with a prescribed uncountable periodic homeomorphism group

The sixteen spaces are indexed by four independent choices: affine or projective motions, a
countable or an uncountable basis, a Hausdorff or a hyperconnected topology, and finite compact
sets or a compact test set. Each choice settles one property of the space, and all sixteen
spaces share the others.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.ContactRigid

namespace TopologyByExample.PeriodicMotion

/-- The four choices that determine a space of periodic motions. -/
structure Plan where
  /-- Use the projective space instead of the vector space. -/
  line : Bool
  /-- Use the uncountable basis instead of the countable one. -/
  wide : Bool
  /-- Use the Hausdorff topology instead of the hyperconnected one. -/
  hausdorff : Bool
  /-- Keep the test set compact instead of making all compact sets finite. -/
  tested : Bool

/-- The underlying vector space or projective space. -/
def Space (P : Plan) : Type := (frame P.line P.wide).X

/-- The group of motions. -/
def Motions (P : Plan) : Type := (frame P.line P.wide).G

namespace Space

variable (P : Plan)

noncomputable instance topology : TopologicalSpace (Space P) :=
  (frame P.line P.wide).topology P.hausdorff P.tested

noncomputable instance : Group (Motions P) := (frame P.line P.wide).group

noncomputable instance : MulAction (Motions P) (Space P) := (frame P.line P.wide).action

instance : Infinite (Space P) := (frame P.line P.wide).infinite

/-- The topology has the properties for which it was chosen. -/
theorem realises : (frame P.line P.wide).Realises P.hausdorff P.tested
    (topology P) :=
  (frame P.line P.wide).realises P.hausdorff P.tested

/-- Every motion has finite order. -/
theorem motions_periodic (g : Motions P) : ∃ n : ℕ, 0 < n ∧ g ^ n = 1 :=
  (frame P.line P.wide).period g

/-- The motions act transitively on ordered pairs of distinct points. -/
theorem motions_pairs (x y u v : Space P) (hxy : x ≠ y) (huv : u ≠ v) :
    ∃ g : Motions P, g • x = u ∧ g • y = v :=
  (frame P.line P.wide).pairs x y u v hxy huv

/-- The space has a colouring and a test set with the properties from which its topology is built.
Over the uncountable basis every countable set also misses a dense open set of the coarse
topology. -/
theorem exists_test_colouring : ∃ (p : Space P) (c : Space P → Color) (S : Set (Space P)),
    Rich (Motions P) c univ ∧
      (∀ U ∈ @nhds (Space P) (coarse (Motions P) c) p, (S \ U).Finite) ∧
      (∀ g : Motions P, (S \ {x | (c (g • x)).2 = 0}).Finite) ∧
      (∀ y ∈ insert p S, (c y).2 = 0) ∧
      (∀ g : Motions P, g ≠ 1 → ∃ y ∈ S, (c (g • y)).2 = 2) ∧
      (P.wide = true → ∀ D : Set (Space P), D.Countable → ∃ U : Set (Space P),
        @IsOpen _ (coarse (Motions P) c) U ∧ @Dense _ (coarse (Motions P) c) U ∧
        Disjoint D U) := by
  obtain ⟨l, w, b, m⟩ := P
  let T := frame l w
  refine ⟨T.base, T.color, T.seq, T.rich, T.converge, T.quiet, T.safe, T.sees, ?_⟩
  rintro rfl
  exact frame_avoids l

/-- There are uncountably many motions. -/
theorem motions_uncountable : ¬ Countable (Motions P) := (frame P.line P.wide).big

/-- A commutative group of translations acts on an injective image in the space, and the motions
that perform the translations fix every other point. -/
theorem exists_translations : ∃ (A : Type) (_ : AddCommGroup A) (_ : Nontrivial A)
    (e : A → Space P) (s : A → Motions P), Function.Injective e ∧
      (∀ v x : A, s v • e x = e (v + x)) ∧ ∀ v : A, ∀ x ∉ range e, s v • x = x :=
  let T := frame P.line P.wide
  ⟨T.A, T.add, T.nontrivial, T.chart, T.shift, T.chart_injective, T.shift_chart, T.shift_off⟩

variable {P} in
/-- The coarse topology of a colouring with all finite patterns is Hausdorff and invariant, and
the closures of two nonempty open sets have infinitely many common points moved by any given
nonidentity motion. -/
theorem coarse_topology {c : Space P → Color} (r : Rich (Motions P) c univ) :
    @T2Space (Space P) (coarse (Motions P) c) ∧
      (∀ g : Motions P, @Continuous (Space P) (Space P) (coarse (Motions P) c)
        (coarse (Motions P) c) (fun x ↦ g • x)) ∧
      ∀ g : Motions P, g ≠ 1 →
        @Contact (Space P) (coarse (Motions P) c) {x | g • x ≠ x} :=
  ⟨coarse_t2 (separates (motions_pairs P) r), coarse_shift c, coarse_moved r⟩

variable {P} in
/-- A Hausdorff refinement of the coarse topology whose homeomorphisms are exactly the motions. -/
theorem exists_refinement {c : Space P → Color} (r : Rich (Motions P) c univ)
    (p : Space P) (S : Set (Space P))
    (conv : ∀ U ∈ @nhds (Space P) (coarse (Motions P) c) p, (S \ U).Finite)
    (quiet : ∀ g : Motions P, (S \ {x | (c (g • x)).2 = 0}).Finite) :
    ∃ t : TopologicalSpace (Space P), t ≤ coarse (Motions P) c ∧
      (∀ U : Set (Space P), @IsOpen _ (coarse (Motions P) c) U →
        @Dense _ (coarse (Motions P) c) U → @Dense _ t U) ∧
      @T2Space _ t ∧ @PreconnectedSpace _ t ∧
      (∀ g : Motions P, @Continuous _ _ t t (fun x : Space P ↦ g • x)) ∧
      (∀ e : @Homeomorph (Space P) (Space P) t t, ∃ g : Motions P, ∀ x, e x = g • x) ∧
      (∀ g : Motions P, g ≠ 1 → @Contact (Space P) t {x | g • x ≠ x}) ∧
      @Contact (Space P) t univ ∧ @IsCompact _ t (insert p S) ∧
      @IsOpen _ t {x | (c x).2 ≠ 2} ∧
      (S = ∅ → ∀ K : Set (Space P), @IsCompact _ t K → K.Finite) :=
  decorated_dense r (separates (motions_pairs P) r) (of_two (motions_pairs P)) p S conv quiet

/-- There is a topology with all the properties required of the chosen one. -/
theorem exists_topology : ∃ t : TopologicalSpace (Space P),
    (frame P.line P.wide).Realises P.hausdorff P.tested t :=
  (frame P.line P.wide).exists_topology P.hausdorff P.tested

/-- The homeomorphisms are exactly the motions, and different motions are different maps. -/
theorem homeomorphisms :
    (∀ g : Motions P, Continuous (fun x : Space P ↦ g • x)) ∧
      (∀ e : Space P ≃ₜ Space P, ∃ g : Motions P, ∀ x, e x = g • x) ∧
      ∀ g h : Motions P, (∀ x : Space P, g • x = h • x) → g = h :=
  ⟨(realises P).continuous, (realises P).homeo, fun _ _ ↦ (frame P.line P.wide).faithful⟩

instance t1Space : T1Space (Space P) := (realises P).t1

instance antiUrysohnSpace : AntiUrysohnSpace (Space P) :=
  ⟨fun U V hu hU hv hV ↦ (realises P).meet U V hu hv hU hV⟩

instance preconnectedSpace : PreconnectedSpace (Space P) := (realises P).connected

instance stronglyTwoHomogeneousSpace : StronglyTwoHomogeneousSpace (Space P) := (realises
    P).strongly_two

instance torsionHomeomorphismGroup : TorsionHomeomorphismGroup (Space P) := (realises P).torsion

theorem not_countableHomeomorphismGroup : ¬ CountableHomeomorphismGroup (Space P) :=
  (realises P).not_countable_homeo

theorem not_compactSpace : ¬ CompactSpace (Space P) := (realises P).noncompact

theorem not_stronglyLocallyHomogeneousSpace : ¬ StronglyLocallyHomogeneousSpace (Space P) :=
  (realises P).not_slh

theorem not_metrizableSpace : ¬ TopologicalSpace.MetrizableSpace (Space P) :=
  (realises P).not_metrizable

theorem not_admitsTopologicalGroupStructure : ¬ AdmitsTopologicalGroupStructure (Space P) :=
  (realises P).not_group

variable {P}

theorem t2Space (h : P.hausdorff = true) : T2Space (Space P) := by
  have s := (realises P).separation
  rwa [ite_eq_left h] at s

theorem preirreducibleSpace (h : P.hausdorff = false) : PreirreducibleSpace (Space P) := by
  have s := (realises P).separation
  rwa [ite_eq_right (by simp [h])] at s

theorem not_t2Space (h : P.hausdorff = false) : ¬ T2Space (Space P) := (realises P).not_t2 h

theorem countable (h : P.wide = false) : Countable (Space P) := by
  obtain ⟨l, w, b, m⟩ := P
  cases h
  exact frame_countable l

theorem not_separableSpace (h : P.wide = true) : ¬ TopologicalSpace.SeparableSpace (Space P) := by
  obtain ⟨l, w, b, m⟩ := P
  cases h
  rintro ⟨A, hA, hd⟩
  exact (realises ⟨l, true, b, m⟩).not_dense (frame_avoids l) hA hd

theorem not_countableDenseHomogeneousSpace (h : P.wide = false) :
    ¬ CountableDenseHomogeneousSpace (Space P) := by
  have : Countable (frame P.line P.wide).X := countable h
  exact (realises P).not_cdh_of_countable

theorem countableDenseHomogeneousSpace (h : P.wide = true) :
    CountableDenseHomogeneousSpace (Space P) :=
  ⟨fun A _ hA hd _ _ ↦ (not_separableSpace h ⟨A, hA, hd⟩).elim⟩

theorem anticompactSpace (h : P.tested = false) : AnticompactSpace (Space P) :=
  ⟨(realises P).finite h⟩

theorem compactOpenHomeoGroup (h : P.tested = true) : CompactOpenHomeoGroup (Space P) :=
  (realises P).compactOpen h

theorem not_compactOpenHomeoGroup (h : P.tested = false) : ¬ CompactOpenHomeoGroup (Space P) :=
  (realises P).not_compactOpen ((realises P).finite h)

theorem not_anticompactSpace (h : P.tested = true) : ¬ AnticompactSpace (Space P) :=
  fun a ↦ (realises P).not_compactOpen a.finite_of_isCompact (compactOpenHomeoGroup h)

theorem homeomorphismFixedPointProperty (h : P.line = true) :
    HomeomorphismFixedPointProperty (Space P) := by
  obtain ⟨l, w, b, m⟩ := P
  cases h
  exact (realises ⟨true, w, b, m⟩).fixedPoint (frame_fixed w)

theorem not_homeomorphismFixedPointProperty (h : P.line = false) :
    ¬ HomeomorphismFixedPointProperty (Space P) := by
  obtain ⟨l, w, b, m⟩ := P
  cases h
  exact (realises ⟨false, w, b, m⟩).not_fixedPoint (frame_free w)

end Space

end TopologyByExample.PeriodicMotion
