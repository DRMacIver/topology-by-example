/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Theorems.LeafBundle022

/-!
# Weak perfection is hereditary in generalized ordered spaces

A space is weakly perfect if every closed set `F` contains a `G_δ` set of the space that is dense
in `F`. Let `X` be a weakly perfect generalized ordered space, `Y ⊆ X` and `F` closed in `Y`. A
dense `G_δ` subset of the closure of `F` in `X` gives open sets `H₀ ⊇ H₁ ⊇ ⋯` of `Y`, each meeting
`F` in a dense subset of `F`, whose intersection `R` is contained in `F`. In every convex component
of `H_n` the part of `F` outside the closure of `R` has a cofinal and a coinitial subset whose
points have pairwise disjoint neighbourhoods. The union of `R` and of all these subsets is dense
in `F`, and it is a `G_δ` set of `Y`, since the points are `G_δ` sets. This settles TBE-OP-3460, a
question of Bennett, Hosobuchi and Lutzer (2000), p. 611.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.WeaklyPerfect

section Order

variable {Y : Type*} [LinearOrder Y]

/-- Two distinct points of a linear order are separated by two open rays. -/
private theorem exists_cut {a b : Y} (h : a < b) :
    ∃ l u, a ≤ l ∧ l < b ∧ a < u ∧ u ≤ b ∧ ∀ x, x < u → ¬ l < x := by
  by_cases hm : ∃ m, a < m ∧ m < b
  · obtain ⟨m, ham, hmb⟩ := hm
    exact ⟨m, m, ham.le, hmb, ham, hmb.le, fun x h1 h2 => lt_asymm h1 h2⟩
  · exact ⟨a, b, le_rfl, h, h, le_rfl, fun x h1 h2 => hm ⟨x, h2, h1⟩⟩

/-- A set contains a cofinal subset in which every nonempty set has a least element. -/
private theorem exists_wellOrdered (S : Set Y) :
    ∃ C ⊆ S, (∀ z ∈ S, ∃ c ∈ C, z ≤ c) ∧ ∀ T ⊆ C, T.Nonempty → ∃ m ∈ T, ∀ t ∈ T, m ≤ t := by
  let r : Y → Y → Prop := WellOrderingRel
  have : IsWellOrder Y r := WellOrderingRel.isWellOrder
  have wf : WellFounded r := IsWellOrder.wf
  refine ⟨{c ∈ S | ∀ b ∈ S, r b c → b < c}, fun c hc => hc.1, fun z hz => ?_, fun T hT hne => ?_⟩
  · obtain ⟨t, ⟨htS, hzt⟩, hmin⟩ := wf.has_min {t | t ∈ S ∧ z ≤ t} ⟨z, hz, le_rfl⟩
    refine ⟨t, ⟨htS, fun b hb hbt => ?_⟩, hzt⟩
    exact (not_le.mp fun h => hmin b ⟨hb, h⟩ hbt).trans_le hzt
  · obtain ⟨m, hm, hmin⟩ := wf.has_min T hne
    refine ⟨m, hm, fun t ht => ?_⟩
    rcases trichotomous_of r m t with h | h | h
    · exact ((hT ht).2 m (hT hm).1 h).le
    · exact h.le
    · exact absurd h (hmin t ht)

variable [TopologicalSpace Y]

/-- A subset of an open set `E` has a cofinal subset whose points have pairwise disjoint open
neighbourhoods in `E`. -/
private theorem exists_cofinal (hl : ∀ a : Y, IsOpen (Iio a)) (hr : ∀ a : Y, IsOpen (Ioi a))
    {E S : Set Y} (hE : IsOpen E) (hS : S ⊆ E) :
    ∃ P ⊆ S, ∃ O : Y → Set Y, (∀ p ∈ P, p ∈ O p ∧ IsOpen (O p) ∧ O p ⊆ E) ∧
      (∀ p ∈ P, ∀ q ∈ P, p ≠ q → Disjoint (O p) (O q)) ∧ ∀ z ∈ S, ∃ p ∈ P, z ≤ p := by
  by_cases hmax : ∃ p ∈ S, ∀ z ∈ S, z ≤ p
  · obtain ⟨p, hp, hpS⟩ := hmax
    refine ⟨{p}, singleton_subset_iff.mpr hp, fun _ => E, ?_, ?_, fun z hz => ⟨p, rfl, hpS z hz⟩⟩
    · rintro _ rfl
      exact ⟨hS hp, hE, Subset.rfl⟩
    · rintro _ rfl _ rfl h
      exact (h rfl).elim
  push Not at hmax
  obtain ⟨C, hCS, hC, hmin⟩ := exists_wellOrdered S
  have hnext (c : Y) : ∃ d, c ∈ C → d ∈ C ∧ c < d ∧ ∀ e ∈ C, c < e → d ≤ e := by
    by_cases hc : c ∈ C
    · obtain ⟨z, hz, hcz⟩ := hmax c (hCS hc)
      obtain ⟨d, hd, hzd⟩ := hC z hz
      obtain ⟨m, ⟨hmC, hcm⟩, hm⟩ := hmin {d ∈ C | c < d} (fun _ h => h.1)
        ⟨d, hd, hcz.trans_le hzd⟩
      exact ⟨m, fun _ => ⟨hmC, hcm, fun e he hce => hm e ⟨he, hce⟩⟩⟩
    · exact ⟨c, fun h => (hc h).elim⟩
  choose s hs using hnext
  have hcut (a : Y) : ∃ l u, a ∈ C → a ≤ l ∧ l < s a ∧ a < u ∧ u ≤ s a ∧ ∀ x, x < u → ¬ l < x := by
    by_cases ha : a ∈ C
    · obtain ⟨l, u, h⟩ := exists_cut (hs a ha).2.1
      exact ⟨l, u, fun _ => h⟩
    · exact ⟨a, a, fun h => (ha h).elim⟩
  choose l u hlu using hcut
  have hpre (p : Y) : ∃ c, p ∈ s '' C → c ∈ C ∧ s c = p := by
    by_cases hp : p ∈ s '' C
    · obtain ⟨c, hc, h⟩ := hp
      exact ⟨c, fun _ => ⟨hc, h⟩⟩
    · exact ⟨p, fun h => (hp h).elim⟩
  choose c hc using hpre
  have hPC {p : Y} (hp : p ∈ s '' C) : p ∈ C := by
    obtain ⟨c, hc, rfl⟩ := hp
    exact (hs c hc).1
  have hdis {p q : Y} (hp : p ∈ s '' C) (hq : q ∈ s '' C) (hpq : p < q) :
      Disjoint (Ioi (l (c p)) ∩ Iio (u p) ∩ E) (Ioi (l (c q)) ∩ Iio (u q) ∩ E) := by
    refine disjoint_left.mpr fun x hx hx' => ?_
    have h1 : x < u p := hx.1.2
    have h2 : l (c q) < x := hx'.1.1
    obtain ⟨hcq, hsq⟩ := hc q hq
    have hle : p ≤ c q := by
      by_contra h
      have := (hs _ hcq).2.2 p (hPC hp) (not_le.mp h)
      exact absurd (hsq ▸ this) (not_le.mpr hpq)
    rcases hle.eq_or_lt with h | h
    · rw [← h] at h2
      exact (hlu p (hPC hp)).2.2.2.2 x h1 h2
    · have h3 := (hlu p (hPC hp)).2.2.2.1
      have h4 := (hs p (hPC hp)).2.2 _ hcq h
      have h5 := (hlu _ hcq).1
      exact absurd (h1.trans_le (h3.trans (h4.trans h5))) h2.not_gt
  refine ⟨s '' C, fun p hp => hCS (hPC hp), fun p => Ioi (l (c p)) ∩ Iio (u p) ∩ E,
    fun p hp => ?_, fun p hp q hq hne => ?_, fun z hz => ?_⟩
  · refine ⟨⟨⟨?_, (hlu p (hPC hp)).2.2.1⟩, hS (hCS (hPC hp))⟩,
      ((hr _).inter (hl _)).inter hE, inter_subset_right⟩
    obtain ⟨h1, h2⟩ := hc p hp
    have := (hlu _ h1).2.1
    rwa [h2] at this
  · rcases lt_or_gt_of_ne hne with h | h
    · exact hdis hp hq h
    · exact (hdis hq hp h).symm
  · obtain ⟨d, hd, hzd⟩ := hC z hz
    exact ⟨s d, mem_image_of_mem s hd, hzd.trans (hs d hd).2.1.le⟩

/-- The topology has a base of convex neighbourhoods and all open rays are open. -/
private structure Conv (Y : Type*) [LinearOrder Y] [TopologicalSpace Y] : Prop where
  lower : ∀ a : Y, IsOpen (Iio a)
  upper : ∀ a : Y, IsOpen (Ioi a)
  basis : ∀ x : Y, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U

private theorem Conv.dual (h : Conv Y) : Conv Yᵒᵈ where
  lower := h.upper
  upper := h.lower
  basis x U hU := by
    obtain ⟨V, hV, hc, hVU⟩ := h.basis (OrderDual.ofDual x) U hU
    exact ⟨V, hV, hc.dual, hVU⟩

private theorem isOpen_component (h : Conv Y) {H : Set Y} (hH : IsOpen H) (x : Y) :
    IsOpen (ordConnectedComponent H x) := by
  refine isOpen_iff_mem_nhds.mpr fun y hy => ?_
  obtain ⟨V, hV, hc, hVH⟩ := h.basis y H (hH.mem_nhds (ordConnectedComponent_subset hy))
  refine mem_of_superset hV ?_
  rw [ordConnectedComponent_eq hy]
  exact subset_ordConnectedComponent (h := hc) (mem_of_mem_nhds hV) hVH

/-- The version of `exists_cofinal` for all convex components of an open set. -/
private theorem exists_right (h : Conv Y) {H S : Set Y} (hH : IsOpen H) (hS : S ⊆ H) :
    ∃ P ⊆ S, ∃ O : Y → Set Y, (∀ p ∈ P, p ∈ O p ∧ IsOpen (O p) ∧ O p ⊆ H) ∧
      (∀ p ∈ P, ∀ q ∈ P, p ≠ q → Disjoint (O p) (O q)) ∧
      ∀ z ∈ S, ∀ x ∉ H, z < x → ∃ p ∈ P, z ≤ p ∧ p < x := by
  let K : Y → Set Y := ordConnectedComponent H
  have hex (E : Set Y) : ∃ P ⊆ S ∩ E, ∃ O : Y → Set Y, IsOpen E →
      (∀ p ∈ P, p ∈ O p ∧ IsOpen (O p) ∧ O p ⊆ E) ∧
      (∀ p ∈ P, ∀ q ∈ P, p ≠ q → Disjoint (O p) (O q)) ∧ ∀ z ∈ S ∩ E, ∃ p ∈ P, z ≤ p := by
    by_cases hE : IsOpen E
    · obtain ⟨P, hP, O, hO⟩ := exists_cofinal h.lower h.upper hE (inter_subset_right (s := S))
      exact ⟨P, hP, O, fun _ => hO⟩
    · exact ⟨∅, empty_subset _, fun _ => ∅, fun h => (hE h).elim⟩
  choose P hPS O hO using hex
  have hK (x : Y) : IsOpen (K x) := isOpen_component h hH x
  have heq {x p : Y} (hp : p ∈ K x) : K x = K p := ordConnectedComponent_eq hp
  refine ⟨{p | p ∈ P (K p)}, fun p hp => (hPS _ hp).1, fun p => O (K p) p, fun p hp => ?_,
    fun p hp q hq hne => ?_, fun z hz x hx hzx => ?_⟩
  · obtain ⟨h1, h2, h3⟩ := (hO _ (hK p)).1 p hp
    exact ⟨h1, h2, h3.trans ordConnectedComponent_subset⟩
  · by_cases hpq : K p = K q
    · have hq' : q ∈ P (K p) := by
        rw [hpq]
        exact hq
      have := (hO _ (hK p)).2.1 p hp q hq' hne
      change Disjoint (O (K p) p) (O (K q) q)
      rwa [← hpq]
    · refine Disjoint.mono ((hO _ (hK p)).1 p hp).2.2 ((hO _ (hK q)).1 q hq).2.2 ?_
      refine disjoint_left.mpr fun x hx hx' => hpq ?_
      exact (heq hx).trans (heq hx').symm
  · have hzK : z ∈ K z := self_mem_ordConnectedComponent.mpr (hS hz)
    obtain ⟨p, hp, hzp⟩ := (hO _ (hK z)).2.2 z ⟨hz, hzK⟩
    have hpK : p ∈ K z := (hPS _ hp).2
    refine ⟨p, ?_, hzp, ?_⟩
    · have : p ∈ P (K p) := by
        rw [← heq hpK]
        exact hp
      exact this
    · by_contra hxp
      refine hx (hpK ?_)
      rw [uIcc_of_le hzp]
      exact ⟨hzx.le, not_lt.mp hxp⟩

private theorem exists_left (h : Conv Y) {H S : Set Y} (hH : IsOpen H) (hS : S ⊆ H) :
    ∃ P ⊆ S, ∃ O : Y → Set Y, (∀ p ∈ P, p ∈ O p ∧ IsOpen (O p) ∧ O p ⊆ H) ∧
      (∀ p ∈ P, ∀ q ∈ P, p ≠ q → Disjoint (O p) (O q)) ∧
      ∀ z ∈ S, ∀ x ∉ H, x < z → ∃ p ∈ P, p ≤ z ∧ x < p :=
  exists_right (Y := Yᵒᵈ) h.dual hH hS

/-- The main construction. The `H n` are decreasing open sets that meet `F` in dense subsets. -/
private theorem exists_dense (h : Conv Y) (hp : ∀ y : Y, IsGδ {y}) {F : Set Y} (hF : IsClosed F)
    {H : ℕ → Set Y} (hH : ∀ n, IsOpen (H n)) (hanti : Antitone H)
    (hd : ∀ n, F ⊆ closure (H n ∩ F)) (hR : ⋂ n, H n ⊆ F) :
    ∃ D : Set Y, IsGδ D ∧ D ⊆ F ∧ closure D = F := by
  let R : Set Y := ⋂ n, H n
  let U : Set Y := F \ closure R
  have hside (k : ℕ × Bool) : ∃ P ⊆ U ∩ H k.1, ∃ O : Y → Set Y,
      (∀ p ∈ P, p ∈ O p ∧ IsOpen (O p) ∧ O p ⊆ H k.1) ∧
      (∀ p ∈ P, ∀ q ∈ P, p ≠ q → Disjoint (O p) (O q)) ∧
      ∀ z ∈ U ∩ H k.1, ∀ x ∉ H k.1, (k.2 = true → z < x → ∃ p ∈ P, z ≤ p ∧ p < x) ∧
        (k.2 = false → x < z → ∃ p ∈ P, p ≤ z ∧ x < p) := by
    obtain ⟨n, b⟩ := k
    cases b
    · obtain ⟨P, hP, O, h1, h2, h3⟩ := exists_left h (hH n) (inter_subset_right (s := U))
      exact ⟨P, hP, O, h1, h2, fun z hz x hx => ⟨fun h => (by cases h), fun _ => h3 z hz x hx⟩⟩
    · obtain ⟨P, hP, O, h1, h2, h3⟩ := exists_right h (hH n) (inter_subset_right (s := U))
      exact ⟨P, hP, O, h1, h2, fun z hz x hx => ⟨fun _ => h3 z hz x hx, fun h => (by cases h)⟩⟩
  choose P hPU O hO hdis hP using hside
  have hG (y : Y) : ∃ G : ℕ → Set Y, (∀ m, IsOpen (G m)) ∧ {y} = ⋂ m, G m :=
    isGδ_iff_eq_iInter_nat.mp (hp y)
  choose G hGo hG using hG
  let N (p : Y) (m : ℕ) : Set Y := ⋂ i ∈ Finset.range (m + 1), G p i
  have hNo (p : Y) (m : ℕ) : IsOpen (N p m) := isOpen_biInter_finset fun i _ => hGo p i
  have hNp (p : Y) (m : ℕ) : p ∈ N p m :=
    mem_iInter₂.mpr fun i _ => mem_iInter.mp ((hG p).subset rfl) i
  let W (m : ℕ) : Set Y := H m ∪ ⋃ k : ℕ × Bool, ⋃ (_ : k.1 ≤ m), ⋃ p ∈ P k, O k p ∩ N p m
  let D : Set Y := R ∪ ⋃ k, P k
  have hDF : D ⊆ F := union_subset hR (iUnion_subset fun k p hp => (hPU k hp).1.1)
  have hDW : D = ⋂ m, W m := by
    refine Subset.antisymm (subset_iInter fun m => union_subset ?_ (iUnion_subset fun k p hp => ?_))
      fun y hy => ?_
    · exact (iInter_subset H m).trans subset_union_left
    · by_cases hkm : k.1 ≤ m
      · exact Or.inr (mem_iUnion₂.mpr ⟨k, hkm, mem_iUnion₂.mpr ⟨p, hp, (hO k p hp).1, hNp p m⟩⟩)
      · exact Or.inl (hanti (not_le.mp hkm).le (hPU k hp).2)
    · by_cases hyR : y ∈ R
      · exact Or.inl hyR
      obtain ⟨m₀, hm₀⟩ : ∃ m₀, y ∉ H m₀ := by
        by_contra! h'
        exact hyR (mem_iInter.mpr h')
      have hm (m : ℕ) (h : m₀ ≤ m) :
          ∃ k : ℕ × Bool, k.1 < m₀ ∧ ∃ p ∈ P k, y ∈ O k p ∩ N p m := by
        rcases mem_iInter.mp hy m with h' | h'
        · exact (hm₀ (hanti h h')).elim
        · obtain ⟨k, -, h'⟩ := mem_iUnion₂.mp h'
          obtain ⟨p, hp, hyp⟩ := mem_iUnion₂.mp h'
          refine ⟨k, not_le.mp fun hle => hm₀ (hanti hle ((hO k p hp).2.2 hyp.1)), p, hp, hyp⟩
      have hm' (j : ℕ) : ∃ k : Fin m₀ × Bool, ∃ p ∈ P (k.1, k.2),
          y ∈ O (k.1, k.2) p ∩ N p (m₀ + j) := by
        obtain ⟨k, hk, h'⟩ := hm (m₀ + j) (Nat.le_add_right _ _)
        exact ⟨(⟨k.1, hk⟩, k.2), h'⟩
      choose k p hpP hyp using hm'
      obtain ⟨k₀, hk₀⟩ := Finite.exists_infinite_fiber k
      have hinf : (k ⁻¹' {k₀}).Infinite := infinite_coe_iff.mp hk₀
      obtain ⟨j₀, hj₀⟩ := hinf.nonempty
      have hpe (j : ℕ) (hj : k j = k₀) : p j = p j₀ := by
        by_contra hne
        have hj₀' : k j₀ = k₀ := hj₀
        have h1 := hpP j
        have h2 := hpP j₀
        have h3 := (hyp j).1
        have h4 := (hyp j₀).1
        rw [hj] at h1 h3
        rw [hj₀'] at h2 h4
        exact disjoint_left.mp (hdis _ _ h1 _ h2 hne) h3 h4
      have hy' : y ∈ ({p j₀} : Set Y) := by
        rw [hG]
        refine mem_iInter.mpr fun i => ?_
        obtain ⟨j, hj, hij⟩ := hinf.exists_gt i
        have h1 := (hyp j).2
        rw [hpe j hj] at h1
        exact mem_iInter₂.mp h1 i (Finset.mem_range.mpr (by lia))
      rw [mem_singleton_iff.mp hy']
      exact Or.inr (mem_iUnion.mpr ⟨_, hpP j₀⟩)
  refine ⟨D, ?_, hDF, Subset.antisymm (closure_minimal hDF hF) fun x hx => ?_⟩
  · rw [hDW]
    refine .iInter_of_isOpen fun m => (hH m).union ?_
    exact isOpen_iUnion fun k => isOpen_iUnion fun _ => isOpen_biUnion fun p hp =>
      (hO k p hp).2.1.inter (hNo p m)
  · by_cases hxR : x ∈ closure R
    · exact closure_mono subset_union_left hxR
    refine mem_closure_iff_nhds.mpr fun V hV => ?_
    obtain ⟨I, hI, hIc, hIV⟩ :=
      h.basis x _ (inter_mem hV (isClosed_closure.isOpen_compl.mem_nhds hxR))
    obtain ⟨n, hn⟩ : ∃ n, x ∉ H n := by
      by_contra! h'
      exact hxR (subset_closure (mem_iInter.mpr h'))
    obtain ⟨z, hzI, hzH, hzF⟩ := mem_closure_iff_nhds.mp (hd n hx) I hI
    have hzU : z ∈ U := ⟨hzF, (hIV hzI).2⟩
    have hxI : x ∈ I := mem_of_mem_nhds hI
    rcases lt_trichotomy z x with hlt | rfl | hlt
    · obtain ⟨p, hp, h1, h2⟩ := (hP (n, true) z ⟨hzU, hzH⟩ x hn).1 rfl hlt
      exact ⟨p, (hIV (hIc.out hzI hxI ⟨h1, h2.le⟩)).1, Or.inr (mem_iUnion.mpr ⟨_, hp⟩)⟩
    · exact (hn hzH).elim
    · obtain ⟨p, hp, h1, h2⟩ := (hP (n, false) z ⟨hzU, hzH⟩ x hn).2 rfl hlt
      exact ⟨p, (hIV (hIc.out hxI hzI ⟨h2.le, h1⟩)).1, Or.inr (mem_iUnion.mpr ⟨_, hp⟩)⟩

end Order

/-- Every subspace of a weakly perfect generalized ordered space is weakly perfect. -/
theorem op3460 : Opit2Ch01To17.BennettHeathLutzerWeaklyPerfectGOHereditary := by
  rintro X _ ⟨hT, o, B, hB, hBc⟩ hw Y F hF
  have hconv : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U := fun x U hu => by
    obtain ⟨V, hv, hx, hs⟩ := hB.mem_nhds_iff.mp hu
    exact ⟨V, (hB.isOpen hv).mem_nhds hx, hBc V hv, hs⟩
  have hY : Conv Y := by
    refine ⟨fun a => (SatV1.isOpen_Iio_of_convex_nhds hconv a.val).preimage continuous_subtypeVal,
      fun a => (SatV1.isOpen_Ioi_of_convex_nhds hconv a.val).preimage continuous_subtypeVal,
      fun x U hU => ?_⟩
    obtain ⟨A, hA, hAU⟩ := mem_nhds_subtype _ _ _ |>.mp hU
    obtain ⟨V, hV, hc, hVA⟩ := hconv x.val A hA
    exact ⟨Subtype.val ⁻¹' V, continuous_subtypeVal.continuousAt hV,
      ⟨fun _ hx _ hy _ hz => hc.out hx hy hz⟩, (preimage_mono hVA).trans hAU⟩
  have hp (y : Y) : IsGδ {y} := by
    obtain ⟨D, hD, hDs, hDc⟩ := hw {y.val} isClosed_singleton
    have hDe : D = {y.val} := by
      refine Subset.antisymm hDs (singleton_subset_iff.mpr ?_)
      by_contra hne
      have : D = ∅ := eq_empty_of_forall_notMem fun d hd => hne (hDs hd ▸ hd)
      rw [this, closure_empty] at hDc
      exact (singleton_nonempty y.val).ne_empty hDc.symm
    have : ({y} : Set Y) = Subtype.val ⁻¹' ({y.val} : Set X) := by
      ext z
      exact Subtype.ext_iff
    rw [this, ← hDe]
    exact hD.preimage continuous_subtypeVal
  obtain ⟨D, hD, hDs, hDc⟩ := hw (closure (Subtype.val '' F)) isClosed_closure
  obtain ⟨G, hGo, hG⟩ := isGδ_iff_eq_iInter_nat.mp hD
  let H (n : ℕ) : Set Y := Subtype.val ⁻¹' ⋂ i ∈ Finset.range (n + 1), G i
  refine exists_dense hY hp hF (H := H) (fun n => (isOpen_biInter_finset fun i _ => hGo i).preimage
    continuous_subtypeVal) ?_ ?_ ?_
  · intro m n hmn x hx
    refine mem_iInter₂.mpr fun i hi => mem_iInter₂.mp hx i ?_
    exact Finset.mem_range.mpr ((Finset.mem_range.mp hi).trans_le (Nat.succ_le_succ hmn))
  · intro n y hy
    refine mem_closure_iff.mpr fun O hO hyO => ?_
    obtain ⟨A, hA, rfl⟩ := isOpen_induced_iff.mp hO
    have h1 : y.val ∈ closure D := by
      rw [hDc]
      exact subset_closure (mem_image_of_mem _ hy)
    obtain ⟨d, hdA, hdD⟩ := mem_closure_iff.mp h1 A hA hyO
    have h2 : IsOpen (A ∩ ⋂ i ∈ Finset.range (n + 1), G i) :=
      hA.inter (isOpen_biInter_finset fun i _ => hGo i)
    have h3 : d ∈ A ∩ ⋂ i ∈ Finset.range (n + 1), G i :=
      ⟨hdA, mem_iInter₂.mpr fun i _ => mem_iInter.mp (hG ▸ hdD) i⟩
    obtain ⟨_, ⟨hzA, hzG⟩, z, hz, rfl⟩ := mem_closure_iff.mp (hDs hdD) _ h2 h3
    exact ⟨z, hzA, hzG, hz⟩
  · intro y hy
    have h1 : y.val ∈ D := by
      rw [hG]
      exact mem_iInter.mpr fun i => mem_iInter₂.mp (mem_iInter.mp hy i) i
        (Finset.mem_range.mpr (Nat.lt_succ_self i))
    have h2 := (Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image F).symm.subset
      (hDs h1)
    rwa [hF.closure_eq] at h2

end TopologyByExample.OpenProblems.Resolved.WeaklyPerfect
