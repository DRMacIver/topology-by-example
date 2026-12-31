/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Roots
public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Capturing the new entries and the next root together

At a node t and a child with index k, combine the part of the decided list
outside the root at t with the part of the next root strictly above k.
Their sizes are bounded in terms of two consecutive levels, independently
of k. For unboundedly many k the union is therefore a Schreier block, and
these blocks have unbounded minima.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel PartitionForcing Hechler

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {D S s Z w R t B F : ZFSet.{u}}

/-- One member of F contains a block in each of a countable collection
of families of blocks with unbounded minima. -/
def Captures (M : Set ZFSet.{u}) (D F : ZFSet.{u}) : Prop :=
  ∀ I ∈ M, IsCountableIn M I → ∀ X ∈ M, ∃ B ∈ F, ∀ t ∈ I,
    (∀ m ∈ ZFSet.omega, ∃ a ∈ D, ZFSet.pair t a ∈ X ∧ ∀ i ∈ a, m ∈ i) →
      ∃ a ∈ D, ZFSet.pair t a ∈ X ∧ a ⊆ B

/-- All entries in a list outside the current root, and all entries of
the next root above the successor index, lie in B. -/
def Covers (M : Set ZFSet.{u}) [TransitiveModel M] (Z w S R B t k : ZFSet.{u}) : Prop :=
  (∃ a ∈ powersetIn M ZFSet.omega, Label M Z w S t k a ∧
    ∀ i ∈ a, i ∉ apply R t → i ∈ B) ∧ ∀ i ∈ apply R (snoc t k), k ∈ i → i ∈ B

theorem Covers.mono {k A : ZFSet.{u}} (h : Covers M Z w S R A t k) (hs : A ⊆ B) :
    Covers M Z w S R B t k :=
  let ⟨⟨a, ha, hl, hp⟩, hr⟩ := h
  ⟨⟨a, ha, hl, fun _ hi he ↦ hs (hp _ hi he)⟩, fun _ hi he ↦ hs (hr _ hi he)⟩

/-- There are arbitrarily late joint tests above every node. -/
theorem covers_late (h : Blocks D) (hS : IsLaverTree M S) (hw : w ∈ omegaFunsIn M)
    (hf : ZFSet.IsFunc S (powersetIn M ZFSet.omega) R)
    (hr : ∀ t ∈ S, s ⊆ t → Root M Z w S t (apply R t))
    (ht : t ∈ S) (hst : s ⊆ t) {m l : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega) :
    ∃ B ∈ D, (∃ k ∈ ZFSet.omega, l ∈ k ∧ Covers M Z w S R B t k) ∧ ∀ i ∈ B, m ∈ i := by
  have htf := hS.2.1 ht
  have hn := finSeqs_dom_mem_omega htf
  have hwf := (mem_omegaFunsIn.mp hw).2
  obtain ⟨p, hp⟩ := mem_omega_iff.mp (apply_mem_codomain hwf hn)
  obtain ⟨q, hq⟩ := mem_omega_iff.mp (apply_mem_codomain hwf (ZFSet.omega_succ hn))
  let b := zfNat.{u} (p + (q + q))
  have hb : b ∈ ZFSet.omega := zfNat_mem_omega _
  have hc := union_mem_omega (union_mem_omega hm hl) hb
  obtain ⟨k, hk, hck, a, ha, hla, -, he⟩ := hr _ ht hst _ hc
  have hlk := mem_of_subset_of_mem hl hk (c := (m ∪ l) ∪ b)
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h)))) hck
  let r := apply R (snoc t k)
  let A := a \ apply R t
  let Y := ZFSet.sep (fun i ↦ k ∈ i) r
  have hsA : A ⊆ a := fun _ hi ↦ (ZFSet.mem_sdiff.mp hi).1
  have hsY : Y ⊆ r := ZFSet.sep_subset
  have hwA := ((mem_powersetIn omega_mem).mp ha).2
  have hwY := ((mem_powersetIn omega_mem).mp (apply_mem_codomain hf hla.1)).2
  have hsub : A ∪ Y ⊆ ZFSet.omega := fun _ hi ↦ (ZFSet.mem_union.mp hi).elim
    (fun h ↦ hwA (hsA h)) (fun h ↦ hwY (hsY h))
  have hhigh (i) (hi : i ∈ A ∪ Y) : (m ∪ l) ∪ b ∈ i := by
    rcases ZFSet.mem_union.mp hi with h | h
    · exact he _ (hsA h) (ZFSet.mem_sdiff.mp h).2
    exact (isOrdinal_omega.mem (hsub hi)).isTransitive.mem_trans hck (ZFSet.mem_sep.mp h).2
  have ha' : size A ≤ p := by
    obtain ⟨_, -, -, hi, -⟩ := hla.2
    have h' := (size_mono hsA).trans (size_le_of_injection hi)
    rwa [hp, size_zfNat] at h'
  have hy' : size Y ≤ (q : ℕ∞) + q := by
    have h' := (size_mono hsY).trans (hr _ hla.1 (fun _ hx ↦ subset_snoc t k (hst hx))).bound
    rwa [dom_snoc htf hk, hq, size_zfNat] at h'
  have hsize : size (A ∪ Y) ≤ size b := by
    rw [size_zfNat, Nat.cast_add, Nat.cast_add]
    exact (size_union_le _ _).trans (add_le_add ha' hy')
  refine ⟨A ∪ Y, blocks_above h hsub hb hsize (fun i hi ↦ ?_),
    ⟨k, hk, hlk, ⟨a, ha, hla, fun i hi hx ↦ ZFSet.mem_union.mpr
      (.inl (ZFSet.mem_sdiff.mpr ⟨hi, hx⟩))⟩, fun i hi hk ↦
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hi, hk⟩))⟩, fun i hi ↦ ?_⟩
  · exact fun _ hx ↦ (isOrdinal_omega.mem (hsub hi)).isTransitive.mem_trans
      (ZFSet.mem_union.mpr (.inr hx)) (hhigh i hi)
  exact mem_of_subset_of_mem hm (hsub hi)
    (fun _ hx ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hx)))) (hhigh i hi)

/-- Use one member of the family for all nodes and all lower bounds. -/
theorem capture_edges (h : Blocks D) (hd : D ∈ M)
    (hS : IsLaverTree M S) (hw : w ∈ omegaFunsIn M) (hZ : Z ∈ M)
    (hR : R ∈ M) (hf : ZFSet.IsFunc S (powersetIn M ZFSet.omega) R)
    (hr : ∀ t ∈ S, s ⊆ t → Root M Z w S t (apply R t)) (hc : Captures M D F) :
    ∃ B ∈ F, ∀ t ∈ S, s ⊆ t → Often (fun k ↦ Covers M Z w S R B t k) := by
  have hwM := (mem_omegaFunsIn.mp hw).1
  have hS' := hS.1
  have hp : powersetIn M ZFSet.omega ∈ M := powersetIn_mem omega_mem
  have hP : laverP M ∈ M := laverP_mem
  let I := ZFSet.prod S ZFSet.omega
  let P (x A : ZFSet.{u}) := ∃ t ∈ S, ∃ l ∈ ZFSet.omega, x = ZFSet.pair t l ∧
    ∃ k ∈ ZFSet.omega, l ∈ k ∧ Covers M Z w S R A t k
  have hI : I ∈ M := prod_mem hS.1 omega_mem
  have hi := isCountableIn_prod hS.1 omega_mem
    (isCountableIn_of_subset hS.1 (finSeqs_mem_of_mem omega_mem) hS.2.1
      isCountableIn_finSeqs_omega) isCountableIn_omega
  have hdef : Definable2 M P := by
    unfold P Covers snoc
    zfdef
    exact (def_label hZ hwM hS.1).reindex (fun | 0 => 3 | 1 => 1 | _ => 0)
  obtain ⟨B, hb, hB⟩ := hc I hI hi _ (pairSep_mem hdef hI hd)
  refine ⟨B, hb, fun t ht hst l hl ↦ ?_⟩
  have hx : ZFSet.pair t l ∈ I := ZFSet.pair_mem_prod.mpr ⟨ht, hl⟩
  obtain ⟨A, _, hxa, hs⟩ := hB _ hx (by
    intro m hm
    obtain ⟨A, ha, hl', hm'⟩ := covers_late h hS hw hf hr ht hst hm hl
    exact ⟨A, ha, pair_mem_pairSep.mpr ⟨hx, ha, t, ht, l, hl, rfl, hl'⟩, hm'⟩)
  obtain ⟨_, _, u, _, j, _, he, k, hk, hj, hcov⟩ := pair_mem_pairSep.mp hxa
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨k, hk, hj, hcov.mono hs⟩

end TopologyByExample.Forcing.LaverBlocks
