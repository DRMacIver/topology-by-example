/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Nonmeagre.Principles
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A sentence for small splitting subfamilies of nonmeagre families

In the universe, the reals in the definition of `NonmeagreIn` are the points
of Cantor space, and the finite agreement tests describe its basic cylinders.
A table can therefore describe any sequence of dense open sets. A second
table describes the sequence of infinite sets to be split.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing.Nonmeagre

open Set TransitiveModel UniverseCode Alpha
open MillerBridge (U R)

/-- A single sentence expresses the splitting principle in all transitive models. -/
public theorem SplitIn.hasSentence : HasSentence.{0} SplitIn :=
  HasSentence.of_uniform (by
    unfold SplitIn NonmeagreIn DenseOpen Agrees OmegaSplittingIn
    uform_auto)

/-- The characteristic function recovers an arbitrary subset of ℕ. -/
private theorem decode_surjective : Function.Surjective TallIdeal.decode := by
  classical
  exact fun A ↦ ⟨fun i ↦ decide (i ∈ A), Set.ext fun _ ↦ decide_eq_true_iff⟩

/-- Code points of Cantor space by their sets of true bits. -/
private def streams : UniverseCode (ℕ → Bool) (powersetIn U ZFSet.omega) where
  enc x := R.enc (TallIdeal.decode x)
  inj _ _ h := funext fun i ↦ Bool.eq_iff_iff.mpr (Set.ext_iff.mp (R.inj h) i)
  mem_iff z := (R.mem_iff z).trans decode_surjective.exists

/-- Agreement below a natural number cuts out a prefix cylinder. -/
private theorem agrees_iff (m : ℕ) (x y : ℕ → Bool) :
    Agrees (nat.enc m) (streams.enc x) (streams.enc y) ↔ y ∈ PiNat.cylinder x m := by
  rw [Agrees, all_mem_nat, PiNat.mem_cylinder_iff]
  refine forall₂_congr fun i _ ↦ ?_
  rw [eq_comm, Bool.eq_iff_iff]
  exact iff_congr nat.enc_mem nat.enc_mem

/-- Prefix tests for a single section are density and openness in Cantor space. -/
private theorem denseOpen_iff (D : ZFSet.{0}) (n : ℕ) :
    DenseOpen (powersetIn U ZFSet.omega) D (nat.enc n) ↔
      Dense (nat.rel streams D n) ∧ IsOpen (nat.rel streams D n) := by
  simp only [DenseOpen, streams.all_iff, streams.ex_iff, nat.all_iff, nat.ex_iff, agrees_iff]
  refine and_congr ?_ ?_
  · rw [dense_iff_inter_open]
    constructor
    · rintro h W hw ⟨x, hx⟩
      obtain ⟨m, hm⟩ := TallIdeal.prefix_mem (hw.mem_nhds hx)
      obtain ⟨y, hy, hd⟩ := h x m
      exact ⟨y, hm hy, hd⟩
    · exact fun h x m ↦ h _ (PiNat.isOpen_cylinder (fun _ ↦ Bool) x m)
        ⟨x, PiNat.self_mem_cylinder _ _⟩
  · rw [isOpen_iff_mem_nhds]
    refine ⟨fun h x hx ↦ ?_, fun h x hx ↦ TallIdeal.prefix_mem (h x hx)⟩
    obtain ⟨m, hm⟩ := h x hx
    exact Filter.mem_of_superset
      ((PiNat.isOpen_cylinder (fun _ ↦ Bool) x m).mem_nhds (PiNat.self_mem_cylinder _ _))
      fun y hy ↦ hm y hy

/-- Enumerating a countable family of dense open sets, padded with the whole space,
turns the residual filter test into a test on sequences. -/
private theorem meets_iff {X : Type} [TopologicalSpace X] (s : Set X) :
    (∀ W : ℕ → Set X, (∀ n, Dense (W n) ∧ IsOpen (W n)) → ∃ x ∈ s, ∀ n, x ∈ W n) ↔
      ¬ IsMeagre s := by
  constructor
  · intro h hs
    obtain ⟨S, ho, hd, hc, hsub⟩ := mem_residual_iff.mp hs
    have hS : ∀ t ∈ insert univ S, Dense t ∧ IsOpen t := by
      rintro t (rfl | ht)
      · exact ⟨dense_univ, isOpen_univ⟩
      · exact ⟨hd t ht, ho t ht⟩
    have hle : ⋂₀ insert univ S ⊆ sᶜ := (sInter_mono (subset_insert _ _)).trans hsub
    obtain ⟨W, hw⟩ := (hc.insert univ).exists_eq_range (insert_nonempty _ _)
    rw [hw, forall_mem_range] at hS
    rw [hw, sInter_range] at hle
    obtain ⟨x, hx, hall⟩ := h W hS
    exact hle (mem_iInter.mpr hall) hx
  · intro h W hw
    by_contra hn
    apply h
    exact Filter.mem_of_superset (countable_iInter_mem.mpr fun n ↦
      residual_of_dense_open (hw n).2 (hw n).1) fun x hx hs ↦ hn ⟨x, hs, mem_iInter.mp hx⟩

/-- Tables of dense open sections test nonmeagreness of the characteristic functions. -/
private theorem nonmeagreIn_iff (I : Set (Set ℕ)) :
    NonmeagreIn U (R.subsetCode I) ↔ ¬ IsMeagre (TallIdeal.codes I) := by
  rw [← meets_iff]
  refine nat.all_rel_iff streams fun D ↦
    imp_congr (nat.all_iff.trans (forall_congr' (denseOpen_iff D))) ?_
  refine R.ex_subset_iff.trans (decode_surjective.exists.trans ?_)
  exact exists_congr fun _ ↦ and_congr_right fun _ ↦ nat.all_iff

/-- Each side of a split row must contain arbitrarily large natural numbers. -/
private theorem omegaSplittingIn_iff (K : Set (Set ℕ)) :
    OmegaSplittingIn U (R.subsetCode K) ↔ OmegaSplitting K := by
  refine nat.all_rel_iff nat fun D ↦ imp_congr
    (nat.all_iff.trans (forall_congr' fun _ ↦ nat_often_iff)) ?_
  refine R.ex_subset_iff.trans (exists_congr fun B ↦ and_congr_right fun _ ↦
    nat.all_iff.trans (forall_congr' fun n ↦ ?_))
  simp only [nat_often_iff, R, UniverseCode.pow, nat.enc_mem]
  rfl

/-- In the universe the sentence asserts the ordinary splitting principle. -/
public theorem SplitIn.univ_iff :
    SplitIn (univ : Set ZFSet.{0}) ↔ SmallNonmeagreSplitting := by
  refine R.all_sub_iff.trans (forall_congr' fun I ↦ imp_congr (nonmeagreIn_iff I) ?_)
  constructor
  · rintro ⟨K, _, hk, hc, hs⟩
    have hK : K ⊆ powersetIn U ZFSet.omega := fun _ h ↦ R.subsetCode_subset I (hk h)
    obtain ⟨K, rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hK)
    exact ⟨K, R.subsetCode_subset_iff.mp hk, R.small_iff.mp hc, (omegaSplittingIn_iff K).mp hs⟩
  · rintro ⟨K, hk, hc, hs⟩
    exact ⟨_, mem_univ _, R.subsetCode_subset_iff.mpr hk, R.small_iff.mpr hc,
      (omegaSplittingIn_iff K).mpr hs⟩

end TopologyByExample.Forcing.Nonmeagre
