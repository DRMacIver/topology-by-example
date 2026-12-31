/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.PPoint.LimitCompare
public import TopologyByExample.Forcing.SouslinFree.Countable.Labels

/-!
# Row witnesses from the labels of a fusion

A fusion recording a witness for each row table in the submodel gives
a master condition. This applies also to a sequence of relations by
taking the records for any one of them.

The original proofs were written by Claude (Anthropic's AI model) working
under the direction of David R. MacIver. The common argument was written
by Codex (OpenAI's AI model) working under the direction of Vinicius de
Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open PPointLimit PPointLimit.Setup

variable {M : CTM.{u}} {J κ β θ N E X p e w r q₀ v : ZFSet.{u}}
  {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ} {q F : ℕ → ZFSet.{u}}
  {H : PrefixSequence S hβ θ N w} (L : Labelled H ∅ ∅ ∅ r q F)
  (hen : IsSurjection ZFSet.omega N e)
  (hrec : ∀ i, Recorded J (P S hβ) E X (apply e (zfNat i)) (F (i + 1)))

include L hen hrec

/-- A common extension follows the continuation selected at the step
for `D` and also witnesses the corresponding hit in `X`. -/
theorem joint_witness_of_recorded {D : ZFSet.{u}} (hd : D ∈ N) (hu : RowTable J (P S hβ) E D)
    (hv : (P S hβ).Le v r) :
    ∃ z, (P S hβ).Le z v ∧ ∃ s ∈ N, ∃ b ∈ (P S hβ).P, ∃ i ∈ ZFSet.omega,
      (P S hβ).Le z s ∧ (P S hβ).Le z b ∧ ZFSet.pair s i ∈ D ∧ ZFSet.pair b i ∈ X := by
  obtain ⟨n, hn, hnd⟩ := hen.2 D hd
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  have he := apply_eq_of_mem (isFunction_of_isFunc hen.1) hnd
  subst D
  obtain ⟨a, ha, s, hs, has⟩ :=
    (dense_iff (H.index (i + 1)) (H.sub (i + 1)) (L.prefix_mem (i + 1))).mp
      (L.valid (i + 1)).dense _ (L.restrict_le hv (i + 1))
  obtain ⟨_, _, hzv, hza⟩ := csIterConcat_props S (H.index (i + 1)) hβ (H.sub (i + 1))
    ha.mem_left hv.mem_left ha
  have hzs := L.below_choice (i + 1) (hzv.trans hv) ha.mem_left hza hs has
  have hsN := ((L.valid (i + 1)).labels a hza.mem_right s hs has).2.1
  obtain ⟨b, hb, j, hj, hab, hsi, hbi⟩ := hrec i a hza.mem_right s hs has hu
  exact ⟨_, hzv, s, hsN, b, hb, j, hj, hzs, hza.trans hab, hsi, hbi⟩

/-- The downward closure of a dense set, paired with all natural numbers,
is a row table. Its recorded witness gives genericity. -/
theorem generic_of_recorded (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N)
    (hE : Full J (P S hβ) E) : IsNGenericIn M.carrier (P S hβ) N r := by
  let Q := P S hβ
  refine ⟨L.mem, fun D hd _ hden v hv ↦ ?_⟩
  let Y := ZFSet.sep (fun u ↦ ∃ d ∈ D, Q.Le u d) Q.P
  have hY : Y ∈ N := H.model.sep hP (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3))
    [D, Q.le] (by simpa using ⟨hd, hL⟩) fun _ _ ↦ Iff.rfl
  have hu : RowTable J Q E (ZFSet.prod Y ZFSet.omega) := by
    intro t ht m hm
    obtain ⟨a, ha, hat⟩ := hden t ht
    obtain ⟨i, hi, b, hb, hrow⟩ := hE a hat.mem_left m hm
    exact ⟨i, hi, b, hb.mem_left, hb.trans hat, hrow,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hb.mem_left, a, ha, hb⟩, hi⟩⟩
  obtain ⟨z, hz, s, hs, _, _, _, _, hzs, _, hsi, _⟩ :=
    joint_witness_of_recorded L hen hrec (H.model.prod_mem hY (H.model.omega_mem hd)) hu hv
  obtain ⟨d, hdN, hdD, hsd⟩ := H.model.witness hd (P := fun d ↦ Q.Le s d)
    (PureDelta0.pair_mem 1 0 2) [s, Q.le] (by simpa using ⟨hs, hL⟩) (fun _ _ ↦ Iff.rfl)
    (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp hsi).1).2
  exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hdN⟩, z, hz.mem_left, hz, hzs.trans hsd⟩

omit hen hrec in
/-- The union is a master if it is generic and the first label is `p`
wherever the prefix extends the restriction of `p`. -/
theorem master_of_first (hg : IsNGenericIn M.carrier (P S hβ) N r)
    (hp : p ∈ (P S hβ).P) (hi : q 0 = q₀)
    (hf : ∀ t, (P S hβ).Le t (restrict p (stage w 0)) → ZFSet.pair t p ∈ F 0) :
    Master (P S hβ) N (stage w 0) q₀ p r := by
  refine ⟨(L.res 0).trans hi, hg, fun v hv hvr hvp ↦ ?_⟩
  have ha := res_mem (H.index 0) hv
  have hle := proj_le (H.index 0) hvp (res_mem (H.index 0) hp)
  exact L.below_choice 0 hvr ha (csIter_le_restrict_self S (H.index 0) hβ (H.sub 0) hv)
    hp (hf _ (lift_le hβ (H.sub 0) hle))

end TopologyByExample.Forcing.IndexedRows
