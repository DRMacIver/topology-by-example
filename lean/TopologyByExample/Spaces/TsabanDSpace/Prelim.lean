/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Sort
public import Mathlib.Topology.Compactness.Lindelof
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
public import TopologyByExample.Theorems.Morita.LemmaG
public import TopologyByExample.Theorems.GeneralTopologyDefinitions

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
    ext x; simp [cyl]
  rw [h]
  exact isOpen_iInter_of_finite fun i ↦ (isOpen_discrete _).preimage (continuous_apply (s i))

theorem isOpen_cylUnion {m : ℕ} (b : Fin m → Bool) (F : Set (Fin m → Ω)) :
    IsOpen (cylUnion b F) :=
  isOpen_biUnion fun s _ ↦ isOpen_cyl b s

theorem trunc_mem_powBelow (γ : Ω) (x : Cantor) : trunc γ x ∈ PowBelow γ := by
  intro i hi
  simp [trunc, not_lt.mpr hi]

theorem trunc_eq_of_mem_powBelow {γ : Ω} {x : Cantor} (hx : x ∈ PowBelow γ) :
    trunc γ x = x := by
  ext i
  by_cases hi : i < γ
  · simp [trunc, hi]
  · simp [trunc, hi, hx i (le_of_not_gt hi)]

theorem mem_cyl_trunc_iff {m : ℕ} {b : Fin m → Bool} {s : Fin m → Ω} {γ : Ω}
    (hs : TupleBelow γ s) {x : Cantor} :
    trunc γ x ∈ cyl b s ↔ x ∈ cyl b s := by
  simp only [cyl, mem_ofPred_eq, trunc]
  exact forall_congr' fun i ↦ by simp [hs i]

/-- `PowBelow α` is homeomorphic to `Iio α → Bool`, hence second-countable. -/
instance instSecondCountablePowBelow (α : Ω) : SecondCountableTopology (PowBelow α) := by
  let e : PowBelow α ≃ₜ (Iio α → Bool) :=
    { toFun := fun x i ↦ x.val i.val
      invFun := fun f ↦ ⟨fun i ↦ if h : i < α then f ⟨i, h⟩ else false,
        fun i hi ↦ dite_eq_right_iff.mpr fun h ↦ absurd h (not_lt.mpr hi)⟩
      left_inv := fun ⟨x, hx⟩ ↦ by
        ext i
        by_cases h : i < α
        · simp [h]
        · simp [h, hx i (le_of_not_gt h)]
      right_inv := fun f ↦ by
        ext ⟨i, hi⟩
        have hlt : i < α := hi
        simp [hlt]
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
      ext x; simp [basicCyl]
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
      simpa [label] using congrArg (fun p ↦ p.2.1) hα.2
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
    simp [seq, ha]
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
    simp [x, hξ]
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
    · have h : N p = (fun q : range x ↦ q.val (idx p)) ⁻¹' {false} := by ext q; simp [N]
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

