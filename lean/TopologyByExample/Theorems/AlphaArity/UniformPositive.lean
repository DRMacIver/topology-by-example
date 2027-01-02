/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.UniformSpace
public import Mathlib.Order.Filter.Curry
import TopologyByExample.Cardinals.LocalTightness
import TopologyByExample.Theorems.LocalCountabilityImplications
import TopologyByExample.Theorems.FreeCountability
import all TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The positive product tests

A compatible product of fewer than continuum many factors has α₄. When
the product is countable it has a countable network, so we can also
select from arbitrary rows with a common closure point. In incompatible
products use a different infinite set of rows for each colour to obtain
countable strong fan tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology Cardinal

namespace TopologyByExample.Alpha.Arity.Uniform

open TopologyByExample.Alpha.Matrix

variable {J : Type} {M : Set Record} {S : J → Rule}
    {x : Product M S} {s : D → Product M S}

/-- Eventual satisfaction of each basic restriction, with a possible
exception for one colour in an incompatible product. -/
def Resolves (x : Product M S) (u : ℕ → Product M S) (a : ℕ) :=
  ∀ j, (∀ c, ∀ᶠ n in atTop, Near (x j) (u n j) {c}) ∧
    ∀ r ∈ M, (r.colour ≠ a ∨ Compatible S) → ∀ b, ¬S j b r.answer →
      ∀ᶠ n in atTop, Near (x j) (u n j) (pack b '' r.support)

/-- Resolve the array with one prescribed colour. -/
theorem Complete.diagonal (H : Complete M)
    (hJ : #J < 𝔠)
    (hs : ∀ n, x ∈ closure (range fun m ↦ s (n, m))) (a : ℕ) :
    ∃ v : ℕ → D, StrictMono (fun n ↦ (v n).1) ∧ Resolves x (s ∘ v) a := by
  obtain ⟨f, hp, hf⟩ := H.encode hs
  obtain ⟨t, ht⟩ : ∃ t, Compatible S → ∀ j, S j (f j).branch t := by
    by_cases hc : Compatible S
    · obtain ⟨t, ht⟩ := hc fun j ↦ (f j).branch
      exact ⟨t, fun _ ↦ ht⟩
    exact ⟨∅, fun h ↦ (hc h).elim⟩
  obtain ⟨v, hv, hl⟩ := H.select (range f) (mk_range_le.trans_lt hJ) hp t a
  refine ⟨v, hv, fun j ↦ ?_⟩
  obtain ⟨⟨hs, hb⟩, hr⟩ := hl (f j) (mem_range_self j)
  obtain ⟨hx, he, hm⟩ := hf j
  simp only [hx, he] at hs hb
  refine ⟨hs, fun r hR ha b hbl ↦ ?_⟩
  by_cases h : b = (f j).branch
  · subst b
    have hc : r.colour ≠ a ∨ r.answer ≠ t :=
      ha.imp_right fun h e ↦ hbl (e.symm ▸ ht h j)
    have hu := (hr r hR hc).mono fun _ hu ↦ hu (fun h ↦ hbl (hm _ h))
    simpa only [hx, he] using! hu
  exact other_branch hs hb h r.support

/-- Compatibility gives a convergent diagonal through strictly increasing rows. -/
theorem Complete.convergent (H : Complete M)
    (hJ : #J < 𝔠) (hc : Compatible S)
    (hs : ∀ n, x ∈ closure (range fun m ↦ s (n, m))) :
    ∃ v : ℕ → D, StrictMono (fun n ↦ (v n).1) ∧ Tendsto (s ∘ v) atTop (𝓝 x) := by
  obtain ⟨v, hv, hl⟩ := H.diagonal hJ hs 0
  refine ⟨v, hv, tendsto_pi_nhds.mpr fun j ↦ tendsto_iff.mpr ?_⟩
  rintro _ (⟨c, rfl⟩ | ⟨r, hr, b, hn, rfl⟩)
  · exact (hl j).1 c
  exact (hl j).2 r hr (.inr hc) b hn

/-- One selection per colour gives iterated convergence in any product. -/
theorem iterated {u : ℕ → ℕ → Product M S} (hu : ∀ a, Resolves x (u a) a) :
    Tendsto (Function.uncurry u) (Filter.curry atTop atTop) (𝓝 x) := by
  refine tendsto_pi_nhds.mpr fun j ↦ tendsto_iff.mpr ?_
  rintro _ (⟨c, rfl⟩ | ⟨r, hr, b, hn, rfl⟩)
  · exact eventually_curry_iff.mpr (Eventually.of_forall fun a ↦ (hu a j).1 c)
  exact eventually_curry_iff.mpr ((eventually_gt_atTop r.colour).mono fun a ha ↦
    (hu a j).2 r hr (.inl ha.ne) b hn)

/-! ## The convergence properties of the products -/

/-- The convergent diagonal subsequence property characterises α₄.
Adjoining one complete row to the diagonal guarantees an infinite set. -/
theorem four_iff_diagonal {X : Type*} [TopologicalSpace X] : Space .four X ↔
    ∀ (x : X) (s : ℕ → ℕ → X), (∀ n, Tendsto (s n) atTop (𝓝 x)) →
      ∃ r c : ℕ → ℕ, StrictMono r ∧ Tendsto (fun k ↦ s (r k) (c k)) atTop (𝓝 x) := by
  refine ⟨fun h _ _ hs ↦ sequence_diagonal hs, fun h ↦ ?_⟩
  constructor
  intro x A hA _
  choose s _ hs ht using fun n ↦ tendsto_of_infinite (hA n).2.2 (hA n).2.1
  obtain ⟨r, c, hr, hu⟩ := h x s ht
  let u k := s (r k) (c k)
  refine ⟨A 0 ∪ range u, union_subset (subset_iUnion A 0) ?_,
    (hA 0).1.union (countable_range _), (hA 0).2.1.mono subset_union_left, ?_, ?_⟩
  · exact range_subset_iff.mpr fun k ↦ mem_iUnion.mpr ⟨_, hs (r k) (c k)⟩
  · intro U hU
    rw [union_sdiff_distrib]
    exact ((hA 0).2.2 U hU).union (WeakLimits.range_converges hu U hU)
  exact (infinite_range_of_injective hr.injective).mono (range_subset_iff.mpr fun k ↦
    ⟨_, hs (r k) (c k), .inr (mem_range_self k)⟩)

/-- A compatible product of fewer than continuum many factors has α₄. -/
theorem Complete.four (H : Complete M) (hJ : #J < 𝔠)
    (hc : Compatible S) : Space .four (Product M S) := by
  refine four_iff_diagonal.mpr fun x s hs ↦ ?_
  have he (n) : x ∈ closure (range (s n)) :=
    mem_closure_of_tendsto (hs n) (Eventually.of_forall fun m ↦ mem_range_self m)
  obtain ⟨v, hv, ht⟩ := H.convergent (s := uncurry s) hJ hc he
  exact ⟨fun k ↦ (v k).1, fun k ↦ (v k).2, hv, ht⟩

variable [Countable J]

private theorem enumerate {x : Product M S} {A : ℕ → Set (Product M S)}
    (hx : ∀ n, x ∈ closure (A n)) :
    ∃ s : D → Product M S, (∀ d, s d ∈ A d.1) ∧
      ∀ n, x ∈ closure (range fun m ↦ s (n, m)) := by
  have hn : CountableNetwork (Product M S) :=
    CountableNetwork.pi fun _ ↦ CountableNetwork.of_countable
  have hl : LocallyCountableNetwork (Product M S) := LocallyCountableNetwork.of_global
  have ht : CountablyTightSpace (Product M S) := Cardinals.tightness_of_locallyCountableNetwork
  choose B hb hc hr using fun n ↦ ht.out (A n) x (hx n)
  choose w hw using fun n ↦ (hc n).exists_eq_range (closure_nonempty_iff.mp ⟨x, hr n⟩)
  refine ⟨fun d ↦ w d.1 d.2, fun d ↦ hb d.1 ?_, fun n ↦ ?_⟩
  · rw [hw d.1]
    exact mem_range_self _
  simpa only [hw n] using hr n

/-- For countable compatible products we can select from decreasing
sets of arbitrary size. -/
theorem Complete.strong (H : Complete M)
    (hc : Compatible S) :
    StronglyFrechetUrysohn (Product M S) := by
  intro A x hm hx
  obtain ⟨s, hs, he⟩ := enumerate hx
  obtain ⟨v, hv, ht⟩ := H.convergent (mk_le_aleph0.trans_lt aleph0_lt_continuum) hc he
  exact StronglyFrechetUrysohn.reindex hm hv.tendsto_atTop ht fun _ ↦ hs _

/-- Strong fan tightness holds even in incompatible countable products. -/
theorem Complete.fan (H : Complete M) :
    FanTightness .one (Product M S) := by
  constructor
  intro x A hx
  obtain ⟨s, hs, he⟩ := enumerate hx
  let block (a : ℕ) (d : D) := s (Nat.pair a d.1, d.2)
  choose v hv ht using fun a ↦ H.diagonal (mk_le_aleph0.trans_lt aleph0_lt_continuum)
    (s := block a) (fun n ↦ he (Nat.pair a n)) a
  let r (p : D) := Nat.pair p.1 (v p.1 p.2).1
  have hi : Injective r := by
    rintro ⟨a, m⟩ ⟨b, n⟩ h
    obtain ⟨rfl, h'⟩ := Nat.pair_eq_pair.mp
      (show Nat.pair a (v a m).1 = Nat.pair b (v b n).1 from h)
    exact Prod.ext rfl ((hv a).injective h')
  let c := extend r (fun p ↦ (v p.1 p.2).2) (fun _ ↦ 0)
  let u (k : ℕ) := s (k, c k)
  refine ⟨fun n ↦ {u n}, fun n ↦ singleton_subset_iff.mpr (hs (n, c n)),
    fun _ ↦ CoverGames.Size.allows_singleton _ _, mem_closure_iff_nhds.mpr ?_⟩
  intro U hu
  obtain ⟨a, ha⟩ := (eventually_curry_iff.mp
    ((iterated ht).eventually (eventually_mem_set.mpr hu))).exists
  obtain ⟨m, hm⟩ := ha.exists
  let p : D := (a, m)
  refine ⟨_, hm, mem_iUnion.mpr ⟨r p, ?_⟩⟩
  change s (r p, (v p.1 p.2).2) = s (r p, c (r p))
  rw [show c (r p) = (v p.1 p.2).2 from hi.extend_apply _ _ _]

end TopologyByExample.Alpha.Arity.Uniform
