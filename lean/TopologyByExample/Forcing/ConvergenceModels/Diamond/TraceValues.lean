/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiamondModels.SacksRead
public import TopologyByExample.Forcing.Sequence.Nodes
import TopologyByExample.Forcing.Model.DependentChoice
import TopologyByExample.Forcing.PartitionForcing.Nodes

/-!
# Perfect trees with prescribed values

The function read from a binary sequence uses only the bits at the codes of the pairs `(n, i)` with
`i < n`. So the bits at these places can be fixed while the others stay free, which gives a perfect
tree. We choose the fixed bits such that the function takes each value at infinitely many members of
each set of a given countable family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceIteration

open TransitiveModel DiamondModels Runs

variable {V : Set ZFSet.{u}} [TransitiveModel V] {π y : ZFSet.{u}}

omit [TransitiveModel V] in
/-- A finite binary sequence has an extension of given length with given bits at the new places. -/
theorem exists_bits {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs) {N : ℕ} (hN : dom s = zfNat N)
    {h : ℕ → ZFSet.{u}} (hh : ∀ j, h j ∈ zfNat 2) {L : ℕ} (hL : N ≤ L) :
    ∃ t ∈ rndBinSeqs, dom t = zfNat L ∧ s ⊆ t ∧ (∀ j < L, N ≤ j → ZFSet.pair (zfNat j) (h j) ∈ t) ∧
      ∀ j b, ZFSet.pair (zfNat j) b ∈ t → ZFSet.pair (zfNat j) b ∈ s ∨ b = h j := by
  induction L, hL using Nat.le_induction with
  | base => exact ⟨s, hs, hN, fun _ h ↦ h, fun j h1 h2 ↦ by omega, fun j b h ↦ .inl h⟩
  | succ L hNL ih =>
    obtain ⟨t, ht, hd, hst, h1, h2⟩ := ih
    have hhw : h L ∈ ZFSet.omega := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (hh L)
    refine ⟨snoc t (h L), snoc_mem_rndBinSeqs ht (hh L), ?_, hst.trans (subset_snoc t _),
      fun j hj hNj ↦ ?_, fun j b hb ↦ ?_⟩
    · rw [dom_snoc (rndBinSeqs_subset_finSeqs ht) hhw, hd]
      rfl
    · rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
      · exact subset_snoc t _ (h1 j hj hNj)
      · exact mem_snoc.mpr (.inl (hd ▸ rfl))
    · rcases mem_snoc.mp hb with hb | hb
      · rw [hd] at hb
        obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp hb
        exact .inr (zfNat_injective h3 ▸ rfl)
      · exact h2 j b hb

/-- The tree of the binary sequences which agree with `y` at the codes of the pairs `(n, i)` with
`i < n`. -/
noncomputable def agree (π y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∀ n ∈ ZFSet.omega, ∀ i ∈ n, ∀ j ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair n i) j ∈ π → ∀ b ∈ zfNat 2, ∀ c ∈ zfNat 2, ZFSet.pair j b ∈ t →
      ZFSet.pair j c ∈ y → b = c) rndBinSeqs

theorem agree_mem (hπ : π ∈ V) (hy : y ∈ V) : agree π y ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h2 : zfNat.{u} 2 ∈ V := trans hw (zfNat_mem_omega 2)
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  unfold agree
  generalize zfNat.{u} 2 = o at *
  exact sep_mem_of_definable (by zfdef) hB

variable (hπ : ∀ a b c : ℕ, ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat.{u} c) ∈ π ↔
  c = Nat.pair a b)

include hπ

omit [TransitiveModel V] in
theorem mem_agree {t : ZFSet.{u}} : t ∈ agree π y ↔ t ∈ rndBinSeqs ∧ ∀ n i : ℕ, i < n →
    ∀ b ∈ zfNat 2, ∀ c ∈ zfNat 2, ZFSet.pair (zfNat (Nat.pair n i)) b ∈ t →
      ZFSet.pair (zfNat (Nat.pair n i)) c ∈ y → b = c := by
  refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨fun h n i hi ↦ ?_, fun h n hn i hi j hj hij ↦
    ?_⟩)
  · exact h _ (zfNat_mem_omega n) _ (zfNat_mem_iff.mpr hi) _ (zfNat_mem_omega _)
      ((hπ _ _ _).mpr rfl)
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨i, hin, rfl⟩ := mem_zfNat_nat_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain rfl := (hπ _ _ _).mp hij
    exact h n i hin

/-- The sequences which agree with a partial function form a perfect tree. -/
theorem isSacksTree_agree (hπV : π ∈ V) (hy : y ∈ V)
    (hyf : ∀ j b c, ZFSet.pair j b ∈ y → ZFSet.pair j c ∈ y → b = c) :
    IsSacksTree V (agree π y) := by
  refine ⟨agree_mem hπV hy, ZFSet.sep_subset, (mem_agree hπ).mpr ⟨empty_mem_rndBinSeqs,
    fun n i _ b _ c _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, fun t ht s hs hst ↦ ?_, fun t ht ↦ ?_⟩
  · obtain ⟨htB, h⟩ := (mem_agree hπ).mp ht
    refine (mem_agree hπ).mpr ⟨?_, fun n i hi b hb c hc h1 ↦ h n i hi b hb c hc (hst h1)⟩
    obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m, -, hf'⟩ := exists_isFunc_of_mem_rndBinSeqs htB
    refine PartitionForcing.node_of_isFunc (n := n) ⟨fun p hp ↦ ?_, hf.2⟩
    obtain ⟨a, ha, b, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hf'.1 (hst hp))).2⟩
  · obtain ⟨htB, h⟩ := (mem_agree hπ).mp ht
    obtain ⟨N, hN, -⟩ := exists_isFunc_of_mem_rndBinSeqs htB
    classical
    let f (j : ℕ) : ZFSet.{u} :=
      if h : ∃ b ∈ zfNat 2, ZFSet.pair (zfNat j) b ∈ y then h.choose else ∅
    have hf2 (j : ℕ) : f j ∈ zfNat 2 := by
      unfold f
      split_ifs with h
      exacts [h.choose_spec.1, empty_mem_zfNat_two]
    have hfy {j : ℕ} {c : ZFSet.{u}} (hc : c ∈ zfNat 2) (h : ZFSet.pair (zfNat j) c ∈ y) :
        f j = c := by
      have h' : ∃ b ∈ zfNat 2, ZFSet.pair (zfNat j) b ∈ y := ⟨c, hc, h⟩
      unfold f
      rw [dite_eq_left h']
      exact hyf _ _ _ h'.choose_spec.2 h
    have hNp : N ≤ Nat.pair N N := Nat.left_le_pair N N
    obtain ⟨v, hv, hd, htv, -, hval⟩ := exists_bits htB hN hf2 hNp
    have hvA : v ∈ agree π y := (mem_agree hπ).mpr ⟨hv, fun n i hi b hb c hc h1 h2 ↦ by
      rcases hval _ _ h1 with h1 | rfl
      exacts [h n i hi b hb c hc h1 h2, hfy hc h2]⟩
    have hsn {b : ZFSet.{u}} (hb : b ∈ zfNat 2) : snoc v b ∈ agree π y := by
      refine (mem_agree hπ).mpr ⟨snoc_mem_rndBinSeqs hv hb, fun n i hi b' hb' c hc h1 h2 ↦ ?_⟩
      rcases mem_snoc.mp h1 with h1 | h1
      · rw [hd] at h1
        have h3 := zfNat_injective (ZFSet.pair_inj.mp h1).1
        obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp h3
        exact (hi.ne rfl).elim
      · exact ((mem_agree hπ).mp hvA).2 n i hi b' hb' c hc h1 h2
    exact ⟨v, hvA, htv, hsn empty_mem_zfNat_two, hsn zfNat_one_mem_two⟩

/-- **A perfect tree with prescribed values.** Along each branch of the tree the function which is
read takes each value at infinitely many members of each set of the countable family. -/
theorem exists_tree_values (hπV : π ∈ V) {I Y : ZFSet.{u}} (hI : I ∈ V) (hIc : IsCountableIn V I)
    (hY : Y ∈ V) (hinf : ∀ i ∈ I, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧
      ZFSet.pair i n ∈ Y) : ∃ T, IsSacksTree V T ∧ ∀ i ∈ I, ∀ l ∈ ZFSet.omega,
        ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ ZFSet.pair i n ∈ Y ∧
          ∀ t ∈ T, ∀ k ∈ ZFSet.omega, Tr (showsBlock π) t n k → k = l := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hSh := showsBlock_mem hπV
  let J := ZFSet.prod I (ZFSet.prod ZFSet.omega.{u} ZFSet.omega)
  have hJ : J ∈ V := prod_mem hI (prod_mem hw hw)
  obtain ⟨c, hc, hcf⟩ : IsCountableIn V J := isCountableIn_prod hI (prod_mem hw hw) hIc
    (isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega)
  let Met (i l m t : ZFSet.{u}) : Prop := ∃ n ∈ ZFSet.omega, m ∈ n ∧ l ∈ n ∧ ZFSet.pair i n ∈ Y ∧
    ZFSet.pair t (ZFSet.pair n l) ∈ showsBlock π
  obtain ⟨g, hg, hgf, -, hstep⟩ := exists_sequence_of_definable hB empty_mem_rndBinSeqs
    (R := fun k s t ↦ s ⊆ t ∧ ∀ i ∈ I, ∀ l ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair i (ZFSet.pair l m)) k ∈ c → Met i l m t)
    (by unfold Met; zfdef) fun k hk s hs ↦ by
      by_cases h : ∃ i ∈ I, ∃ l ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair i (ZFSet.pair l m)) k ∈ c
      swap
      · push Not at h
        exact ⟨s, hs, fun _ h ↦ h, fun i hi l hl m hm h' ↦ (h i hi l hl m hm h').elim⟩
      obtain ⟨i, hi, l, hl, m, hm, hk'⟩ := h
      obtain ⟨N, hN, -⟩ := exists_isFunc_of_mem_rndBinSeqs hs
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨n, hn, hmn, hnY⟩ := hinf i hi _ (zfNat_mem_omega (max (max l m) N))
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hmn := zfNat_mem_iff.mp hmn
      have hln : l < n := by omega
      obtain ⟨t, ht, -, hst, h1, -⟩ := exists_bits hs hN
        (h := fun j ↦ if j = Nat.pair n l then zfNat 1 else ∅) (fun j ↦ by
          split_ifs
          exacts [zfNat_one_mem_two, empty_mem_zfNat_two]) (L := Nat.pair n l + 1)
        (by have := Nat.left_le_pair n l; omega)
      have hNp (i : ℕ) : N ≤ Nat.pair n i := by
        have := Nat.left_le_pair n i
        omega
      refine ⟨t, ht, hst, fun i' hi' l' hl' m' hm' h' ↦ ?_⟩
      have h3 := hcf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi', ZFSet.pair_mem_prod.mpr ⟨hl', hm'⟩⟩) _
        (ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hl, hm⟩⟩) k hk h' hk'
      obtain ⟨rfl, h4⟩ := ZFSet.pair_inj.mp h3
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
      refine ⟨_, hn, zfNat_mem_iff.mpr (by omega), zfNat_mem_iff.mpr hln, hnY,
        (tr_showsBlock hπ ht n l).mpr ⟨fun j hj ↦ ?_, .inr ⟨hln, ?_⟩⟩⟩
      · have h5 := Nat.pair_lt_pair_right n hj
        have h6 := h1 (Nat.pair n j) (by omega) (hNp j)
        rwa [ite_eq_right h5.ne] at h6
      · have h6 := h1 (Nat.pair n l) (by omega) (hNp l)
        rwa [ite_eq_left rfl] at h6
  -- The union of the sequence.
  have hgk {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : apply g k ∈ rndBinSeqs :=
    apply_mem_codomain hgf hk
  have hmono {a b : ℕ} (hab : a ≤ b) : apply g (zfNat a) ⊆ apply g (zfNat b) := by
    induction b, hab using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ b _ ih => exact ih.trans (hstep _ (zfNat_mem_omega b)).1
  let y := ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega, ∃ t ∈ rndBinSeqs, ZFSet.pair k t ∈ g ∧ z ∈ t)
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega)
  have hy : y ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hw hw)
  have my {z : ZFSet.{u}} (hz : z ∈ y) : ∃ k : ℕ, z ∈ apply g (zfNat k) := by
    obtain ⟨-, k, hk, t, -, hkt, hz⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, (apply_eq_of_mem (isFunction_of_isFunc hgf) hkt) ▸ hz⟩
  have hty {k : ℕ} : apply g (zfNat k) ⊆ y := fun z hz ↦ by
    have hk := zfNat_mem_omega.{u} k
    obtain ⟨n, -, hf⟩ := exists_isFunc_of_mem_rndBinSeqs (hgk hk)
    refine ZFSet.mem_sep.mpr ⟨?_, _, hk, _, hgk hk, pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ hk), hz⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha,
      isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩
  have hyf : ∀ j b c, ZFSet.pair j b ∈ y → ZFSet.pair j c ∈ y → b = c := fun j b c h1 h2 ↦ by
    obtain ⟨k, h1⟩ := my h1
    obtain ⟨k', h2⟩ := my h2
    exact (finSeqs_isFunction (rndBinSeqs_subset_finSeqs (hgk (zfNat_mem_omega (max k k'))))).2
      _ _ _ (hmono (le_max_left _ _) h1) (hmono (le_max_right _ _) h2)
  refine ⟨_, isSacksTree_agree hπ hπV hy hyf, fun i hi l hl m hm ↦ ?_⟩
  have hiJ : ZFSet.pair i (ZFSet.pair l m) ∈ J :=
    ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hl, hm⟩⟩
  obtain ⟨k, hk, -⟩ := hcf.1.2 _ hiJ
  have hkw := (ZFSet.pair_mem_prod.mp (hcf.1.1 hk)).2
  obtain ⟨n, hn, hmn, hln, hnY, hs⟩ := (hstep k hkw).2 i hi l hl m hm hk
  refine ⟨n, hn, hmn, hnY, fun t ht k' hk' htk ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkw
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk'
  have hln := zfNat_mem_iff.mp hln
  obtain ⟨htB, hta⟩ := (mem_agree hπ).mp ht
  obtain ⟨h1, h2⟩ := (tr_showsBlock hπ (hgk (zfNat_mem_omega (k + 1))) n l).mp hs
  obtain ⟨h3, h4⟩ := (tr_showsBlock hπ htB n k').mp htk
  have h2 := (h2.resolve_left hln.ne).2
  refine congrArg _ (le_antisymm (not_lt.mp fun h ↦ ?_) (not_lt.mp fun h ↦ ?_))
  · exact empty_ne_zfNat_one (hta n l hln _ empty_mem_zfNat_two _ zfNat_one_mem_two (h3 l h)
      (hty h2))
  · exact empty_ne_zfNat_one (hta n k' (h.trans hln) _ zfNat_one_mem_two _ empty_mem_zfNat_two
      (h4.resolve_left (h.trans hln).ne).2 (hty (h1 k' h))).symm

end TopologyByExample.Forcing.TraceIteration
