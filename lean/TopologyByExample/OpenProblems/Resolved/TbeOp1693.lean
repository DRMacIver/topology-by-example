/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import all TopologyByExample.Forcing.TowerAutomorphisms.PermTower
import all TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
import TopologyByExample.Axioms.LeafBundle001
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Martin
import TopologyByExample.Forcing.TowerAutomorphisms.Permutations
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismRules
import TopologyByExample.OpenProblems.Resolved.Helpers.OcaTrivial

/-!
# A nowhere trivial automorphism with Martin's axiom

This proves the case of continuum ℵ₂ of Shelah and Steprāns, *Martin's axiom is consistent
with the existence of nowhere trivial automorphisms*, Theorem 2.1. In the mixed iteration
one can prescribe an infinite set of arguments for the escape from a given bound. To
prescribe the values instead, pull back under an earlier permutation and use coherence.
The diagonal argument now gives disagreement on every infinite set.

The arguments below adapt the proofs in `TowerAutomorphisms.Principle`,
`TowerAutomorphisms.PermTower`, `FilledTowers.Automorphism`
and `UniverseProperties.AutomorphismRules`,
written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1693

open Forcing Forcing.TransitiveModel Set

/-- An order automorphism modulo finite sets with no infinite region of agreement with the
preimage operation of any map. -/
@[expose] public def Nowhere : Prop :=
  ∃ Φ, SetTheory.LiftsOrderAut Φ ∧ ∀ g : ℕ → ℕ, ∀ A : Set ℕ,
    (∀ X, {n : ℕ | ¬ (n ∈ A → (n ∈ Φ X ↔ g n ∈ X))}.Finite) → A.Finite

private def LocalMap (w p F g a : ZFSet.{0}) : Prop :=
  ∀ x ∈ p, ∀ y ∈ p, ZFSet.pair x y ∈ F →
    ∃ k ∈ w, ∀ n ∈ w, k ∈ n → n ∈ a → (n ∈ y ↔ ∃ m ∈ x, ZFSet.pair n m ∈ g)

private def Statement (V : Set ZFSet.{0}) (p w : ZFSet.{0}) : Prop :=
  ∃ F ∈ V, ZFSet.IsFunc p p F ∧ LiftsOrderAut w p F ∧
    ∀ g ∈ V, ZFSet.IsFunc w w g → ∀ a ∈ p, LocalMap w p F g a →
      ∃ k ∈ w, ∀ n ∈ w, k ∈ n → n ∉ a

private abbrev Internal (V : Set ZFSet.{0}) [TransitiveModel V] :=
  Statement V (powersetIn V ZFSet.omega) ZFSet.omega

section Syntax

open PureDelta0 NontrivialAutomorphismIn

private theorem local_def (w p F g a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{0} ↦ LocalMap (ρ w) (ρ p) (ρ F) (ρ g) (ρ a)) :=
  ball p (ball (p + 1) ((pair_mem 1 0 (F + 2)).imp (bex (w + 2) (ball (w + 3) ((mem 1 0).imp
    ((mem 0 (a + 4)).imp ((mem 0 2).iff (bex 3 (pair_mem 1 0 (g + 5))))))))))

private theorem has_sentence : HasSentence Internal := by
  have h : PureFormula (fun T : Set ZFSet.{0} ↦ fun ρ ↦ Statement T (ρ 2) (ρ 3)) :=
    .ex ((isFunc 3 3 0).toPureFormula.and ((lifts_def 4 3 0).toPureFormula.and
      (.all (.imp (isFunc 5 5 0).toPureFormula (ball 4 ((local_def 6 5 2 1 0).imp
        (bex 6 (ball 7 ((mem 1 0).imp (mem 0 2).not))))).toPureFormula))))
  obtain ⟨φ, hs, hφ⟩ := PureFormula.exists_sentence_aleph2
    (P := fun T _ _ p w ↦ Statement T p w) h
  exact ⟨φ, hs, fun M _ ↦ hφ M⟩

open UniverseCode

private theorem local_iff {Φ : Set ℕ → Set ℕ} {g : ℕ → ℕ} {A : Set ℕ} :
    LocalMap ZFSet.omega (powersetIn univ ZFSet.omega) (R.graph R Φ) (nat.graph nat g) (R.enc A) ↔
      ∀ X, {n : ℕ | ¬ (n ∈ A → (n ∈ Φ X ↔ g n ∈ X))}.Finite := by
  have h (X : Set ℕ) (n : ℕ) : (∃ m ∈ R.enc X, ZFSet.pair (nat.enc n) m ∈ nat.graph nat g) ↔
      g n ∈ X := by
    refine nat.ex_subset_iff.trans ?_
    simp only [nat.pair_mem_graph nat]
    exact ⟨fun ⟨_, h, he⟩ ↦ he ▸ h, fun h ↦ ⟨_, h, rfl⟩⟩
  rw [LocalMap]
  simp only [R.all_iff, R.pair_mem_graph R, nat_almost_iff, mem_R, h]
  exact ⟨fun h X ↦ h X _ rfl, fun h X _ h' ↦ h' ▸ h X⟩

private theorem faithful : Internal univ ↔ Nowhere := by
  refine (R.ex_graph_iff R).trans (exists_congr fun Φ ↦ and_congr lifts_iff ?_)
  refine Iff.trans ⟨fun h g hg ↦ h g (mem_univ _) hg, fun h g _ hg ↦ h g hg⟩
    ((nat.all_graph_iff nat).trans (forall_congr' fun g ↦ ?_))
  refine R.all_iff.trans (forall_congr' fun A ↦ ?_)
  rw [local_iff, nat_almost_iff]
  simp only [mem_R, not_not, ofPred_mem_eq]

end Syntax

open Forcing.Tower Forcing.Tower.PermTower Forcing.PartitionTight

section Tower

variable {V : Set ZFSet.{0}} [TransitiveModel V] {T : ZFSet.{0}}
  {f : ZFSet.{0} → Equiv.Perm ℕ} {W : ZFSet.{0} → Set (Set ℕ)}

private def Escapes (V : Set ZFSet.{0}) (T : ZFSet.{0}) (f : ZFSet.{0} → Equiv.Perm ℕ)
    (W : ZFSet.{0} → Set (Set ℕ)) : Prop :=
  ∀ g : ℕ → ℕ, {n : ℕ | g n.unpair.1 = n.unpair.2} ∈ reals V →
    ∀ A ∈ reals V, A.Infinite →
      ∃ ζ ∈ T, {n : ℕ | g n.unpair.1 = n.unpair.2} ∈ W ζ ∧
        ∀ m, ∃ i, m ≤ i ∧ f ζ i ∈ A ∧ g (f ζ i) < i

private theorem differs (h : PermTower V T f W) (he : Escapes V T f W) {g : ℕ → ℕ}
    (hg : {n : ℕ | g n.unpair.1 = n.unpair.2} ∈ reals V) {A : Set ℕ} (ha : A ∈ reals V)
    (hi : A.Infinite) :
    ∃ ζ ∈ T, ∃ x ∈ W ζ, ∀ m, ∃ y, m < y ∧ y ∈ A ∧ ¬ (y ∈ f ζ '' x ↔ g y ∈ x) := by
  obtain ⟨ζ, hζ, hg, hi⟩ := he g hg A ha hi
  have hA := h.arith ζ hζ
  obtain ⟨Q, hQ, hQf⟩ := exists_ar_pair hA (R := fun i j ↦ f ζ i = j) (h.perm_mem ζ hζ)
  obtain ⟨O, hO, hOg⟩ := exists_ar_pair hA (R := fun i j ↦ g i = j) hg
  have hh : {n : ℕ | g (f ζ n.unpair.1) = n.unpair.2} ∈ W ζ := by
    have h1 : Ar (W ζ) fun p : ℕ × ℕ ↦ ∃ y : ℕ, Q (p.1, y) ∧ O (y, p.2) := by arith hA [hQ, hO]
    simp only [hQf, hOg, exists_eq_left'] at h1
    have h2 := h1.comp hA Primrec.unpair
    exact mem_of_ar h2
  refine ⟨ζ, hζ, _, diag_mem hA (h := fun i ↦ g (f ζ i)) hh, fun m ↦ ?_⟩
  obtain ⟨n, hn⟩ := ((Set.finite_le_nat m).image (f ζ).symm).bddAbove
  obtain ⟨i, hi, hy, hlt⟩ := hi (n + 1)
  refine ⟨f ζ i, ?_, hy, fun he ↦ ?_⟩
  · by_contra! hle
    have := hn ⟨_, hle, (f ζ).symm_apply_apply i⟩
    omega
  · rw [(f ζ).injective.mem_set_image] at he
    have h1 := diag_iff (fun i ↦ g (f ζ i)) i
    have h2 : Diag (fun i ↦ g (f ζ i)) i ↔ Diag (fun i ↦ g (f ζ i)) (g (f ζ i)) := he
    tauto

private theorem internal_of_escapes (h : PermTower V T f W) (he : Escapes V T f W) :
    Internal V := by
  have hω : ZFSet.omega.{0} ∈ V := omega_mem
  have hp := powersetIn_mem hω
  have hT := h.index_mem
  have hps (x : Set ℕ) : natSet.{0} x ∈ powersetIn V ZFSet.omega ↔ x ∈ reals V :=
    (mem_powersetIn hω).trans (and_iff_left (natSet_subset x))
  have hex {z : ZFSet.{0}} (hz : z ∈ powersetIn V ZFSet.omega) :
      ∃ x ∈ reals V, natSet x = z := by
    obtain ⟨hzV, hz⟩ := (mem_powersetIn hω).mp hz
    obtain ⟨x, rfl⟩ := exists_natSet hz
    exact ⟨x, hzV, rfl⟩
  obtain ⟨P, hP, hPf⟩ := h.definable
  let R (z z' : ZFSet.{0}) : Prop := ∃ ζ ∈ T, ∀ ζ' ∈ T, (ζ = ζ' ∨ ζ ∈ ζ') →
    ∃ k ∈ ZFSet.omega.{0}, ∀ y ∈ ZFSet.omega.{0}, k ∈ y →
      (y ∈ z' ↔ ∃ i ∈ ZFSet.omega.{0}, P ζ' i y ∧ i ∈ z)
  have hR : Definable2 V R := by
    simp only [R]
    zfdef [hP]
  have hRL (x x' : Set ℕ) : R (natSet x) (natSet x') ↔ Late T f x x' := by
    refine exists_congr fun ζ ↦ and_congr_right fun _ ↦ forall₂_congr fun ζ' hζ' ↦
      imp_congr_right fun _ ↦ ?_
    rw [exists_mem_omega]
    refine exists_congr fun k ↦ ⟨fun h y hy ↦ ?_, fun h y hy hky ↦ ?_⟩
    · have := h _ (zfNat_mem_omega y) (zfNat_mem_iff.mpr hy)
      simp only [zfNat_mem_natSet, exists_mem_omega, hPf ζ' hζ'] at this
      rw [this]
      exact ⟨fun ⟨i, hi, hx⟩ ↦ by rwa [← hi, Equiv.symm_apply_apply],
        fun hx ↦ ⟨_, (f ζ').apply_symm_apply y, hx⟩⟩
    · obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
      simp only [zfNat_mem_natSet, exists_mem_omega, hPf ζ' hζ']
      rw [h y (zfNat_mem_iff.mp hky)]
      exact ⟨fun hx ↦ ⟨_, (f ζ').apply_symm_apply y, hx⟩,
        fun ⟨i, hi, hx⟩ ↦ by rwa [← hi, Equiv.symm_apply_apply]⟩
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hp hp hR fun z hz ↦ by
    obtain ⟨x, hx, rfl⟩ := hex hz
    obtain ⟨ζ, hζ, hxζ⟩ := h.covers x hx
    exact ⟨_, (hps _).mpr (h.sub ζ hζ (image_mem h hζ hxζ).1), (hRL _ _).mpr (late h hζ hxζ)⟩
  have hFi := isFunction_of_isFunc hFf
  have hval {x x' : Set ℕ} (hx : x ∈ reals V)
      (hxx : ZFSet.pair (natSet x) (natSet x') ∈ F) : Late T f x x' := by
    have := hFR _ ((hps x).mpr hx)
    rwa [apply_eq_of_mem hFi hxx, hRL] at this
  have hval' {x : Set ℕ} (hx : x ∈ reals V) :
      ∃ x' ∈ reals V, ZFSet.pair (natSet x) (natSet x') ∈ F := by
    obtain ⟨z, hz, -⟩ := hFf.2 _ ((hps x).mpr hx)
    obtain ⟨x', hx', rfl⟩ := hex (ZFSet.pair_mem_prod.mp (hFf.1 hz)).2
    exact ⟨x', hx', hz⟩
  have hev {A : ZFSet.{0} → Prop} : (∃ k ∈ ZFSet.omega.{0}, ∀ n ∈ ZFSet.omega.{0}, k ∈ n → A n) ↔
      ∃ k : ℕ, ∀ n : ℕ, k < n → A (zfNat n) := by
    rw [exists_mem_omega]
    refine exists_congr fun k ↦ ⟨fun h n hn ↦ h _ (zfNat_mem_omega n) (zfNat_mem_iff.mpr hn),
      fun h n hn hkn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact h n (zfNat_mem_iff.mp hkn)
  refine ⟨F, hF, hFf, ⟨fun z hz w hw z' hz' w' hw' h1 h2 ↦ ?_, fun w hw ↦ ?_⟩,
    fun g hg hgf a ha hgF ↦ ?_⟩
  · obtain ⟨x, hx, rfl⟩ := hex hz
    obtain ⟨y, hy, rfl⟩ := hex hw
    obtain ⟨x', hx', rfl⟩ := hex hz'
    obtain ⟨y', hy', rfl⟩ := hex hw'
    obtain ⟨ζ, -, ⟨k₁, h3⟩, k₂, h4⟩ := exists_common h (hval hx h1) (hval hy h2)
    rw [hev, hev]
    simp only [zfNat_mem_natSet]
    constructor
    · rintro ⟨k, hk⟩
      obtain ⟨n, hn⟩ := exists_large (f ζ) (k + 1)
      refine ⟨max n (max k₁ k₂), fun y hy hyx ↦ ?_⟩
      rw [h4 y (by omega)]
      exact hk _ (hn y (by omega)) ((h3 y (by omega)).mp hyx)
    · rintro ⟨k, hk⟩
      obtain ⟨n, hn⟩ := exists_large (f ζ).symm (max k (max k₁ k₂) + 1)
      refine ⟨n, fun i hi hix ↦ ?_⟩
      have hl := hn i hi
      rw [Equiv.symm_symm] at hl
      have := hk (f ζ i) (by omega) ((h3 _ (by omega)).mpr (by rwa [Equiv.symm_apply_apply]))
      rwa [h4 _ (by omega), Equiv.symm_apply_apply] at this
  · obtain ⟨y, hy, rfl⟩ := hex hw
    obtain ⟨ζ, hζ, hyζ⟩ := h.covers y hy
    have hpre := (image_mem h hζ hyζ).2
    obtain ⟨x', hx', hxF⟩ := hval' (h.sub ζ hζ hpre)
    refine ⟨_, (hps _).mpr (h.sub ζ hζ hpre), _, (hps _).mpr hx', hxF, hev.mpr ?_⟩
    have hl := late h hζ hpre
    rw [Set.image_preimage_eq _ (f ζ).surjective] at hl
    obtain ⟨ζ', -, ⟨k₁, h3⟩, k₂, h4⟩ := exists_common h (hval (h.sub ζ hζ hpre) hxF) hl
    refine ⟨max k₁ k₂, fun n hn ↦ ?_⟩
    rw [zfNat_mem_natSet, zfNat_mem_natSet, h3 n (by omega), h4 n (by omega)]
  · obtain ⟨g', hg'⟩ : ∃ g' : ℕ → ℕ, ∀ n m, ZFSet.pair (zfNat n) (zfNat m) ∈ g ↔ g' n = m := by
      have (n : ℕ) : ∃ m : ℕ, ZFSet.pair (zfNat n) (zfNat m) ∈ g := by
        obtain ⟨m, hm, -⟩ := hgf.2 _ (zfNat_mem_omega n)
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hm)).2
        exact ⟨m, hm⟩
      choose g' h using this
      refine ⟨g', fun n m ↦ ⟨fun hm ↦ ?_, fun hm ↦ hm ▸ h n⟩⟩
      exact zfNat_injective ((isFunction_of_isFunc hgf).2 _ _ _ (h n) hm)
    have hgr : {n : ℕ | g' n.unpair.1 = n.unpair.2} ∈ reals V := by
      obtain ⟨φ, hφ, hp⟩ := CreatureQSet.exists_graph_of_primrec (V := V) (f := Nat.pair)
        Primrec₂.natPair
      refine mem_reals (P := fun x ↦ ∃ i ∈ ZFSet.omega.{0}, ∃ j ∈ ZFSet.omega.{0},
        ZFSet.pair (ZFSet.pair i j) x ∈ φ ∧ ZFSet.pair i j ∈ g) (by zfdef) fun n ↦ ?_
      simp only [exists_mem_omega, hp, hg', Set.mem_ofPred_eq]
      constructor
      · rintro ⟨i, j, rfl, h⟩
        simpa using h
      · exact fun h ↦ ⟨_, _, (Nat.pair_unpair n).symm, h⟩
    obtain ⟨A, hA, rfl⟩ := hex ha
    by_contra hn
    have hi : A.Infinite := by
      intro hf
      obtain ⟨k, hk⟩ := hf.bddAbove
      exact hn (hev.mpr ⟨k, fun n hn h ↦ hn.not_ge (hk (zfNat_mem_natSet.mp h))⟩)
    obtain ⟨ζ, hζ, x, hx, hdiff⟩ := differs h he hgr hA hi
    have hxV := h.sub ζ hζ hx
    obtain ⟨x', hx', hxF⟩ := hval' hxV
    obtain ⟨k, hk⟩ := hev.mp (hgF _ ((hps x).mpr hxV) _ ((hps x').mpr hx') hxF)
    obtain ⟨ζ', -, ⟨k₁, h3⟩, k₂, h4⟩ := exists_common h (hval hxV hxF) (late h hζ hx)
    obtain ⟨y, hy, hya, hne⟩ := hdiff (max k (max k₁ k₂))
    refine hne ?_
    rw [h4 y (by omega), ← h3 y (by omega), ← zfNat_mem_natSet (S := x'),
      hk y (by omega) (zfNat_mem_natSet.mpr hya)]
    constructor
    · rintro ⟨m, hm, hym⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hm)
      rw [(hg' y m).mp hym]
      exact zfNat_mem_natSet.mp hm
    · exact fun hm ↦ ⟨_, zfNat_mem_natSet.mpr hm, (hg' _ _).mpr rfl⟩

end Tower

section Mixed

open IndependentSplitting Forcing.MixedTower

variable {D : MixedTower.Code.{0}} {N : CTM.{0}} {B : Book N} {G : Set ZFSet.{0}}
  {β ζ : ZFSet.{0}} (hG : IsGeneric (B.poset B.index_top) G)

private theorem escape_on (ok : D.Ok N.carrier) (ht : MixedTower.IsTower D B) (hζT : ζ ∈ D.T)
    (hβ : D.Prev ζ β) {P : Set ℕ} (hp : P ∈ reals (St hG (B.index_lt (ok.T_sub hζT))))
    (hpi : P.Infinite) {g : ℕ → ℕ} (hg : {n : ℕ | g n.unpair.1 = n.unpair.2} ∈
      reals (St hG (B.index_lt (ok.T_sub hζT)))) (m : ℕ) :
    ∃ i, m ≤ i ∧ i ∈ P ∧ ∃ y, MixedTower.tow D G ζ i y ∧ g y < i := by
  have hA := arithClosed_reals (V := St hG (B.index_lt (ok.T_sub hζT)))
  obtain ⟨Q, hQ, hQg⟩ := exists_ar_pair hA (R := fun i j ↦ g i = j) hg
  obtain ⟨f, hf⟩ := MixedTower.exists_perm ok ht hG hβ.1
  have hP := RandomGuess.ar_mem hp
  obtain ⟨l, ⟨p, hpl, hmp, hpp, z, hz, hzp⟩, -, hl⟩ :=
    MixedTower.exists_stem hG ok ht hζT hβ
      (R := fun l ↦ ∃ p : ℕ × ℕ, p ∈ l ∧ m ≤ p.1 ∧ p.1 ∈ P ∧ ∃ z : ℕ, Q (p.2, z) ∧ z < p.1)
      (by arith hA [hQ, hP]) m fun n _ hn _ ↦ by
        refine ⟨P, hpi, fun j ↦ g (f j), fun C l i j y _ _ h3 h4 _ h6 h7 h8 h9 _ ↦
          ⟨(i, y), h8, by omega, h7, g y, (hQg _ _).mpr rfl, ?_⟩⟩
        rwa [← (hf j y).mp h9]
  exact ⟨p.1, hmp, hpp, p.2, hl _ _ hpl, (hQg _ _).mp hz ▸ hzp⟩

private theorem model (hT : D.T = limitStages N.carrier) (ok : D.Ok N.carrier)
    (hD : D.Full N.carrier) (ht : MixedTower.IsTower D B) :
    Internal (N.extend _ hG).carrier := by
  classical
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  choose! f hf using fun ζ (hζ : ζ ∈ D.T) ↦ MixedTower.exists_perm ok ht hG hζ
  have hord := isOrdinal_aleph2In (M := N.carrier)
  obtain ⟨P, hP, hPt⟩ := MixedTower.exists_definable_tow ok B.index_top hG
  -- each set of natural numbers belongs to an extension by the stages before some `ζ`
  have hst {x : Set ℕ} (hx : x ∈ reals (N.extend _ hG).carrier) : ∃ (ζ : ZFSet.{0}) (hζ : ζ ∈ D.T),
      ∃ β, D.Prev ζ β ∧ x ∈ reals (St hG (B.index_lt (ok.T_sub hζ))) := by
    obtain ⟨γ, hγ, -, h⟩ := exists_stage_reals hG hx
      (omega_subset_alephNatIn 2 (zfNat_mem_omega 0))
    obtain ⟨ζ, hζ, β, hγβ, hβ⟩ := exists_prev_above hT hγ
    refine ⟨ζ, hζ, β, hβ, st_mono hG (B.index_lt (ok.T_sub hζ)) (B.index_succ hγ)
      (fun z hz ↦ ?_) h⟩
    have hζo := hord.mem (ok.T_sub hζ)
    have hγζ := hζo.mem_trans hγβ hβ.2.1
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    exacts [hγζ, hζo.mem_trans hz hγζ]
  have hsucc {ζ : ZFSet.{0}} (hζ : ζ ∈ D.T) {x : Set ℕ}
      (h : x ∈ reals (St hG (B.index_lt (ok.T_sub hζ)))) :
      x ∈ reals (St hG (B.index_succ (ok.T_sub hζ))) :=
    st_mono hG (B.index_succ (ok.T_sub hζ)) (B.index_lt (ok.T_sub hζ))
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h
  let W (ζ : ZFSet.{0}) := {x | ∃ hζ : ζ ∈ D.T, x ∈ reals (St hG (B.index_succ (ok.T_sub hζ)))}
  have h : PermTower (N.extend _ hG).carrier D.T f W := by
    refine ⟨hsub ok.T_mem, fun ζ hζ ζ' hζ' ↦
        (hord.mem (ok.T_sub hζ)).mem_trichotomous (hord.mem (ok.T_sub hζ')),
      ⟨P, hP, fun ζ hζ i j ↦ (hPt ζ i j).trans (hf ζ hζ i j)⟩, fun ζ hζ ↦ ?_,
      fun ζ hζ x ⟨_, hx⟩ ↦ ?_,
      fun ζ hζ ↦ ⟨hζ, ?_⟩, fun ζ hζ ζ' hζ' hlt x ⟨_, hx⟩ ↦ ?_, fun x hx ↦ ?_, fun g hg ↦ ?_⟩
    · have := arithClosed_reals (V := St hG (B.index_succ (ok.T_sub hζ)))
      simpa [W, hζ] using this
    · have hi := B.index_succ (ok.T_sub hζ)
      exact Book.extend_mono B.index_top hi (B.index_subset hi) hG (res_gen hG hi) hx
    · have := MixedTower.tow_mem_stage hG ok (B.index_succ (ok.T_sub hζ)) (ZFSet.mem_insert ζ ζ)
      simpa only [hf ζ hζ] using this
    · obtain ⟨n, hn⟩ := MixedTower.coherent hG ok hD ht hζ hζ' hlt hx
      exact ⟨n, fun i hi ↦ hn i hi _ _ ((hf ζ' hζ' _ _).mpr rfl)
        ((hf ζ hζ _ _).mpr ((f ζ).apply_symm_apply _))⟩
    · obtain ⟨ζ, hζ, -, -, h⟩ := hst hx
      exact ⟨ζ, hζ, hζ, hsucc hζ h⟩
    · obtain ⟨ζ, hζ, β, hβ, h⟩ := hst hg
      refine ⟨ζ, hζ, ⟨hζ, hsucc hζ h⟩, fun m ↦ ?_⟩
      obtain ⟨i, hi, y, hy, hlt⟩ := MixedTower.exists_small hG ok ht hζ hβ h m
      exact ⟨i, hi, (hf _ hζ i y).mp hy ▸ hlt⟩
  apply internal_of_escapes h
  intro g hg A ha hai
  obtain ⟨α, hα, hA⟩ := h.covers A ha
  let S := f α ⁻¹' A
  have hS : S ∈ W α := (image_mem h hα hA).2
  have hi : S.Infinite := fun hfin ↦ hai (by
    simpa only [S, image_preimage_eq _ (f α).surjective] using hfin.image (f α))
  obtain ⟨γ, hγ, hαγ, hgg⟩ := exists_stage_reals hG hg (succ_mem_aleph2In (ok.T_sub hα))
  obtain ⟨ζ, hζ, β, hγβ, hβ⟩ := exists_prev_above hT hγ
  have hζo := hord.mem (ok.T_sub hζ)
  have hγζ := hζo.mem_trans hγβ hβ.2.1
  have hαζ := hζo.mem_trans (hαγ (ZFSet.mem_insert _ _)) hγζ
  have hgζ := st_mono hG (B.index_lt (ok.T_sub hζ)) (B.index_succ hγ)
    (fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun e ↦ e ▸ hγζ)
      (fun h ↦ hζo.mem_trans h hγζ)) hgg
  have hsζ : S ∈ reals (St hG (B.index_lt (ok.T_sub hζ))) :=
    st_mono hG (B.index_lt (ok.T_sub hζ)) (B.index_succ (ok.T_sub hα))
      (fun _ hz ↦ hζo.mem_trans (hαγ hz) hγζ) hS.choose_spec
  obtain ⟨n, hn⟩ := h.coherent α hα ζ hζ hαζ S hS
  refine ⟨ζ, hζ, ⟨hζ, hsucc hζ hgζ⟩, fun m ↦ ?_⟩
  obtain ⟨i, hi, his, y, hy, hlt⟩ := escape_on hG ok ht hζ hβ hsζ hi hgζ (max m n)
  obtain rfl := (hf ζ hζ i y).mp hy
  refine ⟨i, le_trans (le_max_left _ _) hi, ?_, hlt⟩
  simpa only [S, mem_preimage, Equiv.apply_symm_apply] using
    (hn i (le_trans (le_max_right _ _) hi)).mp his

end Mixed

/-- Martin's axiom at ℵ₁, continuum ℵ₂ and the nowhere trivial automorphism hold together. -/
@[expose] public def Hypothesis : Prop :=
  (SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) ∧
    Nowhere

/-- A joint certificate obtained by taking the mixed iteration over a model of GCH. -/
public noncomputable def certificate : ConsistentWithZFC Hypothesis := by
  apply Classical.choice
  obtain ⟨M, -, hg, -, -⟩ := exists_ctm_constructible.{0}
  obtain ⟨D, B, hT, ok, hD, ht, hMA⟩ := MixedTower.exists_martinAxiom_book M hg
  let P := B.poset B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  have hCH : ¬ CHIn (M.extend P hG).carrier := fun h ↦
    chIn_implies_not_martinAxiomAleph1In h (hMA G hG)
  have hc : ContinuumEqAleph2In (M.extend P hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH,
      (ccc_aleph2_poset_cardinal_bounds M _ (fsIter_hasCCC M B.mem B.func _ B.index_top)
        hasInjectionIn_fsDomain_aleph2 hg hG).1⟩
  refine CTM.Witnesses.consistent (M := M.extend P hG) (.and (.and ?_ ?_) ?_)
  · exact ⟨martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_martinAxiomAleph1Sentence_iff.mpr (hMA G hG)⟩
  · exact ⟨continuumEqAleph2IndependentOfZFC.toConsistentWithZFC,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩
  · exact CTM.Witnesses.of_sentence has_sentence faithful (model hG hT ok hD ht)

open Solutions.OcaTrivial

/-- The Stone dual witnesses the positive consistency direction of TBE-OP-1693. -/
public theorem proved (h : Hypothesis) :
    Opit1SetTheoretic.HartVanMillMaNotChTotallyNontrivialAutohomeo := by
  obtain ⟨hma, hch⟩ := martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 h.1
  obtain ⟨Φ, hΦ, hn⟩ := h.2
  obtain ⟨H, hH⟩ := hΦ.exists_homeomorph
  refine ⟨hma, hch, H, fun A ha ↦ ?_⟩
  rintro ⟨g, -, hg⟩
  apply ha
  apply hn g A
  intro X
  have he : star (A ∩ Φ X) = star (A ∩ (g ⁻¹' X)) := by
    rw [Stone.star_inter, Stone.star_inter]
    refine Set.ext fun U ↦ and_congr_right fun hu ↦ ?_
    rw [Stone.mem_star, ← hH, hg U hu, Ultrafilter.mem_map, Stone.mem_star]
  have h1 := Stone.star_subset_iff.mp he.subset
  have h2 := Stone.star_subset_iff.mp he.symm.subset
  refine (h1.union h2).subset fun n hn ↦ ?_
  simp only [mem_ofPred_eq, Classical.not_imp, mem_union, mem_sdiff, mem_inter_iff,
    mem_preimage] at hn ⊢
  tauto

end TopologyByExample.OpenProblems.Resolved.TbeOp1693
