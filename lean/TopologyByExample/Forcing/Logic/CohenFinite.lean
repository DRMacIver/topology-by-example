/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CohenSupport

/-!
# The Dedekind finite set in the Cohen model

A finite pigeonhole argument is made directly at conditions.
If the last column ever occurs on a tail, pass to a condition
witnessing that occurrence and work past it. Injectivity then
removes the column from the remaining possibilities.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace BinaryCohen

open MembershipModel ForcingOrder

noncomputable section

variable {p : Condition} {f : system.Name}

private theorem pigeonhole (h : Injects.forcing system.model p omega reals f)
    (m l : Nat) (hr : ∀ n ≥ l, order.DenseBelow p (fun q => ∃ i, i < m ∧
      Edge.forcing system.model q f (num n) (real i))) : False := by
  induction m generalizing l p with
  | zero =>
    obtain ⟨_, _, i, hi, _⟩ := (hr l (Nat.le_refl _)).exists
    omega
  | succ m ih =>
    by_cases k : ∃ n, l ≤ n ∧ ∃ q, order.le q p ∧ Edge.forcing system.model q f (num n) (real m)
    · obtain ⟨n, hn, q, hq, e⟩ := k
      refine ih (h.mono hq) (n+1) (fun j hj => ?_)
      apply ((hr j (by omega)).mono hq).map
      rintro r hq' ⟨i, hi, he⟩
      refine ⟨i, ?_, he⟩
      by_cases eq : i = m
      · subst i
        have h' := h.mono (order.trans hq' hq)
        have := num_eq (h'.unique he (e.mono hq') (system.forces_zf r).named)
        omega
      omega
    · refine ih h l fun n hn => ?_
      apply (hr n hn).map
      rintro q hq ⟨i, hi, e⟩
      have ne : i ≠ m := fun eq => k ⟨n, hn, q, hq, eq ▸ e⟩
      exact ⟨i, by omega, e⟩

theorem dedekind_finite : ¬BoundedBy.forcing system.model p omega reals := by
  intro h
  obtain ⟨q, _, f, hf⟩ := h.witness.exists
  obtain ⟨m, hm⟩ := supported f
  exact pigeonhole hf m 0 (fun n _ => hm.read hf.1 n)

theorem nonempty_real {x : system.Name} (hx : system.model.mem p x reals) :
    order.DenseBelow p (fun q => ∃ k, system.model.mem q k x) := by
  apply (Symmetries.read_range invariant hx).bind
  rintro q _ ⟨i, he⟩ r hr
  obtain ⟨s, hs, k, hb⟩ := Condition.row r (i+1) (fun _ => true)
  exact ⟨s, hs, num k, (bit_one (hb i (Nat.lt_succ_self _))).right
    (he.symm.mono (order.trans hs hr))⟩

end

end BinaryCohen

end TopologyByExample.Forcing
