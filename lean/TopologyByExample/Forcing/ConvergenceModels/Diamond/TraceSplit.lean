/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.InternalForms.Alephs
public import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceBase
public import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceBlock
public import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceNames
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.TreePoset.Model

/-!
# The chosen numbers at a countable ordinal of the submodel

Let `N` be a countable elementary submodel, `δ` its set of countable ordinals, `C` a set of an early
stage which gives finite subsets of `δ` to the natural numbers, and `A`, `E` names in `N` which are
forced by `p₀` to refute the splitting diamond with a colouring read from a block of coordinates. We
show that the numbers whose finite set can be put into `A` by a condition of the submodel with
generic restriction form an infinite set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceIteration

open TransitiveModel PPointLimit DiamondModels Unpredictable Runs RandomGuess
open PartitionTight (sep_mem_model)
open LaverHitting.Successor (stage)

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {α x e O B Sh Φ : ZFSet.{u}}
  {θ N σA σC σE ν p₀ γ : ZFSet.{u}}

/-- The set `A` and the closed unbounded set `E` refute the conclusion. -/
@[expose] def Fails (w W Φ C g A E : ZFSet.{u}) : Prop :=
  A ⊆ W ∧ PureDelta0.ClubAt W E ∧ ∀ δ ∈ E, ¬ SplitsAt w Φ C g A δ

/-- The data of the argument by contradiction. -/
structure Setting (S : CSIterSpec M κ) (hx : x ∈ insert κ κ)
    (α e O B Sh Φ θ N σA σC σE ν p₀ γ : ZFSet.{u}) : Prop where
  base : Base S θ N
  succ : ∀ γ ∈ κ, insert γ γ ∈ κ
  coord_mem : α ∈ insert κ κ
  block : Block M.carrier α x e
  xN : x ∈ N
  indexN : κ ∈ N
  eN : e ∈ N
  aleph : aleph1In M.carrier ∈ N
  fins : Φ = b3FinSubsetsIn M.carrier (aleph1In M.carrier)
  reading : Reading S O B Sh
  limits : ∀ γ ∈ κ, IsLimitOrdinal γ → γ ∈ O
  shows_mem : Sh ∈ M.carrier
  nameC : σC ∈ M.carrier ∧ IsName (P S coord_mem).P σC
  nameA : σA ∈ N ∧ IsName (top S).P σA
  nameE : σE ∈ N ∧ IsName (top S).P σE
  nameg : ν ∈ M.carrier ∧ IsName (top S).P ν
  table : puts (top S) (aleph1In M.carrier) {σA, σE} ∈ N
  p₀N : p₀ ∈ N
  p₀P : p₀ ∈ (top S).P
  coordinate : ZFSet.pair (N ∩ aleph1In M.carrier) γ ∈ e
  reads : ∀ A, IsGeneric (top S) A → ∀ δ d, ZFSet.pair δ d ∈ e → d ∈ O →
    ∀ n ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega, (Tr (val A ν) δ n l ↔ Shows Sh (coord A d) n l)
  fails : ∀ A, IsGeneric (top S) A → p₀ ∈ A → Fails ZFSet.omega (aleph1In M.carrier) Φ
    (val A σC) (val A ν) (val A σA) (val A σE)

namespace Setting

variable {hx : x ∈ insert κ κ} (H : Setting S hx α e O B Sh Φ θ N σA σC σE ν p₀ γ)
  {G K : Set ZFSet.{u}}

include H

/-- The countable ordinals of the submodel form a countable limit ordinal. -/
theorem isLimit : N ∩ aleph1In M.carrier ∈ aleph1In M.carrier ∧
    IsLimitOrdinal (N ∩ aleph1In M.carrier) := by
  have hm := H.base.model
  have hWN := H.aleph
  obtain ⟨hδo, hδ⟩ := elemSubmodel_inter_aleph1In_isOrdinal hm.mem hm.regular hm.large hm.elem
  obtain ⟨y, hyN, hy⟩ := hm.pick hWN ⟨_, omega_mem_aleph1In⟩
  refine ⟨hδ, hδo, fun h ↦ ZFSet.notMem_empty y (h ▸ ZFSet.mem_inter.mpr ⟨hyN, hy⟩), fun ξ hξ ↦ ?_⟩
  obtain ⟨hξN, hξ⟩ := ZFSet.mem_inter.mp hξ
  have hs := isLimitOrdinal_aleph1In.2.2 ξ hξ
  refine ZFSet.mem_inter.mpr ⟨?_, hs⟩
  have hne : ∃ a, a ∈ N := ⟨_, hξN⟩
  obtain ⟨z, hz, h⟩ := hm.pick (sep_mem_model hm hWN (R := fun z ↦ ξ ∈ z ∧ (∀ y ∈ ξ, y ∈ z) ∧
    ∀ y ∈ z, y ∈ ξ ∨ y = ξ) (by bdef hne)) ⟨insert ξ ξ, ZFSet.mem_sep.mpr ⟨hs,
      ZFSet.mem_insert _ _, fun y hy ↦ ZFSet.mem_insert_of_mem _ hy, fun y hy ↦
        (ZFSet.mem_insert_iff.mp hy).symm⟩⟩
  obtain ⟨-, h1, h2, h3⟩ := ZFSet.mem_sep.mp h
  obtain rfl : z = insert ξ ξ := ZFSet.ext fun y ↦ ⟨fun hy ↦ ZFSet.mem_insert_iff.mpr
    (h3 y hy).symm, fun hy ↦ (ZFSet.mem_insert_iff.mp hy).elim (fun h ↦ h ▸ h1) (h2 y)⟩
  exact hz

/-- The coordinate `γ` cuts `x` at the supremum of the submodel. -/
theorem cut : γ ∈ x ∧ γ ∈ κ ∧ γ ∈ O ∧ α ⊆ γ ∧ Cut κ x γ N := by
  have hm := H.base.model
  have hb := H.block
  have hγx := (ZFSet.pair_mem_prod.mp (hb.func.1 H.coordinate)).2
  have hγκ := csIter_subset_kappa S hx hγx
  have hxo := csIter_isOrdinal S hx
  have hne : ∃ a, a ∈ N := ⟨_, H.eN⟩
  have heN := H.eN
  have hWN := H.aleph
  have hxN := H.xN
  refine ⟨hγx, hγκ, H.limits γ hγκ (hb.limit _ _ H.coordinate H.isLimit.2),
    hb.above _ _ H.coordinate, ZFSet.mem_insert_of_mem κ hγκ, hxo.isTransitive _ hγx,
    fun z hzN hz ↦ ?_, fun w hw ↦ ?_⟩
  · obtain ⟨ξ, hξN, h⟩ := hm.pick (sep_mem_model hm hWN (R := fun ξ ↦ ∃ c ∈ x,
      ZFSet.pair ξ c ∈ e ∧ z ∈ c) (by bdef hne)) (by
        obtain ⟨ξ, c, h1, h2⟩ := hb.cof z hz
        obtain ⟨h3, h4⟩ := ZFSet.pair_mem_prod.mp (hb.func.1 h1)
        exact ⟨ξ, ZFSet.mem_sep.mpr ⟨h3, c, h4, h1, h2⟩⟩)
    obtain ⟨hξ, c, -, h1, h2⟩ := ZFSet.mem_sep.mp h
    exact (hxo.mem hγx).isTransitive _ (hb.inc _ _ _ _ h1 H.coordinate
      (ZFSet.mem_inter.mpr ⟨hξN, hξ⟩)) h2
  · obtain ⟨ξ, hξ, c, h1, h2⟩ := hb.cont _ _ H.coordinate H.isLimit.2 w hw
    have hξN := (ZFSet.mem_inter.mp hξ).1
    obtain ⟨hξW, hcx⟩ := ZFSet.pair_mem_prod.mp (hb.func.1 h1)
    obtain ⟨c', hc'N, h⟩ := hm.pick (sep_mem_model hm hxN (R := fun c ↦ ZFSet.pair ξ c ∈ e)
      (by bdef hne)) ⟨c, ZFSet.mem_sep.mpr ⟨hcx, h1⟩⟩
    obtain rfl := (isFunction_of_isFunc hb.func).2 _ _ _ h1 (ZFSet.mem_sep.mp h).2
    exact ⟨c, hc'N, hcx, (hxo.mem hcx).isTransitive _ h2⟩

omit H in
theorem mem_table {t ξ τ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (hτ : τ = σA ∨ τ = σE)
    (ht : t ∈ (top S).P) : ZFSet.pair ξ (ZFSet.pair τ t) ∈
      puts (top S) (aleph1In M.carrier) {σA, σE} ↔ PutsIn (top S) t ξ τ :=
  mem_puts hξ (by simpa using hτ) ht

/-- The ordinal `δ` belongs to the closed unbounded set of an extension by a filter which is generic
for the submodel. -/
theorem mem_club (hG : IsGeneric (top S) G) (hAN : MeetsIn (top S) N G)
    (hE : PureDelta0.ClubAt (aleph1In M.carrier) (val G σE)) :
    N ∩ aleph1In M.carrier ∈ val G σE := by
  have hm := H.base.model
  have hWN := H.aleph
  have hWM := hm.trans hWN
  have hne : ∃ a, a ∈ N := ⟨_, hWN⟩
  have hPN := H.base.has.carrier
  have hLN := H.base.has.order
  have hTN := H.table
  obtain ⟨hσN, hσn⟩ := H.nameE
  have hσM := hm.trans hσN
  obtain ⟨hδ, -, hδ0, -⟩ := H.isLimit
  refine hE.2.2 _ hδ hδ0 fun β hβ ↦ ?_
  obtain ⟨hβN, hβW⟩ := ZFSet.mem_inter.mp hβ
  have hT {t ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (ht : t ∈ (top S).P) :=
    mem_table (σA := σA) (τ := σE) hξ (.inr rfl) ht
  generalize puts (top S) (aleph1In M.carrier) {σA, σE} = T at hTN hT
  let F (p : ZFSet.{u}) := ∃ ξ ∈ aleph1In M.carrier, β ∈ ξ ∧ ZFSet.pair ξ (ZFSet.pair σE p) ∈ T
  let D := ZFSet.sep (fun p ↦ F p ∨ ∀ r ∈ (top S).P, ZFSet.pair r p ∈ (top S).le → ¬ F r)
    (top S).P
  have hD : D ∈ N := sep_mem_model hm hPN (by unfold F; bdef hne)
  obtain ⟨p, hp, hpN, hpD⟩ := hAN D hD ZFSet.sep_subset fun p hp ↦ by
    by_cases h : ∃ r ∈ (top S).P, ZFSet.pair r p ∈ (top S).le ∧ F r
    · obtain ⟨r, hr, hrp, h⟩ := h
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl h⟩, hrp⟩
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun r hr hrp h' ↦ h ⟨r, hr, hrp, h'⟩⟩, .refl hp⟩
  obtain ⟨hpP, h⟩ := ZFSet.mem_sep.mp hpD
  rcases h with h | h
  · obtain ⟨ξ, hξN, hξ⟩ := hm.pick (A := ZFSet.sep (fun ξ ↦ β ∈ ξ ∧
      ZFSet.pair ξ (ZFSet.pair σE p) ∈ T) (aleph1In M.carrier))
      (sep_mem_model hm hWN (by bdef hne)) (by
        obtain ⟨ξ, h1, h2⟩ := h
        exact ⟨ξ, ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩)
    obtain ⟨hξW, hβξ, hξ⟩ := ZFSet.mem_sep.mp hξ
    exact ⟨ξ, ((hT hξW hpP).mp hξ).mem_val hG hp (hm.trans hξN) hσM hσn, hβξ,
      ZFSet.mem_inter.mpr ⟨hξN, hξW⟩⟩
  · obtain ⟨ξ, hξ, hβξ⟩ := hE.2.1 β hβW
    have hξW := hE.1 hξ
    obtain ⟨r, hr, hrf⟩ := exists_putsIn hG (trans hWM hξW) hσM hσn hξ
    obtain ⟨v, hv, hvr, hvp⟩ := hG.directed hr hp
    exact (h v (hG.subset hv) hvp ⟨ξ, hξW, hβξ, (hT hξW (hG.subset hv)).mpr
      (hrf.mono hvr)⟩).elim

omit H in
/-- One condition of the filter puts all members of a finite subset of a set into it. -/
theorem exists_puts_finite (hG : IsGeneric (top S) G) {τ : ZFSet.{u}} (hτ : τ ∈ M.carrier)
    (hτn : IsName (top S).P τ) {s : Set ZFSet.{u}} (hs : s.Finite)
    (h : ∀ ξ ∈ s, ξ ∈ M.carrier ∧ ξ ∈ val G τ) : ∃ g ∈ G, ∀ ξ ∈ s, PutsIn (top S) g ξ τ := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, hG.one_mem, fun ξ h ↦ h.elim⟩
  | @insert a s _ _ ih =>
    obtain ⟨g, hg, hgs⟩ := ih fun ξ hξ ↦ h ξ (Set.mem_insert_of_mem _ hξ)
    obtain ⟨h1, h2⟩ := h a (Set.mem_insert _ _)
    obtain ⟨g', hg', hga⟩ := exists_putsIn hG h1 hτ hτn h2
    obtain ⟨v, hv, hvg, hvg'⟩ := hG.directed hg hg'
    refine ⟨v, hv, fun ξ hξ ↦ ?_⟩
    rcases hξ with rfl | hξ
    exacts [hga.mono hvg', (hgs ξ hξ).mono hvg]

/-- A finite subset of `A` which is contained in the submodel is put into `A` by a member of the
submodel below a given one. -/
theorem exists_puts_model (hG : IsGeneric (top S) G) (hAN : MeetsIn (top S) N G) {a s : ZFSet.{u}}
    (haN : a ∈ N) (ha : a ∈ G) (hs : s ∈ Φ) (hsN : s ⊆ N) (hsA : s ⊆ val G σA) :
    ∃ t ∈ G, t ∈ N ∧ (top S).Le t a ∧ ∀ ξ ∈ s, PutsIn (top S) t ξ σA := by
  have hm := H.base.model
  have hWN := H.aleph
  have hWM := hm.trans hWN
  have hne : ∃ a, a ∈ N := ⟨_, hWN⟩
  have hPN := H.base.has.carrier
  have hLN := H.base.has.order
  have hTN := H.table
  obtain ⟨hσN, hσn⟩ := H.nameA
  rw [H.fins] at hs
  have hsW : s ⊆ aleph1In M.carrier := ((mem_b3FinSubsetsIn hWM).mp hs).2.1
  have hsf := ((mem_b3FinSubsetsIn hWM).mp hs).2.2.finite
  have hs' : s ∈ N := hm.finite_mem hWN hsf fun z hz ↦ hsN hz
  have hT {t ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (ht : t ∈ (top S).P) :=
    mem_table (σE := σE) (τ := σA) hξ (.inl rfl) ht
  generalize puts (top S) (aleph1In M.carrier) {σA, σE} = T at hTN hT
  let F (p : ZFSet.{u}) := ∀ ξ ∈ s, ZFSet.pair ξ (ZFSet.pair σA p) ∈ T
  let D := ZFSet.sep (fun p ↦ (ZFSet.pair p a ∈ (top S).le ∧ F p) ∨ ∀ r ∈ (top S).P,
    ZFSet.pair r p ∈ (top S).le → ¬ (ZFSet.pair r a ∈ (top S).le ∧ F r)) (top S).P
  have hD : D ∈ N := sep_mem_model hm hPN (by unfold F; bdef hne)
  obtain ⟨p, hp, hpN, hpD⟩ := hAN D hD ZFSet.sep_subset fun p hp ↦ by
    by_cases h : ∃ r ∈ (top S).P, ZFSet.pair r p ∈ (top S).le ∧ ZFSet.pair r a ∈ (top S).le ∧ F r
    · obtain ⟨r, hr, hrp, h⟩ := h
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl h⟩, hrp⟩
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun r hr hrp h' ↦ h ⟨r, hr, hrp, h'⟩⟩, .refl hp⟩
  obtain ⟨hpP, h⟩ := ZFSet.mem_sep.mp hpD
  rcases h with h | h
  · exact ⟨p, hp, hpN, h.1, fun ξ hξ ↦ (hT (hsW hξ) hpP).mp (h.2 ξ hξ)⟩
  · obtain ⟨g, hg, hgs⟩ := exists_puts_finite hG (hm.trans hσN) hσn hsf
      fun ξ hξ ↦ ⟨trans hWM (hsW hξ), hsA hξ⟩
    obtain ⟨v, hv, hvg, hvp⟩ := hG.directed hg hp
    obtain ⟨v', hv', hvv, hva⟩ := hG.directed hv ha
    exact (h v' (hG.subset hv') (hvv.trans hvp) ⟨hva, fun ξ hξ ↦
      (hT (hsW hξ) (hG.subset hv')).mpr ((hgs ξ hξ).mono (hvv.trans hvg))⟩).elim

end Setting

end TopologyByExample.Forcing.TraceIteration
