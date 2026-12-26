/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Thin

/-!
# Securing a promise over a finite set of spaces

Choose the tuple of outer limits supplied by the two-model construction.
Safety leaves an unbounded list of rows at this tuple. Thin on each of
the finitely many coordinates. The resulting single restriction protects
the anchored promise even after the conditions have been combined.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {A B W R θ K L h Y : ZFSet.{u}}

/-- Thin on each member of the support, accumulating the restrictions by union. -/
theorem thin_all (hd : δ ∈ aleph1In V) (C : T.Chain K L δ R) (hr : T.Regular)
    (hu : u ∈ T.supports) (hk : u ⊆ K) (hγ : γ ∈ δ) (hf : f ∈ T.scheme.lists)
    (hl : T.scheme.Legal u f) (hsafe : T.SafeAt u f γ) :
    ∃ z ∈ T.masks δ R, ∃ g ∈ T.scheme.lists, g ⊆ f ∧ T.scheme.Cofinal g ∧
      ∀ β ∈ aleph1In V, ∀ r ∈ T.scheme.sets, ZFSet.pair β r ∈ g → r ⊆ z := by
  obtain ⟨Y, hy, hfit, hdom⟩ := T.tuple C hu hk hγ
  obtain ⟨g₀, hg₀, hs₀, hc₀, h₀⟩ := T.permitted_list hf hy (hsafe Y hy hfit)
  obtain ⟨hs, hfin⟩ := (mem_finSubsetsIn_iff T.labels).mp hu
  have aux (s : Set ZFSet.{u}) (hfs : s.Finite) (hsu : ∀ i ∈ s, i ∈ u) :
      ∃ z ∈ T.masks δ R, ∃ g ∈ T.scheme.lists, g ⊆ g₀ ∧ T.scheme.Cofinal g ∧
        ∀ β ∈ aleph1In V, ∀ r ∈ T.scheme.sets, ZFSet.pair β r ∈ g →
          ∀ i ∈ s, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ r → ZFSet.pair i x ∈ z := by
    induction s, hfs using Set.Finite.induction_on with
    | empty =>
      exact ⟨_, T.empty_mask C hγ, g₀, hg₀, fun _ h ↦ h, hc₀,
        fun _ _ _ _ _ _ hi ↦ (Set.notMem_empty _ hi).elim⟩
    | @insert i s _ _ ih =>
      have hi := hsu i (Set.mem_insert _ _)
      obtain ⟨z, hz, g, hg, hsub, hc, hcov⟩ := ih (fun j hj ↦ hsu j (Set.mem_insert_of_mem _ hj))
      obtain ⟨w, hw, A, ha, W, hW, ho⟩ := hdom i hi
      have hlg : T.scheme.Legal u g := fun _ h ↦ hl _ (hs₀ (hsub h))
      obtain ⟨b, hb, g', hg', hsub', hc', hcov'⟩ := T.thin_one hd (hs hi) hu hi ha hW ho
        hg hlg hc (fun _ _ _ _ h ↦ h₀ _ _ (hsub h) _ hw)
      refine ⟨_, T.union_mask hd C hz hb, g', hg', fun _ h ↦ hsub (hsub' h), hc',
        fun β hβ r hr' h j hj x hx hxr ↦ ZFSet.mem_union.mpr ?_⟩
      rcases Set.mem_insert_iff.mp hj with rfl | hj
      · exact .inr (hcov' β hβ r hr' h x hx hxr)
      exact .inl (hcov β hβ r hr' (hsub' h) j hj x hx hxr)
  obtain ⟨z, hz, g, hg, hsub, hc, hcov⟩ := aux _ hfin (fun _ h ↦ h)
  refine ⟨z, hz, g, hg, fun _ h ↦ hs₀ (hsub h), hc, fun β hβ r hr' h t ht ↦ ?_⟩
  obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp ((T.scheme.mem_sets.mp hr').2 ht)
  have hiu := hr.on_support _ hu _ hβ _ hr' (hl _ (hs₀ (hsub h))) _ hi _ hx ht
  exact hcov β hβ r hr' h i hiu x hx ht

/-- The single restriction makes the left promise secure against all later changes. -/
theorem protect_promise (H : Pair T.scheme T.I θ K L h) (hr : T.Regular) (hs : T.Safe)
    (C : T.Chain K L (Model.height V K) R) (hp : p ∈ side T.scheme.system K)
    (ht : T.scheme.promise u f a ∈ p) :
    ∃ z ∈ T.masks (Model.height V K) R, ∀ b, Avoid (both h p) b z →
      T.scheme.Test (T.scheme.promise u f a) b := by
  have hpc := (ZFSet.mem_inter.mp hp).2
  have htest := (T.scheme.system.mem_conds.mp hpc).2.2.2 _ ht
  obtain ⟨hu, hf, ha, hl, -⟩ := T.scheme.promise_iff.mp htest
  obtain ⟨hg, hlg, -⟩ := T.remaining htest (trans T.poset.P_mem hpc)
  obtain ⟨hk, γ, hγ, hsafe⟩ := T.safe_below H hs hp ht
  obtain ⟨z, hz, g, -, hsub, hc, hcov⟩ :=
    T.thin_all H.iso.model₁.height_mem C hr hu hk hγ hg hlg hsafe
  refine ⟨z, hz, fun b hb ↦ T.scheme.promise_iff.mpr ⟨hu, hf, ha, hl, fun α hα ↦ ?_⟩⟩
  obtain ⟨β, hβ, hαβ, r, hsr, hrg⟩ := hc α hα
  have hm := hsub hrg
  exact ⟨β, hβ, hαβ, r, hsr, (T.mem_remain.mp hm).1,
    fun t ht' htr ↦ T.merged_row H hr hp ht hm t (hb t ht' (hcov _ hβ _ hsr hrg htr)) htr⟩

end SpaceData

end TopologyByExample.Forcing.ENS
