/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FanCriterion.Guide
public import TopologyByExample.Wip.FanCriterion2.Instance
import TopologyByExample.Wip.FanCriterion2.Tables
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ShortIteration.Strategy

/-!
# Guides exist

Let `N` be a countable elementary submodel which contains a growth function `c`. We enumerate `N`
and build a chain of finite sequences in `N` which meets all dense sets in `N`. Its union is a
generic path. At a sequence `t` of the path let the guide be the union of the values of the first
`c t` members of `N` which are functions at `t` with a value of width less than `c t`. This union
contains almost all values of each function in `N` with bounded width. Its own width is `c t + 1`,
hence the guide is not much larger than the sets which it contains.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PartitionTight
open PartitionPromise (Widths Guide dom_seq seq_isFunction)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A D N X γ Λ a e k s t x θ : ZFSet.{u}}

/-- The sequence `t` is a proper extension of `s` in `N` which meets the dense set with the number
`k`, and the growth function has a value larger than `k` at `t`. -/
private def Next (A N γ e k s t : ZFSet.{u}) : Prop :=
  s ⊆ t ∧ s ≠ t ∧ (∃ a ∈ ZFSet.omega.{u}, ZFSet.pair t a ∈ γ ∧ k ∈ a) ∧
    ∀ E ∈ N, ZFSet.pair k E ∈ e → E ⊆ finSeqs A →
      (∀ s' ∈ finSeqs A, ∃ t' ∈ E, s' ⊆ t') → ∃ t' ∈ E, s ⊆ t' ∧ t' ⊆ t

private theorem exists_next (h : Growth V A D γ Λ) (hm : Model V θ N) (hAN : finSeqs A ∈ N)
    (hγN : γ ∈ N) (he : ZFSet.IsFunc ZFSet.omega N e) (hk : k ∈ ZFSet.omega.{u})
    (hs : s ∈ finSeqs A) (hsN : s ∈ N) : ∃ t ∈ N, t ∈ finSeqs A ∧ Next A N γ e k s t := by
  have hne : ∃ a, a ∈ N := ⟨_, hAN⟩
  obtain ⟨E, hE, hEu⟩ := he.2 k hk
  have hEN := (ZFSet.pair_mem_prod.mp (he.1 hE)).2
  obtain ⟨t₁, ht₁, ht₁N, hst, ht₁E⟩ : ∃ t₁ ∈ finSeqs A, t₁ ∈ N ∧ s ⊆ t₁ ∧ (E ⊆ finSeqs A →
      (∀ s' ∈ finSeqs A, ∃ t' ∈ E, s' ⊆ t') → t₁ ∈ E) := by
    by_cases hd : E ⊆ finSeqs A ∧ ∀ s' ∈ finSeqs A, ∃ t' ∈ E, s' ⊆ t'
    · obtain ⟨t, ht, hst⟩ := hd.2 s hs
      have hS : ZFSet.sep (fun t ↦ ∀ x ∈ s, x ∈ t) E ∈ N := sep_mem_model hm hEN (by bdef hne)
      obtain ⟨t', ht'N, ht'⟩ := hm.pick hS ⟨t, ZFSet.mem_sep.mpr ⟨ht, hst⟩⟩
      obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp ht'
      exact ⟨t', hd.1 h1, ht'N, h2, fun _ _ ↦ h1⟩
    · exact ⟨s, hs, hsN, fun _ h ↦ h, fun h1 h2 ↦ (hd ⟨h1, h2⟩).elim⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨c, hc⟩ := h.value ht₁
  have hmN := nat_in hm hAN (max n c)
  have hωN : ZFSet.omega.{u} ∈ N :=
    elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hAN⟩
  have hS : ZFSet.sep (fun t ↦ (∀ x ∈ t₁, x ∈ t) ∧ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair t a ∈ γ ∧
      zfNat (max n c) ∈ a) (finSeqs A) ∈ N := sep_mem_model hm hAN (by bdef hne)
  obtain ⟨t, htN, ht⟩ := hm.pick hS <| by
    obtain ⟨t, ht, h1, a, ha, h2⟩ := h.unbounded t₁ ht₁ _ (zfNat_mem_omega (max n c))
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, h1, a, (ZFSet.pair_mem_prod.mp (h.func.1 ha)).2, ha, h2⟩⟩
  obtain ⟨ht, h1, a, haω, ha, h2⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨d, rfl⟩ := mem_omega_iff.mp haω
  have h2 := (zfNat_mem_zfNat_iff _ _).mp h2
  refine ⟨t, htN, ht, fun _ h ↦ h1 _ (hst h), ?_, ⟨_, haω, ha, (zfNat_mem_zfNat_iff _ _).mpr
    ((le_max_left n c).trans_lt h2)⟩, fun E' _ hE' h3 h4 ↦ ?_⟩
  · rintro rfl
    have : t₁ = s := ZFSet.ext fun x ↦ ⟨fun h ↦ h1 x h, fun h ↦ hst h⟩
    subst this
    have := zfNat_injective (h.unique ha hc)
    omega
  · obtain rfl := hEu E' hE'
    exact ⟨t₁, ht₁E h3 h4, hst, h1⟩

/-- The value of the guide at `t`. -/
private noncomputable def val (V : Set ZFSet.{u}) [TransitiveModel V] (A D N γ Λ e t : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair t a ∈ γ ∧ ∃ i ∈ a, ∃ j ∈ a, ∃ Φ ∈ N,
    ZFSet.pair i Φ ∈ e ∧ ∃ X ∈ b3FinSubsetsIn V D, x ∈ X ∧ ZFSet.pair t X ∈ Φ ∧
      ZFSet.pair j (ZFSet.pair t X) ∈ widthSet V A D γ Λ ∧
        ∀ X' ∈ b3FinSubsetsIn V D, ZFSet.pair t X' ∈ Φ → X' = X) D

private theorem val_width (h : Growth V A D γ Λ) (he : ZFSet.IsFunc ZFSet.omega N e) {c : ℕ}
    (hc : ZFSet.pair t (zfNat c) ∈ γ) :
    ZFSet.pair (zfNat (c + 1)) (ZFSet.pair t (val V A D N γ Λ e t)) ∈ widthSet V A D γ Λ := by
  let P (i : ℕ) (X : ZFSet.{u}) : Prop := ∃ j : ℕ, j < c ∧ ∃ Φ ∈ N, ZFSet.pair (zfNat i) Φ ∈ e ∧
    X ∈ b3FinSubsetsIn V D ∧ ZFSet.pair t X ∈ Φ ∧
      ZFSet.pair (zfNat j) (ZFSet.pair t X) ∈ widthSet V A D γ Λ ∧
        ∀ X' ∈ b3FinSubsetsIn V D, ZFSet.pair t X' ∈ Φ → X' = X
  have hval {x : ZFSet.{u}} (hx : x ∈ val V A D N γ Λ e t) : ∃ i < c, ∃ X, P i X ∧ x ∈ X := by
    obtain ⟨-, a, -, ha, i, hi, j, hj, Φ, hΦ, hiΦ, X, hX, hxX, h1, h2, h3⟩ := ZFSet.mem_sep.mp hx
    obtain rfl := h.unique ha hc
    obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hi
    obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hj
    exact ⟨i, (zfNat_mem_zfNat_iff _ _).mp hi, X,
      ⟨j, (zfNat_mem_zfNat_iff _ _).mp hj, Φ, hΦ, hiΦ, hX, h1, h2, h3⟩, hxX⟩
  have hP {i : ℕ} {X X' : ZFSet.{u}} (h1 : P i X) (h2 : P i X') : X = X' := by
    obtain ⟨_, _, Φ, _, h3, h4, h5, _, _⟩ := h1
    obtain ⟨_, _, Φ', _, h3', _, _, _, h6⟩ := h2
    obtain rfl := (isFunction_of_isFunc he).2 _ _ _ h3 h3'
    exact h6 X h4 h5
  refine (h.mem_widthSet hc).mpr ⟨ZFSet.sep_subset, fun x hx ↦ ?_, ?_⟩
  · obtain ⟨i, -, X, ⟨j, -, -, -, -, -, -, h1, -⟩, hx⟩ := hval hx
    exact ((h.mem_widthSet hc).mp h1).2.1 x hx
  · refine le_trans (Set.encard_le_encard fun x hx ↦ ?_) ((encard_biUnion_le (n := c + 1)
      (m := 2 ^ (c * (c + 1))) (I := (Finset.range c : Set ℕ))
      (f := fun i ↦ {x | ∃ X, P i X ∧ x ∈ X}) ?_ fun i _ ↦ ?_).trans (Nat.cast_le.mpr succ_mul_le))
    · obtain ⟨i, hi, X, hX, hx⟩ := hval hx
      exact Set.mem_biUnion (Finset.mem_coe.mpr (Finset.mem_range.mpr hi)) ⟨X, hX, hx⟩
    · rw [Set.encard_coe_eq_coe_finsetCard, Finset.card_range, Nat.cast_le]
      exact Nat.le_succ c
    · by_cases hX : ∃ X, P i X
      · obtain ⟨X, hX⟩ := hX
        have he' : {x | ∃ X, P i X ∧ x ∈ X} = {x | x ∈ X} := Set.ext fun x ↦
          ⟨fun ⟨X', h1, h2⟩ ↦ hP h1 hX ▸ h2, fun h ↦ ⟨X, hX, h⟩⟩
        obtain ⟨j, hj, -, -, -, -, -, h1, -⟩ := hX
        rw [he']
        exact ((h.mem_widthSet hc).mp h1).2.2.trans (Nat.cast_le.mpr
          (Nat.pow_le_pow_right (by norm_num) (Nat.mul_le_mul_right _ hj.le)))
      · have he' : {x | ∃ X, P i X ∧ x ∈ X} = ∅ :=
          Set.eq_empty_iff_forall_notMem.mpr fun x ⟨X, h, _⟩ ↦ hX ⟨X, h⟩
        rw [he', Set.encard_empty]
        exact bot_le

/-- The path and the sets for a chain of sequences. -/
private theorem guide_of_chain (h : Growth V A D γ Λ) (hm : Model V θ N) (hA' : A ∈ N)
    (hAN : finSeqs A ∈ N) (he : e ∈ V) (hes : ∀ x ∈ N, ∃ n : ℕ,
      ZFSet.pair (zfNat n) x ∈ e) {σ : ℕ → ZFSet.{u}} (hσ : ∀ n, σ n ∈ N ∧ σ n ∈ finSeqs A)
    (hn : ∀ n, Next A N γ e (zfNat n) (σ n) (σ (n + 1)))
    {β : ZFSet.{u}} (hβ : β ∈ V) (hβσ : ∀ x, x ∈ β ↔ ∃ n, x ∈ σ n) :
    (∃ n, restrict β (zfNat n) = σ 0) ∧ Guide V N A (widthSet V A D γ Λ)
      (fun n ↦ restrict β (zfNat n)) fun n ↦ val V A D N γ Λ e (restrict β (zfNat n)) := by
  have hS := finSeqs_mem_of_mem h.base
  have hB := b3FinSubsetsIn_mem h.range
  have hW := h.widths.mem
  have hγ := h.mem
  have hD := h.range
  have hN := hm.elem.1
  have hω := omega_mem (M := V)
  have hA := h.base
  have hmono {m n : ℕ} (hmn : m ≤ n) : σ m ⊆ σ n := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ (hn n).1 (ih h)
  have hdom (n : ℕ) : zfNat n ⊆ dom (σ n) := by
    induction n with
    | zero => exact fun x hx ↦ (ZFSet.notMem_empty x hx).elim
    | succ n ih =>
      obtain ⟨p, q, hp, hq, hpq⟩ := dom_lt (hσ n).2 (hσ (n + 1)).2 (hn n).1 (hn n).2.1
      rw [hp, zfNat_subset_iff] at ih
      rw [hq, zfNat_subset_iff]
      omega
  have hσβ (n : ℕ) : σ n ⊆ β := fun x hx ↦ (hβσ x).mpr ⟨n, hx⟩
  have hβu {i y y' : ZFSet.{u}} (h1 : ZFSet.pair i y ∈ β) (h2 : ZFSet.pair i y' ∈ β) : y = y' := by
    obtain ⟨m, h1⟩ := (hβσ _).mp h1
    obtain ⟨n, h2⟩ := (hβσ _).mp h2
    exact (seq_isFunction (hσ (max m n)).2).2 _ _ _ (hmono (le_max_left m n) h1)
      (hmono (le_max_right m n) h2)
  have hf : ZFSet.IsFunc ZFSet.omega A β := by
    refine ⟨fun p hp ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨n, hp⟩ := (hβσ _).mp hp
      obtain ⟨m, hm', hf⟩ := mem_finSeqs.mp (hσ n).2
      obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hm' hi, hy⟩
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨y, hy⟩ := mem_dom.mp (hdom (i + 1) (ZFSet.mem_insert _ _))
      exact ⟨y, hσβ _ hy, fun z hz ↦ hβu hz (hσβ _ hy)⟩
  have hpre (n : ℕ) := prefix_mem_finSeqs hf n
  have hd (n : ℕ) : dom (restrict β (zfNat n)) = zfNat n := dom_eq_of_isFunc (hpre n).1
  have hsub {n k : ℕ} (hnk : zfNat.{u} n ⊆ dom (σ k)) : restrict β (zfNat n) ⊆ σ k := by
    intro p hp
    obtain ⟨hp, i, hi, y, rfl⟩ := mem_restrict.mp hp
    obtain ⟨y', hy'⟩ := mem_dom.mp (hnk hi)
    exact hβu (hσβ k hy') hp ▸ hy'
  have hseg {t : ZFSet.{u}} (ht : t ∈ finSeqs A) (htβ : t ⊆ β) :
      ∃ n, restrict β (zfNat n) = t := by
    obtain ⟨n, hn⟩ := mem_omega_iff.mp (dom_seq ht)
    refine ⟨n, ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩⟩
    · obtain ⟨hp, i, hi, y, rfl⟩ := mem_restrict.mp hp
      obtain ⟨y', hy'⟩ := mem_dom.mp (hn ▸ hi)
      exact hβu (htβ hy') hp ▸ hy'
    · obtain ⟨i, y, rfl⟩ := (seq_isFunction ht).1 p hp
      exact mem_restrict.mpr ⟨htβ hp, i, hn ▸ mem_dom.mpr ⟨y, hp⟩, y, rfl⟩
  have hle {m n : ℕ} (hmn : m ≤ n) : restrict β (zfNat m) ⊆ restrict β (zfNat n) := by
    intro p hp
    obtain ⟨hp, i, hi, y, rfl⟩ := mem_restrict.mp hp
    exact mem_restrict.mpr ⟨hp, i, zfNat_subset_iff.mpr hmn hi, y, rfl⟩
  have hRes : Definable2 V fun n x ↦ ∀ p ∈ ZFSet.prod ZFSet.omega A, p ∈ x ↔
      p ∈ β ∧ ∃ i ∈ n, ∃ y ∈ A, p = ZFSet.pair i y := by
    have := prod_mem hω hA
    zfdef
  have hRes' {n : ℕ} {x : ZFSet.{u}} (hx : x ∈ finSeqs A) : (∀ p ∈ ZFSet.prod ZFSet.omega A,
      p ∈ x ↔ p ∈ β ∧ ∃ i ∈ zfNat n, ∃ y ∈ A, p = ZFSet.pair i y) ↔ x = restrict β (zfNat n) := by
    have hsub' {x : ZFSet.{u}} (hx : x ∈ finSeqs A) : x ⊆ ZFSet.prod ZFSet.omega A :=
      ZFSet.mem_powerset.mp (ZFSet.mem_sep.mp hx).1
    have key (p) (hp : p ∈ ZFSet.prod ZFSet.omega A) : p ∈ restrict β (zfNat n) ↔
        p ∈ β ∧ ∃ i ∈ zfNat n, ∃ y ∈ A, p = ZFSet.pair i y := by
      rw [mem_restrict]
      refine and_congr_right fun _ ↦ exists_congr fun i ↦ and_congr_right fun _ ↦
        ⟨fun ⟨y, h⟩ ↦ ⟨y, ?_, h⟩, fun ⟨y, _, h⟩ ↦ ⟨y, h⟩⟩
      exact (ZFSet.pair_mem_prod.mp (h ▸ hp)).2
    constructor
    · exact fun h ↦ ZFSet.ext fun p ↦
        ⟨fun hp ↦ (key p (hsub' hx hp)).mpr ((h p (hsub' hx hp)).mp hp),
        fun hp ↦ (h p (hsub' (hpre n).2 hp)).mpr ((key p (hsub' (hpre n).2 hp)).mp hp)⟩
    · rintro rfl
      exact key
  refine ⟨hseg (hσ 0).2 (hσβ 0), fun n ↦ (hpre n).2, fun n ↦ ?_, hd, hle, ?_, ?_,
    fun E hE hES hEd ↦ ?_, fun Φ hΦ j hj hu ht ↦ ?_⟩
  · have hne : ∃ a, a ∈ N := ⟨_, hAN⟩
    have hsN := (hσ n).1
    have hnN := nat_in hm hAN n
    have h0 : restrict β (zfNat n) = restrict (σ n) (zfNat n) := ZFSet.ext fun p ↦ by
      rw [mem_restrict, mem_restrict]
      refine ⟨fun hp ↦ ⟨hsub (hdom n) (mem_restrict.mpr hp), hp.2⟩, fun hp ↦ ⟨hσβ n hp.1, hp.2⟩⟩
    have h1 : restrict (σ n) (zfNat n) = ZFSet.sep (fun p ↦ ∃ i ∈ zfNat n, ∃ y ∈ A,
        p = ZFSet.pair i y) (σ n) := ZFSet.ext fun p ↦ by
      rw [mem_restrict, ZFSet.mem_sep]
      refine and_congr_right fun hp ↦ exists_congr fun i ↦ and_congr_right fun _ ↦
        ⟨fun ⟨y, h⟩ ↦ ⟨y, ?_, h⟩, fun ⟨y, _, h⟩ ↦ ⟨y, h⟩⟩
      exact (ZFSet.pair_mem_prod.mp (hf.1 (hσβ n (h ▸ hp)))).2
    rw [h0, h1]
    exact sep_mem_model hm hsN (by bdef hne)
  · refine ⟨_, pairSep_mem hRes hω hS, fun n x ↦ ?_⟩
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨n', hn', x', hx', he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn'
      exact ⟨m, rfl, (hRes' hx').mp h⟩
    · rintro ⟨m, rfl, rfl⟩
      exact ⟨_, zfNat_mem_omega m, _, (hpre m).2, rfl, (hRes' (hpre m).2).mpr rfl⟩
  · have hv (t : ZFSet.{u}) : val V A D N γ Λ e t ⊆ D := ZFSet.sep_subset
    have hvV : ∀ t ∈ V, val V A D N γ Λ e t ∈ V := fun t _ ↦
      sep_mem_of_definable (by zfdef) hD
    have hPD := powersetIn_mem hD
    let R (n x : ZFSet.{u}) : Prop := ∃ t ∈ finSeqs A, (∀ p ∈ ZFSet.prod ZFSet.omega A, p ∈ t ↔
      p ∈ β ∧ ∃ i ∈ n, ∃ y ∈ A, p = ZFSet.pair i y) ∧ ∀ y ∈ D, y ∈ x ↔ y ∈ val V A D N γ Λ e t
    have hR : Definable2 V R := by
      have h1 : Definable2 V fun y t ↦ y ∈ val V A D N γ Λ e t := by
        unfold val
        simp only [ZFSet.mem_sep]
        zfdef
      zfdef [hRes, h1]
    refine ⟨_, pairSep_mem hR hω hPD, fun n x ↦ ?_⟩
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨n', hn', x', hx', he, t, ht, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn'
      obtain rfl := (hRes' ht).mp h1
      have hx'' := ((mem_powersetIn hD).mp hx').2
      exact ⟨m, rfl, ZFSet.ext fun y ↦ ⟨fun hy ↦ (h2 y (hx'' hy)).mp hy,
        fun hy ↦ (h2 y (hv _ hy)).mpr hy⟩⟩
    · rintro ⟨m, rfl, rfl⟩
      exact ⟨_, zfNat_mem_omega m, _, (mem_powersetIn hD).mpr ⟨hvV _ (trans hS (hpre m).2), hv _⟩,
        rfl, _, (hpre m).2, (hRes' (hpre m).2).mpr rfl, fun _ _ ↦ Iff.rfl⟩
  · obtain ⟨n, hnE⟩ := hes E hE
    obtain ⟨t, htE, -, ht⟩ := (hn n).2.2.2 E hE hnE hES hEd
    obtain ⟨m, hm⟩ := hseg (hES htE) fun _ h ↦ hσβ _ (ht h)
    exact ⟨m, by simpa only [hm] using htE⟩
  · obtain ⟨i, hi⟩ := hes Φ hΦ
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨-, -, ⟨a, -, ha, hka⟩, -⟩ := hn (max i j)
    obtain ⟨m, hm⟩ := hseg (hσ _).2 (hσβ (max i j + 1))
    refine ⟨m, fun n hmn X hX x hx ↦ ?_⟩
    have hX : ZFSet.pair (restrict β (zfNat n)) X ∈ Φ := hX
    obtain ⟨c, hc⟩ := h.value (hpre n).2
    have hcm : ∀ l ≤ max i j, zfNat l ∈ zfNat.{u} c := fun l hl ↦ by
      have h1 := h.mono (hm ▸ hle hmn) ha hc hka
      exact (zfNat_mem_zfNat_iff _ _).mpr (hl.trans_lt ((zfNat_mem_zfNat_iff _ _).mp h1))
    obtain ⟨X₀, h1, h2⟩ := ht _ (hpre n).2
    obtain rfl := hu _ _ _ h1 hX
    obtain ⟨_, -, _, -, X', hX', he'⟩ := h.widths.sub _ h2
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he').2
    exact ZFSet.mem_sep.mpr ⟨((h.mem_widthSet hc).mp h2).1 hx, _, zfNat_mem_omega c, hc, _,
      hcm i (le_max_left _ _), _, hcm j (le_max_right _ _), Φ, hΦ, hi, X₀, hX', hx, hX, h2,
        fun X' _ h ↦ hu _ _ _ h hX⟩

/-- **Guides exist.** Let `N` be a countable elementary submodel which contains a growth function.
Each finite sequence `s` in `N` is an initial segment of the path of a guide for `N`. The sets of
the guide are small: if the growth function has the value `c` at a sequence of the path then the
set has the width `c + 1`. -/
theorem Growth.exists_guide (h : Growth V A D γ Λ) (hm : Model V θ N) (hA' : A ∈ N)
    (hAN : finSeqs A ∈ N) (hγN : γ ∈ N) (hs : s ∈ finSeqs A) (hsN : s ∈ N) :
    ∃ b v : ℕ → ZFSet.{u}, Guide V N A (widthSet V A D γ Λ) b v ∧ (∃ n, b n = s) ∧
      ∀ n (c : ℕ), ZFSet.pair (b n) (zfNat c) ∈ γ →
        ZFSet.pair (zfNat (c + 1)) (ZFSet.pair (b n) (v n)) ∈ widthSet V A D γ Λ := by
  have hS := finSeqs_mem_of_mem h.base
  have hN := hm.elem.1
  have hγ := h.mem
  have hω := omega_mem (M := V)
  obtain ⟨e, he, hef, hes⟩ := ((isCountableIn_iff_empty_or_surj hN).mp hm.elem.2.1).resolve_left
    fun h0 ↦ ZFSet.notMem_empty _ (h0 ▸ hAN)
  have hL : ZFSet.sep (fun t ↦ t ∈ N) (finSeqs A) ∈ V := sep_mem_of_definable (by zfdef) hS
  have hR : Definable3 V (Next A N γ e) := by
    unfold Next
    zfdef
  obtain ⟨f, hf, hff, hf0, hfn⟩ := exists_sequence_of_definable hL (ZFSet.mem_sep.mpr ⟨hs, hsN⟩) hR
    fun k hk x hx ↦ by
      obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨t, h3, h4, h5⟩ := exists_next h hm hAN hγN hef hk h1 h2
      exact ⟨t, ZFSet.mem_sep.mpr ⟨h4, h3⟩, h5⟩
  have hσ (n : ℕ) := ZFSet.mem_sep.mp (apply_mem_codomain hff (zfNat_mem_omega n))
  have hff' := isFunction_of_isFunc hff
  have hβ : ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs A, ZFSet.pair n t ∈ f ∧ p ∈ t)
      (ZFSet.prod ZFSet.omega A) ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hω h.base)
  obtain ⟨h1, h2⟩ := guide_of_chain h hm hA' hAN he (fun x hx ↦ by
    obtain ⟨n, hn, h⟩ := hes x hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, h⟩) (σ := fun n ↦ apply f (zfNat n)) (fun n ↦ ⟨(hσ n).2, (hσ n).1⟩)
    (fun n ↦ hfn _ (zfNat_mem_omega n)) hβ fun x ↦ by
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, n, hn, t, -, hnt, hx⟩
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        exact ⟨n, (apply_eq_of_mem hff' hnt).symm ▸ hx⟩
      · rintro ⟨n, hx⟩
        exact ⟨ZFSet.mem_powerset.mp (ZFSet.mem_sep.mp (hσ n).1).1 hx, _, zfNat_mem_omega n, _,
          (hσ n).1, pair_apply_mem hff' ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n), hx⟩
  exact ⟨_, _, h2, h1.imp fun n hn ↦ hn.trans hf0, fun n c hc ↦ val_width h hef hc⟩

end TopologyByExample.Forcing.FanIteration
