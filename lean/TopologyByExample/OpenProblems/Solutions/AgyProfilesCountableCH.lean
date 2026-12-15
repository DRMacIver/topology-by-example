/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Baire.LocallyCompactRegular
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.CompatibleGroupSeparation
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Realcompact

/-!
# Countable-space ZFC theorems and CH consistency refutations for `Curated100` (`|X| < 𝔠`)

Proves five self-contained ZFC theorems about countable topological spaces and applies them under
the Continuum Hypothesis (`𝔠 = ℵ₁`, where `#X < 𝔠 ↔ Countable X`) to obtain 22 `consistent_not`
half-award refutations (`+170` points total):

1. **Countable sequentially discrete spaces**: every countable compact subset of a sequentially
   discrete space is finite (recursive diagonalization against convergence), whence every countable
   sequentially discrete space is `AnticompactSpace`, `KCSpace`, `KCSquare`, `CoherentSpace`, and
   `WellFilteredSpace` (`TBE-OP-7432, 7444, 7449, 7589, 7826`).
2. **Countable `T₁` spaces are metacompact**: enumerating `X` and deleting finite initial segments
   yields a point-finite open refinement of any open cover (`TBE-OP-9788, 10518`).
3. **Sierpiński's partition theorem on `[0, 1]`**: no nontrivial continuum `[0, 1]` can be
   partitioned into `≥ 2` countably many pairwise disjoint closed sets (proved via
   `connectedComponentIn` and the Baire Category Theorem), whence every countable `T₁` space is
   `TotallyPathDisconnectedSpace` (`TBE-OP-8907`).
4. **Countable regular spaces**: direct ZFC proofs that every countable `RegularSpace` is
   `NormalSpace`, `CompletelyNormalSpace`, `ParacompactSpace`, `HereditarilyParacompactSpace`,
   `FullyT4Space`, `CountablyParacompactSpace`, `MetacompactSpace`, and
   `CountablyMetacompactSpace` (`TBE-OP-8688, 8698, 8699, 8962, 9047, 9315, 9362, 9510, 9600,
   9669, 10830, 10953, 11102`).
5. **Countable compact Hausdorff spaces are scattered**: Baire Category on `closure s` shows no
   nonempty preperfect subset exists (`TBE-OP-11101`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesCountableCH

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-- Under CH (`𝔠 = ℵ₁`), `#X < 𝔠` implies `Countable X`. -/
theorem countable_of_mk_lt_continuum_of_ch {X : Type} (hCH : Cardinal.continuum.{0} = ℵ₁)
    (hcard : #X < 𝔠) : Countable X := by
  rw [hCH, ← Cardinal.succ_aleph0] at hcard
  exact Cardinal.mk_le_aleph0_iff.mp (Order.le_of_lt_succ hcard)

/-! ### Part 1: Countable sequentially discrete spaces -/

/-- Every sequentially discrete space is `T₁`. -/
theorem t1Space_of_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [SequentiallyDiscreteSpace X] : T1Space X := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro y hy
  by_contra hnot
  have htend : Tendsto (fun _ : ℕ ↦ x) atTop (𝓝 y) := by
    rw [tendsto_nhds]
    intro U hUo hyU
    refine Eventually.of_forall fun _ ↦ ?_
    by_contra hxU
    exact hnot (Filter.mem_of_superset (hUo.mem_nhds hyU) fun z hz hzx ↦ hxU (hzx ▸ hz))
  obtain ⟨_, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ y htend).exists
  exact hy hn.symm

/-- Every countable compact subset of a sequentially discrete space is finite. -/
theorem finite_of_isCompact_of_countable_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [SequentiallyDiscreteSpace X] {K : Set X} (hKc : IsCompact K) (hKcnt : K.Countable) :
    K.Finite := by
  by_contra hKinf
  have hKinf' : K.Infinite := hKinf
  have hne : K.Nonempty := hKinf'.nonempty
  obtain ⟨enum, henum⟩ := hKcnt.exists_eq_range hne
  -- Given any infinite subset `A ⊆ K` and any point `x : X`, there is an open `U ∋ x`
  -- such that `A \ U` is still infinite.
  have hstep : ∀ (x : X) (A : Set X), A.Infinite → A ⊆ K →
      ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (A \ U).Infinite := fun x A hAinf _ ↦ by
    have _ : Infinite A := Set.infinite_coe_iff.mpr hAinf
    let e : ℕ ↪ A := Infinite.natEmbedding A
    let u : ℕ → X := fun n ↦ (e n).val
    have hu_inj : Function.Injective u := Subtype.val_injective.comp e.injective
    have hnot_tend : ¬ Tendsto u atTop (𝓝 x) := by
      intro htend
      obtain ⟨N, hN⟩ := eventually_atTop.mp
        (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u x htend)
      have h01 : u N = u (N + 1) := (hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm
      exact absurd (hu_inj h01) (by omega)
    rw [tendsto_nhds] at hnot_tend
    push Not at hnot_tend
    obtain ⟨U, hUo, hxU, hfreq⟩ := hnot_tend
    refine ⟨U, hUo, hxU, ?_⟩
    have hinf_nat : {n : ℕ | u n ∉ U}.Infinite := by
      have hfreq' : ∃ᶠ n in atTop, u n ∉ U := Filter.not_eventually.mp hfreq
      rw [Set.infinite_iff_exists_gt]
      intro m
      obtain ⟨n, hnm, hnU⟩ := Filter.frequently_atTop.mp hfreq' (m + 1)
      exact ⟨n, hnU, by omega⟩
    have hsub : u '' {n : ℕ | u n ∉ U} ⊆ A \ U := by
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨(e n).property, hn⟩
    exact (hinf_nat.image hu_inj.injOn).mono hsub
  -- Recursively choose open `U n ∋ enum n` so `A (n + 1) := A n \ U n` stays infinite.
  let build : ℕ → Σ' (A : Set X), A.Infinite ∧ A ⊆ K :=
    Nat.rec ⟨K, hKinf', Subset.rfl⟩ fun n st ↦
      let U := Classical.choose (hstep (enum n) st.1 st.2.1 st.2.2)
      let hU := Classical.choose_spec (hstep (enum n) st.1 st.2.1 st.2.2)
      ⟨st.1 \ U, hU.2.2, sdiff_subset.trans st.2.2⟩
  let U : ℕ → Set X := fun n ↦
    Classical.choose (hstep (enum n) (build n).1 (build n).2.1 (build n).2.2)
  have hUo : ∀ n : ℕ, IsOpen (U n) := fun n ↦
    (Classical.choose_spec (hstep (enum n) (build n).1 (build n).2.1 (build n).2.2)).1
  have hUmem : ∀ n : ℕ, enum n ∈ U n := fun n ↦
    (Classical.choose_spec (hstep (enum n) (build n).1 (build n).2.1 (build n).2.2)).2.1
  have hA_anti : ∀ {m n : ℕ}, m ≤ n → (build n).1 ⊆ (build m).1 := by
    intro m n hmn
    induction n with
    | zero =>
      have hm0 : m = 0 := Nat.eq_zero_of_le_zero hmn
      subst hm0
      exact Subset.rfl
    | succ n ih =>
      rcases eq_or_lt_of_le hmn with rfl | hlt
      · exact Subset.rfl
      · exact sdiff_subset.trans (ih (Nat.lt_succ_iff.mp hlt))
  have hA_disj : ∀ {m n : ℕ}, m < n → Disjoint (build n).1 (U m) := by
    intro m n hmn
    rw [Set.disjoint_left]
    intro x hx hxU
    have hx' : x ∈ (build (m + 1)).1 := hA_anti (Nat.succ_le_of_lt hmn) hx
    exact hx'.2 hxU
  have hcov : K ⊆ ⋃ n : ℕ, U n := by
    intro x hx
    rw [henum] at hx
    obtain ⟨n, rfl⟩ := hx
    exact mem_iUnion.mpr ⟨n, hUmem n⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover U hUo hcov
  obtain ⟨M, hM⟩ := t.bddAbove
  obtain ⟨x, hxA⟩ := (build (M + 1)).2.1.nonempty
  have hxK : x ∈ K := (build (M + 1)).2.2 hxA
  obtain ⟨n, hnt, hxn⟩ := mem_iUnion₂.mp (ht hxK)
  have hlt : n < M + 1 := Nat.lt_succ_of_le (hM hnt)
  exact Set.disjoint_left.mp (hA_disj hlt) hxA hxn

theorem anticompactSpace_of_countable_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [Countable X] [SequentiallyDiscreteSpace X] : AnticompactSpace X :=
  ⟨fun s hs ↦ finite_of_isCompact_of_countable_sequentiallyDiscrete hs (Set.to_countable s)⟩

theorem kcSpace_of_countable_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [Countable X] [SequentiallyDiscreteSpace X] : KCSpace X := by
  have _ : T1Space X := t1Space_of_sequentiallyDiscrete
  exact ⟨fun s hs ↦ (finite_of_isCompact_of_countable_sequentiallyDiscrete hs
    (Set.to_countable s)).isClosed⟩

theorem kcSquare_of_countable_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [Countable X] [SequentiallyDiscreteSpace X] : KCSquare X := by
  have _ : SequentiallyDiscreteSpace (X × X) := ⟨fun u p hu ↦ by
    have h1 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Prod.fst ∘ u) p.1
      (continuous_fst.continuousAt.tendsto.comp hu)
    have h2 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Prod.snd ∘ u) p.2
      (continuous_snd.continuousAt.tendsto.comp hu)
    filter_upwards [h1, h2] with n hn1 hn2
    exact Prod.ext hn1 hn2⟩
  exact ⟨kcSpace_of_countable_sequentiallyDiscrete⟩

theorem coherentSpace_of_countable_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [Countable X] [SequentiallyDiscreteSpace X] : CoherentSpace X :=
  ⟨fun K₁ _ hK₁ _ _ _ ↦
    ((finite_of_isCompact_of_countable_sequentiallyDiscrete hK₁ (Set.to_countable K₁)).subset
      inter_subset_left).isCompact⟩

theorem wellFilteredSpace_of_countable_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [Countable X] [SequentiallyDiscreteSpace X] : WellFilteredSpace X := by
  refine ⟨fun 𝒦 h𝒦ne h𝒦dir h𝒦 U _ hsub ↦ ?_⟩
  obtain ⟨K₀, hK₀⟩ := h𝒦ne
  have hK₀fin : K₀.Finite :=
    finite_of_isCompact_of_countable_sequentiallyDiscrete (h𝒦 K₀ hK₀).1 (Set.to_countable K₀)
  -- For every `x ∈ K₀ \ U`, pick `K_x ∈ 𝒦` missing `x`.
  have hmiss : ∀ x ∈ K₀ \ U, ∃ K ∈ 𝒦, x ∉ K := fun x hx ↦ by
    by_contra hall
    push Not at hall
    exact hx.2 (hsub (mem_sInter.mpr hall))
  choose f hf𝒦 hfnot using hmiss
  -- Take a common lower bound `K ∈ 𝒦` below `K₀` and all finitely many `f x` for `x ∈ K₀ \ U`.
  have hDfin : (K₀ \ U).Finite := hK₀fin.subset sdiff_subset
  let F : Finset X := hDfin.toFinset
  have hcommon : ∀ (S : Finset X), (↑S : Set X) ⊆ K₀ \ U →
      ∃ K ∈ 𝒦, K ⊆ K₀ ∧ ∀ x ∈ S, x ∉ K := by
    classical
    intro S
    induction S using Finset.induction_on with
    | empty =>
      intro _
      exact ⟨K₀, hK₀, Subset.rfl, by simp⟩
    | insert a s ha ih =>
      intro hsubS
      obtain ⟨K₁, hK₁𝒦, hK₁K₀, hK₁s⟩ :=
        ih ((Finset.coe_subset.mpr (Finset.subset_insert a s)).trans hsubS)
      have haD : a ∈ K₀ \ U := hsubS (Finset.mem_insert_self a s)
      obtain ⟨K₂, hK₂𝒦, hK₂K₁, hK₂fa⟩ := h𝒦dir K₁ hK₁𝒦 (f a haD) (hf𝒦 a haD)
      refine ⟨K₂, hK₂𝒦, hK₂K₁.trans hK₁K₀, fun x hx ↦ ?_⟩
      rcases Finset.mem_insert.mp hx with rfl | hxs
      · exact fun hmem ↦ hfnot x haD (hK₂fa hmem)
      · exact fun hmem ↦ hK₁s x hxs (hK₂K₁ hmem)
  obtain ⟨K, hK𝒦, hKK₀, hKmiss⟩ := hcommon F (by intro x hx; exact hDfin.mem_toFinset.mp hx)
  refine ⟨K, hK𝒦, fun x hxK ↦ ?_⟩
  by_contra hxU
  exact hKmiss x (hDfin.mem_toFinset.mpr ⟨hKK₀ hxK, hxU⟩) hxK

/-! ### Part 2: Countable `T₁` spaces are metacompact -/

/-- Every countable `T₁` space is metacompact. -/
theorem metacompactSpace_of_countable_t1 {X : Type*} [TopologicalSpace X]
    [Countable X] [T1Space X] : MetacompactSpace X := by
  classical
  refine ⟨fun U hUo hcov ↦ ?_⟩
  rcases isEmpty_or_nonempty X with hE | hNE
  · refine ⟨∅, by simp, ?_, fun x ↦ isEmptyElim x, by simp⟩
    ext x
    exact isEmptyElim x
  · obtain ⟨e, he⟩ := exists_surjective_nat X
    have hpick : ∀ n : ℕ, ∃ u ∈ U, e n ∈ u := fun n ↦
      mem_sUnion.mp (hcov.symm ▸ mem_univ (e n))
    choose u huU heu using hpick
    let v : ℕ → Set X := fun n ↦ u n \ (e '' {k : ℕ | k < n})
    refine ⟨range v, ?_, ?_, fun x ↦ ?_, ?_⟩
    · rintro _ ⟨n, rfl⟩
      have hfin : (e '' {k : ℕ | k < n}).Finite := (Set.finite_lt_nat n).image e
      exact (hUo (u n) (huU n)).sdiff hfin.isClosed
    · ext x
      simp only [mem_sUnion, mem_range, mem_univ, iff_true]
      have hex : ∃ n : ℕ, e n = x := he x
      let n₀ : ℕ := Nat.find hex
      have hn₀ : e n₀ = x := Nat.find_spec hex
      refine ⟨v n₀, ⟨n₀, rfl⟩, hn₀ ▸ heu n₀, ?_⟩
      rintro ⟨k, hkn₀, hke⟩
      exact Nat.find_min hex (show k < n₀ from hkn₀) hke
    · obtain ⟨k, rfl⟩ := he x
      have hfin : {n : ℕ | e k ∈ v n}.Finite :=
        (Set.finite_le_nat k).subset fun n hn ↦ by
          by_contra hgt
          have hkn : k < n := Nat.lt_of_not_le hgt
          exact hn.2 ⟨k, hkn, rfl⟩
      have hsub : {w : range v | e k ∈ (w : Set X)} ⊆
          (fun n ↦ (⟨v n, ⟨n, rfl⟩⟩ : range v)) '' {n : ℕ | e k ∈ v n} := by
        rintro ⟨s, n, rfl⟩ hx
        exact ⟨n, hx, rfl⟩
      exact (hfin.image _).subset hsub
    · rintro _ ⟨n, rfl⟩
      exact ⟨u n, huU n, sdiff_subset⟩

/-! ### Part 3: Sierpiński's theorem — countable `T₁` spaces are totally path-disconnected -/

/-- Every countable `T₁` space is totally path-disconnected (via Sierpiński's partition theorem
on `[0, 1]`). -/
theorem totallyPathDisconnectedSpace_of_countable_t1 {X : Type*} [TopologicalSpace X]
    [Countable X] [T1Space X] : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  by_contra hxy
  let F : X → Set unitInterval := fun z ↦ γ ⁻¹' {z}
  have hFcl : ∀ z : X, IsClosed (F z) := fun z ↦ isClosed_singleton.preimage γ.continuous
  have hFdisj : ∀ {z₁ z₂ : X}, z₁ ≠ z₂ → Disjoint (F z₁) (F z₂) := fun hne ↦ by
    rw [Set.disjoint_left]
    intro t ht1 ht2
    exact hne (ht1.symm.trans ht2)
  let B : Set unitInterval := (⋃ z : X, interior (F z))ᶜ
  have hBcl : IsClosed B := (isOpen_iUnion fun z ↦ isOpen_interior).isClosed_compl
  have hBne : B.Nonempty := by
    by_contra hBe
    rw [Set.not_nonempty_iff_eq_empty] at hBe
    have hcov : (⋃ z : X, interior (F z)) = univ := compl_empty_iff.mp hBe
    let U₁ : Set unitInterval := interior (F x)
    let U₂ : Set unitInterval := ⋃ z : {z : X // z ≠ x}, interior (F z.val)
    have hU₁o : IsOpen U₁ := isOpen_interior
    have hU₂o : IsOpen U₂ := isOpen_iUnion fun _ ↦ isOpen_interior
    have hU₁₂ : U₁ ∪ U₂ = univ := by
      ext t
      simp only [mem_union, mem_univ, iff_true, U₁, U₂, mem_iUnion]
      have ht : t ∈ ⋃ z : X, interior (F z) := hcov.symm ▸ mem_univ t
      obtain ⟨z, hz⟩ := mem_iUnion.mp ht
      by_cases hzx : z = x
      · exact Or.inl (hzx ▸ hz)
      · exact Or.inr ⟨⟨z, hzx⟩, hz⟩
    have hdisj : Disjoint U₁ U₂ := by
      rw [Set.disjoint_left]
      intro t ht1 ht2
      obtain ⟨⟨z, hzx⟩, hz⟩ := mem_iUnion.mp ht2
      exact Set.disjoint_left.mp (hFdisj hzx.symm) (interior_subset ht1) (interior_subset hz)
    have hU₁_clopen : IsClopen U₁ := by
      refine ⟨?_, hU₁o⟩
      have heq : U₁ = U₂ᶜ := by
        ext t
        constructor
        · intro ht ht2
          exact Set.disjoint_left.mp hdisj ht ht2
        · intro ht2
          have ht : t ∈ U₁ ∪ U₂ := hU₁₂.symm ▸ mem_univ t
          exact ht.resolve_right ht2
      rw [heq]
      exact hU₂o.isClosed_compl
    have h0U₁ : (0 : unitInterval) ∈ U₁ := by
      have h0 : (0 : unitInterval) ∈ U₁ ∪ U₂ := hU₁₂.symm ▸ mem_univ 0
      refine h0.resolve_right fun h02 ↦ ?_
      obtain ⟨⟨z, hzx⟩, hz⟩ := mem_iUnion.mp h02
      exact hzx ((interior_subset hz).symm.trans γ.source)
    have h1U₂ : (1 : unitInterval) ∈ U₂ := by
      have h1 : (1 : unitInterval) ∈ U₁ ∪ U₂ := hU₁₂.symm ▸ mem_univ 1
      refine h1.resolve_left fun h11 ↦ ?_
      exact hxy (γ.target.symm.trans (interior_subset h11)).symm
    have hU₁_univ : U₁ = univ :=
      (isClopen_iff.mp hU₁_clopen).resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨0, h0U₁⟩)
    exact Set.disjoint_left.mp hdisj (hU₁_univ.symm ▸ mem_univ 1) h1U₂
  -- `B` is a nonempty compact Hausdorff space, hence a Baire space.
  have _ : Nonempty B := hBne.to_subtype
  have _ : CompactSpace B := isCompact_iff_compactSpace.mp hBcl.isCompact
  have _ : BaireSpace B := inferInstance
  -- For every `z : X`, the closed subset `Subtype.val ⁻¹' (F z)` of `B` has empty interior in `B`.
  have hdense : ∀ z : X, Dense ((Subtype.val : B → unitInterval) ⁻¹' (F z))ᶜ := fun z ↦ by
    rw [← interior_eq_empty_iff_dense_compl, Set.eq_empty_iff_forall_notMem]
    rintro ⟨t, htB⟩ htint
    obtain ⟨V, hVo, hVeq⟩ :=
      isOpen_induced_iff.mp (isOpen_interior (s := (Subtype.val : B → unitInterval) ⁻¹' F z))
    have htV : t ∈ V := by
      have : (⟨t, htB⟩ : B) ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ htint
      exact this
    obtain ⟨ε, hεpos, hballV⟩ := Metric.isOpen_iff.mp hVo t htV
    let J : Set unitInterval := Metric.ball t ε
    have hJo : IsOpen J := Metric.isOpen_ball
    have htJ : t ∈ J := Metric.mem_ball_self hεpos
    have hJB_sub : J ∩ B ⊆ F z := fun s ⟨hsJ, hsB⟩ ↦ by
      have hsV : s ∈ V := hballV hsJ
      have hsint : (⟨s, hsB⟩ : B) ∈ interior ((Subtype.val : B → unitInterval) ⁻¹' (F z)) := by
        rw [← hVeq]
        exact hsV
      exact (interior_subset hsint : (⟨s, hsB⟩ : B) ∈ (Subtype.val : B → unitInterval) ⁻¹' F z)
    have htz : t ∈ F z := hJB_sub ⟨htJ, htB⟩
    have hJconn : IsPreconnected J := by
      have hord : J.OrdConnected := ⟨fun a ha b hb c ⟨hac, hcb⟩ ↦ by
        simp only [J, Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt] at ha hb ⊢
        constructor <;> linarith [show (a : ℝ) ≤ (c : ℝ) from hac, show (c : ℝ) ≤ (b : ℝ) from hcb]⟩
      exact hord.isPreconnected
    -- Show `J ⊆ F z`; then `t ∈ J ⊆ interior (F z)`, contradicting `t ∈ B`.
    have hJsub : J ⊆ F z := by
      by_contra hnotSub
      obtain ⟨s, hsJ, hsz⟩ := Set.not_subset.mp hnotSub
      have hsNotB : s ∉ B := fun hsB ↦ hsz (hJB_sub ⟨hsJ, hsB⟩)
      have hsU : s ∈ ⋃ w : X, interior (F w) := by
        by_contra hn
        exact hsNotB hn
      obtain ⟨w, hsw⟩ := mem_iUnion.mp hsU
      have hwz : w ≠ z := fun heq ↦ hsz (heq ▸ interior_subset hsw)
      let C : Set unitInterval := connectedComponentIn (J \ F z) s
      have hsC : s ∈ C := mem_connectedComponentIn ⟨hsJ, hsz⟩
      have hCsub : C ⊆ J \ F z := connectedComponentIn_subset (J \ F z) s
      have hCo : IsOpen C := Metric.isOpen_iff.mpr fun q hqC ↦ by
        obtain ⟨δ, hδpos, hball⟩ := Metric.isOpen_iff.mp (hJo.sdiff (hFcl z)) q (hCsub hqC)
        refine ⟨δ, hδpos, ?_⟩
        have hball_conn : IsPreconnected (Metric.ball q δ) :=
          (⟨fun a ha b hb c ⟨hac, hcb⟩ ↦ by
            simp only [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt] at ha hb ⊢
            constructor <;> linarith [show (a : ℝ) ≤ (c : ℝ) from hac,
              show (c : ℝ) ≤ (b : ℝ) from hcb]⟩ :
            (Metric.ball q δ).OrdConnected).isPreconnected
        have hball_sub_q : Metric.ball q δ ⊆ connectedComponentIn (J \ F z) q :=
          hball_conn.subset_connectedComponentIn (Metric.mem_ball_self hδpos) hball
        have hEq : connectedComponentIn (J \ F z) q = C := (connectedComponentIn_eq hqC).symm
        exact hEq ▸ hball_sub_q
      have hCconn : IsPreconnected C := isPreconnected_connectedComponentIn
      -- `C ⊆ interior (F w)` because `{interior (F w')}` is a disjoint open cover of `C`.
      have hC_in_Fw : C ⊆ interior (F w) := by
        have hC_notB : C ⊆ ⋃ w' : X, interior (F w') := fun r hrC ↦ by
          by_contra hrB
          exact (hCsub hrC).2 (hJB_sub ⟨(hCsub hrC).1, hrB⟩)
        let A₁ : Set unitInterval := interior (F w)
        let A₂ : Set unitInterval := ⋃ w' : {w' : X // w' ≠ w}, interior (F w'.val)
        have hA₁o : IsOpen A₁ := isOpen_interior
        have hA₂o : IsOpen A₂ := isOpen_iUnion fun _ ↦ isOpen_interior
        have hCcov : C ⊆ A₁ ∪ A₂ := fun r hrC ↦ by
          obtain ⟨w', hrw'⟩ := mem_iUnion.mp (hC_notB hrC)
          by_cases hww' : w' = w
          · exact Or.inl (by change r ∈ interior (F w); rw [← hww']; exact hrw')
          · exact Or.inr (mem_iUnion.mpr ⟨⟨w', hww'⟩, hrw'⟩)
        have hC_disj : Disjoint (C ∩ A₁) (C ∩ A₂) := by
          rw [Set.disjoint_left]
          intro r ⟨_, hr1⟩ ⟨_, hr2⟩
          obtain ⟨⟨w', hww'⟩, hrw'⟩ := mem_iUnion.mp hr2
          exact Set.disjoint_left.mp (hFdisj hww'.symm) (interior_subset hr1) (interior_subset hrw')
        by_contra hnot
        obtain ⟨r, hrC, hrnot1⟩ := Set.not_subset.mp hnot
        have hr2 : r ∈ A₂ := (hCcov hrC).resolve_left hrnot1
        have hnonempty : (C ∩ (A₁ ∩ A₂)).Nonempty :=
          hCconn A₁ A₂ hA₁o hA₂o hCcov ⟨s, hsC, hsw⟩ ⟨r, hrC, hr2⟩
        obtain ⟨q, hqC, hq1, hq2⟩ := hnonempty
        exact Set.disjoint_left.mp hC_disj ⟨hqC, hq1⟩ ⟨hqC, hq2⟩
      have hclC_Fw : closure C ⊆ F w :=
        (closure_mono (hC_in_Fw.trans interior_subset)).trans (hFcl w).closure_eq.subset
      -- `C` is closed in `J \ F z`, so if `closure C ∩ J ⊆ C` then `C` and `J \ closure C`
      -- disconnect `J`.
      have hcl_hit : (closure C ∩ J ∩ F z).Nonempty := by
        by_contra hempty
        rw [Set.not_nonempty_iff_eq_empty] at hempty
        have hC_eq : closure C ∩ J = C := by
          apply Subset.antisymm _ (subset_inter subset_closure (hCsub.trans sdiff_subset))
          intro r ⟨hrcl, hrJ⟩
          have hrz : r ∉ F z := fun hrz ↦ by
            have : r ∈ closure C ∩ J ∩ F z := ⟨⟨hrcl, hrJ⟩, hrz⟩
            rw [hempty] at this
            exact this
          -- `C` is closed in `J \ F z`!
          have hcl_sub : closure C ∩ (J \ F z) ⊆ C := by
            intro q ⟨hqcl, hqJ, hqz⟩
            have hconn_ins : IsPreconnected (insert q C) :=
              hCconn.subset_closure (subset_insert q C) (insert_subset hqcl subset_closure)
            exact hconn_ins.subset_connectedComponentIn (Or.inr hsC)
              (insert_subset (show q ∈ J \ F z from ⟨hqJ, hqz⟩) hCsub) (mem_insert q C)
          exact hcl_sub ⟨hrcl, hrJ, hrz⟩
        have hJcov : J ⊆ C ∪ (closure C)ᶜ := fun r hrJ ↦ by
          by_cases hrcl : r ∈ closure C
          · exact Or.inl (hC_eq ▸ ⟨hrcl, hrJ⟩)
          · exact Or.inr hrcl
        have ht_compl : t ∈ (closure C)ᶜ := fun htcl ↦
          (hCsub (hC_eq ▸ ⟨htcl, htJ⟩)).2 htz
        obtain ⟨q, _, hqC, hqcompl⟩ := hJconn C (closure C)ᶜ hCo isClosed_closure.isOpen_compl
          hJcov ⟨s, hsJ, hsC⟩ ⟨t, htJ, ht_compl⟩
        exact hqcompl (subset_closure hqC)
      obtain ⟨r, ⟨hrcl, _⟩, hrz⟩ := hcl_hit
      exact Set.disjoint_left.mp (hFdisj hwz) (hclC_Fw hrcl) hrz
    have ht_int : t ∈ interior (F z) := mem_interior.mpr ⟨J, hJsub, hJo, htJ⟩
    exact htB (mem_iUnion.mpr ⟨z, ht_int⟩)
  -- By Baire Category on `B`, `⋂ z : X, (Subtype.val ⁻¹' (F z))ᶜ` is dense, hence nonempty.
  have hopen_compl : ∀ z : X, IsOpen ((Subtype.val : B → unitInterval) ⁻¹' (F z))ᶜ := fun z ↦
    ((hFcl z).preimage continuous_subtypeVal).isOpen_compl
  obtain ⟨⟨t, _⟩, ht⟩ := (dense_iInter_of_isOpen hopen_compl hdense).nonempty
  exact mem_iInter.mp ht (γ t) rfl

/-! ### Part 4: Countable regular spaces -/

/-- Every countable regular space is normal. -/
theorem normalSpace_of_countable_regular {X : Type*} [TopologicalSpace X]
    [Countable X] [RegularSpace X] : NormalSpace X := by
  constructor
  intro A B hAc hBc hdisj
  rcases isEmpty_or_nonempty X with hE | hNE
  · exact ⟨∅, ∅, isOpen_empty, isOpen_empty, fun x _ ↦ isEmptyElim x, fun x _ ↦ isEmptyElim x,
      disjoint_empty _⟩
  · obtain ⟨e, he⟩ := exists_surjective_nat X
    -- For each `n`, pick open `U n` covering `e n` with `closure (U n) ⊆ Bᶜ` if `e n ∈ A`
    -- (and `∅` otherwise), and symmetrically `V n` for `B`.
    have hUex : ∀ n : ℕ, ∃ U : Set X, IsOpen U ∧ (e n ∈ A → e n ∈ U) ∧ Disjoint (closure U) B :=
      fun n ↦ by
        by_cases hA : e n ∈ A
        · have hmem : Bᶜ ∈ 𝓝 (e n) :=
            hBc.isOpen_compl.mem_nhds (Set.disjoint_left.mp hdisj hA)
          obtain ⟨K, hKnhds, hKc, hKB⟩ := exists_mem_nhds_isClosed_subset hmem
          obtain ⟨U, hUK, hUo, heU⟩ := mem_nhds_iff.mp hKnhds
          exact ⟨U, hUo, fun _ ↦ heU,
            disjoint_compl_left.mono_left ((closure_minimal hUK hKc).trans hKB)⟩
        · exact ⟨∅, isOpen_empty, fun h ↦ False.elim (hA h), by simp⟩
    have hVex : ∀ n : ℕ, ∃ V : Set X, IsOpen V ∧ (e n ∈ B → e n ∈ V) ∧ Disjoint (closure V) A :=
      fun n ↦ by
        by_cases hB : e n ∈ B
        · have hmem : Aᶜ ∈ 𝓝 (e n) :=
            hAc.isOpen_compl.mem_nhds (Set.disjoint_right.mp hdisj hB)
          obtain ⟨K, hKnhds, hKc, hKA⟩ := exists_mem_nhds_isClosed_subset hmem
          obtain ⟨V, hVK, hVo, heV⟩ := mem_nhds_iff.mp hKnhds
          exact ⟨V, hVo, fun _ ↦ heV,
            disjoint_compl_left.mono_left ((closure_minimal hVK hKc).trans hKA)⟩
        · exact ⟨∅, isOpen_empty, fun h ↦ False.elim (hB h), by simp⟩
    choose U hUo hUA hUdisj using hUex
    choose V hVo hVB hVdisj using hVex
    let U' : ℕ → Set X := fun n ↦ U n \ ⋃ k ≤ n, closure (V k)
    let V' : ℕ → Set X := fun n ↦ V n \ ⋃ k ≤ n, closure (U k)
    have hU'o : ∀ n, IsOpen (U' n) := fun n ↦ by
      have hcl : IsClosed (⋃ k ≤ n, closure (V k)) := by
        have heq : (⋃ k ≤ n, closure (V k)) = ⋃ k ∈ Finset.Iic n, closure (V k) := by
          ext x
          simp
        rw [heq]
        exact isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
      exact (hUo n).sdiff hcl
    have hV'o : ∀ n, IsOpen (V' n) := fun n ↦ by
      have hcl : IsClosed (⋃ k ≤ n, closure (U k)) := by
        have heq : (⋃ k ≤ n, closure (U k)) = ⋃ k ∈ Finset.Iic n, closure (U k) := by
          ext x
          simp
        rw [heq]
        exact isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
      exact (hVo n).sdiff hcl
    refine ⟨⋃ n, U' n, ⋃ n, V' n, isOpen_iUnion hU'o, isOpen_iUnion hV'o, ?_, ?_, ?_⟩
    · intro x hxA
      obtain ⟨n, rfl⟩ := he x
      refine mem_iUnion.mpr ⟨n, hUA n hxA, ?_⟩
      intro hmem
      obtain ⟨k, _, hxk⟩ := mem_iUnion₂.mp hmem
      exact Set.disjoint_left.mp (hVdisj k) hxk hxA
    · intro x hxB
      obtain ⟨n, rfl⟩ := he x
      refine mem_iUnion.mpr ⟨n, hVB n hxB, ?_⟩
      intro hmem
      obtain ⟨k, _, hxk⟩ := mem_iUnion₂.mp hmem
      exact Set.disjoint_left.mp (hUdisj k) hxk hxB
    · rw [Set.disjoint_left]
      intro x hx1 hx2
      obtain ⟨m, hxmU, hxmNot⟩ := mem_iUnion.mp hx1
      obtain ⟨n, hxnV, hxnNot⟩ := mem_iUnion.mp hx2
      rcases le_total m n with hmn | hnm
      · exact hxnNot (mem_iUnion₂.mpr ⟨m, hmn, subset_closure hxmU⟩)
      · exact hxmNot (mem_iUnion₂.mpr ⟨n, hnm, subset_closure hxnV⟩)

/-- Every countable regular space is completely normal. -/
theorem completelyNormalSpace_of_countable_regular {X : Type*} [TopologicalSpace X]
    [Countable X] [RegularSpace X] : CompletelyNormalSpace X :=
  completelyNormalSpace_iff_forall_normalSpace.2 fun _ ↦ normalSpace_of_countable_regular

/-- Every countable regular space is paracompact. -/
theorem paracompactSpace_of_countable_regular {X : Type} [TopologicalSpace X]
    [Countable X] [RegularSpace X] : ParacompactSpace X := by
  classical
  refine ⟨fun ι u hu hcov ↦ ?_⟩
  rcases isEmpty_or_nonempty X with hE | hNE
  · refine ⟨Empty, fun e ↦ e.elim, fun e ↦ e.elim, by ext x; exact isEmptyElim x,
      fun x ↦ isEmptyElim x, fun e ↦ e.elim⟩
  · obtain ⟨e, he⟩ := exists_surjective_nat X
    have hpick : ∀ n : ℕ, ∃ (i : ι) (W : Set X),
        IsOpen W ∧ e n ∈ W ∧ closure W ⊆ u i := fun n ↦ by
      have : e n ∈ ⋃ i, u i := hcov.symm ▸ mem_univ (e n)
      obtain ⟨i, hi⟩ := mem_iUnion.mp this
      obtain ⟨K, hKnhds, hKc, hKu⟩ := exists_mem_nhds_isClosed_subset ((hu i).mem_nhds hi)
      obtain ⟨W, hWK, hWo, heW⟩ := mem_nhds_iff.mp hKnhds
      exact ⟨i, W, hWo, heW, (closure_minimal hWK hKc).trans hKu⟩
    choose idx W hWo heW hWcl using hpick
    let v : ℕ → Set X := fun n ↦ u (idx n) \ ⋃ k < n, closure (W k)
    have hvo : ∀ n : ℕ, IsOpen (v n) := fun n ↦ by
      have hcl : IsClosed (⋃ k < n, closure (W k)) := by
        have heq : (⋃ k < n, closure (W k)) = ⋃ k ∈ Finset.range n, closure (W k) := by
          ext x
          simp
        rw [heq]
        exact isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
      exact (hu (idx n)).sdiff hcl
    refine ⟨ℕ, v, hvo, ?_, ?_, fun n ↦ ⟨idx n, sdiff_subset⟩⟩
    · ext x
      simp only [mem_iUnion, mem_univ, iff_true]
      have hex : ∃ n : ℕ, x ∈ closure (W n) := by
        obtain ⟨n, rfl⟩ := he x
        exact ⟨n, subset_closure (heW n)⟩
      let n₀ : ℕ := Nat.find hex
      have hn₀ : x ∈ closure (W n₀) := Nat.find_spec hex
      refine ⟨n₀, hWcl n₀ hn₀, ?_⟩
      intro hmem
      obtain ⟨k, hkn₀, hxk⟩ := mem_iUnion₂.mp hmem
      exact Nat.find_min hex hkn₀ hxk
    · intro x
      obtain ⟨m, rfl⟩ := he x
      refine ⟨W m, (hWo m).mem_nhds (heW m), (Set.finite_le_nat m).subset fun n hn ↦ ?_⟩
      by_contra hgt
      obtain ⟨y, hyv, hyW⟩ := hn
      exact hyv.2 (mem_iUnion₂.mpr ⟨m, not_le.mp hgt, subset_closure hyW⟩)

/-- Every countable regular space is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace_of_countable_regular {X : Type} [TopologicalSpace X]
    [Countable X] [RegularSpace X] : HereditarilyParacompactSpace X :=
  ⟨fun _ ↦ paracompactSpace_of_countable_regular⟩

/-! ### Part 5: Countable compact Hausdorff spaces are scattered -/

/-- Every countable compact Hausdorff space is scattered. -/
theorem scatteredSpace_of_countable_compact_t2 {X : Type*} [TopologicalSpace X]
    [Countable X] [CompactSpace X] [T2Space X] : ScatteredSpace X := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  have hsne : s.Nonempty := Set.ne_empty_iff_nonempty.mp hne
  let K : Set X := closure s
  have hKne : K.Nonempty := hsne.mono subset_closure
  have _ : Nonempty K := hKne.to_subtype
  have _ : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have _ : BaireSpace K := inferInstance
  -- Every singleton `{x}` in `K` has empty interior in `K` since `s` is preperfect and dense.
  have hdense : ∀ x : K, Dense ({x} : Set K)ᶜ := fun x ↦ by
    rw [← interior_eq_empty_iff_dense_compl, Set.eq_empty_iff_forall_notMem]
    intro y hy
    have hyx : y = x := interior_subset hy
    rcases hyx with rfl
    obtain ⟨U, hUo, hUeq⟩ :=
      isOpen_induced_iff.mp (isOpen_interior (s := ({y} : Set K)))
    have hyU : y.val ∈ U := by
      have : y ∈ Subtype.val ⁻¹' U := hUeq.symm ▸ hy
      exact this
    have hy_s : y.val ∈ s := by
      obtain ⟨z, hzU, hzs⟩ := mem_closure_iff.mp y.property U hUo hyU
      have hzK : (⟨z, subset_closure hzs⟩ : K) ∈ interior ({y} : Set K) := by
        rw [← hUeq]
        exact hzU
      have hzy : z = y.val := congrArg Subtype.val (interior_subset hzK)
      exact hzy ▸ hzs
    -- Since `s` is preperfect, `y.val ∈ derivedSet s`, so `U` contains `z ∈ s` with `z ≠ y.val`.
    have hy_cl : ClusterPt y.val (𝓟 (s \ {y.val})) :=
      accPt_principal_iff_clusterPt.mp (hs y.val hy_s)
    obtain ⟨z, hzU, hzs, hzy⟩ := clusterPt_principal_iff.mp hy_cl U (hUo.mem_nhds hyU)
    have hzK : (⟨z, subset_closure hzs⟩ : K) ∈ interior ({y} : Set K) := by
      rw [← hUeq]
      exact hzU
    exact hzy (congrArg Subtype.val (interior_subset hzK))
  obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen (fun x : K ↦ isClosed_singleton.isOpen_compl)
    hdense).nonempty
  exact mem_iInter.mp hy y rfl

/-! ### Part 6: CH consistency refutations for all 22 `Curated100` open problems -/

/-- `TBE-OP-7432` (`consistent_not` under CH). -/
theorem not_op7432_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier7432 := by
  rintro ⟨X, _, hcard, hsd, hncoh⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hncoh coherentSpace_of_countable_sequentiallyDiscrete

/-- `TBE-OP-7444` (`consistent_not` under CH). -/
theorem not_op7444_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier7444 := by
  rintro ⟨X, _, hcard, hsd, hnanti⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hnanti anticompactSpace_of_countable_sequentiallyDiscrete

/-- `TBE-OP-7449` (`consistent_not` under CH). -/
theorem not_op7449_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier7449 := by
  rintro ⟨X, _, hcard, hsd, hnkc⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hnkc kcSpace_of_countable_sequentiallyDiscrete

/-- `TBE-OP-7589` (`consistent_not` under CH). -/
theorem not_op7589_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier7589 := by
  rintro ⟨X, _, hcard, hsd, hnkc2⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hnkc2 kcSquare_of_countable_sequentiallyDiscrete

/-- `TBE-OP-7826` (`consistent_not` under CH). -/
theorem not_op7826_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier7826 := by
  rintro ⟨X, _, hcard, hsd, hnwf⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hnwf wellFilteredSpace_of_countable_sequentiallyDiscrete

/-- `TBE-OP-8688` (`consistent_not` under CH). -/
theorem not_op8688_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier8688 := by
  rintro ⟨X, _, hcard, hcr, hncm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hncm inferInstance

/-- `TBE-OP-8698` (`consistent_not` under CH). -/
theorem not_op8698_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier8698 := by
  rintro ⟨X, _, hgrp, hcard, hncm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hncm inferInstance

/-- `TBE-OP-8699` (`consistent_not` under CH). -/
theorem not_op8699_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier8699 := by
  rintro ⟨X, _, hcard, hrc, hncm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hncm inferInstance

/-- `TBE-OP-8907` (`consistent_not` under CH). -/
theorem not_op8907_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier8907 := by
  rintro ⟨X, _, hcard, ht1, hntpd⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hntpd totallyPathDisconnectedSpace_of_countable_t1

/-- `TBE-OP-8962` (`consistent_not` under CH). -/
theorem not_op8962_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier8962 := by
  rintro ⟨X, _, hcard, hreg, hncm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hncm inferInstance

/-- `TBE-OP-9047` (`consistent_not` under CH). -/
theorem not_op9047_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9047 := by
  rintro ⟨X, _, hgrp, hcard, hncp⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hncp inferInstance

/-- `TBE-OP-9315` (`consistent_not` under CH). -/
theorem not_op9315_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9315 := by
  rintro ⟨X, _, hgrp, hcard, hnhp⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  exact hnhp hereditarilyParacompactSpace_of_countable_regular

/-- `TBE-OP-9362` (`consistent_not` under CH). -/
theorem not_op9362_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9362 := by
  rintro ⟨X, _, hgrp, hcard, hnft4⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  have _ : NormalSpace X := normalSpace_of_countable_regular
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hnft4 fullyT4Space_of_normalSpace_of_paracompactSpace

/-- `TBE-OP-9510` (`consistent_not` under CH). -/
theorem not_op9510_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9510 := by
  rintro ⟨X, _, hgrp, hcard, hnn⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  exact hnn normalSpace_of_countable_regular

/-- `TBE-OP-9600` (`consistent_not` under CH). -/
theorem not_op9600_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9600 := by
  rintro ⟨X, _, hgrp, hcard, hnm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hnm inferInstance

/-- `TBE-OP-9669` (`consistent_not` under CH). -/
theorem not_op9669_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9669 := by
  rintro ⟨X, _, hgrp, hcard, hncn⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  exact hncn completelyNormalSpace_of_countable_regular

/-- `TBE-OP-9788` (`consistent_not` under CH). -/
theorem not_op9788_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9788 := by
  rintro ⟨X, tX, hcard, hsub, hncm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  obtain ⟨t, hle, hmet⟩ := hsub.exists_metrizable_le
  have hT1 : @T1Space X tX := by
    refine @T1Space.mk X tX fun x ↦ ?_
    have ho : @IsOpen X t ({x} : Set X)ᶜ := by
      let _ : MetricSpace X := @TopologicalSpace.metrizableSpaceMetric X t hmet
      exact isClosed_singleton.isOpen_compl
    exact (@isOpen_compl_iff X {x} tX).mp (hle _ ho)
  have _ : @MetacompactSpace X tX := @metacompactSpace_of_countable_t1 X tX _ hT1
  exact hncm (@countablyMetacompactSpace_of_metacompactSpace X tX _)

/-- `TBE-OP-10518` (`consistent_not` under CH). -/
theorem not_op10518_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier10518 := by
  rintro ⟨X, _, hcard, hsd, hnm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : T1Space X := t1Space_of_sequentiallyDiscrete
  exact hnm metacompactSpace_of_countable_t1

/-- `TBE-OP-10830` (`consistent_not` under CH). -/
theorem not_op10830_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier10830 := by
  rintro ⟨X, _, hcard, hcor, hncn⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompactSpace X := hcor.out.1
  have _ : T2Space X := hcor.out.2.1
  exact hncn completelyNormalSpace_of_countable_regular

/-- `TBE-OP-10953` (`consistent_not` under CH). -/
theorem not_op10953_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier10953 := by
  rintro ⟨X, _, hcard, hrc, hncp⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hncp inferInstance

/-- `TBE-OP-11101` (`consistent_not` under CH). -/
theorem not_op11101_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier11101 := by
  rintro ⟨X, _, hcard, hcor, hnsc⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompactSpace X := hcor.out.1
  have _ : T2Space X := hcor.out.2.1
  exact hnsc scatteredSpace_of_countable_compact_t2

/-- `TBE-OP-11102` (`consistent_not` under CH). -/
theorem not_op11102_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier11102 := by
  rintro ⟨X, _, hcard, hrc, hnn⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hnn normalSpace_of_countable_regular

end TopologyByExample.OpenProblems.Solutions.AgyProfilesCountableCH
