/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Internal dependent choice with an auxiliary state

Only the first component of the sequence is needed as an internal object. The
second component is retained as witnesses to the successive transitions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A B x y : ZFSet.{u}}

/-- Internal dependent choice for a process with an auxiliary state. -/
theorem exists_sequence_with_state
    (hA : A ∈ N) (hB : B ∈ N) (hx : x ∈ A) (hy : y ∈ B)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : DefinablePred N (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)))
    (htot : ∀ n ∈ ZFSet.omega, ∀ a ∈ A, ∀ b ∈ B, ∃ c ∈ A, ∃ d ∈ B, R n a b c d) :
    ∃ f ∈ N, ZFSet.IsFunc ZFSet.omega A f ∧ apply f ∅ = x ∧
      ∃ g : ℕ → ZFSet.{u}, ∀ i : ℕ,
        R (zfNat i) (apply f (zfNat i)) (g i) (apply f (zfNat (i+1))) (g (i+1)) := by
  let X := ZFSet.prod A B
  have hX : X ∈ N := TransitiveModel.prod_mem hA hB
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hw : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  let Q (n z z') := ∃ a ∈ A, ∃ b ∈ B, z = ZFSet.pair a b ∧
    ∃ c ∈ A, ∃ d ∈ B, z' = ZFSet.pair c d ∧ R n a b c d
  have hQ : Definable3 N Q := by
    have h := DefinablePred.bex_const ht hA (DefinablePred.bex_const ht hB
      ((Delta0Pred.isPair ht hn 1 0 3).toDefinable.and
        (DefinablePred.bex_const ht hA (DefinablePred.bex_const ht hB
          ((Delta0Pred.isPair ht hn 1 0 6).toDefinable.and
            (hR.reindex (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)))))))
    exact h.of_iff fun _ _ ↦ Iff.rfl
  have htotal : ∀ n ∈ ZFSet.omega, ∀ z ∈ X, ∃ z' ∈ X, Q n z z' := by
    intro n hn z hz
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨c, hc, d, hd, h⟩ := htot _ hn _ ha _ hb
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hc, hd⟩, a, ha, b, hb, rfl, c, hc, d, hd, rfl, h⟩
  obtain ⟨s, hs, hsF, hs0, hsR⟩ := exists_sequence_of_definable hX
    (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩) hQ htotal
  let First (n a) := ∃ b ∈ B, ∃ z ∈ X, z = ZFSet.pair a b ∧ ZFSet.pair n z ∈ s
  have hd : Definable2 N First := (Delta0Pred.bex_const ht hB (Delta0Pred.bex_const ht hX
    ((Delta0Pred.isPair ht hn 3 1 0).and (Delta0Pred.pair_mem_const ht hn hs 2 0)))).toDefinable
  have hfirst : ∀ n ∈ ZFSet.omega, ∃ a ∈ A, First n a := by
    intro n hn
    have hv := apply_mem_codomain hsF hn
    obtain ⟨a, ha, b, hb, he⟩ := ZFSet.mem_prod.mp hv
    exact ⟨a, ha, b, hb, _, hv, he, pair_apply_mem (isFunction_of_isFunc hsF)
      ((dom_eq_of_isFunc hsF).symm ▸ hn)⟩
  obtain ⟨f, hf, hF, hfs⟩ := exists_selector_of_definable hw hA hd hfirst
  have he (i : ℕ) : ∃ b, apply s (zfNat i) = ZFSet.pair (apply f (zfNat i)) b := by
    obtain ⟨b, -, _, -, he, hz⟩ := hfs _ (zfNat_mem_omega i)
    exact ⟨b, (apply_eq_of_mem (isFunction_of_isFunc hsF) hz).trans he⟩
  choose g hg using he
  refine ⟨f, hf, hF, (ZFSet.pair_inj.mp ((hg 0).symm.trans hs0)).1, g, fun i ↦ ?_⟩
  obtain ⟨a, -, b, -, ha, c, -, d, -, hc, h⟩ := hsR _ (zfNat_mem_omega i)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hg i).symm.trans ha)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hg (i+1)).symm.trans hc)
  exact h

end TopologyByExample.Forcing
