/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.MooreStable

/-!
# A Lindelöf Sokolov space whose square is not Lindelöf

Take the two matched copies of J. T. Moore's L-space in a power of the circle (*A solution to the L
space problem*, J. Amer. Math. Soc. 19 (2006)) and add all truncations of their points: the
truncation at a countable ordinal `δ` replaces the coordinates from `δ` on by zero. An open cover
of a copy depends on countably many coordinates, and there are only countably many truncations at
any given ordinal, so the enlarged space is still Lindelöf. Given closed sets in the finite powers,
choose points in all nonempty intersections with basic boxes supported below an ordinal, and close
off: truncation at a suitable ordinal then preserves all the closed sets. The square is not
Lindelöf since the two copies remain matched.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OpenProblems.Resolved.MooreSokolov

open PairedMoore

/-- Replace the coordinates from `δ` on by zero. -/
noncomputable def trunc (δ : Ω) (x : Ω → UnitAddCircle) : Ω → UnitAddCircle :=
  fun α ↦ if α < δ then x α else 0

private theorem trunc_of_lt {δ α : Ω} (h : α < δ) (x : Ω → UnitAddCircle) :
    trunc δ x α = x α := ite_eq_left h

private theorem trunc_of_le {δ α : Ω} (h : δ ≤ α) (x : Ω → UnitAddCircle) :
    trunc δ x α = 0 := ite_eq_right h.not_gt

private theorem trunc_trunc (δ ε : Ω) (x : Ω → UnitAddCircle) :
    trunc δ (trunc ε x) = trunc (min δ ε) x := by
  funext α
  simp only [trunc, lt_min_iff]
  split_ifs <;> simp_all

private theorem continuous_trunc (δ : Ω) : Continuous (trunc δ) := by
  refine continuous_pi fun α ↦ ?_
  by_cases h : α < δ
  · simpa only [trunc, h, ite_true] using continuous_apply α
  · simpa only [trunc, h, ite_false] using continuous_const

/-- The ambient space. -/
abbrev E : Type := Bool × (Ω → UnitAddCircle)

/-- All truncations of the points of the two copies of Moore's space. -/
def Y : Set E := {p | ∃ (β δ : Ω), p.2 = trunc δ (point z (colour p.1) β)}

private theorem support {p : E} (h : p ∈ Y) : ∃ δ, ∀ α, δ ≤ α → p.2 α = 0 := by
  obtain ⟨β, δ, h⟩ := h
  exact ⟨δ, fun α hα ↦ by rw [h, trunc_of_le hα]⟩

/-- Truncation as a map of the space. -/
noncomputable def cut (δ : Ω) (p : Y) : Y :=
  ⟨(p.val.1, trunc δ p.val.2), by
    obtain ⟨β, ε, h⟩ := p.property
    exact ⟨β, min δ ε, by rw [← trunc_trunc, ← h]⟩⟩

private theorem continuous_cut (δ : Ω) : Continuous (cut δ) :=
  ((continuous_fst.comp continuous_subtypeVal).prodMk
    ((continuous_trunc δ).comp (continuous_snd.comp continuous_subtypeVal))).subtype_mk _

private theorem point_mem (b : Bool) (β : Ω) : ((b, point z (colour b) β) : E) ∈ Y := by
  refine ⟨β, β, funext fun α ↦ ?_⟩
  by_cases h : α < β
  · rw [trunc_of_lt h]
  · rw [trunc_of_le (not_lt.mp h)]
    exact ite_eq_right h

/-- There are countably many truncations at a given ordinal. -/
private theorem countable_trunc (b : Bool) (δ : Ω) :
    (range fun β ↦ trunc δ (point z (colour b) β)).Countable := by
  classical
  let g (s : Iic δ → UnitAddCircle) (α : Ω) : UnitAddCircle :=
    if h : α < δ then s ⟨α, h.le⟩ else 0
  refine ((MooreStable.countable_projection b δ).image g).mono ?_
  rintro _ ⟨β, rfl⟩
  refine ⟨_, mem_range_self (⟨β⟩ : Copy b), funext fun α ↦ ?_⟩
  by_cases h : α < δ
  · simp only [g, dite_eq_left h, trunc_of_lt h, embed]
  · simp only [g, dite_eq_right h, trunc_of_le (not_lt.mp h)]

private theorem countable_cut (δ : Ω) : (range (cut δ)).Countable := by
  have h : (⋃ b : Bool, ⋃ ε ∈ Iic δ,
      (fun x ↦ ((b, x) : E)) '' range fun β ↦ trunc ε (point z (colour b) β)).Countable :=
    countable_iUnion fun b ↦ (OmegaOne.countable_Iic δ).biUnion fun ε _ ↦
      (countable_trunc b ε).image _
  refine countable_of_injective_of_countable_image Subtype.val_injective.injOn (h.mono ?_)
  rintro _ ⟨_, ⟨⟨⟨b, x⟩, β, ε, hx⟩, rfl⟩, rfl⟩
  refine mem_iUnion.mpr ⟨b, mem_biUnion (x := min δ ε) (min_le_left δ ε) ⟨_, ⟨β, rfl⟩, ?_⟩⟩
  simp only [cut] at hx ⊢
  rw [hx, trunc_trunc]

private theorem isLindelof_side (b : Bool) : IsLindelof {p : E | p ∈ Y ∧ p.1 = b} := by
  refine isLindelof_of_countable_subcover fun {ι} U hU hcov ↦ ?_
  have := hereditarily_lindelof b
  have hc : Continuous fun x : Copy b ↦ ((b, embed z (colour b) x) : E) :=
    continuous_const.prodMk (isInducing_embed _ _).continuous
  obtain ⟨t, ht, hsub⟩ := (isLindelof_range hc).elim_countable_subcover U hU (by
    rintro _ ⟨⟨β⟩, rfl⟩
    exact hcov ⟨point_mem b β, rfl⟩)
  have hO : IsOpen {x : Ω → UnitAddCircle | ((b, x) : E) ∈ ⋃ i ∈ t, U i} :=
    (isOpen_biUnion fun i _ ↦ hU i).preimage (Continuous.prodMk_right b)
  obtain ⟨δ, hδ⟩ := MooreStable.dependence b hO
  have hrest : (⋃ ε ∈ Iic δ, range fun β ↦ trunc ε (point z (colour b) β)).Countable :=
    (OmegaOne.countable_Iic δ).biUnion fun ε _ ↦ countable_trunc b ε
  have hi (x : Ω → UnitAddCircle) (hx : ((b, x) : E) ∈ Y) : ∃ i, ((b, x) : E) ∈ U i :=
    mem_iUnion.mp (hcov ⟨hx, rfl⟩)
  have : Nonempty ι := ⟨(hi _ (point_mem b ⊥)).choose⟩
  choose! i hi using hi
  refine ⟨t ∪ i '' (⋃ ε ∈ Iic δ, range fun β ↦ trunc ε (point z (colour b) β)),
    ht.union (hrest.image i), ?_⟩
  rintro ⟨_, x⟩ ⟨hxY, rfl⟩
  obtain ⟨β, ε, hx⟩ := id hxY
  simp only at hx
  rcases le_or_gt ε δ with h | h
  · refine mem_biUnion (Or.inr (mem_image_of_mem i ?_)) (hi x hxY)
    exact mem_biUnion (x := ε) h ⟨β, hx.symm⟩
  · have h1 := hδ ⟨β⟩ (hsub ⟨⟨β⟩, rfl⟩) x fun α hα ↦ by
      rw [hx, trunc_of_lt (hα.trans_lt h)]
      rfl
    obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp h1
    exact mem_biUnion (Or.inl hj) hm

private theorem lindelof : LindelofSpace Y := by
  rw [← isLindelof_iff_lindelofSpace]
  have h : Y = {p : E | p ∈ Y ∧ p.1 = false} ∪ {p : E | p ∈ Y ∧ p.1 = true} := by
    ext ⟨b, x⟩
    cases b <;> simp
  rw [h]
  exact (isLindelof_side false).union (isLindelof_side true)

/-! ### The Sokolov property -/

/-- A condition on finitely many coordinates of a point of a finite power. -/
abbrev Box (n : ℕ) : Type :=
  Finset (Fin (n + 1) × Ω × countableBasis UnitAddCircle) × (Fin (n + 1) → Bool)

/-- The set of points satisfying the condition. -/
def Box.toSet {n : ℕ} (B : Box n) : Set (Fin (n + 1) → Y) :=
  {p | (∀ i, (p i).val.1 = B.2 i) ∧ ∀ s ∈ B.1, (p s.1).val.2 s.2.1 ∈ s.2.2.val}

private theorem exists_conditions {u : Set Y} (hu : IsOpen u) {x : Y} (hx : x ∈ u) :
    ∃ S : Finset (Ω × countableBasis UnitAddCircle), (∀ s ∈ S, x.val.2 s.1 ∈ s.2.val) ∧
      ∀ y : Y, y.val.1 = x.val.1 → (∀ s ∈ S, y.val.2 s.1 ∈ s.2.val) → y ∈ u := by
  classical
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hu
  have hO' : IsOpen {w : Ω → UnitAddCircle | ((x.val.1, w) : E) ∈ O} :=
    hO.preimage (Continuous.prodMk_right x.val.1)
  obtain ⟨I, B, hB, hs⟩ := isOpen_pi_iff.mp hO' x.val.2 hx
  have hV (α : Ω) (hα : α ∈ I) : ∃ V : countableBasis UnitAddCircle, x.val.2 α ∈ V.val ∧
      V.val ⊆ B α := by
    obtain ⟨V, hV, h1, h2⟩ :=
      (isBasis_countableBasis UnitAddCircle).exists_subset_of_mem_open (hB α hα).2 (hB α hα).1
    exact ⟨⟨V, hV⟩, h1, h2⟩
  obtain ⟨V0, -⟩ : ∃ V : countableBasis UnitAddCircle, (0 : UnitAddCircle) ∈ V.val := by
    obtain ⟨V, hV, h1, -⟩ := (isBasis_countableBasis UnitAddCircle).exists_subset_of_mem_open
      (mem_univ (0 : UnitAddCircle)) isOpen_univ
    exact ⟨⟨V, hV⟩, h1⟩
  have : Nonempty (countableBasis UnitAddCircle) := ⟨V0⟩
  choose! V hV using hV
  refine ⟨I.image fun α ↦ (α, V α), ?_, fun y h1 h2 ↦ ?_⟩
  · intro s hs
    obtain ⟨α, hα, rfl⟩ := Finset.mem_image.mp hs
    exact (hV α hα).1
  · change y.val ∈ O
    have : y.val = (x.val.1, y.val.2) := by rw [← h1]
    rw [this]
    exact hs fun α hα ↦ (hV α hα).2 (h2 (α, V α) (Finset.mem_image_of_mem _ hα))

private theorem exists_box {n : ℕ} {O : Set (Fin (n + 1) → Y)} (hO : IsOpen O)
    {x : Fin (n + 1) → Y} (hx : x ∈ O) : ∃ B : Box n, x ∈ B.toSet ∧ B.toSet ⊆ O := by
  classical
  obtain ⟨u, hu, hs⟩ := isOpen_pi_iff'.mp hO x hx
  choose S hS1 hS2 using fun i ↦ exists_conditions (hu i).1 (hu i).2
  refine ⟨(Finset.univ.biUnion fun i ↦ (S i).image fun s ↦ (i, s), fun i ↦ (x i).val.1),
    ⟨fun i ↦ rfl, ?_⟩, ?_⟩
  · intro s hs
    obtain ⟨i, -, h⟩ := Finset.mem_biUnion.mp hs
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp h
    exact hS1 i t ht
  · rintro y ⟨h1, h2⟩
    refine hs fun i _ ↦ hS2 i (y i) (h1 i) fun s hs ↦ h2 (i, s) ?_
    exact Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i, Finset.mem_image_of_mem _ hs⟩

private theorem countable_boxes (n : ℕ) (ε : Ω) :
    {B : Box n | ∀ s ∈ B.1, s.2.1 < ε}.Countable := by
  have hb := (countable_countableBasis UnitAddCircle).to_subtype
  have h1 : {s : Fin (n + 1) × Ω × countableBasis UnitAddCircle | s.2.1 < ε}.Countable := by
    refine ((countable_univ (α := Fin (n + 1))).prod ((OmegaOne.countable_Iio ε).prod
      (countable_univ (α := countableBasis UnitAddCircle)))).mono ?_
    exact fun s hs ↦ mem_prod.mpr ⟨trivial, mem_prod.mpr ⟨hs, trivial⟩⟩
  have h2 : {S : Finset (Fin (n + 1) × Ω × countableBasis UnitAddCircle) |
      ∀ s ∈ S, s.2.1 < ε}.Countable :=
    ((countable_ofPred_finite_subset h1).preimage Finset.coe_injective).mono fun S hS ↦
      mem_preimage.mpr (mem_ofPred_eq ▸ ⟨S.finite_toSet, fun s hs ↦ hS s hs⟩)
  exact (h2.prod (countable_univ (α := Fin (n + 1) → Bool))).mono fun B hB ↦
    mem_prod.mpr ⟨hB, trivial⟩

private theorem sokolov : QagtPartQ2.IsSokolovSpace Y := by
  classical
  refine ⟨inferInstance, fun F hF ↦ ?_⟩
  have hr (n : ℕ) (B : Box n) : ∃ r : Ω, (B.toSet ∩ F n).Nonempty →
      ∃ p ∈ B.toSet ∩ F n, ∀ i, ∀ α, r ≤ α → (p i).val.2 α = 0 := by
    by_cases h : (B.toSet ∩ F n).Nonempty
    · obtain ⟨p, hp⟩ := h
      choose δ hδ using fun i ↦ support (p i).property
      refine ⟨Finset.univ.sup δ, fun _ ↦ ⟨p, hp, fun i α hα ↦ hδ i α ?_⟩⟩
      exact (Finset.le_sup (Finset.mem_univ i)).trans hα
    · exact ⟨⊥, fun h' ↦ (h h').elim⟩
  choose r hr using hr
  have hG (ε : Ω) : ∃ γ, ε < γ ∧ ∀ n, ∀ B : Box n, (∀ s ∈ B.1, s.2.1 < ε) → r n B ≤ γ := by
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable
      (countable_iUnion fun n ↦ (countable_boxes n ε).image (r n))
    refine ⟨max γ (Order.succ ε), lt_max_of_lt_right (Order.lt_succ ε), fun n B hB ↦ ?_⟩
    exact (hγ (mem_iUnion.mpr ⟨n, mem_image_of_mem _ hB⟩)).trans (le_max_left _ _)
  choose G hG1 hG2 using hG
  let d : ℕ → Ω := fun k ↦ Nat.rec ⊥ (fun _ e ↦ G e) k
  have hd : StrictMono d := strictMono_nat_of_lt_succ fun k ↦ hG1 (d k)
  have hdb : BddAbove (range d) := OmegaOne.bddAbove_of_countable (countable_range d)
  let D : Ω := ⨆ k, d k
  have hD (n : ℕ) (B : Box n) (hB : ∀ s ∈ B.1, s.2.1 < D) : r n B ≤ D := by
    choose! k hk using fun s hs ↦ (lt_ciSup_iff hdb).mp (hB s hs)
    refine (hG2 (d (B.1.sup k)) n B fun s hs ↦ ?_).trans (le_ciSup hdb (B.1.sup k + 1))
    exact (hk s hs).trans_le (hd.monotone (Finset.le_sup hs))
  refine ⟨cut D, continuous_cut D, ?_, fun n y hy ↦ ?_⟩
  · have := (countable_cut D).to_subtype
    exact ⟨range singleton, countable_range _, fun U _ x hx ↦
      ⟨{x}, mem_range_self x, rfl, singleton_subset_iff.mpr hx⟩⟩
  rw [← (hF n).closure_eq, mem_closure_iff]
  intro O hO hz
  obtain ⟨B, hB, hBO⟩ := exists_box hO hz
  let B' : Box n := (B.1.filter fun s ↦ s.2.1 < D, B.2)
  have hB' : ∀ s ∈ B'.1, s.2.1 < D := fun s hs ↦ (Finset.mem_filter.mp hs).2
  have hyB : y ∈ B'.toSet := by
    refine ⟨fun i ↦ hB.1 i, fun s hs ↦ ?_⟩
    have h1 := hB.2 s (Finset.mem_filter.mp hs).1
    simpa only [cut, Function.comp_apply, trunc_of_lt (hB' s hs)] using h1
  obtain ⟨p, ⟨hpB, hpF⟩, hp0⟩ := hr n B' ⟨y, hyB, hy⟩
  refine ⟨p, hBO ⟨fun i ↦ hpB.1 i, fun s hs ↦ ?_⟩, hpF⟩
  by_cases hsD : s.2.1 < D
  · exact hpB.2 s (Finset.mem_filter.mpr ⟨hs, hsD⟩)
  · have h1 := hB.2 s hs
    rw [hp0 _ _ ((hD n B' hB').trans (not_lt.mp hsD))]
    simpa only [cut, Function.comp_apply, trunc_of_le (not_lt.mp hsD)] using h1

/-! ### The square -/

/-- The coordinate of a point, shifted on the first copy. -/
private noncomputable def val (α : Ω) (p : Y) : UnitAddCircle :=
  (bif p.val.1 then 0 else z α) + p.val.2 α

private theorem continuous_val (α : Ω) : Continuous (val α) := by
  have h : Continuous fun b : Bool ↦ (bif b then 0 else z α) := continuous_of_discreteTopology
  exact (h.comp (continuous_fst.comp continuous_subtypeVal)).add
    ((continuous_apply α).comp (continuous_snd.comp continuous_subtypeVal))

private theorem not_lindelof_square : ¬ LindelofSpace (Y × Y) := by
  intro hl
  have hcl (b : Bool) : IsClosed {p : Y | p.val.1 = b} :=
    isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  have hK : IsClosed {p : Y × Y | p.1.val.1 = false ∧ p.2.val.1 = true} :=
    ((hcl false).preimage continuous_fst).inter ((hcl true).preimage continuous_snd)
  obtain ⟨t, ht, hcov⟩ := hK.isLindelof.elim_countable_subcover
    (fun α : Ω ↦ {p : Y × Y | val α p.1 ≠ val α p.2})
    (fun α ↦ isOpen_ne_fun ((continuous_val α).comp continuous_fst)
      ((continuous_val α).comp continuous_snd)) (by
      rintro ⟨p, q⟩ ⟨hp, hq⟩
      obtain ⟨β, hβ⟩ := support p.property
      obtain ⟨γ, hγ⟩ := support q.property
      refine mem_iUnion.mpr ⟨max β γ, ?_⟩
      have hz : z (max β γ) ≠ 0 := by
        simpa only [one_smul] using nsmul_ne_zero_of_linearIndependent (z := z)
          exists_linearIndependent_omegaOne.choose_spec (max β γ) (Nat.one_ne_zero)
      simp only at hp hq
      simpa [val, hp, hq, hβ _ (le_max_left β γ), hγ _ (le_max_right β γ)] using hz)
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable ht
  obtain ⟨β, hβ⟩ := exists_gt δ
  obtain ⟨α, hα, h⟩ := mem_iUnion₂.mp (hcov (show ((⟨_, point_mem false β⟩, ⟨_, point_mem true β⟩) :
    Y × Y) ∈ _ from ⟨rfl, rfl⟩))
  refine h ?_
  have hlt : α < β := (hδ hα).trans_lt hβ
  simp only [val, point, ite_eq_left hlt, colour, Bool.toNat_true,
    Bool.toNat_false, Nat.add_zero, Bool.cond_true, Bool.cond_false, zero_add]
  rw [succ_nsmul' (z α) (osc OmegaOne.coherentSeq lowerTrace α β + 1)]

/-- TBE-OP-3518: finite powers of a Lindelöf Sokolov space need not be Lindelöf. -/
public theorem op3518 : ¬ QagtPartQ2.TkachukSokolovLindelofFinitePowersLindelof := by
  intro h
  have h2 : LindelofSpace (Fin 2 → Y) := h Y sokolov lindelof 2
  refine not_lindelof_square ⟨?_⟩
  rw [← (Homeomorph.finTwoArrow (X := Y)).range_coe]
  exact isLindelof_range (Homeomorph.finTwoArrow (X := Y)).continuous

end TopologyByExample.OpenProblems.Resolved.MooreSokolov
