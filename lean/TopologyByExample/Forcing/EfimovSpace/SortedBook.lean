/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Book
public import TopologyByExample.Forcing.IndependentSplitting.StageBook
public import TopologyByExample.Forcing.MixedIteration.Reserve
public import TopologyByExample.Forcing.Sorted.Witness
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# A mixed iteration for refined splitting

At limits we add a fresh block of Cohen reals. At successor stages we follow a
given rule for every name. If `s` holds we also use every name for a slim sorted
order. Both requirements are cofinal. The main choices of rule are the avoiding
orders and the slim sorted orders themselves.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Sorted IndependentSplitting

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {α F : ZFSet.{u}} {s : Bool}

/-- Use the avoiding poset for the relation named by the listed name. -/
def avoiding (S : Setup M) : Book.Rule M := fun B F₀ F _ hα ↦
  Avoid.AlwaysCopy M B.mem B.func S.fam F₀ F hα

/-- The name at the given stage always represents a slim sorted order. -/
def Sorts (B : Book M) (hα : α ∈ aleph2In M.carrier) : Prop :=
  FSBook.Always M B.mem B.func (SomeSet WithSort) ZFSet.omega (apply B.f α) hα

/-- The local requirements on the stages. Preservation of old families depends only
on these requirements, even when the bookkeeping for a forcing axiom is lost. -/
structure SortedSteps (S : Setup M) (s : Bool) (B : Book M) (L : Book.Rule M)
    (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (p : ZFSet.{u}) : Prop where
  lim : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, IsLim α →
    ∀ K, IsGeneric (B.poset (B.index_lt hα)) K → IsCohenOrder M S.c (B.rel hα K)
  succ : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ¬ IsLim α →
    (s ∧ FSBook.Always M B.mem B.func Φ p (apply B.f α) hα) ∨
      ∃ F ∈ fsNicePreorders M.carrier, L B F (apply B.f α) α hα

/-- Cohen stages at limits, with optional sorted stages interleaved with a given rule. -/
structure SortedSchedule (S : Setup M) (s : Bool) (B : Book M) (L : Book.Rule M) : Prop
    extends SortedSteps S s B L (SomeSet WithSort) ZFSet.omega where
  uses : s → B.SchedulesNames (SomeSet WithSort) ZFSet.omega

/-- Use the given rule cofinally often on each input, reserving limits for Cohen. -/
theorem exists_sortedSteps (hpow : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) (S : Setup M) (s : Bool)
    {L : Book.Rule M} (hL : L.Followable)
    {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {p : ZFSet.{u}}
    (hΦ : PureFormula Φ) (hp : p ∈ M.carrier) :
    ∃ B : Book M, SortedSteps S s B L Φ p ∧ (s → B.SchedulesNames Φ p) ∧ B.Visits L := by
  obtain ⟨R, hR, hRs, hc⟩ := exists_cohenOrder S.code.mem
  obtain ⟨B, hv, hu, hl, hs⟩ := Book.exists_keeping_reserved hpow
    (Book.followable_constant hR hRs) S.raw_mem S.raw_func
    hL hΦ hp s
  refine ⟨B, ⟨fun α hα h K hK ↦ ?_, fun α hα h ↦ hs α hα ?_⟩, hu, hv⟩
  · have he : B.rel hα K = R := hl α hα (fun γ hγ hαγ ↦
      not_isLim_succ (a := γ) (hαγ ▸ h)) K hK
    rwa [he]
  · obtain ⟨a, ha, he⟩ := (isLim_or_succ (isOrdinal_aleph2In.mem hα)).resolve_left h
    exact fun hn ↦ hn a ha he

theorem exists_sortedSchedule (hpow : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) (S : Setup M) (s : Bool)
    {L : Book.Rule M} (hL : L.Followable) :
    ∃ B : Book M, SortedSchedule S s B L ∧ B.Visits L := by
  obtain ⟨B, hB, hu, hv⟩ :=
    exists_sortedSteps hpow S s hL (Φ := SomeSet WithSort) pureFormula_withSort.ex omega_mem
  exact ⟨B, ⟨hB, hu⟩, hv⟩

/-- The sorted and Cohen stages may be interleaved with avoiding orders. -/
abbrev IsSortedBook (S : Setup M) (s : Bool) (B : Book M) := SortedSchedule S s B (avoiding S)

/-- In the mixed iteration the avoiding orders also occur cofinally on every input. -/
theorem exists_isSortedBook (hCH : CHIn M.carrier) (hpow : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) (S : Setup M) (s : Bool) :
    ∃ B : Book M, IsSortedBook S s B ∧ B.Visits (avoiding S) :=
  exists_sortedSchedule hpow S s (Avoid.followable_alwaysCopy M hCH S.codes.B_mem)

namespace SortedSteps

variable {L : Book.Rule M} {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {p : ZFSet.{u}}

/-- To check the ccc it remains to check stages supplied by the given rule. -/
theorem good_of (hB : SortedSteps S s B L (SomeSet WithSort) ZFSet.omega)
    (hα : α ∈ aleph2In M.carrier)
    (hL : ∀ F ∈ fsNicePreorders M.carrier, L B F (apply B.f α) α hα → B.Good α) :
    B.Good α := by
  by_cases hl : IsLim α
  · exact (good_of_isCohenOrder hα (hB.lim α hα hl)).choose
  rcases hB.succ α hα hl with ⟨-, hs⟩ | ⟨F, hF, hc⟩
  · exact FSBook.stageGood_of_always B.mem B.func (Φ := SomeSet WithSort)
      (fun _ _ ⟨_, _, h⟩ ↦ h.1.toBoundedPreorder) hα (Book.name_mem hα) hs
  exact hL F hF hc

/-- All the names supplied by the mixed iteration with avoiding orders represent ccc
preorders. -/
theorem good (hB : SortedSteps S s B (avoiding S) (SomeSet WithSort) ZFSet.omega)
    (hα : α ∈ aleph2In M.carrier) : B.Good α := by
  refine hB.good_of hα fun F hF hc ↦ ?_
  exact (Avoid.AlwaysCopy.stageGood M B.mem B.func S.codes.B_mem hF (Book.name_mem hα) hc).choose

theorem cohenAt (hB : SortedSteps S s B L Φ p) (hα : α ∈ aleph2In M.carrier)
    (hl : IsLim α) : CohenAt B S.c hα :=
  fun K hK _ hξ _ hη _ hp _ hq h1 h2 ↦ (hB.lim α hα hl K hK).le_iff hξ hη hp hq h1 h2

/-- The Cohen limits have countable covers by directed sets. -/
theorem cohenCentring (hB : SortedSteps S s B L Φ p) (hα : α ∈ aleph2In M.carrier)
    (hl : IsLim α) {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
    ∃ I W, IsCentring (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K) I W := by
  obtain ⟨I, W, hc⟩ := isCentring_cohen S.codes S.code.mem S.code.total S.code.surj
    (hB.lim α hα hl K hK)
  exact ⟨I, W, hc.up (subset_genericExtension _ hK.one_mem)⟩

/-- The only centring to supply is that of the additional rule. -/
theorem sort_or_centring_of (hB : SortedSteps S s B L Φ p)
    (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K)
    (hc : ∀ F ∈ fsNicePreorders M.carrier, L B F (apply B.f α) α hα → ∃ I W,
      IsCentring (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K) I W) :
    (s ∧ FSBook.Always M B.mem B.func Φ p (apply B.f α) hα) ∨ ∃ I W,
      IsCentring (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K) I W := by
  by_cases hl : IsLim α
  · exact .inr (hB.cohenCentring hα hl hK)
  exact (hB.succ α hα hl).imp_right fun ⟨F, hF, h⟩ ↦ hc F hF h

theorem centring_avoiding (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K)
    (hF : F ∈ fsNicePreorders M.carrier) (hc : avoiding S B F (apply B.f α) α hα) :
    ∃ I W, IsCentring (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K) I W := by
  have hN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨k, hk, h⟩ := hc K hK
  exact ⟨_, _, h.isCentring (Avoid.small_mem (hN S.codes.B_mem)
    (B.listed_mem _ hF hK)) Avoid.empty_small (fun _ h _ h' ↦ Avoid.union_small h h')
      (hN aleph1In_mem) hk⟩

/-- The stages other than the optional ones come with countable covers by directed sets. -/
theorem sort_or_centring
    (hB : SortedSteps S s B (avoiding S) Φ p) (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
    (s ∧ FSBook.Always M B.mem B.func Φ p (apply B.f α) hα) ∨ ∃ I W,
      IsCentring (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K) I W :=
  hB.sort_or_centring_of hα hK fun _ ↦ centring_avoiding hα hK

end SortedSteps

end TopologyByExample.Forcing.EfimovSpace
