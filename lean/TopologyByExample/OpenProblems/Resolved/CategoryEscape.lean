/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Axioms.CichonDiagram
import TopologyByExample.Theorems.PolishSpacesOperators
import all TopologyByExample.Theorems.LeafBundle030
import all TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part03

/-!
# A family of size cov(ℳ) escaping every slalom

We use Bartoszyński's category characterisation as stated by Brech, Brendle and Telles,
*Density cardinals*, Theorem 7, in the direction needed for dual coarse cardinals.

Suppose every family indexed by a minimal meagre cover of Cantor space is
captured infinitely often by one slalom. First use this to find a common
interval partition which leaves enough room infinitely often for each member
of the cover. Then use the finite graph coding from the rearrangement number
argument to guess words at infinitely many of the suitable positions for each
member. Pasting the words produces a point outside the entire cover.

## Provenance

The proofs of `coincidence` and `misses_cover` are adapted from `SlalomCoding.lean` and
`CategoryReduction.lean` in the Lean 4 companion of V. de O. Rodrigues, *Determining the
Rearrangement Number* (arXiv:2607.18726, preprint), released under the Apache License 2.0, as
ported in `TopologyByExample.Theorems.LeafBundle030`. Changes: the statements are dualised from
dominating families to families escaping every slalom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Cardinal
open TopologyByExample.CardinalCharacteristics TopologyByExample.RearrangementNumber

namespace TopologyByExample.OpenProblems.Resolved.CategoryEscape

variable {I : Type} {h : ℕ → ℕ}

private def Captures (I : Type) (h : ℕ → ℕ) : Prop :=
  ∀ a : I → ℕ → ℕ, ∃ φ : ℕ → Finset ℕ, (∀ n, (φ n).card ≤ h n) ∧
    ∀ i, ∃ᶠ n in atTop, a i n ∈ φ n

/-- Use at most one entry of a finite graph per stage, always at a fresh coordinate. -/
private theorem coincidence (hc : Captures I h) (S : I → Set ℕ) (hS : ∀ i, (S i).Infinite)
    (c : I → ℕ → ℕ) :
    ∃ f : ℕ → ℕ, ∀ i, ∃ᶠ n in atTop, n ∈ S i ∧ f n = c i n := by
  classical
  let e (i : I) : ℕ ↪ ℕ :=
    (hS i).natEmbedding.trans (Function.Embedding.subtype (· ∈ S i))
  obtain ⟨φ, hφ, hit⟩ := hc fun i n ↦
    Encodable.encode (finiteGraph (e i) (c i) (graphSize h n))
  let a := slalomStages φ
  refine ⟨graphResponse a, fun i ↦ frequently_atTop.2 fun N ↦ ?_⟩
  obtain ⟨m, hm⟩ := eventually_atTop.1
    ((graphChoice_injective a).nat_tendsto_atTop.eventually (eventually_ge_atTop N))
  obtain ⟨n, hn, hmem⟩ := frequently_atTop.1 (hit i) m
  obtain ⟨j, hj, he⟩ := candidateAt_covers (φ n) hmem
  have hcode : a (Nat.pair n j) =
      Encodable.encode (finiteGraph (e i) (c i) (graphSize h n)) :=
    (slalomStages_pair φ n j).trans he
  obtain ⟨k, _, hk⟩ := graphChoice_of_correct_code a (e i) (c i)
    (pair_lt_graphSize h (hj.trans_le (hφ n))) hcode
  have hbound := hm (Nat.pair n j) (hn.trans (Nat.left_le_pair n j))
  have hval := graphResponse_choice a (Nat.pair n j)
  rw [hk] at hbound hval
  exact ⟨e i k, hbound, ((hS i).natEmbedding (S i) k).property, hval⟩

open Solutions.TbeOp1685 in
private theorem gaps (hc : Captures I h) (g : I → ℕ → ℕ) :
    ∃ t : ℕ → ℕ, StrictMono t ∧ ∀ i, ∃ᶠ k in atTop, g i (t k) < t (k + 1) := by
  let G (i : I) (n : ℕ) := fHat (g i) n + 1
  obtain ⟨φ, _, hit⟩ := hc fun i n ↦ G i (G i n)
  let b (n : ℕ) := (φ n).sup id
  let t := theta b
  have ht := strictMono_theta b
  refine ⟨t, ht, fun i ↦ frequently_atTop.2 fun N ↦ ?_⟩
  obtain ⟨n, hn, hmem⟩ := frequently_atTop.1 (hit i) (t N)
  let k := blockIdx ht n
  have hk : t k ≤ n ∧ n < t (k + 1) := blockIdx_spec ht (theta_zero b) n
  have hn' : N ≤ k := Nat.le_of_lt_succ (ht.lt_iff_lt.mp (hn.trans_lt hk.2))
  by_cases he : G i n ≤ t (k + 1)
  · exact ⟨k, hn', (Nat.lt_succ_of_le (le_fHat (g i) hk.1)).trans_le he⟩
  refine ⟨k + 1, hn'.trans (Nat.le_succ _), ?_⟩
  calc
    g i (t (k + 1)) < G i (G i n) :=
      Nat.lt_succ_of_le (le_fHat (g i) (le_of_not_ge he))
    _ ≤ b n := Finset.le_sup (f := id) hmem
    _ ≤ fHat b (t (k+1)) := le_fHat b hk.2.le
    _ < t (k + 1 + 1) := fHat_lt_theta_succ b (k + 1)

/-- A simultaneous coincidence for these two families would contradict coverage. -/
private theorem misses_cover (hc : Captures I h) (M : I → Set (ℕ → Bool))
    (hM : ∀ i, IsMeagre (M i)) : ∃ x, ∀ i, x ∉ M i := by
  choose g a hg miss using fun i ↦ meagre_subset_eventually_misses_blocks (hM i)
  obtain ⟨t, ht, ht'⟩ := gaps hc g
  let S (i : I) := t '' {k | g i (t k) < t (k + 1)}
  have hS (i : I) : (S i).Infinite :=
    (Nat.frequently_atTop_iff_infinite.mp (ht' i)).image ht.injective.injOn
  obtain ⟨decode, he⟩ := exists_surjective_nat FiniteBinaryWord
  choose c hc' using fun i n ↦ he (restrictWord n (g i n) (a i n))
  obtain ⟨f, hf⟩ := coincidence hc S hS c
  obtain ⟨x, hx⟩ := exists_pasted_blocks t ht (fun n ↦ wordEnd n (decode (f n)))
    (fun n ↦ wordValue n (decode (f n)))
  refine ⟨x, fun i hi ↦ ?_⟩
  obtain ⟨_, ⟨⟨k, hgap, rfl⟩, hfk⟩, hno⟩ :=
    ((hf i).and_eventually (miss i x hi)).exists
  have hw := hx k
  rw [hfk, hc', wordEnd_restrictWord (hg i _).le] at hw
  exact hno fun j hj hj' ↦ (hw hgap j hj hj').trans (wordValue_restrictWord hj hj' _)

/-- The catalogue's real-line covering number also works on Baire space. -/
public theorem cov_eq : covMeagre = meagreCoveringNumber :=
  meagreCoveringNumberOf_real

/-- Bartoszyński's escape family for an arbitrary prescribed bound on the slalom widths. -/
public theorem escape (h : ℕ → ℕ) :
    ∃ A : Set (ℕ → ℕ), #A ≤ covMeagre ∧ ∀ φ : ℕ → Finset ℕ,
      (∀ n, (φ n).card ≤ h n) → ∃ f ∈ A, ∀ᶠ n in atTop, f n ∉ φ n := by
  let K := {κ : Cardinal.{0} | ∃ M : Set (Set (ℕ → Bool)),
    (∀ s ∈ M, IsMeagre s) ∧ ⋃₀ M = Set.univ ∧ #M = κ}
  have : PolishSpace (ℕ → Bool) := {}
  have heq : sInf K = covMeagre := (meagreCoveringNumberOf_eq_baire (ℕ → Bool)
    PolishSpaces.piNat_not_hasIsolatedPoint).trans cov_eq.symm
  have hne : K.Nonempty := by
    by_contra! hempty
    rw [hempty, Cardinal.sInf_empty, cov_eq] at heq
    exact (aleph_pos 1).not_ge (aleph_one_le_meagreCoveringNumber.trans_eq heq.symm)
  obtain ⟨M, hM, hcov, hcard⟩ := csInf_mem hne
  have hn : ¬ Captures M h := by
    intro hc
    obtain ⟨x, hx⟩ := misses_cover hc Subtype.val fun s ↦ hM s s.property
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃₀ M)
    exact hx ⟨s, hs⟩ hxs
  unfold Captures at hn
  push Not at hn
  obtain ⟨a, ha⟩ := hn
  refine ⟨range a, mk_range_le.trans_eq (hcard.trans heq), fun φ hφ ↦ ?_⟩
  obtain ⟨i, hi⟩ := ha φ hφ
  exact ⟨a i, mem_range_self i, hi⟩

end TopologyByExample.OpenProblems.Resolved.CategoryEscape
