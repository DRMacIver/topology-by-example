/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.NatEmbedding
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UltrafilterCardinalities

/-!
# A countably compact irreducible space with finite compact sets

Let `D` be a set of cardinality `𝔠`. Choose a cluster point of every sequence in `βD`, and close
the principal ultrafilters under this choice: the result `S` is a countably compact subspace of
`βD` of cardinality `𝔠`. An infinite compact subset of `βD` has at least `2 ^ 𝔠` points, so
every compact subset of `S` is finite. Each point of `S` contains a countable subset of `D`.

Now coarsen the topology of `S`: the closed sets are `S` and the old closed sets all of whose
points contain one fixed countable subset of `D`. The new space is `T₁` and countably compact.
Every countable set lies in such a closed slice, on which the two topologies agree, so compact
sets are still finite; hence compact subsets of the square are finite and closed. Any two
nonempty open sets meet, because two slices do not cover the principal ultrafilters, so the
whole space is irreducible without a generic point and the space is not sober.

The cardinality argument for compact subsets of `βD` follows the one for `βℕ` in
`TopologyByExample.BetaNatClusterClosure`.

This settles TBE-OP-10479 positively.

The declarations are in the namespace `TopologyByExample.CountableSupportCoarse`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function Cardinal

namespace TopologyByExample.CountableSupportCoarse

/-- An infinite compact subset of `βD` has at least as many points as `βℕ`. -/
theorem mk_ultrafilter_le_of_isCompact {D : Type} {K : Set (Ultrafilter D)} (hK : IsCompact K)
    (hinf : K.Infinite) : #(Ultrafilter ℕ) ≤ #K := by
  classical
  have : Infinite K := hinf.to_subtype
  obtain ⟨U, hUinf, hUo, hUd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint K
  choose W hWo hWU using fun n ↦ isOpen_induced_iff.1 (hUo n)
  choose x hx using fun n ↦ (hUinf n).nonempty
  have hxW : ∀ m n, m ≠ n → (x n : Ultrafilter D) ∉ W m := by
    intro m n hmn hm
    have h1 : x n ∈ U m := by rw [← hWU m]; exact hm
    exact (hUd hmn).ne_of_mem h1 (hx n) rfl
  choose s hs hsW using fun n ↦ ultrafilterBasis_is_basis.exists_subset_of_mem_open
    (show (x n : Ultrafilter D) ∈ W n by
      have := hx n; rw [← hWU n] at this; exact this) (hWo n)
  have hsn : ∀ n, ∃ a : Set D, s n = {u | a ∈ u} := fun n ↦ by
    obtain ⟨a, ha⟩ := hs n; exact ⟨a, ha.symm⟩
  choose a ha using hsn
  have hax : ∀ n, a n ∈ (x n : Ultrafilter D) := fun n ↦ by
    have := (hsW n).1; rw [ha n] at this; exact this
  have hnax : ∀ m n, m ≠ n → a m ∉ (x n : Ultrafilter D) := fun m n hmn h ↦
    hxW m n hmn ((hsW m).2 (by rw [ha m]; exact h))
  let t : ℕ → Set D := fun n ↦ a n \ ⋃ m ∈ Iio n, a m
  have htx : ∀ n, t n ∈ (x n : Ultrafilter D) := by
    intro n
    refine inter_mem (hax n) (Ultrafilter.compl_mem_iff_notMem.2 ?_)
    rw [Ultrafilter.finite_biUnion_mem_iff (finite_Iio n)]
    rintro ⟨m, hm, hmx⟩
    exact hnax m n (ne_of_lt hm) hmx
  have htd : ∀ m n, m ≠ n → Disjoint (t m) (t n) := by
    intro m n hmn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact disjoint_left.2 fun k hkm hkn ↦ hkn.2 (mem_biUnion h hkm.1)
    · exact disjoint_left.2 fun k hkm hkn ↦ hkm.2 (mem_biUnion h hkn.1)
  let T : Set ℕ → Set D := fun S ↦ ⋃ n ∈ S, t n
  have hT : ∀ S n, T S ∈ (x n : Ultrafilter D) ↔ n ∈ S := by
    intro S n
    refine ⟨fun h ↦ ?_, fun h ↦ mem_of_superset (htx n) (subset_biUnion_of_mem h)⟩
    by_contra hn
    have hdisj : Disjoint (T S) (t n) := by
      refine disjoint_iUnion₂_left.2 fun m hm ↦ htd m n ?_
      rintro rfl; exact hn hm
    exact (x n : Ultrafilter D).neBot.ne (empty_mem_iff_bot.1 (by
      simpa [hdisj.inter_eq] using inter_mem h (htx n)))
  have hlim : ∀ v : Ultrafilter ℕ, ∃ y ∈ K,
      ((v.map fun n ↦ (x n : Ultrafilter D) : Ultrafilter (Ultrafilter D)) :
        Filter (Ultrafilter D)) ≤ 𝓝 y := fun v ↦
    hK.ultrafilter_le_nhds _ (by
      rw [Ultrafilter.coe_map, le_principal_iff]
      exact mem_map.2 (univ_mem' fun n ↦ (x n).property))
  choose L hLK hL using hlim
  have hLmem : ∀ v S, S ∈ v → T S ∈ L v := by
    intro v S hS
    exact (ultrafilter_isClosed_basic (T S)).mem_of_tendsto (hL v)
      (mem_of_superset hS fun n hn ↦ (hT S n).2 hn)
  refine mk_le_of_injective (f := fun v ↦ (⟨L v, hLK v⟩ : K)) fun v w hvw ↦ ?_
  have hvw' : L v = L w := congrArg Subtype.val hvw
  by_contra hne
  obtain ⟨S, hSv, hSw⟩ : ∃ S, S ∈ v ∧ Sᶜ ∈ w := by
    by_contra hcon
    push Not at hcon
    exact hne (Ultrafilter.ext fun S ↦ ⟨fun h ↦ by
      by_contra h'; exact hcon S h (Ultrafilter.compl_mem_iff_notMem.2 h'), fun h ↦ by
      by_contra h'
      exact hcon Sᶜ (Ultrafilter.compl_mem_iff_notMem.2 h') (by simpa using h)⟩)
  have h1 := hLmem v S hSv
  have h2 := hLmem w Sᶜ hSw
  rw [hvw'] at h1
  have hdisj : Disjoint (T S) (T Sᶜ) := by
    refine disjoint_iUnion₂_left.2 fun m hm ↦ disjoint_iUnion₂_right.2 fun n hn ↦ htd m n ?_
    rintro rfl; exact hn hm
  exact (L w).neBot.ne (empty_mem_iff_bot.1 (by simpa [hdisj.inter_eq] using inter_mem h1 h2))

/-- The index set, of cardinality `𝔠`. -/
abbrev Base : Type := ℕ → Bool

/-- A chosen cluster point of every sequence in `βD`. -/
noncomputable def clu (s : ℕ → Ultrafilter Base) : Ultrafilter Base :=
  (isCompact_univ (f := map s atTop) (le_principal_iff.2 univ_mem)).choose

/-- The chosen point is a cluster point of the sequence. -/
theorem mapClusterPt_clu (s : ℕ → Ultrafilter Base) : MapClusterPt (clu s) atTop s :=
  (isCompact_univ (f := map s atTop) (le_principal_iff.2 univ_mem)).choose_spec.2

/-- Well-founded terms built from points of `D` by the countable operation `clu`. -/
inductive Term : Type
  /-- A principal ultrafilter. -/
  | base (d : Base) : Term
  /-- The chosen cluster point of a sequence of terms. -/
  | lim (s : ℕ → Term) : Term

/-- The value of a term in `βD`. -/
noncomputable def eval : Term → Ultrafilter Base
  | .base d => pure d
  | .lim s => clu fun n ↦ eval (s n)

/-- The labelled tree of a term. -/
def code : Term → List ℕ → Option (Option Base)
  | .base d, [] => some (some d)
  | .base _, _ :: _ => none
  | .lim _, [] => some none
  | .lim s, n :: l => code (s n) l

/-- A term is determined by its labelled tree. -/
theorem code_injective : Injective code := by
  intro t
  induction t with
  | base b =>
    intro t' h
    cases t' with
    | base b' => have := congrFun h []; simp_all [code]
    | lim s' => have := congrFun h []; simp [code] at this
  | lim s ih =>
    intro t' h
    cases t' with
    | base b' => have := congrFun h []; simp [code] at this
    | lim s' =>
      congr 1
      funext n
      exact ih n (funext fun l ↦ congrFun h (n :: l))

/-- There are at most `𝔠` terms. -/
theorem mk_term_le : #Term ≤ 𝔠 := by
  refine (mk_le_of_injective code_injective).trans_eq ?_
  rw [← power_def, mk_list_eq_aleph0, mk_option, mk_option]
  have h2 : #Base = 𝔠 := by simp
  rw [h2, add_one_of_aleph0_le aleph0_le_continuum, add_one_of_aleph0_le aleph0_le_continuum,
    continuum_power_aleph0]

/-- Every term contains a countable subset of `D`. -/
theorem exists_support (t : Term) : ∃ A : Set Base, A.Countable ∧ A ∈ eval t := by
  induction t with
  | base d => exact ⟨{d}, countable_singleton d, Ultrafilter.mem_pure.mpr rfl⟩
  | lim s ih =>
    choose A hA hAs using ih
    refine ⟨⋃ n, A n, countable_iUnion hA, ?_⟩
    have hcl : IsClosed {u : Ultrafilter Base | (⋃ n, A n) ∈ u} := ultrafilter_isClosed_basic _
    have hmem := (mapClusterPt_clu fun n ↦ eval (s n)).mem_closure_of_mem _
      (range_mem_map : range (fun n ↦ eval (s n)) ∈ map (fun n ↦ eval (s n)) atTop)
    refine hcl.closure_subset_iff.mpr ?_ hmem
    rintro _ ⟨n, rfl⟩
    exact mem_of_superset (hAs n) (subset_iUnion A n)

/-- The cluster closure of the principal ultrafilters. -/
abbrev Space : Type := range eval

/-- The cluster closure is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace Space := by
  refine isCountablyCompact_univ_iff.1 (isCountablyCompact_iff_seq_clusterPt.2 fun x _ ↦ ?_)
  choose τ hτ using fun n ↦ (x n).property
  refine ⟨⟨eval (.lim τ), mem_range_self _⟩, mem_univ _, ?_⟩
  refine Topology.IsInducing.subtypeVal.mapClusterPt_iff.1 ?_
  have : (Subtype.val ∘ x) = fun n ↦ eval (τ n) := funext fun n ↦ (hτ n).symm
  change MapClusterPt (clu fun n ↦ eval (τ n)) atTop (Subtype.val ∘ x)
  rw [this]
  exact mapClusterPt_clu _

/-- The cluster closure has at most `𝔠` points. -/
theorem mk_space_le : #Space ≤ 𝔠 := (mk_range_le).trans mk_term_le

/-- Every compact subset of the cluster closure is finite. -/
theorem finite_of_isCompact {s : Set Space} (hs : IsCompact s) : s.Finite := by
  by_contra hinf
  have hK : IsCompact (Subtype.val '' s : Set (Ultrafilter Base)) :=
    hs.image continuous_subtypeVal
  have hKinf : (Subtype.val '' s : Set (Ultrafilter Base)).Infinite :=
    Set.Infinite.image Subtype.val_injective.injOn hinf
  have h1 := mk_ultrafilter_le_of_isCompact hK hKinf
  have h2 : #(Subtype.val '' s : Set (Ultrafilter Base)) ≤ 𝔠 :=
    (mk_image_le.trans (mk_set_le s)).trans mk_space_le
  have h3 := h1.trans h2
  rw [UltrafilterCardinalities.stoneCech] at h3
  exact (cantor 𝔠).not_ge h3

/-- The principal ultrafilter at a point of `D`, as a point of the cluster closure. -/
noncomputable def pt (d : Base) : Space := ⟨eval (.base d), mem_range_self _⟩

/-- Every point of the cluster closure contains a countable subset of `D`. -/
theorem exists_support' (p : Space) : ∃ A : Set Base, A.Countable ∧ A ∈ p.val := by
  obtain ⟨t, ht⟩ := p.property
  rw [← ht]
  exact exists_support t

/-- A set is small when all its points contain one countable subset of `D`. -/
def Small (F : Set Space) : Prop :=
  ∃ A : Set Base, A.Countable ∧ ∀ p ∈ F, A ∈ p.val

/-- Subsets of small sets are small. -/
theorem Small.mono {F G : Set Space} (hG : Small G) (h : F ⊆ G) : Small F := by
  obtain ⟨A, hA, hAG⟩ := hG
  exact ⟨A, hA, fun p hp ↦ hAG p (h hp)⟩

/-- Unions of two small sets are small. -/
theorem Small.union {F G : Set Space} (hF : Small F) (hG : Small G) : Small (F ∪ G) := by
  obtain ⟨A, hA, hAF⟩ := hF
  obtain ⟨B, hB, hBG⟩ := hG
  refine ⟨A ∪ B, hA.union hB, fun p hp ↦ ?_⟩
  rcases hp with hp | hp
  · exact mem_of_superset (hAF p hp) subset_union_left
  · exact mem_of_superset (hBG p hp) subset_union_right

/-- The whole space is not small. -/
theorem not_small_univ : ¬ Small (Set.univ : Set Space) := by
  rintro ⟨A, hA, hAu⟩
  have : Uncountable Base :=
    aleph0_lt_mk_iff.mp (by rw [show #Base = 𝔠 by simp]; exact aleph0_lt_continuum)
  obtain ⟨d, hd⟩ : ∃ d, d ∉ A := by
    by_contra h
    push Not at h
    exact not_countable_univ (hA.mono fun d _ ↦ h d)
  exact hd (Ultrafilter.mem_pure.mp (hAu (pt d) (mem_univ _)))

/-- The closed sets of the coarse topology. -/
def CoarseClosed (F : Set Space) : Prop := F = Set.univ ∨ (IsClosed F ∧ Small F)

/-- The coarse topology: closed sets are the whole space and the small closed sets. -/
noncomputable abbrev coarse : TopologicalSpace Space :=
  TopologicalSpace.ofClosed {F | CoarseClosed F} (Or.inr ⟨isClosed_empty, ∅, countable_empty,
    fun _ h ↦ h.elim⟩)
    (fun A hA ↦ by
      by_cases h : ∀ F ∈ A, F = Set.univ
      · left
        exact sInter_eq_univ.mpr h
      · push Not at h
        obtain ⟨F, hFA, hF⟩ := h
        have hFs : Small F := ((hA hFA).resolve_left hF).right
        exact Or.inr ⟨isClosed_sInter fun G hG ↦ by
          rcases hA hG with h | h
          · rw [h]; exact isClosed_univ
          · exact h.left, hFs.mono (sInter_subset_of_mem hFA)⟩)
    (fun F hF G hG ↦ by
      rcases hF with rfl | hF
      · exact Or.inl (univ_union G)
      rcases hG with rfl | hG
      · exact Or.inl (union_univ _)
      exact Or.inr ⟨hF.left.union hG.left, hF.right.union hG.right⟩)

/-- Closed sets of the coarse topology. -/
theorem isClosed_coarse_iff {F : Set Space} : IsClosed[coarse] F ↔ CoarseClosed F := by
  rw [← @isOpen_compl_iff Space F coarse]
  change Fᶜᶜ ∈ {F | CoarseClosed F} ↔ _
  rw [compl_compl]
  rfl

/-- The coarse topology is coarser than the subspace topology. -/
theorem le_coarse : (inferInstance : TopologicalSpace Space) ≤ coarse := by
  rw [TopologicalSpace.le_def]
  intro U hU
  rw [← isClosed_compl_iff]
  rw [← @isClosed_compl_iff Space coarse U, isClosed_coarse_iff] at hU
  rcases hU with h | h
  · rw [h]; exact isClosed_univ
  · exact h.left

/-- The coarse topology is `T₁`. -/
theorem t1Space_coarse : @T1Space Space coarse := by
  refine @T1Space.mk Space coarse fun p ↦ isClosed_coarse_iff.mpr (Or.inr ⟨isClosed_singleton, ?_⟩)
  obtain ⟨A, hA, hAp⟩ := exists_support' p
  exact ⟨A, hA, fun q hq ↦ (mem_singleton_iff.mp hq) ▸ hAp⟩

/-- The coarse topology is countably compact. -/
theorem countablyCompactSpace_coarse : @CountablyCompactSpace Space coarse := by
  have := countablyCompactSpace
  have h := @IsCountablyCompact.image Space Space _ coarse _
    (CountablyCompactSpace.isCountablyCompact_univ (E := Space)) id (continuous_id_of_le le_coarse)
  rw [image_id] at h
  exact @CountablyCompactSpace.mk Space coarse h

/-- A countable set lies in a small closed set. -/
theorem exists_slice {E : Set Space} (hE : E.Countable) :
    ∃ F : Set Space, E ⊆ F ∧ IsClosed F ∧ Small F := by
  choose A hA hAp using exists_support'
  let B : Set Base := ⋃ p ∈ E, A p
  have hB : B.Countable := hE.biUnion fun p _ ↦ hA p
  refine ⟨{p | B ∈ p.val}, fun p hp ↦ mem_of_superset (hAp p) (subset_biUnion_of_mem hp),
    (ultrafilter_isClosed_basic B).preimage continuous_subtypeVal, B, hB, fun p hp ↦ hp⟩

/-- Every compact subset of the coarse topology is finite. -/
theorem finite_of_isCompact_coarse {K : Set Space} (hK : @IsCompact Space coarse K) : K.Finite := by
  by_contra hinf
  obtain ⟨E, hEK, hEinf, hEc⟩ : ∃ E ⊆ K, E.Infinite ∧ E.Countable := by
    let e := Set.Infinite.natEmbedding K hinf
    obtain ⟨f, hf⟩ : ∃ f : ℕ → K, Injective f := ⟨e, e.injective⟩
    refine ⟨range (Subtype.val ∘ f), range_subset_iff.mpr fun n ↦ (f n).property,
      infinite_range_of_injective (Subtype.val_injective.comp hf), countable_range _⟩
  obtain ⟨F, hEF, hFc, hFs⟩ := exists_slice hEc
  have hFc' : IsClosed[coarse] F := isClosed_coarse_iff.mpr (Or.inr ⟨hFc, hFs⟩)
  have hKF : @IsCompact Space coarse (K ∩ F) := @IsCompact.inter_right Space coarse _ _ hK hFc'
  have hKF' : IsCompact (K ∩ F) := by
    rw [@isCompact_iff_ultrafilter_le_nhds Space coarse] at hKF
    rw [isCompact_iff_ultrafilter_le_nhds]
    intro 𝓤 h𝓤
    obtain ⟨x, hx, hx𝓤⟩ := hKF 𝓤 h𝓤
    refine ⟨x, hx, fun U hU ↦ ?_⟩
    obtain ⟨V, hVU, hVo, hxV⟩ := _root_.mem_nhds_iff.mp hU
    have hcl : IsClosed[coarse] (F \ V) :=
      isClosed_coarse_iff.mpr (Or.inr ⟨hFc.sdiff hVo, hFs.mono sdiff_subset⟩)
    have hmem : (F \ V)ᶜ ∈ @nhds Space coarse x :=
      @IsOpen.mem_nhds Space coarse _ _ (@IsClosed.isOpen_compl Space coarse _ hcl)
        fun h ↦ h.right hxV
    have h1 : (F \ V)ᶜ ∈ 𝓤 := hx𝓤 hmem
    have h2 : F ∈ 𝓤 := mem_of_superset (le_principal_iff.mp h𝓤) inter_subset_right
    refine mem_of_superset (inter_mem h1 h2) fun y ⟨hy1, hy2⟩ ↦ hVU ?_
    by_contra hyV
    exact hy1 ⟨hy2, hyV⟩
  exact hEinf ((finite_of_isCompact hKF').subset fun y hy ↦ ⟨hEK hy, hEF hy⟩)

/-- The square of the coarse topology has closed compact sets. -/
theorem kcSquare_coarse : @KCSquare Space coarse := by
  let _ : TopologicalSpace Space := coarse
  have : T1Space Space := t1Space_coarse
  refine ⟨⟨fun C hC ↦ ?_⟩⟩
  have h1 := finite_of_isCompact_coarse (hC.image continuous_fst)
  have h2 := finite_of_isCompact_coarse (hC.image continuous_snd)
  exact ((h1.prod h2).subset fun z hz ↦ ⟨mem_image_of_mem _ hz, mem_image_of_mem _ hz⟩).isClosed

/-- The coarse topology is not sober. -/
theorem not_soberSpace_coarse : ¬ @SoberSpace Space coarse := by
  let _ : TopologicalSpace Space := coarse
  have : T1Space Space := t1Space_coarse
  intro h
  have hirr : IsIrreducible (Set.univ : Set Space) := by
    refine ⟨⟨pt (fun _ ↦ true), mem_univ _⟩, fun U V hU hV ⟨u, _, hu⟩ ⟨v, _, hv⟩ ↦ ?_⟩
    have hU' := isClosed_coarse_iff.mp hU.isClosed_compl
    have hV' := isClosed_coarse_iff.mp hV.isClosed_compl
    have hUs : Small Uᶜ := (hU'.resolve_left fun h ↦ (h ▸ mem_univ u : u ∈ Uᶜ) hu).right
    have hVs : Small Vᶜ := (hV'.resolve_left fun h ↦ (h ▸ mem_univ v : v ∈ Vᶜ) hv).right
    by_contra hne
    apply not_small_univ
    refine (hUs.union hVs).mono fun w _ ↦ ?_
    by_contra hw
    simp only [mem_union, mem_compl_iff, not_or, not_not] at hw
    exact hne ⟨w, mem_univ w, hw.left, hw.right⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_univ
  have hcl : closure ({x} : Set Space) = {x} := isClosed_singleton.closure_eq
  rw [isGenericPoint_def, hcl] at hx
  have h1 : pt (fun _ ↦ true) = x := by rw [← mem_singleton_iff, hx]; exact mem_univ _
  have h2 : pt (fun _ ↦ false) = x := by rw [← mem_singleton_iff, hx]; exact mem_univ _
  have h3 := congrArg Subtype.val (h1.trans h2.symm)
  have h4 : ({fun _ ↦ true} : Set Base) ∈ (pt fun _ ↦ false).val := by
    rw [← h3]
    exact Ultrafilter.mem_pure.mpr rfl
  have h5 := Ultrafilter.mem_pure.mp h4
  exact Bool.noConfusion (congrFun (mem_singleton_iff.mp h5) 0)

end TopologyByExample.CountableSupportCoarse
