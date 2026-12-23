/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IsolatedLayers
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Spaces.MADPsiSpace

/-!
# A maximal almost disjoint family with cofinite neighbourhoods

Add to the natural numbers one point for each member of an infinite maximal almost disjoint family.
The natural numbers are isolated, and an open set containing the point of a member contains almost
all elements of the member and the points of all but finitely many members. The space is compact,
coherent, locally compact, semiregular and strongly Choquet, but it is not well-filtered, as the
added points form a closed set with the cofinite topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.MadCofinite

/-- The index set of the added points. -/
abbrev Member := ↥infiniteMADFamily

/-- The natural numbers together with one point for each member of the family. -/
def Space := ℕ ⊕ Member

/-- A natural number as a point of the space. -/
def nat (n : ℕ) : Space := Sum.inl n

/-- The point of a member of the family. -/
def pt (a : Member) : Space := Sum.inr a

theorem nat_injective : Function.Injective nat := Sum.inl_injective

theorem pt_injective : Function.Injective pt := Sum.inr_injective

theorem nat_ne_pt (n : ℕ) (a : Member) : nat n ≠ pt a := Sum.inl_ne_inr

/-- Case analysis on the points. -/
@[elab_as_elim]
theorem rec' {p : Space → Prop} (h : ∀ n, p (nat n)) (h' : ∀ a, p (pt a)) (x) : p x :=
  Sum.rec h h' x

theorem infinite_member (a : Member) : a.val.Infinite :=
  maximal_infiniteMADFamily.infinite_members a.val a.property

theorem finite_inter {a b : Member} (h : a ≠ b) : (a.val ∩ b.val).Finite :=
  maximal_infiniteMADFamily.finite_inter a.property b.property fun e ↦ h (Subtype.ext e)

instance : Infinite Member := infinite_infiniteMADFamily.to_subtype

/-- An open set containing an added point contains almost all added points and almost all elements
of the corresponding member. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ a, pt a ∈ U → {b | pt b ∉ U}.Finite ∧ {n ∈ a.val | nat n ∉ U}.Finite
  isOpen_univ := by simp
  isOpen_inter U V hU hV a ha := by
    refine ⟨((hU a ha.1).1.union (hV a ha.2).1).subset fun b hb ↦ ?_,
      ((hU a ha.1).2.union (hV a ha.2).2).subset fun n hn ↦ ?_⟩
    · exact not_and_or.mp hb
    · exact (not_and_or.mp hn.2).imp (.intro hn.1) (.intro hn.1)
  isOpen_sUnion S hS a := fun ⟨U, hU, ha⟩ ↦
    ⟨(hS U hU a ha).1.subset fun _ hb hn ↦ hb ⟨U, hU, hn⟩,
      (hS U hU a ha).2.subset fun _ hn ↦ ⟨hn.1, fun h ↦ hn.2 ⟨U, hU, h⟩⟩⟩

theorem isOpen_iff {U : Set Space} : IsOpen U ↔
    ∀ a, pt a ∈ U → {b | pt b ∉ U}.Finite ∧ {n ∈ a.val | nat n ∉ U}.Finite := Iff.rfl

theorem isOpen_nat (n : ℕ) : IsOpen ({nat n} : Set Space) := fun a h ↦
  (nat_ne_pt n a h.symm).elim

instance t1Space : T1Space Space where
  t1 x := by
    rw [← isOpen_compl_iff]
    refine isOpen_iff.mpr fun a _ ↦ ⟨?_, ?_⟩
    · refine ((finite_singleton x).preimage pt_injective.injOn).subset fun b hb ↦ ?_
      exact not_not.mp hb
    · refine ((finite_singleton x).preimage nat_injective.injOn).subset fun n hn ↦ ?_
      exact not_not.mp hn.2

/-- Every infinite set of natural numbers has an infinite subset with a closed limit. -/
theorem exists_limit {T : Set Space} (hT : T ⊆ range nat) (hi : T.Infinite) :
    ∃ a : Member, (T ∩ nat '' a.val).Infinite ∧ ClosedLimit (T ∩ nat '' a.val) (pt a) := by
  obtain ⟨E, rfl⟩ := subset_range_iff_exists_image_eq.mp hT
  obtain ⟨a, ha, hE⟩ := maximal_infiniteMADFamily.meets_infinite E hi.of_image
  refine ⟨⟨a, ha⟩, ?_, ?_, fun U hU hx ↦ ?_⟩
  · rw [← image_inter nat_injective, inter_comm]
    exact hE.image nat_injective.injOn
  · rw [← isOpen_compl_iff]
    refine isOpen_iff.mpr fun b hb ↦ ⟨?_, ?_⟩
    · refine (finite_singleton ⟨a, ha⟩).subset fun c hc ↦ ?_
      rcases not_not.mp hc with h | ⟨_, n, _, h⟩
      · exact pt_injective h
      · exact (nat_ne_pt _ _ h).elim
    · have hne : b ≠ ⟨a, ha⟩ := fun h ↦ hb (h ▸ mem_insert _ _)
      refine (finite_inter hne).subset fun n hn ↦ ⟨hn.1, ?_⟩
      rcases not_not.mp hn.2 with h | ⟨_, m, hm, h⟩
      · exact (nat_ne_pt _ _ h).elim
      · exact nat_injective h ▸ hm
  · refine ((hU _ hx).2.image nat).subset ?_
    rintro _ ⟨⟨_, n, hn, rfl⟩, hnU⟩
    exact ⟨n, ⟨hn, hnU⟩, rfl⟩

/-- Every set of added points is compact. -/
theorem isCompact_of_subset {K : Set Space} (hK : K ⊆ range pt) : IsCompact K := by
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨a, rfl⟩ := hK hx
  have hf : (K \ U i).Finite := ((hU i a hi).1.image pt).subset fun y hy ↦ by
    obtain ⟨b, rfl⟩ := hK hy.1
    exact ⟨b, hy.2, rfl⟩
  obtain ⟨t, ht⟩ := hf.isCompact.elim_finite_subcover U hU (sdiff_subset.trans hcov)
  classical
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  rw [Finset.set_biUnion_insert]
  exact (em (y ∈ U i)).elim .inl fun hn ↦ .inr (ht ⟨hy, hn⟩)

theorem isolatedLayer : IsolatedLayer (range nat) where
  isOpen_singleton := by
    rintro _ ⟨n, rfl⟩
    exact isOpen_nat n
  isCompact K hK := isCompact_of_subset fun x hx ↦ by
    induction x using rec' with
    | h n => exact (hK hx (mem_range_self n)).elim
    | h' a => exact mem_range_self a
  exists_limit T hT hi := by
    obtain ⟨a, ha, h⟩ := exists_limit hT hi
    exact ⟨_, inter_subset_left, ha, _, h⟩

instance compactSpace : CompactSpace Space := isolatedLayer.compactSpace

theorem coherentSpace : CoherentSpace Space := isolatedLayer.coherentSpace

/-- Remove from a set the members whose points it omits. -/
def trim (U : Set Space) : Set Space := U \ {x | ∃ b, pt b ∉ U ∧ ∃ n ∈ b.val, nat n = x}

theorem trim_subset (U : Set Space) : trim U ⊆ U := sdiff_subset

theorem pt_mem_trim {U : Set Space} {a : Member} : pt a ∈ trim U ↔ pt a ∈ U :=
  ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun ⟨_, _, n, _, hn⟩ ↦ nat_ne_pt n a hn⟩⟩

theorem isOpen_trim {U : Set Space} (hU : IsOpen U) : IsOpen (trim U) := by
  refine isOpen_iff.mpr fun a ha ↦ ?_
  have hUa := hU a (pt_mem_trim.mp ha)
  simp only [pt_mem_trim]
  refine ⟨hUa.1, (hUa.2.union (hUa.1.biUnion (t := fun b ↦ a.val ∩ b.val) fun b hb ↦
    finite_inter fun h ↦ hb (h ▸ pt_mem_trim.mp ha))).subset fun n hn ↦ ?_⟩
  by_cases h : nat n ∈ U
  · obtain ⟨b, hb, m, hm, he⟩ : ∃ b, pt b ∉ U ∧ ∃ m ∈ b.val, nat m = nat n := by
      by_contra h'
      exact hn.2 ⟨h, h'⟩
    exact .inr (mem_iUnion₂.mpr ⟨b, hb, hn.1, nat_injective he ▸ hm⟩)
  · exact .inl ⟨hn.1, h⟩

/-- Trimmed sets are compact. -/
theorem isCompact_trim (U : Set Space) : IsCompact (trim U) := by
  refine isolatedLayer.isCompact_iff.mpr fun T hT hD hi x hx ↦ ?_
  obtain ⟨a, ha, h⟩ := exists_limit hD hi
  have hxa : x = pt a := by
    by_contra hne
    refine ha (((hx.finite_sdiff _ h.isClosed.isOpen_compl fun hn ↦ hn.elim hne fun hn ↦ ?_)).subset
      fun y hy ↦ ⟨hy.1, fun hn ↦ hn (.inr hy)⟩)
    obtain ⟨n, rfl⟩ := hD hn.1
    exact hi (((hx.finite_sdiff _ (isOpen_nat n) rfl).union (finite_singleton (nat n))).subset
      fun y hy ↦ (em (y ∈ ({nat n} : Set Space))).elim .inr fun hn ↦ .inl ⟨hy, hn⟩)
  rw [hxa, pt_mem_trim]
  by_contra hn
  obtain ⟨_, hy, n, hna, rfl⟩ := ha.nonempty
  exact (hT hy).2 ⟨a, hn, n, hna, rfl⟩

theorem locallyCompactSpace : LocallyCompactSpace Space where
  local_compact_nhds x N hN := by
    obtain ⟨U, hUN, hU, hx⟩ := mem_nhds_iff.mp hN
    induction x using rec' with
    | h n => exact ⟨{nat n}, (isOpen_nat n).mem_nhds rfl, singleton_subset_iff.mpr (hUN hx),
        isCompact_singleton⟩
    | h' a => exact ⟨trim U, (isOpen_trim hU).mem_nhds (pt_mem_trim.mpr hx),
        (trim_subset U).trans hUN, isCompact_trim U⟩

theorem interior_closure_trim {U : Set Space} (hU : IsOpen U) :
    interior (closure (trim U)) = trim U := by
  refine (interior_maximal subset_closure (isOpen_trim hU)).antisymm' fun x hx ↦ ?_
  have hn (n : ℕ) (h : nat n ∈ closure (trim U)) : nat n ∈ trim U := by
    obtain ⟨_, rfl, h⟩ := mem_closure_iff.mp h _ (isOpen_nat n) rfl
    exact h
  induction x using rec' with
  | h n => exact hn n (interior_subset hx)
  | h' a =>
    by_contra ha
    refine infinite_member a ((isOpen_iff.mp isOpen_interior a hx).2.subset fun n hna ↦
      ⟨hna, fun h ↦ ?_⟩)
    exact (hn n (interior_subset h)).2 ⟨a, fun h ↦ ha (pt_mem_trim.mpr h), n, hna, rfl⟩

theorem semiregularSpace : SemiregularSpace Space := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU ▸ isOpen_interior)
    fun x U hx hU ↦ ?_⟩
  induction x using rec' with
  | h n =>
    refine ⟨{nat n}, ?_, rfl, singleton_subset_iff.mpr hx⟩
    change interior (closure _) = _
    rw [isClosed_singleton.closure_eq, (isOpen_nat n).interior_eq]
  | h' a => exact ⟨trim U, interior_closure_trim hU, pt_mem_trim.mpr hx, trim_subset U⟩

theorem sequentialSpace : SequentialSpace Space where
  isClosed_of_seq S hS := by
    rw [← isOpen_compl_iff]
    refine isOpen_iff.mpr fun a ha ↦ ⟨?_, ?_⟩ <;> by_contra hi <;> refine ha ?_
    · let e := Set.Infinite.natEmbedding _ hi
      refine hS (x := fun k ↦ pt (e k).val) (fun k ↦ not_not.mp (e k).property)
        (tendsto_nhds.mpr fun U hU hx ↦ ?_)
      have hinj : Function.Injective fun k ↦ (e k).val := Subtype.val_injective.comp e.injective
      rw [← Nat.cofinite_eq_atTop]
      refine mem_of_superset (hinj.tendsto_cofinite (hU a hx).1.compl_mem_cofinite) fun k hk ↦ ?_
      by_contra hn
      exact hk hn
    · let e := Set.Infinite.natEmbedding _ hi
      refine hS (x := fun k ↦ nat (e k).val) (fun k ↦ not_not.mp (e k).property.2)
        (tendsto_nhds.mpr fun U hU hx ↦ ?_)
      have hinj : Function.Injective fun k ↦ (e k).val := Subtype.val_injective.comp e.injective
      rw [← Nat.cofinite_eq_atTop]
      refine mem_of_superset (hinj.tendsto_cofinite (hU a hx).2.compl_mem_cofinite) fun k hk ↦ ?_
      by_contra hn
      exact hk ⟨(e k).property.1, hn⟩

/-- The family is uncountable. -/
instance uncountable_member : Uncountable Member := by
  have : Uncountable (ℕ → Bool) := by
    rw [← Cardinal.aleph0_lt_mk_iff]
    simpa using Cardinal.cantor Cardinal.aleph0
  refine (Function.Injective.uncountable (α := ℕ → Bool)
    (f := fun x ↦ (⟨(Ellentuck.branch x).val, binaryBranchFamily_subset_infiniteMADFamily
      (mem_range_self x)⟩ : Member)) fun x y h ↦ ?_)
  exact injective_binaryBranch (congrArg (fun a : Member ↦ a.val) h)

theorem stronglyChoquetSpace : StronglyChoquetSpace Space := by
  refine StronglyChoquetSpace.tactic (fun _ x _ V ↦ x ∈ range nat → V ⊆ {x}) ?_ ?_
  · intro _ x U hU
    by_cases h : x ∈ range nat
    · obtain ⟨n, rfl⟩ := h
      exact ⟨{nat n}, (isOpen_nat n).mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hU),
        fun _ ↦ Subset.rfl⟩
    · exact ⟨U, hU, Subset.rfl, fun h' ↦ (h h').elim⟩
  · intro x U hU ha h
    by_cases hx : ∃ n, x n ∈ range nat
    · obtain ⟨n, hn⟩ := hx
      obtain ⟨V, _, _, hV, hUV⟩ := h n
      refine ⟨x n, fun m ↦ ?_⟩
      rcases le_or_gt m n with hm | hm
      · exact ha hm (mem_of_mem_nhds (hU n))
      · have := hV hn (hUV (ha hm (mem_of_mem_nhds (hU m))))
        exact this ▸ mem_of_mem_nhds (hU m)
    · push Not at hx
      have hc (n : ℕ) : {b | pt b ∉ U n}.Finite := by
        obtain ⟨W, hWU, hW, hxW⟩ := mem_nhds_iff.mp (hU n)
        have hy := hx n
        generalize x n = y at hxW hy
        induction y using rec' with
        | h k => exact (hy (mem_range_self k)).elim
        | h' a => exact (hW a hxW).1.subset fun b hb h ↦ hb (hWU h)
      obtain ⟨b, hb⟩ : ∃ b, b ∉ ⋃ n, {b | pt b ∉ U n} := by
        by_contra! h
        exact not_countable_univ ((countable_iUnion fun n ↦ (hc n).countable).mono fun b _ ↦ h b)
      exact ⟨pt b, fun n ↦ by
        by_contra hn
        exact hb (mem_iUnion.mpr ⟨n, hn⟩)⟩

theorem omegaRothberger : CoverGames.Wins .omega .one .sequence Space := by
  obtain ⟨a⟩ := (inferInstance : Nonempty Member)
  refine omegaRothberger_of_countable_compl (finite_singleton (pt a)) fun U hU ha ↦ ?_
  refine (((hU a (ha rfl)).1.countable.image pt).union (countable_range nat)).mono fun x hx ↦ ?_
  induction x using rec' with
  | h n => exact .inr (mem_range_self n)
  | h' b => exact .inl ⟨b, hx, rfl⟩

theorem not_wellFilteredSpace : ¬WellFilteredSpace Space := by
  classical
  intro _
  let K (F : Finset Member) : Set Space := pt '' (F : Set Member)ᶜ
  have hdir : DirectedOn (· ⊇ ·) (range K) := by
    rintro _ ⟨F, rfl⟩ _ ⟨G, rfl⟩
    refine ⟨_, ⟨F ∪ G, rfl⟩, image_mono ?_, image_mono ?_⟩ <;>
      simp only [compl_subset_compl, Finset.coe_union, subset_union_left, subset_union_right]
  have hcs : ∀ C ∈ range K, IsCompact C ∧ IsSaturated C := by
    rintro _ ⟨F, rfl⟩
    refine ⟨isCompact_of_subset (image_subset_range _ _),
      isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ ?_⟩
    exact (specLE_iff_specializes.1 hxy).eq ▸ hx
  have hint : ⋂₀ range K ⊆ ∅ := by
    intro x hx
    obtain ⟨a, _, rfl⟩ := hx _ ⟨∅, rfl⟩
    obtain ⟨b, hb, h⟩ := hx _ ⟨{a}, rfl⟩
    exact hb (by simp [pt_injective h])
  obtain ⟨_, ⟨F, rfl⟩, hF⟩ := WellFilteredSpace.exists_subset_of_sInter_subset (range K)
    (range_nonempty _) hdir hcs ∅ isOpen_empty hint
  obtain ⟨a, ha⟩ := F.finite_toSet.infinite_compl.nonempty
  exact hF ⟨a, ha, rfl⟩

theorem not_kcSpace : ¬KCSpace Space := by
  intro h
  obtain ⟨a⟩ := (inferInstance : Nonempty Member)
  have hc := h.isClosed_of_isCompact (pt '' {a}ᶜ) (isCompact_of_subset (image_subset_range _ _))
  refine (finite_singleton a).infinite_compl ((isOpen_iff.mp hc.isOpen_compl a ?_).1.subset ?_)
  · rintro ⟨b, hb, h⟩
    exact hb (pt_injective h)
  · exact fun b hb hn ↦ hn ⟨b, hb, rfl⟩

open Classical in
/-- Collapse one member and its point to the point of another member. -/
noncomputable def collapse (a b : Member) : Space → Space
  | .inl n => if n ∈ a.val then pt b else nat n
  | .inr c => if c = a then pt b else pt c

theorem collapse_nat {a b : Member} {n : ℕ} (h : n ∉ a.val) : collapse a b (nat n) = nat n :=
  ite_eq_right h

theorem collapse_nat_mem {a b : Member} {n : ℕ} (h : n ∈ a.val) : collapse a b (nat n) = pt b :=
  ite_eq_left h

theorem collapse_pt {a b c : Member} (h : c ≠ a) : collapse a b (pt c) = pt c := ite_eq_right h

theorem collapse_pt_self {a b : Member} : collapse a b (pt a) = pt b := ite_eq_left rfl

theorem continuous_collapse (a b : Member) : Continuous (collapse a b) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr fun c hc ↦ ?_
  have hfin : {d | pt d ∉ U}.Finite := by
    by_cases h : c = a
    · subst h
      exact (hU b (by simpa [collapse_pt_self] using hc)).1
    · exact (hU c (by simpa [collapse_pt h] using hc)).1
  constructor
  · refine (hfin.union (finite_singleton a)).subset fun d hd ↦ ?_
    by_cases h : d = a
    · exact .inr h
    · exact .inl fun hn ↦ hd (by simpa [collapse_pt h] using hn)
  · by_cases h : c = a
    · subst h
      refine finite_empty.subset
        fun n (hn : n ∈ c.val ∧ nat n ∉ collapse c b ⁻¹' U) ↦ hn.2 ?_
      rw [mem_preimage, collapse_pt_self] at hc
      rwa [mem_preimage, collapse_nat_mem hn.1]
    · rw [mem_preimage, collapse_pt h] at hc
      refine ((hU c hc).2.union (finite_inter h)).subset
        fun n (hn : n ∈ c.val ∧ nat n ∉ collapse a b ⁻¹' U) ↦ ?_
      by_cases hna : n ∈ a.val
      · exact .inr ⟨hn.1, hna⟩
      · exact .inl ⟨hn.1, fun hU' ↦ hn.2 (by rwa [mem_preimage, collapse_nat hna])⟩

theorem not_closedRetracts : ¬ClosedRetracts Space := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne Member
  have hn (x : Space) : collapse a b x ≠ pt a := by
    induction x using rec' with
    | h n =>
      by_cases hn : n ∈ a.val
      · rw [collapse_nat_mem hn]
        exact fun h ↦ hab (pt_injective h).symm
      · rw [collapse_nat hn]
        exact nat_ne_pt n a
    | h' c =>
      by_cases hc : c = a
      · rw [hc, collapse_pt_self]
        exact fun h ↦ hab (pt_injective h).symm
      · rw [collapse_pt hc]
        exact fun h ↦ hc (pt_injective h)
  have hc := h.out (range (collapse a b)) _ (continuous_collapse a b) mem_range_self <| by
    rintro _ ⟨x, rfl⟩
    have hb : collapse a b (pt b) = pt b := collapse_pt hab.symm
    induction x using rec' with
    | h n =>
      by_cases hn : n ∈ a.val
      · rw [collapse_nat_mem hn, hb]
        rfl
      · rw [collapse_nat hn, collapse_nat hn]
        rfl
    | h' c =>
      by_cases hc : c = a
      · rw [hc, collapse_pt_self, hb]
        rfl
      · rw [collapse_pt hc, collapse_pt hc]
        rfl
  refine (finite_singleton a).infinite_compl ((isOpen_iff.mp hc.isOpen_compl a ?_).1.subset ?_)
  · rintro ⟨x, hx⟩
    exact hn x hx
  · exact fun c hc hn ↦ hn ⟨pt c, collapse_pt hc⟩

end TopologyByExample.MadCofinite
