/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Data.Nat.Pairing

/-!
# Matrices with finite rows do not form a `G_{δσ}` subset of Cantor space

View `x : ℕ → Bool` as a `0`–`1` matrix through the pairing `Nat.unpair`: the entry `x k` lies in
row `(Nat.unpair k).1`. The set `finiteRows` of those `x` all of whose rows are finite is not a
countable union of `G_δ` subsets of the Cantor space `ℕ → Bool`.

Suppose `finiteRows = ⋃ k, G k` with each `G k` a `G_δ`. A sequence of conditions is built: at
stage `k` the entries in rows `< k` and those of index `< n_k` are fixed to a template `a_k`
lying in `finiteRows`, and the remaining entries are free. The free entries form a copy of
Cantor space, through the continuous map `glue k n a`. In it the preimage of `G k` is not dense:
otherwise, by the Baire category theorem, it would contain a point that also has infinitely many
`true` entries in row `k`, outside `finiteRows`. A basic open set missing that preimage fixes
finitely many more entries; the next template fixes these, sets all other free entries of row
`k` to `false`, and the next condition misses `G k`. The limit of the templates lies in
`finiteRows` and in none of the `G k`.

The argument (coding the set of `0`–`1` matrices with finite rows into the circle, plus a
Baire-category proof that this set is not `G_{δσ}`) was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.FiniteRowsCoding

/-- Row `i` of the `0`–`1` matrix `x`: the indices `k` with `(Nat.unpair k).1 = i` and
`x k = true`. -/
def row (x : ℕ → Bool) (i : ℕ) : Set ℕ := {k | (Nat.unpair k).1 = i ∧ x k = true}

/-- The `0`–`1` matrices all of whose rows are finite. -/
def finiteRows : Set (ℕ → Bool) := {x | ∀ i, (row x i).Finite}

/-- The entries in rows `< k` and those of index `< n` are taken from `a`, the others from
`b`. -/
def glue (k n : ℕ) (a b : ℕ → Bool) : ℕ → Bool :=
  fun j => if (Nat.unpair j).1 < k ∨ j < n then a j else b j

/-- For fixed `a`, the map `glue k n a` is continuous. -/
theorem continuous_glue (k n : ℕ) (a : ℕ → Bool) : Continuous (glue k n a) := by
  refine continuous_pi fun j => ?_
  by_cases h : (Nat.unpair j).1 < k ∨ j < n
  · simp only [glue, h, ↓reduceIte]
    exact continuous_const
  · simp only [glue, h, ↓reduceIte]
    exact continuous_apply j

/-- The matrices with a `true` entry in row `k` at some index `≥ N`. -/
def rowHit (k N : ℕ) : Set (ℕ → Bool) := {y | ∃ j, N ≤ j ∧ (Nat.unpair j).1 = k ∧ y j = true}

/-- The set `rowHit k N` is open. -/
theorem isOpen_rowHit (k N : ℕ) : IsOpen (rowHit k N) := by
  have : rowHit k N = ⋃ j ∈ {j : ℕ | N ≤ j ∧ (Nat.unpair j).1 = k}, {y | y j = true} := by
    ext y
    simp [rowHit, and_assoc]
  rw [this]
  exact isOpen_biUnion fun j _ =>
    (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply j :
      Continuous fun y : ℕ → Bool => y j)

/-- The set `rowHit k N` is dense. -/
theorem dense_rowHit (k N : ℕ) : Dense (rowHit k N) := by
  intro y
  have ht : Tendsto (fun M => Function.update y (Nat.pair k (N + M)) true) atTop (𝓝 y) := by
    refine tendsto_pi_nhds.2 fun i => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with M hM
    have : i ≠ Nat.pair k (N + M) := by
      have := Nat.right_le_pair k (N + M)
      omega
    exact (Function.update_of_ne this _ _).symm
  refine mem_closure_of_tendsto ht (Eventually.of_forall fun M => ?_)
  refine ⟨Nat.pair k (N + M), ?_, by simp [Nat.unpair_pair], by simp⟩
  have := Nat.right_le_pair k (N + M)
  omega

/-- One stage of the construction: a `G_δ` set `G` of matrices with finite rows is avoided by
fixing all of row `k` and finitely many further entries. -/
theorem exists_step {G : Set (ℕ → Bool)} (hG : IsGδ G) (hGR : G ⊆ finiteRows) (k n : ℕ)
    (a : ℕ → Bool) :
    ∃ n', n ≤ n' ∧ ∃ b : ℕ → Bool, (∀ j, n' ≤ j → b j = false) ∧
      ∀ x : ℕ → Bool, (∀ j, (Nat.unpair j).1 < k + 1 ∨ j < n' → x j = glue k n a b j) →
        x ∉ G := by
  set g := glue k n a with hg
  have hgc : Continuous g := continuous_glue k n a
  have hnd : ¬ Dense (g ⁻¹' G) := by
    intro hd
    obtain ⟨O, hO, rfl⟩ := hG.eq_iInter_nat
    have hall : Dense (⋂ i : ℕ ⊕ ℕ, Sum.elim (fun m => g ⁻¹' O m)
        (fun N => rowHit k (N + n)) i) := by
      refine dense_iInter_of_isOpen (fun i => ?_) (fun i => ?_)
      · cases i with
        | inl m => exact (hO m).preimage hgc
        | inr N => exact isOpen_rowHit k (N + n)
      · cases i with
        | inl m => exact hd.mono (preimage_mono (iInter_subset _ m))
        | inr N => exact dense_rowHit k (N + n)
    obtain ⟨y, hy⟩ := hall.nonempty
    rw [mem_iInter] at hy
    have hgy : g y ∈ ⋂ m, O m := mem_iInter.2 fun m => hy (Sum.inl m)
    obtain ⟨B, hB⟩ := (hGR hgy k).bddAbove
    obtain ⟨j, hj, hjk, hyj⟩ := hy (Sum.inr (B + 1))
    have hjrow : j ∈ row (g y) k := by
      refine ⟨hjk, ?_⟩
      have hn : ¬((Nat.unpair j).1 < k ∨ j < n) := by omega
      simpa only [hg, glue, hn, ↓reduceIte] using hyj
    have := hB hjrow
    omega
  obtain ⟨y0, hy0⟩ : ∃ y0, y0 ∉ closure (g ⁻¹' G) := by
    by_contra h
    exact hnd (dense_iff_closure_eq.2 (eq_univ_of_forall fun y => not_not.1 fun hy => h ⟨y, hy⟩))
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 isClosed_closure.isOpen_compl y0 hy0
  have hI : ∀ j ∈ I, j < I.sup id + 1 := fun j hj => by
    have := Finset.le_sup (f := id) hj
    simp only [id] at this
    omega
  refine ⟨max n (I.sup id + 1), le_max_left _ _, fun j => if j ∈ I then y0 j else false,
    fun j hj => ?_, fun x hx hxG => ?_⟩
  · have : j ∉ I := fun h => by
      have := hI j h
      omega
    simp [this]
  · let y : ℕ → Bool := fun j => if (Nat.unpair j).1 < k ∨ j < n then y0 j else x j
    have hgy : g y = x := by
      funext j
      by_cases h : (Nat.unpair j).1 < k ∨ j < n
      · rw [hx j (by omega)]
        simp only [hg, glue, h, ↓reduceIte]
      · simp only [hg, glue, h, ↓reduceIte, y]
    have hyI : y ∈ (I : Set ℕ).pi u := by
      intro j hj
      by_cases h : (Nat.unpair j).1 < k ∨ j < n
      · simp only [y, h, ↓reduceIte]
        exact (hu j hj).2
      · have hxj : x j = y0 j := by
          rw [hx j (Or.inr (lt_of_lt_of_le (hI j hj) (le_max_right _ _)))]
          simp [hg, glue, h, Finset.mem_coe.1 hj]
        have hyx : y j = x j := by simp [y, h]
        rw [hyx, hxj]
        exact (hu j hj).2
    exact hIu hyI (subset_closure (show y ∈ g ⁻¹' G by rw [mem_preimage, hgy]; exact hxG))

/-- **Lemma A.** The set of `0`–`1` matrices with finite rows is not a countable union of `G_δ`
subsets of the Cantor space `ℕ → Bool`. -/
theorem finiteRows_ne_iUnion_isGδ (G : ℕ → Set (ℕ → Bool)) (hG : ∀ m, IsGδ (G m)) :
    finiteRows ≠ ⋃ m, G m := by
  intro hR
  have hGR : ∀ m, G m ⊆ finiteRows := fun m => hR ▸ subset_iUnion G m
  choose N hN b hb hZ using fun m => exists_step (hG m) (hGR m) m
  obtain ⟨st, hst0, hst⟩ : ∃ st : ℕ → ℕ × (ℕ → Bool), st 0 = (0, fun _ => false) ∧
      ∀ k, st (k + 1) = (N k (st k).1 (st k).2, glue k (st k).1 (st k).2
        (b k (st k).1 (st k).2)) :=
    ⟨fun m => Nat.rec (motive := fun _ => ℕ × (ℕ → Bool)) (0, fun _ => false)
      (fun k p => (N k p.1 p.2, glue k p.1 p.2 (b k p.1 p.2))) m, rfl, fun _ => rfl⟩
  have hmono : Monotone fun k => (st k).1 :=
    monotone_nat_of_le_succ fun k => by rw [hst]; exact hN _ _ _
  have hstep : ∀ k j, (Nat.unpair j).1 < k ∨ j < (st k).1 → (st (k + 1)).2 j = (st k).2 j := by
    intro k j h
    rw [hst]
    simp only [glue, h, ↓reduceIte]
  have hagree : ∀ k m, k ≤ m → ∀ j, (Nat.unpair j).1 < k ∨ j < (st k).1 →
      (st m).2 j = (st k).2 j := by
    intro k m hkm j hj
    induction m, hkm using Nat.le_induction with
    | base => rfl
    | succ m hkm ih =>
      rw [hstep m j, ih]
      rcases hj with hj | hj
      · exact Or.inl (by omega)
      · exact Or.inr (lt_of_lt_of_le hj (hmono hkm))
  have hfin : ∀ k, (st k).2 ∈ finiteRows := by
    intro k
    induction k with
    | zero => intro i; simp [hst0, row]
    | succ k ih =>
      intro i
      refine ((ih i).union (finite_lt_nat (N k (st k).1 (st k).2))).subset ?_
      rintro j ⟨hji, hj⟩
      rw [hst] at hj
      by_cases h : (Nat.unpair j).1 < k ∨ j < (st k).1
      · simp only [glue, h, ↓reduceIte] at hj
        exact Or.inl ⟨hji, hj⟩
      · simp only [glue, h, ↓reduceIte] at hj
        refine Or.inr (show j < _ from ?_)
        by_contra hlt
        rw [hb _ _ _ j (not_lt.1 hlt)] at hj
        exact Bool.false_ne_true hj
  let x : ℕ → Bool := fun j => (st ((Nat.unpair j).1 + 1)).2 j
  have hxR : x ∈ finiteRows := by
    intro i
    refine (hfin (i + 1) i).subset ?_
    rintro j ⟨hji, hj⟩
    exact ⟨hji, by simpa [x, hji] using hj⟩
  rw [hR, mem_iUnion] at hxR
  obtain ⟨k, hk⟩ := hxR
  refine hZ k (st k).1 (st k).2 x (fun j hj => ?_) hk
  have hs : (st (k + 1)).2 = glue k (st k).1 (st k).2 (b k (st k).1 (st k).2) := by rw [hst]
  rw [← hs]
  have h1 := hagree ((Nat.unpair j).1 + 1) (max ((Nat.unpair j).1 + 1) (k + 1))
    (le_max_left _ _) j (Or.inl (Nat.lt_succ_self _))
  have h2 := hagree (k + 1) (max ((Nat.unpair j).1 + 1) (k + 1)) (le_max_right _ _) j
    (by rw [hst]; exact hj)
  exact h1.symm.trans h2

end TopologyByExample.FiniteRowsCoding
