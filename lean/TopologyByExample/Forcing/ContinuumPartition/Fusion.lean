/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Elementary
public import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Anticipating finite changes in the pseudo-product

Enumerate in the ground model all pairs of elements of a countable elementary
submodel. For each finite change and dense set appearing together, make the
change, extend into the dense set, then restore the old values. The resulting
pure extensions have a common pure extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ θ N p q f : ZFSet.{u}} {hk : κ ∈ M}

/-- The record of the work at one step of the construction. -/
def Step (hk : κ ∈ M) (N e n s t : ZFSet.{u}) : Prop :=
  s ⊆ t ∧ ∀ u ∈ N, ∀ D ∈ N, apply e n = pair u D → u ∈ patches M κ →
    (poset hk).IsDense D → ∃ r ∈ D, r ∈ N ∧ (poset hk).Le r (patch s u) ∧ t = patch r s

theorem step_definable (hk : κ ∈ M) (hN : N ∈ M) (he : f ∈ M) :
    Definable3 M (Step hk N f) := by
  have hP := (poset hk).P_mem
  have hL := (poset hk).le_mem
  have hU := patches_mem hk
  have hpatch := patch_definable (M := M)
  have hl : Definable3 M fun r s u ↦ (poset hk).Le r (patch s u) := by
    have hd : Definable3 M fun r s u ↦
        ∃ t ∈ M, t = patch s u ∧ pair r t ∈ (poset hk).le := by zfdef [hpatch]
    refine hd.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, rfl, hl⟩ ↦ hl, fun h ↦ ⟨_, ?_, rfl, h⟩⟩
    exact union_mem (hρ 2) (restrict_mem (hρ 1) (sdiff_mem (dom_mem (hρ 1)) (dom_mem (hρ 2))))
  have hd : Definable1 M (poset hk).IsDense := by
    unfold ForcingPoset.IsDense ForcingPoset.Le
    zfdef
  unfold Step
  zfdef [hd, hl, hpatch]

theorem step_total (h : Model M θ N) (hP : (poset hk).P ∈ N) (hL : (poset hk).le ∈ N)
    (hf : IsFunc omega (prod N N) f) :
    ∀ n ∈ omega, ∀ s ∈ (poset hk).P ∩ N, ∃ t ∈ (poset hk).P ∩ N, Step hk N f n s t := by
  intro n hn s hs
  obtain ⟨hsP, hsN⟩ := mem_inter.mp hs
  obtain ⟨u, hu, D, hD, he⟩ := mem_prod.mp (apply_mem_codomain hf hn)
  by_cases hok : u ∈ patches M κ ∧ (poset hk).IsDense D
  · have hz := patch_cond hsP (patch_is_cond hk hok.1)
    obtain ⟨r, hr, hrN, hrz⟩ := elemSubmodel_dense_witness h.mem h.regular h.elem.2.2
      (poset hk) hP hL hD hok.2 hz (patch_elem h hsN hu)
    refine ⟨patch r s, mem_inter.mpr ⟨patch_cond hrz.mem_left hsP, patch_elem h hrN hsN⟩,
      sub_patch r s, fun v _ E _ hv _ _ ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := pair_inj.mp (he.symm.trans hv)
    exact ⟨r, hr, hrN, hrz, rfl⟩
  refine ⟨s, hs, subset_rfl, fun v _ E _ hv hvp hd ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := pair_inj.mp (he.symm.trans hv)
  exact (hok ⟨hvp, hd⟩).elim

theorem limit_cond (hfM : f ∈ M) (hf : IsFunc omega ((poset hk).P ∩ N) f)
    (h : ∀ n : ℕ, apply f (zfNat n) ⊆ apply f (zfNat (n + 1))) :
    sUnion (ran f) ∈ (poset hk).P := by
  have hp (n) : apply f (zfNat n) ∈ (poset hk).P :=
    (mem_inter.mp (apply_mem_codomain hf (zfNat_mem_omega n))).1
  have hm {m n : ℕ} (hle : m ≤ n) : apply f (zfNat m) ⊆ apply f (zfNat n) := by
    induction n, hle using Nat.le_induction with
    | base => exact subset_rfl
    | succ n _ ih => exact fun _ hz ↦ h n (ih hz)
  have hcase (s) (hs : s ∈ ran f) : ∃ n, s = apply f (zfNat n) := by
    obtain ⟨k, hk⟩ := mem_ran.mp hs
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (pair_mem_prod.mp (hf.1 hk)).1
    exact ⟨n, (apply_eq_of_mem (isFunction_of_isFunc hf) hk).symm⟩
  have hc := hasInjectionIn_ran_of_func omega_mem hfM hf
  refine sUnion_cond (ran_mem hfM) hc ?_ ?_
  · intro s hs
    obtain ⟨n, rfl⟩ := hcase s hs
    exact hp n
  intro s hs t ht
  obtain ⟨n, rfl⟩ := hcase s hs
  obtain ⟨m, rfl⟩ := hcase t ht
  rcases le_total n m with hnm | hmn
  · exact Agree.of_subset (hp n) (hp m) (hm hnm)
  exact (Agree.of_subset (hp m) (hp n) (hm hmn)).symm

/-- A pure extension anticipating all the scheduled changes. -/
theorem exists_fusion (h : Model M θ N) (hP : (poset hk).P ∈ N) (hL : (poset hk).le ∈ N)
    (hp : p ∈ (poset hk).P) (hn : p ∈ N) :
    ∃ b ∈ (poset hk).P, p ⊆ b ∧ dom b ⊆ N ∧
      ∀ u ∈ N, ∀ D ∈ N, u ∈ patches M κ → (poset hk).IsDense D →
        ∃ s ∈ (poset hk).P, ∃ r ∈ D, r ∈ N ∧ (poset hk).Le r (patch s u) ∧ patch r s ⊆ b := by
  have hN := h.elem.1
  have hc := h.elem.2.1
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hN hN) omega_mem
    (pair_mem_prod.mpr ⟨hn, hn⟩) (isCountableIn_prod hN hN hc hc)
  have hA := inter_mem (poset hk).P_mem hN
  obtain ⟨f, hfM, hf, h0, hstep⟩ := exists_sequence_of_definable hA (mem_inter.mpr ⟨hp, hn⟩)
    (step_definable hk hN he) (step_total h hP hL hef)
  have hsub {n} (hn : n ∈ omega) : apply f n ⊆ sUnion (ran f) :=
    fun _ hz ↦ mem_sUnion.mpr ⟨apply f n, mem_ran.mpr ⟨n, pair_apply_mem
      (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn)⟩, hz⟩
  refine ⟨_, limit_cond hfM hf (fun n ↦ (hstep _ (zfNat_mem_omega n)).1),
    h0 ▸ hsub omega_zero, ?_, fun u hu D hD hup hd ↦ ?_⟩
  · intro i hi
    obtain ⟨v, hv⟩ := mem_dom.mp hi
    obtain ⟨s, hs, hv⟩ := mem_sUnion.mp hv
    obtain ⟨n, hn⟩ := mem_ran.mp hs
    obtain ⟨hsP, hsN⟩ := mem_inter.mp (pair_mem_prod.mp (hf.1 hn)).2
    exact supported_of_elem h hsP hsN (mem_dom.mpr ⟨v, hv⟩)
  obtain ⟨n, hn, heq⟩ := hes _ (pair_mem_prod.mpr ⟨hu, hD⟩)
  obtain ⟨r, hr, hrN, hrz, ht⟩ :=
    (hstep n hn).2 u hu D hD (apply_eq_of_mem (isFunction_of_isFunc hef) heq) hup hd
  exact ⟨_, (mem_inter.mp (apply_mem_codomain hf hn)).1, r, hr, hrN, hrz,
    ht ▸ hsub (omega_succ hn)⟩

end TopologyByExample.Forcing.CohenPseudoProduct
