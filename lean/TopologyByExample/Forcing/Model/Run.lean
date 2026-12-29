/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Model.ChoiceRecursion
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat

/-!
# Fair runs of total relations inside a transitive model

Keep the indexed graph of the run in the model. Applications that only need its
range can forget the indices without a second recursion.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A W a w : ZFSet.{u}}

/-- A run of a total relation indexed by a countable set, visiting every index infinitely often. -/
theorem exists_run_with_graph (hA : A ∈ V) (ha : a ∈ A) (hW : W ∈ V)
    (hc : IsCountableIn V W) (hw : w ∈ W)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 V R)
    (ht : ∀ w ∈ W, ∀ x ∈ A, ∃ y ∈ A, R w x y) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega A f ∧ ∃ r v : ℕ → ZFSet.{u},
      (∀ x, x ∈ f ↔ ∃ n, x = ZFSet.pair (zfNat n) (r n)) ∧
      (∀ n, r n ∈ A) ∧ r 0 = a ∧
      (∀ n, R (v n) (r n) (r (n + 1))) ∧ ∀ w ∈ W, ∀ N, ∃ n > N, v n = w := by
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have hI : ZFSet.prod W ZFSet.omega ∈ V := prod_mem hW hωV
  obtain ⟨e, he, hes⟩ := hasSurjectionIn_of_hasInjectionIn hI hωV
    (ZFSet.pair_mem_prod.mpr ⟨hw, ZFSet.omega_zero⟩)
    (isCountableIn_prod hW hωV hc isCountableIn_omega)
  have hef := isFunction_of_isFunc hes.1
  let Q (k x y : ZFSet.{u}) := ∃ w ∈ W, ∃ m ∈ ZFSet.omega.{u}, ∃ t ∈ ZFSet.prod W ZFSet.omega,
    ∃ q ∈ e, (t = ZFSet.pair w m ∧ q = ZFSet.pair k t) ∧ R w x y
  have hQ : Definable3 V Q := by
    have htr := trans (M := V)
    refine (DefinablePred.bex_const htr hW (DefinablePred.bex_const htr hωV
      (DefinablePred.bex_const htr hI (DefinablePred.bex_const htr he
        (((PureDelta0.isPair 3 2 1).and (PureDelta0.isPair 4 1 0)).toDefinablePred.and
          (hR.reindex (fun | 0 => 3 | 1 => 5 | _ => 6))))))).of_iff fun _ _ ↦ ?_
    exact Iff.rfl
  obtain ⟨f, hf, hfA, hf0, hfs⟩ := exists_sequence_of_definable hA ha hQ fun k hk x hx ↦ by
    obtain ⟨w, hw, m, hm, he'⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hes.1 hk)
    obtain ⟨y, hy, hxy⟩ := ht w hw x hx
    exact ⟨y, hy, w, hw, m, hm, _, apply_mem_codomain hes.1 hk, _,
      pair_apply_mem hef ((dom_eq_of_isFunc hes.1).symm ▸ hk), ⟨he', rfl⟩, hxy⟩
  have hv (n : ℕ) : ∃ w, (∃ m, ZFSet.pair (zfNat n) (ZFSet.pair w m) ∈ e) ∧
      R w (apply f (zfNat n)) (apply f (zfNat (n + 1))) := by
    obtain ⟨w, -, m, -, t, -, q, hq, ⟨rfl, rfl⟩, h⟩ := hfs (zfNat n) (zfNat_mem_omega n)
    exact ⟨w, ⟨m, hq⟩, h⟩
  choose v hve hvR using hv
  have hff := isFunction_of_isFunc hfA
  refine ⟨f, hf, hfA, fun n ↦ apply f (zfNat n), v, fun x ↦ ?_,
    fun n ↦ apply_mem_codomain hfA (zfNat_mem_omega n), hf0, hvR, fun w hw N ↦ ?_⟩
  · constructor
    · intro hx
      obtain ⟨k, hk, y, -, rfl⟩ := ZFSet.mem_prod.mp (hfA.1 hx)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨n, congrArg (ZFSet.pair _) (apply_eq_of_mem hff hx).symm⟩
    · rintro ⟨n, rfl⟩
      exact pair_apply_mem hff ((dom_eq_of_isFunc hfA).symm ▸ zfNat_mem_omega n)
  · have hk (m : ℕ) : ∃ n : ℕ, ZFSet.pair (zfNat n) (ZFSet.pair w (zfNat m)) ∈ e := by
      obtain ⟨k, hk, hke⟩ := hes.2 _ (ZFSet.pair_mem_prod.mpr ⟨hw, zfNat_mem_omega m⟩)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨n, hke⟩
    choose k hk using hk
    have hinj : Function.Injective k := fun m n hmn ↦ by
      have h₁ := hk m
      rw [hmn] at h₁
      have h₂ := (ZFSet.pair_inj.mp (hef.2 _ _ _ h₁ (hk n))).2
      exact zfNat_injective h₂
    obtain ⟨_, ⟨m, rfl⟩, hm⟩ := Set.Infinite.exists_gt
      (Set.infinite_range_of_injective hinj) N
    obtain ⟨m', hm'⟩ := hve (k m)
    exact ⟨k m, hm, (ZFSet.pair_inj.mp (hef.2 _ _ _ hm' (hk m))).1⟩

/-- A run of a total relation together with its index. -/
theorem exists_graph_run (hA : A ∈ V)
    (ha : a ∈ A) (hW : W ∈ V)
    (hc : IsCountableIn V W) (hw : w ∈ W)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 V R)
    (ht : ∀ w ∈ W, ∀ x ∈ A, ∃ y ∈ A, R w x y) :
    ∃ F ∈ V, ∃ r v : ℕ → ZFSet.{u}, (∀ z, z ∈ F ↔ ∃ n, z = ZFSet.pair (zfNat n) (r n)) ∧
      (∀ n, r n ∈ A) ∧ r 0 = a ∧ (∀ n, R (v n) (r n) (r (n + 1))) ∧
        ∀ w ∈ W, ∀ N, ∃ n > N, v n = w := by
  obtain ⟨f, hf, -, h⟩ := exists_run_with_graph hA ha hW hc hw hR ht
  exact ⟨f, hf, h⟩

end TopologyByExample.Forcing.TransitiveModel
