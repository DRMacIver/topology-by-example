/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.RandomCohen
public import TopologyByExample.Forcing.FilteredReals.Internal
import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
import TopologyByExample.Forcing.CohenSymmetry.Names
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.SplittingCompacta.Cohen
import all TopologyByExample.Forcing.SplittingCompacta.Cohen
import TopologyByExample.Forcing.UltrafilterTower.PPointTower

/-!
# The filtration of the reals of a Cohen extension

Add `ℵ₂` Cohen reals to a model of the continuum hypothesis. The subsets of `ω` which belong to the
extensions by the first `α` Cohen reals, for `α < ω₂`, form a filtration with countable traces. For
let the real `x` have a name with a countable support `S`, and let `a ⊆ x` belong to the extension
by the first `β` reals. A condition `p` in the generic filter forces that `a ⊆ x`. Let `s` be the
part of `p` with support in `S`. The set of numbers which `s` together with some condition in the
generic filter with support in `S ∩ β` forces into `x` belongs to the extension by the first `β`
reals, is contained in `x` and contains `a`. As `β` varies, there are only countably many sets
`S ∩ β`, and so there are countably many such sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CohenSymmetry SplittingCompacta

namespace CohenFiltration

section Conditions

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ S p q t v r x y : ZFSet.{u}}

/-- The part of a condition with support in `S`. -/
private noncomputable def part (p S : ZFSet.{u}) : ZFSet.{u} :=
  restrict p (ZFSet.prod S ZFSet.omega)

private theorem part_subset : part p S ⊆ p := fun _ hz ↦ (mem_restrict.mp hz).1

private theorem part_mem (hκ : κ ∈ M) (hS : S ∈ M) (hp : p ∈ (cohenPoset M κ hκ).P) :
    part p S ∈ (cohenPoset M κ hκ).P :=
  SplittingCompacta.mem_of_subset hκ hp (restrict_mem (trans (cohenPoset M κ hκ).P_mem hp)
    (prod_mem hS omega_mem)) part_subset

private theorem dom_part : dom (dom (part p S)) ⊆ S := fun i hi ↦ by
  obtain ⟨n, hn⟩ := mem_dom.mp hi
  obtain ⟨b, hb⟩ := mem_dom.mp hn
  exact (ZFSet.pair_mem_prod.mp (pair_mem_restrict.mp hb).2).1

private theorem mem_part (hκ : κ ∈ M) (hp : p ∈ (cohenPoset M κ hκ).P)
    (h : ZFSet.pair x y ∈ p) (hS : ∀ i n, x = ZFSet.pair i n → i ∈ S) :
    ZFSet.pair x y ∈ part p S := by
  obtain ⟨h1, -⟩ := ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hκ).mp hp).2.1 h)
  obtain ⟨i, -, n, hn, rfl⟩ := ZFSet.mem_prod.mp h1
  exact pair_mem_restrict.mpr ⟨h, ZFSet.pair_mem_prod.mpr ⟨hS i n rfl, hn⟩⟩

private theorem fst_mem (h : ZFSet.pair x y ∈ p) (hp : dom (dom p) ⊆ S) (i n : ZFSet.{u})
    (hx : x = ZFSet.pair i n) : i ∈ S :=
  hp (mem_dom.mpr ⟨n, mem_dom.mpr ⟨y, hx ▸ h⟩⟩)

private theorem dom_mono (h : p ⊆ q) : dom (dom p) ⊆ dom (dom q) := fun i hi ↦ by
  obtain ⟨n, hn⟩ := mem_dom.mp hi
  obtain ⟨b, hb⟩ := mem_dom.mp hn
  exact mem_dom.mpr ⟨n, mem_dom.mpr ⟨b, h hb⟩⟩

private theorem eq_of_mem (hκ : κ ∈ M) (hp : p ∈ (cohenPoset M κ hκ).P) {y' : ZFSet.{u}}
    (h : ZFSet.pair x y ∈ p) (h' : ZFSet.pair x y' ∈ p) : y = y' :=
  ((mem_cohenPoset_P hκ).mp hp).2.2.1.2 _ _ _ h h'

/-- Two conditions have a common extension. -/
private def Joins (P p q : ZFSet.{u}) : Prop := ∃ r ∈ P, p ⊆ r ∧ q ⊆ r

private theorem joins_of_agree (hκ : κ ∈ M) (hp : p ∈ (cohenPoset M κ hκ).P)
    (hq : q ∈ (cohenPoset M κ hκ).P)
    (h : ∀ x y y', ZFSet.pair x y ∈ p → ZFSet.pair x y' ∈ q → y = y') :
    Joins (cohenPoset M κ hκ).P p q := by
  obtain ⟨r, hr, h1, h2⟩ := cohenPoset_union_compat hκ hp hq h
  exact ⟨r, hr, ((cohenPoset_le_iff hκ).mp h1).2.2, ((cohenPoset_le_iff hκ).mp h2).2.2⟩

/-- A condition with support in `S` has a common extension with `t` if it has one with an extension
of the part of `t` with support in `S`. -/
private theorem joins_of_part (hκ : κ ∈ M) (ht : t ∈ (cohenPoset M κ hκ).P)
    (hv : v ∈ (cohenPoset M κ hκ).P) (hvS : dom (dom v) ⊆ S) (h : part t S ⊆ r)
    (hr : Joins (cohenPoset M κ hκ).P r v) : Joins (cohenPoset M κ hκ).P t v := by
  obtain ⟨r', hr', h1, h2⟩ := hr
  exact joins_of_agree hκ ht hv fun x y y' hy hy' ↦
    eq_of_mem hκ hr' (h1 (h (mem_part hκ ht hy (fst_mem hy' hvS)))) (h2 hy')

end Conditions

section Generic

variable {M : CTM.{u}} {κ : ZFSet.{u}} {hκ : κ ∈ M.carrier} {G : Set ZFSet.{u}}

/-- The condition `s` and some member of `g` with support in `T` force `n` into the set described by
`F`. -/
private def Good (P g F T s n : ZFSet.{u}) : Prop :=
  ∃ q ∈ g, dom (dom q) ⊆ T ∧ ∀ t ∈ P, q ⊆ t → s ⊆ t → ∃ v ∈ P, ZFSet.pair n v ∈ F ∧ Joins P t v

private theorem up (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) {p q : ZFSet.{u}} (hp : p ∈ G)
    (hq : q ∈ (cohenPoset M.carrier κ hκ).P) (h : q ⊆ p) : q ∈ G :=
  hG.upward hp hq ((cohenPoset_le_iff hκ).mpr ⟨hG.subset hp, hq, h⟩)

private theorem below (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) {p q : ZFSet.{u}}
    (hp : p ∈ G) (hq : q ∈ G) : ∃ r ∈ G, p ⊆ r ∧ q ⊆ r := by
  obtain ⟨r, hr, h1, h2⟩ := hG.directed hp hq
  exact ⟨r, hr, ((cohenPoset_le_iff hκ).mp h1).2.2, ((cohenPoset_le_iff hκ).mp h2).2.2⟩

private theorem part_mem_generic (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) {p S : ZFSet.{u}}
    (hp : p ∈ G) (hS : S ∈ M.carrier) : part p S ∈ G :=
  up hG hp (part_mem hκ hS (hG.subset hp)) part_subset

variable {F S : ZFSet.{u}}

/-- What a member of the filter and other members force into a set belongs to the set. -/
private theorem mem_of_good (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) (hF : F ∈ M.carrier)
    {g T s n : ZFSet.{u}} (hg : ∀ p ∈ g, p ∈ G) (hs : s ∈ G) (hn : n ∈ M.carrier)
    (h : Good (cohenPoset M.carrier κ hκ).P g F T s n) : ∃ v ∈ G, ZFSet.pair n v ∈ F := by
  have hP := (cohenPoset M.carrier κ hκ).P_mem
  obtain ⟨q, hq, -, h1⟩ := h
  obtain ⟨t, ht, h2⟩ := meets_of_cofinal hG (Q := fun t ↦
      (∃ v ∈ (cohenPoset M.carrier κ hκ).P, ZFSet.pair n v ∈ F ∧ v ⊆ t) ∨
        ∀ v ∈ (cohenPoset M.carrier κ hκ).P, ZFSet.pair n v ∈ F →
          ¬∃ r ∈ (cohenPoset M.carrier κ hκ).P, t ⊆ r ∧ v ⊆ r) (by zfdef) fun p hp ↦ by
    have hpP := hG.subset hp
    by_cases h : ∃ v ∈ (cohenPoset M.carrier κ hκ).P, ZFSet.pair n v ∈ F ∧
        ∃ r ∈ (cohenPoset M.carrier κ hκ).P, p ⊆ r ∧ v ⊆ r
    · obtain ⟨v, hv, h3, r, hr, h4, h5⟩ := h
      exact ⟨r, hr, (cohenPoset_le_iff hκ).mpr ⟨hr, hpP, h4⟩, .inl ⟨v, hv, h3, h5⟩⟩
    · exact ⟨p, hpP, (cohenPoset_le_iff hκ).mpr ⟨hpP, hpP, fun _ h ↦ h⟩,
        .inr fun v hv h3 h4 ↦ h ⟨v, hv, h3, h4⟩⟩
  rcases h2 with ⟨v, hv, h3, h4⟩ | h2
  · exact ⟨v, up hG ht hv h4, h3⟩
  · obtain ⟨r, hr, h5, h6⟩ := below hG ht (hg q hq)
    obtain ⟨r', hr', h7, h8⟩ := below hG hr hs
    obtain ⟨v, hvP, hv, r'', hr'', h9, h10⟩ := h1 r' (hG.subset hr') (h6.trans h7) h8
    exact (h2 v hvP hv ⟨r'', hr'', (h5.trans h7).trans h9, h10⟩).elim

/-- **Traces.** If the set described by `N`, with supports in `β`, is contained in the set described
by `F`, with supports in `S`, then some member `s` of the filter with support in `S` forces, with
members of the filter with supports in `S ∩ β`, all members of the first set into the second
one. -/
private theorem exists_good (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) (hF : F ∈ M.carrier)
    (hS : S ∈ M.carrier) (hFS : ∀ n v, ZFSet.pair n v ∈ F → dom (dom v) ⊆ S)
    {N β g : ZFSet.{u}} (hN : N ∈ M.carrier) (hβ : β ∈ M.carrier)
    (hNP : ∀ n v, ZFSet.pair n v ∈ N → v ∈ (cohenPoset M.carrier κ hκ).P ∧ dom (dom v) ⊆ β)
    (hg : ∀ p ∈ G, p ∈ g) (hNF : ∀ n ∈ ZFSet.omega, ∀ w ∈ G, ZFSet.pair n w ∈ N →
      ∃ v ∈ G, ZFSet.pair n v ∈ F) :
    ∃ s ∈ G, dom (dom s) ⊆ S ∧ ∀ n ∈ ZFSet.omega, ∀ w ∈ G, ZFSet.pair n w ∈ N →
      Good (cohenPoset M.carrier κ hκ).P g F (S ∩ β) s n := by
  let P := (cohenPoset M.carrier κ hκ).P
  have hP : P ∈ M.carrier := (cohenPoset M.carrier κ hκ).P_mem
  let D (p : ZFSet.{u}) : Prop := ∃ n ∈ ZFSet.omega, ∃ w ∈ P, ZFSet.pair n w ∈ N ∧ w ⊆ p ∧
    ∀ v ∈ P, ZFSet.pair n v ∈ F → ¬∃ r ∈ P, p ⊆ r ∧ v ⊆ r
  have hD : Definable1 M.carrier D := by
    dsimp only [D]
    zfdef
  have hE : Definable1 M.carrier fun p ↦ D p ∨ ∀ t ∈ P, p ⊆ t → ¬D t := by
    zfdef [hD]
  obtain ⟨p, hp, h1⟩ := meets_of_cofinal hG hE fun p hp ↦ by
    have hpP := hG.subset hp
    by_cases h : ∃ t ∈ P, p ⊆ t ∧ D t
    · obtain ⟨t, ht, h2, h3⟩ := h
      exact ⟨t, ht, (cohenPoset_le_iff hκ).mpr ⟨ht, hpP, h2⟩, .inl h3⟩
    · exact ⟨p, hpP, (cohenPoset_le_iff hκ).mpr ⟨hpP, hpP, fun _ h ↦ h⟩,
        .inr fun t ht h2 h3 ↦ h ⟨t, ht, h2, h3⟩⟩
  have h2 : ∀ t ∈ P, p ⊆ t → ¬D t := by
    refine h1.resolve_left fun ⟨n, hn, w, hw, h2, h3, h4⟩ ↦ ?_
    obtain ⟨v, hv, h5⟩ := hNF n hn w (up hG hp hw h3) h2
    obtain ⟨r, hr, h6, h7⟩ := below hG hp hv
    exact h4 v (hG.subset hv) h5 ⟨r, hG.subset hr, h6, h7⟩
  refine ⟨part p S, part_mem_generic hG hp hS, dom_part, fun n hn w hw hnw ↦ ?_⟩
  obtain ⟨q₀, hq₀, h3, h4⟩ := below hG hw hp
  have hSβ : S ∩ β ∈ M.carrier := inter_mem hS hβ
  refine ⟨part q₀ (S ∩ β), hg _ (part_mem_generic hG hq₀ hSβ), dom_part, fun t ht h5 h6 ↦ ?_⟩
  have hq₀P := hG.subset hq₀
  -- The part of `t` in `S` agrees with `p` and with the part of `q₀` in `β`.
  have hu : p ∪ part q₀ β ⊆ q₀ := fun z hz ↦
    (ZFSet.mem_union.mp hz).elim (fun h ↦ h4 h) fun h ↦ part_subset h
  have huP : p ∪ part q₀ β ∈ P := SplittingCompacta.mem_of_subset hκ hq₀P
    (union_mem (trans hP (hG.subset hp)) (trans hP (part_mem hκ hβ hq₀P))) hu
  obtain ⟨r, hr, h7, h8⟩ := joins_of_agree hκ (part_mem hκ hS ht) huP fun x y y' hy hy' ↦ by
    have hi := fst_mem hy dom_part
    rcases ZFSet.mem_union.mp hy' with h | h
    · exact eq_of_mem hκ ht (part_subset hy) (h6 (mem_part hκ (hG.subset hp) h hi))
    · refine eq_of_mem hκ ht (part_subset hy) (h5 (mem_part hκ hq₀P (part_subset h) fun i n hx ↦
        ZFSet.mem_inter.mpr ⟨hi i n hx, fst_mem h dom_part i n hx⟩))
  have hwr : w ⊆ r := fun z hz ↦ h8 (ZFSet.mem_union.mpr (.inr (by
    obtain ⟨hwP, hwβ⟩ := hNP n w hnw
    obtain ⟨x, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (((mem_cohenPoset_P hκ).mp hwP).2.1 hz)
    exact mem_part hκ hq₀P (h3 hz) (fst_mem hz hwβ))))
  by_contra! h9
  refine h2 r hr (fun z hz ↦ h8 (ZFSet.mem_union.mpr (.inl hz))) ⟨n, hn, w, hG.subset hw, hnw, hwr,
    fun v hv h10 h11 ↦ h9 v hv h10 (joins_of_part hκ ht hv (hFS n v h10) h7 h11)⟩

/-- A set of numbers in the extension is described by a relation of the ground model between numbers
and conditions with a countable support. -/
private theorem exists_relation (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) {x : ZFSet.{u}}
    (hx : x ∈ (M.extend _ hG).carrier) : ∃ F ∈ M.carrier, ∃ S ∈ M.carrier,
      F ⊆ ZFSet.prod ZFSet.omega (cohenPoset M.carrier κ hκ).P ∧
      S ⊆ κ ∧ IsCountableIn M.carrier S ∧ (∀ n v, ZFSet.pair n v ∈ F → dom (dom v) ⊆ S) ∧
      ∀ n ∈ ZFSet.omega, n ∈ x ↔ ∃ v ∈ G, ZFSet.pair n v ∈ F := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := (cohenPoset M.carrier κ hκ).P_mem
  obtain ⟨τ, hτ, hτn, rfl⟩ := hx
  obtain ⟨F, hF, hS, h⟩ := countable_nice_name M hκ hω isCountableIn_omega hτ hτn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hω (antichainsIn_mem _)).mp hF
  obtain ⟨hSM, hSκ, hSc⟩ := (mem_cntSubsetsIn hκ).mp hS
  have hm {n v : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hv : v ∈ apply F n) :
      v ∈ (cohenPoset M.carrier κ hκ).P :=
    ((mem_antichainsIn _).mp (apply_mem_codomain hFf hn)).2.1 hv
  let R := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ A ∈ ran F, ZFSet.pair n A ∈ F ∧
    ∃ v ∈ A, z = ZFSet.pair n v) (ZFSet.prod ZFSet.omega (cohenPoset M.carrier κ hκ).P)
  have hran : ran F ∈ M.carrier := ran_mem hFM
  have hR : R ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hω hP)
  have hRm (n v : ZFSet.{u}) : ZFSet.pair n v ∈ R ↔ n ∈ ZFSet.omega ∧ v ∈ apply F n := by
    constructor
    · intro hz
      obtain ⟨-, m, hm, A, -, hA, w, hw, he⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hm, (apply_eq_of_mem (isFunction_of_isFunc hFf) hA).symm ▸ hw⟩
    · rintro ⟨hn, hv⟩
      have hp := pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hn)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hm hn hv⟩, n, hn, _,
        mem_ran.mpr ⟨n, hp⟩, hp, v, hv, rfl⟩
  refine ⟨R, hR, support F, hSM, ZFSet.sep_subset, hSκ, hSc, fun n v hv ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨hn, hv⟩ := (hRm n v).mp hv
    exact dom_mono fun z hz ↦
      ZFSet.mem_sUnion.mpr ⟨v, (mem_witnesses hFf).mpr ⟨n, hn, hv⟩, hz⟩
  · rw [h n hn G hG]
    exact exists_congr fun v ↦ ⟨fun ⟨h1, h2⟩ ↦ ⟨h2, (hRm n v).mpr ⟨hn, h1⟩⟩,
      fun ⟨h1, h2⟩ ↦ ⟨((hRm n v).mp h2).2, h1⟩⟩

/-- The filter of the extension by the Cohen reals with indices in `β`. -/
private noncomputable def sub (hκ : κ ∈ M.carrier) {β : ZFSet.{u}} (hβ : β ∈ M.carrier)
    (hβκ : β ⊆ κ) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  (SplittingCompacta.inclusion hκ hβ hβκ).preimage G

private theorem mem_sub {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (hβκ : β ⊆ κ)
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) {p : ZFSet.{u}} :
    p ∈ sub hκ hβ hβκ G ↔ p ∈ G ∧ dom (dom p) ⊆ β := by
  constructor
  · rintro ⟨hp, h⟩
    rw [show apply (SplittingCompacta.inclusion hκ hβ hβκ).fn p = p from
      SplittingCompacta.apply_id hp] at h
    exact ⟨h, ((SplittingCompacta.sub_poset hκ hβ hβκ).mp hp).2⟩
  · rintro ⟨h, hp⟩
    have hp := (SplittingCompacta.sub_poset hκ hβ hβκ).mpr ⟨hG.subset h, hp⟩
    exact ⟨hp, by rwa [show apply (SplittingCompacta.inclusion hκ hβ hβκ).fn p = p from
      SplittingCompacta.apply_id hp]⟩

private theorem isGeneric_sub {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (hβκ : β ⊆ κ)
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) :
    IsGeneric (cohenPoset M.carrier β hβ) (sub hκ hβ hβκ G) :=
  (SplittingCompacta.inclusion hκ hβ hβκ).preimage_isGeneric hG

/-- The set `x` of numbers is described by a relation in `E` with supports in `α`. -/
private def Row (E P g α x : ZFSet.{u}) : Prop :=
  ∃ N ∈ E, (∀ n ∈ ZFSet.omega, ∀ v ∈ P, ZFSet.pair n v ∈ N → dom (dom v) ⊆ α) ∧
    ∀ n ∈ ZFSet.omega, n ∈ x ↔ ∃ v ∈ g, ZFSet.pair n v ∈ N

private theorem row_iff {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (hβκ : β ⊆ κ)
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) {x : ZFSet.{u}} (hx : x ⊆ ZFSet.omega) :
    Row (powersetIn M.carrier (ZFSet.prod ZFSet.omega (cohenPoset M.carrier κ hκ).P))
      (cohenPoset M.carrier κ hκ).P (genericSet (cohenPoset M.carrier κ hκ) G) β x ↔
      x ∈ (M.extend _ (isGeneric_sub hβ hβκ hG)).carrier := by
  let Q := cohenPoset M.carrier β hβ
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hE := prod_mem hω (cohenPoset M.carrier κ hκ).P_mem
  have hH := isGeneric_sub hβ hβκ hG
  have hsub := subset_genericExtension Q hH.one_mem
  have hgm {p : ZFSet.{u}} : p ∈ genericSet (cohenPoset M.carrier κ hκ) G ↔ p ∈ G :=
    mem_genericSet hG.subset
  constructor
  · rintro ⟨N, hN, h1, h2⟩
    obtain ⟨hNM, hNs⟩ := (mem_powersetIn hE).mp hN
    have hg : genericSet Q (sub hκ hβ hβκ G) ∈ (M.extend _ hH).carrier :=
      genericSet_mem_genericExtension Q hH.toIsFilter
    have hN' : N ∈ (M.extend _ hH).carrier := hsub hNM
    have he : x = ZFSet.sep (fun n ↦ ∃ v ∈ genericSet Q (sub hκ hβ hβκ G), ZFSet.pair n v ∈ N)
        ZFSet.omega := by
      ext n
      rw [ZFSet.mem_sep]
      constructor
      · intro hn
        obtain ⟨v, hv, h3⟩ := (h2 n (hx hn)).mp hn
        exact ⟨hx hn, v, (mem_genericSet hH.subset).mpr ((mem_sub hβ hβκ hG).mpr ⟨hgm.mp hv,
          h1 n (hx hn) v (hG.subset (hgm.mp hv)) h3⟩), h3⟩
      · rintro ⟨hn, v, hv, h3⟩
        exact (h2 n hn).mpr ⟨v, hgm.mpr ((mem_sub hβ hβκ hG).mp
          ((mem_genericSet hH.subset).mp hv)).1, h3⟩
    rw [he]
    exact sep_mem_of_definable (by zfdef) (hsub hω)
  · intro h
    obtain ⟨F, hF, S, -, h1, -, -, -, h2⟩ := exists_relation hH h
    have h3 {n v : ZFSet.{u}} (h : ZFSet.pair n v ∈ F) :=
      (SplittingCompacta.sub_poset hκ hβ hβκ).mp (ZFSet.pair_mem_prod.mp (h1 h)).2
    refine ⟨F, (mem_powersetIn hE).mpr ⟨hF, fun z hz ↦ ?_⟩, fun n _ v _ h ↦ (h3 h).2,
      fun n hn ↦ (h2 n hn).trans (exists_congr fun v ↦ ?_)⟩
    · obtain ⟨n, hn, v, -, rfl⟩ := ZFSet.mem_prod.mp (h1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, (h3 hz).1⟩
    · rw [hgm, mem_sub hβ hβκ hG]
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, (h3 h.2).2⟩, h.2⟩⟩

private theorem extend_sub {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (hβκ : β ⊆ κ)
    (hG : IsGeneric (cohenPoset M.carrier κ hκ) G) :
    (M.extend _ (isGeneric_sub hβ hβκ hG)).carrier ⊆ (M.extend _ hG).carrier :=
  (SplittingCompacta.inclusion hκ hβ hβκ).genericExtension_subset G

end Generic

/-- Under the continuum hypothesis the extension by `ℵ₁` Cohen reals has `ℵ₁` reals. -/
private theorem reals_small {M : CTM.{u}} (hCH : CHIn M.carrier) {β : ZFSet.{u}}
    (hβ : β ∈ M.carrier) (hβ1 : HasInjectionIn M.carrier β (aleph1In M.carrier))
    {H : Set ZFSet.{u}} (hH : IsGeneric (cohenPoset M.carrier β hβ) H) :
    HasInjectionIn (M.extend _ hH).carrier (powersetIn (M.extend _ hH).carrier ZFSet.omega)
      (aleph1In M.carrier) := by
  let P := cohenPoset M.carrier β hβ
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 := aleph1In_mem (M := M.carrier)
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hβ
  have hsub : M.carrier ⊆ (M.extend P hH).carrier := subset_genericExtension P hH.one_mem
  have hP := hasInjectionIn_trans P.P_mem (cohenPoset M.carrier _ h1).P_mem h1
    (hasInjectionIn_cohenPoset_of_hasInjectionIn hβ h1 hβ1)
    (hasInjectionIn_cohenPoset_card h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  have hA := antichainsIn_mem P
  have hF := hasInjectionIn_funsIn_omega_alephNat_of_ch hCH 0
  have hA1 := hasInjectionIn_antichains_of_countable_power h1 isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1) hF P hccc hP
  have hFA := funsIn_mem hω hA
  have h := hasInjectionIn_trans hFA (funsIn_mem hω h1) h1
    (hasInjectionIn_funsIn_of_codomain hω hA h1 hA1) hF
  exact hasInjectionIn_trans (powersetIn_mem omega_mem) (hsub hFA) (hsub h1)
    (ccc_powersetIn_injects_funsIn_antichains M P hH hω) (h.in_larger_model hsub)

/-- A countable set of ordinals has only countably many initial segments. -/
private theorem isCountableIn_segments {V : Set ZFSet.{u}} [TransitiveModel V] {κ α S : ZFSet.{u}}
    (hκ : κ ∈ V) (hκo : ZFSet.IsOrdinal κ) (hα : α ∈ V) (hακ : α ⊆ κ) (hS : S ∈ V) (hSκ : S ⊆ κ)
    (hSc : IsCountableIn V S) :
    IsCountableIn V (ZFSet.sep (fun T ↦ ∃ β ∈ α, ∀ i ∈ S, i ∈ T ↔ i ∈ β) (powersetIn V S)) := by
  have hp := powersetIn_mem hS
  refine CccPrecaliber.isCountableIn_of_injective (B := insert κ S)
    (R := fun γ T ↦ ∀ i ∈ S, i ∈ T ↔ i ∈ γ)
    (sep_mem_of_definable (by zfdef) hp) (insert_mem hκ hS) (isCountableIn_insert hκ hS hSc)
    (by zfdef) (fun T hT ↦ ?_) fun γ _ T hT T' hT' h h' ↦ ?_
  · obtain ⟨-, β, hβ, h⟩ := ZFSet.mem_sep.mp hT
    have hβo := hκo.mem (hακ hβ)
    by_cases hne : ∃ γ ∈ S, γ ∉ β
    · -- The least member of `S` which is not below `β` determines the segment.
      obtain ⟨γ, ⟨hγ, hγβ⟩, hmin⟩ := ZFSet.mem_wf.has_min {γ | γ ∈ S ∧ γ ∉ β} hne
      refine ⟨γ, ZFSet.mem_insert_of_mem _ hγ, fun i hi ↦ (h i hi).trans ⟨fun hiβ ↦ ?_,
        fun hiγ ↦ not_not.mp fun hn ↦ hmin i ⟨hi, hn⟩ hiγ⟩⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous (hκo.mem (hSκ hi)) (hκo.mem (hSκ hγ)) with
        h1 | h1 | h1
      · exact h1
      · exact (hγβ (h1 ▸ hiβ)).elim
      · exact (hγβ (hβo.isTransitive _ hiβ h1)).elim
    · push Not at hne
      exact ⟨κ, ZFSet.mem_insert _ _, fun i hi ↦ (h i hi).trans
        (iff_of_true (hne i hi) (hSκ hi))⟩
  · have hTS := ((mem_powersetIn hS).mp (ZFSet.mem_sep.mp hT).1).2
    have hTS' := ((mem_powersetIn hS).mp (ZFSet.mem_sep.mp hT').1).2
    ext i
    exact ⟨fun hi ↦ (h' i (hTS hi)).mpr ((h i (hTS hi)).mp hi),
      fun hi ↦ (h i (hTS' hi)).mpr ((h' i (hTS' hi)).mp hi)⟩

end CohenFiltration

open CohenFiltration in
/-- **The filtration of a Cohen extension.** If `ℵ₂` Cohen reals are added to a model of the
continuum hypothesis, then in the extension the subsets of `ω` have a filtration of length `ω₂` with
countable traces. -/
theorem tracedFiltrationIn_cohenAleph2 {M : CTM.{u}} (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenAleph2 M) G) : TracedFiltrationIn (M.extend _ hG).carrier := by
  let P := cohenAleph2 M
  let V := (M.extend P hG).carrier
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have hκo : ZFSet.IsOrdinal κ := isOrdinal_aleph2In
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκ
  have hsub : M.carrier ⊆ V := subset_genericExtension P hG.one_mem
  have h1 : aleph1In V = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have h2 : aleph2In V = κ := ccc_aleph2In_eq M P hccc hG
  let g := genericSet P G
  have hg : g ∈ V := genericSet_mem_genericExtension P hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ g ↔ p ∈ G := mem_genericSet hG.subset
  have hωP := prod_mem hω P.P_mem
  let E := powersetIn M.carrier (ZFSet.prod ZFSet.omega P.P)
  have hEV : E ∈ V := hsub (powersetIn_mem hωP)
  have hPV : P.P ∈ V := hsub P.P_mem
  have hκV : κ ∈ V := hsub hκ
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  let R := powersetIn V ZFSet.omega
  have hR : R ∈ V := powersetIn_mem hωV
  have hβM {β : ZFSet.{u}} (hβ : β ∈ κ) : β ∈ M.carrier := trans hκ hβ
  have hβκ {β : ZFSet.{u}} (hβ : β ∈ κ) : β ⊆ κ := hκo.isTransitive _ hβ
  let A := ZFSet.sep (fun z ↦ ∃ α ∈ κ, ∃ x ∈ R, z = ZFSet.pair α x ∧ ∃ N ∈ E,
    (∀ n ∈ ZFSet.omega, ∀ v ∈ P.P, ZFSet.pair n v ∈ N → dom (dom v) ⊆ α) ∧
      ∀ n ∈ ZFSet.omega, n ∈ x ↔ ∃ v ∈ g, ZFSet.pair n v ∈ N) (ZFSet.prod κ R)
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hκV hR)
  have hAm {α x : ZFSet.{u}} (hα : α ∈ κ) (hx : x ∈ R) :
      ZFSet.pair α x ∈ A ↔ Row E P.P g α x := by
    constructor
    · intro h
      obtain ⟨-, α', -, x', -, he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hx⟩, α, hα, x, hx, rfl, h⟩
  have hAe {α x : ZFSet.{u}} (hα : α ∈ κ) (hx : x ∈ R) : ZFSet.pair α x ∈ A ↔
      x ∈ (M.extend _ (isGeneric_sub (hβM hα) (hβκ hα) hG)).carrier :=
    (hAm hα hx).trans (row_iff (hβM hα) (hβκ hα) hG ((mem_powersetIn hωV).mp hx).2)
  change TracedFiltrationIn V
  unfold TracedFiltrationIn
  rw [h1, h2]
  refine ⟨A, hA, ⟨fun β hβ α hα x hx h ↦ ?_, fun x hx ↦ ?_⟩, fun α hα ↦ ?_, fun α hα x hx ↦ ?_⟩
  · have hακ := hβκ hβ hα
    obtain ⟨N, hN, h3, h4⟩ := (hAm hακ hx).mp h
    exact (hAm hβ hx).mpr ⟨N, hN, fun n hn v hv hnv ↦
      (h3 n hn v hv hnv).trans ((hκo.mem hβ).isTransitive _ hα), h4⟩
  · obtain ⟨F, hF, S, hS, hFP, hSκ, hSc, hFS, h⟩ :=
      exists_relation hG ((mem_powersetIn hωV).mp hx).1
    obtain ⟨β, hβ, hSβ⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hS hSκ
      (hasInjectionIn_trans hS hω aleph1In_mem hSc
        (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))
    refine ⟨β, hβ, (hAm hβ hx).mpr ⟨F, (mem_powersetIn hωP).mpr ⟨hF, hFP⟩,
      fun n _ v _ hv ↦ (hFS n v hv).trans hSβ, fun n hn ↦ (h n hn).trans ?_⟩⟩
    simp only [hgm]
  · have hH := isGeneric_sub (hβM hα) (hβκ hα) hG
    have hVs := extend_sub (hβM hα) (hβκ hα) hG
    have hωH : ZFSet.omega.{u} ∈ (M.extend _ hH).carrier := omega_mem
    refine ⟨powersetIn (M.extend _ hH).carrier ZFSet.omega, hVs (powersetIn_mem hωH),
      (reals_small hCH (hβM hα) (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hα)
        hH).in_larger_model hVs, fun x hx ↦ ?_⟩
    rw [hAe hα hx, mem_powersetIn hωH, and_iff_left ((mem_powersetIn hωV).mp hx).2]
  · obtain ⟨F, hF, S, hS, hFP, hSκ, hSc, hFS, h⟩ :=
      exists_relation hG ((mem_powersetIn hωV).mp hx).1
    have hFV := hsub hF
    have hSV := hsub hS
    have hαV := hsub (hβM hα)
    -- The countable sets of indices.
    let T := ZFSet.sep (fun T ↦ ∃ β ∈ α, ∀ i ∈ S, i ∈ T ↔ i ∈ β) (powersetIn V S)
    have hpS := powersetIn_mem hSV
    have hT : T ∈ V := sep_mem_of_definable (by zfdef) hpS
    have hTc : IsCountableIn V T := isCountableIn_segments hκV hκo hαV (hβκ hα) hSV hSκ
      (hSc.in_larger_model hsub)
    let Q := cohenPoset M.carrier S hS
    have hQV : Q.P ∈ V := hsub Q.P_mem
    have hQc : IsCountableIn V Q.P :=
      HasInjectionIn.in_larger_model (isCountableIn_cohenPoset_of_isCountableIn hS hSc) hsub
    have hQm {p : ZFSet.{u}} : p ∈ Q.P ↔ p ∈ P.P ∧ dom (dom p) ⊆ S :=
      SplittingCompacta.sub_poset hκ hS hSκ
    let D (z y : ZFSet.{u}) : Prop := ∃ T' ∈ T, ∃ s ∈ Q.P, z = ZFSet.pair T' s ∧ s ∈ g ∧
      ∀ n ∈ ZFSet.omega, n ∈ y ↔ Good P.P g F T' s n
    have hGood : Definable3 V fun a b c ↦ Good P.P g F a b c := by
      dsimp only [Good, Joins]
      zfdef
    have hD : Definable2 V D := by
      dsimp only [D]
      zfdef [hGood]
    let C := ZFSet.sep (fun y ↦ ∃ z ∈ ZFSet.prod T Q.P, D z y) R
    have hTQ : ZFSet.prod T Q.P ∈ V := prod_mem hT hQV
    have hC : C ∈ V := sep_mem_of_definable (by zfdef [hD]) hR
    refine ⟨C, hC, ?_, fun c hc ↦ ?_, fun β hβ a ha hβa hax ↦ ?_⟩
    · refine CccPrecaliber.isCountableIn_of_injective hC hTQ (isCountableIn_prod hT hQV hTc hQc) hD
        (fun y hy ↦ (ZFSet.mem_sep.mp hy).2) ?_
      rintro z - y hy y' hy' ⟨T', -, s, -, rfl, -, h3⟩ ⟨T'', -, s', -, he, -, h4⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hyω := ((mem_powersetIn hωV).mp (ZFSet.mem_sep.mp hy).1).2
      have hyω' := ((mem_powersetIn hωV).mp (ZFSet.mem_sep.mp hy').1).2
      ext n
      exact ⟨fun hn ↦ (h4 n (hyω hn)).mpr ((h3 n (hyω hn)).mp hn),
        fun hn ↦ (h3 n (hyω' hn)).mpr ((h4 n (hyω' hn)).mp hn)⟩
    · obtain ⟨hcR, _, -, T', hT', s, hs, -, hsg, hcs⟩ := ZFSet.mem_sep.mp hc
      have hcω := ((mem_powersetIn hωV).mp hcR).2
      refine ⟨hcR, fun n hn ↦ ?_, ?_⟩
      · obtain ⟨v, hv, hnv⟩ := mem_of_good hG hF (fun p hp ↦ hgm.mp hp) (hgm.mp hsg)
          (trans hω (hcω hn)) ((hcs n (hcω hn)).mp hn)
        exact (h n (hcω hn)).mpr ⟨v, hv, hnv⟩
      · obtain ⟨hT'S, β, hβ, hT'β⟩ := ZFSet.mem_sep.mp hT'
        have hβκ' := hβκ hα hβ
        refine ⟨β, hβ, (hAe hβκ' hcR).mpr ?_⟩
        have hH := isGeneric_sub (hβM hβκ') (hβκ hβκ') hG
        have hsH := subset_genericExtension _ hH.one_mem
        have hT's := ((mem_powersetIn hSV).mp hT'S).2
        have he : T' = S ∩ β := by
          ext i
          rw [ZFSet.mem_inter]
          exact ⟨fun hi ↦ ⟨hT's hi, (hT'β i (hT's hi)).mp hi⟩, fun hi ↦ (hT'β i hi.1).mpr hi.2⟩
        have hT'M : T' ∈ (M.extend _ hH).carrier := hsH (he ▸ inter_mem hS (hβM hβκ'))
        have hg' : genericSet _ (sub hκ (hβM hβκ') (hβκ hβκ') G) ∈ (M.extend _ hH).carrier :=
          genericSet_mem_genericExtension _ hH.toIsFilter
        have hcG : c = ZFSet.sep (fun n ↦ Good P.P
            (genericSet (cohenPoset M.carrier β (hβM hβκ')) (sub hκ (hβM hβκ') (hβκ hβκ') G))
            F T' s n) ZFSet.omega := by
          ext n
          rw [ZFSet.mem_sep]
          have h5 : Good P.P g F T' s n ↔ Good P.P (genericSet
              (cohenPoset M.carrier β (hβM hβκ')) (sub hκ (hβM hβκ') (hβκ hβκ') G)) F T' s n := by
            refine exists_congr fun q ↦ ?_
            rw [mem_genericSet hH.subset, mem_sub _ _ hG, hgm]
            refine ⟨fun ⟨h5, h6, h7⟩ ↦ ⟨⟨h5, h6.trans ?_⟩, h6, h7⟩,
              fun ⟨h5, h6, h7⟩ ↦ ⟨h5.1, h6, h7⟩⟩
            rw [he]
            exact fun i hi ↦ (ZFSet.mem_inter.mp hi).2
          rw [← h5]
          exact ⟨fun hn ↦ ⟨hcω hn, (hcs n (hcω hn)).mp hn⟩, fun hn ↦ (hcs n hn.1).mpr hn.2⟩
        have hPH : P.P ∈ (M.extend _ hH).carrier := hsH P.P_mem
        have hFH : F ∈ (M.extend _ hH).carrier := hsH hF
        have hsH' : s ∈ (M.extend _ hH).carrier := hsH (trans Q.P_mem hs)
        have hGood' : Definable1 (M.extend _ hH).carrier fun n ↦ Good P.P (genericSet
            (cohenPoset M.carrier β (hβM hβκ')) (sub hκ (hβM hβκ') (hβκ hβκ') G)) F T' s n := by
          dsimp only [Good, Joins]
          zfdef
        rw [hcG]
        exact sep_mem_of_definable hGood' (hsH hω)
    · have hβκ' := hβκ hα hβ
      obtain ⟨N, hN, h3, h4⟩ := (hAm hβκ' ha).mp hβa
      obtain ⟨hNM, hNs⟩ := (mem_powersetIn hωP).mp hN
      obtain ⟨-, haω⟩ := (mem_powersetIn hωV).mp ha
      have hNP (n v : ZFSet.{u}) (hv : ZFSet.pair n v ∈ N) : v ∈ P.P ∧ dom (dom v) ⊆ β := by
        obtain ⟨hn, hvP⟩ := ZFSet.pair_mem_prod.mp (hNs hv)
        exact ⟨hvP, h3 n hn v hvP hv⟩
      obtain ⟨s, hs, hsS, h5⟩ := exists_good hG hF hS hFS hNM (hβM hβκ') hNP
        (g := g) (fun p hp ↦ hgm.mpr hp) fun n hn w hw hnw ↦
          (h n hn).mp (hax ((h4 n hn).mpr ⟨w, hgm.mpr hw, hnw⟩))
      have hSβ : S ∩ β ∈ M.carrier := inter_mem hS (hβM hβκ')
      have hSβV := hsub hSβ
      have hsV : s ∈ V := hsub (trans P.P_mem (hG.subset hs))
      let c := ZFSet.sep (fun n ↦ Good P.P g F (S ∩ β) s n) ZFSet.omega
      have hc : c ∈ V := sep_mem_of_definable (by zfdef [hGood]) hωV
      have hT' : S ∩ β ∈ T := ZFSet.mem_sep.mpr ⟨(mem_powersetIn hSV).mpr ⟨hSβV,
        fun i hi ↦ (ZFSet.mem_inter.mp hi).1⟩, β, hβ, fun i hi ↦
          ZFSet.mem_inter.trans (and_iff_right hi)⟩
      have hsQ : s ∈ Q.P := hQm.mpr ⟨hG.subset hs, hsS⟩
      refine ⟨c, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hωV).mpr ⟨hc, ZFSet.sep_subset⟩, _,
        ZFSet.pair_mem_prod.mpr ⟨hT', hsQ⟩, _, hT', s, hsQ, rfl, hgm.mpr hs, fun n hn ↦
          ZFSet.mem_sep.trans (and_iff_right hn)⟩, fun n hn ↦ ?_⟩
      obtain ⟨w, hw, hnw⟩ := (h4 n (haω hn)).mp hn
      exact ZFSet.mem_sep.mpr ⟨haω hn, h5 n (haω hn) w (hgm.mp hw) hnw⟩

/-- The statement passes to extensions with the same reals, the same `ω₁` and the same `ω₂`. -/
theorem SameReals.tracedFiltrationIn {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
    (h : SameReals V N) (h2 : aleph2In N = aleph2In V) (hV : TracedFiltrationIn V) :
    TracedFiltrationIn N := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hp : powersetIn N ZFSet.omega = powersetIn V ZFSet.omega := by
    ext x
    rw [mem_powersetIn omega_mem, mem_powersetIn hω]
    exact ⟨fun hx ↦ ⟨h.mem_of_subset hx.1 hx.2, hx.2⟩, fun hx ↦ ⟨h.subset hx.1, hx.2⟩⟩
  obtain ⟨A, hA, h3, h4, h5⟩ := hV
  unfold TracedFiltrationIn
  rw [hp, h2, h.aleph1]
  refine ⟨A, h.subset hA, h3, fun α hα ↦ ?_, fun α hα x hx ↦ ?_⟩
  · obtain ⟨R, hR, hi, h6⟩ := h4 α hα
    exact ⟨R, h.subset hR, hi.in_larger_model h.subset, h6⟩
  · obtain ⟨C, hC, hi, h6⟩ := h5 α hα x hx
    exact ⟨C, h.subset hC, hi.in_larger_model h.subset, h6⟩

end TopologyByExample.Forcing
