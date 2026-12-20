/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.FusionChoice

/-!
# Interpreting a sequence of conditions at a fixed coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreeIterFusion

/-- Evaluate the entries of the active tail of an internal sequence in a generic extension.
The first entry of the tail is repeated to retain the original indices of subsequent terms. -/
theorem interpretedSequence (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (Q : ForcedPosetData M P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {seq ξ C : ZFSet.{u}} (hseq : seq ∈ M.carrier) (hF : ZFSet.IsFunc ZFSet.omega C seq)
    (hξ : ξ ∈ M.carrier) (N : ℕ)
    (hentry : ∀ k : ℕ, N ≤ k →
      let p := apply seq (zfNat k)
      IsFunction p ∧ ξ ∈ dom p ∧ apply p ξ ∈ Q.B ∧ val G (apply p ξ) ∈ (Q.eval hG).P) :
    ∃ T ∈ (M.extend P hG).carrier, ZFSet.IsFunc ZFSet.omega (Q.eval hG).P T ∧
      ∀ n : ℕ, apply T (zfNat n) =
        val G (apply (apply seq (zfNat (max n N))) ξ) := by
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  obtain ⟨E, hEM, hEN, hEval⟩ := exists_evalGraph_name P Q.B_mem
  have hE : val G E ∈ MG := ⟨E, hEM, hEN, rfl⟩
  have hω : ZFSet.omega ∈ MG := TransitiveModel.omega_mem
  have hN : zfNat N ∈ MG := TransitiveModel.trans hω (zfNat_mem_omega N)
  have hs : seq ∈ MG := subset_genericExtension P hG.one_mem hseq
  have hx : ξ ∈ MG := subset_genericExtension P hG.one_mem hξ
  have hB : Q.B ∈ MG := subset_genericExtension P hG.one_mem Q.B_mem
  have hY : (Q.eval hG).P ∈ MG := (Q.eval hG).P_mem
  have hr : ran seq ∈ MG := ran_mem hs
  let T := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ t ∈ (Q.eval hG).P,
    z = ZFSet.pair n t ∧ ∃ p ∈ ran seq,
      ((zfNat N ⊆ n ∧ ZFSet.pair n p ∈ seq) ∨
        (n ∈ zfNat N ∧ ZFSet.pair (zfNat N) p ∈ seq)) ∧
      ∃ σ ∈ Q.B, ZFSet.pair ξ σ ∈ p ∧ ZFSet.pair σ t ∈ val G E)
    (ZFSet.prod ZFSet.omega (Q.eval hG).P)
  have hTM : T ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ n ∈ ρ 1, ∃ t ∈ ρ 3,
        ρ 0 = ZFSet.pair n t ∧ ∃ p ∈ ρ 8,
          ((ρ 5 ⊆ n ∧ ZFSet.pair n p ∈ ρ 4) ∨
            (n ∈ ρ 5 ∧ ZFSet.pair (ρ 5) p ∈ ρ 4)) ∧
          ∃ σ ∈ ρ 2, ZFSet.pair (ρ 6) σ ∈ p ∧ ZFSet.pair σ t ∈ ρ 7) :=
      PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 10 ((((PureDelta0.subset 8 2).and (PureDelta0.pair_mem 2 0 7)).or
          ((PureDelta0.mem 2 8).and (PureDelta0.pair_mem 8 0 7))).and
            (PureDelta0.bex 5 ((PureDelta0.pair_mem 10 0 1).and
              (PureDelta0.pair_mem 0 2 11)))))))
    have hD := hRaw.toDefinable1 (M := MG)
      [ZFSet.omega, Q.B, (Q.eval hG).P, seq, zfNat N, ξ, val G E, ran seq] (by
        intro z hz
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hω hY)
  have hT (n : ℕ) (t) : ZFSet.pair (zfNat n) t ∈ T ↔
      t = val G (apply (apply seq (zfNat (max n N))) ξ) := by
    obtain ⟨hf, hdom, hσ, hval⟩ := hentry (max n N) (le_max_right _ _)
    constructor
    · intro ht
      obtain ⟨_, i, _, u, _, heq, p, _, hp, σ, _, hσp, hσu⟩ := ZFSet.mem_sep.mp ht
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      have hp' : ZFSet.pair (zfNat (max n N)) p ∈ seq := by
        rcases hp with ⟨hk, hp⟩ | ⟨hk, hp⟩
        · rwa [max_eq_left (zfNat_subset_iff.mp hk)]
        · rwa [max_eq_right (zfNat_mem_iff.mp hk).le]
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hF) hp'
      obtain rfl := apply_eq_of_mem hf hσp
      obtain ⟨η, _, _, hη⟩ := (hEval hG.one_mem _).mp hσu
      exact (ZFSet.pair_inj.mp hη).2.trans (congrArg (val G) (ZFSet.pair_inj.mp hη).1.symm)
    · rintro rfl
      have hp := pair_apply_mem (isFunction_of_isFunc hF)
        ((dom_eq_of_isFunc hF).symm ▸ zfNat_mem_omega (max n N))
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hval⟩,
        _, zfNat_mem_omega n, _, hval, rfl, _, mem_ran.mpr ⟨_, hp⟩, ?_, _, hσ,
        pair_apply_mem hf hdom, (hEval hG.one_mem _).mpr ⟨_, hσ, Q.B_names _ hσ, rfl⟩⟩
      rcases le_or_gt N n with hn | hn
      · exact Or.inl ⟨zfNat_subset_iff.mpr hn, by simpa only [max_eq_left hn] using hp⟩
      · exact Or.inr ⟨zfNat_mem_iff.mpr hn, by simpa only [max_eq_right hn.le] using hp⟩
  have hTF : ZFSet.IsFunc ZFSet.omega (Q.eval hG).P T := by
    refine ⟨fun _ h => (ZFSet.mem_sep.mp h).1, fun i hi => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    exact ⟨_, (hT n _).mpr rfl, fun t ht => (hT n t).mp ht⟩
  exact ⟨T, hTM, hTF, fun n => apply_eq_of_mem (isFunction_of_isFunc hTF) ((hT n _).mpr rfl)⟩

end TopologyByExample.Forcing.TreeIterFusion
