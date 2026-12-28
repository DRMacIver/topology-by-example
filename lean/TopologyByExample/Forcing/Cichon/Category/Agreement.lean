/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Branch
public import TopologyByExample.Forcing.Cichon.Category.Route

/-!
# Two successive agreements avoid any coded meagre set

The first agreement gives arbitrarily late intervals with room for the
required extension table. The second supplies the table on infinitely many
of these intervals. Both challenges and the response preserve readability,
so the same construction works for Boolean names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory

open Point

namespace Code

/-- First request, guaranteeing enough room for the relevant tables. -/
def budgetRequest (c : Code) : ℕ → ℕ := growth c.cost

/-- A correct table on a stage at which it is affordable. -/
def fits (c : Code) (f : ℕ → ℕ) (k v : ℕ) : Prop :=
  c.cost (capacity f k) ≤ capacity f (k + 1) ∧ v = c.table (capacity f k)

/-- Second request, allowed to depend on the first predictor. -/
def tableRequest (c : Code) (f : ℕ → ℕ) : ℕ → ℕ := request (c.fits f)

end Code

/-- A single output real from the two predictors. -/
def response (f g : ℕ → ℕ) : ℕ → ℕ := branch f (route g)

theorem avoids {c : Code} {f g : ℕ → ℕ} (hc : c.Dense)
    (hf : Agrees f c.budgetRequest) (hg : Agrees g (c.tableRequest f)) :
    ¬c.Misses (response f g) := by
  have h : ∀ N, ∃ k ≥ N, ∃ v, c.fits f k v := by
    intro N
    obtain ⟨k, hk, he⟩ := room c.cost_mono hf N
    exact ⟨k, hk, _, he, rfl⟩
  rintro ⟨N, hN⟩
  obtain ⟨k, hk, hcost, ht⟩ := successful h hg N
  exact hN _ (hk.trans ((capacity_mono f).id_le k))
    ⟨_, enters hc f (route g) k hcost ht, begins_history f (route g) _⟩

variable {B : Type u} [CompleteBooleanAlgebra B] {c : Point B → Code}
variable {f g : Point B → ℕ → ℕ}

theorem Code.Named.budgetRequest (h : Named c) (n : ℕ) :
    Readable (fun w => (c w).budgetRequest n) :=
  readable_growth (f := fun w => (c w).cost) h.cost n

theorem Code.Named.tableRequest (h : Named c) (hf : ∀ n, Readable (fun w => f w n)) (n : ℕ) :
    Readable (fun w => (c w).tableRequest (f w) n) := by
  refine readable_request (r := fun w => (c w).fits (f w)) (fun k v => ?_) n
  have hcap := readable_capacity hf k
  have hcost := hcap.bind (fun m w => (c w).cost m) h.cost
  have ht := hcap.bind (fun m w => (c w).table m) h.table
  exact ((hcost.pair (readable_capacity hf (k + 1))).test (fun p => p.1 ≤ p.2)).conj
    (ht.test fun m => v = m)

theorem readable_response (hf : ∀ n, Readable (fun w => f w n))
    (hg : ∀ n, Readable (fun w => g w n)) (n : ℕ) :
    Readable (fun w => response (f w) (g w) n) :=
  readable_branch hf (readable_route hg) n

end TopologyByExample.Forcing.BooleanCategory
