/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Node
public import TopologyByExample.Forcing.Capture.Steps.Fan.Branch
public import TopologyByExample.Forcing.CreatureTower.QSet
import Mathlib.Order.Filter.Finite

/-!
# Reading a coded subset from the branch

The selected places are unbounded. Taking the union of the assignments
made at each selected place reads membership correctly there for every
column sequence, with only finitely many exceptions for each sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open CaptureFan CreatureQSet CreatureTower Filter

variable {L x Y U g w i A l α : ZFSet.{u}} {F : CaptureFan.System V} {G : Set ZFSet.{u}}

/-- The requests along a branch, with the original ordinal kept explicit. -/
structure Run (L x Y w g : ZFSet.{u}) : Prop where
  /-- The places of the letters grow without bound. -/
  high : ∀ i ∈ ZFSet.omega, ∀ᶠ n in atTop, Later L i (apply g (zfNat n))
  /-- Membership is read correctly for each column eventually. -/
  right : ∀ α ∈ w, ∀ᶠ n in atTop, Right L x Y α (apply g (zfNat n))

theorem eventual {R : ZFSet.{u} → Prop}
    (hG : IsGeneric F.poset G) (hd : Definable2 V fun _ l ↦ R l)
    (hf : ∀ t ∈ finSeqs ZFSet.omega, Large (F.fan t) R) :
    ∀ᶠ n in atTop, R (apply (branch G) (zfNat n)) := by
  obtain ⟨i, hi, he⟩ := CaptureFan.System.eventually hG hd hf
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  exact (eventually_ge_atTop i).mono fun n hn ↦ he _ (zfNat_mem_omega _) (zfNat_subset_iff.mpr hn)

/-- Different filters may be used at the nodes of the fan. -/
theorem run (hG : IsGeneric F.poset G) (hL : Letters V L)
    (hx : x ∈ V) (_hy : Y ∈ V)
    (hc : ∀ t ∈ finSeqs ZFSet.omega, Codes V L x Y (F.fan t)) :
    Run L x Y (aleph1In V) (branch G) := by
  have hω := omega_mem (M := V)
  have hp := pool_mem hω
  have hL' := hL.mem
  constructor
  · intro i hi
    have hm := trans hω hi
    exact eventual hG (by unfold Later; zfdef) fun _ ht ↦ (hc _ ht).high i hi
  · intro α hα
    have hm := trans aleph1In_mem hα
    exact eventual hG (by unfold Right; zfdef) fun _ ht ↦ (hc _ ht).right α hα

/-- The letter at a term of the run is the given sign assignment at the given place. -/
def Used (L g i A : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, ZFSet.pair n l ∈ g ∧
    ZFSet.pair (ZFSet.pair i A) l ∈ L

/-- The places visited by the branch. -/
def visits (L g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ∃ A ∈ pool ZFSet.omega, Used L g i A) ZFSet.omega

/-- The relation of answers read from all visited places. -/
def positives (L g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i a ↦ ∃ A ∈ pool ZFSet.omega, Used L g i A ∧ a ∈ A)
    ZFSet.omega ZFSet.omega

omit [TransitiveModel V] in
theorem Letters.place (hL : Letters V L) {i' A' : ZFSet.{u}}
    (h : ZFSet.pair (ZFSet.pair i A) l ∈ L)
    (h' : ZFSet.pair (ZFSet.pair i' A') l ∈ L) : i = i' ∧ A = A' :=
  ZFSet.pair_inj.mp (hL.inj.2 _ (ZFSet.pair_mem_prod.mp (hL.inj.1.1 h)).1 _
    (ZFSet.pair_mem_prod.mp (hL.inj.1.1 h')).1 _ (ZFSet.pair_mem_prod.mp (hL.inj.1.1 h)).2 h h')

omit [TransitiveModel V] in
theorem Run.good (h : Run L x Y w g) (hL : Letters V L)
    (hg : ZFSet.IsFunc ZFSet.omega ZFSet.omega g) (hα : α ∈ w) :
    ∀ᶠ j in atTop, ∀ A, Used L g (zfNat j) A →
      ∃ p, ZFSet.pair α (ZFSet.pair (zfNat j) p) ∈ x ∧ (p ∈ A ↔ α ∈ Y) := by
  obtain ⟨m, hm⟩ := eventually_atTop.mp (h.right _ hα)
  have hh : ∀ᶠ j in atTop, ∀ n ∈ Finset.range m, ∀ A,
      ZFSet.pair (ZFSet.pair (zfNat j) A) (apply g (zfNat n)) ∉ L := by
    refine (Finset.range m).finite_toSet.eventually_all.mpr fun n _ ↦ ?_
    by_cases h : ∃ i : ℕ, ∃ A, ZFSet.pair (ZFSet.pair (zfNat i) A) (apply g (zfNat n)) ∈ L
    · obtain ⟨i, A, he⟩ := h
      exact (eventually_gt_atTop i).mono fun _ hj _ he' ↦
        hj.ne (zfNat_injective (hL.place he he').1)
    exact .of_forall fun j A he ↦ h ⟨j, A, he⟩
  filter_upwards [hh] with j hj A hA
  obtain ⟨n, hn, l, -, hgl, hl⟩ := hA
  obtain rfl := (apply_eq_of_mem (isFunction_of_isFunc hg) hgl).symm
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hn' : m ≤ n := le_of_not_gt fun hlt ↦ hj n (Finset.mem_range.mpr hlt) A hl
  obtain ⟨i, -, B, -, hb, p, -, hp, he⟩ := hm n hn'
  obtain ⟨rfl, rfl⟩ := hL.place hb hl
  exact ⟨p, hp, he⟩

theorem Run.splits (h : Run L x Y (aleph1In V) g) (hL : Letters V L)
    (hf : IsFamily V Num.P x) (hg : g ∈ omegaFunsIn V) :
    SplitsAlong (visits L g) (aleph1In V) x (positives L g) Y := by
  have hfun := (mem_omegaFunsIn.mp hg).2
  refine ⟨⟨ZFSet.sep_subset, fun i hi ↦ ?_⟩, fun α hα ↦ ?_⟩
  · obtain ⟨n, j, hj, A, hA, hl, he⟩ := (h.high i hi).exists
    have hn := zfNat_mem_omega.{u} n
    exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, _, hA, _, hn, _, apply_mem_codomain hfun hn,
      pair_apply_mem (isFunction_of_isFunc hfun) ((dom_eq_of_isFunc hfun).symm ▸ hn), hl⟩,
      (he hi).1⟩
  filter_upwards [h.good hL hfun hα] with j hj hj' a ha
  obtain ⟨k, _, hh⟩ := hf.val α hα j
  obtain rfl := (hh a).mp ha
  rw [positives, pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, A, -, hu, hp⟩
    obtain ⟨p, hr, he⟩ := hj A hu
    obtain rfl := (hh p).mp hr
    exact he.mp hp
  · intro hy
    obtain ⟨-, A, hA, hu⟩ := ZFSet.mem_sep.mp hj'
    obtain ⟨p, hr, he⟩ := hj A hu
    obtain rfl := (hh p).mp hr
    exact ⟨zfNat_mem_omega _, zfNat_mem_omega _, _, hA, hu, he.mpr hy⟩

/-- A sequence of runs for all subsets of the index set gives an uncountable Q-set. -/
theorem qset (hL : Letters V L) (hf : IsFamily V Num.P x)
    (hr : ∀ Y ∈ V, Y ⊆ aleph1In V → ∃ g ∈ omegaFunsIn V, Run L x Y (aleph1In V) g) :
    ExistsQSetIn V := by
  have hω := omega_mem (M := V)
  have hm := hL.mem
  have hp := pool_mem hω
  apply existsQSetIn_of_splitsAlong hf
  intro Y hY hs
  obtain ⟨g, hg, he⟩ := hr Y hY hs
  have hG := (mem_omegaFunsIn.mp hg).1
  exact ⟨_, pairSep_mem (by unfold Used; zfdef) hω hω, _,
    sep_mem_of_definable (by unfold Used; zfdef) hω, he.splits hL hf hg⟩

end TopologyByExample.Forcing.CaptureSmall
