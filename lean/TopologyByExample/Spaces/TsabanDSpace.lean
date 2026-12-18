/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.SparseTwin042

/-!
# `TopologyByExample.Spaces.TsabanDSpace`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.TsabanDSpace.Prelim
section _Consolidated_001

/-!
# Auxiliary lemmas for Tsaban's consistent solution of the D-space problem

This file formalizes Section 2 of Boaz Tsaban, *A consistent solution of the D-space Problem*
(arXiv:2609.08039, September 2026), working in the Cantor cube `Cantor := OmegaOne → Bool`:

* `hereditarilyLindelof_of_disjoint_families` (Juhász's Lemma 2.1): a subspace `X ⊆ Cantor`
  is hereditarily Lindelöf if every pairwise-disjoint family `F` of `m`-tuples (`m > 0`) has a
  countable subfamily `F'` covering `X ∩ [b, F]`.
* `exists_selection` (Lemma 2.2): given `I ⊆ Iio α` and countably many infinite pairwise-disjoint
  families `F_n` of `m_n`-tuples in `Iio α` each having infinitely many members disjoint from `I`,
  there is a point `x` supported in `Iio α`, containing `I`, and meeting `[b, s]` for infinitely
  many `s ∈ F_n` for every `n` and `b`.
* `exists_approx_ordinal` (Proposition 2.3): for any `m > 0`, any family `F` of `m`-tuples, any
  sequence `x : OmegaOne → Cantor` of countably-supported points, and any `α : OmegaOne`, there
  exists `δ > α` such that every `t ∈ F` not contained in `Iio δ` is coordinatewise approximated
  in `Cantor` by an injective sequence `s : ℕ → Fin m → OmegaOne` in `F` inside `Iio δ`.
* `not_vanDouwenDSpace_of_contains_closed_discrete` (Lemma 2.5): if a Lindelöf subspace
  `X = range x` with `support (x α) ⊆ Iio α` contains a point dominating every countable closed
  discrete index set, then `X` is not a D-space.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Tsaban

/-- The first uncountable ordinal as a type. -/
abbrev Ω := TopologyByExample.OmegaOne

/-- The cardinality of `Ω` is `ℵ₁`. -/
theorem card_Omega : #Ω = ℵ₁ := by
  change Cardinal.mk (Ordinal.omega 1).ToType = ℵ₁
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- The Cantor cube `2^{ω₁}` identified with functions `Ω → Bool`. -/
abbrev Cantor := Ω → Bool

/-- The support `{i | x i = true}` of a point `x : Cantor`. -/
def support (x : Cantor) : Set Ω := {i : Ω | x i = true}

/-- Truncation of `x : Cantor` to coordinates strictly below `γ`. -/
def trunc (γ : Ω) (x : Cantor) : Cantor :=
  fun i ↦ if i < γ then x i else false

/-- The set of points of `Cantor` supported strictly below `α`. -/
def PowBelow (α : Ω) : Set Cantor := {x : Cantor | ∀ i, α ≤ i → x i = false}

/-- Basic clopen cylinder `[b, s] = {x : Cantor | ∀ i, x (s i) = b i}` for an `m`-tuple `s`. -/
def cyl {m : ℕ} (b : Fin m → Bool) (s : Fin m → Ω) : Set Cantor :=
  {x : Cantor | ∀ i : Fin m, x (s i) = b i}

/-- Union `[b, F] = ⋃ s ∈ F, [b, s]` over a family `F` of `m`-tuples. -/
def cylUnion {m : ℕ} (b : Fin m → Bool) (F : Set (Fin m → Ω)) : Set Cantor :=
  ⋃ s ∈ F, cyl b s

/-- A family `F` of `m`-tuples has pairwise disjoint ranges. -/
def PairwiseDisjointTuples {m : ℕ} (F : Set (Fin m → Ω)) : Prop :=
  F.Pairwise fun s t ↦ Disjoint (range s) (range t)

/-- A tuple `s : Fin m → Ω` lies strictly below `α`. -/
def TupleBelow {m : ℕ} (α : Ω) (s : Fin m → Ω) : Prop :=
  ∀ i : Fin m, s i < α

theorem isOpen_cyl {m : ℕ} (b : Fin m → Bool) (s : Fin m → Ω) : IsOpen (cyl b s) := by
  have h : cyl b s = ⋂ i : Fin m, (fun x : Cantor ↦ x (s i)) ⁻¹' {b i} := by
    ext x; simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
  rw [h]
  exact isOpen_iInter_of_finite fun i ↦ (isOpen_discrete _).preimage (continuous_apply (s i))

theorem isOpen_cylUnion {m : ℕ} (b : Fin m → Bool) (F : Set (Fin m → Ω)) :
    IsOpen (cylUnion b F) :=
  isOpen_biUnion fun s _ ↦ isOpen_cyl b s

theorem trunc_mem_powBelow (γ : Ω) (x : Cantor) : trunc γ x ∈ PowBelow γ := by
  intro i hi
  simp only [trunc, not_lt.mpr hi, ↓reduceIte]

theorem trunc_eq_of_mem_powBelow {γ : Ω} {x : Cantor} (hx : x ∈ PowBelow γ) :
    trunc γ x = x := by
  ext i
  by_cases hi : i < γ
  · simp only [trunc, hi, ↓reduceIte]
  · simp only [trunc, hi, ↓reduceIte, hx i (le_of_not_gt hi)]

theorem mem_cyl_trunc_iff {m : ℕ} {b : Fin m → Bool} {s : Fin m → Ω} {γ : Ω}
    (hs : TupleBelow γ s) {x : Cantor} :
    trunc γ x ∈ cyl b s ↔ x ∈ cyl b s := by
  simp only [cyl, mem_ofPred_eq, trunc]
  exact forall_congr' fun i ↦ by simp only [hs i, ↓reduceIte]

/-- `PowBelow α` is homeomorphic to `Iio α → Bool`, hence second-countable. -/
instance instSecondCountablePowBelow (α : Ω) : SecondCountableTopology (PowBelow α) := by
  let e : PowBelow α ≃ₜ (Iio α → Bool) :=
    { toFun := fun x i ↦ x.val i.val
      invFun := fun f ↦ ⟨fun i ↦ if h : i < α then f ⟨i, h⟩ else false,
        fun i hi ↦ dite_eq_right_iff.mpr fun h ↦ absurd h (not_lt.mpr hi)⟩
      left_inv := fun ⟨x, hx⟩ ↦ by
        ext i
        by_cases h : i < α
        · simp only [h, ↓reduceDIte]
        · simp only [h, ↓reduceDIte, hx i (le_of_not_gt h)]
      right_inv := fun f ↦ by
        ext ⟨i, hi⟩
        have hlt : i < α := hi
        simp only [hlt, ↓reduceDIte]
      continuous_toFun := continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_subtypeVal
      continuous_invFun := Continuous.subtype_mk (continuous_pi fun i ↦ by
        by_cases h : i < α
        · simpa [h] using continuous_apply (⟨i, h⟩ : Iio α)
        · simpa [h] using continuous_const) _ }
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  exact e.isInducing.secondCountableTopology

/-! ### Juhász's criterion for hereditary Lindelöfness (Lemma 2.1) -/

/-- The family of finite-coordinate clopen cylinders forms a basis for `Cantor`. -/
private def basicCyl (S : Finset Ω) (c : Ω → Bool) : Set Cantor :=
  {x : Cantor | ∀ i ∈ S, x i = c i}

private theorem isTopologicalBasis_basicCyl :
    IsTopologicalBasis {U : Set Cantor | ∃ (S : Finset Ω) (c : Ω → Bool), U = basicCyl S c} := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨S, c, rfl⟩
    have h : basicCyl S c = ⋂ i ∈ S, (fun x : Cantor ↦ x i) ⁻¹' {c i} := by
      ext x; simp only [basicCyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
    rw [h]
    exact isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage (continuous_apply i)
  · intro x U hx hU
    rw [isOpen_pi_iff] at hU
    obtain ⟨S, u, hu, hSu⟩ := hU x hx
    refine ⟨basicCyl S x, ⟨S, x, rfl⟩, fun _ _ ↦ rfl, fun y hy ↦ hSu fun i hi ↦ ?_⟩
    rw [hy i hi]
    exact (hu i hi).2

/-- **Juhász's Lemma (Lemma 2.1 of Tsaban 2026)**: a subspace `X ⊆ Cantor` is hereditarily
Lindelöf if for every `m > 0`, every `b : Fin m → Bool`, and every pairwise-disjoint family `F`
of strictly-increasing `m`-tuples in `Ω`, there is a countable `F' ⊆ F` with
`X ∩ [b, F] ⊆ [b, F']`. -/
theorem hereditarilyLindelof_of_disjoint_families (X : Set Cantor)
    (h : ∀ (m : ℕ), 0 < m → ∀ (b : Fin m → Bool) (F : Set (Fin m → Ω)),
      (∀ s ∈ F, StrictMono s) → PairwiseDisjointTuples F →
      ∃ F' ⊆ F, F'.Countable ∧ X ∩ cylUnion b F ⊆ cylUnion b F') :
    HereditarilyLindelofSpace X := by
  classical
  have hB : IsTopologicalBasis
      ((fun U : Set Cantor ↦ (Subtype.val : X → Cantor) ⁻¹' U) ''
        {U : Set Cantor | ∃ (S : Finset Ω) (c : Ω → Bool), U = basicCyl S c}) :=
    isTopologicalBasis_basicCyl.induced Subtype.val
  refine OpenProblems.Solutions.MooreLSpace.hereditarilyLindelofSpace_of_forall_not_rightSeparated
    hB ?_
  intro x U hU hxU
  choose V hV hVU using hU
  choose S c hVeq using hV
  have hxV : ∀ α, (x α : Cantor) ∈ basicCyl (S α) (c α) := fun α ↦ by
    have := hxU α
    rw [← hVU α, mem_preimage, hVeq α] at this
    exact this
  -- Apply Δ-system lemma to `S : Ω → Finset Ω`.
  have hΩcard : ℵ₁ ≤ #(univ : Set Ω) := by
    rw [mk_univ, card_Omega]
  obtain ⟨T, -, hTcard, R, hRT, hTdisj⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one hΩcard S
  -- Pigeonhole on the restriction of `c α` to `R`, the size `m = (S α \ R).card`,
  -- and the pattern `b : Fin m → Bool` on the sorted enumeration of `S α \ R`.
  let label : Ω → (R → Bool) × (Σ m : ℕ, Fin m → Bool) := fun α ↦
    let A := S α \ R
    let emb := A.orderEmbOfFin rfl
    (fun r ↦ c α r.val, ⟨A.card, fun i ↦ c α (emb i)⟩)
  have hlabel_card : #((R → Bool) × (Σ m : ℕ, Fin m → Bool)) < ℵ₁ := by
    have : Finite (R → Bool) := inferInstance
    have : Countable (Σ m : ℕ, Fin m → Bool) := inferInstance
    have : Countable ((R → Bool) × (Σ m : ℕ, Fin m → Bool)) := inferInstance
    exact (mk_le_aleph0).trans_lt aleph0_lt_aleph_one
  obtain ⟨⟨cR, ⟨m, b⟩⟩, hT'card⟩ :=
    Morita.exists_fiber_card_le isRegular_aleph_one hTcard label hlabel_card
  set T' : Set Ω := T ∩ label ⁻¹' {(cR, ⟨m, b⟩)}
  have hT'unc : ¬ T'.Countable := fun hc ↦
    (aleph0_lt_aleph_one.trans_le hT'card).not_ge (le_aleph0_iff_set_countable.mpr hc)
  have hT'unbdd : ¬ BddAbove T' := fun ⟨γ, hγ⟩ ↦
    hT'unc ((OmegaOne.countable_Iic γ).mono hγ)
  have hR_agree : ∀ α ∈ T', ∀ (r : Ω) (hr : r ∈ R), c α r = cR ⟨r, hr⟩ := by
    intro α hα r hr
    have := congrArg Prod.fst hα.2
    exact congrFun this ⟨r, hr⟩
  by_cases hm : m = 0
  · -- Empty petals: any two `α < β` in `T'` have `S α = R = S β` and `c α = c β` on `R`.
    have hT'ne : T'.Nonempty := by
      by_contra hne
      rw [not_nonempty_iff_eq_empty] at hne
      exact hT'unc (hne ▸ countable_empty)
    obtain ⟨α, hα⟩ := hT'ne
    have : ∃ β ∈ T', α < β := by
      by_contra! hle
      exact hT'unbdd ⟨α, hle⟩
    obtain ⟨β, hβ, hαβ⟩ := this
    refine ⟨α, β, hαβ, ?_⟩
    rw [← hVU α, mem_preimage, hVeq α]
    intro i hi
    have hiR : i ∈ R := by
      by_contra hiR
      have hmem : i ∈ S α \ R := Finset.mem_sdiff.mpr ⟨hi, hiR⟩
      have hcard0 : (S α \ R).card = 0 := by
        have := congrArg (fun p ↦ p.2.1) hα.2
        simpa [label, hm] using this
      exact Finset.notMem_empty i (Finset.card_eq_zero.mp hcard0 ▸ hmem)
    have hβ_eq := hxV β i (hRT β hβ.1 hiR)
    rw [hβ_eq, hR_agree β hβ i hiR, hR_agree α hα i hiR]
  · -- Positive petal size `m > 0`.
    have hm_pos : 0 < m := Nat.pos_of_ne_zero hm
    have hcard_eq : ∀ α ∈ T', (S α \ R).card = m := fun α hα ↦ by
      simpa only [label] using congrArg (fun p ↦ p.2.1) hα.2
    let tup : T' → (Fin m → Ω) := fun α ↦
      fun i ↦ ((S α.val \ R).orderEmbOfFin rfl) (Fin.cast (hcard_eq α.val α.property).symm i)
    have htup_mono : ∀ α : T', StrictMono (tup α) := fun α i j hij ↦
      ((S α.val \ R).orderEmbOfFin rfl).strictMono (by simpa using hij)
    have htup_range : ∀ α : T', range (tup α) = ((S α.val \ R : Finset Ω) : Set Ω) := by
      intro α
      rw [← Finset.range_orderEmbOfFin (S α.val \ R) rfl]
      ext ξ
      constructor
      · rintro ⟨i, rfl⟩; exact ⟨_, rfl⟩
      · rintro ⟨i, rfl⟩; exact ⟨Fin.cast (hcard_eq α.val α.property) i, by simp [tup]⟩
    have htup_b : ∀ (α : T') (i : Fin m), c α.val (tup α i) = b i := by
      intro α i
      have h2 : (⟨(S α.val \ R).card,
          fun j ↦ c α.val (((S α.val \ R).orderEmbOfFin rfl) j)⟩ : Σ k, Fin k → Bool) = ⟨m, b⟩ :=
        congrArg Prod.snd α.property.2
      have hfn : ∀ (k : ℕ) (hk : k = m) (g : Fin k → Bool),
          (⟨k, g⟩ : Σ n, Fin n → Bool) = ⟨m, b⟩ → g (Fin.cast hk.symm i) = b i := by
        rintro _ rfl g h
        exact congrFun (eq_of_heq (Sigma.ext_iff.mp h).2) i
      exact hfn (S α.val \ R).card (hcard_eq α.val α.property) _ h2
    set F : Set (Fin m → Ω) := range tup
    have hF_mono : ∀ s ∈ F, StrictMono s := by
      rintro _ ⟨α, rfl⟩; exact htup_mono α
    have hF_disj : PairwiseDisjointTuples F := by
      rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne
      have hαβ : α.val ≠ β.val := fun heq ↦ hne (congrArg tup (Subtype.ext heq))
      rw [htup_range α, htup_range β]
      exact Finset.disjoint_coe.mpr (hTdisj α.property.1 β.property.1 hαβ)
    obtain ⟨F', hF'sub, hF'cnt, hF'cov⟩ := h m hm_pos b F hF_mono hF_disj
    -- For each `s ∈ F'`, pick an index `α ∈ T'` with `tup α = s`.
    choose idx hidx using fun s : F' ↦ hF'sub s.property
    have : Countable F' := hF'cnt.to_subtype
    have hidx_cnt : (range (fun s : F' ↦ (idx s).val)).Countable := countable_range _
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hidx_cnt
    have : ∃ β ∈ T', γ < β := by
      by_contra! hle
      exact hT'unbdd ⟨γ, hle⟩
    obtain ⟨β, hβ, hγβ⟩ := this
    -- `x β ∈ X ∩ cyl b (tup ⟨β, hβ⟩) ⊆ X ∩ cylUnion b F ⊆ cylUnion b F'`.
    have hxβ_cyl : (x β).val ∈ cyl b (tup ⟨β, hβ⟩) := by
      intro i
      have hmem : tup ⟨β, hβ⟩ i ∈ S β := by
        have h1 : tup ⟨β, hβ⟩ i ∈ ((S β \ R : Finset Ω) : Set Ω) := by
          rw [← htup_range ⟨β, hβ⟩]; exact mem_range_self i
        exact (Finset.mem_sdiff.mp h1).1
      rw [hxV β _ hmem, htup_b ⟨β, hβ⟩ i]
    have hxβ_in : (x β).val ∈ cylUnion b F' := by
      let β' : T' := ⟨β, hβ⟩
      have hmemF : tup β' ∈ F := mem_range_self β'
      exact hF'cov ⟨(x β).property, mem_biUnion hmemF hxβ_cyl⟩
    obtain ⟨s, hsF', hxβs⟩ := mem_iUnion₂.mp hxβ_in
    let s' : F' := ⟨s, hsF'⟩
    let α := idx s'
    have hαβ : α.val < β := lt_of_le_of_lt (hγ (mem_range_self s')) hγβ
    refine ⟨α.val, β, hαβ, ?_⟩
    rw [← hVU α.val, mem_preimage, hVeq α.val]
    intro i hi
    by_cases hiR : i ∈ R
    · rw [hxV β i (hRT β hβ.1 hiR), hR_agree β hβ i hiR, hR_agree α.val α.property i hiR]
    · have hi' : i ∈ ((S α.val \ R : Finset Ω) : Set Ω) := Finset.mem_sdiff.mpr ⟨hi, hiR⟩
      rw [← htup_range α] at hi'
      obtain ⟨j, rfl⟩ := hi'
      have h1 := hxβs j
      have hidx_eq : tup α = s := hidx s'
      rw [← hidx_eq] at h1
      rw [h1, htup_b α j]

/-! ### Selection Lemma (Lemma 2.2) -/

/-- **Selection Lemma (Lemma 2.2 of Tsaban 2026)**: given `I ⊆ Iio α` and a countable sequence of
infinite pairwise-disjoint families `F_n` of `m_n`-tuples in `Iio α`, each having infinitely many
members disjoint from `I`, there is a point `x ∈ PowBelow α` with `I ⊆ support x` such that for
every `n` and every `b : Fin (m n) → Bool`, `x ∈ cyl b s` for infinitely many `s ∈ F n`. -/
theorem exists_selection (α : Ω) (I : Set Ω) (hI : ∀ i ∈ I, i < α)
    (m : ℕ → ℕ) (F : ∀ n : ℕ, Set (Fin (m n) → Ω))
    (hFm : ∀ n, 0 < m n)
    (hFinj : ∀ n, ∀ s ∈ F n, Function.Injective s)
    (hFbelow : ∀ n, ∀ s ∈ F n, TupleBelow α s)
    (hFdisj : ∀ n, PairwiseDisjointTuples (F n))
    (hFinf : ∀ n, {s ∈ F n | Disjoint (range s) I}.Infinite) :
    ∃ x ∈ PowBelow α, (∀ i ∈ I, x i = true) ∧
      ∀ (n : ℕ) (b : Fin (m n) → Bool), {s ∈ F n | x ∈ cyl b s}.Infinite := by
  classical
  -- Enumerate all pairs `(n, b)` with each pair appearing infinitely often via `Nat.unpair`.
  let pairType := Σ n : ℕ, Fin (m n) → Bool
  have : Countable pairType := inferInstance
  have : Nonempty pairType := ⟨⟨0, fun _ ↦ false⟩⟩
  obtain ⟨enum, henum⟩ := exists_surjective_nat pairType
  let seq : ℕ → pairType := fun k ↦ enum (Nat.unpair k).1
  have hseq_inf : ∀ p : pairType, {k : ℕ | seq k = p}.Infinite := by
    intro p
    obtain ⟨a, ha⟩ := henum p
    refine infinite_of_injective_forall_mem (f := fun j : ℕ ↦ Nat.pair a j)
      (fun j₁ j₂ h ↦ by simpa using congrArg (fun z ↦ (Nat.unpair z).2) h) ?_
    intro j
    simp only [mem_ofPred_eq, Nat.unpair_pair, ha, seq]
  -- Recursively choose `s k ∈ F (seq k).1` disjoint from `I` and from all earlier `range (s j)`.
  have step : ∀ (k : ℕ) (used : Finset Ω),
      ∃ s ∈ F (seq k).1, Disjoint (range s) I ∧ Disjoint (range s) (used : Set Ω) := by
    intro k used
    set G := {s ∈ F (seq k).1 | Disjoint (range s) I}
    have hGinf : G.Infinite := hFinf (seq k).1
    have hbad_fin : {s ∈ G | ¬ Disjoint (range s) (used : Set Ω)}.Finite := by
      have hsub : {s ∈ G | ¬ Disjoint (range s) (used : Set Ω)} ⊆
          ⋃ u ∈ (used : Set Ω), {s ∈ G | u ∈ range s} := by
        intro s ⟨hsG, hnd⟩
        rw [not_disjoint_iff] at hnd
        obtain ⟨u, hus, huu⟩ := hnd
        exact mem_biUnion huu ⟨hsG, hus⟩
      refine (used.finite_toSet.biUnion fun u _ ↦ ?_).subset hsub
      refine Set.Subsingleton.finite fun s₁ hs₁ s₂ hs₂ ↦ ?_
      by_contra hne
      exact disjoint_left.mp (hFdisj (seq k).1 hs₁.1.1 hs₂.1.1 hne) hs₁.2 hs₂.2
    obtain ⟨s, hsG, hsgood⟩ := (hGinf.sdiff hbad_fin).nonempty
    exact ⟨s, hsG.1, hsG.2, by simpa [hsG] using hsgood⟩
  -- Recursion carrying the finite set of used coordinates up to `k`, and the tuple chosen at `k`.
  let build : ∀ k : ℕ, {p : (Fin (m (seq k).1) → Ω) × Finset Ω //
      p.1 ∈ F (seq k).1 ∧ Disjoint (range p.1) I ∧
      (∀ i, p.1 i ∈ p.2) ∧
      (∀ x ∈ p.2, x < α)} :=
    Nat.rec
      (let h := step 0 ∅
       let s := h.choose
       let hs := h.choose_spec
       ⟨(s, Finset.univ.image s), hs.1, hs.2.1,
        fun i ↦ Finset.mem_image_of_mem s (Finset.mem_univ i),
        fun x hx ↦ by
          obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
          exact hFbelow _ s hs.1 i⟩)
      (fun k ih ↦
       let used := ih.val.2
       let h := step (k + 1) used
       let s := h.choose
       let hs := h.choose_spec
       ⟨(s, used ∪ Finset.univ.image s), hs.1, hs.2.1,
        fun i ↦ Finset.mem_union_right _ (Finset.mem_image_of_mem s (Finset.mem_univ i)),
        fun x hx ↦ by
          rcases Finset.mem_union.mp hx with hx | hx
          · exact ih.property.2.2.2 x hx
          · obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
            exact hFbelow _ s hs.1 i⟩)
  let s : ∀ k : ℕ, Fin (m (seq k).1) → Ω := fun k ↦ (build k).val.1
  let used : ℕ → Finset Ω := fun k ↦ (build k).val.2
  have hused_mono : Monotone used := monotone_nat_of_le_succ fun _ ↦ Finset.subset_union_left
  have hs_mem : ∀ k, s k ∈ F (seq k).1 := fun k ↦ (build k).property.1
  have hs_disj_I : ∀ k, Disjoint (range (s k)) I := fun k ↦ (build k).property.2.1
  have hs_sub_used : ∀ k i, s k i ∈ used k := fun k i ↦ (build k).property.2.2.1 i
  have hs_disj_prev : ∀ k, Disjoint (range (s (k + 1))) (used k : Set Ω) := fun k ↦
    (step (k + 1) (used k)).choose_spec.2.2
  have hs_disj : ∀ j k, j ≠ k → Disjoint (range (s j)) (range (s k)) := by
    intro j k hne
    wlog hlt : j < k generalizing j k
    · exact (this k j hne.symm (lt_of_le_of_ne (not_lt.mp hlt) hne.symm)).symm
    obtain ⟨k', rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt (Nat.zero_le j |>.trans_lt hlt))
    have hle : j ≤ k' := Nat.lt_succ_iff.mp hlt
    refine (hs_disj_prev k').symm.mono_left ?_
    rintro _ ⟨i, rfl⟩
    exact hused_mono hle (hs_sub_used j i)
  -- Define `x`: `true` on `I` and on `{s k i | (seq k).2 i = true}`.
  let x : Cantor := fun ξ ↦
    decide (ξ ∈ I ∨ ∃ (k : ℕ) (i : Fin (m (seq k).1)), s k i = ξ ∧ (seq k).2 i = true)
  refine ⟨x, ?_, ?_, ?_⟩
  · -- `x ∈ PowBelow α`
    intro ξ hξ
    simp only [x, decide_eq_false_iff_not, not_or, not_exists, not_and]
    refine ⟨fun hIξ ↦ (hI ξ hIξ).not_ge hξ, fun k i hEq _ ↦ ?_⟩
    exact (hFbelow _ (s k) (hs_mem k) i).not_ge (hEq ▸ hξ)
  · -- `∀ i ∈ I, x i = true`
    intro ξ hξ
    simp only [Bool.decide_or, hξ, decide_true, Bool.true_or, x]
  · -- For every `n` and `b`, `{t ∈ F n | x ∈ cyl b t}` is infinite.
    intro n b
    let K : Set ℕ := {k : ℕ | seq k = ⟨n, b⟩}
    have hKinf : K.Infinite := hseq_inf ⟨n, b⟩
    let castTup : K → (Fin (m n) → Ω) := fun k ↦
      fun i ↦ s k.val (Fin.cast (congrArg (fun p : pairType ↦ m p.1) k.property).symm i)
    have hcast_mem : ∀ k : K, castTup k ∈ F n ∧ x ∈ cyl b (castTup k) := by
      rintro ⟨k, hk⟩
      have hmem := hs_mem k
      have hdisjI := hs_disj_I k
      have hdisj := hs_disj
      have hfinj := hFinj (seq k).1 (s k) hmem
      have hnb : seq k = ⟨n, b⟩ := hk
      have hfst : (seq k).1 = n := congrArg Sigma.fst hnb
      have hm_eq : m (seq k).1 = m n := congrArg m hfst
      have htF : castTup ⟨k, hk⟩ ∈ F n := by
        dsimp only [castTup]
        have hfn : ∀ (p : pairType) (hp : p = ⟨n, b⟩) (u : Fin (m p.1) → Ω), u ∈ F p.1 →
            (fun i : Fin (m n) ↦
              u (Fin.cast (congrArg (fun q : pairType ↦ m q.1) hp).symm i)) ∈ F n := by
          rintro _ rfl u hu; exact hu
        exact hfn (seq k) hk (s k) hmem
      refine ⟨htF, fun i ↦ ?_⟩
      have hbi : (seq k).2 (Fin.cast hm_eq.symm i) = b i := by
        have hfn : ∀ (p : pairType) (hp : p = ⟨n, b⟩),
            p.2 (Fin.cast (congrArg (fun q : pairType ↦ m q.1) hp).symm i) = b i := by
          rintro _ rfl; rfl
        exact hfn (seq k) hk
      by_cases hval : b i = true
      · rw [hval]
        simp only [x, decide_eq_true_eq]
        exact Or.inr ⟨k, Fin.cast hm_eq.symm i, rfl, hbi.trans hval⟩
      · have hvalf : b i = false := Bool.eq_false_iff.mpr hval
        rw [hvalf]
        simp only [x, decide_eq_false_iff_not, not_or, not_exists, not_and]
        refine ⟨fun hI' ↦ disjoint_left.mp hdisjI (mem_range_self _) hI', ?_⟩
        intro k' i' hEq htrue
        by_cases hkk' : k' = k
        · subst hkk'
          have hi_eq := hfinj hEq
          rw [hi_eq, hbi] at htrue
          exact hval htrue
        · exact disjoint_left.mp (hdisj k' k hkk') (mem_range_self i') (hEq ▸ mem_range_self _)
    have hcast_inj : Function.Injective castTup := by
      intro k₁ k₂ hEq
      by_contra hne
      have hne' : k₁.val ≠ k₂.val := fun h ↦ hne (Subtype.ext h)
      have i0 : Fin (m n) := ⟨0, hFm n⟩
      have h1 : castTup k₁ i0 ∈ range (s k₁.val) := mem_range_self _
      have h2 : castTup k₁ i0 ∈ range (s k₂.val) := by
        rw [hEq]; exact mem_range_self _
      exact disjoint_left.mp (hs_disj k₁.val k₂.val hne') h1 h2
    have : Infinite K := hKinf.to_subtype
    exact (infinite_range_of_injective hcast_inj).mono (by
      rintro _ ⟨k, rfl⟩
      exact hcast_mem k)

/-! ### Approximation Proposition (Proposition 2.3) -/

/-- **Approximation Proposition (Proposition 2.3 of Tsaban 2026)**: given `m > 0`, a family `F`
of `m`-tuples, a sequence `x : Ω → Cantor` of countably-supported points, and an ordinal `α : Ω`,
there exists `δ > α` such that for every `t ∈ F` not lying strictly below `δ`, there is an
injective sequence `s : ℕ → Fin m → Ω` in `F` with `TupleBelow δ (s n)` and
`x (s n i) → trunc δ (x (t i))` in `Cantor` for every `i : Fin m`. -/
theorem exists_approx_ordinal {m : ℕ} (_hm : 0 < m) (F : Set (Fin m → Ω))
    (x : Ω → Cantor) (hx_cnt : ∀ ξ, (support (x ξ)).Countable) (α : Ω) :
    ∃ δ : Ω, α < δ ∧
      ∀ t ∈ F, ¬ TupleBelow δ t →
        ∃ s : ℕ → Fin m → Ω, Function.Injective s ∧
          (∀ n, s n ∈ F ∧ TupleBelow δ (s n)) ∧
          ∀ i : Fin m, Tendsto (fun n ↦ x (s n i)) atTop (𝓝 (trunc δ (x (t i)))) := by
  classical
  -- Given `β : Ω`, build a countable `G ⊆ F \ {t | TupleBelow β t}` hitting every finite pattern
  -- on `Iio β`, then return `β' > β` above all coordinates of `G`.
  have next_step : ∀ β : Ω,
      ∃ (β' : Ω) (G : Set (Fin m → Ω)),
        β < β' ∧ G ⊆ F ∧ (∀ s ∈ G, ¬ TupleBelow β s) ∧ (∀ s ∈ G, TupleBelow β' s) ∧
        (∀ s ∈ G, ∀ i : Fin m, x (s i) ∈ PowBelow β') ∧
        ∀ (t : Fin m → Ω), t ∈ F → ¬ TupleBelow β t → ∀ (a : Finset Ω), (∀ ξ ∈ a, ξ < β) →
          ∃ s ∈ G, ∀ (i : Fin m) (ξ : Ω), ξ ∈ a → x (s i) ξ = x (t i) ξ := by
    intro β
    -- For each finite `a ⊆ Iio β`, the pattern `t ↦ fun i ξ ↦ x (t i) ξ.val` has finite codomain.
    let pat (a : Finset Ω) (t : Fin m → Ω) : Fin m → a → Bool := fun i ξ ↦ x (t i) ξ.val
    let goodA : Set (Finset Ω) := {a : Finset Ω | ∀ ξ ∈ a, ξ < β}
    have hgoodA_cnt : goodA.Countable := by
      have : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
      have hsub : goodA ⊆ range (fun s : Finset (Iio β) ↦
          s.map ⟨Subtype.val, Subtype.val_injective⟩) := by
        intro a ha
        refine ⟨a.subtype (· < β), ?_⟩
        ext ξ
        simp only [Finset.mem_map, Finset.mem_subtype, Function.Embedding.coeFn_mk, Subtype.exists]
        exact ⟨fun ⟨_, _, h1, h2⟩ ↦ h2 ▸ h1, fun h1 ↦ ⟨ξ, ha ξ h1, h1, rfl⟩⟩
      exact (countable_range _).mono hsub
    -- For each `a ∈ goodA` and each realized pattern `p`, pick one representative `t ∈ F`.
    let R (a : Finset Ω) : Set (Fin m → Ω) :=
      ⋃ (p : Fin m → a → Bool)
        (hp : ∃ t ∈ F, ¬ TupleBelow β t ∧ pat a t = p), {hp.choose}
    have hR_fin : ∀ a, (R a).Finite := fun a ↦
      finite_iUnion fun _ ↦ finite_iUnion fun _ ↦ finite_singleton _
    let G : Set (Fin m → Ω) := ⋃ a ∈ goodA, R a
    have hG_cnt : G.Countable := hgoodA_cnt.biUnion fun a _ ↦ (hR_fin a).countable
    have hG_sub : G ⊆ F := by
      intro s hs
      obtain ⟨a, -, hsR⟩ := mem_iUnion₂.mp hs
      obtain ⟨p, hp⟩ := mem_iUnion.mp hsR
      obtain ⟨hex, hsEq⟩ := mem_iUnion.mp hp
      rw [mem_singleton_iff] at hsEq
      exact hsEq ▸ hex.choose_spec.1
    have hG_not_below : ∀ s ∈ G, ¬ TupleBelow β s := by
      intro s hs
      obtain ⟨a, -, hsR⟩ := mem_iUnion₂.mp hs
      obtain ⟨p, hp⟩ := mem_iUnion.mp hsR
      obtain ⟨hex, hsEq⟩ := mem_iUnion.mp hp
      rw [mem_singleton_iff] at hsEq
      exact hsEq ▸ hex.choose_spec.2.1
    -- Bound all coordinates in `range s` and `support (x (s i))` for `s ∈ G`, plus `β`.
    let coords : Set Ω := insert β (⋃ s ∈ G, range s ∪ ⋃ i : Fin m, support (x (s i)))
    have hcoords_cnt : coords.Countable :=
      (hG_cnt.biUnion fun s _ ↦
        (countable_range s).union (countable_iUnion fun i ↦ hx_cnt (s i))).insert β
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hcoords_cnt
    refine ⟨Order.succ γ, G, ?_, hG_sub, hG_not_below, ?_, ?_, ?_⟩
    · exact lt_of_le_of_lt (hγ (mem_insert β _)) (Order.lt_succ γ)
    · intro s hs i
      exact lt_of_le_of_lt (hγ (mem_insert_of_mem β (mem_biUnion hs (Or.inl (mem_range_self i)))))
        (Order.lt_succ γ)
    · intro s hs i ξ hξ
      by_contra htrue
      have hmem : ξ ∈ support (x (s i)) := Bool.eq_true_of_not_eq_false htrue
      have hle := hγ (mem_insert_of_mem β (mem_biUnion hs (Or.inr (mem_iUnion.mpr ⟨i, hmem⟩))))
      exact (lt_of_le_of_lt hle (Order.lt_succ γ)).not_ge hξ
    · intro t ht hnb a ha
      have hp : ∃ s ∈ F, ¬ TupleBelow β s ∧ pat a s = pat a t := ⟨t, ht, hnb, rfl⟩
      refine ⟨hp.choose, mem_biUnion ha (mem_iUnion.mpr ⟨pat a t, mem_iUnion.mpr ⟨hp, rfl⟩⟩), ?_⟩
      intro i ξ hξ
      exact congrFun (congrFun hp.choose_spec.2.2 i) ⟨ξ, hξ⟩
  -- Build increasing sequence `β : ℕ → Ω` and `G : ℕ → Set (Fin m → Ω)`.
  let chain : ℕ → Σ' (β : Ω), Set (Fin m → Ω) :=
    Nat.rec ⟨α, ∅⟩ fun _ p ↦
      let h := next_step p.1
      ⟨h.choose, h.choose_spec.choose⟩
  let β : ℕ → Ω := fun n ↦ (chain n).1
  let G : ℕ → Set (Fin m → Ω) := fun n ↦ (chain (n + 1)).2
  have hβ_strict : StrictMono β := strictMono_nat_of_lt_succ fun n ↦
    (next_step (chain n).1).choose_spec.choose_spec.1
  have hG_sub : ∀ n, G n ⊆ F := fun n ↦
    (next_step (chain n).1).choose_spec.choose_spec.2.1
  have hG_not_below : ∀ n, ∀ s ∈ G n, ¬ TupleBelow (β n) s := fun n ↦
    (next_step (chain n).1).choose_spec.choose_spec.2.2.1
  have hG_below : ∀ n, ∀ s ∈ G n, TupleBelow (β (n + 1)) s := fun n ↦
    (next_step (chain n).1).choose_spec.choose_spec.2.2.2.1
  have hG_pow : ∀ n, ∀ s ∈ G n, ∀ i, x (s i) ∈ PowBelow (β (n + 1)) := fun n ↦
    (next_step (chain n).1).choose_spec.choose_spec.2.2.2.2.1
  have hG_rep : ∀ n, ∀ t ∈ F, ¬ TupleBelow (β n) t → ∀ a : Finset Ω, (∀ ξ ∈ a, ξ < β n) →
      ∃ s ∈ G n, ∀ i ξ, ξ ∈ a → x (s i) ξ = x (t i) ξ := fun n ↦
    (next_step (chain n).1).choose_spec.choose_spec.2.2.2.2.2
  -- Define `δ = sSup (range β)`.
  have hβ_bdd : BddAbove (range β) := OmegaOne.bddAbove_of_countable (countable_range β)
  let δ : Ω := sSup (range β)
  have hβ_le_δ : ∀ n, β n ≤ δ := fun n ↦ le_csSup hβ_bdd (mem_range_self n)
  have hβ_lt_δ : ∀ n, β n < δ := fun n ↦
    lt_of_lt_of_le (hβ_strict (Nat.lt_succ_self n)) (hβ_le_δ (n + 1))
  have hlt_δ_iff : ∀ ξ : Ω, ξ < δ ↔ ∃ n, ξ < β n := by
    intro ξ
    constructor
    · intro hξ
      by_contra! hge
      have hle : δ ≤ ξ := csSup_le (range_nonempty β) (by rintro _ ⟨n, rfl⟩; exact hge n)
      exact hξ.not_ge hle
    · rintro ⟨n, hn⟩
      exact lt_of_lt_of_le hn (hβ_le_δ n)
  -- Enumerate `Iio δ` to form an exhaustion by finite sets `a n ⊆ Iio (β n)`.
  have : Countable (Iio δ) := (OmegaOne.countable_Iio δ).to_subtype
  have : Nonempty (Iio δ) := ⟨⟨β 0, hβ_lt_δ 0⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Iio δ)
  let a : ℕ → Finset Ω := fun n ↦
    ((Finset.range n).image (fun k ↦ (e k).val)).filter (fun ξ ↦ ξ < β n)
  have ha_below : ∀ n, ∀ ξ ∈ a n, ξ < β n := fun n ξ hξ ↦ (Finset.mem_filter.mp hξ).2
  have ha_ev : ∀ ξ < δ, ∀ᶠ n in atTop, ξ ∈ a n := by
    intro ξ hξ
    obtain ⟨k, hk⟩ := he ⟨ξ, hξ⟩
    obtain ⟨n₀, hn₀⟩ := (hlt_δ_iff ξ).mp hξ
    refine eventually_atTop.mpr ⟨max (k + 1) n₀, fun n hn ↦ ?_⟩
    refine Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr
      (lt_of_lt_of_le (Nat.lt_succ_self k) ((le_max_left _ _).trans hn)),
      congrArg Subtype.val hk⟩,
      lt_of_lt_of_le hn₀ (hβ_strict.monotone ((le_max_right _ _).trans hn))⟩
  refine ⟨δ, hβ_lt_δ 0, fun t ht hnb_δ ↦ ?_⟩
  have hnb : ∀ n, ¬ TupleBelow (β n) t := fun n h ↦
    hnb_δ fun i ↦ lt_of_lt_of_le (h i) (hβ_le_δ n)
  choose s hsG hsEq using fun n ↦ hG_rep n t ht (hnb n) (a n) (ha_below n)
  refine ⟨s, ?_, fun n ↦ ⟨hG_sub n (hsG n), fun i ↦ lt_of_lt_of_le (hG_below n (s n) (hsG n) i)
      (hβ_le_δ (n + 1))⟩, ?_⟩
  · -- Injectivity of `s`: `s n` is not below `β n` but is below `β (n + 1)`.
    intro n₁ n₂ hEq
    by_contra hne
    wlog hlt : n₁ < n₂ generalizing n₁ n₂
    · exact this hEq.symm (Ne.symm hne) (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne))
    have h1 : TupleBelow (β n₂) (s n₁) := fun i ↦
      lt_of_lt_of_le (hG_below n₁ (s n₁) (hsG n₁) i) (hβ_strict.monotone hlt)
    rw [hEq] at h1
    exact hG_not_below n₂ (s n₂) (hsG n₂) h1
  · -- Coordinatewise convergence `x (s n i) → trunc δ (x (t i))`.
    intro i
    rw [tendsto_pi_nhds]
    intro ξ
    rw [nhds_discrete, tendsto_pure]
    by_cases hξ : ξ < δ
    · filter_upwards [ha_ev ξ hξ] with n hn
      simp only [trunc, hξ, ↓reduceIte]
      exact hsEq n i ξ hn
    · refine Eventually.of_forall fun n ↦ ?_
      simp only [trunc, hξ, ↓reduceIte]
      exact hG_pow n (s n) (hsG n) i ξ (le_trans (hβ_le_δ (n + 1)) (le_of_not_gt hξ))

/-! ### Non-D-space Lemma (Lemma 2.5) -/

/-- **Non-D Lemma (Lemma 2.5 of Tsaban 2026)**: if `X = range x ⊆ Cantor` is Lindelöf,
`x α ∈ PowBelow α` for every `α : Ω`, and every countable `I : Set Ω` on which `x` is injective
with `x '' I` closed and discrete in `X` has a point `y ∈ X` with `I ⊆ support y`, then `X` is
not a D-space. -/
theorem not_vanDouwenDSpace_of_contains_closed_discrete (x : Ω → Cantor)
    (hx_below : ∀ α, x α ∈ PowBelow α)
    (hLind : LindelofSpace (range x))
    (hdom : ∀ I : Set Ω, I.Countable → InjOn x I →
      IsClosed ((Subtype.val : range x → Cantor) ⁻¹' (x '' I)) →
      IsDiscrete ((Subtype.val : range x → Cantor) ⁻¹' (x '' I)) →
      ∃ y ∈ range x, ∀ α ∈ I, y α = true) :
    ¬ VanDouwenDSpace (range x) := by
  classical
  -- Choose a unique index `idx p : Ω` for each `p : range x` with `x (idx p) = p.val`.
  choose idx hidx using fun p : range x ↦ p.property
  -- Neighborhood assignment `N p = {q : range x | q.val (idx p) = false}`.
  let N : range x → Set (range x) := fun p ↦ {q : range x | q.val (idx p) = false}
  have hN : ∀ p, p ∈ N p ∧ IsOpen (N p) := by
    intro p
    refine ⟨?_, ?_⟩
    · change p.val (idx p) = false
      rw [← hidx p]
      exact hx_below (idx p) (idx p) le_rfl
    · have h : N p = (fun q : range x ↦ q.val (idx p)) ⁻¹' {false} := by ext q; simp only [
        mem_ofPred_eq, mem_preimage, mem_singleton_iff, N]
      rw [h]
      exact (isOpen_discrete _).preimage ((continuous_apply (idx p)).comp continuous_subtypeVal)
  intro hD
  obtain ⟨D, hDclosed, hDdisc, hDcov⟩ := hD N hN
  -- Since `range x` is Lindelöf and `D` is closed and discrete, `D` is countable.
  have hD_cnt : D.Countable := by
    have hDlind : IsLindelof D := hDclosed.isLindelof
    have hDopen : ∀ d ∈ D, ∃ U : Set (range x), IsOpen U ∧ d ∈ U ∧ U ∩ D = {d} := by
      intro d hd
      rw [isDiscrete_iff_forall_mem_exists_isOpen] at hDdisc
      obtain ⟨U, hUo, hUd⟩ := hDdisc d hd
      exact ⟨U, hUo, (Set.ext_iff.mp hUd d).mpr (mem_singleton d) |>.1, hUd⟩
    choose U hUo hdU hUD using hDopen
    -- Extend `U` to an indexed family on `D`.
    have hcov : D ⊆ ⋃ d : D, U d.val d.property := fun d hd ↦ mem_iUnion.mpr ⟨⟨d, hd⟩, hdU d hd⟩
    obtain ⟨t, ht_cnt, ht_cov⟩ := hDlind.elim_countable_subcover
      (fun d : D ↦ U d.val d.property) (fun d ↦ hUo d.val d.property) hcov
    have hsub : D ⊆ Subtype.val '' t := by
      intro d hd
      obtain ⟨d', hd't, hdd'⟩ := mem_iUnion₂.mp (ht_cov hd)
      have hEq : d = d'.val := by
        have : d ∈ U d'.val d'.property ∩ D := ⟨hdd', hd⟩
        rw [hUD d'.val d'.property] at this
        exact mem_singleton_iff.mp this
      exact ⟨d', hd't, hEq.symm⟩
    exact (ht_cnt.image Subtype.val).mono hsub
  let I : Set Ω := idx '' D
  have hI_cnt : I.Countable := hD_cnt.image idx
  have hI_inj : InjOn x I := by
    rintro _ ⟨p, -, rfl⟩ _ ⟨q, -, rfl⟩ hEq
    rw [hidx p, hidx q] at hEq
    exact congrArg idx (Subtype.ext hEq)
  have hI_pre : (Subtype.val : range x → Cantor) ⁻¹' (x '' I) = D := by
    ext p
    simp only [mem_preimage, mem_image, I]
    constructor
    · rintro ⟨_, ⟨q, hqD, rfl⟩, hEq⟩
      rw [hidx q] at hEq
      exact Subtype.ext hEq.symm ▸ hqD
    · intro hpD
      exact ⟨idx p, ⟨p, hpD, rfl⟩, hidx p⟩
  rw [← hI_pre] at hDclosed hDdisc
  obtain ⟨y, hy_range, hy_dom⟩ := hdom I hI_cnt hI_inj hDclosed hDdisc
  have hy_cov : (⟨y, hy_range⟩ : range x) ∈ ⋃ d ∈ D, N d := by
    rw [hDcov]; exact mem_univ _
  obtain ⟨d, hdD, hyd⟩ := mem_iUnion₂.mp hy_cov
  have htrue : y (idx d) = true := hy_dom (idx d) (mem_image_of_mem idx hdD)
  have hfalse : y (idx d) = false := hyd
  rw [htrue] at hfalse
  exact Bool.noConfusion hfalse

end TopologyByExample.Tsaban

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.TsabanDSpace.Construction
section _Consolidated_002

/-!
# Tsaban's CH construction of a regular hereditarily Lindelöf non-D-space

This file formalizes Section 3 of Boaz Tsaban, *A consistent solution of the D-space Problem*
(arXiv:2609.08039, September 2026): assuming the Continuum Hypothesis (`𝔠 = ℵ₁`), we construct
a subspace `X ⊆ Cantor` that is regular, `T₁`, `T₂`, `T₃.₅` (indeed zero-dimensional),
hereditarily Lindelöf, and not a D-space.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Tsaban

/-! ### Cofinal enumerations under CH -/

/-- Under CH, every countably-supported point of `Cantor` appears unboundedly often in an
enumeration `q : Ω → Cantor`. -/
theorem exists_cofinal_points_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ q : Ω → Cantor, ∀ x : Cantor, (support x).Countable →
      ∀ γ : Ω, ∃ α : Ω, γ < α ∧ q α = x := by
  classical
  let C := {x : Cantor // (support x).Countable}
  have hC_le : #C ≤ ℵ₁ := by
    -- Every `x : C` lies in `PowBelow α` for some `α : Ω`.
    have hmap : ∀ x : C, ∃ α : Ω, x.val ∈ PowBelow α := by
      intro x
      obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable x.property
      refine ⟨Order.succ γ, fun i hi ↦ ?_⟩
      by_contra htrue
      have hmem : i ∈ support x.val := Bool.eq_true_of_not_eq_false htrue
      exact (lt_of_le_of_lt (hγ hmem) (Order.lt_succ γ)).not_ge hi
    choose αOf hαOf using hmap
    let f : C → Σ α : Ω, (Iio α → Bool) := fun x ↦ ⟨αOf x, fun i ↦ x.val i.val⟩
    have hf : Function.Injective f := by
      intro x y hEq
      have hα : αOf x = αOf y := congrArg Sigma.fst hEq
      apply Subtype.ext
      ext i
      by_cases hi : i < αOf x
      · have hfn : ∀ (α β : Ω) (h : α = β) (g₁ : Iio α → Bool) (g₂ : Iio β → Bool)
            (hhi : i < α), (⟨α, g₁⟩ : Σ γ, Iio γ → Bool) = ⟨β, g₂⟩ →
            g₁ ⟨i, hhi⟩ = g₂ ⟨i, h ▸ hhi⟩ := by
          rintro _ _ rfl g₁ g₂ hhi he
          exact congrFun (eq_of_heq (Sigma.ext_iff.mp he).2) ⟨i, hhi⟩
        exact hfn (αOf x) (αOf y) hα (fun j ↦ x.val j.val) (fun j ↦ y.val j.val) hi hEq
      · have hx0 := hαOf x i (le_of_not_gt hi)
        have hy0 := hαOf y i (hα ▸ le_of_not_gt hi)
        rw [hx0, hy0]
    calc #C ≤ #(Σ α : Ω, (Iio α → Bool)) := mk_le_of_injective hf
      _ = Cardinal.sum (fun α : Ω ↦ #(Iio α → Bool)) := mk_sigma _
      _ ≤ Cardinal.sum (fun _ : Ω ↦ ℵ₁) := by
          refine Cardinal.sum_le_sum _ _ fun α ↦ ?_
          rw [mk_arrow, mk_bool, lift_id, lift_id]
          have hIio : #(Iio α) ≤ ℵ₀ := le_aleph0_iff_set_countable.mpr (OmegaOne.countable_Iio α)
          calc (2 : Cardinal.{0}) ^ #(Iio α) ≤ 2 ^ ℵ₀ :=
                Cardinal.power_le_power_left (by norm_num) hIio
            _ = ℵ₁ := by rw [two_power_aleph0, hCH]
      _ = #Ω * ℵ₁ := by simp only [Cardinal.sum_const, lift_id]
      _ = ℵ₁ := by rw [card_Omega, mul_eq_self aleph0_lt_aleph_one.le]
  have hC_ne : Nonempty C := ⟨⟨fun _ ↦ false, by simp [support]⟩⟩
  have hC_prod_le : #(C × Ω) ≤ #Ω := by
    rw [mk_prod, lift_id, lift_id, card_Omega]
    calc #C * ℵ₁ ≤ ℵ₁ * ℵ₁ := mul_le_mul_left hC_le ℵ₁
      _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  have hC_prod_ge : #Ω ≤ #(C × Ω) := by
    refine mk_le_of_injective (f := fun α : Ω ↦ (Classical.arbitrary C, α)) ?_
    intro α β h; exact congrArg Prod.snd h
  obtain ⟨e⟩ := Cardinal.eq.mp (le_antisymm hC_prod_le hC_prod_ge).symm
  -- `e : Ω ≃ C × Ω`
  refine ⟨fun α ↦ (e α).1.val, fun x hx γ ↦ ?_⟩
  let S : Set Ω := {α : Ω | (e α).1 = ⟨x, hx⟩}
  have hS_unc : ¬ S.Countable := by
    intro hSc
    have hcard : ℵ₁ ≤ #S := by
      rw [← card_Omega]
      refine mk_le_of_injective (f := fun β : Ω ↦ ⟨e.symm (⟨x, hx⟩, β), by simp [S]⟩) ?_
      intro β₁ β₂ h
      have := congrArg Subtype.val h
      exact congrArg Prod.snd (e.symm.injective this)
    exact (aleph0_lt_aleph_one.trans_le hcard).not_ge (le_aleph0_iff_set_countable.mpr hSc)
  by_contra! hle
  exact hS_unc ((OmegaOne.countable_Iic γ).mono fun α hα ↦ by
    by_contra hgt
    exact hle α (lt_of_not_ge hgt) (congrArg Subtype.val hα))

/-- Under CH, every countable family of `m`-tuples in `Ω` appears unboundedly often in an
enumeration `F : Ω → Σ m : ℕ, Set (Fin m → Ω)`. -/
theorem exists_cofinal_families_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ F : Ω → Σ m : ℕ, Set (Fin m → Ω),
      ∀ (m : ℕ) (B : Set (Fin m → Ω)), B.Countable →
        ∀ γ : Ω, ∃ α : Ω, γ < α ∧ F α = ⟨m, B⟩ := by
  classical
  let Fam := Σ m : ℕ, {B : Set (Fin m → Ω) // B.Countable}
  have hFam_le : #Fam ≤ ℵ₁ := by
    -- Each nonempty countable `B : Set (Fin m → Ω)` is `range f` for some `f : ℕ → Fin m → Iio α`.
    let Code := Unit ⊕ Σ (m : ℕ) (α : Ω), (ℕ → Fin m → Iio α)
    let decode : Code → Fam := fun c ↦ match c with
      | Sum.inl () => ⟨0, ⟨∅, countable_empty⟩⟩
      | Sum.inr ⟨m, α, f⟩ =>
          ⟨m, ⟨range (fun n i ↦ (f n i).val), countable_range _⟩⟩
    have hsurj : ∀ p : Fam, p.2.val.Nonempty → ∃ c : Code, decode c = p := by
      rintro ⟨m, ⟨B, hBcnt⟩⟩ hBne
      have : Countable B := hBcnt.to_subtype
      have : Nonempty B := hBne.to_subtype
      obtain ⟨g, hg⟩ := exists_surjective_nat B
      let coords : Set Ω := ⋃ n : ℕ, range (g n).val
      have hcoords_cnt : coords.Countable := countable_iUnion fun n ↦ countable_range _
      obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hcoords_cnt
      let α := Order.succ γ
      let f : ℕ → Fin m → Iio α := fun n i ↦
        ⟨(g n).val i, lt_of_le_of_lt (hγ (mem_iUnion.mpr ⟨n, mem_range_self i⟩)) (Order.lt_succ γ)⟩
      refine ⟨Sum.inr ⟨m, α, f⟩, ?_⟩
      dsimp only [decode]
      congr 1
      apply Subtype.ext
      ext s
      simp only [mem_range, f]
      constructor
      · rintro ⟨n, rfl⟩; exact (g n).property
      · intro hs
        obtain ⟨n, hn⟩ := hg ⟨s, hs⟩
        exact ⟨n, congrArg Subtype.val hn⟩
    -- Separate empty families (only `ℕ` of them) from nonempty ones.
    let Fam' := ℕ ⊕ Code
    let decode' : Fam' → Fam := fun c ↦ match c with
      | Sum.inl m => ⟨m, ⟨∅, countable_empty⟩⟩
      | Sum.inr c => decode c
    have hsurj' : Function.Surjective decode' := by
      intro p
      by_cases hne : p.2.val.Nonempty
      · obtain ⟨c, hc⟩ := hsurj p hne
        exact ⟨Sum.inr c, hc⟩
      · rw [not_nonempty_iff_eq_empty] at hne
        refine ⟨Sum.inl p.1, ?_⟩
        rcases p with ⟨m, ⟨B, hB⟩⟩
        exact Sigma.ext rfl (heq_of_eq (Subtype.ext hne.symm))
    have hCode_le : #Code ≤ ℵ₁ := by
      rw [mk_sum, lift_id, lift_id, mk_punit]
      have h2 : #(Σ (m : ℕ) (α : Ω), (ℕ → Fin m → Iio α)) ≤ ℵ₁ := by
        rw [mk_sigma]
        calc Cardinal.sum (fun m : ℕ ↦ #(Σ α : Ω, (ℕ → Fin m → Iio α)))
            ≤ Cardinal.sum (fun _ : ℕ ↦ ℵ₁) := by
              refine Cardinal.sum_le_sum _ _ fun m ↦ ?_
              rw [mk_sigma]
              calc Cardinal.sum (fun α : Ω ↦ #(ℕ → Fin m → Iio α))
                  ≤ Cardinal.sum (fun _ : Ω ↦ ℵ₁) := by
                    refine Cardinal.sum_le_sum _ _ fun α ↦ ?_
                    have hIio : #(Iio α) ≤ ℵ₀ :=
                      le_aleph0_iff_set_countable.mpr (OmegaOne.countable_Iio α)
                    rw [mk_arrow, mk_arrow, mk_nat, mk_fin, lift_id, lift_id, lift_id, lift_id]
                    calc (#(Iio α) ^ (m : Cardinal.{0})) ^ ℵ₀
                        ≤ (ℵ₀ ^ (m : Cardinal.{0})) ^ ℵ₀ :=
                          Cardinal.power_le_power_right (Cardinal.power_le_power_right hIio)
                      _ ≤ (ℵ₀ ^ ℵ₀) ^ ℵ₀ := by
                          refine Cardinal.power_le_power_right ?_
                          exact Cardinal.power_le_power_left (by simp) natCast_lt_aleph0.le
                      _ = ℵ₀ ^ (ℵ₀ * ℵ₀) := by rw [← Cardinal.power_mul]
                      _ = ℵ₀ ^ ℵ₀ := by rw [mul_eq_self le_rfl]
                      _ = ℵ₁ := by rw [aleph0_power_aleph0, hCH]
                _ = #Ω * ℵ₁ := by simp only [Cardinal.sum_const, lift_id]
                _ = ℵ₁ := by rw [card_Omega, mul_eq_self aleph0_lt_aleph_one.le]
          _ = #ℕ * ℵ₁ := by simp only [Cardinal.sum_const, lift_id]
          _ = ℵ₁ := by
              rw [mk_nat]
              exact Cardinal.mul_eq_right aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le (by simp)
      exact add_le_of_le aleph0_lt_aleph_one.le (one_le_aleph0.trans aleph0_lt_aleph_one.le) h2
    have hFam'_le : #Fam' ≤ ℵ₁ := by
      rw [mk_sum, lift_id, lift_id, mk_nat]
      exact add_le_of_le aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le hCode_le
    exact (mk_le_of_surjective hsurj').trans hFam'_le
  have hFam_ne : Nonempty Fam := ⟨⟨0, ⟨∅, countable_empty⟩⟩⟩
  have hProd_le : #(Fam × Ω) ≤ #Ω := by
    rw [mk_prod, lift_id, lift_id, card_Omega]
    calc #Fam * ℵ₁ ≤ ℵ₁ * ℵ₁ := mul_le_mul_left hFam_le ℵ₁
      _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  have hProd_ge : #Ω ≤ #(Fam × Ω) := by
    refine mk_le_of_injective (f := fun α : Ω ↦ (Classical.arbitrary Fam, α)) ?_
    intro α β h; exact congrArg Prod.snd h
  obtain ⟨e⟩ := Cardinal.eq.mp (le_antisymm hProd_le hProd_ge).symm
  refine ⟨fun α ↦ ⟨(e α).1.1, (e α).1.2.val⟩, fun m B hB γ ↦ ?_⟩
  let p : Fam := ⟨m, ⟨B, hB⟩⟩
  let S : Set Ω := {α : Ω | (e α).1 = p}
  have hS_unc : ¬ S.Countable := by
    intro hSc
    have hcard : ℵ₁ ≤ #S := by
      rw [← card_Omega]
      refine mk_le_of_injective (f := fun β : Ω ↦ ⟨e.symm (p, β), by simp [S]⟩) ?_
      intro β₁ β₂ h
      exact congrArg Prod.snd (e.symm.injective (congrArg Subtype.val h))
    exact (aleph0_lt_aleph_one.trans_le hcard).not_ge (le_aleph0_iff_set_countable.mpr hSc)
  by_contra! hle
  exact hS_unc ((OmegaOne.countable_Iic γ).mono fun α hα ↦ by
    by_contra hgt
    have hEq : (⟨(e α).1.1, (e α).1.2.val⟩ : Σ m : ℕ, Set (Fin m → Ω)) = ⟨m, B⟩ := by
      rw [hα]
    exact hle α (lt_of_not_ge hgt) hEq)

/-! ### The transfinite construction (Section 3) -/

/-- The bundled data of Tsaban's CH construction: points `x : Ω → Cantor` and open sets
`O : Ω → Set Cantor`, together with the enumerations `q`, `m`, `F`. -/
structure ConstructionData where
  /-- Enumeration of countably-supported points of `Cantor`. -/
  q : Ω → Cantor
  hq : ∀ x : Cantor, (support x).Countable → ∀ γ : Ω, ∃ α : Ω, γ < α ∧ q α = x
  /-- Tuple length at stage `α`. -/
  m : Ω → ℕ
  /-- Countable family of `m α`-tuples below `α` enumerated at stage `α`. -/
  F : ∀ α : Ω, Set (Fin (m α) → Ω)
  hF_below : ∀ α, ∀ s ∈ F α, TupleBelow α s
  hF_cofinal : ∀ (k : ℕ) (B : Set (Fin k → Ω)), B.Countable →
    ∀ γ : Ω, (∀ s ∈ B, TupleBelow γ s) →
      ∃ α : Ω, γ ≤ α ∧ ∃ hm : m α = k, ∀ s : Fin k → Ω,
        (fun i ↦ s (Fin.cast hm i)) ∈ F α ↔ s ∈ B

/-- Construct `ConstructionData` from CH. -/
theorem exists_constructionData_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    Nonempty ConstructionData := by
  obtain ⟨q, hq⟩ := exists_cofinal_points_of_ch hCH
  obtain ⟨Fraw, hFraw⟩ := exists_cofinal_families_of_ch hCH
  refine ⟨⟨q, hq, fun α ↦ (Fraw α).1, fun α ↦ {s ∈ (Fraw α).2 | TupleBelow α s},
    fun _ _ hs ↦ hs.2, ?_⟩⟩
  intro k B hB γ hBbelow
  obtain ⟨α, hγα, hFα⟩ := hFraw k B hB γ
  have hm : (Fraw α).1 = k := congrArg Sigma.fst hFα
  refine ⟨α, hγα.le, hm, fun s ↦ ?_⟩
  have hmem_iff : ∀ (p : Σ m : ℕ, Set (Fin m → Ω)) (hp : p = ⟨k, B⟩),
      (fun i : Fin p.1 ↦ s (Fin.cast (congrArg Sigma.fst hp) i)) ∈ p.2 ↔ s ∈ B := by
    rintro _ rfl; rfl
  have hiff := hmem_iff (Fraw α) hFα
  constructor
  · rintro ⟨hs1, -⟩
    exact hiff.mp hs1
  · intro hsB
    exact ⟨hiff.mpr hsB, fun i ↦ lt_of_lt_of_le (hBbelow s hsB (Fin.cast hm i)) hγα.le⟩

namespace ConstructionData

variable (D : ConstructionData)

/-- State produced at stage `α`: a point `x α : Cantor` and an open set `O α : Set Cantor`. -/
abbrev StageVal := Cantor × Set Cantor

open Classical in
/-- The transfinite recursion defining `(x α, O α)` for `α : Ω`. -/
noncomputable def recStep (α : Ω) (prev : ∀ β : Ω, β < α → StageVal) : StageVal :=
  let Gprev : ∀ β : Ω, β ≤ α → Set Cantor := fun β hβα ↦
    ⋂ (γ : Ω) (hγ : γ < β), (prev γ (lt_of_lt_of_le hγ hβα)).2
  let Uα : Set Cantor := ⋃ (β : Ω) (hβα : β ≤ α), Gprev β hβα ∩ PowBelow β
  let xα : Cantor := if D.q α ∈ Uα then D.q α else fun _ ↦ false
  let act' : Prop :=
    0 < D.m α ∧
    (∀ s ∈ D.F α, StrictMono s) ∧
    PairwiseDisjointTuples (D.F α) ∧
    ∃ (s : ℕ → Fin (D.m α) → Ω) (hs : ∀ n, s n ∈ D.F α) (p : Fin (D.m α) → Cantor),
      Function.Injective s ∧
      (∀ i, p i ∈ Uα) ∧
      ∀ i, Tendsto (fun n ↦ (prev (s n i) (D.hF_below α (s n) (hs n) i)).1) atTop (𝓝 (p i))
  let Oα : Set Cantor := if act' then ⋂ b : Fin (D.m α) → Bool, cylUnion b (D.F α) else univ
  (xα, Oα)

/-- The sequence of pairs `(x α, O α)` defined by well-founded recursion on `Ω`. -/
noncomputable def stage : Ω → StageVal :=
  WellFoundedLT.fix D.recStep

/-- The `α`-th point `x α` of the space. -/
noncomputable def x (α : Ω) : Cantor := (D.stage α).1

/-- The `α`-th open set `O α`. -/
noncomputable def O (α : Ω) : Set Cantor := (D.stage α).2

/-- The intersection `G α = ⋂ β < α, O β`. -/
def G (α : Ω) : Set Cantor := ⋂ (β : Ω) (_ : β < α), D.O β

/-- The cumulative union `U α = ⋃ β ≤ α, G β ∩ PowBelow β`. -/
def U (α : Ω) : Set Cantor := ⋃ (β : Ω) (_ : β ≤ α), D.G β ∩ PowBelow β

/-- The active-stage condition at `α`. -/
def Active (α : Ω) : Prop :=
  0 < D.m α ∧
  (∀ s ∈ D.F α, StrictMono s) ∧
  PairwiseDisjointTuples (D.F α) ∧
  ∃ (s : ℕ → Fin (D.m α) → Ω) (_ : ∀ n, s n ∈ D.F α) (p : Fin (D.m α) → Cantor),
    Function.Injective s ∧
    (∀ i, p i ∈ D.U α) ∧
    ∀ i, Tendsto (fun n ↦ D.x (s n i)) atTop (𝓝 (p i))

open Classical in
theorem x_eq (α : Ω) :
    D.x α = if D.q α ∈ D.U α then D.q α else fun _ ↦ false := by
  change (WellFoundedLT.fix D.recStep α).1 = _
  rw [WellFoundedLT.fix_eq]
  rfl

open Classical in
theorem O_eq (α : Ω) :
    D.O α = if D.Active α then ⋂ b : Fin (D.m α) → Bool, cylUnion b (D.F α) else univ := by
  change (WellFoundedLT.fix D.recStep α).2 = _
  rw [WellFoundedLT.fix_eq]
  dsimp only [recStep]
  congr 1

/-- The constructed subspace `X = range D.x ⊆ Cantor`. -/
def X : Set Cantor := range D.x

theorem zero_mem_G_bot : (fun _ : Ω ↦ false) ∈ D.G ⊥ ∩ PowBelow ⊥ := by
  refine ⟨?_, fun _ _ ↦ rfl⟩
  simp only [G, mem_iInter]
  intro β hβ
  exact absurd hβ (not_lt_of_ge bot_le)

theorem x_mem_U (α : Ω) : D.x α ∈ D.U α := by
  rw [D.x_eq α]
  split_ifs with h
  · exact h
  · exact mem_iUnion₂.mpr ⟨⊥, bot_le, D.zero_mem_G_bot⟩

theorem x_mem_powBelow (α : Ω) : D.x α ∈ PowBelow α := by
  obtain ⟨β, hβα, -, hβ⟩ := mem_iUnion₂.mp (D.x_mem_U α)
  intro i hi
  exact hβ i (le_trans hβα hi)

theorem support_x_countable (α : Ω) : (support (D.x α)).Countable := by
  refine (OmegaOne.countable_Iio α).mono fun i hi ↦ ?_
  by_contra hge
  have hf := D.x_mem_powBelow α i (le_of_not_gt hge)
  rw [show D.x α i = true from hi] at hf
  exact Bool.noConfusion hf

/-- **Claim 3.1**: `X = ⋃ α : Ω, G α ∩ PowBelow α`. -/
theorem X_eq_iUnion : D.X = ⋃ α : Ω, D.G α ∩ PowBelow α := by
  classical
  ext y
  constructor
  · rintro ⟨α, rfl⟩
    obtain ⟨β, -, hβ⟩ := mem_iUnion₂.mp (D.x_mem_U α)
    exact mem_iUnion.mpr ⟨β, hβ⟩
  · intro hy
    obtain ⟨β, hyG, hyP⟩ := mem_iUnion.mp hy
    have hcnt : (support y).Countable := by
      refine (OmegaOne.countable_Iio β).mono fun i hi ↦ ?_
      by_contra hge
      have hf := hyP i (le_of_not_gt hge)
      rw [show y i = true from hi] at hf
      exact Bool.noConfusion hf
    obtain ⟨α, hβα, hqα⟩ := D.hq y hcnt β
    refine ⟨α, ?_⟩
    rw [D.x_eq α, hqα]
    have hyU : y ∈ D.U α := mem_iUnion₂.mpr ⟨β, hβα.le, hyG, hyP⟩
    rw [ite_eq_left_iff.mpr fun h ↦ absurd hyU h]

/-- **Claim 3.2**: for every `y ∈ X` and `γ : Ω`, `trunc γ y ∈ U γ`. -/
theorem trunc_mem_U {y : Cantor} (hy : y ∈ D.X) (γ : Ω) : trunc γ y ∈ D.U γ := by
  classical
  rw [D.X_eq_iUnion] at hy
  obtain ⟨α, hyG, hyP⟩ := mem_iUnion.mp hy
  by_cases hαγ : α ≤ γ
  · rw [trunc_eq_of_mem_powBelow (fun i hi ↦ hyP i (le_trans hαγ hi))]
    exact mem_iUnion₂.mpr ⟨α, hαγ, hyG, hyP⟩
  · have hγα : γ < α := lt_of_not_ge hαγ
    refine mem_iUnion₂.mpr ⟨γ, le_rfl, ?_, trunc_mem_powBelow γ y⟩
    simp only [G, mem_iInter]
    intro β hβγ
    have hyO : y ∈ D.O β := mem_iInter₂.mp hyG β (lt_trans hβγ hγα)
    rw [D.O_eq β] at hyO ⊢
    split_ifs with hact
    · rw [ite_eq_left_iff.mpr fun h ↦ absurd hact h] at hyO
      simp only [mem_iInter] at hyO ⊢
      intro b
      obtain ⟨s, hsF, hys⟩ := mem_iUnion₂.mp (hyO b)
      refine mem_biUnion hsF ?_
      exact (mem_cyl_trunc_iff (fun i ↦ lt_trans (D.hF_below β s hsF i) hβγ)).mpr hys
    · exact mem_univ _

/-- **Claim 3.3**: `D.X` is hereditarily Lindelöf. -/
theorem hereditarilyLindelof_X : HereditarilyLindelofSpace D.X := by
  refine hereditarilyLindelof_of_disjoint_families D.X fun k hk b B hBmono hBdisj ↦ ?_
  by_cases hBcnt : B.Countable
  · exact ⟨B, subset_rfl, hBcnt, inter_subset_right⟩
  -- `B` is uncountable: apply Approximation Proposition 2.3 at `α = ⊥`.
  obtain ⟨δ, -, hδ⟩ := exists_approx_ordinal hk B D.x D.support_x_countable ⊥
  -- Since `B` is uncountable, some `t ∈ B` is not strictly below `δ`.
  have hex_t : ∃ t ∈ B, ¬ TupleBelow δ t := by
    by_contra! hall
    have hsub : B ⊆ range (fun f : Fin k → Iio δ ↦ fun i ↦ (f i).val) := by
      intro t ht
      exact ⟨fun i ↦ ⟨t i, hall t ht i⟩, rfl⟩
    have : Countable (Iio δ) := (OmegaOne.countable_Iio δ).to_subtype
    exact hBcnt ((countable_range _).mono hsub)
  obtain ⟨t, htB, ht_not_below⟩ := hex_t
  obtain ⟨s, hs_inj, hs_prop, hs_tend⟩ := hδ t htB ht_not_below
  let B₀ : Set (Fin k → Ω) := range s
  have hB₀_sub : B₀ ⊆ B := by rintro _ ⟨n, rfl⟩; exact (hs_prop n).1
  have hB₀_cnt : B₀.Countable := countable_range s
  have hB₀_below : ∀ u ∈ B₀, TupleBelow δ u := by rintro _ ⟨n, rfl⟩; exact (hs_prop n).2
  obtain ⟨α, hδα, hmα, hFα⟩ := D.hF_cofinal k B₀ hB₀_cnt δ hB₀_below
  -- Show stage `α` is active!
  have hact : D.Active α := by
    subst hmα
    refine ⟨hk, fun u hu ↦ hBmono u (hB₀_sub ((hFα u).mp hu)),
      hBdisj.mono (fun u hu ↦ hB₀_sub ((hFα u).mp hu)),
      s, fun n ↦ (hFα (s n)).mpr (mem_range_self n),
      fun i ↦ trunc δ (D.x (t i)), hs_inj, ?_, hs_tend⟩
    intro i
    have hmemUδ : trunc δ (D.x (t i)) ∈ D.U δ := D.trunc_mem_U (mem_range_self (t i)) δ
    obtain ⟨β, hβδ, hβ⟩ := mem_iUnion₂.mp hmemUδ
    exact mem_iUnion₂.mpr ⟨β, le_trans hβδ hδα, hβ⟩
  -- Therefore `O α ⊆ cylUnion b B₀` (transported along `hmα`).
  have hOα_sub : D.O α ⊆ cylUnion b B₀ := by
    classical
    intro y hy
    rw [D.O_eq α, ite_eq_left_iff.mpr fun h ↦ absurd hact h] at hy
    subst hmα
    obtain ⟨u, huF, hyu⟩ := mem_iUnion₂.mp (mem_iInter.mp hy b)
    exact mem_biUnion ((hFα u).mp huF) hyu
  -- Every `y ∈ D.X \ D.O α` lies in `PowBelow α`.
  have hdiff_sub : D.X \ D.O α ⊆ PowBelow α := by
    rintro y ⟨hyX, hyO⟩
    rw [D.X_eq_iUnion] at hyX
    obtain ⟨β, hyG, hyP⟩ := mem_iUnion.mp hyX
    have hβα : β ≤ α := by
      by_contra hgt
      exact hyO (mem_iInter₂.mp hyG α (lt_of_not_ge hgt))
    intro i hi
    exact hyP i (le_trans hβα hi)
  -- `PowBelow α` is second-countable, hence hereditarily Lindelöf, so `PowBelow α ∩ cylUnion b B`
  -- is covered by countably many `[b, u]` with `u ∈ B`.
  have hLind : IsLindelof (PowBelow α ∩ cylUnion b B) := by
    let S : Set (PowBelow α) := (Subtype.val : PowBelow α → Cantor) ⁻¹' cylUnion b B
    have hSL : IsLindelof S := isLindelof_iff_lindelofSpace.mpr inferInstance
    have himg : Subtype.val '' S = PowBelow α ∩ cylUnion b B := by
      ext y; simp only [Subtype.image_preimage_coe, mem_inter_iff, S]
    rw [← himg]
    exact hSL.image continuous_subtypeVal
  obtain ⟨B₁, hB₁cnt, hB₁cov⟩ :=
    hLind.elim_countable_subcover (fun u : B ↦ cyl b u.val) (fun u ↦ isOpen_cyl b u.val)
      (fun y hy ↦ by
        obtain ⟨u, huB, hyu⟩ := mem_iUnion₂.mp hy.2
        exact mem_iUnion.mpr ⟨⟨u, huB⟩, hyu⟩)
  refine ⟨B₀ ∪ Subtype.val '' B₁, union_subset hB₀_sub (image_subset_iff.mpr fun u _ ↦ u.property),
    hB₀_cnt.union (hB₁cnt.image _), fun y ⟨hyX, hyB⟩ ↦ ?_⟩
  by_cases hyO : y ∈ D.O α
  · obtain ⟨u, huB₀, hyu⟩ := mem_iUnion₂.mp (hOα_sub hyO)
    exact mem_biUnion (Or.inl huB₀) hyu
  · have hyP : y ∈ PowBelow α := hdiff_sub ⟨hyX, hyO⟩
    obtain ⟨u, huB₁, hyu⟩ := mem_iUnion₂.mp (hB₁cov ⟨hyP, hyB⟩)
    exact mem_biUnion (Or.inr (mem_image_of_mem Subtype.val huB₁)) hyu

/-- **Claim 3.4**: `D.X` is not a D-space. -/
theorem not_vanDouwenDSpace_X : ¬ VanDouwenDSpace D.X := by
  have hHL : HereditarilyLindelofSpace (range D.x) := D.hereditarilyLindelof_X
  have hLind : LindelofSpace (range D.x) := inferInstance
  refine not_vanDouwenDSpace_of_contains_closed_discrete D.x D.x_mem_powBelow hLind ?_
  intro I hIcnt hIinj hIclosed hIdisc
  -- For every active stage `β`, infinitely many `u ∈ D.F β` are disjoint from `I`.
  have hact_inf : ∀ β : Ω, D.Active β → {u ∈ D.F β | Disjoint (range u) I}.Infinite := by
    intro β hact
    obtain ⟨hmβ, hmonoβ, hdisjβ, s, hsF, p, hs_inj, hpU, hp_tend⟩ := hact
    -- Show that for each `i : Fin (D.m β)`, `{n : ℕ | s n i ∈ I}` is finite.
    have hfin_i : ∀ i : Fin (D.m β), {n : ℕ | s n i ∈ I}.Finite := by
      intro i
      by_contra hinf
      have hinf' : {n : ℕ | s n i ∈ I}.Infinite := hinf
      -- `p i ∈ D.U β ⊆ D.X`, and `D.x (s n i) → p i` in `Cantor`, hence in `D.X`.
      have hpiX : p i ∈ D.X := by
        rw [D.X_eq_iUnion]
        obtain ⟨γ, -, hγ⟩ := mem_iUnion₂.mp (hpU i)
        exact mem_iUnion.mpr ⟨γ, hγ⟩
      let pX : range D.x := ⟨p i, hpiX⟩
      have htendX : Tendsto (fun n ↦ (⟨D.x (s n i), mem_range_self _⟩ : range D.x)) atTop (𝓝 pX) :=
        tendsto_subtype_rng.mpr (hp_tend i)
      -- Since `s n` are pairwise disjoint, `n ↦ s n i` is injective, so on `M = {n | s n i ∈ I}`
      -- the points `D.x (s n i)` are distinct elements of the closed discrete set `IX`.
      let IX : Set (range D.x) := (Subtype.val : range D.x → Cantor) ⁻¹' (D.x '' I)
      have hpi_mem : pX ∈ IX := by
        dsimp only [IX]
        rw [← hIclosed.closure_eq, mem_closure_iff]
        intro V hVo hpV
        obtain ⟨N, hN⟩ := eventually_atTop.mp (htendX.eventually (hVo.mem_nhds hpV))
        obtain ⟨n, hnM, hNn⟩ := hinf'.exists_gt N
        exact ⟨⟨D.x (s n i), mem_range_self _⟩, hN n hNn.le, mem_image_of_mem D.x hnM⟩
      rw [isDiscrete_iff_forall_mem_exists_isOpen] at hIdisc
      obtain ⟨V, hVo, hVeq⟩ := hIdisc pX hpi_mem
      have hpV : pX ∈ V := (Set.ext_iff.mp hVeq pX).mpr (mem_singleton pX) |>.1
      obtain ⟨N, hN⟩ := eventually_atTop.mp (htendX.eventually (hVo.mem_nhds hpV))
      obtain ⟨n₁, hn₁M, hNn₁⟩ := hinf'.exists_gt N
      obtain ⟨n₂, hn₂M, hn₁n₂⟩ := hinf'.exists_gt n₁
      have h1 : (⟨D.x (s n₁ i), mem_range_self _⟩ : range D.x) = pX := by
        have : (⟨D.x (s n₁ i), mem_range_self _⟩ : range D.x) ∈ V ∩ IX :=
          ⟨hN n₁ hNn₁.le, mem_image_of_mem D.x hn₁M⟩
        rw [hVeq] at this
        exact mem_singleton_iff.mp this
      have h2 : (⟨D.x (s n₂ i), mem_range_self _⟩ : range D.x) = pX := by
        have : (⟨D.x (s n₂ i), mem_range_self _⟩ : range D.x) ∈ V ∩ IX :=
          ⟨hN n₂ (hNn₁.le.trans hn₁n₂.le), mem_image_of_mem D.x hn₂M⟩
        rw [hVeq] at this
        exact mem_singleton_iff.mp this
      have hxEq : D.x (s n₁ i) = D.x (s n₂ i) := congrArg Subtype.val (h1.trans h2.symm)
      have hsEq : s n₁ i = s n₂ i := hIinj hn₁M hn₂M hxEq
      have hne_s : s n₁ ≠ s n₂ := fun h ↦ hn₁n₂.ne (hs_inj h)
      exact disjoint_left.mp (hdisjβ (hsF n₁) (hsF n₂) hne_s) (mem_range_self i)
        (hsEq ▸ mem_range_self i)
    have hbad_fin : {n : ℕ | ¬ Disjoint (range (s n)) I}.Finite := by
      have hsub : {n : ℕ | ¬ Disjoint (range (s n)) I} ⊆
          ⋃ i : Fin (D.m β), {n : ℕ | s n i ∈ I} := by
        intro n hn
        have hn' : ¬ Disjoint (range (s n)) I := hn
        rw [not_disjoint_iff] at hn'
        obtain ⟨_, ⟨i, rfl⟩, hiI⟩ := hn'
        exact mem_iUnion.mpr ⟨i, hiI⟩
      exact (finite_iUnion hfin_i).subset hsub
    have hgood_inf : {n : ℕ | Disjoint (range (s n)) I}.Infinite :=
      (infinite_univ.sdiff hbad_fin).mono fun n hn ↦ by simpa only [mem_ofPred_eq,
          not_not] using hn.2
    exact (hgood_inf.image hs_inj.injOn).mono (by
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨hsF n, hn⟩)
  -- Pick `α : Ω` strictly above `I`.
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hIcnt
  let α : Ω := Order.succ γ
  have hIbelow : ∀ ξ ∈ I, ξ < α := fun ξ hξ ↦ lt_of_le_of_lt (hγ hξ) (Order.lt_succ γ)
  let ActBelow : Set Ω := {β : Ω | β < α ∧ D.Active β}
  by_cases hActEmpty : ActBelow = ∅
  · -- No active stages below `α`: `y = indicator I` lies in `G α ∩ PowBelow α ⊆ D.X`.
    classical
    let y : Cantor := fun ξ ↦ decide (ξ ∈ I)
    have hyG : y ∈ D.G α := by
      simp only [G, mem_iInter]
      intro β hβα
      have hnot : ¬ D.Active β := fun hact ↦ by
        have : β ∈ ActBelow := ⟨hβα, hact⟩
        rw [hActEmpty] at this
        exact this
      rw [D.O_eq β, ite_eq_right_iff.mpr fun h ↦ absurd h hnot]
      exact mem_univ _
    have hyP : y ∈ PowBelow α := fun ξ hξ ↦ by
      simp only [y, decide_eq_false_iff_not]
      exact fun hξI ↦ (hIbelow ξ hξI).not_ge hξ
    refine ⟨y, ?_, fun ξ hξ ↦ by simp [y, hξ]⟩
    change y ∈ D.X
    rw [D.X_eq_iUnion]
    exact mem_iUnion.mpr ⟨α, hyG, hyP⟩
  · -- Nonempty countable set of active stages below `α`: apply Selection Lemma 2.2!
    have hAct_ne : ActBelow.Nonempty := ne_empty_iff_nonempty.mp hActEmpty
    have hAct_cnt : ActBelow.Countable := (OmegaOne.countable_Iio α).mono fun _ h ↦ h.1
    have : Countable ActBelow := hAct_cnt.to_subtype
    have : Nonempty ActBelow := hAct_ne.to_subtype
    obtain ⟨enum, henum⟩ := exists_surjective_nat ActBelow
    obtain ⟨y, hyP, hyI, hyHit⟩ := exists_selection α I hIbelow
      (fun n ↦ D.m (enum n).val)
      (fun n ↦ D.F (enum n).val)
      (fun n ↦ (enum n).property.2.1)
      (fun n s hs ↦ ((enum n).property.2.2.1 s hs).injective)
      (fun n s hs i ↦ lt_trans (D.hF_below (enum n).val s hs i) (enum n).property.1)
      (fun n ↦ (enum n).property.2.2.2.1)
      (fun n ↦ hact_inf (enum n).val (enum n).property.2)
    have hyG : y ∈ D.G α := by
      simp only [G, mem_iInter]
      intro β hβα
      rw [D.O_eq β]
      split_ifs with hact
      · obtain ⟨n, hn⟩ := henum ⟨β, hβα, hact⟩
        have hβeq : (enum n).val = β := congrArg Subtype.val hn
        simp only [mem_iInter]
        intro b
        obtain ⟨u, huF, hyu⟩ := (hyHit n (hβeq.symm ▸ b)).nonempty
        cases hβeq
        exact mem_biUnion huF hyu
      · exact mem_univ _
    refine ⟨y, ?_, hyI⟩
    change y ∈ D.X
    rw [D.X_eq_iUnion]
    exact mem_iUnion.mpr ⟨α, hyG, hyP⟩

end ConstructionData

/-- **Tsaban's Main Theorem (Theorem 1.1 of arXiv:2609.08039)**: assuming CH, there exists a
subspace `X ⊆ Cantor` (hence regular, `T₁`, `T₂`, `T₃.₅`) that is hereditarily Lindelöf and not
a D-space. -/
theorem exists_hereditarilyLindelof_not_vanDouwenDSpace_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ X : Set Cantor, HereditarilyLindelofSpace X ∧ ¬ VanDouwenDSpace X := by
  obtain ⟨D⟩ := exists_constructionData_of_ch hCH
  exact ⟨D.X, D.hereditarilyLindelof_X, D.not_vanDouwenDSpace_X⟩

end TopologyByExample.Tsaban

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.TsabanDSpace
section _Consolidated_003

/-!
# Tsaban's space: a hereditarily Lindelöf non-D-space under CH

Under the Continuum Hypothesis, `TopologyByExample.TsabanSpace` is the subspace of the Cantor
cube `2^{ω₁}` built by the transfinite construction of `TopologyByExample.Tsaban.ConstructionData`
(Boaz Tsaban, *A consistent solution of the D-space Problem*, arXiv:2609.08039, 2026), for a
fixed choice of the construction data. It is zero-dimensional and Hausdorff (as is every subspace
of the Cantor cube), hereditarily Lindelöf, and not a D-space in van Douwen's sense. When CH fails
the definition defaults to the empty subspace.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it. It was factored out of a solution file by
Claude (Anthropic's AI model) under the same direction.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample

open Tsaban

open Classical in
/-- Tsaban's subset of the Cantor cube `2^{ω₁}`: under CH, the range `X` of the transfinite
construction for a chosen `Tsaban.ConstructionData`; the empty set when CH fails. -/
def tsabanSet : Set Tsaban.Cantor :=
  if h : Cardinal.continuum.{0} = ℵ₁ then (exists_constructionData_of_ch h).some.X else ∅

/-- Tsaban's space, the subspace `tsabanSet` of the Cantor cube `2^{ω₁}`. -/
abbrev TsabanSpace : Type := tsabanSet

namespace TsabanSpace

/-- Under CH, `tsabanSet` is the range of the construction for the chosen data. -/
theorem tsabanSet_eq_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    tsabanSet = (exists_constructionData_of_ch hCH).some.X := by
  rw [tsabanSet, dite_eq_left hCH]

/-- Tsaban's space is zero-dimensional, being a subspace of the Cantor cube. -/
instance zeroDimensionalSpace : ZeroDimensionalSpace TsabanSpace :=
  haveI : ZeroDimensionalSpace Tsaban.Cantor :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

/-- Under CH, Tsaban's space is nonempty. -/
theorem nonempty (hCH : Cardinal.continuum.{0} = ℵ₁) : Nonempty TsabanSpace := by
  change Nonempty (tsabanSet : Set Tsaban.Cantor)
  rw [tsabanSet_eq_of_ch hCH]
  exact ⟨⟨_, mem_range_self (⊥ : Ω)⟩⟩

/-- Under CH, Tsaban's space is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace (hCH : Cardinal.continuum.{0} = ℵ₁) :
    HereditarilyLindelofSpace TsabanSpace := by
  change HereditarilyLindelofSpace (tsabanSet : Set Tsaban.Cantor)
  rw [tsabanSet_eq_of_ch hCH]
  exact ConstructionData.hereditarilyLindelof_X _

/-- Under CH, Tsaban's space is not a D-space in van Douwen's sense. -/
theorem not_vanDouwenDSpace (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ VanDouwenDSpace TsabanSpace := by
  change ¬ VanDouwenDSpace (tsabanSet : Set Tsaban.Cantor)
  rw [tsabanSet_eq_of_ch hCH]
  exact ConstructionData.not_vanDouwenDSpace_X _

example : T2Space TsabanSpace := inferInstance
example : RegularSpace TsabanSpace := inferInstance

end TsabanSpace

end TopologyByExample

end
end _Consolidated_003
