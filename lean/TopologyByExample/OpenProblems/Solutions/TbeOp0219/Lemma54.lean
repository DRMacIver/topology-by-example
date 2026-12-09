/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0219.Lemma55

/-!
# Patrakeev's Lemmas 6.4, 6.5 and 5.4: facets of the edge

For `T` in a cube `K`, a point `x` of the edge of `T` is `B`-*mobile* if some point `y` of the
edge has `y ⊑_B x`; the `B`-*facet* through `w` consists of the edge points that agree with `w`
on `B`, are `B`-mobile, and are `E`-mobile for no proper subset `E ⊂ B`.

* `mem_facet_self` (Lemma 6.4): every edge point lies in a facet with nonempty `B`;
* `lemma_6_5` (Lemma 6.5): under the induction hypothesis on `|A|`, the points of `T` in a facet
  are covered by a closed discrete subset of the closure of those points (the closure is a
  `({0, …, m-1} \ (A \ B))`-broom, to which the induction hypothesis applies);
* `lemma_5_4` (Lemma 5.4): the same for the points of `T` in the edge of `T`.

The facets are indexed by `B` and by points `w`; to keep the union of the chosen sets closed
discrete we choose one set per facet, normalising `w` off `B`. The closed discreteness argument of
Lemma 5.4 follows the paper with pieces in place of subsequences; to keep the paper's set `D`
fixed we split the points by the piece in which they are approximated.

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775: Notations 6.1–6.2,
  Remark 6.3, Lemmas 6.4, 6.5 (Section 7) and Lemma 5.4 (Section 6). Read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

namespace Cube

variable (K : Cube)

/-- `x` is `B`-mobile (for `T`): `x` is in the edge and some edge point `y` has `y ⊑_B x`. -/
def Mobile (T : Set SPow) (B : Finset ℕ) (x : SPow) : Prop :=
  x ∈ K.edge T ∧ ∃ y ∈ K.edge T, Rel K.A B y x

/-- The `B`-facet through `w`. -/
def facet (T : Set SPow) (B : Finset ℕ) (w : SPow) : Set SPow :=
  {x | x ∈ K.edge T ∧ EqOn B x w ∧ K.Mobile T B x ∧ ∀ E ⊂ B, ¬K.Mobile T E x}

variable {K}

theorem facet_subset_edge (T : Set SPow) (B : Finset ℕ) (w : SPow) :
    K.facet T B w ⊆ K.edge T := fun _ h => h.1

theorem facet_congr (T : Set SPow) (B : Finset ℕ) {w w' : SPow} (h : EqOn B w w') :
    K.facet T B w = K.facet T B w' := by
  ext x
  simp only [facet, mem_ofPred_eq]
  refine and_congr_right fun _ => and_congr_left fun _ => ?_
  exact ⟨fun hx i hi => (hx i hi).trans (h i hi), fun hx i hi => (hx i hi).trans (h i hi).symm⟩

/-- The closed plane through `w` parallel to the coordinates outside `B`. -/
theorem facet_subset_plane (T : Set SPow) (B : Finset ℕ) (w : SPow) :
    K.facet T B w ⊆ K.Z ∩ {y | EqOn B y w} :=
  fun _ hx => ⟨edge_subset_Z T hx.1, hx.2.1⟩

theorem isClosed_plane (B : Finset ℕ) (w : SPow) : IsClosed (K.Z ∩ {y | EqOn B y w}) :=
  K.isClosed_Z.inter (isClosed_eqOn B w)

/-- **Patrakeev's Lemma 6.4.** -/
theorem mem_facet_self {T : Set SPow} {x : SPow} (hx : x ∈ K.edge T) :
    ∃ B ∈ K.A.powerset, B.Nonempty ∧ x ∈ K.facet T B x := by
  classical
  let bset : SPow → Finset ℕ := fun y => K.A.filter fun i => y i = x i
  let 𝓑 := K.A.powerset.filter fun B => ∃ y ∈ K.edge T, Le K.A y x ∧ bset y = B
  have hne : 𝓑.Nonempty :=
    ⟨bset x, Finset.mem_filter.2 ⟨Finset.mem_powerset.2 (Finset.filter_subset _ _),
      x, hx, fun _ _ => le_rfl, rfl⟩⟩
  obtain ⟨B, hB, hmin⟩ := 𝓑.exists_min_image Finset.card hne
  obtain ⟨hBA, y', hy', hy'x, rfl⟩ := Finset.mem_filter.1 hB
  have hrel : Rel K.A (bset y') y' x := Le.rel hy'x
  refine ⟨bset y', hBA, ?_, hx, fun _ _ => rfl, ⟨hx, y', hy', hrel⟩, ?_⟩
  · rw [← Finset.ne_empty_iff_nonempty]
    intro he
    rw [he, rel_empty_iff] at hrel
    obtain ⟨z, hz, hzx⟩ := exists_lt_of_mem_closure (edge_subset_closure T hy') hrel
    exact hx.2 (mem_crown_of_le hz hzx.le (edge_subset_Z T hx))
  · rintro E hE ⟨-, y, hy, hyx⟩
    have hEA : E ⊆ K.A := hE.subset.trans (Finset.mem_powerset.1 hBA)
    have hbE : bset y = E := by
      ext i
      simp only [bset, Finset.mem_filter]
      constructor
      · rintro ⟨hiA, heq⟩
        by_contra hiE
        exact ((hyx i hiA).2 hiE).ne heq
      · intro hiE
        exact ⟨hEA hiE, (hyx i (hEA hiE)).1 hiE⟩
    have hmem : bset y ∈ 𝓑 :=
      Finset.mem_filter.2 ⟨Finset.mem_powerset.2 (Finset.filter_subset _ _), y, hy, hyx.le, rfl⟩
    have := hmin _ hmem
    rw [hbE] at this
    exact absurd (Finset.card_lt_card hE) (not_lt.2 this)

/-- **Patrakeev's Lemma 6.5.** -/
theorem lemma_6_5 {N : SPow → Set SPow} {P : Set SPow} (hP : IsClosed P) {l : ℕ}
    (hIH : ∀ k < l, Star N P k) (hl : K.A.card = l) (hAm : ∀ i ∈ K.A, i < K.m) {T : Set SPow}
    (hTP : T ⊆ P) (hTb : IsBroom {i | i < K.m ∧ i ∉ K.A} T) (hTN : ∀ t ∈ T, box t K.m ⊆ N t)
    {B : Finset ℕ} (hBA : B ⊆ K.A) (hB : B.Nonempty) (w : SPow) :
    ∃ H, IsClosedDiscrete H ∧ H ⊆ closure (T ∩ K.facet T B w) ∧
      T ∩ K.facet T B w ⊆ ⋃ h ∈ H, N h := by
  classical
  let R := closure (T ∩ K.facet T B w)
  have hRP : R ⊆ P := closure_minimal (inter_subset_left.trans hTP) hP
  have hRpl : R ⊆ K.Z ∩ {y | EqOn B y w} :=
    closure_minimal (inter_subset_right.trans (facet_subset_plane T B w)) (isClosed_plane B w)
  have hRT : R ⊆ closure T := closure_mono inter_subset_left
  have hRb : IsBroom {i | i < K.m ∧ i ∉ K.A \ B} R := by
    intro p hp q hq i ⟨hi, hiC⟩
    by_cases hiB : i ∈ B
    · rw [(hRpl hp).2 i hiB, (hRpl hq).2 i hiB]
    · have hiA : i ∉ K.A := fun hiA => hiC (Finset.mem_sdiff.2 ⟨hiA, hiB⟩)
      exact hTb.closure p (hRT hp) q (hRT hq) i ⟨hi, hiA⟩
  have hcard : (K.A \ B).card < l := hl ▸ Finset.card_lt_card (Finset.sdiff_ssubset hBA hB)
  obtain ⟨D, hDR, hD, hcov⟩ := hIH _ hcard K.m (K.A \ B) rfl
    (fun i hi => hAm i (Finset.mem_sdiff.1 hi).1) R hRP isClosed_closure hRb
  exact ⟨D, hD, hDR, fun t ht => hcov t (subset_closure ht) (hTN t ht.1)⟩

/-- **Patrakeev's Lemma 5.4.** -/
theorem lemma_5_4 {N : SPow → Set SPow} {P : Set SPow} (hP : IsClosed P) {l : ℕ}
    (hIH : ∀ k < l, Star N P k) (hl : K.A.card = l) (hAm : ∀ i ∈ K.A, i < K.m) {T : Set SPow}
    (hTP : T ⊆ P) (hTb : IsBroom {i | i < K.m ∧ i ∉ K.A} T) (hTN : ∀ t ∈ T, box t K.m ⊆ N t) :
    ∃ F, IsClosedDiscrete F ∧ F ⊆ closure (T ∩ K.edge T) ∧ T ∩ K.edge T ⊆ ⋃ f ∈ F, N f := by
  classical
  let nrm : Finset ℕ → SPow → SPow := fun B w i => if i ∈ B then w i else 0
  have hnrm : ∀ B w, EqOn B (nrm B w) w := by intro B w i hi; simp [nrm, hi]
  choose! H hHcd hHsub hHcov using fun B (hBA : B ⊆ K.A) (hB : B.Nonempty) w =>
    lemma_6_5 hP hIH hl hAm hTP hTb hTN hBA hB w
  let 𝓑 := K.A.powerset.filter Finset.Nonempty
  have h𝓑 : ∀ B ∈ 𝓑, B ⊆ K.A ∧ B.Nonempty := fun B hB =>
    ⟨Finset.mem_powerset.1 (Finset.mem_filter.1 hB).1, (Finset.mem_filter.1 hB).2⟩
  let FB : Finset ℕ → Set SPow := fun B => ⋃ w, H B (nrm B w)
  have hFBplane : ∀ B ∈ 𝓑, ∀ w, ∀ p ∈ H B (nrm B w), EqOn B p (nrm B w) := by
    intro B hB w p hp
    have := closure_minimal (inter_subset_right.trans (facet_subset_plane T B (nrm B w)))
      (isClosed_plane B (nrm B w)) (hHsub B (h𝓑 B hB).1 (h𝓑 B hB).2 _ hp)
    exact this.2
  refine ⟨⋃ B ∈ 𝓑, FB B, ?_, ?_, ?_⟩
  rotate_left
  · intro p hp
    obtain ⟨B, hB, hp⟩ := mem_iUnion₂.1 hp
    obtain ⟨w, hp⟩ := mem_iUnion.1 hp
    exact closure_mono (inter_subset_inter_right _ (facet_subset_edge T B _))
      (hHsub B (h𝓑 B hB).1 (h𝓑 B hB).2 _ hp)
  · rintro t ⟨htT, hte⟩
    obtain ⟨B, hBA, hB, htf⟩ := mem_facet_self hte
    have hB𝓑 : B ∈ 𝓑 := Finset.mem_filter.2 ⟨hBA, hB⟩
    rw [facet_congr T B (hnrm B t).symm] at htf
    obtain ⟨h, hh, hth⟩ := mem_iUnion₂.1
      (hHcov B (h𝓑 B hB𝓑).1 (h𝓑 B hB𝓑).2 (nrm B t) ⟨htT, htf⟩)
    exact mem_iUnion₂.2 ⟨h, mem_iUnion₂.2 ⟨B, hB𝓑, mem_iUnion.2 ⟨t, hh⟩⟩, hth⟩
  -- closed discreteness
  intro r hr
  have hsplit : (⋃ B ∈ 𝓑, FB B) \ {r} = ⋃ B ∈ 𝓑, (FB B \ {r}) := by
    ext y
    constructor
    · rintro ⟨hy, hyr⟩
      obtain ⟨B, hB, hyB⟩ := mem_iUnion₂.1 hy
      exact mem_iUnion₂.2 ⟨B, hB, hyB, hyr⟩
    · intro hy
      obtain ⟨B, hB, hyB, hyr⟩ := mem_iUnion₂.1 hy
      exact ⟨mem_iUnion₂.2 ⟨B, hB, hyB⟩, hyr⟩
  rw [hsplit, Finset.closure_biUnion] at hr
  obtain ⟨B, hB𝓑, hrB⟩ := mem_iUnion₂.1 hr
  obtain ⟨hBA, hBne⟩ := h𝓑 B hB𝓑
  obtain ⟨C, -, hrC⟩ := exists_piece_of_mem_closure (A := K.A) hrB
  let Y : Finset ℕ → Set SPow := fun D => {p | p ∈ (FB B \ {r}) ∩ {y | Rel K.A C r y} ∧
    ∃ w, p ∈ H B (nrm B w) ∧ p ∈ closure (T ∩ K.facet T B (nrm B w) ∩ {y | Rel K.A D p y})}
  have hYcov : (FB B \ {r}) ∩ {y | Rel K.A C r y} ⊆ ⋃ D ∈ K.A.powerset, Y D := by
    intro p hp
    obtain ⟨w, hpw⟩ := mem_iUnion.1 hp.1.1
    obtain ⟨D, hD, hpD⟩ := exists_piece_of_mem_closure (A := K.A) (hHsub B hBA hBne _ hpw)
    exact mem_iUnion₂.2 ⟨D, hD, hp, w, hpw, hpD⟩
  have hrY := closure_mono hYcov hrC
  rw [Finset.closure_biUnion] at hrY
  obtain ⟨D, -, hrD⟩ := mem_iUnion₂.1 hrY
  -- two points of `Y D`
  obtain ⟨p₀, -, ⟨-, hp₀C⟩, w₀, hp₀H, hp₀cl⟩ := mem_closure_iff_nhds.1 hrD univ univ_mem
  obtain ⟨p₁, hp₁V, ⟨-, hp₁C⟩, w₁, -, hp₁cl⟩ :=
    mem_closure_iff_nhds.1 hrD _ (below_mem_nhds hp₀C)
  have hp₁₀ : Rel K.A C p₁ p₀ := fun i hi =>
    ⟨fun hiC => ((hp₁C i hi).1 hiC).symm.trans ((hp₀C i hi).1 hiC), hp₁V i hi⟩
  obtain ⟨q₀, -, ⟨⟨-, hq₀f⟩, hq₀D⟩⟩ := mem_closure_iff_nhds.1 hp₀cl univ univ_mem
  have hp₁q₀ : Rel K.A (C ∩ D) p₁ q₀ := hp₁₀.trans hq₀D
  obtain ⟨q₁, hq₁W, ⟨⟨-, hq₁f⟩, hq₁D⟩⟩ :=
    mem_closure_iff_nhds.1 hp₁cl _ (below_mem_nhds hp₁q₀)
  have hq₁₀ : Rel K.A (C ∩ D) q₁ q₀ := by
    intro i hi
    refine ⟨fun hiCD => ?_, hq₁W i hi⟩
    rw [← (hq₁D i hi).1 (Finset.mem_inter.1 hiCD).2]
    exact (hp₁q₀ i hi).1 hiCD
  obtain ⟨-, y, hy, hyq₁⟩ := hq₁f.2.2.1
  have hmob : K.Mobile T (B ∩ (C ∩ D)) q₀ := ⟨hq₀f.1, y, hy, hyq₁.trans hq₁₀⟩
  have hBsub : B ⊆ C := by
    have hnot : ¬B ∩ (C ∩ D) ⊂ B := fun h => hq₀f.2.2.2 _ h hmob
    have heq : B ∩ (C ∩ D) = B := by
      by_contra hne
      exact hnot (Finset.ssubset_iff_subset_ne.2 ⟨Finset.inter_subset_left, hne⟩)
    intro i hi
    rw [← heq] at hi
    exact (Finset.mem_inter.1 (Finset.mem_inter.1 hi).2).1
  -- all of `Y D` lies in one chosen set
  apply hHcd B hBA hBne (nrm B r) r
  refine closure_mono ?_ hrD
  rintro p ⟨⟨⟨hpFB, hpr⟩, hpC⟩, -⟩
  refine ⟨?_, hpr⟩
  obtain ⟨w, hpw⟩ := mem_iUnion.1 hpFB
  have hpw' := hFBplane B hB𝓑 w p hpw
  have hnr : nrm B w = nrm B r := by
    funext i
    by_cases hiB : i ∈ B
    · have h1 := hpw' i hiB
      have h2 := (hpC i (hBA hiB)).1 (hBsub hiB)
      simp only [nrm, hiB, ite_true] at h1 ⊢
      rw [← h1, h2]
    · simp [nrm, hiB]
  rw [← hnr]
  exact hpw

end Cube

end TopologyByExample.Patrakeev
