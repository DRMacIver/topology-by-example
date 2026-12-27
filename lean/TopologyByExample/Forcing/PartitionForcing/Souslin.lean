/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Souslin trees and finitely decisive posets

A dense upward closed subset of a Souslin tree contains all nodes above some countable level, and
this property characterises Souslin trees. We describe such subsets in generic extensions by
relations of the ground model, and show that a Souslin tree is still Souslin after forcing with
a finitely decisive poset, or with a countable support iteration of such posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit PPointLimit.Setup

/-- A relation between conditions and nodes of `T`, naming a dense upward closed set. -/
structure Marks {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (p T E : ZFSet.{u}) :
    Prop where
  mem : E ∈ V
  sub : ∀ s x, ZFSet.pair s x ∈ E → s ∈ Q.P ∧ x ∈ T
  down : ∀ s t x, ZFSet.pair s x ∈ E → Q.Le t s → ZFSet.pair t x ∈ E
  up : ∀ s x, ∀ y ∈ T, ZFSet.pair s x ∈ E → x ⊆ y → ZFSet.pair s y ∈ E
  dense : ∀ s, Q.Le s p → ∀ x ∈ T, ∃ t, Q.Le t s ∧ ∃ y ∈ T, x ⊆ y ∧ ZFSet.pair t y ∈ E

/-- Marks which are dense below a condition can be extended to marks which are dense everywhere,
without new marks below the condition. -/
theorem Marks.exists_extend {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {p S E : ZFSet.{u}} (hE : Marks Q p S E) (hS : S ∈ V) : ∃ E', (∀ p', Marks Q p' S E') ∧
      ∀ s x, Q.Le s p → ZFSet.pair s x ∈ E' → ZFSet.pair s x ∈ E := by
  have hP := Q.P_mem
  have hle := definable_le Q
  have hEV := hE.mem
  by_cases hp : p ∈ Q.P
  swap
  · have hsub (s x) (h : ZFSet.pair s x ∈ ZFSet.prod Q.P S) := ZFSet.pair_mem_prod.mp h
    exact ⟨ZFSet.prod Q.P S, fun p' ↦ ⟨prod_mem hP hS, hsub,
      fun s t x h hts ↦ ZFSet.pair_mem_prod.mpr ⟨hts.mem_left, (hsub _ _ h).2⟩,
      fun s x y hy h _ ↦ ZFSet.pair_mem_prod.mpr ⟨(hsub _ _ h).1, hy⟩,
      fun s hs x hx ↦ ⟨s, .refl hs.mem_left, x, hx, fun _ h ↦ h,
        ZFSet.pair_mem_prod.mpr ⟨hs.mem_left, hx⟩⟩⟩, fun s x h _ ↦ (hp h.mem_right).elim⟩
  have hpV := trans hP hp
  let E' := ZFSet.pairSep (fun s x ↦ ZFSet.pair s x ∈ E ∨ ∀ r ∈ Q.P, Q.Le r s → ¬Q.Le r p) Q.P S
  have hE' : E' ∈ V := pairSep_mem (by zfdef [hle]) hP hS
  have hi {s x} : ZFSet.pair s x ∈ E' ↔ s ∈ Q.P ∧ x ∈ S ∧
      (ZFSet.pair s x ∈ E ∨ ∀ r ∈ Q.P, Q.Le r s → ¬Q.Le r p) := by
    constructor
    · intro h
      obtain ⟨_, hs, _, hx, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hs, hx, h⟩
    · rintro ⟨hs, hx, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hs, _, hx, rfl, h⟩
  refine ⟨E', fun p' ↦ ⟨hE', fun s x h ↦ ⟨(hi.mp h).1, (hi.mp h).2.1⟩, fun s t x h hts ↦ ?_,
    fun s x y hy h hxy ↦ ?_, fun s hs x hx ↦ ?_⟩, fun s x hsp h ↦ ?_⟩
  · obtain ⟨-, hx, h⟩ := hi.mp h
    exact hi.mpr ⟨hts.mem_left, hx, h.imp (fun h ↦ hE.down _ _ _ h hts)
      fun h r hr hrt ↦ h r hr (hrt.trans hts)⟩
  · obtain ⟨hs, -, h⟩ := hi.mp h
    exact hi.mpr ⟨hs, hy, h.imp_left fun h ↦ hE.up _ _ _ hy h hxy⟩
  · by_cases h : ∃ r ∈ Q.P, Q.Le r s ∧ Q.Le r p
    · obtain ⟨r, -, hrs, hrp⟩ := h
      obtain ⟨t, htr, y, hy, hxy, h⟩ := hE.dense r hrp x hx
      exact ⟨t, htr.trans hrs, y, hy, hxy, hi.mpr ⟨htr.mem_left, hy, .inl h⟩⟩
    · push Not at h
      exact ⟨s, .refl hs.mem_left, x, hx, fun _ h ↦ h, hi.mpr ⟨hs.mem_left, hx, .inr h⟩⟩
  · exact (hi.mp h).2.2.resolve_right fun h ↦ h s hsp.mem_left (.refl hsp.mem_left) hsp

/-- All nodes above level `γ` belong to the set named by `E`, as forced by `q`. -/
def Bounded {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (T E q γ : ZFSet.{u}) :
    Prop :=
  ∀ x ∈ T, γ ⊆ dom x → ∀ s, Q.Le s q → ∃ t, Q.Le t s ∧ ZFSet.pair t x ∈ E

/-- The restriction of a node to an earlier level is a node. -/
theorem exists_restriction {V : Set ZFSet.{u}} [TransitiveModel V] {T a γ : ZFSet.{u}}
    (hT : IsBinarySouslinTreeIn V T) (ha : a ∈ T) (hγ : γ ∈ dom a) :
    ∃ b ∈ T, b ⊆ a ∧ dom b = γ := by
  refine ⟨_, hT.2.2.1 a ha γ hγ, ZFSet.sep_subset, ZFSet.ext fun x ↦ ?_⟩
  obtain ⟨α, hα, hf⟩ := hT.1 a ha
  have hd := dom_eq_of_isFunc hf
  rw [mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨-, δ, hδ, b, -, he⟩ := ZFSet.mem_sep.mp hy
    exact (ZFSet.pair_inj.mp he).1 ▸ hδ
  · intro hx
    have hγα : γ ∈ α := hd ▸ hγ
    have hxα : x ∈ α := ((isOrdinal_aleph1In (M := V)).mem hα).isTransitive _ hγα hx
    obtain ⟨y, hy, -⟩ := hf.2 x hxα
    exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, x, hx, y, (ZFSet.pair_mem_prod.mp (hf.1 hy)).2, rfl⟩⟩

/-- If every node above level `γ` is above a member of an antichain, or below none, then the
antichain has no members above level `γ`. -/
private theorem low_antichain {V : Set ZFSet.{u}} [TransitiveModel V] {T A a γ : ZFSet.{u}}
    (hT : IsBinarySouslinTreeIn V T) (hA : A ⊆ T)
    (hanti : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t)
    (h : ∀ x ∈ T, γ ⊆ dom x → (∃ a ∈ A, a ⊆ x) ∨ ∀ y ∈ T, x ⊆ y → y ∉ A)
    (ha : a ∈ A) (hγ : γ ∈ dom a) : False := by
  obtain ⟨b, hb, hba, hd⟩ := exists_restriction hT (hA ha) hγ
  rcases h b hb (hd ▸ fun _ h ↦ h) with ⟨a', ha', hab⟩ | h
  · by_cases he : a' = a
    · subst he
      obtain ⟨y, hy⟩ := mem_dom.mp hγ
      have := mem_dom.mpr ⟨y, hab hy⟩
      rw [hd] at this
      exact ZFSet.mem_irrefl γ this
    · exact hanti a' ha' a ha he fun _ hz ↦ hba (hab hz)
  · exact h a (hA ha) hba ha

/-- A Souslin tree remains Souslin if every named dense upward closed set can be forced to contain
all nodes above some countable level. -/
theorem souslin_of_bounded (M : CTM.{u}) {Q : ForcingPoset M.carrier} {T : ZFSet.{u}}
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T)
    (h1 : aleph1In (M.extend Q hG).carrier = aleph1In M.carrier)
    (h : ∀ p E, Marks Q p T E → p ∈ Q.P →
      ∃ q, Q.Le q p ∧ ∃ γ ∈ aleph1In M.carrier, Bounded Q T E q γ) :
    IsBinarySouslinTreeIn (M.extend Q hG).carrier T := by
  let W := (M.extend Q hG).carrier
  have hVW : M.carrier ⊆ W := subset_genericExtension Q hG.one_mem
  have hTW : T ∈ W := hVW hT
  refine ⟨h1.symm ▸ hTS.1, hTS.2.1, hTS.2.2.1, hTS.2.2.2.1, h1.symm ▸ hTS.2.2.2.2.1, ?_⟩
  intro A hA hAT hanti
  let D := ZFSet.sep (fun x ↦ (∃ a ∈ A, a ⊆ x) ∨ ∀ y ∈ T, x ⊆ y → y ∉ A) T
  have hD : D ∈ W := sep_mem_of_definable (by zfdef) hTW
  have hDi {x} : x ∈ D ↔ x ∈ T ∧ ((∃ a ∈ A, a ⊆ x) ∨ ∀ y ∈ T, x ⊆ y → y ∉ A) := ZFSet.mem_sep
  have hDup {x y} (hx : x ∈ D) (hy : y ∈ T) (hxy : x ⊆ y) : y ∈ D := by
    rcases (hDi.mp hx).2 with ⟨a, ha, hax⟩ | h
    · exact hDi.mpr ⟨hy, .inl ⟨a, ha, fun _ hz ↦ hxy (hax hz)⟩⟩
    · exact hDi.mpr ⟨hy, .inr fun z hz hyz ↦ h z hz fun _ hw ↦ hyz (hxy hw)⟩
  have hDd {x} (hx : x ∈ T) : ∃ y ∈ D, x ⊆ y := by
    by_cases h : ∃ y ∈ T, x ⊆ y ∧ y ∈ A
    · obtain ⟨y, hy, hxy, hyA⟩ := h
      exact ⟨y, hDi.mpr ⟨hy, .inl ⟨y, hyA, fun _ h ↦ h⟩⟩, hxy⟩
    · push Not at h
      exact ⟨x, hDi.mpr ⟨hx, .inr h⟩, fun _ h ↦ h⟩
  obtain ⟨E₀, hE₀, hdown, hEi⟩ := exists_decisions M Q hG hD hT
  have hP := Q.P_mem
  let E := ZFSet.pairSep (fun s x ↦ ∃ a ∈ T, a ⊆ x ∧ ZFSet.pair s a ∈ E₀) Q.P T
  have hE : E ∈ M.carrier := pairSep_mem (by zfdef) hP hT
  have hi {s x} : ZFSet.pair s x ∈ E ↔ s ∈ Q.P ∧ x ∈ T ∧ ∃ a ∈ T, a ⊆ x ∧ ZFSet.pair s a ∈ E₀ := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  have hsound {s x} (hs : s ∈ G) (hx : ZFSet.pair s x ∈ E) : x ∈ D := by
    obtain ⟨-, hx, a, ha, hax, h⟩ := hi.mp hx
    exact hDup ((hEi a ha).mpr ⟨s, hs, h⟩) hx hax
  have hEd s t x (h : ZFSet.pair s x ∈ E) (hts : Q.Le t s) : ZFSet.pair t x ∈ E := by
    obtain ⟨-, hx, a, ha, hax, h⟩ := hi.mp h
    exact hi.mpr ⟨hts.mem_left, hx, a, ha, hax, hdown _ _ _ hts h⟩
  obtain ⟨p, hp, -, hd⟩ := simultaneous_dense hG hG.one_mem hT
    (R := fun x t ↦ ∃ y ∈ T, x ⊆ y ∧ ZFSet.pair t y ∈ E) (by zfdef)
    (fun x _ t ⟨y, hy, hxy, h⟩ s hs ↦ ⟨y, hy, hxy, hEd _ _ _ h hs⟩) (fun x hx ↦ by
      obtain ⟨y, hy, hxy⟩ := hDd hx
      have hyT := (hDi.mp hy).1
      obtain ⟨t, ht, h⟩ := (hEi y hyT).mp hy
      exact ⟨t, ht, y, hyT, hxy, hi.mpr ⟨hG.subset ht, hyT, y, hyT, fun _ h ↦ h, h⟩⟩)
  have hM : Marks Q p T E := ⟨hE, fun s x h ↦ ⟨(hi.mp h).1, (hi.mp h).2.1⟩, hEd,
    fun s x y hy h hxy ↦ by
      obtain ⟨hs, -, a, ha, hax, h⟩ := hi.mp h
      exact hi.mpr ⟨hs, hy, a, ha, fun _ hz ↦ hxy (hax hz), h⟩,
    fun s hs x hx ↦ hd x hx s hs⟩
  have hle := definable_le Q
  have h1M := aleph1In_mem (M := M.carrier)
  obtain ⟨q, hq, ⟨γ, hγ, hb⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ γ ∈ aleph1In M.carrier, ∀ x ∈ T, γ ⊆ dom x → ∀ s ∈ Q.P, Q.Le s q →
      ∃ t ∈ Q.P, Q.Le t s ∧ ZFSet.pair t x ∈ E) (by zfdef [hle]) (fun v hv hvp ↦ by
      obtain ⟨q, hq, γ, hγ, hb⟩ := h v E
        { hM with dense := fun s hs ↦ hM.dense s (hs.trans hvp) } hv
      refine ⟨q, hq.mem_left, hq, γ, hγ, fun x hx hγx s _ hs ↦ ?_⟩
      obtain ⟨t, ht, h⟩ := hb x hx hγx s hs
      exact ⟨t, ht.mem_left, ht, h⟩)
  have hγM : γ ∈ M.carrier := trans h1M hγ
  have hall {x} (hx : x ∈ T) (hγx : γ ⊆ dom x) : x ∈ D := by
    have hxM : x ∈ M.carrier := trans hT hx
    obtain ⟨t, ht, h, -⟩ := hG.meets_definable_denseBelow hq
      (Q := fun t ↦ ZFSet.pair t x ∈ E) (by zfdef) (fun v hv hvq ↦ by
        obtain ⟨t, ht, htv, h⟩ := hb x hx hγx v hv hvq
        exact ⟨t, ht, htv, h⟩)
    exact hsound ht h
  have hB := isCountableIn_treeBelow hT hTS
    (isLimitOrdinal_aleph1In.2.2 γ hγ)
  have hBM : ZFSet.sep (fun t ↦ dom t ∈ insert γ γ) T ∈ M.carrier :=
    sep_mem_of_definable (by zfdef) hT
  refine isCountableIn_of_subset hA (hVW hBM) (fun a ha ↦ ?_) ⟨hB.choose, hVW hB.choose_spec.1,
    hB.choose_spec.2⟩
  have haT := hAT ha
  refine ZFSet.mem_sep.mpr ⟨haT, ?_⟩
  obtain ⟨α, hα, hfun⟩ := hTS.1 a haT
  have hda := dom_eq_of_isFunc hfun
  have ho1 := isOrdinal_aleph1In (M := M.carrier)
  rcases (ho1.mem hα).mem_trichotomous (ho1.mem (isLimitOrdinal_aleph1In.2.2 γ hγ)) with h | h | h
  · exact hda ▸ h
  · exfalso
    have hγa : γ ∈ dom a := by rw [hda, h]; exact ZFSet.mem_insert γ γ
    exact low_antichain hTS hAT hanti (fun x hx h ↦ (hDi.mp (hall hx h)).2) ha hγa
  · exfalso
    have hγa : γ ∈ dom a := by
      rw [hda]; exact (ho1.mem hα).isTransitive _ h (ZFSet.mem_insert γ γ)
    exact low_antichain hTS hAT hanti (fun x hx h ↦ (hDi.mp (hall hx h)).2) ha hγa

end TopologyByExample.Forcing.PartitionForcing
