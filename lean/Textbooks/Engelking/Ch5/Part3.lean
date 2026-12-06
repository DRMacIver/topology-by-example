/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch5
import Engelking.Ch2.Part1
import Engelking.Ch2.Part2
import Engelking.Ch2.Part3
import Engelking.Ch3.Part1
import Engelking.Ch3.Part3
import Engelking.Ch3.Part4
import Engelking.Ch3.Part5
import Engelking.Ch3.Part6
import Engelking.Ch3.Part7
import Engelking.Ch4.Part2
import Engelking.Ch4.Part3
import Engelking.Ch5.Part1
import Engelking.Ch5.Part2

/-!
# `Engelking.Ch5.Part3` (part 3 of 3)

This module consolidates 24 items of the library, each in its own section, in dependency order:

* `Engelking.Ch5.S5_1.I5_1_2`
* `Engelking.Ch5.S5_1.I5_1_20`
* `Engelking.Ch5.S5_1.I5_1_D_countably_compact_normal_is_cwn`
* `Engelking.Ch5.S5_1.I5_1_21`
* `Engelking.Ch5.S5_1.I5_1_23`
* `Engelking.Ch5.S5_1.I5_1_27`
* `Engelking.Ch5.S5_1.I5_1_31`
* `Engelking.Ch5.S5_1.I5_1_34`
* `Engelking.Ch5.S5_1.I5_1_36`
* `Engelking.Ch5.S5_1.I5_1_38`
* `Engelking.Ch5.S5_1.I5_1_39`
* `Engelking.Ch5.S5_1.I5_1_40`
* `Engelking.Ch5.S5_1.I5_1_D_bing_remark`
* `Engelking.Ch5.S5_2.I5_2_D_second_countability_essential`
* `Engelking.Ch5.S5_3.I5_3_12`
* `Engelking.Ch5.S5_3.I5_3_3`
* `Engelking.Ch5.S5_3.I5_3_D_remark_cwn_not_weakly_paracompact`
* `Engelking.Ch5.S5_3.I5_3_D_remark_local_finiteness_needed`
* `Engelking.Ch5.S5_3.I5_3_D_remark_theorem_5_1_33_proofs`
* `Engelking.Ch5.S5_4.I5_4_1`
* `Engelking.Ch5.S5_4.I5_4_2`
* `Engelking.Ch5.S5_4.I5_4_6`
* `Engelking.Ch5.S5_4.I5_4_8`
* `Engelking.Ch5.S5_4.I5_4_9`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I5_1_2

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.2. A Lindelöf space (in the book's sense, which includes regularity and so the
Hausdorff condition) is paracompact. -/
theorem isParacompact_of_isLindelofSpace {X : Type u} [TopologicalSpace X] (hX : IsLindelofSpace X) :
    IsParacompact X := by
  -- the regular (`T₃`) part gives the Hausdorff condition
  obtain ⟨hT3, -⟩ := isLindelofSpace_iff_mathlib.1 hX
  rw [isParacompact_iff]
  have := hT3
  refine ⟨inferInstance, ⟨fun α s hs hcov => ?_⟩⟩
  -- the family of the cover, as an unindexed open cover
  have hcov' : IsOpenCoverSet (Set.range s) := by
    refine ⟨?_, ?_⟩
    · show ⋃₀ (Set.range s) = univ
      rw [sUnion_range]
      exact hcov
    · rintro _ ⟨a, rfl⟩
      exact hs a
  -- the book's locally finite open refinement (Theorem 3.8.11)
  obtain ⟨𝒱, h𝒱, href, hlf⟩ :=
    exists_locallyFiniteSet_openCoverSet_refinement_of_isLindelofSpace hX (Set.range s) hcov'
  refine ⟨𝒱, fun V : 𝒱 => (V : Set X), fun V => h𝒱.2 V V.2, ?_, ?_, ?_⟩
  · rw [← sUnion_eq_iUnion]
    exact h𝒱.1
  · exact locallyFiniteFamily_iff.1 hlf
  · intro V
    obtain ⟨U, ⟨a, rfl⟩, hVU⟩ := href V V.2
    exact ⟨a, hVU⟩

end Engelking

end I5_1_2

section I5_1_20

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.20. A countably compact paracompact space is compact. -/
theorem isCompactSpace_of_isCountablyCompactSpace_of_isParacompact
    {X : Type u} [TopologicalSpace X] (hC : IsCountablyCompactSpace X) (hP : IsParacompact X) :
    IsCompactSpace X := by
  -- Paracompactness includes the Hausdorff property, which is what Theorem 3.10.3 needs.
  obtain ⟨hT2, hPar⟩ := hP
  have := hT2
  -- Theorem 3.10.3: in a countably compact Hausdorff space, every locally finite family of
  -- nonempty sets is finite.
  have h3 := (tfae_isCountablyCompactSpace (X := X)).out 1 2
  have hfinite := h3.1 hC
  -- Show that every open cover has a finite subcover.
  have hcpt : IsCompact (univ : Set X) := by
    rw [isCompact_iff_finite_subcover]
    intro S U hU hcov
    -- Take a locally finite open refinement `B` of the cover `U`.
    obtain ⟨T, B, hBc, hR, hlf⟩ := hPar S U ⟨eq_univ_of_univ_subset hcov, hU⟩
    -- Discard the empty members of `B`; the remaining ones form a locally finite family of
    -- nonempty sets, so there are only finitely many of them.
    have hlfN : LocallyFiniteFamily (fun n : {t : T // (B t).Nonempty} => B n.1) :=
      locallyFiniteFamily_iff.2
        ((locallyFiniteFamily_iff.1 hlf).comp_injective Subtype.val_injective)
    have hNfin : Finite {t : T // (B t).Nonempty} :=
      hfinite _ (fun n : {t : T // (B t).Nonempty} => B n.1) hlfN (fun n => n.2)
    have := hNfin
    -- Each remaining member of `B` lies in a member of `U`; choose one for each.
    choose f hf using fun n : {t : T // (B t).Nonempty} => hR n.1
    refine ⟨(Set.finite_range f).toFinset, ?_⟩
    intro x _
    -- `B` covers `X`, so `x` lies in some member `B t`, which is then nonempty.
    have hcovB : (⋃ t, B t) = univ := hBc.1
    have hxB : x ∈ ⋃ t, B t := by
      rw [hcovB]
      exact mem_univ x
    obtain ⟨t, hxt⟩ := mem_iUnion.1 hxB
    let n : {t : T // (B t).Nonempty} := ⟨t, ⟨x, hxt⟩⟩
    refine mem_iUnion₂.2 ⟨f n, ?_, hf n hxt⟩
    exact (Set.finite_range f).mem_toFinset.2 (mem_range_self n)
  exact isCompactSpace_iff.2 ⟨hT2, isCompact_univ_iff.1 hcpt⟩

end Engelking

end I5_1_20

section I5_1_D_countably_compact_normal_is_cwn

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.D.countably-compact-normal-is-cwn. Every countably compact normal space is collectionwise normal. -/
theorem isCollectionwiseNormal_of_isCountablyCompactSpace_of_isNormalSpace
    {X : Type u} [TopologicalSpace X] (hcc : IsCountablyCompactSpace X) (hn : IsNormalSpace X) :
    IsCollectionwiseNormal X := by
  classical
  refine ⟨(isNormalSpace_iff.1 hn).1, ?_⟩
  intro S F hF hdisc
  have : T2Space X := (isCountablyCompactSpace_iff.1 hcc).1
  -- The family of non-empty members is locally finite, hence finite by Theorem 3.10.3.
  have hlf : LocallyFiniteFamily (fun t : {s : S // (F s).Nonempty} => F t.1) :=
    locallyFiniteFamily_iff.2
      ((locallyFiniteFamily_iff.1 hdisc.locallyFinite).comp_injective Subtype.val_injective)
  have hiff : IsCountablyCompactSpace X ↔ ∀ (T : Type u) (A : T → Set X),
      LocallyFiniteFamily A → (∀ s, (A s).Nonempty) → Finite T :=
    (tfae_isCountablyCompactSpace (X := X)).out 1 2
  have hTfin : Finite {s : S // (F s).Nonempty} :=
    hiff.1 hcc _ (fun t => F t.1) hlf (fun t => t.2)
  have := hTfin
  -- Index the non-empty members injectively by positive integers, as in Theorem 2.1.14.
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat {s : S // (F s).Nonempty}
  obtain ⟨e, he⟩ : ∃ e : {s : S // (F s).Nonempty} → ℕ+, Function.Injective e :=
    ⟨fun t => ⟨f t + 1, Nat.succ_pos _⟩, fun a b h => hf (by
      have h' : f a + 1 = f b + 1 := congrArg PNat.val h
      omega)⟩
  -- The ℕ+-indexed family `G`: the members of `F` placed at their indices, empty elsewhere.
  obtain ⟨G, hGdef⟩ : ∃ G : ℕ+ → Set X,
      G = Function.extend e (fun t => F t.1) (fun _ => ∅) := ⟨_, rfl⟩
  have hGe : ∀ t, G (e t) = F t.1 := by
    intro t
    rw [hGdef]
    exact he.extend_apply _ _ t
  have hGn : ∀ i, (¬ ∃ t, e t = i) → G i = ∅ := by
    intro i hi
    rw [hGdef]
    exact Function.extend_apply' _ _ _ hi
  have hGcl : ∀ i, IsClosed (G i) := by
    intro i
    by_cases h : ∃ t, e t = i
    · obtain ⟨t, rfl⟩ := h
      rw [hGe]
      exact hF _
    · rw [hGn i h]
      exact isClosed_empty
  have hGdisc : DiscreteFamily G := by
    intro x
    obtain ⟨W, hW, hs⟩ := hdisc x
    refine ⟨W, hW, ?_⟩
    have key : ∀ i, (W ∩ G i).Nonempty → ∃ t, e t = i ∧ (W ∩ F t.1).Nonempty := by
      rintro i ⟨y, hyW, hyG⟩
      by_cases h : ∃ t, e t = i
      · obtain ⟨t, rfl⟩ := h
        rw [hGe] at hyG
        exact ⟨t, rfl, y, hyW, hyG⟩
      · rw [hGn i h] at hyG
        exact absurd hyG (Set.notMem_empty y)
    intro i hi j hj
    obtain ⟨t, rfl, ht⟩ := key i hi
    obtain ⟨t', rfl, ht'⟩ := key j hj
    exact congrArg e (Subtype.ext (hs ht ht'))
  -- Theorem 2.1.14 gives open `U i ⊇ G i` with pairwise disjoint closures.
  obtain ⟨U, hUo, hGU, hUdisj⟩ :=
    exists_open_expansion_closure_disjoint_of_discreteFamily hn G hGcl hGdisc
  have hdisjT : ∀ t t' : {s : S // (F s).Nonempty}, t ≠ t' →
      closure (U (e t)) ∩ closure (U (e t')) = ∅ :=
    fun t t' h => hUdisj _ _ (fun h' => h (he h'))
  -- The required family `V` on `S`: `U (e t)` at a non-empty member `F t`, empty elsewhere.
  obtain ⟨V, hVdef⟩ : ∃ V : S → Set X,
      V = Function.extend (Subtype.val : {s : S // (F s).Nonempty} → S)
        (fun t => U (e t)) (fun _ => ∅) := ⟨_, rfl⟩
  have hVe : ∀ t : {s : S // (F s).Nonempty}, V t.1 = U (e t) := by
    intro t
    rw [hVdef]
    exact Subtype.val_injective.extend_apply _ _ t
  have hVn : ∀ s, ¬ (F s).Nonempty → V s = ∅ := by
    intro s hs
    rw [hVdef]
    exact Function.extend_apply' _ _ _ (by
      rintro ⟨t, rfl⟩
      exact hs t.2)
  have hVo : ∀ s, IsOpen (V s) := by
    intro s
    by_cases hs : (F s).Nonempty
    · have h1 : V s = U (e ⟨s, hs⟩) := hVe ⟨s, hs⟩
      rw [h1]
      exact hUo _
    · rw [hVn s hs]
      exact isOpen_empty
  have hFV : ∀ s, F s ⊆ V s := by
    intro s
    by_cases hs : (F s).Nonempty
    · have h1 : V s = U (e ⟨s, hs⟩) := hVe ⟨s, hs⟩
      have h2 : F s = G (e ⟨s, hs⟩) := (hGe ⟨s, hs⟩).symm
      rw [h1, h2]
      exact hGU _
    · have h3 : F s = ∅ := Set.not_nonempty_iff_eq_empty.1 hs
      rw [h3]
      exact empty_subset _
  -- Discreteness of `V`, using that finitely many closures are pairwise disjoint.
  have hVdisc : DiscreteFamily V := by
    intro x
    by_cases hx : ∃ t : {s : S // (F s).Nonempty}, x ∈ closure (U (e t))
    · obtain ⟨t0, ht0⟩ := hx
      have hcl : IsClosed (⋃ t : {t : {s : S // (F s).Nonempty} // t ≠ t0},
          closure (U (e t.1))) :=
        isClosed_iUnion_of_finite (fun _ => isClosed_closure)
      have hxW : x ∈ (⋃ t : {t : {s : S // (F s).Nonempty} // t ≠ t0},
          closure (U (e t.1)))ᶜ := by
        intro hmem
        obtain ⟨t, hxt⟩ := Set.mem_iUnion.1 hmem
        have hd := hdisjT t0 t.1 (fun h => t.2 h.symm)
        exact (Set.eq_empty_iff_forall_notMem.1 hd) x ⟨ht0, hxt⟩
      have hsub : {s | ((⋃ t : {t : {s : S // (F s).Nonempty} // t ≠ t0},
          closure (U (e t.1)))ᶜ ∩ V s).Nonempty}.Subsingleton := by
        have h1 : ∀ s, ((⋃ t : {t : {s : S // (F s).Nonempty} // t ≠ t0},
            closure (U (e t.1)))ᶜ ∩ V s).Nonempty → s = t0.1 := by
          rintro s ⟨y, hyW, hyV⟩
          by_cases hsne : (F s).Nonempty
          · have hv : V s = U (e ⟨s, hsne⟩) := hVe ⟨s, hsne⟩
            rw [hv] at hyV
            by_contra hne
            apply hyW
            exact Set.mem_iUnion.2 ⟨⟨⟨s, hsne⟩, fun h => hne (congrArg Subtype.val h)⟩,
              subset_closure hyV⟩
          · rw [hVn s hsne] at hyV
            exact absurd hyV (Set.notMem_empty y)
        intro s hs s' hs'
        exact (h1 s hs).trans (h1 s' hs').symm
      exact ⟨_, And.intro (isClosed_iUnion_of_finite (fun _ => isClosed_closure)).isOpen_compl hxW,
        hsub⟩
    · simp only [not_exists] at hx
      have hcl : IsClosed (⋃ t : {s : S // (F s).Nonempty}, closure (U (e t))) :=
        isClosed_iUnion_of_finite (fun _ => isClosed_closure)
      have hxW : x ∈ (⋃ t : {s : S // (F s).Nonempty}, closure (U (e t)))ᶜ := by
        intro hmem
        obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hmem
        exact hx t ht
      refine ⟨_, And.intro hcl.isOpen_compl hxW, ?_⟩
      intro s hs
      exfalso
      obtain ⟨y, hyW, hyV⟩ := hs
      by_cases hsne : (F s).Nonempty
      · have hv : V s = U (e ⟨s, hsne⟩) := hVe ⟨s, hsne⟩
        rw [hv] at hyV
        exact hyW (Set.mem_iUnion.2 ⟨⟨s, hsne⟩, subset_closure hyV⟩)
      · rw [hVn s hsne] at hyV
        exact Set.notMem_empty y hyV
  exact ⟨V, hVo, hFV, hVdisc⟩

end Engelking

end I5_1_D_countably_compact_normal_is_cwn

section I5_1_21

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.21. The space of all countable ordinals `W₀` (the subspace `ordinalW0` of `OrdinalW`) is not paracompact. -/
theorem ordinalW0_not_isParacompact : ¬ IsParacompact ↥ordinalW0 := by
  -- A paracompact countably compact space is compact (5.1.20), but `W₀` is not compact (3.10.16).
  intro h
  exact not_isCompactSpace_ordinalW0
    (isCompactSpace_of_isCountablyCompactSpace_of_isParacompact isCountablyCompactSpace_ordinalW0 h)

/-- Engelking 5.1.21. The space `W₀` is countably compact (the book's Example 3.10.16 for the subspace `ordinalW0`). -/
theorem ordinalW0_isCountablyCompact : IsCountablyCompactSpace ↥ordinalW0 :=
  isCountablyCompactSpace_ordinalW0

/-- Engelking 5.1.21. The space `W₀` is normal. -/
theorem ordinalW0_isNormal : IsNormalSpace ↥ordinalW0 :=
  ordinalW0_isNormalSpace

/-- Engelking 5.1.21. The space `W₀` is collectionwise normal: it is countably compact and normal, hence collectionwise normal. -/
theorem ordinalW0_isCollectionwiseNormal : IsCollectionwiseNormal ↥ordinalW0 :=
  isCollectionwiseNormal_of_isCountablyCompactSpace_of_isNormalSpace
    ordinalW0_isCountablyCompact ordinalW0_isNormal

end Engelking

end I5_1_21

section I5_1_23

open Set Topology
namespace Engelking

universe u
universe v

/-! ### Bing's example (5.1.23)

The local constructions below follow the book's notation: `D(𝔠)` is the discrete space of cardinality
`𝔠`, `D` is the two-point discrete space `TwoPoint`, `𝓕` is the family of all mappings `D(𝔠) → D`,
`D^{2^𝔠}` is the product `∏_{f∈𝓕} D_f` with `D_f = D`, and `M` is the image of the diagonal `F`. -/

-- LOCAL DEF: the discrete space `D(𝔠)` of cardinality `𝔠`.
/-- Engelking 5.1.23. LOCAL DEF: the discrete space `D(𝔠)` of cardinality `𝔠`. -/
abbrev BingBase : Type u := DiscreteSpace (Cardinal.continuum.{u})

-- LOCAL DEF: the family `𝓕` of all mappings `D(𝔠) → D` (not necessarily continuous).
/-- Engelking 5.1.23. LOCAL DEF: the family `𝓕` of all mappings `D(𝔠) → D`. -/
abbrev BingFamily : Type u := BingBase → TwoPoint

-- LOCAL DEF: the product `D^{2^𝔠} = ∏_{f∈𝓕} D_f`, with `D_f = D`, with the product topology.
/-- Engelking 5.1.23. LOCAL DEF: the product `∏_{f∈𝓕} D_f`, where each `D_f` is `D`. -/
abbrev BingProduct : Type u := ∀ _f : BingFamily, TwoPoint

/-- Engelking 5.1.23. LOCAL DEF: the value `1` of the two-point space `D`. -/
def bingOne : TwoPoint := true

/-- Engelking 5.1.23. LOCAL DEF: the value `0` of the two-point space `D`. -/
def bingZero : TwoPoint := false

/-- Engelking 5.1.23. LOCAL DEF: the diagonal `F = △_{f∈𝓕} f : D(𝔠) → ∏_{f∈𝓕} D_f`. -/
def bingDiagonal : BingBase → BingProduct :=
  diagonalMap (X := BingBase) (Y := fun _ : BingFamily => TwoPoint) (fun f => f)

/-- Engelking 5.1.23. LOCAL DEF: the subspace `M = F(D(𝔠))` of the product. -/
abbrev bingM : Set BingProduct := Set.range bingDiagonal

-- LOCAL DEF: the indicator `f_A` of a set `A ⊆ D(𝔠)`.
open Classical in
/-- Engelking 5.1.23. LOCAL DEF: the indicator `f_A : D(𝔠) → D` of a set `A ⊆ D(𝔠)`, with `f_A(x) = 1`
for `x ∈ A` and `f_A(x) = 0` for `x ∉ A`. -/
noncomputable def bingIndicator (A : Set BingBase) : BingFamily :=
  fun x => if x ∈ A then bingOne else bingZero

/-- Engelking 5.1.23. LOCAL DEF: the open set `U = p_{f_A}^{-1}(1)` of the product. -/
def bingU (A : Set BingBase) : Set BingProduct :=
  {p | p (bingIndicator A) = bingOne}

/-- Engelking 5.1.23. LOCAL DEF: the open set `V = p_{f_A}^{-1}(0)` of the product. -/
def bingV (A : Set BingBase) : Set BingProduct :=
  {p | p (bingIndicator A) = bingZero}

-- Helper: the two values of `D` are different.
private lemma bingOne_ne_bingZero : bingOne ≠ bingZero := fun h =>
  Bool.noConfusion (show (true : Bool) = false from h)

-- Helper: the indicator of `A` takes the value `1` on `A`.
private lemma bingIndicator_of_mem {A : Set BingBase} {x : BingBase} (h : x ∈ A) :
    bingIndicator A x = bingOne := by
  unfold bingIndicator
  simp [h]

-- Helper: the indicator of `A` takes the value `0` off `A`.
private lemma bingIndicator_of_not_mem {A : Set BingBase} {x : BingBase} (h : x ∉ A) :
    bingIndicator A x = bingZero := by
  unfold bingIndicator
  simp [h]

-- Helper: evaluation at a coordinate is continuous, so its level sets over the discrete `D` are open.
private lemma isOpen_eval_eq (g : BingFamily) (c : TwoPoint) :
    IsOpen {p : BingProduct | p g = c} := by
  have h : IsOpen ((fun p : BingProduct => p g) ⁻¹' ({c} : Set TwoPoint)) :=
    IsOpen.preimage (continuous_apply g) (isOpen_discrete _)
  exact h

/-- Engelking 5.1.23 (the diagonal `F` is a homeomorphic embedding; the book cites Theorem 2.3.20). -/
theorem bingDiagonal_isEmbedding : Topology.IsEmbedding bingDiagonal := by
  have hsep : FamilySeparatesPoints (fun g : BingFamily => g) := fun x y hxy =>
    ⟨bingIndicator {x}, by
      show bingIndicator {x} x ≠ bingIndicator {x} y
      rw [bingIndicator_of_mem (mem_singleton x),
        bingIndicator_of_not_mem (fun h => hxy (mem_singleton_iff.1 h).symm)]
      exact bingOne_ne_bingZero⟩
  have hsepc : FamilySeparatesPointsAndClosedSets (fun g : BingFamily => g) := by
    intro x F hF hxF
    refine ⟨bingIndicator {x}, fun hmem => ?_⟩
    have hsub : (fun g : BingFamily => g) (bingIndicator {x}) '' F ⊆ {bingZero} := by
      rintro _ ⟨y, hy, rfl⟩
      exact mem_singleton_iff.2 (bingIndicator_of_not_mem (fun h => hxF ((mem_singleton_iff.1 h) ▸ hy)))
    have hcl := closure_minimal hsub (isClosed_discrete _)
    have h1 : bingIndicator {x} x = bingOne := bingIndicator_of_mem (mem_singleton x)
    have h2 : bingIndicator {x} x ∈ ({bingZero} : Set TwoPoint) := hcl hmem
    exact bingOne_ne_bingZero (h1.symm.trans (mem_singleton_iff.1 h2))
  exact isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets (fun g : BingFamily => g)
    (fun _ => _root_.continuous_of_discreteTopology) hsep hsepc

/-- Engelking 5.1.23 (the family `𝓕` has cardinality `2^𝔠`). -/
theorem mk_bingFamily : Cardinal.mk BingFamily = 2 ^ Cardinal.continuum.{u} := by
  have h2 : Cardinal.mk TwoPoint = 2 := Cardinal.mk_bool
  rw [Cardinal.mk_arrow, h2, mk_discreteSpace]
  simp

/-- Engelking 5.1.23 (the sets `U`, `V` built from the indicator of `A = F^{-1}(A₁)` satisfy condition (8)
for the disjoint closed subsets `A₁`, `B₁` of `M`: they are open, `A₁ ⊆ U`, `B₁ ⊆ V`, and `U ∩ V = ∅`). -/
theorem bing_sets_satisfy_eight (A₁ B₁ : Set ↥bingM) (hA₁ : IsClosed A₁) (hB₁ : IsClosed B₁)
    (hAB : Disjoint A₁ B₁) :
    IsOpen (bingU (Set.rangeFactorization bingDiagonal ⁻¹' A₁)) ∧
    IsOpen (bingV (Set.rangeFactorization bingDiagonal ⁻¹' A₁)) ∧
    Subtype.val '' A₁ ⊆ bingU (Set.rangeFactorization bingDiagonal ⁻¹' A₁) ∧
    Subtype.val '' B₁ ⊆ bingV (Set.rangeFactorization bingDiagonal ⁻¹' A₁) ∧
    bingU (Set.rangeFactorization bingDiagonal ⁻¹' A₁) ∩
      bingV (Set.rangeFactorization bingDiagonal ⁻¹' A₁) = ∅ := by
  -- the closedness hypotheses are not needed for these four facts
  have _ := hA₁
  have _ := hB₁
  -- every point of `M` is the image of some point of `D(𝔠)` under the range factorization
  have hfac : ∀ a : ↥bingM, ∃ x : BingBase, Set.rangeFactorization bingDiagonal x = a := by
    intro a
    obtain ⟨x, hx⟩ := a.2
    exact ⟨x, Subtype.ext hx⟩
  refine ⟨isOpen_eval_eq _ _, isOpen_eval_eq _ _, ?_, ?_, ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    obtain ⟨x, hx⟩ := hfac a
    subst hx
    exact bingIndicator_of_mem ha
  · rintro _ ⟨b, hb, rfl⟩
    obtain ⟨x, hx⟩ := hfac b
    subst hx
    exact bingIndicator_of_not_mem (fun hxA => disjoint_left.mp hAB hxA hb)
  · ext p
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro h1 h2
    have h1' : p (bingIndicator (Set.rangeFactorization bingDiagonal ⁻¹' A₁)) = bingOne := h1
    have h2' : p (bingIndicator (Set.rangeFactorization bingDiagonal ⁻¹' A₁)) = bingZero := h2
    exact bingOne_ne_bingZero (h1'.symm.trans h2')

/-- Engelking 5.1.23 (the space `X = D^{2^𝔠}_M` is normal, by Example 5.1.22). -/
theorem bingSpace_isNormalSpace : IsNormalSpace (ModifiedSpace BingProduct bingM) := by
  refine isNormalSpace_modifiedSpace_of_separated_closed_subsets inferInstance
    (fun A₁ B₁ hA hB hAB => ?_)
  obtain ⟨h1, h2, h3, h4, h5⟩ :=
    bing_sets_satisfy_eight A₁ B₁ hA hB (disjoint_iff_inter_eq_empty.2 hAB)
  exact ⟨_, _, h1, h2, h3, h4, h5⟩

-- Helper: a point of `M` lying in `U(\{x₀\})` (the indicator of `{x₀}` is `1` there) is `F(x₀)`.
private lemma eq_of_mem_bingU_singleton {x₀ s : BingBase} (h : bingDiagonal s ∈ bingU {x₀}) :
    s = x₀ := by
  have h' : bingIndicator {x₀} s = bingOne := h
  by_contra hne
  exact bingOne_ne_bingZero (h'.symm.trans
    (bingIndicator_of_not_mem (fun h2 => hne (mem_singleton_iff.1 h2))))

-- Auxiliary statement at an arbitrary universe; the theorem below is an instance of it.
private theorem bing_not_isCollectionwiseNormal_aux :
    ¬ IsCollectionwiseNormal (ModifiedSpace BingProduct.{v} bingM.{v}) := by
  rintro ⟨hT1, hcwn⟩
  -- the one-point subsets `{F(x)}` of `M`
  have hclosed : ∀ x : BingBase.{v},
      IsClosed ({toModifiedSpace bingM.{v} (bingDiagonal.{v} x)} : Set (ModifiedSpace BingProduct.{v} bingM.{v})) :=
    fun x => isClosed_singleton
  -- this family is discrete in `X_M`
  have hdisc : DiscreteFamily (fun x : BingBase.{v} =>
      ({toModifiedSpace bingM.{v} (bingDiagonal.{v} x)} : Set (ModifiedSpace BingProduct.{v} bingM.{v}))) := by
    intro y
    by_cases hy : (y : BingProduct.{v}) ∈ bingM.{v}
    · obtain ⟨x₀, hx₀⟩ := hy
      refine ⟨bingU.{v} {x₀}, And.intro ?_ ?_, ?_⟩
      · exact @isOpen_modified_of_isOpen BingProduct.{v} _ bingM.{v} (bingU.{v} {x₀})
          (isOpen_eval_eq (bingIndicator {x₀}) bingOne)
      · rw [← hx₀]
        exact bingIndicator_of_mem (mem_singleton x₀)
      · have hsub : ∀ s : BingBase.{v},
            (bingU.{v} {x₀} ∩ ({toModifiedSpace bingM.{v} (bingDiagonal.{v} s)} :
              Set (ModifiedSpace BingProduct.{v} bingM.{v}))).Nonempty → s = x₀ := by
          rintro s ⟨z, hz1, hz2⟩
          rw [mem_singleton_iff.1 hz2] at hz1
          exact eq_of_mem_bingU_singleton hz1
        intro s hs t ht
        rw [hsub s hs, hsub t ht]
    · refine ⟨(bingM.{v})ᶜ, And.intro (isOpen_subset_compl_modifiedTopology bingM.{v} _ subset_rfl) hy, ?_⟩
      intro s hs t ht
      exfalso
      obtain ⟨z, hz1, hz2⟩ := hs
      rw [mem_singleton_iff.1 hz2] at hz1
      exact hz1 (mem_range_self s)
  obtain ⟨V, hVo, hFV, hVdisc⟩ := hcwn BingBase.{v}
    (fun x : BingBase.{v} => ({toModifiedSpace bingM.{v} (bingDiagonal.{v} x)} :
      Set (ModifiedSpace BingProduct.{v} bingM.{v}))) hclosed hdisc
  -- the sets `V x` are pairwise disjoint: a point in two of them has a neighbourhood meeting both
  have hdisjV : ∀ x x' : BingBase.{v}, x ≠ x' → Disjoint (V x) (V x') := by
    intro x x' hne
    rw [Set.disjoint_left]
    intro z hz hz'
    obtain ⟨W, hW, hsub⟩ := hVdisc z
    exact hne (hsub ⟨z, hW.2, hz⟩ ⟨z, hW.2, hz'⟩)
  -- write each `V x` as `U x ∪ K x` with `U x` open in the product and `K x ⊆ M ᶜ`
  have hex : ∀ x : BingBase.{v}, ∃ U : Set BingProduct.{v}, IsOpen U ∧
      ∃ K : Set BingProduct.{v}, K ⊆ bingMᶜ ∧ V x = U ∪ K := fun x => hVo x
  choose U hUo K hK hVeq using hex
  have hUV : ∀ x, U x ⊆ V x := fun x => by
    rw [hVeq x]
    exact subset_union_left
  -- `F(x)` lies in `U x`, since it lies in `M` and so not in `K x`
  have hmemU : ∀ x : BingBase.{v}, bingDiagonal.{v} x ∈ U x := by
    intro x
    have h1 : toModifiedSpace bingM.{v} (bingDiagonal.{v} x) ∈ V x := hFV x (mem_singleton _)
    rw [hVeq x] at h1
    rcases h1 with h | h
    · exact h
    · exact ((hK x h) (mem_range_self x)).elim
  have hdisjU : ∀ x x' : BingBase.{v}, x ≠ x' → Disjoint (U x) (U x') :=
    fun x x' hne => (hdisjV x x' hne).mono (hUV x) (hUV x')
  -- the factors are lifted to `Type u` so that the Cardinal lemma of 2.3.18 applies; `e` undoes the lift
  have hsepU : Separable (ULift.{v} TwoPoint) := by
    have : Countable (ULift.{v} TwoPoint) := Countable.of_equiv Bool (Equiv.ulift (α := TwoPoint)).symm
    exact Engelking.separable_iff.2 inferInstance
  let e : (∀ _ : BingFamily.{v}, ULift.{v} TwoPoint) ≃ₜ BingProduct.{v} :=
    Homeomorph.piCongrRight (fun _ : BingFamily.{v} => (Homeomorph.ulift : ULift.{v} TwoPoint ≃ₜ TwoPoint))
  have hcount : Countable BingBase.{v} :=
    countable_index_of_pairwise_disjoint_nonempty_open_in_separable_pi.{v} (S := BingFamily.{v})
      (X := fun _ => ULift.{v} TwoPoint) (fun _ => hsepU) (ι := BingBase.{v})
      (fun x : BingBase.{v} => e ⁻¹' U x)
      (fun x : BingBase.{v} => (hUo x).preimage e.continuous)
      (fun x : BingBase.{v} => ⟨e.symm (bingDiagonal.{v} x), by
        simp only [mem_preimage, Homeomorph.apply_symm_apply]
        exact hmemU x⟩)
      (fun x x' hne => (hdisjU x x' hne).preimage e)
  have hle : Cardinal.mk BingBase.{v} ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.mpr hcount
  rw [mk_discreteSpace] at hle
  exact (not_le.mpr Cardinal.aleph0_lt_continuum) hle


/-- Engelking 5.1.23 (the space `X = D^{2^𝔠}_M` is not collectionwise normal). -/
theorem bingSpace_not_isCollectionwiseNormal :
    ¬ IsCollectionwiseNormal (ModifiedSpace BingProduct bingM) :=
  bing_not_isCollectionwiseNormal_aux

end Engelking

end I5_1_23

section I5_1_27

open Set Topology
namespace Engelking

universe u

/-- Chain relation on an indexed cover: `t` and `s` are linked when `B t` and `B s` meet. The
equivalence closure is the chain relation of the book, and its classes are the sets `S(V_0)`. -/
private def chainSetoid {T X : Type u} [TopologicalSpace X] (B : T → Set X) : Setoid T where
  r := Relation.ReflTransGen (fun t s => (B t ∩ B s).Nonempty)
  iseqv := by
    refine ⟨fun t => Relation.ReflTransGen.refl, fun h => ?_, fun h1 h2 => h1.trans h2⟩
    have : Std.Symm (fun t s : T => (B t ∩ B s).Nonempty) :=
      ⟨fun a b hab => by rwa [Set.inter_comm]⟩
    exact Std.Symm.symm _ _ h

/-- If every member of a family meets only finitely many members, then every chain-reachable index
set is countable (it is a countable union of finite levels). -/
private theorem countable_reachable {T X : Type*} [TopologicalSpace X] (B : T → Set X)
    (hfin : ∀ t, {s | (B t ∩ B s).Nonempty}.Finite) (t0 : T) :
    {t | Relation.ReflTransGen (fun t s => (B t ∩ B s).Nonempty) t0 t}.Countable := by
  classical
  let G : Set T → Set T := fun A => ⋃ t ∈ A, insert t {s | (B t ∩ B s).Nonempty}
  have hG : ∀ A : Set T, A.Finite → (G A).Finite := fun A hA =>
    hA.biUnion fun t _ => (hfin t).insert t
  have hlev : ∀ n : ℕ, (G^[n] {t0}).Finite := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [Function.iterate_succ_apply']; exact hG _ ih
  have key : ∀ t, Relation.ReflTransGen (fun t s => (B t ∩ B s).Nonempty) t0 t →
      ∃ n, t ∈ G^[n] {t0} := by
    intro t h
    induction h with
    | refl => exact ⟨0, rfl⟩
    | tail _ hab ih =>
      obtain ⟨n, hn⟩ := ih
      refine ⟨n + 1, ?_⟩
      rw [Function.iterate_succ_apply']
      exact mem_biUnion hn (mem_insert_of_mem _ hab)
  exact (Set.countable_iUnion fun n => (hlev n).countable).mono
    (fun t ht => mem_iUnion.2 (key t ht))

/-- Engelking 5.1.27. A locally compact paracompact space is the union of a family of pairwise
disjoint closed-and-open subspaces, each of which has the Lindelöf property. The family is indexed
by a type in the universe of `X` (decision D6). -/
theorem exists_disjoint_clopen_lindelof_cover_of_locallyCompact_paracompact
    (X : Type u) [TopologicalSpace X]
    (hlc : IsLocallyCompactSpace X) (hpc : IsParacompact X) :
    ∃ (ι : Type u) (S : ι → Set X),
      (∀ i, IsClopen (S i)) ∧
      Pairwise (fun i j => Disjoint (S i) (S j)) ∧
      (⋃ i, S i = univ) ∧
      ∀ i, IsLindelofSpace ↥(S i) := by
  obtain ⟨h2, hpar⟩ := isParacompact_iff.1 hpc
  have : T2Space X := h2
  have : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hlc
  have : NormalSpace X := inferInstance
  have : T3Space X := inferInstance
  -- Every point has an open neighbourhood with compact closure.
  have hnb : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsCompact (closure U) := by
    intro x
    obtain ⟨V, hVo, hKV, -, hVc⟩ := exists_open_between_and_isCompact_closure (X := X)
      (K := {x}) (U := univ) isCompact_singleton isOpen_univ (singleton_subset_iff.2 (mem_univ x))
    exact ⟨V, hVo, hKV (mem_singleton x), hVc⟩
  choose U hUo hxU hUc using hnb
  have hUcov : IsOpenCover U := by
    show (⋃ s, U s = univ) ∧ ∀ s, IsOpen (U s)
    exact ⟨eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, hxU x⟩, hUo⟩
  -- A locally finite open refinement by compactly-closured sets.
  obtain ⟨-, href⟩ := hpc
  obtain ⟨T, B, hBo, hBr, hBlf⟩ := href X U hUcov
  have hBop : ∀ t, IsOpen (B t) := hBo.2
  have hBcov : ⋃ t, B t = univ := hBo.1
  have hlf : LocallyFinite B := locallyFiniteFamily_iff.1 hBlf
  have hBc : ∀ t, IsCompact (closure (B t)) := fun t => by
    obtain ⟨x, hx⟩ := hBr t
    exact (hUc x).of_isClosed_subset isClosed_closure (closure_mono hx)
  have hBfin : ∀ t, {s | (B t ∩ B s).Nonempty}.Finite := by
    intro t
    refine (hlf.finite_nonempty_inter_compact (hBc t)).subset ?_
    rintro s ⟨x, hxt, hxs⟩
    exact ⟨x, hxs, subset_closure hxt⟩
  -- Each component `S(V_0)` is clopen and Lindelöf.
  have hcl : ∀ q : Quotient (chainSetoid B),
      IsClopen (⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t = q), B t) ∧
      IsLindelofSpace ↥(⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t = q), B t) := by
    intro q
    obtain ⟨t0, rfl⟩ := Quotient.exists_rep q
    have hcount : {t : T | Quotient.mk (chainSetoid B) t = Quotient.mk (chainSetoid B) t0}.Countable :=
      (countable_reachable B hBfin t0).mono fun t (ht : Quotient.mk (chainSetoid B) t =
        Quotient.mk (chainSetoid B) t0) => Quotient.exact ht.symm
    have : Countable {t : T // Quotient.mk (chainSetoid B) t = Quotient.mk (chainSetoid B) t0} :=
      hcount.to_subtype
    -- The component equals the union of closures of its members (closures stay in the component).
    have hfeq : (⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t = Quotient.mk (chainSetoid B) t0),
        B t) = ⋃ (t : {t : T // Quotient.mk (chainSetoid B) t = Quotient.mk (chainSetoid B) t0}),
          closure (B t.1) := by
      apply Set.Subset.antisymm
      · intro x hx
        obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.1 hx
        exact mem_iUnion.2 ⟨⟨t, ht⟩, subset_closure hxt⟩
      · intro x hx
        obtain ⟨⟨t, ht⟩, hxt⟩ := mem_iUnion.1 hx
        have hxs : x ∈ ⋃ s, B s := by rw [hBcov]; exact mem_univ x
        obtain ⟨s, hxs⟩ := mem_iUnion.1 hxs
        have he : Quotient.mk (chainSetoid B) s = Quotient.mk (chainSetoid B) t :=
          Quotient.sound (Relation.ReflTransGen.single (mem_closure_iff.1 hxt (B s) (hBop s) hxs))
        exact mem_iUnion₂.2 ⟨s, he.trans ht, hxs⟩
    have hlfc : LocallyFinite (fun t : T => closure (B t)) := hlf.closure
    have hclosed : IsClosed (⋃ (t : {t : T // Quotient.mk (chainSetoid B) t =
        Quotient.mk (chainSetoid B) t0}), closure (B t.1)) :=
      (hlfc.comp_injective Subtype.val_injective).isClosed_iUnion fun _ => isClosed_closure
    have hLind : IsLindelof (⋃ (t : {t : T // Quotient.mk (chainSetoid B) t =
        Quotient.mk (chainSetoid B) t0}), closure (B t.1)) :=
      isLindelof_iUnion fun t => (hBc t.1).isLindelof
    have hclosedO : IsClosed (⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t =
        Quotient.mk (chainSetoid B) t0), B t) := by
      rw [hfeq]; exact hclosed
    have hopenO : IsOpen (⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t =
        Quotient.mk (chainSetoid B) t0), B t) :=
      isOpen_iUnion fun t => isOpen_iUnion fun _ => hBop t
    have hLindO : IsLindelof (⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t =
        Quotient.mk (chainSetoid B) t0), B t) := by
      rw [hfeq]; exact hLind
    exact ⟨⟨hclosedO, hopenO⟩, isLindelofSpace_iff_mathlib.2 ⟨inferInstance,
      isLindelof_iff_lindelofSpace.1 hLindO⟩⟩
  refine ⟨Quotient (chainSetoid B),
    fun q => ⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t = q), B t, ?_, ?_, ?_, ?_⟩
  · intro q
    exact (hcl q).1
  · intro i j hij
    dsimp only
    rw [Set.disjoint_left]
    intro x hx hx'
    obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.1 hx
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx'
    have hts : (B t ∩ B s).Nonempty := ⟨x, hxt, hxs⟩
    have he : Quotient.mk (chainSetoid B) t = Quotient.mk (chainSetoid B) s :=
      Quotient.sound (Relation.ReflTransGen.single hts)
    exact hij (ht.symm.trans (he.trans hs))
  · apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ t, B t := by rw [hBcov]; exact mem_univ x
    obtain ⟨t, ht⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨Quotient.mk (chainSetoid B) t, mem_iUnion₂.2 ⟨t, rfl, ht⟩⟩
  · intro q
    exact (hcl q).2

end Engelking

end I5_1_27

section I5_1_31

open Set Topology
namespace Engelking

/-- Engelking 5.1.31. The Sorgenfrey line is paracompact. -/
theorem isParacompact_sorgenfreyLine : IsParacompact SorgenfreyLine := by
  exact isParacompact_of_isLindelofSpace isLindelofSpace_sorgenfreyLine

-- `Engelking.not_isNormalSpace_sorgenfreyLine_prod` is also declared, with the same statement, in `Engelking.Ch3.S3_8.I3_8_15`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

/-- Engelking 5.1.31. The product of two paracompact spaces need not be paracompact: there are
paracompact spaces whose Cartesian product is not paracompact. -/
theorem exists_isParacompact_prod_not_isParacompact :
    ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsParacompact X ∧ IsParacompact Y ∧ ¬ IsParacompact (X × Y) := by
  refine ⟨SorgenfreyLine, SorgenfreyLine, inferInstance, inferInstance, ?_, ?_, ?_⟩
  · exact isParacompact_of_isLindelofSpace isLindelofSpace_sorgenfreyLine
  · exact isParacompact_of_isLindelofSpace isLindelofSpace_sorgenfreyLine
  · intro h
    exact sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace (isNormalSpace_of_isParacompact h)

end Engelking

end I5_1_31

section I5_1_34

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.34. If a space is covered by a locally finite family of closed paracompact subspaces,
then the space is paracompact. No separation axiom is assumed on `X`: the Hausdorff property of `X`
follows from the hypotheses, since the map from the disjoint sum of the pieces onto `X` is perfect and the
disjoint sum is Hausdorff. -/
theorem isParacompact_of_locallyFinite_closedCover {X : Type u} [TopologicalSpace X]
    {S : Type u} (A : S → Set X) (hA : IsClosedCover A) (hlf : LocallyFiniteFamily A)
    (hpar : ∀ s, IsParacompact ↥(A s)) : IsParacompact X := by
  -- The disjoint sum of the pieces is paracompact (5.1.30).
  have hsig : IsParacompact (Σ s, ↥(A s)) :=
    isParacompact_sigma_iff (X := fun s => ↥(A s)) |>.2 hpar
  obtain ⟨hcov, hAcl⟩ := hA
  have hLF : LocallyFinite A := locallyFiniteFamily_iff.1 hlf
  -- The folding map from the sum onto `X` is continuous.
  have hcont : Continuous (fun p : (Σ s, ↥(A s)) => p.2.val) :=
    continuous_sigma fun s => continuous_subtypeVal
  -- It is a closed map: the image of a closed set is a locally finite union of closed sets.
  have hcl : ∀ C : Set (Σ s, ↥(A s)), IsClosed C →
      IsClosed ((fun p : (Σ s, ↥(A s)) => p.2.val) '' C) := by
    intro C hC
    have hEq : (fun p : (Σ s, ↥(A s)) => p.2.val) '' C
        = ⋃ s, Subtype.val '' ((fun y : ↥(A s) => (⟨s, y⟩ : Σ s, ↥(A s))) ⁻¹' C) := by
      ext x
      constructor
      · rintro ⟨⟨s, y⟩, hp, rfl⟩
        exact Set.mem_iUnion.2 ⟨s, y, hp, rfl⟩
      · intro hx
        obtain ⟨s, y, hp, rfl⟩ := Set.mem_iUnion.1 hx
        exact ⟨⟨s, y⟩, hp, rfl⟩
    rw [hEq]
    refine LocallyFinite.isClosed_iUnion (hLF.subset fun s => ?_) fun s => ?_
    · rintro _ ⟨y, _, rfl⟩
      exact y.2
    · exact (hAcl s).isClosedEmbedding_subtypeVal.isClosedMap _
        (hC.preimage continuous_sigmaMk)
  -- The folding map is surjective, since the pieces cover `X`.
  have hsurj : Function.Surjective (fun p : (Σ s, ↥(A s)) => p.2.val) := by
    intro x
    have hx : x ∈ ⋃ s, A s := hcov ▸ Set.mem_univ x
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
    exact ⟨⟨s, ⟨x, hs⟩⟩, rfl⟩
  -- A closed mapping onto `X` from a paracompact space gives paracompactness (5.1.33).
  exact isParacompact_of_isClosedMapping_surjective hsig (fun p : (Σ s, ↥(A s)) => p.2.val)
    (isClosedMapping_iff.2 ⟨hcont, fun C hC => hcl C hC⟩) hsurj

end Engelking

end I5_1_34

section I5_1_36

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.36. The product of a paracompact space with a compact space is paracompact. -/
theorem isParacompact_prod_of_isParacompact_of_isCompactSpace
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsParacompact X) (hY : IsCompactSpace Y) :
    IsParacompact (X × Y) := by
  have hX2 : T2Space X := hX.1
  have hY2 : T2Space Y := hY.1
  have hYc : CompactSpace Y := hY.2
  have : T2Space (X × Y) := inferInstance
  refine isParacompact_iff.2 ⟨inferInstance, ?_⟩
  by_cases hne : Nonempty Y
  · -- The projection `X × Y → X` along the compact factor is perfect (as in 3.7.1),
    -- and paracompactness is an inverse invariant of perfect mappings (5.1.35).
    have := hne
    have hclosed : IsClosedMapping (Prod.fst : X × Y → X) :=
      isClosedMapping_iff.2 ⟨continuous_fst, isClosedMap_fst_of_compactSpace⟩
    have hfib : ∀ x : X, IsCompact ((Prod.fst : X × Y → X) ⁻¹' {x}) := by
      intro x
      have h : ((Prod.fst : X × Y → X) ⁻¹' {x} : Set (X × Y)) = {x} ×ˢ univ := by
        ext p
        simp
      rw [h]
      exact isCompact_singleton.prod isCompact_univ
    have hperf : IsPerfectMapping (Prod.fst : X × Y → X) :=
      ⟨inferInstance, hclosed, hfib⟩
    have key := isInverseInvariantOf_isParacompact_perfectMappingClass (X × Y) X Prod.fst
      hperf continuous_fst Prod.fst_surjective hX
    exact (isParacompact_iff.1 key).2
  · -- If `Y` is empty, so is `X × Y`, which is trivially compact and hence paracompact.
    have hE : IsEmpty Y := not_nonempty_iff.1 hne
    have hEP : IsEmpty (X × Y) := inferInstance
    have : CompactSpace (X × Y) := ⟨Set.univ_eq_empty_iff.2 hEP ▸ isCompact_empty⟩
    infer_instance

end Engelking

end I5_1_36

section I5_1_38

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: the pseudometric `ρ(x,y) = sup_z |g(x,z) - g(y,z)|` built from a function `g` on `X × Y`. -/
private noncomputable def tamanoRho {X Y : Type u} (g : X × Y → ℝ) (x y : X) : ℝ :=
  ⨆ z : Y, |g (x, z) - g (y, z)|

private theorem abs_sub_le_one_of_mem {a b : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) (hb : b ∈ Icc (0 : ℝ) 1) :
    |a - b| ≤ 1 :=
  abs_sub_le_iff.2 ⟨by linarith [ha.1, ha.2, hb.1, hb.2], by linarith [ha.1, ha.2, hb.1, hb.2]⟩

private theorem abs_diff_le_tamanoRho {X Y : Type u} {g : X × Y → ℝ} (hg : ∀ p, g p ∈ Icc (0 : ℝ) 1)
    (x y : X) (w : Y) : |g (x, w) - g (y, w)| ≤ tamanoRho g x y := by
  have hb : BddAbove (Set.range fun z : Y => |g (x, z) - g (y, z)|) := by
    refine ⟨1, ?_⟩
    rintro _ ⟨z, rfl⟩
    exact abs_sub_le_one_of_mem (hg _) (hg _)
  exact le_ciSup hb w

private theorem tamanoRho_isPseudometric {X Y : Type u} {g : X × Y → ℝ}
    (hg : ∀ p, g p ∈ Icc (0 : ℝ) 1) :
    IsPseudometric (tamanoRho g) := by
  unfold IsPseudometric
  refine ⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩
  · apply le_antisymm
    · exact Real.iSup_le (fun z => by simp) le_rfl
    · exact Real.iSup_nonneg (fun z => abs_nonneg _)
  · exact Real.iSup_nonneg (fun z => abs_nonneg _)
  · unfold tamanoRho
    congr 1
    funext z
    exact abs_sub_comm _ _
  · show (⨆ w : Y, |g (x, w) - g (z, w)|) ≤ tamanoRho g x y + tamanoRho g y z
    refine Real.iSup_le (fun w => ?_)
      (add_nonneg (Real.iSup_nonneg (fun z => abs_nonneg _)) (Real.iSup_nonneg (fun z => abs_nonneg _)))
    calc |g (x, w) - g (z, w)|
        ≤ |g (x, w) - g (y, w)| + |g (y, w) - g (z, w)| := abs_sub_le _ _ _
      _ ≤ tamanoRho g x y + tamanoRho g y z :=
          add_le_add (abs_diff_le_tamanoRho hg x y w) (abs_diff_le_tamanoRho hg y z w)

/-- Uniform smallness: near `x0` the function `ρ(x0, ·)` is small on a neighbourhood. -/
private theorem tamanoRho_small {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace Y]
    {g : X × Y → ℝ} (hg : Continuous g) (x0 : X) {r : ℝ} (hr : 0 < r) :
    ∃ N : Set X, IsOpen N ∧ x0 ∈ N ∧ ∀ y ∈ N, tamanoRho g x0 y < r := by
  have h1 : Continuous fun p : X × Y => g (x0, p.2) :=
    hg.comp (continuous_const.prodMk continuous_snd)
  have h2 : Continuous fun p : X × Y => g (p.1, p.2) :=
    hg.comp (continuous_fst.prodMk continuous_snd)
  have hcont : Continuous fun p : X × Y => |g (x0, p.2) - g (p.1, p.2)| :=
    (h1.sub h2).abs
  have hev : ∀ᶠ x in 𝓝 x0, ∀ w ∈ (univ : Set Y), |g (x0, w) - g (x, w)| < r / 2 := by
    refine isCompact_univ.eventually_forall_of_forall_eventually
      (P := fun x w => |g (x0, w) - g (x, w)| < r / 2) (fun w _ => ?_)
    have h0 : |g (x0, w) - g (x0, w)| < r / 2 := by
      rw [sub_self, abs_zero]
      exact half_pos hr
    exact (hcont.tendsto (x0, w)).eventually (gt_mem_nhds h0)
  obtain ⟨N, hNs, hNo, hx0N⟩ := eventually_nhds_iff.1 hev
  refine ⟨N, hNo, hx0N, fun y hy => ?_⟩
  have hbound : tamanoRho g x0 y ≤ r / 2 :=
    Real.iSup_le (fun w => (hNs y hy w (mem_univ w)).le) (by linarith)
  linarith

/-- Engelking 5.1.38. Tamano's theorem: for a Tychonoff space `X`, the following are equivalent:
paracompactness of `X`; normality of `X × cX` for every compactification `cX` of `X`; normality of
`X × βX`; and normality of `X × cX` for some compactification `cX` of `X`. -/
theorem tfae_isParacompact_isNormalSpace_prod_compactification
    {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    List.TFAE
      [ IsParacompact X,
        ∀ K : Compactification X, IsNormalSpace (X × K.Y),
        IsNormalSpace (X × StoneCech X),
        ∃ K : Compactification X, IsNormalSpace (X × K.Y) ] := by
  have hT2 : T2Space X := by
    have := isTychonoff_iff_t35Space.1 hX
    infer_instance
  have h4 : (∃ K : Compactification X, IsNormalSpace (X × K.Y)) → IsParacompact X := by
    rintro ⟨K, hK⟩
    unfold IsParacompact
    refine ⟨hT2, fun S U hU => ?_⟩
    obtain ⟨hcov, hopen⟩ := hU
    rcases isEmpty_or_nonempty X with hXe | hXne
    · refine ⟨S, U, And.intro hcov hopen, ?_, ?_⟩
      · unfold IsRefinement
        exact fun t => ⟨t, subset_rfl⟩
      · unfold LocallyFiniteFamily
        intro x
        exact isEmptyElim x
    -- Step 1: write each `U s` as the trace of an open set `V s` of `K.Y`.
    have hV : ∀ s, ∃ V : Set K.Y, IsOpen V ∧ K.c ⁻¹' V = U s :=
      fun s => K.isEmbedding.isInducing.isOpen_iff.1 (hopen s)
    choose V hVo hVU using hV
    have hcov' : ⋃ s, U s = univ := hcov
    have hcovV : ∀ x : X, ∃ s, K.c x ∈ V s := by
      intro x
      have hx : x ∈ ⋃ s, U s := by
        rw [hcov']
        exact mem_univ x
      obtain ⟨s, hs⟩ := mem_iUnion.1 hx
      refine ⟨s, ?_⟩
      rw [← hVU s] at hs
      exact hs
    -- Step 2: the diagonal and `X × Z` are disjoint closed sets in `X × K.Y`.
    have hΔc : IsClosed {p : X × K.Y | K.c p.1 = p.2} :=
      isClosed_eq (K.isEmbedding.continuous.comp continuous_fst) continuous_snd
    have hZc : IsClosed ((univ : Set X) ×ˢ (⋃ s, V s)ᶜ) :=
      isClosed_univ.prod (isOpen_iUnion hVo).isClosed_compl
    have hdisj : Disjoint {p : X × K.Y | K.c p.1 = p.2} ((univ : Set X) ×ˢ (⋃ s, V s)ᶜ) := by
      rw [Set.disjoint_left]
      rintro ⟨x, z⟩ hxz ⟨_, hz⟩
      have hxz' : K.c x = z := hxz
      obtain ⟨s, hs⟩ := hcovV x
      exact hz (mem_iUnion.2 ⟨s, by rw [← hxz']; exact hs⟩)
    -- Step 3: Urysohn function from normality of `X × K.Y`.
    have : NormalSpace (X × K.Y) := (isNormalSpace_iff.1 hK).2
    obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isClosed hΔc hZc hdisj
    have hgc : Continuous ⇑f := f.continuous
    have hg0 : ∀ y : X, f (y, K.c y) = 0 := fun y =>
      hf0 (show (y, K.c y) ∈ {p : X × K.Y | K.c p.1 = p.2} from rfl)
    have hg1 : ∀ x : X, ∀ z : K.Y, z ∉ ⋃ s, V s → f (x, z) = 1 := fun x z hz =>
      hf1 (show (x, z) ∈ (univ : Set X) ×ˢ (⋃ s, V s)ᶜ from ⟨mem_univ x, hz⟩)
    -- Step 4: the pseudometric `ρ`, its topology is coarser than the original one.
    have hρ : IsPseudometric (tamanoRho ⇑f) := tamanoRho_isPseudometric hfI
    have hle : ∀ W : Set X, @IsOpen X (metricTopology (tamanoRho ⇑f)) W → IsOpen W := by
      intro W hW
      rw [isOpen_iff_forall_mem_open]
      intro x hx
      obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff).1 hW x hx
      obtain ⟨N, hNo, hxN, hNb⟩ := tamanoRho_small hgc x hr
      exact ⟨N, fun y hy => hball y (hNb y hy), hNo, hxN⟩
    -- Step 5: balls of radius 1/2 form an open cover in the `ρ`-topology; refine it.
    have hballs_open : ∀ (x : X) (r : ℝ),
        @IsOpen X (metricTopology (tamanoRho ⇑f)) {y | tamanoRho ⇑f x y < r} := by
      intro x r
      rw [isOpen_metricTopology_iff]
      intro y hy
      have hy' : tamanoRho ⇑f x y < r := hy
      refine ⟨r - tamanoRho ⇑f x y, by linarith, fun z hz => ?_⟩
      have htri := hρ.2.2.2 x y z
      have hz' : tamanoRho ⇑f y z < r - tamanoRho ⇑f x y := hz
      show tamanoRho ⇑f x z < r
      linarith
    have hcovball : ⋃ x : X, {y | tamanoRho ⇑f x y < 1 / 2} = univ := by
      apply Set.eq_univ_of_forall
      intro y
      refine mem_iUnion.2 ⟨y, ?_⟩
      show tamanoRho ⇑f y y < 1 / 2
      rw [hρ.1 y]
      norm_num
    obtain ⟨T, W, hWc, hWref, hWlf, -⟩ :=
      @exists_openRefinement_locallyFinite_isSigmaDiscrete X (metricTopology (tamanoRho ⇑f))
        (tamanoRho ⇑f) hρ rfl X (fun x => {y | tamanoRho ⇑f x y < 1 / 2})
        (by
          unfold IsOpenCover IsCover
          exact And.intro hcovball (fun x => hballs_open x _))
    obtain ⟨hWcov, hWop⟩ := hWc
    have hWref' : ∀ t, ∃ x : X, W t ⊆ {y | tamanoRho ⇑f x y < 1 / 2} := hWref
    choose xt hxt using hWref'
    have hWopen2 : ∀ t, IsOpen (W t) := fun t => hle (W t) (hWop t)
    have hWlf2 : ∀ x : X, ∃ N : Set X, IsOpen N ∧ x ∈ N ∧ {t | (N ∩ W t).Nonempty}.Finite := by
      intro x
      unfold LocallyFiniteFamily at hWlf
      obtain ⟨N, hNn, hfin⟩ := hWlf x
      exact ⟨N, hle N hNn.1, hNn.2, hfin⟩
    -- Step 6: closures of `W t` in `cX` miss `Z`, hence lie in finitely many `V s`.
    have hclos : ∀ t : T, closure (K.c '' W t) ⊆ ⋃ s, V s := by
      intro t
      have hsub : K.c '' W t ⊆ {z : K.Y | f (xt t, z) ≤ 1 / 2} := by
        rintro _ ⟨y, hy, rfl⟩
        have h1 : tamanoRho ⇑f (xt t) y < 1 / 2 := hxt t hy
        have h2 : f (xt t, K.c y) ≤ tamanoRho ⇑f (xt t) y := by
          have := abs_diff_le_tamanoRho hfI (xt t) y (K.c y)
          rw [hg0 y, sub_zero] at this
          exact le_trans (le_abs_self _) this
        show f (xt t, K.c y) ≤ 1 / 2
        linarith
      have hcl : IsClosed {z : K.Y | f (xt t, z) ≤ 1 / 2} :=
        isClosed_le (hgc.comp (continuous_const.prodMk continuous_id)) continuous_const
      have hsub' := closure_minimal hsub hcl
      intro z hz
      by_contra hne
      have h4' : f (xt t, z) ≤ 1 / 2 := hsub' hz
      rw [hg1 (xt t) z hne] at h4'
      norm_num at h4'
    have hfinS : ∀ t : T, ∃ F : Finset S, closure (K.c '' W t) ⊆ ⋃ s ∈ F, V s := fun t =>
      (isClosed_closure.isCompact).elim_finite_subcover V hVo (hclos t)
    choose F hF using hfinS
    -- Step 7: the cover `{W t ∩ U s : s ∈ F t}`.
    refine ⟨Σ t : T, ↥(F t), fun p => W p.1 ∩ U p.2.1, ?_, ?_, ?_⟩
    · unfold IsOpenCover IsCover
      refine ⟨?_, fun p => (hWopen2 p.1).inter (hopen p.2.1)⟩
      apply Set.eq_univ_of_forall
      intro x
      have hx : x ∈ ⋃ t, W t := by
        have hw : ⋃ t, W t = univ := hWcov
        rw [hw]
        exact mem_univ x
      obtain ⟨t, ht⟩ := mem_iUnion.1 hx
      have hcx : K.c x ∈ closure (K.c '' W t) := subset_closure ⟨x, ht, rfl⟩
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 (hF t hcx)
      have hxU : x ∈ U s := by
        rw [← hVU s]
        exact hxs
      exact mem_iUnion.2 ⟨⟨t, ⟨s, hs⟩⟩, ⟨ht, hxU⟩⟩
    · unfold IsRefinement
      intro p
      exact ⟨p.2.1, Set.inter_subset_right⟩
    · unfold LocallyFiniteFamily
      intro x
      obtain ⟨N, hNo, hxN, hfinN⟩ := hWlf2 x
      refine ⟨N, And.intro hNo hxN, ?_⟩
      refine Set.Finite.subset
        (Set.Finite.biUnion hfinN (fun t _ => Set.Finite.image (Sigma.mk t) (Set.toFinite (Set.univ : Set ↥(F t))))) ?_
      rintro ⟨t, s⟩ ⟨y, hy1, hy2⟩
      have hT0 : (N ∩ W t).Nonempty := ⟨y, hy1, hy2.1⟩
      exact mem_iUnion₂.2 ⟨t, hT0, s, mem_univ _, rfl⟩
  tfae_have 1 → 2 := fun hP K =>
    isNormalSpace_of_isParacompact (isParacompact_prod_of_isParacompact_of_isCompactSpace hP K.isCompactSpace_Y)
  tfae_have 2 → 3 := fun h => h (betaCompactification X hX)
  tfae_have 3 → 4 := fun h => ⟨betaCompactification X hX, h⟩
  tfae_have 4 → 1 := h4
  tfae_finish

end Engelking

end I5_1_38

section I5_1_39

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: the map `x ↦ (x, y₀)` is a closed embedding when the second factor is `T₁`. -/
private theorem isClosedEmbedding_pair_39 {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space Y] (y0 : Y) : IsClosedEmbedding (fun x : X => (x, y0)) := by
  have hemb : IsEmbedding (fun x : X => (x, y0)) :=
    Function.LeftInverse.isEmbedding (f := Prod.fst) (g := fun x : X => (x, y0))
      (fun _ => rfl) continuous_fst (continuous_id.prodMk continuous_const)
  refine ⟨hemb, ?_⟩
  have hr : Set.range (fun x : X => (x, y0)) = univ ×ˢ {y0} := by
    ext ⟨a, b⟩
    simp only [Set.mem_range, Prod.mk.injEq, Set.mem_prod, Set.mem_univ, Set.mem_singleton_iff,
      true_and]
    constructor
    · rintro ⟨x, rfl, rfl⟩
      exact rfl
    · rintro rfl
      exact ⟨a, rfl, rfl⟩
  rw [hr]
  exact isClosed_univ.prod isClosed_singleton

/-- Auxiliary: if `X × Y` is normal and `Y` is `T₁`, then `X` is normal. -/
private theorem isNormalSpace_left_of_prod_39 {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [T1Space Y] (hN : IsNormalSpace (X × Y)) (y0 : Y) : IsNormalSpace X := by
  have : T1Space (X × Y) := (isNormalSpace_iff.1 hN).1
  have : NormalSpace (X × Y) := (isNormalSpace_iff.1 hN).2
  exact isNormalSpace_iff.2
    ⟨(isClosedEmbedding_pair_39 (X := X) y0).isEmbedding.t1Space,
      (isClosedEmbedding_pair_39 (X := X) y0).normalSpace⟩

/-- Auxiliary: a discrete space has weight equal to its cardinality. -/
private theorem weight_of_discrete_39 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    weight X = Cardinal.mk X := by
  apply le_antisymm
  · have hB : IsBase (Set.range fun x : X => ({x} : Set X)) := by
      refine ⟨?_, fun V _ _ => ⟨(fun x => ({x} : Set X)) '' V, ?_, ?_⟩⟩
      · rintro _ ⟨x, rfl⟩
        exact isOpen_discrete _
      · rintro _ ⟨x, _, rfl⟩
        exact ⟨x, rfl⟩
      · ext y
        simp
    exact (weight_le_mk hB).trans Cardinal.mk_range_le
  · obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
    have hsing : ∀ x : X, ({x} : Set X) ∈ B := by
      intro x
      obtain ⟨A, hAB, hA⟩ := hB.2 {x} (isOpen_discrete _) (Set.singleton_nonempty x)
      have hxA : x ∈ ⋃₀ A := by
        rw [← hA]
        exact Set.mem_singleton x
      obtain ⟨S, hS, hxS⟩ := Set.mem_sUnion.1 hxA
      have hS1 : S ⊆ {x} := by
        have := Set.subset_sUnion_of_mem hS
        rwa [← hA] at this
      have hSx : S = {x} := Set.Subset.antisymm hS1 (Set.singleton_subset_iff.2 hxS)
      have hmem : S ∈ B := hAB hS
      rw [hSx] at hmem
      exact hmem
    have hinj : Function.Injective (fun x : X => (⟨{x}, hsing x⟩ : B)) := by
      intro x y hxy
      have := congrArg Subtype.val hxy
      exact Set.singleton_injective this
    calc Cardinal.mk X ≤ Cardinal.mk B := Cardinal.mk_le_of_injective hinj
      _ = weight X := hcard

/-- Auxiliary: a nonempty space has nonzero weight. -/
private theorem weight_ne_zero_of_nonempty_39 (X : Type u) [TopologicalSpace X] [Nonempty X] :
    weight X ≠ 0 := by
  intro h0
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  rw [h0] at hcard
  have hBe : IsEmpty B := Cardinal.mk_eq_zero_iff.1 hcard
  have hBe' : B = ∅ := Set.isEmpty_coe_sort.1 hBe
  obtain ⟨A, hAB, hA⟩ := hB.2 univ isOpen_univ Set.univ_nonempty
  have hA0 : A = ∅ := Set.subset_empty_iff.1 (hBe' ▸ hAB)
  obtain ⟨x⟩ := ‹Nonempty X›
  have hx : x ∈ (⋃₀ A : Set X) := by
    rw [← hA]
    trivial
  rw [hA0] at hx
  simp at hx

/-- Auxiliary: a `T₁` space of finite weight is finite. -/
private theorem finite_of_weight_lt_aleph0_39 (X : Type u) [TopologicalSpace X] [T1Space X]
    (h : weight X < Cardinal.aleph0) : Finite X := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  have hBfin : Finite B := Cardinal.lt_aleph0_iff_finite.1 (hcard ▸ h)
  let φ : X → Set B := fun x => {U : B | x ∈ (U : Set X)}
  have hinj : Function.Injective φ := by
    intro x y hxy
    by_contra hne
    have hxc : x ∈ ({y}ᶜ : Set X) := fun hx => hne (Set.mem_singleton_iff.1 hx)
    obtain ⟨U, hUB, hxU, hUsub⟩ :=
      (isBase_iff_forall_isNbhd.1 hB).2 x {y}ᶜ ⟨isOpen_compl_singleton, hxc⟩
    have h2 : (⟨U, hUB⟩ : B) ∈ φ y := by
      rw [← hxy]
      exact hxU
    exact hUsub h2 (Set.mem_singleton y)
  exact Finite.of_injective φ hinj

/-- Auxiliary: a finite `T₁` space is paracompact (it is discrete and compact). -/
private theorem isParacompact_of_t1_finite_weight_39 (X : Type u) [TopologicalSpace X]
    [T1Space X] (h : weight X < Cardinal.aleph0) : IsParacompact X := by
  have : Finite X := finite_of_weight_lt_aleph0_39 X h
  have : DiscreteTopology X := inferInstance
  exact isParacompact_iff.2 ⟨inferInstance, inferInstance⟩

/-- Auxiliary: if `X × Y` is normal for every compact `Y` of weight at most `w(X)`, and `w(X)` is
finite, then `X` is paracompact. The witness is a discrete space of cardinality `w(X)`. -/
private theorem isParacompact_of_finite_weight_of_normal_39 (X : Type u) [TopologicalSpace X]
    (h : ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → weight Y ≤ weight X →
      IsNormalSpace (X × Y)) (hfin : weight X < Cardinal.aleph0) : IsParacompact X := by
  rcases isEmpty_or_nonempty X with hE | hne
  · exact isParacompact_iff.2 ⟨inferInstance, inferInstance⟩
  · have : Nonempty X := hne
    let : TopologicalSpace (weight X).out := ⊥
    have : DiscreteTopology (weight X).out := ⟨rfl⟩
    have : Finite (weight X).out :=
      Cardinal.lt_aleph0_iff_finite.1 (by rw [Cardinal.mk_out]; exact hfin)
    have hw : weight (weight X).out ≤ weight X := by
      rw [weight_of_discrete_39, Cardinal.mk_out]
    have hcompY : IsCompactSpace (weight X).out := ⟨inferInstance, inferInstance⟩
    have hN := h (weight X).out hcompY hw
    have : Nonempty (weight X).out :=
      Cardinal.mk_ne_zero_iff.1 (by rw [Cardinal.mk_out]; exact weight_ne_zero_of_nonempty_39 X)
    have hNX : IsNormalSpace X :=
      isNormalSpace_left_of_prod_39 hN (Classical.arbitrary _)
    have : T1Space X := hNX.1
    exact isParacompact_of_t1_finite_weight_39 X hfin

/-- Auxiliary: if `X × I^{w(X)}` is normal, then `X` is paracompact (Tychonoff case via 5.1.38). -/
private theorem isParacompact_of_normal_cube_39 (X : Type u) [TopologicalSpace X]
    (hN : IsNormalSpace (X × TychonoffCube (weight X))) : IsParacompact X := by
  by_cases hfin : weight X < Cardinal.aleph0
  · have hNX : IsNormalSpace X := isNormalSpace_left_of_prod_39 hN (fun _ => (0 : unitInterval))
    have : T1Space X := hNX.1
    exact isParacompact_of_t1_finite_weight_39 X hfin
  · have hm : Cardinal.aleph0 ≤ weight X := not_lt.1 hfin
    have hNX : IsNormalSpace X := isNormalSpace_left_of_prod_39 hN (fun _ => (0 : unitInterval))
    have hX : IsTychonoff X := by
      have : T4Space X := isNormalSpace_iff_t4Space.1 hNX
      exact isTychonoff_iff_t35Space.2 inferInstance
    obtain ⟨K, hwK⟩ := exists_compactification_weight_eq X hX
    have hKT : IsTychonoff K.Y := by
      have : T4Space K.Y := inferInstance
      exact isTychonoff_iff_t35Space.2 inferInstance
    obtain ⟨f, hf⟩ := isEmbeddableIn_tychonoffCube (weight X) hm K.Y ⟨hKT, hwK⟩
    have hclosed : IsClosed (Set.range f) := (isCompact_range hf.continuous).isClosed
    have hEmb : IsEmbedding (Prod.map (id : X → X) f) := IsEmbedding.prodMap IsEmbedding.id hf
    have hrange : IsClosed (Set.range (Prod.map (id : X → X) f)) := by
      rw [Set.range_prodMap, Set.range_id]
      exact isClosed_univ.prod hclosed
    have : NormalSpace (X × TychonoffCube (weight X)) := (isNormalSpace_iff.1 hN).2
    have hNK : NormalSpace (X × K.Y) :=
      (IsClosedEmbedding.mk hEmb hrange).normalSpace
    have hK : IsNormalSpace (X × K.Y) := by
      have : T1Space X := hNX.1
      exact isNormalSpace_iff.2 ⟨inferInstance, hNK⟩
    have htf := tfae_isParacompact_isNormalSpace_prod_compactification hX
    have hiff : (∃ K' : Compactification X, IsNormalSpace (X × K'.Y)) ↔ IsParacompact X :=
      htf.out 4 1
    exact hiff.1 ⟨K, hK⟩

/-- Engelking 5.1.39. For a topological space `X`, the following are equivalent: `X` is paracompact;
for every compact space `Y`, the product `X × Y` is normal; the same for compact `Y` with
`w(Y) ≤ w(X)`; and the product `X × I^{w(X)}` is normal, where `I^{w(X)}` is the Tychonoff cube of
weight `w(X)`. -/
theorem isParacompact_tfae (X : Type u) [TopologicalSpace X] :
    List.TFAE
      [ IsParacompact X,
        ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → IsNormalSpace (X × Y),
        ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → weight Y ≤ weight X →
          IsNormalSpace (X × Y),
        IsNormalSpace (X × TychonoffCube (weight X)) ] := by
  tfae_have 1 → 2 := fun hP Y _ hY =>
    isNormalSpace_of_isParacompact (isParacompact_prod_of_isParacompact_of_isCompactSpace hP hY)
  tfae_have 2 → 3 := fun h Y _ hY _ => h Y hY
  tfae_have 3 → 4 := fun h => by
    by_cases hfin : weight X < Cardinal.aleph0
    · have hP := isParacompact_of_finite_weight_of_normal_39 X h hfin
      exact isNormalSpace_of_isParacompact
        (isParacompact_prod_of_isParacompact_of_isCompactSpace hP ⟨inferInstance, inferInstance⟩)
    · have hm : Cardinal.aleph0 ≤ weight X := not_lt.1 hfin
      exact h (TychonoffCube (weight X)) ⟨inferInstance, inferInstance⟩ (weight_tychonoffCube _ hm).le
  tfae_have 4 → 1 := isParacompact_of_normal_cube_39 X
  tfae_finish

end Engelking

end I5_1_39

section I5_1_40

open Set Topology
namespace Engelking

/-! Helpers. `W₀` is dense in `W`: every nonempty open set of `W` contains a point of `W₀`.
The argument is copied from the book's density remark for `W₀ ⊆ W` (3.1.27). -/

private lemma i5140_lt_iff {x y : OrdinalW} : x < y ↔ x.1 < y.1 := Iff.rfl

private lemma i5140_le_iff {x y : OrdinalW} : x ≤ y ↔ x.1 ≤ y.1 := Iff.rfl

/-- If `c ≠ 0` lies in an open set `O`, then some `y < c` satisfies `(y, c] ⊆ O`. -/
private lemma i5140_exists_Ioc_subset {c : OrdinalW} (hc : c ≠ ordinalWZero) {O : Set OrdinalW}
    (hO : IsOpen O) (hcO : c ∈ O) :
    ∃ y : OrdinalW, y < c ∧ {z : OrdinalW | y < z ∧ z ≤ c} ⊆ O := by
  obtain ⟨V, hVB, hcV, hVO⟩ :=
    (isBase_iff_forall_isNbhd.1 ordinalWBase_isBase).2 c O (show IsOpen O ∧ c ∈ O from ⟨hO, hcO⟩)
  rcases hVB with ⟨y, x, hyx, hV⟩ | hV
  · rw [hV] at hcV hVO
    obtain ⟨hyc, hcx⟩ := hcV
    exact ⟨y, hyc, fun z hz => hVO ⟨hz.1, hz.2.trans hcx⟩⟩
  · rw [Set.mem_singleton_iff] at hV
    rw [hV, Set.mem_singleton_iff] at hcV
    exact absurd hcV hc

private lemma i5140_ow0_dense : Dense (ordinalW0 : Set OrdinalW) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨c, hcU⟩
  by_cases h : c.1 = Ordinal.omega 1
  · have hc0 : c ≠ ordinalWZero := by
      intro h0
      have h1 := congrArg Subtype.val h0
      exact (Ordinal.omega_pos 1).ne' (h.symm.trans h1)
    obtain ⟨y, hyc, hsub⟩ := i5140_exists_Ioc_subset hc0 hU hcU
    have hyω : y.1 < Ordinal.omega 1 := by
      have := i5140_lt_iff.1 hyc
      rwa [h] at this
    have hzlt : Order.succ y.1 < Ordinal.omega 1 := (Cardinal.isSuccLimit_omega 1).succ_lt hyω
    refine ⟨⟨Order.succ y.1, Set.mem_Iic.2 hzlt.le⟩, hsub ⟨?_, ?_⟩, ne_of_lt hzlt⟩
    · exact i5140_lt_iff.2 (Order.lt_succ _)
    · refine i5140_le_iff.2 ?_
      show Order.succ y.1 ≤ c.1
      rw [h]
      exact hzlt.le
  · exact ⟨c, hcU, h⟩

/-- The compactification `W` of `W₀`, given by the inclusion. -/
private noncomputable def i5140_compactification : Compactification ↥ordinalW0 where
  Y := OrdinalW
  c := Subtype.val
  isEmbedding := Topology.IsEmbedding.subtypeVal
  t2 := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).1
  compact := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).2
  dense := by
    rw [DenseRange, Subtype.range_val]
    exact i5140_ow0_dense

/-- `W₀` is Tychonoff, since it is normal and `T₁`. -/
private lemma i5140_ow0_isTychonoff : IsTychonoff ↥ordinalW0 := by
  have _h4 : T4Space ↥ordinalW0 := isNormalSpace_iff_t4Space.1 ordinalW0_isNormal
  exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 5.1.40. The ordinal space `W` is a compactification of `W₀`: `W` is compact and
`W₀` is a dense subspace of it. -/
theorem ordinalW_isCompactSpace_and_ordinalW0_dense :
    IsCompactSpace OrdinalW ∧ Dense (ordinalW0 : Set OrdinalW) :=
  ⟨ordinalW_isCompactSpace, i5140_ow0_dense⟩

/-- Engelking 5.1.40. The product `W₀ × W` is countably compact (the book cites Corollary 3.10.14). -/
theorem ordinalW0_prod_ordinalW_isCountablyCompactSpace :
    IsCountablyCompactSpace (↥ordinalW0 × OrdinalW) :=
  isCountablyCompactSpace_prod_of_isCountablyCompactSpace_isCompactSpace
    ordinalW0_isCountablyCompact ordinalW_isCompactSpace

/-- Engelking 5.1.40. The product `W₀ × W` is not normal. -/
theorem ordinalW0_prod_ordinalW_not_isNormalSpace :
    ¬ IsNormalSpace (↥ordinalW0 × OrdinalW) := by
  intro hN
  have htfae := tfae_isParacompact_isNormalSpace_prod_compactification i5140_ow0_isTychonoff
  have h14 : IsParacompact ↥ordinalW0 ↔
      ∃ K : Compactification ↥ordinalW0, IsNormalSpace (↥ordinalW0 × K.Y) := htfae.out 1 4
  exact ordinalW0_not_isParacompact (h14.2 ⟨i5140_compactification, hN⟩)

/-! Helpers for the quotient `X/A` (identifying a set `A` to a point) and for the sequential
compactness of `W₀ × W`. The space `W₀ × W` is sequentially compact: every sequence has a monotone
subsequence in each coordinate, and a nondecreasing sequence converges to its supremum. -/

open Filter

private lemma i5140_isQuot {X : Type*} [TopologicalSpace X] (A : Set X) :
    Topology.IsQuotientMap (Quotient.mk (collapseSetoid A)) :=
  isQuotientMap_quotient_mk'

private lemma i5140_quot_cont {X : Type*} [TopologicalSpace X] (A : Set X) :
    Continuous (Quotient.mk (collapseSetoid A)) :=
  continuous_quotient_mk'

private lemma i5140_mk_eq_iff {X : Type*} {A : Set X} {x y : X} :
    Quotient.mk (collapseSetoid A) x = Quotient.mk (collapseSetoid A) y ↔
      x = y ∨ (x ∈ A ∧ y ∈ A) :=
  ⟨fun h => collapseSetoid_rel.1 (Quotient.exact h),
    fun h => Quotient.sound (collapseSetoid_rel.2 h)⟩

private lemma i5140_isOpen_image {X : Type*} [TopologicalSpace X] {A U : Set X} (hU : IsOpen U)
    (h : A ⊆ U ∨ Disjoint U A) : IsOpen (Quotient.mk (collapseSetoid A) '' U) := by
  refine (i5140_isQuot A).isOpen_preimage.1 ?_
  have hpre : Quotient.mk (collapseSetoid A) ⁻¹' (Quotient.mk (collapseSetoid A) '' U) = U := by
    ext z
    constructor
    · rintro ⟨u, hu, huz⟩
      rcases i5140_mk_eq_iff.1 huz with rfl | ⟨huA, hzA⟩
      · exact hu
      · rcases h with hAU | hdis
        · exact hAU hzA
        · exact absurd huA (Set.disjoint_left.1 hdis hu)
    · intro hz
      exact ⟨z, hz, rfl⟩
  rw [hpre]
  exact hU

private lemma i5140_disjoint_image {X : Type*} {A U V : Set X} (hUV : Disjoint U V)
    (h : ∀ u ∈ U, ∀ v ∈ V, u ∈ A → v ∈ A → False) :
    Disjoint (Quotient.mk (collapseSetoid A) '' U) (Quotient.mk (collapseSetoid A) '' V) := by
  rw [Set.disjoint_left]
  rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, huv⟩
  rcases i5140_mk_eq_iff.1 huv with rfl | ⟨hvA, huA⟩
  · exact Set.disjoint_left.1 hUV hu hv
  · exact h u hu v hv huA hvA

private lemma i5140_sep_point {X : Type*} [TopologicalSpace X] [RegularSpace X] {F : Set X}
    {a : X} (hF : IsClosed F) (ha : a ∉ F) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ a ∈ U ∧ F ⊆ V ∧ Disjoint U V := by
  obtain ⟨s, hs, t, ht, hdisj⟩ := Filter.disjoint_iff.1 (RegularSpace.regular hF ha)
  obtain ⟨U0, hU0t, hU0o, ha0⟩ := mem_nhds_iff.1 ht
  exact ⟨U0, interior s, hU0o, isOpen_interior, ha0, subset_interior_iff_mem_nhdsSet.2 hs,
    Disjoint.mono hU0t interior_subset hdisj.symm⟩

private lemma i5140_key {X : Type*} [TopologicalSpace X] [T3Space X] {A : Set X}
    (hA : IsClosed A) {y : X} (hy : y ∉ A) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ y ∈ V ∧ Disjoint U V := by
  obtain ⟨W1, W2, hW1, hW2, hyW1, hAW2, hdis⟩ := i5140_sep_point hA hy
  exact ⟨W2, W1, hW2, hW1, hAW2, hyW1, hdis.symm⟩

private lemma i5140_t2_mixed {X : Type*} [TopologicalSpace X] [T3Space X] {A : Set X}
    (hA : IsClosed A) {x y : X} (hx : x ∈ A) (hy : y ∉ A) :
    ∃ u v : Set (collapseSpace A), IsOpen u ∧ IsOpen v ∧
      Quotient.mk (collapseSetoid A) x ∈ u ∧ Quotient.mk (collapseSetoid A) y ∈ v ∧
        Disjoint u v := by
  obtain ⟨U, V, hU, hV, hAU, hyV, hUV⟩ := i5140_key hA hy
  have hVA : Disjoint V A := Disjoint.mono_right hAU hUV.symm
  exact ⟨Quotient.mk (collapseSetoid A) '' U, Quotient.mk (collapseSetoid A) '' V,
    i5140_isOpen_image hU (Or.inl hAU), i5140_isOpen_image hV (Or.inr hVA),
    Set.mem_image_of_mem _ (hAU hx), Set.mem_image_of_mem _ hyV,
    i5140_disjoint_image hUV (fun u _ v hv _ hvA => Set.disjoint_left.1 hVA hv hvA)⟩

private lemma i5140_collapse_t2 {X : Type*} [TopologicalSpace X] [T3Space X] {A : Set X}
    (hA : IsClosed A) : T2Space (collapseSpace A) := by
  constructor
  rintro p p' hne
  obtain ⟨x, rfl⟩ := Quotient.exists_rep p
  obtain ⟨y, rfl⟩ := Quotient.exists_rep p'
  have hxy : x ≠ y := by
    rintro rfl
    exact hne rfl
  by_cases hx : x ∈ A <;> by_cases hy : y ∈ A
  · exact absurd (i5140_mk_eq_iff.2 (Or.inr ⟨hx, hy⟩)) hne
  · exact i5140_t2_mixed hA hx hy
  · obtain ⟨u, v, hu, hv, hyu, hxv, hd⟩ := i5140_t2_mixed hA hy hx
    exact ⟨v, u, hv, hu, hxv, hyu, hd.symm⟩
  · obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := T2Space.t2 hxy
    refine ⟨Quotient.mk (collapseSetoid A) '' (U ∩ Aᶜ), Quotient.mk (collapseSetoid A) '' (V ∩ Aᶜ),
      i5140_isOpen_image (hU.inter hA.isOpen_compl)
        (Or.inr (Set.disjoint_left.2 fun z hz hzA => hz.2 hzA)),
      i5140_isOpen_image (hV.inter hA.isOpen_compl)
        (Or.inr (Set.disjoint_left.2 fun z hz hzA => hz.2 hzA)),
      Set.mem_image_of_mem _ ⟨hxU, hx⟩, Set.mem_image_of_mem _ ⟨hyV, hy⟩,
      i5140_disjoint_image (hUV.mono Set.inter_subset_left Set.inter_subset_left)
        (fun u hu _ _ huA _ => hu.2 huA)⟩

private lemma i5140_T3_prod : T3Space (↥ordinalW0 × OrdinalW) := by
  have : T4Space ↥ordinalW0 := isNormalSpace_iff_t4Space.1 ordinalW0_isNormal
  have : CompactSpace OrdinalW := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).2
  have : T2Space OrdinalW := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).1
  infer_instance

private lemma i5140_exists_nonsep_pair :
    ∃ A B : Set (↥ordinalW0 × OrdinalW), IsClosed A ∧ IsClosed B ∧ A ∩ B = ∅ ∧
      ¬ ∃ U V : Set (↥ordinalW0 × OrdinalW),
        IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  have := i5140_T3_prod
  by_contra hcon
  apply ordinalW0_prod_ordinalW_not_isNormalSpace
  unfold IsNormalSpace
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  by_contra hno
  exact hcon ⟨A, B, hA, hB, hAB, hno⟩

/-- Monotone (in the ordinal order) subsequences exist for every sequence in `W`. -/
private lemma i5140_exists_mono_subseq (f : ℕ → OrdinalW) :
    ∃ g : ℕ → ℕ, StrictMono g ∧ Monotone (fun n => f (g n)) := by
  obtain ⟨g, hg⟩ := exists_increasing_or_nonincreasing_subseq
    (fun a b : Ordinal => a ≤ b) (fun n => (f n).1)
  refine ⟨g, g.strictMono, ?_⟩
  rcases hg with hinc | hdec
  · intro m n hmn
    rcases hmn.eq_or_lt with h | h
    · subst h
      exact le_rfl
    · exact i5140_le_iff.2 (hinc m n h)
  · exfalso
    refine not_strictAnti_of_wellFoundedLT (fun n => (f (g n)).1) ?_
    intro m n hmn
    exact not_le.1 (hdec m n hmn)

private lemma i5140_bdd_range (f : ℕ → OrdinalW) : BddAbove (Set.range fun n => (f n).1) :=
  ⟨Ordinal.omega 1, by
    rintro _ ⟨n, rfl⟩
    exact Set.mem_Iic.1 (f n).2⟩

/-- The supremum of a sequence in `W`. -/
private noncomputable def i5140_sup (f : ℕ → OrdinalW) : OrdinalW :=
  ⟨⨆ n, (f n).1, Set.mem_Iic.2 (ciSup_le fun n => Set.mem_Iic.1 (f n).2)⟩

/-- A nondecreasing sequence in `W` converges to its supremum. -/
private lemma i5140_mono_tendsto {f : ℕ → OrdinalW} (hf : Monotone f) :
    Tendsto f atTop (𝓝 (i5140_sup f)) := by
  have hle : ∀ n, f n ≤ i5140_sup f := fun n => i5140_le_iff.2 (le_ciSup (i5140_bdd_range f) n)
  rw [tendsto_nhds]
  intro s hs hσ
  obtain ⟨V, hVB, hσV, hVs⟩ :=
    (isBase_iff_forall_isNbhd.1 ordinalWBase_isBase).2 (i5140_sup f) s ⟨hs, hσ⟩
  rcases hVB with ⟨y, x, _, hV⟩ | hV
  · subst hV
    obtain ⟨hyσ, hσx⟩ := hσV
    have hyσ' : y.1 < ⨆ n, (f n).1 := i5140_lt_iff.1 hyσ
    obtain ⟨N, hN⟩ := exists_lt_of_lt_ciSup hyσ'
    refine Filter.eventually_atTop.2 ⟨N, fun n hn => hVs ⟨?_, ?_⟩⟩
    · exact i5140_lt_iff.2 (lt_of_lt_of_le hN (i5140_le_iff.1 (hf hn)))
    · exact (hle n).trans hσx
  · subst hV
    have hσ0 : i5140_sup f = ordinalWZero := hσV
    refine Filter.Eventually.of_forall fun n => hVs ?_
    have h1 : f n ≤ ordinalWZero := hσ0 ▸ hle n
    exact Set.mem_singleton_iff.2 (le_antisymm h1 (i5140_le_iff.2 zero_le))

private lemma i5140_W_subseq (f : ℕ → OrdinalW) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ σ : OrdinalW, Tendsto (fun n => f (φ n)) atTop (𝓝 σ) := by
  obtain ⟨g, hg, hmono⟩ := i5140_exists_mono_subseq f
  exact ⟨g, hg, _, i5140_mono_tendsto hmono⟩

private lemma i5140_W0_subseq (x : ℕ → ↥ordinalW0) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ a : ↥ordinalW0, Tendsto (fun n => x (φ n)) atTop (𝓝 a) := by
  obtain ⟨g, hg, hmono⟩ := i5140_exists_mono_subseq (fun n => ((x n : ↥ordinalW0) : OrdinalW))
  have hlt : (⨆ n, ((x (g n) : ↥ordinalW0) : OrdinalW).1) < Ordinal.omega 1 :=
    Ordinal.iSup_lt_omega_one (f := fun n => ((x (g n) : ↥ordinalW0) : OrdinalW).1)
      fun n => lt_of_le_of_ne (Set.mem_Iic.1 ((x (g n) : ↥ordinalW0) : OrdinalW).2) (x (g n)).2
  refine ⟨g, hg, ⟨i5140_sup (fun n => ((x (g n) : ↥ordinalW0) : OrdinalW)), ne_of_lt hlt⟩, ?_⟩
  exact tendsto_subtype_rng.2 (i5140_mono_tendsto hmono)

private lemma i5140_seqCompact_prod : SeqCompactSpace (↥ordinalW0 × OrdinalW) := by
  refine isSeqCompact_univ_iff.1 ?_
  intro x _
  obtain ⟨φ1, hφ1, a, ha⟩ := i5140_W0_subseq (fun n => (x n).1)
  obtain ⟨φ2, hφ2, b, hb⟩ := i5140_W_subseq (fun n => (x (φ1 n)).2)
  refine ⟨(a, b), Set.mem_univ _, φ1 ∘ φ2, hφ1.comp hφ2, ?_⟩
  exact (ha.comp hφ2.tendsto_atTop).prodMk_nhds hb

/-- Engelking 5.1.40. In `W₀ × W` there are disjoint closed sets `A` and `B` that cannot be separated
by disjoint open sets. Moreover, the quotient of `W₀ × W` obtained by collapsing `A` to a point is
countably compact, sequentially compact and not regular. The quotient statements are the book's
claims about this same `A`, and the countable compactness and sequential compactness are stated
with the glossary's conventions (which include `T₂`). -/
theorem exists_closed_pair_collapse_compact_not_regular :
    ∃ A B : Set (↥ordinalW0 × OrdinalW),
      IsClosed A ∧ IsClosed B ∧ A ∩ B = ∅ ∧
      (¬ ∃ U V : Set (↥ordinalW0 × OrdinalW),
        IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅) ∧
      IsCountablyCompactSpace (collapseSpace A) ∧
      IsSequentiallyCompactSpace (collapseSpace A) ∧
      ¬ IsRegularSpace (collapseSpace A) := by
  have hT3 : T3Space (↥ordinalW0 × OrdinalW) := i5140_T3_prod
  obtain ⟨A, B, hA, hB, hAB, hsep⟩ := i5140_exists_nonsep_pair
  have hdisj : Disjoint A B := Set.disjoint_iff_inter_eq_empty.2 hAB
  refine ⟨A, B, hA, hB, hAB, hsep, ?_, ?_, ?_⟩
  · have hX : CountablyCompactSpace (↥ordinalW0 × OrdinalW) :=
      (Engelking.isCountablyCompactSpace_iff.1 ordinalW0_prod_ordinalW_isCountablyCompactSpace).2
    have h : IsCountablyCompact
        (Quotient.mk (collapseSetoid A) '' (Set.univ : Set (↥ordinalW0 × OrdinalW))) :=
      (isCountablyCompact_univ_iff.2 hX).image (i5140_quot_cont A)
    rw [Set.image_univ, Set.range_eq_univ.2 Quotient.mk_surjective] at h
    exact Engelking.isCountablyCompactSpace_iff.2
      ⟨i5140_collapse_t2 hA, isCountablyCompact_univ_iff.1 h⟩
  · have hS : SeqCompactSpace (↥ordinalW0 × OrdinalW) := i5140_seqCompact_prod
    have h : IsSeqCompact
        (Quotient.mk (collapseSetoid A) '' (Set.univ : Set (↥ordinalW0 × OrdinalW))) :=
      (isSeqCompact_univ_iff.2 hS).image (i5140_quot_cont A).seqContinuous
    rw [Set.image_univ, Set.range_eq_univ.2 Quotient.mk_surjective] at h
    exact Engelking.isSequentiallyCompactSpace_iff.2
      ⟨i5140_collapse_t2 hA, isSeqCompact_univ_iff.1 h⟩
  · intro hreg
    obtain ⟨a0, ha0⟩ : A.Nonempty := by
      rw [← Set.ne_empty_iff_nonempty]
      rintro rfl
      exact hsep ⟨∅, Set.univ, isOpen_empty, isOpen_univ, subset_rfl, Set.subset_univ _,
        by simp⟩
    have hqB : IsClosed (Quotient.mk (collapseSetoid A) '' B) := by
      refine (i5140_isQuot A).isClosed_preimage.1 ?_
      have hpre : Quotient.mk (collapseSetoid A) ⁻¹' (Quotient.mk (collapseSetoid A) '' B) = B := by
        ext z
        constructor
        · rintro ⟨b, hb, hbz⟩
          rcases i5140_mk_eq_iff.1 hbz with rfl | ⟨hbA, _⟩
          · exact hb
          · exact absurd hb (Set.disjoint_left.1 hdisj hbA)
        · intro hz
          exact ⟨z, hz, rfl⟩
      rw [hpre]
      exact hB
    have hnot : Quotient.mk (collapseSetoid A) a0 ∉ Quotient.mk (collapseSetoid A) '' B := by
      rintro ⟨b, hb, hba⟩
      rcases i5140_mk_eq_iff.1 hba with rfl | ⟨hbA, _⟩
      · exact Set.disjoint_left.1 hdisj ha0 hb
      · exact Set.disjoint_left.1 hdisj hbA hb
    obtain ⟨U1, U2, hU1, hU2, hmem1, hsub2, hdisj12⟩ := hreg.2 _ _ hqB hnot
    refine hsep ⟨Quotient.mk (collapseSetoid A) ⁻¹' U1, Quotient.mk (collapseSetoid A) ⁻¹' U2,
      hU1.preimage (i5140_quot_cont A), hU2.preimage (i5140_quot_cont A), ?_, ?_, ?_⟩
    · intro a ha
      show Quotient.mk (collapseSetoid A) a ∈ U1
      rw [i5140_mk_eq_iff.2 (Or.inr ⟨ha, ha0⟩)]
      exact hmem1
    · intro b hb
      exact hsub2 (Set.mem_image_of_mem _ hb)
    · rw [← Set.preimage_inter, hdisj12, Set.preimage_empty]

/-- Engelking 5.1.40. The projection `W₀ × W → W₀` is an open perfect mapping, the base `W₀` is normal,
and the domain `W₀ × W` is not normal. So normality is not an inverse invariant of open perfect
mappings. The normality of `W₀` is taken as known in the book and is needed for this remark. -/
theorem fst_isOpenMapping_and_isPerfectMapping_ordinalW0_prod_normality_not_inverse :
    IsOpenMapping (Prod.fst : ↥ordinalW0 × OrdinalW → ↥ordinalW0) ∧
    IsPerfectMapping (Prod.fst : ↥ordinalW0 × OrdinalW → ↥ordinalW0) ∧
    IsNormalSpace ↥ordinalW0 ∧ ¬ IsNormalSpace (↥ordinalW0 × OrdinalW) := by
  have hcpt : CompactSpace OrdinalW := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).2
  have hT2 : T2Space OrdinalW := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).1
  refine ⟨isOpenMapping_iff.2 ⟨continuous_fst, isOpenMap_fst⟩, ?_, ordinalW0_isNormal,
    ordinalW0_prod_ordinalW_not_isNormalSpace⟩
  refine isPerfectMapping_iff.2 ⟨inferInstance, isClosedMapping_iff.2 ⟨continuous_fst,
    isClosedMap_fst_of_compactSpace⟩, fun y => ?_⟩
  have hfib : (Prod.fst ⁻¹' {y} : Set (↥ordinalW0 × OrdinalW)) = {y} ×ˢ (univ : Set OrdinalW) := by
    ext p
    simp
  rw [hfib]
  exact isCompact_singleton.prod isCompact_univ

end Engelking

end I5_1_40

section I5_1_D_bing_remark

open Set Topology
namespace Engelking

universe u

-- the two-point space carries the discrete topology, so its standard instances come from `Bool`
private local instance : CompactSpace TwoPoint := inferInstanceAs (CompactSpace Bool)
private local instance : SecondCountableTopology TwoPoint := inferInstanceAs (SecondCountableTopology Bool)
private local instance : Nonempty TwoPoint := inferInstanceAs (Nonempty Bool)

-- LOCAL DEF: the index set `𝔉` of all mappings `D(𝔠) → D` (Example 3.6.20 and 5.1.23), of cardinality `2^𝔠`.
abbrev BingIndex : Type u := DiscreteSpace Cardinal.continuum.{u} → TwoPoint

-- LOCAL DEF: the Cantor cube `D^{2^𝔠} = ∏_{f ∈ 𝔉} D_f`, with `D_f = D`.
abbrev BingCube : Type u := BingIndex → TwoPoint

-- LOCAL DEF: the Tychonoff cube `I^{2^𝔠} = ∏_{f ∈ 𝔉} I_f`, with `I_f = I`.
abbrev BingTychonoffCube : Type u := BingIndex → unitInterval

-- LOCAL DEF: the Čech–Stone compactification `βD(𝔠)` of the discrete space `D(𝔠)`, from the glossary's `betaCompactification`.
noncomputable def betaDiscrete : Compactification (DiscreteSpace Cardinal.continuum.{u}) :=
  betaCompactification _ (isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩)

-- LOCAL DEF: the diagonal embedding `F = Δ_{f ∈ 𝔉} f : D(𝔠) → D^{2^𝔠}` of Example 3.6.20 / 5.1.23.
noncomputable def bingDiagonal' : DiscreteSpace Cardinal.continuum.{u} → BingCube.{u} :=
  diagonalMap (Y := fun _ : BingIndex => TwoPoint) (fun f => f)

section Helpers

open scoped Classical

variable {S : Type u}

/-- Basic cylinder determined by a finite set of coordinates and their prescribed values. -/
private def cylSet_I5_1_D_bing_remark (p : Finset S × (S → ℕ)) : Set (S → ℕ) := {x | ∀ s ∈ p.1, x s = p.2 s}

/-- Zorn: a maximal family of pairwise `E`-related elements of `T`. -/
private lemma exists_maximal_family_I5_1_D_bing_remark {α : Type u} (T : Set α) (E : α → α → Prop)
    (hE : ∀ p q, E p q → E q p) :
    ∃ M ⊆ T, (∀ p ∈ M, ∀ q ∈ M, p ≠ q → E p q) ∧ ∀ p ∈ T, p ∉ M → ∃ q ∈ M, ¬ E p q := by
  obtain ⟨m, _, hmS, hmax⟩ := zorn_subset_nonempty
    {M : Set α | M ⊆ T ∧ ∀ p ∈ M, ∀ q ∈ M, p ≠ q → E p q}
    (fun c hcS hc _ => by
      refine ⟨⋃₀ c, ?_, fun A hA => Set.subset_sUnion_of_mem hA⟩
      refine ⟨Set.sUnion_subset fun A hA => (hcS hA).1, ?_⟩
      intro p hp q hq hpq
      obtain ⟨A, hA, hpA⟩ := hp
      obtain ⟨B, hB, hqB⟩ := hq
      rcases hc.total hA hB with h | h
      · exact (hcS hB).2 p (h hpA) q hqB hpq
      · exact (hcS hA).2 p hpA q (h hqB) hpq)
    ∅ ⟨Set.empty_subset _, by simp⟩
  refine ⟨m, hmS.1, hmS.2, ?_⟩
  intro p hpT hpm
  by_contra hcon
  push Not at hcon
  have hins : insert p m ∈ {M : Set α | M ⊆ T ∧ ∀ p ∈ M, ∀ q ∈ M, p ≠ q → E p q} := by
    refine ⟨Set.insert_subset_iff.2 ⟨hpT, hmS.1⟩, ?_⟩
    intro x hx y hy hxy
    rcases Set.mem_insert_iff.1 hx with hx | hx <;> rcases Set.mem_insert_iff.1 hy with hy | hy
    · exact absurd (hx.trans hy.symm) hxy
    · rw [hx]; exact hcon y hy
    · rw [hy]; exact hE _ _ (hcon x hx)
    · exact hmS.2 x hx y hy hxy
  have := hmax hins (Set.subset_insert p m)
  exact hpm (this (Set.mem_insert p m))

/-- Erase the coordinate `s` from the domain of a cylinder. -/
private noncomputable def eraseCyl_I5_1_D_bing_remark (s : S) (p : Finset S × (S → ℕ)) : Finset S × (S → ℕ) := (p.1.erase s, p.2)

/-- Delta-system style core: a large subfamily of cylinders with equal domain sizes has a common
root `R` on which all members take the same values, and distinct members meet exactly in `R`. -/
private lemma delta_core_I5_1_D_bing_remark : ∀ n : ℕ, ∀ 𝓕 : Set (Finset S × (S → ℕ)), (∀ p ∈ 𝓕, p.1.card = n) →
    ¬ 𝓕.Countable → ∃ R : Finset S, ∃ r : S → ℕ, ∃ 𝓖 ⊆ 𝓕, ¬ 𝓖.Countable ∧
      (∀ p ∈ 𝓖, R ⊆ p.1 ∧ ∀ t ∈ R, p.2 t = r t) ∧
      (∀ p ∈ 𝓖, ∀ q ∈ 𝓖, p ≠ q → p.1 ∩ q.1 = R) := by
  intro n
  induction n with
  | zero =>
    intro 𝓕 hcard hunc
    have h0 : ∀ p ∈ 𝓕, p.1 = ∅ := fun p hp => Finset.card_eq_zero.1 (hcard p hp)
    refine ⟨∅, fun _ => 0, 𝓕, subset_rfl, hunc, fun p hp => by simp [h0 p hp],
      fun p hp q hq _ => by simp [h0 p hp, h0 q hq]⟩
  | succ n ih =>
    intro 𝓕 hcard hunc
    by_cases hA : ∃ s j, ¬ {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j}.Countable
    · obtain ⟨s, j, hsj⟩ := hA
      have hginj : Set.InjOn (eraseCyl_I5_1_D_bing_remark s) {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j} := by
        rintro p ⟨_, hp1, hp2⟩ q ⟨_, hq1, hq2⟩ hpq
        have h1 : p.1.erase s = q.1.erase s := by
          have := congrArg Prod.fst hpq
          simpa [eraseCyl_I5_1_D_bing_remark] using this
        have h2 : p.2 = q.2 := by
          have := congrArg Prod.snd hpq
          simpa [eraseCyl_I5_1_D_bing_remark] using this
        have h3 : p.1 = q.1 := by
          calc p.1 = insert s (p.1.erase s) := (Finset.insert_erase hp1).symm
            _ = insert s (q.1.erase s) := by rw [h1]
            _ = q.1 := Finset.insert_erase hq1
        exact Prod.ext h3 h2
      have hGu : ¬ (eraseCyl_I5_1_D_bing_remark s '' {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j}).Countable :=
        fun h => hsj (Set.countable_of_injective_of_countable_image hginj h)
      have hcard' : ∀ p' ∈ eraseCyl_I5_1_D_bing_remark s '' {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j}, p'.1.card = n := by
        rintro _ ⟨p, ⟨hp𝓕, hp1, _⟩, rfl⟩
        simp only [eraseCyl_I5_1_D_bing_remark]
        rw [Finset.card_erase_of_mem hp1, hcard p hp𝓕]
        simp
      obtain ⟨R', r', 𝓖', h𝓖'sub, hu', hval', hint'⟩ := ih _ hcard' hGu
      refine ⟨insert s R', Function.update r' s j,
        {p | p ∈ {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j} ∧ eraseCyl_I5_1_D_bing_remark s p ∈ 𝓖'},
        fun p hp => hp.1.1, ?_, ?_, ?_⟩
      · intro hc
        apply hu'
        have hsub : 𝓖' ⊆ eraseCyl_I5_1_D_bing_remark s '' {p | p ∈ {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j} ∧ eraseCyl_I5_1_D_bing_remark s p ∈ 𝓖'} := by
          intro x hx
          obtain ⟨p, hpF, rfl⟩ := h𝓖'sub hx
          exact ⟨p, ⟨hpF, hx⟩, rfl⟩
        exact Set.Countable.mono hsub (hc.image _)
      · intro p hp
        obtain ⟨hpF, hgp⟩ := hp
        obtain ⟨_, hp1, hp2⟩ := hpF
        obtain ⟨hR, hv⟩ := hval' _ hgp
        refine ⟨Finset.insert_subset_iff.2 ⟨hp1, fun t ht => Finset.mem_of_mem_erase (hR ht)⟩, ?_⟩
        intro t ht
        rcases Finset.mem_insert.1 ht with rfl | ht'
        · rw [Function.update_self]; exact hp2
        · have hts : t ≠ s := Finset.ne_of_mem_erase (hR ht')
          rw [Function.update_of_ne hts]
          exact hv t ht'
      · intro p hp q hq hpq
        obtain ⟨hpF, hgp⟩ := hp
        obtain ⟨hqF, hgq⟩ := hq
        obtain ⟨hp𝓕, hp1, hp2⟩ := hpF
        obtain ⟨hq𝓕, hq1, hq2⟩ := hqF
        have hne : eraseCyl_I5_1_D_bing_remark s p ≠ eraseCyl_I5_1_D_bing_remark s q := fun h =>
          hpq (hginj ⟨hp𝓕, hp1, hp2⟩ ⟨hq𝓕, hq1, hq2⟩ h)
        have hI := hint' _ hgp _ hgq hne
        ext t
        simp only [Finset.mem_inter, Finset.mem_insert]
        constructor
        · rintro ⟨h1, h2⟩
          by_cases hts : t = s
          · exact Or.inl hts
          · right
            have hmem : t ∈ (eraseCyl_I5_1_D_bing_remark s p).1 ∩ (eraseCyl_I5_1_D_bing_remark s q).1 := by
              simp only [eraseCyl_I5_1_D_bing_remark, Finset.mem_inter, Finset.mem_erase]
              exact ⟨⟨hts, h1⟩, ⟨hts, h2⟩⟩
            rw [hI] at hmem
            exact hmem
        · rintro (rfl | ht)
          · exact ⟨hp1, hq1⟩
          · exact ⟨Finset.mem_of_mem_erase ((hval' _ hgp).1 ht),
              Finset.mem_of_mem_erase ((hval' _ hgq).1 ht)⟩
    · push Not at hA
      have hfib : ∀ s, {p ∈ 𝓕 | s ∈ p.1}.Countable := by
        intro s
        refine Set.Countable.mono ?_ (Set.countable_iUnion fun j => hA s j)
        intro p hp
        exact Set.mem_iUnion.2 ⟨p.2 s, hp.1, hp.2, rfl⟩
      obtain ⟨M, hMT, hMpair, hMmax⟩ := exists_maximal_family_I5_1_D_bing_remark 𝓕
        (fun p q : Finset S × (S → ℕ) => p.1 ∩ q.1 = ∅)
        (fun p q (h : p.1 ∩ q.1 = ∅) => show q.1 ∩ p.1 = ∅ by rw [Finset.inter_comm]; exact h)
      have hMu : ¬ M.Countable := by
        intro hMc
        apply hunc
        have hP : (⋃ q ∈ M, (q.1 : Set S)).Countable :=
          hMc.biUnion fun q _ => q.1.finite_toSet.countable
        refine Set.Countable.mono ?_ (hP.biUnion fun s _ => hfib s)
        intro p hp
        by_cases hpM : p ∈ M
        · obtain ⟨s, hs1⟩ := Finset.card_pos.1 (by rw [hcard p hp]; exact Nat.succ_pos n)
          exact Set.mem_iUnion₂.2 ⟨s, Set.mem_iUnion₂.2 ⟨p, hpM, hs1⟩, hp, hs1⟩
        · obtain ⟨q, hqM, hne⟩ := hMmax p hp hpM
          obtain ⟨s, hs⟩ := Finset.ne_empty_iff_nonempty.1 hne
          obtain ⟨hs1, hs2⟩ := Finset.mem_inter.1 hs
          exact Set.mem_iUnion₂.2 ⟨s, Set.mem_iUnion₂.2 ⟨q, hqM, hs2⟩, hp, hs1⟩
      exact ⟨∅, fun _ => 0, M, hMT, hMu, fun p _ => by simp,
        fun p hp q hq hpq => hMpair p hp q hq hpq⟩

/-- Countable chain condition for disjoint cylinders in a product of countable discrete spaces. -/
private lemma countable_of_disjoint_cyl_I5_1_D_bing_remark (𝓕 : Set (Finset S × (S → ℕ)))
    (h : ∀ p ∈ 𝓕, ∀ q ∈ 𝓕, p ≠ q → Disjoint (cylSet_I5_1_D_bing_remark p) (cylSet_I5_1_D_bing_remark q)) : 𝓕.Countable := by
  by_contra hunc
  have hex : ∃ n : ℕ, ¬ {p ∈ 𝓕 | p.1.card = n}.Countable := by
    by_contra hall
    push Not at hall
    apply hunc
    refine Set.Countable.mono ?_ (Set.countable_iUnion fun n => hall n)
    intro p hp
    exact Set.mem_iUnion.2 ⟨p.1.card, hp, rfl⟩
  obtain ⟨n, hn⟩ := hex
  obtain ⟨R, r, 𝓖, h𝓖sub, hu, hval, hint⟩ :=
    delta_core_I5_1_D_bing_remark n {p ∈ 𝓕 | p.1.card = n} (fun p hp => hp.2) hn
  have hnt : ¬ 𝓖.Subsingleton := fun hs => hu hs.countable
  obtain ⟨p, hp, q, hq, hpq⟩ := Set.not_subsingleton_iff.1 hnt
  have hpF := (h𝓖sub hp).1
  have hqF := (h𝓖sub hq).1
  have hIpq := hint p hp q hq hpq
  have hxp : (fun s => if s ∈ p.1 then p.2 s else q.2 s) ∈ cylSet_I5_1_D_bing_remark p := by
    intro s hs
    simp [hs]
  have hxq : (fun s => if s ∈ p.1 then p.2 s else q.2 s) ∈ cylSet_I5_1_D_bing_remark q := by
    intro s hs
    by_cases h1 : s ∈ p.1
    · have hsR : s ∈ R := by
        rw [← hIpq]
        exact Finset.mem_inter.2 ⟨h1, hs⟩
      simp only [h1, ↓reduceIte]
      exact (((hval p hp).2 s hsR).trans ((hval q hq).2 s hsR).symm)
    · simp only [h1, ↓reduceIte]
  exact Set.disjoint_left.1 (h p hpF q hqF hpq) hxp hxq

/-- Countable chain condition for products of second countable spaces: a family of pairwise disjoint
nonempty open sets of a product is countable. (Each open set contains a basic box with finitely many
constrained coordinates; boxes are coded by natural numbers and reduced to the cylinder lemma above.) -/
private theorem countable_of_pairwise_disjoint_pi {I : Type u} {Y : I → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, SecondCountableTopology (Y i)] [∀ i, Nonempty (Y i)]
    {T : Type u} (W : T → Set (∀ i, Y i)) (hW : ∀ t, IsOpen (W t)) (hne : ∀ t, (W t).Nonempty)
    (hd : Pairwise (fun t t' => Disjoint (W t) (W t'))) : Countable T := by
  choose b hbc hb using fun i => TopologicalSpace.exists_countable_basis (Y i)
  have : ∀ i, Countable (b i) := fun i => (hbc i).to_subtype
  choose e he using fun i => Countable.exists_injective_nat (b i)
  -- code of a basic set (junk value off the basis, never used)
  let code : ∀ i, Set (Y i) → ℕ := fun i B => if hB : B ∈ b i then e i ⟨B, hB⟩ else 0
  have hcode : ∀ i B B', B ∈ b i → B' ∈ b i → code i B = code i B' → B = B' := by
    intro i B B' hB hB' h
    have h1 : code i B = e i ⟨B, hB⟩ := by simp only [code, hB, ↓reduceDIte]
    have h2 : code i B' = e i ⟨B', hB'⟩ := by simp only [code, hB', ↓reduceDIte]
    rw [h1, h2] at h
    exact congrArg Subtype.val (he i h)
  -- every nonempty open set contains a box `{y | ∀ i ∈ F, y i ∈ B i}` with basic sets `B i`
  have hcover : ∀ t, ∃ (F : Finset I) (B : (i : I) → Set (Y i)), (∀ i, B i ∈ b i) ∧
      (∀ i, (B i).Nonempty) ∧ {y : ∀ i, Y i | ∀ i ∈ F, y i ∈ B i} ⊆ W t := by
    intro t
    obtain ⟨y, hy⟩ := hne t
    obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.1 (hW t) y hy
    have hv : ∀ i, ∃ v ∈ b i, y i ∈ v ∧ v ⊆ (if i ∈ F then u i else univ) := by
      intro i
      by_cases hi : i ∈ F
      · obtain ⟨v, hv, hyv, hvu⟩ := (hb i).2.exists_subset_of_mem_open (hu i hi).2 (hu i hi).1
        exact ⟨v, hv, hyv, by simp only [hi, ↓reduceIte]; exact hvu⟩
      · obtain ⟨v, hv, hyv, hvu⟩ := (hb i).2.exists_subset_of_mem_open (mem_univ (y i)) isOpen_univ
        exact ⟨v, hv, hyv, by simp only [hi, ↓reduceIte]; exact subset_univ v⟩
    choose B hBb hBy hBsub using hv
    refine ⟨F, B, hBb, fun i => ⟨y i, hBy i⟩, fun z hz => hsub ?_⟩
    intro i hi
    have hi' : i ∈ F := Finset.mem_coe.1 hi
    have := hBsub i
    simp only [hi', ↓reduceIte] at this
    exact this (hz i hi')
  choose F B hBb hBne hBW using hcover
  let L : T → I → ℕ := fun t i => code i (B t i)
  -- two boxes whose labels agree on common coordinates meet, so they cannot be disjoint
  have hbox : ∀ s t, s ≠ t → ∀ x : I → ℕ, (∀ i ∈ F s, x i = L s i) → (∀ i ∈ F t, x i = L t i) →
      False := by
    intro s t hst x hxs hxt
    obtain ⟨y, hys, hyt⟩ : ∃ y : ∀ i, Y i, (∀ i ∈ F s, y i ∈ B s i) ∧ (∀ i ∈ F t, y i ∈ B t i) := by
      refine ⟨fun i => if i ∈ F s then (hBne s i).some else (hBne t i).some, fun i hi => ?_,
        fun i hi => ?_⟩
      · simp only [hi, ↓reduceIte]
        exact (hBne s i).some_mem
      · by_cases his : i ∈ F s
        · have hagree : B s i = B t i :=
            hcode i _ _ (hBb s i) (hBb t i) ((hxs i his).symm.trans (hxt i hi))
          simp only [his, ↓reduceIte]
          exact hagree.subset (hBne s i).some_mem
        · simp only [his, ↓reduceIte]
          exact (hBne t i).some_mem
    exact Set.disjoint_left.1 (hd hst) (hBW s hys) (hBW t hyt)
  have hcyl : ∀ s t, s ≠ t → Disjoint (cylSet_I5_1_D_bing_remark (F s, L s)) (cylSet_I5_1_D_bing_remark (F t, L t)) := by
    intro s t hst
    exact Set.disjoint_left.2 fun x hx1 hx2 => hbox s t hst x hx1 hx2
  have hcount : (Set.range fun t => (F t, L t)).Countable := by
    apply countable_of_disjoint_cyl_I5_1_D_bing_remark
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hne'
    have hst : s ≠ t := by
      rintro rfl
      exact hne' rfl
    exact hcyl s t hst
  have : Countable (Set.range fun t => (F t, L t)) := hcount.to_subtype
  let g : T → Set.range (fun t => (F t, L t)) := fun t => ⟨(F t, L t), ⟨t, rfl⟩⟩
  have hg : Function.Injective g := by
    intro s t hst
    by_contra hne'
    obtain ⟨hF, hL⟩ := Prod.mk.inj (congrArg Subtype.val hst)
    have h1 : L s ∈ cylSet_I5_1_D_bing_remark (F s, L s) := fun i _ => rfl
    have h2 : L s ∈ cylSet_I5_1_D_bing_remark (F t, L t) := fun i _ => congrFun hL i
    exact Set.disjoint_left.1 (hcyl s t hne') h1 h2
  exact hg.countable

end Helpers

/-- Engelking 5.1.D.bing-remark (auxiliary). For a homeomorphic embedding `h` of `D(𝔠)` into a compact
Hausdorff space `X` whose closure of image is `βD(𝔠)` (compatibly), disjoint subsets of `D(𝔠)` have
disjoint closures in `X`: the function `βD(𝔠) → 2` extending the indicator of `A` separates them. -/
private theorem disjoint_closure_image_of_hcl {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : DiscreteSpace Cardinal.continuum.{u} → X)
    (hcl : ∃ φ : closure (Set.range h) ≃ₜ betaDiscrete.{u},
      ∀ x : DiscreteSpace Cardinal.continuum.{u},
        φ ⟨h x, subset_closure (Set.mem_range_self x)⟩ = betaDiscrete.c x)
    (A B : Set (DiscreteSpace Cardinal.continuum.{u})) (hAB : Disjoint A B) :
    Disjoint (closure (h '' A)) (closure (h '' B)) := by
  classical
  obtain ⟨φ, hφ⟩ := hcl
  let g : DiscreteSpace Cardinal.continuum.{u} → Bool := fun x => decide (x ∈ A)
  have hg : Continuous g := _root_.continuous_of_discreteTopology
  let F : StoneCech (DiscreteSpace Cardinal.continuum.{u}) → Bool := stoneCechExtend hg
  have hF : Continuous F := continuous_stoneCechExtend hg
  have hFc : ∀ x, F (stoneCechUnit x) = g x := fun x => congrFun (stoneCechExtend_extends hg) x
  let G : closure (Set.range h) → Bool := fun y => F (φ y)
  have hG : Continuous G := hF.comp φ.continuous
  have hTA : IsClosed (Subtype.val '' (G ⁻¹' {true}) : Set X) :=
    (isClosed_closure.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed).1
      ((isClosed_discrete ({true} : Set Bool)).preimage hG)
  have hTB : IsClosed (Subtype.val '' (G ⁻¹' {false}) : Set X) :=
    (isClosed_closure.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed).1
      ((isClosed_discrete ({false} : Set Bool)).preimage hG)
  have hsubA : closure (h '' A) ⊆ Subtype.val '' (G ⁻¹' {true}) := by
    refine closure_minimal ?_ hTA
    rintro _ ⟨a, ha, rfl⟩
    refine ⟨⟨h a, subset_closure (Set.mem_range_self a)⟩, ?_, rfl⟩
    show F (φ _) = true
    rw [hφ a]
    show F (stoneCechUnit a) = true
    rw [hFc a]
    simp [g, ha]
  have hsubB : closure (h '' B) ⊆ Subtype.val '' (G ⁻¹' {false}) := by
    refine closure_minimal ?_ hTB
    rintro _ ⟨b, hb, rfl⟩
    refine ⟨⟨h b, subset_closure (Set.mem_range_self b)⟩, ?_, rfl⟩
    have hbA : b ∉ A := fun hbA => Set.disjoint_left.1 hAB hbA hb
    show F (φ _) = false
    rw [hφ b]
    show F (stoneCechUnit b) = false
    rw [hFc b]
    simp [g, hbA]
  have hdis : Disjoint (Subtype.val '' (G ⁻¹' {true}) : Set X) (Subtype.val '' (G ⁻¹' {false})) := by
    rw [Set.disjoint_left]
    rintro _ ⟨y1, hy1, rfl⟩ ⟨y2, hy2, hy12⟩
    have hy : y2 = y1 := Subtype.ext hy12
    rw [hy] at hy2
    have e1 : G y1 = true := hy1
    have e2 : G y1 = false := hy2
    rw [e1] at e2
    exact Bool.noConfusion e2
  exact Disjoint.mono hsubA hsubB hdis

/-- Engelking 5.1.22 (bridge). If `T1` holds in `X`, the points of `X_M` are closed. -/
private theorem isClosed_singleton_modified {X : Type u} [TopologicalSpace X] [T2Space X]
    (M : Set X) (y : X) : IsClosed[modifiedTopology M] ({y} : Set X) :=
  (@isOpen_compl_iff X ({y} : Set X) (modifiedTopology M)).1
    (isOpen_modified_of_isOpen isOpen_compl_singleton)

/-- Engelking 5.1.22 (auxiliary). In `X_M`, if `Q` is closed and `a ∈ M ∖ Q`-side point `a ∈ M` lies in the
closure of `Q ∖ M`, then `a ∈ Q`. -/
private theorem mem_of_mem_closure_modified {X : Type u} [TopologicalSpace X] (M : Set X)
    (Q : Set X) (hQ : IsClosed[modifiedTopology M] Q) (a : X) (haM : a ∈ M)
    (ha : a ∈ closure (Q ∩ Mᶜ)) : a ∈ Q := by
  by_contra haQ
  have hopen : IsOpen[modifiedTopology M] Qᶜ := (@isOpen_compl_iff X Q (modifiedTopology M)).2 hQ
  obtain ⟨U1, hU1, K1, hK1, hW⟩ := hopen
  have hsub : U1 ⊆ Qᶜ := by
    rw [hW]
    exact subset_union_left
  have haU1 : a ∈ U1 := by
    have haQc : a ∈ Qᶜ := haQ
    rw [hW] at haQc
    rcases haQc with h1 | h1
    · exact h1
    · exact absurd haM (hK1 h1)
  obtain ⟨b, hbU1, hbQ⟩ := mem_closure_iff.1 ha U1 hU1 haU1
  exact hsub hbU1 hbQ.1

/-- Engelking 5.1.D.bing-remark (auxiliary). If `X` is compact Hausdorff, and any two disjoint subsets of `M`
have disjoint closures in `X`, then `X_M` is normal. -/
private theorem isNormalSpace_modified_of_disjoint {X : Type u} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] {T : Type u} (h : T → X)
    (hdisj : ∀ A B : Set T, Disjoint A B → Disjoint (closure (h '' A)) (closure (h '' B))) :
    IsNormalSpace (ModifiedSpace X (Set.range h)) := by
  refine ⟨⟨fun y => isClosed_singleton_modified (Set.range h) y⟩, ?_⟩
  rintro (A : Set X) (B : Set X) hA hB hAB
  have hA' : IsClosed[modifiedTopology (Set.range h)] A := hA
  have hB' : IsClosed[modifiedTopology (Set.range h)] B := hB
  have hAB' : Disjoint A B := Set.disjoint_iff_inter_eq_empty.2 hAB
  have hAM : Disjoint (closure (A ∩ Set.range h)) (closure (B ∩ Set.range h)) := by
    have e1 : A ∩ Set.range h = h '' (h ⁻¹' A) := Set.image_preimage_eq_inter_range.symm
    have e2 : B ∩ Set.range h = h '' (h ⁻¹' B) := Set.image_preimage_eq_inter_range.symm
    rw [e1, e2]
    exact hdisj _ _ (Set.disjoint_left.2 fun x hxA hxB => Set.disjoint_left.1 hAB' hxA hxB)
  obtain ⟨U, V, hU, hV, hCA, hCB, hUV⟩ := normal_separation isClosed_closure isClosed_closure hAM
  -- points of `M` in `A` are not in the closure of `B ∖ M`, and symmetrically
  have hna : ∀ a ∈ A ∩ Set.range h, a ∉ closure (B ∩ (Set.range h)ᶜ) := fun a ha hc =>
    Set.disjoint_left.1 hAB' ha.1 (mem_of_mem_closure_modified (Set.range h) B hB' a ha.2 hc)
  have hnb : ∀ b ∈ B ∩ Set.range h, b ∉ closure (A ∩ (Set.range h)ᶜ) := fun b hb hc =>
    Set.disjoint_left.1 hAB' (mem_of_mem_closure_modified (Set.range h) A hA' b hb.2 hc) hb.1
  let O : Set X := U ∩ (closure (B ∩ (Set.range h)ᶜ))ᶜ
  let P : Set X := V ∩ (closure (A ∩ (Set.range h)ᶜ))ᶜ
  have hO : IsOpen O := hU.inter isClosed_closure.isOpen_compl
  have hP : IsOpen P := hV.inter isClosed_closure.isOpen_compl
  have hW1 : IsOpen[modifiedTopology (Set.range h)] (O ∪ (A ∩ (Set.range h)ᶜ)) :=
    ⟨O, hO, A ∩ (Set.range h)ᶜ, Set.inter_subset_right, rfl⟩
  have hW2 : IsOpen[modifiedTopology (Set.range h)] (P ∪ (B ∩ (Set.range h)ᶜ)) :=
    ⟨P, hP, B ∩ (Set.range h)ᶜ, Set.inter_subset_right, rfl⟩
  refine ⟨O ∪ (A ∩ (Set.range h)ᶜ), P ∪ (B ∩ (Set.range h)ᶜ), hW1, hW2, ?_, ?_, ?_⟩
  · intro a ha
    by_cases hr : a ∈ Set.range h
    · exact Or.inl ⟨hCA (subset_closure ⟨ha, hr⟩), hna a ⟨ha, hr⟩⟩
    · exact Or.inr ⟨ha, hr⟩
  · intro b hb
    by_cases hr : b ∈ Set.range h
    · exact Or.inl ⟨hCB (subset_closure ⟨hb, hr⟩), hnb b ⟨hb, hr⟩⟩
    · exact Or.inr ⟨hb, hr⟩
  · apply Set.disjoint_iff_inter_eq_empty.1
    refine Set.disjoint_left.2 fun x hx1 hx2 => ?_
    rcases hx1 with hxO | hxA
    · rcases hx2 with hxP | hxB
      · exact Set.disjoint_left.1 hUV hxO.1 hxP.1
      · exact hxO.2 (subset_closure hxB)
    · rcases hx2 with hxP | hxB
      · exact hxP.2 (subset_closure hxA)
      · exact Set.disjoint_left.1 hAB' hxA.1 hxB.1

/-- Engelking 5.1.D.bing-remark (auxiliary). If `h` is an embedding of the discrete space `D(𝔠)` into
`X` and the open sets of `X` satisfy the countable chain condition, then `X_M` (`M = h(D(𝔠))`) is not
collectionwise normal: the points of `M` form a closed discrete family which cannot be expanded. -/
private theorem not_isCollectionwiseNormal_modified {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : DiscreteSpace Cardinal.continuum.{u} → X) (hemb : IsEmbedding h)
    (hccc : ∀ (T : Type u) (W : T → Set X), (∀ t, IsOpen (W t)) → (∀ t, (W t).Nonempty) →
      Pairwise (fun t t' => Disjoint (W t) (W t')) → Countable T) :
    ¬ IsCollectionwiseNormal (ModifiedSpace X (Set.range h)) := by
  intro hCWN
  obtain ⟨-, hcw⟩ := hCWN
  have hdf : DiscreteFamily (X := ModifiedSpace X (Set.range h))
      (fun x : DiscreteSpace Cardinal.continuum.{u} => ({h x} : Set X)) := by
    intro z
    by_cases hz : (z : X) ∈ Set.range h
    · obtain ⟨x0, hx0⟩ := hz
      have hind : IsOpen[TopologicalSpace.induced h inferInstance]
          ({x0} : Set (DiscreteSpace Cardinal.continuum.{u})) := by
        rw [← hemb.eq_induced]
        exact isOpen_discrete _
      obtain ⟨t, ht, hte⟩ := isOpen_induced_iff.1 hind
      have hx0t : x0 ∈ h ⁻¹' t := by
        rw [hte]
        exact mem_singleton x0
      have hto : IsOpen[modifiedTopology (Set.range h)] t := isOpen_modified_of_isOpen ht
      refine ⟨t, ⟨hto, ?_⟩, ?_⟩
      · rw [← hx0]
        exact hx0t
      · have key : ∀ s, (t ∩ ({h s} : Set X)).Nonempty → s = x0 := by
          rintro s ⟨y, hyt, hys⟩
          have hyh : y = h s := hys
          rw [hyh] at hyt
          have : s ∈ h ⁻¹' t := hyt
          rw [hte] at this
          exact this
        exact fun s hs s' hs' => (key s hs).trans (key s' hs').symm
    · refine ⟨(Set.range h)ᶜ, ⟨⟨∅, isOpen_empty, (Set.range h)ᶜ, subset_rfl, (empty_union _).symm⟩, hz⟩, ?_⟩
      have hempty : ∀ s, ¬ ((Set.range h)ᶜ ∩ ({h s} : Set X)).Nonempty := by
        rintro s ⟨y, hy1, hy2⟩
        have : y = h s := hy2
        rw [this] at hy1
        exact hy1 ⟨s, rfl⟩
      exact fun s hs => absurd hs (hempty s)
  have hcl : ∀ x : DiscreteSpace Cardinal.continuum.{u},
      IsClosed[modifiedTopology (Set.range h)] ({h x} : Set X) :=
    fun x => isClosed_singleton_modified (Set.range h) (h x)
  obtain ⟨V, hVo, hVsub, hVdisc⟩ := hcw (DiscreteSpace Cardinal.continuum.{u})
    (fun x => ({h x} : Set X)) hcl hdf
  have hUex : ∀ x, ∃ U : Set X, IsOpen U ∧ U ⊆ V x ∧ h x ∈ U := by
    intro x
    obtain ⟨U', hU', K', hK', hVeq⟩ := hVo x
    have hmem : h x ∈ V x := hVsub x (mem_singleton (h x))
    rw [hVeq] at hmem
    rcases hmem with h1 | h1
    · refine ⟨U', hU', ?_, h1⟩
      rw [hVeq]
      exact subset_union_left
    · exact absurd (mem_range_self x) (hK' h1)
  choose U hUo hUV hUh using hUex
  have hdisj : Pairwise (fun x y => Disjoint (U x) (U y)) := by
    intro x y hxy
    refine Set.disjoint_left.2 fun z hzx hzy => ?_
    obtain ⟨W, hW, hsub⟩ := hVdisc z
    have hzW : z ∈ W := hW.2
    have hx : x ∈ {s | (W ∩ V s).Nonempty} := ⟨z, hzW, hUV x hzx⟩
    have hy : y ∈ {s | (W ∩ V s).Nonempty} := ⟨z, hzW, hUV y hzy⟩
    exact hxy (hsub hx hy)
  have hcount := hccc _ U hUo (fun x => ⟨h x, hUh x⟩) hdisj
  have hle := Cardinal.mk_le_aleph0 (α := DiscreteSpace Cardinal.continuum.{u})
  rw [mk_discreteSpace] at hle
  exact absurd hle (not_le.2 Cardinal.aleph0_lt_continuum)

/-- Engelking 5.1.D.bing-remark. The closure of the diagonal image of `D(𝔠)` in `D^{2^𝔠}` is a
Čech–Stone compactification of `D(𝔠)`, with the diagonal map corresponding to the canonical embedding. -/
theorem closure_range_bingDiagonal_homeomorph_betaDiscrete :
    ∃ φ : closure (Set.range bingDiagonal'.{u}) ≃ₜ betaDiscrete.{u},
      ∀ x : DiscreteSpace Cardinal.continuum.{u},
        φ ⟨bingDiagonal' x, subset_closure (Set.mem_range_self x)⟩ = betaDiscrete.c x := by
  obtain ⟨f, hf⟩ := exists_homeomorph_closure_exampleDiagonal_betaCompactification
    Cardinal.continuum.{u} Cardinal.aleph0_le_continuum (isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩)
  exact ⟨f, hf⟩

/-- Engelking 5.1.D.bing-remark. For any homeomorphic embedding `h` of `D(𝔠)` into the Cantor cube
`D^{2^𝔠}` whose closure of image is `βD(𝔠)` (with `h` corresponding to the canonical embedding), the
modified space `(D^{2^𝔠})_{h(D(𝔠))}` is normal and not collectionwise normal. -/
theorem normal_and_not_collectionwiseNormal_modifiedSpace_of_embedding_cantorCube
    (h : DiscreteSpace Cardinal.continuum.{u} → BingCube.{u})
    (hemb : IsEmbedding h)
    (hcl : ∃ φ : closure (Set.range h) ≃ₜ betaDiscrete.{u},
      ∀ x : DiscreteSpace Cardinal.continuum.{u},
        φ ⟨h x, subset_closure (Set.mem_range_self x)⟩ = betaDiscrete.c x) :
    IsNormalSpace (ModifiedSpace BingCube.{u} (Set.range h)) ∧
      ¬ IsCollectionwiseNormal (ModifiedSpace BingCube.{u} (Set.range h)) :=
  ⟨isNormalSpace_modified_of_disjoint h (fun A B hAB => disjoint_closure_image_of_hcl h hcl A B hAB),
    not_isCollectionwiseNormal_modified h hemb
      (fun _ W hW hne hd => countable_of_pairwise_disjoint_pi (Y := fun _ : BingIndex => TwoPoint)
        W hW hne hd)⟩

/-- Engelking 5.1.D.bing-remark. The same conclusion for any homeomorphic embedding `h` of `D(𝔠)` into
the Tychonoff cube `I^{2^𝔠}` whose closure of image is `βD(𝔠)` (with `h` corresponding to the canonical
embedding): the modified space `(I^{2^𝔠})_{h(D(𝔠))}` is normal and not collectionwise normal. -/
theorem normal_and_not_collectionwiseNormal_modifiedSpace_of_embedding_tychonoffCube
    (h : DiscreteSpace Cardinal.continuum.{u} → BingTychonoffCube.{u})
    (hemb : IsEmbedding h)
    (hcl : ∃ φ : closure (Set.range h) ≃ₜ betaDiscrete.{u},
      ∀ x : DiscreteSpace Cardinal.continuum.{u},
        φ ⟨h x, subset_closure (Set.mem_range_self x)⟩ = betaDiscrete.c x) :
    IsNormalSpace (ModifiedSpace BingTychonoffCube.{u} (Set.range h)) ∧
      ¬ IsCollectionwiseNormal (ModifiedSpace BingTychonoffCube.{u} (Set.range h)) :=
  ⟨isNormalSpace_modified_of_disjoint h (fun A B hAB => disjoint_closure_image_of_hcl h hcl A B hAB),
    not_isCollectionwiseNormal_modified h hemb
      (fun _ W hW hne hd => countable_of_pairwise_disjoint_pi (Y := fun _ : BingIndex => unitInterval)
        W hW hne hd)⟩

end Engelking

end I5_1_D_bing_remark

section I5_2_D_second_countability_essential

open Set Topology
namespace Engelking

universe u

/-! Helpers for the ordinal space `W`. The earlier files that prove compactness and normality of
`W` and `W₀` declare public names that clash with the statements below, so the arguments are
restated here under private names. -/

private local instance i5d_wellFoundedLT : WellFoundedLT OrdinalW :=
  inferInstanceAs (WellFoundedLT (Set.Iic (Ordinal.omega 1)))

private theorem i5d_zero_le (z : OrdinalW) : ordinalWZero ≤ z :=
  show (0 : Ordinal) ≤ z.1 from zero_le

/-- The top point `ω₁` of `W`. -/
private noncomputable def i5d_top : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

private theorem i5d_le_top (z : OrdinalW) : z ≤ i5d_top :=
  show z.1 ≤ Ordinal.omega 1 from Set.mem_Iic.1 z.2

/-- Every open set of `W` containing a point `x ≠ 0` contains a whole segment `(y, x]`. -/
private theorem i5d_gen_open {U : Set OrdinalW}
    (hU : TopologicalSpace.GenerateOpen ordinalWBase U) :
    ∀ x ∈ U, x ≠ ordinalWZero → ∃ y, y < x ∧ {z | y < z ∧ z ≤ x} ⊆ U := by
  induction hU with
  | basic s hs =>
    intro x hx hx0
    rcases hs with ⟨y, x', _, rfl⟩ | hs0
    · obtain ⟨h1, h2⟩ := hx
      exact ⟨y, h1, fun z hz => ⟨hz.1, hz.2.trans h2⟩⟩
    · rw [Set.mem_singleton_iff] at hs0
      subst hs0
      exact absurd (Set.mem_singleton_iff.1 hx) hx0
  | univ =>
    intro x _ hx0
    exact ⟨ordinalWZero, lt_of_le_of_ne (i5d_zero_le x) (Ne.symm hx0), fun _ _ => trivial⟩
  | inter s t _ _ ihs iht =>
    intro x hx hx0
    obtain ⟨ys, hys, hsub⟩ := ihs x hx.1 hx0
    obtain ⟨yt, hyt, htsub⟩ := iht x hx.2 hx0
    refine ⟨max ys yt, max_lt hys hyt, fun z hz => ⟨?_, ?_⟩⟩
    · exact hsub ⟨lt_of_le_of_lt (le_max_left ys yt) hz.1, hz.2⟩
    · exact htsub ⟨lt_of_le_of_lt (le_max_right ys yt) hz.1, hz.2⟩
  | sUnion S _ ih =>
    intro x hx hx0
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨y, hy, hsub⟩ := ih s hs x hxs hx0
    exact ⟨y, hy, fun z hz => ⟨s, hs, hsub hz⟩⟩

private theorem i5d_exists_Ioc {U : Set OrdinalW} (hU : IsOpen U) {x : OrdinalW}
    (hx : x ∈ U) (hx0 : x ≠ ordinalWZero) :
    ∃ y, y < x ∧ {z | y < z ∧ z ≤ x} ⊆ U :=
  i5d_gen_open hU x hx hx0

/-- Separation of two points `a < b`. -/
private theorem i5d_sep {a b : OrdinalW} (hab : a < b) :
    ∃ u v : Set OrdinalW, IsOpen u ∧ IsOpen v ∧ a ∈ u ∧ b ∈ v ∧ Disjoint u v := by
  by_cases ha : a = ordinalWZero
  · refine ⟨{ordinalWZero}, {z | a < z ∧ z ≤ b}, isOpen_ordinalWZero,
      TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨a, b, hab, rfl⟩), ?_, ⟨hab, le_rfl⟩, ?_⟩
    · rw [Set.mem_singleton_iff, ha]
    · rw [Set.disjoint_left]
      intro z hz hz'
      obtain ⟨h1, -⟩ := hz'
      rw [Set.mem_singleton_iff.1 hz, ha] at h1
      exact lt_irrefl _ h1
  · have ha' : ordinalWZero < a := lt_of_le_of_ne (i5d_zero_le a) (Ne.symm ha)
    refine ⟨{z | ordinalWZero < z ∧ z ≤ a}, {z | a < z ∧ z ≤ b},
      TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨ordinalWZero, a, ha', rfl⟩),
      TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨a, b, hab, rfl⟩), ⟨ha', le_rfl⟩,
      ⟨hab, le_rfl⟩, ?_⟩
    rw [Set.disjoint_left]
    intro z hz hz'
    exact (lt_irrefl a) (lt_of_lt_of_le hz'.1 hz.2)

private theorem i5d_t2 : T2Space OrdinalW := by
  refine ⟨fun x y hxy => ?_⟩
  rcases lt_or_gt_of_ne hxy with h | h
  · obtain ⟨u, v, hu, hv, hxu, hyv, hd⟩ := i5d_sep h
    exact ⟨u, v, hu, hv, hxu, hyv, hd⟩
  · obtain ⟨u, v, hu, hv, hyu, hxv, hd⟩ := i5d_sep h
    exact ⟨v, u, hv, hu, hxv, hyu, hd.symm⟩

/-- Transfinite argument: for every open cover, the initial segment `[0, x]` is covered by finitely
many members, for every `x ∈ W`. -/
private theorem i5d_cover_finite {S : Type 1} (U : S → Set OrdinalW)
    (hU : ∀ s, IsOpen (U s)) (hcov : Engelking.IsCover U) :
    ∃ T : Finset S, ⋃ s ∈ T, U s = univ := by
  classical
  have hcov' : ⋃ s, U s = univ := hcov
  have key : ∀ x : OrdinalW, ∃ T : Finset S, ∀ z, z ≤ x → z ∈ ⋃ s ∈ T, U s := by
    intro x
    refine WellFoundedLT.induction (motive := fun x => ∃ T : Finset S, ∀ z, z ≤ x → z ∈ ⋃ s ∈ T, U s)
      x ?_
    intro x ih
    have hx : x ∈ ⋃ s, U s := by rw [hcov']; exact mem_univ x
    obtain ⟨s0, hs0⟩ := mem_iUnion.1 hx
    by_cases hx0 : x = ordinalWZero
    · refine ⟨{s0}, fun z hz => ?_⟩
      have hxz : x ≤ z := by rw [hx0]; exact i5d_zero_le z
      have hzx : z = x := le_antisymm hz hxz
      exact mem_iUnion₂.2 ⟨s0, Finset.mem_singleton_self s0, by rw [hzx]; exact hs0⟩
    · obtain ⟨y, hyx, hsub⟩ := i5d_exists_Ioc (hU s0) hs0 hx0
      obtain ⟨T, hT⟩ := ih y hyx
      refine ⟨insert s0 T, fun z hz => ?_⟩
      rcases le_or_gt z y with h | h
      · obtain ⟨s, hs, hzs⟩ := mem_iUnion₂.1 (hT z h)
        exact mem_iUnion₂.2 ⟨s, Finset.mem_insert_of_mem hs, hzs⟩
      · exact mem_iUnion₂.2 ⟨s0, Finset.mem_insert_self s0 T,
          hsub (show z ∈ {z | y < z ∧ z ≤ x} from ⟨h, hz⟩)⟩
  obtain ⟨T, hT⟩ := key i5d_top
  refine ⟨T, Set.eq_univ_of_forall fun z => hT z (i5d_le_top z)⟩

/-- Engelking 5.2.D.second-countability-essential: the space `W` of all ordinals `≤ ω₁` is compact.
(This is Engelking 3.1.27.a, restated here.) -/
theorem ordinalW_isCompactSpace' : IsCompactSpace OrdinalW := by
  rw [Engelking.isCompactSpace_iff]
  exact ⟨i5d_t2, Engelking.compactSpace_iff_finite_subcover.2
    (fun {S} U hU hcov => i5d_cover_finite U hU hcov)⟩

/-! Normality of `W₀`, restated from Engelking 3.1.27.b. -/

private theorem i5d_val_le (x : OrdinalW) : x.1 ≤ Ordinal.omega 1 := Set.mem_Iic.1 x.2

/-- The top point `ω₁` of `W`, as a noncomputable definition. -/
private noncomputable def i5d_wTop : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

private theorem i5d_lt_wTop (x : OrdinalW) : x < i5d_wTop ↔ x.1 ≠ Ordinal.omega 1 := by
  show x.1 < Ordinal.omega 1 ↔ _
  exact ⟨fun h => h.ne, fun h => lt_of_le_of_ne (i5d_val_le x) h⟩

/-- Open rays of `W` are open in the base topology. -/
private lemma i5d_Ioi_open (a : OrdinalW) : IsOpen {z : OrdinalW | a < z} := by
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  refine ⟨{w | a < w ∧ w ≤ z}, fun w hw => hw.1, ?_, hz, le_rfl⟩
  exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨a, z, hz, rfl⟩)

private lemma i5d_Iio_open (a : OrdinalW) : IsOpen {z : OrdinalW | z < a} := by
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  by_cases h0 : z = ordinalWZero
  · refine ⟨{ordinalWZero}, ?_, TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr rfl), ?_⟩
    · intro w hw
      have hw' : w = z := (Set.mem_singleton_iff.1 hw).trans h0.symm
      show w < a
      rw [hw']
      exact hz
    · exact Set.mem_singleton_iff.2 h0
  · have hle : ordinalWZero ≤ z := show (0 : Ordinal) ≤ z.1 from zero_le
    have hpos : ordinalWZero < z := lt_of_le_of_ne hle (fun h => h0 h.symm)
    refine ⟨{w | ordinalWZero < w ∧ w ≤ z}, fun w hw => lt_of_le_of_lt hw.2 hz, ?_, ⟨hpos, le_rfl⟩⟩
    exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨ordinalWZero, z, hpos, rfl⟩)

private lemma i5d_pre_Ioi (a : OrdinalW) :
    IsOpen[Preorder.topology OrdinalW] {z : OrdinalW | a < z} :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inl rfl⟩

private lemma i5d_pre_Iio (a : OrdinalW) :
    IsOpen[Preorder.topology OrdinalW] {z : OrdinalW | z < a} :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inr rfl⟩

/-- The base topology of `W` is the order topology. -/
private lemma i5d_topology_eq :
    (inferInstance : TopologicalSpace OrdinalW) = Preorder.topology OrdinalW := by
  apply le_antisymm
  · unfold Preorder.topology
    refine le_generateFrom ?_
    rintro S ⟨a, rfl | rfl⟩
    · exact i5d_Ioi_open a
    · exact i5d_Iio_open a
  · show _ ≤ TopologicalSpace.generateFrom ordinalWBase
    refine le_generateFrom ?_
    rintro S (⟨y, x, hyx, rfl⟩ | rfl)
    · by_cases hx : x.1 = Ordinal.omega 1
      · have hset : {w : OrdinalW | y < w ∧ w ≤ x} = {w | y < w} := by
          ext w
          refine ⟨fun h => h.1, fun h => ⟨h, ?_⟩⟩
          show w.1 ≤ x.1
          rw [hx]
          exact i5d_val_le w
        rw [hset]
        exact i5d_pre_Ioi y
      · have hx' : x.1 < Ordinal.omega 1 := lt_of_le_of_ne (i5d_val_le x) hx
        let x' : OrdinalW := ⟨Order.succ x.1, Set.mem_Iic.2 (Order.succ_le_of_lt hx')⟩
        have key : ∀ w : OrdinalW, w ≤ x ↔ w < x' := by
          intro w
          show w.1 ≤ x.1 ↔ w.1 < Order.succ x.1
          exact (Order.lt_succ_iff_of_not_isMax (not_isMax _)).symm
        have hset : {w : OrdinalW | y < w ∧ w ≤ x} = {w | y < w} ∩ {w | w < x'} := by
          ext w
          exact ⟨fun h => ⟨h.1, (key w).1 h.2⟩, fun h => ⟨h.1, (key w).2 h.2⟩⟩
        rw [hset]
        exact @IsOpen.inter OrdinalW (Preorder.topology OrdinalW) _ _
          (i5d_pre_Ioi y) (i5d_pre_Iio x')
    · let one : OrdinalW :=
        ⟨1, Set.mem_Iic.2 (Ordinal.one_lt_omega0.trans Ordinal.omega0_lt_omega_one).le⟩
      have hset : ({ordinalWZero} : Set OrdinalW) = {z | z < one} := by
        ext w
        constructor
        · intro h
          have h0 : w.1 = 0 := congrArg Subtype.val (Set.mem_singleton_iff.1 h)
          show w.1 < 1
          rw [h0]
          exact zero_lt_one
        · intro h
          apply Set.mem_singleton_iff.2
          apply Subtype.ext
          show w.1 = 0
          exact Order.lt_one_iff.1 h
      rw [hset]
      exact i5d_pre_Iio one

private local instance i5d_orderTopology : OrderTopology OrdinalW := ⟨i5d_topology_eq⟩

/-- Closure criterion in an order topology: a point that is a limit from below of `S`. -/
private lemma i5d_mem_closure {S : Set OrdinalW} {p : OrdinalW} (hpos : ∃ l, l < p)
    (h : ∀ y : OrdinalW, y < p → ∃ s ∈ S, y < s ∧ s ≤ p) : p ∈ closure S := by
  rw [mem_closure_iff]
  intro U hU hpU
  obtain ⟨l, hl, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hpU) hpos
  obtain ⟨s, hsS, hls, hsp⟩ := h l hl
  exact ⟨s, hsub ⟨hls, hsp⟩, hsS⟩

/-- A point of `W₀` in the closure in `W` of a set closed in `W₀` lies in that set. -/
private lemma i5d_mem_of_closure {A : Set ↥ordinalW0} (hA : IsClosed A) {p : OrdinalW}
    (hp : p ∈ closure (Subtype.val '' A : Set OrdinalW)) (hp0 : p ∈ ordinalW0) :
    ∃ a ∈ A, (a : OrdinalW) = p := by
  obtain ⟨C, hC, hAC⟩ := isClosed_induced_iff.1 hA
  have hsub : (Subtype.val '' A : Set OrdinalW) ⊆ C := by
    rintro _ ⟨a, ha, rfl⟩
    rw [← hAC] at ha
    exact ha
  have hpA : (⟨p, hp0⟩ : ↥ordinalW0) ∈ A := by
    rw [← hAC]
    exact closure_minimal hsub hC hp
  exact ⟨_, hpA, rfl⟩

/-- If `A` and `B` are closed in `W₀` and both are cofinal in `W₀`, we get a contradiction. -/
private lemma i5d_not_both_cofinal {A B : Set ↥ordinalW0} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅)
    (hpA : i5d_wTop ∈ closure (Subtype.val '' A : Set OrdinalW))
    (hpB : i5d_wTop ∈ closure (Subtype.val '' B : Set OrdinalW)) : False := by
  have unbA : ∀ g : ↥ordinalW0, ∃ a : ↥ordinalW0, a ∈ A ∧ g.1 < a.1 := by
    intro g
    have hg : g.1 < i5d_wTop := (i5d_lt_wTop _).2 g.2
    obtain ⟨z, hz, a, ha, rfl⟩ := (mem_closure_iff.1 hpA) {z | g.1 < z} (i5d_Ioi_open _) hg
    exact ⟨a, ha, hz⟩
  have unbB : ∀ g : ↥ordinalW0, ∃ b : ↥ordinalW0, b ∈ B ∧ g.1 < b.1 := by
    intro g
    have hg : g.1 < i5d_wTop := (i5d_lt_wTop _).2 g.2
    obtain ⟨z, hz, b, hb, rfl⟩ := (mem_closure_iff.1 hpB) {z | g.1 < z} (i5d_Ioi_open _) hg
    exact ⟨b, hb, hz⟩
  choose fA hfAmem hfAlt using unbA
  choose fB hfBmem hfBlt using unbB
  have z0 : ↥ordinalW0 :=
    ⟨ordinalWZero, (lt_trans Ordinal.omega0_pos Ordinal.omega0_lt_omega_one).ne⟩
  let a : ℕ → ↥ordinalW0 := fun n => (fun x => fA (fB x))^[n] z0
  have ha_succ : ∀ n, a (n + 1) = fA (fB (a n)) := fun n => Function.iterate_succ_apply' _ _ _
  have ha_mem : ∀ n, a (n + 1) ∈ A := fun n => by rw [ha_succ]; exact hfAmem _
  have hstep : ∀ n, (a n).1.1 < (a (n + 1)).1.1 := by
    intro n
    have h := (hfBlt (a n)).trans (hfAlt (fB (a n)))
    rw [ha_succ]
    exact h
  have hlt : ∀ n, (a n).1.1 < Ordinal.omega 1 := fun n => lt_of_le_of_ne (i5d_val_le _) (a n).2
  obtain ⟨lam, hlam_def⟩ : ∃ l : Ordinal, l = ⨆ n, (a n).1.1 := ⟨_, rfl⟩
  have hbdd : BddAbove (Set.range fun n => (a n).1.1) :=
    ⟨Ordinal.omega 1, by rintro _ ⟨n, rfl⟩; exact (hlt n).le⟩
  have hle : ∀ n, (a n).1.1 ≤ lam := by
    intro n
    rw [hlam_def]
    exact le_ciSup hbdd n
  have hlam : lam < Ordinal.omega 1 := by
    rw [hlam_def]
    exact Ordinal.iSup_lt_omega_one (f := fun n => (a n).1.1) hlt
  let p : OrdinalW := ⟨lam, Set.mem_Iic.2 hlam.le⟩
  have hpos : ∃ l, l < p := ⟨(a 0).1, show (a 0).1.1 < lam from lt_of_lt_of_le (hstep 0) (hle 1)⟩
  have hpW0 : p ∈ ordinalW0 := hlam.ne
  have hcA : p ∈ closure (Subtype.val '' A : Set OrdinalW) := by
    apply i5d_mem_closure hpos
    intro y hy
    have hy1 : y.1 < lam := hy
    have hy2 : y.1 < ⨆ n, (a n).1.1 := by rw [← hlam_def]; exact hy1
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hy2
    refine ⟨(a (n + 1)).1, ⟨a (n + 1), ha_mem n, rfl⟩, ?_, ?_⟩
    · show y.1 < (a (n + 1)).1.1
      exact lt_trans hn (hstep n)
    · show (a (n + 1)).1.1 ≤ lam
      exact hle (n + 1)
  have hcB : p ∈ closure (Subtype.val '' B : Set OrdinalW) := by
    apply i5d_mem_closure hpos
    intro y hy
    have hy1 : y.1 < lam := hy
    have hy2 : y.1 < ⨆ n, (a n).1.1 := by rw [← hlam_def]; exact hy1
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hy2
    have hfB' : (a n).1.1 < (fB (a n)).1.1 := hfBlt (a n)
    have hnext : (fB (a n)).1.1 < (a (n + 1)).1.1 := by
      rw [ha_succ]
      exact hfAlt (fB (a n))
    refine ⟨(fB (a n)).1, ⟨fB (a n), hfBmem _, rfl⟩, ?_, ?_⟩
    · show y.1 < (fB (a n)).1.1
      exact lt_trans hn hfB'
    · show (fB (a n)).1.1 ≤ lam
      exact le_trans hnext.le (hle (n + 1))
  obtain ⟨a', ha'A, ha'p⟩ := i5d_mem_of_closure hA hcA hpW0
  obtain ⟨b', hb'B, hb'p⟩ := i5d_mem_of_closure hB hcB hpW0
  have hab : a' = b' := Subtype.ext (ha'p.trans hb'p.symm)
  exact (Set.eq_empty_iff_forall_notMem.1 hAB) a' ⟨ha'A, by rw [hab]; exact hb'B⟩

/-- Disjoint closed subsets of `W₀` have disjoint closures in `W`. -/
private lemma i5d_closures_disjoint
    {A B : Set ↥ordinalW0} (hA : IsClosed A) (hB : IsClosed B) (hAB : A ∩ B = ∅) :
    closure (Subtype.val '' A : Set OrdinalW) ∩ closure (Subtype.val '' B : Set OrdinalW) = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  rintro p ⟨hpA, hpB⟩
  by_cases hp : p.1 = Ordinal.omega 1
  · have hpt : p = i5d_wTop := Subtype.ext hp
    rw [hpt] at hpA hpB
    exact i5d_not_both_cofinal hA hB hAB hpA hpB
  · have hp0 : p ∈ ordinalW0 := hp
    obtain ⟨a, haA, hap⟩ := i5d_mem_of_closure hA hpA hp0
    obtain ⟨b, hbB, hbp⟩ := i5d_mem_of_closure hB hpB hp0
    have hab : a = b := Subtype.ext (hap.trans hbp.symm)
    exact (Set.eq_empty_iff_forall_notMem.1 hAB) a ⟨haA, by rw [hab]; exact hbB⟩

/-- Engelking 5.2.D.second-countability-essential: the countable ordinals `W₀` form a normal,
countably paracompact space. -/
theorem ordinalW0_isNormalSpace' : IsNormalSpace ↥ordinalW0 := by
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  have hcl := i5d_closures_disjoint hA hB hAB
  have hd : Disjoint (closure (Subtype.val '' A : Set OrdinalW))
      (closure (Subtype.val '' B : Set OrdinalW)) :=
    Set.disjoint_iff_inter_eq_empty.2 hcl
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    NormalSpace.normal _ _ isClosed_closure isClosed_closure hd
  refine ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hU.preimage continuous_subtypeVal,
    hV.preimage continuous_subtypeVal, ?_, ?_, ?_⟩
  · intro a ha
    exact hAU (subset_closure ⟨a, ha, rfl⟩)
  · intro b hb
    exact hBV (subset_closure ⟨b, hb, rfl⟩)
  · rw [← Set.preimage_inter, Set.disjoint_iff_inter_eq_empty.1 hUV, Set.preimage_empty]

/-- Engelking 5.2.D.second-countability-essential: the countable ordinals `W₀` form a countably
paracompact space. -/
theorem ordinalW0_isCountablyParacompact : IsCountablyParacompact ↥ordinalW0 :=
  isCountablyParacompact_of_isCountablyCompactSpace ordinalW0_isCountablyCompact

/-- Engelking 5.2.D.second-countability-essential: the space `W` of all ordinals `≤ ω₁` is not
second-countable, so the second-countability hypothesis of Lemma 5.2.7 is not satisfied by `Y = W`.
Proof: a countable neighbourhood base at `ω₁` would have a countable supremum below `ω₁`, and the
segment above it is a neighbourhood of `ω₁` containing no member of the base. -/
theorem ordinalW_not_secondCountable : ¬ SecondCountable OrdinalW := by
  intro h
  have : SecondCountableTopology OrdinalW := Engelking.secondCountable_iff.1 h
  obtain ⟨u, hu⟩ := (𝓝 i5d_wTop).exists_antitone_basis
  have hl : ∀ n, ∃ l : OrdinalW, l < i5d_wTop ∧ Ioc l i5d_wTop ⊆ u n := fun n =>
    exists_Ioc_subset_of_mem_nhds (hu.toHasBasis.mem_of_mem trivial) ⟨ordinalWZero,
      (i5d_lt_wTop _).2 (lt_trans Ordinal.omega0_pos Ordinal.omega0_lt_omega_one).ne⟩
  choose l hlw hlsub using hl
  have hlt1 : ∀ n, (l n).1 < Ordinal.omega 1 := fun n =>
    lt_of_le_of_ne (i5d_val_le _) ((i5d_lt_wTop _).1 (hlw n))
  have hsl : ∀ n, (Order.succ (l n).1) < Ordinal.omega 1 := fun n =>
    (Cardinal.isSuccLimit_omega 1).succ_lt (hlt1 n)
  let s : ℕ → OrdinalW := fun n => ⟨Order.succ (l n).1, Set.mem_Iic.2 (hsl n).le⟩
  have hls : ∀ n, l n < s n := fun n =>
    show (l n).1 < Order.succ (l n).1 from Order.lt_succ_of_not_isMax (not_isMax _)
  have hsle : ∀ n, s n ≤ i5d_wTop := fun n => show Order.succ (l n).1 ≤ Ordinal.omega 1 from
    (hsl n).le
  have hsmem : ∀ n, s n ∈ u n := fun n => hlsub n ⟨hls n, hsle n⟩
  have hsup : ∀ n, (s n).1 < Ordinal.omega 1 := fun n => hsl n
  have hbdd : BddAbove (Set.range fun n => (s n).1) :=
    ⟨Ordinal.omega 1, by rintro _ ⟨n, rfl⟩; exact (hsup n).le⟩
  have hγ : (⨆ n, (s n).1) < Ordinal.omega 1 :=
    Ordinal.iSup_lt_omega_one (f := fun n => (s n).1) hsup
  let g : OrdinalW := ⟨⨆ n, (s n).1, Set.mem_Iic.2 hγ.le⟩
  have hgO : IsOpen {z : OrdinalW | g < z} := i5d_Ioi_open g
  have hwO : {z : OrdinalW | g < z} ∈ 𝓝 i5d_wTop :=
    hgO.mem_nhds ((i5d_lt_wTop g).2 hγ.ne)
  obtain ⟨i, -, hi⟩ := hu.toHasBasis.mem_iff.1 hwO
  have hgi : g < s i := hi (hsmem i)
  have h1 : (⨆ n, (s n).1) < (s i).1 := hgi
  have h2 : (s i).1 ≤ ⨆ n, (s n).1 := le_ciSup hbdd i
  exact absurd h1 (not_lt.2 h2)

/-- Engelking 5.2.D.second-countability-essential (Example 5.1.40): the Cartesian product `W₀ × W` of
the countable ordinals and the ordinals `≤ ω₁` is not normal. So the second-countability hypothesis
on `Y` in Lemma 5.2.7 cannot be dropped. -/
theorem ordinalW0_prod_ordinalW_not_isNormalSpace' :
    ¬ IsNormalSpace (↥ordinalW0 × OrdinalW) :=
  ordinalW0_prod_ordinalW_not_isNormalSpace

end Engelking

end I5_2_D_second_countability_essential

section I5_3_12

open Set Topology
namespace Engelking

universe u

/-- A strongly paracompact space is paracompact: a star-finite open cover is locally finite (§5.2). -/
private theorem private_isParacompact_of_isStronglyParacompact {X : Type u} [TopologicalSpace X]
    (h : IsStronglyParacompact X) : IsParacompact X := by
  obtain ⟨h2, hs⟩ := h
  refine ⟨h2, fun S A hA => ?_⟩
  obtain ⟨T, B, hB, hR, hsf⟩ := hs S A hA
  exact ⟨T, B, hB, hR, IsStarFinite.locallyFiniteFamily_of_isOpenCover hB hsf⟩

/-- Engelking 5.3.12. The Cartesian product of two strongly paracompact spaces need not be strongly paracompact:
there are strongly paracompact spaces `X` and `Y` whose product `X × Y` is not strongly paracompact. The book
obtains this from 5.3.11 (Lindelöf spaces are strongly paracompact) and Example 3.8.15. The book names no
particular pair, so the statement is existential. -/
theorem exists_isStronglyParacompact_prod_not_isStronglyParacompact :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsStronglyParacompact X ∧ IsStronglyParacompact Y ∧ ¬ IsStronglyParacompact (X × Y) := by
  -- Take two copies of the Lindelöf Sorgenfrey line, lifted to the universe `u`. Lindelöf spaces are
  -- strongly paracompact (5.3.11). If the product were strongly paracompact, it would be paracompact,
  -- hence normal, contradicting the non-normality of the Sorgenfrey plane (Example 3.8.15).
  have hL : IsLindelofSpace (ULift.{u} SorgenfreyLine) := by
    obtain ⟨hT3, hL0⟩ := isLindelofSpace_iff_mathlib.1 isLindelofSpace_sorgenfreyLine
    have := hT3
    have := hL0
    have : LindelofSpace (ULift.{u} SorgenfreyLine) :=
      Topology.IsClosedEmbedding.LindelofSpace Homeomorph.ulift.isClosedEmbedding
    exact isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩
  refine ⟨ULift.{u} SorgenfreyLine, ULift.{u} SorgenfreyLine, inferInstance, inferInstance,
    isStronglyParacompact_of_isLindelofSpace hL, isStronglyParacompact_of_isLindelofSpace hL, ?_⟩
  intro hP
  -- A strongly paracompact space is paracompact, and paracompact Hausdorff spaces are normal.
  obtain ⟨hT2, hpc⟩ := isParacompact_iff.1 (private_isParacompact_of_isStronglyParacompact hP)
  have := hT2
  have := hpc
  have hN : NormalSpace (ULift.{u} SorgenfreyLine × ULift.{u} SorgenfreyLine) := inferInstance
  -- Transport normality and `T₁` along the homeomorphism with the product of the two Sorgenfrey lines.
  let e : (ULift.{u} SorgenfreyLine × ULift.{u} SorgenfreyLine) ≃ₜ (SorgenfreyLine × SorgenfreyLine) :=
    Homeomorph.prodCongr Homeomorph.ulift Homeomorph.ulift
  have hN' : NormalSpace (SorgenfreyLine × SorgenfreyLine) := e.normalSpace
  have hT1 : T1Space (SorgenfreyLine × SorgenfreyLine) := e.symm.isEmbedding.t1Space
  exact sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace (isNormalSpace_iff.2 ⟨hT1, hN'⟩)

end Engelking

end I5_3_12

section I5_3_3

open Set Topology
namespace Engelking

universe u

section MichaelNagami

variable {X : Type u} [TopologicalSpace X]

/-- The number of indices `s` with `x ∈ U s`. -/
private noncomputable def cntOf {S : Type u} (U : S → Set X) (x : X) : ℕ :=
  {s | x ∈ U s}.ncard

/-- Requirements on a stage-`n` family `V`, indexed by finite sets of indices, over an open set `C`:
the family is discrete and open, its members come from `n`-element index sets, each member lies in
the `U s` for `s` in its index set, and points lying in at most `n` members of `U` are covered by
`C` together with the new members. -/
private abbrev StepSpec {S : Type u} (U : S → Set X) (n : ℕ) (C : Set X) (V : Finset S → Set X) : Prop :=
  DiscreteFamily V ∧ (∀ T, IsOpen (V T)) ∧ (∀ T, ∀ x ∈ V T, T.card = n) ∧
    (∀ T, ∀ s ∈ T, V T ⊆ U s) ∧ (∀ x, cntOf U x ≤ n → x ∈ C ∪ ⋃ T, V T)

/-- One inductive stage of the Michael–Nagami argument. -/
private lemma exists_step_I5_3_3 {S : Type u} (U : S → Set X) (hU : IsOpenCover U) (hpf : PointFinite U)
    (hc : IsCollectionwiseNormal X) (n : ℕ) (C : Set X) :
    ∃ V : Finset S → Set X, (IsOpen C ∧ ∀ x, cntOf U x < n → x ∈ C) → StepSpec U n C V := by
  classical
  by_cases hyp : IsOpen C ∧ ∀ x, cntOf U x < n → x ∈ C
  swap
  · exact ⟨fun _ => ∅, fun h => absurd h hyp⟩
  obtain ⟨hC, hprem⟩ := hyp
  obtain ⟨_, hcn⟩ := hc
  let A : Finset S → Set X := fun T =>
    if T.card = n then Cᶜ ∩ ⋂ (s : S) (_ : s ∉ T), (U s)ᶜ else ∅
  have hAmem : ∀ T x, x ∈ A T ↔ T.card = n ∧ x ∉ C ∧ ∀ s, s ∉ T → x ∉ U s := by
    intro T x
    by_cases h : T.card = n
    · simp [A, h]
    · simp [A, h]
  have hAsub : ∀ T, A T ⊆ Cᶜ := fun T x hx => ((hAmem T x).1 hx).2.1
  have hAclosed : ∀ T, IsClosed (A T) := by
    intro T
    by_cases h : T.card = n
    · have : A T = Cᶜ ∩ ⋂ (s : S) (_ : s ∉ T), (U s)ᶜ := by simp [A, h]
      rw [this]
      exact hC.isClosed_compl.inter
        (isClosed_iInter fun s => isClosed_iInter fun _ => (hU.2 s).isClosed_compl)
    · have : A T = ∅ := by simp [A, h]
      rw [this]
      exact isClosed_empty
  have hAdisc : DiscreteFamily A := by
    intro x
    by_cases hxn : cntOf U x < n
    · refine ⟨C, ⟨hC, hprem x hxn⟩, fun T1 h1 T2 _ => ?_⟩
      obtain ⟨y, hyC, hyA⟩ := h1
      exact absurd hyC (hAsub T1 hyA)
    · have hxn' : n ≤ cntOf U x := not_lt.1 hxn
      have hfin := hpf x
      have hcard : n ≤ hfin.toFinset.card := by
        rw [← Set.ncard_eq_toFinset_card _ hfin]; exact hxn'
      obtain ⟨F0, hF0sub, hF0card⟩ := Finset.exists_subset_card_eq hcard
      have hF0x : ∀ s ∈ F0, x ∈ U s := fun s hs => (Set.Finite.mem_toFinset hfin).1 (hF0sub hs)
      have key : ∀ T : Finset S, ((⋂ s ∈ F0, U s) ∩ A T).Nonempty → T = F0 := by
        rintro T ⟨y, hyN, hyA⟩
        obtain ⟨hTcard, _, hyout⟩ := (hAmem T y).1 hyA
        have hsub : F0 ⊆ T := fun s hs => by
          by_contra hsT
          exact hyout s hsT (mem_iInter₂.1 hyN s hs)
        exact (Finset.eq_of_subset_of_card_le hsub (by rw [hTcard, hF0card])).symm
      refine ⟨⋂ s ∈ F0, U s, ⟨isOpen_biInter_finset fun s _ => hU.2 s,
        mem_iInter₂.2 fun s hs => hF0x s hs⟩, fun T1 h1 T2 h2 => ?_⟩
      exact (key T1 h1).trans (key T2 h2).symm
  obtain ⟨G, hGo, hGA, hGd⟩ := hcn (Finset S) A hAclosed hAdisc
  let V : Finset S → Set X := fun T => if T.card = n then G T ∩ ⋂ s ∈ T, U s else ∅
  have hVG : ∀ T, V T ⊆ G T := by
    intro T x hx
    simp only [V] at hx
    split_ifs at hx with h
    · exact hx.1
    · simp at hx
  have hVopen : ∀ T, IsOpen (V T) := by
    intro T
    simp only [V]
    split_ifs with h
    · exact (hGo T).inter (isOpen_biInter_finset fun s _ => (hU.2 s))
    · exact isOpen_empty
  have hVcard : ∀ T, ∀ x ∈ V T, T.card = n := by
    intro T x hx
    simp only [V] at hx
    split_ifs at hx with h
    · exact h
    · simp at hx
  have hVsub : ∀ T, ∀ s ∈ T, V T ⊆ U s := by
    intro T s hs x hx
    simp only [V] at hx
    split_ifs at hx with h
    · exact (mem_iInter₂.1 hx.2) s hs
    · simp at hx
  have hVdisc : DiscreteFamily V := by
    intro x
    obtain ⟨N, hN, hsub⟩ := hGd x
    refine ⟨N, hN, hsub.anti fun T hT => ?_⟩
    obtain ⟨y, hyN, hyV⟩ := hT
    exact ⟨y, hyN, hVG T hyV⟩
  have hcover : ∀ x, cntOf U x ≤ n → x ∈ C ∪ ⋃ T, V T := by
    intro x hx
    by_cases hxC : x ∈ C
    · exact Or.inl hxC
    · right
      have hcnt : cntOf U x = n := by
        by_contra hne
        exact hxC (hprem x (lt_of_le_of_ne hx hne))
      have hfin := hpf x
      have hT0 : hfin.toFinset.card = n := by
        rw [← Set.ncard_eq_toFinset_card _ hfin]; exact hcnt
      have hxA : x ∈ A hfin.toFinset := by
        rw [hAmem]
        exact ⟨hT0, hxC, fun s hs hxs => hs ((Set.Finite.mem_toFinset hfin).2 hxs)⟩
      have hxV : x ∈ V hfin.toFinset := by
        simp only [V]
        simp only [hT0, ↓reduceIte]
        exact ⟨hGA _ hxA, mem_iInter₂.2 fun s hs => (Set.Finite.mem_toFinset hfin).1 hs⟩
      exact mem_iUnion.2 ⟨_, hxV⟩
  exact ⟨V, fun _ => ⟨hVdisc, hVopen, hVcard, hVsub, hcover⟩⟩

/-- The stages: `(stSeq step k).1` is the union of the first `k` stages, and `(stSeq step k).2` is
the family of stage `k`. -/
private def stSeq {S : Type u} (step : ℕ → Set X → Finset S → Set X) :
    ℕ → Set X × (Finset S → Set X)
  | 0 => (∅, fun _ => ∅)
  | n + 1 => ((stSeq step n).1 ∪ ⋃ T, step (n + 1) (stSeq step n).1 T, step (n + 1) (stSeq step n).1)

private lemma stSeq_inv {S : Type u} (U : S → Set X) (hU : IsOpenCover U) (hpf : PointFinite U)
    (step : ℕ → Set X → Finset S → Set X)
    (hstep : ∀ n C, (IsOpen C ∧ ∀ x, cntOf U x < n → x ∈ C) → StepSpec U n C (step n C))
    (k : ℕ) :
    IsOpen (stSeq step k).1 ∧ (∀ x, cntOf U x ≤ k → x ∈ (stSeq step k).1) ∧
      (∀ x ∈ (stSeq step k).1, ∃ m T, T.Nonempty ∧ x ∈ (stSeq step m).2 T) := by
  induction k with
  | zero =>
    refine ⟨isOpen_empty, fun x hx => ?_, fun x hx => ?_⟩
    · exfalso
      obtain ⟨s, hs⟩ := mem_iUnion.1 (show x ∈ ⋃ s, U s by rw [hU.1]; trivial)
      have hpos : 0 < cntOf U x := (Set.ncard_pos (hpf x)).2 ⟨s, hs⟩
      omega
    · simp [stSeq] at hx
  | succ k ih =>
    obtain ⟨hCo, hJ, hK⟩ := ih
    have hprem : ∀ x, cntOf U x < k + 1 → x ∈ (stSeq step k).1 :=
      fun x hx => hJ x (Nat.lt_succ_iff.mp hx)
    obtain ⟨_, hVo, hVcard, _, hcov⟩ := hstep (k + 1) _ ⟨hCo, hprem⟩
    refine ⟨?_, ?_, ?_⟩
    · exact hCo.union (isOpen_iUnion fun T => hVo T)
    · intro x hx
      exact hcov x hx
    · intro x hx
      change x ∈ (stSeq step k).1 ∪ ⋃ T, step (k + 1) (stSeq step k).1 T at hx
      rcases hx with hx | hx
      · obtain ⟨m, T, hT, hm⟩ := hK x hx
        exact ⟨m, T, hT, hm⟩
      · obtain ⟨T, hT⟩ := mem_iUnion.1 hx
        refine ⟨k + 1, T, Finset.card_pos.1 ?_, hT⟩
        rw [hVcard T x hT]
        omega

private lemma stSeq_fam {S : Type u} (U : S → Set X) (hU : IsOpenCover U) (hpf : PointFinite U)
    (step : ℕ → Set X → Finset S → Set X)
    (hstep : ∀ n C, (IsOpen C ∧ ∀ x, cntOf U x < n → x ∈ C) → StepSpec U n C (step n C))
    (m : ℕ) :
    DiscreteFamily (stSeq step m).2 ∧ (∀ T, IsOpen ((stSeq step m).2 T)) ∧
      (∀ T, ∀ s ∈ T, (stSeq step m).2 T ⊆ U s) := by
  cases m with
  | zero =>
    refine ⟨?_, fun T => ?_, fun T s _ => ?_⟩
    · intro x
      refine ⟨univ, ⟨isOpen_univ, mem_univ x⟩, fun T1 h1 => ?_⟩
      obtain ⟨y, _, hy⟩ := h1
      simp [stSeq] at hy
    · simp [stSeq]
    · simp [stSeq]
  | succ k =>
    obtain ⟨hCo, hJ, _⟩ := stSeq_inv U hU hpf step hstep k
    have hprem : ∀ x, cntOf U x < k + 1 → x ∈ (stSeq step k).1 :=
      fun x hx => hJ x (Nat.lt_succ_iff.mp hx)
    obtain ⟨hdisc, hVo, _, hVsub, _⟩ := hstep (k + 1) _ ⟨hCo, hprem⟩
    exact ⟨hdisc, hVo, hVsub⟩

private lemma exists_sigma_refinement_I5_3_3 {S : Type u} (U : S → Set X) (hU : IsOpenCover U)
    (hpf : PointFinite U) (hc : IsCollectionwiseNormal X) :
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B U ∧
      IsSigmaLocallyFiniteFamily B := by
  choose step hstep using exists_step_I5_3_3 U hU hpf hc
  have hfam := fun m => stSeq_fam U hU hpf step hstep m
  refine ⟨{p : ℕ × Finset S // p.2.Nonempty}, fun p => (stSeq step p.1.1).2 p.1.2, ?_, ?_, ?_⟩
  · unfold IsOpenCover IsCover
    refine ⟨?_, fun p => (hfam p.1.1).2.1 p.1.2⟩
    apply eq_univ_of_forall
    intro x
    obtain ⟨_, hJ, hK⟩ := stSeq_inv U hU hpf step hstep (cntOf U x)
    obtain ⟨m, T, hT, hx⟩ := hK x (hJ x le_rfl)
    exact mem_iUnion.2 ⟨⟨(m, T), hT⟩, hx⟩
  · unfold IsRefinement
    intro p
    obtain ⟨s, hs⟩ := p.2
    exact ⟨s, (hfam p.1.1).2.2 p.1.2 s hs⟩
  · unfold IsSigmaLocallyFiniteFamily
    refine ⟨fun n => {p | p.1.1 = n}, fun n => ?_, fun p => ⟨p.1.1, rfl⟩⟩
    have hlf : LocallyFinite (stSeq step n).2 := locallyFiniteFamily_iff.1 (hfam n).1.locallyFinite
    have hinj : Function.Injective
        (fun s : ↥({p : {p : ℕ × Finset S // p.2.Nonempty} | p.1.1 = n}) => s.1.1.2) := by
      intro s t hst
      apply Subtype.ext
      apply Subtype.ext
      have hs : s.1.1.1 = n := s.2
      have ht : t.1.1.1 = n := t.2
      exact Prod.ext (by omega) hst
    rw [locallyFiniteFamily_iff]
    convert hlf.comp_injective hinj using 1
    funext s
    have h1 : s.1.1.1 = n := s.2
    show (stSeq step s.1.1.1).2 s.1.1.2 = (stSeq step n).2 s.1.1.2
    rw [h1]

end MichaelNagami

/-- Engelking 5.3.3 (Michael-Nagami theorem). A weakly paracompact collectionwise normal space is
paracompact. The hypotheses and conclusion use the glossary notions `IsWeaklyParacompact`,
`IsCollectionwiseNormal` and `IsParacompact`. -/
theorem isParacompact_of_isWeaklyParacompact_of_isCollectionwiseNormal {X : Type u}
    [TopologicalSpace X] (hw : IsWeaklyParacompact X) (hc : IsCollectionwiseNormal X) :
    IsParacompact X := by
  obtain ⟨hT2, hpf⟩ := hw
  obtain ⟨hT1, hcn⟩ := hc
  have hc' : IsCollectionwiseNormal X := ⟨hT1, hcn⟩
  have hnorm : NormalSpace X := by
    refine ⟨fun s t hs ht hd => ?_⟩
    let F : ULift.{u} Bool → Set X := fun b => cond b.down s t
    have hFc : ∀ b, IsClosed (F b) := by
      rintro ⟨b⟩
      cases b
      · exact ht
      · exact hs
    have hF_sub : ∀ b : ULift.{u} Bool, ∀ y ∈ F b, y ∈ s ∪ t := by
      rintro ⟨b⟩ y hy
      cases b
      · exact Or.inr hy
      · exact Or.inl hy
    have hFd : DiscreteFamily F := by
      intro x
      by_cases hxs : x ∈ s
      · have hxt : x ∉ t := Set.disjoint_left.1 hd hxs
        refine ⟨tᶜ, ⟨ht.isOpen_compl, hxt⟩, fun b1 h1 b2 h2 => ?_⟩
        have hb : ∀ b : ULift.{u} Bool, (tᶜ ∩ F b).Nonempty → b = ⟨true⟩ := by
          rintro ⟨b⟩ ⟨y, hyt, hyF⟩
          cases b
          · exact absurd hyF (show y ∉ t from hyt)
          · rfl
        exact (hb b1 h1).trans (hb b2 h2).symm
      by_cases hxt : x ∈ t
      · refine ⟨sᶜ, ⟨hs.isOpen_compl, Set.disjoint_right.1 hd hxt⟩, fun b1 h1 b2 h2 => ?_⟩
        have hb : ∀ b : ULift.{u} Bool, (sᶜ ∩ F b).Nonempty → b = ⟨false⟩ := by
          rintro ⟨b⟩ ⟨y, hys, hyF⟩
          cases b
          · rfl
          · exact absurd hyF (show y ∉ s from hys)
        exact (hb b1 h1).trans (hb b2 h2).symm
      · refine ⟨(s ∪ t)ᶜ, ⟨(hs.union ht).isOpen_compl, fun h => h.elim hxs hxt⟩,
          fun b1 h1 b2 _ => ?_⟩
        obtain ⟨y, hy1, hy2⟩ := h1
        exact absurd (hF_sub b1 y hy2) (show y ∉ s ∪ t from hy1)
    obtain ⟨V, hVo, hFV, hVd⟩ := hcn (ULift.{u} Bool) F hFc hFd
    have hdisj : Disjoint (V ⟨true⟩) (V ⟨false⟩) := by
      rw [Set.disjoint_left]
      intro y hy1 hy2
      obtain ⟨N, ⟨_, hyN⟩, hsub⟩ := hVd y
      have h1 : (N ∩ V ⟨true⟩).Nonempty := ⟨y, hyN, hy1⟩
      have h2 : (N ∩ V ⟨false⟩).Nonempty := ⟨y, hyN, hy2⟩
      have h := hsub h1 h2
      simp at h
    unfold SeparatedNhds
    exact ⟨V ⟨true⟩, V ⟨false⟩, hVo _, hVo _, hFV ⟨true⟩, hFV ⟨false⟩, hdisj⟩
  have := hT1
  have := hnorm
  have : T4Space X := ⟨⟩
  have hX : IsRegularSpace X := isRegularSpace_iff_t3Space.2 inferInstance
  have hTFAE := tfae_paracompact_iff_openSigmaLocallyFinite_iff_locallyFinite_iff_closedLocallyFinite hX
  have h2 : ∀ (S : Type u) (A : S → Set X), IsOpenCover A → ∃ (T : Type u) (B : T → Set X),
      IsOpenCover B ∧ IsRefinement B A ∧ IsSigmaLocallyFiniteFamily B := by
    intro S A hA
    obtain ⟨T0, B0, hB0, hR0, hpf0⟩ := hpf S A hA
    obtain ⟨T, B, hB, hR, hσ⟩ := exists_sigma_refinement_I5_3_3 B0 hB0 hpf0 hc'
    refine ⟨T, B, hB, ?_, hσ⟩
    intro t
    obtain ⟨t0, ht0⟩ := hR t
    obtain ⟨s, hs⟩ := hR0 t0
    exact ⟨s, ht0.trans hs⟩
  exact (hTFAE.out 1 2).mpr h2

end Engelking

end I5_3_3

section I5_3_D_remark_cwn_not_weakly_paracompact

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-cwn-not-weakly-paracompact. The space `W₀` of countable ordinals is collectionwise
normal (the claim is the one of Example 5.1.21, used here as the first ingredient). -/
theorem ordinalW0_collectionwiseNormal_example :
    IsCollectionwiseNormal ↥ordinalW0 :=
  -- `W₀` is countably compact and normal, hence collectionwise normal (Example 5.1.21).
  ordinalW0_isCollectionwiseNormal

/-- Engelking 5.3.D.remark-cwn-not-weakly-paracompact. The space `W₀` of countable ordinals is not weakly
paracompact (the second ingredient is Theorem 5.3.2 together with the non-compactness of `W₀`). -/
theorem ordinalW0_not_isWeaklyParacompact :
    ¬ IsWeaklyParacompact ↥ordinalW0 := by
  -- A weakly paracompact countably compact space is compact (5.3.2), but `W₀` is not compact.
  intro h
  exact not_isCompactSpace_ordinalW0
    (isCompactSpace_of_isCountablyCompactSpace_of_isWeaklyParacompact isCountablyCompactSpace_ordinalW0 h)

/-- Engelking 5.3.D.remark-cwn-not-weakly-paracompact. There exists a collectionwise normal space which is not
weakly paracompact; the witness is the space `W₀` of countable ordinals, placed in the universe where the
ordinal space `W` lives. -/
theorem exists_collectionwiseNormal_not_isWeaklyParacompact :
    ∃ (X : Type 1) (_ : TopologicalSpace X), IsCollectionwiseNormal X ∧ ¬ IsWeaklyParacompact X :=
  ⟨↥ordinalW0, inferInstance, ordinalW0_collectionwiseNormal_example, ordinalW0_not_isWeaklyParacompact⟩

end Engelking

end I5_3_D_remark_cwn_not_weakly_paracompact

section I5_3_D_remark_local_finiteness_needed

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-local-finiteness-needed. For a `T₁`-space `X`, the family of all one-point
subsets of `X` (indexed by the points of `X`) is a cover of `X`. -/
theorem singletonFamily_isCover {X : Type u} [TopologicalSpace X] [T1Space X] :
    IsCover (fun x : X => ({x} : Set X)) := by
  unfold IsCover
  ext x
  simp

/-- Engelking 5.3.D.remark-local-finiteness-needed. For a `T₁`-space `X`, every one-point subset of `X`
is closed. -/
theorem singletonFamily_isClosed {X : Type u} [TopologicalSpace X] [T1Space X] (x : X) :
    IsClosed ({x} : Set X) := by
  exact isClosed_singleton

/-- Engelking 5.3.D.remark-local-finiteness-needed. For a `T₁`-space `X`, the family of all one-point
subsets of `X` is star-finite: each one-point set meets only finitely many members of the family. -/
theorem singletonFamily_isStarFinite {X : Type u} [TopologicalSpace X] [T1Space X] :
    IsStarFinite (fun x : X => ({x} : Set X)) := by
  unfold IsStarFinite
  intro s₀
  apply (Set.finite_singleton s₀).subset
  intro s hs
  simp only [Set.mem_ofPred_eq, Set.nonempty_def, Set.mem_inter_iff, Set.mem_singleton_iff] at hs
  simp only [Set.mem_singleton_iff]
  obtain ⟨y, hy1, hy2⟩ := hs
  exact hy1.symm.trans hy2

/-- Engelking 5.3.D.remark-local-finiteness-needed. For a `T₁`-space `X` and any cover `A` of `X`, the
family of all one-point subsets of `X` refines `A`: each one-point set lies in some member of `A`. -/
theorem singletonFamily_isRefinement {X : Type u} [TopologicalSpace X] [T1Space X] {S : Type*}
    (A : S → Set X) (hA : IsCover A) :
    IsRefinement (fun x : X => ({x} : Set X)) A := by
  unfold IsRefinement
  intro x
  have hcov : ⋃ s, A s = Set.univ := hA
  have hx : x ∈ ⋃ s, A s := by
    rw [hcov]
    exact Set.mem_univ x
  obtain ⟨s, hs⟩ := Set.mem_iUnion.mp hx
  exact ⟨s, Set.singleton_subset_iff.mpr hs⟩

end Engelking

end I5_3_D_remark_local_finiteness_needed

section I5_3_D_remark_theorem_5_1_33_proofs

open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-theorem-5-1-33-proofs (cited: Exercise 5.1.C(b)). Collectionwise normality is
preserved by closed mappings onto a space. -/
def Cited.collectionwiseNormal_of_closedMapping.{v} : Prop :=
  ∀ (X Y : Type v) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsClosedMapping f → Function.Surjective f → IsCollectionwiseNormal X → IsCollectionwiseNormal Y

/-- Engelking 5.3.D.remark-theorem-5-1-33-proofs (cited: Theorem 5.1.33). Paracompactness is preserved by closed
mappings onto a space. This is Theorem 5.1.33 itself. The remark also says that this theorem has a second proof,
obtained by modifying the proof of the invariance of weak paracompactness as in Exercise 5.3.E. That is a claim
about the existence of a proof, which is not expressed here, so this declaration records only the theorem. -/
def Cited.isParacompact_of_closedMapping.{v} : Prop :=
  ∀ (X Y : Type v) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsClosedMapping f → Function.Surjective f → IsParacompact X → IsParacompact Y

/-- Helper: a continuous closed surjection from a normal space onto `Y` makes `Y` normal. Given disjoint
closed `s, t ⊆ Y`, separate their preimages in `X`, and push the complements of the separating open sets
forward as complements of closed images. -/
private theorem normalSpace_of_closedMap_surj {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hcont : Continuous f) (hc : IsClosedMap f) (hs : Function.Surjective f)
    [NormalSpace X] : NormalSpace Y := by
  refine ⟨fun s t hsc htc hd => ?_⟩
  obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ :=
    NormalSpace.normal (f ⁻¹' s) (f ⁻¹' t) (hsc.preimage hcont) (htc.preimage hcont) (hd.preimage f)
  refine ⟨(f '' Uᶜ)ᶜ, (f '' Vᶜ)ᶜ, isOpen_compl_iff.2 (hc _ hU.isClosed_compl),
    isOpen_compl_iff.2 (hc _ hV.isClosed_compl), ?_, ?_, ?_⟩
  · intro y hy hyf
    obtain ⟨x, hxU, rfl⟩ := hyf
    exact hxU (hsU hy)
  · intro y hy hyf
    obtain ⟨x, hxV, rfl⟩ := hyf
    exact hxV (htV hy)
  · rw [Set.disjoint_left]
    intro y hy1 hy2
    obtain ⟨x, rfl⟩ := hs y
    by_cases hxU : x ∈ U
    · exact hy2 ⟨x, fun hxV => Set.disjoint_left.1 hUV hxU hxV, rfl⟩
    · exact hy1 ⟨x, hxU, rfl⟩

/-- Engelking 5.3.D.remark-theorem-5-1-33-proofs. The remark's first claim: combining the invariance of weak
paracompactness under closed mappings (Theorem 5.3.7), the Michael-Nagami theorem (Theorem 5.3.3), and the invariance
of collectionwise normality (Exercise 5.1.C(b)) gives a further proof that paracompactness is invariant under closed
mappings. The hypotheses `hWorrell`, `hMN` and `hCN` stand for Theorem 5.3.7, Theorem 5.3.3 and
Theorem 5.1.18 (paracompact spaces are collectionwise normal), which are other items and are not imported here.
No Hausdorff hypothesis on `Y` is assumed, as in the book. The Hausdorff property that `hWorrell` and `hMN` need
follows from the setting: `X` is Hausdorff, since it is paracompact, hence normal; a closed continuous surjective
image of a normal space is normal, and `Y` is `T₁` since its points are closed images of closed sets. -/
theorem isParacompact_of_closedMapping_via_weakly_paracompact
    (hCWN : Cited.collectionwiseNormal_of_closedMapping.{u})
    (hWorrell : ∀ (A B : Type u) [TopologicalSpace A] [TopologicalSpace B] (g : A → B),
      IsClosedMapping g → Function.Surjective g → IsWeaklyParacompact A → T2Space B →
        IsWeaklyParacompact B)
    (hMN : ∀ (Z : Type u) [TopologicalSpace Z], IsWeaklyParacompact Z → IsCollectionwiseNormal Z →
      IsParacompact Z)
    (hCN : ∀ (Z : Type u) [TopologicalSpace Z], IsParacompact Z → IsCollectionwiseNormal Z)
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedMapping f) (hfs : Function.Surjective f) (hX : IsParacompact X) :
    IsParacompact Y := by
  have hcont : Continuous f := (isClosedMapping_iff.1 hf).1
  have hfc : IsClosedMap f := (isClosedMapping_iff.1 hf).2
  have hXT2 : T2Space X := (isParacompact_iff.1 hX).1
  have hXP : ParacompactSpace X := (isParacompact_iff.1 hX).2
  have := hXT2
  have := hXP
  -- X is normal, since it is paracompact and Hausdorff.
  have hXN : NormalSpace X := inferInstance
  -- Y is T1: each point is the image of a point of X, which is closed.
  have hYT1 : T1Space Y := ⟨fun y => by
    obtain ⟨x, rfl⟩ := hfs y
    have h := hfc _ (isClosed_singleton (x := x))
    rwa [Set.image_singleton] at h⟩
  have := hYT1
  -- Y is normal, hence T4, hence Hausdorff.
  have : NormalSpace Y := normalSpace_of_closedMap_surj hcont hfc hfs
  have : T4Space Y := ⟨⟩
  have hYT2 : T2Space Y := inferInstance
  have hXw : IsWeaklyParacompact X := hX.isWeaklyParacompact
  have hXc : IsCollectionwiseNormal X := hCN X hX
  have hYw : IsWeaklyParacompact Y := hWorrell X Y f (isClosedMapping_iff.2 ⟨hcont, hfc⟩) hfs hXw hYT2
  have hYc : IsCollectionwiseNormal Y := hCWN X Y f hf hfs hXc
  exact hMN Y hYw hYc

end Engelking

end I5_3_D_remark_theorem_5_1_33_proofs

section I5_4_1

open Set Topology
namespace Engelking

universe u

/-- Two disjoint closed sets form a discrete family when indexed by `ULift Bool`. -/
private theorem discrete_pair_bing {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    DiscreteFamily (fun b : ULift.{u} Bool => if b.down then A else B) := by
  intro x
  by_cases hx : x ∈ B
  · refine ⟨Aᶜ, ⟨hA.isOpen_compl, Set.disjoint_right.1 hAB hx⟩, ?_⟩
    intro b hb b' hb'
    have hb0 : b.down = false := by
      obtain ⟨y, hy1, hy2⟩ := hb
      cases hbd : b.down
      · rfl
      · simp only [hbd, ↓reduceIte] at hy2
        exact absurd hy2 hy1
    have hb0' : b'.down = false := by
      obtain ⟨y, hy1, hy2⟩ := hb'
      cases hbd : b'.down
      · rfl
      · simp only [hbd, ↓reduceIte] at hy2
        exact absurd hy2 hy1
    exact ULift.ext (hb0.trans hb0'.symm)
  · refine ⟨Bᶜ, ⟨hB.isOpen_compl, hx⟩, ?_⟩
    intro b hb b' hb'
    have hb0 : b.down = true := by
      obtain ⟨y, hy1, hy2⟩ := hb
      cases hbd : b.down
      · simp only [hbd] at hy2
        exact absurd hy2 hy1
      · rfl
    have hb0' : b'.down = true := by
      obtain ⟨y, hy1, hy2⟩ := hb'
      cases hbd : b'.down
      · simp only [hbd] at hy2
        exact absurd hy2 hy1
      · rfl
    exact ULift.ext (hb0.trans hb0'.symm)

/-- Two distinct members of a discrete family are disjoint. -/
private theorem disjoint_of_discrete {X : Type u} [TopologicalSpace X] {S : Type u} {V : S → Set X}
    (hV : DiscreteFamily V) {a b : S} (hab : a ≠ b) : Disjoint (V a) (V b) := by
  rw [Set.disjoint_left]
  intro y hya hyb
  obtain ⟨N, ⟨hNo, hyN⟩, hsub⟩ := hV y
  have h1 : a ∈ {s | (N ∩ V s).Nonempty} := ⟨y, hyN, hya⟩
  have h2 : b ∈ {s | (N ∩ V s).Nonempty} := ⟨y, hyN, hyb⟩
  exact hab (hsub h1 h2)

/-- A discrete family of subsets indexed by a set of sets is locally finite as a set family. -/
private theorem locallyFiniteSet_range_of_discrete {X : Type u} [TopologicalSpace X] {S : Type u}
    {g : S → Set X} (hg : DiscreteFamily g) : LocallyFiniteSet (Set.range g) := by
  unfold LocallyFiniteSet LocallyFiniteFamily
  intro x
  obtain ⟨N, hN, hsub⟩ := hg x
  refine ⟨N, hN, Set.Subsingleton.finite ?_⟩
  rintro ⟨A, t, rfl⟩ ha ⟨A', t', rfl⟩ ha'
  have h1 : t ∈ {s | (N ∩ g s).Nonempty} := ha
  have h2 : t' ∈ {s | (N ∩ g s).Nonempty} := ha'
  have : t = t' := hsub h1 h2
  subst this
  rfl

/-- The star of a set with respect to a family of open sets is open. -/
private theorem isOpen_starOfSetSet' {X : Type u} [TopologicalSpace X] {𝓦 : Set (Set X)}
    (h𝓦 : ∀ A ∈ 𝓦, IsOpen A) (M : Set X) : IsOpen (starOfSetSet 𝓦 M) := by
  unfold starOfSetSet starOfSet
  exact isOpen_iUnion fun A => isOpen_iUnion fun _ => h𝓦 A.1 A.2

/-- The set `F_{t,i}` of the book's proof of 5.4.1, relative to a well-order `r`:
points outside the star of `X \ U_t` and outside the earlier sets `U_{t'}`. -/
private def bingF {X : Type u} [TopologicalSpace X] {S : Type u} (r : S → S → Prop)
    (U : S → Set X) (W : Set (Set X)) (t : S) : Set X :=
  (starOfSetSet W ((U t)ᶜ) ∪ ⋃ (t' : S) (_ : r t' t), U t')ᶜ

/-- The book's first part: for a collectionwise normal space with a development `W`, every open cover
has an open σ-locally finite refinement. -/
private theorem exists_sigma_refinement_I5_4_1 {X : Type u} [TopologicalSpace X]
    (hCN : ∀ (S : Type u) (F : S → Set X), (∀ s, IsClosed (F s)) → DiscreteFamily F →
      ∃ V : S → Set X, (∀ s, IsOpen (V s)) ∧ (∀ s, F s ⊆ V s) ∧ DiscreteFamily V)
    {W : ℕ → Set (Set X)} (hWc : ∀ i, IsOpenCoverSet (W i))
    (hSt : ∀ (x : X) (U : Set X), IsNbhd x U → ∃ i, starOfPointSet (W i) x ⊆ U)
    (𝒰 : Set (Set X)) (h𝒰 : IsOpenCoverSet 𝒰) :
    ∃ 𝓑 : ℕ → Set (Set X), (∀ n, LocallyFiniteSet (𝓑 n)) ∧
      (∀ n, ∀ B ∈ 𝓑 n, IsOpen B ∧ ∃ A ∈ 𝒰, B ⊆ A) ∧ ∀ x : X, ∃ n, ∃ B ∈ 𝓑 n, x ∈ B := by
  have hcovU : ⋃₀ 𝒰 = univ := h𝒰.1
  have hcovW : ∀ i, ⋃₀ W i = univ := fun i => (hWc i).1
  have hopenU : ∀ A ∈ 𝒰, IsOpen A := h𝒰.2
  have hopenW : ∀ i, ∀ A ∈ W i, IsOpen A := fun i => (hWc i).2
  have memcov : ∀ (𝒱 : Set (Set X)), ⋃₀ 𝒱 = univ → ∀ x : X, ∃ A ∈ 𝒱, x ∈ A := by
    intro 𝒱 h x
    have hx : x ∈ ⋃₀ 𝒱 := by rw [h]; exact mem_univ x
    exact hx
  let U : 𝒰 → Set X := fun t => t.1
  have hUo : ∀ t : 𝒰, IsOpen (U t) := fun t => hopenU t.1 t.2
  have hcov : ∀ x : X, ∃ t : 𝒰, x ∈ U t := by
    intro x
    obtain ⟨A, hA, hxA⟩ := memcov 𝒰 hcovU x
    exact ⟨⟨A, hA⟩, hxA⟩
  have hwf : WellFounded (WellOrderingRel : 𝒰 → 𝒰 → Prop) := (WellOrderingRel.isWellOrder).wf
  let m : X → 𝒰 := fun x => hwf.min {t | x ∈ U t} (hcov x)
  have hm_mem : ∀ x, x ∈ U (m x) := fun x => hwf.min_mem {t | x ∈ U t} (hcov x)
  have hm_min : ∀ (x : X) (t : 𝒰), WellOrderingRel t (m x) → x ∉ U t :=
    fun x t ht hxt => hwf.not_lt_min {t' : 𝒰 | x ∈ U t'} (show t ∈ {t' : 𝒰 | x ∈ U t'} from hxt) ht
  -- the sets F_{t,i} are closed
  have hbF_closed : ∀ (i : ℕ) (t : 𝒰), IsClosed (bingF WellOrderingRel U (W i) t) := by
    intro i t
    unfold bingF
    rw [isClosed_compl_iff]
    exact (isOpen_starOfSetSet' (hopenW i) _).union
      (isOpen_iUnion fun t' => isOpen_iUnion fun _ => hUo t')
  -- and they lie in the members of the cover
  have hbF_sub : ∀ (i : ℕ) (t : 𝒰), bingF WellOrderingRel U (W i) t ⊆ U t := by
    intro i t x hx
    by_contra hxU
    obtain ⟨A, hA, hxA⟩ := memcov (W i) (hcovW i) x
    exact hx (Set.mem_union_left _ (mem_starOfSetSet_iff.2 ⟨A, hA, ⟨x, hxU, hxA⟩, hxA⟩))
  -- the sets F_{t,i} cover X
  have hFcov : ∀ x : X, ∃ i, x ∈ bingF WellOrderingRel U (W i) (m x) := by
    intro x
    obtain ⟨i, hi⟩ := hSt x (U (m x)) ⟨hUo (m x), hm_mem x⟩
    refine ⟨i, ?_⟩
    unfold bingF
    intro hmem
    rcases hmem with hst | hlow
    · obtain ⟨A, hA, ⟨y, hyM, hyA⟩, hxA⟩ := mem_starOfSetSet_iff.1 hst
      exact hyM (hi (mem_starOfPointSet_iff.2 ⟨A, hA, hxA, hyA⟩))
    · obtain ⟨t', ht'⟩ := Set.mem_iUnion.1 hlow
      obtain ⟨hR, hxt'⟩ := Set.mem_iUnion.1 ht'
      exact hm_min x t' hR hxt'
  -- for fixed `i` the family `F_{·,i}` is discrete
  have hdisc : ∀ i : ℕ, DiscreteFamily (fun t : 𝒰 => bingF WellOrderingRel U (W i) t) := by
    intro i x
    have hxSt : x ∈ starOfPointSet (W i) x := by
      obtain ⟨A, hA, hxA⟩ := memcov (W i) (hcovW i) x
      exact mem_starOfPointSet_iff.2 ⟨A, hA, hxA, hxA⟩
    have hNo : IsOpen (U (m x) ∩ starOfPointSet (W i) x) :=
      (hUo (m x)).inter (isOpen_starOfSetSet' (hopenW i) _)
    refine ⟨U (m x) ∩ starOfPointSet (W i) x, ⟨hNo, hm_mem x, hxSt⟩, ?_⟩
    have key : ∀ t : 𝒰, (U (m x) ∩ starOfPointSet (W i) x ∩
        bingF WellOrderingRel U (W i) t).Nonempty → t = m x := by
      rintro t ⟨y, ⟨hyU, hySt⟩, hyF⟩
      rcases trichotomous_of WellOrderingRel t (m x) with hlt | heq | hgt
      · exfalso
        obtain ⟨A, hA, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hySt
        have hxnot : x ∉ U t := hm_min x t hlt
        exact hyF (Set.mem_union_left _
          (mem_starOfSetSet_iff.2 ⟨A, hA, ⟨x, hxnot, hxA⟩, hyA⟩))
      · exact heq
      · exfalso
        exact hyF (Set.mem_union_right _ (Set.mem_iUnion.2 ⟨m x, Set.mem_iUnion.2 ⟨hgt, hyU⟩⟩))
    intro t1 h1 t2 h2
    exact (key t1 h1).trans (key t2 h2).symm
  -- apply collectionwise normality to each `F_{·,i}`
  have hex : ∀ i : ℕ, ∃ V : 𝒰 → Set X, (∀ t, IsOpen (V t)) ∧
      (∀ t, bingF WellOrderingRel U (W i) t ⊆ V t) ∧ DiscreteFamily V := fun i =>
    hCN (↥𝒰) (fun t => bingF WellOrderingRel U (W i) t) (fun t => hbF_closed i t) (hdisc i)
  choose V hVo hVF hVd using hex
  -- shrink to the members of the cover
  have hVsh : ∀ n : ℕ, DiscreteFamily (fun t : 𝒰 => V n t ∩ U t) := by
    intro n x
    obtain ⟨N, hN, hsub⟩ := hVd n x
    refine ⟨N, hN, hsub.anti ?_⟩
    rintro t ⟨y, hy1, hy2, -⟩
    show (N ∩ V n t).Nonempty
    exact ⟨y, hy1, hy2⟩
  refine ⟨fun n => Set.range (fun t : 𝒰 => V n t ∩ U t),
    fun n => locallyFiniteSet_range_of_discrete (hVsh n), ?_, ?_⟩
  · intro n B hB
    obtain ⟨t, rfl⟩ := hB
    exact ⟨(hVo n t).inter (hUo t), t.1, t.2, Set.inter_subset_right⟩
  · intro x
    obtain ⟨i, hxF⟩ := hFcov x
    exact ⟨i, V i (m x) ∩ U (m x), ⟨m x, rfl⟩, hVF i (m x) hxF, hm_mem x⟩

/-- A metric on `Y` gives, for each discrete closed family, a pairwise disjoint open expansion. -/
private theorem metric_expansion {Y : Type u} [MetricSpace Y] (S : Type u) (F : S → Set Y)
    (hF : ∀ s, IsClosed (F s)) (hd : DiscreteFamily F) :
    ∃ U : S → Set Y, (∀ s, IsOpen (U s)) ∧ (∀ s, F s ⊆ U s) ∧
      ∀ s s' : S, s ≠ s' → U s ∩ U s' = ∅ := by
  have hdisj : ∀ s t : S, t ≠ s → Disjoint (F s) (F t) := by
    intro s t hts
    refine Set.disjoint_left.2 fun y hys hyt => hts ?_
    obtain ⟨N, ⟨hNo, hyN⟩, hsub⟩ := hd y
    have h1 : s ∈ {r | (N ∩ F r).Nonempty} := ⟨y, hyN, hys⟩
    have h2 : t ∈ {r | (N ∩ F r).Nonempty} := ⟨y, hyN, hyt⟩
    exact (hsub h1 h2).symm
  obtain ⟨G, hG⟩ : ∃ G : S → Set Y, ∀ s, G s = ⋃ t : {t : S // t ≠ s}, F t.1 :=
    ⟨fun s => ⋃ t : {t : S // t ≠ s}, F t.1, fun s => rfl⟩
  have hLF : LocallyFinite (fun t : S => F t) := locallyFiniteFamily_iff.1 hd.locallyFinite
  have hGc : ∀ s, IsClosed (G s) := fun s => by
    rw [hG s]
    exact (hLF.comp_injective (Subtype.val_injective (p := fun t : S => t ≠ s))).isClosed_iUnion
      (fun t => hF t.1)
  refine ⟨fun s => {y | Metric.infEDist y (F s) < Metric.infEDist y (G s)}, ?_, ?_, ?_⟩
  · intro s
    exact isOpen_lt Metric.continuous_infEDist Metric.continuous_infEDist
  · intro s y hy
    show Metric.infEDist y (F s) < Metric.infEDist y (G s)
    rw [Metric.infEDist_zero_of_mem hy]
    refine Metric.infEDist_pos_iff_notMem_closure.2 fun hc => ?_
    rw [(hGc s).closure_eq, hG s] at hc
    obtain ⟨t, hyt⟩ := Set.mem_iUnion.1 hc
    exact Set.disjoint_left.1 (hdisj s t.1 t.2) hy hyt
  · intro s t hst
    refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
    obtain ⟨h1, h2⟩ := hy
    have h1' : Metric.infEDist y (F s) < Metric.infEDist y (G s) := h1
    have h2' : Metric.infEDist y (F t) < Metric.infEDist y (G t) := h2
    have hFt : F t ⊆ G s := by
      intro z hz
      rw [hG s]
      exact Set.mem_iUnion.2 ⟨⟨t, hst.symm⟩, hz⟩
    have hFs : F s ⊆ G t := by
      intro z hz
      rw [hG t]
      exact Set.mem_iUnion.2 ⟨⟨s, hst⟩, hz⟩
    have a1 : Metric.infEDist y (G s) ≤ Metric.infEDist y (F t) := Metric.infEDist_anti hFt
    have a2 : Metric.infEDist y (G t) ≤ Metric.infEDist y (F s) := Metric.infEDist_anti hFs
    exact lt_irrefl _ (((h1'.trans_le a1).trans h2').trans_le a2)

/-- In a metric space, the balls of radii `1/(i+1)` form a development. -/
private theorem metric_isDevelopment {Y : Type u} [MetricSpace Y] :
    IsDevelopment (fun i : ℕ => Set.range (fun y : Y => Metric.ball y (1 / ((i : ℝ) + 1)))) := by
  refine And.intro (fun i => And.intro ?_ ?_) ?_
  · exact Set.eq_univ_of_forall fun y =>
      ⟨Metric.ball y _, ⟨y, rfl⟩, Metric.mem_ball_self (by positivity)⟩
  · rintro _ ⟨y, rfl⟩
    exact Metric.isOpen_ball
  · intro x U hU
    obtain ⟨hUo, hxU⟩ := hU
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
    refine ⟨n, fun z hz => hball ?_⟩
    obtain ⟨A, hA, hxA, hzA⟩ := mem_starOfPointSet_iff.1 hz
    obtain ⟨c, rfl⟩ := hA
    simp only [Metric.mem_ball] at hxA hzA ⊢
    have h1 := dist_triangle x c z
    rw [dist_comm c z] at h1
    rw [dist_comm]
    linarith

/-- Engelking 5.4.1. (Bing's metrization criterion.) A topological space is metrizable if and only if it is
collectionwise normal and has a development. -/
theorem isMetrizable_iff_collectionwiseNormal_and_development
    (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔ IsCollectionwiseNormal X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W := by
  constructor
  · intro hM
    have hMS : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hM
    have hT1 : T1Space X := inferInstance
    let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
    refine ⟨(isCollectionwiseNormal_iff_exists_pairwise_disjoint_open_expansion).2
      (fun S F hF hd => metric_expansion S F hF hd), _, metric_isDevelopment⟩
  · rintro ⟨hC, W, hdev⟩
    obtain ⟨hT1, hCN⟩ := hC
    obtain ⟨hWc, hSt⟩ := hdev
    have hreg : IsRegularSpace X := by
      unfold IsRegularSpace
      refine ⟨hT1, fun x F hF hxF => ?_⟩
      have hcl : IsClosed ({x} : Set X) := isClosed_singleton
      let Fam : ULift.{u} Bool → Set X := fun b => if b.down then {x} else F
      have hFam : ∀ b, IsClosed (Fam b) := fun b => by
        show IsClosed (if b.down then ({x} : Set X) else F)
        split <;> assumption
      have hdF : DiscreteFamily Fam :=
        discrete_pair_bing hcl hF (Set.disjoint_singleton_left.2 hxF)
      obtain ⟨V, hVo, hVF, hVd⟩ := hCN (ULift.{u} Bool) Fam hFam hdF
      have hne : (ULift.up.{u} true) ≠ ULift.up.{u} false := by simp
      refine ⟨V (ULift.up true), V (ULift.up false), hVo _, hVo _,
        hVF (ULift.up true) (by simp [Fam]), ?_, Set.disjoint_iff_inter_eq_empty.1
          (disjoint_of_discrete hVd hne)⟩
      intro y hy
      exact hVF (ULift.up false) (by simpa [Fam] using hy)
    choose Bf hBlf hBref hBcov using fun i => exists_sigma_refinement_I5_4_1 hCN hWc hSt (W i) (hWc i)
    refine (isMetrizable_iff_isRegularSpace_and_exists_isBase_isSigmaLocallyFiniteSet X).2
      ⟨hreg, ⋃ i, ⋃ n, Bf i n, ?_, ?_⟩
    · unfold IsBase
      refine ⟨?_, ?_⟩
      · intro A hA
        obtain ⟨i, hA⟩ := Set.mem_iUnion.1 hA
        obtain ⟨n, hA⟩ := Set.mem_iUnion.1 hA
        exact (hBref i n A hA).1
      · intro V hV _
        refine ⟨{A | A ∈ ⋃ i, ⋃ n, Bf i n ∧ A ⊆ V}, fun A hA => hA.1, ?_⟩
        apply Set.Subset.antisymm
        · intro x hx
          obtain ⟨i, hi⟩ := hSt x V ⟨hV, hx⟩
          obtain ⟨n, B, hB, hxB⟩ := hBcov i x
          obtain ⟨A', hA', hBA'⟩ := (hBref i n B hB).2
          have hA'V : A' ⊆ V := fun z hz =>
            hi (mem_starOfPointSet_iff.2 ⟨A', hA', hBA' hxB, hz⟩)
          exact Set.mem_sUnion.2 ⟨B, ⟨Set.mem_iUnion.2 ⟨i, Set.mem_iUnion.2 ⟨n, hB⟩⟩,
            fun z hz => hA'V (hBA' hz)⟩, hxB⟩
        · exact Set.sUnion_subset fun A hA => hA.2
    · unfold IsSigmaLocallyFiniteSet
      refine ⟨fun k => Bf (Nat.unpair k).1 (Nat.unpair k).2, fun k => hBlf _ _, ?_⟩
      ext A
      constructor
      · intro hA
        obtain ⟨i, hA⟩ := Set.mem_iUnion.1 hA
        obtain ⟨n, hA⟩ := Set.mem_iUnion.1 hA
        exact Set.mem_iUnion.2 ⟨Nat.pair i n, by simpa only [Nat.unpair_pair] using hA⟩
      · intro hA
        obtain ⟨k, hA⟩ := Set.mem_iUnion.1 hA
        exact Set.mem_iUnion.2 ⟨(Nat.unpair k).1, Set.mem_iUnion.2 ⟨(Nat.unpair k).2, hA⟩⟩

end Engelking

end I5_4_1

section I5_4_2

open Set Topology
namespace Engelking

universe u

/-- The open sets of a family of open sets: the star of any set with respect to it is open. -/
private theorem isOpen_starOfSetSet_of_open {X : Type u} [TopologicalSpace X] {𝓦 : Set (Set X)}
    (h𝓦 : ∀ B ∈ 𝓦, IsOpen B) (M : Set X) : IsOpen (starOfSetSet 𝓦 M) := by
  refine isOpen_iff_forall_mem_open.2 fun z hz => ?_
  obtain ⟨B, hB, hne, hzB⟩ := mem_starOfSetSet_iff.1 hz
  exact ⟨B, fun w hw => mem_starOfSetSet_iff.2 ⟨B, hB, hne, hw⟩, h𝓦 B hB, hzB⟩

/-- Stars are monotone in the set they are taken of. -/
private theorem starOfSetSet_mono {X : Type u} {𝓦 : Set (Set X)} {M M' : Set X} (h : M ⊆ M') :
    starOfSetSet 𝓦 M ⊆ starOfSetSet 𝓦 M' := by
  intro y hy
  obtain ⟨B, hB, ⟨p, hpM, hpB⟩, hyB⟩ := mem_starOfSetSet_iff.1 hy
  exact mem_starOfSetSet_iff.2 ⟨B, hB, ⟨p, h hpM, hpB⟩, hyB⟩

/-- A cover of the whole space meets every point. -/
private theorem exists_mem_of_isCoverSet {X : Type u} {𝓐 : Set (Set X)} (h : IsCoverSet 𝓐) (x : X) :
    ∃ A ∈ 𝓐, x ∈ A := by
  have hx : x ∈ ⋃₀ 𝓐 := by
    have h' : ⋃₀ 𝓐 = univ := h
    rw [h']
    exact mem_univ x
  exact mem_sUnion.1 hx

/-- The balls of radius `1/(n+1)` form a strong development of a metric space. -/
private theorem isStrongDevelopment_balls {X : Type u} [MetricSpace X] :
    IsStrongDevelopment (fun n : ℕ => Set.range fun c : X => Metric.ball c (1 / ((n : ℝ) + 1))) := by
  refine ⟨fun n => ⟨?_, ?_⟩, ?_⟩
  · refine Set.eq_univ_of_forall fun x => mem_sUnion.2
      ⟨Metric.ball x (1 / ((n : ℝ) + 1)), ⟨x, rfl⟩, Metric.mem_ball_self (by positivity)⟩
  · rintro _ ⟨c, rfl⟩
    exact Metric.isOpen_ball
  · intro x U hU
    obtain ⟨hUo, hxU⟩ := hU
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (by positivity : (0 : ℝ) < ε / 4)
    refine ⟨Metric.ball x (ε / 2), ⟨Metric.isOpen_ball, Metric.mem_ball_self (by positivity)⟩, n, ?_⟩
    intro z hz
    obtain ⟨B, hB, ⟨p, hpV, hpB⟩, hzB⟩ := mem_starOfSetSet_iff.1 hz
    obtain ⟨c, rfl⟩ := hB
    have h1 := Metric.mem_ball.1 hpV
    have h2 := Metric.mem_ball.1 hpB
    have h3 := Metric.mem_ball.1 hzB
    have h4 := dist_triangle4 z c p x
    have h5 := dist_comm c p
    apply hball
    rw [Metric.mem_ball]
    linarith

/-- Engelking 5.4.2, the easy part of the forward direction in a form using `StarSet`: a
development coming from pairwise disjoint open expansions. The key combinatorial step: given a
discrete family of closed sets and a strong development, build the disjoint open expansion. -/
private theorem exists_disjoint_open_expansion {X : Type u} [TopologicalSpace X]
    {W : ℕ → Set (Set X)} (hWo : ∀ i, IsOpenCoverSet (W i))
    (hdev : ∀ (x : X) (U : Set X), IsNbhd x U →
      ∃ V : Set X, IsNbhd x V ∧ ∃ i : ℕ, starOfSetSet (W i) V ⊆ U)
    (S : Type u) (F : S → Set X) (hF : ∀ s, IsClosed (F s)) (hd : DiscreteFamily F) :
    ∃ U : S → Set X, (∀ s, IsOpen (U s)) ∧ (∀ s, F s ⊆ U s) ∧
      ∀ s s' : S, s ≠ s' → U s ∩ U s' = ∅ := by
  have hlf : LocallyFinite F := locallyFiniteFamily_iff.1 hd.locallyFinite
  -- `G s` is the union of the members of the family other than `F s`.
  obtain ⟨G, hG⟩ : ∃ G : S → Set X, ∀ s, G s = ⋃ (t : S) (_ : t ≠ s), F t :=
    ⟨fun s => ⋃ (t : S) (_ : t ≠ s), F t, fun _ => rfl⟩
  have mem_G : ∀ s y, y ∈ G s ↔ ∃ t, t ≠ s ∧ y ∈ F t := by
    intro s y
    rw [hG]
    simp only [mem_iUnion, exists_prop]
  have hGc : ∀ s, IsClosed (G s) := by
    intro s
    have h1 : G s = ⋃ t : {t : S // t ≠ s}, F t.1 := by
      ext y
      rw [mem_G]
      constructor
      · rintro ⟨t, ht, hy⟩
        exact mem_iUnion.2 ⟨⟨t, ht⟩, hy⟩
      · intro hy
        obtain ⟨⟨t, ht⟩, hy⟩ := mem_iUnion.1 hy
        exact ⟨t, ht, hy⟩
    rw [h1]
    exact (hlf.comp_injective Subtype.val_injective).isClosed_iUnion fun t => hF t.1
  -- A point of `F s` lies in no other member of the family.
  have hxnot : ∀ s x, x ∈ F s → x ∉ G s := by
    intro s x hx hxG
    obtain ⟨t, hts, hxt⟩ := (mem_G s x).1 hxG
    obtain ⟨U, hU, hsub⟩ := hd x
    have h1 : (U ∩ F t).Nonempty := ⟨x, hU.2, hxt⟩
    have h2 : (U ∩ F s).Nonempty := ⟨x, hU.2, hx⟩
    exact hts (hsub h1 h2)
  -- Local choice: for `x ∈ F s`, a neighbourhood `V` and an index `i` with `St(V, W i)` missing `G s`.
  have hloc : ∀ s x, ∃ (V : Set X) (i : ℕ), x ∈ F s →
      (IsOpen V ∧ x ∈ V ∧ ∀ y ∈ starOfSetSet (W i) V, y ∉ G s) := by
    intro s x
    by_cases hx : x ∈ F s
    · obtain ⟨V, hV, i, hi⟩ := hdev x (G s)ᶜ ⟨(hGc s).isOpen_compl, hxnot s x hx⟩
      exact ⟨V, i, fun _ => ⟨hV.1, hV.2, fun y hy => hi hy⟩⟩
    · exact ⟨∅, 0, fun h => absurd h hx⟩
  choose V I hVp using hloc
  -- `A s i = ⋃ {V x : x ∈ F s, I x = i}`.
  obtain ⟨A, hA⟩ : ∃ A : S → ℕ → Set X, ∀ s i,
      A s i = ⋃ (x : X) (_ : x ∈ F s ∧ I s x = i), V s x :=
    ⟨fun s i => ⋃ (x : X) (_ : x ∈ F s ∧ I s x = i), V s x, fun _ _ => rfl⟩
  have mem_A : ∀ s i y, y ∈ A s i ↔ ∃ x, (x ∈ F s ∧ I s x = i) ∧ y ∈ V s x := by
    intro s i y
    rw [hA]
    simp only [mem_iUnion, exists_prop]
  have hAo : ∀ s i, IsOpen (A s i) := by
    intro s i
    rw [hA]
    refine isOpen_iUnion fun x => isOpen_iUnion fun h => ?_
    exact (hVp s x h.1).1
  have hcov : ∀ s x, x ∈ F s → x ∈ A s (I s x) := fun s x hx =>
    (mem_A s (I s x) x).2 ⟨x, ⟨hx, rfl⟩, (hVp s x hx).2.1⟩
  have hSt : ∀ i (M : Set X), IsOpen (starOfSetSet (W i) M) := fun i M =>
    isOpen_starOfSetSet_of_open (fun B hB => (hWo i).2 B hB) M
  -- The sets `A t i` (`t ≠ s`) miss the star of `F s`.
  have hP2 : ∀ t i y, y ∈ A t i → y ∉ starOfSetSet (W i) (G t) := by
    intro t i y hy hyS
    obtain ⟨x, ⟨hxF, hxI⟩, hyV⟩ := (mem_A t i y).1 hy
    have hw := (hVp t x hxF).2.2
    rw [hxI] at hw
    obtain ⟨B, hB, ⟨g, hgG, hgB⟩, hyB⟩ := mem_starOfSetSet_iff.1 hyS
    exact hw g (mem_starOfSetSet_iff.2 ⟨B, hB, ⟨y, hyV, hyB⟩, hgB⟩) hgG
  have hQ1 : ∀ s t i, s ≠ t → ∀ y ∈ A t i, y ∉ starOfSetSet (W i) (F s) := by
    intro s t i hst y hy hyS
    apply hP2 t i y hy
    exact starOfSetSet_mono (fun x hx => (mem_G t x).2 ⟨s, hst, hx⟩) hyS
  -- `H s i` is the union of the `A t i` over `t ≠ s`.
  obtain ⟨H, hH⟩ : ∃ H : S → ℕ → Set X, ∀ s i, H s i = ⋃ (t : S) (_ : t ≠ s), A t i :=
    ⟨fun s i => ⋃ (t : S) (_ : t ≠ s), A t i, fun _ _ => rfl⟩
  have mem_H : ∀ s i y, y ∈ H s i ↔ ∃ t, t ≠ s ∧ y ∈ A t i := by
    intro s i y
    rw [hH]
    simp only [mem_iUnion, exists_prop]
  -- Engelking's (1): `F s` misses the closure of `H s i`.
  have hcl : ∀ s i x, x ∈ F s → x ∉ closure (H s i) := by
    intro s i x hx hxc
    have hO : Disjoint (starOfSetSet (W i) (F s)) (H s i) := by
      refine Set.disjoint_left.2 fun y hyO hyH => ?_
      obtain ⟨t, hts, hyA⟩ := (mem_H s i y).1 hyH
      exact hQ1 s t i (Ne.symm hts) y hyA hyO
    have hdisj := hO.closure_right (hSt i (F s))
    obtain ⟨B, hB, hxB⟩ := exists_mem_of_isCoverSet (hWo i).1 x
    have hxO : x ∈ starOfSetSet (W i) (F s) :=
      mem_starOfSetSet_iff.2 ⟨B, hB, ⟨x, hx, hxB⟩, hxB⟩
    exact Set.disjoint_left.1 hdisj hxO hxc
  -- `E s i = A s i \ ⋃_{j ≤ i} cl(H s j)`, and `U s = ⋃_i E s i`.
  obtain ⟨E, hE⟩ : ∃ E : S → ℕ → Set X, ∀ s i,
      E s i = A s i \ ⋃ j ∈ Set.Iic i, closure (H s j) :=
    ⟨fun s i => A s i \ ⋃ j ∈ Set.Iic i, closure (H s j), fun _ _ => rfl⟩
  have hEo : ∀ s i, IsOpen (E s i) := by
    intro s i
    rw [hE]
    exact (hAo s i).sdiff ((Set.finite_Iic i).isClosed_biUnion fun j _ => isClosed_closure)
  obtain ⟨U, hU⟩ : ∃ U : S → Set X, ∀ s, U s = ⋃ i, E s i :=
    ⟨fun s => ⋃ i, E s i, fun _ => rfl⟩
  refine ⟨U, fun s => ?_, fun s x hx => ?_, fun s t hst => ?_⟩
  · rw [hU]
    exact isOpen_iUnion fun i => hEo s i
  · rw [hU]
    refine mem_iUnion.2 ⟨I s x, ?_⟩
    rw [hE]
    refine ⟨hcov s x hx, fun hmem => ?_⟩
    obtain ⟨j, _, hj⟩ := mem_iUnion₂.1 hmem
    exact hcl s j x hx hj
  · ext z
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro hzs hzt
    rw [hU s] at hzs
    rw [hU t] at hzt
    obtain ⟨i, hi⟩ := mem_iUnion.1 hzs
    obtain ⟨j, hj⟩ := mem_iUnion.1 hzt
    rw [hE s i] at hi
    rw [hE t j] at hj
    rcases le_total i j with hij | hji
    · exact hj.2 (mem_iUnion₂.2 ⟨i, Set.mem_Iic.2 hij,
        subset_closure ((mem_H t i z).2 ⟨s, hst, hi.1⟩)⟩)
    · exact hi.2 (mem_iUnion₂.2 ⟨j, Set.mem_Iic.2 hji,
        subset_closure ((mem_H s j z).2 ⟨t, Ne.symm hst, hj.1⟩)⟩)

/-- A strong development on a `T₀`-space makes the space `T₁`. -/
private theorem t1Space_of_strongDevelopment {X : Type u} [TopologicalSpace X] [T0Space X]
    {W : ℕ → Set (Set X)} (hWo : ∀ i, IsOpenCoverSet (W i))
    (hdev : ∀ (x : X) (U : Set X), IsNbhd x U →
      ∃ V : Set X, IsNbhd x V ∧ ∃ i : ℕ, starOfSetSet (W i) V ⊆ U) :
    T1Space X := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  obtain ⟨U, hU, hxor⟩ := (t0Space_iff_exists_isOpen_xor_mem X).1 ‹T0Space X› hxy
  rcases hxor with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact ⟨U, hU, h1, h2⟩
  · obtain ⟨V, hV, i, hi⟩ := hdev y U ⟨hU, h1⟩
    obtain ⟨B, hB, hxB⟩ := exists_mem_of_isCoverSet (hWo i).1 x
    exact ⟨B, (hWo i).2 B hB, hxB,
      fun hyB => h2 (hi (mem_starOfSetSet_iff.2 ⟨B, hB, ⟨y, hV.2, hyB⟩, hxB⟩))⟩

/-- A strong development on a `T₀`-space makes the space collectionwise normal. -/
private theorem isCollectionwiseNormal_of_strongDevelopment {X : Type u} [TopologicalSpace X]
    [T0Space X] (W : ℕ → Set (Set X)) (hW : IsStrongDevelopment W) :
    IsCollectionwiseNormal X := by
  obtain ⟨hWo, hdev⟩ := hW
  have := t1Space_of_strongDevelopment hWo hdev
  refine (isCollectionwiseNormal_iff_exists_pairwise_disjoint_open_expansion).2 ?_
  intro S F hF hd
  exact exists_disjoint_open_expansion hWo hdev S F hF hd

/-- Engelking 5.4.2 (the Moore metrization theorem). A topological space is metrizable exactly when it is a
`T₀`-space and admits a strong development. -/
theorem isMetrizable_iff_t0_and_exists_isStrongDevelopment (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔ (T0Space X ∧ ∃ W : ℕ → Set (Set X), IsStrongDevelopment W) := by
  constructor
  · intro h
    have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 h
    let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
    exact ⟨inferInstance, _, isStrongDevelopment_balls⟩
  · rintro ⟨hT0, W, hW⟩
    have := hT0
    exact (isMetrizable_iff_collectionwiseNormal_and_development X).2
      ⟨isCollectionwiseNormal_of_strongDevelopment W hW, W, hW.isDevelopment⟩

end Engelking

end I5_4_2

section I5_4_6

open Set Topology
namespace Engelking

universe u

/-! ### Radii `1/(4(k+1))` used in the forward direction -/

/-- The radius of the `k`-th cover in the forward direction. -/
private noncomputable def arhRadius (k : ℕ) : ℝ := 1 / (4 * ((k : ℝ) + 1))

private theorem arhRadius_pos (k : ℕ) : 0 < arhRadius k := by
  unfold arhRadius; positivity

private theorem arhRadius_le {N k : ℕ} (h : N ≤ k) : arhRadius k ≤ arhRadius N := by
  unfold arhRadius
  have hNk : (N : ℝ) ≤ k := by exact_mod_cast h
  apply one_div_le_one_div_of_le (by positivity)
  linarith

private theorem exists_arhRadius_lt {ε : ℝ} (hε : 0 < ε) : ∃ N : ℕ, arhRadius N < ε := by
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  refine ⟨N, ?_⟩
  unfold arhRadius
  rw [div_lt_iff₀ (by positivity)]
  rw [div_lt_iff₀ hε] at hN
  nlinarith

/-! ### Reverse direction: a `T₁`-space with a regular base is regular -/

section Reverse

variable {X : Type u} [TopologicalSpace X]

/-- If `V ⊆ U` and only finitely many base members meet both `V` and `X \ U`, then (for a `T₁`-space)
`cl V ⊆ U`. A point `y` of `cl V \ U` lies in only finitely many base members, all of which meet `V`;
their intersection is an open neighbourhood of `y` missing `V`, a contradiction. -/
private theorem closure_subset_of_finite_members {𝓑 : Set (Set X)} (hB : IsBase 𝓑) [T1Space X]
    {U V : Set X} (hVU : V ⊆ U)
    (hfin : {A ∈ 𝓑 | (A ∩ V).Nonempty ∧ (A ∩ Uᶜ).Nonempty}.Finite) :
    closure V ⊆ U := by
  intro y hy
  by_contra hyU
  have hQfin : {A ∈ 𝓑 | y ∈ A}.Finite := by
    refine hfin.subset ?_
    rintro A ⟨hA𝓑, hyA⟩
    refine ⟨hA𝓑, ?_, ?_⟩
    · obtain ⟨z, hzA, hzV⟩ := mem_closure_iff.1 hy A (hB.1 A hA𝓑) hyA
      exact ⟨z, hzA, hzV⟩
    · exact ⟨y, hyA, hyU⟩
  have hWopen : IsOpen (⋂₀ {A ∈ 𝓑 | y ∈ A}) := hQfin.isOpen_sInter (fun A hA => hB.1 A hA.1)
  have hyW : y ∈ ⋂₀ {A ∈ 𝓑 | y ∈ A} := fun A hA => hA.2
  obtain ⟨z, hzW, hzV⟩ := mem_closure_iff.1 hy _ hWopen hyW
  have hzy : z ≠ y := fun h => hyU (by rw [← h]; exact hVU hzV)
  obtain ⟨𝒜, h𝒜, hsep⟩ := hB.2 {z}ᶜ isOpen_compl_singleton
    ⟨y, fun h => hzy (Set.mem_singleton_iff.1 h).symm⟩
  have hyc : y ∈ ⋃₀ 𝒜 := by
    rw [← hsep]
    exact fun h => hzy (Set.mem_singleton_iff.1 h).symm
  obtain ⟨A, hA𝒜, hyA⟩ := hyc
  have hAz : A ⊆ {z}ᶜ := by
    rw [hsep]
    exact Set.subset_sUnion_of_mem hA𝒜
  have hAQ : A ∈ {A ∈ 𝓑 | y ∈ A} := ⟨h𝒜 hA𝒜, hyA⟩
  exact (hAz (hzW A hAQ)) (Set.mem_singleton z)

/-- A regular base of a `T₁`-space makes the space regular. -/
private theorem isRegularSpace_of_isRegularBase [T1Space X] {𝓑 : Set (Set X)}
    (h𝓑 : IsRegularBase 𝓑) : IsRegularSpace X := by
  obtain ⟨hB, hreg⟩ := h𝓑
  refine ⟨inferInstance, fun x F hF hx => ?_⟩
  obtain ⟨V, hV, hVU, hfin⟩ := hreg x Fᶜ ⟨hF.isOpen_compl, hx⟩
  have hcl : closure V ⊆ Fᶜ := closure_subset_of_finite_members hB hVU hfin
  exact ⟨V, (closure V)ᶜ, hV.1, isClosed_closure.isOpen_compl, hV.2,
    fun y hy hyc => hcl hyc hy,
    Set.disjoint_iff_inter_eq_empty.1 (disjoint_compl_right_iff_subset.2 subset_closure)⟩

/-- In a regular base, only finitely many base members strictly contain a given nonempty base member. -/
private theorem finite_supersets {𝓑 : Set (Set X)} (h𝓑 : IsRegularBase 𝓑) {U : Set X}
    (hUo : IsOpen U) (hUne : U.Nonempty) : {W | W ∈ 𝓑 ∧ U ⊆ W ∧ W ≠ U}.Finite := by
  obtain ⟨x, hx⟩ := hUne
  refine (h𝓑.isPointRegularBase.2 x U ⟨hUo, hx⟩).subset ?_
  rintro W ⟨hW𝓑, hUW, hWU⟩
  refine ⟨hW𝓑, hUW hx, ?_⟩
  by_contra hno
  have hWsub : W ⊆ U := fun w hw => Classical.byContradiction fun hwU => hno ⟨w, hw, hwU⟩
  exact hWU (Set.Subset.antisymm hWsub hUW)

/-- If a nonempty base member `U` is not selected at any stage, then at stage `n` there is a strict
superset `W` of `U` among the base members not selected before stage `n`. -/
private theorem exists_notSelected_superset {𝓑 : Set (Set X)} {Bs : ℕ → Set (Set X)}
    (hBs : IsSeqOf545 𝓑 Bs) {U : Set X} (hU𝓑 : U ∈ 𝓑) (hUne : U.Nonempty) (n : ℕ)
    (hcon : ∀ k, U ∉ Bs k) :
    ∃ W, W ∈ 𝓑 ∧ U ⊆ W ∧ W ≠ U ∧ ∀ k ≤ n, W ∉ Bs k := by
  have hnot : U ∉ maximalMembers ((𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X) := by
    rw [← hBs.2 n]
    exact hcon (n + 1)
  have hUmem : U ∈ (𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X := by
    refine Or.inl ⟨hU𝓑, fun h => ?_⟩
    obtain ⟨k, _, hUk⟩ := Set.mem_iUnion₂.1 h
    exact hcon k hUk
  have hex : ∃ A ∈ (𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X, U ⊆ A ∧ A ≠ U := by
    by_contra hno
    apply hnot
    unfold maximalMembers
    refine ⟨hUmem, fun A hA hUA => ?_⟩
    by_contra hne
    exact hno ⟨A, hA, hUA, hne⟩
  obtain ⟨A, hA, hUA, hne⟩ := hex
  rcases hA with ⟨hA𝓑, hAnot⟩ | hsing
  · exact ⟨A, hA𝓑, hUA, hne, fun k hk hAk => hAnot (Set.mem_iUnion₂.2 ⟨k, hk, hAk⟩)⟩
  · obtain ⟨_, x, rfl⟩ := mem_openSingletons_iff.1 hsing
    obtain ⟨u, hu⟩ := hUne
    have hux : u = x := hUA hu
    have hxU : x ∈ U := by rw [← hux]; exact hu
    have hsub : {x} ⊆ U := fun y hy => by
      rw [Set.mem_singleton_iff.1 hy]
      exact hxU
    exact (hne (Set.Subset.antisymm hsub hUA)).elim

/-- A nonempty base member that is never selected is contained in a never selected base member
which is strictly larger, provided the choice is made among a finite family. -/
private theorem exists_never_selected_superset {𝓑 : Set (Set X)} {Bs : ℕ → Set (Set X)}
    (h𝓑 : IsRegularBase 𝓑) (hBs : IsSeqOf545 𝓑 Bs) {U : Set X} (hU𝓑 : U ∈ 𝓑)
    (hUne : U.Nonempty) (hcon : ∀ k, U ∉ Bs k) :
    ∃ W, W ∈ 𝓑 ∧ U ⊆ W ∧ W ≠ U ∧ ∀ k, W ∉ Bs k := by
  have hUo : IsOpen U := h𝓑.1.1 U hU𝓑
  have hfin := finite_supersets h𝓑 hUo hUne
  choose g hg using fun n => exists_notSelected_superset hBs hU𝓑 hUne n hcon
  have : _root_.Finite {W | W ∈ 𝓑 ∧ U ⊆ W ∧ W ≠ U} := hfin.to_subtype
  let f : ℕ → {W | W ∈ 𝓑 ∧ U ⊆ W ∧ W ≠ U} :=
    fun n => ⟨g n, (hg n).1, (hg n).2.1, (hg n).2.2.1⟩
  obtain ⟨y, hy⟩ := _root_.Finite.exists_infinite_fiber f
  obtain ⟨hy1, hy2, hy3⟩ := y.2
  refine ⟨y.1, hy1, hy2, hy3, fun k => ?_⟩
  obtain ⟨n, hn, hkn⟩ := (Set.infinite_coe_iff.1 hy).exists_gt k
  have hgn : g n = y.1 := congrArg Subtype.val (Set.mem_singleton_iff.1 hn)
  rw [← hgn]
  exact (hg n).2.2.2 k hkn.le

/-- Every nonempty base member occurs in some term of the sequence of 5.4.5. -/
private theorem mem_seq_of_nonempty {𝓑 : Set (Set X)} {Bs : ℕ → Set (Set X)}
    (h𝓑 : IsRegularBase 𝓑) (hBs : IsSeqOf545 𝓑 Bs) {U : Set X} (hU𝓑 : U ∈ 𝓑)
    (hUne : U.Nonempty) : ∃ n, U ∈ Bs n := by
  by_contra hcon
  simp only [not_exists] at hcon
  let G : Set (Set X) := {V | V ∈ 𝓑 ∧ V.Nonempty ∧ (∀ k, V ∉ Bs k) ∧ U ⊆ V}
  have hGfin : G.Finite := by
    refine ((finite_supersets h𝓑 (h𝓑.1.1 U hU𝓑) hUne).insert U).subset ?_
    rintro V ⟨hV𝓑, _, _, hUV⟩
    by_cases hVU : V = U
    · exact Or.inl hVU
    · exact Or.inr ⟨hV𝓑, hUV, hVU⟩
  have hUG : U ∈ G := ⟨hU𝓑, hUne, hcon, subset_rfl⟩
  obtain ⟨V, hVG, hmax⟩ := Set.Finite.exists_maximal hGfin ⟨U, hUG⟩
  obtain ⟨hV𝓑, hVne, hVn, hUV⟩ := hVG
  obtain ⟨W, hW𝓑, hVW, hWV, hWn⟩ :=
    exists_never_selected_superset h𝓑 hBs hV𝓑 hVne hVn
  have hWG : W ∈ G := ⟨hW𝓑, hVne.mono hVW, hWn, hUV.trans hVW⟩
  exact hWV (le_antisymm (hmax hWG hVW) hVW)

/-- A subfamily of a locally finite family is locally finite. -/
private theorem locallyFiniteSet_mono {𝓐 𝓑' : Set (Set X)} (h : LocallyFiniteSet 𝓐)
    (hsub : 𝓑' ⊆ 𝓐) : LocallyFiniteSet 𝓑' := by
  unfold LocallyFiniteSet LocallyFiniteFamily at *
  intro x
  obtain ⟨U, hU, hfin⟩ := h x
  refine ⟨U, hU, ?_⟩
  refine Set.Finite.of_finite_image
    (f := fun s : 𝓑' => (⟨(s : Set X), hsub s.2⟩ : 𝓐)) ?_ ?_
  · refine hfin.subset ?_
    rintro _ ⟨s, hs, rfl⟩
    exact hs
  · intro a _ b _ hab
    have h2 : (a : Set X) = b := congrArg (fun t : 𝓐 => (t : Set X)) hab
    exact Subtype.ext h2

/-- A `T₁`-space with a regular base is metrizable (Nagata-Smirnov, with 5.4.5 for the σ-locally
finite decomposition of the base). -/
private theorem isMetrizable_of_t1_of_isRegularBase [T1Space X] {𝓑 : Set (Set X)}
    (h𝓑 : IsRegularBase 𝓑) : IsMetrizable X := by
  obtain ⟨Bs, hBs⟩ := exists_isSeqOf545 𝓑
  have hreg : IsRegularSpace X := isRegularSpace_of_isRegularBase h𝓑
  refine (isMetrizable_iff_isRegularSpace_and_exists_isBase_isSigmaLocallyFiniteSet X).2
    ⟨hreg, 𝓑 \ {∅}, ?_, ?_⟩
  · obtain ⟨hB, -⟩ := h𝓑
    refine ⟨fun A hA => hB.1 A hA.1, fun V hV hVne => ?_⟩
    obtain ⟨A, hA𝓑, hVA⟩ := hB.2 V hV hVne
    refine ⟨A \ {∅}, fun B hB' => ⟨hA𝓑 hB'.1, hB'.2⟩, ?_⟩
    rw [sUnion_sdiff_singleton_empty]
    exact hVA
  · refine ⟨fun n => Bs n ∩ (𝓑 \ {∅}), fun n => ?_, ?_⟩
    · exact locallyFiniteSet_mono (locallyFiniteSet_of_isSeqOf545_of_isRegularBase h𝓑 hBs n)
        Set.inter_subset_left
    · ext A
      constructor
      · intro hA
        obtain ⟨n, hn⟩ := mem_seq_of_nonempty h𝓑 hBs hA.1 (Set.ne_empty_iff_nonempty.1 hA.2)
        exact Set.mem_iUnion.2 ⟨n, hn, hA⟩
      · intro hA
        obtain ⟨n, hn⟩ := Set.mem_iUnion.1 hA
        exact hn.2

end Reverse

/-! ### Forward direction: a metrizable space has a regular base -/

section Forward

variable {X : Type u} [TopologicalSpace X]

private theorem isOpen_iff_of_metric {ρ : X → X → ℝ}
    (hτ : metricTopology ρ = ‹TopologicalSpace X›) {U : Set X} :
    IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U := by
  have h := @isOpen_metricTopology_iff X ρ U
  rw [hτ] at h
  exact h

/-- Every metrizable space has a regular base and is `T₁`. -/
private theorem t1_and_isRegularBase_of_isMetrizable (hX : IsMetrizable X) :
    T1Space X ∧ ∃ 𝓑 : Set (Set X), IsRegularBase 𝓑 := by
  have hXc : IsMetrizable X := hX
  obtain ⟨ρ, hρ⟩ := hX
  obtain ⟨hm, hτ⟩ := hρ
  obtain ⟨⟨h0, hnn, hsymm, htri⟩, hzero⟩ := hm
  have hcenter : ∀ (x : X) (r : ℝ), 0 < r → x ∈ openBall ρ x r := fun x r hr => by
    show ρ x x < r
    rw [h0]
    exact hr
  have hball : ∀ (x : X) (r : ℝ), IsOpen (openBall ρ x r) := fun x r => by
    rw [isOpen_iff_of_metric hτ]
    intro y hy
    have hy' : ρ x y < r := hy
    refine ⟨r - ρ x y, by linarith, fun z hz => ?_⟩
    show ρ x z < r
    linarith [htri x y z]
  have ht1 : T1Space X := by
    refine ⟨fun x => ?_⟩
    rw [← isOpen_compl_iff, isOpen_iff_of_metric hτ]
    intro y hy
    have hyx : y ≠ x := hy
    have hpos : 0 < ρ y x := lt_of_le_of_ne (hnn y x) (fun h => hyx (hzero y x h.symm))
    refine ⟨ρ y x, hpos, fun z hz => ?_⟩
    intro hzx
    rw [Set.mem_singleton_iff] at hzx
    subst hzx
    exact lt_irrefl _ hz
  have hcov : ∀ k : ℕ, IsOpenCover (fun x : X => openBall ρ x (arhRadius k)) := fun k => by
    unfold IsOpenCover IsCover
    exact ⟨Set.eq_univ_of_forall fun x => Set.mem_iUnion.2 ⟨x, hcenter x _ (arhRadius_pos k)⟩,
      fun x => hball x _⟩
  have href : ∀ k : ℕ, ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧
      IsRefinement V (fun x : X => openBall ρ x (arhRadius k)) ∧ LocallyFiniteFamily V := by
    intro k
    obtain ⟨T, V, hV, hR, hL, -⟩ :=
      exists_openRefinement_locallyFinite_sigmaDiscrete hXc _ (hcov k)
    exact ⟨T, V, hV, hR, hL⟩
  choose T V hVo hVr hVl using href
  -- every point of an open set lies in a member of the base inside that set
  have hsmall : ∀ W : Set X, IsOpen W → ∀ y ∈ W,
      ∃ A ∈ ⋃ k, Set.range (V k), y ∈ A ∧ A ⊆ W := by
    intro W hW y hy
    obtain ⟨r, hr, hWr⟩ := (isOpen_iff_of_metric hτ).1 hW y hy
    obtain ⟨N, hN⟩ := exists_arhRadius_lt (half_pos hr)
    have hc : (⋃ t, V N t) = univ := (hVo N).1
    have hyc : y ∈ ⋃ t, V N t := by
      rw [hc]
      exact Set.mem_univ y
    obtain ⟨t, hyt⟩ := Set.mem_iUnion.1 hyc
    obtain ⟨x, hx⟩ := hVr N t
    refine ⟨V N t, Set.mem_iUnion.2 ⟨N, Set.mem_range.2 ⟨t, rfl⟩⟩, hyt, fun z hz => hWr z ?_⟩
    have h1 : ρ x y < arhRadius N := hx hyt
    have h2 : ρ x z < arhRadius N := hx hz
    have h3 := htri y x z
    have h4 := hsymm y x
    linarith
  have hBase : IsBase (⋃ k, Set.range (V k)) := by
    refine And.intro ?_ ?_
    · intro A hA
      obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hA
      obtain ⟨t, rfl⟩ := Set.mem_range.1 hk
      exact (hVo k).2 t
    · intro W hW _
      refine ⟨{A | A ∈ ⋃ k, Set.range (V k) ∧ A ⊆ W}, fun A hA => hA.1, ?_⟩
      apply Set.Subset.antisymm
      · intro y hy
        obtain ⟨A, hA, hyA, hAW⟩ := hsmall W hW y hy
        exact Set.mem_sUnion.2 ⟨A, ⟨hA, hAW⟩, hyA⟩
      · intro y hy
        obtain ⟨A, hA, hyA⟩ := Set.mem_sUnion.1 hy
        exact hA.2 hyA
  have hReg : IsRegularBase (⋃ k, Set.range (V k)) := by
    refine And.intro hBase ?_
    intro x U hU
    obtain ⟨hUo, hxU⟩ := hU
    obtain ⟨r, hr, hUr⟩ := (isOpen_iff_of_metric hτ).1 hUo x hxU
    obtain ⟨N, hN⟩ := exists_arhRadius_lt (by linarith : (0 : ℝ) < r / 4)
    have hlf : ∀ (k : ℕ) (y : X), ∃ W : Set X, IsNbhd y W ∧ {s | (W ∩ V k s).Nonempty}.Finite :=
      fun k y => hVl k y
    choose Wn hWn using hlf
    set Vn : Set X := openBall ρ x (r / 2) ∩ ⋂ k ∈ Finset.range N, Wn k x with hVn
    have hVn_open : IsOpen Vn :=
      (hball x (r / 2)).inter (isOpen_biInter_finset fun k _ => (hWn k x).1.1)
    have hxVn : x ∈ Vn := by
      refine ⟨?_, Set.mem_iInter₂.2 fun k _ => (hWn k x).1.2⟩
      show ρ x x < r / 2
      rw [h0]
      exact half_pos hr
    have hVnU : Vn ⊆ U := by
      intro y hy
      have hy1 : ρ x y < r / 2 := hy.1
      exact hUr y (by linarith)
    have hfinU : (⋃ k ∈ Finset.range N, (V k) '' {t | (Wn k x ∩ V k t).Nonempty}).Finite := by
      refine Set.Finite.biUnion (Finset.finite_toSet (Finset.range N)) fun k _ => ?_
      exact (hWn k x).2.image _
    refine ⟨Vn, And.intro hVn_open hxVn, hVnU, ?_⟩
    refine hfinU.subset ?_
    rintro A ⟨hA, hAV, hAU⟩
    obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hA
    obtain ⟨t, rfl⟩ := Set.mem_range.1 hk
    by_cases hkN : k < N
    · obtain ⟨z, hzA, hzV⟩ := hAV
      have hzW : z ∈ Wn k x := Set.mem_iInter₂.1 hzV.2 k (Finset.mem_range.2 hkN)
      exact Set.mem_iUnion₂.2 ⟨k, Finset.mem_range.2 hkN,
        Set.mem_image_of_mem _ (show t ∈ {t | (Wn k x ∩ V k t).Nonempty} from ⟨z, hzW, hzA⟩)⟩
    · exfalso
      have hkN' : N ≤ k := not_lt.1 hkN
      obtain ⟨p, hpA, hpV⟩ := hAV
      obtain ⟨q, hqA, hqU⟩ := hAU
      have hp1 : ρ x p < r / 2 := hpV.1
      have hq1 : r ≤ ρ x q := by
        by_contra h
        exact hqU (hUr q (not_le.1 h))
      obtain ⟨z, hz⟩ := hVr k t
      have hpz : ρ z p < arhRadius k := hz hpA
      have hqz : ρ z q < arhRadius k := hz hqA
      have hrad : arhRadius k < r / 4 := lt_of_le_of_lt (arhRadius_le hkN') hN
      have h5 := htri x p q
      have h6 := htri p z q
      have h7 := hsymm p z
      linarith
  exact ⟨ht1, _, hReg⟩

end Forward

/-- Engelking 5.4.6 (the Arhangel'skiĭ metrization theorem). A topological space is metrizable exactly when
it is a `T₁`-space and has a regular base. -/
theorem isMetrizable_iff_t1_and_exists_isRegularBase (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔ (T1Space X ∧ ∃ 𝓑 : Set (Set X), IsRegularBase 𝓑) := by
  constructor
  · intro hX
    exact t1_and_isRegularBase_of_isMetrizable hX
  · rintro ⟨ht1, 𝓑, h𝓑⟩
    have := ht1
    exact isMetrizable_of_t1_of_isRegularBase h𝓑

end Engelking

end I5_4_6

section I5_4_8

open Set Topology
namespace Engelking

universe u

/-- Two disjoint closed sets form a discrete family when indexed by `ULift Bool`: the index `true`
stands for the first set and `false` for the second. The neighbourhood used at a point is the complement
of the set not containing it. -/
private theorem i548_discrete_pair {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    DiscreteFamily (fun b : ULift.{u} Bool => if b.down then A else B) := by
  intro x
  by_cases hxB : x ∈ B
  · -- `x ∉ A`, so `Aᶜ` is a neighbourhood of `x` missing `A`, hence meeting only the second set.
    refine ⟨Aᶜ, ⟨hA.isOpen_compl, fun hxA => Set.disjoint_left.1 hAB hxA hxB⟩, ?_⟩
    intro s hs t ht
    have key : ∀ b : ULift.{u} Bool, (Aᶜ ∩ (if b.down then A else B)).Nonempty → b.down = false := by
      rintro b ⟨y, hy1, hy2⟩
      cases h : b.down
      · rfl
      · rw [h] at hy2
        simp at hy2
        exact (hy1 hy2).elim
    exact ULift.ext ((key s hs).trans (key t ht).symm)
  · -- `x ∉ B`, so `Bᶜ` is a neighbourhood of `x` missing `B`, hence meeting only the first set.
    refine ⟨Bᶜ, ⟨hB.isOpen_compl, hxB⟩, ?_⟩
    intro s hs t ht
    have key : ∀ b : ULift.{u} Bool, (Bᶜ ∩ (if b.down then A else B)).Nonempty → b.down = true := by
      rintro b ⟨y, hy1, hy2⟩
      cases h : b.down
      · rw [h] at hy2
        simp at hy2
        exact (hy1 hy2).elim
      · rfl
    exact ULift.ext ((key s hs).trans (key t ht).symm)

/-- In a collectionwise normal space, two disjoint closed sets have disjoint open neighbourhoods. -/
private theorem i548_separate {X : Type u} [TopologicalSpace X] (hCWN : IsCollectionwiseNormal X)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
  obtain ⟨-, hC⟩ := hCWN
  obtain ⟨V, hVo, hVF, hVd⟩ := hC (ULift.{u} Bool) (fun b => if b.down then A else B)
    (fun b => by split_ifs <;> assumption) (i548_discrete_pair hA hB hAB)
  refine ⟨V (ULift.up true), V (ULift.up false), hVo _, hVo _, ?_, ?_, ?_⟩
  · simpa using hVF (ULift.up true)
  · simpa using hVF (ULift.up false)
  · refine Set.disjoint_left.2 fun x hx1 hx2 => ?_
    obtain ⟨U, hU, hsub⟩ := hVd x
    have h := hsub (show ULift.up true ∈ {s : ULift.{u} Bool | (U ∩ V s).Nonempty} from ⟨x, hU.2, hx1⟩)
      (show ULift.up false ∈ {s : ULift.{u} Bool | (U ∩ V s).Nonempty} from ⟨x, hU.2, hx2⟩)
    simp at h

/-- Engelking 5.4.8 (Alexandroff's metrization criterion). A topological space is metrizable exactly when it is
collectionwise normal and has a point-regular base. -/
theorem isMetrizable_iff_collectionwiseNormal_and_exists_isPointRegularBase
    (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔ IsCollectionwiseNormal X ∧ ∃ 𝓑 : Set (Set X), IsPointRegularBase 𝓑 := by
  constructor
  · intro hM
    -- Metrizable spaces are collectionwise normal (Bing), and have a regular base (5.4.6), which is
    -- in particular point-regular.
    have hCWN : IsCollectionwiseNormal X :=
      ((isMetrizable_iff_collectionwiseNormal_and_development X).1 hM).1
    obtain ⟨-, 𝓑, h𝓑⟩ := (isMetrizable_iff_t1_and_exists_isRegularBase X).1 hM
    exact ⟨hCWN, 𝓑, h𝓑.isPointRegularBase⟩
  · rintro ⟨hCWN, 𝓑, h𝓑⟩
    -- Collectionwise normal spaces are `T₂`: distinct points are separated by singletons.
    have hT1 : T1Space X := hCWN.1
    have : T2Space X := by
      refine (t2Space_iff X).2 fun x y hxy => ?_
      obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ :=
        i548_separate hCWN isClosed_singleton isClosed_singleton (Set.disjoint_singleton.2 hxy)
      exact ⟨U, V, hU, hV, Set.singleton_subset_iff.1 hxU, Set.singleton_subset_iff.1 hyV, hUV⟩
    -- Lemma 5.4.7 gives a development, and Bing's criterion then gives metrizability.
    obtain ⟨W, hW⟩ := ((hausdorff_tfae_pointRegularBase_weaklyParacompact_development X).1.1 ⟨𝓑, h𝓑⟩).2
    exact (isMetrizable_iff_collectionwiseNormal_and_development X).2 ⟨hCWN, W, hW⟩

end Engelking

end I5_4_8

section I5_4_9

open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u} [TopologicalSpace X]

private theorem i549_refl {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x : X) : ρ x x = 0 :=
  hρ.1.1.1 x

private theorem i549_symm {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y : X) : ρ x y = ρ y x :=
  hρ.1.1.2.2.1 x y

private theorem i549_tri {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y z : X) :
    ρ x z ≤ ρ x y + ρ y z :=
  hρ.1.1.2.2.2 x y z

private theorem i549_isOpen_iff {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {U : Set X} :
    IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U := by
  rw [← hρ.2]
  exact Iff.rfl

private theorem i549_isOpen_ball {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x : X) (r : ℝ) :
    IsOpen (openBall ρ x r) := by
  rw [i549_isOpen_iff hρ]
  intro y hy
  have hy' : ρ x y < r := hy
  refine ⟨r - ρ x y, sub_pos.2 hy', fun z hz => ?_⟩
  have htri := i549_tri hρ x y z
  show ρ x z < r
  linarith

end Helpers

/-- Engelking 5.4.9 (proof, first part). For a metric `ρ` that induces the topology of `X`, the families of
open balls of radii `1 / 2 ^ (j + 1)`, indexed by `j` from 0, form a development of `X` with the union property:
two balls of the next radius that meet lie inside one ball of the previous radius. -/
theorem isDevelopment_metricBalls_union {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ)
    (W : ℕ → Set (Set X)) (hW : ∀ j : ℕ, W j = Set.range (fun x : X => openBall ρ x (1 / 2 ^ (j + 1)))) :
    IsDevelopment W ∧
      ∀ i : ℕ, ∀ W₁ ∈ W (i + 1), ∀ W₂ ∈ W (i + 1), (W₁ ∩ W₂).Nonempty → ∃ W' ∈ W i, W₁ ∪ W₂ ⊆ W' := by
  -- Covers: every point is the centre of a ball of each radius, and balls are open.
  have hcover : ∀ j, IsOpenCoverSet (W j) := by
    intro j
    refine ⟨?_, ?_⟩
    · apply eq_univ_of_forall
      intro x
      rw [mem_sUnion]
      refine ⟨openBall ρ x (1 / 2 ^ (j + 1)), ?_, ?_⟩
      · rw [hW j]
        exact ⟨x, rfl⟩
      · show ρ x x < 1 / 2 ^ (j + 1)
        rw [i549_refl hρ]
        positivity
    · intro A hA
      rw [hW j] at hA
      obtain ⟨x, rfl⟩ := hA
      exact i549_isOpen_ball hρ x _
  -- Stars: a small enough radius gives a star inside any neighbourhood.
  have hstar : ∀ (x : X) (U : Set X), IsNbhd x U → ∃ i, starOfPointSet (W i) x ⊆ U := by
    intro x U hU
    obtain ⟨r, hr, hball⟩ := (i549_isOpen_iff hρ).1 hU.1 x hU.2
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hr (by norm_num : (1 / 2 : ℝ) < 1)
    refine ⟨n, ?_⟩
    have e : 2 * ((1:ℝ) / 2 ^ (n + 1)) = (1 / 2 : ℝ) ^ n := by
      rw [pow_succ, one_div_pow]
      field_simp
    have key : 2 * ((1:ℝ) / 2 ^ (n + 1)) < r := by
      rw [e]
      exact hn
    intro y hy
    obtain ⟨A, hA, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hy
    rw [hW n] at hA
    obtain ⟨z, rfl⟩ := hA
    apply hball y
    have h1 : ρ z x < 1 / 2 ^ (n + 1) := hxA
    have h2 : ρ z y < 1 / 2 ^ (n + 1) := hyA
    have h3 := i549_tri hρ x z y
    have h4 := i549_symm hρ x z
    linarith
  -- Union property: the ball of the previous radius centred at a common point contains both balls.
  have hunion : ∀ i : ℕ, ∀ W₁ ∈ W (i + 1), ∀ W₂ ∈ W (i + 1), (W₁ ∩ W₂).Nonempty → ∃ W' ∈ W i, W₁ ∪ W₂ ⊆ W' := by
    rintro i W₁ h₁ W₂ h₂ ⟨p, hp1, hp2⟩
    rw [hW (i + 1)] at h₁ h₂
    obtain ⟨z₁, rfl⟩ := h₁
    obtain ⟨z₂, rfl⟩ := h₂
    refine ⟨openBall ρ p (1 / 2 ^ (i + 1)), ?_, ?_⟩
    · rw [hW i]
      exact ⟨p, rfl⟩
    · have hp1' : ρ z₁ p < 1 / 2 ^ (i + 1 + 1) := hp1
      have hp2' : ρ z₂ p < 1 / 2 ^ (i + 1 + 1) := hp2
      have e : (1:ℝ) / 2 ^ (i + 1) = 2 * (1 / 2 ^ (i + 1 + 1)) := by
        rw [pow_succ (2:ℝ) (i + 1)]
        field_simp
      intro y hy
      obtain hy | hy := hy
      · show ρ p y < 1 / 2 ^ (i + 1)
        have hy' : ρ z₁ y < 1 / 2 ^ (i + 1 + 1) := hy
        have h3 := i549_tri hρ p z₁ y
        have h4 := i549_symm hρ p z₁
        linarith
      · show ρ p y < 1 / 2 ^ (i + 1)
        have hy' : ρ z₂ y < 1 / 2 ^ (i + 1 + 1) := hy
        have h3 := i549_tri hρ p z₂ y
        have h4 := i549_symm hρ p z₂
        linarith
  refine ⟨?_, hunion⟩
  unfold IsDevelopment
  exact ⟨hcover, hstar⟩

/-- Engelking 5.4.9 (proof, middle step). If a development of a `T₀`-space has the union property, then it is a
strong development: a neighbourhood `V` of a point, taken from the next level, has its star inside any given
neighbourhood `U`. -/
theorem isStrongDevelopment_of_isDevelopment_union {X : Type u} [TopologicalSpace X] (hT0 : T0Space X)
    {W : ℕ → Set (Set X)} (hW : IsDevelopment W)
    (hunion : ∀ i : ℕ, ∀ W₁ ∈ W (i + 1), ∀ W₂ ∈ W (i + 1), (W₁ ∩ W₂).Nonempty → ∃ W' ∈ W i, W₁ ∪ W₂ ⊆ W') :
    IsStrongDevelopment W := by
  have _hT0' := hT0
  unfold IsDevelopment at hW
  obtain ⟨hcov, hD⟩ := hW
  unfold IsStrongDevelopment
  refine ⟨hcov, ?_⟩
  intro x U hU
  obtain ⟨i, hi⟩ := hD x U hU
  have hx : x ∈ ⋃₀ W (i + 1) := by
    rw [(hcov (i + 1)).1]
    exact mem_univ x
  obtain ⟨V, hVW, hxV⟩ := hx
  have hVo : IsOpen V := (hcov (i + 1)).2 V hVW
  refine ⟨V, ⟨hVo, hxV⟩, i + 1, ?_⟩
  intro y hy
  obtain ⟨W₁, hW₁, hmeet, hyW₁⟩ := mem_starOfSetSet_iff.1 hy
  obtain ⟨p, hpV, hpW₁⟩ := hmeet
  obtain ⟨W', hW', hsub⟩ := hunion i V hVW W₁ hW₁ ⟨p, hpV, hpW₁⟩
  have hxW' : x ∈ W' := hsub (Or.inl hxV)
  have hyW' : y ∈ W' := hsub (Or.inr hyW₁)
  exact hi (mem_starOfPointSet_iff.2 ⟨W', hW', hxW', hyW'⟩)

/-- Engelking 5.4.9 (Alexandroff-Urysohn metrization theorem). A topological space is metrizable if and only if it
is a `T₀`-space and has a development `W 0, W 1, …` such that for every index `i` and any two members `W₁, W₂` of
`W (i + 1)` with non-empty intersection there is a member `W'` of `W i` containing `W₁ ∪ W₂`. -/
theorem isMetrizable_iff_t0_and_exists_development_union (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔
      (T0Space X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W ∧
        ∀ i : ℕ, ∀ W₁ ∈ W (i + 1), ∀ W₂ ∈ W (i + 1), (W₁ ∩ W₂).Nonempty → ∃ W' ∈ W i, W₁ ∪ W₂ ⊆ W') := by
  constructor
  · rintro ⟨ρ, hρ⟩
    have hMS : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 ⟨ρ, hρ⟩
    have key := isDevelopment_metricBalls_union hρ
      (fun j => Set.range (fun x : X => openBall ρ x (1 / 2 ^ (j + 1)))) (fun j => rfl)
    exact ⟨inferInstance, _, key.1, key.2⟩
  · rintro ⟨hT0, W, hD, hunion⟩
    have hS := isStrongDevelopment_of_isDevelopment_union hT0 hD hunion
    exact (isMetrizable_iff_t0_and_exists_isStrongDevelopment X).2 ⟨hT0, W, hS⟩

end Engelking

end I5_4_9
