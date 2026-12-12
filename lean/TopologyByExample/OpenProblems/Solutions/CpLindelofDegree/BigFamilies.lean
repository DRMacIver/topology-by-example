/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpLindelofDegree.CardinalBounds
public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.CoordinateFamilies

/-!
# Paired families of coordinates of bounded cardinality

Each stage adds constants, images under unary and binary operations, the counterparts
of original functions under a homeomorphism, and prescribed compact coordinates. The
union of the countably many stages preserves any infinite cardinal bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function
namespace TopologyByExample.OpenProblems.Solutions.CpLindelofDegree
/-- A set equipped with its cardinal bound. -/
abbrev Family (κ : Bound) (V : Type) := {s : Set V // Small κ s}
variable {κ : Bound}

private def join {V : Type} (a b : Family κ V) : Family κ V :=
  ⟨a.val ∪ b.val, Small.union κ a.prop b.prop⟩
private def mapped {V W : Type} (f : V → W) (a : Family κ V) : Family κ W :=
  ⟨f '' a.val, Small.image κ a.prop f⟩

private structure Operations (κ : Bound) (V : Type) where
  c : Family κ V
  u : Family κ (V → V)
  b : Family κ (V → V → V)

private def Stable {V : Type} (o : Operations κ V) (A : Set V) : Prop :=
  o.c.val ⊆ A ∧ (∀ f ∈ o.u.val, ∀ x ∈ A, f x ∈ A) ∧
    (∀ f ∈ o.b.val, ∀ x ∈ A, ∀ y ∈ A, f x y ∈ A)

private def maps {V W : Type} (ops : Family κ (V → W)) (A : Family κ V) : Family κ W := by
  exact ⟨⋃ f : ops.val, f.val '' A.val,
    Small.iUnion κ _ ops.prop fun f ↦ Small.image κ A.prop f.val⟩

private def grow {V : Type} (o : Operations κ V) (A : Family κ V) : Family κ V := by
  exact join (join (join A o.c) (maps o.u A))
    ⟨⋃ f : o.b.val, image2 f.val A.val A.val,
    Small.iUnion κ _ o.b.prop fun f ↦ Small.image2 κ A.prop A.prop f.val⟩

private lemma grow_le {V : Type} (o : Operations κ V) (A : Family κ V) : A.val ⊆ (grow o A).val :=
  fun _ h ↦ Or.inl (Or.inl (Or.inl h))

private lemma stable_limit {V : Type} (o : Operations κ V) (A : ℕ → Family κ V)
    (up : ∀ i, (grow o (A i)).val ⊆ (A (i + 1)).val) :
    Stable o (⋃ i, (A i).val) := by
  have mono : Monotone (fun i ↦ (A i).val) :=
    monotone_nat_of_le_succ fun i ↦ (grow_le _ _).trans (up i)
  refine ⟨fun _ h ↦ mem_iUnion.mpr ⟨1, up 0 (Or.inl (Or.inl (Or.inr h)))⟩, ?_, ?_⟩
  · intro f hf x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨i + 1, up i (Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨f, hf⟩, x, hi, rfl⟩)))⟩
  · intro f hf x hx y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨max i j + 1, up _ (Or.inr (mem_iUnion.mpr
      ⟨⟨f, hf⟩, x, mono (le_max_left i j) hi, y, mono (le_max_right i j) hj, rfl⟩))⟩

private structure Side (κ : Bound) (V K : Type) where
  base : Family κ V
  comp : Family κ K

private structure Rules (κ : Bound) (V K : Type) where
  base : Operations κ V
  comp : Operations κ K
  restrict : K → V
  lifts : Family κ (V → K)

private structure ClosedSide {κ : Bound} {V K : Type} (r : Rules κ V K)
    (s : Side κ V K) : Prop where
  base : Stable r.base s.base.val
  comp : Stable r.comp s.comp.val
  restrict : ∀ z ∈ s.comp.val, r.restrict z ∈ s.base.val
  lift : ∀ f ∈ r.lifts.val, ∀ x ∈ s.base.val, f x ∈ s.comp.val

private def step {V K : Type} (rules : Rules κ V K) (s : Side κ V K) (base : Family κ V)
    (comp : Family κ K) : Side κ V K where
  base := join (join (grow rules.base s.base) (mapped rules.restrict s.comp)) base
  comp := join (join (grow rules.comp s.comp) (maps rules.lifts s.base)) comp

private def limitSide {V K : Type} (s : ℕ → Side κ V K) : Side κ V K where
  base := ⟨⋃ i, (s i).base.val,
    Small.iUnion κ _ (Cardinal.mk_le_aleph0.trans κ.prop) fun i ↦ (s i).base.prop⟩
  comp := ⟨⋃ i, (s i).comp.val,
    Small.iUnion κ _ (Cardinal.mk_le_aleph0.trans κ.prop) fun i ↦ (s i).comp.prop⟩

private theorem limit_closed {V K : Type} (r : Rules κ V K) (s : ℕ → Side κ V K)
    (b : ℕ → Family κ V) (c : ℕ → Family κ K) (hs : ∀ i, s (i + 1) = step r (s i) (b i) (c i)) :
    ClosedSide r (limitSide s) := by
  constructor
  · apply stable_limit r.base (fun i ↦ (s i).base)
    intro i x hx
    exact hs i ▸ Or.inl (Or.inl hx)
  · apply stable_limit r.comp (fun i ↦ (s i).comp)
    intro i x hx
    exact hs i ▸ Or.inl (Or.inl hx)
  · intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact mem_iUnion.mpr ⟨i + 1, hs i ▸ Or.inl (Or.inr ⟨z, hi, rfl⟩)⟩
  · intro f hf x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨i + 1, hs i ▸ Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨f, hf⟩, x, hi, rfl⟩))⟩

private theorem four_families {V W K L : Type} (r : Rules κ V K) (t : Rules κ W L) (e : V ≃ W)
    (seed : Family κ L) (extra : Family κ K → Family κ K) (P : Set K → Prop)
    (enforce : ∀ A : ℕ → Family κ K, Monotone (fun i ↦ (A i).val) →
      (∀ i, (extra (A i)).val ⊆ (A (i + 1)).val) → P (⋃ i, (A i).val)) :
    ∃ (s : Side κ V K) (u : Side κ W L), ClosedSide r s ∧ ClosedSide t u ∧
      seed.val ⊆ u.comp.val ∧ e '' s.base.val = u.base.val ∧ P s.comp.val := by
  let empty (Z : Type) : Family κ Z := ⟨∅, Small.of_countable κ countable_empty⟩
  let stage : ℕ → Side κ V K × Side κ W L := Nat.rec
    (⟨empty V, empty K⟩, ⟨empty W, seed⟩) fun _ z ↦
      (step r z.1 (mapped e.symm z.2.base) (extra z.1.comp),
       step t z.2 (mapped e z.1.base) (empty L))
  let S (i : ℕ) := (stage i).1
  let U (i : ℕ) := (stage i).2
  refine ⟨limitSide S, limitSide U,
    limit_closed r S (fun i ↦ mapped e.symm (U i).base) (fun i ↦ extra (S i).comp) (fun _ ↦ rfl),
    limit_closed t U (fun i ↦ mapped e (S i).base) (fun _ ↦ empty L) (fun _ ↦ rfl),
    fun _ hx ↦ mem_iUnion.mpr ⟨0, hx⟩, ?_, ?_⟩
  · apply Subset.antisymm
    · rintro _ ⟨x, hx, rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i + 1, Or.inr ⟨x, hi, rfl⟩⟩
    · intro y hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp hy
      exact ⟨e.symm y, mem_iUnion.mpr ⟨i + 1, Or.inr ⟨y, hi, rfl⟩⟩, e.apply_symm_apply y⟩
  · apply enforce (fun i ↦ (S i).comp)
    · apply monotone_nat_of_le_succ
      intro i x hx
      exact Or.inl (Or.inl (grow_le r.comp (S i).comp hx))
    · exact fun _ _ hx ↦ Or.inr hx

open TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015 Solutions.OriginalCoord0015
variable {X : Type} [TopologicalSpace X]
private noncomputable def ops (κ : Bound) (X : Type) [TopologicalSpace X] :
    Operations κ (CpSpace X) where
  c := ⟨range (fun q : ℚ ↦ cpConst (X := X) (q : ℝ)), Small.of_countable κ (countable_range _)⟩
  u := ⟨{cpNeg, modulus} ∪ range (fun q : ℚ × ℚ ↦ cpClip (X := X) q.1 q.2),
    Small.of_countable κ ((toFinite _).countable.union (countable_range _))⟩
  b := ⟨{cpAdd, cpMul, cpMin, cpMax}, Small.of_countable κ (toFinite _).countable⟩

private noncomputable def rules (κ : Bound) (X : Type) [TopologicalSpace X] :
    Rules κ (CpSpace X) (CpSpace (StoneCech X)) where
  base := ops κ X
  comp := ops κ (StoneCech X)
  restrict := restrict
  lifts := ⟨{lift} ∪ range (fun q : ℚ × ℚ ↦ fun f : CpSpace X ↦ threshold f q.1 q.2),
    Small.of_countable κ ((countable_singleton _).union (countable_range _))⟩

private lemma stable_algebra (A : Set (CpSpace X)) (h : Stable (ops κ X) A) : Algebra A := by
  refine ⟨fun q ↦ h.1 (mem_range_self q), h.2.2 _ ?_, h.2.2 _ ?_, h.2.2 _ ?_,
    h.2.2 _ ?_, h.2.1 _ ?_, h.2.1 _ ?_, fun a b ↦ h.2.1 _ (Or.inr (mem_range_self (a, b)))⟩
  all_goals simp [ops]

private theorem compatible (s : Side κ (CpSpace X) (CpSpace (StoneCech X)))
    (h : ClosedSide (rules κ X) s) : Compatible s.base.val s.comp.val :=
  ⟨stable_algebra _ h.base, stable_algebra _ h.comp, h.restrict,
   h.lift _ (Or.inl (mem_singleton _)), fun f hf a b ↦
     h.lift _ (Or.inr (mem_range_self (a, b))) f hf⟩

/-- Build two pairs of compatible coordinate sets. Extra compact coordinates may be added at
each stage. -/
theorem compatible_extra {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : CpSpace X ≃ₜ CpSpace Y) (seed : Family κ (CpSpace (StoneCech Y)))
    (extra : Family κ (CpSpace (StoneCech X)) → Family κ (CpSpace (StoneCech X)))
    (P : Set (CpSpace (StoneCech X)) → Prop)
    (enforce : ∀ K : ℕ → Family κ (CpSpace (StoneCech X)), Monotone (fun i ↦ (K i).val) →
      (∀ i, (extra (K i)).val ⊆ (K (i + 1)).val) → P (⋃ i, (K i).val)) :
    ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y))
      (C : Set (CpSpace (StoneCech X))) (D : Set (CpSpace (StoneCech Y))),
      Small κ A ∧ Small κ B ∧ Small κ C ∧ Small κ D ∧ Compatible A C ∧ Compatible B D ∧
      seed.val ⊆ D ∧ e '' A = B ∧ P C := by
  obtain ⟨s, u, ls, lu, hin, he, hp⟩ :=
    four_families (rules κ X) (rules κ Y) e.toEquiv seed extra P enforce
  exact ⟨_, _, _, _, s.base.prop, u.base.prop, s.comp.prop, u.comp.prop, compatible _ ls,
    compatible _ lu, hin, he, hp⟩

end TopologyByExample.OpenProblems.Solutions.CpLindelofDegree
