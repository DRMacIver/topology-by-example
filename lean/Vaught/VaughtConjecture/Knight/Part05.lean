/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part03
public import VaughtConjecture.Knight.Part04

/-!
# `VaughtConjecture.Knight.Part05`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.AgreementCaps
section _Consolidated_001

/-! # Agreement caps: the meet of two capped labellings in a coded alphabet

The full-scope families of the one-reference tower are labellings of a lower set together with a
cap; two members read one another at the **largest cap below which they agree**.  This module
supplies the value-level algebra:

* the **coded alphabet** `alph l I` at grade `l` with block bound `I` — `⊥` and the ordinals
  `ω·i + j` with `i < I`, `j ≤ l + 1` — a finite set of coded labels (`isCodedLabel_of_mem_alph`);
* **rounding down** `roundDown l I x`: the largest self-visible alphabet value below `x`; it is
  monotone, fixes self-visible alphabet values, and commutes with capping by a self-visible
  alphabet value (`roundDown_min_right`);
* the **agreement cap** `agreeCap F G` of two labellings of a finite index type: the largest `e`
  with `min (F z) e = min (G z) e` for every `z` (`le_agreeCap_iff`), `⊤` when `F = G`;
* the **ultrametric identity** `min_agreeCap_eq`: if `F` and `G` agree below `e`, then
  `agreeCap F H` and `agreeCap G H` agree below `e` for every `H`;
* the **level cap** `levelCap l I F γ G δ = roundDown l I (min (agreeCap F G) (min γ δ))` of
  two capped labellings — below both caps and below their agreement, self-visible, in the
  alphabet, equal to `γ` on the diagonal (`levelCap_self`), and satisfying the capped
  ultrametric identity `min_levelCap_eq`, which is the sibling locality of a family whose rows
  read one another by level caps.

Nothing here mentions cell schemes; the tower instantiates `Z` with a lower set.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Value ExtOrd

/-! ## The coded alphabet -/

/-- The **coded alphabet** at grade `l` with block bound `I`: `⊥` and `ω·i + j`, `i < I`,
`j ≤ l + 1`. -/
noncomputable def alph (l I : ℕ) : Finset ExtOrd :=
  insert ⊥ ((Finset.univ : Finset (Fin I × Fin (l + 2))).image
    fun ij => ofOrd (Ordinal.omega0 * ((ij.1 : ℕ) : Ordinal) + ((ij.2 : ℕ) : Ordinal)))

theorem bot_mem_alph (l I : ℕ) : (⊥ : ExtOrd) ∈ alph l I := Finset.mem_insert_self _ _

theorem mem_alph_iff {l I : ℕ} {x : ExtOrd} :
    x ∈ alph l I ↔ x = ⊥ ∨ ∃ i j : ℕ, i < I ∧ j ≤ l + 1 ∧
      x = ofOrd (Ordinal.omega0 * (i : Ordinal) + (j : Ordinal)) := by
  simp only [alph, Finset.mem_insert, Finset.mem_image, Finset.mem_univ, true_and, Prod.exists]
  constructor
  · rintro (h | ⟨i, j, h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨i, j, i.2, Nat.lt_succ_iff.mp j.2, h.symm⟩
  · rintro (h | ⟨i, j, hi, hj, h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨⟨i, hi⟩, ⟨j, Nat.lt_succ_of_le hj⟩, h.symm⟩

theorem isCodedLabel_of_mem_alph {l I : ℕ} {x : ExtOrd} (h : x ∈ alph l I) : IsCodedLabel l x := by
  rcases mem_alph_iff.mp h with rfl | ⟨i, j, -, hj, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨i, j, hj, rfl⟩

theorem ne_top_of_mem_alph {l I : ℕ} {x : ExtOrd} (h : x ∈ alph l I) : x ≠ ⊤ := by
  rcases mem_alph_iff.mp h with rfl | ⟨i, j, -, -, rfl⟩
  · exact bot_ne_top
  · exact ofOrd_ne_top _

/-! ## Rounding down to a self-visible alphabet value -/

open Classical in
/-- **Rounding down**: the largest self-visible value of the alphabet below `x` (`⊥` at worst). -/
noncomputable def roundDown (l I : ℕ) (x : ExtOrd) : ExtOrd :=
  ((alph l I).filter fun a => SelfVis l a ∧ a ≤ x).max'
    ⟨⊥, Finset.mem_filter.mpr ⟨bot_mem_alph l I, selfVis_bot l, bot_le⟩⟩

theorem roundDown_spec (l I : ℕ) (x : ExtOrd) :
    roundDown l I x ∈ alph l I ∧ SelfVis l (roundDown l I x) ∧ roundDown l I x ≤ x := by
  classical
  have h := Finset.max'_mem ((alph l I).filter fun a => SelfVis l a ∧ a ≤ x)
    ⟨⊥, Finset.mem_filter.mpr ⟨bot_mem_alph l I, selfVis_bot l, bot_le⟩⟩
  rw [Finset.mem_filter] at h
  exact ⟨h.1, h.2.1, h.2.2⟩

theorem roundDown_mem (l I : ℕ) (x : ExtOrd) : roundDown l I x ∈ alph l I :=
  (roundDown_spec l I x).1

theorem roundDown_selfVis (l I : ℕ) (x : ExtOrd) : SelfVis l (roundDown l I x) :=
  (roundDown_spec l I x).2.1

theorem roundDown_le (l I : ℕ) (x : ExtOrd) : roundDown l I x ≤ x :=
  (roundDown_spec l I x).2.2

theorem le_roundDown {l I : ℕ} {a x : ExtOrd} (ha : a ∈ alph l I) (hs : SelfVis l a)
    (hax : a ≤ x) : a ≤ roundDown l I x := by
  classical
  exact Finset.le_max' _ _ (Finset.mem_filter.mpr ⟨ha, hs, hax⟩)

theorem roundDown_eq_self {l I : ℕ} {x : ExtOrd} (hx : x ∈ alph l I) (hs : SelfVis l x) :
    roundDown l I x = x :=
  le_antisymm (roundDown_le l I x) (le_roundDown hx hs le_rfl)

theorem roundDown_mono {l I : ℕ} {x y : ExtOrd} (hxy : x ≤ y) :
    roundDown l I x ≤ roundDown l I y :=
  le_roundDown (roundDown_mem l I x) (roundDown_selfVis l I x) ((roundDown_le l I x).trans hxy)

theorem roundDown_bot (l I : ℕ) : roundDown l I ⊥ = ⊥ :=
  le_bot_iff.mp (roundDown_le l I ⊥)

/-- Rounding commutes with capping by a self-visible alphabet value. -/
theorem roundDown_min_right {l I : ℕ} {e : ExtOrd} (he : e ∈ alph l I) (hs : SelfVis l e)
    (x : ExtOrd) : min (roundDown l I x) e = roundDown l I (min x e) := by
  rcases le_total e x with h | h
  · rw [min_eq_right h, min_eq_right (le_roundDown he hs h), roundDown_eq_self he hs]
  · rw [min_eq_left h, min_eq_left ((roundDown_le l I x).trans h)]

/-! ## Agreement caps -/

section Agreement

variable {Z : Type*} [Fintype Z]

open Classical in
/-- The **agreement cap** of two labellings: the largest value below which they agree —
the infimum, over the cells where they differ, of the smaller of the two labels (`⊤` if they
agree everywhere). -/
noncomputable def agreeCap (F G : Z → ExtOrd) : ExtOrd :=
  (Finset.univ.filter fun z => F z ≠ G z).inf fun z => min (F z) (G z)

/-- `e` is below the agreement cap exactly when the two labellings agree below `e`. -/
theorem le_agreeCap_iff {F G : Z → ExtOrd} {e : ExtOrd} :
    e ≤ agreeCap F G ↔ ∀ z, min (F z) e = min (G z) e := by
  classical
  unfold agreeCap
  rw [Finset.le_inf_iff]
  constructor
  · intro h z
    by_cases hz : F z = G z
    · rw [hz]
    · have := h z (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hz⟩)
      rw [le_min_iff] at this
      rw [min_eq_right this.1, min_eq_right this.2]
  · intro h z hz
    have hne : F z ≠ G z := (Finset.mem_filter.mp hz).2
    by_contra hlt
    rw [not_le, min_lt_iff] at hlt
    have hz' := h z
    rcases hlt with hF | hG
    · rw [min_eq_left hF.le] at hz'
      rcases le_total (G z) e with hGe | hGe
      · rw [min_eq_left hGe] at hz'; exact hne hz'
      · rw [min_eq_right hGe] at hz'; exact absurd hz' hF.ne
    · rw [min_eq_left hG.le] at hz'
      rcases le_total (F z) e with hFe | hFe
      · rw [min_eq_left hFe] at hz'; exact hne hz'
      · rw [min_eq_right hFe] at hz'; exact absurd hz'.symm hG.ne

theorem min_eq_of_le_agreeCap {F G : Z → ExtOrd} {e : ExtOrd} (he : e ≤ agreeCap F G) (z : Z) :
    min (F z) e = min (G z) e :=
  le_agreeCap_iff.mp he z

theorem min_eq_of_le_agreeCap_of_le {F G : Z → ExtOrd} {e x : ExtOrd} (he : e ≤ agreeCap F G)
    (hx : x ≤ e) (z : Z) : min (F z) x = min (G z) x := by
  calc min (F z) x = min (min (F z) e) x := by rw [min_assoc, min_eq_right hx]
    _ = min (min (G z) e) x := by rw [min_eq_of_le_agreeCap he z]
    _ = min (G z) x := by rw [min_assoc, min_eq_right hx]

theorem agreeCap_comm (F G : Z → ExtOrd) : agreeCap F G = agreeCap G F := by
  classical
  unfold agreeCap
  refine Finset.inf_congr ?_ fun z _ => min_comm _ _
  ext z
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, ne_comm]

theorem agreeCap_self (F : Z → ExtOrd) : agreeCap F F = ⊤ := by
  classical
  unfold agreeCap
  rw [Finset.filter_eq_empty_iff.mpr (fun z _ => not_not.mpr rfl), Finset.inf_empty]

/-- **The ultrametric identity**: labellings agreeing below `e` have agreement caps with any third
labelling that agree below `e`. -/
theorem min_agreeCap_eq {F G : Z → ExtOrd} {e : ExtOrd} (he : e ≤ agreeCap F G) (H : Z → ExtOrd) :
    min (agreeCap F H) e = min (agreeCap G H) e := by
  have key : ∀ x, x ≤ min (agreeCap F H) e ↔ x ≤ min (agreeCap G H) e := by
    intro x
    simp only [le_min_iff, le_agreeCap_iff]
    constructor
    · rintro ⟨h1, hx⟩
      exact ⟨fun z => by rw [← min_eq_of_le_agreeCap_of_le he hx z]; exact h1 z, hx⟩
    · rintro ⟨h1, hx⟩
      exact ⟨fun z => by rw [min_eq_of_le_agreeCap_of_le he hx z]; exact h1 z, hx⟩
  exact le_antisymm ((key _).mp le_rfl) ((key _).mpr le_rfl)

/-! ## Level caps -/

/-- The **level cap** between two capped labellings: the agreement cap, capped by both caps,
rounded down to a self-visible alphabet value at grade `l`. -/
noncomputable def levelCap (l I : ℕ) (F : Z → ExtOrd) (γ : ExtOrd) (G : Z → ExtOrd) (δ : ExtOrd) :
    ExtOrd :=
  roundDown l I (min (agreeCap F G) (min γ δ))

variable (l I : ℕ) (F : Z → ExtOrd) (γ : ExtOrd) (G : Z → ExtOrd) (δ : ExtOrd)

theorem levelCap_mem : levelCap l I F γ G δ ∈ alph l I := roundDown_mem _ _ _

theorem levelCap_selfVis : SelfVis l (levelCap l I F γ G δ) := roundDown_selfVis _ _ _

theorem levelCap_le_agreeCap : levelCap l I F γ G δ ≤ agreeCap F G :=
  (roundDown_le _ _ _).trans (min_le_left _ _)

theorem levelCap_le_left : levelCap l I F γ G δ ≤ γ :=
  (roundDown_le _ _ _).trans ((min_le_right _ _).trans (min_le_left _ _))

theorem levelCap_le_right : levelCap l I F γ G δ ≤ δ :=
  (roundDown_le _ _ _).trans ((min_le_right _ _).trans (min_le_right _ _))

theorem levelCap_comm : levelCap l I F γ G δ = levelCap l I G δ F γ := by
  unfold levelCap
  rw [agreeCap_comm, min_comm γ δ]

/-- On the diagonal the level cap is the cap itself. -/
theorem levelCap_self (hγ : γ ∈ alph l I) (hs : SelfVis l γ) : levelCap l I F γ F γ = γ := by
  unfold levelCap
  rw [agreeCap_self, min_self, min_eq_right le_top, roundDown_eq_self hγ hs]

/-- The two labellings agree below their level cap. -/
theorem min_eq_of_levelCap (z : Z) :
    min (F z) (levelCap l I F γ G δ) = min (G z) (levelCap l I F γ G δ) :=
  min_eq_of_le_agreeCap (levelCap_le_agreeCap l I F γ G δ) z

/-- **The capped ultrametric identity**: below the level cap of `F` and `G`, the level caps of
`F` and of `G` with any third capped labelling agree. -/
theorem min_levelCap_eq (H : Z → ExtOrd) (ζ : ExtOrd) :
    min (levelCap l I F γ H ζ) (levelCap l I F γ G δ) =
      min (levelCap l I G δ H ζ) (levelCap l I F γ G δ) := by
  set e := levelCap l I F γ G δ with he
  have hem := levelCap_mem l I F γ G δ
  have hes := levelCap_selfVis l I F γ G δ
  unfold levelCap
  rw [roundDown_min_right hem hes, roundDown_min_right hem hes]
  congr 1
  have key : ∀ x, x ≤ min (min (agreeCap F H) (min γ ζ)) e ↔
      x ≤ min (min (agreeCap G H) (min δ ζ)) e := by
    intro x
    simp only [le_min_iff]
    constructor
    · rintro ⟨⟨h1, -, h3⟩, hx⟩
      refine ⟨⟨?_, hx.trans (levelCap_le_right l I F γ G δ), h3⟩, hx⟩
      have := min_agreeCap_eq (levelCap_le_agreeCap l I F γ G δ) H
      exact (le_min_iff.mp (this ▸ le_min h1 hx)).1
    · rintro ⟨⟨h1, -, h3⟩, hx⟩
      refine ⟨⟨?_, hx.trans (levelCap_le_left l I F γ G δ), h3⟩, hx⟩
      have := min_agreeCap_eq (levelCap_le_agreeCap l I F γ G δ) H
      exact (le_min_iff.mp (this.symm ▸ le_min h1 hx)).1
  exact le_antisymm ((key _).mp le_rfl) ((key _).mpr le_rfl)

end Agreement

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.FiniteBlockBridge
section _Consolidated_002

/-! # The finite block-bridge kernel: faithful locality from a finite shifter table

**What this proves.**  A faithful transformation `TransformsTo grade source target` (Def. 2.3.9,
unguarded clause 5) between finite rows can be certified by **finite data**: a table on a finite
domain of labels, extended to a total shifter by its lower envelope.  This is the repaired finite
lower-envelope machinery of the sibling Knight-VC development (its `PaperFinitePartialShifter
BlockBridge`/`WeakOrbit` files), ported to V-C's `TransformsTo`; the printed lower-envelope proof
of paper Lemma 2.3.10 is refuted there by a block-gap example, and the block bridge below is the
exact repair.

* `finiteTargetSuppressor` — the **canonical suppressor** of a finite target, `g k := ⨆ {target d
  | k ≤ grade d}`; antitone, self-visible for orderly targets, and **lossless**
  (`finiteTargetShifterData_nonempty_of_transformsTo`): any witness can be renormalized to it,
  keeping its shifter.
* `finiteLowerEnvelope` — the total extension of a finite table: monotone, bottom-preserving,
  and exact on a monotone table's domain.
* `FiniteShifterWeakOrbit` — the **bottom-aware orbit law**: at an active table point, either the
  value is `⊥` (contributing nothing to any envelope) or its replacement is in the domain with the
  commuted value.  For the canonical suppressor every obligation above the maximal grade closes
  through the bottom alternative (`FiniteShifterWeakOrbit.of_bounded`), so a producer solves the
  orbit law at the finitely many thresholds `≤ K` only.
* `FiniteShifterBlockBridge` — the **block-gap bridge**: every prescribed source visible below a
  replaced input is bottom-valued or controlled by a source below the original input.  It is
  the missing reverse inequality of the envelope's commutation and stays unrestricted.
* `FiniteBlockBridgeCertificate.transformsTo` — the cashout: table + bottom + monotonicity +
  weak orbit + bridge + realization of the rows gives `TransformsTo`.

No normalization of the ambient witness's range, no global range restriction, and no
transitivity of transformations enter.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Value ExtOrd
open Transform

noncomputable section

/-- Greatest target label at a cell of grade at least `k`. -/
def finiteTargetSuppressor
    {D : Type*} [Finite D]
    (grade : D → ℕ) (target : D → ExtOrd) (k : ℕ) : ExtOrd := by
  letI := Fintype.ofFinite D
  exact Finset.univ.sup fun d => if k ≤ grade d then target d else ⊥

theorem finiteTargetSuppressor_antitone
    {D : Type*} [Finite D]
    (grade : D → ℕ) (target : D → ExtOrd) :
    ∀ n m, n < m → finiteTargetSuppressor grade target m ≤
      finiteTargetSuppressor grade target n := by
  classical
  let := Fintype.ofFinite D
  intro n m hnm
  apply Finset.sup_le
  intro d hd
  by_cases hm : m ≤ grade d
  · have hn : n ≤ grade d := (Nat.le_of_lt hnm).trans hm
    have hterm := Finset.le_sup
      (s := (Finset.univ : Finset D))
      (f := fun e => if n ≤ grade e then target e else ⊥) hd
    simpa only [finiteTargetSuppressor, hm, hn, ite_true] using hterm
  · simp only [finiteTargetSuppressor, hm, ite_false]
    exact bot_le

private theorem max_selfVis {a b : ExtOrd} {k : ℕ}
    (ha : a = extVisibilityReplace a k k)
    (hb : b = extVisibilityReplace b k k) :
    max a b = extVisibilityReplace (max a b) k k := by
  rcases le_total a b with hab | hba
  · rw [max_eq_right hab]
    exact hb
  · rw [max_eq_left hba]
    exact ha

private theorem finset_sup_selfVis
    {A : Type*} (s : Finset A) (f : A → ExtOrd) (k : ℕ)
    (hf : ∀ a ∈ s, f a = extVisibilityReplace (f a) k k) :
    s.sup f = extVisibilityReplace (s.sup f) k k := by
  classical
  induction s using Finset.induction_on with
  | empty => rfl
  | @insert a s ha ih =>
      rw [Finset.sup_insert]
      apply max_selfVis
      · exact hf a (Finset.mem_insert_self a s)
      · apply ih
        intro b hb
        exact hf b (Finset.mem_insert_of_mem hb)

theorem finiteTargetSuppressor_selfVis
    {D : Type*} [Finite D]
    (grade : D → ℕ) (target : D → ExtOrd)
    (hTarget : IsOrderly grade target) :
    ∀ k, finiteTargetSuppressor grade target k =
      extVisibilityReplace (finiteTargetSuppressor grade target k) k k := by
  classical
  let := Fintype.ofFinite D
  intro k
  apply finset_sup_selfVis
  intro d _hd
  by_cases hk : k ≤ grade d
  · simp only [hk, ite_true]
    have hd : extVisibilityReplace (target d) (grade d) (grade d) = target d :=
      (hTarget d).symm
    exact (selfVis_mono hd hk).symm
  · simp only [hk, ite_false, extVisibilityReplace]

theorem target_le_finiteTargetSuppressor
    {D : Type*} [Finite D]
    (grade : D → ℕ) (target : D → ExtOrd) (d : D) :
    target d ≤ finiteTargetSuppressor grade target (grade d) := by
  classical
  let := Fintype.ofFinite D
  have hterm := Finset.le_sup
    (s := (Finset.univ : Finset D))
    (f := fun e => if grade d ≤ grade e then target e else ⊥)
    (Finset.mem_univ d)
  simpa only [finiteTargetSuppressor, le_refl, ite_true] using hterm

theorem finiteTargetSuppressor_le
    {D : Type*} [Finite D]
    (grade : D → ℕ) (target : D → ExtOrd)
    (g : ℕ → ExtOrd)
    (hg : ∀ n m, n < m → g m ≤ g n)
    (hTarget : ∀ d, target d ≤ g (grade d)) (k : ℕ) :
    finiteTargetSuppressor grade target k ≤ g k := by
  classical
  let := Fintype.ofFinite D
  apply Finset.sup_le
  intro d _hd
  by_cases hk : k ≤ grade d
  · have hgate : g (grade d) ≤ g k := by
      rcases eq_or_lt_of_le hk with hEq | hLt
      · exact hEq ▸ le_rfl
      · exact hg k (grade d) hLt
    simpa only [finiteTargetSuppressor, hk, ite_true] using
      (hTarget d).trans hgate
  · simp only [hk, ite_false]
    exact bot_le

/-- Once the finite target is fixed, its suppressor can be chosen
canonically and only the shifter remains. -/
structure FiniteTargetShifterData
    {D : Type*} [Finite D]
    (grade : D → ℕ) (source target : D → ExtOrd) where
  shifter : ExtOrd → ExtOrd
  bot : shifter ⊥ = ⊥
  mono : Monotone shifter
  commutes : ∀ x k, shifter x ≤ finiteTargetSuppressor grade target k →
    ∀ i, i ≤ k → shifter (extVisibilityReplace x k i) =
      extVisibilityReplace (shifter x) k i
  realizes : ∀ d, target d = min (shifter (source d))
    (finiteTargetSuppressor grade target (grade d))

theorem FiniteTargetShifterData.transformsTo
    {D : Type*} [Finite D]
    {grade : D → ℕ} {source target : D → ExtOrd}
    (S : FiniteTargetShifterData grade source target)
    (hTarget : IsOrderly grade target) :
    TransformsTo grade source target := by
  exact ⟨finiteTargetSuppressor grade target, S.shifter,
    finiteTargetSuppressor_antitone grade target,
    finiteTargetSuppressor_selfVis grade target hTarget,
    S.bot, S.mono, S.commutes, S.realizes⟩

/-- Canonical-suppressor normalization is lossless for a finite target. -/
theorem finiteTargetShifterData_nonempty_of_transformsTo
    {D : Type*} [Finite D]
    {grade : D → ℕ} {source target : D → ExtOrd}
    (h : TransformsTo grade source target) :
    Nonempty (FiniteTargetShifterData grade source target) := by
  classical
  obtain ⟨g, σ, hgDec, _hgSelf, hσBot, hσMono, hσComm, hEq⟩ := h
  have hTargetGate : ∀ d, target d ≤ g (grade d) := by
    intro d
    rw [hEq d]
    exact min_le_right _ _
  have hCanonical : ∀ k, finiteTargetSuppressor grade target k ≤ g k :=
    finiteTargetSuppressor_le grade target g hgDec hTargetGate
  refine ⟨{
    shifter := σ
    bot := hσBot
    mono := hσMono
    commutes := ?_
    realizes := ?_ }⟩
  · intro x k hActive i hi
    exact hσComm x k (hActive.trans (hCanonical k)) i hi
  · intro d
    have hTargetShifter : target d ≤ σ (source d) := by
      rw [hEq d]
      exact min_le_left _ _
    apply le_antisymm
    · exact le_min hTargetShifter (target_le_finiteTargetSuppressor grade target d)
    · calc
        min (σ (source d)) (finiteTargetSuppressor grade target (grade d)) ≤
            min (σ (source d)) (g (grade d)) :=
          min_le_min le_rfl (hCanonical (grade d))
        _ = target d := (hEq d).symm

private theorem isNonSuccessor_limitPart (δ : Ordinal) :
    IsNonSuccessor (limitPart δ) := by
  by_cases h0 : limitPart δ = 0
  · exact Or.inl h0
  · refine Or.inr ?_
    rw [Order.isSuccLimit_iff]
    refine ⟨by simpa using h0, (Ordinal.isSuccPrelimit_iff_omega0_dvd).2 ?_⟩
    exact ⟨δ / Ordinal.omega0, rfl⟩

private theorem add_omega0_le_of_nonsucc
    {μ ν : Ordinal} (hν : IsNonSuccessor ν) (hμν : μ < ν) :
    μ + Ordinal.omega0 ≤ ν := by
  rcases hν with rfl | hLimit
  · simp at hμν
  · have hFinite : ∀ k : ℕ, μ + (k : Ordinal) < ν := by
      intro k
      induction k with
      | zero => simpa using hμν
      | succ k ih =>
          have hStep : μ + ((k + 1 : ℕ) : Ordinal) =
              Order.succ (μ + (k : Ordinal)) := by
            push_cast
            rw [← add_assoc, ← Order.succ_eq_add_one]
          rw [hStep]
          exact hLimit.succ_lt ih
    rw [Ordinal.add_le_iff_of_isSuccLimit Ordinal.isSuccLimit_omega0]
    intro b hb
    obtain ⟨k, rfl⟩ := Ordinal.lt_omega0.mp hb
    exact (hFinite k).le

/-- Visibility replacement is monotone in its label argument. -/
theorem extVisibilityReplace_mono (k i : ℕ) (hi : i ≤ k) :
    Monotone (fun x : ExtOrd => extVisibilityReplace x k i) := by
  have hOrd : Monotone (fun δ : Ordinal => visibilityReplace δ k i) := by
    intro γ δ hγδ
    by_cases hγ : finitePart γ < k
    · by_cases hδ : finitePart δ < k
      · simp only [visibilityReplace, hγ, hδ, ite_true, ordinalReplace]
        exact add_le_add (limitPart_mono hγδ) le_rfl
      · calc
          visibilityReplace γ k i ≤ δ :=
            visReplace_le_of_le_selfVis hγδ (Nat.not_lt.mp hδ) hi
          _ = visibilityReplace δ k i := by
            simp only [visibilityReplace, hδ, ite_false]
    · by_cases hδ : finitePart δ < k
      · simp only [visibilityReplace, hγ, hδ, ite_false, ite_true, ordinalReplace]
        have hLimitLe : limitPart γ ≤ limitPart δ := limitPart_mono hγδ
        have hLimitNe : limitPart γ ≠ limitPart δ := by
          intro hEq
          have hFiniteLe : finitePart γ ≤ finitePart δ := by
            have hDecomp : limitPart γ + (finitePart γ : Ordinal) ≤
                limitPart γ + (finitePart δ : Ordinal) := by
              calc
                limitPart γ + (finitePart γ : Ordinal) = γ := decomposition γ
                _ ≤ δ := hγδ
                _ = limitPart δ + (finitePart δ : Ordinal) := (decomposition δ).symm
                _ = limitPart γ + (finitePart δ : Ordinal) := by rw [hEq]
            exact_mod_cast (add_le_add_iff_left (limitPart γ)).mp hDecomp
          exact hγ (lt_of_le_of_lt hFiniteLe hδ)
        have hLimitLt : limitPart γ < limitPart δ :=
          lt_of_le_of_ne hLimitLe hLimitNe
        have hBlockSep : limitPart γ + Ordinal.omega0 ≤ limitPart δ :=
          add_omega0_le_of_nonsucc (isNonSuccessor_limitPart δ) hLimitLt
        have hGammaLtBlock : γ < limitPart γ + Ordinal.omega0 := by
          calc
            γ = limitPart γ + (finitePart γ : Ordinal) := (decomposition γ).symm
            _ < limitPart γ + Ordinal.omega0 :=
              (add_lt_add_iff_left (limitPart γ)).2
                (Ordinal.natCast_lt_omega0 (finitePart γ))
        exact hGammaLtBlock.le.trans (hBlockSep.trans le_self_add)
      · simp only [visibilityReplace, hγ, hδ, ite_false]
        exact hγδ
  intro x y hxy
  match x, y with
  | ⊥, _ => exact bot_le
  | some ⊤, ⊥ =>
      exact (not_le_of_gt (WithBot.bot_lt_coe (⊤ : WithTop Ordinal)) hxy).elim
  | some ⊤, some ⊤ => exact le_rfl
  | some ⊤, some (some δ) =>
      exact (not_le_of_gt (WithBot.coe_lt_coe.mpr (WithTop.coe_lt_top δ)) hxy).elim
  | some (some γ), ⊥ =>
      exact (not_le_of_gt (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot γ)) hxy).elim
  | some (some γ), some ⊤ => exact le_top
  | some (some γ), some (some δ) =>
      exact WithBot.coe_le_coe.mpr <| WithTop.coe_le_coe.mpr <| hOrd <|
        WithTop.coe_le_coe.mp <| WithBot.coe_le_coe.mp hxy

/-- Greatest prescribed output at an input below `x`. -/
def finiteLowerEnvelope
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) (x : ExtOrd) : ExtOrd :=
  s.sup fun y => if y ≤ x then table y else ⊥

theorem finiteLowerEnvelope_mono
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) :
    Monotone (finiteLowerEnvelope s table) := by
  intro x y hxy
  apply Finset.sup_le
  intro a ha
  by_cases hax : a ≤ x
  · have hay : a ≤ y := hax.trans hxy
    have hterm := Finset.le_sup
      (s := s) (f := fun z => if z ≤ y then table z else ⊥) ha
    simpa only [finiteLowerEnvelope, hax, hay, ite_true] using hterm
  · simp only [finiteLowerEnvelope, hax, ite_false]
    exact bot_le

theorem finiteLowerEnvelope_bot
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd)
    (hBot : ∀ y ∈ s, y = ⊥ → table y = ⊥) :
    finiteLowerEnvelope s table ⊥ = ⊥ := by
  apply le_antisymm
  · apply Finset.sup_le
    intro y hy
    by_cases hyBot : y ≤ (⊥ : ExtOrd)
    · have hyEq : y = ⊥ := le_bot_iff.mp hyBot
      simp only [hyBot, ite_true, hBot y hy hyEq]
      exact le_rfl
    · simp only [hyBot, ite_false]
      exact le_rfl
  · exact bot_le

theorem finiteLowerEnvelope_source
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd)
    (hMono : ∀ a ∈ s, ∀ b ∈ s, a ≤ b → table a ≤ table b)
    {x : ExtOrd} (hx : x ∈ s) :
    finiteLowerEnvelope s table x = table x := by
  apply le_antisymm
  · apply Finset.sup_le
    intro y hy
    by_cases hyx : y ≤ x
    · simpa only [finiteLowerEnvelope, hyx, ite_true] using hMono y hy x hx hyx
    · simp only [hyx, ite_false]
      exact bot_le
  · have hterm := Finset.le_sup
      (s := s) (f := fun y => if y ≤ x then table y else ⊥) hx
    simpa only [finiteLowerEnvelope, le_refl, ite_true] using hterm

/-- **The bottom-aware orbit law**: at an active table point, either the value is `⊥`, or its
replacement is in the domain with the commuted value. -/
def FiniteShifterWeakOrbit
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) (g : ℕ → ExtOrd) : Prop :=
  ∀ x ∈ s, ∀ k i, i ≤ k → table x ≤ g k →
    table x = ⊥ ∨
      (extVisibilityReplace x k i ∈ s ∧
        table (extVisibilityReplace x k i) = extVisibilityReplace (table x) k i)

/-- Every active point visible below a replaced input is controlled from
an old point below the original input.  This is the exact block-gap repair. -/
def FiniteShifterBlockBridge
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) (g : ℕ → ExtOrd) : Prop :=
  ∀ x k, finiteLowerEnvelope s table x ≤ g k →
    ∀ i, i ≤ k → ∀ z ∈ s,
      z ≤ extVisibilityReplace x k i →
        table z = ⊥ ∨
          ∃ y ∈ s, y ≤ x ∧
            table z ≤ extVisibilityReplace (table y) k i

theorem finiteLowerEnvelope_visibility_le
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) (g : ℕ → ExtOrd)
    (hOrbit : FiniteShifterWeakOrbit s table g)
    (x : ExtOrd) (k i : ℕ) (hi : i ≤ k)
    (hActive : finiteLowerEnvelope s table x ≤ g k) :
    extVisibilityReplace (finiteLowerEnvelope s table x) k i ≤
      finiteLowerEnvelope s table (extVisibilityReplace x k i) := by
  unfold finiteLowerEnvelope
  rw [Finset.apply_sup_eq_sup_comp_of_linearOrder
    (fun z : ExtOrd => extVisibilityReplace z k i)
    (extVisibilityReplace_mono k i hi) rfl]
  apply Finset.sup_le
  intro y hy
  by_cases hyx : y ≤ x
  · have hfy : table y ≤ finiteLowerEnvelope s table x := by
      have hterm := Finset.le_sup
        (s := s) (f := fun z => if z ≤ x then table z else ⊥) hy
      simpa only [finiteLowerEnvelope, hyx, ite_true] using hterm
    simp only [Function.comp_apply, hyx, ite_true]
    change extVisibilityReplace (table y) k i ≤
      s.sup (fun z => if z ≤ extVisibilityReplace x k i then table z else ⊥)
    rcases hOrbit y hy k i hi (hfy.trans hActive) with hbot | ⟨hmem, hcomm⟩
    · rw [hbot, extVisibilityReplace_bot]
      exact bot_le
    · have hinput : extVisibilityReplace y k i ≤ extVisibilityReplace x k i :=
        extVisibilityReplace_mono k i hi hyx
      have hterm := Finset.le_sup
        (s := s)
        (f := fun z => if z ≤ extVisibilityReplace x k i then table z else ⊥) hmem
      rw [← hcomm]
      simpa only [hinput, ite_true] using hterm
  · simp only [Function.comp_apply, hyx, ite_false]
    exact bot_le

theorem finiteLowerEnvelope_le_visibility
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) (g : ℕ → ExtOrd)
    (hBridge : FiniteShifterBlockBridge s table g)
    (x : ExtOrd) (k i : ℕ) (hi : i ≤ k)
    (hActive : finiteLowerEnvelope s table x ≤ g k) :
    finiteLowerEnvelope s table (extVisibilityReplace x k i) ≤
      extVisibilityReplace (finiteLowerEnvelope s table x) k i := by
  unfold finiteLowerEnvelope
  apply Finset.sup_le
  intro z hz
  by_cases hzNew : z ≤ extVisibilityReplace x k i
  · rcases hBridge x k hActive i hi z hz hzNew with
      hzBot | ⟨y, hy, hyx, hzy⟩
    · simp only [hzNew, ite_true, hzBot]
      exact bot_le
    · have hterm := Finset.le_sup
        (s := s) (f := fun w => if w ≤ x then table w else ⊥) hy
      have hfy : table y ≤ s.sup (fun w => if w ≤ x then table w else ⊥) := by
        simpa only [hyx, ite_true] using hterm
      simp only [hzNew, ite_true]
      exact hzy.trans (extVisibilityReplace_mono k i hi hfy)
  · simp only [hzNew, ite_false]
    exact bot_le

/-- **The envelope commutes with replacement at active inputs**, from the weak orbit law and
the bridge. -/
theorem finiteLowerEnvelope_visibility_eq
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd) (g : ℕ → ExtOrd)
    (hOrbit : FiniteShifterWeakOrbit s table g)
    (hBridge : FiniteShifterBlockBridge s table g)
    (x : ExtOrd) (k i : ℕ) (hi : i ≤ k)
    (hActive : finiteLowerEnvelope s table x ≤ g k) :
    finiteLowerEnvelope s table (extVisibilityReplace x k i) =
      extVisibilityReplace (finiteLowerEnvelope s table x) k i := by
  apply le_antisymm
  · exact finiteLowerEnvelope_le_visibility s table g hBridge x k i hi hActive
  · exact finiteLowerEnvelope_visibility_le s table g hOrbit x k i hi hActive

/-- The canonical suppressor vanishes above every grade. -/
theorem finiteTargetSuppressor_eq_bot_of_lt
    {D : Type*} [Finite D] (grade : D → ℕ) (target : D → ExtOrd) {K k : ℕ}
    (hK : ∀ d, grade d ≤ K) (hk : K < k) : finiteTargetSuppressor grade target k = ⊥ := by
  let := Fintype.ofFinite D
  apply le_bot_iff.mp
  apply Finset.sup_le
  intro d _
  rw [ite_eq_right (by have := hK d; omega)]

/-- **Only the thresholds up to the maximal grade need solving**: for the canonical suppressor,
the weak orbit law at thresholds `≤ K` gives it at every threshold, the rest closing through the
bottom alternative. -/
theorem FiniteShifterWeakOrbit.of_bounded
    {D : Type*} [Finite D] (grade : D → ℕ) (target : D → ExtOrd) {K : ℕ}
    (hK : ∀ d, grade d ≤ K)
    (s : Finset ExtOrd) (table : ExtOrd → ExtOrd)
    (hbounded : ∀ x ∈ s, ∀ k i, k ≤ K → i ≤ k → table x ≤ finiteTargetSuppressor grade target k →
      table x = ⊥ ∨
        (extVisibilityReplace x k i ∈ s ∧
          table (extVisibilityReplace x k i) = extVisibilityReplace (table x) k i)) :
    FiniteShifterWeakOrbit s table (finiteTargetSuppressor grade target) := by
  intro x hx k i hi hActive
  by_cases hk : k ≤ K
  · exact hbounded x hx k i hk hi hActive
  · left
    rw [finiteTargetSuppressor_eq_bot_of_lt grade target hK (Nat.lt_of_not_ge hk)] at hActive
    exact le_bot_iff.mp hActive

/-- **A finite certificate for a faithful transformation.**  It has no global range-normalization
field: the orbit law is bottom-aware, and the bridge is the only condition on inputs outside the
domain. -/
structure FiniteBlockBridgeCertificate
    {D : Type*} [Finite D]
    (grade : D → ℕ) (source target : D → ExtOrd) where
  tableDomain : Finset ExtOrd
  table : ExtOrd → ExtOrd
  bottom : ∀ y ∈ tableDomain, y = ⊥ → table y = ⊥
  monotone : ∀ a ∈ tableDomain, ∀ b ∈ tableDomain,
    a ≤ b → table a ≤ table b
  orbit : FiniteShifterWeakOrbit tableDomain table
    (finiteTargetSuppressor grade target)
  bridge : FiniteShifterBlockBridge tableDomain table
    (finiteTargetSuppressor grade target)
  source_mem : ∀ d, source d ∈ tableDomain
  realizes : ∀ d, target d = min (table (source d))
    (finiteTargetSuppressor grade target (grade d))

/-- **The cashout**: a certificate for an orderly target is a faithful transformation, witnessed
by the canonical suppressor and the lower envelope of the table. -/
theorem FiniteBlockBridgeCertificate.transformsTo
    {D : Type*} [Finite D]
    {grade : D → ℕ} {source target : D → ExtOrd}
    (C : FiniteBlockBridgeCertificate grade source target)
    (hTarget : IsOrderly grade target) :
    TransformsTo grade source target := by
  refine ⟨finiteTargetSuppressor grade target,
    finiteLowerEnvelope C.tableDomain C.table,
    finiteTargetSuppressor_antitone grade target,
    finiteTargetSuppressor_selfVis grade target hTarget,
    finiteLowerEnvelope_bot C.tableDomain C.table C.bottom,
    finiteLowerEnvelope_mono C.tableDomain C.table, ?_, ?_⟩
  · intro x k hActive i hi
    exact finiteLowerEnvelope_visibility_eq
      C.tableDomain C.table (finiteTargetSuppressor grade target)
      C.orbit C.bridge x k i hi hActive
  · intro d
    rw [finiteLowerEnvelope_source C.tableDomain C.table C.monotone (C.source_mem d)]
    exact C.realizes d

end

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CountedEncoding
section _Consolidated_003

/-! # The counted encoding on keyed values, and transport of finite certificates

The counted encoding `encT l S` (the counted code `code l S` of `Knight/CountedRecoding.lean`,
extended to every label by counting the keys of `S` at or below the label's key) is **strictly
monotone on keyed values** — `⊥`, `⊤`, and the ordinals whose key is a key of `S`, which include
every value of `S` and every replacement image of one at a threshold `≤ l` — preserves minima and
finite suprema there, and commutes with replacement at every threshold `≤ l`
(`encT_evr_of_le`).  Consequently a finite block-bridge certificate
(`Knight/FiniteBlockBridge.lean`)
for a target with a keyed table **transports field by field** to a certificate for the encoded
target (`FiniteBlockBridgeCertificate.encode`), so the coded locality holds whenever the uncoded
one has a keyed certificate (`transformsTo_encode`), with no normalization hypothesis.  The
collapses seen on foreign-keyed junk values (e.g. `ω·4` over `{ω·3 + 1}`) are exactly what
keyedness excludes.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Replacement below a self-visible bound -/

/-! ## The encoding on keyed values -/

section Keyed

variable (l : ℕ) (S : Finset Ordinal.{0})

/-- The counted code of an ordinal, on all ordinals (`code l S` of
`Knight/CountedRecoding.lean`). -/
noncomputable def encOrdK (v : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * (blockOf l S v : ℕ) + (min (finitePart v) l : ℕ)

theorem encOrdK_eq_code (v : Ordinal.{0}) : encOrdK l S v = code l S v := rfl

/-- The counted encoding on labels: `⊥`, `⊤` fixed, ordinals coded. -/
noncomputable def encT : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some α) => ofOrd (encOrdK l S α)

theorem encT_bot : encT l S ⊥ = ⊥ := rfl
theorem encT_top : encT l S ⊤ = ⊤ := rfl
theorem encT_ofOrd (α : Ordinal.{0}) : encT l S (ofOrd α) = ofOrd (encOrdK l S α) := rfl

/-- **Keyed values**: `⊥`, `⊤`, and ordinals whose key is a key of `S`. -/
def Keyed (x : ExtOrd) : Prop := x = ⊥ ∨ x = ⊤ ∨ ∃ α, x = ofOrd α ∧ keyOrd l α ∈ keys l S

theorem keyed_bot : Keyed l S ⊥ := Or.inl rfl
theorem keyed_top : Keyed l S ⊤ := Or.inr (Or.inl rfl)
theorem keyed_of_mem {v : Ordinal.{0}} (hv : v ∈ S) : Keyed l S (ofOrd v) :=
  Or.inr (Or.inr ⟨v, rfl, keyOrd_mem_keys l S hv⟩)

/-- Replacement at a threshold `≤ l` preserves the key. -/
theorem keyOrd_visibilityReplace {k : ℕ} (hk : k ≤ l) (α : Ordinal.{0}) {i : ℕ} (hi : i ≤ k) :
    keyOrd l (visibilityReplace α k i) = keyOrd l α := by
  unfold visibilityReplace
  split_ifs with hfp
  · unfold ordinalReplace keyOrd
    rw [finitePart_limitPart_add_nat, limitPart_limitPart_add_nat, ite_eq_left (by omega),
      ite_eq_left (by omega)]
  · rfl

/-- Replacement images of keyed values at thresholds `≤ l` are keyed. -/
theorem keyed_evr {k : ℕ} (hk : k ≤ l) {x : ExtOrd} (hx : Keyed l S x) {i : ℕ} (hi : i ≤ k) :
    Keyed l S (extVisibilityReplace x k i) := by
  rcases hx with rfl | rfl | ⟨α, rfl, hα⟩
  · exact keyed_bot l S
  · exact keyed_top l S
  · rw [extVisibilityReplace_ofOrd]
    exact Or.inr (Or.inr ⟨_, rfl, by rw [keyOrd_visibilityReplace l hk α hi]; exact hα⟩)

theorem keyed_min {x y : ExtOrd} (hx : Keyed l S x) (hy : Keyed l S y) : Keyed l S (min x y) := by
  rcases le_total x y with h | h
  · rw [min_eq_left h]; exact hx
  · rw [min_eq_right h]; exact hy

/-- **The encoder's clause 5 at thresholds `≤ l`**, on all values. -/
theorem encOrdK_evr_of_le {k : ℕ} (hk : k ≤ l) (α : Ordinal.{0}) {i : ℕ} (hi : i ≤ k) :
    encOrdK l S (visibilityReplace α k i) = visibilityReplace (encOrdK l S α) k i := by
  unfold encOrdK
  have hkey := keyOrd_visibilityReplace l hk α hi
  unfold blockOf
  rw [hkey]
  unfold visibilityReplace
  by_cases hfp : finitePart α < k
  · rw [ite_eq_left hfp]
    unfold ordinalReplace
    rw [finitePart_limitPart_add_nat, finitePart_mul_add, ite_eq_left (by omega), limitPart_mul_add,
      min_eq_left (by omega : i ≤ l)]
  · rw [ite_eq_right hfp, finitePart_mul_add, ite_eq_right (by
      intro h
      have := min_le_left (finitePart α) l
      omega)]

theorem encT_evr_of_le {k : ℕ} (hk : k ≤ l) (x : ExtOrd) {i : ℕ} (hi : i ≤ k) :
    encT l S (extVisibilityReplace x k i) = extVisibilityReplace (encT l S x) k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rfl
  · rfl
  · rw [extVisibilityReplace_ofOrd, encT_ofOrd, encT_ofOrd, extVisibilityReplace_ofOrd,
      encOrdK_evr_of_le l S hk α hi]

theorem keyOrd_mono_of_le {v v' : Ordinal.{0}} (h : v ≤ v') : keyOrd l v ≤ keyOrd l v' := by
  unfold keyOrd
  split_ifs with h1 h2 h2
  · exact limitPart_mono h
  · exact (limitPart_le v).trans h
  · rcases lt_or_ge (limitPart v) (limitPart v') with hlt | hge
    · rw [← limitPart_add_finitePart v]
      exact limitPart_add_nat_le_of_lt hlt _
    · have heq : limitPart v = limitPart v' := le_antisymm (limitPart_mono h) hge
      have := finitePart_le_of_le_of_limitPart_eq h heq
      omega
  · exact h

/-- **Strict monotonicity of the encoding on keyed ordinals.** -/
theorem encOrdK_lt_keyed {v v' : Ordinal.{0}} (hv : keyOrd l v ∈ keys l S)
    (hv' : keyOrd l v' ∈ keys l S) (h : v < v') : encOrdK l S v < encOrdK l S v' := by
  unfold encOrdK
  have hb : blockOf l S v ≤ blockOf l S v' := blockOfKey_mono l S (keyOrd_mono_of_le l h.le)
  rcases Nat.lt_or_ge (blockOf l S v) (blockOf l S v') with hlt | hge
  · calc Ordinal.omega0 * (blockOf l S v : ℕ) + (min (finitePart v) l : ℕ)
        < Ordinal.omega0 * (blockOf l S v : ℕ) + Ordinal.omega0 :=
          (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 _)
      _ = Ordinal.omega0 * ((blockOf l S v + 1 : ℕ) : Ordinal) := by
          rw [Nat.cast_succ, mul_add, mul_one]
      _ ≤ Ordinal.omega0 * (blockOf l S v' : ℕ) := by gcongr; exact_mod_cast hlt
      _ ≤ _ := le_self_add
  · have heq : blockOf l S v = blockOf l S v' := le_antisymm hb hge
    rw [heq]
    apply (add_lt_add_iff_left _).mpr
    have hk : keyOrd l v = keyOrd l v' := blockOfKey_injOn l S hv hv' heq
    unfold keyOrd at hk
    split_ifs at hk with h1 h2 h2
    · have hfp : finitePart v < finitePart v' := by
        by_contra hc
        exact absurd h (not_lt.mpr (le_of_finitePart_le hk.symm (not_lt.mp hc)))
      exact_mod_cast (show min (finitePart v) l < min (finitePart v') l by omega)
    · exfalso; have := congrArg finitePart hk; rw [finitePart_limitPart] at this; omega
    · exfalso; have := congrArg finitePart hk; rw [finitePart_limitPart] at this; omega
    · exact absurd hk h.ne

theorem encT_lt_keyed {x y : ExtOrd} (hx : Keyed l S x) (hy : Keyed l S y) (h : x < y) :
    encT l S x < encT l S y := by
  rcases hy with rfl | rfl | ⟨v', rfl, hv'⟩
  · exact absurd h not_lt_bot
  · rcases hx with rfl | rfl | ⟨v, rfl, hv⟩
    · rw [encT_bot, encT_top]; exact bot_lt_top
    · exact absurd h (lt_irrefl _)
    · rw [encT_ofOrd, encT_top]; exact ofOrd_lt_top _
  · rcases hx with rfl | rfl | ⟨v, rfl, hv⟩
    · rw [encT_bot, encT_ofOrd]; exact bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
    · exact absurd h (not_lt.mpr le_top)
    · rw [encT_ofOrd, encT_ofOrd]
      have hvv' : v < v' := by
        by_contra hc; exact absurd h (not_lt.mpr (ofOrd_le_ofOrd.mpr (not_lt.mp hc)))
      exact WithBot.coe_lt_coe.mpr (WithTop.coe_lt_coe.mpr (encOrdK_lt_keyed l S hv hv' hvv'))

theorem encT_le_keyed {x y : ExtOrd} (hx : Keyed l S x) (hy : Keyed l S y) (h : x ≤ y) :
    encT l S x ≤ encT l S y := by
  rcases h.lt_or_eq with hlt | rfl
  · exact (encT_lt_keyed l S hx hy hlt).le
  · exact le_rfl

theorem encT_le_iff_keyed {x y : ExtOrd} (hx : Keyed l S x) (hy : Keyed l S y) :
    encT l S x ≤ encT l S y ↔ x ≤ y := by
  refine ⟨fun h => ?_, encT_le_keyed l S hx hy⟩
  by_contra hc
  exact absurd h (not_le.mpr (encT_lt_keyed l S hy hx (not_le.mp hc)))

theorem encT_min_keyed {x y : ExtOrd} (hx : Keyed l S x) (hy : Keyed l S y) :
    encT l S (min x y) = min (encT l S x) (encT l S y) := by
  rcases le_total x y with h | h
  · rw [min_eq_left h, min_eq_left (encT_le_keyed l S hx hy h)]
  · rw [min_eq_right h, min_eq_right (encT_le_keyed l S hy hx h)]

theorem encT_eq_bot_iff (x : ExtOrd) : encT l S x = ⊥ ↔ x = ⊥ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · simp [encT_bot]
  · simp [encT_top]
  · rw [encT_ofOrd]; simp

/-- The encoding of a finite supremum of keyed values is the supremum of the encodings. -/
theorem encT_finsetSup {ι : Type*} (s : Finset ι) (f : ι → ExtOrd) (hf : ∀ i ∈ s, Keyed l S (f i)) :
    encT l S (s.sup f) = s.sup fun i => encT l S (f i) := by
  classical
  rcases Finset.eq_empty_or_nonempty s with rfl | hne
  · simp [encT_bot]
  · obtain ⟨i₀, hi₀, hsup⟩ := Finset.exists_mem_eq_sup s hne f
    apply le_antisymm
    · rw [hsup]; exact Finset.le_sup (f := fun i => encT l S (f i)) hi₀
    · apply Finset.sup_le
      intro i hi
      exact encT_le_keyed l S (hf i hi) (hsup ▸ hf i₀ hi₀) (hsup ▸ Finset.le_sup (f := f) hi)

end Keyed

/-! ## Transport of certificates -/

section Transport

variable (l : ℕ) (S : Finset Ordinal.{0}) {D : Type*} [Finite D] (grade : D → ℕ)
  (source target : D → ExtOrd)

theorem finiteTargetSuppressor_eq (k : ℕ) :
    finiteTargetSuppressor grade target k =
      (@Finset.univ D (Fintype.ofFinite D)).sup fun d => if k ≤ grade d then target d else ⊥ := rfl

/-- The canonical suppressor of the encoded target is the encoded canonical suppressor. -/
theorem finiteTargetSuppressor_encode (ht : ∀ d, Keyed l S (target d)) (k : ℕ) :
    finiteTargetSuppressor grade (fun d => encT l S (target d)) k =
      encT l S (finiteTargetSuppressor grade target k) := by
  classical
  rw [finiteTargetSuppressor_eq, finiteTargetSuppressor_eq]
  rw [encT_finsetSup l S _ _ (fun d _ => by
    split_ifs
    · exact ht d
    · exact keyed_bot l S)]
  congr 1
  funext d
  split_ifs <;> rfl

theorem finiteTargetSuppressor_keyed (ht : ∀ d, Keyed l S (target d)) (k : ℕ) :
    Keyed l S (finiteTargetSuppressor grade target k) := by
  classical
  rw [finiteTargetSuppressor_eq]
  rcases Finset.eq_empty_or_nonempty (@Finset.univ D (Fintype.ofFinite D)) with he | hne
  · rw [he]; exact keyed_bot l S
  · obtain ⟨d, -, hsup⟩ := Finset.exists_mem_eq_sup _ hne
      fun d => if k ≤ grade d then target d else ⊥
    rw [hsup]
    split_ifs
    · exact ht d
    · exact keyed_bot l S

/-- The encoded lower envelope is the lower envelope of the encoded table. -/
theorem finiteLowerEnvelope_encode (s : Finset ExtOrd) (table : ExtOrd → ExtOrd)
    (hs : ∀ y ∈ s, Keyed l S (table y)) (x : ExtOrd) :
    finiteLowerEnvelope s (fun y => encT l S (table y)) x =
      encT l S (finiteLowerEnvelope s table x) := by
  unfold finiteLowerEnvelope
  rw [encT_finsetSup l S s _ (fun y hy => by
    split_ifs
    · exact hs y hy
    · exact keyed_bot l S)]
  congr 1
  funext y
  split_ifs <;> rfl

variable {l S grade source target}

/-- **Transport of a keyed certificate along the counted encoding**, with the coding grade at
least every grade. -/
noncomputable def FiniteBlockBridgeCertificate.encode
    (C : FiniteBlockBridgeCertificate grade source target)
    (hl : ∀ d, grade d ≤ l) (ht : ∀ d, Keyed l S (target d))
    (hkeyed : ∀ y ∈ C.tableDomain, Keyed l S (C.table y)) :
    FiniteBlockBridgeCertificate grade source (fun d => encT l S (target d)) where
  tableDomain := C.tableDomain
  table := fun y => encT l S (C.table y)
  bottom := fun y hy hb => by rw [C.bottom y hy hb, encT_bot]
  monotone := fun a ha b hb hab =>
    encT_le_keyed l S (hkeyed a ha) (hkeyed b hb) (C.monotone a ha b hb hab)
  orbit := by
    intro x hx k i hi hact
    rw [finiteTargetSuppressor_encode l S grade target ht,
      encT_le_iff_keyed l S (hkeyed x hx)
        (finiteTargetSuppressor_keyed l S grade target ht k)] at hact
    dsimp only
    rcases C.orbit x hx k i hi hact with hbot | ⟨hmem, hcomm⟩
    · left; rw [hbot, encT_bot]
    · -- the threshold is at most `l`: above every grade the suppressor is `⊥`, forcing `⊥`
      by_cases hk : k ≤ l
      · right
        exact ⟨hmem, by rw [hcomm, encT_evr_of_le l S hk _ hi]⟩
      · left
        have := finiteTargetSuppressor_eq_bot_of_lt grade target hl (Nat.lt_of_not_ge hk)
        rw [this] at hact
        rw [le_bot_iff.mp hact, encT_bot]
  bridge := by
    intro x k hact i hi z hz hzx
    rw [finiteLowerEnvelope_encode l S C.tableDomain C.table hkeyed,
      finiteTargetSuppressor_encode l S grade target ht] at hact
    -- the envelope is keyed: a supremum of keyed values
    have henv : Keyed l S (finiteLowerEnvelope C.tableDomain C.table x) := by
      classical
      unfold finiteLowerEnvelope
      rcases Finset.eq_empty_or_nonempty C.tableDomain with he | hne
      · rw [he]; exact keyed_bot l S
      · obtain ⟨y, hy, hsup⟩ := Finset.exists_mem_eq_sup _ hne
          fun y => if y ≤ x then C.table y else ⊥
        rw [hsup]
        split_ifs
        · exact hkeyed y hy
        · exact keyed_bot l S
    rw [encT_le_iff_keyed l S henv (finiteTargetSuppressor_keyed l S grade target ht k)] at hact
    dsimp only
    rcases C.bridge x k hact i hi z hz hzx with hbot | ⟨y, hy, hyx, hzy⟩
    · left; rw [hbot, encT_bot]
    · right
      refine ⟨y, hy, hyx, ?_⟩
      by_cases hk : k ≤ l
      · rw [← encT_evr_of_le l S hk _ hi]
        exact encT_le_keyed l S (hkeyed z hz) (keyed_evr l S hk (hkeyed y hy) hi) hzy
      · -- above every grade the suppressor is `⊥`, so the envelope, hence the table at `z`, is `⊥`
        have := finiteTargetSuppressor_eq_bot_of_lt grade target hl (Nat.lt_of_not_ge hk)
        rw [this] at hact
        have hz0 : C.table z = ⊥ := by
          have h1 : C.table z ≤ finiteLowerEnvelope C.tableDomain C.table x := by
            -- `z ≤ x ⊔⁺ₖ i` does not give `z ≤ x`; use the bridge's own conclusion instead
            calc C.table z ≤ extVisibilityReplace (C.table y) k i := hzy
              _ = ⊥ := by
                have hy0 : C.table y ≤ finiteLowerEnvelope C.tableDomain C.table x := by
                  have hterm := Finset.le_sup (s := C.tableDomain)
                    (f := fun w => if w ≤ x then C.table w else ⊥) hy
                  simpa only [finiteLowerEnvelope, hyx, ite_true] using hterm
                rw [le_bot_iff.mp (hy0.trans hact), extVisibilityReplace_bot]
              _ ≤ _ := bot_le
          exact le_bot_iff.mp (h1.trans hact)
        rw [hz0, encT_bot]; exact bot_le
  source_mem := C.source_mem
  realizes := fun d => by
    rw [finiteTargetSuppressor_encode l S grade target ht, ← encT_min_keyed l S
      (hkeyed _ (C.source_mem d)) (finiteTargetSuppressor_keyed l S grade target ht _),
      ← C.realizes d]

/-- **The coded closure from a keyed certificate**: if the uncoded locality has a keyed finite
certificate and the coded target is orderly, the coded locality holds. -/
theorem transformsTo_encode (C : FiniteBlockBridgeCertificate grade source target)
    (hl : ∀ d, grade d ≤ l) (ht : ∀ d, Keyed l S (target d))
    (hkeyed : ∀ y ∈ C.tableDomain, Keyed l S (C.table y))
    (hord : IsOrderly grade fun d => encT l S (target d)) :
    TransformsTo grade source fun d => encT l S (target d) :=
  (C.encode hl ht hkeyed).transformsTo hord

omit [Finite D] in
/-- Orderliness of the coded target follows from orderliness of the target, since the encoding
commutes with the self-visibility replacement at grades `≤ l`. -/
theorem isOrderly_encode (hl : ∀ d, grade d ≤ l) (hord : IsOrderly grade target) :
    IsOrderly grade fun d => encT l S (target d) := by
  intro d
  show encT l S (target d) = extVisibilityReplace (encT l S (target d)) (grade d) (grade d)
  rw [← encT_evr_of_le l S (hl d) _ le_rfl, ← hord d]

end Transport

open Transform Value ExtOrd

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.FiniteCutoffBound
section _Consolidated_004

/-! # The one-block finite-cut transfer: a lower bound in place of an exact `⊤`

**The observation** (`docs/notes`, 2026-09-05): reduction to a limit stage `α` sends every value at
or above `α` to `⊤` (`truncExt_ofOrd_of_le`).  So to copy a requested `α`-chart inside a model one
block higher, a requested `⊤` needs only a value **at least `α`** — a lower bound, not an actual
`⊤`.  The reference for it is a *proper* value `α + j` (`j` below the comparison grade `N`), whose
visibility replacement at offset `0` is `α`; the requested cell must then satisfy the **capped
inequality**

    min (ν_{N,0}(f (rep)), f cap) ≤ min (f Θ, f cap).

**Compiled here.**

1. `FiniteReferenceData.CutoffBound` — the inequality form of the finite-value correctness
   predicate `FiniteReferenceData.Correct` (`Knight/RowCorrectness.lean`), guarded by the trigger.
2. `CutoffBound.transport_witness` / `CutoffBound.transport` — **the inequality transports along
   every Def. 2.3.9 witness**, by the same case analysis as the equality (the cap at grade `N`
   absorbs lower suppressions; clause 5 moves the shifter through the replacement when the
   representative's image is under the cap; otherwise both sides collapse to the cap, the middle
   case being impossible).  Monotonicity of the shifter carries the inequality where the equality
   proof used it as an equation.
3. `CutoffBound.readback_top` — **readback as `⊤` after reduction**: at a request with offset `0`
   whose representative carries the proper reference `α + j` (`j < N`, `α` a limit) and whose cap
   is at least `α`, the requested cell's value reduces to `⊤` at `α`.

A legal finite domain enforcing the inequality on an actual respecting labelling is
`Knight/AssembledReferenceContext.lean`.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

variable {D : Type*} {grade : D → ℕ}

/-- **The cutoff lower bound** (finite-cut correctness): at every request, the capped normalized
reference is at most the capped requested value. -/
def FiniteReferenceData.CutoffBound (R : FiniteReferenceData D grade) (f : D → ExtOrd) : Prop :=
  f R.trigger ≠ ⊥ →
    ∀ r ∈ R.requests,
      min (extVisibilityReplace (f (R.rep r.block)) R.N r.offset) (f R.cap) ≤
        min (f r.cell) (f R.cap)

theorem FiniteReferenceData.CutoffBound.congr {R : FiniteReferenceData D grade} {f f' : D → ExtOrd}
    (hc : R.CutoffBound f) (htrig : f R.trigger = f' R.trigger) (hcap : f R.cap = f' R.cap)
    (hreq : ∀ r ∈ R.requests, f r.cell = f' r.cell ∧ f (R.rep r.block) = f' (R.rep r.block)) :
    R.CutoffBound f' := by
  intro ht' r hr
  have := hc (htrig ▸ ht') r hr
  rw [(hreq r hr).1, (hreq r hr).2, hcap] at this
  exact this

/-- **Transport of the cutoff lower bound along a witness.** -/
theorem FiniteReferenceData.CutoffBound.transport_witness {R : FiniteReferenceData D grade}
    {f : D → ExtOrd} (W : TransformWitness) (hc : R.CutoffBound f) :
    R.CutoffBound (W.apply grade f) := by
  obtain ⟨g, σ, hanti, hsv, hbot, hmono, h5⟩ := W
  have hq : ∀ d, (TransformWitness.apply ⟨g, σ, hanti, hsv, hbot, hmono, h5⟩ grade f) d =
      min (σ (f d)) (g (grade d)) := fun _ => rfl
  intro ht' r hr
  have ht : f R.trigger ≠ ⊥ := by
    intro h0
    apply ht'
    rw [hq, h0, hbot]
    exact min_eq_left bot_le
  have hc' := hc ht r hr
  have hgΘ : g R.N ≤ g (grade r.cell) := suppressor_le_of_grade_le hanti (R.req_grade_le r hr)
  have hgρ : g R.N ≤ g (grade (R.rep r.block)) :=
    suppressor_le_of_grade_le hanti (R.rep_grade_le r hr)
  have hgcap : g (grade R.cap) = g R.N := by rw [R.cap_grade]
  have hsvN : extVisibilityReplace (g R.N) R.N R.N = g R.N := (hsv R.N).symm
  rw [hq r.cell, hq R.cap, hq (R.rep r.block), hgcap]
  -- the right-hand side: the cap absorbs `g (grade Θ)`
  have eR : min (min (σ (f r.cell)) (g (grade r.cell))) (min (σ (f R.cap)) (g R.N)) =
      min (σ (min (f r.cell) (f R.cap))) (g R.N) := by
    rw [monotone_min_apply hmono, min_min_min_comm, min_eq_right hgΘ]
  -- the source inequality, pushed through the monotone shifter
  have hσ : min (σ (extVisibilityReplace (f (R.rep r.block)) R.N r.offset))
      (min (σ (f R.cap)) (g R.N))
      ≤ min (σ (min (f r.cell) (f R.cap))) (g R.N) := by
    have := hmono hc'
    rw [monotone_min_apply hmono] at this
    calc min (σ (extVisibilityReplace (f (R.rep r.block)) R.N r.offset)) (min (σ (f R.cap)) (g R.N))
        = min (min (σ (extVisibilityReplace (f (R.rep r.block)) R.N r.offset)) (σ (f R.cap)))
          (g R.N) := by
          rw [min_assoc]
      _ ≤ _ := min_le_min this le_rfl
  rw [eR]
  refine le_trans ?_ hσ
  -- the shifter moves through the replacement, or both collapse to the cap
  by_cases hA : σ (f (R.rep r.block)) ≤ g R.N
  · rw [min_eq_left (hA.trans hgρ), ← h5 _ R.N hA _ (R.offset_lt r hr).le]
  · push Not at hA
    have hρ' : g R.N ≤ min (σ (f (R.rep r.block))) (g (grade (R.rep r.block))) :=
      le_min hA.le hgρ
    have hR : g R.N ≤ extVisibilityReplace
        (min (σ (f (R.rep r.block))) (g (grade (R.rep r.block)))) R.N r.offset :=
      le_extVisibilityReplace_of_selfVis_le hsvN hρ'
    rw [min_eq_right ((min_le_right _ _).trans hR)]
    by_cases hB : g R.N ≤ σ (extVisibilityReplace (f (R.rep r.block)) R.N r.offset)
    · exact le_min ((min_le_right _ _).trans hB) le_rfl
    · exfalso
      push Not at hB
      have hne : extVisibilityReplace (f (R.rep r.block)) R.N r.offset ≠ f (R.rep r.block) :=
        fun he => absurd (he ▸ hB) (not_lt.mpr hA.le)
      obtain ⟨β, hβ, hfp⟩ := exists_of_extVisibilityReplace_ne hne
      have h5' := h5 _ R.N hB.le (finitePart β) hfp.le
      have hle := extVisibilityReplace_le_of_le_selfVis hfp.le hsvN hB.le
      rw [hβ] at h5' hle hA
      rw [extVisibilityReplace_extVisibilityReplace_finitePart hfp (R.offset_lt r hr)] at h5'
      rw [← h5'] at hle
      exact absurd hle (not_le.mpr hA)

/-- The relation form: the cutoff lower bound is preserved by `⇒`. -/
theorem FiniteReferenceData.CutoffBound.transport {R : FiniteReferenceData D grade}
    {f f' : D → ExtOrd} (h : TransformsTo grade f f') (hc : R.CutoffBound f) :
    R.CutoffBound f' := by
  obtain ⟨g, σ, hanti, hsv, hbot, hmono, h5, hq⟩ := h
  have := hc.transport_witness ⟨g, σ, hanti, hsv, hbot, hmono, h5⟩
  exact this.congr (hq _).symm (hq _).symm fun r _ => ⟨(hq _).symm, (hq _).symm⟩

/-- The equality form implies the inequality form. -/
theorem FiniteReferenceData.Correct.cutoffBound {R : FiniteReferenceData D grade} {f : D → ExtOrd}
    (hc : R.Correct f) : R.CutoffBound f := fun ht r hr => (hc ht r hr).ge

/-! ## Readback as `⊤` after reduction -/

/-- **Readback**: at a request with offset `0` whose representative carries the proper reference
`α + j` (`j < N`, `α` a limit) and whose cap is at least `α`, the requested value reduces to `⊤`
at `α`. -/
theorem FiniteReferenceData.CutoffBound.readback_top {R : FiniteReferenceData D grade}
    {f : D → ExtOrd} (hc : R.CutoffBound f) (ht : f R.trigger ≠ ⊥) {r : FiniteRequest D}
    (hr : r ∈ R.requests) (h0 : r.offset = 0) {α : Ordinal.{0}} (hα : limitPart α = α) {j : ℕ}
    (hj : j < R.N) (href : f (R.rep r.block) = ofOrd (α + j)) (hcap : ofOrd α ≤ f R.cap) :
    truncExt α (f r.cell) = ⊤ := by
  have h := hc ht r hr
  rw [h0, href] at h
  -- the normalized reference is `α`
  have hν : extVisibilityReplace (ofOrd (α + j)) R.N 0 = ofOrd α := by
    rw [extVisibilityReplace_ofOrd, visibilityReplace,
      ite_eq_left (by rw [← hα, finitePart_limitPart_add_nat]; exact hj)]
    unfold ordinalReplace
    rw [← hα, limitPart_limitPart_add_nat, Nat.cast_zero, add_zero, hα]
  rw [hν, min_eq_left hcap] at h
  have hΘ : ofOrd α ≤ f r.cell := h.trans (min_le_left _ _)
  rcases ExtOrd.cases (f r.cell) with hb | htop | ⟨β, hβ⟩
  · rw [hb] at hΘ; exact absurd hΘ (not_ofOrd_le_bot α)
  · rw [htop, truncExt_top]
  · rw [hβ] at hΘ ⊢
    exact truncExt_ofOrd_of_le (ofOrd_le_ofOrd.mp hΘ)

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.FiniteFloorCompletion
section _Consolidated_005

/-! # Finite floor completion for the block-bridge kernel

Port of the sibling's finite floor-completion lemmas (its `PaperFiniteBlockFloorDomain`,
`PaperFiniteBlockFloorCompletion`, `PaperFiniteFullStripBridge`,
`PaperFiniteBottomAwareFloorBridge`)
to V-C's kernel `Knight/FiniteBlockBridge.lean` — the lemmas only, not the sibling's stack
architecture.

* `blockFloor` — the limit part of an ordinal label (`⊥`, `⊤` fixed); `stripDomain K s` — a
  finite inventory completed by the full strips `⌊x⌋ + i`, `i ≤ K`, of its blocks: closed under
  every replacement at thresholds `≤ K` (`stripDomain_closed`), containing every floor.
* `roundUp s` — raise an unrepresented initial part of a block to the block's least represented
  input: monotone, identity on `s`, block-preserving, commuting with bounded replacements when `s`
  is closed (`roundUp_commutes`), and landing in `s` on the strip domain (`roundUp_mem`).
* `exists_source_below_replace` — on a full-strip domain, every domain point visible below a
  replaced input is dominated by the replacement of a domain point below the original input; hence
  the bounded bridge (`fullStrip_bridge`) from monotonicity and bounded commutation.
* `FloorSupport` / `bridge_tail_of_floorSupport` — above the suppressor cutoff only nonbottom
  floor support is needed; a shifter whose `⊥`-fibre is a union of blocks (`bot_of_same_block`, from
  clause 5 at `⊥`) supplies it.
* `floorCompletion` — the assembled table `τ ∘ roundUp s` on `stripDomain K s` has bottom,
  monotonicity, the weak orbit law and the unrestricted bridge, from a bounded, monotone,
  bottom-preserving shifter commuting with all bounded replacements.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Block floors -/

/-- The block floor of a label. -/
noncomputable def blockFloor : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some a) => ofOrd (limitPart a)

@[simp] theorem blockFloor_bot : blockFloor ⊥ = ⊥ := rfl
@[simp] theorem blockFloor_top : blockFloor ⊤ = ⊤ := rfl
@[simp] theorem blockFloor_ofOrd (a : Ordinal.{0}) :
    blockFloor (ofOrd a) = ofOrd (limitPart a) := rfl

theorem blockFloor_le (x : ExtOrd) : blockFloor x ≤ x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact le_rfl
  · exact le_rfl
  · rw [blockFloor_ofOrd, ofOrd_le_ofOrd]; exact limitPart_le a

theorem blockFloor_idem (x : ExtOrd) : blockFloor (blockFloor x) = blockFloor x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rfl
  · rfl
  · rw [blockFloor_ofOrd, blockFloor_ofOrd, limitPart_idem]

theorem blockFloor_mono {x y : ExtOrd} (h : x ≤ y) : blockFloor x ≤ blockFloor y := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact bot_le
  · rw [top_le_iff.mp h]
  · rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
    · exact absurd h (not_ofOrd_le_bot a)
    · exact le_top
    · rw [blockFloor_ofOrd, blockFloor_ofOrd, ofOrd_le_ofOrd]
      exact limitPart_mono (ofOrd_le_ofOrd.mp h)

theorem blockFloor_evr (x : ExtOrd) (k i : ℕ) :
    blockFloor (extVisibilityReplace x k i) = blockFloor x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rfl
  · rfl
  · rw [extVisibilityReplace_ofOrd, blockFloor_ofOrd, blockFloor_ofOrd, ofOrd_inj]
    unfold visibilityReplace
    split_ifs
    · exact limitPart_limitPart_add_nat a i
    · rfl

theorem blockFloor_eq_of_between {x y z : ExtOrd} (hxy : x ≤ y) (hyz : y ≤ z)
    (hxz : blockFloor x = blockFloor z) : blockFloor y = blockFloor x :=
  le_antisymm (hxz ▸ blockFloor_mono hyz) (blockFloor_mono hxy)

/-- A moving replacement at offset `0` is the block floor. -/
theorem evr_zero_eq_blockFloor {a : Ordinal.{0}} {k : ℕ} (h : finitePart a < k) :
    extVisibilityReplace (ofOrd a) k 0 = blockFloor (ofOrd a) := by
  rw [extVisibilityReplace_of_finitePart_lt h, blockFloor_ofOrd, Nat.cast_zero, add_zero]

/-! ## The strip domain -/

/-- The full strips of the blocks of a finite inventory, through offset `K`. -/
noncomputable def stripDomain (K : ℕ) (s : Finset ExtOrd) : Finset ExtOrd :=
  s ∪ s.biUnion fun x =>
    match x with
    | some (some a) => (Finset.range (K + 1)).image fun i : ℕ => ofOrd (limitPart a + i)
    | _ => ∅

theorem subset_stripDomain (K : ℕ) (s : Finset ExtOrd) : s ⊆ stripDomain K s :=
  Finset.subset_union_left

theorem mem_stripDomain_of_lp {K : ℕ} {s : Finset ExtOrd} {a : Ordinal.{0}} (ha : ofOrd a ∈ s)
    {i : ℕ} (hi : i ≤ K) : ofOrd (limitPart a + i) ∈ stripDomain K s := by
  apply Finset.mem_union_right
  exact Finset.mem_biUnion.mpr ⟨ofOrd a, ha,
    Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr (by omega), rfl⟩⟩

theorem stripDomain_exists_sameBlock {K : ℕ} {s : Finset ExtOrd} {z : ExtOrd}
    (hz : z ∈ stripDomain K s) : ∃ x ∈ s, blockFloor z = blockFloor x := by
  rcases Finset.mem_union.mp hz with h | h
  · exact ⟨z, h, rfl⟩
  · obtain ⟨x, hx, hm⟩ := Finset.mem_biUnion.mp h
    rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
    · simp at hm
    · simp at hm
    · obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hm
      exact ⟨ofOrd a, hx, by rw [blockFloor_ofOrd, blockFloor_ofOrd, limitPart_limitPart_add_nat]⟩

theorem stripDomain_fullStrips {K : ℕ} {s : Finset ExtOrd} {a : Ordinal.{0}}
    (ha : ofOrd a ∈ stripDomain K s) {i : ℕ} (hi : i ≤ K) :
    ofOrd (limitPart a + i) ∈ stripDomain K s := by
  obtain ⟨x, hx, hb⟩ := stripDomain_exists_sameBlock ha
  rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
  · rw [blockFloor_ofOrd, blockFloor_bot] at hb; exact absurd hb (ofOrd_ne_bot _)
  · rw [blockFloor_ofOrd, blockFloor_top] at hb; exact absurd hb (ofOrd_ne_top _)
  · rw [blockFloor_ofOrd, blockFloor_ofOrd, ofOrd_inj] at hb
    rw [hb]
    exact mem_stripDomain_of_lp hx hi

theorem stripDomain_floor_mem {K : ℕ} {s : Finset ExtOrd} {z : ExtOrd} (hz : z ∈ stripDomain K s) :
    blockFloor z ∈ stripDomain K s := by
  rcases ExtOrd.cases z with rfl | rfl | ⟨a, rfl⟩
  · exact hz
  · exact hz
  · rw [blockFloor_ofOrd]
    have := stripDomain_fullStrips hz (Nat.zero_le K)
    rwa [Nat.cast_zero, add_zero] at this

/-- **The strip domain is closed under every replacement at thresholds `≤ K`.** -/
theorem stripDomain_closed {K : ℕ} {s : Finset ExtOrd} {z : ExtOrd} (hz : z ∈ stripDomain K s)
    {k i : ℕ} (hk : k ≤ K) (hi : i ≤ k) : extVisibilityReplace z k i ∈ stripDomain K s := by
  rcases ExtOrd.cases z with rfl | rfl | ⟨a, rfl⟩
  · simpa using hz
  · simpa using hz
  · by_cases hfp : finitePart a < k
    · rw [extVisibilityReplace_of_finitePart_lt hfp]; exact stripDomain_fullStrips hz (hi.trans hk)
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hfp)]; exact hz

/-! ## Rounding up to the least represented input of a block -/

open Classical in
/-- The represented inputs of the block of `x`. -/
noncomputable def sourceBlock (s : Finset ExtOrd) (x : ExtOrd) : Finset ExtOrd :=
  s.filter fun y => blockFloor y = blockFloor x

open Classical in
/-- Raise `x` to at least the least represented input of its block. -/
noncomputable def roundUp (s : Finset ExtOrd) (x : ExtOrd) : ExtOrd :=
  if h : (sourceBlock s x).Nonempty then max x ((sourceBlock s x).min' h) else x

theorem sourceBlock_eq {s : Finset ExtOrd} {x y : ExtOrd} (h : blockFloor x = blockFloor y) :
    sourceBlock s x = sourceBlock s y := by
  classical
  unfold sourceBlock; simp only [h]

theorem le_roundUp (s : Finset ExtOrd) (x : ExtOrd) : x ≤ roundUp s x := by
  classical
  unfold roundUp; split_ifs
  · exact le_max_left _ _
  · exact le_rfl

theorem roundUp_of_mem {s : Finset ExtOrd} {x : ExtOrd} (hx : x ∈ s) : roundUp s x = x := by
  classical
  have hm : x ∈ sourceBlock s x := Finset.mem_filter.mpr ⟨hx, rfl⟩
  unfold roundUp
  rw [dite_eq_left ⟨x, hm⟩, max_eq_left (Finset.min'_le _ _ hm)]

theorem blockFloor_roundUp (s : Finset ExtOrd) (x : ExtOrd) :
    blockFloor (roundUp s x) = blockFloor x := by
  classical
  unfold roundUp
  split_ifs with h
  · have hm := (Finset.mem_filter.mp (Finset.min'_mem (sourceBlock s x) h)).2
    rcases le_total x ((sourceBlock s x).min' h) with hx | hx
    · rw [max_eq_right hx]; exact hm
    · rw [max_eq_left hx]
  · rfl

theorem roundUp_mono (s : Finset ExtOrd) : Monotone (roundUp s) := by
  classical
  intro x y hxy
  by_cases hb : blockFloor x = blockFloor y
  · have hs := sourceBlock_eq (s := s) hb
    unfold roundUp
    rw [hs]
    split_ifs
    · exact max_le_max_right _ hxy
    · exact hxy
  · apply le_trans ?_ (le_roundUp s y)
    by_contra hn
    exact hb (blockFloor_eq_of_between hxy (not_le.mp hn).le (blockFloor_roundUp s x).symm).symm

theorem roundUp_bot (s : Finset ExtOrd) : roundUp s ⊥ = ⊥ := by
  have h := blockFloor_roundUp s ⊥
  rw [blockFloor_bot] at h
  rcases ExtOrd.cases (roundUp s ⊥) with h0 | h0 | ⟨a, h0⟩
  · exact h0
  · rw [h0] at h; exact absurd h (by simp)
  · rw [h0] at h; exact absurd h (by simp)

theorem roundUp_mem_of_nonempty {s : Finset ExtOrd} {x : ExtOrd} (h : (sourceBlock s x).Nonempty)
    (hle : x ≤ (sourceBlock s x).min' h) : roundUp s x ∈ s := by
  classical
  unfold roundUp
  rw [dite_eq_left h, max_eq_right hle]
  exact (Finset.mem_filter.mp (Finset.min'_mem _ h)).1

/-- **Rounding commutes with bounded replacements** when the inventory is closed under them: a
low minimum forces its own block floor to be represented; otherwise it is fixed by every bounded
replacement. -/
theorem roundUp_commutes (s : Finset ExtOrd) (K : ℕ)
    (hClosed : ∀ x ∈ s, ∀ k i : ℕ, k ≤ K → i ≤ k → extVisibilityReplace x k i ∈ s)
    (x : ExtOrd) (k i : ℕ) (hk : k ≤ K) (hi : i ≤ k) :
    roundUp s (extVisibilityReplace x k i) = extVisibilityReplace (roundUp s x) k i := by
  classical
  have hs := sourceBlock_eq (s := s) (blockFloor_evr x k i)
  unfold roundUp
  rw [hs]
  split_ifs with h
  · set m := (sourceBlock s x).min' h with hm_def
    have hm : m ∈ sourceBlock s x := Finset.min'_mem _ _
    have hmS := (Finset.mem_filter.mp hm).1
    have hmB := (Finset.mem_filter.mp hm).2
    by_cases hv : SelfVis K m
    · have hvk : extVisibilityReplace m k i = m := evr_eq_self_of_selfVis (selfVis_mono hv hk) i
      rw [(extVisibilityReplace_mono k i hi).map_max, hvk]
    · -- `m` is an ordinal moving at `K`; its floor is represented and below it
      rcases ExtOrd.cases m with hm0 | hm0 | ⟨a, hma⟩
      · exact absurd (hm0 ▸ selfVis_bot K) hv
      · exact absurd (hm0 ▸ (rfl : SelfVis K ⊤)) hv
      · have hfp : finitePart a < K := by
          by_contra hc
          exact hv (hma ▸ selfVis_ofOrd_iff.mpr (not_lt.mp hc))
        have hf : blockFloor m ∈ s := by
          have := hClosed m hmS K 0 le_rfl (Nat.zero_le _)
          rwa [hma, evr_zero_eq_blockFloor hfp, ← hma] at this
        have hfB : blockFloor (blockFloor m) = blockFloor x := by
          rw [blockFloor_idem, hmB]
        have hmf : m ≤ blockFloor m :=
          Finset.min'_le _ _ (Finset.mem_filter.mpr ⟨hf, hfB⟩)
        have hmx : m ≤ x := hmf.trans (by rw [hmB]; exact blockFloor_le x)
        have hmr : m ≤ extVisibilityReplace x k i := hmf.trans (by
          rw [hmB, ← blockFloor_evr x k i]; exact blockFloor_le _)
        rw [max_eq_left hmx, max_eq_left hmr]
  · rfl

/-- The rounded floor of a represented input is represented. -/
theorem roundUp_floor_mem {s : Finset ExtOrd} {x : ExtOrd} (hx : x ∈ s) :
    roundUp s (blockFloor x) ∈ s := by
  classical
  have hxB : x ∈ sourceBlock s (blockFloor x) :=
    Finset.mem_filter.mpr ⟨hx, (blockFloor_idem x).symm⟩
  apply roundUp_mem_of_nonempty ⟨x, hxB⟩
  have hm := Finset.min'_mem (sourceBlock s (blockFloor x)) ⟨x, hxB⟩
  have hmB := (Finset.mem_filter.mp hm).2
  rw [blockFloor_idem] at hmB
  exact hmB.symm.le.trans (blockFloor_le _)

/-- **Every strip point rounds back into the inventory.** -/
theorem roundUp_mem (K : ℕ) (s : Finset ExtOrd)
    (hClosed : ∀ x ∈ s, ∀ k i : ℕ, k ≤ K → i ≤ k → extVisibilityReplace x k i ∈ s)
    {z : ExtOrd} (hz : z ∈ stripDomain K s) : roundUp s z ∈ s := by
  rcases Finset.mem_union.mp hz with hz | hz
  · rw [roundUp_of_mem hz]; exact hz
  · obtain ⟨x, hx, hm⟩ := Finset.mem_biUnion.mp hz
    rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
    · simp at hm
    · simp at hm
    · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hm
      have hi' : i ≤ K := by have := Finset.mem_range.mp hi; omega
      rcases Nat.eq_zero_or_pos K with hK | hK
      · subst hK
        have hi0 : i = 0 := by omega
        subst hi0
        rw [Nat.cast_zero, add_zero, ← blockFloor_ofOrd]
        exact roundUp_floor_mem hx
      · have hz' : ofOrd (limitPart a + i) = extVisibilityReplace (blockFloor (ofOrd a)) K i := by
          rw [blockFloor_ofOrd,
            extVisibilityReplace_of_finitePart_lt (by rw [finitePart_limitPart]; exact hK),
            limitPart_idem]
        rw [hz', roundUp_commutes s K hClosed _ K i le_rfl hi']
        exact hClosed _ (roundUp_floor_mem hx) K i le_rfl hi'

/-! ## The bottom fibre of a faithful shifter is a union of blocks -/

/-- A shifter whose `⊥`-points propagate to all their replacements is `⊥` on whole blocks. -/
theorem bot_of_same_block {f : ExtOrd → ExtOrd}
    (hbot : ∀ x, f x = ⊥ → ∀ k i, i ≤ k → f (extVisibilityReplace x k i) = ⊥)
    {x y : ExtOrd} (hb : blockFloor x = blockFloor y) (hx : f x = ⊥) : f y = ⊥ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
    · exact hx
    · exact absurd hb (by simp)
    · rw [blockFloor_bot, blockFloor_ofOrd] at hb; exact absurd hb.symm (ofOrd_ne_bot _)
  · rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
    · exact absurd hb (by simp)
    · exact hx
    · rw [blockFloor_top, blockFloor_ofOrd] at hb; exact absurd hb.symm (ofOrd_ne_top _)
  · rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
    · rw [blockFloor_ofOrd, blockFloor_bot] at hb; exact absurd hb (ofOrd_ne_bot _)
    · rw [blockFloor_ofOrd, blockFloor_top] at hb; exact absurd hb (ofOrd_ne_top _)
    · rw [blockFloor_ofOrd, blockFloor_ofOrd, ofOrd_inj] at hb
      -- replace `a` at a threshold above both finite parts by the finite part of `b`
      have h := hbot _ hx (max (finitePart a) (finitePart b) + 1) (finitePart b) (by omega)
      rw [extVisibilityReplace_of_finitePart_lt (by omega), hb, limitPart_add_finitePart] at h
      exact h

/-! ## The bottom-aware tail of the bridge -/

/-- Only nonbottom points strictly above their floor need a blocker. -/
def FloorSupport (s : Finset ExtOrd) (f : ExtOrd → ExtOrd) : Prop :=
  ∀ z ∈ s, blockFloor z < z → f z ≠ ⊥ → ∃ y ∈ s, y ≤ blockFloor z ∧ f y ≠ ⊥

theorem table_eq_bot_after_replace_of_floorSupport (s : Finset ExtOrd) (f : ExtOrd → ExtOrd)
    (hFloor : FloorSupport s f) (x : ExtOrd) (k i : ℕ)
    (hActive : finiteLowerEnvelope s f x ≤ ⊥) (z : ExtOrd) (hz : z ∈ s)
    (hzReplace : z ≤ extVisibilityReplace x k i) : f z = ⊥ := by
  have hOld : ∀ y ∈ s, y ≤ x → f y = ⊥ := by
    intro y hy hyx
    apply le_bot_iff.mp
    have hTerm := Finset.le_sup (s := s) (f := fun w => if w ≤ x then f w else ⊥) hy
    have hfy : f y ≤ finiteLowerEnvelope s f x := by
      simpa only [finiteLowerEnvelope, ite_eq_left hyx] using hTerm
    exact hfy.trans hActive
  by_cases hzOld : z ≤ x
  · exact hOld z hz hzOld
  · by_contra hzBot
    have hFloorLe : blockFloor z ≤ x :=
      calc blockFloor z ≤ blockFloor (extVisibilityReplace x k i) := blockFloor_mono hzReplace
        _ = blockFloor x := blockFloor_evr x k i
        _ ≤ x := blockFloor_le x
    obtain ⟨y, hy, hyFloor, hyBot⟩ := hFloor z hz (hFloorLe.trans_lt (lt_of_not_ge hzOld)) hzBot
    exact hyBot (hOld y hy (hyFloor.trans hFloorLe))

/-- A `⊥` suppressor supplies every tail bridge from floor support alone. -/
theorem bridge_tail_of_floorSupport (s : Finset ExtOrd) (f : ExtOrd → ExtOrd) (g : ℕ → ExtOrd)
    (K : ℕ) (hTail : ∀ k, K < k → g k = ⊥) (hFloor : FloorSupport s f)
    (x : ExtOrd) (k : ℕ) (hk : K < k) (hActive : finiteLowerEnvelope s f x ≤ g k) (i : ℕ)
    (z : ExtOrd) (hz : z ∈ s) (hzReplace : z ≤ extVisibilityReplace x k i) :
    f z = ⊥ ∨ ∃ y ∈ s, y ≤ x ∧ f z ≤ extVisibilityReplace (f y) k i :=
  Or.inl (table_eq_bot_after_replace_of_floorSupport s f hFloor x k i
    (hActive.trans_eq (hTail k hk)) z hz hzReplace)

/-! ## The full-strip bridge below the controller grade -/

theorem limitPart_le_of_le_limitPart_add {a b : Ordinal.{0}} {i : ℕ} (h : a ≤ limitPart b + i) :
    limitPart a ≤ limitPart b := by
  have := limitPart_mono h
  rwa [limitPart_limitPart_add_nat] at this

theorem finitePart_le_of_le_limitPart_add {a b : Ordinal.{0}} {i : ℕ} (h : a ≤ limitPart b + i)
    (heq : limitPart a = limitPart b) : finitePart a ≤ i := by
  rw [← limitPart_add_finitePart a, heq] at h
  exact_mod_cast (add_le_add_iff_left _).mp h

/-- **On a full-strip domain, every point visible below a replaced input is dominated by the
replacement of a point below the original input.** -/
theorem exists_source_below_replace (K : ℕ) (t : Finset ExtOrd)
    (hStrip : ∀ a : Ordinal.{0}, ofOrd a ∈ t → ∀ i : ℕ, i ≤ K → ofOrd (limitPart a + i) ∈ t)
    (x : ExtOrd) {k i : ℕ} (hk : k ≤ K) (_hi : i ≤ k) {z : ExtOrd} (hz : z ∈ t)
    (hzx : z ≤ extVisibilityReplace x k i) :
    ∃ y ∈ t, y ≤ x ∧ z ≤ extVisibilityReplace y k i := by
  rcases ExtOrd.cases z with rfl | rfl | ⟨a, rfl⟩
  · exact ⟨⊥, hz, bot_le, le_rfl⟩
  · have hx : x = ⊤ := by
      rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
      · rw [extVisibilityReplace_bot] at hzx; exact absurd hzx (by simp)
      · rfl
      · rw [extVisibilityReplace_ofOrd] at hzx; exact absurd (top_le_iff.mp hzx) (ofOrd_ne_top _)
    exact ⟨⊤, hz, hx ▸ le_rfl, le_rfl⟩
  · -- the strip points `⌊a⌋ + k` (fixed by the replacement) and `⌊a⌋` (the floor)
    have hstripK : ofOrd (limitPart a + k) ∈ t := hStrip a hz k hk
    have hfixK : extVisibilityReplace (ofOrd (limitPart a + k)) k i = ofOrd (limitPart a + k) :=
      extVisibilityReplace_of_le_finitePart (by rw [finitePart_limitPart_add_nat]) i
    have hstrip0 : ofOrd (limitPart a) ∈ t := by
      have := hStrip a hz 0 (Nat.zero_le _); rwa [Nat.cast_zero, add_zero] at this
    have ha_le_K : ofOrd a ≤ ofOrd (limitPart a + k) ↔ finitePart a ≤ k := by
      rw [ofOrd_le_ofOrd]
      constructor
      · intro h; exact finitePart_le_of_le_limitPart_add h rfl
      · intro h; conv_lhs => rw [← limitPart_add_finitePart a]
        exact add_le_add le_rfl (by exact_mod_cast h)
    rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
    · rw [extVisibilityReplace_bot] at hzx; exact absurd hzx (not_ofOrd_le_bot a)
    · -- `x = ⊤`: use `z` itself if it does not move, else the fixed strip point
      by_cases hza : k ≤ finitePart a
      · exact ⟨ofOrd a, hz, le_top, by rw [extVisibilityReplace_of_le_finitePart hza]⟩
      · exact ⟨_, hstripK, le_top, by rw [hfixK]; exact ha_le_K.mpr (by omega)⟩
    · by_cases hfb : finitePart b < k
      · -- `x` moves: `a ≤ ⌊b⌋ + i`
        rw [extVisibilityReplace_of_finitePart_lt hfb, ofOrd_le_ofOrd] at hzx
        have hl := limitPart_le_of_le_limitPart_add hzx
        rcases lt_or_eq_of_le hl with hlt | heq
        · -- `⌊a⌋ < ⌊b⌋`: the fixed strip point `⌊a⌋ + k` lies below `x`
          by_cases hza : k ≤ finitePart a
          · refine ⟨ofOrd a, hz, ?_, by rw [extVisibilityReplace_of_le_finitePart hza]⟩
            rw [ofOrd_le_ofOrd]
            calc a = limitPart a + (finitePart a : Ordinal) := (limitPart_add_finitePart a).symm
              _ ≤ limitPart b := limitPart_add_nat_le_of_lt hlt _
              _ ≤ b := limitPart_le b
          · refine ⟨_, hstripK, ?_, by rw [hfixK]; exact ha_le_K.mpr (by omega)⟩
            rw [ofOrd_le_ofOrd]
            exact (limitPart_add_nat_le_of_lt hlt k).trans (limitPart_le b)
        · -- same block: `fp a ≤ i`; the floor `⌊a⌋ = ⌊b⌋` lies below `x` and replaces to `⌊b⌋ + i`
          have hfa : finitePart a ≤ i := finitePart_le_of_le_limitPart_add hzx heq
          refine ⟨ofOrd (limitPart a), hstrip0, ?_, ?_⟩
          · rw [ofOrd_le_ofOrd, heq]; exact limitPart_le b
          · rw [extVisibilityReplace_of_finitePart_lt (by rw [finitePart_limitPart]; omega),
              limitPart_idem,
              ofOrd_le_ofOrd]
            conv_lhs => rw [← limitPart_add_finitePart a]
            exact add_le_add le_rfl (by exact_mod_cast hfa)
      · -- `x` does not move: `a ≤ b`
        rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hfb)] at hzx
        by_cases hza : k ≤ finitePart a
        · exact ⟨ofOrd a, hz, hzx, by rw [extVisibilityReplace_of_le_finitePart hza]⟩
        · by_cases hai : finitePart a ≤ i
          · exact ⟨ofOrd a, hz, hzx, by
              rw [extVisibilityReplace_of_finitePart_lt (by omega), ofOrd_le_ofOrd]
              conv_lhs => rw [← limitPart_add_finitePart a]
              exact add_le_add le_rfl (by exact_mod_cast hai)⟩
          · refine ⟨_, hstripK, ?_, by rw [hfixK]; exact ha_le_K.mpr (by omega)⟩
            rw [ofOrd_le_ofOrd] at hzx ⊢
            rcases lt_or_eq_of_le (limitPart_mono hzx) with hlt | heq
            · exact (limitPart_add_nat_le_of_lt hlt k).trans (limitPart_le b)
            · rw [heq]
              calc limitPart b + (k : Ordinal) ≤ limitPart b + (finitePart b : Ordinal) :=
                    add_le_add le_rfl (by exact_mod_cast (not_lt.mp hfb))
                _ = b := limitPart_add_finitePart b

/-- **The bounded bridge on a full-strip domain**, from monotonicity and bounded commutation. -/
theorem fullStrip_bridge (K : ℕ) (t : Finset ExtOrd) (f : ExtOrd → ExtOrd)
    (hStrip : ∀ a : Ordinal.{0}, ofOrd a ∈ t → ∀ i : ℕ, i ≤ K → ofOrd (limitPart a + i) ∈ t)
    (hMono : ∀ a ∈ t, ∀ b ∈ t, a ≤ b → f a ≤ f b)
    (hComm : ∀ a ∈ t, ∀ k i : ℕ, k ≤ K → i ≤ k →
      f (extVisibilityReplace a k i) = extVisibilityReplace (f a) k i)
    (hClosed : ∀ a ∈ t, ∀ k i : ℕ, k ≤ K → i ≤ k → extVisibilityReplace a k i ∈ t)
    (x : ExtOrd) {k : ℕ} (hk : k ≤ K) {i : ℕ} (hi : i ≤ k) {z : ExtOrd} (hz : z ∈ t)
    (hzx : z ≤ extVisibilityReplace x k i) :
    ∃ y ∈ t, y ≤ x ∧ f z ≤ extVisibilityReplace (f y) k i := by
  obtain ⟨y, hy, hyx, hzy⟩ := exists_source_below_replace K t hStrip x hk hi hz hzx
  exact ⟨y, hy, hyx, (hMono z hz _ (hClosed y hy k i hk hi) hzy).trans_eq (hComm y hy k i hk hi)⟩

/-! ## The assembled floor completion -/

/-- **Floor completion**: on the strip domain of a closed inventory, the table `τ ∘ roundUp`
of a bounded, monotone, bottom-preserving shifter that commutes with all bounded replacements
and whose `⊥`-fibre propagates has bottom, monotonicity, the weak orbit law, and the
unrestricted block bridge, against any suppressor vanishing above `K`. -/
theorem floorCompletion (K : ℕ) (s : Finset ExtOrd) (τ : ExtOrd → ExtOrd) (g : ℕ → ExtOrd)
    (hClosed : ∀ x ∈ s, ∀ k i : ℕ, k ≤ K → i ≤ k → extVisibilityReplace x k i ∈ s)
    (hBot : τ ⊥ = ⊥) (hMono : Monotone τ)
    (hBotProp : ∀ x, τ x = ⊥ → ∀ k i, i ≤ k → τ (extVisibilityReplace x k i) = ⊥)
    (hComm : ∀ x k i, k ≤ K → i ≤ k →
      τ (extVisibilityReplace x k i) = extVisibilityReplace (τ x) k i)
    (hTail : ∀ k, K < k → g k = ⊥) :
    (∀ y ∈ stripDomain K s, y = ⊥ → τ (roundUp s y) = ⊥) ∧
    (∀ a ∈ stripDomain K s, ∀ b ∈ stripDomain K s, a ≤ b → τ (roundUp s a) ≤ τ (roundUp s b)) ∧
    FiniteShifterWeakOrbit (stripDomain K s) (fun x => τ (roundUp s x)) g ∧
    FiniteShifterBlockBridge (stripDomain K s) (fun x => τ (roundUp s x)) g := by
  set t := stripDomain K s with ht
  set F : ExtOrd → ExtOrd := fun x => τ (roundUp s x) with hF
  have hFM : Monotone F := hMono.comp (roundUp_mono s)
  have hFC : ∀ x k i, k ≤ K → i ≤ k →
      F (extVisibilityReplace x k i) = extVisibilityReplace (F x) k i := by
    intro x k i hk hi
    show τ (roundUp s (extVisibilityReplace x k i)) = extVisibilityReplace (τ (roundUp s x)) k i
    rw [roundUp_commutes s K hClosed x k i hk hi, hComm _ k i hk hi]
  have hFloor : FloorSupport t F := by
    intro z hz _ hzBot
    refine ⟨blockFloor z, stripDomain_floor_mem hz, le_rfl, ?_⟩
    intro hBad
    apply hzBot
    exact bot_of_same_block hBotProp (x := roundUp s (blockFloor z)) (y := roundUp s z)
      (by rw [blockFloor_roundUp, blockFloor_roundUp, blockFloor_idem]) hBad
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro y _ hy
    show τ (roundUp s y) = ⊥
    rw [hy, roundUp_bot, hBot]
  · intro a _ b _ hab
    exact hFM hab
  · intro x hx k i hi hActive
    by_cases hk : k ≤ K
    · exact Or.inr ⟨stripDomain_closed hx hk hi, hFC x k i hk hi⟩
    · exact Or.inl (le_bot_iff.mp (hActive.trans_eq (hTail k (lt_of_not_ge hk))))
  · intro x k hActive i hi z hz hzx
    by_cases hk : k ≤ K
    · exact Or.inr (fullStrip_bridge K t F (fun a ha i hi => stripDomain_fullStrips ha hi)
        (fun a _ b _ hab => hFM hab) (fun a _ k i hk hi => hFC a k i hk hi)
        (fun a ha k i hk hi => stripDomain_closed ha hk hi) x hk hi hz hzx)
    · exact bridge_tail_of_floorSupport t F g K hTail hFloor x k (lt_of_not_ge hk) hActive i z hz
        hzx

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.PairedSlotEncoding
section _Consolidated_006

/-! # Paired point/orbit slots and literal lower-prefix stability

An orbit is hosted only when the inventory contains an occurrence invisible at
the encoding grade. Its endpoint shares the orbit; an unhosted visible value is
a point. Rank r receives the odd point block 2r+1 or even orbit block 2r+2.

The encoding is constructed, injective and strictly monotone on the inventory.
It uses at most twice as many blocks as there are boundary occurrences. Capped
agreement at a visible ordinal cut preserves every group, rank and code below
the cut, including a group's invisible companions. No agreement of normalized
profiles at their largest common source cut is assumed or proved here.

This module proves scalar coding facts, not semantic respect of normalization.
Literal top is left top by normalize, and excluded explicitly from its finite
alphabet theorem. The coupled construction's bounded profiles have no top.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.PairedSlotEncoding
open Transform Value ExtOrd
noncomputable section
def Orbit (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : Prop :=
  finitePart a ≤ j ∧ ∃ b ∈ S, finitePart b < j ∧ limitPart b = limitPart a
def key (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : Ordinal.{0} := by
  classical
  exact if Orbit j S a then limitPart a else a
def keys (j : ℕ) (S : Finset Ordinal.{0}) : Finset Ordinal.{0} := S.image (key j S)
def rank (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : ℕ :=
  ((keys j S).filter fun b => b < key j S a).card

theorem key_le (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : key j S a ≤ a := by
  unfold key
  split_ifs
  · exact limitPart_le a
  · exact le_rfl

theorem orbit_of_invisible {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) (h : finitePart a < j) : Orbit j S a :=
  ⟨h.le, a, ha, h, rfl⟩

theorem invisible_lt_cut {j : ℕ} {a h : Ordinal.{0}}
    (ha : finitePart a < j) (hh : j ≤ finitePart h) (hl : limitPart a < h) : a < h := by
  by_contra hn
  have hha := not_lt.mp hn
  have hlp : limitPart h = limitPart a := by
    apply le_antisymm (limitPart_mono hha)
    by_contra hm
    have hm' := limitPart_add_nat_le_of_lt (not_le.mp hm) (finitePart h)
    rw [limitPart_add_finitePart] at hm'
    exact not_lt_of_ge hm' hl
  have := finitePart_le_of_le_of_limitPart_eq hha hlp
  omega

theorem orbit_congr_below {j : ℕ} {S T : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (hh : j ≤ finitePart h)
    (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T))
    (ha : limitPart a < h) : Orbit j S a ↔ Orbit j T a := by
  constructor
  · rintro ⟨hfp, b, hb, hbj, hba⟩
    exact ⟨hfp, b, (heq b (invisible_lt_cut hbj hh (hba ▸ ha))).mp hb, hbj, hba⟩
  · rintro ⟨hfp, b, hb, hbj, hba⟩
    exact ⟨hfp, b, (heq b (invisible_lt_cut hbj hh (hba ▸ ha))).mpr hb, hbj, hba⟩

theorem key_congr_below {j : ℕ} {S T : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (hh : j ≤ finitePart h)
    (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) (ha : a < h) :
    key j S a = key j T a := by
  have ho := orbit_congr_below hh heq ((limitPart_le a).trans_lt ha)
  by_cases hs : Orbit j S a
  · simp only [key, ite_eq_left hs, ite_eq_left (ho.mp hs)]
  · simp only [key, ite_eq_right hs, ite_eq_right (fun ht => hs (ho.mpr ht))]

theorem orbit_witness_key {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : Orbit j S a) :
    ∃ b ∈ S, finitePart b < j ∧ key j S b = key j S a := by
  obtain ⟨b, hb, hbj, hba⟩ := ha.2
  exact ⟨b, hb, hbj, by simp only [key, ite_eq_left ha,
    ite_eq_left (orbit_of_invisible hb hbj), hba]⟩
theorem exists_low_key {j : ℕ} {S : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (hh : j ≤ finitePart h) (ha : a ∈ S) (hk : key j S a < h) :
    ∃ b ∈ S, b < h ∧ key j S b = key j S a := by
  by_cases ho : Orbit j S a
  · obtain ⟨b, hb, hbj, hba⟩ := ho.2
    have hl : limitPart b < h := by
      rw [hba]
      simpa only [key, ite_eq_left ho] using hk
    exact ⟨b, hb, invisible_lt_cut hbj hh hl, by
      simp only [key, ite_eq_left ho, ite_eq_left (orbit_of_invisible hb hbj), hba]⟩
  · exact ⟨a, ha, by simpa only [key, ite_eq_right ho] using hk, rfl⟩

theorem keys_prefix {j : ℕ} {S T : Finset Ordinal.{0}} {h : Ordinal.{0}}
    (hh : j ≤ finitePart h) (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) :
    (keys j S).filter (· < h) = (keys j T).filter (· < h) := by
  have transfer (S T : Finset Ordinal.{0})
      (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) :
      ∀ x ∈ keys j S, x < h → x ∈ keys j T := by
    intro x hx hxh
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨b, hb, hbh, hba⟩ := exists_low_key hh ha hxh
    exact Finset.mem_image.mpr ⟨b, (heq b hbh).mp hb,
      (key_congr_below hh heq hbh).symm.trans hba⟩
  ext x
  simp only [Finset.mem_filter]
  exact ⟨fun hx => ⟨transfer S T heq x hx.1 hx.2, hx.2⟩,
    fun hx => ⟨transfer T S (fun b hb => (heq b hb).symm) x hx.1 hx.2, hx.2⟩⟩

theorem rank_congr_below {j : ℕ} {S T : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (hh : j ≤ finitePart h) (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) (ha : a < h) :
    rank j S a = rank j T a := by
  have hk := key_congr_below hh heq ha
  have hp := keys_prefix hh heq
  have hfilter : (keys j S).filter (fun b => b < key j S a) =
      (keys j T).filter (fun b => b < key j S a) := by
    ext b
    by_cases hb : b < key j S a
    · have hbh := hb.trans ((key_le j S a).trans_lt ha)
      have hm := Finset.ext_iff.mp hp b
      simpa only [Finset.mem_filter, hbh, hb, and_true] using hm
    · simp only [Finset.mem_filter, hb, and_false]
  unfold rank
  rw [← hk, hfilter]

def block (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : ℕ := by
  classical
  exact 2 * rank j S a + if Orbit j S a then 2 else 1
def offset (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : ℕ := by
  classical
  exact if Orbit j S a then finitePart a else j
def encode (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : ExtOrd :=
  ofOrd (Ordinal.omega0 * block j S a + offset j S a)

theorem offset_le (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) :
    offset j S a ≤ j := by
  unfold offset
  split_ifs with ho
  · exact ho.1
  · exact le_rfl

theorem block_pos (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) :
    0 < block j S a := by
  unfold block
  split_ifs <;> omega

theorem block_bound (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) :
    block j S a ≤ 2 * S.card + 2 := by
  have hr : rank j S a ≤ S.card :=
    (Finset.card_le_card (Finset.filter_subset _ _)).trans Finset.card_image_le
  unfold block
  split_ifs <;> omega

theorem encode_mem (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) :
    encode j S a ∈ codedAlphabet (2 * S.card + 2) j :=
  mem_codedAlphabet_iff.mpr (Or.inr
    ⟨block j S a, offset j S a, block_bound j S a, (offset_le j S a).trans (Nat.le_succ j), rfl⟩)

theorem encode_congr_below {j : ℕ} {S T : Finset Ordinal.{0}} {a h : Ordinal.{0}}
    (hh : j ≤ finitePart h) (heq : ∀ b, b < h → (b ∈ S ↔ b ∈ T)) (ha : a < h) :
    encode j S a = encode j T a := by
  have hr := rank_congr_below hh heq ha
  have ho := orbit_congr_below hh heq ((limitPart_le a).trans_lt ha)
  by_cases hs : Orbit j S a
  · simp only [encode, block, offset, hr, ite_eq_left hs, ite_eq_left (ho.mp hs)]
  · simp only [encode, block, offset, hr, ite_eq_right hs,
      ite_eq_right (fun ht => hs (ho.mpr ht))]

theorem rank_lt_of_key_lt {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hab : key j S a < key j S b) : rank j S a < rank j S b := by
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_of_subset
    (fun x hx => Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hx).1,
      (Finset.mem_filter.mp hx).2.trans hab⟩) |>.mpr
  refine ⟨key j S a, Finset.mem_filter.mpr
    ⟨Finset.mem_image_of_mem _ ha, hab⟩, ?_⟩
  simp only [Finset.mem_filter, lt_self_iff_false, and_false, not_false_eq_true]

theorem key_eq_of_rank_eq {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hb : b ∈ S) (hr : rank j S a = rank j S b) :
    key j S a = key j S b := by
  rcases lt_trichotomy (key j S a) (key j S b) with h | h | h
  · have := rank_lt_of_key_lt ha h
    omega
  · exact h
  · have := rank_lt_of_key_lt hb h
    omega

theorem rank_lt_card {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : rank j S a < S.card := by
  apply lt_of_lt_of_le (b := (keys j S).card) _ Finset.card_image_le
  apply Finset.card_lt_card
  apply (Finset.ssubset_iff_of_subset (Finset.filter_subset _ _)).mpr
  exact ⟨key j S a, Finset.mem_image_of_mem _ ha, by simp⟩

theorem encode_mem_sharp {j : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (ha : a ∈ S) : encode j S a ∈ codedAlphabet (2 * S.card) j := by
  have hr := rank_lt_card (j := j) ha
  have hb : block j S a ≤ 2 * S.card := by
    unfold block
    split_ifs <;> omega
  exact mem_codedAlphabet_iff.mpr (Or.inr
    ⟨block j S a, offset j S a, hb, (offset_le j S a).trans (Nat.le_succ j), rfl⟩)

theorem encode_injective {j : ℕ} {S : Finset Ordinal.{0}} :
    Set.InjOn (encode j S) S := by
  intro a ha b hb he
  have he' := ofOrd_inj.mp he
  have hblock : block j S a = block j S b := by
    have h := congrArg blockIdx he'
    simp only [blockIdx_mul_add] at h
    exact Nat.cast_inj.mp h
  have hoff : offset j S a = offset j S b := by
    have h := congrArg finitePart he'
    simpa only [finitePart_mul_add] using h
  by_cases hoa : Orbit j S a <;> by_cases hob : Orbit j S b
  · simp only [block, ite_eq_left hoa, ite_eq_left hob] at hblock
    have hr : rank j S a = rank j S b := by omega
    have hk := key_eq_of_rank_eq ha hb hr
    simp only [key, ite_eq_left hoa, ite_eq_left hob] at hk
    simp only [offset, ite_eq_left hoa, ite_eq_left hob] at hoff
    rw [← limitPart_add_finitePart a, ← limitPart_add_finitePart b, hk, hoff]
  · simp only [block, ite_eq_left hoa, ite_eq_right hob] at hblock
    omega
  · simp only [block, ite_eq_right hoa, ite_eq_left hob] at hblock
    omega
  · simp only [block, ite_eq_right hoa, ite_eq_right hob] at hblock
    have hr : rank j S a = rank j S b := by omega
    simpa only [key, ite_eq_right hoa, ite_eq_right hob] using key_eq_of_rank_eq ha hb hr

theorem encode_visible {j k : ℕ} {S : Finset Ordinal.{0}} {a : Ordinal.{0}}
    (hk : k ≤ j) (ha : k ≤ finitePart a) : SelfVis k (encode j S a) := by
  rw [encode, selfVis_ofOrd_iff, finitePart_mul_add]
  unfold offset
  split_ifs
  · exact ha
  · exact hk

theorem key_mono (j : ℕ) (S : Finset Ordinal.{0}) :
    Monotone (key j S) := by
  intro a b hab
  by_cases hb : Orbit j S b
  · by_cases ha : Orbit j S a
    · simpa only [key, ite_eq_left ha, ite_eq_left hb] using limitPart_mono hab
    · have hl : limitPart a < limitPart b := by
        apply lt_of_le_of_ne (limitPart_mono hab)
        intro he
        have hf := finitePart_le_of_le_of_limitPart_eq hab he
        exact ha ⟨hf.trans hb.1, by
          obtain ⟨c, hc, hcj, hcb⟩ := hb.2
          exact ⟨c, hc, hcj, hcb.trans he.symm⟩⟩
      have hh := limitPart_add_nat_le_of_lt hl (finitePart a)
      rw [limitPart_add_finitePart] at hh
      simpa only [key, ite_eq_right ha, ite_eq_left hb] using hh
  · simpa only [key, ite_eq_right hb] using (key_le j S a).trans hab

theorem encode_strictMonoOn (j : ℕ) (S : Finset Ordinal.{0}) :
    StrictMonoOn (encode j S) S := by
  intro a ha b hb hab
  rcases lt_or_eq_of_le (key_mono j S hab.le) with hkey | hkey
  · have hr := rank_lt_of_key_lt ha hkey
    have hblock : block j S a < block j S b := by
      unfold block
      split_ifs <;> omega
    apply ofOrd_lt_ofOrd.mpr
    exact (code_add_lt_mul (Nat.cast_lt.mpr hblock) _).trans_le le_self_add
  · by_cases hoa : Orbit j S a <;> by_cases hob : Orbit j S b
    · have hr : rank j S a = rank j S b := by simp only [rank, hkey]
      simp only [key, ite_eq_left hoa, ite_eq_left hob] at hkey
      have hfp : finitePart a < finitePart b := by
        by_contra hn
        exact not_lt_of_ge (le_of_finitePart_le hkey.symm (not_lt.mp hn)) hab
      apply ofOrd_lt_ofOrd.mpr
      simp only [block, offset, ite_eq_left hoa, ite_eq_left hob, hr]
      exact (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr hfp)
    · have hj : 0 < j := by obtain ⟨c, _, hc, _⟩ := hoa.2; omega
      simp only [key, ite_eq_left hoa, ite_eq_right hob] at hkey
      have hfp : finitePart b = 0 := by rw [← hkey, finitePart_limitPart]
      exact (hob (orbit_of_invisible hb (hfp ▸ hj))).elim
    · have hj : 0 < j := by obtain ⟨c, _, hc, _⟩ := hob.2; omega
      simp only [key, ite_eq_right hoa, ite_eq_left hob] at hkey
      have hfp : finitePart a = 0 := by rw [hkey, finitePart_limitPart]
      exact (hoa (orbit_of_invisible ha (hfp ▸ hj))).elim
    · simp only [key, ite_eq_right hoa, ite_eq_right hob] at hkey
      exact (hab.ne hkey).elim

theorem orbit_iff_of_key_eq {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hb : b ∈ S) (hk : key j S a = key j S b) :
    Orbit j S a ↔ Orbit j S b := by
  have one (a b : Ordinal.{0}) (hb : b ∈ S)
      (hk : key j S a = key j S b) (ho : Orbit j S a) : Orbit j S b := by
    by_contra hn
    have hj : 0 < j := by obtain ⟨c, _, hc, _⟩ := ho.2; omega
    simp only [key, ite_eq_left ho, ite_eq_right hn] at hk
    have hf : finitePart b = 0 := by rw [← hk, finitePart_limitPart]
    exact hn (orbit_of_invisible hb (hf ▸ hj))
  exact ⟨one a b hb hk, one b a ha hk.symm⟩

theorem block_eq_of_key_eq {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hb : b ∈ S) (hk : key j S a = key j S b) :
    block j S a = block j S b := by
  have hr : rank j S a = rank j S b := by simp only [rank, hk]
  have ho := orbit_iff_of_key_eq ha hb hk
  by_cases hoa : Orbit j S a
  · simp only [block, hr, ite_eq_left hoa, ite_eq_left (ho.mp hoa)]
  · simp only [block, hr, ite_eq_right hoa, ite_eq_right (fun h => hoa (ho.mpr h))]

theorem block_lt_of_key_lt {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (ha : a ∈ S) (hk : key j S a < key j S b) : block j S a < block j S b := by
  have hr := rank_lt_of_key_lt ha hk
  unfold block
  split_ifs <;> omega

def ceiling (j : ℕ) (S : Finset Ordinal.{0}) (a : Ordinal.{0}) : Ordinal.{0} := by
  classical
  exact if Orbit j S a then limitPart a + j else a

theorem ceiling_le_of_key_lt {j : ℕ} {S : Finset Ordinal.{0}} {a b : Ordinal.{0}}
    (hk : key j S a < key j S b) : ceiling j S a ≤ b := by
  have hab : a < b := by
    by_contra hn
    exact not_lt_of_ge (key_mono j S (not_lt.mp hn)) hk
  by_cases ha : Orbit j S a
  · have hl := limitPart_mono hab.le
    rcases lt_or_eq_of_le hl with hl | hl
    · simpa only [ceiling, ite_eq_left ha] using
        (limitPart_add_nat_le_of_lt hl j).trans (limitPart_le b)
    · have hb : j < finitePart b := by
        by_contra hn
        have ho : Orbit j S b := ⟨not_lt.mp hn, by
          obtain ⟨c, hc, hcj, hca⟩ := ha.2
          exact ⟨c, hc, hcj, hca.trans hl⟩⟩
        simp only [key, ite_eq_left ha, ite_eq_left ho, hl, lt_self_iff_false] at hk
      simp only [ceiling, ite_eq_left ha, hl]
      calc limitPart b + j ≤ limitPart b + finitePart b :=
            add_le_add_right (Nat.cast_le.mpr hb.le) _
        _ = b := limitPart_add_finitePart b
  · simpa only [ceiling, ite_eq_right ha] using hab.le

def ordValues : ExtOrd → Finset Ordinal.{0}
  | ⊥ => ∅
  | some ⊤ => ∅
  | some (some a) => {a}

theorem mem_ordValues {x : ExtOrd} {a : Ordinal.{0}} :
    a ∈ ordValues x ↔ x = ofOrd a := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨b, rfl⟩
  · simp [ordValues, ofOrd]
  · simp [ordValues, ofOrd]
  · change a ∈ ({b} : Finset Ordinal.{0}) ↔ ofOrd b = ofOrd a
    simp only [Finset.mem_singleton, ofOrd_inj, eq_comm]

section Profile
variable {X : Type*} [Fintype X]

def values (p : X → ExtOrd) : Finset Ordinal.{0} :=
  Finset.univ.biUnion (fun d => ordValues (p d))

theorem mem_values {p : X → ExtOrd} {a : Ordinal.{0}} :
    a ∈ values p ↔ ∃ d, p d = ofOrd a := by
  simp only [values, Finset.mem_biUnion, Finset.mem_univ, true_and, mem_ordValues]

theorem values_card_le (p : X → ExtOrd) : (values p).card ≤ Fintype.card X := by
  calc
    _ ≤ ∑ d : X, (ordValues (p d)).card := Finset.card_biUnion_le
    _ ≤ ∑ _d : X, 1 := by
      apply Finset.sum_le_sum
      intro d _
      rcases ExtOrd.cases (p d) with h | h | ⟨a, h⟩ <;> simp [h, ordValues, ofOrd]
    _ = _ := by simp

theorem eq_of_cap_eq_lt {x y h : ExtOrd} (he : min x h = min y h) (hx : x < h) :
    x = y := by
  have hy : y < h := by
    by_contra hn
    rw [min_eq_left hx.le, min_eq_right (not_lt.mp hn)] at he
    exact hx.ne he
  simpa only [min_eq_left hx.le, min_eq_left hy.le] using he

theorem values_prefix {p q : X → ExtOrd} {h : Ordinal.{0}}
    (hpq : ∀ d, min (p d) (ofOrd h) = min (q d) (ofOrd h)) :
    ∀ a, a < h → (a ∈ values p ↔ a ∈ values q) := by
  intro a ha
  rw [mem_values, mem_values]
  constructor
  · rintro ⟨d, hd⟩
    have he := eq_of_cap_eq_lt (hpq d) (hd ▸ ofOrd_lt_ofOrd.mpr ha)
    exact ⟨d, he.symm.trans hd⟩
  · rintro ⟨d, hd⟩
    have he := eq_of_cap_eq_lt (hpq d).symm (hd ▸ ofOrd_lt_ofOrd.mpr ha)
    exact ⟨d, he.symm.trans hd⟩

def normalize (j : ℕ) (p : X → ExtOrd) (d : X) : ExtOrd :=
  match p d with
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some a) => encode j (values p) a

theorem normalize_ofOrd {j : ℕ} {p : X → ExtOrd} {d : X} {a : Ordinal.{0}}
    (hd : p d = ofOrd a) : normalize j p d = encode j (values p) a := by
  simp only [normalize, hd, ofOrd]

theorem normalize_bot_iff (j : ℕ) (p : X → ExtOrd) (d : X) :
    normalize j p d = ⊥ ↔ p d = ⊥ := by
  rcases ExtOrd.cases (p d) with hd | hd | ⟨a, hd⟩
  · simp only [normalize, hd]
  · simp only [normalize, hd, top_ne_bot]
  · rw [normalize_ofOrd hd]
    exact iff_of_false (ofOrd_ne_bot _) (hd ▸ ofOrd_ne_bot a)

theorem normalize_mem (j : ℕ) (p : X → ExtOrd) (d : X) (hd : p d ≠ ⊤) :
    normalize j p d ∈ codedAlphabet (2 * Fintype.card X) j := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · simp only [normalize, hb]
    exact mem_codedAlphabet_iff.mpr (Or.inl rfl)
  · exact (hd ht).elim
  · rw [normalize_ofOrd ha]
    obtain hb | ⟨b, i, hb, hi, he⟩ := mem_codedAlphabet_iff.mp
      (encode_mem_sharp (j := j) (mem_values.mpr ⟨d, ha⟩))
    · exact mem_codedAlphabet_iff.mpr (Or.inl hb)
    · exact mem_codedAlphabet_iff.mpr (Or.inr
        ⟨b, i, hb.trans (Nat.mul_le_mul_left 2 (values_card_le p)), hi, he⟩)

theorem normalize_prefix {j : ℕ} {p q : X → ExtOrd} {h : Ordinal.{0}}
    (hh : j ≤ finitePart h)
    (hpq : ∀ d, min (p d) (ofOrd h) = min (q d) (ofOrd h))
    (d : X) (hd : p d < ofOrd h) : normalize j p d = normalize j q d := by
  have he := eq_of_cap_eq_lt (hpq d) hd
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · simp only [normalize, hb, ← he]
  · exact (not_lt_of_ge le_top (ht ▸ hd)).elim
  · rw [normalize_ofOrd ha, normalize_ofOrd (he.symm.trans ha)]
    exact encode_congr_below hh (values_prefix hpq) (ofOrd_lt_ofOrd.mp (ha ▸ hd))

end Profile

end
end VaughtConjecture.Knight.PairedSlotEncoding

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.RecodingTriangle
section _Consolidated_007

/-! # The `3 → 2 → 1` coherence triangle of the counted recoding

**Canonicality of construction-time sharp coding under iteration.**  Coding a row's grade-one
values directly at grade one, or first coding its grade-`≤ 2` values at grade two and then coding
the resulting witness's grade-one values at grade one, gives **literally the same grade-one
witness row** (`witness_comp_eq`), the same cap code (`capCode_comp_eq`), and decoders that agree
on the generated range, the cap, bottom, and every capped transformation image
(`decode_comp_eq`, `decode_comp_cap`, `decode_comp_bot`, `capped_row_eq`).  Beyond that, the two
decoders are equal on **all** of `ExtOrd` (`compShift_eq_shift`): this global equality is
load-bearing once cross-level locality is required at arbitrary level-one meet values, which
range over the whole grade-one alphabet below the cap.

This is a regression theorem for the recoding algebra of `Knight/CountedRecoding.lean`, not a
load-bearing interface: it certifies that iterated recoding introduces no path dependence, so a
triangular recursive construction may recode each lower level from whichever adjacent level it
likes.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## The triangle

**Acceptance test** (reviewer, 2026-09-05): (1) direct and composite grade-one codes
agree on the generated value set; (2) the composite decoder equals the direct decoder on the
generated range, at the cap, and at `⊥`; (3) the transformation conclusions agree after capping;
(4) equality on the whole alphabet only as a bonus.

**Setting.**  A level-three row `F` on proper cells (values `⊥` or ordinals, self-visible at
each cell's grade, grades positive).  Write `S l` for its nonbottom values at cells of grade
`≤ l` and `φ := code 2 (S 2)` for the level-two coding of a value.

* **Direct route**: the grade-one witness of `F` codes each grade-one value `v ∈ S 1` as
  `code 1 (S 1) v`, decoded by `shift 1 (S 1) γ`.
* **Composite route**: the level-two witness `w₂` codes each value `u ∈ S 2` as `φ u`; its own
  grade-one values are `φ '' S 1` (`valuesAt_witness`), and its grade-one witness codes
  `φ v` as `code 1 (φ '' S 1) (φ v)`, decoded by `shift 1 (φ '' S 1) γ₂` (cap `γ₂ := capCode 2`)
  and then by `shift 2 (S 2) γ`.

**The key lemma** (`key_code_eq_psi`, `psi_strictMonoOn`): the grade-one key of `φ u` is the
image of the grade-one key of `u` under a map `ψ` that is strictly monotone on the grade-one keys
of `S 1` — because `φ` preserves finite parts up to `2`, hence the grade-one key partition (same
`ω`-block for finite part `1`, atomic for finite part `≥ 2`) and its order.  Therefore the key
counts agree (`blockOf_code_eq`) and so do the codes (`code_comp_eq`, acceptance 1): **the
composite grade-one witness is literally the direct one**.

(2) `decode_comp_eq` (generated range), `decode_comp_cap` (the cap), `decode_comp_bot`;
(3) `capped_row_eq`: the capped transformation images of the (common) witness row agree.
No independently chosen enumeration enters: every code is a count over a key set.

Construction-private (not root-exported).  Reviewer scout (2026-09-06), graduated as a
canonicality/regression theorem; the load-bearing interface is `Knight/CountedRecoding.lean`. -/

section Triangle

variable {P : Type*} [Fintype P] [DecidableEq P] (gradeP : P → ℕ)

/-- The ordinal under a nonbottom, non-top extended value (`0` otherwise). -/
def toOrd : ExtOrd → Ordinal.{0}
  | some (some α) => α
  | _ => 0

@[simp] theorem toOrd_ofOrd (α : Ordinal.{0}) : toOrd (ofOrd α) = α := rfl

/-- The nonbottom values of a row at cells of grade `≤ l`, as ordinals. -/
noncomputable def valuesAt (F : P → ExtOrd) (l : ℕ) : Finset Ordinal.{0} :=
  (((Finset.univ.filter fun c => gradeP c ≤ l).image F).filter fun x => x ≠ ⊥ ∧ x ≠ ⊤).image toOrd

omit [DecidableEq P] in
theorem mem_valuesAt {F : P → ExtOrd} {l : ℕ} {v : Ordinal.{0}} :
    v ∈ valuesAt gradeP F l ↔ ∃ c, gradeP c ≤ l ∧ F c = ofOrd v := by
  unfold valuesAt
  constructor
  · intro h
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp h
    obtain ⟨hx1, hx2, hx3⟩ := Finset.mem_filter.mp hx
    obtain ⟨c, hc, rfl⟩ := Finset.mem_image.mp hx1
    refine ⟨c, (Finset.mem_filter.mp hc).2, ?_⟩
    rcases ExtOrd.cases (F c) with h | h | ⟨α, h⟩
    · exact absurd h hx2
    · exact absurd h hx3
    · rw [h]; exact (congrArg ofOrd (toOrd_ofOrd α)).symm
  · rintro ⟨c, hc, hF⟩
    refine Finset.mem_image.mpr ⟨ofOrd v, Finset.mem_filter.mpr ⟨Finset.mem_image.mpr
      ⟨c, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc⟩, hF⟩, ofOrd_ne_bot v, ofOrd_ne_top v⟩, rfl⟩

/-- The grade-`l` witness row of `F` over a value set `S`: the code at cells of grade `≤ l` with
a nonbottom value, `⊥` elsewhere. -/
noncomputable def witnessRow (F : P → ExtOrd) (l : ℕ) (S : Finset Ordinal.{0}) (c : P) : ExtOrd :=
  if gradeP c ≤ l then
    (match F c with
      | some (some α) => ofOrd (code l S α)
      | _ => ⊥)
  else ⊥

omit [Fintype P] [DecidableEq P] in
theorem witnessRow_ofOrd {F : P → ExtOrd} {l : ℕ} {S : Finset Ordinal.{0}} {c : P}
    (hc : gradeP c ≤ l) {α : Ordinal.{0}} (hF : F c = ofOrd α) :
    witnessRow gradeP F l S c = ofOrd (code l S α) := by
  unfold witnessRow; rw [ite_eq_left hc, hF]; rfl

omit [Fintype P] [DecidableEq P] in
theorem witnessRow_bot {F : P → ExtOrd} {l : ℕ} {S : Finset Ordinal.{0}} {c : P}
    (hc : gradeP c ≤ l) (hF : F c = ⊥) : witnessRow gradeP F l S c = ⊥ := by
  unfold witnessRow; rw [ite_eq_left hc, hF]

/-- A row whose values are self-visible at their cells' grades, with positive grades and no `⊤`. -/
structure OrderlyRow (F : P → ExtOrd) : Prop where
  pos : ∀ c, 1 ≤ gradeP c
  vis : ∀ c, SelfVis (gradeP c) (F c)
  ne_top : ∀ c, F c ≠ ⊤

variable {gradeP}

omit [DecidableEq P] in
/-- The values of `F` at grade-one cells have finite part `≥ 1`. -/
theorem finitePart_pos_of_mem {F : P → ExtOrd} (hF : OrderlyRow gradeP F) {v : Ordinal.{0}}
    (hv : v ∈ valuesAt gradeP F 1) : 1 ≤ finitePart v := by
  obtain ⟨c, hc, hFc⟩ := (mem_valuesAt gradeP).mp hv
  have h := hF.vis c
  rw [hFc, selfVis_ofOrd_iff] at h
  exact (hF.pos c).trans h

omit [DecidableEq P] in
theorem valuesAt_mono {F : P → ExtOrd} {l l' : ℕ} (h : l ≤ l') :
    valuesAt gradeP F l ⊆ valuesAt gradeP F l' := by
  intro v hv
  obtain ⟨c, hc, hFc⟩ := (mem_valuesAt gradeP).mp hv
  exact (mem_valuesAt gradeP).mpr ⟨c, hc.trans h, hFc⟩

omit [DecidableEq P] in
/-- **The grade-one values of the level-two witness are the level-two codes of the grade-one
values of `F`.** -/
theorem valuesAt_witness (F : P → ExtOrd) :
    valuesAt gradeP (witnessRow gradeP F 2 (valuesAt gradeP F 2)) 1 =
      (valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)) := by
  ext u
  rw [mem_valuesAt, Finset.mem_image]
  constructor
  · rintro ⟨c, hc, hw⟩
    unfold witnessRow at hw
    rw [ite_eq_left (by omega)] at hw
    rcases hF : F c with _ | _ | α
    · rw [hF] at hw
      change (⊥ : ExtOrd) = ofOrd u at hw
      exact absurd hw.symm (ofOrd_ne_bot u)
    · rw [hF] at hw
      change (⊥ : ExtOrd) = ofOrd u at hw
      exact absurd hw.symm (ofOrd_ne_bot u)
    · rw [hF] at hw
      have : ofOrd (code 2 (valuesAt gradeP F 2) α) = ofOrd u := hw
      rw [ofOrd_inj] at this
      exact ⟨α, (mem_valuesAt gradeP).mpr ⟨c, hc, hF⟩, this⟩
  · rintro ⟨v, hv, rfl⟩
    obtain ⟨c, hc, hFc⟩ := (mem_valuesAt gradeP).mp hv
    exact ⟨c, hc, witnessRow_ofOrd gradeP (by omega) hFc⟩

/-! ### The key lemma: level-two coding preserves the grade-one key structure -/

section KeyLemma

variable (S₂ : Finset Ordinal.{0})

/-- The image of a grade-one key under level-two coding. -/
noncomputable def psi (κ : Ordinal.{0}) : Ordinal.{0} :=
  if finitePart κ = 0 then Ordinal.omega0 * (blockOfKey 2 S₂ κ : ℕ)
  else Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 κ) : ℕ) + 2

/-- `keyOrd 2 u` for a value with finite part `≤ 2` is its `ω`-block. -/
theorem keyOrd_two_of_le {u : Ordinal.{0}} (h : finitePart u ≤ 2) : keyOrd 2 u = limitPart u := by
  unfold keyOrd; rw [ite_eq_left h]

theorem keyOrd_two_of_gt {u : Ordinal.{0}} (h : 2 < finitePart u) : keyOrd 2 u = u := by
  unfold keyOrd; rw [ite_eq_right (by omega)]

theorem keyOrd_one_of_eq_one {u : Ordinal.{0}} (h : finitePart u = 1)
    : keyOrd 1 u = limitPart u := by
  unfold keyOrd; rw [ite_eq_left (by omega)]

theorem keyOrd_one_of_ge_two {u : Ordinal.{0}} (h : 2 ≤ finitePart u) : keyOrd 1 u = u := by
  unfold keyOrd; rw [ite_eq_right (by omega)]

/-- **The grade-one key of `φ u` is `ψ` of the grade-one key of `u`** (for `fp u ≥ 1`). -/
theorem key_code_eq_psi {u : Ordinal.{0}} (hu : 1 ≤ finitePart u) :
    keyOrd 1 (code 2 S₂ u) = psi S₂ (keyOrd 1 u) := by
  unfold code
  rcases Nat.lt_or_ge (finitePart u) 2 with h1 | h2
  · have hfp : finitePart u = 1 := by omega
    rw [keyOrd_one_of_eq_one hfp]
    have hmin : min (finitePart u) 2 = 1 := by rw [hfp]; rfl
    rw [hmin]
    unfold psi
    rw [ite_eq_left (finitePart_limitPart u)]
    unfold blockOf
    rw [keyOrd_two_of_le (by omega)]
    rw [keyOrd_one_of_eq_one (by rw [finitePart_mul_add])]
    rw [limitPart_mul_add]
  · rw [keyOrd_one_of_ge_two h2]
    have hmin : min (finitePart u) 2 = 2 := min_eq_right h2
    rw [hmin]
    unfold psi
    rw [ite_eq_right (by omega)]
    unfold blockOf
    rw [keyOrd_one_of_ge_two (by rw [finitePart_mul_add])]
    norm_cast

theorem keyOrd_two_le_of_le {u u' : Ordinal.{0}} (h : u ≤ u') : keyOrd 2 u ≤ keyOrd 2 u' := by
  unfold keyOrd
  split_ifs with h1 h2 h2
  · exact limitPart_mono h
  · exact (limitPart_le u).trans h
  · -- `fp u > 2 ≥ fp u'`, so `u < lp u'`
    rcases lt_or_ge (limitPart u) (limitPart u') with hlt | hge
    · rw [← limitPart_add_finitePart u]
      exact limitPart_add_nat_le_of_lt hlt _
    · have heq : limitPart u = limitPart u' := le_antisymm (limitPart_mono h) hge
      have := finitePart_le_of_le_of_limitPart_eq h heq
      omega
  · exact h

theorem psi_of_fp_one {u : Ordinal.{0}} (h : finitePart u = 1) :
    psi S₂ (keyOrd 1 u) = Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u) : ℕ) := by
  rw [keyOrd_one_of_eq_one h]
  unfold psi
  rw [ite_eq_left (finitePart_limitPart u), keyOrd_two_of_le (by omega)]

theorem psi_of_fp_ge_two {u : Ordinal.{0}} (h : 2 ≤ finitePart u) :
    psi S₂ (keyOrd 1 u) = Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u) : ℕ) + 2 := by
  rw [keyOrd_one_of_ge_two h]
  unfold psi
  rw [ite_eq_right (by omega)]

/-- Strict order of grade-one keys reflects to the values (for finite parts `≥ 1`). -/
theorem lt_of_keyOrd_one_lt {u u' : Ordinal.{0}} (hu : 1 ≤ finitePart u) (hu' : 1 ≤ finitePart u')
    (h : keyOrd 1 u < keyOrd 1 u') : u < u' := by
  have hne : u ≠ u' := by rintro rfl; exact lt_irrefl _ h
  rcases Nat.lt_or_ge (finitePart u) 2 with h1 | h2
  · have hfp : finitePart u = 1 := by omega
    rw [keyOrd_one_of_eq_one hfp] at h
    rcases Nat.lt_or_ge (finitePart u') 2 with h1' | h2'
    · have hfp' : finitePart u' = 1 := by omega
      rw [keyOrd_one_of_eq_one hfp'] at h
      have h1le := limitPart_add_nat_le_of_lt h 1
      have hu'eq : limitPart u' + ((1 : ℕ) : Ordinal) = u' := by
        have := limitPart_add_finitePart u'; rwa [hfp'] at this
      calc u = limitPart u + (finitePart u : ℕ) := (limitPart_add_finitePart u).symm
        _ = limitPart u + ((1 : ℕ) : Ordinal) := by rw [hfp]
        _ ≤ limitPart u' := h1le
        _ < limitPart u' + ((1 : ℕ) : Ordinal) := by
          rw [Nat.cast_one]; exact Order.lt_add_one_iff.mpr le_rfl
        _ = u' := hu'eq
    · rw [keyOrd_one_of_ge_two h2'] at h
      -- `lp u < u'`, `u = lp u + 1`, `u ≠ u'`
      rcases lt_or_ge (limitPart u) (limitPart u') with hlt | hge
      · refine lt_of_le_of_ne ?_ hne
        calc u = limitPart u + (finitePart u : ℕ) := (limitPart_add_finitePart u).symm
          _ ≤ limitPart u' := limitPart_add_nat_le_of_lt hlt _
          _ ≤ u' := limitPart_le u'
      · have hle : limitPart u ≤ limitPart u' := by
          have := limitPart_mono h.le
          rwa [limitPart_idem] at this
        have heq : limitPart u = limitPart u' := le_antisymm hle hge
        exact lt_of_le_of_ne (le_of_finitePart_le heq (by omega)) hne
  · rw [keyOrd_one_of_ge_two h2] at h
    rcases Nat.lt_or_ge (finitePart u') 2 with h1' | h2'
    · have hfp' : finitePart u' = 1 := by omega
      rw [keyOrd_one_of_eq_one hfp'] at h
      exact h.trans_le (limitPart_le u')
    · rw [keyOrd_one_of_ge_two h2'] at h
      exact h

/-- **`ψ` is strictly monotone on the grade-one keys of values of `S₂` with finite part `≥ 1`.** -/
theorem psi_lt_psi {u u' : Ordinal.{0}} (hu : 1 ≤ finitePart u) (hu' : 1 ≤ finitePart u')
    (hu₂ : u ∈ S₂) (hu'₂ : u' ∈ S₂) (h : keyOrd 1 u < keyOrd 1 u') :
    psi S₂ (keyOrd 1 u) < psi S₂ (keyOrd 1 u') := by
  have huu' : u < u' := lt_of_keyOrd_one_lt hu hu' h
  have hk2 : keyOrd 2 u ≤ keyOrd 2 u' := keyOrd_two_le_of_le huu'.le
  have hb : blockOfKey 2 S₂ (keyOrd 2 u) ≤ blockOfKey 2 S₂ (keyOrd 2 u') := blockOfKey_mono 2 S₂ hk2
  rcases Nat.lt_or_ge (blockOfKey 2 S₂ (keyOrd 2 u)) (blockOfKey 2 S₂ (keyOrd 2 u')) with hlt | hge
  · -- different level-two blocks: `ω·b + 2 < ω·(b + 1) ≤ ω·b'`
    have hupper : psi S₂ (keyOrd 1 u) ≤ Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u)
        : ℕ) + 2 := by
      rcases Nat.lt_or_ge (finitePart u) 2 with h1 | h2
      · rw [psi_of_fp_one S₂ (by omega)]; exact le_self_add
      · rw [psi_of_fp_ge_two S₂ h2]
    have hlower : Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u') : ℕ) ≤ psi S₂ (keyOrd 1 u') := by
      rcases Nat.lt_or_ge (finitePart u') 2 with h1 | h2
      · rw [psi_of_fp_one S₂ (by omega)]
      · rw [psi_of_fp_ge_two S₂ h2]; exact le_self_add
    refine hupper.trans_lt (lt_of_lt_of_le ?_ hlower)
    calc Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u) : ℕ) + 2
        < Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u) : ℕ) + Ordinal.omega0 := by
          exact (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 2)
      _ = Ordinal.omega0 * ((blockOfKey 2 S₂ (keyOrd 2 u) + 1 : ℕ) : Ordinal) := by
          rw [Nat.cast_succ, mul_add, mul_one]
      _ ≤ Ordinal.omega0 * (blockOfKey 2 S₂ (keyOrd 2 u') : ℕ) := by
          gcongr; exact_mod_cast hlt
  · -- same level-two block: same level-two key, so `fp u = 1`, `fp u' = 2`, same `ω`-block
    have hbe : blockOfKey 2 S₂ (keyOrd 2 u) = blockOfKey 2 S₂ (keyOrd 2 u') := le_antisymm hb hge
    have hke : keyOrd 2 u = keyOrd 2 u' :=
      blockOfKey_injOn 2 S₂ (keyOrd_mem_keys 2 S₂ hu₂) (keyOrd_mem_keys 2 S₂ hu'₂) hbe
    have hfu : finitePart u ≤ 2 := by
      by_contra hgt
      rw [keyOrd_two_of_gt (by omega)] at hke
      rcases Nat.lt_or_ge (finitePart u') 3 with h3 | h3
      · rw [keyOrd_two_of_le (by omega)] at hke
        have := congrArg finitePart hke
        rw [finitePart_limitPart] at this
        omega
      · rw [keyOrd_two_of_gt (by omega)] at hke
        exact absurd hke (ne_of_lt huu')
    have hfu' : finitePart u' ≤ 2 := by
      by_contra hgt
      rw [keyOrd_two_of_le hfu, keyOrd_two_of_gt (by omega)] at hke
      have := congrArg finitePart hke
      rw [finitePart_limitPart] at this
      omega
    rw [keyOrd_two_of_le hfu, keyOrd_two_of_le hfu'] at hke
    have hfpl := finitePart_le_of_le_of_limitPart_eq huu'.le hke
    have hne : finitePart u ≠ finitePart u' := by
      intro heq
      exact absurd (le_antisymm huu'.le (le_of_finitePart_le hke.symm heq.symm.le)) (ne_of_lt huu')
    have hfu1 : finitePart u = 1 := by omega
    have hfu2 : finitePart u' = 2 := by omega
    rw [psi_of_fp_one S₂ hfu1, psi_of_fp_ge_two S₂ (by omega), keyOrd_two_of_le hfu,
      keyOrd_two_of_le hfu', hke]
    exact lt_add_of_pos_right _ (by exact_mod_cast (Nat.succ_pos 1))

end KeyLemma

/-! ### Composition: the composite grade-one witness is the direct one -/

section Composition

variable {F : P → ExtOrd}

omit [DecidableEq P] in
theorem keys_image (hF : OrderlyRow gradeP F) :
    keys 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2))) =
      (keys 1 (valuesAt gradeP F 1)).image (psi (valuesAt gradeP F 2)) := by
  unfold keys
  rw [Finset.image_image, Finset.image_image]
  apply Finset.image_congr
  intro v hv
  exact key_code_eq_psi _ (finitePart_pos_of_mem hF (Finset.mem_coe.mp hv))

omit [DecidableEq P] in
theorem psi_strictMonoOn (hF : OrderlyRow gradeP F) :
    StrictMonoOn (psi (valuesAt gradeP F 2)) (keys 1 (valuesAt gradeP F 1)) := by
  intro κ hκ κ' hκ' hlt
  obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hκ)
  obtain ⟨u', hu', rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hκ')
  exact psi_lt_psi _ (finitePart_pos_of_mem hF hu) (finitePart_pos_of_mem hF hu')
    (valuesAt_mono (by omega) hu) (valuesAt_mono (by omega) hu') hlt

omit [DecidableEq P] in
/-- **The key counts agree**: the block of `ψ κ` in the composite key set is the block of `κ` in
the direct one. -/
theorem blockOfKey_psi (hF : OrderlyRow gradeP F) {κ : Ordinal.{0}}
    (hκ : κ ∈ keys 1 (valuesAt gradeP F 1)) :
    blockOfKey 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))
        (psi (valuesAt gradeP F 2) κ) =
      blockOfKey 1 (valuesAt gradeP F 1) κ := by
  unfold blockOfKey
  rw [keys_image hF]
  have hmono := psi_strictMonoOn hF
  have hfilt : ((keys 1 (valuesAt gradeP F 1)).image (psi (valuesAt gradeP F 2))).filter
      (fun κ' => κ' ≤ psi (valuesAt gradeP F 2) κ) =
      ((keys 1 (valuesAt gradeP F 1)).filter fun κ'' =>
          κ'' ≤ κ).image (psi (valuesAt gradeP F 2)) := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_image]
    constructor
    · rintro ⟨⟨κ'', hκ'', rfl⟩, hle⟩
      exact ⟨κ'', ⟨hκ'', (hmono.le_iff_le (Finset.mem_coe.mpr hκ'')
          (Finset.mem_coe.mpr hκ)).mp hle⟩,
        rfl⟩
    · rintro ⟨κ'', ⟨hκ'', hle⟩, rfl⟩
      exact ⟨⟨κ'', hκ'', rfl⟩,
        hmono.monotoneOn (Finset.mem_coe.mpr hκ'') (Finset.mem_coe.mpr hκ) hle⟩
  rw [hfilt, Finset.card_image_of_injOn
    (hmono.injOn.mono (Finset.coe_subset.mpr (Finset.filter_subset _ _)))]

omit [DecidableEq P] in
/-- **Acceptance (1): the composite grade-one code of a grade-one value is the direct one.** -/
theorem code_comp_eq (hF : OrderlyRow gradeP F) {v : Ordinal.{0}} (hv : v ∈ valuesAt gradeP F 1) :
    code 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))
        (code 2 (valuesAt gradeP F 2) v) =
      code 1 (valuesAt gradeP F 1) v := by
  have hfp := finitePart_pos_of_mem hF hv
  have h1 : blockOf 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))
      (code 2 (valuesAt gradeP F 2) v) = blockOf 1 (valuesAt gradeP F 1) v := by
    unfold blockOf
    rw [key_code_eq_psi _ hfp, blockOfKey_psi hF (keyOrd_mem_keys 1 _ hv)]
  have h2 : finitePart (code 2 (valuesAt gradeP F 2) v) = min (finitePart v) 2 := by
    unfold code; rw [finitePart_mul_add]
  calc code 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))
        (code 2 (valuesAt gradeP F 2) v)
      = Ordinal.omega0 * (blockOf 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))
          (code 2 (valuesAt gradeP F 2) v) : ℕ) +
          (min (finitePart (code 2 (valuesAt gradeP F 2) v)) 1 : ℕ) := rfl
    _ = Ordinal.omega0 * (blockOf 1 (valuesAt gradeP F 1) v : ℕ) + (min (finitePart v) 1 : ℕ) := by
        rw [h1, h2]
        congr 1
        exact Nat.cast_inj.mpr (by omega)
    _ = code 1 (valuesAt gradeP F 1) v := rfl

omit [DecidableEq P] in
/-- The composite value set has the same number of keys, hence the same cap code. -/
theorem card_keys_comp (hF : OrderlyRow gradeP F) :
    (keys 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))).card =
      (keys 1 (valuesAt gradeP F 1)).card := by
  rw [keys_image hF, Finset.card_image_of_injOn (psi_strictMonoOn hF).injOn]

omit [DecidableEq P] in
theorem capCode_comp_eq (hF : OrderlyRow gradeP F) :
    capCode 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2))) =
      capCode 1 (valuesAt gradeP F 1) := by
  unfold capCode; rw [card_keys_comp hF]

omit [DecidableEq P] in
/-- **The composite grade-one witness row is literally the direct one.** -/
theorem witness_comp_eq (hF : OrderlyRow gradeP F) :
    witnessRow gradeP (witnessRow gradeP F 2 (valuesAt gradeP F 2)) 1
        (valuesAt gradeP (witnessRow gradeP F 2 (valuesAt gradeP F 2)) 1) =
      witnessRow gradeP F 1 (valuesAt gradeP F 1) := by
  funext c
  rw [valuesAt_witness]
  by_cases hc : gradeP c ≤ 1
  · rcases hFc : F c with _ | _ | α
    · rw [witnessRow_bot gradeP hc hFc, witnessRow_bot gradeP hc (witnessRow_bot gradeP
        (by omega) hFc)]
    · exact absurd hFc (hF.ne_top c)
    · have hα : F c = ofOrd α := hFc
      rw [witnessRow_ofOrd gradeP hc hα,
        witnessRow_ofOrd gradeP hc (witnessRow_ofOrd gradeP (by omega) hα),
        code_comp_eq hF ((mem_valuesAt gradeP).mpr ⟨c, hc, hα⟩)]
  · unfold witnessRow; rw [ite_eq_right hc, ite_eq_right hc]

/-! ### Decoder agreement on the generated range, the cap, and bottom -/

variable (γ : ExtOrd)

/-- The composite decoder: level-one codes to level-two codes (cap `capCode 2`), then to values. -/
noncomputable def compShift : ExtOrd → ExtOrd :=
  fun x => shift 2 (valuesAt gradeP F 2) γ
    (shift 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2)))
      (ofOrd (capCode 2 (valuesAt gradeP F 2))) x)

omit [DecidableEq P] in
/-- **Acceptance (2), generated range.** -/
theorem decode_comp_eq (hF : OrderlyRow gradeP F) {v : Ordinal.{0}} (hv : v ∈ valuesAt gradeP F 1) :
    compShift (gradeP := gradeP) (F := F) γ (ofOrd (code 1 (valuesAt gradeP F 1) v)) = ofOrd v ∧
    shift 1 (valuesAt gradeP F 1) γ (ofOrd (code 1 (valuesAt gradeP F 1) v)) = ofOrd v := by
  refine ⟨?_, shift_code 1 _ γ hv⟩
  unfold compShift
  rw [← code_comp_eq hF hv, shift_code 1 _ _ (Finset.mem_image_of_mem _ hv),
    shift_code 2 _ γ (valuesAt_mono (by omega) hv)]

omit [DecidableEq P] in
/-- **Acceptance (2), the cap.** -/
theorem decode_comp_cap (hF : OrderlyRow gradeP F) :
    compShift (gradeP := gradeP) (F := F) γ (ofOrd (capCode 1 (valuesAt gradeP F 1))) = γ ∧
    shift 1 (valuesAt gradeP F 1) γ (ofOrd (capCode 1 (valuesAt gradeP F 1))) = γ := by
  refine ⟨?_, shift_capCode 1 _ γ⟩
  unfold compShift
  rw [← capCode_comp_eq hF, shift_capCode 1, shift_capCode 2]

omit [DecidableEq P] in
/-- **Acceptance (2), bottom.** -/
theorem decode_comp_bot :
    compShift (gradeP := gradeP) (F := F) γ ⊥ = ⊥ ∧ shift 1 (valuesAt gradeP F 1) γ ⊥ = ⊥ :=
  ⟨by unfold compShift; rw [shift_bot, shift_bot], shift_bot 1 _ γ⟩

omit [DecidableEq P] in
/-- **Acceptance (3): the two decoders agree on the whole witness row**, hence on every capped
transformation image of it. -/
theorem decode_comp_witness (hF : OrderlyRow gradeP F) (c : P) :
    compShift (gradeP := gradeP) (F := F) γ (witnessRow gradeP F 1 (valuesAt gradeP F 1) c) =
      shift 1 (valuesAt gradeP F 1) γ (witnessRow gradeP F 1 (valuesAt gradeP F 1) c) := by
  by_cases hc : gradeP c ≤ 1
  · rcases hFc : F c with _ | _ | α
    · rw [witnessRow_bot gradeP hc hFc, (decode_comp_bot γ).1, (decode_comp_bot γ).2]
    · exact absurd hFc (hF.ne_top c)
    · have hα : F c = ofOrd α := hFc
      have hv := (mem_valuesAt gradeP).mpr ⟨c, hc, hα⟩
      rw [witnessRow_ofOrd gradeP hc hα, (decode_comp_eq γ hF hv).1, (decode_comp_eq γ hF hv).2]
  · have hb : witnessRow gradeP F 1 (valuesAt gradeP F 1) c = ⊥ := by
      unfold witnessRow; rw [ite_eq_right hc]
    rw [hb, (decode_comp_bot γ).1, (decode_comp_bot γ).2]

omit [DecidableEq P] in
theorem capped_row_eq (hF : OrderlyRow gradeP F) (g : ℕ → ExtOrd) (c : P) :
    min (compShift (gradeP := gradeP) (F := F) γ (witnessRow gradeP F 1 (valuesAt gradeP F 1) c))
        (g (gradeP c)) =
      min (shift 1 (valuesAt gradeP F 1) γ (witnessRow gradeP F 1 (valuesAt gradeP F 1) c))
        (g (gradeP c)) := by
  rw [decode_comp_witness γ hF c]

end Composition

/-! ### Global decoder equality

Load-bearing once locality is required at arbitrary level-one meet values (the mixed square of
`Knight/ThreeLevelFragment.lean`): the composite decoder equals the direct decoder on **all** of
`ExtOrd`, block by block through the key correspondence. -/

section Global

variable {F : P → ExtOrd}

theorem decodeIn_of_fp_zero (l : ℕ) {κ : Ordinal.{0}} (h : finitePart κ = 0) (j : ℕ) :
    decodeIn l κ j = κ + (min j l : ℕ) := by
  unfold decodeIn; rw [ite_eq_left h]

theorem decodeIn_of_fp_ne (l : ℕ) {κ : Ordinal.{0}} (h : finitePart κ ≠ 0) (j : ℕ) :
    decodeIn l κ j = κ := by
  unfold decodeIn; rw [ite_eq_right h]

omit [DecidableEq P] in
/-- On the block of a grade-one key, composite decoding agrees with direct decoding. -/
theorem shift_two_decodeIn_psi (hF : OrderlyRow gradeP F) {κ : Ordinal.{0}}
    (hκ : κ ∈ keys 1 (valuesAt gradeP F 1)) (γ : ExtOrd) (j : ℕ) :
    shift 2 (valuesAt gradeP F 2) γ (ofOrd (decodeIn 1 (psi (valuesAt gradeP F 2) κ) j)) =
      ofOrd (decodeIn 1 κ j) := by
  obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hκ
  have hfp := finitePart_pos_of_mem hF hv
  have hv₂ : v ∈ valuesAt gradeP F 2 := valuesAt_mono (by omega) hv
  rcases Nat.lt_or_ge (finitePart v) 2 with h1 | h2
  · -- `fp v = 1`: an `ω`-block key
    have hfp1 : finitePart v = 1 := by omega
    rw [psi_of_fp_one _ hfp1, keyOrd_two_of_le (by omega), keyOrd_one_of_eq_one hfp1]
    have hk2 : limitPart v ∈ keys 2 (valuesAt gradeP F 2) := by
      have := keyOrd_mem_keys 2 (valuesAt gradeP F 2) hv₂
      rwa [keyOrd_two_of_le (by omega)] at this
    set b := blockOfKey 2 (valuesAt gradeP F 2) (limitPart v) with hb
    rw [decodeIn_of_fp_zero 1 (finitePart_mul _), shift_ofOrd, blockIdx_mul_add]
    have hble : b ≤ (keys 2 (valuesAt gradeP F 2)).card := blockOfKey_le _ _ _
    rw [ite_eq_right (fun h => absurd (by exact_mod_cast h
        : (keys 2 (valuesAt gradeP F 2)).card + 1 ≤ b)
      (by omega))]
    rw [keyAt_eq_of_mem 2 _ hk2]
    simp only
    rw [finitePart_mul_add, decodeIn_of_fp_zero 2 (finitePart_limitPart v),
      decodeIn_of_fp_zero 1 (finitePart_limitPart v)]
    congr 2
    exact Nat.cast_inj.mpr (by omega)
  · -- `fp v ≥ 2`: an atomic grade-one key
    rw [psi_of_fp_ge_two _ h2, keyOrd_one_of_ge_two h2]
    set b := blockOfKey 2 (valuesAt gradeP F 2) (keyOrd 2 v) with hb
    have hfp2 : finitePart (Ordinal.omega0 * (b : ℕ) + 2) = 2 := by
      have := finitePart_mul_add b 2; rwa [Nat.cast_ofNat] at this
    have hbi : blockIdx (Ordinal.omega0 * (b : ℕ) + 2) = b := by
      have := blockIdx_mul_add b 2; rwa [Nat.cast_ofNat] at this
    rw [decodeIn_of_fp_ne 1 (by rw [hfp2]; omega), shift_ofOrd, hbi]
    have hble : b ≤ (keys 2 (valuesAt gradeP F 2)).card := blockOfKey_le _ _ _
    rw [ite_eq_right (fun h => absurd (by exact_mod_cast h
        : (keys 2 (valuesAt gradeP F 2)).card + 1 ≤ b)
      (by omega))]
    rw [keyAt_eq_of_mem 2 _ (keyOrd_mem_keys 2 _ hv₂)]
    simp only
    rw [hfp2, decodeIn_of_fp_ne 1 (by omega)]
    rcases Nat.lt_or_ge (finitePart v) 3 with h3 | h3
    · have hfp2' : finitePart v = 2 := by omega
      rw [keyOrd_two_of_le (by omega), decodeIn_of_fp_zero 2 (finitePart_limitPart v)]
      congr 1
      conv_rhs => rw [← limitPart_add_finitePart v]
      rw [hfp2']
      rfl
    · rw [keyOrd_two_of_gt (by omega), decodeIn_of_fp_ne 2 (by omega)]

omit [DecidableEq P] in
/-- **Global decoder equality**: the composite decoder is the direct one on all of `ExtOrd`. -/
theorem compShift_eq_shift (hF : OrderlyRow gradeP F) (γ : ExtOrd) (x : ExtOrd) :
    compShift (gradeP := gradeP) (F := F) γ x = shift 1 (valuesAt gradeP F 1) γ x := by
  unfold compShift
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [shift_bot, shift_bot, shift_bot]
  · rw [shift_top, shift_top, shift_capCode]
  · have hK := card_keys_comp hF
    rw [shift_ofOrd 1 _ _ α]
    rw [shift_ofOrd 1 (valuesAt gradeP F 1) γ α]
    rw [hK]
    split_ifs with h
    · exact shift_capCode 2 _ γ
    · obtain ⟨n, hn, hnle⟩ := exists_nat_of_lt_card 1 (valuesAt gradeP F 1) (not_le.mp h)
      rw [hn]
      rcases Nat.eq_zero_or_pos n with rfl | hpos
      · rw [Nat.cast_zero, keyAt_zero, keyAt_zero]
        exact shift_bot 2 _ γ
      · obtain ⟨κ, hκ, hk, hbκ⟩ := keyAt_nat_eq_some 1 (valuesAt gradeP F 1) hpos hnle
        have hψ : keyAt 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2))) n =
            some (psi (valuesAt gradeP F 2) κ) := by
          have hmem : psi (valuesAt gradeP F 2) κ ∈
              keys 1 ((valuesAt gradeP F 1).image (code 2 (valuesAt gradeP F 2))) := by
            rw [keys_image hF]; exact Finset.mem_image_of_mem _ hκ
          have := keyAt_eq_of_mem 1 _ hmem
          rw [blockOfKey_psi hF hκ, hbκ] at this
          exact this
        rw [hk, hψ]
        simp only
        exact shift_two_decodeIn_psi hF hκ γ (finitePart α)

end Global

end Triangle

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.RowFactorization
section _Consolidated_008

/-! # Whole-lower-row factorization through an owned witness gives mixed-grade locality

Consistency of a designed row at a higher-grade cell `x` asks, at every lower controller `y`, for
a transformation of the row of `y` onto the row of `x` capped at `E_x(y)`.  Rather than a list of
mixed-grade equations, the invariant proposed in simplify.md §8 is **factorization of the entire
lower row through an owned lower witness**: `x` designates, at each lower grade `j`, a witness
`w` of grade `j` over its whole scope and a monotone **decoder** `Dec` with

    E_x(z) = Dec (E_w(z))       for every cell `z` of grade at most `j`.               (13)

If the same-grade rows of `w` and `y` agree below their meet value `a = E_w(y)`,

    min (E_w(z), a) = min (E_y(z), a)       for every `z` below `y`,                  (14)

then, since `E_x(y) = Dec a` and `Dec` is monotone (so preserves minima),

    min (E_x(z), E_x(y)) = Dec (min (E_w(z), a)) = Dec (min (E_y(z), a))
                         = min (Dec (E_y(z)), Dec a),                                  (15)

which **is** the locality witness at `y`: shifter `Dec`, step suppressor with cap `Dec a` up to
grade `j` (`⊥` above), self-visible because `Dec a = E_x(y)` is a label of a grade-`j` cell of
an orderly row.  `locality_of_factorization` proves this; `consistent_of_factorization` packages
it: a row whose every lower controller is served by some owned witness and decoder in this way
respects the semantics on its lower set — the consistency half of arbitrary-depth assembly under
the stated representation invariants.  Cap closure, availability toward full scope, and
bountifulness are not addressed.

The decoder hypotheses are exactly the clauses of a Def. 2.3.9 shifter under the cap: `Dec ⊥ =
⊥`, monotone, with `⊥` outputs stable under visibility replacement of the input (so that the
suppressor's `⊥` above grade `j` is compatible with clause 5; the counted decoder of
`Knight/CountedRecoding.lean` sends its whole zero block to `⊥`, so it does not reflect `⊥`),
and commuting with visibility replacement at thresholds `≤ j` under the cap.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open CellScheme Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-! ## Step suppressors and decoders -/

/-- The **step suppressor** with cap `c` at grades `≤ j` and `⊥` above. -/
def stepSuppressor (j : ℕ) (c : ExtOrd) (i : ℕ) : ExtOrd := if i ≤ j then c else ⊥

theorem stepSuppressor_of_le {j : ℕ} {c : ExtOrd} {i : ℕ} (h : i ≤ j) :
    stepSuppressor j c i = c := by
  simp [stepSuppressor, h]

theorem stepSuppressor_of_lt {j : ℕ} {c : ExtOrd} {i : ℕ} (h : j < i) :
    stepSuppressor j c i = ⊥ := by
  simp [stepSuppressor, not_le.mpr h]

/-- The step suppressor is antitone. -/
theorem stepSuppressor_anti (j : ℕ) (c : ExtOrd) {n m : ℕ} (hnm : n < m) :
    stepSuppressor j c m ≤ stepSuppressor j c n := by
  by_cases hm : m ≤ j
  · rw [stepSuppressor_of_le hm, stepSuppressor_of_le (hnm.le.trans hm)]
  · rw [stepSuppressor_of_lt (not_le.mp hm)]
    exact bot_le

/-- The step suppressor with a cap self-visible at `j` is self-visible at every grade. -/
theorem stepSuppressor_selfVis {j : ℕ} {c : ExtOrd} (hc : SelfVis j c) (n : ℕ) :
    SelfVis n (stepSuppressor j c n) := by
  by_cases hn : n ≤ j
  · rw [stepSuppressor_of_le hn]
    exact selfVis_mono hc hn
  · rw [stepSuppressor_of_lt (not_le.mp hn)]
    exact extVisibilityReplace_bot n n

/-- A **decoder** at grade `j` under the cap `c`: a shifter fixing `⊥`, monotone, reflecting `⊥`,
and commuting with visibility replacement at thresholds `≤ j` under the cap. -/
structure Decoder (j : ℕ) (c : ExtOrd) where
  /-- The decoding map. -/
  toFun : ExtOrd → ExtOrd
  /-- It fixes `⊥`. -/
  bot : toFun ⊥ = ⊥
  /-- It is monotone. -/
  mono : Monotone toFun
  /-- `⊥` outputs are stable under visibility replacement of the input. -/
  bot_evr : ∀ (a : ExtOrd) (k i : ℕ), toFun a = ⊥ → toFun (extVisibilityReplace a k i) = ⊥
  /-- Clause 5 under the cap, at thresholds `≤ j`. -/
  comm : ∀ (a : ExtOrd) (k : ℕ), k ≤ j → toFun a ≤ c → ∀ i ≤ k,
    toFun (extVisibilityReplace a k i) = extVisibilityReplace (toFun a) k i

/-! ## Factorization data at one lower controller -/

/-- The cell `z` below `x` of grade `≤ j` as a cell below the full-scope witness at grade `j`. -/
def toWitness {x : Cell D} {w : D.below (D.cell x)} {j : ℕ}
    (hw : D.cell w.1 = ((D.cell x).1, j)) (z : D.below (D.cell x)) (hz : D.grade z.1 ≤ j) :
    D.below (D.cell w.1) :=
  ⟨z.1, by rw [hw]; exact ⟨z.2.1, hz⟩⟩

@[simp] theorem toWitness_val {x : Cell D} {w : D.below (D.cell x)} {j : ℕ}
    (hw : D.cell w.1 = ((D.cell x).1, j)) (z : D.below (D.cell x)) (hz : D.grade z.1 ≤ j) :
    (toWitness hw z hz).1 = z.1 := rfl

/-- **Factorization of the row of `x` at the controller `y`** through the owned witness `w` at
grade `j` with decoder `Dec`: (13) on every cell of grade `≤ j`, and (14) below `y`. -/
structure Factorization (sem : Semantics D) (x : Cell D) (y : D.below (D.cell x)) where
  /-- The lower grade. -/
  j : ℕ
  /-- `y` has grade `j`. -/
  grade_y : D.grade y.1 = j
  /-- The owned witness. -/
  w : D.below (D.cell x)
  /-- … over the whole scope of `x`, at grade `j`. -/
  cell_w : D.cell w.1 = ((D.cell x).1, j)
  /-- The decoder, capped at `E_x(y)`. -/
  Dec : Decoder j (sem.E x y)
  /-- **(13)**: the row of `x` factors through the row of `w` on cells of grade `≤ j`. -/
  factor : ∀ (z : D.below (D.cell x)) (hz : D.grade z.1 ≤ j),
    sem.E x z = Dec.toFun (sem.E w.1 (toWitness cell_w z hz))
  /-- **(14)**: the rows of `w` and `y` agree below the meet value `a = E_w(y)`. -/
  meet : ∀ z : D.below (D.cell y.1),
    min (sem.E w.1 (toWitness cell_w (below.incl y z) (by
      rw [show D.grade (below.incl y z).1 = D.grade z.1 from rfl]
      exact (z.2.2 : D.grade z.1 ≤ D.grade y.1).trans grade_y.le)))
      (sem.E w.1 (toWitness cell_w y grade_y.le)) =
    min (sem.E y.1 z) (sem.E w.1 (toWitness cell_w y grade_y.le))

variable {sem : Semantics D} {x : Cell D} {y : D.below (D.cell x)}

/-- **(15): factorization gives the locality witness at `y`.**  The row of `y` transforms, by the
decoder and the step suppressor, onto the row of `x` capped at `E_x(y)`. -/
theorem Factorization.locality (F : Factorization sem x y) :
    TransformsTo (fun d : D.below (D.cell y.1) => D.grade d.1) (sem.E y.1)
      (fun d => min (sem.E x (below.incl y d)) (sem.E x y)) := by
  -- the meet value and the cap
  set a : ExtOrd := sem.E F.w.1 (toWitness F.cell_w y F.grade_y.le) with ha
  have hxy : sem.E x y = F.Dec.toFun a := F.factor y F.grade_y.le
  have hsv : SelfVis F.j (sem.E x y) := by
    have := sem.orderly x y
    dsimp only at this
    rw [F.grade_y] at this
    exact this.symm
  refine ⟨stepSuppressor F.j (sem.E x y), F.Dec.toFun, fun n m hnm => ?_, fun n => ?_,
    F.Dec.bot, F.Dec.mono, fun b k hbk i hik => ?_, fun d => ?_⟩
  · exact stepSuppressor_anti _ _ hnm
  · exact (stepSuppressor_selfVis hsv n).symm
  · by_cases hk : k ≤ F.j
    · rw [stepSuppressor_of_le hk] at hbk
      exact F.Dec.comm b k hk hbk i hik
    · rw [stepSuppressor_of_lt (not_le.mp hk)] at hbk
      have hb : F.Dec.toFun b = ⊥ := le_bot_iff.mp hbk
      rw [F.Dec.bot_evr b k i hb, hb, extVisibilityReplace_bot]
  · have hgr : D.grade (below.incl y d).1 ≤ F.j :=
      (d.2.2 : D.grade d.1 ≤ D.grade y.1).trans F.grade_y.le
    change min (sem.E x (below.incl y d)) (sem.E x y) =
      min (F.Dec.toFun (sem.E y.1 d)) (stepSuppressor F.j (sem.E x y) (D.grade d.1))
    have hgr' : D.grade d.1 ≤ F.j := hgr
    rw [stepSuppressor_of_le hgr', F.factor (below.incl y d) hgr]
    calc min (F.Dec.toFun (sem.E F.w.1 (toWitness F.cell_w (below.incl y d) hgr))) (sem.E x y)
        = min (F.Dec.toFun (sem.E F.w.1 (toWitness F.cell_w (below.incl y d) hgr)))
            (F.Dec.toFun a) := congrArg _ hxy
      _ = F.Dec.toFun (min (sem.E F.w.1 (toWitness F.cell_w (below.incl y d) hgr)) a) :=
            (F.Dec.mono.map_min).symm
      _ = F.Dec.toFun (min (sem.E y.1 d) a) := by rw [F.meet d]
      _ = min (F.Dec.toFun (sem.E y.1 d)) (F.Dec.toFun a) := F.Dec.mono.map_min
      _ = min (F.Dec.toFun (sem.E y.1 d)) (sem.E x y) := by rw [← hxy]

/-! ## Consistency of a factored row -/

/-- **Consistency from factorization**: a row that is orderly, is served at every lower controller
by a factorization, and has availability on its lower set, respects the semantics there. -/
theorem consistent_of_factorization (sem : Semantics D) (x : Cell D)
    (hF : ∀ y : D.below (D.cell x), Nonempty (Factorization sem x y))
    (hav : ∀ Sig Xi₀ : D.below (D.cell x), D.scope Sig.1 ⊆ D.scope Xi₀.1 →
      D.grade Sig.1 = D.grade Xi₀.1 →
      ∃ Xi : D.below (D.cell x), D.cell Xi.1 = D.cell Xi₀.1 ∧ sem.E x Sig ≤ sem.E x Xi) :
    RespectsSemanticsBelow sem (D.cell x) (sem.E x) where
  orderly := sem.orderly x
  locality y := (hF y).some.locality
  availability := hav

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.StageCappedRepair
section _Consolidated_009

/-! # Capped repair with stage-valued output

The donor's own bountifulness restores the visible face literally. Strict
truncation restores the stage bound and preserves each observation below it.
The raw repair and its historical names remain available.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FiniteCoverReceiving
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CellScheme.restrictFace
variable {α : LimitStage}

/-- Every cell of a scheme on `m` points has grade at most `m`. -/
theorem grade_le_points {m : ℕ} (D : SemScheme m) (d : Cell D.scheme) : D.scheme.grade d ≤ m :=
  (CellScheme.grade_le_card_scope _ d).trans
    ((Finset.card_le_univ _).trans_eq (Fintype.card_fin _))

/-- Every cell lies below the full index `(univ, m)`. -/
theorem gradedLe_full {m : ℕ} (D : SemScheme m) (d : Cell D.scheme) :
    GradedLe (D.scheme.cell d) (Finset.univ, m) :=
  ⟨Finset.subset_univ _, grade_le_points D d⟩

/-- Strict truncation below the stage does not change caps below the stage. -/
theorem min_truncExt_of_lt {γ : ExtOrd} (hγ : γ < ofOrd α.1) (x : ExtOrd) :
    min (truncExt α.1 x) γ = min x γ :=
  min_truncExt_of_le hγ.le x

/-- An ordinal is at most its sum with a natural number. -/
theorem le_add_nat (ν : Ordinal.{0}) (m : ℕ) : ν ≤ ν + m := by
  first

    | exact le_self_add

/-- Adding a finite offset stays below a nonzero limit stage. -/
theorem add_nat_lt_limitStage {ν : Ordinal.{0}} (hν : ν < α.1) (m : ℕ) : ν + m < α.1 := by
  induction m with
  | zero => simpa using hν
  | succ m ih =>
    rw [Nat.cast_succ, ← add_assoc]
    exact α.2.succ_lt ih

/-- `ofOrd (ν + m)` is self-visible at `m`. -/
theorem selfVis_ofOrd_add_nat (ν : Ordinal.{0}) (m : ℕ) : SelfVis m (ofOrd (ν + m)) := by
  rw [selfVis_ofOrd_iff]
  have h : ν + (m : Ordinal.{0}) = limitPart ν + ((finitePart ν + m : ℕ) : Ordinal.{0}) := by
    conv_lhs => rw [← limitPart_add_finitePart ν]
    rw [add_assoc, Nat.cast_add]
  rw [h, finitePart_limitPart_add_nat]
  exact Nat.le_add_left m _

/-- **Bountifulness along an arbitrary visible face**: a lawful labelling `Q` of `D` and a stage
type `q'` on the face `g` agreeing with `Q` below a cap `γ` self-visible at `D`'s point count are
joined by a lawful labelling of `D` restricting to `q'` literally and agreeing with `Q` below
`γ`.  For a proper face this is `D.bountiful` on the pair `(g[univ], k) ≺ (univ, m)`; for the
full face the transported `q'` itself serves. -/
theorem exists_respects_extends_capped_emb {k m : ℕ} (hk : 0 < k) (D : SemScheme m)
    (g : Fin k ↪ Fin m) (hv : Finset.univ.image g ∈ D.scheme.plan) (q' : S α.1 k)
    (hs : D.restrictFace g hv = q'.scheme) {Q : Cell D.scheme → ExtOrd}
    (hQ : RespectsSemantics D.rows Q) {γ : ExtOrd} (hγ : SelfVis m γ)
    (hcap : ∀ i, min (Q (toCell D.scheme g hv i)) γ = min (q'.label (SemScheme.castCell hs i)) γ) :
    ∃ l : Cell D.scheme → ExtOrd, RespectsSemantics D.rows l ∧
      (∀ d, min (l d) γ = min (Q d) γ) ∧
      ∀ i, l (toCell D.scheme g hv i) = q'.label (SemScheme.castCell hs i) := by
  obtain ⟨Ps, pl, pb, pr⟩ := q'
  dsimp only at hs hcap ⊢
  subst hs
  set CI : Finset (Fin m) × ℕ := (Finset.univ.image g, k) with hCIdef
  set BJ : Finset (Fin m) × ℕ := (Finset.univ, m) with hBJdef
  have hcardg : (Finset.univ.image g).card = k := by
    rw [Finset.card_image_of_injective _ g.injective, Finset.card_univ, Fintype.card_fin]
  have hkm : k ≤ m := by
    rw [← hcardg]
    exact (Finset.card_le_univ _).trans_eq (Fintype.card_fin _)
  have hCI : CI ∈ Plan.gradedPlan D.scheme.plan :=
    Plan.mem_gradedPlan.mpr ⟨hv, hk, by change k ≤ (Finset.univ.image g).card; rw [hcardg]⟩
  have hBJ : BJ ∈ Plan.gradedPlan D.scheme.plan :=
    Plan.mem_gradedPlan.mpr ⟨D.scheme.isPlan.domain_mem, hk.trans_le hkm, by
      change m ≤ (Finset.univ : Finset (Fin m)).card
      rw [Finset.card_univ, Fintype.card_fin]⟩
  have hle : GradedLe CI BJ := ⟨Finset.subset_univ _, hkm⟩
  have hpush : pushGraded g ((Finset.univ : Finset (Fin k)), k) = CI := rfl
  let pC : D.scheme.below CI → ExtOrd :=
    (fun d => pl d.1) ∘ (belowEquiv D.scheme g hv hpush).symm
  have hpC : RespectsSemanticsBelow D.rows CI pC :=
    (pr.toBelow (Finset.univ, k)).of_restrictFace hpush
  have hall : ∀ d : Cell D.scheme, GradedLe (D.scheme.cell d) BJ := gradedLe_full D
  have hcapC : ∀ d : D.scheme.below CI,
      min (Q (CellScheme.below.mono hle d).1) γ = min (pC d) γ := by
    intro d
    have h := hcap ((belowEquiv D.scheme g hv hpush).symm d).1
    change min (Q (toCell D.scheme g hv ((belowEquiv D.scheme g hv hpush).symm d).1)) γ =
      min (pl ((belowEquiv D.scheme g hv hpush).symm d).1) γ at h
    rw [toCell_belowEquiv_symm_val] at h
    exact h
  have hc : ∀ c : Cell (D.scheme.restrictFace g hv),
      GradedLe (D.scheme.cell (toCell D.scheme g hv c)) CI := fun c =>
    (gradedLe_cell_pushGraded_iff D.scheme g hv c).mp (gradedLe_full (D.restrictFace g hv) c)
  have hface : ∀ c : Cell (D.scheme.restrictFace g hv),
      pC ⟨toCell D.scheme g hv c, hc c⟩ = pl c := by
    intro c
    change pl ((belowEquiv D.scheme g hv hpush).symm ⟨toCell D.scheme g hv c, hc c⟩).1 = pl c
    rw [belowEquiv_symm_mk]
  obtain ⟨q'', hq'', hq''γ, hq''p⟩ :=
    CoatomBoundaryExtension.lift_of_bountiful D.bountiful hCI hBJ hle
      pC (fun d => Q d.1) γ hpC (hQ.toBelow BJ) hγ hcapC
  refine ⟨fun d => q'' ⟨d, hall d⟩, hq''.toRespects hall, fun d => hq''γ ⟨d, hall d⟩,
    fun c => ?_⟩
  calc q'' ⟨toCell D.scheme g hv c, hall _⟩
      = q'' (CellScheme.below.mono hle ⟨toCell D.scheme g hv c, hc c⟩) := rfl
    _ = pC ⟨toCell D.scheme g hv c, hc c⟩ := hq''p _
    _ = pl c := hface c

/-- Stage-valued capped repair on any visible face, including the empty and full face. -/
theorem exists_stage_extends_capped_emb {k m : ℕ} (D : SemScheme m)
    (g : Fin k ↪ Fin m) (hv : Finset.univ.image g ∈ D.scheme.plan) (p : S α.1 k)
    (hs : D.restrictFace g hv = p.scheme) {v : Cell D.scheme → ExtOrd}
    (hlaw : RespectsSemantics D.rows v) {γ : ExtOrd} (hγ : SelfVis m γ)
    (hγα : γ < ofOrd α.1)
    (hcap : ∀ i, min (v (toCell D.scheme g hv i)) γ =
      min (p.label (SemScheme.castCell hs i)) γ) :
    ∃ Q : S α.1 m, ∃ he : Q.scheme = D, typeMap g Q = some p ∧
      ∀ d, min (Q.label d) γ = min (v (SemScheme.castCell he d)) γ := by
  have raw : ∃ l : Cell D.scheme → ExtOrd, RespectsSemantics D.rows l ∧
      (∀ d, min (l d) γ = min (v d) γ) ∧
      ∀ i, l (toCell D.scheme g hv i) = p.label (SemScheme.castCell hs i) := by
    by_cases hk : 0 < k
    · exact exists_respects_extends_capped_emb hk D g hv p hs hlaw hγ hcap
    · have hk0 : k = 0 := by omega
      subst k
      exact ⟨v, hlaw, fun _ => rfl,
        fun i => ((CellScheme.isEmpty_cell_fin0 _).false i).elim⟩
  obtain ⟨l, hl, hlγ, hlp⟩ := raw
  let Q := ofRespects α.2 D l hl
  refine ⟨Q, rfl, ?_, fun d => (min_truncExt_of_lt hγα (l d)).trans (hlγ d)⟩
  rw [typeMap_eq_some g Q hv, Option.some.injEq]
  have he : ∀ i, (Q.restrictFace g hv).label i = p.label (SemScheme.castCell hs i) := by
    intro i
    change truncExt α.1 (l (toCell D.scheme g hv i)) = _
    rw [hlp i]
    exact truncExt_id_of_bound (p.label_bound _)
  obtain ⟨ps, pl, pb, pr⟩ := p
  dsimp only at hs he ⊢
  cases hs
  exact StageType.ext rfl (heq_of_eq (funext he))

/-- The coface form of stage-valued repair, with an exact original scheme. -/
theorem exists_stage_extends_capped {n : ℕ} {p : S α.1 n} {D : SemScheme (n + 1)}
    (hD : ExtendsDomain p D) {v : Cell D.scheme → ExtOrd}
    (hlaw : RespectsSemantics D.rows v) {γ : ExtOrd} (hγ : SelfVis (n + 1) γ)
    (hγα : γ < ofOrd α.1)
    (hcap : ∀ d, min (v (hD.cellOf d)) γ = min (p.label d) γ) :
    ∃ Q : S α.1 (n + 1), ∃ he : Q.scheme = D, IsCoface p Q ∧
      ∀ d, min (Q.label d) γ = min (v (SemScheme.castCell he d)) γ := by
  apply exists_stage_extends_capped_emb D Fin.castSuccEmb hD.visible p hD.restrict hlaw hγ hγα
  intro i
  have hcast : SemScheme.castCell hD.restrict.symm (SemScheme.castCell hD.restrict i) = i :=
    Fin.ext rfl
  simpa only [ExtendsDomain.cellOf, hcast] using
    hcap (SemScheme.castCell hD.restrict i)

end VaughtConjecture.Knight.FiniteCoverReceiving

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.ThreeLevelFragment
section _Consolidated_010

/-! # The three-level semantic-tree fragment (`3 → 2 → 1`): a regression module

**What this certifies.**  Over an abstract proper part (cells with positive grades) and the
stratified alphabets `codedAlphabet k T`, the fixed three-level fragment of the construction-time
sharp-coded semantic tree has every property the arbitrary-depth recursion will need from its
lower strata, proved from the counted recoding (`Knight/CountedRecoding.lean`) and its
canonicality under iteration (`Knight/RecodingTriangle.lean`, including the global decoder
equality `compShift_eq_shift`):

* **level-one rows** `Row1`, **cores** `Core k V` (values in `V` at grade-`≤ k` proper cells, `⊥`
  above), level-one meets `meet₁` (ultrametric), the packaged grade-one witness `witness1`, the
  grade-one decoder `dec1`, the directed value `dirVal1` (decoder at the meet with the owned
  witness; the cap at the witness), and clause 4 at a proper cell (`clause4_1`);
* **level-two cells** `Core2` with owned witness `Core2.wit` and sharply coded directed values
  `Core2.rho`; level-two meets on the full lower row (`meet₂`);
* **the level-three core** with its owned level-two witness `Core3.wit2` (a level-two cell built
  from the grade-two witness row and cap), decoder `Core3.dec2`, and directed values `Core3.rho2`
  (to level-two cells) and `Core3.rho1` (to level-one cells, *directly*);
* **acceptance**: `valuesAt_spec` (the grade-two value set is exactly the nonbottom proper range,
  no caps), `Core3.wit2_wit` (the level-two witness's level-one witness is the direct one),
  `Core3.rho1_eq_dec2_rho` (the grade-two chart decodes the level-one-directed values: derived
  directed values lie in the decoder image of already represented lower-stratum values, so the
  key set needs only the primitive lower-grade range), `Core3.rho2_mem`/`Core3.rho1_mem` (sharp
  codedness at grade three), `Core3.availability` (both lower grades, at the owned witnesses),
  `Core3.mixed_square` (the mixed `3 → 2 → 1` locality square — triangle canonicality and
  level-two meet agreement on the level-one stratum), `Core3.cross31`/`Core3.cross32` (cross-level
  locality as `TransformsTo` witnesses toward both predecessor levels, the level-one stratum of
  `cross32` being the mixed square), and `Core3.same3` (same-level meet locality on the complete
  lower row, identity shifter); all directed values are self-visible at the lower grade
  (`shift_selfVis_of_selfVis`).

**Not here**: the proper-part clauses against an ambient semantics, truncations, finiteness of
the fibres beyond the alphabet bound, and assembly into a `CellScheme`/`SemScheme` — the next
scout; and full-scope bountifulness (§§9.4–9.6), open.

Construction-private (not root-exported).  Reviewer scout (2026-09-06), graduated as a
regression module.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Part B — alphabets, level-one rows, level-two cores, and their meets -/

section Alphabets

/-- A grade-`k` alphabet: coded at `k`, containing `⊥`, `min`-closed. -/
structure Alph (k : ℕ) (V : Finset ExtOrd) : Prop where
  coded : ∀ v ∈ V, IsCodedLabel k v
  bot : (⊥ : ExtOrd) ∈ V
  min_mem : ∀ a ∈ V, ∀ b ∈ V, min a b ∈ V

/-- The concrete alphabet: `⊥` and `ω·t + j`, `t ≤ T`, `j ≤ k + 1`. -/
noncomputable def codedAlphabet (k T : ℕ) : Finset ExtOrd :=
  insert ⊥ (((Finset.range (T + 1)) ×ˢ (Finset.range (k + 2))).image
    fun tj : ℕ × ℕ => ofOrd (Ordinal.omega0 * tj.1 + tj.2))

theorem mem_codedAlphabet_of {k T t j : ℕ} (ht : t ≤ T) (hj : j ≤ k + 1) :
    ofOrd (Ordinal.omega0 * t + j) ∈ codedAlphabet k T := by
  unfold codedAlphabet
  apply Finset.mem_insert_of_mem
  exact Finset.mem_image.mpr ⟨(t, j), Finset.mem_product.mpr
    ⟨Finset.mem_range.mpr (by omega), Finset.mem_range.mpr (by omega)⟩, rfl⟩

theorem bot_mem_codedAlphabet (k T : ℕ) : (⊥ : ExtOrd) ∈ codedAlphabet k T :=
  Finset.mem_insert_self _ _

theorem codedAlphabet_isAlph (k T : ℕ) : Alph k (codedAlphabet k T) where
  coded v hv := by
    unfold codedAlphabet at hv
    rcases Finset.mem_insert.mp hv with rfl | hv
    · exact Or.inl rfl
    · obtain ⟨⟨t, j⟩, hm, rfl⟩ := Finset.mem_image.mp hv
      have hj := (Finset.mem_product.mp hm).2
      rw [Finset.mem_range] at hj
      exact Or.inr ⟨t, j, by omega, rfl⟩
  bot := bot_mem_codedAlphabet k T
  min_mem a ha b hb := by
    rcases le_total a b with h | h
    · rw [min_eq_left h]; exact ha
    · rw [min_eq_right h]; exact hb

/-- An ordinal value lies in the alphabet iff its block is `≤ T` and its finite part `≤ k + 1`. -/
theorem ofOrd_mem_codedAlphabet_iff {k T : ℕ} {v : Ordinal.{0}} :
    ofOrd v ∈ codedAlphabet k T ↔ blockIdx v ≤ T ∧ finitePart v ≤ k + 1 := by
  constructor
  · intro h
    unfold codedAlphabet at h
    rcases Finset.mem_insert.mp h with h | h
    · exact absurd h (ofOrd_ne_bot v)
    · obtain ⟨⟨t, j⟩, hm, he⟩ := Finset.mem_image.mp h
      rw [ofOrd_inj] at he
      subst he
      have := Finset.mem_product.mp hm
      rw [Finset.mem_range, Finset.mem_range] at this
      rw [blockIdx_mul_add, finitePart_mul_add]
      exact ⟨by exact_mod_cast (by omega : t ≤ T), by omega⟩
  · rintro ⟨hb, hf⟩
    obtain ⟨t, ht⟩ : ∃ t : ℕ, blockIdx v = t :=
      Ordinal.lt_omega0.mp (hb.trans_lt (Ordinal.natCast_lt_omega0 T))
    have hv : v = Ordinal.omega0 * t + finitePart v := by
      conv_lhs => rw [← limitPart_add_finitePart v]
      rw [limitPart_eq_mul_blockIdx, ht]
    rw [hv]
    exact mem_codedAlphabet_of (by rw [ht] at hb; exact_mod_cast hb) hf

/-- The values of a decoder over a value set inside the alphabet, with cap in the alphabet, lie
in the alphabet of any grade `k ≥ l - 1`. -/
theorem shift_mem_codedAlphabet {l k T : ℕ} (hlk : l ≤ k + 1) {S : Finset Ordinal.{0}}
    (hS : ∀ v ∈ S, ofOrd v ∈ codedAlphabet k T) {γ : ExtOrd} (hγ : γ ∈ codedAlphabet k T)
    (x : ExtOrd) : shift l S γ x ∈ codedAlphabet k T := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [shift_bot]; exact bot_mem_codedAlphabet k T
  · rw [shift_top]; exact hγ
  · rw [shift_ofOrd]
    split_ifs with h
    · exact hγ
    · rcases hk : keyAt l S (blockIdx α) with _ | κ
      · exact bot_mem_codedAlphabet k T
      · simp only
        obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp (keyAt_mem l S hk)
        have hvA := (ofOrd_mem_codedAlphabet_iff).mp (hS v hv)
        rw [ofOrd_mem_codedAlphabet_iff]
        rcases finitePart_keyOrd l v with h0 | hl
        · rw [decodeIn_of_fp_zero l h0]
          have e : keyOrd l v = limitPart v := by
            conv_lhs => rw [← limitPart_add_finitePart (keyOrd l v)]
            rw [h0, limitPart_keyOrd]; simp
          rw [e]
          have hb : blockIdx (limitPart v + ((min (finitePart α) l : ℕ)
              : Ordinal)) = blockIdx v := by
            rw [limitPart_eq_mul_blockIdx]
            unfold blockIdx
            rw [Ordinal.mul_add_div _ Ordinal.omega0_ne_zero,
              Ordinal.div_eq_zero_of_lt (Ordinal.natCast_lt_omega0 _), add_zero]
          rw [hb, finitePart_limitPart_add_nat]
          exact ⟨hvA.1, by omega⟩
        · rw [decodeIn_of_fp_ne l (by omega)]
          unfold keyOrd at hl ⊢
          split_ifs at hl ⊢ with hfp
          · rw [finitePart_limitPart] at hl; omega
          · exact hvA

end Alphabets

section Fragment

variable {P : Type*} [Fintype P] [DecidableEq P] (gradeP : P → ℕ) (T : ℕ)

local notation "V₁" => codedAlphabet 1 T
local notation "V₂" => codedAlphabet 2 T
local notation "V₃" => codedAlphabet 3 T

/-- **A level-one row**. -/
structure Row1 where
  G : P → ExtOrd
  δ : ExtOrd
  G_mem : ∀ c, gradeP c ≤ 1 → G c ∈ V₁
  δ_mem : δ ∈ V₁
  δ_vis : SelfVis 1 δ
  G_le : ∀ c, G c ≤ δ
  G_orderly : ∀ c, gradeP c ≤ 1 → SelfVis (gradeP c) (G c)

/-- **A level-`k` core** (used at `k = 2, 3`): values in `V_k` at the grade-`≤ k` proper cells,
orderly there, bounded by `γ ∈ V_k` self-visible at `k`; `⊥` above grade `k`. -/
structure Core (k : ℕ) (V : Finset ExtOrd) where
  F : P → ExtOrd
  γ : ExtOrd
  F_mem : ∀ c, gradeP c ≤ k → F c ∈ V
  F_bot : ∀ c, k < gradeP c → F c = ⊥
  γ_mem : γ ∈ V
  γ_vis : SelfVis k γ
  F_le : ∀ c, F c ≤ γ
  F_orderly : ∀ c, gradeP c ≤ k → SelfVis (gradeP c) (F c)

variable {gradeP T}

omit [Fintype P] [DecidableEq P] in
theorem Core.orderlyRow (hg : ∀ c, 1 ≤ gradeP c) {k : ℕ} {V : Finset ExtOrd} (hV : Alph k V)
    (s : Core gradeP k V) : OrderlyRow gradeP s.F where
  pos := hg
  vis c := by
    by_cases hc : gradeP c ≤ k
    · exact s.F_orderly c hc
    · rw [s.F_bot c (by omega)]; exact selfVis_bot _
  ne_top c := by
    by_cases hc : gradeP c ≤ k
    · exact (hV.coded _ (s.F_mem c hc)).ne_top
    · rw [s.F_bot c (by omega)]; exact bot_ne_top

/-! ### Level-one meets -/

def agree₁ (H H' : Row1 gradeP T) (η : ExtOrd) : Prop :=
  ∀ c, gradeP c ≤ 1 → min (H.G c) η = min (H'.G c) η

omit [Fintype P] [DecidableEq P] in
theorem agree₁_symm {H H' : Row1 gradeP T} {η : ExtOrd} (h : agree₁ H H' η) : agree₁ H' H η :=
  fun c hc => (h c hc).symm

omit [Fintype P] [DecidableEq P] in
theorem agree₁_of_le {H H' : Row1 gradeP T} {η η' : ExtOrd} (h : agree₁ H H' η) (hle : η' ≤ η) :
    agree₁ H H' η' := by
  intro c hc
  rw [← min_eq_right hle, ← min_assoc, h c hc, min_assoc]

omit [Fintype P] [DecidableEq P] in
theorem agree₁_trans {H H' H'' : Row1 gradeP T} {η : ExtOrd} (h : agree₁ H H' η)
    (h' : agree₁ H' H'' η) : agree₁ H H'' η :=
  fun c hc => (h c hc).trans (h' c hc)

open Classical in
noncomputable def agreeSet₁ (H H' : Row1 gradeP T) : Finset ExtOrd :=
  (codedAlphabet 1 T).filter fun η => η ≤ min H.δ H'.δ ∧ SelfVis 1 η ∧ agree₁ H H' η

omit [Fintype P] [DecidableEq P] in
theorem mem_agreeSet₁ {H H' : Row1 gradeP T} {η : ExtOrd} :
    η ∈ agreeSet₁ H H' ↔ η ∈ V₁ ∧ η ≤ min H.δ H'.δ ∧ SelfVis 1 η ∧ agree₁ H H' η := by
  classical
  unfold agreeSet₁; simp only [Finset.mem_filter]

omit [Fintype P] [DecidableEq P] in
theorem bot_mem_agreeSet₁ (H H' : Row1 gradeP T) : (⊥ : ExtOrd) ∈ agreeSet₁ H H' :=
  mem_agreeSet₁.mpr ⟨bot_mem_codedAlphabet 1 T, bot_le, selfVis_bot 1, fun _ _ => by simp⟩

noncomputable def meet₁ (H H' : Row1 gradeP T) : ExtOrd :=
  (agreeSet₁ H H').max' ⟨⊥, bot_mem_agreeSet₁ H H'⟩

omit [Fintype P] [DecidableEq P] in
theorem meet₁_mem (H H' : Row1 gradeP T) : meet₁ H H' ∈ agreeSet₁ H H' := Finset.max'_mem _ _
omit [Fintype P] [DecidableEq P] in
theorem le_meet₁ {H H' : Row1 gradeP T} {η : ExtOrd} (h : η ∈ agreeSet₁ H H') : η ≤ meet₁ H H' :=
  Finset.le_max' _ _ h
omit [Fintype P] [DecidableEq P] in
theorem meet₁_le (H H' : Row1 gradeP T) : meet₁ H H' ≤ min H.δ H'.δ :=
  (mem_agreeSet₁.mp (meet₁_mem H H')).2.1
omit [Fintype P] [DecidableEq P] in
theorem meet₁_selfVis (H H' : Row1 gradeP T) : SelfVis 1 (meet₁ H H') :=
  (mem_agreeSet₁.mp (meet₁_mem H H')).2.2.1
omit [Fintype P] [DecidableEq P] in
theorem meet₁_agree (H H' : Row1 gradeP T) : agree₁ H H' (meet₁ H H') :=
  (mem_agreeSet₁.mp (meet₁_mem H H')).2.2.2
omit [Fintype P] [DecidableEq P] in
theorem meet₁_mem_V (H H' : Row1 gradeP T) : meet₁ H H' ∈ V₁ :=
  (mem_agreeSet₁.mp (meet₁_mem H H')).1

omit [Fintype P] [DecidableEq P] in
theorem meet₁_comm (H H' : Row1 gradeP T) : meet₁ H H' = meet₁ H' H := by
  apply le_antisymm
  · refine le_meet₁ (mem_agreeSet₁.mpr ⟨meet₁_mem_V H H', ?_, meet₁_selfVis H H',
      agree₁_symm (meet₁_agree H H')⟩)
    rw [min_comm]; exact meet₁_le H H'
  · refine le_meet₁ (mem_agreeSet₁.mpr ⟨meet₁_mem_V H' H, ?_, meet₁_selfVis H' H,
      agree₁_symm (meet₁_agree H' H)⟩)
    rw [min_comm]; exact meet₁_le H' H

omit [Fintype P] [DecidableEq P] in
theorem meet₁_self (H : Row1 gradeP T) : meet₁ H H = H.δ := by
  apply le_antisymm
  · exact (meet₁_le H H).trans (min_le_left _ _)
  · exact le_meet₁ (mem_agreeSet₁.mpr ⟨H.δ_mem, by simp, H.δ_vis, fun _ _ => rfl⟩)

theorem ultra_identity {β : Type*} [LinearOrder β] {a b c : β} (h1 : min a b ≤ c)
    (_h2 : min b c ≤ a) (h3 : min a c ≤ b) : min b a = min c a := by
  rcases le_total a b with hab | hba
  · rw [min_eq_right hab, min_eq_left hab] at *
    rw [min_eq_right h1]
  · rw [min_eq_left hba]
    rw [min_eq_right hba] at h1
    rcases le_total c a with hca | hac
    · rw [min_eq_right hca] at h3
      rw [min_eq_left hca]
      exact le_antisymm h1 h3
    · rw [min_eq_left hac] at h3
      rw [min_eq_right hac]
      exact le_antisymm hba h3

omit [Fintype P] [DecidableEq P] in
theorem min_meet₁_le (w H H' : Row1 gradeP T) : min (meet₁ w H) (meet₁ w H') ≤ meet₁ H H' := by
  refine le_meet₁ (mem_agreeSet₁.mpr ⟨(codedAlphabet_isAlph 1 T).min_mem _ (meet₁_mem_V w H)
    _ (meet₁_mem_V w H'), ?_, selfVis_min (meet₁_selfVis w H) (meet₁_selfVis w H'), ?_⟩)
  · exact le_min ((min_le_left _ _).trans ((meet₁_le w H).trans (min_le_right _ _)))
      ((min_le_right _ _).trans ((meet₁_le w H').trans (min_le_right _ _)))
  · exact agree₁_trans (agree₁_symm (agree₁_of_le (meet₁_agree w H) (min_le_left _ _)))
      (agree₁_of_le (meet₁_agree w H') (min_le_right _ _))

omit [Fintype P] [DecidableEq P] in
theorem meet₁_ultra (w H H' : Row1 gradeP T) :
    min (meet₁ w H') (meet₁ w H) = min (meet₁ H H') (meet₁ w H) := by
  have h1 := min_meet₁_le w H H'
  have h2 := min_meet₁_le H' w H
  have h3 := min_meet₁_le H w H'
  rw [meet₁_comm H' w, meet₁_comm H' H] at h2
  rw [meet₁_comm H w] at h3
  exact ultra_identity h1 h2 h3

/-! ### Level-two cells: a core, its owned level-one witness, its decoder, its directed values -/

/-- The grade-one witness row of any orderly row, packaged as a level-one row. -/
noncomputable def witness1 (hT : Fintype.card P + 1 ≤ T) (F : P → ExtOrd)
    (hF : OrderlyRow gradeP F) : Row1 gradeP T where
  G := witnessRow gradeP F 1 (valuesAt gradeP F 1)
  δ := ofOrd (capCode 1 (valuesAt gradeP F 1))
  G_mem c hc := by
    rcases hFc : F c with _ | _ | α
    · rw [witnessRow_bot gradeP hc hFc]; exact bot_mem_codedAlphabet 1 T
    · exact absurd hFc (hF.ne_top c)
    · rw [witnessRow_ofOrd gradeP hc (show F c = ofOrd α from hFc)]
      unfold code
      apply mem_codedAlphabet_of
      · have h1 : blockOf 1 (valuesAt gradeP F 1) α ≤ (keys 1 (valuesAt gradeP F 1)).card :=
          blockOfKey_le _ _ _
        have h2 : (keys 1 (valuesAt gradeP F 1)).card ≤ Fintype.card P :=
          Finset.card_image_le.trans (Finset.card_image_le.trans
            (Finset.card_le_card (Finset.filter_subset _ _) |>.trans
              (Finset.card_image_le.trans (Finset.card_le_univ _))))
        omega
      · omega
  δ_mem := by
    unfold capCode
    apply mem_codedAlphabet_of
    · have h2 : (keys 1 (valuesAt gradeP F 1)).card ≤ Fintype.card P :=
        Finset.card_image_le.trans (Finset.card_image_le.trans
          (Finset.card_le_card (Finset.filter_subset _ _) |>.trans
            (Finset.card_image_le.trans (Finset.card_le_univ _))))
      omega
    · omega
  δ_vis := capCode_selfVis 1 _
  G_le c := by
    by_cases hc : gradeP c ≤ 1
    · rcases hFc : F c with _ | _ | α
      · rw [witnessRow_bot gradeP hc hFc]; exact bot_le
      · exact absurd hFc (hF.ne_top c)
      · rw [witnessRow_ofOrd gradeP hc (show F c = ofOrd α from hFc), ofOrd_le_ofOrd]
        exact code_le_capCode 1 _ α
    · unfold witnessRow; rw [ite_eq_right hc]; exact bot_le
  G_orderly c hc := by
    rcases hFc : F c with _ | _ | α
    · rw [witnessRow_bot gradeP hc hFc]; exact selfVis_bot _
    · exact absurd hFc (hF.ne_top c)
    · rw [witnessRow_ofOrd gradeP hc (show F c = ofOrd α from hFc)]
      have hv := hF.vis c
      rw [show F c = ofOrd α from hFc, selfVis_ofOrd_iff] at hv
      exact code_selfVis 1 _ hv hc

omit [DecidableEq P] in
theorem witness1_G (hT : Fintype.card P + 1 ≤ T) (F : P → ExtOrd) (hF : OrderlyRow gradeP F) :
    (witness1 hT F hF).G = witnessRow gradeP F 1 (valuesAt gradeP F 1) := rfl
omit [DecidableEq P] in
theorem witness1_δ (hT : Fintype.card P + 1 ≤ T) (F : P → ExtOrd) (hF : OrderlyRow gradeP F) :
    (witness1 hT F hF).δ = ofOrd (capCode 1 (valuesAt gradeP F 1)) := rfl

/-- The grade-one decoder of a row with cap `γ`. -/
noncomputable def dec1 (gradeP : P → ℕ) (F : P → ExtOrd) (γ : ExtOrd) : ExtOrd → ExtOrd :=
  shift 1 (valuesAt gradeP F 1) γ

/-- **Directed value of a row (with its cap) at a level-one cell**: the decoder at the meet of the
owned witness with the cell. -/
noncomputable def dirVal1 (hT : Fintype.card P + 1 ≤ T) (F : P → ExtOrd) (hF : OrderlyRow gradeP F)
    (γ : ExtOrd) (H : Row1 gradeP T) : ExtOrd :=
  dec1 gradeP F γ (meet₁ (witness1 hT F hF) H)

omit [DecidableEq P] in
/-- The decoder decodes the witness row to the row. -/
theorem dec1_witness (F : P → ExtOrd) (hF : OrderlyRow gradeP F) (γ : ExtOrd) {c : P}
    (hc : gradeP c ≤ 1) : dec1 gradeP F γ (witnessRow gradeP F 1
        (valuesAt gradeP F 1) c) = F c := by
  unfold dec1
  rcases hFc : F c with _ | _ | α
  · rw [witnessRow_bot gradeP hc hFc, shift_bot]; rfl
  · exact absurd hFc (hF.ne_top c)
  · rw [witnessRow_ofOrd gradeP hc (show F c = ofOrd α from hFc)]
    exact shift_code 1 _ γ ((mem_valuesAt gradeP).mpr ⟨c, hc, hFc⟩)

omit [DecidableEq P] in
theorem dec1_mono (gradeP : P → ℕ) (F : P → ExtOrd) {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hFγ : ∀ c, F c ≤ γ) :
    Monotone (dec1 gradeP F γ) :=
  shift_mono 1 _ γ hγ fun v hv => by
    obtain ⟨c, -, hc⟩ := (mem_valuesAt gradeP).mp hv
    rw [← hc]; exact hFγ c

omit [DecidableEq P] in
/-- **Directed value at the owned witness is the cap** (clause 6). -/
theorem dirVal1_witness (hT : Fintype.card P + 1 ≤ T) (F : P → ExtOrd) (hF : OrderlyRow gradeP F)
    (γ : ExtOrd) : dirVal1 hT F hF γ (witness1 hT F hF) = γ := by
  unfold dirVal1
  rw [meet₁_self, witness1_δ]
  exact shift_capCode 1 _ γ

omit [DecidableEq P] in
theorem dirVal1_le (hT : Fintype.card P + 1 ≤ T) (F : P → ExtOrd) (hF : OrderlyRow gradeP F)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hFγ : ∀ c, F c ≤ γ) (H : Row1 gradeP T) :
    dirVal1 hT F hF γ H ≤ γ := by
  unfold dirVal1
  have := dec1_mono gradeP F hγ hFγ (le_top : meet₁ (witness1 hT F hF) H ≤ ⊤)
  unfold dec1 at this
  rwa [shift_top] at this

omit [DecidableEq P] in
/-- **Clause 4 at a proper cell** (grade one). -/
theorem clause4_1 (hT : Fintype.card P + 1 ≤ T) (F : P → ExtOrd) (hF : OrderlyRow gradeP F)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hFγ : ∀ c, F c ≤ γ) (H : Row1 gradeP T) {c : P}
    (hc : gradeP c ≤ 1) :
    min (dec1 gradeP F γ (H.G c)) (dirVal1 hT F hF γ H) = min (F c) (dirVal1 hT F hF γ H) := by
  set w := witness1 hT F hF with hw
  set η := meet₁ w H with hη
  have hagree : min (w.G c) η = min (H.G c) η := meet₁_agree w H c hc
  have hFc : F c = dec1 gradeP F γ (w.G c) := (dec1_witness F hF γ hc).symm
  have hmono := dec1_mono gradeP F hγ hFγ
  show min (dec1 gradeP F γ (H.G c)) (dec1 gradeP F γ η) = min (F c) (dec1 gradeP F γ η)
  rw [hFc]
  rcases lt_or_ge (H.G c) η with hlt | hge
  · rw [min_eq_left hlt.le] at hagree
    have hw' : w.G c = H.G c := by
      by_contra hne
      rcases lt_or_gt_of_ne hne with h | h
      · rw [min_eq_left (h.trans hlt).le] at hagree; exact hne hagree
      · have : η ≤ w.G c := by
          by_contra h'
          rw [min_eq_left (not_le.mp h').le] at hagree
          exact hne hagree
        rw [min_eq_right this] at hagree
        exact absurd hagree.symm (ne_of_lt hlt)
    rw [hw']
  · rw [min_eq_right hge] at hagree
    have hwge : η ≤ w.G c := by
      by_contra h'
      rw [min_eq_left (not_le.mp h').le] at hagree
      exact absurd hagree (ne_of_lt (not_le.mp h'))
    rw [min_eq_right (hmono hge), min_eq_right (hmono hwge)]

/-! ## Part C — level-two cells, the level-three core, and the fragment's acceptance tests -/

omit [Fintype P] [DecidableEq P] in
theorem Row1.ext' {H H' : Row1 gradeP T} (hG : H.G = H'.G) (hδ : H.δ = H'.δ) : H = H' := by
  cases H; cases H'
  simp only at hG hδ
  subst hG; subst hδ; rfl

/-- The fragment's setting: positive grades and an alphabet bound hosting every code. -/
structure Setting (gradeP : P → ℕ) (T : ℕ) : Prop where
  hg : ∀ c, 1 ≤ gradeP c
  hT : Fintype.card P + 1 ≤ T

/-- The level-two cells: cores at grade `2` over `V₂`. -/
abbrev Core2 := Core gradeP 2 (codedAlphabet 2 T)
/-- The level-three cores over `V₃`. -/
abbrev Core3 := Core gradeP 3 (codedAlphabet 3 T)

omit [DecidableEq P] in
theorem Core2.orderly (st : Setting gradeP T) (s : Core2 (gradeP := gradeP) (T := T))
    : OrderlyRow gradeP s.F :=
  s.orderlyRow st.hg (codedAlphabet_isAlph 2 T)

omit [DecidableEq P] in
theorem Core3.orderly (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T))
    : OrderlyRow gradeP t.F :=
  t.orderlyRow st.hg (codedAlphabet_isAlph 3 T)

/-- The owned level-one witness of a level-two cell. -/
noncomputable def Core2.wit (st : Setting gradeP T) (s : Core2 (gradeP := gradeP) (T := T))
    : Row1 gradeP T :=
  witness1 st.hT s.F (s.orderly st)

/-- The directed value of a level-two cell at a level-one cell. -/
noncomputable def Core2.rho (st : Setting gradeP T) (s : Core2 (gradeP := gradeP) (T := T)) (H
    : Row1 gradeP T) : ExtOrd :=
  dirVal1 st.hT s.F (s.orderly st) s.γ H

omit [DecidableEq P] in
theorem Core2.rho_def (st : Setting gradeP T) (s : Core2 (gradeP := gradeP) (T := T)) (H
    : Row1 gradeP T) :
    s.rho st H = dec1 gradeP s.F s.γ (meet₁ (s.wit st) H) := rfl

omit [DecidableEq P] in
theorem Core2.rho_mem (st : Setting gradeP T) (s : Core2 (gradeP := gradeP) (T := T)) (H
    : Row1 gradeP T) :
    s.rho st H ∈ codedAlphabet 2 T := by
  unfold Core2.rho dirVal1 dec1
  refine shift_mem_codedAlphabet (by omega) ?_ s.γ_mem _
  intro v hv
  obtain ⟨c, hc, hFc⟩ := (mem_valuesAt gradeP).mp hv
  rw [← hFc]; exact s.F_mem c (by omega)

/-! ### Level-two meets, on the full lower row (proper values and directed values) -/

def agree₂ (st : Setting gradeP T) (s s' : Core2 (gradeP := gradeP) (T := T)) (η : ExtOrd) : Prop :=
  (∀ c, gradeP c ≤ 2 → min (s.F c) η = min (s'.F c) η) ∧
  ∀ H : Row1 gradeP T, min (s.rho st H) η = min (s'.rho st H) η

omit [DecidableEq P] in
theorem agree₂_symm (st : Setting gradeP T) {s s' : Core2 (gradeP := gradeP) (T := T)} {η : ExtOrd}
    (h : agree₂ st s s' η) : agree₂ st s' s η :=
  ⟨fun c hc => (h.1 c hc).symm, fun H => (h.2 H).symm⟩

omit [DecidableEq P] in
theorem agree₂_of_le (st : Setting gradeP T) {s s' : Core2 (gradeP := gradeP) (T := T)} {η η'
    : ExtOrd}
    (h : agree₂ st s s' η) (hle : η' ≤ η) : agree₂ st s s' η' :=
  ⟨fun c hc => by rw [← min_eq_right hle, ← min_assoc, h.1 c hc, min_assoc],
   fun H => by rw [← min_eq_right hle, ← min_assoc, h.2 H, min_assoc]⟩

omit [DecidableEq P] in
theorem agree₂_trans (st : Setting gradeP T) {s s' s'' : Core2 (gradeP := gradeP) (T := T)} {η
    : ExtOrd}
    (h : agree₂ st s s' η) (h' : agree₂ st s' s'' η) : agree₂ st s s'' η :=
  ⟨fun c hc => (h.1 c hc).trans (h'.1 c hc), fun H => (h.2 H).trans (h'.2 H)⟩

open Classical in
noncomputable def agreeSet₂ (st : Setting gradeP T) (s s' : Core2 (gradeP := gradeP) (T := T))
    : Finset ExtOrd :=
  (codedAlphabet 2 T).filter fun η => η ≤ min s.γ s'.γ ∧ SelfVis 2 η ∧ agree₂ st s s' η

omit [DecidableEq P] in
theorem mem_agreeSet₂ (st : Setting gradeP T) {s s' : Core2 (gradeP := gradeP) (T := T)} {η
    : ExtOrd} :
    η ∈ agreeSet₂ st s s' ↔
      η ∈ codedAlphabet 2 T ∧ η ≤ min s.γ s'.γ ∧ SelfVis 2 η ∧ agree₂ st s s' η := by
  classical
  unfold agreeSet₂; simp only [Finset.mem_filter]

omit [DecidableEq P] in
theorem bot_mem_agreeSet₂ (st : Setting gradeP T) (s s' : Core2 (gradeP := gradeP) (T := T)) :
    (⊥ : ExtOrd) ∈ agreeSet₂ st s s' :=
  (mem_agreeSet₂ st).mpr ⟨bot_mem_codedAlphabet 2 T, bot_le, selfVis_bot 2,
    ⟨fun _ _ => by simp, fun _ => by simp⟩⟩

noncomputable def meet₂ (st : Setting gradeP T) (s s' : Core2 (gradeP := gradeP) (T := T))
    : ExtOrd :=
  (agreeSet₂ st s s').max' ⟨⊥, bot_mem_agreeSet₂ st s s'⟩

omit [DecidableEq P] in
theorem meet₂_mem (st : Setting gradeP T) (s s' : Core2 (gradeP := gradeP) (T := T)) :
    meet₂ st s s' ∈ agreeSet₂ st s s' := Finset.max'_mem _ _
omit [DecidableEq P] in
theorem le_meet₂ (st : Setting gradeP T) {s s' : Core2 (gradeP := gradeP) (T := T)} {η : ExtOrd}
    (h : η ∈ agreeSet₂ st s s') : η ≤ meet₂ st s s' := Finset.le_max' _ _ h
omit [DecidableEq P] in
theorem meet₂_le (st : Setting gradeP T) (s s' : Core2 (gradeP := gradeP) (T := T))
    : meet₂ st s s' ≤ min s.γ s'.γ :=
  ((mem_agreeSet₂ st).mp (meet₂_mem st s s')).2.1
omit [DecidableEq P] in
theorem meet₂_selfVis (st : Setting gradeP T) (s s' : Core2 (gradeP := gradeP) (T := T))
    : SelfVis 2 (meet₂ st s s') :=
  ((mem_agreeSet₂ st).mp (meet₂_mem st s s')).2.2.1
omit [DecidableEq P] in
theorem meet₂_agree (st : Setting gradeP T) (s s' : Core2 (gradeP := gradeP) (T := T))
    : agree₂ st s s' (meet₂ st s s') :=
  ((mem_agreeSet₂ st).mp (meet₂_mem st s s')).2.2.2
omit [DecidableEq P] in
theorem meet₂_mem_V (st : Setting gradeP T) (s s' : Core2 (gradeP := gradeP) (T := T))
    : meet₂ st s s' ∈ codedAlphabet 2 T :=
  ((mem_agreeSet₂ st).mp (meet₂_mem st s s')).1

omit [DecidableEq P] in
theorem meet₂_comm (st : Setting gradeP T) (s s' : Core2 (gradeP := gradeP) (T := T))
    : meet₂ st s s' = meet₂ st s' s := by
  apply le_antisymm
  · refine le_meet₂ st ((mem_agreeSet₂ st).mpr ⟨meet₂_mem_V st s s', ?_,
      meet₂_selfVis st s s', agree₂_symm st (meet₂_agree st s s')⟩)
    rw [min_comm]; exact meet₂_le st s s'
  · refine le_meet₂ st ((mem_agreeSet₂ st).mpr ⟨meet₂_mem_V st s' s, ?_,
      meet₂_selfVis st s' s, agree₂_symm st (meet₂_agree st s' s)⟩)
    rw [min_comm]; exact meet₂_le st s' s

omit [DecidableEq P] in
theorem meet₂_self (st : Setting gradeP T) (s : Core2 (gradeP := gradeP) (T := T))
    : meet₂ st s s = s.γ := by
  apply le_antisymm
  · exact (meet₂_le st s s).trans (min_le_left _ _)
  · exact le_meet₂ st ((mem_agreeSet₂ st).mpr ⟨s.γ_mem, by simp, s.γ_vis,
      ⟨fun _ _ => rfl, fun _ => rfl⟩⟩)

omit [DecidableEq P] in
theorem min_meet₂_le (st : Setting gradeP T) (w s s' : Core2 (gradeP := gradeP) (T := T)) :
    min (meet₂ st w s) (meet₂ st w s') ≤ meet₂ st s s' := by
  refine le_meet₂ st ((mem_agreeSet₂ st).mpr ⟨(codedAlphabet_isAlph 2 T).min_mem _
    (meet₂_mem_V st w s) _ (meet₂_mem_V st w s'), ?_,
    selfVis_min (meet₂_selfVis st w s) (meet₂_selfVis st w s'), ?_⟩)
  · exact le_min ((min_le_left _ _).trans ((meet₂_le st w s).trans (min_le_right _ _)))
      ((min_le_right _ _).trans ((meet₂_le st w s').trans (min_le_right _ _)))
  · exact agree₂_trans st
      (agree₂_symm st (agree₂_of_le st (meet₂_agree st w s) (min_le_left _ _)))
      (agree₂_of_le st (meet₂_agree st w s') (min_le_right _ _))

omit [DecidableEq P] in
theorem meet₂_ultra (st : Setting gradeP T) (w s s' : Core2 (gradeP := gradeP) (T := T)) :
    min (meet₂ st w s') (meet₂ st w s) = min (meet₂ st s s') (meet₂ st w s) := by
  have h1 := min_meet₂_le st w s s'
  have h2 := min_meet₂_le st s' w s
  have h3 := min_meet₂_le st s w s'
  rw [meet₂_comm st s' w, meet₂_comm st s' s] at h2
  rw [meet₂_comm st s w] at h3
  exact ultra_identity h1 h2 h3

/-! ### The level-three core: its level-two witness, decoder, and directed values -/

omit [DecidableEq P] in
theorem card_keys_le (gradeP : P → ℕ) (F : P → ExtOrd) (l : ℕ) :
    (keys l (valuesAt gradeP F l)).card ≤ Fintype.card P :=
  Finset.card_image_le.trans (Finset.card_image_le.trans
    (Finset.card_le_card (Finset.filter_subset _ _) |>.trans
      (Finset.card_image_le.trans (Finset.card_le_univ _))))

/-- **The owned level-two witness** of a level-three core: the grade-two witness row with the
grade-two cap, as a level-two cell. -/
noncomputable def Core3.wit2 (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T))
    : Core2 (gradeP := gradeP) (T := T) where
  F := witnessRow gradeP t.F 2 (valuesAt gradeP t.F 2)
  γ := ofOrd (capCode 2 (valuesAt gradeP t.F 2))
  F_mem c hc := by
    rcases hFc : t.F c with _ | _ | α
    · rw [witnessRow_bot gradeP hc hFc]; exact bot_mem_codedAlphabet 2 T
    · exact absurd hFc ((t.orderly st).ne_top c)
    · rw [witnessRow_ofOrd gradeP hc (show t.F c = ofOrd α from hFc)]
      unfold code
      apply mem_codedAlphabet_of
      · have h1 : blockOf 2 (valuesAt gradeP t.F 2) α ≤ (keys 2 (valuesAt gradeP t.F 2)).card :=
          blockOfKey_le _ _ _
        have h2 := card_keys_le gradeP t.F 2
        have h3 := st.hT
        omega
      · omega
  F_bot c hc := by unfold witnessRow; rw [ite_eq_right (by omega)]
  γ_mem := by
    unfold capCode
    apply mem_codedAlphabet_of
    · have h2 := card_keys_le gradeP t.F 2; have h3 := st.hT; omega
    · omega
  γ_vis := capCode_selfVis 2 _
  F_le c := by
    by_cases hc : gradeP c ≤ 2
    · rcases hFc : t.F c with _ | _ | α
      · rw [witnessRow_bot gradeP hc hFc]; exact bot_le
      · exact absurd hFc ((t.orderly st).ne_top c)
      · rw [witnessRow_ofOrd gradeP hc (show t.F c = ofOrd α from hFc), ofOrd_le_ofOrd]
        exact code_le_capCode 2 _ α
    · unfold witnessRow; rw [ite_eq_right hc]; exact bot_le
  F_orderly c hc := by
    rcases hFc : t.F c with _ | _ | α
    · rw [witnessRow_bot gradeP hc hFc]; exact selfVis_bot _
    · exact absurd hFc ((t.orderly st).ne_top c)
    · rw [witnessRow_ofOrd gradeP hc (show t.F c = ofOrd α from hFc)]
      have hv := (t.orderly st).vis c
      rw [show t.F c = ofOrd α from hFc, selfVis_ofOrd_iff] at hv
      exact code_selfVis 2 _ hv hc

/-- The grade-two decoder of the level-three core. -/
noncomputable def Core3.dec2 (t : Core3 (gradeP := gradeP) (T := T)) : ExtOrd → ExtOrd :=
  shift 2 (valuesAt gradeP t.F 2) t.γ

/-- **Directed value at a level-two cell**: the grade-two decoder at the level-two meet with the
owned witness. -/
noncomputable def Core3.rho2 (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) (s
    : Core2 (gradeP := gradeP) (T := T)) : ExtOrd :=
  t.dec2 (meet₂ st (t.wit2 st) s)

/-- **Directed value at a level-one cell**, defined directly (grade-one decoder, direct witness). -/
noncomputable def Core3.rho1 (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) (H
    : Row1 gradeP T) : ExtOrd :=
  dirVal1 st.hT t.F (t.orderly st) t.γ H

omit [DecidableEq P] in
theorem Core3.dec2_mono (t : Core3 (gradeP := gradeP) (T := T)) : Monotone t.dec2 :=
  shift_mono 2 _ t.γ (t.γ_vis.mono (by omega)) fun v hv => by
    obtain ⟨c, -, hc⟩ := (mem_valuesAt gradeP).mp hv
    rw [← hc]; exact t.F_le c

omit [DecidableEq P] in
theorem Core3.dec2_witness (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) {c
    : P} (hc : gradeP c ≤ 2) :
    t.dec2 ((t.wit2 st).F c) = t.F c := by
  show shift 2 _ t.γ (witnessRow gradeP t.F 2 (valuesAt gradeP t.F 2) c) = t.F c
  rcases hFc : t.F c with _ | _ | α
  · rw [witnessRow_bot gradeP hc hFc, shift_bot]; rfl
  · exact absurd hFc ((t.orderly st).ne_top c)
  · rw [witnessRow_ofOrd gradeP hc (show t.F c = ofOrd α from hFc)]
    exact shift_code 2 _ t.γ ((mem_valuesAt gradeP).mpr ⟨c, hc, hFc⟩)

/-! ### Acceptance: the value set, the witness of the witness, sharp codedness -/

omit [DecidableEq P] in
/-- **The grade-two value set is the actual proper range** (nonbottom values at grade-`≤ 2` proper
cells), with no cap values. -/
theorem valuesAt_spec (t : Core3 (gradeP := gradeP) (T := T)) (v : Ordinal.{0}) :
    v ∈ valuesAt gradeP t.F 2 ↔ ∃ c, gradeP c ≤ 2 ∧ t.F c = ofOrd v :=
  mem_valuesAt gradeP

omit [DecidableEq P] in
/-- **The level-two witness's level-one witness is the direct level-one witness.** -/
theorem Core3.wit2_wit (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) :
    (t.wit2 st).wit st = witness1 st.hT t.F (t.orderly st) := by
  apply Row1.ext'
  · show witnessRow gradeP (witnessRow gradeP t.F 2 (valuesAt gradeP t.F 2)) 1
      (valuesAt gradeP (witnessRow gradeP t.F 2 (valuesAt gradeP t.F 2)) 1) =
      witnessRow gradeP t.F 1 (valuesAt gradeP t.F 1)
    exact witness_comp_eq (t.orderly st)
  · show ofOrd (capCode 1 (valuesAt gradeP (witnessRow gradeP t.F 2 (valuesAt gradeP t.F 2)) 1)) =
      ofOrd (capCode 1 (valuesAt gradeP t.F 1))
    rw [valuesAt_witness, capCode_comp_eq (t.orderly st)]

omit [DecidableEq P] in
/-- **The grade-two chart decodes the level-one-directed values**: the level-three row's directed
value at a level-one cell is the grade-two decoder applied to the witness's directed value —
so the level-one-directed range needs no separate entry in the grade-two value set. -/
theorem Core3.rho1_eq_dec2_rho (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) (H
    : Row1 gradeP T) :
    t.rho1 st H = t.dec2 ((t.wit2 st).rho st H) := by
  rw [Core2.rho_def, Core3.wit2_wit]
  show dirVal1 st.hT t.F (t.orderly st) t.γ H =
    shift 2 (valuesAt gradeP t.F 2) t.γ
      (shift 1 (valuesAt gradeP (witnessRow gradeP t.F 2 (valuesAt gradeP t.F 2)) 1)
        (ofOrd (capCode 2 (valuesAt gradeP t.F 2))) (meet₁ (witness1 st.hT t.F (t.orderly st)) H))
  rw [valuesAt_witness]
  exact (compShift_eq_shift (t.orderly st) t.γ _).symm

omit [DecidableEq P] in
theorem Core3.rho2_mem (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) (s
    : Core2 (gradeP := gradeP) (T := T)) :
    t.rho2 st s ∈ codedAlphabet 3 T := by
  unfold Core3.rho2 Core3.dec2
  refine shift_mem_codedAlphabet (by omega) ?_ t.γ_mem _
  intro v hv
  obtain ⟨c, hc, hFc⟩ := (mem_valuesAt gradeP).mp hv
  rw [← hFc]; exact t.F_mem c (by omega)

omit [DecidableEq P] in
theorem Core3.rho1_mem (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) (H
    : Row1 gradeP T) :
    t.rho1 st H ∈ codedAlphabet 3 T := by
  unfold Core3.rho1 dirVal1 dec1
  refine shift_mem_codedAlphabet (by omega) ?_ t.γ_mem _
  intro v hv
  obtain ⟨c, hc, hFc⟩ := (mem_valuesAt gradeP).mp hv
  rw [← hFc]; exact t.F_mem c (by omega)

/-! ### Acceptance: availability at both lower grades from the owned witnesses -/

omit [DecidableEq P] in
theorem Core3.rho2_wit2 (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T))
    : t.rho2 st (t.wit2 st) = t.γ := by
  unfold Core3.rho2
  rw [meet₂_self]
  exact shift_capCode 2 _ t.γ

omit [DecidableEq P] in
theorem Core3.rho1_wit1 (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) :
    t.rho1 st (witness1 st.hT t.F (t.orderly st)) = t.γ :=
  dirVal1_witness st.hT t.F (t.orderly st) t.γ

omit [DecidableEq P] in
theorem Core3.rho2_le (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) (s
    : Core2 (gradeP := gradeP) (T := T)) :
    t.rho2 st s ≤ t.γ := by
  unfold Core3.rho2
  have := t.dec2_mono (le_top : meet₂ st (t.wit2 st) s ≤ ⊤)
  unfold Core3.dec2 at this
  rwa [shift_top] at this

omit [DecidableEq P] in
theorem Core3.rho1_le (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) (H
    : Row1 gradeP T) :
    t.rho1 st H ≤ t.γ :=
  dirVal1_le st.hT t.F (t.orderly st) (t.γ_vis.mono (by omega)) t.F_le H

omit [DecidableEq P] in
/-- **Availability of the level-three row at grades one and two**: every value at a grade-one or
grade-two cell of its lower set is dominated by `γ`, attained at the owned witnesses. -/
theorem Core3.availability (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) :
    (∀ H : Row1 gradeP T, t.rho1 st H ≤ t.rho1 st (witness1 st.hT t.F (t.orderly st))) ∧
    (∀ s : Core2 (gradeP := gradeP) (T := T), t.rho2 st s ≤ t.rho2 st (t.wit2 st)) ∧
    (∀ c, t.F c ≤ t.rho1 st (witness1 st.hT t.F (t.orderly st))) ∧
    (∀ c, t.F c ≤ t.rho2 st (t.wit2 st)) := by
  rw [t.rho1_wit1, t.rho2_wit2]
  exact ⟨t.rho1_le st, t.rho2_le st, t.F_le, t.F_le⟩

/-! ## Part D — the mixed square and the localities -/

/-- A decoder preserves self-visibility at its target grade (clause 5 at `k = i = l`). -/
theorem shift_selfVis_of_selfVis {l : ℕ} {S : Finset Ordinal.{0}} {γ : ExtOrd} (hγ : SelfVis l γ)
    {x : ExtOrd} (hx : SelfVis l x) : SelfVis l (shift l S γ x) := by
  have h := shift_evr_of_le l S γ hγ (le_refl l) x (le_refl l)
  unfold SelfVis at hx
  rw [hx] at h
  exact h.symm

omit [DecidableEq P] in
/-- The level-three row's directed values are self-visible at the lower grade. -/
theorem Core3.rho1_selfVis (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T))
    (H : Row1 gradeP T) : SelfVis 1 (t.rho1 st H) :=
  shift_selfVis_of_selfVis (t.γ_vis.mono (by omega)) (meet₁_selfVis _ H)

omit [DecidableEq P] in
theorem Core3.rho2_selfVis (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T))
    (s : Core2 (gradeP := gradeP) (T := T)) : SelfVis 2 (t.rho2 st s) :=
  shift_selfVis_of_selfVis (t.γ_vis.mono (by omega)) (meet₂_selfVis st _ s)

omit [DecidableEq P] in
/-- **The mixed locality square**: for an arbitrary level-two cell `s`, its directed value at a
level-one cell `H`, decoded by the level-three chart and capped at `ρ₂ s`, is the level-three
row's directly constructed directed value at `H`, capped the same way.  Triangle canonicality
(`wit2_wit`, `rho1_eq_dec2_rho`) and level-two meet agreement on the level-one stratum are what
make it close. -/
theorem Core3.mixed_square (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T))
    (s : Core2 (gradeP := gradeP) (T := T)) (H : Row1 gradeP T) :
    min (t.dec2 (s.rho st H)) (t.rho2 st s) = min (t.rho1 st H) (t.rho2 st s) := by
  have hag := (meet₂_agree st (t.wit2 st) s).2 H
  have hmono := t.dec2_mono
  have := congrArg t.dec2 hag
  rw [Monotone.map_min hmono, Monotone.map_min hmono] at this
  rw [Core3.rho1_eq_dec2_rho st t H]
  show min (t.dec2 (s.rho st H)) (t.dec2 (meet₂ st (t.wit2 st) s)) =
    min (t.dec2 ((t.wit2 st).rho st H)) (t.dec2 (meet₂ st (t.wit2 st) s))
  exact this.symm

omit [DecidableEq P] in
/-- **Clause 4 at a proper cell** (grade two). -/
theorem Core3.clause4_2 (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T))
    (s : Core2 (gradeP := gradeP) (T := T)) {c : P} (hc : gradeP c ≤ 2) :
    min (t.dec2 (s.F c)) (t.rho2 st s) = min (t.F c) (t.rho2 st s) := by
  set w := t.wit2 st with hw
  set η := meet₂ st w s with hη
  have hagree : min (w.F c) η = min (s.F c) η := (meet₂_agree st w s).1 c hc
  have hFc : t.F c = t.dec2 (w.F c) := (t.dec2_witness st hc).symm
  have hmono := t.dec2_mono
  show min (t.dec2 (s.F c)) (t.dec2 η) = min (t.F c) (t.dec2 η)
  rw [hFc]
  rcases lt_or_ge (s.F c) η with hlt | hge
  · rw [min_eq_left hlt.le] at hagree
    have hw' : w.F c = s.F c := by
      by_contra hne
      rcases lt_or_gt_of_ne hne with h | h
      · rw [min_eq_left (h.trans hlt).le] at hagree; exact hne hagree
      · have : η ≤ w.F c := by
          by_contra h'
          rw [min_eq_left (not_le.mp h').le] at hagree
          exact hne hagree
        rw [min_eq_right this] at hagree
        exact absurd hagree.symm (ne_of_lt hlt)
    rw [hw']
  · rw [min_eq_right hge] at hagree
    have hwge : η ≤ w.F c := by
      by_contra h'
      rw [min_eq_left (not_le.mp h').le] at hagree
      exact absurd hagree (ne_of_lt (not_le.mp h'))
    rw [min_eq_right (hmono hge), min_eq_right (hmono hwge)]

/-! ### Lower sets and rows -/

abbrev Low1 (gradeP : P → ℕ) (T : ℕ) := {c : P // gradeP c ≤ 1} ⊕ Row1 gradeP T
abbrev Low2 (gradeP : P → ℕ) (T : ℕ) :=
  {c : P // gradeP c ≤ 2} ⊕ Row1 gradeP T ⊕ Core2 (gradeP := gradeP) (T := T)
abbrev Low3 (gradeP : P → ℕ) (T : ℕ) :=
  {c : P // gradeP c ≤ 3} ⊕ Row1 gradeP T ⊕ Core2 (gradeP := gradeP) (T := T) ⊕
    Core3 (gradeP := gradeP) (T := T)

def Low1.grade : Low1 gradeP T → ℕ
  | Sum.inl c => gradeP c.1
  | Sum.inr _ => 1
def Low2.grade : Low2 gradeP T → ℕ
  | Sum.inl c => gradeP c.1
  | Sum.inr (Sum.inl _) => 1
  | Sum.inr (Sum.inr _) => 2
def Low3.grade : Low3 gradeP T → ℕ
  | Sum.inl c => gradeP c.1
  | Sum.inr (Sum.inl _) => 1
  | Sum.inr (Sum.inr (Sum.inl _)) => 2
  | Sum.inr (Sum.inr (Sum.inr _)) => 3

noncomputable def Row1.row (H : Row1 gradeP T) : Low1 gradeP T → ExtOrd := fun d =>
  match d with
  | Sum.inl c => H.G c.1
  | Sum.inr H' => meet₁ H H'

noncomputable def Core2.row (st : Setting gradeP T) (s : Core2 (gradeP := gradeP) (T := T)) :
    Low2 gradeP T → ExtOrd := fun d =>
  match d with
  | Sum.inl c => s.F c.1
  | Sum.inr (Sum.inl H) => s.rho st H
  | Sum.inr (Sum.inr s') => meet₂ st s s'

noncomputable def Core3.rowOn1 (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) :
    Low1 gradeP T → ExtOrd := fun d =>
  match d with
  | Sum.inl c => t.F c.1
  | Sum.inr H => t.rho1 st H

noncomputable def Core3.rowOn2 (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) :
    Low2 gradeP T → ExtOrd := fun d =>
  match d with
  | Sum.inl c => t.F c.1
  | Sum.inr (Sum.inl H) => t.rho1 st H
  | Sum.inr (Sum.inr s) => t.rho2 st s

omit [DecidableEq P] in
/-- **Cross-level locality `3 → 1`**: the row of a level-one cell transforms to the level-three row
capped at the directed value, with the grade-one decoder as shifter. -/
theorem Core3.cross31 (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T))
    (H : Row1 gradeP T) :
    TransformsTo Low1.grade H.row (fun d => min (t.rowOn1 st d) (t.rho1 st H)) := by
  have hγ : SelfVis 1 t.γ := t.γ_vis.mono (by omega)
  have hS : ∀ v ∈ valuesAt gradeP t.F 1, ofOrd v ≤ t.γ := fun v hv => by
    obtain ⟨c, -, hc⟩ := (mem_valuesAt gradeP).mp hv
    rw [← hc]; exact t.F_le c
  have h := transformsTo_of_shift 1 (valuesAt gradeP t.F 1) t.γ Low1.grade hγ hS H.row
    (t.rho1_selfVis st H)
  have e : (fun d => min (shift 1 (valuesAt gradeP t.F 1) t.γ (H.row d))
      (if Low1.grade d ≤ 1 then t.rho1 st H else ⊥)) =
      fun d => min (t.rowOn1 st d) (t.rho1 st H) := by
    funext d
    rcases d with c | H'
    · show min (dec1 gradeP t.F t.γ (H.G c.1)) (if gradeP c.1 ≤ 1 then t.rho1 st H else ⊥) =
        min (t.F c.1) (t.rho1 st H)
      rw [ite_eq_left c.2]
      exact clause4_1 st.hT t.F (t.orderly st) hγ t.F_le H c.2
    · show min (dec1 gradeP t.F t.γ (meet₁ H H')) (if (1 : ℕ) ≤ 1 then t.rho1 st H else ⊥) =
        min (t.rho1 st H') (t.rho1 st H)
      rw [ite_eq_left (le_refl 1)]
      have hmono := dec1_mono gradeP t.F hγ t.F_le
      show min (dec1 gradeP t.F t.γ (meet₁ H H')) (dec1 gradeP t.F t.γ (meet₁ (witness1 st.hT t.F
          (t.orderly st)) H)) =
        min (dec1 gradeP t.F t.γ (meet₁ (witness1 st.hT t.F (t.orderly st)) H'))
          (dec1 gradeP t.F t.γ (meet₁ (witness1 st.hT t.F (t.orderly st)) H))
      rw [← Monotone.map_min hmono, ← Monotone.map_min hmono, meet₁_ultra]
  rw [e] at h
  exact h

omit [DecidableEq P] in
/-- **Cross-level locality `3 → 2`**, including the mixed square at the level-one stratum. -/
theorem Core3.cross32 (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T))
    (s : Core2 (gradeP := gradeP) (T := T)) :
    TransformsTo Low2.grade (s.row st) (fun d => min (t.rowOn2 st d) (t.rho2 st s)) := by
  have hγ : SelfVis 2 t.γ := t.γ_vis.mono (by omega)
  have hS : ∀ v ∈ valuesAt gradeP t.F 2, ofOrd v ≤ t.γ := fun v hv => by
    obtain ⟨c, -, hc⟩ := (mem_valuesAt gradeP).mp hv
    rw [← hc]; exact t.F_le c
  have h := transformsTo_of_shift 2 (valuesAt gradeP t.F 2) t.γ Low2.grade hγ hS (s.row st)
    (t.rho2_selfVis st s)
  have e : (fun d => min (shift 2 (valuesAt gradeP t.F 2) t.γ (s.row st d))
      (if Low2.grade d ≤ 2 then t.rho2 st s else ⊥)) =
      fun d => min (t.rowOn2 st d) (t.rho2 st s) := by
    funext d
    rcases d with c | H | s'
    · show min (t.dec2 (s.F c.1)) (if gradeP c.1 ≤ 2 then t.rho2 st s else ⊥) =
        min (t.F c.1) (t.rho2 st s)
      rw [ite_eq_left c.2]
      exact t.clause4_2 st s c.2
    · show min (t.dec2 (s.rho st H)) (if (1 : ℕ) ≤ 2 then t.rho2 st s else ⊥) =
        min (t.rho1 st H) (t.rho2 st s)
      rw [ite_eq_left (by omega)]
      exact t.mixed_square st s H
    · show min (t.dec2 (meet₂ st s s')) (if (2 : ℕ) ≤ 2 then t.rho2 st s else ⊥) =
        min (t.rho2 st s') (t.rho2 st s)
      rw [ite_eq_left (le_refl 2)]
      have hmono := t.dec2_mono
      show min (t.dec2 (meet₂ st s s')) (t.dec2 (meet₂ st (t.wit2 st) s)) =
        min (t.dec2 (meet₂ st (t.wit2 st) s')) (t.dec2 (meet₂ st (t.wit2 st) s))
      rw [← Monotone.map_min hmono, ← Monotone.map_min hmono, meet₂_ultra]
  rw [e] at h
  exact h

/-! ### Same-level meets at level three, on the complete lower row -/

def agree₃ (st : Setting gradeP T) (t t' : Core3 (gradeP := gradeP) (T := T)) (η : ExtOrd) : Prop :=
  (∀ c, gradeP c ≤ 3 → min (t.F c) η = min (t'.F c) η) ∧
  (∀ H : Row1 gradeP T, min (t.rho1 st H) η = min (t'.rho1 st H) η) ∧
  ∀ s : Core2 (gradeP := gradeP) (T := T), min (t.rho2 st s) η = min (t'.rho2 st s) η

omit [DecidableEq P] in
theorem agree₃_symm (st : Setting gradeP T) {t t' : Core3 (gradeP := gradeP) (T := T)} {η : ExtOrd}
    (h : agree₃ st t t' η) : agree₃ st t' t η :=
  ⟨fun c hc => (h.1 c hc).symm, fun H => (h.2.1 H).symm, fun s => (h.2.2 s).symm⟩

omit [DecidableEq P] in
theorem agree₃_of_le (st : Setting gradeP T) {t t' : Core3 (gradeP := gradeP) (T := T)} {η η'
    : ExtOrd}
    (h : agree₃ st t t' η) (hle : η' ≤ η) : agree₃ st t t' η' :=
  ⟨fun c hc => by rw [← min_eq_right hle, ← min_assoc, h.1 c hc, min_assoc],
   fun H => by rw [← min_eq_right hle, ← min_assoc, h.2.1 H, min_assoc],
   fun s => by rw [← min_eq_right hle, ← min_assoc, h.2.2 s, min_assoc]⟩

omit [DecidableEq P] in
theorem agree₃_trans (st : Setting gradeP T) {t t' t'' : Core3 (gradeP := gradeP) (T := T)}
    {η : ExtOrd} (h : agree₃ st t t' η) (h' : agree₃ st t' t'' η) : agree₃ st t t'' η :=
  ⟨fun c hc => (h.1 c hc).trans (h'.1 c hc), fun H => (h.2.1 H).trans (h'.2.1 H),
   fun s => (h.2.2 s).trans (h'.2.2 s)⟩

open Classical in
noncomputable def agreeSet₃ (st : Setting gradeP T) (t t' : Core3 (gradeP := gradeP) (T := T)) :
    Finset ExtOrd :=
  (codedAlphabet 3 T).filter fun η => η ≤ min t.γ t'.γ ∧ SelfVis 3 η ∧ agree₃ st t t' η

omit [DecidableEq P] in
theorem mem_agreeSet₃ (st : Setting gradeP T) {t t' : Core3 (gradeP := gradeP) (T := T)} {η
    : ExtOrd} :
    η ∈ agreeSet₃ st t t' ↔
      η ∈ codedAlphabet 3 T ∧ η ≤ min t.γ t'.γ ∧ SelfVis 3 η ∧ agree₃ st t t' η := by
  classical
  unfold agreeSet₃; simp only [Finset.mem_filter]

omit [DecidableEq P] in
theorem bot_mem_agreeSet₃ (st : Setting gradeP T) (t t' : Core3 (gradeP := gradeP) (T := T)) :
    (⊥ : ExtOrd) ∈ agreeSet₃ st t t' :=
  (mem_agreeSet₃ st).mpr ⟨bot_mem_codedAlphabet 3 T, bot_le, selfVis_bot 3,
    ⟨fun _ _ => by simp, fun _ => by simp, fun _ => by simp⟩⟩

noncomputable def meet₃ (st : Setting gradeP T) (t t' : Core3 (gradeP := gradeP) (T := T))
    : ExtOrd :=
  (agreeSet₃ st t t').max' ⟨⊥, bot_mem_agreeSet₃ st t t'⟩

omit [DecidableEq P] in
theorem meet₃_mem (st : Setting gradeP T) (t t' : Core3 (gradeP := gradeP) (T := T)) :
    meet₃ st t t' ∈ agreeSet₃ st t t' := Finset.max'_mem _ _
omit [DecidableEq P] in
theorem le_meet₃ (st : Setting gradeP T) {t t' : Core3 (gradeP := gradeP) (T := T)} {η : ExtOrd}
    (h : η ∈ agreeSet₃ st t t') : η ≤ meet₃ st t t' := Finset.le_max' _ _ h
omit [DecidableEq P] in
theorem meet₃_le (st : Setting gradeP T) (t t' : Core3 (gradeP := gradeP) (T := T)) :
    meet₃ st t t' ≤ min t.γ t'.γ := ((mem_agreeSet₃ st).mp (meet₃_mem st t t')).2.1
omit [DecidableEq P] in
theorem meet₃_selfVis (st : Setting gradeP T) (t t' : Core3 (gradeP := gradeP) (T := T)) :
    SelfVis 3 (meet₃ st t t') := ((mem_agreeSet₃ st).mp (meet₃_mem st t t')).2.2.1
omit [DecidableEq P] in
theorem meet₃_agree (st : Setting gradeP T) (t t' : Core3 (gradeP := gradeP) (T := T)) :
    agree₃ st t t' (meet₃ st t t') := ((mem_agreeSet₃ st).mp (meet₃_mem st t t')).2.2.2
omit [DecidableEq P] in
theorem meet₃_mem_V (st : Setting gradeP T) (t t' : Core3 (gradeP := gradeP) (T := T)) :
    meet₃ st t t' ∈ codedAlphabet 3 T := ((mem_agreeSet₃ st).mp (meet₃_mem st t t')).1

omit [DecidableEq P] in
theorem meet₃_comm (st : Setting gradeP T) (t t' : Core3 (gradeP := gradeP) (T := T)) :
    meet₃ st t t' = meet₃ st t' t := by
  apply le_antisymm
  · refine le_meet₃ st ((mem_agreeSet₃ st).mpr ⟨meet₃_mem_V st t t', ?_, meet₃_selfVis st t t',
      agree₃_symm st (meet₃_agree st t t')⟩)
    rw [min_comm]; exact meet₃_le st t t'
  · refine le_meet₃ st ((mem_agreeSet₃ st).mpr ⟨meet₃_mem_V st t' t, ?_, meet₃_selfVis st t' t,
      agree₃_symm st (meet₃_agree st t' t)⟩)
    rw [min_comm]; exact meet₃_le st t' t

omit [DecidableEq P] in
theorem min_meet₃_le (st : Setting gradeP T) (w t t' : Core3 (gradeP := gradeP) (T := T)) :
    min (meet₃ st w t) (meet₃ st w t') ≤ meet₃ st t t' := by
  refine le_meet₃ st ((mem_agreeSet₃ st).mpr ⟨(codedAlphabet_isAlph 3 T).min_mem _
    (meet₃_mem_V st w t) _ (meet₃_mem_V st w t'), ?_,
    selfVis_min (meet₃_selfVis st w t) (meet₃_selfVis st w t'), ?_⟩)
  · exact le_min ((min_le_left _ _).trans ((meet₃_le st w t).trans (min_le_right _ _)))
      ((min_le_right _ _).trans ((meet₃_le st w t').trans (min_le_right _ _)))
  · exact agree₃_trans st
      (agree₃_symm st (agree₃_of_le st (meet₃_agree st w t) (min_le_left _ _)))
      (agree₃_of_le st (meet₃_agree st w t') (min_le_right _ _))

omit [DecidableEq P] in
theorem meet₃_ultra (st : Setting gradeP T) (w t t' : Core3 (gradeP := gradeP) (T := T)) :
    min (meet₃ st w t') (meet₃ st w t) = min (meet₃ st t t') (meet₃ st w t) := by
  have h1 := min_meet₃_le st w t t'
  have h2 := min_meet₃_le st t' w t
  have h3 := min_meet₃_le st t w t'
  rw [meet₃_comm st t' w, meet₃_comm st t' t] at h2
  rw [meet₃_comm st t w] at h3
  exact ultra_identity h1 h2 h3

noncomputable def Core3.row (st : Setting gradeP T) (t : Core3 (gradeP := gradeP) (T := T)) :
    Low3 gradeP T → ExtOrd := fun d =>
  match d with
  | Sum.inl c => t.F c.1
  | Sum.inr (Sum.inl H) => t.rho1 st H
  | Sum.inr (Sum.inr (Sum.inl s)) => t.rho2 st s
  | Sum.inr (Sum.inr (Sum.inr t')) => meet₃ st t t'

omit [DecidableEq P] in
/-- **Same-level meet locality at level three**, on the complete lower row (proper values, level-one
directed values, level-two directed values, level-three meets). -/
theorem Core3.same3 (st : Setting gradeP T) (t t' : Core3 (gradeP := gradeP) (T := T)) :
    TransformsTo Low3.grade (t.row st) (fun d => min (t'.row st d) (meet₃ st t' t)) := by
  set m := meet₃ st t' t with hm
  refine ⟨fun k => if k ≤ 3 then m else ⊥, id, ?_, ?_, rfl, fun _ _ h => h,
    fun _ _ _ _ _ => rfl, ?_⟩
  · intro a b hab
    dsimp only
    split_ifs with h1 h2 <;> first | exact le_rfl | exact bot_le | omega
  · intro n
    dsimp only
    split_ifs with h
    · exact ((meet₃_selfVis st t' t).mono h).symm
    · simp
  · intro d
    have hag := meet₃_agree st t' t
    rcases d with c | H | s | t''
    · show min (t'.F c.1) m = min (id (t.F c.1)) (if gradeP c.1 ≤ 3 then m else ⊥)
      rw [ite_eq_left c.2]; exact hag.1 c.1 c.2
    · show min (t'.rho1 st H) m = min (id (t.rho1 st H)) (if (1 : ℕ) ≤ 3 then m else ⊥)
      rw [ite_eq_left (by omega)]; exact hag.2.1 H
    · show min (t'.rho2 st s) m = min (id (t.rho2 st s)) (if (2 : ℕ) ≤ 3 then m else ⊥)
      rw [ite_eq_left (by omega)]; exact hag.2.2 s
    · show min (meet₃ st t' t'') m = min (id (meet₃ st t t'')) (if (3 : ℕ) ≤ 3 then m else ⊥)
      rw [ite_eq_left (le_refl 3)]
      simp only [id]
      rw [hm, meet₃_ultra st t' t t'', meet₃_comm st t t'']

end Fragment

end VaughtConjecture.Knight

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.ThreeLevelLocality
section _Consolidated_011

/-! # The remaining localities of the three-level fragment

`Knight/ThreeLevelFragment.lean` proves the cross-level localities `3 → 1`, `3 → 2` and the
same-level locality at level three.  A finite scheme assembled from the fragment's cells needs
the rest: the same-level locality at level one (`Row1.same1`), the cross-level locality `2 → 1`
(`Core2.cross21`, the grade-one decoder as shifter, the level-three proof verbatim), and the
same-level locality at level two (`Core2.same2`), together with the self-visibility and the cap
attainment of the level-two directed values (`Core2.rho_selfVis`, `Core2.rho_wit`, `Core2.rho_le`).
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

section Fragment

variable {P : Type*} [Fintype P] [DecidableEq P] {gradeP : P → ℕ} {T : ℕ}

omit [Fintype P] [DecidableEq P] in
theorem Low1.grade_le_one (d : Low1 gradeP T) : Low1.grade d ≤ 1 := by
  rcases d with d | d
  · exact d.2
  · exact le_rfl

omit [Fintype P] [DecidableEq P] in
theorem Low2.grade_le_two (d : Low2 gradeP T) : Low2.grade d ≤ 2 := by
  rcases d with d | d | d
  · exact d.2
  · exact by simp [Low2.grade]
  · exact le_rfl

omit [Fintype P] [DecidableEq P] in
/-- **Same-level locality at level one**: identity shifter, the meet as suppressor. -/
theorem Row1.same1 (H H' : Row1 gradeP T) :
    TransformsTo Low1.grade H.row (fun d => min (H'.row d) (meet₁ H' H)) := by
  refine ⟨fun k => if k ≤ 1 then meet₁ H' H else ⊥, id, ?_, ?_, rfl, fun _ _ h => h,
    fun _ _ _ _ _ => rfl, ?_⟩
  · intro a b hab
    dsimp only
    split_ifs with h1 h2 <;> first | exact le_rfl | exact bot_le | omega
  · intro n
    dsimp only
    split_ifs with h
    · exact ((meet₁_selfVis H' H).mono h).symm
    · simp
  · intro d
    have hag := meet₁_agree H' H
    rcases d with c | H''
    · change min (H'.G c.1) (meet₁ H' H) = min (id (H.G c.1)) (if gradeP c.1 ≤ 1 then _ else ⊥)
      rw [ite_eq_left c.2]; exact hag c.1 c.2
    · change min (meet₁ H' H'') (meet₁ H' H) = min (id (meet₁ H H'')) (if (1 : ℕ) ≤ 1 then _ else ⊥)
      rw [ite_eq_left le_rfl]
      simp only [id]
      rw [meet₁_ultra H' H H'', meet₁_comm H H'']

omit [DecidableEq P] in
theorem Core2.rho_selfVis (st : Setting gradeP T) (s : Core2 (gradeP := gradeP) (T := T))
    (H : Row1 gradeP T) : SelfVis 1 (s.rho st H) :=
  shift_selfVis_of_selfVis (s.γ_vis.mono (by omega)) (meet₁_selfVis _ H)

omit [DecidableEq P] in
/-- The directed value of a level-two cell at its own witness is its cap. -/
theorem Core2.rho_wit (st : Setting gradeP T) (s : Core2 (gradeP := gradeP) (T := T)) :
    s.rho st (s.wit st) = s.γ :=
  dirVal1_witness st.hT s.F (s.orderly st) s.γ

omit [DecidableEq P] in
theorem Core2.rho_le (st : Setting gradeP T) (s : Core2 (gradeP := gradeP) (T := T))
    (H : Row1 gradeP T) : s.rho st H ≤ s.γ :=
  dirVal1_le st.hT s.F (s.orderly st) (s.γ_vis.mono (by omega)) s.F_le H

/-- The level-two row restricted to the level-one lower set. -/
noncomputable def Core2.rowOn1 (st : Setting gradeP T) (s : Core2 (gradeP := gradeP) (T := T)) :
    Low1 gradeP T → ExtOrd := fun d =>
  match d with
  | Sum.inl c => s.F c.1
  | Sum.inr H => s.rho st H

omit [DecidableEq P] in
/-- **Cross-level locality `2 → 1`**: the level-one row transforms to the level-two row capped at
the directed value (the grade-one decoder as shifter; the level-three proof verbatim). -/
theorem Core2.cross21 (st : Setting gradeP T) (s : Core2 (gradeP := gradeP) (T := T))
    (H : Row1 gradeP T) :
    TransformsTo Low1.grade H.row (fun d => min (s.rowOn1 st d) (s.rho st H)) := by
  have hγ : SelfVis 1 s.γ := s.γ_vis.mono (by omega)
  have hS : ∀ v ∈ valuesAt gradeP s.F 1, ofOrd v ≤ s.γ := fun v hv => by
    obtain ⟨c, -, hc⟩ := (mem_valuesAt gradeP).mp hv
    rw [← hc]; exact s.F_le c
  have h := transformsTo_of_shift 1 (valuesAt gradeP s.F 1) s.γ Low1.grade hγ hS H.row
    (s.rho_selfVis st H)
  have e : (fun d => min (shift 1 (valuesAt gradeP s.F 1) s.γ (H.row d))
      (if Low1.grade d ≤ 1 then s.rho st H else ⊥)) =
      fun d => min (s.rowOn1 st d) (s.rho st H) := by
    funext d
    rcases d with c | H'
    · change min (dec1 gradeP s.F s.γ (H.G c.1)) (if gradeP c.1 ≤ 1 then s.rho st H else ⊥) =
        min (s.F c.1) (s.rho st H)
      rw [ite_eq_left c.2]
      exact clause4_1 st.hT s.F (s.orderly st) hγ s.F_le H c.2
    · change min (dec1 gradeP s.F s.γ (meet₁ H H')) (if (1 : ℕ) ≤ 1 then s.rho st H else ⊥) =
        min (s.rho st H') (s.rho st H)
      rw [ite_eq_left (le_refl 1)]
      have hmono := dec1_mono gradeP s.F hγ s.F_le
      change min (dec1 gradeP s.F s.γ (meet₁ H H'))
          (dec1 gradeP s.F s.γ (meet₁ (witness1 st.hT s.F (s.orderly st)) H)) =
        min (dec1 gradeP s.F s.γ (meet₁ (witness1 st.hT s.F (s.orderly st)) H'))
          (dec1 gradeP s.F s.γ (meet₁ (witness1 st.hT s.F (s.orderly st)) H))
      rw [← Monotone.map_min hmono, ← Monotone.map_min hmono, meet₁_ultra]
  rw [e] at h
  exact h

omit [DecidableEq P] in
/-- **Same-level locality at level two**: identity shifter, the level-two meet as suppressor. -/
theorem Core2.same2 (st : Setting gradeP T) (s s' : Core2 (gradeP := gradeP) (T := T)) :
    TransformsTo Low2.grade (s.row st) (fun d => min (s'.row st d) (meet₂ st s' s)) := by
  refine ⟨fun k => if k ≤ 2 then meet₂ st s' s else ⊥, id, ?_, ?_, rfl, fun _ _ h => h,
    fun _ _ _ _ _ => rfl, ?_⟩
  · intro a b hab
    dsimp only
    split_ifs with h1 h2 <;> first | exact le_rfl | exact bot_le | omega
  · intro n
    dsimp only
    split_ifs with h
    · exact ((meet₂_selfVis st s' s).mono h).symm
    · simp
  · intro d
    have hag := meet₂_agree st s' s
    rcases d with c | H | s''
    · change min (s'.F c.1) (meet₂ st s' s) =
        min (id (s.F c.1)) (if gradeP c.1 ≤ 2 then _ else ⊥)
      rw [ite_eq_left c.2]; exact hag.1 c.1 c.2
    · change min (s'.rho st H) (meet₂ st s' s) =
        min (id (s.rho st H)) (if (1 : ℕ) ≤ 2 then _ else ⊥)
      rw [ite_eq_left (by omega)]; exact hag.2 H
    · change min (meet₂ st s' s'') (meet₂ st s' s) =
        min (id (meet₂ st s s'')) (if (2 : ℕ) ≤ 2 then _ else ⊥)
      rw [ite_eq_left le_rfl]
      simp only [id]
      rw [meet₂_ultra st s' s s'', meet₂_comm st s s'']

end Fragment

end VaughtConjecture.Knight

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.VisibilityBandArithmetic
section _Consolidated_012

/-! # Elementary visibility band arithmetic

The arithmetic shared by finite lawful provisional lifts and the arbitrary-ordinal
ratchet. Public declarations retain their original statements and proofs.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Value ExtOrd

namespace Value

theorem limitPart_limitPart (μ : Ordinal.{0}) : limitPart (limitPart μ) = limitPart μ := by
  have h := limitPart_limitPart_add_nat μ 0
  simpa using h

/-- A value between `limitPart μ` and `limitPart μ + K'` has the limit part of `μ`. -/
theorem limitPart_eq_of_le_of_lt {μ z : Ordinal.{0}} {K' : ℕ} (h1 : limitPart μ ≤ z)
    (h2 : z < limitPart μ + K') : limitPart z = limitPart μ := by
  apply le_antisymm
  · have := limitPart_mono h2.le
    rwa [limitPart_limitPart_add_nat] at this
  · have := limitPart_mono h1
    rwa [limitPart_limitPart] at this

theorem le_visibilityReplace_self (μ : Ordinal.{0}) (K : ℕ) : μ ≤ visibilityReplace μ K K := by
  unfold visibilityReplace ordinalReplace
  split
  · next h =>
    calc μ = limitPart μ + finitePart μ := (decomposition μ).symm
      _ ≤ limitPart μ + K := add_le_add (le_refl _) ((Nat.cast_le (α := Ordinal.{0})).mpr h.le)
  · exact le_rfl

theorem le_extVisibilityReplace_self (v : ExtOrd) (K : ℕ) : v ≤ extVisibilityReplace v K K := by
  rcases ExtOrd.cases v with rfl | rfl | ⟨μ, rfl⟩
  · simp
  · simp
  · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
    exact le_visibilityReplace_self μ K

end Value

end VaughtConjecture.Knight

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.FiniteBandReadback
section _Consolidated_013

/-! # Finite band readback for higher stage types

The band case of Lemma 5.5.2 uses only ordinal arithmetic, lawful finite labels,
and provisional values of the literal reduct. The public declarations retain
their original names and proofs and are re-exported by `ExpansionUniqueness`.

This supplier excludes the expansion-uniqueness, reduct-model, block-geometry,
and provisional-ratchet cones. Visibility arithmetic is supplied independently;
`Model` remains upstream of the provisional definitions in `Terminal`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd

/-! ### Ordinal band arithmetic -/

namespace Value

theorem limitPart_of_succLimit {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) :
    limitPart α = α :=
  le_antisymm (limitPart_le α) (succLimit_le_limitPart hα le_rfl)

theorem limitPart_succLimit_add_nat {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) (i : ℕ) :
    limitPart (α + i) = α := by
  have h := limitPart_limitPart_add_nat α i
  rwa [limitPart_of_succLimit hα] at h

theorem finitePart_succLimit_add_nat {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) (i : ℕ) :
    finitePart (α + i) = i := by
  have h := finitePart_limitPart_add_nat α i
  rwa [limitPart_of_succLimit hα] at h

theorem exists_nat_of_lt_add_omega {α μ : Ordinal.{0}} (hle : α ≤ μ)
    (hlt : μ < α + Ordinal.omega0) : ∃ k : ℕ, μ = α + k := by
  obtain ⟨k, hk⟩ := Ordinal.lt_omega0.mp ((Ordinal.sub_lt_of_le hle).mpr hlt)
  exact ⟨k, by rw [← hk, Ordinal.add_sub_cancel_of_le hle]⟩

/-- `visibilityReplace` below the threshold: `μ ⊔_K i = limitPart μ + i` when `fp μ < K`. -/
theorem visibilityReplace_of_finitePart_lt {μ : Ordinal.{0}} {K i : ℕ} (h : finitePart μ < K) :
    visibilityReplace μ K i = limitPart μ + i := by
  unfold visibilityReplace ordinalReplace
  rw [ite_eq_left h]

/-- `limitPart μ + K ≤ μ ⊔_K K` always. -/
theorem limitPart_add_le_visibilityReplace (μ : Ordinal.{0}) (K : ℕ) :
    limitPart μ + K ≤ visibilityReplace μ K K := by
  unfold visibilityReplace ordinalReplace
  by_cases h : finitePart μ < K
  · rw [ite_eq_left h]
  · rw [ite_eq_right h]
    calc limitPart μ + K ≤ limitPart μ + finitePart μ :=
          add_le_add (le_refl _) ((Nat.cast_le (α := Ordinal.{0})).mpr (not_lt.mp h))
      _ = μ := decomposition μ

end Value

namespace ExtOrd

theorem exists_nat_of_mem_band {α : Ordinal.{0}} {x : ExtOrd} (hle : ofOrd α ≤ x)
    (hlt : x < ofOrd (α + Ordinal.omega0)) : ∃ k : ℕ, x = ofOrd (α + k) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨μ, rfl⟩
  · exact absurd hle (not_le.mpr (bot_lt_ofOrd α))
  · exact absurd hlt (not_lt.mpr le_top)
  · obtain ⟨k, hk⟩ := Value.exists_nat_of_lt_add_omega (ofOrd_le_ofOrd.mp hle)
      (ofOrd_lt_ofOrd.mp hlt)
    exact ⟨k, by rw [hk]⟩

end ExtOrd

namespace StageType

variable {α β : Ordinal.{0}} {n : ℕ}

/-- **Orderliness pins the band of an `∞`-cell**: a label `≥ α` (`α` a limit) at a cell of
grade `K` is `≥ α + K` (self-visibility at `K` means finite part `≥ K`). -/
theorem label_ge_add_grade (hα : Order.IsSuccLimit α) {q : S β n} (Θ : Cell q.scheme.scheme)
    (hge : ofOrd α ≤ q.label Θ) :
    ofOrd (α + q.scheme.scheme.grade Θ) ≤ q.label Θ := by
  have hord : q.label Θ = extVisibilityReplace (q.label Θ) (q.scheme.scheme.grade Θ)
      (q.scheme.scheme.grade Θ) := q.respects.orderly Θ
  rcases ExtOrd.cases (q.label Θ) with hb | ht | ⟨μ, hμ⟩
  · rw [hb] at hge
    exact absurd hge (not_le.mpr (bot_lt_ofOrd α))
  · rw [ht]
    exact le_top
  · rw [hμ] at hord hge ⊢
    rw [extVisibilityReplace_ofOrd, ofOrd_inj] at hord
    have hK := (visibilityReplace_self_iff μ _).mp hord.symm
    rw [ofOrd_le_ofOrd] at hge ⊢
    calc α + (q.scheme.scheme.grade Θ : Ordinal.{0}) ≤ limitPart μ + finitePart μ :=
          add_le_add (succLimit_le_limitPart hα hge) ((Nat.cast_le (α := Ordinal.{0})).mpr hK)
      _ = μ := decomposition μ

/-- The top witness: a full-scope `∞`-cell of grade `K^q` above any `∞`-cell. -/
theorem exists_top_witness {q : S β n} {Xi : Cell q.scheme.scheme} (htop : q.label Xi = ⊤) :
    ∃ Θ : Cell q.scheme.scheme, GradedLe (q.scheme.scheme.cell Xi) (q.scheme.scheme.cell Θ) ∧
      q.scheme.scheme.scope Θ = Finset.univ ∧ q.scheme.scheme.grade Θ = q.topGrade ∧
      q.label Θ = ⊤ := by
  have hmem := grade_mem_topGrades htop
  have hbdd := q.topGrades_bddAbove
  obtain ⟨Θ, hsc, hgr, hΘtop⟩ : q.topGrade ∈ q.topGrades := Nat.sSup_mem ⟨_, hmem⟩ hbdd
  refine ⟨Θ, ⟨?_, ?_⟩, hsc, hgr, hΘtop⟩
  · change q.scheme.scheme.scope Xi ⊆ q.scheme.scheme.scope Θ
    rw [hsc]
    exact Finset.subset_univ _
  · change q.scheme.scheme.grade Xi ≤ q.scheme.scheme.grade Θ
    rw [hgr]
    exact le_csSup hbdd hmem

/-- Any `∞`-cell has grade `≤ K^q`. -/
theorem grade_le_topGrade_of_top {q : S β n} {Xi : Cell q.scheme.scheme}
    (htop : q.label Xi = ⊤) : q.scheme.scheme.grade Xi ≤ q.topGrade :=
  le_csSup q.topGrades_bddAbove (grade_mem_topGrades htop)

/-! ### Reading the transform of the labelling at a top cell -/

/-- The locality data of the labelling of `q` at `Θ` (Def. 2.5.4(1)), spelled out. -/
theorem locality_label_data (q : S β n) (Θ : Cell q.scheme.scheme) :
    ∃ (g : ℕ → ExtOrd) (σ : ExtOrd → ExtOrd),
      (∀ n m : ℕ, n < m → g m ≤ g n) ∧ σ ⊥ = ⊥ ∧ Monotone σ ∧
      (∀ (a : ExtOrd) (k : ℕ), σ a ≤ g k → ∀ i : ℕ, i ≤ k →
        σ (extVisibilityReplace a k i) = extVisibilityReplace (σ a) k i) ∧
      (∀ d : q.scheme.scheme.below (q.scheme.scheme.cell Θ),
        min (q.label d.1) (q.label Θ) =
          min (σ (q.scheme.rows.E Θ d)) (g (q.scheme.scheme.grade d.1))) ∧
      q.label Θ ≤ g (q.scheme.scheme.grade Θ) := by
  obtain ⟨g, σ, hganti, -, hσbot, hσmono, hσ5, hloc⟩ := q.respects.locality Θ
  refine ⟨g, σ, hganti, hσbot, hσmono, hσ5, fun d => hloc d, ?_⟩
  have h : min (q.label Θ) (q.label Θ) =
      min (σ (q.scheme.rows.E Θ ⟨Θ, GradedLe.refl _⟩)) (g (q.scheme.scheme.grade Θ)) :=
    hloc ⟨Θ, GradedLe.refl _⟩
  rw [min_self] at h
  rw [h]
  exact min_le_right _ _

theorem g_le_of_le {g : ℕ → ExtOrd} (hganti : ∀ n m : ℕ, n < m → g m ≤ g n) {k K : ℕ}
    (h : k ≤ K) : g K ≤ g k := by
  rcases h.lt_or_eq with hlt | heq
  · exact hganti _ _ hlt
  · rw [heq]

/-- **Pinning**: below a top cell, the transform reproduces every label strictly below the
label of the top cell: `σ (E(Θ)(d)) = q(d) ≤ g (grade Θ)`. -/
theorem sigma_eq_of_lt_label {q : S β n} {Θ : Cell q.scheme.scheme} {g : ℕ → ExtOrd}
    {σ : ExtOrd → ExtOrd} (hganti : ∀ n m : ℕ, n < m → g m ≤ g n)
    (hΘg : q.label Θ ≤ g (q.scheme.scheme.grade Θ))
    {d : q.scheme.scheme.below (q.scheme.scheme.cell Θ)}
    (hd : min (q.label d.1) (q.label Θ) =
      min (σ (q.scheme.rows.E Θ d)) (g (q.scheme.scheme.grade d.1)))
    (hlt : q.label d.1 < q.label Θ) :
    σ (q.scheme.rows.E Θ d) = q.label d.1 ∧
      σ (q.scheme.rows.E Θ d) ≤ g (q.scheme.scheme.grade Θ) := by
  have hgd : g (q.scheme.scheme.grade Θ) ≤ g (q.scheme.scheme.grade d.1) :=
    g_le_of_le hganti d.2.2
  rw [min_eq_left hlt.le] at hd
  rcases le_total (σ (q.scheme.rows.E Θ d)) (g (q.scheme.scheme.grade d.1)) with hle | hle
  · rw [min_eq_left hle] at hd
    refine ⟨hd.symm, ?_⟩
    rw [← hd]
    exact hlt.le.trans hΘg
  · rw [min_eq_right hle] at hd
    exact absurd (lt_of_lt_of_le hlt (hΘg.trans hgd)) (not_lt.mpr hd.ge)

/-! ### The band case -/

/-- **Lemma 5.5.2, band case**: if `N(Ξ) = α + i` with `i < K^q` (top grade of the reduct),
then the reduct's provisional value at `Ξ` is `α + i`. -/
theorem isProvisionalValue_band_of_expansion (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    {q : S β n} (Xi : Cell q.scheme.scheme) {i : ℕ} (hXi : q.label Xi = ofOrd (α + i))
    (hK : i < (reduceType hα hαβ q).topGrade) :
    (reduceType hα hαβ q).IsProvisionalValue Xi (ofOrd (α + i)) := by
  set p := reduceType hα hαβ q with hp
  have hαi : ofOrd α ≤ ofOrd (α + i) := ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right zero_le)
  have hptop : p.label Xi = ⊤ := by
    change truncExt α (q.label Xi) = ⊤
    rw [hXi]
    exact truncExt_eq_top_of_ge hαi
  -- every `p`-`∞` cell has `q`-label `≥ α`; a full-scope grade-`K` one has `q`-label `≥ α + K`
  have hge : ∀ Θ : Cell q.scheme.scheme, p.label Θ = ⊤ → ofOrd α ≤ q.label Θ := fun Θ h =>
    truncExt_eq_top_iff.mp h
  have hgeK : ∀ Θ : Cell q.scheme.scheme, q.scheme.scheme.grade Θ = p.topGrade → p.label Θ = ⊤ →
      ofOrd (α + p.topGrade) ≤ q.label Θ := fun Θ hgr h => by
    have := label_ge_add_grade hα (q := q) Θ (hge Θ h)
    rwa [hgr] at this
  have hiK : ofOrd (α + i) < ofOrd (α + p.topGrade) :=
    ofOrd_lt_ofOrd.mpr ((add_lt_add_iff_left α).mpr (Nat.cast_lt.mpr hK))
  -- no cap
  have hncap : ¬ p.ProvisionalCap Xi := by
    rintro ⟨Θ, hXiΘ, Sg, hsc, hgr, hΘtop, hSgtop, hle⟩
    have hgr' : q.scheme.scheme.grade Θ = p.topGrade := hgr
    obtain ⟨g, σ, hganti, hσbot, hσmono, hσ5, hloc, hΘg⟩ := locality_label_data q Θ
    have hΘK : ofOrd (α + p.topGrade) ≤ q.label Θ := hgeK Θ hgr' hΘtop
    have hΘg' : q.label Θ ≤ g p.topGrade := by rw [← hgr']; exact hΘg
    -- at Ξ
    obtain ⟨hσa, hσaK⟩ := sigma_eq_of_lt_label hganti hΘg (hloc ⟨Xi, hXiΘ⟩)
      (by rw [hXi]; exact lt_of_lt_of_le hiK hΘK)
    rw [hgr'] at hσaK
    set a := q.scheme.rows.E Θ ⟨Xi, hXiΘ⟩ with ha
    set u := q.scheme.rows.E Θ Sg with hu
    rw [hXi] at hσa
    -- at Σ: `σ u ≥ α`
    have hu_le_a : u ≤ a := (le_extVisibilityReplace_self u p.topGrade).trans hle
    have hσu_le : σ u ≤ ofOrd (α + i) := hσa ▸ hσmono hu_le_a
    have hσuK : σ u ≤ g p.topGrade := hσu_le.trans (hσa ▸ hσaK)
    have hσu_ge : ofOrd α ≤ σ u := by
      have hd := hloc Sg
      have hSgα : ofOrd α ≤ q.label Sg.1 := hge Sg.1 hSgtop
      have hΘα : ofOrd α ≤ q.label Θ := hαi.trans (hiK.le.trans hΘK)
      have hlhs : ofOrd α ≤ min (q.label Sg.1) (q.label Θ) := le_min hSgα hΘα
      rw [hd] at hlhs
      have hgS : σ u ≤ g (q.scheme.scheme.grade Sg.1) :=
        hσuK.trans (g_le_of_le hganti (by rw [← hgr']; exact Sg.2.2))
      rw [min_eq_left hgS] at hlhs
      exact hlhs
    -- clause 5 at `(u, p.topGrade, p.topGrade)`: `σ (u ⊔⁺_K p.topGrade) ≥ α + p.topGrade`
    have h5 := hσ5 u p.topGrade hσuK p.topGrade le_rfl
    rcases ExtOrd.cases (σ u) with hb | ht | ⟨μ, hμ⟩
    · rw [hb] at hσu_ge
      exact absurd hσu_ge (not_le.mpr (bot_lt_ofOrd α))
    · rw [ht] at hσu_le
      exact absurd hσu_le (not_le.mpr (ofOrd_lt_top _))
    · rw [hμ] at h5 hσu_ge
      rw [extVisibilityReplace_ofOrd] at h5
      have hαμ : α ≤ μ := ofOrd_le_ofOrd.mp hσu_ge
      have hbig : ofOrd (α + p.topGrade) ≤ σ (extVisibilityReplace u p.topGrade p.topGrade) := by
        rw [h5, ofOrd_le_ofOrd]
        calc α + (p.topGrade : Ordinal.{0}) ≤ limitPart μ + p.topGrade :=
              add_le_add (succLimit_le_limitPart hα hαμ) le_rfl
          _ ≤ visibilityReplace μ p.topGrade p.topGrade := limitPart_add_le_visibilityReplace
              μ p.topGrade
      have hsmall : σ (extVisibilityReplace u p.topGrade p.topGrade) ≤ ofOrd (α + i) := hσa ▸
          hσmono hle
      exact absurd (hbig.trans hsmall) (not_le.mpr hiK)
  -- band witness
  obtain ⟨Θ, hXiΘ, hsc, hgr, hΘtop⟩ := exists_top_witness hptop
  have hgr' : q.scheme.scheme.grade Θ = p.topGrade := hgr
  obtain ⟨g, σ, hganti, hσbot, hσmono, hσ5, hloc, hΘg⟩ := locality_label_data q Θ
  have hΘK : ofOrd (α + p.topGrade) ≤ q.label Θ := hgeK Θ hgr' hΘtop
  obtain ⟨hσa, hσaK⟩ := sigma_eq_of_lt_label hganti hΘg (hloc ⟨Xi, hXiΘ⟩)
    (by rw [hXi]; exact lt_of_lt_of_le hiK hΘK)
  rw [hgr'] at hσaK
  set a := q.scheme.rows.E Θ ⟨Xi, hXiΘ⟩ with ha
  rw [hXi] at hσa
  -- `a` is an ordinal with finite part `< p.topGrade` (else the cap fires at `Σ := Ξ`)
  have hcapXi : ¬ extVisibilityReplace a p.topGrade p.topGrade ≤ a := fun h =>
    hncap ⟨Θ, hXiΘ, ⟨Xi, hXiΘ⟩, hsc, hgr, hΘtop, hptop, h⟩
  rcases ExtOrd.cases a with hb | ht | ⟨ν, hν⟩
  · rw [hb, hσbot] at hσa
    exact absurd hσa.symm (ofOrd_ne_bot _)
  · rw [ht] at hcapXi
    exact (hcapXi (by simp)).elim
  · rw [hν] at hcapXi hσa hσaK
    have hfp : finitePart ν < p.topGrade := by
      by_contra hge'
      rw [extVisibilityReplace_ofOrd,
        (visibilityReplace_self_iff ν p.topGrade).mpr (not_lt.mp hge')] at hcapXi
      exact hcapXi le_rfl
    have hfpαi : finitePart (α + i) < p.topGrade := by
      rw [finitePart_succLimit_add_nat hα]
      exact hK
    -- clause 5 at `(a, K, fp ν)` reads the band index
    have h5 := hσ5 (ofOrd ν) p.topGrade hσaK (finitePart ν) (le_of_lt hfp)
    rw [hσa, extVisibilityReplace_ofOrd, extVisibilityReplace_ofOrd,
      visibilityReplace_of_finitePart_lt hfp, decomposition ν, hσa,
      visibilityReplace_of_finitePart_lt hfpαi, limitPart_succLimit_add_nat hα, ofOrd_inj] at h5
    have hi : (i : Ordinal.{0}) = finitePart ν := add_left_cancel h5
    have hi' : i = finitePart ν := by exact_mod_cast hi
    refine Or.inr (Or.inr ⟨hptop, hncap, i, ⟨Θ, hXiΘ, hsc, hgr, hΘtop, ?_⟩, rfl⟩)
    change a = extVisibilityReplace a p.topGrade i
    rw [hν, extVisibilityReplace_ofOrd, hi', visibilityReplace_of_finitePart_lt hfp,
      decomposition]

end StageType

end VaughtConjecture.Knight

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.ProvisionalRatchet
section _Consolidated_014

/-! # Lemma 5.3.7: the provisional-value ratchet, and stable-value functionality

Knight's Lemma 5.3.7: if `p` is the
exact restriction of `q`, then for every cell `Ξ` of `p`, either `p⁺(Ξ) = q⁺(Ξ)` or
`q⁺(Ξ) ≥ α + K^p`.  Consequently the stabilization sets of Def. 5.3.9 are ratcheted in the
labelled-cover poset (`isRatcheted_stableSet`), Cor. 5.3.8's dominating ⇒ coinitial upgrade
applies, and the stabilized value is unique (`StabilizesTo.unique`, `HasStableValue.unique`).

**The argument** (the paper's Case 2 made exact in the faithful `⇒`).  `Ξ' := toCell Ξ`,
`K := K^p ≤ K^q`.  Clause 1 and the `q`-cap case are immediate.  If `q` is in the band case
with witness `Θ` (full scope, grade `K^q`, `z := E_q(Θ)(Ξ') = ofOrd β'`, `fp β' = j`) and `p` has
a witness `Ψ` (full scope in `p`, grade `K`), then `Ψ' := toCell Ψ` lies below `Θ`, and
consistency of the rows gives the locality transform `E_q(Ψ') ⇒ min(E_q(Θ) ∘ incl, y)`,
`y := E_q(Θ)(Ψ')`, with witnesses `g, σ`; `E_q(Ψ')` is `E_p(Ψ)` on the cells of `p`.  Reading it
at `Ψ'` gives `y ≤ g K`.
* If `y ≤ z`: `y` is self-visible at `K` (orderly), `¬cap_q` at `Σ := Ψ'` gives
  `z < y ⊔⁺_{K^q} K^q`, so `z` sits in the band of `y` with finite part `≥ K`: `j ≥ K`.
* If `z < y`: reading the transform at `Ξ'` gives `z = min(σ t, g (grade Ξ))`, `t := E_p(Ψ)(Ξ)`;
  the `g`-branch is impossible (`z < y ≤ g K ≤ g (grade Ξ)`), so `z = σ t ≤ g K`.
  - `p` band `i`: clause 5 transports `t = t ⊔⁺_K i` to `z = z ⊔⁺_K i`: `j = i` or `j ≥ K`.
  - `p` cap with `Σ`, `u := E_p(Ψ)(Σ)`, `u ⊔⁺_K K ≤ t`: `σ u ≤ σ t = z < g K`, clause 5 gives
    `(σ u) ⊔⁺_K K ≤ z`; the row values at `∞`-cells are not `-∞`, which forces
    `E_q(Θ)(Sg) = σ u ≠ -∞`; `¬cap_q` at `Sg` gives `z < (σ u) ⊔⁺_{K^q} K^q`; band position
    yields `j ≥ K`.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd

universe w

/-! ### Ordinal band arithmetic -/

namespace Value

theorem le_finitePart_of_ge_of_lt {μ z : Ordinal.{0}} {K : ℕ}
    (h1 : limitPart μ + K ≤ z) {K' : ℕ} (h2 : z < limitPart μ + K') : K ≤ finitePart z := by
  have hlp : limitPart μ ≤ z := (le_add_of_nonneg_right zero_le).trans h1
  have hlim := limitPart_eq_of_le_of_lt hlp h2
  have hz := decomposition z
  rw [← hz, hlim] at h1
  exact (Nat.cast_le (α := Ordinal.{0})).mp ((add_le_add_iff_left _).mp h1)

/-- **Band position**: if `μ ⊔⁺_K K ≤ z < μ ⊔⁺_{K'} K'` with `K ≤ K'`, then `K ≤ finitePart z`. -/
theorem le_finitePart_of_visReplace_le_of_lt {μ z : Ordinal.{0}} {K K' : ℕ} (hK : K ≤ K')
    (hlo : visibilityReplace μ K K ≤ z) (hhi : z < visibilityReplace μ K' K') :
    K ≤ finitePart z := by
  unfold visibilityReplace ordinalReplace at hlo hhi
  by_cases hμK' : finitePart μ < K'
  · rw [ite_eq_left hμK'] at hhi
    by_cases hμK : finitePart μ < K
    · rw [ite_eq_left hμK] at hlo
      exact le_finitePart_of_ge_of_lt hlo hhi
    · rw [ite_eq_right hμK] at hlo
      have hlp : limitPart μ ≤ z := (limitPart_le μ).trans hlo
      have hlim := limitPart_eq_of_le_of_lt hlp hhi
      exact (not_lt.mp hμK).trans (finitePart_le_of_le hlim.symm hlo)
  · rw [ite_eq_right hμK'] at hhi
    have hμK : ¬ finitePart μ < K := fun h => hμK' (h.trans_le hK)
    rw [ite_eq_right hμK] at hlo
    exact absurd (hlo.trans_lt hhi) (lt_irrefl μ)

/-- A self-visible label that is neither `-∞` nor `∞` is an ordinal with finite part `≥ K`. -/
theorem exists_ordinal_of_selfVis {v : ExtOrd} {K : ℕ} (h : extVisibilityReplace v K K = v)
    (hbot : v ≠ ⊥) (htop : v ≠ ⊤) : ∃ μ : Ordinal.{0}, v = ofOrd μ ∧ K ≤ finitePart μ := by
  rcases (extVisibilityReplace_self_iff v K).mp h with rfl | rfl | ⟨μ, rfl, hμ⟩
  · exact absurd rfl hbot
  · exact absurd rfl htop
  · exact ⟨μ, rfl, hμ⟩

end Value

/-! ### Row values at `∞`-cells are not `-∞` -/

namespace StageType

variable {α : Ordinal.{0}} {m n : ℕ}

/-! ### Lemma 5.3.7 for a face restriction -/

open CellScheme.restrictFace (toCell belowMap)

variable {q : S α n} {f : Fin m ↪ Fin n} {hr : Finset.univ.image f ∈ q.scheme.scheme.plan}

/-- A full-scope cell of the restriction has, in `q`, the scope `image f univ`. -/
theorem scope_toCell_of_full (Ψ : Cell (q.scheme.scheme.restrictFace f hr))
    (hsc : (q.scheme.scheme.restrictFace f hr).scope Ψ = Finset.univ) :
    q.scheme.scheme.scope (toCell q.scheme.scheme f hr Ψ) = Finset.univ.image f := by
  rw [← CellScheme.restrictFace.image_scope_restrictFace q.scheme.scheme f hr Ψ, hsc]

/-- A full-scope witness of the restriction lies below a full-scope cell of `q` of at least
its grade. -/
theorem gradedLe_toCell_of_full (Ψ : Cell (q.scheme.scheme.restrictFace f hr))
    (hsc : (q.scheme.scheme.restrictFace f hr).scope Ψ = Finset.univ)
    {Θ : Cell q.scheme.scheme} (hscΘ : q.scheme.scheme.scope Θ = Finset.univ)
    (hgr : (q.scheme.scheme.restrictFace f hr).grade Ψ ≤ q.scheme.scheme.grade Θ) :
    GradedLe (q.scheme.scheme.cell (toCell q.scheme.scheme f hr Ψ)) (q.scheme.scheme.cell Θ) := by
  refine ⟨?_, ?_⟩
  · change q.scheme.scheme.scope (toCell q.scheme.scheme f hr Ψ) ⊆ q.scheme.scheme.scope Θ
    rw [scope_toCell_of_full Ψ hsc, hscΘ]
    exact Finset.subset_univ _
  · exact hgr

/-- **The `y ≤ z` half**: the row of the `q`-witness `Θ` at the restricted witness `Ψ'` (self-
visible at `K^p`) lies below `z`; `¬cap_q` at `Ψ'` then puts `z` in the band of `y` with finite
part `≥ K^p`. -/
theorem band_ge_of_row_le {Θ Ψ' Ξ' : Cell q.scheme.scheme}
    (hΞ'Θ : GradedLe (q.scheme.scheme.cell Ξ') (q.scheme.scheme.cell Θ))
    (hΨ'Θ : GradedLe (q.scheme.scheme.cell Ψ') (q.scheme.scheme.cell Θ))
    (hscΘ : q.scheme.scheme.scope Θ = Finset.univ) (hgrΘ : q.scheme.scheme.grade Θ = q.topGrade)
    (hΘtop : q.label Θ = ⊤) (hΨ'top : q.label Ψ' = ⊤) {K : ℕ}
    (hgrΨ' : q.scheme.scheme.grade Ψ' = K) (hK : K ≤ q.topGrade)
    (hcapq : ¬ q.ProvisionalCap Ξ') {β' : Ordinal.{0}}
    (hz : q.scheme.rows.E Θ ⟨Ξ', hΞ'Θ⟩ = ofOrd β')
    (hyz : q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩ ≤ q.scheme.rows.E Θ ⟨Ξ', hΞ'Θ⟩) :
    K ≤ finitePart β' := by
  set y := q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩ with hy
  have hself : extVisibilityReplace y K K = y := by
    have h := q.scheme.rows.orderly Θ ⟨Ψ', hΨ'Θ⟩
    change y = extVisibilityReplace y (q.scheme.scheme.grade Ψ') (q.scheme.scheme.grade Ψ') at h
    rw [hgrΨ'] at h
    exact h.symm
  have hnotcap : ¬ extVisibilityReplace y q.topGrade q.topGrade ≤
      q.scheme.rows.E Θ ⟨Ξ', hΞ'Θ⟩ := fun hle =>
    hcapq ⟨Θ, hΞ'Θ, ⟨Ψ', hΨ'Θ⟩, hscΘ, hgrΘ, hΘtop, hΨ'top, hle⟩
  have hybot : y ≠ ⊥ := by
    intro hb
    rw [hb] at hnotcap
    exact hnotcap (by simp)
  have hytop : y ≠ ⊤ := by
    intro ht
    rw [ht, hz] at hyz
    exact absurd hyz (by simp)
  obtain ⟨μ, hμ, hKμ⟩ := exists_ordinal_of_selfVis hself hybot hytop
  rw [hμ, hz, ofOrd_le_ofOrd] at hyz
  rw [hμ, hz, extVisibilityReplace_ofOrd, ofOrd_le_ofOrd] at hnotcap
  have hlo : visibilityReplace μ K K ≤ β' := by
    rw [(visibilityReplace_self_iff μ K).mpr hKμ]
    exact hyz
  exact le_finitePart_of_visReplace_le_of_lt hK hlo (not_le.mp hnotcap)

/-- The transform data of the locality of `E_q(Θ)` at `Ψ'`, read at a cell `d` below `Ψ'`:
`min (E_q Θ d) y = min (σ (E_q Ψ' d)) (g (grade d))`, together with `y ≤ g (grade Ψ')`. -/
theorem locality_data {Θ Ψ' : Cell q.scheme.scheme}
    (hΨ'Θ : GradedLe (q.scheme.scheme.cell Ψ') (q.scheme.scheme.cell Θ)) :
    ∃ (g : ℕ → ExtOrd) (σ : ExtOrd → ExtOrd),
      (∀ n m : ℕ, n < m → g m ≤ g n) ∧ Monotone σ ∧
      (∀ (a : ExtOrd) (k : ℕ), σ a ≤ g k → ∀ i : ℕ, i ≤ k →
        σ (extVisibilityReplace a k i) = extVisibilityReplace (σ a) k i) ∧
      (∀ d : q.scheme.scheme.below (q.scheme.scheme.cell Ψ'),
        min (q.scheme.rows.E Θ ⟨d.1, d.2.trans hΨ'Θ⟩) (q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩) =
          min (σ (q.scheme.rows.E Ψ' d)) (g (q.scheme.scheme.grade d.1))) ∧
      q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩ ≤ g (q.scheme.scheme.grade Ψ') := by
  obtain ⟨g, σ, hganti, -, -, hσmono, hσ5, hloc⟩ := (q.scheme.consistent Θ).locality ⟨Ψ', hΨ'Θ⟩
  refine ⟨g, σ, hganti, hσmono, hσ5, fun d => hloc d, ?_⟩
  have h := hloc ⟨Ψ', GradedLe.refl _⟩
  change min (q.scheme.rows.E Θ ⟨Ψ', _⟩) (q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩) =
    min (σ (q.scheme.rows.E Ψ' ⟨Ψ', GradedLe.refl _⟩)) (g (q.scheme.scheme.grade Ψ')) at h
  rw [min_self] at h
  rw [h]
  exact min_le_right _ _

/-- **Lemma 5.3.7, band/band core**: `p` in the band case with index `i`, `q` in the band case
with index `j` (`¬cap` on both sides): `i = j` or `K^p ≤ j`. -/
theorem ratchet_core_band (Ξ : Cell (q.scheme.scheme.restrictFace f hr))
    (htop : (q.restrictFace f hr).label Ξ = ⊤)
    (hcapp : ¬ (q.restrictFace f hr).ProvisionalCap Ξ) {i : ℕ}
    (hbandp : (q.restrictFace f hr).ProvisionalBand Ξ i)
    (hcapq : ¬ q.ProvisionalCap (toCell q.scheme.scheme f hr Ξ)) {j : ℕ}
    (hbandq : q.ProvisionalBand (toCell q.scheme.scheme f hr Ξ) j) :
    i = j ∨ (q.restrictFace f hr).topGrade ≤ j := by
  obtain ⟨Ψ, hΞΨ, hscΨ, hgrΨ, hΨtop, heqp⟩ := hbandp
  obtain ⟨Θ, hΞ'Θ, hscΘ, hgrΘ, hΘtop, heqq⟩ := hbandq
  have hKle : (q.restrictFace f hr).topGrade ≤ q.topGrade :=
    topGrade_le_of_typeMap_eq_some (typeMap_eq_some f q hr)
  set K := (q.restrictFace f hr).topGrade with hK
  -- the restricted witness in q
  set Ψ' := toCell q.scheme.scheme f hr Ψ with hΨ'
  have hgrΨ' : q.scheme.scheme.grade Ψ' = K := hgrΨ
  have hΨ'top : q.label Ψ' = ⊤ := hΨtop
  have hΨ'Θ : GradedLe (q.scheme.scheme.cell Ψ') (q.scheme.scheme.cell Θ) :=
    gradedLe_toCell_of_full Ψ hscΨ hscΘ (by rw [hgrΘ]; exact hgrΨ ▸ hKle)
  have hΞ'Ψ' : GradedLe (q.scheme.scheme.cell (toCell q.scheme.scheme f hr Ξ))
      (q.scheme.scheme.cell Ψ') := CellScheme.restrictFace.gradedLe_of_restrictFace _ f hr hΞΨ
  obtain ⟨g, σ, hganti, hσmono, hσ5, hloc, hyg⟩ := locality_data (Θ := Θ) hΨ'Θ
  -- values
  set z := q.scheme.rows.E Θ ⟨toCell q.scheme.scheme f hr Ξ, hΞ'Θ⟩ with hz
  set y := q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩ with hy
  set t := (q.restrictFace f hr).scheme.rows.E Ψ ⟨Ξ, hΞΨ⟩ with ht
  have hloc_Ξ := hloc ⟨toCell q.scheme.scheme f hr Ξ, hΞ'Ψ'⟩
  change min z y = min (σ t) (g (q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ)))
    at hloc_Ξ
  rw [hgrΨ'] at hyg
  obtain ⟨β', hzβ, hfp', hj⟩ :=
    ProvisionalBand.exists_ordinal (show q.label (toCell q.scheme.scheme f hr Ξ) = ⊤ from htop)
      hcapq hΞ'Θ hscΘ hgrΘ hΘtop heqq
  obtain ⟨τ, htτ, hfpτ, hi⟩ :=
    ProvisionalBand.exists_ordinal htop hcapp hΞΨ hscΨ hgrΨ hΨtop heqp
  rcases le_or_gt y z with hyz | hzy
  · right
    rw [hj]
    exact band_ge_of_row_le hΞ'Θ hΨ'Θ hscΘ hgrΘ hΘtop hΨ'top hgrΨ' hKle hcapq hzβ hyz
  · -- z < y: the minimum on the left is z, the one on the right is σ t
    have hgrΞ : q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ) ≤ K := by
      have h2 : (q.restrictFace f hr).scheme.scheme.grade Ξ ≤
          (q.restrictFace f hr).scheme.scheme.grade Ψ := hΞΨ.2
      rw [hgrΨ] at h2
      exact h2
    have hgle : g K ≤ g (q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ)) := by
      rcases hgrΞ.lt_or_eq with hlt | heq
      · exact hganti _ _ hlt
      · rw [heq]
    rw [min_eq_left hzy.le] at hloc_Ξ
    have hzσ : z = σ t := by
      rcases le_total (σ t) (g (q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ))) with
        hle | hle
      · rw [min_eq_left hle] at hloc_Ξ
        exact hloc_Ξ
      · rw [min_eq_right hle] at hloc_Ξ
        exact absurd hloc_Ξ (lt_of_lt_of_le hzy (hyg.trans hgle)).ne
    have hσt : σ t ≤ g K := hzσ ▸ (hzy.le.trans hyg)
    have hiK : i ≤ K := (hi ▸ hfpτ).le
    have h5 := hσ5 t K hσt i hiK
    rw [← heqp] at h5
    -- h5 : σ t = extVisibilityReplace (σ t) K i, i.e. z = z ⊔⁺_K i
    have hzβ' : z = ofOrd β' := hzβ
    rw [← hzσ, hzβ', extVisibilityReplace_ofOrd] at h5
    have hβ'eq : β' = visibilityReplace β' K i := ofOrd_inj.mp h5
    by_cases hlt : finitePart β' < K
    · left
      unfold visibilityReplace ordinalReplace at hβ'eq
      rw [ite_eq_left hlt] at hβ'eq
      have hcast : (i : Ordinal.{0}) = (finitePart β' : Ordinal.{0}) :=
        add_left_cancel (hβ'eq.symm.trans (decomposition β').symm)
      have : i = finitePart β' := by exact_mod_cast hcast
      omega
    · right
      rw [hj]
      exact not_lt.mp hlt

/-- **Lemma 5.3.7, cap/band core**: `p` in the cap case, `q` in the band case with index `j`:
`K^p ≤ j`. -/
theorem ratchet_core_cap (Ξ : Cell (q.scheme.scheme.restrictFace f hr))
    (htop : (q.restrictFace f hr).label Ξ = ⊤)
    (hcapp : (q.restrictFace f hr).ProvisionalCap Ξ)
    (hcapq : ¬ q.ProvisionalCap (toCell q.scheme.scheme f hr Ξ)) {j : ℕ}
    (hbandq : q.ProvisionalBand (toCell q.scheme.scheme f hr Ξ) j) :
    (q.restrictFace f hr).topGrade ≤ j := by
  obtain ⟨Ψ, hΞΨ, Sg, hscΨ, hgrΨ, hΨtop, hSgtop, hcapineq⟩ := hcapp
  obtain ⟨Θ, hΞ'Θ, hscΘ, hgrΘ, hΘtop, heqq⟩ := hbandq
  have hKle : (q.restrictFace f hr).topGrade ≤ q.topGrade :=
    topGrade_le_of_typeMap_eq_some (typeMap_eq_some f q hr)
  set K := (q.restrictFace f hr).topGrade with hK
  set Ψ' := toCell q.scheme.scheme f hr Ψ with hΨ'
  have hgrΨ' : q.scheme.scheme.grade Ψ' = K := hgrΨ
  have hΨ'top : q.label Ψ' = ⊤ := hΨtop
  have hΨ'Θ : GradedLe (q.scheme.scheme.cell Ψ') (q.scheme.scheme.cell Θ) :=
    gradedLe_toCell_of_full Ψ hscΨ hscΘ (by rw [hgrΘ]; exact hgrΨ ▸ hKle)
  have hΞ'Ψ' : GradedLe (q.scheme.scheme.cell (toCell q.scheme.scheme f hr Ξ))
      (q.scheme.scheme.cell Ψ') := CellScheme.restrictFace.gradedLe_of_restrictFace _ f hr hΞΨ
  -- the cap cell Σ, transported
  set Sg' : q.scheme.scheme.below (q.scheme.scheme.cell Ψ') := belowMap q.scheme.scheme f hr Ψ Sg
    with hSg'
  have hSg'top : q.label Sg'.1 = ⊤ := hSgtop
  have hgrSg : q.scheme.scheme.grade Sg'.1 ≤ K := by
    have h2 : (q.restrictFace f hr).scheme.scheme.grade Sg.1 ≤
        (q.restrictFace f hr).scheme.scheme.grade Ψ := Sg.2.2
    rw [hgrΨ] at h2
    exact h2
  obtain ⟨g, σ, hganti, hσmono, hσ5, hloc, hyg⟩ := locality_data (Θ := Θ) hΨ'Θ
  set z := q.scheme.rows.E Θ ⟨toCell q.scheme.scheme f hr Ξ, hΞ'Θ⟩ with hz
  set y := q.scheme.rows.E Θ ⟨Ψ', hΨ'Θ⟩ with hy
  set t := (q.restrictFace f hr).scheme.rows.E Ψ ⟨Ξ, hΞΨ⟩ with ht
  set u := (q.restrictFace f hr).scheme.rows.E Ψ Sg with hu
  set s := q.scheme.rows.E Θ ⟨Sg'.1, Sg'.2.trans hΨ'Θ⟩ with hs
  have hloc_Ξ := hloc ⟨toCell q.scheme.scheme f hr Ξ, hΞ'Ψ'⟩
  change min z y = min (σ t) (g (q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ)))
    at hloc_Ξ
  have hloc_Sg := hloc Sg'
  change min s y = min (σ u) (g (q.scheme.scheme.grade Sg'.1)) at hloc_Sg
  rw [hgrΨ'] at hyg
  obtain ⟨β', hzβ, hfp', hj⟩ :=
    ProvisionalBand.exists_ordinal (show q.label (toCell q.scheme.scheme f hr Ξ) = ⊤ from htop)
      hcapq hΞ'Θ hscΘ hgrΘ hΘtop heqq
  rcases le_or_gt y z with hyz | hzy
  · rw [hj]
    exact band_ge_of_row_le hΞ'Θ hΨ'Θ hscΘ hgrΘ hΘtop hΨ'top hgrΨ' hKle hcapq hzβ hyz
  · have hgrΞ : q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ) ≤ K := by
      have h2 : (q.restrictFace f hr).scheme.scheme.grade Ξ ≤
          (q.restrictFace f hr).scheme.scheme.grade Ψ := hΞΨ.2
      rw [hgrΨ] at h2
      exact h2
    have hgle : g K ≤ g (q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ)) := by
      rcases hgrΞ.lt_or_eq with hlt | heq
      · exact hganti _ _ hlt
      · rw [heq]
    have hgleS : g K ≤ g (q.scheme.scheme.grade Sg'.1) := by
      rcases hgrSg.lt_or_eq with hlt | heq
      · exact hganti _ _ hlt
      · rw [heq]
    rw [min_eq_left hzy.le] at hloc_Ξ
    have hzσ : z = σ t := by
      rcases le_total (σ t) (g (q.scheme.scheme.grade (toCell q.scheme.scheme f hr Ξ)))
          with hle | hle
      · rw [min_eq_left hle] at hloc_Ξ
        exact hloc_Ξ
      · rw [min_eq_right hle] at hloc_Ξ
        exact absurd hloc_Ξ (lt_of_lt_of_le hzy (hyg.trans hgle)).ne
    -- u ≤ t, hence σ u ≤ σ t = z
    have hut : u ≤ t := (le_extVisibilityReplace_self u K).trans hcapineq
    have hσu : σ u ≤ z := hzσ ▸ hσmono hut
    have hσuK : σ u ≤ g K := hσu.trans (hzy.le.trans hyg)
    -- s = σ u
    have hsσ : s = σ u := by
      rcases le_total (σ u) (g (q.scheme.scheme.grade Sg'.1)) with hle | hle
      · rw [min_eq_left hle] at hloc_Sg
        rcases le_total s y with hsy | hys
        · rw [min_eq_left hsy] at hloc_Sg
          exact hloc_Sg
        · rw [min_eq_right hys] at hloc_Sg
          -- y = σ u ≤ z < y
          exact absurd (hloc_Sg ▸ hσu) (not_le.mpr hzy)
      · -- y ≤ g K ≤ g (grade Σ') ≤ σ u ≤ z < y
        exact absurd (lt_of_le_of_lt ((hyg.trans hgleS).trans (hle.trans hσu)) hzy)
          (lt_irrefl y)
    -- clause 5 at (u, K, K): (σ u) ⊔⁺_K K ≤ z
    have h5 := hσ5 u K hσuK K le_rfl
    have hlo : extVisibilityReplace (σ u) K K ≤ z := by
      rw [← h5, hzσ]
      exact hσmono hcapineq
    -- ¬cap_q at Sg: z < s ⊔⁺_{K^q} K^q
    have hnotcap : ¬ extVisibilityReplace s q.topGrade q.topGrade ≤ z := fun hle =>
      hcapq ⟨Θ, hΞ'Θ, ⟨Sg'.1, Sg'.2.trans hΨ'Θ⟩, hscΘ, hgrΘ, hΘtop, hSg'top, hle⟩
    have hsbot : s ≠ ⊥ := row_ne_bot_of_label_top q hΘtop ⟨Sg'.1, Sg'.2.trans hΨ'Θ⟩ hSg'top
    have hσubot : σ u ≠ ⊥ := hsσ ▸ hsbot
    have hzβ' : z = ofOrd β' := hzβ
    have hσutop : σ u ≠ ⊤ := by
      intro h
      rw [h, hzβ'] at hσu
      exact absurd hσu (by simp)
    rcases ExtOrd.cases (σ u) with hb | hT | ⟨μ, hμ⟩
    · exact absurd hb hσubot
    · exact absurd hT hσutop
    rw [hμ, hzβ', extVisibilityReplace_ofOrd, ofOrd_le_ofOrd] at hlo
    rw [hsσ, hμ, hzβ', extVisibilityReplace_ofOrd, ofOrd_le_ofOrd] at hnotcap
    rw [hj]
    exact le_finitePart_of_visReplace_le_of_lt hKle hlo (not_le.mp hnotcap)

/-- **Lemma 5.3.7 (restriction form)**: for a cell `Ξ` of `p := q.restrictFace f hr` with
provisional values `v` in `p` and `w` at `toCell Ξ` in `q`: `v = w` or `α + K^p ≤ w`. -/
theorem provisional_ratchet (Ξ : Cell (q.scheme.scheme.restrictFace f hr)) {v w : ExtOrd}
    (hv : (q.restrictFace f hr).IsProvisionalValue Ξ v)
    (hw : q.IsProvisionalValue (toCell q.scheme.scheme f hr Ξ) w) :
    v = w ∨ ofOrd (α + (q.restrictFace f hr).topGrade) ≤ w := by
  have hlab : q.label (toCell q.scheme.scheme f hr Ξ) = (q.restrictFace f hr).label Ξ := rfl
  have hKle : (q.restrictFace f hr).topGrade ≤ q.topGrade :=
    topGrade_le_of_typeMap_eq_some (typeMap_eq_some f q hr)
  have hKq : ofOrd (α + (q.restrictFace f hr).topGrade) ≤ ofOrd (α + q.topGrade) := by
    rw [ofOrd_le_ofOrd]
    exact add_le_add (le_refl α) ((Nat.cast_le (α := Ordinal.{0})).mpr hKle)
  rcases hv with ⟨hne, rfl⟩ | ⟨htop, hcapp, rfl⟩ | ⟨htop, hcapp, i, hbandp, rfl⟩
  · rcases hw with ⟨-, rfl⟩ | ⟨htop', -, -⟩ | ⟨htop', -, -⟩
    · exact Or.inl rfl
    · exact absurd (hlab ▸ htop') hne
    · exact absurd (hlab ▸ htop') hne
  · rcases hw with ⟨hne', -⟩ | ⟨-, -, rfl⟩ | ⟨htop', hcapq, j, hbandq, rfl⟩
    · exact absurd (hlab ▸ htop) hne'
    · exact Or.inr hKq
    · right
      rw [ofOrd_le_ofOrd]
      exact add_le_add (le_refl α) ((Nat.cast_le (α := Ordinal.{0})).mpr
        (ratchet_core_cap Ξ htop hcapp hcapq hbandq))
  · rcases hw with ⟨hne', -⟩ | ⟨-, -, rfl⟩ | ⟨htop', hcapq, j, hbandq, rfl⟩
    · exact absurd (hlab ▸ htop) hne'
    · exact Or.inr hKq
    · rcases ratchet_core_band Ξ htop hcapp hbandp hcapq hbandq with hij | hK
      · exact Or.inl (by rw [hij])
      · right
        rw [ofOrd_le_ofOrd]
        exact add_le_add (le_refl α) ((Nat.cast_le (α := Ordinal.{0})).mpr hK)

/-- **Lemma 5.3.7 (`typeMap` form)**: along `typeMap f q = some p`, provisional values of a
cell `Ξ` of `p` and of `mapCell Ξ` in `q` agree or the latter is `≥ α + K^p`. -/
theorem provisional_ratchet' {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (Ξ : Cell p.scheme.scheme) {v w : ExtOrd}
    (hv : p.IsProvisionalValue Ξ v) (hw : q.IsProvisionalValue (mapCell h Ξ) w) :
    v = w ∨ ofOrd (α + p.topGrade) ≤ w := by
  obtain ⟨hr, rfl⟩ : ∃ hr, q.restrictFace f hr = p :=
    ⟨visible_of_typeMap_eq_some h, restrictFace_eq_of_typeMap_eq_some h⟩
  exact provisional_ratchet Ξ hv hw

/-- **Provisional monotonicity along an exact face.**  The ratchet (Lemma 5.3.7) and the source
bound `IsProvisionalValue.le` together give `v ≤ v'` outright.  This is the canonical home of
the inequality; the ratchet itself is retained for clients that need its gap information. -/
theorem IsProvisionalValue.le_of_typeMap {α : Ordinal.{0}} {n m : ℕ}
    {p : S α n} {q : S α m} {f : Fin n ↪ Fin m}
    (hf : typeMap f q = some p) {d : Cell p.scheme.scheme} {v v' : ExtOrd}
    (hv : p.IsProvisionalValue d v) (hv' : q.IsProvisionalValue (mapCell hf d) v') :
    v ≤ v' := by
  rcases provisional_ratchet' hf d hv hv' with h | h
  · exact h.le
  · exact hv.le.trans h

end StageType

/-! ### The ratchet on the labelled-cover poset, and stable-value functionality -/

namespace KnightRealization

open StageType

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-- The embedding of a labelled cover into a larger one is determined by the tuples. -/
theorem LabelledExt.emb_unique {x y : R.LabelledExt} {f f' : Fin x.arity ↪ Fin y.arity}
    (hf : f.trans y.tuple = x.tuple) (hf' : f'.trans y.tuple = x.tuple) : f = f' := by
  apply Function.Embedding.ext
  intro i
  apply y.tuple.injective
  have h1 := DFunLike.congr_fun hf i
  have h2 := DFunLike.congr_fun hf' i
  simp only [Function.Embedding.trans_apply] at h1 h2
  exact h1.trans h2.symm

/-- **Lemma 5.3.7 on the poset**: the stabilization sets are ratcheted. -/
theorem isRatcheted_stableSet (x : R.LabelledExt) (Xi : Cell x.type.scheme.scheme)
    (γ : ExtOrd) : IsRatcheted (stableSet x Xi γ) := by
  intro y hy z hyz hz w hzw hw
  obtain ⟨f₁, hf₁, hpq₁, hval₁⟩ := hy
  obtain ⟨f₂, hf₂, hpq₂⟩ := hyz
  obtain ⟨f₃, hf₃, hpq₃⟩ := hzw
  obtain ⟨f₄, hf₄, hpq₄, hval₄⟩ := hw
  -- the cell of Ξ in z and in w
  have hpqz : typeMap (f₁.trans f₂) z.type = some x.type := by
    rw [← typeMap_trans f₁ f₂ z.type y.type hpq₂]
    exact hpq₁
  have hpqw : typeMap ((f₁.trans f₂).trans f₃) w.type = some x.type := by
    rw [← typeMap_trans (f₁.trans f₂) f₃ w.type z.type hpq₃]
    exact hpqz
  have hf₄' : f₄ = (f₁.trans f₂).trans f₃ := by
    apply LabelledExt.emb_unique hf₄
    rw [Function.Embedding.trans_assoc, hf₃, Function.Embedding.trans_assoc, hf₂, hf₁]
  subst hf₄'
  -- values
  set vz := z.type.someProvisionalValue (mapCell hpqz Xi) with hvz
  have hvz_is := isProvisionalValue_someProvisionalValue z.type (mapCell hpqz Xi)
  have hval₄' : w.type.IsProvisionalValue (mapCell hpqw Xi) γ := hval₄
  -- y ≤ z: γ = vz or α + K^y ≤ vz
  have h1 := provisional_ratchet' hpq₂ (mapCell hpq₁ Xi) hval₁
    (by rw [← mapCell_trans hpq₂ hpq₁ hpqz Xi]; exact hvz_is)
  -- z ≤ w: vz = γ or α + K^z ≤ γ
  have h2 := provisional_ratchet' hpq₃ (mapCell hpqz Xi) hvz_is
    (by rw [← mapCell_trans hpq₃ hpqz hpqw Xi]; exact hval₄')
  -- z ∉ D means vz ≠ γ
  have hne : vz ≠ γ := fun heq => hz ⟨f₁.trans f₂, by
    rw [Function.Embedding.trans_assoc, hf₂, hf₁], hpqz, heq ▸ hvz_is⟩
  rcases h1 with h1 | h1
  · exact hne h1.symm
  rcases h2 with h2 | h2
  · exact hne h2
  -- α + K^z ≤ γ ≤ α + K^y ≤ vz ≤ α + K^z
  have hγle : γ ≤ ofOrd (α.1 + y.type.topGrade) := hval₁.le
  have hvzle : vz ≤ ofOrd (α.1 + z.type.topGrade) := hvz_is.le
  have hKyz : y.type.topGrade ≤ z.type.topGrade := topGrade_le_of_typeMap_eq_some hpq₂
  have hvzγ : vz = γ := by
    apply le_antisymm
    · calc vz ≤ ofOrd (α.1 + z.type.topGrade) := hvzle
        _ ≤ γ := h2
    · calc γ ≤ ofOrd (α.1 + y.type.topGrade) := hγle
        _ ≤ vz := h1
  exact hne hvzγ

/-! ### Stable-value functionality from exact consistency alone

Each stabilization witness supplies a realized extension on which the other stabilization can
be tested; provisional monotonicity along the exact face then orders the two values.  Neither
covering nor a separately chosen root realization enters. -/

/-- Any realized provisional value of a source cell lies below a stabilized value of that cell:
stabilization supplies a larger realized tuple, exact consistency identifies the face, and
provisional monotonicity compares the readings. -/
theorem StabilizesTo.provisional_le (hcons : R.IsExactParentConsistent)
    {n m : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {u : Fin m ↪ M} {q : S α.1 m}
    (hu : R.eval u = some q) {f : Fin n ↪ Fin m} (hf : f.trans u = t)
    (hpq : typeMap f q = some p) {d : Cell p.scheme.scheme} {v γ : ExtOrd}
    (hv : q.IsProvisionalValue (mapCell hpq d) v) (hγ : R.StabilizesTo t p d γ) : v ≤ γ := by
  obtain ⟨k, z, g, e, r, hpr, hz, hgz, hez, hγz⟩ := hγ u
  have hqr : typeMap g r = some q := by
    have h := hcons z r g hz
    rw [hgz, hu] at h
    exact h.symm
  have hfg : (f.trans g).trans z = t := by
    rw [Function.Embedding.trans_assoc, hgz, hf]
  have he : e = f.trans g := by
    apply Function.Embedding.ext
    intro i
    apply z.injective
    exact (DFunLike.congr_fun hez i).trans (DFunLike.congr_fun hfg i).symm
  subst he
  have hγz' : r.IsProvisionalValue (mapCell hqr (mapCell hpq d)) γ := by
    rw [← mapCell_trans hqr hpq hpr d]
    exact hγz
  exact hv.le_of_typeMap hqr hγz'

/-- **Functionality of the stabilized value** (Def. 5.3.9) **from exact consistency alone**. -/
theorem StabilizesTo.unique_of_consistent (hcons : R.IsExactParentConsistent)
    {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {d : Cell p.scheme.scheme} {γ γ' : ExtOrd}
    (h : R.StabilizesTo t p d γ) (h' : R.StabilizesTo t p d γ') : γ = γ' := by
  apply le_antisymm
  · obtain ⟨m, u, g, f, q, hpq, hu, _, hf, hv⟩ := h t
    exact StabilizesTo.provisional_le hcons hu hf hpq hv h'
  · obtain ⟨m, u, g, f, q, hpq, hu, _, hf, hv⟩ := h' t
    exact StabilizesTo.provisional_le hcons hu hf hpq hv h

/-- **Functionality of `M⁺(Ξ)`** (the graph of Def. 5.3.9 is a function), from exact
consistency alone. -/
theorem HasStableValue.unique_of_consistent (hcons : R.IsExactParentConsistent)
    {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} {d : Cell p.scheme.scheme} {γ γ' : ExtOrd}
    (h : R.HasStableValue t p d γ) (h' : R.HasStableValue t p d γ') : γ = γ' := by
  rcases h with ⟨hlt, hs⟩ | ⟨rfl, hno⟩ <;> rcases h' with ⟨hlt', hs'⟩ | ⟨rfl, hno'⟩
  · exact StabilizesTo.unique_of_consistent hcons @hs @hs'
  · exact absurd @hs (hno' γ hlt)
  · exact absurd @hs' (hno γ' hlt')
  · rfl

/-- **Functionality of the stabilized value** (Def. 5.3.9), in its original interface.  The
covering and root-evaluation hypotheses are no longer used; see
`StabilizesTo.unique_of_consistent`.  The former dominating/coinitial proof is superseded by
provisional monotonicity, while `isRatcheted_stableSet` and the dominating theory remain
available for clients that need them. -/
theorem StabilizesTo.unique (hcons : R.IsExactParentConsistent)
    (_hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (_hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {γ γ' : ExtOrd}
    (h : R.StabilizesTo t p Xi γ) (h' : R.StabilizesTo t p Xi γ') : γ = γ' :=
  StabilizesTo.unique_of_consistent hcons h h'

/-- **Functionality of `M⁺(Ξ)`** (the graph of Def. 5.3.9 is a function), in its original
interface; see `HasStableValue.unique_of_consistent`. -/
theorem HasStableValue.unique (hcons : R.IsExactParentConsistent)
    (_hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (_hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {γ γ' : ExtOrd}
    (h : R.HasStableValue t p Xi γ) (h' : R.HasStableValue t p Xi γ') : γ = γ' :=
  HasStableValue.unique_of_consistent hcons h h'

/-- Convenience wrappers for a full model. -/
theorem IsModel.stabilizesTo_unique (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {γ γ' : ExtOrd}
    (h : R.StabilizesTo t p Xi γ) (h' : R.StabilizesTo t p Xi γ') : γ = γ' :=
  StabilizesTo.unique hR.consistent hR.covering hpt h h'

theorem IsModel.hasStableValue_unique (hR : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {γ γ' : ExtOrd}
    (h : R.HasStableValue t p Xi γ) (h' : R.HasStableValue t p Xi γ') : γ = γ' :=
  HasStableValue.unique hR.consistent hR.covering hpt h h'

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_014
