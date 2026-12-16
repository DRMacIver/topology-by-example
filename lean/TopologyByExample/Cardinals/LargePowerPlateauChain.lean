/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.LargeContinuumBernstein
public import TopologyByExample.Cardinals.LargePowerMarkedVec
public import TopologyByExample.Cardinals.LargePowerPlateauBase
public import TopologyByExample.Cardinals.LargePowerPlateauDense
public import TopologyByExample.Cardinals.SparseTwin005
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.LargePowerPlateauChain`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerPlateauPartialAD
section _Consolidated_001

/-!
# Prescribing cellularity in a Lindelöf subspace of the marked cube

Restricting a marked pair to at most one mark gives a closed subspace.
As with a partial Alexandroff duplicate, different allowed marks give
disjoint nonempty open sets. The earlier weight bound from the number
of permitted marks still applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals

namespace MarkedCube

variable {I : Type} (A : Set (I → Bool))

/-- Restrict the permitted markings to the empty set or a singleton. -/
def singleMark : Set (carrier univ A) :=
  {p | (↑p.val.marks : Set (I → Bool)).Subsingleton}

theorem isClosed_singleMark : IsClosed (singleMark A) := by
  refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_)
  let U : Set (carrier univ A) := Subtype.val ⁻¹' basic p.val ∅ p.val.marks
  refine ⟨U, fun q hq hq' ↦ hp ?_, (isOpen_basic p.val _ _).preimage continuous_subtypeVal,
    mem_basic _ _ _⟩
  intro x hx y hy
  exact hq' ((hq.2 x hx).mp hx) ((hq.2 y hy).mp hy)

private theorem le_cellularity_singleMark : #A ≤ cellularity (singleMark A) := by
  classical
  let U (a : A) : Set (singleMark A) := {p | a.val ∈ p.val.val.marks}
  have hopen (a : A) : IsOpen (U a) := by
    refine isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
    let f (q : singleMark A) := q.val.val
    have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
    refine ⟨f ⁻¹' basic (f p) ∅ {a.val}, fun q hq ↦ ?_,
      (isOpen_basic _ _ _).preimage hf, mem_basic _ _ _⟩
    exact (hq.2 a.val (Finset.mem_singleton_self _)).mp hp
  have hn (a : A) : (U a).Nonempty := by
    let p : carrier univ A := ⟨⟨{a.val}, {a.val}, Finset.Subset.refl _⟩,
      by simp [carrier, a.property]⟩
    have hp : p ∈ singleMark A := by simp [singleMark, p]
    exact ⟨⟨p, hp⟩, Finset.mem_singleton_self _⟩
  have he {a b : A} {p : singleMark A} (ha : p ∈ U a) (hb : p ∈ U b) : a = b :=
    Subtype.ext (p.property ha hb)
  have hi : Function.Injective U := by
    intro a b h
    obtain ⟨p, hp⟩ := hn a
    exact he hp (h ▸ hp)
  rw [← mk_range_eq U hi]
  apply mk_le_cellularity
  · rintro _ ⟨a, rfl⟩
    exact ⟨hopen a, hn a⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
    exact disjoint_left.mpr fun p ha hb ↦ hne (congrArg U (he ha hb))

/-- Prescribed cellularity up to the full size of a cube, keeping the space Lindelöf. -/
theorem vec_singleMark [Infinite I] (hIA : #I ≤ #A) :
    classicSixVec (singleMark A ⊕ FortCard #I) = ![#A, #A, #A, ℵ₀, #I, 2 ^ #I] := by
  have hI := aleph0_le_mk I
  have : LindelofSpace (Point I) := lindelofDegree_eq_aleph0_iff.mp (lindelof_eq I)
  have : LindelofSpace (carrier univ A) :=
    isLindelof_iff_lindelofSpace.mp (isClosed_carrier isClosed_univ A).isLindelof
  have hL := lindelofDegree_eq_aleph0_iff.mpr
    (isLindelof_iff_lindelofSpace.mp (isClosed_singleMark A).isLindelof)
  have hw := (weight_subtype_le (singleMark A)).trans (weight_le univ A hIA)
  have hc := le_cellularity_singleMark A
  have hχ := (character_subtype_le (singleMark A)).trans (character_le univ A)
  have hcd := cellularity_le_density (singleMark A)
  have hdw := density_le_weight (singleMark A)
  have hC := le_antisymm ((hcd.trans hdw).trans hw) hc
  have hD := le_antisymm (hdw.trans hw) (hc.trans hcd)
  have hW := le_antisymm hw ((hc.trans hcd).trans hdw)
  have hm : #(I → Bool) = 2 ^ #I := by rw [mk_arrow, lift_id, lift_id, mk_bool]
  have hcard : card (singleMark A) = 2 ^ #I := by
    have : Infinite (univ : Set (I → Bool)) := aleph0_le_mk_iff.mp (by
      rw [mk_univ, hm]; exact hI.trans (cantor _).le)
    refine le_antisymm ((max_le_max le_rfl (mk_set_le (singleMark A))).trans ?_) ?_
    · change card (carrier univ A) ≤ _
      rw [card_eq univ A, mk_univ, hm]
    · let g (x : I → Bool) : singleMark A :=
        ⟨⟨⟨{x}, ∅, Finset.empty_subset _⟩, by simp [carrier]⟩, by simp [singleMark]⟩
      refine hm.ge.trans ((mk_le_of_injective (f := g) ?_).trans (mk_le_card _))
      exact fun _ _ h ↦ Finset.singleton_injective
        (congrArg (fun p : singleMark A ↦ p.val.val.support) h)
  ext i
  fin_cases i <;> simp [classicSixVec, cellularity_sum, density_sum, weight_sum, lindelofDegree_sum,
    character_sum, card_sum, FortCard.cellularity_eq hI, FortCard.density_eq hI,
    FortCard.weight_eq hI, FortCard.lindelofDegree_eq, FortCard.character_eq hI,
    FortCard.card_eq hI, hC, hD, hW, hL, max_eq_right hχ, hcard,
    max_eq_left hIA, max_eq_left (cantor #I).le]

end MarkedCube

/-- The partial duplicate vector for a prescribed number of disjoint open sets. -/
theorem exists_plateauPartialAD {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (_hc : θ ≤ 𝔠)
    (hμ : θ < μ) (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, ℵ₀, θ, 2 ^ θ] := by
  have : Infinite θ.out := aleph0_le_mk_iff.mp (hθ.trans_eq (mk_out θ).symm)
  have hm : #(θ.out → Bool) = 2 ^ θ := by rw [mk_arrow, lift_id, lift_id, mk_bool, mk_out]
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp (hs.trans_eq hm.symm)
  have hi : #θ.out ≤ #A := by rw [mk_out, hA]; exact hμ.le
  have : Infinite (FortCard #θ.out) := FortCard.infinite (aleph0_le_mk _)
  refine ⟨MarkedCube.singleMark A ⊕ FortCard #θ.out, inferInstance, inferInstance,
    inferInstance, ?_⟩
  rw [MarkedCube.vec_singleMark A hi, hA, mk_out]

assert_standard_axioms exists_plateauPartialAD

end TopologyByExample.Cardinals

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerPlateauChain
section _Consolidated_002

/-!
# Simultaneous gaps below the continuum and below the power set of ℵ₁

The cube of weight ℵ₁ is separable. A high value of its cardinality leaves
room for several intermediate sizes and weights even above the continuum.
Their comparisons also allow summands from the lower conditional chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Plateau

/-- Six lower levels and five upper levels between the three reference cardinals. -/
abbrev Hyp : Prop := aleph.{0} 6 < (𝔠 : Cardinal.{0}) ∧
  (Order.succ^[5]) (𝔠 : Cardinal.{0}) < 2 ^ aleph.{0} 1

/-- Iterated power sets starting from the power set of ℵ₁. -/
noncomputable def upperPower : Nat → Cardinal.{0}
  | 0 => 2 ^ aleph.{0} 1
  | n + 1 => 2 ^ upperPower n

/-- The common scale for all summands. -/
noncomputable def chain (n : Nat) : Cardinal.{0} :=
  if n < 7 then condChain n else if n < 13 then (Order.succ^[n - 7]) 𝔠 else upperPower (n - 13)

theorem chain_zero : chain 0 = ℵ₀ := rfl

theorem chain_one : chain 1 = aleph.{0} 1 := rfl

theorem chain_seven : chain 7 = 𝔠 := rfl

theorem chain_thirteen : chain 13 = 2 ^ aleph.{0} 1 := rfl

theorem chain_low {n : Nat} (hn : n ≤ 7) : chain n = condChain n := by
  rcases hn.eq_or_lt with rfl | h
  · exact condChain_seven.symm
  · exact ite_eq_left h

theorem chain_succ (i : Fin 5) :
    Order.succ (chain (i.val + 7)) = chain (i.val + 8) := by
  rw [chain, chain, ite_eq_right (by omega), ite_eq_left (by omega),
    ite_eq_right (by omega), ite_eq_left (by omega), show i.val + 7 - 7 = i.val by omega,
    show i.val + 8 - 7 = i.val + 1 by omega, Function.iterate_succ_apply']

theorem chain_strictMono (h : Hyp) : StrictMono chain := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  by_cases hn : n < 7
  · rw [chain_low (by omega), chain_low (by omega)]
    exact condChain_strictMono h.1 (Nat.lt_succ_self n)
  rcases lt_trichotomy n 12 with hlt | rfl | hgt
  · let i : Fin 5 := ⟨n - 7, by omega⟩
    rw [show n = i.val + 7 by dsimp [i]; omega, ← chain_succ i]
    exact Order.lt_succ _
  · exact h.2
  · rw [chain, chain, ite_eq_right (by omega), ite_eq_right (by omega),
      ite_eq_right (by omega), ite_eq_right (by omega),
      show n + 1 - 13 = n - 13 + 1 by omega, upperPower]
    exact Cardinal.cantor _

/-- Summands from the lower portion of the existing conditional chain. -/
inductive Small where
  | sub (i : Fin 8)
  | chi (i : Fin 8)
  | sorg (i : Fin 8)
  | niem (i : Fin 8)
  | dup (i : Fin 8)
  | pr (i : Fin 8)

/-- The corresponding conditional summand. -/
def Small.toCond : Small → CondAtom
  | .sub i => .sub i
  | .chi i => .cdcube i
  | .sorg i => .sorg i
  | .niem i => .niem i
  | .dup i => .adSub i
  | .pr i => .prSub i

theorem Small.bound (a : Small) (j : Fin 6) : a.toCond.vec j ≤ 7 := by
  cases a <;> fin_cases j <;> simp [toCond, CondAtom.vec] <;> omega

/-- Each of the first six steps in the scale is a successor step. -/
theorem chain_low_succ (i : Fin 6) :
    Order.succ (chain i.val) = chain (i.val + 1) := by
  fin_cases i
  · exact Cardinal.succ_aleph0
  · change Order.succ (aleph.{0} 1) = aleph 2
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 2) = aleph 3
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 3) = aleph 4
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 4) = aleph 5
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 5) = aleph 6
    rw [Cardinal.succ_aleph]
    norm_num

/-- Types of summands. Each upper parameter selects one of levels eight to twelve. -/
inductive Atom where
  | small (a : Small)
  | tail (i : Fin 6)
  | bern
  | disc (i : Nat)
  | fort (i : Nat)
  | sig (i : Nat)
  | cube
  | punct
  | dupcube
  | apex
  | tallApex
  | kat (i : Fin 5)
  | wide (i : Fin 5)
  | ad (i : Fin 5)
  | part (i : Fin 5)
  | dense (i : Fin 5)
  | marked (i : Fin 5)
  | partialAD (i : Fin 5)

/-- The levels of each summand's six invariants. -/
def Atom.vec : Atom → Fin 6 → Nat
  | .small a => a.toCond.vec
  | .tail i => let k := i.val + 1; ![0, k, k, 0, 0, k]
  | .bern => ![0, 7, 7, 0, 0, 7]
  | .disc k => ![k, k, k, k, 0, k]
  | .fort k => ![k, k, k, 0, k, k]
  | .sig k => ![0, k, k, 0, k, k]
  | .cube => ![0, 0, 1, 0, 1, 13]
  | .punct => ![0, 0, 13, 0, 1, 13]
  | .dupcube => ![13, 13, 13, 0, 1, 13]
  | .apex => ![0, 0, 13, 0, 13, 1]
  | .tallApex => ![0, 1, 14, 1, 14, 13]
  | .kat i => let k := i.val + 8; ![0, 1, k, k, 1, k]
  | .wide i => let k := i.val + 8; ![0, k, k, 1, 1, k]
  | .ad i => let k := i.val + 8; ![k, k, k, 1, 1, k]
  | .part i => ![0, 0, i.val + 8, 0, 1, 13]
  | .dense i => let k := i.val + 8; ![0, 0, k, k, 1, k]
  | .marked i => let k := i.val + 8; ![1, k, k, 0, 1, 13]
  | .partialAD i => let k := i.val + 8; ![k, k, k, 0, 1, 13]

/-- Every atomic vector comes from an infinite Hausdorff space. -/
theorem Atom.realised (h : Hyp) (a : Atom) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ chain (a.vec j) := by
  have hm := chain_strictMono h
  have lo (n : Nat) : ℵ₀ ≤ chain n := hm.monotone (Nat.zero_le n)
  have hθ : ℵ₀ ≤ aleph.{0} 1 := lo 1
  have hc : aleph.{0} 1 ≤ 𝔠 := hm.monotone (show 1 ≤ 7 by decide)
  have above (i : Fin 5) : aleph.{0} 1 < chain (i.val + 8) :=
    hm (show 1 < i.val + 8 by omega)
  have below (i : Fin 5) : chain (i.val + 8) ≤ 2 ^ aleph.{0} 1 :=
    hm.monotone (show i.val + 8 ≤ 13 by omega)
  cases a with
  | small b =>
    let a := b.toCond
    refine ⟨a.space h.1, a.instTop h.1, a.instInf h.1, a.instT2 h.1, ?_⟩
    rw [a.sound h.1]
    exact funext fun j ↦ (chain_low (b.bound j)).symm
  | tail i =>
    have hs : Order.succ (chain i.val) ≤ 2 ^ (ℵ₀ : Cardinal.{0}) := by
      rw [chain_low_succ, two_power_aleph0, ← chain_seven]
      exact hm.monotone (by omega)
    obtain ⟨X, t, hX, ht, hv⟩ := exists_plateauTail le_rfl aleph0_le_continuum (lo i.val) hs
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv, chain_low_succ]
    funext j
    fin_cases j <;> rfl
  | bern =>
    obtain ⟨X, t, hX, ht, hv⟩ := BernsteinLabels.exists_vec
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | disc i =>
    have hk := lo i
    refine ⟨DiscreteCard (chain i), inferInstance, DiscreteCard.infinite hk,
      inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, DiscreteCard.cellularity_eq hk,
      DiscreteCard.density_eq hk, DiscreteCard.weight_eq hk, DiscreteCard.lindelofDegree_eq hk,
      DiscreteCard.character_eq, DiscreteCard.card_eq hk]
  | fort i =>
    have hk := lo i
    refine ⟨FortCard (chain i), inferInstance, FortCard.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, FortCard.cellularity_eq hk,
      FortCard.density_eq hk, FortCard.weight_eq hk, FortCard.lindelofDegree_eq,
      FortCard.character_eq hk, FortCard.card_eq hk]
  | sig i =>
    have hk := lo i
    refine ⟨SigmaZero (chain i), inferInstance, SigmaZero.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, SigmaZero.cellularity_eq,
      SigmaZero.density_eq hk, SigmaZero.weight_eq hk, SigmaZero.lindelofDegree_eq,
      SigmaZero.character_eq hk, SigmaZero.card_eq hk]
  | cube =>
    refine ⟨CantorCube (aleph.{0} 1), inferInstance, CantorCube.infinite hθ, inferInstance, ?_⟩
    have hd : density (CantorCube (aleph.{0} 1)) = ℵ₀ :=
      le_antisymm (CantorCube.density_le_of_le_two_pow le_rfl (hc.trans two_power_aleph0.ge))
        (aleph0_le_density _)
    funext j
    fin_cases j <;> simp [vec, classicSixVec, chain_zero, chain_one, chain_thirteen,
      CantorCube.cellularity_eq, hd, CantorCube.weight_eq hθ, CantorCube.lindelofDegree_eq,
      CantorCube.character_eq hθ, CantorCube.card_eq hθ]
  | punct =>
    obtain ⟨X, t, hX, ht, hv⟩ := exists_plateauPuncture hθ hc (Cardinal.cantor _) le_rfl
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | dupcube =>
    have : Infinite (CantorCube (aleph.{0} 1)) := CantorCube.infinite hθ
    refine ⟨AlexandroffDup (CantorCube (aleph.{0} 1)), inferInstance, AlexandroffDup.infinite,
      inferInstance, ?_⟩
    rw [classicSixVec_alexandroffDup_cantor hθ]
    funext j
    fin_cases j <;> rfl
  | apex =>
    obtain ⟨X, t, hX, ht, hv⟩ := exists_plateauApex hθ hc
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | tallApex =>
    refine ⟨IndepTailApex _ (denseOnePointSumKatetovWitness hθ), inferInstance,
      IndepTailApex.infinite, inferInstance, ?_⟩
    rw [classicSixVec_indepTailApex_denseOnePoint_sum_katetov hθ]
    funext j
    fin_cases j <;> rfl
  | kat i =>
    refine ⟨KatetovDenseSub (aleph.{0} 1) (chain (i.val + 8)), inferInstance,
      KatetovDenseSub.infinite hθ (above i).le (below i), inferInstance, ?_⟩
    rw [classicSixVec_katetovDenseSub hθ (above i).le (below i)]
    funext j
    fin_cases j <;> rfl
  | wide i =>
    have hk : aleph.{0} 1 ≤ chain (i.val + 7) :=
      hm.monotone (show 1 ≤ i.val + 7 by omega)
    have hs : Order.succ (chain (i.val + 7)) ≤ 2 ^ aleph.{0} 1 := by
      rw [chain_succ]
      exact below i
    obtain ⟨X, t, hX, ht, hv⟩ := exists_plateauTail hθ hc hk hs
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv, chain_succ i]
    funext j
    fin_cases j <;> rfl
  | ad i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_plateauAD hθ hc (above i) (below i)
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | part i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_plateauPuncture hθ hc (above i) (below i)
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | dense i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_plateauDense hθ hc (above i) (below i)
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | marked i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      MarkedCube.exists_vec_of_le hθ (above i).le (below i)
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl
  | partialAD i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_plateauPartialAD hθ hc (above i) (below i)
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> rfl

/-- One initial summand and any finite number of further summands. -/
abbrev Recipe := Atom × List Atom

/-- Take maxima over all summands. -/
def levels (a : Atom) : List Atom → Fin 6 → Nat
  | [] => a.vec
  | b :: bs => fun j ↦ max (b.vec j) (levels a bs j)

theorem levels_realised (h : Hyp) (a : Atom) (l : List Atom) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ chain (levels a l j) := by
  induction l with
  | nil => exact a.realised h
  | cons b bs ih =>
    obtain ⟨X, t, hX, ht, hv⟩ := b.realised h
    obtain ⟨Y, s, hY, hs, hw⟩ := ih
    refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
    funext j
    rw [classicSixVec_sum, congrFun hv j, congrFun hw j]
    exact ((chain_strictMono h).monotone.map_max).symm

/-- Compress the cardinal levels of a sum to a dense rank. -/
def rank (p : Recipe) : Rank8 :=
  let v := levels p.1 p.2
  denseRankNat8 ![0, 7, v 0, v 1, v 2, v 3, v 4, v 5]

/-- Rank evaluation of the disjoint sums is sound. -/
theorem rank_realised (h : Hyp) (p : Recipe) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p := by
  obtain ⟨X, t, hX, ht, hv⟩ := levels_realised h p.1 p.2
  refine ⟨X, t, hX, ht, ?_⟩
  let v := levels p.1 p.2
  have he : classicEightVec X = fun i ↦ chain
      ((![0, 7, v 0, v 1, v 2, v 3, v 4, v 5] : Fin 8 → Nat) i) := by
    funext i
    fin_cases i
    · exact chain_zero.symm
    · exact chain_seven.symm
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono (chain_strictMono h)]
  rfl

assert_standard_axioms rank_realised

end TopologyByExample.Cardinals.Plateau

end
end _Consolidated_002
