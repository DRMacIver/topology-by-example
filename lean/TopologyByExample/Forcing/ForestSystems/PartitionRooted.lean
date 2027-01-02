/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.PartitionPure
import TopologyByExample.Forcing.ForestSystems.Reflecting
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.CreatureQSet.Fusion
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Rooted fusion for the system forcing

With enough norm at the root, a fusion can start by retaining the initial levels of the
original system. Its domain covers the nodes in the countable submodel. This permits
application of the single-task pruning lemma while keeping the original root.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit CccPrecaliber FilterMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R O K θ p : ZFSet.{u}} {m : ℕ}

private theorem not_good_empty {q E a : ZFSet.{u}} {i n : ℕ} :
    ¬ Good V T R K ∅ i n q E a := by
  rintro ⟨r, -, U, -, hU, h⟩
  obtain ⟨g, hg, _⟩ := h.predense r h.mem .refl
  exact ZFSet.notMem_empty _ (hU g hg)

/-- Starting with the specified system, construct a fusion whose domain is the tree intersected
with the submodel. Each diagonal norm is at least `3 ^ m`. -/
theorem exists_rooted_fusion (hT : IsThinTree V T R) (hG : IsGuide V T R O θ K)
    (hpK : p ∈ K) (hp : p ∈ conds V T R) (hne : ∃ x, x ∈ T)
    (hstart : NormFrom T R p (3 ^ (m + 1)) 0) :
    ∃ s : ℕ → ZFSet.{u}, ∃ f ∈ V, (∀ j q, ZFSet.pair (zfNat j) q ∈ f ↔ q = s j) ∧
      s 0 = p ∧ (∀ j, s j ∈ K ∧ s j ∈ conds V T R) ∧ IsFusionSeq T R s ∧
      (∀ j E a, Nd (s j) j E a → Norm T R (s (j + 1)) (3 ^ m) j E a) ∧
      (∀ x ∈ T, x ∈ K → ∃ j, InDom (s j) x) := by
  have hTV := hT.mem
  have hC := conds_mem hTV hT.rel_mem
  have hK := hG.model
  have hKV : K ∈ V := hK.elem.1
  obtain ⟨x₀, hx₀K, hx₀⟩ := hK.pick hG.tree_mem hne
  have hX : T ∩ K ∈ V := inter_mem hT.mem hKV
  obtain ⟨ν, hν, hνf, hνs⟩ := CreatureQSet.exists_repeating hX (isCountableIn_of_subset hX hKV
    (fun x hx ↦ (ZFSet.mem_inter.mp hx).2) hK.elem.2.1) (ZFSet.mem_inter.mpr ⟨hx₀, hx₀K⟩)
  have hA := inter_mem hC hKV
  have h0 := empty_mem V
  have h3 {g : (ℕ → ZFSet.{u}) → ℕ} (hg : FilterMiller.Term V g) :
      FilterMiller.Term V (fun ρ ↦ 3 ^ g ρ) := .pow (.const 3) hg
  let P (k p q : ZFSet.{u}) : Prop :=
    (de ℕ k < m → q = p) ∧ (m ≤ de ℕ k →
      NormFrom T R p (3 ^ (de ℕ k + 1)) (de ℕ k + 1) →
        ∃ x ∈ T, ZFSet.pair k x ∈ ν ∧ IsStep V T R p (de ℕ k) x ∅ ∅ q)
  have hP : Definable3 V P := by
    unfold Definable3 P
    nddef [def_isStep hT.mem hT.rel_mem, def_normFrom hT.mem hT.rel_mem, h3]
  obtain ⟨f, hf, hff, hf0, hstep⟩ := exists_sequence_of_definable hA
    (ZFSet.mem_inter.mpr ⟨hp, hpK⟩) hP fun k hk r hr ↦ by
      obtain ⟨hr, hrK⟩ := ZFSet.mem_inter.mp hr
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hk
      simp only [P, show de ℕ (zfNat.{u} j) = j from nt_zfNat j]
      by_cases hj : j < m
      · exact ⟨r, ZFSet.mem_inter.mpr ⟨hr, hrK⟩, fun _ ↦ rfl,
          fun h ↦ (hj.not_ge h).elim⟩
      · by_cases hn : NormFrom T R r (3 ^ (j + 1)) (j + 1)
        · obtain ⟨x, hx, -⟩ := hνf.2 _ hk
          obtain ⟨hxT, hxK⟩ := ZFSet.mem_inter.mp (ZFSet.pair_mem_prod.mp (hνf.1 hx)).2
          obtain ⟨L, -, H, -, -, hL, q, hqK, hq⟩ := exists_step hT hG
            (fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim : IsSettledSet V T R K ∅)
            hrK hr hn hxK hxT
          refine ⟨q, ZFSet.mem_inter.mpr ⟨hq.mem, hqK⟩, fun h ↦ (hj h).elim, fun _ _ ↦
            ⟨x, hxT, hx, hq.mem, hq.below, hq.agree, hq.full, hq.norm,
              fun _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim, ?_⟩⟩
          exact fun E hE a ha h _ ↦ hq.bad E hE a ha h
            (fun hh ↦ not_good_empty ((hL E a h).mp hh))
        · exact ⟨r, ZFSet.mem_inter.mpr ⟨hr, hrK⟩, fun _ ↦ rfl, fun _ h ↦ (hn h).elim⟩
  let s (j : ℕ) := apply f (zfNat j)
  have hsf j q : ZFSet.pair (zfNat j) q ∈ f ↔ q = s j :=
    pair_mem_iff_eq_apply hff (zfNat_mem_omega j)
  have hs j : s j ∈ K ∧ s j ∈ conds V T R := by
    have h := ZFSet.mem_inter.mp (ZFSet.pair_mem_prod.mp (hff.1 ((hsf j _).mpr rfl))).2
    exact ⟨h.2, h.1⟩
  have hss j := ((mem_conds hT.mem).mp (hs j).2).2
  have hV {i j E a} (h : Nd (s i) j E a) := h.mem_model ((mem_conds hT.mem).mp (hs i).2).1
  have hstep j : P (zfNat j) (s j) (s (j + 1)) := hstep _ (zfNat_mem_omega.{u} j)
  simp only [P, show ∀ j, de ℕ (zfNat.{u} j) = j from nt_zfNat] at hstep
  have hconst j (hj : j ≤ m) : s j = p := by
    induction j with
    | zero => exact hf0
    | succ j ih =>
      exact ((hstep j).1 (lt_of_lt_of_le (Nat.lt_succ_self j) hj)).trans
        (ih ((Nat.le_succ j).trans hj))
  have hnorm j (hj : m ≤ j) : NormFrom T R (s j) (3 ^ (j + 1)) (j + 1) := by
    induction j, hj using Nat.le_induction with
    | base => exact (hconst m le_rfl).symm ▸ hstart.mono le_rfl (Nat.zero_le _)
    | succ j hj ih =>
      obtain ⟨_, _, _, h⟩ := (hstep j).2 hj ih
      exact h.norm
  have hnext j (hj : m ≤ j) : ∃ x ∈ T, ZFSet.pair (zfNat j) x ∈ ν ∧
      IsStep V T R (s j) j x ∅ ∅ (s (j + 1)) := (hstep j).2 hj (hnorm j hj)
  have hagree i j (hj : j ≤ i + 1) E a : Nd (s (i + 1)) j E a ↔ Nd (s i) j E a := by
    by_cases hi : i < m
    · rw [(hstep i).1 hi]
    · obtain ⟨_, _, _, h⟩ := hnext i (le_of_not_gt hi)
      exact ⟨fun h' ↦ (h.agree j hj E (hV h').1 a (hV h').2).mp h',
        fun h' ↦ (h.agree j hj E (hV h').1 a (hV h').2).mpr h'⟩
  have hbelow j : Below (s (j + 1)) (s j) := by
    by_cases hj : j < m
    · rw [(hstep j).1 hj]
      exact .refl
    · obtain ⟨_, _, _, h⟩ := hnext j (le_of_not_gt hj)
      exact h.below
  have hdiag j E a (hn : Nd (s j) j E a) : Norm T R (s (j + 1)) (3 ^ j) j E a := by
    by_cases hj : j ≤ m
    · refine fun Y hY hc ↦ ?_
      have hn' := hconst j hj ▸ hn
      have hle : 3 ^ j ≤ 3 ^ (m + 1) := Nat.pow_le_pow_right (by decide) (by omega)
      obtain ⟨E', a', h', he⟩ :=
        hstart j (Nat.zero_le _) E a hn' Y hY (hc.trans (by exact_mod_cast hle))
      exact ⟨E', a', (hagree j (j + 1) le_rfl _ _).mpr ((hconst j hj).symm ▸ h'), he⟩
    · obtain ⟨j, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
      obtain ⟨_, _, _, h⟩ := hnext j (by omega)
      have hn' := (hagree j (j + 1) le_rfl _ _).mp hn
      intro Y hY hc
      obtain ⟨E', a', hn'', ha⟩ := h.bad E (hV hn').1 a (hV hn').2 hn'
        (ZFSet.notMem_empty _) Y hY hc
      exact ⟨E', a', (hagree (j + 1) (j + 1 + 1) le_rfl _ _).mpr hn'', ha⟩
  have hfull x (hx : x ∈ T) (hxK : x ∈ K) : ∃ l, ∀ E a, Nd (s l) l E a → x ∈ E := by
    obtain ⟨i, hi, hxi⟩ := hνs x (ZFSet.mem_inter.mpr ⟨hx, hxK⟩) m
    obtain ⟨x', _, hx'i, h⟩ := hnext i hi
    obtain rfl := (hνf.2 _ (zfNat_mem_omega i)).unique hxi hx'i
    refine ⟨i + 2, fun E a hn ↦ ?_⟩
    have h' := (hagree (i + 1) (i + 2) le_rfl E a).mp hn
    exact h.full E (hV h').1 a (hV h').2 h'
  refine ⟨s, f, hf, hsf, hf0, hs, ⟨hss, hagree, hbelow, ?_, ?_⟩, ?_, ?_⟩
  · intro n
    exact ⟨n, fun j hj E a h ↦ (hdiag j E a h).mono
      (hj.trans (Nat.lt_pow_self (by decide : 1 < 3)).le)⟩
  · intro i x hx
    have hxK := hx.mem_submodel hK hT.mem (hs i).1 (hss i)
    obtain ⟨j, E, a, hn, hxE⟩ := hx
    exact hfull x ((hss i).sub hn hxE) hxK
  · intro j E a hn
    by_cases hj : m ≤ j
    · exact (hdiag j E a hn).mono (Nat.pow_le_pow_right (by decide : 0 < 3) hj)
    · refine fun Y hY hc ↦ ?_
      have hj' : j ≤ m := le_of_lt (lt_of_not_ge hj)
      obtain ⟨E', a', h', hh⟩ := hstart.mono (Nat.pow_le_pow_right (by decide : 0 < 3) m.le_succ)
        le_rfl j (Nat.zero_le _) E a (hconst j hj' ▸ hn) Y hY hc
      exact ⟨E', a', (hagree j (j + 1) le_rfl _ _).mpr ((hconst j hj').symm ▸ h'), hh⟩
  · intro x hx hxK
    obtain ⟨j, hj⟩ := hfull x hx hxK
    obtain ⟨E, a, hn⟩ := (hss j).exists_nd j
    exact ⟨j, hn.inDom (hj E a hn)⟩

/-- A dense open set can be met by finitely many predense conditions while keeping the root,
provided the initial norms have room for the pruning. -/
theorem exists_rooted_finite_predense (hT : IsThinTree V T R) (hne : ∃ x, x ∈ T)
    (hp : p ∈ conds V T R) {E a D : ZFSet.{u}} (hroot : Nd p 0 E a)
    (n : ℕ) (hn : NormFrom T R p (3 ^ (n + 2)) 0)
    (hD : D ∈ V) (hDsub : D ⊆ conds V T R)
    (hopen : ∀ r ∈ D, ∀ q ∈ conds V T R, Below q r → q ∈ D)
    (hdense : ∀ r ∈ conds V T R, ∃ d ∈ D, Below d r) :
    ∃ q ∈ conds V T R, Below q p ∧ Nd q 0 E a ∧ NormFrom T R q n 0 ∧
      ∃ H ∈ fin V (conds V T R), H ⊆ D ∧ Predense V T R q H := by
  have hpV := ((mem_conds hT.mem).mp hp).1
  have hOV : ({∅} : ZFSet.{u}) ∈ V := singleton_mem (empty_mem V)
  obtain ⟨B, hB, hguide⟩ := exists_guide hT.mem hT.rel_mem hOV
  obtain ⟨C, hC, hcopy⟩ := exists_copy_code hT hOV
  obtain ⟨θ, K, hK, hk⟩ := TreePoset.exists_model_list (V := V)
    [p, D, B, C, ({∅} : ZFSet.{u})] (by simp [hpV, hD, hB, hC, hOV])
  have hg := hguide θ K hK (hk B (by simp))
  have hc := hcopy θ K hK (hk C (by simp)) ∅
  have hc' : HasCopies V T R {∅} K (fun _ ↦ True) ∅ := by
    intro X hX hXs ρ hρ hρK
    obtain ⟨o, q, ho, hoK, -, hr⟩ := hc X hX hXs ρ hρ hρK
    exact ⟨o, q, ho, hoK, trivial, hr⟩
  have hle : 2 * n ≤ 3 ^ (n + 1) := by
    rw [pow_succ]
    have hp : n ≤ 3 ^ n := (Nat.lt_pow_self (by decide : 1 < 3)).le
    omega
  obtain ⟨s, f, hf, hsf, hsp, hs, hfs, hroom, hcover⟩ := exists_rooted_fusion
    (m := n + 1) hT hg (hk p (by simp)) hp hne hn
  have h := good_root_of_dense_fusion hT hg (hk D (by simp)) hDsub hopen hdense
    (hk _ (by simp)) hc' hf hsf hs hfs (fun j E a h ↦ (hroom j E a h).mono hle) hcover
    (hsp.symm ▸ hroot)
  obtain ⟨q, -, U, hU, hUW, hq⟩ := h
  exact ⟨q, hq.mem, hsp ▸ hq.below, hq.root, hq.norm, U, hU,
    fun g hg ↦ (ZFSet.mem_inter.mp (ZFSet.pair_mem_prod.mp (hUW g hg)).2).1, hq.predense⟩

assert_standard_axioms exists_rooted_fusion
assert_standard_axioms exists_rooted_finite_predense

end TopologyByExample.Forcing.CompactLSpaces
