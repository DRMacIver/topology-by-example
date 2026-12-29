/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Resolved.ProfileUltraBlocks
import TopologyByExample.OpenProblems.Resolved.ProfileUltraCoefficients
import TopologyByExample.OpenProblems.Resolved.ProfileUltraPower
import TopologyByExample.OpenProblems.Resolved.ProfileUltraLimits
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A countable group of finite words with no nontrivial convergent sequences

Record each integral word by its evaluations on ℓ¹, its residues on
arbitrary subsets modulo powers of three, and the parity of its total.
The ℓ¹ evaluations bound all coefficients of a null sequence. For each
fixed modulus the residue tests eventually vanish uniformly by the
disjoint-block argument.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.FreeWords


noncomputable section

open Multiplicative

abbrev E := lp (fun _ : ℕ => ℝ) 1
abbrev Word := ℕ →₀ ℤ
abbrev OddTest (k : ℕ) := Multiplicative (ZMod (3 ^ k))
abbrev Parity := Multiplicative (ZMod 2)
abbrev K := (E → Circle) × (∀ k, Set ℕ → OddTest k) × Parity

open Classical in
def probe (k i : ℕ) (A : Set ℕ) : OddTest k :=
  if i ∈ A then ofAdd 1 else 1

def readWord (w : Word) : K :=
  (fun u => w.prod fun i a => Circle.exp (u i) ^ a,
    fun k A => w.prod fun i a => probe k i A ^ a, w.prod fun _ a => (ofAdd (1 : ZMod 2)) ^ a)

def writeWord : Multiplicative Word →* K where
  toFun w := readWord w.toAdd
  map_one' := by ext <;> simp [readWord]
  map_mul' w v := by
    refine Prod.ext (funext fun u => ?_) <| Prod.ext (funext fun k => funext fun A => ?_) ?_
    all_goals simp only [readWord, toAdd_mul, Prod.fst_mul, Prod.snd_mul, Pi.mul_apply]
    all_goals apply Finsupp.prod_add_index' <;> intros <;> simp [zpow_add]

abbrev H := writeWord.range

theorem circle_cont (w : Word) : Continuous (readWord w).1 := by
  apply continuous_finsetProd
  intro i _
  exact (Circle.exp.continuous.comp (lp.lipschitzWith_one_eval 1 i).continuous).zpow _

theorem circle_mul (w : Word) (u v : E) :
    (readWord w).1 (u + v) = (readWord w).1 u * (readWord w).1 v := by
  simp only [readWord, Finsupp.prod, ← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro i _
  rw [show (u + v) i = u i + v i from rfl, Circle.exp_add, mul_zpow]

theorem circle_single (w : Word) (i : ℕ) (t : ℝ) :
    (readWord w).1 (lp.single 1 i t) = Circle.exp (w i * t) := by
  simp only [readWord, Finsupp.prod, Circle.exp_intCast_mul, lp.single_apply]
  rw [Finset.prod_eq_single i]
  · rw [Pi.single_eq_same]
  · intro j _ h
    simp [Pi.single_eq_of_ne h]
  intro hi
  simp [Finsupp.notMem_support_iff.mp hi]

theorem res_single (w : Word) (k i : ℕ) :
    (readWord w).2.1 k {i} = ofAdd (w i : ZMod (3 ^ k)) := by
  simp only [readWord, Finsupp.prod]
  rw [Finset.prod_eq_single i]
  · simp [probe, ← ofAdd_zsmul, zsmul_eq_mul]
  · intro j _ h
    simp [probe, h]
  intro hi
  simp [Finsupp.notMem_support_iff.mp hi]

theorem res_mul (w : Word) (k : ℕ) (A B : Set ℕ) (hd : Disjoint A B) :
    (readWord w).2.1 k (A ∪ B) = (readWord w).2.1 k A * (readWord w).2.1 k B := by
  simp only [readWord, Finsupp.prod, ← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro i _
  by_cases hi : i ∈ A
  · simp [probe, hi, disjoint_left.mp hd hi]
  by_cases hj : i ∈ B
  · simp [probe, hi, hj]
  have hn : i ∉ A ∪ B := fun h => h.elim hi hj
  simp [probe, hi, hj, hn]

theorem res_thin (w : Word) (k : ℕ) : UltraWords.Thins ((readWord w).2.1 k) := by
  intro D hd I hi
  have hf (j : ℕ) : {i | j ∈ D i}.Finite := Set.Subsingleton.finite <|
    fun _ h _ h' => by_contra fun hn => disjoint_left.mp (hd hn) h h'
  let F := ⋃ j ∈ (w.support : Set ℕ), {i | j ∈ D i}
  have hF : F.Finite := w.support.finite_toSet.biUnion fun j _ => hf j
  refine ⟨I \ F, sdiff_subset, hi.sdiff hF, ?_⟩
  intro A ha
  apply Finset.prod_eq_one
  intro j hj
  have hn : j ∉ A := by
    intro hx
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (ha hx)
    exact hi.2 (mem_iUnion₂.mpr ⟨j, hj, hx⟩)
  simp [probe, hn]

theorem zero_of_res (w : Word) (k : ℕ)
    (hb : ∀ i, |w i| < ((3 ^ k : ℕ) : ℤ)) (hz : (readWord w).2.1 k = 1) : w = 0 := by
  ext i
  have he := congrFun hz {i}
  rw [res_single] at he
  have hd := (ZMod.intCast_zmod_eq_zero_iff_dvd (w i) (3 ^ k)).mp (congrArg toAdd he)
  apply Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd
  rw [← Nat.cast_lt (α := ℤ), Int.natCast_natAbs, Int.natCast_natAbs,
    abs_of_nonneg (Int.natCast_nonneg _)]
  exact hb i

theorem trivial_word (w : ℕ → Word) (hw : Tendsto (readWord ∘ w) atTop (𝓝 1)) :
    ∀ᶠ n in atTop, w n = 0 := by
  have hc (u) : Tendsto (fun n => (readWord (w n)).1 u) atTop (𝓝 1) :=
    tendsto_pi_nhds.mp ((continuous_fst.tendsto _).comp hw) u
  obtain ⟨k, hk⟩ := coefficients (fun n => (readWord (w n)).1)
    (fun n => circle_cont _) (fun n => circle_mul _) hc (fun n => w n)
    (fun n => circle_single _)
  have hz (A) : ∀ᶠ n in atTop, (readWord (w n)).2.1 k A = 1 := by
    have h : Tendsto (fun n => (readWord (w n)).2.1 k A) atTop (𝓝 1) :=
      tendsto_pi_nhds.mp (tendsto_pi_nhds.mp
        (((continuous_snd.fst).tendsto _).comp hw) k) A
    rwa [nhds_discrete, tendsto_pure] at h
  have h := UltraWords.rigid (f := fun n => (readWord (w n)).2.1 k)
    (fun n => res_mul _ _) hz (fun n => res_thin _ _)
  exact (hk.and h).mono fun n hn => zero_of_res _ _ hn.1 hn.2

theorem trivial (s : ℕ → H) (hs : Tendsto s atTop (𝓝 1)) :
    ∀ᶠ n in atTop, s n = 1 := by
  choose w hw using fun n => (s n).property
  let v (n) := (w n).toAdd
  have he : readWord ∘ v = fun n => (s n).val := funext hw
  have h : Tendsto (readWord ∘ v) atTop (𝓝 1) := he.symm ▸
    ((continuous_subtypeVal.tendsto _).comp hs)
  refine (trivial_word v h).mono ?_
  intro n hn
  exact Subtype.ext ((congrFun he n).symm.trans (show readWord (v n) = 1 by
    rw [hn]
    exact writeWord.map_one))

def generator (n : ℕ) : H :=
  ⟨readWord (Finsupp.single n 1), ofAdd (Finsupp.single n 1), rfl⟩

theorem gen_first (n : ℕ) (u : E) : (generator n).val.1 u = Circle.exp (u n) := by
  simp [generator, readWord, Finsupp.prod_single_index]

theorem gen_last (n : ℕ) : (generator n).val.2.2 = ofAdd (1 : ZMod 2) := by
  simp [generator, readWord, Finsupp.prod_single_index]

def missing : K := (1, 1, ofAdd 1)

theorem missing_out : missing ∉ range H.subtype := by
  rintro ⟨⟨x, w, rfl⟩, h⟩
  change readWord w.toAdd = missing at h
  have hz : w.toAdd = 0 := by
    ext i
    obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (w.toAdd i).natAbs (show 1 < (3 : ℕ) by decide)
    have he : (readWord w.toAdd).2.1 k {i} = 1 := by rw [h]; rfl
    rw [res_single] at he
    have hd := (ZMod.intCast_zmod_eq_zero_iff_dvd (w.toAdd i) (3 ^ k)).mp (congrArg toAdd he)
    exact Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd (by simpa using hk)
  rw [hz] at h
  have he : (1 : Parity) = ofAdd 1 := by
    exact congrArg (fun z : K => z.2.2) ((show readWord 0 = 1 from writeWord.map_one).symm.trans h)
  exact one_ne_zero (show (1 : ZMod 2) = 0 from congrArg toAdd he.symm)

theorem odd_pow (k n : ℕ) (h : k ≤ n) (x : OddTest k) : x ^ (3 ^ n : ℕ) = 1 := by
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [pow_add, pow_mul]
  suffices x ^ (3 ^ k : ℕ) = 1 by simp [this]
  apply toAdd.injective
  simp [toAdd_pow, nsmul_eq_mul]

theorem parity_pow (n : ℕ) : (ofAdd (1 : ZMod 2)) ^ (3 ^ n : ℕ) = ofAdd 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, pow_mul, ih]
    decide

theorem get_power (p : Ultrafilter ℕ) (hp : (p : Filter ℕ) ≤ atTop) :
    ∃ x : K, Tendsto (H.subtype ∘ generator) p (𝓝 x) ∧
      Tendsto (fun n => x ^ (3 ^ n : ℕ)) atTop (𝓝 missing) := by
  let x := (p.map (H.subtype ∘ generator)).lim
  have hx : Tendsto (H.subtype ∘ generator) p (𝓝 x) := Ultrafilter.le_nhds_lim _
  have hx₁ : x.1 = 1 := by
    funext u
    have ht : Tendsto (fun n => (generator n).val.1 u) p (𝓝 (x.1 u)) :=
      tendsto_pi_nhds.mp ((continuous_fst.tendsto _).comp hx) u
    have hu : Tendsto (fun n => u n) atTop (𝓝 0) :=
      u.property.summable_of_one.tendsto_atTop_zero
    exact tendsto_nhds_unique ht (by
      simpa only [Function.comp_def, gen_first, Pi.one_apply, Circle.exp_zero] using
        (Circle.exp.continuous.tendsto 0).comp (hu.mono_left hp))
  have hx₂ : x.2.2 = ofAdd 1 := by
    have ht : Tendsto (fun n => (generator n).val.2.2) p (𝓝 x.2.2) :=
      ((continuous_snd.snd).tendsto _).comp hx
    exact tendsto_nhds_unique ht (tendsto_nhds_of_eventually_eq (Eventually.of_forall gen_last))
  refine ⟨x, hx, ?_⟩
  apply Tendsto.prodMk_nhds
  · exact tendsto_nhds_of_eventually_eq (Eventually.of_forall fun _ => by simp [hx₁])
  apply Tendsto.prodMk_nhds
  · refine tendsto_pi_nhds.mpr fun k => tendsto_nhds_of_eventually_eq ?_
    exact (eventually_ge_atTop k).mono fun n hn => funext fun A => odd_pow k n hn (x.2.1 k A)
  exact tendsto_nhds_of_eventually_eq (Eventually.of_forall fun n => by simp [hx₂, parity_pow])

/-- A countable precompact sequentially complete abelian group outside
the class of closed subgroups of products of countably compact abelian groups. -/
public theorem countable_counterexample :
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G), Countable G ∧
      IsPrecompactGroup G ∧ T2Space G ∧ Opit2Ch38To55.IsSeqCompleteGroup G ∧
        ¬ Opit2Ch38To55.IsInClassSAbelian G := by
  have : Countable (Multiplicative Word) := (toAdd (α := Word)).injective.countable
  have hc : Countable H := (countable_range writeWord).to_subtype
  exact ⟨H, inferInstance, inferInstance, hc, UltraWords.precompact H, inferInstance,
    UltraWords.complete trivial, UltraWords.power_obstruction H.subtype IsEmbedding.subtypeVal
      generator (fun n => 3 ^ n) missing missing_out get_power⟩

/-- The negative answer to TBE-OP-2834 holds even for a countable group. -/
public theorem op2834 :
    ¬ Opit2Ch38To55.DikranjanShakhmatovPrecompactSeqCompleteCardLeCInClassS := by
  intro h
  obtain ⟨G, _, _, _, hp, ht, hs, hn⟩ := countable_counterexample
  exact hn (h G hp ht hs (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_le_continuum))

assert_standard_axioms op2834

end

end TopologyByExample.OpenProblems.Resolved.FreeWords
