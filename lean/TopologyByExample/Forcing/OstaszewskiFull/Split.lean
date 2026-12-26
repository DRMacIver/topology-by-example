/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.Recursion
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Sets of numbers which split families of finite sets

Let countably many families of finite sets of natural numbers be given, such that each family has
members with arbitrarily large minimum. One set of numbers contains such members of each family, and
is disjoint from others.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I W i₀ : ZFSet.{u}}

/-- Finitely many natural numbers have a bound. -/
theorem exists_nat_bound {S : Set ZFSet.{u}} (hS : S.Finite) (h : ∀ x ∈ S, x ∈ ZFSet.omega.{u}) :
    ∃ k : ℕ, ∀ x ∈ S, x ∈ zfNat.{u} k := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert a S _ _ ih =>
    obtain ⟨k, hk⟩ := ih fun x hx ↦ h x (Set.mem_insert_of_mem _ hx)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (h a (Set.mem_insert _ _))
    refine ⟨max k (m + 1), ?_⟩
    rintro x (rfl | hx)
    · exact zfNat_mem_iff.mpr (by omega)
    · exact zfNat_subset_iff.mpr (le_max_left _ _) (hk x hx)

/-- The family with index `i` in `W` has members with arbitrarily large minimum. -/
@[expose] def Sparse (V : Set ZFSet.{u}) [TransitiveModel V] (W i : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, ∃ t ∈ b3FinSubsetsIn V ZFSet.omega, ZFSet.pair i t ∈ W ∧ ∀ j ∈ t, j ∉ k

/-- The pair `y` extends the approximation `x` and treats the family with index `i`. -/
private def Ext (Φ w W i x y : ZFSet.{u}) : Prop :=
  ∃ e ∈ Φ, ∃ m ∈ w, ∃ e' ∈ Φ, ∃ m' ∈ w, x = ZFSet.pair e m ∧ y = ZFSet.pair e' m' ∧ e ⊆ e' ∧
    (∀ j ∈ e', j ∈ m → j ∈ e) ∧ m ∈ m' ∧
    ((∀ k ∈ w, ∃ t ∈ Φ, ZFSet.pair i t ∈ W ∧ ∀ j ∈ t, j ∉ k) →
      (∃ t ∈ Φ, ZFSet.pair i t ∈ W ∧ t ⊆ e' ∧ ∀ j ∈ t, j ∉ m) ∧
      ∃ t ∈ Φ, ZFSet.pair i t ∈ W ∧ t ⊆ m' ∧ ∀ j ∈ t, j ∉ m ∧ j ∉ e')

/-- **Splitting.** One set of natural numbers contains members with large minimum of each of
countably many families, and is disjoint from others. -/
theorem exists_splits_fins (hW : W ∈ V) (hI : I ∈ V) (hc : IsCountableIn V I) (hi₀ : i₀ ∈ I) :
    ∃ a ∈ V, a ⊆ ZFSet.omega ∧ ∀ i ∈ I, Sparse V W i → ∀ k ∈ ZFSet.omega.{u},
      (∃ t ∈ b3FinSubsetsIn V ZFSet.omega, ZFSet.pair i t ∈ W ∧ t ⊆ a ∧ ∀ j ∈ t, j ∉ k) ∧
      ∃ t ∈ b3FinSubsetsIn V ZFSet.omega, ZFSet.pair i t ∈ W ∧ ∀ j ∈ t, j ∉ k ∧ j ∉ a := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  let Φ := b3FinSubsetsIn V ZFSet.omega.{u}
  have hΦ : Φ ∈ V := b3FinSubsetsIn_mem hw
  have hΦm {t : ZFSet.{u}} : t ∈ Φ ↔ t ⊆ ZFSet.omega ∧ {x | x ∈ t}.Finite :=
    mem_finSubsetsIn_iff hw
  have hun {s t : ZFSet.{u}} (hs : s ∈ Φ) (ht : t ∈ Φ) : s ∪ t ∈ Φ := by
    rw [hΦm] at hs ht ⊢
    exact ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hs.1 ·) (ht.1 ·),
      (hs.2.union ht.2).subset fun x hx ↦ ZFSet.mem_union.mp hx⟩
  have h0 : ∅ ∈ Φ := hΦm.mpr ⟨ZFSet.empty_subset _, by simp⟩
  have hbd {s : ZFSet.{u}} (hs : s ∈ Φ) (m : ℕ) : ∃ k > m, s ⊆ zfNat.{u} k := by
    obtain ⟨k, hk⟩ := exists_nat_bound (hΦm.mp hs).2 fun x hx ↦ (hΦm.mp hs).1 hx
    exact ⟨max k (m + 1), by omega, fun x hx ↦
      zfNat_subset_iff.mpr (le_max_left _ _) (hk x hx)⟩
  obtain ⟨f, hf, hff, r, v, hfr, -, -, hrs, hv⟩ := exists_run (V := V)
    (A := ZFSet.prod Φ ZFSet.omega) (a := ZFSet.pair ∅ (zfNat 0)) (R := Ext Φ ZFSet.omega W)
    (prod_mem hΦ hw)
    (ZFSet.pair_mem_prod.mpr ⟨h0, zfNat_mem_omega 0⟩) hI hc hi₀ (by unfold Ext; zfdef)
    fun i _ x hx ↦ by
      obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      by_cases hS : ∀ k ∈ ZFSet.omega.{u}, ∃ t ∈ Φ, ZFSet.pair i t ∈ W ∧ ∀ j ∈ t, j ∉ k
      · obtain ⟨t, ht, hit, htm⟩ := hS _ hm
        have heu := hun he ht
        obtain ⟨m₁, hm₁, hem⟩ := hbd heu m
        obtain ⟨t', ht', hit', htm'⟩ := hS _ (zfNat_mem_omega m₁)
        obtain ⟨m₂, hm₂, htm₂⟩ := hbd ht' m₁
        refine ⟨ZFSet.pair (e ∪ t) (zfNat m₂), ZFSet.pair_mem_prod.mpr ⟨heu, zfNat_mem_omega _⟩,
          e, he, _, hm, _, heu, _, zfNat_mem_omega m₂, rfl, rfl,
          fun j hj ↦ ZFSet.mem_union.mpr (.inl hj),
          fun j hj hjm ↦ (ZFSet.mem_union.mp hj).elim id fun h ↦ (htm j h hjm).elim,
          zfNat_mem_iff.mpr (hm₁.trans hm₂), fun _ ↦ ⟨⟨t, ht, hit,
            fun j hj ↦ ZFSet.mem_union.mpr (.inr hj), htm⟩, t', ht', hit', htm₂,
            fun j hj ↦ ⟨fun h ↦ htm' j hj (zfNat_subset_iff.mpr hm₁.le h),
              fun h ↦ htm' j hj (hem h)⟩⟩⟩
      · exact ⟨ZFSet.pair e (zfNat (m + 1)), ZFSet.pair_mem_prod.mpr ⟨he, zfNat_mem_omega _⟩,
          e, he, _, hm, _, he, _, zfNat_mem_omega (m + 1), rfl, rfl, subset_rfl, fun _ h _ ↦ h,
          zfNat_mem_iff.mpr m.lt_succ_self, fun h ↦ (hS h).elim⟩
  have hex (n : ℕ) : ∃ e ∈ Φ, ∃ m : ℕ, r n = ZFSet.pair e (zfNat m) := by
    obtain ⟨e, he, m, hm, -, -, -, -, h, -⟩ := hrs n
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨e, he, m, h⟩
  choose e he m hrm using hex
  have hstep (n : ℕ) : e n ⊆ e (n + 1) ∧ (∀ j ∈ e (n + 1), j ∈ zfNat.{u} (m n) → j ∈ e n) ∧
      m n < m (n + 1) ∧ (Sparse V W (v n) →
        (∃ t ∈ Φ, ZFSet.pair (v n) t ∈ W ∧ t ⊆ e (n + 1) ∧ ∀ j ∈ t, j ∉ zfNat.{u} (m n)) ∧
        ∃ t ∈ Φ, ZFSet.pair (v n) t ∈ W ∧ t ⊆ zfNat (m (n + 1)) ∧
          ∀ j ∈ t, j ∉ zfNat.{u} (m n) ∧ j ∉ e (n + 1)) := by
    obtain ⟨e₁, -, m₁, -, e₂, -, m₂, -, h, h', h₁, h₂, h₃, h₄⟩ := hrs n
    rw [hrm] at h h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact ⟨h₁, h₂, zfNat_mem_iff.mp h₃, h₄⟩
  have hmm : StrictMono m := strictMono_nat_of_lt_succ fun n ↦ (hstep n).2.2.1
  have hmon {n k : ℕ} (h : n ≤ k) : e n ⊆ e k ∧ ∀ j ∈ e k, j ∈ zfNat.{u} (m n) → j ∈ e n := by
    induction k, h using Nat.le_induction with
    | base => exact ⟨subset_rfl, fun _ h _ ↦ h⟩
    | succ k hk ih => exact ⟨ih.1.trans (hstep k).1, fun j hj hjm ↦ ih.2 j ((hstep k).2.1 j hj
        (zfNat_subset_iff.mpr (hmm.monotone hk) hjm)) hjm⟩
  let a := ZFSet.sep (fun j ↦ ∃ x ∈ ran f, ∃ e ∈ Φ, ∃ m ∈ ZFSet.omega.{u}, x = ZFSet.pair e m ∧
    j ∈ e) ZFSet.omega.{u}
  have hrf := ran_mem hf
  have ha : a ∈ V := sep_mem_of_definable (by zfdef) hw
  have ham {j : ZFSet.{u}} : j ∈ a ↔ ∃ n, j ∈ e n := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨n, hn⟩ ↦ ⟨(hΦm.mp (he n)).1 hn, r n,
      (hfr _).mpr ⟨n, rfl⟩, e n, he n, _, zfNat_mem_omega (m n), hrm n, hn⟩⟩
    rintro ⟨-, x, hx, e', -, m', -, rfl, hj⟩
    obtain ⟨n, hn⟩ := (hfr _).mp hx
    rw [hrm] at hn
    exact ⟨n, (ZFSet.pair_inj.mp hn).1 ▸ hj⟩
  refine ⟨a, ha, ZFSet.sep_subset, fun i hi hS k hk ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨n, hkn, rfl⟩ := hv i hi k
  have hkm : zfNat.{u} k ⊆ zfNat (m n) := zfNat_subset_iff.mpr (hkn.le.trans (hmm.id_le n))
  obtain ⟨⟨t, ht, hit, hte, htm⟩, t', ht', hit', htm', hte'⟩ := (hstep n).2.2.2 hS
  refine ⟨⟨t, ht, hit, fun j hj ↦ ham.mpr ⟨_, hte hj⟩, fun j hj h ↦ htm j hj (hkm h)⟩,
    t', ht', hit', fun j hj ↦ ⟨fun h ↦ (hte' j hj).1 (hkm h), fun h ↦ ?_⟩⟩
  obtain ⟨l, hl⟩ := ham.mp h
  rcases le_total (n + 1) l with hnl | hnl
  · exact (hte' j hj).2 ((hmon hnl).2 j hl (htm' hj))
  · exact (hte' j hj).2 ((hmon hnl).1 hl)

end TopologyByExample.Forcing.SubOstaszewski
