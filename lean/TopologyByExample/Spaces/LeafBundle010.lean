/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletedFortCube
import all TopologyByExample.Spaces.DeletedFortCube
public import TopologyByExample.Spaces.IncidenceChain
import all TopologyByExample.Spaces.IncidenceChain
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.TwoEndedQuadrant
public import TopologyByExample.Theorems.BlockWords
import all TopologyByExample.Theorems.BlockWords

/-!
# `TopologyByExample.Spaces.LeafBundle010`

Sparse DAG bundle of 9 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.AlephWords
section _Consolidated_001

/-!
# A k-network on finite words

Group cones by their threshold and the layer of the first letter
of their base. The last letter added at a given generation defines
a continuous projection on a closed family of sibling cones.
Finiteness of compact subsets of the letters makes this a k-network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BlockWords.Block

variable {B : Type} [TopologicalSpace B] (s : Block B)

open Space

/-- A closed discrete exhaustion of the letters, with no infinite compact set of letters. -/
structure Levels where
  /-- A sequence of subsets of the block. -/
  slab : ℕ → Set B
  /-- Each level consists of letters. -/
  avoids : ∀ n e, s.pole e ∉ slab n
  /-- The levels cover the letters. -/
  covers : ∀ a : s.Letter, ∃ n, a.val ∈ slab n
  /-- Every subset of a level is closed in the block. -/
  closed : ∀ n S, S ⊆ slab n → IsClosed S
  /-- Compact sets of letters are finite. -/
  finite : ∀ K : Set B, IsCompact K → (∀ e, s.pole e ∉ K) → K.Finite

private theorem shorter {P G : Set B} {w v : List s.Letter}
    (h : s.over P G w v) : w.length < v.length := by
  induction v with
  | nil => exact False.elim h
  | cons a v ih =>
    rcases h with ⟨rfl, _⟩ | ⟨_, h⟩
    · simp only [List.length_cons, lt_add_iff_pos_right, Order.lt_one_iff]
    exact Nat.lt_succ_of_lt (ih h)

private theorem label {P G : Set B} {w : List s.Letter} {z : s.Space}
    (h : z ∈ s.cone P G w) :
    ∃ a : s.Letter, a.val ∈ G ∧ z ∈ s.cone P {a.val} w := by
  cases z with
  | dot _ => exact False.elim h
  | word v =>
    induction v with
    | nil => exact False.elim h
    | cons a v ih =>
      rcases h with ⟨rfl, ha⟩ | ⟨ha, h⟩
      · exact ⟨a, ha, Or.inl ⟨rfl, rfl⟩⟩
      obtain ⟨b, hb, he⟩ := ih h
      exact ⟨b, hb, Or.inr ⟨ha, he⟩⟩

private theorem label_mem {P G : Set B} {w : List s.Letter} {z : s.Space} {b : B}
    (h : z ∈ s.cone P {b} w) (hg : z ∈ s.cone P G w) : b ∈ G := by
  cases z with
  | dot _ => exact False.elim h
  | word v =>
    induction v with
    | nil => exact False.elim h
    | cons a v ih =>
      rcases h with ⟨rfl, hb⟩ | ⟨_, h⟩ <;> rcases hg with ⟨he, h'⟩ | ⟨_, h'⟩
      · exact (show a.val = b from hb) ▸ h'
      · exact (lt_irrefl _ (s.shorter h')).elim
      · subst v
        exact (lt_irrefl _ (s.shorter h)).elim
      exact ih h h'

private def branch (n : ℕ) : List s.Letter → Set s.Space
  | [] => ∅
  | a :: w => s.cone (s.tail true n) {a.val} w

private def ancestors : List s.Letter → Set (List s.Letter)
  | [] => ∅
  | a :: w => insert (a :: w) (ancestors w)

private theorem finite_ancestors (w : List s.Letter) : (s.ancestors w).Finite := by
  induction w with
  | nil => exact finite_empty
  | cons a w ih => exact ih.insert _

private theorem ancestor {P : Set B} {w v : List s.Letter} {a : s.Letter}
    (h : s.over P {a.val} w v) : a :: w ∈ s.ancestors v := by
  induction v with
  | nil => exact False.elim h
  | cons b v ih =>
    rcases h with ⟨rfl, h⟩ | ⟨_, h⟩
    · exact Or.inl (congrArg (fun x ↦ x :: v) (Subtype.ext (show b.val = a.val from h).symm))
    exact Or.inr (ih h)

private theorem meet {P Q G : Set B} {w v u : List s.Letter} {a : s.Letter}
    (h : s.over P {a.val} w u) (hu : s.over Q G v u) :
    a :: w ∈ s.ancestors v ∨ s.over Q G v (a :: w) := by
  induction u with
  | nil => exact False.elim h
  | cons b u ih =>
    rcases h with ⟨rfl, h⟩ | ⟨_, h⟩
    · have he : b = a := Subtype.ext h
      subst b
      exact Or.inr hu
    rcases hu with ⟨rfl, _⟩ | ⟨_, h'⟩
    · exact Or.inl (s.ancestor h)
    exact ih h h'

private theorem meets_root {n m : ℕ} {w u : List s.Letter} {a : s.Letter}
    (h : s.over (s.tail true m) {a.val} w u)
    (hu : s.rooted (s.tail true n) (s.tail false n) u) :
    a.val ∈ s.tail false n ∨ a.val ∈ s.tail true n := by
  induction u with
  | nil => exact False.elim h
  | cons b u ih =>
    rcases h with ⟨_, h⟩ | ⟨hb, h⟩
    · have he : b = a := Subtype.ext h
      subst b
      exact hu.imp_right And.left
    rcases hu with h' | ⟨_, h'⟩
    · exact (disjoint_left.mp (s.disjoint m n) hb h').elim
    exact ih h h'

private abbrev Index := (ℕ × ℕ) ⊕ ℕ ⊕ ℕ

private def layer (L : s.Levels) : Index → Set (Set s.Space)
  | .inl (m, n) => {U | ∃ a : s.Letter, a.val ∈ L.slab m ∧
      ∃ w, s.branch n (a :: w) = U}
  | .inr (.inl n) => {s.root (s.tail true n) (s.tail false n) n}
  | .inr (.inr i) => {{dot i}}

private theorem locallyFinite (L : s.Levels) (i) :
    LocallyFinite (fun b : s.layer L i ↦ (b : Set s.Space)) := by
  classical
  rcases i with ⟨m, n⟩ | (k | k)
  · obtain ⟨k, hk⟩ := s.avoid (L.closed m _ Subset.rfl) (L.avoids m)
    rintro (j | (_ | ⟨b, v⟩))
    · refine ⟨_, (s.dot_open j).mem_nhds rfl, finite_empty.subset ?_⟩
      rintro ⟨_, a, ha, w, rfl⟩ ⟨_, h, rfl⟩
      exact False.elim h
    · refine ⟨_, (s.open_root k).mem_nhds trivial, finite_empty.subset ?_⟩
      rintro ⟨_, a, ha, w, rfl⟩ ⟨(j|u), h, hu⟩
      · exact False.elim h
      exact False.elim ((s.meets_root h hu).elim
        (fun h ↦ disjoint_left.mp (hk false) h ha)
        (fun h ↦ disjoint_left.mp (hk true) h ha))
    let G := (L.slab m \ {b.val})ᶜ
    have hg : IsOpen G := (L.closed m _ sdiff_subset).isOpen_compl
    have hb : b.val ∈ G := fun h ↦ h.2 rfl
    have hfin := ((s.finite_ancestors v).insert (b :: v)).image (s.branch n)
    refine ⟨_, (s.open_cone hg k v).mem_nhds (Or.inl ⟨rfl, hb⟩),
      Set.Finite.of_finite_image (hfin.subset ?_) Subtype.val_injective.injOn⟩
    rintro _ ⟨⟨_, a, ha, w, rfl⟩, ⟨(j|u), h, hu⟩, rfl⟩
    · exact False.elim h
    refine ⟨a :: w, ?_, rfl⟩
    rcases s.meet h hu with hh | (⟨h', hg'⟩ | ⟨h', _⟩)
    · exact Or.inr hh
    · have he : a = b := Subtype.ext (by_contra fun he ↦ hg' ⟨ha, he⟩)
      exact Or.inl (by rw [h', he])
    exact (disjoint_left.mp (hk true) h' ha).elim
  · intro x
    refine ⟨univ, univ_mem, Set.Subsingleton.finite fun a _ b _ ↦ Subtype.ext ?_⟩
    exact (mem_singleton_iff.mp a.property).trans (mem_singleton_iff.mp b.property).symm
  intro x
  refine ⟨univ, univ_mem, Set.Subsingleton.finite fun a _ b _ ↦ Subtype.ext ?_⟩
  exact (mem_singleton_iff.mp a.property).trans (mem_singleton_iff.mp b.property).symm

private theorem local_cover (L : s.Levels) {K U : Set s.Space} (hk : IsCompact K)
    (hu : IsOpen U) {x : s.Space} (hx : x ∈ U) :
    ∃ V F, IsOpen V ∧ x ∈ V ∧ F ⊆ ⋃ i, s.layer L i ∧ F.Finite ∧ K ∩ V ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U := by
  obtain ⟨n, S, hs, hx, hsub⟩ := hu x hx
  rcases x with i | (_ | ⟨a, w⟩)
  · let V : Set s.Space := {dot i}
    refine ⟨V, {V}, s.dot_open _, rfl,
      singleton_subset_iff.mpr (mem_iUnion.mpr ⟨.inr (.inr i), rfl⟩), finite_singleton _, ?_⟩
    rw [sUnion_singleton]
    exact ⟨inter_subset_right, singleton_subset_iff.mpr (hsub hx)⟩
  · let V := s.root (s.tail true n) (s.tail false n) n
    refine ⟨V, {V}, s.open_root _, trivial,
      singleton_subset_iff.mpr (mem_iUnion.mpr ⟨.inr (.inl n), rfl⟩), finite_singleton _, ?_⟩
    rw [sUnion_singleton]
    exact ⟨inter_subset_right, (s.root_sub hs hx).trans hsub⟩
  obtain ⟨G, hg, ha, he, hG⟩ := s.patch_sub hs hx
  let P := closure (s.tail true (n + 1))
  let T := K ∩ s.cone P G w
  have hT : CompactSpace T :=
    isCompact_iff_compactSpace.mp (hk.inter_right (s.closed_cone hg.1 he n w))
  choose f hf hlabel using fun z : T ↦ s.label z.property.2
  have cont : Continuous (fun z ↦ (f z).val) := by
    apply continuous_iff_isClosed.mpr
    intro A hc
    have heq : (fun z ↦ (f z).val) ⁻¹' A = Subtype.val ⁻¹' s.cone P (G ∩ A) w := by
      ext z
      constructor
      · intro hz
        exact s.cone_mono Subset.rfl (singleton_subset_iff.mpr
          (show (f z).val ∈ G ∩ A from ⟨hf z, hz⟩)) w (hlabel z)
      exact fun hz ↦ (s.label_mem (hlabel z) hz).2
    rw [heq]
    exact (s.closed_cone (hg.1.inter hc) (fun e h ↦ he e h.1) n w).preimage
      continuous_subtypeVal
  have hf' : (range f).Finite := by
    have hfin := L.finite _ (isCompact_range cont) (by
      rintro e ⟨z, heq⟩
      exact (f z).property e heq)
    refine (hfin.preimage Subtype.val_injective.injOn).subset ?_
    rintro _ ⟨z, rfl⟩
    exact mem_range_self z
  let F := (fun b ↦ s.branch n (b :: w)) '' range f
  refine ⟨_, F, s.open_cone hg.2 (n + 1) w, Or.inl ⟨rfl, ha⟩, ?_, hf'.image _, ?_, ?_⟩
  · rintro _ ⟨b, _, rfl⟩
    obtain ⟨m, hm⟩ := L.covers b
    exact mem_iUnion.mpr ⟨.inl (m,n), b, hm, w, rfl⟩
  · intro z hz
    let t : T := ⟨z, hz.1, s.cone_mono subset_closure Subset.rfl w hz.2⟩
    refine mem_sUnion.mpr ⟨_, ⟨f t, mem_range_self t, rfl⟩, ?_⟩
    exact s.cone_mono (s.shrink true n) Subset.rfl w (hlabel t)
  apply sUnion_subset
  rintro _ ⟨_, ⟨t, rfl⟩, rfl⟩
  exact (s.cone_mono Subset.rfl (singleton_subset_iff.mpr (hf t)) w).trans (hG.trans hsub)

/-- A closed discrete exhaustion of the letters and finiteness of compact sets of
letters give a σ-locally finite k-network on the space of words. -/
theorem k_network (L : s.Levels) : SigmaLocallyFiniteKNetwork s.Space := by
  classical
  obtain ⟨g, hg⟩ := exists_surjective_nat Index
  refine ⟨fun n ↦ s.layer L (g n), ?_, fun _ ↦ s.locallyFinite L _⟩
  rw [hg.iUnion_comp]
  intro K hk U hu hku
  choose V F ho hv hs hf hc ht using fun x : K ↦ s.local_cover L hk hu (hku x.property)
  obtain ⟨I, hI⟩ := hk.elim_finite_subcover V ho
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hv _⟩)
  refine ⟨⋃ x ∈ I, F x, iUnion₂_subset fun x _ ↦ hs x, I.finite_toSet.biUnion
    (fun x _ ↦ hf x), ?_, ?_⟩
  · intro z hz
    obtain ⟨x, hx, hv⟩ := mem_iUnion₂.mp (hI hz)
    obtain ⟨A, ha, hm⟩ := mem_sUnion.mp (hc x ⟨hz, hv⟩)
    exact mem_sUnion.mpr ⟨A, mem_iUnion₂.mpr ⟨x, hx, ha⟩, hm⟩
  apply sUnion_subset
  intro A ha
  obtain ⟨x, _, hx⟩ := mem_iUnion₂.mp ha
  exact (subset_sUnion_of_mem hx).trans (ht x)

end TopologyByExample.BlockWords.Block

namespace TopologyByExample.AlephWords

open IncidenceChain IncidenceChain.Space

/-- Use the ends of the incidence chain with progressively narrower tails. -/
def block : BlockWords.Block IncidenceChain.Space where
  pole := pole
  tail e n := IncidenceChain.tail e (2 * n + 1 + 1) (2 * n + 1)
  op e n := by exact tail_open e (2 * n + 1)
  mem _ _ := by rfl
  shrink e n := by
    refine (closure_minimal ?_ (tail_closed e (2 * n + 2))).trans ?_ <;>
      apply tail_mono <;> omega
  dis := by
    apply disjoint_left.mpr
    rintro (_ | _ | _) h h' <;> simp [IncidenceChain.tail, ht] at * <;> grind
  basis e V hv he := by
    obtain ⟨m, hm⟩ := (IncidenceChain.op.mp hv).2 e he
    exact ⟨m.natAbs, (tail_mono (by omega) (by omega)).trans hm⟩
  patch a ha V hv hx := by
    cases a with
    | vertex x =>
      obtain ⟨n, F, C, hf, hx', hc, hsub⟩ := (IncidenceChain.op.mp hv).1 x hx
      exact ⟨_, ⟨patch_closed _ _ _ _, patch_open hf hx' hc⟩, rfl, hsub, fun _ h ↦ h⟩
    | leaf p =>
      exact ⟨_, ⟨leaf_closed p, leaf_open p⟩, rfl, singleton_subset_iff.mpr hx, by simp⟩
    | pole e => exact (ha e rfl).elim
  agree := same_ends

private def levels : block.Levels where
  slab := IncidenceChain.slab
  avoids _ _ h := h
  covers := by
    rintro ⟨(x | p | e), ha⟩
    · refine ⟨x.1.natAbs, ?_⟩
      change - (x.1.natAbs : ℤ) ≤ x.1 ∧ x.1 ≤ x.1.natAbs
      omega
    · let n := p.height.natAbs + p.depth
      refine ⟨n, ?_⟩
      change - (n : ℤ) ≤ p.height ∧ p.height ≤ n ∧ p.depth ≤ n
      unfold n
      omega
    exact (ha e rfl).elim
  closed _ _ h := closed_slab h
  finite _ hk he := finite_off_poles hk he

/-- Finite words over the vertices and leaves of the incidence chain,
with an additional sequence of isolated points. -/
abbrev Words := block.Space

instance : Nonempty block.Letter :=
  ⟨⟨vertex (0, 0), fun _ ↦ by simp only [block, ne_eq, reduceCtorEq, not_false_eq_true]⟩⟩

/-- The incidence chain gives a regular Hausdorff space of words. -/
theorem regular : RegularSpace Words ∧ T2Space Words := block.regular

/-- The levels of the incidence chain give a σ-locally finite k-network. -/
theorem k_network : SigmaLocallyFiniteKNetwork Words := block.k_network levels

/-- The additional isolated sequence has no cozero complement. -/
theorem not_cozero : ¬ CozeroComplementedSpace Words := block.not_cozero

end TopologyByExample.AlephWords

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.BasicSeparation
section _Consolidated_002

/-!
# Separation properties of frontier examples

Moore's L-space embeds into a product of countable spaces. Its noncompactness
follows from the oscillation theorem and the uniform Kronecker theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.BasicSeparation

open OpenProblemFrontierSpaces OpenProblems.Solutions Topology TopologicalSpace Set

/-- The excluded point adds one point to the two ordinary points. -/
theorem excludedPoint_finite : Finite (OpenExtension Bool) := by
  unfold OpenExtension
  infer_instance

/-- Changing the topology does not change the cardinality. -/
theorem indiscreteNat_not_finite : ¬ Finite (WithTopology ℕ ⊤) := by
  have : Infinite (WithTopology ℕ ⊤) := (WithTopology.equiv ℕ ⊤).infinite_iff.mpr inferInstance
  exact Infinite.not_finite

theorem vanMillPol_metrizable : MetrizableSpace VanMillPolBaireSpace := by
  have h (S : Set OmegaOne) : MetrizableSpace (StationaryBaire.SupSpace S) := by
    have : MetrizableSpace (ℕ → StationaryBaire.DOmega) :=
      metrizableSpace_pi_nat_iff.mpr inferInstance
    exact (IsEmbedding.subtypeVal (p := fun f ↦ StationaryBaire.seqSup f ∈ S)).metrizableSpace
  exact metrizableSpace_sum_iff.mpr ⟨h _, h _⟩

theorem vanMillPol_not_completelyMetrizable :
    ¬IsCompletelyMetrizableSpace VanMillPolBaireSpace := by
  intro h
  have := isCompletelyMetrizableSpace_pi_nat_iff.mpr h
  exact vanMillPolBaireSpace_countablePower_not_baire inferInstance

open StationaryBaire in
theorem vanMillPol_not_separable : ¬SeparableSpace VanMillPolBaireSpace := by
  intro h
  have := (separableSpace_sum_iff.mp h).1
  let f (x : SupSpace vanMillPolStationary) := x.val 0
  have hf : Function.Surjective f := by
    intro y
    obtain ⟨g, hg, hs⟩ := exists_mem_cyl
      (unbounded_of_isStationary vanMillPolStationary_isStationary) [DOmega.toOmega y]
    exact ⟨⟨g, hs⟩, DOmega.toOmega.injective (hg 0 (by simp))⟩
  have hsep := hf.denseRange.separableSpace ((continuous_apply 0).comp continuous_subtypeVal)
  have := separableSpace_iff_countable.mp hsep
  exact not_countable_univ (α := OmegaOne)
    (DOmega.toOmega.surjective.range_eq ▸ countable_range DOmega.toOmega)

theorem vanMillPol_zeroDimensional : ZeroDimensionalSpace VanMillPolBaireSpace := by
  have h (S : Set OmegaOne) : ZeroDimensionalSpace (StationaryBaire.SupSpace S) :=
    zeroDimensionalSpace_of_isInducing
      (IsInducing.subtypeVal (t := {f | StationaryBaire.seqSup f ∈ S}))
  exact zeroDimensionalSpace_sum_iff.mpr ⟨h _, h _⟩

theorem sigmaProduct_zeroDimensional : ZeroDimensionalSpace SigmaProductCantorCubePowersetReals :=
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

open Spaces.DeletedFortCube in
theorem deletedFortCube_not_firstCountable : ¬FirstCountableTopology Space := by
  intro h
  let : Uncountable DiscreteReal :=
    Function.Injective.uncountable (f := DiscreteReal.mk) (fun _ _ e ↦ congrArg DiscreteReal.val e)
  let f : OnePoint DiscreteReal → Space := fun t ↦
    ⟨fun i ↦ if i = 0 then t else ↑(DiscreteReal.mk 0), 1, by simp⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    by_cases hi : i = 0
    · simp only [ite_eq_left hi]
      exact continuous_id
    · simp only [ite_eq_right hi]
      exact continuous_const
  exact FortSpaces.not_firstCountableTopology (X := DiscreteReal)
    (IsEmbedding.of_leftInverse (f := fun p : Space ↦ p.val 0) (g := f)
      (by intro t; simp only [Fin.isValue, ↓reduceIte, f])
      ((continuous_apply _).comp continuous_subtypeVal) hf).firstCountableTopology

open MooreLSpace

private theorem moore_t2 {z : Ω → UnitAddCircle} (c : Ω → Ω → ℕ)
    (hz : LinearIndependent ℤ z) : T2Space (MooreSpace z c) := by
  refine IsEmbedding.t2Space (f := embed z c) ⟨isInducing_embed z c, ?_⟩
  have hne (x y : MooreSpace z c) (hlt : x.toΩ < y.toΩ) : embed z c x ≠ embed z c y := by
    intro e
    exact nsmul_ne_zero_of_linearIndependent hz x.toΩ (Nat.succ_ne_zero (c x.toΩ y.toΩ))
      (by simpa [embed, point, hlt] using congrFun e.symm x.toΩ)
  rintro ⟨x⟩ ⟨y⟩ e
  rcases lt_trichotomy x y with h | rfl | h
  · exact (hne _ _ h e).elim
  · rfl
  · exact (hne _ _ h e.symm).elim

theorem mooreZfcLSpace_t2 : T2Space MooreZfcLSpace :=
  moore_t2 _ mooreZ_linearIndependent

private theorem moore_zeroDimensional (z : Ω → UnitAddCircle) (c : Ω → Ω → ℕ) :
    ZeroDimensionalSpace (MooreSpace z c) := by
  let S (α : Ω) := range fun n : ℕ ↦ n • z α
  let : ∀ α, ZeroDimensionalSpace (S α) := fun α ↦ by
    have := (countable_range fun n : ℕ ↦ n • z α).to_subtype
    exact CompletelyRegularSpace.zeroDimensionalSpace_of_cardinalMk_lt_continuum
      (Cardinal.mk_le_aleph0.trans_lt Cardinal.aleph0_lt_continuum)
  have h (x : MooreSpace z c) (α : Ω) : embed z c x α ∈ S α := by
    unfold embed point
    split
    · exact ⟨_, rfl⟩
    · exact ⟨0, zero_smul _ _⟩
  let f : MooreSpace z c → ∀ α, S α := fun x α ↦ ⟨_, h x α⟩
  have hf : Continuous f := continuous_pi fun α ↦
    ((continuous_apply α).comp (isInducing_embed z c).continuous).subtype_mk _
  exact zeroDimensionalSpace_of_isInducing (IsInducing.of_comp hf
    (continuous_pi (fun α ↦ continuous_subtypeVal.comp (continuous_apply α)))
    (isInducing_embed z c))

theorem mooreZfcLSpace_zeroDimensional : ZeroDimensionalSpace MooreZfcLSpace :=
  moore_zeroDimensional _ _

private theorem moore_not_compact (z : Ω → UnitAddCircle) (c : Ω → Ω → ℕ)
    (hz : LinearIndependent ℤ z) (hc : OscHypothesis c) : ¬CompactSpace (MooreSpace z c) := by
  intro h
  let p (α : Ω) (x : MooreSpace z c) := embed z c x α
  have hkr (α : Ω) : ∃ N : ℕ, ∀ u : UnitAddCircle, ∃ m ≤ N,
      u + m • z α ∉ range (p α) := by
    have hclosed : IsClosed (range (p α)) :=
      (isCompact_range ((continuous_apply α).comp (isInducing_embed z c).continuous)).isClosed
    have hmiss : -z α ∉ range (p α) := by
      rintro ⟨x, hx⟩
      have hn (n : ℕ) : n • z α ≠ -z α := by
        intro he
        apply nsmul_ne_zero_of_linearIndependent hz α (Nat.succ_ne_zero n)
        rw [succ_nsmul, he, neg_add_cancel]
      simp only [p, embed, point] at hx
      split at hx
      · exact hn _ hx
      · exact hn 0 (by simpa only [zero_nsmul, zero_eq_neg] using hx)
    let a : Fin 1 → Ω := fun _ ↦ α
    obtain ⟨N, hN⟩ := uniformKronecker 1 (z ∘ a) (hz.comp _ (Function.injective_of_subsingleton a))
      _ (hclosed.isOpen_compl.preimage (continuous_apply (0 : Fin 1))) ⟨fun _ ↦ -z α, hmiss⟩
    refine ⟨N, fun u ↦ ?_⟩
    obtain ⟨m, hm, hmu⟩ := hN fun _ ↦ u
    exact ⟨m, hm, hmu⟩
  choose N hN using hkr
  obtain ⟨n, hn⟩ := exists_not_bddAbove_fiber not_bddAbove_univ N
  let A : Set (Fin 1 → Ω) := {a | N (a 0) = n}
  have hA (γ : Ω) : ∃ a ∈ A, ∀ i, γ < a i := by
    obtain ⟨α, hα, hγα⟩ := not_bddAbove_iff.mp hn γ
    exact ⟨fun _ ↦ α, hα.2, fun _ ↦ hγα⟩
  obtain ⟨a, ha, b, -, hab, hcb⟩ := hc 1 A univ hA (not_bddAbove_iff.mp not_bddAbove_univ) n
  obtain ⟨m, hm, hmu⟩ := hN (a 0) ((c (a 0) (b 0) + 1) • z (a 0))
  change N (a 0) = n at ha
  rw [ha] at hm
  let i : Fin (n + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  refine hmu ⟨⟨b i⟩, ?_⟩
  simp only [p, embed, point, ite_eq_left (hab 0 i), hcb 0 i]
  rw [add_right_comm, add_nsmul]

theorem mooreZfcLSpace_not_compact : ¬CompactSpace MooreZfcLSpace :=
  moore_not_compact _ _ mooreZ_linearIndependent
    (oscHypothesis_of _ _ coherentFTO_coherentSeq lowerTraceAxioms)

end TopologyByExample.BasicSeparation

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.CorkscrewFunctions
section _Consolidated_003

/-!
# Separation by functions on two corkscrews

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CorkscrewFunctions

open OpenProblemFrontierSpaces (SeqCompactTychonoffCorkscrew)

theorem seq_not_functionallyHausdorff :
    ¬ FunctionallyHausdorffSpace SeqCompactTychonoffCorkscrew := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h .neg .pos (by intro he; cases he)
  exact hf (OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew.ideal_values_eq
    f.continuous)


/-- Countable neighbourhoods in a regular Hausdorff space can be shrunk to clopen ones. -/
theorem exists_clopen_of_countable {X : Type*} [TopologicalSpace X] [RegularSpace X] [T1Space X]
    {x : X} {U : Set X} (hU : U ∈ 𝓝 x) (hc : U.Countable) :
    ∃ V, IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
  obtain ⟨K, hxK, hK, hKU⟩ := exists_mem_nhds_isClosed_subset hU
  have := (hc.mono hKU).to_subtype
  let p : K := ⟨x, mem_of_mem_nhds hxK⟩
  let W : Set K := Subtype.val ⁻¹' interior K
  have hW : IsOpen W := isOpen_interior.preimage continuous_subtypeVal
  have hp : p ∈ W := mem_interior_iff_mem_nhds.mpr hxK
  obtain ⟨f, h0, h1, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := p)) hW.isClosed_compl (disjoint_singleton_left.mpr (not_not.mpr hp))
  obtain ⟨t, ht, ht'⟩ : ∃ t ∈ Ioo (0 : ℝ) 1, t ∉ range f := by
    apply not_subset.mp
    intro h
    have he := (countable_range f).mono h
    norm_num at he
  let A := f ⁻¹' Iio t
  have hA : IsOpen A := isOpen_Iio.preimage f.continuous
  have hAc : IsClosed A := by
    have he : A = f ⁻¹' Iic t := Set.ext fun y ↦
      ⟨fun hy ↦ (show f y < t from hy).le, fun hy ↦ lt_of_le_of_ne hy
        (fun he ↦ ht' ⟨y, he⟩)⟩
    rw [he]
    exact isClosed_Iic.preimage f.continuous
  have hAW : A ⊆ W := by
    intro y hy
    by_contra hn
    have hlt : f y < t := hy
    rw [show f y = 1 from h1 hn] at hlt
    exact ht.2.not_ge hlt.le
  refine ⟨Subtype.val '' A, ⟨hK.isClosedEmbedding_subtypeVal.isClosedMap _ hAc, ?_⟩,
    ⟨p, ?_, rfl⟩, image_subset_iff.mpr fun y _ ↦ hKU y.property⟩
  · obtain ⟨V, hV, hVA⟩ := isOpen_induced_iff.mp hA
    have he : Subtype.val '' A = V ∩ interior K := by
      refine Subset.antisymm (image_subset_iff.mpr fun y hy ↦
        ⟨(Set.ext_iff.mp hVA _).mpr hy, hAW hy⟩) ?_
      exact fun y hy ↦ ⟨⟨y, interior_subset hy.2⟩,
        (Set.ext_iff.mp hVA _).mp hy.1, rfl⟩
    rw [he]
    exact hV.inter isOpen_interior
  · change f p < t
    rw [show f p = 0 from h0 rfl]
    exact ht.1

open S2MillerRefinements S2MillerRefinements.RatNiemytzki

private theorem level_countable (p : RatNiemytzki) :
    ∃ U : Set RatNiemytzki, IsOpen U ∧ p ∈ U ∧ U.Countable := by
  let A := {x : ℝ | axisPt x ≠ p}
  refine ⟨(axisPt '' A)ᶜ, (isClosed_axisPt_image A).isOpen_compl,
    fun ⟨x, hx, he⟩ ↦ hx he, (countable_upperRat.insert p).mono ?_⟩
  intro q hq
  by_cases hn : q.val.toPlane.2 = 0
  · have he : q = axisPt q.val.toPlane.1 := Subtype.ext (Niemytzki.eq_axisPt hn)
    exact Or.inl (by_contra fun h ↦ hq ⟨_, he ▸ h, he.symm⟩)
  · exact Or.inr (lt_of_le_of_ne q.val.snd_nonneg (Ne.symm hn))

open DoubleJones.Data.DeletedSpace

private theorem ordinary_countable {x : DeletedRatNiemytzkiCorkscrew}
    (hx : x ≠ pos ratNiemytzkiGluing) : ∃ V ∈ 𝓝 x, Set.Countable V := by
  let d := ratNiemytzkiGluing
  obtain ⟨u, hu⟩ := d.surjective_quotient x.val
  cases u with
  | neg => exact (x.property hu.symm).elim
  | pos => exact (hx (Subtype.ext hu.symm)).elim
  | layer n p =>
    obtain ⟨U, hU, hp, hc⟩ := level_countable p
    let V := ⋃ j : ℤ, chart d j '' U
    have ho : IsOpen V := by
      apply DoubleJones.Data.DeletedSpace.isOpen_iff.mpr
      constructor
      · intro j
        have he : chart d j ⁻¹' V = U := by
          ext q
          refine ⟨fun h ↦ ?_, fun h ↦ mem_iUnion.mpr ⟨j, mem_image_of_mem _ h⟩⟩
          obtain ⟨k, y, hy, he⟩ := mem_iUnion.mp h
          exact (DoubleJones.Space.point.inj (congrArg Subtype.val he)).2 ▸ hy
        rwa [he]
      · intro h
        obtain ⟨j, y, _, he⟩ := mem_iUnion.mp h
        cases congrArg Subtype.val he
    exact ⟨V, ho.mem_nhds (mem_iUnion.mpr ⟨n, p, hp, Subtype.ext hu⟩),
      countable_iUnion fun _ ↦ hc.image _⟩

theorem deleted_totallySeparated : TotallySeparatedSpace DeletedRatNiemytzkiCorkscrew := by
  have sep (x y : DeletedRatNiemytzkiCorkscrew) (hx : x ≠ pos ratNiemytzkiGluing)
      (hne : x ≠ y) : ∃ V, IsClopen V ∧ x ∈ V ∧ y ∉ V := by
    obtain ⟨U, hU, hc⟩ := ordinary_countable hx
    obtain ⟨V, hV, hxV, hs⟩ := exists_clopen_of_countable
      (Filter.inter_mem hU (isClosed_singleton.isOpen_compl.mem_nhds hne))
      (hc.mono inter_subset_left)
    exact ⟨V, hV, hxV, fun h ↦ (hs h).2 rfl⟩
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hxy ↦ ?_
  by_cases hx : x = pos ratNiemytzkiGluing
  · obtain ⟨V, hV, hy, hxV⟩ := sep y x (hx ▸ hxy.symm) hxy.symm
    exact ⟨Vᶜ, hV.compl, hxV, not_not.mpr hy⟩
  · exact sep x y hx hxy

end TopologyByExample.CorkscrewFunctions

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.CubeCovering
section _Consolidated_004

/-!
# Normality of the deleted Fort cube and compact covers of finite supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace OnePoint

namespace TopologyByExample.Spaces.DeletedFortCube

/-- Two coordinate axes are disjoint closed sets with no disjoint open neighbourhoods. -/
public theorem not_normalSpace : ¬ NormalSpace Space := by
  classical
  intro h
  have : Uncountable DiscreteReal := uncountable_discreteReal
  let A (i : Fin 3) : Set Space := {x | ∀ j, j ≠ i → x.val j = ∞}
  have hc (i : Fin 3) : IsClosed (A i) := by
    unfold A
    simp only [ofPred_forall]
    exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply j).comp continuous_subtypeVal) continuous_const
  have hd : Disjoint (A 0) (A 1) := by
    refine disjoint_left.mpr fun x h₀ h₁ ↦ ?_
    obtain ⟨j,hj⟩ := x.property
    by_cases h : j = 0
    · subst j
      exact hj (h₁ 0 (by decide))
    exact hj (h₀ j h)
  obtain ⟨U,V,hu,hv,ha,hb,hdj⟩ := normal_separation (hc 0) (hc 1) hd
  have hm (i : Fin 3) (a : DiscreteReal) : axis i a ∈ A i :=
    fun j hj ↦ by simp only [ne_eq, axis, hj, ↓reduceIte]
  choose E he hE using fun a ↦ axis_box hu (ha (hm 0 a))
  choose F hf hF using fun a ↦ axis_box hv (hb (hm 1 a))
  obtain ⟨g,hg⟩ := free_triple (fun a ↦ E a ∪ F a) fun a ↦ (he a).union (hf a)
  exact disjoint_left.mp hdj (hE (g 0) g rfl fun j hj h ↦ hg 0 j hj (Or.inl h))
    (hF (g 1) g rfl fun j hj h ↦ hg 1 j hj (Or.inr h))

end TopologyByExample.Spaces.DeletedFortCube

namespace TopologyByExample.OpenProblemFrontierSpaces

open OpenProblems.Solutions.SigmaProductCantorCube

/-- Bounding the size of the support exhausts the finite-support cube by compact sets. -/
public theorem sigmaCompact_sigmaProduct (ι : Type*) : SigmaCompactSpace (SigmaProduct ι) := by
  classical
  let K (n : ℕ) : Set (ι → Bool) :=
    {x | ∀ S : Set ι, S.Finite → S ⊆ {i | x i = true} → S.ncard ≤ n}
  have hk (n : ℕ) : IsClosed (K n) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    change ¬ (∀ S : Set ι, S.Finite → S ⊆ {i | x i = true} → S.ncard ≤ n) at hx
    push Not at hx
    obtain ⟨S,hs,hsub,hc⟩ := hx
    refine ⟨⋂ i ∈ S, {y | y i = true},fun y hy h ↦ hc.not_ge
      (h S hs fun i hi ↦ mem_iInter₂.mp hy i hi),?_,mem_iInter₂.mpr fun i hi ↦ hsub hi⟩
    exact hs.isOpen_biInter fun i _ ↦
      (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : ι ↦ Bool) i)
  have hsub (n : ℕ) : K n ⊆ SigmaProduct ι := by
    intro x hx
    by_contra h
    obtain ⟨S,hs,hf,hc⟩ := Set.Infinite.exists_subset_ncard_eq
      (show {i | x i = true}.Infinite from h) (n+1)
    exact (Nat.not_succ_le_self n) (by simpa only [hc] using hx S hf hs)
  let L (n : ℕ) := (Subtype.val : SigmaProduct ι → ι → Bool) ⁻¹' K n
  have he : (⋃ n, L n) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨{i | x.val i = true}.ncard,?_⟩
    exact fun _ _ hs ↦ ncard_le_ncard hs x.property
  apply isSigmaCompact_univ_iff.mp
  rw [← he]
  apply isSigmaCompact_iUnion
  intro n
  apply IsCompact.isSigmaCompact
  rw [IsInducing.subtypeVal.isCompact_iff, image_preimage_eq_inter_range,
    Subtype.range_val,inter_eq_left.mpr (hsub n)]
  exact (hk n).isCompact

/-- The finite-support cube on the powerset of the reals is σ-compact. -/
public theorem sigmaCompact_powerset : SigmaCompactSpace SigmaProductCantorCubePowersetReals :=
  sigmaCompact_sigmaProduct _

end TopologyByExample.OpenProblemFrontierSpaces

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CutChain
section _Consolidated_005

/-!
# A clopen basis without finite covering dimension

Remove the ends from the incidence chain. Colour marked vertices in
one row. For any shrinking of the corresponding finite cover, a free
set supplies one vertex of each colour whose required neighbourhoods
have a common leaf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CutChain

open IncidenceChain IncidenceChain.Space

/-- The subspace consisting of all vertices and leaves. -/
abbrev Core := {x : IncidenceChain.Space // ∀ e, x ≠ pole e}

private def node (v : Vertex) : Core := ⟨vertex v, fun _ ↦ by simp⟩

instance : Nontrivial Core :=
  ⟨node (0, 0), node (1, 0), by simp [node]⟩

/-- The vertex patches and singleton leaves form a clopen basis. -/
theorem zero : ZeroDimensionalSpace Core := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ho ↦ ho.isOpen) fun z U hz ho ↦ ?_
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  rcases z with ⟨(x | p | e), he⟩
  · obtain ⟨n, F, C, hf, hx, hc, hs⟩ := (IncidenceChain.op.mp hv).1 x hz
    have h : IsClopen (patch x n F C) := ⟨patch_closed _ _ _ _, patch_open hf hx hc⟩
    exact ⟨_, h.preimage continuous_subtypeVal, rfl, preimage_mono hs⟩
  · have h : IsClopen ({leaf p} : Set IncidenceChain.Space) := ⟨leaf_closed _, leaf_open _⟩
    exact ⟨_, h.preimage continuous_subtypeVal, rfl,
      preimage_mono (singleton_subset_iff.mpr hz)⟩
  exact (he e rfl).elim

variable {m : ℕ}

private theorem avoid (g : Fin m → ℝ → Vertex) (hi : ∀ i, Function.Injective (g i))
    (F : Fin m → ℝ → Set Vertex) (hf : ∀ i x, (F i x).Finite)
    (hn : ∀ i x, g i x ∉ F i x) :
    ∃ r : Fin m → ℝ, ∀ i j, g j (r j) ∉ F i (r i) := by
  let D (x : ℝ) := (⋃ i, ⋃ j, g j ⁻¹' F i x) \ {x}
  have hd (x : ℝ) : (D x).Finite := (finite_iUnion fun i ↦
    finite_iUnion fun j ↦ (hf i x).preimage (hi j).injOn).sdiff
  obtain ⟨S, _, hs, hfree⟩ := free_set univ not_countable_univ D hd (by simp [D])
  have : Infinite S := Set.infinite_coe_iff.mpr (fun h ↦ hs h.countable)
  let r := Infinite.natEmbedding S
  refine ⟨fun i ↦ (r i).val, fun i j h ↦ ?_⟩
  by_cases he : i = j
  · subst j
    exact hn i _ h
  exact disjoint_left.mp (hfree _ (r i).property)
    ⟨mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨j, h⟩⟩,
      fun hy ↦ he (Fin.ext (r.injective (Subtype.ext hy)).symm)⟩ (r j).property

open Cardinal in
private theorem colours (m : ℕ) :
    ∃ g : Fin m → ℝ → Vertex, (∀ i r, (g i r).1 = 0) ∧
      (∀ i, Function.Injective (g i)) ∧ ∀ i j x y, g i x = g j y → i = j := by
  obtain ⟨e⟩ := Cardinal.eq.mp (show #(ℝ × ℝ) = #ℝ by simp [mk_prod])
  refine ⟨fun i r ↦ (0, e (i.val, r)), fun _ _ ↦ rfl,
    fun i x y h ↦ (Prod.mk.inj (e.injective (congrArg Prod.snd h))).2,
    fun i j x y h ↦ Fin.ext ?_⟩
  exact Nat.cast_injective (R := ℝ) (Prod.mk.inj (e.injective (congrArg Prod.snd h))).1

private theorem common (g : Fin m → ℝ → Vertex) (hg : ∀ i r, (g i r).1 = 0)
    (hi : ∀ i, Function.Injective (g i)) (V : Fin m → Set Core) (ho : ∀ i, IsOpen (V i))
    (hv : ∀ i r, node (g i r) ∈ V i) : ∃ z : Core, ∀ i, z ∈ V i := by
  choose W hw he using fun i ↦ isOpen_induced_iff.mp (ho i)
  have hm (i r) : vertex (g i r) ∈ W i := by
    have h := hv i r
    rw [← he] at h
    exact h
  choose d F C hf hn hc hs using fun i r ↦ (IncidenceChain.op.mp (hw i)).1 _ (hm i r)
  obtain ⟨r, hr⟩ := avoid g hi F hf hn
  obtain ⟨t, ht⟩ := outside (countable_iUnion fun i ↦ hc i (r i))
  let S := range (fun i ↦ g i (r i))
  let p : Leaf := ⟨0, Finset.univ.sup (fun i ↦ d i (r i)), S, fun _ ↦ t⟩
  refine ⟨⟨leaf p, fun _ ↦ by simp only [ne_eq, reduceCtorEq, not_false_eq_true]⟩, fun i ↦ ?_⟩
  rw [← he]
  refine hs i (r i) ⟨?_, Finset.le_sup (f := fun i ↦ d i (r i)) (Finset.mem_univ i),
    mem_range_self i, disjoint_left.mpr ?_, fun h ↦ ht (mem_iUnion.mpr ⟨i, h⟩)⟩
  · simp only [hg, zero_sub, Int.reduceNeg, Left.neg_nonpos_iff, zero_le_one, zero_add, and_self, p]
  rintro _ h ⟨j, rfl⟩
  exact hr i j h

/-- For each positive finite size there is an open cover whose every open
shrinking that covers the space has a common point. -/
theorem forced (m : ℕ) [NeZero m] :
    ∃ U : Fin m → Set Core, (∀ i, IsOpen (U i)) ∧ (⋃ i, U i) = univ ∧
      ∀ V : Fin m → Set Core, (∀ i, IsOpen (V i)) → (∀ i, V i ⊆ U i) →
        (⋃ i, V i) = univ → ∃ z : Core, ∀ i, z ∈ V i := by
  obtain ⟨g, hg, hi, sep⟩ := colours m
  let D (i : Fin m) := {z | ∃ j r, i ≠ j ∧ z = vertex (g j r)}
  refine ⟨fun i ↦ Subtype.val ⁻¹' (D i)ᶜ, fun i ↦ ?_, eq_univ_of_forall fun z ↦ ?_, ?_⟩
  · refine (row_closed (A := D i) ?_).isOpen_compl.preimage continuous_subtypeVal
    rintro _ ⟨j, r, _, rfl⟩
    exact ⟨(g j r).2, congrArg vertex (Prod.ext (hg j r).symm rfl)⟩
  · by_cases h : z.val ∈ D 0
    · obtain ⟨i, x, _, h⟩ := h
      refine mem_iUnion.mpr ⟨i, ?_⟩
      rintro ⟨j, y, hn, he⟩
      exact hn (sep i j x y (vertex.inj (h.symm.trans he)))
    exact mem_iUnion.mpr ⟨0, h⟩
  intro V ho hs hv
  refine common g hg hi V ho fun i r ↦ ?_
  obtain ⟨j, h⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ (node (g i r)) : node (g i r) ∈ ⋃ j, V j)
  have he : j = i := by_contra fun hn ↦ hs j h ⟨i, r, hn, rfl⟩
  exact he ▸ h

/-- The multiplicity of finite open covers cannot be bounded under shrinking. -/
theorem not_finite_dimensional : ¬ FiniteDimensionalSpace Core := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  obtain ⟨U, hu, hc, hf⟩ := forced (n + 2)
  obtain ⟨V, ho, hs, hv, hm⟩ := hn _ U hu hc
  obtain ⟨z, hz⟩ := hf V ho hs hv
  have hle := hm z
  rw [show {i | z ∈ V i} = univ from eq_univ_of_forall hz] at hle
  simp only [ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin, add_le_add_iff_left,
      Nat.not_ofNat_le_one] at hle

end TopologyByExample.CutChain

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.IncidenceCycles
section _Consolidated_006

/-!
# An incidence space with countably many self-maps which fails well-filteredness

A tournament on six types specifies the directions of the edges between six
sequences of vertices. Two cycles force an infinite-image self-map to act on
the sequences by a common shift away from their first terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IncidenceCycles

/-- The six vertex types. -/
abbrev Kind := Fin 6

/-- Outgoing neighbours in the tournament of types. -/
def row (i : Kind) : Finset Kind :=
  match i with
  | 0 => {4, 5}
  | 1 => {0, 5}
  | 2 => {0, 1, 4}
  | 3 => {0, 1, 2}
  | 4 => {1, 3}
  | 5 => {2, 3, 4}

private theorem antisym : ∀ i j, j ∈ row i → i ∉ row j := by decide

private theorem antichain : ∀ i k, (∀ j, j ∈ row i → j ∈ row k) → i = k := by decide

private theorem outgoing : ∀ i, ∃ j, j ∈ row i := by decide

private theorem rigid (f : Kind → Kind) (h : ∀ i j, j ∈ row i → f j ∈ row (f i)) :
    ∀ i, f i = i := by
  have check : ∀ a b, a ∈ row b → ∀ c, a ∈ row c → b ∈ row c →
      ∀ d, a ∈ row d → b ∈ row d → c ∈ row d →
      ∀ e, e ∈ row a → e ∈ row c → b ∈ row e → d ∈ row e →
      ∀ w, w ∈ row a → w ∈ row b → c ∈ row w → d ∈ row w → e ∈ row w →
      a = 0 ∧ b = 1 ∧ c = 2 ∧ d = 3 ∧ e = 4 ∧ w = 5 := by decide
  obtain ⟨a, b, c, d, e, w⟩ := check _ _ (h 1 0 (by decide))
    _ (h 2 0 (by decide)) (h 2 1 (by decide))
    _ (h 3 0 (by decide)) (h 3 1 (by decide)) (h 3 2 (by decide))
    _ (h 0 4 (by decide)) (h 2 4 (by decide)) (h 4 1 (by decide)) (h 4 3 (by decide))
    _ (h 0 5 (by decide)) (h 1 5 (by decide)) (h 5 2 (by decide)) (h 5 3 (by decide))
    (h 5 4 (by decide))
  intro i
  fin_cases i <;> assumption

/-- A vertex records a type and an index. -/
abbrev Vertex := Kind × ℕ

/-- The edge condition between two vertices. -/
def Arrow (u v : Vertex) : Prop :=
  v.1 ∈ row u.1 ∧ u.2 + (if u.1 = 0 ∧ v.1 = 5 then 1 else 0) ≤
    v.2 + (if u.1 = 1 ∧ v.1 = 0 then 1 else 0)

/-- Each oriented edge is a single point of the incidence space. -/
abbrev Edge := {p : Vertex × Vertex // Arrow p.1 p.2}

/-- The points of the incidence space are vertices and edges. -/
inductive Space
  | vertex (u : Vertex)
  | edge (e : Edge)

open Space

instance : Countable Space :=
  Function.Surjective.countable (f := Sum.elim vertex edge) (by
    rintro (u | e)
    · exact ⟨.inl u, rfl⟩
    exact ⟨.inr e, rfl⟩)

instance : Infinite Space :=
  Infinite.of_injective (fun n : ℕ ↦ vertex (0, n)) (by simp [Function.Injective])

/-- Principal lower sets for incidence, with each vertex below its incident edges. -/
def down : Space → Set Space
  | vertex u => {vertex u}
  | edge e => {edge e, vertex e.val.1, vertex e.val.2}

private theorem self (x : Space) : x ∈ down x := by cases x <;> simp [down]

private theorem finite (x : Space) : (down x).Finite := by cases x <;> simp [down]

private theorem lower {x y : Space} (h : x ∈ down y) : down x ⊆ down y := by
  cases y with
  | vertex u =>
    rw [show x = vertex u from h]
  | edge e =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at h
    rcases h with rfl | rfl | rfl <;> simp [down]

instance : TopologicalSpace Space where
  IsOpen U := (U.Nonempty → Uᶜ.Finite) ∧ ∀ x y, x ∈ down y → x ∈ U → y ∈ U
  isOpen_univ := ⟨by simp, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter s t hs ht := by
    refine ⟨?_, fun x y h hx ↦ ⟨hs.2 x y h hx.1, ht.2 x y h hx.2⟩⟩
    rintro ⟨x, hx, hx'⟩
    rw [compl_inter]
    exact (hs.1 ⟨x, hx⟩).union (ht.1 ⟨x, hx'⟩)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hu, hx⟩
      exact ((hs U hu).1 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hu))
    rintro x y h ⟨U, hu, hx⟩
    exact ⟨U, hu, (hs U hu).2 x y h hx⟩

private theorem op {U : Set Space} : IsOpen U ↔
    (U.Nonempty → Uᶜ.Finite) ∧ ∀ x y, x ∈ down y → x ∈ U → y ∈ U := Iff.rfl

private theorem closed (x : Space) : IsClosed (down x) := by
  refine isOpen_compl_iff.mp (op.mpr ⟨fun _ ↦ ?_, ?_⟩)
  · simpa only [compl_compl] using finite x
  exact fun y z h hy hz ↦ hy (lower hz h)

/-- The proper closed sets are finite, so all subsets are compact. -/
theorem noetherian : NoetherianSpace Space := by
  apply noetherianSpace_iff_isCompact.mpr
  intro A
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hu
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · exact ⟨∅, empty_subset _⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu ha)
  have hf : (A \ U i).Finite := ((op.mp (ho i)).1 ⟨a, hi⟩).subset (sdiff_subset_compl _ _)
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hu)
  classical
  refine ⟨insert i s, fun x hx ↦ ?_⟩
  by_cases h : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp (hs ⟨hx, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, he⟩

/-- The space is irreducible without a generic point, hence fails well-filteredness. -/
theorem not_wellFiltered : ¬ WellFilteredSpace Space := by
  intro h
  have := noetherian
  have hirr : IsIrreducible (univ : Set Space) := by
    refine ⟨univ_nonempty, fun U V hu hv hU hV ↦ ?_⟩
    rw [univ_inter] at hU hV ⊢
    have hf := ((op.mp hu).1 hU).union ((op.mp hv).1 hV)
    rw [← compl_inter] at hf
    exact hf.infinite_compl.nonempty.mono (by simp)
  obtain ⟨x, hx⟩ := (noetherian_wellFiltered_quasiSober (X := Space)).sober hirr isClosed_univ
  apply infinite_univ (α := Space)
  have hs : closure {x} ⊆ down x :=
    closure_minimal (singleton_subset_iff.mpr (self _)) (closed x)
  rw [show closure {x} = univ from hx] at hs
  exact (finite x).subset hs

/-- A vertex below an edge witnesses failure of T₁. -/
theorem not_t1 : ¬ T1Space Space := by
  intro h
  let e : Edge := ⟨((0, 0), (4, 0)), by decide, by simp⟩
  have ho := op.mp (isClosed_singleton (x := edge e)).isOpen_compl
  exact ho.2 (vertex (0, 0)) (edge e) (by simp [e, down]) (by simp) rfl

private theorem monotone (f : C(Space, Space)) {x y : Space} (h : x ∈ down y) :
    f x ∈ down (f y) := by
  by_contra hn
  have ho := op.mp ((closed (f y)).isOpen_compl.preimage f.continuous)
  exact ho.2 x y h hn (self _)

private theorem small_or_all (f : C(Space, Space)) (z : Space) :
    (f ⁻¹' down z).Finite ∨ ∀ x, f x ∈ down z := by
  by_cases h : ∀ x, f x ∈ down z
  · exact Or.inr h
  push Not at h
  obtain ⟨x, hx⟩ := h
  have ho := op.mp ((closed z).isOpen_compl.preimage f.continuous)
  simpa only [preimage_compl, compl_compl] using Or.inl (b := ∀ x, f x ∈ down z) (ho.1 ⟨x, hx⟩)

/-- If some fibre is infinite the map is constant off a finite set. -/
theorem almost_constant (f : C(Space, Space)) (z : Space)
    (h : (f ⁻¹' {z}).Infinite) : {x | f x ≠ z}.Finite := by
  have hall := (small_or_all f z).resolve_left fun hf ↦
    h (hf.subset (preimage_mono (singleton_subset_iff.mpr (self z))))
  have hf : (f ⁻¹' (down z \ {z})).Finite := by
    apply (finite z).sdiff.preimage'
    intro y hy
    have hn : z ∉ down y := by
      have hm := hy.1
      have hd : y ≠ z := hy.2
      cases z <;> cases y <;> simp_all only [down, mem_singleton_iff, mem_insert_iff,
        reduceCtorEq, false_or, not_false_eq_true]
    rcases small_or_all f y with hh | hh
    · exact hh.subset (preimage_mono (singleton_subset_iff.mpr (self y)))
    obtain ⟨x, hx⟩ := h.nonempty
    exact (hn ((show f x = z from hx) ▸ hh x)).elim
  exact hf.subset fun x hx ↦ ⟨hall x, hx⟩

private def Small (f : C(Space, Space)) : Prop := ∀ z, (f ⁻¹' {z}).Finite

private theorem vertex_image (f : C(Space, Space)) (h : Small f) (u : Vertex) :
    ∃ v, f (vertex u) = vertex v := by
  cases e : f (vertex u) with
  | vertex v => exact ⟨_, rfl⟩
  | edge b =>
    obtain ⟨j, hj⟩ := outgoing u.1
    let E (n : ℕ) : Edge := ⟨(u, (j, n + u.2 + 1)), hj, by split_ifs <;> simp <;> omega⟩
    have hi : Function.Injective (fun n ↦ edge (E n)) := by
      intro m n he
      have := congrArg (fun e : Edge ↦ e.val.2.2) (edge.inj he)
      change m + u.2 + 1 = n + u.2 + 1 at this
      omega
    exfalso
    apply infinite_range_of_injective hi
    apply (h (edge b)).subset
    rintro _ ⟨n, rfl⟩
    have hm := monotone f (x := vertex u) (y := edge (E n)) (by simp [down, E])
    rw [e] at hm
    change f (edge (E n)) = edge b
    generalize f (edge (E n)) = y at *
    cases y <;> simp only [down, mem_insert_iff, edge.injEq, reduceCtorEq, mem_singleton_iff,
      or_self, or_false] at hm ⊢
    exact hm.symm

private theorem incidence {u v : Vertex} {y : Space}
    (hu : vertex u ∈ down y) (hv : vertex v ∈ down y) :
    u = v ∨ Arrow u v ∨ Arrow v u := by
  cases y with
  | vertex w =>
    simp only [down, mem_singleton_iff, vertex.injEq] at hu hv
    exact Or.inl (hu.trans hv.symm)
  | edge e =>
    simp only [down, mem_insert_iff, reduceCtorEq, vertex.injEq, mem_singleton_iff,
      false_or] at hu hv
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inl e.property)
    · exact Or.inr (Or.inr e.property)
    exact Or.inl rfl

private theorem vertex_arrow (f : C(Space, Space)) (g : Vertex → Vertex)
    (hg : ∀ u, f (vertex u) = vertex (g u)) {u v : Vertex} (h : Arrow u v) :
    g u = g v ∨ Arrow (g u) (g v) ∨ Arrow (g v) (g u) := by
  let e : Edge := ⟨(u, v), h⟩
  exact incidence (y := f (edge e)) (by rw [← hg]; exact monotone f (by simp [down, e]))
    (by rw [← hg]; exact monotone f (by simp [down, e]))

private theorem recurring (f : C(Space, Space)) (h : Small f) (g : Vertex → Vertex)
    (hg : ∀ u, f (vertex u) = vertex (g u)) (i : Kind) :
    ∃ j, ∀ m, ∃ n, m < n ∧ (g (i, n)).1 = j ∧ m < (g (i, n)).2 := by
  obtain ⟨j, hj⟩ := Finite.exists_infinite_fiber (fun n ↦ (g (i, n)).1)
  refine ⟨j, fun m ↦ ?_⟩
  let B := (fun k ↦ vertex (j, k)) '' Iic m
  have hf : (f ⁻¹' B).Finite := ((finite_Iic m).image _).preimage' (fun z _ ↦ h z)
  have hi : Function.Injective (fun n ↦ vertex (i, n)) := by simp only [Function.Injective,
      vertex.injEq, Prod.mk.injEq, true_and, imp_self, implies_true]
  have hn := ((finite_Iic m).union (hf.preimage hi.injOn))
  have hne : {n | (g (i, n)).1 = j}.Infinite := infinite_coe_iff.mp hj
  obtain ⟨n, he, hm⟩ := not_subset.mp (fun hs ↦ hne (hn.subset hs))
  change (g (i, n)).1 = j at he
  refine ⟨n, lt_of_not_ge (fun hl ↦ hm (.inl hl)), he, lt_of_not_ge fun hl ↦ hm (.inr ?_)⟩
  exact ⟨(g (i, n)).2, hl, by rw [hg, ← he]⟩

private theorem preserves (f : C(Space, Space)) (h : Small f) (g : Vertex → Vertex)
    (hg : ∀ u, f (vertex u) = vertex (g u)) : ∀ i n, (g (i, n)).1 = i := by
  choose r hr using recurring f h g hg
  have step (i j : Kind) (hij : j ∈ row i) (n : ℕ) :
      r j ∈ row (g (i, n)).1 := by
    obtain ⟨m, hm, he, hm'⟩ := hr j (n + (g (i, n)).2 + 1)
    have ha : Arrow (i, n) (j, m) := ⟨hij, by split_ifs <;> simp <;> omega⟩
    rcases vertex_arrow f g hg ha with eq | hv | hv
    · rw [eq] at hm'
      omega
    · exact he ▸ hv.1
    have := hv.2
    split_ifs at this <;> omega
  have fix := rigid r (by
    intro i j hij
    obtain ⟨n, _, he, _⟩ := hr i 0
    rw [← he]
    exact step i j hij n)
  intro i n
  exact (antichain _ _ fun j hj ↦ by rw [← fix j]; exact step i j hj n).symm

private theorem shifted (f : C(Space, Space)) (h : Small f) :
    ∃ G : Kind → ℕ, ∀ i n, f (vertex (i, n)) =
      vertex (i, if n = 0 then G i else G 0 + n) := by
  choose g hg using vertex_image f h
  let a (i : Kind) (n : ℕ) := (g (i, n)).2
  have eq (i : Kind) (n : ℕ) : g (i, n) = (i, a i n) :=
    Prod.ext (preserves f h g hg i n) rfl
  have step (i j : Kind) (n m : ℕ) (ha : Arrow (i, n) (j, m)) :
      Arrow (i, a i n) (j, a j m) := by
    have hh := vertex_arrow f g hg ha
    rw [eq, eq] at hh
    rcases hh with he | hy | hy
    · have hie : i = j := congrArg Prod.fst he
      subst j
      exact (antisym i i ha.1 ha.1).elim
    · exact hy
    exact (antisym i j ha.1 hy.1).elim
  have shift (i : Kind) (n : ℕ) : a i (n + 1) = a 0 n + 1 := by
    have h₀ := (step 0 5 n (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₁ := (step 5 3 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₂ := (step 3 2 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₃ := (step 2 0 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₄ := (step 0 4 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₅ := (step 4 1 (n + 1) (n + 1) ⟨by simp only; decide, by simp⟩).2
    have h₆ := (step 1 0 (n + 1) n ⟨by simp only; decide, by simp⟩).2
    simp only [Fin.isValue, and_self, ↓reduceIte, zero_ne_one, Fin.reduceEq, add_zero,
        Order.add_one_le_iff, and_true, and_false, one_ne_zero] at h₀ h₁ h₂ h₃ h₄ h₅ h₆
    fin_cases i <;> norm_num <;> omega
  have hz (n : ℕ) : a 0 n = a 0 0 + n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [shift, ih, add_assoc]
  refine ⟨fun i ↦ a i 0, fun i n ↦ ?_⟩
  rw [hg, eq]
  cases n with
  | zero => simp only [↓reduceIte]
  | succ n => rw [shift, hz n, add_assoc]; simp only [Fin.isValue, Nat.add_eq_zero_iff,
      one_ne_zero, and_false, ↓reduceIte]

private theorem only_edge (u v : Vertex) (h : v.1 ∈ row u.1) (z : Space)
    (hu : vertex u ∈ down z) (hv : vertex v ∈ down z) :
    ∃ e : Edge, z = edge e ∧ e.val = (u, v) := by
  have hn : u ≠ v := by
    rintro rfl
    exact antisym _ _ h h
  cases z with
  | vertex w =>
    simp only [down, mem_singleton_iff, vertex.injEq] at hu hv
    exact (hn (hu.trans hv.symm)).elim
  | edge e =>
    simp only [down, mem_insert_iff, reduceCtorEq, vertex.injEq, mem_singleton_iff,
      false_or] at hu hv
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
    · exact (hn rfl).elim
    · exact ⟨e, rfl, rfl⟩
    · exact (antisym _ _ h e.property.1).elim
    exact (hn rfl).elim

private def imageOf (G : Kind → ℕ) (v : Vertex) : Vertex :=
  (v.1, if v.2 = 0 then G v.1 else G 0 + v.2)

private theorem on_edge (f : C(Space, Space)) (G : Kind → ℕ)
    (h : ∀ u, f (vertex u) = vertex (imageOf G u)) (e : Edge) :
    ∃ b : Edge, f (edge e) = edge b ∧ b.val = (imageOf G e.val.1, imageOf G e.val.2) := by
  apply only_edge (imageOf G e.val.1) (imageOf G e.val.2) e.property.1
  · rw [← h]
    exact monotone _ (by simp [down])
  rw [← h]
  exact monotone _ (by simp [down])

/-- An infinite-image self-map preserves types, shifts each positive index
by the same amount, and sends edges to the corresponding edges. -/
theorem infinite_image (f : C(Space, Space)) (h : (range f).Infinite) :
    ∃ g : Vertex → Vertex, (∀ u, f (vertex u) = vertex (g u)) ∧
      (∀ i, (g (i, 0)).1 = i) ∧ (∀ i n, g (i, n + 1) = (i, (g (0, 0)).2 + (n + 1))) ∧
      ∀ e : Edge, ∃ b : Edge, f (edge e) = edge b ∧ b.val = (g e.val.1, g e.val.2) := by
  have hs : Small f := by
    intro z
    have hf := (small_or_all f z).resolve_right fun hh ↦ h ((finite z).subset
      (range_subset_iff.mpr hh))
    exact hf.subset (preimage_mono (singleton_subset_iff.mpr (self z)))
  obtain ⟨G, hG⟩ := shifted f hs
  have he : ∀ u, f (vertex u) = vertex (imageOf G u) := fun u ↦ hG u.1 u.2
  exact ⟨_, he, fun _ ↦ rfl, fun _ _ ↦ by simp [imageOf], on_edge f G he⟩

private abbrev Code := (Kind → ℕ) ⊕ (Space × Finset (Space × Space))

private def Fits (f : C(Space, Space)) : Code → Prop
  | .inl G => ∀ u, f (vertex u) = vertex (imageOf G u)
  | .inr (z, S) => ∀ x y, (x, y) ∈ S ↔ f x = y ∧ y ≠ z

private theorem unique (c : Code) (f g : C(Space, Space)) (hf : Fits f c) (hg : Fits g c) :
    f = g := by
  ext x
  rcases c with G | ⟨z, S⟩
  · cases x with
    | vertex v => exact (hf v).trans (hg v).symm
    | edge e =>
      obtain ⟨a, ha, ea⟩ := on_edge f G hf e
      obtain ⟨b, hb, eb⟩ := on_edge g G hg e
      rw [ha, hb, show a = b from Subtype.ext (ea.trans eb.symm)]
  by_cases h : f x = z
  · by_contra he
    exact he ((hf _ _).mp ((hg _ _).mpr ⟨rfl, fun e ↦ he (h.trans e.symm)⟩)).1
  exact ((hg _ _).mp ((hf _ _).mpr ⟨rfl, h⟩)).1.symm

private theorem code (f : C(Space, Space)) : ∃ c, Fits f c := by
  classical
  by_cases h : Small f
  · obtain ⟨G, hG⟩ := shifted f h
    exact ⟨.inl G, fun u ↦ hG u.1 u.2⟩
  unfold Small at h
  push Not at h
  obtain ⟨z, hz⟩ := h
  let hf := (almost_constant f z hz).image (fun x ↦ (x, f x))
  refine ⟨.inr (z, hf.toFinset), fun x y ↦ ?_⟩
  rw [Finite.mem_toFinset]
  constructor
  · rintro ⟨a, ha, e⟩
    cases e
    exact ⟨rfl, ha⟩
  rintro ⟨rfl, hn⟩
  exact ⟨x, hn, rfl⟩

/-- The exceptional finite graphs and the six initial indices each give countably many codes. -/
theorem countableMaps : CountableEndomorphisms Space := by
  choose c hc using code
  refine ⟨Function.Injective.countable (f := c) fun f g he ↦ unique _ f g (hc f) ?_⟩
  rw [he]
  exact hc g

end TopologyByExample.IncidenceCycles

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.IndiscreteSums
section _Consolidated_007

/-!
# Sums of a point and of two-point indiscrete spaces

Two small finite spaces built as disjoint sums: the sum `Unit ⊕ WithTopology Bool ⊤` of a point and
the two-point indiscrete space, and the sum `WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤` of two
copies of the two-point indiscrete space. Neither is T₀, but both are R₀ (a sum of R₀ spaces is
R₀), so their Kolmogorov quotients are T₁; being finite, these quotients are discrete.

## Main statements

* `TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pointSum`: the Kolmogorov
  quotient of the sum of a point and the two-point indiscrete space is discrete.
* `TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pairSum`: the Kolmogorov
  quotient of the sum of two two-point indiscrete spaces is discrete.

## Tags

indiscrete space, disjoint sum, Kolmogorov quotient

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace IndiscreteSums

/-- The Kolmogorov quotient of a finite R₀ space is discrete: it is finite and T₁. -/
theorem discreteTopology_separationQuotient_of_finite (X : Type*) [TopologicalSpace X] [Finite X]
    [R0Space X] : DiscreteTopology (SeparationQuotient X) := by
  have : Finite (SeparationQuotient X) :=
    Finite.of_surjective _ SeparationQuotient.surjective_mk
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.2 inferInstance
  infer_instance

/-- The Kolmogorov quotient of the sum of a point and the two-point indiscrete space is
discrete. -/
theorem discreteTopology_separationQuotient_pointSum :
    DiscreteTopology (SeparationQuotient (Unit ⊕ WithTopology Bool ⊤)) :=
  discreteTopology_separationQuotient_of_finite _

/-- The Kolmogorov quotient of the sum of two two-point indiscrete spaces is discrete. -/
theorem discreteTopology_separationQuotient_pairSum :
    DiscreteTopology (SeparationQuotient (WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤)) :=
  discreteTopology_separationQuotient_of_finite _

end IndiscreteSums

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.MisraPart05
section _Consolidated_008

/-!
# Misra's spaces and related constructions (part 5)

Consolidated module combining the following components:
- `MisraSparseStageMaps`: Extending a continuous section from any finite sparse stage
- `MisraSparseDisconnectedness`: Total disconnectedness of the sparse Misra limit
- `MisraEnumeratedLimit`: Properties of the sparse limit with the countable-limit enumeration

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Extending a continuous section from any finite sparse stage -/

section
open Set Topology
namespace TopologyByExample.MisraSparse

variable {Y : Type*} [TopologicalSpace Y] (e : OmegaOne → OmegaOne)

/-- Extend a section from any stage through a finite number of later attachments. -/
noncomputable def futureSection {n m : ℕ} (h : n ≤ m)
    (f : MapSection Y e (layer e n)) : MapSection Y e (layer e m) :=
  Nat.leRecOn h (fun {_k} g ↦ g.next) f

@[simp] theorem futureSection_self (n : ℕ) (f : MapSection Y e (layer e n)) :
    futureSection e (le_refl n) f = f := Nat.leRecOn_self _

/-- One additional step takes the constant extension over each new copy. -/
theorem futureSection_succ {n m : ℕ} (h : n ≤ m) (f : MapSection Y e (layer e n)) :
    futureSection e (h.trans (Nat.le_succ m)) f = (futureSection e h f).next :=
  Nat.leRecOn_succ h _

/-- Values on old points are retained by the extended section. -/
theorem futureSection_step {n m : ℕ} (h : n ≤ m) (f : MapSection Y e (layer e n))
    (x : Stage e m) :
    (futureSection e (h.trans (Nat.le_succ m)) f).value (step e m x) =
      (futureSection e h f).value x := by
  rw [futureSection_succ e h]
  rfl

/-- Later sections and earlier pullbacks give a function at every stage. -/
noncomputable def sectionThread (n : ℕ) (f : MapSection Y e (layer e n)) (k : ℕ) :
    Stage e k → Y :=
  if h : n ≤ k then (futureSection e h f).value
  else f.value ∘ advance e (Nat.le_of_lt (Nat.lt_of_not_ge h))

/-- The section thread retains its starting function. -/
@[simp] theorem sectionThread_self (n : ℕ) (f : MapSection Y e (layer e n)) :
    sectionThread e n f n = f.value := by simp only [sectionThread, Std.le_refl, ↓reduceDIte,
        futureSection_self]

/-- The stage functions agree along every bonding map. -/
theorem sectionThread_step (n : ℕ) (f : MapSection Y e (layer e n)) (k : ℕ)
    (x : Stage e k) :
    sectionThread e n f (k + 1) (step e k x) = sectionThread e n f k x := by
  by_cases h : n ≤ k
  · rw [sectionThread, dite_eq_left (h.trans (Nat.le_succ k)),
      sectionThread, dite_eq_left h, futureSection_step e h]
  · by_cases h' : n ≤ k + 1
    · have he : n = k + 1 := by omega
      subst n
      rw [sectionThread_self, sectionThread, dite_eq_right h]
      change f.value (step e k x) = f.value (advance e _ x)
      congr 1
      exact ((advance_succ e (le_refl k) x).trans
        (congrArg (step e k) (advance_self e k x))).symm
    · rw [sectionThread, dite_eq_right h', sectionThread, dite_eq_right h]
      exact congrArg f.value (advance_succ_left e (by omega) x)

/-- Each stage function of a section thread is continuous. -/
theorem continuous_sectionThread (n : ℕ) (f : MapSection Y e (layer e n)) (k : ℕ) :
    Continuous (sectionThread e n f k) := by
  unfold sectionThread
  split_ifs with h
  · exact (futureSection e h f).continuous_value
  · exact f.continuous_value.comp (continuous_advance e _)

/-- Descend a section starting at an arbitrary finite stage to the whole sparse limit. -/
noncomputable def stageLimitMap (n : ℕ) (f : MapSection Y e (layer e n)) : Limit e → Y :=
  Quot.lift (fun p : Σ k, Stage e k ↦ sectionThread e n f p.1 p.2) (by
    intro a b h
    cases h with
    | step k x => exact (sectionThread_step e n f k x).symm)

/-- The descended map is continuous. -/
theorem continuous_stageLimitMap (n : ℕ) (f : MapSection Y e (layer e n)) :
    Continuous (stageLimitMap e n f) := by
  apply continuous_quot_lift
  exact continuous_sigma (continuous_sectionThread e n f)

/-- The descended map has the prescribed value on its starting stage. -/
theorem stageLimitMap_toLimit_self (n : ℕ) (f : MapSection Y e (layer e n)) (x : Stage e n) :
    stageLimitMap e n f (toLimit e n x) = f.value x := by
  change sectionThread e n f n x = f.value x
  rw [sectionThread_self]

end TopologyByExample.MisraSparse
end

/-! ## Total disconnectedness of the sparse Misra limit -/

section
open Set Topology
namespace TopologyByExample.MisraSparse
open MisraAttachment

/-- A new non-apex point is separated from the whole preceding stage by a continuous Boolean map. -/
theorem exists_new_separating_map (e : OmegaOne → OmegaOne) (he : Function.Injective e)
    (n : ℕ) (i : (layer e (n + 1)).Copies) (y : MisraE0)
    (hy : ∀ s, y ≠ MisraE0.apex s) :
    ∃ g : Limit e → Bool, Continuous g ∧
      g (toLimit e (n + 1) ((layer e (n + 1)).copyMap i y)) = true ∧
      ∀ x : Stage e n, g (toLimit e n x) = false := by
  classical
  obtain ⟨U, hU, hyU, ha, hpair⟩ := exists_invariant_neighbourhood e he y hy
  let t := attachment e (layer e n)
  let P := singlePatch t i U ha
  have hP : IsClopen P.set := isClopen_singlePatch t i hU ha
  let f : MapSection Bool e (layer e (n + 1)) := {
    value := P.set.boolIndicator
    continuous_value := (continuous_boolIndicator_iff_isClopen P.set).2 hP
    agrees := by
      intro j
      change P.set.boolIndicator (copy t j.1 (printedTargets e j.2 false)) =
        P.set.boolIndicator (copy t j.1 (printedTargets e j.2 true))
      change (if printedTargets e j.2 false ∈ P.fresh j.1 then true else false) =
        (if printedTargets e j.2 true ∈ P.fresh j.1 then true else false)
      change (if printedTargets e j.2 false ∈
          (if (j.1 : (layer e n).Copies × Edge) = i then U else ∅) then true else false) =
        (if printedTargets e j.2 true ∈
          (if (j.1 : (layer e n).Copies × Edge) = i then U else ∅) then true else false)
      by_cases hj : (j.1 : (layer e n).Copies × Edge) = i
      · simp only [hj, ite_true, hpair j.2]
      · simp only [hj, ite_false, notMem_empty] }
  refine ⟨stageLimitMap e (n + 1) f, continuous_stageLimitMap e (n + 1) f, ?_, ?_⟩
  · rw [stageLimitMap_toLimit_self]
    change P.set.boolIndicator (copy t i y) = true
    apply (P.set.mem_iff_boolIndicator _).1
    change y ∈ (if (i : (layer e n).Copies × Edge) = i then U else ∅)
    simpa only [ite_true] using hyU
  · intro x
    rw [toLimit_step e n x, stageLimitMap_toLimit_self]
    change P.set.boolIndicator (base t x) = false
    apply (P.set.notMem_iff_boolIndicator _).1
    exact notMem_empty x

/-- A preconnected subset meeting a finite stage cannot contain points born later. -/
theorem isPreconnected_subset_stage (e : OmegaOne → OmegaOne) (he : Function.Injective e)
    {C : Set (Limit e)} (hC : IsPreconnected C) (n : ℕ) (x : Stage e n)
    (hx : toLimit e n x ∈ C) : C ⊆ range (toLimit e n) := by
  intro z hz
  rcases old_or_later_birth e n z with ⟨a, rfl⟩ | ⟨k, hk, i, y, hy, rfl⟩
  · exact mem_range_self _
  · cases k with
    | zero => omega
    | succ k =>
      obtain ⟨g, hg, hnew, hold⟩ := exists_new_separating_map e he k i y hy
      have hnx : n ≤ k := by omega
      have hfalse : g (toLimit e n x) = false := by
        rw [← toLimit_advance e hnx x]
        exact hold _
      have hconst := (hC.image g hg.continuousOn).subsingleton
        ⟨toLimit e n x, hx, rfl⟩
        ⟨toLimit e (k + 1) ((layer e (k + 1)).copyMap i y), hz, rfl⟩
      rw [hfalse, hnew] at hconst
      cases hconst

/-- Sparse limits with injective enumeration parameter are totally disconnected. -/
theorem totallyDisconnectedSpace (e : OmegaOne → OmegaOne) (he : Function.Injective e) :
    TotallyDisconnectedSpace (Limit e) := by
  constructor
  intro C _ hC
  rcases C.eq_empty_or_nonempty with h | ⟨z, hz⟩
  · subst C
    exact subsingleton_empty
  · obtain ⟨⟨n, x⟩, rfl⟩ := Quot.exists_rep z
    have hsub := isPreconnected_subset_stage e he hC n x hz
    exact ((isEmbedding_toLimit e n).isTotallyDisconnected_range.2 inferInstance) C hsub hC

end TopologyByExample.MisraSparse
end

/-! ## Properties of the sparse limit with the countable-limit enumeration -/

section
open Set Cardinal Topology

namespace TopologyByExample.MisraSparse.EnumeratedLimit

instance : TotallyDisconnectedSpace EnumeratedLimit :=
  MisraSparse.totallyDisconnectedSpace limitEnumeration injective_limitEnumeration

instance : Nonempty EnumeratedLimit := ⟨toLimit limitEnumeration 0 (MisraE0.apex false)⟩

/-- The enumerated sparse limit has cardinality aleph one. -/
theorem cardinality : #EnumeratedLimit = aleph 1 := cardinality_limit limitEnumeration

/-- The enumerated sparse limit is not Urysohn. -/
theorem not_t25Space : ¬T25Space EnumeratedLimit :=
  MisraSparse.not_t25Space limitEnumeration

/-- The enumerated sparse limit is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace EnumeratedLimit :=
  MisraSparse.not_countablyParacompactSpace limitEnumeration

/-- The enumerated sparse limit is not countably compact. -/
theorem not_countablyCompactSpace : ¬CountablyCompactSpace EnumeratedLimit :=
  MisraSparse.not_countablyCompactSpace limitEnumeration

/-- The enumerated sparse limit fails the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set EnumeratedLimit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  MisraSparse.not_countableChainCondition limitEnumeration

/-- The enumerated sparse limit is meagre. -/
theorem isMeagre_univ : IsMeagre (univ : Set EnumeratedLimit) :=
  MisraSparse.isMeagre_univ limitEnumeration

/-- The enumerated sparse limit is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace EnumeratedLimit :=
  MisraSparse.not_pseudocompactSpace limitEnumeration injective_limitEnumeration

/-- The enumerated sparse limit is not connected. -/
theorem not_connectedSpace : ¬ConnectedSpace EnumeratedLimit := not_connectedSpace_enumerated

/-- The enumerated sparse limit is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace EnumeratedLimit :=
  MisraSparse.not_locallyConnectedSpace limitEnumeration

/-- Each finite stage is a closed subspace of the concrete limit. -/
theorem closed_stage (n : ℕ) : IsClosedEmbedding (toLimit limitEnumeration n) :=
  isClosedEmbedding_toLimit limitEnumeration n

/-- Every finite stage image is nowhere dense in the concrete limit. -/
theorem nowhere_dense_stage (n : ℕ) : IsNowhereDense (range (toLimit limitEnumeration n)) :=
  isNowhereDense_range_toLimit limitEnumeration n

/-- A continuous real function on the concrete limit takes every natural-number value. -/
theorem unbounded_map : ∃ g : EnumeratedLimit → ℝ, Continuous g ∧ ∀ n : ℕ, ∃ x, g x = n :=
  exists_unbounded_map limitEnumeration injective_limitEnumeration

/-- Every open neighbourhood in the concrete limit contains a regular-open neighbourhood. -/
theorem regularOpen_neighbourhood {O : Set EnumeratedLimit} (hO : IsOpen O)
    {z : EnumeratedLimit} (hz : z ∈ O) :
    ∃ V : Set EnumeratedLimit, IsRegularOpen V ∧ z ∈ V ∧ V ⊆ O :=
  exists_regularOpen_neighbourhood limitEnumeration hO hz

/-- A preconnected subset meeting a finite stage lies entirely in that stage. -/
theorem preconnected_subset_stage {C : Set EnumeratedLimit} (hC : IsPreconnected C)
    (n : ℕ) (x : Stage limitEnumeration n) (hx : toLimit limitEnumeration n x ∈ C) :
    C ⊆ range (toLimit limitEnumeration n) :=
  isPreconnected_subset_stage limitEnumeration injective_limitEnumeration hC n x hx

end TopologyByExample.MisraSparse.EnumeratedLimit
end

end
end _Consolidated_008

-- Source: TopologyByExample.Spaces.SpineOfTwoEndedQuadrants
section _Consolidated_009

/-!
# Spine of two-ended quadrants

Copies `Q_k` (`k : ℕ`) of the two-ended quadrant `TwoEndedQuadrant`, with the origin of `Q_k`
attached to `1 / (k + 1)` on the unit interval `I = [0, 1]`, shrinking to `0`.

This space is embedded-arc connected and semi-Hausdorff, while failing local Hausdorffness (at `0`)
and unique sequential limits (in each `Q_k`).

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped NNReal unitInterval

namespace TopologyByExample

/-- The spine of two-ended quadrants: the unit interval `I` with a copy of
`TwoEndedQuadrant \ {pt (0, 0)}` attached at each `1 / (k + 1)`. -/
inductive SpineOfQuadrants : Type
  /-- A point on the spine `I = [0, 1]`. -/
  | spine : I → SpineOfQuadrants
  /-- A non-origin point in the `k`-th attached copy of `TwoEndedQuadrant`. -/
  | branch : ℕ → {q : TwoEndedQuadrant // q ≠ TwoEndedQuadrant.pt (0, 0)} → SpineOfQuadrants

namespace SpineOfQuadrants

instance : Nonempty SpineOfQuadrants := ⟨spine 0⟩

/-- The attachment point `1 / (k + 1) ∈ I` of the `k`-th quadrant copy. -/
noncomputable def attachPt (k : ℕ) : I :=
  ⟨1 / ((k : ℝ) + 1), by positivity, by
    rw [div_le_one (by positivity)]
    linarith [Nat.cast_nonneg (α := ℝ) k]⟩

theorem attachPt_pos (k : ℕ) : 0 < (attachPt k : ℝ) := by
  change 0 < 1 / ((k : ℝ) + 1)
  positivity

theorem attachPt_injective : Function.Injective attachPt := by
  intro j k h
  have h1 : (1 : ℝ) / ((j : ℝ) + 1) = 1 / ((k : ℝ) + 1) := congrArg Subtype.val h
  have h2 : (j : ℝ) = (k : ℝ) := by
    have hj : (j : ℝ) + 1 ≠ 0 := by positivity
    have hk : (k : ℝ) + 1 ≠ 0 := by positivity
    rw [div_eq_div_iff hj hk] at h1
    linarith
  exact Nat.cast_injective h2

/-- Embedding of the `k`-th copy of `TwoEndedQuadrant` into `SpineOfQuadrants`, sending `pt (0, 0)`
to `spine (attachPt k)`. -/
noncomputable def embedQ (k : ℕ) (q : TwoEndedQuadrant) : SpineOfQuadrants := by
  classical
  exact if h : q = TwoEndedQuadrant.pt (0, 0) then spine (attachPt k)
  else branch k ⟨q, h⟩

theorem embedQ_origin (k : ℕ) : embedQ k (TwoEndedQuadrant.pt (0, 0)) = spine (attachPt k) := by
  classical
  simp only [embedQ, ↓reduceDIte]

theorem embedQ_of_ne (k : ℕ) {q : TwoEndedQuadrant} (hq : q ≠ TwoEndedQuadrant.pt (0, 0)) :
    embedQ k q = branch k ⟨q, hq⟩ := by
  classical
  simp only [embedQ, hq, ↓reduceDIte, ne_eq]

theorem embedQ_injective (k : ℕ) : Function.Injective (embedQ k) := by
  intro q₁ q₂ h
  by_cases h1 : q₁ = TwoEndedQuadrant.pt (0, 0) <;>
    by_cases h2 : q₂ = TwoEndedQuadrant.pt (0, 0)
  · exact h1.trans h2.symm
  · rw [h1, embedQ_origin, embedQ_of_ne k h2] at h; cases h
  · rw [embedQ_of_ne k h1, h2, embedQ_origin] at h; cases h
  · rw [embedQ_of_ne k h1, embedQ_of_ne k h2] at h
    injection h with _ hsub
    exact congrArg Subtype.val hsub

theorem embedQ_ne_of_ne_idx {j k : ℕ} (hjk : j ≠ k) (q₁ q₂ : TwoEndedQuadrant) :
    embedQ j q₁ ≠ embedQ k q₂ := by
  intro h
  by_cases h1 : q₁ = TwoEndedQuadrant.pt (0, 0) <;>
    by_cases h2 : q₂ = TwoEndedQuadrant.pt (0, 0)
  · rw [h1, h2, embedQ_origin, embedQ_origin] at h
    injection h with hat
    exact hjk (attachPt_injective hat)
  · rw [h1, embedQ_origin, embedQ_of_ne k h2] at h; cases h
  · rw [embedQ_of_ne j h1, h2, embedQ_origin] at h; cases h
  · rw [embedQ_of_ne j h1, embedQ_of_ne k h2] at h
    injection h with hEq _
    exact hjk hEq

/-- Projection onto the spine `I`, collapsing the `k`-th quadrant onto `attachPt k`. -/
noncomputable def proj : SpineOfQuadrants → I
  | spine t => t
  | branch k _ => attachPt k

theorem proj_embedQ (k : ℕ) (q : TwoEndedQuadrant) : proj (embedQ k q) = attachPt k := by
  by_cases h : q = TwoEndedQuadrant.pt (0, 0)
  · rw [h, embedQ_origin]; rfl
  · rw [embedQ_of_ne k h]; rfl

/-- Topology on `SpineOfQuadrants`: open traces on `I` and each `Q_k`, and every open neighbourhood
of `spine 0` contains `[0, ε)` and all `Q_k` with `attachPt k < ε` for some `ε > 0`. -/
instance : TopologicalSpace SpineOfQuadrants where
  IsOpen U :=
    IsOpen (spine ⁻¹' U) ∧
      (∀ k : ℕ, IsOpen (embedQ k ⁻¹' U)) ∧
      (spine 0 ∈ U → ∃ ε : ℝ, 0 < ε ∧
        (∀ t : I, (t : ℝ) < ε → spine t ∈ U) ∧
        (∀ k : ℕ, (attachPt k : ℝ) < ε → ∀ q : TwoEndedQuadrant, embedQ k q ∈ U))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ,
    fun _ ↦ ⟨1, zero_lt_one, fun _ _ ↦ mem_univ _, fun _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun k ↦ (hU.2.1 k).inter (hV.2.1 k), fun ⟨h0U, h0V⟩ ↦ ?_⟩
    obtain ⟨ε₁, hε₁, hs₁, hq₁⟩ := hU.2.2 h0U
    obtain ⟨ε₂, hε₂, hs₂, hq₂⟩ := hV.2.2 h0V
    refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂,
      fun t ht ↦ ⟨hs₁ t (lt_of_lt_of_le ht (min_le_left _ _)),
        hs₂ t (lt_of_lt_of_le ht (min_le_right _ _))⟩,
      fun k hk q ↦ ⟨hq₁ k (lt_of_lt_of_le hk (min_le_left _ _)) q,
        hq₂ k (lt_of_lt_of_le hk (min_le_right _ _)) q⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun k ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).2.1 k
    · rintro ⟨U, hUS, h0U⟩
      obtain ⟨ε, hε, hs, hq⟩ := (hS U hUS).2.2 h0U
      exact ⟨ε, hε, fun t ht ↦ ⟨U, hUS, hs t ht⟩, fun k hk q ↦ ⟨U, hUS, hq k hk q⟩⟩

theorem isOpen_iff {U : Set SpineOfQuadrants} :
    IsOpen U ↔
      IsOpen (spine ⁻¹' U) ∧
        (∀ k : ℕ, IsOpen (embedQ k ⁻¹' U)) ∧
        (spine 0 ∈ U → ∃ ε : ℝ, 0 < ε ∧
          (∀ t : I, (t : ℝ) < ε → spine t ∈ U) ∧
          (∀ k : ℕ, (attachPt k : ℝ) < ε → ∀ q : TwoEndedQuadrant, embedQ k q ∈ U)) :=
  Iff.rfl

/-- The projection `proj : SpineOfQuadrants → I` is continuous. -/
theorem continuous_proj : Continuous proj := by
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff]
  refine ⟨hU, fun k ↦ ?_, fun h0 ↦ ?_⟩
  · by_cases hk : attachPt k ∈ U
    · have heq : embedQ k ⁻¹' (proj ⁻¹' U) = univ := by
        ext q; simp only [mem_preimage, proj_embedQ, hk, mem_univ]
      rw [heq]; exact isOpen_univ
    · have heq : embedQ k ⁻¹' (proj ⁻¹' U) = ∅ := by
        ext q; simp only [mem_preimage, proj_embedQ, hk, mem_empty_iff_false]
      rw [heq]; exact isOpen_empty
  · have h0U : (0 : I) ∈ U := h0
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU 0 h0U
    refine ⟨ε, hε, fun t ht ↦ ?_, fun k hk q ↦ ?_⟩
    · change t ∈ U
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
        abs_of_nonneg t.property.1]
      exact ht
    · change proj (embedQ k q) ∈ U
      rw [proj_embedQ]
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
        abs_of_nonneg (attachPt k).property.1]
      exact hk

/-- The inclusion of the spine `I` is a closed embedding. -/
theorem isClosedEmbedding_spine : IsClosedEmbedding spine := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap ?_ (fun _ _ h ↦ by injection h) ?_
  · rw [continuous_def]
    exact fun U hU ↦ (isOpen_iff.mp hU).1
  · intro F hF
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, fun k ↦ ?_, fun h0 ↦ ?_⟩
    · have heq : spine ⁻¹' (spine '' F)ᶜ = Fᶜ := by
        rw [preimage_compl, preimage_image_eq _ (fun _ _ h ↦ by injection h)]
      rw [heq]
      exact hF.isOpen_compl
    · by_cases hk : attachPt k ∈ F
      · have heq : embedQ k ⁻¹' (spine '' F)ᶜ =
            ({TwoEndedQuadrant.pt (0, 0)} : Set TwoEndedQuadrant)ᶜ := by
          ext q
          by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
          · subst hq; simp only [preimage_compl, mem_compl_iff, mem_preimage, embedQ_origin,
              mem_image, spine.injEq, exists_eq_right, hk, not_true_eq_false, mem_singleton_iff]
          · simp only [preimage_compl, mem_compl_iff, mem_preimage, embedQ_of_ne k hq, ne_eq,
              mem_image, reduceCtorEq, and_false, exists_const, not_false_eq_true,
              mem_singleton_iff, hq]
        rw [heq]
        exact isClosed_singleton.isOpen_compl
      · have heq : embedQ k ⁻¹' (spine '' F)ᶜ = univ := by
          ext q
          by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
          · subst hq; simp only [preimage_compl, mem_compl_iff, mem_preimage, embedQ_origin,
              mem_image, spine.injEq, exists_eq_right, hk, not_false_eq_true, mem_univ]
          · simp only [preimage_compl, mem_compl_iff, mem_preimage, embedQ_of_ne k hq, ne_eq,
              mem_image, reduceCtorEq, and_false, exists_const, not_false_eq_true, mem_univ]
        rw [heq]
        exact isOpen_univ
    · have h0F : (0 : I) ∈ Fᶜ := fun h ↦ h0 ⟨0, h, rfl⟩
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hF.isOpen_compl 0 h0F
      refine ⟨ε, hε, fun t ht hmem ↦ ?_, fun k hk q hmem ↦ ?_⟩
      · obtain ⟨t', ht'F, hEq⟩ := hmem
        injection hEq with ht'
        rw [ht'] at ht'F
        have hdist : dist t 0 < ε := by
          rw [Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero, abs_of_nonneg t.property.1]
          exact ht
        exact hball hdist ht'F
      · obtain ⟨t', ht'F, hEq⟩ := hmem
        by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
        · subst hq
          rw [embedQ_origin] at hEq
          injection hEq with ht'
          subst ht'
          have hdist : dist (attachPt k) 0 < ε := by
            rw [Subtype.dist_eq, Real.dist_eq, Set.Icc.coe_zero, sub_zero,
              abs_of_nonneg (attachPt k).property.1]
            exact hk
          exact hball hdist ht'F
        · rw [embedQ_of_ne k hq] at hEq
          cases hEq

/-- The inclusion `embedQ k` of each two-ended quadrant copy is a closed embedding. -/
theorem isClosedEmbedding_embedQ (k : ℕ) : IsClosedEmbedding (embedQ k) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap ?_ (embedQ_injective k) ?_
  · rw [continuous_def]
    exact fun U hU ↦ (isOpen_iff.mp hU).2.1 k
  · intro F hF
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, fun j ↦ ?_, fun _ ↦ ?_⟩
    · by_cases h0 : TwoEndedQuadrant.pt (0, 0) ∈ F
      · have heq : spine ⁻¹' (embedQ k '' F)ᶜ = ({attachPt k} : Set I)ᶜ := by
          ext t
          simp only [mem_preimage, mem_compl_iff, mem_image, mem_singleton_iff]
          constructor
          · intro h ht
            subst ht
            exact h ⟨TwoEndedQuadrant.pt (0, 0), h0, embedQ_origin k⟩
          · rintro ht ⟨q, hqF, hEq⟩
            by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
            · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'; exact ht hEq'.symm
            · rw [embedQ_of_ne k hq] at hEq; cases hEq
        rw [heq]
        exact isClosed_singleton.isOpen_compl
      · have heq : spine ⁻¹' (embedQ k '' F)ᶜ = univ := by
          ext t
          simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
          rintro ⟨q, hqF, hEq⟩
          by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
          · subst hq; exact h0 hqF
          · rw [embedQ_of_ne k hq] at hEq; cases hEq
        rw [heq]
        exact isOpen_univ
    · by_cases hjk : j = k
      · subst hjk
        have heq : embedQ j ⁻¹' (embedQ j '' F)ᶜ = Fᶜ := by
          rw [preimage_compl, preimage_image_eq _ (embedQ_injective j)]
        rw [heq]
        exact hF.isOpen_compl
      · have heq : embedQ j ⁻¹' (embedQ k '' F)ᶜ = univ := by
          ext q
          simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
          rintro ⟨q', _, hEq⟩
          exact embedQ_ne_of_ne_idx hjk q q' hEq.symm
        rw [heq]
        exact isOpen_univ
    · refine ⟨(attachPt k : ℝ), attachPt_pos k, fun t ht hmem ↦ ?_, fun j hj q hmem ↦ ?_⟩
      · obtain ⟨q, _, hEq⟩ := hmem
        by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
        · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'
          exact lt_irrefl _ (hEq' ▸ ht)
        · rw [embedQ_of_ne k hq] at hEq; cases hEq
      · obtain ⟨q', _, hEq⟩ := hmem
        have hjk : j ≠ k := fun h ↦ lt_irrefl _ (h ▸ hj)
        exact embedQ_ne_of_ne_idx hjk q q' hEq.symm

/-- Pushing forward an open subset of `TwoEndedQuadrant` not containing the origin gives an open
subset of `SpineOfQuadrants`. -/
theorem isOpen_embedQ_image_of_notMem {k : ℕ} {U : Set TwoEndedQuadrant}
    (hU : IsOpen U) (h0 : TwoEndedQuadrant.pt (0, 0) ∉ U) : IsOpen (embedQ k '' U) := by
  rw [isOpen_iff]
  refine ⟨?_, fun j ↦ ?_, ?_⟩
  · have heq : spine ⁻¹' (embedQ k '' U) = ∅ := by
      ext t
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
      rintro ⟨q, hqU, hEq⟩
      by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
      · subst hq; exact h0 hqU
      · rw [embedQ_of_ne k hq] at hEq; cases hEq
    rw [heq]
    exact isOpen_empty
  · by_cases hjk : j = k
    · subst hjk
      rw [preimage_image_eq _ (embedQ_injective j)]
      exact hU
    · have heq : embedQ j ⁻¹' (embedQ k '' U) = ∅ := by
        ext q
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
        rintro ⟨q', _, hEq⟩
        exact embedQ_ne_of_ne_idx hjk q q' hEq.symm
      rw [heq]
      exact isOpen_empty
  · rintro ⟨q, hqU, hEq⟩
    by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
    · subst hq; exact False.elim (h0 hqU)
    · rw [embedQ_of_ne k hq] at hEq; cases hEq

/-! ### Failure of unique sequential limits -/

/-- The spine of two-ended quadrants does not have unique sequential limits, as `Q_0` embeds into
it. -/
theorem not_uniqueSequentialLimitsSpace : ¬ UniqueSequentialLimitsSpace SpineOfQuadrants := by
  intro h
  have hQ : UniqueSequentialLimitsSpace TwoEndedQuadrant := by
    refine ⟨fun {u a b} ha hb ↦ ?_⟩
    have ha' := ((isClosedEmbedding_embedQ 0).continuous.tendsto a).comp ha
    have hb' := ((isClosedEmbedding_embedQ 0).continuous.tendsto b).comp hb
    exact embedQ_injective 0 (h.eq_of_tendsto ha' hb')
  exact TwoEndedQuadrant.not_uniqueSequentialLimitsSpace hQ

/-! ### Failure of local Hausdorffness -/

/-- Every neighbourhood of `spine 0` contains a full copy `Q_k`, hence an inseparable pair, so the
space is not locally Hausdorff. -/
theorem not_locallyHausdorffSpace : ¬ LocallyHausdorffSpace SpineOfQuadrants := by
  intro h
  obtain ⟨S, hS_nhds, hS_t2⟩ := h.out (spine 0)
  obtain ⟨U, hUS, hUopen, h0U⟩ := mem_nhds_iff.mp hS_nhds
  obtain ⟨ε, hε, -, hq⟩ := (isOpen_iff.mp hUopen).2.2 h0U
  obtain ⟨k, hk⟩ := exists_nat_gt (1 / ε)
  have hattach : (attachPt k : ℝ) < ε := by
    change 1 / ((k : ℝ) + 1) < ε
    rw [div_lt_iff₀ (by positivity)]
    have hk' : 1 < (k : ℝ) * ε := (div_lt_iff₀ hε).mp hk
    nlinarith
  have hQsub : ∀ q : TwoEndedQuadrant, embedQ k q ∈ S := fun q ↦ hUS (hq k hattach q)
  let c : S := ⟨embedQ k TwoEndedQuadrant.colEnd, hQsub _⟩
  let r : S := ⟨embedQ k TwoEndedQuadrant.rowEnd, hQsub _⟩
  have hne : c ≠ r := fun hEq ↦ by
    have h1 := embedQ_injective k (congrArg Subtype.val hEq)
    cases h1
  let : T2Space S := hS_t2
  obtain ⟨V₁, V₂, hV₁, hV₂, hcV₁, hrV₂, hdisj⟩ := t2_separation hne
  obtain ⟨W₁, hW₁, rfl⟩ := isOpen_induced_iff.mp hV₁
  obtain ⟨W₂, hW₂, rfl⟩ := isOpen_induced_iff.mp hV₂
  have hW₁' : IsOpen (embedQ k ⁻¹' W₁) := (isOpen_iff.mp hW₁).2.1 k
  have hW₂' : IsOpen (embedQ k ⁻¹' W₂) := (isOpen_iff.mp hW₂).2.1 k
  obtain ⟨N₁, hN₁⟩ := (TwoEndedQuadrant.isOpen_iff.mp hW₁').2.1 hcV₁
  obtain ⟨N₂, hN₂⟩ := (TwoEndedQuadrant.isOpen_iff.mp hW₂').2.2 hrV₂
  let p : ℝ≥0 × ℝ≥0 := (N₁ + 1, N₂ + 1)
  have hp1 : embedQ k (TwoEndedQuadrant.pt p) ∈ W₁ := hN₁ p (lt_add_one N₁)
  have hp2 : embedQ k (TwoEndedQuadrant.pt p) ∈ W₂ := hN₂ p (lt_add_one N₂)
  exact disjoint_left.mp hdisj
    (show (⟨embedQ k (TwoEndedQuadrant.pt p), hQsub _⟩ : S) ∈ Subtype.val ⁻¹' W₁ from hp1)
    (show (⟨embedQ k (TwoEndedQuadrant.pt p), hQsub _⟩ : S) ∈ Subtype.val ⁻¹' W₂ from hp2)

/-! ### Semi-Hausdorffness -/

/-- An open set around `spine (attachPt k)` built from an open neighbourhood `U` of `pt (0, 0)` in
`TwoEndedQuadrant` and a small open interval around `attachPt k` avoiding `0` and all other
`attachPt j`. -/
private theorem exists_open_around_origin (k : ℕ) {U : Set TwoEndedQuadrant}
    (hU : IsOpen U) (h0 : TwoEndedQuadrant.pt (0, 0) ∈ U) :
    ∃ W : Set SpineOfQuadrants, IsOpen W ∧ spine (attachPt k) ∈ W ∧
      embedQ k ⁻¹' W = U ∧ ∀ x ∈ W, proj x = attachPt k → x ∈ embedQ k '' U := by
  let δ : ℝ := 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2))
  have hδpos : 0 < δ := by positivity
  let J : Set I := {t : I | |(t : ℝ) - (attachPt k : ℝ)| < δ}
  have hJopen : IsOpen J :=
    isOpen_lt (continuous_abs.comp (continuous_subtypeVal.sub continuous_const)) continuous_const
  have hJ_mem : attachPt k ∈ J := by simp only [mem_ofPred_eq, sub_self, abs_zero, hδpos, J]
  have hJ_not_zero : (0 : I) ∉ J := by
    simp only [J, mem_ofPred_eq, Set.Icc.coe_zero, zero_sub, abs_neg,
      abs_of_pos (attachPt_pos k), not_lt]
    change 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) ≤ 1 / ((k : ℝ) + 1)
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [Nat.cast_nonneg (α := ℝ) k]
  have hJ_only_k : ∀ j : ℕ, attachPt j ∈ J → j = k := by
    intro j hj
    by_contra hne
    have hdiff : δ ≤ |(attachPt j : ℝ) - (attachPt k : ℝ)| := by
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have hle : (j : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast hlt
        have hpos : 0 < (attachPt j : ℝ) - (attachPt k : ℝ) := by
          change 0 < 1 / ((j : ℝ) + 1) - 1 / ((k : ℝ) + 1)
          rw [sub_pos, div_lt_div_iff₀ (by positivity) (by positivity)]
          linarith
        rw [abs_of_pos hpos]
        change 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) ≤ 1 / ((j : ℝ) + 1) - 1 / ((k : ℝ) + 1)
        have hsub : 1 / ((j : ℝ) + 1) - 1 / ((k : ℝ) + 1) =
            ((k : ℝ) - (j : ℝ)) / (((j : ℝ) + 1) * ((k : ℝ) + 1)) := by
          field_simp; ring
        rw [hsub, div_le_div_iff₀ (by positivity) (by positivity)]
        have hk1 : (1 : ℝ) ≤ (k : ℝ) - (j : ℝ) := by linarith
        have hj0 : (0 : ℝ) ≤ (j : ℝ) := Nat.cast_nonneg j
        have hk0 : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
        have hjk : (j : ℝ) + 1 ≤ (k : ℝ) + 2 := by linarith
        have h1 : ((j : ℝ) + 1) * ((k : ℝ) + 1) ≤ (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) := by
          nlinarith
        have h2 : 2 * ((k : ℝ) + 1) * ((k : ℝ) + 2) ≤
            ((k : ℝ) - (j : ℝ)) * (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) := by
          exact le_mul_of_one_le_left (by positivity) hk1
        linarith
      · have hle : (k : ℝ) + 1 ≤ (j : ℝ) := by exact_mod_cast hgt
        have hpos : 0 < (attachPt k : ℝ) - (attachPt j : ℝ) := by
          change 0 < 1 / ((k : ℝ) + 1) - 1 / ((j : ℝ) + 1)
          rw [sub_pos, div_lt_div_iff₀ (by positivity) (by positivity)]
          linarith
        rw [abs_sub_comm, abs_of_pos hpos]
        change 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) ≤ 1 / ((k : ℝ) + 1) - 1 / ((j : ℝ) + 1)
        have h1 : 1 / ((j : ℝ) + 1) ≤ 1 / ((k : ℝ) + 2) := by
          rw [div_le_div_iff₀ (by positivity) (by positivity)]
          linarith
        have h2 : 1 / ((k : ℝ) + 1) - 1 / ((k : ℝ) + 2) =
            1 / (((k : ℝ) + 1) * ((k : ℝ) + 2)) := by
          field_simp; ring
        have h3 : 1 / (2 * ((k : ℝ) + 1) * ((k : ℝ) + 2)) ≤
            1 / (((k : ℝ) + 1) * ((k : ℝ) + 2)) := by
          rw [div_le_div_iff₀ (by positivity) (by positivity)]
          nlinarith [Nat.cast_nonneg (α := ℝ) k]
        linarith
    exact not_lt_of_ge hdiff hj
  let W : Set SpineOfQuadrants := (embedQ k '' U) ∪ (spine '' J)
  refine ⟨W, ?_, Or.inr ⟨attachPt k, hJ_mem, rfl⟩, ?_, ?_⟩
  · rw [isOpen_iff]
    refine ⟨?_, fun j ↦ ?_, ?_⟩
    · have heq : spine ⁻¹' W = J := by
        ext t
        simp only [W, mem_preimage, mem_union, mem_image]
        constructor
        · rintro (⟨q, hqU, hEq⟩ | ⟨t', ht'J, hEq⟩)
          · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
            · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'; exact hEq' ▸ hJ_mem
            · rw [embedQ_of_ne k hq] at hEq; cases hEq
          · injection hEq with hEq'; exact hEq' ▸ ht'J
        · intro ht; exact Or.inr ⟨t, ht, rfl⟩
      rw [heq]; exact hJopen
    · by_cases hjk : j = k
      · subst hjk
        have heq : embedQ j ⁻¹' W = U := by
          ext q
          simp only [W, mem_preimage, mem_union, mem_image]
          constructor
          · rintro (⟨q', hq'U, hEq⟩ | ⟨t, _, hEq⟩)
            · exact embedQ_injective j hEq ▸ hq'U
            · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
              · subst hq; exact h0
              · rw [embedQ_of_ne j hq] at hEq; cases hEq
          · intro hqU; exact Or.inl ⟨q, hqU, rfl⟩
        rw [heq]; exact hU
      · have heq : embedQ j ⁻¹' W = ∅ := by
          ext q
          simp only [W, mem_preimage, mem_union, mem_image, mem_empty_iff_false, iff_false]
          rintro (⟨q', _, hEq⟩ | ⟨t, htJ, hEq⟩)
          · exact embedQ_ne_of_ne_idx hjk q q' hEq.symm
          · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
            · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'
              exact hjk (hJ_only_k j (hEq' ▸ htJ))
            · rw [embedQ_of_ne j hq] at hEq; cases hEq
        rw [heq]; exact isOpen_empty
    · rintro (⟨q, _, hEq⟩ | ⟨t, htJ, hEq⟩)
      · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
        · subst hq; rw [embedQ_origin] at hEq; injection hEq with hEq'
          exact absurd (congrArg Subtype.val hEq') (attachPt_pos k).ne'
        · rw [embedQ_of_ne k hq] at hEq; cases hEq
      · injection hEq with hEq'; exact False.elim (hJ_not_zero (hEq' ▸ htJ))
  · ext q
    simp only [W, mem_preimage, mem_union, mem_image]
    constructor
    · rintro (⟨q', hq'U, hEq⟩ | ⟨t, _, hEq⟩)
      · exact embedQ_injective k hEq ▸ hq'U
      · by_cases hq : q = TwoEndedQuadrant.pt (0, 0)
        · subst hq; exact h0
        · rw [embedQ_of_ne k hq] at hEq; cases hEq
    · intro hqU; exact Or.inl ⟨q, hqU, rfl⟩
  · rintro x (hxU | ⟨t, _, rfl⟩) hproj
    · exact hxU
    · change t = attachPt k at hproj
      rw [hproj]
      exact ⟨TwoEndedQuadrant.pt (0, 0), h0, embedQ_origin k⟩

/-- Regular open separation from two disjoint open neighbourhoods. -/
private theorem exists_regularOpen_of_disjoint {x y : SpineOfQuadrants}
    {U V : Set SpineOfQuadrants} (hU : IsOpen U) (hV : IsOpen V) (hx : x ∈ U) (hy : y ∈ V)
    (hd : Disjoint U V) :
    ∃ W : Set SpineOfQuadrants, IsRegularOpen W ∧ x ∈ W ∧ y ∉ W := by
  refine ⟨interior (closure U), isRegularOpen_interior_closure U,
    interior_maximal subset_closure hU hx, fun hy' ↦ ?_⟩
  obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.mp (interior_subset hy') V hV hy
  exact disjoint_left.mp hd hzU hzV

/-- `embedQ k '' colNbhd 1` is regular open in `SpineOfQuadrants`. -/
private theorem isRegularOpen_embedQ_colNbhd (k : ℕ) :
    IsRegularOpen (embedQ k '' TwoEndedQuadrant.colNbhd 1) := by
  have hnot0 : TwoEndedQuadrant.pt (0, 0) ∉ TwoEndedQuadrant.colNbhd 1 := by
    change ¬ ((1 : ℝ≥0) < 0); exact not_lt_of_ge zero_le
  have hopen : IsOpen (embedQ k '' TwoEndedQuadrant.colNbhd 1) :=
    isOpen_embedQ_image_of_notMem (TwoEndedQuadrant.isOpen_colNbhd 1) hnot0
  rw [isRegularOpen_iff]
  refine subset_antisymm ?_ (interior_maximal subset_closure hopen)
  have hcl : closure (embedQ k '' TwoEndedQuadrant.colNbhd 1) ⊆
      embedQ k '' closure (TwoEndedQuadrant.colNbhd 1) :=
    closure_minimal (image_mono subset_closure)
      ((isClosedEmbedding_embedQ k).isClosedMap _ isClosed_closure)
  intro x hx
  obtain ⟨q, hqcl, rfl⟩ := hcl (interior_subset hx)
  have hpre_open :
      IsOpen (embedQ k ⁻¹' interior (closure (embedQ k '' TwoEndedQuadrant.colNbhd 1))) :=
    (isOpen_iff.mp isOpen_interior).2.1 k
  have hpre_sub : embedQ k ⁻¹' interior (closure (embedQ k '' TwoEndedQuadrant.colNbhd 1)) ⊆
      closure (TwoEndedQuadrant.colNbhd 1) := by
    intro q' hq'
    obtain ⟨q'', hq''cl, hEq⟩ := hcl (interior_subset hq')
    exact embedQ_injective k hEq ▸ hq''cl
  have hq_int : q ∈ interior (closure (TwoEndedQuadrant.colNbhd 1)) :=
    interior_maximal hpre_sub hpre_open hx
  have hreg : interior (closure (TwoEndedQuadrant.colNbhd 1)) = TwoEndedQuadrant.colNbhd 1 :=
    isRegularOpen_iff.mp (TwoEndedQuadrant.isRegularOpen_colNbhd zero_lt_one)
  exact ⟨q, hreg ▸ hq_int, rfl⟩

/-- `embedQ k '' rowNbhd 1` is regular open in `SpineOfQuadrants`. -/
private theorem isRegularOpen_embedQ_rowNbhd (k : ℕ) :
    IsRegularOpen (embedQ k '' TwoEndedQuadrant.rowNbhd 1) := by
  have hnot0 : TwoEndedQuadrant.pt (0, 0) ∉ TwoEndedQuadrant.rowNbhd 1 := by
    change ¬ ((1 : ℝ≥0) < 0); exact not_lt_of_ge zero_le
  have hopen : IsOpen (embedQ k '' TwoEndedQuadrant.rowNbhd 1) :=
    isOpen_embedQ_image_of_notMem (TwoEndedQuadrant.isOpen_rowNbhd 1) hnot0
  rw [isRegularOpen_iff]
  refine subset_antisymm ?_ (interior_maximal subset_closure hopen)
  have hcl : closure (embedQ k '' TwoEndedQuadrant.rowNbhd 1) ⊆
      embedQ k '' closure (TwoEndedQuadrant.rowNbhd 1) :=
    closure_minimal (image_mono subset_closure)
      ((isClosedEmbedding_embedQ k).isClosedMap _ isClosed_closure)
  intro x hx
  obtain ⟨q, hqcl, rfl⟩ := hcl (interior_subset hx)
  have hpre_open :
      IsOpen (embedQ k ⁻¹' interior (closure (embedQ k '' TwoEndedQuadrant.rowNbhd 1))) :=
    (isOpen_iff.mp isOpen_interior).2.1 k
  have hpre_sub : embedQ k ⁻¹' interior (closure (embedQ k '' TwoEndedQuadrant.rowNbhd 1)) ⊆
      closure (TwoEndedQuadrant.rowNbhd 1) := by
    intro q' hq'
    obtain ⟨q'', hq''cl, hEq⟩ := hcl (interior_subset hq')
    exact embedQ_injective k hEq ▸ hq''cl
  have hq_int : q ∈ interior (closure (TwoEndedQuadrant.rowNbhd 1)) :=
    interior_maximal hpre_sub hpre_open hx
  have hreg_row : IsRegularOpen (TwoEndedQuadrant.rowNbhd 1) := by
    have heq :
        TwoEndedQuadrant.rowNbhd 1 = TwoEndedQuadrant.swap ⁻¹' TwoEndedQuadrant.colNbhd 1 := by
      ext z; cases z <;> rfl
    rw [heq, isRegularOpen_iff, ← TwoEndedQuadrant.swap.preimage_closure,
      ← TwoEndedQuadrant.swap.preimage_interior,
      isRegularOpen_iff.mp (TwoEndedQuadrant.isRegularOpen_colNbhd zero_lt_one)]
  exact ⟨q, isRegularOpen_iff.mp hreg_row ▸ hq_int, rfl⟩

/-- The spine of two-ended quadrants is semi-Hausdorff. -/
theorem semiHausdorffSpace : SemiHausdorffSpace SpineOfQuadrants := by
  constructor
  intro x y hxy
  by_cases hproj : proj x ≠ proj y
  · obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hproj
    exact exists_regularOpen_of_disjoint (hU.preimage continuous_proj) (hV.preimage continuous_proj)
      hxU hyV (hUV.preimage proj)
  · push Not at hproj
    -- Both `x` and `y` lie in the same copy `embedQ k`.
    have hsame : ∃ k q₁ q₂, x = embedQ k q₁ ∧ y = embedQ k q₂ := by
      cases x with
      | spine s =>
        cases y with
        | spine t => exact absurd (congrArg spine hproj) hxy
        | branch k q =>
          have hs : s = attachPt k := hproj
          exact ⟨k, TwoEndedQuadrant.pt (0, 0), q.val, by rw [hs, embedQ_origin],
            (embedQ_of_ne k q.property).symm⟩
      | branch k q =>
        cases y with
        | spine t =>
          have ht : attachPt k = t := hproj
          exact ⟨k, q.val, TwoEndedQuadrant.pt (0, 0), (embedQ_of_ne k q.property).symm,
            by rw [← ht, embedQ_origin]⟩
        | branch j r =>
          have hkj : k = j := attachPt_injective hproj
          subst hkj
          exact ⟨k, q.val, r.val, (embedQ_of_ne k q.property).symm,
            (embedQ_of_ne k r.property).symm⟩
    obtain ⟨k, q₁, q₂, rfl, rfl⟩ := hsame
    have hq12 : q₁ ≠ q₂ := fun h ↦ hxy (congrArg (embedQ k) h)
    have hsep_of_t2 : ∀ U V : Set TwoEndedQuadrant, IsOpen U → IsOpen V →
        q₁ ∈ U → q₂ ∈ V → Disjoint U V →
        ∃ W : Set SpineOfQuadrants, IsRegularOpen W ∧ embedQ k q₁ ∈ W ∧ embedQ k q₂ ∉ W := by
      intro U V hU hV hq₁ hq₂ hUV
      by_cases h0U : TwoEndedQuadrant.pt (0, 0) ∈ U
      · have h0V : TwoEndedQuadrant.pt (0, 0) ∉ V := fun h ↦ disjoint_left.mp hUV h0U h
        obtain ⟨W, hWopen, _, hWpre, hWproj⟩ := exists_open_around_origin k hU h0U
        have hVopen : IsOpen (embedQ k '' V) := isOpen_embedQ_image_of_notMem hV h0V
        have hdisj : Disjoint W (embedQ k '' V) := by
          rw [Set.disjoint_iff]
          rintro z ⟨hzW, q, hqV, rfl⟩
          exact disjoint_left.mp hUV (hWpre ▸ hzW) hqV
        have hq₁W : embedQ k q₁ ∈ W := by rw [← mem_preimage, hWpre]; exact hq₁
        exact exists_regularOpen_of_disjoint hWopen hVopen hq₁W ⟨q₂, hq₂, rfl⟩ hdisj
      · by_cases h0V : TwoEndedQuadrant.pt (0, 0) ∈ V
        · obtain ⟨W, hWopen, _, hWpre, _⟩ := exists_open_around_origin k hV h0V
          have hUopen : IsOpen (embedQ k '' U) := isOpen_embedQ_image_of_notMem hU h0U
          have hdisj : Disjoint (embedQ k '' U) W := by
            rw [Set.disjoint_iff]
            rintro z ⟨⟨q, hqU, rfl⟩, hzW⟩
            exact disjoint_left.mp hUV hqU (hWpre ▸ hzW)
          have hq₂W : embedQ k q₂ ∈ W := by rw [← mem_preimage, hWpre]; exact hq₂
          exact exists_regularOpen_of_disjoint hUopen hWopen ⟨q₁, hq₁, rfl⟩ hq₂W hdisj
        · exact exists_regularOpen_of_disjoint (isOpen_embedQ_image_of_notMem hU h0U)
            (isOpen_embedQ_image_of_notMem hV h0V) ⟨q₁, hq₁, rfl⟩ ⟨q₂, hq₂, rfl⟩
            (disjoint_image_of_injective (embedQ_injective k) hUV)
    cases q₁ with
    | pt p =>
      obtain ⟨U, V, hU, hV, hpU, hqV, hUV⟩ := TwoEndedQuadrant.t2_separation_pt p hq12
      exact hsep_of_t2 U V hU hV hpU hqV hUV
    | colEnd =>
      cases q₂ with
      | pt p =>
        obtain ⟨U, V, hU, hV, hpU, hcV, hUV⟩ := TwoEndedQuadrant.t2_separation_pt p hq12.symm
        exact hsep_of_t2 V U hV hU hcV hpU hUV.symm
      | colEnd => exact absurd rfl hq12
      | rowEnd =>
        refine ⟨embedQ k '' TwoEndedQuadrant.colNbhd 1, isRegularOpen_embedQ_colNbhd k,
          ⟨TwoEndedQuadrant.colEnd, trivial, rfl⟩, ?_⟩
        rintro ⟨q, hq, hEq⟩
        have := embedQ_injective k hEq
        subst this
        exact False.elim hq
    | rowEnd =>
      cases q₂ with
      | pt p =>
        obtain ⟨U, V, hU, hV, hpU, hrV, hUV⟩ := TwoEndedQuadrant.t2_separation_pt p hq12.symm
        exact hsep_of_t2 V U hV hU hrV hpU hUV.symm
      | rowEnd => exact absurd rfl hq12
      | colEnd =>
        refine ⟨embedQ k '' TwoEndedQuadrant.rowNbhd 1, isRegularOpen_embedQ_rowNbhd k,
          ⟨TwoEndedQuadrant.rowEnd, trivial, rfl⟩, ?_⟩
        rintro ⟨q, hq, hEq⟩
        have := embedQ_injective k hEq
        subst this
        exact False.elim hq

/-! ### Embedded-arc connectedness -/

/-- Concatenating two closed-embedded paths that meet only at the shared endpoint yields a
closed-embedded path. -/
private theorem isClosedEmbedding_trans {X : Type*} [TopologicalSpace X] {a b c : X}
    {γ₁ : Path a b} {γ₂ : Path b c}
    (h₁ : IsClosedEmbedding γ₁) (h₂ : IsClosedEmbedding γ₂)
    (hmeet : ∀ s t : I, γ₁ s = γ₂ t → s = 1 ∧ t = 0) :
    IsClosedEmbedding (γ₁.trans γ₂) := by
  have hinj : Function.Injective (γ₁.trans γ₂) := by
    intro s t hst
    by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
    · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      have hEq := h₁.injective hst
      exact Subtype.ext (by
        have := congrArg Subtype.val hEq
        dsimp only at this
        linarith)
    · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      obtain ⟨hs1, ht0⟩ := hmeet _ _ hst
      have h1 : 2 * (s : ℝ) = 1 := congrArg Subtype.val hs1
      have h2 : 2 * (t : ℝ) - 1 = 0 := congrArg Subtype.val ht0
      exact Subtype.ext (by linarith)
    · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      obtain ⟨ht1, hs0⟩ := hmeet _ _ hst.symm
      have h1 : 2 * (t : ℝ) = 1 := congrArg Subtype.val ht1
      have h2 : 2 * (s : ℝ) - 1 = 0 := congrArg Subtype.val hs0
      exact Subtype.ext (by linarith)
    · simp only [Path.trans_apply, hs, ht, ↓reduceDIte] at hst
      have hEq := h₂.injective hst
      exact Subtype.ext (by
        have := congrArg Subtype.val hEq
        dsimp only at this
        linarith)
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap (γ₁.trans γ₂).continuous hinj ?_
  intro F hF
  let F₁ : Set I := F ∩ {t : I | (t : ℝ) ≤ 1 / 2}
  let F₂ : Set I := F ∩ {t : I | 1 / 2 ≤ (t : ℝ)}
  have hF_eq : F = F₁ ∪ F₂ := by
    ext t
    simp only [F₁, F₂, mem_union, mem_inter_iff, mem_ofPred_eq]
    constructor
    · intro ht
      rcases le_total (t : ℝ) (1 / 2) with h | h
      · exact Or.inl ⟨ht, h⟩
      · exact Or.inr ⟨ht, h⟩
    · rintro (⟨ht, _⟩ | ⟨ht, _⟩) <;> exact ht
  have hF₁_comp : IsCompact F₁ :=
    (hF.inter (isClosed_le continuous_subtypeVal continuous_const)).isCompact
  have hF₂_comp : IsCompact F₂ :=
    (hF.inter (isClosed_le continuous_const continuous_subtypeVal)).isCompact
  let φ₁ : I → I := fun t ↦ ⟨min 1 (2 * (t : ℝ)), le_min zero_le_one (by linarith [t.property.1]),
    min_le_left _ _⟩
  let φ₂ : I → I := fun t ↦ ⟨max 0 (2 * (t : ℝ) - 1), le_max_left _ _,
    max_le zero_le_one (by linarith [t.property.2])⟩
  have hφ₁_cont : Continuous φ₁ :=
    (continuous_const.min (continuous_const.mul continuous_subtypeVal)).subtype_mk _
  have hφ₂_cont : Continuous φ₂ :=
    (continuous_const.max
      ((continuous_const.mul continuous_subtypeVal).sub continuous_const)).subtype_mk _
  have himg₁ : (γ₁.trans γ₂) '' F₁ = γ₁ '' (φ₁ '' F₁) := by
    ext x
    simp only [mem_image]
    constructor
    · rintro ⟨t, ⟨htF, htle⟩, rfl⟩
      have htle' : (t : ℝ) ≤ 1 / 2 := htle
      refine ⟨φ₁ t, ⟨t, ⟨htF, htle⟩, rfl⟩, ?_⟩
      simp only [Path.trans_apply, htle', ↓reduceDIte]
      congr 1
      exact Subtype.ext (by dsimp only [φ₁]; exact min_eq_right (by linarith))
    · rintro ⟨_, ⟨t, ⟨htF, htle⟩, rfl⟩, rfl⟩
      have htle' : (t : ℝ) ≤ 1 / 2 := htle
      refine ⟨t, ⟨htF, htle⟩, ?_⟩
      simp only [Path.trans_apply, htle', ↓reduceDIte]
      congr 1
      exact Subtype.ext (by dsimp only [φ₁]; exact (min_eq_right (by linarith)).symm)
  have himg₂ : (γ₁.trans γ₂) '' F₂ = γ₂ '' (φ₂ '' F₂) := by
    ext x
    simp only [mem_image]
    constructor
    · rintro ⟨t, ⟨htF, htge⟩, rfl⟩
      refine ⟨φ₂ t, ⟨t, ⟨htF, htge⟩, rfl⟩, ?_⟩
      by_cases hlt : (t : ℝ) ≤ 1 / 2
      · have hhalf : (t : ℝ) = 1 / 2 := le_antisymm hlt htge
        simp only [Path.trans_apply, hlt, ↓reduceDIte]
        have h1 : (⟨2 * (t : ℝ), by linarith [t.property.1], by linarith⟩ : I) = 1 :=
          Subtype.ext (by dsimp only [Icc.coe_one]; linarith)
        have h2 : φ₂ t = 0 := Subtype.ext (by dsimp only [Icc.coe_zero, φ₂]; rw [hhalf]; norm_num)
        rw [h1, h2, γ₁.target, γ₂.source]
      · simp only [Path.trans_apply, hlt, ↓reduceDIte]
        congr 1
        exact Subtype.ext (by dsimp only [φ₂]; exact max_eq_right (by linarith))
    · rintro ⟨_, ⟨t, ⟨htF, htge⟩, rfl⟩, rfl⟩
      refine ⟨t, ⟨htF, htge⟩, ?_⟩
      by_cases hlt : (t : ℝ) ≤ 1 / 2
      · have hhalf : (t : ℝ) = 1 / 2 := le_antisymm hlt htge
        simp only [Path.trans_apply, hlt, ↓reduceDIte]
        have h1 : (⟨2 * (t : ℝ), by linarith [t.property.1], by linarith⟩ : I) = 1 :=
          Subtype.ext (by dsimp only [Icc.coe_one]; linarith)
        have h2 : φ₂ t = 0 := Subtype.ext (by dsimp only [Icc.coe_zero, φ₂]; rw [hhalf]; norm_num)
        rw [h1, h2, γ₁.target, γ₂.source]
      · simp only [Path.trans_apply, hlt, ↓reduceDIte]
        congr 1
        exact Subtype.ext (by dsimp only [φ₂]; exact (max_eq_right (by linarith)).symm)
  rw [hF_eq, image_union, himg₁, himg₂]
  exact (h₁.isClosedMap _ (hF₁_comp.image hφ₁_cont).isClosed).union
    (h₂.isClosedMap _ (hF₂_comp.image hφ₂_cont).isClosed)

/-- Reversing a closed-embedded path yields a closed-embedded path. -/
private theorem isClosedEmbedding_symm {X : Type*} [TopologicalSpace X] {a b : X}
    {γ : Path a b} (hγ : IsClosedEmbedding γ) : IsClosedEmbedding γ.symm := by
  have hcont : Continuous (unitInterval.symm : I → I) :=
    (continuous_const.sub continuous_subtypeVal).subtype_mk _
  let e : I ≃ₜ I :=
    { toFun := unitInterval.symm
      invFun := unitInterval.symm
      left_inv := unitInterval.symm_symm
      right_inv := unitInterval.symm_symm
      continuous_toFun := hcont
      continuous_invFun := hcont }
  have heq : (γ.symm : I → X) = (γ : I → X) ∘ e := rfl
  rw [heq]
  exact hγ.comp e.isClosedEmbedding

/-- Closed-embedded path in `TwoEndedQuadrant` from `colEnd` to `pt (0, 0)` along the horizontal
axis. -/
private theorem exists_closedArc_colEnd_origin_Q :
    ∃ γ : Path TwoEndedQuadrant.colEnd (TwoEndedQuadrant.pt (0, 0)), IsClosedEmbedding γ := by
  let f : I → TwoEndedQuadrant := fun t ↦
    if (t : ℝ) = 0 then TwoEndedQuadrant.colEnd
    else TwoEndedQuadrant.pt (Real.toNNReal ((1 - (t : ℝ)) / (t : ℝ)), 0)
  have hf0 : f 0 = TwoEndedQuadrant.colEnd := by simp only [Icc.coe_eq_zero, ↓reduceIte, f]
  have hf1 : f 1 = TwoEndedQuadrant.pt (0, 0) := by simp only [Icc.coe_eq_zero, one_ne_zero,
      ↓reduceIte, Icc.coe_one, sub_self, div_one, Real.toNNReal_zero, f]
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht0 : (t : ℝ) = 0
    · have hft : f t = TwoEndedQuadrant.colEnd := by simp only [f, ht0, ↓reduceIte]
      rw [ContinuousAt, hft, TwoEndedQuadrant.hasBasis_nhds_colEnd.tendsto_right_iff]
      intro N _
      have hpos : (0 : ℝ) < (N : ℝ) + 2 := by positivity
      let δ : ℝ := 1 / ((N : ℝ) + 2)
      have hopen : IsOpen {s : I | (s : ℝ) < δ} := isOpen_lt continuous_subtypeVal continuous_const
      filter_upwards [hopen.mem_nhds (by change (t : ℝ) < δ; rw [ht0]; exact div_pos one_pos hpos)]
        with s hs
      have hs' : (s : ℝ) < δ := hs
      by_cases hs0 : (s : ℝ) = 0
      · simp only [f, hs0, ↓reduceIte]; trivial
      · simp only [f, hs0, ↓reduceIte, TwoEndedQuadrant.colNbhd, mem_ofPred_eq]
        have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
        change (N : ℝ) < (Real.toNNReal ((1 - (s : ℝ)) / (s : ℝ)) : ℝ)
        rw [Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr s.property.2) hspos.le),
          lt_div_iff₀ hspos]
        have h1 : ((N : ℝ) + 2) * (s : ℝ) < ((N : ℝ) + 2) * δ :=
          mul_lt_mul_of_pos_left hs' hpos
        have h2 : ((N : ℝ) + 2) * δ = 1 := by dsimp only [δ]; field_simp
        linarith
    · let g : I → TwoEndedQuadrant := fun s ↦
        TwoEndedQuadrant.pt (Real.toNNReal ((1 - (s : ℝ)) / (s : ℝ)), 0)
      have hg_cont : ContinuousAt g t := by
        refine TwoEndedQuadrant.isOpenEmbedding_pt.continuous.continuousAt.comp ?_
        refine ContinuousAt.prodMk ?_ continuousAt_const
        exact continuous_real_toNNReal.continuousAt.comp
          ((continuousAt_const.sub continuous_subtypeVal.continuousAt).div
            continuous_subtypeVal.continuousAt ht0)
      refine hg_cont.congr ?_
      have hpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
      filter_upwards [(isOpen_lt continuous_const continuous_subtypeVal).mem_nhds hpos] with s hs
      have hs0 : (s : ℝ) ≠ 0 := ne_of_gt hs
      simp only [f, g, hs0, ↓reduceIte]
  have hf_inj : Function.Injective f := by
    intro s t hst
    by_cases hs0 : (s : ℝ) = 0 <;> by_cases ht0 : (t : ℝ) = 0
    · exact Subtype.ext (hs0.trans ht0.symm)
    · simp only [f, hs0, ht0, ↓reduceIte] at hst; cases hst
    · simp only [f, hs0, ht0, ↓reduceIte] at hst; cases hst
    · simp only [f, hs0, ht0, ↓reduceIte] at hst
      have h1 := congrArg NNReal.toReal (congrArg Prod.fst (TwoEndedQuadrant.pt_injective hst))
      rw [Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr s.property.2) s.property.1),
        Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr t.property.2) t.property.1),
        div_eq_div_iff hs0 ht0] at h1
      exact Subtype.ext (by linarith)
  have hclosed_range : IsClosed (range f) := by
    rw [← isOpen_compl_iff, TwoEndedQuadrant.isOpen_iff]
    refine ⟨?_, fun h ↦ False.elim (h ⟨0, hf0⟩), fun _ ↦ ⟨0, fun p hp ⟨t, ht⟩ ↦ ?_⟩⟩
    · have heq : TwoEndedQuadrant.pt ⁻¹' (range f)ᶜ = {p : ℝ≥0 × ℝ≥0 | 0 < p.2} := by
        ext p
        simp only [mem_preimage, mem_compl_iff, mem_range, mem_ofPred_eq]
        constructor
        · intro hnot
          by_contra hle
          have hp2 : p.2 = 0 := le_antisymm (le_of_not_gt hle) zero_le
          let t : I := ⟨1 / ((p.1 : ℝ) + 1), by positivity, by
            rw [div_le_one (by positivity)]; linarith [p.1.coe_nonneg]⟩
          apply hnot
          refine ⟨t, ?_⟩
          have ht0 : (t : ℝ) ≠ 0 := by change 1 / ((p.1 : ℝ) + 1) ≠ 0; positivity
          simp only [f, ht0, ↓reduceIte]
          apply congrArg TwoEndedQuadrant.pt
          refine Prod.ext (Subtype.ext ?_) (by exact hp2.symm)
          change (Real.toNNReal ((1 - (t : ℝ)) / (t : ℝ)) : ℝ) = (p.1 : ℝ)
          rw [Real.coe_toNNReal _ (div_nonneg (sub_nonneg.mpr t.property.2) t.property.1)]
          change (1 - 1 / ((p.1 : ℝ) + 1)) / (1 / ((p.1 : ℝ) + 1)) = (p.1 : ℝ)
          have hpos : (p.1 : ℝ) + 1 ≠ 0 := by positivity
          field_simp
          ring
        · rintro hp2 ⟨t, ht⟩
          by_cases ht0 : (t : ℝ) = 0
          · simp only [f, ht0, ↓reduceIte] at ht; cases ht
          · simp only [f, ht0, ↓reduceIte] at ht
            have h0 := congrArg Prod.snd (TwoEndedQuadrant.pt_injective ht)
            exact absurd h0.symm (ne_of_gt hp2)
      rw [heq]
      exact isOpen_lt continuous_const continuous_snd
    · by_cases ht0 : (t : ℝ) = 0
      · simp only [f, ht0, ↓reduceIte] at ht; cases ht
      · simp only [f, ht0, ↓reduceIte] at ht
        have h0 := congrArg Prod.snd (TwoEndedQuadrant.pt_injective ht)
        exact absurd h0.symm (ne_of_gt hp)
  have hf_ne : ∀ t, f t ≠ TwoEndedQuadrant.rowEnd := fun t ↦ by
    by_cases ht0 : (t : ℝ) = 0 <;> simp only [f, ht0, ↓reduceIte] <;> intro h <;> cases h
  let fSub : I → {x : TwoEndedQuadrant // x ≠ TwoEndedQuadrant.rowEnd} := fun t ↦ ⟨f t, hf_ne t⟩
  have hfSub_cont : Continuous fSub := hf_cont.subtype_mk hf_ne
  have hf_emb : IsEmbedding f :=
    let : T2Space {x : TwoEndedQuadrant // x ≠ TwoEndedQuadrant.rowEnd} :=
      TwoEndedQuadrant.t2Space_ne_rowEnd
    IsEmbedding.subtypeVal.comp
      ((hfSub_cont.isClosedEmbedding
        (fun s t h ↦ hf_inj (congrArg Subtype.val h))).isEmbedding)
  exact ⟨⟨⟨f, hf_cont⟩, hf0, hf1⟩, ⟨hf_emb, hclosed_range⟩⟩

/-- Every non-origin point `q` of `TwoEndedQuadrant` is joined to `pt (0, 0)` by a closed-embedded
path. -/
private theorem exists_closedArc_to_origin_Q (q : TwoEndedQuadrant)
    (hq : q ≠ TwoEndedQuadrant.pt (0, 0)) :
    ∃ γ : Path q (TwoEndedQuadrant.pt (0, 0)), IsClosedEmbedding γ := by
  cases q with
  | pt p =>
    have hp0 : p ≠ (0, 0) := fun h ↦ hq (congrArg TwoEndedQuadrant.pt h)
    let seg : I → ℝ≥0 × ℝ≥0 := fun t ↦
      (Real.toNNReal ((1 - (t : ℝ)) * (p.1 : ℝ)),
       Real.toNNReal ((1 - (t : ℝ)) * (p.2 : ℝ)))
    have hseg_cont : Continuous seg := by
      refine Continuous.prodMk ?_ ?_
      · exact continuous_real_toNNReal.comp
          ((continuous_const.sub continuous_subtypeVal).mul continuous_const)
      · exact continuous_real_toNNReal.comp
          ((continuous_const.sub continuous_subtypeVal).mul continuous_const)
    have hseg_inj : Function.Injective seg := by
      intro s t hst
      have h1 := congrArg NNReal.toReal (congrArg Prod.fst hst)
      have h2 := congrArg NNReal.toReal (congrArg Prod.snd hst)
      have hs1 : 0 ≤ 1 - (s : ℝ) := sub_nonneg.mpr s.property.2
      have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
      rw [Real.coe_toNNReal _ (mul_nonneg hs1 p.1.coe_nonneg),
        Real.coe_toNNReal _ (mul_nonneg ht1 p.1.coe_nonneg)] at h1
      rw [Real.coe_toNNReal _ (mul_nonneg hs1 p.2.coe_nonneg),
        Real.coe_toNNReal _ (mul_nonneg ht1 p.2.coe_nonneg)] at h2
      by_contra hne
      have hst' : (t : ℝ) - (s : ℝ) ≠ 0 := sub_ne_zero.mpr (fun h ↦ hne (Subtype.ext h.symm))
      have hp1 : (p.1 : ℝ) = 0 :=
        (mul_eq_zero.mp (show ((t : ℝ) - (s : ℝ)) * (p.1 : ℝ) = 0 by linarith)).resolve_left hst'
      have hp2 : (p.2 : ℝ) = 0 :=
        (mul_eq_zero.mp (show ((t : ℝ) - (s : ℝ)) * (p.2 : ℝ) = 0 by linarith)).resolve_left hst'
      exact hp0 (Prod.ext (Subtype.ext hp1) (Subtype.ext hp2))
    have hclosed : IsClosedMap (TwoEndedQuadrant.pt ∘ seg) := by
      intro F hF
      have hcomp : IsCompact (seg '' F) := hF.isCompact.image hseg_cont
      rw [image_comp, ← isOpen_compl_iff, TwoEndedQuadrant.isOpen_iff]
      refine ⟨?_, ?_, ?_⟩
      · rw [preimage_compl, preimage_image_eq _ TwoEndedQuadrant.pt_injective]
        exact hcomp.isClosed.isOpen_compl
      · intro _
        refine ⟨p.1 + 1, fun r hr ⟨q', ⟨t, _, hqt⟩, hEq⟩ ↦ ?_⟩
        have hseg_r : seg t = r := hqt.trans (TwoEndedQuadrant.pt_injective hEq)
        have h1 := congrArg NNReal.toReal (congrArg Prod.fst hseg_r)
        have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
        rw [Real.coe_toNNReal _ (mul_nonneg ht1 p.1.coe_nonneg)] at h1
        have hle : (1 - (t : ℝ)) * (p.1 : ℝ) ≤ (p.1 : ℝ) := by
          nlinarith [t.property.1, p.1.coe_nonneg]
        have hr' : (p.1 : ℝ) + 1 < (r.1 : ℝ) := by exact_mod_cast hr
        linarith
      · intro _
        refine ⟨p.2 + 1, fun r hr ⟨q', ⟨t, _, hqt⟩, hEq⟩ ↦ ?_⟩
        have hseg_r : seg t = r := hqt.trans (TwoEndedQuadrant.pt_injective hEq)
        have h2 := congrArg NNReal.toReal (congrArg Prod.snd hseg_r)
        have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
        rw [Real.coe_toNNReal _ (mul_nonneg ht1 p.2.coe_nonneg)] at h2
        have hle : (1 - (t : ℝ)) * (p.2 : ℝ) ≤ (p.2 : ℝ) := by
          nlinarith [t.property.1, p.2.coe_nonneg]
        have hr' : (p.2 : ℝ) + 1 < (r.2 : ℝ) := by exact_mod_cast hr
        linarith
    refine ⟨⟨⟨TwoEndedQuadrant.pt ∘ seg,
        TwoEndedQuadrant.isOpenEmbedding_pt.continuous.comp hseg_cont⟩,
      ?_, ?_⟩, IsClosedEmbedding.of_continuous_injective_isClosedMap
      (TwoEndedQuadrant.isOpenEmbedding_pt.continuous.comp hseg_cont)
      (TwoEndedQuadrant.pt_injective.comp hseg_inj) hclosed⟩
    · apply congrArg TwoEndedQuadrant.pt; ext <;> simp [seg]
    · apply congrArg TwoEndedQuadrant.pt; ext <;> simp [seg]
  | colEnd => exact exists_closedArc_colEnd_origin_Q
  | rowEnd =>
    obtain ⟨γ, hγ⟩ := exists_closedArc_colEnd_origin_Q
    refine ⟨γ.map TwoEndedQuadrant.swap.continuous, TwoEndedQuadrant.swap.isClosedEmbedding.comp hγ⟩

/-- Closed-embedded path along the spine between two distinct points `s, t ∈ I`. -/
private theorem exists_closedArc_spine {s t : I} (hst : s ≠ t) :
    ∃ γ : Path (spine s) (spine t), IsClosedEmbedding γ ∧ range γ ⊆ range spine := by
  let seg : I → I := fun u ↦
    ⟨(1 - (u : ℝ)) * (s : ℝ) + (u : ℝ) * (t : ℝ), by
      have hu0 : 0 ≤ (u : ℝ) := u.property.1
      have hu1 : 0 ≤ 1 - (u : ℝ) := sub_nonneg.mpr u.property.2
      have hs0 : 0 ≤ (s : ℝ) := s.property.1
      have ht0 : 0 ≤ (t : ℝ) := t.property.1
      positivity, by
      have := sub_nonneg.mpr u.property.2
      nlinarith [u.property.1, u.property.2, s.property.2, t.property.2]⟩
  have hseg_cont : Continuous seg :=
    (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)).subtype_mk _
  have hseg_inj : Function.Injective seg := by
    intro u v huv
    have h1 := congrArg Subtype.val huv
    dsimp only [seg] at h1
    have h2 : ((u : ℝ) - (v : ℝ)) * ((t : ℝ) - (s : ℝ)) = 0 := by linarith
    have hts : (t : ℝ) - (s : ℝ) ≠ 0 := sub_ne_zero.mpr (fun h ↦ hst (Subtype.ext h.symm))
    exact Subtype.ext (sub_eq_zero.mp ((mul_eq_zero.mp h2).resolve_right hts))
  have hseg_closed : IsClosedEmbedding seg := hseg_cont.isClosedEmbedding hseg_inj
  refine ⟨⟨⟨spine ∘ seg, isClosedEmbedding_spine.continuous.comp hseg_cont⟩,
    congrArg spine (Subtype.ext (by simp [seg])),
    congrArg spine (Subtype.ext (by simp [seg]))⟩,
    isClosedEmbedding_spine.comp hseg_closed, ?_⟩
  rintro _ ⟨u, rfl⟩
  exact ⟨seg u, rfl⟩

/-- The spine of two-ended quadrants is connected by embedded arcs. -/
theorem embeddedArcConnected : ArcConnectedSpace SpineOfQuadrants := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | spine s =>
    cases y with
    | spine t =>
      have hst : s ≠ t := fun h ↦ hxy (congrArg spine h)
      obtain ⟨γ, hγ, _⟩ := exists_closedArc_spine hst
      exact ⟨γ, hγ.isEmbedding⟩
    | branch k q =>
      obtain ⟨γQ, hγQ⟩ := exists_closedArc_to_origin_Q q.val q.property
      let γBranch : Path (spine (attachPt k)) (branch k q) :=
        (γQ.symm.map (isClosedEmbedding_embedQ k).continuous).cast
          (embedQ_origin k).symm (embedQ_of_ne k q.property).symm
      have hγBranch : IsClosedEmbedding γBranch :=
        (isClosedEmbedding_embedQ k).comp (isClosedEmbedding_symm hγQ)
      by_cases hs : s = attachPt k
      · subst hs
        exact ⟨γBranch, hγBranch.isEmbedding⟩
      · obtain ⟨γS, hγS, hγS_sub⟩ := exists_closedArc_spine hs
        refine ⟨γS.trans γBranch, (isClosedEmbedding_trans hγS hγBranch ?_).isEmbedding⟩
        intro u v huv
        have hv_spine : γBranch v ∈ range spine := huv ▸ hγS_sub ⟨u, rfl⟩
        have hv0 : v = 0 := by
          obtain ⟨r, hr⟩ := hv_spine
          have heq : γBranch v = embedQ k (γQ.symm v) := rfl
          rw [heq] at hr
          by_cases h0 : γQ.symm v = TwoEndedQuadrant.pt (0, 0)
          · have hsymm : γQ (unitInterval.symm v) = γQ 1 := by
              change γQ.symm v = γQ 1; rw [h0, γQ.target]
            have := hγQ.injective hsymm
            have hvv : (1 : ℝ) - (v : ℝ) = 1 := congrArg Subtype.val this
            exact Subtype.ext (by rw [Set.Icc.coe_zero]; linarith)
          · rw [embedQ_of_ne k h0] at hr; cases hr
        subst hv0
        have hu1 : γS u = γS 1 := by rw [huv, γBranch.source, γS.target]
        exact ⟨hγS.injective hu1, rfl⟩
  | branch k q =>
    cases y with
    | spine t =>
      obtain ⟨γQ, hγQ⟩ := exists_closedArc_to_origin_Q q.val q.property
      let γBranch : Path (branch k q) (spine (attachPt k)) :=
        (γQ.map (isClosedEmbedding_embedQ k).continuous).cast
          (embedQ_of_ne k q.property).symm (embedQ_origin k).symm
      have hγBranch : IsClosedEmbedding γBranch :=
        (isClosedEmbedding_embedQ k).comp hγQ
      by_cases ht : attachPt k = t
      · subst ht
        exact ⟨γBranch, hγBranch.isEmbedding⟩
      · obtain ⟨γS, hγS, hγS_sub⟩ := exists_closedArc_spine ht
        refine ⟨γBranch.trans γS, (isClosedEmbedding_trans hγBranch hγS ?_).isEmbedding⟩
        intro u v huv
        have hu_spine : γBranch u ∈ range spine := huv.symm ▸ hγS_sub ⟨v, rfl⟩
        have hu1 : u = 1 := by
          obtain ⟨r, hr⟩ := hu_spine
          have heq : γBranch u = embedQ k (γQ u) := rfl
          rw [heq] at hr
          by_cases h0 : γQ u = TwoEndedQuadrant.pt (0, 0)
          · exact hγQ.injective (h0.trans γQ.target.symm)
          · rw [embedQ_of_ne k h0] at hr; cases hr
        subst hu1
        have hv0 : γS 0 = γS v := γS.source.trans (γBranch.target.symm.trans huv)
        exact ⟨rfl, (hγS.injective hv0).symm⟩
    | branch j r =>
      by_cases hkj : k = j
      · subst hkj
        have hqr : q.val ≠ r.val := fun h ↦ hxy (congrArg (branch k) (Subtype.ext h))
        obtain ⟨γQ, hγQ⟩ := TwoEndedQuadrant.embeddedArcConnected.exists_arc q.val r.val hqr
        let γ : Path (branch k q) (branch k r) :=
          (γQ.map (isClosedEmbedding_embedQ k).continuous).cast
            (embedQ_of_ne k q.property).symm (embedQ_of_ne k r.property).symm
        exact ⟨γ, (isClosedEmbedding_embedQ k).isEmbedding.comp hγQ⟩
      · obtain ⟨γQ₁, hγQ₁⟩ := exists_closedArc_to_origin_Q q.val q.property
        obtain ⟨γQ₂, hγQ₂⟩ := exists_closedArc_to_origin_Q r.val r.property
        let γ₁ : Path (branch k q) (spine (attachPt k)) :=
          (γQ₁.map (isClosedEmbedding_embedQ k).continuous).cast
            (embedQ_of_ne k q.property).symm (embedQ_origin k).symm
        let γ₃ : Path (spine (attachPt j)) (branch j r) :=
          (γQ₂.symm.map (isClosedEmbedding_embedQ j).continuous).cast
            (embedQ_origin j).symm (embedQ_of_ne j r.property).symm
        have hγ₁ : IsClosedEmbedding γ₁ := (isClosedEmbedding_embedQ k).comp hγQ₁
        have hγ₃ : IsClosedEmbedding γ₃ :=
          (isClosedEmbedding_embedQ j).comp (isClosedEmbedding_symm hγQ₂)
        have hat : attachPt k ≠ attachPt j := fun h ↦ hkj (attachPt_injective h)
        obtain ⟨γ₂, hγ₂, hγ₂_sub⟩ := exists_closedArc_spine hat
        have h12 : IsClosedEmbedding (γ₁.trans γ₂) := by
          refine isClosedEmbedding_trans hγ₁ hγ₂ fun u v huv ↦ ?_
          have hu_spine : γ₁ u ∈ range spine := huv.symm ▸ hγ₂_sub ⟨v, rfl⟩
          have hu1 : u = 1 := by
            obtain ⟨s, hs⟩ := hu_spine
            have heq : γ₁ u = embedQ k (γQ₁ u) := rfl
            rw [heq] at hs
            by_cases h0 : γQ₁ u = TwoEndedQuadrant.pt (0, 0)
            · exact hγQ₁.injective (h0.trans γQ₁.target.symm)
            · rw [embedQ_of_ne k h0] at hs; cases hs
          subst hu1
          have hv0 : γ₂ 0 = γ₂ v := γ₂.source.trans (γ₁.target.symm.trans huv)
          exact ⟨rfl, (hγ₂.injective hv0).symm⟩
        refine ⟨(γ₁.trans γ₂).trans γ₃, (isClosedEmbedding_trans h12 hγ₃ ?_).isEmbedding⟩
        intro u v huv
        have hv0 : v = 0 := by
          have heq : γ₃ v = embedQ j (γQ₂.symm v) := rfl
          by_cases h0 : γQ₂.symm v = TwoEndedQuadrant.pt (0, 0)
          · have hsymm : γQ₂ (unitInterval.symm v) = γQ₂ 1 := by
              change γQ₂.symm v = γQ₂ 1; rw [h0, γQ₂.target]
            have := hγQ₂.injective hsymm
            have hvv : (1 : ℝ) - (v : ℝ) = 1 := congrArg Subtype.val this
            exact Subtype.ext (by rw [Set.Icc.coe_zero]; linarith)
          · exfalso
            rw [heq, embedQ_of_ne j h0] at huv
            by_cases hu : (u : ℝ) ≤ 1 / 2
            · simp only [Path.trans_apply, hu, ↓reduceDIte] at huv
              have heq1 : γ₁ ⟨2 * (u : ℝ), by linarith [u.property.1], by linarith⟩ =
                  embedQ k (γQ₁ _) := rfl
              rw [heq1] at huv
              exact embedQ_ne_of_ne_idx hkj _ _ (huv.trans (embedQ_of_ne j h0).symm)
            · simp only [Path.trans_apply, hu, ↓reduceDIte] at huv
              obtain ⟨s, hs⟩ := hγ₂_sub ⟨_, rfl⟩
              rw [← hs] at huv
              cases huv
        subst hv0
        have hu1 : (γ₁.trans γ₂) u = (γ₁.trans γ₂) 1 := by
          rw [huv, γ₃.source, (γ₁.trans γ₂).target]
        exact ⟨h12.injective hu1, rfl⟩

end SpineOfQuadrants

end TopologyByExample

end
end _Consolidated_009
