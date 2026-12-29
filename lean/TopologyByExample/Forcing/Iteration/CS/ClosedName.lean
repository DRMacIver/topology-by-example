/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.Iteration.Maximum

/-!
# Names for lower bounds in a countably closed iterand

A name for a countable chain, possibly empty, has a lower bound named by
an element of the given pool. The chain need only be linearly ordered
in each extension. No particular enumeration is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
  {Y : ZFSet.{u}}

/-- Choose a single admissible name for a lower bound of a name for a countable chain. -/
theorem chain_name (hY : Y ∈ M.carrier) (hn : IsName P.P Y)
    (hc : ∀ G (hg : IsGeneric P G), IsCountablyClosedIn (M.extend P hg).carrier (Q.eval hg))
    (h : ∀ G (hg : IsGeneric P G), IsCountableIn (M.extend P hg).carrier (val G Y) ∧
      val G Y ⊆ (Q.eval hg).P ∧
      ∀ x ∈ val G Y, ∀ y ∈ val G Y, (Q.eval hg).Le x y ∨ (Q.eval hg).Le y x) :
    ∃ τ ∈ Q.B, ForcesMem P P.one τ Q.qP ∧
      ∀ G (hg : IsGeneric P G), ∀ v ∈ val G Y, (Q.eval hg).Le (val G τ) v := by
  let ψ := fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ ρ 1 ∧ ∀ v ∈ ρ 3, ZFSet.pair (ρ 0) v ∈ ρ 2
  have hψ : PureDelta0 ψ :=
    (PureDelta0.mem 0 1).and (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 3))
  let ν : ℕ → ZFSet.{u}
    | 0 => Q.qP
    | 1 => Q.qLe
    | _ => Y
  have hm (i) : ν i ∈ M.carrier := by
    rcases i with _ | _ | _
    exacts [Q.Q_P_mem, Q.Q_le_mem, hY]
  have he (i) : IsName P.P (ν i) := by
    rcases i with _ | _ | _
    exacts [Q.Q_P_name, Q.Q_le_name, hn]
  have hi {G} (hg : IsGeneric P G) (y) :
      ψ (envCons y (val G ∘ ν)) ↔
        y ∈ (Q.eval hg).P ∧ ∀ v ∈ val G Y, (Q.eval hg).Le y v := by
    simp only [ForcingPoset.Le, Q.eval_P, Q.eval_le]
    rfl
  obtain ⟨μ, hμ, hμn, hval⟩ :=
    (P.uniform_name_iff hψ.toPureFormula hm he P.one_mem_P).mp fun G hg _ ↦ by
      obtain ⟨hcY, hsub, hlin⟩ := h G hg
      have hs := (isCountablyClosedIn_iff_isSigmaClosed _).mp (hc G hg)
      obtain ⟨y, hy, -, hl⟩ := hs.chain_bound (Q.eval hg).one_mem_P
        ⟨Y, hY, hn, rfl⟩ hcY (fun v hv ↦ (Q.eval hg).le_one v (hsub hv)) hlin
      exact ⟨y, trans (Q.eval hg).P_mem hy, (hi hg _).mpr ⟨hy, hl⟩⟩
  have hmem : ForcesMem P P.one μ Q.qP :=
    (forcesMem_iff_forall_generic M P P.one_mem_P hμ Q.Q_P_mem hμn Q.Q_P_name).mpr
      fun G hg ho ↦ by
        rw [← Q.eval_P hg]
        exact ((hi hg _).mp (hval G hg ho)).1
  obtain ⟨τ, hτ, heq⟩ := Q.B_full P.one P.one_mem_P μ hμ hμn hmem
  have hb (G) (hg : IsGeneric P G) : val G τ ∈ (Q.eval hg).P ∧
      ∀ v ∈ val G Y, (Q.eval hg).Le (val G τ) v := by
    rw [(truth_eq hg (trans Q.B_mem hτ) hμ (Q.B_names _ hτ) hμn).mpr ⟨_, hg.one_mem, heq⟩]
    exact (hi hg _).mp (hval G hg hg.one_mem)
  refine ⟨τ, hτ, ?_, fun G hg ↦ (hb G hg).2⟩
  refine (forcesMem_iff_forall_generic M P P.one_mem_P (trans Q.B_mem hτ) Q.Q_P_mem
    (Q.B_names _ hτ) Q.Q_P_name).mpr fun G hg _ ↦ ?_
  rw [← Q.eval_P hg]
  exact (hb G hg).1

end TopologyByExample.Forcing.ForcedPosetData
