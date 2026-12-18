/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer011
public import VaughtConjecture.Layer037

/-!
# `VaughtConjecture.Layer040`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.FiniteAssemblyInstance
section _Consolidated_001

/-! # The concrete assembled domain: one unconditional three-level `SemScheme`

The regression instance of `Knight/FiniteAssembly.lean`: the family `family₀` at alphabet bound
`8` — proper constant `v₀ = ω+1`; base core `t₀` (`v₀` at grade one, `⊥` at grade two, cap
`γ₀ = ω+4`); capped cells `a₁ = (t₀, ω+3)`, `a₂ = (t₀, ω+4)`; the owned witnesses `t₀.wit2`,
`witness1 t₀`, `(t₀.wit2).wit`.  Eleven cells; not mute (`family₀_not_mute`); two distinct
level-three rows (`family₀_distinct_rows`).

**Bountifulness is discharged**, through the grade-one reduction:

1. the two level-one witnesses coincide (`Core3.wit2_wit`, `H₁c_eq`), so the grade-one lower set
   has one full-scope cell and five proper cells;
2. a respecting labelling of it is a proper value `u` and a full-scope value `w` with `u ≤ w`;
3. if `u < γ`, capped agreement forces `u' = u` and the labelling is kept;
4. otherwise `γ ≤ u ≤ w` and `γ ≤ u'`, and the constant labelling `u'` respects: every grade-one
   semantic entry is nonbottom (witness values are codes, the diagonal is the cap code), so the
   constant-nonbottom shifter carries each row to the constant target
   (`family₀_respects_constLabel_one`, `family₀_gradeOne_relabel`).

Hence `family₀_relabel`, `family₀_properToFull`, `family₀_bountiful`, and
`semScheme₀ : SemScheme 3` — coded, complete, consistent, bountiful — with no hypothesis.
Nothing is claimed for a general `Family`.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-- A nonbottom row on cells of grade `≤ 1` transforms to any constant row whose value is
self-visible at one (the constant-nonbottom shifter; the trivial witness if the value is `⊥`). -/
theorem transformsTo_const_of_ne_bot {D : Type*} {grade : D → ℕ} (hK : ∀ d, grade d ≤ 1)
    {p : D → ExtOrd} (hp : ∀ d, p d ≠ ⊥) {w : ExtOrd} (hw : SelfVis 1 w) :
    TransformsTo grade p (fun _ => w) := by
  by_cases hw0 : w = ⊥
  · subst hw0; exact TransformsTo.to_bot _
  have h := (isStepShifter_constNonbot (K := 1) hw0 hw).transformsTo hK p
  have e : (fun d => constNonbot w (p d)) = fun _ => w := by
    funext d; simp [constNonbot, hp d]
  rwa [e] at h

section Concrete

/-- The alphabet bound. -/
abbrev T₀ : ℕ := 8

theorem st₀ : Setting Prop3.gradeP T₀ := Prop3.setting le_rfl

/-! Classical equality on the fragment's cells, local to this module (the families are `Finset`
literals). -/

noncomputable abbrev decEqRow1 : DecidableEq (Row1 Prop3.gradeP T₀) := Classical.decEq _
noncomputable abbrev decEqCore2 : DecidableEq (Core2 (gradeP := Prop3.gradeP) (T := T₀)) :=
  Classical.decEq _
noncomputable abbrev decEqCappedCore3 : DecidableEq (CappedCore3 Prop3.gradeP T₀) :=
  Classical.decEq _
attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-- The proper constant `v₀ = ω + 1`, the level-three cap `γ₀ = ω + 4`, the intermediate cap
`η₁ = ω + 3`. -/
noncomputable def v₀ : ExtOrd := ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ))
noncomputable def γ₀ : ExtOrd := ofOrd (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ))
noncomputable def η₁ : ExtOrd := ofOrd (Ordinal.omega0 * (1 : ℕ) + (3 : ℕ))

theorem v₀_vis : SelfVis 1 v₀ := by
  unfold v₀; rw [selfVis_ofOrd_iff, finitePart_mul_add]
theorem γ₀_vis : SelfVis 3 γ₀ := by
  unfold γ₀; rw [selfVis_ofOrd_iff, finitePart_mul_add]; omega
theorem η₁_vis : SelfVis 3 η₁ := by
  unfold η₁; rw [selfVis_ofOrd_iff, finitePart_mul_add]
theorem v₀_mem : v₀ ∈ codedAlphabet 3 T₀ := mem_codedAlphabet_of (by decide) (by decide)
theorem γ₀_mem : γ₀ ∈ codedAlphabet 3 T₀ := mem_codedAlphabet_of (by decide) (by decide)
theorem η₁_mem : η₁ ∈ codedAlphabet 3 T₀ := mem_codedAlphabet_of (by decide) (by decide)
theorem v₀_le_γ₀ : v₀ ≤ γ₀ := by
  unfold v₀ γ₀; rw [ofOrd_le_ofOrd]
  exact add_le_add_right
    (Nat.cast_le.mpr (by decide : (1 : ℕ) ≤ 4) : ((1 : ℕ) : Ordinal) ≤ (4 : ℕ)) _
theorem η₁_le_γ₀ : η₁ ≤ γ₀ := by
  unfold η₁ γ₀; rw [ofOrd_le_ofOrd]
  exact add_le_add_right
    (Nat.cast_le.mpr (by decide : (3 : ℕ) ≤ 4) : ((3 : ℕ) : Ordinal) ≤ (4 : ℕ)) _
theorem η₁_ne_γ₀ : η₁ ≠ γ₀ := by
  unfold η₁ γ₀
  intro h
  have h' := ofOrd_inj.mp h
  have h'' : ((3 : ℕ) : Ordinal) = (4 : ℕ) := add_left_cancel h'
  exact absurd (Nat.cast_injective h'') (by decide)

/-- **The base core**: `v₀` at the grade-one proper cells, `⊥` at the grade-two cells, cap `γ₀`. -/
noncomputable def t₀ : Core3 (gradeP := Prop3.gradeP) (T := T₀) where
  F c := if c.gradeP ≤ 1 then v₀ else ⊥
  γ := γ₀
  F_mem c _ := by
    split_ifs
    · exact v₀_mem
    · exact bot_mem_codedAlphabet 3 T₀
  F_bot c hc := absurd hc (by have := c.gradeP_le_two; omega)
  γ_mem := γ₀_mem
  γ_vis := γ₀_vis
  F_le c := by
    split_ifs
    · exact v₀_le_γ₀
    · exact bot_le
  F_orderly c _ := by
    split_ifs with h
    · exact v₀_vis.mono h
    · exact selfVis_bot _

theorem t₀_F_const {c c' : Prop3} (hc : c.gradeP ≤ 1) (hc' : c'.gradeP ≤ 1) : t₀.F c = t₀.F c' := by
  change (if c.gradeP ≤ 1 then v₀ else ⊥) = if c'.gradeP ≤ 1 then v₀ else ⊥
  rw [ite_eq_left hc, ite_eq_left hc']
theorem t₀_F_bot {c : Prop3} (hc : c.gradeP = 2) : t₀.F c = ⊥ := by
  change (if c.gradeP ≤ 1 then v₀ else ⊥) = ⊥
  rw [ite_eq_right (by omega)]

/-- The two capped cells over `t₀`: caps `η₁` and `γ₀`. -/
noncomputable def a₁ : CappedCore3 Prop3.gradeP T₀ := ⟨t₀, η₁, η₁_mem, η₁_vis, η₁_le_γ₀⟩
noncomputable def a₂ : CappedCore3 Prop3.gradeP T₀ := ⟨t₀, γ₀, γ₀_mem, γ₀_vis, le_rfl⟩
/-- The owned level-two witness of `t₀`. -/
noncomputable def s₀c : Core2 (gradeP := Prop3.gradeP) (T := T₀) := t₀.wit2 st₀
/-- The owned level-one witnesses of `t₀` and of `s₀c`. -/
noncomputable def H₀c : Row1 Prop3.gradeP T₀ := witness1 st₀.hT t₀.F (t₀.orderly st₀)
noncomputable def H₁c : Row1 Prop3.gradeP T₀ := s₀c.wit st₀

/-- A witness row of a row constant on the cells of grade `≤ l` is constant there. -/
theorem witnessRow_const {P : Type*} {gradeP : P → ℕ}
    {F : P → ExtOrd} {l : ℕ} {S : Finset Ordinal.{0}} {c c' : P} (hF : F c = F c')
    (hc : gradeP c ≤ l) (hc' : gradeP c' ≤ l) :
    witnessRow gradeP F l S c = witnessRow gradeP F l S c' := by
  unfold witnessRow
  rw [ite_eq_left hc, ite_eq_left hc', hF]

theorem s₀c_F_const {c c' : Prop3} (hc : c.gradeP ≤ 1) (hc' : c'.gradeP ≤ 1) :
    s₀c.F c = s₀c.F c' :=
  witnessRow_const (t₀_F_const hc hc') (by omega) (by omega)
theorem s₀c_F_bot {c : Prop3} (hc : c.gradeP = 2) : s₀c.F c = ⊥ :=
  witnessRow_bot Prop3.gradeP (by omega) (t₀_F_bot hc)
theorem H₀c_G_const {c c' : Prop3} (hc : c.gradeP ≤ 1) (hc' : c'.gradeP ≤ 1) :
    H₀c.G c = H₀c.G c' :=
  witnessRow_const (t₀_F_const hc hc') hc hc'
theorem H₁c_G_const {c c' : Prop3} (hc : c.gradeP ≤ 1) (hc' : c'.gradeP ≤ 1) :
    H₁c.G c = H₁c.G c' :=
  witnessRow_const (s₀c_F_const hc hc') hc hc'

/-- **The concrete family**: two capped level-three cells over one base, its level-two witness,
and the two level-one witnesses. -/
noncomputable def family₀ : Family st₀ where
  v := v₀
  v_ne := ofOrd_ne_bot _
  v_vis := v₀_vis
  v_coded := Or.inr ⟨1, 1, by omega, rfl⟩
  S₁ := {H₀c, H₁c}
  S₂ := {s₀c}
  S₃ := {a₁, a₂}
  ne₁ := ⟨H₀c, Finset.mem_insert_self _ _⟩
  ne₂ := ⟨s₀c, Finset.mem_singleton_self _⟩
  ne₃ := ⟨a₁, Finset.mem_insert_self _ _⟩
  const₁ H hH c c' hc hc' := by
    rcases Finset.mem_insert.mp hH with rfl | hH
    · exact H₀c_G_const hc hc'
    · rw [Finset.mem_singleton.mp hH]; exact H₁c_G_const hc hc'
  const₂ s hs c c' hc hc' := by
    rw [Finset.mem_singleton.mp hs]; exact s₀c_F_const hc hc'
  bot₂ s hs c hc := by
    rw [Finset.mem_singleton.mp hs]; exact s₀c_F_bot hc
  const₃ a ha c c' hc hc' := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact t₀_F_const hc hc'
    · rw [Finset.mem_singleton.mp ha]; exact t₀_F_const hc hc'
  bot₃ a ha c hc := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact t₀_F_bot hc
    · rw [Finset.mem_singleton.mp ha]; exact t₀_F_bot hc
  wit₂ s hs := by
    rw [Finset.mem_singleton.mp hs]
    exact Finset.mem_insert_of_mem (Finset.mem_singleton_self _)
  wit₃₁ a ha := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact Finset.mem_insert_self _ _
    · rw [Finset.mem_singleton.mp ha]; exact Finset.mem_insert_self _ _
  wit₃₂ a ha := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact Finset.mem_singleton_self _
    · rw [Finset.mem_singleton.mp ha]; exact Finset.mem_singleton_self _

/-- **The concrete scheme is coded, complete and consistent.** -/
theorem family₀_coded : family₀.rows.IsCoded := family₀.rows_isCoded
theorem family₀_complete : family₀.scheme.IsComplete := family₀.scheme_isComplete
theorem family₀_consistent : family₀.rows.IsConsistent := family₀.rows_isConsistent

/-- **Nontriviality**: the proper part is not mute, and the two level-three cells have distinct
rows (their diagonal values are the two caps). -/
theorem family₀_not_mute : family₀.rowX (.inl .s0) (.inl .s0) ≠ ⊥ := by
  change (if Prop3.s0.gradeP ≤ 1 then v₀ else ⊥) ≠ ⊥
  rw [ite_eq_left (by decide)]
  exact ofOrd_ne_bot _

theorem family₀_distinct_rows :
    family₀.rowX (.inr (.inr (.inr ⟨a₁, Finset.mem_insert_self _ _⟩)))
        (.inr (.inr (.inr ⟨a₁, Finset.mem_insert_self _ _⟩))) ≠
      family₀.rowX (.inr (.inr (.inr ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩)))
        (.inr (.inr (.inr ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩))) := by
  rw [Family.rowX_a_a, Family.rowX_a_a]
  change min (meet₃ st₀ t₀ t₀) (min η₁ η₁) ≠ min (meet₃ st₀ t₀ t₀) (min γ₀ γ₀)
  rw [CappedCore3.meet₃_self', min_self, min_self]
  change min γ₀ η₁ ≠ min γ₀ γ₀
  rw [min_self, min_eq_right η₁_le_γ₀]
  exact η₁_ne_γ₀

/-- **Step 1**: the two level-one witnesses coincide. -/
theorem H₁c_eq : H₁c = H₀c := Core3.wit2_wit st₀ t₀

theorem mem_S₁_eq {H : Row1 Prop3.gradeP T₀} (h : H ∈ family₀.S₁) : H = H₀c := by
  have h' : H ∈ ({H₀c, H₁c} : Finset (Row1 Prop3.gradeP T₀)) := h
  rcases Finset.mem_insert.mp h' with rfl | h''
  · rfl
  · rw [Finset.mem_singleton.mp h'']; exact H₁c_eq

/-- The full-scope grade-one cells of `family₀` are all the same cell. -/
theorem S₁cell_eq (H H' : ↥family₀.S₁) : H = H' :=
  Subtype.ext ((mem_S₁_eq H.2).trans (mem_S₁_eq H'.2).symm)

theorem t₀_F_eq {c : Prop3} (hc : c.gradeP ≤ 1) :
    t₀.F c = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) := by
  change (if c.gradeP ≤ 1 then v₀ else ⊥) = _
  rw [ite_eq_left hc]; rfl

/-- The grade-one witness values are codes, hence nonbottom. -/
theorem H₀c_G_ne_bot {c : Prop3} (hc : c.gradeP ≤ 1) : H₀c.G c ≠ ⊥ := by
  change witnessRow Prop3.gradeP t₀.F 1 _ c ≠ ⊥
  rw [witnessRow_ofOrd Prop3.gradeP hc (t₀_F_eq hc)]
  exact ofOrd_ne_bot _

/-- The diagonal of the witness row is the cap code, nonbottom. -/
theorem H₀c_δ_ne_bot : H₀c.δ ≠ ⊥ := ofOrd_ne_bot _

/-- A cell of graded index `(univ, 1)` is a level-one cell. -/
theorem exists_S₁_of_cellX {w : family₀.X} (h : family₀.cellX w = (Finset.univ, 1)) :
    ∃ H : ↥family₀.S₁, w = .inr (.inl H) := by
  rcases w with c | H | s | a
  · exact absurd (congrArg Prod.fst h) (Prop3.scope_ne_univ c)
  · exact ⟨H, rfl⟩
  · exact absurd (congrArg Prod.snd h) (by decide : (2 : ℕ) ≠ 1)
  · exact absurd (congrArg Prod.snd h) (by decide : (3 : ℕ) ≠ 1)

/-- **Step 4**: the constant labelling respects the semantics on the grade-one lower set. -/
theorem family₀_respects_constLabel_one {u' : ExtOrd} (hu' : SelfVis 1 u') :
    RespectsSemanticsBelow family₀.rows (Finset.univ, 1)
      (family₀.constLabel (Finset.univ, 1) u') := by
  refine ⟨?_, ?_, ?_⟩
  · intro d
    have : SelfVis (family₀.cellX (family₀.e.symm d.1)).2
        (family₀.constLabel (Finset.univ, 1) u' d) := by
      change SelfVis _ (if (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 then u' else ⊥)
      split_ifs with hd
      · exact hu'.mono hd
      · exact selfVis_bot _
    exact this.symm
  · intro Sig
    have hSig1 : (family₀.cellX (family₀.e.symm Sig.1)).2 ≤ 1 := Sig.2.2
    have hgr : ∀ d : family₀.scheme.below (family₀.scheme.cell Sig.1),
        family₀.scheme.grade d.1 ≤ 1 := fun d => (d.2.2 : _ ≤ _).trans hSig1
    have htarget : (fun d : family₀.scheme.below (family₀.scheme.cell Sig.1) =>
        min (family₀.constLabel (Finset.univ, 1) u' (CellScheme.below.incl Sig d))
          (family₀.constLabel (Finset.univ, 1) u' Sig)) = fun _ => u' := by
      funext d
      change min (if (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 then u' else ⊥)
        (if (family₀.cellX (family₀.e.symm Sig.1)).2 ≤ 1 then u' else ⊥) = u'
      have hd1 : (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 := hgr d
      rw [ite_eq_left hd1, ite_eq_left hSig1, min_self]
    refine transformsTo_congr rfl rfl htarget.symm ?_
    rcases hx : family₀.e.symm Sig.1 with c | H | s | a
    · -- a proper cell: the constant source `v`
      have hc1 : c.gradeP ≤ 1 := by rw [hx] at hSig1; exact hSig1
      have hsrc : family₀.rows.E Sig.1 = fun _ => family₀.v := by
        funext d
        change family₀.rowX (family₀.e.symm Sig.1) _ = _
        rw [hx]
        change (if c.gradeP ≤ 1 then family₀.v else ⊥) = _
        rw [ite_eq_left hc1]
      exact transformsTo_congr rfl hsrc.symm rfl (transformsTo_const_const hgr family₀.v_ne hu')
    · -- the level-one cell: every source entry is nonbottom
      apply transformsTo_const_of_ne_bot hgr _ hu'
      intro d
      change family₀.rowX (family₀.e.symm Sig.1) (family₀.e.symm d.1) ≠ ⊥
      rw [hx]
      have hH : H.1 = H₀c := mem_S₁_eq H.2
      rcases hd : family₀.e.symm d.1 with c' | H' | s' | a'
      · have hc' : c'.gradeP ≤ 1 := by have := hgr d; rw [Family.grade_eq, hd] at this; exact this
        rw [Family.rowX_H_inl family₀ H c' hc', hH]
        exact H₀c_G_ne_bot hc'
      · rw [Family.rowX_H_H, hH, mem_S₁_eq H'.2, meet₁_self]
        exact H₀c_δ_ne_bot
      · exfalso
        have := hgr d
        rw [Family.grade_eq, hd] at this
        exact absurd this (by decide : ¬ ((2 : ℕ) ≤ 1))
      · exfalso
        have := hgr d
        rw [Family.grade_eq, hd] at this
        exact absurd this (by decide : ¬ ((3 : ℕ) ≤ 1))
    · exfalso; rw [hx] at hSig1; exact absurd hSig1 (by decide : ¬ ((2 : ℕ) ≤ 1))
    · exfalso; rw [hx] at hSig1; exact absurd hSig1 (by decide : ¬ ((3 : ℕ) ≤ 1))
  · intro Sig Xi₀ _ hg
    refine ⟨Xi₀, rfl, le_of_eq ?_⟩
    change (if (family₀.cellX (family₀.e.symm Sig.1)).2 ≤ 1 then u' else ⊥) =
      if (family₀.cellX (family₀.e.symm Xi₀.1)).2 ≤ 1 then u' else ⊥
    have : (family₀.cellX (family₀.e.symm Sig.1)).2 = (family₀.cellX (family₀.e.symm Xi₀.1)).2 :=
      hg
    rw [this]

/-- **Steps 2–4**: the grade-one relabelling for `family₀`, in the form of the reviewer's
reduction. -/
theorem family₀_gradeOne_relabel :
    ∀ (q : family₀.scheme.below (Finset.univ, 1) → ExtOrd),
      RespectsSemanticsBelow family₀.rows (Finset.univ, 1) q →
      ∀ (γ u' : ExtOrd), SelfVis 1 γ → SelfVis 1 u' →
        min u' γ = min (q (family₀.cellOf (BJ := (Finset.univ, 1)) (.inl .s0)
          ⟨Finset.subset_univ _, le_rfl⟩)) γ →
        ∃ q' : family₀.scheme.below (Finset.univ, 1) → ExtOrd,
          RespectsSemanticsBelow family₀.rows (Finset.univ, 1) q' ∧
          (∀ d, min (q' d) γ = min (q d) γ) ∧
          q' (family₀.cellOf (BJ := (Finset.univ, 1)) (.inl .s0)
            ⟨Finset.subset_univ _, le_rfl⟩) = u' := by
  intro q hq γ u' _ hu' hag
  set s0c := family₀.cellOf (BJ := (Finset.univ, 1)) (.inl .s0) ⟨Finset.subset_univ _, le_rfl⟩
    with hs0c
  by_cases hu : q s0c < γ
  · -- step 3: below the cap, the new value is the old one
    have heq : u' = q s0c := by
      rw [min_eq_left hu.le] at hag
      rcases lt_or_ge u' γ with h | h
      · rwa [min_eq_left h.le] at hag
      · rw [min_eq_right h] at hag
        exact absurd hag (ne_of_gt hu)
    exact ⟨q, hq, fun _ => rfl, heq.symm⟩
  · have hγu : γ ≤ q s0c := not_lt.mp hu
    have hγu' : γ ≤ u' := by
      rw [min_eq_right hγu] at hag
      by_contra h
      rw [min_eq_left (not_le.mp h).le] at hag
      exact (ne_of_lt (not_le.mp h)) hag
    -- step 2: every value of `q` is at least `γ`
    have hq_ge : ∀ d, γ ≤ q d := by
      intro d
      rcases hd : family₀.e.symm d.1 with c | H | s | a
      · have hc : c.gradeP = 1 := by
          have h1 : (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 := d.2.2
          rw [hd] at h1
          have h1' : c.gradeP ≤ 1 := h1
          have := c.gradeP_pos
          omega
        have hd_eq : d = family₀.cellOf (.inl c)
            ⟨Finset.subset_univ _, by change c.gradeP ≤ 1; omega⟩ := by
          apply Subtype.ext
          change d.1 = family₀.e (.inl c)
          rw [← hd, Equiv.apply_symm_apply]
        rw [hd_eq, family₀.respects_full_const hq le_rfl (c' := Prop3.s0) hc rfl]
        exact hγu
      · -- availability lifts `s0` to the (unique) level-one cell
        obtain ⟨Xi, hcell, hle⟩ := hq.availability s0c d
          (by
            change (family₀.cellX (family₀.e.symm (family₀.e (.inl .s0)))).1 ⊆
              (family₀.cellX (family₀.e.symm d.1)).1
            rw [Equiv.symm_apply_apply, hd]
            exact Finset.subset_univ _)
          (by
            change (family₀.cellX (family₀.e.symm (family₀.e (.inl .s0)))).2 =
              (family₀.cellX (family₀.e.symm d.1)).2
            rw [Equiv.symm_apply_apply, hd]
            rfl)
        have hXi : Xi = d := by
          have h1 : family₀.cellX (family₀.e.symm Xi.1) = (Finset.univ, 1) := by
            have := hcell
            rw [Family.cell_eq, Family.cell_eq, hd] at this
            exact this
          obtain ⟨H', hH'⟩ := exists_S₁_of_cellX h1
          apply Subtype.ext
          rw [← Equiv.apply_symm_apply family₀.e Xi.1, ← Equiv.apply_symm_apply family₀.e d.1,
            hH', hd, S₁cell_eq H' H]
        rw [hXi] at hle
        exact hγu.trans hle
      · exfalso
        have h1 : (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 := d.2.2
        rw [hd] at h1
        exact absurd h1 (by decide : ¬ ((2 : ℕ) ≤ 1))
      · exfalso
        have h1 : (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 := d.2.2
        rw [hd] at h1
        exact absurd h1 (by decide : ¬ ((3 : ℕ) ≤ 1))
    -- step 4: the constant labelling `u'`
    refine ⟨family₀.constLabel (Finset.univ, 1) u', family₀_respects_constLabel_one hu', ?_, ?_⟩
    · intro d
      change min (if (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 then u' else ⊥) γ = min (q d) γ
      have hd1 : (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 := d.2.2
      rw [ite_eq_left hd1, min_eq_right hγu', min_eq_right (hq_ge d)]
    · change (if (family₀.cellX (family₀.e.symm (family₀.e (.inl .s0)))).2 ≤ 1 then u' else ⊥) = u'
      rw [Equiv.symm_apply_apply]
      exact ite_eq_left (by decide)

/-- **Step 5**: through the compiled reduction and the scout's own reductions. -/
theorem family₀_relabel : family₀.Relabel :=
  (family₀.relabel_iff_gradeOne).mpr family₀_gradeOne_relabel

theorem family₀_properToFull : family₀.ProperToFull :=
  family₀.properToFull_of_relabel family₀_relabel

theorem family₀_bountiful : family₀.rows.IsBountiful :=
  family₀.isBountiful_of_properToFull family₀_properToFull

/-- **The concrete domain with its associated semantics, unconditionally**: coded, complete,
consistent and bountiful — one non-mute, sharply coded three-level domain. -/
noncomputable def semScheme₀ : SemScheme 3 := family₀.toSemScheme family₀_properToFull

theorem semScheme₀_scheme : semScheme₀.scheme = family₀.scheme := rfl
theorem semScheme₀_rows : semScheme₀.rows = family₀.rows := rfl

end Concrete

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.AssembledReferenceContext
section _Consolidated_002

/-! # The assembled scheme as an old reference context

A nonvacuous reference-data regression (2026-09-05): use the grade-three row of the capped cell
with cap `ω + 4` as a
respecting labelling of the whole scheme, and verify a finite reference context on it — an old
reference at `ω + 1` (the singleton cell), threshold `N = 3`, cutoff `ω`, cap and trigger the
capped cell itself — so that the cutoff readback (`FiniteReferenceData.CutoffBound.readback_top`)
applies to an **actual respecting labelling with the trigger active**, not vacuously.

Verified here:

* `rowA₂_respects`: the row respects the restricted semantics (consistency of the assembly);
* the reference labels: the representative reads `ω + 1`, the cap and trigger read `ω + 4`
  (`rowA₂_s0`, `rowA₂_cap`), the requested cells read `ω + 4`, `ω + 4`, `ω + 3`
  (`rowA₂_H₀`, `rowA₂_s₀`, `rowA₂_a₁`);
* `refData_cutoffBound`: the cutoff lower bound holds at every request (three requests: the
  level-one witness, the level-two witness, the other capped cell; block `ω`, offset `0`);
* `refData_readback`: hence `truncExt ω (f Θ) = ⊤` at every requested cell — exact readback
  below the cutoff `ω`, a lower bound above it;
* `rowA₂_stage_bound`: every label of the row is below the stage `ω·2`, so the row is a
  stage-`ω·2` labelling in the sense of the tower.

The fresh point, the fresh request and the comparison domain are `Knight/FourPointDuplication.lean`.
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

section Reference

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-- The remaining members of the concrete families. -/
theorem mem_S₂_eq {s : Core2 (gradeP := Prop3.gradeP) (T := T₀)} (h : s ∈ family₀.S₂) : s = s₀c :=
  Finset.mem_singleton.mp h

theorem mem_S₃_cases {a : CappedCore3 Prop3.gradeP T₀} (h : a ∈ family₀.S₃) : a = a₁ ∨ a = a₂ := by
  have h' : a ∈ ({a₁, a₂} : Finset (CappedCore3 Prop3.gradeP T₀)) := h
  rcases Finset.mem_insert.mp h' with rfl | h''
  · exact Or.inl rfl
  · exact Or.inr (Finset.mem_singleton.mp h'')

/-- The capped cell with cap `ω + 4`, as a member of the family. -/
noncomputable def a₂c : ↥family₀.S₃ := ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩
noncomputable def a₁c : ↥family₀.S₃ := ⟨a₁, Finset.mem_insert_self _ _⟩
noncomputable def s₀cc : ↥family₀.S₂ := ⟨s₀c, Finset.mem_singleton_self _⟩
noncomputable def H₀cc : ↥family₀.S₁ := ⟨H₀c, Finset.mem_insert_self _ _⟩

/-- The controlling cell of the reference context. -/
noncomputable def top : Cell family₀.scheme := family₀.e (.inr (.inr (.inr a₂c)))

/-- Its lower set: the whole scheme. -/
abbrev Dref : Type := family₀.scheme.below (family₀.scheme.cell top)

theorem cell_top : family₀.scheme.cell top = (Finset.univ, 3) := Family.cell_e _ _

/-- A cell of the lower set from an `X`-cell. -/
noncomputable def cellB (x : family₀.X) (h : GradedLe (family₀.cellX x) (Finset.univ, 3)) : Dref :=
  ⟨family₀.e x, by rw [Family.cell_e, cell_top]; exact h⟩

/-- **The labelling**: the row of the capped cell with cap `ω + 4`. -/
noncomputable def rowA₂ : Dref → ExtOrd := family₀.rows.E top

/-- The row respects the restricted semantics (consistency of the assembly). -/
theorem rowA₂_respects : RespectsSemanticsBelow family₀.rows (family₀.scheme.cell top) rowA₂ :=
  family₀.rows_isConsistent top

theorem rowA₂_cellB (x : family₀.X) (h : GradedLe (family₀.cellX x) (Finset.univ, 3)) :
    rowA₂ (cellB x h) = family₀.rowX (.inr (.inr (.inr a₂c))) x := by
  change family₀.rowX (family₀.e.symm (family₀.e _)) (family₀.e.symm (family₀.e x)) = _
  rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply]

/-! ### The reference labels -/

theorem hs0 : GradedLe (family₀.cellX (.inl .s0)) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, by decide⟩
theorem hH₀ : GradedLe (family₀.cellX (.inr (.inl H₀cc))) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, by decide⟩
theorem hs₀ : GradedLe (family₀.cellX (.inr (.inr (.inl s₀cc)))) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, by decide⟩
theorem ha₁ : GradedLe (family₀.cellX (.inr (.inr (.inr a₁c)))) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, le_rfl⟩
theorem ha₂ : GradedLe (family₀.cellX (.inr (.inr (.inr a₂c)))) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, le_rfl⟩

/-- The representative: the singleton cell reads `ω + 1`. -/
theorem rowA₂_s0 : rowA₂ (cellB (.inl .s0) hs0) = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) := by
  rw [rowA₂_cellB, Family.rowX_a_inl]
  change min (t₀.F .s0) γ₀ = _
  rw [t₀_F_eq (by decide)]
  exact min_eq_left v₀_le_γ₀

/-- The cap and trigger: the capped cell reads its cap `ω + 4`. -/
theorem rowA₂_cap : rowA₂ (cellB (.inr (.inr (.inr a₂c))) ha₂) = γ₀ := by
  rw [rowA₂_cellB, Family.rowX_a_a]
  change min (meet₃ st₀ t₀ t₀) (min γ₀ γ₀) = γ₀
  rw [CappedCore3.meet₃_self']
  change min γ₀ (min γ₀ γ₀) = γ₀
  rw [min_self, min_self]

/-- The level-one witness reads `ω + 4`. -/
theorem rowA₂_H₀ : rowA₂ (cellB (.inr (.inl H₀cc)) hH₀) = γ₀ := by
  rw [rowA₂_cellB, Family.rowX_a_H]
  change min (t₀.rho1 st₀ (witness1 st₀.hT t₀.F (t₀.orderly st₀))) γ₀ = γ₀
  rw [Core3.rho1_wit1]
  change min γ₀ γ₀ = γ₀
  rw [min_self]

/-- The level-two witness reads `ω + 4`. -/
theorem rowA₂_s₀ : rowA₂ (cellB (.inr (.inr (.inl s₀cc))) hs₀) = γ₀ := by
  rw [rowA₂_cellB, Family.rowX_a_s]
  change min (t₀.rho2 st₀ (t₀.wit2 st₀)) γ₀ = γ₀
  rw [Core3.rho2_wit2]
  change min γ₀ γ₀ = γ₀
  rw [min_self]

/-- The other capped cell reads `ω + 3`. -/
theorem rowA₂_a₁ : rowA₂ (cellB (.inr (.inr (.inr a₁c))) ha₁) = η₁ := by
  rw [rowA₂_cellB, Family.rowX_a_a]
  change min (meet₃ st₀ t₀ t₀) (min γ₀ η₁) = η₁
  rw [CappedCore3.meet₃_self']
  change min γ₀ (min γ₀ η₁) = η₁
  rw [min_eq_right η₁_le_γ₀, min_eq_right η₁_le_γ₀]

/-! ### The reference data -/

theorem grade_cellB (x : family₀.X) (h : GradedLe (family₀.cellX x) (Finset.univ, 3)) :
    family₀.scheme.grade (cellB x h).1 = (family₀.cellX x).2 := by
  change (family₀.cellX (family₀.e.symm (family₀.e x))).2 = _
  rw [Equiv.symm_apply_apply]

/-- **The reference context**: threshold `3`, cap and trigger the capped cell, representative the
singleton cell (for every block), three requests at block `ω`, offset `0`. -/
noncomputable def refData : FiniteReferenceData Dref (fun d => family₀.scheme.grade d.1) where
  N := 3
  cap := cellB (.inr (.inr (.inr a₂c))) ha₂
  cap_grade := grade_cellB _ _
  trigger := cellB (.inr (.inr (.inr a₂c))) ha₂
  rep _ := cellB (.inl .s0) hs0
  requests := [⟨cellB (.inr (.inl H₀cc)) hH₀, Ordinal.omega0 * (1 : ℕ), 0⟩,
    ⟨cellB (.inr (.inr (.inl s₀cc))) hs₀, Ordinal.omega0 * (1 : ℕ), 0⟩,
    ⟨cellB (.inr (.inr (.inr a₁c))) ha₁, Ordinal.omega0 * (1 : ℕ), 0⟩]
  req_grade_le r hr := by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl <;> rw [grade_cellB] <;> decide
  rep_grade_le r _ := by rw [grade_cellB]; decide
  offset_lt r hr := by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl <;> decide

/-- The trigger is active. -/
theorem refData_trigger : rowA₂ refData.trigger ≠ ⊥ := by
  change rowA₂ (cellB (.inr (.inr (.inr a₂c))) ha₂) ≠ ⊥
  rw [rowA₂_cap]; exact ofOrd_ne_bot _

theorem limitPart_omega_add_one :
    limitPart (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) = Ordinal.omega0 * (1 : ℕ) := by
  conv_lhs => rw [← limitPart_mul_nat 1]
  rw [limitPart_limitPart_add_nat, limitPart_mul_nat]

/-- **The cutoff lower bound** at every request: the normalized reference `ω` is at most every
requested label (`ω + 4`, `ω + 4`, `ω + 3`) under the cap `ω + 4`. -/
theorem refData_cutoffBound : refData.CutoffBound rowA₂ := by
  intro _ r hr
  have hrep : rowA₂ (refData.rep r.block) = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) := rowA₂_s0
  have hcap : rowA₂ refData.cap = γ₀ := rowA₂_cap
  have hω : ofOrd (Ordinal.omega0 * (1 : ℕ)) ≤ γ₀ := by
    unfold γ₀; rw [ofOrd_le_ofOrd]; exact le_self_add
  simp only [refData, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl <;>
  · rw [hrep, hcap]
    change min (extVisibilityReplace (ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ))) 3 0) γ₀ ≤
      min (rowA₂ _) γ₀
    rw [extVisibilityReplace_ofOrd, visibilityReplace,
      ite_eq_left (by rw [finitePart_mul_add]; decide),
      ordinalReplace, limitPart_omega_add_one, Nat.cast_zero, add_zero, min_eq_left hω]
    first
      | rw [rowA₂_H₀, min_self]; exact hω
      | rw [rowA₂_s₀, min_self]; exact hω
      | rw [rowA₂_a₁, min_eq_left η₁_le_γ₀]
        unfold η₁; rw [ofOrd_le_ofOrd]; exact le_self_add

/-- **The readback** at every request: the requested label truncated at the cutoff `ω` is `⊤`. -/
theorem refData_readback (r : FiniteRequest Dref) (hr : r ∈ refData.requests) :
    truncExt (Ordinal.omega0 * (1 : ℕ)) (rowA₂ r.cell) = ⊤ := by
  refine refData_cutoffBound.readback_top refData_trigger hr ?_ (limitPart_mul_nat _) (j := 1)
    (by decide) rowA₂_s0 ?_
  · simp only [refData, List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl <;> rfl
  · change ofOrd (Ordinal.omega0 * (1 : ℕ)) ≤ rowA₂ (cellB (.inr (.inr (.inr a₂c))) ha₂)
    rw [rowA₂_cap]
    unfold γ₀; rw [ofOrd_le_ofOrd]; exact le_self_add

/-! ### The stage bound -/

/-- The stage `ω + ω = ω·2`. -/
noncomputable abbrev stage : Ordinal.{0} := Ordinal.omega0 * (1 : ℕ) + Ordinal.omega0

/-- Every label of the row is below the stage `ω·2`. -/
theorem rowA₂_stage_bound (d : Dref) : rowA₂ d < ofOrd stage := by
  have hv : v₀ < ofOrd stage := by
    unfold v₀; rw [ofOrd_lt_ofOrd]
    exact add_lt_add_right (Ordinal.natCast_lt_omega0 1) _
  have hγ : γ₀ < ofOrd stage := by
    unfold γ₀; rw [ofOrd_lt_ofOrd]
    exact add_lt_add_right (Ordinal.natCast_lt_omega0 4) _
  have hη : η₁ < ofOrd stage := lt_of_le_of_lt η₁_le_γ₀ hγ
  have hbot : (⊥ : ExtOrd) < ofOrd stage := bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
  obtain ⟨i, hi⟩ := d
  have hd : GradedLe (family₀.cellX (family₀.e.symm i)) (Finset.univ, 3) := by
    rw [cell_top] at hi; exact hi
  have hd_eq : (⟨i, hi⟩ : Dref) = cellB (family₀.e.symm i) hd := by
    apply Subtype.ext
    change i = family₀.e (family₀.e.symm i)
    rw [Equiv.apply_symm_apply]
  rw [hd_eq, rowA₂_cellB]
  rcases family₀.e.symm i with c | H | s | b
  · rw [Family.rowX_a_inl]
    change min (t₀.F c) γ₀ < _
    by_cases hc : c.gradeP ≤ 1
    · rw [t₀_F_eq hc]
      change min v₀ γ₀ < _
      rw [min_eq_left v₀_le_γ₀]; exact hv
    · rw [t₀_F_bot (by have := c.gradeP_le_two; omega), min_eq_left bot_le]; exact hbot
  · rw [Family.rowX_a_H, mem_S₁_eq H.2]
    change min (t₀.rho1 st₀ (witness1 st₀.hT t₀.F (t₀.orderly st₀))) γ₀ < _
    rw [Core3.rho1_wit1]
    change min γ₀ γ₀ < _
    rw [min_self]; exact hγ
  · rw [Family.rowX_a_s, mem_S₂_eq s.2]
    change min (t₀.rho2 st₀ (t₀.wit2 st₀)) γ₀ < _
    rw [Core3.rho2_wit2]
    change min γ₀ γ₀ < _
    rw [min_self]; exact hγ
  · rw [Family.rowX_a_a]
    rcases mem_S₃_cases b.2 with hb | hb
    · rw [hb]
      change min (meet₃ st₀ t₀ t₀) (min γ₀ η₁) < _
      rw [CappedCore3.meet₃_self']
      change min γ₀ (min γ₀ η₁) < _
      rw [min_eq_right η₁_le_γ₀, min_eq_right η₁_le_γ₀]; exact hη
    · rw [hb]
      change min (meet₃ st₀ t₀ t₀) (min γ₀ γ₀) < _
      rw [CappedCore3.meet₃_self']
      change min γ₀ (min γ₀ γ₀) < _
      rw [min_self, min_self]; exact hγ

end Reference

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.TwoContextInputs
section _Consolidated_003

/-! # The two inputs of the two-context experiment, and the three-cell family

* **Input A** is `semScheme₀` (`family₀`: level-three cells `a₁ = (t₀, ω+3)`, `a₂ = (t₀, ω+4)`).
* **Input B** is `semScheme₁` (`family₁`: one level-three cell `b₁ = (t₁, ω·2+3)`, the same proper
  row `v₀ = ω+1` and the same lower levels `H₀c`, `s₀c`), unconditional by the general grade-one
  reduction `Family.properToFull_of_S₁`: every family whose level-one cells are all the shared
  witness `H₀c` is bountiful, by `family₀`'s argument.
* **The three-cell family** `family₂` (`S₃ = {a₁, a₂, b₁}`) holds both inputs' level-three cells
  over the shared lower levels; it is legal and bountiful (`semScheme₂`) and hosts the mixed
  controllers of the glued domain (`Knight/TwoContextGlue.lean`).

The two inputs differ above the shared lower levels (`family₁_distinct_from_family₀`).
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

section General
variable {F : Family st₀}

/-- A cell of graded index `(univ, 1)` is a level-one cell. -/
theorem Family.exists_S₁_of_cellX {w : F.X} (h : F.cellX w = (Finset.univ, 1)) :
    ∃ H : ↥F.S₁, w = .inr (.inl H) := by
  rcases w with c | H | s | a
  · exact absurd (congrArg Prod.fst h) (Prop3.scope_ne_univ c)
  · exact ⟨H, rfl⟩
  · exact absurd (congrArg Prod.snd h) (by decide : (2 : ℕ) ≠ 1)
  · exact absurd (congrArg Prod.snd h) (by decide : (3 : ℕ) ≠ 1)

/-- **Step 4**: the constant labelling respects the semantics on the grade-one lower set. -/
theorem Family.respects_constLabel_one_of_S₁ (hS₁ : ∀ H ∈ F.S₁, H = H₀c) {u' : ExtOrd}
    (hu' : SelfVis 1 u') :
    RespectsSemanticsBelow F.rows (Finset.univ, 1)
      (F.constLabel (Finset.univ, 1) u') := by
  refine ⟨?_, ?_, ?_⟩
  · intro d
    have : SelfVis (F.cellX (F.e.symm d.1)).2
        (F.constLabel (Finset.univ, 1) u' d) := by
      change SelfVis _ (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u' else ⊥)
      split_ifs with hd
      · exact hu'.mono hd
      · exact selfVis_bot _
    exact this.symm
  · intro Sig
    have hSig1 : (F.cellX (F.e.symm Sig.1)).2 ≤ 1 := Sig.2.2
    have hgr : ∀ d : F.scheme.below (F.scheme.cell Sig.1),
        F.scheme.grade d.1 ≤ 1 := fun d => (d.2.2 : _ ≤ _).trans hSig1
    have htarget : (fun d : F.scheme.below (F.scheme.cell Sig.1) =>
        min (F.constLabel (Finset.univ, 1) u' (CellScheme.below.incl Sig d))
          (F.constLabel (Finset.univ, 1) u' Sig)) = fun _ => u' := by
      funext d
      change min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u' else ⊥)
        (if (F.cellX (F.e.symm Sig.1)).2 ≤ 1 then u' else ⊥) = u'
      have hd1 : (F.cellX (F.e.symm d.1)).2 ≤ 1 := hgr d
      rw [ite_eq_left hd1, ite_eq_left hSig1, min_self]
    refine transformsTo_congr rfl rfl htarget.symm ?_
    rcases hx : F.e.symm Sig.1 with c | H | s | a
    · -- a proper cell: the constant source `v`
      have hc1 : c.gradeP ≤ 1 := by rw [hx] at hSig1; exact hSig1
      have hsrc : F.rows.E Sig.1 = fun _ => F.v := by
        funext d
        change F.rowX (F.e.symm Sig.1) _ = _
        rw [hx]
        change (if c.gradeP ≤ 1 then F.v else ⊥) = _
        rw [ite_eq_left hc1]
      exact transformsTo_congr rfl hsrc.symm rfl (transformsTo_const_const hgr F.v_ne hu')
    · -- the level-one cell: every source entry is nonbottom
      apply transformsTo_const_of_ne_bot hgr _ hu'
      intro d
      change F.rowX (F.e.symm Sig.1) (F.e.symm d.1) ≠ ⊥
      rw [hx]
      have hH : H.1 = H₀c := hS₁ _ H.2
      rcases hd : F.e.symm d.1 with c' | H' | s' | a'
      · have hc' : c'.gradeP ≤ 1 := by have := hgr d; rw [Family.grade_eq, hd] at this; exact this
        rw [Family.rowX_H_inl F H c' hc', hH]
        exact H₀c_G_ne_bot hc'
      · rw [Family.rowX_H_H, hH, hS₁ _ H'.2, meet₁_self]
        exact H₀c_δ_ne_bot
      · exfalso
        have := hgr d
        rw [Family.grade_eq, hd] at this
        exact absurd this (by decide : ¬ ((2 : ℕ) ≤ 1))
      · exfalso
        have := hgr d
        rw [Family.grade_eq, hd] at this
        exact absurd this (by decide : ¬ ((3 : ℕ) ≤ 1))
    · exfalso; rw [hx] at hSig1; exact absurd hSig1 (by decide : ¬ ((2 : ℕ) ≤ 1))
    · exfalso; rw [hx] at hSig1; exact absurd hSig1 (by decide : ¬ ((3 : ℕ) ≤ 1))
  · intro Sig Xi₀ _ hg
    refine ⟨Xi₀, rfl, le_of_eq ?_⟩
    change (if (F.cellX (F.e.symm Sig.1)).2 ≤ 1 then u' else ⊥) =
      if (F.cellX (F.e.symm Xi₀.1)).2 ≤ 1 then u' else ⊥
    have : (F.cellX (F.e.symm Sig.1)).2 = (F.cellX (F.e.symm Xi₀.1)).2 :=
      hg
    rw [this]

/-- **Steps 2–4**: the grade-one relabelling for `F`, in the form of the reviewer's
reduction. -/
theorem Family.gradeOne_relabel_of_S₁ (hS₁ : ∀ H ∈ F.S₁, H = H₀c) :
    ∀ (q : F.scheme.below (Finset.univ, 1) → ExtOrd),
      RespectsSemanticsBelow F.rows (Finset.univ, 1) q →
      ∀ (γ u' : ExtOrd), SelfVis 1 γ → SelfVis 1 u' →
        min u' γ = min (q (F.cellOf (BJ := (Finset.univ, 1)) (.inl .s0)
          ⟨Finset.subset_univ _, le_rfl⟩)) γ →
        ∃ q' : F.scheme.below (Finset.univ, 1) → ExtOrd,
          RespectsSemanticsBelow F.rows (Finset.univ, 1) q' ∧
          (∀ d, min (q' d) γ = min (q d) γ) ∧
          q' (F.cellOf (BJ := (Finset.univ, 1)) (.inl .s0)
            ⟨Finset.subset_univ _, le_rfl⟩) = u' := by
  intro q hq γ u' _ hu' hag
  set s0c := F.cellOf (BJ := (Finset.univ, 1)) (.inl .s0) ⟨Finset.subset_univ _, le_rfl⟩
    with hs0c
  by_cases hu : q s0c < γ
  · -- step 3: below the cap, the new value is the old one
    have heq : u' = q s0c := by
      rw [min_eq_left hu.le] at hag
      rcases lt_or_ge u' γ with h | h
      · rwa [min_eq_left h.le] at hag
      · rw [min_eq_right h] at hag
        exact absurd hag (ne_of_gt hu)
    exact ⟨q, hq, fun _ => rfl, heq.symm⟩
  · have hγu : γ ≤ q s0c := not_lt.mp hu
    have hγu' : γ ≤ u' := by
      rw [min_eq_right hγu] at hag
      by_contra h
      rw [min_eq_left (not_le.mp h).le] at hag
      exact (ne_of_lt (not_le.mp h)) hag
    -- step 2: every value of `q` is at least `γ`
    have hq_ge : ∀ d, γ ≤ q d := by
      intro d
      rcases hd : F.e.symm d.1 with c | H | s | a
      · have hc : c.gradeP = 1 := by
          have h1 : (F.cellX (F.e.symm d.1)).2 ≤ 1 := d.2.2
          rw [hd] at h1
          have h1' : c.gradeP ≤ 1 := h1
          have := c.gradeP_pos
          omega
        have hd_eq : d = F.cellOf (.inl c)
            ⟨Finset.subset_univ _, by change c.gradeP ≤ 1; omega⟩ := by
          apply Subtype.ext
          change d.1 = F.e (.inl c)
          rw [← hd, Equiv.apply_symm_apply]
        rw [hd_eq, F.respects_full_const hq le_rfl (c' := Prop3.s0) hc rfl]
        exact hγu
      · -- availability lifts `s0` to the (unique) level-one cell
        obtain ⟨Xi, hcell, hle⟩ := hq.availability s0c d
          (by
            change (F.cellX (F.e.symm (F.e (.inl .s0)))).1 ⊆
              (F.cellX (F.e.symm d.1)).1
            rw [Equiv.symm_apply_apply, hd]
            exact Finset.subset_univ _)
          (by
            change (F.cellX (F.e.symm (F.e (.inl .s0)))).2 =
              (F.cellX (F.e.symm d.1)).2
            rw [Equiv.symm_apply_apply, hd]
            rfl)
        have hXi : Xi = d := by
          have h1 : F.cellX (F.e.symm Xi.1) = (Finset.univ, 1) := by
            have := hcell
            rw [Family.cell_eq, Family.cell_eq, hd] at this
            exact this
          obtain ⟨H', hH'⟩ := F.exists_S₁_of_cellX h1
          apply Subtype.ext
          rw [← Equiv.apply_symm_apply F.e Xi.1, ← Equiv.apply_symm_apply F.e d.1,
            hH', hd, Subtype.ext ((hS₁ _ H'.2).trans (hS₁ _ H.2).symm)]
        rw [hXi] at hle
        exact hγu.trans hle
      · exfalso
        have h1 : (F.cellX (F.e.symm d.1)).2 ≤ 1 := d.2.2
        rw [hd] at h1
        exact absurd h1 (by decide : ¬ ((2 : ℕ) ≤ 1))
      · exfalso
        have h1 : (F.cellX (F.e.symm d.1)).2 ≤ 1 := d.2.2
        rw [hd] at h1
        exact absurd h1 (by decide : ¬ ((3 : ℕ) ≤ 1))
    -- step 4: the constant labelling `u'`
    refine ⟨F.constLabel (Finset.univ, 1) u', F.respects_constLabel_one_of_S₁ hS₁ hu', ?_, ?_⟩
    · intro d
      change min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u' else ⊥) γ = min (q d) γ
      have hd1 : (F.cellX (F.e.symm d.1)).2 ≤ 1 := d.2.2
      rw [ite_eq_left hd1, min_eq_right hγu', min_eq_right (hq_ge d)]
    · change (if (F.cellX (F.e.symm (F.e (.inl .s0)))).2 ≤ 1 then u' else ⊥) = u'
      rw [Equiv.symm_apply_apply]
      exact ite_eq_left (by change Prop3.s0.gradeP ≤ 1; decide)

/-- **The grade-one reduction for any family whose level-one cells are the shared witness.** -/
theorem Family.properToFull_of_S₁ (hS₁ : ∀ H ∈ F.S₁, H = H₀c) : F.ProperToFull :=
  F.properToFull_of_relabel ((F.relabel_iff_gradeOne).mpr (F.gradeOne_relabel_of_S₁ hS₁))

end General

/-! ## The second input: cap `γ₁ = ω·2 + 3` -/

noncomputable def γ₁ : ExtOrd := ofOrd (Ordinal.omega0 * (2 : ℕ) + (3 : ℕ))

theorem γ₁_vis : SelfVis 3 γ₁ := by
  unfold γ₁; rw [selfVis_ofOrd_iff, finitePart_mul_add]
theorem γ₁_mem : γ₁ ∈ codedAlphabet 3 T₀ := mem_codedAlphabet_of (by decide) (by decide)
theorem v₀_le_γ₁ : v₀ ≤ γ₁ := by
  unfold v₀ γ₁; rw [ofOrd_le_ofOrd]
  exact add_le_add (mul_le_mul_right (Nat.cast_le.mpr (by decide : (1 : ℕ) ≤ 2)) _)
    (Nat.cast_le.mpr (by decide : (1 : ℕ) ≤ 3))
theorem γ₁_ne_γ₀ : γ₁ ≠ γ₀ := by
  unfold γ₁ γ₀
  intro h
  have h' := congrArg finitePart (ofOrd_inj.mp h)
  rw [finitePart_mul_add, finitePart_mul_add] at h'
  exact absurd h' (by decide)

/-- **The second base core**: the same proper row, cap `γ₁`. -/
noncomputable def t₁ : Core3 (gradeP := Prop3.gradeP) (T := T₀) where
  F c := if c.gradeP ≤ 1 then v₀ else ⊥
  γ := γ₁
  F_mem c _ := by
    split_ifs
    · exact v₀_mem
    · exact bot_mem_codedAlphabet 3 T₀
  F_bot c hc := absurd hc (by have := c.gradeP_le_two; omega)
  γ_mem := γ₁_mem
  γ_vis := γ₁_vis
  F_le c := by
    split_ifs
    · exact v₀_le_γ₁
    · exact bot_le
  F_orderly c _ := by
    split_ifs with h
    · exact v₀_vis.mono h
    · exact selfVis_bot _

theorem t₁_F : t₁.F = t₀.F := rfl

/-- The witnesses of `t₁` are those of `t₀`: they depend on the proper row only. -/
theorem t₁_wit1 : witness1 st₀.hT t₁.F (t₁.orderly st₀) = H₀c := rfl
theorem t₁_wit2 : t₁.wit2 st₀ = s₀c := rfl

noncomputable def b₁ : CappedCore3 Prop3.gradeP T₀ := ⟨t₁, γ₁, γ₁_mem, γ₁_vis, le_rfl⟩

/-- **The second family**: the lower levels of `family₀`, one level-three cell `b₁`. -/
noncomputable def family₁ : Family st₀ where
  v := v₀
  v_ne := ofOrd_ne_bot _
  v_vis := v₀_vis
  v_coded := Or.inr ⟨1, 1, by omega, rfl⟩
  S₁ := {H₀c, H₁c}
  S₂ := {s₀c}
  S₃ := {b₁}
  ne₁ := ⟨H₀c, Finset.mem_insert_self _ _⟩
  ne₂ := ⟨s₀c, Finset.mem_singleton_self _⟩
  ne₃ := ⟨b₁, Finset.mem_singleton_self _⟩
  const₁ := family₀.const₁
  const₂ := family₀.const₂
  bot₂ := family₀.bot₂
  const₃ a ha c c' hc hc' := by
    rw [Finset.mem_singleton.mp ha]; exact t₀_F_const hc hc'
  bot₃ a ha c hc := by
    rw [Finset.mem_singleton.mp ha]; exact t₀_F_bot hc
  wit₂ := family₀.wit₂
  wit₃₁ a ha := by
    rw [Finset.mem_singleton.mp ha]; exact Finset.mem_insert_self _ _
  wit₃₂ a ha := by
    rw [Finset.mem_singleton.mp ha]; exact Finset.mem_singleton_self _

theorem family₁_S₁ : ∀ H ∈ family₁.S₁, H = H₀c := fun _ h => mem_S₁_eq h

theorem family₁_properToFull : family₁.ProperToFull := family₁.properToFull_of_S₁ family₁_S₁

/-- **The second unconditional three-point input.** -/
noncomputable def semScheme₁ : SemScheme 3 := family₁.toSemScheme family₁_properToFull

theorem family₁_not_mute : family₁.rowX (.inl .s0) (.inl .s0) ≠ ⊥ := by
  change (if Prop3.s0.gradeP ≤ 1 then v₀ else ⊥) ≠ ⊥
  rw [ite_eq_left (by decide)]
  exact ofOrd_ne_bot _

/-- The two inputs differ above the shared lower levels: the level-three diagonals are the two
caps `γ₁ ≠ γ₀`. -/
theorem family₁_distinct_from_family₀ :
    family₁.rowX (.inr (.inr (.inr ⟨b₁, Finset.mem_singleton_self _⟩)))
        (.inr (.inr (.inr ⟨b₁, Finset.mem_singleton_self _⟩))) ≠
      family₀.rowX (.inr (.inr (.inr ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩)))
        (.inr (.inr (.inr ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩))) := by
  rw [Family.rowX_a_a, Family.rowX_a_a]
  change min (meet₃ st₀ t₁ t₁) (min γ₁ γ₁) ≠ min (meet₃ st₀ t₀ t₀) (min γ₀ γ₀)
  rw [CappedCore3.meet₃_self', CappedCore3.meet₃_self', min_self, min_self]
  change min γ₁ γ₁ ≠ min γ₀ γ₀
  rw [min_self, min_self]
  exact γ₁_ne_γ₀

/-- **The three-cell family**: both inputs' level-three cells over the shared lower levels. -/
noncomputable def family₂ : Family st₀ where
  v := v₀
  v_ne := ofOrd_ne_bot _
  v_vis := v₀_vis
  v_coded := Or.inr ⟨1, 1, by omega, rfl⟩
  S₁ := {H₀c, H₁c}
  S₂ := {s₀c}
  S₃ := {a₁, a₂, b₁}
  ne₁ := ⟨H₀c, Finset.mem_insert_self _ _⟩
  ne₂ := ⟨s₀c, Finset.mem_singleton_self _⟩
  ne₃ := ⟨a₁, Finset.mem_insert_self _ _⟩
  const₁ := family₀.const₁
  const₂ := family₀.const₂
  bot₂ := family₀.bot₂
  const₃ a ha c c' hc hc' := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact t₀_F_const hc hc'
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact t₀_F_const hc hc'
    · rw [Finset.mem_singleton.mp ha]; exact t₀_F_const hc hc'
  bot₃ a ha c hc := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact t₀_F_bot hc
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact t₀_F_bot hc
    · rw [Finset.mem_singleton.mp ha]; exact t₀_F_bot hc
  wit₂ := family₀.wit₂
  wit₃₁ a ha := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact Finset.mem_insert_self _ _
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact Finset.mem_insert_self _ _
    · rw [Finset.mem_singleton.mp ha]; exact Finset.mem_insert_self _ _
  wit₃₂ a ha := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact Finset.mem_singleton_self _
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact Finset.mem_singleton_self _
    · rw [Finset.mem_singleton.mp ha]; exact Finset.mem_singleton_self _

theorem family₂_S₁ : ∀ H ∈ family₂.S₁, H = H₀c := fun _ h => mem_S₁_eq h
theorem family₂_properToFull : family₂.ProperToFull := family₂.properToFull_of_S₁ family₂_S₁

/-- **The three-cell domain**, unconditional: the mixed controllers' rows live here. -/
noncomputable def semScheme₂ : SemScheme 3 := family₂.toSemScheme family₂_properToFull

end VaughtConjecture.Knight

end

end _Consolidated_003
