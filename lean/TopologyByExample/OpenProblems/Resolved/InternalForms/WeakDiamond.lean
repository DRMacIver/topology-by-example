/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.Axioms.Independence.Club
import TopologyByExample.Forcing.Bridge.MillerPrinciplesCoding
import TopologyByExample.Forcing.InternalForms.Alephs
import all TopologyByExample.Forcing.LindelofCones.Sentences

/-!
# The weak diamond on all stationary sets in a transitive model

The principle `WS` says that for each stationary set `S` of countable ordinals and each two-valued
prediction `G` which depends on the restriction of a function `r : ω₁ → ω₁` to a countable ordinal
there is a set `A` such that, for every `r`, the prediction at `e` tells whether `e` belongs to `A`
for stationarily many `e` in `S`. In a transitive model a prediction is given by the set of the
restrictions at which it says yes; a restriction determines its ordinal, which is its domain. We
express the principle by a closed sentence of set theory, and we show that in the universe of all
sets it is `WS`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The weak diamond on all stationary sets in the model `M`: for each stationary set `S` and each
set `G`, regarded as a set of functions on countable ordinals, there is a set `A` of countable
ordinals such that, for each function `r` from `ω₁` to `ω₁` and each club `C`, some `e` in `S` and
`C` satisfies: `e` belongs to `A` if and only if the restriction of `r` to `e` belongs to `G`. -/
@[expose] def WeakDiamondStationaryIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ S ∈ M, IsStationaryIn M S → ∀ G ∈ M, ∃ A ∈ M, A ⊆ aleph1In M ∧
    ∀ r ∈ M, ZFSet.IsFunc (aleph1In M) (aleph1In M) r → ∀ C ∈ M, IsClubIn M C →
      ∃ e ∈ S, e ∈ C ∧ (e ∈ A ↔ restrict r e ∈ G)

section Syntax

open PureDelta0

private def RestrictAt (o g r e : ZFSet.{u}) : Prop :=
  g ⊆ r ∧ (∀ p ∈ g, ∃ a ∈ e, ∃ b ∈ o, p = ZFSet.pair a b) ∧
    ∀ a ∈ e, ∀ b ∈ o, ZFSet.pair a b ∈ r → ZFSet.pair a b ∈ g

private theorem restrictAt_def (o g r e : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ RestrictAt (ρ o) (ρ g) (ρ r) (ρ e)) :=
  (subset g r).and ((ball g (bex (e + 1) (bex (o + 2) (isPair 1 0 2)))).and
    (ball e (ball (o + 1) ((pair_mem 1 0 (r + 2)).imp (pair_mem 1 0 (g + 2))))))

private theorem restrictAt_iff {o g r e : ZFSet.{u}} (hr : ZFSet.IsFunc o o r) :
    RestrictAt o g r e ↔ g = restrict r e := by
  constructor
  · rintro ⟨h₁, h₂, h₃⟩
    ext p
    constructor
    · intro hp
      obtain ⟨a, ha, b, -, rfl⟩ := h₂ p hp
      exact pair_mem_restrict.mpr ⟨h₁ hp, ha⟩
    · intro hp
      obtain ⟨a, -, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hr.1 (mem_restrict.mp hp).1)
      have h := pair_mem_restrict.mp hp
      exact h₃ a h.2 b hb h.1
  · rintro rfl
    refine ⟨fun p hp ↦ (mem_restrict.mp hp).1, fun p hp ↦ ?_, fun a ha b _ h ↦
      pair_mem_restrict.mpr ⟨h, ha⟩⟩
    obtain ⟨a, -, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hr.1 (mem_restrict.mp hp).1)
    exact ⟨a, (pair_mem_restrict.mp hp).2, b, hb, rfl⟩

private def WeakDiamondAt (T : Set ZFSet.{u}) (o _w : ZFSet.{u}) : Prop :=
  ∀ S ∈ T, (S ⊆ o ∧ ∀ C ∈ T, ClubAt o C → ∃ α ∈ S, α ∈ C) → ∀ G ∈ T, ∃ A ∈ T, A ⊆ o ∧
    ∀ r ∈ T, ZFSet.IsFunc o o r → ∀ C ∈ T, ClubAt o C →
      ∃ e ∈ S, ∃ g ∈ T, RestrictAt o g r e ∧ e ∈ C ∧ (e ∈ A ↔ g ∈ G)

private theorem weakDiamondAt_def :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ WeakDiamondAt T (ρ 0) (ρ 1)) :=
  .all (.imp ((subset 0 1).toPureFormula.and
      (PureFormula.all ((PureDelta0.clubAt 2 0).imp (bex 1 (mem 0 1))).toPureFormula))
    (.all (.ex ((subset 0 3).toPureFormula.and (.all ((isFunc 4 4 0).toPureFormula.imp
      (.all ((PureDelta0.clubAt 5 0).toPureFormula.imp (.bex 4 (.ex
        ((restrictAt_def 7 0 3 1).and ((mem 1 2).and
          ((mem 1 4).iff (mem 0 5)))).toPureFormula))))))))))

private theorem weakDiamondAt_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    WeakDiamondAt M (aleph1In M) ZFSet.omega ↔ WeakDiamondStationaryIn M := by
  refine forall₂_congr fun S hS ↦ imp_congr Iff.rfl (forall₂_congr fun G _ ↦ exists_congr fun A ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun r hr ↦
      forall_congr' fun hf ↦ forall₂_congr fun C _ ↦ imp_congr Iff.rfl (exists_congr fun e ↦
        and_congr_right fun he ↦ ?_))
  constructor
  · rintro ⟨g, -, hg, h⟩
    exact (restrictAt_iff hf).mp hg ▸ h
  · exact fun h ↦ ⟨_, restrict_mem hr (trans hS he), (restrictAt_iff hf).mpr rfl, h⟩

/-- A closed sentence expressing the weak diamond on all stationary sets in every transitive
model. -/
theorem WeakDiamondStationaryIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M],
      Satisfies M φ ↔ WeakDiamondStationaryIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1 weakDiamondAt_def
  exact ⟨φ, h, fun M _ ↦ (hφ M).trans (weakDiamondAt_iff M)⟩

end Syntax

/-! ### The interpretation in the universe -/

section Universe

open Set OrdinalCombinatorics

/-- The countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

private abbrev U := (univ : Set ZFSet.{0})

private noncomputable def W : UniverseCode Ω₁ (aleph1In U) where
  enc a := toZFSetOrderIso omegaOneOrd a
  inj a b h := (toZFSetOrderIso omegaOneOrd).injective (Subtype.ext h)
  mem_iff x := by
    rw [aleph1In_univ_eq_omegaOneOrd]
    refine ⟨fun h ↦ ?_, ?_⟩
    · obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq h
      exact ⟨a, rfl⟩
    · rintro ⟨a, rfl⟩
      exact (toZFSetOrderIso omegaOneOrd a).property

private theorem subsetCode_eq (S : Set Ω₁) :
    W.subsetCode S = (setEquivSubset omegaOneOrd S : ZFSet.{0}) := by
  ext x
  rw [W.mem_subsetCode, mem_setEquivSubset]
  rfl

private theorem stationary_iff {S : Set Ω₁} :
    IsStationaryIn U (W.subsetCode S) ↔ IsStationary S := by
  rw [subsetCode_eq, isStationaryIn_univ_iff]

private theorem forall_club {P : ZFSet.{0} → Prop} :
    (∀ C ∈ U, IsClubIn U C → P C) ↔ ∀ C : Set Ω₁, IsClub C → P (W.subsetCode C) := by
  constructor
  · exact fun h C hC ↦ h _ (mem_univ _) (subsetCode_eq C ▸ isClubIn_univ_iff.mpr hC)
  · intro h C _ hC
    obtain ⟨C, rfl⟩ := (W.pow.mem_iff C).mp (mem_powersetIn_univ.mpr hC.1)
    exact h C (isClubIn_univ_iff.mp (subsetCode_eq C ▸ hC))

/-- The code of the restriction of `r` to the ordinals below `e`. -/
private noncomputable def res (r : Ω₁ → Ω₁) (e : Ω₁) : ZFSet.{0} :=
  restrict (W.graph W r) (W.enc e)

private theorem mem_enc {a b : Ω₁} : W.enc a ∈ W.enc b ↔ a < b := toZFSetOrderIso_mem_iff

private theorem mem_graph {r : Ω₁ → Ω₁} {x y : ZFSet.{0}} :
    ZFSet.pair x y ∈ W.graph W r ↔ ∃ a, W.enc a = x ∧ W.enc (r a) = y := by
  have hf := W.isFunc_graph W r
  have hF := isFunction_of_isFunc hf
  have h (a : Ω₁) : ZFSet.pair (W.enc a) (W.enc (r a)) ∈ W.graph W r := by
    rw [← W.apply_graph W r a]
    exact pair_apply_mem hF ((dom_eq_of_isFunc hf).symm ▸ W.mem a)
  constructor
  · intro hp
    obtain ⟨a, rfl⟩ := (W.mem_iff x).mp (ZFSet.pair_mem_prod.mp (hf.1 hp)).1
    exact ⟨a, rfl, hF.2 _ _ _ (h a) hp⟩
  · rintro ⟨a, rfl, rfl⟩
    exact h a

private theorem mem_res {r : Ω₁ → Ω₁} {e : Ω₁} {x y : ZFSet.{0}} :
    ZFSet.pair x y ∈ res r e ↔ ∃ a < e, W.enc a = x ∧ W.enc (r a) = y := by
  rw [res, pair_mem_restrict, mem_graph]
  constructor
  · rintro ⟨⟨a, rfl, h⟩, ha⟩
    exact ⟨a, mem_enc.mp ha, rfl, h⟩
  · rintro ⟨a, ha, rfl, h⟩
    exact ⟨⟨a, rfl, h⟩, mem_enc.mpr ha⟩

private theorem res_congr {r s : Ω₁ → Ω₁} {e : Ω₁} (h : EqOn r s (Iio e)) :
    res r e = res s e := by
  ext p
  constructor <;> intro hp
  all_goals
    obtain ⟨x, -, y, -, rfl⟩ :=
      ZFSet.mem_prod.mp ((W.isFunc_graph W _).1 (mem_restrict.mp hp).1)
    obtain ⟨a, ha, rfl, rfl⟩ := mem_res.mp hp
    exact mem_res.mpr ⟨a, ha, rfl, by rw [h ha]⟩

private theorem of_res_eq {r s : Ω₁ → Ω₁} {d e : Ω₁} (h : res r d = res s e) :
    d = e ∧ EqOn r s (Iio d) := by
  have hv {r s : Ω₁ → Ω₁} {d e : Ω₁} (h : res r d = res s e) (a : Ω₁)
      (ha : a < d) : a < e ∧ r a = s a := by
    obtain ⟨b, hb, hba, hr⟩ := mem_res.mp (h ▸ mem_res.mpr ⟨a, ha, rfl, rfl⟩)
    obtain rfl := W.inj hba
    exact ⟨hb, (W.inj hr).symm⟩
  exact ⟨le_antisymm (le_of_forall_lt fun a ha ↦ (hv h a ha).1)
    (le_of_forall_lt fun a ha ↦ (hv h.symm a ha).1), fun a ha ↦ (hv h a ha).2⟩

private theorem prediction_iff {S A : Set Ω₁} {G : ZFSet.{0}} :
    (∀ r ∈ U, ZFSet.IsFunc (aleph1In U) (aleph1In U) r → ∀ C ∈ U, IsClubIn U C →
      ∃ e ∈ W.subsetCode S, e ∈ C ∧ (e ∈ W.subsetCode A ↔ restrict r e ∈ G)) ↔
    ∀ r : Ω₁ → Ω₁, IsStationary {e ∈ S | e ∈ A ↔ res r e ∈ G} := by
  refine (forall_congr' fun r ↦ forall_prop_of_true (mem_univ r)).trans ((W.all_graph_iff W).trans
    (forall_congr' fun r ↦ forall_club.trans ?_))
  refine forall₂_congr fun C _ ↦ W.ex_subset_iff.trans ?_
  simp only [W.enc_mem]
  exact exists_congr fun e ↦ by
    simp only [mem_inter_iff, mem_ofPred_eq, res]
    tauto

/-- The principle `WS` for the well-ordered set of the ordinals below `o`. -/
private def WeakDiamondOn (o : Ordinal.{0}) : Prop :=
  ∀ S : Set o.ToType, IsStationary S → ∀ G : o.ToType → (o.ToType → o.ToType) → Prop,
    (∀ e r s, EqOn r s (Iio e) → (G e r ↔ G e s)) →
    ∃ A : Set o.ToType, ∀ r : o.ToType → o.ToType, IsStationary {e ∈ S | e ∈ A ↔ G e r}

/-- In the universe of all sets the internal principle is the weak diamond on all stationary
sets. -/
theorem weakDiamondStationaryIn_univ_iff :
    WeakDiamondStationaryIn (Set.univ : Set ZFSet.{0}) ↔ UniversePrinciple.WS := by
  have ho : omegaOneOrd = Ordinal.omega 1 := by rw [omegaOneOrd, Nat.cast_zero, zero_add]
  change _ ↔ WeakDiamondOn (Ordinal.omega 1)
  rw [← ho]
  constructor
  · intro h S hS G hG
    let T : Set (Ω₁ × (Ω₁ → Ω₁)) := {p | G p.1 p.2}
    obtain ⟨A, -, hA, h⟩ := h _ (mem_univ _) (stationary_iff.mpr hS)
      (ZFSet.range fun p : T ↦ res p.val.2 p.val.1) (mem_univ _)
    obtain ⟨A, rfl⟩ := (W.pow.mem_iff A).mp (mem_powersetIn_univ.mpr hA)
    refine ⟨A, fun r ↦ ?_⟩
    have h := prediction_iff.mp h r
    have hi (e : Ω₁) : res r e ∈ (ZFSet.range fun p : T ↦ res p.val.2 p.val.1) ↔ G e r := by
      rw [ZFSet.mem_range]
      constructor
      · rintro ⟨⟨⟨d, s⟩, hp⟩, he⟩
        obtain ⟨rfl, hs⟩ := of_res_eq he
        exact (hG _ _ _ hs).mp hp
      · exact fun h ↦ ⟨⟨(e, r), h⟩, rfl⟩
    simpa only [hi] using h
  · intro h S _ hS G _
    obtain ⟨S, rfl⟩ := (W.pow.mem_iff S).mp (mem_powersetIn_univ.mpr hS.1)
    obtain ⟨A, hA⟩ := h S (stationary_iff.mp hS) (fun e r ↦ res r e ∈ G)
      fun e r s hrs ↦ by rw [res_congr hrs]
    exact ⟨_, mem_univ _, mem_powersetIn_univ.mp (W.pow.mem A), prediction_iff.mpr hA⟩

end Universe

end TopologyByExample.Forcing
