/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Induction
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Excluding every quadruple in a finite time window

Combine the visit conditions for finitely many triples of times.
After an arbitrarily small change there is neither a short cycle
through the prescribed compactum nor a fourth visit to it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
private theorem combine {Y ι : Type*} [TopologicalSpace Y] {x : Y} {s : Set ι}
    (hs : s.Finite) (P : ι → Set Y) (ho : ∀ i, IsOpen (P i))
    (h : ∀ i ∈ s, closure (P i) ∈ 𝓝 x) :
    closure {y | ∀ i ∈ s, y ∈ P i} ∈ 𝓝 x := by
  induction s, hs using Set.Finite.induction_on with
  | empty => simp
  | @insert a s _ _ ih =>
    have hh := closure_inter_mem (ho a) (h a (mem_insert _ _))
      (ih fun i hi ↦ h i (mem_insert_of_mem _ hi))
    apply mem_of_superset hh
    apply closure_mono
    rintro y ⟨hy, hy'⟩ i (rfl | hi)
    · exact hy
    exact hy' i hi

variable {X : Type} [MetricSpace X] {N : ℕ}

/-- No short cycle and at most three visits to the set in
every block of length N+1 along any forward orbit. -/
def Sparse (g : X ≃ₜ X) (D : Set X) (N : ℕ) : Prop :=
  (∀ x ∈ D, AperiodicTo g N x) ∧
    ∀ i j k, 0 < i → i < j → j < k → k ≤ N → ∀ x ∈ D, Miss g D i j k x

variable [CompactSpace X] {D U : Set X} {f : X ≃ₜ X} {F : Isotopy.supportedIn U}

theorem exclude (hd : IsCompact D) (hp : Planar D) (ho : IsOpen U)
    (hh : ReturnsIn (changed f F) D U N) :
    F ∈ closure {G : Isotopy.supportedIn U | Sparse (changed f G) D N} := by
  let S := {p : ℕ × ℕ × ℕ | 0 < p.1 ∧ p.1 < p.2.1 ∧ p.2.1 < p.2.2 ∧ p.2.2 ≤ N}
  have hs : S.Finite := by
    refine ((finite_Iic N).prod ((finite_Iic N).prod (finite_Iic N))).subset ?_
    rintro ⟨i, j, k⟩ ⟨_, hj, hk, h⟩
    exact ⟨hj.le.trans (hk.le.trans h), hk.le.trans h, h⟩
  let P (p : ℕ × ℕ × ℕ) :=
    {G : Isotopy.supportedIn U | ∀ x ∈ D, Miss (changed f G) D p.1 p.2.1 p.2.2 x}
  have hP (p) : IsOpen (P p) := open_all (open_miss f U hd _ _ _) hd
  refine closure_minimal ?_ isClosed_closure (remove_periods hd hp ho hh N le_rfl)
  intro G hg
  have h : closure {y | ∀ i ∈ S, y ∈ P i} ∈ 𝓝 G := by
    refine combine hs P hP ?_
    rintro ⟨i, j, k⟩ ⟨hi, hj, hk, h⟩
    exact visits_dense hd hp ho hi hj hk
      (fun n h₁ h₂ ↦ hg.1 n h₁ (h₂.trans h))
      (fun x hx l hl ↦ hg.2 x hx l (hl.trans_le h))
  apply closure_mono _ ((open_ready f hd ho N N).inter_closure ⟨hg, mem_of_mem_nhds h⟩)
  exact fun H hH ↦ ⟨hH.1.2, fun i j k hi hj hk h ↦ hH.2 (i, j, k) ⟨hi, hj, hk, h⟩⟩

end TopologyByExample.FixedPointIndex.PlaneReturns
