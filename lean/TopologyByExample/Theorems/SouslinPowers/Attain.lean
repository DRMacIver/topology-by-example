/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Cylinders

/-!
# Realizing a covering rectangle above a tuple of rows

Several coordinates may project the same integer row onto the
same summand. Temporarily set them equal, choose a covering
member there, then force its finitely many tests simultaneously
on each distinct row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {I : Type} {n : ℕ}

namespace Family

variable (P : Family I)

/-- A product of projected cones in a prescribed list of summands. -/
def box (σ : Fin n → I) (u : Fin n → Node) :=
  {x : Fin n → P.X | ∀ k, x k ∈ P.cone (σ k) (u k)}

/-- The product of a set with itself a finite number of times. -/
def power (S : Set P.X) (n : ℕ) := {x : Fin n → P.X | ∀ k, x k ∈ S}

variable {ι : Type*} {S : Set P.X} {U : ι → Set (Fin n → P.X)}

/-- When the list of summands misses a projected bit, every open
cover of a subspace power admits a compatible rectangle above
any initial rows of a covered tuple. -/
theorem attain [Nonempty (Fin n)] (ho : ∀ j, IsOpen (U j))
    (hc : P.power S n ⊆ ⋃ j, U j) {σ : Fin n → I} (hs : ∃ i, i ∉ range σ)
    {a : Ω} {π : Fin n → ℕ} {x : Fin n → P.X} (hx : x ∈ P.power S n)
    (he : ∀ k, x k ∈ P.cone (σ k) (a, π k)) :
    ∃ q, Coherent π q ∧ (∀ k, Le P.rows (a, π k) (q k)) ∧
      ∃ j, P.box σ q ⊆ U j := by
  let key (k) := (π k,σ k)
  let r (k) := invFun key (key k)
  have hr (k) : key (r k) = key k := apply_invFun_apply
  have hπ (k) : π (r k) = π k := congrArg Prod.fst (hr k)
  have hσ (k) : σ (r k) = σ k := congrArg Prod.snd (hr k)
  let y (k) := x (r k)
  have hy (k) : y k ∈ P.cone (σ k) (a, π k) := by
    simpa only [hπ,hσ,y] using he (r k)
  obtain ⟨j,hj⟩ := mem_iUnion.mp (hc (show y ∈ P.power S n from fun k ↦ hx (r k)))
  obtain ⟨F,hF⟩ := P.power_cylinder (ho j) hj
  choose w hw hb using fun m ↦ P.simultaneous hs (a,m) F
    (fun i ↦ P.code (x (invFun key (m,i))))
  refine ⟨w ∘ π,fun _ _ h ↦ congrArg w h,fun k ↦ hw _,j,fun z hz ↦ hF z ?_ ?_⟩
  · intro k
    obtain ⟨s,-,hs⟩ := hz k
    obtain ⟨t,-,ht⟩ := hy k
    rw [← hs,← ht]
  intro k b hb'
  rcases lt_or_ge b (levels a) with h | h
  · exact (P.cone_bit (P.cone_mono _ (hw _) (hz k)) h).trans (P.cone_bit (hy k) h).symm
  exact hb (π k) (σ k) (mem_range_self k) (z k) (hz k) b hb' h

end Family

end TopologyByExample.ProjectivePowers
