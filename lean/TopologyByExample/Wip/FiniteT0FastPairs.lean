/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastSum
public import TopologyByExample.Theorems.HomeomorphismGroupOperators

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
