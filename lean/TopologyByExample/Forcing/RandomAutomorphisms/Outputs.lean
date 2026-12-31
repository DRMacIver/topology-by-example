/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Move
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Recursion
import TopologyByExample.Forcing.QSetIteration.Truth
import all TopologyByExample.Forcing.ColumnModels.RandomValues

/-!
# The relation forcing one clopen name to be the image of another

Code the seqOf as a pair of an injection and a real describing a sequence of finite tests.
Both exact agreement and agreement modulo finite sets are first-order assertions. Hence for
each version the forcing relation between the codes belongs to the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FSFrame Forcing.FilterMiller Forcing.RandomColumns Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ r s e a z : ZFSet.{u}}

theorem defTerm_fst {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) :
    DefTerm V fun ρ ↦ pairFst (t ρ) := ht.singleton.dom.sUnion

theorem defTerm_snd {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) :
    DefTerm V fun ρ ↦ pairSnd (t ρ) := ht.singleton.ran.sUnion

/-- The codes of possible outputs. -/
def outputs (V : Set ZFSet.{u}) [TransitiveModel V] (κ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (ZFSet.sep (IsInjection ZFSet.omega κ) (funsIn V ZFSet.omega κ))
    (powersetIn V ZFSet.omega)

theorem outputs_mem (hκ : κ ∈ V) : outputs V κ ∈ V := by
  have hi : Definable1 V (IsInjection ZFSet.omega κ) := by
    have h := (PureDelta0.isInjection 1 2 0).toDefinable1 (M := V) [ZFSet.omega, κ]
      (by simp [hκ, omega_mem])
    exact h.of_iff fun _ _ ↦ Iff.rfl
  exact prod_mem (sep_mem_of_definable hi (funsIn_mem omega_mem hκ)) (powersetIn_mem omega_mem)

theorem mem_outputs (hκ : κ ∈ V) :
    z ∈ outputs V κ ↔ ∃ e ∈ V, IsInjection ZFSet.omega κ e ∧
      ∃ s ∈ powersetIn V ZFSet.omega, z = ZFSet.pair e s := by
  rw [outputs, ZFSet.mem_prod]
  refine exists_congr fun f ↦ ?_
  rw [ZFSet.mem_sep, mem_funsIn omega_mem hκ]
  exact ⟨fun ⟨⟨⟨h, _⟩, hi⟩, hs⟩ ↦ ⟨h, hi, hs⟩, fun ⟨h, hi, hs⟩ ↦ ⟨⟨⟨h, hi.1⟩, hi⟩, hs⟩⟩

/-- The sequence represented by a possible seqOf. -/
def seqOf (z : ZFSet.{u}) := events (place (pairFst z)) (pairSnd z)

theorem seqOf_pair : seqOf (ZFSet.pair e s) = events (place e) s := by
  rw [seqOf, pairFst_pair, pairSnd_pair]

theorem seqOf_mem (hκ : κ ∈ V) (hz : z ∈ outputs V κ) :
    seqOf z ∈ clopenSeqs V κ := by
  obtain ⟨e, he, hi, s, hs, rfl⟩ := (mem_outputs hκ).mp hz
  rw [seqOf_pair]
  exact ⟨_, ⟨_, he, hi, fun _ ↦ rfl⟩, events_mem_gen ((mem_powersetIn omega_mem).mp hs).1 _⟩

theorem exists_seqOf (hκ : κ ∈ V) {A : ℕ → Set (ZFSet.{u} → Bool)}
    (hA : A ∈ clopenSeqs V κ) : ∃ z ∈ outputs V κ, A = seqOf z := by
  obtain ⟨a, ⟨e, he, hi, ha⟩, hA⟩ := hA
  obtain rfl : a = place e := funext ha
  obtain ⟨s, hs, rfl⟩ := exists_events hA
  exact ⟨_, (mem_outputs hκ).mpr ⟨e, he, hi, s, hs, rfl⟩, seqOf_pair.symm⟩

/-- Either exact equality or agreement modulo finite sets, according to the flag. -/
def Matches (approx : Bool) (A B : Set ℕ) : Prop :=
  if approx then A =ᶠ[atTop] B else A = B

private def MatchesIn (approx : Bool) (w A B : ZFSet.{u}) : Prop :=
  if approx then AgreeEventually w A B else A = B

private theorem matchesIn_def (approx : Bool) (w A B : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ MatchesIn approx (ρ w) (ρ A) (ρ B) := by
  cases approx
  · exact .eq A B
  · exact agreeEventually_def w A B

private theorem matchesIn_iff {approx : Bool} {A B : Set ℕ} :
    MatchesIn approx ZFSet.omega.{u} (st A) (st B) ↔ Matches approx A B := by
  cases approx
  · change st.{u} A = st B ↔ A = B
    exact ⟨fun h ↦ by simpa using congrArg (rd ℕ) h, congrArg st⟩
  · exact agreeEventually_iff

private def Compares (approx : Bool) (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ c d, ρ 0 = ZFSet.pair c d ∧ ∃ e b, d = ZFSet.pair e b ∧
    ∃ g ∈ V, ∃ A ∈ V, ∃ B ∈ V, ∃ C ∈ V,
      Coins (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 1) g ∧
      Evaluates (ρ 8) (ρ 9) g (ρ 10) c A ∧ Evaluates (ρ 8) (ρ 9) g e b B ∧
      ZFSet.pair A C ∈ ρ 2 ∧ MatchesIn approx (ρ 8) B C

private theorem compares_def (approx : Bool) : PureFormula (Compares.{u} approx) :=
  .bex_pair 0 (.bex_pair 0 (.ex (.ex (.ex (.ex (PureDelta0.toPureFormula
    (.and (coins_def 11 12 13 14 15 9 3) (.and (evaluates_def 16 17 3 18 7 2)
      (.and (evaluates_def 16 17 3 5 4 1)
        (.and (.pair_mem 2 0 10) (matchesIn_def approx 16 1 0)))))))))))

private def query (r z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (level r) (ZFSet.pair (pairFst z) (level (pairSnd z)))

private theorem query_def {t u : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm V t) (hu : DefTerm V u) : DefTerm V fun ρ ↦ query (t ρ) (u ρ) :=
  (defTerm_level ht).pair ((defTerm_fst hu).pair (defTerm_level (defTerm_snd hu)))

variable {M : CTM.{u}} {p τ : ZFSet.{u}} {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}
  {x : ZFSet.{u} → Bool} {approx : Bool}

private def compareParams (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (a : ZFSet.{u}) :=
  [κ, zfNat 0, zfNat 1, zfNat 2, coinTable hκ hω, ZFSet.omega, rndBinSeqs, a]

private theorem FixesGround.compares_iff (h : FixesGround hκ hω p τ)
    (ha : a ∈ M.carrier) (hi : IsInjection ZFSet.omega κ a)
    (hr : r ∈ powersetIn M.carrier ZFSet.omega) (hz : z ∈ outputs M.carrier κ)
    (hx : Gen hκ hω x) (hxp : x ∈ randomSet p) :
    Compares approx (model M hκ hω hx).carrier (genericEnv (randomPoset M.carrier κ hκ hω).P
      (pointFilter M hκ hω x) (query r z) [τ] (compareParams hκ hω a)) ↔
      Matches approx (sec (seqOf z) x) (mapOf (val (pointFilter M hκ hω x) τ)
        (sec (events (place a) r) x)) := by
  obtain ⟨e, he, hei, s, hs, rfl⟩ := (mem_outputs hκ).mp hz
  rw [query, pairFst_pair, pairSnd_pair, seqOf_pair]
  let W := (model M hκ hω hx).carrier
  let G := pointFilter M hκ hω x
  let F := val G τ
  let GS := genericSet (randomPoset M.carrier κ hκ hω) G
  have hA := real_sec_events hκ hω hx ha hi ((mem_powersetIn omega_mem).mp hr).1
  have hB := real_sec_events hκ hω hx he hei ((mem_powersetIn omega_mem).mp hs).1
  have h1 : value (level r) (along x a) = sec (events (place a) r) x := value_level r _ x
  have h2 : value (level s) (along x e) = sec (events (place e) s) x := value_level s _ x
  obtain ⟨hf, hl, -⟩ := h.acts _ hx hxp
  change (∃ c d, ZFSet.pair (level r) (ZFSet.pair e (level s)) = ZFSet.pair c d ∧
    ∃ u b, d = ZFSet.pair u b ∧ ∃ g ∈ W, ∃ A ∈ W, ∃ B ∈ W, ∃ C ∈ W,
      Coins κ (zfNat 0) (zfNat 1) (zfNat 2) (coinTable hκ hω) GS g ∧
      Evaluates ZFSet.omega rndBinSeqs g a c A ∧ Evaluates ZFSet.omega rndBinSeqs g u b B ∧
      ZFSet.pair A C ∈ F ∧ MatchesIn approx ZFSet.omega B C) ↔ _
  constructor
  · rintro ⟨c, d, hcd, u, b, hub, g, -, A, -, B, -, C, -, hg, ha', hb', hac, hm⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hcd
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hub
    obtain rfl := (coins_iff hκ hω hx).mp hg
    rw [(evaluates_iff hi).mp ha', h1] at hac
    obtain ⟨D, -, rfl⟩ := exists_st (ZFSet.pair_mem_prod.mp (hf.1 hac)).2
    rw [(evaluates_iff hei).mp hb', h2, (pair_mem_iff hf hA).mp hac] at hm
    exact matchesIn_iff.mp hm
  · intro hm
    exact ⟨_, _, rfl, _, _, rfl, _, graph_mem M hκ hω hx, _, hA, _, hB, _, hl.mem _ hA,
      (coins_iff hκ hω hx).mpr rfl, (evaluates_iff hi).mpr (congrArg st h1.symm),
      (evaluates_iff hei).mpr (congrArg st h2.symm), (pair_mem_iff hf hA).mpr rfl,
      matchesIn_iff.mpr hm⟩

/-- The forcing relation for comparisons, restricted to a cone where the lift acts. -/
structure Reports (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (p τ a : ZFSet.{u})
    (approx : Bool) (D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The relation is definable in the random ground model. -/
  definable : Definable3 M.carrier D
  /-- A condition forces the comparison if and only if it holds throughout that cone. -/
  forces : ∀ r ∈ powersetIn M.carrier ZFSet.omega, ∀ z ∈ outputs M.carrier κ,
    ∀ q, (randomPoset M.carrier κ hκ hω).Le q p → (D q r z ↔
      ∀ x, Gen hκ hω x → x ∈ randomSet q → Matches approx (sec (seqOf z) x)
        (mapOf (val (pointFilter M hκ hω x) τ) (sec (events (place a) r) x)))
  /-- True comparisons hold on a condition in the generic filter. -/
  truth : ∀ r ∈ powersetIn M.carrier ZFSet.omega, ∀ z ∈ outputs M.carrier κ,
    ∀ x, Gen hκ hω x → x ∈ randomSet p → Matches approx (sec (seqOf z) x)
      (mapOf (val (pointFilter M hκ hω x) τ) (sec (events (place a) r) x)) →
        ∃ q ∈ pointFilter M hκ hω x, ∀ y, Gen hκ hω y → y ∈ randomSet p → y ∈ randomSet q →
          Matches approx (sec (seqOf z) y)
            (mapOf (val (pointFilter M hκ hω y) τ) (sec (events (place a) r) y))

theorem FixesGround.exists_reports (h : FixesGround hκ hω p τ)
    (ha : a ∈ M.carrier) (hi : IsInjection ZFSet.omega κ a) (approx : Bool) :
    ∃ D, Reports hκ hω p τ a approx D := by
  let P := randomPoset M.carrier κ hκ hω
  let L := powersetIn M.carrier (ZFSet.prod ZFSet.omega rndBinSeqs)
  let Z := ZFSet.prod L (ZFSet.prod (funsIn M.carrier ZFSet.omega κ) L)
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hL : L ∈ M.carrier := powersetIn_mem (prod_mem hw rndBinSeqs_mem)
  have hZ : Z ∈ M.carrier := prod_mem hL (prod_mem (funsIn_mem hw hκ) hL)
  have hm {r} (hr : r ∈ powersetIn M.carrier ZFSet.omega) : level r ∈ L :=
    (mem_powersetIn (prod_mem hw rndBinSeqs_mem)).mpr
      ⟨level_mem ((mem_powersetIn hw).mp hr).1, ZFSet.sep_subset⟩
  have hq {r z} (hr : r ∈ powersetIn M.carrier ZFSet.omega) (hz : z ∈ outputs M.carrier κ) :
      query r z ∈ Z := by
    obtain ⟨e, he, hei, s, hs, rfl⟩ := (mem_outputs hκ).mp hz
    rw [query, pairFst_pair, pairSnd_pair]
    exact ZFSet.pair_mem_prod.mpr ⟨hm hr, ZFSet.pair_mem_prod.mpr
      ⟨(mem_funsIn hw hκ).mpr ⟨he, hei.1⟩, hm hs⟩⟩
  have hparams : ∀ d ∈ compareParams hκ hω a, d ∈ M.carrier := by
    simp only [compareParams, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true]
    exact ⟨hκ, trans hw (zfNat_mem_omega _), trans hw (zfNat_mem_omega _),
      trans hw (zfNat_mem_omega _), coinTable_mem hκ hω, hw, rndBinSeqs_mem, ha, trivial⟩
  obtain ⟨E, hE, hforces, htruth⟩ := exists_forcing_relation M P (names := [τ])
    (compares_def approx) hZ (by simp [h.mem, h.name, P]) hparams
  refine ⟨fun q r z ↦ ZFSet.pair q (query r z) ∈ E, ?_, ?_, ?_⟩
  · exact DefinablePred.mem' ((DefTerm.var 0).pair (query_def (.var 1) (.var 2))) (.const hE)
  · intro r hr z hz q hqp
    rw [hforces, and_iff_right hqp.mem_left, and_iff_right (hq hr hz)]
    constructor
    · intro H x hx hxq
      exact (h.compares_iff ha hi hr hz hx (randomSet_mono hκ hω hqp hxq)).mp
        (H _ hx ⟨hqp.mem_left, hxq⟩)
    · intro H G hG hqG
      obtain ⟨x, rfl⟩ := exists_point hκ hω hG
      exact (h.compares_iff ha hi hr hz hG (randomSet_mono hκ hω hqp hqG.2)).mpr
        (H x hG hqG.2)
  · intro r hr z hz x hx hxp hc
    obtain ⟨q, hqx, he⟩ := (htruth _ hx _ (hq hr hz)).mp
      ((h.compares_iff ha hi hr hz hx hxp).mpr hc)
    exact ⟨q, hqx, fun y hy hyp hyq ↦ (h.compares_iff ha hi hr hz hy hyp).mp
      (((hforces _ _).mp he).2.2 _ hy ⟨hqx.1, hyq⟩)⟩

end TopologyByExample.RandomAutomorphisms
