/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PathLimits
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# A maximal countably compact space which is not sequentially compact

There is a Hausdorff space which is countably compact but not sequentially compact, and which has no
strictly finer countably compact topology. This answers a question of D. Cameron (Contributed
Problem C13 in the problem lists of *Topology Proceedings* edited by E. Pearl).

The space consists of the natural numbers and of all paths of a tree of infinite sets of natural
numbers which splits every infinite set. All its countably compact subsets are closed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.PearlTopologyProceedings1

namespace TopologyByExample.OpenProblems.Resolved.PathSpace

variable {T : Set (Set ℕ)}

theorem path_mem_box {b : Set (Set ℕ)} {F S : Set (Set ℕ)} (hFb : F ⊆ b)
    (hSb : ∀ s ∈ S, s ∉ b) (hb : IsPath T b) (n : ℕ) : Space.path b hb ∈ box T F S n :=
  ⟨fun _ ht ↦ hFb ht, fun s hs ↦ hSb s hs, fun _ _ h ↦ nomatch h⟩

/-- The space of paths of a splitting tree is countably compact. -/
theorem countablyCompactSpace (hT : IsTree T) (hs : ∀ E : Set ℕ, E.Infinite →
    ∃ u : ℕ → Set ℕ, (∀ n, u n ∈ T ∧ (E ∩ u n).Infinite) ∧
      ∀ m n, m ≠ n → (u m ∩ u n).Finite) : CountablyCompactSpace (Space T) := by
  have := t2Space hT
  refine ⟨isCountablyCompact_iff_infinite_subset_has_accPt.2 fun A _ hA ↦ ?_⟩
  by_cases hE : {k | Space.nat k ∈ A}.Infinite
  · obtain ⟨u, hu, hud⟩ := hs _ hE
    have hc (n) := isPath_above hT (hu n).1
    have hmem (n) : u n ∈ above T (u n) := ⟨(hu n).1, .refl _⟩
    have hinj (m n) (hmn : m ≠ n) : above T (u m) ≠ above T (u n) := fun h ↦ by
      have h1 : u n ∈ above T (u m) := h ▸ hmem n
      refine hT.infinite _ (hu m).1 ((h1.2.union (hud m n hmn)).subset fun x hx ↦ ?_)
      by_cases hxn : x ∈ u n
      · exact Or.inr ⟨hx, hxn⟩
      · exact Or.inl ⟨hx, hxn⟩
    refine ⟨.path _ (isPath_limitPath hc), mem_univ _, accPt_iff_nhds.2 fun V hV ↦ ?_⟩
    obtain ⟨U, hUV, hU, hbU⟩ := mem_nhds_iff.1 hV
    obtain ⟨n, hn⟩ := ((eventually_of_isNhd hT hc hinj (hU _ _ hbU)).2 u hmem
      (fun n t ht ↦ ht.2) hud).exists
    obtain ⟨k, hkA, hkU⟩ := (hn.inter_infinite (hu n).2).nonempty
    exact ⟨.nat k, ⟨hUV hkU, hkA⟩, fun h ↦ nomatch h⟩
  · have hB : (A \ range Space.nat).Infinite := fun hfin ↦ hA <| by
      refine (((not_infinite.1 hE).image Space.nat).union hfin).subset fun x hx ↦ ?_
      by_cases h : x ∈ range (Space.nat (T := T))
      · obtain ⟨k, rfl⟩ := h
        exact Or.inl ⟨k, hx, rfl⟩
      · exact Or.inr ⟨hx, h⟩
    let e := hB.natEmbedding
    have h1 (n : ℕ) : ∃ c hc, (e n).val = Space.path (T := T) c hc := by
      have h2 := (e n).property.2
      match (e n).val, h2 with
      | .nat k, h2 => exact absurd ⟨k, rfl⟩ h2
      | .path c hc, _ => exact ⟨c, hc, rfl⟩
    choose c hc hcn using h1
    have hinj (m n) (hmn : m ≠ n) : c m ≠ c n := fun h ↦ by
      refine hmn (e.injective (Subtype.ext ?_))
      rw [hcn m, hcn n]
      congr 1
    refine ⟨.path _ (isPath_limitPath hc), mem_univ _, accPt_iff_nhds.2 fun V hV ↦ ?_⟩
    obtain ⟨U, hUV, hU, hbU⟩ := mem_nhds_iff.1 hV
    have h2 : ∀ᶠ n in hyperfilter ℕ, c n ≠ limitPath T c := eventually_hyperfilter_not
      fun m n hmn hm hn ↦ hinj m n hmn (hm.trans hn.symm)
    obtain ⟨n, hn, hne⟩ := ((eventually_of_isNhd hT hc hinj (hU _ _ hbU)).1.and h2).exists
    exact ⟨_, ⟨hUV hn, hcn n ▸ (e n).property.1⟩, fun h ↦
      hne (Space.path.inj h)⟩

/-- A countably compact set contains the limits of its sequences. -/
theorem mem_of_tendsto_cofinite [T2Space (Space T)] {A : Set (Space T)} (hA : IsCountablyCompact A)
    {a : ℕ → Space T} (ha : ∀ n, a n ∈ A) {x : Space T} (h : Tendsto a cofinite (𝓝 x)) :
    x ∈ A := by
  rw [Nat.cofinite_eq_atTop] at h
  obtain ⟨y, hy, hya⟩ := hA (f := map a atTop) (le_principal_iff.2
    (Eventually.of_forall (f := atTop) ha))
  have h1 : ClusterPt y (𝓝 x) := hya.mono h
  have h2 : NeBot (𝓝 y ⊓ 𝓝 x) := h1
  rwa [← eq_of_nhds_neBot h2]

/-- A path which is not in the countably compact set `A` has a neighbourhood which contains no path
in `A`. -/
theorem exists_isOpen_no_path (hT : IsTree T) {A : Set (Space T)} (hA : IsCountablyCompact A)
    {b : Set (Set ℕ)} (hb : IsPath T b) (hbA : Space.path b hb ∉ A) :
    ∃ U, IsOpen U ∧ Space.path b hb ∈ U ∧ ∀ c hc, Space.path c hc ∈ U → Space.path c hc ∉ A := by
  classical
  have := t2Space hT
  by_contra! hcon
  let P : Type := {c : Set (Set ℕ) // ∃ hc, Space.path (T := T) c hc ∈ A}
  have hSfin (Q : Set P) (hQ : Q.Finite) : {s | Child T b s ∧ ∃ p ∈ Q, s ∈ p.val}.Finite := by
    refine (hQ.biUnion (t := fun p ↦ {s | Child T b s ∧ s ∈ p.val}) fun p _ ↦
      Subsingleton.finite fun s hs s' hs' ↦ ?_).subset fun s ⟨hs, p, hp, hsp⟩ ↦
        mem_iUnion₂.2 ⟨p, hp, hs, hsp⟩
    obtain ⟨hc, -⟩ := p.property
    exact hs.1.unique hc hs'.1 hs.2 hs'.2
  by_cases hct : CountType b
  · obtain ⟨f, hf⟩ := hct
    obtain ⟨g, hg, hg'⟩ := exists_seq_of_forall_finset_exists (α := ℕ × P)
      (fun p ↦ ∀ j < p.1, f j ∈ b → f j ∈ p.2.val)
      (fun p p' ↦ p.1 < p'.1 ∧ ∀ s, Child T b s → s ∈ p.2.val → s ∉ p'.2.val) fun Q _ ↦ by
        let n := Q.sup Prod.fst + 1
        have hF : ({t | ∃ j < n, f j ∈ b ∧ f j = t}).Finite :=
          ((finite_Iio n).image f).subset fun t ⟨j, hj, _, hjt⟩ ↦ ⟨j, hj, hjt⟩
        have hS := hSfin (Prod.snd '' (Q : Set (ℕ × P))) (Q.finite_toSet.image _)
        have hSn : ∀ s ∈ {s | Child T b s ∧ ∃ p ∈ Prod.snd '' (Q : Set (ℕ × P)), s ∈ p.val},
            Child T b s := fun s hs ↦ hs.1
        have hFb : {t | ∃ j < n, f j ∈ b ∧ f j = t} ⊆ b := by
          rintro _ ⟨j, _, hj, rfl⟩
          exact hj
        obtain ⟨c, hc, hcU, hcA⟩ := hcon _ (isClopen_box hT hF hS (hFb.trans hb.subset)
          (fun s hs ↦ (hSn s hs).mem) 0).isOpen (path_mem_box hFb
            (fun s hs ↦ (hSn s hs).notMem) hb 0)
        refine ⟨(n, ⟨c, hc, hcA⟩), fun j hj hjb ↦ hcU.1 _ ⟨j, hj, hjb, rfl⟩, fun p hp ↦
          ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp), fun s hs hsp hsc ↦ ?_⟩⟩
        exact hcU.2.1 s ⟨hs, p.2, mem_image_of_mem _ hp, hsp⟩ hsc
    have hmono : StrictMono fun n ↦ (g n).1 := fun m n h ↦ (hg' m n h).1
    have hgc (n) : IsPath T (g n).2.val := (g n).2.property.choose
    refine hbA (mem_of_tendsto_cofinite hA (fun n ↦ (g n).2.property.choose_spec)
      (tendsto_path hT hb hgc (fun s hs m n hmn hm hn ↦ ?_) (fun t ht ↦ ?_)
        (Or.inl ⟨f, hf⟩)))
    · rcases hmn.lt_or_gt with h | h
      · exact (hg' m n h).2 s hs hm hn
      · exact (hg' n m h).2 s hs hn hm
    · obtain ⟨j, hj, hjt⟩ := hf t ht
      rw [Nat.cofinite_eq_atTop]
      filter_upwards [eventually_gt_atTop j] with n hn
      exact (hgc n).up _ (hg n j (hn.trans_le (hmono.le_apply (x := n))) hj) t (hb.subset ht) hjt
  · obtain ⟨g, hg, hg'⟩ := exists_seq_of_forall_finset_exists (α := P)
      (fun p ↦ b ⊆ p.val) (fun p p' ↦ ∀ s, Child T b s → s ∈ p.val → s ∉ p'.val) fun Q _ ↦ by
        let S := {s | Child T b s ∧ ∃ p ∈ (Q : Set P), s ∈ p.val}
        have hS : S.Finite := hSfin _ Q.finite_toSet
        let U : Set (Space T) := {x | x = .path b hb ∨ ∃ s, Child T b s ∧ s ∉ S ∧ x ∈ cone T s}
        have hU : IsOpen U := by
          rintro c hc (h | ⟨s, hs, hsS, hsc⟩)
          · obtain rfl := Space.path.inj h
            refine ⟨fun h ↦ absurd h hct, fun _ ↦ ⟨S, hS, fun s hs hsS ↦
              ⟨fun c hc hsc ↦ Or.inr ⟨s, hs, hsS, hsc⟩, ?_⟩⟩⟩
            exact finite_empty.subset fun k hk ↦ hk.2 (Or.inr ⟨s, hs, hsS, hk.1⟩)
          · exact (isOpen_cone c hc hsc).mono fun x hx ↦ Or.inr ⟨s, hs, hsS, hx⟩
        obtain ⟨c, hc, hcU, hcA⟩ := hcon U hU (Or.inl rfl)
        rcases hcU with h | ⟨s, hs, hsS, hsc⟩
        · exact absurd (h ▸ hcA) hbA
        · refine ⟨⟨c, hc, hcA⟩, fun t ht ↦ hc.up s hsc t (hb.subset ht) (hs.below t ht),
            fun p hp s' hs' hsp hsc' ↦ ?_⟩
          obtain rfl := hs.unique hc hs' hsc hsc'
          exact hsS ⟨hs, p, hp, hsp⟩
    have hgc (n) : IsPath T (g n).val := (g n).property.choose
    refine hbA (mem_of_tendsto_cofinite hA (fun n ↦ (g n).property.choose_spec)
      (tendsto_path hT hb hgc (fun s hs m n hmn hm hn ↦ ?_)
        (fun t ht ↦ Eventually.of_forall fun n ↦ hg n ht) (Or.inr fun n ↦ ⟨hg n, fun h ↦ ?_⟩)))
    · rcases hmn.lt_or_gt with h | h
      · exact hg' m n h s hs hm hn
      · exact hg' n m h s hs hn hm
    · have h1 := (g n).property.choose_spec
      have h2 : Space.path b hb = Space.path (T := T) (g n).val (hgc n) := by congr 1
      exact hbA (h2 ▸ h1)

/-- Countably compact subsets of the space of paths are closed. -/
theorem isClosed_of_isCountablyCompact (hT : IsTree T) {A : Set (Space T)}
    (hA : IsCountablyCompact A) : IsClosed A := by
  have := t2Space hT
  -- a clopen set which contains no path of `A` contains only finitely many points of `A`
  have key (C : Set (Space T)) (hC : IsClosed C)
      (hCA : ∀ c hc, Space.path c hc ∈ C → Space.path c hc ∉ A) :
      {k | Space.nat k ∈ A ∧ Space.nat k ∈ C}.Finite := by
    by_contra hinf
    have h1 : (Space.nat (T := T) '' {k | Space.nat k ∈ A ∧ Space.nat k ∈ C}).Infinite :=
      Set.Infinite.image (fun k _ l _ h ↦ Space.nat.inj h) hinf
    obtain ⟨x, hxA, hx⟩ := hA.exists_accPt_of_infinite (by
      rintro _ ⟨k, hk, rfl⟩
      exact hk.1) h1
    have hxC : x ∈ C := by
      refine hC.closure_subset_iff.2 ?_ (mem_closure_iff_clusterPt.2 hx.clusterPt)
      rintro _ ⟨k, hk, rfl⟩
      exact hk.2
    match x, hxA, hx, hxC with
    | .nat k, _, hx, _ =>
      obtain ⟨y, hy, hyx⟩ := accPt_iff_nhds.1 hx _ ((isOpen_singleton_nat k).mem_nhds rfl)
      exact hyx hy.1
    | .path c hc, hxA, _, hxC => exact hCA c hc hxC hxA
  rw [← closure_subset_iff_isClosed]
  intro x hx
  by_contra hxA
  match x, hx, hxA with
  | .nat k, hx, hxA =>
    obtain ⟨y, hy, hyA⟩ := mem_closure_iff.1 hx _ (isOpen_singleton_nat k) rfl
    have h1 : y = .nat k := hy
    exact hxA (h1 ▸ hyA)
  | .path b hb, hx, hxA =>
    obtain ⟨U, hU, hbU, hUA⟩ := exists_isOpen_no_path hT hA hb hxA
    by_cases hct : CountType b
    · obtain ⟨F, S, hF, hS, hFb, hSb, n, hn⟩ := (hU b hb hbU).1 hct
      have hbox := isClopen_box hT hF hS (hFb.trans hb.subset) fun s hs ↦ (hSb s hs).1
      have hfin := key _ (hbox n).isClosed fun c hc h ↦ hUA c hc (hn h)
      obtain ⟨N, hN⟩ := hfin.bddAbove
      obtain ⟨y, hy, hyA⟩ := mem_closure_iff.1 hx _ (hbox (max n (N + 1))).isOpen
        (path_mem_box hFb (fun s hs ↦ (hSb s hs).2) hb _)
      have hy' : y ∈ box T F S n :=
        ⟨hy.1, hy.2.1, fun k hk ↦ hy.2.2 k (hk.trans_le (le_max_left _ _))⟩
      match y, hy, hyA, hy' with
      | .nat k, hy, hyA, hy' =>
        have h1 : k ≤ N := hN ⟨hyA, hy'⟩
        exact hy.2.2 k (lt_max_of_lt_right (Nat.lt_succ_of_le h1)) rfl
      | .path c hc, _, hyA, hy' => exact hUA c hc (hn hy') hyA
    · obtain ⟨S, hS, h1⟩ := (hU b hb hbU).2 hct
      have hfin (s) (hs : Child T b s) (hsS : s ∉ S) :=
        key _ (isClosed_cone hT hs.mem) fun c hc h ↦ hUA c hc ((h1 s hs hsS).1 c hc h)
      let W (s : Set ℕ) : Set (Space T) := cone T s ∩
        ⋂ k ∈ {k | Space.nat k ∈ A ∧ Space.nat k ∈ cone T s}, {Space.nat k}ᶜ
      have hW (s) (hs : Child T b s) (hsS : s ∉ S) : IsOpen (W s) :=
        isOpen_cone.inter ((hfin s hs hsS).isOpen_biInter fun k _ ↦
          (isClosed_singleton_nat k).isOpen_compl)
      let V : Set (Space T) := {x | x = .path b hb ∨ ∃ s, Child T b s ∧ s ∉ S ∧ x ∈ W s}
      have hV : IsOpen V := by
        rintro c hc (h | ⟨s, hs, hsS, hsc⟩)
        · obtain rfl := Space.path.inj h
          refine ⟨fun h ↦ absurd h hct, fun _ ↦ ⟨S, hS, fun s hs hsS ↦
            ⟨fun c hc hsc ↦ Or.inr ⟨s, hs, hsS, hsc, ?_⟩, (hfin s hs hsS).subset ?_⟩⟩⟩
          · exact mem_iInter₂.2 fun k _ h ↦ nomatch h
          · rintro k ⟨hk, hkV⟩
            by_contra hcon
            refine hkV (Or.inr ⟨s, hs, hsS, hk, mem_iInter₂.2 fun l hl h ↦ hcon ?_⟩)
            rwa [Space.nat.inj h]
        · exact (hW s hs hsS c hc hsc).mono fun x hx ↦ Or.inr ⟨s, hs, hsS, hx⟩
      obtain ⟨y, hy | ⟨s, hs, hsS, hy⟩, hyA⟩ := mem_closure_iff.1 hx V hV (Or.inl rfl)
      · exact hxA (hy ▸ hyA)
      · match y, hy, hyA with
        | .nat k, hy, hyA => exact mem_iInter₂.1 hy.2 k ⟨hyA, hy.1⟩ rfl
        | .path c hc, hy, hyA => exact hUA c hc ((h1 s hs hsS).1 c hc hy.1) hyA

/-- The sequence of all natural numbers has no convergent subsequence. -/
theorem not_seqCompactSpace (hT : IsTree T) (hs : ∀ E : Set ℕ, E.Infinite →
    ∃ u : ℕ → Set ℕ, (∀ n, u n ∈ T ∧ (E ∩ u n).Infinite) ∧
      ∀ m n, m ≠ n → (u m ∩ u n).Finite) : ¬ SeqCompactSpace (Space T) := by
  intro h
  obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq (Space.nat (T := T))
  obtain ⟨u, hu, hud⟩ := hs (range φ) (infinite_range_of_injective hφ.injective)
  have h1 (n) : x ∈ cone T (u n) := by
    refine (isClosed_cone hT (hu n).1).mem_of_frequently_of_tendsto ?_ hx
    rw [← Nat.cofinite_eq_atTop, frequently_cofinite_iff_infinite]
    refine fun hfin ↦ (hu n).2 ((hfin.image φ).subset ?_)
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, hk, rfl⟩
  match x, hx, h1 with
  | .nat k, hx, _ =>
    have h2 := hx.eventually ((isOpen_singleton_nat k).mem_nhds rfl)
    obtain ⟨i, hi, hki⟩ := (h2.and (eventually_gt_atTop k)).exists
    have h3 : φ i = k := Space.nat.inj hi
    exact absurd (hφ.le_apply (x := i)) (not_le.2 (h3 ▸ hki))
  | .path c hc, _, h1 =>
    have h2 (m n) (hmn : m ≠ n) : ¬ AlmostSub (u m) (u n) := fun h ↦ by
      refine hT.infinite _ (hu m).1 ((h.union (hud m n hmn)).subset fun x hx ↦ ?_)
      by_cases hxn : x ∈ u n
      · exact Or.inr ⟨hx, hxn⟩
      · exact Or.inl ⟨hx, hxn⟩
    exact (hc.chain _ (h1 0) _ (h1 1)).elim (h2 0 1 zero_ne_one) (h2 1 0 one_ne_zero)

/-- If all countably compact sets are closed then there is no strictly finer countably compact
topology. -/
theorem eq_of_finer {X : Type} {t : TopologicalSpace X} (t' : TopologicalSpace X) (h : t' ≤ t)
    (hc : @CountablyCompactSpace X t')
    (hcl : ∀ A : Set X, @IsCountablyCompact X t A → @IsClosed X t A) : t' = t := by
  refine le_antisymm h fun U hU ↦ ?_
  have h1 : @IsClosed X t' Uᶜ := (@isClosed_compl_iff X t' U).2 hU
  have h3 : @IsCountablyCompact X t' Uᶜ := @IsClosed.isCountablyCompact X t' _ hc h1
  have h4 : @IsCountablyCompact X t (id '' Uᶜ) :=
    @IsCountablyCompact.image X X t' t _ h3 id (continuous_id_of_le h)
  rw [image_id] at h4
  exact (@isClosed_compl_iff X t U).1 (hcl _ h4)

/-- **Contributed Problem C13.** There is a `T₁` space which is countably compact, not sequentially
compact, and has no strictly finer countably compact topology. -/
theorem op3697 : PearlC13MaximalCountablyCompactNonSeqCompact := by
  obtain ⟨T, hT, hs⟩ := exists_splitting_tree
  have h2 := t2Space hT
  refine ⟨Space T, inferInstance, inferInstance, countablyCompactSpace hT hs,
    not_seqCompactSpace hT hs, fun t' ht' hc ↦ le_antisymm ht' (eq_of_finer t' ht' hc ?_).ge⟩
  exact fun A hA ↦ isClosed_of_isCountablyCompact hT hA

end TopologyByExample.OpenProblems.Resolved.PathSpace

end
