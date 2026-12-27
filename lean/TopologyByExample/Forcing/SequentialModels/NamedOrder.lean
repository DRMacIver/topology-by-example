/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Nice
public import TopologyByExample.Forcing.PartitionForcing.Names
public import TopologyByExample.Forcing.Miller.Proper
public import TopologyByExample.Forcing.Iteration.SequenceIterands
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Boolean.Inclusion
import TopologyByExample.Forcing.Examples.LaverModel
import TopologyByExample.Forcing.Boolean.Equality

/-!
# Iterands given by names for their orders

Let `X` be a set of small sets in the ground model, where a set is small if its transitive closure
has size at most `ℵ₁`. Suppose that for each stage `β` and each poset `P` we have a name for a
preorder on a subset of `X`, and that this name is definable from `β` and `P`. We define the
countable support iteration of length `ω₂` whose iterand at stage `β` is this preorder. The names of
the conditions of the iterands are small. This requires that the preorder has only one element
unless `P` has the `ℵ₂`-chain condition and its conditions are small. There is no restriction on
the size of `X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NamedOrder

open TransitiveModel PartitionForcing PartitionForcing.Different ProperIteration TreePoset

/-! ### Orders on subsets of a set -/

/-- The set `r` is a preorder on a subset of `X` with the largest element `∅`. -/
def IsOrderOn (X r : ZFSet.{u}) : Prop :=
  r ⊆ ZFSet.prod X X ∧ ZFSet.pair ∅ ∅ ∈ r ∧
    (∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∈ r → (ZFSet.pair x x ∈ r ∧ ZFSet.pair y y ∈ r) ∧
      ZFSet.pair x ∅ ∈ r) ∧
    ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, ZFSet.pair x y ∈ r → ZFSet.pair y z ∈ r → ZFSet.pair x z ∈ r

/-- The order with one element. -/
def trivialOrder : ZFSet.{u} := {ZFSet.pair ∅ ∅}

/-- The order with one element is an order. -/
theorem isOrderOn_trivialOrder {X : ZFSet.{u}} (hX : ∅ ∈ X) : IsOrderOn X trivialOrder := by
  have hm {x y : ZFSet.{u}} : ZFSet.pair x y ∈ trivialOrder.{u} ↔ x = ∅ ∧ y = ∅ :=
    ZFSet.mem_singleton.trans ZFSet.pair_inj
  refine ⟨fun z hz ↦ ?_, hm.mpr ⟨rfl, rfl⟩, fun x _ y _ h ↦ ?_, fun x _ y _ z _ h h' ↦ ?_⟩
  · rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨hX, hX⟩
  · obtain ⟨rfl, rfl⟩ := hm.mp h
    exact ⟨⟨h, h⟩, h⟩
  · exact hm.mpr ⟨(hm.mp h).1, (hm.mp h').2⟩

section Poset

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X r : ZFSet.{u}}

/-- The poset given by a preorder on a subset of `X`. -/
def orderPoset (hX : X ∈ N) (hr : r ∈ N) (h : IsOrderOn X r) : ForcingPoset N where
  P := ZFSet.sep (fun x ↦ ZFSet.pair x x ∈ r) X
  le := r
  one := ∅
  P_mem := sep_mem_of_definable (by zfdef) hX
  le_mem := hr
  one_mem := empty_mem N
  one_mem_P := ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (h.1 h.2.1)).1, h.2.1⟩
  le_subset := fun z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (h.1 hz)
    obtain ⟨⟨h1, h2⟩, -⟩ := h.2.2.1 x hx y hy hz
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hx, h1⟩, ZFSet.mem_sep.mpr ⟨hy, h2⟩⟩
  le_refl := fun _ hx ↦ (ZFSet.mem_sep.mp hx).2
  le_trans := fun x y z h1 h2 ↦ by
    obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (h.1 h1)
    exact h.2.2.2 x hx y hy z (ZFSet.pair_mem_prod.mp (h.1 h2)).2 h1 h2
  le_one := fun x hx ↦
    let ⟨hx, h'⟩ := ZFSet.mem_sep.mp hx
    (h.2.2.1 x hx x hx h').2

/-- The conditions of the poset. -/
theorem mem_orderPoset {hX : X ∈ N} {hr : r ∈ N} {h : IsOrderOn X r} {x : ZFSet.{u}} :
    x ∈ (orderPoset hX hr h).P ↔ x ∈ X ∧ ZFSet.pair x x ∈ r :=
  ZFSet.mem_sep (p := fun x ↦ ZFSet.pair x x ∈ r)

/-- The conditions belong to `X`. -/
theorem orderPoset_subset {hX : X ∈ N} {hr : r ∈ N} {h : IsOrderOn X r} :
    (orderPoset hX hr h).P ⊆ X :=
  fun _ hx ↦ (mem_orderPoset.mp hx).1

/-- The order of the poset. -/
theorem orderPoset_le {hX : X ∈ N} {hr : r ∈ N} {h : IsOrderOn X r} {x y : ZFSet.{u}} :
    (orderPoset hX hr h).Le x y ↔ ZFSet.pair x y ∈ r := Iff.rfl

end Poset

/-! ### Small names -/

section Names

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The small names for a poset. -/
def pool (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsName P) (PartitionForcing.Small V)

/-- The set of small names belongs to the model. -/
theorem pool_mem {P : ZFSet.{u}} (hP : P ∈ V) : pool V P ∈ V := by
  have h : Definable1 V (IsName P) :=
    ((DefinablePred.isName (M := V) 0 1).spec hP).of_iff fun _ _ ↦ Iff.rfl
  exact sep_mem_of_definable h small_mem

/-- The set of small names is definable from the poset. -/
theorem definable_pool : DefinablePred V fun ρ ↦ ρ 2 = pool V (ρ 0) := by
  have hs := small_mem (V := V)
  have hd : DefinablePred V fun ρ ↦ ρ 0 ∈ PartitionForcing.Small V := by zfdef
  have h : DefinablePred V fun ρ ↦ ρ 0 ∈ PartitionForcing.Small V ∧ IsName (ρ 1) (ρ 0) :=
    hd.and (DefinablePred.isName 1 0)
  refine (DefinablePred.eq_value_of_mem (F := fun P _ ↦ pool V P) (fun hP _ ↦ pool_mem hP)
    (h.of_iff fun ρ _ ↦ ?_))
  exact ZFSet.mem_sep.symm

/-- The canonical names of small sets are small names. -/
theorem check_mem_pool {P : ForcingPoset V} (ho : P.one = ∅) {x : ZFSet.{u}}
    (hx : x ∈ PartitionForcing.Small V) : check ∅ x ∈ pool V P.P :=
  ZFSet.mem_sep.mpr ⟨small_check hx, isName_check (ho ▸ P.one_mem_P) x⟩

end Names

/-- **Small names for elements of a set of small sets.** If the poset has the `ℵ₂`-chain condition
and its conditions are small, then each name is equal to a small name wherever its value belongs to
`X`. -/
theorem exists_small_name {M : CTM.{u}} (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier) {X σ : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hXs : X ⊆ PartitionForcing.Small M.carrier) (hσ : σ ∈ M.carrier)
    (hσn : IsName P.P σ) :
    ∃ τ ∈ pool M.carrier P.P, ∀ G, IsGeneric P G → val G σ ∈ X → val G τ = val G σ := by
  have hP := P.P_mem
  have h0 := empty_mem M.carrier
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
  have h1 := aleph1In_mem (M := M.carrier)
  have hsub : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  -- A name for the singleton of the value.
  let σ' : ZFSet.{u} := {ZFSet.pair σ ∅}
  have hσ' : σ' ∈ M.carrier := singleton_mem (pair_mem hσ h0)
  have hσn' : IsName P.P σ' := isName_iff.mpr fun z hz ↦
    ⟨σ, ∅, ZFSet.mem_singleton.mp hz, h0P, hσn⟩
  have hv {G : Set ZFSet.{u}} (hG : IsGeneric P G) {x : ZFSet.{u}} :
      x ∈ val G σ' ↔ x = val G σ := by
    rw [mem_val]
    constructor
    · rintro ⟨s, p, hz, -, rfl⟩
      rw [(ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hz)).1]
    · rintro rfl
      exact ⟨σ, ∅, ZFSet.mem_singleton.mpr rfl, ho ▸ hG.one_mem, rfl⟩
  obtain ⟨F, hF, -, hFv⟩ := ccc_nice_antichain_map M P hX hσ' hσn'
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hX (antichainsIn_mem P)).mp hF
  have hFn := isFunction_of_isFunc hFf
  have hanti {x} (hx : x ∈ X) := (mem_antichainsIn P).mp (apply_mem_codomain hFf hx)
  have hFi {x A} (h : ZFSet.pair x A ∈ F) : x ∈ X ∧ A = apply F x :=
    ⟨(ZFSet.pair_mem_prod.mp (hFf.1 h)).1, (apply_eq_of_mem hFn h).symm⟩
  have hFa {x} (hx : x ∈ X) : ZFSet.pair x (apply F x) ∈ F :=
    pair_apply_mem hFn ((dom_eq_of_isFunc hFf).symm ▸ hx)
  let U := ZFSet.sUnion (ran F)
  have hU : U ∈ M.carrier := sUnion_mem (ran_mem hFM)
  have hUi {p} : p ∈ U ↔ ∃ x ∈ X, p ∈ apply F x := by
    constructor
    · intro hp
      obtain ⟨A, hA, hp⟩ := ZFSet.mem_sUnion.mp hp
      obtain ⟨x, hx⟩ := mem_ran.mp hA
      exact ⟨x, (hFi hx).1, (hFi hx).2 ▸ hp⟩
    · exact fun ⟨x, hx, hp⟩ ↦ ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨x, hFa hx⟩, hp⟩
  have hUP : U ⊆ P.P := fun p hp ↦ by
    obtain ⟨x, hx, hp⟩ := hUi.mp hp
    exact (hanti hx).2.1 hp
  -- Two members with a common extension belong to the same value.
  have hsame {p q x y r} (hx : x ∈ X) (hy : y ∈ X) (hp : p ∈ apply F x) (hq : q ∈ apply F y)
      (hrp : P.Le r p) (hrq : P.Le r q) : x = y := by
    obtain ⟨G, hG, hr⟩ := exists_generic M P hrp.mem_left
    have hxv := (hv hG).mp ((hFv x hx G hG).mpr ⟨p, hp, hG.upward hr hrp.mem_right hrp⟩)
    have hyv := (hv hG).mp ((hFv y hy G hG).mpr ⟨q, hq, hG.upward hr hrq.mem_right hrq⟩)
    exact hxv.trans hyv.symm
  have hU1 : HasInjectionIn M.carrier U (aleph1In M.carrier) := by
    refine hcc _ hU ⟨hUP, fun p hp q hq hne hc ↦ ?_⟩
    obtain ⟨x, hx, hpx⟩ := hUi.mp hp
    obtain ⟨y, hy, hqy⟩ := hUi.mp hq
    obtain ⟨r, hr, hrp, hrq⟩ := hc
    obtain rfl := hsame hx hy hpx hqy hrp hrq
    exact (hanti hx).2.2 p hpx q hqy hne ⟨r, hr, hrp, hrq⟩
  -- The name.
  have hck : Definable2 M.carrier fun y x ↦ y = check ∅ x :=
    ((definable2_check (M := M.carrier) h0).reindex (fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ ↦ Iff.rfl
  let C := checkN (ZFSet.sUnion X)
  have hUX := sUnion_mem hX
  have hC : C ∈ M.carrier := checkN_mem hUX
  have hr := ran_mem hFM
  let R (c q : ZFSet.{u}) := ∃ x ∈ X, ∃ y ∈ x, c = check ∅ y ∧ ∃ A ∈ ran F,
    ZFSet.pair x A ∈ F ∧ q ∈ A
  have hR : Definable2 M.carrier R := by zfdef [hck]
  let τ := ZFSet.pairSep R C U
  have hτ : τ ∈ M.carrier := pairSep_mem hR hC hU
  have hτi {c q} : ZFSet.pair c q ∈ τ ↔ ∃ x ∈ X, ∃ y ∈ x, c = check ∅ y ∧ q ∈ apply F x := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, x, hx, y, hy, hc, A, -, hA, hq⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨x, hx, y, hy, hc, (hFi hA).2 ▸ hq⟩
    · rintro ⟨x, hx, y, hy, rfl, hq⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, mem_checkN.mpr ⟨y, ZFSet.mem_sUnion.mpr ⟨x, hx, hy⟩, rfl⟩,
        q, hUi.mpr ⟨x, hx, hq⟩, rfl, x, hx, y, hy, rfl, _, mem_ran.mpr ⟨x, hFa hx⟩, hFa hx, hq⟩
  have hτf {z} (hz : z ∈ τ) : ∃ c q, z = ZFSet.pair c q ∧ q ∈ U ∧ ZFSet.pair c q ∈ τ := by
    obtain ⟨c, -, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨c, q, rfl, hq, hz⟩
  have hτs : τ ⊆ PartitionForcing.Small M.carrier := fun z hz ↦ by
    obtain ⟨c, q, rfl, hq, h⟩ := hτf hz
    obtain ⟨x, hx, y, hy, rfl, -⟩ := hτi.mp h
    exact small_pair (small_check (small_trans (hXs hx) hy)) (hs (hUP hq))
  have hτ1 : HasInjectionIn M.carrier τ (aleph1In M.carrier) := by
    have hpow := powersetIn_mem hτ
    obtain ⟨H, hH, hHf, hHs⟩ := exists_selector_of_definable
      (P := fun q A ↦ ∀ z ∈ τ, z ∈ A ↔ ∃ c ∈ C, z = ZFSet.pair c q) hU hpow (by zfdef)
      fun q hq ↦ ⟨ZFSet.sep (fun z ↦ ∃ c ∈ C, z = ZFSet.pair c q) τ, (mem_powersetIn hτ).mpr
        ⟨sep_mem_of_definable (by have := trans hU hq; zfdef) hτ, ZFSet.sep_subset⟩,
          fun z hz ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hz, h⟩⟩⟩
    have hHn := isFunction_of_isFunc hHf
    refine hasInjectionIn_trans hτ (sUnion_mem (ran_mem hH)) h1
      (hasInjectionIn_of_subset hτ fun z hz ↦ ?_)
      (hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In hsub hU hU1 hH hHn
        (dom_eq_of_isFunc hHf) fun q hq ↦ ?_)
    · obtain ⟨c, hc, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨q, pair_apply_mem hHn
        ((dom_eq_of_isFunc hHf).symm ▸ hq)⟩, (hHs q hq _ hz).mpr ⟨c, hc, rfl⟩⟩
    · obtain ⟨hAM, hAτ⟩ := (mem_powersetIn hτ).mp (apply_mem_codomain hHf hq)
      obtain ⟨x, hx, hqx⟩ := hUi.mp hq
      have hxM := trans hX hx
      have hqP := hUP hq
      have hx1 : HasInjectionIn M.carrier x (aleph1In M.carrier) := by
        obtain ⟨e, he, hei⟩ := small_size (hXs hx)
        exact hasInjectionIn_trans hxM (tc_mem hxM) h1
          (hasInjectionIn_of_subset hxM (subset_tc x)) ⟨e, he, hei⟩
      have hqM := trans hU hq
      obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable
        (P := fun z y ↦ ∃ c ∈ C, z = ZFSet.pair c q ∧ c = check ∅ y) hAM hxM (by zfdef [hck])
        fun z hz ↦ by
          obtain ⟨c, hc, rfl⟩ := (hHs q hq z (hAτ hz)).mp hz
          obtain ⟨x', hx', y, hy, rfl, hq'⟩ := hτi.mp (hAτ hz)
          obtain rfl := hsame hx hx' hqx hq' (.refl hqP) (.refl hqP)
          exact ⟨y, hy, _, hc, rfl, rfl⟩
      refine hasInjectionIn_trans hAM hxM h1 ⟨e, he, hef, fun z hz z' hz' y _ h h' ↦ ?_⟩ hx1
      have hen := isFunction_of_isFunc hef
      obtain ⟨c, -, rfl, hc⟩ := hes z hz
      obtain ⟨c', -, rfl, hc'⟩ := hes z' hz'
      rw [hc, hc', apply_eq_of_mem hen h, apply_eq_of_mem hen h']
  refine ⟨τ, ZFSet.mem_sep.mpr ⟨small_of_subset hτ hτs hτ1, isName_iff.mpr fun z hz ↦ ?_⟩,
    fun G hG hx ↦ ZFSet.ext fun y ↦ ?_⟩
  · obtain ⟨c, q, rfl, hq, h⟩ := hτf hz
    obtain ⟨x, -, y, -, rfl, -⟩ := hτi.mp h
    exact ⟨_, q, rfl, hUP hq, isName_check h0P y⟩
  · have h0G : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
    rw [mem_val]
    constructor
    · rintro ⟨c, q, hz, hq, rfl⟩
      obtain ⟨x, hx, y, hy, rfl, hqx⟩ := hτi.mp hz
      rw [val_check h0G, ← (hv hG).mp ((hFv x hx G hG).mpr ⟨q, hqx, hq⟩)]
      exact hy
    · intro hy
      obtain ⟨q, hq, hqG⟩ := (hFv _ hx G hG).mp ((hv hG).mpr rfl)
      exact ⟨_, q, hτi.mpr ⟨_, hx, y, hy, rfl, hq⟩, hqG, val_check h0G y⟩

/-! ### The iteration -/

/-- A definable choice of names for orders on subsets of `X`. For each stage `β` and each poset `P`
with the set of conditions `P` and the order `le` we have a name for an order on a subset of `X`.
This order has one element unless `P` has the `ℵ₂`-chain condition and small conditions. -/
structure Orders (M : CTM.{u}) (X : ZFSet.{u}) where
  /-- The name for the order at a stage over a poset. -/
  name : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  X_mem : X ∈ M.carrier
  X_small : X ⊆ PartitionForcing.Small M.carrier
  name_mem : ∀ {β P le}, β ∈ M.carrier → P ∈ M.carrier → le ∈ M.carrier → name β P le ∈ M.carrier
  definable_name : DefinablePred M.carrier fun ρ ↦ ρ 3 = name (ρ 0) (ρ 1) (ρ 2)
  isName : ∀ {β}, β ∈ M.carrier → ∀ P : ForcingPoset M.carrier, P.one = ∅ →
    IsName P.P (name β P.P P.le)
  isOrderOn : ∀ {β}, β ∈ M.carrier → ∀ P : ForcingPoset M.carrier, P.one = ∅ → ∀ G,
    IsGeneric P G → IsOrderOn X (val G (name β P.P P.le))
  trivial_or : ∀ {β}, β ∈ M.carrier → ∀ P : ForcingPoset M.carrier, P.one = ∅ →
    (HasAleph2CC M.carrier P ∧ P.P ⊆ PartitionForcing.Small M.carrier) ∨
      ∀ G, IsGeneric P G → val G (name β P.P P.le) = trivialOrder

namespace Orders

variable {M : CTM.{u}} {X : ZFSet.{u}} (E : Orders M X)

/-- The condition `p` forces that `σ` is below `τ` in the order at stage `β`. -/
def ForcesLe (β P le p σ τ : ZFSet.{u}) : Prop :=
  UniformForcesMem M.carrier P le p (opairName ∅ σ τ) (E.name β P le)

/-- The forcing relation for the order of the iterands is definable. -/
theorem definable_forcesLe (β P le p σ τ : ℕ) : DefinablePred M.carrier fun ρ ↦
    E.ForcesLe (ρ β) (ρ P) (ρ le) (ρ p) (ρ σ) (ρ τ) := by
  have he := empty_mem M.carrier
  have ho := (definable3_opairName he).reindex (fun | 0 => σ + 2 | 1 => τ + 2 | _ => 1)
  have hn := E.definable_name.reindex (fun | 0 => β + 2 | 1 => P + 2 | 2 => le + 2 | _ => 0)
  have hf := (definable5_uniformForcesMem (M := M.carrier)).reindex
    (fun | 0 => P + 2 | 1 => le + 2 | 2 => p + 2 | 3 => 1 | _ => 0)
  refine (DefinablePred.ex (DefinablePred.ex (ho.and (hn.and hf)))).of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨o, -, n, -, ho, hn, h⟩
    have ho' : o = opairName ∅ (ρ σ) (ρ τ) := ho
    have hn' : n = E.name (ρ β) (ρ P) (ρ le) := hn
    subst ho' hn'
    exact h
  · intro h
    exact ⟨_, opairName_mem he (hρ σ) (hρ τ), _, E.name_mem (hρ β) (hρ P) (hρ le), rfl, rfl, h⟩

/-- A name for the conditions at stage `β`. -/
def stageQP (β P le : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun τ p ↦ E.ForcesLe β P le p τ τ) (pool M.carrier P) P

/-- A name for the order at stage `β`. -/
def stageQle (β P le : ZFSet.{u}) : ZFSet.{u} :=
  let B := pool M.carrier P
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ B, ∃ τ ∈ B,
    z = opairName ∅ σ τ ∧ E.ForcesLe β P le p σ τ) (opairNameAmbient M.carrier B) P

variable {β P le : ZFSet.{u}}

/-- The name for the conditions belongs to the model. -/
theorem stageQP_mem (hβ : β ∈ M.carrier) (hP : P ∈ M.carrier) (hl : le ∈ M.carrier) :
    E.stageQP β P le ∈ M.carrier := by
  refine pairSep_mem ?_ (pool_mem hP) hP
  exact (((E.definable_forcesLe 0 1 2 4 3 3).spec hβ).spec hP).spec hl

/-- The name for the order belongs to the model. -/
theorem stageQle_mem (hβ : β ∈ M.carrier) (hP : P ∈ M.carrier) (hl : le ∈ M.carrier) :
    E.stageQle β P le ∈ M.carrier := by
  have hB := pool_mem hP
  refine pairSep_mem ?_ (opairNameAmbient_mem hB) hP
  exact DefinablePred.bex_const trans hB (DefinablePred.bex_const trans hB
    (((definable3_opairName (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | 1 => 0 | _ => 2)).and
        ((((E.definable_forcesLe 0 1 2 6 4 3).spec hβ).spec hP).spec hl)))

/-- The members of the name for the order. -/
theorem mem_stageQle (hP : P ∈ M.carrier) {z : ZFSet.{u}} :
    z ∈ E.stageQle β P le ↔ ∃ σ ∈ pool M.carrier P, ∃ τ ∈ pool M.carrier P,
      ∃ p ∈ P, z = ZFSet.pair (opairName ∅ σ τ) p ∧ E.ForcesLe β P le p σ τ := by
  rw [stageQle, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨op, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, opairName_mem_ambient (pool_mem hP) hσ hτ, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩

/-- An operation with values in the model is definable if membership in its values is. -/
private theorem eq_value {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hm : ∀ β P le, β ∈ M.carrier → P ∈ M.carrier → le ∈ M.carrier → F β P le ∈ M.carrier)
    (hd : DefinablePred M.carrier (fun ρ ↦ ρ 0 ∈ F (ρ 1) (ρ 2) (ρ 3))) :
    DefinablePred M.carrier (fun ρ ↦ ρ 3 = F (ρ 0) (ρ 1) (ρ 2)) := by
  refine (DefinablePred.all ((DefinablePred.mem nonempty 0 4).iff hd)).of_iff fun ρ hρ ↦ ?_
  change (∀ x ∈ M.carrier, x ∈ ρ 3 ↔ x ∈ F (ρ 0) (ρ 1) (ρ 2)) ↔ _
  constructor
  · intro h
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x (trans (hρ 3) hx)).mp hx, fun hx ↦
      (h x (trans (hm _ _ _ (hρ 0) (hρ 1) (hρ 2)) hx)).mpr hx⟩
  · intro h x _
    rw [h]

/-- The name for the conditions is definable from the stage and its poset. -/
theorem definable_stageQP :
    DefinablePred M.carrier (fun ρ ↦ ρ 3 = E.stageQP (ρ 0) (ρ 1) (ρ 2)) := by
  apply eq_value fun β P le hβ hP hl ↦ E.stageQP_mem hβ hP hl
  have hB := (definable_pool (V := M.carrier)).reindex (fun | 0 => 3 | 1 => 4 | _ => 0)
  refine (DefinablePred.ex (hB.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 4
    ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (E.definable_forcesLe 4 5 6 0 1 1)))))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, stageQP, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, pool_mem (hρ 2), rfl, h⟩⟩

/-- The name for the order is definable from the stage and its poset. -/
theorem definable_stageQle :
    DefinablePred M.carrier (fun ρ ↦ ρ 3 = E.stageQle (ρ 0) (ρ 1) (ρ 2)) := by
  apply eq_value fun β P le hβ hP hl ↦ E.stageQle_mem hβ hP hl
  have hB := (definable_pool (V := M.carrier)).reindex (fun | 0 => 3 | 1 => 4 | _ => 0)
  refine (DefinablePred.ex (hB.and (DefinablePred.bex trans 0 (DefinablePred.bex trans 1
    (DefinablePred.bex trans 5 ((DefinablePred.pairOpairName 4 2 1 0).and
      (E.definable_forcesLe 5 6 7 0 2 1))))))).of_iff fun ρ hρ ↦ ?_
  rw [E.mem_stageQle (hρ 2)]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, pool_mem (hρ 2), rfl, h⟩⟩

section Eval

variable (P : ForcingPoset M.carrier) (ho : P.one = ∅)

/-- The set `stageQP` is a name. -/
theorem isName_stageQP : IsName P.P (E.stageQP β P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨τ, p, rfl, hp, (ZFSet.mem_sep.mp hτ).2⟩

include ho in
/-- The set `stageQle` is a name. -/
theorem isName_stageQle : IsName P.P (E.stageQle β P.P P.le) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨σ, hs, τ, ht, p, hp, rfl, -⟩ := (E.mem_stageQle P.P_mem).mp hz
  exact ⟨_, p, rfl, hp, isName_opairName (ho ▸ P.one_mem_P)
    (ZFSet.mem_sep.mp hs).2 (ZFSet.mem_sep.mp ht).2⟩

variable {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hβ : β ∈ M.carrier)

include ho in
/-- The order at stage `β` belongs to the model of the stage. -/
theorem order_mem (hβ : β ∈ M.carrier) :
    val G (E.name β P.P P.le) ∈ (M.extend P hG).carrier :=
  ⟨_, E.name_mem hβ P.P_mem P.le_mem, E.isName hβ P ho, rfl⟩

/-- The poset at stage `β`. -/
abbrev stagePoset : ForcingPoset (M.extend P hG).carrier :=
  orderPoset (subset_genericExtension P hG.one_mem E.X_mem) (E.order_mem P ho hG hβ)
    (E.isOrderOn hβ P ho G hG)

include ho hG hβ

/-- The truth lemma for the order of the iterand at stage `β`. -/
theorem forcesLe_iff {σ τ : ZFSet.{u}} (hσ : σ ∈ pool M.carrier P.P)
    (hτ : τ ∈ pool M.carrier P.P) :
    (∃ p ∈ G, E.ForcesLe β P.P P.le p σ τ) ↔
      ZFSet.pair (val G σ) (val G τ) ∈ val G (E.name β P.P P.le) := by
  have hB := pool_mem P.P_mem
  have hop := opairName_mem (empty_mem M.carrier) (trans hB hσ) (trans hB hτ)
  have hn := E.name_mem hβ P.P_mem P.le_mem
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  rw [← val_opairName h0, truth_mem hG hop hn (isName_opairName (ho ▸ P.one_mem_P)
    (ZFSet.mem_sep.mp hσ).2 (ZFSet.mem_sep.mp hτ).2) (E.isName hβ P ho)]
  exact exists_congr fun p ↦ and_congr_right fun hp ↦
    uniformForcesMem_iff_forcesMem P (trans P.P_mem (hG.subset hp)) hop hn

omit hβ in
include E in
/-- The elements of `X` have small names. -/
theorem exists_name {x : ZFSet.{u}} (hx : x ∈ X) :
    ∃ τ ∈ pool M.carrier P.P, val G τ = x :=
  ⟨_, check_mem_pool ho (E.X_small hx), val_check (ho ▸ hG.one_mem) x⟩

/-- The name for the conditions is evaluated to the set of conditions. -/
theorem val_stageQP : val G (E.stageQP β P.P P.le) = (E.stagePoset P ho hG hβ).P := by
  ext x
  have hi : x ∈ (E.stagePoset P ho hG hβ).P ↔
      x ∈ X ∧ ZFSet.pair x x ∈ val G (E.name β P.P P.le) := mem_orderPoset
  rw [mem_val, hi]
  constructor
  · rintro ⟨τ, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, q, -, he, hf⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have h := (E.forcesLe_iff P ho hG hβ hs hs).mp ⟨p, hg, hf⟩
    exact ⟨(ZFSet.pair_mem_prod.mp ((E.isOrderOn hβ P ho G hG).1 h)).1, h⟩
  · rintro ⟨hx, h⟩
    obtain ⟨τ, ht, rfl⟩ := E.exists_name P ho hG hx
    obtain ⟨p, hg, hf⟩ := (E.forcesLe_iff P ho hG hβ ht ht).mpr h
    exact ⟨τ, p, ZFSet.mem_pairSep.mpr ⟨τ, ht, p, hG.subset hg, rfl, hf⟩, hg, rfl⟩

/-- The name for the order is evaluated to the order. -/
theorem val_stageQle : val G (E.stageQle β P.P P.le) = (E.stagePoset P ho hG hβ).le := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  change _ = val G (E.name β P.P P.le)
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨op, p, hp, hg, rfl⟩
    obtain ⟨σ, hs, τ, ht, q, -, h, hf⟩ := (E.mem_stageQle P.P_mem).mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact (E.forcesLe_iff P ho hG hβ hs ht).mp ⟨p, hg, hf⟩
  · intro hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((E.isOrderOn hβ P ho G hG).1 hz)
    obtain ⟨σ, hs, rfl⟩ := E.exists_name P ho hG hx
    obtain ⟨τ, ht, rfl⟩ := E.exists_name P ho hG hy
    obtain ⟨p, hg, hf⟩ := (E.forcesLe_iff P ho hG hβ hs ht).mpr hz
    exact ⟨_, p, (E.mem_stageQle P.P_mem).mpr
      ⟨σ, hs, τ, ht, p, hG.subset hg, rfl, hf⟩, hg, val_opairName he⟩

end Eval

/-- The iterand at stage `β`. -/
def stageForced (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅) :
    ForcedPosetData M P where
  B := pool M.carrier P.P
  qP := E.stageQP β P.P P.le
  qLe := E.stageQle β P.P P.le
  qOne := ∅
  B_mem := pool_mem P.P_mem
  Q_P_mem := E.stageQP_mem hβ P.P_mem P.le_mem
  Q_le_mem := E.stageQle_mem hβ P.P_mem P.le_mem
  Q_one_mem := empty_mem _
  B_names := fun _ ht ↦ (ZFSet.mem_sep.mp ht).2
  Q_P_name := E.isName_stageQP P
  Q_le_name := E.isName_stageQle P ho
  Q_one_name := isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  Q_one_mem_B := ZFSet.mem_sep.mpr
    ⟨small_empty, isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  evalPoset := fun {G} hG ↦ ⟨E.stagePoset P ho hG hβ,
    (E.val_stageQP P ho hG hβ).symm, (E.val_stageQle P ho hG hβ).symm, by
      refine (ZFSet.ext fun z ↦ ?_ : (∅ : ZFSet.{u}) = val G ∅)
      rw [mem_val]
      exact ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim,
        fun ⟨_, _, h, _⟩ ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
  B_full := by
    intro r hr σ hσ hσn hf
    have hq {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hrG : r ∈ G) :
        val G σ ∈ X ∧ ZFSet.pair (val G σ) (val G σ) ∈ val G (E.name β P.P P.le) := by
      have hm := (truth_mem hG hσ (E.stageQP_mem hβ P.P_mem P.le_mem) hσn
        (E.isName_stageQP P)).mpr ⟨r, hrG, hf⟩
      rw [E.val_stageQP P ho hG hβ] at hm
      exact mem_orderPoset.mp hm
    obtain ⟨τ, ht, hv⟩ : ∃ τ ∈ pool M.carrier P.P, ∀ G, IsGeneric P G → r ∈ G →
        val G τ = val G σ := by
      rcases E.trivial_or hβ P ho with ⟨hcc, hs⟩ | h
      · obtain ⟨τ, ht, hv⟩ := exists_small_name P ho hcc hs E.X_mem E.X_small hσ hσn
        exact ⟨τ, ht, fun G hG hrG ↦ hv G hG (hq hG hrG).1⟩
      · refine ⟨_, check_mem_pool ho small_empty, fun G hG hrG ↦ ?_⟩
        have hp := (hq hG hrG).2
        rw [h G hG] at hp
        rw [val_check (ho ▸ hG.one_mem)]
        exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hp)).1.symm
    exact ⟨τ, ht, (forcesEq_iff_forall_generic M P hr (trans (pool_mem P.P_mem) ht) hσ
      (ZFSet.mem_sep.mp ht).2 hσn).mpr hv⟩

/-- **The iteration of length `ω₂` with the named orders.** -/
def spec : CSIterSpec M (aleph2In M.carrier) where
  κ_mem := aleph2In_mem
  κ_ord := isOrdinal_aleph2In
  stageB := fun _ P _ ↦ pool M.carrier P
  stageQP := E.stageQP
  stageQle := E.stageQle
  stageQone := fun _ _ _ ↦ ∅
  stageB_mem := fun _ _ _ _ hP _ ↦ pool_mem hP
  stageQP_mem := fun _ _ _ ↦ E.stageQP_mem
  stageQle_mem := fun _ _ _ ↦ E.stageQle_mem
  stageQone_mem := fun _ _ _ _ _ _ ↦ empty_mem _
  stageB_def := definable_pool.reindex (· + 1)
  stageQP_def := E.definable_stageQP
  stageQle_def := E.definable_stageQle
  stage_forced := fun _ hβ P ho ↦
    ⟨E.stageForced (trans aleph2In_mem hβ) P ho, rfl, rfl, rfl, rfl⟩

/-- Over every poset, the iterand is the named order. -/
theorem eval_eq (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier)
    (ho : P.one = ∅) (Q : ForcedPosetData M P) (h₁ : Q.qP = E.spec.stageQP β P.P P.le)
    (h₂ : Q.qLe = E.spec.stageQle β P.P P.le) (h₃ : Q.qOne = E.spec.stageQone β P.P P.le)
    {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    Q.eval hK = E.stagePoset P ho hK hβ := by
  have hp := (Q.eval_P hK).trans ((congrArg (val K) h₁).trans (E.val_stageQP P ho hK hβ))
  have hl := (Q.eval_le hK).trans ((congrArg (val K) h₂).trans (E.val_stageQle P ho hK hβ))
  have h1 : (Q.eval hK).one = (E.stagePoset P ho hK hβ).one := by
    refine ((Q.eval_one hK).trans (congrArg (val K) h₃)).trans (ZFSet.ext fun z ↦ ?_ :
      val K ∅ = (∅ : ZFSet.{u}))
    rw [mem_val]
    exact ⟨fun ⟨_, _, h, _⟩ ↦ (ZFSet.notMem_empty _ h).elim,
      fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
  exact ForcingPoset.ext_fields hp hl h1

/-- The names of the conditions are small. -/
theorem names_small (P : ForcingPoset M.carrier) :
    E.spec.stageB β P.P P.le ⊆ PartitionForcing.Small M.carrier :=
  fun _ h ↦ (ZFSet.mem_sep.mp (show _ ∈ pool M.carrier P.P from h)).1

end Orders

end TopologyByExample.Forcing.NamedOrder
