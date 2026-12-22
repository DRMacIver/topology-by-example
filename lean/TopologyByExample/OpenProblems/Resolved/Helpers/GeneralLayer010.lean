/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Basic.Denumerable
public import Mathlib.Data.List.Lex
import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Algebra.GroupCompletion
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Maps.Proper.Basic
public import TopologyByExample.Theorems.Consolidated.GeneralLayer016
public import TopologyByExample.Theorems.Consolidated.GeneralLayer017
public import TopologyByExample.Theorems.Consolidated.GeneralLayer019
import TopologyByExample.Theorems.Consolidated.GeneralLayer021
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer007
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010`

DAG-level domain-clustered bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Prodanov.lean
section _Consolidated_001

/-!
# The Prodanov–Stoyanov theorem

Every minimal abelian group is precompact. Minimality passes to a Hausdorff
group containing the original group as a dense subgroup. We apply this to the
completion and use the coarser topology construction on complete noncompact
abelian groups.

The completion argument adapts Lucas Wiman's code for TBE-OP-0898.
This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.Prodanov
noncomputable section

/-- A Hausdorff topological group containing a dense minimal subgroup is minimal. -/
public theorem minimal_of_dense {G K : Type} [Group G] [Group K]
    [t : TopologicalSpace G] [s : TopologicalSpace K]
    [IsTopologicalGroup K] [T2Space K] (hm : IsMinimalGroup G)
    (f : G →* K) (hf : IsEmbedding f) (hd : DenseRange f) :
    IsMinimalGroup K := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  have hi := hf.injective
  intro s' hs hg ht
  have htg : @IsTopologicalGroup G (TopologicalSpace.induced f s') _ := by
    let _ := s'
    exact isTopologicalGroup_induced f
  have ht2 : @T2Space G (TopologicalSpace.induced f s') := by
    let _ := s'
    let _ : TopologicalSpace G := TopologicalSpace.induced f s'
    exact (IsEmbedding.mk (IsInducing.induced f) hi).t2Space
  let _ : TopologicalSpace K := s
  have hle : t ≤ TopologicalSpace.induced f s' :=
    hf.eq_induced.le.trans (induced_mono hs)
  have heq := hm.2.2 _ hle htg ht2
  have he : 𝓝 (1 : G) = comap f (@nhds K s' 1) := by
    let _ : TopologicalSpace K := s'
    rw [← heq, nhds_induced, map_one]
  have hl : @nhds K s' 1 ≤ 𝓝 (1 : K) := by
    intro U hU
    obtain ⟨V, hV, hv, hvu⟩ := exists_mem_nhds_isClosed_subset hU
    have hp : f ⁻¹' V ∈ 𝓝 (1 : G) := hf.continuous.continuousAt.preimage_mem_nhds
      (by rw [map_one]; exact hV)
    rw [he] at hp
    obtain ⟨W, hW, hw⟩ := mem_comap.mp hp
    obtain ⟨A, ha, ha', ha1⟩ := (@mem_nhds_iff K s' 1 W).mp hW
    have hao : IsOpen[s] A := hs _ ha'
    refine (@mem_nhds_iff K s' 1 U).mpr ⟨A, ?_, ha', ha1⟩
    intro a haA
    apply hvu
    by_contra hn
    obtain ⟨_, ⟨hx, hy⟩, ⟨g, rfl⟩⟩ := mem_closure_iff_nhds.mp (hd a) _
      (inter_mem (hao.mem_nhds haA) (hv.isOpen_compl.mem_nhds hn))
    exact hy (hw (show f g ∈ W from ha hx))
  refine le_antisymm ((le_iff_nhds _ _).mpr fun x => ?_) hs
  rw [← @map_mul_left_nhds_one K s _ _ x, ← @map_mul_left_nhds_one K s' _ _ x]
  exact Filter.map_mono hl


private theorem compact_of_complete (X : Type) [AddCommGroup X] [UniformSpace X]
    [IsUniformAddGroup X] [CompleteSpace X] [T2Space X]
    (hm : IsMinimalGroup (Multiplicative X)) : CompactSpace X := by
  by_contra hn
  obtain ⟨s, hle, hg, ht, hne⟩ := coarser_of_noncompact hn (character X)
  have hg' : @IsTopologicalGroup (Multiplicative X) s _ := by
    let _ := s
    exact inferInstanceAs (IsTopologicalGroup (Multiplicative X))
  have ht' : @T2Space (Multiplicative X) s := ht
  exact hne (hm.2.2 _ hle hg' ht')

/-- **Prodanov–Stoyanov.** Every minimal abelian topological group embeds as
a dense subgroup of a compact Hausdorff abelian group. -/
public theorem exists_compact_completion (G : Type) [CommGroup G] [TopologicalSpace G]
    (hm : IsMinimalGroup G) :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (ι : G →* K), IsEmbedding ι ∧ DenseRange ι := by
  have := hm.1
  have := hm.2.1
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : IsUniformGroup G := isUniformGroup_of_commGroup
  have _ : IsUniformAddGroup (Additive G) :=
    ⟨(uniformContinuous_div : UniformContinuous fun p : G × G => p.1 / p.2)⟩
  have _ : T0Space (Additive G) := inferInstanceAs (T0Space G)
  let C := UniformSpace.Completion (Additive G)
  have _ : T2Space (Multiplicative C) := inferInstanceAs (T2Space C)
  let ι : G →* Multiplicative C :=
    { toFun := fun g => Multiplicative.ofAdd ((Additive.ofMul g : Additive G) : C)
      map_one' := congrArg Multiplicative.ofAdd (UniformSpace.Completion.coe_zero)
      map_mul' := fun a b => congrArg Multiplicative.ofAdd
        (UniformSpace.Completion.coe_add (Additive.ofMul a) (Additive.ofMul b)) }
  have he : IsEmbedding ι :=
    (UniformSpace.Completion.isUniformEmbedding_coe (Additive G)).isEmbedding
  have hd : DenseRange ι := UniformSpace.Completion.denseRange_coe
  have _ : CompactSpace C := compact_of_complete C (minimal_of_dense hm ι he hd)
  exact ⟨Multiplicative C, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ι, he, hd⟩

end
end TopologyByExample.OpenProblems.Solutions.Prodanov

end _Consolidated_001

-- Source: TbeOp0276/Antichain.lean
section _Consolidated_002

/-!
# Finite Rudin–Keisler antichains of weak P-points on `ℕ`

An OK ultrafilter indexed by an uncountable set is a weak P-point in the combinatorial sense: for
every countable family of free ultrafilters different from it there is one of its members that
belongs to none of them. This is Kunen's observation that OK points are weak P-points (K. Kunen,
*Weak P-points in N\**, 1980, not read), proved here directly for ultrafilters. Transporting the
incomparable OK ultrafilters of `Incomparable` to `ℕ` gives, for every `n`, `n` free weak P-points
on `ℕ` that are pairwise Rudin–Keisler incomparable (a finite case of a theorem of Simon, which we
have not read; the argument is our own).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0276

open TopologyByExample.LinkedFilters TopologyByExample.OpenProblems TopologyByExample.SetTheory

/-- An OK ultrafilter over an uncountable index set avoids every countable family of other free
ultrafilters: some member of it belongs to none of them. -/
theorem IsOKUltrafilter.exists_mem_not_mem {ι α : Type} [Uncountable ι] {u : Ultrafilter α}
    (hu : IsOKUltrafilter ι u) (h : ℕ → Ultrafilter α)
    (hh : ∀ k, (h k : Filter α) ≤ cofinite ∧ h k ≠ u) : ∃ S ∈ u, ∀ k, S ∉ h k := by
  classical
  have hU (k : ℕ) : ∃ U ∈ u, U ∉ h k := by
    by_contra hc
    push Not at hc
    exact (hh k).2 (Ultrafilter.eq_of_le fun s hs ↦ hc s hs)
  choose U hUu hUh using hU
  obtain ⟨V, hV, hVW⟩ := hu (decreasingSequence U) (decreasingSequence_mem hUu)
  have hbad (k : ℕ) : {x : ι | V x ∈ h k}.Finite := by
    by_contra hinf
    obtain ⟨E, hEsub, hEcard⟩ := Set.Infinite.exists_subset_card_eq hinf (k + 1)
    have hE : E.Nonempty := Finset.card_pos.mp (by omega)
    have hmem : finiteIntersection V E ∈ h k :=
      (biInter_finset_mem E).mpr fun x hx ↦ hEsub hx
    have hfin := hVW E hE
    have hW : decreasingSequence U E.card ∈ h k := by
      apply mem_of_superset (inter_mem hmem ((hh k).1 hfin.compl_mem_cofinite))
      intro z hz
      by_contra hzW
      exact hz.2 ⟨hz.1, hzW⟩
    rw [hEcard] at hW
    exact hUh k (mem_of_superset hW fun z hz ↦
      decreasingSequence_subset U k (decreasingSequence_antitone U (Nat.le_succ k) hz))
  have hcount : (⋃ k, {x : ι | V x ∈ h k}).Countable :=
    Set.countable_iUnion fun k ↦ (hbad k).countable
  obtain ⟨x, hx⟩ : (⋃ k, {x : ι | V x ∈ h k})ᶜ.Nonempty := by
    by_contra hne
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hne
    exact not_countable_univ (hne ▸ hcount)
  refine ⟨V x, hV x, fun k hk ↦ hx (mem_iUnion.mpr ⟨k, hk⟩)⟩

/-- For every `n` there are `n` free weak P-points on `ℕ` that are pairwise Rudin–Keisler
incomparable. -/
theorem exists_weakP_rk_antichain (n : ℕ) :
    ∃ w : Fin n → Ultrafilter ℕ, (∀ i, IsFreeUltrafilter (w i) ∧
      ∀ h : ℕ → Ultrafilter ℕ, (∀ k, IsFreeUltrafilter (h k) ∧ h k ≠ w i) →
        ∃ S ∈ w i, ∀ k, S ∉ h k) ∧
      ∀ i j, IsRudinKeislerBelow (w i) (w j) → i = j := by
  classical
  obtain ⟨u, huF, hOK, hinc⟩ := exists_ok_incomparable LinkedMatrix.rowEntry
    (fun x y _ _ h ↦ LinkedMatrix.rowEntry_mono x y h)
    LinkedMatrix.row_finite_excess_intersection LinkedMatrix.rowFilter
    LinkedMatrix.row_matrix_independent LinkedMatrix.rowFilter_le_cofinite
    LinkedMatrix.cardinal_index n
  let e : LinkedMatrix.Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((Cardinal.mk_eq_aleph0 LinkedMatrix.Ground).trans Cardinal.mk_nat.symm))
  have : Uncountable LinkedMatrix.Index := Cardinal.aleph0_lt_mk_iff.mp
    (by rw [LinkedMatrix.cardinal_index]; exact Cardinal.aleph0_lt_continuum)
  refine ⟨fun i ↦ (u i).map e, fun i ↦ ⟨?_, fun h hh ↦ ?_⟩, fun i j ⟨f, hf⟩ ↦ ?_⟩
  · intro s hs
    change e ⁻¹' s ∈ u i
    apply huF i
    apply LinkedMatrix.rowFilter_le_cofinite
    exact mem_cofinite.mpr (by
      simpa only [preimage_compl] using (mem_cofinite.mp hs).preimage e.injective.injOn)
  · exact IsOKUltrafilter.exists_mem_not_mem ((hOK i).map_equiv e) h hh
  · by_contra hij
    apply hinc i j hij (e.symm ∘ f ∘ e)
    have h1 : ((u j).map (e.symm ∘ f ∘ e)) = (((u j).map e).map f).map e.symm := by
      simp only [Ultrafilter.map_map]
    rw [h1, hf, Ultrafilter.map_map, Equiv.symm_comp_self]
    exact Ultrafilter.map_id _

end TopologyByExample.OpenProblems.Solutions.TbeOp0276

end

end _Consolidated_002

-- Source: TbeOp0311/Coordinates.lean
section _Consolidated_003

/-!
# Successive choices of group coordinates

Well order a family of continuous homomorphisms to compact metric groups.
The parameters at each coordinate lie in the image of the common kernel of
the earlier homomorphisms. Choose a section of the possible next values,
then multiply by the parameter at this coordinate. The section is evaluated
on parameters truncated just before this coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

variable {I : Type} [LinearOrder I] {G : Type} [Group G] [TopologicalSpace G]
    {M : I → Type} [∀ i, Group (M i)] [∀ i, MetricSpace (M i)]
    (q : ∀ i, G →* M i)

/-- Possible values at one coordinate when all its predecessors are trivial. -/
def layer (i : I) : Set (M i) := q i '' {g | ∀ j < i, q j g = 1}

/-- For a compact set of possible lifts, realizing every closed initial segment
suffices to realize all the coordinates at once. -/
theorem realize {K : Set G} (hk : IsCompact K) (hn : K.Nonempty)
    (hq : ∀ i, Continuous (q i)) (S : Set I) (a : ∀ j : S, M j)
    (hp : ∀ j : S, ∃ g ∈ K, ∀ l : S, l ≤ j → q l g = a l) :
    ∃ g ∈ K, ∀ j : S, q j g = a j := by
  let C (j : S) := {g | q j g = a j}
  have hc (j : S) : IsClosed (C j) := isClosed_eq (hq j) continuous_const
  have hf (u : Finset S) : (K ∩ ⋂ i ∈ u, C i).Nonempty := by
    rcases u.eq_empty_or_nonempty with rfl | h
    · simpa only [Finset.notMem_empty, iInter_of_empty, iInter_univ, subset_univ,
        inf_of_le_left] using hn
    obtain ⟨x, hx, he⟩ := hp (u.max' h)
    exact ⟨x, hx, mem_iInter₂.mpr fun j hj => he j (u.le_max' j hj)⟩
  obtain ⟨x, hx, hx'⟩ := hk.inter_iInter_nonempty C hc hf
  exact ⟨x, hx, mem_iInter.mp hx'⟩

/-- Replacing this and later coordinates by their base points preserves finite support. -/
def truncate {D : I → Type} (e : ∀ i, D i) (i : I) (p : Param e) : Param e :=
  ⟨fun j => if j < i then p.val j else e j, p.property.subset fun j hj => by
    change (if j < i then p.val j else e j) ≠ e j at hj
    split at hj
    · exact hj
    · contradiction⟩

theorem continuous_truncate {D : I → Type} [∀ i, MetricSpace (D i)]
    (e : ∀ i, D i) (i : I) : Continuous (truncate e i) := by
  apply IsEmbedding.subtypeVal.continuous_iff.mpr
  refine continuous_pi fun j => ?_
  change Continuous (fun p : Param e => if j < i then p.val j else e j)
  by_cases h : j < i
  · simpa [h] using
      (show Continuous (fun p : Param e => p.val j) from
        (continuous_apply j).comp continuous_subtypeVal)
  · simpa only [h, ↓reduceIte] using (continuous_const : Continuous fun _ : Param e => e j)

theorem truncate_congr {D : I → Type} (e : ∀ i, D i) (i : I) (p t : Param e)
    (h : ∀ j < i, p.val j = t.val j) : truncate e i p = truncate e i t := by
  apply Subtype.ext
  funext j
  by_cases hj : j < i
  · simp only [ne_eq, truncate, hj, ↓reduceIte, h j hj]
  · simp only [ne_eq, truncate, hj, ↓reduceIte]

variable [IsTopologicalGroup G] [CompactSpace G] [∀ i, CompactSpace (M i)]

private theorem choose_next (hq : ∀ i, Continuous (q i))
    {P : Type} [TopologicalSpace P] [ZeroDimensionalSpace P] [LindelofSpace P]
    (i : I) (a : P → ∀ j : Iio i, M j) (ha : Continuous a)
    (hr : ∀ p, ∃ g, ∀ j : Iio i, q j g = a p j) :
    ∃ s : C(P, M i), ∀ p, ∃ g, (∀ j : Iio i, q j g = a p j) ∧ q i g = s p := by
  let b (g : G) (j : Iio i) := q j g
  have hb : Continuous b := continuous_pi fun j => hq j
  let R (p : P) (m : M i) := ∃ g, b g = a p ∧ q i g = m
  have hn (p) : ∃ m, R p m := by
    obtain ⟨g, hg⟩ := hr p
    exact ⟨_, g, funext hg, rfl⟩
  have hc (p) : IsClosed {m | R p m} :=
    ((isClosed_eq hb (continuous_const (y := a p))).isCompact.image (hq i)).isClosed
  have ho (U : Set (M i)) (hU : IsOpen U) : IsOpen {p | ∃ m ∈ U, R p m} := by
    let W := {x : G | ∃ y, q i y ∈ U ∧ b y = b x}
    have hW : IsOpen W := by
      apply isOpen_iff_mem_nhds.mpr
      rintro x ⟨y, hy, he⟩
      let k := x⁻¹ * y
      have ht : Continuous (fun z : G => q i (z * k)) :=
        (hq i).comp (continuous_id.mul continuous_const)
      have hv : q i (x * k) ∈ U := by simpa [k] using hy
      filter_upwards [(hU.preimage ht).mem_nhds hv] with z hz
      refine ⟨z * k, hz, funext fun j => ?_⟩
      have hj : q j y = q j x := congrFun he j
      simp only [map_mul, map_inv, hj, inv_mul_cancel, mul_one, b, k]
    have he : {p | ∃ m ∈ U, R p m} = a ⁻¹' (b '' Wᶜ)ᶜ := by
      ext p
      constructor
      · rintro ⟨_, hm, y, hy, rfl⟩ ⟨z, hz, hz'⟩
        exact hz ⟨y, hm, hy.trans hz'.symm⟩
      · intro hp
        obtain ⟨g, hg⟩ := hr p
        have hw : g ∈ W := by
          by_contra h
          exact hp ⟨g, h, funext hg⟩
        obtain ⟨y, hy, he⟩ := hw
        exact ⟨_, hy, y, he.trans (funext hg), rfl⟩
    rw [he]
    exact (hW.isClosed_compl.isCompact.image hb).isClosed.isOpen_compl.preimage ha
  obtain ⟨s, hs, h⟩ := selection R hn hc ho
  refine ⟨⟨s, hs⟩, fun p => ?_⟩
  obtain ⟨g, hg, hg'⟩ := h p
  exact ⟨g, congrFun hg, hg'⟩

variable [∀ i, IsTopologicalGroup (M i)]

/-- Jointly realize the triangular coordinate formulas. The sections need only
be continuous on the parameter space. -/
theorem triangular [WellFoundedLT I] (hq : ∀ i, Continuous (q i))
    (D : ∀ i, Set (M i)) [∀ i, Countable (D i)] (e : ∀ i, D i)
    (hd : ∀ i, D i ⊆ layer q i) :
    ∃ (f : Param e → G) (s : ∀ i, C(Param e, M i)),
      ∀ p i, q i (f p) = s i (truncate e i p) * (p.val i).val := by
  classical
  let A (i : I) := C(Param e, M i)
  let B (i : I) := ∀ j, j < i → A j
  let a (i : I) (t : B i) (p : Param e) (j : Iio i) :=
    t j j.property (truncate e j p) * (p.val j).val
  have ha (i) (t : B i) : Continuous (a i t) :=
    continuous_pi fun j => ((t j j.property).continuous.comp (continuous_truncate e j)).mul
      (continuous_subtypeVal.comp ((continuous_apply j.val).comp continuous_subtypeVal))
  let valid (i : I) (t : B i) := ∀ p, ∃ g, ∀ j : Iio i, q j g = a i t p j
  have step (i) (t : B i) : ∃ u : A i, valid i t →
      ∀ p, ∃ g, (∀ j : Iio i, q j g = a i t p j) ∧ q i g = u p := by
    by_cases h : valid i t
    · obtain ⟨u, hu⟩ := choose_next q hq i (a i t) (ha i t) h
      exact ⟨u, fun _ => hu⟩
    · exact ⟨ContinuousMap.const _ 1, fun h' => (h h').elim⟩
  choose F hF using step
  let s : ∀ i, A i := wellFounded_lt.fix (C := A) F
  let value (p : Param e) (i : I) := s i (truncate e i p) * (p.val i).val
  have lift (i : I) : ∀ p, ∃ g, ∀ j ≤ i, q j g = value p j := by
    refine wellFounded_lt.induction (C := fun i => ∀ p, ∃ g, ∀ j ≤ i, q j g = value p j) i ?_
    intro i ih p
    let t : B i := fun j _ => s j
    have hv : valid i t := by
      intro r
      obtain ⟨g, -, hg⟩ := realize q isCompact_univ univ_nonempty hq (Iio i) (a i t r)
        (fun j => by
          obtain ⟨g, hg⟩ := ih j j.property r
          exact ⟨g, mem_univ _, fun l hl => hg l hl⟩)
      exact ⟨g, hg⟩
    obtain ⟨g, hg, hg'⟩ := hF i t hv (truncate e i p)
    obtain ⟨k, hk, hk'⟩ := hd i (p.val i).property
    refine ⟨g * k, fun j hj => ?_⟩
    rw [map_mul]
    rcases hj.eq_or_lt with rfl | hji
    · have hs : s j = F j t := wellFounded_lt.fix_eq (C := A) F j
      unfold value
      rw [hg', hk', hs]
    · have hr : truncate e j (truncate e i p) = truncate e j p :=
        truncate_congr e j _ _ fun l hl => by simp only [ne_eq, truncate, hl.trans hji, ↓reduceIte]
      have he : q j g = s j (truncate e j (truncate e i p)) *
          ((truncate e i p).val j).val := hg ⟨j, hji⟩
      have hp : (truncate e i p).val j = p.val j := by simp only [ne_eq, truncate, hji, ↓reduceIte]
      rw [he, hr, hp, hk j hji, mul_one]
  have full (p) : ∃ g, ∀ j, q j g = value p j := by
    obtain ⟨g, -, hg⟩ := realize q isCompact_univ univ_nonempty hq univ
      (fun j => value p j) (fun i => by
        obtain ⟨x, hx⟩ := lift i p
        exact ⟨x, mem_univ _, fun j hj => hx j hj⟩)
    exact ⟨g, fun j => hg ⟨j, mem_univ _⟩⟩
  choose f hf using full
  exact ⟨f, s, hf⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0311

end

end _Consolidated_003

-- Source: TbeOp0898/Criterion.lean
section _Consolidated_004

/-!
# The closed-graph criterion for minimality in a compact group

`minimal_of_essential`: a dense essential subgroup of a compact Hausdorff group is minimal (the
converse is `essential_of_minimal`). Given a coarser Hausdorff group topology, the closure of
the graph of the identity map in `H × K` meets `{1} × K` in a closed normal subgroup which misses
`G`, hence is trivial; so the inverse map has closed graph into the compact space `K` and is
continuous.

`minimal_square_of_compact_subgroups` combines this with `square_essential`.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and adapted by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

private theorem inverse_continuous {K H : Type} [Group K] [TopologicalSpace K]
    [IsTopologicalGroup K] [CompactSpace K] [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [T2Space H] (G : Subgroup K) (hd : Dense (G : Set K))
    (ess : Essential G) (f : G →* H) (hf : Continuous f) (bij : Bijective f) :
    Continuous (fun h ↦ ((Equiv.ofBijective f bij).symm h).val) := by
  let p := f.prod G.subtype
  let R := p.range.topologicalClosure
  let N := R.comap (MonoidHom.inr H K)
  have rc : IsClosed (R : Set (H × K)) := p.range.isClosed_topologicalClosure
  have nc : IsClosed (N : Set K) := rc.preimage (continuous_const.prodMk continuous_id)
  have normal : N.Normal := by
    constructor
    intro n hn k
    let S := {k : K | k * n * k⁻¹ ∈ N}
    have hs : IsClosed S := nc.preimage ((continuous_id.mul continuous_const).mul continuous_id.inv)
    apply closure_minimal (s := (G : Set K)) (t := S) _ hs (hd k)
    intro a ha
    let z : G := ⟨a, ha⟩
    have mem := p.range.le_topologicalClosure (show p z ∈ p.range from ⟨z, rfl⟩)
    have conj := R.mul_mem (R.mul_mem mem hn) (R.inv_mem mem)
    change (f z * 1 * (f z)⁻¹, a * n * a⁻¹) ∈ R at conj
    change (1, a * n * a⁻¹) ∈ R
    simpa only [mul_one, mul_inv_cancel] using conj
  have onG (g : G) : g.val ∈ N → g = 1 := by
    intro hg
    let q (w : H × G) := (w.1, w.2.val)
    have indu : IsInducing q := IsInducing.id.prodMap (show IsInducing G.subtype from ⟨rfl⟩)
    let S := {w : H × G | w.1 = f w.2}
    have hs : IsClosed S := isClosed_eq continuous_fst (hf.comp continuous_snd)
    have img : q '' S = (p.range : Set (H × K)) := by
      ext y
      constructor
      · rintro ⟨⟨u, z⟩, hz, rfl⟩
        exact ⟨z, Prod.ext hz.symm rfl⟩
      · rintro ⟨z, rfl⟩
        exact ⟨(f z, z), rfl, rfl⟩
    have h : (1, g) ∈ closure S := by
      rw [indu.closure_eq_preimage_closure_image, img]
      exact hg
    rw [hs.closure_eq] at h
    exact bij.1 (h.symm.trans (map_one f).symm)
  have trivial : N = ⊥ := by
    by_contra ne
    obtain ⟨k, hk, hg, hne⟩ := ess N normal nc ne
    exact hne (congrArg Subtype.val (onG ⟨k, hg⟩ hk))
  let inv (h : H) := ((Equiv.ofBijective f bij).symm h).val
  apply continuous_of_isClosed_graph
  have eqn : inv.graph = (R : Set (H × K)) := by
    ext w
    obtain ⟨h, k⟩ := w
    obtain ⟨z, rfl⟩ := bij.2 h
    have iz : inv (f z) = z.val :=
      congrArg Subtype.val ((Equiv.ofBijective f bij).symm_apply_apply z)
    have mem : (f z, z.val) ∈ R := p.range.le_topologicalClosure ⟨z, rfl⟩
    change inv (f z) = k ↔ (f z, k) ∈ R
    rw [iz]
    constructor
    · rintro rfl
      exact mem
    · intro h
      have m := R.mul_mem (R.inv_mem mem) h
      change ((f z)⁻¹ * f z, z.val⁻¹ * k) ∈ R at m
      rw [inv_mul_cancel] at m
      have mn : z.val⁻¹ * k ∈ N := m
      rw [trivial, Subgroup.mem_bot] at mn
      exact (inv_mul_eq_one.mp mn)
  exact eqn ▸ rc

/-- A dense essential subgroup of a compact Hausdorff group is minimal. -/
theorem minimal_of_essential {K : Type} [Group K] [TopologicalSpace K] [T2Space K]
    [IsTopologicalGroup K] [CompactSpace K] (G : Subgroup K) (hd : Dense (G : Set K))
    (ess : Essential G) : IsMinimalGroup G := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro t hle hg ht
  have back := @inverse_continuous K G _ _ _ _ _ t hg ht G hd ess (MonoidHom.id G)
    (continuous_id_iff_le.mpr hle) bijective_id
  have h : @Continuous G K t _ Subtype.val := back.congr fun x ↦
    congrArg Subtype.val ((Equiv.ofBijective (MonoidHom.id G) bijective_id).symm_apply_apply x)
  exact le_antisymm (continuous_iff_le_induced.mp h) hle

/-- The subgroup square is minimal under the compact subgroup condition on the center
of the completion squared. -/
theorem minimal_square_of_compact_subgroups {K : Type} [Group K] [TopologicalSpace K]
    [T2Space K] [IsTopologicalGroup K] [CompactSpace K] (G : Subgroup K)
    (hd : Dense (G : Set K)) (minG : IsMinimalGroup G) (hcc : IsCountablyCompact (G : Set K))
    (small : ∀ N : Subgroup (K × K), IsClosed (N : Set (K × K)) →
      N ≤ Subgroup.center (K × K) → N ≠ ⊥ → ∃ C : Subgroup (K × K), C ≤ N ∧ C ≠ ⊥ ∧
        IsCompact (C : Set (K × K)) ∧ FirstCountableTopology C) :
    IsMinimalGroup (G.prod G) :=
  minimal_of_essential _ (hd.prod hd)
    (square_essential G (essential_of_minimal G hd minG) hcc small)

end TopologyByExample.OpenProblems.Solutions.TbeOp0898

end

end _Consolidated_004

-- Source: TbeOp0906/Family.lean
section _Consolidated_005

/-!
# The almost disjoint family of Hrušák and Martínez-Ruiz

We work on the binary tree `List Bool`, coded into `ℕ`. Two comparable nodes are compared
through the universal tournament `tau` on their lengths, two incomparable nodes
lexicographically (this is the tournament of Lemma 2.5 of Hrušák and Martínez-Ruiz,
*Selections and weak orderability*, Fund. Math. 203, 2009). Each strict linear order `r` on `ℕ`
is coded by a branch of the tree; pulling `r` back to the nodes of that branch and applying
`exists_pair` gives two sets of nodes on it. The family `family` of all these sets is almost
disjoint, the tournament is almost aligned on it, and it defeats every linear order
(`family_spec`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0906

open TopologyByExample.OpenProblems.Solutions.TbeOp0906.PsiSpace

/-! ### Lexicographic comparison of incomparable lists -/

theorem append_lt_append_iff : ∀ (u v w w' : List Bool), ¬ u <+: v → ¬ v <+: u →
    (u ++ w < v ++ w' ↔ u < v)
  | [], _, _, _, h, _ => absurd (List.nil_prefix) h
  | _ :: _, [], _, _, _, h => absurd (List.nil_prefix) h
  | a :: u, b :: v, w, w', h₁, h₂ => by
    by_cases hab : a = b
    · subst hab
      simp only [List.cons_prefix_cons, true_and] at h₁ h₂
      simp only [List.cons_append, List.cons_lt_cons_iff, true_and, lt_self_iff_false,
        false_or]
      exact append_lt_append_iff u v w w' h₁ h₂
    · simp only [List.cons_append, List.cons_lt_cons_iff, hab, false_and, or_false]

/-! ### Branches -/

/-- The node of length `k` on the branch `f`. -/
def pre (f : ℕ → Bool) (k : ℕ) : List Bool := (List.range k).map f

@[simp] theorem length_pre (f : ℕ → Bool) (k : ℕ) : (pre f k).length = k := by
  simp only [pre, List.length_map, List.length_range]

theorem getElem_pre (f : ℕ → Bool) {k i : ℕ} (hi : i < (pre f k).length) :
    (pre f k)[i] = f i := by
  simp only [pre, List.getElem_map, List.getElem_range]

theorem pre_prefix (f : ℕ → Bool) {k l : ℕ} (h : k ≤ l) : pre f k <+: pre f l := by
  rw [List.prefix_iff_eq_take, length_pre, pre, pre, ← List.map_take, List.take_range,
    min_eq_left h]

theorem pre_comparable (f : ℕ → Bool) (k l : ℕ) : pre f k <+: pre f l ∨ pre f l <+: pre f k := by
  rcases le_total k l with h | h
  · exact Or.inl (pre_prefix f h)
  · exact Or.inr (pre_prefix f h)

/-- Nodes on two branches past a point where the branches differ are incomparable. -/
theorem not_pre_prefix {f g : ℕ → Bool} {m k l : ℕ} (hm : f m ≠ g m) (hk : m < k) :
    ¬ pre f k <+: pre g l := by
  intro h
  have h' := h.getElem (i := m) (by simpa using hk)
  rw [getElem_pre, getElem_pre] at h'
  exact hm h'

theorem pre_lt_pre_iff {f g : ℕ → Bool} {m k l : ℕ} (hm : f m ≠ g m) (hk : m < k)
    (hl : m < l) : pre f k < pre g l ↔ pre f (m + 1) < pre g (m + 1) := by
  obtain ⟨w, hw⟩ := pre_prefix f (Nat.succ_le_of_lt hk)
  obtain ⟨w', hw'⟩ := pre_prefix g (Nat.succ_le_of_lt hl)
  rw [← hw, ← hw']
  exact append_lt_append_iff _ _ _ _ (not_pre_prefix hm (Nat.lt_succ_self m))
    (not_pre_prefix (Ne.symm hm) (Nat.lt_succ_self m))

theorem pre_injective (f : ℕ → Bool) : Function.Injective (pre f) := by
  intro k l h
  simpa only [length_pre] using congrArg List.length h

/-! ### The tournament on the tree -/

/-- The tournament on nodes: `tau` on lengths for comparable nodes, lexicographic for
incomparable ones. -/
def tree (u v : List Bool) : Prop :=
  ((u <+: v ∨ v <+: u) ∧ tau u.length v.length) ∨ (¬ (u <+: v ∨ v <+: u) ∧ u < v)

theorem tree_of_comparable {u v : List Bool} (h : u <+: v ∨ v <+: u) :
    tree u v ↔ tau u.length v.length := by
  simp only [tree, h, true_and, not_true_eq_false, false_and, or_false]

theorem tree_of_incomparable {u v : List Bool} (h : ¬ (u <+: v ∨ v <+: u)) :
    tree u v ↔ u < v := by
  simp only [tree, h, false_and, not_false_eq_true, true_and, false_or]

theorem isTournament_tree : IsTournament tree := by
  intro u v huv
  by_cases h : u <+: v ∨ v <+: u
  · have h' : v <+: u ∨ u <+: v := h.symm
    rw [tree_of_comparable h, tree_of_comparable h']
    apply isTournament_tau
    intro hl
    rcases h with h | h
    · exact huv (h.eq_of_length hl)
    · exact huv (h.eq_of_length hl.symm).symm
  · have h' : ¬ (v <+: u ∨ u <+: v) := fun h'' => h h''.symm
    rw [tree_of_incomparable h, tree_of_incomparable h']
    constructor
    · exact fun h₁ h₂ => lt_asymm h₁ h₂
    · intro h₁
      rcases lt_trichotomy u v with h₂ | h₂ | h₂
      · exact h₂
      · exact absurd h₂ huv
      · exact absurd h₂ h₁

/-- A coding of the nodes by natural numbers. -/
noncomputable def code : List Bool ≃ ℕ :=
  @Denumerable.eqv _ (Denumerable.ofEncodableOfInfinite (List Bool))

/-- The tournament on `ℕ` used for the counterexample. -/
def tt (a b : ℕ) : Prop := tree (code.symm a) (code.symm b)

theorem isTournament_tt : IsTournament tt := fun _ _ hab =>
  isTournament_tree _ _ (fun h => hab (code.symm.injective h))

theorem tt_code (u v : List Bool) : tt (code u) (code v) ↔ tree u v := by
  simp only [tt, Equiv.symm_apply_apply]

/-- The coded nodes of the branch `f`. -/
noncomputable def node (f : ℕ → Bool) (k : ℕ) : ℕ := code (pre f k)

theorem node_injective (f : ℕ → Bool) : Function.Injective (node f) :=
  code.injective.comp (pre_injective f)

/-- Almost disjointness of distinct branches. -/
theorem inter_node_finite {f g : ℕ → Bool} (hfg : f ≠ g) (K K' : Set ℕ) :
    (node f '' K ∩ node g '' K').Finite := by
  obtain ⟨m, hm⟩ := Function.ne_iff.mp hfg
  apply ((finite_Iic m).image (node f)).subset
  rintro _ ⟨⟨k, -, rfl⟩, ⟨l, -, hl⟩⟩
  refine ⟨k, ?_, rfl⟩
  have hpre : pre g l = pre f k := code.injective hl
  have hkl : l = k := by simpa only [length_pre] using congrArg List.length hpre
  subst hkl
  by_contra hmk
  exact not_pre_prefix (l := l) hm (not_le.mp hmk) (hpre ▸ List.prefix_refl (pre g l))

/-- Distinct branches are almost aligned. -/
theorem dom_node {f g : ℕ → Bool} {m : ℕ} (hm : f m ≠ g m)
    (hlt : pre f (m + 1) < pre g (m + 1)) (K K' : Set ℕ) :
    Dom tt (node f '' K) (node g '' K') := by
  refine ⟨node f '' Iic m ∪ node g '' Iic m, ((finite_Iic m).image _).union
    ((finite_Iic m).image _), ?_⟩
  rintro _ ⟨k, -, rfl⟩ _ ⟨l, -, rfl⟩ hk hl
  have hk' : m < k := by
    by_contra h
    exact hk (Or.inl ⟨k, not_lt.mp h, rfl⟩)
  have hl' : m < l := by
    by_contra h
    exact hl (Or.inr ⟨l, not_lt.mp h, rfl⟩)
  rw [node, node, tt_code, tree_of_incomparable (fun h => h.elim
    (not_pre_prefix hm hk') (not_pre_prefix (Ne.symm hm) hl'))]
  exact (pre_lt_pre_iff hm hk' hl').mpr hlt

theorem dom_node_or {f g : ℕ → Bool} (hfg : f ≠ g) (K K' : Set ℕ) :
    Dom tt (node f '' K) (node g '' K') ∨ Dom tt (node g '' K') (node f '' K) := by
  obtain ⟨m, hm⟩ := Function.ne_iff.mp hfg
  rcases lt_trichotomy (pre f (m + 1)) (pre g (m + 1)) with h | h | h
  · exact Or.inl (dom_node hm h K K')
  · exfalso
    exact not_pre_prefix (l := m + 1) hm (Nat.lt_succ_self m) (h ▸ List.prefix_refl _)
  · exact Or.inr (dom_node (Ne.symm hm) h K' K)

/-- A set of nodes on one branch, almost aligned for `tau` in positions, is almost aligned
with every node. -/
theorem aligned_node (f : ℕ → Bool) {K : Set ℕ} (hK : Aligned tau K) (a : ℕ) :
    {x ∈ node f '' K | ¬ tt a x}.Finite ∨ {x ∈ node f '' K | ¬ tt x a}.Finite := by
  set u := code.symm a with hu
  have ha : a = code u := by simp only [hu, Equiv.apply_symm_apply]
  -- reduce to positions
  have himg : ∀ p : ℕ → Prop, {k ∈ K | p k}.Finite →
      {x ∈ node f '' K | ∃ k ∈ K, x = node f k ∧ p k}.Finite := by
    intro p hp
    apply (hp.image (node f)).subset
    rintro _ ⟨-, k, hk, rfl, hpk⟩
    exact ⟨k, ⟨hk, hpk⟩, rfl⟩
  have hsub : ∀ p : ℕ → ℕ → Prop, {x ∈ node f '' K | p a x} ⊆
      {x ∈ node f '' K | ∃ k ∈ K, x = node f k ∧ p a (node f k)} := by
    rintro p _ ⟨⟨k, hk, rfl⟩, hp⟩
    exact ⟨⟨k, hk, rfl⟩, k, hk, rfl, hp⟩
  have hsub' : ∀ p : ℕ → ℕ → Prop, {x ∈ node f '' K | p x a} ⊆
      {x ∈ node f '' K | ∃ k ∈ K, x = node f k ∧ p (node f k) a} := by
    rintro p _ ⟨⟨k, hk, rfl⟩, hp⟩
    exact ⟨⟨k, hk, rfl⟩, k, hk, rfl, hp⟩
  suffices h : {k ∈ K | ¬ tree u (pre f k)}.Finite ∨ {k ∈ K | ¬ tree (pre f k) u}.Finite by
    rcases h with h | h
    · refine Or.inl ((himg _ h).subset ((hsub (fun a x => ¬ tt a x)).trans ?_))
      rintro _ ⟨hx, k, hk, rfl, hp⟩
      refine ⟨hx, k, hk, rfl, ?_⟩
      rwa [ha, node, tt_code] at hp
    · refine Or.inr ((himg _ h).subset ((hsub' (fun x a => ¬ tt x a)).trans ?_))
      rintro _ ⟨hx, k, hk, rfl, hp⟩
      refine ⟨hx, k, hk, rfl, ?_⟩
      rwa [ha, node, tt_code] at hp
  set j := u.length
  by_cases hon : u = pre f j
  · -- the node lies on the branch: use the alignment of positions
    have hcomp : ∀ k, (tree u (pre f k) ↔ tau j k) ∧ (tree (pre f k) u ↔ tau k j) := by
      intro k
      rw [hon]
      exact ⟨by rw [tree_of_comparable (pre_comparable f j k), length_pre, length_pre],
        by rw [tree_of_comparable (pre_comparable f k j), length_pre, length_pre]⟩
    rcases hK j with h | h
    · exact Or.inl (h.subset fun k hk => ⟨hk.1, fun h' => hk.2 ((hcomp k).1.mpr h')⟩)
    · exact Or.inr (h.subset fun k hk => ⟨hk.1, fun h' => hk.2 ((hcomp k).2.mpr h')⟩)
  · -- off the branch: the comparison is eventually constant
    have hinc : ¬ u <+: pre f j := fun h => hon (h.eq_of_length (by simp [j]))
    have hinc' : ¬ pre f j <+: u := fun h => hon (h.eq_of_length (by simp [j])).symm
    have hfar : ∀ k, j < k → ¬ (u <+: pre f k ∨ pre f k <+: u) := by
      intro k hk h
      rcases h with h | h
      · exact hinc (List.prefix_of_prefix_length_le h (pre_prefix f hk.le) (by simp [j]))
      · have := h.length_le
        simp only [length_pre] at this
        omega
    have hdecomp : ∀ k, j < k → ∃ w, pre f k = pre f j ++ w := fun k hk =>
      let ⟨w, hw⟩ := pre_prefix f hk.le
      ⟨w, hw.symm⟩
    rcases lt_trichotomy u (pre f j) with hlt | heq | hgt
    · refine Or.inl ((finite_Iic j).subset ?_)
      intro k hk
      by_contra hkj
      have hkj' : j < k := not_le.mp hkj
      apply hk.2
      rw [tree_of_incomparable (hfar k hkj')]
      obtain ⟨w, hw⟩ := hdecomp k hkj'
      rw [hw]
      simpa only [List.append_nil] using (append_lt_append_iff u (pre f j) [] w hinc hinc').mpr hlt
    · exact absurd heq hon
    · refine Or.inr ((finite_Iic j).subset ?_)
      intro k hk
      by_contra hkj
      have hkj' : j < k := not_le.mp hkj
      apply hk.2
      have hfar' : ¬ (pre f k <+: u ∨ u <+: pre f k) := fun h => hfar k hkj' h.symm
      rw [tree_of_incomparable hfar']
      obtain ⟨w, hw⟩ := hdecomp k hkj'
      rw [hw]
      simpa only [List.append_nil] using (append_lt_append_iff (pre f j) u w [] hinc' hinc).mpr hgt

/-! ### Coding linear orders by branches -/

/-- The branch coding a relation on `ℕ`. -/
noncomputable def branch (r : ℕ → ℕ → Prop) : ℕ → Bool := fun k =>
  @decide (r k.unpair.1 k.unpair.2) (Classical.propDecidable _)

theorem branch_injective : Function.Injective branch := by
  intro r s h
  funext a b
  have := congrFun h (Nat.pair a b)
  simp only [branch, Nat.unpair_pair] at this
  exact propext (by simpa using this)

/-- The strict linear orders on `ℕ`. -/
abbrev Orders := {r : ℕ → ℕ → Prop // IsStrictLinear r}

/-- The order `r` pulled back to positions on its own branch. -/
def posOrder (r : Orders) (k l : ℕ) : Prop := r.val (node (branch r.val) k) (node (branch r.val) l)

theorem isStrictLinear_posOrder (r : Orders) : IsStrictLinear (posOrder r) :=
  ⟨fun _ => r.property.irrefl _, fun _ _ _ => r.property.trans _ _ _,
    fun _ _ hab => r.property.total _ _ fun h => hab (node_injective _ h)⟩

theorem exists_pair_posOrder (r : Orders) :
    ∃ K : Bool → Set ℕ, (K false).Infinite ∧ (K true).Infinite ∧ Disjoint (K false) (K true) ∧
      (∀ a ∈ K false, ∀ b ∈ K true, tau a b) ∧ Aligned tau (K false) ∧ Aligned tau (K true) ∧
      (FinPred (posOrder r) (K false ∪ K true) ∨
        FinPred (fun a b => posOrder r b a) (K false ∪ K true)) := by
  obtain ⟨K₀, K₁, h⟩ := exists_pair isTournament_tau univ_tau (isStrictLinear_posOrder r)
  exact ⟨fun b => if b then K₁ else K₀, h⟩

/-- The two position sets chosen for the order `r`. -/
noncomputable def posSets (r : Orders) : Bool → Set ℕ := (exists_pair_posOrder r).choose

theorem posSets_spec (r : Orders) :
    (posSets r false).Infinite ∧ (posSets r true).Infinite ∧
      Disjoint (posSets r false) (posSets r true) ∧
      (∀ a ∈ posSets r false, ∀ b ∈ posSets r true, tau a b) ∧
      Aligned tau (posSets r false) ∧ Aligned tau (posSets r true) ∧
      (FinPred (posOrder r) (posSets r false ∪ posSets r true) ∨
        FinPred (fun a b => posOrder r b a) (posSets r false ∪ posSets r true)) :=
  (exists_pair_posOrder r).choose_spec

/-- The member of the family attached to the order `r` and the index `b`. -/
noncomputable def member (r : Orders) (b : Bool) : Set ℕ := node (branch r.val) '' posSets r b

/-- The almost disjoint family. -/
noncomputable def family : Set (Set ℕ) := range fun q : Orders × Bool => member q.1 q.2

theorem posSets_infinite (r : Orders) (b : Bool) : (posSets r b).Infinite := by
  cases b
  · exact (posSets_spec r).1
  · exact (posSets_spec r).2.1

theorem posSets_aligned (r : Orders) (b : Bool) : Aligned tau (posSets r b) := by
  cases b
  · exact (posSets_spec r).2.2.2.2.1
  · exact (posSets_spec r).2.2.2.2.2.1

theorem posSets_disjoint (r : Orders) {b b' : Bool} (h : b ≠ b') :
    Disjoint (posSets r b) (posSets r b') := by
  cases b <;> cases b'
  · exact absurd rfl h
  · exact (posSets_spec r).2.2.1
  · exact (posSets_spec r).2.2.1.symm
  · exact absurd rfl h

theorem member_infinite (r : Orders) (b : Bool) : (member r b).Infinite :=
  (posSets_infinite r b).image (node_injective _).injOn

theorem member_disjoint (r : Orders) {b b' : Bool} (h : b ≠ b') :
    Disjoint (member r b) (member r b') :=
  (disjoint_image_iff (node_injective _)).mpr (posSets_disjoint r h)

theorem dom_member_same (r : Orders) : Dom tt (member r false) (member r true) := by
  refine ⟨∅, finite_empty, ?_⟩
  rintro _ ⟨k, hk, rfl⟩ _ ⟨l, hl, rfl⟩ - -
  have hkl : k ≠ l := fun h => Set.disjoint_left.mp (posSets_spec r).2.2.1 hk (h ▸ hl)
  rw [node, node, tt_code, tree_of_comparable (pre_comparable _ k l), length_pre, length_pre]
  exact (posSets_spec r).2.2.2.1 k hk l hl

theorem family_infinite : ∀ S ∈ family, S.Infinite := by
  rintro _ ⟨⟨r, b⟩, rfl⟩
  exact member_infinite r b

theorem family_pairwise : family.Pairwise fun S S' => (S ∩ S').Finite := by
  rintro _ ⟨⟨r, b⟩, rfl⟩ _ ⟨⟨s, b'⟩, rfl⟩ hne
  by_cases hrs : r = s
  · subst hrs
    have hb : b ≠ b' := fun h => hne (by subst h; rfl)
    rw [(member_disjoint r hb).inter_eq]
    exact finite_empty
  · exact inter_node_finite (fun h => hrs (Subtype.ext (branch_injective h))) _ _

theorem family_dom : ∀ S ∈ family, ∀ S' ∈ family, S ≠ S' → Dom tt S S' ∨ Dom tt S' S := by
  rintro _ ⟨⟨r, b⟩, rfl⟩ _ ⟨⟨s, b'⟩, rfl⟩ hne
  by_cases hrs : r = s
  · subst hrs
    have hb : b ≠ b' := fun h => hne (by subst h; rfl)
    cases b <;> cases b'
    · exact absurd rfl hb
    · exact Or.inl (dom_member_same r)
    · exact Or.inr (dom_member_same r)
    · exact absurd rfl hb
  · exact dom_node_or (fun h => hrs (Subtype.ext (branch_injective h))) _ _

theorem family_aligned : ∀ m, ∀ S ∈ family, {x ∈ S | ¬ tt m x}.Finite ∨
    {x ∈ S | ¬ tt x m}.Finite := by
  rintro m _ ⟨⟨r, b⟩, rfl⟩
  exact aligned_node _ (posSets_aligned r b) m

theorem finPred_image {r : ℕ → ℕ → Prop} (g : ℕ → ℕ) {W : Set ℕ}
    (h : FinPred (fun k l => r (g k) (g l)) W) : FinPred r (g '' W) := by
  rintro _ ⟨l, hl, rfl⟩
  apply ((h l hl).image g).subset
  rintro _ ⟨⟨k, hk, rfl⟩, hr⟩
  exact ⟨k, ⟨hk, hr⟩, rfl⟩

theorem family_defeats : ∀ r : ℕ → ℕ → Prop, IsStrictLinear r → ∃ S₀ ∈ family, ∃ S₁ ∈ family,
    S₀ ≠ S₁ ∧ (FinPred r (S₀ ∪ S₁) ∨ FinPred (fun a b => r b a) (S₀ ∪ S₁)) := by
  intro r hr
  let o : Orders := ⟨r, hr⟩
  refine ⟨member o false, ⟨(o, false), rfl⟩, member o true, ⟨(o, true), rfl⟩, ?_, ?_⟩
  · intro h
    obtain ⟨x, hx⟩ := (member_infinite o false).nonempty
    exact Set.disjoint_left.mp (member_disjoint o (by decide)) hx (h ▸ hx)
  · rw [member, member, ← image_union]
    rcases (posSets_spec o).2.2.2.2.2.2 with h | h
    · exact Or.inl (finPred_image _ h)
    · exact Or.inr (finPred_image (r := fun a b => r b a) _ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp0906

end

end _Consolidated_005

-- Source: TbeOp2435/Dense.lean
section _Consolidated_006

/-!
# Dense subgroups of an infinite symmetric group are totally minimal

Let `X` be an infinite type and `G` a subgroup of `Equiv.Perm X` that is dense for the topology of
pointwise convergence. Then `G`, with the subspace topology, is a minimal topological group and
has no closed normal subgroups other than `⊥` and `⊤`; hence it is totally minimal. Shakhmatov
(arXiv:0901.0175) attributes these facts to Dierolf and Schwanengel (1977); that paper was not
consulted.

The argument given here is our own. Gaughan's theorem is available in the library in the form
`TopologyByExample.GroupTopologies.zariskiTopology_perm_eq_pointwiseTopology` (after Banakh,
Guran and Protasov). Given a coarser Hausdorff group topology `τ` on `G`, the closures in
`Equiv.Perm X` of the `τ`-neighbourhoods of `1` form a group filter basis on `Equiv.Perm X`. (For
the conjugation axiom, conjugation by `s` is written as conjugation by an element `g ∈ G`
followed by conjugation by `s * g⁻¹`, an element which fixes a prescribed finite set and so lies
in the closure of any given neighbourhood.) The intersection of the basis is a closed normal
subgroup of `Equiv.Perm X` meeting `G` trivially, so it is trivial. Hence the topology of the
basis is a Hausdorff group topology on `Equiv.Perm X`, so by Gaughan's theorem it is finer than
the pointwise topology; pulling back to `G` shows that `τ` is the subspace topology.

## Main results

* `TbeOp2435.continuous_of_dense`: the key step, stated for an injective homomorphism with dense
  range.
* `TbeOp2435.isMinimalGroup_of_dense`: a dense subgroup is a minimal group.
* `TbeOp2435.normal_eq_bot_or_eq_top_of_dense`: its closed normal subgroups are `⊥` and `⊤`.
* `TbeOp2435.isTotallyMinimalGroup_of_dense`: it is totally minimal.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter TopologicalSpace Topology Equiv Equiv.Perm
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2435

universe u

variable {X : Type u}

theorem perm_inv_apply_self (f : Perm X) (x : X) : f⁻¹ (f x) = x := Perm.inv_eq_iff_eq.mpr rfl

theorem perm_apply_inv_self (f : Perm X) (x : X) : f (f⁻¹ x) = x := (eq_symm_apply f).mp rfl

section Pointwise

attribute [local instance] pointwiseTopology isTopologicalGroup_pointwiseTopology
  t2Space_pointwiseTopology

/-- If `a * b * c⁻¹ ∈ D` for all `a ∈ A`, `b ∈ B`, `c ∈ C`, the same holds for the closures. -/
theorem mul_mul_inv_mem_closure {A B C D : Set (Perm X)}
    (h : ∀ a ∈ A, ∀ b ∈ B, ∀ c ∈ C, a * b * c⁻¹ ∈ D) {a b c : Perm X} (ha : a ∈ closure A)
    (hb : b ∈ closure B) (hc : c ∈ closure C) : a * b * c⁻¹ ∈ closure D := by
  have hcont : Continuous fun p : Perm X × Perm X × Perm X => p.1 * p.2.1 * p.2.2⁻¹ := by
    fun_prop
  have hmem : (a, b, c) ∈ closure (A ×ˢ B ×ˢ C) := by
    rw [closure_prod_eq, closure_prod_eq]
    exact ⟨ha, hb, hc⟩
  exact map_mem_closure (f := fun p : Perm X × Perm X × Perm X => p.1 * p.2.1 * p.2.2⁻¹) hcont
    hmem fun p hp => h _ hp.1 _ hp.2.1 _ hp.2.2

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a topological group, every neighbourhood `V` of `1` contains `a * b * c⁻¹` for all `a`, `b`,
`c` in some smaller neighbourhood. -/
theorem exists_nhds_one_mul_mul_inv {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ W ∈ 𝓝 (1 : G), ∀ a ∈ W, ∀ b ∈ W, ∀ c ∈ W, a * b * c⁻¹ ∈ V := by
  obtain ⟨V₂, hV₂, h₂⟩ := exists_nhds_one_split hV
  obtain ⟨V₃, hV₃, h₃⟩ := exists_nhds_one_split hV₂
  refine ⟨V₃ ∩ V₂⁻¹, inter_mem hV₃ (inv_mem_nhds_one G hV₂), ?_⟩
  intro a ha b hb c hc
  exact h₂ _ (h₃ _ ha.1 _ hb.1) _ (Set.mem_inv.1 hc.2)

/-- The closures of the images of the neighbourhoods of `1`. -/
def hatSets (ι : G →* Perm X) : Set (Set (Perm X)) :=
  {U | ∃ V ∈ 𝓝 (1 : G), U = closure (ι '' V)}

variable (ι : G →* Perm X)

omit [TopologicalSpace G] [IsTopologicalGroup G] in
/-- Conjugating by a fixed element of `G` maps closures of images into closures of images. -/
theorem conj_mem_closure_image {V W : Set G} (g : G) (hW : ∀ w ∈ W, g * w * g⁻¹ ∈ V) {w : Perm X}
    (hw : w ∈ closure (ι '' W)) : ι g * w * (ι g)⁻¹ ∈ closure (ι '' V) := by
  refine mul_mul_inv_mem_closure (A := ι '' {g}) (C := ι '' {g}) ?_
    (subset_closure ⟨g, rfl, rfl⟩) hw (subset_closure ⟨g, rfl, rfl⟩)
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩
  rw [mem_singleton_iff] at ha hc
  rw [ha, hc]
  exact ⟨g * b * g⁻¹, hW b hb, by simp⟩

omit [TopologicalSpace G] [IsTopologicalGroup G] in
/-- Closures of images are closed under `(a, b, c) ↦ a * b * c⁻¹` when the sets are. -/
theorem mul_mul_inv_mem_closure_image {V W : Set G}
    (hW : ∀ a ∈ W, ∀ b ∈ W, ∀ c ∈ W, a * b * c⁻¹ ∈ V)
    {a b c : Perm X} (ha : a ∈ closure (ι '' W)) (hb : b ∈ closure (ι '' W))
    (hc : c ∈ closure (ι '' W)) : a * b * c⁻¹ ∈ closure (ι '' V) := by
  refine mul_mul_inv_mem_closure ?_ ha hb hc
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩
  exact ⟨a * b * c⁻¹, hW a ha b hb c hc, by simp⟩

omit [IsTopologicalGroup G] in
/-- `1` lies in the closure of the image of a neighbourhood of `1`. -/
theorem one_mem_closure_image {V : Set G} (hV : V ∈ 𝓝 (1 : G)) : (1 : Perm X) ∈ closure (ι '' V) :=
  subset_closure ⟨1, mem_of_mem_nhds hV, map_one ι⟩

/-- The standing hypotheses: `ι` has dense range, and every neighbourhood of `1` contains the
elements whose images fix a finite set pointwise. -/
structure DenseCoarse (ι : G →* Perm X) : Prop where
  dense : ∀ (p : Perm X) (F : Finset X), ∃ g : G, ι g ∈ agreeSet p F
  coarse : ∀ V ∈ 𝓝 (1 : G), ∃ F : Finset X, ∀ g : G, (∀ x ∈ F, ι g x = x) → g ∈ V

variable {ι}

/-- The group filter basis of closures of images of neighbourhoods of `1`. -/
@[instance_reducible]
def hatBasis (hι : DenseCoarse ι) : GroupFilterBasis (Perm X) where
  sets := hatSets ι
  nonempty := ⟨_, univ, univ_mem, rfl⟩
  inter_sets := by
    rintro _ _ ⟨V, hV, rfl⟩ ⟨V', hV', rfl⟩
    exact ⟨_, ⟨V ∩ V', inter_mem hV hV', rfl⟩,
      subset_inter (closure_mono (image_mono inter_subset_left))
        (closure_mono (image_mono inter_subset_right))⟩
  one' := by
    rintro _ ⟨V, hV, rfl⟩
    exact one_mem_closure_image ι hV
  mul' := by
    rintro _ ⟨V, hV, rfl⟩
    obtain ⟨W, hW, hWV⟩ := exists_nhds_one_mul_mul_inv hV
    refine ⟨_, ⟨W, hW, rfl⟩, ?_⟩
    rintro _ ⟨a, ha, b, hb, rfl⟩
    simpa only [inv_one,
        mul_one] using mul_mul_inv_mem_closure_image ι hWV ha hb (one_mem_closure_image ι hW)
  inv' := by
    rintro _ ⟨V, hV, rfl⟩
    obtain ⟨W, hW, hWV⟩ := exists_nhds_one_mul_mul_inv hV
    refine ⟨_, ⟨W, hW, rfl⟩, fun c hc => ?_⟩
    simpa using mul_mul_inv_mem_closure_image ι hWV (one_mem_closure_image ι hW)
      (one_mem_closure_image ι hW) hc
  conj' := by
    rintro s _ ⟨V, hV, rfl⟩
    obtain ⟨V₁, hV₁, hV₁V⟩ := exists_nhds_one_mul_mul_inv hV
    obtain ⟨F, hF⟩ := hι.coarse V₁ hV₁
    classical
    obtain ⟨g, hg⟩ := hι.dense s (F.image ⇑(s⁻¹))
    set u : Perm X := s * (ι g)⁻¹ with hu
    have hufix : ∀ y ∈ F, u y = y := by
      intro y hy
      have h1 : ι g (s⁻¹ y) = s (s⁻¹ y) := hg _ (Finset.mem_image_of_mem _ hy)
      rw [perm_apply_inv_self] at h1
      have h2 : (ι g)⁻¹ y = s⁻¹ y := Perm.inv_eq_iff_eq.2 h1.symm
      simp only [hu, Perm.coe_mul, Function.comp_apply]
      rw [h2, perm_apply_inv_self]
    have hu₁ : u ∈ closure (ι '' V₁) := by
      rw [mem_closure_pointwise_iff]
      intro F'
      obtain ⟨g', hg'⟩ := hι.dense u (F ∪ F')
      refine ⟨ι g', ⟨g', hF g' fun x hx => ?_, rfl⟩,
        fun x hx => hg' x (Finset.mem_union_right _ hx)⟩
      rw [hg' x (Finset.mem_union_left _ hx), hufix x hx]
    have hW : (fun w => g * w * g⁻¹) ⁻¹' V₁ ∈ 𝓝 (1 : G) := by
      have : ContinuousAt (fun w : G => g * w * g⁻¹) 1 := by fun_prop
      exact this.preimage_mem_nhds (by simpa using hV₁)
    refine ⟨_, ⟨_, hW, rfl⟩, fun w hw => ?_⟩
    have hgw := conj_mem_closure_image ι g (fun w hw => hw) hw
    have := mul_mul_inv_mem_closure_image ι hV₁V hu₁ hgw hu₁
    simp only [mem_preimage]
    convert this using 1
    simp only [hu]
    group

/-- The intersection of the sets of `hatBasis`, a closed normal subgroup. -/
def hatKernel (hι : DenseCoarse ι) : Subgroup (Perm X) where
  carrier := {p | ∀ U ∈ hatSets ι, p ∈ U}
  mul_mem' {p q} hp hq U hU := by
    obtain ⟨V, hV, hVU⟩ := (hatBasis hι).mul' hU
    exact hVU ⟨p, hp V hV, q, hq V hV, rfl⟩
  one_mem' U hU := (hatBasis hι).one' hU
  inv_mem' {p} hp U hU := by
    obtain ⟨V, hV, hVU⟩ := (hatBasis hι).inv' hU
    exact hVU (hp V hV)

instance hatKernel_normal (hι : DenseCoarse ι) : (hatKernel hι).Normal where
  conj_mem p hp s U hU := by
    obtain ⟨V, hV, hVU⟩ := (hatBasis hι).conj' s hU
    exact hVU (hp V hV)

theorem isClosed_hatKernel (hι : DenseCoarse ι) : IsClosed (hatKernel hι : Set (Perm X)) := by
  have : (hatKernel hι : Set (Perm X)) = ⋂ U ∈ hatSets ι, U := by
    ext p
    simp only [hatKernel, Subgroup.coe_set_mk, Submonoid.coe_set_mk, Subsemigroup.coe_set_mk,
        mem_ofPred_eq, mem_iInter]
  rw [this]
  refine isClosed_biInter ?_
  rintro _ ⟨V, _, rfl⟩
  exact isClosed_closure

variable [T2Space G]

/-- The kernel meets the image of `ι` only in `1`. -/
theorem eq_one_of_mem_hatKernel (hι : DenseCoarse ι) {g : G} (hg : ι g ∈ hatKernel hι) :
    g = 1 := by
  by_contra hg1
  have := IsTopologicalGroup.regularSpace G
  obtain ⟨V, hV, hVc, hVg⟩ := exists_mem_nhds_isClosed_subset
    (compl_singleton_mem_nhds (Ne.symm hg1))
  have hgV : g ∉ V := fun h => hVg h rfl
  have hO : (fun h => g * h) ⁻¹' Vᶜ ∈ 𝓝 (1 : G) := by
    have : ContinuousAt (fun h : G => g * h) 1 := by fun_prop
    exact this.preimage_mem_nhds (by simpa using hVc.isOpen_compl.mem_nhds hgV)
  obtain ⟨F, hF⟩ := hι.coarse _ hO
  have hcl := hg _ ⟨V, hV, rfl⟩
  rw [mem_closure_pointwise_iff] at hcl
  obtain ⟨_, ⟨v, hv, rfl⟩, hvF⟩ := hcl F
  have := hF (g⁻¹ * v) fun x hx => by
    rw [map_mul, map_inv, Perm.coe_mul, Function.comp_apply, hvF x hx, perm_inv_apply_self]
  exact (show g * (g⁻¹ * v) ∉ V from this) (by rwa [mul_inv_cancel_left])

/-- Under the standing hypotheses, every stabiliser `{g | ι g x = x}` is a neighbourhood of `1`. -/
theorem stab_mem_nhds [Infinite X] (hι : DenseCoarse ι) (x : X) :
    {g : G | ι g x = x} ∈ 𝓝 (1 : G) := by
  classical
  -- the kernel is trivial
  have hbot : hatKernel hι = ⊥ := by
    rcases normal_eq_bot_or_eq_top (isClosed_hatKernel hι) with h | h
    · exact h
    obtain ⟨y, hy⟩ := Infinite.exists_notMem_finset ({x} : Finset X)
    obtain ⟨g, hg⟩ := hι.dense (swap x y) {x}
    have hgx : ι g x = y := by simpa only [swap_apply_left] using hg x (Finset.mem_singleton_self x)
    have hg1 := eq_one_of_mem_hatKernel hι (h ▸ Subgroup.mem_top (ι g))
    rw [hg1, map_one, Perm.one_apply] at hgx
    exact absurd hgx.symm (by simpa using hy)
  -- so the topology of `hatBasis` is a `T₁` group topology
  let B := hatBasis hι
  let tB : TopologicalSpace (Perm X) := B.topology
  have hgrp : @IsTopologicalGroup (Perm X) tB _ := B.isTopologicalGroup
  have hT1 : @T1Space (Perm X) tB := by
    refine @IsTopologicalGroup.t1Space _ tB _ hgrp.toContinuousMul ?_
    rw [← @closure_subset_iff_isClosed _ tB]
    intro p hp
    rw [@mem_closure_iff_nhds _ tB] at hp
    have : p⁻¹ ∈ hatKernel hι := by
      intro U hU
      obtain ⟨_, ⟨u, hu, hpu⟩, h1⟩ := hp _ ((B.nhds_hasBasis p).mem_of_mem hU)
      rw [mem_singleton_iff] at h1
      rw [h1] at hpu
      rw [show p⁻¹ = u from (inv_eq_of_mul_eq_one_right hpu)]
      exact hu
    rw [hbot, Subgroup.mem_bot, inv_eq_one] at this
    exact this
  -- by Gaughan's theorem it is finer than the pointwise topology
  have hle : tB ≤ pointwiseTopology X := by
    rw [← TopologyByExample.GroupTopologies.zariskiTopology_perm_eq_pointwiseTopology]
    exact @TopologyByExample.GroupTopologies.le_zariskiTopology _ _ tB hgrp hT1
  have hstab : {p : Perm X | p x = x} ∈ @nhds _ tB 1 :=
    @IsOpen.mem_nhds _ tB _ _ (hle _ (isOpen_pointwiseTopology_setOf_apply_eq x x)) rfl
  obtain ⟨_, ⟨V, hV, rfl⟩, hVU⟩ := (B.nhds_hasBasis 1).mem_iff.1 hstab
  refine Filter.mem_of_superset hV fun g hg => ?_
  exact hVU ⟨ι g, @subset_closure _ (pointwiseTopology X) _ (ι g) ⟨g, hg, rfl⟩, one_mul _⟩

/-- **Key step.** Under the standing hypotheses, `ι` is continuous for the pointwise topology. -/
theorem continuous_of_dense [Infinite X] (hι : DenseCoarse ι) : Continuous ι := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ ⟨x, y, rfl⟩
  rw [isOpen_iff_mem_nhds]
  intro g₀ hg₀
  have hS := stab_mem_nhds hι x
  have : ContinuousAt (fun h : G => g₀⁻¹ * h) g₀ := by fun_prop
  have hS' : (fun h => g₀⁻¹ * h) ⁻¹' {g : G | ι g x = x} ∈ 𝓝 g₀ :=
    this.preimage_mem_nhds (by simpa using hS)
  refine Filter.mem_of_superset hS' fun h hh => ?_
  simp only [mem_preimage, mem_ofPred_eq, map_mul, map_inv, Perm.coe_mul,
    Function.comp_apply] at hh hg₀ ⊢
  rw [Perm.inv_eq_iff_eq] at hh
  rw [← hg₀, hh]

end Pointwise

section Subgroup

attribute [local instance] pointwiseTopology isTopologicalGroup_pointwiseTopology
  t2Space_pointwiseTopology

/-- A subgroup of `Equiv.Perm X` is dense in the topology of pointwise convergence. -/
def IsPointwiseDense (Γ : Subgroup (Perm X)) : Prop :=
  ∀ (p : Perm X) (F : Finset X), ∃ g ∈ Γ, g ∈ agreeSet p F

variable [Infinite X] {Γ : Subgroup (Perm X)}

omit [Infinite X] in
/-- A dense subgroup is dense. -/
theorem mem_closure_of_isPointwiseDense (hΓ : IsPointwiseDense Γ) (s : Perm X) :
    s ∈ closure (Γ : Set (Perm X)) :=
  mem_closure_pointwise_iff.2 fun F => hΓ s F

/-- A dense subgroup of `Equiv.Perm X` is a minimal topological group. -/
theorem isMinimalGroup_of_dense (hΓ : IsPointwiseDense Γ) : IsMinimalGroup Γ := by
  refine ⟨inferInstance, inferInstance, fun t' ht' h1 h2 => le_antisymm ?_ ht'⟩
  have hcoarse : ∀ V ∈ @nhds Γ t' 1, ∃ F : Finset X,
      ∀ g : Γ, (∀ x ∈ F, Γ.subtype g x = x) → g ∈ V := by
    intro V hV
    have hV' : V ∈ @nhds Γ instTopologicalSpaceSubtype 1 := nhds_mono ht' hV
    have hV'' : V ∈ Filter.comap Subtype.val (𝓝 ((1 : Γ) : Perm X)) := by
      rw [← nhds_induced]
      exact hV'
    obtain ⟨u, hu, huV⟩ := Filter.mem_comap.1 hV''
    obtain ⟨F, hF⟩ := mem_nhds_pointwise_iff.1 hu
    exact ⟨F, fun g hg => huV (hF fun x hx => hg x hx)⟩
  let := t'
  have hι : DenseCoarse Γ.subtype := ⟨fun p F => by
    obtain ⟨g, hg, hgF⟩ := hΓ p F
    exact ⟨⟨g, hg⟩, hgF⟩, hcoarse⟩
  exact continuous_iff_le_induced.1 (continuous_of_dense hι)

/-- A dense subgroup of `Equiv.Perm X` has no closed normal subgroups other than `⊥` and `⊤`. -/
theorem normal_eq_bot_or_eq_top_of_dense (hΓ : IsPointwiseDense Γ) {N : Subgroup Γ}
    [hN : N.Normal] (hcl : IsClosed (N : Set Γ)) : N = ⊥ ∨ N = ⊤ := by
  let M : Subgroup (Perm X) := (N.map Γ.subtype).topologicalClosure
  have hMcoe : (M : Set (Perm X)) = closure (Subtype.val '' (N : Set Γ)) := by
    rw [Subgroup.topologicalClosure_coe, Subgroup.coe_map]
    rfl
  have hMn : M.Normal := by
    constructor
    intro m hm s
    have hA : IsClosed {s : Perm X | ∀ m ∈ (M : Set (Perm X)), s * m * s⁻¹ ∈ (M : Set _)} := by
      have : {s : Perm X | ∀ m ∈ (M : Set (Perm X)), s * m * s⁻¹ ∈ (M : Set _)} =
          ⋂ m ∈ (M : Set (Perm X)), (fun s => s * m * s⁻¹) ⁻¹' M := by
        ext
        simp only [SetLike.mem_coe, mem_ofPred_eq, mem_iInter, mem_preimage]
      rw [this]
      exact isClosed_biInter fun m _ => (N.map Γ.subtype).isClosed_topologicalClosure.preimage
        (show Continuous fun s : Perm X => s * m * s⁻¹ by fun_prop)
    have hsub : (Γ : Set (Perm X)) ⊆
        {s : Perm X | ∀ m ∈ (M : Set (Perm X)), s * m * s⁻¹ ∈ (M : Set _)} := by
      intro g hg m hm
      rw [hMcoe] at hm ⊢
      refine map_mem_closure (f := fun m => g * m * g⁻¹) (by fun_prop) hm ?_
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨⟨g, hg⟩ * n * ⟨g, hg⟩⁻¹, hN.conj_mem n hn ⟨g, hg⟩, rfl⟩
    exact (hA.closure_subset_iff.2 hsub) (mem_closure_of_isPointwiseDense hΓ s) m hm
  rcases normal_eq_bot_or_eq_top (N := M) (N.map Γ.subtype).isClosed_topologicalClosure with h | h
  · left
    rw [eq_bot_iff]
    intro n hn
    have : (n : Perm X) ∈ M := (N.map Γ.subtype).le_topologicalClosure ⟨n, hn, rfl⟩
    rw [h, Subgroup.mem_bot] at this
    exact Subgroup.mem_bot.2 (Subtype.ext this)
  · right
    rw [eq_top_iff]
    intro n _
    have hn : (n : Perm X) ∈ (M : Set (Perm X)) := by rw [h]; trivial
    rw [hMcoe] at hn
    rw [← SetLike.mem_coe, ← hcl.closure_eq,
      Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact hn

/-- A dense subgroup of `Equiv.Perm X`, for an infinite `X`, is a totally minimal group. -/
theorem isTotallyMinimalGroup_of_dense (hΓ : IsPointwiseDense Γ) : IsTotallyMinimalGroup Γ := by
  refine ⟨inferInstance, inferInstance, fun H _ tH φ hH1 hH2 hφ hsurj => ?_⟩
  have hmin := isMinimalGroup_of_dense hΓ
  have hker : IsClosed (φ.ker : Set Γ) := by
    have : (φ.ker : Set Γ) = φ ⁻¹' {1} := by
      ext
      simp only [SetLike.mem_coe, MonoidHom.mem_ker, mem_preimage, mem_singleton_iff]
    rw [this]
    exact isClosed_singleton.preimage hφ
  rcases normal_eq_bot_or_eq_top_of_dense hΓ hker with h | h
  · have hinj : Function.Injective φ := (MonoidHom.ker_eq_bot_iff φ).1 h
    let t' : TopologicalSpace Γ := TopologicalSpace.induced φ tH
    have h1 : @IsTopologicalGroup Γ t' _ := isTopologicalGroup_induced φ
    have h2 : @T2Space Γ t' := @T2Space.of_injective_continuous Γ H t' _ _ φ hinj
      continuous_induced_dom
    have hle : (instTopologicalSpaceSubtype : TopologicalSpace Γ) ≤ t' :=
      continuous_iff_le_induced.1 hφ
    have heq : t' = _ := hmin.2.2 t' hle h1 h2
    intro U hU
    have hU' : IsOpen[t'] U := by rw [heq]; exact hU
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU'
    rw [Set.image_preimage_eq W hsurj]
    exact hW
  · have hsub : ∀ y : H, y = 1 := fun y => by
      obtain ⟨g, rfl⟩ := hsurj y
      have : g ∈ φ.ker := h ▸ Subgroup.mem_top g
      exact this
    intro U _
    rcases (φ '' U).eq_empty_or_nonempty with he | ⟨y, hy⟩
    · rw [he]
      exact isOpen_empty
    · have : φ '' U = univ := eq_univ_of_forall fun z => by rwa [hsub z, ← hsub y]
      rw [this]
      exact isOpen_univ

end Subgroup

end TopologyByExample.OpenProblems.Solutions.TbeOp2435

end
end

end _Consolidated_006

-- Source: TbeOp4715/Bridge.lean
section _Consolidated_007

/-!
# `π`-weight and density: attainment lemmas

The `π`-weight `topPiWeight X` and the density `topDensity X` of the open-problem catalogue are
infima of cardinals; since cardinals are well-ordered, both are attained. This file records the
attainment and the comparison lemmas used by the Juhász–Shelah theorem: a dense subset of a dense
subspace is dense in the whole space, and a dense subspace `Y` has density at most the `π`-weight.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4715

open Set Cardinal TopologyByExample.OpenProblems

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The `π`-weight is attained by some `π`-base. -/
theorem exists_isPiBase_mk_eq_topPiWeight :
    ∃ P : Set (Set X), IsPiBase P ∧ #P = topPiWeight X := by
  have hne : {κ : Cardinal.{u} | ∃ P : Set (Set X), (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
      (∀ V, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) ∧ #P = κ}.Nonempty :=
    ⟨_, openNonempty X, fun U hU ↦ hU, fun V hV hVne ↦ ⟨V, ⟨hV, hVne⟩, le_rfl⟩, rfl⟩
  obtain ⟨P, h1, h2, h3⟩ := csInf_mem hne
  exact ⟨P, ⟨h1, h2⟩, h3⟩

/-- Every `π`-base has at least `topPiWeight X` members. -/
theorem topPiWeight_le_mk {P : Set (Set X)} (hP : IsPiBase P) : topPiWeight X ≤ #P :=
  csInf_le' ⟨P, hP.1, hP.2, rfl⟩

/-- The density is attained by some dense subset. -/
theorem exists_dense_mk_eq_topDensity (Y : Type u) [TopologicalSpace Y] :
    ∃ D : Set Y, Dense D ∧ #D = topDensity Y := by
  have hne : {κ : Cardinal.{u} | ∃ D : Set Y, Dense D ∧ #D = κ}.Nonempty :=
    ⟨_, univ, dense_univ, rfl⟩
  exact csInf_mem hne

/-- A dense subset has at least `topDensity` members. -/
theorem topDensity_le_mk {Y : Type u} [TopologicalSpace Y] {D : Set Y} (hD : Dense D) :
    topDensity Y ≤ #D :=
  csInf_le' ⟨D, hD, rfl⟩

/-- A dense subset of a dense subspace is dense in the whole space. -/
theorem Dense.dense_image_subtypeVal {Y : Set X} (hY : Dense Y) {D : Set Y} (hD : Dense D) :
    Dense (Subtype.val '' D) :=
  hY.denseRange_subtypeVal.dense_image continuous_subtypeVal hD

/-- A dense subspace has density at most the `π`-weight. -/
theorem topDensity_le_topPiWeight {Y : Set X} (hY : Dense Y) : topDensity Y ≤ topPiWeight X := by
  obtain ⟨P, hP, hPc⟩ := exists_isPiBase_mk_eq_topPiWeight (X := X)
  have hpick : ∀ U : P, ∃ y : Y, (y : X) ∈ (U : Set X) := fun U ↦ by
    obtain ⟨y, hyU, hyY⟩ := hY.inter_open_nonempty _ (hP.1 _ U.property).1
      (hP.1 _ U.property).2
    exact ⟨⟨y, hyY⟩, hyU⟩
  choose pick hpick using hpick
  have hD : Dense (range pick) := by
    rw [dense_iff_inter_open]
    rintro V hV ⟨v, hv⟩
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
    obtain ⟨U, hU, hUW⟩ := hP.2 W hW ⟨v, hv⟩
    exact ⟨pick ⟨U, hU⟩, hUW (hpick ⟨U, hU⟩), mem_range_self _⟩
  exact (topDensity_le_mk hD).trans (mk_range_le.trans hPc.le)

end TopologyByExample.OpenProblems.Solutions.TbeOp4715

end

end _Consolidated_007
