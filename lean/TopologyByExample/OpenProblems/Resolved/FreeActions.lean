/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.BoundedOrder
import Mathlib.Topology.Compactness.Paracompact

/-!
# Free actions of finite groups on spaces of finite large inductive dimension

Let a finite group act freely by homeomorphisms on a paracompact Hausdorff space `X` whose large
inductive dimension is at most `d`. Then `X` has a finite closed cover whose members are disjoint
from all their translates. This answers a problem of Balogh, Mashburn and Nyikos. For spaces of
finite covering dimension the result is due to P. von Rosenberg, according to E. Pearl's list of
problems from Topology Proceedings; this case includes ours, because the covering dimension of a
normal space is at most its large inductive dimension.

The proof here does not use the theorems on covering dimension. By induction on `d` each locally
finite open cover of `X` has an open shrinking with at most `d + 1` members at each point, and for
a cover by invariant sets the shrinking can be made invariant. The points at which exactly the
functions with index in `T` dominate the others form an open set `W T`. For sets `T` of the same
size these are disjoint, so finitely many colours are enough.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.FreeActions

open PearlTopologyProceedings1 CoverOrder

variable {X : Type} [TopologicalSpace X]

/-- The inductive step: neighbourhoods with frontiers of order `n` give order `n + 1`. -/
private theorem ordOn_succ [NormalSpace X] {n : ℕ} {Z : Type} [TopologicalSpace Z] {e : Z → X}
    (he : IsClosedEmbedding e) (H : ∀ C U : Set Z, IsClosed C → IsOpen U → C ⊆ U →
      ∃ V, IsOpen V ∧ C ⊆ V ∧ V ⊆ U ∧ OrdOn n (e '' frontier V)) :
    OrdOn (n + 1) (range e) := by
  classical
  intro ι U hU hUf hZU
  have hZ : NormalSpace Z := he.normalSpace
  have hU' (i : ι) : IsOpen (e ⁻¹' U i) := (hU i).preimage he.continuous
  have hUf' : LocallyFinite fun i ↦ e ⁻¹' U i := hUf.preimage_continuous he.continuous
  obtain ⟨C, hCZ, hC, hCU⟩ := exists_iUnion_eq_closed_subset hU' (fun x ↦ hUf'.point_finite x)
    (iUnion_eq_univ_iff.mpr fun z ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hZU (mem_range_self z))
      exact ⟨i, hi⟩)
  have hW (i : ι) : ∃ W, IsOpen W ∧ C i ⊆ W ∧ closure W ⊆ e ⁻¹' U i ∧
      OrdOn n (e '' frontier W) := by
    obtain ⟨O, hO, hCO, hOU⟩ := normal_exists_closure_subset (hC i) (hU' i) (hCU i)
    obtain ⟨W, hW, hCW, hWO, h⟩ := H _ _ (hC i) hO hCO
    exact ⟨W, hW, hCW, (closure_mono hWO).trans hOU, h⟩
  choose W hWo hCW hWU hWn using hW
  -- the frontiers
  have hR : IsClosed (⋃ i, e '' frontier (W i)) ∧ OrdOn n (⋃ i, e '' frontier (W i)) := by
    have h1 (i : ι) : IsClosed (e '' frontier (W i)) := he.isClosedMap _ isClosed_frontier
    have h2 : LocallyFinite fun i ↦ e '' frontier (W i) :=
      hUf.subset fun i ↦ image_subset_iff.mpr (frontier_subset_closure.trans (hWU i))
    exact ⟨h2.isClosed_iUnion h1, OrdOn.sum h1 h2 hWn⟩
  obtain ⟨V, hV, hVU, hRV, hVn⟩ := hR.2 ι U hU hUf
    ((iUnion_mono fun i ↦ image_subset_iff.mpr (frontier_subset_closure.trans (hWU i))))
  obtain ⟨O, hO, hOV, hRO, hOn⟩ := exists_swelling hR.1 hV (hUf.subset hVU) hRV hVn
  -- the disjoint sets that cover the rest
  obtain ⟨_, _, -⟩ := Cardinal.exists_ord_eq_type_lt ι
  let E (i : ι) : Set Z := W i \ ⋃ j : Iio i, closure (W j)
  have hE (i : ι) : IsOpen (E i) := by
    refine (hWo i).sdiff (LocallyFinite.isClosed_iUnion ?_ fun j ↦ isClosed_closure)
    exact (hUf'.subset hWU).comp_injective Subtype.val_injective
  have hEd {i j : ι} {z : Z} (hi : z ∈ E i) (hj : z ∈ E j) : i = j := by
    rcases lt_trichotomy i j with h | h | h
    · exact (hj.2 (mem_iUnion.mpr ⟨⟨i, h⟩, subset_closure hi.1⟩)).elim
    · exact h
    · exact (hi.2 (mem_iUnion.mpr ⟨⟨j, h⟩, subset_closure hj.1⟩)).elim
  let E' (i : ι) : Set X := U i \ e '' (E i)ᶜ
  have hE' (i : ι) : IsOpen (E' i) := (hU i).sdiff (he.isClosedMap _ (hE i).isClosed_compl)
  have hEE' (i : ι) (z : Z) : e z ∈ E' i ↔ z ∈ E i := by
    constructor
    · intro h
      by_contra h1
      exact h.2 ⟨z, h1, rfl⟩
    · refine fun h ↦ ⟨hWU i (subset_closure h.1), ?_⟩
      rintro ⟨w, hw, hwz⟩
      exact hw (he.injective hwz ▸ h)
  refine ⟨fun i ↦ O i ∪ E' i, fun i ↦ (hO i).union (hE' i),
    fun i ↦ union_subset ((hOV i).trans (hVU i)) sdiff_subset, ?_, ?_⟩
  · rintro _ ⟨z, rfl⟩
    have hne : {i | z ∈ closure (W i)}.Nonempty := by
      obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hCZ z
      exact ⟨i, subset_closure (hCW i hi)⟩
    obtain ⟨i, hi, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := ι)) _ hne
    by_cases hz : z ∈ W i
    · refine mem_iUnion.mpr ⟨i, .inr ((hEE' i z).mpr ⟨hz, fun h ↦ ?_⟩)⟩
      obtain ⟨⟨j, hj⟩, hzj⟩ := mem_iUnion.mp h
      exact hmin j hzj hj
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (hRO (mem_iUnion.mpr
        ⟨i, z, by rw [(hWo i).frontier_eq]; exact ⟨hi, hz⟩, rfl⟩))
      exact mem_iUnion.mpr ⟨j, .inl hj⟩
  · rintro _ ⟨z, rfl⟩
    have h1 : {i | e z ∈ O i ∪ E' i} = {i | e z ∈ O i} ∪ {i | z ∈ E i} :=
      Set.ext fun i ↦ or_congr Iff.rfl (hEE' i z)
    rw [h1]
    refine (encard_union_le _ _).trans ?_
    push_cast
    exact add_le_add (hOn _) (encard_le_one_iff.mpr fun i j hi hj ↦ hEd hi hj)

/-- Closed images of spaces of large inductive dimension at most `d` have order `d + 1`. -/
private theorem ordOn_of_dim [NormalSpace X] : ∀ (d : ℕ) (Z : Type) [TopologicalSpace Z]
    (e : Z → X), IsClosedEmbedding e → LargeInductiveDimLe d Z → OrdOn (d + 1) (range e)
  | 0, Z, _, e, he, hd => ordOn_succ he fun C U hC hU hCU ↦ by
      obtain ⟨V, hV, hCV, hVU, h⟩ := hd C U hC hU hCU
      refine ⟨V, hV, hCV, hVU, ?_⟩
      rw [h, image_empty]
      exact ordOn_empty
  | d + 1, Z, _, e, he, hd => ordOn_succ he fun C U hC hU hCU ↦ by
      obtain ⟨V, hV, hCV, hVU, h⟩ := hd C U hC hU hCU
      refine ⟨V, hV, hCV, hVU, ?_⟩
      have h1 := ordOn_of_dim d (frontier V) (e ∘ Subtype.val)
        (he.comp isClosed_frontier.isClosedEmbedding_subtypeVal) h
      rwa [range_comp, Subtype.range_coe] at h1

/-- A free action of a finite group on a paracompact Hausdorff space in which locally finite open
covers have shrinkings of bounded order admits a finite open cover by migrant sets. -/
private theorem exists_open_cover [ParacompactSpace X] [T2Space X] {G : Type} [Group G] [Finite G]
    (act : G → X ≃ₜ X) (h1 : ∀ x, act 1 x = x)
    (hmul : ∀ g h x, act (g * h) x = act g (act h x)) (hfree : ∀ g ≠ 1, ∀ x, act g x ≠ x) {n : ℕ}
    (hn : OrdOn n (univ : Set X)) :
    ∃ M : Fin (n + 1) → Set X, (∀ i, IsOpen (M i)) ∧ (∀ i, ∀ g ≠ 1, ∀ x ∈ M i, act g x ∉ M i) ∧
      ∀ x, ∃ i g, act g x ∈ M i := by
  classical
  have := Fintype.ofFinite G
  have hinv (g : G) (x : X) : act g⁻¹ (act g x) = x := by rw [← hmul, inv_mul_cancel, h1]
  -- small migrant sets
  have hsmall (x : X) : ∃ O, IsOpen O ∧ x ∈ O ∧ ∀ g ≠ 1, ∀ y ∈ O, act g y ∉ O := by
    have h2 (g : G) : ∃ O, IsOpen O ∧ x ∈ O ∧ (g ≠ 1 → ∀ y ∈ O, act g y ∉ O) := by
      by_cases hg : g = 1
      · exact ⟨univ, isOpen_univ, trivial, fun h ↦ (h hg).elim⟩
      obtain ⟨A, B, hA, hB, hxA, hxB, hAB⟩ := t2_separation (hfree g hg x)
      exact ⟨B ∩ act g ⁻¹' A, hB.inter (hA.preimage (act g).continuous), ⟨hxB, hxA⟩,
        fun _ y hy hy' ↦ disjoint_left.mp hAB hy.2 hy'.1⟩
    choose O hO hxO hOg using h2
    exact ⟨⋂ g, O g, isOpen_iInter_of_finite hO, mem_iInter.mpr hxO, fun g hg y hy hy' ↦
      hOg g hg y (mem_iInter.mp hy g) (mem_iInter.mp hy' g)⟩
  choose O hO hxO hOg using hsmall
  obtain ⟨L, hL, hLX, hLf, hLO⟩ := precise_refinement O hO
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hxO x⟩)
  have hLg (i : X) (g : G) (hg : g ≠ 1) (x : X) (hx : x ∈ L i) : act g x ∉ L i := fun h ↦
    hOg i g hg x (hLO i hx) (hLO i h)
  obtain ⟨K, hKX, hK, hKL⟩ := exists_iUnion_eq_closed_subset hL (fun x ↦ hLf.point_finite x) hLX
  let U (i : X) : Set X := ⋃ g : G, act g ⁻¹' L i
  have hU (i : X) : IsOpen (U i) := isOpen_iUnion fun g ↦ (hL i).preimage (act g).continuous
  have hUf : LocallyFinite U := by
    intro x
    choose t ht hft using fun g ↦ hLf.preimage_continuous (act g).continuous x
    refine ⟨⋂ g, t g, iInter_mem.mpr ht, (finite_iUnion hft).subset ?_⟩
    rintro a ⟨y, hy, hyt⟩
    obtain ⟨g, hg⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨g, y, hg, mem_iInter.mp hyt g⟩
  have hUg (i : X) (g : G) (x : X) : act g x ∈ U i ↔ x ∈ U i := by
    constructor <;> intro h <;> obtain ⟨k, hk⟩ := mem_iUnion.mp h
    · refine mem_iUnion.mpr ⟨k * g, ?_⟩
      rw [mem_preimage, hmul]
      exact hk
    · refine mem_iUnion.mpr ⟨k * g⁻¹, ?_⟩
      rw [mem_preimage, hmul, hinv]
      exact hk
  have hKU : ⋃ i, K i ⊆ ⋃ i, U i := iUnion_mono fun i x hx ↦
    mem_iUnion.mpr ⟨1, by rw [mem_preimage, h1]; exact hKL i hx⟩
  obtain ⟨V, hV, hVU, hVg, hXV, hVn⟩ := exists_invariant_shrinking act h1 hmul hK (hLf.subset hKL)
    (fun i ↦ hn.mono (hK i) (subset_univ _))
    (fun i g hg x hx h ↦ hLg i g hg x (hKL i hx) (hKL i h)) hU hUf hUg hKU
  rw [hKX] at hXV hVn
  have hVf : LocallyFinite V := hUf.subset hVU
  -- invariant functions
  obtain ⟨C, hCX, hC, hCV⟩ := exists_iUnion_eq_closed_subset hV (fun x ↦ hVf.point_finite x)
    (univ_subset_iff.mp hXV)
  choose f hf0 hf1 hfI using fun i ↦ exists_continuous_zero_one_of_isClosed (hV i).isClosed_compl
    (hC i) (disjoint_left.mpr fun x hx hx' ↦ hx (hCV i hx'))
  let φ (i : X) (x : X) : ℝ := ∑ g : G, f i (act g x)
  have hφ (i : X) : Continuous (φ i) :=
    continuous_finsetSum _ fun g _ ↦ (f i).continuous.comp (act g).continuous
  have hφ0 (i x : X) (hx : x ∉ V i) : φ i x = 0 := Finset.sum_eq_zero fun g _ ↦
    hf0 i (fun h ↦ hx ((hVg i g x).mp h))
  have hφg (i : X) (g : G) (x : X) : φ i (act g x) = φ i x :=
    Fintype.sum_equiv (Equiv.mulRight g) _ _ fun k ↦ by rw [Equiv.coe_mulRight, hmul]
  have hφ1 (x : X) : ∃ i, 0 < φ i x := by
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hCX x
    refine ⟨i, Finset.sum_pos' (fun g _ ↦ (hfI i _).1) ⟨1, Finset.mem_univ _, ?_⟩⟩
    rw [h1, hf1 i hi]
    exact one_pos
  -- the points at which the functions with index in `T` dominate
  let W (T : Finset X) : Set X :=
    ⋂ i ∈ T, {x | 0 < φ i x ∧ ∀ j ∈ (T : Set X)ᶜ, φ j x < φ i x}
  have hW (T : Finset X) : IsOpen (W T) :=
    isOpen_biInter_finset fun i _ ↦ isOpen_dominated hVf hφ hφ0 i _
  have hWg (T : Finset X) (g : G) {x : X} (hx : x ∈ W T) : act g x ∈ W T := by
    refine mem_iInter₂.mpr fun i hi ↦ ?_
    have := mem_iInter₂.mp hx i hi
    simpa only [mem_ofPred_eq, hφg] using this
  have hWd {T T' : Finset X} (hTT' : T.card = T'.card) {x : X} (hx : x ∈ W T) (hx' : x ∈ W T') :
      T = T' := by
    by_contra h
    obtain ⟨i, hi, hi'⟩ := Finset.not_subset.mp
      fun h2 ↦ h (Finset.eq_of_subset_of_card_le h2 hTT'.ge)
    obtain ⟨j, hj, hj'⟩ := Finset.not_subset.mp
      fun h2 ↦ h (Finset.eq_of_subset_of_card_le h2 hTT'.le).symm
    exact ((mem_iInter₂.mp hx i hi).2 j hj').asymm ((mem_iInter₂.mp hx' j hj).2 i hi')
  let M (k : Fin (n + 1)) : Set X :=
    ⋃ T : {T : Finset X // T.Nonempty ∧ T.card = k.val}, W T.val ∩ L T.property.1.choose
  refine ⟨M, fun k ↦ isOpen_iUnion fun T ↦ (hW _).inter (hL _), fun k g hg x hx hx' ↦ ?_,
    fun x ↦ ?_⟩
  · obtain ⟨⟨T, hT, hTk⟩, hxT, hxL⟩ := mem_iUnion.mp hx
    obtain ⟨⟨T', hT', hTk'⟩, hxT', hxL'⟩ := mem_iUnion.mp hx'
    obtain rfl := hWd (hTk.trans hTk'.symm) (hWg T g hxT) hxT'
    exact hLg _ g hg x hxL hxL'
  · have hfin : {i | 0 < φ i x}.Finite := (hVf.point_finite x).subset fun i hi ↦ by
      by_contra h
      exact (show 0 < φ i x from hi).ne' (hφ0 i x h)
    have hTn : hfin.toFinset.card ≤ n := by
      have h3 : (hfin.toFinset : Set X) ⊆ {i | x ∈ V i} := fun i hi ↦ by
        by_contra h
        exact (hfin.mem_toFinset.mp hi).ne' (hφ0 i x h)
      have h2 := (encard_le_encard h3).trans (hVn x trivial)
      rw [encard_coe_eq_coe_finsetCard] at h2
      exact_mod_cast h2
    have hTne : hfin.toFinset.Nonempty := by
      obtain ⟨i, hi⟩ := hφ1 x
      exact ⟨i, hfin.mem_toFinset.mpr hi⟩
    let T : {T : Finset X // T.Nonempty ∧ T.card = hfin.toFinset.card} :=
      ⟨hfin.toFinset, hTne, rfl⟩
    have hxW : x ∈ W hfin.toFinset := by
      refine mem_iInter₂.mpr fun i hi ↦ ⟨hfin.mem_toFinset.mp hi, fun j hj ↦ ?_⟩
      exact (not_lt.mp fun h ↦ hj (Finset.mem_coe.mpr (hfin.mem_toFinset.mpr h))).trans_lt
        (hfin.mem_toFinset.mp hi)
    have hc : 0 < φ hTne.choose x := hfin.mem_toFinset.mp hTne.choose_spec
    have hxU : x ∈ U hTne.choose := hVU _ (by
      by_contra h
      exact hc.ne' (hφ0 _ x h))
    obtain ⟨g, hg⟩ := mem_iUnion.mp hxU
    exact ⟨⟨_, Nat.lt_succ_of_le hTn⟩, g, mem_iUnion.mpr ⟨T, hWg _ g hxW, hg⟩⟩

/-- **TBE-OP-4645.** A paracompact Hausdorff space of finite large inductive dimension with a free
action of a finite group has a finite closed cover by sets that are disjoint from all their
translates. -/
public theorem op4645 : PearlJ06ParacompactFiniteIndFreeActionMigrant := by
  intro X G _ _ _ act d _ _ hd h1 hmul hfree
  have hinv (g : G) (x : X) : act g⁻¹ (act g x) = x := by rw [← hmul, inv_mul_cancel, h1]
  have hn := ordOn_of_dim d X id IsClosedEmbedding.id hd
  rw [range_id] at hn
  obtain ⟨M, hM, hMg, hMX⟩ := exists_open_cover act h1 hmul hfree hn
  let ι := Fin (d + 1 + 1) × G
  let N (p : ι) : Set X := act p.2 ⁻¹' M p.1
  obtain ⟨F, hFX, hF, hFN⟩ := exists_iUnion_eq_closed_subset (u := N)
    (fun p ↦ (hM p.1).preimage (act p.2).continuous) (fun x ↦ toFinite _)
    (iUnion_eq_univ_iff.mpr fun x ↦ by
      obtain ⟨i, g, h⟩ := hMX x
      exact ⟨(i, g), h⟩)
  obtain ⟨m, ⟨e⟩⟩ := Finite.exists_equiv_fin ι
  refine ⟨m, fun i ↦ F (e.symm i), fun i ↦ ⟨hF _, fun g hg ↦ disjoint_left.mpr ?_⟩, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩ hx'
    set p := e.symm i
    have h2 := hFN _ hx
    have h3 : act (p.2 * g) x ∈ M p.1 := by
      rw [hmul]
      exact hFN _ hx'
    refine hMg p.1 (p.2 * g * p.2⁻¹) (fun h ↦ hg ?_) _ h2 ?_
    · rwa [mul_inv_eq_one, mul_eq_left] at h
    · rwa [hmul, hinv]
  · rw [← hFX]
    exact e.symm.surjective.iUnion_comp F

end TopologyByExample.OpenProblems.Resolved.FreeActions
