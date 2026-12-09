/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.StrongD.Spec

/-!
# The spaces of Jin, Miao and Li's strong `d`-space examples

Jin, Miao and Li (arXiv:2109.11299, preprint, Section 3) answer two questions of Xu and Zhao on
strong `d`-spaces with four closely related posets `L`, `P`, `Q` and `M` (their Examples 3.2,
3.4, 3.5 and 3.6). Each consists of a chain `1 < 2 < 3 < ⋯` with a supremum `ω`, an extra point
`a`, maximal points `a₁, a₂, …` with `n ≤ aₖ` exactly when `n ≤ k` and `a ≤ aₖ` for all `k`, and
a set of maximal points above both `ω` and `a`: countably many points `βₙ` in `L`, one point `β` in
`P`, none in `Q`, and two points `α, β` in `M`.

Here these are a single type `Pt fine T`, whose points above `ω` and `a` are indexed by `T`. The
chain and the points `aₖ` are indexed from `0` (the paper indexes from `1`). The open sets are
the upper sets `U` such that `ω ∈ U` forces some point of the chain into `U`, and such that either
all but finitely many `aₖ` lie in `U`, or `U` consists of points `aₖ` only; when `fine = false`,
the second alternative is restricted to `U = ∅`. For this order, an upper set satisfies the
condition on `ω` exactly when it is Scott open, so `Pt true ℕ` is the space `(L, τ_L)` of Example
3.2 (with `τ_L = τ₁ ∪ τ₂`), and `Pt false T` for `T = Unit`, `Empty`, `Bool` are the spaces `P`,
`Q`, `M` of Examples 3.4–3.6. The Lean definition states the condition on `ω` directly instead of
Scott openness; their equivalence for this order is a remark and is not formalized.

## Main results

* `Pt.specLe_iff`: the specialization order of `Pt fine T` is the defining order.
* `Pt.instT0Space`: each `Pt fine T` is `T₀`.
* `Pt.isStrongDSpace`: if `T` is nonempty, `Pt fine T` is a strong `d`-space. This is Claim 3
  of Example 3.2 (for `L`) and the statements of Examples 3.4 and 3.6 (for `P`, `M`), whose proofs
  the paper describes as similar. The proof follows the four cases of the paper, preceded by the
  reduction (stated in the paper without proof) to directed sets that are infinite subsets of the
  chain.
* `Pt.continuous_map`: relabelling the top points along any function `T → T'` is continuous.
  This covers the inclusions `Q → P`, `P → M` and the map `h : P → M` of the proof of Theorem 3.7.
* `Pt.omega_mem_closure`: `ω` lies in the closure of the chain.

The paper was read directly (arXiv version) in writing this file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.StrongD

open TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- The points of Jin–Miao–Li's posets: a chain `nat i`, maximal points `an k`, the supremum
`omega` of the chain, an extra point `a`, and maximal points `top t` above `omega` and `a`. The
parameter `fine` only selects the topology. -/
inductive Pt (fine : Bool) (T : Type) : Type
  /-- The points `0 < 1 < 2 < ⋯` of the chain. -/
  | nat : ℕ → Pt fine T
  /-- The maximal points `aₖ`. -/
  | an : ℕ → Pt fine T
  /-- The supremum `ω` of the chain. -/
  | omega : Pt fine T
  /-- The extra point `a`, below every `aₖ` and every top point. -/
  | a : Pt fine T
  /-- The maximal points above `ω` and `a`. -/
  | top : T → Pt fine T

namespace Pt

variable {fine : Bool} {T : Type}

/-- The order of `Pt fine T`. -/
def Le : Pt fine T → Pt fine T → Prop
  | nat i, nat j => i ≤ j
  | nat _, omega => True
  | nat i, an k => i ≤ k
  | nat _, top _ => True
  | omega, omega => True
  | omega, top _ => True
  | a, a => True
  | a, an _ => True
  | a, top _ => True
  | an k, an l => k = l
  | top s, top t => s = t
  | _, _ => False

/-- Reflexivity of `Pt.Le`. -/
theorem Le.refl' (x : Pt fine T) : Le x x := by
  cases x <;> simp [Le]

/-- Transitivity of `Pt.Le`. -/
theorem Le.trans' {x y z : Pt fine T} (h₁ : Le x y) (h₂ : Le y z) : Le x z := by
  cases x <;> cases y <;> cases z <;> simp_all [Le] <;> omega

/-- Antisymmetry of `Pt.Le`. -/
theorem Le.antisymm' {x y : Pt fine T} (h₁ : Le x y) (h₂ : Le y x) : x = y := by
  cases x <;> cases y <;> simp_all [Le]; omega

/-- `Pt fine T` is partially ordered by `Pt.Le`. -/
instance : PartialOrder (Pt fine T) where
  le := Le
  le_refl := Le.refl'
  le_trans _ _ _ := Le.trans'
  le_antisymm _ _ := Le.antisymm'

/-- The order of `Pt fine T` is `Pt.Le`. -/
theorem le_def {x y : Pt fine T} : x ≤ y ↔ Le x y := Iff.rfl

/-- The open sets of `Pt fine T`. -/
def IsOpenPt (U : Set (Pt fine T)) : Prop :=
  IsUpperSet U ∧ (omega ∈ U → ∃ i, nat i ∈ U) ∧
    ((∃ N, ∀ k, N ≤ k → an k ∈ U) ∨ (U ⊆ range an ∧ (fine = false → U = ∅)))

/-- The chain is increasing. -/
theorem nat_le_nat {i j : ℕ} (h : i ≤ j) : (nat i : Pt fine T) ≤ nat j := h

/-- The topology of `Pt fine T`, whose open sets are given by `Pt.IsOpenPt`. -/
instance : TopologicalSpace (Pt fine T) where
  IsOpen := IsOpenPt
  isOpen_univ := ⟨isUpperSet_univ, fun _ ↦ ⟨0, trivial⟩, Or.inl ⟨0, fun _ _ ↦ trivial⟩⟩
  isOpen_inter := by
    rintro U V ⟨hU, hUo, hUc⟩ ⟨hV, hVo, hVc⟩
    refine ⟨hU.inter hV, fun h ↦ ?_, ?_⟩
    · obtain ⟨i, hi⟩ := hUo h.1
      obtain ⟨j, hj⟩ := hVo h.2
      exact ⟨max i j, hU (nat_le_nat (le_max_left i j)) hi,
        hV (nat_le_nat (le_max_right i j)) hj⟩
    · rcases hUc with ⟨N, hN⟩ | ⟨hUs, hUe⟩
      · rcases hVc with ⟨M, hM⟩ | ⟨hVs, hVe⟩
        · exact Or.inl ⟨max N M, fun k hk ↦
            ⟨hN k (le_of_max_le_left hk), hM k (le_of_max_le_right hk)⟩⟩
        · exact Or.inr ⟨inter_subset_right.trans hVs, fun hf ↦ by simp [hVe hf]⟩
      · exact Or.inr ⟨inter_subset_left.trans hUs, fun hf ↦ by simp [hUe hf]⟩
  isOpen_sUnion := by
    intro S hS
    refine ⟨isUpperSet_sUnion fun U hU ↦ (hS U hU).1, ?_, ?_⟩
    · rintro ⟨U, hU, hoU⟩
      obtain ⟨i, hi⟩ := (hS U hU).2.1 hoU
      exact ⟨i, U, hU, hi⟩
    · by_cases h : ∃ U ∈ S, ∃ N, ∀ k, N ≤ k → an k ∈ U
      · obtain ⟨U, hU, N, hN⟩ := h
        exact Or.inl ⟨N, fun k hk ↦ ⟨U, hU, hN k hk⟩⟩
      · push Not at h
        have hs : ∀ U ∈ S, U ⊆ range an ∧ (fine = false → U = ∅) := fun U hU ↦
          ((hS U hU).2.2.resolve_left fun ⟨N, hN⟩ ↦ by
            obtain ⟨k, hk, hk'⟩ := h U hU N
            exact hk' (hN k hk))
        refine Or.inr ⟨sUnion_subset fun U hU ↦ (hs U hU).1, fun hf ↦ ?_⟩
        exact sUnion_eq_empty.2 fun U hU ↦ (hs U hU).2 hf

/-- The open sets of `Pt fine T` are those satisfying `Pt.IsOpenPt`. -/
theorem isOpen_iff {U : Set (Pt fine T)} : IsOpen U ↔ IsOpenPt U := Iff.rfl

/-- Open sets of `Pt fine T` are upper sets. -/
theorem isUpperSet_of_isOpen {U : Set (Pt fine T)} (hU : IsOpen U) : IsUpperSet U := hU.1

/-- The complement of a principal down-set is open. -/
theorem isOpen_compl_Iic (y : Pt fine T) : IsOpen (Iic y)ᶜ := by
  refine ⟨fun x z hxz hx hz ↦ hx (le_trans hxz hz), fun ho ↦ ?_, ?_⟩
  · cases y with
    | nat j => exact ⟨j + 1, fun h ↦ by simp [le_def, Le] at h⟩
    | an k => exact ⟨k + 1, fun h ↦ by simp [le_def, Le] at h⟩
    | omega => simp_all
    | a => exact ⟨0, fun h ↦ by simp [le_def, Le] at h⟩
    | top t => exact (ho trivial).elim
  · left
    cases y with
    | an j => exact ⟨j + 1, fun k hk h ↦ by simp [le_def, Le] at h; omega⟩
    | _ => exact ⟨0, fun k _ h ↦ by simp [le_def, Le] at h⟩

/-- The specialization order of `Pt fine T` is its defining order. -/
theorem specLe_iff {x y : Pt fine T} : SpecLe x y ↔ x ≤ y :=
  specLe_iff_le (fun _ hU ↦ isUpperSet_of_isOpen hU) isOpen_compl_Iic

/-- Each `Pt fine T` is `T₀`. -/
instance instT0Space : T0Space (Pt fine T) := by
  refine ⟨fun x y h ↦ ?_⟩
  rw [inseparable_iff_specializes_and, specializes_iff_mem_closure,
    specializes_iff_mem_closure] at h
  exact le_antisymm (specLe_iff.1 h.2) (specLe_iff.1 h.1)

/-- The points `aₖ` are maximal. -/
theorem an_maximal {k : ℕ} {z : Pt fine T} (h : an k ≤ z) : z = an k := by
  cases z <;> simp_all [le_def, Le]

/-- The top points are maximal. -/
theorem top_maximal {t : T} {z : Pt fine T} (h : top t ≤ z) : z = top t := by
  cases z <;> simp_all [le_def, Le]

/-- In a directed subset of `Pt fine T` without a greatest element, every point is a point of
the chain, and the chain points of the set are unbounded. -/
theorem directed_nat {D : Set (Pt fine T)} (hDne : D.Nonempty)
    (hdir : ∀ x ∈ D, ∀ y ∈ D, ∃ z ∈ D, x ≤ z ∧ y ≤ z) (hg : ∀ g ∈ D, ∃ d ∈ D, ¬ d ≤ g) :
    (∀ d ∈ D, ∃ j, d = nat j) ∧ ∀ k, ∃ j, k ≤ j ∧ nat j ∈ D := by
  have hmax : ∀ z ∈ D, (∀ w, z ≤ w → w = z) → False := by
    intro z hz hzm
    obtain ⟨e, he, hez⟩ := hg z hz
    obtain ⟨w, hw, hzw, hew⟩ := hdir z hz e he
    exact hez (hzm w hzw ▸ hew)
  have hnat : ∀ d ∈ D, ∃ j, d = nat j := by
    intro d hd
    obtain ⟨e, he, hed⟩ := hg d hd
    obtain ⟨z, hz, hdz, hez⟩ := hdir d hd e he
    cases d with
    | nat j => exact ⟨j, rfl⟩
    | an k => exact (hmax _ hd fun _ ↦ an_maximal).elim
    | top t => exact (hmax _ hd fun _ ↦ top_maximal).elim
    | omega =>
      cases z with
      | omega => exact (hed hez).elim
      | top t => exact (hmax _ hz fun _ ↦ top_maximal).elim
      | _ => simp [le_def, Le] at hdz
    | a =>
      cases z with
      | a => exact (hed hez).elim
      | top t => exact (hmax _ hz fun _ ↦ top_maximal).elim
      | an k => exact (hmax _ hz fun _ ↦ an_maximal).elim
      | _ => simp [le_def, Le] at hdz
  refine ⟨hnat, ?_⟩
  have hup : ∀ j, nat j ∈ D → ∃ j', j < j' ∧ nat j' ∈ D := by
    intro j hj
    obtain ⟨e, he, hej⟩ := hg _ hj
    obtain ⟨z, hz, hjz, hez⟩ := hdir _ hj e he
    obtain ⟨j'', rfl⟩ := hnat z hz
    obtain ⟨i, rfl⟩ := hnat e he
    simp only [le_def, Le] at hej hjz hez
    exact ⟨j'', by omega, hz⟩
  intro k
  induction k with
  | zero =>
    obtain ⟨d, hd⟩ := hDne
    obtain ⟨j, rfl⟩ := hnat d hd
    exact ⟨j, Nat.zero_le j, hd⟩
  | succ k ih =>
    obtain ⟨j, hkj, hj⟩ := ih
    obtain ⟨j', hjj', hj'⟩ := hup j hj
    exact ⟨j', by omega, hj'⟩

/-- If `T` is nonempty, `Pt fine T` is a strong `d`-space (Jin–Miao–Li, Example 3.2, Claim 3,
and Examples 3.4 and 3.6). -/
theorem isStrongDSpace [Nonempty T] : IsStrongDSpace (Pt fine T) := by
  refine ⟨inferInstance, ?_⟩
  intro D x U hDne hDdir hU hsub
  have hdir : ∀ x ∈ D, ∀ y ∈ D, ∃ z ∈ D, x ≤ z ∧ y ≤ z := by
    intro x hx y hy
    obtain ⟨z, hz, h₁, h₂⟩ := hDdir x hx y hy
    exact ⟨z, hz, specLe_iff.1 h₁, specLe_iff.1 h₂⟩
  simp only [specLe_iff] at hsub ⊢
  by_cases hg : ∃ g ∈ D, ∀ d ∈ D, d ≤ g
  · obtain ⟨g, hgD, hg⟩ := hg
    exact ⟨g, hgD, fun z hz ↦ hsub ⟨fun d hd ↦ le_trans (hg d hd) hz.1, hz.2⟩⟩
  push Not at hg
  obtain ⟨hnat, hunb⟩ := directed_nat hDne hdir hg
  have hom : ∀ d ∈ D, d ≤ omega := by
    intro d hd
    obtain ⟨j, rfl⟩ := hnat d hd
    trivial
  have htop : ∀ t, ∀ d ∈ D, d ≤ top t := by
    intro t d hd
    obtain ⟨j, rfl⟩ := hnat d hd
    trivial
  -- the case of a point `x` of the chain or `x = ω`
  have hcase1 : x ≤ omega → ∃ d ∈ D, {z | d ≤ z ∧ x ≤ z} ⊆ U := by
    intro hx
    obtain ⟨i, hi⟩ := hU.2.1 (hsub ⟨hom, hx⟩)
    obtain ⟨j, hij, hj⟩ := hunb i
    exact ⟨nat j, hj, fun z hz ↦ hU.1 (le_trans (nat_le_nat hij) hz.1) hi⟩
  cases x with
  | nat i => exact hcase1 trivial
  | omega => exact hcase1 trivial
  | top t =>
    obtain ⟨d, hd⟩ := hDne
    refine ⟨d, hd, fun z hz ↦ ?_⟩
    rw [top_maximal hz.2]
    exact hsub ⟨htop t, le_rfl⟩
  | an k =>
    obtain ⟨j, hkj, hj⟩ := hunb (k + 1)
    refine ⟨nat j, hj, fun z hz ↦ ?_⟩
    have h := hz.1
    rw [an_maximal hz.2] at h
    simp only [le_def, Le] at h
    omega
  | a =>
    obtain ⟨t₀⟩ := ‹Nonempty T›
    have ht₀ : top t₀ ∈ U := hsub ⟨htop t₀, trivial⟩
    obtain ⟨N, hN⟩ : ∃ N, ∀ k, N ≤ k → an k ∈ U := by
      refine hU.2.2.resolve_right fun h ↦ ?_
      obtain ⟨k, hk⟩ := h.1 ht₀
      cases hk
    obtain ⟨j, hNj, hj⟩ := hunb N
    refine ⟨nat j, hj, fun z hz ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := hz
    cases z with
    | an k =>
      simp only [le_def, Le] at h₁
      exact hN k (by omega)
    | top t => exact hsub ⟨htop t, trivial⟩
    | _ => simp [le_def, Le] at h₁ h₂

/-- Relabelling the top points of `Pt fine T` along `φ`. -/
def map {T' : Type} (φ : T → T') : Pt fine T → Pt fine T'
  | nat i => nat i
  | an k => an k
  | omega => omega
  | a => a
  | top t => top (φ t)

/-- Relabelling the top points is monotone. -/
theorem map_mono {T' : Type} (φ : T → T') : Monotone (map (fine := fine) φ) := by
  intro x y h
  cases x <;> cases y <;> simp_all [le_def, Le, map]

/-- Relabelling the top points is continuous. -/
theorem continuous_map {T' : Type} (φ : T → T') : Continuous (map (fine := fine) φ) := by
  refine ⟨fun U ⟨hU, hUo, hUc⟩ ↦ ⟨fun x y hxy hx ↦ hU (map_mono φ hxy) hx, fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨i, hi⟩ := hUo h
    exact ⟨i, hi⟩
  · rcases hUc with ⟨N, hN⟩ | ⟨hUs, hUe⟩
    · exact Or.inl ⟨N, hN⟩
    · refine Or.inr ⟨fun x hx ↦ ?_, fun hf ↦ by simp [hUe hf]⟩
      obtain ⟨k, hk⟩ := hUs hx
      cases x <;> simp_all [map]

/-- The point `ω` lies in the closure of the chain. -/
theorem omega_mem_closure : (omega : Pt fine T) ∈ closure (range nat) := by
  rw [mem_closure_iff]
  intro U hU hoU
  obtain ⟨i, hi⟩ := hU.2.1 hoU
  exact ⟨nat i, hi, i, rfl⟩

end Pt

end TopologyByExample.OpenProblems.Solutions.StrongD
