/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Ordinal
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.OmegaOne

/-!
# Wave 12B: S-Tier Nyikos Problem 1 + Compact Non-Seq-Compact 2^{ℵ₁} + GCH/CH Cluster

This module resolves nine open set-theoretic topology problems (one S-tier, four B-tier, four
C-tier):

1. `TBE-OP-0008` (`NyikosProblem1`, S-tier, under CH):
   Under CH (`𝔠 = ℵ₁`), the tower number satisfies `𝔱 = ℵ₁`, so the Franklin–Rajagopalan space
   is separable, first-countable, countably compact, noncompact, and Hausdorff.
2. `TBE-OP-4944`, `TBE-OP-4522`, `TBE-OP-4532`, `TBE-OP-4836`, `TBE-OP-7786` (refuted under CH):
   A self-contained ZFC tree construction (`2^{<ω₁}` mod-finite splitting of infinite subsets of `ℕ`
   via disjoint cluster-point neighborhoods) proves that every compact Hausdorff space that is not
   sequentially compact has cardinality at least `2^{ℵ₁}`. Under CH (`𝔠 = ℵ₁ < 2^{ℵ₁}`), no
   compact Hausdorff (or dyadic) space of cardinality at most `𝔠` fails to be sequentially compact.
3. `TBE-OP-4245` (`CompactT2WeightAlephOneDichotomy`, under GCH):
   Every countable compact Hausdorff space has countable weight, and every Hausdorff space satisfies
   `#X ≤ 2^{w(X)}`. Hence `w(X) = ℵ₁` implies `ℵ₁ ≤ #X ≤ 2^{ℵ₁}`, which under GCH (`2^{ℵ₁} = ℵ₂`)
   forces `#X = ℵ₁` or `#X = 2^{ℵ₁}`.
4. `TBE-OP-0973` (`SigmaTwoGtContinuumEquivCH`, under CH) &
   `TBE-OP-1712` (`AllSigmaNGtContinuumEquivCH`, under CH):
   Under CH (`𝔠 = ℵ₁`), both `CHProp` and the `ℵ₁`-coloring condition on ccc graphs and
   `n`-uniform hypergraphs of size `≤ 𝔠` hold (assigning each vertex its own color).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12B

/-! ### Part 1: Nyikos's Problem 1 under CH (`TBE-OP-0008`, S-tier) -/

/-- Under CH (`𝔠 = ℵ₁`), `𝔱 = ℵ₁`, so `FranklinRajagopalan` witnesses Nyikos's Problem 1:
a separable, first-countable, countably compact, noncompact Hausdorff space (`TBE-OP-0008`). -/
theorem nyikosProblem1_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    FrontierMined.NyikosProblem1 := by
  have ht : TopologyByExample.towerNumber = ℵ₁ :=
    TopologyByExample.towerNumber_eq_aleph_one_of_continuum_eq hch
  have hfc : FirstCountableTopology TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq ht
  exact ⟨TopologyByExample.FranklinRajagopalan, inferInstance, inferInstance, inferInstance,
    hfc, inferInstance, TopologyByExample.FranklinRajagopalan.not_compactSpace⟩

/-! ### Part 2: Compact `T₂` non-sequentially-compact spaces have size `≥ 2^{ℵ₁}` (ZFC) -/

private theorem mk_omegaOne : #TopologyByExample.OmegaOne = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #TopologyByExample.OmegaOne =
      Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

/-- Cluster points of a sequence `x : ℕ → X` along a subset `A ⊆ ℕ`. -/
private def seqCluster {X : Type} [TopologicalSpace X] (x : ℕ → X) (A : Set ℕ) : Set X :=
  ⋂ N : ℕ, closure (x '' (A ∩ Set.Ici N))

private theorem seqCluster_isClosed {X : Type} [TopologicalSpace X] (x : ℕ → X) (A : Set ℕ) :
    IsClosed (seqCluster x A) :=
  isClosed_iInter fun _ => isClosed_closure

private theorem seqCluster_nonempty {X : Type} [TopologicalSpace X] [CompactSpace X]
    (x : ℕ → X) {A : Set ℕ} (hA : A.Infinite) : (seqCluster x A).Nonempty := by
  refine IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun N => closure (x '' (A ∩ Set.Ici N))) ?_ ?_ isClosed_closure.isCompact
    (fun _ => isClosed_closure)
  · intro N
    exact closure_mono (Set.image_mono (Set.inter_subset_inter_right A
      (Set.Ici_subset_Ici.mpr (Nat.le_succ N))))
  · intro N
    obtain ⟨n, hnA, hnN⟩ := hA.exists_gt N
    exact ⟨x n, subset_closure ⟨n, ⟨hnA, le_of_lt hnN⟩, rfl⟩⟩

private theorem seqCluster_subset_of_diff_finite {X : Type} [TopologicalSpace X]
    (x : ℕ → X) {A B : Set ℕ} (hfin : (A \ B).Finite) :
    seqCluster x A ⊆ seqCluster x B := by
  intro y hy
  refine Set.mem_iInter.mpr fun N => ?_
  obtain ⟨M, hM⟩ := hfin.bddAbove
  have hsub : A ∩ Set.Ici (max N (M + 1)) ⊆ B ∩ Set.Ici N := by
    intro n ⟨hnA, hnge⟩
    have hnge' : max N (M + 1) ≤ n := Set.mem_Ici.mp hnge
    refine ⟨?_, Set.mem_Ici.mpr (le_trans (le_max_left _ _) hnge')⟩
    by_contra hnB
    have hle : n ≤ M := hM ⟨hnA, hnB⟩
    have hge : M + 1 ≤ n := le_trans (le_max_right _ _) hnge'
    omega
  exact closure_mono (Set.image_mono hsub) (Set.mem_iInter.mp hy (max N (M + 1)))

/-- If `x : ℕ → X` has no convergent subsequence in compact `T₂` `X`, then `seqCluster x A` has at
least two distinct points for every infinite `A ⊆ ℕ`, so `A` splits into infinite `A₀, A₁ ⊆ A` with
disjoint cluster sets. -/
private theorem seqCluster_split {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {x : ℕ → X} (hno : ∀ (φ : ℕ → ℕ), StrictMono φ → ∀ y : X, ¬ Tendsto (x ∘ φ) atTop (𝓝 y))
    {A : Set ℕ} (hA : A.Infinite) :
    ∃ A₀ A₁ : Set ℕ, A₀.Infinite ∧ A₁.Infinite ∧ A₀ ⊆ A ∧ A₁ ⊆ A ∧
      Disjoint (seqCluster x A₀) (seqCluster x A₁) := by
  obtain ⟨a, ha⟩ := seqCluster_nonempty x hA
  have hex2 : ∃ b ∈ seqCluster x A, b ≠ a := by
    by_contra huniq
    push Not at huniq
    let φ : ℕ → ℕ := Nat.nth (· ∈ A)
    have hφ_mono : StrictMono φ := Nat.nth_strictMono hA
    have hφ_mem : ∀ k, φ k ∈ A := fun k => Nat.nth_mem_of_infinite hA k
    apply hno φ hφ_mono a
    rw [tendsto_nhds]
    intro U hUo haU
    have hbad_fin : {n ∈ A | x n ∉ U}.Finite := by
      by_contra hinf
      obtain ⟨b, hb⟩ := seqCluster_nonempty x hinf
      have hbA : b ∈ seqCluster x A := by
        have hdiff : ({n ∈ A | x n ∉ U} \ A).Finite := by
          have : {n ∈ A | x n ∉ U} \ A = ∅ := Set.sdiff_eq_empty.mpr fun _ h => h.1
          rw [this]; exact Set.finite_empty
        exact seqCluster_subset_of_diff_finite x hdiff hb
      have hba : b = a := huniq b hbA
      have hbU : b ∈ Uᶜ := by
        have hsub : x '' ({n ∈ A | x n ∉ U} ∩ Set.Ici 0) ⊆ Uᶜ := by
          rintro _ ⟨n, ⟨⟨_, hnu⟩, _⟩, rfl⟩; exact hnu
        exact hUo.isClosed_compl.closure_subset_iff.mpr hsub (Set.mem_iInter.mp hb 0)
      exact hbU (hba ▸ haU)
    obtain ⟨M, hM⟩ := hbad_fin.bddAbove
    refine Filter.eventually_atTop.mpr ⟨M + 1, fun k hk => ?_⟩
    by_contra hnot
    have hle : φ k ≤ M := hM ⟨hφ_mem k, hnot⟩
    have hge : k ≤ φ k := hφ_mono.id_le k
    omega
  obtain ⟨b, hb, hba⟩ := hex2
  obtain ⟨V₀, V₁, hV₀o, hV₁o, haV₀, hbV₁, hdisjV⟩ := t2_separation hba.symm
  obtain ⟨F₀, hF₀nhds, hF₀c, hF₀V₀⟩ := exists_mem_nhds_isClosed_subset (hV₀o.mem_nhds haV₀)
  obtain ⟨F₁, hF₁nhds, hF₁c, hF₁V₁⟩ := exists_mem_nhds_isClosed_subset (hV₁o.mem_nhds hbV₁)
  obtain ⟨U₀, hU₀F₀, hU₀o, haU₀⟩ := mem_nhds_iff.mp hF₀nhds
  obtain ⟨U₁, hU₁F₁, hU₁o, hbU₁⟩ := mem_nhds_iff.mp hF₁nhds
  let A₀ : Set ℕ := {n ∈ A | x n ∈ U₀}
  let A₁ : Set ℕ := {n ∈ A | x n ∈ U₁}
  have hA₀_inf : A₀.Infinite := Set.infinite_of_forall_exists_gt fun N => by
    have hcl := Set.mem_iInter.mp ha (N + 1)
    obtain ⟨_, hyU₀, ⟨n, ⟨hnA, hnge⟩, rfl⟩⟩ := mem_closure_iff.mp hcl U₀ hU₀o haU₀
    have hnge' : N + 1 ≤ n := Set.mem_Ici.mp hnge
    exact ⟨n, ⟨hnA, hyU₀⟩, by omega⟩
  have hA₁_inf : A₁.Infinite := Set.infinite_of_forall_exists_gt fun N => by
    have hcl := Set.mem_iInter.mp hb (N + 1)
    obtain ⟨_, hyU₁, ⟨n, ⟨hnA, hnge⟩, rfl⟩⟩ := mem_closure_iff.mp hcl U₁ hU₁o hbU₁
    have hnge' : N + 1 ≤ n := Set.mem_Ici.mp hnge
    exact ⟨n, ⟨hnA, hyU₁⟩, by omega⟩
  have hcl₀ : seqCluster x A₀ ⊆ F₀ := by
    intro y hy
    have hsub : x '' (A₀ ∩ Set.Ici 0) ⊆ F₀ := by
      rintro _ ⟨n, ⟨⟨_, hnU₀⟩, _⟩, rfl⟩; exact hU₀F₀ hnU₀
    exact hF₀c.closure_subset_iff.mpr hsub (Set.mem_iInter.mp hy 0)
  have hcl₁ : seqCluster x A₁ ⊆ F₁ := by
    intro y hy
    have hsub : x '' (A₁ ∩ Set.Ici 0) ⊆ F₁ := by
      rintro _ ⟨n, ⟨⟨_, hnU₁⟩, _⟩, rfl⟩; exact hU₁F₁ hnU₁
    exact hF₁c.closure_subset_iff.mpr hsub (Set.mem_iInter.mp hy 0)
  exact ⟨A₀, A₁, hA₀_inf, hA₁_inf, fun _ h => h.1, fun _ h => h.1,
    hdisjV.mono (hcl₀.trans hF₀V₀) (hcl₁.trans hF₁V₁)⟩

/-- Countable pseudo-intersection of a `⊆*`-decreasing countable family of infinite sets in `ℕ`. -/
private theorem exists_pseudoIntersection_of_chain {ι : Type} [Countable ι] [Nonempty ι]
    (B : ι → Set ℕ) (hinf : ∀ i, (B i).Infinite)
    (hdir : ∀ i j, ∃ k, (B k \ B i).Finite ∧ (B k \ B j).Finite) :
    ∃ D : Set ℕ, D.Infinite ∧ ∀ i, (D \ B i).Finite := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  have hfin_inter : ∀ k : ℕ, (⋂ j ∈ Finset.range (k + 1), B (e j)).Infinite := by
    intro k
    have hup : ∀ F : Finset ι, ∃ m : ι, ∀ i ∈ F, (B m \ B i).Finite := by
      intro F
      induction F using Finset.cons_induction with
      | empty => exact ⟨Classical.arbitrary ι, by simp⟩
      | cons a s has ih =>
        obtain ⟨m₀, hm₀⟩ := ih
        obtain ⟨m, hma, hmm₀⟩ := hdir a m₀
        refine ⟨m, fun i hi => ?_⟩
        rcases Finset.mem_cons.mp hi with rfl | his
        · exact hma
        · exact (hmm₀.union (hm₀ i his)).subset fun n ⟨hnm, hni⟩ => by
            by_cases hnm₀ : n ∈ B m₀
            · exact Or.inr ⟨hnm₀, hni⟩
            · exact Or.inl ⟨hnm, hnm₀⟩
    obtain ⟨m, hm⟩ := hup ((Finset.range (k + 1)).image e)
    have hdiff : (B m \ ⋂ j ∈ Finset.range (k + 1), B (e j)).Finite := by
      have hsub : B m \ ⋂ j ∈ Finset.range (k + 1), B (e j) ⊆
          ⋃ j ∈ Finset.range (k + 1), B m \ B (e j) := by
        intro n ⟨hnm, hnot⟩
        simp only [mem_iInter] at hnot
        push Not at hnot
        obtain ⟨j, hj, hnj⟩ := hnot
        exact Set.mem_iUnion₂.mpr ⟨j, hj, hnm, hnj⟩
      exact ((Finset.range (k + 1)).finite_toSet.biUnion fun j hj =>
        hm (e j) (Finset.mem_image_of_mem e hj)).subset hsub
    exact ((hinf m).sdiff hdiff).mono fun n hn => by
      by_contra hni; exact hn.2 ⟨hn.1, hni⟩
  have hpick : ∀ k : ℕ, ∃ n : ℕ, k ≤ n ∧ n ∈ ⋂ j ∈ Finset.range (k + 1), B (e j) := fun k => by
    obtain ⟨n, hn, hgt⟩ := (hfin_inter k).exists_gt k
    exact ⟨n, le_of_lt hgt, hn⟩
  choose d hdge hdmem using hpick
  refine ⟨Set.range d, Set.infinite_of_forall_exists_gt fun m =>
      ⟨d (m + 1), ⟨m + 1, rfl⟩, Nat.lt_of_succ_le (hdge (m + 1))⟩, fun i => ?_⟩
  obtain ⟨j, rfl⟩ := he i
  refine ((Finset.range j).finite_toSet.image d).subset ?_
  rintro _ ⟨⟨k, rfl⟩, hnot⟩
  refine ⟨k, Finset.mem_coe.mpr (Finset.mem_range.mpr ?_), rfl⟩
  by_contra hge
  exact hnot (Set.mem_iInter₂.mp (hdmem k) j (Finset.mem_range.mpr (by omega)))

/-- Every compact Hausdorff space that is not sequentially compact has cardinality at least
`2^{ℵ₁}` (ZFC `2^{<ω₁}` splitting tree on `ℕ`). -/
private theorem two_pow_aleph_one_le_mk_of_compact_t2_not_seqCompact
    {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hns : ¬ SeqCompactSpace X) :
    (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) ≤ #X := by
  have hex_seq : ∃ x : ℕ → X,
      ∀ (φ : ℕ → ℕ), StrictMono φ → ∀ y : X, ¬ Tendsto (x ∘ φ) atTop (𝓝 y) := by
    by_contra hall
    push Not at hall
    apply hns
    refine ⟨fun x _ => ?_⟩
    obtain ⟨φ, hφ, y, hy⟩ := hall x
    exact ⟨y, Set.mem_univ y, φ, hφ, hy⟩
  obtain ⟨x, hno⟩ := hex_seq
  classical
  let child (A : Set ℕ) (dir : Bool) : Set ℕ :=
    if h : A.Infinite then
      let hs := seqCluster_split hno h
      if dir then Classical.choose (Classical.choose_spec hs) else Classical.choose hs
    else ∅
  have hchild : ∀ (A : Set ℕ) (h : A.Infinite),
      (child A false).Infinite ∧ (child A true).Infinite ∧
      child A false ⊆ A ∧ child A true ⊆ A ∧
      Disjoint (seqCluster x (child A false)) (seqCluster x (child A true)) := fun A h => by
    simp only [child, dite_eq_left h, Bool.false_eq_true, ↓reduceIte]
    exact Classical.choose_spec (Classical.choose_spec (seqCluster_split hno h))
  let stepNode (b : TopologyByExample.OmegaOne → Bool) (α : TopologyByExample.OmegaOne)
      (prev : ∀ β < α, Set ℕ) : Set ℕ :=
    if hIio : (Set.Iio α).Nonempty then
      let B : Set.Iio α → Set ℕ := fun β => child (prev β.val β.property) (b β.val)
      if h : ∃ D : Set ℕ, D.Infinite ∧ ∀ β : Set.Iio α, (D \ B β).Finite then
        Classical.choose h
      else ∅
    else Set.univ
  let node (b : TopologyByExample.OmegaOne → Bool) : TopologyByExample.OmegaOne → Set ℕ :=
    WellFoundedLT.fix fun α ih => stepNode b α ih
  have hnode_eq : ∀ b α, node b α = stepNode b α (fun β _ => node b β) := fun b α => by
    conv_lhs => unfold node; rw [WellFoundedLT.fix_eq]
  have hnode_prop : ∀ b α,
      (node b α).Infinite ∧
      ∀ β < α, (node b α \ child (node b β) (b β)).Finite := fun b α => by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hnode_eq b α]
      dsimp only [stepNode]
      by_cases hIio : (Set.Iio α).Nonempty
      · simp only [dite_eq_left hIio]
        have : Countable (Set.Iio α) := (TopologyByExample.OmegaOne.countable_Iio α).to_subtype
        have : Nonempty (Set.Iio α) := hIio.to_subtype
        let B : Set.Iio α → Set ℕ := fun β => child (node b β.val) (b β.val)
        have hBinf : ∀ β : Set.Iio α, (B β).Infinite := fun β => by
          cases hb : b β.val
          · simpa only [B, hb] using (hchild _ (ih β.val β.property).1).1
          · simpa only [B, hb] using (hchild _ (ih β.val β.property).1).2.1
        have hBsub : ∀ β : Set.Iio α, B β ⊆ node b β.val := fun β => by
          cases hb : b β.val
          · simpa only [B, hb] using (hchild _ (ih β.val β.property).1).2.2.1
          · simpa only [B, hb] using (hchild _ (ih β.val β.property).1).2.2.2.1
        have hBdir : ∀ β₁ β₂ : Set.Iio α, ∃ γ : Set.Iio α,
            (B γ \ B β₁).Finite ∧ (B γ \ B β₂).Finite := fun β₁ β₂ => by
          rcases le_total β₁.val β₂.val with hle | hle
          · refine ⟨β₂, ?_, by simp⟩
            rcases lt_or_eq_of_le hle with hlt | hEq
            · exact ((ih β₂.val β₂.property).2 β₁.val hlt).subset
                (Set.sdiff_subset_sdiff_left (hBsub β₂))
            · have : β₁ = β₂ := Subtype.ext hEq; subst this; simp
          · refine ⟨β₁, by simp, ?_⟩
            rcases lt_or_eq_of_le hle with hlt | hEq
            · exact ((ih β₁.val β₁.property).2 β₂.val hlt).subset
                (Set.sdiff_subset_sdiff_left (hBsub β₁))
            · have : β₂ = β₁ := Subtype.ext hEq; subst this; simp
        have hex : ∃ D : Set ℕ, D.Infinite ∧
            ∀ β : Set.Iio α, (D \ child (node b β.val) (b β.val)).Finite :=
          exists_pseudoIntersection_of_chain B hBinf hBdir
        simp only [dite_eq_left hex]
        have hsp := Classical.choose_spec hex
        exact ⟨hsp.1, fun β hβ => hsp.2 ⟨β, hβ⟩⟩
      · simp only [dite_eq_right hIio]
        exact ⟨Set.infinite_univ, fun β hβ => (hIio ⟨β, hβ⟩).elim⟩
  have hnode_agree : ∀ (b₁ b₂ : TopologyByExample.OmegaOne → Bool)
      (α : TopologyByExample.OmegaOne),
      (∀ β < α, b₁ β = b₂ β) → node b₁ α = node b₂ α := fun b₁ b₂ α => by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      intro hEq
      rw [hnode_eq b₁ α, hnode_eq b₂ α]
      dsimp only [stepNode]
      by_cases hIio : (Set.Iio α).Nonempty
      · simp only [dite_eq_left hIio]
        have hfun : ∀ β : Set.Iio α,
            child (node b₁ β.val) (b₁ β.val) = child (node b₂ β.val) (b₂ β.val) := fun β => by
          rw [ih β.val β.property (fun γ hγ => hEq γ (hγ.trans β.property)), hEq β.val β.property]
        simp only [hfun]
      · simp only [dite_eq_right hIio]
  have hbranch_ne : ∀ b : TopologyByExample.OmegaOne → Bool,
      (⋂ α : TopologyByExample.OmegaOne, seqCluster x (node b α)).Nonempty := fun b => by
    have hdir : Directed (· ⊇ ·) (fun α => seqCluster x (node b α)) := fun α₁ α₂ => by
      rcases le_total α₁ α₂ with hle | hle
      · refine ⟨α₂, ?_, Subset.rfl⟩
        rcases lt_or_eq_of_le hle with hlt | rfl
        · have hch_sub : child (node b α₁) (b α₁) ⊆ node b α₁ := by
            cases hb : b α₁
            · exact (hchild _ (hnode_prop b α₁).1).2.2.1
            · exact (hchild _ (hnode_prop b α₁).1).2.2.2.1
          exact seqCluster_subset_of_diff_finite x
            (((hnode_prop b α₂).2 α₁ hlt).subset (Set.sdiff_subset_sdiff_right hch_sub))
        · exact Subset.rfl
      · refine ⟨α₁, Subset.rfl, ?_⟩
        rcases lt_or_eq_of_le hle with hlt | rfl
        · have hch_sub : child (node b α₂) (b α₂) ⊆ node b α₂ := by
            cases hb : b α₂
            · exact (hchild _ (hnode_prop b α₂).1).2.2.1
            · exact (hchild _ (hnode_prop b α₂).1).2.2.2.1
          exact seqCluster_subset_of_diff_finite x
            (((hnode_prop b α₁).2 α₂ hlt).subset (Set.sdiff_subset_sdiff_right hch_sub))
        · exact Subset.rfl
    exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun α => seqCluster x (node b α)) hdir
      (fun α => seqCluster_nonempty x (hnode_prop b α).1)
      (fun α => (seqCluster_isClosed x _).isCompact)
      (fun α => seqCluster_isClosed x _)
  let pt : (TopologyByExample.OmegaOne → Bool) → X := fun b => Classical.choose (hbranch_ne b)
  have hpt_mem : ∀ b α, pt b ∈ seqCluster x (node b α) := fun b α =>
    Set.mem_iInter.mp (Classical.choose_spec (hbranch_ne b)) α
  have hex_gt : ∀ α : TopologyByExample.OmegaOne, ∃ α' : TopologyByExample.OmegaOne, α < α' := by
    intro α
    by_contra hnone; push Not at hnone
    have hcnt : (Set.univ : Set TopologyByExample.OmegaOne).Countable :=
      (TopologyByExample.OmegaOne.countable_Iic α).mono fun β _ => hnone β
    have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
      rw [← Cardinal.mk_univ]; exact Cardinal.le_aleph0_iff_set_countable.mpr hcnt
    exact not_lt_of_ge (mk_omegaOne ▸ hle) Cardinal.aleph0_lt_aleph_one
  have hpt_inj : Injective pt := fun b₁ b₂ hEq => by
    funext α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      by_contra hα_ne
      have hagree : node b₁ α = node b₂ α := hnode_agree b₁ b₂ α ih
      obtain ⟨α', hα'⟩ := hex_gt α
      have h1 : pt b₁ ∈ seqCluster x (child (node b₁ α) (b₁ α)) :=
        seqCluster_subset_of_diff_finite x ((hnode_prop b₁ α').2 α hα') (hpt_mem b₁ α')
      have h2 : pt b₂ ∈ seqCluster x (child (node b₁ α) (b₂ α)) :=
        hagree ▸ seqCluster_subset_of_diff_finite x ((hnode_prop b₂ α').2 α hα') (hpt_mem b₂ α')
      rw [hEq] at h1
      have hdisj := (hchild (node b₁ α) (hnode_prop b₁ α).1).2.2.2.2
      cases hb1 : b₁ α <;> cases hb2 : b₂ α
      · exact hα_ne (hb1.trans hb2.symm)
      · rw [hb1] at h1; rw [hb2] at h2; exact Set.disjoint_left.mp hdisj h1 h2
      · rw [hb1] at h1; rw [hb2] at h2; exact Set.disjoint_left.mp hdisj h2 h1
      · exact hα_ne (hb1.trans hb2.symm)
  have hcard := Cardinal.mk_le_of_injective hpt_inj
  simpa only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_bool, mk_omegaOne] using hcard

/-- Under CH (`𝔠 = ℵ₁`), every compact Hausdorff space of cardinality `≤ 𝔠` is sequentially
compact, refuting `CompactHausdorffFrontierCardAtMostCNotSeqCompact` (`TBE-OP-4944`). -/
theorem compactHausdorffFrontierCardAtMostCNotSeqCompact_not_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ FrontierMined.CompactHausdorffFrontierCardAtMostCNotSeqCompact := by
  rintro ⟨X, _, _, _, hcard, hns⟩
  have hle := (two_pow_aleph_one_le_mk_of_compact_t2_not_seqCompact hns).trans hcard
  rw [hch] at hle
  exact not_lt_of_ge hle (Cardinal.cantor ℵ₁)

/-- Under CH, refutes `ChFrontier02CardLeCAndCountTightAndNotSeqCompact` (`TBE-OP-4522`). -/
theorem chFrontier02CardLeCAndCountTightAndNotSeqCompact_not_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ FrontierMined.ChFrontier02CardLeCAndCountTightAndNotSeqCompact := by
  rintro ⟨X, _, _, _, hcard, _, hns⟩
  exact compactHausdorffFrontierCardAtMostCNotSeqCompact_not_of_ch hch
    ⟨X, inferInstance, inferInstance, inferInstance, hcard, hns⟩

/-- Under CH, refutes `ChFrontier12CardLeCAndNotSeqCompactAndT5` (`TBE-OP-4532`). -/
theorem chFrontier12CardLeCAndNotSeqCompactAndT5_not_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ FrontierMined.ChFrontier12CardLeCAndNotSeqCompactAndT5 := by
  rintro ⟨X, _, _, _, hcard, hns, _⟩
  exact compactHausdorffFrontierCardAtMostCNotSeqCompact_not_of_ch hch
    ⟨X, inferInstance, inferInstance, inferInstance, hcard, hns⟩

/-- Under CH, refutes `ChFrontier35CardLeCAndNotSeqCompactAndHsep` (`TBE-OP-4836`). -/
theorem chFrontier35CardLeCAndNotSeqCompactAndHsep_not_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ FrontierMined.ChFrontier35CardLeCAndNotSeqCompactAndHsep := by
  rintro ⟨X, _, _, _, hcard, hns, _⟩
  exact compactHausdorffFrontierCardAtMostCNotSeqCompact_not_of_ch hch
    ⟨X, inferInstance, inferInstance, inferInstance, hcard, hns⟩

/-- Under CH, refutes `Curated100Frontier7786` (dyadic of size `𝔠`, not sequentially compact;
`TBE-OP-7786`). -/
theorem curated100Frontier7786_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ FrontierMined.Curated100Frontier7786 := by
  rintro ⟨X, _, hcard, hdyad, hns⟩
  obtain ⟨hcomp, ht2, _⟩ := hdyad.out
  exact compactHausdorffFrontierCardAtMostCNotSeqCompact_not_of_ch hch
    ⟨X, inferInstance, hcomp, ht2, hcard.le, hns⟩

/-! ### Part 3: Compact Hausdorff weight-`ℵ₁` cardinality dichotomy under GCH (`TBE-OP-4245`) -/

/-- Every countable compact Hausdorff space has countable weight. -/
private theorem topWeight_le_aleph0_of_countable_compact_t2
    {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] (hcnt : #X ≤ ℵ₀) :
    topWeight X ≤ ℵ₀ := by
  have : Countable X := Cardinal.le_aleph0_iff_set_countable.mp
    (by simpa [Cardinal.mk_univ] using hcnt) |>.to_subtype |>
    fun h => (Equiv.Set.univ X).countable_iff.mp h
  classical
  let sep (p : X × X) : Set X × Set X :=
    if h : p.1 ≠ p.2 then
      let hs := t2_separation h
      (Classical.choose hs, Classical.choose (Classical.choose_spec hs))
    else (Set.univ, Set.univ)
  have hsep : ∀ x y : X, x ≠ y →
      IsOpen (sep (x, y)).1 ∧ IsOpen (sep (x, y)).2 ∧
      x ∈ (sep (x, y)).1 ∧ y ∈ (sep (x, y)).2 ∧
      Disjoint (sep (x, y)).1 (sep (x, y)).2 := fun x y hxy => by
    simp only [sep, dite_eq_left hxy]
    exact Classical.choose_spec (Classical.choose_spec (t2_separation hxy))
  let subB : Set (Set X) :=
    insert Set.univ (Set.range (fun p : X × X => (sep p).1) ∪
      Set.range (fun p : X × X => (sep p).2))
  have hsubB_cnt : subB.Countable :=
    ((Set.countable_range _).union (Set.countable_range _)).insert _
  have : Countable subB := hsubB_cnt.to_subtype
  let B : Set (Set X) := Set.range fun F : Finset subB => ⋂ U ∈ F, U.val
  have hB_cnt : B.Countable := Set.countable_range _
  have hB_basis : TopologicalSpace.IsTopologicalBasis B := by
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨F, rfl⟩
      refine isOpen_biInter_finset fun U _ => ?_
      rcases U.property with hU | ⟨p, hU⟩ | ⟨p, hU⟩
      · rw [hU]; exact isOpen_univ
      · rw [← hU]
        by_cases hp : p.1 ≠ p.2
        · exact (hsep p.1 p.2 hp).1
        · simp only [sep, dite_eq_right hp]; exact isOpen_univ
      · rw [← hU]
        by_cases hp : p.1 ≠ p.2
        · exact (hsep p.1 p.2 hp).2.1
        · simp only [sep, dite_eq_right hp]; exact isOpen_univ
    · intro x W hxW hWo
      have hWc_comp : IsCompact Wᶜ := hWo.isClosed_compl.isCompact
      have hcov : Wᶜ ⊆ ⋃ y : ↥(Wᶜ), (sep (x, y.val)).2 := fun y hy => by
        have hxy : x ≠ y := fun h => hy (h ▸ hxW)
        exact Set.mem_iUnion.mpr ⟨⟨y, hy⟩, (hsep x y hxy).2.2.2.1⟩
      have hopen : ∀ y : ↥(Wᶜ), IsOpen (sep (x, y.val)).2 := fun y =>
        (hsep x y.val (fun h => y.property (h ▸ hxW))).2.1
      obtain ⟨t, ht⟩ := hWc_comp.elim_finite_subcover _ hopen hcov
      let F : Finset subB := t.image fun y =>
        ⟨(sep (x, y.val)).1, Or.inr (Or.inl ⟨(x, y.val), rfl⟩)⟩
      refine ⟨⋂ U ∈ F, U.val, ⟨F, rfl⟩, ?_, ?_⟩
      · refine Set.mem_iInter₂.mpr fun U hUF => ?_
        obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hUF
        exact (hsep x y.val (fun h => y.property (h ▸ hxW))).2.2.1
      · intro z hz
        by_contra hzW
        obtain ⟨y, hyt, hzy⟩ := Set.mem_iUnion₂.mp (ht hzW)
        have hzx : z ∈ (sep (x, y.val)).1 := Set.mem_iInter₂.mp hz
          ⟨(sep (x, y.val)).1, Or.inr (Or.inl ⟨(x, y.val), rfl⟩)⟩
          (Finset.mem_image_of_mem _ hyt)
        exact Set.disjoint_left.mp
          (hsep x y.val (fun h => y.property (h ▸ hxW))).2.2.2.2 hzx hzy
  have hmem : #B ∈ {κ : Cardinal.{0} | ∃ B' : Set (Set X),
      TopologicalSpace.IsTopologicalBasis B' ∧ #B' = κ} := ⟨B, hB_basis, rfl⟩
  exact (csInf_le' hmem).trans (Cardinal.le_aleph0_iff_set_countable.mpr hB_cnt)

/-- Every `T₁` space satisfies `#X ≤ 2^{topWeight X}`. -/
private theorem mk_le_two_pow_topWeight {X : Type} [TopologicalSpace X] [T1Space X] :
    #X ≤ (2 : Cardinal.{0}) ^ topWeight X := by
  let S : Set Cardinal.{0} :=
    {κ | ∃ B : Set (Set X), TopologicalSpace.IsTopologicalBasis B ∧ #B = κ}
  have hSne : S.Nonempty := ⟨#{U : Set X | IsOpen U}, {U | IsOpen U},
    TopologicalSpace.isTopologicalBasis_opens, rfl⟩
  have hmem : sInf S ∈ S := by
    by_contra hnot
    have hlt : ∀ κ ∈ S, Order.succ (sInf S) ≤ κ := fun κ hκ =>
      Order.succ_le_of_lt (lt_of_le_of_ne (csInf_le' hκ) (fun h => hnot (h ▸ hκ)))
    exact not_lt_of_ge (le_csInf hSne hlt) (Order.lt_succ (sInf S))
  obtain ⟨B, hB, hBcard⟩ := hmem
  have hinj : Injective (fun x : X => ({U : B | x ∈ U.val} : Set B)) := fun x y hEq => by
    by_contra hxy
    obtain ⟨U, hUB, hxU, hUsub⟩ := hB.exists_subset_of_mem_open (show x ∈ ({y}ᶜ : Set X) from hxy)
      isClosed_singleton.isOpen_compl
    have hyU : y ∈ U := by
      dsimp only at hEq
      have : (⟨U, hUB⟩ : B) ∈ {V : B | x ∈ V.val} := hxU
      rw [hEq] at this
      exact this
    exact hUsub hyU rfl
  have hle := Cardinal.mk_le_of_injective hinj
  change #X ≤ (2 : Cardinal.{0}) ^ sInf S
  simpa only [Cardinal.mk_set, hBcard] using hle

/-- Under GCH (`2^κ = κ⁺` for all infinite `κ`), every compact Hausdorff space of weight `ℵ₁` has
cardinality either `ℵ₁` or `2^{ℵ₁}` (`TBE-OP-4245`). -/
theorem compactT2WeightAlephOneDichotomy_of_gch
    (hgch : ∀ κ : Cardinal.{0}, ℵ₀ ≤ κ → (2 : Cardinal.{0}) ^ κ = Order.succ κ) :
    CardinalInvariantsAndPartitions.CompactT2WeightAlephOneDichotomy := by
  intro X _ _ _ hw
  have hunc : ¬ #X ≤ ℵ₀ := fun hcnt =>
    not_lt_of_ge (hw ▸ topWeight_le_aleph0_of_countable_compact_t2 hcnt)
      Cardinal.aleph0_lt_aleph_one
  have hge : ℵ₁ ≤ #X := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt (lt_of_not_ge hunc)
  have hle : #X ≤ (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) := hw ▸ mk_le_two_pow_topWeight
  have h2a1 : (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) = Order.succ (ℵ₁ : Cardinal.{0}) :=
    hgch ℵ₁ Cardinal.aleph0_lt_aleph_one.le
  rw [h2a1] at hle
  rcases lt_or_eq_of_le hle with hlt | hEq
  · exact Or.inl (le_antisymm (Order.lt_succ_iff.mp hlt) hge)
  · exact Or.inr (hEq.trans h2a1.symm)

/-! ### Part 4: Todorčević `Σ₂ > 𝔠 ↔ CH` and `∀ n ≥ 2, Σ_n > 𝔠 ↔ CH` under CH (`0973`, `1712`) -/

/-- Under CH (`𝔠 = ℵ₁`), `Σ₂ > 𝔠 ↔ CH` holds (`TBE-OP-0973`). -/
theorem sigmaTwoGtContinuumEquivCH_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.SigmaTwoGtContinuumEquivCH := by
  refine ⟨fun _ => hch, fun _ V E hV _ hirrefl _ => ?_⟩
  refine ⟨V, id, hV.trans hch.le, fun x y hxy hEq => ?_⟩
  dsimp only [id] at hEq
  subst hEq
  exact hirrefl x hxy

/-- Under CH (`𝔠 = ℵ₁`), `(∀ n ≥ 2, Σ_n > 𝔠) ↔ CH` holds (`TBE-OP-1712`). -/
theorem allSigmaNGtContinuumEquivCH_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.AllSigmaNGtContinuumEquivCH := by
  refine ⟨fun _ => hch, fun _ n hn V E hV hcard _ => ?_⟩
  refine ⟨V, id, hV.trans hch.le, fun e he => ?_⟩
  have h1 : 1 < e.card := by rw [hcard e he]; omega
  obtain ⟨x, hx, y, hy, hxy⟩ := Finset.one_lt_card.mp h1
  exact ⟨x, hx, y, hy, hxy⟩

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12B
