/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Tactic

/-!
# Spaces for which a join is an absolute extensor

Let the join of `K` and `L` be an absolute extensor for the compact metrizable space `X`. Then each
partial map from a closed set `C` to `K` extends to the complement of a closed set `E` which does
not meet `C` and for which `L` is an absolute extensor.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.JoinSplit

open QagtPartQ1 JoinCoord NbhdExtensor

variable {K L X : Type} [TopologicalSpace K] [TopologicalSpace L] [CompactSpace K] [CompactSpace L]
  [TopologicalSpace X]

/-- Two partial maps, to `K` and to `L`, extend to open sets which cover the space. -/
theorem exists_two_extensions [NormalSpace X] [Nonempty K] [Nonempty L]
    (hX : IsAbsExtensor X (TopJoin K L)) {C D U₀ V₀ : Set X} {φ : X → K} {ψ : X → L}
    (hC : IsClosed C) (hD : IsClosed D) (hU₀ : IsOpen U₀) (hV₀ : IsOpen V₀) (hCU : C ⊆ U₀)
    (hDV : D ⊆ V₀) (hφ : ContinuousOn φ U₀) (hψ : ContinuousOn ψ V₀) :
    ∃ (U V : Set X) (φ' : X → K) (ψ' : X → L), IsOpen U ∧ IsOpen V ∧ C ⊆ U ∧ D ⊆ V ∧
      U ∪ V = univ ∧ ContinuousOn φ' U ∧ ContinuousOn ψ' V ∧ EqOn φ' φ C ∧ EqOn ψ' ψ D := by
  classical
  have k₀ := Classical.arbitrary K
  have l₀ := Classical.arbitrary L
  let c : unitInterval := ⟨1 / 2, by constructor <;> norm_num⟩
  have hc0 : c ≠ 0 := fun h ↦ by
    have : (1 / 2 : ℝ) = 0 := congrArg Subtype.val h
    norm_num at this
  have hc1 : c ≠ 1 := fun h ↦ by
    have : (1 / 2 : ℝ) = 1 := congrArg Subtype.val h
    norm_num at this
  -- a function which is `0` on `C \ V₀`, `1` on `D \ U₀` and `1 / 2` on `C ∩ D`
  let A₀ : Set X := C ∩ V₀ᶜ
  let A₁ : Set X := D ∩ U₀ᶜ
  let A₂ : Set X := C ∩ D
  have hA₀ : IsClosed A₀ := hC.inter hV₀.isClosed_compl
  have hA₁ : IsClosed A₁ := hD.inter hU₀.isClosed_compl
  have hA₂ : IsClosed A₂ := hC.inter hD
  let v : X → unitInterval := fun x ↦ if x ∈ A₀ then 0 else if x ∈ A₁ then 1 else c
  have hv₀ : EqOn v (fun _ ↦ 0) A₀ := fun x hx ↦ ite_eq_left hx
  have h10 : ∀ x ∈ A₁, x ∉ A₀ := fun x hx h ↦ hx.2 (hCU h.1)
  have h20 : ∀ x ∈ A₂, x ∉ A₀ := fun x hx h ↦ h.2 (hDV hx.2)
  have h21 : ∀ x ∈ A₂, x ∉ A₁ := fun x hx h ↦ h.2 (hCU hx.1)
  have hv₁ : EqOn v (fun _ ↦ 1) A₁ := fun x hx ↦
    (ite_eq_right (h10 x hx)).trans (ite_eq_left hx)
  have hv₂ : EqOn v (fun _ ↦ c) A₂ := fun x hx ↦
    (ite_eq_right (h20 x hx)).trans (ite_eq_right (h21 x hx))
  obtain ⟨T, hT, hTv⟩ := exists_interval_extension (hA₀.union (hA₁.union hA₂)) (t := v)
    ((continuousOn_const.congr hv₀).union_of_isClosed ((continuousOn_const.congr
      hv₁).union_of_isClosed (continuousOn_const.congr hv₂) hA₁ hA₂) hA₀ (hA₁.union hA₂))
  have hT₀ : ∀ x ∈ A₀, T x = 0 := fun x hx ↦ (hTv (Or.inl hx)).trans (hv₀ hx)
  have hT₁ : ∀ x ∈ A₁, T x = 1 := fun x hx ↦ (hTv (Or.inr (Or.inl hx))).trans (hv₁ hx)
  have hT₂ : ∀ x ∈ A₂, T x = c := fun x hx ↦ (hTv (Or.inr (Or.inr hx))).trans (hv₂ hx)
  let t : X → unitInterval := fun x ↦ if x ∈ C then min (T x) c else max (T x) c
  have htC : EqOn t (fun x ↦ min (T x) c) C := fun x hx ↦ ite_eq_left hx
  have htD : EqOn t (fun x ↦ max (T x) c) D := fun x hx ↦ by
    by_cases hxC : x ∈ C
    · refine (ite_eq_left hxC).trans ?_
      change min (T x) c = max (T x) c
      rw [hT₂ x ⟨hxC, hx⟩, min_self, max_self]
    · exact ite_eq_right hxC
  have ht : ContinuousOn t (C ∪ D) :=
    ((hT.min continuous_const).continuousOn.congr htC).union_of_isClosed
      ((hT.max continuous_const).continuousOn.congr htD) hC hD
  have htC1 : ∀ x ∈ C, t x ≠ 1 := fun x hx h ↦ by
    rw [htC hx] at h
    exact hc1 (le_antisymm c.property.2 (h ▸ min_le_right (T x) c))
  have htD0 : ∀ x ∈ D, t x ≠ 0 := fun x hx h ↦ by
    rw [htD hx] at h
    exact hc0 (le_antisymm (h ▸ le_max_right (T x) c) c.property.1)
  have hθ : ContinuousOn (fun x ↦ mk (φ x) (ψ x) (t x)) (C ∪ D) := by
    refine continuousOn_mk ht (fun x hx h ↦ ?_) fun x hx h ↦ ?_
    · refine (hφ.continuousAt (hU₀.mem_nhds ?_)).continuousWithinAt
      by_contra hxU
      have hxD : x ∈ D := hx.resolve_left fun h ↦ hxU (hCU h)
      apply h
      refine (htD hxD).trans ?_
      change max (T x) c = 1
      rw [hT₁ x ⟨hxD, hxU⟩]
      exact max_eq_left c.property.2
    · refine (hψ.continuousAt (hV₀.mem_nhds ?_)).continuousWithinAt
      by_contra hxV
      have hxC : x ∈ C := hx.resolve_right fun h ↦ hxV (hDV h)
      apply h
      refine (htC hxC).trans ?_
      change min (T x) c = 0
      rw [hT₀ x ⟨hxC, hxV⟩]
      exact min_eq_left c.property.1
  obtain ⟨Θ, hΘ, hΘe⟩ := hX (C ∪ D) (hC.union hD) _ hθ.domRestrict
  have hΘ' : ∀ x ∈ C ∪ D, Θ x = mk (φ x) (ψ x) (t x) := fun x hx ↦ hΘe ⟨x, hx⟩
  have hp : Continuous fun x ↦ par (Θ x) := continuous_par.comp hΘ
  refine ⟨{x | par (Θ x) ≠ 1}, {x | par (Θ x) ≠ 0}, fun x ↦ left k₀ (Θ x), fun x ↦ right l₀ (Θ x),
    isOpen_ne.preimage hp, isOpen_ne.preimage hp, fun x hx ↦ ?_, fun x hx ↦ ?_, ?_,
    (continuousOn_left k₀).comp hΘ.continuousOn fun x hx ↦ hx,
    (continuousOn_right l₀).comp hΘ.continuousOn fun x hx ↦ hx, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · change par (Θ x) ≠ 1
    rw [hΘ' x (Or.inl hx)]
    exact htC1 x hx
  · change par (Θ x) ≠ 0
    rw [hΘ' x (Or.inr hx)]
    exact htD0 x hx
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : par (Θ x) = 1
    · exact Or.inr (show par (Θ x) ≠ 0 from h ▸ one_ne_zero)
    · exact Or.inl h
  · change left k₀ (Θ x) = φ x
    rw [hΘ' x (Or.inl hx)]
    exact left_mk _ _ _ (htC1 x hx)
  · change right l₀ (Θ x) = ψ x
    rw [hΘ' x (Or.inr hx)]
    exact right_mk _ _ _ (htD0 x hx)

/-- A closed set, with a map to `K` which is continuous near it. -/
structure Stage (K X : Type) [TopologicalSpace K] [TopologicalSpace X] where
  /-- The closed set. -/
  C : Set X
  /-- The neighbourhood. -/
  U : Set X
  /-- The map. -/
  φ : X → K
  /-- The set is closed. -/
  closed : IsClosed C
  /-- The neighbourhood is open. -/
  isOpen : IsOpen U
  /-- The set is in the neighbourhood. -/
  subset : C ⊆ U
  /-- The map is continuous near the set. -/
  cont : ContinuousOn φ U

/-- One step of the construction. -/
theorem Stage.exists_next [NormalSpace X] [Nonempty K] [Nonempty L]
    (hX : IsAbsExtensor X (TopJoin K L)) (s : Stage K X) {D V₀ : Set X} {ψ : X → L}
    (hD : IsClosed D) (hV₀ : IsOpen V₀) (hDV : D ⊆ V₀) (hψ : ContinuousOn ψ V₀) :
    ∃ s' : Stage K X, s.C ⊆ interior s'.C ∧ EqOn s'.φ s.φ s.C ∧
      ∃ (V : Set X) (ψ' : X → L), s'.Cᶜ ⊆ V ∧ ContinuousOn ψ' V ∧ EqOn ψ' ψ D := by
  obtain ⟨U, V, φ', ψ', hU, hV, hCU, -, hUV, hφ', hψ', hφ'e, hψ'e⟩ := exists_two_extensions hX
    s.closed hD s.isOpen hV₀ s.subset hDV s.cont hψ
  obtain ⟨O, hO, hCO, hOU⟩ := normal_exists_closure_subset (s.closed.union hV.isClosed_compl) hU
    (union_subset hCU fun x hx ↦ (hUV ▸ mem_univ x : x ∈ U ∪ V).resolve_right hx)
  refine ⟨⟨closure O, U, φ', isClosed_closure, hU, hOU, hφ'⟩, fun x hx ↦
    interior_maximal subset_closure hO (hCO (Or.inl hx)), hφ'e, V, ψ', fun x hx ↦ ?_, hψ', hψ'e⟩
  by_contra hxV
  exact hx (subset_closure (hCO (Or.inr hxV)))

/-- The splitting of the space. -/
theorem exists_split [CompactSpace X] [MetrizableSpace X] [MetrizableSpace L] [Nonempty K]
    [Nonempty L] (hL : NbhdExt L) (hX : IsAbsExtensor X (TopJoin K L)) {C U : Set X} {φ : X → K}
    (hC : IsClosed C) (hU : IsOpen U) (hCU : C ⊆ U) (hφ : ContinuousOn φ U) :
    ∃ (E : Set X) (φ' : X → K), IsClosed E ∧ Disjoint C E ∧ ContinuousOn φ' Eᶜ ∧ EqOn φ' φ C ∧
      IsAbsExtensor E L := by
  classical
  obtain ⟨D, V, ψ, hD, hV, hDV, hψ, hfam⟩ := exists_test_family hL X
  choose next h1 h2 W ψ' hW hψ' hψψ' using fun (n : ℕ) (s : Stage K X) ↦
    s.exists_next hX (hD n) (hV n) (hDV n) (hψ n)
  let s : ℕ → Stage K X := fun n ↦ Nat.rec ⟨C, U, φ, hC, hU, hCU, hφ⟩ (fun n s ↦ next n s) n
  have hs1 : ∀ n, (s n).C ⊆ interior (s (n + 1)).C := fun n ↦ h1 n (s n)
  have hs2 : ∀ n, EqOn (s (n + 1)).φ (s n).φ (s n).C := fun n ↦ h2 n (s n)
  have hmono : Monotone fun n ↦ (s n).C :=
    monotone_nat_of_le_succ fun n ↦ (hs1 n).trans interior_subset
  have heq : ∀ m n, m ≤ n → EqOn (s n).φ (s m).φ (s m).C := fun m n hmn ↦ by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ n hmn ih => exact fun x hx ↦ (hs2 n (hmono hmn hx)).trans (ih hx)
  let P : Set X := ⋃ n, (s n).C
  have hPo : IsOpen P := by
    have : P = ⋃ n, interior (s (n + 1)).C := by
      refine Subset.antisymm (iUnion_subset fun n ↦ (hs1 n).trans (subset_iUnion (fun n ↦
        interior (s (n + 1)).C) n)) (iUnion_subset fun n ↦ interior_subset.trans
        (subset_iUnion (fun n ↦ (s n).C) (n + 1)))
    rw [this]
    exact isOpen_iUnion fun _ ↦ isOpen_interior
  let φ' : X → K := fun x ↦ if h : ∃ n, x ∈ (s n).C then (s (Nat.find h)).φ x else φ x
  have hφ'eq : ∀ n, EqOn φ' (s n).φ (s n).C := fun n x hx ↦ by
    have h : ∃ n, x ∈ (s n).C := ⟨n, hx⟩
    change dite _ _ _ = _
    rw [dite_eq_left h]
    exact (heq _ n (Nat.find_min' h hx) (Nat.find_spec h)).symm
  refine ⟨Pᶜ, φ', hPo.isClosed_compl, Set.disjoint_left.2 fun x hx h ↦ h (mem_iUnion.2 ⟨0, hx⟩), ?_,
    hφ'eq 0, ?_⟩
  · rw [compl_compl]
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    have hn' := hs1 n hn
    refine ContinuousAt.continuousWithinAt ?_
    have hc : ContinuousAt (s (n + 1)).φ x := (s (n + 1)).cont.continuousAt
      ((s (n + 1)).isOpen.mem_nhds ((s (n + 1)).subset (interior_subset hn')))
    refine hc.congr ?_
    filter_upwards [isOpen_interior.mem_nhds hn'] with y hy
    exact (hφ'eq (n + 1) (interior_subset hy)).symm
  · refine hfam _ hPo.isClosed_compl fun n ↦ ⟨ψ' n (s n), (hψ' n (s n)).mono fun x hx ↦
      hW n (s n) fun h ↦ hx (mem_iUnion.2 ⟨n + 1, h⟩), (hψψ' n (s n)).mono inter_subset_left⟩

end TopologyByExample.OpenProblems.Resolved.JoinSplit
