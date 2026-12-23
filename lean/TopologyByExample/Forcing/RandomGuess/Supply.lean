/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Successor
public import TopologyByExample.Forcing.RandomGuess.PowerName
import TopologyByExample.Forcing.RandomGuess.Names
import TopologyByExample.Forcing.RandomGuess.Coordinate
import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.RandomGuess.Stages
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperPreservation.Decided
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.FilterMiller.Param
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.TreePoset.Model
import TopologyByExample.Forcing.Proper.CountableGeneric
import all TopologyByExample.Forcing.LaverHitting.Successor
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# Good submodels at all stages of an iteration

Let a family of systems of tests, which belongs to the ground model as a set, have a good system for
each elementary submodel which contains some parameter. We iterate proper posets with countable
support. If each iterand has the one-step property for the systems of the family, then at all stages
of the iteration each element of the model belongs to an elementary submodel which is good for some
system of the family. The parameter of the one-step property at a stage may contain a fixed set of
the ground model, and the power set of another such set in the sense of the stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight PartitionForcing
open LaverHitting.Successor (stage steps)

variable {M : CTM.{u}} {κ β θ N F O J g z₀ z C z₁ I W H o : ZFSet.{u}} {S : CSIterSpec M κ}
  {T : TestSystem.{u}} {𝒯 : Set TestSystem.{u}} {K G : Set ZFSet.{u}}

/-! ### The trivial poset -/

section Trivial

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}

/-- A table for a trivial poset is a function. -/
private theorem exists_func (hm : Model V θ N) (hP : ∀ p ∈ P.P, p = P.one) (ho : P.one ∈ N)
    (hI : I ∈ N) (hC : C ∈ N) (hH : H ∈ N) (hT : Table P I C W H) :
    ∃ f ∈ N, ZFSet.IsFunc I C f ∧
      ∀ x ∈ I, ∀ a, ZFSet.pair P.one (ZFSet.pair x a) ∈ H ↔ a = apply f x := by
  have hne : ∃ a, a ∈ N := ⟨_, ho⟩
  let f := ZFSet.sep (fun y ↦ ZFSet.pair P.one y ∈ H) (ZFSet.prod I C)
  have hf {x a : ZFSet.{u}} : ZFSet.pair x a ∈ f ↔ ZFSet.pair P.one (ZFSet.pair x a) ∈ H := by
    rw [ZFSet.mem_sep, and_iff_right_iff_imp]
    exact fun h ↦ ZFSet.pair_mem_prod.mpr (hT.mem h).2
  have hfun : ZFSet.IsFunc I C f := by
    refine ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩
    obtain ⟨q, a, hq, ha⟩ := hT.dense _ P.one_mem_P x hx
    obtain rfl := hP q hq.mem_left
    exact ⟨a, hf.mpr ha, fun b hb ↦ hT.unique (hf.mp hb) ha⟩
  refine ⟨f, sep_mem_model hm (prod_in hm hI hC) (by bdef hne), hfun, fun x hx a ↦ ?_⟩
  rw [← hf]
  have hfn := isFunction_of_isFunc hfun
  refine ⟨fun h ↦ (apply_eq_of_mem hfn h).symm, ?_⟩
  rintro rfl
  exact pair_apply_mem hfn ((dom_eq_of_isFunc hfun).symm ▸ hx)

/-- For a trivial poset the condition is good if the submodel is good. -/
private theorem goodAt_trivial (hm : Model V θ N) (hP : ∀ p ∈ P.P, p = P.one) (hPN : Has N P)
    (ho : P.one ∈ N) (hT : T.Mem N) (hG : T.Good N) : GoodAt T {T.W} P N P.one := by
  have hω := omega_in hm hPN
  have hg := grid_in hm hPN
  refine ⟨fun ρ hρ H hH ht u hu ↦ ?_, fun t ht hT' u hu k ↦ ?_⟩
  · obtain rfl := ZFSet.mem_singleton.mp hρ
    obtain ⟨f, hf, hfun, hv⟩ := exists_func hm hP ho hg hT.A hH ht
    have hp (i m : ℕ) : ZFSet.pair (zfNat.{u} i) (zfNat m) ∈ grid :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩
    obtain ⟨k, hk⟩ := hG.avoid f hf ⟨hfun, fun i m ↦
      (mem_wide.mp (ht.small ((hv _ (hp i m) _).mpr rfl))).2.2.2⟩
    refine ⟨u, .refl hu.mem_left, k, fun i hi m hm w hw a ha ↦ ?_⟩
    obtain rfl := hP w hw.mem_left
    obtain rfl := (hv _ (hp i m) _).mp ha
    exact hk i hi m hm
  · obtain ⟨f, hf, hfun, hv⟩ := exists_func hm hP ho hω hT.B ht hT'
    obtain ⟨n, hn, h⟩ := hG.catch_ f hf ⟨hfun, fun n ↦
      hT'.small ((hv _ (zfNat_mem_omega n) _).mpr rfl)⟩ k
    obtain rfl := hP u hu.mem_left
    exact ⟨_, .refl hu.mem_left, n, hn, _, h, (hv _ (zfNat_mem_omega n) _).mpr rfl⟩

/-- The constant table of a function. -/
private theorem table_const (hg : T.Double g) (P : ForcingPoset V) :
    Table P grid T.A (wide T.A T.W) (ZFSet.prod P.P g) := by
  have hfn := isFunction_of_isFunc hg.func
  have hd := dom_eq_of_isFunc hg.func
  refine ⟨fun z hz ↦ ?_, fun h hx ↦ ?_, fun h h' ↦ ?_, fun {p x a} h ↦ ?_, fun p hp x hx ↦
    ⟨p, _, .refl hp, ZFSet.pair_mem_prod.mpr ⟨hp, pair_apply_mem hfn (hd.symm ▸ hx)⟩⟩⟩
  · obtain ⟨p, hp, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hg.func.1 hy⟩
  · exact ZFSet.pair_mem_prod.mpr ⟨h.mem_left, (ZFSet.pair_mem_prod.mp hx).2⟩
  · rw [← apply_eq_of_mem hfn (ZFSet.pair_mem_prod.mp h).2,
      ← apply_eq_of_mem hfn (ZFSet.pair_mem_prod.mp h').2]
  · obtain ⟨-, h⟩ := ZFSet.pair_mem_prod.mp h
    obtain ⟨hx, ha⟩ := ZFSet.pair_mem_prod.mp (hg.func.1 h)
    obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp he
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    refine mem_wide.mpr ⟨he, hm, ha, ?_⟩
    rw [← apply_eq_of_mem hfn h]
    exact hg.small i n

end Trivial

/-! ### From good conditions to good submodels -/

/-- A family of systems of tests with the same sets of tests, which is given by a set `F` of the
model. The tests can be merged, there is a common double sequence, and each elementary submodel
which contains `z₁` is good for some system. -/
structure Family (M : CTM.{u}) (𝒯 : Set TestSystem.{u}) (T₀ : TestSystem.{u})
    (F O J g z₁ : ZFSet.{u}) : Prop where
  set_mem : F ∈ M.carrier
  coded : ∀ b s k, ZFSet.pair b (ZFSet.pair s k) ∈ F ↔ ∃ T ∈ 𝒯, b = T.bad ∧ s = T.hit ∧ k = T.K
  eq : ∀ T ∈ 𝒯, T = { T₀ with bad := T.bad, hit := T.hit, K := T.K }
  isIn : ∀ T ∈ 𝒯, T.IsIn M.carrier
  isIn' : T₀.IsIn M.carrier
  up_mem : O ∈ M.carrier
  index_mem : J ∈ M.carrier
  merges : ∀ T ∈ 𝒯, T.Merges O J
  double_mem : g ∈ M.carrier
  double : ∀ T ∈ 𝒯, T.Double g
  param_mem : z₁ ∈ M.carrier
  good : ∀ θ N, Model M.carrier θ N → z₁ ∈ N → ∃ T ∈ 𝒯, T.Mem N ∧ T.Good N

/-- If good conditions extend to the stage `β`, then each condition in a suitable submodel is above
a good generic condition. -/
private theorem exists_good (hβ : β ∈ insert κ κ) (hE : ExtendsAt S T {T.W} O J z hβ)
    (C : Ctx S hβ T {T.W} O J z θ N) (hg : g ∈ N) (hd : T.Double g) (hG : T.Good N)
    {p : ZFSet.{u}} (hp : p ∈ (P S hβ).P) (hpN : p ∈ N) :
    ∃ r, (P S hβ).Le r p ∧ IsNGenericIn M.carrier (P S hβ) N r ∧ GoodAt T {T.W} (P S hβ) N r := by
  have hm := C.model
  have h0 := ProperPreservation.zero_mem_stages S
  have h0β : (∅ : ZFSet.{u}) ⊆ β := ZFSet.empty_subset _
  have hne : ∃ a, a ∈ N := ⟨_, hg⟩
  have h0N : (∅ : ZFSet.{u}) ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 hne
  have C0 := C.stage h0 h0β h0N
  have h1 : (∅ : ZFSet.{u}) ∈ (P S h0).P := (P S h0).one_mem_P
  have htr : ∀ p ∈ (P S h0).P, p = (P S h0).one := fun _ h ↦ stage_zero h
  have hgen : IsNGenericIn M.carrier (P S h0) N ∅ := by
    refine ⟨h1, fun D _ hsub hden v hv ↦ ?_⟩
    obtain ⟨d, hd, -⟩ := hden ∅ h1
    obtain rfl := stage_zero (hsub hd)
    obtain rfl := stage_zero hv.mem_left
    exact ⟨∅, ZFSet.mem_inter.mpr ⟨hd, h0N⟩, ∅, h1, .refl h1, .refl h1⟩
  have hz (x : ZFSet.{u}) : restrict x ∅ = ∅ :=
    ZFSet.ext fun z ↦ ⟨fun hz ↦ by
      obtain ⟨-, δ, hδ, -⟩ := mem_restrict.mp hz
      exact (ZFSet.notMem_empty _ hδ).elim, fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
  have hA := C.sys.A
  have hW := C.sys.W
  have hωN := omega_in hm C.has
  have hgN := grid_in hm C.has
  have hwN : wide T.A T.W ∈ N := by
    refine sep_mem_model hm (prod_in hm hgN hA) ?_
    bdef hne
  have hfn := isFunction_of_isFunc hd.func
  obtain ⟨r, hr, hgood, -⟩ := hE C h0 h0β h0N hgen
    (goodAt_trivial hm htr C0.has h0N C.sys hG) (p := p) (W := wide T.A T.W)
    (D := ZFSet.prod (P S hβ).P g) (E := ZFSet.prod (P S h0).P g) (Z := ∅) (c := 0)
    { cond := hp
      cond_mem := hpN
      rated := fun e _ ↦ ⟨_, ZFSet.mem_singleton.mpr rfl, fun m a h ↦ (mem_wide.mp h).2.2.2⟩
      small_mem := hwN
      table := table_const hd _
      table_mem := prod_in hm C.has.carrier hg
      values := table_const hd _
      values_mem := prod_in hm C0.has.carrier hg
      demand := ⟨ZFSet.empty_subset _, fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun e he ↦ by simp [zfNat] at he⟩
      demand_mem := h0N
      reads := fun i hi s' hs' _ ↦ by
        obtain rfl := stage_zero hs'
        refine ⟨p, hp, .refl hp, by rw [hz]; exact .refl h1, fun e he m hm' ↦ ?_⟩
        have hω : ZFSet.IsTransitive ZFSet.omega.{u} := isOrdinal_omega.isTransitive
        have hx : ZFSet.pair e m ∈ grid :=
          ZFSet.pair_mem_prod.mpr ⟨hω.mem_trans he hi, hω.mem_trans hm' hi⟩
        have h2 := pair_apply_mem hfn (show ZFSet.pair e m ∈ dom g by
          rw [dom_eq_of_isFunc hd.func]
          exact hx)
        exact ⟨apply g (ZFSet.pair e m), apply_mem_codomain hd.func hx,
          ZFSet.pair_mem_prod.mpr ⟨by rw [hz]; exact h1, h2⟩, ZFSet.pair_mem_prod.mpr ⟨hp, h2⟩⟩ }
  refine ⟨r, hr.2.2 r hr.2.1.1 (.refl hr.2.1.1) ?_, hr.2.1, hgood⟩
  rw [hz]
  exact (P S hβ).le_one r hr.2.1.1

/-- The formula describes a good generic condition for some system of the family. -/
private def Hits (M : CTM.{u}) (T₀ : TestSystem.{u}) (F Ω A L N r : ZFSet.{u}) : Prop :=
  ∃ b ∈ M.carrier, ∃ s ∈ M.carrier, ∃ k ∈ M.carrier, ZFSet.pair b (ZFSet.pair s k) ∈ F ∧
    (∀ x ∈ T₀.X, x ∈ N ↔ x ∈ k) ∧ GoodAtR { T₀ with bad := b, hit := s, K := k } Ω N A L r

private theorem definable_hits {T₀ : TestSystem.{u}} {Ω A L : ZFSet.{u}} (hT : T₀.IsIn M.carrier)
    (hF : F ∈ M.carrier) (hΩ : Ω ∈ M.carrier) (hA : A ∈ M.carrier) (hL : L ∈ M.carrier) :
    Definable2 M.carrier (Hits M T₀ F Ω A L) := by
  obtain ⟨h1, -, -, h2, h3, -, h4, -⟩ := hT
  have hg : grid ∈ M.carrier := prod_mem omega_mem omega_mem
  unfold Hits GoodAtR TableR
  dsimp only
  zfdef

/-- The set `X` consists of `p` and the elements of `a`. -/
private def IsInsert (p a X : ZFSet.{u}) : Prop :=
  p ∈ X ∧ (∀ y ∈ a, y ∈ X) ∧ ∀ y ∈ X, y = p ∨ y ∈ a

private theorem isInsert_iff {p a X : ZFSet.{u}} : IsInsert p a X ↔ X = insert p a := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    ext y
    rw [ZFSet.mem_insert_iff]
    exact ⟨h3 y, fun h ↦ h.elim (fun h ↦ h ▸ h1) (h2 y)⟩
  · rintro rfl
    exact ⟨ZFSet.mem_insert _ _, fun y ↦ ZFSet.mem_insert_of_mem _, fun y ↦ ZFSet.mem_insert_iff.mp⟩

/-- If good conditions extend to the stage `β`, then the extension at this stage has good
submodels. -/
private theorem supplied_of_extendsAt {T₀ : TestSystem.{u}} (hF : Family M 𝒯 T₀ F O J g z₁)
    (hprop : CSIterAllProper M S) (hz : z ∈ M.carrier) (hβ : β ∈ insert κ κ)
    (hE : ∀ T ∈ 𝒯, ExtendsAt S T {T.W} O J z hβ) (hG : IsGeneric (P S hβ) G) :
    Supplied (M.extend _ hG).carrier 𝒯 := by
  rintro _ ⟨σ, hσ, hσn, rfl⟩
  have hPM := (P S hβ).P_mem
  have hLM := (P S hβ).le_mem
  obtain ⟨a, ha, haf, hae⟩ := CohenSymmetry.realise_finite (M := M.carrier)
    (s := {x | x ∈ [z₁, z, O, J, g, σ, (P S hβ).P, (P S hβ).le, powersetIn M.carrier (P S hβ).P]})
    (List.finite_toSet _) fun y hy ↦ by
      simp only [Set.mem_ofPred_eq, List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [hF.param_mem, hz, hF.up_mem, hF.index_mem, hF.double_mem, hσ, hPM, hLM,
        powersetIn_mem hPM]
  obtain ⟨θ, hθ, hθr, hθ1, haH⟩ := exists_regular_uncountable_cardinal_with ha
  let H := heredCardLtIn M.carrier θ
  have hHM : H ∈ M.carrier := heredCardLtIn_mem hθ
  have hHt : ZFSet.IsTransitive H := heredCardLtIn_isTransitive hθ hθr.1
  obtain ⟨R, hR, hWO⟩ := exists_strictWellOrder_mem (M := M.carrier) hHM
  let Nm (p : ZFSet.{u}) : ZFSet.{u} := skolemHull H R (insert p a)
  have hin {y : ZFSet.{u}} (hy : y ∈ [z₁, z, O, J, g, σ, (P S hβ).P, (P S hβ).le,
      powersetIn M.carrier (P S hβ).P]) : y ∈ a := (hae y).mpr hy
  have hPH : (P S hβ).P ∈ H := hHt.mem_trans (hin (by simp)) haH
  have hNm {p : ZFSet.{u}} (hp : p ∈ (P S hβ).P) :
      Model M.carrier θ (Nm p) ∧ insert p a ⊆ Nm p := by
    have hpM := trans hPM hp
    have hX : insert p a ∈ M.carrier := insert_mem hpM ha
    have hXH : insert p a ⊆ H := fun y hy ↦ by
      rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
      exacts [hHt.mem_trans hp hPH, hHt.mem_trans hy haH]
    have hXc : IsCountableIn M.carrier (insert p a) :=
      isCountableIn_insert hpM ha (isCountableIn_of_isFiniteIn ha haf)
    exact ⟨⟨hθ, hθr, hθ1, skolemHull_mem_general hHM hR hX,
      isCountableIn_skolemHull hHM hR hX hXH hWO hXc,
      skolemHull_subset_ambient, fun φ ρ hρ ↦ skolemHull_realize_iff hWO φ ρ hρ⟩,
      skolemHull_subset_base hXH⟩
  let Ω := wides M.carrier T₀.A {T₀.W}
  have hWM : ({T₀.W} : ZFSet.{u}) ∈ M.carrier := singleton_mem hF.isIn'.W
  have hΩ : Ω ∈ M.carrier := wides_mem hF.isIn'.A hWM
  have hdH := definable_hits hF.isIn' hF.set_mem hΩ hPM hLM
  have hdS := definable2_skolemHull hHM hR
  have hdN := definable2_isNGenericIn (P S hβ)
  let D := ZFSet.sep (fun r ↦ ∃ p ∈ (P S hβ).P, ∃ X ∈ M.carrier, IsInsert p a X ∧
    ∃ N ∈ M.carrier, N = skolemHull H R X ∧ IsNGenericIn M.carrier (P S hβ) N r ∧
      Hits M T₀ F Ω (P S hβ).P (P S hβ).le N r) (P S hβ).P
  have hD : D ∈ M.carrier := sep_mem_of_definable (by unfold IsInsert; zfdef [hdH, hdS, hdN]) hPM
  obtain ⟨r, hrG, hr⟩ := hG.meets_dense D hD fun p hp ↦ by
    obtain ⟨hm, hs⟩ := hNm hp
    have hN {y} (hy : y ∈ [z₁, z, O, J, g, σ, (P S hβ).P, (P S hβ).le,
      powersetIn M.carrier (P S hβ).P]) := hs (ZFSet.mem_insert_iff.mpr (.inr (hin hy)))
    obtain ⟨T, hT, hTN, hTG⟩ := hF.good θ _ hm (hN (by simp))
    have hWN : ({T.W} : ZFSet.{u}) ∈ Nm p := hm.finite_mem hTN.W
      ((Set.finite_singleton T.W).subset fun x hx ↦ ZFSet.mem_singleton.mp hx)
        fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hTN.W
    have hC : Ctx S hβ T {T.W} O J z θ (Nm p) :=
      { model := hm
        power := hHt.mem_trans (hin (by simp)) haH
        has := ⟨hN (by simp), hN (by simp)⟩
        sys := hTN
        rates := hWN
        up := hN (by simp)
        index := hN (by simp)
        param := hN (by simp)
        trace := hTG.trace }
    obtain ⟨r, hr, hgen, hgood⟩ := exists_good hβ (hE T hT) hC (hN (by simp)) (hF.double T hT) hTG
      hp (hs (ZFSet.mem_insert _ _))
    have hI := hF.isIn T hT
    refine ⟨r, ZFSet.mem_sep.mpr ⟨hr.mem_left, p, hp, _, insert_mem (trans hPM hp) ha,
      isInsert_iff.mpr rfl, _, hm.elem.1, rfl, hgen, T.bad, hI.bad, T.hit, hI.hit, T.K, hI.K,
      (hF.coded ..).mpr ⟨T, hT, rfl, rfl, rfl⟩, ?_, ?_⟩, hr⟩
    · have h := hTG.trace
      rw [hF.eq T hT] at h
      exact h
    · have h := (goodAtR_iff hI.A (singleton_mem hI.W)).mpr hgood
      rw [hF.eq T hT] at h
      exact h
  obtain ⟨-, p, hp, X, -, hX, N, -, rfl, hgen, b, -, s, -, k, -, hc, htr, hgood⟩ :=
    ZFSet.mem_sep.mp hr
  obtain rfl := isInsert_iff.mp hX
  obtain ⟨T, hT, rfl, rfl, rfl⟩ := (hF.coded ..).mp hc
  have hI := hF.isIn T hT
  replace hgood : GoodAt T {T.W} (P S hβ) (Nm p) r := by
    refine (goodAtR_iff hI.A (singleton_mem hI.W)).mp ?_
    rw [hF.eq T hT]
    exact hgood
  replace htr : ∀ x ∈ T.X, x ∈ Nm p ↔ x ∈ T.K := by
    rw [hF.eq T hT]
    exact htr
  obtain ⟨hm, hs⟩ := hNm hp
  have hN {y} (hy : y ∈ [z₁, z, O, J, g, σ, (P S hβ).P, (P S hβ).le,
    powersetIn M.carrier (P S hβ).P]) := hs (ZFSet.mem_insert_iff.mpr (.inr (hin hy)))
  have hPN : Has (Nm p) (P S hβ) := ⟨hN (by simp), hN (by simp)⟩
  have ho : (P S hβ).one ∈ Nm p :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN.carrier⟩
  have hpow : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ :=
    hHt.mem_trans (hin (by simp)) haH
  obtain ⟨T', hT', hTN', -⟩ := hF.good θ _ hm (hN (by simp))
  have hTN : T.Mem (Nm p) := by
    obtain ⟨h1, h2, h3, h4, h5⟩ := hTN'
    rw [hF.eq T' hT'] at h1 h2 h3 h4 h5
    rw [hF.eq T hT]
    exact ⟨h1, h2, h3, h4, h5⟩
  have hWN : ({T.W} : ZFSet.{u}) ∈ Nm p := hm.finite_mem hTN.W
    ((Set.finite_singleton T.W).subset fun x hx ↦ ZFSet.mem_singleton.mp hx)
      fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hTN.W
  have hm' := NoNewReals.model_extend hG (proper_preserves_aleph1 M _
    (csIter_isProper_of_shelahIH S hβ (csIter_shelah_extension S hprop hβ)) hG) hm hPN.carrier
      hPN.order hpow hgen hrG
  have hsub {y : ZFSet.{u}} (hy : y ∈ Nm p) := sub_extend hm ho hG.one_mem hG hy
  exact ⟨θ, hm'.mem, hm'.regular, hm'.large, _, hm'.elem,
    (mem_genericSubmodel_iff _ hG.one_mem).mpr ⟨σ, hN (by simp), hσn, rfl⟩, T, hT,
    ⟨hsub hTN.A, hsub hTN.W, hsub hTN.B, hsub hTN.U, hsub hTN.X⟩,
    goodR_singleton.mp (goodR_of_goodAt hm hpow hPN ho hTN hI hWN htr hgen hgood hG hrG)⟩

/-! ### All stages -/

/-- **Good submodels at all stages.** We iterate proper posets with countable support. At each stage
with good submodels, let the iterand have the one-step property for all systems of the family, where
the parameter consists of a set `z₀` of the ground model and of the power set of another such set
`C`. Then there are good submodels at all stages. -/
theorem supplied_iterate {T₀ : TestSystem.{u}} (hF : Family M 𝒯 T₀ F O J g z₁)
    (hprop : CSIterAllProper M S) (hz₀ : z₀ ∈ M.carrier)
    (hC : C ∈ M.carrier)
    (hstep : ∀ γ (hγ : γ ∈ κ) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
      Supplied (M.extend _ hK).carrier 𝒯 → ∀ T ∈ 𝒯,
        OneStep (M.extend _ hK) T ((csIterStageQ M S hγ).eval hK)
          (ZFSet.pair z₀ (powersetIn (M.extend _ hK).carrier C)))
    (hβ : β ∈ insert κ κ) (hG : IsGeneric (csIterPoset M S hβ) G) :
    Supplied (M.extend _ hG).carrier 𝒯 := by
  have hκ := ZFSet.mem_insert κ κ
  have h0 : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have hE := checks_mem h0 hC
  have hκP := (P S hκ).P_mem
  let z := ZFSet.pair z₀ (ZFSet.pair (checks ∅ C)
    (powersetIn M.carrier (ZFSet.prod (checks ∅ C) (P S hκ).P)))
  have hz : z ∈ M.carrier :=
    pair_mem hz₀ (pair_mem hE (powersetIn_mem (prod_mem hE hκP)))
  suffices h : ∀ α (hα : α ∈ insert κ κ), ∀ T ∈ 𝒯, ExtendsAt S T {T.W} O J z hα from
    supplied_of_extendsAt hF hprop hz hβ (h β hβ) hG
  intro α
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    intro hα T hT
    have ha := csIter_isOrdinal S hα
    have hI := hF.isIn T hT
    have hJ := hF.merges T hT
    rcases Classical.em (∀ γ ∈ α, insert γ γ ∈ α) with h | h
    · change ExtendsAt S T {T.W} O J z hα
      refine extendsAt_limit hI hJ h fun δ hδ hd ↦ ?_
      exact ih δ.rank (hrk ▸ ZFSet.rank_lt_of_mem hd) δ rfl hδ T hT
    push Not at h
    obtain ⟨γ, hg, hnot⟩ := h
    have heq : α = insert γ γ := by
      rcases (ZFSet.isOrdinal_succ (ha.mem hg)).mem_trichotomous ha with h | h | h
      · exact (hnot h).elim
      · exact h.symm
      rcases ZFSet.mem_insert_iff.mp h with hEq | hlt
      · exact (ZFSet.mem_irrefl α (hEq ▸ hg)).elim
      exact (ZFSet.mem_irrefl α (ha.isTransitive.mem_trans hlt hg)).elim
    subst α
    have hγ := csIter_subset_kappa S hα hg
    have hγ' := ZFSet.mem_insert_of_mem κ hγ
    have hEγ := ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hg) γ rfl hγ'
    change ExtendsAt S T {T.W} O J z hα
    refine extendsAt_succ hI hJ hprop hγ hα (fun {θ N} K hK A hγN hm' ↦ ?_) (hEγ T hT)
    have hS := supplied_of_extendsAt hF hprop hz hγ' hEγ hK
    refine ⟨_, ?_, OneStep.rates (hstep γ hγ K hK hS T hT)⟩
    have hm := A.model
    have hpar {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ N) :=
      elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
    obtain ⟨hz₀N, h⟩ := hpar A.param
    obtain ⟨hEN, hBN⟩ := hpar h
    have h0N : (∅ : ZFSet.{u}) ∈ N :=
      elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hγN⟩
    have A' := A.stage hγ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hγN
    have hsub : (P S hγ').P ⊆ (P S hκ).P := csIterP_mono S (csIter_mem_M S hγ')
      (csIter_mem_M S hκ) (S.κ_ord.isTransitive _ hγ)
    refine elemSubmodel_pair_mem hm'.mem hm'.regular hm'.omega hm'.elem.2.2
      (sub_extend hm h0N hK.one_mem hK hz₀N) ?_
    exact (mem_genericSubmodel_iff _ hK.one_mem).mpr
      ⟨_, powName_in hm h0N hEN hBN hκP A'.has.carrier hsub, isName_powName hC,
        val_powName hK hC⟩

end TopologyByExample.Forcing.RandomGuess
