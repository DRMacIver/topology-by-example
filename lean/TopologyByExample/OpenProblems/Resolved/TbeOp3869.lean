/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# The Smyth power space of a well-filtered determined space need not be one

This disproves `XuZhaoSmythPowerOfWDIsWD`. Let `X` be the set `[0, 1] × ℕ` where a set is open
when every row section is open in `[0, 1]` and every column section is empty or cofinite in `ℕ`.
The irreducible closed subsets of `X` are points and whole columns, and both are well-filtered
determined, so `X` is well-filtered determined.

In the Smyth power space of `X`, the compact sets whose projection to `[0, 1]` is surjective form
an irreducible closed set `A` without a generic point. A compact subset of `X` lies in the union of
finitely many rows and finitely many columns, which makes `A` well-filtered in its subspace
topology. Adjoining to `A` a point lying in every nonempty open set then gives a well-filtered
space, and the map which is the identity on `A` and sends the complement of `A` to the new point
witnesses that `A` is not a well-filtered determined set.

The example is due to Meng Bao and Xinpeng Wen, *A counterexample concerning the Smyth power
space and well-filtered determined spaces* (arXiv 2612.18379).

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SpmAndArxivSurveys
open scoped unitInterval

namespace TopologyByExample.OpenProblems.TbeOp3869

/-- The points of the space, a copy of `[0, 1] × ℕ`. -/
private structure Pt where
  /-- The position in the interval. -/
  b : I
  /-- The row. -/
  n : ℕ

private instance : TopologicalSpace Pt where
  IsOpen U := (∀ n, IsOpen {c : I | (⟨c, n⟩ : Pt) ∈ U}) ∧
    ∀ c : I, {n | (⟨c, n⟩ : Pt) ∈ U}.Nonempty → {n | (⟨c, n⟩ : Pt) ∈ U}ᶜ.Finite
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n ↦ (hU.1 n).inter (hV.1 n), fun c ⟨n, hn⟩ ↦ ?_⟩
    have h := (hU.2 c ⟨n, hn.1⟩).union (hV.2 c ⟨n, hn.2⟩)
    rw [← compl_inter] at h
    exact h
  isOpen_sUnion S hS := by
    refine ⟨fun n ↦ ?_, fun c ⟨n, hn⟩ ↦ ?_⟩
    · have : {c : I | (⟨c, n⟩ : Pt) ∈ ⋃₀ S} = ⋃ U ∈ S, {c : I | (⟨c, n⟩ : Pt) ∈ U} := by
        ext c
        simp
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 n
    · obtain ⟨U, hU, hnU⟩ := hn
      exact ((hS U hU).2 c ⟨n, hnU⟩).subset
        (compl_subset_compl.2 fun m hm ↦ mem_sUnion_of_mem hm hU)

private theorem continuous_row (n : ℕ) : Continuous fun c : I ↦ (⟨c, n⟩ : Pt) :=
  continuous_def.2 fun _ hU ↦ hU.1 n

private theorem continuous_b : Continuous Pt.b := by
  refine continuous_def.2 fun W hW ↦ ⟨fun _ ↦ hW, fun c ⟨n, hn⟩ ↦ ?_⟩
  have : {m : ℕ | (⟨c, m⟩ : Pt) ∈ Pt.b ⁻¹' W} = univ := eq_univ_of_forall fun _ ↦ hn
  rw [this, compl_univ]
  exact finite_empty

private theorem isOpen_compl_of (Z : Set Pt) (h₁ : ∀ n, IsClosed {c : I | (⟨c, n⟩ : Pt) ∈ Z})
    (h₂ : ∀ c : I, {n | (⟨c, n⟩ : Pt) ∈ Z}.Finite) : IsOpen Zᶜ := by
  refine ⟨fun n ↦ (h₁ n).isOpen_compl, fun c _ ↦ (h₂ c).subset fun n hn ↦ ?_⟩
  exact not_not.1 hn

private theorem isOpen_compl_point (p : Pt) : IsOpen ({p}ᶜ : Set Pt) := by
  refine isOpen_compl_of _ (fun n ↦ ?_) fun c ↦ ?_
  · refine (Set.Subsingleton.finite fun x hx y hy ↦ ?_).isClosed
    exact congrArg Pt.b (hx.trans hy.symm)
  · refine Set.Subsingleton.finite fun x hx y hy ↦ ?_
    exact congrArg Pt.n (hx.trans hy.symm)

private instance : T1Space Pt :=
  ⟨fun p ↦ ⟨isOpen_compl_point p⟩⟩

private theorem isClosed_row (n : ℕ) : IsClosed {p : Pt | p.n = n} := by
  refine ⟨isOpen_compl_of _ (fun m ↦ ?_) fun c ↦ (finite_singleton n).subset fun m hm ↦ hm⟩
  by_cases h : m = n <;> simp [h]

private theorem isCompact_of_column (c : I) (Z : Set Pt) (hZ : ∀ p ∈ Z, p.b = c) :
    IsCompact Z := by
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  classical
  rcases Z.eq_empty_or_nonempty with rfl | ⟨p, hp⟩
  · exact ⟨∅, empty_subset _⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hp)
  have hpc : (⟨c, p.n⟩ : Pt) = p := by rw [← hZ p hp]
  have hfin : (Z \ U i).Finite := by
    refine (((hU i).2 c ⟨p.n, show (⟨c, p.n⟩ : Pt) ∈ U i from hpc.symm ▸ hi⟩).image
      fun n ↦ (⟨c, n⟩ : Pt)).subset fun q hq ↦ ?_
    have hqc : (⟨c, q.n⟩ : Pt) = q := by rw [← hZ q hq.1]
    exact ⟨q.n, fun h ↦ hq.2 (hqc ▸ h), hqc⟩
  obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hU (sdiff_subset.trans hcov)
  refine ⟨insert i t, fun q hq ↦ ?_⟩
  rw [Finset.set_biUnion_insert]
  by_cases h : q ∈ U i
  · exact Or.inl h
  · exact Or.inr (ht ⟨hq, h⟩)

private theorem isSaturated (s : Set Pt) : IsSaturatedSet s := by
  refine Subset.antisymm (fun x hx ↦ mem_sInter.2 fun U hU ↦ hU.2 hx) fun x hx ↦ ?_
  by_contra h
  exact mem_sInter.1 hx {x}ᶜ ⟨isOpen_compl_point x, fun y hy hyx ↦ h (hyx ▸ hy)⟩ rfl

/-- A whole column of `X` is a well-filtered determined set. -/
private theorem column_wd (c : I) (Y : Type) [TopologicalSpace Y] (hY : IsWellFilteredSpace Y)
    (f : Pt → Y) (hf : Continuous f) :
    ∃ y : Y, closure (f '' {p | p.b = c}) = closure {y} := by
  set C : Set Pt := {p | p.b = c} with hC
  let T : ℕ → Set Pt := fun m ↦ {p | p.b = c ∧ m ≤ p.n}
  let L : ℕ → Set Y := fun m ↦ ⋂₀ {U | IsOpen U ∧ f '' T m ⊆ U}
  have hsub : ∀ m, f '' T m ⊆ L m := fun m x hx ↦ mem_sInter.2 fun U hU ↦ hU.2 hx
  have hLU : ∀ m U, IsOpen U → f '' T m ⊆ U → L m ⊆ U :=
    fun m U hU h ↦ sInter_subset_of_mem ⟨hU, h⟩
  have hLc : ∀ m, IsCompact (L m) := by
    intro m
    have hT : IsCompact (f '' T m) := (isCompact_of_column c (T m) fun p hp ↦ hp.1).image hf
    refine isCompact_of_finite_subcover fun U hU hcov ↦ ?_
    obtain ⟨t, ht⟩ := hT.elim_finite_subcover U hU ((hsub m).trans hcov)
    exact ⟨t, hLU m _ (isOpen_biUnion fun i _ ↦ hU i) ht⟩
  have hLs : ∀ m, IsSaturatedSet (L m) := by
    intro m
    refine Subset.antisymm (fun x hx ↦ mem_sInter.2 fun U hU ↦ hU.2 hx) fun x hx ↦ ?_
    exact mem_sInter.2 fun U hU ↦ mem_sInter.1 hx U ⟨hU.1, hLU m U hU.1 hU.2⟩
  have hanti : ∀ m k, m ≤ k → L k ⊆ L m := by
    intro m k hmk x hx
    refine mem_sInter.2 fun U hU ↦ mem_sInter.1 hx U ⟨hU.1, Subset.trans ?_ hU.2⟩
    exact image_mono fun p hp ↦ ⟨hp.1, hmk.trans hp.2⟩
  have hex : ∃ y ∈ closure (f '' C), ∀ m, y ∈ L m := by
    by_contra h
    have hinter : ⋂₀ range L ⊆ (closure (f '' C))ᶜ := by
      intro y hy hyc
      exact h ⟨y, hyc, fun m ↦ mem_sInter.1 hy _ (mem_range_self m)⟩
    obtain ⟨K, ⟨m, rfl⟩, hm⟩ := hY (range L) _ (range_nonempty L) isClosed_closure.isOpen_compl
      (by
        rintro K ⟨m, rfl⟩
        exact ⟨hLc m, hLs m⟩)
      (by
        rintro K ⟨m, rfl⟩ K' ⟨k, rfl⟩
        exact ⟨L (max m k), mem_range_self _,
          subset_inter (hanti _ _ (le_max_left _ _)) (hanti _ _ (le_max_right _ _))⟩)
      hinter
    have hmem : f ⟨c, m⟩ ∈ f '' T m := mem_image_of_mem f ⟨rfl, le_rfl⟩
    exact hm (hsub m hmem) (subset_closure (image_mono (show T m ⊆ C from fun _ hp ↦ hp.1) hmem))
  obtain ⟨y, hy, hyL⟩ := hex
  refine ⟨y, Subset.antisymm (closure_minimal ?_ isClosed_closure)
    (closure_minimal (singleton_subset_iff.2 hy) isClosed_closure)⟩
  rintro x ⟨p, hp, rfl⟩
  refine mem_closure_iff.2 fun V hV hpV ↦ ⟨y, ?_, rfl⟩
  have hpc : (⟨c, p.n⟩ : Pt) = p := by rw [← show p.b = c from hp]
  have hfin := (hV.preimage hf).2 c ⟨p.n, show f ⟨c, p.n⟩ ∈ V by rwa [hpc]⟩
  obtain ⟨M, hM⟩ := hfin.bddAbove
  refine hLU (M + 1) V hV ?_ (hyL _)
  rintro z ⟨q, hq, rfl⟩
  have hqc : (⟨c, q.n⟩ : Pt) = q := by rw [← hq.1]
  by_contra hcon
  have : q.n ≤ M := hM (show (⟨c, q.n⟩ : Pt) ∉ f ⁻¹' V by rwa [hqc])
  have := hq.2
  lia

private theorem isWDSpace_pt : IsWDSpace Pt := by
  refine ⟨inferInstance, fun F hF hFc hFi ↦ ⟨hF, fun Y _ hY f hf ↦ ?_⟩⟩
  have hcol : ∀ p ∈ F, ∀ q ∈ F, p.b = q.b := by
    intro p hp q hq
    by_contra h
    obtain ⟨U, V, hU, hV, hpU, hqV, hUV⟩ := t2_separation h
    obtain ⟨x, -, hxU, hxV⟩ := hFi _ _ (hU.preimage continuous_b) (hV.preimage continuous_b)
      ⟨p, hp, hpU⟩ ⟨q, hq, hqV⟩
    exact Set.disjoint_left.1 hUV hxU hxV
  rcases F.subsingleton_or_nontrivial with hs | ⟨p, hp, q, hq, hpq⟩
  · obtain ⟨p, rfl⟩ := (hs.eq_empty_or_singleton.resolve_left hF.ne_empty)
    exact ⟨f p, by rw [image_singleton]⟩
  have hfull : F = {x | x.b = p.b} := by
    refine Subset.antisymm (fun x hx ↦ hcol x hx p hp) fun x hx ↦ ?_
    by_contra hxF
    have hxc : (⟨p.b, x.n⟩ : Pt) = x := by rw [← show x.b = p.b from hx]
    have hfin := hFc.isOpen_compl.2 p.b ⟨x.n, show (⟨p.b, x.n⟩ : Pt) ∉ F by rwa [hxc]⟩
    have hFfin : F.Finite := by
      refine (hfin.image fun n ↦ (⟨p.b, n⟩ : Pt)).subset fun z hz ↦ ?_
      have hzc : (⟨p.b, z.n⟩ : Pt) = z := by rw [← hcol z hz p hp]
      exact ⟨z.n, fun h ↦ h (hzc.symm ▸ hz), hzc⟩
    have hop : ∀ a : Pt, IsOpen (F \ {a})ᶜ := fun a ↦ (hFfin.sdiff).isClosed.isOpen_compl
    obtain ⟨z, hz, hz₁, hz₂⟩ := hFi _ _ (hop p) (hop q) ⟨p, hp, fun h ↦ h.2 rfl⟩
      ⟨q, hq, fun h ↦ h.2 rfl⟩
    have h₁ : z = p := by_contra fun h ↦ hz₁ ⟨hz, h⟩
    have h₂ : z = q := by_contra fun h ↦ hz₂ ⟨hz, h⟩
    exact hpq (h₁.symm.trans h₂)
  rw [hfull]
  exact column_wd p.b Y hY f hf

private local instance : TopologicalSpace (SmythCarrier Pt) := smythTopology Pt

private def box (U : Set Pt) : Set (SmythCarrier Pt) := {K | K.val ⊆ U}

private theorem isOpen_box {U : Set Pt} (hU : IsOpen U) : IsOpen (box U) :=
  isOpen_generateFrom_of_mem ⟨U, hU, rfl⟩

private theorem exists_box {O : Set (SmythCarrier Pt)} (hO : IsOpen O) :
    ∀ K ∈ O, ∃ U, IsOpen U ∧ K ∈ box U ∧ box U ⊆ O := by
  change GenerateOpen {S : Set (SmythCarrier Pt) | ∃ U : Set Pt, IsOpen U ∧
    S = {K | K.val ⊆ U}} O at hO
  induction hO with
  | basic s hs =>
    obtain ⟨U, hU, rfl⟩ := hs
    exact fun K hK ↦ ⟨U, hU, hK, Subset.rfl⟩
  | univ => exact fun K _ ↦ ⟨univ, isOpen_univ, subset_univ _, subset_univ _⟩
  | inter s t _ _ ihs iht =>
    intro K hK
    obtain ⟨U, hU, hKU, hUs⟩ := ihs K hK.1
    obtain ⟨V, hV, hKV, hVt⟩ := iht K hK.2
    exact ⟨U ∩ V, hU.inter hV, subset_inter hKU hKV, fun L hL ↦
      ⟨hUs (Subset.trans hL inter_subset_left), hVt (Subset.trans hL inter_subset_right)⟩⟩
  | sUnion S _ ih =>
    rintro K ⟨s, hs, hK⟩
    obtain ⟨U, hU, hKU, hUs⟩ := ih s hs K hK
    exact ⟨U, hU, hKU, hUs.trans (subset_sUnion_of_mem hs)⟩

/-- The compact sets projecting onto the whole interval. -/
private def A : Set (SmythCarrier Pt) := {K | ∀ c : I, ∃ n, (⟨c, n⟩ : Pt) ∈ K.val}

private theorem isClosed_A : IsClosed A := by
  have : Aᶜ = ⋃ c : I, box (Pt.b ⁻¹' {c}ᶜ) := by
    ext K
    simp only [A, box, mem_compl_iff, mem_ofPred_eq, mem_iUnion, not_forall, not_exists]
    refine exists_congr fun c ↦ ⟨fun h p hp hpc ↦ h p.n ?_, fun h n hn ↦ h hn rfl⟩
    rw [← show p.b = c from hpc]
    exact hp
  exact ⟨this ▸ isOpen_iUnion fun c ↦ isOpen_box (isOpen_compl_singleton.preimage continuous_b)⟩

private theorem exists_mem_A {U : Set Pt} (hU : IsOpen U) (h : ∀ c : I, ∃ n, (⟨c, n⟩ : Pt) ∈ U) :
    ∃ K ∈ A, K.val ⊆ U := by
  choose n hn using h
  have hN : ∀ c : I, ∃ N : Set I, IsCompact N ∧ c ∈ interior N ∧
      N ⊆ {d : I | (⟨d, n c⟩ : Pt) ∈ U} := fun c ↦ exists_compact_subset (hU.1 (n c)) (hn c)
  choose N hNc hNi hNU using hN
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun c ↦ interior (N c))
    (fun _ ↦ isOpen_interior) fun c _ ↦ mem_iUnion.2 ⟨c, hNi c⟩
  set K : Set Pt := ⋃ c ∈ t, (fun d : I ↦ (⟨d, n c⟩ : Pt)) '' N c with hK
  have hsurj : ∀ d : I, ∃ m, (⟨d, m⟩ : Pt) ∈ K := by
    intro d
    obtain ⟨c, hc, hd⟩ := mem_iUnion₂.1 (ht (mem_univ d))
    exact ⟨n c, mem_iUnion₂.2 ⟨c, hc, mem_image_of_mem _ (interior_subset hd)⟩⟩
  have hKc : IsCompact K :=
    t.isCompact_biUnion fun c _ ↦ (hNc c).image (continuous_row (n c))
  have hKne : K.Nonempty := by
    obtain ⟨m, hm⟩ := hsurj 0
    exact ⟨_, hm⟩
  refine ⟨⟨K, hKne, hKc, isSaturated K⟩, hsurj, ?_⟩
  refine iUnion₂_subset fun c _ ↦ ?_
  rintro p ⟨d, hd, rfl⟩
  exact hNU c hd

private theorem isPreirreducible_A : IsPreirreducible A := by
  rintro O₁ O₂ h₁ h₂ ⟨K₁, hK₁, hO₁⟩ ⟨K₂, hK₂, hO₂⟩
  obtain ⟨U, hU, hKU, hUO⟩ := exists_box h₁ K₁ hO₁
  obtain ⟨V, hV, hKV, hVO⟩ := exists_box h₂ K₂ hO₂
  have : ∀ c : I, ∃ n, (⟨c, n⟩ : Pt) ∈ U ∩ V := by
    intro c
    obtain ⟨m, hm⟩ := hK₁ c
    obtain ⟨k, hk⟩ := hK₂ c
    have hfin := (hU.2 c ⟨m, hKU hm⟩).union (hV.2 c ⟨k, hKV hk⟩)
    obtain ⟨n, hn⟩ := hfin.exists_notMem
    rw [mem_union, not_or] at hn
    exact ⟨n, not_not.1 hn.1, not_not.1 hn.2⟩
  obtain ⟨K, hKA, hK⟩ := exists_mem_A (hU.inter hV) this
  exact ⟨K, hKA, hUO (Subset.trans hK inter_subset_left), hVO (Subset.trans hK inter_subset_right)⟩

/-- A compact set lies in finitely many rows and finitely many columns. -/
private theorem exists_rows_columns {G : Set Pt} (hG : IsCompact G) :
    ∃ (F : Finset ℕ) (E : Finset I), ∀ p ∈ G, p.n ∈ F ∨ p.b ∈ E := by
  classical
  by_contra h
  push Not at h
  have key : ∀ s : Finset Pt, (∀ x ∈ s, x ∈ G) →
      ∃ y, y ∈ G ∧ ∀ x ∈ s, x.b ≠ y.b ∧ x.n ≠ y.n := by
    intro s _
    obtain ⟨y, hy, hn, hb⟩ := h (s.image Pt.n) (s.image Pt.b)
    exact ⟨y, hy, fun x hx ↦ ⟨fun e ↦ hb (e ▸ Finset.mem_image_of_mem _ hx),
      fun e ↦ hn (e ▸ Finset.mem_image_of_mem _ hx)⟩⟩
  obtain ⟨g, hgG, hg⟩ := exists_seq_of_forall_finset_exists (fun p ↦ p ∈ G)
    (fun x y : Pt ↦ x.b ≠ y.b ∧ x.n ≠ y.n) key
  have hinj : ∀ i j, (g i).b = (g j).b ∨ (g i).n = (g j).n → i = j := by
    intro i j hij
    rcases lt_trichotomy i j with hlt | heq | hlt
    · exact (hij.elim (hg i j hlt).1 (hg i j hlt).2).elim
    · exact heq
    · exact (hij.elim (fun e ↦ (hg j i hlt).1 e.symm) fun e ↦ (hg j i hlt).2 e.symm).elim
  have hclosed : ∀ Z ⊆ range g, IsOpen Zᶜ := by
    intro Z hZ
    refine isOpen_compl_of _ (fun n ↦ ?_) fun c ↦ ?_
    · refine (Set.Subsingleton.finite fun x hx y hy ↦ ?_).isClosed
      obtain ⟨i, hi⟩ := hZ hx
      obtain ⟨j, hj⟩ := hZ hy
      have : i = j := hinj i j (Or.inr (by rw [hi, hj]))
      subst this
      exact congrArg Pt.b (hi.symm.trans hj)
    · refine Set.Subsingleton.finite fun x hx y hy ↦ ?_
      obtain ⟨i, hi⟩ := hZ hx
      obtain ⟨j, hj⟩ := hZ hy
      have : i = j := hinj i j (Or.inl (by rw [hi, hj]))
      subst this
      exact congrArg Pt.n (hi.symm.trans hj)
  have hrc : IsCompact (range g) := by
    refine hG.of_isClosed_subset ⟨hclosed _ Subset.rfl⟩ ?_
    rintro x ⟨i, rfl⟩
    exact hgG i
  obtain ⟨t, ht⟩ := hrc.elim_finite_subcover (fun i ↦ (range g \ {g i})ᶜ)
    (fun i ↦ hclosed _ sdiff_subset) (by
      rintro x ⟨j, rfl⟩
      exact mem_iUnion.2 ⟨j, fun h ↦ h.2 rfl⟩)
  obtain ⟨m, hm⟩ := t.exists_notMem
  obtain ⟨i, hi, hmi⟩ := mem_iUnion₂.1 (ht (mem_range_self m))
  refine hmi ⟨mem_range_self m, fun e ↦ hm ?_⟩
  have : m = i := hinj m i (Or.inl (by rw [show g m = g i from e]))
  exact this ▸ hi

/-- An irreducible family of members of `A` inside a compact set has its intersection in its
closure. -/
private theorem exists_generic {G : Set Pt} (hG : IsCompact G) (D : Set (SmythCarrier Pt))
    (hD : D.Nonempty) (hDA : D ⊆ A) (hDG : ∀ K ∈ D, K.val ⊆ G)
    (hirr : ∀ U V : Set Pt, IsOpen U → IsOpen V → (∃ K ∈ D, K.val ⊆ U) →
      (∃ K ∈ D, K.val ⊆ V) → ∃ K ∈ D, K.val ⊆ U ∩ V) :
    ∃ K₀ ∈ A, (∀ K ∈ D, K₀.val ⊆ K.val) ∧
      ∀ U : Set Pt, IsOpen U → K₀.val ⊆ U → ∃ K ∈ D, K.val ⊆ U := by
  classical
  obtain ⟨F, E, hFE⟩ := exists_rows_columns hG
  set K₀ : Set Pt := ⋂ K ∈ D, K.val with hK₀
  have hK₀sub : ∀ K ∈ D, K₀ ⊆ K.val := fun K hK ↦ biInter_subset_of_mem hK
  have hnot : ∀ p ∉ K₀, ∃ K ∈ D, p ∉ K.val := by
    intro p hp
    by_contra h
    push Not at h
    exact hp (mem_iInter₂.2 h)
  let Good : Set Pt → Prop := fun W ↦ IsOpen W ∧ ∃ K ∈ D, K.val ⊆ W
  have guniv : Good univ := by
    obtain ⟨K, hK⟩ := hD
    exact ⟨isOpen_univ, K, hK, subset_univ _⟩
  have ginter : ∀ V W, Good V → Good W → Good (V ∩ W) := fun V W hV hW ↦
    ⟨hV.1.inter hW.1, hirr V W hV.1 hW.1 hV.2 hW.2⟩
  have gfin : ∀ {α : Type} (t : Finset α) (W : α → Set Pt), (∀ a ∈ t, Good (W a)) →
      Good (⋂ a ∈ t, W a) := by
    intro α t W
    induction t using Finset.induction_on with
    | empty => exact fun _ ↦ by simpa using guniv
    | insert a s _ ih =>
      intro h
      rw [Finset.set_biInter_insert]
      exact ginter _ _ (h a (Finset.mem_insert_self _ _))
        (ih fun b hb ↦ h b (Finset.mem_insert_of_mem hb))
  have gpoint : ∀ p ∉ K₀, Good {p}ᶜ := by
    intro p hp
    obtain ⟨K, hK, hpK⟩ := hnot p hp
    exact ⟨isOpen_compl_point p, K, hK, fun x hx hxp ↦ hpK (hxp ▸ hx)⟩
  have hHc : ∀ K : SmythCarrier Pt, ∀ n, IsClosed {c : I | (⟨c, n⟩ : Pt) ∈ K.val} := by
    intro K n
    have : {c : I | (⟨c, n⟩ : Pt) ∈ K.val} = Pt.b '' (K.val ∩ {p | p.n = n}) := by
      ext c
      refine ⟨fun h ↦ ⟨⟨c, n⟩, ⟨h, rfl⟩, rfl⟩, ?_⟩
      rintro ⟨p, ⟨hp, hpn⟩, rfl⟩
      rw [← show p.n = n from hpn]
      exact hp
    rw [this]
    exact ((K.property.2.1.inter_right (isClosed_row n)).image continuous_b).isClosed
  have hH₀ : ∀ n, IsClosed {c : I | (⟨c, n⟩ : Pt) ∈ K₀} := by
    intro n
    have : {c : I | (⟨c, n⟩ : Pt) ∈ K₀} = ⋂ K ∈ D, {c : I | (⟨c, n⟩ : Pt) ∈ K.val} := by
      ext c
      simp [hK₀]
    rw [this]
    exact isClosed_biInter fun K _ ↦ hHc K n
  have hsurj : ∀ c : I, ∃ m, (⟨c, m⟩ : Pt) ∈ K₀ := by
    have hcl : IsClosed (⋃ n ∈ F, {c : I | (⟨c, n⟩ : Pt) ∈ K₀}) :=
      isClosed_biUnion_finset fun n _ ↦ hH₀ n
    have hsub : univ \ (E : Set I) ⊆ ⋃ n ∈ F, {c : I | (⟨c, n⟩ : Pt) ∈ K₀} := by
      rintro c ⟨-, hcE⟩
      by_contra h
      have hg := gfin F (fun n ↦ ({⟨c, n⟩}ᶜ : Set Pt))
        fun n hn ↦ gpoint _ fun hmem ↦ h (mem_iUnion₂.2 ⟨n, hn, hmem⟩)
      obtain ⟨-, K, hK, hKW⟩ := hg
      obtain ⟨m, hm⟩ := hDA hK c
      have hmF : m ∈ F := (hFE _ (hDG K hK hm)).resolve_right hcE
      exact mem_iInter₂.1 (hKW hm) m hmF rfl
    have hdense : Dense (univ \ (E : Set I)) := dense_univ.sdiff_finite E.finite_toSet
    intro c
    have := closure_minimal hsub hcl (hdense c)
    obtain ⟨n, -, hn⟩ := mem_iUnion₂.1 this
    exact ⟨n, hn⟩
  have hK₀c : IsCompact K₀ := by
    have : K₀ = (⋃ n ∈ F, (fun c : I ↦ (⟨c, n⟩ : Pt)) '' {c : I | (⟨c, n⟩ : Pt) ∈ K₀}) ∪
        ⋃ c ∈ E, K₀ ∩ {p | p.b = c} := by
      refine Subset.antisymm (fun p hp ↦ ?_) (union_subset ?_ ?_)
      · obtain ⟨K, hK⟩ := hD
        rcases hFE p (hDG K hK (hK₀sub K hK hp)) with h | h
        · exact Or.inl (mem_iUnion₂.2 ⟨p.n, h, p.b, hp, rfl⟩)
        · exact Or.inr (mem_iUnion₂.2 ⟨p.b, h, hp, rfl⟩)
      · refine iUnion₂_subset fun n _ ↦ ?_
        rintro p ⟨c, hc, rfl⟩
        exact hc
      · exact iUnion₂_subset fun c _ ↦ inter_subset_left
    rw [this]
    refine (F.isCompact_biUnion fun n _ ↦ (hH₀ n).isCompact.image (continuous_row n)).union
      (E.isCompact_biUnion fun c _ ↦ isCompact_of_column c _ fun p hp ↦ hp.2)
  have hne : K₀.Nonempty := by
    obtain ⟨m, hm⟩ := hsurj 0
    exact ⟨_, hm⟩
  refine ⟨⟨K₀, hne, hK₀c, isSaturated K₀⟩, hsurj, hK₀sub, fun U hU hKU ↦ ?_⟩
  have hrow : ∀ n, ∃ W, Good W ∧ ∀ p ∈ G, p.n = n → p ∈ W → p ∈ U := by
    intro n
    let Q : Set I := Pt.b '' ((G ∩ {p | p.n = n}) \ U)
    have hQ : IsCompact Q := ((hG.inter_right (isClosed_row n)).diff hU).image continuous_b
    have hQmem : ∀ c ∈ Q, (⟨c, n⟩ : Pt) ∉ U := by
      rintro c ⟨p, ⟨⟨-, hpn⟩, hpU⟩, rfl⟩
      rw [← show p.n = n from hpn]
      exact hpU
    have : ∃ W, Good W ∧ ∀ c ∈ Q, (⟨c, n⟩ : Pt) ∈ W → (⟨c, n⟩ : Pt) ∈ U := by
      refine hQ.induction_on
        (p := fun s ↦ ∃ W, Good W ∧ ∀ c ∈ s, (⟨c, n⟩ : Pt) ∈ W → (⟨c, n⟩ : Pt) ∈ U)
        ⟨univ, guniv, by simp⟩ (fun s t hst ⟨W, hW, h⟩ ↦ ⟨W, hW, fun c hc ↦ h c (hst hc)⟩)
        (fun s t ⟨V, hV, h⟩ ⟨W, hW, h'⟩ ↦ ⟨V ∩ W, ginter _ _ hV hW, fun c hc hcW ↦
          hc.elim (fun hc ↦ h c hc hcW.1) fun hc ↦ h' c hc hcW.2⟩) fun x hx ↦ ?_
      obtain ⟨K, hK, hxK⟩ := hnot ⟨x, n⟩ fun h ↦ hQmem x hx (hKU h)
      obtain ⟨N, hNc, hxN, hNK⟩ := exists_compact_subset (hHc K n).isOpen_compl hxK
      refine ⟨N, mem_nhdsWithin_of_mem_nhds (mem_interior_iff_mem_nhds.1 hxN),
        ((fun c : I ↦ (⟨c, n⟩ : Pt)) '' N)ᶜ, ⟨?_, K, hK, ?_⟩, fun c hc h ↦ ?_⟩
      · refine isOpen_compl_of _ (fun m ↦ ?_) fun c ↦ (finite_singleton n).subset ?_
        · by_cases hm : m = n
          · subst hm
            have : {c : I | (⟨c, m⟩ : Pt) ∈ (fun c : I ↦ (⟨c, m⟩ : Pt)) '' N} = N := by
              ext c
              simp
            rw [this]
            exact hNc.isClosed
          · have : {c : I | (⟨c, m⟩ : Pt) ∈ (fun c : I ↦ (⟨c, n⟩ : Pt)) '' N} = ∅ := by
              refine eq_empty_of_forall_notMem fun c ↦ ?_
              rintro ⟨d, -, hd⟩
              exact hm (congrArg Pt.n hd).symm
            rw [this]
            exact isClosed_empty
        · rintro m ⟨d, -, hd⟩
          exact (congrArg Pt.n hd).symm
      · rintro p hp ⟨c, hc, rfl⟩
        exact hNK hc hp
      · exact (h (mem_image_of_mem _ hc)).elim
    obtain ⟨W, hW, h⟩ := this
    refine ⟨W, hW, fun p hpG hpn hpW ↦ by_contra fun hpU ↦ ?_⟩
    have hpc : (⟨p.b, n⟩ : Pt) = p := by rw [← hpn]
    have hpQ : p.b ∈ Q := ⟨p, ⟨⟨hpG, hpn⟩, hpU⟩, rfl⟩
    exact hpU (hpc ▸ h p.b hpQ (hpc.symm ▸ hpW))
  have hcolumn : ∀ c : I, ∃ W, Good W ∧ ∀ p ∈ G, p.b = c → p ∈ W → p ∈ U := by
    intro c
    obtain ⟨m, hm⟩ := hsurj c
    have hfin := (hU.2 c ⟨m, hKU hm⟩).subset
      (show {k | (⟨c, k⟩ : Pt) ∈ G \ U} ⊆ {k | (⟨c, k⟩ : Pt) ∈ U}ᶜ from fun k hk ↦ hk.2)
    refine ⟨⋂ k ∈ hfin.toFinset, {⟨c, k⟩}ᶜ, gfin _ _ fun k hk ↦ gpoint _ fun h ↦ ?_,
      fun p hpG hpc hpW ↦ by_contra fun hpU ↦ ?_⟩
    · exact (hfin.mem_toFinset.1 hk).2 (hKU h)
    · have hp : (⟨c, p.n⟩ : Pt) = p := by rw [← hpc]
      have : p.n ∈ hfin.toFinset := by
        rw [hfin.mem_toFinset]
        change (⟨c, p.n⟩ : Pt) ∈ G \ U
        rw [hp]
        exact ⟨hpG, hpU⟩
      exact mem_iInter₂.1 hpW p.n this hp.symm
  choose Wr hWr hWr' using hrow
  choose Wc hWc hWc' using hcolumn
  obtain ⟨-, K, hK, hKW⟩ := ginter _ _ (gfin F Wr fun n _ ↦ hWr n) (gfin E Wc fun c _ ↦ hWc c)
  refine ⟨K, hK, fun p hp ↦ ?_⟩
  have hpG := hDG K hK hp
  rcases hFE p hpG with h | h
  · exact hWr' p.n p hpG rfl (mem_iInter₂.1 (hKW hp).1 p.n h)
  · exact hWc' p.b p hpG rfl (mem_iInter₂.1 (hKW hp).2 p.b h)

private theorem mem_open_of_subset {O : Set A} (hO : IsOpen O) {x y : A} (hx : x ∈ O)
    (h : y.val.val ⊆ x.val.val) : y ∈ O := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hO
  obtain ⟨U, -, hxU, hUW⟩ := exists_box hW _ hx
  exact hUW (Subset.trans h hxU)

private theorem isWellFiltered_A : IsWellFilteredSpace A := by
  intro ℱ V hne hV hcs hfil hinter
  by_contra hcon
  push Not at hcon
  obtain ⟨C, hC⟩ := hne
  have hCne : C.Nonempty := by
    rcases C.eq_empty_or_nonempty with h | h
    · exact absurd (h ▸ empty_subset V) (hcon C hC)
    · exact h
  set G : Set Pt := ⋃ K ∈ C, K.val.val with hGdef
  have hG : IsCompact G := by
    refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
    classical
    let W : Finset ι → Set A := fun t ↦ Subtype.val ⁻¹' box (⋃ i ∈ t, U i)
    have hW : ∀ t, IsOpen (W t) := fun t ↦
      (isOpen_box (isOpen_biUnion fun i _ ↦ hU i)).preimage continuous_subtypeVal
    have hCW : C ⊆ ⋃ t, W t := by
      intro K hK
      obtain ⟨t, ht⟩ := K.val.property.2.1.elim_finite_subcover U hU
        ((subset_biUnion_of_mem (u := fun K : A ↦ K.val.val) hK).trans hcov)
      exact mem_iUnion.2 ⟨t, ht⟩
    obtain ⟨s, hs⟩ := (hcs C hC).1.elim_finite_subcover W hW hCW
    refine ⟨s.biUnion id, iUnion₂_subset fun K hK p hp ↦ ?_⟩
    obtain ⟨t, ht, hKt⟩ := mem_iUnion₂.1 (hs hK)
    obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.1 (hKt hp)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_biUnion.2 ⟨t, ht, hi⟩, hpi⟩
  have hsubG : ∀ x ∈ C, x.val.val ⊆ G := fun x hx ↦
    subset_biUnion_of_mem (u := fun K : A ↦ K.val.val) hx
  let Z : Set (Set A) := {D | IsClosed D ∧ D ⊆ Vᶜ ∧ ∀ M ∈ ℱ, M ⊆ C → (D ∩ M).Nonempty}
  have hVZ : Vᶜ ∈ Z := by
    refine ⟨hV.isClosed_compl, Subset.rfl, fun M hM _ ↦ ?_⟩
    obtain ⟨x, hxM, hxV⟩ := not_subset.1 (hcon M hM)
    exact ⟨x, hxV, hxM⟩
  have hchain : ∀ c ⊆ Z, IsChain (· ⊆ ·) c → ∃ lb ∈ Z, ∀ s ∈ c, lb ⊆ s := by
    intro c hcZ hc
    rcases c.eq_empty_or_nonempty with rfl | hcne
    · exact ⟨Vᶜ, hVZ, by simp⟩
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun D hD ↦ (hcZ hD).1, ?_, fun M hM hMC ↦ ?_⟩,
      fun s hs ↦ sInter_subset_of_mem hs⟩
    · obtain ⟨D, hD⟩ := hcne
      exact (sInter_subset_of_mem hD).trans (hcZ hD).2.1
    have : Nonempty c := hcne.to_subtype
    have hdir : Directed (fun s t : Set A ↦ t ⊆ s) (Subtype.val : c → Set A) := by
      intro a b
      rcases hc.total a.property b.property with h | h
      · exact ⟨a, Subset.rfl, h⟩
      · exact ⟨b, h, Subset.rfl⟩
    have : IsTrans (Set A) (fun s t ↦ t ⊆ s) := ⟨fun _ _ _ h h' ↦ h'.trans h⟩
    have key := (hcs M hM).1.inter_iInter_nonempty (Subtype.val : c → Set A)
      (fun D ↦ (hcZ D.property).1) fun u ↦ by
        obtain ⟨z, hz⟩ := hdir.finset_le u
        obtain ⟨x, hxz, hxM⟩ := (hcZ z.property).2.2 M hM hMC
        exact ⟨x, hxM, mem_iInter₂.2 fun i hi ↦ hz i hi hxz⟩
    obtain ⟨x, hxM, hx⟩ := key
    refine ⟨x, mem_sInter.2 fun D hD ↦ ?_, hxM⟩
    exact mem_iInter.1 hx ⟨D, hD⟩
  obtain ⟨D, hD⟩ := zorn_superset Z hchain
  obtain ⟨hDc, hDV, hDm⟩ := hD.prop
  have hcommon : ∀ M₁ ∈ ℱ, ∀ M₂ ∈ ℱ, ∃ x ∈ D, x ∈ C ∧ x ∈ M₁ ∧ x ∈ M₂ := by
    intro M₁ h₁ M₂ h₂
    obtain ⟨M₃, h₃, hsub₃⟩ := hfil M₁ h₁ M₂ h₂
    obtain ⟨M₄, h₄, hsub₄⟩ := hfil M₃ h₃ C hC
    obtain ⟨x, hxD, hx⟩ := hDm M₄ h₄ (hsub₄.trans inter_subset_right)
    exact ⟨x, hxD, (hsub₄ hx).2, (hsub₃ (hsub₄ hx).1).1, (hsub₃ (hsub₄ hx).1).2⟩
  have hmin : ∀ O : Set A, IsOpen O → (∃ x ∈ D, x ∈ C ∧ x ∈ O) →
      ∃ M ∈ ℱ, M ⊆ C ∧ ∀ x ∈ D, x ∈ M → x ∈ O := by
    rintro O hO ⟨z, hzD, -, hzO⟩
    by_contra h
    push Not at h
    have hmem : D \ O ∈ Z := by
      refine ⟨hDc.sdiff hO, sdiff_subset.trans hDV, fun M hM hMC ↦ ?_⟩
      obtain ⟨x, hxD, hxM, hxO⟩ := h M hM hMC
      exact ⟨x, ⟨hxD, hxO⟩, hxM⟩
    exact (hD.le_of_le hmem sdiff_subset hzD).2 hzO
  set D' : Set (SmythCarrier Pt) := Subtype.val '' (D ∩ C) with hD'
  have hD'ne : D'.Nonempty := by
    obtain ⟨x, hxD, hxC, -⟩ := hcommon C hC C hC
    exact ⟨_, mem_image_of_mem _ ⟨hxD, hxC⟩⟩
  have hD'A : D' ⊆ A := by
    rintro K ⟨x, -, rfl⟩
    exact x.property
  have hD'G : ∀ K ∈ D', K.val ⊆ G := by
    rintro K ⟨x, hx, rfl⟩
    exact hsubG x hx.2
  have hirr : ∀ U W : Set Pt, IsOpen U → IsOpen W → (∃ K ∈ D', K.val ⊆ U) →
      (∃ K ∈ D', K.val ⊆ W) → ∃ K ∈ D', K.val ⊆ U ∩ W := by
    rintro U W hU hW ⟨_, ⟨x, hx, rfl⟩, hxU⟩ ⟨_, ⟨y, hy, rfl⟩, hyW⟩
    obtain ⟨M₁, h₁, -, hM₁⟩ := hmin (Subtype.val ⁻¹' box U)
      ((isOpen_box hU).preimage continuous_subtypeVal) ⟨x, hx.1, hx.2, hxU⟩
    obtain ⟨M₂, h₂, -, hM₂⟩ := hmin (Subtype.val ⁻¹' box W)
      ((isOpen_box hW).preimage continuous_subtypeVal) ⟨y, hy.1, hy.2, hyW⟩
    obtain ⟨z, hzD, hzC, hz₁, hz₂⟩ := hcommon M₁ h₁ M₂ h₂
    exact ⟨_, mem_image_of_mem _ ⟨hzD, hzC⟩, subset_inter (hM₁ z hzD hz₁) (hM₂ z hzD hz₂)⟩
  obtain ⟨K₀, hK₀A, hK₀sub, hK₀⟩ := exists_generic hG D' hD'ne hD'A hD'G hirr
  set k : A := ⟨K₀, hK₀A⟩ with hk
  have hkD : k ∈ D := by
    have hsub : Subtype.val '' (D ∩ C) ⊆ Subtype.val '' D := image_mono inter_subset_left
    have hkcl : k ∈ closure D := by
      rw [closure_subtype]
      refine closure_mono hsub (mem_closure_iff.2 fun O hO hkO ↦ ?_)
      obtain ⟨U, hU, hkU, hUO⟩ := exists_box hO _ hkO
      obtain ⟨K, hK, hKU⟩ := hK₀ U hU hkU
      exact ⟨K, hUO hKU, hK⟩
    rwa [hDc.closure_eq] at hkcl
  have hkℱ : k ∈ ⋂₀ ℱ := by
    refine mem_sInter.2 fun M hM ↦ ?_
    obtain ⟨M', hM', hsub⟩ := hfil M hM C hC
    refine (hsub.trans inter_subset_left : M' ⊆ M) ?_
    rw [(hcs M' hM').2]
    refine mem_sInter.2 fun O hO ↦ ?_
    obtain ⟨x, hxD, hxM⟩ := hDm M' hM' (hsub.trans inter_subset_right)
    have hxC : x ∈ C := (hsub hxM).2
    exact mem_open_of_subset hO.1 (hO.2 hxM) (hK₀sub _ (mem_image_of_mem _ ⟨hxD, hxC⟩))
  exact hDV hkD (hinter hkℱ)

/-- `A` with an added point which belongs to every nonempty open set. -/
private def Ext : Type := Option A

private def inc (x : A) : Ext := some x

private def star : Ext := (none : Option A)

private theorem inc_injective : Injective inc := Option.some_injective _

private theorem inc_ne_star (x : A) : inc x ≠ star := Option.some_ne_none x

private theorem eq_star_or_inc (z : Ext) : z = star ∨ ∃ x, z = inc x := by
  rcases (show Option A from z) with _ | x
  exacts [Or.inl rfl, Or.inr ⟨x, rfl⟩]

private instance : TopologicalSpace Ext where
  IsOpen O := O = ∅ ∨ (star ∈ O ∧ IsOpen (inc ⁻¹' O))
  isOpen_univ := Or.inr ⟨mem_univ _, isOpen_univ⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter _)
    rcases hV with rfl | hV
    · exact Or.inl (inter_empty _)
    exact Or.inr ⟨⟨hU.1, hV.1⟩, hU.2.inter hV.2⟩
  isOpen_sUnion S hS := by
    by_cases h : ∀ U ∈ S, U = ∅
    · exact Or.inl (sUnion_eq_empty.2 h)
    push Not at h
    obtain ⟨U, hU, hne⟩ := h
    refine Or.inr ⟨mem_sUnion_of_mem ((hS U hU).resolve_left hne.ne_empty).1 hU, ?_⟩
    rw [preimage_sUnion]
    refine isOpen_biUnion fun V hV ↦ ?_
    rcases hS V hV with rfl | h
    · simp
    · exact h.2

private theorem isOpen_ext {O : Set Ext} :
    IsOpen O ↔ O = ∅ ∨ (star ∈ O ∧ IsOpen (inc ⁻¹' O)) := Iff.rfl

private theorem isOpen_extend {V : Set A} (hV : IsOpen V) : IsOpen (insert star (inc '' V)) := by
  refine isOpen_ext.2 (Or.inr ⟨mem_insert _ _, ?_⟩)
  have : inc ⁻¹' insert star (inc '' V) = V := by
    ext x
    simp [inc_ne_star, inc_injective.eq_iff]
  rwa [this]

private theorem isClosedEmbedding_inc : IsClosedEmbedding inc := by
  have hc : Continuous inc := by
    refine continuous_def.2 fun O hO ↦ ?_
    rcases isOpen_ext.1 hO with rfl | h
    · simp
    · exact h.2
  refine ⟨⟨⟨?_⟩, inc_injective⟩, ⟨isOpen_ext.2 (Or.inr ⟨?_, ?_⟩)⟩⟩
  · refine le_antisymm (continuous_iff_le_induced.1 hc) fun V hV ↦ ?_
    refine isOpen_induced_iff.2 ⟨_, isOpen_extend hV, ?_⟩
    ext x
    simp [inc_ne_star, inc_injective.eq_iff]
  · rintro ⟨x, hx⟩
    exact inc_ne_star x hx
  · have : inc ⁻¹' (range inc)ᶜ = ∅ := by
      ext x
      simp
    rw [this]
    exact isOpen_empty

private theorem isWellFiltered_ext : IsWellFilteredSpace Ext := by
  intro ℱ U hne hU hcs hfil hinter
  by_cases hemp : ∅ ∈ ℱ
  · exact ⟨∅, hemp, empty_subset _⟩
  have hstar : ∀ K ∈ ℱ, star ∈ K := by
    intro K hK
    rw [(hcs K hK).2]
    refine mem_sInter.2 fun O hO ↦ ?_
    rcases isOpen_ext.1 hO.1 with rfl | h
    · exact absurd (subset_empty_iff.1 hO.2 ▸ hK) hemp
    · exact h.1
  rcases isOpen_ext.1 hU with rfl | ⟨hsU, hUo⟩
  · exact (hinter (mem_sInter.2 hstar)).elim
  have htr : ∀ K ∈ ℱ, IsCompact (inc ⁻¹' K) ∧ IsSaturatedSet (inc ⁻¹' K) := by
    intro K hK
    refine ⟨isClosedEmbedding_inc.isCompact_preimage (hcs K hK).1,
      Subset.antisymm (fun x hx ↦ mem_sInter.2 fun O hO ↦ hO.2 hx) fun x hx ↦ ?_⟩
    change inc x ∈ K
    rw [(hcs K hK).2]
    refine mem_sInter.2 fun O hO ↦ ?_
    rcases isOpen_ext.1 hO.1 with rfl | h
    · exact (hO.2 (hstar K hK)).elim
    · exact mem_sInter.1 hx _ ⟨h.2, preimage_mono hO.2⟩
  obtain ⟨M, ⟨K, hK, rfl⟩, hM⟩ := isWellFiltered_A ((fun K ↦ inc ⁻¹' K) '' ℱ) (inc ⁻¹' U)
    (hne.image _) hUo
    (by
      rintro M ⟨K, hK, rfl⟩
      exact htr K hK)
    (by
      rintro M₁ ⟨K₁, h₁, rfl⟩ M₂ ⟨K₂, h₂, rfl⟩
      obtain ⟨K₃, h₃, hsub⟩ := hfil K₁ h₁ K₂ h₂
      exact ⟨_, ⟨K₃, h₃, rfl⟩, preimage_mono hsub⟩)
    (fun x hx ↦ hinter (mem_sInter.2 fun K hK ↦ mem_sInter.1 hx _ ⟨K, hK, rfl⟩))
  refine ⟨K, hK, fun z hz ↦ ?_⟩
  rcases eq_star_or_inc z with rfl | ⟨x, rfl⟩
  · exact hsU
  · exact hM hz

open Classical in
private noncomputable def retr (K : SmythCarrier Pt) : Ext :=
  if h : K ∈ A then inc ⟨K, h⟩ else star

private theorem retr_of_mem (x : A) : retr x.val = inc x := dite_eq_left x.property

private theorem continuous_retr : Continuous retr := by
  refine continuous_def.2 fun O hO ↦ ?_
  rcases isOpen_ext.1 hO with rfl | ⟨hs, hO⟩
  · simp
  obtain ⟨W, hW, hWO⟩ := isOpen_induced_iff.1 hO
  have : retr ⁻¹' O = Aᶜ ∪ W := by
    ext K
    by_cases h : K ∈ A
    · have hmem : (⟨K, h⟩ : A) ∈ Subtype.val ⁻¹' W ↔ inc ⟨K, h⟩ ∈ O := by
        rw [hWO]
        rfl
      rw [mem_preimage, retr_of_mem ⟨K, h⟩, ← hmem]
      simp [h]
    · rw [mem_preimage, retr, dite_eq_right h]
      simp [h, hs]
  rw [this]
  exact isClosed_A.isOpen_compl.union hW

private theorem not_wd_A : ¬ IsWDSet A := by
  rintro ⟨-, h⟩
  obtain ⟨y, hy⟩ := h Ext isWellFiltered_ext retr continuous_retr
  have himage : retr '' A = range inc := by
    refine Subset.antisymm ?_ ?_
    · rintro z ⟨K, hK, rfl⟩
      exact ⟨⟨K, hK⟩, (retr_of_mem ⟨K, hK⟩).symm⟩
    · rintro z ⟨x, rfl⟩
      exact ⟨x.val, x.property, retr_of_mem x⟩
  rw [himage, isClosedEmbedding_inc.isClosed_range.closure_eq] at hy
  obtain ⟨a, rfl⟩ : y ∈ range inc := by
    rw [hy]
    exact subset_closure rfl
  obtain ⟨p, hp⟩ := a.val.property.1
  obtain ⟨K, hKA, hK⟩ := exists_mem_A (isOpen_compl_point p)
    fun _ ↦ ⟨p.n + 1, fun h ↦ Nat.succ_ne_self p.n (congrArg Pt.n h)⟩
  have hmem : inc ⟨K, hKA⟩ ∈ closure {inc a} := hy ▸ mem_range_self _
  have hO := isOpen_extend ((isOpen_box (isOpen_compl_point p)).preimage
    (continuous_subtypeVal (p := fun K ↦ K ∈ A)))
  obtain ⟨z, hz, rfl⟩ := mem_closure_iff.1 hmem _ hO
    (mem_insert_of_mem _ (mem_image_of_mem _ hK))
  rcases hz with hz | ⟨x, hx, hxa⟩
  · exact inc_ne_star a hz
  rw [inc_injective hxa] at hx
  exact hx hp rfl

/-- The Smyth power space of a well-filtered determined space need not be well-filtered
determined. -/
theorem disproved : ¬ XuZhaoSmythPowerOfWDIsWD := by
  intro h
  have hA : A.Nonempty := by
    obtain ⟨K, hK, -⟩ := exists_mem_A isOpen_univ fun _ ↦ ⟨0, mem_univ _⟩
    exact ⟨K, hK⟩
  exact not_wd_A ((h Pt isWDSpace_pt).2 A hA isClosed_A isPreirreducible_A)

end TopologyByExample.OpenProblems.TbeOp3869
