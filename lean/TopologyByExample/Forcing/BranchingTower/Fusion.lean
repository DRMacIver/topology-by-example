/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Fusion
public import TopologyByExample.Forcing.BranchingTower.Separated
import Mathlib.Order.Filter.Finite
import TopologyByExample.Forcing.PPoint.LimitPairs

/-!
# Fusion with values in the submodel

We prove a variant of the fusion lemma for coding conditions of a tower whose rows are separated by
countably many sets. In the construction the values on the row of the tower at the height of the
submodel `N` are always taken from a set in `N`, which changes during the construction. So the
requirements need to be met only with values of this kind.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel PartitionForcing PPointLimit BoundedQSet

/-- The requirement `n` can be met below each condition of the submodel contained in `p₀`, with
values from a set in the submodel. -/
def CanMeet (V : Set ZFSet.{u}) [TransitiveModel V] (N C A B e R δ p₀ n : ZFSet.{u}) : Prop :=
  ∀ p ∈ N, p ∈ C → p ⊆ p₀ → ∀ F ∈ V, ∀ m : ℕ, F ⊆ zfNat m → (∀ k ∈ F, Free e p k) →
    ∀ l ∈ N, l ∈ aleph1In V → ∀ t ∈ N, t ∈ powersetIn V ZFSet.omega.{u} →
      ∃ r ∈ N, r ∈ C ∧ r ⊆ p ∧ (∀ k ∈ F, Free e r k) ∧
        (∀ s ∈ C, s ⊆ r → (∀ k ∈ F, ¬Free e s k) → ZFSet.pair n s ∈ R) ∧
        (∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → ¬Free e r (zfNat k)) ∧
        ∀ k : ℕ, ZFSet.pair δ (zfNat k) ∈ B → ¬Free e r (zfNat k) → Free e p (zfNat k) →
          Follows e r t (zfNat k)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {B A e Y P p p₀ F t θ N R ν : ZFSet.{u}}

variable (S : Setting V B A e Y)

include S

omit S in
/-- The next condition for one set of values. -/
private theorem exists_next (hm : Model V θ N)
    (hfr : ∀ r ∈ N, r ∈ Cnd V B A e Y → ∀ᶠ k : ℕ in Filter.atTop,
      ZFSet.pair (Model.height V N) (zfNat k) ∈ B → Free e r (zfNat k))
    (hν : IsSurjection ZFSet.omega N ν) (hp : p ∈ Cnd V B A e Y) (hpN : p ∈ N) (hpp : p ⊆ p₀)
    (hF : F ∈ V) {m₀ : ℕ} (hFm : F ⊆ zfNat m₀) (hpF : ∀ k ∈ F, Free e p k) (n : ℕ)
    (h : CanMeet V N (Cnd V B A e Y) A B e R (Model.height V N) p₀ (zfNat n))
    (htN : t ∈ N) (ht : t ∈ powersetIn V ZFSet.omega) :
    ∀ᶠ M : ℕ in Filter.atTop, ∃ r ∈ Cnd V B A e Y,
      Next V (Cnd V B A e Y) A B e R ν (Model.height V N) (zfNat n) p F t (zfNat M) r := by
  obtain ⟨l, hl, hlN, hln⟩ := exists_index hm hν hpN n
  obtain ⟨r, hrN, hr, hrp, hrF, hrR, hrl, hrt⟩ := h p hpN hp hpp F hF _ hFm hpF l hlN hl t htN ht
  obtain ⟨c, hc, hcr⟩ := hν.2 r hrN
  obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
  obtain ⟨m, hm⟩ := Filter.eventually_atTop.mp (hfr r hrN hr)
  filter_upwards [Filter.eventually_ge_atTop m, Filter.eventually_gt_atTop c] with M hM hcM
  refine ⟨r, hr, ⟨hrp, hrF, hrR⟩, fun l' hl' h ↦ hln l' hl' h ▸ ev_iff.mpr hrl,
    fun k hk hkB hkr ↦ ?_, _, zfNat_mem_iff.mpr hcM, hcr⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  refine ⟨zfNat_mem_iff.mpr ?_, hrt k hkB hkr⟩
  by_contra hkM
  exact hkr (hm k (by omega) hkB)

/-- **Fusion.** Countably many requirements which can be met inside the submodel can be met by a
single condition `q`: for each `n` there are a set `F` of at most `n` numbers and a condition `r`
of the submodel, weaker than `q`, such that every extension of `r` defined on `F` meets the `n`-th
requirement. -/
theorem fusion (hm : Model V θ N)
    (hfr : ∀ r ∈ N, r ∈ Cnd V B A e Y → ∀ᶠ k : ℕ in Filter.atTop,
      ZFSet.pair (Model.height V N) (zfNat k) ∈ B → Free e r (zfNat k))
    (hP : P ∈ V) (hsep : Separated (aleph1In V) A P) (hPN : P ∈ N) (hR : R ∈ V)
    (hp : p ∈ Cnd V B A e Y) (hpN : p ∈ N)
    (h : ∀ n : ℕ, CanMeet V N (Cnd V B A e Y) A B e R (Model.height V N) p (zfNat n)) :
    ∃ q ∈ Cnd V B A e Y, q ⊆ p ∧ ∀ n : ℕ, ∃ F ∈ V, ∃ m : ℕ, F ⊆ zfNat m ∧ size F ≤ n ∧
      ∃ r ∈ N, r ∈ Cnd V B A e Y ∧ q ⊆ r ∧ (∀ k ∈ F, Free e r k) ∧
        ∀ s ∈ Cnd V B A e Y, s ⊆ r → (∀ k ∈ F, ¬Free e s k) → ZFSet.pair (zfNat n) s ∈ R := by
  refine S.fusion_of_next hm hR hp hpN fun ν hνV hν ↦ ⟨ν, hνV, fun n d r hrN hr hrp F hF m hFm hf ↦
    ?_, fun j hj ↦ exists_guesses S hP hsep hm hPN hνV hν hj⟩
  by_cases hex : ∃ t ∈ powersetIn V ZFSet.omega.{u}, ZFSet.pair (zfNat d) t ∈ ν
  · obtain ⟨t, ht, hdt⟩ := hex
    filter_upwards [exists_next hm hfr hν hr hrN hrp hF hFm hf n (h n)
      (ZFSet.pair_mem_prod.mp (hν.1.1 hdt)).2 ht] with M hM t' _ hdt'
    obtain rfl := (isFunction_of_isFunc hν.1).2 _ _ _ hdt hdt'
    exact hM
  · exact .of_forall fun M t ht hdt ↦ (hex ⟨t, ht, hdt⟩).elim

end TopologyByExample.Forcing.BranchingTower
