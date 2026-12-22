/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CompactChain
public import TopologyByExample.Operators.PathlessCircleCone
public import TopologyByExample.Spaces.CompactHausdorffBatch9LuzinCompactS
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Theorems.BetaPairs
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.LeafBundle004
public import TopologyByExample.Theorems.LeafBundle033
public import TopologyByExample.Spaces.SlalomCompactum

/-!
# Countable chains of pathless circle cones

Applying `CompactChain` to `PathlessCircleCone` over `FranklinCompact.Space`,
`CompactFranklinRajagopalan`, and `CompactFranklinRajagopalan × SlalomChain.Space` produces
three locally compact, non-compact, σ-compact, normal Hausdorff, connected, non-locally-connected,
totally path-disconnected, non-completely-normal spaces of cardinality continuum:

* `PathlessCircleConeChains.Franklin`: separable, sequential, not Fréchet–Urysohn (Row 5728).
* `PathlessCircleConeChains.Tower`: separable, not countably tight (Row 5626).
* `PathlessCircleConeChains.Slalom`: ccc, not separable, not countably tight (Row 5624).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal
open TopologyByExample.CompactChain TopologyByExample.PathlessCircleCone

namespace TopologyByExample.PathlessCircleConeChains

/-! ### Additional `CompactChain` transfer lemmas -/

private theorem chain_ccc {X : Type} [TopologicalSpace X]
    {a b : X} (hab : a ≠ b)
    (hX : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set (CompactChain.Space hab)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have hprod : ∀ S : Set (Set (ℕ × X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
    intro S hS hdisj
    have hsub (n : ℕ) : {s ∈ S | ∃ x : X, (n, x) ∈ s}.Countable := by
      let T : Set (Set X) := (fun s : Set (ℕ × X) ↦ {x : X | (n, x) ∈ s}) ''
        {s ∈ S | ∃ x : X, (n, x) ∈ s}
      have hT : T.Countable := by
        refine hX T ?_ ?_
        · rintro _ ⟨s, ⟨hsS, ⟨x, hx⟩⟩, rfl⟩
          exact ⟨(hS s hsS).1.preimage (continuous_const.prodMk continuous_id), ⟨x, hx⟩⟩
        · rintro _ ⟨s₁, ⟨hs₁, _⟩, rfl⟩ _ ⟨s₂, ⟨hs₂, _⟩, rfl⟩ hne
          change Disjoint {x : X | (n, x) ∈ s₁} {x : X | (n, x) ∈ s₂}
          rw [disjoint_left]
          intro x hx₁ hx₂
          exact hne (congrArg (fun s : Set (ℕ × X) ↦ {x : X | (n, x) ∈ s}) (by
            by_contra h12
            exact disjoint_left.mp (hdisj hs₁ hs₂ h12) hx₁ hx₂))
      have hinj : Set.InjOn (fun s : Set (ℕ × X) ↦ {x : X | (n, x) ∈ s})
          {s ∈ S | ∃ x : X, (n, x) ∈ s} := by
        rintro s₁ ⟨hs₁, ⟨x, hx⟩⟩ s₂ ⟨hs₂, _⟩ hEq
        by_contra h12
        have hx₂ : (n, x) ∈ s₂ := by
          dsimp only at hEq
          exact (Set.ext_iff.mp hEq x).mp hx
        exact disjoint_left.mp (hdisj hs₁ hs₂ h12) hx hx₂
      have : Countable T := hT.to_subtype
      let g : {s ∈ S | ∃ x : X, (n, x) ∈ s} → T :=
        fun s ↦ ⟨{x : X | (n, x) ∈ s.val}, ⟨s.val, s.property, rfl⟩⟩
      have hg : Function.Injective g := fun a b h ↦
        Subtype.ext (hinj a.property b.property (congrArg Subtype.val h))
      exact hg.countable.to_set
    have hcov : S ⊆ ⋃ n : ℕ, {s ∈ S | ∃ x : X, (n, x) ∈ s} := by
      intro s hs
      obtain ⟨⟨n, x⟩, hx⟩ := (hS s hs).2
      exact mem_iUnion.mpr ⟨n, hs, x, hx⟩
    exact (countable_iUnion hsub).mono hcov
  exact ccc_of_continuous_surjective (continuous_mkQ hab) (mkQ_surjective hab) hprod

private theorem chain_sequential {X : Type} [TopologicalSpace X] [SequentialSpace X]
    {a b : X} (hab : a ≠ b) : SequentialSpace (CompactChain.Space hab) := by
  have : SequentialSpace (ℕ × X) := sequential_prod_locallyCompact_left
  exact (isQuotientMap_mkQ hab).sequentialSpace

/-- If two closed sets meet in a single point `p₀` and neither admits a non-constant path,
then neither does their union. -/
private theorem joinedIn_union_singleton_inter {Y : Type} [TopologicalSpace Y]
    {A B : Set Y} {p₀ : Y} (hA_cl : IsClosed A) (hB_cl : IsClosed B) (hInter : A ∩ B = {p₀})
    (hp₀A : p₀ ∈ A) (hp₀B : p₀ ∈ B)
    (hA_tpd : ∀ x ∈ A, ∀ y ∈ A, JoinedIn A x y → x = y)
    (hB_tpd : ∀ x ∈ B, ∀ y ∈ B, JoinedIn B x y → x = y) :
    ∀ x ∈ A ∪ B, ∀ y ∈ A ∪ B, JoinedIn (A ∪ B) x y → x = y := by
  intro x hx y hy hxy
  open Classical in
  let rA : ↥(A ∪ B) → Y := fun z ↦ if z.val ∈ A then z.val else p₀
  have hrA : Continuous rA := by
    rw [continuous_iff_isClosed]
    intro F hF
    have hpre : rA ⁻¹' F =
        (Subtype.val ⁻¹' (A ∩ F)) ∪ (if p₀ ∈ F then Subtype.val ⁻¹' B else ∅) := by
      ext ⟨z, hz⟩
      by_cases hzA : z ∈ A
      · by_cases hzB : z ∈ B
        · have hzp : z = p₀ := mem_singleton_iff.mp (hInter ▸ ⟨hzA, hzB⟩)
          by_cases hpF : p₀ ∈ F <;> simp [rA, hp₀A, hpF, hzp]
        · simp only [mem_preimage, hzA, ↓reduceIte, preimage_inter, mem_union, mem_inter_iff,
            true_and, mem_ite_empty_right, hzB, and_false, or_false, rA]
      · have hzB : z ∈ B := hz.resolve_left hzA
        by_cases hpF : p₀ ∈ F <;> simp [rA, hzA, hzB, hpF]
    rw [hpre]
    refine (hA_cl.inter hF |>.preimage continuous_subtypeVal).union ?_
    split_ifs
    · exact hB_cl.preimage continuous_subtypeVal
    · exact isClosed_empty
  open Classical in
  let rB : ↥(A ∪ B) → Y := fun z ↦ if z.val ∈ B then z.val else p₀
  have hrB : Continuous rB := by
    rw [continuous_iff_isClosed]
    intro F hF
    have hpre : rB ⁻¹' F =
        (Subtype.val ⁻¹' (B ∩ F)) ∪ (if p₀ ∈ F then Subtype.val ⁻¹' A else ∅) := by
      ext ⟨z, hz⟩
      by_cases hzB : z ∈ B
      · by_cases hzA : z ∈ A
        · have hzp : z = p₀ := mem_singleton_iff.mp (hInter ▸ ⟨hzA, hzB⟩)
          by_cases hpF : p₀ ∈ F <;> simp [rB, hp₀B, hpF, hzp]
        · simp only [mem_preimage, hzB, ↓reduceIte, preimage_inter, mem_union, mem_inter_iff,
            true_and, mem_ite_empty_right, hzA, and_false, or_false, rB]
      · have hzA : z ∈ A := hz.resolve_right hzB
        by_cases hpF : p₀ ∈ F <;> simp [rB, hzA, hzB, hpF]
    rw [hpre]
    refine (hB_cl.inter hF |>.preimage continuous_subtypeVal).union ?_
    split_ifs
    · exact hA_cl.preimage continuous_subtypeVal
    · exact isClosed_empty
  let γ' := hxy.somePath
  have hγA : ∀ t, rA ⟨γ' t, hxy.somePath_mem t⟩ ∈ A := fun t ↦ by
    dsimp only [rA]; split_ifs with h <;> [exact h; exact hp₀A]
  have hγB : ∀ t, rB ⟨γ' t, hxy.somePath_mem t⟩ ∈ B := fun t ↦ by
    dsimp only [rB]; split_ifs with h <;> [exact h; exact hp₀B]
  have hpathA : JoinedIn A (rA ⟨x, hx⟩) (rA ⟨y, hy⟩) :=
    ⟨{ toFun := fun t ↦ rA ⟨γ' t, hxy.somePath_mem t⟩
       continuous_toFun := hrA.comp (γ'.continuous.subtype_mk _)
       source' := by simp only [Path.source, γ']
       target' := by simp [γ'] }, hγA⟩
  have hpathB : JoinedIn B (rB ⟨x, hx⟩) (rB ⟨y, hy⟩) :=
    ⟨{ toFun := fun t ↦ rB ⟨γ' t, hxy.somePath_mem t⟩
       continuous_toFun := hrB.comp (γ'.continuous.subtype_mk _)
       source' := by simp only [Path.source, γ']
       target' := by simp [γ'] }, hγB⟩
  have hxA' : rA ⟨x, hx⟩ ∈ A := by simpa only [Path.source] using hγA 0
  have hyA' : rA ⟨y, hy⟩ ∈ A := by simpa only [Path.target] using hγA 1
  have hxB' : rB ⟨x, hx⟩ ∈ B := by simpa only [Path.source] using hγB 0
  have hyB' : rB ⟨y, hy⟩ ∈ B := by simpa [γ'] using hγB 1
  have heqA := hA_tpd _ hxA' _ hyA' hpathA
  have heqB := hB_tpd _ hxB' _ hyB' hpathB
  rcases hx with hxA | hxB <;> rcases hy with hyA | hyB
  · simpa [rA, hxA, hyA] using heqA
  · by_cases hyA : y ∈ A
    · simpa [rA, hxA, hyA] using heqA
    · by_cases hxB : x ∈ B
      · simpa [rB, hxB, hyB] using heqB
      · have hxp : x = p₀ := by simpa [rA, hxA, hyA] using heqA
        have hyp : p₀ = y := by simpa [rB, hxB, hyB] using heqB
        exact hxp.trans hyp
  · by_cases hxA : x ∈ A
    · simpa [rA, hxA, hyA] using heqA
    · by_cases hyB : y ∈ B
      · simpa [rB, hxB, hyB] using heqB
      · have hxp : p₀ = y := by simpa [rA, hxA, hyA] using heqA
        have hyp : x = p₀ := by simpa [rB, hxB, hyB] using heqB
        exact hyp.trans hxp
  · simpa [rB, hxB, hyB] using heqB

private theorem chain_totallyPathDisconnected {X : Type} [TopologicalSpace X]
    [TotallyPathDisconnectedSpace X] {a b : X} (hab : a ≠ b) :
    TotallyPathDisconnectedSpace (CompactChain.Space hab) := by
  constructor
  intro u v huv
  let γ := huv.somePath
  have hcomp : IsCompact (range γ) := isCompact_range γ.continuous
  let V (n : ℕ) : Set (CompactChain.Space hab) :=
    {q | ∃ p : ℕ × X, mkQ hab p = q ∧ (p.1 < n ∨ (p.1 = n ∧ p.2 ≠ b))}
  have hV_open (n : ℕ) : IsOpen (V n) := by
    rw [CompactChain.isOpen_iff]
    intro k
    have hpre : CompactChain.link hab k ⁻¹' V n =
        if k < n then Set.univ else if k = n then {b}ᶜ else ∅ := by
      ext x
      simp only [mem_preimage, V, mem_ofPred_eq]
      split_ifs with h1 h2
      · simp only [mem_univ, iff_true]
        exact ⟨(k, x), rfl, Or.inl h1⟩
      · subst h2
        simp only [mem_compl_iff, mem_singleton_iff]
        constructor
        · rintro ⟨⟨m, y⟩, hmq, hlt | ⟨rfl, hyb⟩⟩
          · change mkQ hab (m, y) = mkQ hab (k, x) at hmq
            rw [CompactChain.mkQ_eq_iff] at hmq
            rcases hmq with h | ⟨hy, hm, hx⟩ | ⟨hx, hm, hy⟩
            · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; omega
            · dsimp only at hx; exact hx ▸ hab
            · omega
          · change mkQ hab (m, y) = mkQ hab (m, x) at hmq
            rw [CompactChain.mkQ_eq_iff] at hmq
            rcases hmq with h | ⟨hy, hm, _⟩ | ⟨_, hm, _⟩
            · obtain ⟨_, rfl⟩ := Prod.mk.inj h; exact hyb
            · omega
            · omega
        · intro hxb
          exact ⟨(k, x), rfl, Or.inr ⟨rfl, hxb⟩⟩
      · simp only [mem_empty_iff_false, iff_false, not_exists, not_and]
        rintro ⟨m, y⟩ hmq (hlt | ⟨rfl, hyb⟩)
        · change mkQ hab (m, y) = mkQ hab (k, x) at hmq
          rw [CompactChain.mkQ_eq_iff] at hmq
          rcases hmq with h | ⟨_, hm, _⟩ | ⟨_, hm, _⟩
          · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; omega
          · omega
          · omega
        · change mkQ hab (m, y) = mkQ hab (k, x) at hmq
          rw [CompactChain.mkQ_eq_iff] at hmq
          rcases hmq with h | ⟨hy, hm, _⟩ | ⟨_, hm, _⟩
          · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; omega
          · exact hyb hy
          · omega
    rw [hpre]
    split_ifs
    · exact isOpen_univ
    · exact isClosed_singleton.isOpen_compl
    · exact isOpen_empty
  have hcov : range γ ⊆ ⋃ n : ℕ, V n := by
    rintro _ ⟨t, rfl⟩
    obtain ⟨⟨n, x⟩, hnx⟩ := mkQ_surjective hab (γ t)
    exact mem_iUnion.mpr ⟨n + 1, (n, x), hnx, Or.inl (Nat.lt_succ_self n)⟩
  obtain ⟨s, hs⟩ := hcomp.elim_finite_subcover V hV_open hcov
  let N := s.sup id + 1
  have hsubN : range γ ⊆ ⋃ k ≤ N, range (CompactChain.link hab k) := by
    intro q hq
    obtain ⟨n, hn, ⟨p, rfl, hp⟩⟩ := mem_iUnion₂.mp (hs hq)
    have hle : p.1 ≤ N := by
      have hnle : n ≤ s.sup id := Finset.le_sup (f := id) hn
      rcases hp with h | ⟨h, _⟩ <;> omega
    exact mem_iUnion₂.mpr ⟨p.1, hle, p.2, rfl⟩
  have hlink_tpd (k : ℕ) : ∀ x ∈ range (CompactChain.link hab k),
      ∀ y ∈ range (CompactChain.link hab k),
        JoinedIn (range (CompactChain.link hab k)) x y → x = y := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
    have hind := (isClosedEmbedding_link hab k).isEmbedding
    let γ' : Path x y :=
      { toFun := fun t ↦ (hxy.somePath_mem t).choose
        continuous_toFun := by
          rw [hind.isInducing.continuous_iff]
          simpa only [Function.comp_def, fun t ↦ (hxy.somePath_mem t).choose_spec] using
            hxy.somePath.continuous
        source' := hind.injective (by
          rw [(hxy.somePath_mem 0).choose_spec, hxy.somePath.source])
        target' := hind.injective (by
          rw [(hxy.somePath_mem 1).choose_spec, hxy.somePath.target]) }
    exact congrArg (CompactChain.link hab k)
      (TotallyPathDisconnectedSpace.eq_of_joined x y ⟨γ'⟩)
  have htpd : ∀ M : ℕ, ∀ x ∈ ⋃ k ≤ M, range (CompactChain.link hab k),
      ∀ y ∈ ⋃ k ≤ M, range (CompactChain.link hab k),
        JoinedIn (⋃ k ≤ M, range (CompactChain.link hab k)) x y → x = y := by
    intro M
    induction M with
    | zero =>
      have h0 : (⋃ k ≤ 0, range (CompactChain.link hab k)) = range (CompactChain.link hab 0) := by
        ext q; simp only [nonpos_iff_eq_zero, iUnion_iUnion_eq_left, mem_range]
      rw [h0]
      exact hlink_tpd 0
    | succ m ih =>
      let A := ⋃ k ≤ m, range (CompactChain.link hab k)
      let B := range (CompactChain.link hab (m + 1))
      have hAB : (⋃ k ≤ m + 1, range (CompactChain.link hab k)) = A ∪ B := by
        ext q; simp only [mem_iUnion, mem_union, A, B]
        constructor
        · rintro ⟨k, hk, hq⟩
          rcases Nat.le_succ_iff.mp hk with h | rfl
          · exact Or.inl ⟨k, h, hq⟩
          · exact Or.inr hq
        · rintro (⟨k, hk, hq⟩ | hq)
          · exact ⟨k, Nat.le_succ_of_le hk, hq⟩
          · exact ⟨m + 1, le_rfl, hq⟩
      have hA_cl : IsClosed A :=
        (finite_le_nat m).isClosed_biUnion fun k _ ↦ (isClosedEmbedding_link hab k).isClosed_range
      have hB_cl : IsClosed B := (isClosedEmbedding_link hab (m + 1)).isClosed_range
      let p₀ : CompactChain.Space hab := CompactChain.link hab (m + 1) a
      have hInter : A ∩ B = {p₀} := by
        ext q
        constructor
        · rintro ⟨hA_mem, x₂, hx₂⟩
          obtain ⟨k, hk, x₁, rfl⟩ := mem_iUnion₂.mp hA_mem
          have heq := (CompactChain.mkQ_eq_iff hab).mp hx₂.symm
          rcases heq with h | ⟨hx₁b, hm, hx₂a⟩ | ⟨_, hm, _⟩
          · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; omega
          · simp only [mem_singleton_iff, p₀]
            rw [← hx₂]
            exact congrArg (link hab (m + 1)) hx₂a
          · omega
        · rintro rfl
          exact ⟨mem_iUnion₂.mpr ⟨m, le_rfl, b, link_glue hab m⟩, ⟨a, rfl⟩⟩
      rw [hAB]
      exact joinedIn_union_singleton_inter hA_cl hB_cl hInter
        (mem_iUnion₂.mpr ⟨m, le_rfl, b, link_glue hab m⟩) ⟨a, rfl⟩ ih (hlink_tpd (m + 1))
  exact htpd N u (hsubN ⟨0, γ.source⟩) v (hsubN ⟨1, γ.target⟩) ⟨γ, fun t ↦ hsubN ⟨t, rfl⟩⟩

private theorem locallyConnected_of_isOpenEmbedding {A B : Type}
    [TopologicalSpace A] [TopologicalSpace B] [LocallyConnectedSpace B]
    {f : A → B} (hf : IsOpenEmbedding f) : LocallyConnectedSpace A := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro p U hU
  obtain ⟨V, hVsub, hVopen, hVp, hVconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace B) (f p) (f '' U) (hf.isOpenMap.image_mem_nhds hU)
  refine ⟨f ⁻¹' V, ?_, hVopen.preimage hf.continuous, hVp, ?_⟩
  · intro q hq
    obtain ⟨r, hrU, hrq⟩ := hVsub hq
    exact hf.injective hrq ▸ hrU
  · refine ⟨⟨p, hVp⟩, hf.isEmbedding.isInducing.isPreconnected_image.mp ?_⟩
    rw [image_preimage_eq_inter_range, inter_eq_left.mpr (hVsub.trans (image_subset_range _ _))]
    exact hVconn.isPreconnected

private theorem chain_not_locallyConnected {X : Type} [TopologicalSpace X] [T1Space X]
    {a b : X} (hab : a ≠ b) (hnlc : ¬LocallyConnectedSpace {x : X // x ≠ a ∧ x ≠ b}) :
    ¬LocallyConnectedSpace (CompactChain.Space hab) := by
  intro _
  exact hnlc (locallyConnected_of_isOpenEmbedding (isOpenEmbedding_link_compl hab))

private theorem chain_not_separable {X : Type} [TopologicalSpace X] [T1Space X]
    {a b : X} (hab : a ≠ b) (hns : ¬SeparableSpace {x : X // x ≠ a ∧ x ≠ b}) :
    ¬SeparableSpace (CompactChain.Space hab) := by
  intro _
  exact hns (isOpenEmbedding_link_compl hab).separableSpace

private theorem discrete_of_locallyConnected_zeroDimensional {X : Type} [TopologicalSpace X]
    [T1Space X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] : DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  have hcomp : connectedComponent x = {x} := by
    ext y
    constructor
    · intro hy
      by_contra hne
      obtain ⟨U, hUclop, hxU, hUsub⟩ := exists_isClopen_mem_of_isOpen
        (isClosed_singleton (x := y)).isOpen_compl (Ne.symm hne)
      have hsub : connectedComponent x ⊆ U := by
        rcases isPreconnected_iff_subset_of_disjoint_closed.mp
            isConnected_connectedComponent.isPreconnected U Uᶜ hUclop.isClosed
            hUclop.isOpen.isClosed_compl (fun z _ ↦ em (z ∈ U))
            (by rw [inter_compl_self, inter_empty]) with h | h
        · exact h
        · exact absurd hxU (h mem_connectedComponent)
      exact hUsub (hsub hy) rfl
    · rintro rfl
      exact mem_connectedComponent
  rw [← hcomp]
  exact isOpen_connectedComponent

private theorem countablyTight_of_discrete {X : Type} [TopologicalSpace X] [DiscreteTopology X] :
    CountablyTightSpace X := by
  refine ⟨fun S x hx ↦ ?_⟩
  have hxS : x ∈ S := by rwa [closure_eq_iff_isClosed.mpr (isClosed_discrete S)] at hx
  exact ⟨{x}, singleton_subset_iff.mpr hxS, countable_singleton x, subset_closure rfl⟩

private theorem countablyTight_of_firstCountable {X : Type} [TopologicalSpace X]
    [FirstCountableTopology X] : CountablyTightSpace X := by
  refine ⟨fun S x hx ↦ ?_⟩
  obtain ⟨u, huS, hux⟩ := mem_closure_iff_seq_limit.mp hx
  exact ⟨range u, range_subset_iff.mpr huS, countable_range u,
    mem_closure_of_tendsto hux (Filter.Eventually.of_forall fun n ↦ mem_range_self n)⟩

private theorem countablyTight_of_isInducing {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    [CountablyTightSpace B] {f : A → B} (hf : IsInducing f) : CountablyTightSpace A := by
  refine ⟨fun S x hx ↦ ?_⟩
  have hfx : f x ∈ closure (f '' S) := by
    rw [hf.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨D, hDS, hDc, hfxD⟩ := CountablyTightSpace.out (f '' S) (f x) hfx
  classical
  let pick : D → A := fun d ↦ (hDS d.property).choose
  let C : Set A := range pick
  have hCS : C ⊆ S := by
    rintro _ ⟨d, rfl⟩
    exact (hDS d.property).choose_spec.1
  have hCc : C.Countable := by
    have : Countable D := hDc.to_subtype
    exact countable_range pick
  have hCD : f '' C = D := by
    ext y
    constructor
    · rintro ⟨_, ⟨d, rfl⟩, rfl⟩
      rw [(hDS d.property).choose_spec.2]
      exact d.property
    · intro hy
      exact ⟨pick ⟨y, hy⟩, ⟨⟨y, hy⟩, rfl⟩, (hDS hy).choose_spec.2⟩
  refine ⟨C, hCS, hCc, ?_⟩
  rw [hf.closure_eq_preimage_closure_image, mem_preimage, hCD]
  exact hfxD

private theorem not_perfectlyNormal_of_compact_t2_not_countablyTight {X : Type}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] (h : ¬CountablyTightSpace X) :
    ¬PerfectlyNormalSpace X := by
  intro _
  apply h
  have : FirstCountableTopology X := by
    constructor
    intro x
    obtain ⟨U, hUopen, hUeq⟩ :=
      (PerfectlyNormalSpace.closed_gdelta (isClosed_singleton (x := x))).eq_iInter_nat
    have hstep : ∀ V : Set X, IsOpen V → x ∈ V →
        ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ closure W ⊆ V := by
      intro V hVo hxV
      obtain ⟨W, Z, hWo, hZo, hxW, hVcZ, hdisj⟩ :=
        normal_separation isClosed_singleton hVo.isClosed_compl
          (disjoint_singleton_left.mpr (not_not.mpr hxV))
      refine ⟨W, hWo, hxW rfl, ?_⟩
      exact (hZo.isClosed_compl.closure_subset_iff.mpr hdisj.subset_compl_right).trans
        (compl_subset_comm.mp hVcZ)
    have hseq : ∃ W : ℕ → Set X, (∀ n, IsOpen (W n) ∧ x ∈ W n ∧ closure (W n) ⊆ U n) ∧
        ∀ n, closure (W (n + 1)) ⊆ W n := by
      have h0 := hstep (U 0) (hUopen 0) (by
        have hxU : x ∈ ⋂ n, U n := hUeq ▸ mem_singleton x
        exact mem_iInter.mp hxU 0)
      let step (n : ℕ) (prev : {W : Set X // IsOpen W ∧ x ∈ W ∧ closure W ⊆ U n}) :
          {W : Set X // (IsOpen W ∧ x ∈ W ∧ closure W ⊆ U (n + 1)) ∧ closure W ⊆ prev.val} :=
        let hn := hstep (prev.val ∩ U (n + 1)) (prev.property.1.inter (hUopen (n + 1)))
          ⟨prev.property.2.1, mem_iInter.mp (hUeq ▸ mem_singleton x) (n + 1)⟩
        ⟨hn.choose, ⟨hn.choose_spec.1, hn.choose_spec.2.1,
          hn.choose_spec.2.2.trans inter_subset_right⟩,
          hn.choose_spec.2.2.trans inter_subset_left⟩
      let build : (n : ℕ) → {W : Set X // IsOpen W ∧ x ∈ W ∧ closure W ⊆ U n} :=
        Nat.rec ⟨h0.choose, h0.choose_spec⟩ fun n prev ↦
          ⟨(step n prev).val, (step n prev).property.1⟩
      exact ⟨fun n ↦ (build n).val, fun n ↦ (build n).property,
        fun n ↦ (step n (build n)).property.2⟩
    obtain ⟨W, hW, hWstep⟩ := hseq
    have hbasis : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) W := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦
        Filter.mem_of_superset ((hW n).1.mem_nhds (hW n).2.1) hn⟩⟩
      obtain ⟨V, hVs, hVo, hxV⟩ := mem_nhds_iff.mp hs
      have hinter : (⋂ n, closure (W n) ∩ Vᶜ) = ∅ := by
        ext y
        simp only [mem_iInter, mem_inter_iff, mem_compl_iff, mem_empty_iff_false, iff_false,
          not_forall]
        by_cases hy : y = x
        · subst hy; exact ⟨0, fun h ↦ h.2 hxV⟩
        · have hnot : y ∉ ⋂ n, U n := by rw [← hUeq]; exact hy
          obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hnot)
          exact ⟨n, fun h ↦ hn ((hW n).2.2 h.1)⟩
      have hne_fin : ∃ n : ℕ, closure (W n) ∩ Vᶜ = ∅ := by
        by_contra! hne
        have hanti : Antitone (fun n ↦ closure (W n) ∩ Vᶜ) :=
          antitone_nat_of_succ_le fun n ↦
            inter_subset_inter_left _ ((hWstep n).trans subset_closure)
        have hnonempty : (⋂ n, closure (W n) ∩ Vᶜ).Nonempty :=
          IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
            (fun n ↦ closure (W n) ∩ Vᶜ) (fun n ↦ hanti (Nat.le_succ n)) hne
            (isClosed_closure.inter hVo.isClosed_compl).isCompact
            (fun n ↦ isClosed_closure.inter hVo.isClosed_compl)
        rw [hinter] at hnonempty
        exact not_nonempty_empty hnonempty
      obtain ⟨n, hn⟩ := hne_fin
      refine ⟨n, trivial, fun y hy ↦ hVs ?_⟩
      by_contra hyV
      have : y ∈ closure (W n) ∩ Vᶜ := ⟨subset_closure hy, hyV⟩
      rw [hn] at this
      exact this
    exact hbasis.isCountablyGenerated
  exact countablyTight_of_firstCountable

private theorem not_locallyConnected_cone_compl {X : Type} [TopologicalSpace X] [Nonempty X]
    (hnlc : ¬LocallyConnectedSpace X) (x₀ : X) :
    ¬LocallyConnectedSpace
      {z : PathlessCircleCone.Space X // z ≠ PathlessCircleCone.apex ∧
        z ≠ PathlessCircleCone.base x₀} := by
  intro hlc
  obtain ⟨p₂, hp₂t, hp₂f⟩ : ∃ p : PathlessCircleHeight, p ≠ tip ∧ p ≠ foot := by
    by_contra! h
    have hcard : #PathlessCircleHeight ≤ 2 := by
      have hsub : (Set.univ : Set PathlessCircleHeight) ⊆ {tip, foot} := fun p _ ↦ by
        by_cases ht : p = tip
        · exact Or.inl ht
        · exact Or.inr (h p ht)
      calc #PathlessCircleHeight = #(Set.univ : Set PathlessCircleHeight) := mk_univ.symm
        _ ≤ #({tip, foot} : Set PathlessCircleHeight) := mk_le_mk_of_subset hsub
        _ ≤ 2 := by
          calc #({tip, foot} : Set PathlessCircleHeight)
              ≤ #({foot} : Set PathlessCircleHeight) + 1 := Cardinal.mk_insert_le
            _ = 2 := by rw [Cardinal.mk_singleton]; norm_num
    rw [Pathless.Stage.card Pathless.continuum] at hcard
    exact (lt_of_lt_of_le (by norm_num : (2 : Cardinal) < ℵ₀) aleph0_le_continuum).not_ge hcard
  let P2 := ↥(({tip, foot} : Set PathlessCircleHeight)ᶜ)
  have hP2_ne : Nonempty P2 := ⟨⟨p₂, fun h ↦ h.elim hp₂t hp₂f⟩⟩
  let f : X × P2 → {z : PathlessCircleCone.Space X // z ≠ PathlessCircleCone.apex ∧
      z ≠ PathlessCircleCone.base x₀} :=
    fun z ↦ ⟨Collapse.mk (fibre X) (z.1, z.2.val),
      ⟨fun h ↦ z.2.property (Or.inl (Collapse.mem_of_mk_eq_mk_of_mem h rfl)),
       fun h ↦ z.2.property (Or.inr (by simpa [height_mk, base] using congrArg height h))⟩⟩
  have hf_open : IsOpenEmbedding f := by
    let g : X × P2 → X × Puncture := fun z ↦ (z.1, ⟨z.2.val, fun h ↦ z.2.property (Or.inl h)⟩)
    have hg_open : IsOpenEmbedding g := by
      change IsOpenEmbedding
        (Prod.map id (fun p : P2 ↦ (⟨p.val, fun h ↦ p.property (Or.inl h)⟩ : Puncture)))
      refine IsOpenEmbedding.prodMap IsOpenEmbedding.id ?_
      refine ⟨IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
        IsEmbedding.subtypeVal, ?_⟩
      have hr : range (fun p : P2 ↦ (⟨p.val, fun h ↦ p.property (Or.inl h)⟩ : Puncture)) =
          {p : Puncture | p.val ≠ foot} := by
        ext ⟨p, hp⟩
        simp only [mem_range, Subtype.mk.injEq, mem_ofPred_eq]
        exact ⟨fun ⟨q, hq⟩ ↦ hq ▸ fun hf ↦ q.property (Or.inr hf),
          fun hne ↦ ⟨⟨p, fun h ↦ h.elim hp hne⟩, rfl⟩⟩
      rw [hr]
      exact (isClosed_singleton (x := foot)).isOpen_compl.preimage continuous_subtypeVal
    have hcomp : Subtype.val ∘ f =
        (fun z : X × Puncture ↦ Collapse.mk (fibre X) (z.1, z.2.val)) ∘ g := rfl
    have h1 : IsOpenEmbedding (Subtype.val ∘ f) := by
      rw [hcomp]; exact PathlessCircleCone.puncture.comp hg_open
    refine ⟨IsEmbedding.of_comp (h1.continuous.subtype_mk _) continuous_subtypeVal
      h1.isEmbedding, ?_⟩
    have hr : range f = Subtype.val ⁻¹' range (Subtype.val ∘ f) := by
      ext z
      exact ⟨fun ⟨w, hw⟩ ↦ ⟨w, congrArg Subtype.val hw⟩,
        fun ⟨w, hw⟩ ↦ ⟨w, Subtype.ext hw⟩⟩
    rw [hr]
    exact h1.isOpen_range.preimage continuous_subtypeVal
  have : LocallyConnectedSpace (X × P2) :=
    locallyConnected_of_isOpenEmbedding hf_open
  exact hnlc ((isOpenMap_fst.isQuotientMap continuous_fst
    (fun x ↦ ⟨(x, Classical.arbitrary P2), rfl⟩)).locallyConnectedSpace)

private theorem not_separable_cone_compl {X : Type} [TopologicalSpace X] [Nonempty X]
    (hns : ¬SeparableSpace X) (x₀ : X) :
    ¬SeparableSpace
      {z : PathlessCircleCone.Space X // z ≠ PathlessCircleCone.apex ∧
        z ≠ PathlessCircleCone.base x₀} := by
  intro _
  obtain ⟨p₂, hp₂t, hp₂f⟩ : ∃ p : PathlessCircleHeight, p ≠ tip ∧ p ≠ foot := by
    by_contra! h
    have hcard : #PathlessCircleHeight ≤ 2 := by
      have hsub : (Set.univ : Set PathlessCircleHeight) ⊆ {tip, foot} := fun p _ ↦ by
        by_cases ht : p = tip
        · exact Or.inl ht
        · exact Or.inr (h p ht)
      calc #PathlessCircleHeight = #(Set.univ : Set PathlessCircleHeight) := mk_univ.symm
        _ ≤ #({tip, foot} : Set PathlessCircleHeight) := mk_le_mk_of_subset hsub
        _ ≤ 2 := by
          calc #({tip, foot} : Set PathlessCircleHeight)
              ≤ #({foot} : Set PathlessCircleHeight) + 1 := Cardinal.mk_insert_le
            _ = 2 := by rw [Cardinal.mk_singleton]; norm_num
    rw [Pathless.Stage.card Pathless.continuum] at hcard
    exact (lt_of_lt_of_le (by norm_num : (2 : Cardinal) < ℵ₀) aleph0_le_continuum).not_ge hcard
  let P2 := ↥(({tip, foot} : Set PathlessCircleHeight)ᶜ)
  have hP2_ne : Nonempty P2 := ⟨⟨p₂, fun h ↦ h.elim hp₂t hp₂f⟩⟩
  let f : X × P2 → {z : PathlessCircleCone.Space X // z ≠ PathlessCircleCone.apex ∧
      z ≠ PathlessCircleCone.base x₀} :=
    fun z ↦ ⟨Collapse.mk (fibre X) (z.1, z.2.val),
      ⟨fun h ↦ z.2.property (Or.inl (Collapse.mem_of_mk_eq_mk_of_mem h rfl)),
       fun h ↦ z.2.property (Or.inr (by simpa [height_mk, base] using congrArg height h))⟩⟩
  have hf_open : IsOpenEmbedding f := by
    let g : X × P2 → X × Puncture := fun z ↦ (z.1, ⟨z.2.val, fun h ↦ z.2.property (Or.inl h)⟩)
    have hg_open : IsOpenEmbedding g := by
      change IsOpenEmbedding
        (Prod.map id (fun p : P2 ↦ (⟨p.val, fun h ↦ p.property (Or.inl h)⟩ : Puncture)))
      refine IsOpenEmbedding.prodMap IsOpenEmbedding.id ?_
      refine ⟨IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
        IsEmbedding.subtypeVal, ?_⟩
      have hr : range (fun p : P2 ↦ (⟨p.val, fun h ↦ p.property (Or.inl h)⟩ : Puncture)) =
          {p : Puncture | p.val ≠ foot} := by
        ext ⟨p, hp⟩
        simp only [mem_range, Subtype.mk.injEq, mem_ofPred_eq]
        exact ⟨fun ⟨q, hq⟩ ↦ hq ▸ fun hf ↦ q.property (Or.inr hf),
          fun hne ↦ ⟨⟨p, fun h ↦ h.elim hp hne⟩, rfl⟩⟩
      rw [hr]
      exact (isClosed_singleton (x := foot)).isOpen_compl.preimage continuous_subtypeVal
    have hcomp : Subtype.val ∘ f =
        (fun z : X × Puncture ↦ Collapse.mk (fibre X) (z.1, z.2.val)) ∘ g := rfl
    have h1 : IsOpenEmbedding (Subtype.val ∘ f) := by
      rw [hcomp]; exact PathlessCircleCone.puncture.comp hg_open
    refine ⟨IsEmbedding.of_comp (h1.continuous.subtype_mk _) continuous_subtypeVal
      h1.isEmbedding, ?_⟩
    have hr : range f = Subtype.val ⁻¹' range (Subtype.val ∘ f) := by
      ext z
      exact ⟨fun ⟨w, hw⟩ ↦ ⟨w, congrArg Subtype.val hw⟩,
        fun ⟨w, hw⟩ ↦ ⟨w, Subtype.ext hw⟩⟩
    rw [hr]
    exact h1.isOpen_range.preimage continuous_subtypeVal
  have : SeparableSpace (X × P2) := hf_open.separableSpace
  exact hns ((show Function.Surjective (@Prod.fst X P2) from
    fun x ↦ ⟨(x, Classical.arbitrary P2), rfl⟩).denseRange.separableSpace continuous_fst)

/-! ### Space 1: Chain over `PathlessCircleCone FranklinCompact.Space` (Row 5728) -/

/-- Base point in `FranklinCompact.Space`. -/
def franklinPt : FranklinCompact.Space := Classical.arbitrary FranklinCompact.Space

/-- Countable chain of `PathlessCircleCone FranklinCompact.Space` (Row 5728). -/
abbrev Franklin : Type :=
  CompactChain.Space (PathlessCircleCone.base_ne_apex franklinPt).symm

instance : Nonempty Franklin := inferInstance

instance : Nontrivial Franklin := by
  let _ : CompactSpace (PathlessCircleCone.Space FranklinCompact.Space) :=
    PathlessCircleCone.compact
  let _ : T1Space (PathlessCircleCone.Space FranklinCompact.Space) :=
    PathlessCircleCone.separation.1
  let _ : NormalSpace (PathlessCircleCone.Space FranklinCompact.Space) :=
    PathlessCircleCone.separation.2
  exact ⟨⟨CompactChain.link _ 0 PathlessCircleCone.apex,
    CompactChain.link _ 0 (PathlessCircleCone.base franklinPt),
    fun h ↦ (PathlessCircleCone.base_ne_apex franklinPt).symm (CompactChain.link_injective _ 0 h)⟩⟩

private theorem franklinCone_instances :
    CompactSpace (PathlessCircleCone.Space FranklinCompact.Space) ∧
    T1Space (PathlessCircleCone.Space FranklinCompact.Space) ∧
    NormalSpace (PathlessCircleCone.Space FranklinCompact.Space) :=
  ⟨PathlessCircleCone.compact, PathlessCircleCone.separation⟩

/-- `Franklin` is T₂. -/
theorem franklin_t2 : T2Space Franklin := by
  let _ := franklinCone_instances.1; let _ := franklinCone_instances.2.1
  let _ := franklinCone_instances.2.2; infer_instance

/-- `Franklin` is locally compact. -/
theorem franklin_locallyCompact : LocallyCompactSpace Franklin := by
  let _ := franklinCone_instances.1; let _ := franklinCone_instances.2.1
  let _ := franklinCone_instances.2.2; infer_instance

/-- `Franklin` is σ-compact. -/
theorem franklin_sigmaCompact : SigmaCompactSpace Franklin := by
  let _ := franklinCone_instances.1; let _ := franklinCone_instances.2.1
  let _ := franklinCone_instances.2.2; infer_instance

/-- `Franklin` is not compact. -/
theorem franklin_not_compact : ¬CompactSpace Franklin := by
  let _ := franklinCone_instances.1; let _ := franklinCone_instances.2.1
  let _ := franklinCone_instances.2.2
  exact CompactChain.not_compactSpace _

/-- `Franklin` is normal (hence paracompact, fully normal). -/
theorem franklin_normal : NormalSpace Franklin := by
  let _ := franklinCone_instances.1; let _ := franklinCone_instances.2.1
  let _ := franklinCone_instances.2.2; infer_instance

/-- `Franklin` is separable. -/
theorem franklin_separable : SeparableSpace Franklin := by
  have : SeparableSpace FranklinCompact.Space := FranklinCompact.separableSpace
  have : SeparableSpace (PathlessCircleCone.Space FranklinCompact.Space) :=
    PathlessCircleCone.separable.mp inferInstance
  exact CompactChain.separableSpace _

/-- `Franklin` is sequential. -/
theorem franklin_sequential : SequentialSpace Franklin := by
  have : SequentialSpace FranklinCompact.Space := FranklinCompact.sequentialSpace
  have : SequentialSpace (PathlessCircleCone.Space FranklinCompact.Space) :=
    PathlessCircleCone.sequential
  exact chain_sequential _

/-- `Franklin` is not Fréchet–Urysohn. -/
theorem franklin_not_frechetUrysohn : ¬FrechetUrysohnSpace Franklin := by
  intro _
  let _ := franklinCone_instances.2.1
  have : FrechetUrysohnSpace (PathlessCircleCone.Space FranklinCompact.Space) :=
    (CompactChain.isClosedEmbedding_link
      (PathlessCircleCone.base_ne_apex franklinPt).symm 0).isInducing.frechetUrysohnSpace
  exact FranklinCompact.not_frechetUrysohnSpace (PathlessCircleCone.inherited.2.2.1 this)

/-- `Franklin` is not completely normal. -/
theorem franklin_not_completelyNormal : ¬CompletelyNormalSpace Franklin := by
  intro _
  let _ := franklinCone_instances.2.1
  have : CompletelyNormalSpace (PathlessCircleCone.Space FranklinCompact.Space) :=
    (CompactChain.isClosedEmbedding_link
      (PathlessCircleCone.base_ne_apex franklinPt).symm 0).isInducing.completelyNormalSpace
  exact FranklinCompact.not_completelyNormalSpace (PathlessCircleCone.inherited.1 this)

/-- `Franklin` is connected. -/
theorem franklin_connected : ConnectedSpace Franklin := by
  let _ := PathlessCircleCone.connected (X := FranklinCompact.Space)
  exact CompactChain.connectedSpace _

/-- `Franklin` is not locally connected. -/
theorem franklin_not_locallyConnected : ¬LocallyConnectedSpace Franklin := by
  let _ := franklinCone_instances.2.1
  have hnlc : ¬LocallyConnectedSpace FranklinCompact.Space := by
    intro _
    have : DiscreteTopology FranklinCompact.Space :=
      discrete_of_locallyConnected_zeroDimensional
    have : Finite FranklinCompact.Space := finite_of_compact_of_discrete
    exact FranklinCompact.not_countable inferInstance
  exact chain_not_locallyConnected _ (not_locallyConnected_cone_compl hnlc franklinPt)

/-- `Franklin` is totally path-disconnected. -/
theorem franklin_totallyPathDisconnected : TotallyPathDisconnectedSpace Franklin := by
  let _ := franklinCone_instances.2.1; let _ := franklinCone_instances.2.2
  have : TotallyPathDisconnectedSpace (PathlessCircleCone.Space FranklinCompact.Space) :=
    PathlessCircleCone.totallyPathDisconnected
  exact chain_totallyPathDisconnected _

/-- `Franklin` has cardinality continuum. -/
theorem franklin_card : #Franklin = 𝔠 := by
  have hcard : #(PathlessCircleCone.Space FranklinCompact.Space) = 𝔠 :=
    PathlessCircleCone.card_eq_continuum FranklinCompact.cardinalityAtMostContinuum
  have : Infinite (PathlessCircleCone.Space FranklinCompact.Space) := by
    rw [← aleph0_le_mk_iff, hcard]; exact aleph0_le_continuum
  rw [CompactChain.card_eq, hcard]

/-! ### Space 2: Chain over `PathlessCircleCone CompactFranklinRajagopalan` (Row 5626) -/

/-- Base point in `CompactFranklinRajagopalan`. -/
def towerPt : CompactFranklinRajagopalan := Classical.arbitrary CompactFranklinRajagopalan

/-- Countable chain of `PathlessCircleCone CompactFranklinRajagopalan` (Row 5626). -/
abbrev Tower : Type :=
  CompactChain.Space (PathlessCircleCone.base_ne_apex towerPt).symm

instance : Nonempty Tower := inferInstance

instance : Nontrivial Tower :=
  ⟨⟨CompactChain.link _ 0 PathlessCircleCone.apex,
    CompactChain.link _ 0 (PathlessCircleCone.base towerPt),
    fun h ↦ (PathlessCircleCone.base_ne_apex towerPt).symm (CompactChain.link_injective _ 0 h)⟩⟩

private theorem towerCone_instances :
    CompactSpace (PathlessCircleCone.Space CompactFranklinRajagopalan) ∧
    T1Space (PathlessCircleCone.Space CompactFranklinRajagopalan) ∧
    NormalSpace (PathlessCircleCone.Space CompactFranklinRajagopalan) :=
  ⟨PathlessCircleCone.compact, PathlessCircleCone.separation⟩

/-- `Tower` is T₂. -/
theorem tower_t2 : T2Space Tower := by
  let _ := towerCone_instances.1; let _ := towerCone_instances.2.1
  let _ := towerCone_instances.2.2; infer_instance

/-- `Tower` is locally compact. -/
theorem tower_locallyCompact : LocallyCompactSpace Tower := by
  let _ := towerCone_instances.1; let _ := towerCone_instances.2.1
  let _ := towerCone_instances.2.2; infer_instance

/-- `Tower` is σ-compact. -/
theorem tower_sigmaCompact : SigmaCompactSpace Tower := by
  let _ := towerCone_instances.1; let _ := towerCone_instances.2.1
  let _ := towerCone_instances.2.2; infer_instance

/-- `Tower` is not compact. -/
theorem tower_not_compact : ¬CompactSpace Tower := by
  let _ := towerCone_instances.1; let _ := towerCone_instances.2.1
  let _ := towerCone_instances.2.2
  exact CompactChain.not_compactSpace _

/-- `Tower` is normal. -/
theorem tower_normal : NormalSpace Tower := by
  let _ := towerCone_instances.1; let _ := towerCone_instances.2.1
  let _ := towerCone_instances.2.2; infer_instance

/-- `Tower` is separable. -/
theorem tower_separable : SeparableSpace Tower := by
  have : SeparableSpace (PathlessCircleCone.Space CompactFranklinRajagopalan) :=
    PathlessCircleCone.separable.mp inferInstance
  exact CompactChain.separableSpace _

/-- `Tower` is not sequentially discrete. -/
theorem tower_not_sequentiallyDiscrete : ¬SequentiallyDiscreteSpace Tower := by
  intro _
  let _ := towerCone_instances.2.1
  have emb := CompactChain.isClosedEmbedding_link
    (PathlessCircleCone.base_ne_apex towerPt).symm 0
  have : SequentiallyDiscreteSpace (PathlessCircleCone.Space CompactFranklinRajagopalan) :=
    ⟨fun s p hs ↦ (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (emb.continuous |> fun _ ↦
      (CompactChain.link _ 0) ∘ s) (CompactChain.link _ 0 p)
      ((emb.continuous.tendsto p).comp hs)).mono fun n hn ↦ emb.injective hn⟩
  exact PathlessCircleCone.not_sequentiallyDiscrete this

/-- `Tower` is not countably tight. -/
theorem tower_not_countablyTight : ¬CountablyTightSpace Tower := by
  intro _
  let _ := towerCone_instances.2.1
  have hct : CountablyTightSpace (PathlessCircleCone.Space CompactFranklinRajagopalan) :=
    countablyTight_of_isInducing
      (CompactChain.isClosedEmbedding_link
        (PathlessCircleCone.base_ne_apex towerPt).symm 0).isInducing
  exact onePoint_franklinRajagopalan_not_countableTightness
    (PathlessCircleCone.inherited.2.2.2.2 hct)

/-- `Tower` is not completely normal. -/
theorem tower_not_completelyNormal : ¬CompletelyNormalSpace Tower := by
  intro _
  let _ := towerCone_instances.2.1
  have hcn : CompletelyNormalSpace (PathlessCircleCone.Space CompactFranklinRajagopalan) :=
    (CompactChain.isClosedEmbedding_link
      (PathlessCircleCone.base_ne_apex towerPt).symm 0).isInducing.completelyNormalSpace
  exact not_perfectlyNormal_of_compact_t2_not_countablyTight
    onePoint_franklinRajagopalan_not_countableTightness
    (PathlessCircleCone.perfect_of_completelyNormal hcn)

/-- `Tower` is connected. -/
theorem tower_connected : ConnectedSpace Tower := by
  let _ := PathlessCircleCone.connected (X := CompactFranklinRajagopalan)
  exact CompactChain.connectedSpace _

/-- `Tower` is not locally connected. -/
theorem tower_not_locallyConnected : ¬LocallyConnectedSpace Tower := by
  let _ := towerCone_instances.2.1
  have hnlc : ¬LocallyConnectedSpace CompactFranklinRajagopalan := by
    intro _
    have : DiscreteTopology CompactFranklinRajagopalan :=
      discrete_of_locallyConnected_zeroDimensional
    exact onePoint_franklinRajagopalan_not_countableTightness countablyTight_of_discrete
  exact chain_not_locallyConnected _ (not_locallyConnected_cone_compl hnlc towerPt)

/-- `Tower` is totally path-disconnected. -/
theorem tower_totallyPathDisconnected : TotallyPathDisconnectedSpace Tower := by
  let _ := towerCone_instances.2.1; let _ := towerCone_instances.2.2
  have : TotallyPathDisconnectedSpace (PathlessCircleCone.Space CompactFranklinRajagopalan) :=
    PathlessCircleCone.totallyPathDisconnected
  exact chain_totallyPathDisconnected _

/-- `Tower` has cardinality continuum. -/
theorem tower_card : #Tower = 𝔠 := by
  have hcard : #(PathlessCircleCone.Space CompactFranklinRajagopalan) = 𝔠 :=
    PathlessCircleCone.card_eq_continuum onePoint_franklinRajagopalan_cardinalityAtMostContinuum
  have : Infinite (PathlessCircleCone.Space CompactFranklinRajagopalan) := by
    rw [← aleph0_le_mk_iff, hcard]; exact aleph0_le_continuum
  rw [CompactChain.card_eq, hcard]

/-! ### Space 3: Chain over `PathlessCircleCone TowerSlalom` (Row 5624) -/

/-- Product base combining non-countable-tightness with ccc non-separability. -/
abbrev TowerSlalom : Type := CompactFranklinRajagopalan × SlalomChain.Space

/-- Base point in `TowerSlalom`. -/
def slalomPt : TowerSlalom := (towerPt, Classical.arbitrary SlalomChain.Space)

/-- Countable chain of `PathlessCircleCone TowerSlalom` (Row 5624). -/
abbrev Slalom : Type :=
  CompactChain.Space (PathlessCircleCone.base_ne_apex slalomPt).symm

instance : Nonempty Slalom := inferInstance

instance : Nontrivial Slalom :=
  ⟨⟨CompactChain.link _ 0 PathlessCircleCone.apex,
    CompactChain.link _ 0 (PathlessCircleCone.base slalomPt),
    fun h ↦ (PathlessCircleCone.base_ne_apex slalomPt).symm (CompactChain.link_injective _ 0 h)⟩⟩

private theorem slalomCone_instances :
    CompactSpace (PathlessCircleCone.Space TowerSlalom) ∧
    T1Space (PathlessCircleCone.Space TowerSlalom) ∧
    NormalSpace (PathlessCircleCone.Space TowerSlalom) :=
  ⟨PathlessCircleCone.compact, PathlessCircleCone.separation⟩

/-- `Slalom` is T₂. -/
theorem slalom_t2 : T2Space Slalom := by
  let _ := slalomCone_instances.1; let _ := slalomCone_instances.2.1
  let _ := slalomCone_instances.2.2; infer_instance

/-- `Slalom` is locally compact. -/
theorem slalom_locallyCompact : LocallyCompactSpace Slalom := by
  let _ := slalomCone_instances.1; let _ := slalomCone_instances.2.1
  let _ := slalomCone_instances.2.2; infer_instance

/-- `Slalom` is σ-compact. -/
theorem slalom_sigmaCompact : SigmaCompactSpace Slalom := by
  let _ := slalomCone_instances.1; let _ := slalomCone_instances.2.1
  let _ := slalomCone_instances.2.2; infer_instance

/-- `Slalom` is not compact. -/
theorem slalom_not_compact : ¬CompactSpace Slalom := by
  let _ := slalomCone_instances.1; let _ := slalomCone_instances.2.1
  let _ := slalomCone_instances.2.2
  exact CompactChain.not_compactSpace _

/-- `Slalom` is normal. -/
theorem slalom_normal : NormalSpace Slalom := by
  let _ := slalomCone_instances.1; let _ := slalomCone_instances.2.1
  let _ := slalomCone_instances.2.2; infer_instance

/-- `Slalom` satisfies the countable chain condition. -/
theorem slalom_ccc :
    ∀ S : Set (Set Slalom), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let _ := slalomCone_instances.2.1
  have hts : ∀ S : Set (Set TowerSlalom), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
    ccc_prod_of_separable_left SlalomChain.ccc
  exact chain_ccc _ (PathlessCircleCone.chains.mp hts)

/-- `Slalom` is not separable. -/
theorem slalom_not_separable : ¬SeparableSpace Slalom := by
  let _ := slalomCone_instances.2.1
  have hns : ¬SeparableSpace TowerSlalom := fun _ ↦
    SlalomChain.not_separable
      ((Prod.snd_surjective (α := CompactFranklinRajagopalan)
        (β := SlalomChain.Space)).denseRange.separableSpace continuous_snd)
  exact chain_not_separable _ (not_separable_cone_compl hns slalomPt)

/-- `Slalom` is not sequentially discrete. -/
theorem slalom_not_sequentiallyDiscrete : ¬SequentiallyDiscreteSpace Slalom := by
  intro _
  let _ := slalomCone_instances.2.1
  have emb := CompactChain.isClosedEmbedding_link
    (PathlessCircleCone.base_ne_apex slalomPt).symm 0
  have : SequentiallyDiscreteSpace (PathlessCircleCone.Space TowerSlalom) :=
    ⟨fun s p hs ↦ (SequentiallyDiscreteSpace.eventually_eq_of_tendsto
      ((CompactChain.link _ 0) ∘ s) (CompactChain.link _ 0 p)
      ((emb.continuous.tendsto p).comp hs)).mono fun n hn ↦ emb.injective hn⟩
  exact PathlessCircleCone.not_sequentiallyDiscrete this

/-- `Slalom` is not countably tight. -/
theorem slalom_not_countablyTight : ¬CountablyTightSpace Slalom := by
  intro _
  let _ := slalomCone_instances.2.1
  have hct : CountablyTightSpace (PathlessCircleCone.Space TowerSlalom) :=
    countablyTight_of_isInducing
      (CompactChain.isClosedEmbedding_link
        (PathlessCircleCone.base_ne_apex slalomPt).symm 0).isInducing
  have hct2 : CountablyTightSpace TowerSlalom := PathlessCircleCone.inherited.2.2.2.2 hct
  have he : IsEmbedding (fun x : CompactFranklinRajagopalan ↦
      (x, Classical.arbitrary SlalomChain.Space)) :=
    IsEmbedding.of_leftInverse (fun _ ↦ rfl) continuous_fst
      (continuous_id.prodMk continuous_const)
  exact onePoint_franklinRajagopalan_not_countableTightness
    (countablyTight_of_isInducing he.isInducing)

/-- `Slalom` is not completely normal. -/
theorem slalom_not_completelyNormal : ¬CompletelyNormalSpace Slalom := by
  intro _
  let _ := slalomCone_instances.2.1
  have hcn : CompletelyNormalSpace (PathlessCircleCone.Space TowerSlalom) :=
    (CompactChain.isClosedEmbedding_link
      (PathlessCircleCone.base_ne_apex slalomPt).symm 0).isInducing.completelyNormalSpace
  have hpn : PerfectlyNormalSpace TowerSlalom :=
    PathlessCircleCone.perfect_of_completelyNormal hcn
  have he : IsEmbedding (fun x : CompactFranklinRajagopalan ↦
      (x, Classical.arbitrary SlalomChain.Space)) :=
    IsEmbedding.of_leftInverse (fun _ ↦ rfl) continuous_fst
      (continuous_id.prodMk continuous_const)
  exact not_perfectlyNormal_of_compact_t2_not_countablyTight
    onePoint_franklinRajagopalan_not_countableTightness he.isInducing.perfectlyNormalSpace

/-- `Slalom` is connected. -/
theorem slalom_connected : ConnectedSpace Slalom := by
  let _ := PathlessCircleCone.connected (X := TowerSlalom)
  exact CompactChain.connectedSpace _

/-- `Slalom` is not locally connected. -/
theorem slalom_not_locallyConnected : ¬LocallyConnectedSpace Slalom := by
  let _ := slalomCone_instances.2.1
  have hnlc : ¬LocallyConnectedSpace TowerSlalom := by
    intro _
    have hlc1 : LocallyConnectedSpace CompactFranklinRajagopalan :=
      (isOpenMap_fst.isQuotientMap continuous_fst
        (fun x ↦ ⟨(x, Classical.arbitrary SlalomChain.Space), rfl⟩)).locallyConnectedSpace
    have : DiscreteTopology CompactFranklinRajagopalan :=
      discrete_of_locallyConnected_zeroDimensional
    exact onePoint_franklinRajagopalan_not_countableTightness countablyTight_of_discrete
  exact chain_not_locallyConnected _ (not_locallyConnected_cone_compl hnlc slalomPt)

/-- `Slalom` is totally path-disconnected. -/
theorem slalom_totallyPathDisconnected : TotallyPathDisconnectedSpace Slalom := by
  let _ := slalomCone_instances.2.1; let _ := slalomCone_instances.2.2
  have : TotallyPathDisconnectedSpace (PathlessCircleCone.Space TowerSlalom) :=
    PathlessCircleCone.totallyPathDisconnected
  exact chain_totallyPathDisconnected _

/-- `Slalom` has cardinality continuum. -/
theorem slalom_card : #Slalom = 𝔠 := by
  have hts : #TowerSlalom ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' onePoint_franklinRajagopalan_cardinalityAtMostContinuum
      SlalomChain.cardinal_bound).trans_eq continuum_mul_self
  have hcard : #(PathlessCircleCone.Space TowerSlalom) = 𝔠 :=
    PathlessCircleCone.card_eq_continuum hts
  have : Infinite (PathlessCircleCone.Space TowerSlalom) := by
    rw [← aleph0_le_mk_iff, hcard]; exact aleph0_le_continuum
  rw [CompactChain.card_eq, hcard]

end TopologyByExample.PathlessCircleConeChains
