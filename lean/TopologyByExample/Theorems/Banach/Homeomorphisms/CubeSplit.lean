/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HomeomorphismGroup
public import Mathlib.Topology.UnitInterval
public import Mathlib.Logic.Equiv.Fin.Basic
public import Mathlib.Logic.Equiv.Nat

/-!
# Hilbert cube splittings and compact-open approximation

Split a Hilbert cube into four Hilbert cubes keeping a given finite
initial segment in one chosen factor. This exhibits open cylinders
inside arbitrary open sets, and yields a compact-open approximation
criterion in terms of one factor of a sequence of splittings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology
open scoped unitInterval

namespace TopologyByExample.Banach.HomeomorphismGroup

/-- A countably infinite product of unit intervals. -/
abbrev Cube := ℕ → I

/-- Three independently variable copies of the Hilbert cube. -/
abbrev Triple := Cube × Cube × Cube

/-- Split the indices into two infinite sets, retaining the first `n`
indices in order at the start of the first part. -/
def splitIndex (n : ℕ) : ℕ ⊕ ℕ ≃ ℕ :=
  (Equiv.sumCongr (finSumNatEquiv n).symm (Equiv.refl ℕ)).trans
    ((Equiv.sumAssoc (Fin n) ℕ ℕ).trans
      ((Equiv.sumCongr (Equiv.refl _) Equiv.natSumNatEquivNat).trans (finSumNatEquiv n)))

/-- Split the cube in two, preserving the first `n` coordinates. -/
def splitPair (n : ℕ) : Cube ≃ₜ Cube × Cube :=
  (Homeomorph.piCongrLeft (Y := fun _ ↦ I) (splitIndex n)).symm.trans
    Homeomorph.sumArrowHomeomorphProdArrow

/-- Split the cube in four with the first `n` coordinates retained in the first copy. -/
def split (n : ℕ) : Cube ≃ₜ Cube × Triple :=
  (splitPair n).trans ((Homeomorph.refl Cube).prodCongr
    ((splitPair 0).trans ((Homeomorph.refl Cube).prodCongr (splitPair 0))))

/-- The prescribed initial segment is unchanged. -/
theorem split_apply {i n : ℕ} (hi : i < n) (x : Cube) : (split n x).1 i = x i := by
  change x (splitIndex n (.inl i)) = x i
  simp [splitIndex, finSumNatEquiv_symm_apply_of_lt hi]

/-- Exchange the first two factors. -/
def exchange : (Cube × Triple) ≃ₜ (Cube × Triple) where
  toFun p := (p.2.1, p.1, p.2.2)
  invFun p := (p.2.1, p.1, p.2.2)
  left_inv _ := rfl
  right_inv _ := rfl

/-- A compact family of pairs of distinct sequences is distinguished by
a common finite initial segment. -/
theorem exists_distinguishing_segment {X Y : Type*} [TopologicalSpace X]
    [T2Space X] [TopologicalSpace Y] [T2Space Y] {K : Set X} (hc : IsCompact K)
    (a b : X → ℕ → Y) (ha : Continuous a) (hb : Continuous b)
    (hne : ∀ x ∈ K, a x ≠ b x) :
    ∃ n : ℕ, ∀ x ∈ K, (∀ i < n, a x i = b x i) → False := by
  let F (n : ℕ) := K ∩ ⋂ i < n, {x | a x i = b x i}
  have hm : Antitone F := fun _ _ h ↦ inter_subset_inter_right _ <|
    biInter_subset_biInter_left (Iio_subset_Iio h)
  have hk (n : ℕ) : IsCompact (F n) := hc.inter_right <| isClosed_iInter fun i ↦
    isClosed_iInter fun _ ↦ isClosed_eq ((continuous_apply i).comp ha)
      ((continuous_apply i).comp hb)
  by_contra! h
  have hn (n : ℕ) : (F n).Nonempty := by
    obtain ⟨x, hx, he⟩ := h n
    exact ⟨x, hx, mem_iInter₂.mpr he.1⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    F hm.directed_ge hn hk fun n ↦ (hk n).isClosed
  exact hne x (mem_iInter.mp hx 0).1 (funext fun i ↦
    mem_iInter₂.mp (mem_iInter.mp hx (i + 1)).2 i i.lt_succ_self)

/-- A sufficiently late splitting exhibits a nonempty open cylinder
contained in any given nonempty open set of the cube. -/
theorem exists_split_cylinder {U : Set Cube} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ (e : Cube ≃ₜ Cube × Triple) (V : Set Cube),
      IsOpen V ∧ V.Nonempty ∧ Prod.fst ⁻¹' V ⊆ e '' U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨n, hn⟩ := exists_distinguishing_segment hu.isClosed_compl.isCompact id (fun _ ↦ x)
    continuous_id continuous_const (fun y hy he ↦ hy (by rw [show y = x from he]; exact hx))
  let e := split n
  let V := (Prod.fst '' (e '' Uᶜ))ᶜ
  refine ⟨e, V, ((hu.isClosed_compl.isCompact.image e.continuous).image
    continuous_fst).isClosed.isOpen_compl, ⟨(e x).1, ?_⟩, ?_⟩
  · rintro ⟨_, ⟨y, hy, rfl⟩, he⟩
    exact hn y hy fun i hi ↦ (split_apply hi y).symm.trans
      ((congrFun he i).trans (split_apply hi x))
  · intro p hp
    obtain ⟨y, rfl⟩ := e.surjective p
    exact mem_image_of_mem _ (of_not_not fun hy ↦ hp ⟨_, mem_image_of_mem _ hy, rfl⟩)

attribute [local instance] homeomorphTopology

/-- If each approximant implements the prescribed transformation on a
factor retaining a longer initial segment, there is compact-open convergence. -/
theorem tendsto_of_initial_segments {g : Cube ≃ₜ Cube} {h : ℕ → Cube ≃ₜ Cube}
    (he : ∀ n x, ∃ y : Cube, ∀ i < n, x i = y i ∧ h n x i = g y i) :
    Tendsto h atTop (𝓝 g) := by
  rw [isEmbedding_toContinuousMap.tendsto_nhds_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro K hK U hU hm
  let a (p : Cube × Cube × Cube) (i : ℕ) := (p.1 i, g p.2.1 i)
  let b (p : Cube × Cube × Cube) (i : ℕ) := (p.2.1 i, p.2.2 i)
  have hn (p : Cube × Cube × Cube) (hp : p ∈ K ×ˢ univ ×ˢ Uᶜ) : a p ≠ b p := by
    intro heq
    have h₁ : p.1 = p.2.1 := funext fun i ↦ congrArg Prod.fst (congrFun heq i)
    have h₂ : g p.2.1 = p.2.2 := funext fun i ↦ congrArg Prod.snd (congrFun heq i)
    exact hp.2.2 (by rw [← h₂, ← h₁]; exact hm hp.1)
  obtain ⟨m, hseg⟩ := exists_distinguishing_segment
    (hK.prod (isCompact_univ.prod hU.isClosed_compl.isCompact)) a b
    (by unfold a; fun_prop) (by unfold b; fun_prop) hn
  filter_upwards [eventually_ge_atTop m] with n hmn
  intro x hx
  obtain ⟨y, hy⟩ := he n x
  by_contra hno
  exact hseg (x, y, h n x) ⟨hx, mem_univ _, hno⟩ fun i hi ↦
    Prod.ext (hy i (hi.trans_le hmn)).1 (hy i (hi.trans_le hmn)).2.symm

end TopologyByExample.Banach.HomeomorphismGroup
