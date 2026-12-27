/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Minimal

/-!
# Varying two adjacent increments

For a pair of nearby increments one may change their common midpoint
while preserving their product. Every block character then keeps the
same product. The sum of the two traces of logarithms is constant
on the same small interval for every block.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

namespace IncrementChart

variable {S : Closed ι} (D : IncrementChart S)

theorem nearby {T : Type*} [TopologicalSpace T] {t : T} {f : T → Mat ι}
    (hf : Continuous f) (hm : ∀ t, f t ∈ S) (he : cost (f t) < D.δ) :
    ∀ᶠ s in 𝓝 t, f s ∈ D.U := by
  filter_upwards [((continuous_cost.comp hf).continuousAt.tendsto.eventually
    (gt_mem_nhds he))] with s h
  exact ⟨hm s,h.le⟩

theorem adjust {g h : Mat ι} (hg : g ∈ S) (hh : h ∈ S)
    (ag : cost g < D.δ) (ah : cost h < D.δ)
    {f k : ℝ → Mat ι} (hf : Continuous f) (hk : Continuous k)
    (u : f 0 = g) (v : k 0 = h) (mf : ∀ t, f t ∈ S) (mk : ∀ t, k t ∈ S)
    (p : ∀ t, f t * k t = g * h) :
    ∀ᶠ t in 𝓝 0, f t ∈ D.U ∧ k t ∈ D.U ∧ ∀ B : Block S,
      B.tr (localLog (f t) + localLog (k t)) = B.tr (localLog g + localLog h) := by
  have h₁ := D.nearby (t := 0) hf mf (by rwa [u])
  have h₂ := D.nearby (t := 0) hk mk (by rwa [v])
  refine h₁.and (h₂.and (logs_agree (fun B : Block S ↦ fun t ↦
    B.tr (localLog (f t) + localLog (k t))) (fun B _ ↦ B.tr (localLog g + localLog h))
    ?_ (by simp [u,v])))
  filter_upwards [h₁,h₂] with t ht ht' B
  refine ⟨B.continuous_tr.continuousAt.comp
    (((D.cont _ ht.2).comp hf.continuousAt).add ((D.cont _ ht'.2).comp hk.continuousAt)),
    continuousAt_const,?_⟩
  rw [B.tr_add, B.tr_add, Complex.exp_add, Complex.exp_add,
    D.char ht,D.char ht',D.char (show g ∈ D.U from ⟨hg,ag.le⟩),
    D.char (show h ∈ D.U from ⟨hh,ah.le⟩),← B.char_mul ht.1,p, B.char_mul hg]

variable {D}

theorem Minimal.first_eq {g h : Mat ι} {l : List (Mat ι)}
    (hm : D.Minimal (g :: h :: l)) (he : energy (g :: h :: l) < D.δ) : g = h := by
  obtain ⟨hg,hl⟩ := D.allowed_cons.mp hm.allowed
  obtain ⟨hh,ht⟩ := D.allowed_cons.mp hl
  rw [energy_cons,energy_cons] at he
  have ag : cost g < D.δ := by linarith [cost_nonneg h,energy_nonneg l]
  have ah : cost h < D.δ := by linarith [cost_nonneg g,energy_nonneg l]
  let V := localLog g - localLog h
  have hv : V ∈ S.alg := S.alg.sub_mem (D.mem g hg.1 hg.2) (D.mem h hh.1 hh.2)
  let f := fun t : ℝ ↦ g * exp (t • V)
  let k := fun t : ℝ ↦ exp (t • -V) * h
  have hf : Continuous f :=
    continuous_const.mul (continuous_matrix_exp.comp (continuous_id.smul continuous_const))
  have hk : Continuous k :=
    (continuous_matrix_exp.comp (continuous_id.smul continuous_const)).mul continuous_const
  have hp (t) : f t * k t = g * h := by
    simp only [f,k,smul_neg]
    rw [mul_assoc,← mul_assoc (exp _),exp_mul_neg,one_mul]
  have ha := D.adjust hg.1 hh.1 ag ah hf hk (by simp [f]) (by simp [k])
    (fun t ↦ S.mul hg.1 (S.exp_smul_mem hv t))
    (fun t ↦ S.mul (S.exp_smul_mem (S.alg.neg_mem hv) t) hh.1) hp
  apply D.rigid g hg.1 h hh.1 hg.2 hh.2
  filter_upwards [ha] with t ht'
  have hu := hm.least (f t :: k t :: l)
    (D.allowed_cons.mpr ⟨ht'.1,D.allowed_cons.mpr ⟨ht'.2.1,ht⟩⟩) rfl
    (by rw [List.prod_cons,List.prod_cons,← mul_assoc,hp,List.prod_cons,List.prod_cons,
      mul_assoc]) (fun B ↦ by
        rw [total_cons,total_cons,total_cons,total_cons,← add_assoc,← add_assoc,B.tr_add,
          B.tr_add (localLog g + _),ht'.2.2])
  simp only [energy_cons,← add_assoc] at hu
  exact le_of_add_le_add_right hu

theorem Minimal.same {g : Mat ι} {l : List (Mat ι)}
    (hm : D.Minimal (g :: l)) (he : energy (g :: l) < D.δ) :
    ∀ h ∈ g :: l, h = g := by
  induction l generalizing g with
  | nil => simp
  | cons h l ih =>
    have e := hm.first_eq he
    have hb : energy (h :: l) < D.δ := by
      rw [energy_cons] at he
      exact (le_add_of_nonneg_left (cost_nonneg g)).trans_lt he
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · rfl
    · exact (ih hm.tail hb x hx).trans e.symm

theorem Minimal.exponential {l : List (Mat ι)} (hm : D.Minimal l) (he : energy l < D.δ) :
    total l ∈ S.alg ∧ exp (total l) = l.prod := by
  cases l with
  | nil => simp [total_nil]
  | cons g l =>
    have hg := (D.allowed_cons.mp hm.allowed).1
    have e := List.eq_replicate_of_mem (hm.same he)
    rw [e, total, List.map_replicate,List.sum_replicate,List.prod_replicate,
      Matrix.exp_nsmul,D.inv _ hg.2]
    exact ⟨S.alg.nsmul_mem (D.mem _ hg.1 hg.2) _, rfl⟩

theorem logarithm {l : List (Mat ι)} (ha : D.Allowed l) (he : energy l < D.δ) :
    ∃ X ∈ S.alg, exp X = l.prod ∧ ∀ B : Block S, B.tr X = B.tr (total l) := by
  obtain ⟨k,hk,hp,ht,e⟩ := D.minimum ha
  obtain ⟨hx,hx'⟩ := hk.exponential (e.trans_lt he)
  exact ⟨total k,hx,hx'.trans hp,ht⟩

end IncrementChart

end TopologyByExample.MaltsevCompact.Lie
