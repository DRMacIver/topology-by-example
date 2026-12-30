/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216
public import Mathlib.Data.Nat.Prime.Nth
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.UniformSpace.Closeds
public import Mathlib.Topology.UniformSpace.OfCompactT2

/-!
# There is no couniversal normal functor on compacta (TBE-OP-3043)

We refute `Opit2Ch57To70.LvivCouniversalNormalFunctorOnComp`: no normal endofunctor of compact
Hausdorff spaces admits natural surjections onto all normal endofunctors.

For a set `S` of primes let `G_S X` be the closure, in the Vietoris space of nonempty compact
subsets of `X × X`, of the edge sets of directed cycles in `X` whose length belongs to `S`. Each
`G_S` is a normal functor. The key point is that a member of `G_S X` contained in `A × A`, with `A`
closed, is already a limit of cycles with all vertices in `A`: each vertex of an approximating
cycle may be moved to a nearby point of `A`.

A natural surjection `F → G_S` has a component at the three-point space which is a continuous map
from a compact metrizable space to a finite discrete space, and there are only countably many such
maps. There are uncountably many sets `S`, so two of them give the same component. Three colours
detect a binary relation on a finite set, so by naturality `G_S` and `G_T` then agree on all finite
sets. But the directed `p`-cycle on `ZMod p` belongs to `G_S` exactly when `p ∈ S`.

The lemmas on weights and on inverse limits adapt private lemmas from the resolution of
TBE-OP-0587 in this library.

The weight and inverse limit arguments adapt code for TBE-OP-0587 written by Codex
under the direction of Deklan Webster.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit2Ch57To70
open TopologyByExample.OpenProblems.Solutions.TbeOp3216
open scoped Cardinal Uniformity

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3043

/-- The cycle lengths coded by a set of naturals. -/
@[expose] def Len (s : Set ℕ) (p : ℕ) : Prop := p = 2 ∨ ∃ n ∈ s, p = Nat.nth Nat.Prime (n + 1)

theorem Len.prime {s : Set ℕ} {p : ℕ} (h : Len s p) : p.Prime := by
  rcases h with rfl | ⟨n, -, rfl⟩
  · exact Nat.prime_two
  · exact Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime _

theorem len_two (s : Set ℕ) : Len s 2 := Or.inl rfl

/-- The edge set of the closed walk `a`. -/
@[expose] def cyc {X : Type} (a : ℕ → X) : Set (X × X) := range fun j ↦ (a j, a (j + 1))

theorem finite_cyc {X : Type} {a : ℕ → X} {p : ℕ} (hp : p ≠ 0) (ha : Periodic a p) :
    (cyc a).Finite := by
  apply ((finite_Iio p).image fun j ↦ (a j, a (j + 1))).subset
  rintro _ ⟨j, rfl⟩
  refine ⟨j % p, Nat.mod_lt _ (Nat.pos_of_ne_zero hp), Prod.ext (ha.map_mod_nat j) ?_⟩
  change a (j % p + 1) = a (j + 1)
  rw [← ha.map_mod_nat (j % p + 1), Nat.mod_add_mod, ha.map_mod_nat]

/-- Edge sets of cycles of an admissible length with all vertices in `A`. -/
@[expose] def GenIn (s : Set ℕ) {X : Type} [TopologicalSpace X] (A : Set X) :
    Set (NonemptyCompacts (X × X)) :=
  {K | ∃ p, Len s p ∧ ∃ a : ℕ → X, Periodic a p ∧ (∀ j, a j ∈ A) ∧ (K : Set (X × X)) = cyc a}

/-- The value of the functor: limits of admissible cycles. -/
abbrev Obj (s : Set ℕ) (X : Type) [TopologicalSpace X] :=
  ↥(closure (GenIn s (univ : Set X)))

/-- The edge set of a periodic sequence, as a compact set. -/
@[expose] def edges {X : Type} [TopologicalSpace X] {a : ℕ → X} {p : ℕ} (hp : p ≠ 0)
    (ha : Periodic a p) : NonemptyCompacts (X × X) where
  carrier := cyc a
  isCompact' := (finite_cyc hp ha).isCompact
  nonempty' := range_nonempty _

theorem edges_mem {s : Set ℕ} {X : Type} [TopologicalSpace X] {A : Set X} {a : ℕ → X}
    {p : ℕ} (hp : Len s p) (ha : Periodic a p) (hA : ∀ j, a j ∈ A) :
    edges hp.prime.ne_zero ha ∈ GenIn s A := ⟨p, hp, a, ha, hA, rfl⟩

/-- The loop at a point. -/
@[expose] def loop (s : Set ℕ) {X : Type} [TopologicalSpace X] (x : X) : Obj s X :=
  ⟨{(x, x)}, subset_closure ⟨2, len_two s, fun _ ↦ x, fun _ ↦ rfl, fun _ ↦ mem_univ _, by
    simp only [NonemptyCompacts.coe_singleton, cyc, range_const]⟩⟩

/-- Direct image. On discontinuous maps we return a loop. -/
@[expose] noncomputable def act (s : Set ℕ) {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (z : Obj s X) : Obj s Y := by
  classical
  exact if hf : Continuous f then
    ⟨NonemptyCompacts.map (Prod.map f f) (hf.prodMap hf) z.val, by
      refine map_mem_closure (hf.prodMap hf).nonemptyCompacts_map z.property ?_
      rintro K ⟨p, hp, a, ha, -, hK⟩
      refine ⟨p, hp, f ∘ a, ha.comp f, fun _ ↦ mem_univ _, ?_⟩
      rw [NonemptyCompacts.coe_map, hK]
      exact (range_comp _ _).symm⟩
  else loop s (f z.val.nonempty.some.1)

section Basic

variable {s : Set ℕ} {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {f : X → Y}

private theorem act_val (hf : Continuous f) (z : Obj s X) :
    ((act s f z).val : Set (Y × Y)) = Prod.map f f '' (z.val : Set (X × X)) := by
  simp only [act, hf, ↓reduceDIte, NonemptyCompacts.coe_map]

private theorem ext_coe {z w : Obj s X} (h : (z.val : Set (X × X)) = w.val) : z = w :=
  Subtype.ext (NonemptyCompacts.ext h)

private theorem continuous_act (hf : Continuous f) : Continuous (act s f) := by
  apply IsEmbedding.subtypeVal.continuous_iff.mpr
  have h : (Subtype.val ∘ act s f) =
      NonemptyCompacts.map (Prod.map f f) (hf.prodMap hf) ∘ Subtype.val := by
    funext z
    exact NonemptyCompacts.ext (by
      rw [comp_apply, comp_apply, act_val hf, NonemptyCompacts.coe_map])
  rw [h]
  exact (hf.prodMap hf).nonemptyCompacts_map.comp continuous_subtypeVal

private theorem act_comp {g : Y → Z} (hf : Continuous f) (hg : Continuous g) :
    act s (g ∘ f) = act s g ∘ act s f := by
  funext z
  apply ext_coe
  rw [comp_apply, act_val (hg.comp hf), act_val hg, act_val hf, image_image]
  rfl

private theorem compact_obj [CompactSpace X] : CompactSpace (Obj s X) :=
  isClosed_closure.isClosedEmbedding_subtypeVal.compactSpace

/-- A member lying over a closed set is a limit of cycles in that set. -/
private theorem mem_closure_genIn [CompactSpace X] [T2Space X] {A : Set X}
    (R : NonemptyCompacts (X × X)) (hR : R ∈ closure (GenIn s (univ : Set X)))
    (hRA : (R : Set (X × X)) ⊆ A ×ˢ A) : R ∈ closure (GenIn s A) := by
  classical
  let : UniformSpace X := uniformSpaceOfCompactR1
  have hb := nhds_basis_uniformity' (x := R)
    ((𝓤 X).basis_sets.uniformity_prod (𝓤 X).basis_sets).uniformity_nonemptyCompacts
  rw [mem_closure_iff_nhds_basis hb]
  rintro ⟨V, W⟩ ⟨hV, hW⟩
  obtain ⟨T, hT, hsymm, hcomp⟩ := comp_symm_of_uniformity (inter_mem hV hW)
  obtain ⟨K, ⟨p, hp, a, ha, -, hK⟩, h⟩ :=
    (mem_closure_iff_nhds_basis hb).mp hR (T, T) ⟨hT, hT⟩
  change ((R : Set (X × X)), (K : Set (X × X))) ∈ hausdorffEntourage (entourageProd T T) at h
  rw [mem_hausdorffEntourage, hK] at h
  let g (x : X) : X := if h : ∃ y ∈ A, (y, x) ∈ T then h.choose else x
  have hg (j : ℕ) : g (a j) ∈ A ∧ (g (a j), a j) ∈ T := by
    obtain ⟨r, hr, hrT⟩ := h.2 (mem_range_self j)
    have he : ∃ y ∈ A, (y, a j) ∈ T := ⟨r.1, (hRA hr).1, hrT.1⟩
    have hge : g (a j) = he.choose := dite_eq_left he
    rw [hge]
    exact he.choose_spec
  have hmove {x : X} {j : ℕ} (hx : (x, a j) ∈ T) : (x, g (a j)) ∈ V ∩ W :=
    hcomp ⟨a j, hx, hsymm (hg j).2⟩
  refine ⟨edges hp.prime.ne_zero (ha.comp g), edges_mem hp _ (fun j ↦ (hg j).1), ?_⟩
  change ((R : Set (X × X)), cyc (g ∘ a)) ∈ hausdorffEntourage (entourageProd V W)
  rw [mem_hausdorffEntourage]
  constructor
  · intro r hr
    obtain ⟨k, ⟨j, rfl⟩, hk⟩ := h.1 hr
    exact ⟨_, mem_range_self j, (hmove hk.1).1, (hmove hk.2).2⟩
  · rintro _ ⟨j, rfl⟩
    obtain ⟨r, hr, hk⟩ := h.2 (mem_range_self j)
    exact ⟨r, hr, (hmove hk.1).1, (hmove hk.2).2⟩

private theorem mem_range_inclusion [CompactSpace X] [T2Space X] {A : Set X} (hA : IsClosed A)
    (z : Obj s X) :
    z ∈ range (act s (Subtype.val : A → X)) ↔ (z.val : Set (X × X)) ⊆ A ×ˢ A := by
  have := hA.isClosedEmbedding_subtypeVal.compactSpace
  have hv : Continuous (Subtype.val : A → X) := continuous_subtypeVal
  constructor
  · rintro ⟨w, rfl⟩
    rw [act_val hv]
    rintro _ ⟨q, -, rfl⟩
    exact ⟨q.1.property, q.2.property⟩
  · intro h
    have := compact_obj (s := s) (X := A)
    have hc : IsClosed (NonemptyCompacts.map (Prod.map Subtype.val Subtype.val)
        (hv.prodMap hv) '' closure (GenIn s (univ : Set A))) :=
      (isClosed_closure.isCompact.image (hv.prodMap hv).nonemptyCompacts_map).isClosed
    have hsub : GenIn s A ⊆ NonemptyCompacts.map (Prod.map Subtype.val Subtype.val)
        (hv.prodMap hv) '' closure (GenIn s (univ : Set A)) := by
      rintro K ⟨p, hp, a, ha, haA, hK⟩
      let b (j : ℕ) : A := ⟨a j, haA j⟩
      have hb : Periodic b p := fun j ↦ Subtype.ext (ha j)
      refine ⟨_, subset_closure (edges_mem hp hb fun _ ↦ mem_univ _), ?_⟩
      apply NonemptyCompacts.ext
      rw [NonemptyCompacts.coe_map, hK]
      exact (range_comp _ _).symm
    obtain ⟨K, hK, he⟩ := closure_minimal hsub hc (mem_closure_genIn z.val z.property h)
    refine ⟨⟨K, hK⟩, ext_coe ?_⟩
    rw [act_val hv, ← he, NonemptyCompacts.coe_map]

end Basic

section Weight

private theorem infinite_weight (X : Type) [TopologicalSpace X] [T1Space X] [Infinite X] :
    ℵ₀ ≤ topWeight X := by
  obtain ⟨B, hB, he⟩ := exists_isTopologicalBasis_mk_eq_topWeight X
  let f : X → Set B := fun x ↦ {U | x ∈ U.val}
  have hf : Injective f := by
    intro x y h
    by_contra hne
    obtain ⟨U, hU, hx, hu⟩ := hB.exists_subset_of_mem_open
      (mem_compl_singleton_iff.mpr hne) isClosed_singleton.isOpen_compl
    have hm : (⟨U, hU⟩ : B) ∈ f x := hx
    rw [h] at hm
    exact (hu hm) rfl
  rw [← he]
  by_contra! hlt
  have : Finite B := Cardinal.lt_aleph0_iff_finite.mp hlt
  exact (Cardinal.aleph0_le_mk X).not_gt
    (Cardinal.lt_aleph0_iff_finite.mpr (Finite.of_injective f hf))

private theorem weight_le_of_embedding {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) : topWeight X ≤ topWeight Y := by
  obtain ⟨B, hB, he⟩ := exists_isTopologicalBasis_mk_eq_topWeight Y
  exact (topWeight_le_of_isTopologicalBasis (hf.isInducing.isTopologicalBasis hB)).trans
    (Cardinal.mk_image_le.trans_eq he)

private theorem weight_hyper (X : Type) [TopologicalSpace X] [T1Space X] [Infinite X] :
    topWeight (NonemptyCompacts (X × X)) ≤ topWeight X := by
  classical
  have hκ := infinite_weight X
  obtain ⟨B, hB, he⟩ := exists_isTopologicalBasis_mk_eq_topWeight X
  have hC := hB.prod hB
  set C := image2 (· ×ˢ ·) B B
  have hCk : #C ≤ topWeight X := by
    refine Cardinal.mk_image2_le.trans ?_
    rw [he]
    exact (Cardinal.mul_eq_self hκ).le
  let g (t : Finset C) : Set (NonemptyCompacts (X × X)) :=
    {K | ↑K ⊆ ⋃₀ (Subtype.val '' (t : Set C)) ∧
      ∀ U ∈ Subtype.val '' (t : Set C), (↑K ∩ U).Nonempty}
  refine (topWeight_le_of_isTopologicalBasis hC.nonemptyCompacts).trans
    ((Cardinal.mk_le_mk_of_subset (t := range g) ?_).trans
      (Cardinal.mk_range_le.trans ?_))
  · rintro _ ⟨u, ⟨hu, -, huC⟩, rfl⟩
    have hf : (Subtype.val ⁻¹' u : Set C).Finite := hu.preimage Subtype.val_injective.injOn
    have hi : Subtype.val '' (hf.toFinset : Set C) = u := by
      rw [hf.coe_toFinset, image_preimage_eq_of_subset]
      rwa [Subtype.range_coe]
    exact ⟨hf.toFinset, by simp only [g, hi]⟩
  · refine (Cardinal.mk_le_of_injective (f := fun t : Finset C ↦ t.toList) ?_).trans
      ((Cardinal.mk_list_le_max C).trans (max_le hκ hCk))
    intro t u h
    simpa only [Finset.toList_toFinset] using congrArg List.toFinset h

private theorem weight_obj (s : Set ℕ) (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [Infinite X] : topWeight (Obj s X) = topWeight X := by
  apply le_antisymm
  · exact (weight_le_of_embedding IsEmbedding.subtypeVal).trans (weight_hyper X)
  · have hf : Continuous (loop s : X → Obj s X) :=
      Continuous.subtype_mk (NonemptyCompacts.continuous_singleton.comp
        (continuous_id.prodMk continuous_id)) _
    have hi : Injective (loop s : X → Obj s X) := fun x y h ↦ by
      have h' : ({(x, x)} : NonemptyCompacts (X × X)) = {(y, y)} := congrArg Subtype.val h
      exact congrArg Prod.fst (NonemptyCompacts.singleton_injective h')
    have := compact_obj (s := s) (X := X)
    exact weight_le_of_embedding (hf.isClosedEmbedding hi).isEmbedding

end Weight

section Limits

variable {I : Type} [Preorder I] {X : I → Type} (p : ∀ i j : I, i ≤ j → X j → X i)

/-- Coherent points of an inverse system. -/
private abbrev Thread := {x : ∀ i, X i // ∀ i j h, p i j h (x j) = x i}

variable [∀ i, TopologicalSpace (X i)] [∀ i, T2Space (X i)] {p}
  (hI : ∀ i j : I, ∃ k, i ≤ k ∧ j ≤ k)
  (hp : ∀ i j h, Continuous (p i j h))
  (hc : ∀ i j k hij hjk, p i j hij ∘ p j k hjk = p i k (hij.trans hjk))

omit [∀ i, T2Space (X i)] in
private theorem continuous_proj (i : I) : Continuous fun x : Thread p ↦ x.val i :=
  (continuous_apply i).comp continuous_subtypeVal

include hp in
private theorem compact_thread [∀ i, CompactSpace (X i)] : CompactSpace (Thread p) := by
  suffices h : IsClosed {x : ∀ i, X i | ∀ i j h, p i j h (x j) = x i} from
    h.isClosedEmbedding_subtypeVal.compactSpace
  simp only [Set.ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun h ↦
    isClosed_eq ((hp i j h).comp (continuous_apply j)) (continuous_apply i)

include hI hp hc in
/-- Points of a compatible family of compacta extend to coherent points. -/
private theorem lift_point [∀ i, CompactSpace (X i)] (A : ∀ i, Set (X i))
    (hcl : ∀ i, IsClosed (A i)) (hA : ∀ i j h, p i j h '' A j = A i)
    (j : I) (a : X j) (ha : a ∈ A j) :
    ∃ x : Thread p, (∀ i, x.val i ∈ A i) ∧ x.val j = a := by
  classical
  have : Nonempty I := ⟨j⟩
  have hne (i : I) : (A i).Nonempty := by
    obtain ⟨k, hik, hjk⟩ := hI i j
    rw [← hA j k hjk] at ha
    obtain ⟨b, hb, -⟩ := ha
    rw [← hA i k hik]
    exact ⟨_, mem_image_of_mem _ hb⟩
  let S (k : I) : Set (∀ i, X i) := {x | x j = a ∧
      ∀ l, l ≤ k → x l ∈ A l ∧ ∀ i (hil : i ≤ l), p i l hil (x l) = x i}
  have hs : ∀ k, IsClosed (S k) := by
    intro k
    simp only [S, Set.ofPred_and, Set.ofPred_forall]
    apply IsClosed.inter (isClosed_eq (continuous_apply j) continuous_const)
    refine isClosed_iInter fun l ↦ isClosed_iInter fun _ ↦ ?_
    apply IsClosed.inter ((hcl l).preimage (continuous_apply l))
    exact isClosed_iInter fun i ↦ isClosed_iInter fun h ↦
      isClosed_eq ((hp i l h).comp (continuous_apply l)) (continuous_apply i)
  have hanti : Antitone S := fun _ _ h _ hx ↦
    ⟨hx.1, fun l hl ↦ hx.2 l (hl.trans h)⟩
  have hd : Directed (· ⊇ ·) S := by
    intro k l
    obtain ⟨m, hkm, hlm⟩ := hI k l
    exact ⟨m, hanti hkm, hanti hlm⟩
  have hn : ∀ k, (S k).Nonempty := by
    intro k
    obtain ⟨m, hjm, hkm⟩ := hI j k
    have hal : a ∈ p j m hjm '' A m := by rw [hA]; exact ha
    obtain ⟨b, hb, hba⟩ := hal
    let x (i : I) : X i := if h : i ≤ m then p i m h b else (hne i).choose
    refine ⟨x, ?_, fun l hl ↦ ?_⟩
    · exact (dite_eq_left hjm).trans hba
    have hlm := hl.trans hkm
    have hxl : x l = p l m hlm b := dite_eq_left hlm
    constructor
    · rw [hxl, ← hA l m hlm]
      exact mem_image_of_mem _ hb
    · intro i hil
      have hxi : x i = p i m (hil.trans hlm) b := dite_eq_left _
      rw [hxi, hxl]
      exact congrFun (hc i l m hil hlm) b
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    S hd hn (fun k ↦ (hs k).isCompact) hs
  have h := mem_iInter.mp hx
  exact ⟨⟨x, fun i l hil ↦ ((h l).2 l le_rfl).2 i hil⟩,
    fun i ↦ ((h i).2 i le_rfl).1, (h j).1⟩

include hI in
/-- A compact set of pairs of coherent points is determined by its projections. -/
private theorem mem_of_projections (K : NonemptyCompacts (Thread p × Thread p))
    (x : Thread p × Thread p)
    (hx : ∀ i, (x.1.val i, x.2.val i) ∈
      (fun y : Thread p × Thread p ↦ (y.1.val i, y.2.val i)) '' (K : Set _)) : x ∈ K := by
  cases isEmpty_or_nonempty I with
  | inl h =>
    obtain ⟨y, hy⟩ := K.nonempty
    have hxy : x = y := Prod.ext (Subtype.ext (funext fun i ↦ isEmptyElim i))
      (Subtype.ext (funext fun i ↦ isEmptyElim i))
    exact hxy.symm ▸ hy
  | inr h =>
    let S (i : I) := (K : Set (Thread p × Thread p)) ∩
      {y | (y.1.val i, y.2.val i) = (x.1.val i, x.2.val i)}
    have hcont (i : I) : Continuous fun y : Thread p × Thread p ↦ (y.1.val i, y.2.val i) :=
      ((continuous_proj i).comp continuous_fst).prodMk ((continuous_proj i).comp continuous_snd)
    have hs (i : I) : IsCompact (S i) :=
      K.isCompact.inter_right (isClosed_eq (hcont i) continuous_const)
    have hn (i : I) : (S i).Nonempty := by
      obtain ⟨y, hy, he⟩ := hx i
      exact ⟨y, hy, he⟩
    have hanti : Antitone S := by
      intro i j hij y hy
      have he : (y.1.val j, y.2.val j) = (x.1.val j, x.2.val j) := hy.2
      have h1 : y.1.val j = x.1.val j := congrArg Prod.fst he
      have h2 : y.2.val j = x.2.val j := congrArg Prod.snd he
      refine ⟨hy.1, Prod.ext ?_ ?_⟩
      · exact (y.1.property i j hij).symm.trans
          ((congrArg (p i j hij) h1).trans (x.1.property i j hij))
      · exact (y.2.property i j hij).symm.trans
          ((congrArg (p i j hij) h2).trans (x.2.property i j hij))
    have hd : Directed (· ⊇ ·) S := by
      intro i j
      obtain ⟨k, hi, hj⟩ := hI i j
      exact ⟨k, hanti hi, hanti hj⟩
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      S hd hn hs (fun i ↦ (hs i).isClosed)
    have hall := mem_iInter.mp hy
    have he : y = x := Prod.ext
      (Subtype.ext (funext fun i ↦ congrArg Prod.fst (hall i).2))
      (Subtype.ext (funext fun i ↦ congrArg Prod.snd (hall i).2))
    exact he ▸ (hall h.some).1

include hI hp hc in
private theorem preserves_limits (s : Set ℕ) [∀ i, CompactSpace (X i)] :
    IsEmbedding (fun (z : Obj s (Thread p)) i ↦ act s (fun x : Thread p ↦ x.val i) z) ∧
    range (fun (z : Obj s (Thread p)) i ↦ act s (fun x : Thread p ↦ x.val i) z) =
      {y : ∀ i, Obj s (X i) | ∀ i j h, act s (p i j h) (y j) = y i} := by
  have : CompactSpace (Thread p) := compact_thread hp
  have := compact_obj (s := s) (X := Thread p)
  have (i : I) := compact_obj (s := s) (X := X i)
  let π (i : I) : Thread p → X i := fun x ↦ x.val i
  have hπ (i : I) : Continuous (π i) := continuous_proj i
  have hππ (i : I) : Continuous (Prod.map (π i) (π i)) := (hπ i).prodMap (hπ i)
  have hpi (i j : I) (h : i ≤ j) : p i j h ∘ π j = π i := funext fun x ↦ x.property i j h
  have hcont : Continuous (fun (z : Obj s (Thread p)) i ↦ act s (π i) z) :=
    continuous_pi fun i ↦ continuous_act (hπ i)
  have hinj : Injective (fun (z : Obj s (Thread p)) i ↦ act s (π i) z) := by
    intro z w h
    have key (z w : Obj s (Thread p))
        (h : ∀ i, act s (π i) z = act s (π i) w) :
        (z.val : Set (Thread p × Thread p)) ⊆ w.val := by
      intro x hx
      apply mem_of_projections hI w.val x
      intro i
      have he := congrArg (fun v : Obj s (X i) ↦ (v.val : Set (X i × X i))) (h i)
      simp only [act_val (hπ i)] at he
      change (x.1.val i, x.2.val i) ∈ Prod.map (π i) (π i) '' (w.val : Set _)
      rw [← he]
      exact ⟨x, hx, rfl⟩
    exact ext_coe (Subset.antisymm (key z w (congrFun h)) (key w z fun i ↦ (congrFun h i).symm))
  refine ⟨(hcont.isClosedEmbedding hinj).isEmbedding, Subset.antisymm ?_ fun y hy ↦ ?_⟩
  · rintro _ ⟨z, rfl⟩ i j h
    change (act s (p i j h) ∘ act s (π j)) z = act s (π i) z
    rw [← act_comp (hπ j) (hp i j h), hpi]
  cases isEmpty_or_nonempty I with
  | inl h =>
    let x : Thread p := ⟨fun i ↦ isEmptyElim i, fun i ↦ isEmptyElim i⟩
    exact ⟨loop s x, funext fun i ↦ isEmptyElim i⟩
  | inr h =>
    have hA (i j : I) (h : i ≤ j) :
        Prod.map (p i j h) (p i j h) '' ((y j).val : Set (X j × X j)) = (y i).val := by
      have he := congrArg (fun v : Obj s (X i) ↦ (v.val : Set (X i × X i))) (hy i j h)
      simpa only [act_val (hp i j h)] using he
    -- the coherent pairs
    let C : Set (Thread p × Thread p) := {x | ∀ i, (x.1.val i, x.2.val i) ∈ (y i).val}
    have hCc : IsClosed C := by
      simp only [C, Set.ofPred_forall]
      exact isClosed_iInter fun i ↦ (y i).val.isCompact.isClosed.preimage
        (((hπ i).comp continuous_fst).prodMk ((hπ i).comp continuous_snd))
    have hlift (j : I) (a : X j × X j) (ha : a ∈ (y j).val) :
        ∃ x ∈ C, (x.1.val j, x.2.val j) = a := by
      let q (i j : I) (h : i ≤ j) : X j × X j → X i × X i := Prod.map (p i j h) (p i j h)
      obtain ⟨x, hx, hxj⟩ := lift_point (X := fun i ↦ X i × X i) (p := q) hI
        (fun i j h ↦ (hp i j h).prodMap (hp i j h))
        (fun i j k hij hjk ↦ funext fun v ↦ Prod.ext (congrFun (hc i j k hij hjk) v.1)
          (congrFun (hc i j k hij hjk) v.2))
        (fun i ↦ (y i).val) (fun i ↦ (y i).val.isCompact.isClosed) hA j a ha
      let x₁ : Thread p := ⟨fun i ↦ (x.val i).1, fun i j h ↦ congrArg Prod.fst (x.property i j h)⟩
      let x₂ : Thread p := ⟨fun i ↦ (x.val i).2, fun i j h ↦ congrArg Prod.snd (x.property i j h)⟩
      exact ⟨(x₁, x₂), hx, hxj⟩
    have hproj (i : I) : Prod.map (π i) (π i) '' C = (y i).val := by
      refine Subset.antisymm ?_ fun a ha ↦ ?_
      · rintro _ ⟨x, hx, rfl⟩
        exact hx i
      · obtain ⟨x, hx, he⟩ := hlift i a ha
        exact ⟨x, hx, he⟩
    let R : NonemptyCompacts (Thread p × Thread p) :=
      { carrier := C
        isCompact' := hCc.isCompact
        nonempty' := by
          obtain ⟨a, ha⟩ := (y h.some).val.nonempty
          obtain ⟨x, hx, -⟩ := hlift h.some a ha
          exact ⟨x, hx⟩ }
    have hR : R ∈ closure (GenIn s (univ : Set (Thread p))) := by
      let Ψ (K : NonemptyCompacts (Thread p × Thread p)) (i : I) : NonemptyCompacts (X i × X i) :=
        NonemptyCompacts.map (Prod.map (π i) (π i)) (hππ i) K
      have hΨ : Continuous Ψ := continuous_pi fun i ↦ (hππ i).nonemptyCompacts_map
      have hΨi : Injective Ψ := by
        intro K K' h
        have key (K K' : NonemptyCompacts (Thread p × Thread p)) (h : Ψ K = Ψ K') :
            (K : Set (Thread p × Thread p)) ⊆ K' := by
          intro x hx
          apply mem_of_projections hI K' x
          intro i
          have he := congrArg (fun v : NonemptyCompacts (X i × X i) ↦ (v : Set (X i × X i)))
            (congrFun h i)
          simp only [Ψ, NonemptyCompacts.coe_map] at he
          change (x.1.val i, x.2.val i) ∈ Prod.map (π i) (π i) '' (K' : Set _)
          rw [← he]
          exact ⟨x, hx, rfl⟩
        exact NonemptyCompacts.ext (Subset.antisymm (key K K' h) (key K' K h.symm))
      have hind := (hΨ.isClosedEmbedding hΨi).isEmbedding.isInducing
      rw [mem_closure_iff]
      intro O hO hRO
      obtain ⟨V, hV, rfl⟩ := hind.isOpen_iff.mp hO
      obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hV _ hRO
      have : IsDirectedOrder I := ⟨hI⟩
      obtain ⟨k, hk⟩ := F.exists_le
      let res (i : I) (h : i ≤ k) := NonemptyCompacts.map (Prod.map (p i k h) (p i k h))
        ((hp i k h).prodMap (hp i k h))
      have hres (i : I) (h : i ≤ k) (K : NonemptyCompacts (Thread p × Thread p)) :
          res i h (Ψ K k) = Ψ K i := by
        apply NonemptyCompacts.ext
        simp only [res, Ψ, NonemptyCompacts.coe_map, image_image]
        refine image_congr fun x _ ↦ Prod.ext ?_ ?_
        · exact x.1.property i k h
        · exact x.2.property i k h
      let W : Set (NonemptyCompacts (X k × X k)) := ⋂ i ∈ F, {L | ∀ h : i ≤ k, res i h L ∈ u i}
      have hW : IsOpen W := by
        refine isOpen_biInter_finset fun i hi ↦ ?_
        have he : {L | ∀ h : i ≤ k, res i h L ∈ u i} = res i (hk i hi) ⁻¹' u i := by
          ext L
          exact ⟨fun h ↦ h (hk i hi), fun h _ ↦ h⟩
        rw [he]
        exact (hu i hi).1.preimage ((hp i k _).prodMap (hp i k _)).nonemptyCompacts_map
      have hRk : Ψ R k = (y k).val := by
        apply NonemptyCompacts.ext
        simp only [Ψ, NonemptyCompacts.coe_map]
        exact hproj k
      have hkW : (y k).val ∈ W := by
        refine mem_iInter₂.mpr fun i hi h ↦ ?_
        rw [← hRk, hres]
        exact (hu i hi).2
      let B : Set (X k) := range (π k)
      have hyB : ((y k).val : Set (X k × X k)) ⊆ B ×ˢ B := by
        rw [← hproj k]
        rintro _ ⟨x, -, rfl⟩
        exact ⟨mem_range_self _, mem_range_self _⟩
      obtain ⟨K, hKW, q, hq, b, hb, hbB, hK⟩ := mem_closure_iff.mp
        (mem_closure_genIn (y k).val (y k).property hyB) W hW hkW
      have : Nonempty (Thread p) := by
        obtain ⟨x, -⟩ := R.nonempty
        exact ⟨x.1⟩
      let c : ℕ → Thread p := invFun (π k) ∘ b
      have hc' (j : ℕ) : π k (c j) = b j := invFun_eq (hbB j)
      have hcp : Periodic c q := hb.comp _
      let M := edges hq.prime.ne_zero hcp
      have hMk : Ψ M k = K := by
        apply NonemptyCompacts.ext
        simp only [Ψ, NonemptyCompacts.coe_map, hK]
        change Prod.map (π k) (π k) '' cyc c = cyc b
        rw [cyc, ← range_comp]
        exact congrArg range (funext fun j ↦ Prod.ext (hc' j) (hc' (j + 1)))
      refine ⟨M, hsub fun i hi ↦ ?_, edges_mem hq hcp fun _ ↦ mem_univ _⟩
      rw [← hres i (hk i hi), hMk]
      exact mem_iInter₂.mp hKW i hi (hk i hi)
    refine ⟨⟨R, hR⟩, funext fun i ↦ ext_coe ?_⟩
    rw [act_val (hπ i)]
    exact hproj i

end Limits

private theorem isNormal (s : Set ℕ) :
    IsNormalCompFunctor (Obj s) (fun _ _ ↦ inferInstance) (@act s) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro X _ _ _
    exact ⟨compact_obj, inferInstance⟩
  · intro X Y _ _ _ _ _ _ f hf
    exact continuous_act hf
  · intro X _ _ _
    funext z
    apply ext_coe
    rw [act_val continuous_id, Prod.map_id, image_id, id]
  · intro X Y Z _ _ _ _ _ _ _ _ _ f g hf hg
    exact act_comp hf hg
  · intro X Y _ _ _ _ _ _ f hf
    have := compact_obj (s := s) (X := X)
    refine ((continuous_act hf.continuous).isClosedEmbedding fun z w h ↦ ext_coe ?_).isEmbedding
    have he := congrArg (fun v : Obj s Y ↦ (v.val : Set (Y × Y))) h
    simp only [act_val hf.continuous] at he
    exact (hf.injective.prodMap hf.injective).image_injective he
  · intro X Y _ _ _ _ _ _ f hf hs w
    have := compact_obj (s := s) (X := X)
    have hc : IsClosed (NonemptyCompacts.map (Prod.map f f) (hf.prodMap hf) ''
        closure (GenIn s (univ : Set X))) :=
      (isClosed_closure.isCompact.image (hf.prodMap hf).nonemptyCompacts_map).isClosed
    have hsub : GenIn s (univ : Set Y) ⊆ NonemptyCompacts.map (Prod.map f f) (hf.prodMap hf) ''
        closure (GenIn s (univ : Set X)) := by
      rintro K ⟨p, hp, a, ha, -, hK⟩
      have hb : Periodic (surjInv hs ∘ a) p := ha.comp _
      refine ⟨_, subset_closure (edges_mem hp hb fun _ ↦ mem_univ _), ?_⟩
      apply NonemptyCompacts.ext
      rw [NonemptyCompacts.coe_map, hK]
      change Prod.map f f '' cyc (surjInv hs ∘ a) = cyc a
      rw [cyc, ← range_comp]
      exact congrArg range (funext fun j ↦
        Prod.ext (surjInv_eq hs (a j)) (surjInv_eq hs (a (j + 1))))
    obtain ⟨K, hK, he⟩ := closure_minimal hsub hc w.property
    refine ⟨⟨K, hK⟩, ext_coe ?_⟩
    rw [act_val hf, ← he, NonemptyCompacts.coe_map]
  · intro X _ _ _ _
    exact weight_obj s X
  · intro X _ _ _
    refine ⟨fun _ ↦ ⟨fun z w ↦ ext_coe ?_⟩, fun _ ↦ ⟨fun z ↦ ?_⟩, fun ⟨x⟩ ↦ ⟨loop s x⟩⟩
    · have key (z w : Obj s X) : (z.val : Set (X × X)) ⊆ w.val := by
        intro x _
        obtain ⟨y, hy⟩ := w.val.nonempty
        rwa [Subsingleton.elim x y]
      exact Subset.antisymm (key z w) (key w z)
    · exact isEmptyElim z.val.nonempty.some.1
  · intro X _ _ _ ι A hA
    ext w
    rw [mem_range_inclusion (isClosed_iInter hA), mem_iInter]
    constructor
    · intro h i
      exact (mem_range_inclusion (hA i) w).mpr
        (h.trans (prod_mono (iInter_subset A i) (iInter_subset A i)))
    · intro h q hq
      exact ⟨mem_iInter.mpr fun i ↦ ((mem_range_inclusion (hA i) w).mp (h i) hq).1,
        mem_iInter.mpr fun i ↦ ((mem_range_inclusion (hA i) w).mp (h i) hq).2⟩
  · intro X Y _ _ _ _ _ _ f A hf hA
    ext w
    rw [mem_range_inclusion (hA.preimage hf), mem_preimage, mem_range_inclusion hA,
      act_val hf, image_subset_iff]
    exact Iff.rfl
  · intro I _ hI X _ hX p hp _ hc
    have : ∀ i, CompactSpace (X i) := fun i ↦ (hX i).1
    have : ∀ i, T2Space (X i) := fun i ↦ (hX i).2
    exact preserves_limits hI hp hc s

/-- A compact space with a countable base has only countably many clopen sets. -/
private theorem countable_clopens (K : Type) [TopologicalSpace K] [CompactSpace K]
    [SecondCountableTopology K] : Countable (Clopens K) := by
  have h (U : Clopens K) : ∃ t : Finset (countableBasis K),
      (U : Set K) = ⋃₀ (Subtype.val '' (t : Set (countableBasis K))) := by
    obtain ⟨t, ht⟩ := eq_sUnion_finset_of_isTopologicalBasis_of_isCompact_open _
      (isBasis_countableBasis K) (U : Set K) U.isClopen.1.isCompact U.isClopen.2
    exact ⟨t, ht⟩
  have : Countable (countableBasis K) := (countable_countableBasis K).to_subtype
  refine Injective.countable (f := fun U ↦ (h U).choose) fun U V he ↦ ?_
  apply SetLike.coe_injective
  rw [(h U).choose_spec, (h V).choose_spec]
  exact congrArg (fun t : Finset (countableBasis K) ↦
    ⋃₀ (Subtype.val '' (t : Set (countableBasis K)))) he

/-- Three colours separate the pairs of a set. -/
private theorem subset_of_colourings {D : Type} [TopologicalSpace D] [DiscreteTopology D]
    {R R' : Set (D × D)}
    (h : ∀ f : D → Fin 3, Continuous f → Prod.map f f '' R = Prod.map f f '' R') : R ⊆ R' := by
  classical
  rintro ⟨x, y⟩ hxy
  let f : D → Fin 3 := fun d ↦ if d = x then 0 else if d = y then 1 else 2
  have h0 (d : D) (hd : f d = 0) : d = x := by
    by_contra hne
    simp only [f, hne, ite_false] at hd
    split_ifs at hd <;> simp at hd
  have h1 (d : D) (hd : f d = f y) : d = y := by
    by_cases hyx : y = x
    · subst hyx
      exact h0 d (hd.trans (ite_eq_left rfl))
    have hy : f y = 1 := by simp only [f, hyx, ite_false, ite_true]
    rw [hy] at hd
    by_contra hne
    simp only [f, hne, ite_false] at hd
    split_ifs at hd <;> simp at hd
  have hm : Prod.map f f (x, y) ∈ Prod.map f f '' R' := by
    rw [← h f continuous_of_discreteTopology]
    exact mem_image_of_mem _ hxy
  obtain ⟨⟨u, v⟩, huv, he⟩ := hm
  have hu : u = x := h0 u ((congrArg Prod.fst he).trans (ite_eq_left rfl))
  have hv : v = y := h1 v (congrArg Prod.snd he)
  rwa [hu, hv] at huv

/-- No normal functor on compacta maps naturally onto every normal functor. -/
theorem disproved : ¬ Opit2Ch57To70.LvivCouniversalNormalFunctorOnComp := by
  rintro ⟨FObj, FTop, FMap, hF, huniv⟩
  choose η hη hnat using fun s : Set ℕ ↦
    huniv (Obj s) (fun _ _ ↦ inferInstance) (@act s) (isNormal s)
  obtain ⟨hcpt, -, -, -, hemb, -, hw, -⟩ := hF
  -- the value at three points is compact with a countable base
  have : Infinite unitInterval := (Set.Icc_infinite (zero_lt_one' ℝ)).to_subtype
  let e : Fin 3 → unitInterval := fun i ↦ ⟨(i.val : ℝ) / 2, by positivity, by
    have : (i.val : ℝ) ≤ 2 := by exact_mod_cast Nat.le_of_lt_succ i.isLt
    linarith⟩
  have he : IsEmbedding e := by
    refine (continuous_of_discreteTopology.isClosedEmbedding fun i j h ↦ ?_).isEmbedding
    have h' : (i.val : ℝ) / 2 = (j.val : ℝ) / 2 := congrArg Subtype.val h
    exact Fin.ext (by exact_mod_cast (show (i.val : ℝ) = j.val by linarith))
  let := FTop (Fin 3)
  let := FTop unitInterval
  have : CompactSpace (FObj (Fin 3)) := (hcpt (Fin 3) inferInstance inferInstance).1
  have : SecondCountableTopology (FObj unitInterval) := by
    obtain ⟨B, hB, hBc⟩ := exists_isTopologicalBasis_mk_eq_topWeight (FObj unitInterval)
    have hle : #B ≤ ℵ₀ := by
      rw [hBc]
      exact (hw unitInterval inferInstance inferInstance inferInstance).trans_le
        (topWeight_le_aleph0 unitInterval)
    exact hB.secondCountableTopology (Cardinal.mk_le_aleph0_iff.mp hle).to_set
  have : SecondCountableTopology (FObj (Fin 3)) :=
    (hemb (Fin 3) unitInterval inferInstance inferInstance inferInstance inferInstance e
      he).secondCountableTopology
  have := countable_clopens (FObj (Fin 3))
  -- two sets of lengths give the same component at three points
  let g (s : Set ℕ) (z : FObj (Fin 3)) : NonemptyCompacts (Fin 3 × Fin 3) := (η s (Fin 3) z).val
  have hg (s : Set ℕ) : Continuous (g s) :=
    continuous_subtypeVal.comp (hη s (Fin 3) inferInstance inferInstance).1
  let Φ (s : Set ℕ) (T : Set (Fin 3 × Fin 3)) : Clopens (FObj (Fin 3)) :=
    ⟨g s ⁻¹' {K | (K : Set (Fin 3 × Fin 3)) = T},
      (isClopen_discrete _).preimage (hg s)⟩
  have hΦ : ¬ Injective Φ := fun hi ↦ by
    have : Countable (Set ℕ) := hi.countable
    exact cantor_injective (fun t : Set ℕ ↦ (Countable.exists_injective_nat (Set ℕ)).choose t)
      (Countable.exists_injective_nat (Set ℕ)).choose_spec
  obtain ⟨s, t, hst, hne⟩ := not_injective_iff.mp hΦ
  have hgst (z : FObj (Fin 3)) : (g s z : Set (Fin 3 × Fin 3)) = g t z := by
    have h := congrArg (fun U : Clopens (FObj (Fin 3)) ↦ z ∈ (U : Set (FObj (Fin 3))))
      (congrFun hst (g s z : Set (Fin 3 × Fin 3)))
    exact (h.mp rfl).symm
  have main (s t : Set ℕ)
      (hgst : ∀ z : FObj (Fin 3), (g s z : Set (Fin 3 × Fin 3)) = g t z) : s ⊆ t := by
    intro n hn
    set q := Nat.nth Nat.Prime (n + 1) with hq
    have hqs : Len s q := Or.inr ⟨n, hn, rfl⟩
    have : NeZero q := ⟨hqs.prime.ne_zero⟩
    let := FTop (ZMod q)
    let a : ℕ → ZMod q := fun j ↦ j
    have ha : Periodic a q := fun j ↦ by
      simp only [a, Nat.cast_add, ZMod.natCast_self, add_zero]
    let c : Obj s (ZMod q) :=
      ⟨edges hqs.prime.ne_zero ha, subset_closure (edges_mem hqs ha fun _ ↦ mem_univ _)⟩
    obtain ⟨z, hz⟩ := (hη s (ZMod q) inferInstance inferInstance).2 c
    have hcomp (f : ZMod q → Fin 3) (hf : Continuous f) :
        Prod.map f f '' ((η s (ZMod q) z).val : Set (ZMod q × ZMod q)) =
          Prod.map f f '' ((η t (ZMod q) z).val : Set (ZMod q × ZMod q)) := by
      have hs := hnat s (ZMod q) (Fin 3) inferInstance inferInstance inferInstance
        inferInstance f hf z
      have ht := hnat t (ZMod q) (Fin 3) inferInstance inferInstance inferInstance
        inferInstance f hf z
      rw [← act_val hf, ← act_val hf, ← hs, ← ht]
      exact hgst _
    have heq : ((η s (ZMod q) z).val : Set (ZMod q × ZMod q)) = (η t (ZMod q) z).val :=
      Subset.antisymm (subset_of_colourings hcomp)
        (subset_of_colourings fun f hf ↦ (hcomp f hf).symm)
    rw [hz] at heq
    obtain ⟨r, hr, b, hb, -, hK⟩ :
        (η t (ZMod q) z).val ∈ GenIn t (univ : Set (ZMod q)) :=
      (isClosed_discrete (GenIn t (univ : Set (ZMod q)))).closure_eq.subset
        (η t (ZMod q) z).property
    have hcyc : cyc a = cyc b := heq.trans hK
    have hstep (j : ℕ) : b (j + 1) = b j + 1 := by
      have hm : (b j, b (j + 1)) ∈ cyc a := hcyc ▸ mem_range_self j
      obtain ⟨i, hi⟩ := hm
      have h1 : (i : ZMod q) = b j := congrArg Prod.fst hi
      have h2 : ((i + 1 : ℕ) : ZMod q) = b (j + 1) := congrArg Prod.snd hi
      rw [← h2, ← h1, Nat.cast_add, Nat.cast_one]
    have hlin (j : ℕ) : b j = b 0 + j := by
      induction j with
      | zero => rw [Nat.cast_zero, add_zero]
      | succ j ih => rw [hstep, ih, Nat.cast_add, Nat.cast_one, add_assoc]
    have hr0 : (r : ZMod q) = 0 := by
      have h : b r = b 0 := by simpa only [zero_add] using hb 0
      rw [hlin] at h
      exact add_eq_left.mp h
    have hqr : q = r := (Nat.prime_dvd_prime_iff_eq hqs.prime hr.prime).mp
      ((ZMod.natCast_eq_zero_iff r q).mp hr0)
    have hinj := Nat.nth_injective Nat.infinite_setOfPred_prime
    rw [← hqr] at hr
    rcases hr with h2 | ⟨m, hm, hmq⟩
    · rw [← Nat.nth_prime_zero_eq_two, hq] at h2
      exact absurd (hinj h2) (Nat.succ_ne_zero n)
    · rw [hq] at hmq
      rwa [Nat.succ_injective (hinj hmq)]
  exact hne (Subset.antisymm (main s t hgst) (main t s fun z ↦ (hgst z).symm))

end TopologyByExample.OpenProblems.Resolved.TbeOp3043
