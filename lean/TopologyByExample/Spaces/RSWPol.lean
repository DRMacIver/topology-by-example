/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCompactDim
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.PolishSpacesOperators
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# The Rubin–Schori–Walsh–Pol space and Pol's compactum

This file constructs two landmark infinite-dimensional Polish spaces and establishes their complete
thirty-one-property profiles for the Polish spaces study:

1. `TopologyByExample.RSWSpace`: a Rubin–Schori–Walsh–Pol space, constructed as a `G_δ` subset of
   `(ℕ → unitInterval) × ((ℕ × ℕ × Bool) → Bool) × ConvSeq` by selecting the lexicographically
   minimal point of every essential separator fiber over the Cantor cube together with a countable
   dense set of isolated seed points. It is a Polish space that is totally separated (hence
   totally disconnected and punctiform) yet strongly infinite-dimensional
   (`¬WeaklyInfiniteDimensionalSpace`).
2. `TopologyByExample.PolCompactum`: Roman Pol's 1981 compactum, constructed via Lelek's
   compactification of `RSWSpace` inside the product of two Hilbert cubes. It is a compact
   metrizable (Polish) space that is Alexandroff weakly infinite-dimensional
   (`WeaklyInfiniteDimensionalSpace`) yet not countable-dimensional
   (`¬CountableDimensionalSpace`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample

/-! ### Private auxiliary constructions -/

namespace RSWPol

section Aux

/-- The Hilbert cube `ℕ → unitInterval`. -/
abbrev HC := ℕ → unitInterval

/-- The Cantor cube `(ℕ × ℕ × Bool) → Bool` indexing pairs of open sets in the ambient space. -/
abbrev CantorCode := (ℕ × ℕ × Bool) → Bool

/-- The `j`-th isolated point `1 / (j + 1)` in `[0, 1]`. -/
private def sIsoVal (j : ℕ) : unitInterval :=
  ⟨1 / (j + 1 : ℝ),
    ⟨by positivity, div_le_one_of_le₀ (by linarith : (1 : ℝ) ≤ (j : ℝ) + 1) (by positivity)⟩⟩

/-- `sIsoVal j` converges to `0` in `unitInterval`. -/
private lemma tendsto_sIsoVal : Tendsto sIsoVal atTop (𝓝 (0 : unitInterval)) := by
  rw [tendsto_subtype_rng]
  simpa only [sIsoVal, one_div, Icc.coe_zero] using tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)

/-- The convergent sequence `{0} ∪ {1 / (j + 1) | j ∈ ℕ}` inside `[0, 1]`. -/
def convSeqSet : Set unitInterval := insert 0 (range sIsoVal)

/-- `convSeqSet` is closed in `unitInterval`. -/
private lemma isClosed_convSeqSet : IsClosed convSeqSet :=
  tendsto_sIsoVal.isCompact_insert_range.isClosed

/-- The compact convergent sequence space `{0} ∪ {1 / (j + 1) | j ∈ ℕ}`. -/
abbrev ConvSeq := convSeqSet

private instance : CompactSpace ConvSeq :=
  isCompact_iff_compactSpace.1 isClosed_convSeqSet.isCompact

/-- The limit point `0` of `ConvSeq`. -/
private def s₀ : ConvSeq := ⟨0, mem_insert 0 _⟩

/-- The `j`-th isolated point `1 / (j + 1)` of `ConvSeq`. -/
private def sIso (j : ℕ) : ConvSeq := ⟨sIsoVal j, mem_insert_of_mem 0 ⟨j, rfl⟩⟩

private lemma sIso_ne_s₀ (j : ℕ) : sIso j ≠ s₀ := by
  intro h
  have hval : (1 : ℝ) / (j + 1 : ℝ) = 0 := congrArg (fun x : ConvSeq ↦ (x.val : ℝ)) h
  have hpos : (0 : ℝ) < 1 / (j + 1 : ℝ) := by positivity
  linarith

private lemma sIso_injective : Injective sIso := by
  intro j₁ j₂ h
  have hval : (1 : ℝ) / (j₁ + 1 : ℝ) = 1 / (j₂ + 1 : ℝ) :=
    congrArg (fun x : ConvSeq ↦ (x.val : ℝ)) h
  have h1 : (j₁ + 1 : ℝ) = (j₂ + 1 : ℝ) := inv_injective (by simpa [one_div] using hval)
  exact_mod_cast (by linarith : (j₁ : ℝ) = (j₂ : ℝ))

private lemma tendsto_sIso : Tendsto sIso atTop (𝓝 s₀) :=
  tendsto_subtype_rng.2 tendsto_sIsoVal

private lemma convSeq_eq_s₀_or_sIso (s : ConvSeq) : s = s₀ ∨ ∃ j : ℕ, s = sIso j := by
  rcases s.property with h0 | ⟨j, hj⟩
  · exact Or.inl (Subtype.ext h0)
  · exact Or.inr ⟨j, Subtype.ext hj.symm⟩

private lemma isOpen_singleton_sIso (j : ℕ) : IsOpen ({sIso j} : Set ConvSeq) := by
  let a : ℝ := 1 / (j + 2 : ℝ)
  let b : ℝ := if j = 0 then 2 else 1 / (j : ℝ)
  have hcont : Continuous (fun s : ConvSeq ↦ (s.val : ℝ)) :=
    continuous_subtypeVal.comp continuous_subtypeVal
  have heq : ({sIso j} : Set ConvSeq) = (fun s : ConvSeq ↦ (s.val : ℝ)) ⁻¹' Ioo a b := by
    ext s
    simp only [mem_singleton_iff, mem_preimage, mem_Ioo]
    constructor
    · rintro rfl
      change a < 1 / (j + 1 : ℝ) ∧ 1 / (j + 1 : ℝ) < b
      refine ⟨?_, ?_⟩
      · dsimp only [a]
        exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
      · rcases eq_or_ne j 0 with rfl | hj
        · simp only [CharP.cast_eq_zero, zero_add, ne_eq, one_ne_zero, not_false_eq_true, div_self,
            ↓reduceIte, Nat.one_lt_ofNat, b]
        · have hjpos : (0 : ℝ) < (j : ℝ) := Nat.cast_pos.2 (Nat.pos_of_ne_zero hj)
          simp only [b, hj, ↓reduceIte]
          exact one_div_lt_one_div_of_lt hjpos (by linarith)
    · rintro ⟨ha, hb⟩
      rcases convSeq_eq_s₀_or_sIso s with rfl | ⟨k, rfl⟩
      · change a < (0 : ℝ) at ha
        have hapos : (0 : ℝ) < a := by dsimp only [a]; positivity
        linarith
      · change a < 1 / (k + 1 : ℝ) at ha
        change 1 / (k + 1 : ℝ) < b at hb
        have hklt : k < j + 1 := by
          by_contra hge
          push Not at hge
          have hle : (j + 2 : ℝ) ≤ (k + 1 : ℝ) := by exact_mod_cast Nat.succ_le_succ hge
          have hdiv : 1 / (k + 1 : ℝ) ≤ a := one_div_le_one_div_of_le (by positivity) hle
          linarith
        have hjlt : j ≤ k := by
          rcases eq_or_ne j 0 with rfl | hj
          · exact Nat.zero_le k
          · simp only [b, hj, ↓reduceIte] at hb
            by_contra hlt
            push Not at hlt
            have hle : (k + 1 : ℝ) ≤ (j : ℝ) := by exact_mod_cast Nat.succ_le_of_lt hlt
            have hdiv : 1 / (j : ℝ) ≤ 1 / (k + 1 : ℝ) :=
              one_div_le_one_div_of_le (by positivity) hle
            linarith
        have hkj : k = j := by omega
        rw [hkj]
  rw [heq]
  exact isOpen_Ioo.preimage hcont

private lemma totallySeparatedSpace_convSeq : TotallySeparatedSpace ConvSeq := by
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  rcases convSeq_eq_s₀_or_sIso x with rfl | ⟨j, rfl⟩
  · rcases convSeq_eq_s₀_or_sIso y with rfl | ⟨j, rfl⟩
    · exact (hxy rfl).elim
    · refine ⟨({sIso j} : Set ConvSeq)ᶜ, {sIso j}, isClosed_singleton.isOpen_compl,
        isOpen_singleton_sIso j, fun h ↦ hxy h, rfl,
        by simp, disjoint_compl_left⟩
  · refine ⟨{sIso j}, ({sIso j} : Set ConvSeq)ᶜ, isOpen_singleton_sIso j,
      isClosed_singleton.isOpen_compl, rfl, fun h ↦ hxy h.symm,
      by simp, disjoint_compl_right⟩

/-- The compact metrizable ambient space `Q × C × S`. -/
abbrev AmbY := HC × CantorCode × ConvSeq

private lemma exists_nat_basis_ambY :
    ∃ W : ℕ → Set AmbY, (∀ k, IsOpen (W k)) ∧
      ∀ U : Set AmbY, IsOpen U → ∀ y ∈ U, ∃ k, y ∈ W k ∧ W k ⊆ U := by
  obtain ⟨B, hBc, -, hBbas⟩ := TopologicalSpace.exists_countable_basis AmbY
  have _ : Countable B := hBc.to_subtype
  have hBne : B.Nonempty := by
    obtain ⟨V, hVB, _, _⟩ :=
      hBbas.exists_subset_of_mem_open (mem_univ ((fun _ ↦ 0 : HC), (fun _ ↦ false), s₀))
        isOpen_univ
    exact ⟨V, hVB⟩
  have _ : Nonempty B := hBne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat B
  refine ⟨fun k ↦ (e k).val, fun k ↦ hBbas.isOpen (e k).property, fun U hUo y hy ↦ ?_⟩
  obtain ⟨V, hVB, hyV, hVU⟩ := hBbas.exists_subset_of_mem_open hy hUo
  obtain ⟨k, hk⟩ := he ⟨V, hVB⟩
  exact ⟨k, by simpa [hk] using hyV, by simpa [hk] using hVU⟩

/-- Fixed countable open basis of `AmbY`. -/
private def basisW : ℕ → Set AmbY := exists_nat_basis_ambY.choose

private lemma isOpen_basisW (k : ℕ) : IsOpen (basisW k) :=
  exists_nat_basis_ambY.choose_spec.1 k

private lemma exists_basisW_subset {U : Set AmbY} (hUo : IsOpen U) {y : AmbY} (hy : y ∈ U) :
    ∃ k, y ∈ basisW k ∧ basisW k ⊆ U :=
  exists_nat_basis_ambY.choose_spec.2 U hUo y hy

/-! ### Slices, good Cantor codes, and essential separator fibers -/

private def sliceU (c : CantorCode) (n : ℕ) : Set HC :=
  {x | ∃ k, c (n, k, false) = true ∧ (x, c, s₀) ∈ basisW k}

private def sliceV (c : CantorCode) (n : ℕ) : Set HC :=
  {x | ∃ k, c (n, k, true) = true ∧ (x, c, s₀) ∈ basisW k}

private def sliceL (c : CantorCode) (n : ℕ) : Set HC :=
  (sliceU c n ∪ sliceV c n)ᶜ

private def faceA (n : ℕ) : Set HC := {x | x n = 0}

private def faceB (n : ℕ) : Set HC := {x | x n = 1}

private def CGood : Set CantorCode :=
  {c | ∀ n, Disjoint (sliceU c n) (sliceV c n) ∧
            Disjoint (sliceU c n) (faceB n) ∧
            Disjoint (sliceV c n) (faceA n)}

private lemma isOpen_sliceU (c : CantorCode) (n : ℕ) : IsOpen (sliceU c n) := by
  have heq : sliceU c n =
      ⋃ (k : ℕ) (_ : c (n, k, false) = true), (fun x : HC ↦ (x, c, s₀)) ⁻¹' basisW k := by
    ext x; simp only [sliceU, mem_ofPred_eq, mem_iUnion, mem_preimage, exists_prop]
  rw [heq]
  exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
    (isOpen_basisW k).preimage (continuous_id.prodMk (continuous_const.prodMk continuous_const))

private lemma isOpen_sliceV (c : CantorCode) (n : ℕ) : IsOpen (sliceV c n) := by
  have heq : sliceV c n =
      ⋃ (k : ℕ) (_ : c (n, k, true) = true), (fun x : HC ↦ (x, c, s₀)) ⁻¹' basisW k := by
    ext x; simp only [sliceV, mem_ofPred_eq, mem_iUnion, mem_preimage, exists_prop]
  rw [heq]
  exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
    (isOpen_basisW k).preimage (continuous_id.prodMk (continuous_const.prodMk continuous_const))

private lemma isClosed_sliceL (c : CantorCode) (n : ℕ) : IsClosed (sliceL c n) :=
  ((isOpen_sliceU c n).union (isOpen_sliceV c n)).isClosed_compl

private lemma isClosed_CGood : IsClosed CGood := by
  rw [← isOpen_compl_iff]
  have heq : CGoodᶜ =
      (⋃ n : ℕ, ⋃ k : ℕ, ⋃ j : ℕ, ⋃ x : HC,
        {c : CantorCode | c (n, k, false) = true} ∩
        {c : CantorCode | c (n, j, true) = true} ∩
        {c : CantorCode | (x, c, s₀) ∈ basisW k ∩ basisW j}) ∪
      (⋃ n : ℕ, ⋃ k : ℕ, ⋃ x : HC, ⋃ (_ : x ∈ faceB n),
        {c : CantorCode | c (n, k, false) = true} ∩
        {c : CantorCode | (x, c, s₀) ∈ basisW k}) ∪
      (⋃ n : ℕ, ⋃ k : ℕ, ⋃ x : HC, ⋃ (_ : x ∈ faceA n),
        {c : CantorCode | c (n, k, true) = true} ∩
        {c : CantorCode | (x, c, s₀) ∈ basisW k}) := by
    ext c
    simp only [CGood, mem_compl_iff, mem_ofPred_eq, not_forall, not_and_or,
      Set.not_disjoint_iff, mem_union, mem_iUnion, mem_inter_iff, sliceU, sliceV]
    constructor
    · rintro ⟨n, (⟨x, ⟨k, hk1, hk2⟩, ⟨j, hj1, hj2⟩⟩ | ⟨x, ⟨k, hk1, hk2⟩, hxB⟩ |
        ⟨x, ⟨k, hk1, hk2⟩, hxA⟩)⟩
      · exact Or.inl (Or.inl ⟨n, k, j, x, ⟨hk1, hj1⟩, hk2, hj2⟩)
      · exact Or.inl (Or.inr ⟨n, k, x, hxB, hk1, hk2⟩)
      · exact Or.inr ⟨n, k, x, hxA, hk1, hk2⟩
    · rintro ((⟨n, k, j, x, ⟨hk1, hj1⟩, hk2, hj2⟩ | ⟨n, k, x, hxB, hk1, hk2⟩) |
        ⟨n, k, x, hxA, hk1, hk2⟩)
      · exact ⟨n, Or.inl ⟨x, ⟨k, hk1, hk2⟩, ⟨j, hj1, hj2⟩⟩⟩
      · exact ⟨n, Or.inr (Or.inl ⟨x, ⟨k, hk1, hk2⟩, hxB⟩)⟩
      · exact ⟨n, Or.inr (Or.inr ⟨x, ⟨k, hk1, hk2⟩, hxA⟩)⟩
  rw [heq]
  have hbit : ∀ a : ℕ × ℕ × Bool, IsOpen {c : CantorCode | c a = true} := fun a ↦ by
    have hpre : {c : CantorCode | c a = true} = (fun c : CantorCode ↦ c a) ⁻¹' {true} := by
      ext c; simp only [mem_ofPred_eq, mem_preimage, mem_singleton_iff]
    rw [hpre]
    exact (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply a)
  have hpt : ∀ (x : HC) {U : Set AmbY}, IsOpen U → IsOpen {c : CantorCode | (x, c, s₀) ∈ U} :=
    fun x U hUo ↦ by
      have hpre : {c : CantorCode | (x, c, s₀) ∈ U} =
          (fun c : CantorCode ↦ (x, c, s₀)) ⁻¹' U := rfl
      rw [hpre]
      exact hUo.preimage (continuous_const.prodMk (continuous_id.prodMk continuous_const))
  refine ((isOpen_iUnion fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun j ↦
      isOpen_iUnion fun x ↦ ((hbit _).inter (hbit _)).inter
        (hpt x ((isOpen_basisW k).inter (isOpen_basisW j)))).union
    (isOpen_iUnion fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦
      (hbit _).inter (hpt x (isOpen_basisW k)))).union
    (isOpen_iUnion fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦
      (hbit _).inter (hpt x (isOpen_basisW k)))

/-- The closed subset of `HC × CantorCode` of all `(x, c)` with `c ∈ CGood` and
`x ∈ ⋂ n, sliceL c n`. -/
private def XSet : Set (HC × CantorCode) :=
  {p | p.2 ∈ CGood ∧ ∀ n, p.1 ∈ sliceL p.2 n}

private lemma isClosed_XSet : IsClosed XSet := by
  have heq : XSet = (Prod.snd ⁻¹' CGood) ∩
      ⋂ n : ℕ, ({p : HC × CantorCode | p.1 ∈ sliceU p.2 n} ∪
                {p : HC × CantorCode | p.1 ∈ sliceV p.2 n})ᶜ := by
    ext p
    simp only [XSet, sliceL, compl_sup, mem_inter_iff, mem_compl_iff, mem_ofPred_eq, mem_preimage,
        mem_iInter]
  rw [heq]
  have hbit : ∀ a : ℕ × ℕ × Bool, IsOpen {p : HC × CantorCode | p.2 a = true} := fun a ↦ by
    have hpre : {p : HC × CantorCode | p.2 a = true} =
        (fun p : HC × CantorCode ↦ p.2 a) ⁻¹' {true} := by
      ext p; simp only [mem_ofPred_eq, mem_preimage, mem_singleton_iff]
    rw [hpre]
    exact (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply a).comp continuous_snd)
  have hbasis : ∀ k : ℕ, IsOpen {p : HC × CantorCode | (p.1, p.2, s₀) ∈ basisW k} := fun k ↦
    (isOpen_basisW k).preimage
      (continuous_fst.prodMk (continuous_snd.prodMk continuous_const))
  refine (isClosed_CGood.preimage continuous_snd).inter (isClosed_iInter fun n ↦ ?_)
  refine (IsOpen.union ?_ ?_).isClosed_compl
  · have hU : {p : HC × CantorCode | p.1 ∈ sliceU p.2 n} =
        ⋃ k : ℕ, ({p : HC × CantorCode | p.2 (n, k, false) = true} ∩
          {p : HC × CantorCode | (p.1, p.2, s₀) ∈ basisW k}) := by
      ext p; simp only [sliceU, mem_ofPred_eq, mem_iUnion, mem_inter_iff]
    rw [hU]
    exact isOpen_iUnion fun k ↦ (hbit (n, k, false)).inter (hbasis k)
  · have hV : {p : HC × CantorCode | p.1 ∈ sliceV p.2 n} =
        ⋃ k : ℕ, ({p : HC × CantorCode | p.2 (n, k, true) = true} ∩
          {p : HC × CantorCode | (p.1, p.2, s₀) ∈ basisW k}) := by
      ext p; simp only [sliceV, mem_ofPred_eq, mem_iUnion, mem_inter_iff]
    rw [hV]
    exact isOpen_iUnion fun k ↦ (hbit (n, k, true)).inter (hbasis k)

/-- Finite-dimensional Poincaré–Miranda / Brouwer intersection lemma for disjoint open sets
avoiding opposite faces of `[0, 1]^N`. -/
private lemma fin_cube_avoid_opposite_faces (N : ℕ)
    (U V : Fin N → Set (Fin N → unitInterval))
    (hUo : ∀ i, IsOpen (U i)) (hVo : ∀ i, IsOpen (V i))
    (hUV : ∀ i, Disjoint (U i) (V i))
    (hUB : ∀ i, Disjoint (U i) {x | x i = 1})
    (hVA : ∀ i, Disjoint (V i) {x | x i = 0}) :
    ∃ x : Fin N → unitInterval, ∀ i : Fin N, x ∉ U i ∧ x ∉ V i := by
  let g : Fin N → (Fin N → unitInterval) → ℝ :=
    fun i x ↦ Metric.infDist x (U i)ᶜ - Metric.infDist x (V i)ᶜ
  have hg_cont : ∀ i, Continuous (g i) := fun i ↦
    (Metric.continuous_infDist_pt (U i)ᶜ).sub (Metric.continuous_infDist_pt (V i)ᶜ)
  let f : (Fin N → unitInterval) → (Fin N → unitInterval) :=
    fun x i ↦ Set.projIcc (0 : ℝ) 1 zero_le_one ((x i : ℝ) + g i x)
  have hf_cont : Continuous f :=
    continuous_pi fun i ↦ continuous_projIcc.comp
      ((continuous_subtypeVal.comp (continuous_apply i)).add (hg_cont i))
  obtain ⟨x, hx⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval N).out f hf_cont
  refine ⟨x, fun i ↦ ⟨?_, ?_⟩⟩
  · intro hxU
    have hUc_ne : (U i)ᶜ.Nonempty := ⟨fun _ ↦ 1, Set.disjoint_right.1 (hUB i) rfl⟩
    have hxVc : x ∈ (V i)ᶜ := Set.disjoint_left.1 (hUV i) hxU
    have hdV : Metric.infDist x (V i)ᶜ = 0 := Metric.infDist_zero_of_mem hxVc
    have hdU : 0 < Metric.infDist x (U i)ᶜ :=
      ((hUo i).isClosed_compl.notMem_iff_infDist_pos hUc_ne).1 (by simpa using hxU)
    have hg_pos : 0 < g i x := by simp only [g, hdV, sub_zero]; exact hdU
    have hx_lt1 : (x i : ℝ) < 1 :=
      lt_of_le_of_ne (x i).property.2 fun heq ↦
        Set.disjoint_left.1 (hUB i) hxU (Subtype.ext heq)
    have hfx : (f x i : ℝ) = (x i : ℝ) :=
      congrArg (fun z : Fin N → unitInterval ↦ (z i : ℝ)) hx
    have hgt : (x i : ℝ) < (f x i : ℝ) := by
      simp only [f, Set.coe_projIcc]
      exact lt_max_of_lt_right (lt_min hx_lt1 (by linarith))
    linarith
  · intro hxV
    have hVc_ne : (V i)ᶜ.Nonempty := ⟨fun _ ↦ 0, Set.disjoint_right.1 (hVA i) rfl⟩
    have hxUc : x ∈ (U i)ᶜ := Set.disjoint_right.1 (hUV i) hxV
    have hdU : Metric.infDist x (U i)ᶜ = 0 := Metric.infDist_zero_of_mem hxUc
    have hdV : 0 < Metric.infDist x (V i)ᶜ :=
      ((hVo i).isClosed_compl.notMem_iff_infDist_pos hVc_ne).1 (by simpa using hxV)
    have hg_neg : g i x < 0 := by simp only [g, hdU, zero_sub]; linarith
    have hx_pos : (0 : ℝ) < (x i : ℝ) :=
      lt_of_le_of_ne (x i).property.1 fun heq ↦
        Set.disjoint_left.1 (hVA i) hxV (Subtype.ext heq.symm)
    have hfx : (f x i : ℝ) = (x i : ℝ) :=
      congrArg (fun z : Fin N → unitInterval ↦ (z i : ℝ)) hx
    have hlt : (f x i : ℝ) < (x i : ℝ) := by
      simp only [f, Set.coe_projIcc]
      exact max_lt hx_pos (min_lt_of_right_lt (by linarith))
    linarith

private def padCube (N : ℕ) (y : Fin N → unitInterval) : HC :=
  fun k ↦ if h : k < N then y ⟨k, h⟩ else 0

private lemma continuous_padCube (N : ℕ) : Continuous (padCube N) := by
  refine continuous_pi fun k ↦ ?_
  by_cases h : k < N
  · simp only [padCube, h, ↓reduceDIte]; exact continuous_apply (⟨k, h⟩ : Fin N)
  · simp only [padCube, h, ↓reduceDIte]; exact continuous_const

/-- For every `c ∈ CGood`, the fiber `⋂ n, sliceL c n` is nonempty. -/
private lemma nonempty_fiber {c : CantorCode} (hc : c ∈ CGood) :
    (⋂ n, sliceL c n).Nonempty := by
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subfamily_closed (sliceL c) (isClosed_sliceL c)
    (by rw [hempty]; exact disjoint_empty _)
  let N : ℕ := s.sup id + 1
  obtain ⟨y, hy⟩ := fin_cube_avoid_opposite_faces N
    (fun i ↦ padCube N ⁻¹' sliceU c i.val)
    (fun i ↦ padCube N ⁻¹' sliceV c i.val)
    (fun i ↦ (isOpen_sliceU c i.val).preimage (continuous_padCube N))
    (fun i ↦ (isOpen_sliceV c i.val).preimage (continuous_padCube N))
    (fun i ↦ (hc i.val).1.preimage (padCube N))
    (fun i ↦ Set.disjoint_left.2 fun z hzU hz1 ↦
      Set.disjoint_left.1 (hc i.val).2.1 hzU (by simpa [faceB, padCube, i.isLt] using hz1))
    (fun i ↦ Set.disjoint_left.2 fun z hzV hz0 ↦
      Set.disjoint_left.1 (hc i.val).2.2 hzV (by simpa [faceA, padCube, i.isLt] using hz0))
  have hmem : padCube N y ∈ ⋂ n ∈ s, sliceL c n := by
    refine mem_iInter₂.2 fun n hn ↦ ?_
    have hnN : n < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hn)
    rcases hy ⟨n, hnN⟩ with ⟨hU, hV⟩
    exact fun h ↦ h.elim hU hV
  exact Set.disjoint_left.1 hs (mem_univ _) hmem

/-! ### Lexicographic minimum selection and `G_δ` structure -/

/-- `x` is the lexicographically minimal element of `K ⊆ HC`. -/
private def IsLexMin (K : Set HC) (x : HC) : Prop :=
  x ∈ K ∧ ∀ y ∈ K, ∀ n, (∀ i < n, y i = x i) → (x n : ℝ) ≤ (y n : ℝ)

private lemma isLexMin_unique {K : Set HC} {x y : HC} (hx : IsLexMin K x) (hy : IsLexMin K y) :
    x = y := by
  funext n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have h1 : (x n : ℝ) ≤ (y n : ℝ) := hx.2 y hy.1 n fun i hi ↦ (ih i hi).symm
    have h2 : (y n : ℝ) ≤ (x n : ℝ) := hy.2 x hx.1 n fun i hi ↦ ih i hi
    exact Subtype.ext (le_antisymm h1 h2)

/-- Inductive stages minimizing coordinates `0, ..., n - 1` on `K`. -/
private def lexStage (K : Set HC) : ℕ → Set HC
  | 0 => K
  | n + 1 => {x ∈ lexStage K n | ∀ y ∈ lexStage K n, (x n : ℝ) ≤ (y n : ℝ)}

private lemma lexStage_closed_nonempty {K : Set HC} (hKc : IsClosed K) (hKne : K.Nonempty) :
    ∀ n, IsClosed (lexStage K n) ∧ (lexStage K n).Nonempty
  | 0 => ⟨hKc, hKne⟩
  | n + 1 => by
    obtain ⟨hnc, hnne⟩ := lexStage_closed_nonempty hKc hKne n
    have hcont : Continuous (fun x : HC ↦ (x n : ℝ)) :=
      continuous_subtypeVal.comp (continuous_apply n)
    obtain ⟨x₀, hx₀, hmin⟩ := hnc.isCompact.exists_isMinOn hnne hcont.continuousOn
    have heq : lexStage K (n + 1) = lexStage K n ∩ {x : HC | (x n : ℝ) ≤ (x₀ n : ℝ)} := by
      ext x
      simp only [lexStage, mem_ofPred_eq, mem_inter_iff]
      refine ⟨fun ⟨hxn, hle⟩ ↦ ⟨hxn, hle x₀ hx₀⟩,
        fun ⟨hxn, hle⟩ ↦ ⟨hxn, fun y hy ↦ hle.trans (hmin hy)⟩⟩
    exact ⟨heq ▸ hnc.inter (isClosed_le hcont continuous_const),
      ⟨x₀, hx₀, fun y hy ↦ hmin hy⟩⟩

private lemma lexStage_antitone (K : Set HC) : Antitone (lexStage K) :=
  antitone_nat_of_succ_le fun _ _ hx ↦ hx.1

private lemma exists_isLexMin {K : Set HC} (hKc : IsClosed K) (hKne : K.Nonempty) :
    ∃ x : HC, IsLexMin K x := by
  have hne : (⋂ n, lexStage K n).Nonempty :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (lexStage K) (fun n ↦ lexStage_antitone K (Nat.le_succ n))
      (fun n ↦ (lexStage_closed_nonempty hKc hKne n).2)
      (lexStage_closed_nonempty hKc hKne 0).1.isCompact
      (fun n ↦ (lexStage_closed_nonempty hKc hKne n).1)
  obtain ⟨x, hx⟩ := hne
  have hx_stage : ∀ n, x ∈ lexStage K n := fun n ↦ mem_iInter.1 hx n
  have hy_stage : ∀ y ∈ K, ∀ n, (∀ i < n, y i = x i) → y ∈ lexStage K n := by
    intro y hyK n
    induction n with
    | zero => intro _; exact hyK
    | succ n ih =>
      intro hlt
      have hyn : y ∈ lexStage K n := ih fun i hi ↦ hlt i (Nat.lt_succ_of_lt hi)
      have hyn_eq : y n = x n := hlt n (Nat.lt_succ_self n)
      refine ⟨hyn, fun z hz ↦ ?_⟩
      rw [hyn_eq]
      exact (hx_stage (n + 1)).2 z hz
  exact ⟨x, hx_stage 0, fun y hyK n hlt ↦ (hx_stage (n + 1)).2 y (hy_stage y hyK n hlt)⟩

/-- The `s₀`-slice `M₀` of `RSWSpace`: lexicographically minimal fiber points over `CGood`. -/
private def M₀ : Set AmbY :=
  {z | z.2.2 = s₀ ∧ z.2.1 ∈ CGood ∧ IsLexMin (⋂ n, sliceL z.2.1 n) z.1}

private def XYSet : Set AmbY :=
  {z | z.2.2 = s₀ ∧ (z.1, z.2.1) ∈ XSet}

private lemma isClosed_XYSet : IsClosed XYSet := by
  have heq : XYSet = {z : AmbY | z.2.2 = s₀} ∩
      (fun z : AmbY ↦ (z.1, z.2.1)) ⁻¹' XSet := by
    ext z; simp only [XYSet, mem_ofPred_eq, mem_inter_iff, mem_preimage]
  rw [heq]
  exact (isClosed_eq (continuous_snd.comp continuous_snd) continuous_const).inter
    (isClosed_XSet.preimage (continuous_fst.prodMk (continuous_fst.comp continuous_snd)))

private def badLexSet (n m : ℕ) : Set AmbY :=
  {z | z.2.2 = s₀ ∧ ∃ y : HC, (y, z.2.1) ∈ XSet ∧
    (∀ i < n, y i = z.1 i) ∧ (y n : ℝ) + 1 / (m + 1 : ℝ) ≤ (z.1 n : ℝ)}

private lemma isClosed_badLexSet (n m : ℕ) : IsClosed (badLexSet n m) := by
  let B : Set (HC × AmbY) :=
    {p | p.2.2.2 = s₀} ∩
    {p | (p.1, p.2.2.1) ∈ XSet} ∩
    {p | ∀ i : Fin n, p.1 i.val = p.2.1 i.val} ∩
    {p | (p.1 n : ℝ) + 1 / (m + 1 : ℝ) ≤ (p.2.1 n : ℝ)}
  have hBc : IsClosed B := by
    have h1 : IsClosed {p : HC × AmbY | p.2.2.2 = s₀} :=
      isClosed_eq ((continuous_snd.comp continuous_snd).comp continuous_snd) continuous_const
    have h2 : IsClosed {p : HC × AmbY | (p.1, p.2.2.1) ∈ XSet} :=
      isClosed_XSet.preimage
        (continuous_fst.prodMk ((continuous_fst.comp continuous_snd).comp continuous_snd))
    have h3 : IsClosed {p : HC × AmbY | ∀ i : Fin n, p.1 i.val = p.2.1 i.val} := by
      have heq : {p : HC × AmbY | ∀ i : Fin n, p.1 i.val = p.2.1 i.val} =
          ⋂ i : Fin n, {p : HC × AmbY | p.1 i.val = p.2.1 i.val} := by ext p; simp only [
              mem_ofPred_eq, mem_iInter]
      rw [heq]
      exact isClosed_iInter fun i ↦ isClosed_eq
        ((continuous_apply i.val).comp continuous_fst)
        ((continuous_apply i.val).comp (continuous_fst.comp continuous_snd))
    have h4 : IsClosed {p : HC × AmbY | (p.1 n : ℝ) + 1 / (m + 1 : ℝ) ≤ (p.2.1 n : ℝ)} :=
      isClosed_le
        ((continuous_subtypeVal.comp ((continuous_apply n).comp continuous_fst)).add
          continuous_const)
        (continuous_subtypeVal.comp
          ((continuous_apply n).comp (continuous_fst.comp continuous_snd)))
    exact ((h1.inter h2).inter h3).inter h4
  have himg : Prod.snd '' B = badLexSet n m := by
    ext z
    simp only [mem_image, B, badLexSet, mem_inter_iff, mem_ofPred_eq]
    constructor
    · rintro ⟨⟨y, z'⟩, ⟨⟨⟨hs, hX⟩, hlt⟩, hle⟩, rfl⟩
      exact ⟨hs, y, hX, fun i hi ↦ hlt ⟨i, hi⟩, hle⟩
    · rintro ⟨hs, y, hX, hlt, hle⟩
      exact ⟨(y, z), ⟨⟨⟨hs, hX⟩, fun i ↦ hlt i.val i.isLt⟩, hle⟩, rfl⟩
  rw [← himg]
  exact (hBc.isCompact.image continuous_snd).isClosed

private lemma M₀_eq_inter : M₀ = XYSet ∩ ⋂ p : ℕ × ℕ, (badLexSet p.1 p.2)ᶜ := by
  ext ⟨x, c, s⟩
  simp only [M₀, XYSet, XSet, IsLexMin, badLexSet, mem_ofPred_eq, mem_inter_iff, mem_iInter,
    mem_compl_iff, not_and, not_exists, Prod.forall]
  constructor
  · rintro ⟨rfl, hc, hxL, hmin⟩
    refine ⟨⟨rfl, hc, hxL⟩, fun n m _ y hyX hlt hle ↦ ?_⟩
    have hxy : (x n : ℝ) ≤ (y n : ℝ) := hmin y hyX.2 n hlt
    have hpos : (0 : ℝ) < 1 / (m + 1 : ℝ) := by positivity
    linarith
  · rintro ⟨⟨rfl, hc, hxL⟩, hnotbad⟩
    refine ⟨rfl, hc, hxL, fun y hyL n hlt ↦ ?_⟩
    by_contra hgt
    push Not at hgt
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.2 hgt)
    have hle : (y n : ℝ) + 1 / (m + 1 : ℝ) ≤ (x n : ℝ) := by linarith
    exact hnotbad n m rfl y ⟨hc, hyL⟩ hlt hle

/-! ### Countable dense isolated seed `D_iso` -/

private lemma exists_dense_seq_HC_Cantor :
    ∃ d : ℕ → HC × CantorCode, DenseRange d :=
  TopologicalSpace.exists_dense_seq (HC × CantorCode)

/-- Dense sequence in `HC × CantorCode`. -/
private def denseAll : ℕ → HC × CantorCode := exists_dense_seq_HC_Cantor.choose

private lemma denseRange_denseAll : DenseRange denseAll :=
  exists_dense_seq_HC_Cantor.choose_spec

/-- Clamp coordinate `n` of the Hilbert cube factor to `0` (`false`) or `1` (`true`). -/
private def clampCoord (n : ℕ) (b : Bool) (p : HC × CantorCode) : HC × CantorCode :=
  (Function.update p.1 n (if b then 1 else 0), p.2)

private lemma continuous_clampCoord (n : ℕ) (b : Bool) : Continuous (clampCoord n b) := by
  refine Continuous.prodMk ?_ continuous_snd
  refine continuous_pi fun k ↦ ?_
  by_cases h : k = n
  · subst h
    simpa [Function.update] using (continuous_const : Continuous fun _ : HC × CantorCode ↦
      if b then (1 : unitInterval) else 0)
  · simp only [Function.update, h, ↓reduceDIte]
    exact (continuous_apply k).comp continuous_fst

/-- Seed sequence interleaving `denseAll` and all face-clamped copies with infinite repetition. -/
private def seed (j : ℕ) : HC × CantorCode :=
  let a := (Nat.unpair j).1
  let tag := (Nat.unpair a).1
  let k := (Nat.unpair a).2
  if tag = 0 then denseAll k
  else if tag % 2 = 1 then clampCoord ((tag - 1) / 2) false (denseAll k)
  else clampCoord ((tag - 2) / 2) true (denseAll k)

private lemma seed_hits_open {p : HC × CantorCode} {U : Set AmbY} (hUo : IsOpen U)
    (hpU : (p.1, p.2, s₀) ∈ U) :
    ∃ j : ℕ, ((seed j).1, (seed j).2, sIso j) ∈ U := by
  let g : (HC × CantorCode) × ConvSeq → AmbY := fun q ↦ (q.1.1, q.1.2, q.2)
  have hg : Continuous g :=
    (continuous_fst.comp continuous_fst).prodMk
      ((continuous_snd.comp continuous_fst).prodMk continuous_snd)
  obtain ⟨W₁, W₂, hW₁o, hW₂o, hpW₁, hsW₂, hWsub⟩ :=
    isOpen_prod_iff.1 (hUo.preimage hg) p s₀ hpU
  obtain ⟨k, hk⟩ := denseRange_denseAll.exists_mem_open hW₁o ⟨p, hpW₁⟩
  obtain ⟨R, hR⟩ := eventually_atTop.1 (tendsto_sIso.eventually (hW₂o.mem_nhds hsW₂))
  let a := Nat.pair 0 k
  let j := Nat.pair a R
  have hjR : R ≤ j := Nat.right_le_pair a R
  have hseed : seed j = denseAll k := by
    simp only [seed, Nat.unpair_pair, ↓reduceIte, j, a]
  refine ⟨j, ?_⟩
  rw [hseed]
  exact hWsub (Set.mk_mem_prod hk (hR j hjR))

private lemma seed_hits_open_face {n : ℕ} {b : Bool} {p : HC × CantorCode}
    (hp : p.1 n = if b then 1 else 0) {U : Set AmbY} (hUo : IsOpen U)
    (hpU : (p.1, p.2, s₀) ∈ U) :
    ∃ j : ℕ, ((seed j).1, (seed j).2, sIso j) ∈ U ∧ (seed j).1 n = if b then 1 else 0 := by
  let g : (HC × CantorCode) × ConvSeq → AmbY := fun q ↦ (q.1.1, q.1.2, q.2)
  have hg : Continuous g :=
    (continuous_fst.comp continuous_fst).prodMk
      ((continuous_snd.comp continuous_fst).prodMk continuous_snd)
  obtain ⟨W₁, W₂, hW₁o, hW₂o, hpW₁, hsW₂, hWsub⟩ :=
    isOpen_prod_iff.1 (hUo.preimage hg) p s₀ hpU
  have hp_clamp : clampCoord n b p = p := by
    refine Prod.ext (funext fun k ↦ ?_) rfl
    by_cases h : k = n
    · subst h; simp only [clampCoord, update_self, hp]
    · simp only [clampCoord, ne_eq, h, not_false_eq_true, update_of_ne]
  have hpre_o : IsOpen (clampCoord n b ⁻¹' W₁) := hW₁o.preimage (continuous_clampCoord n b)
  obtain ⟨k, hk⟩ := denseRange_denseAll.exists_mem_open hpre_o ⟨p, by simpa [hp_clamp] using hpW₁⟩
  obtain ⟨R, hR⟩ := eventually_atTop.1 (tendsto_sIso.eventually (hW₂o.mem_nhds hsW₂))
  let tag : ℕ := if b then 2 * n + 2 else 2 * n + 1
  let a := Nat.pair tag k
  let j := Nat.pair a R
  have hjR : R ≤ j := Nat.right_le_pair a R
  have hseed : seed j = clampCoord n b (denseAll k) := by
    cases b
    · have hmod : (2 * n + 1) % 2 = 1 := by omega
      simp only [seed, Bool.false_eq_true, ↓reduceIte, Nat.unpair_pair, Nat.add_eq_zero_iff,
          mul_eq_zero, OfNat.ofNat_ne_zero, false_or, one_ne_zero, and_false, hmod,
          add_tsub_cancel_right, ne_eq, not_false_eq_true, mul_div_cancel_left₀, j, a, tag]
    · simp only [seed, ↓reduceIte, Nat.unpair_pair, Nat.add_eq_zero_iff, mul_eq_zero,
        OfNat.ofNat_ne_zero, false_or, and_false, Nat.add_mod_right, Nat.mul_mod_right,
        zero_ne_one, add_tsub_cancel_right, ne_eq, not_false_eq_true, mul_div_cancel_left₀, j, a,
        tag]
  refine ⟨j, ?_, ?_⟩
  · rw [hseed]
    exact hWsub (Set.mk_mem_prod hk (hR j hjR))
  · rw [hseed]
    simp only [clampCoord, update_self]

/-- The countable set of isolated seed points in `AmbY`. -/
private def D_iso : Set AmbY :=
  range fun j : ℕ ↦ ((seed j).1, (seed j).2, sIso j)

/-- The compact closure `K_Y = (Q × C × {s₀}) ∪ D_iso` of `D_iso` in `AmbY`. -/
private def KYSet : Set AmbY :=
  {z : AmbY | z.2.2 = s₀} ∪ D_iso

/-- The underlying set of `RSWSpace` in `AmbY`. -/
def RSWSet : Set AmbY := M₀ ∪ D_iso

private lemma rswSet_subset_kySet : RSWSet ⊆ KYSet := by
  rintro z (hM | hD)
  · exact Or.inl hM.1
  · exact Or.inr hD

private lemma isClosed_KYSet : IsClosed KYSet := by
  rw [← isOpen_compl_iff]
  have heq : KYSetᶜ = ⋃ j : ℕ,
      ((fun z : AmbY ↦ z.2.2) ⁻¹' ({sIso j} : Set ConvSeq)) ∩
      ((fun z : AmbY ↦ (z.1, z.2.1)) ⁻¹' ({seed j} : Set (HC × CantorCode))ᶜ) := by
    ext ⟨x, c, s⟩
    simp only [KYSet, D_iso, mem_compl_iff, mem_union, mem_ofPred_eq, mem_range, mem_iUnion,
      mem_inter_iff, mem_preimage, mem_singleton_iff, not_or, not_exists]
    constructor
    · rintro ⟨hs0, hnotD⟩
      rcases convSeq_eq_s₀_or_sIso s with rfl | ⟨j, rfl⟩
      · exact (hs0 rfl).elim
      · refine ⟨j, rfl, fun heq ↦ hnotD j ?_⟩
        have hx : (seed j).1 = x := congrArg Prod.fst heq.symm
        have hc : (seed j).2 = c := congrArg Prod.snd heq.symm
        exact Prod.ext hx (Prod.ext hc rfl)
    · rintro ⟨j, rfl, hne⟩
      refine ⟨sIso_ne_s₀ j, fun k hk ↦ ?_⟩
      have hkj : k = j := sIso_injective (congrArg (fun z : AmbY ↦ z.2.2) hk)
      subst hkj
      exact hne (Prod.ext (congrArg Prod.fst hk).symm (congrArg (fun z : AmbY ↦ z.2.1) hk).symm)
  rw [heq]
  exact isOpen_iUnion fun j ↦
    ((isOpen_singleton_sIso j).preimage (continuous_snd.comp continuous_snd)).inter
      (isClosed_singleton.isOpen_compl.preimage
        (continuous_fst.prodMk (continuous_fst.comp continuous_snd)))

private lemma isGδ_RSWSet : IsGδ RSWSet := by
  have hEq : RSWSet = KYSet ∩ (XYSet ∪ {z : AmbY | z.2.2 ≠ s₀}) ∩
      ⋂ p : ℕ × ℕ, (badLexSet p.1 p.2)ᶜ := by
    ext z
    simp only [RSWSet, KYSet, M₀_eq_inter, mem_union, mem_inter_iff, mem_ofPred_eq, mem_iInter,
      mem_compl_iff]
    constructor
    · rintro (⟨hXY, hnotbad⟩ | ⟨j, rfl⟩)
      · exact ⟨⟨Or.inl hXY.1, Or.inl hXY⟩, hnotbad⟩
      · exact ⟨⟨Or.inr ⟨j, rfl⟩, Or.inr (sIso_ne_s₀ j)⟩,
          fun p hbad ↦ sIso_ne_s₀ j hbad.1⟩
    · rintro ⟨⟨hzKY, hXY_or⟩, hnotbad⟩
      by_cases hs : z.2.2 = s₀
      · rcases hXY_or with hXY | hne
        · exact Or.inl ⟨hXY, hnotbad⟩
        · exact (hne hs).elim
      · rcases hzKY with hs0 | hD
        · exact (hs hs0).elim
        · exact Or.inr hD
  rw [hEq]
  have h1 : IsGδ KYSet := isClosed_KYSet.isGδ
  have h2 : IsGδ (XYSet ∪ {z : AmbY | z.2.2 ≠ s₀}) := by
    obtain ⟨S, hSo, hSc, hSeq⟩ := isClosed_XYSet.isGδ
    refine ⟨(fun U ↦ U ∪ {z : AmbY | z.2.2 ≠ s₀}) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨U, hUS, rfl⟩
      exact (hSo U hUS).union
        (isClosed_eq (continuous_snd.comp continuous_snd) continuous_const).isOpen_compl
    · ext z
      simp only [mem_sInter, mem_image, forall_exists_index, and_imp, forall_apply_eq_imp_iff₂,
        mem_union, mem_ofPred_eq, hSeq]
      by_cases hs : z.2.2 = s₀ <;> simp [hs]
  have h3 : IsGδ (⋂ p : ℕ × ℕ, (badLexSet p.1 p.2)ᶜ) :=
    IsGδ.iInter_of_isOpen fun p ↦ (isClosed_badLexSet p.1 p.2).isOpen_compl
  exact (h1.inter h2).inter h3

/-- The zero code `c₀ = fun _ ↦ false` belongs to `CGood`. -/
private def zeroCode : CantorCode := fun _ ↦ false

private lemma zeroCode_mem_CGood : zeroCode ∈ CGood := by
  intro n
  have hU : sliceU zeroCode n = ∅ := by ext x; simp only [sliceU, zeroCode, Bool.false_eq_true,
      false_and, exists_const, ofPred_false, mem_empty_iff_false]
  have hV : sliceV zeroCode n = ∅ := by ext x; simp only [sliceV, zeroCode, Bool.false_eq_true,
      false_and, exists_const, ofPred_false, mem_empty_iff_false]
  simp only [hU, hV, disjoint_self, bot_eq_empty, empty_disjoint, and_self]

private lemma zeroPt_mem_M₀ : ((fun _ ↦ 0 : HC), zeroCode, s₀) ∈ M₀ := by
  refine ⟨rfl, zeroCode_mem_CGood, ?_, fun y _ n _ ↦ (y n).property.1⟩
  refine mem_iInter.2 fun n ↦ ?_
  have hU : sliceU zeroCode n = ∅ := by ext x; simp only [sliceU, zeroCode, Bool.false_eq_true,
      false_and, exists_const, ofPred_false, mem_empty_iff_false]
  have hV : sliceV zeroCode n = ∅ := by ext x; simp only [sliceV, zeroCode, Bool.false_eq_true,
      false_and, exists_const, ofPred_false, mem_empty_iff_false]
  simp only [sliceL, hU, hV, Std.le_refl, sup_of_le_left, compl_empty, mem_univ]

/-- Extending disjoint open sets of a subspace to disjoint open sets of a completely normal
space. -/
private lemma extend_disjoint_open {Y : Type*} [TopologicalSpace Y] [CompletelyNormalSpace Y]
    {S : Set Y} {U V : Set S} (hUo : IsOpen U) (hVo : IsOpen V) (hUV : Disjoint U V) :
    ∃ U' V' : Set Y, IsOpen U' ∧ IsOpen V' ∧ Disjoint U' V' ∧
      Subtype.val ⁻¹' U' = U ∧ Subtype.val ⁻¹' V' = V := by
  obtain ⟨U₀, hU₀o, hU₀⟩ := isOpen_induced_iff.1 hUo
  obtain ⟨V₀, hV₀o, hV₀⟩ := isOpen_induced_iff.1 hVo
  have hsep1 : Disjoint (closure (Subtype.val '' U)) (Subtype.val '' V) := by
    refine Set.disjoint_right.2 fun y ⟨v, hvV, hvy⟩ hcl ↦ ?_
    subst hvy
    have hvV₀ : v.val ∈ V₀ := by
      have : v ∈ Subtype.val ⁻¹' V₀ := hV₀.symm ▸ hvV
      exact this
    obtain ⟨w, hwV₀, ⟨u, huU, rfl⟩⟩ := mem_closure_iff.1 hcl V₀ hV₀o hvV₀
    have huV : u ∈ V := hV₀ ▸ hwV₀
    exact Set.disjoint_left.1 hUV huU huV
  have hsep2 : Disjoint (Subtype.val '' U) (closure (Subtype.val '' V)) := by
    refine Set.disjoint_left.2 fun y ⟨u, huU, huy⟩ hcl ↦ ?_
    subst huy
    have huU₀ : u.val ∈ U₀ := by
      have : u ∈ Subtype.val ⁻¹' U₀ := hU₀.symm ▸ huU
      exact this
    obtain ⟨w, hwU₀, ⟨v, hvV, rfl⟩⟩ := mem_closure_iff.1 hcl U₀ hU₀o huU₀
    have hvU : v ∈ U := hU₀ ▸ hwU₀
    exact Set.disjoint_left.1 hUV hvU hvV
  obtain ⟨G, H, hGo, hHo, hUG, hVH, hGH⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal hsep1 hsep2)
  refine ⟨G ∩ U₀, H ∩ V₀, hGo.inter hU₀o, hHo.inter hV₀o,
    hGH.mono inter_subset_left inter_subset_left, ?_, ?_⟩
  · ext u
    simp only [mem_preimage, mem_inter_iff]
    refine ⟨fun h ↦ hU₀ ▸ h.2, fun hu ↦ ⟨hUG ⟨u, hu, rfl⟩, ?_⟩⟩
    have : u ∈ Subtype.val ⁻¹' U₀ := hU₀.symm ▸ hu
    exact this
  · ext v
    simp only [mem_preimage, mem_inter_iff]
    refine ⟨fun h ↦ hV₀ ▸ h.2, fun hv ↦ ⟨hVH ⟨v, hv, rfl⟩, ?_⟩⟩
    have : v ∈ Subtype.val ⁻¹' V₀ := hV₀.symm ▸ hv
    exact this

/-- Swapping two distinct isolated points of a T₁ space yields a nontrivial autohomeomorphism. -/
private lemma not_rigid_of_two_isolated {X : Type*} [TopologicalSpace X] [T1Space X]
    {a b : X} (hab : a ≠ b) (ha : IsOpen ({a} : Set X)) (hb : IsOpen ({b} : Set X)) :
    ¬RigidSpace X := by
  intro hrig
  classical
  have hcont : Continuous (Equiv.swap a b) := by
    rw [continuous_def]
    intro W hWo
    have hpre : Equiv.swap a b ⁻¹' W =
        (W \ {a, b}) ∪ (if b ∈ W then {a} else ∅) ∪ (if a ∈ W then {b} else ∅) := by
      ext z
      by_cases hza : z = a
      · subst hza; simp only [mem_preimage, Equiv.swap_apply_left, mem_union, Set.mem_sdiff,
          mem_insert_iff, mem_singleton_iff, hab, or_false, not_true_eq_false, and_false,
          mem_ite_empty_right, and_true, false_or]
      · by_cases hzb : z = b
        · subst hzb; simp only [mem_preimage, Equiv.swap_apply_right, mem_union, Set.mem_sdiff,
            mem_insert_iff, hab.symm, mem_singleton_iff, or_true, not_true_eq_false, and_false,
            mem_ite_empty_right, or_self, and_true, false_or]
        · simp only [mem_preimage, Equiv.swap_apply_of_ne_of_ne hza hzb, mem_union, Set.mem_sdiff,
            mem_insert_iff, hza, mem_singleton_iff, hzb, or_self, not_false_eq_true, and_true,
            mem_ite_empty_right, and_false, or_false]
    rw [hpre]
    have h1 : IsOpen (W \ {a, b}) := hWo.sdiff (isClosed_singleton.union isClosed_singleton)
    have h2 : IsOpen (if b ∈ W then ({a} : Set X) else ∅) := by
      by_cases hbW : b ∈ W <;> simp [hbW, ha]
    have h3 : IsOpen (if a ∈ W then ({b} : Set X) else ∅) := by
      by_cases haW : a ∈ W <;> simp [haW, hb]
    exact (h1.union h2).union h3
  let sw : X ≃ₜ X :=
    { toEquiv := Equiv.swap a b
      continuous_toFun := hcont
      continuous_invFun := by simpa [Equiv.symm_swap] using hcont }
  have hfix : sw a = a := by rw [RigidSpace.out sw]; rfl
  exact hab (by simpa [sw] using hfix.symm)

/-- A space with a countable dense set of isolated points and at least one non-isolated point is
not countable dense homogeneous. -/
private lemma not_cdh_of_countable_dense_isolated {X : Type*} [TopologicalSpace X]
    {D : Set X} (hDc : D.Countable) (hDd : Dense D)
    (hDiso : ∀ x ∈ D, IsOpen ({x} : Set X))
    {p : X} (hp : ¬IsOpen ({p} : Set X)) :
    ¬CountableDenseHomogeneousSpace X := by
  intro _
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D (insert p D) hDc hDd
    (hDc.insert p) (hDd.mono (subset_insert p D))
  have hp_img : p ∈ h '' D := hh.symm ▸ mem_insert p D
  obtain ⟨q, hqD, hqp⟩ := hp_img
  have hopen : IsOpen ({p} : Set X) := by
    have himg : h '' {q} = {p} := by simp only [image_singleton, hqp]
    rw [← himg]
    exact h.isOpenMap _ (hDiso q hqD)
  exact hp hopen

/-- A T₁ space with a dense set of isolated points and a non-isolated point is not locally
connected. -/
private lemma not_locallyConnected_of_dense_isolated {X : Type*} [TopologicalSpace X] [T1Space X]
    {D : Set X} (hDd : Dense D) (hDiso : ∀ x ∈ D, IsOpen ({x} : Set X))
    {p : X} (hp : ¬IsOpen ({p} : Set X)) :
    ¬LocallyConnectedSpace X := by
  intro _
  have hUo : IsOpen (connectedComponent p) := isOpen_connectedComponent
  have hUc : IsPreconnected (connectedComponent p) := isPreconnected_connectedComponent
  have hpU : p ∈ connectedComponent p := mem_connectedComponent
  obtain ⟨q, hqU, hqD⟩ := hDd.inter_open_nonempty _ hUo ⟨p, hpU⟩
  have hqp : q ≠ p := fun h ↦ hp (h ▸ hDiso q hqD)
  have hne := hUc ({q} : Set X) ({q} : Set X)ᶜ (hDiso q hqD)
    isClosed_singleton.isOpen_compl (by intro x _; by_cases hx : x = q <;> simp [hx])
    ⟨q, hqU, rfl⟩ ⟨p, hpU, hqp.symm⟩
  obtain ⟨z, _, hz1, hz2⟩ := hne
  exact hz2 hz1

/-- Every finite cube `Fin k → unitInterval` is countable-dimensional. -/
private lemma countableDimensional_fin_unitInterval :
    ∀ k : ℕ, CountableDimensionalSpace (Fin k → unitInterval)
  | 0 => PolishSpaces.countableDimensional_of_subsingleton
  | k + 1 => by
    have _ : EmbeddableInRealLine unitInterval := ⟨Subtype.val, Topology.IsEmbedding.subtypeVal⟩
    have _ : CountableDimensionalSpace unitInterval :=
      PolishSpaces.embeddableInRealLine_countableDimensional
    have _ : CountableDimensionalSpace (Fin k → unitInterval) :=
      countableDimensional_fin_unitInterval k
    have _ : CountableDimensionalSpace (unitInterval × (Fin k → unitInterval)) :=
      PolishSpaces.prod_countableDimensional
    let e : (Fin (k + 1) → unitInterval) ≃ₜ (unitInterval × (Fin k → unitInterval)) :=
      { toFun := fun f ↦ (f 0, fun i ↦ f i.succ)
        invFun := fun p ↦ Fin.cases p.1 p.2
        left_inv := fun f ↦ funext fun i ↦ Fin.cases rfl (fun _ ↦ rfl) i
        right_inv := fun ⟨_, _⟩ ↦ rfl
        continuous_toFun :=
          (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply i.succ)
        continuous_invFun := continuous_pi fun i ↦
          Fin.cases continuous_fst (fun j ↦ (continuous_apply j).comp continuous_snd) i }
    exact (Homeomorph.countableDimensionalSpace_iff e).2 inferInstance

end Aux

end RSWPol

open RSWPol

/-! ### Space 1: The Rubin–Schori–Walsh–Pol space (`RSWSpace`) -/

/-- The Rubin–Schori–Walsh–Pol space: a totally separated, strongly infinite-dimensional Polish
space obtained by selecting the lexicographically minimal point from each essential separator
fiber over the Cantor cube together with a countable dense set of isolated points. -/
abbrev RSWSpace : Type := {z : AmbY // z ∈ RSWSet}

/-- `RSWSpace` is completely metrizable (being a `G_δ` subset of the compact metrizable space
`AmbY`). -/
theorem rswSpace_completelyMetrizable : IsCompletelyMetrizableSpace RSWSpace :=
  isGδ_RSWSet.isCompletelyMetrizableSpace

/-- `RSWSpace` is separable. -/
theorem rswSpace_separable : SeparableSpace RSWSpace := inferInstance

/-- The `j`-th isolated point of `RSWSpace`. -/
private def rswIso (j : ℕ) : RSWSpace :=
  ⟨((seed j).1, (seed j).2, sIso j), Or.inr ⟨j, rfl⟩⟩

private lemma isOpen_singleton_rswIso (j : ℕ) : IsOpen ({rswIso j} : Set RSWSpace) := by
  have heq : ({rswIso j} : Set RSWSpace) =
      (fun y : RSWSpace ↦ y.val.2.2) ⁻¹' ({sIso j} : Set ConvSeq) := by
    ext ⟨⟨x, c, s⟩, hmem⟩
    simp only [mem_singleton_iff, mem_preimage]
    constructor
    · intro h
      exact congrArg (fun z : RSWSpace ↦ z.val.2.2) h
    · intro hs
      rcases hmem with hM | ⟨k, hk⟩
      · exact (sIso_ne_s₀ j (hs.symm.trans hM.1)).elim
      · have hkj : k = j := sIso_injective
          ((congrArg (fun z : AmbY ↦ z.2.2) hk).trans hs)
        subst hkj
        exact Subtype.ext hk.symm
  rw [heq]
  exact (isOpen_singleton_sIso j).preimage
    ((continuous_snd.comp continuous_snd).comp continuous_subtypeVal)

private lemma rswIso_injective : Injective rswIso := fun _ _ h ↦
  sIso_injective (congrArg (fun y : RSWSpace ↦ y.val.2.2) h)

/-- The canonical limit point `(0, zeroCode, s₀)` in `RSWSpace`. -/
private def rswZero : RSWSpace := ⟨((fun _ ↦ 0 : HC), zeroCode, s₀), Or.inl zeroPt_mem_M₀⟩

private lemma dense_range_rswIso : Dense (range rswIso) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨y, hyU⟩
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.1 hUo
  have hyW : y.val ∈ W := hyU
  rcases y.property with hM | ⟨j, hj⟩
  · have hys : y.val = (y.val.1, y.val.2.1, s₀) := Prod.ext rfl (Prod.ext rfl hM.1)
    obtain ⟨j, hjW⟩ := seed_hits_open (p := (y.val.1, y.val.2.1)) hWo (hys ▸ hyW)
    exact ⟨rswIso j, hjW, j, rfl⟩
  · exact ⟨rswIso j, by change (rswIso j).val ∈ W; simpa [rswIso, hj] using hyW, j, rfl⟩

private lemma not_isOpen_singleton_rswZero : ¬IsOpen ({rswZero} : Set RSWSpace) := by
  intro hopen
  obtain ⟨y, hy1, j, rfl⟩ := dense_range_rswIso.inter_open_nonempty _ hopen (singleton_nonempty _)
  exact sIso_ne_s₀ j (congrArg (fun z : RSWSpace ↦ z.val.2.2) (mem_singleton_iff.1 hy1))

/-- `RSWSpace` is totally separated (via the continuous injection `(x, c, s) ↦ (c, s)` into the
totally separated space `CantorCode × ConvSeq`). -/
theorem rswSpace_totallySeparated : TotallySeparatedSpace RSWSpace := by
  have _ : TotallySeparatedSpace ConvSeq := totallySeparatedSpace_convSeq
  let π : RSWSpace → CantorCode × ConvSeq := fun y ↦ (y.val.2.1, y.val.2.2)
  have hπ_cont : Continuous π :=
    ((continuous_fst.comp continuous_snd).comp continuous_subtypeVal).prodMk
      ((continuous_snd.comp continuous_snd).comp continuous_subtypeVal)
  have hπ_inj : Injective π := by
    intro y₁ y₂ h
    have hc : y₁.val.2.1 = y₂.val.2.1 := congrArg Prod.fst h
    have hs : y₁.val.2.2 = y₂.val.2.2 := congrArg Prod.snd h
    rcases y₁.property with hM₁ | ⟨j₁, hj₁⟩ <;> rcases y₂.property with hM₂ | ⟨j₂, hj₂⟩
    · have hx : y₁.val.1 = y₂.val.1 := isLexMin_unique hM₁.2.2 (hc ▸ hM₂.2.2)
      exact Subtype.ext (Prod.ext hx (Prod.ext hc hs))
    · have h0 : s₀ = sIso j₂ :=
        hM₁.1.symm.trans (hs.trans (congrArg (fun z : AmbY ↦ z.2.2) hj₂.symm))
      exact (sIso_ne_s₀ j₂ h0.symm).elim
    · have h0 : sIso j₁ = s₀ :=
        (congrArg (fun z : AmbY ↦ z.2.2) hj₁).trans (hs.trans hM₂.1)
      exact (sIso_ne_s₀ j₁ h0).elim
    · have hj : j₁ = j₂ := sIso_injective
        ((congrArg (fun z : AmbY ↦ z.2.2) hj₁).trans
          (hs.trans (congrArg (fun z : AmbY ↦ z.2.2) hj₂.symm)))
      subst hj
      exact Subtype.ext (hj₁.symm.trans hj₂)
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hcov, hdisj⟩ :=
    TotallySeparatedSpace.isTotallySeparated_univ (mem_univ (π x)) (mem_univ (π y))
      (fun h ↦ hxy (hπ_inj h))
  refine ⟨π ⁻¹' U, π ⁻¹' V, hUo.preimage hπ_cont, hVo.preimage hπ_cont, hxU, hyV,
    fun z _ ↦ hcov (mem_univ (π z)), hdisj.preimage π⟩

/-- `RSWSpace` is totally disconnected. -/
theorem rswSpace_totallyDisconnected : TotallyDisconnectedSpace RSWSpace := by
  have _ : TotallySeparatedSpace RSWSpace := rswSpace_totallySeparated
  infer_instance

/-- `RSWSpace` is punctiform. -/
theorem rswSpace_punctiform : PunctiformSpace RSWSpace := by
  have _ : TotallyDisconnectedSpace RSWSpace := rswSpace_totallyDisconnected
  exact PolishSpaces.totallyDisconnected_punctiform

/-- `RSWSpace` is totally path-disconnected. -/
theorem rswSpace_totallyPathDisconnected : TotallyPathDisconnectedSpace RSWSpace := by
  have _ : PunctiformSpace RSWSpace := rswSpace_punctiform
  exact PolishSpaces.punctiform_totallyPathDisconnected

/-- `RSWSpace` has a countable dispersion set. -/
theorem rswSpace_hasCountableDispersionSet : HasCountableDispersionSet RSWSpace := by
  have _ : TotallyDisconnectedSpace RSWSpace := rswSpace_totallyDisconnected
  exact PolishSpaces.totallyDisconnected_hasCountableDispersionSet

/-- `RSWSpace` is strongly infinite-dimensional (not Alexandroff weakly infinite-dimensional). -/
theorem rswSpace_not_weaklyInfiniteDimensional : ¬WeaklyInfiniteDimensionalSpace RSWSpace := by
  classical
  intro _
  let A : ℕ → Set RSWSpace := fun n ↦ {y | y.val.1 n = 0}
  let B : ℕ → Set RSWSpace := fun n ↦ {y | y.val.1 n = 1}
  have hAB : ∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n) := fun n ↦ by
    have hcont : Continuous (fun y : RSWSpace ↦ y.val.1 n) :=
      (continuous_apply n).comp (continuous_fst.comp continuous_subtypeVal)
    refine ⟨isClosed_eq hcont continuous_const, isClosed_eq hcont continuous_const,
      Set.disjoint_left.2 fun y hyA hyB ↦ ?_⟩
    have h01 : (0 : unitInterval) = 1 := hyA.symm.trans hyB
    have := congrArg Subtype.val h01
    norm_num at this
  obtain ⟨L, hLpart, hLempty⟩ := WeaklyInfiniteDimensionalSpace.out A B hAB
  have hext : ∀ n : ℕ, ∃ UV : Set AmbY × Set AmbY,
      IsOpen UV.1 ∧ IsOpen UV.2 ∧ Disjoint UV.1 UV.2 ∧
      (∀ y ∈ A n, y.val ∈ UV.1) ∧ (∀ y ∈ B n, y.val ∈ UV.2) ∧
      Subtype.val ⁻¹' (UV.1 ∪ UV.2) = (L n)ᶜ := fun n ↦ by
    obtain ⟨_, U, V, hUo, hVo, hUV, hAU, hBV, hUVL⟩ := hLpart n
    let _ : MetricSpace AmbY := TopologicalSpace.metrizableSpaceMetric AmbY
    obtain ⟨U', V', hU'o, hV'o, hU'V', hpreU, hpreV⟩ := extend_disjoint_open hUo hVo hUV
    refine ⟨(U', V'), hU'o, hV'o, hU'V',
      fun y hy ↦ by rw [← mem_preimage, hpreU]; exact hAU hy,
      fun y hy ↦ by rw [← mem_preimage, hpreV]; exact hBV hy, ?_⟩
    rw [preimage_union, hpreU, hpreV, hUVL]
  choose UV hUo hVo hUV hAU hBV hUVL using hext
  let Utilde : ℕ → Set AmbY := fun n ↦ (UV n).1
  let Vtilde : ℕ → Set AmbY := fun n ↦ (UV n).2
  let cstar : CantorCode := fun a ↦
    if a.2.2 then decide (basisW a.2.1 ⊆ Vtilde a.1) else decide (basisW a.2.1 ⊆ Utilde a.1)
  have hsliceU : ∀ n x, x ∈ sliceU cstar n ↔ (x, cstar, s₀) ∈ Utilde n := by
    intro n x
    simp only [sliceU, cstar, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_basisW_subset (hUo n) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hsliceV : ∀ n x, x ∈ sliceV cstar n ↔ (x, cstar, s₀) ∈ Vtilde n := by
    intro n x
    simp only [sliceV, cstar, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_basisW_subset (hVo n) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hcstar : cstar ∈ CGood := by
    intro n
    refine ⟨Set.disjoint_left.2 fun x hxU hxV ↦
      Set.disjoint_left.1 (hUV n) ((hsliceU n x).1 hxU) ((hsliceV n x).1 hxV), ?_, ?_⟩
    · refine Set.disjoint_left.2 fun x hxU hxB ↦ ?_
      have hxU' : (x, cstar, s₀) ∈ Utilde n := (hsliceU n x).1 hxU
      obtain ⟨j, hjU, hj1⟩ := seed_hits_open_face (n := n) (b := true) (p := (x, cstar))
        (by simpa [faceB] using hxB) (hUo n) hxU'
      have hjV : (rswIso j).val ∈ Vtilde n := hBV n (rswIso j) hj1
      exact Set.disjoint_left.1 (hUV n) hjU hjV
    · refine Set.disjoint_left.2 fun x hxV hxA ↦ ?_
      have hxV' : (x, cstar, s₀) ∈ Vtilde n := (hsliceV n x).1 hxV
      obtain ⟨j, hjV, hj0⟩ := seed_hits_open_face (n := n) (b := false) (p := (x, cstar))
        (by simpa [faceA] using hxA) (hVo n) hxV'
      have hjU : (rswIso j).val ∈ Utilde n := hAU n (rswIso j) hj0
      exact Set.disjoint_left.1 (hUV n) hjU hjV
  obtain ⟨xstar, hxstar⟩ := exists_isLexMin (isClosed_iInter (isClosed_sliceL cstar))
    (nonempty_fiber hcstar)
  let zstar : RSWSpace := ⟨(xstar, cstar, s₀), Or.inl ⟨rfl, hcstar, hxstar⟩⟩
  have hzL : zstar ∈ ⋂ n, L n := by
    refine mem_iInter.2 fun n ↦ ?_
    have hnot : zstar ∉ (L n)ᶜ := by
      rw [← hUVL n]
      rintro (hU | hV)
      · exact mem_iInter.1 hxstar.1 n (Or.inl ((hsliceU n xstar).2 hU))
      · exact mem_iInter.1 hxstar.1 n (Or.inr ((hsliceV n xstar).2 hV))
    exact not_not.1 hnot
  rw [hLempty] at hzL
  exact hzL

/-- `RSWSpace` is not countable-dimensional. -/
theorem rswSpace_not_countableDimensional : ¬CountableDimensionalSpace RSWSpace := fun _ ↦ by
  let _ : MetricSpace RSWSpace := TopologicalSpace.metrizableSpaceMetric RSWSpace
  exact rswSpace_not_weaklyInfiniteDimensional
    PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- `RSWSpace` is not finite-dimensional. -/
theorem rswSpace_not_finiteDimensional : ¬FiniteDimensionalSpace RSWSpace := fun _ ↦
  rswSpace_not_countableDimensional
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional

/-- `RSWSpace` does not have covering dimension at most `1`. -/
theorem rswSpace_not_dimAtMostOne : ¬DimAtMostOneSpace RSWSpace := fun _ ↦
  rswSpace_not_finiteDimensional PolishSpaces.dimAtMostOne_finiteDimensional

/-- `RSWSpace` does not embed into `ℝ`. -/
theorem rswSpace_not_embeddableInRealLine : ¬EmbeddableInRealLine RSWSpace := fun _ ↦
  rswSpace_not_countableDimensional PolishSpaces.embeddableInRealLine_countableDimensional

/-- `RSWSpace` is not linearly orderable. -/
theorem rswSpace_not_linearlyOrderable :
    ¬∃ o : LinearOrder RSWSpace, @OrderTopology RSWSpace _ o.toPreorder := fun h ↦
  rswSpace_not_embeddableInRealLine
    (PolishSpaces.secondCountable_linearlyOrderable_embeddableInRealLine h)

/-- `RSWSpace` is not zero-dimensional. -/
theorem rswSpace_not_zeroDimensional : ¬ZeroDimensionalSpace RSWSpace := fun _ ↦
  rswSpace_not_countableDimensional PolishSpaces.zeroDimensional_countableDimensional

/-- `RSWSpace` is not discrete. -/
theorem rswSpace_not_discrete : ¬DiscreteTopology RSWSpace := fun _ ↦
  rswSpace_not_zeroDimensional inferInstance

/-- `RSWSpace` is infinite: a finite T₁ space is discrete. -/
theorem rswSpace_infinite : Infinite RSWSpace := by
  by_contra h
  rw [not_infinite_iff_finite] at h
  exact rswSpace_not_discrete inferInstance

/-- `RSWSpace` is not σ-compact. -/
theorem rswSpace_not_sigmaCompact : ¬SigmaCompactSpace RSWSpace := fun _ ↦ by
  have _ : PunctiformSpace RSWSpace := rswSpace_punctiform
  exact rswSpace_not_zeroDimensional PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional

/-- `RSWSpace` is not compact. -/
theorem rswSpace_not_compact : ¬CompactSpace RSWSpace := fun _ ↦
  rswSpace_not_sigmaCompact inferInstance

/-- `RSWSpace` is not locally compact. -/
theorem rswSpace_not_locallyCompact : ¬LocallyCompactSpace RSWSpace := fun _ ↦
  rswSpace_not_sigmaCompact inferInstance

/-- `RSWSpace` is not scattered. -/
theorem rswSpace_not_scattered : ¬ScatteredSpace RSWSpace := fun _ ↦
  rswSpace_not_sigmaCompact PolishSpaces.scattered_secondCountable_sigmaCompact

/-- `RSWSpace` has an isolated point. -/
theorem rswSpace_hasIsolatedPoint : HasIsolatedPoint RSWSpace :=
  ⟨rswIso 0, isOpen_singleton_rswIso 0⟩

/-- `RSWSpace` is not nowhere locally compact. -/
theorem rswSpace_not_nowhereLocallyCompact : ¬NowhereLocallyCompactSpace RSWSpace := by
  have _ : HasIsolatedPoint RSWSpace := rswSpace_hasIsolatedPoint
  exact PolishSpaces.hasIsolatedPoint_not_nowhereLocallyCompact

/-- `RSWSpace` is not connected. -/
theorem rswSpace_not_connected : ¬PreconnectedSpace RSWSpace := fun _ ↦ by
  have hcl : IsClopen ({rswIso 0} : Set RSWSpace) :=
    ⟨isClosed_singleton, isOpen_singleton_rswIso 0⟩
  have huniv : ({rswIso 0} : Set RSWSpace) = univ := hcl.eq_univ (singleton_nonempty _)
  have h1 : rswIso 1 ∈ ({rswIso 0} : Set RSWSpace) := huniv ▸ mem_univ _
  exact absurd (rswIso_injective (mem_singleton_iff.1 h1)) (by decide)

/-- `RSWSpace` is not path-connected. -/
theorem rswSpace_not_pathConnected : ¬PathPreconnectedSpace RSWSpace := fun _ ↦
  rswSpace_not_connected inferInstance

/-- `RSWSpace` is not locally connected. -/
theorem rswSpace_not_locallyConnected : ¬LocallyConnectedSpace RSWSpace := fun _ ↦ by
  have _ : IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
  have _ : TotallyPathDisconnectedSpace RSWSpace := rswSpace_totallyPathDisconnected
  exact rswSpace_not_discrete
    PolishSpaces.locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete

/-- `RSWSpace` is not biconnected. -/
theorem rswSpace_not_biconnected : ¬BiconnectedSpace RSWSpace := fun _ ↦
  rswSpace_not_connected BiconnectedSpace.toPreconnectedSpace

/-- `RSWSpace` does not have a dispersion point. -/
theorem rswSpace_not_hasDispersionPoint : ¬HasDispersionPoint RSWSpace := fun _ ↦
  rswSpace_not_connected HasDispersionPoint.toPreconnectedSpace

/-- `RSWSpace` is not contractible. -/
theorem rswSpace_not_contractible : ¬ContractibleSpace RSWSpace := fun _ ↦
  rswSpace_not_pathConnected PolishSpaces.contractible_pathPreconnected

/-- `RSWSpace` does not have the fixed-point property. -/
theorem rswSpace_not_fixedPointProperty : ¬FixedPointProperty RSWSpace := fun _ ↦
  rswSpace_not_connected PolishSpaces.fixedPointProperty_preconnected

/-- `RSWSpace` is not homogeneous. -/
theorem rswSpace_not_homogeneous : ¬HomogeneousSpace RSWSpace := fun _ ↦ by
  have _ : HasIsolatedPoint RSWSpace := rswSpace_hasIsolatedPoint
  exact rswSpace_not_discrete PolishSpaces.homogeneous_hasIsolatedPoint_discrete

/-- `RSWSpace` is not bihomogeneous. -/
theorem rswSpace_not_bihomogeneous : ¬BihomogeneousSpace RSWSpace := fun _ ↦
  rswSpace_not_homogeneous PolishSpaces.bihomogeneous_homogeneous

/-- `RSWSpace` does not admit a topological group structure. -/
theorem rswSpace_not_admitsTopologicalGroupStructure :
    ¬AdmitsTopologicalGroupStructure RSWSpace := fun _ ↦
  rswSpace_not_bihomogeneous PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

/-- `RSWSpace` is not rigid. -/
theorem rswSpace_not_rigid : ¬RigidSpace RSWSpace :=
  not_rigid_of_two_isolated (fun h ↦ absurd (rswIso_injective h) (by decide))
    (isOpen_singleton_rswIso 0) (isOpen_singleton_rswIso 1)

/-- The isolated points of `RSWSpace` are dense. -/
theorem rswSpace_dense_isolated : Dense {z : RSWSpace | IsOpen ({z} : Set RSWSpace)} :=
  dense_range_rswIso.mono (by rintro _ ⟨j, rfl⟩; exact isOpen_singleton_rswIso j)

/-- `RSWSpace` is not countable dense homogeneous. -/
theorem rswSpace_not_countableDenseHomogeneous : ¬CountableDenseHomogeneousSpace RSWSpace :=
  not_cdh_of_countable_dense_isolated (countable_range rswIso) dense_range_rswIso
    (by rintro _ ⟨j, rfl⟩; exact isOpen_singleton_rswIso j)
    not_isOpen_singleton_rswZero

/-! ### Space 2: Roman Pol's 1981 compactum (`PolCompactum`) -/

namespace RSWPol

section PolAux

/-- Surjection `ℕ → ℕ × ℕ × Bool` used to interleave Cantor coordinates into the Hilbert cube. -/
private def codeDecode (m : ℕ) : ℕ × ℕ × Bool :=
  let p := Nat.unpair m
  let q := Nat.unpair p.2
  (p.1, q.1, q.2 % 2 = 1)

private lemma codeDecode_surjective : Surjective codeDecode := by
  rintro ⟨n, k, b⟩
  refine ⟨Nat.pair n (Nat.pair k (if b then 1 else 0)), ?_⟩
  cases b <;> simp [codeDecode, Nat.unpair_pair]

/-- Continuous injection `AmbY → HC` placing the `0`-th Hilbert cube coordinate at index `0`. -/
private def embY (z : AmbY) : HC
  | 0 => z.1 0
  | 1 => z.2.2.val
  | k + 2 =>
    if k % 2 = 0 then z.1 (k / 2 + 1)
    else if z.2.1 (codeDecode (k / 2)) then 1 else 0

private lemma continuous_embY : Continuous embY := by
  refine continuous_pi fun n ↦ ?_
  match n with
  | 0 => exact (continuous_apply 0).comp continuous_fst
  | 1 => exact continuous_subtypeVal.comp (continuous_snd.comp continuous_snd)
  | k + 2 =>
    by_cases h : k % 2 = 0
    · simp only [embY, h, ↓reduceIte]
      exact (continuous_apply (k / 2 + 1)).comp continuous_fst
    · simp only [embY, h, ↓reduceIte]
      have hdisc : Continuous (fun b : Bool ↦ if b then (1 : unitInterval) else 0) :=
        continuous_of_discreteTopology
      exact hdisc.comp ((continuous_apply (codeDecode (k / 2))).comp
        (continuous_fst.comp continuous_snd))

private lemma injective_embY : Injective embY := by
  intro z₁ z₂ h
  refine Prod.ext (funext fun n ↦ ?_) (Prod.ext (funext fun a ↦ ?_) ?_)
  · cases n with
    | zero => exact congrFun h 0
    | succ m =>
      have hk := congrFun h (2 * m + 2)
      have hmod : (2 * m) % 2 = 0 := by omega
      have hdiv : (2 * m) / 2 = m := by omega
      simpa only [embY, hmod, ↓reduceIte, hdiv] using hk
  · obtain ⟨m, rfl⟩ := codeDecode_surjective a
    have hk := congrFun h (2 * m + 1 + 2)
    have hmod : (2 * m + 1) % 2 ≠ 0 := by omega
    have hdiv : (2 * m + 1) / 2 = m := by omega
    simp only [embY, hmod, ↓reduceIte, hdiv] at hk
    cases h1 : z₁.2.1 (codeDecode m) <;> cases h2 : z₂.2.1 (codeDecode m)
    · rfl
    · simp only [h1, Bool.false_eq_true, ↓reduceIte, h2, zero_ne_one] at hk
    · simp only [h1, ↓reduceIte, h2, Bool.false_eq_true, one_ne_zero] at hk
    · rfl
  · exact Subtype.ext (congrFun h 1)

private lemma isClosedEmbedding_embY : Topology.IsClosedEmbedding embY :=
  continuous_embY.isClosedEmbedding injective_embY

/-- Compact image `K_Q = embY '' KYSet ⊆ HC`. -/
private def K_Q : Set HC := embY '' KYSet

/-- `G_δ` image `M_Q = embY '' RSWSet ⊆ K_Q`. -/
private def M_Q : Set HC := embY '' RSWSet

private lemma isClosed_K_Q : IsClosed K_Q :=
  isClosedEmbedding_embY.isClosedMap _ isClosed_KYSet

/-- Witness point in `KYSet \ RSWSet`. -/
private def remPtY : AmbY := (fun _ ↦ 1, zeroCode, s₀)

private lemma remPtY_mem_KYSet_diff_RSWSet : remPtY ∈ KYSet \ RSWSet := by
  refine ⟨Or.inl rfl, ?_⟩
  rintro (hM | ⟨j, hj⟩)
  · have hle := hM.2.2.2 (fun _ ↦ 0) zeroPt_mem_M₀.2.2.1 0 (fun _ hi ↦ (Nat.not_lt_zero _ hi).elim)
    change (1 : ℝ) ≤ 0 at hle
    linarith
  · exact sIso_ne_s₀ j (congrArg (fun z : AmbY ↦ z.2.2) hj)

private lemma exists_nat_open_RSWSet :
    ∃ G : ℕ → Set AmbY, (∀ m, IsOpen (G m)) ∧ RSWSet = ⋂ m, G m := by
  obtain ⟨S, hSo, hSc, hSeq⟩ := isGδ_RSWSet
  by_cases hSne : S.Nonempty
  · have _ : Countable S := hSc.to_subtype
    have _ : Nonempty S := hSne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat S
    refine ⟨fun m ↦ (e m).val, fun m ↦ hSo _ (e m).property, ?_⟩
    rw [hSeq]
    ext z
    simp only [mem_sInter, mem_iInter]
    refine ⟨fun h m ↦ h _ (e m).property, fun h U hUS ↦ ?_⟩
    obtain ⟨m, hm⟩ := he ⟨U, hUS⟩
    have hm' : (e m).val = U := congrArg Subtype.val hm
    rw [← hm']
    exact h m
  · rw [not_nonempty_iff_eq_empty] at hSne
    rw [hSne, sInter_empty] at hSeq
    exact ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, by rw [hSeq, iInter_const]⟩

private def openRSW : ℕ → Set AmbY := exists_nat_open_RSWSet.choose

private lemma isOpen_openRSW (m : ℕ) : IsOpen (openRSW m) :=
  exists_nat_open_RSWSet.choose_spec.1 m

private lemma rswSet_eq_iInter_openRSW : RSWSet = ⋂ m, openRSW m :=
  exists_nat_open_RSWSet.choose_spec.2

/-- Increasing sequence of compact subsets exhausting `K_Q \ M_Q`, with `remExhaust 0 = ∅` so that
the `0`-th Lelek coordinate stays `1` everywhere. -/
private def remExhaust : ℕ → Set HC
  | 0 => ∅
  | m + 1 => {embY remPtY} ∪ ⋃ i : Fin (m + 1), embY '' (KYSet \ openRSW i.val)

private lemma isClosed_remExhaust : ∀ n, IsClosed (remExhaust n)
  | 0 => isClosed_empty
  | _ + 1 => isClosed_singleton.union (isClosed_iUnion_of_finite fun i ↦
      isClosedEmbedding_embY.isClosedMap _ (isClosed_KYSet.sdiff (isOpen_openRSW i.val)))

private lemma remExhaust_nonempty (_m : ℕ) : (remExhaust (_m + 1)).Nonempty :=
  ⟨embY remPtY, Or.inl rfl⟩

private lemma remExhaust_subset_diff : ∀ n, remExhaust n ⊆ K_Q \ M_Q
  | 0 => empty_subset _
  | m + 1 => by
    rintro x (rfl | hx)
    · refine ⟨⟨remPtY, remPtY_mem_KYSet_diff_RSWSet.1, rfl⟩, ?_⟩
      rintro ⟨y, hyR, hy⟩
      exact remPtY_mem_KYSet_diff_RSWSet.2 (injective_embY hy ▸ hyR)
    · obtain ⟨i, y, ⟨hyK, hynotG⟩, rfl⟩ := mem_iUnion.1 hx
      refine ⟨⟨y, hyK, rfl⟩, ?_⟩
      rintro ⟨y', hy'R, hy'⟩
      have hEq : y' = y := injective_embY hy'
      subst hEq
      rw [rswSet_eq_iInter_openRSW] at hy'R
      exact hynotG (mem_iInter.1 hy'R i.val)

private lemma remExhaust_mono : Monotone remExhaust := by
  refine monotone_nat_of_le_succ fun n ↦ ?_
  cases n with
  | zero => exact empty_subset _
  | succ m =>
    rintro x (hx | hx)
    · exact Or.inl hx
    · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
      exact Or.inr (mem_iUnion.2 ⟨i.castSucc, hi⟩)

private lemma iUnion_remExhaust_eq : (⋃ m : ℕ, remExhaust (m + 1)) = K_Q \ M_Q := by
  refine Subset.antisymm (iUnion_subset fun m ↦ remExhaust_subset_diff (m + 1)) ?_
  rintro x ⟨⟨y, hyK, rfl⟩, hnotM⟩
  have hynotR : y ∉ RSWSet := fun hyR ↦ hnotM ⟨y, hyR, rfl⟩
  rw [rswSet_eq_iInter_openRSW] at hynotR
  simp only [mem_iInter, not_forall] at hynotR
  obtain ⟨m, hm⟩ := hynotR
  exact mem_iUnion.2 ⟨m, Or.inr (mem_iUnion.2 ⟨Fin.last m, ⟨y, ⟨hyK, hm⟩, rfl⟩⟩)⟩

/-- Compatible metric on the Hilbert cube `HC`. -/
@[instance_reducible]
private def hcMetric : MetricSpace HC := TopologicalSpace.metrizableSpaceMetric HC

/-- The `n`-th distance coordinate of Lelek's map: constant `1` at `n = 0`, and
`min 1 (infDist x (remExhaust (m + 1)))` at `n = m + 1`. -/
private def lelekD : ℕ → HC → unitInterval
  | 0, _ => 1
  | m + 1, x =>
    ⟨min 1 (@Metric.infDist HC hcMetric.toPseudoMetricSpace x (remExhaust (m + 1))),
      ⟨le_min zero_le_one
        (@Metric.infDist_nonneg HC hcMetric.toPseudoMetricSpace (remExhaust (m + 1)) x),
        min_le_left _ _⟩⟩

private lemma continuous_lelekD : ∀ n, Continuous (lelekD n)
  | 0 => continuous_const
  | m + 1 =>
    (continuous_const.min
      (@Metric.continuous_infDist_pt HC hcMetric.toPseudoMetricSpace
        (remExhaust (m + 1)))).subtype_mk _

private lemma lelekD_pos_of_mem_M_Q {x : HC} (hx : x ∈ M_Q) : ∀ n, (0 : ℝ) < (lelekD n x : ℝ)
  | 0 => zero_lt_one
  | m + 1 => by
    change 0 < min (1 : ℝ) (@Metric.infDist HC hcMetric.toPseudoMetricSpace x (remExhaust (m + 1)))
    refine lt_min zero_lt_one ?_
    have hnot : x ∉ remExhaust (m + 1) := fun h ↦ (remExhaust_subset_diff (m + 1) h).2 hx
    exact ((@IsClosed.notMem_iff_infDist_pos HC hcMetric.toPseudoMetricSpace _ _
      (isClosed_remExhaust (m + 1)) (remExhaust_nonempty m)).1 hnot)

private lemma lelekD_eq_zero_of_mem_remExhaust {m : ℕ} {x : HC} (hx : x ∈ remExhaust (m + 1))
    {n : ℕ} (hn : m + 1 ≤ n) : lelekD n x = 0 := by
  rcases Nat.exists_eq_add_of_le hn with ⟨d, rfl⟩
  have hmd : m + 1 + d = (m + d) + 1 := by omega
  rw [hmd]
  have hmem : x ∈ remExhaust (m + d + 1) := remExhaust_mono (by omega) hx
  have hzero : @Metric.infDist HC hcMetric.toPseudoMetricSpace x (remExhaust (m + d + 1)) = 0 :=
    @Metric.infDist_zero_of_mem HC hcMetric.toPseudoMetricSpace _ _ hmem
  apply Subtype.ext
  change min (1 : ℝ)
    (@Metric.infDist HC hcMetric.toPseudoMetricSpace x (remExhaust (m + d + 1))) = 0
  rw [hzero, min_eq_right zero_le_one]

/-- Lelek's map `HC → HC × HC` sending `x` to `(d_n(x), d_n(x) · x_n)`. -/
private def lelekFun (x : HC) : HC × HC :=
  (fun n ↦ lelekD n x,
   fun n ↦ ⟨(lelekD n x : ℝ) * (x n : ℝ),
     ⟨mul_nonneg (lelekD n x).property.1 (x n).property.1,
      (mul_le_mul (lelekD n x).property.2 (x n).property.2 (x n).property.1 zero_le_one).trans
        (by norm_num)⟩⟩)

private lemma continuous_lelekFun : Continuous lelekFun :=
  (continuous_pi continuous_lelekD).prodMk
    (continuous_pi fun n ↦
      ((continuous_subtypeVal.comp (continuous_lelekD n)).mul
        (continuous_subtypeVal.comp (continuous_apply n))).subtype_mk _)

/-- Continuous left inverse of `lelekFun` on points whose first-component coordinates are
positive. -/
private def lelekInv (q : HC × HC) : HC :=
  fun n ↦ Set.projIcc (0 : ℝ) 1 zero_le_one ((q.2 n : ℝ) / (q.1 n : ℝ))

private lemma lelekInv_lelekFun {x : HC} (hx : x ∈ M_Q) : lelekInv (lelekFun x) = x := by
  funext n
  have hpos : (0 : ℝ) < (lelekD n x : ℝ) := lelekD_pos_of_mem_M_Q hx n
  apply Subtype.ext
  change (Set.projIcc (0 : ℝ) 1 zero_le_one
    (((lelekD n x : ℝ) * (x n : ℝ)) / (lelekD n x : ℝ)) : ℝ) = (x n : ℝ)
  rw [mul_div_cancel_left₀ _ hpos.ne', Set.coe_projIcc]
  rw [min_eq_right (x n).property.2, max_eq_right (x n).property.1]

private lemma continuousAt_lelekInv {q : HC × HC} (hq : ∀ n, (0 : ℝ) < (q.1 n : ℝ)) :
    ContinuousAt lelekInv q := by
  rw [continuousAt_pi]
  intro n
  have h1 : ContinuousAt (fun p : HC × HC ↦ (p.2 n : ℝ)) q :=
    (continuous_subtypeVal.comp ((continuous_apply n).comp continuous_snd)).continuousAt
  have h2 : ContinuousAt (fun p : HC × HC ↦ (p.1 n : ℝ)) q :=
    (continuous_subtypeVal.comp ((continuous_apply n).comp continuous_fst)).continuousAt
  exact continuous_projIcc.continuousAt.comp (h1.div h2 (hq n).ne')

/-- Underlying set of `PolCompactum` in `HC × HC`. -/
def PolSet : Set (HC × HC) := lelekFun '' K_Q

end PolAux

end RSWPol

/-- Roman Pol's 1981 compactum: a compact metrizable (Polish), Alexandroff weakly
infinite-dimensional, non-countable-dimensional space constructed as the Lelek compactification of
`RSWSpace`. -/
abbrev PolCompactum : Type := {q : HC × HC // q ∈ PolSet}

/-- `PolCompactum` is compact. -/
theorem polCompactum_compact : CompactSpace PolCompactum :=
  isCompact_iff_compactSpace.1 (isClosed_K_Q.isCompact.image continuous_lelekFun)

/-- `PolCompactum` is metrizable. -/
theorem polCompactum_metrizable : MetrizableSpace PolCompactum := inferInstance

/-- `PolCompactum` is completely metrizable. -/
theorem polCompactum_completelyMetrizable : IsCompletelyMetrizableSpace PolCompactum := by
  have _ : CompactSpace PolCompactum := polCompactum_compact
  let _ : MetricSpace PolCompactum := TopologicalSpace.metrizableSpaceMetric PolCompactum
  infer_instance

/-- `PolCompactum` is separable. -/
theorem polCompactum_separable : SeparableSpace PolCompactum := inferInstance

/-- `PolCompactum` is locally compact. -/
theorem polCompactum_locallyCompact : LocallyCompactSpace PolCompactum := by
  have _ : CompactSpace PolCompactum := polCompactum_compact
  infer_instance

/-- `PolCompactum` is σ-compact. -/
theorem polCompactum_sigmaCompact : SigmaCompactSpace PolCompactum := by
  have _ : CompactSpace PolCompactum := polCompactum_compact
  infer_instance

/-- The canonical topological embedding of `RSWSpace` into `PolCompactum`. -/
def rswToPol (y : RSWSpace) : PolCompactum :=
  ⟨lelekFun (embY y.val), embY y.val, ⟨y.val, rswSet_subset_kySet y.property, rfl⟩, rfl⟩

private lemma continuous_rswToPol : Continuous rswToPol :=
  (continuous_lelekFun.comp (continuous_embY.comp continuous_subtypeVal)).subtype_mk _

private lemma rswToPol_pos (y : RSWSpace) (n : ℕ) : (0 : ℝ) < ((rswToPol y).val.1 n : ℝ) :=
  lelekD_pos_of_mem_M_Q ⟨y.val, y.property, rfl⟩ n

/-- `rswToPol` is a topological embedding of `RSWSpace` into `PolCompactum`. -/
theorem isEmbedding_rswToPol : Topology.IsEmbedding rswToPol := by
  have hleft : ∀ y : RSWSpace, lelekInv (rswToPol y).val = embY y.val := fun y ↦
    lelekInv_lelekFun ⟨y.val, y.property, rfl⟩
  have hinj : Injective rswToPol := fun y₁ y₂ h ↦ by
    have h1 : embY y₁.val = embY y₂.val := by
      rw [← hleft y₁, ← hleft y₂, h]
    exact Subtype.ext (injective_embY h1)
  refine ⟨⟨?_⟩, hinj⟩
  ext U
  rw [isOpen_induced_iff]
  constructor
  · intro hUo
    have hind : Topology.IsInducing (fun y : RSWSpace ↦ embY y.val) :=
      isClosedEmbedding_embY.isInducing.comp Topology.IsInducing.subtypeVal
    obtain ⟨V, hVo, hVU⟩ := hind.isOpen_iff.1 hUo
    let W₀ : Set (HC × HC) := interior (lelekInv ⁻¹' V)
    refine ⟨Subtype.val ⁻¹' W₀, isOpen_interior.preimage continuous_subtypeVal, ?_⟩
    ext y
    simp only [mem_preimage, W₀]
    constructor
    · intro hy
      have hy' : (rswToPol y).val ∈ interior (lelekInv ⁻¹' V) := hy
      have hmem : (rswToPol y).val ∈ lelekInv ⁻¹' V := interior_subset hy'
      change lelekInv (rswToPol y).val ∈ V at hmem
      rw [hleft y] at hmem
      exact hVU ▸ hmem
    · intro hyU
      have hmemV : lelekInv (rswToPol y).val ∈ V := by
        rw [hleft y]
        have : y ∈ (fun z : RSWSpace ↦ embY z.val) ⁻¹' V := hVU.symm ▸ hyU
        exact this
      have hnhds : lelekInv ⁻¹' V ∈ 𝓝 (rswToPol y).val :=
        (continuousAt_lelekInv (rswToPol_pos y)).preimage_mem_nhds (hVo.mem_nhds hmemV)
      exact mem_interior_iff_mem_nhds.2 hnhds
  · rintro ⟨W, hWo, rfl⟩
    exact hWo.preimage continuous_rswToPol

/-- `PolCompactum` is not countable-dimensional (since it contains an embedded copy of
`RSWSpace`). -/
theorem polCompactum_not_countableDimensional : ¬CountableDimensionalSpace PolCompactum := fun _ ↦
  rswSpace_not_countableDimensional
    (PolishSpaces.countableDimensionalSpace_of_isEmbedding isEmbedding_rswToPol)

/-- `PolCompactum` is Alexandroff weakly infinite-dimensional. -/
theorem polCompactum_weaklyInfiniteDimensional : WeaklyInfiniteDimensionalSpace PolCompactum := by
  have _ : CompactSpace PolCompactum := polCompactum_compact
  let _ : MetricSpace PolCompactum := TopologicalSpace.metrizableSpaceMetric PolCompactum
  let P_M : Set PolCompactum := range rswToPol
  let R_m : ℕ → Set PolCompactum := fun m ↦
    Subtype.val ⁻¹' (lelekFun '' remExhaust (m + 1))
  have hPR_sub : P_Mᶜ ⊆ ⋃ m : ℕ, R_m m := by
    intro p hpnotM
    obtain ⟨x, hxK, hxp⟩ := p.property
    have hxnotM : x ∉ M_Q := by
      rintro ⟨y, hyR, rfl⟩
      exact hpnotM ⟨⟨y, hyR⟩, Subtype.ext hxp⟩
    have hxrem : x ∈ ⋃ m : ℕ, remExhaust (m + 1) := iUnion_remExhaust_eq.symm ▸ ⟨hxK, hxnotM⟩
    obtain ⟨m, hm⟩ := mem_iUnion.1 hxrem
    exact mem_iUnion.2 ⟨m, x, hm, hxp⟩
  have hRm_cd : ∀ m : ℕ, CountableDimensionalSpace (R_m m) := fun m ↦ by
    have hRm_closed : IsClosed (R_m m) :=
      (((isClosed_remExhaust (m + 1)).isCompact.image continuous_lelekFun).isClosed).preimage
        continuous_subtypeVal
    have _ : CompactSpace (R_m m) := isCompact_iff_compactSpace.1 hRm_closed.isCompact
    let proj : R_m m → (Fin (m + 1) → unitInterval) × (Fin (m + 1) → unitInterval) :=
      fun p ↦ (fun i ↦ p.val.val.1 i.val, fun i ↦ p.val.val.2 i.val)
    have hproj_cont : Continuous proj :=
      (continuous_pi fun i ↦ (continuous_apply i.val).comp
        (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))).prodMk
      (continuous_pi fun i ↦ (continuous_apply i.val).comp
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)))
    have hproj_inj : Injective proj := by
      intro p₁ p₂ h
      obtain ⟨x₁, hx₁, hpx₁⟩ := p₁.property
      obtain ⟨x₂, hx₂, hpx₂⟩ := p₂.property
      refine Subtype.ext (Subtype.ext (Prod.ext (funext fun n ↦ ?_) (funext fun n ↦ ?_)))
      · by_cases hn : n < m + 1
        · exact congrFun (congrArg Prod.fst h) ⟨n, hn⟩
        · have hge : m + 1 ≤ n := not_lt.1 hn
          have h1 : p₁.val.val.1 n = 0 := by
            rw [← hpx₁]; exact lelekD_eq_zero_of_mem_remExhaust hx₁ hge
          have h2 : p₂.val.val.1 n = 0 := by
            rw [← hpx₂]; exact lelekD_eq_zero_of_mem_remExhaust hx₂ hge
          exact h1.trans h2.symm
      · by_cases hn : n < m + 1
        · exact congrFun (congrArg Prod.snd h) ⟨n, hn⟩
        · have hge : m + 1 ≤ n := not_lt.1 hn
          have hd1 : lelekD n x₁ = 0 := lelekD_eq_zero_of_mem_remExhaust hx₁ hge
          have hd2 : lelekD n x₂ = 0 := lelekD_eq_zero_of_mem_remExhaust hx₂ hge
          have h1 : p₁.val.val.2 n = 0 := by
            rw [← hpx₁]; apply Subtype.ext; change (lelekD n x₁ : ℝ) * (x₁ n : ℝ) = 0
            simp only [hd1, Icc.coe_zero, zero_mul]
          have h2 : p₂.val.val.2 n = 0 := by
            rw [← hpx₂]; apply Subtype.ext; change (lelekD n x₂ : ℝ) * (x₂ n : ℝ) = 0
            simp only [hd2, Icc.coe_zero, zero_mul]
          exact h1.trans h2.symm
    have hproj_emb : Topology.IsEmbedding proj :=
      (hproj_cont.isClosedEmbedding hproj_inj).isEmbedding
    have _ : CountableDimensionalSpace (Fin (m + 1) → unitInterval) :=
      countableDimensional_fin_unitInterval (m + 1)
    have _ : CountableDimensionalSpace
        ((Fin (m + 1) → unitInterval) × (Fin (m + 1) → unitInterval)) :=
      PolishSpaces.prod_countableDimensional
    exact PolishSpaces.countableDimensionalSpace_of_isEmbedding hproj_emb
  have hZ_all : ∀ m : ℕ, ∃ A : ℕ → Set (R_m m),
      (⋃ k, A k) = univ ∧ ∀ k, ZeroDimensionalSpace (A k) := fun m ↦ (hRm_cd m).out
  choose A_m hA_cov hA_zd using hZ_all
  let Z : ℕ → Set PolCompactum := fun j ↦
    let p := Nat.unpair j
    Subtype.val '' A_m p.1 p.2
  have hZ_zd : ∀ j : ℕ, ZeroDimensionalSpace (Z j) := fun j ↦ by
    let m := (Nat.unpair j).1
    let k := (Nat.unpair j).2
    have _ : ZeroDimensionalSpace (A_m m k) := hA_zd m k
    have hmem : ∀ z : Z j, ∃ a : A_m m k, a.val.val = z.val := fun z ↦ by
      rcases z.property with ⟨x, hx, hxz⟩
      exact ⟨⟨x, hx⟩, hxz⟩
    let e : A_m m k ≃ₜ Z j :=
      { toFun := fun a ↦ ⟨a.val.val, a.val, a.property, rfl⟩
        invFun := fun z ↦ (hmem z).choose
        left_inv := fun a ↦ Subtype.ext (Subtype.ext (hmem _).choose_spec)
        right_inv := fun z ↦ Subtype.ext (hmem z).choose_spec
        continuous_toFun :=
          (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun := by
          rw [continuous_induced_rng]
          rw [continuous_induced_rng]
          have hcomp : (fun z : Z j ↦ ((hmem z).choose : A_m m k).val.val) = Subtype.val := by
            funext z; exact (hmem z).choose_spec
          simpa [Function.comp_def, hcomp] using
            (continuous_subtypeVal : Continuous (Subtype.val : Z j → PolCompactum)) }
    exact (Homeomorph.zeroDimensionalSpace_iff e).1 inferInstance
  have hPR_Z : P_Mᶜ ⊆ ⋃ j : ℕ, Z j := by
    intro p hp
    obtain ⟨m, hm⟩ := mem_iUnion.1 (hPR_sub hp)
    obtain ⟨k, hk⟩ := mem_iUnion.1 (hA_cov m ▸ mem_univ (⟨p, hm⟩ : R_m m))
    refine mem_iUnion.2 ⟨Nat.pair m k, ?_⟩
    have hZeq : Z (Nat.pair m k) = Subtype.val '' A_m m k := by
      dsimp only [Z]
      rw [Nat.unpair_pair]
    rw [hZeq]
    exact ⟨⟨p, hm⟩, hk, rfl⟩
  refine ⟨fun A B hAB ↦ ?_⟩
  have hstep : ∀ k : ℕ, ∃ L : Set PolCompactum,
      IsPartitionBetween L (A (k + 1)) (B (k + 1)) ∧ Disjoint L (Z k) := fun k ↦
    PolishSpaces.exists_partitionBetween_disjoint_of_zeroDimensional (hZ_zd k)
      (hAB (k + 1)).1 (hAB (k + 1)).2.1 (hAB (k + 1)).2.2
  choose L_succ hL_succ_part hL_succ_disj using hstep
  let K_L : Set PolCompactum := ⋂ k : ℕ, L_succ k
  have hKL_closed : IsClosed K_L := isClosed_iInter fun k ↦ (hL_succ_part k).1
  have _ : CompactSpace K_L := isCompact_iff_compactSpace.1 hKL_closed.isCompact
  have hKL_sub : K_L ⊆ P_M := by
    intro p hp
    by_contra hpnotM
    obtain ⟨k, hk⟩ := mem_iUnion.1 (hPR_Z hpnotM)
    exact Set.disjoint_left.1 (hL_succ_disj k) (mem_iInter.1 hp k) hk
  have hKL_td : TotallyDisconnectedSpace K_L := by
    have _ : TotallyDisconnectedSpace RSWSpace := rswSpace_totallyDisconnected
    have hpre : ∀ p : K_L, ∃ y : RSWSpace, rswToPol y = p.val := fun p ↦ hKL_sub p.property
    let g : K_L → RSWSpace := fun p ↦ (hpre p).choose
    have hg_eq : rswToPol ∘ g = Subtype.val := funext fun p ↦ (hpre p).choose_spec
    have hg_cont : Continuous g := isEmbedding_rswToPol.continuous_iff.2
      (hg_eq.symm ▸ continuous_subtypeVal)
    have hg_inj : Injective g := fun p₁ p₂ h ↦ Subtype.ext (by
      have := congrArg rswToPol h
      simpa [g, (hpre p₁).choose_spec, (hpre p₂).choose_spec] using this)
    refine ⟨fun s _ hs a ha b hb ↦ ?_⟩
    exact hg_inj (TotallyDisconnectedSpace.isTotallyDisconnected_univ (g '' s) (subset_univ _)
      (hs.image g hg_cont.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
  have _ : PunctiformSpace K_L := PolishSpaces.totallyDisconnected_punctiform
  have hKL_zd : ZeroDimensionalSpace K_L :=
    PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional
  obtain ⟨L₀, hL₀_part, hL₀_disj⟩ :=
    PolishSpaces.exists_partitionBetween_disjoint_of_zeroDimensional hKL_zd
      (hAB 0).1 (hAB 0).2.1 (hAB 0).2.2
  let L : ℕ → Set PolCompactum
    | 0 => L₀
    | k + 1 => L_succ k
  refine ⟨L, fun n ↦ ?_, eq_empty_iff_forall_notMem.2 fun p hp ↦ ?_⟩
  · cases n with
    | zero => exact hL₀_part
    | succ k => exact hL_succ_part k
  · have hp0 : p ∈ L₀ := mem_iInter.1 hp 0
    have hpK : p ∈ K_L := mem_iInter.2 fun k ↦ mem_iInter.1 hp (k + 1)
    exact Set.disjoint_left.1 hL₀_disj hp0 hpK

/-! ### Remaining 31-property profile for `PolCompactum` -/

private def polIso (j : ℕ) : PolCompactum := rswToPol (rswIso j)

private def polZero : PolCompactum := rswToPol rswZero

private lemma polIso_injective : Injective polIso :=
  isEmbedding_rswToPol.injective.comp rswIso_injective

private lemma isOpen_singleton_polIso (j : ℕ) : IsOpen ({polIso j} : Set PolCompactum) := by
  let K_minus : Set AmbY := KYSet ∩ (fun z : AmbY ↦ z.2.2) ⁻¹' ({sIso j} : Set ConvSeq)ᶜ
  have hKm_closed : IsClosed K_minus :=
    isClosed_KYSet.inter
      ((isOpen_singleton_sIso j).isClosed_compl.preimage (continuous_snd.comp continuous_snd))
  let C : Set (HC × HC) := lelekFun '' (embY '' K_minus)
  have hC_closed : IsClosed C :=
    ((hKm_closed.isCompact.image continuous_embY).image continuous_lelekFun).isClosed
  have heq : ({polIso j} : Set PolCompactum)ᶜ = Subtype.val ⁻¹' C := by
    ext p
    simp only [mem_compl_iff, mem_singleton_iff, mem_preimage, C, K_minus, mem_image,
      mem_inter_iff]
    constructor
    · intro hne
      obtain ⟨x, ⟨y, hyK, rfl⟩, hxp⟩ := p.property
      refine ⟨embY y, ⟨y, ⟨hyK, fun hs ↦ hne ?_⟩, rfl⟩, hxp⟩
      have hy_eq : y = (rswIso j).val := by
        rcases hyK with hs0 | ⟨k, hk⟩
        · exact (sIso_ne_s₀ j (hs.symm.trans hs0)).elim
        · have hkj : k = j := sIso_injective
            ((congrArg (fun z : AmbY ↦ z.2.2) hk).trans hs)
          subst hkj
          exact hk.symm
      exact Subtype.ext (by rw [← hxp, hy_eq]; rfl)
    · rintro ⟨x, ⟨y, ⟨hyK, hyne⟩, rfl⟩, hxp⟩ rfl
      have hpos : ∀ n, (0 : ℝ) < (lelekD n (embY y) : ℝ) := fun n ↦ by
        have h1 : (lelekFun (embY y)).1 n = (rswToPol (rswIso j)).val.1 n :=
          congrFun (congrArg Prod.fst hxp) n
        change (0 : ℝ) < ((lelekFun (embY y)).1 n : ℝ)
        rw [h1]
        exact rswToPol_pos (rswIso j) n
      have hyM : embY y ∈ M_Q := by
        by_contra hnotM
        have hyrem : embY y ∈ ⋃ m : ℕ, remExhaust (m + 1) :=
          iUnion_remExhaust_eq.symm ▸ ⟨⟨y, hyK, rfl⟩, hnotM⟩
        obtain ⟨m, hm⟩ := mem_iUnion.1 hyrem
        have h0 := lelekD_eq_zero_of_mem_remExhaust hm le_rfl
        have hlt := hpos (m + 1)
        rw [h0] at hlt
        exact lt_irrefl (0 : ℝ) hlt
      have hemb_eq : embY y = embY (rswIso j).val := by
        rw [← lelekInv_lelekFun hyM, hxp]
        exact lelekInv_lelekFun ⟨(rswIso j).val, (rswIso j).property, rfl⟩
      exact hyne (congrArg (fun z : AmbY ↦ z.2.2) (injective_embY hemb_eq))
  rw [← isClosed_compl_iff, heq]
  exact hC_closed.preimage continuous_subtypeVal

private lemma dense_range_polIso : Dense (range polIso) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨p, hpU⟩
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.1 hUo
  have hpW : p.val ∈ W := hpU
  obtain ⟨x, ⟨y, hyK, rfl⟩, hxp⟩ := p.property
  have hpre_o : IsOpen ((lelekFun ∘ embY) ⁻¹' W) :=
    hWo.preimage (continuous_lelekFun.comp continuous_embY)
  have hyW : y ∈ (lelekFun ∘ embY) ⁻¹' W := by
    change lelekFun (embY y) ∈ W
    rwa [hxp]
  rcases hyK with hs0 | ⟨j, hj⟩
  · have hys : y = (y.1, y.2.1, s₀) := Prod.ext rfl (Prod.ext rfl hs0)
    obtain ⟨j, hjW⟩ := seed_hits_open (p := (y.1, y.2.1)) hpre_o (hys ▸ hyW)
    exact ⟨polIso j, hjW, j, rfl⟩
  · exact ⟨polIso j, by
      change lelekFun (embY (rswIso j).val) ∈ W
      simpa [rswIso, hj] using hyW, j, rfl⟩

private lemma not_isOpen_singleton_polZero : ¬IsOpen ({polZero} : Set PolCompactum) := by
  intro hopen
  obtain ⟨p, hp1, j, rfl⟩ := dense_range_polIso.inter_open_nonempty _ hopen (singleton_nonempty _)
  have hEq : rswIso j = rswZero := isEmbedding_rswToPol.injective (mem_singleton_iff.1 hp1)
  exact sIso_ne_s₀ j (congrArg (fun z : RSWSpace ↦ z.val.2.2) hEq)

/-- `PolCompactum` has an isolated point. -/
theorem polCompactum_hasIsolatedPoint : HasIsolatedPoint PolCompactum :=
  ⟨polIso 0, isOpen_singleton_polIso 0⟩

/-- `PolCompactum` is not nowhere locally compact. -/
theorem polCompactum_not_nowhereLocallyCompact : ¬NowhereLocallyCompactSpace PolCompactum := by
  have _ : HasIsolatedPoint PolCompactum := polCompactum_hasIsolatedPoint
  exact PolishSpaces.hasIsolatedPoint_not_nowhereLocallyCompact

/-- `PolCompactum` is not connected. -/
theorem polCompactum_not_connected : ¬PreconnectedSpace PolCompactum := fun _ ↦ by
  have hcl : IsClopen ({polIso 0} : Set PolCompactum) :=
    ⟨isClosed_singleton, isOpen_singleton_polIso 0⟩
  have huniv : ({polIso 0} : Set PolCompactum) = univ := hcl.eq_univ (singleton_nonempty _)
  have h1 : polIso 1 ∈ ({polIso 0} : Set PolCompactum) := huniv ▸ mem_univ _
  exact absurd (polIso_injective (mem_singleton_iff.1 h1)) (by decide)

/-- `PolCompactum` is not path-connected. -/
theorem polCompactum_not_pathConnected : ¬PathPreconnectedSpace PolCompactum := fun _ ↦
  polCompactum_not_connected inferInstance

/-- `PolCompactum` is not locally connected. -/
theorem polCompactum_not_locallyConnected : ¬LocallyConnectedSpace PolCompactum :=
  not_locallyConnected_of_dense_isolated dense_range_polIso
    (by rintro _ ⟨j, rfl⟩; exact isOpen_singleton_polIso j)
    not_isOpen_singleton_polZero

/-- `PolCompactum` is not biconnected. -/
theorem polCompactum_not_biconnected : ¬BiconnectedSpace PolCompactum := fun _ ↦
  polCompactum_not_connected BiconnectedSpace.toPreconnectedSpace

/-- `PolCompactum` does not have a dispersion point. -/
theorem polCompactum_not_hasDispersionPoint : ¬HasDispersionPoint PolCompactum := fun _ ↦
  polCompactum_not_connected HasDispersionPoint.toPreconnectedSpace

/-- `PolCompactum` is not contractible. -/
theorem polCompactum_not_contractible : ¬ContractibleSpace PolCompactum := fun _ ↦
  polCompactum_not_pathConnected PolishSpaces.contractible_pathPreconnected

/-- `PolCompactum` does not have the fixed-point property. -/
theorem polCompactum_not_fixedPointProperty : ¬FixedPointProperty PolCompactum := fun _ ↦
  polCompactum_not_connected PolishSpaces.fixedPointProperty_preconnected

/-- `PolCompactum` is not finite-dimensional. -/
theorem polCompactum_not_finiteDimensional : ¬FiniteDimensionalSpace PolCompactum := fun _ ↦
  polCompactum_not_countableDimensional
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional

/-- `PolCompactum` does not have covering dimension at most `1`. -/
theorem polCompactum_not_dimAtMostOne : ¬DimAtMostOneSpace PolCompactum := fun _ ↦
  polCompactum_not_finiteDimensional PolishSpaces.dimAtMostOne_finiteDimensional

/-- `PolCompactum` does not embed into `ℝ`. -/
theorem polCompactum_not_embeddableInRealLine : ¬EmbeddableInRealLine PolCompactum := fun _ ↦
  polCompactum_not_countableDimensional PolishSpaces.embeddableInRealLine_countableDimensional

/-- `PolCompactum` is not linearly orderable. -/
theorem polCompactum_not_linearlyOrderable :
    ¬∃ o : LinearOrder PolCompactum, @OrderTopology PolCompactum _ o.toPreorder := fun h ↦
  polCompactum_not_embeddableInRealLine
    (PolishSpaces.secondCountable_linearlyOrderable_embeddableInRealLine h)

/-- `PolCompactum` is not zero-dimensional. -/
theorem polCompactum_not_zeroDimensional : ¬ZeroDimensionalSpace PolCompactum := fun _ ↦
  polCompactum_not_countableDimensional PolishSpaces.zeroDimensional_countableDimensional

/-- `PolCompactum` is not discrete. -/
theorem polCompactum_not_discrete : ¬DiscreteTopology PolCompactum := fun _ ↦
  polCompactum_not_zeroDimensional inferInstance

/-- `PolCompactum` is not punctiform. -/
theorem polCompactum_not_punctiform : ¬PunctiformSpace PolCompactum := fun _ ↦ by
  have _ : SigmaCompactSpace PolCompactum := polCompactum_sigmaCompact
  exact polCompactum_not_zeroDimensional
    PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional

/-- `PolCompactum` is not totally disconnected. -/
theorem polCompactum_not_totallyDisconnected : ¬TotallyDisconnectedSpace PolCompactum := fun _ ↦
  polCompactum_not_punctiform PolishSpaces.totallyDisconnected_punctiform

/-- `PolCompactum` is not totally separated. -/
theorem polCompactum_not_totallySeparated : ¬TotallySeparatedSpace PolCompactum := fun _ ↦
  polCompactum_not_totallyDisconnected inferInstance

/-- `PolCompactum` is not scattered. -/
theorem polCompactum_not_scattered : ¬ScatteredSpace PolCompactum := fun _ ↦ by
  have _ : Countable PolCompactum := PolishSpaces.scattered_secondCountable_countable
  obtain ⟨e, he⟩ := exists_surjective_nat (Option PolCompactum)
  refine polCompactum_not_countableDimensional ⟨fun n ↦ match e n with | none => ∅ | some x => {x},
    ?_, fun n ↦ ?_⟩
  · ext p
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨n, hn⟩ := he (some p)
    exact ⟨n, by simp [hn]⟩
  · cases h : e n <;> infer_instance

/-- `PolCompactum` does not have a countable dispersion set. -/
theorem polCompactum_not_hasCountableDispersionSet : ¬HasCountableDispersionSet PolCompactum :=
  fun _ ↦ by
    have _ : SigmaCompactSpace PolCompactum := polCompactum_sigmaCompact
    exact polCompactum_not_dimAtMostOne
      PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne

/-- `PolCompactum` is not totally path-disconnected (it contains a nonconstant path along the
`0`-th Hilbert cube coordinate over `zeroCode`, where the `0`-th Lelek weight is constantly `1`). -/
theorem polCompactum_not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace PolCompactum := by
  intro _
  let γY : unitInterval → AmbY := fun t ↦ (fun n ↦ if n = 0 then t else 0, zeroCode, s₀)
  have hγY_cont : Continuous γY :=
    (continuous_pi fun n ↦ by
      by_cases hn : n = 0
      · subst hn; exact continuous_id
      · simp only [hn, ↓reduceIte]; exact continuous_const).prodMk
      (continuous_const.prodMk continuous_const)
  let γ : unitInterval → PolCompactum := fun t ↦
    ⟨lelekFun (embY (γY t)), embY (γY t), ⟨γY t, Or.inl rfl, rfl⟩, rfl⟩
  have hγ_cont : Continuous γ :=
    (continuous_lelekFun.comp (continuous_embY.comp hγY_cont)).subtype_mk _
  let p : Path (γ 0) (γ 1) := ⟨⟨γ, hγ_cont⟩, rfl, rfl⟩
  have heq : γ 0 = γ 1 := TotallyPathDisconnectedSpace.eq_of_joined (γ 0) (γ 1) ⟨p⟩
  have hcoord : ((γ 0).val.2 0 : ℝ) = ((γ 1).val.2 0 : ℝ) :=
    congrArg (fun q : PolCompactum ↦ (q.val.2 0 : ℝ)) heq
  change ((lelekD 0 (embY (γY 0)) : ℝ) * ((embY (γY 0) 0) : ℝ)) =
    ((lelekD 0 (embY (γY 1)) : ℝ) * ((embY (γY 1) 0) : ℝ)) at hcoord
  simp only [lelekD, Icc.coe_one, embY, ↓reduceIte, Icc.coe_zero, mul_zero, mul_one, zero_ne_one,
      γY] at hcoord

/-- `PolCompactum` is not homogeneous. -/
theorem polCompactum_not_homogeneous : ¬HomogeneousSpace PolCompactum := fun _ ↦ by
  have _ : HasIsolatedPoint PolCompactum := polCompactum_hasIsolatedPoint
  exact polCompactum_not_discrete PolishSpaces.homogeneous_hasIsolatedPoint_discrete

/-- `PolCompactum` is not bihomogeneous. -/
theorem polCompactum_not_bihomogeneous : ¬BihomogeneousSpace PolCompactum := fun _ ↦
  polCompactum_not_homogeneous PolishSpaces.bihomogeneous_homogeneous

/-- `PolCompactum` does not admit a topological group structure. -/
theorem polCompactum_not_admitsTopologicalGroupStructure :
    ¬AdmitsTopologicalGroupStructure PolCompactum := fun _ ↦
  polCompactum_not_bihomogeneous PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

/-- `PolCompactum` is not rigid. -/
theorem polCompactum_not_rigid : ¬RigidSpace PolCompactum :=
  not_rigid_of_two_isolated (fun h ↦ absurd (polIso_injective h) (by decide))
    (isOpen_singleton_polIso 0) (isOpen_singleton_polIso 1)

/-- `PolCompactum` is not countable dense homogeneous. -/
theorem polCompactum_not_countableDenseHomogeneous :
    ¬CountableDenseHomogeneousSpace PolCompactum :=
  not_cdh_of_countable_dense_isolated (countable_range polIso) dense_range_polIso
    (by rintro _ ⟨j, rfl⟩; exact isOpen_singleton_polIso j)
    not_isOpen_singleton_polZero

end TopologyByExample
