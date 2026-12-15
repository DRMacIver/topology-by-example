/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Data.Rat.Encodable
public import TopologyByExample.Theorems.UpperRayLinearOrder
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A rigid locally injectively path connected space that is not a `d`-space (TBE-OP-10804)

Replace each rational `q` of the real line by a finite chain of length `encode q + 2` and keep each
irrational as a single point, ordered lexicographically, and give the result its upper topology.

* Two points have the same real coordinate exactly when the closed interval between them is
  finite, so an order automorphism permutes the chains, preserving their lengths; as the lengths
  of the rational chains are distinct, it fixes each of them, and then by density it fixes every
  point. A homeomorphism of an upper topology is an order automorphism, so the space is rigid.
* Above every point lies an injective continuous copy of the real line, so the space is locally
  injectively path connected (`TopologyByExample.UpperRay.locallyInjectivelyPathConnectedSpace`).
* The whole space is directed and has no largest element, so it is not a `d`-space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function Topology.WithUpper

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10804

open Classical in
/-- The length of the chain replacing a real number: `encode q + 2` at a rational `q`, and `1`
elsewhere. -/
noncomputable def len (r : ℝ) : ℕ :=
  if h : ∃ q : ℚ, (q : ℝ) = r then Encodable.encode h.choose + 2 else 1

/-- The length at a rational. -/
theorem lenRat (q : ℚ) : len q = Encodable.encode q + 2 := by
  have h : ∃ q' : ℚ, (q' : ℝ) = q := ⟨q, rfl⟩
  rw [len, dite_eq_left h]
  congr 2
  exact_mod_cast h.choose_spec

/-- The length at an irrational. -/
theorem lenIrr {r : ℝ} (h : ¬ ∃ q : ℚ, (q : ℝ) = r) : len r = 1 := by
  rw [len, dite_eq_right h]

/-- Every length is positive. -/
theorem lenPos (r : ℝ) : 0 < len r := by
  unfold len; split_ifs <;> omega

/-- The decorated line: pairs `(r, i)` with `i < len r`, ordered lexicographically. -/
abbrev Base : Type := {p : ℝ ×ₗ ℕ // (ofLex p).2 < len (ofLex p).1}

/-- The real coordinate. -/
def fst (a : Base) : ℝ := (ofLex a.val).1

/-- The position in the chain. -/
def snd (a : Base) : ℕ := (ofLex a.val).2

/-- A point of the decorated line. -/
def mk (r : ℝ) (i : ℕ) (h : i < len r) : Base := ⟨toLex (r, i), h⟩

/-- The real coordinate of `mk`. -/
theorem fstMk (r : ℝ) (i : ℕ) (h : i < len r) : fst (mk r i h) = r := rfl

/-- The position of `mk`. -/
theorem sndMk (r : ℝ) (i : ℕ) (h : i < len r) : snd (mk r i h) = i := rfl

/-- Positions are below the length. -/
theorem sndLt (a : Base) : snd a < len (fst a) := a.property

/-- Points are determined by their coordinates. -/
theorem extFstSnd {a b : Base} (h1 : fst a = fst b) (h2 : snd a = snd b) : a = b := by
  apply Subtype.ext
  apply ofLex.injective
  exact Prod.ext h1 h2

/-- The lexicographic order. -/
theorem ltIff {a b : Base} : a < b ↔ fst a < fst b ∨ fst a = fst b ∧ snd a < snd b :=
  Prod.Lex.lt_iff

/-- The real coordinate is monotone. -/
theorem fstMono {a b : Base} (h : a ≤ b) : fst a ≤ fst b := by
  rcases h.lt_or_eq with h | rfl
  · rcases ltIff.1 h with h | h
    · exact h.le
    · exact h.1.le
  · exact le_rfl

/-- The block of a real number is finite. -/
theorem blockFinite (r : ℝ) : {c : Base | fst c = r}.Finite := by
  refine Set.Finite.of_finite_image (f := snd) ?_ ?_
  · exact (Set.finite_Iio (len r)).subset (by
      rintro _ ⟨c, hc, rfl⟩; exact hc ▸ sndLt c)
  · intro a ha b hb hab
    exact extFstSnd (ha.trans hb.symm) hab

/-- A closed interval is finite exactly when its endpoints have the same real coordinate. -/
theorem iccFiniteIff {a b : Base} (hab : a ≤ b) : (Icc a b).Finite ↔ fst a = fst b := by
  constructor
  · intro hfin
    by_contra hne
    have hlt : fst a < fst b := lt_of_le_of_ne (fstMono hab) hne
    have hinf : (Ioo (fst a) (fst b)).Infinite := Set.Ioo_infinite hlt
    apply hinf
    refine Set.Finite.of_finite_image (f := fun r => mk r 0 (lenPos r)) (hfin.subset ?_) ?_
    · rintro _ ⟨r, hr, rfl⟩
      exact ⟨le_of_lt (ltIff.2 (Or.inl hr.1)), le_of_lt (ltIff.2 (Or.inl hr.2))⟩
    · intro r _ s _ h
      exact congrArg fst h
  · intro h
    refine (blockFinite (fst a)).subset fun c hc => ?_
    exact le_antisymm (h ▸ fstMono hc.2) (fstMono hc.1)

/-- Same real coordinate, as a finiteness condition. -/
theorem sameIff {a b : Base} : fst a = fst b ↔ (Icc (min a b) (max a b)).Finite := by
  rcases le_total a b with h | h
  · rw [min_eq_left h, max_eq_right h, iccFiniteIff h]
  · rw [min_eq_right h, max_eq_left h, iccFiniteIff h, eq_comm]

/-- Order isomorphisms preserve the relation of having the same real coordinate. -/
theorem sameMap (φ : Base ≃o Base) {a b : Base} : fst (φ a) = fst (φ b) ↔ fst a = fst b := by
  rw [sameIff, sameIff, ← φ.map_inf, ← φ.map_sup, ← φ.image_Icc]
  exact Set.finite_image_iff φ.injective.injOn

/-- The block of `r` has `len r` points. -/
theorem cardBlock (r : ℝ) : Nat.card {c : Base | fst c = r} = len r := by
  rw [← Nat.card_fin (len r)]
  refine Nat.card_congr
    { toFun := fun c => ⟨snd c.val, lt_of_lt_of_eq (sndLt c.val) (congrArg len c.property)⟩
      invFun := fun i => ⟨mk r i i.isLt, rfl⟩
      left_inv := fun c => Subtype.ext (extFstSnd c.property.symm rfl)
      right_inv := fun i => rfl }

/-- Order isomorphisms preserve the lengths of blocks. -/
theorem lenMap (φ : Base ≃o Base) (a : Base) : len (fst (φ a)) = len (fst a) := by
  rw [← cardBlock, ← cardBlock]
  have himg : φ '' {c : Base | fst c = fst a} = {c : Base | fst c = fst (φ a)} := by
    ext c
    constructor
    · rintro ⟨d, hd, rfl⟩
      exact (sameMap φ).2 hd
    · intro hc
      refine ⟨φ.symm c, ?_, φ.apply_symm_apply c⟩
      have := (sameMap φ (a := φ.symm c) (b := a)).1 (by rw [φ.apply_symm_apply]; exact hc)
      exact this
  rw [← himg, Nat.card_image_of_injective φ.injective]

/-- Order isomorphisms fix the real coordinate of rational points. -/
theorem fstMapRat (φ : Base ≃o Base) (a : Base) (q : ℚ) (hq : fst a = q) :
    fst (φ a) = q := by
  have hl := lenMap φ a
  rw [hq, lenRat] at hl
  by_cases h : ∃ q' : ℚ, (q' : ℝ) = fst (φ a)
  · obtain ⟨q', hq'⟩ := h
    rw [← hq', lenRat] at hl
    have : q' = q := Encodable.encode_injective (by omega)
    rw [← hq', this]
  · rw [lenIrr h] at hl
    omega

/-- An order automorphism does not lower positions in rational blocks. -/
theorem leSnd (φ : Base ≃o Base) (q : ℚ) :
    ∀ (i : ℕ) (h : i < len q), i ≤ snd (φ (mk q i h)) := by
  intro i
  induction i with
  | zero => intro _; exact Nat.zero_le _
  | succ i ih =>
    intro h
    have hi : i < len q := by omega
    have hlt : mk q i hi < mk q (i + 1) h := ltIff.2 (Or.inr ⟨rfl, Nat.lt_succ_self i⟩)
    have hφ := φ.strictMono hlt
    rw [ltIff, fstMapRat φ _ q rfl, fstMapRat φ _ q rfl] at hφ
    rcases hφ with h' | h'
    · exact absurd h' (lt_irrefl _)
    · exact Nat.succ_le_of_lt ((ih hi).trans_lt h'.2)

/-- Order automorphisms fix rational points. -/
theorem fixRat (φ : Base ≃o Base) (a : Base) (q : ℚ) (hq : fst a = q) : φ a = a := by
  have h1 : fst (φ a) = fst a := (fstMapRat φ a q hq).trans hq.symm
  have ha : a = mk q (snd a) (hq ▸ sndLt a) := extFstSnd hq rfl
  have hb : φ a = mk q (snd (φ a)) (by rw [← fstMapRat φ a q hq]; exact sndLt _) :=
    extFstSnd (fstMapRat φ a q hq) rfl
  have i1 : snd a ≤ snd (φ a) := by
    have := leSnd φ q (snd a) (hq ▸ sndLt a)
    rwa [← ha] at this
  have i2 : snd (φ a) ≤ snd a := by
    have := leSnd φ.symm q (snd (φ a)) (by rw [← fstMapRat φ a q hq]; exact sndLt _)
    rwa [← hb, φ.symm_apply_apply] at this
  exact extFstSnd h1 (le_antisymm i2 i1)

/-- The decorated line is rigid as an order. -/
theorem orderRigid (φ : Base ≃o Base) (a : Base) : φ a = a := by
  by_cases hq : ∃ q : ℚ, (q : ℝ) = fst a
  · obtain ⟨q, hq⟩ := hq
    exact fixRat φ a q hq.symm
  by_contra hne
  rcases lt_trichotomy (fst (φ a)) (fst a) with h | h | h
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
    have hc : mk q 0 (lenPos q) < a := ltIff.2 (Or.inl hq2)
    have := φ.strictMono hc
    rw [fixRat φ (mk q 0 (lenPos q)) q (fstMk _ _ _), ltIff] at this
    rcases this with h' | h'
    · exact absurd (hq1.trans h') (lt_irrefl _)
    · exact absurd (h'.1 ▸ hq1) (lt_irrefl _)
  · apply hne
    have hl : len (fst a) = 1 := lenIrr hq
    have h1 := sndLt a
    have h2 := sndLt (φ a)
    rw [hl] at h1
    rw [h, hl] at h2
    exact extFstSnd h (by omega)
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
    have hc : a < mk q 0 (lenPos q) := ltIff.2 (Or.inl hq1)
    have := φ.strictMono hc
    rw [fixRat φ (mk q 0 (lenPos q)) q (fstMk _ _ _), ltIff] at this
    rcases this with h' | h'
    · exact absurd (h'.trans hq2) (lt_irrefl _)
    · exact absurd (h'.1 ▸ hq2) (lt_irrefl _)

/-- The decorated line with its upper topology. -/
abbrev Space : Type := Topology.WithUpper Base

/-- A homeomorphism of an upper topology is monotone. -/
theorem homeoMono {T : Type*} [PartialOrder T] [TopologicalSpace T] [Topology.IsUpper T]
    (h : T ≃ₜ T) {x y : T} (hxy : x ≤ y) : h x ≤ h y := by
  have hs : y ⤳ x := specializes_iff_mem_closure.2 (by
    rw [Topology.IsUpper.closure_singleton]; exact hxy)
  have := specializes_iff_mem_closure.1 (hs.map h.continuous)
  rwa [Topology.IsUpper.closure_singleton] at this

/-- The decorated line with its upper topology is rigid. -/
theorem rigid : RigidSpace Space := by
  refine ⟨fun h => ?_⟩
  let φ : Base ≃o Base :=
    { toEquiv := h.toEquiv
      map_rel_iff' := fun {a b} => ⟨fun hab => by
          have := homeoMono h.symm (x := h a) (y := h b) hab
          exact ((h.symm_apply_apply a).symm.trans_le this).trans_eq (h.symm_apply_apply b),
        fun hab => homeoMono h hab⟩ }
  ext x
  exact orderRigid φ x

/-- An increasing real line above a real coordinate. -/
noncomputable def line (x : ℝ) (t : ℝ) : Space := toUpper (mk (x + 1 + Real.exp t) 0 (lenPos _))

/-- Above every point lies an injective continuous real line. -/
theorem existsLine (m : Space) :
    ∃ g : ℝ → Space, Continuous g ∧ Injective g ∧ ∀ r, m < g r := by
  refine ⟨line (fst (ofUpper m)), ?_, ?_, fun t => ?_⟩
  · refine continuous_iff_continuousAt.2 fun t => ?_
    refine Topology.IsUpper.tendsto_nhds_iff_lt.2 fun y hy => ?_
    have hy' : fst (ofUpper y) < fst (ofUpper m) + 1 + Real.exp t := by
      rcases ltIff.1 (toUpper_lt_toUpper.1 hy) with h | h
      · exact h
      · exact absurd h.2 (Nat.not_lt_zero _)
    have hc : Continuous fun t : ℝ => fst (ofUpper m) + 1 + Real.exp t :=
      continuous_const.add Real.continuous_exp
    filter_upwards [(hc.tendsto t).eventually_const_lt hy'] with s hs
    exact toUpper_lt_toUpper.2 (ltIff.2 (Or.inl hs))
  · intro s t hst
    have := congrArg (fun z : Space => fst (ofUpper z)) hst
    simp only [line, ofUpper_toUpper, fstMk, add_right_inj] at this
    exact Real.exp_injective this
  · change ofUpper m < mk _ 0 _
    refine ltIff.2 (Or.inl ?_)
    rw [fstMk]
    linarith [Real.exp_pos t]

/-- The specialisation order is the order of the line. -/
theorem specLEIff {x y : Space} : SpecLE x y ↔ x ≤ y := by
  rw [SpecLE, Topology.IsUpper.closure_singleton]; rfl

/-- The decorated line with its upper topology is not a `d`-space: the whole space is directed
and has no supremum. -/
theorem notDSpace : ¬ DSpace Space := by
  intro hd
  obtain ⟨s, hs, -⟩ := hd.exists_lub_and_mem_closure univ ⟨toUpper (mk 0 0 (lenPos 0)), mem_univ _⟩
    (fun x _ y _ =>
    ⟨max x y, mem_univ _, specLEIff.2 (le_max_left x y), specLEIff.2 (le_max_right x y)⟩)
  obtain ⟨g, -, -, hg⟩ := existsLine s
  exact (specLEIff.1 (hs.1 (g 0) (mem_univ _))).not_gt (hg 0)

/-- TBE-OP-10804 has a positive answer: the decorated real line with its upper topology is
locally injectively path connected and rigid but not a `d`-space. -/
theorem curated100Frontier10804 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10804 :=
  ⟨Space, inferInstance, UpperRay.locallyInjectivelyPathConnectedSpace existsLine, rigid, notDSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10804
