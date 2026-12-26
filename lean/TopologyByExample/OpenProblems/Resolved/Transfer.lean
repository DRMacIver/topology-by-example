/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LegBooks
import all TopologyByExample.OpenProblems.Resolved.NoIrreducible
import all TopologyByExample.OpenProblems.Resolved.ExplicitCells
import all TopologyByExample.OpenProblems.Resolved.FanCover
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# Homeomorphisms of symmetric products near sets with many points

Let `X` be a dendrite. If `A` is an element of `F_n(X)` with `n` points or with `n - 1 ≥ 2` points,
then all sets near `A` which lie in a union of finite fans with the centres in `A` belong to
finitely many cells with the centre `A` (`exists_cover`). Hence a homeomorphism of
`F_n(X)` onto `F_n(Y)` maps these sets to subsets of finite fans in `Y` (`exists_image_fans`). If
`n ≤ 3`, then it maps the sets among them which contain a vertex of a simple triod in `A` to sets
which contain such a vertex in the image of `A` (`eventually_vertex`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval Metric
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {m n c d : ℕ}

/-- The number `c` of points is large in `F_n`. -/
@[expose] public def IsLarge (c n : ℕ) : Prop := c = n ∨ n = c + 1 ∧ 2 ≤ c

/-- The point `a` is in the interior of an arc of the form `arcHull u v`. -/
@[expose] public def IsMiddle (a : X) : Prop :=
  ∃ u v, u ≠ a ∧ v ≠ a ∧ arcHull a u ∩ arcHull a v = {a}

public theorem IsArcAt.isMiddle {J : ℝ → X} {a : X} (hJ : IsArcAt J a) : IsMiddle a := by
  have h1 : arcHull a (J 1) ⊆ J '' Icc 0 1 := arcHull_subset
    (isPreconnected_Icc.image _ hJ.continuous.continuousOn)
    ⟨0, by norm_num, hJ.zero⟩ ⟨1, by norm_num, rfl⟩
  have h2 : arcHull a (J (-1)) ⊆ J '' Icc (-1) 0 := arcHull_subset
    (isPreconnected_Icc.image _ hJ.continuous.continuousOn)
    ⟨0, by norm_num, hJ.zero⟩ ⟨-1, by norm_num, rfl⟩
  have hne : ∀ t, t ≠ 0 → J t ≠ a := fun t ht h ↦ ht (hJ.inj (h.trans hJ.zero.symm))
  refine ⟨J 1, J (-1), hne 1 one_ne_zero, hne (-1) (by norm_num), Subset.antisymm ?_
    (singleton_subset_iff.2 ⟨left_mem_arcHull _ _, left_mem_arcHull _ _⟩)⟩
  rintro x ⟨hx1, hx2⟩
  obtain ⟨s, hs, rfl⟩ := h1 hx1
  obtain ⟨t, ht, h6⟩ := h2 hx2
  have h8 : s = 0 := le_antisymm (hJ.inj h6 ▸ ht.2) hs.1
  rw [h8, hJ.zero]
  rfl

public theorem IsVertex.isMiddle {a : X} (ha : IsVertex a) : IsMiddle a := by
  obtain ⟨R, -, haR, hRs, hR3⟩ := exists_spread_of_isVertex ha
  obtain ⟨x, y, z, hxy, -, -, rfl⟩ := ncard_eq_three.1 hR3
  have hx : x ∈ ({x, y, z} : Set X) := by simp
  have hy : y ∈ ({x, y, z} : Set X) := by simp
  exact ⟨x, y, fun h ↦ haR (h ▸ hx), fun h ↦ haR (h ▸ hy), hRs x hx y hy hxy⟩

/-- Disjoint finite fans which contain given arcs near their centres. -/
public theorem exists_fanSystem_arcs [T2Space X] (hX : DendriteSpace X) {x : Fin c → X}
    (hxi : Function.Injective x) (hxm : ∀ j, IsMiddle (x j)) {E : Set X} (hE : E.Finite) :
    ∃ (k : Fin c → ℕ) (ℓ : ∀ j, Fin (k j) → ℝ → X), IsFanSystem ℓ x ∧
      ∀ j, ∀ᶠ y in 𝓝 (x j), ∀ e ∈ E, e ≠ x j → y ∈ arcHull (x j) e → y ∈ legs (ℓ j) := by
  classical
  obtain ⟨O, hO, hOd⟩ := (finite_range x).t2_separation
  choose u v hu hv huv using hxm
  have h3 : ∀ j, ∃ R : Set X, R.Finite ∧ x j ∉ R ∧ Spread (x j) R ∧
      (IsVertex (x j) → R.ncard = 3) := by
    intro j
    by_cases h : IsVertex (x j)
    · obtain ⟨R, h1, h2, h3, h4⟩ := exists_spread_of_isVertex h
      exact ⟨R, h1, h2, h3, fun _ ↦ h4⟩
    · exact ⟨∅, finite_empty, notMem_empty _, fun y hy ↦ absurd hy (notMem_empty _),
        fun h' ↦ absurd h' h⟩
  choose R hR hRa hRs hR3 using h3
  let G : Set X := E ∪ ((range u ∪ range v) ∪ ⋃ j, R j)
  have hG : G.Finite := hE.union
    (((finite_range u).union (finite_range v)).union (finite_iUnion hR))
  choose k ℓ hℓ hℓU hℓn hℓk using fun j ↦ exists_fan hX hG ((hO (x j)).2.mem_nhds (hO (x j)).1)
  have h2 : ∀ j, 2 ≤ k j := fun j ↦ by
    have hne : u j ≠ v j := fun h ↦ by
      have h1 := huv j
      rw [h, inter_self] at h1
      have h2 : v j ∈ ({x j} : Set X) := h1 ▸ right_mem_arcHull (x j) (v j)
      exact hv j h2
    have h1 := hℓk j {u j, v j} (by
      rintro y (rfl | rfl)
      · exact Or.inr (Or.inl (Or.inl (mem_range_self j)))
      · exact Or.inr (Or.inl (Or.inr (mem_range_self j)))) (by
      rintro (h | h)
      · exact hu j h.symm
      · exact hv j h.symm) (by
      rintro y (rfl | rfl) z (rfl | rfl) hyz
      · exact absurd rfl hyz
      · exact huv j
      · rw [inter_comm]
        exact huv j
      · exact absurd rfl hyz)
    rwa [ncard_pair hne] at h1
  refine ⟨k, ℓ, ⟨hℓ, h2, fun j hj ↦ ?_, fun j ↦ O (x j), fun j ↦ (hO _).2, hℓU, fun i j hij ↦
    hOd (mem_range_self i) (mem_range_self j) (hxi.ne hij)⟩, fun j ↦ ?_⟩
  · rw [← hR3 j hj]
    exact hℓk j (R j) (fun y hy ↦ Or.inr (Or.inr (mem_iUnion.2 ⟨j, hy⟩))) (hRa j) (hRs j)
  · filter_upwards [hℓn j] with y hy e he
    exact hy e (Or.inl he)

/-- The half cells near the centre belong to the cells `dblCell`. -/
theorem half_mem_body [T1Space X] {J : Fin c → ℝ → X} {i j : Fin c} {s : ℝ} {u : Fin c → ℝ}
    (hs : 0 ≤ s) (hs1 : s ≤ 1) (hu : ∀ l, |u l| ≤ 1) : half J i s u ∈ body (dblCell J i j) := by
  refine ⟨Fin.cons s u, mem_closedBall_zero_iff.2
    ((pi_norm_le_iff_of_nonneg zero_le_one).2 fun l ↦ ?_), dblCell_of_nonneg hs⟩
  induction l using Fin.cases with
  | zero =>
    rw [Fin.cons_zero, Real.norm_eq_abs, abs_of_nonneg hs]
    exact hs1
  | succ l => exact hu l

/-- A set with at most `c + 1` points which meets all `c` fans lies in the union of arcs formed by
pairs of legs. -/
theorem exists_choice {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X} {x : Fin c → X}
    (h : IsFanSystem ℓ x) {B : SymmetricProductSpace X (c + 1)} (hB : pts B ⊆ ⋃ j, legs (ℓ j))
    (hBm : ∀ j, ∃ i t, 0 ≤ t ∧ ℓ j i t ∈ pts B) : ∃ a : Choice k,
      pts B ⊆ ⋃ j, range (arcs ℓ a j) ∧ ∀ j, ∃ t, arcs ℓ a j t ∈ pts B := by
  classical
  choose i t ht hit using hBm
  choose p hp using fun j ↦ exists_other (h.two j) (i j)
  by_cases h2 : ∃ b ∈ pts B, b ∉ range fun j ↦ ℓ j (i j) (t j)
  · obtain ⟨b, hb, hbi⟩ := h2
    obtain ⟨j₁, i', t', ht', rfl⟩ := mem_iUnion.1 (hB hb)
    let r : Fin (k j₁) := if i' = i j₁ then p j₁ else i'
    have hr : i j₁ ≠ r := by
      by_cases h3 : i' = i j₁
      · simp only [r, ite_eq_left h3]
        exact hp j₁
      · simp only [r, ite_eq_right h3]
        exact Ne.symm h3
    let a : Choice k := ⟨Function.update (fun j ↦ (i j, p j)) j₁ (i j₁, r), fun j ↦ by
      by_cases hjj : j = j₁
      · subst hjj
        rw [Function.update_self]
        exact hr
      · rw [Function.update_of_ne hjj]
        exact hp j⟩
    have hc1 : ∀ j, (a.val j).1 = i j := fun j ↦ by
      by_cases hjj : j = j₁
      · subst hjj
        simp only [a, Function.update_self]
      · simp only [a, Function.update_of_ne hjj]
    have hU := h.isArcSystem (c := fun j ↦ (i j, p j)) hp
    have h4 : range (Fin.cons (ℓ j₁ i' t') fun j ↦ ℓ j (i j) (t j) : Fin (c + 1) → X) =
        pts B := range_eq_pts (Fin.cons_injective_iff.2 ⟨hbi, fun j j' hjj ↦
          hU.disj j j' (t j) (t j') (by
            rw [arcs, arcs, fanArc_of_nonneg (ht j), fanArc_of_nonneg (ht j')]
            exact hjj)⟩) fun l ↦ by
      induction l using Fin.cases with
      | zero => exact hb
      | succ l => exact hit l
    refine ⟨a, ?_, fun j ↦ ⟨t j, by rw [arcs, fanArc_of_nonneg (ht j), hc1]; exact hit j⟩⟩
    rw [← h4, Fin.range_cons, insert_subset_iff]
    constructor
    · refine mem_iUnion.2 ⟨j₁, ?_⟩
      by_cases h3 : i' = i j₁
      · exact ⟨t', by rw [arcs, fanArc_of_nonneg ht', hc1, h3]⟩
      · refine ⟨-t', ?_⟩
        rw [arcs, (h.fan j₁).fanArc_neg ht']
        simp only [a, Function.update_self, r, ite_eq_right h3]
    · rintro _ ⟨j, rfl⟩
      exact mem_iUnion.2 ⟨j, t j, by rw [arcs, fanArc_of_nonneg (ht j), hc1]⟩
  · push Not at h2
    refine ⟨⟨fun j ↦ (i j, p j), hp⟩, fun b hb ↦ ?_, fun j ↦ ⟨t j, by
      rw [arcs, fanArc_of_nonneg (ht j)]; exact hit j⟩⟩
    obtain ⟨j, rfl⟩ := h2 b hb
    exact mem_iUnion.2 ⟨j, t j, by rw [arcs, fanArc_of_nonneg (ht j)]⟩

/-- The sets near `A` which lie in a union of fans belong to finitely many cells. -/
public theorem exists_cover [T2Space X] [NeZero n] {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X}
    {x : Fin c → X} (h : IsFanSystem ℓ x) {A : SymmetricProductSpace X n} (hA : pts A = range x)
    (hc : IsLarge c n) : ∃ (S : Type) (_ : Finite S)
      (f : S → (Fin n → ℝ) → SymmetricProductSpace X n), (∀ s, IsCell (f s) A) ∧
      ∀ᶠ B in 𝓝 A, pts B ⊆ ⋃ j, legs (ℓ j) → ∃ s, B ∈ body (f s) := by
  classical
  rcases hc with rfl | ⟨rfl, hc⟩
  · refine ⟨Choice k, inferInstance, fun a ↦ prodCell (arcs ℓ a), fun a ↦
      isCell_prodCell (h.isArcSystem a.property) hA, ?_⟩
    filter_upwards [h.eventually_meets hA, h.eventually_small hA] with B hB hBs hBℓ
    choose i t ht hit using hB hBℓ
    choose o ho using fun j ↦ exists_other (h.two j) (i j)
    let a : Choice k := ⟨fun j ↦ (i j, o j), ho⟩
    obtain ⟨w, hw, hwz⟩ := exists_prodCell (h.isArcSystem a.property) (B := B) fun j ↦
      ⟨t j, by rw [arcs, fanArc_of_nonneg (ht j)]; exact hit j⟩
    exact ⟨a, w, mem_closedBall_zero_iff.2 ((pi_norm_le_iff_of_nonneg zero_le_one).2 fun j ↦
      (hBs a j _ (hwz j)).le), hw⟩
  · have : Nontrivial (Fin c) := Fin.nontrivial_iff_two_le.2 hc
    choose o ho using fun j : Fin c ↦ exists_ne j
    refine ⟨Choice k × Fin c, inferInstance, fun a ↦ dblCell (arcs ℓ a.1) a.2 (o a.2), fun a ↦
      isCell_dblCell (h.isArcSystem a.1.property) (ho _).symm hA, ?_⟩
    filter_upwards [h.eventually_meets hA, h.eventually_small hA] with B hB hBs hBℓ
    obtain ⟨a, ha, ha'⟩ := exists_choice h hBℓ (hB hBℓ)
    obtain ⟨j, s, u, hs, hs1, hu, hsu⟩ := exists_half (h.isArcSystem a.property)
      ⟨0, by omega⟩ ha ha' (hBs a)
    exact ⟨(a, j), hsu ▸ half_mem_body hs hs1.le fun l ↦ (hu l).le⟩

/-- A homeomorphism of symmetric products maps the sets in a union of finite fans near `A` to
subsets of finite fans. -/
public theorem exists_image_fans [T2Space X] [NeZero n] (hY : DendriteSpace Y)
    (Φ : SymmetricProductSpace X n ≃ₜ SymmetricProductSpace Y n)
    {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X} {x : Fin c → X} (h : IsFanSystem ℓ x)
    {A : SymmetricProductSpace X n} (hA : pts A = range x) (hc : IsLarge c n) {y : Fin d → Y}
    (hyi : Function.Injective y) (hy : range y = pts (Φ A)) :
    ∃ (k' : Fin d → ℕ) (ℓ' : ∀ j, Fin (k' j) → ℝ → Y), IsFanSystem ℓ' y ∧
      ∀ᶠ B in 𝓝 A, pts B ⊆ ⋃ j, legs (ℓ j) → pts (Φ B) ⊆ ⋃ j, legs (ℓ' j) := by
  have := hY.1
  have := hY.2.1
  let := metrizableSpaceMetric Y
  let := metrizableSpaceMetric (SymmetricProductSpace Y n)
  have : T2Space (SymmetricProductSpace X n) := Φ.symm.t2Space
  obtain ⟨S, _, f, hf, hcov⟩ := exists_cover h hA hc
  have hAℓ : pts A ⊆ ⋃ j, legs (ℓ j) := by
    rw [hA]
    rintro _ ⟨j, rfl⟩
    exact mem_iUnion.2 ⟨j, ⟨0, by have := h.two j; omega⟩, 0, le_rfl, (h.fan j).zero _⟩
  have : Nonempty S := (hcov.self_of_nhds hAℓ).nonempty
  obtain ⟨k', ℓ', h1, h2⟩ := exists_fanSystem hY (fun s ↦ (hf s).map Φ) hyi hy
  refine ⟨k', ℓ', h1, ?_⟩
  filter_upwards [hcov, eventually_all.2 fun s ↦ (hf s).eventually_mem (h2 s)] with B hB hBs hBℓ
  obtain ⟨s, w, hw, hwB⟩ := hB hBℓ
  have h3 : pts (Φ (f s w)) ⊆ ⋃ j, legs (ℓ' j) := hBs s w hw hwB
  rwa [hwB] at h3

/-- The points of a set near the centres have small parameters. -/
theorem IsFanSystem.eventually_shortLegs {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X}
    {x : Fin c → X} (h : IsFanSystem ℓ x) {A : SymmetricProductSpace X n} (hA : pts A = range x) :
    ∀ᶠ B in 𝓝 A, pts B ⊆ ⋃ j, legs (ℓ j) → pts B ⊆ shortLegs ℓ := by
  obtain ⟨U, hU, hℓU, hd⟩ := h.sep
  choose N hN hNo hxN using fun j ↦ _root_.mem_nhds_iff.1 ((h.fan j).near 1 one_pos)
  have h1 : pts A ⊆ ⋃ j, N j ∩ U j := by
    rw [hA]
    rintro _ ⟨j, rfl⟩
    exact mem_iUnion.2 ⟨j, hxN j,
      (h.fan j).zero ⟨0, by have := h.two j; omega⟩ ▸ hℓU j _ 0⟩
  filter_upwards [(isOpen_subset (isOpen_iUnion fun j ↦ (hNo j).inter (hU j))).mem_nhds h1]
    with B hB hBℓ y hy
  obtain ⟨j, i, t, ht, rfl⟩ := mem_iUnion.1 (hBℓ hy)
  obtain ⟨j', hj', hjU⟩ := mem_iUnion.1 (hB hy)
  have hjj : j' = j := by
    by_contra hjj
    exact disjoint_left.1 (hd j' j hjj) hjU (hℓU j i t)
  subst hjj
  exact ⟨j', i, t, ht, hN j' hj' i t ht rfl, rfl⟩

/-- A homeomorphism of symmetric products maps the sets near `A` which lie in a union of finite
fans and contain a vertex in `A` to sets which contain a vertex in the image of `A`. -/
public theorem eventually_vertex [T2Space X] (hR : LineEmbeds m) (hY : DendriteSpace Y)
    (Φ : SymmetricProductSpace X (m + 1) ≃ₜ SymmetricProductSpace Y (m + 1))
    {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X} {x : Fin c → X} (h : IsFanSystem ℓ x)
    {A : SymmetricProductSpace X (m + 1)} (hA : pts A = range x) (hc : IsLarge c (m + 1)) :
    ∀ᶠ B in 𝓝 A, pts B ⊆ ⋃ j, legs (ℓ j) → ∀ j, IsVertex (x j) → x j ∈ pts B →
      ∃ v ∈ pts (Φ A), IsVertex v ∧ v ∈ pts (Φ B) := by
  have := hY.1
  have := hY.2.1
  let := metrizableSpaceMetric Y
  obtain ⟨d, y, hyi, hy⟩ : ∃ (d : ℕ) (y : Fin d → Y), Function.Injective y ∧
      range y = pts (Φ A) := by
    have := (pts_finite (Φ A)).to_subtype
    obtain ⟨d, ⟨e⟩⟩ := Finite.exists_equiv_fin (pts (Φ A))
    exact ⟨d, fun i ↦ e.symm i, Subtype.val_injective.comp e.symm.injective, by
      rw [range_comp' Subtype.val e.symm, e.symm.range_eq_univ, image_univ, Subtype.range_coe]⟩
  obtain ⟨k', ℓ', h', h1⟩ := exists_image_fans hY Φ h hA hc hyi hy
  have hΦ : Tendsto Φ (𝓝 A) (𝓝 (Φ A)) := Φ.continuous.tendsto A
  have h2 := hΦ.eventually (h'.eventually_shortLegs hy.symm)
  filter_upwards [(h1.and h2).eventually_nhds] with B hB hBℓ j hjv hjB
  by_contra hcon
  push Not at hcon
  -- it suffices to treat sets with `m + 1` points
  have hfin : {v ∈ pts (Φ A) | IsVertex v}.Finite := (pts_finite (Φ A)).subset (sep_subset _ _)
  have h3 : ∀ᶠ C in 𝓝 B, ∀ v ∈ {v ∈ pts (Φ A) | IsVertex v}, v ∉ pts (Φ C) := by
    refine (eventually_all_finite hfin).2 fun v hv ↦ ?_
    have h4 : IsOpen {C : SymmetricProductSpace Y (m + 1) | pts C ⊆ {v}ᶜ} :=
      isOpen_subset isOpen_compl_singleton
    filter_upwards [(h4.preimage Φ.continuous).mem_nhds
      (show pts (Φ B) ⊆ {v}ᶜ from fun z hz hzv ↦ hcon v hv.1 hv.2 (hzv ▸ hz))] with C hC hvC
    exact hC hvC rfl
  obtain ⟨C, ⟨hC, hC3⟩, hCℓ, hjC, hCn⟩ := exists_mem_nhds_ncard h hBℓ hjB
    (inter_mem hB.eventually_nhds h3)
  have h5 := (isBookCenter_legs h hjv hCℓ hCn hjC).inter_nhds hC
  have h6 := h5.map (ψ := Φ) Φ.continuous.continuousOn Φ.injective.injOn
  have h7 := hC.self_of_nhds
  refine not_isBookCenter_legs hR h' (h7.2 (h7.1 hCℓ)) (fun i hi hiC ↦
    hC3 (y i) ⟨hy ▸ mem_range_self i, hi⟩ hiC) (h6.mono ?_)
  rintro _ ⟨D, ⟨hD, hD1, hD2⟩, rfl⟩ z hz
  obtain ⟨j, i, t, ht, ht1, rfl⟩ := hD2 (hD1 hD) hz
  exact ⟨j, i, t, ht, ht1.le, rfl⟩

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
