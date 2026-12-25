/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TripleCells
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import all TopologyByExample.OpenProblems.Resolved.ExplicitCells
import all TopologyByExample.OpenProblems.Resolved.Irreducible
import Mathlib.Tactic

/-!
# Centres without irreducible cells

Let `X` be a dendrite. If `A` has `m + 1 ≥ 4` points at most `m` of which are different, or more
precisely if `A` is an element of `F_{m+1}(X)` with exactly `m ≥ 3` points, then no cell with
centre `A` is irreducible (`not_isIrr_dbl`). If `A` is an element of `F_m(X)` with exactly `m`
points and one of these points is the vertex of a simple triod, then again no cell with centre `A`
is irreducible (`not_isIrr_prod`). If none of the `m` points is such a vertex, then any two cells
with centre `A` coincide near the centre (`eventually_mem_body`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Metric TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X] {m n : ℕ}

/-- Disjoint finite fans with the centres `x j`. -/
public structure IsFanSystem {k : Fin m → ℕ} (ℓ : ∀ j, Fin (k j) → ℝ → X) (x : Fin m → X) :
    Prop where
  /-- The maps are fans with the given centres. -/
  fan : ∀ j, IsFan (ℓ j) (x j)
  /-- Each fan has at least two legs. -/
  two : ∀ j, 2 ≤ k j
  /-- The fans at vertices have at least three legs. -/
  three : ∀ j, IsVertex (x j) → 3 ≤ k j
  /-- The fans lie in disjoint open sets. -/
  sep : ∃ U : Fin m → Set X, (∀ j, IsOpen (U j)) ∧ (∀ j i t, ℓ j i t ∈ U j) ∧
    ∀ i j, i ≠ j → Disjoint (U i) (U j)

/-- The arcs formed by the chosen pairs of legs. -/
@[expose] public noncomputable def arcs {k : Fin m → ℕ} (ℓ : ∀ j, Fin (k j) → ℝ → X)
    (c : ∀ j, Fin (k j) × Fin (k j)) (j : Fin m) : ℝ → X :=
  fanArc (ℓ j) (c j).1 (c j).2

omit [TopologicalSpace X] in
public theorem fanArc_mem {k : ℕ} {ℓ : Fin k → ℝ → X} {i j : Fin k} {U : Set X}
    (h : ∀ i t, ℓ i t ∈ U) (t : ℝ) : fanArc ℓ i j t ∈ U := by
  rcases le_or_gt 0 t with ht | ht
  · rw [fanArc_of_nonneg ht]
    exact h _ _
  · rw [fanArc, ite_eq_right ht.not_ge]
    exact h _ _

public theorem IsFanSystem.isArcSystem {k : Fin m → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X}
    {x : Fin m → X} (h : IsFanSystem ℓ x) {c : ∀ j, Fin (k j) × Fin (k j)}
    (hc : ∀ j, (c j).1 ≠ (c j).2) : IsArcSystem (arcs ℓ c) x := by
  obtain ⟨U, hU, hℓU, hd⟩ := h.sep
  exact ⟨fun j ↦ (h.fan j).isArcAt (hc j), U, hU, fun j ↦ fanArc_mem (hℓU j), hd⟩

/-- Finitely many cells with the same centre consist near the centre of subsets of disjoint finite
fans. -/
public theorem exists_fanSystem (hX : DendriteSpace X) [NeZero n] {S : Type} [Finite S]
    [Nonempty S] {f : S → (Fin n → ℝ) → SymmetricProductSpace X n} {A : SymmetricProductSpace X n}
    (hf : ∀ s, IsCell (f s) A) {x : Fin m → X} (hxi : Function.Injective x)
    (hx : range x = pts A) : ∃ (k : Fin m → ℕ) (ℓ : ∀ j, Fin (k j) → ℝ → X), IsFanSystem ℓ x ∧
      ∀ s, ∀ᶠ z in 𝓝 0, pts (f s z) ⊆ ⋃ j, legs (ℓ j) := by
  have := hX.1
  have := hX.2.1
  obtain ⟨O, hO, hOd⟩ := (finite_range x).t2_separation
  obtain ⟨k, ℓ, h1, h2, h3, h4, h5⟩ := exists_fans hX hf hx
    (U := fun j ↦ O (x j)) fun j ↦ (hO _).2.mem_nhds (hO _).1
  exact ⟨k, ℓ, ⟨h1, h3, h4, fun j ↦ O (x j), fun j ↦ (hO _).2, h2, fun i j hij ↦
    hOd (mem_range_self i) (mem_range_self j) (hxi.ne hij)⟩, h5⟩

/-- Near the centre a set meets each fan. -/
theorem IsFanSystem.eventually_meets {k : Fin m → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X} {x : Fin m → X}
    (h : IsFanSystem ℓ x) {A : SymmetricProductSpace X n} (hA : pts A = range x) :
    ∀ᶠ B in 𝓝 A, pts B ⊆ ⋃ j, legs (ℓ j) → ∀ j, ∃ i t, 0 ≤ t ∧ ℓ j i t ∈ pts B := by
  obtain ⟨U, hU, hℓU, hd⟩ := h.sep
  have h1 : ∀ j, ∀ᶠ B in 𝓝 A, (pts B ∩ U j).Nonempty := fun j ↦
    (isOpen_meets (hU j)).mem_nhds ⟨x j, hA ▸ mem_range_self j,
      (h.fan j).zero ⟨0, by have := h.two j; omega⟩ ▸ hℓU j _ 0⟩
  filter_upwards [eventually_all.2 h1] with B hB hBJ j
  obtain ⟨y, hy, hyU⟩ := hB j
  obtain ⟨i, a, t, ht, rfl⟩ := mem_iUnion.1 (hBJ hy)
  have hij : i = j := by
    by_contra hij
    exact disjoint_left.1 (hd i j hij) (hℓU i a t) hyU
  subst hij
  exact ⟨a, t, ht, hy⟩

/-- Another leg. -/
theorem exists_other {k : ℕ} (hk : 2 ≤ k) (i : Fin k) : ∃ j, i ≠ j := by
  have : Nontrivial (Fin k) := Fin.nontrivial_iff_two_le.2 hk
  obtain ⟨j, hj⟩ := exists_ne i
  exact ⟨j, hj.symm⟩

/-- A choice of two different legs in each fan. -/
abbrev Choice (k : Fin m → ℕ) : Type :=
  {c : ∀ j, Fin (k j) × Fin (k j) // ∀ j, (c j).1 ≠ (c j).2}

/-- The parameters are small near the centre for all choices of arcs. -/
theorem IsFanSystem.eventually_small {k : Fin m → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X}
    {x : Fin m → X} (h : IsFanSystem ℓ x) {A : SymmetricProductSpace X n} (hA : pts A = range x) :
    ∀ᶠ B in 𝓝 A, ∀ c : Choice k, ∀ j t, arcs ℓ c j t ∈ pts B → |t| < 1 :=
  eventually_all.2 fun c ↦ (h.isArcSystem c.property).eventually_small hA one_pos

/-- Equal elements of two product cells have the same coordinates. -/
theorem prodCell_eq [T1Space X] [NeZero m] {J J' : Fin m → ℝ → X} {U : Fin m → Set X}
    (hJ : ∀ j t, J j t ∈ U j) (hJ' : ∀ j t, J' j t ∈ U j)
    (hd : ∀ i j, i ≠ j → Disjoint (U i) (U j)) {z w : Fin m → ℝ}
    (h : prodCell J z = prodCell J' w) (j : Fin m) : J j (z j) = J' j (w j) := by
  have h1 : J j (z j) ∈ pts (prodCell J' w) := by
    rw [← h, prodCell, pts_tuple]
    exact mem_range_self (f := fun j ↦ J j (z j)) j
  rw [prodCell, pts_tuple] at h1
  obtain ⟨i, hi⟩ := h1
  have hij : i = j := by
    by_contra hij
    exact disjoint_left.1 (hd i j hij) (hJ' i _) (by dsimp only at hi; rw [hi]; exact hJ j _)
  subst hij
  exact hi.symm

/-- If one of the `m` points of `A` is the vertex of a simple triod, then there is no irreducible
cell with the centre `A` in `F_m(X)`. -/
public theorem not_isIrr_prod [T2Space X] (hX : DendriteSpace X) [NeZero m]
    {f : (Fin m → ℝ) → SymmetricProductSpace X m} {A : SymmetricProductSpace X m} {x : Fin m → X}
    (hxi : Function.Injective x) (hx : range x = pts A) {j₀ : Fin m} (hj : IsVertex (x j₀)) :
    ¬ IsIrr f A := by
  classical
  intro hf
  have := hX.1
  have := hX.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric (SymmetricProductSpace X m)
  obtain ⟨k, ℓ, hℓ, h1⟩ := exists_fanSystem hX (S := Unit) (fun _ ↦ hf.1) hxi hx
  obtain ⟨U, hU, hℓU, hd⟩ := hℓ.sep
  have hcell : ∀ c : Choice k, IsCell (prodCell (arcs ℓ c)) A := fun c ↦
    isCell_prodCell (hℓ.isArcSystem c.property) hx.symm
  have hf0 : Tendsto f (𝓝 0) (𝓝 A) := by
    have := hf.1.continuous.tendsto 0
    rwa [hf.1.zero] at this
  obtain ⟨c, hc⟩ := hf.exists_body hcell (by
    filter_upwards [h1 (), hf0.eventually (hℓ.eventually_meets hx.symm),
      hf0.eventually (hℓ.eventually_small hx.symm)] with z hz hz1 hz2
    choose i t ht hit using hz1 hz
    choose o ho using fun j ↦ exists_other (hℓ.two j) (i j)
    let c : Choice k := ⟨fun j ↦ (i j, o j), ho⟩
    obtain ⟨w, hw, hwz⟩ := exists_prodCell (hℓ.isArcSystem c.property) (B := f z) fun j ↦
      ⟨t j, by rw [arcs, fanArc_of_nonneg (ht j)]; exact hit j⟩
    exact ⟨c, w, mem_closedBall_zero_iff.2 ((pi_norm_le_iff_of_nonneg zero_le_one).2 fun j ↦
      (hz2 c j _ (hwz j)).le), hw⟩)
  -- a third leg
  obtain ⟨e, he⟩ : ∃ e, e ∉ ({(c.val j₀).1, (c.val j₀).2} : Finset (Fin (k j₀))) := by
    by_contra hcon
    push Not at hcon
    have h2 := Finset.card_le_card (fun e _ ↦ hcon e :
      Finset.univ ⊆ ({(c.val j₀).1, (c.val j₀).2} : Finset (Fin (k j₀))))
    rw [Finset.card_univ, Fintype.card_fin] at h2
    have := h2.trans Finset.card_le_two
    have := hℓ.three j₀ hj
    omega
  rw [Finset.mem_insert, Finset.mem_singleton, not_or] at he
  let a : Bool → Fin (k j₀) := fun b ↦ if b then (c.val j₀).1 else (c.val j₀).2
  have hae : ∀ b, a b ≠ e := by
    rintro (h2 | h2)
    · exact fun h ↦ he.2 h.symm
    · exact fun h ↦ he.1 h.symm
  let d : Bool → Choice k := fun b ↦ ⟨Function.update c.val j₀ (a b, e), fun j ↦ by
    by_cases hjj : j = j₀
    · subst hjj
      rw [Function.update_self]
      exact hae b
    · rw [Function.update_of_ne hjj]
      exact c.property j⟩
  have hd0 : ∀ b, arcs ℓ (d b) j₀ = fanArc (ℓ j₀) (a b) e := fun b ↦ by
    simp only [arcs, d, Function.update_self]
  have hd1 : ∀ b j, j ≠ j₀ → arcs ℓ (d b) j = arcs ℓ c j := fun b j hjj ↦ by
    simp only [arcs, d, Function.update_of_ne hjj]
  -- the point in the fan with the vertex `x j₀`
  have hpt : ∀ t, ∃ b, arcs ℓ c j₀ t = ℓ j₀ (a b) |t| := fun t ↦ by
    rcases le_or_gt 0 t with ht | ht
    · exact ⟨true, by rw [arcs, fanArc_of_nonneg ht, abs_of_nonneg ht]; rfl⟩
    · refine ⟨false, ?_⟩
      rw [arcs, fanArc, ite_eq_right ht.not_ge, abs_of_neg ht]
      rfl
  obtain ⟨b, hb⟩ := hf.exists_body (fun b ↦ hcell (d b)) (by
    filter_upwards [hc] with z ⟨w, hw, hwz⟩
    obtain ⟨b, hb⟩ := hpt (w j₀)
    refine ⟨b, Function.update w j₀ |w j₀|, mem_closedBall_zero_iff.2
      ((pi_norm_le_iff_of_nonneg zero_le_one).2 fun j ↦ ?_), ?_⟩
    · have h2 := fun j ↦ (norm_le_pi_norm w j).trans (mem_closedBall_zero_iff.1 hw)
      by_cases hjj : j = j₀
      · subst hjj
        rw [Function.update_self, Real.norm_eq_abs, abs_abs]
        exact h2 j
      · rw [Function.update_of_ne hjj]
        exact h2 j
    · rw [← hwz]
      refine congrArg tuple (funext fun j ↦ ?_)
      by_cases hjj : j = j₀
      · subst hjj
        rw [Function.update_self, hd0, fanArc_of_nonneg (abs_nonneg _), hb]
      · rw [Function.update_of_ne hjj, hd1 b j hjj])
  refine hf.1.not_eventually_half (hcell (d b)) j₀ ?_
  filter_upwards [hb, hc] with z ⟨w, hw, hwz⟩ ⟨v, _, hvz⟩
  refine ⟨w, hw, hwz.symm, le_of_not_gt fun h2 ↦ ?_⟩
  have h3 := prodCell_eq (fun j ↦ fanArc_mem (hℓU j)) (fun j ↦ fanArc_mem (hℓU j)) hd
    (hwz.trans hvz.symm) j₀
  obtain ⟨b', hb'⟩ := hpt (v j₀)
  change arcs ℓ (d b) j₀ (w j₀) = arcs ℓ c j₀ (v j₀) at h3
  rw [hb', hd0, fanArc, ite_eq_right h2.not_ge] at h3
  rcases ((hℓ.fan j₀).inj _ _ _ _ (by linarith) (abs_nonneg _) h3).2 with h4 | h4
  · exact hae b' h4.symm
  · linarith

/-- If `A` is an element of `F_{m+1}(X)` with exactly `m ≥ 3` points, then there is no irreducible
cell with the centre `A`. -/
public theorem not_isIrr_dbl [T2Space X] (hX : DendriteSpace X) (hm : 3 ≤ m)
    {f : (Fin (m + 1) → ℝ) → SymmetricProductSpace X (m + 1)}
    {A : SymmetricProductSpace X (m + 1)} {x : Fin m → X} (hxi : Function.Injective x)
    (hx : range x = pts A) : ¬ IsIrr f A := by
  classical
  intro hf
  have := hX.1
  have := hX.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric (SymmetricProductSpace X (m + 1))
  obtain ⟨k, ℓ, hℓ, h1⟩ := exists_fanSystem hX (S := Unit) (fun _ ↦ hf.1) hxi hx
  have hthird : ∀ i j : Fin m, ∃ l, l ≠ i ∧ l ≠ j := fun i j ↦ by
    by_contra hcon
    push Not at hcon
    have h2 := Finset.card_le_card (fun l _ ↦ by
      by_cases hl : l = i
      · exact Finset.mem_insert.2 (Or.inl hl)
      · exact Finset.mem_insert.2 (Or.inr (Finset.mem_singleton.2 (hcon l hl))) :
      Finset.univ ⊆ ({i, j} : Finset (Fin m)))
    rw [Finset.card_univ, Fintype.card_fin] at h2
    have := h2.trans Finset.card_le_two
    omega
  choose o ho using fun j ↦ hthird j j
  have hcell : ∀ (c : Choice k) i j, i ≠ j → IsCell (dblCell (arcs ℓ c) i j) A := fun c i j hij ↦
    isCell_dblCell (hℓ.isArcSystem c.property) hij hx.symm
  have hf0 : Tendsto f (𝓝 0) (𝓝 A) := by
    have := hf.1.continuous.tendsto 0
    rwa [hf.1.zero] at this
  have hbody : ∀ (c : Choice k) i j s u, 0 ≤ s → s ≤ 1 → (∀ l, |u l| ≤ 1) →
      half (arcs ℓ c) i s u ∈ body (dblCell (arcs ℓ c) i j) := fun c i j s u hs hs1 hu ↦ by
    refine ⟨Fin.cons s u, mem_closedBall_zero_iff.2
      ((pi_norm_le_iff_of_nonneg zero_le_one).2 fun l ↦ ?_), dblCell_of_nonneg hs⟩
    induction l using Fin.cases with
    | zero =>
      rw [Fin.cons_zero, Real.norm_eq_abs, abs_of_nonneg hs]
      exact hs1
    | succ l => exact hu l
  obtain ⟨⟨c, i⟩, hc⟩ := hf.exists_body
    (fun q : Choice k × Fin m ↦ hcell q.1 q.2 (o q.2) (ho q.2).1.symm) (by
    filter_upwards [h1 (), hf0.eventually (hℓ.eventually_meets hx.symm),
      hf0.eventually (hℓ.eventually_small hx.symm)] with z hz hz1 hz2
    choose i t ht hit using hz1 hz
    choose p hp using fun j ↦ exists_other (hℓ.two j) (i j)
    obtain ⟨c, hcz, hci⟩ : ∃ c : Choice k, pts (f z) ⊆ ⋃ j, range (arcs ℓ c j) ∧
        ∀ j, (c.val j).1 = i j := by
      by_cases h2 : ∃ b ∈ pts (f z), b ∉ range fun j ↦ ℓ j (i j) (t j)
      · obtain ⟨b, hb, hbi⟩ := h2
        obtain ⟨j₁, i', t', ht', rfl⟩ := mem_iUnion.1 (hz hb)
        let r : Fin (k j₁) := if i' = i j₁ then p j₁ else i'
        have hr : i j₁ ≠ r := by
          by_cases h3 : i' = i j₁
          · simp only [r, ite_eq_left h3]
            exact hp j₁
          · simp only [r, ite_eq_right h3]
            exact Ne.symm h3
        let c : Choice k := ⟨Function.update (fun j ↦ (i j, p j)) j₁ (i j₁, r), fun j ↦ by
          by_cases hjj : j = j₁
          · subst hjj
            rw [Function.update_self]
            exact hr
          · rw [Function.update_of_ne hjj]
            exact hp j⟩
        have hc1 : ∀ j, (c.val j).1 = i j := fun j ↦ by
          by_cases hjj : j = j₁
          · subst hjj
            simp only [c, Function.update_self]
          · simp only [c, Function.update_of_ne hjj]
        have hU := hℓ.isArcSystem (c := fun j ↦ (i j, p j)) hp
        have h4 : range (Fin.cons (ℓ j₁ i' t') fun j ↦ ℓ j (i j) (t j) : Fin (m + 1) → X) =
            pts (f z) := range_eq_pts (Fin.cons_injective_iff.2 ⟨hbi, fun j j' hjj ↦
              hU.disj j j' (t j) (t j') (by
                rw [arcs, arcs, fanArc_of_nonneg (ht j), fanArc_of_nonneg (ht j')]
                exact hjj)⟩) fun l ↦ by
          induction l using Fin.cases with
          | zero => exact hb
          | succ l => exact hit l
        refine ⟨c, ?_, hc1⟩
        rw [← h4, Fin.range_cons, insert_subset_iff]
        constructor
        · refine mem_iUnion.2 ⟨j₁, ?_⟩
          by_cases h3 : i' = i j₁
          · exact ⟨t', by rw [arcs, fanArc_of_nonneg ht', hc1, h3]⟩
          · refine ⟨-t', ?_⟩
            rw [arcs, (hℓ.fan j₁).fanArc_neg ht']
            simp only [c, Function.update_self, r, ite_eq_right h3]
        · rintro _ ⟨j, rfl⟩
          exact mem_iUnion.2 ⟨j, t j, by rw [arcs, fanArc_of_nonneg (ht j), hc1]⟩
      · push Not at h2
        refine ⟨⟨fun j ↦ (i j, p j), hp⟩, fun b hb ↦ ?_, fun _ ↦ rfl⟩
        obtain ⟨j, rfl⟩ := h2 b hb
        exact mem_iUnion.2 ⟨j, t j, by rw [arcs, fanArc_of_nonneg (ht j)]⟩
    obtain ⟨j, s, u, hs, hs1, hu, hsu⟩ := exists_half (hℓ.isArcSystem c.property)
      ⟨0, by omega⟩ hcz (fun j ↦ ⟨t j, by rw [arcs, fanArc_of_nonneg (ht j), hci]; exact hit j⟩)
      (hz2 c)
    exact ⟨(c, j), hsu ▸ hbody c j (o j) s u hs hs1.le fun l ↦ (hu l).le⟩)
  dsimp only at hc
  have harc := hℓ.isArcSystem c.property
  obtain ⟨e, hei, heo⟩ := hthird i (o i)
  let a : Bool → Fin m := fun b ↦ if b then i else o i
  have hae : ∀ b, a b ≠ e := by
    rintro (h2 | h2)
    · exact heo.symm
    · exact hei.symm
  have hhalf : ∀ z, ∃ b, dblCell (arcs ℓ c) i (o i) z =
      half (arcs ℓ c) (a b) |z 0| fun l ↦ z l.succ := fun z ↦ by
    rcases le_total 0 (z 0) with h2 | h2
    · exact ⟨true, by rw [dblCell_of_nonneg h2, abs_of_nonneg h2]; rfl⟩
    · exact ⟨false, by rw [dblCell_of_nonpos h2, abs_of_nonpos h2]; rfl⟩
  obtain ⟨b, hb⟩ := hf.exists_body (fun b ↦ hcell c (a b) e (hae b)) (by
    filter_upwards [hc] with z ⟨w, hw, hwz⟩
    obtain ⟨b, hb⟩ := hhalf w
    have h2 := fun j ↦ (norm_le_pi_norm w j).trans (mem_closedBall_zero_iff.1 hw)
    exact ⟨b, hwz ▸ hb ▸ hbody c (a b) e _ _ (abs_nonneg _) (h2 0) fun l ↦ h2 _⟩)
  refine hf.1.not_eventually_half (hcell c (a b) e (hae b)) 0 ?_
  filter_upwards [hb, hc] with z ⟨w, hw, hwz⟩ ⟨v, _, hvz⟩
  refine ⟨w, hw, hwz.symm, le_of_not_gt fun h2 ↦ ?_⟩
  obtain ⟨b', hb'⟩ := hhalf v
  have h3 := hwz.trans (hvz.symm.trans hb')
  rw [dblCell_of_nonpos h2.le] at h3
  rcases (half_injective harc (by linarith) (abs_nonneg _) h3).2.2 with h4 | h4
  · exact hae b' h4.symm
  · linarith

/-- If none of the `m` points of `A` is the vertex of a simple triod, then any two cells with the
centre `A` in `F_m(X)` coincide near the centre. -/
public theorem eventually_mem_body [T2Space X] (hX : DendriteSpace X) [NeZero m]
    {f g : (Fin m → ℝ) → SymmetricProductSpace X m} {A : SymmetricProductSpace X m} {x : Fin m → X}
    (hxi : Function.Injective x) (hx : range x = pts A) (hxv : ∀ j, ¬ IsVertex (x j))
    (hf : IsCell f A) (hg : IsCell g A) : ∀ᶠ z in 𝓝 0, f z ∈ body g := by
  have := hX.1
  have := hX.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric (SymmetricProductSpace X m)
  obtain ⟨k, ℓ, hℓ, -⟩ := exists_fanSystem hX (S := Unit) (fun _ ↦ hf) hxi hx
  obtain ⟨c, hc⟩ : ∃ c : ∀ j, Fin (k j) × Fin (k j), ∀ j, (c j).1 ≠ (c j).2 := by
    choose o ho using fun j ↦ exists_other (hℓ.two j) ⟨0, by have := hℓ.two j; omega⟩
    exact ⟨fun j ↦ (_, o j), ho⟩
  have harc := hℓ.isArcSystem hc
  have hG := isCell_prodCell harc hx.symm
  have key : ∀ {h : (Fin m → ℝ) → SymmetricProductSpace X m}, IsCell h A →
      ∀ᶠ z in 𝓝 0, h z ∈ body (prodCell (arcs ℓ c)) := by
    intro h hh
    have hh0 : Tendsto h (𝓝 0) (𝓝 A) := by
      have := hh.continuous.tendsto 0
      rwa [hh.zero] at this
    filter_upwards [eventually_subset_arcs hX hh hx hxv harc.arc,
      hh0.eventually (harc.eventually_meets hx.symm),
      hh0.eventually (harc.eventually_small hx.symm one_pos)] with z hz hz1 hz2
    obtain ⟨w, hw, hwz⟩ := exists_prodCell harc (hz1 hz)
    exact ⟨w, mem_closedBall_zero_iff.2 ((pi_norm_le_iff_of_nonneg zero_le_one).2 fun j ↦
      (hz2 j _ (hwz j)).le), hw⟩
  have h1 := hg.eventually_mem_image hG (key hg) (closedBall_mem_nhds 0 one_pos)
  have hf0 : Tendsto f (𝓝 0) (𝓝 A) := by
    have := hf.continuous.tendsto 0
    rwa [hf.zero] at this
  filter_upwards [key hf, hf0.eventually (hG.eventually_mem h1)] with z ⟨w, hw, hwz⟩ hz
  exact hwz ▸ hz w hw hwz

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
