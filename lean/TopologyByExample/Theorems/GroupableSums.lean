/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StrategicGroupable
public import TopologyByExample.Theorems.TargetSumsTransfers
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverPairs
import all TopologyByExample.Theorems.StrategicGroupable
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.LeafBundle027

/-!
# Groupable ω-subcovers of disjoint sums

Let `X` be ω-Menger with groupable ω-subcovers and let `Y` be strategically Menger. Then `X ⊕ Y` has
groupable ω-subcovers. After thinning the cover to a countable one and coarsening `Y`, the second
summand has a relatively compact exhaustion. Finite blocks of the cover which deal with the `n`th
stage of this exhaustion have traces on `X` forming ω-covers. An ω-Menger selection uses each member
of the cover in finitely many blocks, and a grouping of the selected traces yields the grouping
required.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample.SelectionPrinciples.OmegaChooseGroupable

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A finite block of `V` using only members with code at least `n`, whose members containing `W`
in the first summand catch the small finite subsets of `K`. -/
private def Block (V : Set (Set (X ⊕ Y))) (c : Set (X ⊕ Y) → ℕ) (n : ℕ) (K : Set Y) (W : Set X)
    (G : Set (Set (X ⊕ Y))) : Prop :=
  G ⊆ V ∧ G.Finite ∧ (∀ u ∈ G, n ≤ c u) ∧
    ∀ t : Finset Y, t.card ≤ n → (t : Set Y) ⊆ K → ∃ u ∈ G, W ⊆ Sum.inl ⁻¹' u ∧ ↑t ⊆ Sum.inr ⁻¹' u

/-- Pairwise disjoint subsequences of a point-finite sequence of finite sets. -/
private theorem disjoint_subsequence {α : Type*} (C : ℕ → Set α) (hf : ∀ n, (C n).Finite)
    (hp : ∀ a, ∀ᶠ n in atTop, a ∉ C n) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ i j, i < j → Disjoint (C (φ i)) (C (φ j)) := by
  obtain ⟨φ, -, h⟩ := exists_seq_of_forall_finset_exists (fun _ : ℕ ↦ True)
    (fun i j ↦ i < j ∧ Disjoint (C i) (C j)) (fun s _ ↦ by
      have h : ∀ᶠ n in atTop, ∀ i ∈ s, i < n ∧ Disjoint (C i) (C n) := by
        refine (eventually_all_finset s).mpr fun i _ ↦ (eventually_gt_atTop i).and ?_
        filter_upwards [(eventually_all_finite (hf i)).mpr fun a _ ↦ hp a] with n hn
        exact Set.disjoint_left.mpr hn
      obtain ⟨n, hn⟩ := h.exists
      exact ⟨n, trivial, hn⟩)
  exact ⟨φ, strictMono_nat_of_lt_succ fun n ↦ (h n _ n.lt_succ_self).1, fun i j hij ↦ (h i j hij).2⟩

/-- A groupable ω-Menger space and a σ-relatively compact space, for one countable cover. -/
private theorem of_relative [SigmaRelative Y] (hm : Wins .omega .fin .sequence X)
    (hg : OmegaChooseGroupable X) {A : Set (Set X)} (hA : A ∈ omegaCovers X)
    {V : Set (Set (X ⊕ Y))} (hV : V ∈ omegaCovers (X ⊕ Y)) (hc : V.Countable) :
    ∃ C : ℕ → Set (Set (X ⊕ Y)), (∀ n, (C n).Finite ∧ C n ⊆ V) ∧
      (∀ u, ∀ᶠ n in atTop, u ∉ C n) ∧
      ∀ s : Finset (X ⊕ Y), ∀ᶠ n in atTop, ∃ u ∈ C n, (s : Set (X ⊕ Y)) ⊆ u := by
  classical
  obtain ⟨p, he, hp⟩ := (inferInstance : SigmaRelative Y).out
  let K n := ⋃ i ∈ Finset.range n, p i
  have := hc.to_subtype
  obtain ⟨f, hf⟩ := exists_injective_nat V
  let c (u : Set (X ⊕ Y)) : ℕ := if h : u ∈ V then f ⟨u, h⟩ else 0
  have hcf (n : ℕ) : {u ∈ V | c u < n}.Finite := by
    refine ((finite_lt_nat n).preimage hf.injOn |>.image Subtype.val).subset ?_
    rintro u ⟨hu, hn⟩
    refine ⟨⟨u, hu⟩, ?_, rfl⟩
    simpa only [mem_preimage, mem_ofPred_eq, c, dite_eq_left hu] using hn
  let W (n : ℕ) : Set (Set X) := {w | IsOpen w ∧ w ≠ univ ∧ ∃ G, Block V c n (K n) w G}
  have hW (n : ℕ) : Legal .omega (W n) := by
    have hcov (s : Set X) (hs : s.Finite) : ∃ w ∈ W n, s ⊆ w := by
      obtain ⟨a, ha, hsa⟩ := hA.2.finite_subset hs.toFinset
      have hau : a ≠ univ := fun h ↦ hA.1.not_univ (h ▸ ha)
      have hao := hA.1.isOpen a ha
      rw [hs.coe_toFinset] at hsa
      -- members containing `s` with large codes
      let U := {u ∈ V | n ≤ c u ∧ s ⊆ Sum.inl ⁻¹' u}
      have hU (t : Finset Y) : ∃ u ∈ U, ↑t ⊆ Sum.inr ⁻¹' u := by
        obtain ⟨u, hu, ht⟩ := hV.2.finite_subset_avoid
          (hs.toFinset.image Sum.inl ∪ t.image Sum.inr) (hcf n)
        rw [Finset.coe_union, Finset.coe_image, Finset.coe_image, hs.coe_toFinset, union_subset_iff,
          image_subset_iff, image_subset_iff] at ht
        exact ⟨u, ⟨hu.1, not_lt.mp fun h ↦ hu.2 ⟨hu.1, h⟩, ht.1⟩, ht.2⟩
      obtain ⟨G, hGU, hGf, hG⟩ : ∃ G ⊆ U, G.Finite ∧ ∀ t : Finset Y, t.card ≤ n →
          (t : Set Y) ⊆ K n → ∃ u ∈ G, ↑t ⊆ Sum.inr ⁻¹' u := by
        by_cases hall : ∃ u ∈ U, Sum.inr ⁻¹' u = (univ : Set Y)
        · obtain ⟨u, hu, h⟩ := hall
          exact ⟨{u}, singleton_subset_iff.mpr hu, finite_singleton _,
            fun t _ _ ↦ ⟨u, rfl, h ▸ subset_univ _⟩⟩
        have hl : Legal .omega ((Sum.inr ⁻¹' · : Set (X ⊕ Y) → Set Y) '' U) := by
          refine ⟨?_, ?_, fun _ ⟨u, hu, h⟩ ↦ hall ⟨u, hu, h⟩, fun t ht ↦ ?_⟩
          · obtain ⟨u, hu, -⟩ := hU ∅
            exact ⟨_, u, hu, rfl⟩
          · rintro _ ⟨u, hu, rfl⟩
            exact (hV.1.isOpen u hu.1).preimage continuous_inr
          · have ht' : t.Finite := ht
            obtain ⟨u, hu, h⟩ := hU ht'.toFinset
            exact ⟨_, ⟨u, hu, rfl⟩, by rwa [ht'.coe_toFinset] at h⟩
        obtain ⟨G, hGU, hGf, hF⟩ := exists_subset_image_finite_and.mp
          (capture (pick_piece hp (Finset.range n)) n _ hl)
        refine ⟨G, hGU, hGf, fun t ht hK ↦ ?_⟩
        obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hF t ht hK
        exact ⟨u, hu, subset_union_right.trans h⟩
      refine ⟨a ∩ ⋂ u ∈ G, Sum.inl ⁻¹' u, ⟨hao.inter (hGf.isOpen_biInter fun u hu ↦
        (hV.1.isOpen u (hGU hu).1).preimage continuous_inl), fun h ↦ hau ?_, G,
        fun u hu ↦ (hGU hu).1, hGf, fun u hu ↦ (hGU hu).2.1, fun t ht hK ↦ ?_⟩, ?_⟩
      · exact univ_subset_iff.mp (h ▸ inter_subset_left)
      · obtain ⟨u, hu, h⟩ := hG t ht hK
        exact ⟨u, hu, inter_subset_right.trans (biInter_subset_of_mem hu), h⟩
      · exact subset_inter hsa (subset_iInter₂ fun u hu ↦ (hGU hu).2.2)
    obtain ⟨w, hw, -⟩ := hcov ∅ finite_empty
    exact ⟨⟨w, hw⟩, fun w hw ↦ hw.1, fun _ h ↦ h.2.1 rfl, hcov⟩
  obtain ⟨S, -, hS⟩ := hm.out
  obtain ⟨hSW, hScov⟩ := hS W hW
  let R := ⋃ n, S W n
  have hR : R ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun s ↦ hScov s s.finite_toSet
    · intro w hw
      obtain ⟨n, hn⟩ := mem_iUnion.mp hw
      exact ((hSW n).1 hn).1
    · intro hw
      obtain ⟨n, hn⟩ := mem_iUnion.mp hw
      exact ((hSW n).1 hn).2.1 rfl
  obtain ⟨R', hR', -, B, hB, hd, hBR, hBe⟩ := hg R hR
  have hsel (w : Set X) (hw : w ∈ R) : ∃ n, w ∈ S W n ∧ ∃ G, Block V c n (K n) w G := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw
    exact ⟨n, hn, ((hSW n).1 hn).2.2⟩
  choose! ν hν G hG using hsel
  have hBsub {n w} (hw : w ∈ B n) : w ∈ R := hR' (hBR ▸ mem_iUnion.mpr ⟨n, hw⟩)
  have late (m : ℕ) : ∀ᶠ n in atTop, ∀ w ∈ B n, m ≤ ν w := by
    have hfin : (⋃ i ∈ Finset.range m, S W i).Finite :=
      (Finset.range m).finite_toSet.biUnion fun i _ ↦ (hSW i).2
    have hav : ∀ᶠ n in atTop, ∀ w ∈ ⋃ i ∈ Finset.range m, S W i, w ∉ B n := by
      refine (eventually_all_finite hfin).mpr fun w _ ↦ ?_
      by_cases h : ∃ n, w ∈ B n
      · obtain ⟨n, hn⟩ := h
        filter_upwards [eventually_gt_atTop n] with k hk hw
        exact Set.disjoint_left.mp (hd hk.ne) hn hw
      · exact Eventually.of_forall fun n hn ↦ h ⟨n, hn⟩
    filter_upwards [hav] with n hn w hw
    by_contra! h
    exact hn w (mem_iUnion₂.mpr ⟨ν w, Finset.mem_range.mpr h, hν w (hBsub hw)⟩) hw
  refine ⟨fun n ↦ ⋃ w ∈ B n, G w, fun n ↦ ⟨(hB n).1.biUnion fun w hw ↦ (hG w (hBsub hw)).2.1,
    iUnion₂_subset fun w hw ↦ (hG w (hBsub hw)).1⟩, fun u ↦ ?_, fun s ↦ ?_⟩
  · filter_upwards [late (c u + 1)] with n hn hu
    obtain ⟨w, hw, h⟩ := mem_iUnion₂.mp hu
    exact absurd ((hG w (hBsub hw)).2.2.1 u h) (not_le.mpr (hn w hw))
  let s₁ := s.preimage Sum.inl Sum.inl_injective.injOn
  let s₂ := s.preimage Sum.inr Sum.inr_injective.injOn
  have hK : ∀ᶠ n in atTop, ∀ y ∈ s₂, y ∈ K n := by
    refine (eventually_all_finset s₂).mpr fun y _ ↦ ?_
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp he y
    filter_upwards [eventually_gt_atTop i] with n hn
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr hn, hi⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hK.and (eventually_ge_atTop s₂.card))
  filter_upwards [hBe s₁, late N] with n ⟨w, hw, hsw⟩ hn
  obtain ⟨u, hu, hwu, hsu⟩ := (hG w (hBsub hw)).2.2.2 s₂ (hN _ (hn w hw)).2
    fun y hy ↦ (hN _ (hn w hw)).1 y hy
  refine ⟨u, mem_iUnion₂.mpr ⟨w, hw, hu⟩, ?_⟩
  rintro (x | y) h
  · exact hwu (hsw (Finset.mem_coe.mpr (Finset.mem_preimage.mpr h)))
  · exact hsu (Finset.mem_coe.mpr (Finset.mem_preimage.mpr h))

/-- If `X` has no proper open ω-cover, the members of a cover containing one suitable finite subset
of `X` contain all of `X`, and only their traces on `Y` matter. -/
private theorem of_no_covers (hy : OmegaChooseGroupable Y) (hX : ¬(omegaCovers X).Nonempty) :
    OmegaChooseGroupable (X ⊕ Y) := by
  classical
  obtain ⟨s, hs⟩ : ∃ s : Finset X, ∀ u : Set X, IsOpen u → ↑s ⊆ u → u = univ := by
    by_contra! h
    refine hX ⟨{u | IsOpen u ∧ u ≠ univ}, mem_omegaCovers_of_forall_finset_subset
      (fun u hu ↦ hu.1) (fun hu ↦ hu.2 rfl) fun s ↦ ?_⟩
    obtain ⟨u, hu, hsu, hne⟩ := h s
    exact ⟨u, ⟨hu, hne⟩, hsu⟩
  intro U hU
  let ι (w : Set Y) : Set (X ⊕ Y) := range Sum.inl ∪ Sum.inr '' w
  have hι (w : Set Y) : Sum.inr ⁻¹' ι w = w := by
    ext y
    simp [ι]
  let T : Set (Set Y) := {w | ι w ∈ U}
  have hT : T ∈ omegaCovers Y := by
    refine mem_omegaCovers_of_forall_finset_subset
      (fun w hw ↦ hι w ▸ (hU.1.isOpen _ hw).preimage continuous_inr) (fun h ↦ hU.1.not_univ ?_)
      fun t ↦ ?_
    · have h' : ι univ ∈ U := h
      rwa [show ι (univ : Set Y) = univ by
        simp only [ι, image_univ, range_inl_union_range_inr]] at h'
    · obtain ⟨u, hu, ht⟩ := hU.2.finite_subset (s.image Sum.inl ∪ t.image Sum.inr)
      rw [Finset.coe_union, Finset.coe_image, Finset.coe_image, union_subset_iff, image_subset_iff,
        image_subset_iff] at ht
      have hl := hs _ ((hU.1.isOpen u hu).preimage continuous_inl) ht.1
      refine ⟨Sum.inr ⁻¹' u, ?_, ht.2⟩
      have : ι (Sum.inr ⁻¹' u) = u := by
        ext (x | y)
        · simpa [ι] using eq_univ_iff_forall.mp hl x
        · simp [ι]
      change ι _ ∈ U
      rwa [this]
  obtain ⟨V, hV, -, B, hB, hd, hBV, he⟩ := hy T hT
  have hinj : Function.Injective ι := fun v w h ↦ by rw [← hι v, h, hι]
  refine omegaGroupable_of_blocks hU (fun n ↦ ι '' B n) (fun n ↦ ⟨(hB n).1.image _,
    (hB n).2.image _, ?_⟩) (fun i j h ↦ (disjoint_image_iff hinj).mpr (hd h)) fun t ↦ ?_
  · rintro _ ⟨w, hw, rfl⟩
    exact hV (hBV ▸ mem_iUnion.mpr ⟨n, hw⟩)
  filter_upwards [he (t.preimage Sum.inr Sum.inr_injective.injOn)] with n ⟨w, hw, h⟩
  refine ⟨ι w, ⟨w, hw, rfl⟩, ?_⟩
  rintro (x | y) hx
  · exact Or.inl ⟨x, rfl⟩
  · exact Or.inr ⟨y, h (Finset.mem_coe.mpr (Finset.mem_preimage.mpr hx)), rfl⟩

/-- Adding a strategically Menger summand to an ω-Menger space with groupable ω-subcovers preserves
the existence of groupable ω-subcovers. -/
theorem sum_of_strategicMenger (hy : Wins .point .fin .history Y)
    (hm : Wins .omega .fin .sequence X) (hg : OmegaChooseGroupable X) :
    OmegaChooseGroupable (X ⊕ Y) := by
  by_cases hX : (omegaCovers X).Nonempty
  swap
  · exact of_no_covers (of_strategicMenger hy) hX
  obtain ⟨A, hA⟩ := hX
  intro U hU
  have hl : Legal .omega U := by
    refine ⟨hU.1.nonempty, hU.1.isOpen, fun _ ↦ hU.1.not_univ, fun s hs ↦ ?_⟩
    have hs' : s.Finite := hs
    simpa only [hs'.coe_toFinset] using hU.2.finite_subset hs'.toFinset
  have hsum : CountableSubcover .omega (X ⊕ Y) :=
    (countableSubcover_iff (Homeomorph.sumComm Y X)).mp
      (TargetTransfers.sum_omega_countable hy hg.omegaLindelof)
  obtain ⟨V, hVU, hVc, hV⟩ := hsum.out U hl
  let 𝒯 : Set (Set Y) := (Sum.inr ⁻¹' ·) '' V
  have hle : ‹TopologicalSpace Y› ≤ generateFrom 𝒯 := le_generateFrom (by
    rintro _ ⟨v, hv, rfl⟩
    exact (hU.1.isOpen v (hVU hv)).preimage continuous_inr)
  have hy' := coarser hle hy
  have hleft (v) (hv : v ∈ V) : IsOpen (Sum.inl ⁻¹' v) :=
    (hU.1.isOpen v (hVU hv)).preimage continuous_inl
  have key : ∃ C : ℕ → Set (Set (X ⊕ Y)), (∀ n, (C n).Finite ∧ C n ⊆ V) ∧
      (∀ u, ∀ᶠ n in atTop, u ∉ C n) ∧
      ∀ s : Finset (X ⊕ Y), ∀ᶠ n in atTop, ∃ u ∈ C n, (s : Set (X ⊕ Y)) ⊆ u := by
    let _ := generateFrom 𝒯
    have : SecondCountableTopology Y := .mk' (hVc.image _)
    have := sigmaRelative_of_markov (markov_of_second_strategic hy')
    refine of_relative hm hg hA (mem_omegaCovers_of_forall_finset_subset (fun v hv ↦ ?_)
      (fun h ↦ hU.1.not_univ (hVU h)) fun s ↦ hV s s.finite_toSet) hVc
    exact isOpen_sum_iff.mpr ⟨hleft v hv,
      isOpen_generateFrom_of_mem ⟨v, hv, rfl⟩⟩
  obtain ⟨C, hC, hp, he⟩ := key
  obtain ⟨φ, hφ, hd⟩ := disjoint_subsequence C (fun n ↦ (hC n).1) hp
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he ∅)
  have hφ' : Tendsto (fun n ↦ φ (n + N)) atTop atTop :=
    hφ.tendsto_atTop.comp (tendsto_add_atTop_nat N)
  refine omegaGroupable_of_blocks hU (fun n ↦ C (φ (n + N))) (fun n ↦ ⟨(hC _).1, ?_,
    (hC _).2.trans hVU⟩) (fun i j h ↦ ?_) fun s ↦ hφ'.eventually (he s)
  · obtain ⟨u, hu, -⟩ := hN (φ (n + N)) ((Nat.le_add_left N n).trans hφ.le_apply)
    exact ⟨u, hu⟩
  · exact (lt_or_gt_of_ne h).elim (fun h ↦ hd _ _ (by lia)) fun h ↦ (hd _ _ (by lia)).symm

end TopologyByExample.SelectionPrinciples.OmegaChooseGroupable
