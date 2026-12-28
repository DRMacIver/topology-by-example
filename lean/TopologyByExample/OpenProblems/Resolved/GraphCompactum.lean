/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.HereditarySeparability
import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Theorems.NodecCompactSets
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import all TopologyByExample.OpenProblems.Resolved.HereditaryPowers

/-!
# A first countable compactification of a submetrizable locally compact space

Let `T` be a locally compact Hausdorff space with a continuous injection `c` into the Cantor set.
The closure of the graph of `c` in the product of the Cantor set and the one-point compactification
of `T` is a compactum which contains `T` as an open dense subspace. It is first countable, since
every fibre of the projection to the Cantor set has at most two points. If all finite powers of
`T` are hereditarily separable, then so is the countable power of the compactum.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace OnePoint

namespace TopologyByExample.OpenProblems.Resolved.GraphCompactum

/-- The Cantor set. -/
abbrev Cantor := ℕ × ℕ → Bool

variable {T : Type} [TopologicalSpace T]

/-- The graph of a map to the Cantor set, inside the product with the compactification. -/
def graph (c : T → Cantor) (x : T) : Cantor × OnePoint T := (c x, x)

/-- The closure of the graph. -/
abbrev Compactum (c : T → Cantor) := closure (range (graph c))

variable {c : T → Cantor} (hc : Continuous c)

include hc in
theorem isEmbedding_graph : IsEmbedding (graph c) :=
  .of_comp (hc.prodMk continuous_coe) continuous_snd (OnePoint.isOpenEmbedding_coe.isEmbedding)

/-- The points of the space inside its compactification. -/
def incl (c : T → Cantor) (x : T) : Compactum c := ⟨graph c x, subset_closure ⟨x, rfl⟩⟩

include hc in
theorem isEmbedding_incl : IsEmbedding (incl c) :=
  .of_comp ((hc.prodMk continuous_coe).subtype_mk _) continuous_subtypeVal (isEmbedding_graph hc)

include hc in
/-- Over a point of `T` the closure of the graph contains only the graph. -/
theorem fst_eq {p : Cantor × OnePoint T} (hp : p ∈ closure (range (graph c))) {x : T}
    (hx : p.2 = x) : p.1 = c x := by
  by_contra hne
  let F : Cantor × T → Cantor × OnePoint T := Prod.map id OnePoint.some
  have hF : IsOpenMap F := IsOpenMap.id.prodMap OnePoint.isOpenEmbedding_coe.isOpenMap
  have ho : IsOpen (F '' {q | q.1 ≠ c q.2}) :=
    hF _ (isOpen_ne_fun continuous_fst (hc.comp continuous_snd))
  obtain ⟨_, ⟨⟨a, y⟩, ha, h⟩, ⟨z, rfl⟩⟩ :=
    mem_closure_iff.1 hp _ ho ⟨(p.1, x), hne, Prod.ext rfl hx.symm⟩
  have h₁ : a = c z := congrArg Prod.fst h
  have h₂ : y = z := OnePoint.coe_injective (congrArg Prod.snd h)
  exact ha (h₁.trans (by rw [h₂]))

instance : CompactSpace (Compactum c) := isCompact_iff_compactSpace.1 isClosed_closure.isCompact

variable [T2Space T] [LocallyCompactSpace T]

instance : T2Space (Compactum c) := inferInstance

instance [ZeroDimensionalSpace T] : ZeroDimensionalSpace (Compactum c) := inferInstance

include hc in
omit [T2Space T] [LocallyCompactSpace T] in
/-- At most one other point lies over the same point of the Cantor set. -/
private theorem unique_other (hi : Function.Injective c) {p q r : Compactum c}
    (hq : q.val.1 = p.val.1) (hr : r.val.1 = p.val.1) (hqp : q ≠ p) (hrp : r ≠ p) : q = r := by
  have key (a : Cantor) (p q r : OnePoint T) (hp : (a, p) ∈ closure (range (graph c)))
      (hq : (a, q) ∈ closure (range (graph c))) (hr : (a, r) ∈ closure (range (graph c)))
      (hqp : q ≠ p) (hrp : r ≠ p) : q = r := by
    have hv {u v : T} (hu : (a, (u : OnePoint T)) ∈ closure (range (graph c)))
        (hv : (a, (v : OnePoint T)) ∈ closure (range (graph c))) :
        (u : OnePoint T) = (v : OnePoint T) :=
      congrArg _ (hi ((fst_eq hc hu rfl).symm.trans (fst_eq hc hv rfl)))
    by_cases h : p = ∞
    · subst h
      obtain ⟨y, rfl⟩ := OnePoint.ne_infty_iff_exists.1 hqp
      obtain ⟨z, rfl⟩ := OnePoint.ne_infty_iff_exists.1 hrp
      exact hv hq hr
    · obtain ⟨x, rfl⟩ := OnePoint.ne_infty_iff_exists.1 h
      have (s : OnePoint T) (hs : (a, s) ∈ closure (range (graph c))) (hsx : s ≠ x) : s = ∞ := by
        by_contra hne
        obtain ⟨y, rfl⟩ := OnePoint.ne_infty_iff_exists.1 hne
        exact hsx (hv hs hp)
      exact (this q hq hqp).trans (this r hr hrp).symm
  refine Subtype.ext (Prod.ext (hq.trans hr.symm) (key p.val.1 p.val.2 _ _ p.property ?_ ?_ ?_ ?_))
  · exact hq ▸ q.property
  · exact hr ▸ r.property
  · exact fun h ↦ hqp (Subtype.ext (Prod.ext hq h))
  · exact fun h ↦ hrp (Subtype.ext (Prod.ext hr h))

include hc in
/-- The compactum is first countable. -/
theorem firstCountable (hi : Function.Injective c) : FirstCountableTopology (Compactum c) := by
  refine firstCountableTopology_of_regularSpace_of_isGδ_closure (fun p ↦ ?_)
    fun p ↦ ⟨univ, Filter.univ_mem, isCompact_univ.isCountablyCompact⟩
  rw [closure_singleton]
  have hf : IsGδ ((fun q : Compactum c ↦ q.val.1) ⁻¹' {p.val.1}) :=
    (IsGδ.singleton _).preimage (continuous_fst.comp continuous_subtypeVal)
  by_cases h : ∃ q : Compactum c, q.val.1 = p.val.1 ∧ q ≠ p
  · obtain ⟨q, hq, hqp⟩ := h
    convert hf.inter (isOpen_compl_singleton (x := q)).isGδ
    ext r
    constructor
    · rintro rfl
      exact ⟨rfl, hqp.symm⟩
    · rintro ⟨hr, hrq⟩
      by_contra hrp
      exact hrq (unique_other hc hi hq hr hqp hrp).symm
  · push Not at h
    convert hf
    ext r
    exact ⟨fun hr ↦ congrArg (fun q : Compactum c ↦ q.val.1) hr, fun hr ↦ h r hr⟩

include hc in
omit [T2Space T] [LocallyCompactSpace T] in
/-- If `T` is scattered then the compactum has a dense set of isolated points. -/
theorem denseIsolated [ScatteredSpace T] : DenseIsolatedPoints (Compactum c) := by
  refine DenseIsolatedPoints.iff.2 fun U hU hne ↦ ?_
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨⟨p, hp⟩, hpO⟩ := hne
  obtain ⟨_, hxO, x, rfl⟩ := mem_closure_iff.1 hp O hO hpO
  obtain ⟨y, hy, hyo⟩ := DenseIsolatedPoints.iff.1 (DenseIsolatedPoints.of_scattered (X := T))
    (graph c ⁻¹' O) (hO.preimage (isEmbedding_graph hc).continuous) ⟨x, hxO⟩
  refine ⟨incl c y, hy, ?_⟩
  have : ({incl c y} : Set (Compactum c)) = (fun q ↦ q.val.2) ⁻¹' (OnePoint.some '' {y}) := by
    ext q
    constructor
    · rintro rfl
      exact ⟨y, rfl, rfl⟩
    · rintro ⟨_, rfl, h⟩
      exact Subtype.ext (Prod.ext (fst_eq hc q.property h.symm) h.symm)
  rw [this]
  exact (OnePoint.isOpenEmbedding_coe.isOpenMap _ hyo).preimage
    (continuous_snd.comp continuous_subtypeVal)

private theorem of_isEmbedding {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    [HereditarilySeparableSpace B] {f : A → B} (hf : IsEmbedding f) :
    HereditarilySeparableSpace A where
  out S := by
    have := HereditarilySeparableSpace.out (f '' S)
    exact (hf.homeomorphImage S).symm.surjective.denseRange.separableSpace
      (hf.homeomorphImage S).symm.continuous

private theorem range_separable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    [HereditarilySeparableSpace A] {f : A → B} (hf : Continuous f) :
    HereditarilySeparableSpace (range f) where
  out S := by
    let h : (rangeFactorization f ⁻¹' S) → S := fun x ↦ ⟨rangeFactorization f x, x.property⟩
    have onto : Function.Surjective h := by
      rintro ⟨⟨y, ⟨x, rfl⟩⟩, hy⟩
      exact ⟨⟨x, hy⟩, rfl⟩
    have := HereditarilySeparableSpace.out (rangeFactorization f ⁻¹' S)
    exact onto.denseRange.separableSpace
      ((hf.rangeFactorization.comp continuous_subtypeVal).subtype_mk _)

omit [T2Space T] [LocallyCompactSpace T] in
/-- Finite powers of the ambient product are hereditarily separable. -/
private theorem finite_powers [Nonempty T] (n : ℕ) [HereditarilySeparableSpace (Fin n → T)] :
    HereditarilySeparableSpace (Fin n → Cantor × OnePoint T) := by
  classical
  have := CompactHausdorff.hereditarilySeparable_prod_secondCountable (X := Fin n → T)
    (Y := Fin n → Cantor)
  let f (S : Set (Fin n)) (a : (Fin n → T) × (Fin n → Cantor)) (i : Fin n) : Cantor × OnePoint T :=
    (a.2 i, if i ∈ S then ∞ else (a.1 i : OnePoint T))
  have hf (S : Set (Fin n)) : Continuous (f S) := by
    refine continuous_pi fun i ↦ ((continuous_apply i).comp continuous_snd).prodMk ?_
    by_cases hi : i ∈ S
    · simpa only [hi, ↓reduceIte] using continuous_const
    · simp only [hi, ↓reduceIte]
      exact continuous_coe.comp ((continuous_apply i).comp continuous_fst)
  refine hereditarilySeparableSpace_of_iUnion (K := fun S ↦ range (f S))
    (eq_univ_of_forall fun x ↦ ?_) fun S ↦ range_separable (hf S)
  refine mem_iUnion.2 ⟨{i | (x i).2 = ∞},
    (fun i ↦ (x i).2.elim (Classical.arbitrary T) id, fun i ↦ (x i).1), funext fun i ↦ ?_⟩
  refine Prod.ext rfl ?_
  change (if (x i).2 = ∞ then _ else _) = (x i).2
  split_ifs with h
  · exact h.symm
  · obtain ⟨y, hy⟩ := OnePoint.ne_infty_iff_exists.1 h
    change (((x i).2.elim (Classical.arbitrary T) id : T) : OnePoint T) = (x i).2
    rw [← hy]
    rfl

omit [T2Space T] [LocallyCompactSpace T] in
/-- The countable power of the compactum is hereditarily separable. -/
theorem countable_power [Nonempty T] (h : ∀ n, HereditarilySeparableSpace (Fin n → T)) :
    HereditarilySeparableSpace (ℕ → Compactum c) := by
  refine HereditaryPowers.hs_countable fun n ↦ ?_
  have := finite_powers (T := T) n
  exact of_isEmbedding (f := fun (x : Fin n → Compactum c) i ↦ (x i).val)
    (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal)

end TopologyByExample.OpenProblems.Resolved.GraphCompactum
