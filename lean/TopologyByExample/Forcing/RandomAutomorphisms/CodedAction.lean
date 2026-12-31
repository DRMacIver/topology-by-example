/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.BadLift
public import TopologyByExample.Forcing.RandomAutomorphisms.Transfer
import TopologyByExample.Forcing.RandomAutomorphisms.CodeTest
import TopologyByExample.Forcing.QSetIteration.Truth
import all TopologyByExample.Forcing.ColumnModels.RandomValues

/-!
# Reading the image of a random real on a cone

The truth lemma lets us fix a clopen code for the image of a sequence of independent
coordinates, valid at all generic points in some condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns

private def Tosses (w κ one g f A : ZFSet.{u}) : Prop :=
  A ⊆ w ∧ ∀ n ∈ w, n ∈ A ↔ ∃ ξ ∈ κ, ZFSet.pair n ξ ∈ f ∧ ZFSet.pair ξ one ∈ g

private theorem tosses_def (w κ one g f A : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Tosses (ρ w) (ρ κ) (ρ one) (ρ g) (ρ f) (ρ A) :=
  .and (.subset A w) (.ball w (.iff (.mem 0 (A + 1)) (.bex (κ + 1)
    (.and (.pair_mem 1 0 (f + 2)) (.pair_mem 0 (one + 2) (g + 2))))))

private def Action (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ g ∈ V, ∃ A ∈ V, ∃ B ∈ V,
    Coins (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 1) g ∧
    Tosses (ρ 8) (ρ 3) (ρ 5) g (ρ 10) A ∧
    Evaluates (ρ 8) (ρ 9) g (ρ 11) (ρ 0) B ∧ ZFSet.pair A B ∈ ρ 2

private theorem action_def : PureFormula Action.{u} :=
  .ex (.ex (.ex (PureDelta0.toPureFormula (.and (coins_def 6 7 8 9 10 4 2)
    (.and (tosses_def 11 6 8 2 13 1)
      (.and (evaluates_def 11 12 2 14 3 0) (.pair_mem 1 0 5)))))))

variable {M : CTM.{u}} {κ τ p f e c : ZFSet.{u}} {x : ZFSet.{u} → Bool}
  (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)

private theorem tosses_iff (hf : IsInjection ZFSet.omega κ f) {A : ZFSet.{u}} :
    Tosses ZFSet.omega κ (zfNat 1) (graph x κ) f A ↔
      A = st {i | along x f i = true} := by
  refine eq_st_test fun n ↦ ?_
  constructor
  · rintro ⟨ξ, -, hn, hξ⟩
    have h : bit.{u} true = bit (x ξ) := (pair_mem_graph.mp hξ).2
    exact (show along x f n = true by
      rw [along, apply_eq_of_mem (isFunction_of_isFunc hf.1) hn, ← bit_injective h])
  · intro h
    exact ⟨_, apply_mem_codomain hf.1 (zfNat_mem_omega n), pair_place hf n,
      pair_mem_graph.mpr ⟨apply_mem_codomain hf.1 (zfNat_mem_omega n),
        (congrArg bit (show along x f n = true from h)).symm⟩⟩

private def params (f e : ZFSet.{u}) :=
  [κ, zfNat 0, zfNat 1, zfNat 2, coinTable hκ hω, ZFSet.omega, rndBinSeqs, f, e]

private theorem action_iff (hx : Gen hκ hω x) (hf : f ∈ M.carrier)
    (hfi : IsInjection ZFSet.omega κ f) (hei : IsInjection ZFSet.omega κ e)
    (hb : BadLift (model M hκ hω hx).carrier (val (pointFilter M hκ hω x) τ)) :
    Action (model M hκ hω hx).carrier (genericEnv (randomPoset M.carrier κ hκ hω).P
      (pointFilter M hκ hω x) c [τ] (params hκ hω f e)) ↔
      mapOf (val (pointFilter M hκ hω x) τ) {i | along x f i = true} = value c (along x e) := by
  let V := (model M hκ hω hx).carrier
  let F := val (pointFilter M hκ hω x) τ
  let G := genericSet (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x)
  have hA : {i | along x f i = true} ∈ realsIn V :=
    real_tosses hκ hω hx ⟨f, hf, hfi, fun _ ↦ rfl⟩
  change (∃ g ∈ V, ∃ A ∈ V, ∃ B ∈ V,
    Coins κ (zfNat 0) (zfNat 1) (zfNat 2) (coinTable hκ hω) G g ∧
    Tosses ZFSet.omega κ (zfNat 1) g f A ∧ Evaluates ZFSet.omega rndBinSeqs g e c B ∧
    ZFSet.pair A B ∈ F) ↔ _
  constructor
  · rintro ⟨g, -, A, -, B, -, hg, ha, hB, h⟩
    obtain rfl := (coins_iff hκ hω hx).mp hg
    rw [(tosses_iff hfi).mp ha, (evaluates_iff hei).mp hB] at h
    exact ((pair_mem_iff hb.func hA).mp h).symm
  · intro h
    exact ⟨_, graph_mem M hκ hω hx, _, hA, _, hb.modLift.mem _ hA,
      (coins_iff hκ hω hx).mpr rfl, (tosses_iff hfi).mpr rfl, (evaluates_iff hei).mpr
        (congrArg st h), (pair_mem_iff hb.func hA).mpr rfl⟩

/-- A single clopen code reads the image of the block at all generic points of some
stronger condition. -/
theorem exists_coded_action {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G)
    (hp : p ∈ G) (hτ : τ ∈ M.carrier) (hn : IsName (randomPoset M.carrier κ hκ hω).P τ)
    (hb : ∀ H (hH : IsGeneric (randomPoset M.carrier κ hκ hω) H), p ∈ H →
      BadLift (M.extend _ hH).carrier (val H τ))
    {a : ℕ → ZFSet.{u}} (ha : Coord M.carrier κ a) :
    ∃ q ∈ G, randomSet q ⊆ randomSet p ∧ ∃ e, Coord M.carrier κ e ∧
      ∃ c ∈ M.carrier, IsLevelCode c ∧ ∀ x, Gen hκ hω x → x ∈ randomSet q →
        mapOf (val (pointFilter M hκ hω x) τ) {i | x (a i) = true} = valueAt c e x := by
  obtain ⟨x, rfl⟩ := exists_point hκ hω hG
  let P := randomPoset M.carrier κ hκ hω
  have h := hb _ hG hp
  have hA := real_tosses hκ hω hG ha
  obtain ⟨e, he, hei, c, hc, hl, heq⟩ := exists_value M hκ hω hG (h.modLift.mem _ hA)
  obtain ⟨f, hf, hfi, hfe⟩ := ha
  have hparams : ∀ d ∈ params hκ hω f e, d ∈ M.carrier := by
    simp only [params, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true]
    exact ⟨hκ, trans omega_mem (zfNat_mem_omega _), trans omega_mem (zfNat_mem_omega _),
      trans omega_mem (zfNat_mem_omega _), coinTable_mem hκ hω, omega_mem, rndBinSeqs_mem,
      hf, he, trivial⟩
  obtain ⟨E, -, hE, ht⟩ := exists_forcing_relation M P (names := [τ]) action_def
    (singleton_mem hc) (by simp [hτ, hn, P]) hparams
  have h0 : (fun i ↦ a i) = fun i ↦ apply f (zfNat i) := funext hfe
  obtain rfl : a = _ := h0
  obtain ⟨r, hr, her⟩ := (ht _ hG c (ZFSet.mem_singleton.mpr rfl)).mp
    ((action_iff hκ hω hG hf hfi hei h).mpr (Set.ext fun n ↦ en_mem_st.symm.trans (heq n)))
  obtain ⟨q, hq, hqp, hqr⟩ := hG.directed hp hr
  refine ⟨q, hq, randomSet_mono hκ hω hqp, _, ⟨e, he, hei, fun _ ↦ rfl⟩, c, hc, hl,
    fun y hy hyq ↦ ?_⟩
  have hqy : q ∈ pointFilter M hκ hω y := ⟨hG.subset hq, hyq⟩
  have hby := hb _ hy (hy.upward hqy (hG.subset hp) hqp)
  exact (action_iff hκ hω hy hf hfi hei hby).mp
    (((hE _ _).mp her).2.2 _ hy (hy.upward hqy (hG.subset hr) hqr))

end TopologyByExample.RandomAutomorphisms
