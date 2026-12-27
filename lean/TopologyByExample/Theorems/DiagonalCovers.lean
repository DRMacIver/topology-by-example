/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle007
public import Mathlib.Topology.Instances.ENat
import Mathlib.Data.Nat.Pairing

/-!
# Gamma covers from a scale of partial graphs

For the nth cover, take the sets excluding one specified value from
the first few coordinates, using values from row n of a pairing function.
If each scale member follows a single graph, it misses at most one member
of this cover. When all graphs are represented on infinitely many rows,
each selection misses a scale member infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.CardinalCharacteristics.DiagonalScale

open SelectionPrinciples

variable {I : Type}

/-- The scale with the eventually infinite sequences adjoined. -/
@[expose] public def space (f : I → ℕ → ℕ) : Set (ℕ → ℕ∞) :=
  range (fun a n ↦ (f a n : ℕ∞)) ∪
    {h | (∀ᶠ n in atTop, h n = ⊤) ∧ ∀ n, h n < ⊤ → h n < h (n + 1)}

variable (f : I → ℕ → ℕ)

private def omitValue (p : ℕ) : Set (space f) :=
  {h | ∀ j ≤ p, h.val j ≠ (p : ℕ∞)}

private theorem isOpen_omitValue (p : ℕ) : IsOpen (omitValue f p) := by
  have he : omitValue f p = ⋂ j ∈ Iic p, {h : space f | h.val j ≠ (p : ℕ∞)} := by
    ext h
    simp [omitValue]
  rw [he]
  exact (finite_Iic p).isOpen_biInter fun j _ ↦
    isClosed_singleton.isOpen_compl.preimage ((continuous_apply j).comp continuous_subtypeVal)

private def singleton (p : ℕ) : space f :=
  ⟨fun j ↦ if j = 0 then (p : ℕ∞) else ⊤, Or.inr ⟨by
    filter_upwards [eventually_gt_atTop 0] with j hj
    simp [hj.ne'], by
    intro j hj
    simpa only [Nat.succ_ne_zero, ite_false] using hj⟩⟩

private theorem singleton_mem (p q : ℕ) :
    singleton f p ∈ omitValue f q ↔ p ≠ q := by
  constructor
  · rintro h rfl
    exact h 0 (Nat.zero_le _) rfl
  intro h j _
  by_cases hj : j = 0
  · subst j
    exact fun he ↦ h (ENat.natCast_inj.mp he)
  simp [singleton, hj]

private theorem omitValue_injective : Function.Injective (omitValue f) := by
  intro p q he
  by_contra hpq
  have h := (singleton_mem f p q).mpr hpq
  rw [← he, singleton_mem] at h
  exact h rfl

private theorem row (m r : I → ℕ → ℕ)
    (he : ∀ a j, f a j = Nat.pair (r a j) (m a (r a j))) (n : ℕ) :
    range (fun k ↦ omitValue f (Nat.pair n k)) ∈ gammaCovers (space f) := by
  have hp (k : ℕ) : omitValue f (Nat.pair n k) ≠ univ := by
    intro hu
    have h := (singleton_mem f (Nat.pair n k) (Nat.pair n k)).mp (hu.symm ▸ mem_univ _)
    exact h rfl
  have hc (x : space f) : ∀ᶠ k in atTop, x ∈ omitValue f (Nat.pair n k) := by
    obtain ⟨x, h⟩ := x
    rcases h with ⟨a, rfl⟩ | ⟨ht, -⟩
    · filter_upwards [eventually_gt_atTop (m a n)] with k hk j _ hj
      have hj' : f a j = Nat.pair n k := ENat.natCast_inj.mp hj
      rw [he, Nat.pair_eq_pair] at hj'
      exact hk.ne ((congrArg (m a) hj'.1).symm.trans hj'.2)
    obtain ⟨N, hN⟩ := eventually_atTop.mp ht
    have hfin : ∀ᶠ k in atTop, ∀ j ∈ Iio N, (x j).toNat < k :=
      (eventually_all_finite (finite_Iio N)).mpr fun j _ ↦ eventually_gt_atTop _
    filter_upwards [hfin] with k hk j _ hj
    change x j = ↑(Nat.pair n k) at hj
    rcases lt_or_ge j N with hjN | hjN
    · have hlt := hk j hjN
      rw [hj, ENat.toNat_natCast] at hlt
      exact hlt.not_ge (Nat.right_le_pair n k)
    · exact ENat.natCast_ne_top _ (hj.symm.trans (hN j hjN))
  have hg := isGammaCover_range_of_eventually (fun k ↦ omitValue f (Nat.pair n k)) hp hc
  exact ⟨⟨hg.toIsCover, by rintro _ ⟨k, rfl⟩; exact isOpen_omitValue _ _⟩, hg⟩

/-- Scale points supported by an infinite part of each diagonal prevent
single selections from open γ-covers from always yielding a γ-cover. -/
public theorem not_gamma_gamma (m r : I → ℕ → ℕ) (hm : Function.Surjective m)
    (hr : ∀ a, StrictMono (r a)) (he : ∀ a j, f a j = Nat.pair (r a j) (m a (r a j))) :
    ¬ SOne (gammaCovers (space f)) (gammaCovers (space f)) := by
  intro h
  obtain ⟨U, hU, hγ⟩ := h _ (row f m r he)
  choose k hk using hU
  have hi : Function.Injective U := by
    intro i j hij
    have hpair := omitValue_injective f ((hk i).trans (hij.trans (hk j).symm))
    exact (Nat.pair_eq_pair.mp hpair).1
  obtain ⟨a, ha⟩ := hm k
  let x : space f := ⟨fun j ↦ (f a j : ℕ∞), Or.inl (mem_range_self a)⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hγ.2.eventually_mem_of_injective (fun n ↦ mem_range_self n) hi x)
  have hn := hN (r a N) ((hr a).id_le N)
  rw [← hk] at hn
  apply hn N (((hr a).id_le N).trans (Nat.left_le_pair _ _))
  change (f a N : ℕ∞) = _
  rw [he, ha]

end TopologyByExample.CardinalCharacteristics.DiagonalScale
