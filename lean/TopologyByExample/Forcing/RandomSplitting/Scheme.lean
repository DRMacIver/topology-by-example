/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.PartitionForcing.Rows
public import TopologyByExample.Forcing.RandomSplitting.Cover
public import TopologyByExample.Forcing.Sequence.Nodes
import TopologyByExample.Forcing.HigherSouslin.Cardinals
import TopologyByExample.Forcing.HigherSouslin.Chains
import TopologyByExample.Forcing.HigherSouslin.Distributive
import TopologyByExample.Forcing.HigherSouslin.GenericTree
import TopologyByExample.Forcing.HigherSouslin.LowerBounds
import TopologyByExample.Forcing.HigherSouslin.Model
import TopologyByExample.Forcing.HigherSouslin.Poset
import TopologyByExample.Forcing.HigherSouslin.PosetSize
import TopologyByExample.Forcing.HigherSouslin.Sealing
import TopologyByExample.Forcing.HigherSouslin.Sentence
import TopologyByExample.Forcing.HigherSouslin.Sequences
import TopologyByExample.Forcing.HigherSouslin.SmallForcing
import TopologyByExample.Forcing.HigherSouslin.Souslin

/-!
# Spreads from partitions into closed sets

Let Cantor space be the union of `ℵ₁` disjoint closed sets which are nowhere dense in a perfect
tree `T`. By recursion along the finite binary sequences we choose for each `t` a branch `x_t` of
`T` and an initial segment `q_t` of `x_t`. The branch of `t⌢0` is `x_t`. The initial segment of
`t⌢1` extends `q_t` and is not an initial segment of a member of the closed set of `x_t`. For each
closed set `C` and each `s`, if `k` is large enough then `q_t` is not an initial segment of a
member of `C`, for `t = s⌢0^k⌢1`. So the relation `q_t ∈ C` is a spread.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

variable {K : Set ZFSet.{u}} [TransitiveModel K]

private theorem snoc_inj {s t b c : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) (ht : t ∈ rndBinSeqs.{u})
    (hd : dom s = dom t) (h : snoc s b = snoc t c) : s = t ∧ b = c := by
  have hst : s ⊆ snoc t c := fun _ hp ↦ h ▸ subset_snoc _ _ hp
  have hbt : ZFSet.pair (dom s) b ∈ snoc t c := h ▸ mem_snoc.mpr (.inl rfl)
  have hs' : s ⊆ t := fun p hp ↦ (mem_snoc.mp (hst hp)).elim (fun h ↦ by
    have : dom t ∈ dom s := mem_dom.mpr ⟨c, h ▸ hp⟩
    exact (ZFSet.mem_irrefl _ (hd ▸ this)).elim) id
  refine ⟨finSeqs_eq_of_subset_dom (node_fin hs) (node_fin ht) hs' (hd ▸ fun _ h ↦ h), ?_⟩
  rcases mem_snoc.mp hbt with h | h
  · exact (ZFSet.pair_inj.mp h).2
  · exact (ZFSet.mem_irrefl _ (hd ▸ mem_dom.mpr ⟨_, h⟩)).elim

/-- **Recursion along the finite binary sequences.** -/
private theorem exists_tree_recursion {S a : ZFSet.{u}} (hS : S ∈ K) (ha : a ∈ S)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 K R)
    (htot : ∀ b ∈ zfNat.{u} 2, ∀ x ∈ S, ∃ y ∈ S, R b x y) :
    ∃ h ∈ K, ZFSet.IsFunc rndBinSeqs.{u} S h ∧ apply h ∅ = a ∧
      ∀ t ∈ rndBinSeqs.{u}, ∀ b ∈ zfNat.{u} 2, R b (apply h t) (apply h (snoc t b)) := by
  have hB := rndBinSeqs_mem (M := K)
  have h2 : zfNat.{u} 2 ∈ K := trans omega_mem (zfNat_mem_omega 2)
  have haK := trans hS ha
  have hF := funsIn_mem (M := K) hB hS
  have hsn := definable_snoc (V := K)
  let Q (n f g : ZFSet.{u}) : Prop := ∀ t ∈ rndBinSeqs.{u}, dom t = n → ∀ b ∈ zfNat.{u} 2,
    ∃ x ∈ S, ∃ y ∈ S, ZFSet.pair t x ∈ f ∧ ZFSet.pair (snoc t b) y ∈ g ∧ R b x y
  have hQ : Definable3 K Q := by
    dsimp only [Q]
    zfdef [hR, hsn]
    exact fun _ ha _ hb ↦ extBin_mem ha hb
  let f₀ := ZFSet.prod rndBinSeqs.{u} {a}
  have hf₀ : f₀ ∈ funsIn K rndBinSeqs.{u} S := by
    refine (mem_funsIn hB hS).mpr ⟨prod_mem hB (singleton_mem haK), fun z hz ↦ ?_, fun t ht ↦
      ⟨a, ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_singleton.mpr rfl⟩,
        fun y hy ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨t, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_singleton.mp hb ▸ ha⟩
  obtain ⟨F, hFK, hFf, hF0, hFs⟩ := exists_sequence_of_definable hF hf₀ hQ fun n hn f hf ↦ by
    obtain ⟨hfK, hff⟩ := (mem_funsIn hB hS).mp hf
    let Good (t' y : ZFSet.{u}) : Prop := ∀ t ∈ rndBinSeqs.{u}, ∀ b ∈ zfNat.{u} 2, dom t = n →
      t' = snoc t b → ∃ x ∈ S, ZFSet.pair t x ∈ f ∧ R b x y
    have hnK : n ∈ K := trans omega_mem hn
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (P := Good) hB hS (by
      dsimp only [Good]
      zfdef [hR, hsn]) fun t' ht' ↦ by
        by_cases hex : ∃ t ∈ rndBinSeqs.{u}, ∃ b ∈ zfNat.{u} 2, dom t = n ∧ t' = snoc t b
        · obtain ⟨t, ht, b, hb, hd, rfl⟩ := hex
          obtain ⟨y, hy, h⟩ := htot b hb _ (apply_mem_codomain hff ht)
          refine ⟨y, hy, fun s hs c hc hd' he ↦ ?_⟩
          obtain ⟨rfl, rfl⟩ := snoc_inj ht hs (hd.trans hd'.symm) he
          exact ⟨_, apply_mem_codomain hff ht, pair_apply_mem (isFunction_of_isFunc hff)
            ((dom_eq_of_isFunc hff).symm ▸ ht), h⟩
        · exact ⟨a, ha, fun t ht b hb hd he ↦ (hex ⟨t, ht, b, hb, hd, he⟩).elim⟩
    refine ⟨g, (mem_funsIn hB hS).mpr ⟨hg, hgf⟩, fun t ht hd b hb ↦ ?_⟩
    have htb := snoc_mem_rndBinSeqs ht hb
    obtain ⟨x, hx, htx, h⟩ := hgs _ htb t ht b hb hd rfl
    exact ⟨x, hx, _, apply_mem_codomain hgf htb, htx,
      pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ htb), h⟩
  have hFi := isFunction_of_isFunc hFf
  have hFn {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      ZFSet.IsFunc rndBinSeqs.{u} S (apply F n) ∧ ZFSet.pair n (apply F n) ∈ F :=
    ⟨((mem_funsIn hB hS).mp (apply_mem_codomain hFf hn)).2,
      pair_apply_mem hFi ((dom_eq_of_isFunc hFf).symm ▸ hn)⟩
  obtain ⟨h, hh, hhf, hhs⟩ := exists_selector_of_definable (M := K) hB hS
    (P := fun t y ↦ ∃ g ∈ funsIn K rndBinSeqs.{u} S, ZFSet.pair (dom t) g ∈ F ∧ ZFSet.pair t y ∈ g)
    (by zfdef) fun t ht ↦ by
      obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs ht
      have h' := hFn (hn ▸ zfNat_mem_omega n : dom t ∈ ZFSet.omega.{u})
      exact ⟨_, apply_mem_codomain h'.1 ht, _,
        apply_mem_codomain hFf (hn ▸ zfNat_mem_omega n), h'.2, pair_apply_mem
          (isFunction_of_isFunc h'.1) ((dom_eq_of_isFunc h'.1).symm ▸ ht)⟩
  have hdω {t : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u}) : dom t ∈ ZFSet.omega.{u} := by
    obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs ht
    exact hn ▸ zfNat_mem_omega n
  have hval {t : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u}) :
      ZFSet.pair t (apply h t) ∈ apply F (dom t) := by
    obtain ⟨g, -, hg, h'⟩ := hhs t ht
    exact apply_eq_of_mem hFi hg ▸ h'
  have hval' {t y : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u}) (hy : ZFSet.pair t y ∈ apply F (dom t)) :
      apply h t = y := (isFunction_of_isFunc (hFn (hdω ht)).1).2 _ _ _ (hval ht) hy
  refine ⟨h, hh, hhf, hval' empty_mem_rndBinSeqs ?_, fun t ht b hb ↦ ?_⟩
  · have hd : dom (∅ : ZFSet.{u}) = ∅ := by
      ext x
      simp [mem_dom]
    rw [hd, hF0]
    exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_rndBinSeqs, ZFSet.mem_singleton.mpr rfl⟩
  · obtain ⟨x, -, y, -, hx, hy, h'⟩ := hFs _ (hdω ht) t ht rfl b hb
    rw [hval' ht hx, hval' (snoc_mem_rndBinSeqs ht hb) (y := y) ?_]
    · exact h'
    · rwa [dom_snoc (node_fin ht) (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb)]

/-- The union of an increasing sequence of finite binary sequences. -/
private theorem exists_union {f : ZFSet.{u}} (hf : f ∈ K)
    (hff : ZFSet.IsFunc ZFSet.omega rndBinSeqs.{u} f)
    (hinc : ∀ i : ℕ, apply f (zfNat i) ⊆ apply f (zfNat (i + 1)))
    (hd : ∀ i : ℕ, zfNat i ⊆ dom (apply f (zfNat i))) :
    ∃ y ∈ K, IsPoint y ∧ (∀ i : ℕ, apply f (zfNat i) ⊆ y) ∧
      ∀ s ∈ rndBinSeqs.{u}, s ⊆ y → ∃ i : ℕ, s ⊆ apply f (zfNat i) := by
  have hy (p : ZFSet.{u}) : p ∈ ZFSet.sUnion (ran f) ↔ ∃ i : ℕ, p ∈ apply f (zfNat i) := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨t, ht, hp⟩
      obtain ⟨i, hi⟩ := mem_ran.mp ht
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hi)).1
      exact ⟨i, (apply_eq_of_mem (isFunction_of_isFunc hff) hi).symm ▸ hp⟩
    · rintro ⟨i, hp⟩
      exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega i)⟩, hp⟩
  have hB (i : ℕ) := apply_mem_codomain hff (zfNat_mem_omega i)
  have hyp := point_of_chain hB hinc hd hy
  refine ⟨_, sUnion_mem (ran_mem hf), hyp, fun i p hp ↦ (hy p).mpr ⟨i, hp⟩, fun s hs hsy ↦ ?_⟩
  obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs hs
  exact ⟨n, node_subset (isFunction_of_isFunc hyp) hs hsy (fun p hp ↦ (hy p).mpr ⟨n, hp⟩)
    (hn ▸ hd n)⟩

/-- Each node of a perfect tree lies on a branch. -/
private theorem exists_branch {T s : ZFSet.{u}} (hT : IsSacksTree K T) (hs : s ∈ T) :
    ∃ x ∈ K, IsPoint x ∧ s ⊆ x ∧ ∀ t ∈ rndBinSeqs.{u}, t ⊆ x → t ∈ T := by
  have hTK := hT.1
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable (M := K) hTK hs
    (R := fun _ t t' ↦ t ⊆ t' ∧ dom t ∈ dom t') (by zfdef) fun _ _ t ht ↦ by
      obtain ⟨v, hv, htv, h, -⟩ := hT.exists_split ht
      refine ⟨_, h, fun _ h ↦ subset_snoc _ _ (htv h), ?_⟩
      obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs (hT.2.1 ht)
      obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs (hT.2.1 hv)
      rw [dom_snoc (node_fin (hT.2.1 hv)) ZFSet.omega_zero, hm, hn]
      have h1 : dom t ⊆ dom v := fun x hx ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact mem_dom.mpr ⟨y, htv hy⟩
      rw [hm, hn] at h1
      exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp h1))
  have hfT (i : ℕ) := apply_mem_codomain hff (zfNat_mem_omega i)
  have hstep (i : ℕ) := hfs _ (zfNat_mem_omega i)
  have hd (i : ℕ) : zfNat i ⊆ dom (apply f (zfNat i)) := by
    induction i with
    | zero => exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    | succ i ih =>
      have h := (hstep i).2
      obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs (hT.2.1 (hfT i))
      obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs (hT.2.1 (hfT (i + 1)))
      change dom (apply f (zfNat i)) ∈ dom (apply f (zfNat (i + 1))) at h
      rw [hm] at ih h
      rw [hn] at h ⊢
      exact zfNat_subset_iff.mpr
        ((zfNat_subset_iff.mp ih).trans_lt (zfNat_mem_iff.mp h))
  obtain ⟨y, hy, hyp, hsub, hinit⟩ := exists_union hf
    ⟨fun z hz ↦ by
      obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hT.2.1 ht⟩, hff.2⟩
    (fun i ↦ (hstep i).1) hd
  refine ⟨y, hy, hyp, hf0 ▸ hsub 0, fun t ht hty ↦ ?_⟩
  obtain ⟨i, hi⟩ := hinit t ht hty
  exact hT.prefix_mem (hfT i) (node_fin ht) hi

/-- Induction along the initial segments of a finite binary sequence. -/
private theorem node_induction {s t : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u})
    (ht : t ∈ rndBinSeqs.{u}) (hst : s ⊆ t) {Q : ZFSet.{u} → Prop} (h0 : Q s)
    (h : ∀ w ∈ rndBinSeqs.{u}, s ⊆ w → ∀ b ∈ zfNat.{u} 2, snoc w b ⊆ t → Q w → Q (snoc w b)) :
    Q t := by
  obtain ⟨n, hn, hnf⟩ := exists_isFunc_of_mem_rndBinSeqs ht
  have key (d : ℕ) : ∀ w ∈ rndBinSeqs.{u}, s ⊆ w → w ⊆ t → ∀ m : ℕ, dom w = zfNat m → n = m + d →
      Q w → Q t := by
    induction d with
    | zero =>
      intro w hw _ hwt m hm hd hQ
      rwa [← finSeqs_eq_of_subset_dom (node_fin hw) (node_fin ht) hwt
        (by rw [hn, hm, hd]; exact fun _ h ↦ h)]
    | succ d ih =>
      intro w hw hsw hwt m hm hd hQ
      have hne : w ≠ t := by
        rintro rfl
        have := zfNat_injective (hm.symm.trans hn)
        omega
      obtain ⟨-, h1⟩ := exists_snoc_subset_of_ssubset (node_fin hw) (node_fin ht) hwt hne
      have hb := (ZFSet.pair_mem_prod.mp (hnf.1 (h1 (mem_snoc.mpr (.inl rfl))))).2
      refine ih _ (snoc_mem_rndBinSeqs hw hb) (fun _ h ↦ subset_snoc _ _ (hsw h)) h1 (m + 1) ?_
        (by omega) (h w hw hsw _ hb h1 hQ)
      rw [dom_snoc (node_fin hw) (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb), hm]
      rfl
  obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs hs
  have hmn : m ≤ n := zfNat_subset_iff.mp (hm ▸ hn ▸ fun x hx ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact mem_dom.mpr ⟨y, hst hy⟩)
  exact key (n - m) s hs (fun _ h ↦ h) hst m hm (by omega) h0

/-- The sequence `s` is related to the sequences `s⌢0^k⌢1`. -/
def spikes : ZFSet.{u} :=
  ZFSet.pairSep (fun s t ↦ ∃ v ∈ rndBinSeqs.{u}, s ⊆ v ∧ t = snoc v (zfNat 1) ∧
    ∀ w ∈ rndBinSeqs.{u}, ∀ b ∈ zfNat.{u} 2, s ⊆ w → snoc w b ⊆ v → b = ∅)
    rndBinSeqs.{u} rndBinSeqs.{u}

/-- The relation belongs to every transitive model. -/
theorem spikes_mem : spikes.{u} ∈ K := by
  have hB := rndBinSeqs_mem (M := K)
  have h2 : zfNat.{u} 2 ∈ K := trans omega_mem (zfNat_mem_omega 2)
  have hsn := definable_snoc (V := K)
  have h1 : zfNat.{u} 1 ∈ K := trans omega_mem (zfNat_mem_omega 1)
  refine pairSep_mem ?_ hB hB
  zfdef [hsn]
  exact fun _ ha _ hb ↦ extBin_mem ha hb

private theorem mem_spikes {s t : ZFSet.{u}} (h : ZFSet.pair s t ∈ spikes.{u}) :
    ∃ v ∈ rndBinSeqs.{u}, s ⊆ v ∧ t = snoc v (zfNat 1) ∧
      ∀ w ∈ rndBinSeqs.{u}, ∀ b ∈ zfNat.{u} 2, s ⊆ w → snoc w b ⊆ v → b = ∅ := by
  obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

private theorem dom_snoc' {t b : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u}) (hb : b ∈ zfNat.{u} 2) :
    dom (snoc t b) = insert (dom t) (dom t) :=
  dom_snoc (node_fin ht) (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb)

/-- The extensions related to a sequence are arbitrarily long. -/
theorem exists_spike {s N : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) (hN : N ∈ ZFSet.omega.{u}) :
    ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ ZFSet.pair s t ∈ spikes.{u} ∧ N ∈ dom t := by
  have key (k : ℕ) : ∃ v ∈ rndBinSeqs.{u}, s ⊆ v ∧ zfNat k ⊆ dom v ∧
      ∀ w ∈ rndBinSeqs.{u}, ∀ b ∈ zfNat.{u} 2, s ⊆ w → snoc w b ⊆ v → b = ∅ := by
    induction k with
    | zero =>
      refine ⟨s, hs, fun _ h ↦ h, fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun w _ b _ h h' ↦ ?_⟩
      have h1 : dom w ∈ dom w := by
        obtain h2 := h (h' (mem_snoc.mpr (.inl rfl)))
        exact mem_dom.mpr ⟨_, h2⟩
      exact (ZFSet.mem_irrefl _ h1).elim
    | succ k ih =>
      obtain ⟨v, hv, hsv, hk, h⟩ := ih
      have hv0 := snoc_mem_rndBinSeqs hv empty_mem_zfNat_two
      obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs hv
      refine ⟨_, hv0, fun _ h ↦ subset_snoc _ _ (hsv h), ?_, fun w hw b hb hsw hwb ↦ ?_⟩
      · rw [dom_snoc' hv empty_mem_zfNat_two, hm]
        rw [hm] at hk
        exact zfNat_subset_iff.mpr (Nat.succ_le_succ (zfNat_subset_iff.mp hk))
      rcases mem_snoc.mp (hwb (mem_snoc.mpr (.inl rfl))) with h1 | h1
      · exact (ZFSet.pair_inj.mp h1).2
      refine h w hw b hb hsw (node_subset (finSeqs_isFunction (node_fin hv0))
        (snoc_mem_rndBinSeqs hw hb) hwb (subset_snoc _ _) ?_)
      have h2 : dom w ∈ dom v := mem_dom.mpr ⟨_, h1⟩
      obtain ⟨l, hl, -⟩ := exists_isFunc_of_mem_rndBinSeqs hw
      rw [dom_snoc' hw hb, hm, hl]
      rw [hm, hl] at h2
      exact zfNat_subset_iff.mpr (Nat.succ_le_of_lt (zfNat_mem_iff.mp h2))
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
  obtain ⟨v, hv, hsv, hk, h⟩ := key N
  have ht := snoc_mem_rndBinSeqs hv zfNat_one_mem_two
  have hst : s ⊆ snoc v (zfNat 1) := fun _ h ↦ subset_snoc _ _ (hsv h)
  refine ⟨_, ht, hst, ZFSet.mem_pairSep.mpr ⟨s, hs, _, ht, rfl, v, hv, hsv, rfl, h⟩, ?_⟩
  obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs hv
  rw [dom_snoc' hv zfNat_one_mem_two, hm]
  rw [hm] at hk
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hk))

/-- The choices of branches and nodes along the finite binary sequences. -/
structure Branching (K : Set ZFSet.{u}) [TransitiveModel K] (R T : ZFSet.{u})
    (X Q : ZFSet.{u} → ZFSet.{u}) : Prop where
  point : ∀ t ∈ rndBinSeqs.{u}, X t ∈ K ∧ IsPoint (X t)
  node : ∀ t ∈ rndBinSeqs.{u}, Q t ∈ rndBinSeqs.{u}
  sub : ∀ t ∈ rndBinSeqs.{u}, Q t ⊆ X t
  mono : ∀ t ∈ rndBinSeqs.{u}, ∀ b ∈ zfNat.{u} 2, Q t ⊆ Q (snoc t b)
  long : ∀ t ∈ rndBinSeqs.{u}, ∀ b ∈ zfNat.{u} 2, dom (Q t) ∈ dom (Q (snoc t b))
  zero : ∀ t ∈ rndBinSeqs.{u}, X (snoc t ∅) = X t
  one : ∀ t ∈ rndBinSeqs.{u}, ∀ i ∈ aleph1In K, RowBranch R i (X t) →
    ZFSet.pair i (Q (snoc t (zfNat 1))) ∉ R

private theorem exists_branching {R T : ZFSet.{u}} (hp : Partitions K R T) :
    ∃ X Q : ZFSet.{u} → ZFSet.{u}, Branching K R T X Q ∧ ∃ h ∈ K, ∃ S ∈ K,
      (∀ t ∈ rndBinSeqs.{u}, X t ∈ S) ∧
      ∀ t ∈ rndBinSeqs.{u}, ∀ x q, ZFSet.pair t (ZFSet.pair x q) ∈ h ↔ x = X t ∧ q = Q t := by
  have hB := rndBinSeqs_mem (M := K)
  have hW := aleph1In_mem (M := K)
  have hC := cantorRealsIn_mem (M := K)
  have hR := hp.mem
  have hT := hp.thin.1
  have hTK := hT.1
  have h1K : zfNat.{u} 1 ∈ K := trans omega_mem (zfNat_mem_omega 1)
  have hdr := definable_rowBranch hR
  let Br := ZFSet.sep (fun x ↦ ∀ t ∈ rndBinSeqs.{u}, t ⊆ x → t ∈ T) (cantorRealsIn K)
  have hBr : Br ∈ K := sep_mem_of_definable (by zfdef) hC
  have hBri {x} : x ∈ Br ↔ (x ∈ K ∧ IsPoint x) ∧ ∀ t ∈ rndBinSeqs.{u}, t ⊆ x → t ∈ T :=
    ZFSet.mem_sep.trans (and_congr_left fun _ ↦ mem_cantorRealsIn)
  let S := ZFSet.pairSep (fun x q ↦ q ⊆ x) Br T
  have hS : S ∈ K := pairSep_mem (by zfdef) hBr hTK
  have hSi {x q} (hx : x ∈ Br) (hq : q ∈ T) (h : q ⊆ x) : ZFSet.pair x q ∈ S :=
    ZFSet.mem_pairSep.mpr ⟨x, hx, q, hq, rfl, h⟩
  let Step (b z z' : ZFSet.{u}) : Prop := ∃ x ∈ Br, ∃ q ∈ T, ∃ x' ∈ Br, ∃ q' ∈ T,
    z = ZFSet.pair x q ∧ z' = ZFSet.pair x' q' ∧ q ⊆ q' ∧ dom q ∈ dom q' ∧
    (b = ∅ → x' = x) ∧ (b = zfNat 1 → ∀ i ∈ aleph1In K, RowBranch R i x → ZFSet.pair i q' ∉ R)
  have hStep : Definable3 K Step := by
    dsimp only [Step]
    zfdef [hdr]
  obtain ⟨x₀, hx₀, hx₀p, -, hx₀T⟩ := exists_branch hT hT.2.2.1
  obtain ⟨h, hh, hhf, -, hhs⟩ := exists_tree_recursion hS
    (hSi (hBri.mpr ⟨⟨hx₀, hx₀p⟩, hx₀T⟩) hT.2.2.1 (ZFSet.empty_subset _)) hStep fun b hb z hz ↦ by
      obtain ⟨x, hx, q, hq, rfl, hqx⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨⟨hxK, hxp⟩, hxT⟩ := hBri.mp hx
      obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs (hT.2.1 hq)
      obtain ⟨r, hrB, hrx, hr⟩ := exists_node hxp (n + 1)
      have hqr : q ⊆ r := node_subset (isFunction_of_isFunc hxp) (hT.2.1 hq) hqx hrx
        (hn ▸ hr ▸ zfNat_subset_iff.mpr (Nat.le_succ n))
      have hdr' : dom q ∈ dom r := hn ▸ hr ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self n)
      by_cases hb0 : b = ∅
      · refine ⟨_, hSi hx (hxT r hrB hrx) hrx, x, hx, q, hq, x, hx, r, hxT r hrB hrx, rfl, rfl,
          hqr, hdr', fun _ ↦ rfl, fun hb1 ↦ (empty_ne_zfNat_one (hb0.symm.trans hb1)).elim⟩
      · obtain ⟨i, hi, hix⟩ := hp.cover x hxK hxp
        obtain ⟨t, ht, hrt, hnt⟩ := hp.thin.2 i hi r (hxT r hrB hrx)
        obtain ⟨x', hx', hxp', htx, hxT'⟩ := exists_branch hT ht
        have hx'B := hBri.mpr ⟨⟨hx', hxp'⟩, hxT'⟩
        refine ⟨_, hSi hx'B ht htx, x, hx, q, hq, x', hx'B, t, ht, rfl, rfl,
          fun _ h ↦ hrt (hqr h), ?_, fun h ↦ (hb0 h).elim, fun _ j _ hjx ↦
            hp.uniq x hxK hxp i j hix hjx ▸ hnt⟩
        obtain ⟨y, hy⟩ := mem_dom.mp hdr'
        exact mem_dom.mpr ⟨y, hrt hy⟩
  have hval (t : ZFSet.{u}) : ∃ x q, t ∈ rndBinSeqs.{u} →
      x ∈ Br ∧ q ∈ T ∧ q ⊆ x ∧ apply h t = ZFSet.pair x q := by
    by_cases ht : t ∈ rndBinSeqs.{u}
    · obtain ⟨x, hx, q, hq, he, hqx⟩ := ZFSet.mem_pairSep.mp (apply_mem_codomain hhf ht)
      exact ⟨x, q, fun _ ↦ ⟨hx, hq, hqx, he⟩⟩
    · exact ⟨∅, ∅, fun h ↦ (ht h).elim⟩
  choose X Q hXQ using hval
  have hs (t) (ht : t ∈ rndBinSeqs.{u}) (b) (hb : b ∈ zfNat.{u} 2) :
      Q t ⊆ Q (snoc t b) ∧ dom (Q t) ∈ dom (Q (snoc t b)) ∧ (b = ∅ → X (snoc t b) = X t) ∧
      (b = zfNat 1 → ∀ i ∈ aleph1In K, RowBranch R i (X t) → ZFSet.pair i (Q (snoc t b)) ∉ R) := by
    obtain ⟨x, -, q, -, x', -, q', -, h1, h2, h3⟩ := hhs t ht b hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hXQ t ht).2.2.2.symm.trans h1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
      ((hXQ _ (snoc_mem_rndBinSeqs ht hb)).2.2.2.symm.trans h2)
    exact h3
  refine ⟨X, Q, ⟨fun t ht ↦ (hBri.mp (hXQ t ht).1).1, fun t ht ↦ hT.2.1 (hXQ t ht).2.1,
    fun t ht ↦ (hXQ t ht).2.2.1, fun t ht b hb ↦ (hs t ht b hb).1,
    fun t ht b hb ↦ (hs t ht b hb).2.1,
    fun t ht ↦ (hs t ht _ empty_mem_zfNat_two).2.2.1 rfl,
    fun t ht ↦ (hs t ht _ zfNat_one_mem_two).2.2.2 rfl⟩, h, hh, Br, hBr,
    fun t ht ↦ (hXQ t ht).1, fun t ht x q ↦ ?_⟩
  have hhi := isFunction_of_isFunc hhf
  have hm : ZFSet.pair t (apply h t) ∈ h := pair_apply_mem hhi ((dom_eq_of_isFunc hhf).symm ▸ ht)
  rw [(hXQ t ht).2.2.2] at hm
  constructor
  · exact fun h' ↦ ZFSet.pair_inj.mp (hhi.2 _ _ _ h' hm)
  · rintro ⟨rfl, rfl⟩
    exact hm

namespace Branching

variable {R T : ZFSet.{u}} {X Q : ZFSet.{u} → ZFSet.{u}} (H : Branching K R T X Q)

include H

private theorem mono' {s t : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) (ht : t ∈ rndBinSeqs.{u})
    (hst : s ⊆ t) : Q s ⊆ Q t :=
  node_induction hs ht hst (Q := fun w ↦ Q s ⊆ Q w) (fun _ h ↦ h)
    fun w hw _ b hb _ h _ hz ↦ H.mono w hw b hb (h hz)

private theorem dom_subset {t : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u}) : dom t ⊆ dom (Q t) := by
  refine node_induction empty_mem_rndBinSeqs ht (ZFSet.empty_subset _)
    (Q := fun w ↦ dom w ⊆ dom (Q w)) (fun x hx ↦ ?_) fun w hw _ b hb _ h ↦ ?_
  · obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact (ZFSet.notMem_empty _ hy).elim
  · have h1 := H.long w hw b hb
    obtain ⟨l, hl, -⟩ := exists_isFunc_of_mem_rndBinSeqs hw
    obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs (H.node w hw)
    obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs (H.node _ (snoc_mem_rndBinSeqs hw hb))
    rw [dom_snoc' hw hb, hl, hn]
    rw [hl, hm] at h
    rw [hm, hn] at h1
    exact zfNat_subset_iff.mpr ((zfNat_subset_iff.mp h).trans_lt (zfNat_mem_iff.mp h1))

/-- The extensions related to a given sequence leave each closed set. -/
private theorem thin {i s : ZFSet.{u}} (hi : i ∈ aleph1In K) (hs : s ∈ rndBinSeqs.{u}) :
    ∃ N ∈ ZFSet.omega.{u}, ∀ t ∈ rndBinSeqs.{u}, ZFSet.pair s t ∈ spikes → N ∈ dom t →
      ∃ r ∈ rndBinSeqs.{u}, r ⊆ Q t ∧ ZFSet.pair i r ∉ R := by
  have hX {v} (hv : v ∈ rndBinSeqs.{u}) (hsv : s ⊆ v)
      (h : ∀ w ∈ rndBinSeqs.{u}, ∀ b ∈ zfNat.{u} 2, s ⊆ w → snoc w b ⊆ v → b = ∅) : X v = X s :=
    node_induction hs hv hsv (Q := fun w ↦ X w = X s) rfl fun w hw hsw b hb hwb h' ↦ by
      obtain rfl := h w hw b hb hsw hwb
      exact (H.zero w hw).trans h'
  by_cases hb : RowBranch R i (X s)
  · refine ⟨∅, ZFSet.omega_zero, fun t ht hst _ ↦ ⟨Q t, H.node t ht, fun _ h ↦ h, ?_⟩⟩
    obtain ⟨v, hv, hsv, rfl, h⟩ := mem_spikes hst
    exact H.one v hv i hi (hX hv hsv h ▸ hb)
  · obtain ⟨r, hr, hrx, hnr⟩ : ∃ r ∈ rndBinSeqs.{u}, r ⊆ X s ∧ ZFSet.pair i r ∉ R := by
      unfold RowBranch at hb
      push Not at hb
      exact hb
    obtain ⟨l, hl, -⟩ := exists_isFunc_of_mem_rndBinSeqs hr
    refine ⟨dom r, hl ▸ zfNat_mem_omega l, fun t ht hst hd ↦ ⟨r, hr, ?_, hnr⟩⟩
    obtain ⟨v, hv, hsv, rfl, h⟩ := mem_spikes hst
    obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs hv
    rw [dom_snoc' hv zfNat_one_mem_two, hl, hm] at hd
    have hrv : dom r ⊆ dom (Q v) := fun x hx ↦ H.dom_subset hv (by
      rw [hm]
      exact zfNat_subset_iff.mpr (Nat.le_of_lt_succ (zfNat_mem_iff.mp hd)) (hl ▸ hx))
    have h1 : r ⊆ Q v := node_subset (isFunction_of_isFunc (H.point s hs).2) hr hrx
      (hX hv hsv h ▸ H.sub v hv) hrv
    exact fun _ h ↦ H.mono v hv _ zfNat_one_mem_two (h1 h)

/-- The point given by the nodes along a point. -/
private theorem exists_limit {h S : ZFSet.{u}} (hh : h ∈ K) (hS : S ∈ K)
    (hXS : ∀ t ∈ rndBinSeqs.{u}, X t ∈ S)
    (hhQ : ∀ t ∈ rndBinSeqs.{u}, ∀ x q, ZFSet.pair t (ZFSet.pair x q) ∈ h ↔ x = X t ∧ q = Q t)
    {y : ZFSet.{u}} (hy : y ∈ K) (hyp : IsPoint y) :
    ∃ z ∈ K, IsPoint z ∧ (∀ t ∈ rndBinSeqs.{u}, t ⊆ y → Q t ⊆ z) ∧
      ∀ s ∈ rndBinSeqs.{u}, s ⊆ z → ∃ t ∈ rndBinSeqs.{u}, t ⊆ y ∧ s ⊆ Q t := by
  have hB := rndBinSeqs_mem (M := K)
  choose t htB hty htd using exists_node hyp
  have hyf := isFunction_of_isFunc hyp
  have heq {s} (hs : s ∈ rndBinSeqs.{u}) (hsy : s ⊆ y) {k : ℕ} (hk : dom s = zfNat k) : s = t k :=
    finSeqs_eq_of_subset_dom (node_fin hs) (node_fin (htB k)) (node_subset hyf hs hsy (hty k)
      (hk ▸ htd k ▸ fun _ h ↦ h)) (hk ▸ htd k ▸ fun _ h ↦ h)
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := K) omega_mem hB
    (P := fun k q ↦ ∃ s ∈ rndBinSeqs.{u}, s ⊆ y ∧ dom s = k ∧ ∃ x ∈ S,
      ZFSet.pair s (ZFSet.pair x q) ∈ h) (by zfdef) fun k hk ↦ by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        exact ⟨_, H.node _ (htB k), _, htB k, hty k, htd k, _, hXS _ (htB k),
          (hhQ _ (htB k) _ _).mpr ⟨rfl, rfl⟩⟩
  have hfQ (k : ℕ) : apply f (zfNat k) = Q (t k) := by
    obtain ⟨s, hs, hsy, hd, x, -, hx⟩ := hfs _ (zfNat_mem_omega k)
    obtain rfl := heq hs hsy hd
    exact ((hhQ _ hs _ _).mp hx).2
  obtain ⟨z, hz, hzp, h1, h2⟩ := exists_union hf hff (fun k ↦ by
    rw [hfQ, hfQ]
    exact H.mono' (htB _) (htB _) (node_subset hyf (htB _) (hty _) (hty _)
      (htd k ▸ htd (k + 1) ▸ zfNat_subset_iff.mpr (Nat.le_succ k)))) fun k ↦ by
    rw [hfQ]
    exact htd k ▸ H.dom_subset (htB k)
  refine ⟨z, hz, hzp, fun s hs hsy ↦ ?_, fun s hs hsz ↦ ?_⟩
  · obtain ⟨k, hk, -⟩ := exists_isFunc_of_mem_rndBinSeqs hs
    exact heq hs hsy hk ▸ hfQ k ▸ h1 k
  · obtain ⟨k, hk⟩ := h2 s hs hsz
    exact ⟨t k, htB k, hty k, hfQ k ▸ hk⟩

end Branching

/-- **A partition of Cantor space into `ℵ₁` closed sets gives a spread.** -/
theorem exists_isSpread (h : ClosedPartitionIn K) :
    ∃ Y ∈ K, IsSpread K spikes fun i t ↦ ZFSet.pair i t ∈ Y := by
  obtain ⟨R, T, hp⟩ := exists_partitions h
  obtain ⟨X, Q, H, h, hh, S, hS, hXS, hhQ⟩ := exists_branching hp
  have hB := rndBinSeqs_mem (M := K)
  have hW := aleph1In_mem (M := K)
  have hR := hp.mem
  let Y := ZFSet.pairSep (fun i t ↦ ∃ x ∈ S, ∃ q ∈ rndBinSeqs.{u},
    ZFSet.pair t (ZFSet.pair x q) ∈ h ∧ ∀ s ∈ rndBinSeqs.{u}, s ⊆ q → ZFSet.pair i s ∈ R)
    (aleph1In K) rndBinSeqs.{u}
  have hY : Y ∈ K := pairSep_mem (by zfdef) hW hB
  have hYi {i t} (hi : i ∈ aleph1In K) (ht : t ∈ rndBinSeqs.{u}) : ZFSet.pair i t ∈ Y ↔
      ∀ s ∈ rndBinSeqs.{u}, s ⊆ Q t → ZFSet.pair i s ∈ R := by
    constructor
    · intro h'
      obtain ⟨_, -, _, -, he, x, -, q, -, h1, h2⟩ := ZFSet.mem_pairSep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ((hhQ t ht x q).mp h1).2 ▸ h2
    · exact fun h' ↦ ZFSet.mem_pairSep.mpr ⟨i, hi, t, ht, rfl, _, hXS t ht, _, H.node t ht,
        (hhQ t ht _ _).mpr ⟨rfl, rfl⟩, h'⟩
  have hbr {i y z} (hi : i ∈ aleph1In K) (h1 : ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → Q t ⊆ z)
      (h2 : ∀ s ∈ rndBinSeqs.{u}, s ⊆ z → ∃ t ∈ rndBinSeqs.{u}, t ⊆ y ∧ s ⊆ Q t) :
      RowBranch R i z ↔ ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → ZFSet.pair i t ∈ Y :=
    ⟨fun h' t ht hty ↦ (hYi hi ht).mpr fun s hs hst ↦ h' s hs fun _ hz ↦ h1 t ht hty (hst hz),
      fun h' s hs hsz ↦ by
        obtain ⟨t, ht, hty, hst⟩ := h2 s hs hsz
        exact (hYi hi ht).mp (h' t ht hty) s hs hst⟩
  refine ⟨Y, hY, fun i hi t ht s hs hst h' ↦ (hYi hi hs).mpr fun r hr hrs ↦
      (hYi hi ht).mp h' r hr fun _ hz ↦ H.mono' hs ht hst (hrs hz),
    fun y hy i hi j hj h1 h2 ↦ ?_, fun y hy ↦ ?_, fun i hi s hs ↦ ?_⟩
  · obtain ⟨hyK, hyp⟩ := mem_cantorRealsIn.mp hy
    obtain ⟨z, hz, hzp, h3, h4⟩ := H.exists_limit hh hS hXS hhQ hyK hyp
    exact hp.uniq z hz hzp i j ((hbr hi h3 h4).mpr h1) ((hbr hj h3 h4).mpr h2)
  · obtain ⟨hyK, hyp⟩ := mem_cantorRealsIn.mp hy
    obtain ⟨z, hz, hzp, h3, h4⟩ := H.exists_limit hh hS hXS hhQ hyK hyp
    obtain ⟨i, hi, hiz⟩ := hp.cover z hz hzp
    exact ⟨i, hi, (hbr hi h3 h4).mp hiz⟩
  · obtain ⟨N, hN, h'⟩ := H.thin hi hs
    refine ⟨N, hN, fun t ht hst hd hit ↦ ?_⟩
    obtain ⟨r, hr, hrt, hnr⟩ := h' t ht hst hd
    exact hnr ((hYi hi ht).mp hit r hr hrt)

end TopologyByExample.Forcing.PartitionForcing
