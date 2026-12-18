/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.NetworkExtensions
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# The long rational ray

The *long rational ray* is `ω₁ × ([0, 1) ∩ ℚ)` in the lexicographic order, with the order topology.

## Main results

* `LongRationalRay.exists_linearOrder_orderTopology`: linearly orderable.
* `LongRationalRay.instFirstCountableTopology`: first countable.
* `LongRationalRay.instLocallyCountableSpace`: locally countable.
* `LongRationalRay.not_sigmaLocallyFiniteNetwork`: has no σ-locally finite network (since `ω₁`
  embeds in it via `α ↦ (α, 0)`).
* `LongRationalRay.instHomogeneousSpace`: homogeneous (every pair of points lies in a clopen
  initial segment bounded by an irrational cut, which is order-isomorphic to `[0, 1) ∩ ℚ`, and
  `[0, 1) ∩ ℚ` is homeomorphic to `ℚ`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Prod.Lex

namespace TopologyByExample

/-- The point `0` of `[0, 1) ∩ ℚ`. -/
def qIcoZero : Ico (0 : ℚ) 1 := ⟨0, le_rfl, zero_lt_one⟩

/-- The point `1 / 2` of `[0, 1) ∩ ℚ`. -/
def qIcoHalf : Ico (0 : ℚ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩

/-- `0` is the least element of `[0, 1) ∩ ℚ`. -/
theorem qIcoZero_le (q : Ico (0 : ℚ) 1) : qIcoZero ≤ q := q.property.1

/-- The long rational ray: `ω₁ × ([0, 1) ∩ ℚ)` with the lexicographic order and its order
topology. -/
abbrev LongRationalRay : Type := OmegaOne ×ₗ Ico (0 : ℚ) 1

namespace LongRationalRay

/-- The long rational ray carries the order topology. -/
instance instTopologicalSpace : TopologicalSpace LongRationalRay := Preorder.topology _

/-- The topology of the long rational ray is its order topology. -/
instance instOrderTopology : OrderTopology LongRationalRay := ⟨rfl⟩

/-- The least point `(0, 0)` of the long rational ray. -/
instance instOrderBot : OrderBot LongRationalRay where
  bot := toLex (⊥, qIcoZero)
  bot_le p := by
    obtain ⟨⟨α, q⟩, rfl⟩ := toLex.surjective p
    exact toLex_le_toLex'.2 ⟨bot_le, fun _ ↦ qIcoZero_le q⟩

/-- The long rational ray is nonempty. -/
instance instNonempty : Nonempty LongRationalRay := ⟨⊥⟩

/-- The long rational ray has at least two points. -/
instance instNontrivial : Nontrivial LongRationalRay :=
  ⟨⟨⊥, toLex (⊥, qIcoHalf), ne_of_lt (toLex_lt_toLex.2 (Or.inr ⟨rfl, by
    change (0 : ℚ) < 1 / 2; norm_num⟩))⟩⟩

/-- The long rational ray is linearly orderable. -/
theorem exists_linearOrder_orderTopology :
    ∃ o : LinearOrder LongRationalRay, @OrderTopology LongRationalRay _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-! ### Local countability and first countability -/

/-- Every initial segment `Iio p` of the long rational ray is countable. -/
theorem countable_Iio (p : LongRationalRay) : (Iio p).Countable := by
  obtain ⟨⟨α, q⟩, rfl⟩ := toLex.surjective p
  have hsub : Iio (toLex (α, q)) ⊆
      (fun x : Iic α × Ico (0 : ℚ) 1 ↦ toLex (x.1.val, x.2)) '' univ := by
    intro z hz
    obtain ⟨⟨β, r⟩, rfl⟩ := toLex.surjective z
    have hle : toLex (β, r) ≤ toLex (α, q) := hz.le
    have hβα : β ≤ α := (toLex_le_toLex'.1 hle).1
    exact ⟨(⟨β, hβα⟩, r), mem_univ _, rfl⟩
  have : Countable (Iic α) := (OmegaOne.countable_Iic α).to_subtype
  exact (countable_univ.image _).mono hsub

/-- Every point of the long rational ray has a countable open neighbourhood. -/
instance instLocallyCountableSpace : LocallyCountableSpace LongRationalRay := by
  refine ⟨fun p ↦ ?_⟩
  obtain ⟨⟨α, q⟩, rfl⟩ := toLex.surjective p
  refine ⟨Iio (toLex (Order.succ α, qIcoZero)), Iio_mem_nhds ?_, countable_Iio _⟩
  exact toLex_lt_toLex.2 (Or.inl (Order.lt_succ α))

/-- The long rational ray is first countable. -/
instance instFirstCountableTopology : FirstCountableTopology LongRationalRay := by
  refine firstCountableTopology_of_countable_cofinal (fun p ↦ ?_) (fun p ↦ ?_)
  · exact ⟨Iio p, subset_rfl, countable_Iio p, fun y hy ↦ ⟨y, hy, le_rfl⟩⟩
  · obtain ⟨⟨α, q⟩, rfl⟩ := toLex.surjective p
    let f : ℕ → LongRationalRay := fun n ↦
      toLex (α, ⟨q.val + (1 - q.val) / (n + 2 : ℚ), by
        have h0 := q.property.1
        have h1 := q.property.2
        have hpos : (0 : ℚ) < (n + 2 : ℚ) := by positivity
        constructor
        · have : 0 < (1 - q.val) / (n + 2 : ℚ) := div_pos (sub_pos.2 h1) hpos
          linarith
        · have hge : (2 : ℚ) ≤ (n + 2 : ℚ) := by
            have : (0 : ℚ) ≤ n := Nat.cast_nonneg n
            linarith
          have : (1 - q.val) / (n + 2 : ℚ) ≤ (1 - q.val) / 2 :=
            div_le_div_of_nonneg_left (by linarith) (by norm_num) hge
          linarith⟩)
    refine ⟨range f, ?_, countable_range f, fun y hy ↦ ?_⟩
    · rintro _ ⟨n, rfl⟩
      refine toLex_lt_toLex.2 (Or.inr ⟨rfl, ?_⟩)
      change q.val < q.val + (1 - q.val) / (n + 2 : ℚ)
      have : 0 < (1 - q.val) / (n + 2 : ℚ) := div_pos (sub_pos.2 q.property.2) (by positivity)
      linarith
    · obtain ⟨⟨β, r⟩, rfl⟩ := toLex.surjective y
      rcases toLex_lt_toLex.1 hy with hαβ | ⟨rfl, hqr⟩
      · exact ⟨f 0, mem_range_self 0, toLex_le_toLex.2 (Or.inl hαβ)⟩
      · have hpos : (0 : ℚ) < r.val - q.val := sub_pos.2 hqr
        obtain ⟨n, hn⟩ := exists_nat_gt ((1 - q.val) / (r.val - q.val))
        refine ⟨f n, mem_range_self n, toLex_le_toLex.2 (Or.inr ⟨rfl, ?_⟩)⟩
        change q.val + (1 - q.val) / (n + 2 : ℚ) ≤ r.val
        have hn' : (1 - q.val) / (r.val - q.val) < (n + 2 : ℚ) := by linarith
        have hdiv : (1 - q.val) / (n + 2 : ℚ) < r.val - q.val := by
          rw [div_lt_iff₀ (by positivity : (0 : ℚ) < (n + 2 : ℚ))]
          have := (div_lt_iff₀ hpos).1 hn'
          linarith
        linarith

/-! ### No σ-locally finite network -/

/-- The canonical embedding of `ω₁` into the long rational ray via `α ↦ (α, 0)`. -/
def embOmegaOne (α : OmegaOne) : LongRationalRay := toLex (α, qIcoZero)

lemma embOmegaOne_strictMono : StrictMono embOmegaOne :=
  fun _ _ h ↦ toLex_lt_toLex.2 (Or.inl h)

/-- `α ↦ (α, 0)` is a topological embedding of `ω₁` into the long rational ray. -/
theorem isEmbedding_embOmegaOne : IsEmbedding embOmegaOne := by
  have hcont : Continuous embOmegaOne := by
    rw [OrderTopology.topology_eq_generate_intervals (α := LongRationalRay),
      continuous_generateFrom_iff]
    rintro s ⟨p, rfl | rfl⟩
    · obtain ⟨⟨α, q⟩, rfl⟩ := toLex.surjective p
      have heq : embOmegaOne ⁻¹' Ioi (toLex (α, q)) = Ioi α := by
        ext β
        simp only [mem_preimage, mem_Ioi, embOmegaOne, toLex_lt_toLex]
        constructor
        · rintro (h | ⟨rfl, hq⟩)
          · exact h
          · exact absurd hq (not_lt.2 (qIcoZero_le q))
        · exact fun h ↦ Or.inl h
      rw [heq]
      exact isOpen_Ioi
    · obtain ⟨⟨α, q⟩, rfl⟩ := toLex.surjective p
      by_cases hq : q = qIcoZero
      · subst hq
        have heq : embOmegaOne ⁻¹' Iio (toLex (α, qIcoZero)) = Iio α := by
          ext β
          simp only [mem_preimage, mem_Iio, embOmegaOne, toLex_lt_toLex, lt_self_iff_false,
            and_false, or_false]
        rw [heq]
        exact isOpen_Iio
      · have hqpos : qIcoZero < q := lt_of_le_of_ne (qIcoZero_le q) (Ne.symm hq)
        have heq : embOmegaOne ⁻¹' Iio (toLex (α, q)) = Iic α := by
          ext β
          simp only [mem_preimage, mem_Iio, mem_Iic, embOmegaOne, toLex_lt_toLex]
          constructor
          · rintro (h | ⟨rfl, _⟩)
            · exact h.le
            · exact le_rfl
          · intro h
            rcases h.lt_or_eq with h | rfl
            · exact Or.inl h
            · exact Or.inr ⟨rfl, hqpos⟩
        rw [heq]
        exact OmegaOne.isOpen_Iic α
  refine ⟨⟨le_antisymm hcont.le_induced ?_⟩, embOmegaOne_strictMono.injective⟩
  rw [OrderTopology.topology_eq_generate_intervals (α := OmegaOne)]
  refine le_generateFrom fun s hs ↦ ?_
  rcases hs with ⟨α, rfl | rfl⟩
  · refine isOpen_induced_iff.2 ⟨Ioi (embOmegaOne α), isOpen_Ioi, ?_⟩
    ext β
    simp only [mem_preimage, mem_Ioi, embOmegaOne_strictMono.lt_iff_lt]
  · refine isOpen_induced_iff.2 ⟨Iio (embOmegaOne α), isOpen_Iio, ?_⟩
    ext β
    simp only [mem_preimage, mem_Iio, embOmegaOne_strictMono.lt_iff_lt]

/-- A σ-locally finite network pulls back along a topological embedding. -/
private theorem sigmaLocallyFiniteNetwork_of_isEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f)
    [SigmaLocallyFiniteNetwork Y] : SigmaLocallyFiniteNetwork X := by
  obtain ⟨B, hnet, hlf⟩ := SigmaLocallyFiniteNetwork.out (X := Y)
  refine ⟨fun n ↦ (fun s ↦ f ⁻¹' s) '' B n, ?_, fun n ↦ ?_⟩
  · intro x U hU hx
    obtain ⟨V, hV, rfl⟩ := hf.isOpen_iff.1 hU
    obtain ⟨s, hs, hfx, hsV⟩ := hnet (f x) V hV hx
    obtain ⟨n, hsn⟩ := mem_iUnion.1 hs
    exact ⟨f ⁻¹' s, mem_iUnion.2 ⟨n, s, hsn, rfl⟩, hfx, preimage_mono hsV⟩
  · intro x
    obtain ⟨V, hV, hfin⟩ := hlf n (f x)
    refine ⟨f ⁻¹' V, hf.continuous.continuousAt.preimage_mem_nhds hV, ?_⟩
    have hmap : ∀ b : (fun s ↦ f ⁻¹' s) '' B n, ∃ s : B n, f ⁻¹' s.val = b.val :=
      fun b ↦ ⟨⟨b.property.choose, b.property.choose_spec.1⟩, b.property.choose_spec.2⟩
    choose g hg using hmap
    have hginj : Function.Injective g := fun b₁ b₂ h ↦
      Subtype.ext (by rw [← hg b₁, ← hg b₂, h])
    refine (hfin.preimage hginj.injOn).subset fun b hb ↦ ?_
    obtain ⟨z, hz1, hz2⟩ := hb
    have hz1' : f z ∈ (g b).val := by simpa only [← hg b, mem_preimage] using hz1
    exact ⟨f z, hz1', hz2⟩

/-- A space with a countable network is separable. -/
private theorem separableSpace_of_countableNetwork {X : Type*} [TopologicalSpace X]
    [CountableNetwork X] : SeparableSpace X := by
  obtain ⟨N, hNc, hnet⟩ := CountableNetwork.out (X := X)
  let Nne : Set (Set X) := {s ∈ N | s.Nonempty}
  choose pt hpt using fun s : Nne ↦ s.property.2
  have hcount : Countable Nne := (hNc.mono (fun _ h ↦ h.1 : Nne ⊆ N)).to_subtype
  refine ⟨⟨range pt, countable_range pt, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hx⟩
  obtain ⟨s, hsN, hxs, hsU⟩ := hnet x U hU hx
  have hsne : s ∈ Nne := ⟨hsN, x, hxs⟩
  exact ⟨pt ⟨s, hsne⟩, hsU (hpt ⟨s, hsne⟩), mem_range_self _⟩

/-- The long rational ray has no σ-locally finite network, since `ω₁` embeds into it. -/
theorem not_sigmaLocallyFiniteNetwork : ¬ SigmaLocallyFiniteNetwork LongRationalRay := by
  intro h
  have : SigmaLocallyFiniteNetwork OmegaOne :=
    sigmaLocallyFiniteNetwork_of_isEmbedding isEmbedding_embOmegaOne
  have : CountableNetwork OmegaOne := SigmaLocallyFiniteNetwork.countable_of_countablyCompact
  exact OmegaOne.not_separableSpace separableSpace_of_countableNetwork

/-! ### Homogeneity -/

section Homogeneity

/-- Strictly decreasing sequence of irrationals in `(0, 1)` tending to `0`. -/
private def u (n : ℕ) : ℝ := Real.sqrt 2 / ((n + 2 : ℕ) : ℝ)

private lemma u_pos (n : ℕ) : 0 < u n :=
  div_pos (Real.sqrt_pos.2 two_pos) (by positivity)

private lemma u_lt_one (n : ℕ) : u n < 1 := by
  rw [u, div_lt_one (by positivity : (0 : ℝ) < ((n + 2 : ℕ) : ℝ))]
  have hsq : Real.sqrt 2 < 2 := by
    rw [Real.sqrt_lt' two_pos]
    norm_num
  have : (2 : ℝ) ≤ ((n + 2 : ℕ) : ℝ) := by exact_mod_cast Nat.le_add_left 2 n
  linarith

private lemma u_zero_lt_three_quarters : u 0 < (3 / 4 : ℝ) := by
  rw [u]
  norm_num
  rw [div_lt_iff₀ (by norm_num : (0 : ℝ) < 2)]
  have hsq : Real.sqrt 2 < 3 / 2 := by
    rw [Real.sqrt_lt' (by norm_num)]
    norm_num
  linarith

private lemma u_strictAnti : StrictAnti u := by
  intro m n hmn
  unfold u
  exact div_lt_div_of_pos_left (Real.sqrt_pos.2 two_pos) (by positivity)
    (by exact_mod_cast Nat.add_lt_add_right hmn 2)

private lemma irrational_u (n : ℕ) : Irrational (u n) :=
  irrational_sqrt_two.div_natCast (by omega)

private lemma irrational_neg_u (n : ℕ) : Irrational (-u n) :=
  (irrational_u n).neg

private lemma rat_ne_u (q : ℚ) (n : ℕ) : (q : ℝ) ≠ u n :=
  ((irrational_u n).ne_rat q).symm

private lemma rat_ne_neg_u (q : ℚ) (n : ℕ) : (q : ℝ) ≠ -u n :=
  ((irrational_neg_u n).ne_rat q).symm

private lemma exists_u_lt {ε : ℝ} (hε : 0 < ε) : ∃ n : ℕ, u n < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (Real.sqrt 2 / ε)
  refine ⟨n, ?_⟩
  rw [u, div_lt_iff₀ (by positivity : (0 : ℝ) < ((n + 2 : ℕ) : ℝ))]
  have := (div_lt_iff₀ hε).1 hn
  push_cast
  nlinarith

private lemma continuous_ratCast_real : Continuous (fun q : ℚ ↦ (q : ℝ)) := by
  rw [OrderTopology.topology_eq_generate_intervals (α := ℝ), continuous_generateFrom_iff]
  rintro s ⟨a, rfl | rfl⟩
  · rw [isOpen_iff_mem_nhds]
    intro q hq
    have hq' : a < (q : ℝ) := hq
    obtain ⟨r, h1, h2⟩ := exists_rat_btwn hq'
    have hrq : r < q := by exact_mod_cast h2
    exact mem_of_superset (Ioi_mem_nhds hrq) fun x hx ↦
      h1.trans (by exact_mod_cast hx : (r : ℝ) < (x : ℝ))
  · rw [isOpen_iff_mem_nhds]
    intro q hq
    have hq' : (q : ℝ) < a := hq
    obtain ⟨r, h1, h2⟩ := exists_rat_btwn hq'
    have hqr : q < r := by exact_mod_cast h1
    exact mem_of_superset (Iio_mem_nhds hqr) fun x hx ↦
      (by exact_mod_cast hx : (x : ℝ) < (r : ℝ)).trans h2

/-- The `n`-th clopen piece of `[0, 1) ∩ ℚ \ {0}`. -/
private def qPiece : ℕ → Set (Ico (0 : ℚ) 1)
  | 0 => {q | u 0 < (q.val : ℝ)}
  | n + 1 => {q | u (n + 1) < (q.val : ℝ) ∧ (q.val : ℝ) < u n}

/-- The `k`-th positive clopen piece of `ℚ \ {0}`. -/
private def rPiecePos : ℕ → Set ℚ
  | 0 => {q | u 0 < (q : ℝ)}
  | k + 1 => {q | u (k + 1) < (q : ℝ) ∧ (q : ℝ) < u k}

/-- The `k`-th negative clopen piece of `ℚ \ {0}`. -/
private def rPieceNeg : ℕ → Set ℚ
  | 0 => {q | (q : ℝ) < -u 0}
  | k + 1 => {q | -u k < (q : ℝ) ∧ (q : ℝ) < -u (k + 1)}

/-- The `n`-th clopen piece of `ℚ \ {0}`: even indices cover `(0, ∞)` and odd indices cover
`(-∞, 0)`. -/
private def rPiece (n : ℕ) : Set ℚ :=
  if n % 2 = 0 then rPiecePos (n / 2) else rPieceNeg (n / 2)

private lemma isOpen_qPiece (n : ℕ) : IsOpen (qPiece n) := by
  have hcont : Continuous (fun q : Ico (0 : ℚ) 1 ↦ (q.val : ℝ)) :=
    continuous_ratCast_real.comp continuous_subtypeVal
  cases n with
  | zero => exact isOpen_Ioi.preimage hcont
  | succ n => exact (isOpen_Ioi.preimage hcont).inter (isOpen_Iio.preimage hcont)

private lemma isOpen_rPiecePos (k : ℕ) : IsOpen (rPiecePos k) := by
  cases k with
  | zero => exact isOpen_Ioi.preimage continuous_ratCast_real
  | succ k =>
    exact (isOpen_Ioi.preimage continuous_ratCast_real).inter
      (isOpen_Iio.preimage continuous_ratCast_real)

private lemma isOpen_rPieceNeg (k : ℕ) : IsOpen (rPieceNeg k) := by
  cases k with
  | zero => exact isOpen_Iio.preimage continuous_ratCast_real
  | succ k =>
    exact (isOpen_Ioi.preimage continuous_ratCast_real).inter
      (isOpen_Iio.preimage continuous_ratCast_real)

private lemma isOpen_rPiece (n : ℕ) : IsOpen (rPiece n) := by
  unfold rPiece
  split_ifs
  · exact isOpen_rPiecePos _
  · exact isOpen_rPieceNeg _

private lemma ordConnected_qPiece (n : ℕ) : (qPiece n).OrdConnected := by
  constructor
  intro a ha b hb c hc
  have hca : (a.val : ℝ) ≤ (c.val : ℝ) := by exact_mod_cast hc.1
  have hcb : (c.val : ℝ) ≤ (b.val : ℝ) := by exact_mod_cast hc.2
  cases n with
  | zero => exact lt_of_lt_of_le ha hca
  | succ n => exact ⟨lt_of_lt_of_le ha.1 hca, lt_of_le_of_lt hcb hb.2⟩

private lemma ordConnected_rPiecePos (k : ℕ) : (rPiecePos k).OrdConnected := by
  constructor
  intro a ha b hb c hc
  have hca : (a : ℝ) ≤ (c : ℝ) := by exact_mod_cast hc.1
  have hcb : (c : ℝ) ≤ (b : ℝ) := by exact_mod_cast hc.2
  cases k with
  | zero => exact lt_of_lt_of_le ha hca
  | succ k => exact ⟨lt_of_lt_of_le ha.1 hca, lt_of_le_of_lt hcb hb.2⟩

private lemma ordConnected_rPieceNeg (k : ℕ) : (rPieceNeg k).OrdConnected := by
  constructor
  intro a ha b hb c hc
  have hca : (a : ℝ) ≤ (c : ℝ) := by exact_mod_cast hc.1
  have hcb : (c : ℝ) ≤ (b : ℝ) := by exact_mod_cast hc.2
  cases k with
  | zero => exact lt_of_le_of_lt hcb hb
  | succ k => exact ⟨lt_of_lt_of_le ha.1 hca, lt_of_le_of_lt hcb hb.2⟩

private lemma ordConnected_rPiece (n : ℕ) : (rPiece n).OrdConnected := by
  unfold rPiece
  split_ifs
  · exact ordConnected_rPiecePos _
  · exact ordConnected_rPieceNeg _

private lemma qPiece_nonempty (n : ℕ) : (qPiece n).Nonempty := by
  cases n with
  | zero =>
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (u_lt_one 0)
    exact ⟨⟨q, by exact_mod_cast (u_pos 0).le.trans h1.le, by exact_mod_cast h2⟩, h1⟩
  | succ n =>
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (u_strictAnti (Nat.lt_succ_self n))
    exact ⟨⟨q, by exact_mod_cast (u_pos (n + 1)).le.trans h1.le,
      by exact_mod_cast h2.trans (u_lt_one n)⟩, h1, h2⟩

private lemma rPiecePos_nonempty (k : ℕ) : (rPiecePos k).Nonempty := by
  cases k with
  | zero =>
    obtain ⟨q, h1, _⟩ := exists_rat_btwn (lt_add_one (u 0))
    exact ⟨q, h1⟩
  | succ k =>
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (u_strictAnti (Nat.lt_succ_self k))
    exact ⟨q, h1, h2⟩

private lemma rPieceNeg_nonempty (k : ℕ) : (rPieceNeg k).Nonempty := by
  cases k with
  | zero =>
    obtain ⟨q, _, h2⟩ := exists_rat_btwn (sub_one_lt (-u 0))
    exact ⟨q, h2⟩
  | succ k =>
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (neg_lt_neg (u_strictAnti (Nat.lt_succ_self k)))
    exact ⟨q, h1, h2⟩

private lemma rPiece_nonempty (n : ℕ) : (rPiece n).Nonempty := by
  unfold rPiece
  split_ifs
  · exact rPiecePos_nonempty _
  · exact rPieceNeg_nonempty _

private lemma qPiece_denselyOrdered (n : ℕ) : DenselyOrdered (qPiece n) := by
  refine ⟨fun a b hab ↦ ?_⟩
  have hlt : (a.val.val : ℝ) < (b.val.val : ℝ) := by exact_mod_cast hab
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn hlt
  have hq0 : (0 : ℚ) ≤ q := a.val.property.1.trans (by exact_mod_cast h1.le)
  have hq1 : q < 1 := (by exact_mod_cast h2 : q < b.val.val).trans b.val.property.2
  let c : Ico (0 : ℚ) 1 := ⟨q, hq0, hq1⟩
  have hc : c ∈ qPiece n := (ordConnected_qPiece n).out a.property b.property
    ⟨by exact_mod_cast h1.le, by exact_mod_cast h2.le⟩
  exact ⟨⟨c, hc⟩, by exact_mod_cast h1, by exact_mod_cast h2⟩

private lemma rPiece_denselyOrdered (n : ℕ) : DenselyOrdered (rPiece n) := by
  refine ⟨fun a b hab ↦ ?_⟩
  have hlt : (a.val : ℝ) < (b.val : ℝ) := by exact_mod_cast hab
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn hlt
  have hq : q ∈ rPiece n := (ordConnected_rPiece n).out a.property b.property
    ⟨by exact_mod_cast h1.le, by exact_mod_cast h2.le⟩
  exact ⟨⟨q, hq⟩, by exact_mod_cast h1, by exact_mod_cast h2⟩

private lemma qPiece_noMinOrder (n : ℕ) : NoMinOrder (qPiece n) := by
  refine ⟨fun a ↦ ?_⟩
  cases n with
  | zero =>
    have ha : u 0 < (a.val.val : ℝ) := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha
    have hq0 : (0 : ℚ) ≤ q := by exact_mod_cast (u_pos 0).le.trans h1.le
    have hq1 : q < 1 := (by exact_mod_cast h2 : q < a.val.val).trans a.val.property.2
    exact ⟨⟨⟨q, hq0, hq1⟩, h1⟩, by exact_mod_cast h2⟩
  | succ n =>
    have ha : u (n + 1) < (a.val.val : ℝ) ∧ (a.val.val : ℝ) < u n := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha.1
    have hq0 : (0 : ℚ) ≤ q := by exact_mod_cast (u_pos (n + 1)).le.trans h1.le
    have hq1 : q < 1 := (by exact_mod_cast h2 : q < a.val.val).trans a.val.property.2
    exact ⟨⟨⟨q, hq0, hq1⟩, h1, h2.trans ha.2⟩, by exact_mod_cast h2⟩

private lemma qPiece_noMaxOrder (n : ℕ) : NoMaxOrder (qPiece n) := by
  refine ⟨fun a ↦ ?_⟩
  cases n with
  | zero =>
    have ha : u 0 < (a.val.val : ℝ) := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn
      (show (a.val.val : ℝ) < 1 by exact_mod_cast a.val.property.2)
    have hq0 : (0 : ℚ) ≤ q := a.val.property.1.trans (by exact_mod_cast h1.le)
    have hq1 : q < 1 := by exact_mod_cast h2
    exact ⟨⟨⟨q, hq0, hq1⟩, ha.trans h1⟩, by exact_mod_cast h1⟩
  | succ n =>
    have ha : u (n + 1) < (a.val.val : ℝ) ∧ (a.val.val : ℝ) < u n := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha.2
    have hq0 : (0 : ℚ) ≤ q := a.val.property.1.trans (by exact_mod_cast h1.le)
    have hq1 : q < 1 := by exact_mod_cast h2.trans (u_lt_one n)
    exact ⟨⟨⟨q, hq0, hq1⟩, ha.1.trans h1, h2⟩, by exact_mod_cast h1⟩

private lemma rPiecePos_noMinOrder (k : ℕ) : NoMinOrder (rPiecePos k) := by
  refine ⟨fun a ↦ ?_⟩
  cases k with
  | zero =>
    have ha : u 0 < (a.val : ℝ) := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha
    exact ⟨⟨q, h1⟩, by exact_mod_cast h2⟩
  | succ k =>
    have ha : u (k + 1) < (a.val : ℝ) ∧ (a.val : ℝ) < u k := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha.1
    exact ⟨⟨q, h1, h2.trans ha.2⟩, by exact_mod_cast h2⟩

private lemma rPieceNeg_noMinOrder (k : ℕ) : NoMinOrder (rPieceNeg k) := by
  refine ⟨fun a ↦ ?_⟩
  cases k with
  | zero =>
    have ha : (a.val : ℝ) < -u 0 := a.property
    obtain ⟨q, _, h2⟩ := exists_rat_btwn (sub_one_lt (a.val : ℝ))
    exact ⟨⟨q, h2.trans ha⟩, by exact_mod_cast h2⟩
  | succ k =>
    have ha : -u k < (a.val : ℝ) ∧ (a.val : ℝ) < -u (k + 1) := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha.1
    exact ⟨⟨q, h1, h2.trans ha.2⟩, by exact_mod_cast h2⟩

private lemma rPiece_noMinOrder (n : ℕ) : NoMinOrder (rPiece n) := by
  by_cases h : n % 2 = 0
  · rw [rPiece, ite_eq_left h]; exact rPiecePos_noMinOrder _
  · rw [rPiece, ite_eq_right h]; exact rPieceNeg_noMinOrder _

private lemma rPiecePos_noMaxOrder (k : ℕ) : NoMaxOrder (rPiecePos k) := by
  refine ⟨fun a ↦ ?_⟩
  cases k with
  | zero =>
    have ha : u 0 < (a.val : ℝ) := a.property
    obtain ⟨q, h1, _⟩ := exists_rat_btwn (lt_add_one (a.val : ℝ))
    exact ⟨⟨q, ha.trans h1⟩, by exact_mod_cast h1⟩
  | succ k =>
    have ha : u (k + 1) < (a.val : ℝ) ∧ (a.val : ℝ) < u k := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha.2
    exact ⟨⟨q, ha.1.trans h1, h2⟩, by exact_mod_cast h1⟩

private lemma rPieceNeg_noMaxOrder (k : ℕ) : NoMaxOrder (rPieceNeg k) := by
  refine ⟨fun a ↦ ?_⟩
  cases k with
  | zero =>
    have ha : (a.val : ℝ) < -u 0 := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha
    exact ⟨⟨q, h2⟩, by exact_mod_cast h1⟩
  | succ k =>
    have ha : -u k < (a.val : ℝ) ∧ (a.val : ℝ) < -u (k + 1) := a.property
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn ha.2
    exact ⟨⟨q, ha.1.trans h1, h2⟩, by exact_mod_cast h1⟩

private lemma rPiece_noMaxOrder (n : ℕ) : NoMaxOrder (rPiece n) := by
  by_cases h : n % 2 = 0
  · rw [rPiece, ite_eq_left h]; exact rPiecePos_noMaxOrder _
  · rw [rPiece, ite_eq_right h]; exact rPieceNeg_noMaxOrder _

/-- Each nonzero point of `[0, 1) ∩ ℚ` belongs to a unique piece `qPiece n`. -/
private lemma existsUnique_qPiece {q : Ico (0 : ℚ) 1} (hq : q ≠ qIcoZero) :
    ∃! n : ℕ, q ∈ qPiece n := by
  have hqpos : (0 : ℝ) < (q.val : ℝ) := by
    have : (0 : ℚ) < q.val := lt_of_le_of_ne q.property.1 (fun h ↦ hq (Subtype.ext h.symm))
    exact_mod_cast this
  obtain ⟨m, hm⟩ := exists_u_lt hqpos
  let n := Nat.find (⟨m, hm⟩ : ∃ k, u k < (q.val : ℝ))
  have hn : u n < (q.val : ℝ) := Nat.find_spec (⟨m, hm⟩ : ∃ k, u k < (q.val : ℝ))
  refine ⟨n, ?_, fun k hk ↦ ?_⟩
  · dsimp only
    cases h : n with
    | zero => rw [h] at hn; exact hn
    | succ j =>
      rw [h] at hn
      refine ⟨hn, lt_of_le_of_ne ?_ (rat_ne_u q.val j)⟩
      have hmin : ¬ u j < (q.val : ℝ) :=
        Nat.find_min (⟨m, hm⟩ : ∃ k, u k < (q.val : ℝ)) (by omega)
      exact not_lt.1 hmin
  · dsimp only at hk
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 : u k < (q.val : ℝ) := by
        cases k with
        | zero => exact hk
        | succ j => exact hk.1
      exact Nat.find_min (⟨m, hm⟩ : ∃ k, u k < (q.val : ℝ)) hlt h1
    · cases k with
      | zero => omega
      | succ j =>
        have hle : n ≤ j := Nat.lt_succ_iff.1 hgt
        have h1 : u j ≤ u n := u_strictAnti.antitone hle
        exact not_lt.2 h1 (hn.trans hk.2)

private lemma rPiecePos_gt_zero {k : ℕ} {q : ℚ} (hq : q ∈ rPiecePos k) : (0 : ℝ) < (q : ℝ) := by
  cases k with
  | zero => exact (u_pos 0).trans hq
  | succ j => exact (u_pos (j + 1)).trans hq.1

private lemma rPieceNeg_lt_zero {k : ℕ} {q : ℚ} (hq : q ∈ rPieceNeg k) : (q : ℝ) < 0 := by
  cases k with
  | zero => exact hq.trans (neg_lt_zero.2 (u_pos 0))
  | succ j => exact hq.2.trans (neg_lt_zero.2 (u_pos (j + 1)))

private lemma rPiecePos_u_lt {k : ℕ} {q : ℚ} (hq : q ∈ rPiecePos k) : u k < (q : ℝ) := by
  cases k with
  | zero => exact hq
  | succ j => exact hq.1

private lemma rPieceNeg_lt_neg_u {k : ℕ} {q : ℚ} (hq : q ∈ rPieceNeg k) : (q : ℝ) < -u k := by
  cases k with
  | zero => exact hq
  | succ j => exact hq.2

/-- Each nonzero rational belongs to a unique piece `rPiece n`. -/
private lemma existsUnique_rPiece {q : ℚ} (hq : q ≠ 0) : ∃! n : ℕ, q ∈ rPiece n := by
  have habs : (0 : ℝ) < |(q : ℝ)| := abs_pos.2 (by exact_mod_cast hq)
  obtain ⟨m, hm⟩ := exists_u_lt habs
  let k := Nat.find (⟨m, hm⟩ : ∃ j, u j < |(q : ℝ)|)
  have hk : u k < |(q : ℝ)| := Nat.find_spec (⟨m, hm⟩ : ∃ j, u j < |(q : ℝ)|)
  have hk_prev : ∀ j < k, |(q : ℝ)| < u j := fun j hj ↦ by
    have hnot : ¬ u j < |(q : ℝ)| := Nat.find_min (⟨m, hm⟩ : ∃ j, u j < |(q : ℝ)|) hj
    have hne : |(q : ℝ)| ≠ u j := by
      rcases lt_or_gt_of_ne (by exact_mod_cast hq : (q : ℝ) ≠ 0) with hneg | hpos
      · rw [abs_of_neg hneg]; intro h; exact rat_ne_neg_u q j (by linarith)
      · rw [abs_of_pos hpos]; exact rat_ne_u q j
    exact lt_of_le_of_ne (not_lt.1 hnot) hne
  rcases lt_or_gt_of_ne (by exact_mod_cast hq : (q : ℝ) ≠ 0) with hneg | hpos
  · refine ⟨2 * k + 1, ?_, fun n hn ↦ ?_⟩
    · dsimp only
      unfold rPiece
      rw [ite_eq_right (by omega), show (2 * k + 1) / 2 = k by omega]
      rw [abs_of_neg hneg] at hk
      cases h : k with
      | zero => rw [h] at hk; exact by change (q : ℝ) < -u 0; linarith
      | succ j =>
        have hp := hk_prev j (by omega)
        rw [abs_of_neg hneg] at hp
        rw [h] at hk
        exact ⟨by linarith, by linarith⟩
    · dsimp only at hn
      unfold rPiece at hn
      split_ifs at hn with hpar
      · linarith [rPiecePos_gt_zero hn]
      · have hdiv : n / 2 = k := by
          by_contra hne
          rcases lt_or_gt_of_ne hne with hlt | hgt
          · have h1 := rPieceNeg_lt_neg_u hn
            have hp := hk_prev (n / 2) hlt
            rw [abs_of_neg hneg] at hp
            linarith
          · have hsucc : ∃ j, n / 2 = j + 1 := ⟨n / 2 - 1, by omega⟩
            obtain ⟨j, hj⟩ := hsucc
            rw [hj] at hn
            have hle : u j ≤ u k := u_strictAnti.antitone (by omega)
            rw [abs_of_neg hneg] at hk
            linarith [hn.1]
        omega
  · refine ⟨2 * k, ?_, fun n hn ↦ ?_⟩
    · dsimp only
      unfold rPiece
      rw [ite_eq_left (by omega), show (2 * k) / 2 = k by omega]
      rw [abs_of_pos hpos] at hk
      cases h : k with
      | zero => rw [h] at hk; exact hk
      | succ j =>
        have hp := hk_prev j (by omega)
        rw [abs_of_pos hpos] at hp
        rw [h] at hk
        exact ⟨hk, hp⟩
    · dsimp only at hn
      unfold rPiece at hn
      split_ifs at hn with hpar
      · have hdiv : n / 2 = k := by
          by_contra hne
          rcases lt_or_gt_of_ne hne with hlt | hgt
          · have h1 := rPiecePos_u_lt hn
            have hp := hk_prev (n / 2) hlt
            rw [abs_of_pos hpos] at hp
            linarith
          · have hsucc : ∃ j, n / 2 = j + 1 := ⟨n / 2 - 1, by omega⟩
            obtain ⟨j, hj⟩ := hsucc
            rw [hj] at hn
            have hle : u j ≤ u k := u_strictAnti.antitone (by omega)
            rw [abs_of_pos hpos] at hk
            linarith [hn.2]
        omega
      · linarith [rPieceNeg_lt_zero hn]

/-- Order-isomorphism (hence homeomorphism) between the `n`-th pieces of `[0, 1) ∩ ℚ` and `ℚ`. -/
private def pieceHomeo (n : ℕ) : qPiece n ≃ₜ rPiece n :=
  haveI : Nonempty (qPiece n) := (qPiece_nonempty n).to_subtype
  haveI : Nonempty (rPiece n) := (rPiece_nonempty n).to_subtype
  haveI : DenselyOrdered (qPiece n) := qPiece_denselyOrdered n
  haveI : DenselyOrdered (rPiece n) := rPiece_denselyOrdered n
  haveI : NoMinOrder (qPiece n) := qPiece_noMinOrder n
  haveI : NoMaxOrder (qPiece n) := qPiece_noMaxOrder n
  haveI : NoMinOrder (rPiece n) := rPiece_noMinOrder n
  haveI : NoMaxOrder (rPiece n) := rPiece_noMaxOrder n
  haveI : (qPiece n).OrdConnected := ordConnected_qPiece n
  haveI : (rPiece n).OrdConnected := ordConnected_rPiece n
  (Order.iso_of_countable_dense (qPiece n) (rPiece n)).some.toHomeomorph

/-- `[0, 1) ∩ ℚ` is homeomorphic to `ℚ`. -/
private def qIcoHomeoRat : Ico (0 : ℚ) 1 ≃ₜ ℚ := by
  let fwd : Ico (0 : ℚ) 1 → ℚ := fun q ↦
    if h : q = qIcoZero then 0
    else
      let n := (existsUnique_qPiece h).choose
      let hn : q ∈ qPiece n := (existsUnique_qPiece h).choose_spec.1
      (pieceHomeo n ⟨q, hn⟩).val
  let bwd : ℚ → Ico (0 : ℚ) 1 := fun r ↦
    if h : r = 0 then qIcoZero
    else
      let n := (existsUnique_rPiece h).choose
      let hn : r ∈ rPiece n := (existsUnique_rPiece h).choose_spec.1
      ((pieceHomeo n).symm ⟨r, hn⟩).val
  have hfwd_piece : ∀ (n : ℕ) (q : Ico (0 : ℚ) 1) (hq : q ∈ qPiece n),
      fwd q = (pieceHomeo n ⟨q, hq⟩).val := by
    intro n q hq
    have hne : q ≠ qIcoZero := by
      rintro rfl
      cases n with
      | zero => exact not_lt.2 (u_pos 0).le (by simpa [qPiece, qIcoZero] using hq)
      | succ n => exact not_lt.2 (u_pos (n + 1)).le (by simpa [qPiece, qIcoZero] using hq.1)
    simp only [fwd, dite_eq_right hne]
    have heq : (existsUnique_qPiece hne).choose = n :=
      ((existsUnique_qPiece hne).choose_spec.2 n hq).symm
    cases heq
    rfl
  have hbwd_piece : ∀ (n : ℕ) (r : ℚ) (hr : r ∈ rPiece n),
      bwd r = ((pieceHomeo n).symm ⟨r, hr⟩).val := by
    intro n r hr
    have hne : r ≠ 0 := by
      rintro rfl
      unfold rPiece at hr
      split_ifs at hr
      · exact lt_irrefl (0 : ℝ) (by simpa using rPiecePos_gt_zero hr)
      · exact lt_irrefl (0 : ℝ) (by simpa using rPieceNeg_lt_zero hr)
    simp only [bwd, dite_eq_right hne]
    have heq : (existsUnique_rPiece hne).choose = n :=
      ((existsUnique_rPiece hne).choose_spec.2 n hr).symm
    cases heq
    rfl
  have hleft : LeftInverse bwd fwd := by
    intro q
    by_cases hq : q = qIcoZero
    · subst hq; simp only [↓reduceDIte, bwd, fwd]
    · obtain ⟨n, hn, _⟩ := existsUnique_qPiece hq
      rw [hfwd_piece n q hn, hbwd_piece n _ (pieceHomeo n ⟨q, hn⟩).property]
      simp only [Subtype.coe_eta, Homeomorph.symm_apply_apply]
  have hright : RightInverse bwd fwd := by
    intro r
    by_cases hr : r = 0
    · subst hr; simp only [↓reduceDIte, fwd, bwd]
    · obtain ⟨n, hn, _⟩ := existsUnique_rPiece hr
      rw [hbwd_piece n r hn, hfwd_piece n _ ((pieceHomeo n).symm ⟨r, hn⟩).property]
      simp only [Subtype.coe_eta, Homeomorph.apply_symm_apply]
  have hcont_fwd : Continuous fwd := by
    rw [continuous_iff_continuousAt]
    intro q
    by_cases hq : q = qIcoZero
    · subst hq
      have hfwd0 : fwd qIcoZero = 0 := by simp only [↓reduceDIte, fwd]
      rw [ContinuousAt, hfwd0]
      intro U hU
      rw [Filter.mem_map]
      obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hsub⟩ := (nhds_basis_Ioo (0 : ℚ)).mem_iff.1 hU
      have hε : (0 : ℝ) < min (-(a : ℝ)) (b : ℝ) :=
        lt_min (neg_pos.2 (by exact_mod_cast ha)) (by exact_mod_cast hb)
      obtain ⟨k, hk⟩ := exists_u_lt hε
      obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (u_pos (2 * k + 2))
      have hr0 : (0 : ℚ) ≤ r := by exact_mod_cast hr1.le
      have hr_lt1 : r < 1 := by exact_mod_cast hr2.trans (u_lt_one (2 * k + 2))
      refine mem_of_superset (Iio_mem_nhds (show qIcoZero < ⟨r, hr0, hr_lt1⟩ from by
        exact_mod_cast hr1)) fun x hx ↦ hsub ?_
      by_cases hx0 : x = qIcoZero
      · subst hx0; rw [hfwd0]; exact ⟨ha, hb⟩
      · obtain ⟨n, hn, _⟩ := existsUnique_qPiece hx0
        have hxlt : (x.val : ℝ) < u (2 * k + 2) :=
          (by exact_mod_cast hx : (x.val : ℝ) < r).trans hr2
        have hn_ge : 2 * k + 2 < n := by
          by_contra hle
          push Not at hle
          have hxu : u n < (x.val : ℝ) := by
            cases n with
            | zero => exact hn
            | succ j => exact hn.1
          linarith [u_strictAnti.antitone hle]
        have hmem : fwd x ∈ rPiece n := by
          rw [hfwd_piece n x hn]; exact (pieceHomeo n ⟨x, hn⟩).property
        have hsucc : ∃ j, n / 2 = j + 1 ∧ k ≤ j := ⟨n / 2 - 1, by omega, by omega⟩
        obtain ⟨j, hj, hkj⟩ := hsucc
        have habs : |(fwd x : ℝ)| < u k := by
          unfold rPiece at hmem
          split_ifs at hmem
          · rw [hj] at hmem
            rw [abs_of_pos ((u_pos (j + 1)).trans hmem.1)]
            exact hmem.2.trans_le (u_strictAnti.antitone hkj)
          · rw [hj] at hmem
            rw [abs_of_neg (hmem.2.trans (neg_lt_zero.2 (u_pos (j + 1))))]
            linarith [u_strictAnti.antitone hkj, hmem.1]
        have hbound : |(fwd x : ℝ)| < min (-(a : ℝ)) (b : ℝ) := habs.trans hk
        have hlt1 : (a : ℝ) < (fwd x : ℝ) := by
          have h1 := (abs_lt.1 hbound).1
          have h2 := min_le_left (-(a : ℝ)) (b : ℝ)
          linarith
        have hlt2 : (fwd x : ℝ) < (b : ℝ) :=
          lt_of_lt_of_le (abs_lt.1 hbound).2 (min_le_right _ _)
        exact ⟨by exact_mod_cast hlt1, by exact_mod_cast hlt2⟩
    · obtain ⟨n, hn, _⟩ := existsUnique_qPiece hq
      have hcomp : ContinuousAt (fun x : qPiece n ↦ (pieceHomeo n x).val) ⟨q, hn⟩ :=
        (continuous_subtypeVal.comp (pieceHomeo n).continuous).continuousAt
      have hopen : IsOpenEmbedding (Subtype.val : qPiece n → Ico (0 : ℚ) 1) :=
        (isOpen_qPiece n).isOpenEmbedding_subtypeVal
      have hcont_at : ContinuousAt (fwd ∘ (Subtype.val : qPiece n → Ico (0 : ℚ) 1)) ⟨q, hn⟩ := by
        refine hcomp.congr ?_
        filter_upwards with x
        exact (hfwd_piece n x.val x.property).symm
      exact hopen.continuousAt_iff.1 hcont_at
  have hcont_bwd : Continuous bwd := by
    rw [continuous_iff_continuousAt]
    intro r
    by_cases hr : r = 0
    · subst hr
      have hbwd0 : bwd 0 = qIcoZero := by simp only [↓reduceDIte, bwd]
      rw [ContinuousAt, hbwd0]
      intro U hU
      rw [Filter.mem_map]
      rw [nhds_subtype_eq_comap] at hU
      obtain ⟨V, hV, hVU⟩ := Filter.mem_comap.1 hU
      obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hsub⟩ := (nhds_basis_Ioo (0 : ℚ)).mem_iff.1 hV
      have hε : (0 : ℝ) < (b : ℝ) := by exact_mod_cast hb
      obtain ⟨m, hm⟩ := exists_u_lt hε
      obtain ⟨δ, hδ1, hδ2⟩ := exists_rat_btwn (u_pos (m + 1))
      refine mem_of_superset (Ioo_mem_nhds (by exact_mod_cast neg_lt_zero.2 hδ1 : -δ < 0)
        (by exact_mod_cast hδ1 : (0 : ℚ) < δ)) fun y hy ↦ hVU (hsub ?_)
      by_cases hy0 : y = 0
      · subst hy0; rw [hbwd0]; exact ⟨ha, hb⟩
      · obtain ⟨n, hn, _⟩ := existsUnique_rPiece hy0
        have hylt : |(y : ℝ)| < u (m + 1) := by
          have h1 : -(δ : ℝ) < (y : ℝ) := by exact_mod_cast hy.1
          have h2 : (y : ℝ) < (δ : ℝ) := by exact_mod_cast hy.2
          exact (abs_lt.2 ⟨h1, h2⟩).trans hδ2
        have hn_ge : m + 1 < n / 2 := by
          by_contra hle
          push Not at hle
          have hyu : u (n / 2) < |(y : ℝ)| := by
            unfold rPiece at hn
            split_ifs at hn
            · rw [abs_of_pos (rPiecePos_gt_zero hn)]; exact rPiecePos_u_lt hn
            · rw [abs_of_neg (rPieceNeg_lt_zero hn)]; linarith [rPieceNeg_lt_neg_u hn]
          linarith [u_strictAnti.antitone hle]
        have hmem : bwd y ∈ qPiece n := by
          rw [hbwd_piece n y hn]; exact ((pieceHomeo n).symm ⟨y, hn⟩).property
        have hlt : ((bwd y).val : ℝ) < u m := by
          cases n with
          | zero => omega
          | succ j =>
            have hmj : m ≤ j := by omega
            exact hmem.2.trans_le (u_strictAnti.antitone hmj)
        exact ⟨lt_of_lt_of_le ha (bwd y).property.1, by exact_mod_cast hlt.trans hm⟩
    · obtain ⟨n, hn, _⟩ := existsUnique_rPiece hr
      have hcomp : ContinuousAt (fun y : rPiece n ↦ ((pieceHomeo n).symm y).val) ⟨r, hn⟩ :=
        (continuous_subtypeVal.comp (pieceHomeo n).symm.continuous).continuousAt
      have hopen : IsOpenEmbedding (Subtype.val : rPiece n → ℚ) :=
        (isOpen_rPiece n).isOpenEmbedding_subtypeVal
      have hcont_at : ContinuousAt (bwd ∘ (Subtype.val : rPiece n → ℚ)) ⟨r, hn⟩ := by
        refine hcomp.congr ?_
        filter_upwards with y
        exact (hbwd_piece n y.val y.property).symm
      exact hopen.continuousAt_iff.1 hcont_at
  exact ⟨⟨fwd, bwd, hleft, hright⟩, hcont_fwd, hcont_bwd⟩

/-- Clopen initial segment of `LongRationalRay` bounded by the irrational cut `(α, u 0)`. -/
private def cut (α : OmegaOne) : Set LongRationalRay :=
  {p | (ofLex p).1 < α ∨ ((ofLex p).1 = α ∧ ((ofLex p).2.val : ℝ) < u 0)}

private lemma cut_isLowerSet (α : OmegaOne) : IsLowerSet (cut α) := by
  intro p q hqp hp
  obtain ⟨⟨β, r⟩, rfl⟩ := toLex.surjective p
  obtain ⟨⟨γ, s⟩, rfl⟩ := toLex.surjective q
  rcases toLex_le_toLex.1 hqp with hγβ | ⟨rfl, hsr⟩
  · rcases hp with hβα | ⟨rfl, _⟩
    · exact Or.inl (hγβ.trans hβα)
    · exact Or.inl hγβ
  · rcases hp with hβα | ⟨rfl, hr⟩
    · exact Or.inl hβα
    · exact Or.inr ⟨rfl, lt_of_le_of_lt (by exact_mod_cast hsr) hr⟩

private lemma cut_ordConnected (α : OmegaOne) : (cut α).OrdConnected :=
  ⟨fun _ _ _ hb _ hc ↦ cut_isLowerSet α hc.2 hb⟩

private lemma isOpen_cut (α : OmegaOne) : IsOpen (cut α) := by
  rw [isOpen_iff_mem_nhds]
  intro p hp
  obtain ⟨⟨β, r⟩, rfl⟩ := toLex.surjective p
  rcases hp with hβα | ⟨rfl, hr⟩
  · refine mem_of_superset (Iio_mem_nhds (toLex_lt_toLex.2 (Or.inl hβα) :
      toLex (β, r) < toLex (α, qIcoZero))) fun z hz ↦ ?_
    obtain ⟨⟨γ, s⟩, rfl⟩ := toLex.surjective z
    rcases toLex_lt_toLex.1 hz with hγα | ⟨rfl, hs⟩
    · exact Or.inl hγα
    · exact absurd hs (not_lt.2 (qIcoZero_le s))
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn hr
    have hq0 : (0 : ℚ) ≤ q := r.property.1.trans (by exact_mod_cast h1.le)
    have hq1 : q < 1 := by exact_mod_cast h2.trans (u_lt_one 0)
    let p' : LongRationalRay := toLex (β, ⟨q, hq0, hq1⟩)
    have hp' : p' ∈ cut β := Or.inr ⟨rfl, h2⟩
    refine mem_of_superset (Iio_mem_nhds (toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩) :
      toLex (β, r) < p')) fun z hz ↦ cut_isLowerSet β hz.le hp'

private lemma isClosed_cut (α : OmegaOne) : IsClosed (cut α) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro p hp
  obtain ⟨⟨β, r⟩, rfl⟩ := toLex.surjective p
  have hnot : ¬ (β < α) ∧ (β = α → ¬ ((r.val : ℝ) < u 0)) := by
    simpa only [not_lt, cut, mem_compl_iff, mem_ofPred_eq, ofLex_toLex, not_or, not_and] using hp
  rcases lt_or_eq_of_le (not_lt.1 hnot.1) with hαβ | rfl
  · let q34 : Ico (0 : ℚ) 1 := ⟨3 / 4, by norm_num, by norm_num⟩
    refine mem_of_superset (Ioi_mem_nhds (toLex_lt_toLex.2 (Or.inl hαβ) :
      toLex (α, q34) < toLex (β, r))) fun z hz hzc ↦ ?_
    obtain ⟨⟨γ, s⟩, rfl⟩ := toLex.surjective z
    rcases toLex_lt_toLex.1 hz with hαγ | ⟨rfl, h34s⟩
    · rcases hzc with hγα | ⟨rfl, _⟩
      · exact lt_asymm hαγ hγα
      · exact lt_irrefl _ hαγ
    · rcases hzc with hlt | ⟨_, hsu⟩
      · exact lt_irrefl _ hlt
      · have h34s' : (3 / 4 : ℝ) < (s.val : ℝ) := by
          have hq : ((3 / 4 : ℚ) : ℝ) < (s.val : ℝ) := by
            exact_mod_cast (show (3 / 4 : ℚ) < s.val from h34s)
          norm_num at hq
          exact hq
        have hsu' : (s.val : ℝ) < u 0 := hsu
        linarith [u_zero_lt_three_quarters]
  · have hru : u 0 < (r.val : ℝ) :=
      lt_of_le_of_ne (not_lt.1 (hnot.2 rfl)) (rat_ne_u r.val 0).symm
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn hru
    have hq0 : (0 : ℚ) ≤ q := by exact_mod_cast (u_pos 0).le.trans h1.le
    have hq1 : q < 1 := (by exact_mod_cast h2 : q < r.val).trans r.property.2
    let p' : LongRationalRay := toLex (α, ⟨q, hq0, hq1⟩)
    refine mem_of_superset (Ioi_mem_nhds (toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h2⟩) :
      p' < toLex (α, r))) fun z hz hzc ↦ ?_
    have hp'c : p' ∈ cut α := cut_isLowerSet α hz.le hzc
    rcases hp'c with hlt | ⟨_, hqlt⟩
    · exact lt_irrefl _ hlt
    · exact lt_asymm h1 hqlt

private lemma isClopen_cut (α : OmegaOne) : IsClopen (cut α) :=
  ⟨isClosed_cut α, isOpen_cut α⟩

private lemma bot_mem_cut (α : OmegaOne) : (⊥ : LongRationalRay) ∈ cut α := by
  by_cases h : (⊥ : OmegaOne) < α
  · exact Or.inl h
  · have hα : α = ⊥ := le_antisymm (not_lt.1 h) bot_le
    subst hα
    refine Or.inr ⟨rfl, ?_⟩
    have h0 : ((ofLex (⊥ : LongRationalRay)).2.val : ℝ) = 0 := by
      change ((0 : ℚ) : ℝ) = 0
      norm_num
    rw [h0]
    exact u_pos 0

private def cutPos (α : OmegaOne) : Set (cut α) := {p | p.val ≠ ⊥}
private def qIcoPos : Set (Ico (0 : ℚ) 1) := {q | q ≠ qIcoZero}

private lemma countable_cutPos (α : OmegaOne) : Countable (cutPos α) := by
  have hsub : cut α ⊆ Iio (toLex (Order.succ α, qIcoZero)) := by
    intro p hp
    obtain ⟨⟨β, r⟩, rfl⟩ := toLex.surjective p
    rcases hp with hβα | ⟨rfl, _⟩
    · exact toLex_lt_toLex.2 (Or.inl (hβα.trans (Order.lt_succ α)))
    · exact toLex_lt_toLex.2 (Or.inl (Order.lt_succ β))
  have : Countable (cut α) := ((countable_Iio _).mono hsub).to_subtype
  infer_instance

private lemma nonempty_cutPos (α : OmegaOne) : Nonempty (cutPos α) := by
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn (u_pos 0)
  have hq0 : (0 : ℚ) ≤ q := by exact_mod_cast h1.le
  have hq1 : q < 1 := by exact_mod_cast h2.trans (u_lt_one 0)
  let p : LongRationalRay := toLex (⊥, ⟨q, hq0, hq1⟩)
  have hp : p ∈ cut α := by
    by_cases h : (⊥ : OmegaOne) < α
    · exact Or.inl h
    · have hα : α = ⊥ := le_antisymm (not_lt.1 h) bot_le
      subst hα; exact Or.inr ⟨rfl, h2⟩
  have hne : p ≠ ⊥ := ne_of_gt (toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩))
  exact ⟨⟨⟨p, hp⟩, hne⟩⟩

private lemma nonempty_qIcoPos : Nonempty qIcoPos :=
  ⟨⟨qIcoHalf, ne_of_gt (show (0 : ℚ) < 1 / 2 by norm_num)⟩⟩

private lemma denselyOrdered_cutPos (α : OmegaOne) : DenselyOrdered (cutPos α) := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨⟨β, r⟩, ha⟩ := toLex.surjective a.val.val
  obtain ⟨⟨γ, s⟩, hb⟩ := toLex.surjective b.val.val
  have hlt : toLex (β, r) < toLex (γ, s) := by simpa only [ha, hb, Subtype.coe_lt_coe] using hab
  rcases toLex_lt_toLex.1 hlt with hβγ | ⟨rfl, hrs⟩
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show (r.val : ℝ) < 1 by exact_mod_cast r.property.2)
    let c : LongRationalRay := toLex (β, ⟨q, r.property.1.trans (by exact_mod_cast h1.le),
      by exact_mod_cast h2⟩)
    have hlt1 : a.val.val < c := by
      rw [← ha]; exact toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩)
    have hlt2 : c < b.val.val := by
      rw [← hb]; exact toLex_lt_toLex.2 (Or.inl hβγ)
    have hc : c ∈ cut α := cut_isLowerSet α hlt2.le b.val.property
    exact ⟨⟨⟨c, hc⟩, ne_of_gt (lt_of_le_of_lt bot_le hlt1)⟩, hlt1, hlt2⟩
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn
      (show (r.val : ℝ) < (s.val : ℝ) by exact_mod_cast hrs)
    let c : LongRationalRay := toLex (β, ⟨q, r.property.1.trans (by exact_mod_cast h1.le),
      (by exact_mod_cast h2 : q < s.val).trans s.property.2⟩)
    have hlt1 : a.val.val < c := by
      rw [← ha]; exact toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩)
    have hlt2 : c < b.val.val := by
      rw [← hb]; exact toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h2⟩)
    have hc : c ∈ cut α := cut_isLowerSet α hlt2.le b.val.property
    exact ⟨⟨⟨c, hc⟩, ne_of_gt (lt_of_le_of_lt bot_le hlt1)⟩, hlt1, hlt2⟩

private lemma denselyOrdered_qIcoPos : DenselyOrdered qIcoPos := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn
    (show (a.val.val : ℝ) < (b.val.val : ℝ) by exact_mod_cast hab)
  let c : Ico (0 : ℚ) 1 := ⟨q, a.val.property.1.trans (by exact_mod_cast h1.le),
    (by exact_mod_cast h2 : q < b.val.val).trans b.val.property.2⟩
  have hc : c ≠ qIcoZero := ne_of_gt (lt_of_le_of_lt a.val.property.1 (by exact_mod_cast h1))
  exact ⟨⟨c, hc⟩, by exact_mod_cast h1, by exact_mod_cast h2⟩

private lemma noMinOrder_cutPos (α : OmegaOne) : NoMinOrder (cutPos α) := by
  refine ⟨fun a ↦ ?_⟩
  have hgt : (⊥ : LongRationalRay) < a.val.val := lt_of_le_of_ne bot_le a.property.symm
  obtain ⟨⟨β, r⟩, ha⟩ := toLex.surjective a.val.val
  rw [← ha] at hgt
  rcases toLex_lt_toLex.1 hgt with hβ | ⟨hβ, hr⟩
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn (u_pos 0)
    let c : LongRationalRay := toLex (⊥, ⟨q, by exact_mod_cast h1.le,
      by exact_mod_cast h2.trans (u_lt_one 0)⟩)
    have hlt : c < a.val.val := by rw [← ha]; exact toLex_lt_toLex.2 (Or.inl hβ)
    have hc : c ∈ cut α := cut_isLowerSet α hlt.le a.val.property
    exact ⟨⟨⟨c, hc⟩, ne_of_gt (toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩))⟩, hlt⟩
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show (0 : ℝ) < (r.val : ℝ) by exact_mod_cast hr)
    let c : LongRationalRay := toLex (⊥, ⟨q, by exact_mod_cast h1.le,
      (by exact_mod_cast h2 : q < r.val).trans r.property.2⟩)
    have hlt : c < a.val.val := by
      rw [← ha]
      have hβ' : (⊥ : OmegaOne) = β := hβ
      rw [← hβ']
      exact toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h2⟩)
    have hc : c ∈ cut α := cut_isLowerSet α hlt.le a.val.property
    exact ⟨⟨⟨c, hc⟩, ne_of_gt (toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩))⟩, hlt⟩

private lemma noMaxOrder_cutPos (α : OmegaOne) : NoMaxOrder (cutPos α) := by
  refine ⟨fun a ↦ ?_⟩
  obtain ⟨⟨β, r⟩, ha⟩ := toLex.surjective a.val.val
  have hmem : toLex (β, r) ∈ cut α := ha ▸ a.val.property
  rcases hmem with hβα | ⟨rfl, hr⟩
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show (r.val : ℝ) < 1 by exact_mod_cast r.property.2)
    let c : LongRationalRay := toLex (β, ⟨q, r.property.1.trans (by exact_mod_cast h1.le),
      by exact_mod_cast h2⟩)
    have hlt : a.val.val < c := by
      rw [← ha]; exact toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩)
    exact ⟨⟨⟨c, Or.inl hβα⟩, ne_of_gt (lt_of_le_of_lt bot_le hlt)⟩, hlt⟩
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn hr
    let c : LongRationalRay := toLex (β, ⟨q, r.property.1.trans (by exact_mod_cast h1.le),
      by exact_mod_cast h2.trans (u_lt_one 0)⟩)
    have hlt : a.val.val < c := by
      rw [← ha]; exact toLex_lt_toLex.2 (Or.inr ⟨rfl, by exact_mod_cast h1⟩)
    exact ⟨⟨⟨c, Or.inr ⟨rfl, h2⟩⟩, ne_of_gt (lt_of_le_of_lt bot_le hlt)⟩, hlt⟩

private lemma noMinOrder_qIcoPos : NoMinOrder qIcoPos := by
  refine ⟨fun a ↦ ?_⟩
  have hpos : (0 : ℝ) < (a.val.val : ℝ) := by
    have : (0 : ℚ) < a.val.val :=
      lt_of_le_of_ne a.val.property.1 (fun h ↦ a.property (Subtype.ext h.symm))
    exact_mod_cast this
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn hpos
  exact ⟨⟨⟨q, by exact_mod_cast h1.le,
    (by exact_mod_cast h2 : q < a.val.val).trans a.val.property.2⟩,
    ne_of_gt (by exact_mod_cast h1)⟩, by exact_mod_cast h2⟩

private lemma noMaxOrder_qIcoPos : NoMaxOrder qIcoPos := by
  refine ⟨fun a ↦ ?_⟩
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn
    (show (a.val.val : ℝ) < 1 by exact_mod_cast a.val.property.2)
  exact ⟨⟨⟨q, a.val.property.1.trans (by exact_mod_cast h1.le), by exact_mod_cast h2⟩,
    ne_of_gt (lt_of_le_of_lt a.val.property.1 (by exact_mod_cast h1))⟩, by exact_mod_cast h1⟩

/-- `cut α` is order-isomorphic to `[0, 1) ∩ ℚ`. -/
private def cutOrderIso (α : OmegaOne) : cut α ≃o Ico (0 : ℚ) 1 := by
  haveI : Countable (cutPos α) := countable_cutPos α
  haveI : Nonempty (cutPos α) := nonempty_cutPos α
  haveI : Nonempty qIcoPos := nonempty_qIcoPos
  haveI : DenselyOrdered (cutPos α) := denselyOrdered_cutPos α
  haveI : DenselyOrdered qIcoPos := denselyOrdered_qIcoPos
  haveI : NoMinOrder (cutPos α) := noMinOrder_cutPos α
  haveI : NoMaxOrder (cutPos α) := noMaxOrder_cutPos α
  haveI : NoMinOrder qIcoPos := noMinOrder_qIcoPos
  haveI : NoMaxOrder qIcoPos := noMaxOrder_qIcoPos
  let e : cutPos α ≃o qIcoPos := (Order.iso_of_countable_dense (cutPos α) qIcoPos).some
  let toFun : cut α → Ico (0 : ℚ) 1 := fun p ↦
    if h : p.val = ⊥ then qIcoZero else (e ⟨p, h⟩).val
  let invFun : Ico (0 : ℚ) 1 → cut α := fun q ↦
    if h : q = qIcoZero then ⟨⊥, bot_mem_cut α⟩ else (e.symm ⟨q, h⟩).val
  have hleft : LeftInverse invFun toFun := fun p ↦ by
    by_cases hp : p.val = ⊥
    · simp only [toFun, invFun, dite_eq_left hp, dite_eq_left rfl]; exact Subtype.ext hp.symm
    · simp only [toFun, dite_eq_right hp]
      have hne : (e ⟨p, hp⟩).val ≠ qIcoZero := (e ⟨p, hp⟩).property
      simp only [invFun, dite_eq_right hne]
      exact congrArg Subtype.val (e.symm_apply_apply ⟨p, hp⟩)
  have hright : RightInverse invFun toFun := fun q ↦ by
    by_cases hq : q = qIcoZero
    · simp only [hq, ↓reduceDIte, toFun, invFun]
    · simp only [invFun, dite_eq_right hq]
      have hne : (e.symm ⟨q, hq⟩).val.val ≠ ⊥ := (e.symm ⟨q, hq⟩).property
      simp only [toFun, dite_eq_right hne]
      exact congrArg Subtype.val (e.apply_symm_apply ⟨q, hq⟩)
  refine ⟨⟨toFun, invFun, hleft, hright⟩, fun {p₁ p₂} ↦ ?_⟩
  by_cases h1 : p₁.val = ⊥ <;> by_cases h2 : p₂.val = ⊥
  · have h12 : p₁ = p₂ := Subtype.ext (h1.trans h2.symm)
    subst h12
    simp only [Equiv.coe_fn_mk, Std.le_refl]
  · have hle1 : toFun p₁ ≤ toFun p₂ := by
      simp only [toFun, dite_eq_left h1]
      exact qIcoZero_le _
    have hle2 : p₁ ≤ p₂ := by
      change p₁.val ≤ p₂.val
      rw [h1]; exact bot_le
    exact iff_of_true hle1 hle2
  · have hnot1 : ¬ toFun p₁ ≤ toFun p₂ := by
      simp only [toFun, dite_eq_right h1, dite_eq_left h2]
      exact not_le.2 (lt_of_le_of_ne (qIcoZero_le _) (Ne.symm (e ⟨p₁, h1⟩).property))
    have hnot2 : ¬ p₁ ≤ p₂ := by
      intro hle
      exact h1 (le_antisymm (by simpa [h2] using (show p₁.val ≤ p₂.val from hle)) bot_le)
    exact iff_of_false hnot1 hnot2
  · change toFun p₁ ≤ toFun p₂ ↔ p₁ ≤ p₂
    have hf1 : toFun p₁ = (e ⟨p₁, h1⟩).val := dite_eq_right h1
    have hf2 : toFun p₂ = (e ⟨p₂, h2⟩).val := dite_eq_right h2
    rw [hf1, hf2]
    exact e.le_iff_le

/-- `cut α` is homeomorphic to `ℚ`. -/
private def cutHomeoRat (α : OmegaOne) : cut α ≃ₜ ℚ :=
  haveI : (cut α).OrdConnected := cut_ordConnected α
  (cutOrderIso α).toHomeomorph.trans qIcoHomeoRat

/-- Extend a homeomorphism of a clopen set by the identity outside. -/
private def extendClopenHomeo {X : Type*} [TopologicalSpace X] {U : Set X} (hU : IsClopen U)
    (e : U ≃ₜ U) : X ≃ₜ X := by
  classical
  let f : X → X := fun x ↦ if h : x ∈ U then (e ⟨x, h⟩).val else x
  let g : X → X := fun x ↦ if h : x ∈ U then (e.symm ⟨x, h⟩).val else x
  have hleft : LeftInverse g f := fun x ↦ by
    by_cases hx : x ∈ U
    · simp [f, g, hx, (e ⟨x, hx⟩).property]
    · simp only [hx, ↓reduceDIte, g, f]
  have hright : RightInverse g f := fun x ↦ by
    by_cases hx : x ∈ U
    · simp [f, g, hx, (e.symm ⟨x, hx⟩).property]
    · simp only [hx, ↓reduceDIte, f, g]
  have hcont : ∀ (h : U ≃ₜ U),
      Continuous (fun x ↦ if hx : x ∈ U then (h ⟨x, hx⟩).val else x) := by
    intro h
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hx : x ∈ U
    · have hopen : IsOpenEmbedding (Subtype.val : U → X) := hU.2.isOpenEmbedding_subtypeVal
      have hc : ContinuousAt ((fun z ↦ if hz : z ∈ U then (h ⟨z, hz⟩).val else z) ∘
          (Subtype.val : U → X)) ⟨x, hx⟩ := by
        refine (continuous_subtypeVal.comp h.continuous).continuousAt.congr ?_
        filter_upwards with z
        simp only [comp_apply, z.property, ↓reduceDIte, Subtype.coe_eta]
      exact hopen.continuousAt_iff.1 hc
    · refine continuousAt_id.congr ?_
      filter_upwards [hU.1.isOpen_compl.mem_nhds hx] with z hz
      simp only [id_eq, dite_eq_right (show z ∉ U from hz)]
  exact ⟨⟨f, g, hleft, hright⟩, hcont e, hcont e.symm⟩

private lemma extendClopenHomeo_apply_of_mem {X : Type*} [TopologicalSpace X] {U : Set X}
    (hU : IsClopen U) (e : U ≃ₜ U) {x : X} (hx : x ∈ U) :
    extendClopenHomeo hU e x = (e ⟨x, hx⟩).val :=
  dite_eq_left hx

/-- The long rational ray is homogeneous. -/
instance instHomogeneousSpace : HomogeneousSpace LongRationalRay := by
  refine ⟨fun x y ↦ ?_⟩
  let α : OmegaOne := Order.succ (max (ofLex x).1 (ofLex y).1)
  have hx : x ∈ cut α := Or.inl (lt_of_le_of_lt (le_max_left _ _) (Order.lt_succ _))
  have hy : y ∈ cut α := Or.inl (lt_of_le_of_lt (le_max_right _ _) (Order.lt_succ _))
  let φ := cutHomeoRat α
  let trans : ℚ ≃ₜ ℚ := Homeomorph.addRight (φ ⟨y, hy⟩ - φ ⟨x, hx⟩)
  let e : cut α ≃ₜ cut α := (φ.trans trans).trans φ.symm
  refine ⟨extendClopenHomeo (isClopen_cut α) e, ?_⟩
  rw [extendClopenHomeo_apply_of_mem (isClopen_cut α) e hx]
  have h1 : φ ⟨x, hx⟩ + (φ ⟨y, hy⟩ - φ ⟨x, hx⟩) = φ ⟨y, hy⟩ := by ring
  change (φ.symm (φ ⟨x, hx⟩ + (φ ⟨y, hy⟩ - φ ⟨x, hx⟩))).val = y
  rw [h1, φ.symm_apply_apply]

end Homogeneity

end LongRationalRay

end TopologyByExample
