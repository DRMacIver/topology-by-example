/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Tower
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Threat
import Mathlib.Data.Fintype.Order

/-!
# Projecting the numbered petals to a single escaping sequence

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0


local notation "w" => ZFSet.omega

/-- Eventually no nonroot token in the sequence uses the indicated
column, separately for every column. -/
def Escapes (ω κ T u z : Z) : Prop :=
  ∀ b X, ZFSet.pair b X ∈ T → b ∈ κ → ∃ n ∈ ω, ∀ m p, ZFSet.pair m p ∈ z →
    n ∈ m → ∀ a ∈ X, ¬ Uses u p a

/-- Bind all finitely many natural-number cutoffs by one common cutoff. -/
theorem common_cutoff {ι : Type*} {s : Set ι} (hs : s.Finite)
    {P : ι → Z → Prop} (h : ∀ i ∈ s, ∃ n ∈ w, ∀ m ∈ w, n ∈ m → P i m) :
    ∃ n ∈ w, ∀ m ∈ w, n ∈ m → ∀ i ∈ s, P i m := by
  classical
  have he (i) (hi : i ∈ s) : ∃ j : ℕ, ∀ m ∈ w, zfNat j ∈ m → P i m := by
    obtain ⟨n, hn, hh⟩ := h i hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨j, hh⟩
  choose! f hf using he
  obtain ⟨n, hn⟩ := (hs.image f).exists_le
  refine ⟨_, zfNat_mem_omega n, fun m hm hnm i hi ↦ hf i hi m hm ?_⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm
  exact zfNat_mem_iff.mpr ((hn _ ⟨i, hi, rfl⟩).trans_lt (zfNat_mem_iff.mp hnm))

private def Coord (u g p a : Z) : Prop :=
  ∃ y ∈ p, y ∉ u ∧ ZFSet.pair p y ∈ g ∧ ∃ x n, y = ZFSet.pair x n ∧
    ∃ s b, x = ZFSet.pair s b ∧ a = b

variable {K : Set Z} [TransitiveModel K] {X B A u v κ : Z} {k : ℕ} {g : ℕ → Z}

private theorem project (c : Packet K X B A u v k g) (hκ : κ ∈ K) (j : ℕ) :
    ∃ F ∈ K, IsFunction F ∧
      (∀ p a, ZFSet.pair p a ∈ F → Uses u p a) ∧
      ∀ p ∈ A, ∀ a ∈ κ, Coord u (g j) p a → ZFSet.pair p a ∈ F := by
  have hd : PureDelta0 (fun ρ : ℕ → Z ↦ Coord (ρ 2) (ρ 3) (ρ 0) (ρ 1)) :=
    bex 0 ((mem 0 3).not.and ((pair_mem 1 0 4).and (bex_pair 0 (bex_pair 1 (eq 6 0)))))
  let F := ZFSet.pairSep (Coord u (g j)) A κ
  have hF : F ∈ K := pairSep_mem ((hd.toDefinable2 [u, g j]
    (by simp [c.root, c.numbered])).of_iff fun _ _ ↦ Iff.rfl) c.mem hκ
  have hc (p a) (h : ZFSet.pair p a ∈ F) : Coord u (g j) p a := by
    obtain ⟨_, _, _, _, he, hi⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hi
  refine ⟨_, hF, ⟨?_, ?_⟩, ?_, fun p hp a ha h ↦ ZFSet.mem_pairSep.mpr
    ⟨p, hp, a, ha, rfl, h⟩⟩
  · intro z hz
    obtain ⟨p, _, a, _, he, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨p, a, he⟩
  · intro p a b ha hb
    obtain ⟨_, _, _, ha, _, _, rfl, _, _, rfl, rfl⟩ := hc p a ha
    obtain ⟨_, _, _, hb, _, _, rfl, _, _, rfl, rfl⟩ := hc p b hb
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (c.unique j p _ _ ha hb)).1).2
  intro p a ha
  obtain ⟨y, hy, hn, -, h⟩ := hc p a ha
  exact ⟨y, hy, hn, h⟩

/-- One internal sequence simultaneously escapes all the prescribed
readings and stays outside the exceptional set. -/
theorem escaping_sequence (c : Packet K X B A u v k g) (hκ : κ ∈ K)
    (hl : ∀ δ ∈ κ, Rare K A (fun p ↦ ∃ a ∈ δ, Uses u p a))
    {P : Z → Prop} (hp : Rare K A P) {s : Set Z} (hs : s.Finite)
    (ht : ∀ T ∈ s, T ∈ K ∧ Admissible K w κ T) :
    ∃ z ∈ K, ZFSet.IsFunc w A z ∧ (∀ m p, ZFSet.pair m p ∈ z → ¬ P p) ∧
      ∀ T ∈ s, Escapes w κ T u z := by
  choose F hF hff hf' he using project c hκ
  have hj : (Set.Iio k).Finite := Set.finite_lt_nat k
  obtain ⟨z, hz, hzf, hzp, h⟩ := diagonal_sequence (hs.prod hj) c.mem c.large hp
    (t := Prod.fst) (f := fun i ↦ F i.2) (fun i hi ↦ (ht i.1 hi.1).2)
    (fun i _ ↦ ⟨hF _, hff _⟩) (fun i _ δ hd ↦ (hl δ hd).mono fun p _ h ↦ by
      obtain ⟨a, ha, h⟩ := h
      exact ⟨a, ha, hf' _ _ _ h⟩)
  refine ⟨z, hz, hzf, hzp, fun T hT b Y hby hb ↦ ?_⟩
  have hm : Y ∈ K := trans (ran_mem (ht T hT).1) (mem_ran.mpr ⟨_, hby⟩)
  have hsub : Y ⊆ κ := by
    obtain ⟨D, -, hd, hd', -⟩ := (ht T hT).2.2.1 _ hb
    exact ((ht T hT).2.1.2 b D Y hd hby) ▸ hd'
  let Q (j : ℕ) (m : Z) := ∀ p, ZFSet.pair m p ∈ z → ∀ a ∈ Y, ZFSet.pair p a ∉ F j
  have hq (j) (hjk : j ∈ Set.Iio k) : ∃ n ∈ w, ∀ m ∈ w, n ∈ m → Q j m := by
    obtain ⟨n, hn, h'⟩ := h (T, j) ⟨hT, hjk⟩ b hb Y hm hby
    exact ⟨_, hn, fun m _ hnm p hmp ↦ h' m p hmp hnm⟩
  obtain ⟨n, hn, hn'⟩ := common_cutoff hj hq
  refine ⟨n, hn, ?_⟩
  rintro m p hmp hnm a ha ⟨y, hy, hnu, hy'⟩
  obtain ⟨hm', hp'⟩ := ZFSet.pair_mem_prod.mp (hzf.1 hmp)
  obtain ⟨j, hjk, hj⟩ := c.cover p hp' y hy hnu
  exact hn' m hm' hnm j hjk p hmp a ha (he _ p hp' a (hsub ha) ⟨y, hy, hnu, hj, hy'⟩)

end TopologyByExample.Forcing.Incidence
