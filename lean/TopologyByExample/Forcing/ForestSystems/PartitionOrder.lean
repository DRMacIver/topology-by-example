/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.PartitionTight.Forced
public import TopologyByExample.Forcing.ForestSystems.FusionOperations
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fusion orders for the forcing of systems

A refinement keeps an initial segment and enough norm beyond it. It also retains at each
level the points that belonged to every node at that level. This ensures that no point
already in the domain is postponed indefinitely in a fusion sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit

variable {T R p q r : ZFSet.{u}} {n k l : ℕ}

/-- The refinement order at depth `n` for the forcing of systems. -/
@[expose] def Strong (T R : ZFSet.{u}) (n : ℕ) (q p : ZFSet.{u}) : Prop :=
  ∃ k : ℕ, n + 1 ≤ k ∧ Below q p ∧
    (∀ j ≤ k, ∀ E a, Nd q j E a ↔ Nd p j E a) ∧
    (∀ j x, (∀ E a, Nd p j E a → x ∈ E) → ∀ E a, Nd q j E a → x ∈ E) ∧
    NormFrom T R p n k ∧ NormFrom T R q n k

private theorem normFrom_of_agree (ha : ∀ j ≤ k, ∀ E a, Nd q j E a ↔ Nd p j E a)
    (hp : NormFrom T R p n l) (hq : NormFrom T R q n k) : NormFrom T R q n l := by
  intro j hj E a hn
  by_cases hk : k ≤ j
  · exact hq j hk E a hn
  have hjk : j + 1 ≤ k := by omega
  intro Y hY hc
  obtain ⟨F, b, hF, hab⟩ :=
    hp j hj E a ((ha j (by omega) E a).mp hn) Y hY hc
  exact ⟨F, b, (ha (j + 1) hjk F b).mpr hF, hab⟩

namespace Strong

theorem below (h : Strong T R n q p) : Below q p := by
  obtain ⟨_, _, hbelow, -⟩ := h
  exact hbelow

theorem refl (hp : IsSys T R p) (n : ℕ) : Strong T R n p p := by
  obtain ⟨k, hk, hn⟩ := hp.exists_normFrom n (n + 1)
  exact ⟨k, hk, .refl, fun _ _ _ _ ↦ Iff.rfl, fun _ _ h ↦ h, hn, hn⟩

theorem trans (hrq : Strong T R n r q) (hqp : Strong T R n q p) : Strong T R n r p := by
  obtain ⟨k, hk, hrq, haq, hfrq, hnq, hnr⟩ := hrq
  obtain ⟨l, hl, hqp, hap, hfqp, hnp, hnq'⟩ := hqp
  have hn : NormFrom T R q n (min k l) := by
    rcases le_total k l with h | h
    · simpa only [min_eq_left h] using hnq
    · simpa only [min_eq_right h] using hnq'
  exact ⟨min k l, le_min hk hl, hrq.trans hqp,
    fun j hj E a ↦ (haq j (hj.trans (min_le_left _ _)) E a).trans
      (hap j (hj.trans (min_le_right _ _)) E a),
    fun j x h ↦ hfrq j x (hfqp j x h),
    normFrom_of_agree (fun j hj E a ↦ (hap j hj E a).symm) hn hnp,
    normFrom_of_agree haq hn hnr⟩

end Strong

private theorem fusion_data {s : ℕ → ZFSet.{u}} {cut : ℕ → ℕ}
    (hs : ∀ i, IsSys T R (s i)) (hcut : ∀ i, i + 1 ≤ cut i)
    (hbelow : ∀ i, Below (s (i + 1)) (s i))
    (hagree : ∀ i, ∀ j ≤ cut i, ∀ E a, Nd (s (i + 1)) j E a ↔ Nd (s i) j E a)
    (hfull : ∀ i j x, (∀ E a, Nd (s i) j E a → x ∈ E) →
      ∀ E a, Nd (s (i + 1)) j E a → x ∈ E)
    (hleft : ∀ i, NormFrom T R (s i) i (cut i))
    (hright : ∀ i, NormFrom T R (s (i + 1)) i (cut i)) :
    IsFusionSeq T R s ∧ ∀ L, IsLimitSys s L → ∀ i, Strong T R i L (s i) := by
  classical
  have hnorm_iff (i j k : ℕ) (hij : i ≤ j) :
      NormFrom T R (s (j + 1)) i k ↔ NormFrom T R (s j) i k := by
    exact ⟨fun h ↦ normFrom_of_agree (fun l hl E a ↦ (hagree j l hl E a).symm)
      h ((hleft j).mono hij le_rfl),
      fun h ↦ normFrom_of_agree (hagree j) h ((hright j).mono hij le_rfl)⟩
  have hnorm (i j k : ℕ) (hij : i ≤ j) :
      NormFrom T R (s j) i k ↔ NormFrom T R (s i) i k := by
    induction j, hij using Nat.le_induction with
    | base => exact Iff.rfl
    | succ j hij ih => exact (hnorm_iff i j k hij).trans ih
  have exists_tail_cut (i : ℕ) :
      ∃ k, i + 1 ≤ k ∧ (∀ j ≥ i, k ≤ cut j) ∧ ∀ j ≥ i, NormFrom T R (s j) i k := by
    let h : ∃ k, ∃ j ≥ i, cut j = k := ⟨cut i, i, le_rfl, rfl⟩
    obtain ⟨j, hj, he⟩ := Nat.find_spec h
    have hn := (hnorm i j (Nat.find h) hj).mp (he ▸ (hleft j).mono hj le_rfl)
    exact ⟨Nat.find h, he ▸ ((Nat.succ_le_succ hj).trans (hcut j)),
      fun j hj ↦ Nat.find_min' h ⟨j, hj, rfl⟩, fun j hj ↦ (hnorm i j _ hj).mpr hn⟩
  have hfull_of_le (i j k : ℕ) (hij : i ≤ j) (x : ZFSet.{u})
      (hx : ∀ E a, Nd (s i) k E a → x ∈ E) : ∀ E a, Nd (s j) k E a → x ∈ E := by
    induction j, hij using Nat.le_induction with
    | base => exact hx
    | succ j _ ih => exact hfull j k x ih
  let f : IsFusionSeq T R s :=
    { sys := hs
      agree := fun i j hj ↦ hagree i j (hj.trans (hcut i))
      below := hbelow
      norm := by
        intro i
        obtain ⟨k, hik, -, hn⟩ := exists_tail_cut i
        exact ⟨k, fun j hj E a hEa ↦ hn (j + 1) (by omega) j hj E a
          ((hagree j j (Nat.le_succ j |>.trans (hcut j)) E a).mpr hEa)⟩
      full := by
        intro i x hx
        obtain ⟨j, h⟩ := (hs i).exists_full hx
        exact ⟨max i j, hfull_of_le i (max i j) (max i j) (le_max_left _ _) x
          (h _ (le_max_right _ _))⟩ }
  refine ⟨f, fun L hL i ↦ ?_⟩
  obtain ⟨k, hik, hkc, hn⟩ := exists_tail_cut i
  have agree (j : ℕ) (hjk : j ≤ k) (t : ℕ) (hit : i ≤ t) (E a : ZFSet.{u}) :
      Nd (s t) j E a ↔ Nd (s i) j E a := by
    induction t, hit using Nat.le_induction with
    | base => exact Iff.rfl
    | succ t hit ih => exact (hagree t j (hjk.trans (hkc t hit)) E a).trans ih
  refine ⟨k, hik, f.below_limit hL i, ?_, ?_, hn i le_rfl, ?_⟩
  · intro j hj E a
    exact (f.nd_limit hL (le_max_right i j)).trans (agree j hj _ (le_max_left _ _) E a)
  · intro j x hx E a hEa
    exact hfull_of_le i (max i j) j (le_max_left _ _) x hx E a
      ((f.nd_limit hL (le_max_right i j)).mp hEa)
  · intro j hj E a hEa
    exact hL.norm (hn (j + 1) (by omega) j hj E a ((f.nd_limit hL j.le_succ).mp hEa))

/-- The diagonal of a sequence of successive depth refinements is again a depth refinement
of each member. -/
theorem Strong.fusion {s : ℕ → ZFSet.{u}} (hs : ∀ i, IsSys T R (s i))
    (h : ∀ i, Strong T R i (s (i + 1)) (s i)) :
    IsFusionSeq T R s ∧ ∀ L, IsLimitSys s L → ∀ i, Strong T R i L (s i) := by
  classical
  choose cut hcut hbelow hagree hfull hleft hright using h
  exact fusion_data hs hcut hbelow hagree hfull hleft hright

section Model

variable {V : Set ZFSet.{u}} [TransitiveModel V] {L K I : ZFSet.{u}}

/-- In the transitive model, the fusion of a coded sequence is a condition. -/
theorem Strong.fuse_in (hT : T ∈ V) {f : ZFSet.{u}} (hf : f ∈ V)
    (hff : ZFSet.IsFunc ZFSet.omega (conds V T R) f)
    (hs : ∀ n : ℕ, Strong T R n (apply f (zfNat (n + 1))) (apply f (zfNat n))) :
    ∃ q ∈ conds V T R, ∀ n : ℕ, Strong T R n q (apply f (zfNat n)) := by
  have hgraph j q : ZFSet.pair (zfNat j) q ∈ f ↔ q = apply f (zfNat j) :=
    pair_mem_iff_eq_apply hff (zfNat_mem_omega j)
  have hsys j : IsSys T R (apply f (zfNat j)) :=
    ((mem_conds hT).mp (apply_mem_codomain hff (zfNat_mem_omega j))).2
  obtain ⟨hseq, hstrong⟩ := Strong.fusion hsys hs
  obtain ⟨q, hqV, hq⟩ := exists_limit hT hf hgraph hsys
  exact ⟨q, (mem_conds hT).mpr ⟨hqV, hseq.isSys_limit hq⟩, hstrong q hq⟩

/-- To get the partition fusion property, it suffices to give finite predense pieces
for refinements in the encoded order. -/
theorem fusing_of_strong (hT : T ∈ V) (hR : R ∈ V) (hL : L ∈ V)
    (hord : ∀ (n : ℕ) q p, ZFSet.pair (zfNat n) (ZFSet.pair q p) ∈ L ↔
      q ∈ conds V T R ∧ p ∈ conds V T R ∧ Strong T R n q p)
    (hfin : ∀ D ∈ V, D ⊆ conds V T R →
      (∀ d ∈ D, ∀ r, (sysPoset hT hR).Le r d → r ∈ D) → ∀ p ∈ conds V T R,
      (∀ r, (sysPoset hT hR).Le r p → ∃ d ∈ D, (sysPoset hT hR).Le d r) →
      ∀ n : ℕ, ∃ q ∈ conds V T R, Strong T R n q p ∧ ∃ E : Set ZFSet.{u}, E.Finite ∧
        (∀ d ∈ E, d ∈ D ∧ ∃ t ∈ I, ZFSet.pair t (ZFSet.pair d q) ∈ K) ∧
        ∀ r, (sysPoset hT hR).Le r q →
          ∃ d ∈ E, ∃ r', (sysPoset hT hR).Le r' r ∧ (sysPoset hT hR).Le r' d)
    (hfunc : ∀ t d d' q, ZFSet.pair t (ZFSet.pair d q) ∈ K →
      ZFSet.pair t (ZFSet.pair d' q) ∈ K → d = d') :
    PartitionTight.Fusing V (sysPoset hT hR) L K I where
  mem := hL
  le n q p h := by
    obtain ⟨hq, hp, hs⟩ := (hord n q p).mp h
    exact sysPoset_le.mpr ⟨hq, hp, hs.below⟩
  refl n p hp :=
    (hord n p p).mpr ⟨hp, hp, Strong.refl ((mem_conds hT).mp hp).2 n⟩
  trans n r q p hrq hqp := by
    obtain ⟨hr, -, h₁⟩ := (hord n r q).mp hrq
    obtain ⟨-, hp, h₂⟩ := (hord n q p).mp hqp
    exact (hord n r p).mpr ⟨hr, hp, h₁.trans h₂⟩
  fuse f hf hff hs := by
    obtain ⟨q, hq, hqf⟩ := Strong.fuse_in hT hf hff fun n ↦ ((hord _ _ _).mp (hs n)).2.2
    exact ⟨q, hq, fun n ↦ (hord _ _ _).mpr
      ⟨hq, apply_mem_codomain hff (zfNat_mem_omega n), hqf n⟩⟩
  fin D hD hsub hopen p hp hdense n := by
    obtain ⟨q, hq, hstrong, hpieces⟩ := hfin D hD hsub hopen p hp hdense n
    exact ⟨q, (hord n q p).mpr ⟨hq, hp, hstrong⟩, hpieces⟩
  func := hfunc

assert_standard_axioms fusing_of_strong

end Model

end TopologyByExample.Forcing.CompactLSpaces
