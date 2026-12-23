/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HausdorffBranchSpace
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin059

/-!
# Sequences and covers in the Hausdorff branch space over ω₁

The space is sequential but not Fréchet–Urysohn, and scattered. All closed sets are Gδ sets. If the
ordinals up to `a` realise all binary strings realised by uncountably many ordinals, then `a` cannot
be separated from closed sets of larger ordinals with nearby codes. So the space is neither regular
nor countably paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.HausdorffBranchSpace

open BranchSpace (Node code code_injective branch branch_eq_branch exists_tail_fn)

/-- In every nonempty set of ordinals the least one is isolated. -/
theorem scatteredSpace : ScatteredSpace HausdorffBranchSpace := by
  refine ⟨fun s hs ↦ eq_empty_iff_forall_notMem.mpr ?_⟩
  have hn (n) : node n ∉ s := fun h ↦ by
    obtain ⟨w, hw, hne⟩ := accPt_iff_nhds.mp (hs _ h) _ ((isOpen_singleton_node n).mem_nhds rfl)
    exact hne hw.1
  have ho (a : OmegaOne) : ordi a ∉ s := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      intro h
      obtain ⟨w, hw, hne⟩ := accPt_iff_nhds.mp (hs _ h) _ ((isOpen_basic a 0 0).mem_nhds
        (Or.inl ⟨a, le_rfl, fun _ _ ↦ rfl, rfl⟩))
      rcases hw with ⟨⟨b, hb, -, rfl⟩ | ⟨b, -, -, k, -, rfl⟩, hw⟩
      · exact ih b (lt_of_le_of_ne hb fun h ↦ hne (congrArg ordi h)) hw
      · exact hn _ hw
  rintro (n | a)
  · exact hn n
  · exact ho a

private theorem tendsto_branch (a : OmegaOne) :
    Tendsto (fun k ↦ node (branch a k)) atTop (𝓝 (ordi a)) := by
  refine tendsto_nhds.mpr fun O hO ha ↦ ?_
  obtain ⟨m, hm⟩ := (isOpen_iff.mp hO a ha).2
  exact eventually_atTop.mpr ⟨m, hm⟩

/-- The Hausdorff branch space is sequential. -/
theorem sequentialSpace : SequentialSpace HausdorffBranchSpace := by
  refine ⟨fun F hF ↦ isOpen_compl_iff.mp (isOpen_iff.mpr fun a ha ↦ ⟨?_, ?_⟩)⟩
  · by_contra! h
    choose b hb hag hbF using h
    refine ha (hF (x := fun m ↦ ordi (b m)) (fun m ↦ not_not.mp (hbF m)) ?_)
    refine tendsto_nhds.mpr fun O hO haO ↦ ?_
    obtain ⟨m, hm⟩ := (isOpen_iff.mp hO a haO).1
    filter_upwards [eventually_ge_atTop m] with k hk
    exact hm _ (hb k) fun i hi ↦ hag k i (hi.trans_le hk)
  · by_contra! h
    obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop
      (P := fun k ↦ node (branch a k) ∈ F)
        (frequently_atTop.mpr fun m ↦ (h m).imp fun k hk ↦ ⟨hk.1, not_not.mp hk.2⟩)
    exact ha (hF h ((tendsto_branch a).comp hφ.tendsto_atTop))

/-- Ordinals with a common code prefix of length `m`. -/
private def near (a : OmegaOne) (m : ℕ) : Set OmegaOne := {b | ∀ i < m, code b i = code a i}

private theorem near_mono (a : OmegaOne) {m n : ℕ} (h : m ≤ n) : near a n ⊆ near a m :=
  fun _ hb i hi ↦ hb i (hi.trans_le h)

/-- There is an ordinal `a` with uncountably many ordinals in all its cylinders such that
all prefixes of codes of ordinals occur among codes of ordinals up to `a`. -/
private theorem exists_rich : ∃ a : OmegaOne, (∀ m, ¬(near a m).Countable) ∧
    ∀ b m, ∃ c ≤ a, c ∈ near b m := by
  classical
  let T (s : Node) : Set OmegaOne := {a | ∀ i : Fin s.1, code a i = s.2 i}
  have hT (a : OmegaOne) (m) : near a m = T (branch a m) := by
    ext b
    exact ⟨fun h i ↦ h i i.isLt, fun h i hi ↦ h ⟨i, hi⟩⟩
  choose! f hf using fun s (h : (T s).Nonempty) ↦ h
  have h1 : (range f).Countable := countable_range f
  have h2 : (⋃ s ∈ {s | (T s).Countable}, T s).Countable :=
    (to_countable _).biUnion fun s hs ↦ hs
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable h1
  have h3 : (Iic β).Countable := OmegaOne.countable_Iic β
  obtain ⟨a, ha⟩ : ∃ a, a ∉ Iic β ∪ ⋃ s ∈ {s | (T s).Countable}, T s := by
    by_contra! hn
    exact not_countable_univ ((h3.union h2).mono fun a _ ↦ hn a)
  refine ⟨a, fun m hm ↦ ha (.inr (mem_iUnion₂.mpr ⟨branch a m,
    (show (T _).Countable from hT a m ▸ hm), fun _ ↦ rfl⟩)),
    fun b m ↦ ⟨f (branch b m), ?_, hT b m ▸ hf _ ⟨b, fun _ ↦ rfl⟩⟩⟩
  exact (hβ (mem_range_self _)).trans (not_le.mp fun h ↦ ha (.inl h)).le

/-- The ordinals above `a` with a given common code prefix form a closed set. -/
private theorem isClosed_above (a : OmegaOne) (m : ℕ) :
    IsClosed (ordi '' (near a m ∩ Ioi a)) := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun c hc ↦ ⟨?_, 0, fun k _ h ↦ by simp at h⟩)
  by_cases hca : c ≤ a
  · refine ⟨0, fun b hb _ h ↦ ?_⟩
    obtain ⟨b, h, he⟩ := h
    cases he
    exact (hb.trans hca).not_gt h.2
  · refine ⟨m, fun b hb hag h ↦ hc ⟨c, ⟨fun i hi ↦ ?_, not_le.mp hca⟩, rfl⟩⟩
    obtain ⟨b, h, he⟩ := h
    cases he
    exact (hag i hi).symm.trans (h.1 i hi)

private theorem mem_closure_of_rich {a : OmegaOne} (ha : ∀ m, ¬(near a m).Countable)
    (hd : ∀ b m, ∃ c ≤ a, c ∈ near b m) (m : ℕ) {G : Set HausdorffBranchSpace} (hG : IsOpen G)
    (hs : ordi '' (near a m ∩ Ioi a) ⊆ G) : ordi a ∈ closure G := by
  refine mem_closure_iff.mpr fun O hO haO ↦ ?_
  obtain ⟨n, hn⟩ := (isOpen_iff.mp hO a haO).1
  obtain ⟨d, hd1, hd2⟩ := not_subset.mp fun h ↦
    ha (max m n) ((OmegaOne.countable_Iic a).mono h)
  obtain ⟨k, hk⟩ := (isOpen_iff.mp hG d (hs ⟨d, ⟨near_mono a (le_max_left _ _) hd1,
    (not_le.mp hd2 : a < d)⟩, rfl⟩)).1
  obtain ⟨c, hc, hcd⟩ := hd d (max n k)
  refine ⟨ordi c, hn c hc fun i hi ↦ ?_, hk c (hc.trans (not_le.mp hd2).le)
    fun i hi ↦ hcd i (hi.trans_le (le_max_right _ _))⟩
  exact (hcd i (hi.trans_le (le_max_left _ _))).trans (hd1 i (hi.trans_le (le_max_right _ _)))

/-- The Hausdorff branch space is not regular. -/
theorem not_regularSpace : ¬RegularSpace HausdorffBranchSpace := by
  intro h
  obtain ⟨a, ha, hd⟩ := exists_rich
  obtain ⟨U, hU, hUc, hs⟩ := exists_mem_nhds_isClosed_subset
    ((isClosed_above a 0).isOpen_compl.mem_nhds (show ordi a ∉ _ by simp))
  have h1 := mem_closure_of_rich ha hd 0 hUc.isOpen_compl (subset_compl_comm.mp hs)
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff_nhds.mp h1 U hU
  exact hz' hz

/-- The Hausdorff branch space is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace HausdorffBranchSpace := by
  intro h
  obtain ⟨a, ha, hd⟩ := exists_rich
  obtain ⟨G, hG, hs, he⟩ := countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.mp h
    (fun m ↦ ordi '' (near a m ∩ Ioi a)) (isClosed_above a)
    (fun m n hmn ↦ image_mono (inter_subset_inter_left _ (near_mono a hmn))) (by
      refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
      obtain ⟨b, hb, rfl⟩ := mem_iInter.mp hx 0
      refine hb.2.ne (code_injective (funext fun i ↦ ?_))
      obtain ⟨c, hc, he⟩ := mem_iInter.mp hx (i + 1)
      exact (ordi.inj he ▸ hc.1 i i.lt_succ_self).symm)
  exact (eq_empty_iff_forall_notMem.mp he) _
    (mem_iInter.mpr fun m ↦ mem_closure_of_rich ha hd m (hG m) (hs m))

/-- Every closed set is a countable intersection of open sets. -/
theorem gDeltaSpace : GDeltaSpace HausdorffBranchSpace := by
  classical
  have hsing (x : HausdorffBranchSpace) : IsClosed {x} := isClosed_singleton
  have hcount {C : Set HausdorffBranchSpace} (hC : C.Countable) : IsGδ Cᶜ := by
    rw [← biUnion_of_singleton C, compl_iUnion₂]
    exact .biInter hC fun x _ ↦ (hsing x).isOpen_compl.isGδ
  refine ⟨fun F hF ↦ ?_⟩
  let T (s : Node) : Set OmegaOne := {a | ∀ i : Fin s.1, code a i = s.2 i}
  let K (s : Node) : Set HausdorffBranchSpace := ordi '' T s
  have hK (s) : IsClosed (K s) := by
    refine isOpen_compl_iff.mp (isOpen_iff.mpr fun c hc ↦ ⟨⟨s.1, fun b _ hag h ↦ hc ?_⟩,
      0, fun k _ h ↦ by simp [K] at h⟩)
    obtain ⟨b', h, he⟩ := h
    cases he
    exact ⟨c, fun i ↦ (hag i i.isLt).symm.trans (h i), rfl⟩
  let L (s : Node) : Set HausdorffBranchSpace :=
    {x | ∃ b, x = ordi b ∧ b ∈ T s ∧ ∀ c ≤ b, c ∈ T s → ordi c ∉ F}
  have hL (s) (hs : ¬K s ⊆ Fᶜ) : (L s).Countable := by
    obtain ⟨_, ⟨d, hd, rfl⟩, hdF⟩ := not_subset.mp hs
    refine ((OmegaOne.countable_Iic d).image ordi).mono ?_
    rintro _ ⟨b, rfl, -, hb⟩
    exact ⟨b, (not_lt.mp fun h ↦ hdF (hb d h.le hd)), rfl⟩
  have he : F = (range node ∩ Fᶜ)ᶜ ∩ ((⋂ s ∈ {s | ¬K s ⊆ Fᶜ}, (L s)ᶜ) ∩
      ⋂ s ∈ {s | K s ⊆ Fᶜ}, (K s)ᶜ) := by
    refine Subset.antisymm (fun x hx ↦ ⟨fun h ↦ h.2 hx, mem_iInter₂.mpr fun s _ ↦ ?_,
      mem_iInter₂.mpr fun s hs h ↦ hs h hx⟩) fun x hx ↦ ?_
    · rintro ⟨b, rfl, hb, h⟩
      exact h b le_rfl hb hx
    · by_contra hn
      rcases x with n | b
      · exact hx.1 ⟨mem_range_self n, hn⟩
      · obtain ⟨m, hm⟩ := (isOpen_iff.mp hF.isOpen_compl b hn).1
        by_cases hs : K (branch b m) ⊆ Fᶜ
        · exact mem_iInter₂.mp hx.2.2 _ hs ⟨b, fun _ ↦ rfl, rfl⟩
        · exact mem_iInter₂.mp hx.2.1 _ hs ⟨b, rfl, fun _ ↦ rfl,
            fun c hc hcs ↦ hm c hc fun i hi ↦ hcs ⟨i, hi⟩⟩
  rw [he]
  exact (hcount ((countable_range _).mono inter_subset_left)).inter
    ((IsGδ.biInter (to_countable _) fun s hs ↦ hcount (hL s hs)).inter
      (.biInter (to_countable _) fun s _ ↦ (hK s).isOpen_compl.isGδ))

/-- A limit of ordinals is in the closure of the nodes off its branch, though no sequence of these
nodes converges to it. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace HausdorffBranchSpace := by
  intro h
  obtain ⟨a, ha, hd⟩ := exists_rich
  let A : Set HausdorffBranchSpace := {x | ∃ n, x = node n ∧ ∀ k, n ≠ branch a k}
  have hoff {b : OmegaOne} {i k j : ℕ} (hi : code b i ≠ code a i) (hk : i < k) :
      branch b k ≠ branch a j := fun he ↦ hi ((branch_eq_branch he).2 i hk)
  have haA : ordi a ∈ closure A := by
    refine mem_closure_iff.mpr fun O hO haO ↦ ?_
    obtain ⟨m, hm⟩ := (isOpen_iff.mp hO a haO).1
    obtain ⟨d, hd1, hd2⟩ := not_subset.mp fun h ↦ ha m ((countable_singleton a).mono h)
    obtain ⟨i, hi⟩ := Function.ne_iff.mp fun h ↦ hd2 (code_injective h)
    obtain ⟨c, hc, hcd⟩ := hd d (max m (i + 1))
    obtain ⟨n, hn⟩ := (isOpen_iff.mp hO c (hm c hc fun l hl ↦
      (hcd l (hl.trans_le (le_max_left _ _))).trans (hd1 l hl))).2
    exact ⟨_, hn (max n (i + 1)) (le_max_left _ _), _, rfl, fun k ↦
      hoff ((hcd i (Nat.lt_of_succ_le (le_max_right _ _))).trans_ne hi)
        (Nat.lt_of_succ_le (le_max_right _ _))⟩
  obtain ⟨x, hx, hxa⟩ := h.closure_subset_seqClosure A haA
  have ho : IsOpen (range x)ᶜ := by
    refine isOpen_iff.mpr fun b _ ↦ ⟨⟨0, fun c _ _ hc ↦ ?_⟩, ?_⟩
    · obtain ⟨j, hj⟩ := hc
      obtain ⟨n, hn, -⟩ := hx j
      exact absurd (hj.symm.trans hn) (by simp)
    · by_cases hba : b = a
      · refine ⟨0, fun k _ ⟨j, hj⟩ ↦ ?_⟩
        obtain ⟨n, hn, hn'⟩ := hx j
        exact hn' k (node.inj (hn.symm.trans (hba ▸ hj)))
      · obtain ⟨i, hi⟩ := Function.ne_iff.mp fun h ↦ hba (code_injective h)
        obtain ⟨N, hN⟩ := eventually_atTop.mp
          (hxa ((isClopen_cyl (code a) (i + 1)).isOpen.mem_nhds fun _ _ ↦ rfl))
        let ℓ : HausdorffBranchSpace → ℕ
          | node n => n.1
          | ordi _ => 0
        obtain ⟨M, hM⟩ := ((finite_lt_nat N).image (ℓ ∘ x)).bddAbove
        refine ⟨max (i + 1) (M + 1), fun k hk ⟨j, hj⟩ ↦ ?_⟩
        have hik : i < k := Nat.lt_of_succ_le ((le_max_left _ _).trans hk)
        rcases lt_or_ge j N with hjN | hjN
        · have h1 : ℓ (x j) ≤ M := hM ⟨j, hjN, rfl⟩
          rw [hj] at h1
          exact (Nat.lt_of_succ_le ((le_max_right _ _).trans hk)).not_ge h1
        · have h1 := hN j hjN
          rw [hj] at h1
          exact hi (h1.2 ⟨i, hik⟩ i.lt_succ_self)
  obtain ⟨j, hj⟩ := (hxa.eventually (ho.mem_nhds fun ⟨j, hj⟩ ↦ by
    obtain ⟨n, hn, -⟩ := hx j
    exact absurd (hj.symm.trans hn) (by simp))).exists
  exact hj (mem_range_self j)

/-- The nodes `0ᵏ1` form an infinite closed set of isolated points, on which a continuous function
can be prescribed. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace HausdorffBranchSpace := by
  classical
  intro h
  let s (k : ℕ) : Node := ⟨k + 1, fun i ↦ decide (i.val = k)⟩
  let f (x : HausdorffBranchSpace) : ℝ := if h : ∃ k, x = node (s k) then h.choose else 0
  have hs {k l} (h : node (s k) = node (s l)) : k = l :=
    Nat.succ_injective (congrArg Sigma.fst (node.inj h))
  have hf (k) : f (node (s k)) = k := by
    have h : ∃ l, node (s k) = node (s l) := ⟨k, rfl⟩
    simp only [f, dite_eq_left h]
    exact_mod_cast (hs h.choose_spec).symm
  have h0 (a) : f (ordi a) = 0 := dite_eq_right (by simp)
  have hb (a : OmegaOne) : ∃ m, ∀ k ≥ m, f (node (branch a k)) = 0 := by
    by_cases he : ∃ k, code a k = true
    · obtain ⟨k, hk⟩ := he
      refine ⟨k + 2, fun j hj ↦ dite_eq_right ?_⟩
      rintro ⟨l, hl⟩
      have hl := node.inj hl
      have hjl : j = l + 1 := congrArg Sigma.fst hl
      subst hjl
      have := congrFun (eq_of_heq (Sigma.mk.inj hl).2) ⟨k, by omega⟩
      simp only [hk] at this
      have := of_decide_eq_true this.symm
      omega
    · push Not at he
      refine ⟨0, fun j _ ↦ dite_eq_right ?_⟩
      rintro ⟨l, hl⟩
      have hl := node.inj hl
      have hjl : j = l + 1 := congrArg Sigma.fst hl
      subst hjl
      have := congrFun (eq_of_heq (Sigma.mk.inj hl).2) ⟨l, by omega⟩
      exact he l (this.trans (decide_eq_true rfl))
  have hc : Continuous f := by
    refine continuous_def.mpr fun U _ ↦ isOpen_iff.mpr fun a ha ↦ ?_
    have ha : (0 : ℝ) ∈ U := h0 a ▸ ha
    obtain ⟨m, hm⟩ := hb a
    exact ⟨⟨0, fun b _ _ ↦ show f _ ∈ U from (h0 b).symm ▸ ha⟩, m,
      fun k hk ↦ show f _ ∈ U from (hm k hk).symm ▸ ha⟩
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range ⟨f, hc⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  exact hn.not_ge (hf n ▸ hM (mem_range_self (node (s n))))

end TopologyByExample.HausdorffBranchSpace
