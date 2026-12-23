/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.RandomExtension.Model
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Profiles from the values of the invariants

This file collects the steps shared by the constructions of universes. A few values of cardinal
invariants determine the others. A model of `𝔠 = ℵ₂` with given invariants has the full profile
after a last step. For an extension of a ground model by a small ccc poset, and for the extension by
`ℵ₂` random reals, the ground model decides whether `2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace InvariantValues

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s b d c n B P : Bool}

/-- If `𝔡 > ℵ₁` and Borel's conjecture fails, four values remain. -/
theorem of_large (hs : s ↔ SplittingNumberEqAleph1In N) (hb : b ↔ ¬ BoundingNumberEqAleph1In N)
    (hc : c ↔ ¬ MeagreCoveringEqAleph1In N) (hn : n ↔ ¬ MeagreUniformityEqAleph1In N)
    (hd : ¬ DominatingNumberEqAleph1In N) (hB : ¬ BorelIn N) :
    InvariantValues N s b true c n false false :=
  ⟨hs, hb, iff_of_true rfl hd, hc, hn, iff_of_false Bool.false_ne_true hB,
    iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd)⟩

/-- If `𝔡 = ℵ₁`, two values remain. -/
theorem of_dominating (hd : DominatingNumberEqAleph1In N)
    (hn : n ↔ ¬ MeagreUniformityEqAleph1In N) (hP : P ↔ ClosedPartitionIn N) :
    InvariantValues N true false false false n false P := by
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hf := Bool.false_ne_true
  exact ⟨iff_of_true rfl (dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd),
    iff_of_false hf (not_not_intro hb), iff_of_false hf (not_not_intro hd),
    iff_of_false hf (not_not_intro
      (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd)), hn,
    iff_of_false hf (not_borelIn_of_boundingNumberEqAleph1In hb), hP⟩

/-- The values determine the profile of a model with an uncountable `Q`-set and `𝔱 = ℵ₁`. -/
theorem holds_withQSet (h : InvariantValues N s b d c n B P) {sh : Bool}
    (hc : ContinuumEqAleph2In N) (hQ : ExistsQSetIn N) (ht : TowerNumberEqAleph1In N)
    (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N) :
    (UniverseProfile.withQSet s b d c n B P sh).Holds N :=
  UniverseProfile.holds_withQSet
    ⟨iff_of_false Bool.false_ne_true (continuumEqAleph2In_implies_not_chIn hc),
      iff_of_false Bool.false_ne_true (not_not_intro hQ.powerAleph1EqContinuumIn), h.splitting,
      h.bounding, h.dominating, h.covering, h.uniformity, h.borel, h.partition⟩ hT hQ ht

/-- The values determine the profile of a model of `¬ CH` without Souslin trees and without
uncountable `Q`-sets. -/
theorem holds_withoutTree (h : InvariantValues N s b d c n B P) {power : Bool}
    (hCH : ¬ CHIn N) (hp : power ↔ ¬ PowerAleph1EqContinuumIn N)
    (hT : ¬ ExistsBinarySouslinTreeIn N) (hQ : ¬ ExistsQSetIn N) :
    (UniverseProfile.withoutTree power s b d c n B P).Holds N :=
  UniverseProfile.holds_withoutTree
    ⟨iff_of_false Bool.false_ne_true hCH, hp, h.splitting,
      h.bounding, h.dominating, h.covering, h.uniformity, h.borel, h.partition⟩ hT hQ

end InvariantValues

variable {s b d c n B P : Bool}

/-- What is needed of a model of `𝔠 = ℵ₂` to obtain a profile with a Souslin tree. If `2^ℵ₁ = 𝔠`,
the last step uses one of two Souslin trees, and the other one remains. -/
structure HasTrees (W : Set ZFSet.{u}) [TransitiveModel W] (power : Bool) : Prop where
  power_iff : power ↔ ¬ PowerAleph1EqContinuumIn W
  pair : power = false → SouslinPairIn W
  tree : power = true → ExistsBinarySouslinTreeIn W

/-- A model of `𝔠 = ℵ₂` with suitable Souslin trees has the profile given by its invariants after a
last step. -/
theorem HasTrees.exists_withTree {power : Bool} {W : CTM.{u}} (h : HasTrees W.carrier power)
    (hc : ContinuumEqAleph2In W.carrier) (hv : InvariantValues W.carrier s b d c n B P)
    (hB : B = true → b = true) (hP : P = false → d = true) :
    ∃ N, LastStep W N ∧ (UniverseProfile.withTree power s b d c n B P).Holds N.carrier := by
  have hcell := hv.cell_withTree power hc h.power_iff
  cases power
  · exact UniverseProfile.exists_of_pair W hcell (h.pair rfl) hB hP
  · exact ⟨W, .refl, UniverseProfile.holds_of_power hcell (h.tree rfl)⟩

/-- A model in which some Souslin tree codes a pair of Souslin trees with ccc product, as long as it
remains a Souslin tree. -/
@[expose] def CodesPair (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ W ∈ V, IsBinarySouslinTreeIn V W ∧ ∀ (K : Set ZFSet.{u}) [TransitiveModel K], V ⊆ K →
    aleph1In K = aleph1In V → IsBinarySouslinTreeIn K W → SouslinPairIn K

/-- The models over which a small ccc poset gives a model with suitable Souslin trees. Either
`2^ℵ₁ ≤ ℵ₂` and a Souslin tree codes a pair, or `2^ℵ₁ > ℵ₂` and there is a Souslin tree. -/
structure TreeBase (V : Set ZFSet.{u}) [TransitiveModel V] (power : Bool) : Prop where
  power_iff : power ↔ ¬ HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V)
  codes : power = false → CodesPair V
  tree : ExistsBinarySouslinTreeIn V

/-- Ground models are bases. -/
theorem IsGround.treeBase {M : Set ZFSet.{u}} [TransitiveModel M] {power : Bool}
    (h : IsGround M power) : TreeBase M power where
  power_iff := by
    cases power
    · exact iff_of_false Bool.false_ne_true (not_not_intro (h.gch rfl _ aleph1In_mem
        isCardinalIn_aleph1In omega_subset_aleph1In))
    · exact iff_of_true rfl (h.large rfl)
  codes := fun _ ↦ diamondIn_exists_souslinPair_code h.diamond
  tree := diamondIn_implies_existsBinarySouslinTreeIn h.diamond

/-- For `𝔠 = ℵ₂`, the inequality `2^ℵ₁ ≤ ℵ₂` says that `2^ℵ₁ = 𝔠`. -/
theorem ContinuumEqAleph2In.power_iff {V : Set ZFSet.{u}} [TransitiveModel V]
    (hc : ContinuumEqAleph2In V) : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V) ↔
      PowerAleph1EqContinuumIn V :=
  ⟨fun h ↦ hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem
    (powersetIn_mem omega_mem) h hc.1,
   fun h ↦ hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem h hc.2⟩

/-- An extension by a ccc poset which keeps the Souslin trees and decides `2^ℵ₁` as the ground model
does has suitable Souslin trees. -/
theorem TreeBase.hasTrees {power : Bool} {V : CTM.{u}} (h : TreeBase V.carrier power)
    {P : ForcingPoset V.carrier} (hccc : HasCCC V.carrier P) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G)
    (hp : PowerAleph1EqContinuumIn (V.extend P hG).carrier ↔
      HasInjectionIn V.carrier (powersetIn V.carrier (aleph1In V.carrier)) (aleph2In V.carrier))
    (hT : ∀ T ∈ V.carrier, IsBinarySouslinTreeIn V.carrier T →
      IsBinarySouslinTreeIn (V.extend P hG).carrier T) :
    HasTrees (V.extend P hG).carrier power where
  power_iff := h.power_iff.trans (not_congr hp.symm)
  pair hpow := by
    obtain ⟨W, hW, hWT, hN⟩ := h.codes hpow
    exact hN _ (subset_genericExtension _ hG.one_mem) (ccc_aleph1In_eq V P hccc hG) (hT W hW hWT)
  tree _ :=
    let ⟨T, hTV, hTS⟩ := h.tree
    ⟨T, subset_genericExtension _ hG.one_mem hTV, hT T hTV hTS⟩

/-- **Small ccc extensions of ground models.** If a ccc poset of size at most `ℵ₂` forces `𝔠 = ℵ₂`,
then `2^ℵ₁ = 𝔠` holds in the extension exactly when `2^ℵ₁ ≤ ℵ₂` holds in the ground model. -/
theorem IsGround.power_iff_of_ccc {power : Bool} {M : CTM.{u}} (hM : IsGround M.carrier power)
    {P : ForcingPoset M.carrier} (hccc : HasCCC M.carrier P)
    (hP : HasInjectionIn M.carrier P.P (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (hc : ContinuumEqAleph2In (M.extend P hG).carrier) :
    PowerAleph1EqContinuumIn (M.extend P hG).carrier ↔ HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier) := by
  cases power
  · exact iff_of_true (hc.power_iff.mp
      (ccc_aleph2_poset_cardinal_bounds M P hccc hP (hM.gch rfl) hG).2.1)
      (hM.gch rfl _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
  · exact iff_of_false (not_powerAleph1EqContinuumIn_of_extension M P hG
      (ccc_alephNatIn_eq M P hccc hG) hc.2 (hM.large rfl)) (hM.large rfl)

/-- A small ccc extension of a ground model in which `𝔠 = ℵ₂` is itself a base. -/
theorem IsGround.treeBase_of_ccc {power : Bool} {M : CTM.{u}} (hM : IsGround M.carrier power)
    {P : ForcingPoset M.carrier} (hccc : HasCCC M.carrier P)
    (hP : HasInjectionIn M.carrier P.P (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (hc : ContinuumEqAleph2In (M.extend P hG).carrier)
    (hT : ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
      IsBinarySouslinTreeIn (M.extend P hG).carrier T) :
    TreeBase (M.extend P hG).carrier power where
  power_iff := hM.treeBase.power_iff.trans
    (not_congr ((hM.power_iff_of_ccc hccc hP hG hc).symm.trans hc.power_iff.symm))
  codes hpow := by
    obtain ⟨W, hW, hWT, hN⟩ := hM.treeBase.codes hpow
    have hs := subset_genericExtension _ hG.one_mem
    exact ⟨W, hs hW, hT W hW hWT, fun K _ hK h1 hKT ↦
      hN K (hs.trans hK) (h1.trans (ccc_aleph1In_eq M P hccc hG)) hKT⟩
  tree :=
    let ⟨T, hTV, hTS⟩ := hM.treeBase.tree
    ⟨T, subset_genericExtension _ hG.one_mem hTV, hT T hTV hTS⟩

/-- **Profiles of small ccc extensions of ground models.** -/
theorem IsGround.exists_withTree_of_ccc {power : Bool} {M : CTM.{u}}
    (hM : IsGround M.carrier power) {Q : ForcingPoset M.carrier} (hccc : HasCCC M.carrier Q)
    (hQ : HasInjectionIn M.carrier Q.P (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric Q G) (hc : ContinuumEqAleph2In (M.extend Q hG).carrier)
    (hT : ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
      IsBinarySouslinTreeIn (M.extend Q hG).carrier T)
    (hv : InvariantValues (M.extend Q hG).carrier s b d c n B P)
    (hB : B = true → b = true) (hP : P = false → d = true) :
    ∃ N, LastStep (M.extend Q hG) N ∧
      (UniverseProfile.withTree power s b d c n B P).Holds N.carrier :=
  (hM.treeBase.hasTrees hccc hG (hM.power_iff_of_ccc hccc hQ hG hc) hT).exists_withTree
    hc hv hB hP

/-- **Profiles of random extensions.** Add `ℵ₂` random reals to a base in which `𝔠 ≤ ℵ₂`. After a
last step the extension has the profile given by the values of `𝔟` and `𝔡` in the base, of Borel's
conjecture, and of the partition of Cantor space into `ℵ₁` closed sets. -/
theorem TreeBase.exists_withTree_of_random {power : Bool} {V : CTM.{u}}
    (hV : TreeBase V.carrier power)
    (hc : HasInjectionIn V.carrier (powersetIn V.carrier ZFSet.omega) (aleph2In V.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomAleph2 V) G)
    (hb : b ↔ ¬ BoundingNumberEqAleph1In V.carrier)
    (hd : d ↔ ¬ DominatingNumberEqAleph1In V.carrier)
    (hB : ¬ BorelIn (V.extend _ hG).carrier) (hP : P ↔ ClosedPartitionIn (V.extend _ hG).carrier)
    (hPd : P = false → d = true) :
    RandomProfile (V.extend _ hG) ∧ ∃ N, LastStep (V.extend _ hG) N ∧
      (UniverseProfile.withTree power true b d false true false P).Holds N.carrier := by
  have hR := randomAleph2_profile V hG hc hV.tree
  have hd' := hd.trans (not_congr (randomPoset_dominatingNumberEqAleph1In_iff V _ _ hG).symm)
  have hv : InvariantValues (V.extend _ hG).carrier true b d false true false P :=
    ⟨iff_of_true rfl hR.splitting,
      hb.trans (not_congr (randomPoset_boundingNumberEqAleph1In_iff V _ _ hG).symm), hd',
      iff_of_false Bool.false_ne_true (not_not_intro hR.covering), iff_of_true rfl hR.uniformity,
      iff_of_false Bool.false_ne_true hB, hP⟩
  have ht : HasTrees (V.extend _ hG).carrier power :=
    hV.hasTrees (randomPoset_hasCCC _ _) hG (randomAleph2_power_iff V hG hc) fun T hT hTS ↦
      randomPoset_preserves_binarySouslinTree V aleph2In_mem _ hG hT hTS
  exact ⟨hR, ht.exists_withTree hR.continuum hv (fun h ↦ (Bool.false_ne_true h).elim) hPd⟩

end TopologyByExample.Forcing
