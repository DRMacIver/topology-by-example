/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.PacketScott.Packets
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.OmegaOne

/-!
# Thin families of words from Luzin sets

Code the k-th entry of a Baire real by its residue in the alphabet
of size 2^(k+1). A set captured by a single mask omitting at least
one letter at every sufficiently late coordinate is nowhere dense.
This gives a countable support bound from any Luzin set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ
open TopologyByExample.SetTheory

namespace TopologyByExample.ScottGame

open He PacketScott

/-- A family of words in which a mask missing letters at all large
coordinates can contain only countably many words, counting indices. -/
class Sparse (A : Type) where
  /-- One infinite word per index. -/
  word : A → Path
  /-- Here only masks of eventual width 2^k are needed. -/
  small : ∀ g : Mask, (∀ᶠ k in atTop, (g k).card ≤ 2 ^ k) →
    {a | ∀ k, word a k ∈ g k}.Countable

/-- Reduce the kth entry modulo the size of the kth alphabet. -/
def residue (x : ℕ → ℕ) : Path :=
  fun k ↦ ⟨x k % 2 ^ (k + 1), Nat.mod_lt _ (by positivity)⟩

private theorem missing {k : ℕ} {F : Finset (Letter k)} (h : F.card ≤ 2 ^ k) :
    ∃ a : Letter k, a ∉ F := by
  by_contra! hn
  have he : F = Finset.univ := Finset.eq_univ_of_forall hn
  have hl : 2 ^ (k + 1) ≤ 2 ^ k := by simpa [he, Letter] using h
  exact (pow_lt_pow_right₀ (by decide : 1 < (2 : ℕ)) k.lt_succ_self).not_ge hl

theorem mask_meagre (g : Mask) (h : ∀ᶠ k in atTop, (g k).card ≤ 2 ^ k) :
    IsMeagre {x : ℕ → ℕ | ∀ k, residue x k ∈ g k} := by
  let A := {x : ℕ → ℕ | ∀ k, residue x k ∈ g k}
  have hc : IsClosed A := by
    let B := fun k ↦ {n : ℕ | (⟨n % 2 ^ (k + 1), Nat.mod_lt _ (by positivity)⟩ : Letter k) ∈ g k}
    rw [show A = ⋂ k, (fun x : ℕ → ℕ ↦ x k) ⁻¹' B k from
      Set.ext fun x ↦ by rw [mem_iInter]; rfl]
    exact isClosed_iInter fun k ↦ (isClosed_discrete _).preimage (continuous_apply k)
  apply IsNowhereDense.isMeagre
  change interior (closure A) = ∅
  rw [hc.closure_eq]
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  let f (n : ℕ) (i : ℕ) :=
    if i = n then (if b : (g n).card ≤ 2 ^ n then (missing b).choose.val else x i) else x i
  have ht : Tendsto f atTop (𝓝 x) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    simp [f, hn.ne]
  obtain ⟨n, hn, ha⟩ := (h.and (ht.eventually (eventually_mem_set.mpr
    (mem_interior_iff_mem_nhds.mp hx)))).exists
  have he : residue (f n) n = (missing hn).choose := by
    apply Fin.ext
    simp [f, residue, hn, Nat.mod_eq_of_lt (missing hn).choose.isLt]
  exact (missing hn).choose_spec (he ▸ ha n)

/-- A Luzin set of size at least that of the index set suffices. -/
@[instance_reducible] def sparseOfLuzin {A : Type} {L : Set (ℕ → ℕ)}
    (hl : IsLuzinSet L) (he : #A ≤ #L) : Sparse A where
  word a := residue ((Classical.choice he) a).val
  small g hg := by
    let e := Classical.choice he
    have hi := Subtype.val_injective.comp e.injective
    apply ((hl.2 _ (mask_meagre g hg)).preimage hi).mono
    exact fun a ha ↦ ⟨(e a).property, ha⟩

theorem luzin_large {L : Set (ℕ → ℕ)} (hl : IsLuzinSet L) : ℵ₁ ≤ #L := by
  apply aleph_one_le_iff.mpr
  by_contra! h
  exact hl.1 (Set.countable_coe_iff.mp (mk_le_aleph0_iff.mp h))

/-- No requirement on the continuum for this family. -/
@[instance_reducible] def sparseOmega (h : ExistsLuzinSet) : Sparse OmegaOne :=
  sparseOfLuzin h.choose_spec ((show #OmegaOne = ℵ₁ by simp [OmegaOne]).trans_le
    (luzin_large h.choose_spec))

/-- The tagged levels have cardinality ℵ₁ as well. -/
@[instance_reducible] def sparseLevel (hl : ExistsLuzinSet) : Sparse Level :=
  sparseOfLuzin hl.choose_spec (level_card.trans_le (luzin_large hl.choose_spec))

theorem Sparse.support {A : Type} [Sparse A] {g : Masks} {s : ℚ} {c : Cell}
    (h : Size (u s) c g) : {a : A | ∀ k, Sparse.word a k ∈ g 2 k}.Countable := by
  apply Sparse.small
  have hd : δ ≤ 1 := by
    unfold δ
    exact div_le_self zero_le_one (le_add_of_nonneg_left (Nat.cast_nonneg _))
  filter_upwards [eventually_ge_atTop (⌈2 / ε⌉₊ + Encodable.encode (loc c, (0 : ℕ)))]
    with k hk
  apply (h 2 k).trans
  have he : weight (index c 2 k) = k := by
    change max (⌈2 / ε⌉₊ + Encodable.encode (loc c, (0 : ℕ))) k = k
    exact max_eq_right hk
  rw [he]
  exact (width_mono ((u_lt s).le.trans hd) k).trans (by simp [width])

end TopologyByExample.ScottGame
