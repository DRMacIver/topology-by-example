/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Combinatorics.SimpleGraph.Metric
public import Mathlib.Data.Nat.Size
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import Lean.Exception
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Slices.FiniteT0.PromotedCorePart02`

Consolidated from 13 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0FastPairs
section _Consolidated_001

/-!
# Combining finite space witnesses of different sizes

A connected summand larger than the entire other summand must be invariant.
In this case the homeomorphism group is a direct product. Even without invariance,
noncommuting maps on one side and fixed-point-free maps on both sides still give
counterexamples on the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.FastSum

open FiniteT0 Sum Topology HomeoGroups Set

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

theorem invariant_of_no_retract [PreconnectedSpace X]
    (hn : ∀ i : C(X, Y), ∀ r : C(Y, X), ¬ Function.LeftInverse r i)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range inl = range inl := by
  have keep (f : (X ⊕ Y) ≃ₜ (X ⊕ Y)) (x : X) : f (inl x) ∈ range inl := by
    cases he : f (inl x) with
    | inl z => exact ⟨z, rfl⟩
    | inr y =>
      have hm := mem_of_isClopen_of_preconnected isClopen_range_inr
        (f.continuous.comp continuous_inl) (y₀ := x) ⟨y, he.symm⟩
      choose g hg using hm
      let i : C(X, Y) :=
        ⟨g, IsEmbedding.inr.continuous_iff.mpr (by
          rw [show inr ∘ g = f ∘ inl from funext hg]
          exact f.continuous.comp continuous_inl)⟩
      let r : C(Y, X) := ⟨Sum.elim id (fun _ ↦ x) ∘ f.symm ∘ inr,
        (continuous_id.sumElim continuous_const).comp (f.symm.continuous.comp continuous_inr)⟩
      apply (hn i r ?_).elim
      intro z
      change Sum.elim id (fun _ ↦ x) (f.symm (inr (g z))) = z
      rw [hg, Function.comp_apply, f.symm_apply_apply]
      rfl
  refine Set.Subset.antisymm (Set.image_subset_iff.mpr ?_) ?_
  · rintro _ ⟨x, rfl⟩
    exact keep h x
  · rintro _ ⟨x, rfl⟩
    exact ⟨_, keep h.symm x, h.apply_symm_apply _⟩

theorem invariant_of_larger [Finite Y] [PreconnectedSpace X] (hlt : Nat.card Y < Nat.card X)
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : h '' range inl = range inl :=
  invariant_of_no_retract (fun _ _ hi ↦ hlt.not_ge
    (Nat.card_le_card_of_injective _ hi.injective)) h

private theorem maps_sum
    (h : (∀ f : (X ⊕ Y) ≃ₜ (X ⊕ Y), f '' range inl = range inl) ∨
      (¬ (AbelianHomeomorphismGroup X ∧ AbelianHomeomorphismGroup Y)) ∧
      ¬ (HomeomorphismFixedPointProperty X ∨ HomeomorphismFixedPointProperty Y)) :
    (RigidSpace (X ⊕ Y) ↔ RigidSpace X ∧ RigidSpace Y) ∧
    (AbelianHomeomorphismGroup (X ⊕ Y) ↔
      AbelianHomeomorphismGroup X ∧ AbelianHomeomorphismGroup Y) ∧
    (HomeomorphismFixedPointProperty (X ⊕ Y) ↔
      HomeomorphismFixedPointProperty X ∨ HomeomorphismFixedPointProperty Y) := by
  refine ⟨⟨fun hr ↦ ?_, ?_⟩, ⟨fun _ ↦ sum_abelian_reflects, ?_⟩, ⟨?_, ?_⟩⟩
  · constructor
    · exact ⟨fun f ↦ Homeomorph.ext fun x ↦ inl_injective
        (DFunLike.congr_fun (hr.out (sumMapLeft f)) (inl x))⟩
    · exact ⟨fun f ↦ Homeomorph.ext fun y ↦ inr_injective
        (DFunLike.congr_fun (hr.out (sumMapRight f)) (inr y))⟩
  · rintro ⟨_, _⟩
    exact sum_rigid_of_inv (h.resolve_right fun hn ↦ hn.1
      ⟨rigid_abelianHomeomorphismGroup, rigid_abelianHomeomorphismGroup⟩)
  · rintro ⟨_, _⟩
    exact sum_abelian_of_inv (h.resolve_right fun hn ↦ hn.1 ⟨inferInstance, inferInstance⟩)
  · intro hf
    by_contra hn
    exact sum_not_hfpp_of_both (fun x ↦ hn (.inl x)) (fun y ↦ hn (.inr y)) hf
  · intro hf
    have hi := h.resolve_right fun hn ↦ hn.2 hf
    cases hf with
    | inl _ => exact sum_hfpp_of_left_of_inv hi
    | inr _ => exact sum_hfpp_of_right_of_inv hi

/-- Coordinate formula when the summands are invariant or the map properties
already have counterexamples. The last argument records vanishing of the Euler sum. -/
def pairRow (r s : Slices.Row 32) (z : Bool) : Slices.Row 32 :=
  ![false, false, false, false, false, false, r 6 && s 6, r 7 && s 7, r 8 && s 8,
    r 9 && s 9, r 10 && s 10, r 11 && s 11, r 12 && s 12, false, false, false,
    false, false, false, false, r 20 || s 20, r 21 || s 21, false, r 23 && s 23,
    r 24 && s 24, r 25 && s 25, r 26 && s 26, false, false, r 29 && s 29, r 30 && s 30, z]

private theorem paired_and {P Q : Prop} {a b : Bool} (hp : P ↔ a = true)
    (hq : Q ↔ b = true) : P ∧ Q ↔ (a && b) = true :=
  by simp only [hp, hq, Bool.and_eq_true]

private theorem paired_or {P Q : Prop} {a b : Bool} (hp : P ↔ a = true)
    (hq : Q ↔ b = true) : P ∨ Q ↔ (a || b) = true :=
  by simp only [hp, hq, Bool.or_eq_true]

private theorem row_homotopy {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds X ↔ r i = true) :
    (⟨r 22, r 23, r 24, r 25, r 26, r 27, r 28, r 29, r 30⟩ : HomotopyValues).Agrees X :=
  ⟨h 22, h 23, h 24, h 25, h 26, h 27, h 28, h 29, h 30⟩

private theorem comparable [PartialOrder X] [Topology.IsUpperSet X] {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds X ↔ r i = true) (hd : r 0 = false) :
    ∃ x y : X, x ≤ y ∧ x ≠ y := by
  have hn : ¬ DiscreteTopology X := fun d ↦ Bool.false_ne_true (hd.symm.trans ((h 0).mp d))
  rw [FiniteT0.discreteTopology_iff_le_eq] at hn
  push Not at hn
  exact hn

theorem pair_agrees_of_nonempty [Nonempty Y] [Finite X] [Finite Y] [T0Space X] [T0Space Y]
    [PartialOrder X] [PartialOrder Y] [Topology.IsUpperSet X] [Topology.IsUpperSet Y]
    {r s : Slices.Row 32} {z : Bool}
    (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (k : ∀ i, (coordinate i).holds Y ↔ s i = true)
    (hd : r 0 = false ∧ (s 0 = false ∨ r 4 = false))
    (hm : (∀ f : (X ⊕ Y) ≃ₜ (X ⊕ Y), f '' range inl = range inl) ∨
      ((r 7 && s 7) = false ∧ (r 20 || s 20) = false))
    (he : eulerNumber X + eulerNumber Y = 0 ↔ z = true) :
    ∀ i, (coordinate i).holds (X ⊕ Y) ↔ pairRow r s z i = true := by
  obtain ⟨x, y, hxy, hne⟩ := comparable h hd.1
  obtain ⟨a⟩ := ‹Nonempty Y›
  have : Nonempty X := ⟨x⟩
  have : Nonempty Y := ⟨a⟩
  have nd : ¬ DiscreteTopology (X ⊕ Y) := fun d ↦ hne (inl_injective
    (FiniteT0.discreteTopology_iff_le_eq.mp d _ _ (inl_le_inl_iff.mpr hxy)))
  have na : ¬ AlmostDiscreteSpace (X ⊕ Y) := by
    intro ha
    obtain ⟨p, hn, hp⟩ := almostDiscreteSpace_iff_isMax.mp ha
    cases p with
    | inl q =>
      rcases hd.2 with e | e
      · obtain ⟨u, v, huv, ne⟩ := comparable k e
        exact ne ((isMax_inr_iff.mp (hp (inr u) inr_ne_inl)).eq_of_le huv)
      apply Bool.false_ne_true (e.symm.trans ((h 4).mp ?_))
      exact almostDiscreteSpace_iff_isMax.mpr ⟨q, fun hq ↦ hn (isMax_inl_iff.mpr hq),
        fun u hu ↦ isMax_inl_iff.mp (hp (inl u) (fun e ↦ hu (inl_injective e)))⟩
    | inr _ => exact hne ((isMax_inl_iff.mp (hp (inl x) inl_ne_inr)).eq_of_le hxy)
  have ns : ¬ Subsingleton (X ⊕ Y) := fun hs ↦ inl_ne_inr (hs.elim (inl x) (inr a))
  have nc : ¬ PreconnectedSpace (X ⊕ Y) := not_preconnectedSpace_sum
  have hh := agrees_sum (row_homotopy h) (row_homotopy k)
  have hz : EulerCharacteristicZeroSpace (X ⊕ Y) ↔ z = true := by
    rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber_sum]
    exact he
  obtain ⟨hr, ha, hf⟩ := maps_sum (X := X) (Y := Y) (by
    rcases hm with hi | ⟨hn, hp⟩
    · exact .inl hi
    · exact .inr ⟨fun v ↦ Bool.false_ne_true
        (hn.symm.trans ((paired_and (h 7) (k 7)).mp v)), fun v ↦ Bool.false_ne_true
        (hp.symm.trans ((paired_or (h 20) (k 20)).mp v))⟩)
  intro i
  fin_cases i
  exacts [iff_of_false nd Bool.false_ne_true,
    iff_of_false (fun h ↦ ns (FiniteT0.indiscreteTopology_iff_subsingleton.mp h))
      Bool.false_ne_true,
    iff_of_false (fun h : IsEmpty (X ⊕ Y) ↦ h.false (inl x)) Bool.false_ne_true,
    iff_of_false (fun h : Nat.card (X ⊕ Y) = 1 ↦
      ns (Finite.card_le_one_iff_subsingleton.mp h.le)) Bool.false_ne_true,
    iff_of_false na Bool.false_ne_true,
    iff_of_false (fun h ↦ nd (uniquelyHomogeneousSpace_iff.mp h).1) Bool.false_ne_true,
    hr.trans (paired_and (h 6) (k 6)),
    ha.trans (paired_and (h 7) (k 7)),
    normalSpace_sum_iff.trans (paired_and (h 8) (k 8)),
    completelyNormalSpace_sum_iff.trans (paired_and (h 9) (k 9)),
    semiregularSpace_sum_iff.trans (paired_and (h 10) (k 10)),
    extremallyDisconnected_sum_iff.trans (paired_and (h 11) (k 11)),
    dimAtMostOneSpace_sum_iff.trans (paired_and (h 12) (k 12)),
    iff_of_false nc Bool.false_ne_true,
    iff_of_false (fun h : HereditarilyConnectedSpace (X ⊕ Y) ↦
      nc ⟨h.isPreconnected _⟩) Bool.false_ne_true,
    iff_of_false (fun _ : PreirreducibleSpace (X ⊕ Y) ↦ nc inferInstance) Bool.false_ne_true,
    iff_of_false (fun _ : UltraconnectedSpace (X ⊕ Y) ↦ nc inferInstance) Bool.false_ne_true,
    iff_of_false (fun _ : BiconnectedSpace (X ⊕ Y) ↦ nc inferInstance) Bool.false_ne_true,
    iff_of_false (fun _ : HasDispersionPoint (X ⊕ Y) ↦ nc inferInstance) Bool.false_ne_true,
    iff_of_false not_fixedPointProperty_sum Bool.false_ne_true,
    hf.trans (paired_or (h 20) (k 20)),
    hSpace_sum_iff.trans (paired_or (h 21) (k 21)),
    hh.simplyConnected, hh.aspherical, hh.abelianFundamentalGroup, hh.finiteFundamentalGroup,
    hh.torsionFreeFundamentalGroup, hh.acyclic, hh.rationallyAcyclic, hh.torsionFreeHomology,
    hh.trivialFirstHomology, hz]

theorem pair_agrees [Finite X] [Finite Y] [T0Space X] [T0Space Y]
    [PartialOrder X] [PartialOrder Y] [Topology.IsUpperSet X] [Topology.IsUpperSet Y]
    {r s : Slices.Row 32} {z : Bool}
    (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (k : ∀ i, (coordinate i).holds Y ↔ s i = true)
    (hd : r 0 = false ∧ s 0 = false)
    (hm : (∀ f : (X ⊕ Y) ≃ₜ (X ⊕ Y), f '' range inl = range inl) ∨
      ((r 7 && s 7) = false ∧ (r 20 || s 20) = false))
    (he : eulerNumber X + eulerNumber Y = 0 ↔ z = true) :
    ∀ i, (coordinate i).holds (X ⊕ Y) ↔ pairRow r s z i = true := by
  obtain ⟨a, _, _, _⟩ := comparable k hd.2
  have : Nonempty Y := ⟨a⟩
  exact pair_agrees_of_nonempty h k ⟨hd.1, .inl hd.2⟩ hm he

/-- When one Euler number vanishes, the two zero flags already suffice. -/
def eulerCheck (a b : Code) (w v : ℕ) : Bool :=
  if w.testBit 31 || v.testBit 31 then w.testBit 31 && v.testBit 31
  else decide (a.euler + b.euler = 0)

private theorem eulerCheck_correct {a b : Code} {w v : ℕ}
    (h : a.RealisesWord32 w) (k : b.RealisesWord32 v) :
    eulerNumber a.Space + eulerNumber b.Space = 0 ↔ eulerCheck a b w v = true := by
  have ha := (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero a.Space).symm.trans (h 31)
  have hb := (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero b.Space).symm.trans (k 31)
  change _ ↔ w.testBit 31 = true at ha
  change _ ↔ v.testBit 31 = true at hb
  unfold eulerCheck
  split
  · rename_i hz
    rw [Bool.or_eq_true, ← ha, ← hb] at hz
    rw [Bool.and_eq_true, ← ha, ← hb]
    omega
  · rw [Code.eulerNumber_space, Code.eulerNumber_space, decide_eq_true_eq]

theorem pair_word_agrees {a b : Code} {w v t : ℕ}
    (h : a.RealisesWord32 w) (k : b.RealisesWord32 v)
    (hd : w.testBit 0 = false ∧ v.testBit 0 = false)
    (hm : (w.testBit 13 = true ∧ b.n < a.n) ∨
      ((w.testBit 7 && v.testBit 7) = false ∧ (w.testBit 20 || v.testBit 20) = false))
    (he : eulerCheck a b w v = t.testBit 31)
    (ht : ∀ i, pairRow (wordRow32 w) (wordRow32 v) (t.testBit 31) i = wordRow32 t i) :
    ∀ i, (coordinate i).holds (a.Space ⊕ b.Space) ↔ wordRow32 t i = true := by
  rw [← funext ht]
  refine pair_agrees (r := wordRow32 w) (s := wordRow32 v) h k hd ?_ ?_
  · rcases hm with ⟨hc, hl⟩ | hn
    · have : PreconnectedSpace a.Space := (h 13).mpr hc
      exact .inl (invariant_of_larger (by rw [Code.natCard_space, Code.natCard_space]; exact hl))
    · exact .inr hn
  · rw [← he]
    exact eulerCheck_correct h k

theorem pair_word {a b : Code} {w v t : ℕ}
    (h : a.RealisesWord32 w) (k : b.RealisesWord32 v)
    (hd : w.testBit 0 = false ∧ v.testBit 0 = false)
    (hm : (w.testBit 13 = true ∧ b.n < a.n) ∨
      ((w.testBit 7 && v.testBit 7) = false ∧ (w.testBit 20 || v.testBit 20) = false))
    (he : eulerCheck a b w v = t.testBit 31)
    (ht : ∀ i, pairRow (wordRow32 w) (wordRow32 v) (t.testBit 31) i = wordRow32 t i) :
    wordRow32 t ∈ realisedRows :=
  ⟨a.Space ⊕ b.Space, inferInstance, inferInstance, inferInstance,
    pair_word_agrees h k hd hm he ht⟩

end TopologyByExample.FinitePoset.FastSum

end

end _Consolidated_001

-- Source: TopologyByExample.Wip.FiniteT0FastPacked
section _Consolidated_002

/-!
# Checking finite space constructions on packed words

Prove the formulas for all 32 coordinates once. Each application then checks
one equality of natural numbers together with the hypotheses of the construction.
For a capped row and its source we can extend the list with a single proof of
the source, even if the source is itself a sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Compact

/-- Keep the two group bits, dimension, connectedness and bits 19 through 31. -/
def cap (w : ℕ) := 4294455488 &&& w

theorem cap_eq (w : ℕ) (i : Fin 32) :
    FastCap.capRow (wordRow32 w) i = wordRow32 (cap w) i := by
  unfold cap wordRow32
  rw [Nat.testBit_and]
  fin_cases i <;> rfl

/-- Keep the invariant bits and move rigidity to the abelian group bit. -/
def double (w : ℕ) := 3886030592 &&& w ||| 128 &&& (w <<< 1)

theorem double_eq (w : ℕ) (i : Fin 32) :
    FastSum.doubleRow (wordRow32 w) i = wordRow32 (double w) i := by
  unfold double wordRow32
  rw [Nat.testBit_or, Nat.testBit_and, Nat.testBit_and, Nat.testBit_shiftLeft]
  fin_cases i <;> first | rfl | exact (Bool.or_false _).symm

/-- Conjunction on the shared properties, disjunction on bits 20 and 21. The Euler
bit comes from the proposed target and is verified separately by the sum theorem. -/
def pair (w v t : ℕ) := 1736449984 &&& (w &&& v) ||| (3145728 &&& (w ||| v) ||| 2147483648 &&& t)

theorem pair_eq (w v t : ℕ) (i : Fin 32) :
    FastSum.pairRow (wordRow32 w) (wordRow32 v) (t.testBit 31) i =
      wordRow32 (pair w v t) i := by
  unfold pair wordRow32
  simp only [Nat.testBit_or, Nat.testBit_and]
  fin_cases i <;> first | rfl | exact (Bool.or_false _).symm

theorem withCap {w v : ℕ} {l : List ℕ} (h : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ cap w = v)
    (hl : AllRealised32 l) : AllRealised32 (w :: v :: l) :=
  .cons h (.cons (FastCap.cap_word h hc.1 hc.2.1 (hc.2.2 ▸ cap_eq w)) hl)

theorem double_word {w v : ℕ} (h : wordRow32 w ∈ realisedRows)
    (hd : w.testBit 0 = false ∧ double w = v) :
    wordRow32 v ∈ realisedRows :=
  (funext (hd.2 ▸ double_eq w)) ▸ FastSum.double_mem h hd.1

theorem pair_word {a b : Code} {w v t : ℕ}
    (h : a.RealisesWord32 w) (k : b.RealisesWord32 v)
    (checks : (w.testBit 0 = false ∧ v.testBit 0 = false) ∧
      ((w.testBit 13 = true ∧ b.n < a.n) ∨
        ((w.testBit 7 && v.testBit 7) = false ∧ (w.testBit 20 || v.testBit 20) = false)) ∧
      FastSum.eulerCheck a b w v = t.testBit 31 ∧ pair w v t = t) :
    wordRow32 t ∈ realisedRows := by
  obtain ⟨hd, hm, he, ht⟩ := checks
  refine FastSum.pair_word h k hd hm he ?_
  intro i
  rw [pair_eq, ht]

/-- Compare ignoring semiregularity, breaking ties in favour of the semiregular
space. Thus each capped space immediately follows its source. -/
def orderKey (w : ℕ) : ℕ := 2 * (w ||| 1024) + if w.testBit 10 then 0 else 1

/-- Check strict ordering in one pass starting with a lower bound. -/
def orderedFrom : ℕ → List ℕ → Bool
  | _, [] => true
  | lo, w :: ws => Nat.ble lo (orderKey w) && orderedFrom ((orderKey w) + 1) ws

theorem orderedFrom_sound {lo : ℕ} {ws : List ℕ} (h : orderedFrom lo ws = true) :
    ws.Nodup ∧ ∀ w ∈ ws, lo ≤ orderKey w := by
  induction ws generalizing lo with
  | nil => simp only [List.nodup_nil, List.not_mem_nil, IsEmpty.forall_iff, implies_true, and_self]
  | cons x xs ih =>
    rw [orderedFrom, Bool.and_eq_true, Nat.ble_eq] at h
    obtain ⟨nd, upper⟩ := ih h.2
    refine ⟨List.nodup_cons.mpr ⟨fun hx ↦ Nat.lt_irrefl _ (upper x hx), nd⟩, ?_⟩
    intro w hw
    rcases List.mem_cons.mp hw with rfl | hw
    · exact h.1
    · exact h.1.trans (Nat.le_of_lt (upper w hw))

theorem lowerBound_of_ordered {l : List ℕ} {n : ℕ} (hl : AllRealised32 l)
    (hd : orderedFrom 0 l = true) (hb : l.all (fun x ↦ Nat.blt x (2 ^ 32)) = true)
    (hn : Nat.beq l.length n = true) : n ≤ realisedRows.ncard := by
  rw [← Nat.eq_of_beq_eq_true hn]
  apply le_ncard_of_allRealised32 hl (orderedFrom_sound hd).1
  intro w hw
  exact Nat.blt_eq.mp (List.all_eq_true.mp hb w hw)

end TopologyByExample.FinitePoset.Compact

end

end _Consolidated_002

-- Source: TopologyByExample.Wip.FiniteT0FastTwins
section _Consolidated_003

/-!
# Adjoining two maximal points above every point

First adjoin one maximal point over each old point. The nonmaximal points are
now exactly the old points, so semiregularization gives each a second successor.
Every symmetry permutes the old points and carries the pair at each point
onto the pair at its image. The swaps within the pairs commute with each other.
They commute with every symmetry precisely when the original order is rigid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Twins

open Decoration FastCap

variable {X : Type*} [PartialOrder X]

/-- The intermediate order with one new maximal point over every point. -/
abbrev First (X : Type*) := Decoration X Set.univ

/-- The order with a pair of new maximal points over every point. -/
abbrev Space (X : Type*) [PartialOrder X] := Decoration (First X) {y | ¬ IsMax y}

private theorem old (x : X) : ¬ IsMax (of x : First X) :=
  fun h ↦ not_top_le_of ⟨x, trivial⟩ x (h (of_le_top.mpr le_rfl))

private def base (x : X) : Space X := of (of x)

private def leaf (x : X) : Bool → Space X
  | false => of (top ⟨x, trivial⟩)
  | true => top ⟨of x, old x⟩

private theorem cases {p : Space X → Prop} (hb : ∀ x, p (base x))
    (hl : ∀ x b, p (leaf x b)) : ∀ z, p z := by
  rintro ((x | ⟨x, -⟩) | ⟨x | t, h⟩)
  · exact hb x
  · exact hl x false
  · exact hl x true
  · exact (h (isMax_top t)).elim

private theorem base_le {x y : X} : base x ≤ base y ↔ x ≤ y := Iff.rfl

private theorem base_inj {x y : X} (h : base x = base y) : x = y :=
  of_injective (of_injective h)

private theorem base_leaf {x y : X} {b : Bool} : base x ≤ leaf y b ↔ x ≤ y := by
  cases b <;> rfl

private theorem leaf_base (x y : X) (b : Bool) : ¬ leaf x b ≤ base y := by
  cases b <;> exact id

private theorem leaf_le {x y : X} {b c : Bool} :
    leaf x b ≤ leaf y c ↔ x = y ∧ b = c := by
  cases b <;> cases c <;> simp [leaf, Subtype.ext_iff]

private theorem leaf_inj {x y : X} {b c : Bool} (h : leaf x b = leaf y c) : x = y ∧ b = c :=
  leaf_le.mp h.le

private theorem max_leaf (x : X) (b : Bool) : IsMax (leaf x b) := by
  intro y
  revert y
  apply cases
  · exact fun y h ↦ (leaf_base x y b h).elim
  · intro y c h
    obtain ⟨rfl, rfl⟩ := leaf_le.mp h
    exact le_rfl

private theorem not_max (x : X) : ¬ IsMax (base x) :=
  fun h ↦ leaf_base x x false (h (base_leaf.mpr le_rfl))

private theorem maps_base {e : Equiv.Perm (Space X)} (he : PreservesOrder e) (x : X) :
    ∃ y, e (base x) = base y := by
  have hn := mt (isMax_apply_iff_of_preservesOrder he _).mp (not_max x)
  generalize e (base x) = z at hn ⊢
  revert z
  apply cases
  · exact fun y _ ↦ ⟨y, rfl⟩
  · exact fun y b h ↦ (h (max_leaf y b)).elim

private theorem restrict {e : Equiv.Perm (Space X)} (he : PreservesOrder e) :
    ∃ f : Equiv.Perm X, PreservesOrder f ∧ ∀ x, e (base x) = base (f x) := by
  choose g hg using maps_base he
  choose j hj using maps_base he.symm
  refine ⟨⟨g, j, fun x ↦ base_inj (by rw [← hj, ← hg, e.symm_apply_apply]),
    fun x ↦ base_inj (by rw [← hg, ← hj, e.apply_symm_apply])⟩, ?_, hg⟩
  intro x y
  change g x ≤ g y ↔ x ≤ y
  rw [← base_le, ← hg, ← hg, he, base_le]

private theorem leaf_image {e : Equiv.Perm (Space X)} (he : PreservesOrder e)
    {x y : X} (h : e (base x) = base y) (b : Bool) : ∃ c, e (leaf x b) = leaf y c := by
  have hm := (isMax_apply_iff_of_preservesOrder he _).mpr (max_leaf x b)
  have hb (a : X) : base a ≤ e (leaf x b) ↔ a ≤ y := by
    obtain ⟨z, hz⟩ := maps_base he.symm a
    have hz' : e (base z) = base a := by rw [← hz, e.apply_symm_apply]
    rw [← base_le (x := a) (y := y), ← h, ← hz', he, he, base_leaf, base_le]
  generalize e (leaf x b) = t at hm hb ⊢
  revert t
  apply cases
  · exact fun z h' ↦ (not_max z h').elim
  · intro z c _ hz
    have hzy := (hz z).mp (base_leaf.mpr le_rfl)
    have hyz := base_leaf.mp ((hz y).mpr le_rfl)
    exact ⟨c, by rw [le_antisymm hzy hyz]⟩

private def extendOne (f : Equiv.Perm X) : Equiv.Perm (First X) :=
  Decoration.extend f (fun _ ↦ Iff.rfl)

private theorem extendOne_ok {f : Equiv.Perm X} (hf : PreservesOrder f) :
    PreservesOrder (extendOne f) := preservesOrder_extend _ hf

private def lift (f : Equiv.Perm X) (hf : PreservesOrder f) : Equiv.Perm (Space X) :=
  Decoration.extend (extendOne f) (fun x ↦
    not_congr (isMax_apply_iff_of_preservesOrder (extendOne_ok hf) x))

private theorem lift_ok {f : Equiv.Perm X} (hf : PreservesOrder f) :
    PreservesOrder (lift f hf) := preservesOrder_extend _ (extendOne_ok hf)

private theorem lift_leaf {f : Equiv.Perm X} (hf : PreservesOrder f) (x : X) (b : Bool) :
    lift f hf (leaf x b) = leaf (f x) b := by cases b <;> rfl

open Classical in
private noncomputable def flip (x : X) : Equiv.Perm (Space X) :=
  Equiv.swap (leaf x false) (leaf x true)

open Classical in
private theorem flip_base (x y : X) : flip x (base y) = base y :=
  Equiv.swap_apply_of_ne_of_ne (fun h ↦ leaf_base x y false h.ge)
    (fun h ↦ leaf_base x y true h.ge)

open Classical in
private theorem flip_leaf (x y : X) (b : Bool) :
    flip x (leaf y b) = leaf y (if y = x then !b else b) := by
  by_cases h : y = x
  · subst y
    cases b <;> simp [flip]
  · rw [ite_eq_right h]
    exact Equiv.swap_apply_of_ne_of_ne (fun eq ↦ h (leaf_inj eq).1)
      (fun eq ↦ h (leaf_inj eq).1)

private theorem flip_ok (x : X) : PreservesOrder (flip x) := by
  classical
  apply cases
  · intro y
    apply cases
    · intro z
      rw [flip_base, flip_base]
    · intro z c
      rw [flip_base, flip_leaf, base_leaf, base_leaf]
  · intro y b
    apply cases
    · intro z
      rw [flip_base, flip_leaf]
      exact iff_of_false (leaf_base _ _ _) (leaf_base _ _ _)
    · intro z c
      rw [flip_leaf, flip_leaf, leaf_le, leaf_le]
      by_cases h : y = z
      · subst z
        split <;> simp
      · simp only [h, false_and]

theorem not_rigid [Nonempty X] : ¬ OrderRigid (Space X) := by
  intro h
  let x := Classical.arbitrary X
  have eq := h _ (flip_ok x) (leaf x false)
  rw [flip_leaf, ite_eq_left rfl] at eq
  exact Bool.false_ne_true (leaf_inj eq).2.symm

private theorem action {e : Equiv.Perm (Space X)} (he : PreservesOrder e)
    (hr : OrderRigid X) (x : X) :
    ∃ c : Bool, ∀ b, e (leaf x b) = leaf x (b ^^ c) := by
  obtain ⟨f, hf, h⟩ := restrict he
  have hb : e (base x) = base x := (h x).trans (congrArg base (hr f hf x))
  obtain ⟨i, hi⟩ := leaf_image he hb false
  obtain ⟨j, hj⟩ := leaf_image he hb true
  have hn : i ≠ j := fun h ↦ Bool.false_ne_true (leaf_inj
    (e.injective (hi.trans ((congrArg (leaf x) h).trans hj.symm)))).2
  refine ⟨i, ?_⟩
  intro b
  cases i <;> cases j <;> cases b <;> first | contradiction | exact hi | exact hj

theorem abelian_iff : OrderAutomorphismsCommute (Space X) ↔ OrderRigid X := by
  constructor
  · intro h f hf x
    have eq := h _ _ (lift_ok hf) (flip_ok x) (leaf x false)
    rw [flip_leaf, ite_eq_left rfl, lift_leaf, lift_leaf, flip_leaf] at eq
    by_contra hne
    rw [ite_eq_right hne] at eq
    exact Bool.false_ne_true (leaf_inj eq).2.symm
  · intro h e d he hd
    apply cases
    · intro x
      have fix {g : Equiv.Perm (Space X)} (hg : PreservesOrder g) : g (base x) = base x := by
        obtain ⟨f, hf, hl⟩ := restrict hg
        rw [hl, h f hf]
      simp only [fix he, fix hd]
    · intro x b
      obtain ⟨i, hi⟩ := action he h x
      obtain ⟨j, hj⟩ := action hd h x
      rw [hj, hi, hi, hj]
      cases i <;> cases j <;> cases b <;> rfl

theorem hfpp_iff : OrderAutomorphismFixedPointProperty (Space X) ↔
    OrderAutomorphismFixedPointProperty X := by
  constructor
  · intro h f hf
    obtain ⟨t, ht⟩ := h _ (lift_ok hf)
    revert ht
    revert t
    apply cases
    · exact fun x eq ↦ ⟨x, base_inj eq⟩
    · intro x b eq
      rw [lift_leaf] at eq
      exact ⟨x, (leaf_inj eq).1⟩
  · intro h e he
    obtain ⟨f, hf, hl⟩ := restrict he
    obtain ⟨x, hx⟩ := h f hf
    exact ⟨base x, by rw [hl, hx]⟩

/-- The new group is abelian precisely when the old group is trivial. -/
def twinRow (r : Slices.Row 32) := decoratedRow r false (r 6) true (r 20)

theorem twin_agrees {A : Type} [PartialOrder A] [TopologicalSpace A]
    [Topology.IsUpperSet A] [Finite A] {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds A ↔ r i = true) (hn : r 8 = false)
    (he : r 11 = false) :
    ∀ i, (coordinate i).holds (Space A) ↔ twinRow r i = true := by
  classical
  have : Nonempty A := by
    by_contra! hem
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace A))))
  have mid := decorated (S := Set.univ) (r := r) h hn he
    decide_eq_true_iff.symm decide_eq_true_iff.symm
    decide_eq_true_iff.symm decide_eq_true_iff.symm
  have result := decorated (S := {y : First A | ¬ IsMax y}) (rig := false) (ab := r 6)
    (semi := true) (hf := r 20) mid rfl rfl
    (iff_of_false not_rigid Bool.false_ne_true)
    (abelian_iff.trans (rigidSpace_iff.symm.trans (h 6)))
    (iff_of_true (Decoration.semiregularSpace fun _ ↦ Iff.rfl) rfl)
    (hfpp_iff.trans (homeomorphismFixedPointProperty_iff.symm.trans (h 20)))
  exact result

theorem twin_mem {r : Slices.Row 32} (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) : twinRow r ∈ realisedRows := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  exact ⟨Space A, inferInstance, inferInstance, inferInstance,
    twin_agrees h hn he⟩

/-- Preserve the invariant coordinates, shift the rigidity bit and set semiregularity. -/
def word (w : ℕ) := 1024 ||| (4294455296 &&& w ||| 128 &&& (w <<< 1))

theorem word_eq (w : ℕ) (i : Fin 32) :
    twinRow (wordRow32 w) i = wordRow32 (word w) i := by
  unfold word wordRow32
  simp only [Nat.testBit_or, Nat.testBit_and, Nat.testBit_shiftLeft]
  fin_cases i <;> first | rfl | exact (Bool.or_false _).symm

theorem twin_word {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ word w = v) :
    wordRow32 v ∈ realisedRows := by
  rw [← hc.2.2, ← funext (word_eq w)]
  exact twin_mem hw hc.1 hc.2.1

end TopologyByExample.FinitePoset.Twins

end

end _Consolidated_003

-- Source: TopologyByExample.Wip.FiniteT0Concrete
section _Consolidated_004

/-!
# Enumerated models of finite T₀ spaces

An ordered list of points names every point exactly once. Its length and the
comparison on the listed points give an executable presentation of the space.
The list need not be a linear extension of the order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

/-- A finite order with its upper topology and an explicit numbering of the points. -/
structure Model where
  /-- The underlying type. -/
  carrier : Type
  /-- The specialization order. -/
  [order : PartialOrder carrier]
  /-- The topology on the underlying type. -/
  [topology : TopologicalSpace carrier]
  /-- The open sets are precisely the upper sets. -/
  [upper : Topology.IsUpperSet carrier]
  /-- The points in enumeration order. -/
  points : List carrier
  /-- No point is repeated. -/
  nodup : points.Nodup
  /-- Every point occurs. -/
  complete : ∀ x, x ∈ points
  /-- Bound on the auxiliary labels used to distinguish points during marking. -/
  width : ℕ
  /-- Fast injective labels. Unlike list indices, they can have gaps. -/
  label : carrier ↪ Fin width
  /-- Compare any two points. -/
  [compareLE : DecidableLE carrier]
  /-- Decorations can test maximality without scanning the larger order. -/
  maxDec : DecidablePred (IsMax : carrier → Prop) := fun x ↦
    decidable_of_iff (∀ y ∈ points, x ≤ y → y ≤ x)
      ⟨fun h y ↦ h y (complete y), fun h _ _ ↦ fun hxy ↦ h hxy⟩

namespace Model

attribute [instance] order topology upper compareLE

variable (m : Model)

/-- The number of points in the presentation. -/
def size : ℕ := m.points.length

/-- The point with a given label. -/
def point (i : Fin m.size) : m.carrier := m.points.get i

theorem bijective_point : Function.Bijective m.point :=
  ⟨List.nodup_iff_injective_get.mp m.nodup, fun x ↦ List.mem_iff_get.mp (m.complete x)⟩

instance : Finite m.carrier := Finite.of_surjective _ m.bijective_point.surjective

instance : T0Space m.carrier := t0Space_of_isUpperSet

theorem card : Nat.card m.carrier = m.size := by
  rw [← Nat.card_congr (Equiv.ofBijective _ m.bijective_point), Nat.card_fin]

/-- Entry in the specialization order, indexed by the two point labels. -/
def entry (i j : Fin m.size) : Bool := decide (m.point i ≤ m.point j)

theorem entry_iff (i j : Fin m.size) :
    m.entry i j = true ↔ m.point j ⤳ m.point i := by
  rw [Topology.IsUpperSet.specializes_iff_le, entry, decide_eq_true_eq]

/-- The principal down-set of a labelled point, in enumeration order. -/
def down (j : Fin m.size) : List Bool :=
  m.points.map fun x ↦ decide (x ≤ m.point j)

theorem down_eq (j : Fin m.size) : m.down j = List.ofFn fun i ↦ m.entry i j := by
  unfold down
  rw [← List.ofFn_get m.points, List.map_ofFn]
  rfl

/-- Present the points of a code in their original order. -/
def ofCode (c : Code) : Model where
  carrier := c.Space
  width := c.n
  label := Code.equivFin.toEmbedding
  points := List.ofFn Code.equivFin.symm
  nodup := List.nodup_ofFn.mpr Code.equivFin.symm.injective
  complete x := List.mem_ofFn.mpr (Code.equivFin.symm.surjective x)

/-- Enumerate the left summand first. -/
def sum (n : Model) : Model where
  carrier := m.carrier ⊕ n.carrier
  width := m.width + n.width
  label := (m.label.sumMap n.label).trans finSumFinEquiv.toEmbedding
  points := m.points.map Sum.inl ++ n.points.map Sum.inr
  nodup := by
    refine List.nodup_append.mpr ⟨m.nodup.map Sum.inl_injective, n.nodup.map Sum.inr_injective, ?_⟩
    simp only [List.mem_map, ne_eq, forall_exists_index, and_imp, forall_apply_eq_imp_iff₂,
        reduceCtorEq, not_false_eq_true, implies_true]
  complete x := by cases x <;> simp [m.complete, n.complete]
  maxDec
    | .inl x => by
      letI := m.maxDec x
      refine decidable_of_iff (IsMax x) ⟨?_, fun h _ hy ↦
        Sum.inl_le_inl_iff.mp (h (Sum.inl_le_inl_iff.mpr hy))⟩
      rintro h (y | y) hy
      · exact Sum.inl_le_inl_iff.mpr (h (Sum.inl_le_inl_iff.mp hy))
      · simp only [Sum.not_inl_le_inr] at hy
    | .inr x => by
      letI := n.maxDec x
      refine decidable_of_iff (IsMax x) ⟨?_, fun h _ hy ↦
        Sum.inr_le_inr_iff.mp (h (Sum.inr_le_inr_iff.mpr hy))⟩
      rintro h (y | y) hy
      · simp only [Sum.not_inr_le_inl] at hy
      · exact Sum.inr_le_inr_iff.mpr (h (Sum.inr_le_inr_iff.mp hy))
  compareLE
    | .inl x, .inl y => decidable_of_iff (x ≤ y) Sum.inl_le_inl_iff.symm
    | .inr x, .inr y => decidable_of_iff (x ≤ y) Sum.inr_le_inr_iff.symm
    | .inl _, .inr _ => isFalse (by simp only [Sum.not_inl_le_inr, not_false_eq_true])
    | .inr _, .inl _ => isFalse (by simp only [Sum.not_inr_le_inl, not_false_eq_true])

open Decoration

theorem maximal_old {S : Set m.carrier} {x : m.carrier} :
    IsMax (of x : Decoration m.carrier S) ↔ IsMax x ∧ x ∉ S := by
  constructor
  · intro h
    exact ⟨fun y hy ↦ of_le_of.mp (h (of_le_of.mpr hy)),
      fun hx ↦ not_top_le_of ⟨x, hx⟩ x (h (of_le_top.mpr le_rfl))⟩
  · rintro ⟨h, hn⟩ (y | y) hy
    · exact of_le_of.mpr (h (of_le_of.mp hy))
    · exact (hn ((h.eq_of_le (of_le_top.mp hy)).symm ▸ y.property)).elim

/-- Attach one new maximal point to each selected point, in enumeration order. -/
def decorate (S : Set m.carrier) (d : DecidablePred (· ∈ S)) : Model :=
  letI := d
  let xs := m.points.filter (fun x ↦ decide (x ∈ S))
  let ys := xs.attachWith (· ∈ S) (fun _ h ↦ of_decide_eq_true (List.mem_filter.mp h).2)
  letI : DecidableEq m.carrier := fun x y ↦
    decidable_of_iff (x ≤ y ∧ y ≤ x) le_antisymm_iff.symm
  { carrier := Decoration m.carrier S
    width := m.width + m.width
    label := equivSum.toEmbedding.trans
      ((m.label.sumMap ((Function.Embedding.subtype _).trans m.label)).trans
        finSumFinEquiv.toEmbedding)
    points := m.points.map of ++ ys.map top
    nodup := by
      have hyn : ys.Nodup := List.nodup_attachWith.mpr (m.nodup.filter _)
      refine List.nodup_append.mpr ⟨m.nodup.map of_injective, hyn.map (fun _ _ ↦ top.inj), ?_⟩
      simp only [List.mem_map, Subtype.exists, ne_eq, forall_exists_index, and_imp, ↓forallImpEq,
          forall_const, forall_apply_eq_imp_iff₂, reduceCtorEq, not_false_eq_true, implies_true]
    complete := by
      intro x
      cases x with
      | of x => exact List.mem_append_left _ (List.mem_map_of_mem (m.complete x))
      | top x =>
        apply List.mem_append_right
        apply List.mem_map_of_mem
        exact (List.mem_attachWith _ _).mpr
          (List.mem_filter.mpr ⟨m.complete _, decide_eq_true x.property⟩)
    maxDec := fun x ↦ by
      cases x with
      | top y => exact isTrue (isMax_top y)
      | of x =>
        by_cases hx : x ∈ S
        · exact isFalse (fun h ↦ (m.maximal_old.mp h).2 hx)
        · exact @decidable_of_iff _ _ ((and_iff_left hx).symm.trans m.maximal_old.symm)
            (m.maxDec x)
    compareLE := fun x y ↦ by
      cases x with
      | of x =>
        cases y with
        | of y => exact inferInstanceAs (Decidable (x ≤ y))
        | top y => exact inferInstanceAs (Decidable (x ≤ y.val))
      | top x =>
        cases y with
        | of _ => exact isFalse id
        | top y => exact inferInstanceAs (Decidable (x = y)) }

/-- One successor over each maximal point. -/
def cap : Model := m.decorate {x | IsMax x} m.maxDec

/-- Two successors over every point. -/
def twins : Model :=
  let n := m.decorate Set.univ (fun _ ↦ isTrue trivial)
  n.decorate {x | ¬ IsMax x} (fun x ↦ @instDecidableNot _ (n.maxDec x))

/-- All coordinates agree with the indicated word on this specific carrier. -/
def Realises (w : ℕ) : Prop := ∀ i, (coordinate i).holds m.carrier ↔ wordRow32 w i = true

end Model

/-- A particular enumerated space with a proof of all its coordinates. -/
structure Certified (w : ℕ) where
  /-- The executable presentation. -/
  model : Model
  /-- All 32 properties of this presentation. -/
  correct : model.Realises w

namespace Certified

variable {w v t : ℕ}

/-- Forget the presentation only at the interface to the abstract classification. -/
theorem mem (h : Certified w) : wordRow32 w ∈ realisedRows :=
  ⟨h.model.carrier, inferInstance, inferInstance, inferInstance, h.correct⟩

/-- Retain the code from its full coordinate proof. -/
def ofCode {c : Code} (h : c.RealisesWord32 w) : Certified w :=
  ⟨.ofCode c, h⟩

/-- Adjoin a leaf over each maximum. -/
def cap (h : Certified w)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ Compact.cap w = v) : Certified v :=
  ⟨h.model.cap, by
    intro i
    rw [← hc.2.2, ← Compact.cap_eq]
    exact FastCap.cap_agrees h.correct hc.1 hc.2.1 i⟩

/-- Adjoin a pair of leaves over each point. -/
def twins (h : Certified w)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ Twins.word w = v) : Certified v :=
  ⟨h.model.twins, by
    intro i
    rw [← hc.2.2, ← Twins.word_eq]
    exact Twins.twin_agrees h.correct hc.1 hc.2.1 i⟩

/-- Two disjoint copies of one model. -/
def double (h : Certified w) (hc : w.testBit 0 = false ∧ Compact.double w = v) : Certified v :=
  ⟨h.model.sum h.model, by
    intro i
    rw [← hc.2, ← Compact.double_eq]
    exact FastSum.double_agrees h.correct hc.1 i⟩

/-- A disjoint sum with the two summands given by codes. -/
def pair {a b : Code} (h : a.RealisesWord32 w) (k : b.RealisesWord32 v)
    (checks : (w.testBit 0 = false ∧ v.testBit 0 = false) ∧
      ((w.testBit 13 = true ∧ b.n < a.n) ∨
        ((w.testBit 7 && v.testBit 7) = false ∧ (w.testBit 20 || v.testBit 20) = false)) ∧
      FastSum.eulerCheck a b w v = t.testBit 31 ∧ Compact.pair w v t = t) : Certified t :=
  ⟨(Model.ofCode a).sum (.ofCode b), by
    obtain ⟨hd, hm, he, ht⟩ := checks
    refine FastSum.pair_word_agrees h k hd hm he ?_
    intro i
    rw [Compact.pair_eq, ht]⟩

end Certified

end TopologyByExample.FinitePoset

end

end _Consolidated_004

-- Source: TopologyByExample.Wip.FiniteT0FastRigidify
section _Consolidated_005

/-!
# Making finite orders rigid by successive decorations

Start with one leaf above every point. At each subsequent stage add one leaf
above each maximal point and each original point with a given bit set in its
label. Automorphisms restrict to the previous stage preserving the selected
nonmaximal points. After a logarithmic number of stages the bits distinguish
all original points, which also determines every leaf. Alternatively we
give the same label to both points in each orbit of a free involution.
Every automorphism then acts within these pairs, so they all commute.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.Rigidify

open Decoration Set

variable {X : Type} [PartialOrder X] {S : Set X}

theorem old (h : ∀ x, IsMax x → x ∈ S) (x : X) :
    ¬ IsMax (of x : Decoration X S) := by
  intro hm
  have mx : IsMax x := fun _ he ↦ of_le_of.mp (hm (of_le_of.mpr he))
  let t : S := ⟨x, h x mx⟩
  exact not_top_le_of t x (hm (of_le_top.mpr (le_refl x)))

private theorem maps_old (h : ∀ x, IsMax x → x ∈ S) {e : Equiv.Perm (Decoration X S)}
    (he : PreservesOrder e) (x : X) : ∃ y : X, e (of x) = of y := by
  cases hy : e (of x) with
  | of y => exact ⟨y, rfl⟩
  | top t => exact (old h x ((isMax_apply_iff_of_preservesOrder he _).mp
      (hy.symm ▸ isMax_top t))).elim

/-- An automorphism preserving the original poset moves each leaf with its attachment. -/
theorem leaves {e : Equiv.Perm (Decoration X S)} (he : PreservesOrder e)
    {f : Equiv.Perm X} (hf : PreservesOrder f) (ho : ∀ x, e (of x) = of (f x))
    (t : S) : ∃ u : S, e (top t) = top u ∧ f t = u.val := by
  have hl := (he _ _).mpr (of_le_top.mpr (le_refl t.val) : (of t.val : Decoration X S) ≤ top t)
  rw [ho] at hl
  cases hu : e (top t) with
  | of y =>
    obtain ⟨x, rfl⟩ := f.surjective y
    exact (not_top_le_of t x (le_of_eq (e.injective (hu.trans (ho x).symm)))).elim
  | top u =>
    rw [hu] at hl
    refine ⟨u, rfl, le_antisymm (of_le_top.mp hl) ?_⟩
    obtain ⟨x, hx⟩ := f.surjective u.val
    rw [← hx, hf]
    apply (of_le_top (S := S) (x := t)).mp
    rw [← he, ho, hu, hx]
    exact of_le_top.mpr le_rfl

/-- Restrict an automorphism to the old points and recover the decoration set. -/
theorem restrict
    (h : ∀ {g : Equiv.Perm (Decoration X S)}, PreservesOrder g →
      ∀ x : X, ∃ y : X, g (of x) = of y)
    {e : Equiv.Perm (Decoration X S)} (he : PreservesOrder e) :
    ∃ f : Equiv.Perm X, PreservesOrder f ∧ (∀ x, e (of x) = of (f x)) ∧
      (∀ x, f x ∈ S ↔ x ∈ S) := by
  choose g hg using h he
  choose j hj using h he.symm
  let f : Equiv.Perm X := ⟨g, j,
    fun x ↦ of_injective (S := S) (by rw [← hj, ← hg, e.symm_apply_apply]),
    fun x ↦ of_injective (S := S) (by rw [← hg, ← hj, e.apply_symm_apply])⟩
  have hf : PreservesOrder f := by
    intro x y
    change g x ≤ g y ↔ x ≤ y
    rw [← of_le_of (S := S), ← hg, ← hg, he, of_le_of]
  have ht := leaves he hf hg
  refine ⟨f, hf, hg, ?_⟩
  intro x
  constructor
  · intro hx
    have hi : ∀ y, e.symm (of y) = of (f.symm y) := by
      intro y
      apply e.injective
      rw [e.apply_symm_apply, show e (of (f.symm y)) = of (f (f.symm y)) from hg _,
        f.apply_symm_apply]
    obtain ⟨u, _, hu⟩ := leaves he.symm hf.symm hi ⟨f x, hx⟩
    change f.symm (f x) = u.val at hu
    rw [f.symm_apply_apply] at hu
    exact hu.symm ▸ u.property
  intro hx
  obtain ⟨u, _, hu⟩ := ht ⟨x, hx⟩
  exact hu.symm ▸ u.property

private theorem beat {e : Equiv.Perm X} (he : PreservesOrder e) {x : X}
    (h : IsDownBeatPoint (e x)) : IsDownBeatPoint x := by
  obtain ⟨a, ha, hmax⟩ := h
  obtain ⟨y, rfl⟩ := e.surjective a
  have lt (z : X) : e z < e x ↔ z < x := by rw [lt_iff_le_not_ge, he, he, lt_iff_le_not_ge]
  exact ⟨y, (lt y).mp ha, fun z hz ↦ (he _ _).mp (hmax _ ((lt z).mpr hz))⟩

/-- If no original maximum is down-beat, the original points are invariant. -/
theorem semi_old (hb : ∀ x : X, IsMax x → ¬ IsDownBeatPoint x)
    {g : Equiv.Perm (Decoration X S)} (hg : PreservesOrder g) (x : X) :
    ∃ y : X, g (of x) = of y := by
  cases hy : g (of x) with
  | of y => exact ⟨y, rfl⟩
  | top t =>
    have mx := (isMax_apply_iff_of_preservesOrder hg _).mp (hy.symm ▸ isMax_top t)
    have h := beat hg (x := of x) (hy.symm ▸ isDownBeatPoint_top t)
    exfalso
    apply hb x (fun _ h ↦ of_le_of.mp (mx (of_le_of.mpr h)))
    obtain ⟨y, hlt, greatest⟩ := h
    cases y with
    | top u => exact (not_top_le_of _ _ hlt.le).elim
    | of y =>
      refine ⟨y, lt_of_le_not_ge (of_le_of.mp hlt.le) (fun h ↦ hlt.not_ge (of_le_of.mpr h)),
        fun z hz ↦ of_le_of.mp (greatest (of z) ?_)⟩
      exact lt_of_le_not_ge (of_le_of.mpr hz.le) (fun h ↦ hz.not_ge (of_le_of.mp h))

/-- A symmetry, either trivial or free, whose orbits are preserved by every
automorphism respecting the remaining labels. -/
structure Marking (X : Type) [PartialOrder X] (b : Bool) (s : List (Set X)) where
  /-- The involution defining the pairs. -/
  e : Equiv.Perm X
  order : PreservesOrder e
  twice : ∀ x, e (e x) = x
  fixed : ∀ x, e x = x ↔ b = true
  keeps : ∀ t ∈ s, ∀ x, e x ∈ t ↔ x ∈ t
  orbit : ∀ f : Equiv.Perm X, PreservesOrder f →
    (∀ t ∈ s, ∀ x, f x ∈ t ↔ x ∈ t) → ∀ x, f x = x ∨ f x = e x

/-- When none of the old maxima is a down beat point, the new leaves are
recognisable, so commutativity of automorphisms passes to any decoration. -/
theorem commute_decoration (hb : ∀ x : X, IsMax x → ¬ IsDownBeatPoint x)
    (hc : OrderAutomorphismsCommute X) : OrderAutomorphismsCommute (Decoration X S) := by
  intro f g hf hg y
  obtain ⟨a, ha, fa, _⟩ := restrict (semi_old hb) hf
  obtain ⟨b, hb', gb, _⟩ := restrict (semi_old hb) hg
  cases y with
  | of x => rw [gb, fa, fa, gb, hc a b ha hb']
  | top t =>
    obtain ⟨u, hu, eu⟩ := leaves hf ha fa t
    obtain ⟨v, hv, ev⟩ := leaves hg hb' gb t
    obtain ⟨w, hw, ew⟩ := leaves hf ha fa v
    obtain ⟨z, hz, ez⟩ := leaves hg hb' gb u
    rw [hv, hu, hw, hz]
    exact congrArg top (Subtype.ext (by rw [← ew, ← ez, ← ev, ← eu, hc a b ha hb']))

variable {b : Bool} {s : List (Set X)}

private def Marking.add (m : Marking X b s) (t : List (Set X))
    (keep : ∀ {g : Equiv.Perm (Decoration X S)}, PreservesOrder g →
      ∀ x : X, ∃ y : X, g (of x) = of y)
    (hs : ∀ x, m.e x ∈ S ↔ x ∈ S)
    (ht : ∀ u ∈ t, u ∈ s)
    (recover : ∀ f : Equiv.Perm X, PreservesOrder f → (∀ x, f x ∈ S ↔ x ∈ S) →
      (∀ u ∈ t, ∀ x, f x ∈ u ↔ x ∈ u) → ∀ u ∈ s, ∀ x, f x ∈ u ↔ x ∈ u) :
    Marking (Decoration X S) b (t.map fun u ↦ of '' u) where
  e := extend m.e hs
  order := preservesOrder_extend _ m.order
  twice := by
    rintro (x | u)
    · exact congrArg of (m.twice x)
    · exact congrArg top (Subtype.ext (m.twice u))
  fixed := by
    rintro (x | u)
    · exact of_injective.eq_iff.trans (m.fixed x)
    · rw [← m.fixed u.val]
      exact
        ⟨fun h ↦ congrArg Subtype.val (top.inj h),
          fun h ↦ congrArg top (Subtype.ext h)⟩
  keeps := by
    intro u hu x
    obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hu
    cases x with
    | of x => simpa only [extend_of, of_injective.mem_set_image] using m.keeps v (ht v hv) x
    | top u => simp only [extend_top, mem_image, reduceCtorEq, and_false, exists_false]
  orbit := by
    intro g hg hfix
    obtain ⟨f, hf, ho, hu⟩ := restrict keep hg
    have orbits := m.orbit f hf (recover f hf hu (by
      intro v hv x
      have h := hfix (of '' v) (List.mem_map.mpr ⟨v, hv, rfl⟩) (of x)
      rw [ho, of_injective.mem_set_image, of_injective.mem_set_image] at h
      exact h))
    rintro (x | u)
    · rw [ho]
      exact (orbits x).imp (congrArg of) (congrArg of)
    · obtain ⟨v, hv, he⟩ := leaves hg hf ho u
      rw [hv]
      exact (orbits u).imp (fun h ↦ congrArg top (Subtype.ext (he.symm.trans h)))
        (fun h ↦ congrArg top (Subtype.ext (he.symm.trans h)))

/-- Extend the symmetry to a new leaf above every point. -/
def Marking.all (m : Marking X b s) :
    Marking (Decoration X univ) b (s.map fun u ↦ of '' u) :=
  m.add s (maps_old fun _ _ ↦ trivial) (fun _ ↦ Iff.rfl) (fun _ h ↦ h) (fun _ _ _ h ↦ h)

/-- Extend the symmetry to the semiregular decoration. -/
def Marking.semi (m : Marking X b []) (hb : ∀ x : X, IsMax x → ¬ IsDownBeatPoint x) :
    Marking (Decoration X {x | ¬ IsMax x}) b [] :=
  m.add [] (semi_old hb) (fun x ↦ not_congr (isMax_apply_iff_of_preservesOrder m.order x))
    (fun _ h ↦ h) (fun _ _ _ h ↦ h)

/-- Reverse the order after all the labels have been encoded. -/
@[expose] def Marking.dual (m : Marking X b []) : Marking Xᵒᵈ b [] where
  e := m.e
  order := fun x y ↦ m.order y x
  twice := m.twice
  fixed := m.fixed
  keeps := by simp only [List.not_mem_nil, OrderDual.forall, IsEmpty.forall_iff, implies_true]
  orbit := fun f hf _ ↦ m.orbit f (fun x y ↦ hf y x) (by simp)

/-- Marking one member of each pair forces the extended order to be rigid.
The hypothesis on maxima distinguishes the new leaves from old points. -/
def Marking.separate (m : Marking X false []) (hb : ∀ x : X, IsMax x → ¬ IsDownBeatPoint x)
    (hs : ∀ x, m.e x ∈ S ↔ x ∉ S) : Marking (Decoration X S) true [] := by
  let marked : Marking X true [S] := {
    e := Equiv.refl _
    order := fun _ _ ↦ Iff.rfl
    twice := fun _ ↦ rfl
    fixed := fun _ ↦ iff_of_true rfl rfl
    keeps := fun _ _ _ ↦ Iff.rfl
    orbit := by
      intro f hf h x
      left
      rcases m.orbit f hf (by simp) x with eq | eq
      · exact eq
      · have hx := h S (by simp only [List.mem_cons, List.not_mem_nil, or_false]) x
        rw [eq, hs] at hx
        exact (not_iff_self hx).elim }
  exact marked.add [] (semi_old hb) (fun _ ↦ Iff.rfl) (by simp) (by
    intro f hf keep _ u hu
    obtain rfl := List.mem_singleton.mp hu
    exact keep)

theorem Marking.commutes (m : Marking X b []) : OrderAutomorphismsCommute X := by
  have eq (f : Equiv.Perm X) (hf : PreservesOrder f) (x : X) : f (m.e x) = m.e (f x) := by
    have h := m.orbit f hf (by simp only [List.not_mem_nil, IsEmpty.forall_iff, implies_true])
    rcases h x with h1 | h1 <;> rw [h1]
    · rcases h (m.e x) with h2 | h2
      · exact h2
      · rw [f.injective (h2.trans ((m.twice x).trans h1.symm)), h1]
    · rcases h (m.e x) with h2 | h2
      · rw [f.injective (h2.trans h1.symm)]
        exact h1
      · exact h2
  intro f g hf hg x
  rcases m.orbit g hg (by simp) x with h | h <;>
    rcases m.orbit f hf (by simp) x with k | k <;> rw [h, k] <;>
      simp only [eq f hf, eq g hg, h, k]

/-- A finite sequence of decorations, viewed as operations on orders. -/
inductive Steps (A : Type) [PartialOrder A] : (B : Type) → [PartialOrder B] → Prop
  | refl : Steps A A
  | add {B : Type} [PartialOrder B] (h : Steps A B) (s : Set B) : Steps A (Decoration B s)

/-- A decidable subset used to encode one bit of an orbit label. -/
structure Tag (A : Type) where
  /-- Points carrying the bit. -/
  set : Set A
  /-- Compute the bit. -/
  test : DecidablePred (· ∈ set)

/-- New leaves carry none of the remaining bits. -/
@[expose] def Tag.lift {A : Type} (U : Set A) (a : Tag A) : Tag (Decoration A U) where
  set := of '' a.set
  test
    | .of x => @decidable_of_iff _ _ (of_injective.mem_set_image).symm (a.test x)
    | .top _ => isFalse (by simp [Set.mem_image])

/-- Add a leaf at every maximum and every point with the selected bit. -/
@[expose] def layer (p : Model) (a : Tag p.carrier) : Model :=
  let q := p.decorate {x | IsMax x ∨ x ∈ a.set} fun x ↦ by
    letI := p.maxDec x
    letI := a.test x
    exact inferInstanceAs (Decidable (IsMax x ∨ x ∈ a.set))
  -- Every old maximum gets a successor. Avoid recursively testing it again.
  { q with
    maxDec := fun x ↦ by
      change Decoration p.carrier {x | IsMax x ∨ x ∈ a.set} at x
      cases x with
      | of y => exact isFalse (old (fun _ h ↦ Or.inl h) y)
      | top y => exact isTrue (isMax_top y) }

/-- Successively encode the bits, carrying the original numbering through each layer. -/
@[expose] def layers : ℕ → (p : Model) → List (Tag p.carrier) → Model
  | 0, p, _ => p
  | _ + 1, p, [] => p
  | n + 1, p, a :: ts =>
    layers n (layer p a) (ts.map (Tag.lift {x | IsMax x ∨ x ∈ a.set}))

private theorem mark {A : Type} [PartialOrder A] (n : ℕ) (p : Model) (ts : List (Tag p.carrier))
    (hs : ts.length = n) (ha : Steps A p.carrier)
    (hn : ∀ t ∈ ts.map Tag.set, ∀ x ∈ t, ¬ IsMax x)
    (m : Marking p.carrier b (ts.map Tag.set)) :
    Steps A (layers n p ts).carrier ∧ Nonempty (Marking (layers n p ts).carrier b []) := by
  induction n generalizing p with
  | zero =>
    rw [List.length_eq_zero_iff.mp hs] at m
    exact ⟨ha, ⟨m⟩⟩
  | succ n ih =>
    cases ts with
    | nil => simp only [List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero,
        and_false] at hs
    | cons a ts =>
      let U := {x : p.carrier | IsMax x ∨ x ∈ a.set}
      have hm : ∀ x, IsMax x → x ∈ U := fun _ hx ↦ Or.inl hx
      have len : (ts.map (Tag.lift U)).length = n := by simpa only [List.length_map,
          List.length_cons, Nat.add_right_cancel_iff] using hs
      refine ih (layer p a) (ts.map (Tag.lift U)) len (ha.add U) ?_ ?_
      · intro t ht x hx
        change t ∈ (ts.map (Tag.lift U)).map Tag.set at ht
        rw [List.map_map] at ht
        obtain ⟨t, _, rfl⟩ := List.mem_map.mp ht
        obtain ⟨y, _, rfl⟩ := hx
        exact old hm y
      change Marking (Decoration p.carrier U) b ((ts.map (Tag.lift U)).map Tag.set)
      rw [List.map_map]
      have h := m.add (S := U) (ts.map Tag.set) (maps_old hm) (fun x ↦ or_congr
        (isMax_apply_iff_of_preservesOrder m.order x) (m.keeps a.set (by simp) x))
        (fun _ h ↦ List.mem_cons_of_mem _ h)
      simp only [List.map_map] at h
      apply h
      intro f hf hu hfix t ht x
      rcases List.mem_cons.mp ht with rfl | ht
      · have h := hu x
        change IsMax (f x) ∨ f x ∈ a.set ↔ IsMax x ∨ x ∈ a.set at h
        rw [isMax_apply_iff_of_preservesOrder hf] at h
        by_cases hx : IsMax x
        · exact iff_of_false (fun hh ↦ hn a.set (by simp) _ hh
            ((isMax_apply_iff_of_preservesOrder hf _).mpr hx)) (fun hh ↦ hn a.set (by simp) x hh hx)
        simpa only [hx, false_or] using h
      · exact hfix t ht x

/-- A point and its image under the involution share the smaller of their labels. -/
@[expose] def tags (p : Model) (e : Equiv.Perm p.carrier) : List (Tag p.carrier) :=
  (List.range (Nat.size p.width)).map fun i ↦
    ⟨{x | (min (p.label x).val (p.label (e x)).val).testBit i = true}, fun x ↦
      inferInstanceAs (Decidable ((min (p.label x).val (p.label (e x)).val).testBit i = true))⟩

/-- Add a first leaf above every point, then encode all orbit labels. -/
@[expose] def marked (p : Model) (e : Equiv.Perm p.carrier) : Model :=
  layers (Nat.size p.width) (p.decorate univ fun _ ↦ isTrue trivial)
    ((tags p e).map (Tag.lift univ))

theorem marked_spec (p : Model) (e : Equiv.Perm p.carrier)
    (he : PreservesOrder e) (ht : ∀ x, e (e x) = x) (hb : ∀ x, e x = x ↔ b = true) :
    Steps p.carrier (marked p e).carrier ∧ Nonempty (Marking (marked p e).carrier b []) := by
  let label (x : p.carrier) := min (p.label x).val (p.label (e x)).val
  let n := Nat.size p.width
  let bit (i : ℕ) := {x : p.carrier | (label x).testBit i = true}
  let s := (List.range n).map bit
  have inv : ∀ u ∈ s, ∀ x, e x ∈ u ↔ x ∈ u := by
    intro u hu x
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp hu
    simp only [mem_ofPred_eq, ht, min_comm, bit, label]
  have orbit : ∀ f : Equiv.Perm p.carrier, PreservesOrder f →
      (∀ t ∈ s, ∀ x, f x ∈ t ↔ x ∈ t) → ∀ x, f x = x ∨ f x = e x := by
    intro f _ hfix x
    have eq : label (f x) = label x := by
      apply Nat.eq_of_testBit_eq
      intro i
      by_cases hi : i < n
      · exact Bool.eq_iff_iff.mpr (hfix (bit i)
          (List.mem_map.mpr ⟨i, List.mem_range.mpr hi, rfl⟩) x)
      have lt (y : p.carrier) : label y < 2 ^ i :=
        lt_of_le_of_lt (min_le_left _ _) ((p.label y).isLt.trans ((Nat.lt_size_self _).trans_le
          (Nat.pow_le_pow_right (by decide) (le_of_not_gt hi))))
      rw [Nat.testBit_lt_two_pow (lt _), Nat.testBit_lt_two_pow (lt _)]
    have inj {x y} (h : (p.label x).val = (p.label y).val) := p.label.injective (Fin.ext h)
    unfold label at eq
    rcases min_choice (p.label (f x)).val (p.label (e (f x))).val with h | h <;>
      rcases min_choice (p.label x).val (p.label (e x)).val with k | k <;> rw [h, k] at eq
    · exact Or.inl (inj eq)
    · exact Or.inr (inj eq)
    · exact Or.inr (e.injective ((inj eq).trans (ht x).symm))
    · exact Or.inl (e.injective (inj eq))
  let m : Marking p.carrier b s := ⟨e, he, ht, hb, inv, orbit⟩
  unfold marked
  have len : ((tags p e).map (Tag.lift univ)).length = Nat.size p.width := by simp only [tags,
      List.map_map, List.length_map, List.length_range]
  refine mark _ _ _ len (Steps.refl.add univ) ?_ ?_
  · intro t ht x hx
    change t ∈ ((tags p e).map (Tag.lift univ)).map Tag.set at ht
    rw [List.map_map] at ht
    obtain ⟨t, _, rfl⟩ := List.mem_map.mp ht
    obtain ⟨y, _, rfl⟩ := hx
    exact old (fun _ _ ↦ trivial) y
  · change Marking (Decoration p.carrier univ) b (((tags p e).map (Tag.lift univ)).map Tag.set)
    have h := m.all
    simp only [tags, s, List.map_map] at h ⊢
    exact h

theorem exists_marked (A : Type) [PartialOrder A] [Finite A] (e : Equiv.Perm A)
    (he : PreservesOrder e) (ht : ∀ x, e (e x) = x) (hb : ∀ x, e x = x ↔ b = true) :
    ∃ (Y : Type) (_ : PartialOrder Y), Finite Y ∧ Steps A Y ∧ Nonempty (Marking Y b []) := by
  classical
  let := Fintype.ofFinite A
  let l := Fintype.equivFin A
  let : TopologicalSpace A := Topology.upperSet A
  let p : Model :=
    { carrier := A
      topology := Topology.upperSet A
      upper := ⟨rfl⟩
      width := Fintype.card A
      label := l.toEmbedding
      points := List.ofFn l.symm
      nodup := List.nodup_ofFn.mpr l.symm.injective
      complete := fun x ↦ List.mem_ofFn.mpr (l.symm.surjective x)
      compareLE := Classical.decRel _ }
  have h := marked_spec (b := b) p e he ht hb
  exact ⟨(marked p e).carrier, inferInstance, inferInstance, h⟩

theorem exists_rigid (A : Type) [PartialOrder A] [Finite A] :
    ∃ (Y : Type) (_ : PartialOrder Y), Finite Y ∧ Steps A Y ∧ OrderRigid Y := by
  obtain ⟨Y, _, _, h, ⟨m⟩⟩ := exists_marked (b := true) A (Equiv.refl A)
    (fun _ _ ↦ Iff.rfl) (fun _ ↦ rfl) (fun _ ↦ iff_of_true rfl rfl)
  refine ⟨Y, inferInstance, inferInstance, h, fun f hf x ↦ ?_⟩
  exact (m.orbit f hf (by simp) x).elim id (fun h ↦ h.trans ((m.fixed x).mpr rfl))

assert_standard_axioms exists_rigid

open FastCap

/-- Making the order rigid forces every homeomorphism to have a fixed point.
The final cap ensures failure of semiregularity. -/
@[expose] def rigidRow (r : Slices.Row 32) := decoratedRow r true true false true

theorem transfer {A : Type} [PartialOrder A] [TopologicalSpace A]
    [Topology.IsUpperSet A] [Finite A] {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds A ↔ r i = true) (hn : r 8 = false) (he : r 11 = false)
    (steps : Steps A X) :
    ∃ (_ : TopologicalSpace X) (_ : Topology.IsUpperSet X) (_ : Finite X) (s : Slices.Row 32),
      (∀ i, (coordinate i).holds X ↔ s i = true) ∧ s 8 = false ∧ s 11 = false ∧
        rigidRow s = rigidRow r := by
  classical
  induction steps with
  | refl => exact ⟨inferInstance, inferInstance, inferInstance, r, h, hn, he, rfl⟩
  | @add B _ _ S ih =>
    obtain ⟨_, _, _, s, hs, h8, h11, eq⟩ := ih
    have h' := decorated (S := S) hs h8 h11 decide_eq_true_iff.symm decide_eq_true_iff.symm
      decide_eq_true_iff.symm decide_eq_true_iff.symm
    exact ⟨inferInstance, inferInstance, inferInstance, _, h', rfl, rfl, eq⟩

theorem exists_capped {r : Slices.Row 32} (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) :
    ∃ (Y : Type) (_ : PartialOrder Y) (_ : Finite Y),
      ∀ i, (coordinate i).holds (Cap Y) ↔ rigidRow r i = true := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  obtain ⟨Y, _, _, steps, hy⟩ := exists_rigid A
  obtain ⟨_, _, _, s, hs, h8, h11, eq⟩ := transfer h hn he steps
  have : Nonempty Y := by
    by_contra! hem
    exact Bool.false_ne_true (h8.symm.trans ((hs 8).mp (inferInstanceAs (NormalSpace Y))))
  have rig : OrderRigid (Cap Y) := rigid_iff.mpr hy
  have ab : OrderAutomorphismsCommute (Cap Y) := by
    intro f g hf hg x
    rw [rig f hf, rig g hg, rig g hg, rig f hf]
  have fp : OrderAutomorphismFixedPointProperty (Cap Y) := by
    intro f hf
    exact ⟨of (Classical.arbitrary Y), rig f hf _⟩
  rw [← eq]
  exact ⟨Y, inferInstance, inferInstance, decorated hs h8 h11
    (iff_of_true rig rfl) (iff_of_true ab rfl) (iff_of_false not_semiregular Bool.false_ne_true)
    (iff_of_true fp rfl)⟩

theorem rigid_mem {r : Slices.Row 32} (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) : rigidRow r ∈ realisedRows := by
  obtain ⟨Y, _, _, h⟩ := exists_capped hr hn he
  exact ⟨Cap Y, inferInstance, inferInstance, inferInstance, h⟩

assert_standard_axioms rigid_mem

/-- Set the rigidity, commutativity and homeomorphism fixed-point bits. -/
@[expose] def word (w : ℕ) := 1048768 ||| (4293406720 &&& w)

theorem word_eq (w : ℕ) (i : Fin 32) :
    rigidRow (wordRow32 w) i = wordRow32 (word w) i := by
  unfold word wordRow32
  rw [Nat.testBit_or, Nat.testBit_and]
  fin_cases i <;> rfl

theorem rigid_word {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ word w = v) :
    wordRow32 v ∈ realisedRows := by
  rw [← hc.2.2, ← funext (word_eq w)]
  exact rigid_mem hw hc.1 hc.2.1

assert_standard_axioms rigid_word

end TopologyByExample.FinitePoset.Rigidify

end

end _Consolidated_005

-- Source: TopologyByExample.Wip.FiniteT0FastRigidSemi
section _Consolidated_006

/-!
# Semiregular representatives with prescribed symmetry

An extra leaf below every point makes each non-isolated maximum cease to be
a down beat point. We can then add leaves above the nonmaximal points. These
new leaves are precisely the maximal down beat points, so automorphisms
preserve the old space. The second step gives semiregularity.
Both steps preserve the orbit labels of the marked space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.Rigidify

open Decoration Set FastCap FiniteT0

variable {X : Type} [PartialOrder X]

/-- A leaf below each point. -/
abbrev Below (X : Type) := (Decoration Xᵒᵈ univ)ᵒᵈ

private def base (x : X) : Below X := of (OrderDual.toDual x)

private def leaf (x : X) : Below X := top ⟨OrderDual.toDual x, trivial⟩

omit [PartialOrder X] in
private theorem leaf_inj : Function.Injective (leaf (X := X)) := by
  intro x y h
  exact congrArg Subtype.val (top.inj h)

private theorem leaf_le {x y : X} : leaf x ≤ base y ↔ x ≤ y := Iff.rfl

private theorem base_le {x y : X} : base x ≤ base y ↔ x ≤ y := Iff.rfl

private theorem not_le (x y : X) : ¬ base x ≤ leaf y := not_top_le_of _ _

private theorem leaf_min (x : X) : IsMin (leaf x) :=
  isMax_top (P := Xᵒᵈ) (S := univ) ⟨OrderDual.toDual x, trivial⟩

private theorem base_max {x : X} : IsMax (base x) ↔ IsMax x :=
  isMin_of (S := univ) (p := OrderDual.toDual x)

omit [PartialOrder X] in
private theorem casesBelow {P : Below X → Prop} (b : ∀ x, P (base x))
    (l : ∀ x, P (leaf x)) (z : Below X) : P z := by
  change Decoration Xᵒᵈ univ at z
  cases z with
  | of x => exact b (OrderDual.ofDual x)
  | top t => exact l (OrderDual.ofDual t.val)

private def project : ComparableRetraction (Below X) X where
  r := (collapse (univ : Set Xᵒᵈ)).r
  i := base
  mr := fun _ _ h ↦ (collapse (univ : Set Xᵒᵈ)).mr h
  mi := fun _ _ h ↦ base_le.mpr h
  fix _ := rfl
  comparable := Or.inr (casesBelow (fun _ ↦ le_rfl) (fun _ ↦ leaf_le.mpr le_rfl))

private theorem noBeat (hn : ∀ x : X, IsMax x → ¬ IsMin x) :
    ∀ y : Below X, IsMax y → ¬ IsDownBeatPoint y := by
  apply casesBelow
  · intro x hx
    rintro ⟨z, hz, greatest⟩
    have hl := greatest (leaf x) (lt_of_le_not_ge (leaf_le.mpr le_rfl) (not_le x x))
    have eq : z = leaf x := by
      clear greatest; revert z
      apply casesBelow
      · intro y hy hxy
        exact (hy.not_ge (base_le.mpr (leaf_le.mp hxy))).elim
      · intro y _ hxy
        exact ((leaf_min y).eq_of_ge hxy)
    apply hn x (base_max.mp hx)
    intro a ha
    by_contra h
    exact not_le a x (eq ▸ greatest (base a)
      (lt_of_le_not_ge (base_le.mpr ha) (fun h' ↦ h (base_le.mp h'))))
  · intro x h
    exact (not_le x x (h (leaf_le.mpr le_rfl))).elim

/-- Reverse the enumeration's order relation, preserving point labels. -/
@[expose] def dualModel (p : Model) : Model :=
  letI : TopologicalSpace p.carrierᵒᵈ := Topology.upperSet _
  { carrier := p.carrierᵒᵈ
    topology := Topology.upperSet _
    upper := ⟨rfl⟩
    width := p.width
    label := OrderDual.ofDual.toEmbedding.trans p.label
    points := p.points.map OrderDual.toDual
    nodup := p.nodup.map OrderDual.toDual.injective
    complete := fun x ↦ List.mem_map.mpr ⟨OrderDual.ofDual x, p.complete _, rfl⟩
    compareLE := fun x y ↦ p.compareLE (OrderDual.ofDual y) (OrderDual.ofDual x) }

theorem maximal_base (x : X) :
    @IsMax (Below X) _ (of (OrderDual.toDual x)) ↔ IsMax x :=
  base_max (x := x)

theorem not_maximal_leaf (t : (univ : Set Xᵒᵈ)) : ¬ @IsMax (Below X) _ (top t) :=
  fun h ↦ not_le (OrderDual.ofDual t.val) (OrderDual.ofDual t.val)
    (h (leaf_le.mpr le_rfl))

/-- Add a leaf below each point. The old maximal points remain exactly the maxima. -/
@[expose] def belowModel (p : Model) : Model :=
  let q := dualModel ((dualModel p).decorate univ fun _ ↦ isTrue trivial)
  { q with
    maxDec := fun x ↦ by
      change Decoration p.carrierᵒᵈ univ at x
      cases x with
      | of x =>
        exact @decidable_of_iff _ _ (maximal_base (OrderDual.ofDual x)).symm
          (p.maxDec (OrderDual.ofDual x))
      | top t => exact isFalse (not_maximal_leaf t) }

/-- Add a leaf below each point, then one above every nonmaximum. -/
@[expose] def finish (p : Model) : Model :=
  let q := belowModel p
  q.decorate {x | ¬ IsMax x} (fun x ↦ @instDecidableNot _ (q.maxDec x))

/-- Encode orbit labels and then make the space semiregular. -/
@[expose] def semi (p : Model) (e : Equiv.Perm p.carrier) : Model :=
  finish ((marked p e).decorate univ fun _ ↦ isTrue trivial)

private theorem belowRow [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
    {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (hd : r 12 = false)
    {b : Bool} (m : Marking X b []) (hm : ∀ x : X, IsMax x → ¬ IsMin x) :
    ∀ i, (coordinate i).holds (Decoration (Below X) {x | ¬ IsMax x}) ↔
      decoratedRow r b true true b i = true := by
  classical
  let : TopologicalSpace (Below X) := Topology.upperSet _
  let : Topology.IsUpperSet (Below X) := ⟨rfl⟩
  have nn : ¬ NormalSpace (Below X) := by
    intro hh
    apply Bool.false_ne_true (hn.symm.trans ((h 8).mp ?_))
    apply normalSpace_iff_unique_minimum_below.mpr
    intro x a b _ _ ax bx
    exact leaf_inj (normalSpace_iff_unique_minimum_below.mp hh (base x) _ _
      (leaf_min a) (leaf_min b) (leaf_le.mpr ax) (leaf_le.mpr bx))
  have ne : ¬ ExtremallyDisconnected (Below X) := by
    intro hh
    apply Bool.false_ne_true (he.symm.trans ((h 11).mp ?_))
    apply extremallyDisconnected_iff_unique_maximum_above.mpr
    intro x a b ma mb xa xb
    have eq := extremallyDisconnected_iff_unique_maximum_above.mp hh (base x) _ _
      (base_max.mpr ma) (base_max.mpr mb) (base_le.mpr xa) (base_le.mpr xb)
    exact congrArg project.r eq
  have nd : ¬ DimAtMostOneSpace (Below X) := by
    intro hh
    apply Bool.false_ne_true (hd.symm.trans ((h 12).mp ?_))
    apply FinitePoset.dimAtMostOneSpace_iff.mpr
    intro x
    refine le_trans ?_ (FinitePoset.dimAtMostOneSpace_iff.mp hh (base x))
    exact ncard_le_ncard_of_injOn leaf
      (fun a ha ↦ ⟨leaf_min a, leaf_le.mpr ha.2⟩) leaf_inj.injOn
  have mid := (project (X := X)).row h nn ne (iff_of_false nd (by simp [hd]))
    decide_eq_true_iff.symm decide_eq_true_iff.symm decide_eq_true_iff.symm decide_eq_true_iff.symm
  let s := {x : Below X | ¬ IsMax x}
  let lower : Marking (Below X) b [] := m.dual.all.dual
  let final := lower.semi (noBeat hm)
  have : Nonempty X := by
    by_contra! hem
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace X))))
  let z : Decoration (Below X) s := of (base (Classical.arbitrary X))
  have rig : OrderRigid (Decoration (Below X) s) ↔ b = true := by
    refine ⟨fun h ↦ (final.fixed z).mp (h _ final.order z), fun hb f hf x ↦ ?_⟩
    exact (final.orbit f hf (by simp) x).elim id (fun h ↦ h.trans ((final.fixed x).mpr hb))
  have fp : OrderAutomorphismFixedPointProperty (Decoration (Below X) s) ↔ b = true := by
    constructor
    · intro hf
      obtain ⟨x, hx⟩ := hf _ final.order
      exact (final.fixed x).mp hx
    · exact fun hb f hf ↦ ⟨z, rig.mpr hb f hf z⟩
  have result := decorated (S := s) (ab := true) (semi := true)
    mid rfl rfl rig (iff_of_true final.commutes rfl)
    (iff_of_true (Decoration.semiregularSpace fun _ ↦ Iff.rfl) rfl) fp
  exact result

private theorem finish_agrees [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
    {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (hd : r 12 = false)
    {b : Bool} {Y : Type} [PartialOrder Y] (steps : Steps X Y) (m : Marking Y b []) :
    ∀ i, (coordinate i).holds (Decoration (Below (Decoration Y univ)) {x | ¬ IsMax x}) ↔
      decoratedRow r b true true b i = true := by
  obtain ⟨_, _, _, s, hs, h8, h11, eq⟩ := transfer h hn he (steps.add univ)
  have hm : ∀ x : Decoration Y univ, IsMax x → ¬ IsMin x := by
    rintro (x | t) hx
    · exact (not_top_le_of ⟨x, trivial⟩ x (hx (of_le_top.mpr (le_refl x)))).elim
    · exact not_isMin_top t
  have d : s 12 = false := (congrFun eq 12).trans hd
  have changeRow := congrArg (fun t ↦ decoratedRow t b true true b) eq
  exact (show decoratedRow s b true true b = decoratedRow r b true true b from changeRow) ▸
    belowRow hs h8 h11 d m.all hm

theorem semi_agrees (p : Model)
    {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds p.carrier ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (hd : r 12 = false)
    {b : Bool} (e : Equiv.Perm p.carrier) (ho : PreservesOrder e) (ht : ∀ x, e (e x) = x)
    (hb : ∀ x, e x = x ↔ b = true) :
    ∀ i, (coordinate i).holds (semi p e).carrier ↔ decoratedRow r b true true b i = true := by
  obtain ⟨steps, ⟨m⟩⟩ := marked_spec p e ho ht hb
  exact finish_agrees h hn he hd steps m

theorem marked_semi_mem [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
    {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (hd : r 12 = false)
    {b : Bool} (e : Equiv.Perm X) (ho : PreservesOrder e) (ht : ∀ x, e (e x) = x)
    (hb : ∀ x, e x = x ↔ b = true) :
    decoratedRow r b true true b ∈ realisedRows := by
  obtain ⟨Y, _, _, steps, ⟨m⟩⟩ := exists_marked X e ho ht hb
  exact ⟨Decoration (Below (Decoration Y univ)) {x | ¬ IsMax x}, inferInstance,
    inferInstance, inferInstance, finish_agrees h hn he hd steps m⟩

theorem rigid_semi_mem {r : Slices.Row 32} (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) (hd : r 12 = false) :
    decoratedRow r true true true true ∈ realisedRows := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  exact marked_semi_mem h hn he hd (Equiv.refl A) (fun _ _ ↦ Iff.rfl)
    (fun _ ↦ rfl) (fun _ ↦ iff_of_true rfl rfl)

assert_standard_axioms rigid_semi_mem

theorem semi_eq (w : ℕ) :
    decoratedRow (wordRow32 w) true true true true = wordRow32 (1024 ||| word w) := by
  funext i
  unfold wordRow32 word
  simp only [Nat.testBit_or, Nat.testBit_and]
  fin_cases i <;> rfl

/-- Packed version for the table generator. -/
theorem semi_word {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 12 = false ∧
      (1024 ||| word w) = v) : wordRow32 v ∈ realisedRows := by
  rw [← hc.2.2.2, ← semi_eq]
  exact rigid_semi_mem hw hc.1 hc.2.1 hc.2.2.1

assert_standard_axioms semi_word

theorem noIsolated [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
    [PreconnectedSpace X] (hn : ¬ NormalSpace X) (x : X) (hx : IsMax x) : ¬ IsMin x := by
  intro h
  have hc : IsClopen ({x} : Set X) := by
    constructor
    · apply Topology.IsUpperSet.isClosed_iff_isLower.mpr
      rintro a b hab rfl
      exact le_antisymm hab (h hab)
    · apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
      rintro a b hab rfl
      exact le_antisymm (hx hab) hab
  have hu := (isClopen_iff.mp hc).resolve_left (singleton_nonempty x).ne_empty
  have eq (a : X) : a = x := show a ∈ ({x} : Set X) from hu.symm ▸ mem_univ a
  apply hn
  exact normalSpace_iff_unique_minimum_below.mpr fun _ a b _ _ _ _ ↦ (eq a).trans (eq b).symm

/-- Complete a rigid space without orbit labels. -/
@[expose] def completion (p : Model) (connected : Bool) : Model :=
  if connected then finish p else finish (p.decorate univ fun _ ↦ isTrue trivial)

theorem completion_agrees {w v : ℕ} (h : Certified w)
    (hc : w.testBit 6 = true ∧ w.testBit 8 = false ∧ w.testBit 11 = false ∧
      w.testBit 12 = false ∧ (1024 ||| word w) = v) :
    (completion h.model (w.testBit 13)).Realises v := by
  have hr : OrderRigid h.model.carrier := rigidSpace_iff.mp ((h.correct 6).mpr hc.1)
  let m : Marking h.model.carrier true [] :=
    ⟨Equiv.refl _, fun _ _ ↦ Iff.rfl, fun _ ↦ rfl, fun _ ↦ iff_of_true rfl rfl,
      by simp, fun f hf _ x ↦ Or.inl (hr f hf x)⟩
  obtain ⟨_, hn, he, hd, rfl⟩ := hc
  unfold completion
  split <;> rename_i conn
  · unfold Model.Realises
    rw [← semi_eq]
    have : PreconnectedSpace h.model.carrier := (h.correct 13).mpr conn
    exact belowRow h.correct hn he hd m
      (noIsolated fun n ↦ Bool.false_ne_true (hn.symm.trans ((h.correct 8).mp n)))
  · unfold Model.Realises
    rw [← semi_eq]
    exact finish_agrees h.correct hn he hd .refl m

/-- A connected nonnormal input has no isolated point and can also skip
the preliminary upper leaves. -/
@[expose] def completeRigid {w v : ℕ} (h : Certified w)
    (hc : w.testBit 6 = true ∧ w.testBit 8 = false ∧ w.testBit 11 = false ∧
      w.testBit 12 = false ∧ (1024 ||| word w) = v) : Certified v :=
  ⟨completion h.model (w.testBit 13), completion_agrees h hc⟩

assert_standard_axioms completeRigid

end TopologyByExample.FinitePoset.Rigidify

namespace TopologyByExample.FinitePoset.Certified

open Rigidify

/-- Break all symmetries while retaining semiregularity. -/
@[expose] def rigid {w v : ℕ} (h : Certified w)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 12 = false ∧
      (1024 ||| word w) = v) : Certified v :=
  ⟨semi h.model (Equiv.refl _), by
    unfold Model.Realises
    rw [← hc.2.2.2, ← semi_eq]
    exact semi_agrees h.model h.correct hc.1 hc.2.1 hc.2.2.1 (Equiv.refl _)
      (fun _ _ ↦ Iff.rfl) (fun _ ↦ rfl) (fun _ ↦ iff_of_true rfl rfl)⟩

end TopologyByExample.FinitePoset.Certified

end

end _Consolidated_006

-- Source: TopologyByExample.Wip.FiniteT0FastFence
section _Consolidated_007

/-!
# Making finite orders rigid with a path

Place a zigzag path below the order. Each path point is labelled by its
least original upper bound. Every original point occurs as a label, and
each minimum occurs as a peak label. The
valleys are the minimal points, the peaks are exactly one level higher,
and the original points are above these two levels. An automorphism fixes
the path starting at the unique peak above just one valley, and hence fixes
all labels. Projection to the labels is a comparable retraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Fence
open Decoration

variable {n : ℕ}

/-- A valley lies below its peak and the next peak, if present. -/
def edge (i j : Fin n) : Prop := i.val = j.val ∨ i.val + 1 = j.val

private theorem pathRigid (f g : Equiv.Perm (Fin n))
    (h : ∀ i j, edge (f i) (g j) ↔ edge i j) (i : Fin n) :
    g i = i ∧ f i = i := by
  have diag (j : Fin n) := (h j j).mpr (Or.inl rfl)
  have zero (j : Fin n) (hj : j.val = 0) : g j = j := by
    by_contra ne
    let k : Fin n := ⟨(g j).val - 1, by omega⟩
    obtain ⟨l, hl⟩ := f.surjective k
    have hit : edge l j := (h l j).mp (by rw [hl]; right; dsimp only [k]; omega)
    unfold edge at hit
    have eq : l = j := by omega
    subst l
    have hfj : f j = g j := by
      obtain ⟨m, hm⟩ := f.surjective (g j)
      have hit' : edge m j := (h m j).mp (Or.inl (congrArg Fin.val hm))
      unfold edge at hit'
      have eq' : m = j := by omega
      exact eq' ▸ hm
    rw [hfj] at hl
    have eqk := congrArg Fin.val hl
    dsimp only [k] at eqk
    omega
  suffices ∀ t : ℕ, ∀ j : Fin n, j.val = t → g j = j ∧ f j = j from this _ i rfl
  intro t
  induction t with
  | zero =>
    intro j hj
    have eq := zero j hj
    have d := diag j
    unfold edge at d
    exact ⟨eq, by omega⟩
  | succ t ih =>
    intro j hj
    let k : Fin n := ⟨t, by omega⟩
    have prev := ih k rfl
    have d := diag j
    have e := (h k j).mpr (Or.inr hj.symm)
    have kv : k.val = t := rfl
    have ne : j ≠ k := by omega
    have nf := f.injective.ne ne
    have ng := g.injective.ne ne
    unfold edge at d e
    constructor <;> omega

variable {X : Type} [PartialOrder X]

/-- A path visiting every point, with each minimum visited by a peak. -/
structure Walk (X : Type) [PartialOrder X] (n : ℕ) where
  /-- The label above each peak. -/
  peak : Fin n → X
  /-- A common lower bound for adjacent peak labels. -/
  valley : Fin n → X
  steps : ∀ i j, edge i j → valley i ≤ peak j
  covers : ∀ x, ∃ i j, peak i ≤ x ∧ (peak j = x ∨ valley j = x)

/-- The original order, with the two levels of the path underneath. -/
inductive Point (w : Walk X n)
  /-- An original point. -/
  | old (x : X)
  /-- A valley. -/
  | low (i : Fin n)
  /-- A peak. -/
  | high (i : Fin n)

variable {w : Walk X n}
open Point

/-- Each path point lies below exactly the old points above its label. -/
def rel : Point w → Point w → Prop
  | old x, old y => x ≤ y
  | low i, old y => w.valley i ≤ y
  | high i, old y => w.peak i ≤ y
  | low i, low j => i = j
  | high i, high j => i = j
  | low i, high j => edge i j
  | _, _ => False

instance : PartialOrder (Point w) where
  le := rel
  le_refl a := by cases a <;> simp [rel]
  le_antisymm a b := by
    cases a <;> cases b <;> simp only [rel, false_implies, implies_true, old.injEq,
      high.injEq, low.injEq] <;> first | exact le_antisymm | exact fun h _ ↦ h
  le_trans a b c := by
    cases a <;> cases b <;> cases c <;> simp only [rel, false_implies, implies_true] <;>
      first | exact le_trans | (intros; subst_vars; first | assumption | rfl) |
        (intro h k; exact le_trans (w.steps _ _ h) k)

private def tag : Point w → X
  | old x => x
  | high i => w.peak i
  | low i => w.valley i

private theorem le_old (a : Point w) (x : X) : a ≤ old x ↔ tag a ≤ x := by cases a <;> rfl

private theorem tag_mono : Monotone (tag (w := w)) := by
  intro a b h
  change rel a b at h
  cases a <;> cases b <;> simp only [rel] at h <;> simp only [tag] <;>
    first | exact h | (subst_vars; exact le_rfl) | exact w.steps _ _ h

private theorem low_min (i : Fin n) : IsMin (low i : Point w) := by
  intro a h
  change rel a _ at h
  cases a <;> simp only [rel] at h
  subst_vars
  exact le_rfl

theorem edge_lt (i : Fin n) : (low i : Point w) < high i :=
  lt_of_le_not_ge (show edge i i from Or.inl rfl) (fun h ↦ False.elim h)

theorem peak_lt (i : Fin n) : (high i : Point w) < old (w.peak i) :=
  lt_of_le_not_ge (show w.peak i ≤ w.peak i from le_rfl) (fun h ↦ False.elim h)

variable {e : Equiv.Perm (Point w)}

private theorem strict (h : PreservesOrder e) (x y : Point w) : e x < e y ↔ x < y := by
  rw [lt_iff_le_not_ge, lt_iff_le_not_ge, h, h]

private theorem belowPeak (w : Walk X n) (x : X) : ∃ j, (high j : Point w) < old x := by
  obtain ⟨i, _, le, _⟩ := w.covers x
  exact ⟨i, (peak_lt i).trans_le (show (old (w.peak i) : Point w) ≤ old x from le)⟩

private theorem abovePeak (w : Walk X n) (x : X) (hx : IsMax x) : ∃ i, w.peak i = x := by
  obtain ⟨_, i, _, h | h⟩ := w.covers x
  · exact ⟨i, h⟩
  · subst x
    exact ⟨i, (hx.eq_of_le (w.steps i i (Or.inl rfl))).symm⟩

private theorem mapsLow (h : PreservesOrder e) (i : Fin n) : ∃ j, e (low i) = low j := by
  have m : IsMin (e (low i)) := isMax_apply_iff_of_preservesOrder
    (P := (Point w)ᵒᵈ) (σ := e) (fun a b ↦ h b a) _ |>.mpr (low_min _)
  cases he : e (low i) with
  | low j => exact ⟨j,rfl⟩
  | high j =>
    rw [he] at m
    exact ((edge_lt j).not_ge (m (edge_lt j).le)).elim
  | old x =>
    obtain ⟨j, lt⟩ := belowPeak w x
    rw [he] at m
    exact (lt.not_ge (m lt.le)).elim

private theorem mapsHigh (h : PreservesOrder e) (i : Fin n) : ∃ j, e (high i) = high j := by
  have a := (strict h _ _).mpr (edge_lt i)
  cases he : e (high i) with
  | high j => exact ⟨j,rfl⟩
  | low j =>
    rw [he] at a
    exact (a.not_ge (low_min j a.le)).elim
  | old x =>
    obtain ⟨j, lt⟩ := belowPeak w x
    have t := (strict h.symm _ _).mpr lt
    rw [← he, e.symm_apply_apply] at t
    have u := (strict h.symm _ _).mpr (edge_lt j)
    generalize e.symm (high j) = z at t u
    cases z with
    | old x => exact False.elim t.le
    | low k => exact (u.not_ge (low_min k u.le)).elim
    | high k => exact (t.ne (congrArg high (show k = i from t.le))).elim

private theorem induce (h : PreservesOrder e) (a : Fin n → Point w) (inj : Function.Injective a)
    (maps : ∀ {f : Equiv.Perm (Point w)}, PreservesOrder f → ∀ i, ∃ j, f (a i) = a j) :
    ∃ b : Equiv.Perm (Fin n), ∀ i, e (a i) = a (b i) := by
  choose f hf using maps h
  choose g hg using maps h.symm
  exact ⟨⟨f, g, fun i ↦ inj (by rw [← hg, ← hf, e.symm_apply_apply]),
    fun i ↦ inj (by rw [← hf, ← hg, e.apply_symm_apply])⟩, hf⟩

private theorem rigid : OrderRigid (Point w) := by
  intro e h
  obtain ⟨f,hf⟩ := induce h low (fun _ _ eq ↦ low.inj eq) mapsLow
  obtain ⟨g,hg⟩ := induce h high (fun _ _ eq ↦ high.inj eq) mapsHigh
  have path := pathRigid f g (fun i j ↦ by
    have t := h (low i) (high j)
    rw [hf,hg] at t
    exact t)
  have fixed (i : Fin n) : e (high i) = high i := (hg i).trans (congrArg high (path i).1)
  have lows (i : Fin n) : e (low i) = low i := (hf i).trans (congrArg low (path i).2)
  have grows {e : Equiv.Perm (Point w)} (h : PreservesOrder e)
      (fixed : ∀ i, e (high i) = high i) (lows : ∀ i, e (low i) = low i)
      (x : X) : (old x : Point w) ≤ e (old x) := by
    obtain ⟨i, lt⟩ := belowPeak w x
    have t := (strict h _ _).mpr lt
    rw [fixed] at t
    obtain ⟨z, hz, ez⟩ : ∃ z : Point w, tag z = x ∧ e z = z := by
      obtain ⟨_, j, _, hj | hj⟩ := w.covers x
      · exact ⟨high j, hj, fixed j⟩
      · exact ⟨low j, hj, lows j⟩
    have le := (h _ _).mpr ((le_old z x).mpr hz.le)
    rw [ez] at le
    generalize e (old x) = u at t le ⊢
    cases u with
    | low j => exact False.elim t.le
    | old y => exact (le_old _ _).mpr (hz.ge.trans ((le_old z y).mp le))
    | high j => exact (t.ne (congrArg high (show i = j from t.le))).elim
  intro a
  cases a with
  | low i => exact lows i
  | high i => exact fixed i
  | old x =>
    have inv (i : Fin n) : e.symm (high i) = high i :=
      e.symm_apply_eq.mpr (fixed i).symm
    have le := (h _ _).mpr (grows h.symm inv (fun i ↦ e.symm_apply_eq.mpr (lows i).symm) x)
    rw [e.apply_symm_apply] at le
    exact le_antisymm le (grows h fixed lows x)

open FastCap FiniteT0 Rigidify Set

private def collapse : ComparableRetraction (Point w) X where
  r := tag
  i := old
  mr := tag_mono
  mi := fun _ _ h ↦ h
  fix _ := rfl
  comparable := Or.inr fun _ ↦ (le_old _ _).mpr le_rfl

theorem old_max (x : X) : IsMax (old x : Point w) ↔ IsMax x := by
  constructor
  · exact fun h y hy ↦ h (b := old y) hy
  · rintro h (y | i | i) hy
    · exact h (b := y) hy
    · exact False.elim hy
    · exact False.elim hy

private theorem noBeat (hn : ∀ x : X, IsMax x → ¬ IsMin x) :
    ∀ y : Point w, IsMax y → ¬ IsDownBeatPoint y := by
  rintro (x | i | i) hx
  · obtain ⟨i, rfl⟩ := abovePeak w x ((old_max _).mp hx)
    rintro ⟨z,hz,big⟩
    have hl := big _ (peak_lt i)
    apply hn _ ((old_max _).mp hx)
    intro a ha
    by_contra h
    have hb := big (old a) (lt_of_le_not_ge ha h)
    cases z with
    | old y => exact hz.not_ge hl
    | high j => exact False.elim hb
    | low j => exact False.elim hb
  · exact ((edge_lt i).not_ge (hx (edge_lt i).le)).elim
  · exact ((peak_lt i).not_ge (hx (peak_lt i).le)).elim

instance : TopologicalSpace (Point w) := Topology.upperSet _
instance : Topology.IsUpperSet (Point w) := ⟨rfl⟩

/-- Separate the original points, valleys and peaks. -/
def corresponding (w : Walk X n) : Point w ≃ X ⊕ Fin n ⊕ Fin n where
  toFun
    | Point.old x => .inl x
    | low i => .inr (.inl i)
    | high i => .inr (.inr i)
  invFun
    | .inl x => old x
    | .inr (.inl i) => low i
    | .inr (.inr i) => high i
  left_inv := by rintro (_ | _ | _) <;> rfl
  right_inv := by rintro (_ | _ | _) <;> rfl

instance [Finite X] : Finite (Point w) := Finite.of_injective _ (corresponding w).injective

variable [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
theorem agrees (w : Walk X n) {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (hd : r 12 = false) (hc : r 13 = true) :
    ∀ i, (coordinate i).holds (Decoration (Point w) {x | ¬ IsMax x}) ↔
      decoratedRow r true true true true i = true := by
  classical
  choose f hf using (fun x ↦ (w.covers x).imp fun _ h ↦ h.choose_spec.1)
  let leaf (x : X) : Point w := low (f x)
  have inj {a b : X} (ma : IsMin a) (mb : IsMin b) (h : leaf a = leaf b) : a = b :=
    (ma.eq_of_ge (hf a)).trans ((congrArg w.peak (low.inj h)).trans (mb.eq_of_ge (hf b)).symm)
  have below {a x : X} (ha : a ≤ x) : leaf a ≤ old x :=
    le_trans (edge_lt (f a)).le ((le_old _ _).mpr ((hf a).trans ha))
  have nn : ¬ NormalSpace X := fun hh ↦ Bool.false_ne_true (hn.symm.trans ((h 8).mp hh))
  have nn' : ¬ NormalSpace (Point w) := by
    intro hh
    apply nn
    apply normalSpace_iff_unique_minimum_below.mpr
    intro x a b ma mb ax bx
    exact inj ma mb (normalSpace_iff_unique_minimum_below.mp hh (old x) _ _
      (low_min _) (low_min _) (below ax) (below bx))
  have ne : ¬ ExtremallyDisconnected (Point w) := by
    intro hh
    apply Bool.false_ne_true (he.symm.trans ((h 11).mp ?_))
    apply extremallyDisconnected_iff_unique_maximum_above.mpr
    intro x a b ma mb xa xb
    exact old.inj (extremallyDisconnected_iff_unique_maximum_above.mp hh (old x) _ _
      ((old_max a).mpr ma) ((old_max b).mpr mb) xa xb)
  have nd : ¬ DimAtMostOneSpace (Point w) := by
    intro hh
    apply Bool.false_ne_true (hd.symm.trans ((h 12).mp ?_))
    apply FinitePoset.dimAtMostOneSpace_iff.mpr
    intro x
    refine le_trans ?_ (FinitePoset.dimAtMostOneSpace_iff.mp hh (old x))
    exact ncard_le_ncard_of_injOn leaf (fun a ha ↦ ⟨low_min _, below ha.2⟩)
      (fun _ ha _ hb ↦ inj ha.1 hb.1)
  have mid := (collapse (w := w)).row h nn' ne (iff_of_false nd (by simp [hd]))
    decide_eq_true_iff.symm decide_eq_true_iff.symm decide_eq_true_iff.symm decide_eq_true_iff.symm
  have : PreconnectedSpace X := (h 13).mpr hc
  let m : Marking (Point w) true [] :=
    ⟨Equiv.refl _, fun _ _ ↦ Iff.rfl, fun _ ↦ rfl, fun _ ↦ iff_of_true rfl rfl,
      by simp, fun e he _ x ↦ Or.inl (rigid e he x)⟩
  let final := m.semi (noBeat (noIsolated nn))
  let S := {x : Point w | ¬ IsMax x}
  have rig : OrderRigid (Decoration (Point w) S) := fun e he x ↦
    (final.orbit e he (by simp) x).elim id (fun h ↦ h.trans ((final.fixed x).mpr rfl))
  have : Nonempty X := by
    by_contra! hem
    exact nn inferInstance
  have fp : OrderAutomorphismFixedPointProperty (Decoration (Point w) S) :=
    fun e he ↦ ⟨of (old (Classical.arbitrary X)), rig e he _⟩
  have result := decorated (S := S) (rig := true) (ab := true) (semi := true) (hf := true)
    mid rfl rfl (iff_of_true rig rfl) (iff_of_true final.commutes rfl)
    (iff_of_true (Decoration.semiregularSpace fun _ ↦ Iff.rfl) rfl) (iff_of_true fp rfl)
  exact result


instance [DecidableLE X] : DecidableLE (Point w) := by
  rintro (a | i | i) (b | j | j) <;> change Decidable (rel _ _) <;>
    simp only [rel, edge] <;> infer_instance

/-- Enumerate the original points and both levels of the path. -/
def model (p : Model) (t : Walk p.carrier n) : Model where
  carrier := Point t
  width := p.width + (n + n)
  label := (corresponding t).toEmbedding.trans
    ((p.label.sumMap finSumFinEquiv.toEmbedding).trans finSumFinEquiv.toEmbedding)
  points := p.points.map old ++ ((List.finRange n).map low ++ (List.finRange n).map high)
  nodup := by
    refine List.nodup_append.mpr ⟨p.nodup.map (fun _ _ e ↦ old.inj e),
      List.nodup_append.mpr ⟨(List.nodup_finRange _).map (fun _ _ e ↦ low.inj e),
        (List.nodup_finRange _).map (fun _ _ e ↦ high.inj e), ?_⟩, ?_⟩
    · simp only [List.mem_map, List.mem_finRange, true_and, ne_eq, forall_exists_index,
        forall_apply_eq_imp_iff, reduceCtorEq, not_false_eq_true, implies_true]
    · simp only [List.mem_map, List.mem_append, List.mem_finRange, true_and, ne_eq,
        forall_exists_index, and_imp, forall_apply_eq_imp_iff₂]
      rintro a _ b (⟨i, rfl⟩ | ⟨i, rfl⟩) <;> simp
  complete z := by cases z <;> simp [p.complete]
  maxDec
    | Point.old x => @decidable_of_iff _ _ (old_max x).symm (p.maxDec x)
    | low i => isFalse fun h ↦ (edge_lt i).not_ge (h (edge_lt i).le)
    | high i => isFalse fun h ↦ (peak_lt i).not_ge (h (peak_lt i).le)

/-- A list of base labels for the peaks, the intervening valleys and a right inverse. -/
structure Data (c : Code) (n : ℕ) where
  /-- Labels for the peaks. -/
  peaks : List ℕ
  /-- Labels for the valleys. -/
  valleys : List ℕ
  /-- For each original point, an index where the path visits it. -/
  visits : List ℕ

variable {c : Code}

/-- Decode a label, mapping out-of-range values back into the carrier. -/
def readPoint (hc : 0 < c.n) (s : List ℕ) (i : ℕ) : c.Space :=
  ⟨s[i]?.getD 0 % c.n, Nat.mod_lt _ hc⟩

/-- Validate a path by checking adjacent comparisons and a right inverse. -/
def Data.walk (d : Data c n) (hc : 0 < c.n) (hn : 0 < n)
    (steps : ∀ i : Fin n, readPoint hc d.valleys i ≤ readPoint hc d.peaks i ∧
      (i.val + 1 < n → readPoint hc d.valleys i ≤ readPoint hc d.peaks (i.val + 1)))
    (covers : ∀ x : Fin c.n, (readPoint hc d.peaks (d.visits[x.val]?.getD 0 % n)).val = x.val) :
    Walk c.Space n where
  peak i := readPoint hc d.peaks i
  valley i := readPoint hc d.valleys i
  steps i j h := by
    rcases h with h | h
    · rw [← h]; exact (steps i).1
    · rw [← h]; exact (steps i).2 (h.symm ▸ j.isLt)
  covers x := by
    let i : Fin n := ⟨_, Nat.mod_lt (d.visits[x.val]?.getD 0) hn⟩
    have eq : readPoint hc d.peaks i = x :=
      Code.equivFin.injective (Fin.ext (covers (Code.equivFin x)))
    exact ⟨i, i, eq.le, Or.inl eq⟩

/-- A path below the input followed by leaves above the nonmaximal points. -/
def certified {u v : ℕ} (h : c.RealisesWord32 u) (d : Data c n)
    (hc : 0 < c.n) (hn : 0 < n)
    (steps : ∀ i : Fin n, readPoint hc d.valleys i ≤ readPoint hc d.peaks i ∧
      (i.val + 1 < n → readPoint hc d.valleys i ≤ readPoint hc d.peaks (i.val + 1)))
    (covers : ∀ x : Fin c.n, (readPoint hc d.peaks (d.visits[x.val]?.getD 0 % n)).val = x.val)
    (ok : u.testBit 8 = false ∧ u.testBit 11 = false ∧ u.testBit 12 = false ∧
      u.testBit 13 = true ∧ (1024 ||| Rigidify.word u) = v) : Certified v := by
  let w := d.walk hc hn steps covers
  let p := model (.ofCode c) w
  refine ⟨p.decorate {x | ¬ IsMax x} (fun x ↦ @instDecidableNot _ (p.maxDec x)), ?_⟩
  obtain ⟨a,b,e,f,rfl⟩ := ok
  unfold Model.Realises
  rw [← Rigidify.semi_eq]
  exact agrees w h a b e f

assert_standard_axioms certified


/-- Read an index in the enumeration of a nonempty model. -/
def index (p : Model) (hp : 0 < p.size) (s : List ℕ) (i : ℕ) : Fin p.size :=
  ⟨s[i]?.getD 0 % p.size, Nat.mod_lt _ hp⟩

/-- Check a path against an arbitrary model using indices in its enumeration. -/
def flexibleWalk (p : Model) (peaks valleys visits below : List ℕ)
    (hp : 0 < p.size) (hn : 0 < n)
    (adj : ∀ i : Fin n, p.point (index p hp valleys i) ≤ p.point (index p hp peaks i) ∧
      (i.val + 1 < n → p.point (index p hp valleys i) ≤ p.point (index p hp peaks (i.val + 1))))
    (all : ∀ j : Fin p.size,
      (index p hp peaks (visits[j.val]?.getD 0 % n) = j ∨
        index p hp valleys (visits[j.val]?.getD 0 % n) = j) ∧
      p.point (index p hp peaks (below[j.val]?.getD 0 % n)) ≤ p.point j) :
    Walk p.carrier n where
  peak i := p.point (index p hp peaks i)
  valley i := p.point (index p hp valleys i)
  steps i j h := by
    rcases h with h | h
    · rw [← h]; exact (adj i).1
    · rw [← h]; exact (adj i).2 (h.symm ▸ j.isLt)
  covers x := by
    obtain ⟨j, rfl⟩ := p.bijective_point.surjective x
    let i : Fin n := ⟨_, Nat.mod_lt (visits[j.val]?.getD 0) hn⟩
    let k : Fin n := ⟨_, Nat.mod_lt (below[j.val]?.getD 0) hn⟩
    exact ⟨k, i, (all j).2, (all j).1.imp (congrArg p.point) (congrArg p.point)⟩

/-- Check a path against an arbitrary model using indices in its enumeration. -/
def modelWalk (p : Model) (peaks valleys visits : List ℕ) (hp : 0 < p.size) (hn : 0 < n)
    (adj : ∀ i : Fin n, p.point (index p hp valleys i) ≤ p.point (index p hp peaks i) ∧
      (i.val + 1 < n → p.point (index p hp valleys i) ≤ p.point (index p hp peaks (i.val + 1))))
    (all : ∀ j : Fin p.size, index p hp peaks (visits[j.val]?.getD 0 % n) = j) :
    Walk p.carrier n :=
  flexibleWalk p peaks valleys visits visits hp hn adj
    (fun j ↦ ⟨Or.inl (all j), (congrArg p.point (all j)).le⟩)

end TopologyByExample.FinitePoset.Fence

end

end _Consolidated_007

-- Source: TopologyByExample.Wip.FiniteT0FullEdgePathCharts
section _Consolidated_008

/-!
# Chart arrows and edge holonomy in finite spaces

Let `X` be a partial order with the upper set topology, as for a finite T₀ space with its
specialization order. Its minimal open sets are the principal upper sets `Ici i`, which are
contractible. Any two paths in `Ici i` with the same endpoints are therefore homotopic in `X`,
and this file names the common class `chartArrow i`.

An *edge labelling* assigns to each strictly comparable pair `a < b` an element of a group `G`,
so that `a < b < c` gives `L(a, b) * L(b, c) = L(a, c)`. Such a labelling gives transition
functions `z ↦ ε(j, z) ε(i, z)⁻¹` on `Ici i ∩ Ici j`, where `ε(i, z)` is the label of `i ≤ z`
(trivial when `i = z`). They are locally constant, so they define a covering space with fibre
`G` (`TopologyByExample.FinitePoset.DiscreteTransitionSystem`), and its holonomy is a functor
from the fundamental groupoid to `G`. A path inside `Ici i` from `x` to `y` has holonomy
`ε(i, y)⁻¹ ε(i, x)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Set Topology

namespace TopologyByExample.FinitePoset.EdgePath

universe u v

variable (X : Type u) [PartialOrder X]

/-- The edges of the order complex: strictly comparable pairs, oriented upwards. -/
abbrev Edge : Type u := {p : X × X // p.1 < p.2}

variable {X}

section Label

variable {G : Type v} [Group G] (L : Edge X → G)

/-- The triangle condition `L(a, b) * L(b, c) = L(a, c)` for every chain `a < b < c`. -/
def IsCocycle : Prop :=
  ∀ (a b c : X) (hab : a < b) (hbc : b < c),
    L ⟨(a, b), hab⟩ * L ⟨(b, c), hbc⟩ = L ⟨(a, c), hab.trans hbc⟩

open scoped Classical in
/-- The label of a comparable pair `i ≤ z`, trivial when `i = z` (and, by convention, when
the pair is not comparable). -/
noncomputable def eps (i z : X) : G :=
  if h : i < z then L ⟨(i, z), h⟩ else 1

@[simp]
theorem eps_self (i : X) : eps L i i = 1 := by
  simp only [eps, lt_self_iff_false, ↓reduceDIte]

theorem eps_of_lt {i z : X} (h : i < z) : eps L i z = L ⟨(i, z), h⟩ := by
  simp only [eps, h, ↓reduceDIte]

theorem map_eps {H : Type*} [Group H] (f : G →* H) (i z : X) :
    f (eps L i z) = eps (fun e ↦ f (L e)) i z := by
  unfold eps
  split_ifs <;> simp

variable {L}

theorem eps_mul (hL : IsCocycle L) {i w z : X} (hiw : i ≤ w) (hwz : w ≤ z) :
    eps L i w * eps L w z = eps L i z := by
  rcases hiw.eq_or_lt with rfl | hiw
  · simp only [eps_self, one_mul]
  rcases hwz.eq_or_lt with rfl | hwz
  · simp only [eps_self, mul_one]
  rw [eps_of_lt L hiw, eps_of_lt L hwz, eps_of_lt L (hiw.trans hwz)]
  exact hL _ _ _ hiw hwz

end Label

theorem iUnion_Ici : (⋃ i : X, Ici i) = univ :=
  eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, le_refl x⟩

variable [TopologicalSpace X]

/-- A path in `X` lying in `Ici i`, as a path in the subspace. -/
def liftPath (i : X) {x y : X} (γ : Path x y) (hγ : range γ ⊆ Ici i) :
    Path (⟨x, hγ ⟨0, γ.source⟩⟩ : Ici i) ⟨y, hγ ⟨1, γ.target⟩⟩ where
  toFun t := ⟨γ t, hγ (mem_range_self t)⟩
  continuous_toFun := γ.continuous.subtype_mk _
  source' := Subtype.ext γ.source
  target' := Subtype.ext γ.target

theorem liftPath_map (i : X) {x y : X} (γ : Path x y) (hγ : range γ ⊆ Ici i) :
    (liftPath i γ hγ).map continuous_subtypeVal = γ :=
  Path.ext (funext fun _ ↦ rfl)

variable [Topology.IsUpperSet X]

theorem isOpen_Ici' (i : X) : IsOpen (Ici i) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici i)

instance simplyConnectedSpace_Ici (i : X) : SimplyConnectedSpace (Ici i) := by
  have := contractibleSpace_Ici i
  infer_instance

section Chart

/-- Two paths in a principal upper set with the same endpoints are homotopic. -/
theorem homotopic_of_range_subset_Ici (i : X) {x y : X} (γ₁ γ₂ : Path x y)
    (h₁ : range γ₁ ⊆ Ici i) (h₂ : range γ₂ ⊆ Ici i) : γ₁.Homotopic γ₂ := by
  have h := (SimplyConnectedSpace.paths_homotopic (liftPath i γ₁ h₁)
    (liftPath i γ₂ h₂)).map ⟨Subtype.val, continuous_subtypeVal⟩
  rwa [liftPath_map, liftPath_map] at h

/-- The canonical path in `Ici i` between two of its points. -/
noncomputable def chartPath (i : X) {x y : X} (hx : i ≤ x) (hy : i ≤ y) : Path x y :=
  (PathConnectedSpace.somePath (⟨x, hx⟩ : Ici i) ⟨y, hy⟩).map continuous_subtypeVal

theorem range_chartPath_subset (i : X) {x y : X} (hx : i ≤ x) (hy : i ≤ y) :
    range (chartPath i hx hy) ⊆ Ici i := by
  rintro _ ⟨t, rfl⟩
  exact Subtype.prop (PathConnectedSpace.somePath (⟨x, hx⟩ : Ici i) ⟨y, hy⟩ t)

/-- The common homotopy class of the paths in `Ici i` from `x` to `y`. -/
noncomputable def chartArrow (i : X) {x y : X} (hx : i ≤ x) (hy : i ≤ y) :
    FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y :=
  FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (chartPath i hx hy))

theorem fromPath_eq_chartArrow (i : X) {x y : X} (γ : Path x y) (hγ : range γ ⊆ Ici i) :
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ) =
      chartArrow i (hγ ⟨0, γ.source⟩) (hγ ⟨1, γ.target⟩) :=
  (FundamentalGroupoid.fromPath_eq_iff_homotopic _ _).mpr
    (homotopic_of_range_subset_Ici i _ _ hγ (range_chartPath_subset i _ _))

theorem chartArrow_self (i : X) {x : X} (hx : i ≤ x) : chartArrow i hx hx = 𝟙 _ := by
  have h : range (Path.refl x) ⊆ Ici i := by
    rintro _ ⟨t, rfl⟩
    exact hx
  exact (fromPath_eq_chartArrow i (Path.refl x) h).symm

@[reassoc]
theorem chartArrow_comp (i : X) {x y z : X} (hx : i ≤ x) (hy : i ≤ y) (hz : i ≤ z) :
    chartArrow i hx hy ≫ chartArrow i hy hz = chartArrow i hx hz := by
  have h : range ((chartPath i hx hy).trans (chartPath i hy hz)) ⊆ Ici i := by
    rw [Path.trans_range]
    exact union_subset (range_chartPath_subset i _ _) (range_chartPath_subset i _ _)
  exact fromPath_eq_chartArrow i _ h

theorem chartArrow_of_le {i j : X} (hij : i ≤ j) {x y : X} (hx : j ≤ x) (hy : j ≤ y) :
    chartArrow j hx hy = chartArrow i (hij.trans hx) (hij.trans hy) :=
  fromPath_eq_chartArrow i _ ((range_chartPath_subset j hx hy).trans (Ici_subset_Ici.mpr hij))

theorem chartArrow_comp_chartArrow_swap (i : X) {x y : X} (hx : i ≤ x) (hy : i ≤ y) :
    chartArrow i hx hy ≫ chartArrow i hy hx = 𝟙 _ := by
  rw [chartArrow_comp, chartArrow_self]

theorem inv_chartArrow (i : X) {x y : X} (hx : i ≤ x) (hy : i ≤ y) :
    inv (chartArrow i hx hy) = chartArrow i hy hx :=
  IsIso.inv_eq_of_hom_inv_id (chartArrow_comp_chartArrow_swap i hx hy)

end Chart

section Holonomy

variable {G : Type v} [Group G] {L : Edge X → G}

/-- The transition functions of an edge labelling, for the cover by principal upper sets. -/
noncomputable def transitionSystem [TopologicalSpace G] [DiscreteTopology G]
    (hL : IsCocycle L) : DiscreteTransitionSystem X X G where
  chart := Ici
  open_chart := isOpen_Ici'
  index := id
  mem_chart_index x := le_refl x
  transition i j z := eps L j z * (eps L i z)⁻¹
  transition_self _ _ _ := mul_inv_cancel _
  transition_comp _ _ _ _ _ := by group
  continuousOn_transition i j z hz := by
    apply ContinuousAt.continuousWithinAt
    refine (continuousAt_const (y := eps L j z * (eps L i z)⁻¹)).congr_of_eventuallyEq ?_
    filter_upwards [(isOpen_Ici' z).mem_nhds (le_refl z)] with w hw
    rw [← eps_mul hL hz.2 hw, ← eps_mul hL hz.1 hw]
    group

/-- The holonomy functor of an edge labelling. -/
noncomputable def holonomy (hL : IsCocycle L) : FundamentalGroupoid X ⥤ SingleObj G :=
  letI : TopologicalSpace G := ⊥
  haveI : DiscreteTopology G := ⟨rfl⟩
  (transitionSystem hL).holonomy

theorem holonomy_map_fromPath (hL : IsCocycle L) {x y : X} (γ : Path x y) (i : X)
    (hγ : range γ ⊆ Ici i) :
    ((holonomy hL).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) : G) =
      (eps L i y)⁻¹ * eps L i x := by
  let : TopologicalSpace G := ⊥
  have : DiscreteTopology G := ⟨rfl⟩
  rw [holonomy, DiscreteTransitionSystem.holonomy_of_range_subset_chart _ γ i hγ]
  change (eps L y y * (eps L i y)⁻¹) * (eps L i x * (eps L x x)⁻¹) = _
  simp only [eps_self, one_mul, inv_one, mul_one]

theorem holonomy_map_chartArrow (hL : IsCocycle L) (i : X) {x y : X} (hx : i ≤ x)
    (hy : i ≤ y) :
    ((holonomy hL).map (chartArrow i hx hy) : G) = (eps L i y)⁻¹ * eps L i x :=
  holonomy_map_fromPath hL _ i (range_chartPath_subset i hx hy)

end Holonomy

end TopologyByExample.FinitePoset.EdgePath

end

end _Consolidated_008

-- Source: TopologyByExample.Wip.FiniteT0FullEdgePath
section _Consolidated_009

/-!
# The edge-path presentation of the fundamental group of a finite space

Let `X` be a partial order with the upper set topology; for instance a finite T₀ space with
its specialization order. Its fundamental group at `x₀` has the following presentation:

* one generator `e_ab` for each strictly comparable pair `a < b`;
* one relator `e_ab e_bc e_ac⁻¹` for each chain `a < b < c`;
* one relator `e` for each edge `e` of a chosen spanning tree of the comparability graph.

This is the classical edge-path description of the fundamental group. Barmak, *Algebraic
Topology of Finite Topological Spaces and Applications*, LNM 2032, §2.4 (Theorem 2.4.3 and
Corollary 2.4.4), identifies `π₁(X, x₀)` with the edge-path group of the order complex `K(X)`,
using the isomorphism between edge-path groups and fundamental groups of simplicial complexes
(Spanier, *Algebraic Topology*, §3.6, Corollary 3.6.17; not checked against the source).
Killing the edges of a spanning tree is the standard passage from the edge-path groupoid to a
presentation of its vertex group. The proof here does not pass through the order complex: it
works directly with the open cover of `X` by its minimal open sets.

The spanning tree is given as a `RootedTree`: a parent function and a depth function, with
each point other than the root comparable with, and deeper than, its parent. For a finite
space with decidable order, the generators, the relators and the tree conditions are all
finite and decidable.

## Main definitions and results

* `TopologyByExample.FinitePoset.EdgePath.RootedTree`: a rooted spanning tree of the
  comparability graph.
* `TopologyByExample.FinitePoset.EdgePath.EdgePathGroup`: the presented group above.
* `TopologyByExample.FinitePoset.EdgePath.fundamentalGroupMulEquiv`: the isomorphism
  `FundamentalGroup X x₀ ≃* EdgePathGroup T`, whose inverse sends `e_ab` to the class of the loop
  that runs from `x₀` to `b` in the tree, from `b` down to `a`, and back to `x₀` in the tree
  (`TopologyByExample.FinitePoset.EdgePath.fundamentalGroupMulEquiv_symm_gen`).

Spanning trees exist in every connected space of this kind; see
`TopologyByExample.FinitePoset.EdgePath.exists_fundamentalGroup_mulEquiv` and its finite T₀
form `TopologyByExample.FinitePoset.EdgePath.FiniteT0.exists_fundamentalGroup_mulEquiv`.

## Proof

The map to the fundamental group sends each generator to the loop above; the triangle
relators hold because a chain `a < b < c` lies in the contractible open set `Ici a`, and the
tree relators hold by the choice of the routes in the tree. The inverse is the holonomy of
the covering space with fibre the presented group whose transition functions are given by
the generators (`TopologyByExample.FinitePoset.EdgePath.holonomy`). One composite is the
identity on generators; the other is checked on paths inside a single minimal open set,
which suffices by the van Kampen induction principle
`TopologyByExample.FinitePoset.fundamentalGroupoid_functor_ext_of_openCover`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Set Topology

namespace TopologyByExample.FinitePoset.EdgePath

universe u

variable (X : Type u) [PartialOrder X]

/-- Strict chains `a < b < c`: the triangles of the order complex. -/
abbrev Triangle : Type u := {t : X × X × X // t.1 < t.2.1 ∧ t.2.1 < t.2.2}

variable {X}

/-- The relator `e_ab e_bc e_ac⁻¹` of a triangle `a < b < c`. -/
def triangleRelator : Triangle X → FreeGroup (Edge X)
  | ⟨(a, b, c), hab, hbc⟩ =>
    FreeGroup.of ⟨(a, b), hab⟩ * FreeGroup.of ⟨(b, c), hbc⟩ *
      (FreeGroup.of ⟨(a, c), hab.trans hbc⟩)⁻¹

/-- A spanning tree of the comparability graph, rooted at `x₀`: every other point is
comparable with its parent and has larger depth, so that following parents leads to `x₀`. -/
structure RootedTree (x₀ : X) where
  /-- The parent of a point; its value at the root is irrelevant. -/
  parent : X → X
  /-- A depth function, decreasing along parents. -/
  depth : X → ℕ
  comparable : ∀ v, v ≠ x₀ → parent v < v ∨ v < parent v
  depth_lt : ∀ v, v ≠ x₀ → depth (parent v) < depth v

namespace RootedTree

variable {x₀ : X} (T : RootedTree x₀) [DecidableLT X]

/-- The edge joining a point other than the root to its parent. -/
def edge (v : X) (hv : v ≠ x₀) : Edge X :=
  if h : T.parent v < v then ⟨(T.parent v, v), h⟩
  else ⟨(v, T.parent v), (T.comparable v hv).resolve_left h⟩

/-- The relators of the edge-path presentation, indexed by the triangles and by the points
other than the root (one tree edge each). -/
def relator : Triangle X ⊕ {v : X // v ≠ x₀} → FreeGroup (Edge X)
  | .inl t => triangleRelator t
  | .inr ⟨v, hv⟩ => FreeGroup.of (T.edge v hv)

/-- The set of relators of the edge-path presentation. -/
def relators : Set (FreeGroup (Edge X)) := range T.relator

end RootedTree

/-- The edge-path group: generated by the strictly comparable pairs, subject to the triangle
relators and to the tree edges. -/
abbrev EdgePathGroup {x₀ : X} (T : RootedTree x₀) [DecidableLT X] : Type u :=
  PresentedGroup T.relators

section Group

variable {x₀ : X} (T : RootedTree x₀) [DecidableLT X]

/-- The generator of the edge-path group attached to a strictly comparable pair. -/
abbrev gen (e : Edge X) : EdgePathGroup T := PresentedGroup.of e

theorem isCocycle_gen : IsCocycle (gen T) := by
  intro a b c hab hbc
  have h : (PresentedGroup.mk T.relators) (triangleRelator ⟨(a, b, c), hab, hbc⟩) = 1 :=
    PresentedGroup.one_of_mem ⟨.inl ⟨(a, b, c), hab, hbc⟩, rfl⟩
  simp only [triangleRelator, map_mul, map_inv] at h
  exact mul_inv_eq_one.mp h

theorem gen_edge (v : X) (hv : v ≠ x₀) : gen T (T.edge v hv) = 1 :=
  PresentedGroup.one_of_mem ⟨.inr ⟨v, hv⟩, rfl⟩

end Group

namespace RootedTree

variable {x₀ : X} (T : RootedTree x₀)

/-- The lower of a point and its parent: both lie in its principal upper set. -/
noncomputable def base (v : X) : X := by
  classical
  exact if T.parent v < v then T.parent v else v

theorem base_le_parent (v : X) (hv : v ≠ x₀) : T.base v ≤ T.parent v := by
  unfold base
  split_ifs with h
  · exact le_rfl
  · exact ((T.comparable v hv).resolve_left h).le

theorem base_le_self (v : X) : T.base v ≤ v := by
  unfold base
  split_ifs with h
  · exact h.le
  · exact le_rfl

end RootedTree

variable [TopologicalSpace X] [Topology.IsUpperSet X]

namespace RootedTree

variable {x₀ : X} (T : RootedTree x₀)

/-- The step from the parent of a point to the point, inside a minimal open set. -/
noncomputable def step (v : X) (hv : v ≠ x₀) :
    FundamentalGroupoid.mk (T.parent v) ⟶ FundamentalGroupoid.mk v :=
  chartArrow (T.base v) (T.base_le_parent v hv) (T.base_le_self v)

open scoped Classical in
/-- The route from the root to a point along the tree. -/
noncomputable def route (v : X) : FundamentalGroupoid.mk x₀ ⟶ FundamentalGroupoid.mk v :=
  if h : v = x₀ then eqToHom (by rw [h]) else route (T.parent v) ≫ T.step v h
termination_by T.depth v
decreasing_by exact T.depth_lt v h

theorem route_root : T.route x₀ = 𝟙 _ := by
  rw [route, dite_eq_left_of_eq_true (eq_self x₀), eqToHom_refl]

theorem route_of_ne (v : X) (hv : v ≠ x₀) : T.route v = T.route (T.parent v) ≫ T.step v hv := by
  rw [route, dite_eq_right_of_eq_false (eq_false hv)]

end RootedTree

section Maps

variable {x₀ : X} (T : RootedTree x₀)

/-- The loop at `x₀` attached to a strictly comparable pair `a < b`: along the tree to `b`,
down to `a` in `Ici a`, and back along the tree. -/
noncomputable def edgeLoop : Edge X → FundamentalGroup X x₀
  | ⟨(a, b), h⟩ => End.of (T.route b ≫ chartArrow a h.le le_rfl ≫ inv (T.route a))

/-- The loop attached to `i ≤ z`, trivial when `i = z`. -/
theorem edgeLoop_eps {i z : X} (h : i ≤ z) :
    eps (edgeLoop T) i z = End.of (T.route z ≫ chartArrow i h le_rfl ≫ inv (T.route i)) := by
  rcases h.eq_or_lt with rfl | h
  · rw [eps_self, chartArrow_self]
    apply End.ext
    simp only [End.one_asHom, Category.id_comp, IsIso.hom_inv_id]
  · rw [eps_of_lt _ h]
    rfl

theorem isCocycle_edgeLoop : IsCocycle (edgeLoop T) := by
  intro a b c hab hbc
  apply End.ext
  simp only [edgeLoop, End.mul_asHom, Category.assoc, IsIso.inv_hom_id_assoc]
  rw [← Category.assoc (chartArrow b _ _), chartArrow_of_le hab.le hbc.le le_rfl,
    chartArrow_comp]

variable [DecidableLT X]

theorem edgeLoop_edge (v : X) (hv : v ≠ x₀) : edgeLoop T (T.edge v hv) = 1 := by
  apply End.ext
  unfold RootedTree.edge
  have hs := T.route_of_ne v hv
  unfold RootedTree.step RootedTree.base at hs
  split_ifs with h
  · simp only [h, ite_true] at hs
    simp only [edgeLoop, hs, Category.assoc, chartArrow_comp_assoc, chartArrow_self,
        Category.id_comp, IsIso.hom_inv_id, End.one_asHom]
  · simp only [h, ite_false] at hs
    simp only [edgeLoop, hs, IsIso.inv_comp, IsIso.hom_inv_id_assoc, IsIso.hom_inv_id,
        End.one_asHom]

/-- The map from the edge-path group to the fundamental group. -/
noncomputable def toFundamentalGroup : EdgePathGroup T →* FundamentalGroup X x₀ :=
  PresentedGroup.toGroup (f := edgeLoop T) (rels := T.relators) <| by
    rintro _ ⟨r | ⟨v, hv⟩, rfl⟩
    · obtain ⟨⟨a, b, c⟩, hab, hbc⟩ := r
      simp only [RootedTree.relator, triangleRelator, map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [isCocycle_edgeLoop T a b c hab hbc, mul_inv_cancel]
    · simp only [RootedTree.relator, FreeGroup.lift_apply_of]
      exact edgeLoop_edge T v hv

@[simp]
theorem toFundamentalGroup_gen (e : Edge X) : toFundamentalGroup T (gen T e) = edgeLoop T e :=
  PresentedGroup.toGroup.of _

/-- The holonomy of the covering space defined by the generators of the edge-path group. -/
noncomputable def ofFundamentalGroup : FundamentalGroup X x₀ →* EdgePathGroup T where
  toFun g := (holonomy (isCocycle_gen T)).map g.asHom
  map_one' := (holonomy (isCocycle_gen T)).map_id _
  map_mul' g h := (holonomy (isCocycle_gen T)).map_comp h.asHom g.asHom

theorem holonomy_route (v : X) : ((holonomy (isCocycle_gen T)).map (T.route v) :
    EdgePathGroup T) = (1 : EdgePathGroup T) := by
  induction hd : T.depth v using Nat.strong_induction_on generalizing v with
  | _ n ih =>
    by_cases hv : v = x₀
    · subst v
      rw [T.route_root]
      exact (holonomy (isCocycle_gen T)).map_id _
    rw [T.route_of_ne v hv, Functor.map_comp, SingleObj.comp_as_mul,
      ih _ (hd ▸ T.depth_lt v hv) _ rfl]
    refine (mul_one (_ : EdgePathGroup T)).trans ?_
    rw [RootedTree.step, holonomy_map_chartArrow]
    have he := gen_edge T v hv
    unfold RootedTree.edge at he
    unfold RootedTree.base
    split_ifs with h
    · simp only [h, ↓reduceDIte] at he
      simp only [eps_of_lt _ h, he, inv_one, eps_self, mul_one]
    · simp only [h, ↓reduceDIte] at he
      simp only [eps_self, inv_one, eps_of_lt _ ((T.comparable v hv).resolve_left h), he, mul_one]

theorem ofFundamentalGroup_toFundamentalGroup :
    (ofFundamentalGroup T).comp (toFundamentalGroup T) = MonoidHom.id _ := by
  apply PresentedGroup.ext
  rintro ⟨⟨a, b⟩, h⟩
  simp only [MonoidHom.comp_apply, toFundamentalGroup_gen, MonoidHom.id_apply]
  change ((holonomy (isCocycle_gen T)).map
    (T.route b ≫ chartArrow a h.le le_rfl ≫ inv (T.route a)) :
      EdgePathGroup T) = gen T ⟨(a, b), h⟩
  rw [Functor.map_comp, Functor.map_comp, Functor.map_inv, SingleObj.comp_as_mul,
    SingleObj.comp_as_mul, SingleObj.inv_as_inv, holonomy_route, holonomy_route,
    holonomy_map_chartArrow, eps_self, eps_of_lt _ h]
  change (1 : EdgePathGroup T) * gen T ⟨(a, b), h⟩ * 1 = gen T ⟨(a, b), h⟩
  simp only [one_mul, mul_one]

/-- Conjugation by the tree routes, as a functor to the fundamental group. -/
noncomputable def routeConj : FundamentalGroupoid X ⥤ SingleObj (FundamentalGroup X x₀) where
  obj _ := SingleObj.star _
  map {x y} γ := End.of (T.route x.as ≫ γ ≫ inv (T.route y.as))
  map_id x := by
    apply End.ext
    simp only [Category.id_comp, IsIso.hom_inv_id]
    rfl
  map_comp f g := by
    apply End.ext
    rw [SingleObj.comp_as_mul, End.mul_asHom]
    simp only [Category.assoc, IsIso.inv_hom_id_assoc]

theorem toFundamentalGroup_ofFundamentalGroup :
    (toFundamentalGroup T).comp (ofFundamentalGroup T) = MonoidHom.id _ := by
  have hF : holonomy (isCocycle_gen T) ⋙ SingleObj.mapHom _ _ (toFundamentalGroup T) =
      routeConj T := by
    apply fundamentalGroupoid_functor_ext_of_openCover (fun i : X ↦ Ici i) isOpen_Ici' iUnion_Ici
    intro i x y γ hγ
    have hx : i ≤ x := hγ ⟨0, γ.source⟩
    have hy : i ≤ y := hγ ⟨1, γ.target⟩
    change toFundamentalGroup T ((holonomy (isCocycle_gen T)).map _) = _
    rw [holonomy_map_fromPath _ γ i hγ, map_mul, map_inv, map_eps, map_eps]
    simp only [toFundamentalGroup_gen]
    rw [edgeLoop_eps T hx, edgeLoop_eps T hy]
    apply End.ext
    change (T.route x ≫ chartArrow i hx le_rfl ≫ inv (T.route i)) ≫
        Groupoid.inv (T.route y ≫ chartArrow i hy le_rfl ≫ inv (T.route i)) =
      T.route x ≫ FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ) ≫
        inv (T.route y)
    rw [fromPath_eq_chartArrow i γ hγ, Groupoid.inv_eq_inv]
    simp only [IsIso.inv_comp, IsIso.inv_inv, inv_chartArrow, Category.assoc,
        IsIso.inv_hom_id_assoc, chartArrow_comp_assoc]
  refine MonoidHom.ext fun g ↦ ?_
  have h := congrArg (fun F ↦ (F.map g.asHom : FundamentalGroup X x₀)) hF
  change toFundamentalGroup T ((holonomy (isCocycle_gen T)).map g.asHom) =
    End.of (T.route x₀ ≫ g.asHom ≫ inv (T.route x₀)) at h
  rw [MonoidHom.comp_apply, MonoidHom.id_apply]
  change toFundamentalGroup T ((holonomy (isCocycle_gen T)).map g.asHom) = g
  rw [h]
  apply End.ext
  simp only [RootedTree.route_root, IsIso.inv_id, Category.comp_id, Category.id_comp]

/-- **Edge-path presentation of the fundamental group.** The fundamental group of a partial
order with the upper set topology is the edge-path group of a rooted spanning tree. -/
noncomputable def fundamentalGroupMulEquiv : FundamentalGroup X x₀ ≃* EdgePathGroup T :=
  MonoidHom.toMulEquiv (ofFundamentalGroup T) (toFundamentalGroup T)
    (toFundamentalGroup_ofFundamentalGroup T) (ofFundamentalGroup_toFundamentalGroup T)

@[simp]
theorem fundamentalGroupMulEquiv_symm_gen (e : Edge X) :
    (fundamentalGroupMulEquiv T).symm (gen T e) = edgeLoop T e :=
  toFundamentalGroup_gen T e

end Maps

end TopologyByExample.FinitePoset.EdgePath

end

end _Consolidated_009

-- Source: TopologyByExample.Wip.FiniteT0FullEdgePathTree
section _Consolidated_010

/-!
# Spanning trees of the comparability graph

In a partial order with the upper set topology, the set of points joined to a given point by
a chain of comparabilities is both an upper set and a lower set, hence open and closed. In a
connected space the comparability graph is therefore connected, and the graph distance to a
root gives a rooted spanning tree (`TopologyByExample.FinitePoset.EdgePath.RootedTree`): each
other point is adjacent to a point nearer the root. Together with
`TopologyByExample.FinitePoset.EdgePath.fundamentalGroupMulEquiv` this presents the
fundamental group of every connected finite T₀ space by its edge-path group.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FinitePoset.EdgePath

universe u

variable (X : Type u) [PartialOrder X]

/-- The comparability graph: distinct points are adjacent when they are comparable. -/
def comparabilityGraph : SimpleGraph X := SimpleGraph.fromRel (· < ·)

variable {X}

theorem comparabilityGraph_adj_iff {a b : X} :
    (comparabilityGraph X).Adj a b ↔ a < b ∨ b < a := by
  rw [comparabilityGraph, SimpleGraph.fromRel_adj]
  exact ⟨fun h ↦ h.2, fun h ↦ ⟨by rcases h with h | h <;> [exact h.ne; exact h.ne'], h⟩⟩

/-- A point other than the root has a comparable neighbour nearer the root. -/
theorem exists_parent {x₀ v : X} (hr : (comparabilityGraph X).Reachable v x₀) (hv : v ≠ x₀) :
    ∃ w, (w < v ∨ v < w) ∧
      (comparabilityGraph X).dist w x₀ < (comparabilityGraph X).dist v x₀ := by
  obtain ⟨p, hp⟩ := hr.exists_walk_length_eq_dist
  cases p with
  | nil => exact absurd rfl hv
  | cons h q =>
    refine ⟨_, (comparabilityGraph_adj_iff.mp h).symm, ?_⟩
    have := SimpleGraph.dist_le q
    rw [SimpleGraph.Walk.length_cons] at hp
    omega

open scoped Classical in
/-- The rooted spanning tree given by the graph distance to the root. -/
noncomputable def RootedTree.ofReachable (x₀ : X)
    (h : ∀ v, (comparabilityGraph X).Reachable v x₀) : RootedTree x₀ where
  parent v := if hv : v = x₀ then v else (exists_parent (h v) hv).choose
  depth v := (comparabilityGraph X).dist v x₀
  comparable v hv := by
    simp only [hv, ↓reduceDIte]
    exact (exists_parent (h v) hv).choose_spec.1
  depth_lt v hv := by
    simp only [hv, ↓reduceDIte]
    exact (exists_parent (h v) hv).choose_spec.2

variable [TopologicalSpace X] [Topology.IsUpperSet X]

/-- In a preconnected space every point is joined to every other by a chain of
comparabilities. -/
theorem reachable_of_preconnectedSpace [PreconnectedSpace X] (v x₀ : X) :
    (comparabilityGraph X).Reachable v x₀ := by
  let S : Set X := {v | (comparabilityGraph X).Reachable v x₀}
  have step {a b : X} (hab : a ≤ b ∨ b ≤ a) (ha : a ∈ S) : b ∈ S := by
    rcases eq_or_ne a b with rfl | hne
    · exact ha
    have hadj : (comparabilityGraph X).Adj b a := comparabilityGraph_adj_iff.mpr <| by
      rcases hab with hab | hab
      · exact Or.inr (hab.lt_of_ne hne)
      · exact Or.inl (hab.lt_of_ne hne.symm)
    exact hadj.reachable.trans ha
  have hS : IsClopen S :=
    ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr fun _ _ hab ha ↦ step (Or.inr hab) ha,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ hab ha ↦ step (Or.inl hab) ha⟩
  rcases isClopen_iff.mp hS with h | h
  · exact absurd (h ▸ SimpleGraph.Reachable.refl x₀ : x₀ ∈ (∅ : Set X)) (notMem_empty _)
  · exact (h ▸ mem_univ v : v ∈ S)

/-- A preconnected space has a rooted spanning tree at each point. -/
theorem nonempty_rootedTree [PreconnectedSpace X] (x₀ : X) : Nonempty (RootedTree x₀) :=
  ⟨RootedTree.ofReachable x₀ fun v ↦ reachable_of_preconnectedSpace v x₀⟩

/-- **Edge-path presentation.** The fundamental group of a preconnected partial order with
the upper set topology is presented by its edge-path group, for some rooted spanning tree. -/
theorem exists_fundamentalGroup_mulEquiv [PreconnectedSpace X] [DecidableLT X] (x₀ : X) :
    ∃ T : RootedTree x₀, Nonempty (FundamentalGroup X x₀ ≃* EdgePathGroup T) :=
  let T := (nonempty_rootedTree x₀).some
  ⟨T, ⟨fundamentalGroupMulEquiv T⟩⟩

/-- **Edge-path presentation for finite spaces.** The fundamental group of a connected
finite T₀ space is presented by the edge-path group of its specialization order. -/
theorem FiniteT0.exists_fundamentalGroup_mulEquiv {Y : Type u} [TopologicalSpace Y] [Finite Y]
    [T0Space Y] [PreconnectedSpace Y] (y₀ : Y) :
    letI := specializationOrder Y
    ∃ T : RootedTree y₀,
      Nonempty (FundamentalGroup Y y₀ ≃* @EdgePathGroup Y _ y₀ T (Classical.decRel _)) := by
  let := specializationOrder Y
  have := TopologyByExample.FiniteT0.isUpperSet_specializationOrder Y
  let : DecidableLT Y := Classical.decRel _
  exact EdgePath.exists_fundamentalGroup_mulEquiv y₀

end TopologyByExample.FinitePoset.EdgePath

end

end _Consolidated_010

-- Source: TopologyByExample.Wip.FiniteT0FullGroupCertWord
section _Consolidated_011

/-!
# Words, presentations and derivations for kernel-checked group certificates

Words in the free group on `Fin k` are encoded as lists of natural numbers: the letter `2 * s`
stands for the generator `s` and `2 * s + 1` for its inverse. A finite presentation `Pres` is a
number of generators together with a list of relator words, and `Pres.Group` is Mathlib's
`PresentedGroup` on the corresponding set of relators.

The words trivial in the presented group (the consequences of the relators) are those in the
normal closure of the relators (Lyndon–Schupp, *Combinatorial Group Theory*, Ch. II, §1), that
is, those freely equal to a product of conjugates of relators and their inverses. A
`Derivation` records such products in a reusable form: a table of words, beginning with the
relators, each later word (a *lemma*) being freely equal to a product of conjugates of earlier
words of the table and their inverses. Free equality is tested by pushing letters onto a stack and
cancelling adjacent inverse letters (`push`); only the soundness direction is needed, so no
normal-form theorem for free reduction is used. The checker `Derivation.check` is a Boolean
function suitable for `decide +kernel`, and `Derivation.elem_eq_one` is its soundness theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

/-! ### Boolean comparisons -/

theorem blt_false {a b : ℕ} (h : ¬ a < b) : Nat.blt a b = false := by
  cases h' : Nat.blt a b
  · rfl
  · simp only [Nat.blt_eq] at h'; omega

theorem blt_true {a b : ℕ} (h : a < b) : Nat.blt a b = true := by simpa only [Nat.blt_eq] using h

theorem beq_false {a b : ℕ} (h : a ≠ b) : Nat.beq a b = false := by
  cases h' : Nat.beq a b
  · rfl
  · simp only [Nat.beq_eq] at h'; omega

theorem beq_true {a b : ℕ} (h : a = b) : Nat.beq a b = true := by simpa only [Nat.beq_eq] using h

/-! ### Letters and words -/

/-- The inverse of a letter: `2 * s` and `2 * s + 1` are exchanged. -/
def inv (l : ℕ) : ℕ := l + 1 - 2 * (l % 2)

theorem inv_div_two (l : ℕ) : inv l / 2 = l / 2 := by unfold inv; omega

theorem inv_inv (l : ℕ) : inv (inv l) = l := by unfold inv; omega

/-- The element of the free group on `Fin k` named by a letter (`1` for letters out of range). -/
def letter (k l : ℕ) : FreeGroup (Fin k) :=
  if h : l / 2 < k then
    if l % 2 = 0 then FreeGroup.of ⟨l / 2, h⟩ else (FreeGroup.of ⟨l / 2, h⟩)⁻¹
  else 1

theorem letter_inv (k l : ℕ) : letter k (inv l) = (letter k l)⁻¹ := by
  unfold letter
  rw [inv_div_two]
  by_cases h : l / 2 < k
  · rcases Nat.mod_two_eq_zero_or_one l with h2 | h2
    · have : inv l % 2 = 1 := by unfold inv; omega
      simp only [h, ↓reduceDIte, this, one_ne_zero, ↓reduceIte, h2]
    · have : inv l % 2 = 0 := by unfold inv; omega
      simp only [h, ↓reduceDIte, this, ↓reduceIte, h2, one_ne_zero, _root_.inv_inv]
  · simp only [h, ↓reduceDIte, inv_one]

theorem letter_two_mul {k s : ℕ} (hs : s < k) : letter k (2 * s) = FreeGroup.of ⟨s, hs⟩ := by
  unfold letter
  have h1 : 2 * s / 2 = s := by omega
  simp only [h1, hs, dite_true]
  simp only [Nat.mul_mod_right, ↓reduceIte]

/-- The element of the free group named by a word. -/
def evalWord (k : ℕ) (w : List ℕ) : FreeGroup (Fin k) := (w.map (letter k)).prod

@[simp] theorem evalWord_nil (k : ℕ) : evalWord k [] = 1 := rfl

@[simp] theorem evalWord_cons (k l : ℕ) (w : List ℕ) :
    evalWord k (l :: w) = letter k l * evalWord k w := by
  simp only [evalWord, List.map_cons, List.prod_cons]

@[simp] theorem evalWord_append (k : ℕ) (u v : List ℕ) :
    evalWord k (u ++ v) = evalWord k u * evalWord k v := by
  simp only [evalWord, List.map_append, List.prod_append]

/-- The inverse of a word. -/
def invWord (w : List ℕ) : List ℕ := (w.map inv).reverse

@[simp] theorem evalWord_invWord (k : ℕ) (w : List ℕ) :
    evalWord k (invWord w) = (evalWord k w)⁻¹ := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    simp only [invWord, List.map_cons, List.reverse_cons, evalWord_append] at ih ⊢
    rw [ih]
    simp only [evalWord_cons, letter_inv, evalWord_nil, mul_one, mul_inv_rev]

/-- The word `w` repeated `n` times. -/
def powWord (w : List ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => w ++ powWord w n

@[simp] theorem evalWord_powWord (k : ℕ) (w : List ℕ) (n : ℕ) :
    evalWord k (powWord w n) = evalWord k w ^ n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [powWord, evalWord_append, ih, pow_succ']

/-- Equality of words, as a Boolean. -/
def wordBeq : List ℕ → List ℕ → Bool
  | [], [] => true
  | a :: u, b :: v => Nat.beq a b && wordBeq u v
  | _, _ => false

theorem eq_of_wordBeq : ∀ {u v : List ℕ}, wordBeq u v = true → u = v
  | [], [], _ => rfl
  | a :: u, b :: v, h => by
    simp only [wordBeq, Bool.and_eq_true, Nat.beq_eq] at h
    rw [h.1, eq_of_wordBeq h.2]
  | [], _ :: _, h => by simp only [wordBeq, Bool.false_eq_true] at h
  | _ :: _, [], h => by simp only [wordBeq, Bool.false_eq_true] at h

/-! ### Free reduction on a stack -/

/-- Push a letter onto a stack (the stack holds a word in reverse), cancelling against the top. -/
def push (s : List ℕ) (l : ℕ) : List ℕ :=
  match s with
  | [] => [l]
  | a :: t => bif Nat.beq (inv a) l then t else l :: a :: t

/-- The element represented by a stack. -/
def evalStack (k : ℕ) (s : List ℕ) : FreeGroup (Fin k) := evalWord k s.reverse

@[simp] theorem evalStack_nil (k : ℕ) : evalStack k [] = 1 := rfl

theorem evalStack_cons (k a : ℕ) (t : List ℕ) :
    evalStack k (a :: t) = evalStack k t * letter k a := by
  simp only [evalStack, List.reverse_cons, evalWord_append, evalWord_cons, evalWord_nil, mul_one]

theorem evalStack_push (k : ℕ) (s : List ℕ) (l : ℕ) :
    evalStack k (push s l) = evalStack k s * letter k l := by
  cases s with
  | nil => simp only [evalStack, push, List.reverse_cons, List.reverse_nil, List.nil_append,
      evalWord_cons, evalWord_nil, mul_one, one_mul]
  | cons a t =>
    simp only [push]
    cases h : Nat.beq (inv a) l
    · simp only [cond_eq_ite, Bool.false_eq_true, ↓reduceIte, evalStack_cons]
    · simp only [Nat.beq_eq] at h
      subst h
      simp only [cond_eq_ite, ↓reduceIte, evalStack_cons, letter_inv, mul_assoc, mul_inv_cancel,
          mul_one]

/-- Push every letter of a word. -/
def pushWord (s w : List ℕ) : List ℕ := w.foldl push s

theorem evalStack_pushWord (k : ℕ) (s w : List ℕ) :
    evalStack k (pushWord s w) = evalStack k s * evalWord k w := by
  induction w generalizing s with
  | nil => simp only [pushWord, List.foldl_nil, evalWord_nil, mul_one]
  | cons a w ih =>
    simp only [pushWord, List.foldl_cons] at ih ⊢
    rw [ih, evalStack_push]
    simp only [mul_assoc, evalWord_cons]

/-- Push the inverse of a word. -/
def pushInvWord (s w : List ℕ) : List ℕ := w.foldr (fun l t => push t (inv l)) s

theorem evalStack_pushInvWord (k : ℕ) (s w : List ℕ) :
    evalStack k (pushInvWord s w) = evalStack k s * (evalWord k w)⁻¹ := by
  induction w with
  | nil => simp only [pushInvWord, List.foldr_nil, evalWord_nil, inv_one, mul_one]
  | cons a w ih =>
    simp only [pushInvWord, List.foldr_cons] at ih ⊢
    rw [evalStack_push, ih, letter_inv]
    simp only [mul_assoc, evalWord_cons, mul_inv_rev]

/-! ### Products of conjugates -/

/-- A factor `conj * look src ^ (±1) * conj⁻¹` of a product of conjugates. -/
structure Factor where
  /-- The conjugating word. -/
  conj : List ℕ
  /-- The index of the conjugated word in the table. -/
  src : ℕ
  /-- Whether the conjugated word is inverted. -/
  neg : Bool

/-- Push a factor onto a stack. -/
def pushFactor (look : ℕ → List ℕ) (s : List ℕ) (f : Factor) : List ℕ :=
  pushInvWord
    (bif f.neg then pushInvWord (pushWord s f.conj) (look f.src)
      else pushWord (pushWord s f.conj) (look f.src)) f.conj

/-- The value of a factor in the free group. -/
def factorValue (k : ℕ) (look : ℕ → List ℕ) (f : Factor) : FreeGroup (Fin k) :=
  evalWord k f.conj * (if f.neg then (evalWord k (look f.src))⁻¹ else evalWord k (look f.src)) *
    (evalWord k f.conj)⁻¹

theorem evalStack_pushFactor (k : ℕ) (look : ℕ → List ℕ) (s : List ℕ) (f : Factor) :
    evalStack k (pushFactor look s f) = evalStack k s * factorValue k look f := by
  unfold pushFactor factorValue
  cases f.neg <;>
    simp [evalStack_pushInvWord, evalStack_pushWord, mul_assoc]

theorem factorValue_mem (k : ℕ) (look : ℕ → List ℕ) (N : Subgroup (FreeGroup (Fin k)))
    [N.Normal] (f : Factor) (h : evalWord k (look f.src) ∈ N) : factorValue k look f ∈ N := by
  unfold factorValue
  refine ‹N.Normal›.conj_mem _ ?_ _
  split
  · exact N.inv_mem h
  · exact h

/-- All factors refer to table entries below `b`. -/
def srcBelow (b : ℕ) (fs : List Factor) : Bool := fs.all fun f => Nat.blt f.src b

/-- `w` is freely equal to the product of the factors, all of which refer below `b`. -/
def derives (look : ℕ → List ℕ) (b : ℕ) (fs : List Factor) (w : List ℕ) : Bool :=
  srcBelow b fs && (pushInvWord (fs.foldl (pushFactor look) []) w).isEmpty

theorem evalStack_foldl_pushFactor_mem (k : ℕ) (look : ℕ → List ℕ)
    (N : Subgroup (FreeGroup (Fin k))) [N.Normal] (fs : List Factor)
    (hfs : ∀ f ∈ fs, evalWord k (look f.src) ∈ N) :
    ∀ s : List ℕ, evalStack k s ∈ N → evalStack k (fs.foldl (pushFactor look) s) ∈ N := by
  induction fs with
  | nil => simp only [List.foldl_nil, imp_self, implies_true]
  | cons f fs ih =>
    intro s hs
    simp only [List.foldl_cons]
    apply ih (fun g hg => hfs g (List.mem_cons_of_mem _ hg))
    rw [evalStack_pushFactor]
    exact N.mul_mem hs (factorValue_mem k look N f (hfs f List.mem_cons_self))

/-- Soundness of `derives`. -/
theorem mem_of_derives (k : ℕ) (look : ℕ → List ℕ) (N : Subgroup (FreeGroup (Fin k)))
    [N.Normal] {b : ℕ} {fs : List Factor} {w : List ℕ} (h : derives look b fs w = true)
    (hN : ∀ i < b, evalWord k (look i) ∈ N) : evalWord k w ∈ N := by
  simp only [derives, srcBelow, Bool.and_eq_true, List.all_eq_true, Nat.blt_eq,
    List.isEmpty_iff] at h
  obtain ⟨hb, he⟩ := h
  have hp := evalStack_foldl_pushFactor_mem k look N fs (fun f hf => hN _ (hb f hf)) []
    (by simp [N.one_mem])
  have := congrArg (evalStack k) he
  rw [evalStack_pushInvWord, evalStack_nil, mul_inv_eq_one] at this
  rwa [this] at hp

/-- Check that each lemma, from index `i` on, derives from earlier entries. -/
def checkFrom (look : ℕ → List ℕ) : ℕ → List (List Factor) → Bool
  | _, [] => true
  | i, fs :: rest => derives look i fs (look i) && checkFrom look (i + 1) rest

theorem mem_of_checkFrom (k : ℕ) (look : ℕ → List ℕ) (N : Subgroup (FreeGroup (Fin k)))
    [N.Normal] : ∀ (i : ℕ) (L : List (List Factor)), checkFrom look i L = true →
      (∀ j < i, evalWord k (look j) ∈ N) → ∀ j < i + L.length, evalWord k (look j) ∈ N
  | i, [], _, hi => by simpa only [List.length_nil, add_zero] using hi
  | i, fs :: rest, h, hi => by
    simp only [checkFrom, Bool.and_eq_true] at h
    have hi' : ∀ j < i + 1, evalWord k (look j) ∈ N := by
      intro j hj
      rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
      · exact hi j hj
      · exact mem_of_derives k look N h.1 hi
    have := mem_of_checkFrom k look N (i + 1) rest h.2 hi'
    intro j hj
    exact this j (by simp only [List.length_cons] at hj; omega)

/-- Check that the table starts with the given words, from index `i` on. -/
def matchFrom (look : ℕ → List ℕ) : ℕ → List (List ℕ) → Bool
  | _, [] => true
  | i, r :: rs => wordBeq (look i) r && matchFrom look (i + 1) rs

theorem look_eq_of_matchFrom (look : ℕ → List ℕ) :
    ∀ (i : ℕ) (rs : List (List ℕ)), matchFrom look i rs = true →
      ∀ j < rs.length, look (i + j) = rs.getD j []
  | _, [], _ => by simp only [List.length_nil, not_lt_zero, List.getD_eq_getElem?_getD,
      not_false_eq_true, getElem?_neg, Option.getD_none, IsEmpty.forall_iff, implies_true]
  | i, r :: rs, h => by
    simp only [matchFrom, Bool.and_eq_true] at h
    intro j hj
    cases j with
    | zero => simpa only [add_zero, List.getD_eq_getElem?_getD, List.length_cons,
        lt_add_iff_pos_left, Order.lt_add_one_iff, zero_le, getElem?_pos, List.getElem_cons_zero,
        Option.getD_some] using eq_of_wordBeq h.1
    | succ j =>
      have := look_eq_of_matchFrom look (i + 1) rs h.2 j (by simpa using hj)
      simpa only [List.getD_eq_getElem?_getD, List.getElem?_cons_succ, Nat.add_assoc,
          Nat.add_comm 1 j] using this

/-! ### Presentations -/

/-- A finite presentation: a number of generators and a list of relator words. -/
structure Pres where
  /-- The number of generators. -/
  gens : ℕ
  /-- The relators. -/
  rels : List (List ℕ)

namespace Pres

/-- The set of relators, in the free group. -/
def relSet (P : Pres) : Set (FreeGroup (Fin P.gens)) :=
  {x | ∃ r ∈ P.rels, evalWord P.gens r = x}

/-- The group presented by `P`. -/
abbrev Group (P : Pres) : Type := PresentedGroup P.relSet

/-- The element of the presented group named by a word. -/
def elem (P : Pres) (w : List ℕ) : P.Group := PresentedGroup.mk P.relSet (evalWord P.gens w)

@[simp] theorem elem_nil (P : Pres) : P.elem [] = 1 := by simp [elem]

theorem elem_append (P : Pres) (u v : List ℕ) : P.elem (u ++ v) = P.elem u * P.elem v := by
  simp only [elem, evalWord_append, map_mul]

theorem elem_cons (P : Pres) (l : ℕ) (w : List ℕ) :
    P.elem (l :: w) = P.elem [l] * P.elem w := by
  rw [← elem_append]; rfl

theorem elem_invWord (P : Pres) (w : List ℕ) : P.elem (invWord w) = (P.elem w)⁻¹ := by
  simp only [elem, evalWord_invWord, map_inv]

theorem elem_powWord (P : Pres) (w : List ℕ) (n : ℕ) : P.elem (powWord w n) = P.elem w ^ n := by
  simp only [elem, evalWord_powWord, map_pow]

theorem elem_gen (P : Pres) {s : ℕ} (hs : s < P.gens) :
    P.elem [2 * s] = PresentedGroup.of ⟨s, hs⟩ := by
  simp only [elem, evalWord_cons, letter_two_mul hs, evalWord_nil, mul_one, PresentedGroup.of]

theorem elem_gen_inv (P : Pres) {s : ℕ} (hs : s < P.gens) :
    P.elem [2 * s + 1] = (PresentedGroup.of ⟨s, hs⟩)⁻¹ := by
  have : (2 * s + 1) = inv (2 * s) := by unfold inv; omega
  rw [this, ← elem_gen P hs, ← elem_invWord]
  rfl

theorem of_eq_elem (P : Pres) (s : Fin P.gens) : PresentedGroup.of s = P.elem [2 * s.val] :=
  (elem_gen P s.isLt).symm

theorem elem_surjective (P : Pres) (g : P.Group) : ∃ w, P.elem w = g := by
  induction g using PresentedGroup.induction_on with
  | H z =>
    induction z using FreeGroup.induction_on with
    | one => exact ⟨[], by simp⟩
    | of s => exact ⟨[2 * s.val], by rw [elem_gen P s.isLt]; rfl⟩
    | inv_of s _ =>
      exact ⟨[2 * s.val + 1], by rw [elem_gen_inv P s.isLt]; rfl⟩
    | mul x y hx hy =>
      obtain ⟨u, hu⟩ := hx
      obtain ⟨v, hv⟩ := hy
      exact ⟨u ++ v, by rw [elem_append, hu, hv, map_mul]⟩

end Pres

/-! ### Derivations -/

/-- A derivation: a table of words split into chunks of sixteen (the relators first, then the
lemmas), and for each lemma the factors of which it is the product. -/
structure Derivation where
  /-- The table of words, in chunks of sixteen. -/
  table : List (List (List ℕ))
  /-- The factors of each lemma, in order. -/
  lemmas : List (List Factor)

namespace Derivation

/-- The `j`-th word of the table. -/
def look (D : Derivation) (j : ℕ) : List ℕ := (D.table.getD (j / 16) []).getD (j % 16) []

/-- The number of table entries available to claims. -/
def bound (P : Pres) (D : Derivation) : ℕ := P.rels.length + D.lemmas.length

/-- The derivation is valid for `P`: the table starts with the relators and every lemma
derives from earlier entries. -/
def check (P : Pres) (D : Derivation) : Bool :=
  matchFrom D.look 0 P.rels && checkFrom D.look P.rels.length D.lemmas

/-- `w` is the product of the given factors over the derivation's table. -/
def proves (P : Pres) (D : Derivation) (w : List ℕ) (fs : List Factor) : Bool :=
  derives D.look (D.bound P) fs w

theorem mem_of_check {P : Pres} {D : Derivation} (hD : D.check P = true) :
    ∀ j < D.bound P, evalWord P.gens (D.look j) ∈ Subgroup.normalClosure P.relSet := by
  simp only [check, Bool.and_eq_true] at hD
  have hrel : ∀ j < P.rels.length,
      evalWord P.gens (D.look j) ∈ Subgroup.normalClosure P.relSet := by
    intro j hj
    have := look_eq_of_matchFrom D.look 0 P.rels hD.1 j hj
    simp only [Nat.zero_add] at this
    apply Subgroup.subset_normalClosure
    refine ⟨P.rels.getD j [], ?_, by rw [this]⟩
    simp only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hj, Option.getD_some,
        List.getElem_mem]
  exact mem_of_checkFrom P.gens D.look _ _ _ hD.2 hrel

theorem mem_of_proves {P : Pres} {D : Derivation} (hD : D.check P = true) {w : List ℕ}
    {fs : List Factor} (h : D.proves P w fs = true) :
    evalWord P.gens w ∈ Subgroup.normalClosure P.relSet :=
  mem_of_derives P.gens D.look _ h (mem_of_check hD)

/-- Soundness: a proved word is trivial in the presented group. -/
theorem elem_eq_one {P : Pres} {D : Derivation} (hD : D.check P = true) {w : List ℕ}
    {fs : List Factor} (h : D.proves P w fs = true) : P.elem w = 1 :=
  PresentedGroup.mk_eq_one_iff.2 (mem_of_proves hD h)

theorem elem_eq_of_proves {P : Pres} {D : Derivation} (hD : D.check P = true)
    {u v : List ℕ} {fs : List Factor} (h : D.proves P (u ++ invWord v) fs = true) :
    P.elem u = P.elem v := by
  have := elem_eq_one hD h
  rwa [Pres.elem_append, Pres.elem_invWord, mul_inv_eq_one] at this

end Derivation

end TopologyByExample.GroupCert

end

end _Consolidated_011

-- Source: TopologyByExample.Wip.FiniteT0FullGroupCertBasic
section _Consolidated_012

/-!
# Certificates from derivations: trivial, abelian, perfect, finite, isomorphic

Each certificate is a list of claims checked against a `Derivation` by a Boolean function, with a
soundness theorem:

* `trivialCheck`: every generator is trivial, so the group is trivial
  (`subsingleton_of_trivialCheck`);
* `abelianCheck`: every commutator of two generators is trivial, so the group is commutative
  (`mul_comm_of_abelianCheck`);
* `trivialCheck` for `Pres.withComm P` (the relators of `P` together with all commutators of
  generators): the group is perfect (`commutator_eq_top_of_trivialCheck_withComm`);
* `CosetTable.check`: a list of words closed under right multiplication by the generators,
  each product being identified with a listed word by a derivation (a coset diagram for the
  trivial subgroup, as produced by Todd–Coxeter coset enumeration or by a complete rewriting
  system; Lyndon–Schupp, *Combinatorial Group Theory*, Ch. III, §12), so the group is finite of
  order at most the number of words (`CosetTable.card_le`);
* `Tietze.check`: maps between the generators of two presentations, each sending relators to
  consequences of relators, whose composites fix the generators, so the groups are isomorphic
  (`Tietze.mulEquiv`; compare Tietze's theorem, Lyndon–Schupp, Ch. II, Proposition 2.1).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

open scoped commutatorElement

/-! ### Indexed checks -/

/-- `p i a` for consecutive indices `i` along a list. -/
def allIdx {α : Type*} (p : ℕ → α → Bool) : ℕ → List α → Bool
  | _, [] => true
  | i, a :: as => p i a && allIdx p (i + 1) as

theorem allIdx_spec {α : Type*} (p : ℕ → α → Bool) :
    ∀ (i : ℕ) (L : List α), allIdx p i L = true → ∀ (j : ℕ) (h : j < L.length),
      p (i + j) L[j] = true
  | _, [], _ => by simp only [List.length_nil, not_lt_zero, IsEmpty.forall_iff, implies_true]
  | i, a :: as, h => by
    simp only [allIdx, Bool.and_eq_true] at h
    intro j hj
    cases j with
    | zero => simpa only [add_zero, List.getElem_cons_zero] using h.1
    | succ j =>
      have := allIdx_spec p (i + 1) as h.2 j (by simpa using hj)
      simpa only [List.getElem_cons_succ, Nat.add_assoc, Nat.add_comm 1 j] using this

namespace Pres

variable (P : Pres)

/-- A one-letter word is a generator, its inverse or (out of range) trivial. -/
theorem elem_letter (l : ℕ) :
    (∃ s : Fin P.gens, P.elem [l] = PresentedGroup.of s ∨
      P.elem [l] = (PresentedGroup.of s)⁻¹) ∨ P.elem [l] = 1 := by
  by_cases h : l / 2 < P.gens
  · left
    refine ⟨⟨l / 2, h⟩, ?_⟩
    rcases Nat.mod_two_eq_zero_or_one l with h2 | h2
    · left
      have : l = 2 * (l / 2) := by omega
      rw [← elem_gen P h]
      exact congrArg (fun m => P.elem [m]) this
    · right
      have : l = 2 * (l / 2) + 1 := by omega
      rw [← elem_gen_inv P h]
      exact congrArg (fun m => P.elem [m]) this
  · right
    simp only [elem, evalWord, List.map_cons, letter, h, ↓reduceDIte, List.map_nil, List.prod_cons,
        List.prod_nil, mul_one, map_one]

/-- Induction over words, one letter at a time on the left. -/
theorem elem_induction {Q : P.Group → Prop} (h1 : Q 1)
    (hl : ∀ l w, Q (P.elem w) → Q (P.elem [l] * P.elem w)) (w : List ℕ) : Q (P.elem w) := by
  induction w with
  | nil => simpa only [elem_nil] using h1
  | cons l w ih => rw [elem_cons]; exact hl l w ih

/-- If every generator is trivial, so is every element. -/
theorem eq_one_of_gens (h : ∀ s : Fin P.gens, PresentedGroup.of (rels := P.relSet) s = 1)
    (g : P.Group) : g = 1 := by
  obtain ⟨w, rfl⟩ := P.elem_surjective g
  refine P.elem_induction (Q := fun x => x = 1) rfl (fun l w hw => ?_) w
  rcases P.elem_letter l with ⟨s, hs | hs⟩ | hs <;> simp [hs, hw, h]

end Pres

/-! ### Trivial groups -/

/-- Each generator `s` (in order) is proved trivial. -/
def trivialCheck (P : Pres) (D : Derivation) (cl : List (List Factor)) : Bool :=
  Nat.beq cl.length P.gens && allIdx (fun s fs => D.proves P [2 * s] fs) 0 cl

theorem mem_of_trivialCheck {P : Pres} {D : Derivation} (hD : D.check P = true)
    {cl : List (List Factor)} (h : trivialCheck P D cl = true) (s : Fin P.gens) :
    evalWord P.gens [2 * s.val] ∈ Subgroup.normalClosure P.relSet := by
  simp only [trivialCheck, Bool.and_eq_true, Nat.beq_eq] at h
  have := allIdx_spec _ 0 cl h.2 s.val (by omega)
  exact Derivation.mem_of_proves hD (by simpa only [zero_add] using this)

theorem of_eq_one_of_trivialCheck {P : Pres} {D : Derivation} (hD : D.check P = true)
    {cl : List (List Factor)} (h : trivialCheck P D cl = true) (s : Fin P.gens) :
    PresentedGroup.of (rels := P.relSet) s = 1 := by
  simp only [trivialCheck, Bool.and_eq_true, Nat.beq_eq] at h
  have := allIdx_spec _ 0 cl h.2 s.val (by omega)
  rw [Pres.of_eq_elem]
  exact Derivation.elem_eq_one hD (by simpa only [zero_add] using this)

theorem subsingleton_of_trivialCheck {P : Pres} {D : Derivation} (hD : D.check P = true)
    {cl : List (List Factor)} (h : trivialCheck P D cl = true) : Subsingleton P.Group :=
  ⟨fun a b => by
    rw [P.eq_one_of_gens (of_eq_one_of_trivialCheck hD h) a,
      P.eq_one_of_gens (of_eq_one_of_trivialCheck hD h) b]⟩

/-! ### Abelian groups -/

/-- The commutator word `a b a⁻¹ b⁻¹` of two generators. -/
def commWord (a b : ℕ) : List ℕ := [2 * a, 2 * b, 2 * a + 1, 2 * b + 1]

theorem Pres.elem_commWord (P : Pres) {a b : ℕ} (ha : a < P.gens) (hb : b < P.gens) :
    P.elem (commWord a b) =
      ⁅PresentedGroup.of (rels := P.relSet) ⟨a, ha⟩, PresentedGroup.of ⟨b, hb⟩⁆ := by
  rw [show commWord a b = [2 * a] ++ [2 * b] ++ [2 * a + 1] ++ [2 * b + 1] from rfl]
  simp only [Pres.elem_append, Pres.elem_gen P ha, Pres.elem_gen P hb, Pres.elem_gen_inv P ha,
    Pres.elem_gen_inv P hb]
  rfl

/-- Each claim `(a, b, fs)` proves the commutator of `a` and `b` trivial, and every pair `a < b`
of generators has a claim. -/
def abelianCheck (P : Pres) (D : Derivation) (cl : List (ℕ × ℕ × List Factor)) : Bool :=
  cl.all (fun c => D.proves P (commWord c.1 c.2.1) c.2.2) &&
    (List.range P.gens).all fun a => (List.range P.gens).all fun b =>
      Nat.ble b a || cl.any fun c => Nat.beq c.1 a && Nat.beq c.2.1 b

theorem commute_gens_of_abelianCheck {P : Pres} {D : Derivation} (hD : D.check P = true)
    {cl : List (ℕ × ℕ × List Factor)} (h : abelianCheck P D cl = true) (a b : Fin P.gens) :
    Commute (PresentedGroup.of (rels := P.relSet) a) (PresentedGroup.of b) := by
  simp only [abelianCheck, Bool.and_eq_true, List.all_eq_true, List.mem_range, Bool.or_eq_true,
    Nat.ble_eq, List.any_eq_true, Nat.beq_eq] at h
  have key : ∀ x y : Fin P.gens, x.val < y.val →
      Commute (PresentedGroup.of (rels := P.relSet) x) (PresentedGroup.of y) := by
    intro x y hxy
    obtain ⟨c, hc, hcx, hcy⟩ := (h.2 x x.isLt y y.isLt).resolve_left (by omega)
    have := Derivation.elem_eq_one hD (h.1 c hc)
    rw [hcx, hcy, Pres.elem_commWord P x.isLt y.isLt] at this
    exact commutatorElement_eq_one_iff_commute.1 this
  rcases lt_trichotomy a.val b.val with hab | hab | hab
  · exact key a b hab
  · rw [Fin.ext hab]
  · exact (key b a hab).symm

theorem mul_comm_of_abelianCheck {P : Pres} {D : Derivation} (hD : D.check P = true)
    {cl : List (ℕ × ℕ × List Factor)} (h : abelianCheck P D cl = true) (x y : P.Group) :
    x * y = y * x := by
  have hl : ∀ l m : ℕ, Commute (P.elem [l]) (P.elem [m]) := by
    intro l m
    rcases P.elem_letter l with ⟨s, hs | hs⟩ | hs <;>
      rcases P.elem_letter m with ⟨t, ht | ht⟩ | ht <;>
      simp only [hs, ht, Commute.one_left, Commute.one_right, Commute.inv_left_iff,
        Commute.inv_right_iff] <;>
      exact commute_gens_of_abelianCheck hD h s t
  have hw : ∀ l w, Commute (P.elem [l]) (P.elem w) := by
    intro l w
    refine P.elem_induction (Q := fun g => Commute (P.elem [l]) g) (Commute.one_right _)
      (fun m w hw => (hl l m).mul_right hw) w
  have hww : ∀ u w, Commute (P.elem u) (P.elem w) := by
    intro u w
    refine P.elem_induction (Q := fun g => Commute g (P.elem w)) (Commute.one_left _)
      (fun m u hu => (hw m w).mul_left hu) u
  obtain ⟨u, rfl⟩ := P.elem_surjective x
  obtain ⟨w, rfl⟩ := P.elem_surjective y
  exact hww u w

/-! ### Perfect groups -/

/-- The commutators of all pairs of generators. -/
def commWords (k : ℕ) : List (List ℕ) :=
  (List.range k).flatMap fun a => (List.range k).map fun b => commWord a b

/-- The presentation of the abelianisation: the relators together with all commutators. -/
def Pres.withComm (P : Pres) : Pres := ⟨P.gens, P.rels ++ commWords P.gens⟩

theorem commutator_eq_top_of_trivialCheck_withComm {P : Pres} {D : Derivation}
    (hD : D.check P.withComm = true) {cl : List (List Factor)}
    (h : trivialCheck P.withComm D cl = true) : commutator P.Group = ⊤ := by
  have hN : ((commutator P.Group).comap (PresentedGroup.mk P.relSet)).Normal :=
    Subgroup.Normal.comap inferInstance _
  have hle : Subgroup.normalClosure (G := FreeGroup (Fin P.gens)) P.withComm.relSet ≤
      (commutator P.Group).comap (PresentedGroup.mk P.relSet) := by
    refine Subgroup.normalClosure_le_normal (N := (commutator P.Group).comap _) ?_
    rintro x ⟨r, hr, rfl⟩
    simp only [Pres.withComm, List.mem_append] at hr
    change PresentedGroup.mk P.relSet (evalWord P.gens r) ∈ commutator P.Group
    rcases hr with hr | hr
    · rw [PresentedGroup.one_of_mem (rels := P.relSet) ⟨r, hr, rfl⟩]
      exact Subgroup.one_mem _
    · simp only [commWords, List.mem_flatMap, List.mem_range, List.mem_map] at hr
      obtain ⟨a, ha, b, hb, rfl⟩ := hr
      rw [show PresentedGroup.mk P.relSet (evalWord P.gens (commWord a b)) =
        P.elem (commWord a b) from rfl, P.elem_commWord ha hb]
      exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)
  rw [eq_top_iff]
  intro g _
  refine PresentedGroup.generated_by P.relSet _ (fun s => ?_) g
  have : evalWord P.gens [2 * s.val] ∈
      (commutator P.Group).comap (PresentedGroup.mk P.relSet) :=
    hle (mem_of_trivialCheck hD h s)
  rw [Subgroup.mem_comap] at this
  rwa [show PresentedGroup.mk P.relSet (evalWord P.gens [2 * s.val]) = PresentedGroup.of s from
    Pres.elem_gen P s.isLt] at this

/-! ### Finite groups: coset tables -/

/-- The union of the bits `1 <<< j` over a list. -/
def orMask (L : List ℕ) : ℕ := L.foldl (fun m j => m ||| (1 <<< j)) 0

theorem mem_of_testBit_orMask_aux :
    ∀ (L : List ℕ) (m j : ℕ), (L.foldl (fun m j => m ||| (1 <<< j)) m).testBit j = true →
      m.testBit j = true ∨ j ∈ L
  | [], _, _, h => Or.inl h
  | a :: L, m, j, h => by
    rcases mem_of_testBit_orMask_aux L _ j h with h | h
    · simp only [Nat.testBit_or, Bool.or_eq_true, Nat.one_shiftLeft, Nat.testBit_two_pow,
        decide_eq_true_eq] at h
      rcases h with h | rfl
      · exact Or.inl h
      · exact Or.inr List.mem_cons_self
    · exact Or.inr (List.mem_cons_of_mem _ h)

theorem mem_of_orMask {L : List ℕ} {n : ℕ} (h : orMask L = 2 ^ n - 1) {j : ℕ} (hj : j < n) :
    j ∈ L := by
  have : (orMask L).testBit j = true := by rw [h]; simpa only [Nat.testBit_two_pow_sub_one,
      decide_eq_true_eq] using hj
  rcases mem_of_testBit_orMask_aux L 0 j this with h | h
  · simp only [Nat.zero_testBit, Bool.false_eq_true] at h
  · exact h

/-- A coset table for the trivial subgroup: words `reps` (the first empty) and for each word and
generator the index of the listed word equal to their product, with its derivation. -/
structure CosetTable where
  /-- The representative words. -/
  reps : List (List ℕ)
  /-- `edges[i][s] = (j, fs)`: `reps[i] * s = reps[j]`, proved by the factors `fs`. -/
  edges : List (List (ℕ × List Factor))

namespace CosetTable

/-- Check one row of the table. -/
def rowCheck (P : Pres) (D : Derivation) (reps : List (List ℕ)) (w : List ℕ)
    (row : List (ℕ × List Factor)) : Bool :=
  Nat.beq row.length P.gens && allIdx (fun s e => Nat.blt e.1 reps.length &&
    D.proves P (w ++ 2 * s :: invWord (reps.getD e.1 [])) e.2) 0 row

/-- Check the rows of the table. -/
def rowsCheck (P : Pres) (D : Derivation) (reps : List (List ℕ)) :
    List (List ℕ) → List (List (ℕ × List Factor)) → Bool
  | w :: ws, row :: rows => rowCheck P D reps w row && rowsCheck P D reps ws rows
  | _, _ => true

/-- The column of a generator. -/
def column (T : CosetTable) (s : ℕ) : List ℕ := T.edges.map fun row => (row.getD s (0, [])).1

/-- The table is valid: the first word is empty, every entry is proved, and every column is
surjective. -/
def check (P : Pres) (D : Derivation) (T : CosetTable) : Bool :=
  (T.reps.headD [0]).isEmpty && Nat.beq T.edges.length T.reps.length &&
    rowsCheck P D T.reps T.reps T.edges &&
    (List.range P.gens).all fun s => Nat.beq (orMask (T.column s)) (2 ^ T.reps.length - 1)

theorem rowsCheck_spec {P : Pres} {D : Derivation} (hD : D.check P = true)
    (reps : List (List ℕ)) :
    ∀ (ws : List (List ℕ)) (rows : List (List (ℕ × List Factor))),
      rowsCheck P D reps ws rows = true → ∀ i (hi : i < ws.length) (hr : i < rows.length)
        (s : ℕ), s < P.gens → ∃ j, j < reps.length ∧ (rows[i].getD s (0, [])).1 = j ∧
          P.elem ws[i] * P.elem [2 * s] = P.elem (reps.getD j [])
  | [], _, _ => by simp only [List.length_nil, not_lt_zero, ↓existsAndEq,
      List.getD_eq_getElem?_getD, true_and, IsEmpty.forall_iff, implies_true]
  | _ :: _, [], _ => by simp only [List.length_cons, Order.lt_add_one_iff, List.length_nil,
      not_lt_zero, ↓existsAndEq, List.getD_eq_getElem?_getD, true_and, IsEmpty.forall_iff,
      implies_true]
  | w :: ws, row :: rows, h => by
    simp only [rowsCheck, Bool.and_eq_true] at h
    intro i hi hr s hs
    cases i with
    | zero =>
      simp only [rowCheck, Bool.and_eq_true, Nat.beq_eq] at h
      have := allIdx_spec _ 0 row h.1.2 s (by omega)
      simp only [Bool.and_eq_true, Nat.blt_eq, Nat.zero_add] at this
      refine ⟨row[s].1, this.1, by simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem
        (show s < row.length by omega)], ?_⟩
      have e := Derivation.elem_eq_one hD this.2
      rw [show w ++ 2 * s :: invWord (reps.getD row[s].1 []) =
        (w ++ [2 * s]) ++ invWord (reps.getD row[s].1 []) by simp,
        Pres.elem_append, Pres.elem_invWord, mul_inv_eq_one, Pres.elem_append] at e
      simpa only [List.getElem_cons_zero, List.getD_eq_getElem?_getD] using e
    | succ i =>
      exact rowsCheck_spec hD reps ws rows h.2 i (by simpa using hi) (by simpa using hr) s hs

/-- The set of represented elements is closed under right multiplication by letters. -/
theorem closed {P : Pres} {D : Derivation} (hD : D.check P = true) {T : CosetTable}
    (hT : T.check P D = true) (i : ℕ) (hi : i < T.reps.length) (l : ℕ) :
    ∃ j < T.reps.length, P.elem (T.reps.getD i []) * P.elem [l] = P.elem (T.reps.getD j []) := by
  simp only [check, Bool.and_eq_true, List.isEmpty_iff, Nat.beq_eq, List.all_eq_true,
    List.mem_range] at hT
  obtain ⟨⟨⟨_, hlen⟩, hrows⟩, hcols⟩ := hT
  have hrow := rowsCheck_spec hD T.reps T.reps T.edges hrows
  have hrep : ∀ i (hi : i < T.reps.length), T.reps.getD i [] = T.reps[i] := by
    intro i hi; simp only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi,
        Option.getD_some]
  rcases P.elem_letter l with ⟨s, hs | hs⟩ | hs
  · obtain ⟨j, hj, -, e⟩ := hrow i hi (by omega) s s.isLt
    refine ⟨j, hj, ?_⟩
    rw [hs, ← Pres.elem_gen P s.isLt, hrep i hi, e]
  · -- the column of `s` is surjective: find the row mapping to `i`
    have hm := mem_of_orMask (hcols s s.isLt) hi
    simp only [column, List.mem_map] at hm
    obtain ⟨row, hrow_mem, hrow_eq⟩ := hm
    obtain ⟨i', hi', rfl⟩ := List.getElem_of_mem hrow_mem
    obtain ⟨j, hj, hj_eq, e⟩ := hrow i' (by omega) hi' s s.isLt
    refine ⟨i', by omega, ?_⟩
    rw [hrow_eq] at hj_eq
    subst hj_eq
    rw [hs, ← Pres.elem_gen P s.isLt, hrep i' (by omega), ← e]
    simp only [mul_assoc, mul_inv_cancel, mul_one]
  · exact ⟨i, hi, by rw [hs, mul_one]⟩

/-- Every element of the group is represented. -/
theorem exists_rep {P : Pres} {D : Derivation} (hD : D.check P = true) {T : CosetTable}
    (hT : T.check P D = true) (g : P.Group) :
    ∃ i < T.reps.length, P.elem (T.reps.getD i []) = g := by
  have h0 : (T.reps.headD [0]).isEmpty = true := by
    simp only [check, Bool.and_eq_true] at hT; exact hT.1.1.1
  have hpos : 0 < T.reps.length := by
    cases h : T.reps with
    | nil => rw [h] at h0; simp only [List.headD_eq_head?_getD, List.head?_nil, Option.getD_none,
        List.isEmpty_cons, Bool.false_eq_true] at h0
    | cons _ _ => simp only [List.length_cons, lt_add_iff_pos_left, Order.lt_add_one_iff, zero_le]
  have hr0 : T.reps.getD 0 [] = [] := by
    cases h : T.reps with
    | nil => rfl
    | cons a _ => rw [h] at h0; simpa only [List.getD_eq_getElem?_getD, List.length_cons,
        lt_add_iff_pos_left, Order.lt_add_one_iff, zero_le, getElem?_pos, List.getElem_cons_zero,
        Option.getD_some, List.headD_eq_head?_getD, List.head?_cons, List.isEmpty_iff] using h0
  have key : ∀ w i, i < T.reps.length →
      ∃ j < T.reps.length, P.elem (T.reps.getD i []) * P.elem w = P.elem (T.reps.getD j []) := by
    intro w
    induction w with
    | nil => intro i hi; exact ⟨i, hi, by simp⟩
    | cons l w ih =>
      intro i hi
      obtain ⟨j, hj, e⟩ := closed hD hT i hi l
      obtain ⟨m, hm, e'⟩ := ih j hj
      exact ⟨m, hm, by rw [Pres.elem_cons, ← mul_assoc, e, e']⟩
  obtain ⟨w, rfl⟩ := P.elem_surjective g
  obtain ⟨j, hj, e⟩ := key w 0 hpos
  exact ⟨j, hj, by rw [← e, hr0]; simp⟩

/-- Soundness: the group is finite, of order at most the number of words. -/
theorem card_le {P : Pres} {D : Derivation} (hD : D.check P = true) {T : CosetTable}
    (hT : T.check P D = true) : Finite P.Group ∧ Nat.card P.Group ≤ T.reps.length := by
  let f : Fin T.reps.length → P.Group := fun i => P.elem (T.reps.getD i [])
  have hf : Function.Surjective f := by
    intro g
    obtain ⟨i, hi, e⟩ := exists_rep hD hT g
    exact ⟨⟨i, hi⟩, e⟩
  exact ⟨Finite.of_surjective f hf, by simpa using Nat.card_le_card_of_surjective f hf⟩

end CosetTable

/-! ### Tietze isomorphisms -/

/-- Substitute words for the generators. -/
def subst (imgs : List (List ℕ)) (w : List ℕ) : List ℕ :=
  w.flatMap fun l =>
    bif Nat.blt (l / 2) imgs.length then
      (bif Nat.beq (l % 2) 0 then imgs.getD (l / 2) [] else invWord (imgs.getD (l / 2) []))
    else []

theorem lift_evalWord (P Q : Pres) (imgs : List (List ℕ)) (hlen : imgs.length = P.gens)
    (w : List ℕ) :
    FreeGroup.lift (fun s : Fin P.gens => Q.elem (imgs.getD s.val [])) (evalWord P.gens w) =
      Q.elem (subst imgs w) := by
  induction w with
  | nil => simp only [List.getD_eq_getElem?_getD, evalWord_nil, map_one, subst, cond_eq_ite,
      Nat.beq_eq, Nat.blt_eq, List.flatMap_nil, Pres.elem_nil]
  | cons l w ih =>
    rw [evalWord_cons, map_mul, ih, show subst imgs (l :: w) = subst imgs [l] ++ subst imgs w by
      simp [subst], Pres.elem_append]
    congr 1
    unfold letter subst
    by_cases h : l / 2 < P.gens
    · have h' : l / 2 < imgs.length := by omega
      rcases Nat.mod_two_eq_zero_or_one l with h2 | h2
      · simp only [List.getD_eq_getElem?_getD, h, ↓reduceDIte, h2, ↓reduceIte,
          FreeGroup.lift_apply_of, h', getElem?_pos, Option.getD_some, cond_eq_ite, Nat.beq_eq,
          Nat.blt_eq, List.flatMap_cons, List.flatMap_nil, List.append_nil]
      · simp only [List.getD_eq_getElem?_getD, h, ↓reduceDIte, h2, one_ne_zero, ↓reduceIte,
          map_inv, FreeGroup.lift_apply_of, h', getElem?_pos, Option.getD_some, cond_eq_ite,
          Nat.beq_eq, Nat.blt_eq, List.flatMap_cons, List.flatMap_nil, List.append_nil,
          Pres.elem_invWord]
    · have h' : ¬ l / 2 < imgs.length := by omega
      simp only [List.getD_eq_getElem?_getD, h, ↓reduceDIte, map_one, cond_eq_ite, Nat.beq_eq,
          Nat.blt_eq, List.flatMap_cons, h', ↓reduceIte, List.flatMap_nil, List.append_nil,
          Pres.elem_nil]

/-- The homomorphism determined by images of the generators of `P` as words of `Q`, given that
the images of the relators of `P` are trivial. -/
def homOfImgs (P Q : Pres) (imgs : List (List ℕ)) (hlen : imgs.length = P.gens)
    (hrel : ∀ r ∈ P.rels, Q.elem (subst imgs r) = 1) : P.Group →* Q.Group :=
  PresentedGroup.toGroup (f := fun s : Fin P.gens => Q.elem (imgs.getD s.val [])) (by
    rintro _ ⟨r, hr, rfl⟩
    rw [lift_evalWord P Q imgs hlen]
    exact hrel r hr)

theorem homOfImgs_elem (P Q : Pres) (imgs : List (List ℕ)) (hlen : imgs.length = P.gens)
    (hrel : ∀ r ∈ P.rels, Q.elem (subst imgs r) = 1) (w : List ℕ) :
    homOfImgs P Q imgs hlen hrel (P.elem w) = Q.elem (subst imgs w) := by
  rw [← lift_evalWord P Q imgs hlen]
  rfl

/-- Check that the images of the relators of `P` are trivial in `Q`. -/
def relsCheck (P Q : Pres) (DQ : Derivation) (imgs : List (List ℕ))
    (cl : List (List Factor)) : Bool :=
  Nat.beq imgs.length P.gens && Nat.beq cl.length P.rels.length &&
    (P.rels.zip cl).all fun rc => DQ.proves Q (subst imgs rc.1) rc.2

theorem relsCheck_spec {P Q : Pres} {DQ : Derivation} (hD : DQ.check Q = true)
    {imgs : List (List ℕ)} {cl : List (List Factor)} (h : relsCheck P Q DQ imgs cl = true) :
    imgs.length = P.gens ∧ ∀ r ∈ P.rels, Q.elem (subst imgs r) = 1 := by
  simp only [relsCheck, Bool.and_eq_true, Nat.beq_eq, List.all_eq_true] at h
  refine ⟨h.1.1, fun r hr => ?_⟩
  obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hr
  have := h.2 (P.rels[i], cl[i]'(by omega)) (List.mem_iff_getElem.2
    ⟨i, by simp only [List.length_zip, lt_min_iff]; omega, by simp only [List.getElem_zip]⟩)
  exact Derivation.elem_eq_one hD this

/-- Check that substituting `bwd` into the images `fwd` of the generators of `P` gives back the
generators, in `P`. -/
def backCheck (P : Pres) (DP : Derivation) (fwd bwd : List (List ℕ))
    (cl : List (List Factor)) : Bool :=
  Nat.beq cl.length P.gens &&
    allIdx (fun s fs => DP.proves P (subst bwd (fwd.getD s []) ++ [2 * s + 1]) fs) 0 cl

/-- A Tietze isomorphism certificate between presentations `P` and `Q`. -/
structure Tietze where
  /-- Images of the generators of `P`, as words of `Q`. -/
  fwd : List (List ℕ)
  /-- Images of the generators of `Q`, as words of `P`. -/
  bwd : List (List ℕ)
  /-- Derivations (in `Q`) of the images of the relators of `P`. -/
  fwdRels : List (List Factor)
  /-- Derivations (in `P`) of the images of the relators of `Q`. -/
  bwdRels : List (List Factor)
  /-- Derivations (in `P`) of `bwd (fwd s) = s`. -/
  fwdBack : List (List Factor)
  /-- Derivations (in `Q`) of `fwd (bwd s) = s`. -/
  bwdBack : List (List Factor)

namespace Tietze

/-- The Boolean check of a Tietze certificate. -/
def check (P Q : Pres) (DP DQ : Derivation) (T : Tietze) : Bool :=
  relsCheck P Q DQ T.fwd T.fwdRels && relsCheck Q P DP T.bwd T.bwdRels &&
    backCheck P DP T.fwd T.bwd T.fwdBack && backCheck Q DQ T.bwd T.fwd T.bwdBack

theorem back_spec {P : Pres} {DP : Derivation} (hD : DP.check P = true)
    {fwd bwd : List (List ℕ)} {cl : List (List Factor)} (h : backCheck P DP fwd bwd cl = true)
    (s : Fin P.gens) : P.elem (subst bwd (fwd.getD s.val [])) = PresentedGroup.of s := by
  simp only [backCheck, Bool.and_eq_true, Nat.beq_eq] at h
  have := allIdx_spec _ 0 cl h.2 s.val (by omega)
  simp only [Nat.zero_add] at this
  have e := Derivation.elem_eq_one hD this
  rw [Pres.elem_append, Pres.elem_gen_inv P s.isLt, mul_inv_eq_one] at e
  exact e

variable {P Q : Pres} {DP DQ : Derivation} {T : Tietze}

theorem check_parts (h : T.check P Q DP DQ = true) :
    relsCheck P Q DQ T.fwd T.fwdRels = true ∧ relsCheck Q P DP T.bwd T.bwdRels = true ∧
      backCheck P DP T.fwd T.bwd T.fwdBack = true ∧
      backCheck Q DQ T.bwd T.fwd T.bwdBack = true := by
  simpa only [check, Bool.and_eq_true, and_assoc] using h

/-- The isomorphism given by a valid Tietze certificate. -/
def mulEquiv (hP : DP.check P = true) (hQ : DQ.check Q = true) (h : T.check P Q DP DQ = true) :
    P.Group ≃* Q.Group :=
  have hf := relsCheck_spec hQ (check_parts h).1
  have hb := relsCheck_spec hP (check_parts h).2.1
  MonoidHom.toMulEquiv (homOfImgs P Q T.fwd hf.1 hf.2) (homOfImgs Q P T.bwd hb.1 hb.2)
    (PresentedGroup.ext fun s => by
      simp only [MonoidHom.comp_apply, MonoidHom.id_apply]
      rw [Pres.of_eq_elem, homOfImgs_elem, ← lift_evalWord P Q T.fwd hf.1]
      simp only [evalWord, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one,
        letter_two_mul s.isLt, FreeGroup.lift_apply_of]
      rw [homOfImgs_elem, back_spec hP (check_parts h).2.2.1 s, Pres.of_eq_elem])
    (PresentedGroup.ext fun s => by
      simp only [MonoidHom.comp_apply, MonoidHom.id_apply]
      rw [Pres.of_eq_elem, homOfImgs_elem, ← lift_evalWord Q P T.bwd hb.1]
      simp only [evalWord, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one,
        letter_two_mul s.isLt, FreeGroup.lift_apply_of]
      rw [homOfImgs_elem, back_spec hQ (check_parts h).2.2.2 s, Pres.of_eq_elem])

theorem mulEquiv_elem (hP : DP.check P = true) (hQ : DQ.check Q = true)
    (h : T.check P Q DP DQ = true) (w : List ℕ) :
    mulEquiv hP hQ h (P.elem w) = Q.elem (subst T.fwd w) :=
  homOfImgs_elem P Q T.fwd (relsCheck_spec hQ (check_parts h).1).1
    (relsCheck_spec hQ (check_parts h).1).2 w

end Tietze

end TopologyByExample.GroupCert

end

end _Consolidated_012

-- Source: TopologyByExample.Wip.FiniteT0FastLiteral
section _Consolidated_013

/-!
# Group certificate literals

The finite space witnesses contain large nested lists of letters and conjugates.
Read these as JSON arrays to avoid elaborating each list, numeral and anonymous
constructor separately. The result consists entirely of ordinary constructors
and natural number literals. The kernel checks the same certificate predicates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public meta section

namespace TopologyByExample.GroupCert.Literal
open Lean

private def list (ty : Expr) (read : Json → Except String Expr) (j : Json) :
    Except String Expr := do
  let xs ← j.getArr?
  let vals ← xs.mapM read
  return vals.foldr (fun a b ↦ mkApp3 (mkConst ``List.cons [.zero]) ty a b)
    (mkApp (mkConst ``List.nil [.zero]) ty)

private def num (j : Json) : Except String Expr := do
  return mkRawNatLit (← j.getNat?)

private def word := list (mkConst ``Nat) num

private def words := list (mkApp (mkConst ``List [.zero]) (mkConst ``Nat)) word

private def factor (j : Json) : Except String Expr := do
  let #[w, n, b] ← j.getArr? | throw "expected a factor"
  return mkApp3 (mkConst ``Factor.mk) (← word w) (← num n) (toExpr (← b.getBool?))

private def nested (ty : Expr) (read : Json → Except String Expr) :=
  list (mkApp (mkConst ``List [.zero]) ty) (list ty read)

private def steps := nested (mkConst ``Factor) factor

private def readCert (j : Json) : Except String Expr := do
  match ← j.getArr? with
  | #[.num n, r] => return mkApp2 (mkConst ``Pres.mk) (← num (.num n)) (← words r)
  | #[t, l] =>
    let table := nested (mkApp (mkConst ``List [.zero]) (mkConst ``Nat)) word
    return mkApp2 (mkConst ``Derivation.mk) (← table t) (← steps l)
  | #[f, g, a, b, c, d] =>
    return mkAppN (mkConst ``Tietze.mk)
      #[← words f, ← words g, ← steps a, ← steps b, ← steps c, ← steps d]
  | _ => throw "unknown group certificate"

/-- Elaborate a generated group certificate directly as constructor applications. -/
elab "groupCert% " s:str : term => do
  match Json.parse s.getString >>= readCert with
  | .ok e => return e
  | .error msg => throwError "{msg}"

end TopologyByExample.GroupCert.Literal

end

end _Consolidated_013
