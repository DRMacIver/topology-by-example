/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Spaces.RigidEnvelope
public import TopologyByExample.Theorems.ApexConsequences
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CountableObstructions
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.WeakConvergence

/-!
# Local and global obstructions in the rigid envelope

Every neighbourhood of a tree vertex contains an infinite set all of whose
subsets are closed in the envelope. Compact neighbourhoods and countable
tightness are therefore impossible. The closed embedding at the base also
preserves witnesses to failure of coherence.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Spaces.RigidEnvelope

open Space RigidCellLabels

variable {Z : Type}

theorem huge : 2 ^ 𝔠 < #(Space Z) := by
  refine large_index.trans_le (mk_le_of_injective
    (f := fun i ↦ (node (Branch.pt k [i]) : Space Z)) ?_)
  exact fun _ _ h ↦ (List.cons.inj (node.inj h)).1

instance : Uncountable (Space Z) :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans ((cantor _).trans huge))

variable [TopologicalSpace Z] [Fact (#Z ≤ 2 ^ 𝔠)]

theorem crowded (x : Tree) : ¬IsOpen ({x} : Set Tree) := Branch.crowded k upper x

theorem dense : DenseRange (node : Tree → Space Z) := by
  rintro (z | x)
  · exact closure_mono (range_comp_subset_range _ _) (marked z)
  · exact subset_closure (mem_range_self x)

theorem notCountablyTight : ¬CountablyTightSpace (Space Z) := by
  intro h
  let x : Tree := Branch.pt k []
  obtain ⟨A, hn, hc, _⟩ := Branch.witness k upper x
  obtain ⟨D, hs, hd, hx⟩ := h.out (node '' A) (node x)
    (image_closure_subset_closure_image treeEmbedding.continuous (mem_image_of_mem _ hc))
  refine (Branch.bound k x).not_ge ((treeLower x ?_ hx).trans (mk_le_aleph0_iff.mpr hd.to_subtype))
  intro hy
  obtain ⟨y, hY, he⟩ := hs hy
  exact hn (node.inj he ▸ hY)

theorem notCoherent [T1Space Z] (hn : ¬CoherentSpace Z) : ¬CoherentSpace (Space Z) := by
  intro h
  apply hn
  refine ⟨fun A B hA _ hB _ ↦ ?_⟩
  have hf := baseEmbedding (Z := Z)
  have hi := h.isCompact_inter _ _
    (hA.image hf.continuous) (SmythPowerdomain.isSaturated_of_t1Space _)
    (hB.image hf.continuous) (SmythPowerdomain.isSaturated_of_t1Space _)
  rw [← image_inter hf.injective] at hi
  exact hf.isInducing.isCompact_iff.mpr hi

private theorem discreteInside (V : Set (Space Z)) (hv : IsOpen V)
    (hx : node (Branch.pt k []) ∈ V) :
    ∃ D ⊆ V, D.Infinite ∧ ∀ A ⊆ D, IsClosed A := by
  let x : Tree := Branch.pt k []
  have hi : (node ⁻¹' V).Infinite := fun hf ↦ crowded x
    (isOpen_singleton_of_finite_mem_nhds x ((hv.preimage treeEmbedding.continuous).mem_nhds hx) hf)
  obtain ⟨E, hs, hc, he⟩ := hi.exists_subset_countable_infinite
  refine ⟨node '' E, image_subset_iff.mpr hs, he.image treeEmbedding.injective.injOn, ?_⟩
  intro A ha
  have hs' : node ⁻¹' A ⊆ E := (preimage_mono ha).trans
    (preimage_image_eq _ treeEmbedding.injective).subset
  have hh := closedNodes (Z := Z) (node ⁻¹' A) (hc.mono hs')
  rwa [image_preimage_eq_of_subset (ha.trans (image_subset_range _ _))] at hh

theorem notLimitPointCompact :
    ¬ (∀ s : Set (Space Z), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  obtain ⟨D, _, hi, hc⟩ := discreteInside (Z := Z) _ isOpen_univ trivial
  obtain ⟨x, hx⟩ := h D hi
  have ho := (hc (D \ {x}) sdiff_subset).isOpen_compl
  obtain ⟨y, ⟨hy, hyD⟩, hne⟩ := accPt_iff_nhds.mp hx _ (ho.mem_nhds (fun hh ↦ hh.2 rfl))
  exact hy ⟨hyD, hne⟩

theorem notCountablyCompact : ¬CountablyCompactSpace (Space Z) := by
  intro h
  refine notLimitPointCompact (Z := Z) fun s hs ↦ ?_
  obtain ⟨x, _, hx⟩ := h.isCountablyCompact_univ.exists_accPt_of_infinite (subset_univ s) hs
  exact ⟨x, hx⟩

theorem notWeak : ¬WeaklyLocallyCompactSpace (Space Z) := by
  intro h
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds (node (Branch.pt k []) : Space Z)
  obtain ⟨V, hs, ho, hv⟩ := mem_nhds_iff.mp hx
  obtain ⟨D, hd, hi, hc⟩ := discreteInside V ho hv
  apply hi
  apply (hk.of_isClosed_subset (hc _ Subset.rfl) (hd.trans hs)).finite
  exact isDiscrete_iff_forall_mem_exists_isClosed.mpr fun s hs ↦
    ⟨s, hc s hs, inter_eq_self_of_subset_left hs⟩

theorem notCore : ¬CoreCompactSpace (Space Z) := by
  intro h
  obtain ⟨V, ho, hx, hw⟩ := h.exists_wayBelowOpen _ isOpen_univ (node (Branch.pt k [])) trivial
  obtain ⟨D, hs, hinf, hc⟩ := discreteInside V ho hx
  let C := {U : Set (Space Z) | IsOpen U ∧ (U ∩ D).Subsingleton}
  have hcov : Set.univ ⊆ ⋃₀ C := by
    intro y _
    refine mem_sUnion.mpr ⟨(D \ {y})ᶜ, ⟨(hc _ sdiff_subset).isOpen_compl, ?_⟩,
      fun hy ↦ hy.2 rfl⟩
    exact subsingleton_of_forall_eq y fun z hz ↦ by_contra fun hn ↦ hz.1 ⟨hz.2, hn⟩
  obtain ⟨F, hf, hfin, hsub⟩ := hw.2 C (fun _ hu ↦ hu.1) hcov
  apply hinf
  apply (hfin.biUnion (t := fun U ↦ U ∩ D) fun U hu ↦ (hf hu).2.finite).subset
  intro z hz
  obtain ⟨U, hu, hzU⟩ := mem_sUnion.mp (hsub (hs hz))
  exact mem_iUnion₂.mpr ⟨U, hu, hzU, hz⟩

/-- The unused letters on the first level give an open partition indexed by the reals. -/
theorem partition :
    ∃ f : Space Z → ℝ, Function.Surjective f ∧ ∀ V, IsOpen (f ⁻¹' V) := by
  let e : ℝ ↪ CellIndex := ⟨fun r ↦ assign Z (.inr r),
    fun _ _ h ↦ Sum.inr.inj ((assign Z).injective h)⟩
  let g : CellIndex → ℝ := Function.extend e id (fun _ ↦ 0)
  let f : Space Z → ℝ
    | base _ => 0
    | node x => (Branch.val k x).getLast?.elim 0 g
  refine ⟨f, fun r ↦ ⟨node (Branch.pt k [e r]), e.injective.extend_apply id (fun _ ↦ 0) r⟩, ?_⟩
  intro V
  refine ⟨?_, ?_, ?_⟩
  · change IsOpen ((fun _ : Z ↦ (0 : ℝ)) ⁻¹' V)
    by_cases h : (0 : ℝ) ∈ V
    · simp [Set.preimage, h]
    · simp [Set.preimage, h]
  · intro x hx
    refine ⟨range e, mk_range_le.trans_lt (mk_real.trans_lt (large x)), ?_⟩
    rintro y (rfl | ⟨i, hi, hiy⟩)
    · exact hx
    have he : f (node y) = f (node x) := by
      obtain ⟨l, hl⟩ := hiy
      change (Branch.val k y).getLast?.elim 0 g = (Branch.val k x).getLast?.elim 0 g
      rw [← hl, List.getLast?_append_cons]
      cases h : Branch.val k x with
      | nil => exact Function.extend_apply' (f := e) id (fun _ ↦ 0) i hi
      | cons j t => rw [← List.singleton_append, List.getLast?_append_of_ne_nil _ (by simp)]
    exact show f (node y) ∈ V from he.symm ▸ (show f (node x) ∈ V from hx)
  · intro z hz
    refine countable_empty.mono ?_
    intro r hr
    have hn : assign Z (.inl (z, r)) ∉ range e := by
      rintro ⟨s, he⟩
      cases (assign Z).injective he
    have he : f (node (mark z r)) = 0 :=
      Function.extend_apply' (f := e) id (fun _ ↦ 0) _ hn
    exact (hr (show f (node (mark z r)) ∈ V from he.symm ▸ (show (0 : ℝ) ∈ V from hz))).elim

theorem notConnected : ¬ PreconnectedSpace (Space Z) := by
  intro h
  obtain ⟨f, hs, ho⟩ := partition (Z := Z)
  obtain ⟨x, hx⟩ := hs 0
  obtain ⟨y, hy⟩ := hs 1
  have hc : IsClopen (f ⁻¹' {0}) := ⟨isOpen_compl_iff.mp (ho {0}ᶜ), ho _⟩
  have h0 : f y = 0 := show y ∈ f ⁻¹' {0} by rw [hc.eq_univ ⟨x, hx⟩]; trivial
  exact one_ne_zero (hy.symm.trans h0)

theorem notPseudo : ¬PseudocompactSpace (Space Z) := by
  intro h
  obtain ⟨f, hs, ho⟩ := partition (Z := Z)
  have hf : Continuous f := continuous_def.mpr fun V _ ↦ ho V
  obtain ⟨a, ha⟩ := (h.bddAbove_and_bddBelow_range ⟨f, hf⟩).1
  obtain ⟨b, hb⟩ := exists_gt a
  exact hb.not_ge (ha (hs b))

theorem notLindelof : ¬LindelofSpace (Space Z) := by
  intro h
  obtain ⟨f, hs, ho⟩ := partition (Z := Z)
  have hc : Set.univ ⊆ ⋃ r : ℝ, f ⁻¹' {r} := fun x _ ↦ mem_iUnion.mpr ⟨f x, rfl⟩
  obtain ⟨D, hd, hcov⟩ := isLindelof_univ.elim_countable_subcover _ (fun r ↦ ho {r}) hc
  apply not_countable_univ (α := ℝ)
  refine hd.mono ?_
  intro r _
  obtain ⟨x, hx⟩ := hs r
  obtain ⟨s, hs, he⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  exact (show s = r from (show f x = s from he).symm.trans hx) ▸ hs

theorem notCCC :
    ¬(∀ S : Set (Set (Space Z)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) := by
  intro h
  obtain ⟨f, hs, ho⟩ := partition (Z := Z)
  let U := fun r ↦ f ⁻¹' {r}
  have hc : (range U).Countable := by
    apply h
    · rintro _ ⟨r, rfl⟩
      exact ⟨ho _, hs r⟩
    · rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hn
      exact disjoint_left.mpr fun x hx hy ↦ hn (congrArg U
        ((show f x = r from hx).symm.trans (show f x = s from hy)))
  have hi : Function.Injective U := by
    intro r s he
    obtain ⟨x, hx⟩ := hs r
    exact hx.symm.trans (show x ∈ U s from he ▸ (show x ∈ U r from hx))
  have hle := mk_le_aleph0_iff.mpr hc.to_subtype
  rw [mk_range_eq U hi, mk_real] at hle
  exact aleph0_lt_continuum.not_ge hle

theorem notRelative : ¬LocallyRelativelyCompactSpace (Space Z) := by
  intro h
  apply notWeak (Z := Z)
  constructor
  intro x
  obtain ⟨K, hx, _, hk⟩ := locallyRelativelyCompactSpace_iff_closed.mp h x
  exact ⟨K, hk, hx⟩

theorem meagre : IsMeagre (Set.univ : Set (Space Z)) := by
  let U := fun n : ℕ ↦ {x : Tree | n ≤ (Branch.val k x).length}
  have ho (n : ℕ) : IsOpen (U n) := by
    intro x hx
    exact ⟨∅, Branch.empty_lt k x, fun _ hy ↦ le_trans hx (Branch.basic_suffix k hy).length_le⟩
  have hd (n : ℕ) : Dense (U n) := by
    induction n with
    | zero => exact fun x ↦ subset_closure (Nat.zero_le _)
    | succ n ih =>
      rw [dense_iff_inter_open]
      intro V hv hn
      obtain ⟨x, hx, hxu⟩ := ih.inter_open_nonempty V hv hn
      obtain ⟨S, hs, hsub⟩ := hv x hx
      have hs' : S ≠ Set.univ := by
        rintro rfl
        rw [mk_univ] at hs
        exact hs.not_ge (upper _)
      obtain ⟨i, hi⟩ := nonempty_compl.mpr hs'
      exact ⟨Branch.pt k (i :: Branch.val k x), hsub (Or.inr ⟨i, hi, List.suffix_refl _⟩),
        Nat.succ_le_succ hxu⟩
  have hf := treeEmbedding (Z := Z)
  have hres : (⋂ n, node '' U n) ∈ residual (Space Z) :=
    countable_iInter_mem.mpr fun n ↦
      residual_of_dense_open (hf.isOpenMap _ (ho n)) (dense.dense_image hf.continuous (hd n))
  refine Filter.mem_of_superset hres fun y hy ↦ ?_
  obtain ⟨x, _, rfl⟩ := mem_iInter.mp hy 0
  obtain ⟨z, hz, he⟩ := mem_iInter.mp hy ((Branch.val k x).length + 1)
  have hzx := node.inj he
  subst z
  exact (Nat.not_succ_le_self _ hz).elim

theorem notBaire : ¬BaireSpace (Space Z) :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ (univ_nonempty (α := Space Z)) meagre

/-- Partition the markers of a base point into two uncountable families.
The corresponding unions of subtrees are disjoint open sets with the
base point in both closures. -/
theorem notExtremal (z : Z) : ¬ExtremallyDisconnected (Space Z) := by
  intro h
  obtain ⟨e⟩ : Nonempty ((Bool × ℝ) ↪ ℝ) := by
    apply (Cardinal.le_def _ _).mp
    rw [mk_prod, lift_id, lift_id, mk_bool, mk_real]
    exact (Cardinal.mul_eq_right aleph0_le_continuum
      ((by simp : (2 : Cardinal) ≤ ℵ₀).trans aleph0_le_continuum) (by simp)).le
  let U := fun b : Bool ↦ (node : Tree → Space Z) ''
    (⋃ r : ℝ, Branch.basic k (mark z (e (b, r))) ∅)
  have ho (b : Bool) : IsOpen (U b) := treeEmbedding.isOpenMap _
    (isOpen_iUnion fun _ ↦ Branch.basic_open k _ _ (Branch.empty_lt k _))
  have hd : Disjoint (U false) (U true) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    have he' := node.inj he
    subst y
    obtain ⟨r, hr⟩ := mem_iUnion.mp hx
    obtain ⟨s, hs⟩ := mem_iUnion.mp hy
    have heq := List.suffix_of_suffix_length_le (Branch.basic_suffix k hr)
      (Branch.basic_suffix k hs) le_rfl
    have hmark : mark z (e (false, r)) = mark z (e (true, s)) := heq.eq_of_length rfl
    cases e.injective (mark_inj hmark).2
  have hc (b : Bool) : base z ∈ closure (U b) := by
    apply mem_closure_iff.mpr
    intro V hv hz
    by_contra hn
    have hi : Function.Injective (fun r : ℝ ↦ e (b, r)) :=
      fun _ _ h ↦ congrArg Prod.snd (e.injective h)
    apply not_countable_univ (α := ℝ)
    refine ((hv.2.2 z hz).preimage hi).mono ?_
    intro r _ hr
    exact hn ⟨_, hr, _, mem_iUnion.mpr ⟨r, Branch.mem_basic _ _ _⟩, rfl⟩
  exact disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
    hd (ho false) (ho true)) (hc false) (hc true)

/-- In a T₁ space, an irreducible set meeting an open Hausdorff chart is a singleton.
Its trace in the chart is both dense in the set and closed in the ambient space. -/
theorem singleton_of_chart {X A : Type} [TopologicalSpace X] [T1Space X]
    [TopologicalSpace A] [T2Space A] {f : A → X} (hf : IsOpenEmbedding f)
    {S : Set X} (hs : IsPreirreducible S) {a : A} (ha : f a ∈ S) :
    S = {f a} := by
  have hd := (isPreirreducible_iff_subset_closure_inter_open S).mp hs
    _ hf.isOpen_range ⟨_, ha, mem_range_self a⟩
  refine Subset.antisymm (hd.trans (closure_minimal ?_ isClosed_singleton))
    (singleton_subset_iff.mpr ha)
  rintro _ ⟨hx, b, rfl⟩
  exact congrArg f ((hs.preimage hf).subsingleton hx ha)

/-- A sober T₁ base yields a sober envelope. Irreducible sets missing the open tree
are irreducible in the original space. -/
theorem sober [T1Space Z] [SoberSpace Z] : SoberSpace (Space Z) where
  toT0Space := inferInstance
  sober := by
    intro S hs hc
    by_cases ht : ∃ x : Tree, node x ∈ S
    · obtain ⟨x, hx⟩ := ht
      exact ⟨node x, closure_singleton.trans (singleton_of_chart treeEmbedding hs.2 hx).symm⟩
    have hb : S ⊆ range (base : Z → Space Z) := by
      rintro (z | x) hx
      · exact mem_range_self z
      · exact (ht ⟨x, hx⟩).elim
    have he := baseEmbedding (Z := Z)
    have hi : IsIrreducible (base ⁻¹' S : Set Z) := by
      obtain ⟨x, hx⟩ := hs.1
      obtain ⟨z, rfl⟩ := hb hx
      refine ⟨⟨z, hx⟩, ?_⟩
      rintro U V hu hv ⟨u, hsu, hu'⟩ ⟨v, hsv, hv'⟩
      obtain ⟨A, ha, rfl⟩ := he.isInducing.isOpen_iff.mp hu
      obtain ⟨B, hB, rfl⟩ := he.isInducing.isOpen_iff.mp hv
      obtain ⟨y, hy, h⟩ := hs.2 A B ha hB ⟨base u, hsu, hu'⟩ ⟨base v, hsv, hv'⟩
      obtain ⟨w, rfl⟩ := hb hy
      exact ⟨w, hy, h⟩
    obtain ⟨z, hz⟩ := QuasiSober.sober hi (hc.preimage he.continuous)
    change closure {z} = base ⁻¹' S at hz
    refine ⟨base z, ?_⟩
    change closure {base z} = S
    rw [closure_singleton] at hz ⊢
    simpa only [image_singleton, image_preimage_eq_of_subset hb] using congrArg (Set.image base) hz

end TopologyByExample.Spaces.RigidEnvelope
