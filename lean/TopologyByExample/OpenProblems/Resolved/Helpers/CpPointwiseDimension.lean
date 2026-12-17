/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Order.ProjIcc
public import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.Normed.Order.Lattice
import Mathlib.Analysis.Normed.Ring.Basic

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.CpPointwiseDimension`

Consolidated from 3 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CpPointwiseDimension/CompactLabels.lean
section _Consolidated_001

/-!
# Closed coordinate relations on compact models

A continuous threshold function turns each output reading into a number in the unit interval. A
separating input switch forces incompatible endpoint readings if two input points have the same
label over one output.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Function Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.CompactLabels0015

variable {K L J : Type} [TopologicalSpace K] [TopologicalSpace L]

/-- Each test is a continuous switch on the input compactification and a normalized
output reading on the output compactification. A switch near zero forces a low reading
and a switch near one forces a high reading. -/
def graph (s : J → C(K, I)) (v : J → C(L, I)) (δ : ℝ) : Set (L × K) :=
  {p | ∀ i, (((s i p.2 : ℝ) < δ → v i p.1 = 0) ∧
    (1 - (s i p.2 : ℝ) < δ → v i p.1 = 1))}

/-- The relation of all switch tests with fixed margin is closed. -/
theorem closed_graph (s : J → C(K, I)) (v : J → C(L, I)) (δ : ℝ) :
    IsClosed (graph s v δ) := by
  have eq : graph s v δ = ⋂ i : J,
      ({p : L × K | δ ≤ (s i p.2 : ℝ)} ∪ {p | v i p.1 = 0}) ∩
      ({p : L × K | δ ≤ 1 - (s i p.2 : ℝ)} ∪ {p | v i p.1 = 1}) := by
    ext p
    simp only [graph, mem_ofPred_eq, mem_iInter, mem_inter_iff, mem_union, ← not_lt,
      or_iff_not_imp_left, not_not]
  rw [eq]
  apply isClosed_iInter
  intro i
  have hs := continuous_subtypeVal.comp ((s i).continuous.comp (continuous_snd (X := L)))
  have hv := (v i).continuous.comp (continuous_fst (Y := K))
  exact ((isClosed_le continuous_const hs).union (isClosed_eq hv continuous_const)).inter
    ((isClosed_le continuous_const (continuous_const.sub hs)).union
        (isClosed_eq hv continuous_const))

/-- A separating switch precludes two inputs with the same labelled output. -/
theorem unique (s : J → C(K, I)) (v : J → C(L, I)) {δ : ℝ} (pos : 0 < δ)
    (sep : ∀ x x' : K, x ≠ x' → ∃ i, s i x = 0 ∧ s i x' = 1)
    {y : L} {x x' : K} (h : (y, x) ∈ graph s v δ) (h' : (y, x') ∈ graph s v δ) : x = x' := by
  by_contra hn
  obtain ⟨i, lo, hi⟩ := sep _ _ hn
  have hl := (h i).1 (by simp [lo, pos])
  have hh := (h' i).2 (by simp [hi, pos])
  exact zero_ne_one (hl.symm.trans hh)

/-- Clip a real reading to the unit interval after rescaling two rational thresholds. -/
noncomputable def clip (a b : ℚ) (r : ℝ) : I :=
  Set.projIcc 0 1 zero_le_one ((r - a) / (b - a))

/-- Clipping is continuous in the reading. -/
theorem cclip (a b : ℚ) : Continuous (clip a b) :=
  continuous_projIcc.comp ((continuous_id.sub continuous_const).div_const _)

/-- Readings below the lower threshold give zero. -/
theorem clip_left {a b : ℚ} (hab : a < b) {r : ℝ} (h : r ≤ a) : clip a b r = 0 := by
  apply Subtype.ext
  change max 0 (min 1 _) = (0 : ℝ)
  have d : 0 < (b : ℝ) - a := sub_pos.mpr (by exact_mod_cast hab)
  exact max_eq_left ((min_le_right ..).trans
      (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h) d.le))

/-- Readings above the upper threshold give one. -/
theorem clip_right {a b : ℚ} (hab : a < b) {r : ℝ} (h : (b : ℝ) ≤ r) : clip a b r = 1 := by
  apply Subtype.ext
  change max 0 (min 1 _) = (1 : ℝ)
  have d : 0 < (b : ℝ) - a := sub_pos.mpr (by exact_mod_cast hab)
  rw [min_eq_left, max_eq_right zero_le_one]
  exact (le_div_iff₀ d).mpr (by linarith)

/-- Countably many threshold switches separate every ordered pair in a space
whose real - valued coordinates separate points. -/
noncomputable def switch {C : Type} (f : C → ContinuousMap K ℝ)
    (j : C × Bool × ℚ × ℚ) : ContinuousMap K I :=
  let t := if j.2.1 then -f j.1 else f j.1
  ⟨fun x ↦ clip j.2.2.1 j.2.2.2 (t x), (cclip ..).comp t.continuous⟩

/-- Coordinate threshold switches distinguish any two ordered points. -/
theorem switches_separate {C : Type} (f : C → ContinuousMap K ℝ)
    (sep : ∀ x y : K, x ≠ y → ∃ i, f i x ≠ f i y) (x y : K) (hne : x ≠ y) :
    ∃ j, switch f j x = 0 ∧ switch f j y = 1 := by
  obtain ⟨i, hi⟩ := sep _ _ hne
  have h : ∃ d : Bool, (if d then -(f i x) else f i x) < (if d then -(f i y) else f i y) := by
    rcases lt_or_gt_of_ne hi with h|h
    · exact ⟨false, h⟩
    · exact ⟨true, neg_lt_neg h⟩
  obtain ⟨d, hd⟩ := h
  obtain ⟨a, hxa, hay⟩ := exists_rat_btwn hd
  obtain ⟨b, hab, hby⟩ := exists_rat_btwn hay
  have hab' : a < b := by exact_mod_cast hab
  refine ⟨(i, d, a, b), ?_, ?_⟩
  · apply clip_left hab'
    cases d <;> exact hxa.le
  · apply clip_right hab'
    cases d <;> exact hby.le

end TopologyByExample.OpenProblems.Solutions.CompactLabels0015

end
end _Consolidated_001

-- Source: CpPointwiseDimension/FiniteLabels.lean
section _Consolidated_002

/-!
# Labelling necessary coordinates in a countable test family

Choose a finite control of minimum size. For each coordinate removed from it, choose a violating
test and a second test that restores only the value at that coordinate. Blending the two tests
preserves both sets of constraints away from the coordinate. A rational interval of switch
values then suffices to distinguish the two output regimes.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.CompactLabels0015
variable {Z X J K : Type} [TopologicalSpace K]

/-- A finite set on which a neighborhood of the center controls the output. -/
def Ctrl (p : Z → X → ℝ) (o : Z → ℝ) (z : Z) (r : ℝ) (S : Finset X) :=
  ∀ f : Z, (∀ x ∈ S, dist (p f x) (p z x) < r) → |o f| ≤ 1

/-- Each output reading varies continuously for the topology of finite input tests. -/
def Tubes (p : Z → X → ℝ) (o : Z → ℝ) :=
  ∀ w : Z, ∀ ε : ℝ, 0 < ε → ∃ T : Finset X, ∃ d : ℝ, 0 < d ∧
    ∀ f, (∀ t ∈ T, dist (p f t) (p w t) < d) → dist (o f) (o w) < ε

/-- Modify one coordinate of w to take the value of z without changing the other finitely
many coordinates. Only existence in the chosen countable family is required. -/
def Edit (p : Z → X → ℝ) :=
  ∀ z w : Z, ∀ x : X, ∀ T : Finset X, ∃ u : Z, p u x = p z x ∧
    ∀ t ∈ T, t ≠ x → p u t = p w t

/-- A minimum control has individually labelled coordinates. -/
theorem label_controls (p : Z → X → ℝ) (o : Z → ℝ) (tube : Tubes p o)
    (z : Z) (hz : o z = 0) (edit : Edit p) (ι : X → K) (s : J → C(K, I))
    (m : Z → Z → J → Z)
    (hm : ∀ u v j x, p (m u v j) x =
      (1 - (s j (ι x)).val) * p u x + (s j (ι x)).val * p v x) :
    ∃ k : ℕ, ∃ S : Finset X, Ctrl p o z (1 / ((k : ℝ) + 1)) S ∧
      ∀ x ∈ S, ∃ (u v : Z) (δ b : ℚ), 0 < δ ∧ 1 < b ∧ ∀ j,
        (((s j (ι x)).val < δ → clip 1 b |o (m u v j)| = 0) ∧
         (1 - (s j (ι x)).val < δ → clip 1 b |o (m u v j)| = 1)) := by
  classical
  obtain ⟨T, d, hd, hT⟩ := tube z 1 zero_lt_one
  obtain ⟨k, hk⟩ := exists_nat_gt (1 / d)
  let r := 1 / ((k : ℝ) + 1)
  have hr : 0 < r := by dsimp [r]; positivity
  have hrd : r < d := by
    apply (div_lt_iff₀ (by positivity)).mpr
    nlinarith [(div_lt_iff₀ hd).mp hk]
  have ex : ∃ n, ∃ S : Finset X, S.card = n ∧ Ctrl p o z r S := by
    refine ⟨T.card, T, rfl, fun f hf ↦ ?_⟩
    simpa [Real.dist_eq, hz] using (hT f (fun t ht ↦ (hf t ht).trans hrd)).le
  obtain ⟨S, hSc, good⟩ := Nat.find_spec ex
  refine ⟨k, S, good, fun x hx ↦ ?_⟩
  have bad : ¬ Ctrl p o z r (S.erase x) := fun he ↦
    Nat.find_min ex (show (S.erase x).card < Nat.find ex from hSc ▸ Finset.card_erase_lt_of_mem hx)
      ⟨S.erase x, rfl, he⟩
  unfold Ctrl at bad
  push Not at bad
  obtain ⟨w, hw, hval⟩ := bad
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn hval
  obtain ⟨U, e, he, hU⟩ := tube w (|o w| - b) (sub_pos.mpr hb')
  obtain ⟨u, hux, hu⟩ := edit z w x (S ∪ U)
  let D := |p w x - p u x|
  have posD : 0 < D + 1 := by dsimp [D]; positivity
  obtain ⟨δ, hδ, hδ'⟩ := exists_rat_btwn (div_pos (lt_min hr he) posD)
  have δlt := (lt_div_iff₀ posD).mp hδ'
  have hδD : (δ : ℝ) * D < min r e := by linarith
  refine ⟨u, w, δ, b, by exact_mod_cast hδ, by exact_mod_cast hb, fun j ↦ ?_⟩
  let a := (s j (ι x)).val
  have da : dist (p (m u w j) x) (p u x) = a * D := by
    rw [hm, Real.dist_eq]
    dsimp [a, D]
    rw [show (1 - ↑(s j (ι x))) * p u x + ↑(s j (ι x)) * p w x - p u x =
      ↑(s j (ι x)) * (p w x - p u x) by ring, abs_mul, abs_of_nonneg (s j (ι x)).prop.1]
  have db : dist (p (m u w j) x) (p w x) = (1 - a) * D := by
    rw [hm, Real.dist_eq]
    dsimp [a, D]
    rw [show (1 - ↑(s j (ι x))) * p u x + ↑(s j (ι x)) * p w x - p w x =
      (1 - ↑(s j (ι x))) * (p u x - p w x) by ring, abs_mul,
      abs_of_nonneg (sub_nonneg.mpr (s j (ι x)).prop.2), abs_sub_comm]
  have same (t) (ht : t ∈ S ∪ U) (hne : t ≠ x) : p (m u w j) t = p w t := by
    rw [hm, hu t ht hne]; ring
  constructor
  · intro h
    apply clip_left (by exact_mod_cast hb)
    norm_num only [Rat.cast_one]
    apply good
    intro t ht
    by_cases htx : t = x
    · subst t; rw [← hux, da]
      exact ((mul_le_mul_of_nonneg_right h.le (abs_nonneg _)).trans_lt hδD).trans_le
          (min_le_left ..)
    · rw [same _ (Finset.mem_union_left _ ht) htx]
      exact hw t (Finset.mem_erase.mpr ⟨htx, ht⟩)
  · intro h
    apply clip_right (by exact_mod_cast hb)
    have near := hU (m u w j) (fun t ht ↦ by
      by_cases htx : t = x
      · subst t; rw [db]
        exact ((mul_le_mul_of_nonneg_right h.le (abs_nonneg _)).trans_lt hδD).trans_le
            (min_le_right ..)
      · rw [same _ (Finset.mem_union_right _ ht) htx, dist_self]; exact he)
    have absbound := abs_sub_abs_le_abs_sub (o w) (o (m u w j))
    rw [Real.dist_eq, abs_sub_comm] at near
    linarith
end TopologyByExample.OpenProblems.Solutions.CompactLabels0015

end
end _Consolidated_002

-- Source: CpPointwiseDimension/PairedLabels.lean
section _Consolidated_003

/-!
# Matching forward and reverse controls

Pair the labels in the two directions of a continuous section. A finite reverse control must
contain the given output point, since a test taking the value two there can vanish on the rest
of the finite controls. The resulting compactified relations have injective projections in both
directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.CompactLabels0015

/-- Input readings, compact switches, and extensions of the bounded output tests. -/
structure Frame (Z X K J : Type) [TopologicalSpace K] where
  /-- Value of an input test at an actual coordinate. -/
  p : Z → X → ℝ
  /-- Inclusion of actual coordinates in the compact model. -/
  ι : X → K
  /-- Continuous switches on the compact model. -/
  s : J → C(K, I)
  sep : ∀ x x' : K, x ≠ x' → ∃ j, s j x = 0 ∧ s j x' = 1
  /-- Bounded continuous extension of the threshold reading. -/
  valI : Z → ℚ → C(K, I)
  readI : ∀ f b x, valI f b (ι x) = clip 1 b |p f x|
  edit : Edit p
  /-- Pointwise interpolation of two tests using a switch. -/
  blend : Z → Z → J → Z
  valBlend : ∀ u v j x, p (blend u v j) x = (1 - (s j (ι x)).val) * p u x + (s j (ι x)).val * p v x

/-- Two test inputs and two rational thresholds label one coordinate. -/
abbrev LCode (Z : Type) := Z × Z × ℚ × ℚ
variable {A B X Y K L J M : Type} [TopologicalSpace K] [TopologicalSpace L]

/-- The relation determined by a test label and a function-space map. -/
def labelled (P : Frame A X K J) (Q : Frame B Y L M) (H : A → B) (c : LCode A) : Set (L × K) :=
  if 0 < c.2.2.1 then graph P.s (fun j ↦ Q.valI (H (P.blend c.1 c.2.1 j)) c.2.2.2) c.2.2.1 else ∅

/-- The relation of a fixed label is closed. -/
theorem closed_labelled (P : Frame A X K J) (Q : Frame B Y L M) (H : A → B) (c : LCode A) :
    IsClosed (labelled P Q H c) := by
  unfold labelled
  split
  · apply closed_graph
  · exact isClosed_empty

/-- Each fixed label determines at most one input point for a given output point. -/
theorem unique_labelled (P : Frame A X K J) (Q : Frame B Y L M) (H : A → B) (c : LCode A)
    {y : L} {x x' : K} (h : (y, x) ∈ labelled P Q H c) (h' : (y, x') ∈ labelled P Q H c) :
    x = x' := by
  unfold labelled at h h'
  split at h
  · rename_i hp
    simp only [hp, ↓reduceIte] at h'
    exact unique _ _ (by exact_mod_cast hp) P.sep h h'
  · exact h.elim

/-- Necessary coordinates lie on closed labelled relations in the compact models. -/
theorem use_labels (P : Frame A X K J) (Q : Frame B Y L M) (H : A → B) (z : A) (y : Y)
    (hz : Q.p (H z) y = 0) (tube : Tubes P.p (fun f ↦ Q.p (H f) y)) :
    ∃ k : ℕ, ∃ S : Finset X, Ctrl P.p (fun f ↦ Q.p (H f) y) z (1 / ((k : ℝ) + 1)) S ∧
    ∀ x ∈ S, ∃ c : LCode A, (Q.ι y, P.ι x) ∈ labelled P Q H c := by
  obtain ⟨k, S, ctrl, lab⟩ := label_controls _ _ tube z hz P.edit P.ι P.s P.blend P.valBlend
  refine ⟨k, S, ctrl, fun x hx ↦ ?_⟩
  obtain ⟨u, v, δ, b, hd, _, hp⟩ := lab x hx
  refine ⟨(u, v, δ, b), ?_⟩
  simp only [labelled, hd, ↓reduceIte]
  intro j
  rw [Q.readI]
  exact hp j

/-- A code records a forward label, the inverse scaling, and a reverse label
at the same pair of points. -/
def paired (P : Frame A X K J) (Q : Frame B Y L M) (H : A → B) (F : ℕ → B → A)
    (c : LCode A × ℕ × LCode B) : Set (L × K) :=
  labelled P Q H c.1 ∩ Prod.swap ⁻¹' labelled Q P (F c.2.1) c.2.2

/-- An actual output site has a matching actual input site carrying both labels. -/
theorem matching_point (P : Frame A X K J) (Q : Frame B Y L M)
    (H : A → B) (G : B → A) (sec : RightInverse G H)
    (zero : B) (zeroAt : ∀ y, Q.p zero y = 0)
    (F : ℕ → B → A)
    (hF : ∀ k g x, P.p (F k g) x = ((k : ℝ) + 2) * (P.p (G g) x - P.p (G zero) x))
    (th : ∀ y, Tubes P.p (fun f ↦ Q.p (H f) y))
    (tf : ∀ k x, Tubes Q.p (fun g ↦ P.p (F k g) x))
    (bump : ∀ y : Y, ∀ U : Finset Y, y ∉ U →
      ∃ b : B, Q.p b y = 2 ∧ ∀ t ∈ U, Q.p b t = 0) (y : Y) :
    ∃ (c : LCode A × ℕ × LCode B) (x : X),
      (Q.ι y, P.ι x) ∈ paired P Q H F c := by
  classical
  obtain ⟨k, S, ctrl, lab⟩ := use_labels P Q H (G zero) y (by rw [sec, zeroAt]) (th y)
  choose n T rev label using fun x : S ↦
    use_labels Q P (F k) zero x.val (by simp [hF]) (tf k x.val)
  let U := Finset.univ.biUnion T
  have hit : y ∈ U := by
    by_contra miss
    obtain ⟨g, hgy, off⟩ := bump y _ miss
    have bound := ctrl (G g) (fun x hx ↦ by
      let i : S := ⟨x, hx⟩
      have hb := rev i g (fun t ht ↦ by
        rw [off t (Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i, ht⟩), zeroAt, dist_self]
        positivity)
      change |P.p (F k g) x| ≤ 1 at hb
      rw [hF, abs_mul, abs_of_pos (by positivity : 0 < (k : ℝ) + 2)] at hb
      rw [Real.dist_eq, lt_div_iff₀ (by positivity)]
      by_cases h : |P.p (G g) x - P.p (G zero) x| = 0
      · simp [h]
      · have pos := lt_of_le_of_ne (abs_nonneg _) (Ne.symm h)
        change ((k : ℝ) + 2) * |P.p (G g) x - P.p (G zero) x| ≤ 1 at hb
        nlinarith)
    change |Q.p (H (G g)) y| ≤ 1 at bound
    rw [sec, hgy] at bound
    norm_num at bound
  obtain ⟨x, _, hx⟩ := Finset.mem_biUnion.mp hit
  obtain ⟨c, hc⟩ := lab x.val x.prop
  obtain ⟨b, hb⟩ := label x y hx
  exact ⟨(c, k, b), x.val, hc, hb⟩

/-- Paired labels witnessing all actual output sites give a closed family with both
projections injective on each member. -/
theorem matching_of_points (P : Frame A X K J) (Q : Frame B Y L M)
    (H : A → B) (F : ℕ → B → A)
    (hits : ∀ y : Y, ∃ c x, (Q.ι y, P.ι x) ∈ paired P Q H F c) :
    ∃ R : (LCode A × ℕ × LCode B) → Set (L × K), (∀ c, IsClosed (R c)) ∧
    (∀ c y x x', (y, x) ∈ R c → (y, x') ∈ R c → x = x') ∧
    (∀ c x y y', (y, x) ∈ R c → (y', x) ∈ R c → y = y') ∧
    (∀ y : Y, ∃ c x, (Q.ι y, x) ∈ R c) := by
  refine ⟨paired P Q H F, fun _ ↦ (closed_labelled ..).inter ((closed_labelled ..).preimage
    (continuous_snd.prodMk continuous_fst)), fun c _ _ _ h h' ↦ unique_labelled _ _ _ c.1 h.1 h'.1,
    fun c _ _ _ h h' ↦ unique_labelled _ _ (F c.2.1) c.2.2 h.2 h'.2, ?_⟩
  intro y
  obtain ⟨c, x, hx⟩ := hits y
  exact ⟨c, P.ι x, hx⟩

/-- Paired controls give closed relations with both projections injective covering actual
output points. -/
theorem matching (P : Frame A X K J) (Q : Frame B Y L M)
    (H : A → B) (G : B → A) (sec : RightInverse G H)
    (zero : B) (zeroAt : ∀ y, Q.p zero y = 0)
    (F : ℕ → B → A)
    (hF : ∀ k g x, P.p (F k g) x = ((k : ℝ) + 2) * (P.p (G g) x - P.p (G zero) x))
    (th : ∀ y, Tubes P.p (fun f ↦ Q.p (H f) y))
    (tf : ∀ k x, Tubes Q.p (fun g ↦ P.p (F k g) x))
    (bump : ∀ y : Y, ∀ U : Finset Y, y ∉ U →
      ∃ b : B, Q.p b y = 2 ∧ ∀ t ∈ U, Q.p b t = 0) :
    ∃ R : (LCode A × ℕ × LCode B) → Set (L × K), (∀ c, IsClosed (R c)) ∧
    (∀ c y x x', (y, x) ∈ R c → (y, x') ∈ R c → x = x') ∧
    (∀ c x y y', (y, x) ∈ R c → (y', x) ∈ R c → y = y') ∧
    (∀ y : Y, ∃ c x, (Q.ι y, x) ∈ R c) := by
  exact matching_of_points P Q H F (matching_point P Q H G sec zero zeroAt F hF th tf bump)
end TopologyByExample.OpenProblems.Solutions.CompactLabels0015

end
end _Consolidated_003
