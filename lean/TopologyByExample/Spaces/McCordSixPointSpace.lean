/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Analysis.Normed.Order.Lattice
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Theorems.Disconnectedness

/-!
# McCord's 6-point Alexandrov space

We construct McCord's 6-point Alexandrov space `Space = Fin 3 × Bool` (with partial order
`p ≤ q ↔ p = q ∨ p.1 < q.1` and upper-set open sets):
* **Noetherian and scattered:** `Space` is finite and `T₀`, hence both Noetherian and scattered.
* **Simply connected:** `Space` is covered by the two open sets `V₀ = Space \ {(0, true)}` and
  `V₁ = Space \ {(0, false)}`, each of which has a minimum element and is therefore contractible
  (hence simply connected), with path-connected intersection `V₀ ∩ V₁`. By a Lebesgue-number
  subdivision on `[0, 1]`, every loop based at `(2, false)` is nullhomotopic.
* **Not contractible:** `Space` has no beat points; for any homotopy `H` starting at `id`, the set
  `{t | H (t, ·) = id}` is both open and closed in `[0, 1]`, so `H` cannot end at a constant map.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample

namespace TopologyByExample.McCordSixPointSpace

/-- The underlying set of McCord's 6-point Alexandrov space. -/
abbrev Space : Type := Fin 3 × Bool

/-- The specialization order on `Space`: `p ≤ q ↔ p = q ∨ p.1 < q.1`. -/
def leX (p q : Space) : Prop := p = q ∨ p.1 < q.1

private theorem leX_refl (p : Space) : leX p p := Or.inl rfl

private theorem leX_trans {p q r : Space} (h1 : leX p q) (h2 : leX q r) : leX p r := by
  rcases h1 with rfl | h1
  · exact h2
  · rcases h2 with rfl | h2
    · exact Or.inr h1
    · exact Or.inr (lt_trans h1 h2)

private theorem leX_antisymm {p q : Space} (h1 : leX p q) (h2 : leX q p) : p = q := by
  rcases h1 with rfl | h1
  · rfl
  · rcases h2 with rfl | h2
    · rfl
    · exact absurd (lt_trans h1 h2) (lt_irrefl _)

/-- The upper-set Alexandrov topology on `Space` induced by `leX`. -/
@[instance_reducible]
def topology : TopologicalSpace Space where
  IsOpen U := ∀ p q, p ∈ U → leX p q → q ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hU hV p q hp hle := ⟨hU p q hp.1 hle, hV p q hp.2 hle⟩
  isOpen_sUnion _ hS p q hp hle := by
    obtain ⟨U, hUS, hpU⟩ := mem_sUnion.1 hp
    exact mem_sUnion.2 ⟨U, hUS, hS U hUS p q hpU hle⟩

section

private local instance instTopX : TopologicalSpace Space := topology

private theorem not_gt_two (i : Fin 3) : ¬ ((2 : Fin 3) < i) := by fin_cases i <;> decide
private theorem not_lt_zero (i : Fin 3) : ¬ (i < (0 : Fin 3)) := by fin_cases i <;> decide
private theorem not_between_one_two (i : Fin 3) : ¬ ((1 : Fin 3) < i ∧ i < 2) := by
  fin_cases i <;> decide
private theorem not_between_zero_one (i : Fin 3) : ¬ ((0 : Fin 3) < i ∧ i < 1) := by
  fin_cases i <;> decide

private theorem isOpen_upSet (p : Space) : IsOpen {q : Space | leX p q} :=
  fun _ _ h1 h2 ↦ leX_trans h1 h2

private theorem isClosed_downSet (p : Space) : IsClosed {q : Space | leX q p} := by
  rw [← isOpen_compl_iff]
  intro q r hq hle hr
  exact hq (leX_trans hle hr)

private theorem continuous_mono {f : Space → Space} (hf : Continuous f) {p q : Space}
    (hle : leX p q) : leX (f p) (f q) := by
  have hopen : IsOpen (f ⁻¹' {r : Space | leX (f p) r}) := (isOpen_upSet (f p)).preimage hf
  exact hopen p q (leX_refl (f p)) hle

private theorem t0Space_X : T0Space Space := by
  refine ⟨fun p q h ↦ leX_antisymm ?_ ?_⟩
  · have h1 : p ∈ {r : Space | leX p r} := leX_refl p
    exact (h.mem_open_iff (isOpen_upSet p)).1 h1
  · have h2 : q ∈ {r : Space | leX q r} := leX_refl q
    exact (h.mem_open_iff (isOpen_upSet q)).2 h2

private theorem eq_of_gt_eq {f : Space → Space} (hmono : ∀ {x y}, leX x y → leX (f x) (f y))
    (hle : ∀ x, leX x (f x)) : ∀ x, f x = x := by
  have h2 : ∀ b : Bool, f (2, b) = (2, b) := fun b ↦ by
    rcases hle (2, b) with h | h
    · exact h.symm
    · exact absurd h (not_gt_two _)
  have h1 : ∀ b : Bool, f (1, b) = (1, b) := fun b ↦ by
    have hlf : leX (f (1, b)) (2, false) :=
      h2 false ▸ hmono (Or.inr (by decide : (1 : Fin 3) < 2))
    have hlt : leX (f (1, b)) (2, true) :=
      h2 true ▸ hmono (Or.inr (by decide : (1 : Fin 3) < 2))
    rcases hle (1, b) with h | h
    · exact h.symm
    · rcases hlf with h' | h'
      · rcases hlt with h'' | h''
        · exact absurd (congrArg Prod.snd (h'.symm.trans h'')) Bool.false_ne_true
        · exact absurd ⟨h, h''⟩ (not_between_one_two _)
      · exact absurd ⟨h, h'⟩ (not_between_one_two _)
  have h0 : ∀ b : Bool, f (0, b) = (0, b) := fun b ↦ by
    have hlf : leX (f (0, b)) (1, false) :=
      h1 false ▸ hmono (Or.inr (by decide : (0 : Fin 3) < 1))
    have hlt : leX (f (0, b)) (1, true) :=
      h1 true ▸ hmono (Or.inr (by decide : (0 : Fin 3) < 1))
    rcases hle (0, b) with h | h
    · exact h.symm
    · rcases hlf with h' | h'
      · rcases hlt with h'' | h''
        · exact absurd (congrArg Prod.snd (h'.symm.trans h'')) Bool.false_ne_true
        · exact absurd ⟨h, h''⟩ (not_between_zero_one _)
      · exact absurd ⟨h, h'⟩ (not_between_zero_one _)
  rintro ⟨i, b⟩
  fin_cases i
  · exact h0 b
  · exact h1 b
  · exact h2 b

private theorem eq_of_lt_eq {f : Space → Space} (hmono : ∀ {x y}, leX x y → leX (f x) (f y))
    (hle : ∀ x, leX (f x) x) : ∀ x, f x = x := by
  have h0 : ∀ b : Bool, f (0, b) = (0, b) := fun b ↦ by
    rcases hle (0, b) with h | h
    · exact h
    · exact absurd h (not_lt_zero _)
  have h1 : ∀ b : Bool, f (1, b) = (1, b) := fun b ↦ by
    have hlf : leX (0, false) (f (1, b)) :=
      h0 false ▸ hmono (Or.inr (by decide : (0 : Fin 3) < 1))
    have hlt : leX (0, true) (f (1, b)) :=
      h0 true ▸ hmono (Or.inr (by decide : (0 : Fin 3) < 1))
    rcases hle (1, b) with h | h
    · exact h
    · rcases hlf with h' | h'
      · rcases hlt with h'' | h''
        · exact absurd (congrArg Prod.snd (h'.trans h''.symm)) Bool.false_ne_true
        · exact absurd ⟨h'', h⟩ (not_between_zero_one _)
      · exact absurd ⟨h', h⟩ (not_between_zero_one _)
  have h2 : ∀ b : Bool, f (2, b) = (2, b) := fun b ↦ by
    have hlf : leX (1, false) (f (2, b)) :=
      h1 false ▸ hmono (Or.inr (by decide : (1 : Fin 3) < 2))
    have hlt : leX (1, true) (f (2, b)) :=
      h1 true ▸ hmono (Or.inr (by decide : (1 : Fin 3) < 2))
    rcases hle (2, b) with h | h
    · exact h
    · rcases hlf with h' | h'
      · rcases hlt with h'' | h''
        · exact absurd (congrArg Prod.snd (h'.trans h''.symm)) Bool.false_ne_true
        · exact absurd ⟨h'', h⟩ (not_between_one_two _)
      · exact absurd ⟨h', h⟩ (not_between_one_two _)
  rintro ⟨i, b⟩
  fin_cases i
  · exact h0 b
  · exact h1 b
  · exact h2 b

/-! ### Simple connectedness via two contractible open charts -/

private def V0 : Set Space := {p | p ≠ (0, true)}
private def V1 : Set Space := {p | p ≠ (0, false)}

private theorem isOpen_V0 : IsOpen V0 := fun p q hp hle hq ↦ by
  subst hq
  rcases hle with rfl | hlt
  · exact hp rfl
  · exact not_lt_zero _ hlt

private theorem isOpen_V1 : IsOpen V1 := fun p q hp hle hq ↦ by
  subst hq
  rcases hle with rfl | hlt
  · exact hp rfl
  · exact not_lt_zero _ hlt

private theorem contractible_of_bottom {U : Set Space} (b : U)
    (hb : ∀ p : U, leX b.val p.val) : ContractibleSpace U := by
  refine (contractible_iff_id_nullhomotopic U).2 ⟨b, ⟨⟨⟨fun sp ↦ if sp.1 = 1 then b else sp.2,
    ?_⟩, fun p ↦ by simp, fun p ↦ by simp⟩⟩⟩
  rw [continuous_def]
  intro W hW
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hW
  by_cases hbO : b.val ∈ O
  · have hEq : (fun sp : unitInterval × U ↦ if sp.1 = 1 then b else sp.2) ⁻¹'
        (Subtype.val ⁻¹' O) = univ := by
      apply eq_univ_of_forall
      rintro ⟨s, p⟩
      simp only [mem_preimage]
      split_ifs
      · exact hbO
      · exact hO b.val p.val hbO (hb p)
    rw [hEq]
    exact isOpen_univ
  · have hEq : (fun sp : unitInterval × U ↦ if sp.1 = 1 then b else sp.2) ⁻¹'
        (Subtype.val ⁻¹' O) = ({s : unitInterval | s ≠ 1}) ×ˢ (Subtype.val ⁻¹' O) := by
      ext ⟨s, p⟩
      simp only [mem_preimage, mem_prod, mem_ofPred_eq]
      split_ifs with hs
      · exact ⟨fun h ↦ absurd h hbO, fun h ↦ absurd hs h.1⟩
      · exact ⟨fun h ↦ ⟨hs, h⟩, fun h ↦ h.2⟩
    rw [hEq]
    exact (isClosed_singleton.isOpen_compl).prod (hO.preimage continuous_subtypeVal)

private theorem contractible_V0 : ContractibleSpace V0 :=
  contractible_of_bottom ⟨(0, false), by change ((0 : Fin 3), false) ≠ (0, true); decide⟩
    fun ⟨⟨i, b⟩, hp⟩ ↦ by
      fin_cases i
      · cases b
        · exact Or.inl rfl
        · exact absurd rfl hp
      · exact Or.inr (by change (0 : Fin 3) < 1; decide)
      · exact Or.inr (by change (0 : Fin 3) < 2; decide)

private theorem contractible_V1 : ContractibleSpace V1 :=
  contractible_of_bottom ⟨(0, true), by change ((0 : Fin 3), true) ≠ (0, false); decide⟩
    fun ⟨⟨i, b⟩, hp⟩ ↦ by
      fin_cases i
      · cases b
        · exact absurd rfl hp
        · exact Or.inl rfl
      · exact Or.inr (by change (0 : Fin 3) < 1; decide)
      · exact Or.inr (by change (0 : Fin 3) < 2; decide)

/-- Helper: a path in `Space` from `q` to `p` whenever `leX p q`. -/
private noncomputable def pathOfLe {p q : Space} (hle : leX p q) : Path q p where
  toFun t := if t = 1 then p else q
  continuous_toFun := by
    rw [continuous_def]
    intro O hO
    by_cases hpO : p ∈ O
    · have hEq : (fun t : unitInterval ↦ if t = 1 then p else q) ⁻¹' O = univ := by
        apply eq_univ_of_forall; intro t; simp only [mem_preimage]
        split_ifs
        · exact hpO
        · exact hO p q hpO hle
      rw [hEq]; exact isOpen_univ
    · by_cases hqO : q ∈ O
      · have hEq : (fun t : unitInterval ↦ if t = 1 then p else q) ⁻¹' O =
            {t : unitInterval | t ≠ 1} := by
          ext t; simp only [mem_preimage, mem_ofPred_eq]
          split_ifs with ht
          · exact ⟨fun h ↦ absurd h hpO, fun h ↦ absurd ht h⟩
          · exact ⟨fun _ ↦ ht, fun _ ↦ hqO⟩
        rw [hEq]; exact isClosed_singleton.isOpen_compl
      · have hEq : (fun t : unitInterval ↦ if t = 1 then p else q) ⁻¹' O = ∅ := by
          ext t; simp only [mem_preimage, mem_empty_iff_false, iff_false]
          split_ifs <;> assumption
        rw [hEq]; exact isOpen_empty
  source' := by simp
  target' := by simp

private def x0 : Space := (2, false)

/-- Canonical path from `x0 = (2, false)` to `p`, staying in `V0 ∩ V1` when `p ∈ V0 ∩ V1`,
in `V0` when `p ∈ V0`, and in `V1` when `p ∈ V1`. -/
private noncomputable def canonPath (p : Space) : Path x0 p :=
  match p with
  | (2, false) => Path.refl x0
  | (1, false) => pathOfLe (Or.inr (by decide : (1 : Fin 3) < 2))
  | (1, true) => pathOfLe (Or.inr (by decide : (1 : Fin 3) < 2))
  | (2, true) =>
    (pathOfLe (p := (1, false)) (q := x0) (Or.inr (by decide : (1 : Fin 3) < 2))).trans
      (pathOfLe (p := (1, false)) (q := (2, true)) (Or.inr (by decide : (1 : Fin 3) < 2))).symm
  | (0, false) => pathOfLe (Or.inr (by decide : (0 : Fin 3) < 2))
  | (0, true) => pathOfLe (Or.inr (by decide : (0 : Fin 3) < 2))

private theorem pathOfLe_mem {p q : Space} (hle : leX p q) {S : Set Space} (hp : p ∈ S)
    (hq : q ∈ S) (t : unitInterval) : pathOfLe hle t ∈ S := by
  change (if t = 1 then p else q) ∈ S
  split_ifs <;> assumption

private theorem canonPath_mem_V0 {p : Space} (hp : p ∈ V0) (t : unitInterval) :
    canonPath p t ∈ V0 := by
  have hx0V0 : x0 ∈ V0 := by change ((2 : Fin 3), false) ≠ (0, true); decide
  rcases p with ⟨i, b⟩
  fin_cases i <;> cases b
  · exact pathOfLe_mem (Or.inr (by decide : (0 : Fin 3) < 2))
      (by change ((0 : Fin 3), false) ≠ (0, true); decide) hx0V0 t
  · exact absurd rfl hp
  · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
      (by change ((1 : Fin 3), false) ≠ (0, true); decide) hx0V0 t
  · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
      (by change ((1 : Fin 3), true) ≠ (0, true); decide) hx0V0 t
  · exact hx0V0
  · change Path.trans _ _ t ∈ V0
    rw [Path.trans_apply]
    split_ifs
    · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
        (by change ((1 : Fin 3), false) ≠ (0, true); decide) hx0V0 _
    · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
        (by change ((1 : Fin 3), false) ≠ (0, true); decide)
        (by change ((2 : Fin 3), true) ≠ (0, true); decide) _

private theorem canonPath_mem_V1 {p : Space} (hp : p ∈ V1) (t : unitInterval) :
    canonPath p t ∈ V1 := by
  have hx0V1 : x0 ∈ V1 := by change ((2 : Fin 3), false) ≠ (0, false); decide
  rcases p with ⟨i, b⟩
  fin_cases i <;> cases b
  · exact absurd rfl hp
  · exact pathOfLe_mem (Or.inr (by decide : (0 : Fin 3) < 2))
      (by change ((0 : Fin 3), true) ≠ (0, false); decide) hx0V1 t
  · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
      (by change ((1 : Fin 3), false) ≠ (0, false); decide) hx0V1 t
  · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
      (by change ((1 : Fin 3), true) ≠ (0, false); decide) hx0V1 t
  · exact hx0V1
  · change Path.trans _ _ t ∈ V1
    rw [Path.trans_apply]
    split_ifs
    · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
        (by change ((1 : Fin 3), false) ≠ (0, false); decide) hx0V1 _
    · exact pathOfLe_mem (Or.inr (by decide : (1 : Fin 3) < 2))
        (by change ((1 : Fin 3), false) ≠ (0, false); decide)
        (by change ((2 : Fin 3), true) ≠ (0, false); decide) _

/-- Any loop in `Space` whose image lies in a contractible subspace `U` is nullhomotopic. -/
private theorem loop_homotopic_refl_of_subset {U : Set Space} [ContractibleSpace U]
    (γ : Path x0 x0) (hγ : ∀ t, γ t ∈ U) : Path.Homotopic γ (Path.refl x0) := by
  have _ : SimplyConnectedSpace U := inferInstance
  let xU : U := ⟨x0, γ.source ▸ hγ 0⟩
  let γU : Path xU xU :=
    ⟨⟨fun t ↦ ⟨γ t, hγ t⟩, γ.continuous.subtype_mk hγ⟩,
      Subtype.ext γ.source, Subtype.ext γ.target⟩
  have hsub : Subsingleton (Path.Homotopic.Quotient xU xU) :=
    (simply_connected_iff_paths_homotopic.1 inferInstance).2 xU xU
  have hU : Path.Homotopic γU (Path.refl xU) :=
    Quotient.exact (hsub.elim (Path.Homotopic.Quotient.mk γU)
      (Path.Homotopic.Quotient.mk (Path.refl xU)))
  exact hU.map ⟨Subtype.val, continuous_subtypeVal⟩

/-- Restriction of a path `γ : Path a b` to the subinterval `[s₀, s₁]`. -/
private def subPath {a b : Space} (γ : Path a b) (s₀ s₁ : unitInterval) :
    Path (γ s₀) (γ s₁) where
  toFun t := γ ⟨(1 - (t : ℝ)) * s₀ + (t : ℝ) * s₁, by
    have ht0 : 0 ≤ (t : ℝ) := t.property.1
    have ht1 : (t : ℝ) ≤ 1 := t.property.2
    have h00 : 0 ≤ (s₀ : ℝ) := s₀.property.1
    have h01 : (s₀ : ℝ) ≤ 1 := s₀.property.2
    have h10 : 0 ≤ (s₁ : ℝ) := s₁.property.1
    have h11 : (s₁ : ℝ) ≤ 1 := s₁.property.2
    constructor <;> nlinarith⟩
  continuous_toFun := by
    refine γ.continuous.comp (Continuous.subtype_mk ?_ _)
    fun_prop
  source' := by simp
  target' := by simp

private theorem subPath_trans_homotopic {a b : Space} (γ : Path a b) (s₀ s₁ s₂ : unitInterval) :
    Path.Homotopic ((subPath γ s₀ s₁).trans (subPath γ s₁ s₂)) (subPath γ s₀ s₂) := by
  let reparam : unitInterval × unitInterval → unitInterval := fun ⟨r, t⟩ ↦
    let p0 : ℝ := if (t : ℝ) ≤ 1 / 2
      then (1 - 2 * (t : ℝ)) * s₀ + (2 * (t : ℝ)) * s₁
      else (1 - (2 * (t : ℝ) - 1)) * s₁ + (2 * (t : ℝ) - 1) * s₂
    let p1 : ℝ := (1 - (t : ℝ)) * s₀ + (t : ℝ) * s₂
    ⟨(1 - (r : ℝ)) * p0 + (r : ℝ) * p1, by
      have hr0 : 0 ≤ (r : ℝ) := r.property.1
      have hr1 : (r : ℝ) ≤ 1 := r.property.2
      have ht0 : 0 ≤ (t : ℝ) := t.property.1
      have ht1 : (t : ℝ) ≤ 1 := t.property.2
      have h00 : 0 ≤ (s₀ : ℝ) := s₀.property.1
      have h01 : (s₀ : ℝ) ≤ 1 := s₀.property.2
      have h10 : 0 ≤ (s₁ : ℝ) := s₁.property.1
      have h11 : (s₁ : ℝ) ≤ 1 := s₁.property.2
      have h20 : 0 ≤ (s₂ : ℝ) := s₂.property.1
      have h21 : (s₂ : ℝ) ≤ 1 := s₂.property.2
      have hp0_0 : 0 ≤ p0 := by dsimp [p0]; split_ifs <;> nlinarith
      have hp0_1 : p0 ≤ 1 := by dsimp [p0]; split_ifs <;> nlinarith
      have hp1_0 : 0 ≤ p1 := by dsimp [p1]; nlinarith
      have hp1_1 : p1 ≤ 1 := by dsimp [p1]; nlinarith
      constructor <;> nlinarith⟩
  have hcont : Continuous reparam := by
    refine Continuous.subtype_mk ?_ _
    have hp0_cont : Continuous fun t : unitInterval ↦
        if (t : ℝ) ≤ 1 / 2
        then (1 - 2 * (t : ℝ)) * (s₀ : ℝ) + (2 * (t : ℝ)) * (s₁ : ℝ)
        else (1 - (2 * (t : ℝ) - 1)) * (s₁ : ℝ) + (2 * (t : ℝ) - 1) * (s₂ : ℝ) := by
      refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_subtypeVal continuous_const ?_
      intro t ht
      rw [ht]; ring
    have hp1_cont : Continuous fun t : unitInterval ↦
        (1 - (t : ℝ)) * (s₀ : ℝ) + (t : ℝ) * (s₂ : ℝ) := by fun_prop
    exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
      (hp0_cont.comp continuous_snd)).add
      ((continuous_subtypeVal.comp continuous_fst).mul (hp1_cont.comp continuous_snd))
  refine ⟨⟨⟨⟨fun rt ↦ γ (reparam rt), γ.continuous.comp hcont⟩, ?_, ?_⟩, ?_⟩⟩
  · intro t
    change γ (reparam (0, t)) = ((subPath γ s₀ s₁).trans (subPath γ s₁ s₂)) t
    rw [Path.trans_apply]
    dsimp [reparam, subPath]
    split_ifs with h
    · exact congrArg γ (Subtype.ext (by ring))
    · exact congrArg γ (Subtype.ext (by ring))
  · intro t
    change γ (reparam (1, t)) = subPath γ s₀ s₂ t
    dsimp [reparam, subPath]
    exact congrArg γ (Subtype.ext (by ring))
  · intro r t ht
    rcases ht with rfl | rfl
    · change γ (reparam (r, 0)) = ((subPath γ s₀ s₁).trans (subPath γ s₁ s₂)) 0
      rw [Path.source]
      dsimp [reparam, subPath]
      exact congrArg γ (Subtype.ext (by simp; ring))
    · change γ (reparam (r, 1)) = ((subPath γ s₀ s₁).trans (subPath γ s₁ s₂)) 1
      rw [Path.target]
      dsimp [reparam, subPath]
      exact congrArg γ (Subtype.ext (by
        change (1 - (r : ℝ)) * (if (1 : ℝ) ≤ 1 / 2 then _ else _) + _ = _
        split_ifs
        · linarith
        · ring))

private theorem cast_trans_homotopic {a a' b c : Space} (p : Path a b) (q : Path b c)
    (h : a' = a) : Path.Homotopic ((p.cast h rfl).trans q) ((p.trans q).cast h rfl) := by
  subst h; exact Path.Homotopic.refl _

private theorem cast_homotopic {a a' b : Space} {p q : Path a b} (h : Path.Homotopic p q)
    (ha : a' = a) : Path.Homotopic (p.cast ha rfl) (q.cast ha rfl) := by
  subst ha; exact h

/-- McCord's 6-point Alexandrov space is Noetherian. -/
theorem noetherianSpace : @NoetherianSpace Space topology := by
  let _ : TopologicalSpace Space := topology
  infer_instance

/-- McCord's 6-point Alexandrov space is scattered. -/
theorem scatteredSpace : @ScatteredSpace Space topology := by
  let _ : TopologicalSpace Space := topology
  have _ : T0Space Space := t0Space_X
  exact ScatteredSpace.of_finite

/-- McCord's 6-point Alexandrov space is not contractible. -/
theorem not_contractibleSpace : ¬ @ContractibleSpace Space topology := by
  intro hContr
  obtain ⟨c, ⟨H⟩⟩ := (contractible_iff_id_nullhomotopic Space).1 hContr
  let A : Set unitInterval := {t | ∀ x : Space, H (t, x) = x}
  have h0A : (0 : unitInterval) ∈ A := fun x ↦ H.apply_zero x
  have h1A : (1 : unitInterval) ∉ A := fun h1 ↦ by
    have h1f : H (1, (0, false)) = (0, false) := h1 (0, false)
    have h1t : H (1, (0, true)) = (0, true) := h1 (0, true)
    have hc1 : H (1, (0, false)) = c := H.apply_one (0, false)
    have hc2 : H (1, (0, true)) = c := H.apply_one (0, true)
    exact Bool.false_ne_true (congrArg Prod.snd (h1f.symm.trans (hc1.trans (hc2.symm.trans h1t))))
  have hAopen : IsOpen A := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    have hmem : ∀ x : Space, {s : unitInterval | leX x (H (s, x))} ∈ 𝓝 t := fun x ↦ by
      have hcont : Continuous (fun s : unitInterval ↦ H (s, x)) :=
        H.continuous.comp (continuous_id.prodMk continuous_const)
      exact ((isOpen_upSet x).preimage hcont).mem_nhds (by simp [ht x, leX_refl])
    filter_upwards [Filter.eventually_all.2 hmem] with s hs
    exact eq_of_gt_eq
      (fun hxy ↦ continuous_mono (H.continuous.comp (continuous_const.prodMk continuous_id)) hxy)
      hs
  have hAclosed : IsClosed A := by
    rw [← closure_subset_iff_isClosed]
    intro t ht
    have hle : ∀ x : Space, leX (H (t, x)) x := fun x ↦ by
      have hcl : IsClosed {s : unitInterval | leX (H (s, x)) x} :=
        (isClosed_downSet x).preimage (H.continuous.comp (continuous_id.prodMk continuous_const))
      have hsub : A ⊆ {s : unitInterval | leX (H (s, x)) x} := fun s hs ↦ by
        simp [hs x, leX_refl]
      exact hcl.closure_subset_iff.2 hsub ht
    exact eq_of_lt_eq
      (fun hxy ↦ continuous_mono (H.continuous.comp (continuous_const.prodMk continuous_id)) hxy)
      hle
  rcases isClopen_iff.1 ⟨hAclosed, hAopen⟩ with hEq | hEq
  · rw [hEq] at h0A; exact h0A
  · exact h1A (hEq.symm ▸ trivial)

/-- McCord's 6-point Alexandrov space is simply connected. -/
theorem simplyConnectedSpace : @SimplyConnectedSpace Space topology := by
  have hPC : PathConnectedSpace Space :=
    ⟨⟨x0⟩, fun y z ↦ Joined.trans (Joined.symm ⟨canonPath y⟩) ⟨canonPath z⟩⟩
  rw [simply_connected_iff_paths_homotopic]
  refine ⟨hPC, fun a b ↦ ?_⟩
  have hloop : ∀ γ : Path x0 x0, Path.Homotopic γ (Path.refl x0) := by
    intro γ
    have hcov : (univ : Set unitInterval) ⊆ ⋃ i : Bool,
        if i then γ ⁻¹' V1 else γ ⁻¹' V0 := by
      intro t _
      refine mem_iUnion.2 ?_
      by_cases h : γ t = (0, false)
      · exact ⟨false, by simp [V0, h]⟩
      · exact ⟨true, by simp [V1, h]⟩
    have hopen : ∀ i : Bool, IsOpen (if i then γ ⁻¹' V1 else γ ⁻¹' V0) := fun i ↦ by
      cases i
      · exact isOpen_V0.preimage γ.continuous
      · exact isOpen_V1.preimage γ.continuous
    obtain ⟨δ, hδpos, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ hopen hcov
    obtain ⟨N, hN⟩ := exists_nat_gt (1 / δ)
    have hNpos : 0 < N := by
      by_contra h0
      have hN0 : N = 0 := Nat.eq_zero_of_not_pos h0
      subst hN0
      have : (0 : ℝ) < 1 / δ := by positivity
      linarith
    have hstep_lt : (1 : ℝ) / N < δ := by
      rw [div_lt_iff₀ (Nat.cast_pos.2 hNpos)]
      rw [div_lt_iff₀ hδpos] at hN
      linarith
    let pt : ∀ k ≤ N, unitInterval := fun k hk ↦
      ⟨(k : ℝ) / N, div_nonneg (Nat.cast_nonneg k) (Nat.cast_nonneg N),
        div_le_one_of_le₀ (Nat.cast_le.2 hk) (Nat.cast_nonneg N)⟩
    have hind : ∀ k (hk : k ≤ N),
        Path.Homotopic
          (((subPath γ 0 (pt k hk)).cast γ.source.symm rfl).trans (canonPath (γ (pt k hk))).symm)
          (Path.refl x0) := by
      intro k
      induction k with
      | zero =>
        intro hk
        have hpt0 : pt 0 hk = 0 := Subtype.ext (by simp [pt])
        have hγ0 : γ (pt 0 hk) = x0 := by rw [hpt0, γ.source]
        have hEq : (((subPath γ 0 (pt 0 hk)).cast γ.source.symm rfl).trans
            (canonPath (γ (pt 0 hk))).symm) = (Path.refl x0).trans (Path.refl x0).symm := by
          apply Path.ext; funext t
          rw [Path.trans_apply, Path.trans_apply]
          split_ifs
          · change γ ⟨(1 - _) * (0 : unitInterval) + _ * pt 0 hk, _⟩ = x0
            have h0 : (pt 0 hk : ℝ) = 0 := by simp [pt]
            exact (congrArg γ (Subtype.ext (by simp [h0]))).trans γ.source
          · change canonPath (γ (pt 0 hk)) _ = Path.refl x0 _
            rw [hγ0]; rfl
        rw [hEq]
        exact (Path.Homotopic.refl_trans _).trans (Path.Homotopic.refl _)
      | succ k ih =>
        intro hk
        have hk' : k ≤ N := Nat.le_of_succ_le hk
        have hstep_in : ∃ i : Bool,
            ∀ t : unitInterval, subPath γ (pt k hk') (pt (k + 1) hk) t ∈
              (if i then V1 else V0) := by
          obtain ⟨i, hi⟩ := hleb (pt k hk') trivial
          refine ⟨i, fun t ↦ ?_⟩
          have hmem : (⟨(1 - (t : ℝ)) * pt k hk' + (t : ℝ) * pt (k + 1) hk, by
                have ht0 := t.property.1; have ht1 := t.property.2
                have h00 := (pt k hk').property.1; have h01 := (pt k hk').property.2
                have h10 := (pt (k + 1) hk).property.1; have h11 := (pt (k + 1) hk).property.2
                constructor <;> nlinarith⟩ : unitInterval) ∈ Metric.ball (pt k hk') δ := by
            rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
            dsimp [pt]
            have hNposR : (0 : ℝ) < N := Nat.cast_pos.2 hNpos
            have hdiff : ((1 - (t : ℝ)) * ((k : ℝ) / N) + (t : ℝ) * (((k + 1 : ℕ) : ℝ) / N)) -
                (k : ℝ) / N = (t : ℝ) / N := by
              push_cast; field_simp; ring
            rw [hdiff, abs_of_nonneg (div_nonneg t.property.1 hNposR.le)]
            calc (t : ℝ) / N ≤ 1 / N := div_le_div_of_nonneg_right t.property.2 hNposR.le
              _ < δ := hstep_lt
          have hhi := hi hmem
          cases i <;> exact hhi
        let seg := subPath γ (pt k hk') (pt (k + 1) hk)
        let loopSeg : Path x0 x0 :=
          (canonPath (γ (pt k hk'))).trans (seg.trans (canonPath (γ (pt (k + 1) hk))).symm)
        have hloopSeg : Path.Homotopic loopSeg (Path.refl x0) := by
          obtain ⟨i, hi⟩ := hstep_in
          cases i with
          | false =>
            have _ : ContractibleSpace V0 := contractible_V0
            refine loop_homotopic_refl_of_subset (U := V0) loopSeg fun t ↦ ?_
            have h0 : γ (pt k hk') ∈ V0 := by simpa [seg, subPath] using hi 0
            have h1 : γ (pt (k + 1) hk) ∈ V0 := by simpa [seg, subPath] using hi 1
            dsimp [loopSeg]
            rw [Path.trans_apply]
            split_ifs
            · exact canonPath_mem_V0 h0 _
            · rw [Path.trans_apply]
              split_ifs
              · exact hi _
              · exact canonPath_mem_V0 h1 _
          | true =>
            have _ : ContractibleSpace V1 := contractible_V1
            refine loop_homotopic_refl_of_subset (U := V1) loopSeg fun t ↦ ?_
            have h0 : γ (pt k hk') ∈ V1 := by simpa [seg, subPath] using hi 0
            have h1 : γ (pt (k + 1) hk) ∈ V1 := by simpa [seg, subPath] using hi 1
            dsimp [loopSeg]
            rw [Path.trans_apply]
            split_ifs
            · exact canonPath_mem_V1 h0 _
            · rw [Path.trans_apply]
              split_ifs
              · exact hi _
              · exact canonPath_mem_V1 h1 _
        have hsplit : Path.Homotopic
            (((subPath γ 0 (pt k hk')).cast γ.source.symm rfl).trans seg)
            ((subPath γ 0 (pt (k + 1) hk)).cast γ.source.symm rfl) :=
          (cast_trans_homotopic _ _ _).trans
            (cast_homotopic (subPath_trans_homotopic γ 0 (pt k hk') (pt (k + 1) hk)) γ.source.symm)
        have hstep_hom : Path.Homotopic
            (((subPath γ 0 (pt (k + 1) hk)).cast γ.source.symm rfl).trans
              (canonPath (γ (pt (k + 1) hk))).symm)
            (Path.refl x0) := by
          refine (Path.Homotopic.hcomp hsplit.symm (Path.Homotopic.refl _)).trans ?_
          refine (Path.Homotopic.trans_assoc _ _ _).trans ?_
          have hmid : Path.Homotopic (seg.trans (canonPath (γ (pt (k + 1) hk))).symm)
              ((canonPath (γ (pt k hk'))).symm.trans loopSeg) :=
            (Path.Homotopic.refl_trans _).symm.trans
              ((Path.Homotopic.hcomp (Path.Homotopic.symm_trans _).symm
                (Path.Homotopic.refl _)).trans (Path.Homotopic.trans_assoc _ _ _))
          refine (Path.Homotopic.hcomp (Path.Homotopic.refl _) hmid).trans ?_
          refine (Path.Homotopic.trans_assoc _ _ _).symm.trans ?_
          exact (Path.Homotopic.hcomp (ih hk') hloopSeg).trans (Path.Homotopic.refl_trans _)
        exact hstep_hom
    have hNind := hind N le_rfl
    have hptN : pt N le_rfl = 1 := Subtype.ext (by simp [pt, Nat.cast_ne_zero.2 hNpos.ne'])
    have hγN : γ (pt N le_rfl) = x0 := by rw [hptN, γ.target]
    have hEq : (((subPath γ 0 (pt N le_rfl)).cast γ.source.symm rfl).trans
        (canonPath (γ (pt N le_rfl))).symm) = γ.trans (Path.refl x0).symm := by
      apply Path.ext; funext t
      rw [Path.trans_apply, Path.trans_apply]
      split_ifs
      · dsimp [subPath, Path.cast]
        have h1 : (pt N le_rfl : ℝ) = 1 := by simp [pt, Nat.cast_ne_zero.2 hNpos.ne']
        exact congrArg γ (Subtype.ext (by simp [h1]))
      · change canonPath (γ (pt N le_rfl)) _ = Path.refl x0 _
        rw [hγN]; rfl
    rw [hEq] at hNind
    exact (Path.Homotopic.trans_refl γ).symm.trans hNind
  refine ⟨fun p q ↦ ?_⟩
  induction p, q using Quotient.ind₂ with
  | _ γ₁ γ₂ =>
    apply Quotient.sound
    let α := canonPath a
    have hL : Path.Homotopic (α.trans ((γ₁.trans γ₂.symm).trans α.symm)) (Path.refl x0) :=
      hloop _
    have hconj : Path.Homotopic (γ₁.trans γ₂.symm) (Path.refl a) := by
      have hstep1 : Path.Homotopic (γ₁.trans γ₂.symm)
          ((α.symm.trans α).trans ((γ₁.trans γ₂.symm).trans (α.symm.trans α))) :=
        (Path.Homotopic.refl_trans _).symm.trans
          (Path.Homotopic.hcomp (Path.Homotopic.symm_trans α).symm
            ((Path.Homotopic.trans_refl _).symm.trans
              (Path.Homotopic.hcomp (Path.Homotopic.refl _) (Path.Homotopic.symm_trans α).symm)))
      have hstep2 : Path.Homotopic
          ((α.symm.trans α).trans ((γ₁.trans γ₂.symm).trans (α.symm.trans α)))
          (α.symm.trans ((α.trans ((γ₁.trans γ₂.symm).trans α.symm)).trans α)) :=
        (Path.Homotopic.trans_assoc _ _ _).trans
          (Path.Homotopic.hcomp (Path.Homotopic.refl _)
            ((Path.Homotopic.hcomp (Path.Homotopic.refl _)
              (Path.Homotopic.trans_assoc _ _ _).symm).trans
              (Path.Homotopic.trans_assoc _ _ _).symm))
      have hstep3 : Path.Homotopic
          (α.symm.trans ((α.trans ((γ₁.trans γ₂.symm).trans α.symm)).trans α))
          (Path.refl a) :=
        (Path.Homotopic.hcomp (Path.Homotopic.refl _)
          ((Path.Homotopic.hcomp hL (Path.Homotopic.refl _)).trans
            (Path.Homotopic.refl_trans _))).trans (Path.Homotopic.symm_trans α)
      exact hstep1.trans (hstep2.trans hstep3)
    exact (Path.Homotopic.trans_refl γ₁).symm.trans
      ((Path.Homotopic.hcomp (Path.Homotopic.refl _) (Path.Homotopic.symm_trans γ₂).symm).trans
        ((Path.Homotopic.trans_assoc _ _ _).symm.trans
          ((Path.Homotopic.hcomp hconj (Path.Homotopic.refl _)).trans
            (Path.Homotopic.refl_trans γ₂))))

end

end TopologyByExample.McCordSixPointSpace
