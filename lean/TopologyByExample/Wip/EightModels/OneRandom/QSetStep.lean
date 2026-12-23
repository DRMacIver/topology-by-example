/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.RandomValues
public import TopologyByExample.Forcing.PartitionTight.Pieces
public import TopologyByExample.Forcing.Universe.Properties
public import TopologyByExample.Forcing.OneRandom.Reading
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Strings
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Wip.EightModels.OneRandom.Invariants
import TopologyByExample.Wip.EightModels.OneRandom.QSetCode
import all TopologyByExample.Forcing.ColumnModels.RandomValues
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.PartitionTight.Strings
import all TopologyByExample.Forcing.RandomExtension.PartitionGeneric
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.OneRandom.Reading

/-!
# `Q`-sets after adding one random real

Let `𝔟 > ℵ₁` in the ground model, and let there be an uncountable `Q`-set. Then there is an
uncountable `Q`-set in each extension by one random real.

A condition belongs to the generic filter if and only if the random real is a branch of a tree in
the ground model. By the countable chain condition, a subset of a set `X` of the ground model
consists of the `z` such that the real is a branch of one of countably many trees given by `z`. The
uniform codes for the subsets of a `Q`-set then give an `F_σ`-set of the extension.

The statement is that of the notes on models with one random real in pull request 1717 of this
repository, by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OneRandom

open TransitiveModel PartitionTight PartitionForcing CreatureQSet RandomColumns Encodable

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The string `s` for the random real does not leave the tree of the condition `p`. -/
private def Admits (M : Set ZFSet.{u}) [TransitiveModel M] (p s : ZFSet.{u}) : Prop :=
  ∃ e ∈ funsIn M ZFSet.omega ZFSet.omega, ∃ T ∈ powersetIn M rndBinSeqs.{u}, p = ZFSet.pair e T ∧
    ∀ t ∈ rndBinSeqs.{u}, (∀ i ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair i b ∈ t →
      ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair i m ∈ e ∧ ZFSet.pair m b ∈ s) → t ∈ T

private theorem definable2_admits : Definable2 M (Admits M) := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hB := rndBinSeqs_mem (M := M)
  have hF := funsIn_mem hω hω
  have hP := powersetIn_mem hB
  have h2 : zfNat.{u} 2 ∈ M := trans hω (zfNat_mem_omega 2)
  unfold Admits
  zfdef

/-- The point given by a sequence of coin tosses belongs to the closed set of a condition if and
only if all its initial segments are admitted. -/
private theorem mem_randomSet_iff {p : ZFSet.{u}}
    (hp : p ∈ (randomPoset M ZFSet.omega omega_mem fun _ h ↦ h).P) (x : ZFSet.{u} → Bool) :
    x ∈ randomSet p ↔ ∀ l, Admits M p (toSet (seg (point x) l)) := by
  obtain ⟨e, he, T, hT, rfl, hi, -, -, -⟩ := (mem_randomPoset_P omega_mem fun _ h ↦ h).mp hp
  have hef := isFunction_of_isFunc hi.1
  have key : x ∈ randomSet (ZFSet.pair e T) ↔ ∀ n, word (along x e) n ∈ T := by
    rw [randomSet_pair]
    exact Iff.rfl
  rw [key]
  constructor
  · refine fun h l ↦ ⟨e, he, T, hT, rfl, fun t ht hts ↦ ?_⟩
    obtain ⟨y, n, rfl⟩ := exists_word ht
    rw [word_eq_iff.mpr fun i hi ↦ ?_]
    · exact h n
    obtain ⟨m, -, hm, hb⟩ := hts _ (zfNat_mem_omega i) _ (RandomColumns.bit_mem (y i))
      (pair_mem_word.mpr ⟨i, hi, rfl, rfl⟩)
    rw [← word_eq] at hb
    obtain ⟨m, -, rfl, h4⟩ := pair_mem_word.mp hb
    rw [RandomColumns.bit_injective h4, along, apply_eq_of_mem hef hm, point]
  · intro h n
    have hex (i : ℕ) : ∃ j : ℕ, apply e (zfNat i) = zfNat j :=
      mem_omega_iff.mp (apply_mem_codomain hi.1 (zfNat_mem_omega i))
    choose ε hε using hex
    obtain ⟨e', -, T', -, he', h'⟩ := h ((Finset.range n).sup ε + 1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    refine h' _ (word_mem _ _) fun i _ b _ hb ↦ ?_
    obtain ⟨i, hin, rfl, rfl⟩ := pair_mem_word.mp hb
    refine ⟨_, zfNat_mem_omega (ε i), hε i ▸ pair_along hi i, ?_⟩
    rw [← word_eq]
    exact pair_mem_word.mpr ⟨ε i, Nat.lt_succ_of_le (Finset.le_sup (Finset.mem_range.mpr hin)), rfl,
      by rw [along, hε, point]⟩

section

variable (M : CTM.{u}) {x : ZFSet.{u} → Bool}
  (hx : IsGeneric (randomPoset M.carrier ZFSet.omega omega_mem fun _ h ↦ h)
    (pointFilter M omega_mem (fun _ h ↦ h) x))

/-- **Branches.** For each subset of a set `X` of the ground model there is a relation of the ground
model between the points of `X` and codes of pairs of a number and a string such that the subset
consists of the points for which the random real is a branch for one of the numbers. -/
theorem exists_branches {X A : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hA : A ∈ (model M omega_mem (fun _ h ↦ h) hx).carrier) :
    ∃ D ∈ M.carrier, ∀ z ∈ X, z ∈ A ↔
      ∃ k : ℕ, ∀ l, ZFSet.pair z (zfNat (encode (k, seg (point x) l))) ∈ D := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hB := rndBinSeqs_mem (M := M.carrier)
  let P := randomPoset M.carrier ZFSet.omega omega_mem fun _ h ↦ h
  have hP : P.P ∈ M.carrier := P.P_mem
  have hle : P.le ∈ M.carrier := P.le_mem
  have hPω := prod_mem hP hω
  have hPPω := powersetIn_mem hPω
  obtain ⟨E, hE, hEm, hEA⟩ := exists_decisions M P hx hA hX
  -- a countable set of conditions which decides the truth at each point
  let J (z j : ZFSet.{u}) : Prop :=
    (∀ p ∈ P.P, ∀ p' ∈ P.P, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair p k ∈ j → ZFSet.pair p' k ∈ j →
      p = p') ∧ (∀ p ∈ P.P, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair p k ∈ j → ZFSet.pair p z ∈ E) ∧
        ∀ q ∈ P.P, ZFSet.pair q z ∈ E → ∃ p ∈ P.P, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair p k ∈ j ∧
          ∃ r ∈ P.P, ZFSet.pair r q ∈ P.le ∧ ZFSet.pair r p ∈ P.le
  have hJ : Definable2 M.carrier J := by unfold J; zfdef
  obtain ⟨F, hF, hFf, hFJ⟩ := exists_selector_of_definable hX hPPω hJ fun z hz ↦ by
    have hzM := trans hX hz
    obtain ⟨B, hB, hBS, hmax⟩ := exists_max_antichain_in_subset P
      (S := ZFSet.sep (fun p ↦ ZFSet.pair p z ∈ E) P.P)
      (sep_mem_of_definable (by zfdef) hP) ZFSet.sep_subset
    obtain ⟨hBM, ha⟩ := (mem_antichainsIn P).mp hB
    obtain ⟨j, hj, hji⟩ := randomPoset_hasCCC hω (fun _ h ↦ h) B hBM ha
    refine ⟨j, (mem_powersetIn hPω).mpr ⟨hj, fun w hw ↦ ?_⟩, fun p _ p' _ k _ h h' ↦ ?_,
      fun p _ k _ h ↦ ?_, fun q hq hqz ↦ ?_⟩
    · obtain ⟨p, hp, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hji.1.1 hw)
      exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp (hBS hp)).1, hk⟩
    · have h1 := ZFSet.pair_mem_prod.mp (hji.1.1 h)
      exact hji.2 p h1.1 p' (ZFSet.pair_mem_prod.mp (hji.1.1 h')).1 k h1.2 h h'
    · exact (ZFSet.mem_sep.mp (hBS (ZFSet.pair_mem_prod.mp (hji.1.1 h)).1)).2
    · obtain ⟨p, hp, r, hr, h1, h2⟩ := hmax q (ZFSet.mem_sep.mpr ⟨hq, hqz⟩)
      obtain ⟨k, hk, -⟩ := hji.1.2 p hp
      exact ⟨p, (ZFSet.mem_sep.mp (hBS hp)).1, k, (ZFSet.pair_mem_prod.mp (hji.1.1 hk)).2, hk, r,
        hr, h1, h2⟩
  have hFm {z : ZFSet.{u}} (hz : z ∈ X) (j : ZFSet.{u}) : ZFSet.pair z j ∈ F ↔ apply F z = j := by
    refine ⟨apply_eq_of_mem (isFunction_of_isFunc hFf), ?_⟩
    rintro rfl
    exact pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hz)
  obtain ⟨K, hK, hKs⟩ := exists_coding (W := M.carrier)
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := M.carrier) (f := Nat.pair) Primrec₂.natPair
  have hAd := definable2_admits (M := M.carrier)
  let R (z n : ZFSet.{u}) : Prop := ∃ k ∈ ZFSet.omega.{u}, ∃ c ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair k c) n ∈ φ ∧ ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair s c ∈ K ∧
      ∃ j ∈ powersetIn M.carrier (ZFSet.prod P.P ZFSet.omega), ZFSet.pair z j ∈ F ∧
        ∃ p ∈ P.P, ZFSet.pair p k ∈ j ∧ Admits M.carrier p s
  have hR : Definable2 M.carrier R := by unfold R; zfdef [hAd]
  have hRm {z : ZFSet.{u}} (hz : z ∈ X) (k : ℕ) (s : Str) :
      ZFSet.pair z (zfNat (encode (k, s))) ∈ ZFSet.pairSep R X ZFSet.omega ↔
        ∃ p ∈ P.P, ZFSet.pair p (zfNat k) ∈ apply F z ∧ Admits M.carrier p (toSet s) := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, -, _, -, he, k', hk', c, hc, hkc, s', hs', hsc, j, -, hj, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk'
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      obtain ⟨s', rfl⟩ := exists_toSet hs'
      obtain rfl := (hKs s' c).mp hsc
      obtain ⟨rfl, h1⟩ := Nat.pair_eq_pair.mp ((hp _ _ _).mp hkc)
      obtain rfl := encode_injective h1
      rwa [(hFm hz j).mp hj]
    · intro h
      exact ⟨z, hz, _, zfNat_mem_omega _, rfl, _, zfNat_mem_omega k, _, zfNat_mem_omega (encode s),
        (hp _ _ _).mpr rfl, _, toSet_mem s, (hKs s _).mpr rfl, _, apply_mem_codomain hFf hz,
        (hFm hz _).mpr rfl, h⟩
  refine ⟨_, pairSep_mem hR hX hω, fun z hz ↦ ?_⟩
  obtain ⟨hJ1, hJ2, hJ3⟩ := hFJ z hz
  have hzM := trans hX hz
  have hjM : apply F z ∈ M.carrier :=
    ((mem_powersetIn hPω).mp (apply_mem_codomain hFf hz)).1
  rw [hEA z hz]
  simp only [hRm hz]
  constructor
  · rintro ⟨q, hq, hqz⟩
    -- the generic filter contains one of the countably many conditions
    let Δ := ZFSet.sep (fun r ↦ (∃ p ∈ P.P, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair p k ∈ apply F z ∧
      ZFSet.pair r p ∈ P.le) ∨ ∀ p ∈ P.P, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair p k ∈ apply F z →
        ∀ s ∈ P.P, ZFSet.pair s r ∈ P.le → ¬ ZFSet.pair s p ∈ P.le) P.P
    have hΔ : Δ ∈ M.carrier := sep_mem_of_definable (by zfdef) hP
    obtain ⟨r, hr, hrΔ⟩ := hx.meets_dense Δ hΔ fun r hr ↦ by
      by_cases h : ∃ p ∈ P.P, ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair p k ∈ apply F z ∧
          ∃ s ∈ P.P, ZFSet.pair s r ∈ P.le ∧ ZFSet.pair s p ∈ P.le
      · obtain ⟨p, hp, k, hk, hpk, s, hs, h1, h2⟩ := h
        exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inl ⟨p, hp, k, hk, hpk, h2⟩⟩, h1⟩
      · push Not at h
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr h⟩, .refl hr⟩
    obtain ⟨p, hpP, k, hk, hpk, hrp⟩ : ∃ p ∈ P.P, ∃ k ∈ ZFSet.omega.{u},
        ZFSet.pair p k ∈ apply F z ∧ ZFSet.pair r p ∈ P.le := by
      refine (ZFSet.mem_sep.mp hrΔ).2.resolve_right fun h ↦ ?_
      obtain ⟨s, hs, hsr, hsq⟩ := hx.directed hr hq
      obtain ⟨p, hp, k, hk, hpk, t, ht, h1, h2⟩ := hJ3 s (hx.subset hs) (hEm _ _ _ hsq hqz)
      exact h p hp k hk hpk t ht (ForcingPoset.Le.trans h1 hsr) h2
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have hxp : x ∈ randomSet p := (hx.upward hr hpP hrp).2
    exact ⟨k, fun l ↦ ⟨p, hpP, hpk, (mem_randomSet_iff hpP x).mp hxp l⟩⟩
  · rintro ⟨k, hk⟩
    obtain ⟨p, hp, hpk, -⟩ := hk 0
    refine ⟨p, ⟨hp, (mem_randomSet_iff hp x).mpr fun l ↦ ?_⟩, hJ2 p hp _ (zfNat_mem_omega k) hpk⟩
    obtain ⟨p', hp', hpk', h⟩ := hk l
    rwa [hJ1 p hp p' hp' _ (zfNat_mem_omega k) hpk hpk']

/-- **`Q`-sets survive one random real** if `𝔟 > ℵ₁` in the ground model. -/
theorem existsQSetIn_model (hb : ¬ BoundingNumberEqAleph1In M.carrier)
    (hQ : ExistsQSetIn M.carrier) :
    ExistsQSetIn (model M omega_mem (fun _ h ↦ h) hx).carrier := by
  have hs : M.carrier ⊆ (model M omega_mem (fun _ h ↦ h) hx).carrier :=
    subset_genericExtension _ hx.one_mem
  have h1 : aleph1In (model M omega_mem (fun _ h ↦ h) hx).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (randomPoset_hasCCC omega_mem fun _ h ↦ h) hx
  have ha : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  obtain ⟨X₁, hX₁, hXu, hXQ⟩ := hQ
  -- a part of size `ℵ₁`
  obtain ⟨g, hg, hgi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX₁ hXu
  have hX : ran g ∈ M.carrier := ran_mem hg
  have hsub : ran g ⊆ X₁ := fun z hz ↦ by
    obtain ⟨ξ, hξ⟩ := mem_ran.mp hz
    exact (ZFSet.pair_mem_prod.mp (hgi.1.1 hξ)).2
  have hQ : IsQSetIn M.carrier (ran g) := ⟨fun _ h ↦ hXQ.1 (hsub h), fun A hA hAX ↦ by
    obtain ⟨ℱ, hℱ, hc, h⟩ := hXQ.2 A hA fun _ h ↦ hsub (hAX h)
    exact ⟨ℱ, hℱ, hc, fun z hz ↦ h z (hsub hz)⟩⟩
  refine ⟨ran g, hs hX, fun hc ↦ ?_, fun z hz ↦ ?_, fun A hA _ ↦ ?_⟩
  · refine not_isCountableIn_aleph1In (M := (model M omega_mem (fun _ h ↦ h) hx).carrier) ?_
    refine hasInjectionIn_trans aleph1In_mem (hs hX) omega_mem ⟨g, hs hg, ⟨fun w hw ↦ ?_, ?_⟩,
      fun ξ hξ η hη z _ h2 h3 ↦ ?_⟩ hc
    · obtain ⟨ξ, hξ, z, -, rfl⟩ := ZFSet.mem_prod.mp (hgi.1.1 hw)
      exact ZFSet.pair_mem_prod.mpr ⟨h1 ▸ hξ, mem_ran.mpr ⟨ξ, hw⟩⟩
    · exact h1 ▸ hgi.1.2
    · exact hgi.2 ξ (h1 ▸ hξ) η (h1 ▸ hη) z (ZFSet.pair_mem_prod.mp (hgi.1.1 h2)).2 h2 h3
  · obtain ⟨h2, h3⟩ := mem_cantorRealsIn.mp (hQ.1 hz)
    exact mem_cantorRealsIn.mpr ⟨hs h2, h3⟩
  · obtain ⟨D, hD, hDA⟩ := exists_branches M hx hX hA
    exact exists_family_of_branches hs hb hX (hasInjectionIn_ran_of_func ha hg hgi.1) hQ hD
      (ones_mem M hx) hDA

end

end TopologyByExample.Forcing.OneRandom
