/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
import Mathlib.MeasureTheory.MeasurableSpace.Card
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Sequences

/-!
# A strong measure zero Menger subgroup which is unbounded and fails Rothberger

Partition the positive coordinates into infinite rows. Require every nonzero
group element to have a nonzero entry on each row. For each choice of one forbidden
coordinate per row, put in a generator vanishing there but nonzero at coordinate zero.
The resulting open covers witness failure of the Rothberger property.

The forbidden patterns form a compact space. This lets us make finite selections that
work with every pattern, even though no single selections suffice. We carry out the
construction under CH so that, when admitting a new generator, all earlier requirements
can be imposed by Baire category.

The consistency of such a subgroup is due to T. Weiss, *A note on unbounded strongly measure
zero subgroups of the Baer–Specker group*, Topology Appl. 156 (2008), 138–141.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Filter Cardinal TopologicalSpace
open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Resolved.RowSubgroup

private abbrev Word := ℕ → ℤ
private abbrev Pattern := ℕ → Bool
private abbrev OpenSet := {O : Set Word // IsOpen O}

private def row (n k : ℕ) : ℕ := Nat.pair n k + 1

private def patterns : Set Pattern :=
  {F | ∀ n i j, F (row n i) = true → F (row n j) = true → i = j}

private theorem compact_patterns : IsCompact patterns := by
  let A (i j : ℕ) := {p : Bool × Bool | p.1 = true → p.2 = true → i = j}
  have he : patterns = ⋂ n, ⋂ i, ⋂ j,
      (fun F : Pattern ↦ (F (row n i), F (row n j))) ⁻¹' A i j := by
    ext F
    simp [patterns, A]
  rw [he]
  exact (isClosed_iInter fun n ↦ isClosed_iInter fun i ↦ isClosed_iInter fun j ↦
    (isClosed_discrete _).preimage
      ((continuous_apply (row n i)).prodMk (continuous_apply (row n j)))).isCompact

private theorem available {F : Pattern} (hf : F ∈ patterns) (n l : ℕ) :
    ∃ k ≥ l, F (row n k) = false := by
  by_cases h : F (row n l) = true
  · refine ⟨l + 1, by omega, ?_⟩
    exact Bool.eq_false_iff.mpr fun h' ↦ (Nat.ne_of_lt (Nat.lt_succ_self l)) (hf n _ _ h h')
  exact ⟨l, le_rfl, Bool.eq_false_iff.mpr h⟩

private def mask (F : Pattern) (L : ℕ) (x : Word) (k : ℕ) : ℤ :=
  if k < L ∨ F k = true then 0 else x k

private theorem continuous_mask (F : Pattern) (L : ℕ) : Continuous (mask F L) := by
  refine continuous_pi fun k ↦ ?_
  unfold mask
  split_ifs
  · exact continuous_const
  exact continuous_apply _

private theorem continuous_pattern (L : ℕ) (x : Word) :
    Continuous (fun F ↦ mask F L x) := by
  refine continuous_pi fun k ↦ ?_
  exact (continuous_of_discreteTopology (f := fun b : Bool ↦
    if k < L ∨ b = true then (0 : ℤ) else x k)).comp (continuous_apply k)

private def short (x : Word) : Prop := ∃ n, ∀ k ≥ n, x k = 0
private abbrev Short := {x : Word // short x}
private abbrev Scalar := {t : ℤ // t ≠ 0}

private theorem short_countable : Countable Short := by
  let w (n : ℕ) (v : Fin n → ℤ) (k : ℕ) := if h : k < n then v ⟨k, h⟩ else 0
  change Countable ↥{x : Word | short x}
  apply Set.countable_coe_iff.mpr
  refine (countable_iUnion fun n ↦ countable_range (w n)).mono ?_
  rintro x ⟨n, hn⟩
  refine mem_iUnion.mpr ⟨n, fun i ↦ x i, funext fun k ↦ ?_⟩
  dsimp [w]
  split
  · rfl
  exact (hn k (by omega)).symm

private def zeroShort : Short := ⟨0, 0, fun _ _ ↦ rfl⟩

private def Robust (H O : Set Word) : Prop :=
  H ⊆ O ∧ ∀ h ∈ H, ∀ (u : Short) (t : Scalar) (N : ℕ) (F : patterns),
    ∃ x : Word, h + (u.val + t.val • mask F.val N x) ∈ O

private def Good (H : Set Word) (B : Set OpenSet) (b : ℕ → ℕ) (g : Word) : Prop :=
  (∀ h ∈ H, ∀ (u : Short) (t : Scalar), ∀ O ∈ B, h + (u.val + t.val • g) ∈ O.val) ∧
  ∀ n l, ∃ k ≥ l, b (row n k) < (g (row n k)).natAbs

private theorem dense_of_prefix {S : Set Word}
    (h : ∀ x : Word, ∀ n, ∃ y ∈ S, ∀ k < n, y k = x k) : Dense S := by
  intro x
  choose y hy he using h x
  refine mem_closure_iff_seq_limit.mpr ⟨y, hy, tendsto_pi_nhds.mpr fun k ↦ ?_⟩
  exact tendsto_const_nhds.congr' ((eventually_gt_atTop k).mono fun i hi ↦ (he i k hi).symm)

private def proposal (u : Short) (t : Scalar) (N : ℕ) (F : patterns) (x : Word) : Word :=
  u.val + t.val • mask F.val N x

private theorem continuous_proposal (u : Short) (t : Scalar) (N : ℕ) (F : patterns) :
    Continuous (proposal u t N F) :=
  continuous_const.add ((continuous_mask F.val N).const_smul t.val)

private theorem dense_hit {H O : Set Word} (hr : Robust H O) {h : Word} (hh : h ∈ H)
    (u : Short) (t : Scalar) (N : ℕ) (F : patterns) (v : Short) (r : Scalar) :
    Dense {x | h + (v.val + r.val • proposal u t N F x) ∈ O} := by
  refine dense_of_prefix fun x n ↦ ?_
  let a (k : ℕ) := if k < n then x k else 0
  have hshort : short (v.val + r.val • proposal u t N F a) := by
    obtain ⟨i, hi⟩ := v.property
    obtain ⟨j, hj⟩ := u.property
    refine ⟨max n (max i j), fun k hk ↦ ?_⟩
    have hm : mask F.val N a k = 0 := by simp [mask, a, show ¬ k < n by omega]
    simp [proposal, hm, hi k (by omega), hj k (by omega)]
  obtain ⟨y, hy⟩ := hr.2 h hh ⟨_, hshort⟩ ⟨r.val * t.val,
    mul_ne_zero r.property t.property⟩ (max N n) F
  let z (k : ℕ) := if k < n then x k else y k
  refine ⟨z, ?_, fun k hk ↦ by simp [z, hk]⟩
  have hm : mask F.val N z = mask F.val N a + mask F.val (max N n) y := by
    ext k
    simp only [mask, z, a, Pi.add_apply, lt_max_iff]
    by_cases h₁ : k < N <;> by_cases h₂ : k < n <;> by_cases h₃ : F.val k = true <;>
      simp [h₁, h₂, h₃]
  change h + (v.val + r.val • (u.val + t.val • mask F.val N z)) ∈ O
  rw [hm, smul_add t.val, ← add_assoc u.val, smul_add r.val, ← add_assoc v.val, smul_smul]
  exact hy

private theorem dense_large (u : Short) (t : Scalar) (N : ℕ) (F : patterns)
    (b : ℕ → ℕ) (n l : ℕ) :
    Dense {x | ∃ k ≥ l, b (row n k) < (proposal u t N F x (row n k)).natAbs} := by
  refine dense_of_prefix fun x m ↦ ?_
  obtain ⟨i, hi⟩ := u.property
  obtain ⟨k, hk, hf⟩ := available F.property n (max l (max i (max N m)))
  have hr : k ≤ row n k := (Nat.right_le_pair n k).trans (Nat.le_succ _)
  let a : ℤ := (b (row n k) : ℤ) + 1
  refine ⟨update x (row n k) a, ⟨k, by omega, ?_⟩, fun j hj ↦ update_of_ne (by omega) ..⟩
  have hm : mask F.val N (update x (row n k) a) (row n k) = a := by
    simp [mask, show ¬ row n k < N by omega, hf]
  change b (row n k) < (u.val (row n k) +
    t.val • mask F.val N (update x (row n k) a) (row n k)).natAbs
  rw [hi _ (show i ≤ row n k by omega), hm, zero_add, zsmul_eq_mul, Int.natAbs_mul]
  exact lt_of_lt_of_le (show b (row n k) < a.natAbs by dsimp [a]; omega)
    (Nat.le_mul_of_pos_left _ (Int.natAbs_pos.mpr t.property))

private theorem good_exists {H : Set Word} {B : Set OpenSet}
    (hc : H.Countable) (hb : B.Countable) (hr : ∀ O ∈ B, Robust H O.val)
    (b : ℕ → ℕ) (u : Short) (t : Scalar) (N : ℕ) (F : patterns) :
    ∃ x : Word, Good H B b (proposal u t N F x) := by
  have : Countable H := hc.to_subtype
  have : Countable B := hb.to_subtype
  have : Countable Short := short_countable
  let A := H × Short × Scalar × B
  let D : A ⊕ (ℕ × ℕ) → Set Word := Sum.elim
    (fun p ↦ {x | p.1.val + (p.2.1.val + p.2.2.1.val • proposal u t N F x) ∈ p.2.2.2.val.val})
    (fun p ↦ {x | ∃ k ≥ p.2, b (row p.1 k) < (proposal u t N F x (row p.1 k)).natAbs})
  have hd : ∀ i, Dense (D i) := by
    rintro (⟨h, v, r, O⟩ | ⟨n, l⟩)
    · exact dense_hit (hr O.val O.property) h.property u t N F v r
    exact dense_large u t N F b n l
  have ho : ∀ i, IsOpen (D i) := by
    have h := continuous_proposal u t N F
    rintro (⟨a, v, r, O⟩ | ⟨n, l⟩)
    · exact O.val.property.preimage (continuous_const.add
        (continuous_const.add (h.const_smul r.val)))
    change IsOpen {x | ∃ k ≥ l, b (row n k) < (proposal u t N F x (row n k)).natAbs}
    simp only [ofPred_exists]
    refine isOpen_iUnion fun k ↦ ?_
    by_cases hk : k ≥ l
    · simp only [hk, true_and]
      exact (isOpen_discrete {z : ℤ | b (row n k) < z.natAbs}).preimage
        ((continuous_apply (row n k)).comp h)
    simp [hk]
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  exact ⟨x, fun h hh v r O hO ↦ mem_iInter.mp hx (.inl (⟨h, hh⟩, v, r, ⟨O, hO⟩)),
    fun n l ↦ mem_iInter.mp hx (.inr (n, l))⟩

private abbrev Stage := Set Word × Set OpenSet

private structure Valid (s : Stage) : Prop where
  zero : 0 ∈ s.1
  add : ∀ x ∈ s.1, ∀ y ∈ s.1, x + y ∈ s.1
  neg : ∀ x ∈ s.1, -x ∈ s.1
  rows : ∀ x ∈ s.1, x ≠ 0 → ∀ n, ∃ k, x (row n k) ≠ 0
  robust : ∀ O ∈ s.2, Robust s.1 O.val

private def Small (s : Stage) : Prop := s.1.Countable ∧ s.2.Countable

private theorem bound {s : Stage} (hs : Valid s) (hc : Small s) (f : ℕ → ℕ) :
    ∃ b : ℕ → ℕ, (∀ k, f k ≤ b k) ∧
      ∀ h ∈ s.1, ∃ N, ∀ i ≥ N, (h i).natAbs ≤ b i := by
  obtain ⟨a, ha⟩ := hc.1.exists_eq_range ⟨_, hs.zero⟩
  refine ⟨fun k ↦ max (f k) ((Finset.range (k + 1)).sup fun j ↦ (a j k).natAbs),
    fun k ↦ le_max_left _ _, fun h hh ↦ ?_⟩
  rw [ha] at hh
  obtain ⟨j, rfl⟩ := hh
  exact ⟨j, fun k hk ↦ (Finset.le_sup (f := fun i ↦ (a i k).natAbs)
    (Finset.mem_range.mpr (Nat.lt_succ_of_le hk))).trans (le_max_right _ _)⟩

private theorem adjoin {s : Stage} (hs : Valid s) (hc : Small s) {b : ℕ → ℕ}
    (hb : ∀ h ∈ s.1, ∃ N, ∀ i ≥ N, (h i).natAbs ≤ b i)
    {g : Word} (hg : Good s.1 s.2 b g) :
    ∃ d : Stage, s ≤ d ∧ Valid d ∧ Small d ∧ g ∈ d.1 := by
  have : Countable s.1 := hc.1.to_subtype
  let K := range fun p : s.1 × ℤ ↦ p.1.val + p.2 • g
  have hsub : s.1 ⊆ K := fun h hh ↦ ⟨(⟨h, hh⟩, 0), by simp⟩
  refine ⟨(K, s.2), ⟨hsub, le_rfl⟩, ⟨hsub hs.zero, ?_, ?_, ?_, ?_⟩,
    ⟨countable_range _, hc.2⟩, ⟨(⟨0, hs.zero⟩, 1), by simp⟩⟩
  · rintro _ ⟨⟨h, t⟩, rfl⟩ _ ⟨⟨a, r⟩, rfl⟩
    refine ⟨(⟨_, hs.add _ h.property _ a.property⟩, t + r), ?_⟩
    simp only [add_smul]
    abel
  · rintro _ ⟨⟨h, t⟩, rfl⟩
    exact ⟨(⟨_, hs.neg _ h.property⟩, -t), by simp [add_comm]⟩
  · rintro _ ⟨⟨h, t⟩, rfl⟩ hne n
    by_cases ht : t = 0
    · simpa [ht] using hs.rows _ h.property (by simpa [ht] using hne) n
    obtain ⟨N, hN⟩ := hb h.val h.property
    obtain ⟨k, hk, hbig⟩ := hg.2 n N
    have hi : N ≤ row n k := hk.trans ((Nat.right_le_pair n k).trans (Nat.le_succ _))
    refine ⟨k, fun hzero ↦ ?_⟩
    have he : t * g (row n k) = -h.val (row n k) := by
      apply eq_neg_of_add_eq_zero_right
      simpa [zsmul_eq_mul] using hzero
    have hbound : (g (row n k)).natAbs ≤ (h.val (row n k)).natAbs := by
      rw [← Int.natAbs_neg (h.val _), ← he, Int.natAbs_mul]
      exact Nat.le_mul_of_pos_left _ (Int.natAbs_pos.mpr ht)
    exact hbig.not_ge (hbound.trans (hN _ hi))
  intro O hO
  have hrob := hs.robust O hO
  constructor
  · rintro _ ⟨⟨h, t⟩, rfl⟩
    by_cases ht : t = 0
    · simpa [ht] using hrob.1 h.property
    simpa [zeroShort] using hg.1 _ h.property zeroShort ⟨t, ht⟩ O hO
  rintro _ ⟨⟨h, t⟩, rfl⟩ u r N F
  by_cases ht : t = 0
  · simpa [ht] using hrob.2 _ h.property u r N F
  refine ⟨0, ?_⟩
  have hm : mask F.val N 0 = 0 := by ext k; simp [mask]
  simpa [hm, add_assoc, add_comm, add_left_comm] using hg.1 _ h.property u ⟨t, ht⟩ O hO

private theorem remember {s : Stage} (hs : Valid s) (hc : Small s) (O : OpenSet)
    (hO : Robust s.1 O.val) :
    ∃ d : Stage, s ≤ d ∧ Valid d ∧ Small d ∧ O ∈ d.2 := by
  refine ⟨(s.1, insert O s.2), ⟨le_rfl, subset_insert ..⟩,
    ⟨hs.zero, hs.add, hs.neg, hs.rows, ?_⟩, ⟨hc.1, hc.2.insert O⟩, mem_insert ..⟩
  rintro V (h | h)
  · exact h.symm ▸ hO
  exact hs.robust _ h

private abbrev Covers := ℕ → ℕ → OpenSet

private def selected (U : Covers) (f : ℕ → Finset ℕ) : OpenSet :=
  ⟨⋃ n, ⋃ k ∈ f n, (U n k).val,
    isOpen_iUnion fun n ↦ isOpen_biUnion fun k _ ↦ (U n k).property⟩

private def Handles (U : Covers) (s : Stage) : Prop :=
  (∃ n, ∃ h ∈ s.1, ∀ k, h ∉ (U n k).val) ∨ ∃ f, selected U f ∈ s.2

private theorem finite_choices {s : Stage} (hs : Valid s) (hc : Small s)
    (b : ℕ → ℕ) (V : ℕ → OpenSet)
    (hV : ∀ h ∈ s.1, ∀ g, Good s.1 s.2 b g → ∃ k, h + g ∈ (V k).val)
    (h : s.1) (u : Short) (t : Scalar) (N : ℕ) :
    ∃ f : Finset ℕ, ∀ F : patterns, ∃ x, ∃ k ∈ f, h.val + proposal u t N F x ∈ (V k).val := by
  let W (k : ℕ) := ⋃ x : Word,
    (fun F : Pattern ↦ h.val + (u.val + t.val • mask F N x)) ⁻¹' (V k).val
  have ho (k) : IsOpen (W k) := isOpen_iUnion fun x ↦
    (V k).property.preimage (continuous_const.add
      (continuous_const.add ((continuous_pattern N x).const_smul t.val)))
  have hcov : patterns ⊆ ⋃ k, W k := by
    intro F hF
    obtain ⟨x, hx⟩ := good_exists hc.1 hc.2 hs.robust b u t N ⟨F, hF⟩
    obtain ⟨k, hk⟩ := hV _ h.property _ hx
    exact mem_iUnion.mpr ⟨k, mem_iUnion.mpr ⟨x, hk⟩⟩
  obtain ⟨f, hf⟩ := compact_patterns.elim_finite_subcover W ho hcov
  refine ⟨f, fun F ↦ ?_⟩
  obtain ⟨k, hk, hmem⟩ := mem_iUnion₂.mp (hf F.property)
  obtain ⟨x, hx⟩ := mem_iUnion.mp hmem
  exact ⟨x, k, hk, hx⟩

/-- Either spoil a row or make finite choices whose union we can keep covering the
group at all later stages. -/
private theorem select {s : Stage} (hs : Valid s) (hc : Small s) (U : Covers) :
    ∃ d : Stage, s ≤ d ∧ Valid d ∧ Small d ∧ Handles U d := by
  classical
  obtain ⟨b, -, hb⟩ := bound hs hc 0
  by_cases hold : ∀ n, ∀ h ∈ s.1, ∃ k, h ∈ (U n k).val
  case neg =>
    push Not at hold
    exact ⟨s, le_rfl, hs, hc, Or.inl hold⟩
  by_cases hall : ∀ n, ∀ h ∈ s.1, ∀ g, Good s.1 s.2 b g → ∃ k, h + g ∈ (U n k).val
  case neg =>
    push Not at hall
    obtain ⟨n, h, hh, g, hg, hfail⟩ := hall
    obtain ⟨d, hle, hd, hc', hg'⟩ := adjoin hs hc hb hg
    exact ⟨d, hle, hd, hc', Or.inl ⟨n, _, hd.add _ (hle.1 hh) _ hg', hfail⟩⟩
  let A := s.1 × Short × Scalar × ℕ
  have : Countable s.1 := hc.1.to_subtype
  have : Countable Short := short_countable
  have : Nonempty A := ⟨⟨⟨0, hs.zero⟩, zeroShort, ⟨1, one_ne_zero⟩, 0⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat A
  choose k hk using fun n ↦ hold n (e n).1.val (e n).1.property
  choose f hf using fun n ↦ finite_choices hs hc b (U n) (hall n) (e n).1
    (e n).2.1 (e n).2.2.1 (e n).2.2.2
  let L (n) := insert (k n) (f n)
  have hr : Robust s.1 (selected U L).val := by
    constructor
    · intro h hh
      obtain ⟨n, hn⟩ := he (⟨h, hh⟩, zeroShort, ⟨1, one_ne_zero⟩, 0)
      have hmem := hk n
      rw [hn] at hmem
      exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨_, Finset.mem_insert_self .., hmem⟩⟩
    intro h hh u t N F
    obtain ⟨n, hn⟩ := he (⟨h, hh⟩, u, t, N)
    have hm := hf n F
    rw [hn] at hm
    obtain ⟨x, j, hj, hmem⟩ := hm
    exact ⟨x, mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hmem⟩⟩⟩
  obtain ⟨d, hle, hd, hc', hm⟩ := remember hs hc _ hr
  exact ⟨d, hle, hd, hc', Or.inr ⟨L, hm⟩⟩

private def hit (m : ℕ → ℕ) (c : ℕ → Word) : OpenSet :=
  ⟨⋃ n, ⋂ k ∈ Finset.range (m n), {x : Word | x k = c n k}, isOpen_iUnion fun n ↦
    isOpen_biInter_finset fun k _ ↦
      (isOpen_discrete {c n k}).preimage (show Continuous (fun x : Word ↦ x k) from
        continuous_apply k)⟩

private theorem prefix_step {s : Stage} (hs : Valid s) (hc : Small s) (m : ℕ → ℕ) :
    ∃ d : Stage, s ≤ d ∧ Valid d ∧ Small d ∧ ∃ c, hit m c ∈ d.2 := by
  have : Countable s.1 := hc.1.to_subtype
  have : Countable Short := short_countable
  have : Nonempty (s.1 × Short) := ⟨⟨⟨0, hs.zero⟩, zeroShort⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (s.1 × Short)
  let c (n : ℕ) := (e n).1.val + (e n).2.val
  have hm (h) (hh : h ∈ s.1) (u : Short) : h + u.val ∈ (hit m c).val := by
    obtain ⟨n, hn⟩ := he (⟨h, hh⟩, u)
    refine mem_iUnion.mpr ⟨n, mem_iInter₂.mpr fun k _ ↦ ?_⟩
    change (h + u.val) k = c n k
    rw [show c n = h + u.val by simp [c, hn]]
  have hr : Robust s.1 (hit m c).val := by
    refine ⟨fun h hh ↦ by simpa [zeroShort] using hm h hh zeroShort, ?_⟩
    intro h hh u t N F
    have hz : mask F.val N 0 = 0 := by ext k; simp [mask]
    exact ⟨0, by simpa [hz] using hm h hh u⟩
  obtain ⟨d, hle, hd, hc', hmem⟩ := remember hs hc _ hr
  exact ⟨d, hle, hd, hc', c, hmem⟩

private def Avoids (f : ℕ → ℕ) (s : Stage) : Prop :=
  ∃ g ∈ s.1, g 0 ≠ 0 ∧ (∀ n, g (row n (f n)) = 0) ∧
    ¬ EventuallyLeNat (fun k ↦ (g k).natAbs) f

private theorem avoid {s : Stage} (hs : Valid s) (hc : Small s) (f : ℕ → ℕ) :
    ∃ d : Stage, s ≤ d ∧ Valid d ∧ Small d ∧ Avoids f d := by
  classical
  obtain ⟨b, hf, hb⟩ := bound hs hc f
  let F (k : ℕ) := decide (∃ n, k = row n (f n))
  have hF : F ∈ patterns := by
    intro n i j hi hj
    obtain ⟨a, ha⟩ := of_decide_eq_true hi
    obtain ⟨b, hb⟩ := of_decide_eq_true hj
    obtain ⟨rfl, h₁⟩ := Nat.pair_eq_pair.mp (Nat.succ.inj ha)
    obtain ⟨rfl, h₂⟩ := Nat.pair_eq_pair.mp (Nat.succ.inj hb)
    exact h₁.trans h₂.symm
  let u : Short := ⟨fun k ↦ if k = 0 then 1 else 0, 1, fun k hk ↦ ite_eq_right (by omega)⟩
  obtain ⟨x, hx⟩ := good_exists hc.1 hc.2 hs.robust b u ⟨1, one_ne_zero⟩ 1 ⟨F, hF⟩
  obtain ⟨d, hle, hd, hc', hg⟩ := adjoin hs hc hb hx
  refine ⟨d, hle, hd, hc', _, hg, ?_, ?_, ?_⟩
  · simp [proposal, mask, u]
  · intro n
    have hm : F (row n (f n)) = true := decide_eq_true ⟨n, rfl⟩
    simp [proposal, mask, u, hm, show row n (f n) ≠ 0 from Nat.succ_ne_zero _]
  rintro ⟨N, hN⟩
  obtain ⟨k, hk, hbig⟩ := hx.2 0 N
  have hle : N ≤ row 0 k := hk.trans ((Nat.right_le_pair 0 k).trans (Nat.le_succ _))
  exact hbig.not_ge ((hN _ hle).trans (hf _))

private abbrev Task := (ℕ → ℕ) × Covers

private def Solves (q : Task) (s : Stage) : Prop :=
  (∃ c, hit q.1 c ∈ s.2) ∧ Avoids q.1 s ∧ Handles q.2 s

private theorem Solves.mono {q : Task} {s t : Stage} (hs : Solves q s) (hle : s ≤ t) :
    Solves q t := by
  obtain ⟨⟨c, hc⟩, ⟨g, hg, h⟩, hU⟩ := hs
  refine ⟨⟨c, hle.2 hc⟩, ⟨g, hle.1 hg, h⟩, ?_⟩
  rcases hU with ⟨n, a, ha, hn⟩ | ⟨f, hf⟩
  · exact Or.inl ⟨n, a, hle.1 ha, hn⟩
  exact Or.inr ⟨f, hle.2 hf⟩

private theorem solve {s : Stage} (hs : Valid s) (hc : Small s) (q : Task) :
    ∃ d : Stage, s ≤ d ∧ Valid d ∧ Small d ∧ Solves q d := by
  obtain ⟨a, ha, hva, hca, c, hm⟩ := prefix_step hs hc q.1
  obtain ⟨b, hb, hvb, hcb, g, hg, h⟩ := avoid hva hca q.1
  obtain ⟨d, hd, hvd, hcd, hu⟩ := select hvb hcb q.2
  exact ⟨d, ha.trans (hb.trans hd), hvd, hcd, ⟨c, hd.2 (hb.2 hm)⟩,
    ⟨g, hd.1 hg, h⟩, hu⟩

private def join {A : Type} (s : A → Stage) : Stage :=
  (insert 0 (⋃ i, (s i).1), ⋃ i, (s i).2)

private theorem le_join {A : Type} (s : A → Stage) (i : A) : s i ≤ join s :=
  ⟨fun _ h ↦ Or.inr (mem_iUnion.mpr ⟨i, h⟩), fun _ h ↦ mem_iUnion.mpr ⟨i, h⟩⟩

private theorem small_join {A : Type} [Countable A] {s : A → Stage} (hc : ∀ i, Small (s i)) :
    Small (join s) :=
  ⟨(countable_iUnion fun i ↦ (hc i).1).insert _, countable_iUnion fun i ↦ (hc i).2⟩

private theorem valid_join {A : Type} [LinearOrder A] {s : A → Stage} (hv : ∀ i, Valid (s i))
    (hm : Monotone s) : Valid (join s) := by
  have h0 : 0 ∈ (join s).1 := mem_insert ..
  refine ⟨h0, ?_, ?_, ?_, ?_⟩
  · intro x hx y hy
    rcases hx with h | h
    · simpa [h] using hy
    rcases hy with h' | h'
    · simpa [h'] using (show x ∈ (join s).1 from Or.inr h)
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    obtain ⟨j, hj⟩ := mem_iUnion.mp h'
    exact (le_join s (max i j)).1 ((hv _).add _ ((hm (le_max_left _ _)).1 hi)
      _ ((hm (le_max_right _ _)).1 hj))
  · intro x hx
    rcases hx with h | h
    · simpa [h] using h0
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact (le_join s i).1 ((hv i).neg _ hi)
  · intro x hx hne
    rcases hx with h | h
    · exact (hne h).elim
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact (hv i).rows _ hi hne
  intro O hO
  obtain ⟨i, hi⟩ := mem_iUnion.mp hO
  have aux (x : Word) (hx : x ∈ (join s).1) : ∃ j, x ∈ (s j).1 ∧ Robust (s j).1 O.val := by
    rcases hx with h | h
    · exact ⟨i, h.symm ▸ (hv i).zero, (hv i).robust _ hi⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact ⟨max i j, (hm (le_max_right _ _)).1 hj,
      (hv _).robust _ ((hm (le_max_left _ _)).2 hi)⟩
  constructor
  · intro x hx
    obtain ⟨j, hj, hr⟩ := aux x hx
    exact hr.1 hj
  intro x hx
  obtain ⟨j, hj, hr⟩ := aux x hx
  exact hr.2 _ hj

/-- Countable predecessor sets allow all the open requirements to be treated together. -/
private theorem construct {A : Type} (q : A → Task) (hc : #A ≤ ℵ₁) :
    ∃ s : Stage, Valid s ∧ ∀ i, Solves (q i) s := by
  classical
  obtain ⟨_, _, ho⟩ := exists_ord_eq_type_lt A
  have hct (i : A) : Countable (Iio i) :=
    mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp ((mk_Iio_lt i ho).trans_le hc))
  have step (i : A) (s : Iio i → Stage)
      (hs : ∀ j, Valid (s j) ∧ Small (s j)) (hm : Monotone s) :
      ∃ d : Stage, join s ≤ d ∧ Valid d ∧ Small d ∧ Solves (q i) d :=
    solve (valid_join (fun j ↦ (hs j).1) hm) (small_join fun j ↦ (hs j).2) _
  choose! next hnext using step
  let make (i : A) (s : ∀ j, j < i → Stage) := next i fun j ↦ s j j.property
  let t : A → Stage := wellFounded_lt.fix make
  have ht (i) : Valid (t i) ∧ Small (t i) ∧ Solves (q i) (t i) ∧ ∀ j, j < i → t j ≤ t i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      have hm : Monotone (fun j : Iio i ↦ t j) := by
        intro j k hjk
        rcases hjk.eq_or_lt with rfl | h
        · exact le_rfl
        exact (ih k k.property).2.2.2 _ h
      obtain ⟨hle, hv, hsmall, hq⟩ := hnext i (fun j ↦ t j)
        (fun j ↦ ⟨(ih j j.property).1, (ih j j.property).2.1⟩) hm
      have he : t i = make i (fun j _ ↦ t j) := wellFounded_lt.fix_eq make i
      rw [he]
      exact ⟨hv, hsmall, hq, fun j hj ↦
        (le_join (fun k : Iio i ↦ t k) ⟨j, hj⟩).trans hle⟩
  have hm : Monotone t := by
    intro i j hij
    rcases hij.eq_or_lt with rfl | h
    · exact le_rfl
    exact (ht j).2.2.2 _ h
  exact ⟨join t, valid_join (fun i ↦ (ht i).1) hm,
    fun i ↦ (ht i).2.2.1.mono (le_join t i)⟩

private theorem tasks_small : #Task ≤ 𝔠 := by
  have ho : #OpenSet ≤ 𝔠 := by
    let := borel Word
    have : BorelSpace Word := ⟨rfl⟩
    have := (countable_countableBasis Word).to_subtype
    have h := MeasurableSpace.cardinal_measurableSet_le_continuum
      (s := countableBasis Word) (mk_le_aleph0.trans aleph0_le_continuum)
    rw [← (isBasis_countableBasis Word).borel_eq_generateFrom] at h
    exact (mk_le_mk_of_subset (show {s : Set Word | IsOpen s} ⊆
      {s : Set Word | MeasurableSet s} from fun U hs ↦
        (show IsOpen U from hs).measurableSet)).trans h
  have hseq {Y : Type} (h : #Y ≤ 𝔠) : #(ℕ → Y) ≤ 𝔠 := by
    rw [mk_arrow, lift_id, lift_id, mk_nat]
    exact (power_le_power_right h).trans continuum_power_aleph0.le
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le aleph0_le_continuum (hseq (mk_nat.le.trans aleph0_le_continuum))
    (hseq (hseq ho))

private theorem menger {s : Stage} (hs : Valid s) (hh : ∀ U, Handles U s) :
    IsMengerSpace s.1 := by
  classical
  intro C hC
  have rows (n : ℕ) : ∃ V : ℕ → OpenSet,
      (∀ k, (Subtype.val : s.1 → Word) ⁻¹' (V k).val ∈ C n) ∧
      ∀ x ∈ s.1, ∃ k, x ∈ (V k).val := by
    obtain ⟨T, ht, ht', he⟩ := isOpen_sUnion_countable (C n) (hC n).isOpen
    have hcov (x : s.1) : x ∈ ⋃₀ T := by
      rw [he]
      exact mem_sUnion.mpr ((hC n).covers x)
    obtain ⟨U, hu, -⟩ := mem_sUnion.mp (hcov ⟨0, hs.zero⟩)
    obtain ⟨g, hg⟩ := ht.exists_eq_range ⟨U, hu⟩
    have hmem (k) : g k ∈ C n := ht' (hg.symm ▸ mem_range_self k)
    choose V ho hV using fun k ↦ isOpen_induced_iff.mp ((hC n).isOpen _ (hmem k))
    refine ⟨fun k ↦ ⟨V k, ho k⟩, fun k ↦ by simpa only [hV] using hmem k, ?_⟩
    intro x hx
    obtain ⟨W, hw, hmem⟩ := mem_sUnion.mp (hcov ⟨x, hx⟩)
    rw [hg] at hw
    obtain ⟨k, rfl⟩ := hw
    rw [← hV k] at hmem
    exact ⟨k, hmem⟩
  choose V hV hcov using rows
  rcases hh V with ⟨n, h, hm, hn⟩ | ⟨f, hf⟩
  · obtain ⟨k, hk⟩ := hcov n h hm
    exact (hn k hk).elim
  let W (n k) := (Subtype.val : s.1 → Word) ⁻¹' (V n k).val
  let D (n : ℕ) := W n '' (↑(insert 0 (f n)) : Set ℕ)
  have hD (n) : D n ⊆ C n := image_subset_iff.mpr fun k _ ↦ hV n k
  refine ⟨D, fun n ↦ ⟨(Finset.finite_toSet _).image _, hD n⟩,
    ⟨⟨?_, ?_, ?_⟩, ?_⟩⟩
  · exact ⟨_, mem_iUnion.mpr ⟨0, 0, Finset.mem_insert_self .., rfl⟩⟩
  · intro x
    obtain ⟨n, hn⟩ := mem_iUnion.mp ((hs.robust _ hf).1 x.property)
    obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp hn
    exact ⟨W n k, mem_iUnion.mpr ⟨n, k, Finset.mem_insert_of_mem hk, rfl⟩, hx⟩
  · intro h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact (hC n).not_univ (hD n hn)
  intro U h
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact (hC n).isOpen U (hD n hn)

private theorem not_rothberger {s : Stage} (hs : Valid s) (ha : ∀ f, Avoids f s) :
    ¬ IsRothbergerSpace s.1 := by
  let U (n k : ℕ) := {x : s.1 | x.val 0 = 0 ∨ x.val (row n k) ≠ 0}
  have hcov (n : ℕ) : range (U n) ∈ openCovers s.1 := by
    refine ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩
    · intro x
      by_cases h : x.val 0 = 0
      · exact ⟨_, mem_range_self 0, Or.inl h⟩
      obtain ⟨k, hk⟩ := hs.rows _ x.property (fun he ↦ h (congrFun he 0)) n
      exact ⟨_, mem_range_self k, Or.inr hk⟩
    · rintro ⟨k, hk⟩
      obtain ⟨g, hg, hg0, hrow, -⟩ := ha (fun _ ↦ k)
      have hm : (⟨g, hg⟩ : s.1) ∈ U n k := hk.symm ▸ mem_univ _
      exact (hm.resolve_left hg0) (hrow n)
    · rintro _ ⟨k, rfl⟩
      have hproj (i) : Continuous (fun x : s.1 ↦ x.val i) :=
        (continuous_apply i).comp continuous_subtypeVal
      exact ((isOpen_discrete {0}).preimage (hproj 0)).union
        ((isOpen_discrete {z : ℤ | z ≠ 0}).preimage (hproj (row n k)))
  intro h
  obtain ⟨V, hv, hv'⟩ := h (fun n ↦ range (U n)) hcov
  choose f hf using hv
  obtain ⟨g, hg, hg0, hrow, -⟩ := ha f
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hv'.covers ⟨g, hg⟩
  rw [← hf n] at hn
  exact (hn.resolve_left hg0) (hrow n)

/-- TBE-OP-4288. Under CH, an unbounded Menger subgroup of the Baer–Specker group
can have strong measure zero without being Rothberger. -/
public theorem exists_subgroup (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SelectionAndReals.SMZMengerUnboundedNonRothbergerSubgroupOfIntPowNat := by
  obtain ⟨s, hs, h⟩ := construct id (tasks_small.trans hch.le)
  let trivialCover : Covers := fun _ _ ↦ ⟨univ, isOpen_univ⟩
  have ha (f) : Avoids f s := (h (f, trivialCover)).2.1
  refine ⟨s.1, ⟨hs.zero, hs.add, hs.neg⟩, ?_, menger hs (fun V ↦ (h (0, V)).2.2), ?_,
    not_rothberger hs ha⟩
  · intro m
    obtain ⟨c, hc⟩ := (h (m, trivialCover)).1
    refine ⟨c, fun x hx ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp ((hs.robust _ hc).1 hx)
    exact ⟨n, fun k hk ↦ mem_iInter₂.mp hn k (Finset.mem_range.mpr hk)⟩
  intro f
  obtain ⟨g, hg, -, -, hu⟩ := ha f
  exact ⟨g, hg, hu⟩

end TopologyByExample.OpenProblems.Resolved.RowSubgroup
