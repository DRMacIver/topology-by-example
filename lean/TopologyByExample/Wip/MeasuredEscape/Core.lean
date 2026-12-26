/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Homogeneous
import TopologyByExample.Forcing.CreatureQSet.Primitive
import Mathlib.Data.Set.Finite.Lattice

/-!
# Thinning with prescribed values and a decision

Let `C` be a condition of a measured poset, and let all nodes of a level `L` decide one of two
numbers. Above a node `u` we thin out the sets of labels below the level `L` so that all nodes of
this level decide the same number. At the same time we prescribe the values at few points of each
level, according to a given set of pairs. Only those points are prescribed which are not fixed by
the labels in `C`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet.Params

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The label `d` contains the point `p` at the place `j`, for the points which are values of
functions of the family. -/
def values (D : Params M) : ZFSet.{u} :=
  ZFSet.pairSep (fun q d ↦ ∃ l ∈ aleph1In M, ZFSet.pair l q ∈ D.x ∧ ∃ j ∈ ZFSet.omega.{u},
    ∃ p ∈ ZFSet.omega.{u}, q = ZFSet.pair j p ∧ ZFSet.pair (ZFSet.pair l j) d ∈ D.E)
    (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega

/-- All labels in the set agree on the point `q`, a pair of a place and a number. -/
def Settled (D : Params M) (q O : ZFSet.{u}) : Prop :=
  ∀ d ∈ O, ∀ d' ∈ O, ZFSet.pair q d ∈ D.values ↔ ZFSet.pair q d' ∈ D.values

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Params M}
  {Y C G U y u₀ t : ZFSet.{u}} {l L n : ℕ}

/-- The values belong to the model. -/
theorem values_mem : D.values ∈ M := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hx := D.family.mem
  have hE := D.E_mem
  have h1 := aleph1In_mem (M := M)
  exact pairSep_mem (by zfdef) (prod_mem hω hω) hω

/-- Membership in the values. -/
theorem mem_values {j p d : ℕ} :
    ZFSet.pair (ZFSet.pair (zfNat j) (zfNat p)) (zfNat d) ∈ D.values ↔
      (∃ l ∈ aleph1In M, p = D.pt l j) ∧ d < D.N j ∧ D.r j d p := by
  rw [values, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, _, -, he, l, hl, hx, j', -, p', -, he', hE⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    have hp := zfNat_injective ((pair_mem_x hl).mp hx)
    obtain ⟨a, ha, hd, hr⟩ := (D.mem_E _ _ _).mp hE
    have ha := zfNat_injective ((pair_mem_x hl).mp ha)
    exact ⟨⟨l, hl, hp⟩, hd, by rwa [hp, ← ha]⟩
  · rintro ⟨⟨l, hl, rfl⟩, hd, hr⟩
    have hx := (pair_mem_x (D := D) (j := j) hl).mpr rfl
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega _⟩, _, zfNat_mem_omega d,
      rfl, l, hl, hx, _, zfNat_mem_omega j, _, zfNat_mem_omega _, rfl,
      (D.mem_E _ _ _).mpr ⟨_, hx, hd, hr⟩⟩

/-- The values describe the right labels. -/
theorem right_iff_values {α : ZFSet.{u}} (hα : α ∈ aleph1In M) {j d : ℕ} (hd : d < D.N j) :
    D.Right Y α j d ↔ (ZFSet.pair (ZFSet.pair (zfNat j) (zfNat (D.pt α j))) (zfNat d) ∈ D.values ↔
      α ∈ Y) := by
  rw [right_iff hα hd, mem_values, and_iff_right ⟨α, hα, rfl⟩, and_iff_right hd]

/-- The set `y` contains few points at each level from `l` on. -/
def Few (y : ZFSet.{u}) (l : ℕ) : Prop :=
  ∀ j ≥ l, ∃ s : Finset ℕ, 2 * s.card ≤ j ∧ ∀ p : ℕ, ZFSet.pair (zfNat j) (zfNat p) ∈ y → p ∈ s

/-- The labels `O` at a node of length `j` have the values given by `G` at the points of `y` on
which the labels `O'` do not agree. -/
def Obeys (D : Params M) (G y : ZFSet.{u}) (j : ℕ) (O' O : ZFSet.{u}) : Prop :=
  ∀ p : ℕ, ZFSet.pair (zfNat j) (zfNat p) ∈ y →
    ¬D.Settled (ZFSet.pair (zfNat j) (zfNat p)) O' → ∀ d ∈ nums O,
      (ZFSet.pair (ZFSet.pair (zfNat j) (zfNat p)) (zfNat d) ∈ D.values ↔
        ZFSet.pair (zfNat j) (zfNat p) ∈ G)

/-- One set of labels with prescribed values, on which a colouring is constant. -/
private theorem exists_obeying (hC : D.IsTree C) (ht : t ∈ C) (hl : l ≤ lh t) (hy : Few y l)
    (hbig : D.BigAt (lh t) (n + 3) (nums (lab C t))) (κ : ℕ → ℕ) (hκ : ∀ d, κ d < 2) :
    ∃ O ⊆ lab C t, D.BigAt (lh t) n (nums O) ∧ D.Obeys G y (lh t) (lab C t) O ∧
      ∀ d ∈ nums O, ∀ d' ∈ nums O, κ d = κ d' := by
  classical
  obtain ⟨s, hs, hsy⟩ := hy _ hl
  have hlt {d : ℕ} (hd : d ∈ nums (lab C t)) := lt_of_lab hC.sub ht hd
  let q (p : ℕ) : ZFSet.{u} := ZFSet.pair (zfNat (lh t)) (zfNat p)
  let S := s.filter fun p ↦ q p ∈ y ∧ ¬D.Settled (q p) (lab C t)
  have hS {p : ℕ} (hp : p ∈ S) : (∃ l ∈ aleph1In M, p = D.pt l (lh t)) ∧
      p ∉ fixed (Num.P (lh t)) (D.r (lh t)) (nums (lab C t)) := by
    obtain ⟨-, -, h⟩ := Finset.mem_filter.mp hp
    have hr : ∃ l ∈ aleph1In M, p = D.pt l (lh t) := by
      by_contra hr
      refine h fun d hd d' hd' ↦ ?_
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd).1
      obtain ⟨d', rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd').1
      exact iff_of_false (fun h ↦ hr (mem_values.mp h).1) fun h ↦ hr (mem_values.mp h).1
    refine ⟨hr, fun hf ↦ h fun d hd d' hd' ↦ ?_⟩
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd).1
    obtain ⟨d', rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd').1
    rw [mem_values, mem_values, and_iff_right hr, and_iff_right hr, and_iff_right (hlt hd),
      and_iff_right (hlt hd')]
    exact (mem_fixed.mp hf).2 d hd d' hd'
  obtain ⟨O₁, hO₁, hb₁⟩ := D.sys.prescribe (n := n + 1) hbig S (fun p hp ↦ by
      obtain ⟨⟨l, hl, rfl⟩, -⟩ := hS hp
      exact Finset.mem_range.mpr (pt_lt hl _))
    ((Nat.mul_le_mul_left 2 (Finset.card_filter_le _ _)).trans hs) (fun p ↦ q p ∈ G)
    fun d _ p hp ↦ ((hS (Finset.mem_inter.mp hp).1).2 (Finset.mem_inter.mp hp).2).elim
  have hC2 := Num.add_two_le_C (lh t)
  obtain ⟨i, -, O₂, hO₂, hb₂⟩ := BigAt.colour hb₁ (fun i ↦ {d | κ d = i}) fun d _ ↦
    ⟨κ d, by have := hκ d; omega, rfl⟩
  let O := ZFSet.sep (fun d ↦ ∃ k ∈ O₂, d = zfNat k) (lab C t)
  have hO : nums O = O₂ := Set.ext fun d ↦ ZFSet.mem_sep.trans
    ⟨fun ⟨_, k, hk, he⟩ ↦ zfNat_injective he ▸ hk, fun hd ↦ ⟨(hO₁ (hO₂ hd).1).1, d, hd, rfl⟩⟩
  refine ⟨O, ZFSet.sep_subset, hO ▸ hb₂, fun p hp hs d hd ↦ ?_, fun d hd d' hd' ↦
    (hO₂ (hO ▸ hd)).2.trans (hO₂ (hO ▸ hd')).2.symm⟩
  have hpS : p ∈ S := Finset.mem_filter.mpr ⟨hsy p hp, hp, hs⟩
  obtain ⟨hd₁, hd₂⟩ := hO₁ (hO₂ (hO ▸ hd)).1
  rw [mem_values, and_iff_right (hS hpS).1, and_iff_right (hlt hd₁)]
  exact hd₂ p hpS

/-- **Thinning with prescribed values and a decision.** -/
theorem IsCond.exists_obeying (hC : D.IsCond ZFSet.omega Y C) (hCV : C ∈ V) (hu : u₀ ∈ C)
    (hul : lh u₀ = l) (hl : 1 ≤ l) (hlL : l < L)
    (hbig : ∀ t ∈ C, l ≤ lh t → D.BigAt (lh t) (n + 3) (nums (lab C t))) (hy : Few y l)
    {m₀ m₁ : ℕ} (hU : ∀ v ∈ C, lh v = L → ZFSet.pair v (zfNat m₀) ∈ U ∨
      ZFSet.pair v (zfNat m₁) ∈ U) :
    ∃ C' ∈ V, D.IsCond ZFSet.omega Y C' ∧ u₀ ∈ C' ∧ C' ⊆ cone C u₀ ∧
      (∀ t ∈ C', l ≤ lh t → D.BigAt (lh t) n (nums (lab C' t)) ∧
        (lh t < L → D.Obeys G y (lh t) (lab C t) (lab C' t))) ∧
      (∀ t ∈ C', L ≤ lh t → ∀ d : ℕ, snoc t (zfNat d) ∈ C → snoc t (zfNat d) ∈ C') ∧
      ∃ m, (m = m₀ ∨ m = m₁) ∧ ∀ v ∈ C', lh v = L → ZFSet.pair v (zfNat m) ∈ U := by
  classical
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hCt := hC.tree
  have huV := trans hCV hu
  let F : ZFSet.{u} := ZFSet.sep (fun z ↦ z = ZFSet.pair (zfNat 0) (zfNat m₀) ∨
    z = ZFSet.pair (zfNat 0) (zfNat m₁) ∨ ∃ i : ℕ, z = ZFSet.pair (zfNat (i + 1)) (zfNat 0))
    (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hF0 {x : ZFSet.{u}} : x ∈ slice F 0 ↔ x = zfNat m₀ ∨ x = zfNat m₁ := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, h | h | ⟨i, h⟩⟩
      · exact .inl (ZFSet.pair_inj.mp h).2
      · exact .inr (ZFSet.pair_inj.mp h).2
      · exact absurd (zfNat_injective (ZFSet.pair_inj.mp h).1) (by omega)
    · rintro (rfl | rfl)
      · exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, .inl rfl⟩
      · exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, .inr (.inl rfl)⟩
  have hFs {x : ZFSet.{u}} {i : ℕ} : x ∈ slice F (i + 1) ↔ x = zfNat 0 := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, h | h | ⟨i, h⟩⟩
      · exact absurd (zfNat_injective (ZFSet.pair_inj.mp h).1) (by omega)
      · exact absurd (zfNat_injective (ZFSet.pair_inj.mp h).1) (by omega)
      · exact (ZFSet.pair_inj.mp h).2
    · rintro rfl
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, .inr (.inr ⟨i, rfl⟩)⟩
  let U' : ZFSet.{u} := ZFSet.sep (fun z ↦ ∃ v x, z = ZFSet.pair v (ZFSet.pair (zfNat 0) x) ∧
    ZFSet.pair v x ∈ U ∧ x ∈ slice F 0) (ZFSet.prod C (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hU' {v x : ZFSet.{u}} {i : ℕ} (h : ZFSet.pair v (ZFSet.pair (zfNat i) x) ∈ U') :
      i = 0 ∧ ZFSet.pair v x ∈ U ∧ x ∈ slice F 0 := by
    obtain ⟨-, v', x', he, h1, h2⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hi, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨zfNat_injective hi, h1, h2⟩
  let b (i : ℕ) : ℕ := if i = 0 then 2 else 1
  have hb {k : ℕ} (hk : 1 ≤ k) : ∏ i ∈ Finset.range k, b i = 2 := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hk
    rw [Finset.prod_range_succ']
    simp [b]
  obtain ⟨O, hO⟩ := hCt.exists_homogeneous (U := U') (F := F) (b := b) (β := l) (β' := L)
    (fun v i x h ↦ by
      obtain ⟨rfl, -, h⟩ := hU' h
      exact h)
    (fun i ↦ by
      rcases i with _ | i
      · have : slice F 0 ⊆ {zfNat m₀, zfNat m₁} := fun x hx ↦ by simpa using hF0.mp hx
        exact (Set.encard_le_encard this).trans ((Set.encard_insert_le _ _).trans
          (by simp [b, one_add_one_eq_two]))
      · have : slice F (i + 1) ⊆ {zfNat 0} := fun x hx ↦ by simpa using hFs.mp hx
        exact (Set.encard_le_encard this).trans (by simp [b]))
    (fun i ↦ by
      rcases i with _ | i
      · exact ⟨_, hF0.mpr (.inl rfl)⟩
      · exact ⟨_, hFs.mpr rfl⟩)
    (G := fun t O ↦ O ⊆ lab C t ∧ D.BigAt (lh t) n (nums O) ∧ D.Obeys G y (lh t) (lab C t) O)
    fun t ht h1 _ κ hκ ↦ by
      obtain ⟨O, h3, h4, h5, h6⟩ := Params.exists_obeying (G := G) hCt ht h1 hy (hbig t ht h1) κ
        (hb (hl.trans h1) ▸ hκ)
      exact ⟨O, ⟨h3, h4, h5⟩, h4.nonempty, h6⟩
  have hfin : {z | ∃ t ∈ C, lh t < L ∧ ∃ d : ℕ, d < D.N (lh t) ∧ d ∈ nums (O t) ∧
      z = ZFSet.pair t (zfNat d)}.Finite := by
    have h1 : (⋃ j ∈ Set.Iio L, {t | t ∈ D.full ∧ lh t = j}).Finite :=
      (Set.finite_lt_nat L).biUnion fun j _ ↦ D.finite_level j
    refine (h1.biUnion fun t _ ↦ (Set.finite_lt_nat (D.N (lh t))).image
      fun d ↦ ZFSet.pair t (zfNat d)).subset ?_
    rintro _ ⟨t, ht, hl, d, hd, -, rfl⟩
    exact Set.mem_iUnion₂.mpr ⟨t, Set.mem_iUnion₂.mpr ⟨lh t, hl, hCt.sub ht, rfl⟩, d, hd, rfl⟩
  obtain ⟨E, hEV, hE⟩ := PartitionForcing.finite_mem hfin fun z ⟨t, ht, _, d, _, _, hz⟩ ↦
    hz ▸ pair_mem (trans hCV ht) (nat_mem d)
  have hlV := nat_mem (V := V) l
  have hLV := nat_mem (V := V) L
  let H := ZFSet.pairSep (fun t d ↦ dom t ∈ zfNat.{u} l ∨ zfNat.{u} L ⊆ dom t ∨ ZFSet.pair t d ∈ E)
    C ZFSet.omega
  have hHV : H ∈ V := pairSep_mem (by zfdef) hCV hω
  have hH {t : ZFSet.{u}} (ht : t ∈ C) {d : ℕ} (hd : d ∈ nums (lab C t)) :
      ZFSet.pair t (zfNat d) ∈ H ↔ (l ≤ lh t → lh t < L → d ∈ nums (O t)) := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨t, ht, _, zfNat_mem_omega d, rfl, ?_⟩⟩
    · rintro ⟨t', -, d', -, he, h⟩ h1 h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [dom_eq (hCt.seq ht), zfNat_mem_iff, zfNat_subset_iff] at h
      obtain ⟨t', -, -, d', -, hd', he⟩ := (hE _).mp ((h.resolve_left (by omega)).resolve_left
        (by omega))
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      exact zfNat_injective he' ▸ hd'
    · rw [dom_eq (hCt.seq ht), zfNat_mem_iff, zfNat_subset_iff]
      by_cases h1 : l ≤ lh t
      · by_cases h2 : lh t < L
        · exact .inr (.inr ((hE _).mpr ⟨t, ht, h2, d, lt_of_lab hCt.sub ht hd, h h1 h2, rfl⟩))
        · exact .inr (.inl (by omega))
      · exact .inl (by omega)
  have hKt := hCt.isTree_cone hu
  let C' := prune (cone C u₀) H
  have hsub : C' ⊆ cone C u₀ := prune_sub
  have hsubC {t : ZFSet.{u}} (ht : t ∈ C') : t ∈ C := cone_sub (hsub ht)
  have hut {t : ZFSet.{u}} (ht : t ∈ C') (h : l ≤ lh t) : u₀ ⊆ t :=
    hCt.sub_of_cone hu (hsub ht) (hul ▸ h)
  have hC't : D.IsTree C' := by
    refine hKt.prune fun t ht ↦ ?_
    have htC := cone_sub ht
    by_cases h1 : l ≤ lh t
    · have hut := hCt.sub_of_cone hu ht (hul ▸ h1)
      have key : ∃ d ∈ nums (lab C t), l ≤ lh t → lh t < L → d ∈ nums (O t) := by
        by_cases h2 : lh t < L
        · obtain ⟨⟨h3, h4, -⟩, -⟩ := hO t htC h1 h2
          obtain ⟨d, hd⟩ := h4.nonempty
          exact ⟨d, h3 hd, fun _ _ ↦ hd⟩
        · obtain ⟨d, hd⟩ := hCt.next t htC
          exact ⟨d, mem_nums_lab.mpr hd, fun _ h ↦ (h2 h).elim⟩
      obtain ⟨d, hd, h⟩ := key
      refine ⟨d, ?_, (hH htC hd).mpr h⟩
      rw [← mem_nums_lab, lab_cone hut]
      exact hd
    · obtain ⟨d, hd⟩ := hKt.next t ht
      exact ⟨d, hd, (hH htC (mem_nums_lab.mpr (cone_sub hd))).mpr fun h ↦ (h1 h).elim⟩
  have hlab {t : ZFSet.{u}} (ht : t ∈ C') (h : l ≤ lh t) {d : ℕ} : d ∈ nums (lab C' t) ↔
      d ∈ nums (lab C t) ∧ (lh t < L → d ∈ nums (O t)) := by
    rw [mem_lab_prune hKt ht, lab_cone (hut ht h)]
    exact and_congr_right fun hd ↦ (hH (hsubC ht) hd).trans ⟨fun h' ↦ h' h, fun h' _ ↦ h'⟩
  have hlow {t : ZFSet.{u}} (ht : t ∈ C') (h : l ≤ lh t) (h2 : lh t < L) :
      nums (lab C' t) = nums (O t) := Set.ext fun d ↦ (hlab ht h).trans
    ⟨fun h' ↦ h'.2 h2, fun h' ↦ ⟨(hO t (hsubC ht) h h2).1.1 h', fun _ ↦ h'⟩⟩
  have hhigh {t : ZFSet.{u}} (ht : t ∈ C') (h : L ≤ lh t) :
      nums (lab C' t) = nums (lab C t) := Set.ext fun d ↦ (hlab ht (hlL.le.trans h)).trans
    (and_iff_left fun h' ↦ (by omega))
  have huC' : u₀ ∈ C' := by
    refine ZFSet.mem_sep.mpr ⟨mem_cone.mpr ⟨hu, .inl fun _ h ↦ h⟩, fun s hs d hd hsd ↦ ?_⟩
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    have hsC := cone_sub hs
    have hsn := snoc_mem_finSeqs (hCt.seq hsC) (zfNat_mem_omega.{u} d)
    have h1 := lh_mono hsn (hCt.seq hu) hsd
    rw [lh_snoc (hCt.seq hsC)] at h1
    exact (hH hsC (mem_nums_lab.mpr (hCt.down _ hu _ hsn hsd))).mpr fun h ↦ (by omega)
  refine ⟨C', prune_mem (cone_mem hCV huV) hHV, ⟨hC't.sub, hC't.ne, hC't.down, hC't.next,
    fun k ↦ ?_, fun α hα ↦ ?_⟩, huC', hsub, fun t ht h ↦ ?_, fun t ht h d hd ↦ ?_, ?_⟩
  · obtain ⟨k', hk⟩ := hC.big k
    exact ⟨max k' L, fun t ht h hT ↦ hhigh ht (by omega) ▸ hk t (hsubC ht) (by omega) hT⟩
  · obtain ⟨k', hk⟩ := hC.right α hα
    refine ⟨max k' L, fun t ht h hT ↦ ?_⟩
    obtain ⟨d, hd, hr⟩ := hk t (hsubC ht) (by omega) hT
    exact ⟨d, mem_nums_lab.mp (hhigh ht (by omega) ▸ mem_nums_lab.mpr hd), hr⟩
  · by_cases h2 : lh t < L
    · obtain ⟨⟨-, h3, h4⟩, -⟩ := hO t (hsubC ht) h h2
      rw [Obeys, hlow ht h h2]
      exact ⟨h3, fun _ ↦ h4⟩
    · rw [hhigh ht (not_lt.mp h2)]
      exact ⟨(hbig t (hsubC ht) h).mono (by omega), fun h ↦ (h2 h).elim⟩
  · exact mem_nums_lab.mp (hhigh ht h ▸ mem_nums_lab.mpr hd)
  · obtain ⟨x, hx, h⟩ := (hO u₀ hu hul.ge (hul ▸ hlL)).2 0 (by omega) fun v hv hvL ↦ by
      have hmem {m : ℕ} (h : ZFSet.pair v (zfNat m) ∈ U) (hm : zfNat m ∈ slice F 0) :
          ZFSet.pair v (ZFSet.pair (zfNat 0) (zfNat m)) ∈ U' :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hv, ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega 0, zfNat_mem_omega m⟩⟩, _, _, rfl, h, hm⟩
      rcases hU v hv hvL with h | h
      exacts [⟨_, hmem h (hF0.mpr (.inl rfl))⟩, ⟨_, hmem h (hF0.mpr (.inr rfl))⟩]
    have hv {v : ZFSet.{u}} (hv : v ∈ C') (hvL : lh v = L) : ZFSet.pair v x ∈ U := by
      refine (hU' (h v (hsubC hv) hvL (hut hv (by omega)) fun s hs hus d hd ↦ ?_)).2.1
      have hsn := snoc_mem_finSeqs (hCt.seq hs) (zfNat_mem_omega.{u} d)
      have h1 := lh_mono hsn (hCt.seq (hsubC hv)) hd
      rw [lh_snoc (hCt.seq hs)] at h1
      have h2 := lh_mono (hCt.seq hu) (hCt.seq hs) hus
      have h3 := (ZFSet.mem_sep.mp hv).2 s (mem_cone.mpr ⟨hs, .inr hus⟩) _ (zfNat_mem_omega d) hd
      exact (hH hs (mem_nums_lab.mpr (hCt.down _ (hsubC hv) _ hsn hd))).mp h3 (by omega) (by omega)
    rcases hF0.mp hx with rfl | rfl
    exacts [⟨m₀, .inl rfl, fun v => hv⟩, ⟨m₁, .inr rfl, fun v => hv⟩]

end TopologyByExample.Forcing.CreatureQSet.Params
