/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Successor
import TopologyByExample.Forcing.MeasuredModel.Elementary
import TopologyByExample.Forcing.SuppliedRates.Hereditary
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
import TopologyByExample.Forcing.RandomGuess.PowerName
import TopologyByExample.Forcing.LaverHitting.Successor
import TopologyByExample.Forcing.Examples.PFADefs

/-!
# Good submodels for a set of rates at all stages of an iteration

Let a family of systems of tests, which belongs to the ground model as a set, have a good system for
each elementary submodel which contains some parameter. Here a set of rates is given, and submodels
are good if they avoid the bad tests for all rates. We iterate proper posets with countable support.
If each iterand has the one-step property for the systems of the family and for the set of rates,
then at all stages of the iteration each element of the model belongs to an elementary submodel
which is good for some system of the family. The parameter of the one-step property at a stage may
contain a fixed set of the ground model, and the set `H(l)` in the sense of the stage, where `l` is
a cardinal at all stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SuppliedRates

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess
open LaverHitting.Successor (stage steps)
open MeasuredModel (exists_model_of_dense)

/-- Every element of the model belongs to a countable elementary submodel which contains the set `R`
of rates and is good, for all these rates, for some system in the given class. -/
@[expose] def SuppliedR (V : Set ZFSet.{u}) [TransitiveModel V] (𝒯 : Set TestSystem.{u})
    (R : ZFSet.{u}) : Prop :=
  ∀ x ∈ V, ∃ θ ∈ V, IsRegularCardinalIn V θ ∧ aleph1In V ∈ θ ∧ ∃ N,
    IsCountableElemSubmodel V N (heredCardLtIn V θ) ∧ x ∈ N ∧
      ∃ T ∈ 𝒯, T.Mem N ∧ R ∈ N ∧ GoodR T R N

variable {M : CTM.{u}} {κ β θ N F O J R a₀ z₀ z l C z₁ I W H o : ZFSet.{u}} {S : CSIterSpec M κ}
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
    (ho : P.one ∈ N) (hT : T.Mem N) (hG : GoodR T R N) : GoodAt T R P N P.one := by
  have hω := omega_in hm hPN
  have hg := grid_in hm hPN
  refine ⟨fun ρ hρ H hH ht u hu ↦ ?_, fun t ht hT' u hu k ↦ ?_⟩
  · obtain ⟨f, hf, hfun, hv⟩ := exists_func hm hP ho hg hT.A hH ht
    have hp (i m : ℕ) : ZFSet.pair (zfNat.{u} i) (zfNat m) ∈ grid :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩
    obtain ⟨k, hk⟩ := hG.avoid ρ hρ f hf hfun fun i m ↦
      (mem_wide.mp (ht.small ((hv _ (hp i m) _).mpr rfl))).2.2.2
    refine ⟨u, .refl hu.mem_left, k, fun i hi m hm w hw a ha ↦ ?_⟩
    obtain rfl := hP w hw.mem_left
    obtain rfl := (hv _ (hp i m) _).mp ha
    exact hk i hi m hm
  · obtain ⟨f, hf, hfun, hv⟩ := exists_func hm hP ho hω hT.B ht hT'
    obtain ⟨n, hn, h⟩ := hG.catch_ f hf ⟨hfun, fun n ↦
      hT'.small ((hv _ (zfNat_mem_omega n) _).mpr rfl)⟩ k
    obtain rfl := hP u hu.mem_left
    exact ⟨_, .refl hu.mem_left, n, hn, _, h, (hv _ (zfNat_mem_omega n) _).mpr rfl⟩

/-- The table with one value. -/
private theorem table_const (ha : a₀ ∈ T.A) (P : ForcingPoset V) :
    Table P grid T.A (ZFSet.prod grid {a₀}) (ZFSet.prod P.P (ZFSet.prod grid {a₀})) := by
  refine ⟨fun z hz ↦ ?_, fun h hx ↦ ?_, fun h h' ↦ ?_, fun {p x a} h ↦ ?_, fun p hp x hx ↦
    ⟨p, a₀, .refl hp, ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hx,
      ZFSet.mem_singleton.mpr rfl⟩⟩⟩⟩
  · obtain ⟨p, hp, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.mem_singleton.mp hb ▸ ha⟩⟩
  · exact ZFSet.pair_mem_prod.mpr ⟨h.mem_left, (ZFSet.pair_mem_prod.mp hx).2⟩
  · have h1 := ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp h).2).2
    exact h1.trans (ZFSet.mem_singleton.mp
      (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp h').2).2).symm
  · exact (ZFSet.pair_mem_prod.mp h).2

end Trivial

/-! ### From good conditions to good submodels -/

/-- A family of systems of tests with the same sets of tests, which is given by a set `F` of the
model, together with a set `R` of rates. The tests can be merged, there is a test `a₀` which is
small of all orders for some rate, and each elementary submodel which contains `z₁` is good for
some system. -/
structure Family (M : CTM.{u}) (𝒯 : Set TestSystem.{u}) (T₀ : TestSystem.{u})
    (R F O J a₀ z₁ : ZFSet.{u}) : Prop where
  set_mem : F ∈ M.carrier
  coded : ∀ b s k, ZFSet.pair b (ZFSet.pair s k) ∈ F ↔ ∃ T ∈ 𝒯, b = T.bad ∧ s = T.hit ∧ k = T.K
  eq : ∀ T ∈ 𝒯, T = { T₀ with bad := T.bad, hit := T.hit, K := T.K }
  isIn : ∀ T ∈ 𝒯, T.IsIn M.carrier
  isIn' : T₀.IsIn M.carrier
  rates_mem : R ∈ M.carrier
  up_mem : O ∈ M.carrier
  index_mem : J ∈ M.carrier
  merges : ∀ T ∈ 𝒯, MergesR T R O J
  test_mem : a₀ ∈ T₀.A
  test_small : ∃ ρ ∈ R, ∀ m : ℕ, ZFSet.pair (zfNat m) a₀ ∈ ρ
  param_mem : z₁ ∈ M.carrier
  good : ∀ θ N, Model M.carrier θ N → z₁ ∈ N → ∃ T ∈ 𝒯, T.Mem N ∧ GoodR T R N

/-- If good conditions extend to the stage `β`, then each condition in a suitable submodel is above
a good generic condition. -/
private theorem exists_good (hβ : β ∈ insert κ κ) (hE : ExtendsAt S T R O J z hβ)
    (C : Ctx S hβ T R O J z θ N) (ha : a₀ ∈ T.A) (haN : a₀ ∈ N)
    (hs : ∃ ρ ∈ R, ∀ m : ℕ, ZFSet.pair (zfNat m) a₀ ∈ ρ) (hG : GoodR T R N)
    {p : ZFSet.{u}} (hp : p ∈ (P S hβ).P) (hpN : p ∈ N) :
    ∃ r, (P S hβ).Le r p ∧ IsNGenericIn M.carrier (P S hβ) N r ∧ GoodAt T R (P S hβ) N r := by
  have hm := C.model
  have h0 := ProperPreservation.zero_mem_stages S
  have h0β : (∅ : ZFSet.{u}) ⊆ β := ZFSet.empty_subset _
  have hne : ∃ a, a ∈ N := ⟨_, haN⟩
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
  have hw : ZFSet.prod grid {a₀} ∈ N := by
    refine prod_in hm (grid_in hm C.has) ?_
    exact hm.finite_mem haN (Set.finite_singleton _ |>.subset fun x hx ↦ ZFSet.mem_singleton.mp hx)
      fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ haN
  obtain ⟨r, hr, hgood, -⟩ := hE C h0 h0β h0N hgen
    (goodAt_trivial hm htr C0.has h0N C.sys hG) (p := p) (W := ZFSet.prod grid {a₀})
    (D := ZFSet.prod (P S hβ).P (ZFSet.prod grid {a₀}))
    (E := ZFSet.prod (P S h0).P (ZFSet.prod grid {a₀})) (Z := ∅) (c := 0)
    { cond := hp
      cond_mem := hpN
      rated := fun e _ ↦ by
        obtain ⟨ρ, hρ, h⟩ := hs
        refine ⟨ρ, hρ, fun m a hma ↦ ?_⟩
        obtain ⟨h2, h3⟩ := ZFSet.pair_mem_prod.mp hma
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp h2).2
        exact ZFSet.mem_singleton.mp h3 ▸ h m
      small_mem := hw
      table := table_const ha _
      table_mem := prod_in hm C.has.carrier hw
      values := table_const ha _
      values_mem := prod_in hm C0.has.carrier hw
      demand := ⟨ZFSet.empty_subset _, fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun e he ↦ by simp [zfNat] at he⟩
      demand_mem := h0N
      reads := fun i hi s' hs' _ ↦ by
        obtain rfl := stage_zero hs'
        refine ⟨p, hp, .refl hp, by rw [hz]; exact .refl h1, fun e he m hm' ↦ ?_⟩
        have hω : ZFSet.IsTransitive ZFSet.omega.{u} := isOrdinal_omega.isTransitive
        have hx : ZFSet.pair e m ∈ grid :=
          ZFSet.pair_mem_prod.mpr ⟨hω.mem_trans he hi, hω.mem_trans hm' hi⟩
        have h2 : ZFSet.pair (ZFSet.pair e m) a₀ ∈ ZFSet.prod grid {a₀} :=
          ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩
        exact ⟨a₀, ha, ZFSet.pair_mem_prod.mpr ⟨by rw [hz]; exact h1, h2⟩,
          ZFSet.pair_mem_prod.mpr ⟨hp, h2⟩⟩ }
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

/-- If good conditions extend to the stage `β`, then the extension at this stage has good
submodels. -/
private theorem supplied_of_extendsAt {T₀ : TestSystem.{u}} (hF : Family M 𝒯 T₀ R F O J a₀ z₁)
    (hprop : CSIterAllProper M S) (hz : z ∈ M.carrier) (hβ : β ∈ insert κ κ)
    (hE : ∀ T ∈ 𝒯, ExtendsAt S T R O J z hβ) (hG : IsGeneric (P S hβ) G) :
    SuppliedR (M.extend _ hG).carrier 𝒯 R := by
  rintro _ ⟨σ, hσ, hσn, rfl⟩
  have hA₀ : ∀ T ∈ 𝒯, a₀ ∈ T.A := fun T hT ↦ by
    rw [hF.eq T hT]
    exact hF.test_mem
  let xs := [z₁, z, R, O, J, a₀, σ]
  have hxs : ∀ x ∈ xs, x ∈ M.carrier := fun x hx ↦ by
    simp only [xs, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [hF.param_mem, hz, hF.rates_mem, hF.up_mem, hF.index_mem, trans hF.isIn'.A hF.test_mem,
      hσ]
  let Ω := wides M.carrier T₀.A R
  have hdH := definable_hits hF.isIn' hF.set_mem (wides_mem hF.isIn'.A hF.rates_mem)
    (P S hβ).P_mem (P S hβ).le_mem
  have hdN := definable2_isNGenericIn (P S hβ)
  obtain ⟨θ, N, hm, hN, hPN, hpow, r, hrG, hgen, b, -, s, -, k, -, hc, htr, hgood⟩ :=
    exists_model_of_dense hG hxs (Φ := fun N r ↦ IsNGenericIn M.carrier (P S hβ) N r ∧
      Hits M T₀ F Ω (P S hβ).P (P S hβ).le N r) (by zfdef [hdN, hdH])
      fun θ N hm hN hPN hpow p hp hpN ↦ by
        obtain ⟨T, hT, hTN, hTG⟩ := hF.good θ N hm (hN _ (by simp [xs])).1
        obtain ⟨r, hr, hgen, hgood⟩ := exists_good hβ (hE T hT)
          { model := hm
            power := hpow
            has := hPN
            sys := hTN
            rates := (hN _ (by simp [xs])).1
            up := (hN _ (by simp [xs])).1
            index := (hN _ (by simp [xs])).1
            param := (hN _ (by simp [xs])).1
            trace := hTG.trace } (hA₀ T hT) (hN _ (by simp [xs])).1 hF.test_small hTG hp hpN
        have hI := hF.isIn T hT
        have h := (goodAtR_iff hI.A hF.rates_mem).mpr hgood
        have htr := hTG.trace
        rw [hF.eq T hT] at h htr
        exact ⟨r, hr, hgen, T.bad, hI.bad, T.hit, hI.hit, T.K, hI.K,
          (hF.coded ..).mpr ⟨T, hT, rfl, rfl, rfl⟩, htr, h⟩
  obtain ⟨T, hT, rfl, rfl, rfl⟩ := (hF.coded ..).mp hc
  have hI := hF.isIn T hT
  replace hgood : GoodAt T R (P S hβ) N r := by
    refine (goodAtR_iff hI.A hF.rates_mem).mp ?_
    rw [hF.eq T hT]
    exact hgood
  replace htr : ∀ x ∈ T.X, x ∈ N ↔ x ∈ T.K := by
    rw [hF.eq T hT]
    exact htr
  have ho : (P S hβ).one ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN.carrier⟩
  obtain ⟨T', hT', hTN', -⟩ := hF.good θ N hm (hN _ (by simp [xs])).1
  have hTN : T.Mem N := by
    obtain ⟨h1, h2, h3, h4, h5⟩ := hTN'
    rw [hF.eq T' hT'] at h1 h2 h3 h4 h5
    rw [hF.eq T hT]
    exact ⟨h1, h2, h3, h4, h5⟩
  have hm' := NoNewReals.model_extend hG (proper_preserves_aleph1 M _
    (csIter_isProper_of_shelahIH S hβ (csIter_shelah_extension S hprop hβ)) hG) hm hPN.carrier
      hPN.order hpow hgen hrG
  have hsub {y : ZFSet.{u}} (hy : y ∈ N) := sub_extend hm ho hG.one_mem hG hy
  have hRN : R ∈ N := (hN _ (by simp [xs])).1
  exact ⟨θ, hm'.mem, hm'.regular, hm'.large, _, hm'.elem,
    (mem_genericSubmodel_iff _ hG.one_mem).mpr ⟨σ, (hN _ (by simp [xs])).1, hσn, rfl⟩, T, hT,
    ⟨hsub hTN.A, hsub hTN.W, hsub hTN.B, hsub hTN.U, hsub hTN.X⟩, hsub hRN,
    goodR_of_goodAt hm hpow hPN ho hTN hI hRN htr hgen hgood hG hrG⟩

/-! ### All stages -/

/-- **Good submodels at all stages.** We iterate proper posets with countable support. At each stage
with good submodels, let the iterand have the one-step property for all systems of the family and
some parameter, which belongs to the extensions of all submodels which contain `z`. Then there are
good submodels at all stages. -/
theorem suppliedR_of_steps {T₀ : TestSystem.{u}} (hF : Family M 𝒯 T₀ R F O J a₀ z₁)
    (hprop : CSIterAllProper M S) (hz : z ∈ M.carrier)
    (hstep : ∀ γ (hγ : γ ∈ κ) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
      SuppliedR (M.extend _ hK).carrier 𝒯 R → ∀ T ∈ 𝒯, ∃ y,
        OneStepR (M.extend _ hK) T R ((csIterStageQ M S hγ).eval hK) y ∧
          ∀ θ N, Model M.carrier θ N → z ∈ N → Has N (P S (ZFSet.mem_insert_of_mem κ hγ)) →
            Model (M.extend _ hK).carrier θ
              (genericSubmodel (P S (ZFSet.mem_insert_of_mem κ hγ)) N K) →
              y ∈ genericSubmodel (P S (ZFSet.mem_insert_of_mem κ hγ)) N K)
    (hβ : β ∈ insert κ κ) (hG : IsGeneric (csIterPoset M S hβ) G) :
    SuppliedR (M.extend _ hG).carrier 𝒯 R := by
  suffices h : ∀ α (hα : α ∈ insert κ κ), ∀ T ∈ 𝒯, ExtendsAt S T R O J z hα from
    supplied_of_extendsAt hF hprop hz hβ (h β hβ) hG
  intro α
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    intro hα T hT
    have ha := csIter_isOrdinal S hα
    have hI := hF.isIn T hT
    have hJ := hF.merges T hT
    rcases Classical.em (∀ γ ∈ α, insert γ γ ∈ α) with h | h
    · change ExtendsAt S T R O J z hα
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
    change ExtendsAt S T R O J z hα
    refine extendsAt_succ hI hJ hprop hγ hα (fun {θ N} K hK A hγN hm' ↦ ?_) (hEγ T hT)
    have hS := supplied_of_extendsAt hF hprop hz hγ' hEγ hK
    have A' := A.stage hγ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hγN
    obtain ⟨y, h1, h2⟩ := hstep γ hγ K hK hS T hT
    exact ⟨y, h2 _ _ A.model A.param A'.has hm', h1⟩

/-- **Good submodels at all stages**, where the parameter consists of a set `z₀` of the ground model
and of the set `H(l)` in the sense of the stage, for a cardinal `l`. -/
theorem suppliedR_iterate {T₀ : TestSystem.{u}} (hF : Family M 𝒯 T₀ R F O J a₀ z₁)
    (hprop : CSIterAllProper M S) (hz₀ : z₀ ∈ M.carrier) (hl : l ∈ M.carrier)
    (hcard : ∀ γ (hγ : γ ∈ κ) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
        IsCardinalIn (M.extend _ hK).carrier l)
    (hstep : ∀ γ (hγ : γ ∈ κ) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
      SuppliedR (M.extend _ hK).carrier 𝒯 R → ∀ T ∈ 𝒯,
        OneStepR (M.extend _ hK) T R ((csIterStageQ M S hγ).eval hK)
          (ZFSet.pair z₀ (heredCardLtIn (M.extend _ hK).carrier l)))
    (hβ : β ∈ insert κ κ) (hG : IsGeneric (csIterPoset M S hβ) G) :
    SuppliedR (M.extend _ hG).carrier 𝒯 R := by
  obtain ⟨z, hz, hzN⟩ := exists_param_hered S hz₀ hl
  exact suppliedR_of_steps hF hprop hz (fun γ hγ K hK hs T hT ↦ ⟨_, hstep γ hγ K hK hs T hT,
    fun _ _ hm h1 h2 h3 ↦ hzN _ hK hm h1 h2 h3 (hcard γ hγ K hK)⟩) hβ hG

/-! ### One rate -/

/-- For one rate the notions of a class with good submodels agree. -/
theorem suppliedR_singleton {V : Set ZFSet.{u}} [TransitiveModel V] {W : ZFSet.{u}}
    (hW : ∀ T ∈ 𝒯, T.W = W) : SuppliedR V 𝒯 {W} ↔ Supplied V 𝒯 := by
  refine forall₂_congr fun x _ ↦ exists_congr fun θ ↦ and_congr_right fun hθ ↦
    and_congr_right fun hr ↦ and_congr_right fun h1 ↦ exists_congr fun N ↦
      and_congr_right fun he ↦ and_congr_right fun _ ↦ exists_congr fun T ↦
        and_congr_right fun hT ↦ ?_
  rw [← hW T hT, goodR_singleton]
  refine ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
  exact Model.finite_mem ⟨hθ, hr, h1, he⟩ h.1.W (Set.finite_singleton T.W |>.subset fun x hx ↦
    ZFSet.mem_singleton.mp hx) fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ h.1.W

/-- **Good submodels at all stages for one rate.** Here the parameter consists of a set `z₀` of the
ground model and of the power set of another such set `C`. -/
theorem supplied_iterate {T₀ : TestSystem.{u}} (hF : Family M 𝒯 T₀ {T₀.W} F O J a₀ z₁)
    (hprop : CSIterAllProper M S) (hz₀ : z₀ ∈ M.carrier) (hC : C ∈ M.carrier)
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
  have hW : ∀ T ∈ 𝒯, T.W = T₀.W := fun T hT ↦ by rw [hF.eq T hT]
  refine (suppliedR_singleton hW).mp (suppliedR_of_steps hF hprop
    (z := ZFSet.pair z₀ (ZFSet.pair (checks ∅ C)
      (powersetIn M.carrier (ZFSet.prod (checks ∅ C) (P S hκ).P))))
    (pair_mem hz₀ (pair_mem hE (powersetIn_mem (prod_mem hE hκP)))) (fun γ hγ K hK hs T hT ↦
      ⟨ZFSet.pair z₀ (powersetIn (M.extend _ hK).carrier C), ?_, fun θ N hm hz hN hm' ↦ ?_⟩)
        hβ hG)
  · rw [← hW T hT]
    exact OneStep.rates (hstep γ hγ K hK ((suppliedR_singleton hW).mp hs) T hT)
  have hpar {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ N) :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  obtain ⟨hz₀N, h⟩ := hpar hz
  obtain ⟨hEN, hBN⟩ := hpar h
  have h0N : (∅ : ZFSet.{u}) ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hz⟩
  have hγ' := ZFSet.mem_insert_of_mem κ hγ
  have hsub : (P S hγ').P ⊆ (P S hκ).P :=
    csIterP_mono S (csIter_mem_M S hγ') (csIter_mem_M S hκ) (csIter_subset_kappa S hγ')
  exact elemSubmodel_pair_mem hm'.mem hm'.regular hm'.omega hm'.elem.2.2
    (sub_extend hm h0N hK.one_mem hK hz₀N) ((mem_genericSubmodel_iff _ hK.one_mem).mpr
      ⟨_, powName_in hm h0N hEN hBN hκP hN.carrier hsub, isName_powName hC, val_powName hK hC⟩)

end TopologyByExample.Forcing.SuppliedRates
