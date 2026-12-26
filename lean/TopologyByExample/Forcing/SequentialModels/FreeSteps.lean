/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.FreeFormula
public import TopologyByExample.Forcing.SequentialModels.CodedOrder
public import TopologyByExample.Forcing.SequentialModels.MartinIterand
import all TopologyByExample.Forcing.SequentialModels.MartinIterand

/-!
# The two steps which add a free sequence

Let `S` be a Souslin tree and `R` a relation between sets of natural numbers in a model `N`. An
order is free for `R` if it satisfies the isomorphism condition, preserves `S` and adds a free
sequence for `R`. An order prepares `R` if it satisfies the isomorphism condition, preserves `S`,
adds no set of natural numbers, and there is an order in the extension which is free for `R`.

* `NamedOrder.Chosen.step`: an order chosen by the property `StepF` satisfies the isomorphism
  condition and preserves `S`.
* `NamedOrder.Chosen.free_or_ready`, `NamedOrder.Chosen.free_of_ready`: if some order prepares `R`,
  then one of two orders which are chosen one after the other adds a free sequence for `R`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.NamedOrder

open TransitiveModel ProperIteration StageReflect BoundedQSet

/-- The tuple of parameters in a model. -/
@[expose] noncomputable def parTup (V : Set ZFSet.{u}) [TransitiveModel V] (S R : ZFSet.{u}) :
    ZFSet.{u} :=
  tup S (powersetIn V ZFSet.omega) (aleph1In V) ZFSet.omega R

theorem parTup_mem {V : Set ZFSet.{u}} [TransitiveModel V] {S R : ZFSet.{u}} (hS : S ∈ V)
    (hR : R ∈ V) : parTup V S R ∈ V :=
  tup_mem hS (powersetIn_mem omega_mem) aleph1In_mem omega_mem hR

/-- A Souslin tree whose antichains in a larger model with the same `ω₁` are countable is a Souslin
tree in this model. -/
theorem souslin_of_keepF {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {S : ZFSet.{u}} (hS : IsBinarySouslinTreeIn V S) (h1 : aleph1In W = aleph1In V)
    (h : KeepF W S ZFSet.omega) : IsBinarySouslinTreeIn W S := by
  obtain ⟨a, b, c, d, e, -⟩ := hS
  exact ⟨h1.symm ▸ a, b, c, d, h1.symm ▸ e, h⟩

theorem keepF_of_souslin {W : Set ZFSet.{u}} [TransitiveModel W] {S : ZFSet.{u}}
    (hS : IsBinarySouslinTreeIn W S) : KeepF W S ZFSet.omega := hS.2.2.2.2.2

/-- The order `r` is free for `R`. -/
@[expose] def IsFree (N : CTM.{u}) (S R : ZFSet.{u}) {X r : ZFSet.{u}} (hX : X ∈ N.carrier)
    (hr : r ∈ N.carrier) (h : IsOrderOn X r) : Prop :=
  IsPicIn N.carrier (orderPoset hX hr h) ∧ ∀ H (hH : IsGeneric (orderPoset hX hr h) H),
    KeepF (N.extend _ hH).carrier S ZFSet.omega ∧
      HasFreeSequenceOver N.carrier (N.extend _ hH).carrier R

variable {N : CTM.{u}} {S R X r : ZFSet.{u}}

theorem freeTheta_iff {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (hVW : V ⊆ W) (hS : S ∈ V) (hR : R ∈ V) :
    FreeTheta W (parTup V S R) ↔ KeepF W S ZFSet.omega ∧ HasFreeSequenceOver V W R := by
  have hp := hVW (powersetIn_mem (M := V) omega_mem)
  have h1 := hVW (aleph1In_mem (M := V))
  constructor
  · rintro ⟨S', -, p, hp, o, ho, w, hw, R', hR', h, hk, h'⟩
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := tup_inj ((tupF_iff hp ho hw hR').mp h)
    exact ⟨hk, h'⟩
  · exact fun ⟨h, h'⟩ ↦ ⟨S, hVW hS, _, hp, _, h1, _, omega_mem, R, hVW hR,
      (tupF_iff hp h1 omega_mem (hVW hR)).mpr rfl, h, h'⟩

/-- The formula for free orders. -/
theorem isFree_iff (hX : X ∈ N.carrier) (hr : r ∈ N.carrier) (h : IsOrderOn X r)
    (hS : S ∈ N.carrier) (hR : R ∈ N.carrier) :
    OrderWith freeFormula.{u} N.carrier r X (parTup N.carrier S R) ↔ IsFree N S R hX hr h := by
  refine (orderWith_iff (Θ := FreeTheta)
    (ModelFormula.of_pure (pure_freeTheta.{u} 0)).exists_formula.choose_spec N hX hr h
      (parTup_mem hS hR)).trans (and_congr_right fun _ ↦ forall₂_congr fun H hH ↦ ?_)
  exact freeTheta_iff (subset_genericExtension _ hH.one_mem) hS hR

/-- The order `r` prepares `R`. -/
@[expose] def IsNext (N : CTM.{u}) (S R : ZFSet.{u}) {X r : ZFSet.{u}} (hX : X ∈ N.carrier)
    (hr : r ∈ N.carrier) (h : IsOrderOn X r) : Prop :=
  IsPicIn N.carrier (orderPoset hX hr h) ∧ ∀ H (hH : IsGeneric (orderPoset hX hr h) H),
    (KeepF (N.extend _ hH).carrier S ZFSet.omega ∧
      powersetIn (N.extend _ hH).carrier ZFSet.omega = powersetIn N.carrier ZFSet.omega) ∧
      ∃ s, ∃ (hs : s ∈ (N.extend _ hH).carrier) (h' : IsOrderOn X s),
        IsFree (N.extend _ hH) S R (subset_genericExtension _ hH.one_mem hX) hs h'

theorem aleph1In_extend {P : ForcingPoset N.carrier} (h : IsPicIn N.carrier P)
    {H : Set ZFSet.{u}} (hH : IsGeneric P H) :
    aleph1In (N.extend P hH).carrier = aleph1In N.carrier :=
  proper_preserves_aleph1 N P h.proper hH

/-- The formula for orders which prepare a relation. -/
theorem isNext_iff (h0 : ∅ ∈ X) (hX : X ∈ N.carrier) (hr : r ∈ N.carrier) (h : IsOrderOn X r)
    (hS : S ∈ N.carrier) (hR : R ∈ N.carrier) :
    OrderWith nextFormula.{u} N.carrier r X
      (ZFSet.pair X (ZFSet.pair trivialOrder (parTup N.carrier S R))) ↔
        IsNext N S R hX hr h := by
  have ht : trivialOrder.{u} ∈ N.carrier := singleton_mem (pair_mem (empty_mem _) (empty_mem _))
  have hx := parTup_mem hS hR
  refine (orderWith_iff (Θ := NextTheta) (modelFormula_nextTheta.{u} 0).exists_formula.choose_spec
    N hX hr h (pair_mem hX (pair_mem ht hx))).trans
      (and_congr_right fun hpic ↦ forall₂_congr fun H hH ↦ ?_)
  let W := (N.extend _ hH).carrier
  have hNW : N.carrier ⊆ W := subset_genericExtension _ hH.one_mem
  have h1 : aleph1In W = aleph1In N.carrier := aleph1In_extend hpic hH
  have hpow {p : ZFSet.{u}} (hp : p = powersetIn N.carrier ZFSet.omega) :
      (∀ z ∈ W, z ⊆ ZFSet.omega → z ∈ p) ↔ powersetIn W ZFSet.omega = p := by
    subst hp
    constructor
    · refine fun h ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
      · obtain ⟨hz, hz'⟩ := (mem_powersetIn omega_mem).mp hz
        exact h z hz hz'
      · obtain ⟨hz, hz'⟩ := (mem_powersetIn omega_mem).mp hz
        exact (mem_powersetIn omega_mem).mpr ⟨hNW hz, hz'⟩
    · exact fun h z hz hz' ↦ h ▸ (mem_powersetIn omega_mem).mpr ⟨hz, hz'⟩
  have hfree (hp : powersetIn W ZFSet.omega = powersetIn N.carrier ZFSet.omega) :
      parTup W S R = parTup N.carrier S R := by rw [parTup, parTup, hp, h1]
  have hpM := hNW (powersetIn_mem (M := N.carrier) omega_mem)
  have h1M := hNW (aleph1In_mem (M := N.carrier))
  constructor
  · rintro ⟨X', hX', v, hv, he, t, ht', x, hx', rfl, S', -, p, hp, o, ho, w, hw, R', hR',
      ⟨hT, hk, hn⟩, s, hs, hso, hsf⟩
    obtain ⟨he, he'⟩ := ZFSet.pair_inj.mp he
    subst he
    obtain ⟨he, he''⟩ := ZFSet.pair_inj.mp he'
    subst he
    subst he''
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := tup_inj ((tupF_iff hp ho hw hR').mp hT)
    have hp' := (hpow rfl).mp hn
    have hso' := (orderF_iff h0 rfl rfl).mp hso
    refine ⟨⟨hk, hp'⟩, s, hs, hso', (isFree_iff (hNW hX) hs hso' (hNW hS) (hNW hR)).mp ?_⟩
    exact (hfree hp').symm ▸ hsf
  · rintro ⟨⟨hk, hp⟩, s, hs, hso, hsf⟩
    refine ⟨X, hNW hX, _, hNW (pair_mem ht hx), rfl, _, hNW ht, _, hNW hx, rfl, S, hNW hS, _, hpM,
      _, h1M, _, omega_mem, R, hNW hR, ⟨(tupF_iff hpM h1M omega_mem (hNW hR)).mpr rfl, hk,
        (hpow rfl).mpr hp⟩, s, hs, (orderF_iff h0 rfl rfl).mpr hso, ?_⟩
    have := (isFree_iff (hNW hX) hs hso (hNW hS) (hNW hR)).mpr hsf
    exact hfree hp ▸ this

/-- The parameters for the property of orders. -/
@[expose] noncomputable def stepPar (o S X : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => X
  | 1 => trivialOrder
  | 2 => S
  | 3 => o
  | _ => ZFSet.omega

theorem decodeF_iff {V : Set ZFSet.{u}} [TransitiveModel V] {α Y : ZFSet.{u}} (hα : α ∈ V)
    (hY : Y ∈ V) (hR : R ∈ V) : DecodeF V α Y (powersetIn V ZFSet.omega) R ZFSet.omega ↔
      R = decodeRel V α Y := by
  have h {z : ZFSet.{u}} : z ∈ decodeRel V α Y ↔ ∃ a ∈ powersetIn V ZFSet.omega,
      ∃ b ∈ powersetIn V ZFSet.omega, z = ZFSet.pair a b ∧ ∃ o ∈ V, o = ∅ ∧ ∃ x ∈ α, ∃ y ∈ α,
        ZFSet.pair x (ZFSet.pair y ZFSet.omega) ∈ Y ∧
          ∀ k ∈ ZFSet.omega, (k ∈ a ↔ ZFSet.pair x (ZFSet.pair k o) ∈ Y) ∧
            (k ∈ b ↔ ZFSet.pair y (ZFSet.pair k o) ∈ Y) := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, a, ha, b, hb, rfl, x, hx, y, hy, h1, h2, h3⟩
      exact ⟨a, ha, b, hb, rfl, ∅, empty_mem V, rfl, x, hx, y, hy, h1, fun k hk ↦
        ⟨h2 k hk, h3 k hk⟩⟩
    · rintro ⟨a, ha, b, hb, rfl, _, -, rfl, x, hx, y, hy, h1, h2⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, a, ha, b, hb, rfl, x, hx, y, hy, h1,
        fun k hk ↦ (h2 k hk).1, fun k hk ↦ (h2 k hk).2⟩
  constructor
  · intro h'
    ext z
    constructor
    · exact fun hz ↦ h.mpr ((h' z (trans hR hz)).mp hz)
    · exact fun hz ↦ (h' z (trans (decodeRel_mem hα hY) hz)).mpr (h.mp hz)
  · rintro rfl z -
    exact h

/-- **The meaning of the property.** -/
theorem stepF_iff (h0 : ∅ ∈ X) (hX : X ∈ N.carrier) (hr : r ∈ N.carrier) (h : IsOrderOn X r)
    (hS : S ∈ N.carrier) {α Y : ZFSet.{u}} (hα : α ∈ N.carrier) (hY : Y ∈ N.carrier) :
    StepF N.carrier (vars r (ZFSet.pair α Y) (stepPar (aleph1In N.carrier) S X)) ↔
      IsFree N S (decodeRel N.carrier α Y) hX hr h ∨
        (¬∃ s, ∃ (hs : s ∈ N.carrier) (h' : IsOrderOn X s),
          IsFree N S (decodeRel N.carrier α Y) hX hs h') ∧
            IsNext N S (decodeRel N.carrier α Y) hX hr h := by
  have ht : trivialOrder.{u} ∈ N.carrier := singleton_mem (pair_mem (empty_mem _) (empty_mem _))
  have hR := decodeRel_mem hα hY
  have hp := powersetIn_mem (M := N.carrier) omega_mem
  have h1 := aleph1In_mem (M := N.carrier)
  have hx := parTup_mem hS hR
  rw [← isFree_iff hX hr h hS hR, ← isNext_iff h0 hX hr h hS hR]
  have hex : (∃ s, ∃ (hs : s ∈ N.carrier) (h' : IsOrderOn X s),
      IsFree N S (decodeRel N.carrier α Y) hX hs h') ↔ ∃ s ∈ N.carrier,
        OrderF s (fun | 0 => X | _ => trivialOrder) ∧ OrderWith freeFormula.{u} N.carrier s X
          (parTup N.carrier S (decodeRel N.carrier α Y)) := by
    refine exists_congr fun s ↦ ⟨fun ⟨hs, h', hf⟩ ↦ ⟨hs, (orderF_iff h0 rfl rfl).mpr h',
      (isFree_iff hX hs h' hS hR).mpr hf⟩, fun ⟨hs, h', hf⟩ ↦ ?_⟩
    have h' := (orderF_iff h0 rfl rfl).mp h'
    exact ⟨hs, h', (isFree_iff hX hs h' hS hR).mp hf⟩
  rw [hex]
  constructor
  · rintro ⟨α', -, Y', -, p, hp', R, hR', ⟨⟨he, hpp⟩, hd⟩, x, -, hT, hc⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair α Y = ZFSet.pair α' Y' from he)
    obtain rfl : p = powersetIn N.carrier ZFSet.omega := by
      ext z
      rw [mem_powersetIn omega_mem]
      exact ⟨fun hz ↦ ⟨trans hp' hz, (hpp z (trans hp' hz)).mp hz⟩, fun hz ↦ (hpp z hz.1).mpr hz.2⟩
    obtain rfl := (decodeF_iff hα hY hR').mp hd
    obtain rfl := (tupF_iff hp h1 omega_mem hR).mp hT
    refine hc.imp id (And.imp_right ?_)
    rintro ⟨_, -, rfl, _, -, rfl, h⟩
    exact h
  · intro hc
    refine ⟨α, hα, Y, hY, _, hp, _, hR, ⟨⟨rfl, fun z hz ↦ ?_⟩, (decodeF_iff hα hY hR).mpr rfl⟩, _,
      hx, (tupF_iff hp h1 omega_mem hR).mpr rfl, hc.imp id (And.imp_right fun h ↦
        ⟨_, pair_mem ht hx, rfl, _, pair_mem hX (pair_mem ht hx), rfl, h⟩)⟩
    exact (mem_powersetIn omega_mem).trans (and_iff_right hz)

/-! ### The order with one element -/

theorem orderPoset_trivial (hX : X ∈ N.carrier) (hr : r ∈ N.carrier) (h : IsOrderOn X r)
    (hr' : r = trivialOrder) : orderPoset hX hr h = onePoset N.carrier := by
  have key (Q Q' : ForcingPoset N.carrier) (h1 : Q.P = Q'.P) (h2 : Q.le = Q'.le)
      (h3 : Q.one = Q'.one) : Q = Q' := by
    cases Q
    cases Q'
    cases h1
    cases h2
    cases h3
    rfl
  refine key _ _ (ZFSet.ext fun x ↦ ?_) hr' rfl
  subst hr'
  rw [mem_orderPoset, and_iff_right_of_imp fun h' ↦ (ZFSet.pair_mem_prod.mp (h.1 h')).1]
  refine ZFSet.mem_singleton.trans (ZFSet.pair_inj.trans ?_)
  exact (and_self_iff).trans ZFSet.mem_singleton.symm

theorem isPicIn_onePoset : IsPicIn N.carrier (onePoset N.carrier) := by
  refine isPicIn_of_countable onePoset_finitelyDecisive.isProper fun x hx ↦ ?_
  rw [ZFSet.mem_singleton.mp hx]
  exact empty_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In

/-- The order with one element satisfies the isomorphism condition and preserves the tree. -/
theorem trivial_step (hX : X ∈ N.carrier) (hr : r ∈ N.carrier) (h : IsOrderOn X r)
    (hr' : r = trivialOrder) (hS : S ∈ N.carrier) : IsPicIn N.carrier (orderPoset hX hr h) ∧
      (IsBinarySouslinTreeIn N.carrier S → ∀ H (hH : IsGeneric (orderPoset hX hr h) H),
        IsBinarySouslinTreeIn (N.extend _ hH).carrier S) := by
  rw [orderPoset_trivial hX hr h hr']
  exact ⟨isPicIn_onePoset, fun hT H hH ↦
    b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree N _ hS hT
      (CodedMartin.onePoset_prod_hasCCC (b3SouslinTreePoset_hasCCC S hS hT)) hH⟩

/-! ### Chosen orders -/

variable {α Y : ZFSet.{u}}

/-- **The chosen orders satisfy the isomorphism condition and preserve the tree.** -/
theorem Chosen.step {o a : ZFSet.{u}} (hX : X ∈ N.carrier) (hr : r ∈ N.carrier)
    (hS : S ∈ N.carrier) (ho : o ∈ N.carrier)
    (hc : Chosen StepF X a (stepPar o S X) N.carrier r) :
    IsPicIn N.carrier (orderPoset hX hr hc.1) ∧ (IsBinarySouslinTreeIn N.carrier S →
      ∀ H (hH : IsGeneric (orderPoset hX hr hc.1) H),
        IsBinarySouslinTreeIn (N.extend _ hH).carrier S) := by
  have ht : trivialOrder.{u} ∈ N.carrier := singleton_mem (pair_mem (empty_mem _) (empty_mem _))
  suffices h : r = trivialOrder ∨ IsPicIn N.carrier (orderPoset hX hr hc.1) ∧
      ∀ H (hH : IsGeneric (orderPoset hX hr hc.1) H), KeepF (N.extend _ hH).carrier S ZFSet.omega by
    rcases h with h | h
    · exact trivial_step hX hr hc.1 h hS
    · exact ⟨h.1, fun hT H hH ↦ souslin_of_keepF hT (aleph1In_extend h.1 hH) (h.2 H hH)⟩
  rcases hc.2 with h | ⟨-, h⟩
  swap
  · exact .inl h
  obtain ⟨α, -, Y, -, p, hp, R, hR, -, x, hx, hT, h⟩ := h
  obtain rfl := (tupF_iff hp ho omega_mem hR).mp hT
  refine .inr ?_
  rcases h with h | ⟨-, _, -, rfl, _, -, rfl, h⟩
  · obtain ⟨hpic, h⟩ := (orderWith_iff (Θ := FreeTheta)
      (ModelFormula.of_pure (pure_freeTheta.{u} 0)).exists_formula.choose_spec N hX hr hc.1
        hx).mp h
    refine ⟨hpic, fun H hH ↦ ?_⟩
    have hsub : N.carrier ⊆ (N.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
    obtain ⟨S', -, p', hp', o', ho', w, hw, R', hR', hT, hk, -⟩ := h H hH
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := tup_inj ((tupF_iff hp' ho' hw hR').mp hT)
    exact hk
  · obtain ⟨hpic, h⟩ := (orderWith_iff (Θ := NextTheta)
      (modelFormula_nextTheta.{u} 0).exists_formula.choose_spec N hX hr hc.1
        (pair_mem hX (pair_mem ht hx))).mp h
    refine ⟨hpic, fun H hH ↦ ?_⟩
    obtain ⟨X', -, v, -, he, t, -, x, -, rfl, S', -, p', hp', o', ho', w, hw, R', hR',
      ⟨hT, hk, -⟩, -⟩ := h H hH
    obtain ⟨-, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := tup_inj ((tupF_iff hp' ho' hw hR').mp hT)
    exact hk

/-- The model `W` has the same sets of natural numbers and the same `ω₁` as `N`, and some order in
`W` is free for `R`. -/
@[expose] def IsReady (N W : CTM.{u}) (S R X : ZFSet.{u}) : Prop :=
  aleph1In W.carrier = aleph1In N.carrier ∧
    powersetIn W.carrier ZFSet.omega = powersetIn N.carrier ZFSet.omega ∧
      ∃ (hX : X ∈ W.carrier) (s : ZFSet.{u}) (hs : s ∈ W.carrier) (h' : IsOrderOn X s),
        IsFree W S R hX hs h'

/-- If some order is free for the relation or prepares it, then a chosen order adds a free sequence,
or some order in the extension is free. -/
theorem Chosen.free_or_ready (h0 : ∅ ∈ X) (hX : X ∈ N.carrier) (hr : r ∈ N.carrier)
    (hS : S ∈ N.carrier) (hα : α ∈ N.carrier) (hY : Y ∈ N.carrier)
    (hc : Chosen StepF X (ZFSet.pair α Y) (stepPar (aleph1In N.carrier) S X) N.carrier r)
    (hex : ∃ s, ∃ (hs : s ∈ N.carrier) (h' : IsOrderOn X s),
      IsNext N S (decodeRel N.carrier α Y) hX hs h')
    {H : Set ZFSet.{u}} (hH : IsGeneric (orderPoset hX hr hc.1) H) :
    HasFreeSequenceOver N.carrier (N.extend _ hH).carrier (decodeRel N.carrier α Y) ∨
      IsReady N (N.extend _ hH) S (decodeRel N.carrier α Y) X := by
  have hstep : StepF N.carrier (vars r (ZFSet.pair α Y) (stepPar (aleph1In N.carrier) S X)) := by
    refine hc.2.resolve_right fun h ↦ h.1 ?_
    by_cases hf : ∃ s, ∃ (hs : s ∈ N.carrier) (h' : IsOrderOn X s),
        IsFree N S (decodeRel N.carrier α Y) hX hs h'
    · obtain ⟨s, hs, h', hf⟩ := hf
      exact ⟨s, hs, h', (stepF_iff h0 hX hs h' hS hα hY).mpr (.inl hf)⟩
    · obtain ⟨s, hs, h', hn⟩ := hex
      exact ⟨s, hs, h', (stepF_iff h0 hX hs h' hS hα hY).mpr (.inr ⟨hf, hn⟩)⟩
  rcases (stepF_iff h0 hX hr hc.1 hS hα hY).mp hstep with h | ⟨-, h⟩
  · exact .inl (h.2 H hH).2
  · exact .inr ⟨aleph1In_extend h.1 hH, (h.2 H hH).1.2, _, (h.2 H hH).2⟩

/-- The next chosen order adds a free sequence. -/
theorem Chosen.free_of_ready {W : CTM.{u}} (h0 : ∅ ∈ X) (hX : X ∈ W.carrier) (hr : r ∈ W.carrier)
    (hS : S ∈ W.carrier) (hα : α ∈ W.carrier) (hY : Y ∈ W.carrier)
    (hR : IsReady N W S (decodeRel N.carrier α Y) X)
    (hc : Chosen StepF X (ZFSet.pair α Y) (stepPar (aleph1In W.carrier) S X) W.carrier r)
    {K : Set ZFSet.{u}} (hK : IsGeneric (orderPoset hX hr hc.1) K) :
    HasFreeSequenceOver N.carrier (W.extend _ hK).carrier (decodeRel N.carrier α Y) := by
  obtain ⟨h1, hp, _, s, hs, ho, hf⟩ := hR
  have hd : decodeRel W.carrier α Y = decodeRel N.carrier α Y := by rw [decodeRel, decodeRel, hp]
  have hover {L : Set ZFSet.{u}} {Q : ZFSet.{u}} : HasFreeSequenceOver W.carrier L Q ↔
      HasFreeSequenceOver N.carrier L Q := by
    unfold HasFreeSequenceOver
    rw [h1, hp]
  have hf' : IsFree W S (decodeRel W.carrier α Y) hX hs ho := hd.symm ▸ hf
  have hstep := hc.2.resolve_right fun h ↦ h.1 ⟨s, hs, ho,
    (stepF_iff h0 hX hs ho hS hα hY).mpr (.inl hf')⟩
  rcases (stepF_iff h0 hX hr hc.1 hS hα hY).mp hstep with h | ⟨h, -⟩
  · exact hd ▸ hover.mp (h.2 K hK).2
  · exact (h ⟨s, hs, ho, hf'⟩).elim

end TopologyByExample.Forcing.NamedOrder
