/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Algebra.Group.Finsupp
public import Mathlib.Algebra.Order.Group.Synonym
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.ENat.Lattice
public import Mathlib.Data.Finsupp.Lex
public import Mathlib.Data.Fintype.Order
public import Mathlib.Data.Fintype.Pigeonhole
public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Order.Interval.Set.OrdConnectedComponent
public import Mathlib.Order.SuccPred.Fin
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Order.Group
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.LeftRight
public import Mathlib.Topology.Piecewise
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Ultrafilter
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer033`

DAG-level domain-clustered bundle of 13 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: RealPowerBasis.lean
section _Consolidated_001

/-!
# A small basis of a power of the real line

Finite sets of coordinate constraints from a fixed countable basis suffice to describe
the product topology. This is the same cylinder count used for the circle in
`TbeOp2831.ProductWeight`.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Cardinal Set TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.RealPowerBasis

/-- An infinite power of the real line has a basis of size at most its index set. -/
theorem realPowerBasis (I : Type) [Infinite I] :
    ∃ B : Set (Set (I → ℝ)), IsTopologicalBasis B ∧ #B ≤ #I := by
  classical
  let C := countableBasis ℝ
  let box (s : Finset (I × C)) : Set (I → ℝ) := {x | ∀ p ∈ s, x p.1 ∈ p.2.val}
  refine ⟨range box, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨s, rfl⟩
    have heq : box s = ⋂ p ∈ s, (fun x : I → ℝ ↦ x p.1) ⁻¹' p.2.val := by ext; simp [box]
    rw [heq]
    exact isOpen_biInter_finset fun p _ ↦
      (isOpen_of_mem_countableBasis p.2.property).preimage (continuous_apply p.1)
  · intro x U hx hU
    obtain ⟨_, ⟨V, F, hV, rfl⟩, hxV, hVU⟩ :=
      (isTopologicalBasis_pi fun _ : I ↦ isBasis_countableBasis ℝ).exists_subset_of_mem_open hx hU
    let c (i : {i // i ∈ F}) : I × C := (i, ⟨V i, hV i i.property⟩)
    let s := F.attach.image c
    refine ⟨box s, mem_range_self _, ?_, ?_⟩
    · intro p hp
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hp
      exact hxV i i.property
    · intro y hy
      apply hVU
      intro i hi
      exact hy (c ⟨i, hi⟩) (Finset.mem_image.mpr ⟨_, F.mem_attach _, rfl⟩)
  · have hc : #C ≤ ℵ₀ := mk_le_aleph0_iff.2 (countable_countableBasis ℝ).to_subtype
    have : Nonempty C := by
      obtain ⟨U, hU, _⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
        (mem_univ (0 : ℝ)) isOpen_univ
      exact ⟨⟨_, hU⟩⟩
    rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id]
    exact (mul_le_max_of_aleph0_le_left (aleph0_le_mk I)).trans
      (max_le le_rfl (hc.trans (aleph0_le_mk I)))

end TopologyByExample.OpenProblems.Solutions.RealPowerBasis

end

end _Consolidated_001

-- Source: TbeOp0375/Independent.lean
section _Consolidated_002

/-!
# Independent families of functions modulo a filter

A family `h : Φ → M → V` is *independent* if every finite pattern of values is realized at some
point of `M`. For `|V| ≤ |M|` with `M` infinite there is such a family indexed by `Set M`
(Engelking and Karłowicz; we follow the short proof in Kunen, *Ultrafilters and independent
sets*, Trans. Amer. Math. Soc. 172 (1972), Theorem 3.4). For a filter `F` on a set `J` with a
coordinate map `c : J → M`, the family is independent modulo `F` on `Ψ ⊆ Φ` if every finite
pattern on `Ψ` meets every member of `F`.

Two steps preserve independence after removing finitely many functions: deciding a set
(Kunen 1972, Lemma 3.5) and refining a family of members indexed by pairs by a family indexed by
points (a pairwise form of Kunen 1972, Lemma 3.6).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

variable {Φ M V J : Type}

/-- A family of functions is independent if every finite pattern of values is realized. -/
def FunIndependent (h : Φ → M → V) : Prop :=
  ∀ (E : Finset Φ) (v : Φ → V), ∃ m, ∀ φ ∈ E, h φ m = v φ

open scoped Classical in
/-- Finitely many distinct sets are separated by their traces on some finite set. -/
theorem exists_finset_injOn_trace (E : Finset (Set M)) :
    ∃ s : Finset M, InjOn (fun A : Set M ↦ {x ∈ s | x ∈ A}) (E : Set (Set M)) := by
  have hw : ∀ A B : Set M, A ≠ B → ∃ x, ¬ (x ∈ A ↔ x ∈ B) := by
    intro A B hAB
    by_contra hc
    push Not at hc
    exact hAB (Set.ext hc)
  let w : Set M × Set M → Finset M := fun p ↦
    if hp : p.1 ≠ p.2 then {(hw p.1 p.2 hp).choose} else ∅
  refine ⟨(E ×ˢ E).biUnion w, fun A hA B hB hAB ↦ ?_⟩
  by_contra hne
  have hx := (hw A B hne).choose_spec
  set x := (hw A B hne).choose
  have hxs : x ∈ (E ×ˢ E).biUnion w :=
    Finset.mem_biUnion.mpr ⟨(A, B), Finset.mem_product.mpr ⟨hA, hB⟩, by simp [w, hne, x]⟩
  simp only at hAB
  have key : x ∈ {y ∈ (E ×ˢ E).biUnion w | y ∈ A} ↔ x ∈ {y ∈ (E ×ˢ E).biUnion w | y ∈ B} := by
    rw [hAB]
  simp only [Finset.mem_filter, hxs, true_and] at key
  exact hx key

open scoped Classical in
/-- **Engelking–Karłowicz.** For infinite `M` and `|V| ≤ |M|` there are `2^|M|` independent
functions from `M` to `V`. -/
theorem exists_funIndependent [Infinite M] [Nonempty V] (hV : #V ≤ #M) :
    ∃ h : Set M → M → V, FunIndependent h := by
  let Q := Finset M × Finset (Finset M × V)
  have hM : #M * #M = #M := mul_eq_self (aleph0_le_mk M)
  have h1 : #(Finset M × V) ≤ #M := by
    rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite]
    exact (mul_le_mul' le_rfl hV).trans hM.le
  have hQ : #Q ≤ #M := by
    rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite M,
      mk_finset_of_infinite (Finset M × V)]
    exact (mul_le_mul' le_rfl h1).trans hM.le
  obtain ⟨e⟩ := (Cardinal.le_def Q M).mp hQ
  let σ : M → Q := Function.invFun e
  have hσ : Function.Surjective σ := Function.invFun_surjective e.injective
  let h : Set M → M → V := fun A m ↦
    if hx : ∃ w, ({x ∈ (σ m).1 | x ∈ A}, w) ∈ (σ m).2 then hx.choose
    else Classical.arbitrary V
  refine ⟨h, fun E v ↦ ?_⟩
  obtain ⟨s, hs⟩ := exists_finset_injOn_trace E
  let R : Finset (Finset M × V) := E.image fun A ↦ ({x ∈ s | x ∈ A}, v A)
  obtain ⟨m, hm⟩ := hσ (s, R)
  refine ⟨m, fun A hA ↦ ?_⟩
  have key : ∀ w, ({x ∈ (σ m).1 | x ∈ A}, w) ∈ (σ m).2 ↔ w = v A := by
    rw [hm]
    intro w
    constructor
    · intro hw
      obtain ⟨B, hB, hBA⟩ := Finset.mem_image.mp hw
      simp only [Prod.mk.injEq] at hBA
      rw [← hBA.2, hs hB hA hBA.1]
    · rintro rfl
      exact Finset.mem_image.mpr ⟨A, hA, rfl⟩
  have hex : ∃ w, ({x ∈ (σ m).1 | x ∈ A}, w) ∈ (σ m).2 := ⟨v A, (key _).mpr rfl⟩
  simp only [h, dite_eq_left hex]
  exact (key _).mp hex.choose_spec

/-- The set of points realizing a finite pattern. -/
def pattern (h : Φ → M → V) (c : J → M) (E : Finset Φ) (v : Φ → V) : Set J :=
  {x | ∀ φ ∈ E, h φ (c x) = v φ}

/-- The functions indexed by `Ψ` are independent modulo `F`: every finite pattern on `Ψ` meets
every member of `F`. -/
def Ind (h : Φ → M → V) (c : J → M) (F : Filter J) (Ψ : Set Φ) : Prop :=
  ∀ E : Finset Φ, (E : Set Φ) ⊆ Ψ → ∀ v : Φ → V, ∀ X ∈ F, (X ∩ pattern h c E v).Nonempty

variable {h : Φ → M → V} {c : J → M} {F G : Filter J} {Ψ Ψ' : Set Φ}

/-- Independence passes to subfamilies. -/
theorem Ind.mono (hI : Ind h c F Ψ) (hΨ : Ψ' ⊆ Ψ) : Ind h c F Ψ' :=
  fun E hE ↦ hI E (hE.trans hΨ)

/-- Independence passes to weaker filters. -/
theorem Ind.of_le (hI : Ind h c G Ψ) (hGF : G ≤ F) : Ind h c F Ψ :=
  fun E hE v X hX ↦ hI E hE v X (hGF hX)

/-- A filter modulo which some family is independent is proper. -/
theorem Ind.neBot [Nonempty V] (hI : Ind h c F Ψ) : F.NeBot := by
  refine ⟨fun hbot ↦ ?_⟩
  obtain ⟨x, hx, -⟩ := hI ∅ (by simp) (fun _ ↦ Classical.arbitrary _) ∅ (by simp [hbot])
  exact hx

/-- Independence modulo each member of a directed family gives independence modulo its
infimum. -/
theorem Ind.iInf {ι : Type} [Nonempty ι] {F : ι → Filter J} (hI : ∀ i, Ind h c (F i) Ψ)
    (hd : Directed (· ≥ ·) F) : Ind h c (⨅ i, F i) Ψ := by
  intro E hE v X hX
  obtain ⟨i, hi⟩ := (mem_iInf_of_directed hd X).mp hX
  exact hI i E hE v X hi

/-- An independent family stays independent modulo the pullback of a proper filter along the
other coordinate of a product. -/
theorem ind_comap_fst {B : Type} {h : Φ → M → V} (hh : FunIndependent h) (r : Filter B)
    [r.NeBot] : Ind h Prod.snd (comap Prod.fst r) univ := by
  intro E _ v X hX
  obtain ⟨Y, hY, hYX⟩ := mem_comap.mp hX
  obtain ⟨b, hb⟩ := r.nonempty_of_mem hY
  obtain ⟨m, hm⟩ := hh E v
  exact ⟨(b, m), hYX hb, hm⟩

/-- **Deciding a set** (Kunen 1972, Lemma 3.5): a set or its complement can be added after
removing finitely many functions. -/
theorem Ind.decide (hI : Ind h c F Ψ) (A : Set J) :
    ∃ F' ≤ F, ∃ E : Finset Φ, (E : Set Φ) ⊆ Ψ ∧ (A ∈ F' ∨ Aᶜ ∈ F') ∧
      Ind h c F' (Ψ \ E) := by
  classical
  by_cases hA : Ind h c (F ⊓ 𝓟 A) Ψ
  · exact ⟨F ⊓ 𝓟 A, inf_le_left, ∅, by simp,
      Or.inl (mem_inf_of_right (mem_principal_self A)), by simpa using hA⟩
  simp only [Ind, not_forall] at hA
  obtain ⟨E, hE, v, X, hX, hne⟩ := hA
  rw [not_nonempty_iff_eq_empty] at hne
  refine ⟨F ⊓ 𝓟 (pattern h c E v), inf_le_left, E, hE, Or.inr ?_, ?_⟩
  · rw [mem_inf_principal] at hX ⊢
    filter_upwards [hX] with x hx hxP hxA
    exact (Set.eq_empty_iff_forall_notMem.mp hne) x ⟨hx hxA, hxP⟩
  · intro E' hE' v' X' hX'
    rw [mem_inf_principal] at hX'
    obtain ⟨x, hx, hxp⟩ := hI (E ∪ E') (by
        rw [Finset.coe_union]; exact union_subset hE (hE'.trans sdiff_subset))
      (fun φ ↦ if φ ∈ E then v φ else v' φ) _ hX'
    have hxP : x ∈ pattern h c E v := fun φ hφ ↦ by
      simpa [hφ] using hxp φ (Finset.mem_union_left _ hφ)
    refine ⟨x, hx hxP, fun φ hφ ↦ ?_⟩
    have hφE : φ ∉ E := fun h' ↦ (hE' hφ).2 h'
    simpa [hφE] using hxp φ (Finset.mem_union_right _ hφ)

/-- The members of `G` attached to all pairs of distinct points of a finite set. -/
def pairMeet (G : J → J → Set J) (t : Finset J) : Set J :=
  {x | ∀ a ∈ t, ∀ b ∈ t, a ≠ b → x ∈ G a b}

/-- A finite meet of members of a filter is a member. -/
theorem pairMeet_mem {G : J → J → Set J} (hG : ∀ a b, G a b ∈ F) (t : Finset J) :
    pairMeet G t ∈ F := by
  classical
  have : pairMeet G t = ⋂ a ∈ t, ⋂ b ∈ t, {x | a ≠ b → x ∈ G a b} := by
    ext x; simp [pairMeet]
  rw [this, biInter_finset_mem]
  intro a _
  rw [biInter_finset_mem]
  intro b _
  by_cases hab : a = b
  · simp [hab]
  · simpa [hab] using hG a b

/-- **Pairwise refinement** (a pairwise form of Kunen 1972, Lemma 3.6): spending one function
whose values are finite subsets of `J`, a family of members of `F` indexed by pairs is refined by
a family indexed by points. -/
theorem Ind.refine {h : Φ → M → Finset J} {c : J → M} {F : Filter J} {Ψ : Set Φ}
    (hI : Ind h c F Ψ) {φ₀ : Φ} (hφ₀ : φ₀ ∈ Ψ) (G : J → J → Set J) (hG : ∀ a b, G a b ∈ F) :
    ∃ F' ≤ F, ∃ W : J → Set J, (∀ a, W a ∈ F') ∧ (∀ a b, a ≠ b → W a ∩ W b ⊆ G a b) ∧
      Ind h c F' (Ψ \ {φ₀}) := by
  classical
  let W' : Finset J → Set J := fun t ↦
    {x | t ⊆ h φ₀ (c x) ∧ x ∈ pairMeet G (h φ₀ (c x))}
  have hW'd : Directed (· ≥ ·) fun t ↦ 𝓟 (W' t) := by
    intro s t
    refine ⟨s ∪ t, ?_, ?_⟩ <;> simp only [ge_iff_le, principal_mono] <;> rintro x ⟨hx, hx'⟩
    · exact ⟨Finset.subset_union_left.trans hx, hx'⟩
    · exact ⟨Finset.subset_union_right.trans hx, hx'⟩
  refine ⟨F ⊓ ⨅ t, 𝓟 (W' t), inf_le_left, fun a ↦ W' {a}, fun a ↦
    mem_inf_of_right (mem_iInf_of_mem {a} (mem_principal_self _)), ?_, ?_⟩
  · rintro a b hab x ⟨⟨ha, hx⟩, ⟨hb, -⟩⟩
    exact hx a (ha (Finset.mem_singleton_self a)) b (hb (Finset.mem_singleton_self b)) hab
  · intro E hE v X hX
    obtain ⟨X₁, hX₁, X₂, hX₂, rfl⟩ := mem_inf_iff.mp hX
    obtain ⟨t, ht⟩ := (mem_iInf_of_directed hW'd X₂).mp hX₂
    rw [mem_principal] at ht
    obtain ⟨x, ⟨hx₁, hxP⟩, hxp⟩ := hI (insert φ₀ E)
      (by rw [Finset.coe_insert]; exact insert_subset hφ₀ (hE.trans sdiff_subset))
      (fun φ ↦ if φ = φ₀ then t else v φ) _ (inter_mem hX₁ (pairMeet_mem hG t))
    have h₀ : h φ₀ (c x) = t := by simpa using hxp φ₀ (Finset.mem_insert_self _ _)
    refine ⟨x, ⟨hx₁, ht ⟨h₀.ge, by rw [h₀]; exact hxP⟩⟩, fun φ hφ ↦ ?_⟩
    have hne : φ ≠ φ₀ := fun h' ↦ (hE hφ).2 h'
    simpa [hne] using hxp φ (Finset.mem_insert_of_mem hφ)

end TopologyByExample.OpenProblems.Solutions.TbeOp0375

end

end _Consolidated_002

-- Source: TbeOp0646/Graph.lean
section _Consolidated_003

/-!
# An infinite family of pairwise nonembeddable finite graphs

Join consecutive integers along the horizontal axis by three arcs, adding a fourth
arc at both ends of the chain. Every vertex is the root of a triod. At every other
point the horizontal projection is locally injective. Thus embeddings preserve
vertices. By the intermediate value theorem they also preserve adjacency and cannot
decrease the number of parallel arcs between adjacent vertices. Both ends must then
be used and the length of the chain is determined.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function TopologicalSpace Topology
open scoped unitInterval
noncomputable section

namespace TopologyByExample.OpenProblems.Op0646.Chain

private def width (n i : ℕ) : ℕ := if i = 0 ∨ i = n + 2 then 4 else 3

private theorem three_le (n i : ℕ) : 3 ≤ width n i := by
  unfold width
  split <;> decide

private def vertex (i : ℕ) : ℝ × ℝ := (i, 0)

private def arc (i k : ℕ) (t : I) : ℝ × ℝ :=
  (i + t.val, k * (t.val * (1 - t.val)))

private theorem arc_zero (i k : ℕ) : arc i k 0 = vertex i := by simp [arc, vertex]

private theorem arc_one (i k : ℕ) : arc i k 1 = vertex (i + 1) := by simp [arc, vertex]

private theorem continuous_arc (i k : ℕ) : Continuous (arc i k) :=
  (continuous_const.add continuous_subtypeVal).prodMk
    (continuous_const.mul (continuous_subtypeVal.mul (continuous_const.sub continuous_subtypeVal)))

private theorem arc_eq {i k l : ℕ} {t u : I} (ht : t ∈ Ioo (0 : I) 1)
    (h : arc i k t = arc i l u) : k = l := by
  have htu : t = u := Subtype.ext (add_left_cancel (congrArg Prod.fst h : (i : ℝ) + t.val =
    (i : ℝ) + u.val))
  subst u
  have hpos := mul_pos (unitInterval.coe_pos.mpr ht.1)
    (sub_pos.mpr (unitInterval.coe_lt_one.mpr ht.2))
  exact Nat.cast_injective (R := ℝ) (mul_right_cancel₀ hpos.ne' (congrArg Prod.snd h))

private def block (n i : ℕ) : Set (ℝ × ℝ) := ⋃ k : Fin (width n i), range (arc i k)

private theorem left_mem (n i : ℕ) : vertex i ∈ block n i :=
  mem_iUnion.mpr ⟨⟨0, by have := three_le n i; omega⟩, 0, arc_zero ..⟩

private theorem right_mem (n i : ℕ) : vertex (i + 1) ∈ block n i :=
  mem_iUnion.mpr ⟨⟨0, by have := three_le n i; omega⟩, 1, arc_one ..⟩

/-- The chain of length `n + 3` realized in the plane. -/
def graph (n : ℕ) : Set (ℝ × ℝ) := ⋃ i : Fin (n + 3), block n i

private theorem vertex_mem {n i : ℕ} (hi : i ≤ n + 3) : vertex i ∈ graph n := by
  rcases hi.eq_or_lt with rfl | h
  · exact mem_iUnion.mpr ⟨⟨n + 2, by omega⟩, right_mem n (n + 2)⟩
  · exact mem_iUnion.mpr ⟨⟨i, h⟩, left_mem n i⟩

private theorem arc_mem {n i k : ℕ} (hi : i < n + 3) (hk : k < width n i) (t : I) :
    arc i k t ∈ graph n :=
  mem_iUnion.mpr ⟨⟨i, hi⟩, mem_iUnion.mpr ⟨⟨k, hk⟩, t, rfl⟩⟩

private theorem mem_graph {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ graph n) :
    ∃ (i : Fin (n + 3)) (k : Fin (width n i)) (t : I), arc i k t = p := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp
  obtain ⟨k, hk⟩ := mem_iUnion.mp hi
  exact ⟨i, k, hk⟩

instance (n : ℕ) : CompactSpace (graph n) :=
  isCompact_iff_compactSpace.mp (isCompact_iUnion fun _ ↦
    isCompact_iUnion fun _ ↦ isCompact_range (continuous_arc ..))

instance (n : ℕ) : ConnectedSpace (graph n) := by
  refine isConnected_iff_connectedSpace.mp ⟨⟨vertex 0, vertex_mem (by omega)⟩, ?_⟩
  apply IsPreconnected.iUnion_of_chain
  · intro i
    exact isPreconnected_iUnion ⟨vertex i, mem_iInter.mpr fun _ ↦ ⟨0, arc_zero ..⟩⟩
      fun _ ↦ isPreconnected_range (continuous_arc ..)
  · intro i
    induction i using Fin.lastCases with
    | last =>
      rw [Fin.orderSucc_last]
      exact ⟨_, left_mem .., left_mem ..⟩
    | cast j =>
      rw [Fin.orderSucc_castSucc]
      exact ⟨_, right_mem .., left_mem ..⟩

instance (n : ℕ) : Nontrivial (graph n) := by
  refine ⟨⟨⟨vertex 0, vertex_mem (by omega)⟩, ⟨vertex 1, vertex_mem (by omega)⟩, fun h ↦ ?_⟩⟩
  have : vertex 0 = vertex 1 := congrArg Subtype.val h
  simp [vertex] at this

private theorem small_interval {U : Set I} (hU : U ∈ 𝓝 (0 : I)) :
    ∃ b : I, b ∈ Ioo (0 : I) 1 ∧ Icc 0 b ⊆ U := by
  obtain ⟨ε, hε, h⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨b, hb, hb'⟩ := exists_between (lt_min hε zero_lt_one)
  obtain ⟨hbε, hb1⟩ := lt_min_iff.mp hb'
  refine ⟨⟨b, hb.le, hb1.le⟩, ⟨hb, hb1⟩, fun t ht ↦ h ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, (show ((0 : I) : ℝ) = 0 from rfl),
    sub_zero, abs_of_nonneg t.prop.1]
  exact lt_of_le_of_lt ht.2 hbε

/-- A triod in the plane cannot have locally one-to-one horizontal projection at its root. -/
private theorem triod {G U : Set (ℝ × ℝ)} {p : ℝ × ℝ} (hU : IsOpen U) (hp : p ∈ U)
    (q : Fin 3 → I → ℝ × ℝ) (hc : ∀ k, Continuous (q k)) (hg : ∀ k t, q k t ∈ G)
    (hz : ∀ k, q k 0 = p) (hn : ∀ k, ∀ t ∈ Ioo (0 : I) 1, q k t ≠ p)
    (hd : ∀ k l, ∀ t ∈ Ioo (0 : I) 1, ∀ u ∈ Ioo (0 : I) 1, q k t = q l u → k = l) :
    ¬ InjOn Prod.fst (G ∩ U) := by
  intro h
  choose b hb hu using fun k ↦ small_interval ((hc k).continuousAt.preimage_mem_nhds
    (hU.mem_nhds (show q k 0 ∈ U by rwa [hz])))
  let a (k : Fin 3) := (q k (b k)).1
  have hne (k) : a k ≠ p.1 := by
    apply mt (h (x₁ := q k (b k)) (x₂ := p)
      ⟨hg .., hu k (right_mem_Icc.mpr (hb k).1.le)⟩ ⟨hz k ▸ hg k 0, hp⟩)
    exact hn k _ (hb k)
  have cross (k : Fin 3) {r : ℝ} (hr : r ≠ p.1)
      (hbetween : p.1 ≤ r ∧ r ≤ a k ∨ a k ≤ r ∧ r ≤ p.1) :
      ∃ t ∈ Ioo (0 : I) 1, q k t ∈ U ∧ (q k t).1 = r := by
    have hc' : Continuous (Prod.fst ∘ q k) := continuous_fst.comp (hc k)
    have he : r ∈ (Prod.fst ∘ q k) '' Icc 0 (b k) := by
      rcases hbetween with h1 | h2
      · apply intermediate_value_Icc (hb k).1.le hc'.continuousOn
        simpa only [mem_Icc, comp_apply, hz, a] using h1
      · apply intermediate_value_Icc' (hb k).1.le hc'.continuousOn
        simpa only [mem_Icc, comp_apply, hz, a] using h2
    obtain ⟨t, ht, he⟩ := he
    refine ⟨t, ⟨lt_of_le_of_ne ht.1 fun h0 ↦ hr ?_, ht.2.trans_lt (hb k).2⟩, hu k ht, he⟩
    rw [← he, ← h0, comp_apply, hz]
  obtain ⟨k, l, hkl, he⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun i ↦ decide (a i < p.1)) (by simp)
  have hex : ∃ r : ℝ, r ≠ p.1 ∧
      (p.1 ≤ r ∧ r ≤ a k ∨ a k ≤ r ∧ r ≤ p.1) ∧
      (p.1 ≤ r ∧ r ≤ a l ∨ a l ≤ r ∧ r ≤ p.1) := by
    have he' : a k < p.1 ↔ a l < p.1 := by simpa using he
    rcases (hne k).lt_or_gt with hlt | hgt
    · have hm := max_lt hlt (he'.mp hlt)
      exact ⟨_, hm.ne, .inr ⟨le_max_left .., hm.le⟩, .inr ⟨le_max_right .., hm.le⟩⟩
    · have hm := lt_min hgt ((hne l).lt_or_gt.resolve_left (mt he'.mpr hgt.not_gt))
      exact ⟨_, hm.ne', .inl ⟨hm.le, min_le_left ..⟩, .inl ⟨hm.le, min_le_right ..⟩⟩
  obtain ⟨r, hr, hk, hl⟩ := hex
  obtain ⟨t, ht, htU, hte⟩ := cross k hr hk
  obtain ⟨u, hu', huU, hue⟩ := cross l hr hl
  exact hkl (hd k l t ht u hu' (h ⟨hg .., htU⟩ ⟨hg .., huU⟩ (hte.trans hue.symm)))

private theorem same_index {i j : ℕ} {t : ℝ} {u : I} (ht : t ∈ Ioo (0 : ℝ) 1)
    (h : (i : ℝ) + t = j + u.val) : i = j := by
  have hi : i < j + 1 := by
    rw [← Nat.cast_lt (α := ℝ), Nat.cast_add_one]
    linarith [ht.1, u.prop.2]
  have hj : j < i + 1 := by
    rw [← Nat.cast_lt (α := ℝ), Nat.cast_add_one]
    linarith [ht.2, u.prop.1]
  omega

private theorem local_projection {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ graph n)
    (hn : ¬ ∃ i ≤ n + 3, p = vertex i) :
    ∃ U : Set (ℝ × ℝ), IsOpen U ∧ p ∈ U ∧ InjOn Prod.fst (graph n ∩ U) := by
  classical
  obtain ⟨i, k, t, ht⟩ := mem_graph hp
  have hit : t ∈ Ioo (0 : I) 1 := by
    refine ⟨lt_of_le_of_ne (show 0 ≤ t from t.prop.1) fun h ↦ ?_,
      lt_of_le_of_ne (show t ≤ 1 from t.prop.2) fun h ↦ ?_⟩
    · exact hn ⟨i, i.isLt.le, by rw [← ht, ← h, arc_zero]⟩
    · exact hn ⟨i + 1, i.isLt, by rw [← ht, h, arc_one]⟩
  let W (j l : ℕ) := if p ∈ range (arc j l) then univ else (range (arc j l))ᶜ
  let U := ⋂ j : Fin (n + 3), ⋂ l : Fin (width n j), W j l
  have hW (j l : ℕ) : IsOpen (W j l) := by
    unfold W
    split
    · exact isOpen_univ
    · exact (isCompact_range (continuous_arc ..)).isClosed.isOpen_compl
  have hsub : graph n ∩ U ⊆ range (arc i k) := by
    intro q hq
    obtain ⟨j, l, v, hv⟩ := mem_graph hq.1
    have hp' : p ∈ range (arc j l) := by
      by_contra h
      have hw := mem_iInter.mp (mem_iInter.mp hq.2 j) l
      rw [show W j l = (range (arc j l))ᶜ from ite_eq_right h] at hw
      exact hw ⟨v, hv⟩
    obtain ⟨u, hu⟩ := hp'
    have he := ht.trans hu.symm
    have hij : i = j := Fin.ext (same_index ⟨unitInterval.coe_pos.mpr hit.1,
      unitInterval.coe_lt_one.mpr hit.2⟩ (congrArg Prod.fst he))
    subst j
    have hkl : k = l := Fin.ext (arc_eq hit he)
    subst l
    exact ⟨v, hv⟩
  refine ⟨U, isOpen_iInter_of_finite fun _ ↦ isOpen_iInter_of_finite fun _ ↦ hW ..,
    mem_iInter.mpr fun j ↦ mem_iInter.mpr fun l ↦ ?_, InjOn.mono hsub ?_⟩
  · unfold W
    split
    · exact mem_univ _
    · assumption
  · rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩ he
    exact congrArg (arc i k) (Subtype.ext (add_left_cancel
      (show (i.val : ℝ) + u.val = i.val + v.val from he)))

variable {n m : ℕ} {f : ℝ × ℝ → ℝ × ℝ}

private theorem vertex_of_triod (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) {z : ℝ × ℝ}
    (p : Fin 3 → I → ℝ × ℝ) (hc : ∀ k, Continuous (p k)) (hg : ∀ k t, p k t ∈ graph n)
    (hz : ∀ k, p k 0 = z) (hn : ∀ k, ∀ t ∈ Ioo (0 : I) 1, p k t ≠ z)
    (hd : ∀ k l, ∀ t ∈ Ioo (0 : I) 1, ∀ u ∈ Ioo (0 : I) 1, p k t = p l u → k = l) :
    ∃ j ≤ m + 3, f z = vertex j := by
  have hzg : z ∈ graph n := hz 0 ▸ hg 0 0
  by_contra h
  obtain ⟨U, hU, hu, hπ⟩ := local_projection (ht hzg) h
  refine triod hU hu (fun k ↦ f ∘ p k) (fun k ↦ hf.comp_continuous (hc k) (hg k))
    (fun k t ↦ ht (hg k t)) (fun k ↦ congrArg f (hz k))
    (fun k t ht' he ↦ hn k t ht' (hi (hg ..) hzg he))
    (fun k l t h1 u h2 he ↦ hd k l t h1 u h2 (hi (hg ..) (hg ..) he)) hπ

private theorem vertex_image (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) (i : ℕ) (hle : i ≤ n + 3) :
    ∃ j ≤ m + 3, f (vertex i) = vertex j := by
  rcases hle.lt_or_eq with h | rfl
  · refine vertex_of_triod hf ht hi (fun k ↦ arc i k) (fun _ ↦ continuous_arc ..)
      (fun k t ↦ arc_mem h (k.isLt.trans_le (three_le ..)) t) (fun _ ↦ arc_zero ..)
      (fun k t ht' h0 ↦ ?_) (fun k l t h1 u _ he ↦ Fin.ext (arc_eq h1 he))
    have he : (i : ℝ) + t.val = i := congrArg Prod.fst h0
    linarith [unitInterval.coe_pos.mpr ht'.1]
  · have hσ (t : I) (h : t ∈ Ioo (0 : I) 1) : σ t ∈ Ioo (0 : I) 1 := by
      exact ⟨unitInterval.coe_pos.mp (sub_pos.mpr (unitInterval.coe_lt_one.mpr h.2)),
        unitInterval.coe_lt_one.mp (sub_lt_self _ (unitInterval.coe_pos.mpr h.1))⟩
    refine vertex_of_triod hf ht hi (fun k ↦ arc (n + 2) k ∘ σ)
      (fun _ ↦ (continuous_arc ..).comp unitInterval.continuous_symm)
      (fun k t ↦ arc_mem (by omega) (k.isLt.trans_le (three_le ..)) _)
      (fun k ↦ by rw [comp_apply, unitInterval.symm_zero, arc_one]) (fun k t ht' h0 ↦ ?_)
      (fun k l t h1 u _ he ↦ Fin.ext (arc_eq (hσ t h1) he))
    have he : ((n + 2 : ℕ) : ℝ) + (σ t).val = ((n + 3 : ℕ) : ℝ) := congrArg Prod.fst h0
    rw [Nat.cast_add_one (n + 2)] at he
    linarith [unitInterval.coe_lt_one.mpr (hσ t ht').2]

/-- Every first coordinate strictly between the image endpoints must accommodate
one distinct crossing per parallel arc. -/
private theorem crossing (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) {i : ℕ} (h : i < n + 3) {r : ℝ}
    (hr : (f (vertex i)).1 < r ∧ r < (f (vertex (i + 1))).1 ∨
      (f (vertex (i + 1))).1 < r ∧ r < (f (vertex i)).1) :
    ∃ g : Fin (width n i) → ℝ × ℝ, (∀ k, g k ∈ graph m ∧ (g k).1 = r) ∧ Injective g := by
  have hit (k : Fin (width n i)) :
      ∃ t ∈ Ioo (0 : I) 1, (f (arc i k t)).1 = r := by
    have hc : Continuous (Prod.fst ∘ f ∘ arc i k) :=
      continuous_fst.comp (hf.comp_continuous (continuous_arc ..) (arc_mem h k.isLt))
    have he : r ∈ range (Prod.fst ∘ f ∘ arc i k) := by
      rcases hr with h₁ | h₂
      · apply intermediate_value_univ 0 1 hc
        simp only [comp_apply, arc_zero, arc_one, mem_Icc]
        exact ⟨h₁.1.le, h₁.2.le⟩
      · apply intermediate_value_univ 1 0 hc
        simp only [comp_apply, arc_zero, arc_one, mem_Icc]
        exact ⟨h₂.1.le, h₂.2.le⟩
    obtain ⟨t, ht⟩ := he
    refine ⟨t, ⟨lt_of_le_of_ne (show 0 ≤ t from t.prop.1) fun h0 ↦ ?_,
      lt_of_le_of_ne (show t ≤ 1 from t.prop.2) fun h1 ↦ ?_⟩, ht⟩
    · rw [← h0, comp_apply, comp_apply, arc_zero] at ht
      rcases hr with h | h
      · exact h.1.ne ht
      · exact h.2.ne' ht
    · rw [h1, comp_apply, comp_apply, arc_one] at ht
      rcases hr with h | h
      · exact h.2.ne' ht
      · exact h.1.ne ht
  choose t ht' he using hit
  refine ⟨fun k ↦ f (arc i k (t k)), fun k ↦ ⟨ht (arc_mem h k.isLt _), he k⟩, ?_⟩
  intro k l hkl
  exact Fin.ext (arc_eq (ht' k) (hi (arc_mem h k.isLt _) (arc_mem h l.isLt _) hkl))

private theorem integer_fiber {p : ℝ × ℝ} (hp : p ∈ graph m) {j : ℕ} (he : p.1 = j) :
    p = vertex j := by
  obtain ⟨i, k, t, rfl⟩ := mem_graph hp
  change (i.val : ℝ) + t.val = j at he
  have hlo : i.val ≤ j := by
    rw [← Nat.cast_le (α := ℝ)]
    linarith [t.prop.1]
  have hhi : j ≤ i.val + 1 := by
    rw [← Nat.cast_le (α := ℝ), Nat.cast_add_one]
    linarith [t.prop.2]
  refine Prod.ext he ?_
  rcases (show j = i.val ∨ j = i.val + 1 by omega) with rfl | rfl
  · have hz : t.val = 0 := by linarith
    simp [arc, vertex, hz]
  · rw [Nat.cast_add_one] at he
    have ho : t.val = 1 := by linarith
    simp [arc, vertex, ho]

private theorem half_fiber {p : ℝ × ℝ} (hp : p ∈ graph m) {j : ℕ}
    (he : p.1 = (j : ℝ) + 1 / 2) :
    ∃ k : Fin (width m j), p.2 = (k.val : ℝ) * (1 / 2 * (1 - 1 / 2)) := by
  obtain ⟨⟨i, hi⟩, k, t, rfl⟩ := mem_graph hp
  change (i : ℝ) + t.val = (j : ℝ) + 1 / 2 at he
  obtain rfl : j = i := same_index (by norm_num : (1 / 2 : ℝ) ∈ Ioo 0 1) he.symm
  have hh : t.val = 1 / 2 := add_left_cancel he
  exact ⟨k, by simp only [arc, hh]⟩

private theorem consecutive (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) {i : ℕ} (h : i < n + 3) {a b : ℕ}
    (ha : f (vertex i) = vertex a) (hb : f (vertex (i + 1)) = vertex b) :
    (a + 1 = b ∨ b + 1 = a) ∧ width n i ≤ width m (min a b) := by
  have hne : a ≠ b := by
    intro he
    have eq := hi (vertex_mem h.le) (vertex_mem h) (ha.trans ((congrArg vertex he).trans hb.symm))
    have : (i : ℝ) = ((i + 1 : ℕ) : ℝ) := congrArg Prod.fst eq
    rw [Nat.cast_add_one] at this
    linarith
  have hadj : a + 1 = b ∨ b + 1 = a := by
    by_contra hd
    let j := min a b + 1
    have hmid : a < j ∧ j < b ∨ b < j ∧ j < a := by unfold j; omega
    obtain ⟨g, hg, hginj⟩ := crossing hf ht hi h (r := j) (by
      rw [ha, hb]
      simpa only [vertex, Nat.cast_lt] using hmid)
    have hconst (k) := integer_fiber (hg k).1 (hg k).2
    have h3 := three_le n i
    have he : (⟨0, by omega⟩ : Fin (width n i)) = ⟨1, by omega⟩ :=
      hginj ((hconst _).trans (hconst _).symm)
    simp at he
  refine ⟨hadj, ?_⟩
  obtain ⟨g, hg, hginj⟩ := crossing hf ht hi h (r := ((min a b : ℕ) : ℝ) + 1 / 2) (by
    rw [ha, hb]
    simp only [vertex]
    rcases hadj with rfl | rfl
    · rw [min_eq_left (Nat.le_succ _), Nat.cast_add_one]
      left
      constructor <;> linarith
    · rw [min_eq_right (Nat.le_succ _), Nat.cast_add_one]
      right
      constructor <;> linarith)
  choose k hk using fun l ↦ half_fiber (hg l).1 (hg l).2
  have hki : Injective k := by
    intro x y he
    apply hginj
    exact Prod.ext ((hg x).2.trans (hg y).2.symm) (by rw [hk x, hk y, he])
  simpa using Fintype.card_le_of_injective k hki

private theorem equal_length (c : ℕ → ℕ) (hb : ∀ i ≤ n + 3, c i ≤ m + 3)
    (hi : InjOn c (Iic (n + 3)))
    (ha : ∀ i < n + 3, (c i + 1 = c (i + 1) ∨ c (i + 1) + 1 = c i) ∧
      width n i ≤ width m (min (c i) (c (i + 1)))) : n = m := by
  have hnm : n ≤ m := by
    let d : Fin (n + 4) → Fin (m + 4) := fun i ↦ ⟨c i, Nat.lt_succ_of_le (hb i
      (Nat.le_of_lt_succ i.isLt))⟩
    have hd : Injective d := fun i j h ↦ Fin.ext (hi (Nat.le_of_lt_succ i.isLt)
      (Nat.le_of_lt_succ j.isLt) (congrArg Fin.val h))
    have h := Fintype.card_le_of_injective d hd
    simp only [Fintype.card_fin] at h
    omega
  have end_hit (i : ℕ) (he : i = 0 ∨ i = n + 2) :
      ∃ j, (j = i ∨ j = i + 1) ∧ (c j = 0 ∨ c j = m + 3) := by
    obtain ⟨hadj, hw⟩ := ha i (by omega)
    have h : min (c i) (c (i + 1)) = 0 ∨ min (c i) (c (i + 1)) = m + 2 := by
      by_contra hn
      simp only [width, ite_eq_left he, ite_eq_right hn] at hw
      omega
    by_cases h₁ : c i = 0 ∨ c i = m + 3
    · exact ⟨i, .inl rfl, h₁⟩
    · exact ⟨i + 1, .inr rfl, by omega⟩
  have span (i j : ℕ) (h : i ≤ j) (hj : j ≤ n + 3) :
      c i + i ≤ c j + j ∧ c j + i ≤ c i + j := by
    induction j, h using Nat.le_induction with
    | base => exact ⟨le_rfl, le_rfl⟩
    | succ j h ih =>
      have := ih (by omega)
      have := (ha j (by omega)).1
      omega
  obtain ⟨a, ha', ha₀⟩ := end_hit 0 (.inl rfl)
  obtain ⟨b, hb', hb₀⟩ := end_hit (n + 2) (.inr rfl)
  have hne : c a ≠ c b := fun h ↦ (show a ≠ b by omega)
    (hi (show a ≤ n + 3 by omega) (show b ≤ n + 3 by omega) h)
  have := span a b (by omega) (by omega)
  omega

private theorem equal_of_mapsTo (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) : n = m := by
  choose! c hb hc using vertex_image hf ht hi
  refine equal_length c hb ?_ fun i h ↦ consecutive hf ht hi h (hc i h.le) (hc _ h)
  intro i (h : i ≤ n + 3) j (h' : j ≤ n + 3) he
  have eq := hi (vertex_mem h) (vertex_mem h')
    ((hc i h).trans ((congrArg vertex he).trans (hc j h').symm))
  exact Nat.cast_injective (R := ℝ) (congrArg Prod.fst eq)

/-- These connected compacta form an antichain under topological embedding. -/
theorem antichain (n m : ℕ) (g : graph n → graph m) (hc : Continuous g) (hi : Injective g) :
    n = m := by
  let f : ℝ × ℝ → ℝ × ℝ := extend Subtype.val (Subtype.val ∘ g) id
  have he (x : graph n) : f x = (g x).val :=
    Subtype.val_injective.extend_apply (Subtype.val ∘ g) id x
  apply equal_of_mapsTo (f := f)
  · rw [continuousOn_iff_continuous_domRestrict,
      show (graph n).domRestrict f = Subtype.val ∘ g from funext he]
    exact continuous_subtypeVal.comp hc
  · exact fun x hx ↦ (he ⟨x, hx⟩).symm ▸ (g ⟨x, hx⟩).property
  · intro x hx y hy h
    have he' := (he ⟨x, hx⟩).symm.trans (h.trans (he ⟨y, hy⟩))
    exact congrArg Subtype.val (hi (Subtype.ext he'))

end TopologyByExample.OpenProblems.Op0646.Chain

end
end

end _Consolidated_003

-- Source: TbeOp0688/LindelofLimits.lean
section _Consolidated_004

/-!
# Joint ultrafilter limits over an interval and a Lindelöf space

For every map `f` from the reals to a Lindelöf space there is an ultrafilter on `ℝ`, containing
no singleton and converging in the usual topology to a point of `[0, 1]`, along which `f`
converges. It is obtained by refining the cocountable filter on `[0, 1]`, which is closed under
countable intersections. This is a helper for TBE-OP-0688.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0688

/-- A map from the reals to a Lindelöf space converges along a free ultrafilter which
also converges in the usual topology of the real line. -/
theorem exists_joint_limit {Y : Type} [TopologicalSpace Y] [LindelofSpace Y] (f : ℝ → Y) :
    ∃ (F : Ultrafilter ℝ) (a : ℝ) (y : Y), (F : Filter ℝ) ≤ 𝓝 a ∧
      Tendsto f F (𝓝 y) ∧ ∀ x : ℝ, ({x}ᶜ : Set ℝ) ∈ (F : Filter ℝ) := by
  let K := Icc (0 : ℝ) 1
  let L := (cocountable : Filter ℝ) ⊓ 𝓟 K
  have : NeBot L := by
    apply frequently_mem_iff_neBot.mp
    intro h
    have hc := mem_cocountable.mp (show Kᶜ ∈ cocountable from h)
    have hc' : K.Countable := by simpa using hc
    norm_num [K] at hc'
  have : CountableInterFilter (cocountable : Filter ℝ) := by
    exact ⟨fun s hs h => mem_cocountable.mpr (by
      rw [compl_sInter, sUnion_image]
      exact hs.biUnion (fun t ht => mem_cocountable.mp (h t ht)))⟩
  obtain ⟨y, -, hy⟩ := isLindelof_univ (f := map f L) (by simp)
  obtain ⟨F, hF, hfy⟩ := mapClusterPt_iff_ultrafilter.mp (show MapClusterPt y L f from hy)
  obtain ⟨a, -, ha⟩ := isCompact_Icc.ultrafilter_le_nhds F (hF.trans inf_le_right :
    (F : Filter ℝ) ≤ 𝓟 K)
  exact ⟨F, a, y, ha, hfy, fun x => (hF.trans inf_le_left)
    (mem_cocountable.mpr (by simp))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0688

end

end _Consolidated_004

-- Source: TbeOp1126/LexGroup.lean
section _Consolidated_005

/-!
# A non-metrizable linearly ordered group

`LexGroup` is the group of finitely supported functions `ω₁ → ℤ` under addition, ordered
lexicographically (compare at the least index where two functions differ), with the order
topology. It is a linearly ordered abelian group, hence a Hausdorff topological group.

It is densely ordered: below a positive element whose least nonzero coordinate sits at `i` lies
the indicator of any `β > i` (`denselyOrdered`). It is not metrizable
(`not_metrizableSpace`): given countably many positive elements, the indicator of an index above
all their leading indices is positive and smaller than all of them, so no countable family of
neighbourhoods of `0` is a neighbourhood base.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1126

/-- The lexicographically ordered group of finitely supported functions `ω₁ → ℤ`. -/
abbrev LexGroup : Type := Lex (OmegaOne →₀ ℤ)

namespace LexGroup

/-- The order topology on `LexGroup`. -/
noncomputable instance : TopologicalSpace LexGroup := Preorder.topology _

instance : OrderTopology LexGroup := ⟨rfl⟩

/-- `LexGroup` is a topological additive group. -/
example : IsTopologicalAddGroup LexGroup := inferInstance

/-- The indicator of the index `β`, as an element of `LexGroup`. -/
noncomputable def unit (β : OmegaOne) : LexGroup := toLex (Finsupp.single β 1)

/-- `unit β` vanishes below `β`. -/
theorem unit_apply_of_lt {β k : OmegaOne} (h : k < β) : ofLex (unit β) k = 0 :=
  Finsupp.single_eq_of_ne h.ne

/-- Each `unit β` is positive. -/
theorem unit_pos (β : OmegaOne) : 0 < unit β :=
  Finsupp.Lex.lt_iff.2 ⟨β, fun k hk ↦ (unit_apply_of_lt hk).symm, by simp [unit]⟩

/-- A positive element has a leading index, where it is positive and below which it vanishes. -/
theorem exists_leading_of_pos {p : LexGroup} (hp : 0 < p) :
    ∃ i, (∀ j < i, ofLex p j = 0) ∧ 0 < ofLex p i := by
  obtain ⟨i, hi, hpi⟩ := Finsupp.Lex.lt_iff.1 hp
  exact ⟨i, fun j hj ↦ (hi j hj).symm, hpi⟩

/-- If `β` lies beyond the leading index of a positive `p`, then `unit β < p`. -/
theorem unit_lt_of_lt {p : LexGroup} {i β : OmegaOne} (hi : ∀ j < i, ofLex p j = 0)
    (hpi : 0 < ofLex p i) (hβ : i < β) : unit β < p := by
  refine Finsupp.Lex.lt_iff.2 ⟨i, fun j hj ↦ ?_, ?_⟩
  · rw [unit_apply_of_lt (hj.trans hβ), hi j hj]
  · rwa [unit_apply_of_lt hβ]

/-- Every positive element of `LexGroup` lies above a positive element. -/
theorem exists_pos_lt {p : LexGroup} (hp : 0 < p) : ∃ d, 0 < d ∧ d < p := by
  obtain ⟨i, hi, hpi⟩ := exists_leading_of_pos hp
  obtain ⟨β, hβ⟩ := exists_gt i
  exact ⟨unit β, unit_pos β, unit_lt_of_lt hi hpi hβ⟩

/-- `LexGroup` is densely ordered. -/
instance denselyOrdered : DenselyOrdered LexGroup := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨d, hd, hdy⟩ := exists_pos_lt (sub_pos.2 hxy)
  refine ⟨x + d, lt_add_of_pos_right x hd, ?_⟩
  calc x + d < x + (y - x) := by gcongr
    _ = y := add_sub_cancel x y

/-- The neighbourhood filter of `0` in `LexGroup` is not countably generated. -/
theorem not_isCountablyGenerated_nhds_zero : ¬ (𝓝 (0 : LexGroup)).IsCountablyGenerated := by
  intro hcg
  obtain ⟨U, hU⟩ := (𝓝 (0 : LexGroup)).exists_antitone_basis
  have hu : ∀ n, ∃ u : LexGroup, 0 < u ∧ Ioo (-u) u ⊆ U n := by
    intro n
    obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hU.mem n)
    have hl' : (0 : LexGroup) < -l := neg_pos.2 hl
    refine ⟨min (-l) u, lt_min hl' hu, fun z hz ↦ hsub ⟨?_, ?_⟩⟩
    · exact (le_neg.2 (min_le_left (-l) u)).trans_lt hz.1
    · exact hz.2.trans_le (min_le_right _ _)
  choose u hu0 hus using hu
  choose i hi hpi using fun n ↦ exists_leading_of_pos (hu0 n)
  obtain ⟨β, -, hβ⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ i
  obtain ⟨n, -, hn⟩ := hU.toHasBasis.mem_iff.1
    (Ioo_mem_nhds (neg_neg_iff_pos.2 (unit_pos β)) (unit_pos β))
  have hmem : unit β ∈ Ioo (-u n) (u n) :=
    ⟨(neg_neg_iff_pos.2 (hu0 n)).trans (unit_pos β), unit_lt_of_lt (hi n) (hpi n) (hβ n)⟩
  exact lt_irrefl _ (hn (hus n hmem)).2

/-- **`LexGroup` is not metrizable.** -/
theorem not_metrizableSpace : ¬ TopologicalSpace.MetrizableSpace LexGroup := by
  intro h
  let := TopologicalSpace.metrizableSpaceMetric LexGroup
  exact not_isCountablyGenerated_nhds_zero inferInstance

end LexGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp1126

end

end _Consolidated_005

-- Source: TbeOp1348/CantorMap.lean
section _Consolidated_006

/-!
# A Cantor image from repeated clopen splittings

The bits record the choices along a nested sequence of clopen sets. Compactness
realizes every sequence of choices.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Set Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1348
private abbrev Cell (K : Type*) [TopologicalSpace K] := {s : Set K // IsClopen s ∧ s.Infinite}

variable {K : Type*} [TopologicalSpace K]

/-- A compact space in which each infinite clopen set splits into two infinite clopen
sets admits a continuous surjection onto the Cantor space, provided it is infinite. -/
theorem cantorImage_of_split [CompactSpace K] [Infinite K]
    (hsplit : ∀ s : Set K, IsClopen s → s.Infinite →
      ∃ a : Set K, IsClopen a ∧ a ⊆ s ∧ a.Infinite ∧ (s \ a).Infinite) :
    ∃ f : K → ℕ → Bool, Continuous f ∧ Surjective f := by
  classical
  choose a ha haS hainf hdiff using fun s : Cell K ↦ hsplit s.val s.property.1 s.property.2
  let L (s : Cell K) : Cell K := ⟨a s, ha s, hainf s⟩
  let R (s : Cell K) : Cell K := ⟨s.val \ a s, s.property.1.diff (ha s), hdiff s⟩
  let root : Cell K := ⟨univ, isClopen_univ, infinite_univ⟩
  let code : ℕ → Cell K → K → Bool := Nat.rec
    (fun s x ↦ if x ∈ a s then true else false)
    (fun _ prev s x ↦ if x ∈ a s then prev (L s) x else prev (R s) x)
  have cont (n : ℕ) (s : Cell K) : Continuous (code n s) := by
    induction n generalizing s with
    | zero =>
      apply continuous_if
      · simp [(ha s).frontier_eq]
      · exact continuous_const.continuousOn
      · exact continuous_const.continuousOn
    | succ n ih =>
      apply continuous_if
      · simp [(ha s).frontier_eq]
      · exact (ih (L s)).continuousOn
      · exact (ih (R s)).continuousOn
  refine ⟨fun x n ↦ code n root x, continuous_pi fun n ↦ cont n root, ?_⟩
  intro b
  let p : ℕ → Cell K := Nat.rec root (fun n s ↦ if b n = true then L s else R s)
  have dec (n : ℕ) : (p (n+1)).val ⊆ (p n).val := by
    by_cases h : b n = true
    · simpa [p, h, L] using haS (p n)
    · simp [p, h, R]
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (p n).val) dec (fun n ↦ (p n).property.2.nonempty)
    (p 0).property.1.isClosed.isCompact (fun n ↦ (p n).property.1.isClosed)
  have memp := mem_iInter.mp hx
  have side (n : ℕ) : x ∈ a (p n) ↔ b n = true := by
    have hh := memp (n+1)
    by_cases hb : b n = true
    · simpa [hb] using (show x ∈ a (p n) by simpa [p, hb, L] using hh)
    · have hnot : x ∉ a (p n) := (show x ∈ (p n).val \ a (p n) by
          simpa [p, hb, R] using hh).2
      simp [hnot, hb]
  have bit (k n : ℕ) : code k (p n) x = b (n+k) := by
    induction k generalizing n with
    | zero => cases hb : b n <;> simp [code, side, hb]
    | succ k ih =>
      have hh := ih (n+1)
      rw [show n + 1 + k = n + (k + 1) by omega] at hh
      by_cases hb : b n = true <;> simpa [code, p, side, hb] using hh
  exact ⟨x, funext fun n ↦ by simpa [p] using bit n 0⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1348

end

end _Consolidated_006

-- Source: TbeOp2241/GapFunction.lean
section _Consolidated_007

/-!
# A gap function on a compact linearly ordered space

Let `X` be a compact linearly ordered topological space, `Y ⊆ X` a closed set with at least two
points whose complement consists of isolated points, and `γ : X → X` injective on `Yᶜ`. We
construct `f : X → X` sending each point of `Yᶜ` into `Y`, avoiding `γ`, such that for every
infinite `A ⊆ Yᶜ` the closures of `A` and of `f '' A` meet (`exists_gap_function`).

For `q ∉ Y` let `a q` be the greatest point of `Y` below `q` and `b q` the least point of `Y`
above `q` (when they exist), and let `c q` be a point chosen in the order-connected component of
`q` in `Yᶜ` (depending only on the component). Then `f q` is `a q` if `q ≤ c q` and `b q`
otherwise, except that `f q` must avoid `γ q`, in which case the other endpoint (or, failing that,
any point of `Y` other than `γ q`) is used. An infinite `A ⊆ Yᶜ` accumulates at some `x ∈ Y`,
from the left or from the right. If `Y` accumulates at `x` from the same side, the endpoints of
the gaps of points of `A` near `x` also tend to `x`; otherwise the points of `A` near `x` lie in a
single gap whose chosen point is on the far side, so `f` sends them to `x` itself.

This abstracts the map `f` and Claim 1 in the proof of Theorem 4.2 of J. Nikiel, S. Purisch,
L. B. Treybig, *Separable zero-dimensional spaces which are continuous images of ordered
compacta*, Houston J. Math. 24 (1998), no. 1, 45–56; the argument here (one-sided accumulation
instead of monotone sequences) is our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.NikielPurischTreybig

open Set Filter Topology

namespace GapFun

variable {X : Type*}

/-- A chosen point of `S` if `S` is nonempty, and `d` otherwise. -/
noncomputable def pick (S : Set X) (d : X) : X :=
  open Classical in if h : S.Nonempty then h.some else d

/-- `pick S d` lies in `S` when `S` is nonempty. -/
theorem pick_mem {S : Set X} (h : S.Nonempty) (d : X) : pick S d ∈ S := by
  rw [pick, dite_eq_left h]; exact h.some_mem

/-- For nonempty `S`, `pick S d` does not depend on `d`. -/
theorem pick_congr {S : Set X} (h : S.Nonempty) (d d' : X) : pick S d = pick S d' := by
  rw [pick, pick, dite_eq_left h, dite_eq_left h]

variable [LinearOrder X]

/-- The chosen point of the order-connected component of `q` in `Yᶜ`. -/
noncomputable def cpt (Y : Set X) (q : X) : X := pick (ordConnectedComponent Yᶜ q) q

/-- The greatest point of `Y` below `q`, when there is one. -/
noncomputable def below (Y : Set X) (q : X) : X := pick {y | IsGreatest (Y ∩ Iic q) y} q

/-- The least point of `Y` above `q`, when there is one. -/
noncomputable def above (Y : Set X) (q : X) : X := pick {y | IsLeast (Y ∩ Ici q) y} q

/-- The gap function: an endpoint of the gap of `q` in `Y`, avoiding `γ q`. The points `y₀`, `y₁`
are two distinct points of `Y` used as a last resort. -/
noncomputable def gapFun (Y : Set X) (γ : X → X) (y₀ y₁ : X) (q : X) : X :=
  open Classical in
  if q ≤ cpt Y q then
    (if (Y ∩ Iic q).Nonempty ∧ below Y q ≠ γ q then below Y q
     else if (Y ∩ Ici q).Nonempty ∧ above Y q ≠ γ q then above Y q
     else if γ q = y₀ then y₁ else y₀)
  else
    (if (Y ∩ Ici q).Nonempty ∧ above Y q ≠ γ q then above Y q
     else if (Y ∩ Iic q).Nonempty ∧ below Y q ≠ γ q then below Y q
     else if γ q = y₀ then y₁ else y₀)

/-- Points of the same component of `Yᶜ` have the same chosen point. -/
theorem cpt_eq {Y : Set X} {q₀ q : X} (hq₀ : q₀ ∉ Y) (h : uIcc q₀ q ⊆ Yᶜ) :
    cpt Y q = cpt Y q₀ := by
  rw [cpt, cpt, ← ordConnectedComponent_eq h]
  exact pick_congr (nonempty_ordConnectedComponent.2 hq₀) _ _

/-- For `q ∉ Y`, the chosen point lies in the component of `q` in `Yᶜ`. -/
theorem cpt_mem {Y : Set X} {q : X} (hq : q ∉ Y) : cpt Y q ∈ ordConnectedComponent Yᶜ q :=
  pick_mem (nonempty_ordConnectedComponent.2 hq) _

/-- If `q ≤ cpt Y q`, the gap function prefers the lower endpoint. -/
theorem gapFun_of_le {Y : Set X} {γ : X → X} {y₀ y₁ q : X} (hc : q ≤ cpt Y q)
    (hA : (Y ∩ Iic q).Nonempty) (hγ : below Y q ≠ γ q) : gapFun Y γ y₀ y₁ q = below Y q := by
  rw [gapFun, ite_eq_left hc, ite_eq_left ⟨hA, hγ⟩]

/-- If `cpt Y q < q`, the gap function prefers the upper endpoint. -/
theorem gapFun_of_not_le {Y : Set X} {γ : X → X} {y₀ y₁ q : X} (hc : ¬ q ≤ cpt Y q)
    (hB : (Y ∩ Ici q).Nonempty) (hγ : above Y q ≠ γ q) : gapFun Y γ y₀ y₁ q = above Y q := by
  rw [gapFun, ite_eq_right hc, ite_eq_left ⟨hB, hγ⟩]

variable [TopologicalSpace X] [OrderTopology X] [CompactSpace X]

/-- `below Y q` is the greatest point of `Y` below `q`, when one exists. -/
theorem isGreatest_below {Y : Set X} (hY : IsClosed Y) {q : X} (h : (Y ∩ Iic q).Nonempty) :
    IsGreatest (Y ∩ Iic q) (below Y q) :=
  pick_mem (S := {y | IsGreatest (Y ∩ Iic q) y})
    ((hY.inter isClosed_Iic).isCompact.exists_isGreatest h) q

/-- `above Y q` is the least point of `Y` above `q`, when one exists. -/
theorem isLeast_above {Y : Set X} (hY : IsClosed Y) {q : X} (h : (Y ∩ Ici q).Nonempty) :
    IsLeast (Y ∩ Ici q) (above Y q) :=
  pick_mem (S := {y | IsLeast (Y ∩ Ici q) y}) ((hY.inter isClosed_Ici).isCompact.exists_isLeast h) q

/-- For `q ∉ Y`, the lower endpoint is strictly below `q`. -/
theorem below_lt {Y : Set X} (hY : IsClosed Y) {q : X} (hq : q ∉ Y) (h : (Y ∩ Iic q).Nonempty) :
    below Y q < q := by
  obtain ⟨⟨h1, h2⟩, -⟩ := isGreatest_below hY h
  exact lt_of_le_of_ne h2 fun he => hq (he ▸ h1)

/-- For `q ∉ Y`, the upper endpoint is strictly above `q`. -/
theorem lt_above {Y : Set X} (hY : IsClosed Y) {q : X} (hq : q ∉ Y) (h : (Y ∩ Ici q).Nonempty) :
    q < above Y q := by
  obtain ⟨⟨h1, h2⟩, -⟩ := isLeast_above hY h
  exact lt_of_le_of_ne h2 fun he => hq (he ▸ h1)

/-- The gap function takes values in `Y` avoiding `γ`. -/
theorem gapFun_mem {Y : Set X} (hY : IsClosed Y) {γ : X → X} {y₀ y₁ : X} (h₀ : y₀ ∈ Y)
    (h₁ : y₁ ∈ Y) (h₀₁ : y₀ ≠ y₁) (q : X) :
    gapFun Y γ y₀ y₁ q ∈ Y ∧ gapFun Y γ y₀ y₁ q ≠ γ q := by
  rw [gapFun]
  split_ifs with hc hA hB he hB' hA' he'
  · exact ⟨(isGreatest_below hY hA.1).1.1, hA.2⟩
  · exact ⟨(isLeast_above hY hB.1).1.1, hB.2⟩
  · exact ⟨h₁, fun h => h₀₁ (he.symm.trans h.symm)⟩
  · exact ⟨h₀, fun h => he h.symm⟩
  · exact ⟨(isLeast_above hY hB'.1).1.1, hB'.2⟩
  · exact ⟨(isGreatest_below hY hA'.1).1.1, hA'.2⟩
  · exact ⟨h₁, fun h => h₀₁ (he'.symm.trans h.symm)⟩
  · exact ⟨h₀, fun h => he' h.symm⟩

/-- When both endpoints exist, the gap function picks one of them. -/
theorem gapFun_eq_or {Y : Set X} (hY : IsClosed Y) {γ : X → X} {y₀ y₁ q : X} (hq : q ∉ Y)
    (hA : (Y ∩ Iic q).Nonempty) (hB : (Y ∩ Ici q).Nonempty) :
    gapFun Y γ y₀ y₁ q = below Y q ∨ gapFun Y γ y₀ y₁ q = above Y q := by
  have hne : below Y q ≠ above Y q := (below_lt hY hq hA).trans (lt_above hY hq hB) |>.ne
  have key : below Y q ≠ γ q ∨ above Y q ≠ γ q := by
    by_contra h
    push Not at h
    exact hne (h.1.trans h.2.symm)
  rw [gapFun]
  split_ifs <;> first
    | exact Or.inl rfl
    | exact Or.inr rfl
    | (exfalso; rcases key with k | k <;> simp_all)

/-- If a set `A ⊆ Yᶜ` accumulates at `x ∈ Y` from the left, then `x` lies in the
closure of its image under the gap function. -/
theorem mem_closure_image_of_left {Y : Set X} (hY : IsClosed Y) {γ : X → X}
    (hγ : InjOn γ Yᶜ) (y₀ y₁ : X) {A : Set X} (hAY : A ⊆ Yᶜ) {x : X} (hx : x ∈ Y)
    (hfr : ∃ᶠ z in 𝓝[<] x, z ∈ A) : x ∈ closure (gapFun Y γ y₀ y₁ '' A) := by
  have hex : ∀ w < x, ∃ z ∈ A, z ∈ Ioo w x := fun w hw =>
    (hfr.and_eventually (Ioo_mem_nhdsLT hw)).exists
  obtain ⟨z₀, -, hz₀⟩ := (hfr.and_eventually self_mem_nhdsWithin).exists
  by_cases hC : ∀ v < x, (Y ∩ Ioo v x).Nonempty
  · rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨l, hl, hlt⟩ := exists_Ioc_subset_of_mem_nhds ht ⟨z₀, hz₀⟩
    obtain ⟨u, huY, hu⟩ := hC l hl
    obtain ⟨q, hqA, hq⟩ := hex u hu.2
    have hqY := hAY hqA
    have hA : (Y ∩ Iic q).Nonempty := ⟨u, huY, hq.1.le⟩
    have hB : (Y ∩ Ici q).Nonempty := ⟨x, hx, hq.2.le⟩
    have ha := isGreatest_below hY hA
    have hb := isLeast_above hY hB
    refine ⟨gapFun Y γ y₀ y₁ q, hlt ?_, q, hqA, rfl⟩
    rcases gapFun_eq_or hY hqY hA hB (γ := γ) (y₀ := y₀) (y₁ := y₁) with h | h <;> rw [h]
    · exact ⟨hu.1.trans_le (ha.2 ⟨huY, hq.1.le⟩), (below_lt hY hqY hA).le.trans hq.2.le⟩
    · exact ⟨hu.1.trans (hq.1.trans (lt_above hY hqY hB)), hb.2 ⟨hx, hq.2.le⟩⟩
  · push Not at hC
    obtain ⟨v, hv, hvY⟩ := hC
    have hvY' : ∀ y ∈ Y, y ∉ Ioo v x := fun y hy hyI =>
      eq_empty_iff_forall_notMem.1 hvY y ⟨hy, hyI⟩
    obtain ⟨q₀, hq₀A, hq₀⟩ := hex v hv
    have hc₀ := cpt_mem (hAY hq₀A)
    have hc₀x : cpt Y q₀ < x := by
      by_contra h
      push Not at h
      exact mem_ordConnectedComponent.1 hc₀ (mem_uIcc.2 (Or.inl ⟨hq₀.2.le, h⟩)) hx
    have key : ∀ q ∈ A, max v (cpt Y q₀) < q → q < x → γ q ≠ x → gapFun Y γ y₀ y₁ q = x := by
      intro q hqA hvq hqx hγq
      have hq : q ∈ Ioo v x := ⟨(le_max_left _ _).trans_lt hvq, hqx⟩
      have hsub : uIcc q₀ q ⊆ Yᶜ := fun y hy hyY =>
        hvY' y hyY (ordConnected_Ioo.uIcc_subset hq₀ hq hy)
      have hc : ¬ q ≤ cpt Y q := by
        rw [cpt_eq (hAY hq₀A) hsub, not_le]
        exact (le_max_right _ _).trans_lt hvq
      have hB : (Y ∩ Ici q).Nonempty := ⟨x, hx, hqx.le⟩
      have hb := isLeast_above hY hB
      have hbx : above Y q = x := by
        refine le_antisymm (hb.2 ⟨hx, hqx.le⟩) (not_lt.1 fun h => hvY' _ hb.1.1 ⟨?_, h⟩)
        exact hq.1.trans_le hb.1.2
      rw [gapFun_of_not_le hc hB (hbx ▸ hγq.symm), hbx]
    obtain ⟨q₁, hq₁A, hq₁⟩ := hex _ (max_lt hv hc₀x)
    by_cases hγ₁ : γ q₁ = x
    · obtain ⟨q₂, hq₂A, hq₂⟩ := hex q₁ hq₁.2
      have hγ₂ : γ q₂ ≠ x := fun h =>
        hq₂.1.ne' (hγ (hAY hq₂A) (hAY hq₁A) (h.trans hγ₁.symm))
      exact subset_closure ⟨q₂, hq₂A, key q₂ hq₂A (hq₁.1.trans hq₂.1) hq₂.2 hγ₂⟩
    · exact subset_closure ⟨q₁, hq₁A, key q₁ hq₁A hq₁.1 hq₁.2 hγ₁⟩

/-- If a set `A ⊆ Yᶜ` accumulates at `x ∈ Y` from the right, then `x` lies in the closure of its
image under the gap function. -/
theorem mem_closure_image_of_right {Y : Set X} (hY : IsClosed Y) {γ : X → X}
    (hγ : InjOn γ Yᶜ) (y₀ y₁ : X) {A : Set X} (hAY : A ⊆ Yᶜ) {x : X} (hx : x ∈ Y)
    (hfr : ∃ᶠ z in 𝓝[>] x, z ∈ A) : x ∈ closure (gapFun Y γ y₀ y₁ '' A) := by
  have hex : ∀ w, x < w → ∃ z ∈ A, z ∈ Ioo x w := fun w hw =>
    (hfr.and_eventually (Ioo_mem_nhdsGT hw)).exists
  obtain ⟨z₀, -, hz₀⟩ := (hfr.and_eventually self_mem_nhdsWithin).exists
  by_cases hC : ∀ w, x < w → (Y ∩ Ioo x w).Nonempty
  · rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨l, hl, hlt⟩ := exists_Ico_subset_of_mem_nhds ht ⟨z₀, hz₀⟩
    obtain ⟨u, huY, hu⟩ := hC l hl
    obtain ⟨q, hqA, hq⟩ := hex u hu.1
    have hqY := hAY hqA
    have hA : (Y ∩ Iic q).Nonempty := ⟨x, hx, hq.1.le⟩
    have hB : (Y ∩ Ici q).Nonempty := ⟨u, huY, hq.2.le⟩
    have ha := isGreatest_below hY hA
    have hb := isLeast_above hY hB
    refine ⟨gapFun Y γ y₀ y₁ q, hlt ?_, q, hqA, rfl⟩
    rcases gapFun_eq_or hY hqY hA hB (γ := γ) (y₀ := y₀) (y₁ := y₁) with h | h <;> rw [h]
    · exact ⟨ha.2 ⟨hx, hq.1.le⟩, ((below_lt hY hqY hA).trans hq.2).trans hu.2⟩
    · exact ⟨hq.1.le.trans (lt_above hY hqY hB).le, (hb.2 ⟨huY, hq.2.le⟩).trans_lt hu.2⟩
  · push Not at hC
    obtain ⟨w, hw, hwY⟩ := hC
    have hwY' : ∀ y ∈ Y, y ∉ Ioo x w := fun y hy hyI =>
      eq_empty_iff_forall_notMem.1 hwY y ⟨hy, hyI⟩
    obtain ⟨q₀, hq₀A, hq₀⟩ := hex w hw
    have hc₀ := cpt_mem (hAY hq₀A)
    have hc₀x : x < cpt Y q₀ := by
      by_contra h
      push Not at h
      exact mem_ordConnectedComponent.1 hc₀ (mem_uIcc.2 (Or.inr ⟨h, hq₀.1.le⟩)) hx
    have key : ∀ q ∈ A, x < q → q < min w (cpt Y q₀) → γ q ≠ x → gapFun Y γ y₀ y₁ q = x := by
      intro q hqA hxq hqw hγq
      have hq : q ∈ Ioo x w := ⟨hxq, hqw.trans_le (min_le_left _ _)⟩
      have hsub : uIcc q₀ q ⊆ Yᶜ := fun y hy hyY =>
        hwY' y hyY (ordConnected_Ioo.uIcc_subset hq₀ hq hy)
      have hc : q ≤ cpt Y q := by
        rw [cpt_eq (hAY hq₀A) hsub]
        exact (hqw.trans_le (min_le_right _ _)).le
      have hA : (Y ∩ Iic q).Nonempty := ⟨x, hx, hxq.le⟩
      have ha := isGreatest_below hY hA
      have hax : below Y q = x := by
        refine le_antisymm (not_lt.1 fun h => hwY' _ ha.1.1 ⟨h, ?_⟩) (ha.2 ⟨hx, hxq.le⟩)
        exact ha.1.2.trans_lt hq.2
      rw [gapFun_of_le hc hA (hax ▸ hγq.symm), hax]
    obtain ⟨q₁, hq₁A, hq₁⟩ := hex _ (lt_min hw hc₀x)
    by_cases hγ₁ : γ q₁ = x
    · obtain ⟨q₂, hq₂A, hq₂⟩ := hex q₁ hq₁.1
      have hγ₂ : γ q₂ ≠ x := fun h =>
        hq₂.2.ne (hγ (hAY hq₂A) (hAY hq₁A) (h.trans hγ₁.symm))
      exact subset_closure ⟨q₂, hq₂A, key q₂ hq₂A hq₂.1 (hq₂.2.trans hq₁.2) hγ₂⟩
    · exact subset_closure ⟨q₁, hq₁A, key q₁ hq₁A hq₁.1 hq₁.2 hγ₁⟩

end GapFun

open GapFun in
/-- **Gap function.** In a compact linearly ordered space, let `Y` be a closed set with at least two
points whose complement consists of isolated points, and let `γ` be injective on `Yᶜ`. Then there
is `f : X → X` sending each point `x ∉ Y` to a point of `Y` other than `γ x`, such that for every
infinite `A ⊆ Yᶜ` the closures of `A` and of `f '' A` meet. -/
theorem exists_gap_function {X : Type*} [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    [CompactSpace X] {Y : Set X} (hY : IsClosed Y) (hiso : ∀ x ∉ Y, IsOpen ({x} : Set X))
    (γ : X → X) (hγ : Set.InjOn γ Yᶜ) (hY2 : ∃ a ∈ Y, ∃ b ∈ Y, a ≠ b) :
    ∃ f : X → X, (∀ x ∉ Y, f x ∈ Y ∧ f x ≠ γ x) ∧
      ∀ A ⊆ Yᶜ, A.Infinite → (closure A ∩ closure (f '' A)).Nonempty := by
  obtain ⟨y₀, h₀, y₁, h₁, h₀₁⟩ := hY2
  refine ⟨gapFun Y γ y₀ y₁, fun x _ => gapFun_mem hY h₀ h₁ h₀₁ x, fun A hAY hA => ?_⟩
  obtain ⟨x, hx⟩ := hA.exists_accPt_principal
  have hcl : x ∈ closure A := mem_closure_iff_clusterPt.2 hx.clusterPt
  rw [accPt_iff_frequently_nhdsNE] at hx
  have hxY : x ∈ Y := by
    by_contra hxY
    refine hx ?_
    filter_upwards [nhdsWithin_le_nhds ((hiso x hxY).mem_nhds rfl), self_mem_nhdsWithin]
      with y h1 h2 using absurd h1 h2
  rw [← nhdsLT_sup_nhdsGT, frequently_sup] at hx
  rcases hx with hx | hx
  · exact ⟨x, hcl, mem_closure_image_of_left hY hγ y₀ y₁ hAY hxY hx⟩
  · exact ⟨x, hcl, mem_closure_image_of_right hY hγ y₀ y₁ hAY hxY hx⟩

end TopologyByExample.NikielPurischTreybig

end

end _Consolidated_007

-- Source: TbeOp2578/Splitting.lean
section _Consolidated_008

/-!
# A splitting set in the cube indexed by `ω₁ ⊕ ω₁`

This file holds the combinatorial half of the proof that `[0, 1]^{ω₁}` does not have the complete
invariance property. The index set is `J = ω₁ ⊕ ω₁`: the coordinates `Sum.inl γ` are
*constrained* and the coordinates `Sum.inr γ` are *free*, and both have rank `γ` (`rk`).

* `exists_closed_rank`: for any assignment of countable sets `A j ⊆ J`, there is a countable
  ordinal `δ`, the supremum of a strictly increasing sequence below it, such that the set of
  coordinates of rank below `δ` is closed under `A`. This replaces the club-set argument of
  Koszmider's Lemma 3 and Theorem 12 (only one such ordinal is needed).
* `splitSet`: the closed set of `{0, 1}`-valued points `x` such that, for each `δ` that is the
  limit of a strictly increasing sequence, the value at the constrained coordinate `δ` is forced
  by the free coordinates along a fixed cofinal sequence `seq δ`: a `0` at position `n` forces
  the parity of `n`. This explicit set replaces the inverse-limit recursion of Koszmider's
  Theorem 13; it has the same role (a "splitting set").
* `approx δ m`: points of `splitSet` that agree with the constant `1` on more and more
  coordinates of rank below `δ`, and whose constrained coordinate `δ` is forced to be the parity
  of `m` (`tendsto_approx`, `approx_mem_splitSet`).

Reference: P. Koszmider, *On the complete invariance property in some uncountable products*,
Canad. Math. Bull. 35 (1992), 221–229 (read in full). The construction here is the agents' own
simplification of the paper's splitting set; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompleteInvariance

/-- The rank of a coordinate of `OmegaOne ⊕ OmegaOne`: its ordinal in either copy. -/
def rk : OmegaOne ⊕ OmegaOne → OmegaOne := Sum.elim id id

/-- `s` is a strictly increasing sequence below `δ` with supremum `δ`. -/
def IsCof (δ : OmegaOne) (s : ℕ → OmegaOne) : Prop :=
  StrictMono s ∧ (∀ n, s n < δ) ∧ ∀ γ < δ, ∃ n, γ < s n

/-- The coordinates of rank at most `γ` form a countable set. -/
theorem countable_rk_le (γ : OmegaOne) : {j : OmegaOne ⊕ OmegaOne | rk j ≤ γ}.Countable := by
  have h : {j : OmegaOne ⊕ OmegaOne | rk j ≤ γ} = Sum.inl '' Iic γ ∪ Sum.inr '' Iic γ := by
    ext (j | j) <;> simp [rk]
  rw [h]
  exact ((OmegaOne.countable_Iic γ).image _).union ((OmegaOne.countable_Iic γ).image _)

/-- **Closure ordinal.** For countable sets `A j`, some `δ`, the supremum of a strictly increasing
sequence below it, has the set of coordinates of rank below `δ` closed under `A`. -/
theorem exists_closed_rank (A : OmegaOne ⊕ OmegaOne → Set (OmegaOne ⊕ OmegaOne))
    (hA : ∀ j, (A j).Countable) :
    ∃ δ s, IsCof δ s ∧ ∀ j, rk j < δ → ∀ k ∈ A j, rk k < δ := by
  have hS : ∀ γ : OmegaOne, ∃ b, γ < b ∧ ∀ j, rk j ≤ γ → ∀ k ∈ A j, rk k < b := by
    intro γ
    have hc : (⋃ j ∈ {j | rk j ≤ γ}, rk '' A j).Countable :=
      (countable_rk_le γ).biUnion fun j _ ↦ (hA j).image _
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.insert γ)
    refine ⟨Order.succ b, (hb (mem_insert _ _)).trans_lt (Order.lt_succ b), ?_⟩
    intro j hj k hk
    refine (hb (mem_insert_of_mem _ ?_)).trans_lt (Order.lt_succ b)
    exact mem_biUnion hj (mem_image_of_mem _ hk)
  choose g hg using hS
  let d : ℕ → OmegaOne := fun n ↦ g^[n] ⊥
  have hd : ∀ n, d (n + 1) = g (d n) := fun n ↦ Function.iterate_succ_apply' g n ⊥
  have hmono : StrictMono d := strictMono_nat_of_lt_succ fun n ↦ by rw [hd]; exact (hg _).1
  have hbdd : BddAbove (range d) := OmegaOne.bddAbove_of_countable (countable_range d)
  have hle : ∀ n, d n ≤ ⨆ n, d n := fun n ↦ le_ciSup hbdd n
  have hlt : ∀ n, d n < ⨆ n, d n := fun n ↦ (hmono (Nat.lt_succ_self n)).trans_le (hle _)
  refine ⟨⨆ n, d n, d, ⟨hmono, hlt, fun γ hγ ↦ (lt_ciSup_iff hbdd).1 hγ⟩, ?_⟩
  intro j hj k hk
  obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).1 hj
  exact ((hg (d n)).2 j hn.le k hk).trans_le (by rw [← hd]; exact hle _)

/-- A fixed cofinal sequence for each `δ` that has one (an arbitrary sequence otherwise). -/
noncomputable def seq (δ : OmegaOne) : ℕ → OmegaOne :=
  open Classical in if h : ∃ s, IsCof δ s then h.choose else fun _ ↦ ⊥

/-- The chosen sequence is cofinal whenever some cofinal sequence exists. -/
theorem seq_spec {δ : OmegaOne} (h : ∃ s, IsCof δ s) : IsCof δ (seq δ) := by
  unfold seq
  split_ifs
  exact h.choose_spec

/-- The parity of `n` as a point of `[0, 1]`: `0` for even `n`, `1` for odd `n`. -/
noncomputable def par (n : ℕ) : unitInterval :=
  open Classical in if Even n then 0 else 1

/-- The splitting set: `{0, 1}`-valued points in which, for every `δ` with a cofinal sequence, a
`0` at the free coordinate `seq δ n` forces the value `par n` at the constrained coordinate `δ`. -/
def splitSet : Set (OmegaOne ⊕ OmegaOne → unitInterval) :=
  {x | (∀ j, x j = 0 ∨ x j = 1) ∧
    ∀ δ, (∃ s, IsCof δ s) → ∀ n, x (Sum.inr (seq δ n)) = 1 ∨ x (Sum.inl δ) = par n}

/-- The splitting set is closed. -/
theorem isClosed_splitSet : IsClosed splitSet := by
  have h01 : ∀ (j : OmegaOne ⊕ OmegaOne) (c : unitInterval),
      IsClosed {x : OmegaOne ⊕ OmegaOne → unitInterval | x j = c} :=
    fun j c ↦ isClosed_eq (continuous_apply j) continuous_const
  rw [splitSet, ofPred_and]
  refine IsClosed.inter ?_ ?_
  · simp only [ofPred_forall, ofPred_or]
    exact isClosed_iInter fun j ↦ (h01 j 0).union (h01 j 1)
  · simp only [ofPred_forall, ofPred_or]
    exact isClosed_iInter fun δ ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun n ↦
      (h01 _ 1).union (h01 _ _)

/-- The constant point `1` lies in the splitting set. -/
theorem one_mem_splitSet : (fun _ ↦ 1 : OmegaOne ⊕ OmegaOne → unitInterval) ∈ splitSet :=
  ⟨fun _ ↦ Or.inr rfl, fun _ _ _ ↦ Or.inl rfl⟩

/-- In a point of the splitting set, a `0` at the free coordinate `seq δ n` forces the
constrained coordinate `δ` to be `par n`. -/
theorem splitSet_forced {x : OmegaOne ⊕ OmegaOne → unitInterval} (hx : x ∈ splitSet)
    {δ : OmegaOne} (hδ : ∃ s, IsCof δ s) {n : ℕ} (h0 : x (Sum.inr (seq δ n)) = 0) :
    x (Sum.inl δ) = par n := by
  refine (hx.2 δ hδ n).resolve_left ?_
  rw [h0]
  exact fun h ↦ zero_ne_one (congrArg Subtype.val h)

/-- The approximating points: `0` at the free coordinate `seq δ m` and at the constrained
coordinates that this forces to be `0`, and `1` elsewhere. -/
noncomputable def approx (δ : OmegaOne) (m : ℕ) : OmegaOne ⊕ OmegaOne → unitInterval :=
  open Classical in
  Sum.elim (fun γ ↦ if (∃ s, IsCof γ s) ∧ ∃ n, Even n ∧ seq γ n = seq δ m then 0 else 1)
    (fun η ↦ if η = seq δ m then 0 else 1)

/-- The approximating points lie in the splitting set. -/
theorem approx_mem_splitSet (δ : OmegaOne) (m : ℕ) : approx δ m ∈ splitSet := by
  classical
  refine ⟨fun j ↦ ?_, fun γ hγ n ↦ ?_⟩
  · rcases j with γ | η <;> simp only [approx, Sum.elim_inl, Sum.elim_inr] <;>
      split_ifs <;> simp
  · simp only [approx, Sum.elim_inl, Sum.elim_inr]
    by_cases he : seq γ n = seq δ m
    · right
      by_cases hn : Even n
      · have h1 : (∃ s, IsCof γ s) ∧ ∃ n, Even n ∧ seq γ n = seq δ m := ⟨hγ, n, hn, he⟩
        simp only [h1, par, hn, and_self, ite_true]
      · have : ¬ ((∃ s, IsCof γ s) ∧ ∃ n, Even n ∧ seq γ n = seq δ m) := by
          rintro ⟨-, n', hn', he'⟩
          have := (seq_spec hγ).1.injective (he'.trans he.symm)
          exact hn (this ▸ hn')
        simp only [this, par, hn, ite_false]
    · left
      simp only [he, ite_false]

/-- The approximating point `approx δ m` has `0` at the free coordinate `seq δ m`. -/
theorem approx_inr_seq (δ : OmegaOne) (m : ℕ) : approx δ m (Sum.inr (seq δ m)) = 0 := by
  simp [approx]

/-- On each coordinate of rank below `δ`, the approximating points are eventually `1`. -/
theorem eventually_approx_eq_one {δ : OmegaOne} (hδ : ∃ s, IsCof δ s)
    {j : OmegaOne ⊕ OmegaOne} (hj : rk j < δ) : ∀ᶠ m in atTop, approx δ m j = 1 := by
  classical
  obtain ⟨hmono, -, hcof⟩ := seq_spec hδ
  obtain ⟨N, hN⟩ := hcof (rk j) hj
  filter_upwards [eventually_ge_atTop N] with m hm
  have hlt : rk j < seq δ m := hN.trans_le (hmono.monotone hm)
  rcases j with γ | η
  · simp only [approx, Sum.elim_inl]
    have : ¬ ((∃ s, IsCof γ s) ∧ ∃ n, Even n ∧ seq γ n = seq δ m) := by
      rintro ⟨hγ, n, -, he⟩
      have : seq γ n < γ := (seq_spec hγ).2.1 n
      exact absurd (he ▸ this) (not_lt.2 hlt.le)
    simp only [this, ite_false]
  · simp only [approx, Sum.elim_inr]
    have hne : η ≠ seq δ m := hlt.ne
    simp only [hne, ite_false]

end TopologyByExample.CompleteInvariance

end

end _Consolidated_008

-- Source: TbeOp2874/Tightness.lean
section _Consolidated_009

/-!
# Countable tightness of countably supported products of countable spaces

A countable set of points can represent every finite pattern on the coordinates in its
own support. The remaining coordinates impose no further restrictions on these points.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2874

private theorem finite_patterns {I X : Type*} {E : I → Type*} [∀ i, Countable (E i)]
    (e : X → ∀ i, E i) (A : Set X) (F : Finset I) :
    ∃ R ⊆ A, R.Countable ∧ ∀ a ∈ A, ∃ b ∈ R, ∀ i ∈ F, e a i = e b i := by
  classical
  let view (x : A) (i : F) := e x.val i.val
  choose rep hrep using fun y : range view ↦ y.property
  refine ⟨range (fun y ↦ (rep y).val), ?_, countable_range _, ?_⟩
  · rintro _ ⟨y, rfl⟩
    exact (rep y).property
  · intro a ha
    let y : range view := ⟨view ⟨a, ha⟩, mem_range_self _⟩
    exact ⟨(rep y).val, mem_range_self y, fun i hi ↦ (congrFun (hrep y) ⟨i, hi⟩).symm⟩

/-- An induced subspace of a product of countable spaces has countable tightness if every
point differs from a fixed base point in only countably many coordinates. -/
theorem countable_tightness {I X : Type*} {E : I → Type*} [∀ i, TopologicalSpace (E i)]
    [∀ i, Countable (E i)] [TopologicalSpace X] {e : X → ∀ i, E i}
    (he : IsInducing e) (o : ∀ i, E i) (hsupp : ∀ x, {i | e x i ≠ o i}.Countable) :
    CountablyTightSpace X := by
  classical
  constructor
  intro A x hx
  choose R hRA hcR hR using finite_patterns e A
  let points (S : Set I) := ⋃ F ∈ {F : Finset I | (F : Set I) ⊆ S}, R F
  have hpts {S : Set I} (hS : S.Countable) : (points S).Countable := by
    have h := (countable_ofPred_finite_subset hS).preimage (Finset.coe_injective (α := I))
    have hidx : {F : Finset I | (F : Set I) ⊆ S}.Countable :=
      h.mono fun F hF ↦ show (F : Set I).Finite ∧ (F : Set I) ⊆ S from
        ⟨F.finite_toSet, hF⟩
    exact hidx.biUnion fun F _ ↦ hcR F
  let step (S : Set I) := S ∪ ⋃ b ∈ points S, {i | e b i ≠ o i}
  let S : ℕ → Set I := fun n ↦ step^[n] {i | e x i ≠ o i}
  have hsucc n : S (n + 1) = step (S n) := Function.iterate_succ_apply' _ _ _
  have hmono : Monotone S :=
    monotone_nat_of_le_succ fun n ↦ (hsucc n) ▸ subset_union_left
  have hcS n : (S n).Countable := by
    induction n with
    | zero => exact hsupp x
    | succ n ih => exact (hsucc n) ▸ ih.union ((hpts ih).biUnion fun b _ ↦ hsupp b)
  let C := ⋃ n, points (S n)
  let J := ⋃ n, S n
  have hCA : C ⊆ A := by
    intro b hb
    obtain ⟨n, hb⟩ := mem_iUnion.mp hb
    obtain ⟨F, _, hb⟩ := mem_iUnion₂.mp hb
    exact hRA F hb
  have outside {b : X} (hb : b ∈ C) {i : I} (hi : i ∉ J) : e b i = o i := by
    by_contra! hn
    obtain ⟨n, hb⟩ := mem_iUnion.mp hb
    apply hi
    exact mem_iUnion.mpr ⟨n + 1, (hsucc n) ▸ Or.inr (mem_iUnion₂.mpr ⟨b, hb, hn⟩)⟩
  refine ⟨C, hCA, countable_iUnion fun n ↦ hpts (hcS n), ?_⟩
  rw [he.closure_eq_preimage_closure_image, mem_preimage, mem_closure_iff] at hx ⊢
  intro U hU hxU
  obtain ⟨F, V, hV, hsub⟩ := isOpen_pi_iff.mp hU (e x) hxU
  obtain ⟨_, haU, a, ha, rfl⟩ := hx ((F : Set I).pi V) (isOpen_set_pi F.finite_toSet fun i hi ↦
    (hV i hi).1) (fun i hi ↦ (hV i hi).2)
  let K := F.filter (· ∈ J)
  have hs (i : K) : ∃ n, i.val ∈ S n :=
    mem_iUnion.mp (Finset.mem_filter.mp i.property).2
  choose stage hstage using hs
  obtain ⟨n, hn⟩ := Finite.exists_le stage
  have hK : (K : Set I) ⊆ S n := fun i hi ↦ hmono (hn ⟨i, hi⟩) (hstage ⟨i, hi⟩)
  obtain ⟨b, hb, heq⟩ := hR K a ha
  have hbC : b ∈ C := mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨K, hK, hb⟩⟩
  refine ⟨e b, hsub ?_, b, hbC, rfl⟩
  intro i hi
  by_cases hiJ : i ∈ J
  · rw [← heq i (Finset.mem_filter.mpr ⟨hi, hiJ⟩)]
    exact haU i hi
  · have hxi : e x i = o i := by
      by_contra! h
      exact hiJ (mem_iUnion.mpr ⟨0, h⟩)
    rw [outside hbC hiJ, ← hxi]
    exact (hV i hi).2

end TopologyByExample.OpenProblems.Solutions.TbeOp2874

end

end _Consolidated_009

-- Source: TbeOp3101/MichaelSpace.lean
section _Consolidated_010

/-!
# A Michael-type space over a family of functions `ℕ → ℕ`

Let `S` be a family of functions `ℕ → ℕ`, viewed inside the compact metrizable space
`K = ℕ → ℕ∞` through the coordinatewise inclusion `ℕ ⊆ ℕ∞`. The space `MichaelSpace S` has as
points the functions in `K` taking the value `⊤` somewhere, together with the points of `S`; its
topology is generated by the subspace topology from `K` and the singletons of the points of `S`.
So the points of `S` are isolated, and the other points keep their neighbourhoods from `K`. This
is the pattern of the general construction `TopologyByExample.Morita.MichaelType` (a space with
the points of a subset made isolated), applied here to a subspace of `K`.

The main result, `MichaelSpace.lindelofSpace`, says that this space is Lindelöf as soon as, for
every `g : ℕ → ℕ`, only countably many members of `S` lie pointwise below `g`. Indeed, countably
many open sets of `K` from the cover already cover the points taking the value `⊤`; what they
miss is a compact subset of `K` all of whose points are finite, hence lie below some `g`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3101

/-- The points `n ↦ σ n` of `ℕ → ℕ∞` given by the functions `σ ∈ S`. -/
def natPoints (S : Set (ℕ → ℕ)) : Set (ℕ → ℕ∞) := (fun σ n => (σ n : ℕ∞)) '' S

/-- The points of the Michael-type space: functions taking the value `⊤` somewhere, and the
points of `S`. -/
def michaelCarrier (S : Set (ℕ → ℕ)) : Set (ℕ → ℕ∞) := {y | ∃ n, y n = ⊤} ∪ natPoints S

/-- The Michael-type space over `S`: the set `michaelCarrier S`, with the topology generated by
the subspace topology and the singletons of the points of `S`. -/
def MichaelSpace (S : Set (ℕ → ℕ)) : Type := michaelCarrier S

namespace MichaelSpace

variable {S : Set (ℕ → ℕ)}

/-- The underlying point of `ℕ → ℕ∞`. -/
def val (y : MichaelSpace S) : ℕ → ℕ∞ := Subtype.val (p := (· ∈ michaelCarrier S)) y

/-- Build a point of the Michael-type space. -/
def mk (y : ℕ → ℕ∞) (hy : y ∈ michaelCarrier S) : MichaelSpace S := ⟨y, hy⟩

/-- The underlying point of `mk y hy` is `y`. -/
@[simp] theorem val_mk (y : ℕ → ℕ∞) (hy : y ∈ michaelCarrier S) : (mk y hy).val = y := rfl

/-- The underlying point of a point of `MichaelSpace S` lies in `michaelCarrier S`. -/
theorem val_mem (y : MichaelSpace S) : y.val ∈ michaelCarrier S :=
  Subtype.property (p := (· ∈ michaelCarrier S)) y

/-- Distinct points of `MichaelSpace S` have distinct underlying points. -/
theorem val_injective : Function.Injective (val (S := S)) :=
  Subtype.val_injective (p := (· ∈ michaelCarrier S))

/-- The singletons of the points of `S`, which generate the topology together with the subspace
topology. -/
def singletonOpens (S : Set (ℕ → ℕ)) : Set (Set (MichaelSpace S)) :=
  {s | ∃ y : MichaelSpace S, y.val ∈ natPoints S ∧ s = ({y} : Set (MichaelSpace S))}

/-- The topology of `MichaelSpace S`: the infimum of the topology induced from `ℕ → ℕ∞` and the
topology generated by the singletons of the points of `S`. -/
instance instTopologicalSpace : TopologicalSpace (MichaelSpace S) :=
  TopologicalSpace.induced (val (S := S)) inferInstance ⊓
    TopologicalSpace.generateFrom (singletonOpens S)

/-- Unfolding lemma for the topology of `MichaelSpace S`. -/
theorem topology_eq : (instTopologicalSpace : TopologicalSpace (MichaelSpace S)) =
    TopologicalSpace.induced (val (S := S)) inferInstance ⊓
      TopologicalSpace.generateFrom (singletonOpens S) := rfl

/-- The inclusion into `ℕ → ℕ∞` is continuous. -/
theorem continuous_val : Continuous (val (S := S)) :=
  continuous_iff_le_induced.2 (topology_eq ▸ inf_le_left)

/-- The points of `S` are isolated. -/
theorem isOpen_singleton {y : MichaelSpace S} (hy : y.val ∈ natPoints S) :
    IsOpen ({y} : Set (MichaelSpace S)) :=
  TopologicalSpace.le_def.1 (topology_eq ▸ inf_le_right) _
    (TopologicalSpace.isOpen_generateFrom_of_mem (g := singletonOpens S) ⟨y, hy, rfl⟩)

/-- At a point not coming from `S`, the neighbourhoods are those of the subspace topology. -/
theorem nhds_eq_comap {z : MichaelSpace S} (hz : z.val ∉ natPoints S) :
    𝓝 z = comap val (𝓝 z.val) := by
  have htop : (⨅ s ∈ {s : Set (MichaelSpace S) | z ∈ s ∧ s ∈ singletonOpens S}, 𝓟 s) = ⊤ := by
    refine iInf₂_eq_top.2 fun s hs => ?_
    obtain ⟨hzs, y, hy, rfl⟩ := hs
    rw [mem_singleton_iff.1 hzs] at hz
    exact absurd hy hz
  have h := @nhds_inf (MichaelSpace S) (TopologicalSpace.induced (val (S := S)) inferInstance)
    (TopologicalSpace.generateFrom (singletonOpens S)) z
  rw [nhds_induced, TopologicalSpace.nhds_generateFrom (g := singletonOpens S), htop,
    inf_top_eq] at h
  exact h

/-- The Michael-type space is Lindelöf when only countably many members of `S` lie below any
given function. -/
theorem lindelofSpace (hS : ∀ g : ℕ → ℕ, {σ ∈ S | ∀ n, σ n ≤ g n}.Countable) :
    LindelofSpace (MichaelSpace S) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hUo hcov => ?_⟩
  have hcov' : ∀ z : MichaelSpace S, ∃ i, z ∈ U i := fun z => mem_iUnion.1 (hcov (mem_univ z))
  choose i hi using hcov'
  have hW : ∀ z : MichaelSpace S, z.val ∉ natPoints S →
      ∃ W : Set (ℕ → ℕ∞), IsOpen W ∧ z.val ∈ W ∧ val ⁻¹' W ⊆ U (i z) := by
    intro z hz
    have hU : U (i z) ∈ 𝓝 z := (hUo _).mem_nhds (hi z)
    rw [nhds_eq_comap hz, mem_comap] at hU
    obtain ⟨t, ht, hsub⟩ := hU
    obtain ⟨W, hWt, hWo, hzW⟩ := mem_nhds_iff.1 ht
    exact ⟨W, hWo, hzW, (preimage_mono hWt).trans hsub⟩
  choose W hWo hzW hWU using hW
  let T : Set (ℕ → ℕ∞) := {y | ∃ n, y n = ⊤}
  have hTn : ∀ y ∈ T, y ∉ natPoints S := by
    rintro _ ⟨n, hn⟩ ⟨σ, -, rfl⟩
    exact ENat.natCast_ne_top _ hn
  have hT : T ⊆ ⋃ j : {z : MichaelSpace S // z.val ∉ natPoints S}, W j.val j.property := by
    intro y hy
    exact mem_iUnion.2 ⟨⟨mk y (Or.inl hy), hTn y hy⟩, hzW (mk y (Or.inl hy)) (hTn y hy)⟩
  obtain ⟨r, hr, hTr⟩ := (HereditarilyLindelofSpace.isLindelof T).elim_countable_subcover
    (fun j : {z : MichaelSpace S // z.val ∉ natPoints S} => W j.val j.property)
    (fun j => hWo j.val j.property) hT
  set Q : Set (ℕ → ℕ∞) := (⋃ j ∈ r, W j.val j.property)ᶜ with hQ
  have hQc : IsCompact Q :=
    (isClosed_compl_iff.2 (isOpen_biUnion fun j _ => hWo j.val j.property)).isCompact
  have hQT : ∀ y ∈ Q, ∀ n, y n ≠ ⊤ := fun y hy n hn => hy (hTr ⟨n, hn⟩)
  have hbound : ∀ n, ∃ m : ℕ, ∀ y ∈ Q, y n ≤ m := by
    intro n
    rcases Q.eq_empty_or_nonempty with he | hne
    · exact ⟨0, by simp [he]⟩
    obtain ⟨y, hyQ, hmax⟩ := hQc.exists_isMaxOn hne (continuous_apply n).continuousOn
    obtain ⟨m, hm⟩ := ENat.ne_top_iff_exists.1 (hQT y hyQ n)
    exact ⟨m, fun z hz => hm ▸ hmax hz⟩
  choose g hg using hbound
  let B : Set (MichaelSpace S) := {z | z.val ∈ Q}
  have hB : B.Countable := by
    refine (((hS g).image fun σ n => (σ n : ℕ∞)).preimage val_injective).mono ?_
    intro z hz
    rcases val_mem z with hzT | ⟨σ, hσ, hσz⟩
    · exact absurd hzT fun h => hTn _ h (by obtain ⟨n, hn⟩ := h; exact (hQT _ hz n hn).elim)
    · refine ⟨σ, ⟨hσ, fun n => ?_⟩, hσz⟩
      have := hg n _ hz
      rw [← hσz] at this
      simpa using this
  refine ⟨(fun j => i j.val) '' r ∪ i '' B, (hr.image _).union (hB.image _), fun z _ => ?_⟩
  by_cases hzQ : z.val ∈ Q
  · exact mem_biUnion (Or.inr (mem_image_of_mem i hzQ)) (hi z)
  · rw [hQ, notMem_compl_iff, mem_iUnion₂] at hzQ
    obtain ⟨j, hj, hzj⟩ := hzQ
    exact mem_biUnion (Or.inl (mem_image_of_mem _ hj)) (hWU j.val j.property hzj)

end MichaelSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp3101

end

end _Consolidated_010

-- Source: TbeOp4200/Defs.lean
section _Consolidated_011

/-!
# Vocabulary for TBE-OP-4200

A tower of power sets above a type `R`, whose disjoint union `K R` has a cardinal `κ` with
`#R < κ` and `κ ^ ℵ₀ = 2 ^ κ`; sequences in `K R` (the Baire space of weight `κ`, with agreement
on initial segments in place of the usual metric); and the closed sets of that space described by
sets of finite prefixes.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.BrandenburgMysior

/-- The tower `R ⊕ ℕ`, its power set, the power set of that, and so on. -/
def Tower (R : Type) : ℕ → Type
  | 0 => R ⊕ ℕ
  | n + 1 => Set (Tower R n)

/-- The disjoint union of the tower. -/
def K (R : Type) : Type := Σ n, Tower R n

/-- Two sequences agree on their first `n` terms. -/
def Agree {α : Type} (n : ℕ) (x z : ℕ → α) : Prop := ∀ i < n, x i = z i

/-- The list of the first `n` terms of a sequence. -/
def prefixList {α : Type} (n : ℕ) (z : ℕ → α) : List α := List.ofFn fun i : Fin n => z i

/-- The sequences all of whose finite prefixes lie in `T`. -/
def closedOf {α : Type} (T : Set (List α)) : Set (ℕ → α) := {z | ∀ n, prefixList n z ∈ T}

/-- The sets `⋂ y, ⋃ n, closedOf (c y n)`, indexed by `c`. -/
def fam {α : Type} (R : Type) (c : R → ℕ → Set (List α)) : Set (ℕ → α) :=
  ⋂ y, ⋃ n, closedOf (c y n)

end TopologyByExample.BrandenburgMysior

end

end _Consolidated_011

-- Source: TbeOp5269/Scale.lean
section _Consolidated_012

/-!
# A scale for a ray compactification

The functions indexed by the first uncountable ordinal stay an unbounded distance
below the identity function and are eventually separated by at least two. The
available room allows disjoint unit transitions within growing intervals of a ray.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.RayCompactification

private abbrev BelowIdentity := {f : ℕ → ℕ // ∀ k, ∀ᶠ n in atTop, f n + k ≤ n}

private def zeroBelowIdentity : BelowIdentity :=
  ⟨fun _ ↦ 0, fun k ↦ by simpa using eventually_ge_atTop k⟩

private def shiftedMax (f : ℕ → BelowIdentity) (n : ℕ) : ℕ :=
  (Finset.range (n + 1)).sup fun i ↦ min ((f i).val n + 2) (n - i)

private theorem shiftedMax_add_le (f : ℕ → BelowIdentity) (k : ℕ) :
    ∀ᶠ n in atTop, shiftedMax f n + k ≤ n := by
  have he (i : ℕ) := (f i).property (2 + k)
  have hfin : ∀ᶠ n in atTop, ∀ i ∈ Finset.range k, (f i).val n + (2 + k) ≤ n :=
    (Filter.eventually_all_finset (Finset.range k)).2 fun i _ ↦ he i
  filter_upwards [hfin, eventually_ge_atTop k] with n hn hkn
  have hs : shiftedMax f n ≤ n - k := by
    apply Finset.sup_le
    intro i _
    by_cases hi : i < k
    · exact min_le_of_left_le (by have := hn i (Finset.mem_range.2 hi); omega)
    · exact min_le_of_right_le (Nat.sub_le_sub_left (Nat.le_of_not_gt hi) n)
  omega

private theorem le_shiftedMax (f : ℕ → BelowIdentity) (i : ℕ) :
    ∀ᶠ n in atTop, (f i).val n + 2 ≤ shiftedMax f n := by
  filter_upwards [(f i).property (2 + i), eventually_ge_atTop i] with n hn hi
  have hs := Finset.le_sup (f := fun j ↦ min ((f j).val n + 2) (n - j))
    (Finset.mem_range.2 (Nat.lt_succ_of_le hi))
  rwa [min_eq_left (by omega)] at hs

private def scaleStep (a : OmegaOne) (prev : ∀ b : OmegaOne, b < a → BelowIdentity) :
    BelowIdentity := by
  classical
  exact if h : (Iio a).Nonempty then
    let f := fun n ↦ prev (OmegaOne.enumIio a n) (OmegaOne.enumIio_lt h n)
    ⟨shiftedMax f, shiftedMax_add_le f⟩
  else zeroBelowIdentity

private def fullScale (a : OmegaOne) : BelowIdentity :=
  wellFounded_lt.fix scaleStep a

/-- A family of eventually separated integer thresholds below the identity. -/
def rampThreshold (a : OmegaOne) (n : ℕ) : ℕ := (fullScale a).val n

/-- The thresholds eventually leave any fixed amount of room below the identity. -/
theorem rampThreshold_add_le (a : OmegaOne) (k : ℕ) :
    ∀ᶠ n in atTop, rampThreshold a n + k ≤ n :=
  (fullScale a).property k

/-- Two thresholds, in index order, are eventually separated by at least two. -/
theorem rampThreshold_separated {a b : OmegaOne} (h : a < b) :
    ∀ᶠ n in atTop, rampThreshold a n + 2 ≤ rampThreshold b n := by
  have hb : (Iio b).Nonempty := ⟨a, h⟩
  obtain ⟨i, hi⟩ := OmegaOne.exists_enumIio_eq h
  have hrec : fullScale b = scaleStep b (fun c _ ↦ fullScale c) :=
    wellFounded_lt.fix_eq scaleStep b
  unfold rampThreshold
  rw [hrec, scaleStep, dite_eq_left hb]
  simpa only [hi] using le_shiftedMax (fun j ↦ fullScale (OmegaOne.enumIio b j)) i

private theorem separatedNhds_of_subset_open_core {X : Type*} [TopologicalSpace X]
    {W A B : Set X} (hW : IsOpen W) [NormalSpace W] (hA : IsClosed A)
    (hB : IsClosed B) (hd : Disjoint A B) (hAW : A ⊆ W)
    {U : Set X} (hU : IsOpen U) (hAU : A ⊆ U) (hUW : closure U ⊆ W) :
    SeparatedNhds A B := by
  let f : W → X := Subtype.val
  have hf : IsOpenEmbedding f := hW.isOpenEmbedding_subtypeVal
  obtain ⟨V, V', hV, hV', hAV, hBV', hdV⟩ := normal_separation
    (hA.preimage hf.continuous) (hB.preimage hf.continuous) (hd.preimage f)
  let P := U ∩ f '' V
  have hP : IsOpen P := hU.inter (hf.isOpenMap _ hV)
  have hAP : A ⊆ P := fun x hx ↦ ⟨hAU hx, ⟨⟨x, hAW hx⟩, hAV hx, rfl⟩⟩
  have hdPB : Disjoint (closure P) B := by
    rw [Set.disjoint_left]
    intro x hxP hxB
    have hxW := hUW (closure_mono inter_subset_left hxP)
    let w : W := ⟨x, hxW⟩
    have hw : w ∈ closure V := by
      rw [hf.isInducing.closure_eq_preimage_closure_image V]
      exact closure_mono inter_subset_right hxP
    exact Set.disjoint_left.1 (hdV.closure_left hV') hw (hBV' hxB)
  exact ⟨P, (closure P)ᶜ, hP, isClosed_closure.isOpen_compl, hAP,
    hdPB.symm.subset_compl_right, disjoint_compl_right_iff_subset.2 subset_closure⟩

/-- A regular space with a normal open subspace is normal if closed sets in that subspace
can be shrunk inside it, and at least one of any two disjoint closed sets meets its
complement in a subset of a compact neighbourhood. -/
theorem normalSpace_of_open_core {X : Type*} [TopologicalSpace X] [RegularSpace X]
    {W : Set X} (hW : IsOpen W) [NormalSpace W]
    (hshrink : ∀ A : Set X, IsClosed A → A ⊆ W →
      ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ W)
    (hbounded : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ K : Set X, IsClosed K ∧ IsCompact K ∧
        (A \ W ⊆ interior K ∨ B \ W ⊆ interior K)) :
    NormalSpace X where
  normal A B hA hB hd := by
    obtain ⟨K, hK, hKc, hbound⟩ := hbounded A B hA hB hd
    have hsep {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
        (hd : Disjoint A B) (hbound : A \ W ⊆ interior K) : SeparatedNhds A B := by
      have hA' : IsClosed (A \ interior K) := hA.sdiff isOpen_interior
      have hAW : A \ interior K ⊆ W := by
        intro x hx
        by_contra h
        exact hx.2 (hbound ⟨hx.1, h⟩)
      obtain ⟨U, hU, hAU, hUW⟩ := hshrink _ hA' hAW
      have hSep₁ := SeparatedNhds.of_isCompact_isClosed
        (hKc.of_isClosed_subset (hA.inter hK) inter_subset_right) hB
        (hd.mono_left inter_subset_left)
      have hSep₂ := separatedNhds_of_subset_open_core hW hA' hB
        (hd.mono_left sdiff_subset) hAW hU hAU hUW
      refine (hSep₁.union_left hSep₂).mono ?_ Subset.rfl
      intro x hx
      by_cases hxK : x ∈ K
      · exact Or.inl ⟨hx, hxK⟩
      · exact Or.inr ⟨hx, fun hi ↦ hxK (interior_subset hi)⟩
    exact hbound.elim (hsep hA hB hd) (fun h ↦ (hsep hB hA hd.symm h).symm)

end TopologyByExample.RayCompactification

end

end _Consolidated_012

-- Source: Wallace/ConeSpec.lean
section _Consolidated_013

/-!
# Group topologies with ordered ultrafilter limits

Let `I` be a linearly ordered set and `G = I →₀ ℤ` the free abelian group on `I`, with basis
vectors `e_i = Finsupp.single i 1`. An *ordered limit topology* on `G` is a Hausdorff group
topology with two properties:

* every injective sequence `s` has a subsequence `s ∘ φ` converging along a free ultrafilter to
  a basis vector `e_i` whose index lies strictly above every coordinate occurring in `s`;
* every convergent sequence is eventually constant.

Fraga and Rodrigues construct such a topology in ZFC on the free abelian group of rank `𝔠`, with `I`
the initial ordinal of `𝔠` (arXiv:2608.17317, preprint, Sections 5 and 8: the enumeration `(s_α)`,
the coordinates `ι(α)` above the supports of `s_α`, and the limits `p_α-lim h_α = e_ι(α)`). The
first property implies the conclusion of Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), from
which their Example 3.22 builds a countably compact paratopological group that is not a topological
group. This file only records the interface; the construction is connected to it elsewhere in this
directory.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.Wallace

/-- A Hausdorff group topology on `I →₀ ℤ` in which every injective sequence has a subsequence
converging along a free ultrafilter to a basis vector lying above all coordinates of the
sequence, and in which every convergent sequence is eventually constant. -/
structure OrderedLimitTopology (I : Type) [LinearOrder I] where
  /-- The topology. -/
  topology : TopologicalSpace (I →₀ ℤ)
  /-- It is a group topology. -/
  isTopologicalAddGroup : @IsTopologicalAddGroup (I →₀ ℤ) topology _
  /-- It is Hausdorff. -/
  t2Space : @T2Space (I →₀ ℤ) topology
  /-- Ordered free-ultrafilter limits of subsequences of injective sequences. -/
  limit : ∀ s : ℕ → I →₀ ℤ, Function.Injective s →
    ∃ (φ : ℕ → ℕ) (p : Ultrafilter ℕ) (i : I),
      StrictMono φ ∧ (p : Filter ℕ) ≤ cofinite ∧
        Tendsto (s ∘ φ) p (@nhds (I →₀ ℤ) topology (Finsupp.single i 1)) ∧
        ∀ n, ∀ j ∈ (s n).support, j < i
  /-- Every convergent sequence is eventually constant. -/
  eventually_eq : ∀ (s : ℕ → I →₀ ℤ) (x : I →₀ ℤ),
    Tendsto s atTop (@nhds (I →₀ ℤ) topology x) → ∀ᶠ n in atTop, s n = x

end TopologyByExample.Wallace

end

end _Consolidated_013
