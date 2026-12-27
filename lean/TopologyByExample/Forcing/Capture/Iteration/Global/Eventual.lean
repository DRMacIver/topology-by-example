/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Global.Zero
public import TopologyByExample.Forcing.Capture.Localize.Borel.Origin
public import TopologyByExample.Forcing.Capture.Localize.Words.Bounds

/-!
# Combining exact lists with the lower word

A matching condition controls every discrepancy. An eventual bound
on the corresponding word at the empty cut therefore gives an
eventual bound on the word itself, at every stronger condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces CaptureStart CaptureBorel CaptureLists
open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns
open PartitionForcing
open Filter (atTop)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph)

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K W : Set ZFSet.{u}} {I : C.Iter f i} {I₀ : C.Iter f ∅} {J : C.Iter f j} {c : ℕ → ℕ}

/-- A condition guarantees eventual capture at a given tuple, with
a fixed threshold. -/
def Captures (J : C.Iter f j) (Y H E t D p : ZFSet.{u}) :=
  ∃ i ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, i ⊆ n →
    ∀ y ∈ Y, ZFSet.pair n y ∈ H → ∀ q ∈ J.poset.P, J.poset.Le q p →
      At (apply E (ZFSet.pair n y)) q t → ZFSet.pair n y ∈ D

/-- First-order formulation of the bound with the condition and list varying. -/
theorem def_captures (J : C.Iter f j) (hy : Y ∈ M.carrier) (hh : H ∈ M.carrier)
    (he : E ∈ M.carrier) : Definable3 M.carrier (Captures J Y H E) := by
  have hp := J.poset.P_mem
  unfold Captures
  zfdef [def_at, def_app, app_mem, definable_le J.poset]

/-- Strengthening the condition preserves a bound. -/
theorem Captures.below (h : Captures J Y H E t D p) (hle : J.poset.Le q p) :
    Captures J Y H E t D q := by
  obtain ⟨i, hi, h⟩ := h
  exact ⟨i, hi, fun n hn hs y hy ha r hr hrq ↦ h n hn hs y hy ha r hr (hrq.trans hle)⟩

/-- Enlarging the list eventually preserves the bound. -/
theorem Captures.enlarge (h : Captures J Y H E t D p)
    (hs : ∀ᶠ n in atTop, slice D n ⊆ slice L n) : Captures J Y H E t L p := by
  obtain ⟨i, hi, h⟩ := h
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨k, hk⟩ := Filter.eventually_atTop.1 hs
  refine ⟨_, zfNat_mem_omega (max i k), fun n hn hle y hy ha q hq hqp hv ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨hi, hk'⟩ := max_le_iff.mp (zfNat_subset_iff.mp hle)
  exact hk _ hk' (h _ hn (zfNat_subset_iff.mpr hi) _ hy ha _ hq hqp hv)

/-- Eventual capture holds in every generic through the given condition. -/
theorem Captures.truth (h : Captures J Y H E t D p) (ha : Alphabet M.carrier Y H)
    (he : Names J.poset X m H E) (hg : IsGeneric J.poset G) (hp : p ∈ G) :
    ∀ᶠ n in atTop, ∀ y, ZFSet.pair (zfNat n) y ∈ H →
      Happens (apply E (ZFSet.pair (zfNat n) y)) G t → ZFSet.pair (zfNat n) y ∈ D := by
  obtain ⟨i, hi, h⟩ := h
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hi
  refine Filter.eventually_atTop.2 ⟨k, fun n hn y hy hv ↦ ?_⟩
  obtain ⟨q, hq, hq'⟩ := hv
  obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
  exact h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn) _ (ZFSet.pair_mem_prod.mp
    (ha.sub hy)).2 hy _ (hg.subset hr) hrp ((he.borel _ hy).down hrq hq')

/-- Two lists of smaller width admit one eventual upper bound. -/
theorem merge_pair {V : Set ZFSet.{u}} [TransitiveModel V] {w : ℕ → ℕ}
    (hy : Y ∈ V) (hl : Slim V Y w L) (ha : Slim V Y w A)
    (hw : Budget V w) (hc : ∀ n, w n ^ 4 ≤ c n) :
    ∃ D, Slim V Y c D ∧ ∀ᶠ n in atTop, slice (L ∪ A) n ⊆ slice D n := by
  obtain ⟨γ, hγ⟩ := hw.code
  have hsub : ({L, A} : ZFSet.{u}) ⊆ slaloms V Y w := by
    intro z hz
    exact (mem_slaloms hy).mpr ((ZFSet.mem_pair.mp hz).elim
      (fun e ↦ e.symm ▸ hl) (fun e ↦ e.symm ▸ ha))
  obtain ⟨D, hd, hD⟩ := merge hy (upair_mem hl.mem ha.mem)
    (isCountableIn_upair hl.mem ha.mem) hsub hγ hw.grows hw.one hc
  refine ⟨_, hd, ((hD L (ZFSet.mem_pair.mpr (.inl rfl))).and
    (hD A (ZFSet.mem_pair.mpr (.inr rfl)))).mono fun _ h _ ha ↦ ?_⟩
  exact (ZFSet.mem_union.mp ha).elim (fun h' ↦ h.1 h') fun h' ↦ h.2 h'

/-- A bound on the projected word and an exact list suffice for each tuple. -/
theorem exact_bound_of_localizes (hx : X ∈ M.carrier) (hlocal : Localizes M.carrier M.carrier X)
    (hs : C.Pattern ∅ s) (hm : m ∈ ZFSet.omega)
    (hc : Budget M.carrier c) (ha : Alphabet M.carrier Y H) (he : Names J.poset X m H E)
    (hf : Projects I₀ J s X m H E F) (h : Strong I₀ J X)
    {N : Set ZFSet.{u}} [TransitiveModel N] (hn : FixedCounts M.carrier N) (hs' : s ∈ N) :
    ∃ D, Slim M.carrier Y c D ∧ ∀ t ∈ tuples M.carrier X m, ∃ p ∈ J.poset.P,
      Matches ∅ j s p C.indices ∧ Captures J Y H E t D p := by
  obtain ⟨w, hw, hw'⟩ := hc.root
  obtain ⟨L, hl, hL⟩ := h N hn s hs' hs _ hm _ hw _ _ ha _ he _ hf
  obtain ⟨U, hu, hU⟩ := zero_word hx hm ha hf.names
  obtain ⟨A, ha', hA⟩ := hlocal _ hm _ hw _ _ ha _ hu
  obtain ⟨D, hd, hD⟩ := merge_pair ha.values hl ha' hw hw'
  refine ⟨_, hd, fun t ht ↦ ?_⟩
  obtain ⟨p, hp, -, hps, hp'⟩ := hL _ ht
  obtain ⟨k, hk⟩ := Filter.eventually_atTop.1 (hD.and (hA _ ht))
  refine ⟨p, hp, hps, _, zfNat_mem_omega k, fun n hn hle y _ hy q hq hqp hv ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨hs', hu⟩ := hk n (zfNat_subset_iff.mp hle)
  apply hs'
  by_cases hL : ZFSet.pair (zfNat n) y ∈ L
  · exact ZFSet.mem_union.mpr (.inl hL)
  have hf := hp' _ hy hL _ hq hqp hv
  rw [zero_trivial I₀ _ (I₀.mem_iff.mpr ((J.mem_iff.mp hq).cut I₀.mem))] at hf
  rw [← hU _ ht _ hn _ hy hf]
  exact ZFSet.mem_union.mpr (.inr hu)

variable {C : Plan M.carrier} {I₀ : C.Iter f ∅} {J : C.Iter f j}

/-- Along a narrow pattern the origin supplies the ground localization. -/
theorem exact_bound (o : Origin C X) (hs : C.Pattern ∅ s) (hm : m ∈ ZFSet.omega)
    (hc : Budget M.carrier c) (ha : Alphabet M.carrier Y H) (he : Names J.poset X m H E)
    (hf : Projects I₀ J s X m H E F) (h : Strong I₀ J X)
    {N : Set ZFSet.{u}} [TransitiveModel N] (hn : FixedCounts M.carrier N) (hs' : s ∈ N) :
    ∃ D, Slim M.carrier Y c D ∧ ∀ t ∈ tuples M.carrier X m, ∃ p ∈ J.poset.P,
      Matches ∅ j s p ∧ Captures J Y H E t D p :=
  exact_bound_of_localizes o.setup.mem o.setup.localizes hs hm hc ha he hf h hn hs'

end TopologyByExample.Forcing.CaptureWords
