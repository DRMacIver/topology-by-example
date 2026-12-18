/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer008
public import VaughtConjecture.Layer078

/-!
# `VaughtConjecture.Layer080`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.FreeDiagonal
section _Consolidated_001

/-! # A free diagonal beyond a finite source inventory

Normalize an actual maximal-grade controller locality to its capped shifter, then take
its maximum with a bottom-to-high step at a fresh limit block. This retains all old
capped targets literally and assigns any larger self-visible value to the new diagonal.
The old cap may be bottom; the new value may be top. Clause 5 holds at every threshold.

The new source is chosen from the finite coded source inventory before the labelling,
locality witness, or desired high value. This is a row extension only: it establishes
neither joint consistency with other controller rows nor availability or bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

namespace FreeDiagonal

/-- Normalized witnesses are closed under pointwise minimum as well as maximum.
The normalization is essential to this proof: below `K` both guards are automatic;
above `K` a bottom output of either factor propagates through replacement. -/
theorem min_witness {σ τ : ExtOrd → ExtOrd} {K : ℕ}
    (hσ : Witness (gTop K) σ) (hτ : Witness (gTop K) τ) :
    Witness (gTop K) (fun x => min (σ x) (τ x)) where
  anti := hσ.anti
  vis := hσ.vis
  bot := by rw [hσ.bot, hτ.bot, min_self]
  mono := fun _ _ h => min_le_min (hσ.mono h) (hτ.mono h)
  clause5 := by
    intro x k hact i hi
    by_cases hk : k ≤ K
    · have hm : Monotone (fun a => extVisibilityReplace a k i) := fun _ _ h => evr_mono h hi
      rw [hσ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
        hτ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi, hm.map_min]
    · rw [gTop_of_gt (not_le.mp hk)] at hact
      have hzero := le_bot_iff.mp hact
      rw [hzero, extVisibilityReplace_bot]
      rcases le_total (σ x) (τ x) with h | h
      · have hσb : σ x = ⊥ := by rwa [min_eq_left h] at hzero
        rw [hσ.clause5 x k (by rw [hσb]; exact bot_le) i hi, hσb,
          extVisibilityReplace_bot, min_bot_left]
      · have hτb : τ x = ⊥ := by rwa [min_eq_right h] at hzero
        rw [hτ.clause5 x k (by rw [hτb]; exact bot_le) i hi, hτb,
          extVisibilityReplace_bot, min_bot_right]

/-- A small proof-producing grammar for witness synthesis. There is deliberately no
composition constructor: composition of faithful transformations is not assumed. -/
inductive Circuit (ι : Type*) where
  | atom : ι → Circuit ι
  | meet : Circuit ι → Circuit ι → Circuit ι
  | join : Circuit ι → Circuit ι → Circuit ι

/-- Interpret a circuit as a pointwise minimum/maximum formula in the chosen shifters. -/
noncomputable def Circuit.eval {ι : Type*} (f : ι → ExtOrd → ExtOrd) :
    Circuit ι → ExtOrd → ExtOrd
  | .atom i => f i
  | .meet a b => fun x => min (a.eval f x) (b.eval f x)
  | .join a b => fun x => max (a.eval f x) (b.eval f x)

/-- Every circuit of normalized faithful atoms is faithful, at every threshold.
An external search need only supply the expression; the atoms and this theorem are
checked in Lean. Row readback and joint controller obligations remain separate. -/
theorem Circuit.witness {ι : Type*} {K : ℕ} {f : ι → ExtOrd → ExtOrd}
    (hf : ∀ i, Witness (gTop K) (f i)) (e : Circuit ι) :
    Witness (gTop K) (e.eval f) := by
  induction e with
  | atom i => exact hf i
  | meet _ _ ha hb => exact min_witness ha hb
  | join _ _ ha hb => exact ha.max hb

/-- With the normalized suppressor, clipping the shifter at a visible value preserves
the full witness. This is not an assertion about arbitrary suppressors. -/
theorem clip_witness {τ : ExtOrd → ExtOrd} {K : ℕ} {C : ExtOrd}
    (hτ : Witness (gTop K) τ) (hC : SelfVis K C) :
    Witness (gTop K) (fun x => min (τ x) C) where
  anti := hτ.anti
  vis := hτ.vis
  bot := by rw [hτ.bot, min_bot_left]
  mono := fun _ _ h => min_le_min (hτ.mono h) le_rfl
  clause5 := by
    intro x k hact i hi
    by_cases hk : k ≤ K
    · have hm : Monotone (fun a => extVisibilityReplace a k i) := fun _ _ h => evr_mono h hi
      rw [hτ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
        hm.map_min, evr_eq_self_of_selfVis (hC.mono hk)]
    · rw [gTop_of_gt (not_le.mp hk)] at hact
      by_cases hCb : C = ⊥
      · simp only [hCb, min_bot_right, extVisibilityReplace_bot]
      · have hxb : τ x = ⊥ := by
          rcases le_total (τ x) C with h | h
          · rwa [min_eq_left h, le_bot_iff] at hact
          · exact False.elim (hCb (le_bot_iff.mp (by rwa [min_eq_right h] at hact)))
        rw [hτ.clause5 x k (by rw [hxb]; exact bot_le) i hi, hxb,
          extVisibilityReplace_bot, min_bot_left, extVisibilityReplace_bot]

/-- Add a high tail at a limit block, without changing the old bottom fibre below it. -/
noncomputable def shifter (τ : ExtOrd → ExtOrd) (n : ℕ) (U : ExtOrd) : ExtOrd → ExtOrd :=
  fun x => max (τ x) (stepShifter n ⊥ U x)

/-- No nonbottom hypothesis is needed: the added step can start a new nonbottom block. -/
theorem witness {τ : ExtOrd → ExtOrd} {K n : ℕ} {U : ExtOrd}
    (hτ : Witness (gTop K) τ) (hU : SelfVis K U) :
    Witness (gTop K) (shifter τ n U) :=
  hτ.max (Witness.stepLimit K n bot_le (by exact extVisibilityReplace_bot K K) hU)

theorem shifter_below {τ : ExtOrd → ExtOrd} {n : ℕ} {U x : ExtOrd}
    (hx : x < ofOrd (Ordinal.omega0 * (n : Ordinal))) : shifter τ n U x = τ x := by
  by_cases hb : x = ⊥
  · simp only [hb, shifter, stepShifter_bot, max_bot_right]
  · rw [shifter, stepShifter_of_lt hb hx, max_bot_right]

theorem shifter_above {τ : ExtOrd → ExtOrd} {n : ℕ} {U x : ExtOrd}
    (hx : ofOrd (Ordinal.omega0 * (n : Ordinal)) ≤ x) (hbound : τ x ≤ U) :
    shifter τ n U x = U := by
  rw [shifter, stepShifter_of_ge hx, max_eq_right hbound]

/-- A source at the controller grade, in a block beyond the old inventory. -/
def source (K n : ℕ) : ExtOrd := ofOrd (Ordinal.omega0 * (n : Ordinal) + K)

theorem source_coded (K n : ℕ) : IsCodedLabel K (source K n) :=
  Or.inr ⟨n, K, by omega, rfl⟩

theorem source_visible (K n : ℕ) : SelfVis K (source K n) := by
  rw [source, selfVis_ofOrd_iff, finitePart_mul_add]

theorem limit_le_source (K n : ℕ) :
    ofOrd (Ordinal.omega0 * (n : Ordinal)) ≤ source K n :=
  ofOrd_le_ofOrd.mpr le_self_add

/-- Every finite coded inventory lies below a limit block chosen without target data. -/
theorem exists_limit_above {D : Type*} [Finite D] {K : ℕ} (E : D → ExtOrd)
    (hE : ∀ d, IsCodedLabel K (E d)) :
    ∃ n : ℕ, 0 < n ∧ ∀ d, E d < ofOrd (Ordinal.omega0 * (n : Ordinal)) := by
  classical
  let _ := Fintype.ofFinite D
  have hlocal : ∀ d, ∃ n : ℕ, E d < ofOrd (Ordinal.omega0 * (n : Ordinal)) := by
    intro d
    rcases hE d with hb | ⟨i, j, _, he⟩
    · exact ⟨1, hb ▸ bot_lt_ofOrd _⟩
    · refine ⟨i + 1, ?_⟩
      rw [he, ofOrd_lt_ofOrd]
      exact code_add_lt_mul (Nat.cast_lt.mpr (Nat.lt_succ_self i)) j
  choose n hn using hlocal
  refine ⟨Finset.univ.sup n + 1, Nat.zero_lt_succ _, ?_⟩
  intro d
  apply (hn d).trans_le
  apply ofOrd_le_ofOrd.mpr
  exact mul_le_mul_right (Nat.cast_le.mpr
    ((Finset.le_sup (Finset.mem_univ d)).trans (Nat.le_succ _)))
    _

/-- Adjoin one fresh coordinate. Old coordinates are not identified or reordered. -/
def append {D α : Type*} (f : D → α) (x : α) : Option D → α
  | none => x
  | some d => f d

/-- At a source-only cutoff, an actual controller locality extends with arbitrary larger
visible diagonal. The retained outputs are the old capped targets, not uncapped labels
that might have exceeded the old controller. -/
theorem transforms_append {D : Type*} {grade : D → ℕ} {E p : D → ExtOrd} {c : D}
    {n : ℕ} {U : ExtOrd} (hmax : ∀ d, grade d ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c)))
    (hcut : ∀ d, E d < ofOrd (Ordinal.omega0 * (n : Ordinal)))
    (hU : SelfVis (grade c) U) (hCU : p c ≤ U) :
    TransformsTo (append grade (grade c)) (append E (source (grade c) n))
      (append (fun d => min (p d) (p c)) U) := by
  obtain ⟨τ, hτ, hbound, hsrc⟩ := exists_bounded_exact_capped_witness hmax hvis hloc
  apply (witness (n := n) hτ hU).transformsTo
  rintro (_ | d)
  · change U = min (shifter τ n U (source (grade c) n)) (gTop (grade c) (grade c))
    rw [shifter_above (limit_le_source _ _) ((hbound _).trans hCU),
      gTop_of_le le_rfl, min_top_right]
  · change min (p d) (p c) = min (shifter τ n U (E d)) (gTop (grade c) (grade d))
    rw [shifter_below (hcut d), hsrc, gTop_of_le (hmax d), min_top_right]

/-- The diagonal can also move downward. Then the old targets are recapped at the new
value; they are not claimed literal above it. This permits an inactive controller to
hide distinctions rather than forcing every controller to remain high. -/
theorem transforms_append_recapped {D : Type*} {grade : D → ℕ} {E p : D → ExtOrd} {c : D}
    {n : ℕ} {U : ExtOrd} (hmax : ∀ d, grade d ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c)))
    (hcut : ∀ d, E d < ofOrd (Ordinal.omega0 * (n : Ordinal)))
    (hU : SelfVis (grade c) U) :
    TransformsTo (append grade (grade c)) (append E (source (grade c) n))
      (append (fun d => min (min (p d) (p c)) U) U) := by
  have hid (a b : ExtOrd) : min (min a U) (min b U) = min (min a b) U := by grind
  have hlocal : TransformsTo grade E (fun d => min (min (p d) U) (min (p c) U)) := by
    simpa only [hid] using TransformsTo.capped hmax hU hloc
  simpa only [hid] using
    transforms_append hmax (selfVis_min hvis hU) hlocal hcut hU (min_le_right _ _)

/-- Relative lifting for this single row has an explicit high value: the maximum of
the previous high and the retuned old cap. Agreement at the old controller suffices for
agreement at the new diagonal. No visibility of the external agreement cap is needed.
This is not scheme bountifulness: other controller localities and availability remain. -/
theorem relative_lift {D : Type*} {grade : D → ℕ} {E p q : D → ExtOrd} {c : D}
    {n : ℕ} {V γ : ExtOrd} (hmax : ∀ d, grade d ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c)))
    (hcut : ∀ d, E d < ofOrd (Ordinal.omega0 * (n : Ordinal)))
    (hV : SelfVis (grade c) V) (hqV : q c ≤ V)
    (hagree : ∀ d, min (min (p d) (p c)) γ = min (min (q d) (q c)) γ) :
    TransformsTo (append grade (grade c)) (append E (source (grade c) n))
      (append (fun d => min (p d) (p c)) (max V (p c))) ∧
    ∀ d, min (append (fun d => min (p d) (p c)) (max V (p c)) d) γ =
      min (append (fun d => min (q d) (q c)) V d) γ := by
  refine ⟨transforms_append hmax hvis hloc hcut (selfVis_max hV hvis)
    (le_max_right _ _), ?_⟩
  rintro (_ | d)
  · change min (max V (p c)) γ = min V γ
    have hc : min (p c) γ = min (q c) γ := by simpa only [min_self] using hagree c
    have hdom : min (p c) γ ≤ min V γ := hc ▸ min_le_min hqV le_rfl
    grind
  · exact hagree d

/-- With a bottom old row, a fresh limit block still permits an arbitrary visible high,
including top. A bottom-preserving in-block raise alone cannot do this. -/
theorem bottom_prefix {D : Type*} {grade : D → ℕ} {E : D → ExtOrd} {K n : ℕ} {U : ExtOrd}
    (hmax : ∀ d, grade d ≤ K)
    (hcut : ∀ d, E d < ofOrd (Ordinal.omega0 * (n : Ordinal)))
    (hU : SelfVis K U) :
    TransformsTo (append grade K) (append E (source K n)) (append (fun _ => ⊥) U) := by
  apply (Witness.stepLimit K n bot_le (selfVis_bot K) hU).transformsTo
  rintro (_ | d)
  · change U = min (stepShifter n ⊥ U (source K n)) (gTop K K)
    rw [stepShifter_of_ge (limit_le_source _ _), gTop_of_le le_rfl, min_top_right]
  · change ⊥ = min (stepShifter n ⊥ U (E d)) (gTop K (grade d))
    rw [gTop_of_le (hmax d), min_top_right]
    by_cases hb : E d = ⊥
    · rw [hb, stepShifter_bot]
    · exact (stepShifter_of_lt hb (hcut d)).symm

/-- The exposed `ω+1` probe keeps its compulsory `ω+2` orbit point, but a diagonal
in the next block is unrestricted above `ω+2`. This uses the same fixed sources
for every high value, including top. -/
theorem omega_one_regression {U : ExtOrd} (hU : SelfVis 2 U)
    (hle : ofOrd (Ordinal.omega0 + 2) ≤ U) :
    TransformsTo (fun i : Fin 3 => if i = 0 then 1 else 2)
      ![ofOrd (Ordinal.omega0 + 1), ofOrd 2, source 2 2]
      ![ofOrd (Ordinal.omega0 + 1), ofOrd 2, U] := by
  let C : ExtOrd := ofOrd (Ordinal.omega0 + 2)
  have hC : SelfVis 2 C := by
    simpa only [source, Nat.cast_one, mul_one, Nat.cast_ofNat, C] using source_visible 2 1
  have hw := witness (n := 2) (clip_witness (witness_id 2) hC) hU
  have hlow : ofOrd (Ordinal.omega0 + 1) < ofOrd (Ordinal.omega0 * (2 : ℕ)) := by
    simpa only [Nat.cast_one, mul_one, Nat.cast_ofNat] using
      ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (by decide : 1 < 2)) 1)
  have htwo : ofOrd (2 : Ordinal) < ofOrd (Ordinal.omega0 * (2 : ℕ)) := by
    simpa only [Nat.cast_zero, mul_zero, zero_add, Nat.cast_ofNat] using
      ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (by decide : 0 < 2)) 2)
  have hlowC : ofOrd (Ordinal.omega0 + 1) ≤ C := by
    apply ofOrd_le_ofOrd.mpr
    exact add_le_add_right (by norm_num : (1 : Ordinal) ≤ 2) _
  have htwoC : ofOrd (2 : Ordinal) ≤ C := by
    apply ofOrd_le_ofOrd.mpr
    exact le_add_self
  apply hw.transformsTo
  intro i
  fin_cases i
  · change ofOrd (Ordinal.omega0 + 1) =
      min (shifter (fun x => min x C) 2 U (ofOrd (Ordinal.omega0 + 1))) (gTop 2 1)
    rw [shifter_below hlow, min_eq_left hlowC, gTop_of_le (by decide), min_top_right]
  · change ofOrd (2 : Ordinal) =
      min (shifter (fun x => min x C) 2 U (ofOrd (2 : Ordinal))) (gTop 2 2)
    rw [shifter_below htwo, min_eq_left htwoC, gTop_of_le le_rfl, min_top_right]
  · change U = min (shifter (fun x => min x C) 2 U (source 2 2)) (gTop 2 2)
    rw [shifter_above (τ := fun x => min x C) (limit_le_source 2 2)
        ((min_le_right (source 2 2) C).trans hle),
      gTop_of_le le_rfl, min_top_right]

/-- Quantifier order: one fixed sharply coded source extension serves every actual
controller-capped input and every larger visible high. Bottom and top are included.
This uniformity is for one row, not for a jointly consistent controller family. -/
theorem exists_fixed_extension {D : Type*} [Finite D] (grade : D → ℕ) (E : D → ExtOrd)
    (c : D) (hmax : ∀ d, grade d ≤ grade c)
    (hE : ∀ d, IsCodedLabel (grade c) (E d))
    (ho : ∀ d, SelfVis (grade d) (E d)) :
    ∃ n : ℕ, 0 < n ∧
      (∀ d, E d < ofOrd (Ordinal.omega0 * (n : Ordinal))) ∧
      (∀ d, IsCodedLabel (grade c) (append E (source (grade c) n) d)) ∧
      (∀ d, SelfVis (append grade (grade c) d) (append E (source (grade c) n) d)) ∧
      ∀ (p : D → ExtOrd), SelfVis (grade c) (p c) →
        TransformsTo grade E (fun d => min (p d) (p c)) →
        ∀ U, SelfVis (grade c) U → p c ≤ U →
          TransformsTo (append grade (grade c)) (append E (source (grade c) n))
            (append (fun d => min (p d) (p c)) U) := by
  obtain ⟨n, hn, hcut⟩ := exists_limit_above E hE
  refine ⟨n, hn, hcut, ?_, ?_, ?_⟩
  · rintro (_ | d)
    · exact source_coded _ _
    · exact hE d
  · rintro (_ | d)
    · exact source_visible _ _
    · exact ho d
  · intro p hvis hloc U hU hCU
    exact transforms_append hmax hvis hloc hcut hU hCU

end FreeDiagonal

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.MixedGradeInterpolation
section _Consolidated_002

/-! # Mixed-grade interpolation: orbit blocks, not just source order

A grade-two witness can interpolate one grade-one-visible value followed by an arbitrary
finite monotone list of grade-two-visible values. The source template is fixed in advance:
`ω + 1` for the low probe and `ω * (i + 2) + 2` for the high probes. The witness is one orbit
strip and a finite maximum of limit steps. Bottom, top, and repeated high values are allowed.

This does not assemble a controller family or establish bountifulness. In particular, separate
source blocks cannot be used indiscriminately: equal capped targets that are not visible at
the controller grade must come from the same source block. The latter is a necessary law for
every actual maximal-grade controller locality, not just the interpolation template.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-- A monotone map commuting with self-replacement can identify two separated source blocks
only at a self-visible output. -/
theorem selfVis_of_equal_images_separated_blocks {τ : ExtOrd → ExtOrd} {K : ℕ}
    (hm : Monotone τ)
    (hc : ∀ x, τ (extVisibilityReplace x K K) = extVisibilityReplace (τ x) K K)
    {a b : Ordinal.{0}} (hab : limitPart a < limitPart b)
    (he : τ (ofOrd a) = τ (ofOrd b)) : SelfVis K (τ (ofOrd a)) := by
  have hsrc : extVisibilityReplace (ofOrd a) K K ≤ ofOrd b := by
    by_cases ha : finitePart a < K
    · rw [extVisibilityReplace_of_finitePart_lt ha, ofOrd_le_ofOrd]
      exact (limitPart_add_nat_le_of_lt hab K).trans (limitPart_le b)
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp ha), ofOrd_le_ofOrd,
        ← decomposition a]
      exact (limitPart_add_nat_le_of_lt hab (finitePart a)).trans (limitPart_le b)
  exact le_antisymm (by simpa only [hc, ← he] using hm hsrc)
    (le_extVisibilityReplace_self _ _)

/-- Equal non-visible capped probes must share a source block. Changing finite offsets alone
cannot rescue a source template that has put them in distinct blocks. -/
theorem TransformsTo.source_blocks_eq_of_equal_nonvisible {D : Type*} {grade : D → ℕ}
    {E p : D → ExtOrd} {c d e : D} (hmax : ∀ x, grade x ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (h : TransformsTo grade E (fun x => min (p x) (p c)))
    {a b : Ordinal.{0}} (hd : E d = ofOrd a) (he : E e = ofOrd b)
    (heq : min (p d) (p c) = min (p e) (p c))
    (hnv : ¬ SelfVis (grade c) (min (p d) (p c))) : limitPart a = limitPart b := by
  obtain ⟨τ, _, hm, hs, hc, _⟩ := exists_exact_capped_shifter hmax hvis h
  have htd : τ (ofOrd a) = min (p d) (p c) := hd ▸ hs d
  have hte : τ (ofOrd b) = min (p e) (p c) := he ▸ hs e
  have ht : τ (ofOrd a) = τ (ofOrd b) := htd.trans (heq.trans hte.symm)
  rcases lt_trichotomy (limitPart a) (limitPart b) with hab | hab | hab
  · exact False.elim (hnv (htd ▸ selfVis_of_equal_images_separated_blocks hm
      (fun x => hc x _ _ le_rfl le_rfl) hab ht))
  · exact hab
  · exact False.elim (hnv ((hte.trans heq.symm) ▸ selfVis_of_equal_images_separated_blocks hm
      (fun x => hc x _ _ le_rfl le_rfl) hab ht.symm))

/-- At a non-visible ordinal output, bounded replacement commutation determines the source's
finite part exactly, not just an upper bound on it. -/
theorem finitePart_eq_of_nonvisible_image {τ : ExtOrd → ExtOrd} {K : ℕ}
    (hc : ∀ x i, i ≤ K →
      τ (extVisibilityReplace x K i) = extVisibilityReplace (τ x) K i)
    {a t : Ordinal.{0}} (ht : τ (ofOrd a) = ofOrd t) (hft : finitePart t < K) :
    finitePart a = finitePart t := by
  have hfa : finitePart a < K := by
    by_contra hfa
    have hh := hc (ofOrd a) K le_rfl
    rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hfa), ht] at hh
    exact (not_le_of_gt hft) (selfVis_ofOrd_iff.mp hh.symm)
  have hh := hc (ofOrd a) (finitePart a) hfa.le
  rw [extVisibilityReplace_of_finitePart_lt hfa, decomposition a, ht,
    extVisibilityReplace_of_finitePart_lt hft, ofOrd_inj] at hh
  have hf := congrArg finitePart hh
  rw [finitePart_limitPart_add_nat] at hf
  exact hf.symm

/-- A non-visible capped output has a singleton source fibre. Thus a permutation family that
keeps distinct probes in distinct source positions cannot handle all mixed-grade ties. -/
theorem TransformsTo.source_eq_of_equal_nonvisible {D : Type*} {grade : D → ℕ}
    {E p : D → ExtOrd} {c d e : D} (hmax : ∀ x, grade x ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (h : TransformsTo grade E (fun x => min (p x) (p c)))
    {a b t : Ordinal.{0}} (hd : E d = ofOrd a) (he : E e = ofOrd b)
    (hdt : min (p d) (p c) = ofOrd t) (het : min (p e) (p c) = ofOrd t)
    (hnt : finitePart t < grade c) : E d = E e := by
  have hnv : ¬ SelfVis (grade c) (min (p d) (p c)) := by
    rw [hdt, selfVis_ofOrd_iff]
    exact not_le_of_gt hnt
  have hblock := TransformsTo.source_blocks_eq_of_equal_nonvisible hmax hvis h hd he
    (hdt.trans het.symm) hnv
  obtain ⟨τ, _, _, hs, hc, _⟩ := exists_exact_capped_shifter hmax hvis h
  have hta : τ (ofOrd a) = ofOrd t := (hd ▸ hs d).trans hdt
  have htb : τ (ofOrd b) = ofOrd t := (he ▸ hs e).trans het
  have hfa := finitePart_eq_of_nonvisible_image (fun x i hi => hc x _ i le_rfl hi) hta hnt
  have hfb := finitePart_eq_of_nonvisible_image (fun x i hi => hc x _ i le_rfl hi) htb hnt
  rw [hd, he, ofOrd_inj, ← decomposition a, ← decomposition b, hblock, hfa, hfb]

/-- Finite pointwise suprema preserve witnesses with a common suppressor, provided the empty
supremum has a witness too. This is a construction tool, not composition of transformations. -/
theorem Witness.finset_sup {ι : Type*} {g : ℕ → ExtOrd} {f : ι → ExtOrd → ExtOrd}
    (hbot : Witness g (fun _ => ⊥)) (s : Finset ι) (hf : ∀ i ∈ s, Witness g (f i)) :
    Witness g (fun a => s.sup (fun i => f i a)) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa only [Finset.sup_empty] using hbot
  | @insert i s hi ih =>
    simpa only [Finset.sup_insert] using
      (hf i (Finset.mem_insert_self _ _)).max
        (ih (fun j hj => hf j (Finset.mem_insert_of_mem hj)))

namespace MixedGradeInterpolation

/-- The constant-bottom shifter is a witness at every grade. -/
theorem zero_witness (K : ℕ) : Witness (gTop K) (fun _ => ⊥) where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := rfl
  mono := monotone_const
  clause5 := by intros; exact (extVisibilityReplace_bot _ _).symm

/-- The grade-two sources have distinct blocks and finite part two. -/
noncomputable def highSource (i : ℕ) : ExtOrd :=
  ofOrd (Ordinal.omega0 * ((i + 2 : ℕ) : Ordinal) + 2)

theorem highSource_visible (i : ℕ) : SelfVis 2 (highSource i) := by
  rw [highSource, selfVis_ofOrd_iff]
  simpa using (finitePart_mul_add (i + 2) 2).ge

theorem highSource_coded (i : ℕ) : IsCodedLabel 2 (highSource i) :=
  Or.inr ⟨i + 2, 2, by decide, rfl⟩

private theorem source_lt_cut {i n k : ℕ} (h : i < n) :
    ofOrd (Ordinal.omega0 * (i : Ordinal) + k) <
      ofOrd (Ordinal.omega0 * (n : Ordinal)) :=
  ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr h) k)

private theorem cut_le_source {i n k : ℕ} (h : n ≤ i) :
    ofOrd (Ordinal.omega0 * (n : Ordinal)) ≤
      ofOrd (Ordinal.omega0 * (i : Ordinal) + k) :=
  ofOrd_le_ofOrd.mpr ((mul_le_mul_right (Nat.cast_le.mpr h) _).trans le_self_add)

/-- One orbit strip plus an arbitrary finite number of visible plateaux. -/
noncomputable def shifter {n : ℕ} (m : ExtOrd) (v : Fin (n + 1) → ExtOrd) (a : ExtOrd) :
    ExtOrd := max (stripShifter m (v 0) a)
      (Finset.univ.sup (fun i : Fin (n + 1) => stepShifter (i.val + 2) ⊥ (v i) a))

theorem shifter_witness {n : ℕ} {m : ExtOrd} {v : Fin (n + 1) → ExtOrd}
    (hm : SelfVis 1 m) (hv : ∀ i, SelfVis 2 (v i)) (hmv : m ≤ v 0) :
    Witness (gTop 2) (shifter m v) :=
  (Witness.strip hm (hv 0) hmv).max
    (Witness.finset_sup (zero_witness 2) Finset.univ
      (fun i _ => Witness.stepLimit 2 (i.val + 2) bot_le (extVisibilityReplace_bot _ _) (hv i)))

theorem shifter_low {n : ℕ} {m : ExtOrd} {v : Fin (n + 1) → ExtOrd}
    (hm : SelfVis 1 m) : shifter m v (BranchAvailability.source 1) = m := by
  have hs : stripShifter m (v 0) (BranchAvailability.source 1) = m := by
    simpa [v₀, BranchAvailability.source] using (strip_v₀ (c := v 0) hm)
  have hsteps : Finset.univ.sup (fun i : Fin (n + 1) =>
      stepShifter (i.val + 2) ⊥ (v i) (BranchAvailability.source 1)) = ⊥ := by
    apply le_bot_iff.mp
    apply Finset.sup_le
    intro i _
    have hc : BranchAvailability.source 1 <
        ofOrd (Ordinal.omega0 * ((i.val + 2 : ℕ) : Ordinal)) := by
      simpa [BranchAvailability.source] using
        source_lt_cut (k := 1) (by omega : 1 < i.val + 2)
    have hz : stepShifter (i.val + 2) ⊥ (v i) (BranchAvailability.source 1) = ⊥ :=
      stepShifter_of_lt (show BranchAvailability.source 1 ≠ ⊥ from ofOrd_ne_bot _) hc
    exact hz.le
  rw [shifter, hs, hsteps, max_eq_left bot_le]

theorem shifter_high {n : ℕ} {m : ExtOrd} {v : Fin (n + 1) → ExtOrd}
    (hv : Monotone v) (j : Fin (n + 1)) : shifter m v (highSource j.val) = v j := by
  have hs : stripShifter m (v 0) (highSource j.val) = v 0 :=
    strip_of_ge (cut_le_source (by omega : 2 ≤ j.val + 2))
  have hself : stepShifter (j.val + 2) ⊥ (v j) (highSource j.val) = v j :=
    stepShifter_of_ge (cut_le_source le_rfl)
  rw [shifter, hs]
  apply le_antisymm
  · apply max_le (hv (Fin.zero_le j))
    apply Finset.sup_le
    intro i _
    by_cases hij : i ≤ j
    · have hc : ofOrd (Ordinal.omega0 * ((i.val + 2 : ℕ) : Ordinal)) ≤ highSource j.val := by
        simpa [highSource] using
          cut_le_source (k := 2) (by omega : i.val + 2 ≤ j.val + 2)
      rw [stepShifter_of_ge hc]
      exact hv hij
    · have hc : highSource j.val < ofOrd (Ordinal.omega0 * ((i.val + 2 : ℕ) : Ordinal)) := by
        simpa [highSource] using
          source_lt_cut (k := 2) (by omega : j.val + 2 < i.val + 2)
      have hz : stepShifter (i.val + 2) ⊥ (v i) (highSource j.val) = ⊥ :=
        stepShifter_of_lt (show highSource j.val ≠ ⊥ from ofOrd_ne_bot _) hc
      rw [hz]
      exact bot_le
  · calc v j = stepShifter (j.val + 2) ⊥ (v j) (highSource j.val) := hself.symm
         _ ≤ Finset.univ.sup (fun i : Fin (n + 1) =>
             stepShifter (i.val + 2) ⊥ (v i) (highSource j.val)) :=
           Finset.le_sup (f := fun i : Fin (n + 1) =>
             stepShifter (i.val + 2) ⊥ (v i) (highSource j.val)) (Finset.mem_univ j)
         _ ≤ _ := le_max_right _ _

/-- A fixed mixed-grade row, independent of the output values. -/
noncomputable def sourceRow {n : ℕ} : Option (Fin (n + 1)) → ExtOrd
  | none => BranchAvailability.source 1
  | some i => highSource i.val

/-- The low probe has grade one and every remaining probe has grade two. -/
def grade {n : ℕ} : Option (Fin (n + 1)) → ℕ
  | none => 1
  | some _ => 2

/-- The same source row is sharply coded at owner grade two at every length. -/
theorem sourceRow_coded {n : ℕ} (d : Option (Fin (n + 1))) :
    IsCodedLabel 2 (sourceRow d) := by
  cases d with
  | none => exact BranchAvailability.source_coded 1 2
  | some i => exact highSource_coded i.val

/-- Its source labels are orderly at their individual probe grades. -/
theorem sourceRow_orderly {n : ℕ} (d : Option (Fin (n + 1))) :
    SelfVis (grade d) (sourceRow d) := by
  cases d with
  | none => exact BranchAvailability.source_visible 1
  | some i => exact highSource_visible i.val

/-- Uniform interpolation of arbitrarily many ordered high classes, including ties and
bottom/top. This proves one faithful row transformation, not joint controller consistency. -/
theorem transforms_chain {n : ℕ} {m : ExtOrd} {v : Fin (n + 1) → ExtOrd}
    (hm : SelfVis 1 m) (hv : ∀ i, SelfVis 2 (v i)) (hord : Monotone v) (hmv : m ≤ v 0) :
    TransformsTo grade sourceRow (fun d => d.elim m v) := by
  apply (shifter_witness hm hv hmv).transformsTo
  intro d
  cases d with
  | none => simp [sourceRow, grade, shifter_low hm, gTop]
  | some i => simp [sourceRow, grade, shifter_high hord, gTop]

/-- The interpolable chains are closed under cap pasting already at visibility two. No slack
grade or source-level compatibility condition is needed for this particular target class. -/
theorem transforms_pasted_chain {n : ℕ} {γ m m' : ExtOrd}
    {v v' : Fin (n + 1) → ExtOrd} (hγ : SelfVis 2 γ)
    (hm : SelfVis 1 m) (hm' : SelfVis 1 m')
    (hv : ∀ i, SelfVis 2 (v i)) (hv' : ∀ i, SelfVis 2 (v' i))
    (hord : Monotone v) (hord' : Monotone v') (hmv : m ≤ v 0) (hmv' : m' ≤ v' 0) :
    TransformsTo grade sourceRow
      (fun d => paste γ (d.elim m v) (d.elim m' v')) := by
  have h := transforms_chain (paste_visible (hγ.mono (by decide)) hm hm')
    (fun i => paste_visible hγ (hv i) (hv' i))
    (fun _ _ hij => paste_mono (hord hij) (hord' hij)) (paste_mono hmv hmv')
  convert h using 1
  funext d
  cases d <;> rfl

/-! ## A non-vacuous mixed-grade tie regression -/

/-- Two low probes and a grade-two controller. This is a row carrier, not a support plan. -/
def tieGrade (d : Fin 3) : ℕ := if d = 2 then 2 else 1

/-- The positive repair shares the low source, while the high source stays in a new block. -/
noncomputable def tiedSource (d : Fin 3) : ExtOrd :=
  if d = 2 then highSource 0 else BranchAvailability.source 1

noncomputable def tiedTarget (m c : ExtOrd) (d : Fin 3) : ExtOrd := if d = 2 then c else m

/-- Every visible low/high pair is realized by the merged-source row, including a low value
that is not grade-two-visible. -/
theorem tied_locality {m c : ExtOrd} (hm : SelfVis 1 m) (hc : SelfVis 2 c) (hmc : m ≤ c) :
    TransformsTo tieGrade tiedSource (tiedTarget m c) := by
  apply (Witness.strip hm hc hmc).transformsTo
  intro d
  by_cases hd : d = 2
  · subst d
    have hs : stripShifter m c (highSource 0) = c :=
      strip_of_ge (cut_le_source (by decide : 2 ≤ 0 + 2))
    simp [tieGrade, tiedSource, tiedTarget, hs, gTop]
  · have hs : stripShifter m c (BranchAvailability.source 1) = m := by
      simpa [v₀, BranchAvailability.source] using (strip_v₀ (c := c) hm)
    simp [tieGrade, tiedSource, tiedTarget, hd, hs, gTop]

/-- Keeping two low sources in distinct blocks cannot realize an equal non-visible pair,
however the controller source is chosen. This is an actual faithful-locality no-go. -/
theorem no_separated_tie {E : Fin 3 → ExtOrd} {a b t : Ordinal.{0}} {c : ExtOrd}
    (h0 : E 0 = ofOrd a) (h1 : E 1 = ofOrd b) (hab : limitPart a ≠ limitPart b)
    (ht : finitePart t < 2) (hc : SelfVis 2 c) (htc : ofOrd t ≤ c) :
    ¬ TransformsTo tieGrade E (tiedTarget (ofOrd t) c) := by
  intro h
  have hcap : (fun d => min (tiedTarget (ofOrd t) c d) (tiedTarget (ofOrd t) c 2)) =
      tiedTarget (ofOrd t) c := by
    funext d
    by_cases hd : d = 2 <;> simp [tiedTarget, hd, min_eq_left htc]
  have ht' : ¬ SelfVis (tieGrade 2) (min (tiedTarget (ofOrd t) c 0)
      (tiedTarget (ofOrd t) c 2)) := by
    simpa [tieGrade, tiedTarget, min_eq_left htc, selfVis_ofOrd_iff] using not_le_of_gt ht
  apply hab
  apply TransformsTo.source_blocks_eq_of_equal_nonvisible
    (c := 2) (d := 0) (e := 1) (p := tiedTarget (ofOrd t) c)
    (by intro x; by_cases hx : x = 2 <;> simp [tieGrade, hx])
    (by simpa [tieGrade, tiedTarget] using hc) (hcap ▸ h) h0 h1
  · simp [tiedTarget]
  · exact ht'

end MixedGradeInterpolation
end VaughtConjecture.Knight

end

end _Consolidated_002
