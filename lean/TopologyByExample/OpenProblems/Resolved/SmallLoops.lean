/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.ClosedPartition.Consistency
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Spaces.CofiniteRowsOmegaOne
import TopologyByExample.Theorems.CompactCircleCriteria
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SingularHomologyHurewicz

/-!
# Loops in small symmetric spaces

Under the continuum hypothesis an `R₀` space with fewer than continuum many points is
countable, its paths stay in classes of indistinguishable points, and so its fundamental groups and
its first homology are trivial.

Suppose instead that the unit interval is a union of `ℵ₁` disjoint nonempty closed sets and that
the continuum hypothesis fails. A cofinite space `Y` of cardinality `ℵ₁` is then contractible. Let
`a` and `b` be two points of `Y`. The square, the set of all pairs in `Y × Y` with some
coordinate in `{a, b}`, is a path connected `T₁` space of cardinality less than the continuum.
The points with first coordinate different from `a`, and those with first coordinate different from
`b`, form a cover by two contractible open sets, and their intersection has the homotopy type of
two points. By the Mayer–Vietoris sequence the first homology of the square is infinite cyclic.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SmallLoops

section Square

variable {Y : Type} [TopologicalSpace Y]

/-- The pairs with first coordinate in `{a, b}` or second coordinate in `{a, b}`; only the sides
with constant first coordinate `a` or `b` and constant second coordinate `a` or `b` occur. -/
@[expose] def Square (a b : Y) : Type :=
  {p : Y × Y // (p.1 = a ∨ p.1 = b) ∨ (p.2 = a ∨ p.2 = b)}

instance (a b : Y) : TopologicalSpace (Square a b) :=
  inferInstanceAs (TopologicalSpace (Subtype _))

variable {a b : Y}

private theorem continuous_val : Continuous fun p : Square a b ↦ p.val := continuous_subtypeVal

/-- The part of the square with first coordinate different from `c`. -/
private def part (a b c : Y) : Set (Square a b) := {p | p.val.1 ≠ c}

variable [HasCofiniteTopology Y]

/-- A cofinite space with a nonconstant path in every uncountable subspace contracts, off a finite
set, to any given point. -/
private theorem contraction (hp : IntervalAlephOnePartition) (hY : ¬ Countable Y) (F : Set Y)
    (hF : F.Finite) (c : Y) (hc : c ∉ F) :
    ∃ k : I × (Fᶜ : Set Y) → Y, Continuous k ∧ (∀ x, k (0, x) = x.val) ∧ (∀ x, k (1, x) = c) ∧
      (∀ t, k (t, ⟨c, hc⟩) = c) ∧ ∀ z, k z ∉ F := by
  have : HasCofiniteTopology (Fᶜ : Set Y) := HasCofiniteTopology.of_embedding IsEmbedding.subtypeVal
  have hu : ¬ Countable (Fᶜ : Set Y) := fun h ↦ hY <| by
    have h₂ := (Set.countable_coe_iff.mp h).union hF.countable
    rw [compl_union_self] at h₂
    exact countable_univ_iff.mp h₂
  obtain ⟨H⟩ := HasCofiniteTopology.pointedContraction
    (HasCofiniteTopology.not_totallyPathDisconnected hp hu) (⟨c, hc⟩ : (Fᶜ : Set Y))
  refine ⟨fun z ↦ (H z).val, continuous_subtypeVal.comp H.continuous, fun x ↦ ?_, fun x ↦ ?_,
    fun t ↦ ?_, fun z ↦ (H z).property⟩
  · simp
  · simp
  · have := H.eq_fst t (mem_singleton (⟨c, hc⟩ : (Fᶜ : Set Y)))
    simpa using congrArg Subtype.val this

/-- Off one of the two vertical sides the square is contractible. -/
private theorem contractible_part (hp : IntervalAlephOnePartition) (hY : ¬ Countable Y)
    {c d : Y} (hcd : d ≠ c) (hd : d = a ∨ d = b) (h : ∀ x : Y, x = a ∨ x = b → x = c ∨ x = d) :
    ContractibleSpace (part a b c) := by
  have : ContractibleSpace Y :=
    HasCofiniteTopology.contractible (HasCofiniteTopology.not_totallyPathDisconnected hp hY)
  obtain ⟨k, hk, h₀, h₁, hf, hn⟩ := contraction hp hY {c} (finite_singleton c) d hcd
  let s : C(Y, part a b c) := ⟨fun y ↦ ⟨⟨(d, y), Or.inl hd⟩, hcd⟩,
    ((continuous_const.prodMk continuous_id).subtype_mk _).subtype_mk _⟩
  let r : C(part a b c, Y) := ⟨fun p ↦ p.val.val.2,
    continuous_snd.comp (continuous_val.comp continuous_subtypeVal)⟩
  have hs : (ContinuousMap.id (part a b c)).Homotopic (s.comp r) := by
    refine ⟨⟨⟨fun z ↦ ⟨⟨(k (z.1, ⟨z.2.val.val.1, z.2.property⟩), z.2.val.val.2), ?_⟩,
      hn _⟩, ?_⟩, fun p ↦ ?_, fun p ↦ ?_⟩⟩
    · rcases z.2.val.property with h' | h'
      · have he : (⟨z.2.val.val.1, z.2.property⟩ : ({c}ᶜ : Set Y)) = ⟨d, hcd⟩ :=
          Subtype.ext ((h _ h').resolve_left z.2.property)
        left
        change k (z.1, _) = a ∨ k (z.1, _) = b
        rw [he, hf]
        exact hd
      · exact Or.inr h'
    · have hv : Continuous fun z : I × part a b c ↦ z.2.val.val :=
        continuous_val.comp (continuous_subtypeVal.comp continuous_snd)
      exact (((hk.comp (continuous_fst.prodMk
        ((continuous_fst.comp hv).subtype_mk _))).prodMk (continuous_snd.comp hv)).subtype_mk
          _).subtype_mk _
    · exact Subtype.ext (Subtype.ext (Prod.ext (h₀ _) rfl))
    · exact Subtype.ext (Subtype.ext (Prod.ext (h₁ _) rfl))
  refine (contractible_iff_id_nullhomotopic _).mpr ?_
  obtain ⟨p, hp'⟩ := ((id_nullhomotopic Y).comp_right s).comp_left r
  exact ⟨p, hs.trans hp'⟩

private theorem isOpen_part (c : Y) : IsOpen (part a b c) := by
  have : T1Space Y := HasCofiniteTopology.t1
  exact (isClosed_singleton.preimage (continuous_fst.comp continuous_val)).isOpen_compl

omit [TopologicalSpace Y] [HasCofiniteTopology Y] in
private theorem cover (hab : a ≠ b) : part a b a ∪ part a b b = Set.univ := by
  refine eq_univ_of_forall fun p ↦ ?_
  by_cases h : p.val.1 = a
  · exact Or.inr fun h' ↦ hab (h.symm.trans h')
  · exact Or.inl h

/-- The first homology of the square is infinite cyclic. -/
theorem homology (hp : IntervalAlephOnePartition) (hY : ¬ Countable Y) (hab : a ≠ b) :
    PathConnectedSpace (Square a b) ∧ Nonempty (SingularHomology ℤ (Square a b) 1 ≃ₗ[ℤ] ℤ) := by
  classical
  have : T1Space Y := HasCofiniteTopology.t1
  have hU : ContractibleSpace (part a b a) :=
    contractible_part hp hY hab.symm (Or.inr rfl) fun _ h ↦ h
  have hV : ContractibleSpace (part a b b) :=
    contractible_part hp hY hab (Or.inl rfl) fun _ h ↦ h.symm
  obtain ⟨c, hc⟩ : ∃ c, c ∉ ({a, b} : Set Y) := by
    by_contra! h
    exact hY (countable_univ_iff.mp ((toFinite ({a, b} : Set Y)).countable.mono fun x _ ↦ h x))
  have hca : c ≠ a := fun h ↦ hc (Or.inl h)
  have hcb : c ≠ b := fun h ↦ hc (Or.inr h)
  constructor
  · have h₁ : IsPathConnected (part a b a) :=
      isPathConnected_iff_pathConnectedSpace.mpr inferInstance
    have h₂ : IsPathConnected (part a b b) :=
      isPathConnected_iff_pathConnectedSpace.mpr inferInstance
    have h₃ := h₁.union h₂ ⟨⟨(c, a), Or.inr (Or.inl rfl)⟩, hca, hcb⟩
    rw [cover hab] at h₃
    exact pathConnectedSpace_iff_univ.mpr h₃
  obtain ⟨k, hk, h₀, h₁, -, hn⟩ := contraction hp hY {a, b} (toFinite _) c hc
  let W : Set (Square a b) := part a b a ∩ part a b b
  have hW (p : W) : p.val.val.1 ∉ ({a, b} : Set Y) := fun h ↦ h.elim p.property.1 p.property.2
  have hs (p : W) : p.val.val.2 = a ∨ p.val.val.2 = b := p.val.property.resolve_left (hW p)
  let e (i : Bool) : Y := if i then a else b
  have he (i : Bool) : e i = a ∨ e i = b := by cases i <;> simp [e]
  let f : C(W, Bool) := ⟨fun p ↦ decide (p.val.val.2 = a), by
    have hv : Continuous fun p : W ↦ p.val.val.2 :=
      continuous_snd.comp (continuous_val.comp continuous_subtypeVal)
    refine continuous_discrete_rng.mpr fun i ↦ ?_
    cases i with
    | false =>
      convert (isClosed_singleton.preimage hv : IsClosed (_ ⁻¹' {a})).isOpen_compl using 1
      ext p
      simp
    | true =>
      convert (isClosed_singleton.preimage hv : IsClosed (_ ⁻¹' {b})).isOpen_compl using 1
      ext p
      rcases hs p with h | h <;> simp [h, hab, hab.symm]⟩
  let g : C(Bool, W) :=
    ⟨fun i ↦ ⟨⟨(c, e i), Or.inr (he i)⟩, hca, hcb⟩, continuous_of_discreteTopology⟩
  have hfg : f.comp g = ContinuousMap.id Bool := by
    ext i
    cases i <;> simp [f, g, e, hab.symm]
  have hgf : (ContinuousMap.id W).Homotopic (g.comp f) := by
    refine ⟨⟨⟨fun z ↦ ⟨⟨(k (z.1, ⟨z.2.val.val.1, hW z.2⟩), z.2.val.val.2), Or.inr (hs z.2)⟩,
      fun h ↦ hn _ (Or.inl h), fun h ↦ hn _ (Or.inr h)⟩, ?_⟩, fun p ↦ ?_, fun p ↦ ?_⟩⟩
    · have hv : Continuous fun z : I × W ↦ z.2.val.val :=
        continuous_val.comp (continuous_subtypeVal.comp continuous_snd)
      exact (((hk.comp (continuous_fst.prodMk
        ((continuous_fst.comp hv).subtype_mk _))).prodMk (continuous_snd.comp hv)).subtype_mk
          _).subtype_mk _
    · exact Subtype.ext (Subtype.ext (Prod.ext (h₀ _) rfl))
    · refine Subtype.ext (Subtype.ext (Prod.ext (h₁ _) ?_))
      change p.val.val.2 = e (decide (p.val.val.2 = a))
      rcases hs p with h | h <;> simp [e, h, hab.symm]
  exact ⟨mayerVietorisH1OfBoolInter ℤ (isOpen_part a) (isOpen_part b) (cover hab)
    ⟨f, g, hgf.symm, hfg ▸ ContinuousMap.Homotopic.refl _⟩⟩

end Square

/-- The hypothesis under which there is a small symmetric space with an essential loop: the unit
interval is a union of `ℵ₁` disjoint nonempty closed sets, in the form of a partition of the Cantor
set into bodies of trees, and the continuum hypothesis fails. -/
@[expose] def Hypothesis : Prop :=
  Forcing.ClosedPartition.PartitionIn (Set.univ : Set ZFSet.{0}) ∧ ¬ continuum.{0} = ℵ₁

/-- The hypothesis is consistent. -/
def hypothesisConsistent : Forcing.ConsistentWithZFC Hypothesis :=
  Forcing.ClosedPartition.partitionNotChConsistent

/-- Under the hypothesis some `T₁` space of cardinality less than the continuum is path connected
and has infinite cyclic first homology. -/
theorem exists_space (h : Hypothesis) : ∃ (X : Type) (_ : TopologicalSpace X), #X < continuum ∧
    T1Space X ∧ PathConnectedSpace X ∧ Nonempty (SingularHomology ℤ X 1 ≃ₗ[ℤ] ℤ) := by
  let Y := _root_.CofiniteTopology OmegaOne
  have : HasCofiniteTopology Y := HasCofiniteTopology.canonical
  have : T1Space Y := HasCofiniteTopology.t1
  have hY : #Y = ℵ₁ := CofiniteOrdinals.omega_one_cardinality
  have hu : ¬ Countable Y := fun hc ↦
    (mk_le_aleph0_iff.mpr hc).not_gt (hY ▸ aleph0_lt_aleph_one)
  have : Nontrivial Y := by
    by_contra hn
    have := not_nontrivial_iff_subsingleton.mp hn
    exact hu inferInstance
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  refine ⟨Square a b, inferInstance, ?_, inferInstanceAs (T1Space (Subtype _)),
    homology h.1.interval hu hab⟩
  calc #(Square a b) ≤ #(Y × Y) := mk_subtype_le _
    _ = ℵ₁ := by
      rw [← mul_def, hY]
      exact mul_eq_self aleph0_lt_aleph_one.le
    _ < continuum := lt_of_le_of_ne aleph_one_le_continuum (Ne.symm h.2)

/-- Under the continuum hypothesis the Kolmogorov quotient of a small `R₀` space has only constant
paths. -/
theorem totallyPathDisconnected (h : continuum.{0} = ℵ₁) {X : Type} [TopologicalSpace X]
    [R0Space X] (hX : #X < continuum) : TotallyPathDisconnectedSpace (SeparationQuotient X) := by
  have : Countable X := by
    rw [h, ← succ_aleph0, Order.lt_succ_iff] at hX
    exact mk_le_aleph0_iff.mp hX
  have : Countable (SeparationQuotient X) := SeparationQuotient.surjective_mk.countable
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  exact ⟨fun x y hxy ↦ Joined.eq_of_countable hxy⟩

/-- Under the hypothesis TBE-OP-11320 holds. -/
theorem op11320_of_partition (h : Hypothesis) : FrontierMined.RankedTriple0265 := by
  obtain ⟨X, _, hX, _, _, ⟨e⟩⟩ := exists_space h
  refine ⟨X, inferInstance, hX, inferInstance, fun ht ↦ ?_⟩
  have := ht.out
  exact one_ne_zero (e.symm.injective (Subsingleton.elim (e.symm 1) (e.symm 0)))

/-- The continuum hypothesis refutes TBE-OP-11320. -/
theorem not_op11320 (h : continuum.{0} = ℵ₁) : ¬ FrontierMined.RankedTriple0265 := by
  rintro ⟨X, _, hX, _, hn⟩
  have := totallyPathDisconnected h hX
  exact hn (KolmogorovQuotient.trivialFirstHomologySpace_iff.mp
    TotallyPathDisconnectedSpace.trivialFirstHomologySpace)

/-- Under the hypothesis TBE-OP-11408 holds. -/
theorem op11408_of_partition (h : Hypothesis) : FrontierMined.RankedTriple0639 := by
  obtain ⟨X, _, hX, _, _, ⟨e⟩⟩ := exists_space h
  refine ⟨X, inferInstance, hX, fun ht ↦ ?_, inferInstance⟩
  obtain ⟨x⟩ : Nonempty X := inferInstance
  have := ht.out x
  have : Finite (Group.Abelianization (FundamentalGroup X x)) :=
    Finite.of_surjective _ (Group.Abelianization.surjective_of _)
  have : Finite (Multiplicative (SingularHomology ℤ X 1)) :=
    Finite.of_injective _ (hurewiczH1 x).symm.injective
  have : Finite (SingularHomology ℤ X 1) := this
  have : Finite ℤ := Finite.of_injective _ e.symm.injective
  exact not_finite ℤ

/-- The continuum hypothesis refutes TBE-OP-11408. -/
theorem not_op11408 (h : continuum.{0} = ℵ₁) : ¬ FrontierMined.RankedTriple0639 := by
  rintro ⟨X, _, hX, hn, _⟩
  have := totallyPathDisconnected h hX
  exact hn (KolmogorovQuotient.finiteFundamentalGroupSpace_iff.mp
    TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace)

/-- TBE-OP-11320 is settled in opposite ways by two consistent hypotheses. -/
def op11320 : Forcing.SplitByConsistentHypotheses FrontierMined.RankedTriple0265 where
  pos := Hypothesis
  neg := continuum.{0} = ℵ₁
  posConsistent := hypothesisConsistent
  negConsistent := Forcing.chIndependentOfZFC.toConsistentWithZFC
  of_pos := op11320_of_partition
  not_of_neg := not_op11320

/-- TBE-OP-11408 is settled in opposite ways by two consistent hypotheses. -/
def op11408 : Forcing.SplitByConsistentHypotheses FrontierMined.RankedTriple0639 where
  pos := Hypothesis
  neg := continuum.{0} = ℵ₁
  posConsistent := hypothesisConsistent
  negConsistent := Forcing.chIndependentOfZFC.toConsistentWithZFC
  of_pos := op11408_of_partition
  not_of_neg := not_op11408

end TopologyByExample.OpenProblems.Resolved.SmallLoops
