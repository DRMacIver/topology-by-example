/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
public import Mathlib.Tactic.Linter.HaveILetI
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin047`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CoherentBaire
section _Consolidated_001

/-!
# Hausdorff separation in coherent first-countable Baire spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] [BaireSpace X]

private theorem subsingleton_of_preirreducible_baire [PreirreducibleSpace X] :
    Subsingleton X := by
  constructor
  intro x y
  by_contra h
  obtain ⟨U, hU, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  have hd : Dense (⋂ n, U n) :=
    dense_iInter_of_isOpen (fun n ↦ (hU n).2) fun n ↦ (hU n).2.dense ⟨x, (hU n).1⟩
  obtain ⟨z, hz, hzU⟩ := dense_iff_inter_open.mp hd {x}ᶜ isOpen_compl_singleton ⟨y, Ne.symm h⟩
  have hzx : z ≠ x := hz
  obtain ⟨n, hn⟩ := hb.mem_iff.mp (isOpen_compl_singleton.mem_nhds hzx.symm)
  exact hn (mem_iInter.mp hzU n) rfl

private theorem select_separated (W : ℕ → Set X) (ho : ∀ n, IsOpen (W n))
    (ha : Antitone W) (hne : ∀ n, (W n).Nonempty) (hem : ∀ x, ∃ n, x ∉ W n) :
    ∃ u : ℕ → X, (∀ n, u n ∈ W n) ∧ ¬ IsCompact (range u) := by
  let R := {T : Set X // IsOpen T ∧ ∀ i, (T ∩ W i).Nonempty}
  let cut (s : R) (n : ℕ) : R :=
    ⟨s.val ∩ W n, s.property.1.inter (ho n), fun i ↦ by
      obtain ⟨x, hx, hx'⟩ := s.property.2 (max n i)
      exact ⟨x, ⟨hx, ha (le_max_left _ _) hx'⟩, ha (le_max_right _ _) hx'⟩⟩
  have step (n : ℕ) (s : R) :
      ∃ (t : R) (A : Set X), t.val ⊆ s.val ∧ IsOpen A ∧ A.Nonempty ∧ A ⊆ s.val ∧
        A ⊆ W n ∧ Disjoint A t.val := by
    let v := cut s n
    have hv : ¬ IsPreirreducible v.val := by
      intro hi
      have : PreirreducibleSpace v.val := isPreirreducible_iff_preirreducibleSpace.mp hi
      have : BaireSpace v.val := v.property.1.baireSpace
      have : Subsingleton v.val := subsingleton_of_preirreducible_baire
      obtain ⟨x, hx, _⟩ := v.property.2 0
      obtain ⟨m, hm⟩ := hem x
      obtain ⟨y, hy, hy'⟩ := v.property.2 m
      have eq : y = x := congrArg Subtype.val (Subsingleton.elim (⟨y, hy⟩ : v.val) ⟨x, hx⟩)
      exact hm (eq ▸ hy')
    unfold IsPreirreducible at hv
    push Not at hv
    obtain ⟨A, B, hA, hB, hna, hnb, hd⟩ := hv
    by_cases h : ∀ i, (v.val ∩ A ∩ W i).Nonempty
    · refine ⟨⟨v.val ∩ A, v.property.1.inter hA, h⟩, v.val ∩ B, fun _ hx ↦ hx.1.1,
        v.property.1.inter hB, hnb, fun _ hx ↦ hx.1.1, fun _ hx ↦ hx.1.2, ?_⟩
      exact disjoint_left.mpr fun x hx hy ↦ (eq_empty_iff_forall_notMem.mp hd x) ⟨hx.1, hy.2, hx.2⟩
    · push Not at h
      obtain ⟨m, hm⟩ := h
      exact ⟨cut s m, v.val ∩ A, inter_subset_left, v.property.1.inter hA, hna,
        fun _ hx ↦ hx.1.1, fun _ hx ↦ hx.1.2, disjoint_left.mpr fun x hx hy ↦
          (eq_empty_iff_forall_notMem.mp hm x) ⟨hx, hy.2⟩⟩
  choose nextStep O hsub hopen hn hs hw hd using step
  let s : ℕ → R := Nat.rec ⟨univ, isOpen_univ, fun i ↦ by simpa using hne i⟩ nextStep
  have hanti : Antitone (fun i ↦ (s i).val) := antitone_nat_of_succ_le fun i ↦ hsub i (s i)
  let A (i : ℕ) := O i (s i)
  have hdisj : Pairwise (fun i j ↦ Disjoint (A i) (A j)) := by
    have aux (i j : ℕ) (h : i < j) : Disjoint (A i) (A j) :=
      (hd i (s i)).mono_right ((hs j (s j)).trans (hanti (show i + 1 ≤ j from h)))
    intro i j hij
    exact (lt_or_gt_of_ne hij).elim (aux i j) fun h ↦ (aux j i h).symm
  choose u hu using fun i ↦ hn i (s i)
  refine ⟨u, fun i ↦ hw i (s i) (hu i), fun hc ↦ ?_⟩
  obtain ⟨I, hI⟩ := hc.elim_finite_subcover A (fun i ↦ hopen i (s i))
    (range_subset_iff.mpr fun i ↦ mem_iUnion.mpr ⟨i, hu i⟩)
  obtain ⟨i, hi⟩ := I.finite_toSet.exists_notMem
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hI (mem_range_self i))
  exact disjoint_left.mp (hdisj (show i ≠ j from fun h ↦ hi (h ▸ hj))) (hu i) hj'


/-- In a coherent first-countable Baire $T_1$ space, distinct points have disjoint
neighbourhoods. Otherwise the intersections of shrinking neighbourhoods supply a
sequence converging to both points whose range fails to be compact. -/
theorem t2Space_of_t1_firstCountable_coherent_baire [CoherentSpace X] : T2Space X := by
  constructor
  intro x y hne
  by_contra h
  obtain ⟨U, hU, hu⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  obtain ⟨V, hV, hv⟩ := (nhds_basis_opens y).exists_antitone_subbasis
  let W (n : ℕ) := U n ∩ V n
  have ho (n : ℕ) : IsOpen (W n) := (hU n).2.inter (hV n).2
  have ha : Antitone W := fun _ _ hij ↦ inter_subset_inter (hu.antitone hij) (hv.antitone hij)
  have hn (n : ℕ) : (W n).Nonempty := by
    by_contra he
    exact h ⟨U n, V n, (hU n).2, (hV n).2, (hU n).1, (hV n).1,
      disjoint_left.mpr fun z hz hz' ↦ he ⟨z, hz, hz'⟩⟩
  have hem (z : X) : ∃ n, z ∉ W n := by
    by_cases hz : x = z
    · subst z
      obtain ⟨n, h'⟩ := hv.mem_iff.mp (isOpen_compl_singleton.mem_nhds hne.symm)
      exact ⟨n, fun hz ↦ h' hz.2 rfl⟩
    · obtain ⟨n, h'⟩ := hu.mem_iff.mp (isOpen_compl_singleton.mem_nhds hz)
      exact ⟨n, fun hz ↦ h' hz.1 rfl⟩
  obtain ⟨u, hw, hnc⟩ := select_separated W ho ha hn hem
  have h₁ : Tendsto u atTop (𝓝 x) := by
    intro S hS
    obtain ⟨n, hn⟩ := hu.mem_iff.mp hS
    exact eventually_atTop.mpr ⟨n, fun m hm ↦ hn (ha hm (hw m)).1⟩
  have h₂ : Tendsto u atTop (𝓝 y) := by
    intro S hS
    obtain ⟨n, hn⟩ := hv.mem_iff.mp hS
    exact eventually_atTop.mpr ⟨n, fun m hm ↦ hn (ha hm (hw m)).2⟩
  have hsat (A : Set X) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have : a = b := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
          IsClosed.closure_eq, mem_singleton_iff] using hab
      exact this ▸ ha
  have hc := CoherentSpace.isCompact_inter _ _ h₁.isCompact_insert_range (hsat _)
    h₂.isCompact_insert_range (hsat _)
  have he : insert x (range u) ∩ insert y (range u) = range u := by
    ext z
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  exact hnc (he ▸ hc)

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableCoherentDirected
section _Consolidated_002

/-!
# Countable coherent core-compact d-spaces are locally compact

In a countable space one can extract a sequence whose cluster points are all limits.
If such a sequence in a saturated set has no cluster point there, coherence makes its
cluster set directed. In a d-space that set has a greatest element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A sequence eventually in the smaller set has a cluster point in the larger one. -/
theorem WayBelowOpen.exists_mapClusterPt {V U : Set X} (h : WayBelowOpen V U)
    {s : ℕ → X} (hs : ∀ᶠ n in atTop, s n ∈ V) :
    ∃ x ∈ U, MapClusterPt x atTop s := by
  by_contra! hn
  let B := {W : Set X | IsOpen W ∧ ∀ᶠ n in atTop, s n ∉ W}
  have hc : U ⊆ ⋃₀ B := by
    intro x hx
    have hh := hn x hx
    rw [mapClusterPt_iff_frequently] at hh
    push Not at hh
    obtain ⟨N, hN, hmiss⟩ := hh
    obtain ⟨W, hw, ho, hxw⟩ := mem_nhds_iff.mp hN
    exact ⟨W, ⟨ho, hmiss.mono fun _ hn hmem ↦ hn (hw hmem)⟩, hxw⟩
  obtain ⟨F, hf, hfin, hcov⟩ := h.2 B (fun _ h ↦ h.1) hc
  have he : ∀ᶠ n in atTop, ∀ W ∈ F, s n ∉ W :=
    (eventually_all_finite hfin).mpr fun W hw ↦ (hf hw).2
  obtain ⟨i, hi, hi'⟩ := (hs.and he).exists
  obtain ⟨W, hw, hm⟩ := hcov hi
  exact hi' W hw hm

namespace CountableCoherentCore

/-- Thin a sequence so that every cluster point is a limit. At each stage either
the current sequence converges to the next point or we can avoid a neighbourhood. -/
theorem exists_subsequence_converging_at_cluster_points [Countable X] (s : ℕ → X) :
    ∃ φ : ℕ → ℕ, Tendsto φ atTop atTop ∧
      ∀ x, MapClusterPt x atTop (s ∘ φ) → Tendsto (s ∘ φ) atTop (𝓝 x) := by
  have : Nonempty X := ⟨s 0⟩
  obtain ⟨u, hu⟩ := exists_surjective_nat X
  let T := {φ : ℕ → ℕ // Tendsto φ atTop atTop}
  have step (i : ℕ) (φ : T) : ∃ ψ : T, range ψ.val ⊆ range φ.val ∧
      (Tendsto (s ∘ ψ.val) atTop (𝓝 (u i)) ∨
       ∃ W ∈ 𝓝 (u i), ∀ j, s (ψ.val j) ∉ W) := by
    by_cases ht : Tendsto (s ∘ φ.val) atTop (𝓝 (u i))
    · exact ⟨φ, subset_rfl, Or.inl ht⟩
    obtain ⟨N, hn, hf⟩ := not_tendsto_iff_exists_frequently_notMem.mp ht
    obtain ⟨f, ht, havoid⟩ := exists_seq_forall_of_frequently hf
    exact ⟨⟨φ.val ∘ f, φ.property.comp ht⟩, range_comp_subset_range f φ.val,
      Or.inr ⟨N, hn, havoid⟩⟩
  choose nextSet hsub hdec using step
  let seq : ℕ → T := Nat.rec ⟨id, tendsto_id⟩ nextSet
  have hmono : Antitone (fun i ↦ range (seq i).val) :=
    antitone_nat_of_succ_le fun i ↦ hsub i (seq i)
  have hbig (n : ℕ) : ∃ j, n ≤ (seq n).val j :=
    ((seq n).property.eventually (eventually_ge_atTop n)).exists
  choose j hj using hbig
  let φ := fun n ↦ (seq n).val (j n)
  have ht : Tendsto φ atTop atTop := tendsto_atTop_mono hj tendsto_id
  refine ⟨φ, ht, fun x hx ↦ ?_⟩
  obtain ⟨i, rfl⟩ := hu x
  have hr : ∀ᶠ n in atTop, φ n ∈ range (nextSet i (seq i)).val :=
    (eventually_ge_atTop (i + 1)).mono fun n hn ↦ hmono hn (mem_range_self _)
  rcases hdec i (seq i) with h | ⟨W, hw, havoid⟩
  · apply tendsto_def.mpr
    intro U hu
    obtain ⟨k, hk⟩ := eventually_atTop.mp (h.eventually (eventually_mem_set.mpr hu))
    obtain ⟨m, hm⟩ := ((finite_Iio k).image (nextSet i (seq i)).val).bddAbove
    filter_upwards [hr, ht.eventually (eventually_gt_atTop m)] with n hn hmn
    obtain ⟨l, hl⟩ := hn
    have hkl : k ≤ l := le_of_not_gt fun hlt ↦
      hmn.not_ge (hm (show φ n ∈ _ from ⟨l, hlt, hl⟩))
    exact (show s (φ n) ∈ U by rw [← hl]; exact hk l hkl)
  · obtain ⟨n, hmem, ⟨l, hl⟩⟩ := ((mapClusterPt_iff_frequently.mp hx W hw).and_eventually hr).exists
    exact (havoid l (by rw [hl]; exact hmem)).elim

/-- If a saturated set contains the sequence but misses all its cluster points,
coherence forces the cluster points to be directed provided they are limits. -/
private theorem directed_clusters [CoherentSpace X] {K : Set X} (hK : IsSaturated K)
    {s : ℕ → X} (hs : ∀ n, s n ∈ K)
    (hlim : ∀ p, MapClusterPt p atTop s → Tendsto s atTop (𝓝 p))
    (hmiss : ∀ p ∈ K, ¬ MapClusterPt p atTop s) :
    DirectedOn SpecLE {p | MapClusterPt p atTop s} := by
  intro x hx y hy
  let A := fun p ↦ saturation (insert p (range s))
  have hc : IsCompact (A x ∩ A y) := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation (hlim x hx).isCompact_insert_range) (isSaturated_saturation _)
    (IsCompact.saturation (hlim y hy).isCompact_insert_range) (isSaturated_saturation _)
  have hall (p : X) (i : ℕ) : s i ∈ A p := subset_saturation _ (Or.inr (mem_range_self i))
  obtain ⟨z, hz, hcl⟩ := hc.exists_mapClusterPt (f := atTop) (u := s)
    (tendsto_principal.mpr (Eventually.of_forall fun i ↦ ⟨hall x i, hall y i⟩))
  have above (p : X) (hp : z ∈ A p) : SpecLE p z := by
    obtain ⟨_, (rfl | ⟨i, rfl⟩), he⟩ := mem_saturation_iff.mp hp
    · exact he
    · exact (hmiss z (isSaturated_iff_forall_specLE.mp hK _ (hs i) z he) hcl).elim
  exact ⟨z, hcl, above x hz.1, above y hz.2⟩

/-- A nonempty family of open sets has compact intersection if the intersection is
way below every member, in a countable coherent d-space. -/
theorem isCompact_sInter_of_wayBelow [Countable X] [CoherentSpace X] [DSpace X]
    {B : Set (Set X)} (hne : B.Nonempty) (ho : ∀ O ∈ B, IsOpen O)
    (way : ∀ O ∈ B, WayBelowOpen (⋂₀ B) O) : IsCompact (⋂₀ B) := by
  obtain ⟨U, hu⟩ := hne
  let K := ⋂₀ B
  have hk : IsSaturated K := isSaturated_sInter fun O h ↦ IsOpen.isSaturated (ho O h)
  refine (Set.to_countable K).isLindelof.isCompact (IsCountablyCompact.of_seq_clusterPt ?_)
  intro s hs
  obtain ⟨f, hf, hfK⟩ := exists_seq_forall_of_frequently hs.frequently
  obtain ⟨φ, hφ, hlim⟩ := exists_subsequence_converging_at_cluster_points (s ∘ f)
  let t := (s ∘ f) ∘ φ
  have ht : ∀ n, t n ∈ K := fun n ↦ hfK (φ n)
  let D := {p | MapClusterPt p atTop t}
  have meet (O : Set X) (h : O ∈ B) : ∃ p ∈ O, p ∈ D :=
    (way O h).exists_mapClusterPt (Eventually.of_forall ht)
  by_contra! hbad
  have hmiss : ∀ p ∈ K, ¬ MapClusterPt p atTop t :=
    fun p hp h ↦ hbad p hp (h.of_comp (hf.comp hφ))
  obtain ⟨p, _, hp⟩ := meet U hu
  obtain ⟨q, hq, hqc⟩ := DSpace.exists_lub_and_mem_closure D ⟨p, hp⟩
    (directed_clusters hk ht hlim hmiss)
  have hd : IsClosed D := isClosed_setOfPred_clusterPt
  rw [hd.closure_eq] at hqc
  apply hmiss q _ hqc
  intro O hO
  obtain ⟨z, hz, hzd⟩ := meet O hO
  exact specLE_iff_forall_isOpen.mp (hq.1 z hzd) O (ho O hO) hz

/-- A countable coherent core-compact d-space is locally compact. -/
theorem locallyCompactSpace_of_dSpace [Countable X] [CoherentSpace X] [CoreCompactSpace X]
    [DSpace X] : LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho x hx
    let B := {O : Set X | IsOpen O ∧ WayBelowOpen V O}
    let K := ⋂₀ B
    have hvk : V ⊆ K := fun _ hy _ h ↦ h.2.1 hy
    have hku : K ⊆ U := fun _ hy ↦ hy U ⟨ho, hw⟩
    have way (O : Set X) (h : O ∈ B) : WayBelowOpen K O := by
      obtain ⟨W, hW, hvw, hwo⟩ := CoreCompactSpace.interpolate h.1 h.2
      exact WayBelowOpen.mono (fun _ hy ↦ hy W ⟨hW, hvw⟩) hwo subset_rfl
    exact ⟨K, mem_of_superset (hv.mem_nhds hxv) hvk, hku.trans hu,
      isCompact_sInter_of_wayBelow (B := B) ⟨U, ho, hw⟩ (fun _ h ↦ h.1) way⟩

/-- In particular every countable coherent core-compact T₁ space is locally compact. -/
theorem locallyCompactSpace_of_t1Space [Countable X] [CoherentSpace X] [CoreCompactSpace X]
    [T1Space X] : LocallyCompactSpace X := by
  have : DSpace X := dSpace_of_t1Space
  exact locallyCompactSpace_of_dSpace

end CountableCoherentCore

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CountableScottSobriety
section _Consolidated_003

/-!
# Sobriety of countable core-compact Scott spaces with directed suprema

The finite approximation argument of He, Dong and Wang (arXiv:2609.24001v2,
Theorem 3.3) gives a countable base and compact neighbourhoods even without
directed completeness. Following He (arXiv:2612.04077, Theorem 5.2), we use
finite approximations to find a dense directed subset in an irreducible closed
set, here by maximising a saturated set with relatively empty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountableScott

variable {X : Type*} [TopologicalSpace X] [ScottTopologySpace X]

private def avoid (U : Set X) (a : ℕ → X) (k : ℕ) : Set X :=
  {x ∈ U | ∀ n ≥ k, ¬SpecLE x (a n)}

private theorem isOpen_avoid {U : Set X} (ho : IsOpen U) (a : ℕ → X)
    (h : ∀ d ∈ U, ∃ j : ℕ, ∀ n ≥ j, ¬SpecLE d (a n)) (k : ℕ) :
    IsOpen (avoid U a k) := by
  apply (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
  constructor
  · exact isSaturated_iff_forall_specLE.mpr fun _ hx _ hxy ↦
      ⟨specLE_iff_forall_isOpen.mp hxy U ho hx.1, fun n hn hy ↦ hx.2 n hn (hxy.trans hy)⟩
  intro D hD hd s hs hsk
  obtain ⟨d, hdD, hdU⟩ :=
    ((ScottTopologySpace.isOpen_iff_isScottOpenSpec U).mp ho).2 D hD hd s hs hsk.1
  obtain ⟨j, hj⟩ := h d hdU
  let W := ⋂ n ∈ Finset.Ico k j, (closure ({a n} : Set X))ᶜ
  have hop : IsOpen W := isOpen_biInter_finset fun _ _ ↦ isClosed_closure.isOpen_compl
  have hsw : s ∈ W := mem_iInter₂.mpr fun n hn ↦ hsk.2 n (Finset.mem_Ico.mp hn).1
  obtain ⟨e, heD, heW⟩ :=
    ((ScottTopologySpace.isOpen_iff_isScottOpenSpec W).mp hop).2 D hD hd s hs hsw
  obtain ⟨p, hpD, hdp, hep⟩ := hd d hdD e heD
  refine ⟨p, hpD, specLE_iff_forall_isOpen.mp hdp U ho hdU, fun n hn hpn ↦ ?_⟩
  rcases le_or_gt j n with hnj | hnj
  · exact hj n hnj (hdp.trans hpn)
  · exact (mem_iInter₂.mp heW n (Finset.mem_Ico.mpr ⟨hn, hnj⟩)) (hep.trans hpn)

/-- For a countable Scott-open set, every set way below it is covered by finitely
many principal upper sets generated inside it. -/
theorem finite_approximation {V U : Set X} (ho : IsOpen U) (hc : U.Countable)
    (hw : WayBelowOpen V U) : ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ V ⊆ saturation F := by
  classical
  rcases U.eq_empty_or_nonempty with rfl | hU
  · exact ⟨∅, finite_empty, subset_rfl, hw.1.trans (subset_saturation _)⟩
  obtain ⟨u, he⟩ := hc.exists_eq_range hU
  by_contra! h
  have fail (n : ℕ) : ∃ a ∈ V, a ∉ saturation (u '' Iic n) := by
    apply Set.not_subset.mp
    exact h _ ((finite_Iic n).image u) (by rw [he]; exact image_subset_range _ _)
  choose a ha hbad using fail
  have ht (d : X) (hd : d ∈ U) : ∃ j : ℕ, ∀ n ≥ j, ¬SpecLE d (a n) := by
    rw [he] at hd
    obtain ⟨j, rfl⟩ := hd
    exact ⟨j, fun n hn hle ↦ hbad n (mem_saturation_iff.mpr ⟨_, ⟨j, hn, rfl⟩, hle⟩)⟩
  have hcover : U ⊆ ⋃₀ (avoid U a '' univ) := by
    intro d hd
    obtain ⟨k, hk⟩ := ht d hd
    exact mem_sUnion.mpr ⟨_, ⟨k, trivial, rfl⟩, hd, hk⟩
  obtain ⟨T, hT, hf, hV⟩ := hw.2 _ (by
    rintro _ ⟨k, _, rfl⟩
    exact isOpen_avoid ho a ht k) hcover
  obtain ⟨I, _, hI, rfl⟩ := hf.exists_subset_finite_image_eq hT
  obtain ⟨n, hn⟩ := hI.bddAbove
  obtain ⟨_, ⟨k, hk, rfl⟩, hm⟩ := mem_sUnion.mp (hV (ha n))
  exact hm.2 n (hn hk) (specLE_refl _)

/-- In a first-countable Scott space a countable open neighbourhood contains a compact
neighbourhood generated by finitely many points. -/
theorem locallyCompactSpace_of_firstCountable [FirstCountableTopology X] [Countable X] :
    LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨u, he⟩ := (Set.to_countable U).exists_eq_range ⟨x, hx⟩
    obtain ⟨B, hb⟩ := (𝓝 x).exists_antitone_basis
    let F := fun n : ℕ ↦ insert x (u '' Iic n)
    have sub (n : ℕ) : F n ⊆ U :=
      insert_subset hx (by rw [he]; exact image_subset_range _ _)
    by_cases h : ∃ n, B n ⊆ saturation (F n)
    · obtain ⟨n, h⟩ := h
      exact ⟨saturation (F n), Filter.mem_of_superset (hb.mem n) h,
        fun _ hy ↦ hu (hy U ⟨ho, sub n⟩),
        IsCompact.saturation ((((finite_Iic n).image u).insert x).isCompact)⟩
    push Not at h
    choose a ha hbad using fun n ↦ Set.not_subset.mp (h n)
    have ht (d : X) (hd : d ∈ U) : ∃ j : ℕ, ∀ n ≥ j, ¬SpecLE d (a n) := by
      rw [he] at hd
      obtain ⟨j, rfl⟩ := hd
      exact ⟨j, fun n hn hle ↦ hbad n (mem_saturation_iff.mpr
        ⟨_, Or.inr ⟨j, hn, rfl⟩, hle⟩)⟩
    have hx' : x ∈ avoid U a 0 :=
      ⟨hx, fun n _ hle ↦ hbad n (mem_saturation_iff.mpr ⟨x, Or.inl rfl, hle⟩)⟩
    obtain ⟨n, -, hs⟩ := hb.toHasBasis.mem_iff.mp ((isOpen_avoid ho a ht 0).mem_nhds hx')
    exact False.elim ((hs (ha n)).2 n (Nat.zero_le _) (specLE_refl _))

variable [Countable X] [CoreCompactSpace X]

private theorem approx {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ x ∈ interior (saturation F) := by
  obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen U ho x hx
  obtain ⟨F, hf, hs, h⟩ := finite_approximation ho (Set.to_countable _) hw
  exact ⟨F, hf, hs, interior_maximal h hv hxv⟩

/-- A countable core-compact Scott space is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨F, hf, hs, h⟩ := approx ho hx
    exact ⟨saturation F, mem_interior_iff_mem_nhds.mp h,
      fun _ hy ↦ hu (hy U ⟨ho, hs⟩), IsCompact.saturation hf.isCompact⟩

/-- A countable core-compact Scott space has a countable base. -/
theorem secondCountableTopology : SecondCountableTopology X := by
  let B := range fun F : Finset X ↦ interior (saturation (F : Set X))
  have hb : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx ho ↦ ?_
    · rintro _ ⟨_, rfl⟩
      exact isOpen_interior
    obtain ⟨F, hf, hs, h⟩ := approx ho hx
    exact ⟨_, ⟨hf.toFinset, by simp only [hf.coe_toFinset]⟩, h,
      fun _ hy ↦ (interior_subset hy : _ ∈ saturation F) U ⟨ho, hs⟩⟩
  exact ⟨⟨B, countable_range _, hb.eq_generateFrom⟩⟩

omit [ScottTopologySpace X] [Countable X] [CoreCompactSpace X] in
/-- If finite upward closures inside an open set give neighbourhoods of all its
points, every irreducible closed set contains a directed set dense in it. -/
theorem dense_directed_of_approx
    (hex : ∀ {U : Set X}, IsOpen U → ∀ {x : X}, x ∈ U →
      ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ x ∈ interior (saturation F))
    {A : Set X} (hi : IsIrreducible A) (hc : IsClosed A) :
    ∃ D ⊆ A, D.Nonempty ∧ DirectedOn SpecLE D ∧ A ⊆ closure D := by
  let P : Set (Set X) := {B | IsSaturated B ∧
    ∀ U : Set X, IsOpen U → (A ∩ U).Nonempty → ¬ A ∩ U ⊆ B}
  have chain (c : Set (Set X)) (hs : c ⊆ P) (hd : IsChain (· ⊆ ·) c)
      (hne : c.Nonempty) : ∃ B ∈ P, ∀ C ∈ c, C ⊆ B := by
    refine ⟨⋃₀ c, ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
    · intro x hx y hxy
      obtain ⟨C, hC, hxc⟩ := mem_sUnion.mp hx
      exact mem_sUnion.mpr ⟨C, hC, isSaturated_iff_forall_specLE.mp (hs hC).1 _ hxc _ hxy⟩
    · rintro U ho ⟨x, hxa, hxu⟩ hsub
      obtain ⟨F, hf, hfu, hx⟩ := hex ho hxu
      have hfa : F ∩ A ⊆ ⋃₀ c := fun _ hy ↦ hsub ⟨hy.2, hfu hy.1⟩
      obtain ⟨C, hC, hfac⟩ := hd.directedOn.exists_mem_subset_of_finite_of_subset_sUnion
        hne (hf.inter_of_left A) hfa
      apply (hs hC).2 (interior (saturation F)) isOpen_interior ⟨x, hxa, hx⟩
      intro y hy
      obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.mp (interior_subset hy.2)
      have hza : z ∈ A := closure_minimal (singleton_subset_iff.mpr hy.1) hc hzy
      exact isSaturated_iff_forall_specLE.mp (hs hC).1 z (hfac ⟨hz, hza⟩) y hzy
  have he : ∅ ∈ P := by
    refine ⟨isSaturated_iff_forall_specLE.mpr (by simp), ?_⟩
    rintro U _ ⟨x, hx⟩ h
    exact h hx
  obtain ⟨B, _, hm⟩ := zorn_subset_nonempty P chain ∅ he
  have hb : B ∈ P := hm.prop
  let D := A \ B
  have meet (U : Set X) (ho : IsOpen U) (hne : (A ∩ U).Nonempty) : (U ∩ D).Nonempty := by
    obtain ⟨x, ⟨hxa, hxu⟩, hx⟩ := Set.not_subset.mp (hb.2 U ho hne)
    exact ⟨x, hxu, hxa, hx⟩
  have above (x : X) (hx : x ∈ D) :
      ∃ U : Set X, IsOpen U ∧ (A ∩ U).Nonempty ∧ ∀ y ∈ U ∩ D, SpecLE x y := by
    let C := B ∪ saturation {x}
    have hnot : C ∉ P := by
      intro hC
      have eq : B = C := hm.eq_of_le hC subset_union_left
      exact hx.2 (eq.symm ▸ (show x ∈ C from Or.inr (mem_saturation_singleton x)))
    have hsat : IsSaturated C := by
      apply isSaturated_iff_forall_specLE.mpr
      rintro z (hz | hz) y hzy
      · exact Or.inl (isSaturated_iff_forall_specLE.mp hb.1 z hz y hzy)
      · exact Or.inr (isSaturated_iff_forall_specLE.mp (isSaturated_saturation _) z hz y hzy)
    have hw : ¬ ∀ U : Set X, IsOpen U → (A ∩ U).Nonempty → ¬ A ∩ U ⊆ C :=
      fun h ↦ hnot ⟨hsat, h⟩
    push Not at hw
    obtain ⟨U, ho, hne, hsub⟩ := hw
    refine ⟨U, ho, hne, fun y hy ↦ ?_⟩
    have hym : y ∈ saturation {x} := (hsub ⟨hy.2.1, hy.1⟩).resolve_left hy.2.2
    simpa only [saturation_singleton_eq, Set.mem_ofPred_eq] using hym
  obtain ⟨z, hz⟩ := hi.nonempty
  obtain ⟨a, _, ha⟩ := meet univ isOpen_univ ⟨z, hz, trivial⟩
  refine ⟨D, sdiff_subset, ⟨a, ha⟩, ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨U, hu, hU, hxu⟩ := above x hx
    obtain ⟨V, hv, hV, hyv⟩ := above y hy
    obtain ⟨p, ⟨hpu, hpv⟩, hp⟩ := meet _ (hu.inter hv)
      (hi.isPreirreducible U V hu hv hU hV)
    exact ⟨p, hp, hxu p ⟨hpu, hp⟩, hyv p ⟨hpv, hp⟩⟩
  · exact fun y hy ↦ mem_closure_iff.mpr fun U ho hu ↦ meet U ho ⟨y, hy, hu⟩

omit [ScottTopologySpace X] [Countable X] [CoreCompactSpace X] in
/-- A d-space admitting local approximation by finite upward closures is sober. -/
theorem soberSpace_of_approx [DSpace X]
    (hex : ∀ {U : Set X}, IsOpen U → ∀ {x : X}, x ∈ U →
      ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ x ∈ interior (saturation F)) : SoberSpace X where
  toT0Space := DSpace.t0
  sober {A} hi hc := by
    obtain ⟨D, hda, hn, hd, had⟩ := dense_directed_of_approx hex hi hc
    obtain ⟨x, hl, hx⟩ := DSpace.exists_lub_and_mem_closure D hn hd
    have hxa := closure_minimal hda hc hx
    exact ⟨x, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hxa) hc)
      (had.trans (closure_minimal (fun d h ↦ hl.1 d h) isClosed_closure))⟩

/-- Every irreducible closed set in a countable core-compact Scott space contains
a directed set dense in it. -/
theorem dense_directed {A : Set X} (hi : IsIrreducible A) (hc : IsClosed A) :
    ∃ D ⊆ A, D.Nonempty ∧ DirectedOn SpecLE D ∧ A ⊆ closure D :=
  dense_directed_of_approx approx hi hc

/-- Countable core-compact dcpos in their Scott topology are sober. -/
theorem soberSpace [DSpace X] : SoberSpace X :=
  soberSpace_of_approx approx

end TopologyByExample.CountableScott

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.DomainTheoryLandmarks
section _Consolidated_004

/-!
# Landmark theorems in non-Hausdorff topology and domain theory

This file formalises seven classical and modern landmark theorems in non-Hausdorff topology
and domain theory on top of `TopologyByExample.Theorems.DomainTheoryCore`:

1. **Hofmann–Mislove theorem** (`hofmannMisloveEquiv`): in a sober space, the compact
   saturated subsets are in order-reversing bijection with the Scott-open filters of open sets.
2. **Hofmann–Lawson & Xi–Lawson / Xu–Shen–Xi–Zhao (2020) theorems**
   (`sober_coreCompact_iff_sober_locallyCompact`,
   `locallyCompactSpace_of_wellFiltered_of_coreCompact`,
   `soberSpace_of_wellFiltered_of_coreCompact`): every well-filtered core-compact space is
   locally compact, and if $T_0$ it is sober.
3. **Continuous and algebraic domain characterisations (Erné / Lawson / Scott)**
   (`cSpace_dSpace_iff_continuousDcpo_scott`, `bSpace_dSpace_iff_algebraicDcpo_scott`):
   $C$-spaces (resp. $B$-spaces) that are $d$-spaces are precisely the continuous (resp.
   algebraic) dcpos equipped with their Scott topology.
4. **Erné's ABC and Alexandrov–Kripke equivalences**
   (`alexandrovDiscrete_iff_tdSpace_and_cSpace`, `alexandrov_dSpace_iff_noStrictAscChain`,
   `alexandrov_noetherian_iff_finite_minimals`, `finite_iff_alexandrov_noetherian_dSpace`).
5. **Day–Kelly / Isbell exponentiability theorem**
   (`continuous_eval_scottOpens_of_coreCompact`, `curryOpensEquiv`,
   `coreCompactSpace_of_exponentiable_sierpinski`,
   `coreCompactSpace_iff_exponentiable_sierpinski`): a space is core-compact iff the
   Sierpiński space is exponentiable by it (with the Scott topology on its open-set lattice).
6. **Patch topology, stably compact spaces, and spectral duality (Nachbin / Hochster)**
   (`patchTopology_compact_t2`, `patchTopology_zeroDimensional`, `spectralSpace_iff_study`,
   `spectral_t1_iff_stone`, `stablyCompact_t1_iff_compact_t2`).
7. **Kleene fixed-point theorem on $d$-spaces** (`kleene_leastFixedPoint`): every continuous
   self-map of a $d$-space with a bottom element has a least pre-fixed (hence least fixed)
   point given by the supremum of the iterates of the bottom element.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u v

/-! ### Shared helper lemmas -/

section Helpers

/-- Every finite subset of a nonempty directed set under a transitive relation has an upper bound
in the set. -/
private theorem exists_upper_bound_of_directedOn {α : Type*} {r : α → α → Prop}
    (hr : ∀ {a b c : α}, r a b → r b c → r a c)
    {𝒟 : Set α} (h𝒟ne : 𝒟.Nonempty) (h𝒟dir : DirectedOn r 𝒟)
    {s : Set α} (hs : s ⊆ 𝒟) (hsfin : s.Finite) :
    ∃ d ∈ 𝒟, ∀ a ∈ s, r a d := by
  classical
  have hfin : ∀ t : Finset α, (t : Set α) ⊆ 𝒟 → ∃ d ∈ 𝒟, ∀ a ∈ t, r a d := by
    intro t
    induction t using Finset.induction_on with
    | empty =>
      intro _
      obtain ⟨d₀, hd₀⟩ := h𝒟ne
      exact ⟨d₀, hd₀, by simp⟩
    | @insert a t _ ih =>
      intro ht
      obtain ⟨d₁, hd₁, ht₁⟩ := ih ((Finset.coe_subset.2 (Finset.subset_insert a t)).trans ht)
      obtain ⟨d₂, hd₂, h1, h2⟩ := h𝒟dir d₁ hd₁ a (ht (Finset.mem_insert_self a t))
      refine ⟨d₂, hd₂, fun b hb ↦ ?_⟩
      rcases Finset.mem_insert.1 hb with rfl | hbt
      · exact h2
      · exact hr (ht₁ b hbt) h1
  obtain ⟨d, hd, hbound⟩ := hfin hsfin.toFinset fun a ha ↦ hs (hsfin.mem_toFinset.1 ha)
  exact ⟨d, hd, fun a ha ↦ hbound a (hsfin.mem_toFinset.2 ha)⟩

/-- In a well-filtered space, the intersection of any nonempty filtered family of compact
saturated sets is compact and saturated. -/
theorem isCompact_and_isSaturated_sInter_of_wellFiltered {X : Type u} [TopologicalSpace X]
    [WellFilteredSpace X] {𝒦 : Set (Set X)} (h𝒦ne : 𝒦.Nonempty) (h𝒦dir : DirectedOn (· ⊇ ·) 𝒦)
    (h𝒦 : ∀ K ∈ 𝒦, IsCompact K ∧ IsSaturated K) :
    IsCompact (⋂₀ 𝒦) ∧ IsSaturated (⋂₀ 𝒦) := by
  refine ⟨isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_,
    isSaturated_sInter fun K hK ↦ (h𝒦 K hK).2⟩
  obtain ⟨K, hK, hKU⟩ := WellFilteredSpace.exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir h𝒦
    (⋃ i, U i) (isOpen_iUnion hU) hcov
  obtain ⟨t, ht⟩ := (h𝒦 K hK).1.elim_finite_subcover U hU hKU
  exact ⟨t, (sInter_subset_of_mem hK).trans ht⟩

end Helpers

/-! ### 1. Hofmann–Mislove theorem -/

section HofmannMislove

variable {X : Type u} [TopologicalSpace X]

/-- Predicate characterising a Scott-open filter of open subsets of `X`. -/
def IsScottOpenOpenFilter (ℱ : Set (Set X)) : Prop :=
  (∀ U ∈ ℱ, IsOpen U) ∧
  ℱ.Nonempty ∧
  (∀ U ∈ ℱ, ∀ V : Set X, IsOpen V → U ⊆ V → V ∈ ℱ) ∧
  (∀ U ∈ ℱ, ∀ V ∈ ℱ, U ∩ V ∈ ℱ) ∧
  (∀ 𝒟 : Set (Set X), 𝒟.Nonempty → DirectedOn (· ⊆ ·) 𝒟 →
    (∀ D ∈ 𝒟, IsOpen D) → ⋃₀ 𝒟 ∈ ℱ → ∃ D ∈ 𝒟, D ∈ ℱ)

/-- The subtype of Scott-open filters of open subsets of `X`. -/
abbrev ScottOpenOpenFilter (X : Type u) [TopologicalSpace X] : Type u :=
  {ℱ : Set (Set X) // IsScottOpenOpenFilter ℱ}

/-- The subtype of compact saturated subsets of `X`. -/
abbrev CompactSaturated (X : Type u) [TopologicalSpace X] : Type u :=
  {K : Set X // IsCompact K ∧ IsSaturated K}

/-- The open-neighbourhood filter `{U | IsOpen U ∧ K ⊆ U}` of a compact saturated set is a
Scott-open filter of open sets. -/
theorem isScottOpenOpenFilter_nhdsOpens (K : CompactSaturated X) :
    IsScottOpenOpenFilter {U : Set X | IsOpen U ∧ K.val ⊆ U} := by
  refine ⟨fun _ hU ↦ hU.1, ⟨univ, isOpen_univ, subset_univ _⟩,
    fun _ hU _ hV hUV ↦ ⟨hV, hU.2.trans hUV⟩,
    fun _ hU _ hV ↦ ⟨hU.1.inter hV.1, subset_inter hU.2 hV.2⟩, ?_⟩
  intro 𝒟 h𝒟ne h𝒟dir h𝒟open hcov
  have hKcov : K.val ⊆ ⋃ D ∈ 𝒟, D := by
    simpa only [sUnion_eq_biUnion] using hcov.2
  obtain ⟨𝒢, h𝒢sub, h𝒢fin, hKsub⟩ :=
    K.property.1.elim_finite_subcover_image (fun D hD ↦ h𝒟open D hD) hKcov
  obtain ⟨D, hD𝒟, hDbound⟩ :=
    exists_upper_bound_of_directedOn (fun h1 h2 ↦ h1.trans h2) h𝒟ne h𝒟dir h𝒢sub h𝒢fin
  refine ⟨D, hD𝒟, h𝒟open D hD𝒟, hKsub.trans (iUnion₂_subset hDbound)⟩

/-- **Hofmann–Mislove theorem**: in a sober space, `K ↦ {U | IsOpen U ∧ K.val ⊆ U}` and
`ℱ ↦ ⋂₀ ℱ.val` form a bijection between compact saturated subsets and Scott-open filters of
open sets. -/
def hofmannMisloveEquiv [SoberSpace X] : CompactSaturated X ≃ ScottOpenOpenFilter X where
  toFun K := ⟨{U : Set X | IsOpen U ∧ K.val ⊆ U}, isScottOpenOpenFilter_nhdsOpens K⟩
  invFun ℱ :=
    let h := hofmannMislove_sInter_compact_and_mem ℱ.property.1 ℱ.property.2.1
      ℱ.property.2.2.1 ℱ.property.2.2.2.1 ℱ.property.2.2.2.2
    ⟨⋂₀ ℱ.val, h.1, h.2.1⟩
  left_inv K := Subtype.ext K.property.2
  right_inv ℱ := by
    apply Subtype.ext
    ext U
    have h := hofmannMislove_sInter_compact_and_mem ℱ.property.1 ℱ.property.2.1
      ℱ.property.2.2.1 ℱ.property.2.2.2.1 ℱ.property.2.2.2.2
    exact ⟨fun ⟨hU, hsub⟩ ↦ h.2.2 U hU hsub, fun hU ↦ ⟨ℱ.property.1 U hU, sInter_subset_of_mem hU⟩⟩

/-- The forward Hofmann–Mislove map is order-reversing. -/
theorem hofmannMisloveEquiv_subset_iff [SoberSpace X] (K₁ K₂ : CompactSaturated X) :
    K₁.val ⊆ K₂.val ↔ (hofmannMisloveEquiv K₂).val ⊆ (hofmannMisloveEquiv K₁).val := by
  constructor
  · intro h U ⟨hU, hK₂U⟩
    exact ⟨hU, h.trans hK₂U⟩
  · intro h
    rw [← K₁.property.2, ← K₂.property.2]
    exact sInter_subset_sInter h

/-- The inverse Hofmann–Mislove map is order-reversing. -/
theorem hofmannMisloveEquiv_symm_subset_iff [SoberSpace X] (ℱ₁ ℱ₂ : ScottOpenOpenFilter X) :
    ℱ₁.val ⊆ ℱ₂.val ↔ (hofmannMisloveEquiv.symm ℱ₂).val ⊆ (hofmannMisloveEquiv.symm ℱ₁).val := by
  constructor
  · intro h
    exact sInter_subset_sInter h
  · intro h
    have hiff := hofmannMisloveEquiv_subset_iff (hofmannMisloveEquiv.symm ℱ₂)
      (hofmannMisloveEquiv.symm ℱ₁)
    simpa only [Subtype.coe_le_coe, ge_iff_le, Equiv.apply_symm_apply] using hiff.1 h

end HofmannMislove

/-! ### 2. Hofmann–Lawson and Xi–Lawson / Xu–Shen–Xi–Zhao (2020) theorems -/

section HofmannXiLawson

variable {X : Type u} [TopologicalSpace X]

/-- **Hofmann–Lawson equivalence**: for sober spaces, core-compactness and local compactness
coincide. -/
theorem sober_coreCompact_iff_sober_locallyCompact :
    (SoberSpace X ∧ CoreCompactSpace X) ↔ (SoberSpace X ∧ LocallyCompactSpace X) :=
  ⟨fun ⟨hS, _⟩ ↦ ⟨hS, locallyCompactSpace_of_sober_of_coreCompact⟩,
   fun ⟨hS, _⟩ ↦ ⟨hS, coreCompactSpace_of_locallyCompactSpace⟩⟩

/-- Key Xi–Lawson / Xu–Shen–Xi–Zhao lemma: in a well-filtered space, if `U : ℕ → Set X` is a
sequence of open sets with `WayBelowOpen (U (n + 1)) (U n)` for all `n`, then any open set
containing `⋂ n, U n` already contains some `U n`. -/
private theorem exists_subset_of_iInter_wayBelowOpen_subset [WellFilteredSpace X]
    {U : ℕ → Set X} (hUopen : ∀ n, IsOpen (U n)) (hwb : ∀ n, WayBelowOpen (U (n + 1)) (U n))
    {O : Set X} (hO : IsOpen O) (hsub : (⋂ n, U n) ⊆ O) :
    ∃ n : ℕ, U n ⊆ O := by
  have hanti : Antitone U := antitone_nat_of_succ_le fun n ↦ (hwb n).1
  by_contra hnot
  push Not at hnot
  have hmeetO : ∀ n : ℕ, (Oᶜ ∩ U n).Nonempty := fun n ↦ by
    obtain ⟨x, hxU, hxO⟩ := not_subset.1 (hnot n)
    exact ⟨x, hxO, hxU⟩
  let P : Set (Set X) := {F : Set X | F ⊆ Oᶜ ∧ IsClosed F ∧ ∀ n : ℕ, (F ∩ U n).Nonempty}
  have hOP : Oᶜ ∈ P := ⟨subset_rfl, hO.isClosed_compl, hmeetO⟩
  have hchain : ∀ c ⊆ P, IsChain (· ⊇ ·) c → ∃ lb ∈ P, ∀ C ∈ c, lb ⊆ C := by
    intro c hc hch
    by_cases hcne : c.Nonempty
    · refine ⟨⋂₀ c, ⟨?_, isClosed_sInter fun C hC ↦ (hc hC).2.1, fun n ↦ ?_⟩,
        fun C hC ↦ sInter_subset_of_mem hC⟩
      · obtain ⟨C₀, hC₀⟩ := hcne
        exact (sInter_subset_of_mem hC₀).trans (hc hC₀).1
      · by_contra hempty
        rw [Set.not_nonempty_iff_eq_empty] at hempty
        have hcov : U n ⊆ ⋃₀ ((fun C : Set X ↦ Cᶜ) '' c) := by
          intro x hxU
          have hxnot : x ∉ ⋂₀ c := fun hxinter ↦ by
            have : x ∈ ⋂₀ c ∩ U n := ⟨hxinter, hxU⟩
            rw [hempty] at this
            exact this
          rw [mem_sInter] at hxnot
          push Not at hxnot
          obtain ⟨C, hCc, hxC⟩ := hxnot
          exact mem_sUnion.2 ⟨Cᶜ, ⟨C, hCc, rfl⟩, hxC⟩
        have hopen_img : ∀ W ∈ (fun C : Set X ↦ Cᶜ) '' c, IsOpen W := by
          rintro _ ⟨C, hCc, rfl⟩
          exact (hc hCc).2.1.isOpen_compl
        obtain ⟨𝒢, h𝒢sub, h𝒢fin, hUcov⟩ := (hwb n).2 _ hopen_img hcov
        have h𝒢dir : DirectedOn (· ⊆ ·) ((fun C : Set X ↦ Cᶜ) '' c) := by
          rintro _ ⟨C₁, hC₁, rfl⟩ _ ⟨C₂, hC₂, rfl⟩
          rcases hch.total hC₁ hC₂ with h12 | h21
          · exact ⟨C₂ᶜ, ⟨C₂, hC₂, rfl⟩, compl_subset_compl.2 h12, subset_rfl⟩
          · exact ⟨C₁ᶜ, ⟨C₁, hC₁, rfl⟩, subset_rfl, compl_subset_compl.2 h21⟩
        obtain ⟨_, ⟨C_min, hCmin, rfl⟩, hbound⟩ :=
          exists_upper_bound_of_directedOn (fun h1 h2 ↦ h1.trans h2) (hcne.image _) h𝒢dir
            h𝒢sub h𝒢fin
        obtain ⟨x, hxCmin, hxU⟩ := (hc hCmin).2.2 (n + 1)
        obtain ⟨W, hW𝒢, hxW⟩ := mem_sUnion.1 (hUcov hxU)
        exact hbound W hW𝒢 hxW hxCmin
    · rw [Set.not_nonempty_iff_eq_empty] at hcne
      exact ⟨Oᶜ, hOP, by simp [hcne]⟩
  obtain ⟨A, _, hAmin⟩ := zorn_superset_nonempty P (fun c hc hch _ ↦ hchain c hc hch.symm) Oᶜ hOP
  have hAP : A ∈ P := hAmin.prop
  have hmin_open : ∀ W : Set X, IsOpen W → (A ∩ W).Nonempty → ∃ N : ℕ, A ∩ U N ⊆ W := by
    intro W hW ⟨x₀, hx₀A, hx₀W⟩
    by_contra hall
    push Not at hall
    have hmeet : ∀ n : ℕ, ((A ∩ Wᶜ) ∩ U n).Nonempty := fun n ↦ by
      obtain ⟨x, ⟨hxA, hxU⟩, hxW⟩ := not_subset.1 (hall n)
      exact ⟨x, ⟨hxA, hxW⟩, hxU⟩
    have hmem : A ∩ Wᶜ ∈ P :=
      ⟨inter_subset_left.trans hAP.1, hAP.2.1.inter hW.isClosed_compl, hmeet⟩
    have hEq : A ∩ Wᶜ = A := (hAmin.eq_of_ge hmem inter_subset_left).symm
    have : x₀ ∈ A ∩ Wᶜ := hEq.symm ▸ hx₀A
    exact this.2 hx₀W
  choose a haA haU using hAP.2.2
  let T : ℕ → Set X := fun m ↦ {x : X | ∃ k : ℕ, m ≤ k ∧ x = a k}
  have hTcomp : ∀ m : ℕ, IsCompact (T m) := by
    intro m
    classical
    refine isCompact_iff_finite_subcover.2 fun {ι} W hW hcov ↦ ?_
    have ham : a m ∈ T m := ⟨m, le_rfl, rfl⟩
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov ham)
    obtain ⟨N, hN⟩ := hmin_open (W i₀) (hW i₀) ⟨a m, haA m, hi₀⟩
    have hidx : ∀ k : ℕ, m ≤ k → ∃ i : ι, a k ∈ W i := fun k hmk ↦
      mem_iUnion.1 (hcov ⟨k, hmk, rfl⟩)
    let M : ℕ := max m N
    let s : Finset ℕ := Finset.Ico m M
    let chooseIdx : ∀ k ∈ s, ι := fun k hk ↦ (hidx k (Finset.mem_Ico.1 hk).1).choose
    let t : Finset ι := insert i₀ (s.attach.image fun k ↦ chooseIdx k.val k.property)
    refine ⟨t, ?_⟩
    rintro _ ⟨k, hmk, rfl⟩
    by_cases hk : k < M
    · have hks : k ∈ s := Finset.mem_Ico.2 ⟨hmk, hk⟩
      have hmem : chooseIdx k hks ∈ t :=
        Finset.mem_insert_of_mem (Finset.mem_image.2 ⟨⟨k, hks⟩, Finset.mem_attach _ _, rfl⟩)
      exact mem_iUnion₂.2 ⟨chooseIdx k hks, hmem, (hidx k hmk).choose_spec⟩
    · have hNk : N ≤ k := (le_max_right m N).trans (Nat.le_of_not_lt hk)
      have haN : a k ∈ A ∩ U N := ⟨haA k, hanti hNk (haU k)⟩
      exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ _, hN haN⟩
  let K : ℕ → Set X := fun m ↦ saturation (T m)
  have hKanti : Antitone K := fun m n hmn x hx ↦ by
    obtain ⟨y, ⟨k, hnk, rfl⟩, hyx⟩ := mem_saturation_iff.1 hx
    exact mem_saturation_iff.2 ⟨a k, ⟨k, hmn.trans hnk, rfl⟩, hyx⟩
  have hKsubU : ∀ m : ℕ, K m ⊆ U m := by
    intro m x hx
    obtain ⟨y, ⟨k, hmk, rfl⟩, hyx⟩ := mem_saturation_iff.1 hx
    exact specLE_iff_forall_isOpen.1 hyx (U m) (hUopen m) (hanti hmk (haU k))
  let 𝒦 : Set (Set X) := range K
  have h𝒦dir : DirectedOn (· ⊇ ·) 𝒦 := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨K (max m n), ⟨max m n, rfl⟩, hKanti (le_max_left m n), hKanti (le_max_right m n)⟩
  have h𝒦prop : ∀ C ∈ 𝒦, IsCompact C ∧ IsSaturated C := by
    rintro _ ⟨m, rfl⟩
    exact ⟨IsCompact.saturation (hTcomp m), isSaturated_saturation (T m)⟩
  have h𝒦sub : ⋂₀ 𝒦 ⊆ O := by
    intro x hx
    refine hsub (mem_iInter.2 fun m ↦ hKsubU m (hx (K m) ⟨m, rfl⟩))
  obtain ⟨_, ⟨m, rfl⟩, hmO⟩ :=
    WellFilteredSpace.exists_subset_of_sInter_subset 𝒦 ⟨K 0, 0, rfl⟩ h𝒦dir h𝒦prop O hO h𝒦sub
  have hamK : a m ∈ K m := subset_saturation (T m) ⟨m, le_rfl, rfl⟩
  exact hAP.1 (haA m) (hmO hamK)

/-- **Xi–Lawson / Xu–Shen–Xi–Zhao (2020) local compactness theorem**: every well-filtered
core-compact space is locally compact. -/
theorem locallyCompactSpace_of_wellFiltered_of_coreCompact [WellFilteredSpace X]
    [CoreCompactSpace X] : LocallyCompactSpace X where
  local_compact_nhds x n hn := by
    obtain ⟨U, hUn, hU, hxU⟩ := mem_nhds_iff.1 hn
    obtain ⟨V₀, hV₀, hxV₀, hV₀U⟩ := CoreCompactSpace.exists_wayBelowOpen U hU x hxU
    let step : ∀ W : {W : Set X // IsOpen W ∧ WayBelowOpen V₀ W},
        {W' : Set X // IsOpen W' ∧ WayBelowOpen V₀ W' ∧ WayBelowOpen W' W.val} := fun W ↦
      let h := CoreCompactSpace.interpolate W.property.1 W.property.2
      ⟨h.choose, h.choose_spec⟩
    let Wseq : ℕ → {W : Set X // IsOpen W ∧ WayBelowOpen V₀ W} :=
      Nat.rec ⟨U, hU, hV₀U⟩ fun _ prev ↦
        ⟨(step prev).val, (step prev).property.1, (step prev).property.2.1⟩
    have hstep_wb : ∀ n : ℕ, WayBelowOpen (Wseq (n + 1)).val (Wseq n).val :=
      fun n ↦ (step (Wseq n)).property.2.2
    have hKcomp : IsCompact (⋂ n : ℕ, (Wseq n).val) := by
      refine isCompact_iff_finite_subcover.2 fun {ι} W hW hcov ↦ ?_
      obtain ⟨n, hn⟩ := exists_subset_of_iInter_wayBelowOpen_subset (fun k ↦ (Wseq k).property.1)
        hstep_wb (isOpen_iUnion hW) hcov
      have hcov' : (Wseq n).val ⊆ ⋃₀ (range W) := by
        simpa only [sUnion_range] using hn
      obtain ⟨𝒢, h𝒢sub, h𝒢fin, hcov1⟩ :=
        (hstep_wb n).2 (range W) (by rintro _ ⟨i, rfl⟩; exact hW i) hcov'
      classical
      have hpick : ∀ G : 𝒢, ∃ i : ι, W i = G.val := fun G ↦ h𝒢sub G.property
      choose idx hidx using hpick
      let t : Finset ι :=
        (h𝒢fin.toFinset.attach.image fun G ↦ idx ⟨G.val, h𝒢fin.mem_toFinset.1 G.property⟩)
      refine ⟨t, fun y hy ↦ ?_⟩
      obtain ⟨G, hG𝒢, hyG⟩ := mem_sUnion.1 (hcov1 (mem_iInter.1 hy (n + 1)))
      have hi : idx ⟨G, hG𝒢⟩ ∈ t :=
        Finset.mem_image.2 ⟨⟨G, h𝒢fin.mem_toFinset.2 hG𝒢⟩, Finset.mem_attach _ _, rfl⟩
      exact mem_iUnion₂.2 ⟨idx ⟨G, hG𝒢⟩, hi, (hidx ⟨G, hG𝒢⟩).symm ▸ hyG⟩
    refine ⟨⋂ n : ℕ, (Wseq n).val, ?_, ?_, hKcomp⟩
    · refine mem_nhds_iff.2 ⟨V₀, ?_, hV₀, hxV₀⟩
      intro y hyV₀
      exact mem_iInter.2 fun n ↦ (Wseq n).property.2.1 hyV₀
    · exact (iInter_subset (fun n ↦ (Wseq n).val) 0).trans hUn

/-- **Xi–Lawson / Xu–Shen–Xi–Zhao (2020) theorem**: every well-filtered $T_0$ core-compact space
is sober. -/
theorem soberSpace_of_wellFiltered_of_coreCompact [T0Space X] [WellFilteredSpace X]
    [CoreCompactSpace X] : SoberSpace X :=
  have : LocallyCompactSpace X := locallyCompactSpace_of_wellFiltered_of_coreCompact
  soberSpace_of_wellFiltered_of_locallyCompact

end HofmannXiLawson

/-! ### 3. Continuous and algebraic domain characterisations (Erné / Lawson / Scott) -/

section ContinuousAlgebraicDomains

variable {X : Type u} [TopologicalSpace X]

/-- The order-theoretic way-below relation `x ≪ y` in the specialisation preorder of `X`:
for every nonempty directed set `D` with least upper bound `s` above `y`, some element of `D`
lies above `x`. -/
def SpecWayBelow (x y : X) : Prop :=
  ∀ D : Set X, D.Nonempty → DirectedOn SpecLE D → ∀ s : X, IsSpecLUB D s → SpecLE y s →
    ∃ d ∈ D, SpecLE x d

/-- `SpecWayBelow x y` implies `SpecLE x y`. -/
theorem SpecWayBelow.specLE {x y : X} (h : SpecWayBelow x y) : SpecLE x y := by
  have hdir : DirectedOn SpecLE ({y} : Set X) := by
    intro a ha b hb
    rw [mem_singleton_iff.1 ha, mem_singleton_iff.1 hb]
    exact ⟨y, rfl, specLE_refl y, specLE_refl y⟩
  have hlub : IsSpecLUB ({y} : Set X) y :=
    ⟨fun d hd ↦ by rw [mem_singleton_iff.1 hd]; exact specLE_refl y, fun u hu ↦ hu y rfl⟩
  obtain ⟨d, hd, hxd⟩ := h {y} (singleton_nonempty y) hdir y hlub (specLE_refl y)
  rwa [mem_singleton_iff.1 hd] at hxd

/-- Monotonicity of `SpecWayBelow` in both arguments. -/
theorem SpecWayBelow.mono {x' x y y' : X} (hx : SpecLE x' x) (h : SpecWayBelow x y)
    (hy : SpecLE y y') : SpecWayBelow x' y' :=
  fun D hDne hDdir s hs hy's ↦ by
    obtain ⟨d, hd, hxd⟩ := h D hDne hDdir s hs (hy.trans hy's)
    exact ⟨d, hd, hx.trans hxd⟩

/-- `X` is a dcpo under its specialisation order: it is $T_0$ and every nonempty directed subset
has a specialisation least upper bound. -/
def IsSpecDcpo (X : Type u) [TopologicalSpace X] : Prop :=
  T0Space X ∧ ∀ D : Set X, D.Nonempty → DirectedOn SpecLE D → ∃ s : X, IsSpecLUB D s

/-- `X` is a continuous dcpo under its specialisation order: it is a dcpo and for every `x`,
`{y | SpecWayBelow y x}` is nonempty, directed, and has `x` as its least upper bound. -/
def IsContinuousDcpo (X : Type u) [TopologicalSpace X] : Prop :=
  IsSpecDcpo X ∧ ∀ x : X,
    ({y : X | SpecWayBelow y x}).Nonempty ∧
    DirectedOn SpecLE {y : X | SpecWayBelow y x} ∧
    IsSpecLUB {y : X | SpecWayBelow y x} x

/-- `X` is an algebraic dcpo under its specialisation order: it is a dcpo and for every `x`,
the compact elements `{y | SpecWayBelow y y ∧ SpecLE y x}` below `x` form a nonempty directed
set with least upper bound `x`. -/
def IsAlgebraicDcpo (X : Type u) [TopologicalSpace X] : Prop :=
  IsSpecDcpo X ∧ ∀ x : X,
    ({y : X | SpecWayBelow y y ∧ SpecLE y x}).Nonempty ∧
    DirectedOn SpecLE {y : X | SpecWayBelow y y ∧ SpecLE y x} ∧
    IsSpecLUB {y : X | SpecWayBelow y y ∧ SpecLE y x} x

/-- A dcpo equipped with its Scott topology is a $d$-space. -/
private theorem dSpace_of_isSpecDcpo_of_scott (hdcpo : IsSpecDcpo X) [ScottTopologySpace X] :
    DSpace X where
  t0 := hdcpo.1
  exists_lub_and_mem_closure D hDne hDdir := by
    obtain ⟨s, hs⟩ := hdcpo.2 D hDne hDdir
    refine ⟨s, hs, mem_closure_iff.2 fun U hU hsU ↦ ?_⟩
    have hUscott := (ScottTopologySpace.isOpen_iff_isScottOpenSpec U).1 hU
    obtain ⟨d, hdD, hdU⟩ := hUscott.2 D hDne hDdir s hs hsU
    exact ⟨d, hdU, hdD⟩

/-- Interpolation of `SpecWayBelow` in a continuous dcpo. -/
private theorem specWayBelow_interpolate (hcont : IsContinuousDcpo X) {y x : X}
    (hyx : SpecWayBelow y x) : ∃ z : X, SpecWayBelow y z ∧ SpecWayBelow z x := by
  let I : Set X := {w : X | ∃ z : X, SpecWayBelow w z ∧ SpecWayBelow z x}
  have hIne : I.Nonempty := by
    obtain ⟨z, hzx⟩ := (hcont.2 x).1
    obtain ⟨w, hwz⟩ := (hcont.2 z).1
    exact ⟨w, z, hwz, hzx⟩
  have hIdir : DirectedOn SpecLE I := by
    rintro w₁ ⟨z₁, hw₁, hz₁⟩ w₂ ⟨z₂, hw₂, hz₂⟩
    obtain ⟨z₃, hz₃, h1, h2⟩ := (hcont.2 x).2.1 z₁ hz₁ z₂ hz₂
    obtain ⟨w₃, hw₃, h3, h4⟩ :=
      (hcont.2 z₃).2.1 w₁ (hw₁.mono (specLE_refl _) h1) w₂ (hw₂.mono (specLE_refl _) h2)
    exact ⟨w₃, ⟨z₃, hw₃, hz₃⟩, h3, h4⟩
  have hIlub : IsSpecLUB I x := by
    refine ⟨?_, ?_⟩
    · rintro w ⟨z, hwz, hzx⟩
      exact hwz.specLE.trans hzx.specLE
    · intro u hu
      refine (hcont.2 x).2.2.2 u fun z hzx ↦ ?_
      exact (hcont.2 z).2.2.2 u fun w hwz ↦ hu w ⟨z, hwz, hzx⟩
  obtain ⟨w, ⟨z, hwz, hzx⟩, hyw⟩ := hyx I hIne hIdir x hIlub (specLE_refl x)
  exact ⟨z, hwz.mono hyw (specLE_refl z), hzx⟩

/-- In a $C$-space that is a $d$-space, `SpecWayBelow y x` holds iff
`x ∈ interior (saturation {y})`. -/
theorem specWayBelow_iff_mem_interior_saturation [CSpace X] [DSpace X] {y x : X} :
    SpecWayBelow y x ↔ x ∈ interior (saturation ({y} : Set X)) := by
  have : T0Space X := DSpace.t0
  constructor
  · intro hyx
    let Dx : Set X := {z : X | x ∈ interior (saturation ({z} : Set X))}
    have hDxne : Dx.Nonempty := by
      obtain ⟨z, _, hz⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x trivial
      exact ⟨z, hz⟩
    have hDxdir : DirectedOn SpecLE Dx := by
      intro z₁ hz₁ z₂ hz₂
      have hopen : IsOpen (interior (saturation ({z₁} : Set X)) ∩
          interior (saturation ({z₂} : Set X))) := isOpen_interior.inter isOpen_interior
      obtain ⟨z₃, ⟨h1, h2⟩, hz₃⟩ :=
        CSpace.exists_mem_interior_saturation _ hopen x ⟨hz₁, hz₂⟩
      refine ⟨z₃, hz₃, ?_, ?_⟩
      · simpa only [saturation_singleton_eq, mem_ofPred_eq] using interior_subset h1
      · simpa only [saturation_singleton_eq, mem_ofPred_eq] using interior_subset h2
    have hDxlub : IsSpecLUB Dx x := by
      refine ⟨fun z hz ↦ by simpa [saturation_singleton_eq] using interior_subset hz, fun u hu ↦ ?_⟩
      by_contra hnot
      obtain ⟨z, hzu, hzint⟩ :=
        CSpace.exists_mem_interior_saturation _ isClosed_closure.isOpen_compl x hnot
      exact hzu (hu z hzint)
    obtain ⟨z, hzDx, hyz⟩ := hyx Dx hDxne hDxdir x hDxlub (specLE_refl x)
    have hsub : saturation ({z} : Set X) ⊆ saturation ({y} : Set X) := by
      intro w hw
      simp only [saturation_singleton_eq, mem_ofPred_eq] at hw ⊢
      exact hyz.trans hw
    exact interior_mono hsub hzDx
  · intro hxint D hDne hDdir s hs hxs
    obtain ⟨s', hs', hs'cl⟩ := DSpace.exists_lub_and_mem_closure D hDne hDdir
    have hEq : s = s' := hs.eq hs'
    have hsint : s' ∈ interior (saturation ({y} : Set X)) :=
      specLE_iff_forall_isOpen.1 (hEq ▸ hxs) _ isOpen_interior hxint
    obtain ⟨d, hdint, hdD⟩ := mem_closure_iff.1 hs'cl _ isOpen_interior hsint
    exact ⟨d, hdD, by simpa [saturation_singleton_eq] using interior_subset hdint⟩

/-- **Continuous domain characterisation (Erné / Lawson / Scott)**: a topological space is a
$C$-space and a $d$-space iff it is a continuous dcpo equipped with its Scott topology. -/
theorem cSpace_dSpace_iff_continuousDcpo_scott :
    (CSpace X ∧ DSpace X) ↔ (IsContinuousDcpo X ∧ ScottTopologySpace X) := by
  constructor
  · rintro ⟨hC, hD⟩
    have : T0Space X := hD.t0
    refine ⟨⟨⟨hD.t0, fun D hDne hDdir ↦ ?_⟩, fun x ↦ ?_⟩, scottTopologySpace_of_cSpace_of_dSpace⟩
    · obtain ⟨s, hs, _⟩ := hD.exists_lub_and_mem_closure D hDne hDdir
      exact ⟨s, hs⟩
    · have hEq : {y : X | SpecWayBelow y x} = {y : X | x ∈ interior (saturation ({y} : Set X))} :=
        Set.ext fun _ ↦ specWayBelow_iff_mem_interior_saturation
      rw [hEq]
      refine ⟨?_, ?_, ?_⟩
      · obtain ⟨y, _, hy⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x trivial
        exact ⟨y, hy⟩
      · intro z₁ hz₁ z₂ hz₂
        have hopen : IsOpen (interior (saturation ({z₁} : Set X)) ∩
            interior (saturation ({z₂} : Set X))) := isOpen_interior.inter isOpen_interior
        obtain ⟨z₃, ⟨h1, h2⟩, hz₃⟩ :=
          CSpace.exists_mem_interior_saturation _ hopen x ⟨hz₁, hz₂⟩
        refine ⟨z₃, hz₃, ?_, ?_⟩
        · simpa only [saturation_singleton_eq, mem_ofPred_eq] using interior_subset h1
        · simpa only [saturation_singleton_eq, mem_ofPred_eq] using interior_subset h2
      · refine ⟨fun z hz ↦ by simpa [saturation_singleton_eq] using interior_subset hz,
          fun u hu ↦ ?_⟩
        by_contra hnot
        obtain ⟨z, hzu, hzint⟩ :=
          CSpace.exists_mem_interior_saturation _ isClosed_closure.isOpen_compl x hnot
        exact hzu (hu z hzint)
  · rintro ⟨hcont, hscott⟩
    refine ⟨⟨fun U hU x hxU ↦ ?_⟩, dSpace_of_isSpecDcpo_of_scott hcont.1⟩
    have hUscott := (hscott.isOpen_iff_isScottOpenSpec U).1 hU
    obtain ⟨y, hyx, hyU⟩ :=
      hUscott.2 {y : X | SpecWayBelow y x} (hcont.2 x).1 (hcont.2 x).2.1 x (hcont.2 x).2.2 hxU
    have hWopen : IsOpen {z : X | SpecWayBelow y z} := by
      rw [hscott.isOpen_iff_isScottOpenSpec]
      refine ⟨isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ha.mono (specLE_refl y) hab,
        fun D hDne hDdir s hs hys ↦ ?_⟩
      obtain ⟨w, hyw, hws⟩ := specWayBelow_interpolate hcont hys
      obtain ⟨d, hdD, hwd⟩ := hws D hDne hDdir s hs (specLE_refl s)
      exact ⟨d, hdD, hyw.mono (specLE_refl y) hwd⟩
    have hWsub : {z : X | SpecWayBelow y z} ⊆ saturation ({y} : Set X) := fun z hz ↦ by
      simpa only [saturation_singleton_eq, mem_ofPred_eq] using hz.specLE
    exact ⟨y, hyU, interior_maximal hWsub hWopen hyx⟩

/-- **Algebraic domain characterisation (Erné / Lawson / Scott)**: a topological space is a
$B$-space and a $d$-space iff it is an algebraic dcpo equipped with its Scott topology. -/
theorem bSpace_dSpace_iff_algebraicDcpo_scott :
    (BSpace X ∧ DSpace X) ↔ (IsAlgebraicDcpo X ∧ ScottTopologySpace X) := by
  constructor
  · rintro ⟨hB, hD⟩
    have : CSpace X := cSpace_of_bSpace
    have : T0Space X := hD.t0
    have hcomp_iff : ∀ y : X, SpecWayBelow y y ↔ IsOpen (saturation ({y} : Set X)) := by
      intro y
      rw [specWayBelow_iff_mem_interior_saturation]
      constructor
      · intro hyint
        have hsub : saturation ({y} : Set X) ⊆ interior (saturation ({y} : Set X)) := fun z hz ↦ by
          have hyz : SpecLE y z := by simpa only [saturation_singleton_eq, mem_ofPred_eq] using hz
          exact specLE_iff_forall_isOpen.1 hyz _ isOpen_interior hyint
        rw [← subset_antisymm interior_subset hsub]
        exact isOpen_interior
      · intro hopen
        rw [hopen.interior_eq]
        exact mem_saturation_singleton y
    refine ⟨⟨⟨hD.t0, fun D hDne hDdir ↦ ?_⟩, fun x ↦ ?_⟩, scottTopologySpace_of_cSpace_of_dSpace⟩
    · obtain ⟨s, hs, _⟩ := hD.exists_lub_and_mem_closure D hDne hDdir
      exact ⟨s, hs⟩
    · have hEq : {y : X | SpecWayBelow y y ∧ SpecLE y x} =
          {y : X | IsOpen (saturation ({y} : Set X)) ∧ x ∈ saturation ({y} : Set X)} := by
        ext y
        simp only [mem_ofPred_eq, hcomp_iff y, saturation_singleton_eq]
      rw [hEq]
      refine ⟨?_, ?_, ?_⟩
      · obtain ⟨y, _, hopen, hmem⟩ := BSpace.exists_open_saturation univ isOpen_univ x trivial
        exact ⟨y, hopen, hmem⟩
      · rintro y₁ ⟨h1open, h1mem⟩ y₂ ⟨h2open, h2mem⟩
        obtain ⟨z, ⟨hz1, hz2⟩, hzopen, hzmem⟩ :=
          BSpace.exists_open_saturation _ (h1open.inter h2open) x ⟨h1mem, h2mem⟩
        refine ⟨z, ⟨hzopen, hzmem⟩, ?_, ?_⟩
        · simpa only [saturation_singleton_eq, mem_ofPred_eq] using hz1
        · simpa only [saturation_singleton_eq, mem_ofPred_eq] using hz2
      · refine ⟨fun y hy ↦ by simpa [saturation_singleton_eq] using hy.2, fun u hu ↦ ?_⟩
        by_contra hnot
        obtain ⟨y, hyu, hyopen, hymem⟩ :=
          BSpace.exists_open_saturation _ isClosed_closure.isOpen_compl x hnot
        exact hyu (hu y ⟨hyopen, hymem⟩)
  · rintro ⟨halg, hscott⟩
    refine ⟨⟨fun U hU x hxU ↦ ?_⟩, dSpace_of_isSpecDcpo_of_scott halg.1⟩
    have hUscott := (hscott.isOpen_iff_isScottOpenSpec U).1 hU
    obtain ⟨y, ⟨hycomp, hyx⟩, hyU⟩ :=
      hUscott.2 {y : X | SpecWayBelow y y ∧ SpecLE y x} (halg.2 x).1 (halg.2 x).2.1 x
        (halg.2 x).2.2 hxU
    have hyopen : IsOpen (saturation ({y} : Set X)) := by
      rw [hscott.isOpen_iff_isScottOpenSpec]
      refine ⟨isSaturated_saturation {y}, fun D hDne hDdir s hs hys ↦ ?_⟩
      have hys' : SpecLE y s := by simpa only [saturation_singleton_eq, mem_ofPred_eq] using hys
      obtain ⟨d, hdD, hyd⟩ := hycomp D hDne hDdir s hs hys'
      exact ⟨d, hdD, by simpa [saturation_singleton_eq] using hyd⟩
    exact ⟨y, hyU, hyopen, by simpa [saturation_singleton_eq] using hyx⟩

end ContinuousAlgebraicDomains

/-! ### 4. Erné's ABC and Alexandrov–Kripke equivalences -/

section AlexandrovKripke

variable {X : Type u} [TopologicalSpace X]

/-- **Erné's ABC equivalence**: a $T_0$ space is Alexandrov-discrete iff it is both $T_D$ and a
$C$-space. -/
theorem alexandrovDiscrete_iff_tdSpace_and_cSpace [T0Space X] :
    AlexandrovDiscrete X ↔ TDSpace X ∧ CSpace X :=
  ⟨fun _ ↦
      have : BSpace X := bSpace_of_alexandrovDiscrete
      ⟨tdSpace_of_alexandrovDiscrete, cSpace_of_bSpace⟩,
   fun ⟨_, _⟩ ↦ alexandrovDiscrete_of_tdSpace_of_cSpace⟩

/-- **Alexandrov $d$-space equivalence**: a $T_0$ Alexandrov-discrete space is a $d$-space iff
its specialisation order admits no strictly ascending $\omega$-chain. -/
theorem alexandrov_dSpace_iff_noStrictAscChain [T0Space X] [AlexandrovDiscrete X] :
    DSpace X ↔ ¬ ∃ f : ℕ → X, ∀ n, SpecLE (f n) (f (n + 1)) ∧ f n ≠ f (n + 1) := by
  have hopen_sat : ∀ x : X, IsOpen (saturation ({x} : Set X)) := fun x ↦
    isOpen_sInter fun _ hW ↦ hW.1
  constructor
  · rintro hD ⟨f, hf⟩
    have hmono : ∀ {m n : ℕ}, m ≤ n → SpecLE (f m) (f n) := by
      intro m n hmn
      induction hmn with
      | refl => exact specLE_refl _
      | step _ ih => exact ih.trans (hf _).1
    let D : Set X := range f
    have hDdir : DirectedOn SpecLE D := by
      rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
      exact ⟨f (max m n), ⟨max m n, rfl⟩, hmono (le_max_left m n), hmono (le_max_right m n)⟩
    obtain ⟨s, hs, hscl⟩ := hD.exists_lub_and_mem_closure D ⟨f 0, 0, rfl⟩ hDdir
    obtain ⟨_, hmem, ⟨k, rfl⟩⟩ :=
      mem_closure_iff.1 hscl (saturation ({s} : Set X)) (hopen_sat s) (mem_saturation_singleton s)
    have hsk : SpecLE s (f k) := by simpa only [saturation_singleton_eq, mem_ofPred_eq] using hmem
    have hk1s : SpecLE (f (k + 1)) s := hs.1 _ ⟨k + 1, rfl⟩
    have hEq : f (k + 1) = f k := SpecLE.antisymm (hk1s.trans hsk) (hf k).1
    exact (hf k).2 hEq.symm
  · intro hno
    refine ⟨inferInstance, fun D hDne hDdir ↦ ?_⟩
    have hex_max : ∃ s ∈ D, ∀ d ∈ D, SpecLE d s := by
      by_contra hnomax
      push Not at hnomax
      have hstep : ∀ x : D, ∃ y : D, SpecLE x.val y.val ∧ x.val ≠ y.val := by
        intro x
        obtain ⟨d, hdD, hnotle⟩ := hnomax x.val x.property
        obtain ⟨z, hzD, hxz, hdz⟩ := hDdir x.val x.property d hdD
        refine ⟨⟨z, hzD⟩, hxz, fun hEq ↦ hnotle (hEq ▸ hdz)⟩
      obtain ⟨x₀, hx₀⟩ := hDne
      let seq : ℕ → D := Nat.rec ⟨x₀, hx₀⟩ fun _ prev ↦ (hstep prev).choose
      exact hno ⟨fun n ↦ (seq n).val, fun n ↦ (hstep (seq n)).choose_spec⟩
    obtain ⟨s, hsD, hsmax⟩ := hex_max
    exact ⟨s, ⟨hsmax, fun u hu ↦ hu s hsD⟩, subset_closure hsD⟩

/-- **Alexandrov Noetherian equivalence**: an Alexandrov-discrete space is Noetherian iff
every saturated set is a finite union of principal upper sets generated by elements inside it. -/
theorem alexandrov_noetherian_iff_finite_minimals [AlexandrovDiscrete X] :
    NoetherianSpace X ↔
      ∀ U : Set X, IsSaturated U →
        ∃ F : Finset X, (F : Set X) ⊆ U ∧ U = ⋃ x ∈ F, saturation {x} := by
  have hopen_sat : ∀ x : X, IsOpen (saturation ({x} : Set X)) := fun x ↦
    isOpen_sInter fun _ hW ↦ hW.1
  constructor
  · intro hNoeth U hUsat
    classical
    have hcov : U ⊆ ⋃ x ∈ U, saturation ({x} : Set X) := fun x hx ↦
      mem_iUnion₂.2 ⟨x, hx, mem_saturation_singleton x⟩
    obtain ⟨Fset, hFsetU, hFsetFin, hFcov⟩ :=
      (NoetherianSpace.isCompact U).elim_finite_subcover_image (fun x _ ↦ hopen_sat x) hcov
    refine ⟨hFsetFin.toFinset, fun x hx ↦ hFsetU (hFsetFin.mem_toFinset.1 hx),
      subset_antisymm ?_ ?_⟩
    · intro z hz
      obtain ⟨x, hxF, hzx⟩ := mem_iUnion₂.1 (hFcov hz)
      exact mem_iUnion₂.2 ⟨x, hFsetFin.mem_toFinset.2 hxF, hzx⟩
    · refine iUnion₂_subset fun x hx z hz ↦ ?_
      have hxU : x ∈ U := hFsetU (hFsetFin.mem_toFinset.1 hx)
      have hxz : SpecLE x z := by simpa only [saturation_singleton_eq, mem_ofPred_eq] using hz
      exact isSaturated_iff_forall_specLE.1 hUsat x hxU z hxz
  · intro hfin
    rw [noetherianSpace_iff_opens]
    intro U
    obtain ⟨F, _, hEq⟩ := hfin U.carrier (IsOpen.isSaturated U.isOpen)
    rw [show (U : Set X) = U.carrier from rfl, hEq]
    exact F.isCompact_biUnion fun x _ ↦ isCompact_saturation_singleton x

/-- **Finite space characterisation**: a $T_0$ space is finite iff it is Alexandrov-discrete,
Noetherian, and a $d$-space. -/
theorem finite_iff_alexandrov_noetherian_dSpace [T0Space X] :
    Finite X ↔ AlexandrovDiscrete X ∧ NoetherianSpace X ∧ DSpace X := by
  constructor
  · intro hFin
    have : SoberSpace X := soberSpace_of_finite_of_t0Space
    have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
    refine ⟨inferInstance, noetherianSpace_iff_isCompact.2 fun s ↦ (Set.toFinite s).isCompact,
      dSpace_of_wellFilteredSpace⟩
  · rintro ⟨_, _, _⟩
    exact finite_of_noetherian_of_alexandrov_of_dSpace

end AlexandrovKripke

/-! ### 5. Day–Kelly / Isbell exponentiability theorem -/

section DayKellyIsbell

variable {X : Type u} [TopologicalSpace X]

/-- In Mathlib's Sierpiński topology on `Prop`, every open set containing `False` also contains
`True`. -/
private theorem sierpinskiSpace_true_of_false {S : Set Prop} (hS : IsOpen S) (hF : False ∈ S) :
    True ∈ S := by
  induction hS with
  | basic _ h =>
    rw [mem_singleton_iff] at h
    subst h
    have : False = True := hF
    exact (this ▸ trivial : False).elim
  | univ => exact trivial
  | inter _ _ _ _ ih1 ih2 => exact ⟨ih1 hF.1, ih2 hF.2⟩
  | sUnion _ _ ih =>
    obtain ⟨A, hA, hFA⟩ := hF
    exact ⟨A, hA, ih A hA hFA⟩

/-- A map `f : Y → Prop` is continuous (for Mathlib's Sierpiński topology on `Prop`) iff
`{y | f y}` is open. -/
theorem continuous_sierpinskiSpace_iff {Y : Type*} [TopologicalSpace Y] {f : Y → Prop} :
    Continuous f ↔ IsOpen {y : Y | f y} := by
  constructor
  · intro hf
    have htrue : IsOpen ({True} : Set Prop) :=
      TopologicalSpace.isOpen_generateFrom_of_mem rfl
    simpa only [preimage_singleton_true] using htrue.preimage hf
  · intro hf
    rw [continuous_generateFrom_iff]
    rintro _ rfl
    simpa only [preimage_singleton_true] using hf

/-- The Scott topology on the open-set lattice `Opens X`: `𝒪 ⊆ Opens X` is open iff it is
upward-closed and meets every nonempty directed family of open sets whose union lies in `𝒪`. -/
@[instance_reducible]
def scottOpensTopology (X : Type u) [TopologicalSpace X] : TopologicalSpace (Opens X) where
  IsOpen 𝒪 :=
    (∀ U ∈ 𝒪, ∀ V : Opens X, U ≤ V → V ∈ 𝒪) ∧
    ∀ 𝒟 : Set (Opens X), 𝒟.Nonempty → DirectedOn (· ≤ ·) 𝒟 → sSup 𝒟 ∈ 𝒪 → (𝒟 ∩ 𝒪).Nonempty
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ ⟨D, hD⟩ _ _ ↦ ⟨D, hD, trivial⟩⟩
  isOpen_inter 𝒪₁ 𝒪₂ h₁ h₂ := by
    refine ⟨fun U hU V hUV ↦ ⟨h₁.1 U hU.1 V hUV, h₂.1 U hU.2 V hUV⟩,
      fun 𝒟 h𝒟ne h𝒟dir hsup ↦ ?_⟩
    obtain ⟨D₁, hD₁𝒟, hD₁⟩ := h₁.2 𝒟 h𝒟ne h𝒟dir hsup.1
    obtain ⟨D₂, hD₂𝒟, hD₂⟩ := h₂.2 𝒟 h𝒟ne h𝒟dir hsup.2
    obtain ⟨D₃, hD₃𝒟, h13, h23⟩ := h𝒟dir D₁ hD₁𝒟 D₂ hD₂𝒟
    exact ⟨D₃, hD₃𝒟, h₁.1 D₁ hD₁ D₃ h13, h₂.1 D₂ hD₂ D₃ h23⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    refine ⟨fun U ⟨𝒪, h𝒪, hU𝒪⟩ V hUV ↦ ⟨𝒪, h𝒪, (h𝒮 𝒪 h𝒪).1 U hU𝒪 V hUV⟩,
      fun 𝒟 h𝒟ne h𝒟dir ⟨𝒪, h𝒪, hsup⟩ ↦ ?_⟩
    obtain ⟨D, hD𝒟, hD𝒪⟩ := (h𝒮 𝒪 h𝒪).2 𝒟 h𝒟ne h𝒟dir hsup
    exact ⟨D, hD𝒟, 𝒪, h𝒪, hD𝒪⟩

/-- The evaluation map `(U, x) ↦ (x ∈ U)` from `Opens X × X` to `Prop`. -/
def evalOpens (X : Type u) [TopologicalSpace X] : Opens X × X → Prop :=
  fun p ↦ p.2 ∈ p.1.carrier

/-- Currying a continuous map `Y × X → Prop` (with the Sierpiński topology on `Prop`) yields a map
`Y → Opens X`. -/
def curryOpens {Y : Type v} [TopologicalSpace Y] (f : Y × X → Prop) (hf : Continuous f) :
    Y → Opens X :=
  fun y ↦ ⟨{x : X | f (y, x)},
    continuous_sierpinskiSpace_iff.1 (hf.comp (continuous_const.prodMk continuous_id))⟩

/-- Currying any continuous map `Y × X → Prop` is continuous into `(Opens X, scottOpensTopology X)`
(for any space `X`). -/
theorem continuous_curryOpens_scottOpens {Y : Type v} [TopologicalSpace Y] (f : Y × X → Prop)
    (hf : Continuous f) :
    @Continuous Y (Opens X) _ (scottOpensTopology X) (curryOpens f hf) := by
  let : TopologicalSpace (Opens X) := scottOpensTopology X
  rw [continuous_def]
  intro 𝒪 h𝒪
  rw [isOpen_iff_forall_mem_open]
  intro y₀ hy₀
  have hSopen : IsOpen {p : Y × X | f p} := continuous_sierpinskiSpace_iff.1 hf
  let slice : Set Y → Opens X := fun W ↦
    ⟨⋃₀ {V : Set X | IsOpen V ∧ W ×ˢ V ⊆ {p : Y × X | f p}},
      isOpen_sUnion fun _ hV ↦ hV.1⟩
  let 𝒟 : Set (Opens X) := {U : Opens X | ∃ W : Set Y, IsOpen W ∧ y₀ ∈ W ∧ U = slice W}
  have h𝒟ne : 𝒟.Nonempty := ⟨slice univ, univ, isOpen_univ, trivial, rfl⟩
  have h𝒟dir : DirectedOn (· ≤ ·) 𝒟 := by
    rintro _ ⟨W₁, hW₁, hy₁, rfl⟩ _ ⟨W₂, hW₂, hy₂, rfl⟩
    refine ⟨slice (W₁ ∩ W₂), ⟨W₁ ∩ W₂, hW₁.inter hW₂, ⟨hy₁, hy₂⟩, rfl⟩, ?_, ?_⟩
    · intro x ⟨V, ⟨hVopen, hWV⟩, hxV⟩
      exact ⟨V, ⟨hVopen, (prod_mono_left inter_subset_left).trans hWV⟩, hxV⟩
    · intro x ⟨V, ⟨hVopen, hWV⟩, hxV⟩
      exact ⟨V, ⟨hVopen, (prod_mono_left inter_subset_right).trans hWV⟩, hxV⟩
  have hle : curryOpens f hf y₀ ≤ sSup 𝒟 := by
    intro x hx
    have hmem : (y₀, x) ∈ {p : Y × X | f p} := hx
    obtain ⟨W, V, hW, hV, hy₀W, hxV, hWV⟩ := isOpen_prod_iff.1 hSopen y₀ x hmem
    have hxslice : x ∈ (slice W).carrier := ⟨V, ⟨hV, hWV⟩, hxV⟩
    exact (le_sSup (show slice W ∈ 𝒟 from ⟨W, hW, hy₀W, rfl⟩)) hxslice
  have hsup𝒪 : sSup 𝒟 ∈ 𝒪 := h𝒪.1 (curryOpens f hf y₀) hy₀ (sSup 𝒟) hle
  obtain ⟨_, ⟨W, hWopen, hy₀W, rfl⟩, hW𝒪⟩ := h𝒪.2 𝒟 h𝒟ne h𝒟dir hsup𝒪
  refine ⟨W, fun y hyW ↦ ?_, hWopen, hy₀W⟩
  refine h𝒪.1 (slice W) hW𝒪 (curryOpens f hf y) ?_
  intro x ⟨V, ⟨_, hWV⟩, hxV⟩
  exact hWV ⟨hyW, hxV⟩

/-- **Day–Kelly / Isbell (forward direction)**: if `X` is core-compact, then evaluation
`(Opens X, scottOpensTopology X) × X → Prop` is continuous. -/
theorem continuous_eval_scottOpens_of_coreCompact [CoreCompactSpace X] :
    @Continuous (Opens X × X) Prop
      (@instTopologicalSpaceProd (Opens X) X (scottOpensTopology X) ‹_›)
      sierpinskiSpace (evalOpens X) := by
  let : TopologicalSpace (Opens X) := scottOpensTopology X
  rw [continuous_sierpinskiSpace_iff, isOpen_prod_iff]
  intro U x hxU
  obtain ⟨V, hVopen, hxV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen U.carrier U.isOpen x hxU
  let 𝒪 : Set (Opens X) := {W : Opens X | WayBelowOpen V W.carrier}
  have h𝒪open : IsOpen 𝒪 := by
    refine ⟨fun W hW W' hWW' ↦ hW.mono subset_rfl hWW', fun 𝒟 h𝒟ne h𝒟dir hsup ↦ ?_⟩
    obtain ⟨W, _, hVW, hWsup⟩ := CoreCompactSpace.interpolate (sSup 𝒟).isOpen hsup
    have hcov : (sSup 𝒟).carrier ⊆ ⋃₀ ((fun D : Opens X ↦ D.carrier) '' 𝒟) := by
      intro z hz
      obtain ⟨D, hD𝒟, hzD⟩ := Opens.mem_sSup.1 hz
      exact mem_sUnion.2 ⟨D.carrier, ⟨D, hD𝒟, rfl⟩, hzD⟩
    have hopen_img : ∀ A ∈ (fun D : Opens X ↦ D.carrier) '' 𝒟, IsOpen A := by
      rintro _ ⟨D, _, rfl⟩
      exact D.isOpen
    obtain ⟨𝒢, h𝒢sub, h𝒢fin, hWcov⟩ := hWsup.2 _ hopen_img hcov
    have hdir_img : DirectedOn (· ⊆ ·) ((fun D : Opens X ↦ D.carrier) '' 𝒟) := by
      rintro _ ⟨D₁, hD₁, rfl⟩ _ ⟨D₂, hD₂, rfl⟩
      obtain ⟨D₃, hD₃, h13, h23⟩ := h𝒟dir D₁ hD₁ D₂ hD₂
      exact ⟨D₃.carrier, ⟨D₃, hD₃, rfl⟩, h13, h23⟩
    obtain ⟨_, ⟨D, hD𝒟, rfl⟩, hbound⟩ :=
      exists_upper_bound_of_directedOn (fun h1 h2 ↦ h1.trans h2) (h𝒟ne.image _) hdir_img
        h𝒢sub h𝒢fin
    refine ⟨D, hD𝒟, hVW.mono subset_rfl (hWcov.trans (sUnion_subset hbound))⟩
  refine ⟨𝒪, V, h𝒪open, hVopen, hVU, hxV, ?_⟩
  rintro ⟨W, y⟩ ⟨hW, hyV⟩
  exact hW.1 hyV

/-- In a core-compact space, currying gives a bijection between continuous maps
`Y × X → Prop` and continuous maps `Y → (Opens X, scottOpensTopology X)`. -/
def curryOpensEquiv [CoreCompactSpace X] {Y : Type v} [TopologicalSpace Y] :
    letI : TopologicalSpace (Opens X) := scottOpensTopology X
    C(Y × X, Prop) ≃ C(Y, Opens X) := by
  letI : TopologicalSpace (Opens X) := scottOpensTopology X
  refine
    { toFun := fun f ↦ ⟨curryOpens f f.continuous, continuous_curryOpens_scottOpens f f.continuous⟩
      invFun := fun g ↦
        ⟨fun p ↦ evalOpens X (g p.1, p.2),
          continuous_eval_scottOpens_of_coreCompact.comp
            ((g.continuous.comp continuous_fst).prodMk continuous_snd)⟩
      left_inv := fun f ↦ by
        ext ⟨y, x⟩
        rfl
      right_inv := fun g ↦ by
        ext y x
        rfl }

/-- Sierpiński exponentiability of `X`: there exists a topology on `Opens X` making evaluation
continuous and currying continuous for all test spaces `Y` in the same universe. -/
def IsExponentiableSierpinski (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ t : TopologicalSpace (Opens X),
    @Continuous (Opens X × X) Prop (@instTopologicalSpaceProd (Opens X) X t ‹_›)
      sierpinskiSpace (evalOpens X) ∧
    ∀ (Y : Type u) [TopologicalSpace Y] (f : Y × X → Prop) (hf : Continuous f),
      @Continuous Y (Opens X) _ t (curryOpens f hf)

/-- **Day–Kelly / Isbell (converse direction)**: if the Sierpiński space is exponentiable by `X`,
then `X` is core-compact. -/
theorem coreCompactSpace_of_exponentiable_sierpinski (hexp : IsExponentiableSierpinski X) :
    CoreCompactSpace X := by
  obtain ⟨t, heval, hcurry⟩ := hexp
  have ht_scott : ∀ 𝒪 : Set (Opens X), t.IsOpen 𝒪 → (scottOpensTopology X).IsOpen 𝒪 := by
    intro 𝒪 h𝒪
    refine ⟨?_, ?_⟩
    · intro U hU𝒪 V hUV
      let : TopologicalSpace (ULift.{u} Prop) :=
        TopologicalSpace.induced ULift.down sierpinskiSpace
      let f : ULift.{u} Prop × X → Prop := fun p ↦ p.2 ∈ U.carrier ∨ (p.1.down ∧ p.2 ∈ V.carrier)
      have hf : Continuous f := by
        rw [continuous_sierpinskiSpace_iff]
        have hEq : {p : ULift.{u} Prop × X | f p} =
            (univ ×ˢ U.carrier) ∪ (({⟨True⟩} : Set (ULift.{u} Prop)) ×ˢ V.carrier) := by
          ext ⟨⟨p⟩, x⟩
          simp only [f, mem_ofPred_eq, mem_union, mem_prod, mem_univ, true_and, mem_singleton_iff,
            ULift.up_inj, eq_iff_iff, iff_true]
        rw [hEq]
        refine (isOpen_univ.prod U.isOpen).union (IsOpen.prod ?_ V.isOpen)
        refine ⟨{True}, TopologicalSpace.isOpen_generateFrom_of_mem rfl, ?_⟩
        ext ⟨p⟩
        simp only [preimage_singleton_true, mem_ofPred_eq, mem_singleton_iff, ULift.up.injEq,
            eq_iff_iff, iff_true]
      have hg := hcurry (ULift.{u} Prop) f hf
      have hpre : IsOpen (curryOpens f hf ⁻¹' 𝒪) := hg.isOpen_preimage 𝒪 h𝒪
      obtain ⟨S, hSopen, hSeq⟩ := hpre
      have hF : False ∈ S := by
        have hmem : ULift.up.{u} False ∈ curryOpens f hf ⁻¹' 𝒪 := by
          have hEqU : curryOpens f hf ⟨False⟩ = U := by
            apply Opens.ext
            ext x
            simp only [curryOpens, Opens.carrier_eq_coe, SetLike.mem_coe, false_and, or_false,
                SetLike.setOfPred_mem_eq, Opens.mk_coe, f]
          change curryOpens f hf ⟨False⟩ ∈ 𝒪
          rw [hEqU]
          exact hU𝒪
        rw [← hSeq] at hmem
        exact hmem
      have hT : True ∈ S := sierpinskiSpace_true_of_false hSopen hF
      have hmemT : ULift.up.{u} True ∈ curryOpens f hf ⁻¹' 𝒪 := by
        rw [← hSeq]
        exact hT
      have hEqV : curryOpens f hf ⟨True⟩ = V := by
        apply Opens.ext
        ext x
        simp only [curryOpens, Opens.coe_mk, mem_ofPred_eq, f, true_and]
        exact ⟨fun h ↦ h.elim (fun hx ↦ hUV hx) id, Or.inr⟩
      change curryOpens f hf ⟨True⟩ ∈ 𝒪 at hmemT
      rwa [hEqV] at hmemT
    · intro 𝒟 h𝒟ne h𝒟dir hsup𝒪
      let tY : TopologicalSpace (Option 𝒟) :=
        { IsOpen := fun A ↦ none ∈ A → ∃ D₀ ∈ 𝒟, ∀ D : 𝒟, D₀ ≤ D.val → some D ∈ A
          isOpen_univ := fun _ ↦
            let ⟨D₀, hD₀⟩ := h𝒟ne
            ⟨D₀, hD₀, fun _ _ ↦ trivial⟩
          isOpen_inter := fun A B hA hB hAB ↦ by
            obtain ⟨D₁, hD₁, h1⟩ := hA hAB.1
            obtain ⟨D₂, hD₂, h2⟩ := hB hAB.2
            obtain ⟨D₃, hD₃, h13, h23⟩ := h𝒟dir D₁ hD₁ D₂ hD₂
            exact ⟨D₃, hD₃, fun D h3D ↦ ⟨h1 D (h13.trans h3D), h2 D (h23.trans h3D)⟩⟩
          isOpen_sUnion := fun 𝒮 h𝒮 ⟨A, hA𝒮, hnone⟩ ↦ by
            obtain ⟨D₀, hD₀, hA⟩ := h𝒮 A hA𝒮 hnone
            exact ⟨D₀, hD₀, fun D hD ↦ ⟨A, hA𝒮, hA D hD⟩⟩ }
      let : TopologicalSpace (Option 𝒟) := tY
      let f : Option 𝒟 × X → Prop := fun p ↦
        match p.1 with
        | none => p.2 ∈ (sSup 𝒟).carrier
        | some D => p.2 ∈ D.val.carrier
      have hf : Continuous f := by
        rw [continuous_sierpinskiSpace_iff, isOpen_prod_iff]
        intro y x hx
        cases y with
        | none =>
          obtain ⟨D₀, hD₀𝒟, hxD₀⟩ := Opens.mem_sSup.1 hx
          let A : Set (Option 𝒟) := {z | z = none ∨ ∃ D : 𝒟, z = some D ∧ D₀ ≤ D.val}
          have hAopen : IsOpen A := fun _ ↦ ⟨D₀, hD₀𝒟, fun D hD ↦ Or.inr ⟨D, rfl, hD⟩⟩
          refine ⟨A, D₀.carrier, hAopen, D₀.isOpen, Or.inl rfl, hxD₀, ?_⟩
          rintro ⟨z, w⟩ ⟨hz, hw⟩
          rcases hz with rfl | ⟨D, rfl, hD⟩
          · exact (le_sSup hD₀𝒟) hw
          · exact hD hw
        | some D =>
          have hAopen : IsOpen ({some D} : Set (Option 𝒟)) := fun h ↦ by simp only [
              mem_singleton_iff, reduceCtorEq] at h
          refine ⟨{some D}, D.val.carrier, hAopen, D.val.isOpen, rfl, hx, ?_⟩
          rintro ⟨z, w⟩ ⟨rfl, hw⟩
          exact hw
      have hg := hcurry (Option 𝒟) f hf
      have hpre : IsOpen (curryOpens f hf ⁻¹' 𝒪) := hg.isOpen_preimage 𝒪 h𝒪
      have hnone : none ∈ curryOpens f hf ⁻¹' 𝒪 := by
        have hEq : curryOpens f hf none = sSup 𝒟 := by
          apply Opens.ext
          ext x
          rfl
        change curryOpens f hf none ∈ 𝒪
        rwa [hEq]
      obtain ⟨D₀, hD₀𝒟, hD₀⟩ := hpre hnone
      have hmem : some ⟨D₀, hD₀𝒟⟩ ∈ curryOpens f hf ⁻¹' 𝒪 := hD₀ ⟨D₀, hD₀𝒟⟩ le_rfl
      have hEq : curryOpens f hf (some ⟨D₀, hD₀𝒟⟩) = D₀ := by
        apply Opens.ext
        ext x
        rfl
      change curryOpens f hf (some ⟨D₀, hD₀𝒟⟩) ∈ 𝒪 at hmem
      rw [hEq] at hmem
      exact ⟨D₀, hD₀𝒟, hmem⟩
  refine ⟨fun U hU x hxU ↦ ?_⟩
  let : TopologicalSpace (Opens X) := t
  have hevalOpen : IsOpen {p : Opens X × X | evalOpens X p} :=
    continuous_sierpinskiSpace_iff.1 heval
  obtain ⟨𝒪, V, h𝒪open, hVopen, hU𝒪, hxV, hprod⟩ :=
    isOpen_prod_iff.1 hevalOpen ⟨U, hU⟩ x hxU
  have h𝒪scott := ht_scott 𝒪 h𝒪open
  refine ⟨V, hVopen, hxV, fun y hyV ↦
      (hprod (show ((⟨U, hU⟩ : Opens X), y) ∈ 𝒪 ×ˢ V from ⟨hU𝒪, hyV⟩)),
    fun 𝒰 h𝒰 hcov ↦ ?_⟩
  let 𝒟 : Set (Opens X) :=
    {W : Opens X | ∃ ℱ ⊆ 𝒰, ℱ.Finite ∧ W.carrier = ⋃₀ ℱ}
  have h𝒟ne : 𝒟.Nonempty := ⟨⟨∅, isOpen_empty⟩, ∅, empty_subset _, finite_empty, sUnion_empty.symm⟩
  have h𝒟dir : DirectedOn (· ≤ ·) 𝒟 := by
    rintro W₁ ⟨ℱ₁, hℱ₁sub, hℱ₁fin, hW₁⟩ W₂ ⟨ℱ₂, hℱ₂sub, hℱ₂fin, hW₂⟩
    refine ⟨⟨⋃₀ (ℱ₁ ∪ ℱ₂), isOpen_sUnion fun A hA ↦
        h𝒰 A (hA.elim (fun h ↦ hℱ₁sub h) (fun h ↦ hℱ₂sub h))⟩,
      ⟨ℱ₁ ∪ ℱ₂, union_subset hℱ₁sub hℱ₂sub, hℱ₁fin.union hℱ₂fin, rfl⟩, ?_, ?_⟩
    · intro z hz
      change z ∈ W₁.carrier at hz
      rw [hW₁] at hz
      exact sUnion_mono subset_union_left hz
    · intro z hz
      change z ∈ W₂.carrier at hz
      rw [hW₂] at hz
      exact sUnion_mono subset_union_right hz
  have hUle : (⟨U, hU⟩ : Opens X) ≤ sSup 𝒟 := by
    intro z hzU
    obtain ⟨A, hA𝒰, hzA⟩ := mem_sUnion.1 (hcov hzU)
    have hAD : (⟨A, h𝒰 A hA𝒰⟩ : Opens X) ∈ 𝒟 :=
      ⟨{A}, singleton_subset_iff.2 hA𝒰, finite_singleton A, (sUnion_singleton A).symm⟩
    exact (le_sSup hAD) hzA
  have hsup𝒪 : sSup 𝒟 ∈ 𝒪 := h𝒪scott.1 ⟨U, hU⟩ hU𝒪 (sSup 𝒟) hUle
  obtain ⟨W, ⟨ℱ, hℱsub, hℱfin, hWℱ⟩, hW𝒪⟩ := h𝒪scott.2 𝒟 h𝒟ne h𝒟dir hsup𝒪
  refine ⟨ℱ, hℱsub, hℱfin, fun y hyV ↦ ?_⟩
  rw [← hWℱ]
  exact hprod (show (W, y) ∈ 𝒪 ×ˢ V from ⟨hW𝒪, hyV⟩)

/-- **Day–Kelly / Isbell exponentiability theorem**: a topological space is core-compact iff the
Sierpiński space is exponentiable by it. -/
theorem coreCompactSpace_iff_exponentiable_sierpinski :
    CoreCompactSpace X ↔ IsExponentiableSierpinski X :=
  ⟨fun _ ↦ ⟨scottOpensTopology X, continuous_eval_scottOpens_of_coreCompact,
      fun _ _ f hf ↦ continuous_curryOpens_scottOpens f hf⟩,
   coreCompactSpace_of_exponentiable_sierpinski⟩

end DayKellyIsbell

/-! ### 6. Patch topology, stably compact spaces, and spectral duality (Nachbin / Hochster) -/

section PatchStablyCompactSpectral

variable {X : Type u} [TopologicalSpace X]

/-- A topological space is *stably compact* if it is compact, locally compact, coherent, and
sober. -/
class StablyCompactSpace (X : Type u) [TopologicalSpace X] : Prop extends
  CompactSpace X, LocallyCompactSpace X, CoherentSpace X, SoberSpace X

/-- The cocompact topology on `X`, generated by the complements of compact saturated subsets. -/
@[instance_reducible]
def cocompactTopology (X : Type u) [TopologicalSpace X] : TopologicalSpace X :=
  TopologicalSpace.generateFrom {S : Set X | ∃ K : Set X, IsCompact K ∧ IsSaturated K ∧ S = Kᶜ}

/-- The patch topology on `X`: the join of the original topology and the cocompact topology
(represented as infimum in Mathlib's `TopologicalSpace` lattice, where finer topologies are
smaller). -/
@[instance_reducible]
def patchTopology (X : Type u) [TopologicalSpace X] : TopologicalSpace X :=
  ‹TopologicalSpace X› ⊓ cocompactTopology X

/-- **Nachbin's patch theorem**: the patch topology of a stably compact space is compact and
Hausdorff. -/
theorem patchTopology_compact_t2 [StablyCompactSpace X] :
    @CompactSpace X (patchTopology X) ∧ @T2Space X (patchTopology X) := by
  have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  have hpatch_le_orig : patchTopology X ≤ ‹TopologicalSpace X› := inf_le_left
  have hpatch_le_coc : patchTopology X ≤ cocompactTopology X := inf_le_right
  refine ⟨?_, ?_⟩
  · refine @CompactSpace.mk X (patchTopology X) ?_
    rw [@isCompact_iff_ultrafilter_le_nhds X (patchTopology X)]
    intro 𝒰 _
    let 𝒦 : Set (Set X) := {K : Set X | IsCompact K ∧ IsSaturated K ∧ K ∈ (𝒰 : Filter X)}
    have h𝒦ne : 𝒦.Nonempty :=
      ⟨univ, isCompact_univ, IsOpen.isSaturated isOpen_univ, Filter.univ_mem⟩
    have h𝒦dir : DirectedOn (· ⊇ ·) 𝒦 := by
      intro K₁ hK₁ K₂ hK₂
      exact ⟨K₁ ∩ K₂,
        ⟨CoherentSpace.isCompact_inter K₁ K₂ hK₁.1 hK₁.2.1 hK₂.1 hK₂.2.1,
          hK₁.2.1.inter hK₂.2.1, Filter.inter_mem hK₁.2.2 hK₂.2.2⟩,
        inter_subset_left, inter_subset_right⟩
    let F : Set X := ⋂₀ {C : Set X | IsClosed C ∧ C ∈ (𝒰 : Filter X)}
    have hFcl : IsClosed F := isClosed_sInter fun _ hC ↦ hC.1
    have hnot : ¬ (⋂₀ 𝒦 ⊆ Fᶜ) := by
      intro hsub
      obtain ⟨K, hK, hKF⟩ :=
        WellFilteredSpace.exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir
          (fun K hK ↦ ⟨hK.1, hK.2.1⟩) Fᶜ hFcl.isOpen_compl hsub
      let 𝒰bad : Set (Set X) := {U : Set X | IsOpen U ∧ U ∉ (𝒰 : Filter X)}
      have hcov : K ⊆ ⋃ U ∈ 𝒰bad, U := by
        intro y hyK
        have hyF : y ∉ F := hKF hyK
        rw [mem_sInter] at hyF
        push Not at hyF
        obtain ⟨C, ⟨hCcl, hC𝒰⟩, hyC⟩ := hyF
        refine mem_iUnion₂.2 ⟨Cᶜ, ⟨hCcl.isOpen_compl, fun hmem ↦ ?_⟩, hyC⟩
        have hempty : (∅ : Set X) ∈ (𝒰 : Filter X) := by
          have := Filter.inter_mem hC𝒰 hmem
          simp only [inf_compl_self, bot_eq_empty, empty_notMem] at this
        exact Filter.empty_notMem (𝒰 : Filter X) hempty
      obtain ⟨ℱ, hℱsub, hℱfin, hKcov⟩ :=
        hK.1.elim_finite_subcover_image (fun U (hU : U ∈ 𝒰bad) ↦ hU.1) hcov
      have hunion_mem : (⋃ U ∈ ℱ, U) ∈ (𝒰 : Filter X) := Filter.mem_of_superset hK.2.2 hKcov
      have hex_mem : ∀ s : Finset (Set X), (⋃ U ∈ s, U) ∈ (𝒰 : Filter X) →
          ∃ U ∈ s, U ∈ (𝒰 : Filter X) := by
        intro s
        induction s using Finset.induction_on with
        | empty =>
          intro h
          simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty] at h
          exact (Filter.empty_notMem (𝒰 : Filter X) h).elim
        | @insert A s _ ih =>
          intro h
          have h' : A ∪ ⋃ U ∈ s, U ∈ (𝒰 : Filter X) := by
            simpa only [Ultrafilter.mem_coe, Ultrafilter.union_mem_iff, Finset.mem_insert,
                iUnion_iUnion_eq_or_left] using h
          rcases Ultrafilter.union_mem_iff.1 h' with hA | hs
          · exact ⟨A, Finset.mem_insert_self A s, hA⟩
          · obtain ⟨U, hUs, hU⟩ := ih hs
            exact ⟨U, Finset.mem_insert_of_mem hUs, hU⟩
      have hunion_fin : (⋃ U ∈ hℱfin.toFinset, U) ∈ (𝒰 : Filter X) := by
        convert hunion_mem using 1
        ext z
        simp only [hℱfin.mem_toFinset, mem_iUnion, exists_prop]
      obtain ⟨U, hUfin, hU𝒰⟩ := hex_mem hℱfin.toFinset hunion_fin
      exact (hℱsub (hℱfin.mem_toFinset.1 hUfin)).2 hU𝒰
    obtain ⟨x, hxInter, hxF⟩ := not_subset.1 hnot
    rw [mem_compl_iff, not_not] at hxF
    refine ⟨x, trivial, ?_⟩
    rw [patchTopology, nhds_inf, le_inf_iff]
    refine ⟨?_, ?_⟩
    · rw [le_nhds_iff]
      intro U hxU hU
      by_contra hUnot
      have hUcompl : Uᶜ ∈ (𝒰 : Filter X) := 𝒰.compl_mem_iff_notMem.2 hUnot
      exact hxF Uᶜ ⟨hU.isClosed_compl, hUcompl⟩ hxU
    · rw [cocompactTopology, nhds_generateFrom, le_iInf_iff]
      intro S
      rw [le_iInf_iff]
      rintro ⟨hxS, K, hKcomp, hKsat, rfl⟩
      rw [le_principal_iff]
      by_contra hnotmem
      have hKmem : K ∈ (𝒰 : Filter X) := by
        have := 𝒰.compl_mem_iff_notMem.2 hnotmem
        simpa only [Ultrafilter.mem_coe, compl_compl] using this
      exact hxS (hxInter K ⟨hKcomp, hKsat, hKmem⟩)
  · refine @T2Space.mk X (patchTopology X) fun x y hxy ↦ ?_
    have hnot : ¬ (SpecLE x y ∧ SpecLE y x) := fun ⟨h1, h2⟩ ↦ hxy (SpecLE.antisymm h1 h2)
    have hsep : ∀ a b : X, ¬ SpecLE a b →
        ∃ U V : Set X, (patchTopology X).IsOpen U ∧ (patchTopology X).IsOpen V ∧
          a ∈ U ∧ b ∈ V ∧ Disjoint U V := by
      intro a b hab
      rw [specLE_iff_forall_isOpen] at hab
      push Not at hab
      obtain ⟨W, hWopen, haW, hbW⟩ := hab
      obtain ⟨K, hKnhds, hKW, hKcomp⟩ :=
        LocallyCompactSpace.local_compact_nhds a W (hWopen.mem_nhds haW)
      let K' : Set X := saturation K
      have hK'comp : IsCompact K' := IsCompact.saturation hKcomp
      have hK'sat : IsSaturated K' := isSaturated_saturation K
      have hK'W : K' ⊆ W := by
        intro z hz
        obtain ⟨w, hwK, hwz⟩ := mem_saturation_iff.1 hz
        exact specLE_iff_forall_isOpen.1 hwz W hWopen (hKW hwK)
      refine ⟨interior K', K'ᶜ,
        hpatch_le_orig _ isOpen_interior,
        hpatch_le_coc _ (TopologicalSpace.isOpen_generateFrom_of_mem ⟨K', hK'comp, hK'sat, rfl⟩),
        interior_mono (subset_saturation K) (mem_interior_iff_mem_nhds.2 hKnhds),
        fun hbK' ↦ hbW (hK'W hbK'),
        Set.disjoint_left.2 fun z hz1 hz2 ↦ hz2 (interior_subset hz1)⟩
    by_cases h1 : SpecLE x y
    · have h2 : ¬ SpecLE y x := fun hyx ↦ hnot ⟨h1, hyx⟩
      obtain ⟨U, V, hU, hV, hyU, hxV, hdisj⟩ := hsep y x h2
      exact ⟨V, U, hV, hU, hxV, hyU, hdisj.symm⟩
    · exact hsep x y h1

/-- The patch topology of a prespectral space (in particular a stably compact prespectral space)
is zero-dimensional. -/
theorem patchTopology_zeroDimensional [PrespectralSpace X] :
    @ZeroDimensionalSpace X (patchTopology X) := by
  have hpatch_le_orig : patchTopology X ≤ ‹TopologicalSpace X› := inf_le_left
  have hpatch_le_coc : patchTopology X ≤ cocompactTopology X := inf_le_right
  have hcomp_open_clopen : ∀ C : Set X, IsOpen C → IsCompact C →
      @IsClopen X (patchTopology X) C := fun C hCopen hCcomp ↦
    ⟨(@isOpen_compl_iff X C (patchTopology X)).1
        (hpatch_le_coc _ (TopologicalSpace.isOpen_generateFrom_of_mem
          ⟨C, hCcomp, IsOpen.isSaturated hCopen, rfl⟩)),
     hpatch_le_orig _ hCopen⟩
  let 𝒞 : Set (Set X) := {S : Set X | @IsClopen X (patchTopology X) S}
  have hbasis : @IsTopologicalBasis X (patchTopology X) 𝒞 := by
    refine @IsTopologicalBasis.mk X (patchTopology X) 𝒞 ?_ ?_ ?_
    · rintro S₁ hS₁ S₂ hS₂ x ⟨hx1, hx2⟩
      exact ⟨S₁ ∩ S₂, @IsClopen.inter X (patchTopology X) S₁ S₂ hS₁ hS₂, ⟨hx1, hx2⟩, subset_rfl⟩
    · exact eq_univ_of_forall fun _ ↦ ⟨univ, @isClopen_univ X (patchTopology X), trivial⟩
    · refine le_antisymm ?_ ?_
      · exact @le_generateFrom X (patchTopology X) 𝒞 fun _ hS ↦ hS.2
      · refine le_inf ?_ ?_
        · intro U hU
          let ℬU : Set (Set X) := {C : Set X | IsOpen C ∧ IsCompact C ∧ C ⊆ U}
          have hEq : U = ⋃ C ∈ ℬU, C := by
            refine subset_antisymm (fun x hxU ↦ ?_) (iUnion₂_subset fun _ hC ↦ hC.2.2)
            obtain ⟨C, ⟨hCopen, hCcomp⟩, hxC, hCU⟩ :=
              PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hxU hU
            exact mem_iUnion₂.2 ⟨C, ⟨hCopen, hCcomp, hCU⟩, hxC⟩
          rw [hEq]
          exact @isOpen_biUnion X _ (TopologicalSpace.generateFrom 𝒞) _ _ fun C hC ↦
            TopologicalSpace.isOpen_generateFrom_of_mem (hcomp_open_clopen C hC.1 hC.2.1)
        · refine le_generateFrom ?_
          rintro _ ⟨K, hKcomp, hKsat, rfl⟩
          have hEq : Kᶜ = ⋃ C ∈ {C : Set X | IsOpen C ∧ IsCompact C ∧ K ⊆ C}, Cᶜ := by
            refine subset_antisymm (fun x hxK ↦ ?_)
              (iUnion₂_subset fun _ hC ↦ compl_subset_compl.2 hC.2.2)
            have hxnot : x ∉ saturation K := by rwa [hKsat]
            rw [saturation, mem_sInter] at hxnot
            push Not at hxnot
            obtain ⟨U, ⟨hUopen, hKU⟩, hxU⟩ := hxnot
            let ℬU : Set (Set X) := {C : Set X | IsOpen C ∧ IsCompact C ∧ C ⊆ U}
            have hcov : K ⊆ ⋃ C ∈ ℬU, C := fun y hyK ↦ by
              obtain ⟨C, ⟨hCopen, hCcomp⟩, hyC, hCU⟩ :=
                PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open (hKU hyK) hUopen
              exact mem_iUnion₂.2 ⟨C, ⟨hCopen, hCcomp, hCU⟩, hyC⟩
            obtain ⟨ℱ, hℱsub, hℱfin, hKcov⟩ :=
              hKcomp.elim_finite_subcover_image (fun C (hC : C ∈ ℬU) ↦ hC.1) hcov
            let C₀ : Set X := ⋃ C ∈ ℱ, C
            have hC₀open : IsOpen C₀ := isOpen_biUnion fun C hC ↦ (hℱsub hC).1
            have hC₀comp : IsCompact C₀ := hℱfin.isCompact_biUnion fun C hC ↦ (hℱsub hC).2.1
            have hC₀U : C₀ ⊆ U := iUnion₂_subset fun C hC ↦ (hℱsub hC).2.2
            exact mem_iUnion₂.2 ⟨C₀, ⟨hC₀open, hC₀comp, hKcov⟩, fun hxC₀ ↦ hxU (hC₀U hxC₀)⟩
          rw [hEq]
          exact @isOpen_biUnion X _ (TopologicalSpace.generateFrom 𝒞) _ _ fun C hC ↦
            TopologicalSpace.isOpen_generateFrom_of_mem
              (@IsClopen.compl X (patchTopology X) C (hcomp_open_clopen C hC.1 hC.2.1))
  exact (@zeroDimensionalSpace_iff_isTopologicalBasis_isClopen X (patchTopology X)).2 hbasis

/-- Every prespectral space (having a basis of compact open sets) is locally compact. -/
theorem locallyCompactSpace_of_prespectralSpace [PrespectralSpace X] : LocallyCompactSpace X where
  local_compact_nhds x n hn := by
    obtain ⟨U, hUn, hU, hxU⟩ := mem_nhds_iff.1 hn
    obtain ⟨K, ⟨hKopen, hKcomp⟩, hxK, hKU⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hxU hU
    exact ⟨K, hKopen.mem_nhds hxK, hKU.trans hUn, hKcomp⟩

/-- **Spectral space equivalence**: Mathlib's `SpectralSpace X` coincides with being compact,
prespectral, coherent, and sober. -/
theorem spectralSpace_iff_study :
    SpectralSpace X ↔ CompactSpace X ∧ PrespectralSpace X ∧ CoherentSpace X ∧ SoberSpace X := by
  constructor
  · intro hSpec
    have hSober : SoberSpace X := {}
    have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
    refine ⟨inferInstance, inferInstance, ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩, hSober⟩
    let 𝒦₁ : Set (Set X) := {C : Set X | IsOpen C ∧ IsCompact C ∧ K₁ ⊆ C}
    let 𝒦₂ : Set (Set X) := {C : Set X | IsOpen C ∧ IsCompact C ∧ K₂ ⊆ C}
    have hEq_sat : ∀ K : Set X, IsCompact K → IsSaturated K →
        ⋂₀ {C : Set X | IsOpen C ∧ IsCompact C ∧ K ⊆ C} = K := by
      intro K hKcomp hKsat
      refine subset_antisymm (fun x hx ↦ ?_) (fun x hx C hC ↦ hC.2.2 hx)
      rw [← hKsat]
      intro U ⟨hUopen, hKU⟩
      let ℬU : Set (Set X) := {C : Set X | IsOpen C ∧ IsCompact C ∧ C ⊆ U}
      have hcov : K ⊆ ⋃ C ∈ ℬU, C := fun y hyK ↦ by
        obtain ⟨C, ⟨hCopen, hCcomp⟩, hyC, hCU⟩ :=
          PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open (hKU hyK) hUopen
        exact mem_iUnion₂.2 ⟨C, ⟨hCopen, hCcomp, hCU⟩, hyC⟩
      obtain ⟨ℱ, hℱsub, hℱfin, hKcov⟩ :=
        hKcomp.elim_finite_subcover_image (fun C (hC : C ∈ ℬU) ↦ hC.1) hcov
      let C₀ : Set X := ⋃ C ∈ ℱ, C
      have hC₀open : IsOpen C₀ := isOpen_biUnion fun C hC ↦ (hℱsub hC).1
      have hC₀comp : IsCompact C₀ := hℱfin.isCompact_biUnion fun C hC ↦ (hℱsub hC).2.1
      have hC₀U : C₀ ⊆ U := iUnion₂_subset fun C hC ↦ (hℱsub hC).2.2
      exact hC₀U (hx C₀ ⟨hC₀open, hC₀comp, hKcov⟩)
    let 𝒦 : Set (Set X) := {C : Set X | ∃ C₁ ∈ 𝒦₁, ∃ C₂ ∈ 𝒦₂, C = C₁ ∩ C₂}
    have h𝒦ne : 𝒦.Nonempty :=
      ⟨univ ∩ univ, univ, ⟨isOpen_univ, isCompact_univ, subset_univ _⟩,
        univ, ⟨isOpen_univ, isCompact_univ, subset_univ _⟩, rfl⟩
    have h𝒦dir : DirectedOn (· ⊇ ·) 𝒦 := by
      rintro _ ⟨C₁, hC₁, C₂, hC₂, rfl⟩ _ ⟨D₁, hD₁, D₂, hD₂, rfl⟩
      refine ⟨(C₁ ∩ D₁) ∩ (C₂ ∩ D₂),
        ⟨C₁ ∩ D₁, ⟨hC₁.1.inter hD₁.1,
            QuasiSeparatedSpace.inter_isCompact C₁ D₁ hC₁.1 hC₁.2.1 hD₁.1 hD₁.2.1,
            subset_inter hC₁.2.2 hD₁.2.2⟩,
          C₂ ∩ D₂, ⟨hC₂.1.inter hD₂.1,
            QuasiSeparatedSpace.inter_isCompact C₂ D₂ hC₂.1 hC₂.2.1 hD₂.1 hD₂.2.1,
            subset_inter hC₂.2.2 hD₂.2.2⟩, rfl⟩,
        inter_subset_inter inter_subset_left inter_subset_left,
        inter_subset_inter inter_subset_right inter_subset_right⟩
    have h𝒦prop : ∀ C ∈ 𝒦, IsCompact C ∧ IsSaturated C := by
      rintro _ ⟨C₁, hC₁, C₂, hC₂, rfl⟩
      exact ⟨QuasiSeparatedSpace.inter_isCompact C₁ C₂ hC₁.1 hC₁.2.1 hC₂.1 hC₂.2.1,
        IsOpen.isSaturated (hC₁.1.inter hC₂.1)⟩
    have hInterEq : ⋂₀ 𝒦 = K₁ ∩ K₂ := by
      rw [← hEq_sat K₁ hK₁ hS₁, ← hEq_sat K₂ hK₂ hS₂]
      ext x
      constructor
      · intro hx
        refine ⟨fun C₁ hC₁ ↦ ?_, fun C₂ hC₂ ↦ ?_⟩
        · exact (hx (C₁ ∩ univ)
            ⟨C₁, hC₁, univ, ⟨isOpen_univ, isCompact_univ, subset_univ _⟩, rfl⟩).1
        · exact (hx (univ ∩ C₂)
            ⟨univ, ⟨isOpen_univ, isCompact_univ, subset_univ _⟩, C₂, hC₂, rfl⟩).2
      · rintro ⟨hx1, hx2⟩ _ ⟨C₁, hC₁, C₂, hC₂, rfl⟩
        exact ⟨hx1 C₁ hC₁, hx2 C₂ hC₂⟩
    rw [← hInterEq]
    exact (isCompact_and_isSaturated_sInter_of_wellFiltered h𝒦ne h𝒦dir h𝒦prop).1
  · rintro ⟨_, _, hCoh, hSober⟩
    have : T0Space X := hSober.toT0Space
    have : QuasiSober X := hSober.toQuasiSober
    exact
      { inter_isCompact := fun U V hU hUc hV hVc ↦
          hCoh.isCompact_inter U V hUc (IsOpen.isSaturated hU) hVc (IsOpen.isSaturated hV) }

/-- **Stably compact $T_1$ collapse**: a space is stably compact and $T_1$ iff it is compact
Hausdorff. -/
theorem stablyCompact_t1_iff_compact_t2 :
    (StablyCompactSpace X ∧ T1Space X) ↔ (CompactSpace X ∧ T2Space X) := by
  constructor
  · rintro ⟨_, _⟩
    have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
    exact ⟨inferInstance, t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact⟩
  · rintro ⟨_, _⟩
    have : KCSpace X := ⟨fun _ hK ↦ hK.isClosed⟩
    have : CoherentSpace X := coherentSpace_of_kcSpace
    have : SoberSpace X := soberSpace_of_t2Space
    exact ⟨{}, inferInstance⟩

/-- **Stone duality collapse**: a space is spectral and $T_1$ iff it is a Stone space
(compact, Hausdorff, and zero-dimensional). -/
theorem spectral_t1_iff_stone :
    (SpectralSpace X ∧ T1Space X) ↔ (CompactSpace X ∧ T2Space X ∧ ZeroDimensionalSpace X) := by
  constructor
  · rintro ⟨hSpec, hT1⟩
    obtain ⟨hComp, _, _, _⟩ := spectralSpace_iff_study.1 hSpec
    have : LocallyCompactSpace X := locallyCompactSpace_of_prespectralSpace
    have hSC : StablyCompactSpace X := {}
    obtain ⟨_, hT2⟩ := stablyCompact_t1_iff_compact_t2.1 ⟨hSC, hT1⟩
    have : KCSpace X := ⟨fun _ hK ↦ hK.isClosed⟩
    exact ⟨hComp, hT2, zeroDimensionalSpace_of_kcSpace_of_prespectral⟩
  · rintro ⟨hComp, hT2, _⟩
    obtain ⟨hSC, hT1⟩ := stablyCompact_t1_iff_compact_t2.2 ⟨hComp, hT2⟩
    have : LocallyCompactSpace X := hSC.toLocallyCompactSpace
    have : PrespectralSpace X := prespectralSpace_of_zeroDimensional_of_locallyCompact
    exact ⟨spectralSpace_iff_study.2
      ⟨hComp, inferInstance, hSC.toCoherentSpace, hSC.toSoberSpace⟩, hT1⟩

end PatchStablyCompactSpectral

/-! ### 7. Kleene fixed-point theorem on $d$-spaces -/

section KleeneFixedPoint

variable {X : Type u} [TopologicalSpace X]

/-- **Kleene fixed-point theorem on $d$-spaces**: if `X` is a $d$-space with a bottom element
`bot` and `f : X → X` is continuous, then the ascending chain `n ↦ f^[n] bot` has a least upper
bound `s` which is a fixed point of `f` and is the least pre-fixed point (hence least fixed point)
of `f`. -/
theorem kleene_leastFixedPoint [DSpace X] {bot : X} (hbot : ∀ x : X, SpecLE bot x)
    {f : X → X} (hf : Continuous f) :
    ∃ s : X,
      IsSpecLUB (Set.range fun n ↦ f^[n] bot) s ∧
      f s = s ∧
      (∀ y : X, SpecLE (f y) y → SpecLE s y) ∧
      (∀ y : X, f y = y → SpecLE s y) := by
  have : T0Space X := DSpace.t0
  have hstep : ∀ n : ℕ, SpecLE (f^[n] bot) (f^[n + 1] bot) := by
    intro n
    induction n with
    | zero => exact hbot (f bot)
    | succ k ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
      exact ih.map hf
  have hmono : ∀ {m n : ℕ}, m ≤ n → SpecLE (f^[m] bot) (f^[n] bot) := by
    intro m n hmn
    induction hmn with
    | refl => exact specLE_refl _
    | step _ ih => exact ih.trans (hstep _)
  let D : Set X := range fun n ↦ f^[n] bot
  have hDne : D.Nonempty := ⟨bot, 0, rfl⟩
  have hDdir : DirectedOn SpecLE D := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨f^[max m n] bot, ⟨max m n, rfl⟩,
      hmono (le_max_left m n), hmono (le_max_right m n)⟩
  obtain ⟨s, hs, hscl⟩ := DSpace.exists_lub_and_mem_closure D hDne hDdir
  have hle_fs : SpecLE s (f s) := by
    refine hs.2 (f s) ?_
    rintro _ ⟨n, rfl⟩
    have h1 : SpecLE (f^[n] bot) (f (f^[n] bot)) := by
      simpa only [Function.iterate_succ_apply'] using hstep n
    have h2 : SpecLE (f (f^[n] bot)) (f s) := (hs.1 _ ⟨n, rfl⟩).map hf
    exact h1.trans h2
  have hfs_le : SpecLE (f s) s := by
    have hfs_cl : f s ∈ closure (f '' D) :=
      image_closure_subset_closure_image hf ⟨s, hscl, rfl⟩
    have hsub : f '' D ⊆ closure ({s} : Set X) := by
      rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
      have hmem : f (f^[n] bot) ∈ D := ⟨n + 1, Function.iterate_succ_apply' f n bot⟩
      exact hs.1 _ hmem
    exact closure_minimal hsub isClosed_closure hfs_cl
  have hfix : f s = s := SpecLE.antisymm hfs_le hle_fs
  have hleast_pre : ∀ y : X, SpecLE (f y) y → SpecLE s y := by
    intro y hy
    refine hs.2 y ?_
    rintro _ ⟨n, rfl⟩
    induction n with
    | zero => exact hbot y
    | succ k ih =>
      dsimp only
      rw [Function.iterate_succ_apply']
      exact (ih.map hf).trans hy
  exact ⟨s, hs, hfix, hleast_pre, fun y hy ↦ hleast_pre y (by rw [hy]; exact specLE_refl y)⟩

end KleeneFixedPoint

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.ScottProductCore
section _Consolidated_005

/-!
# Scott products with a core-compact factor

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A directed open cover of an open set has one member covering any set way below it. -/
theorem WayBelowOpen.directed_cover {V U : Set X} (h : WayBelowOpen V U)
    {S : Set (Set X)} (hn : S.Nonempty) (hd : DirectedOn (· ⊆ ·) S)
    (ho : ∀ W ∈ S, IsOpen W) (hc : U ⊆ ⋃₀ S) : ∃ W ∈ S, V ⊆ W := by
  obtain ⟨F, hf, hfin, hcov⟩ := h.2 S ho hc
  have step (T : Set (Set X)) (ht : T.Finite) (hs : T ⊆ S) : ∃ W ∈ S, ⋃₀ T ⊆ W := by
    induction T, ht using Set.Finite.induction_on with
    | empty =>
      obtain ⟨W, hw⟩ := hn
      exact ⟨W, hw, by simp⟩
    | @insert a T _ _ ih =>
      obtain ⟨W, hw, he⟩ := ih ((subset_insert _ _).trans hs)
      obtain ⟨Z, hz, ha, hwz⟩ := hd a (hs (mem_insert _ _)) W hw
      exact ⟨Z, hz, by rw [sUnion_insert]; exact union_subset ha (he.trans hwz)⟩
  obtain ⟨W, hw, he⟩ := step F hfin hf
  exact ⟨W, hw, hcov.trans he⟩

/-- For a separately Scott-open relation, the sections in a core-compact Scott space
which dominate a fixed open set in the way-below relation form a Scott-open family. -/
theorem isScottOpenSpec_wayBelow [CoreCompactSpace X] [ScottTopologySpace X]
    {R : X → Y → Prop} (hx : ∀ y, IsScottOpenSpec {x | R x y})
    (hy : ∀ x, IsScottOpenSpec {y | R x y}) (V : Set X) :
    IsScottOpenSpec {y | WayBelowOpen V {x | R x y}} := by
  let A (y : Y) := {x | R x y}
  have ho (y) : IsOpen (A y) := (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr (hx y)
  have hm {y z} (h : SpecLE y z) : A y ⊆ A z :=
    fun x hxy ↦ isSaturated_iff_forall_specLE.mp (hy x).1 _ hxy _ h
  refine ⟨isSaturated_iff_forall_specLE.mpr fun y (h : WayBelowOpen V (A y)) z h' ↦
    h.mono Subset.rfl (hm h'), ?_⟩
  intro D hn hd s hs hv
  obtain ⟨W, -, hvw, hws⟩ := CoreCompactSpace.interpolate (ho s) hv
  have hc : A s ⊆ ⋃₀ (A '' D) := by
    intro x hxs
    obtain ⟨d, hD, hdx⟩ := (hy x).2 D hn hd s hs hxs
    exact mem_sUnion.mpr ⟨A d, ⟨d, hD, rfl⟩, hdx⟩
  have hdir : DirectedOn (· ⊆ ·) (A '' D) := by
    rintro _ ⟨x, hx', rfl⟩ _ ⟨y, hy', rfl⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx' y hy'
    exact ⟨A z, ⟨z, hz, rfl⟩, hm hxz, hm hyz⟩
  obtain ⟨_, ⟨d, hd', rfl⟩, hw⟩ :=
    hws.directed_cover (hn.image A) hdir (by rintro _ ⟨y, -, rfl⟩; exact ho y) hc
  exact ⟨d, hd', hvw.mono Subset.rfl hw⟩

private theorem prod_le {x y : X × Y} :
    SpecLE x y ↔ SpecLE x.1 y.1 ∧ SpecLE x.2 y.2 := by
  cases x
  cases y
  simp only [specLE_iff_specializes, specializes_prod]

/-- Continuous images preserve directedness in the specialisation preorder. -/
theorem directed_image_spec {f : X → Y} (hf : Continuous f) {D : Set X}
    (hd : DirectedOn SpecLE D) : DirectedOn SpecLE (f '' D) := by
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
  exact ⟨_, ⟨z, hz, rfl⟩, hxz.map hf, hyz.map hf⟩

private theorem proj_hits [ScottTopologySpace X] {D : Set Y} (hn : D.Nonempty)
    (hd : DirectedOn SpecLE D) (f : Y → X) (hf : Continuous f)
    {s : X} (hs : IsSpecLUB (f '' D) s) {U : Set X} (ho : IsOpen U) (hu : s ∈ U) :
    ∃ d ∈ D, f d ∈ U := by
  have h := directed_image_spec hf hd
  obtain ⟨_, ⟨d, hd', rfl⟩, hu'⟩ := ((ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mp ho).2
    _ (hn.image f) h _ hs hu
  exact ⟨d, hd', hu'⟩

/-- Scott-open sets pull back along continuous maps preserving nonempty suprema. -/
theorem IsScottOpenSpec.preimage_of_lub {U : Set Y} (h : IsScottOpenSpec U) (f : X → Y)
    (hf : Continuous f)
    (hs : ∀ D : Set X, D.Nonempty → ∀ s, IsSpecLUB D s → IsSpecLUB (f '' D) (f s)) :
    IsScottOpenSpec (f ⁻¹' U) := by
  refine ⟨isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦
    isSaturated_iff_forall_specLE.mp h.1 _ hx _ (hxy.map hf), ?_⟩
  intro D hn hd s hsup hu
  have hdir := directed_image_spec hf hd
  obtain ⟨_, ⟨d, hd', rfl⟩, hdU⟩ := h.2 _ (hn.image f) hdir _ (hs D hn s hsup) hu
  exact ⟨d, hd', hdU⟩

/-- Products of two Scott spaces are Scott if the first factor is core-compact. -/
theorem scott_prod_of_coreCompact_left [ScottTopologySpace X] [ScottTopologySpace Y]
    [CoreCompactSpace X] : ScottTopologySpace (X × Y) where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, ?_⟩
      intro D hn hd s hs hu
      obtain ⟨A, B, ha, hb, hsa, hsb, he⟩ := isOpen_prod_iff.mp ho _ _ hu
      have hl : IsSpecLUB (Prod.fst '' D) s.1 := by
        refine ⟨?_, fun a h ↦ (prod_le.mp (hs.2 (a, s.2) fun d hd' ↦ prod_le.mpr
          ⟨h _ ⟨d, hd', rfl⟩, (prod_le.mp (hs.1 d hd')).2⟩)).1⟩
        rintro _ ⟨x, hx, rfl⟩
        exact (prod_le.mp (hs.1 x hx)).1
      have hr : IsSpecLUB (Prod.snd '' D) s.2 := by
        refine ⟨?_, fun b h ↦ (prod_le.mp (hs.2 (s.1, b) fun d hd' ↦ prod_le.mpr
          ⟨(prod_le.mp (hs.1 d hd')).1, h _ ⟨d, hd', rfl⟩⟩)).2⟩
        rintro _ ⟨x, hx, rfl⟩
        exact (prod_le.mp (hs.1 x hx)).2
      obtain ⟨x, hx, hx'⟩ := proj_hits hn hd Prod.fst continuous_fst hl ha hsa
      obtain ⟨y, hy, hy'⟩ := proj_hits hn hd Prod.snd continuous_snd hr hb hsb
      obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
      exact ⟨z, hz, he ⟨specLE_iff_forall_isOpen.mp (prod_le.mp hxz).1 A ha hx',
        specLE_iff_forall_isOpen.mp (prod_le.mp hyz).2 B hb hy'⟩⟩
    intro h
    have ha (y : Y) : IsScottOpenSpec {x | (x, y) ∈ U} := by
      apply h.preimage_of_lub (fun x ↦ (x, y)) (continuous_id.prodMk continuous_const)
      rintro D ⟨a, ha⟩ s hs
      refine ⟨?_, fun z hz ↦ prod_le.mpr ⟨hs.2 _ fun x hx ↦
        (prod_le.mp (hz _ ⟨x, hx, rfl⟩)).1, (prod_le.mp (hz _ ⟨a, ha, rfl⟩)).2⟩⟩
      rintro _ ⟨x, hx, rfl⟩
      exact prod_le.mpr ⟨hs.1 x hx, specLE_refl _⟩
    have hb (x : X) : IsScottOpenSpec {y | (x, y) ∈ U} := by
      apply h.preimage_of_lub (fun y ↦ (x, y)) (continuous_const.prodMk continuous_id)
      rintro D ⟨a, ha'⟩ s hs
      refine ⟨?_, fun z hz ↦ prod_le.mpr ⟨(prod_le.mp (hz _ ⟨a, ha', rfl⟩)).1,
        hs.2 _ fun y hy ↦ (prod_le.mp (hz _ ⟨y, hy, rfl⟩)).2⟩⟩
      rintro _ ⟨y, hy, rfl⟩
      exact prod_le.mpr ⟨specLE_refl _, hs.1 y hy⟩
    apply isOpen_prod_iff.mpr
    intro x y hxy
    obtain ⟨V, hv, hx, hv'⟩ := CoreCompactSpace.exists_wayBelowOpen _
      ((ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr (ha y)) x hxy
    have hw := (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
      (isScottOpenSpec_wayBelow (R := fun a b ↦ (a, b) ∈ U) ha hb V)
    exact ⟨V, _, hv, hw, hx, hv', fun p hp ↦ hp.2.1 hp.1⟩

/-- Products of two Scott spaces are Scott if the second factor is core-compact. -/
theorem scott_prod_of_coreCompact_right [ScottTopologySpace X] [ScottTopologySpace Y]
    [CoreCompactSpace Y] : ScottTopologySpace (X × Y) :=
  (Homeomorph.scottTopologySpace_iff (_root_.Homeomorph.prodComm X Y)).mpr
    scott_prod_of_coreCompact_left

end TopologyByExample

end
end _Consolidated_005
