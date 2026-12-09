/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0635.BlockPointFinite
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Separation.Regular

/-!
# Lindelöf scattered subsets of compact spaces with point-countable families are σ-compact

Let `K` be a compact Hausdorff space such that for every point `p` there is a family of open
`F_σ` sets avoiding `p`, covering `K \ {p}`, and point-countable. Then every Lindelöf scattered
subset of `K` is σ-compact.

This is the argument of the proof of Theorem 1.2 of Avilés and Krupski, specialised to a compact
ambient space carrying the required families (for a compact subset of a Σ-product of real lines
the families are their sets `U_{ξ,n}`; there is then no need for the compactifications `K_γ`).
Their induction on the Cantor–Bendixson rank of the subspace is organised here as a minimal
counterexample: call a point `y ∈ Y` *good* if some open `W ∋ y` has `closure W ∩ Y` σ-compact.
If some point is not good, an isolated non-good point `p` and a closed neighbourhood of it give a
Lindelöf scattered set in which only `p` can fail to be good, and the successor step of their
proof (Lemma 2.4, then Lemma 2.3, then compactness) shows that `p` is good after all.

Lemma 2.3 (Tkachuk's Lemma 3.1, whose proof is not reproduced by Avilés and Krupski; Tkachuk's
paper was not read) is proved here by the standard argument with decreasing open approximations.

## Main results

* `isGδ_of_pointFinite`: Lemma 2.3.
* `isSigmaCompact_of_good`: the successor step.
* `isSigmaCompact_of_isLindelof_of_isScatteredSet`: the theorem.

## References

* A. Avilés and M. Krupski, *Every Lindelöf scattered subspace of a Σ-product of real lines is
  σ-compact*, Topology Appl. 363 (2025) 109234 (arXiv:2411.10035), Lemma 2.3 and the proof of
  Theorem 1.2.
* V. V. Tkachuk, *Lindelöf scattered subspaces of nice σ-products are σ-compact*, Houston J.
  Math. 48 (2022) 171–181, Lemma 3.1 (cited via Avilés and Krupski; not read).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0635

variable {K : Type} [TopologicalSpace K]

/-- **Lemma 2.3** (Tkachuk). If `G t` are `G_δ` sets missing `X`, with an open expansion `V t`
point-finite on `X`, then some `G_δ` set contains every `G t` and misses `X`. -/
theorem isGδ_of_pointFinite {ι : Type} {X : Set K} (V G : ι → Set K)
    (hV : ∀ t, IsOpen (V t)) (hG : ∀ t, IsGδ (G t)) (hGV : ∀ t, G t ⊆ V t)
    (hGX : ∀ t, Disjoint (G t) X) (hfin : ∀ x ∈ X, {t | x ∈ V t}.Finite) :
    ∃ G' : Set K, IsGδ G' ∧ (⋃ t, G t) ⊆ G' ∧ Disjoint G' X := by
  classical
  choose O hO hGO using fun t ↦ isGδ_iff_eq_iInter_nat.1 (hG t)
  let P : ι → ℕ → Set K := fun t n ↦ V t ∩ ⋂ i ∈ Finset.range (n + 1), O t i
  have hP : ∀ t n, IsOpen (P t n) := fun t n ↦
    (hV t).inter (isOpen_biInter_finset fun i _ ↦ hO t i)
  refine ⟨⋂ n, ⋃ t, P t n, IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion fun t ↦ hP t n,
    ?_, ?_⟩
  · intro y hy
    obtain ⟨t, hyt⟩ := mem_iUnion.1 hy
    have hyO : y ∈ ⋂ n, O t n := hGO t ▸ hyt
    exact mem_iInter.2 fun n ↦ mem_iUnion.2 ⟨t, hGV t hyt,
      mem_iInter₂.2 fun i _ ↦ mem_iInter.1 hyO i⟩
  · rw [Set.disjoint_left]
    intro x hxG hxX
    have hnot : ∀ t, x ∈ V t → ∃ i, x ∉ O t i := by
      intro t _
      by_contra hcon
      push Not at hcon
      have : x ∈ G t := hGO t ▸ mem_iInter.2 hcon
      exact Set.disjoint_left.1 (hGX t) this hxX
    choose! idx hidx using hnot
    let N := (hfin x hxX).toFinset.sup idx
    obtain ⟨t, hxV, hxO⟩ := mem_iUnion.1 (mem_iInter.1 hxG N)
    have hle : idx t ≤ N := Finset.le_sup ((hfin x hxX).mem_toFinset.2 hxV)
    exact hidx t hxV (mem_iInter₂.1 hxO (idx t) (Finset.mem_range.2 (Nat.lt_succ_of_le hle)))

/-- The intersection of a σ-compact set with a closed set is σ-compact. -/
theorem IsSigmaCompact.inter_isClosed {s t : Set K} (hs : IsSigmaCompact s)
    (ht : IsClosed t) : IsSigmaCompact (s ∩ t) := by
  obtain ⟨c, hc, rfl⟩ := hs
  exact ⟨fun n ↦ c n ∩ t, fun n ↦ (hc n).inter_right ht, by rw [iUnion_inter]⟩

/-- A point `y` of `Y` is *good* if it has an open neighbourhood `W` with `closure W ∩ Y`
σ-compact. -/
def IsGoodPoint (Y : Set K) (y : K) : Prop :=
  ∃ W : Set K, IsOpen W ∧ y ∈ W ∧ IsSigmaCompact (closure W ∩ Y)

/-- If every point of `F ∩ Y` is good, `F` is closed and `Y` is Lindelöf, then `F ∩ Y` is
σ-compact. -/
theorem isSigmaCompact_inter_of_good {Y F : Set K} (hY : IsLindelof Y) (hF : IsClosed F)
    (hgood : ∀ y ∈ Y ∩ F, IsGoodPoint Y y) : IsSigmaCompact (F ∩ Y) := by
  choose W hWo hyW hWs using hgood
  let W' : ↥(Y ∩ F) → Set K := fun y ↦ W y.val y.property
  obtain ⟨r, hr, hcov⟩ := (hY.inter_right hF).elim_countable_subcover W'
    (fun y ↦ hWo _ _) fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, hyW y hy⟩
  have heq : F ∩ Y = ⋃ y ∈ r, (closure (W' y) ∩ Y) ∩ F := by
    apply Subset.antisymm
    · intro z hz
      obtain ⟨y, hyr, hzy⟩ := mem_iUnion₂.1 (hcov ⟨hz.2, hz.1⟩)
      exact mem_iUnion₂.2 ⟨y, hyr, ⟨subset_closure hzy, hz.2⟩, hz.1⟩
    · exact iUnion₂_subset fun y _ _ ⟨⟨_, hzY⟩, hzF⟩ ↦ ⟨hzF, hzY⟩
  rw [heq]
  exact isSigmaCompact_biUnion hr fun y _ ↦ IsSigmaCompact.inter_isClosed (hWs _ _) hF

/-- A family of open `F_σ` sets avoiding `p`, covering the complement of `p`, and
point-countable: the family `U` of the proof of Theorem 1.2 of Avilés and Krupski. -/
def IsPointFamily (p : K) (𝒰 : Set (Set K)) : Prop :=
  (∀ U ∈ 𝒰, IsOpen U ∧ ∃ F : ℕ → Set K, (∀ n, IsClosed (F n) ∧ p ∉ F n) ∧ U = ⋃ n, F n) ∧
    ⋃₀ 𝒰 = {p}ᶜ ∧ ∀ x, {U ∈ 𝒰 | x ∈ U}.Countable

/-- A set whose complement in a compact space is a `G_δ` set is σ-compact. -/
theorem isSigmaCompact_of_isGδ_compl [CompactSpace K] {Y : Set K} (h : IsGδ Yᶜ) :
    IsSigmaCompact Y := by
  obtain ⟨O, hO, hYO⟩ := isGδ_iff_eq_iInter_nat.1 h
  refine ⟨fun n ↦ (O n)ᶜ, fun n ↦ (hO n).isClosed_compl.isCompact, ?_⟩
  rw [← compl_iInter, ← hYO, compl_compl]

/-- **The successor step of the proof of Theorem 1.2.** Let `Y` be a Lindelöf scattered subset of
a compact Hausdorff space, `p ∈ Y`, and suppose that every point of `Y` other than `p` is good and
that `p` has a family as in `IsPointFamily`. Then `Y` is σ-compact. -/
theorem isSigmaCompact_of_good [CompactSpace K] [T2Space K] {Y : Set K} {p : K}
    (hY : IsLindelof Y) (hsc : IsScatteredSet Y) (hp : p ∈ Y)
    (hgood : ∀ y ∈ Y, y ≠ p → IsGoodPoint Y y) {𝒰 : Set (Set K)} (h𝒰 : IsPointFamily p 𝒰) :
    IsSigmaCompact Y := by
  obtain ⟨hU, hcov, hcount⟩ := h𝒰
  -- traces of members of `𝒰` are σ-compact
  have htr : ∀ U ∈ 𝒰, IsSigmaCompact (U ∩ Y) := by
    intro U hU𝒰
    obtain ⟨-, F, hF, rfl⟩ := hU U hU𝒰
    rw [iUnion_inter]
    exact isSigmaCompact_iUnion _ fun n ↦
      isSigmaCompact_inter_of_good hY (hF n).1 fun y hy ↦
        hgood y hy.1 fun hyp ↦ (hF n).2 (hyp ▸ hy.2)
  choose! k hkc hkeq using htr
  have hdata : AlsterData Y 𝒰 k :=
    { scattered := hsc
      countable := fun x _ ↦ hcount x
      compact := hkc
      subset := fun U hU n ↦ (hkeq U hU) ▸ subset_iUnion (k U) n
      cover := fun U hU ↦ (hkeq U hU).symm.subset }
  obtain ⟨B, hBc, hBcov, hBfin⟩ := exists_blocks 𝒰 hdata
  -- the sets `V b` and `G b`
  let V : B → Set K := fun b ↦ ⋃₀ b.val
  have hVo : ∀ b, IsOpen (V b) := fun b ↦
    isOpen_sUnion fun U hUb ↦ (hU U ((hBc b.val b.property).2 hUb)).1
  have hVY : ∀ b, IsSigmaCompact (V b ∩ Y) := fun b ↦ by
    simp only [V, sUnion_eq_biUnion, iUnion₂_inter]
    exact isSigmaCompact_biUnion (hBc b.val b.property).1 fun U hUb ↦
      ⟨k U, hkc U ((hBc b.val b.property).2 hUb), hkeq U ((hBc b.val b.property).2 hUb)⟩
  let G : B → Set K := fun b ↦ V b \ Y
  have hG : ∀ b, IsGδ (G b) := by
    intro b
    obtain ⟨c, hc, hceq⟩ := hVY b
    have : G b = V b ∩ ⋂ n, (c n)ᶜ := by
      ext z
      simp only [G, Set.mem_sdiff, mem_inter_iff, mem_iInter, mem_compl_iff]
      constructor
      · rintro ⟨hzV, hzY⟩
        exact ⟨hzV, fun n hzc ↦ hzY ((hceq ▸ mem_iUnion.2 ⟨n, hzc⟩ : z ∈ V b ∩ Y).2)⟩
      · rintro ⟨hzV, hzc⟩
        refine ⟨hzV, fun hzY ↦ ?_⟩
        have hz : z ∈ ⋃ n, c n := by
          rw [hceq]
          exact ⟨hzV, hzY⟩
        obtain ⟨n, hn⟩ := mem_iUnion.1 hz
        exact hzc n hn
    rw [this]
    exact (hVo b).isGδ.inter (IsGδ.iInter_of_isOpen fun n ↦ (hc n).isClosed.isOpen_compl)
  obtain ⟨G', hG'δ, hGG', hG'Y⟩ := isGδ_of_pointFinite V G hVo hG (fun b ↦ sdiff_subset)
    (fun b ↦ Set.disjoint_left.2 fun _ hz ↦ hz.2)
    (fun x hx ↦ ((hBfin x hx).preimage Subtype.val_injective.injOn).subset
      fun t ht ↦ ⟨t.property, ht⟩)
  -- `G'` is the complement of `Y`
  have hcompl : G' = Yᶜ := by
    apply Subset.antisymm
    · exact fun z hz hzY ↦ Set.disjoint_left.1 hG'Y hz hzY
    · intro z hzY
      have hzp : z ∈ ⋃₀ 𝒰 := hcov ▸ fun hzp ↦ hzY (hzp ▸ hp)
      obtain ⟨U, hU𝒰, hzU⟩ := hzp
      obtain ⟨b, hbB, hUb⟩ := hBcov U hU𝒰
      exact hGG' (mem_iUnion.2 ⟨⟨b, hbB⟩, ⟨U, hUb, hzU⟩, hzY⟩)
  exact isSigmaCompact_of_isGδ_compl (hcompl ▸ hG'δ)

/-- **Avilés–Krupski, Theorem 1.2, for a compact ambient space.** In a compact Hausdorff space in
which every point has a family as in `IsPointFamily`, every Lindelöf scattered subset is
σ-compact. -/
theorem isSigmaCompact_of_isLindelof_of_isScatteredSet [CompactSpace K] [T2Space K]
    (hfam : ∀ p : K, ∃ 𝒰, IsPointFamily p 𝒰) {Y : Set K} (hY : IsLindelof Y)
    (hsc : IsScatteredSet Y) : IsSigmaCompact Y := by
  by_cases hbad : ∀ y ∈ Y, IsGoodPoint Y y
  · simpa using isSigmaCompact_inter_of_good hY isClosed_univ fun y hy ↦ hbad y hy.1
  push Not at hbad
  obtain ⟨p, ⟨hpY, hpbad⟩, O, hO, hOp⟩ :=
    hsc {y ∈ Y | ¬ IsGoodPoint Y y} (sep_subset _ _) hbad
  have hpO : p ∈ O := (hOp.symm ▸ mem_singleton p : p ∈ O ∩ _).1
  obtain ⟨t, htp, htc, htO⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds hpO)
  set W := interior t
  have hpW : p ∈ W := mem_interior_iff_mem_nhds.2 htp
  have hWO : closure W ⊆ O := (closure_minimal interior_subset htc).trans htO
  exfalso
  apply hpbad
  refine ⟨W, isOpen_interior, hpW, ?_⟩
  obtain ⟨𝒰, h𝒰⟩ := hfam p
  refine isSigmaCompact_of_good (by simpa [inter_comm] using hY.inter_right isClosed_closure)
    (hsc.mono inter_subset_right) ⟨subset_closure hpW, hpY⟩ ?_ h𝒰
  intro y hy hyp
  have hygood : IsGoodPoint Y y := by
    by_contra hng
    have : y ∈ O ∩ {y ∈ Y | ¬ IsGoodPoint Y y} := ⟨hWO hy.1, hy.2, hng⟩
    rw [hOp] at this
    exact hyp this
  obtain ⟨W', hW'o, hyW', hW's⟩ := hygood
  refine ⟨W', hW'o, hyW', ?_⟩
  have : closure W' ∩ (closure W ∩ Y) = (closure W' ∩ Y) ∩ closure W := by
    ext z
    simp only [mem_inter_iff]
    tauto
  rw [this]
  exact IsSigmaCompact.inter_isClosed hW's isClosed_closure

end TopologyByExample.OpenProblems.Solutions.TbeOp0635
